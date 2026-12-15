-- OctoGear 6.0: what the Gear tab shows, worked out from the site's own score chain (UI_Score.lua).
-- No drawing here, so the tests can check every row and number against the site.
--   Swap now  = the optimizer's "best with my items"; each row's gain is the site's own: the plan's score minus the
--               plan with that slot put back to what you wear (off-hand counted with the weapon), biggest first.
--   Upgrades  = per slot, the best item you don't own, in the "best possible" set, as the site's per-slot picks count it:
--               the set with that item minus the same set with what you wear in that slot. Only gains above 0.
--   New loot  = the newest gear item you looted (your newest raid or world boss log, or since 6.0 the loot list),
--               shown for every spec (6.0.1, addendum 2 §7).
-- Heavy: runs out of combat only, spread over frames by UI_Gear.lua (S.onStep pause points).

local U = OG_UI
local S = U.Score
local M = {}
U.GearModel = M

M.SPECS = { { "Feral DPS", "cat" }, { "Bear", "bear" }, { "Restoration", "resto" }, { "Balance", "bal" } }
local SHORT = { cat = "Feral", bear = "Bear", resto = "Restoration", bal = "Balance" }

local function r1(v) return math.floor(v * 10 + 0.5) / 10 end
local function r2(v) return math.floor(v * 100 + 0.5) / 100 end
local function copy(t) local o = {}; for k, v in pairs(t) do o[k] = v end; return o end
local function has(t, v) for _, x in ipairs(t or {}) do if x == v then return true end end; return false end
local function key(r) return r and r.key or "" end

-- ---------- numbers as the boards write them: 1,774.1 · +202 · +19.55 ----------
function M.Num(v, dec)
  if v == nil then return "—" end
  -- 6.1.4: whole-number steps only. In game x / m and math.mod could leave a tiny remainder on a whole number,
  -- which printed as "84." (a "0" stripped down to nothing after the dot)
  local m = math.floor(10 ^ (dec or 1) + 0.5)
  local neg = v < 0
  local x = math.floor(math.abs(v) * m + 0.5)
  local int = math.floor((x + 0.5) / m)
  local frac = math.floor(x - int * m + 0.5)
  if frac < 0 then frac = 0 elseif frac >= m then int = int + 1; frac = frac - m end
  local s = string.format("%d", int)
  local out = ""
  while string.len(s) > 3 do out = "," .. string.sub(s, -3) .. out; s = string.sub(s, 1, -4) end
  out = s .. out
  if frac > 0 then
    local f = string.format("%0" .. (dec or 1) .. "d", frac)
    f = string.gsub(f, "0+$", "")
    if f ~= "" then out = out .. "." .. f end
  end
  return (neg and "-" or "") .. out
end
function M.Gain(v, dec) if v == nil then return "—" end; return (v > 0 and "+" or "") .. M.Num(v, dec) end

-- ---------- the character, from the add-on's own save ----------
local function db() return type(OctoGearDB) == "table" and OctoGearDB or {} end
local function itemDB(id) local d = db().items; return d and (d[tonumber(id)] or d[id]) end
function M.Info(id)
  local name, link, q, _, _, sub, _, loc, tex = GetItemInfo(tonumber(id) or id)
  local x = itemDB(id)
  if not q and x then q = x.q end
  if not tex and x and x.i then tex = "Interface\\Icons\\" .. x.i end
  return { name = name, q = q, sub = sub, loc = loc, tex = tex }
end
local function tipOf(id)
  local x = itemDB(id); local t = x and x.t
  if not t then return nil end
  local nl = string.find(t, "\n", 1, true)
  return nl and string.sub(t, nl + 1) or ""
end
function M.Char(c)
  return S.CharFrom(c, function(id) local i = M.Info(id); return i.loc, i.sub end, tipOf)
end

-- the spec to show: the one picked last, else the tree with the most points
function M.DefaultSpec(c)
  if c and c.ui and c.ui.spec then return c.ui.spec end
  local T = S.TalentsFrom(c or {})
  if T.cat then return "cat" elseif T.resto then return "resto" elseif T.bal then return "bal" end
  return "cat"
end

-- ---------- words ----------
local SLOTWORD = { Ring1 = "Ring 1", Ring2 = "Ring 2", Trinket1 = "Trinket 1", Trinket2 = "Trinket 2" }
local UPWORD = { Ring1 = "Ring", Ring2 = "Ring", Trinket1 = "Trinket", Trinket2 = "Trinket" }
-- the tooltip's own slot word, for the New loot line
local GAMEWORD = { Head = "Head", Neck = "Neck", Shoulders = "Shoulders", Cloak = "Back", Chest = "Chest", Wrists = "Wrist", Gloves = "Hands",
  Waist = "Waist", Legs = "Legs", Boots = "Feet", Rings = "Finger", Trinkets = "Trinket", ["2H Weapon"] = "Two-Hand", ["1H Weapon"] = "One-Hand",
  ["Off-hand"] = "Held In Off-hand", Idol = "Relic" }
local PLURAL = { Head = "helmets", Neck = "necks", Shoulders = "shoulders", Cloak = "cloaks", Chest = "chests", Wrists = "bracers", Gloves = "gloves",
  Waist = "belts", Legs = "legs", Boots = "boots", Rings = "rings", Trinkets = "trinkets", ["2H Weapon"] = "weapons", ["1H Weapon"] = "weapons",
  ["Off-hand"] = "off-hands", Idol = "idols" }
-- plan slots that a list slot fills
local PLANSLOTS = { Rings = { "Ring1", "Ring2" }, Trinkets = { "Trinket1", "Trinket2" }, ["2H Weapon"] = { "Weapon" }, ["1H Weapon"] = { "Weapon" } }
local ENCHFOR = { Head = "Head", Neck = "Neck/Ring", Rings = "Neck/Ring", Shoulders = "Shoulders", Cloak = "Cloak", Chest = "Chest", Wrists = "Wrists",
  Gloves = "Gloves", Waist = "Waist", Legs = "Legs", Boots = "Boots", ["2H Weapon"] = "2H Weapon", ["1H Weapon"] = "1H Weapon" }
local STATWORD = { AP = "Attack Power", SpellPower = "Spell Power", SpellDmg = "Spell Damage", SpellHit = "Spell Hit", SpellCrit = "Spell Crit",
  ["Crit +"] = "Crit", CastRegen = "Casting Regen", SpellPen = "Spell Penetration" }
local PCT = { Hit = 1, Crit = 1, ["Crit +"] = 1, Haste = 1, Dodge = 1, SpellHit = 1, SpellCrit = 1, CastRegen = 1 }
function M.StatText(k, v) return "+" .. M.Num(v, 2) .. (PCT[k] and "%" or "") .. " " .. OG_L(STATWORD[k] or k) end
local function whereWord(owned)
  if has(owned, "equipped") then return "Equipped", "ok" end
  if has(owned, "bags") then return "In bags", "bags" end
  if has(owned, "bank") then return "In bank", "bank" end
  return nil
end
M.WhereWord = whereWord
local function enchSlotWord(g) if g == "2H Weapon" or g == "1H Weapon" then return "Weapon" end; return g end

-- the site's item record for an id in this spec's lists (source, short source)
local function sheetIndex(D, mode)
  local o = {}
  for _, sl in ipairs(D.sheet[mode].slots) do
    for _, x in ipairs(sl.items) do if x.id and not o[x.id] then o[x.id] = x end end
    for _, x in ipairs(sl.removed) do if x.id and not o[x.id] then o[x.id] = x end end
  end
  return o
end

-- ---------- hit floor (G28) ----------
-- "Hit drops to 6% (cap 8%)" when going from plan a to plan b leaves you under the hit cap and lowers your hit.
-- Same hit as the score: talent hit + gear hit (S.planHit). Healers (cap 0) never get it.
function M.HitNote(X, a, b)
  local cap = S.CAP(X, b)   -- 6.1.5 (O23): the cap of plan b's weapon skill
  if not X.HK or not cap or cap <= 0 then return nil end
  local ha, hb = S.planHit(X, a), S.planHit(X, b)
  if not ha or not hb then return nil end
  if hb < cap - 0.001 and hb < ha - 0.001 then
    return OG_L("Hit drops to %s%% (cap %s%%)", M.Num(math.max(0, hb), 1), M.Num(cap, 1))
  end
  return nil
end

-- ---------- Swap now ----------
function M.Swaps(X, cur, plan)
  local score = S.score
  local sPlan = score(X, plan)
  local changed = {}
  for _, s in ipairs(S.BS) do if S.active(plan, s) and key(plan[s]) ~= key(cur[s]) then table.insert(changed, s) end end
  local wch = has(changed, "Weapon")
  local rows = {}
  for _, s in ipairs(changed) do
    if not (s == "Off-hand" and wch) and plan[s] then
      local rev = copy(plan)
      if s == "Weapon" or s == "Off-hand" then rev.Weapon = cur.Weapon; rev["Off-hand"] = cur["Off-hand"]
      else rev[s] = cur[s] end
      local n = plan[s]
      local w = n.owned and whereWord(n.owned)
      -- the hit note: this one swap made on what you wear now
      local one = copy(cur)
      if s == "Weapon" or s == "Off-hand" then one.Weapon = plan.Weapon; one["Off-hand"] = plan["Off-hand"] else one[s] = plan[s] end
      table.insert(rows, { s = s, item = n, eff = r1(sPlan - score(X, rev)),
        slot = (s == "Weapon" and n.twoH) and "Weapon (two-hand)" or (SLOTWORD[s] or s), where = w, hit = M.HitNote(X, cur, one), why = (s == "Weapon") and n.why or nil })
    end
  end
  S.ssort(rows, function(a, b) return b.eff < a.eff end)
  return rows
end

-- ---------- Upgrades ----------
function M.Upgrades(X, P, cur, plan, idx)
  local score = S.score
  local rows, seen = {}, {}
  for _, s in ipairs(S.BS) do
    if S.active(plan, s) then
      S.step()
      local c = cur[s]
      local used = {}
      for _, x in ipairs(S.BS) do if x ~= s and plan[x] and S.active(plan, x) then used[plan[x].key] = true end end
      -- 6.1.6 (G29, the two-hand rule, ported from the main site's picks table 1796514411-3720): a Weapon row's gain is
      -- the change from the Weapon + Off-hand you WEAR (a two-hand worn: no off-hand), never from a planned off-hand
      local base = copy(plan); base[s] = c
      if s == "Weapon" then
        if c and not c.twoH and cur["Off-hand"] then base["Off-hand"] = cur["Off-hand"] else base["Off-hand"] = nil end
      end
      local sB = score(X, base)
      local cand = {}
      for _, o in ipairs(S.poolFor(P, s)) do
        if not used[o.key] and not (c and o.key == c.key) and not o.owned then table.insert(cand, o) end
      end
      S.ssort(cand, function(a, b) return b.value < a.value end)
      -- a one-hand pick is counted with an off-hand, and the row names it: the planned off-hand (when the plan has a
      -- one-hand), else the best of the top 8 off-hands and the worn one, else none (site: ohPool / ohFor)
      local ohPool = {}
      if s == "Weapon" then
        local L = {}
        for _, x in ipairs(S.poolFor(P, "Off-hand")) do if not used[x.key] then table.insert(L, x) end end
        S.ssort(L, function(a, b) return b.value < a.value end)
        for i = 1, math.min(8, table.getn(L)) do table.insert(ohPool, L[i]) end
        local co = cur["Off-hand"]
        if co then local inL = false; for _, x in ipairs(ohPool) do if x.key == co.key then inL = true end end; if not inL then table.insert(ohPool, co) end end
      end
      local function ohFor(o)
        local po = plan["Off-hand"]
        if po and not (plan.Weapon and plan.Weapon.twoH) and po.key ~= o.key then return po end
        local bestOH, bs = nil, -1e9
        for _, x in ipairs(ohPool) do
          if x.key ~= o.key then
            local t = copy(plan); t.Weapon = o; t["Off-hand"] = x
            local v = score(X, t)
            if v > bs then bs = v; bestOH = x end
          end
        end
        local t0 = copy(plan); t0.Weapon = o; t0["Off-hand"] = nil
        if bestOH and bs > score(X, t0) then return bestOH end
        return nil
      end
      local best
      for i = 1, math.min(14, table.getn(cand)) do
        local o = cand[i]
        local alt = copy(plan); alt[s] = o
        local wOH, wW
        if s == "Weapon" then
          if o.twoH then alt["Off-hand"] = nil
          else alt["Off-hand"] = ohFor(o); wOH = alt["Off-hand"] or "none" end
          S.step()
        elseif s == "Off-hand" and plan.Weapon then wW = plan.Weapon end
        local eff = r1(score(X, alt) - sB)
        if not best or eff > best.eff then best = { o = o, eff = eff, alt = alt, wOH = wOH, wW = wW } end
      end
      if best and best.eff > 0 and not (seen[best.o.key] and seen[best.o.key].eff >= best.eff) then
        local o = best.o
        local slot = OG_L(UPWORD[s] or s)   -- 6.1.8 (O33): words only, nothing reads them back
        -- 6.1.6 (G29): which pair the gain is counted on
        if s == "Weapon" and o.twoH then slot = OG_L("Two-hand · replaces Weapon + Off-hand")
        elseif best.wOH then slot = OG_L("%s · + %s", slot, best.wOH == "none" and OG_L("no off-hand") or best.wOH.name)
        elseif best.wW then slot = OG_L("%s · with %s", slot, best.wW.name) end
        -- "Legs · breaks 8/8" when this item takes away a set bonus you have
        if c and c.setId and o.setId ~= c.setId then
          local n = (S.planSets(base))[c.setId] or 0
          local st = X.D.setById[c.setId]
          if st then for _, t in ipairs(st.n) do if n >= t and n - 1 < t then slot = OG_L("%s · breaks %d/%d", slot, n, st.size); break end end end
        end
        local x = idx[o.id]
        -- 6.1 (addendum 7 §3): where it drops, from Atlas-CFM, else AtlasLoot, else the shipped list (UI_Sources.lua)
        local src, place, how = nil, nil, nil
        if U.SourceOf then src, place, how = U.SourceOf(o.id) end
        local row = { s = s, item = o, eff = best.eff, slot = slot, src = src, source = place, srcHow = how, cat = x and x.cat or nil,
          hit = M.HitNote(X, base, best.alt), why = (s == "Weapon") and o.why or nil }
        if seen[o.key] then for i, r in ipairs(rows) do if r.item.key == o.key then table.remove(rows, i); break end end end
        seen[o.key] = row
        table.insert(rows, row)
      end
    end
  end
  S.ssort(rows, function(a, b) return b.eff < a.eff end)
  return rows
end

-- ---------- enchants: "Best on N of M slots" and what's missing ----------
-- 6.0.1 (addendum 2 §9): the enchant that's on each slot is scored with the same weights; a slot counts as best when
-- the best enchant doesn't score higher than it. Only the weapon group you wield counts (a 2H weapon never gets the
-- 1H enchant advice). An enchant that isn't in the list is scored from its own text. A lower one is never suggested.
local function weaponKind(X)
  for _, it in ipairs(X.equipped or {}) do
    for _, sk in ipairs(it.slotKeys or {}) do
      if sk == "MainHandSlot" then return (S.itemSlot(it) == "2H Weapon") and "2H Weapon" or "1H Weapon" end
    end
  end
  return nil
end
local function enchValue(X, lines)
  local v = 0
  for k, q in pairs(S.enchStats(lines) or {}) do if type(q) == "number" then v = v + (X.W[k] or 0) * q end end
  return r2(v)
end
M.EnchValue = enchValue
function M.Enchants(X, groups)
  local wk = weaponKind(X)
  local n, total, missing, worst = 0, 0, {}, nil
  local rows = {}
  for _, g in ipairs(groups) do
    local weapon = g.slot == "2H Weapon" or g.slot == "1H Weapon"
    if not (weapon and wk and g.slot ~= wk) then
      total = total + 1
      local bis, haveV = nil, nil
      for _, r in ipairs(g.rows) do
        if r.bis and (not bis or (r.value or 0) > (bis.value or 0)) then bis = r end
        if r.have and r.value and (not haveV or r.value > haveV) then haveV = r.value end
      end
      if not haveV then
        for _, cu in ipairs(g.current or {}) do local v = enchValue(X, cu.lines); if v > 0 and (not haveV or v > haveV) then haveV = v end end
      end
      g.haveV = haveV
      local best = g.haveBis or (bis and bis.value and haveV and haveV >= bis.value)
      g.best = best and true or false
      if best then n = n + 1
      else
        local w = enchSlotWord(g.slot)
        if not has(missing, w) then table.insert(missing, w) end
        -- 6.0.2 (addendum 5 §1): one row per slot that isn't at its best: the best enchant, what's on now, the gain
        if bis then
          local now = nil
          for _, cu in ipairs(g.current or {}) do
            for _, l in ipairs(cu.lines or {}) do if not now then now = l end end
          end
          local gain = bis.value and r1(bis.value - (haveV or 0)) or nil
          table.insert(rows, { slot = w, name = bis.name, now = now or OG_L("None"), gain = gain })
        end
        if bis and bis.value then
          local gap = bis.value - (haveV or 0)
          if gap > 0 and (not worst or gap > worst.gap) then worst = { gap = gap, slot = w, row = bis } end
        end
      end
    end
  end
  -- biggest gain first; a slot the site has no value for ("—") goes last
  S.ssort(rows, function(a, b)
    if a.gain and b.gain then return b.gain < a.gain end
    return a.gain ~= nil and b.gain == nil
  end)
  return { n = n, total = total, line1 = OG_L("Best on %d of %d slots", n, total), rows = rows }
end
-- "+69.0": the enchant gain always with one decimal, as the board writes it
function M.Gain1(v)
  if v == nil then return "—" end
  local x = math.floor(math.abs(v) * 10 + 0.5)
  local int = math.floor((x + 0.5) / 10)
  local d = math.floor(x - int * 10 + 0.5)
  if d < 0 then d = 0 elseif d > 9 then int = int + 1; d = d - 10 end
  local s = M.Num(int, 0) .. "." .. string.format("%d", d)
  return (v < 0 and "-" or "+") .. s
end

-- the best enchant's line for a list slot: "Truesilver Belt Buckle · +8 Healing" (+ " ✓" when it's already on)
local function enchLine(X, groups, slot, equipped)
  local g0 = ENCHFOR[slot]
  if not g0 then return nil end
  for _, g in ipairs(groups) do
    if g.slot == g0 then
      for _, r in ipairs(g.rows) do
        if r.bis then
          local bk, bv = nil, -1
          for k, v in pairs(r.stats or {}) do local wv = (X.W[k] or 0) * v; if wv > bv then bk, bv = k, wv end end
          local t = r.name .. (bk and (" · " .. M.StatText(bk, r.stats[bk])) or "")
          if equipped and r.have then t = t .. " ✓" end
          return t
        end
      end
    end
  end
  return nil
end

-- ---------- New loot ----------
local function findIn(R, id)
  for _, sl in ipairs(R) do
    for i, x in ipairs(sl.items) do if (x.ownedId or x.id) == id then return sl, x, i end end
  end
end
local function wornIn(R, slot)
  for _, sl in ipairs(R) do
    if sl.slot == slot then
      local lo
      for _, x in ipairs(sl.items) do if x.owned and has(x.owned, "equipped") and x.value and (not lo or x.value < lo.value) then lo = x end end
      return lo
    end
  end
end
-- the game's slot word for an item that isn't in this spec's lists
local LOCWORD = { INVTYPE_HEAD = "Head", INVTYPE_NECK = "Neck", INVTYPE_SHOULDER = "Shoulders", INVTYPE_CLOAK = "Back",
  INVTYPE_CHEST = "Chest", INVTYPE_ROBE = "Chest", INVTYPE_WRIST = "Wrist", INVTYPE_HAND = "Hands", INVTYPE_WAIST = "Waist",
  INVTYPE_LEGS = "Legs", INVTYPE_FEET = "Feet", INVTYPE_FINGER = "Finger", INVTYPE_TRINKET = "Trinket",
  INVTYPE_2HWEAPON = "Two-Hand", INVTYPE_WEAPON = "One-Hand", INVTYPE_WEAPONMAINHAND = "Main Hand",
  INVTYPE_WEAPONOFFHAND = "Off Hand", INVTYPE_SHIELD = "Off Hand", INVTYPE_HOLDABLE = "Held In Off-hand",
  INVTYPE_RELIC = "Relic", INVTYPE_RANGED = "Ranged", INVTYPE_THROWN = "Thrown", INVTYPE_RANGEDRIGHT = "Ranged" }
-- gear = something you wear: the game's slot, else the saved tooltip's slot line
local SLOTLINE = { Head = 1, Neck = 1, Shoulder = 1, Back = 1, Chest = 1, Wrist = 1, Hands = 1, Waist = 1, Legs = 1, Feet = 1,
  Finger = 1, Trinket = 1, ["Two-Hand"] = 1, ["One-Hand"] = 1, ["Main Hand"] = 1, ["Off Hand"] = 1, ["Held In Off-hand"] = 1, Relic = 1 }
local function isGear(id)
  local i = M.Info(id)
  if i.loc and i.loc ~= "" then return LOCWORD[i.loc] ~= nil end
  for l in string.gfind(tipOf(id) or "", "[^\n]+") do
    local _, _, w = string.find(l, "^([%a%- ]-)%s*\t"); w = w or l
    if SLOTLINE[w] then return true end
  end
  return false
end
M.IsGear = isGear
-- 6.1.3 (spec G3, Geo 4 Dec): New loot shows green (uncommon) or better only, at every level; grey and white
-- items are skipped, and so is an item whose quality the game doesn't know
local function greenPlus(id) local q = M.Info(id).q; return q ~= nil and q >= 2 end
M.GreenPlus = greenPlus
local function nameOf(id)
  local i = M.Info(id)
  if i.name then return i.name end
  local x = itemDB(id); local t = x and x.t
  if t then local nl = string.find(t, "\n", 1, true); return nl and string.sub(t, 1, nl - 1) or t end
  return OG_L("Item %s", id)
end

-- the newest gear item looted in a log ("You receive loot" lines, the 10 minutes after included): { id, t, z }
local logCache = {}
function M.LogLoot(L)
  if not L then return nil end
  local key = (L.t0 or 0) .. ":" .. (L.fullParts or 0) .. ":" .. table.getn(L.ev or {}) .. ":" .. table.getn(L.after or {})
  if logCache[L] and logCache[L].key == key then return logCache[L].v, logCache[L].all end
  local code = OG_ChanCode and OG_ChanCode("CHAT_MSG_LOOT") or 57
  local pat = "([%d%.]+)\t" .. code .. "\tYou receive loot: [^\n]-item:(%d+)"
  local best
  local all = {}   -- 15 Dec (task 2): every gear item looted in the log, for New loot's per-spec pick
  -- the gear loot in one piece of text: the newest, and all of them
  local function scanOne(text)
    local i, b0, list = 1, nil, {}
    while true do
      local a, b, ts, id = string.find(text, pat, i)
      if not a then break end
      i = b + 1
      local t = (L.t0 or 0) + (tonumber(ts) or 0)
      if isGear(id) and greenPlus(id) then
        table.insert(list, { id = tonumber(id), t = t })
        if not b0 or t >= b0.t then b0 = { id = tonumber(id), t = t } end
      end
    end
    if b0 then b0.list = list end
    return b0
  end
  local function keep(b0) if b0 then for _, x in ipairs(b0.list or {}) do table.insert(all, x) end end end
  local function scan(text) local b0 = scanOne(text); keep(b0); if b0 and (not best or b0.t >= best.t) then best = b0 end end
  -- 6.1.8 (A): each saved block of the log is read in pieces of about 150,000 characters, cut at a line break
  -- (only clients without Nampower still keep these blocks)
  local function scanPart(ch, a, b) return scanOne(string.sub(ch, a, b)) end
  if L.full and not L.trimmed then
    for _, ch in ipairs(L.full) do
      local a, n = 1, string.len(ch)
      while a <= n do
        local b = n
        if a + 150000 < n then b = string.find(ch, "\n", a + 150000, true) or n end
        local b0 = S.memo(true, scanPart, ch, a, b)
        keep(b0)
        if b0 and (not best or b0.t >= best.t) then best = b0 end
        a = b + 1
      end
    end
  else for _, e in ipairs(L.ev or {}) do scan(e) end end
  for _, e in ipairs(L.after or {}) do scan(e) end
  local z = U.LogName and U.LogName(L) or L.zone
  if best then best = { id = best.id, t = best.t, z = z } end
  for _, x in ipairs(all) do x.z = z end
  logCache[L] = { key = key, v = best, all = all }
  return best, all
end

-- the newest of: your newest listed log's loot, and the loot list kept since 6.0
function M.NewestLoot(c)
  local list = M.LootList(c)
  return list and list[1]
end
-- 15 Dec (task 2): every gear item you looted (newest log + the loot list, 20 kept), newest first, each id once
function M.LootList(c)
  if not c then return nil end
  local out, seen = {}, {}
  local logs = U.FightLogs and U.FightLogs() or {}
  if logs[1] then local _, all = M.LogLoot(logs[1]); for _, x in ipairs(all or {}) do table.insert(out, x) end end
  for _, l in ipairs(c.loot or {}) do
    if isGear(l.id) and greenPlus(l.id) then table.insert(out, { id = l.id, t = l.t or 0, z = l.z }) end
  end
  table.sort(out, function(a, b) return (a.t or 0) > (b.t or 0) end)
  local list = {}
  for _, x in ipairs(out) do if not seen[x.id] then seen[x.id] = true; table.insert(list, x) end end
  return list
end
-- 15 Dec (task 2, Geo): armor your class can wear (cloth, leather, mail, plate, shields, relics). Weapons are left to
-- the spec's gear list (rule 3), which only holds weapons the class can use.
local WEAR = {
  WARRIOR = { Cloth = 1, Leather = 1, Mail = 1, Plate = 1, Shields = 1 }, PALADIN = { Cloth = 1, Leather = 1, Mail = 1, Plate = 1, Shields = 1, Librams = 1 },
  HUNTER = { Cloth = 1, Leather = 1, Mail = 1 }, SHAMAN = { Cloth = 1, Leather = 1, Mail = 1, Shields = 1, Totems = 1 },
  ROGUE = { Cloth = 1, Leather = 1 }, DRUID = { Cloth = 1, Leather = 1, Idols = 1 },
  MAGE = { Cloth = 1 }, PRIEST = { Cloth = 1 }, WARLOCK = { Cloth = 1 } }
local ARMORSUB = { Cloth = 1, Leather = 1, Mail = 1, Plate = 1, Shields = 1, Librams = 1, Idols = 1, Totems = 1 }
function M.CanWear(cls, id)
  local sub = M.Info(id).sub
  if not sub then   -- the game doesn't know the item yet: the saved tooltip's slot line ("Waist<tab>Mail")
    for l in string.gfind(tipOf(id) or "", "[^\n]+") do
      local _, _, w2 = string.find(l, "\t%s*(%a+)%s*$")
      if w2 and ARMORSUB[w2] then sub = w2; break end
    end
  end
  local w = WEAR[cls or ""]
  if not w or not sub or not ARMORSUB[sub] then return true end
  return w[sub] ~= nil
end

-- 6.1.8 (O36): the All classes site's bag extras. Hunters: quivers (bows, crossbows) and ammo pouches (guns) speed up
-- ranged attacks; the best one this hunter can get (the kind that fits the worn weapon, both when none; faction and the
-- open sources kept), no score. Warlocks: one note line with the soul bags. Others: nil.
local QV = {
  { 18714, "Ancient Sinew Wrapped Lamina", "Quiver", 15, "World boss · Azuregos", "world", "" },
  { 19319, "Harpy Hide Quiver", "Quiver", 15, "Reputation · Stormpike Guard", "rep", "A" },
  { 19320, "Gnoll Skin Bandolier", "Ammo pouch", 15, "Reputation · Stormpike Guard", "rep", "A" },
  { 61549, "Swiftfeather Quiver", "Quiver", 14, "Rare spawn", "rare", "" },
  { 2662, "Ribbly's Quiver", "Quiver", 14, "Blackrock Depths", "dungeon", "" },
  { 2663, "Ribbly's Bandolier", "Ammo pouch", 14, "Blackrock Depths", "dungeon", "" },
}
M.QV = QV
-- the worn ranged weapon's kind: "Quiver" for bows and crossbows, "Ammo pouch" for guns, nil when none is known
function M.RangedKind(X)
  for _, it in ipairs(X.CHAR and X.CHAR.items or {}) do
    local worn = false
    for _, w in ipairs(it.where or {}) do if w == "equipped" then worn = true end end
    if worn then
      for _, k in ipairs(it.slotKeys or {}) do
        if k == "RangedSlot" then
          local ln = S.weaponLine(it.tooltip)
          if ln == "Guns" then return "Ammo pouch" end
          if ln == "Bows" or ln == "Crossbows" then return "Quiver" end
        end
      end
    end
  end
  return nil
end
function M.Bag(X)
  local cls = X.D and X.D.cls
  if cls == "HUNTER" then
    local kind = M.RangedKind(X)
    local fac = X.CHAR and X.CHAR.faction == "Alliance" and "A" or "H"
    local have = {}
    for _, it in ipairs(X.CHAR and X.CHAR.items or {}) do have[tonumber(it.id) or 0] = true end
    for _, q in ipairs(QV) do
      if (not kind or q[3] == kind) and (q[7] == "" or q[7] == fac) and (not X.SRC or X.SRC[q[6]]) then
        return { kind = "row", id = q[1], name = q[2], slot = OG_L(kind and q[3] or "Quiver / Ammo pouch"),
          sub = OG_L(q[3]) .. " · " .. q[5] .. (have[q[1]] and (" · " .. OG_L("You have it")) or ""), gain = "+" .. q[4] .. "%" }
      end
    end
  elseif cls == "WARLOCK" then
    return { kind = "note", text = OG_L("Soul bags can save a reagent: Core Felcloth Bag 25%, Felcloth Bag 20%, Soul Pouch 15%.") }
  end
  return nil
end

function M.Loot(X, R, cur, groups, c, D)
  -- 6.1.8 (A): one saved piece, because LogLoot's own cache would skip pieces when the build runs again
  -- 15 Dec (task 2, Geo): the newest looted item that 1. your class can wear, 2. you still have (worn, bags or bank),
  -- 3. is in this spec's gear list with a value above 0 and 4. beats what you wear in that slot for this spec.
  -- Each spec picks its own; none passes: no card.
  local list = S.memo(false, M.LootList, c)
  if not list then return nil end
  local cls = D and D.cls or (X.D and X.D.cls)
  local L, sl, x
  for _, cand in ipairs(list) do
    local cid = tostring(cand.id)
    local s1, x1 = findIn(R, cid)
    if x1 and x1.value and x1.value > 0 and x1.owned and M.CanWear(cls, cid) then
      local w = wornIn(R, s1.slot)
      if not w or ((w.ownedId or w.id) ~= cid and x1.value > (w.value or 0)) then L, sl, x = cand, s1, x1; break end
    end
  end
  if not L then return nil end
  local id = tostring(L.id)
  local info = M.Info(id)
  local o = { id = id, name = (x and x.name) or nameOf(id), q = info.q, tex = info.tex, link = "item:" .. id .. ":0:0:0" }
  o.when = (L.z and L.z ~= "" and (L.z .. " · ") or "") .. U.DayTime(L.t)
  -- the line under the name: slot · type · main stats
  local tip = tipOf(id) or ""
  for _, it in ipairs(X.CHAR.items) do if it.id == id and string.len(it.tooltip or "") > string.len(tip) then tip = it.tooltip end end
  local parts = { OG_L((sl and (GAMEWORD[sl.slot] or sl.slot)) or LOCWORD[info.loc or ""] or "") }
  if parts[1] == "" then parts = {} end
  if info.sub and info.sub ~= "" and info.sub ~= "Miscellaneous" and info.sub ~= parts[1] then table.insert(parts, info.sub) end
  local st = S.parseTooltip(tip).stats
  for _, k in ipairs({ "Strength", "Agility", "Stamina", "Intellect", "Spirit" }) do if st[k] then table.insert(parts, "+" .. st[k] .. " " .. OG_L(k)) end end
  o.line = table.concat(parts, " · ")
  for l in string.gfind(tip, "[^\n]+") do if string.find(l, "^Equip:") then o.equip = l; break end end
  if x then
    -- tag
    local top = sl.items[1]
    if top and (top.ownedId or top.id) == id then o.tag, o.tagKind = "BIS", "bis"
    elseif x.owned then o.tag, o.tagKind = whereWord(x.owned) end
    -- gain over what you wear in that slot (rings and trinkets: the weaker one)
    local worn = wornIn(R, sl.slot)
    if worn and (worn.ownedId or worn.id) ~= id then o.gain = r2(x.value - worn.value); o.vs = OG_L("vs %s", worn.name)
    elseif worn then o.gain = nil; o.vs = nil
    else o.gain = r2(x.value) end
    -- rank among your own items of that slot
    local rank = 1
    for _, y in ipairs(sl.items) do if y ~= x and y.owned and y.value and y.value > x.value then rank = rank + 1 end end
    o.rank = "#" .. rank; o.rankL = OG_L("of your " .. (PLURAL[sl.slot] or "items"))
    -- a better one already in your bank
    if o.tag ~= "BIS" then
      local best
      for _, y in ipairs(sl.items) do
        if y ~= x and y.owned and not has(y.owned, "equipped") and has(y.owned, "bank") and y.value and y.value > x.value and (not best or y.value > best.value) then best = y end
      end
      if best then o.verdict = OG_L("Better in bank: %s (%s)", best.name, M.Gain(r2(best.value - (worn and worn.value or 0)), 2)) end
    end
    o.ench = enchLine(X, groups, sl.slot, x.owned and has(x.owned, "equipped"))
  else
    -- not for this spec: shown all the same; Other specs says who it's for
    o.gain, o.vs, o.rank, o.rankL = nil, nil, "—", ""
    -- 6.1 (addendum 7 §2): the game hasn't shown this item yet: no score, and the card says so
    if tip == "" then o.tag, o.tagKind = OG_L("Not scanned yet"), "muted" end
  end
  -- the other specs of the class
  local better, notFor = {}, {}
  for _, sp in ipairs(M.SPECS) do
    local m = sp[2]
    if m ~= X.mode and D.sheet[m] then
      S.step()
      local Y = S.memo(false, S.newCtx, m, D, X.CHAR, X.TAL)   -- 6.1.8 (A)
      local R2 = S.memo(false, S.compute, Y)
      local sl2, x2 = findIn(R2, id)
      if not x2 or not x2.value or x2.value <= 0 then table.insert(notFor, SHORT[m])
      else
        local w2 = wornIn(R2, sl2.slot)
        if w2 and w2.value > x2.value and (w2.ownedId or w2.id) ~= id then table.insert(better, OG_L("%s: %s is better", OG_L(SHORT[m]), w2.name))
        else table.insert(better, OG_L("%s: %s is better", OG_L(SHORT[m]), x2.name)) end
      end
    end
  end
  if table.getn(better) > 0 then o.other = table.concat(better, " · ")
  elseif table.getn(notFor) > 0 then local nf = {}; for i, v in ipairs(notFor) do nf[i] = OG_L(v) end; o.other = OG_L("%s: not for them", table.concat(nf, ", ")) end
  return o
end

-- ---------- everything for one spec ----------
-- c = the saved character, D = U.Data(). Returns the model the tab draws.
-- 6.1.3: a spec without weights (spec O-2): its whole list in the site's order, unranked; what you own is left out
local LISTWORD = { Rings = "Ring", Trinkets = "Trinket", ["2H Weapon"] = "Weapon (two-hand)", ["1H Weapon"] = "Weapon" }
local function fullList(X, R)
  local own = {}
  for _, sl in ipairs(R) do for _, x in ipairs(sl.items) do if x.owned then own[x.ownedId or x.id] = true end end end
  local rows = {}
  for _, sl in ipairs(S.prepSheet(X)) do
    S.step()
    for _, x in ipairs(sl.items) do
      if x.id and not own[x.id] and (x.cat == nil or X.SRC[x.cat]) then
        local src, place, how = nil, nil, nil
        if U.SourceOf then src, place, how = U.SourceOf(x.id) end
        table.insert(rows, { s = sl.slot, item = x, eff = nil, slot = LISTWORD[sl.slot] or sl.slot, src = src, source = place, srcHow = how, cat = x.cat })
      end
    end
  end
  return rows
end

-- 6.1.8 (freeze fix A): every step goes through S.memo, so the Gear tab can run the build again each frame and get the
-- same objects back (see S.memo in UI_Score.lua); the heavy pieces inside (one slot, one optimizer pass) are counted.
function M.Build(mode, c, D)
  local memo = S.memo
  local CHAR = memo(false, M.Char, c)
  -- the talent hit and the Druid tree split are read from Druid talents; other classes: their own hit talents (G26)
  local TAL = memo(false, function()
    if D.cls then
      local sr = U.SpecRec and U.SpecRec(D.key)
      return { [mode] = { hit = S.ClassTalHit(c, D.cls, sr and sr.name, CHAR and CHAR.items) } }
    end
    return S.TalentsFrom(c)
  end)
  local X = memo(false, S.newCtx, mode, D, CHAR, TAL)
  local R = memo(false, S.compute, X)
  S.step()
  if D.noW then
    local m = { mode = mode, X = X, noW = true, swaps = {}, ench = { line1 = "", rows = {} } }
    m.ups = memo(false, fullList, X, R)
    m.loot = memo(false, M.Loot, X, R, {}, {}, c, D)
    m.bag = M.Bag(X)
    m.unscanned = X.unscannedN or 0
    return m
  end
  local P = memo(false, S.buildPools, X, R)
  local cur = memo(false, S.currentPlan, X, P)
  -- 6.1.5 (O23, O25): weapon skill for the other classes' melee and ranged specs (race, talents, items, sets)
  if D.cls then memo(false, function() X.WSK = S.WeaponSkillCtx(X, c, D.cls); S.WeaponRows(X, P, cur) end) end
  local groups = memo(false, S.Enchants, X)
  local own = memo(false, S.optimiseBest, X, P, cur, true)
  local all = memo(false, S.optimiseBest, X, P, cur, false)
  local m = { mode = mode, X = X, P = P, cur = cur, own = own, all = all }
  m.curScore, m.ownScore, m.allScore = S.trueScore(X, cur), S.trueScore(X, own), S.trueScore(X, all)
  m.swaps = memo(false, M.Swaps, X, cur, own)
  m.hit = memo(false, M.HitNote, X, cur, own)
  m.ups = memo(false, M.Upgrades, X, P, cur, all, sheetIndex(D, mode))
  m.ench = memo(false, M.Enchants, X, groups)
  m.loot = memo(false, M.Loot, X, R, cur, groups, c, D)
  m.bag = M.Bag(X)
  m.pct = (m.allScore and m.allScore > 0) and math.floor(m.curScore / m.allScore * 100 + 0.5) or nil
  -- 6.1: list items the game hasn't shown yet (no score, not in any plan)
  m.unscanned = X.unscannedN or 0
  return m
end

-- ---------- loot: remember what you loot (newest first, 20 kept) ----------
local LOOTMAX = 20
local lf = CreateFrame("Frame")
lf:RegisterEvent("CHAT_MSG_LOOT")
lf:SetScript("OnEvent", function()
  local msg = arg1
  if not msg or not string.find(msg, "^You receive loot:") then return end
  local _, _, id = string.find(msg, "item:(%d+)")
  if not id then return end
  local _, _, q, _, _, _, _, loc = GetItemInfo(tonumber(id))
  if not loc or loc == "" then return end
  -- 15 Dec (task 2): grey and white gear isn't kept, so it can't push your real loot out of the 20
  if q and q < 2 then return end
  local c = U.Char(); if not c then return end
  c.loot = c.loot or {}
  table.insert(c.loot, 1, { id = tonumber(id), t = time(), z = GetRealZoneText and GetRealZoneText() or "" })
  while table.getn(c.loot) > LOOTMAX do table.remove(c.loot) end
  if U.GearChanged then U.GearChanged() end
end)
