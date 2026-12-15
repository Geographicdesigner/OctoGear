-- OctoGear 6.0: Fights tab (design export §9). Everything comes from the fight summaries the add-on already saves
-- after each fight (LOG.fights), so it never freezes the game.
-- 6.0.2 (addendum 5 §2, board r5-fights-summary): two columns, 300 px · the rest (796), 24 px apart.
-- Left: log drop-down (full width), "N fights · N bosses", the chips, pull rows (128 · 34 · bar · 40).
-- 6.1.9: the Dummy tests section and /og dummy are gone (a dummy fight is a normal fight, never a boss).
-- Right: the Summary: a title row (name · time · DPS · taken · deaths, All players on the right), then three
-- columns 176 · rest · 184, 20 px apart: Highlights / Totals / Tip · damage by ability and by target · Casts /
-- Consumables. The same card shows one player of All players (UI_Players.lua), filled with what the log has.
-- A wipe follows the site's rule: a boss pulled again later in the same log; the last pull counts as the kill.

local U = OG_UI
local LEFT_W = 300
local ROW_H = 32

local P = {}
-- picked = a pull you clicked (All players then counts only it; else the pulls the chips show)
-- 15 Dec (layout B, Geo): grp = the picked left row ("raid", a boss's name, or "trash"); view = "players", "pulls" or
-- "tl"; pull = one pull opened in Pulls. kind and wipes stay for older tests (U.FightFiltered).
local S = { log = nil, grp = "raid", view = "players", pull = nil, page = 0, ppage = 0, kind = "all", wipes = false }

-- ---------- data ----------
-- 6.0.1 (addendum 2 §5): a log is named after the instance its fights were in (ZG -> Zul'Gurub); a world boss log
-- after the boss's zone. Hidden: test and dummy logs, logs with no pulls, and outdoor logs with only trash.
local RAIDZONE = { ["Molten Core"] = 1, ["Onyxia's Lair"] = 1, ["Blackwing Lair"] = 1, ["Zul'Gurub"] = 1,
  ["Ruins of Ahn'Qiraj"] = 1, ["Ahn'Qiraj"] = 1, ["Temple of Ahn'Qiraj"] = 1, ["Naxxramas"] = 1, ["Emerald Sanctum"] = 1,
  ["Karazhan"] = 1, ["Tower of Karazhan"] = 1, ["Lower Karazhan Halls"] = 1 }
-- 6.0.2 (addendum 5 §7.3): bosses fought outside whose loot belongs to an instance: the log and its New loot say
-- the instance (Dark Reaver of Karazhan stands in Deadwind Pass; Geo: "it should say Karazhan")
local BOSSPLACE = { ["Dark Reaver of Karazhan"] = "Karazhan" }
U.BossPlace = BOSSPLACE
-- 6.1.9 (Geo, 10 Dec): the game calls Kara 10's zone "Tower of Karazhan"; its name on Octo is Lower Karazhan Halls
local ZNAME = { ["Tower of Karazhan"] = "Lower Karazhan Halls" }
U.ZoneName = function(z) return ZNAME[z or ""] or z end
local logName0
function U.LogName(L) return U.ZoneName(logName0(L)) end
function logName0(L)
  if not L then return "" end
  if L.wb and BOSSPLACE[L.wb] then return BOSSPLACE[L.wb] end
  if L.inst and L.inst ~= "" then return L.inst end
  local first
  for _, f in ipairs(L.fights or {}) do
    if f.boss and BOSSPLACE[f.name or ""] then return BOSSPLACE[f.name] end
    if f.zone and f.zone ~= "" then
      if f.boss then return f.zone end
      first = first or f.zone
    end
  end
  return first or ((L.zone and L.zone ~= "") and L.zone) or L.label or OG_L("Log")
end
-- Geo 13 Dec: "Show dummy tests" (bottom of the log column, off by default, saved per character). A dummy log is
-- one with a fight on a training dummy (or labelled dummy); on, it shows like any other log. Outdoor trash-only logs
-- stay hidden either way.
local function dummyOn() local c = U.Char(); return c and c.showDummy and true or false end
local function isDummyLog(L)
  if string.find(string.lower(L.label or ""), "dummy", 1, true) then return true end
  for _, f in ipairs(L.fights or {}) do if OG_IsDummy and OG_IsDummy(f.name) then return true end end
  return false
end
U.IsDummyLog = isDummyLog   -- tests
local function shown(L, dummies)
  if not L.fights or table.getn(L.fights) == 0 then return false end
  if dummies and isDummyLog(L) then return true end
  if string.find(string.lower((L.label or "") .. " " .. (L.inst or "")), "test") or string.find(string.lower(L.label or ""), "dummy") then return false end
  if L.inst or L.kind then return true end
  for _, f in ipairs(L.fights) do
    if f.boss or RAIDZONE[f.zone or ""] then return true end
  end
  return RAIDZONE[L.zone or ""] and true or false
end
local function logs()
  local c = U.Char()
  local out = {}
  if not c or not c.logs then return out end
  local dummies = c.showDummy and true or false
  for i = table.getn(c.logs), 1, -1 do
    local L = c.logs[i]
    if shown(L, dummies) then table.insert(out, L) end
  end
  return out
end
U.FightLogs = logs

local function logLabel(L)
  return U.LogName(L) .. " · " .. U.DayTime(L.date or L.t0 or time())
end

-- marks wipes on a copy of the list: { f = fight, wipe = bool }
local function pulls(L)
  local out, lastOf = {}, {}
  for i, f in ipairs(L.fights or {}) do
    out[i] = { f = f, wipe = false }
    if f.boss then
      if lastOf[f.name] then out[lastOf[f.name]].wipe = true end
      lastOf[f.name] = i
    end
  end
  return out
end
U.FightPulls = pulls

-- your DPS in one pull: from the log lines once read (same as the Players table), else the live count (15 Dec, Geo)
local function dps(f)
  if not (f.dur and f.dur > 0) then return 0 end
  local m = U.PullMine and U.PullMine(S.log, f)
  return (m and m.d or f.dmg or 0) / f.dur
end
U.FightDps = dps

local function filtered(L)
  local out = {}
  for _, p in ipairs(pulls(L)) do
    local isBoss = p.f.boss and true or false
    local ok = (S.kind == "all") or (S.kind == "boss" and isBoss) or (S.kind == "trash" and not isBoss)
    if ok and (S.wipes or not p.wipe) then table.insert(out, p) end
  end
  return out
end
-- 6.1.7 (Geo, 6 Dec): deaths in the pulls the chips hide; and what to turn on to see them all
U.T_HIDDEN_DEATHS1 = "1 death in hidden pulls"
U.T_HIDDEN_DEATHS = "%d deaths in hidden pulls"
U.T_PULL_DEATH1 = "1 death"
U.T_PULL_DEATHS = "%d deaths"
local function hiddenDeaths(L)
  local n, kindHides = 0, false
  for _, p in ipairs(pulls(L)) do
    local k = table.getn(p.f.deaths or {})
    if k > 0 then
      local isBoss = p.f.boss and true or false
      local kindOk = (S.kind == "all") or (S.kind == "boss" and isBoss) or (S.kind == "trash" and not isBoss)
      local ok = kindOk and (S.wipes or not p.wipe)
      if not ok then n = n + k; if not kindOk then kindHides = true end end
    end
  end
  return n, kindHides
end
U.FightHiddenDeaths = function(L) return hiddenDeaths(L) end
U.FightFiltered = function(L, kind, wipes) local k, w = S.kind, S.wipes; S.kind, S.wipes = kind, wipes; local r = filtered(L); S.kind, S.wipes = k, w; return r end

local function summary(L)
  local bosses, seen = 0, {}
  for _, f in ipairs(L.fights or {}) do if f.boss and not seen[f.name] then seen[f.name] = true; bosses = bosses + 1 end end
  return OG_L("%d fights · %d bosses", table.getn(L.fights or {}), bosses)
end
U.FightSummary = summary

-- ability icons (addendum 2 §8): your spellbook first, the main-hand weapon for auto attack, the item's icon for an
-- item effect (equipped or in your bags), then the spells the add-on saw cast (OctoGearDB.spells); else the empty square
local iconOf, bookOf, itemOf
local function spellbook()
  bookOf = {}
  if not GetSpellName or not GetSpellTexture then return end
  local i = 1
  while true do
    local n = GetSpellName(i, BOOKTYPE_SPELL or "spell")
    if not n then break end
    bookOf[n] = GetSpellTexture(i, BOOKTYPE_SPELL or "spell")
    i = i + 1
  end
end
local function items()
  itemOf = {}
  local function addLink(link, tex)
    local _, _, n = string.find(link or "", "%[(.-)%]")
    if n and tex then itemOf[n] = tex end
  end
  for slot = 1, 19 do
    if GetInventoryItemLink then addLink(GetInventoryItemLink("player", slot), GetInventoryItemTexture("player", slot)) end
  end
  for bag = 0, 4 do
    for slot = 1, (GetContainerNumSlots and GetContainerNumSlots(bag) or 0) do
      local tex = GetContainerItemInfo(bag, slot)
      addLink(GetContainerItemLink(bag, slot), tex)
    end
  end
end
-- 6.1.7: the saved spell names too, so spells saved after the first look count (iconOf was read once per session)
function U.SpellIconReset() bookOf, itemOf, iconOf = nil, nil, nil; if U.TLIconReset then U.TLIconReset() end end
function U.SpellIcon(name, noLearned)
  if not name then return nil end
  if name == "Auto attack" and GetInventoryItemTexture then
    local t = GetInventoryItemTexture("player", 16)
    if t then return t end
  end
  if not bookOf then spellbook() end
  if bookOf[name] then return bookOf[name] end
  -- the spellbook the add-on saved (works before the game's spellbook is ready, and in the tests)
  local c = U.Char()
  local sb = c and c.spells and c.spells[name]
  if type(sb) == "table" and sb.i then return sb.i end
  if not itemOf then items() end
  if itemOf[name] then return itemOf[name] end
  if not iconOf then
    iconOf = {}
    local sp = type(OctoGearDB) == "table" and OctoGearDB.spells or {}
    for _, s in pairs(sp) do if s.n and s.i and not iconOf[s.n] then iconOf[s.n] = s.i end end
  end
  local i = iconOf[name] or (name == "Auto attack" and iconOf["Attack"]) or nil
  -- 6.1.7 (item 17): an icon /og report found by the spell id (OctoGearDB.iconNames)
  if not i and not noLearned and U.LearnedIcon then local li = U.LearnedIcon(name); if li then return li end end
  -- 6.1: the site's own ability icon list (TLData.lua), for procs, buffs and other players' spells
  if not i and OG_TL and OG_TL.icon then i = OG_TL.icon[name] end
  -- 6.1.7: buffs with no spell id in the log (Leader of the Pack, Inspiration, Tricks of the Trade...)
  if not i and U.BUFF_ICONS then i = U.BUFF_ICONS[name] end
  -- 6.0.2 (addendum 5 §7.5): an effect of a spell has the spell's icon (Pounce Bleed -> Pounce)
  if not i then
    local _, _, base = string.find(name, "^(.-) Bleed$")
    if not base then _, _, base = string.find(name, "^(.-) Effect$") end
    if base and base ~= "" then return U.SpellIcon(base) end
    return nil
  end
  if not string.find(i, "\\") then i = "Interface\\Icons\\" .. i end
  return i
end

-- the fight tip (addendum 1): first rule that fits, comparing only the fights in the list as shown.
-- Ties: the earlier pull wins (the addendum doesn't say; flagged for the UI chat).
local function topBy(list, val, low)
  local best, bv
  for _, p in ipairs(list) do
    local v = val(p.f)
    if not bv or (low and v < bv) or (not low and v > bv) then best, bv = p.f, v end
  end
  return best
end
local function topAbility(f)
  local n, d = nil, 0
  for name, a in pairs(f.ab or {}) do if (a.d or 0) > d or ((a.d or 0) == d and n and name < n) then n, d = name, a.d or 0 end end
  return n, d
end
function U.FightTip(list, f)
  if not f then return "" end
  if table.getn(list) >= 2 then
    if topBy(list, dps) == f then return OG_L("Your best DPS in this log.") end
    if topBy(list, function(x) return x.dur or 0 end, true) == f then return OG_L("Fastest kill in this log: %s.", U.Clock(f.dur)) end
    if topBy(list, function(x) return x.taken or 0 end) == f then return OG_L("You took the most damage here: %s.", U.Comma(f.taken or 0)) end
    if topBy(list, function(x) return x.dur or 0 end) == f then return OG_L("Longest fight in this log: %s.", U.Clock(f.dur)) end
    if topBy(list, function(x) return table.getn(x.cons or {}) end) == f and table.getn(f.cons or {}) > 0 then
      return OG_L("Most consumables used: %d.", table.getn(f.cons))
    end
  end
  local n, d = topAbility(f)
  if not n or (f.dmg or 0) <= 0 then return "" end
  return OG_L("%s was %s of your damage.", n, string.format("%.1f%%", d * 100 / f.dmg))
end

-- ---------- the Summary's numbers ----------
-- your saved spellbook (name -> icon): Casts lists only your own spells, never procs, totems or other players' effects
local function book()
  local c = U.Char()
  return c and c.spells or {}
end
-- consumables you carry (bags and bank, not gear): name -> icon. A use of one that the fight saved only as a cast
-- (a Juju from a macro) still shows under Consumables (addendum 5 §7.7)
local function carried()
  local c = U.Char()
  local out = {}
  if not c then return out end
  for _, f in ipairs({ "bags", "bank" }) do
    for _, e in ipairs(c[f] or {}) do
      local _, _, n = string.find(e.link or "", "%[(.-)%]")
      if n and not e.t then out[n] = e.icon or true end
    end
  end
  return out
end
U.FightCarried = carried
-- the link of an item you carry, by name (a consumable the fight saved only as a cast)
function U.CarriedLink(name)
  local c = U.Char()
  if not c or not name then return nil end
  for _, f in ipairs({ "bags", "bank" }) do
    for _, e in ipairs(c[f] or {}) do
      if e.link and string.find(e.link, "[" .. name .. "]", 1, true) then return e.link end
    end
  end
end
local function pct(a, b) if not b or b <= 0 then return nil end return math.floor(a * 100 / b + 0.5) end

-- ---------- 6.1.7 (item 16): Highlights follow the site's player card (Fights, 28 Nov) ----------
-- Most damage: the top ability without Auto attack (Auto attack when it's the only one). On bosses: the whole log,
-- whatever pull or filter is picked (boss damage ÷ all damage in the log). Over time: tick damage ÷ all damage in
-- this pull, shown at 10% or more. Deaths: only when you died. The hover texts are the site's (one place each).
U.T_HL = {
  dmg = "Damage",
  onBT = "%d%% of your damage in the whole log went to bosses",
  onBS = "%s of %s · the rest went to trash",
  ovtT = "%d%% of the damage came from ticks",
  ovtS = "Bleeds, poisons and damage over time",
  ticks = "%s · %d ticks",
  death1 = "1 death", deathN = "%d deaths",
  killedBy = "Killed by", notIn = "not in the log",
}
-- the whole log's damage to bosses (from your own pull summaries): { db, d, bosses = { {n, d}, ... } }
local wholeCache = {}
function U.LogOnBoss(L)
  if not L then return nil end
  local n = table.getn(L.fights or {})
  local c = wholeCache[L]
  if c and c.n == n then return c end
  c = { n = n, db = 0, d = 0, bosses = {} }
  local per = {}
  for _, f in ipairs(L.fights or {}) do
    for name, x in pairs(f.tg or {}) do
      c.d = c.d + (x.d or 0)
      if x.boss then c.db = c.db + (x.d or 0); per[name] = (per[name] or 0) + (x.d or 0) end
    end
  end
  for name, d in pairs(per) do table.insert(c.bosses, { n = name, d = d }) end
  table.sort(c.bosses, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  wholeCache[L] = c
  return c
end
-- the On bosses value and hover from whole-log numbers W = { db, d, bosses }
function U.OnBossHL(W)
  if not W or (W.db or 0) <= 0 or (W.d or 0) <= 0 then return nil end
  local v = pct(W.db, W.d)
  local rows = {}
  for _, b in ipairs(W.bosses or {}) do table.insert(rows, { b.n, U.Comma(b.d) .. " · " .. pct(b.d, W.d) .. "%" }) end
  return v, { OG_L(U.T_HL.onBT, v), OG_L(U.T_HL.onBS, U.Comma(W.db), U.Comma(W.d)), rows }
end
-- Most damage, Over time and their hovers from an ability list (biggest first: { n, d, td, t }) and the damage
function U.DamageHL(ab, dmg)
  local most, mostTip, ovt, ovtTip
  local top
  for _, a in ipairs(ab) do if a.n ~= "Auto attack" then top = a; break end end
  top = top or ab[1]
  if top then most = top.n; mostTip = { top.n, nil, { { OG_L(U.T_HL.dmg), U.Comma(top.d) .. " (" .. (pct(top.d, dmg) or 0) .. "%)" } } } end
  -- tick damage per ability (older data without it: an ability that only ticked counts whole)
  local function tdOf(a)
    if (a.td or 0) > 0 then return a.td end
    if (a.t or 0) > 0 and (a.h or 0) == 0 then return a.d or 0 end
    return 0
  end
  local td = 0
  for _, a in ipairs(ab) do td = td + tdOf(a) end
  if dmg > 0 and td / dmg >= 0.1 then
    ovt = pct(td, dmg)
    local L = {}
    for _, a in ipairs(ab) do if tdOf(a) > 0 then table.insert(L, { n = a.n, td = tdOf(a), t = a.t }) end end
    table.sort(L, function(a, b) if a.td ~= b.td then return a.td > b.td end return a.n < b.n end)
    local rows = {}
    for i = 1, math.min(6, table.getn(L)) do table.insert(rows, { L[i].n, OG_L(U.T_HL.ticks, U.Comma(L[i].td), L[i].t or 0) }) end
    ovtTip = { OG_L(U.T_HL.ovtT, ovt), OG_L(U.T_HL.ovtS), rows }
  end
  return most, mostTip, ovt, ovtTip
end
-- Deaths: nil at 0; the hover lists each death's time and killing blow (the last hit saved before it)
function U.DeathsHL(n, list)
  if not n or n <= 0 then return nil end
  local rows = {}
  for _, d in ipairs(list or {}) do
    local h = d.last and d.last[table.getn(d.last)]
    if h then table.insert(rows, { U.Clock(d.t or 0), (h.a or "?") .. " · " .. (h.s or "?") .. " " .. U.Comma(h.d or 0) })
    else table.insert(rows, { OG_L(U.T_HL.killedBy), OG_L(U.T_HL.notIn) }) end
  end
  return n, { n == 1 and OG_L(U.T_HL.death1) or OG_L(U.T_HL.deathN, n), nil, rows }
end

-- one saved fight -> what the Summary card shows
function U.FightSum(f, L)
  L = L or S.log
  -- On bosses counts the log the pull is in; a pull asked for on its own counts itself
  local inL = false
  for _, x in ipairs(L and L.fights or {}) do if x == f then inL = true; break end end
  if not inL then L = { fights = { f } } end
  local o = { dur = f.dur or 0 }
  local dur = (f.dur and f.dur > 0) and f.dur or 1
  local dmg = f.dmg or 0
  o.title = f.name or OG_L("Fight")
  o.color = f.boss and U.C.boss or U.C.fg
  -- 6.1.8 (O37): a healer's own fight shows HPS in place of DPS (you: your talents, else more healing than damage)
  local _, myCls = UnitClass("player")
  local rateTxt = U.IsHealer(UnitName("player"), myCls, dmg, f.heal or 0) and (U.Comma((f.heal or 0) / dur) .. " HPS")
    or (U.Comma(dmg / dur) .. " DPS")
  local tk, dd = OG_L("%s taken", U.Comma(f.taken or 0)), OG_L("%d deaths", table.getn(f.deaths or {}))
  o.stats = U.Clock(f.dur) .. " · " .. rateTxt .. " · " .. tk .. " · " .. dd
  o.statParts = { { "time", U.Clock(f.dur) }, { "dps", rateTxt }, { "taken", tk }, { "deaths", dd } }
  -- damage by ability, biggest first
  o.ab, o.total = {}, dmg
  local ticks = 0
  for name, a in pairs(f.ab or {}) do
    if (a.d or 0) > 0 then table.insert(o.ab, { n = name, h = a.h or 0, c = a.c or 0, t = a.t or 0, d = a.d, td = a.td or 0 }) end
    ticks = ticks + (a.td or 0)
  end
  table.sort(o.ab, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  -- damage by target; bosses in boss orange
  o.tg = {}
  local onBoss = 0
  for name, x in pairs(f.tg or {}) do
    if (x.d or 0) > 0 then table.insert(o.tg, { n = name, d = x.d, boss = x.boss and true or false }) end
    if x.boss then onBoss = onBoss + (x.d or 0) end
  end
  table.sort(o.tg, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  -- highlights
  -- 6.1.7 (item 16): the site's rules (U.DamageHL, U.OnBossHL, U.DeathsHL)
  o.hl, o.hlTip = {}, {}
  o.hl.most, o.hlTip.most, o.hl.overTime, o.hlTip.overTime = U.DamageHL(o.ab, dmg)
  o.hl.onBoss, o.hlTip.onBoss = U.OnBossHL(U.LogOnBoss(L))
  o.hl.deaths, o.hlTip.deaths = U.DeathsHL(table.getn(f.deaths or {}), f.deaths)
  -- totals
  o.tot = { dmg = dmg, dps = dmg / dur, taken = f.taken or 0, tps = (f.taken or 0) / dur }
  -- casts: your own spells, most first
  local B, have = book(), carried()
  o.casts = {}
  for name, a in pairs(f.ab or {}) do
    if (a.u or 0) > 0 and B[name] then table.insert(o.casts, { n = name, u = a.u, d = a.d or 0 }) end
  end
  -- most casts first; on a tie the spell that did damage first (Rip 4 before Faerie Fire 4, as on the board)
  table.sort(o.casts, function(a, b) if a.u ~= b.u then return a.u > b.u end if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  -- consumables: the uses saved in cons, plus any consumable you carry that the fight saved only as a cast
  o.cons = {}
  local idx = {}
  for _, c in ipairs(f.cons or {}) do
    local n = c.n or "?"
    if not idx[n] then idx[n] = { n = n, k = 0, id = c.id }; table.insert(o.cons, idx[n]) end
    idx[n].k = idx[n].k + 1
  end
  for name, a in pairs(f.ab or {}) do
    if (a.u or 0) > 0 and (a.d or 0) == 0 and have[name] and not B[name] and not idx[name] then
      idx[name] = { n = name, k = a.u }; table.insert(o.cons, idx[name])
    end
  end
  return o
end

-- ---------- the Summary card (also used for one player in All players) ----------
local CW1, CW3, CGAP = 176, 184, 20
-- 6.1.9 item F (Geo 10 Dec): one warm family on the Damage card. Most damage amber, On bosses and Over time a
-- quieter tan, no red or green; Deaths stays grey. Every label grey, the value white.
local PILL = {
  most = { "Most damage", "b5893a", "2b2416", "97a0b5" },
  onBoss = { "On bosses", "5c4a2c", "1d1a14", "97a0b5" },
  overTime = { "Over time", "5c4a2c", "1d1a14", "97a0b5" },
  deaths = { "Deaths", "3a3f4d", "191d27", "97a0b5" },
}
local function lbl(parent, text, size)
  local t = U.Text(parent, "sansB", size or 12, U.C.muted); t:SetText(OG_Upper(OG_L(text))); return t
end
local function rLbl(parent, text, w)
  local t = lbl(parent, text, 11); t:SetJustifyH("RIGHT"); t:SetWidth(w); return t
end
local function bar(parent, w)
  local tr = CreateFrame("Frame", nil, parent); tr:SetHeight(3); tr:SetWidth(w)
  tr.fill = U.Rect(tr, "ARTWORK", U.classHex()); tr.fill:SetPoint("TOPLEFT", 0, 0); tr.fill:SetHeight(3)
  tr.w = w
  function tr:Set(f, color) self.fill:SetWidth(math.max(1, math.floor(self.w * f + 0.5))); self.fill:SetVertexColor(U.hex(color or U.classHex())) end
  return tr
end
-- a 26 px pill: label in the pill's colour, the value bold in light text
local function pill(parent, k)
  local s = PILL[k]
  local p = CreateFrame("Frame", nil, parent); p:SetHeight(26)
  -- 6.1.2 (addendum 9 §1, §3): a pill's radius is half its height (13); 11 px each side, centred up-down
  p.box = U.Box(p, { r = 13, fill = s[3], line = s[2] })
  p.l = U.Text(p, "sans", 12.5, s[4]); p.l:SetText(OG_L(s[1])); p.l:SetPoint("LEFT", 11 + 1, U.DY(p.l))
  p.v = U.Text(p, "sansB", 12.5, U.C.fg); p.v:SetPoint("LEFT", p.l, "RIGHT", 4, 0)
  U.TipOn(p)
  -- 6.1.7 (item 15): the value gets what is left in the column after the label, 4 px and 11 px padding each side;
  -- a longer name ends in "…" and the hover names it in full. tip = { title, sub, rows } (the site's hover texts)
  function p:Set(v, tip)
    U.Num(self.l, OG_L(s[1]))
    local avail = CW1 - 2 * 11 - 2 - self.l:GetWidth() - 4
    local cut = false
    if string.find(v, "^[%d,%.%%]+$") then U.Num(self.v, v)   -- a number is never cut
    else _, cut = U.FitText(self.v, v, avail) end
    self.cut = cut
    self.tipT = tip or (cut and { v }) or nil
    if cut and tip and tip[1] ~= v then self.tipT = { v, tip[2] or tip[1], tip[3] } end
    self:SetWidth(math.min(CW1, self.l:GetWidth() + 4 + self.v:GetWidth() + 2 * 11 + 2))
  end
  return p
end

function U.SummaryCard(parent, W, H)
  local K = CreateFrame("Frame", nil, parent)
  K:SetWidth(W); K:SetHeight(H)
  local CW2 = W - CW1 - CW3 - 2 * CGAP
  local c1 = CreateFrame("Frame", nil, K); c1:SetPoint("TOPLEFT", 0, 0); c1:SetWidth(CW1); c1:SetHeight(H)
  local c2 = CreateFrame("Frame", nil, K); c2:SetPoint("TOPLEFT", CW1 + CGAP, 0); c2:SetWidth(CW2); c2:SetHeight(H)
  local c3 = CreateFrame("Frame", nil, K); c3:SetPoint("TOPLEFT", CW1 + CGAP + CW2 + CGAP, 0); c3:SetWidth(CW3); c3:SetHeight(H)
  K.c1, K.c2, K.c3, K.CW2 = c1, c2, c3, CW2

  -- 1. Highlights · Totals · Tip
  K.hlLbl = lbl(c1, "Highlights")
  K.pills = {}
  for _, k in ipairs({ "most", "onBoss", "overTime", "deaths" }) do K.pills[k] = pill(c1, k) end
  K.totLbl = lbl(c1, "Totals")
  local half = math.floor((CW1 - 10) / 2)
  K.tot = {}
  for i, w in ipairs({ "Damage", "Taken" }) do
    local x = (i - 1) * (half + 10)
    local t = { x = x }
    -- item F: label 12 grey, value mono 12.5 white (the tables' size); DPS and per second left the column
    -- (DPS and taken are in the title row; per second is in the Taken value's hover)
    t.l = U.Text(c1, "sans", 12, U.C.muted); t.l:SetText(OG_L(w))
    t.n = U.Text(c1, "mono", 12.5, U.C.fg)
    t.hit = CreateFrame("Frame", nil, c1); t.hit:SetHeight(16); t.hit:SetWidth(half); U.TipOn(t.hit)
    K.tot[i] = t
  end
  K.tipLbl = lbl(c1, "Tip")
  -- item F, round 2 (Geo 10 Dec): the whole tip shows, wrapped in the room below; no hover
  K.tip = U.Text(c1, "sans", 13.5, U.C.fg); K.tip:SetWidth(CW1); K.tip:SetJustifyH("LEFT"); K.tip:SetJustifyV("TOP")

  -- 2. Damage by ability (HITS · CRITS · TICKS · DAMAGE · %), then Damage by target (DAMAGE · %)
  local cols = { 38, 38, 38, 62, 46 }
  local cx, x = {}, CW2
  for i = table.getn(cols), 1, -1 do x = x - cols[i]; cx[i] = x; x = x - 8 end
  K.nameW = x
  K.abLbl = lbl(c2, "Damage by ability"); K.abLbl:SetPoint("LEFT", c2, "TOPLEFT", 0, -11)
  K.abH = {}
  for i, w in ipairs({ "Hits", "Crits", "Ticks", "Damage", "%" }) do
    local h = rLbl(c2, w, cols[i]); h:SetPoint("LEFT", c2, "TOPLEFT", cx[i], -11)
    K.abH[i] = h
  end
  K.ab = {}
  for i = 1, math.max(12, math.floor(H / 30)) do
    local r = CreateFrame("Frame", nil, c2); r:SetWidth(CW2); r:SetHeight(30)
    U.HLine(r, 29, U.C.rowline)
    r.icon = U.Icon(r, 22); r.icon:SetPoint("TOPLEFT", 0, -4)
    U.ItemHover(r.icon, function() return nil end)
    r.name = U.Text(r, "sans", 13, U.C.fg); r.name:SetWidth(K.nameW - 30); r.name:SetHeight(16); r.name:SetPoint("TOPLEFT", 30, -5)
    r.nameW = K.nameW - 30 - 4; U.TipOn(r)
    r.bar = bar(r, K.nameW - 30); r.bar:SetPoint("TOPLEFT", 30, -23)
    r.cells = {}
    for j = 1, 5 do
      local fs = U.Text(r, "mono", j <= 3 and 12 or 12.5, j <= 3 and U.C.muted or U.C.fg); fs:SetJustifyH("RIGHT")
      fs:SetPoint("RIGHT", r, "LEFT", cx[j] + cols[j], 0)
      r.cells[j] = fs
    end
    r:Hide()
    K.ab[i] = r
  end
  local tcx = { CW2 - 46 - 8 - 62, CW2 - 46 }
  K.tgLbl = lbl(c2, "Damage by target")
  K.tgH1 = rLbl(c2, "Damage", 62); K.tgH2 = rLbl(c2, "%", 46)
  K.tg = {}
  for i = 1, math.max(8, math.floor(H / 28)) do
    local r = CreateFrame("Frame", nil, c2); r:SetWidth(CW2); r:SetHeight(28)
    U.HLine(r, 27, U.C.rowline)
    r.name = U.Text(r, "sans", 13, U.C.fg); r.name:SetWidth(tcx[1] - 8); r.name:SetHeight(16); r.name:SetPoint("TOPLEFT", 0, -4)
    r.nameW = tcx[1] - 8 - 4; U.TipOn(r)
    r.bar = bar(r, tcx[1] - 8); r.bar:SetPoint("TOPLEFT", 0, -22)
    r.d = U.Text(r, "mono", 12.5, U.C.fg); r.d:SetJustifyH("RIGHT"); r.d:SetPoint("RIGHT", r, "LEFT", tcx[1] + 62, 0)
    r.p = U.Text(r, "mono", 12.5, U.C.fg); r.p:SetJustifyH("RIGHT"); r.p:SetPoint("RIGHT", r, "LEFT", tcx[2] + 46, 0)
    r:Hide()
    K.tg[i] = r
  end

  -- 3. Casts (TOTAL · / MIN), top 8 then "N more" / "Show less" (6.1.7, item 17; see K:Fill)
  -- Consumables (icon · name · ×count)
  K.caLbl = lbl(c3, "Casts"); K.caLbl:SetPoint("LEFT", c3, "TOPLEFT", 0, -11)
  K.caH1 = rLbl(c3, "Total", 34); K.caH1:SetPoint("LEFT", c3, "TOPLEFT", CW3 - 40 - 6 - 34, -11)
  K.caH2 = rLbl(c3, "/ min", 40); K.caH2:SetPoint("LEFT", c3, "TOPLEFT", CW3 - 40, -11)
  K.ca = {}
  K.caMax = math.max(8, math.floor(H / 26))
  for i = 1, K.caMax do
    local r = CreateFrame("Frame", nil, c3); r:SetWidth(CW3); r:SetHeight(26)
    U.HLine(r, 25, U.C.rowline)
    r.icon = U.Icon(r, 22); r.icon:SetPoint("TOPLEFT", 0, -2)
    r.name = U.Text(r, "sans", 12.5, U.C.fg); r.name:SetWidth(CW3 - 28 - 86); r.name:SetPoint("LEFT", 28, 0)
    r.nameW = CW3 - 28 - 86 - 4; U.TipOn(r)
    r.u = U.Text(r, "mono", 12.5, U.C.fg); r.u:SetJustifyH("RIGHT"); r.u:SetPoint("RIGHT", r, "LEFT", CW3 - 40 - 6, 0)
    r.m = U.Text(r, "mono", 12, U.C.muted); r.m:SetJustifyH("RIGHT"); r.m:SetPoint("RIGHT", 0, 0)
    r:Hide()
    K.ca[i] = r
  end
  K.coLbl = lbl(c3, "Consumables")
  K.co = {}
  for i = 1, math.max(12, math.floor(H / 26)) do
    local r = CreateFrame("Frame", nil, c3); r:SetWidth(CW3); r:SetHeight(26)
    r.icon = U.Icon(r, 22); r.icon:SetPoint("TOPLEFT", 0, -2)
    U.ItemHover(r.icon, function() return r.link end)
    U.ShiftLink(r.icon, function() return r.link end)
    r.name = U.Text(r, "sans", 12.5, U.C.fg); r.name:SetWidth(CW3 - 28 - 40); r.name:SetPoint("LEFT", 28, 0)
    r.nameW = CW3 - 28 - 40 - 4
    r.nameLink = U.NameLink(r, r.name, function() return r.link end)
    r.k = U.Text(r, "mono", 12, U.C.muted); r.k:SetJustifyH("RIGHT"); r.k:SetPoint("RIGHT", 0, 0)
    r:Hide()
    K.co[i] = r
  end

  -- 6.1.7 (item 17, Geo 6 Dec 18:26): no block grows past the card's bottom edge. Each column holds two lists
  -- (abilities over targets; casts over consumables). A list with hidden rows ends in "N more": it opens that list
  -- into the column's room (the other list keeps its first rows), the mouse wheel scrolls it there, and "Show less"
  -- under it goes back. Picking another pull goes back too. Replaces 6.1.5 O8 ("opens the rest, no Fewer").
  K.BOT, K.BTN, K.GAP = 8, 8 + 24, 14
  K.open = {}      -- column -> the list that's open ("ab", "tg", "ca", "co")
  K.off = { ab = 0, tg = 0, ca = 0, co = 0 }
  K.n, K.rows = {}, {}
  local COLOF = { ab = 2, tg = 2, ca = 3, co = 3 }
  local function toggle(k)
    local c = COLOF[k]
    if K.open[c] == k then K.open[c] = nil else K.open[c] = k end
    K.off[k] = 0
    K:Fill(K.sum)
  end
  K.toggle = toggle
  K.more = {}
  for _, k in ipairs({ "ab", "tg", "ca", "co" }) do
    local kk = k
    K.more[k] = U.Button(COLOF[k] == 2 and c2 or c3, "more", "", function() toggle(kk) end)
    K.more[k]:Hide()
  end
  K.caMore = K.more.ca   -- the 6.1.5 name (tests)
  -- the wheel scrolls the open list of the column the mouse is over (rows, icons and the column itself)
  function K:Wheel(c, d)
    local k = self.open[c]
    if not k then return end
    local maxOff = math.max(0, (self.n[k] or 0) - (self.rows[k] or 0))
    self.off[k] = math.max(0, math.min(maxOff, (self.off[k] or 0) - d))
    self:Fill(self.sum)
  end
  local function wheelOn(f, c)
    if not f then return end
    if f.EnableMouseWheel then f:EnableMouseWheel(true) end
    f:SetScript("OnMouseWheel", function() K:Wheel(c, arg1 or 0) end)
  end
  wheelOn(c2, 2); wheelOn(c3, 3)
  for _, r in ipairs(K.ab) do wheelOn(r, 2); wheelOn(r.icon, 2) end
  for _, r in ipairs(K.tg) do wheelOn(r, 2) end
  for _, r in ipairs(K.ca) do wheelOn(r, 3); wheelOn(r.icon, 3) end
  for _, r in ipairs(K.co) do wheelOn(r, 3); wheelOn(r.icon, 3); wheelOn(r.nameLink, 3) end

  -- rows for two lists A (top) and B (bottom) in avail px: A = { n, row, head, cap, min }, B the same; min = the rows
  -- a list keeps before the other shrinks (both closed).
  -- open = "A", "B" or nil. Returns the rows each shows and whether each has a button (N more / Show less).
  local function split(avail, A, B, open, gap, btn)
    local function blk(L, r, b) if L.n == 0 then return 0 end return L.head + r * L.row + (b and btn or 0) end
    local ra, rb, ba, bb
    -- while one list is open it takes what it needs; the other keeps the rest, at least its first 2 rows
    if open == "A" or open == "B" then ra, rb = A.n, B.n
    else ra, rb = math.min(A.n, A.cap), math.min(B.n, B.cap) end
    local function total()
      ba = open == "A" or ra < A.n
      bb = open == "B" or rb < B.n
      local t = blk(A, ra, ba)
      if B.n > 0 then t = t + (A.n > 0 and gap or 0) + blk(B, rb, bb) end
      return t
    end
    while total() > avail do
      if open == "A" and rb > math.min(B.n, 2) then rb = rb - 1
      elseif open == "B" and ra > math.min(A.n, 2) then ra = ra - 1
      elseif open ~= "B" and rb > math.min(B.n, B.min) then rb = rb - 1
      elseif open ~= "A" and ra > math.min(A.n, A.min) then ra = ra - 1
      elseif open == "A" and ra > 1 then ra = ra - 1
      elseif open == "B" and rb > 1 then rb = rb - 1
      elseif rb > 1 then rb = rb - 1
      elseif ra > 1 then ra = ra - 1
      else break end
    end
    total()
    return ra, rb, ba, bb
  end
  K.Split = split
  -- one list's button under its rows at y: "N more" (closed) or "Show less" (open)
  local function button(k, show, y, hidden)
    local b = K.more[k]
    if not show then b:Hide() return end
    b:SetLabel(K.open[COLOF[k]] == k and OG_L("Show less") or OG_L("%d more", hidden))
    b:ClearAllPoints(); b:SetPoint("TOPLEFT", 0, -(y + 8)); b:Show()
  end

  -- fill with a summary (U.FightSum, or a player's from UI_Players.lua); blocks with no data are left out
  function K:Fill(o)
    if o ~= self.sum then self.open = {}; self.off = { ab = 0, tg = 0, ca = 0, co = 0 } end
    self.sum = o
    if not o then self:Hide() return end
    self:Show()
    -- column 1
    local y = 0
    local any = o.hl and (o.hl.most or o.hl.onBoss or o.hl.overTime or o.hl.deaths)
    for _, p in pairs(self.pills) do p:Hide() end
    if any then
      self.hlLbl:ClearAllPoints(); self.hlLbl:SetPoint("TOPLEFT", 0, -y); self.hlLbl:Show()
      y = y + U.LH.lbl + 8
      for _, k in ipairs({ "most", "onBoss", "overTime", "deaths" }) do
        local v = o.hl[k]
        if v then
          local p = self.pills[k]
          p:Set((k == "onBoss" or k == "overTime") and (v .. "%") or tostring(v), o.hlTip and o.hlTip[k])
          p:ClearAllPoints(); p:SetPoint("TOPLEFT", 0, -y); p:Show()
          y = y + 26 + 8
        end
      end
      y = y - 8 + 14   -- item F: 14 px between blocks
    else self.hlLbl:Hide() end
    local T = o.tot or {}
    local shownT = 0
    local half = math.floor((CW1 - 10) / 2)
    local ty = y + U.LH.lbl + 8
    for i, t in ipairs(self.tot) do
      local n, tip
      if i == 1 and T.dmg and T.dmg > 0 then n = U.Comma(T.dmg) end
      if i == 2 and T.taken and T.taken > 0 then
        n = U.Comma(T.taken)
        if T.tps and T.tps > 0 then tip = { OG_L("Taken") .. " " .. n, OG_L("%s per second", U.Comma(T.tps)) } end
      end
      if n then
        local x = shownT * (half + 10)
        t.l:ClearAllPoints(); t.l:SetPoint("TOPLEFT", x, -ty); t.l:Show()
        U.NumIn(t.n, n, half); t.n:ClearAllPoints(); t.n:SetPoint("TOPLEFT", x, -(ty + 15 + 4)); t.n:Show()
        t.hit:ClearAllPoints(); t.hit:SetPoint("TOPLEFT", x, -(ty + 15 + 4)); t.hit.tipT = tip
        if tip then t.hit:Show() else t.hit:Hide() end
        shownT = shownT + 1
      else t.l:Hide(); t.n:Hide(); t.hit:Hide() end
    end
    if shownT > 0 then
      self.totLbl:ClearAllPoints(); self.totLbl:SetPoint("TOPLEFT", 0, -y); self.totLbl:Show()
      y = ty + 15 + 4 + 16 + 14
    else self.totLbl:Hide() end
    -- item F, round 2 (Geo 10 Dec): the whole tip, wrapped into the room left above the edge; it hides when the
    -- column has under one line of room
    local tipRoom = H - self.BOT - (y + U.LH.lbl + 8)
    if o.tip and o.tip ~= "" and tipRoom >= 18 then
      self.tipLbl:ClearAllPoints(); self.tipLbl:SetPoint("TOPLEFT", 0, -y); self.tipLbl:Show()
      self.tip:ClearAllPoints(); self.tip:SetPoint("TOPLEFT", 0, -(y + U.LH.lbl + 8))
      self.tip:SetHeight(tipRoom)
      self.tip:SetText(o.tip); self.tip:Show()
    else self.tipLbl:Hide(); self.tip:Hide() end

    -- column 2: abilities over targets (both closed: targets keep 4 rows, abilities 5)
    local avail = H - self.BOT
    local nab, nt = table.getn(o.ab or {}), table.getn(o.tg or {})
    local op2 = self.open[2] == "ab" and "A" or (self.open[2] == "tg" and "B") or nil
    local ra, rt, bab, btg = split(avail, { n = nab, row = 30, head = 22, cap = table.getn(self.ab), min = 5 },
      { n = nt, row = 28, head = 22, cap = table.getn(self.tg), min = 4 }, op2, self.GAP, self.BTN)
    ra = math.min(ra, table.getn(self.ab)); rt = math.min(rt, table.getn(self.tg))
    self.n.ab, self.rows.ab, self.n.tg, self.rows.tg = nab, ra, nt, rt
    if self.open[2] ~= "ab" then self.off.ab = 0 end
    if self.open[2] ~= "tg" then self.off.tg = 0 end
    self.off.ab = math.max(0, math.min(self.off.ab, nab - ra)); self.off.tg = math.max(0, math.min(self.off.tg, nt - rt))
    local top = o.ab and o.ab[1] and o.ab[1].d or 0
    local showAb = nab > 0
    if showAb then self.abLbl:Show() else self.abLbl:Hide() end
    for i, h in ipairs(self.abH) do if showAb and (i > 3 or not o.noCounts) then h:Show() else h:Hide() end end
    for i, r in ipairs(self.ab) do
      local a = i <= ra and o.ab[self.off.ab + i] or nil
      if a then
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -(22 + (i - 1) * 30))
        U.FitName(r.name, a.n, r.nameW, r)
        r.icon:SetIcon(U.SpellIcon(a.n))
        r.bar:Set(top > 0 and a.d / top or 0, o.barColor)
        local function dash(v) if v == nil then return "" end if v == 0 then return "–" end return U.Comma(v) end
        U.Num(r.cells[1], o.noCounts and "" or dash(a.h))
        U.Num(r.cells[2], o.noCounts and "" or dash(a.c))
        U.Num(r.cells[3], o.noCounts and "" or dash(a.t))
        U.Num(r.cells[4], U.Comma(a.d))
        U.Num(r.cells[5], (o.total or 0) > 0 and string.format("%.1f%%", a.d * 100 / o.total) or "")
        r:Show()
      else r:Hide() end
    end
    local ya = showAb and (22 + ra * 30) or 0
    button("ab", showAb and bab, ya, nab - ra)
    local ty = showAb and (ya + (bab and self.BTN or 0) + self.GAP) or 0
    if nt > 0 then
      self.tgLbl:ClearAllPoints(); self.tgLbl:SetPoint("LEFT", self.c2, "TOPLEFT", 0, -(ty + 11)); self.tgLbl:Show()
      self.tgH1:ClearAllPoints(); self.tgH1:SetPoint("LEFT", self.c2, "TOPLEFT", self.CW2 - 46 - 8 - 62, -(ty + 11)); self.tgH1:Show()
      self.tgH2:ClearAllPoints(); self.tgH2:SetPoint("LEFT", self.c2, "TOPLEFT", self.CW2 - 46, -(ty + 11)); self.tgH2:Show()
    else self.tgLbl:Hide(); self.tgH1:Hide(); self.tgH2:Hide() end
    local ttop = o.tg and o.tg[1] and o.tg[1].d or 0
    local tsum = 0
    for _, t in ipairs(o.tg or {}) do tsum = tsum + t.d end
    for i, r in ipairs(self.tg) do
      local t = i <= rt and o.tg[self.off.tg + i] or nil
      if t then
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -(ty + 22 + (i - 1) * 28))
        U.FitName(r.name, t.n, r.nameW, r); r.name:SetTextColor(U.hex(t.boss and U.C.boss or U.C.fg))
        r.bar:Set(ttop > 0 and t.d / ttop or 0, o.barColor)
        U.Num(r.d, U.Comma(t.d))
        U.Num(r.p, string.format("%.1f%%", t.d * 100 / ((o.total or 0) > 0 and o.total or tsum)))
        r:Show()
      else r:Hide() end
    end
    button("tg", nt > 0 and btg, ty + 22 + rt * 28, nt - rt)
    self.lastAb, self.lastTg = ra, rt

    -- column 3: casts over consumables (both closed: casts show up to 8, consumables keep 3)
    local nc, nco = table.getn(o.casts or {}), table.getn(o.cons or {})
    local op3 = self.open[3] == "ca" and "A" or (self.open[3] == "co" and "B") or nil
    local rc, rco, bca, bco = split(avail, { n = nc, row = 26, head = 22, cap = 8, min = 3 },
      { n = nco, row = 26, head = U.LH.lbl + 4, cap = table.getn(self.co), min = 3 }, op3, self.GAP, self.BTN)
    rc = math.min(rc, table.getn(self.ca)); rco = math.min(rco, table.getn(self.co))
    self.n.ca, self.rows.ca, self.n.co, self.rows.co = nc, rc, nco, rco
    if self.open[3] ~= "ca" then self.off.ca = 0 end
    if self.open[3] ~= "co" then self.off.co = 0 end
    self.off.ca = math.max(0, math.min(self.off.ca, nc - rc)); self.off.co = math.max(0, math.min(self.off.co, nco - rco))
    local y3 = 0
    if nc > 0 then
      self.caLbl:Show(); self.caH1:Show(); self.caH2:Show()
      local mins = (o.dur and o.dur > 0) and o.dur / 60 or nil
      for i, r in ipairs(self.ca) do
        local a = i <= rc and o.casts[self.off.ca + i] or nil
        if a then
          r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -(22 + (i - 1) * 26))
          U.FitName(r.name, a.n, r.nameW, r)
          r.icon:SetIcon(U.SpellIcon(a.n))
          U.Num(r.u, tostring(a.u))
          U.Num(r.m, mins and string.format("%.1f", a.u / mins) or "")
          r:Show()
        else r:Hide() end
      end
      y3 = 22 + rc * 26
      button("ca", bca, y3, nc - rc)
      y3 = y3 + (bca and self.BTN or 0) + self.GAP
    else
      self.caLbl:Hide(); self.caH1:Hide(); self.caH2:Hide(); self.more.ca:Hide()
      for _, r in ipairs(self.ca) do r:Hide() end
    end
    if nco > 0 then
      self.coLbl:ClearAllPoints(); self.coLbl:SetPoint("TOPLEFT", 0, -y3); self.coLbl:Show()
      y3 = y3 + U.LH.lbl + 4
      for i, r in ipairs(self.co) do
        local c = i <= rco and o.cons[self.off.co + i] or nil
        if c then
          r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -(y3 + (i - 1) * 26))
          U.FitName(r.name, c.n, r.nameW)   -- the name's own hover is the item's tooltip (full name)
          r.link = (c.id and ("item:" .. c.id .. ":0:0:0")) or U.CarriedLink(c.n)
          r.icon:SetIcon(U.ItemIcon and U.ItemIcon(c.n, c.id) or nil)
          U.Num(r.k, "×" .. c.k)
          r:Show()
        else r:Hide() end
      end
      button("co", bco, y3 + rco * 26, nco - rco)
    else
      self.coLbl:Hide(); self.more.co:Hide()
      for _, r in ipairs(self.co) do r:Hide() end
    end
  end
  return K
end

-- an item's icon: the game's (by id), else the icon saved with your bags, else the spell icon of that name
function U.ItemIcon(name, id)
  if id and GetItemInfo then
    local _, _, _, _, _, _, _, _, tex = GetItemInfo(id)
    if tex then return tex end
  end
  local have = carried()
  if type(have[name]) == "string" then return have[name] end
  local x = id and type(OctoGearDB) == "table" and OctoGearDB.items and OctoGearDB.items[id]
  if x and x.i then return "Interface\\Icons\\" .. x.i end
  -- 6.1.7 (item 20, tester Neiol): the icon the consumables data ships (ic), for an item the game's cache doesn't have
  -- yet; after the game's own answers, before the spell names (a consumable's spell can have the "Temp" icon)
  local shipped = U.ConsListIcon and U.ConsListIcon(name)
  if shipped then return shipped end
  -- 6.1.7: an icon this name got through a spell id earlier (U.LearnIcon)
  local learned = U.LearnedIcon and U.LearnedIcon(name)
  if learned then return learned end
  return U.SpellIcon(name)
end

-- ---------- 15 Dec, layout B (Geo picked it): the left list is the filter ----------
-- Bosses and trash (was Whole raid), then every boss (its kill, in kill order, "N wipes" tag); the All trash row is gone (15 Dec). Wipes never count in a total;
-- they show as their own rows in Pulls. Right: Players · Pulls (+ Timeline on a boss with a full record).
local function groups(L)
  local ps = pulls(L)
  local G = { raid = {}, all = ps, bosses = {}, trash = {}, byName = {}, wipes = 0, kills = {} }
  for i, p in ipairs(ps) do
    if not p.wipe then table.insert(G.raid, p.f) end
    if p.f.boss and not p.wipe then table.insert(G.kills, p.f) end
    if p.f.boss then
      local b = G.byName[p.f.name]
      if not b then b = { name = p.f.name, pulls = {}, wipes = 0 }; G.byName[p.f.name] = b end
      table.insert(b.pulls, p)
      if p.wipe then b.wipes = b.wipes + 1; G.wipes = G.wipes + 1 else b.kill = p.f; b.at = i end
    else table.insert(G.trash, p.f) end
  end
  for _, b in pairs(G.byName) do table.insert(G.bosses, b) end
  table.sort(G.bosses, function(a, b) return (a.at or 0) < (b.at or 0) end)
  return G
end
U.FightGroups = groups
-- the pulls a left row counts (wipes left out)
local function counted(G, grp)
  if grp == "raid" then return G.raid end
  if grp == "trash" then return G.trash end
  if grp == "@bosses" then return G.kills end
  local b = G.byName[grp or ""]
  return b and { b.kill } or {}
end
-- the rows Pulls lists for a left row: { f, wipe, n (wipe number) }, in time order, wipes included
local function pullRows(G, grp)
  local out = {}
  if grp == "trash" then for _, f in ipairs(G.trash) do table.insert(out, { f = f }) end return out end
  local b = grp ~= "raid" and G.byName[grp or ""]
  local src = b and b.pulls or G.all
  if grp == "@bosses" then src = {}; for _, p in ipairs(G.all) do if p.f.boss then table.insert(src, p) end end end
  local wn = {}
  for _, p in ipairs(src) do
    local r = { f = p.f, wipe = p.wipe }
    if p.wipe then wn[p.f.name] = (wn[p.f.name] or 0) + 1; r.n = wn[p.f.name] end
    table.insert(out, r)
  end
  return out
end
U.FightPullRows = pullRows
-- 15 Dec (Geo: "886 vs 885 is misleading"): your damage, healing and taken come from the log lines once the log is
-- read, the same count as your row in the Players table; the live count stands in until then
local function sumOf(list)
  local t = { dur = 0, dmg = 0, heal = 0, taken = 0, deaths = 0 }
  for _, f in ipairs(list) do
    local m = U.PullMine and U.PullMine(S.log, f)
    t.dur = t.dur + (f.dur or 0)
    if m then
      t.dmg = t.dmg + (m.d or 0); t.heal = t.heal + (m.h or 0); t.taken = t.taken + (m.t or 0)
    else
      t.dmg = t.dmg + (f.dmg or 0); t.heal = t.heal + (f.heal or 0); t.taken = t.taken + (f.taken or 0)
    end
    t.deaths = t.deaths + table.getn(f.deaths or {})
  end
  return t
end
local function rate(t) return t.dur > 0 and t.dmg / t.dur or 0 end
local function logNote(L, G)
  local n, nb = table.getn(L.fights or {}), table.getn(G.bosses)
  local txt = OG_L("%d pulls · %d bosses", n, nb)
  if G.wipes > 0 then txt = txt .. " · " .. (G.wipes == 1 and OG_L("1 wipe, not counted") or OG_L("%d wipes, not counted", G.wipes)) end
  return txt
end

-- ---------- build ----------
local LBL_H = 8 + 16 + 4   -- a section label: 8 above, the 16 px line, 4 under (9 bosses fit under the 3 top rows)
local function leftRow(left, barW)
  local r = CreateFrame("Button", nil, left)
  r:SetWidth(LEFT_W); r:SetHeight(ROW_H)
  r.sel = U.Rect(r, "BACKGROUND", U.C.picked); r.sel:SetPoint("TOPLEFT", 0, 0); r.sel:SetPoint("BOTTOMRIGHT", 0, 1); r.sel:Hide()
  U.HLine(r, ROW_H - 1, U.C.rowline)
  U.RowReact(r)
  r.name = U.Text(r, "sansM", 13, U.C.boss); r.name:SetWidth(128); r.name:SetJustifyH("LEFT")
  r.onEnter = function() if r.tipT then U.TipRows(r, r.tipT) end end
  r.dead = U.Rect(r, "ARTWORK", U.C.pvp); r.dead:SetWidth(3); r.dead:SetHeight(14); r.dead:SetPoint("LEFT", 2, 0); r.dead:Hide()
  U.Moves(r, r.name, "LEFT", r, "LEFT", 8, 0)
  r.tag = U.Tag(r); r.tag:Hide()
  r.time = U.Text(r, "mono", 12, U.C.muted)
  U.Moves(r, r.time, "LEFT", r, "LEFT", 8 + 128 + 8, 0)
  r.track = CreateFrame("Frame", nil, r); r.track:SetWidth(barW); r.track:SetHeight(6)
  r.track:SetPoint("LEFT", 8 + 128 + 8 + 34 + 8, 0)
  U.Box(r.track, { r = 3, fill = U.C.rowline })
  r.bar = CreateFrame("Frame", nil, r.track); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetHeight(6); r.bar:SetWidth(barW)
  r.barBox = U.Box(r.bar, { r = 3, fill = U.classHex() })
  r.barW = barW
  r.dps = U.Text(r, "mono", 12.5, U.C.fg); r.dps:SetJustifyH("RIGHT")
  U.Moves(r, r.dps, "RIGHT", r, "RIGHT", -8, 0)
  U.OnClick(r, function()
    -- 15 Dec (Geo: "I cannot go back into the whole raid"): a left row always goes back to its list, even when picked
    if U.PlayersBackToList then U.PlayersBackToList() end
    S.grp = this.grp; S.pull = nil; S.ppage = 0
    if S.view == "tl" and (S.grp == "raid" or S.grp == "trash" or S.grp == "@bosses") then S.view = "players" end
    U.RefreshFights()
  end)
  return r
end
local function label(left)
  local l = U.Text(left, "sansB", 12, U.C.muted)
  l.n = U.Text(left, "sans", 12, U.C.muted); l.n:SetPoint("LEFT", l, "RIGHT", 6, 0)
  return l
end
-- the Pulls table: START 56 · PULL (rest, with its tag) · TIME 50 · RAID DPS 76 · YOUR DPS 76 · DEATHS 58, 10 apart
local PCOLS = { { "start", 56, "Start" }, { "pull", 0, "Pull" }, { "time", 50, "Time" }, { "raid", 76, "Raid DPS" },
  { "mine", 76, "Your DPS" }, { "deaths", 58, "Deaths" } }
local function buildPulls(parent, RW)
  local f = CreateFrame("Frame", nil, parent)
  f:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -(30 + 12)); f:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
  f:Hide()
  local fixed = 0
  for i, c in ipairs(PCOLS) do if c[2] > 0 then fixed = fixed + c[2] end end
  PCOLS[2][2] = RW - 16 - fixed - 10 * (table.getn(PCOLS) - 1)
  local x = 8
  f.heads = {}
  for _, c in ipairs(PCOLS) do
    local h = U.Text(f, "sansB", 12, U.C.muted); h:SetText(OG_Upper(OG_L(c[3])))
    h:SetWidth(c[2]); h:SetJustifyH(c[1] == "pull" and "LEFT" or "RIGHT")
    if c[1] == "start" then h:SetJustifyH("LEFT") end
    h:SetPoint("TOPLEFT", x, -6)
    c.x = x; x = x + c[2] + 10
    f.heads[c[1]] = h
  end
  f.top = 6 + U.LH.lbl + 6
  f.per = math.floor((U.BODY_H - 42 - f.top) / ROW_H)
  f.rows = {}
  for i = 1, f.per do
    local r = CreateFrame("Button", nil, f)
    r:SetWidth(RW); r:SetHeight(ROW_H)
    r:SetPoint("TOPLEFT", 0, -(f.top + (i - 1) * ROW_H))
    U.HLine(r, ROW_H - 1, U.C.rowline)
    U.RowReact(r)
    r.cells = {}
    for _, c in ipairs(PCOLS) do
      local fs
      if c[1] == "pull" then fs = U.Text(r, "sansM", 13, U.C.fg) else fs = U.Text(r, "mono", 12.5, U.C.muted) end
      fs:SetWidth(c[2]); fs:SetJustifyH((c[1] == "pull" or c[1] == "start") and "LEFT" or "RIGHT")
      U.Moves(r, fs, "LEFT", r, "LEFT", c.x, 0)
      r.cells[c[1]] = fs
    end
    r.tag = U.Tag(r); r.tag:Hide()
    r.onEnter = function() if r.tipT then U.TipRows(r, r.tipT) end end
    U.OnClick(r, function() S.pull = this.fight; U.RefreshFights() end)
    f.rows[i] = r
  end
  f.more = U.Button(f, "more", "", function() S.ppage = S.ppage + 1; U.RefreshFights() end)
  return f
end

local function build(page)
  local left = CreateFrame("Frame", nil, page); left:SetPoint("TOPLEFT", 0, 0); left:SetWidth(LEFT_W); left:SetHeight(U.BODY_H)
  local right = CreateFrame("Frame", nil, page); right:SetPoint("TOPLEFT", LEFT_W + 24, 0); right:SetPoint("BOTTOMRIGHT", 0, 0)
  P.left, P.right, P.page = left, right, page
  local RW = U.BODY_W - LEFT_W - 24   -- 794
  P.RW = RW
  U.PlayersBuild(right, RW)
  right = CreateFrame("Frame", nil, P.right); right:SetAllPoints(P.right)
  P.view = right

  -- log drop-down, full width, its arrow on the right
  P.logBtn = U.Button(left, "button", "", function()
    if U.InCombat() then return end
    local items = {}
    for _, L in ipairs(logs()) do table.insert(items, { logLabel(L), L }) end
    U.Menu(this, items, function(L) S.log = L; S.grp = "raid"; S.pull = nil; S.page = 0; S.ppage = 0; U.RefreshFights() end)
  end, true)
  P.logBtn:AlignLeft()
  P.logBtn:SetPoint("TOPLEFT", 0, 0)
  P.logNote = U.Text(left, "sans", 12.5, U.C.muted)
  P.logNote:SetPoint("TOPLEFT", 0, -(30 + 6))

  -- Geo 13 Dec: "Show dummy tests" at the bottom of the column
  local dm = CreateFrame("Frame", nil, left); dm:SetWidth(LEFT_W); dm:SetHeight(20)
  dm:SetPoint("BOTTOMLEFT", left, "BOTTOMLEFT", 0, 0)
  local t = CreateFrame("Button", nil, dm)
  t:SetWidth(36); t:SetHeight(20); t:SetPoint("LEFT", 0, 0)
  t.onF = CreateFrame("Frame", nil, t); t.onF:SetAllPoints(t); U.Box(t.onF, { r = 10, fill = U.C.epic })
  t.offF = CreateFrame("Frame", nil, t); t.offF:SetAllPoints(t); U.Box(t.offF, { r = 10, fill = U.C.line })
  t.knob = CreateFrame("Frame", nil, t); t.knob:SetWidth(16); t.knob:SetHeight(16)
  if t.knob.SetFrameLevel and t.GetFrameLevel then t.knob:SetFrameLevel((t:GetFrameLevel() or 1) + 4) end
  U.Box(t.knob, { r = 8, fill = U.C.white })
  function t:SetPicked(on)
    self.on = on and true or false
    if self.on then self.onF:Show(); self.offF:Hide() else self.onF:Hide(); self.offF:Show() end
    self.knob:ClearAllPoints()
    if self.on then self.knob:SetPoint("RIGHT", t, "RIGHT", -2, 0) else self.knob:SetPoint("LEFT", t, "LEFT", 2, 0) end
  end
  U.OnClick(t, function()
    local c = U.Char(); if not c then return end
    c.showDummy = (not t.on) and true or nil
    S.grp = "raid"; S.pull = nil; S.page = 0; S.ppage = 0
    U.RefreshFights()
  end)
  P.dummySw = t
  P.dummyText = U.Text(dm, "sans", 12.5, U.C.muted); P.dummyText:SetText(OG_L("Show dummy tests"))
  P.dummyText:SetPoint("LEFT", t, "RIGHT", 10, 0)
  P.dummyRow = dm

  -- the list: Whole raid · BOSSES label · boss rows · TRASH label · All trash
  P.rowsTop = 30 + 6 + U.LH.nt + 10
  P.rowsBottom = U.BODY_H - 10 - 20 - 8
  local barW = LEFT_W - 16 - 128 - 34 - 40 - 3 * 8
  P.raidRow = leftRow(left, barW)
  P.bossAllRow = leftRow(left, barW)   -- 15 Dec (Geo): Bosses and trash · Bosses · Trash at the top
  P.trashRow = leftRow(left, barW)
  P.bossLbl, P.trashLbl = label(left), label(left)
  P.maxRows = math.floor((P.rowsBottom - P.rowsTop) / ROW_H)
  P.rows = {}
  for i = 1, P.maxRows do P.rows[i] = leftRow(left, barW) end
  P.more = U.Button(left, "more", "", function() S.page = S.page + 1; U.RefreshFights() end)

  -- right: the title row (30 px), then Players, Pulls (or one pull's Summary card) or the Timeline.
  -- Its right end: Players · Pulls (+ Timeline on a boss). No Summary chip: your Summary = click your row in Players.
  local row = P.right
  P.title = U.Text(row, "sc", 17, U.C.boss); P.title:SetPoint("LEFT", row, "TOPLEFT", 0, -15)
  P.stats = U.Text(row, "mono", 12.5, U.C.muted); P.stats:SetPoint("LEFT", P.title, "RIGHT", 12, 0)
  P.titleHit = CreateFrame("Frame", nil, row); U.TipOn(P.titleHit); P.titleHit:EnableMouse(false)
  P.vTl = U.Chip(row, OG_L("Timeline"), function() S.view = "tl"; U.RefreshFights() end)
  P.vPu = U.Chip(row, OG_L("Pulls"), function() if S.view == "pulls" then S.pull = nil end S.view = "pulls"; U.RefreshFights() end)
  P.vPl = U.Chip(row, OG_L("Players"), function()
    if S.view == "players" and U.PlayersBackToList then U.PlayersBackToList() end
    S.view = "players"
    if S.log and not U.PlayersReady(S.log) and not U.PlayersLoading() then U.PlayersLoad(S.log) end
    U.RefreshFights()
  end)
  P.apBtn = P.vPl   -- older tests and links call it by this name
  -- "‹ All pulls" with one pull open in Pulls; "‹ All players" with one player open in Players (15 Dec, Geo)
  P.back = U.Button(row, "more", OG_L("‹ All pulls"), function()
    if S.pull then S.pull = nil elseif U.PlayersBackToList then U.PlayersBackToList() end
    U.RefreshFights()
  end)
  P.back:Hide()
  P.pulls = buildPulls(right, RW)
  P.card = U.SummaryCard(right, RW, U.BODY_H - 30 - 12)
  P.card:SetPoint("TOPLEFT", 0, -(30 + 12))
  U.TimelineBuild(right, RW, U.BODY_W, U.BODY_H - 30 - 12)
end

-- the Timeline needs the log's full record (the parts, the file or the lines kept in the save)
local function hasRecord(L)
  return L and L.t0 and (L.full or L.file or L.files or (L.ev and table.getn(L.ev) > 0)) and true or false
end

local function fillLeft(r, grp, name, color, list, maxD, picked, tag)
  r.grp = grp
  local t = sumOf(list)
  local w = 128
  if tag then r.tag:Set("muted", tag); r.tag:ClearAllPoints(); w = 128 - 6 - r.tag:GetWidth() end
  U.FitName(r.name, name, w, r)
  r.name:SetTextColor(U.hex(color))
  if tag then r.tag:SetPoint("LEFT", r.name, "LEFT", math.min(w, U.TextFits(r.name, r.name:GetText() or "")) + 6, 0); r.tag:Show() else r.tag:Hide() end
  r.dead:Hide()   -- 15 Dec (Geo: "why the pink line?"): no death mark on these rows; deaths are in the title and Pulls
  U.Num(r.time, U.Clock(t.dur))
  local d = rate(t)
  r.bar:SetWidth(math.max(1, maxD > 0 and math.floor(r.barW * d / maxD + 0.5) or 1))
  r.barBox:SetFill(U.classHex())
  U.Num(r.dps, U.Comma(d))
  if picked then r.sel:Show() else r.sel:Hide() end
  r:Show()
end

local function fillPulls(L, G)
  local F = P.pulls
  local list = pullRows(G, S.grp)
  local n = table.getn(list)
  local per = F.per
  if n > per then per = F.per - 1 end
  local pages = math.max(1, math.ceil(n / per))
  if S.ppage >= pages then S.ppage = 0 end
  local first = S.ppage * per
  local t0 = L.t0 or (L.fights and L.fights[1] and L.fights[1].at) or 0
  local shown = 0
  for i, r in ipairs(F.rows) do
    local p = (i <= per) and list[first + i] or nil
    if p then
      local f = p.f
      r.fight = f
      local c = r.cells
      local st = f.at and math.max(0, f.at - t0)
      if st and st >= 3600 then st = string.format("%d:%02d:%02d", math.floor(st / 3600), math.floor(math.mod(st, 3600) / 60), math.floor(math.mod(st, 60)))
      elseif st then st = U.Clock(st) end
      U.Num(c.start, st or "")
      local tag
      if p.wipe then tag = { "muted", OG_L("wipe %d", p.n or 1) } elseif f.boss then tag = { "ok", OG_L("kill") } end
      local w = PCOLS[2][2]   -- the column's own width (the cell shrinks to its text, so never read it back)
      if tag then r.tag:Set(tag[1], tag[2]); w = w - 6 - r.tag:GetWidth() end
      U.FitName(c.pull, f.name or OG_L("Fight"), w, r)
      c.pull:SetTextColor(U.hex(f.boss and U.C.boss or U.C.fg))
      if tag then r.tag:ClearAllPoints(); r.tag:SetPoint("LEFT", c.pull, "LEFT", math.min(w, U.TextFits(c.pull, c.pull:GetText() or "")) + 6, 0); r.tag:Show() else r.tag:Hide() end
      U.Num(c.time, U.Clock(f.dur))
      local rd = U.PullRaidDps and U.PullRaidDps(L, f)
      U.Num(c.raid, rd and U.Comma(rd) or "—")
      U.Num(c.mine, U.Comma(dps(f)))
      local nd = table.getn(f.deaths or {})
      U.Num(c.deaths, tostring(nd))
      c.deaths:SetTextColor(U.hex(nd > 0 and U.C.pvp or U.C.muted))
      r:Show(); shown = i
    else r:Hide() end
  end
  if n > per then
    local rest = n - (first + shown)
    if rest <= 0 then rest = first end
    F.more:SetLabel(OG_L("%d more", rest))
    F.more:ClearAllPoints(); F.more:SetPoint("TOPLEFT", 0, -(F.top + shown * ROW_H + 10))
    F.more:Show()
  else F.more:Hide() end
end

-- ---------- refresh ----------
function U.RefreshFights()
  if not P.rows then return end
  local all = logs()
  local L = S.log
  local found = false
  for _, x in ipairs(all) do if x == L then found = true end end
  if not found then L = all[1]; S.log = L; S.grp = "raid"; S.pull = nil end
  if P.dummySw then P.dummySw:SetPicked(dummyOn()) end
  local G = L and groups(L)
  if G and S.grp ~= "raid" and S.grp ~= "trash" and S.grp ~= "@bosses" and not G.byName[S.grp or ""] then S.grp = "raid" end
  local isBoss = G and G.byName[S.grp or ""] and true or false
  local kill = isBoss and G.byName[S.grp].kill or nil
  local canTL = kill and hasRecord(L) and true or false
  if S.view == "tl" and not canTL then S.view = "players" end
  for _, r in ipairs(P.rows) do r:Hide() end
  P.raidRow:Hide(); P.bossAllRow:Hide(); P.trashRow:Hide(); P.bossLbl:Hide(); P.bossLbl.n:Hide(); P.trashLbl:Hide(); P.trashLbl.n:Hide(); P.more:Hide()
  P.back:Hide()
  if not L then
    P.logBtn:SetLabel(OG_L("No log")); P.logBtn:SetWidth(LEFT_W); P.logNote:SetText("")
    P.title:SetText(""); P.stats:SetText(""); P.statParts = nil
    P.card:Fill(nil); P.card:Hide(); P.pulls:Hide()
  else
    P.logBtn:SetLabel(logLabel(L))
    P.logBtn:SetWidth(LEFT_W)
    if P.logBtn.arrow then P.logBtn.arrow:ClearAllPoints(); P.logBtn.arrow:SetPoint("RIGHT", P.logBtn, "RIGHT", -13, -1) end
    P.logNote:SetText(logNote(L, G))
    -- the bars share one scale: the best DPS of the rows shown
    local maxD = math.max(rate(sumOf(G.raid)), rate(sumOf(G.trash)), rate(sumOf(G.kills)))
    for _, b in ipairs(G.bosses) do if b.kill then maxD = math.max(maxD, dps(b.kill)) end end
    local y = P.rowsTop
    P.raidRow:ClearAllPoints(); P.raidRow:SetPoint("TOPLEFT", 0, -y)
    -- 15 Dec (Geo via Lead): All · Bosses · Trash, like the site
    fillLeft(P.raidRow, "raid", OG_L("All (fights)"), U.C.fg, G.raid, maxD, S.grp == "raid")
    y = y + ROW_H
    local nb, nt = table.getn(G.bosses), table.getn(G.trash)
    -- 15 Dec (Geo: "an option to select bosses or trash, and both"): Bosses and trash · Bosses · Trash at the top,
    -- the two parts only when the log has both (else they'd repeat the first row); the boss list under them
    if nb > 0 and nt > 0 then
      P.bossAllRow:ClearAllPoints(); P.bossAllRow:SetPoint("TOPLEFT", 0, -y)
      fillLeft(P.bossAllRow, "@bosses", OG_L("Bosses"), U.C.boss, G.kills, maxD, S.grp == "@bosses")
      y = y + ROW_H
      P.trashRow:ClearAllPoints(); P.trashRow:SetPoint("TOPLEFT", 0, -y)
      fillLeft(P.trashRow, "trash", OG_L("Trash"), U.C.fg, G.trash, maxD, S.grp == "trash")
      y = y + ROW_H
    end
    nt = 0   -- no TRASH section at the bottom any more
    local tail = 0
    local room = math.floor((P.rowsBottom - y - (nb > 0 and LBL_H or 0) - tail) / ROW_H)
    if nb > 0 then
      local kt = 0
      for _, b in ipairs(G.bosses) do kt = kt + (b.kill and b.kill.dur or 0) end
      P.bossLbl:ClearAllPoints(); P.bossLbl:SetPoint("TOPLEFT", 0, -(y + 8))
      P.bossLbl:SetText(OG_Upper(OG_L("Bosses"))); P.bossLbl:Show()
      P.bossLbl.n:SetText(OG_L("%d kills · %s", nb, U.Clock(kt))); P.bossLbl.n:Show()
      y = y + LBL_H
      local per = nb
      if nb > room then per = math.max(1, math.floor((P.rowsBottom - y - tail - 10 - 24) / ROW_H)) end
      local pages = math.max(1, math.ceil(nb / per))
      if S.page >= pages then S.page = 0 end
      local first = S.page * per
      local shown = 0
      for i = 1, math.min(per, table.getn(P.rows)) do
        local b = G.bosses[first + i]
        if b then
          local r = P.rows[i]
          r:ClearAllPoints(); r:SetPoint("TOPLEFT", 0, -(y + (i - 1) * ROW_H))
          local tag = b.wipes > 0 and (b.wipes == 1 and OG_L("1 wipe") or OG_L("%d wipes", b.wipes)) or nil
          fillLeft(r, b.name, b.name, U.C.boss, { b.kill }, maxD, S.grp == b.name, tag)
          shown = i
        end
      end
      y = y + shown * ROW_H
      if nb > per then
        local rest = nb - (first + shown)
        if rest <= 0 then rest = first end
        P.more:SetLabel(OG_L("%d more", rest))
        P.more:ClearAllPoints(); P.more:SetPoint("TOPLEFT", 0, -(y + 10)); P.more:Show()
        y = y + 10 + 24
      end
    end
    if nt > 0 then
      P.trashLbl:ClearAllPoints(); P.trashLbl:SetPoint("TOPLEFT", 0, -(y + 8))
      P.trashLbl:SetText(OG_Upper(OG_L("Trash"))); P.trashLbl:Show()
      P.trashLbl.n:SetText(nt == 1 and OG_L("1 pull") or OG_L("%d pulls", nt)); P.trashLbl.n:Show()
      y = y + LBL_H
      P.trashRow:ClearAllPoints(); P.trashRow:SetPoint("TOPLEFT", 0, -y)
      fillLeft(P.trashRow, "trash", OG_L("All trash"), U.C.fg, G.trash, maxD, S.grp == "trash")
    end

    -- the title row: the picked row's name and its numbers (one pull open in Pulls: that pull)
    local list = counted(G, S.grp)
    if S.view ~= "pulls" then S.pull = nil end
    if S.pull then
      local o = U.FightSum(S.pull)
      o.tip = U.FightTip(pullRows(G, S.grp), S.pull)   -- compared with the pulls of the picked row, as listed
      P.title:SetText(o.title); P.title:SetTextColor(U.hex(o.color)); P.titleFull = o.title
      P.statParts = o.statParts
      P.pulls:Hide(); U.TimelineHide()
      P.card:Fill(o); P.card:Show()
    else
      local t = sumOf(list)
      local name = S.grp == "raid" and U.LogName(L) or (S.grp == "trash" and OG_L("Trash")) or (S.grp == "@bosses" and OG_L("Bosses")) or S.grp
      P.title:SetText(name); P.title:SetTextColor(U.hex((isBoss or S.grp == "@bosses") and U.C.boss or U.C.fg)); P.titleFull = name
      local _, myCls = UnitClass("player")
      local rateTxt = U.IsHealer(UnitName("player"), myCls, t.dmg, t.heal) and (U.Comma(t.dur > 0 and t.heal / t.dur or 0) .. " HPS")
        or (U.Comma(rate(t)) .. " DPS")
      local tk, dd = OG_L("%s taken", U.Comma(t.taken)), OG_L("%d deaths", t.deaths)
      P.statParts = { { "time", U.Clock(t.dur) }, { "dps", rateTxt }, { "taken", tk }, { "deaths", dd } }
      P.card:Fill(nil); P.card:Hide()
      if S.view == "tl" and canTL then
        P.pulls:Hide()
        U.TimelineShow(L, kill, U.TimelineListHidden())
      else
        U.TimelineHide()
        if S.view == "pulls" then fillPulls(L, G); P.pulls:Show() else P.pulls:Hide() end
      end
    end
  end
  if not L then U.TimelineHide() end
  -- Players reads the whole log by itself, out of combat, as soon as a log is open
  if L and not U.PlayersReady(L) and not U.PlayersLoading() and not U.InCombat() then U.PlayersLoad(L) end
  -- the view chips, right to left: Timeline (on a boss with a full record), Pulls, Players
  P.vTl:ClearAllPoints(); P.vPu:ClearAllPoints(); P.vPl:ClearAllPoints()
  if canTL then
    P.vTl:SetPoint("RIGHT", P.right, "TOPRIGHT", 0, -15); P.vTl:Show()
    P.vPu:SetPoint("RIGHT", P.vTl, "LEFT", -6, 0)
  else
    P.vTl:Hide(); P.vPu:SetPoint("RIGHT", P.right, "TOPRIGHT", 0, -15)
  end
  P.vPl:SetPoint("RIGHT", P.vPu, "LEFT", -6, 0)
  if L then P.vPl:Show(); P.vPu:Show() else P.vPl:Hide(); P.vPu:Hide(); P.vTl:Hide() end
  P.vPl:SetPicked(S.view == "players"); P.vPu:SetPicked(S.view == "pulls"); P.vTl:SetPicked(S.view == "tl" and canTL)
  if L and S.view == "players" then
    P.view:Hide(); U.PlayersParts.frame:Show(); U.RefreshPlayers()
  else
    U.PlayersParts.frame:Hide(); P.view:Show()
  end
  -- the back button: a pull open in Pulls, or a player open in Players
  local who = L and S.view == "players" and U.PlayersWho and U.PlayersWho()
  if L and (S.pull or who) then
    P.back:SetLabel(OG_L(S.pull and "‹ All pulls" or "‹ All players"))
    P.back:ClearAllPoints(); P.back:SetPoint("RIGHT", P.vPl, "LEFT", -10, 0); P.back:Show()
  end
  -- the left list hides only while the Timeline shows (its "‹" button); the right column then takes the full width
  local wide = canTL and S.view == "tl" and U.TimelineListHidden()
  P.right:ClearAllPoints()
  if wide then P.left:Hide(); P.right:SetPoint("TOPLEFT", P.page, "TOPLEFT", 0, 0)
  else P.left:Show(); P.right:SetPoint("TOPLEFT", P.page, "TOPLEFT", LEFT_W + 24, 0) end
  P.right:SetPoint("BOTTOMRIGHT", P.page, "BOTTOMRIGHT", 0, 0)
  if P.statParts then
    local rowW = wide and U.BODY_W or P.RW
    local rightW = (P.vPl:GetWidth() or 0) + 6 + (P.vPu:GetWidth() or 0)
    if canTL then rightW = rightW + 6 + (P.vTl:GetWidth() or 0) end
    if P.back:IsShown() then rightW = rightW + 10 + (P.back:GetWidth() or 0) end
    U.FitTitleRow(P.title, P.titleHit, P.stats, P.titleFull or P.title:GetText() or "", P.statParts, rowW - rightW - 12)
  else P.titleHit.tipT = nil; P.titleHit:EnableMouse(false); P.stats:SetText("")
  end
end
U.FightsParts = P

-- for Players: the log and the pulls the picked left row counts (wipes left out)
function U.FightsCounted()
  local L = S.log
  if not L then return nil end
  return L, counted(groups(L), S.grp)
end
function U.FightsShowPlayers(on) S.view = on and "players" or "pulls" end

U.AddTab("fights", "Fights", build, function() U.SpellIconReset(); U.RefreshFights() end)
-- pick log L and open pull f in Pulls (tests and links); a boss kill picks its boss row
function U.FightsPick(L, f)
  S.log = L; S.ppage = 0; S.page = 0
  S.grp = "raid"
  if f and f.boss then
    local b = groups(L).byName[f.name or ""]
    if b and b.kill == f then S.grp = f.name end
  end
  S.view = "pulls"; S.pull = f
  U.RefreshFights()
end
function U.FightsGroup(g) S.grp = g; S.pull = nil; U.RefreshFights() end   -- tests
U.FightsState = S
