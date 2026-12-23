-- OctoGear 6.0: the site's set score and optimizer, ported line by line from index.html (live version in SiteData.lua).
-- Chain (hand-over §7): compute (item lists with what you own) -> buildPools -> currentPlan -> score -> trueScore,
-- plus optimise / optimiseMK / optimiseBest for "best with my items" and "best possible". No new formula.
-- Guide weights only (no fun builds), sources = the site's default open content, PvP rank 12, no sets left out.
-- JS details kept on purpose: stable sorts, insertion-ordered maps, Math.round, first-wins on ties.
-- Heavy: the optimizer runs only out of combat (the Gear tab calls it; see UI_Gear.lua).
-- 6.1 (addendum 7): the site data has no item facts. Each list row gets its name and stats from the game (the item scan,
-- the game's cache, or the tooltip of your own copy); a row the game hasn't shown yet is "Not scanned yet": it is left out
-- of every score, plan and Swap now (X.unscanned lists them). The guide's own values (Feral, Bear) and the weights stay.

local U = OG_UI
local S = {}
U.Score = S

-- ---------- small JS helpers ----------
local function r2(v) return math.floor(v * 100 + 0.5) / 100 end            -- Math.round(v*100)/100
local function r1(v) return math.floor(v * 10 + 0.5) / 10 end
local function trim(s) return (string.gsub(s, "^%s*(.-)%s*$", "%1")) end
local function copy(t) local o = {}; for k, v in pairs(t) do o[k] = v end; return o end
local function getn(t) return table.getn(t) end
-- pause point: the Gear tab sets S.onStep to spread the optimizer over several frames (nil = run straight through)
local function step() local f = S.onStep; if f then f() end end
S.step = step
-- 6.1.8 (freeze fix A): the Gear tab builds in small pieces on every client, with no coroutine. Each frame the build
-- runs again from the top; every piece that already ran this build returns its saved result at once (same objects,
-- same order), and only a few new heavy pieces run per frame. When the frame's share is used up the build stops
-- with S.YIELD and goes on next frame. Outside a build (S.sess nil) everything runs straight through as before.
-- Rule: a heavy piece never holds another heavy piece, and code that keeps its own cache (so it would skip pieces
-- when run again) is wrapped in a piece of its own.
S.YIELD = {}
-- 6.1.8 (FIX FIRST 5): the pause never goes through the global `error`. pfUI and ShaguError replace it with their own
-- (pfUI's runs string.find on the message and broke on S.YIELD, so the Gear build died on Geo's client). The pause is
-- a plain Lua fault the game raises itself, marked on the build (s.yielded) so the runner knows it was a pause.
local function pause(s)
  s.yielded = true
  local stop = nil
  return stop.pause   -- raises "attempt to index a nil value" without calling error()
end
S.pause = pause
function S.memo(heavy, fn, a, b, c, d, e, f)
  local s = S.sess
  if not s then return fn(a, b, c, d, e, f) end
  local i = s.n + 1; s.n = i
  local m = s.m[i]
  -- a saved piece: skip the pieces it ran inside, so the count lines up with the first run
  if m then s.n = m.e; return m[1], m[2] end
  if heavy then
    if s.left <= 0 then return pause(s) end
    s.left = s.left - 1
  end
  local r1, r2 = fn(a, b, c, d, e, f)
  s.m[i] = { r1, r2, e = s.n }
  s.k = (s.k or 0) + 1
  return r1, r2
end
local memo = S.memo
-- stable sort (Array.prototype.sort is stable; table.sort is not)
local function ssort(t, less)
  local n = getn(t)
  local idx = {}
  for i = 1, n do idx[i] = { t[i], i } end
  table.sort(idx, function(a, b)
    if less(a[1], b[1]) then return true end
    if less(b[1], a[1]) then return false end
    return a[2] < b[2]
  end)
  for i = 1, n do t[i] = idx[i][1] end
  return t
end
S.ssort = ssort
local function filter(t, f) local o = {}; for _, x in ipairs(t) do if f(x) then table.insert(o, x) end end; return o end
local function find(t, f) for _, x in ipairs(t) do if f(x) then return x end end end
local function some(t, f) for _, x in ipairs(t) do if f(x) then return true end end; return false end
local function slice(t, n) local o = {}; for i = 1, math.min(n, getn(t)) do o[i] = t[i] end; return o end
local function concat(a, b) local o = {}; for _, x in ipairs(a) do table.insert(o, x) end; for _, x in ipairs(b) do table.insert(o, x) end; return o end
-- characters as JS counts them (UTF-16 units; the tooltips here are in the BMP, so one per UTF-8 character)
local function jslen(s) local n = 0; for i = 1, string.len(s) do local b = string.byte(s, i); if b < 128 or b >= 192 then n = n + 1 end end; return n end
local function lines(s) local o = {}; local i = 1
  while true do local j = string.find(s, "\n", i, true); if not j then table.insert(o, string.sub(s, i)); break end
    table.insert(o, string.sub(s, i, j - 1)); i = j + 1 end
  return o end

-- ---------- names ----------
-- GearEngine.norm
function S.norm(s)
  s = string.lower(tostring(s or ""))
  s = string.gsub(s, "\226\128\153", "'")
  s = string.gsub(s, "%*.*$", "")
  s = string.gsub(s, "'s([^%w_])", "%1"); s = string.gsub(s, "'s$", "")
  s = string.gsub(s, "%(.-%)", "")
  s = string.gsub(s, "[^a-z0-9]", "")
  return s
end
-- the page's NRM
function S.NRM(s)
  s = string.lower(tostring(s or ""))
  s = string.gsub(s, "\226\128\153", "'")
  s = string.gsub(s, "%*.*$", "")
  s = string.gsub(s, "[^a-z0-9]", "")
  return s
end
local norm, NRM = S.norm, S.NRM

-- ---------- tooltips ----------
local ORDER = { Strength = 0, Agility = 1, Stamina = 2, Intellect = 3, Spirit = 4 }
local NOENCH = { "Soulbound", "Unique", "Binds ", "Classes", "Races", "Requires", "Durability", "Speed", "Two-Hand", "One-Hand", "Main Hand",
  "Off Hand", "Held In", "Head", "Neck", "Shoulder", "Back", "Chest", "Wrist", "Hands", "Waist", "Legs", "Feet", "Finger", "Trinket", "Relic",
  "Shirt", "Tabard", "<", '"' }
local function startsAny(s, list) for _, p in ipairs(list) do if string.sub(s, 1, string.len(p)) == p then return true end end; return false end

-- GearEngine.parseTooltip: { stats = {...}, ench = { lines } }
function S.parseTooltip(tt)
  local s, ench, seen, last, afterRes, inSet = {}, {}, {}, -1, false, false
  local function add(k, v) s[k] = (s[k] or 0) + v end
  local L = lines(tt or "")
  for i, raw in ipairs(L) do
    local idx = i - 1
    local line = trim(raw)
    local done = false
    if inSet or line == "" or string.find(line, "Set:", 1, true) then done = true end
    local _, a, b
    if not done and idx > 0 and string.find(line, "%(%d+/%d+%)$") then inSet = true; done = true end
    if not done and string.find(line, "^%(%d+%)") then done = true end
    if not done then _, _, a = string.find(line, "^(%d+) Armor$"); if a then add("Armor", tonumber(a)); done = true end end
    -- 6.1.9: weapon damage per second, kept as "DPS"; S.dpsKey scores it by the slot (WDPS, OHDPS or RDPS)
    if not done then
      _, _, a = string.find(line, "^%((%d+[%.,]?%d*) damage per second%)$")
      if not a then _, _, a = string.find(line, "^%((%d+[%.,]?%d*) dégâts par seconde%)$") end
      if a then add("DPS", tonumber((string.gsub(a, ",", "."))) or 0); done = true end
    end
    if not done then
      _, _, a, b = string.find(line, "^%+(%d+) (%a+)$")
      if a and ORDER[b] then
        local o = ORDER[b]
        if seen[b] or o < last or afterRes then table.insert(ench, line) else seen[b] = 1; last = o; add(b, tonumber(a)) end
        done = true
      end
    end
    if not done then
      _, _, a = string.find(line, "^%+%d+ (%a+) Resistance$")
      if a == "Fire" or a == "Nature" or a == "Frost" or a == "Shadow" or a == "Arcane" then afterRes = true; done = true end
    end
    if not done then
      _, _, a = string.find(line, "^Equip: %+(%d+) Attack Power%.")
      if not a then _, _, a = string.find(line, "^Equip: %+(%d+) Attack Power in Cat") end
      if a then add("AP", tonumber(a)); done = true end
    end
    -- 6.1.8 (O36): the All classes site reads ranged attack power
    if not done then
      _, _, a = string.find(line, "^Equip: %+(%d+) [Rr]anged Attack Power%.")
      if a then add("RAP", tonumber(a)); done = true end
    end
    if not done then _, _, a = string.find(line, "chance to hit with spells by (%d+)%%"); if a then add("SpellHit", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "critical strike with spells by (%d+)%%"); if a then add("SpellCrit", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "damage and healing done by magical spells and effects by up to (%d+)"); if a then add("SpellPower", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "^Equip: Increases healing done by spells and effects by up to (%d+)"); if a then add("Healing", tonumber(a)); done = true end end
    if not done then _, _, a, b = string.find(line, "Increases your spell damage by up to (%d+) and your healing by up to (%d+)"); if a then add("SpellDmg", tonumber(a)); add("Healing", tonumber(b)); done = true end end
    if not done then _, _, a = string.find(line, "^Equip: Increases damage done by magical spells and effects by up to (%d+)"); if a then add("SpellDmg", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "^Equip: Allows (%d+)%% of your Mana regeneration to continue while casting"); if a then add("CastRegen", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "damage done by Nature spells and effects by up to (%d+)"); if a then add("Nature", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "damage done by Arcane spells and effects by up to (%d+)"); if a then add("Arcane", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "^Equip: Restores (%d+) mana per 5 sec"); if a then add("MP5", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "magical resistances of your spell targets by (%d+)"); if a then add("SpellPen", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "chance to hit by (%d+)%%"); if a and not string.find(line, "spell", 1, true) then add("Hit", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "critical strike by (%d+)%%"); if a and not string.find(line, "spell", 1, true) then add("Crit", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "attack and casting speed by (%d+)%%"); if a then add("Haste", tonumber(a)); done = true end end
    if not done then _, _, a = string.find(line, "Increased Defense %+(%d+)"); if a then add("Defense", tonumber(a)); done = true end end
    -- 6.1.5 (O25): weapon skill on items and set bonuses, kept as "WS:<skill line>" (no weight of its own; S.score and
    -- the weapon rows use it, see "weapon skill" below)
    if not done then
      _, _, a, b = string.find(line, "Increased ([%a%- ]-) %+(%d+)")
      if a and S.WSLINE then local k = S.WSLINE[string.lower(a)]; if k then add("WS:" .. k, tonumber(b)); done = true end end
    end
    if not done then _, _, a = string.find(line, "dodge an attack by (%d+)%%"); if a then add("Dodge", tonumber(a)); done = true end end
    if not done and (string.find(line, "^%a[%a ]* %+%d+%%?$") or string.find(line, "^%+%d+%% [%a ]+$")) then table.insert(ench, line); done = true end
    if not done and idx > 0 and not string.find(line, "[:()]") and not startsAny(line, NOENCH) and not string.find(line, "^%d") and not string.find(line, "^%+%d")
      and string.find(line, "^[A-Z]") and jslen(line) < 40 then table.insert(ench, line) end
  end
  return { stats = s, ench = ench }
end
local parseTooltip = S.parseTooltip

-- GearEngine.enchStats
-- 6.1.8 (O34): the enchant lines the old rules don't read ("Ranged Attack Power +24/Stamina +10/Hit +1%",
-- "+30 Attack Power"): each "/" part is "Name +N" or "+N Name", names as the site's enchant rows use them
local ENAME = { strength = "Strength", agility = "Agility", stamina = "Stamina", intellect = "Intellect", spirit = "Spirit",
  ["attack power"] = "AP", ["ranged attack power"] = "RAP", hit = "Hit", ["spell hit"] = "SpellHit",
  ["healing and spell damage"] = "SpellPower", ["healing spells"] = "Healing", healing = "Healing", defense = "Defense",
  ["mana regen"] = "MP5", dodge = "Dodge", ["block value"] = "BlockValue", armor = "Armor", haste = "Haste", ["attack speed"] = "Haste",
  ["fire spell damage"] = "Fire", ["frost spell damage"] = "Frost", ["arcane spell damage"] = "Arcane", ["nature spell damage"] = "Nature",
  ["shadow spell damage"] = "Shadow", ["critical strike"] = "Crit", crit = "Crit", ["spell critical strike"] = "SpellCrit" }
local function enchParts(l, add)
  for part in string.gfind(l, "[^/]+") do
    part = trim(part)
    local _, _, n, b = string.find(part, "^(.-) %+(%d+)%%?$")
    if not n then _, _, b, n = string.find(part, "^%+(%d+)%%? (.-)$") end
    local k = n and ENAME[string.lower(n)]
    if k then add(k, tonumber(b)) end
  end
end
function S.enchStats(ls)
  local s = {}
  local function add(k, v) s[k] = (s[k] or 0) + v end
  for _, l in ipairs(ls or {}) do
    local _, a, b
    if string.find(l, "/", 1, true) or string.find(l, "^%+%d+ [%a ]*Attack Power$") then enchParts(l, add) else
    _, _, a = string.find(l, "^All Stats %+(%d+)$")
    if a then add("Strength", tonumber(a)); add("Agility", tonumber(a)); add("Stamina", tonumber(a))
    else
      _, _, a, b = string.find(l, "^(%a+) %+(%d+)$")
      if a and (a == "Strength" or a == "Agility" or a == "Stamina") then add(a, tonumber(b))
      else
        _, _, b, a = string.find(l, "^%+(%d+) (%a+)$")
        if a and (a == "Strength" or a == "Agility" or a == "Stamina") then add(a, tonumber(b))
        else
          _, _, a = string.find(l, "^%+(%d+)%% Haste$")
          if not a then _, _, a = string.find(l, "^Attack Speed %+(%d+)%%$") end
          if not a then _, _, a = string.find(l, "^Haste %+(%d+)%%$") end
          if a then add("Haste", tonumber(a))
          else
            _, _, a = string.find(l, "^Attack Power %+(%d+)$"); if a then add("AP", tonumber(a))
            else _, _, a = string.find(l, "^Armor %+(%d+)$"); if a then add("Armor", tonumber(a)) end end
          end
        end
      end
    end
    end
  end
  return s
end
local enchStats = S.enchStats

-- 6.1.8 (O34): the enchant line = the first line of the worn tooltip the plain item doesn't have (not durability,
-- soulbound, a maker's line, set lines or a stone or oil with its time left). nil when none is found.
function S.EnchDiff(worn, plain)
  if not worn or not plain then return nil end
  local have = {}
  for l in string.gfind(plain, "[^\n]+") do have[trim(l)] = true end
  for l in string.gfind(worn, "[^\n]+") do
    local t = trim(l)
    if t ~= "" and not have[t] and not string.find(t, "^Durability") and not string.find(t, "^Soulbound") and not string.find(t, "^<")
      and not string.find(t, "^Cooldown") and not string.find(t, "%(%d+/%d+%)") and not string.find(t, "Set:", 1, true)
      and not string.find(t, "%(%d+ [mshd][a-z]*%)$") and not string.find(l, "^%s") then
      return t
    end
  end
end
OG_EnchDiff = S.EnchDiff
-- the enchant lines of a worn item: the saved enchant line when there is one, else the tooltip guess
local function itemEnch(it, pt) if it.enLines then return it.enLines end; return (pt or parseTooltip(it.tooltip or "")).ench end
S.itemEnch = itemEnch

-- ---------- slots ----------
local EQLOC = { INVTYPE_HEAD = "Head", INVTYPE_NECK = "Neck", INVTYPE_SHOULDER = "Shoulders", INVTYPE_CLOAK = "Cloak", INVTYPE_CHEST = "Chest",
  INVTYPE_ROBE = "Chest", INVTYPE_WRIST = "Wrists", INVTYPE_HAND = "Gloves", INVTYPE_WAIST = "Waist", INVTYPE_LEGS = "Legs", INVTYPE_FEET = "Boots",
  INVTYPE_FINGER = "Rings", INVTYPE_TRINKET = "Trinkets", INVTYPE_2HWEAPON = "2H Weapon", INVTYPE_WEAPON = "1H Weapon",
  INVTYPE_WEAPONMAINHAND = "1H Weapon", INVTYPE_HOLDABLE = "Off-hand", INVTYPE_RELIC = "Idol",
  -- 6.1.8 (O36): bows, guns, crossbows, thrown and wands, as the site's EQLOC (Druid lists have no Ranged slot)
  INVTYPE_RANGED = "Ranged", INVTYPE_RANGEDRIGHT = "Ranged", INVTYPE_THROWN = "Ranged" }
local TTWORDS = { { "Head", "Head" }, { "Neck", "Neck" }, { "Shoulder", "Shoulders" }, { "Back", "Cloak" }, { "Chest", "Chest" }, { "Wrist", "Wrists" },
  { "Hands", "Gloves" }, { "Waist", "Waist" }, { "Legs", "Legs" }, { "Feet", "Boots" }, { "Finger", "Rings" }, { "Trinket", "Trinkets" },
  { "Two-Hand", "2H Weapon" }, { "One-Hand", "1H Weapon" }, { "Main Hand", "1H Weapon" }, { "Held In Off-hand", "Off-hand" }, { "Relic", "Idol" },
  { "Ranged", "Ranged" }, { "Thrown", "Ranged" } }
local SLOTKEY = { HeadSlot = "Head", NeckSlot = "Neck", ShoulderSlot = "Shoulders", BackSlot = "Cloak", ChestSlot = "Chest", WristSlot = "Wrists",
  HandsSlot = "Gloves", WaistSlot = "Waist", LegsSlot = "Legs", FeetSlot = "Boots", Finger0Slot = "Rings", Finger1Slot = "Rings",
  Trinket0Slot = "Trinkets", Trinket1Slot = "Trinkets", SecondaryHandSlot = "Off-hand", RangedSlot = "Idol" }
local SKMAP = { Finger0Slot = "Ring1", Finger1Slot = "Ring2", Trinket0Slot = "Trinket1", Trinket1Slot = "Trinket2", MainHandSlot = "Weapon", SecondaryHandSlot = "Off-hand" }
local ENCHGROUP = { HeadSlot = "Head", NeckSlot = "Neck/Ring", Finger0Slot = "Neck/Ring", Finger1Slot = "Neck/Ring", ShoulderSlot = "Shoulders",
  BackSlot = "Cloak", ChestSlot = "Chest", WristSlot = "Wrists", HandsSlot = "Gloves", WaistSlot = "Waist", LegsSlot = "Legs", FeetSlot = "Boots" }
local BADSUB = { ["Fishing Pole"] = 1, Miscellaneous = 1, ["One-Handed Axes"] = 1, ["Two-Handed Axes"] = 1, ["One-Handed Swords"] = 1,
  ["Two-Handed Swords"] = 1, Mail = 1, Plate = 1, Shields = 1, Bows = 1, Guns = 1, Crossbows = 1, Wands = 1, Thrown = 1, Librams = 1, Totems = 1 }
local BS = { "Head", "Neck", "Shoulders", "Cloak", "Chest", "Wrists", "Gloves", "Waist", "Legs", "Boots", "Ring1", "Ring2", "Trinket1", "Trinket2", "Weapon", "Off-hand" }
local BSSET = {}; for _, s in ipairs(BS) do BSSET[s] = true end
S.BS = BS
-- 6.1.8 (O36): a class whose site lists have a Ranged slot (Hunter, Warrior, Rogue, Mage, Priest, Warlock) gets the worn
-- ranged weapon or wand in that slot and a Ranged row in the Optimizer, as the All classes site (SLOTKEY, SKMAP, BS).
-- Druids, Paladins and Shamans keep 16 slots. Set once per session from UI_Data (the add-on only plays one class).
function S.SetRanged(on)
  if on and not BSSET.Ranged then
    table.insert(BS, "Ranged"); BSSET.Ranged = true
    SLOTKEY.RangedSlot = "Ranged"; SKMAP.RangedSlot = "Ranged"
  end
end

local function ttSlot(tt)
  for _, l in ipairs(lines(tt or "")) do
    for _, w in ipairs(TTWORDS) do
      local n = string.len(w[1])
      if string.sub(l, 1, n) == w[1] then
        local nx = string.sub(l, n + 1, n + 1)
        if nx == "" or not string.find(nx, "[%w_]") then return w[2] end
      end
    end
  end
  return nil
end
function S.itemSlot(it)
  local s = EQLOC[it.equipLoc or ""] or ttSlot(it.tooltip)
  if s == "1H Weapon" and string.find(it.tooltip or "", "Two-Hand", 1, true) then s = "2H Weapon" end
  return s
end
local itemSlot = S.itemSlot
local function has(t, v) for _, x in ipairs(t or {}) do if x == v then return true end end; return false end

-- ---------- the character (the page's opeChar) ----------
-- c = OctoGearDB.chars["Name - Realm"]; info(id) -> equipLoc, subtype (in game GetItemInfo; the site uses its item data)
-- fallbackTip(id) -> tooltip text for items saved without one (in game the add-on's own item scan)
local INVORDER = { "HeadSlot", "NeckSlot", "ShoulderSlot", "ShirtSlot", "ChestSlot", "WaistSlot", "LegsSlot", "FeetSlot", "WristSlot", "HandsSlot",
  "Finger0Slot", "Finger1Slot", "Trinket0Slot", "Trinket1Slot", "BackSlot", "MainHandSlot", "SecondaryHandSlot", "RangedSlot", "TabardSlot" }
function S.CharFrom(c, info, fallbackTip)
  local items, order = {}, {}
  local function add(e, where, sk)
    local _, _, id, en = string.find(e.link or "", "item:(%d+):(%d+)")
    if not id then return end
    local _, _, nm = string.find(e.link, "%[(.-)%]")
    local it = items[id]
    if not it then
      local loc, sub = "", ""
      if info then loc, sub = info(id); loc = loc or ""; sub = sub or "" end
      it = { id = id, name = nm or "", tooltip = "", where = {}, slotKeys = {}, ench = en, equipLoc = loc, subtype = sub }
      items[id] = it; table.insert(order, it)
    end
    if not has(it.where, where) then table.insert(it.where, where) end
    if sk then table.insert(it.slotKeys, sk) end
    local t = e.t or ""
    local nl = string.find(t, "\n", 1, true)
    local tt = nl and string.sub(t, nl + 1) or ""
    if string.len(tt) > string.len(it.tooltip) then it.tooltip = tt end
    -- 6.1.8 (O34): the worn enchant line, from the scan (e.en) or, for older saves, the worn tooltip minus the plain
    -- item's (only without a random suffix, whose stat lines the plain item lacks too)
    if where == "equipped" and en ~= "0" and not it.enLines then
      local l = e.en
      if not l and fallbackTip then
        local _, _, sfx = string.find(e.link, "item:%d+:%d+:(%d+)")
        if (sfx or "0") == "0" then l = S.EnchDiff(tt, fallbackTip(id)) end
      end
      if l then it.enLines = { l } end
    end
  end
  local eq = c.equipped or {}
  for _, sk in ipairs(INVORDER) do if eq[sk] then add(eq[sk], "equipped", sk) end end
  for sk, e in pairs(eq) do if not has(INVORDER, sk) then add(e, "equipped", sk) end end
  for _, e in ipairs(c.bags or {}) do add(e, "bags") end
  for _, e in ipairs(c.bank or {}) do add(e, "bank") end
  local out = {}
  for _, it in ipairs(order) do
    if it.name ~= "" then
      if it.tooltip == "" and fallbackTip then it.tooltip = fallbackTip(it.id) or "" end
      if it.enLines then
        -- the enchant line is not one of the item's own stats
        local keep, gone = {}, it.enLines[1]
        for l in string.gfind(it.tooltip, "[^\n]+") do if trim(l) ~= gone then table.insert(keep, l) end end
        it.tooltip = table.concat(keep, "\n")
      end
      table.insert(out, it)
    end
  end
  return { name = c.name, race = c.race or "", faction = c.faction, items = out, skills = c.skills, skillMod = c.skillMod }
end

-- talent hit for the specs of the tree with the most points (the page's importTalents + talHit: Natural Weapons)
function S.TalentsFrom(c)
  local pts, nw = { 0, 0, 0 }, nil
  local any = false
  for _, x in pairs(c.talents or {}) do
    if x and x.rank and x.rank > 0 then
      any = true
      pts[x.tab or 1] = (pts[x.tab or 1] or 0) + x.rank
      if (x.tab == 1 and x.tier == 2 and x.column == 3) or x.name == "Natural Weapons" then nw = math.min(x.rank, 3) end
    end
  end
  if not any then return {} end
  local top = 1; for i = 2, 3 do if pts[i] > pts[top] then top = i end end
  local modes = top == 2 and { "cat", "bear" } or top == 3 and { "resto" } or { "bal" }
  local o = {}
  for _, m in ipairs(modes) do o[m] = { nw = nw or 0 } end
  return o
end

-- 6.1.4 (G26, Geo 5 Dec "Scores too"): talent hit for the other classes, read from the character's talents by name.
-- It lowers the gear hit cap in the score and in the hit note, as the Druid rule does. Ranks and % from the All classes
-- site's talent text (Turtle trees): { talent, % per rank, specs it counts for (nil = every spec) }.
-- Warrior has no talent that adds hit to every attack (Dual Wield Specialization is off-hand only).
-- School-only talents count for the spec that casts that school.
local CLASSHIT = {
  PALADIN = { { "Precision", 1 } },
  HUNTER = { { "Surefooted", 1 } },
  ROGUE = { { "Precision", 1 } },
  SHAMAN = { { "Elemental Devastation", 1 } },
  MAGE = { { "Elemental Precision", 2, { Fire = 1, Frost = 1 } }, { "Arcane Focus", 2, { Arcane = 1 } } },
  PRIEST = { { "Shadow Focus", 2, { Shadow = 1 } } },
  WARLOCK = { { "Suppression", 2, { Affliction = 1 } } },
}
-- the site's H.dwWorn: a one-hand Sword, Axe, Mace, Dagger or Fist Weapon worn in the off-hand (items with where "equipped")
local DWTYPE = { Sword = 1, Axe = 1, Mace = 1, Dagger = 1, ["Fist Weapon"] = 1 }
function S.DWWorn(items)
  for _, it in ipairs(items or {}) do
    if has(it.where, "equipped") and has(it.slotKeys, "SecondaryHandSlot") then
      for _, l in ipairs(lines(it.tooltip or "")) do
        local _, _, sl, ty = string.find(l, "^(%a[%a%- ]-)[ \t]+(%a[%a ]-)[ \t]*$")
        if (sl == "One-Hand" or sl == "Off Hand") and ty and DWTYPE[ty] then return true end
      end
    end
  end
  return false
end
function S.ClassTalHit(c, cls, spec, items)
  local L = CLASSHIT[cls or ""]
  if not L then return 0 end
  local n = 0
  for _, x in pairs(c and c.talents or {}) do
    if type(x) == "table" and x.rank and x.rank > 0 then
      for _, h in ipairs(L) do
        if x.name == h[1] and (not h[3] or h[3][spec or ""]) then n = n + math.min(x.rank, x.max or x.rank) * h[2] end
      end
      -- 6.2.2 (All classes site, Geo 13 Dec): Surefooted's second number, "an additional 1/2/3% while dual wielding", for
      -- melee Survival with a one-hand weapon worn in the off-hand
      if cls == "HUNTER" and x.name == "Surefooted" and spec == "Survival (melee)" and S.DWWorn(items) then
        n = n + math.min(x.rank, x.max or x.rank)
      end
    end
  end
  return n
end

-- ---------- one scoring context per spec ----------
-- ctx = { mode, D (site data), CHAR, TAL (from TalentsFrom), SRC (set of open categories), MAXRANK }
local function newCtx(mode, D, CHAR, TAL)
  local X = { mode = mode, D = D, CHAR = CHAR, TAL = TAL or {}, W = D.W[mode], MAXRANK = D.MAXRANK or 12 }
  X.SRC = {}; for _, c in ipairs(D.OPEN or {}) do X.SRC[c] = true end
  X.PVPHIDE = {}; for _, id in ipairs(D.PVPHIDE or {}) do X.PVPHIDE[id] = true end
  X.HK = ({ cat = "Hit", bear = "Hit", bal = "SpellHit" })[mode]
  -- sets by name and piece (all sets, like the page)
  X.SETBYNAME = {}
  for _, st in ipairs(D.sets) do
    X.SETBYNAME[NRM(st.name)] = st
    for _, p in ipairs(st.pieces) do if not X.SETBYNAME["p:" .. NRM(p)] then X.SETBYNAME["p:" .. NRM(p)] = st end end
  end
  X.CHARSET = {}
  for _, it in ipairs(CHAR.items) do
    for _, l in ipairs(lines(it.tooltip or "")) do
      local _, _, nm = string.find(l, "^(.-) %(%d+/%d+%)$")
      if nm then X.CHARSET[NRM(it.name)] = NRM(nm); break end
    end
  end
  X.equipped = filter(CHAR.items, function(it) return has(it.where, "equipped") end)
  -- 6.1: your own items by id (their saved tooltips are game text too), set pieces by id, rows not scanned yet
  X.CHARBYID = {}; for _, it in ipairs(CHAR.items) do X.CHARBYID[it.id] = it end
  X.SETBYID = {}
  for _, st in ipairs(D.sets) do for _, it in ipairs(st.items) do if it.id and not X.SETBYID[it.id] then X.SETBYID[it.id] = st end end end
  X.unscanned, X.unscannedN = {}, 0
  S.hunterHaste(X)
  return X
end

-- Hunter haste by weapon speed (All classes site hHaste, live since 1796754161-19b3): haste only speeds up Auto Shot,
-- and casts push part of it back, more with a fast weapon. Haste weight x 0.53 at speed 2.6 or less, x 0.60 at 2.9 or
-- more, a straight line between; no ranged weapon known: x 0.60. Rounded to 0.1 like the site. The class lists carry
-- values made with the full weight, so their rows lose (full - new weight) x their haste (prepSheet, S.Enchants).
function S.hunterSpeed(CHAR)
  for _, it in ipairs((CHAR or {}).items or {}) do
    if has(it.where, "equipped") then
      for _, k in ipairs(it.slotKeys or {}) do
        if string.find(k, "Ranged", 1, true) then
          local _, _, sp = string.find(it.tooltip or "", "Speed ([%d%.]+)")
          return sp and tonumber(sp) or nil
        end
      end
    end
  end
  return nil
end
function S.hasteShare(spd)
  if not spd then return 0.60 end
  if spd <= 2.6 then return 0.53 end
  if spd >= 2.9 then return 0.60 end
  return 0.53 + (spd - 2.6) / 0.3 * 0.07
end
function S.hunterHaste(X)
  X.hcut = nil
  if X.D.cls ~= "HUNTER" or X.D.melee or not X.W or not X.W.Haste or X.W.Haste == 0 then return end   -- melee Survival: no bow-speed share
  local f = S.hasteShare(S.hunterSpeed(X.CHAR))
  local W = {}; for k, v in pairs(X.W) do W[k] = v end
  W.Haste = math.floor(X.W.Haste * f * 10 + 0.5) / 10
  X.hcut = X.W.Haste - W.Haste
  X.W = W
end

local function setIdOf(X, name, id)
  if id and X.SETBYID and X.SETBYID[id] then return X.SETBYID[id].id end
  local n = NRM(name)
  local sn = X.CHARSET[n]
  if sn and X.SETBYNAME[sn] then return X.SETBYNAME[sn].id end
  local st = X.SETBYNAME["p:" .. n]
  return st and st.id or nil
end

local function CAP0(X) local h = X.D.hc[X.mode]; return h and h[1] or 0 end
-- 6.1.5 (O23): melee and ranged hosts of the other classes: the hit cap drops 0.2% per weapon skill point above 300
-- (8% at 300, 5% at 315), for the weapon in the plan (no plan: the one you wear). Druids and casters keep the host cap.
local function CAP(X, plan)
  local c = CAP0(X)
  local K = X.WSK
  if not K then return c end
  local sk = S.planSkill(X, plan)
  if not sk then return c end
  return S.capForSkill(c, sk)
end
local function TAL(X)
  local t = X.TAL[X.mode]
  if t and t.hit then return t.hit end
  if t then return ({ [0] = 0, 1, 2, 3 })[t.nw or 0] end
  local h = X.D.hc[X.mode]; return h and h[2] or 0
end
local function gearCap(X, plan) return math.max(0, CAP(X, plan) - TAL(X)) end
local function WH(X) return X.HK and (X.W[X.HK] or 0) or 0 end
local function wkey(X, k) return (X.mode == "bear" and k == "Crit") and "Crit +" or k end
local function bW(X, k) return X.W[wkey(X, k)] or 0 end
-- 6.1.9 (All classes 1539): 1 weapon DPS = 14 attack power. A tooltip's "DPS" counts by the slot it is scored in:
-- main hand and two-hand WDPS, off hand OHDPS, ranged RDPS (the site's rows carry these keys in "full"); no slot, no value
local DPSKEY = { Weapon = "WDPS", ["1H Weapon"] = "WDPS", ["2H Weapon"] = "WDPS", ["Off-hand"] = "OHDPS", Ranged = "RDPS" }
function S.dpsKey(X, k, slot) if k == "DPS" then return DPSKEY[slot or ""] end; return wkey(X, k) end

-- 6.1.8 (O36): the All classes site's H.ws: the worn weapon's skill (ranged for hunters, main hand for the rest; melee and
-- ranged hosts only) and the hit it gives: 0.2% per point above 300, at most 15 points. Skill: the saved rank + bonus when
-- that is 300 or more; else 300 + race (+3) + "Increased <skill> +N" on worn gear.
function S.wornSkill(X)
  if not X.D.cls or not (X.mode == "cat" or X.mode == "bear") then return nil end
  local C = X.CHAR or {}
  local want = (X.D.cls == "HUNTER" and not X.D.melee) and "Ranged" or "MainHand"   -- melee Survival: the main hand
  local w
  for _, it in ipairs(C.items or {}) do
    if has(it.where, "equipped") then
      for _, k in ipairs(it.slotKeys or {}) do if string.find(k, want, 1, true) then w = it end end
    end
    if w then break end
  end
  if not w then return nil end
  local sk = S.weaponLine(w.tooltip)
  if not sk or sk == "Wands" then return nil end
  local skill
  local fs, fm = C.skills, C.skillMod
  local b = type(fs) == "table" and tonumber(fs[sk])
  if b then
    local t = b + (type(fm) == "table" and tonumber(fm[sk]) or 0)
    if t >= 300 then skill = t end
  end
  if not skill then
    local base = string.gsub(sk, "^Two%-Handed ", "")
    skill = 300 + ((((S.RACEWS or {})[C.race or ""] or {})[base]) and 3 or 0)
    for _, it in ipairs(C.items) do
      if has(it.where, "equipped") then
        for l in string.gfind(it.tooltip or "", "[^\n]+") do
          local _, _, two, nm, n = string.find(l, "Increased (Two%-[Hh]anded )(%a[%a ]-) %+(%d+)")
          if not nm then _, _, nm, n = string.find(l, "Increased (%a[%a ]-) %+(%d+)") ; two = nil end
          if nm then
            local full = (two and "Two-Handed " or "") .. string.upper(string.sub(nm, 1, 1)) .. string.sub(nm, 2)
            if string.lower(full) == string.lower(sk) then skill = skill + tonumber(n) end
          end
        end
      end
    end
  end
  local pct = math.floor(math.min(15, math.max(0, skill - 300)) * 0.2 * 10 + 0.5) / 10
  return { skill = skill, sk = sk, pct = pct }
end
local function classMelee(X) return X.D.cls and (X.mode == "cat" or X.mode == "bear") end

-- the page's listHit / hitLeft (only Balance has the list hit cap on; 6.1.8 (O36): class hunters and melee too, as the
-- All classes site, with the worn weapon's skill counted as hit next to talent hit)
local function listHit(X)
  local L = X.D.LHIT[X.mode]
  if not L or not (L.on or classMelee(X)) then return nil end
  local h = X.D.hc[X.mode]
  local cap, tal = h and h[1] or 16, h and h[2] or 3
  local t = X.TAL[X.mode]; if t then tal = t.hit or ({ [0] = 0, 1, 2, 3 })[t.nw or 0] end
  if classMelee(X) then local ws = S.wornSkill(X); tal = math.floor(((tal or 0) + (ws and ws.pct or 0)) * 10 + 0.5) / 10 end
  local by, gear = {}, 0
  for _, it in ipairs(X.equipped) do
    local pt = parseTooltip(it.tooltip or "")
    local hv = pt.stats[L.k] or 0
    gear = gear + hv + (enchStats(itemEnch(it, pt))[L.k] or 0)
    local sl = itemSlot(it) or "undefined"
    by[sl] = by[sl] or {}; table.insert(by[sl], hv)
  end
  return { k = L.k, cap = cap, tal = tal, cur = tal + gear, by = by }
end
local function hitLeft(H, slot)
  if not H then return 1e300 end
  local w = H.by[slot] or {}
  local out = 0
  if getn(w) > 0 then out = w[1]; for _, v in ipairs(w) do if v < out then out = v end end end
  return math.max(0, H.cap - (H.cur - out))
end

-- Mar'kali (the page's markC / markVal)
local function markC(X) local h = X.D.HPSM[X.mode]; return h and (0.1 * h * 0.03 * X.D.APDPS * (X.W.AP or 0)) or 0 end
local function manaFromInt(X, gi) local B = X.D.CSBASE[X.CHAR.race] or X.D.CSBASE.Tauren; return B.mana + 15 * gi end
local function markVal(X, gi) return r1(markC(X) * manaFromInt(X, gi)) end
local function wornInt(X)
  local n = 0
  for _, it in ipairs(X.equipped) do local p = parseTooltip(it.tooltip); n = n + (p.stats.Intellect or 0) + (enchStats(itemEnch(it, p)).Intellect or 0) end
  return n
end

-- 6.1: an item's name, quality and tooltip from the game (nil = not scanned yet)
local function factsOf(X, id)
  local f = U.ItemFacts and U.ItemFacts(id)
  if f then return f.name, f.tt, f.q end
  local o = id and X.CHARBYID and X.CHARBYID[id]
  if o and o.tooltip and o.tooltip ~= "" then return o.name, o.tooltip, nil end
  return nil
end
S.factsOf = factsOf
-- the stats an item always gives: its tooltip without "Use:" and "Chance on hit:" lines (the site's own item stats leave
-- those out; on-use and proc values come from the site's estimates instead)
local function wornStats(tt)
  local keep = {}
  for _, l in ipairs(lines(tt or "")) do
    local s = trim(l)
    if not (string.find(s, "^Use:") or string.find(s, "^Chance on hit:")) then table.insert(keep, l) end
  end
  return parseTooltip(table.concat(keep, "\n")).stats
end
S.wornStats = wornStats
-- a site row with the game's name and stats (rows with a name already are 6.0 data and stay as they are)
local function hydrate(X, x)
  if x.name then return x end
  local nm, tt, q = factsOf(X, x.id)
  if not nm then
    if x.id and not X.unscanned[x.id] then X.unscanned[x.id] = true; X.unscannedN = X.unscannedN + 1 end
    return nil
  end
  local y = copy(x)
  y.name, y.q = nm, q
  -- an item the site scores from its tooltip text keeps no stats (as the site does)
  if not x.ttText then y.full = wornStats(tt); y.st = {} end
  return y
end

-- applyFaction + applyWeights (Restoration and Balance values follow your hit and the on-use averages)
local HORDE = { "orc", "undead", "scourge", "tauren", "troll", "goblin" }
local function factionOf(race) race = string.lower(race or ""); if race == "" then return "H" end
  for _, h in ipairs(HORDE) do if string.find(race, h, 1, true) then return "H" end end; return "A" end
local function prepSheet(X)
  local f = factionOf(X.CHAR.race)
  local SH = X.D.sheet[X.mode]
  -- 6.1.8: saved once (it reads every worn tooltip; the build runs this again every frame until the slots are done)
  local H = (X.mode == "resto" or X.mode == "bal") and memo(false, listHit, X) or nil
  local slots = {}
  -- 6.1.8 (A): one piece per slot
  local function one(sl)
    local left = hitLeft(H, sl.slot)
    local function prep(x, recalc)
      local y = copy(x)
      if y.fac then y.status = (y.fac == f) and x.status or (y.fac == "A" and "alliance" or "hordeonly") end
      if recalc then
        local v = 0
        for _, o in ipairs({ y.full, y.est }) do
          if o then for k, q in pairs(o) do if H and k == H.k and o == y.full then q = math.min(q, left) end; v = v + (X.W[k] or 0) * q end end
        end
        -- 6.2.2 (Site, 16 Dec): an Idol keeps the site's estimate (raid logs, "Estimated"); it has no stats to work out
        if sl.slot == "Idol" then y.value = x.value else y.value = r2(v) end
      elseif X.hcut and y.value and y.full and y.full.Haste then
        y.value = r2(y.value - X.hcut * y.full.Haste)   -- hunter haste by weapon speed (S.hunterHaste)
      end
      return y
    end
    local items, removed = {}, {}
    -- 6.1.3: a class spec without weights keeps no values (the site leaves them empty, so nothing is ranked)
    -- Data, 12 Dec: a class spec keeps the site's saved score (weight x the item's stats, "WS:" with WSkill); only the
    -- Druid's own Restoration and Balance lists are worked out again here
    local recalc = (X.mode == "resto" or X.mode == "bal") and not X.D.noW and not X.D.cls
    -- 6.1.3 (spec O-2): on class lists an Alliance-only or Horde-only row shows only to that side
    local function side(x) return not (X.D.cls and x.fac and x.fac ~= f) end
    for _, x in ipairs(sl.items) do if side(x) then local h = hydrate(X, x); if h then table.insert(items, prep(h, recalc)) end end end
    for _, x in ipairs(sl.removed) do if side(x) then local h = hydrate(X, x); if h then table.insert(removed, prep(h, false)) end end end
    return { slot = sl.slot, cap = sl.cap, items = items, removed = removed }
  end
  for _, sl in ipairs(SH.slots) do table.insert(slots, (memo(true, one, sl))) end
  return slots
end

-- ---------- GearEngine.compute (only what the score needs: the item lists with what you own) ----------
S.prepSheet = prepSheet
local function computePre(X)
  local byId, byName = {}, {}
  for _, it in ipairs(X.CHAR.items) do byId[it.id] = it; byName[norm(it.name)] = it end
  local over = nil
  if markC(X) ~= 0 then over = { [X.D.MARKALI] = markVal(X, wornInt(X)) } end
  return { byId = byId, byName = byName, over = over, H = listHit(X) }
end
local function compute(X)
  local mode, W = X.mode, X.W
  -- 6.1.8: the lookups are one saved piece, not made again on every frame of the build
  local pre = memo(false, computePre, X)
  local byId, byName, over, H = pre.byId, pre.byName, pre.over, pre.H
  local wsW = (X.D.cls and X.W and tonumber(X.W.WSkill)) or 0
  local wsT = wsW > 0 and S.wornSkill and (S.wornSkill(X) or {}).sk or nil
  local function findOwned(r) return (r.id and byId[r.id]) or byName[norm(r.name)] or (r.horde and byName[norm(r.horde)]) or nil end
  local okCat = function(x) return x.cat == nil or X.SRC[x.cat] end
  local out = {}
  -- 6.1.8 (A): one piece per slot
  local function one(sl0)
    local slot = sl0.slot
    local items, used = {}, {}
    for i, x0 in ipairs(sl0.items) do
      local x = copy(x0); items[i] = x
      local o = findOwned(x)
      if o then x.owned = copy(o.where); used[o.id] = 1; x.tt = parseTooltip(o.tooltip).stats; x.ownedId = o.id end
    end
    for _, x0 in ipairs(sl0.removed) do
      local o = findOwned(x0)
      if o then local x = copy(x0); x.owned = copy(o.where); used[o.id] = 1; x.status = "lockedowned"; table.insert(items, x) end
    end
    for _, it in ipairs(X.CHAR.items) do
      local skip = used[it.id] or itemSlot(it) ~= slot or (X.PVPHIDE[it.id] and not has(it.where, "equipped"))
        or (not X.D.cls and BADSUB[it.subtype or ""] and not (it.subtype == "Miscellaneous" and (slot == "Neck" or slot == "Rings" or slot == "Trinkets" or slot == "Off-hand")))
      if not skip and not some(items, function(x) return norm(x.name) == norm(it.name) end) then
        local p = parseTooltip(it.tooltip)
        local st = {}
        for k, v in pairs(p.stats) do local kk = S.dpsKey(X, k, slot); if kk and W[kk] ~= nil then st[kk] = v end end
        local val = 0
        local HL = H and { k = H.k, left = hitLeft(H, slot) } or nil
        for k, q in pairs(st) do if HL and k == HL.k then q = math.min(q, HL.left) end; val = val + W[k] * q end
        local est = X.D.EST[it.id] and X.D.EST[it.id][mode]
        if est ~= nil then val = val + est end
        val = r2(val)
        if not (val <= 0 and est == nil and slot ~= "Idol" and not has(it.where, "equipped")) then
          table.insert(items, { name = it.name, id = it.id, st = st, value = (slot ~= "Idol") and val or nil, status = "added",
            full = p.stats, tt = p.stats, ownedId = it.id, cat = nil, owned = copy(it.where), added = true })
        end
      end
    end
    -- 6.1.8 (O36): the list's own rows lose the hit above what this slot can still use (the site's HLs step; every class
    -- spec, since 12 Dec casters too: their rows keep the site's score; the Druid's Balance gets it in prepSheet)
    if H and X.D.cls then
      local left = hitLeft(H, slot)
      for _, x in ipairs(items) do
        if not x.added and x.value then
          local hv = (x.full or {})[H.k] or 0
          if hv > left then x.value = r2(x.value - (W[H.k] or 0) * (hv - left)) end
        end
      end
    end
    -- 6.2.1 (Geo and Data, 12 Dec): a non-weapon item's weapon skill counts in its list number, as on the All classes page:
    -- the worn weapon's type, else the best "WS:" on the item, x WSkill. S.score takes it back out (wsAdd) and counts weapon
    -- skill for the planned weapon as before, so the gear score doesn't change.
    if wsW > 0 and not string.find(slot, "Weapon", 1, true) and slot ~= "Main Hand" then
      for _, x in ipairs(items) do
        if x.value then
          -- 20 Dec (Lead's data check): the site's own item stats first, as the page does (a scanned tooltip only when the
          -- site has none): Flawless Arcanite Rifle's +4 Guns no longer adds 43.2 on a Warrior list (site: 0)
          local st, n = x.full or x.tt or {}, 0
          if wsT then n = st["WS:" .. wsT] or 0
          else for k, q in pairs(st) do if string.sub(k, 1, 3) == "WS:" and q > n then n = q end end end
          if n > 0 then x.wsAdd = r2(wsW * n); x.value = r2(x.value + x.wsAdd) end
        end
      end
    end
    if over then for _, x in ipairs(items) do local v = over[x.ownedId or x.id]; if v then x.value = v end end end
    ssort(items, function(a, b) return (b.value or -1e6) < (a.value or -1e6) end)
    return { slot = slot, cap = sl0.cap, items = filter(items, function(x) return x.owned or okCat(x) end) }
  end
  for _, sl0 in ipairs(prepSheet(X)) do table.insert(out, (memo(true, one, sl0))) end
  return out
end
S.compute = compute

-- ---------- enchants: best on N of 12 slots ----------
function S.Enchants(X)
  local mode, W = X.mode, X.W
  local cur = {}
  for _, it in ipairs(X.equipped) do
    for _, sk in ipairs(it.slotKeys) do
      local g = ENCHGROUP[sk]
      if sk == "MainHandSlot" then g = (itemSlot(it) == "2H Weapon") and "2H Weapon" or "1H Weapon" end
      if sk == "SecondaryHandSlot" then g = "Off-hand" elseif sk == "RangedSlot" then g = "Ranged" end   -- 6.1.8 (O34)
      if g then local e = itemEnch(it); if getn(e) > 0 then cur[g] = cur[g] or {}; table.insert(cur[g], { item = it.name, lines = e }) end end
    end
  end
  local groups = {}
  for _, g0 in ipairs(X.D.ench[mode].groups) do
    local g = { slot = g0.slot, rows = {} }
    for _, r in ipairs(g0.rows) do if r.cat == nil or X.SRC[r.cat] then
      local c = copy(r)
      if X.hcut and c.value and type(c.stats) == "table" and type(c.stats.Haste) == "number" then c.value = r2(c.value - X.hcut * c.stats.Haste) end
      table.insert(g.rows, c)
    end end
    local mine = cur[g.slot] or {}
    g.current = mine
    for _, r in ipairs(g.rows) do
      r.have = some(mine, function(m)
        if some(m.lines, function(l) return NRM(l) == NRM(r.name) end) then return true end   -- 6.1.8 (O34): the game's own words
        if some(m.lines, function(l)
          if string.find(l, "%d") then return false end
          local a = string.gsub(norm(l), "increase$", ""); local b = norm(r.name)
          return string.len(a) > 4 and string.find(b, a, 1, true) ~= nil
        end) then return true end
        local es = enchStats(m.lines)
        local rk = {}; for k, v in pairs(r.stats) do if type(v) == "number" then table.insert(rk, k) end end
        if getn(rk) == 0 then return false end
        for _, k in ipairs(rk) do if es[k] ~= r.stats[k] then return false end end
        for k, v in pairs(es) do if W[k] ~= nil and r.stats[k] ~= v then return false end end
        return true
      end)
    end
    if not some(g.rows, function(r) return r.bis end) then
      local c = filter(g.rows, function(r) return r.value ~= nil and r.status == "ok" end)
      ssort(c, function(a, b) return b.value < a.value end)
      if c[1] then c[1].bis = true end
    end
    g.haveBis = some(g.rows, function(r) return r.have and r.bis end)
    table.insert(groups, g)
  end
  return groups
end

-- ---------- pools and plans ----------
local function statsOf(x)
  if x.tt then return x.tt end
  if x.ttText then return {} end        -- the site keeps that item's tooltip as text here: no stats, no hit
  local o = copy(x.full or {})
  for k, v in pairs(x.st or {}) do o[k] = v end
  return o
end
local function rec(X, x, slotName)
  local st = statsOf(x)
  if x.proc then local k = {}; for _, s in ipairs({ "Hit", "Crit", "SpellHit", "SpellCrit" }) do if st[s] then k[s] = st[s] end end; st = k end
  local id = x.ownedId or x.id
  return { key = (id or "") .. "|" .. x.name, name = x.name, value = r2(x.value or 0), stats = st, hit = X.HK and (st[X.HK] or 0) or 0,
    owned = x.owned, cat = x.cat, id = id, setId = setIdOf(X, x.name, x.id), twoH = slotName == "2H Weapon", proc = x.proc, wsAdd = x.wsAdd }
end
local function tooltipValue(X, st, slot)
  local v = 0
  for k, q in pairs(st) do local kk = S.dpsKey(X, k, slot); if kk then v = v + (X.W[kk] or 0) * q end end
  return r2(v)
end

local function setOpen(X, st) local r = X.D.SETRANK[st.id]; if r then return r[1] <= X.MAXRANK end; return st.open end
local function setsFor(X) return filter(X.D.sets, function(st) return has(st.spec, X.mode) end) end
local function setsOff(X) local o = {}; for _, st in ipairs(setsFor(X)) do if not setOpen(X, st) then o[st.id] = true end end; return o end

function S.buildPools(X, R)
  local by = {}; for _, s in ipairs(R) do by[s.slot] = s.items end
  local myF = X.CHAR.faction == "Alliance" and "A" or "H"
  local twin = {}
  for _, sl in ipairs(R) do for _, x in ipairs(sl.items) do if x.horde and x.pvpRank then twin[NRM(x.horde)] = x.pvpRank end end end
  local function rk(x) return x.pvpRank or twin[NRM(x.name)] or 0 end
  local function use(x)
    return x.status ~= "check" and x.status ~= "alliance" and not (x.fac and x.fac ~= myF) and not (rk(x) > X.MAXRANK)
      and (x.owned or x.cat ~= "other") and not x.onlyAgainst
  end
  local P = {}
  local function list(slot, as) local o = {}; for _, x in ipairs(by[slot] or {}) do if use(x) then table.insert(o, rec(X, x, as or slot)) end end; return o end
  for _, s in ipairs({ "Head", "Neck", "Shoulders", "Cloak", "Chest", "Wrists", "Gloves", "Waist", "Legs", "Boots" }) do P[s] = list(s) end
  P.Ring = list("Rings"); P.Trinket = list("Trinkets")
  P.Weapon = concat(list("2H Weapon"), list("1H Weapon"))
  P["Off-hand"] = list("Off-hand")
  if X.D.ranged then P.Ranged = list("Ranged") end   -- 6.1.8 (O36)
  for _, it in ipairs(X.CHAR.items) do
    local sid = setIdOf(X, it.name, it.id)
    if sid and not (X.PVPHIDE[it.id] and not has(it.where, "equipped")) then
      local sl = itemSlot(it)
      if sl and P[sl] and sl ~= "Off-hand" and not some(P[sl], function(r) return r.id == it.id end) then
        local st = parseTooltip(it.tooltip).stats
        table.insert(P[sl], { key = it.id .. "|" .. it.name, name = it.name, value = tooltipValue(X, st, sl), stats = st,
          hit = X.HK and (st[X.HK] or 0) or 0, owned = it.where, id = it.id, setId = sid, twoH = false })
      end
    end
  end
  local off = setsOff(X)
  for k, a in pairs(P) do
    P[k] = filter(a, function(r) return (r.owned and has(r.owned, "equipped")) or not (r.setId and off[r.setId]) end)
  end
  return P
end

local function poolFor(P, s)
  if string.sub(s, 1, 4) == "Ring" then return P.Ring end
  if string.sub(s, 1, 7) == "Trinket" then return P.Trinket end
  return P[s] or {}
end

function S.currentPlan(X, P)
  local plan = {}
  for _, it in ipairs(X.equipped) do
    for _, sk in ipairs(it.slotKeys) do
      local s = SKMAP[sk] or SLOTKEY[sk]
      if s and BSSET[s] then
        local r = find(poolFor(P, s), function(p) return p.owned and p.id == it.id end)
        if not r then
          local st = parseTooltip(it.tooltip).stats
          r = { key = it.id .. "|" .. it.name, name = it.name, value = tooltipValue(X, st, s), stats = st, hit = X.HK and (st[X.HK] or 0) or 0,
                owned = it.where, id = it.id, setId = setIdOf(X, it.name, it.id), twoH = itemSlot(it) == "2H Weapon" }
        end
        plan[s] = r
      end
    end
  end
  return plan
end

-- ---------- score ----------
local function active(plan, s) return not (s == "Off-hand" and plan.Weapon and plan.Weapon.twoH) end
local function planSets(plan)
  local c, order = {}, {}
  for _, sl in ipairs(BS) do
    local r = plan[sl]
    if r and active(plan, sl) and r.setId then
      if not c[r.setId] then table.insert(order, r.setId) end
      c[r.setId] = (c[r.setId] or 0) + 1
    end
  end
  return c, order
end
local BONCACHE = {}
local function setBonusStats(st, n)
  local key = st.id .. "|" .. n
  if BONCACHE[key] then return BONCACHE[key] end
  local o = {}
  for _, b in ipairs(st.bon) do
    if n >= b[1] then for k, v in pairs(parseTooltip("x\nEquip: " .. b[2]).stats) do o[k] = (o[k] or 0) + v end end
  end
  BONCACHE[key] = o
  return o
end
local function setBonusTotals(X, plan)
  local o = {}
  local c, order = planSets(plan)
  for _, id in ipairs(order) do
    local st = X.D.setById[id]
    if st then for k, v in pairs(setBonusStats(st, c[id])) do o[k] = (o[k] or 0) + v end end
  end
  return o, order
end
local function setFxTotals(X, plan)
  local o = {}
  local fx = X.D.SETFX[X.mode]
  if not fx then return o end
  local c, order = planSets(plan)
  for _, id in ipairs(order) do
    if fx[id] then for n, v in pairs(fx[id]) do if c[id] >= tonumber(n) then for k, q in pairs(v) do o[k] = (o[k] or 0) + q end end end end
  end
  return o
end
local function enchTotals(X)
  if X._ench then return X._ench end
  local o = {}
  for _, it in ipairs(X.equipped) do for k, v in pairs(enchStats(itemEnch(it))) do o[k] = (o[k] or 0) + v end end
  X._ench = o
  return o
end
local function totals(X, plan, ench)
  local o = copy(ench)
  for k, v in pairs(setBonusTotals(X, plan)) do o[k] = (o[k] or 0) + v end
  for _, s in ipairs(BS) do local r = plan[s]; if r and active(plan, s) then for k, v in pairs(r.stats or {}) do o[k] = (o[k] or 0) + v end end end
  return o
end
S.totals = function(X, plan) return totals(X, plan, enchTotals(X)) end

-- 6.2.2 (All classes site 30c7, hitW / dwX): hit above the cap still counts for up to 19% more hit when auto attacks can
-- miss more: Rogues (every spec) at 0.41 x the Hit weight; Warriors other than Protection at 0.34 x when a one-hand
-- weapon is worn in the off-hand. Estimated on the site (9 raid logs). Nil for every other class and spec.
local function dwWorn(X) return S.DWWorn(X.equipped) end
function S.hitX(X)
  if X._hitx ~= nil then return X._hitx or nil end
  local c, r = X.D and X.D.cls, false
  if c == "ROGUE" then r = { f = 0.41, r = 19 }
  elseif c == "WARRIOR" and X.D.specName ~= "Protection" and dwWorn(X) then r = { f = 0.34, r = 19 } end
  X._hitx = r
  return r or nil
end

function S.score(X, plan)
  local wh, hk = WH(X), X.HK
  local v, h = 0, 0
  -- 6.2.2 (main site 1532, 15 Dec): the worn enchants count in the set score, as the page's enchCached(): their stats
  -- by weight, their hit toward the cap. Same for every plan, so the best set doesn't change; the score does.
  for k, q in pairs(enchTotals(X)) do
    local kk = (X.mode == "bear" and k == "Crit") and "Crit +" or k
    if kk == hk or k == hk then h = h + q else v = v + (X.W[kk] or 0) * q end
  end
  for _, s in ipairs(BS) do
    local r = plan[s]
    if r and active(plan, s) then v = v + r.value - (r.wsAdd or 0) - wh * r.hit; h = h + r.hit end
  end
  local sb, order = setBonusTotals(X, plan)
  -- the page adds set bonus stats in the order they were first added (Object.keys order)
  local keys = {}
  for _, id in ipairs(order) do local st = X.D.setById[id]; if st then for k in pairs(setBonusStats(st, (planSets(plan))[id])) do if not has(keys, k) then table.insert(keys, k) end end end end
  for _, k in ipairs(keys) do if k == hk then h = h + sb[k] else v = v + bW(X, k) * sb[k] end end
  for k, q in pairs(setFxTotals(X, plan)) do v = v + bW(X, k) * q end
  -- 6.1.5 (O25): weapon skill from the other items and set bonuses counts when the plan's weapon is of that type (the
  -- weapon's own bonuses are already in its row value, see S.WeaponRows)
  local K = X.WSK
  if K and K.w > 0 then
    local T = S.planType(X, plan)
    if T then
      local n = sb["WS:" .. T] or 0
      for _, sl in ipairs(BS) do local r = plan[sl]; if sl ~= "Weapon" and r and active(plan, sl) and r.stats then n = n + (r.stats["WS:" .. T] or 0) end end
      v = v + K.w * n
    end
  end
  local gc = gearCap(X, plan)
  local hx = S.hitX(X)
  return v + wh * (math.min(h, gc) + (hx and hx.f * math.max(0, math.min(h - gc, hx.r)) or 0))
end
local score = S.score

-- 6.1.4 (G28): the player's hit with a plan = talent hit + the same gear hit the score counts (items and set bonuses)
function S.planHit(X, plan)
  if not X.HK then return nil end
  local h = 0
  for _, s in ipairs(BS) do local r = plan[s]; if r and active(plan, s) then h = h + (r.hit or 0) end end
  h = h + ((setBonusTotals(X, plan))[X.HK] or 0)
  return TAL(X) + h
end

function S.trueScore(X, plan)
  local v = score(X, plan)
  for _, s in ipairs({ "Trinket1", "Trinket2" }) do
    local r = plan[s]
    if r and r.id == X.D.MARKALI then v = v + markVal(X, totals(X, plan, enchTotals(X)).Intellect or 0) - r.value end
  end
  return v
end
local trueScore = S.trueScore

-- ---------- weapon skill (6.1.5, O23 / O25) ----------
-- The skill lines of the game, by the words items use ("Increased Two-handed Swords +2").
S.WSLINE = {}
for _, k in ipairs({ "Swords", "Axes", "Maces", "Daggers", "Fist Weapons", "Polearms", "Staves", "Bows", "Guns", "Crossbows",
  "Thrown", "Wands", "Two-Handed Swords", "Two-Handed Axes", "Two-Handed Maces" }) do S.WSLINE[string.lower(k)] = k end
-- the weapon type on the tooltip's slot line ("Two-Hand   Sword") -> its skill line
local WTYPE = { Sword = "Swords", Axe = "Axes", Mace = "Maces", Dagger = "Daggers", ["Fist Weapon"] = "Fist Weapons", Polearm = "Polearms",
  Staff = "Staves", Bow = "Bows", Gun = "Guns", Crossbow = "Crossbows", Thrown = "Thrown", Wand = "Wands" }
local TWOH = { Swords = "Two-Handed Swords", Axes = "Two-Handed Axes", Maces = "Two-Handed Maces" }
local WSLOT = { ["One-Hand"] = 1, ["Two-Hand"] = 2, ["Main Hand"] = 1, ["Off Hand"] = 1, ["Ranged"] = 1, ["Thrown"] = 1 }
function S.weaponLine(tt)
  for _, l in ipairs(lines(tt or "")) do
    local _, _, sl, ty = string.find(trim(l), "^(%a[%a%- ]-)%s%s+(%a[%a ]-)$")
    if not sl then _, _, sl, ty = string.find(trim(l), "^(%a[%a%- ]-)\t(%a[%a ]-)$") end
    if sl and WSLOT[sl] and WTYPE[ty] then
      local k = WTYPE[ty]
      if WSLOT[sl] == 2 and TWOH[k] then k = TWOH[k] end
      return k
    end
  end
  return nil
end
-- 0.2% per point above 300: 8% at 300, 5% at 315 (never under 5%); below 300 the host cap stays
function S.capForSkill(cap, skill)
  if not skill or skill <= 300 then return cap end
  return math.max(5, cap - 0.2 * (skill - 300))
end
local WORD = { Swords = "Sword", Axes = "Axe", Maces = "Mace", Daggers = "Dagger", ["Fist Weapons"] = "Fist weapon", Polearms = "Polearm",
  Staves = "Staff", Bows = "Bow", Guns = "Gun", Crossbows = "Crossbow", Thrown = "Thrown", Wands = "Wand",
  ["Two-Handed Swords"] = "Two-hand sword", ["Two-Handed Axes"] = "Two-hand axe", ["Two-Handed Maces"] = "Two-hand mace" }
S.WSWORD = WORD
local ALL2H = { "Two-Handed Swords", "Two-Handed Axes", "Two-Handed Maces", "Polearms", "Staves" }
-- talents (Turtle trees, the All classes site's talent text): { name, per-rank values, lines, what }
--   what = "skill" (scored with WSkill and the cap), "crit" (scored with Crit), "dmg" / "proc" (named on the line only)
local WTAL = {
  WARRIOR = {
    { "Two-Handed Weapon Specialization", { 1, 2, 3 }, ALL2H, "skill" },
    { "Two-Handed Weapon Specialization", { 2, 4, 6 }, ALL2H, "dmg" },
    { "One-Handed Weapon Specialization", { 2, 4, 6, 8, 10 }, { "Swords", "Axes", "Maces", "Daggers", "Fist Weapons" }, "dmg" },
    { "Master of Arms", { 1, 2, 3, 4, 5 }, { "Axes", "Two-Handed Axes" }, "crit" },
  },
  PALADIN = {
    { "Two-Handed Weapon Specialization", { 1, 2, 3 }, { "Two-Handed Swords", "Two-Handed Maces", "Two-Handed Axes" }, "skill" },
    { "Two-Handed Weapon Specialization", { 2, 4, 6 }, { "Two-Handed Swords", "Two-Handed Maces", "Two-Handed Axes", "Polearms", "Staves" }, "dmg" },
  },
  ROGUE = {
    { "Weapon Expertise", { 3, 5 }, { "Axes", "Daggers", "Fist Weapons", "Maces", "Swords" }, "skill" },
    { "Close Quarters Combat", { 2, 5 }, { "Maces", "Daggers", "Fist Weapons" }, "crit" },
    { "Hack and Slash", { 2, 5 }, { "Axes", "Swords" }, "proc" },
  },
  HUNTER = {
    { "Ranged Weapon Specialization", { 2, 4, 6, 8, 10 }, { "Bows", "Guns", "Crossbows" }, "dmg" },
  },
}
-- race bonuses, only used when the save has no live skill bonus yet (the game's own number wins, so Turtle and Octo
-- racials count as the game shows them)
-- 6.1.8 (O36): +3 on Octo (the All classes site's Turtle racial sheet), and the site's list
local RACEWS = {
  Human = { Swords = 3, ["Two-Handed Swords"] = 3, Maces = 3, ["Two-Handed Maces"] = 3 },
  Orc = { Axes = 3, ["Two-Handed Axes"] = 3 },
  Dwarf = { Guns = 3 },
  ["High Elf"] = { Bows = 3 },
  Goblin = { Daggers = 3, Maces = 3, ["Two-Handed Maces"] = 3 },
  Troll = { Bows = 3, Thrown = 3 },
}
S.RACEWS = RACEWS
local function has1(t, v) for _, x in ipairs(t) do if x == v then return true end end return false end

-- the context: c = the saved character, cls = class token, equipped = X.equipped. Melee and ranged hosts only.
function S.WeaponSkillCtx(X, c, cls)
  if not c or not cls or cls == "DRUID" then return nil end
  if X.HK ~= "Hit" then return nil end
  local K = { w = X.W.WSkill or 0, crit = X.W.Crit or 0, level = c.level or 60, base = {}, extra = {}, why = {}, critp = {}, named = {} }
  local skills, mods = c.skills or {}, c.skillMod
  -- talents
  local tal = {}
  for _, x in pairs(c.talents or {}) do if type(x) == "table" and x.rank and x.rank > 0 then tal[x.name or ""] = math.min(x.rank, x.max or x.rank) end end
  for _, t in ipairs(WTAL[cls] or {}) do
    local r = tal[t[1]]
    if r and r > 0 then
      local v = t[2][r] or t[2][table.getn(t[2])]
      for _, k in ipairs(t[3]) do
        if t[4] == "skill" then
          K.extra[k] = (K.extra[k] or 0) + v
          K.why[k] = K.why[k] or {}; table.insert(K.why[k], OG_L("+%s %s skill (%s)", v, OG_L(WORD[k]), t[1]))
        elseif t[4] == "crit" then
          K.critp[k] = (K.critp[k] or 0) + v
          K.why[k] = K.why[k] or {}; table.insert(K.why[k], OG_L("+%s%% crit (%s)", v, t[1]))
        else
          K.named[k] = K.named[k] or {}
          table.insert(K.named[k], t[4] == "dmg" and OG_L("+%s%% damage (%s)", v, t[1]) or (t[1] .. " " .. v .. "%"))
        end
      end
    end
  end
  -- race: the game's skill bonus minus talents and what you wear; without a saved bonus, the known racials
  local worn = {}
  for _, it in ipairs(X.equipped or {}) do
    for k, v in pairs(parseTooltip(it.tooltip or "").stats) do
      local _, _, ln = string.find(k, "^WS:(.+)$"); if ln then worn[ln] = (worn[ln] or 0) + v end
    end
  end
  local race = c.race or ""
  for _, k in pairs(S.WSLINE) do
    local r
    local b0 = tonumber(skills[k])
    local fileOK = b0 and b0 > 0 and (b0 + (type(mods) == "table" and tonumber(mods[k]) or 0)) >= 300
    if not fileOK and b0 and b0 > 0 then r = (RACEWS[race] or {})[k] or 0
    elseif type(mods) == "table" then
      r = (mods[k] or 0) - (K.extra[k] or 0) - (worn[k] or 0)
      if r < 0 then r = 0 end
    else r = (RACEWS[race] or {})[k] or 0 end
    if r > 0 then
      K.extra[k] = (K.extra[k] or 0) + r
      K.why[k] = K.why[k] or {}; table.insert(K.why[k], 1, OG_L("+%s %s skill (%s)", r, OG_L(WORD[k]), race ~= "" and race or OG_L("race")))
    end
    local b = tonumber(skills[k])
    if b and b > 0 and not fileOK then b = 300 end
    K.base[k] = (b and b > 0) and b or K.level * 5
  end
  -- hunters: the hit cap follows the ranged weapon you wear
  if cls == "HUNTER" and not (X.D and X.D.melee) then   -- melee Survival: the main hand, like the other melee classes
    for _, it in ipairs(X.equipped or {}) do
      local ln = S.weaponLine(it.tooltip)
      if ln == "Bows" or ln == "Guns" or ln == "Crossbows" then
        K.fixed = (K.base[ln] or 300) + (K.extra[ln] or 0) + (worn[ln] or 0)
      end
    end
  end
  return K
end

-- the weapon type in a plan (from the row's tooltip, kept on the row as wsk)
function S.planType(X, plan)
  local r = plan and plan.Weapon
  return r and r.wsk or nil
end
-- the plan's skill with its weapon: trained skill + race + talents + every item and set bonus for that type
function S.planSkill(X, plan)
  local K = X.WSK
  if not K then return nil end
  if K.fixed then return K.fixed end
  plan = plan or X.curPlan
  local T = S.planType(X, plan)
  if not T then return nil end
  local n = (K.base[T] or 300) + (K.extra[T] or 0)
  for _, sl in ipairs(BS) do local r = plan[sl]; if r and active(plan, sl) and r.stats then n = n + (r.stats["WS:" .. T] or 0) end end
  n = n + ((setBonusTotals(X, plan))["WS:" .. T] or 0)
  return n
end

-- after the pools: every main-hand weapon row gets its type, its own bonuses in its value (race, talents, its own
-- skill line, crit talents) and the reason text for its line ("+5 Axe skill (Orc)")
function S.WeaponRows(X, P, cur)
  local K = X.WSK
  if not K then return end
  local seen = {}
  local function one(r)
    if not r or seen[r] then return end
    seen[r] = true
    local f = r.id and U and U.ItemFacts and U.ItemFacts(r.id)
    local tt = f and f.t
    if not tt then local it = r.id and X.CHARBYID[r.id]; tt = it and it.tooltip end
    local T = S.weaponLine(tt)
    if not T then return end
    r.wsk = T
    local own = (r.stats and r.stats["WS:" .. T]) or 0
    local pts = (K.extra[T] or 0) + own
    local add = K.w * pts + K.crit * (K.critp[T] or 0)
    if add ~= 0 and r.value then r.value = r2(r.value + add) end
    local w = {}
    for _, x in ipairs(K.why[T] or {}) do table.insert(w, x) end
    if own > 0 then table.insert(w, OG_L("+%s %s skill (item)", own, OG_L(WORD[T]))) end
    for _, x in ipairs(K.named[T] or {}) do table.insert(w, x) end
    if table.getn(w) > 0 then r.why = table.concat(w, ", ") end
  end
  for _, r in ipairs(P.Weapon or {}) do one(r) end
  if cur then one(cur.Weapon) end
  X.curPlan = cur
end


-- ---------- optimizer ----------
-- insertion-ordered map (JS Map): set on an existing key keeps its place
local function omap() return { keys = {}, val = {} } end
local function oset(m, k, v) if m.val[k] == nil then table.insert(m.keys, k) end; m.val[k] = v end

local function setPieceRecs(X, st)
  local o = {}
  for _, it in ipairs(st.items) do
    -- 6.1: name and stats from the game; a piece not scanned yet is left out
    local nm, stt = it.name, it.stats and copy(it.stats) or {}
    if not nm then
      local tt
      nm, tt = factsOf(X, it.id)
      if nm then stt = wornStats(tt) end
    end
    if nm and not X.PVPHIDE[it.id] then
      table.insert(o, { key = "set|" .. it.id, name = nm, slot = it.slot, value = tooltipValue(X, stt, it.slot), stats = stt,
        hit = X.HK and (stt[X.HK] or 0) or 0, owned = nil, cat = st.cat, id = it.id, setId = st.id, twoH = false })
    end
  end
  return o
end

function S.optimise(X, P, cur, onlyOwned, locks)
  local WHit = WH(X)
  local function ok(r) return not onlyOwned or r.owned end
  local function net(r) return r.value - WHit * r.hit end
  local function top(arr, n)
    local a = filter(arr, ok)
    local byV = ssort(slice(a, getn(a)), function(x, y) return net(y) < net(x) end)
    byV = slice(byV, n)
    local byH = ssort(filter(a, function(r) return r.hit > 0 end), function(x, y) return y.value < x.value end)
    byH = slice(byH, 4)
    local o, seen = {}, {}
    for _, r in ipairs(concat(byV, byH)) do if not seen[r] then seen[r] = true; table.insert(o, r) end end
    return o
  end
  local groups = {}
  local AS = { "Head", "Neck", "Shoulders", "Cloak", "Chest", "Wrists", "Gloves", "Waist", "Legs", "Boots" }
  local forced = {}
  for _, L in ipairs(locks or {}) do
    local st = X.D.setById[L.id]
    if not st then return nil end
    local extra = {}
    if not (onlyOwned or (st.cat and not X.SRC[st.cat])) then extra = setPieceRecs(X, st) end
    local opts = {}
    for _, s in ipairs(AS) do
      if not forced[s] then
        local mine = filter(P[s], function(r) return r.setId == L.id and ok(r) end)
        local names = {}; for _, r in ipairs(mine) do names[NRM(r.name)] = true end
        local cand = concat(mine, filter(extra, function(r) return r.slot == s and not names[NRM(r.name)] end))
        if getn(cand) > 0 then
          ssort(cand, function(x, y) return net(y) < net(x) end)
          local sp = cand[1]
          local bestO = -1e9
          for _, r in ipairs(P[s]) do if ok(r) then bestO = math.max(bestO, net(r)) end end
          table.insert(opts, { s = s, r = sp, loss = bestO - net(sp) })
        end
      end
    end
    if getn(opts) < L.n then return nil end
    ssort(opts, function(x, y) return x.loss < y.loss end)
    for i = 1, L.n do forced[opts[i].s] = opts[i].r end
  end
  -- 6.1.8 (O36): the Ranged row, one slot like the armor slots
  local AS2 = AS
  if P.Ranged then AS2 = {}; for _, s in ipairs(AS) do table.insert(AS2, s) end; table.insert(AS2, "Ranged") end
  for _, s in ipairs(AS2) do
    local c = top(P[s], 10)
    if forced[s] then c = { forced[s] } end
    if cur[s] and not some(c, function(r) return r.key == cur[s].key end) then table.insert(c, cur[s]) end
    local opts = {}
    if getn(c) > 0 then for _, r in ipairs(c) do table.insert(opts, { r }) end else opts = { { false } } end
    table.insert(groups, { slots = { s }, opts = opts })
  end
  local function pair(arr, a0, b0)
    local a = top(arr, 9)
    for _, x in ipairs({ a0 or false, b0 or false }) do if x and not some(a, function(r) return r.key == x.key end) then table.insert(a, x) end end
    local o = {}
    for i = 1, getn(a) do for j = i + 1, getn(a) do if a[i].name ~= a[j].name then table.insert(o, { a[i], a[j] }) end end end
    if getn(o) == 0 and getn(a) > 0 then table.insert(o, { a[1], false }) end
    if getn(o) == 0 then return { { false, false } } end
    return o
  end
  table.insert(groups, { slots = { "Ring1", "Ring2" }, opts = pair(P.Ring, cur.Ring1, cur.Ring2) })
  table.insert(groups, { slots = { "Trinket1", "Trinket2" }, opts = pair(P.Trinket, cur.Trinket1, cur.Trinket2) })
  local tw = {}
  for _, r in ipairs(top(filter(P.Weapon, function(r) return r.twoH end), 8)) do table.insert(tw, { r, false }) end
  local oh = top(P["Off-hand"], 4)
  for _, m in ipairs(top(filter(P.Weapon, function(r) return not r.twoH end), 5)) do
    if getn(oh) > 0 then for _, o in ipairs(oh) do table.insert(tw, { m, o }) end else table.insert(tw, { m, false }) end
  end
  if cur.Weapon then table.insert(tw, { cur.Weapon, (not cur.Weapon.twoH) and (cur["Off-hand"] or false) or false }) end
  table.insert(groups, { slots = { "Weapon", "Off-hand" }, opts = getn(tw) > 0 and tw or { { false, false } } })
  -- keys of what you wear now, for the 1e-6 "keep it" nudge
  local curKeys = {}; for _, r in pairs(cur) do if r then curKeys[r.key] = true end end
  local MAXH = 30
  -- 6.1.8: each state keeps its pick as a chain (this group's option + the state it came from), not a copy of the
  -- whole list: copying made ~45 MB of garbage per build, and the game's memory clean-up then froze a frame
  local dp = omap(); oset(dp, 0, { v = 0, node = nil })
  for _, g in ipairs(groups) do
    step()
    -- best value, option and previous state per hit total; the new states are made once at the end of the group
    local keys, bv, bo, bf = {}, {}, {}, {}
    for _, h in ipairs(dp.keys) do
      local st = dp.val[h]
      for _, opt in ipairs(g.opts) do
        local dv, dh, keep = 0, 0, 0
        for _, r in ipairs(opt) do if r then dv = dv + r.value - WHit * r.hit; dh = dh + r.hit; if curKeys[r.key] then keep = keep + 1 end end end
        local nh = math.min(MAXH, h + dh)
        local v = st.v + dv + 1e-6 * keep
        local ex = bv[nh]
        if ex == nil then table.insert(keys, nh) end
        if ex == nil or ex < v then bv[nh] = v; bo[nh] = opt; bf[nh] = st.node end
      end
    end
    local nd = omap()
    for _, nh in ipairs(keys) do oset(nd, nh, { v = bv[nh], node = { bo[nh], bf[nh] } }) end
    dp = nd
  end
  local best = nil
  local gc = gearCap(X)
  for _, h in ipairs(dp.keys) do
    local st = dp.val[h]
    local tot = st.v + WHit * math.min(h, gc)
    if not best or tot > best.tot then best = { tot = tot, node = st.node } end
  end
  -- the chain back into the list of picks, first group first
  local pick, n = {}, getn(groups)
  local nd0 = best.node
  for i = n, 1, -1 do pick[i] = nd0[1]; nd0 = nd0[2] end
  best.pick = pick
  local plan = {}
  for i, g in ipairs(groups) do for j, s in ipairs(g.slots) do local r = best.pick[i][j]; if r then plan[s] = r end end end
  if plan.Weapon and plan.Weapon.twoH then plan["Off-hand"] = nil end
  for _, ab in ipairs({ { "Ring1", "Ring2" }, { "Trinket1", "Trinket2" } }) do
    local a, b = ab[1], ab[2]
    local function k(s) return plan[s] and plan[s].key end
    local function c(s) return cur[s] and cur[s].key end
    if (k(a) and k(a) == c(b)) or (k(b) and k(b) == c(a)) then
      if k(a) ~= c(a) or k(b) ~= c(b) then local tmp = plan[a]; plan[a] = plan[b]; plan[b] = tmp end
    end
  end
  return plan
end
local optimise = S.optimise

local function bump(r, k)
  if not r then return r end
  local o = copy(r); o.value = r2(r.value + k * ((type(r.stats) == "table" and r.stats.Intellect) or 0)); return o
end
local MKCACHE = setmetatable({}, { __mode = "k" })   -- pools → their Markali-bumped copy (gone with the pools)
function S.optimiseMK(X, P, cur, onlyOwned, locks)
  local a = memo(true, optimise, X, P, cur, onlyOwned, locks)   -- 6.1.8 (A): one piece
  if not a then return nil end
  local c = markC(X)
  local mk = find(P.Trinket, function(r) return r.id == X.D.MARKALI end)
  if c == 0 or not mk or (onlyOwned and not mk.owned) then return a end
  local k = 15 * c
  -- 6.1.8: the bumped lists don't depend on the locks: made once per build, not again for every pass
  local mkc = MKCACHE[P]
  if not (mkc and mkc.cur == cur and mkc.k == k) then
    local P2 = {}
    for s, arr in pairs(P) do
      P2[s] = {}
      for i, r in ipairs(arr) do
        if r.id == X.D.MARKALI then local o = copy(r); o.value = markVal(X, 0) + 1000; P2[s][i] = o else P2[s][i] = bump(r, k) end
      end
    end
    local cur2 = {}
    for s, r in pairs(cur) do
      if r and r.id == X.D.MARKALI then local o = copy(r); o.value = markVal(X, 0) + 1000; cur2[s] = o else cur2[s] = bump(r, k) end
    end
    mkc = { cur = cur, k = k, P2 = P2, cur2 = cur2 }
    MKCACHE[P] = mkc
  end
  local P2, cur2 = mkc.P2, mkc.cur2
  local b2 = memo(true, optimise, X, P2, cur2, onlyOwned, locks)   -- 6.1.8 (A): one piece
  if not b2 then return a end
  local b = {}
  for s, r in pairs(b2) do
    local pool = P[(s == "Ring1" or s == "Ring2") and "Ring" or (string.sub(s, 1, 7) == "Trinket") and "Trinket" or s] or {}
    local o = find(pool, function(x) return x.key == r.key end)
    if not o then for _, s2 in ipairs(BS) do local x = cur[s2]; if x and x.key == r.key then o = x; break end end end
    b[s] = o or r
  end
  return (trueScore(X, b) > trueScore(X, a)) and b or a
end
local optimiseMK = S.optimiseMK

function S.optimiseBest(X, P, cur, onlyOwned)
  -- 6.1.8 (A): each pass and its score are one saved piece, so running the build again doesn't score them again
  local function mk(locks) local p = optimiseMK(X, P, cur, onlyOwned, locks); return p, p and trueScore(X, p) end
  local best, bs = memo(false, mk, {})
  local AS = { "Head", "Shoulders", "Chest", "Wrists", "Gloves", "Waist", "Legs", "Boots" }
  local off = setsOff(X)
  local function slotsOf(st)
    local n = 0
    for _, s in ipairs(AS) do
      if some(P[s], function(r) return r.setId == st.id and (not onlyOwned or r.owned) end)
        or (not onlyOwned and not (st.cat and not X.SRC[st.cat]) and some(st.items, function(i) return i.slot == s and not X.PVPHIDE[i.id] end)) then n = n + 1 end
    end
    return n
  end
  -- 6.1.8: the set list is one saved piece (run again on every frame of the build otherwise)
  local C = memo(false, function()
    local C = {}
    for _, st in ipairs(setsFor(X)) do
      if not off[st.id] and getn(st.n) > 0 then
        local x = { st = st, max = slotsOf(st) }
        if x.max >= st.n[1] then table.insert(C, x) end
      end
    end
    return C
  end)
  local gain = {}
  for _, x in ipairs(C) do
    for _, n in ipairs(x.st.n) do
      if n <= x.max then
        step()
        local p, sc = memo(false, mk, { { id = x.st.id, n = n } })
        if p then
          gain[x.st.id] = math.max(gain[x.st.id] or -1e9, sc)
          if sc > bs + 0.05 then best = p; bs = sc end
        end
      end
    end
  end
  local top = filter(C, function(x) return gain[x.st.id] ~= nil end)
  ssort(top, function(x, y) return gain[y.st.id] < gain[x.st.id] end)
  top = slice(top, 4)
  for i = 1, getn(top) do for j = i + 1, getn(top) do
    for _, na in ipairs(top[i].st.n) do for _, nb in ipairs(top[j].st.n) do
      if not (na > top[i].max or nb > top[j].max or na + nb > 8) then
        step()
        local p, sc = memo(false, mk, { { id = top[i].st.id, n = na }, { id = top[j].st.id, n = nb } })
        if p then if sc > bs + 0.05 then best = p; bs = sc end end
      end
    end end
  end end
  -- 6.1.8 (A): the last checks are one heavy piece of their own
  return (memo(true, function()
    -- no swap that is worse on its own: keep the current item wherever that scores the same or higher
    local OTHER = { Ring1 = "Ring2", Ring2 = "Ring1", Trinket1 = "Trinket2", Trinket2 = "Trinket1" }
    for _ = 1, 3 do
      local ch = false
      for _, sl in ipairs(BS) do
        local skip = sl == "Off-hand" or not cur[sl] or not best[sl] or best[sl].key == cur[sl].key
        if not skip and sl == "Weapon" and cur.Weapon.twoH ~= best.Weapon.twoH then skip = true end
        if not skip then
          local alt = copy(best); alt[sl] = cur[sl]
          local o = OTHER[sl]
          if not (o and alt[o] and alt[o].key == cur[sl].key) then
            if trueScore(X, alt) >= trueScore(X, best) - 1e-9 then best = alt; ch = true end
          end
        end
      end
      if not ch then break end
    end
    -- never suggest a set that scores below what you wear now
    if trueScore(X, cur) > trueScore(X, best) then best = copy(cur) end
    return best
  end))
end

-- for the Gear tab
S.CAP, S.TAL, S.gearCap = CAP, TAL, gearCap
S.active, S.planSets, S.poolFor, S.newCtx, S.setIdOf, S.ttSlot = active, planSets, poolFor, newCtx, setIdOf, ttSlot
S.ENCHGROUP, S.SKMAP, S.SLOTKEY = ENCHGROUP, SKMAP, SLOTKEY

-- ---------- one call for the window ----------
-- returns { cur, own, all, curScore, ownScore, allScore, ench, P } for a spec, or nil (no data / in combat)
function S.Run(mode, CHAR, TALS, D, opts)
  D = D or (U.Data and U.Data())
  if not D then return nil end
  local X = newCtx(mode, D, CHAR, TALS)
  local R = compute(X)
  local P = S.buildPools(X, R)
  local cur = S.currentPlan(X, P)
  local out = { X = X, P = P, cur = cur, curScore = trueScore(X, cur), ench = S.Enchants(X), cap = CAP(X), tal = TAL(X) }
  if not (opts and opts.noOpt) then
    out.own = S.optimiseBest(X, P, cur, true); out.ownScore = trueScore(X, out.own)
    out.all = S.optimiseBest(X, P, cur, false); out.allScore = trueScore(X, out.all)
  end
  return out
end
