-- OctoGear: fight log (WoW 1.12 / Lua 5.0)
-- /og log [name]  starts a log (for a whole raid or dungeon).
-- While one is on: /og log shows it is still on, /og log stop stops it, /og log <new name> saves it and starts a new one.
-- While a log is on, every time you enter and leave combat is saved as one fight, with:
--   every spell you cast (with SuperWoW), your damage per ability and its full hit table, damage per target and what it was immune to,
--   damage you took by enemy and ability, your deaths with the hits before them,
--   consumables you used, and how long your buffs and debuffs were up.
-- The log lives in SavedVariables while it runs, so a /reload or disconnect does not lose it.

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end
-- 6.0 (addendum 1): log, scan and upload lines show on the status strip only, not in chat
local function quiet() end
-- a big message in the middle of the screen as well as in chat
local function shout(msg)
  say(msg)
  pcall(function() UIErrorsFrame:AddMessage(OG_L("Octo log: %s", msg), 0.62, 0.48, 0.92, 1, 8) end)
end
local function since(t) return t and date("%H:%M", t) or "?" end
local MAX_LOGS = 20   -- 6.1.2: was 10; whole records are capped apart from this (KEEP_FULL in Raw.lua)
local PAUSE_STOP = 300   -- 6.1.2 (Geo): a paused log stops by itself after 5 minutes outside
local SHORT_EMPTY = 60   -- 6.1.2: a log with no fights that lasted under a minute isn't kept
local MAX_FIGHTS = 400
local MAX_NAMES = 200
local LAST_HITS = 8

-- 6.1.2: dungeon bosses count too. The game marks only raid bosses "worldboss"; BossData.lua has every raid,
-- dungeon and world boss name (from Atlas-CFM), plus the world bosses in OG_DATA.WBOSS.
-- 15 Dec (task 6, Geo 13 Dec): Snowball (Winter Veil Vale world boss, id 50112) isn't in the site's world boss list
-- yet, so no log started for it. Added here until the site's list has it; Meter's boss check reads the same list.
-- SiteData.lua loads after this file and sets the list, so it's added at login and before each check builds its set.
local function addSnowball()
  if not OG_DATA then return end
  OG_DATA.WBOSS = OG_DATA.WBOSS or {}
  for _, n in ipairs(OG_DATA.WBOSS) do if n == "Snowball" then return end end
  table.insert(OG_DATA.WBOSS, "Snowball")
end
OG_AddSnowball = addSnowball
do
  local sf = CreateFrame("Frame")
  sf:RegisterEvent("PLAYER_LOGIN")
  sf:SetScript("OnEvent", function() addSnowball() end)
end
local bossSet
local function isBossName(name)
  if not name then return false end
  if not bossSet then
    bossSet = {}
    addSnowball()
    for _, n in ipairs(OG_BOSSNAMES or {}) do bossSet[n] = true end
    for _, n in ipairs(OG_DATA and OG_DATA.WBOSS or {}) do bossSet[n] = true end
  end
  return bossSet[name] or false
end
OG_IsBossName = isBossName
local function trimLogs(c)
  while table.getn(c.logs) > MAX_LOGS do table.remove(c.logs, 1) end
end

local LOG = nil     -- the running log (a table inside OctoGearDB, so it survives /reload)
local F = nil       -- the running fight
local T0 = 0        -- GetTime() when the fight started
local recent = {}   -- last hits you took, for deaths
local pending = {}  -- consumables used out of combat, added to the next fight as pre-pull
local active = {}   -- buffs and debuffs on you right now: name -> { since = GetTime(), debuff = bool }

local function now() return GetTime() - T0 end
local function r1(x) return math.floor(x * 10 + 0.5) / 10 end
local function count(t) local n = 0; for _ in pairs(t) do n = n + 1 end; return n end
local function charKey() return (UnitName("player") or "?") .. " - " .. (GetRealmName() or "?") end
local function charDB()
  local db = OctoGearDB
  if type(db) ~= "table" then return nil end
  db.chars = db.chars or {}
  local key = charKey()
  db.chars[key] = db.chars[key] or { name = UnitName("player"), realm = GetRealmName() }
  return db.chars[key]
end

-- ---------- reading your buffs and debuffs ----------
local tip = CreateFrame("GameTooltip", "OPEFightTip", nil, "GameTooltipTemplate")
tip:SetOwner(WorldFrame, "ANCHOR_NONE")
local function auraNames(debuff)
  local out, i = {}, 1
  while true do
    local tex = debuff and UnitDebuff("player", i) or UnitBuff("player", i)
    if not tex then break end
    tip:ClearLines()
    if debuff then tip:SetUnitDebuff("player", i) else tip:SetUnitBuff("player", i) end
    local fs = getglobal("OPEFightTipTextLeft1")
    local n = fs and fs:GetText()
    if n then out[n] = true end
    i = i + 1
    if i > 40 then break end
  end
  return out
end

-- ---------- per-fight tables ----------
local function newAb() return { u = 0, n = 0, h = 0, c = 0, ms = 0, dg = 0, pr = 0, bl = 0, rs = 0, gl = 0, im = 0, d = 0, t = 0, td = 0, cd = 0 } end
local function abOf(name)
  local a = F.ab[name]
  if not a then
    if count(F.ab) >= MAX_NAMES then return nil end
    a = newAb(); F.ab[name] = a
  end
  return a
end
local function tgOf(who)
  if not who or who == "" or who == "you" then return nil end
  local x = F.tg[who]
  if not x then
    if count(F.tg) >= MAX_NAMES then return nil end
    x = { d = 0, tk = {}, im = {}, boss = isBossName(who) and 1 or nil }
    F.tg[who] = x
  end
  if UnitName("target") == who then
    if not x.boss and UnitClassification and UnitClassification("target") == "worldboss" and not (OG_IsDummy and OG_IsDummy(who)) then x.boss = 1 end
    if not x.id and UnitExists then
      local _, guid = UnitExists("target")
      if type(guid) == "string" and string.sub(guid, 1, 2) == "0x" and string.len(guid) >= 12 then
        local id = tonumber(string.sub(guid, 7, 12), 16)
        if id and id > 0 then x.id = id end
      end
    end
  end
  return x
end
local function takenOf(src, spell)
  local key = (src or "?") .. "|" .. (spell or "Melee")
  local x = F.tk[key]
  if not x then
    if count(F.tk) >= MAX_NAMES then return nil end
    x = { s = src or "?", a = spell or "Melee", n = 0, d = 0, c = 0, ms = 0 }
    F.tk[key] = x
  end
  return x
end

-- ---------- 6.2.2 (Geo 15 Dec): one fight clock for the whole group ----------
-- A fight starts the moment anyone in your group (or a pet) is in combat, the first to pull, and ends the moment
-- nobody is. Your own fight record, the Fights tab and the meter all use this clock, so DPS is the same everywhere.
local GF = { on = false, start = nil, stop = nil }
OG_GroupFight = GF
local function groupInCombat()
  if GF.me or UnitAffectingCombat("player") or UnitAffectingCombat("pet") then return true end
  local nr = GetNumRaidMembers and GetNumRaidMembers() or 0
  for i = 1, nr do if UnitAffectingCombat("raid" .. i) or UnitAffectingCombat("raidpet" .. i) then return true end end
  if nr == 0 then
    for i = 1, (GetNumPartyMembers and GetNumPartyMembers() or 0) do
      if UnitAffectingCombat("party" .. i) or UnitAffectingCombat("partypet" .. i) then return true end
    end
  end
  return false
end
GF.InCombat = groupInCombat
function GF.Running() return GF.on end
-- the start of the fight going on now (GetTime), or nil
function GF.Start() return GF.on and GF.start or nil end
local startFight, endFight
-- the first hit from anyone in the group (the meter calls this) or the first one in combat starts it
local function gfBegin(at)
  if GF.on then return end
  GF.on, GF.start, GF.stop, GF.quiet = true, at or GetTime(), nil, nil
  if LOG and not LOG.paused and not F then startFight() end
end
-- the end: the first moment nobody was in combat (stop), seen twice in a row so a hit before the combat flag
-- doesn't end it at once
local function gfEnd(at)
  if not GF.on then return end
  GF.on, GF.stop, GF.quiet = false, at or GetTime(), nil
  if F then endFight() end
end
GF.Begin, GF.End = gfBegin, gfEnd   -- tests

startFight = function()
  T0 = GF.Start() or GetTime()
  recent = {}
  F = { at = time() - math.floor(GetTime() - T0 + 0.5), zone = GetRealZoneText and GetRealZoneText() or "", ab = {}, tg = {}, tk = {}, deaths = {}, cons = {}, aura = {}, dur = 0, dmg = 0, taken = 0 }
  if UnitAffectingCombat("player") then F.mine = true end
  F.gclock = 1   -- the group fight clock's time (old logs get theirs from the record: UI_Players.lua)
  for _, c in ipairs(pending) do c.t = -1; table.insert(F.cons, c) end
  pending = {}
  active = {}
  for n in pairs(auraNames(false)) do active[n] = { since = GetTime() } end
  for n in pairs(auraNames(true)) do active[n] = { since = GetTime(), debuff = true } end
end
-- Octo writes stacks as "Frailty (1)" when they land but "Frailty" when they fade: keep one name
local function auraName(n) return (string.gsub(n or "", " %(%d+%)$", "")) end
local function closeAura(n)
  local a = active[n]
  if not a or not F then active[n] = nil return end
  local x = F.aura[n] or { s = 0, debuff = a.debuff and 1 or nil, n = 0 }
  x.s = x.s + (GetTime() - a.since)
  x.n = x.n + 1
  F.aura[n] = x
  active[n] = nil
end
local function fightName(f)
  local boss, best, bd = nil, nil, -1
  for who, x in pairs(f.tg) do
    if x.boss and not boss then boss = who end
    if x.d > bd then best, bd = who, x.d end
  end
  local name = boss or best or "Fight"
  local others = count(f.tg) - 1
  if not boss and others > 0 then name = name .. " +" .. others end
  return name, boss and 1 or nil
end
-- 6.0.2 (addendum 5 §7.7): a consumable used from a macro reaches the fight only as a cast (Juju Flurry x2 in the
-- Onyxia fight of 3 Dec). Any cast that did no damage and has the name of an item in your bags that you don't wear
-- goes into cons too, once per cast, unless cons already has that item.
local function consFromCasts(f)
  local bag = {}
  for b = 0, 4 do
    for sl = 1, (GetContainerNumSlots(b) or 0) do
      local link = GetContainerItemLink(b, sl)
      local _, _, n = string.find(link or "", "%[(.-)%]")
      local _, _, id = string.find(link or "", "item:(%d+)")
      if n and not bag[n] then
        local _, _, _, _, _, _, _, loc = GetItemInfo(tonumber(id) or 0)
        if not loc or loc == "" then bag[n] = tonumber(id) end
      end
    end
  end
  local have = {}
  for _, c in ipairs(f.cons) do have[c.n or ""] = true end
  for name, a in pairs(f.ab) do
    if (a.u or 0) > 0 and (a.d or 0) == 0 and bag[name] and not have[name] then
      for i = 1, a.u do table.insert(f.cons, { n = name, id = bag[name], t = -1 }) end
    end
  end
end
-- 6.1.7 (item 16): the fight that just ended and when, for a "You die." the game sends right after combat ends
local lastEnded
endFight = function()
  if not F then return end
  for n in pairs(active) do closeAura(n) end
  F.dur = r1((GF.stop and GF.stop >= T0 and not GF.on) and (GF.stop - T0) or (GetTime() - T0))
  for _, x in pairs(F.aura) do x.s = r1(x.s) end
  -- drop zero counts so a long raid keeps the saved file small
  local function trim(t) for _, x in pairs(t) do for k, v in pairs(x) do if v == 0 then x[k] = nil end end end end
  trim(F.ab); trim(F.tk)
  for _, x in pairs(F.tg) do if next(x.tk) == nil then x.tk = nil end if next(x.im) == nil then x.im = nil end end
  -- a group fight you were never in (someone fighting elsewhere) isn't kept
  local kept = F.dur >= 3 and (F.dmg > 0 or F.taken > 0 or (F.heal or 0) > 0 or table.getn(F.deaths) > 0 or F.mine)
  F.mine = nil
  lastEnded = { f = F, at = GetTime(), kept = kept, log = LOG }
  if kept then
    F.name, F.boss = fightName(F)
    consFromCasts(F)
    -- O46: the buffs you used on a boss you killed (Macros.lua): one chat line, kept in the fight for the Fights tab
    if OG_FightDone then pcall(OG_FightDone, F) end
    table.insert(LOG.fights, F)
    while table.getn(LOG.fights) > MAX_FIGHTS do table.remove(LOG.fights, 1) end
    -- the summary also goes into the record (5.9), so the imports folder alone has everything after a crash
    if OG_RawPut and OG_Json then pcall(function() OG_RawPut("F", OG_Json(F)) end) end
  end
  F = nil
end

-- ---------- your damage ----------
-- 6.2.2 (Lead 15 Dec): your damage on a group member or a group pet (mind control, Alchemist's Fire) isn't damage
-- done: the same rule as the Players view and the meter
local function friendly(who) return OG_Meter and OG_Meter.Friendly and OG_Meter.Friendly(who) end
local function myHit(spell, who, amt, crit, glance)
  if not F or friendly(who) then return end
  local a = abOf(spell); if not a then return end
  a.n = a.n + 1; a.h = a.h + 1; a.d = a.d + amt
  if crit then a.c = a.c + 1 end
  if glance then a.gl = a.gl + 1 end
  F.dmg = F.dmg + amt
  local x = tgOf(who); if x then x.d = x.d + amt end
end
local function myTick(spell, who, amt)
  if not F or friendly(who) then return end
  local a = abOf(spell); if not a then return end
  a.t = a.t + 1; a.td = a.td + amt; a.d = a.d + amt
  F.dmg = F.dmg + amt
  local x = tgOf(who)
  if x then x.d = x.d + amt; x.tk[spell] = (x.tk[spell] or 0) + 1 end
end
local function myMiss(spell, who, kind)
  if not F then return end
  local a = abOf(spell); if not a then return end
  a.n = a.n + 1
  a[kind] = (a[kind] or 0) + 1
  if kind == "im" then local x = tgOf(who); if x then x.im[spell] = (x.im[spell] or 0) + 1 end end
end

-- ---------- damage you take ----------
local function took(src, spell, amt, crit, kind)
  if not F then return end
  local x = takenOf(src, spell); if not x then return end
  if kind then x.ms = x.ms + 1 return end
  x.n = x.n + 1; x.d = x.d + amt
  if crit then x.c = x.c + 1 end
  F.taken = F.taken + amt
  table.insert(recent, { t = r1(now()), s = src, a = spell or "Melee", d = amt, c = crit and 1 or nil, hp = UnitHealth("player") })
  if table.getn(recent) > LAST_HITS then table.remove(recent, 1) end
end

local MISS = { dodges = "dg", parries = "pr", blocks = "bl", misses = "ms", evades = "ms", absorbs = "ms" }

local function onMsg(msg)
  if not msg then return end
  local _, spell, who, amt, src, kind
  -- ---- you -> enemy ----
  _, _, spell, who = string.find(msg, "^Your (.-) failed%. (.-) is immune%.")
  if spell then myMiss(spell, who, "im") return end
  _, _, who, spell = string.find(msg, "^(.-) is immune to your (.-)%.")
  if who then myMiss(spell, who, "im") return end
  _, _, who, amt = string.find(msg, "^You hit (.-) for (%d+)")
  if amt then myHit("Auto attack", who, tonumber(amt), false, string.find(msg, "glancing") ~= nil) return end
  _, _, who, amt = string.find(msg, "^You crit (.-) for (%d+)")
  if amt then myHit("Auto attack", who, tonumber(amt), true) return end
  _, _, who = string.find(msg, "^You miss (.-)%.")
  if who then myMiss("Auto attack", who, "ms") return end
  _, _, who, kind = string.find(msg, "^You attack%. (.-) (%a+)%.")
  if who then myMiss("Auto attack", who, MISS[kind] or "ms") return end
  _, _, spell, who, amt = string.find(msg, "^Your (.-) hits (.-) for (%d+)")
  if spell then myHit(spell, who, tonumber(amt), false) return end
  _, _, spell, who, amt = string.find(msg, "^Your (.-) crits (.-) for (%d+)")
  if spell then myHit(spell, who, tonumber(amt), true) return end
  _, _, spell, who = string.find(msg, "^Your (.-) missed (.-)%.")
  if spell then myMiss(spell, who, "ms") return end
  _, _, spell, kind, who = string.find(msg, "^Your (.-) was (%a+) by (.-)%.")
  if spell then
    local k = ({ dodged = "dg", parried = "pr", blocked = "bl", resisted = "rs", evaded = "ms", absorbed = "ms" })[kind] or "ms"
    myMiss(spell, who, k) return
  end
  _, _, spell, who = string.find(msg, "^Your (.-) is parried by (.-)%.")
  if spell then myMiss(spell, who, "pr") return end
  _, _, who, amt, spell = string.find(msg, "^(.-) suffers (%d+) .-damage from your (.-)%.")
  if amt then myTick(spell, who, tonumber(amt)) return end
  -- ---- enemy -> you ----
  _, _, src, spell, amt = string.find(msg, "^(.-)'s (.-) hits you for (%d+)")
  if amt then took(src, spell, tonumber(amt), false) return end
  _, _, src, spell, amt = string.find(msg, "^(.-)'s (.-) crits you for (%d+)")
  if amt then took(src, spell, tonumber(amt), true) return end
  _, _, amt, src, spell = string.find(msg, "^You suffer (%d+) .-damage from (.-)'s (.-)%.")
  if amt then took(src, spell, tonumber(amt), false) return end
  _, _, src, amt = string.find(msg, "^(.-) hits you for (%d+)")
  if amt then took(src, nil, tonumber(amt), false) return end
  _, _, src, amt = string.find(msg, "^(.-) crits you for (%d+)")
  if amt then took(src, nil, tonumber(amt), true) return end
  _, _, src = string.find(msg, "^(.-) misses you%.")
  if src then took(src, nil, 0, false, "ms") return end
  _, _, src = string.find(msg, "^(.-) attacks%. You %a+%.")
  if src then took(src, nil, 0, false, "ms") return end
  _, _, src, spell = string.find(msg, "^(.-)'s (.-) was resisted%.")
  if src then took(src, spell, 0, false, "ms") return end
  _, _, src, spell = string.find(msg, "^(.-)'s (.-) misse?d? you%.")
  if src then took(src, spell, 0, false, "ms") return end
  -- ---- you ----
  if msg == "You die." then
    local last = {}
    for _, h in ipairs(recent) do table.insert(last, h) end
    if F then
      table.insert(F.deaths, { t = r1(now()), last = last })
    elseif lastEnded and GetTime() - lastEnded.at <= 3 and lastEnded.log == LOG then
      -- 6.1.7 (item 16): combat ended a moment before the death line came: it belongs to that fight
      local E = lastEnded.f
      table.insert(E.deaths, { t = E.dur or 0, last = last })
      if not lastEnded.kept and (E.dur or 0) >= 3 then
        E.name, E.boss = fightName(E)
        table.insert(LOG.fights, E)
        while table.getn(LOG.fights) > MAX_FIGHTS do table.remove(LOG.fights, 1) end
        lastEnded.kept = true
      end
    end
    return
  end
  _, _, spell = string.find(msg, "^You are afflicted by (.-)%.")
  if spell then spell = auraName(spell) end
  if spell then if not active[spell] then active[spell] = { since = GetTime(), debuff = true } end return end
  _, _, spell = string.find(msg, "^You gain (.-)%.$")
  if spell then spell = auraName(spell) end
  if spell and not string.find(spell, "^%d") then if not active[spell] then active[spell] = { since = GetTime() } end return end
  _, _, spell = string.find(msg, "^(.-) fades from you%.")
  if spell then closeAura(auraName(spell)) return end
end

-- ---------- consumables: anything you use from your bags ----------
local lastUse = {}   -- item id -> GetTime() of its last counted use
local function usedItem(bag, slot)
  if not LOG then return end
  local link = GetContainerItemLink(bag, slot)
  if not link then return end
  local _, _, name = string.find(link, "%[(.-)%]")
  if not name then return end
  local _, _, id = string.find(link, "item:(%d+)")
  -- 6.0.2 (addendum 5 §7.7): every item you use that you don't wear counts (Jujus aren't typed "Consumable")
  local _, _, _, _, itype, _, _, loc = GetItemInfo(tonumber(id) or 0)
  if (loc and loc ~= "") or itype == "Armor" or itype == "Weapon" then return end
  -- 6.1.9: a press the game refuses isn't a use: not while the item's cooldown runs, and the same item once per 2 s
  -- (a macro pressed again before the cooldown starts counted Juju Flurry 2 to 4 times)
  if GetContainerItemCooldown then
    local st, dur = GetContainerItemCooldown(bag, slot)
    if st and dur and st > 0 and dur > 0 and st + dur - GetTime() > 0 then return end
  end
  local key = tonumber(id) or name
  if lastUse[key] and GetTime() - lastUse[key] < 2 then return end
  lastUse[key] = GetTime()
  local c = { n = name, id = tonumber(id) }
  if F then c.t = r1(now()); table.insert(F.cons, c) else table.insert(pending, c); if table.getn(pending) > 10 then table.remove(pending, 1) end end
end
-- potions on your action bars: read the button's name, then find that item in your bags
local function usedAction(slot)
  if not LOG or not slot or GetActionText(slot) then return end   -- GetActionText is set for macros: skip those
  tip:ClearLines()
  tip:SetAction(slot)
  local fs = getglobal("OPEFightTipTextLeft1")
  local name = fs and fs:GetText()
  if not name then return end
  for bag = 0, 4 do
    for s = 1, GetContainerNumSlots(bag) do
      local link = GetContainerItemLink(bag, s)
      if link and string.find(link, "[" .. name .. "]", 1, true) then usedItem(bag, s) return end
    end
  end
end
local origAction = UseAction
UseAction = function(slot, a2, a3)
  usedAction(slot)
  return origAction(slot, a2, a3)
end
local origUse = UseContainerItem
UseContainerItem = function(bag, slot, a3, a4)
  usedItem(bag, slot)
  return origUse(bag, slot, a3, a4)
end

-- ---------- every spell you cast (SuperWoW): Bash, Feral Charge, Roars and other spells that do no damage ----------
local MYGUID = nil
local preCasts = {}   -- casts in the 3 seconds before combat starts (Feral Charge, a pull) count for that fight
local function myCast(spellId)
  if type(SpellInfo) ~= "function" then return end
  -- 6.1 (addendum 7 §3): a game-mod call is checked and runs through pcall; a wrong answer is skipped quietly
  local ok, name = pcall(SpellInfo, spellId)
  if not ok or type(name) ~= "string" or name == "" then return end
  if not F then
    table.insert(preCasts, { n = name, at = GetTime() })
    if table.getn(preCasts) > 5 then table.remove(preCasts, 1) end
    return
  end
  local a = abOf(name); if a then a.u = a.u + 1 end
end
local function addPreCasts()
  for _, c in ipairs(preCasts) do
    if GetTime() - c.at <= 3 then local a = abOf(c.n); if a then a.u = a.u + 1 end end
  end
  preCasts = {}
end

-- ---------- 5.10: never lose a raid ----------
-- After a crash or a forced restart OctoGear.lua is not written, so the running log was forgotten.
-- A note says which log runs (OctoGear_run.txt in CustomData, octo_run.txt in imports before 6.0): carry on with the same log.
-- ---------- 5.11.3: the saved file can be older than the log ----------
-- OctoGear.lua is only written on /reload, log out or a normal quit. When the game closes without
-- saving, the next login reads an older copy: a log you stopped still says it is running, and a running log
-- counts fewer parts than the imports folder has, so the next part overwrote octo_<t0>_001.txt and the ones after it.
-- Count the part files that are really there, and believe octo_run.txt about whether the log was stopped.
local function partsOnDisk(l)
  if not l or not l.t0 then return end
  -- 6.0: the log's file in CustomData. Its name may not be in the old copy yet: the run note or the name finds it.
  if not l.files and OG_CustomFind then
    local R = OG_RunRead and OG_RunRead()
    if not l.file and R and R.file and R.t0 == math.floor(l.t0) then l.file = R.file end
    local name, n = OG_CustomFind(l)
    if name and n > 0 then l.file = name end
    if n > (l.parts or 0) then
      -- the lines still in the old copy were written into the file already
      l.parts, l.ev, l.full, l.fullParts = n, {}, nil, nil
    end
    if l.file or not ImportFile then return end
  end
  if not ImportFile then return end
  local n = l.parts or 0
  while true do
    local ok, text = pcall(ImportFile, string.format("octo_%d_%03d.txt", math.floor(l.t0), n + 1))
    if not ok or type(text) ~= "string" or text == "" then break end
    n = n + 1
  end
  if n > (l.parts or 0) then
    l.files = {}
    for i = 1, n do table.insert(l.files, string.format("octo_%d_%03d.txt", math.floor(l.t0), i)) end
    -- the lines still in the old copy were written into those parts already
    l.parts, l.ev, l.full, l.fullParts = n, {}, nil, nil
  end
end
local function runStopped()
  local text = OG_RunText and OG_RunText()
  return type(text) == "string" and string.find(text, "^stopped") ~= nil
end
-- 6.1.9 (Geo, 10 Dec): the game calls Kara 10's zone "Tower of Karazhan"; chat and Fights show its Octo name. The log
-- keeps the game's name (the uploader matches on it).
local SHOWN = { ["Tower of Karazhan"] = "Lower Karazhan Halls" }
local function shown(z) return z and (SHOWN[z] or z) end
local RAIDS = { ["Molten Core"] = "mc", ["Onyxia's Lair"] = "ony", ["Blackwing Lair"] = "bwl", ["Zul'Gurub"] = "zg",
  ["Ruins of Ahn'Qiraj"] = "aq20", ["Ahn'Qiraj"] = "aq40", ["Temple of Ahn'Qiraj"] = "aq40", ["Naxxramas"] = "naxx",
  ["Emerald Sanctum"] = "es", ["Karazhan"] = "kara10", ["Tower of Karazhan"] = "kara10", ["Lower Karazhan Halls"] = "kara10" }
-- 6.1.9 (A): on Octo, Karazhan 10 (Moroes, Brood Queen Araxxna, Lord Blackwald II…) runs in the zone "Tower of Karazhan";
-- Kara 40 isn't out yet. When it is, its zone gets "kara40" here and "K40" in Raw.lua.
local function resumeAfterCrash(c)
  local R = OG_RunRead and OG_RunRead()
  if not R or not R.t0 or time() - R.t0 > 8 * 3600 then return end
  c.logs = c.logs or {}
  for _, l in ipairs(c.logs) do if l.t0 and math.floor(l.t0) == R.t0 then return end end
  local files = {}
  if not R.file then for i = 1, R.parts or 0 do table.insert(files, string.format("octo_%d_%03d.txt", R.t0, i)) end end
  LOG = { label = R.label, date = R.date or R.t0, zone = R.zone or "", live = 1, fights = {}, t0 = R.t0,
    parts = R.parts, file = R.file, files = table.getn(files) > 0 and files or nil, ev = {}, resumed = 1 }
  -- a part written after the note (the note is written right after each part, so this is rare)
  if R.file then partsOnDisk(LOG) end
  -- 6.0.1: a log that started by itself in an instance is named after it; it pauses and resumes again
  if R.zone and R.zone ~= "" and R.label == (RAIDS[R.zone] or R.zone) then LOG.kind = "inst"; LOG.inst = R.zone end
  table.insert(c.logs, LOG)
  trimLogs(c)
  if OG_ClientInfo then LOG.client = OG_ClientInfo() end
  if LoggingCombat and not LoggingCombat() then LoggingCombat(1); LOG.cl = 1 end
  quiet("\"" .. (LOG.label or "log") .. "\" carries on after the game closed (since " .. since(LOG.date) .. "). /og log stop stops it.")
end
-- ---------- 6.0.1 (addendum 3): recording starts, pauses and stops by itself ----------
-- Raids and dungeons: entering one starts a log named after it. Leaving pauses it; coming back to the same
-- instance resumes the same log. A paused log ends when another recording starts, or with /og log stop.
-- World bosses (open world): attacking one starts a log named after its zone; it stops 2 minutes after the boss
-- dies (so the loot is in it), or 2 minutes after you leave combat on a wipe. Only these lines go to chat.
local WB_WAIT = 120
local AUTO   -- the kind and place of a log being started by itself
-- 6.1.6 (O28, Geo's ZG run, 6 Dec): during a loading screen or right after a /reload the game already says "in a
-- raid", but the zone name is still the outdoor zone for a moment ("Stranglethorn Vale|Zul'Gurub"). That name is not
-- taken as the instance: the zone is "not settled yet" and nothing starts, ends or pauses until the real name shows.
-- Outdoor names: the game's own map list (GetMapZones), plus this list of zones with instance entrances for when the
-- map list isn't there.
local OUTDOOR_BUILTIN = { "Stranglethorn Vale", "Burning Steppes", "Searing Gorge", "Blackrock Mountain", "Tanaris",
  "Silithus", "Dustwallow Marsh", "Deadwind Pass", "Eastern Plaguelands", "Western Plaguelands", "Tirisfal Glades",
  "Desolace", "Feralas", "The Barrens", "Swamp of Sorrows", "Badlands", "Silverpine Forest", "Durotar", "Orgrimmar",
  "Stormwind City", "Westfall", "Wetlands", "Dun Morogh", "Ashenvale", "Winterspring", "Azshara", "Thousand Needles",
  "Alterac Mountains", "Hillsbrad Foothills", "Hinterlands", "The Hinterlands", "Elwynn Forest", "Duskwood", "Ironforge",
  "Undercity", "Moonglade", "Gilneas", "Hyjal", "Stonetalon Mountains", "Un'Goro Crater", "Felwood", "Blasted Lands",
  "Loch Modan", "Redridge Mountains", "Arathi Highlands", "Mulgore", "Thunder Bluff", "Teldrassil", "Darkshore",
  "Darnassus", "Thalassian Highlands", "Tel'Abim", "Balor", "Lapidis Isle", "Gillijim's Isle", "Scarlet Enclave" }
local outdoor
local function isOutdoor(zone)
  if not outdoor then
    local o, n = {}, 0
    for _, z in ipairs(OUTDOOR_BUILTIN) do o[z] = true end
    if GetMapZones then
      for c = 1, 9 do
        local ok, list = pcall(function() return { GetMapZones(c) } end)
        if ok and list then for _, z in ipairs(list) do if type(z) == "string" and z ~= "" then o[z] = true; n = n + 1 end end end
      end
    end
    -- the map list can be empty this early: then look again next time
    if n > 0 or not GetMapZones then outdoor = o else return o[zone] or false end
  end
  return outdoor[zone] or false
end
-- the instance you're in (its real name), or nil outside. Second value: the zone isn't settled yet (the outdoor
-- name, or "" when there's no name at all).
local function instNow()
  local zone = GetRealZoneText and GetRealZoneText() or ""
  if IsInInstance then
    local inI, kind = IsInInstance()
    -- 7.0 test (Geo, 11 Dec): battlegrounds ("pvp": Alterac Valley, Warsong Gulch, Arathi Basin, any Octo one) record too
    if inI and (kind == "raid" or kind == "party" or kind == "pvp") then
      if zone == "" or isOutdoor(zone) then return nil, zone end
      return zone
    end
    return nil
  end
  return RAIDS[zone] and zone or nil
end
OG_InstNow = instNow   -- tests
local wbSet
local function isWorldBoss(name)
  if not wbSet then
    wbSet = {}
    addSnowball()
    for _, n in ipairs(OG_DATA and OG_DATA.WBOSS or {}) do wbSet[n] = true end
  end
  return name and wbSet[name] or false
end
OG_IsWorldBoss = isWorldBoss
local function startAuto(kind, place, boss)
  AUTO = { kind = kind, inst = place, wb = boss }
  OG_Log(RAIDS[place] or place)
  AUTO = nil
  if LOG then say(OG_L("Recording %s.", shown(place))) end
end
local function endAuto() if LOG then OG_Log("\001end") end end
local function pause()
  if not LOG or LOG.paused then return end
  endFight()
  LOG.paused = time()
  LOG.pauseAlive = nil
  if OG_LogFlush and not UnitAffectingCombat("player") then OG_LogFlush(true) end
  if OG_RunNote then OG_RunNote(LOG) end
  say(OG_L("Left %s: recording paused.", shown(LOG.inst) or OG_L("the instance")))
end
local function resume()
  LOG.paused = nil
  LOG.pauseAlive = nil
  if OG_RunNote then OG_RunNote(LOG) end
  say(OG_L("Back in %s: recording resumed.", shown(LOG.inst) or OG_L("the instance")))
end
-- 6.1.6 (O28): how long a real instance may keep an outdoor name before that name is taken anyway (so recording never
-- gets stuck), and how long a new state must last before a running instance log ends or pauses
local SETTLE_MAX, CONFIRM = 10, 1.5
local unsettledAt, unsettledZone, pend
local function zoneCheck()
  local inst, wait = instNow()
  if wait then
    -- not settled yet: start nothing, end nothing, pause nothing; the once-a-second check looks again
    if wait ~= unsettledZone then unsettledAt, unsettledZone = nil, wait end
    unsettledAt = unsettledAt or GetTime()
    if GetTime() - unsettledAt < SETTLE_MAX then return end
    if wait == "" then return end
    inst = wait   -- safety net: 10 s with an outdoor name in a real instance, take that name
  else
    unsettledAt, unsettledZone = nil, nil
  end
  -- a running instance log ends or pauses only when the new state is the same on two checks in a row
  if LOG and LOG.kind == "inst" and not LOG.paused and inst ~= LOG.inst then
    local key = inst or "\001out"
    if not pend or pend.key ~= key then pend = { key = key, t = GetTime() } return end
    if GetTime() - pend.t < CONFIRM then return end
  end
  pend = nil
  -- a raid log from 6.0 (started by itself, no kind yet) pauses and resumes like a new one
  if LOG and not LOG.kind and LOG.raidLog then LOG.kind = "inst"; LOG.inst = (LOG.zone ~= "" and LOG.zone) or inst end
  if LOG and LOG.kind == "inst" then
    if inst == LOG.inst then if LOG.paused then resume() end return end
    -- 7.0 test (Geo, 11 Dec): a battleground log ends when you leave (no pause): the next match is a new log
    if not inst then if LOG.pvp then endAuto() else pause() end return end
  end
  if not inst then return end
  -- in an instance: a log for it starts and ends the running one. 6.1.9 (Geo): also a log you started yourself,
  -- so a log started in a city never runs on into a raid (one file per raid); only a log already for this place stays
  -- 7.0 test (Geo, 11 Dec): not in a battleground: every match gets its own log, like every dungeon and raid run,
  -- even after a log you started yourself in that battleground
  local pvpNow = false
  if IsInInstance then local _, k = IsInInstance(); pvpNow = k == "pvp" end
  if LOG and not pvpNow and not (LOG.paused or LOG.kind == "wb" or LOG.kind == "inst") then
    if LOG.zone == inst or (LOG.label and LOG.label == (RAIDS[inst] or inst)) then return end
  end
  local db = OctoGearDB
  if db and db.autoOff and db.autoOff.zone == inst and time() - (db.autoOff.t or 0) < 6 * 3600 then return end
  endAuto()
  startAuto("inst", inst)
  if LOG and IsInInstance then local _, kind = IsInInstance(); if kind == "pvp" then LOG.pvp = true end end
end
-- world bosses: checked once a second
local wbTick = CreateFrame("Frame")
local wbNext = 0
wbTick:SetScript("OnUpdate", function()
  local t = GetTime()
  if t < wbNext then return end
  wbNext = t + 1
  -- 6.1.6 (O28): the zone isn't settled yet, or a running log waits for a second check before it ends or pauses
  if unsettledAt or pend then zoneCheck() end
  -- 6.1.2 (Geo): a paused log stops by itself after 5 minutes outside, so you never have to type /og log stop.
  -- Time dead or as a ghost doesn't count (a corpse run after a wipe): it counts again from when you're alive.
  -- Time with the game closed counts, so a log paused before you logged out stops 5 minutes after the pause.
  if LOG and LOG.paused then
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then
      LOG.pauseAlive = time()
    elseif time() - (LOG.pauseAlive or LOG.paused) >= PAUSE_STOP then
      local place = LOG.inst or LOG.label or OG_L("the instance")
      endAuto()
      if not LOG then say(OG_L("Outside %s for 5 minutes: recording stopped.", place)) end
      return
    end
  end
  if LOG and LOG.kind == "wb" then
    if LOG.wbDead then
      if time() - LOG.wbDead >= WB_WAIT then endAuto() end
    elseif UnitAffectingCombat("player") then LOG.outAt = nil
    else
      LOG.outAt = LOG.outAt or time()
      if time() - LOG.outAt >= WB_WAIT then endAuto() end
    end
    return
  end
  if not UnitAffectingCombat("player") or instNow() or unsettledAt then return end
  if LOG and not LOG.paused then return end
  local boss = UnitName("target")
  if not isWorldBoss(boss) or (UnitCanAttack and not UnitCanAttack("player", "target")) then return end
  endAuto()
  startAuto("wb", GetRealZoneText and GetRealZoneText() or "", boss)
end)

-- how long a log recorded: the time of its last line (6.1.3: time paused doesn't count, so a 48-second log that sat
-- paused until the next login is still short), else start to end for a log saved before lastT
local function recorded(l)
  if l.lastT then return l.lastT end
  return (l.ended or 0) - math.floor(l.t0 or l.date or l.ended or 0)
end
-- 6.1.2, at login: logs with no fights that lasted under a minute leave the list (their files stay), and
-- fights saved before the boss list get their boss marks, once per log
local function tidyLogs(c)
  for i = table.getn(c.logs), 1, -1 do
    local l = c.logs[i]
    if l ~= LOG and not l.live and table.getn(l.fights or {}) == 0 and l.ended and recorded(l) < SHORT_EMPTY then
      table.remove(c.logs, i)
    end
  end
  for _, l in ipairs(c.logs) do
    if not l.bossNames then
      for _, f in ipairs(l.fights or {}) do
        if not f.boss and f.tg then
          local hit
          for who, x in pairs(f.tg) do if isBossName(who) then x.boss = 1; hit = true end end
          if hit then f.name, f.boss = fightName(f) end
        end
      end
      l.bossNames = 1
    end
  end
end
OG_TidyLogs = tidyLogs

-- 6.1.8 (O37): your healing in this fight (direct heals and heal-over-time ticks; the game doesn't say what was
-- overhealing, so it is all healing done). Kept as F.heal only when there is some.
local function healOf(msg)
  local _, _, c = string.find(msg, "^Your .- heals .- for (%d+)")
  if not c then _, _, c = string.find(msg, "^Your .- critically heals .- for (%d+)") end
  if not c then _, _, c = string.find(msg, "^.- gains? (%d+) health from your ") end
  return c and tonumber(c)
end
local HEALEV = { CHAT_MSG_SPELL_SELF_BUFF = 1, CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS = 1,
  CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_BUFFS = 2, CHAT_MSG_SPELL_PERIODIC_PARTY_BUFFS = 2 }

-- ---------- events ----------
local ev = CreateFrame("Frame")
for _, e in ipairs({ "CHAT_MSG_COMBAT_SELF_HITS", "CHAT_MSG_COMBAT_SELF_MISSES", "CHAT_MSG_SPELL_SELF_DAMAGE",
  "CHAT_MSG_SPELL_PERIODIC_CREATURE_DAMAGE", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_MISSES",
  "CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS",
  "CHAT_MSG_SPELL_SELF_BUFF", "CHAT_MSG_SPELL_AURA_GONE_SELF", "CHAT_MSG_COMBAT_FRIENDLY_DEATH",
  "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_ENTERING_WORLD", "PLAYER_LOGOUT", "ZONE_CHANGED_NEW_AREA",
  "CHAT_MSG_COMBAT_HOSTILE_DEATH", "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_BUFFS", "CHAT_MSG_SPELL_PERIODIC_PARTY_BUFFS" }) do
  ev:RegisterEvent(e)
end
pcall(function() ev:RegisterEvent("PLAYER_CAMPING") end)
pcall(function() ev:RegisterEvent("PLAYER_QUITING") end)
pcall(function() ev:RegisterEvent("UNIT_CASTEVENT") end)
ev:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then
    -- continue a log that was running before a /reload or disconnect
    if not LOG then
      local c = charDB()
      if c and c.logs then
        for _, l in ipairs(c.logs) do if l.live then LOG = l end end
        if LOG then partsOnDisk(LOG) end
        if LOG and runStopped() then
          -- you stopped it, but the game closed before saving that: it stays stopped
          LOG.live = nil
          LOG.ended = LOG.ended or math.floor((LOG.t0 or time()) + (LOG.lastT or 0))
          quiet("\"" .. (LOG.label or "log") .. "\" was stopped before the game closed, so it stays stopped.")
          LOG = nil
        end
        if LOG then quiet("\"" .. (LOG.label or "log") .. "\" is still recording (since " .. since(LOG.date) .. ", " .. table.getn(LOG.fights) .. " fights). /og log stop stops it.") end
      end
      if not LOG and c then resumeAfterCrash(c) end
      if c and c.logs then pcall(tidyLogs, c) end
    end
    zoneCheck()
    return
  end
  if event == "ZONE_CHANGED_NEW_AREA" then zoneCheck() return end
  if not LOG then return end
  -- a world boss died: its log stops 2 minutes later, so the loot lines are in it
  if event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
    local _, _, who = string.find(arg1 or "", "^(.+) dies%.$")
    if LOG.kind == "wb" and who and (who == LOG.wb or isWorldBoss(who)) then LOG.wbDead = time() end
    return
  end
  -- paused (you left the instance): nothing is recorded until you're back
  if LOG.paused then return end
  if event == "PLAYER_CAMPING" or event == "PLAYER_QUITING" then
    quiet("\"" .. (LOG.label or "log") .. "\" stays on and carries on when you log back in.")
    return
  end
  if event == "UNIT_CASTEVENT" then
    if arg3 ~= "CAST" then return end
    if not MYGUID then local _, g = UnitExists("player"); MYGUID = g end
    if arg1 == MYGUID then myCast(arg4) end
    return
  end
  -- 6.2.2: the fight is the group's (the clock below); you entering combat starts it if nobody else did
  if event == "PLAYER_REGEN_DISABLED" then
    GF.me = true
    gfBegin()
    if not F then startFight() end
    F.mine = true; addPreCasts() return
  end
  -- you left combat: if nobody else in the group is in combat, the fight ends now; otherwise it goes on
  if event == "PLAYER_REGEN_ENABLED" then return end   -- the clock's own frame below ends the fight
  if event == "PLAYER_LOGOUT" then endFight() return end
  if HEALEV[event] then
    -- other players' heal ticks (2): only your own ticks count, and nothing else is read from them
    local h = F and arg1 and healOf(arg1)
    if h then F.heal = (F.heal or 0) + h; return end
    if HEALEV[event] == 2 then return end
  end
  if F then onMsg(arg1) elseif event == "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS" or event == "CHAT_MSG_SPELL_AURA_GONE_SELF" then onMsg(arg1)
  elseif event == "CHAT_MSG_COMBAT_FRIENDLY_DEATH" and arg1 == "You die." and lastEnded then onMsg(arg1) end   -- 6.1.7
end)

-- Raw.lua reads the running log through this
function OG_CurrentLog() return LOG end

-- 6.1.7: /og stop stops the log too and says so in chat (one place per text, for French later).
-- The log is called what the minimap strip calls it (a log with no name: its place).
OG_T_STOP_SAVED = "Stopped recording \"%s\": %s fights saved. /reload or log out to write the file."
OG_T_STOP_SAVED1 = "Stopped recording \"%s\": 1 fight saved. /reload or log out to write the file."
OG_T_STOP_EMPTY = "Stopped recording \"%s\". No fights, so nothing was kept."
local function stopName(l)
  local n = OG_UI and OG_UI.LogName and OG_UI.LogName(l)
  if not n or n == "" then n = l.inst or l.label or l.zone end
  if not n or n == "" then n = "log" end
  return n
end
-- true when there was a log to stop (recording or paused)
function OG_StopLog()
  -- 6.1.9: the log being written is the live one in the saved list; take it even if the running pointer was lost
  if not LOG then
    local c = charDB()
    for _, l in ipairs(c and c.logs or {}) do if l.live then LOG = l end end
  end
  if not LOG then return false end
  OG_Log("\002og")
  -- the REC or Paused row goes at once, not at the strip's next repaint
  if OG_UI and OG_UI.RefreshStrip then OG_UI.RefreshStrip() end
  return true
end
function OG_Log(arg)
  local c = charDB()
  if not c then say(OG_L("Not ready yet, try again in a moment.")) return end
  if arg == "clear" then
    c.logs = nil; LOG = nil; F = nil
    say(OG_L("All saved fight logs for this character were deleted."))
    return
  end
  -- stopped by itself (another recording starts, a world boss log's 2 minutes are up): not a "you stopped it here"
  local internal = arg == "\001end"
  if internal then arg = "end" end
  local og = arg == "\002og"   -- 6.1.7: from /og stop
  if og then arg = "stop" end
  -- stop, end, off, done and finish all stop the log (never start one with that name)
  local lw = string.lower(arg or "")
  local stop = lw == "stop" or lw == "end" or lw == "off" or lw == "done" or lw == "finish"
  local name = (arg and arg ~= "" and not stop) and arg or nil
  if LOG and not stop and not name then
    -- a plain /og log while one is on never stops it. 7.0 test (Geo, 11 Dec): it says so in chat
    say(OG_L("Already recording since %s. /og stop stops it.", since(LOG.date)))
    quiet("\"" .. (LOG.label or "log") .. "\" is already recording (since " .. since(LOG.date) .. ", " .. table.getn(LOG.fights) .. " fights). /og log stop stops it, /og log <name> starts a new one.")
    return
  end
  if not LOG and stop then quiet("No log is recording. /og log [name] starts one.") return end
  if LOG then
    endFight()
    if OG_LogFlush then OG_LogFlush(true) end
    if OG_LogJoin then OG_LogJoin(LOG) end
    if CombatLogAdd then pcall(CombatLogAdd, "OCTO_LOG_END " .. (LOG.label or "log")) end
    if LOG.cl and LoggingCombat then LoggingCombat(0) end
    LOG.live = nil
    LOG.ended = time()
    if OG_AfterStart then OG_AfterStart(LOG) end
    if OG_RunNote then OG_RunNote(nil) end
    if stop and not internal and OctoGearDB then OctoGearDB.autoOff = { zone = GetRealZoneText and GetRealZoneText() or "", t = time() } end
    local fights, old = table.getn(LOG.fights), (LOG.label or "log")
    local shown = stopName(LOG)
    -- a log with no fight and almost nothing in it (started by mistake) isn't kept. 6.1.2: nor one with no fight
    -- that lasted under a minute (Caverns of Time starts a log for a second before The Black Morass does). A longer
    -- one stays: a healer's log can have no fights of its own and still hold the whole raid.
    -- Its file stays on disk; only the entry in the list goes.
    local lasted = recorded(LOG)
    if fights == 0 and ((table.getn(LOG.ev or {}) < 200 and not LOG.parts) or lasted < SHORT_EMPTY) then
      for i = table.getn(c.logs), 1, -1 do if c.logs[i] == LOG then table.remove(c.logs, i) end end
      LOG = nil
      if og then say(OG_L(OG_T_STOP_EMPTY, shown)) else quiet("Stopped \"" .. old .. "\". It had no fights, so it wasn't kept.") end
      if not name then return end
    else
      LOG = nil
      if og then say(fights == 1 and OG_L(OG_T_STOP_SAVED1, shown) or OG_L(OG_T_STOP_SAVED, shown, fights))
      else quiet("Saved \"" .. old .. "\": " .. fights .. " fights. /reload or log out to write the file, then upload it to the planner.") end
    end
    if not name then return end
  end
  c.logs = c.logs or {}
  LOG = { label = name, date = time(), zone = GetRealZoneText and GetRealZoneText() or "", live = 1, fights = {},
    kind = AUTO and AUTO.kind, inst = AUTO and AUTO.inst, wb = AUTO and AUTO.wb }
  if OctoGearDB then OctoGearDB.autoOff = nil end
  table.insert(c.logs, LOG)
  trimLogs(c)
  if UnitAffectingCombat("player") or GF.on then gfBegin(); startFight() end
  -- the game's own combat log file too (Logs\WoWCombatLog.txt), for other log sites
  if LoggingCombat and not LoggingCombat() then LoggingCombat(1); LOG.cl = 1 end
  if CombatLogAdd then pcall(CombatLogAdd, "OCTO_LOG_START " .. (LOG.label or "log") .. " " .. LOG.date) end
  if OG_ClientInfo then LOG.client = OG_ClientInfo(); c.client = LOG.client end
  quiet("\"" .. (LOG.label or "log") .. "\" is recording until /og log stop. A /reload or logging out keeps it going.")
  quiet("Addon " .. (GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or "?") .. ((OG_CustomOK and OG_CustomOK()) and ", writing to the CustomData folder" or ExportFile and ", writing parts to the imports folder" or ", saving in the addon file (no Nampower or SuperWoW file writing found)") .. ".")
  -- a log that starts by itself says only "Recording …" (addendum 3 §3); the mods check is for /og log
  if OG_ClientSay and not AUTO then OG_ClientSay() end
  -- 7.0 test (Geo, 11 Dec): a log you start yourself says so in chat (it used to show on the status strip only)
  if not AUTO then say(OG_L("Recording started. /og stop stops it.")) end
end

-- ---------- 5.11.1: loot, rolls and trades for 10 minutes after a log stops ----------
-- Octo lets raid loot be traded once in its first 10 minutes. Trades and rolls right after the last boss
-- still go into the log that just stopped, in its own small list (after), so the planner shows who has each item.
local AFTER_SECS, AFTER_MAX = 600, 3000
local AL, AU = nil, 0
function OG_AfterStart(L)
  if not L or not L.t0 then return end
  AL, AU = L, time() + AFTER_SECS
  if OctoGearDB then OctoGearDB.after = { t0 = L.t0, u = AU } end
end
local function afterStop()
  AL = nil
  if OctoGearDB then OctoGearDB.after = nil end
end
local af = CreateFrame("Frame")
af:RegisterEvent("CHAT_MSG_SYSTEM")
af:RegisterEvent("CHAT_MSG_LOOT")
af:RegisterEvent("PLAYER_ENTERING_WORLD")
af:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then
    -- after a /reload or a new login, carry on for the time that is left
    local a = OctoGearDB and OctoGearDB.after
    if not AL and a and a.u and time() < a.u then
      local c = charDB()
      if c and c.logs then for _, l in ipairs(c.logs) do if l.t0 == a.t0 then AL, AU = l, a.u end end end
    end
    if not AL and a then afterStop() end
    return
  end
  if not AL then return end
  if LOG or time() > AU then afterStop() return end
  local text = arg1
  if not text or text == "" then return end
  if event == "CHAT_MSG_SYSTEM" and not (string.find(text, " rolls %d+ %(%d+%-%d+%)") or string.find(text, " trades item ")) then return end
  AL.after = AL.after or {}
  if table.getn(AL.after) >= AFTER_MAX then return end
  local code = OG_ChanCode and OG_ChanCode(event)
  if not code then return end
  table.insert(AL.after, string.format("%.1f", time() - AL.t0) .. "\t" .. code .. "\t" .. text)
end)

-- the group fight clock: checked 4 times a second (UnitAffectingCombat on up to 40 raid members and their pets).
-- Its start and end open and close your fight record while a log runs.
do
  local gt = CreateFrame("Frame")
  local wait = 0
  gt:SetScript("OnUpdate", function()
    wait = wait - (arg1 or 0)
    if wait > 0 then return end
    wait = 0.25
    local inC = groupInCombat()
    if inC then
      GF.quiet = nil
      if not GF.on then gfBegin() end
    elseif GF.on then
      local t = GetTime()
      if not GF.quiet then GF.quiet = t
      elseif t - GF.quiet >= 0.4 and t - GF.start >= 1 then gfEnd(GF.quiet) end
    end
  end)
  -- you entering and leaving combat, with or without a log: between the two you count as in combat. Leaving when
  -- nobody else is in combat ends the fight at once
  gt:RegisterEvent("PLAYER_REGEN_DISABLED")
  gt:RegisterEvent("PLAYER_REGEN_ENABLED")
  gt:SetScript("OnEvent", function()
    if event == "PLAYER_REGEN_DISABLED" then GF.me = true; gfBegin()
    else GF.me = nil; if not groupInCombat() then gfEnd() end end
  end)
end
