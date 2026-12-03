-- OctoGear 6.0: update check (vision §11). WoW 1.12 add-ons can't reach the internet, so every OctoGear tells the
-- others its version in a hidden add-on message (prefix "OctoGear", the message is the plain version, e.g. "6.0"):
-- to the guild after login, and to the party or raid when joining one. At most once every 5 minutes per channel,
-- never in combat (it waits until the fight ends). Hearing a higher version tells the player once per new version:
-- a chat line, an orange row on the status strip and the UPDATE tag in Settings › DLL, until they update.

local U = OG_UI
local PREFIX_MSG = "OctoGear"
local EVERY = 300
local LINK = "github.com/Geographicdesigner/OctoGear"

-- "6.0.1" -> {6,0,1}; nil for anything that isn't a plain version number
local function parts(v)
  if type(v) ~= "string" or not string.find(v, "^%d+[%.%d]*$") or string.find(v, "%.%.") or string.find(v, "%.$") then return nil end
  local out = {}
  for n in string.gfind(v, "%d+") do table.insert(out, tonumber(n)) end
  return out
end
-- number by number: 6.0 < 6.0.1 < 6.1; returns -1, 0, 1 (nil when either isn't a version)
function U.CompareVersion(a, b)
  local x, y = parts(a), parts(b)
  if not x or not y then return nil end
  local n = math.max(table.getn(x), table.getn(y))
  for i = 1, n do
    local p, q = x[i] or 0, y[i] or 0
    if p < q then return -1 elseif p > q then return 1 end
  end
  return 0
end

local function db() if type(OctoGearDB) == "table" then return OctoGearDB end end

-- the newest version heard that is higher than ours, or nil
function U.NewerVersion()
  local d = db()
  local v = d and d.updNewest
  if v and U.CompareVersion(v, U.Version()) == 1 then return v end
  return nil
end

local function heard(v)
  if U.CompareVersion(v, U.Version()) ~= 1 then return end
  local d = db(); if not d then return end
  if not d.updNewest or U.CompareVersion(v, d.updNewest) == 1 then d.updNewest = v end
  -- once per new version
  if d.updTold and U.CompareVersion(v, d.updTold) ~= 1 then return end
  d.updTold = v
  DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. v .. " is out (you have " .. U.Version() .. "). Get it: " .. LINK)
  if U.RefreshStrip then U.RefreshStrip() end
end
U._heard = heard   -- for the tests

local lastSent, waiting = {}, {}
local function send(channel)
  if not SendAddonMessage then return end
  if U.InCombat() then waiting[channel] = true return end
  local now = GetTime()
  if lastSent[channel] and now - lastSent[channel] < EVERY then return end
  lastSent[channel] = now
  waiting[channel] = nil
  SendAddonMessage(PREFIX_MSG, U.Version(), channel)
end
U._send = send

local curGroup = nil   -- "PARTY", "RAID" or nil
local function groupNow()
  if (GetNumRaidMembers() or 0) > 0 then return "RAID" end
  if (GetNumPartyMembers() or 0) > 0 then return "PARTY" end
  return nil
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("CHAT_MSG_ADDON")
ev:RegisterEvent("PARTY_MEMBERS_CHANGED")
ev:RegisterEvent("RAID_ROSTER_UPDATE")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function()
  if event == "CHAT_MSG_ADDON" then
    if arg1 ~= PREFIX_MSG or arg4 == UnitName("player") then return end
    heard(arg2)
    return
  end
  if event == "PLAYER_REGEN_ENABLED" then
    for ch in pairs(waiting) do send(ch) end
    return
  end
  if event == "PLAYER_ENTERING_WORLD" then
    -- after login (guild info can take a moment; the 5 minute limit stops repeats on every loading screen)
    if IsInGuild and IsInGuild() then send("GUILD") end
    curGroup = groupNow()
    if curGroup then send(curGroup) end
    -- an update the player has installed since: the strip row goes away
    local d = db(); if d and d.updNewest and U.CompareVersion(d.updNewest, U.Version()) ~= 1 then d.updNewest = nil end
    return
  end
  -- joining a party or raid (a party turned into a raid counts as joining the raid)
  local g = groupNow()
  if g and g ~= curGroup then send(g) end
  curGroup = g
end)
