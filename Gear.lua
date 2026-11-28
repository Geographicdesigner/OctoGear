-- Octo Planner Export: the gear of everyone in your group (WoW 1.12 / Lua 5.0)
-- While a log is on, and only OUT of combat, the add-on inspects the players standing close to you, one at a
-- time, and writes their worn gear into the log. Nothing is asked of the server during a fight.
--   * one inspect every 2 seconds at most, so it never lags (a full 40-man raid takes about 80 seconds)
--   * each player is checked again once a minute
--   * everyone is checked again right after a fight ends, and when someone in the group targets a boss
--     before the pull, so gear swaps for a boss are caught before it starts
--   * a line is written only when a player's gear is new or changed: "E" name|slot=item:enchant,...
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

-- "1=19019:1900,2=18814:0,..." and how many items it holds
local function readGear(unit)
  local out, n = {}, 0
  for _, s in ipairs(SLOTS) do
    local link = GetInventoryItemLink(unit, s)
    if link then
      local _, _, id, ench = string.find(link, "item:(%d+):(%d*)")
      if id then table.insert(out, s .. "=" .. id .. ":" .. (ench ~= "" and ench or "0")); n = n + 1 end
    end
  end
  return table.concat(out, ","), n
end

local function count(str) local n = 0; for _ in string.gfind(str or "", "=") do n = n + 1 end return n end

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
