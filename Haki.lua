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

-- Ground rings (Geo 15 Dec, v3). patch-R.mpq (tools/patch/build_rings.py) draws two lines under the creatures in
-- OG_RINGS (RingData.lua): orange = attack range, red = aggro range. The game can't change a creature's look while it
-- runs, so there is one patch per choice (both, attack range only, aggro only, none). Settings › Rings stores the choice
-- as OctoGearDB.haki.ringsPatch; "Switch rings.command" (Claude outputs/rings-patch) reads it after the game is closed
-- and puts that patch in Data. Haki off: none.
-- The true attack range is worked out live from the server's numbers (nampower GetUnitField "combatReach"):
-- centre to centre max(5, your reach + its reach + 4/3). /og rings prints it, and how far you are from it (UnitXP's
-- own melee check, "meleeAutoAttack": 0 = you can hit).
local RKEY = { reach = "ringReach", aggro = "ringAggro" }
local VNAME = { "both", "reach", "aggro", "none" }
-- The whole ring feature (switches, Reach line, /og rings, range log, mob notes) runs only when RingData.lua is
-- loaded (OG_RINGS). 15 Dec: RingData.lua is no longer part of OctoGear (rings moved to the separate add-on
-- OctoGear - Rings), so all of this stays off.
function H.RingsBuilt() return OG_RINGS ~= nil end
function H.RingOn(which) return OG_RINGS ~= nil and db()[RKEY[which]] ~= false end   -- on unless switched off
function H.RingVariant()   -- 1 both, 2 attack range only, 3 aggro only, 4 none
  if not OG_Switch.On("haki") then return 4 end
  local r, a = H.RingOn("reach"), H.RingOn("aggro")
  if r and a then return 1 elseif r then return 2 elseif a then return 3 end
  return 4
end
local function sayRings(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end
function H.RingsApply(quiet)   -- store the choice; tell how to apply it when it changed
  if not OG_RINGS then return nil end
  local v = VNAME[H.RingVariant()]
  local d = db()
  if d.ringsPatch == v then return v end
  d.ringsPatch = v
  if not quiet then sayRings(OG_L("Rings: quit the game, run Switch rings.command, then start the game again.")) end
  return v
end
function H.SetRing(which, on)
  if on then db()[RKEY[which]] = nil else db()[RKEY[which]] = false end
  H.RingsApply()
end
local rf = CreateFrame("Frame")
H.ringFrame = rf
rf:RegisterEvent("VARIABLES_LOADED")
rf:SetScript("OnEvent", function() rf:UnregisterAllEvents(); H.RingsApply(true) end)
OG_Switch.OnSwitch("haki", function() H.RingsApply() end)

local function field(u, f)
  if not GetUnitField then return nil end
  local ok, v = pcall(GetUnitField, u, f)
  if ok then return tonumber(v) end
end
function H.Reach(u)   -- yd, centre to centre, you can hit u from; your combat reach; its combat reach
  local a, b = field("player", "combatReach"), field(u, "combatReach")
  if not a or not b then return nil end
  return math.max(5, a + b + 4 / 3), a, b
end
function H.AggroRange(u)   -- about: 20 yd at the same level, 1 yd per level between you, 5 to 45
  local pl, tl = UnitLevel("player"), UnitLevel(u)
  if not pl or not tl then return nil end
  if tl < 0 then tl = pl + 3 end   -- "??" = a boss, 3 levels above
  return math.max(5, math.min(45, 20 + tl - pl)), tl, pl
end
function H.MeleeShort(u)   -- yd you are too far for a melee hit (0 = you can hit)
  return GeoXP and GeoXP("distanceBetween", "player", u, "meleeAutoAttack")
end

-- Mob sizes (Geo 15 Dec): every enemy you target, its numbers as the server sends them, so ring sizes are worked out
-- from the game's own data, never guessed: name -> "display,combat reach,bounding radius,level,classification,scale".
-- Scale comes from nampower's GetUnitData when it has it. Kept to 3000 mobs. tools/patch/build_rings.py reads it.
local mc = CreateFrame("Frame")
H.mobFrame = mc
local function dataScale(u)
  if not GetUnitData then return "" end
  local ok, t = pcall(GetUnitData, u)
  if not ok or type(t) ~= "table" then return "" end
  local d = db()
  if not d.unitDataKeys then   -- once: which names nampower gives, to find the scale field
    local ks = {}
    for k in pairs(t) do table.insert(ks, tostring(k)) end
    table.sort(ks); d.unitDataKeys = table.concat(ks, " ")
  end
  local v = t.scale or t.scaleX or t.objectScale or t.fscale
  return v and string.format("%.3f", v) or ""
end
function H.NoteMob(u)
  u = u or "target"
  if not UnitExists(u) or UnitIsPlayer(u) or not (UnitCanAttack and UnitCanAttack("player", u)) then return nil end
  local disp, cr, br = field(u, "displayId"), field(u, "combatReach"), field(u, "boundingRadius")
  if not disp or not cr then return nil end
  local d = db()
  d.mobs = d.mobs or {}
  local name = UnitName(u) or "?"
  if not d.mobs[name] then
    d.mobCount = (d.mobCount or 0) + 1
    if d.mobCount > 3000 then return nil end
  end
  d.mobs[name] = string.format("%d,%.3f,%.3f,%s,%s,%s", disp, cr, br or 0, tostring(UnitLevel(u) or ""),
    UnitClassification and UnitClassification(u) or "", dataScale(u))
  return d.mobs[name]
end
if OG_RINGS then
  mc:RegisterEvent("PLAYER_TARGET_CHANGED")
  mc:SetScript("OnEvent", function() H.NoteMob("target") end)
  OG_Switch.Add("haki", mc, { "PLAYER_TARGET_CHANGED" })
end

-- Range log (Geo 15 Dec): /og rings log starts it. Every 0.2 s while you have a target it stores UnitXP's distance
-- modes, and between two samples whether a melee swing of yours landed ("h"), the game said "too far" ("f") or your
-- target swung at you ("m"). The target line also has its display id and yours (form), so rings can be sized per mob.
-- Stops by itself after 1500 samples (5 min) or with /og rings log again. Saved in OctoGearDB.haki.rangeLog; Claude
-- reads it from the save file after a /reload and works out where the true edge is.
local lf = CreateFrame("Frame")
H.logFrame = lf
local lacc, lev = 0, ""
local function xr(m) local v = GeoXP and GeoXP("distanceBetween", "player", "target", m); return v and string.format("%.3f", v) or "" end
local function fr(u, k) local v = field(u, k); return v and string.format("%.3f", v) or "" end
local function logStop(why)
  lf:UnregisterAllEvents(); lf:SetScript("OnUpdate", nil); lf:SetScript("OnEvent", nil)
  local L = db().rangeLog
  local n = L and table.getn(L.s) or 0
  DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("Range log stopped (%s): %d samples. Type /reload so Claude can read it.", why, n))
end
local function logStart()
  local L = { started = date and date("%Y-%m-%d %H:%M:%S") or "", s = {}, t = {} }
  db().rangeLog = L
  lacc, lev = 0, ""
  lf:RegisterEvent("UI_ERROR_MESSAGE"); lf:RegisterEvent("CHAT_MSG_COMBAT_SELF_HITS"); lf:RegisterEvent("CHAT_MSG_COMBAT_SELF_MISSES")
  lf:RegisterEvent("CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS"); lf:RegisterEvent("CHAT_MSG_COMBAT_CREATURE_VS_SELF_MISSES")
  lf:SetScript("OnEvent", function()   -- f: "too far" · h: your swing · m: your target's swing at you
    if event == "UI_ERROR_MESSAGE" then
      if arg1 and string.find(string.lower(arg1), "too far") then lev = lev .. "f" end
    elseif string.find(event, "CREATURE_VS_SELF") then
      local n = UnitName("target")
      if n and arg1 and string.find(arg1, n, 1, true) == 1 then lev = lev .. "m" end
    else lev = lev .. "h" end
  end)
  lf:SetScript("OnUpdate", function()
    lacc = lacc + (arg1 or 0)
    if lacc < 0.2 then return end
    lacc = 0
    if not UnitExists("target") then return end
    local name = UnitName("target") or "?"
    if L.t[table.getn(L.t)] ~= name then
      table.insert(L.t, name)
      table.insert(L.s, "T," .. name .. "," .. fr("player", "boundingRadius") .. "," .. fr("target", "boundingRadius") .. ","
        .. fr("player", "combatReach") .. "," .. fr("target", "combatReach") .. "," .. (UnitLevel("target") or "") .. ","
        .. fr("target", "displayId") .. "," .. fr("player", "displayId") .. "," .. (UnitClassification and UnitClassification("target") or ""))
    end
    table.insert(L.s, string.format("%.1f", GetTime()) .. "," .. xr(nil) .. "," .. xr("ranged") .. "," .. xr("AoE") .. ","
      .. xr("chains") .. "," .. xr("meleeAutoAttack") .. "," .. lev)
    lev = ""
    if table.getn(L.s) >= 1500 then logStop("full") end
  end)
  DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("Range log on. Auto-attack the dummy and walk slowly in and out of range a few times."))
end
function H.RangeLog()
  if lf:GetScript("OnUpdate") then logStop("by you") else logStart() end
end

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
    elseif cmd == "rings" and OG_RINGS then
      local _, _, w, arg = string.find(string.lower(msg or ""), "^%S+%s+(%S+)%s*(%S*)")
      if w == "log" then H.RangeLog(); return end
      if RKEY[w or ""] and (arg == "on" or arg == "off") then H.SetRing(w, arg == "on") end
      say(OG_L("Rings: attack range %s, aggro %s.", H.RingOn("reach") and OG_L("on") or OG_L("off"),
        H.RingOn("aggro") and OG_L("on") or OG_L("off")))
      if UnitExists("target") then
        local R, a, b = H.Reach("target")
        local short = H.MeleeShort("target")
        local now = short and (short <= 0 and OG_L("You can hit it now.") or OG_L("You are %.1f yd too far.", short)) or ""
        if R then
          say(OG_L("%s: you can hit it from %.1f yd, centre to centre (your reach %.2f + its %.2f + 1.33, at least 5).",
            UnitName("target") or "?", R, a, b) .. " " .. now)
          say(OG_L("Nose line (orange ring): %.1f yd from its centre.", R - a))
        else say(OG_L("True attack range needs nampower.") .. " " .. now) end
        -- raw numbers to pin the true edge (Geo 15 Dec): bounding radii and UnitXP's distance modes
        local function xd(m) local v = GeoXP and GeoXP("distanceBetween", "player", "target", m); return v and string.format("%.2f", v) or "?" end
        local function fv(u, k) local v = field(u, k); return v and string.format("%.2f", v) or "?" end
        say("measure: br " .. fv("player", "boundingRadius") .. " / " .. fv("target", "boundingRadius") .. ", cr " .. fv("player", "combatReach")
          .. " / " .. fv("target", "combatReach") .. ", ranged " .. xd("ranged") .. ", AoE " .. xd("AoE") .. ", chains " .. xd("chains")
          .. ", melee " .. xd("meleeAutoAttack"))
        local ag, tl, pl = H.AggroRange("target")
        if ag then say(OG_L("Aggro: about %d yd (it is level %d, you %d).", ag, tl, pl)) end
      end
    else oldSlash(msg) end
  end
end
