-- Octo Planner Export: the gear of everyone in your group (WoW 1.12 / Lua 5.0)
-- While a log is on, and only OUT of combat, the add-on inspects the players standing close to you, one at a
-- time, and writes their worn gear into the log. Nothing is asked of the server during a fight.
--   * one inspect every 2 seconds at most, so it never lags (a full 40-man raid takes about 80 seconds)
--   * each player is checked again once a minute
--   * everyone is checked again right after a fight ends, and when someone in the group targets a boss
--     before the pull, so gear swaps for a boss are caught before it starts
--   * a line is written only when a player's gear is new or changed:
--     "E" name|slot=item:enchant,...|slot=enchant text;...|slot=stone or oil;...
--   * enchants are saved as the game words them ("Agility +25"), and stones and oils on the weapons
--     ("Sharpened (+2 Crit)") as they show on the weapon, for you and for the players checked
-- The game only lets you inspect players within a short distance; players further away are checked as soon as
-- they come close. Your own gear is read straight from your character.
-- /ope gear shows who was checked in this log; /ope gear off / on turns it off or on.

local PREFIX = "|cff9f7aea[Octo Planner Export]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

local EVERY = 60        -- seconds between two checks of the same player
local GAP = 2           -- seconds between two inspects
local WAIT = 1.5        -- seconds to wait for the server's answer before reading the gear
local AFTER_FIGHT = 4   -- seconds after leaving combat before checking again (loot first)
-- slots that count for gear: everything but the shirt (4) and the tabard (19)
local SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18 }

local due = {}          -- name -> GetTime() when the player should be checked next
local busy = nil        -- { unit, name, at } while waiting for an inspect answer
local last = {}         -- name -> GetTime() of the last inspect, so the longest-waiting player goes first
local nextT, bossWas, fightEnd = 0, false, nil
local confirm = {}      -- name -> true when a read had many fewer items than before and is being checked again

local function on()
  local db = OctoPlannerExportDB
  return not (type(db) == "table" and db.gearOff)
end
local function theLog() return OPE_CurrentLog and OPE_CurrentLog() end

local function units()
  local u = {}
  local n = GetNumRaidMembers and GetNumRaidMembers() or 0
  if n > 0 then for i = 1, n do table.insert(u, "raid" .. i) end
  else table.insert(u, "player"); for i = 1, GetNumPartyMembers() do table.insert(u, "party" .. i) end end
  return u
end

-- tooltip reading: an enchant (e.g. "Agility +25") or a stone or oil (e.g. "Sharpened (+2 Crit) (30 min)") is a line the
-- worn item's tooltip has and the plain item doesn't. Stones and oils are the lines with a time left; the time is cut off
-- so a stone that is still on doesn't count as a change every minute.
local tip = CreateFrame("GameTooltip", "OPEGearScanTip", nil, "GameTooltipTemplate")
local function tipLines(fill)
  tip:SetOwner(WorldFrame, "ANCHOR_NONE")
  tip:ClearLines()
  local ok = pcall(fill, tip)
  local out = {}
  if not ok then return out end
  for i = 2, tip:NumLines() do
    local fs = getglobal("OPEGearScanTipTextLeft" .. i)
    local t = fs and fs:GetText()
    if t and t ~= "" then out[t] = (out[t] or 0) + 1; table.insert(out, t) end
  end
  return out
end
local function clean(t) t = string.gsub(t, "[|;=,]", " "); return t end
local function extras(unit, slot, id)
  local worn = tipLines(function(t) t:SetInventoryItem(unit, slot) end)
  local plain = tipLines(function(t) t:SetHyperlink("item:" .. id .. ":0:0:0") end)
  local ench, temp
  for _, line in ipairs(worn) do
    if not plain[line] and not string.find(line, "^Durability") and not string.find(line, "^Soulbound")
      and not string.find(line, "^Cooldown") and not string.find(line, "%(%d+/%d+%)") and not string.find(line, "^%s") then
      local _, _, left = string.find(line, "^(.-)%s*%(%d+ [mshd][a-z]*%)$")
      if left then temp = temp or clean(left)
      elseif not ench then ench = clean(line) end
    end
  end
  return ench, temp
end

-- "1=19019:1900,2=18814:0,...", then "|" enchant texts "16=Agility +25;9=Strength +7", then "|" stones and oils
-- "16=Sharpened (+2 Crit)", and how many items it holds
local function readGear(unit)
  local out, en, tm, n = {}, {}, {}, 0
  for _, s in ipairs(SLOTS) do
    local link = GetInventoryItemLink(unit, s)
    if link then
      local _, _, id, ench = string.find(link, "item:(%d+):(%d*)")
      if id then
        table.insert(out, s .. "=" .. id .. ":" .. (ench ~= "" and ench or "0")); n = n + 1
        if (ench ~= "" and ench ~= "0") or s == 16 or s == 17 or s == 18 then
          local e, t = extras(unit, s, id)
          if e and ench ~= "" and ench ~= "0" then table.insert(en, s .. "=" .. e) end
          if t then table.insert(tm, s .. "=" .. t) end
        end
      end
    end
  end
  return table.concat(out, ",") .. "|" .. table.concat(en, ";") .. "|" .. table.concat(tm, ";"), n
end

-- items in a saved line (only the part before the first "|")
local function count(str) local n = 0; local _, _, items = string.find(str or "", "^([^|]*)"); for _ in string.gfind(items or "", "=") do n = n + 1 end return n end

-- write it only when it is new or changed for this log
local function save(name, str, n)
  local L = theLog()
  if not L or n == 0 then return end
  L.gear = L.gear or {}
  local before = L.gear[name]
  if before == str then confirm[name] = nil return end
  -- far fewer items than last time is usually an answer that hadn't fully arrived: check once more first
  if before and n < count(before) - 3 and not confirm[name] then confirm[name] = true; due[name] = 0 return end
  confirm[name] = nil
  L.gear[name] = str
  if OPE_RawPut then OPE_RawPut("E", name .. "|" .. str) end
end

local function inspectOpen() return InspectFrame and InspectFrame:IsVisible() end

local function allDue() for k in pairs(due) do due[k] = 0 end end

local function bossTargeted()
  for _, u in ipairs(units()) do
    local t = u .. "target"
    if UnitExists(t) and UnitCanAttack("player", t) and not UnitIsDead(t) then
      local c, lv = UnitClassification(t), UnitLevel(t)
      if c == "worldboss" or lv == -1 then return true end
    end
  end
  return false
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_REGEN_DISABLED")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:SetScript("OnEvent", function()
  -- a fight starts: drop any inspect still waiting, nothing more until it ends
  if event == "PLAYER_REGEN_DISABLED" then busy = nil; fightEnd = nil
  else fightEnd = GetTime() end
end)

f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextT then return end
  nextT = now + 0.5
  if not on() or not theLog() then busy = nil return end
  if UnitAffectingCombat("player") then busy = nil return end

  -- an inspect is waiting for its answer
  if busy then
    if now - busy.at < WAIT then return end
    local b = busy; busy = nil
    -- the answer is only trusted if the same player is still in that raid slot and you didn't open an inspect yourself
    if UnitName(b.unit) == b.name and not inspectOpen() then
      local str, n = readGear(b.unit)
      save(b.name, str, n)
      if ClearInspectPlayer then pcall(ClearInspectPlayer) end
    end
    nextT = now + GAP - WAIT
    return
  end

  -- right after a fight, and when a boss is targeted before a pull, everyone is checked again
  if fightEnd and now - fightEnd >= AFTER_FIGHT then fightEnd = nil; allDue() end
  -- only when a boss is first targeted, not again and again while the raid waits at it
  local boss = bossTargeted()
  if boss and not bossWas then allDue() end
  bossWas = boss

  -- your own gear: no inspect needed
  local me = UnitName("player")
  if me and (due[me] or 0) <= now then
    due[me] = now + EVERY
    local str, n = readGear("player")
    save(me, str, n)
  end

  if inspectOpen() then return end
  -- the player who is due, close enough, and has waited longest
  local pick, pickName
  for _, u in ipairs(units()) do
    local name = UnitName(u)
    if name and name ~= me and name ~= UNKNOWNOBJECT then
      if not due[name] then due[name] = 0 end
      if due[name] <= now and UnitIsConnected(u) and UnitIsVisible(u) and not UnitAffectingCombat(u)
        and CheckInteractDistance(u, 1) and (not pick or (last[name] or 0) < (last[pickName] or 0)) then
        pick, pickName = u, name
      end
    end
  end
  if pick then
    due[pickName] = now + EVERY; last[pickName] = now
    local ok = pcall(NotifyInspect, pick)
    if ok then busy = { unit = pick, name = pickName, at = now } end
  end
end)

-- Nampower tells when someone's gear changed: check them again at the next out-of-combat moment
function OPE_GearDue(name) if name then due[name] = 0 end end

function OPE_Gear(arg)
  local db = OctoPlannerExportDB
  if type(db) ~= "table" then return end
  if arg == "off" then db.gearOff = true; say("Gear check is off.") return end
  if arg == "on" then db.gearOff = nil; say("Gear check is on (out of combat only, players close to you).") return end
  local L = theLog()
  if not L then say("Gear check runs while a log is on (/ope log). " .. (on() and "It is on." or "It is off (/ope gear on).")) return end
  local got, miss = {}, {}
  for _, u in ipairs(units()) do
    local name = UnitName(u)
    if name then
      if L.gear and L.gear[name] then table.insert(got, name) else table.insert(miss, name) end
    end
  end
  say("Gear checked in this log: " .. table.getn(got) .. " of " .. (table.getn(got) + table.getn(miss)) .. " players." .. (on() and "" or " (off: /ope gear on)"))
  if table.getn(miss) > 0 then say("Not yet (not close to you so far): " .. table.concat(miss, ", ")) end
end
