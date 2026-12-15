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
--   OG_Haki.TimeToKill(unit)  seconds until the target dies at the damage of the last 30 s, or nil
--   OG_Haki.ManaLeft(unit)    seconds of mana left at the spending of the last 30 s of combat ("player" if none), or nil
--   OG_Haki.NeedsMana()       the group member (unit, name) who runs out of mana first, or nil
--   OG_Haki.CastLeft(unit)    seconds until the unit's cast finishes, and the spell's name ("target" if none), or nil
--   e.g. /run if (OG_Haki.Swing() or 9) < 0.5 then CastSpellByName("Healing Touch(Rank 4)") end   (needs your key press)
--
-- Time to kill and out of mana: a sample of health / mana every second in combat, the last 30 kept per unit (fixed
-- tables, made once per unit, so nothing new is made while fighting). The trend line through them (least squares)
-- gives how fast it falls; seconds left = what's left / that speed. A 30 s trend doesn't jump with every crit,
-- regen tick or potion (Geo 11 Dec, ZG: the 10 s count jumped, and mana restarted at each regen tick).
-- Starts again: time to kill on a new target or a big heal on the mob (over 20 %: evade, new phase);
-- mana when the player changes or a fight starts. Needs 5 samples first.
-- Cast finish: Nampower's UNIT_CASTEVENT (caster guid, target guid, START/CAST/FAIL/CHANNEL, spell id, ms):
-- START or CHANNEL stores the end time by caster guid; CAST or FAIL clears it. Cleared when combat ends.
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

-- ---------- time to kill, out of mana: 10 samples a unit, one a second ----------
local N, NEEDS = 30, 5
-- 12 Dec (speed): the 30 slots are made at once, so filling a ring later makes no garbage (the tables grew as they
-- filled, for each of the 45 rings)
local function ring()
  local r = { t = {}, v = {}, n = 0, i = 0, key = nil }
  for k = 1, N do r.t[k] = 0; r.v[k] = 0 end
  return r
end
local function push(r, t, v)
  r.i = math.mod(r.i, N) + 1; r.t[r.i] = t; r.v[r.i] = v
  if r.n < N then r.n = r.n + 1 end
end
local function clear(r) r.n, r.i = 0, 0 end
-- seconds until the value reaches 0 on the trend of the kept samples, or nil while it isn't falling
local function eta(r, now)
  if r.n < NEEDS then return nil end
  local st, sv = 0, 0
  for k = 1, r.n do st = st + r.t[k]; sv = sv + r.v[k] end
  local tm, vm = st / r.n, sv / r.n
  local num, den = 0, 0
  for k = 1, r.n do local dt = r.t[k] - tm; num = num + dt * (r.v[k] - vm); den = den + dt * dt end
  if den <= 0 then return nil end
  local fall = -num / den              -- per second
  if fall <= 0 then return nil end
  local left = r.v[r.i] / fall - (now - r.t[r.i])
  if left < 0 then left = 0 end
  return left
end
H.Eta = eta   -- tests

local hpR = ring()          -- your target's health (by name: it starts again when the target changes)
local manaR = {}            -- unit -> ring, for you and your group
local GROUP = { "player" }
for i = 1, 4 do table.insert(GROUP, "party" .. i) end
for i = 1, 40 do table.insert(GROUP, "raid" .. i) end
for _, u in ipairs(GROUP) do manaR[u] = ring() end

function H.TimeToKill(unit)
  if not H.On("ttk") then return nil end
  unit = unit or "target"
  if unit ~= "target" or not tname then return nil end
  return eta(hpR, GetTime())
end
function H.ManaLeft(unit)
  if not H.On("mana") then return nil end
  local r = manaR[unit or "player"]
  if not r or not UnitExists(unit or "player") then return nil end
  if UnitPowerType and UnitPowerType(unit or "player") ~= 0 then return nil end   -- not on mana now (a form)
  return eta(r, GetTime())
end
function H.NeedsMana()
  if not H.On("mana") then return nil end
  local best, bu
  local now = GetTime()
  for _, u in ipairs(GROUP) do
    if UnitExists(u) and not (UnitIsDeadOrGhost and UnitIsDeadOrGhost(u)) and (not UnitPowerType or UnitPowerType(u) == 0) then
      local s = eta(manaR[u], now)
      if s and (not best or s < best) then best, bu = s, u end
    end
  end
  if bu then return bu, UnitName(bu), best end
  return nil
end
local function sample()
  local now = GetTime()
  if tname and H.On("ttk") then
    local h, hm = UnitHealth("target") or 0, UnitHealthMax and UnitHealthMax("target") or 100
    if hpR.n > 0 and h - hpR.v[hpR.i] > 0.2 * (hm > 0 and hm or 100) then clear(hpR) end   -- evade, new phase
    push(hpR, now, h)
  end
  if H.On("mana") and UnitAffectingCombat and UnitAffectingCombat("player") then
    for _, u in ipairs(GROUP) do
      local r = manaR[u]
      if UnitExists(u) then
        local name = UnitName(u)
        if r.key ~= name then clear(r); r.key = name end   -- someone new in that place
        push(r, now, UnitMana(u) or 0)
      elseif r.n > 0 then clear(r); r.key = nil end
    end
  end
end
H.Sample = sample

-- ---------- cast finish ----------
local castEnd, castSpell = {}, {}   -- caster guid -> end time, spell id
local function castName(id)
  if type(SpellInfo) == "function" then local ok, n = pcall(SpellInfo, id); if ok and type(n) == "string" then return n end end
  return id and tostring(id) or nil
end
function H.CastLeft(unit)
  if not H.On("cast") then return nil end
  local _, g = UnitExists(unit or "target")
  local e = g and castEnd[g]
  if not e then return nil end
  local left = e - GetTime()
  if left < 0 then castEnd[g] = nil; return nil end
  return left, castName(castSpell[g])
end
-- 12 Dec (speed): most of these events in a raid are melee swings (MAINHAND, OFFHAND) and finished casts of
-- someone who was never seen starting one; both leave at the first test, before the settings are read
function H.CastEvent(src, what, id, ms)
  if what == "START" or what == "CHANNEL" then
    if not src or not H.On("cast") then return end
    castEnd[src] = GetTime() + (tonumber(ms) or 0) / 1000; castSpell[src] = id
  elseif what == "CAST" or what == "FAIL" then
    if src and castEnd[src] then castEnd[src] = nil; castSpell[src] = nil end
  end
end
local function clearCasts() for g in pairs(castEnd) do castEnd[g] = nil; castSpell[g] = nil end end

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
H.frame = ev
local EVENTS = {
  "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_MISSES",
  "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_MISSES",
  "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_MISSES",
  "PLAYER_TARGET_CHANGED", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
}
for _, e in ipairs(EVENTS) do ev:RegisterEvent(e) end
pcall(function() ev:RegisterEvent("UNIT_CASTEVENT") end)   -- Nampower / SuperWoW
ev:SetScript("OnEvent", function()
  if event == "UNIT_CASTEVENT" then
    H.CastEvent(arg1, arg3, arg4, arg5)
  elseif event == "PLAYER_TARGET_CHANGED" then
    tname = enemyTarget(); ttname = tname and UnitName("targettarget") or nil; reset()
    hpR.n, hpR.i = 0, 0
  elseif event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_REGEN_ENABLED" then
    reset()
    if event == "PLAYER_REGEN_ENABLED" then clearCasts()
    else for _, u in ipairs(GROUP) do clear(manaR[u]) end end   -- a new fight: mana counts from its start
  else
    line(arg1)
  end
end)
-- your target's target can change without an event: look every 0.1 s
local acc, sec = 0, 0
ev:SetScript("OnUpdate", function()
  acc = acc + (arg1 or 0)
  if acc < 0.1 then return end
  sec = sec + acc
  acc = 0
  if sec >= 1 then sec = 0; sample() end
  if not tname then return end
  local tt = UnitName("targettarget")
  if tt ~= ttname then ttname = tt; reset() end
end)
OG_Switch.Add("haki", ev, EVENTS, { "UNIT_CASTEVENT" })
-- off: everything it knew is dropped, so other add-ons and macros asking it get nothing instead of old numbers
OG_Switch.OnSwitch("haki", function(on)
  tname, ttname = nil, nil; reset(); clearCasts()
  hpR.n, hpR.i = 0, 0
  for _, u in ipairs(GROUP) do if manaR[u] then clear(manaR[u]) end end
  if on then tname = enemyTarget(); ttname = tname and UnitName("targettarget") or nil end
end)

-- Ground rings (test build, Geo 15 Dec, option 1). patch-R.mpq (tools/patch/build_rings.py) gives the creatures in
-- OG_RINGS (RingData.lua) 4 copies of their model: the aggro ring at 4 red steps (0 outline, 1 = 30 %, 2 = 60 %,
-- 3 = full) and the attack reach ring. Every 0.1 s Haki looks at your target and mouse-over (and keeps the mobs it
-- saw by GUID with SuperWoW); for a mob with rings it picks the step from your distance (GeoXP distanceBetween) and
-- swaps its model with VanillaHelpers' SetUnitDisplayID, only when the step changes:
--   farther than aggro + start: 0 · within aggro + start: 1 · within aggro + start / 2: 2 · inside aggro: 3.
-- On by default in this test build; /og rings on | off | <yd>. start = 10 yd by default (db().ringStart). Off: every mob goes back to the model the server gave.
-- Without patch-R nothing shows (the new display ids don't exist); without VanillaHelpers nothing is swapped.
local RINGS = OG_RINGS or {}
local REV = {}   -- step display id -> the mob's own display id
for did, r in pairs(RINGS) do for _, id in ipairs(r.ids) do REV[id] = did end end
local seen = {}  -- guid (or unit) -> { did = own display, step = step applied }
H.ringSeen = seen   -- tests
local function ringsOn() return db().rings ~= false end   -- on unless switched off (test build)
function H.RingsOn() return ringsOn() end
local function displayOf(u)
  if not UnitDisplayInfo then return nil end
  local ok, a = pcall(UnitDisplayInfo, u)
  if not ok then return nil end
  if type(a) == "table" then a = a.displayID or a.displayId or a[1] end
  return tonumber(a)
end
local function setDisplay(u, id)
  if SetUnitDisplayID then pcall(SetUnitDisplayID, u, id) end
end
function H.RingStep(d, aggro, start)
  if not d then return 0 end
  start = start or 10
  if d <= aggro then return 3 elseif d <= aggro + start / 2 then return 2 elseif d <= aggro + start then return 1 end
  return 0
end
local RUNITS = { "target", "mouseover" }
local function ringUnit(u, key)
  if not UnitExists(u) or (UnitIsDeadOrGhost and UnitIsDeadOrGhost(u)) then return false end
  local s = seen[key]
  local did = s and s.did
  if not did then
    local cur = displayOf(u)
    did = cur and (REV[cur] or cur)
    if not did or not RINGS[did] then return false end
    s = { did = did, step = -1 }; seen[key] = s
  end
  local r = RINGS[did]
  local d = GeoXP and GeoXP("distanceBetween", "player", u)
  local step = H.RingStep(d, r.aggro, db().ringStart or 10)
  if step ~= s.step then s.step = step; setDisplay(u, r.ids[step + 1]) end
  return true
end
local function ringsTick()
  local done = {}
  for _, u in ipairs(RUNITS) do
    local _, g = UnitExists(u)
    local key = (type(g) == "string" and g ~= "") and g or u
    if not done[key] and ringUnit(u, key) then done[key] = true end
  end
  -- mobs seen before, by GUID (SuperWoW lets a GUID stand for a unit); gone or dead ones are dropped
  for key in pairs(seen) do
    if not done[key] and key ~= "target" and key ~= "mouseover" then
      if not ringUnit(key, key) then seen[key] = nil end
    end
  end
end
local function ringsReset()
  for key in pairs(seen) do
    if UnitExists(key) then setDisplay(key, nil) end
    seen[key] = nil
  end
end
H.RingsReset = ringsReset
function H.SetRings(on)
  if on then db().rings = nil else db().rings = false end
  if not on then ringsReset() end
end
local rf = CreateFrame("Frame")
H.ringFrame = rf
local racc = 0
rf:SetScript("OnUpdate", function()
  racc = racc + (arg1 or 0)
  if racc < 0.1 then return end
  racc = 0
  if ringsOn() then ringsTick() end
end)
OG_Switch.Add("haki", rf, {})
OG_Switch.OnSwitch("haki", function(on) if not on then ringsReset() end end)

-- /og haki: what Haki knows now, and the time it takes
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end
function H.Slash()
  if not OG_Switch.Check("haki") then return end
  local m = H.ms
  local cost = m.n > 0 and (" " .. OG_L("(%.2f ms)", m.max)) or ""
  if H.On("swing") then
    if not tname then say(OG_L("Haki: no target."))
    elseif ng < NEED then say(OG_L("Haki: %s, %d of %d hits seen.", tname, ng + (last and 1 or 0), NEED + 1) .. cost)
    else
      local left = H.Swing()
      say(OG_L("Haki: %s hits every %.1f s. Next in %s.", tname, median(), left and string.format("%.1f s", left) or "—") .. cost)
    end
  end
  local k = H.TimeToKill()
  if k then say(OG_L("Haki: %s dies in %d s.", tname, math.floor(k + 0.5))) end
  local c, sp = H.CastLeft()
  if c then say(OG_L("Haki: %s casts %s, %.1f s left.", tname or "?", sp or "?", c)) end
  local mana = H.ManaLeft()
  if mana then say(OG_L("Haki: your mana lasts %d s.", math.floor(mana + 0.5))) end
  local _, who, s = H.NeedsMana()
  if who then say(OG_L("Haki: %s runs out of mana first (%d s).", who, math.floor(s + 0.5))) end
end
local oldSlash = SlashCmdList["OCTOGEAR"]
if oldSlash then
  SlashCmdList["OCTOGEAR"] = function(msg)
    local _, _, cmd = string.find(string.lower(msg or ""), "^(%S*)")
    if cmd == "haki" then H.Slash()
    elseif cmd == "rings" then
      local _, _, arg = string.find(string.lower(msg or ""), "^%S+%s+(%S+)")
      if arg == "on" then H.SetRings(true) elseif arg == "off" then H.SetRings(false)
      elseif tonumber(arg or "") then db().ringStart = math.max(0, math.min(40, tonumber(arg))) end
      local cnt = 0
      for _ in pairs(seen) do cnt = cnt + 1 end
      say(OG_L("Haki rings: %s, red starts %d yd outside, %d mob(s) with rings now.", ringsOn() and OG_L("on") or OG_L("off"),
        db().ringStart or 10, cnt) .. ((SetUnitDisplayID and UnitDisplayInfo) and "" or (" " .. OG_L("Needs VanillaHelpers."))))
    else oldSlash(msg) end
  end
end
