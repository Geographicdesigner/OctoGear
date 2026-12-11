-- OctoGear 7.0 test (O49, Geo 10 Dec): live threat on your target, from Octo's server (WoW 1.12 / Lua 5.0)
-- The server keeps every mob's threat table and answers a hidden add-on request with it (the same request other
-- threat add-ons use). Ask: "TWT_UDTSv4" ("_TM" for the tank list) "limit=N" on RAID or PARTY.
-- Answer (CHAT_MSG_ADDON): "TWTv4=" name:tank:threat:percent:melee;...  and, for the tank list, "#TMTv1="
-- mob:guid:player:percent;...  The percent is the server's own: how close that player is to pulling aggro (110% of
-- the tank's threat in melee, 130% at range), so the tank shows 100.
-- Asked twice a second, only while it's useful: in a party or raid, your target an elite or boss, alive and in
-- combat. When another threat add-on already asks, OctoGear only listens. Raid.lua keeps writing the answers into
-- the log ("Q" and "J" lines); this file only keeps the newest answer for the window.

OG_Threat = {}
local T = OG_Threat
local THREAT_API, TANK_API, ASK = "TWTv4=", "TMTv1=", "TWT_UDTSv4"
local EVERY = 0.5

T.list = {}       -- your target: { name, tank, threat, perc, melee, tps }, highest percent first
T.mobs = {}       -- tank list: { mob, guid, name, perc }, closest to being taken first
T.target = nil    -- the target's name the list is for
T.at = 0          -- GetTime() of the newest answer
local hist = {}   -- name -> { { t, threat }, ... } over the last 10 s (threat per second)

local function db()
  if not OctoGearDB then return {} end
  OctoGearDB.threat = OctoGearDB.threat or {}
  return OctoGearDB.threat
end
T.DB = db
local function me() return UnitName("player") end
-- the Tank button is remembered per character
function T.Tank() local t = db().tank; return t and t[me() or ""] and true or false end
function T.SetTank(on) local d = db(); d.tank = d.tank or {}; d.tank[me() or ""] = on and true or nil end

local function channel()
  if (GetNumRaidMembers() or 0) > 0 then return "RAID" end
  if (GetNumPartyMembers() or 0) > 0 then return "PARTY" end
  return nil
end
T.Channel = channel
-- worth asking: a group, and your target an elite or boss that is alive and fighting
function T.Wanted()
  if not channel() then return false end
  if not UnitExists("target") or UnitIsPlayer("target") or UnitIsDead("target") then return false end
  if UnitCanAttack and not UnitCanAttack("player", "target") then return false end
  local c = UnitClassification and UnitClassification("target")
  if c ~= "elite" and c ~= "worldboss" and c ~= "rareelite" then return false end
  return UnitAffectingCombat("target") and true or false
end
local function othersAsk() return (TWT and TWT.UDTS) or (pfUI and pfUI.threatplates) end

local function split(s, sep)
  local out = {}
  for v in string.gfind(s .. sep, "(.-)" .. sep) do table.insert(out, v) end
  return out
end
local function tps(name, threat)
  local h = hist[name]
  if not h then h = {}; hist[name] = h end
  local now = GetTime()
  table.insert(h, { now, threat })
  while h[1] and now - h[1][1] > 10 do table.remove(h, 1) end
  local a, b = h[1], h[table.getn(h)]
  if a and b and b[1] - a[1] >= 1 then return math.max(0, math.floor((b[2] - a[2]) / (b[1] - a[1]) + 0.5)) end
  return 0
end

-- one answer from the server (also the tests' way in)
function T.Read(msg)
  local a, b = msg, nil
  local s = string.find(msg, "#", 1, true)
  if s then a = string.sub(msg, 1, s - 1); b = string.sub(msg, s + 1) end
  local _, e = string.find(a, THREAT_API, 1, true)
  if e then
    local list = {}
    for _, entry in ipairs(split(string.sub(a, e + 1), ";")) do
      local g = split(entry, ":")
      local th, pc = tonumber(g[3] or ""), tonumber(g[4] or "")
      if g[1] and g[1] ~= "" and th and pc then
        table.insert(list, { name = g[1], tank = g[2] == "1", threat = th, perc = pc, melee = g[5] == "1", tps = tps(g[1], th) })
      end
    end
    table.sort(list, function(x, y)
      if x.tank ~= y.tank then return x.tank end
      return x.perc > y.perc
    end)
    T.list = list; T.target = UnitName("target"); T.at = GetTime()
  end
  if b then
    local _, te = string.find(b, TANK_API, 1, true)
    if te then
      local mobs = {}
      for _, entry in ipairs(split(string.sub(b, te + 1), ";")) do
        local g = split(entry, ":")
        local pc = tonumber(g[4] or "")
        if g[1] and g[1] ~= "" and pc then table.insert(mobs, { mob = g[1], guid = g[2], name = g[3], perc = pc }) end
      end
      table.sort(mobs, function(x, y) return x.perc > y.perc end)
      T.mobs = mobs
    end
  end
  if T.OnData then T.OnData() end
end

-- you, from the newest answer: your row, the tank's row, and how much more threat pulls aggro
function T.Mine()
  local mine, tank
  for _, r in ipairs(T.list) do
    if r.name == me() then mine = r end
    if r.tank then tank = r end
  end
  local more
  if mine and tank and not mine.tank then
    more = math.max(0, math.floor(tank.threat * (mine.melee and 1.1 or 1.3) - mine.threat + 0.5))
  end
  return mine, tank, more
end

function T.Clear() T.list, T.mobs, T.target, T.at = {}, {}, nil, 0; hist = {} end

local f = CreateFrame("Frame")
local EVENTS = { "CHAT_MSG_ADDON", "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }
for _, e in ipairs(EVENTS) do f:RegisterEvent(e) end
f:SetScript("OnEvent", function()
  if event == "CHAT_MSG_ADDON" then
    if arg2 and string.find(arg2, THREAT_API, 1, true) then T.Read(arg2) end
  elseif event == "PLAYER_TARGET_CHANGED" then
    -- a new target: its own table (the old one would be wrong for it)
    T.list = {}; T.target = nil; hist = {}
    if T.OnData then T.OnData() end
  elseif event == "PLAYER_REGEN_DISABLED" then
    if T.OnCombat then T.OnCombat(true) end
  elseif event == "PLAYER_REGEN_ENABLED" then
    if T.OnCombat then T.OnCombat(false) end
  end
end)
local nextAsk = 0
f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextAsk then return end
  nextAsk = now + EVERY
  if T.Shown and not T.Shown() then return end   -- nothing asked while the window is closed
  if not T.Wanted() then return end
  if othersAsk() or not SendAddonMessage then return end
  pcall(SendAddonMessage, ASK .. (T.Tank() and "_TM" or ""), "limit=10", channel())
end)
OG_Switch.Add("threat", f, EVENTS)
OG_Switch.OnSwitch("threat", function(on) if not on then T.Clear() end end)

-- /og threat (show or hide) · on/off (show by itself in group fights)
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end
function T.Slash(a)
  local _, _, w1 = string.find(a or "", "^(%S*)")
  if w1 == "on" or w1 == "off" then
    db().auto = (w1 == "on")
    say(w1 == "on" and OG_L("Threat shows by itself when you fight an elite or boss in a group.")
      or OG_L("Threat stays hidden. Type /og threat to show it."))
    return
  end
  if T.Toggle then T.Toggle() end
end
local oldSlash = SlashCmdList["OCTOGEAR"]
if oldSlash then
  SlashCmdList["OCTOGEAR"] = function(msg)
    local _, _, cmd, rest = string.find(string.lower(msg or ""), "^(%S*)%s*(.-)$")
    if cmd == "threat" then T.Slash(rest) else oldSlash(msg) end
  end
end
