-- OctoGear 7.0 test (Geo 11 Dec): Haki, a background helper. It shows nothing on screen and needs no setup:
-- it works things out, and other add-ons and macros ask it. Part 1: boss swing timing.
--
-- Boss swing timing: when your target's next melee hit on its target (usually the tank) lands, so a healer can start
-- a cast that lands right after it. From the combat log's melee lines (the same channels Meter and Fights read):
-- hits, crits, crushing blows, misses, dodges, parries and blocks all count as swings. Gap = time between two swings;
-- gaps of 6 s or more are ignored (the boss moved or turned). Next hit = last swing + the median of the last 5 gaps,
-- once 3 gaps are measured. It starts again when your target, your target's target or combat changes.
-- No tables are made while fighting; the work per combat line is a few string matches.
--
-- For macros and other add-ons:
--   OG_Haki.Swing()        seconds until the boss's next hit (0 when it is due), or nil while not known
--   OG_Haki.SwingTarget()  the name of who it hits (your target's target)
--   OG_Haki.Every()        the boss's measured time between swings, or nil
--   e.g. /run if (OG_Haki.Swing() or 9) < 0.5 then CastSpellByName("Healing Touch(Rank 4)") end   (needs your key press)
OG_Haki = {}
local H = OG_Haki

local function db()
  if not OctoGearDB then return {} end
  OctoGearDB.haki = OctoGearDB.haki or {}
  return OctoGearDB.haki
end
H.DB = db
-- each part is on unless switched off in Settings
function H.On(part) return db()[part] ~= false end

local MAXGAP, KEEP, NEED = 6, 5, 3
local gaps, sorted = { 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0 }
local ng, gi, last = 0, 0, nil
local tname, ttname = nil, nil   -- your target and its target, as last seen

local function reset() ng, gi, last = 0, 0, nil end
H.Reset = reset

local function median()
  for i = 1, ng do sorted[i] = gaps[i] end
  for i = 2, ng do
    local v, j = sorted[i], i - 1
    while j >= 1 and sorted[j] > v do sorted[j + 1] = sorted[j]; j = j - 1 end
    sorted[j + 1] = v
  end
  if math.mod(ng, 2) == 1 then return sorted[(ng + 1) / 2] end
  return (sorted[ng / 2] + sorted[ng / 2 + 1]) / 2
end

-- one swing by your target at time t
function H.Hit(t)
  if last then
    local g = t - last
    if g > 0 and g < MAXGAP then
      gi = math.mod(gi, KEEP) + 1
      gaps[gi] = g
      if ng < KEEP then ng = ng + 1 end
    end
  end
  last = t
end

function H.Every()
  if not H.On("swing") or ng < NEED then return nil end
  return median()
end
function H.Swing()
  if not H.On("swing") or ng < NEED or not last then return nil end
  local now = GetTime and GetTime() or 0
  if now - last >= MAXGAP then return nil end      -- the boss stopped swinging (moved, turned, stunned)
  local e = median()
  local since = now - last
  if since < e then return e - since end
  local phase = math.mod(since, e)                   -- swings we didn't see: count on from the last due time
  if phase < e / 2 then return 0 end                -- a little late: it's due now
  return e - phase
end
function H.SwingTarget()
  if not H.On("swing") then return nil end
  return ttname
end
function H.Count() return ng end   -- gaps measured so far (tests, /og haki)

-- the melee lines: "X hits Y for N.", "X crits you for N.", "X misses Y.", "X attacks. Y parries." (Y can be "you")
local function attacker(msg)
  local _, _, a = string.find(msg, "^(.-) hits .- for %d")
  if a then return a end
  _, _, a = string.find(msg, "^(.-) crits .- for %d")
  if a then return a end
  _, _, a = string.find(msg, "^(.-) misses ")
  if a then return a end
  _, _, a = string.find(msg, "^(.-) attacks%. ")
  return a
end
H.Attacker = attacker   -- tests

-- time per line, to check the budget (under 1 ms); debugprofilestop where the client has it
H.ms = { n = 0, total = 0, max = 0 }
local clock = debugprofilestop
local function line(msg)
  if not tname or not H.On("swing") then return end
  local t0 = clock and clock()
  local a = attacker(msg or "")
  if a and a == tname then H.Hit(GetTime()) end
  if t0 then
    local d = clock() - t0
    local m = H.ms
    m.n = m.n + 1; m.total = m.total + d; if d > m.max then m.max = d end
  end
end
H.Line = line

local function enemyTarget()
  if not UnitExists or not UnitExists("target") then return nil end
  if UnitCanAttack and not UnitCanAttack("player", "target") then return nil end
  return UnitName("target")
end

local ev = CreateFrame("Frame")
for _, e in ipairs({
  "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_MISSES",
  "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_MISSES",
  "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_MISSES",
  "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
}) do ev:RegisterEvent(e) end
ev:SetScript("OnEvent", function()
  if event == "PLAYER_TARGET_CHANGED" then
    tname = enemyTarget(); ttname = tname and UnitName("targettarget") or nil; reset()
  elseif event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_REGEN_ENABLED" then
    reset()
  else
    line(arg1)
  end
end)
-- your target's target can change without an event: look every 0.1 s
local acc = 0
ev:SetScript("OnUpdate", function()
  acc = acc + (arg1 or 0)
  if acc < 0.1 then return end
  acc = 0
  if not tname then return end
  local tt = UnitName("targettarget")
  if tt ~= ttname then ttname = tt; reset() end
end)

-- /og haki: what Haki knows now, and the time it takes
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end
function H.Slash()
  if not H.On("swing") then say(OG_L("Haki: boss swing timing is off (Settings › Haki).")) return end
  local m = H.ms
  local cost = m.n > 0 and OG_L("%d lines, %.3f ms each on average, %.3f ms at most.", m.n, m.total / m.n, m.max) or OG_L("No lines timed yet.")
  if not tname then say(OG_L("Haki: no enemy target.") .. " " .. cost) return end
  if ng < NEED then say(OG_L("Haki: %s, learning the swing (%d of %d gaps).", tname, ng, NEED) .. " " .. cost) return end
  local left = H.Swing()
  say(OG_L("Haki: %s swings every %.1f s, next in %s on %s.", tname, median(), left and string.format("%.1f s", left) or "—", ttname or "—") .. " " .. cost)
end
local oldSlash = SlashCmdList["OCTOGEAR"]
if oldSlash then
  SlashCmdList["OCTOGEAR"] = function(msg)
    local _, _, cmd = string.find(string.lower(msg or ""), "^(%S*)")
    if cmd == "haki" then H.Slash() else oldSlash(msg) end
  end
end
