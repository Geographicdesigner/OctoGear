-- OctoGear: raid marks, threat and Nampower (WoW 1.12 / Lua 5.0)
-- While a log is on:
--   * raid marks: "K" index|guid|name when a mark is put on a unit or taken off (index 0). Read when the game says a
--     mark changed, and every 5 seconds in combat. Uses the mark1..8 units of SuperWoW when there, else your group's
--     targets.
--   * threat: Octo's server sends a mob's threat table (the TWThreat API). In combat, once a second, the add-on asks
--     it for your target: "Q" guid|mob|source|name:tank:threat:percent:melee;...  and the "mobs I tank" list as
--     "J" source|list. When TWThreat or pfUI-ThreatPlates is loaded it only listens to their answers (no extra
--     requests). It stops asking by itself after 10 requests with no answer.
--   * Nampower (optional): when someone's gear changes the game tells the add-on, so their gear is checked again
--     right away (out of combat, like every gear check). Nampower also gives unit ids for the marks and threat.
-- Kept light: nothing runs more than 4 times a second, and only while a log is on.

local THREAT_API, TANK_API = "TWTv4=", "TMTv1="
local RELAY_API, TANKSHARE_API = "TWTRelayV2:", "PFTPTankV1:"
local ASK = "TWT_UDTSv4_TM"
local MAX_UNANSWERED = 10

local function theLog() return OG_CurrentLog and OG_CurrentLog() end
local function put(code, text) if OG_RawPut then OG_RawPut(code, text) end end
local function clean(t) t = string.gsub(t or "", "[|\t\n]", " "); return t end

local EMPTY = "0x0000000000000000"
local function guidOf(unit)
  if GetUnitGUID then
    local ok, g = pcall(GetUnitGUID, unit)
    if ok and g and g ~= "" and g ~= EMPTY then return g end
  end
  local ok, e, g = pcall(UnitExists, unit)
  if ok and e and g and g ~= "" and g ~= EMPTY then return g end
  return nil
end

local function units()
  local u = {}
  local n = GetNumRaidMembers and GetNumRaidMembers() or 0
  if n > 0 then for i = 1, n do table.insert(u, "raid" .. i) end
  else table.insert(u, "player"); for i = 1, GetNumPartyMembers() do table.insert(u, "party" .. i) end end
  return u
end
local function channel()
  if (GetNumRaidMembers() or 0) > 0 then return "RAID" end
  if (GetNumPartyMembers() or 0) > 0 then return "PARTY" end
  return nil
end
local function unitByName(name)
  for _, u in ipairs(units()) do if UnitName(u) == name then return u end end
  return nil
end

-- ---------- raid marks ----------
local marks, missing, names = {}, {}, {}
local scanAt, lastScan = nil, 0
local function scanMarks()
  if not GetRaidTargetIndex then return end
  local now = {}
  for i = 1, 8 do
    local u = "mark" .. i
    local g = guidOf(u)
    if g then now[g] = i; names[g] = UnitName(u) end
  end
  for _, u in ipairs(units()) do
    for _, t in ipairs({ u, u .. "target" }) do
      if UnitExists(t) then
        local g = guidOf(t) or UnitName(t)
        if g and not now[g] then
          local ok, i = pcall(GetRaidTargetIndex, t)
          if ok and i then now[g] = i; names[g] = UnitName(t) end
        end
      end
    end
  end
  local used = {}
  for g, i in pairs(now) do
    used[i] = g; missing[g] = nil
    if marks[g] ~= i then put("K", i .. "|" .. g .. "|" .. clean(names[g])) end
  end
  -- a unit can drop out of one scan; it counts as unmarked when its icon moved on or it is gone two scans in a row
  for g, i in pairs(marks) do
    if not now[g] then
      local m = (missing[g] or 0) + 1
      if (used[i] and used[i] ~= g) or m >= 2 then missing[g] = nil; put("K", "0|" .. g .. "|" .. clean(names[g]))
      else missing[g] = m; now[g] = i end
    end
  end
  marks = now
end

-- ---------- threat ----------
local answered, unanswered, lastAsk = false, 0, 0
local lastList = {}
-- "Name:1:157:100.000000:0;" -> "Name:1:157:100:0;" (percent with one decimal)
local function roundList(list)
  local out = {}
  for entry in string.gfind(list, "[^;]+") do
    local g, i = {}, 1
    for v in string.gfind(entry .. ":", "([^:]*):") do g[i] = v; i = i + 1 end
    local p = tonumber(g[4] or "")
    if p then g[4] = tostring(math.floor(p * 10 + 0.5) / 10) end
    table.insert(out, table.concat(g, ":"))
  end
  return table.concat(out, ";")
end
local function writeThreat(guid, mob, source, list)
  if not list or list == "" then return end
  list = roundList(list)
  local key = (guid ~= "" and guid) or ("n:" .. (mob or ""))
  local now, l = GetTime(), lastList[key]
  -- several add-ons can pass on the same table within a second
  if l and l.list == list and now - l.t < 1.5 then return end
  lastList[key] = { list = list, t = now }
  put("Q", guid .. "|" .. clean(mob) .. "|" .. source .. "|" .. list)
end
local lastTank = {}
local function writeTank(source, list)
  if not list or list == "" then return end
  list = roundList(list)
  local now, l = GetTime(), lastTank[source]
  if l and l.list == list and now - l.t < 1.5 then return end
  lastTank[source] = { list = list, t = now }
  put("J", source .. "|" .. list)
end
local function onServer(msg)
  answered = true; unanswered = 0
  local a, b = msg, nil
  local s = string.find(msg, "#", 1, true)
  if s then a = string.sub(msg, 1, s - 1); b = string.sub(msg, s + 1) end
  local _, e = string.find(a, THREAT_API, 1, true)
  if e then writeThreat(guidOf("target") or "", UnitName("target"), "self", string.sub(a, e + 1)) end
  if b then
    local _, te = string.find(b, TANK_API, 1, true)
    if te then writeTank("self", string.sub(b, te + 1)) end
  end
end
local function onRelay(msg, sender)
  answered = true
  local body = string.sub(msg, string.len(RELAY_API) + 1)
  local s = string.find(body, "#", 1, true)
  if not s then return end
  local mob = string.sub(body, 1, s - 1)
  local guid = ""
  local u = unitByName(sender)
  if u and UnitName(u .. "target") == mob then guid = guidOf(u .. "target") or "" end
  writeThreat(guid, mob, "relay:" .. sender, string.sub(body, s + 1))
end
-- other threat add-ons already ask the server: then only listen
local function othersAsk() return (TWT and TWT.UDTS) or (pfUI and pfUI.threatplates) end
local function ask()
  local ch = channel()
  if not ch or not SendAddonMessage then return end
  if othersAsk() then return end
  -- 7.0 test (O49): the threat window already asks twice a second for this target; its answers reach us too
  if OG_Threat and OG_Threat.Shown and OG_Threat.Shown() and OG_Threat.Wanted() then return end
  if not answered and unanswered >= MAX_UNANSWERED then return end
  if not UnitExists("target") or UnitIsPlayer("target") or not UnitCanAttack("player", "target") or UnitIsDead("target") then return end
  pcall(SendAddonMessage, ASK, "limit=10", ch)
  if not answered then unanswered = unanswered + 1 end
end

-- ---------- events ----------
local f = CreateFrame("Frame")
f:RegisterEvent("CHAT_MSG_ADDON")
f:RegisterEvent("RAID_TARGET_UPDATE")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
-- Nampower: a unit's gear changed (only registered when Nampower is there)
pcall(function() f:RegisterEvent("UNIT_INVENTORY_CHANGED_GUID") end)
f:SetScript("OnEvent", function()
  if not theLog() then return end
  if event == "CHAT_MSG_ADDON" then
    local msg, sender = arg2, arg4
    if not msg then return end
    if string.find(msg, THREAT_API, 1, true) then onServer(msg) return end
    if arg1 == "TWT" and sender ~= UnitName("player") then
      if string.sub(msg, 1, string.len(RELAY_API)) == RELAY_API then onRelay(msg, sender) return end
      if string.sub(msg, 1, string.len(TANKSHARE_API)) == TANKSHARE_API then
        writeTank("relay:" .. sender, string.sub(msg, string.len(TANKSHARE_API) + 1))
      end
    end
  elseif event == "RAID_TARGET_UPDATE" then
    scanAt = GetTime() + 0.3
  elseif event == "PLAYER_ENTERING_WORLD" then
    marks, missing = {}, {}; scanAt = GetTime() + 2
  elseif event == "UNIT_INVENTORY_CHANGED_GUID" then
    local ok, name = pcall(UnitName, arg1)
    if ok and name and OG_GearDue then OG_GearDue(name) end
  end
end)

local nextT = 0
f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextT then return end
  nextT = now + 0.25
  if not theLog() then return end
  local fight = UnitAffectingCombat("player")
  if scanAt and now >= scanAt then scanAt = nil; lastScan = now; scanMarks()
  elseif fight and now - lastScan >= 5 then lastScan = now; scanMarks() end
  if fight and now - lastAsk >= 1 then lastAsk = now; ask() end
end)

-- for /og status
function OG_RaidInfo()
  local t
  if answered then t = "threat: the server answers"
  elseif othersAsk() then t = "threat: listening to TWThreat / pfUI"
  elseif unanswered >= MAX_UNANSWERED then t = "threat: no answer from the server, stopped asking"
  else t = "threat: waiting for the first fight" end
  return t .. "; marks: " .. (GetRaidTargetIndex and "on" or "off") .. "; Nampower: " .. ((GetUnitGUID or GetEquippedItem) and "found" or "not found")
end
