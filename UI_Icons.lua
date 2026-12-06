-- OctoGear 6.1.1 (addendum 8 §1): timeline icons by spell id, and the list of icons OctoGear couldn't show.
-- Order for every timeline icon (casts, procs, buffs):
--   1. the spell id -> SpellInfo(id) (SuperWoW), 3rd value; else the spells the add-on's scan saved by id
--   2. a buff line has no id: the id the same player's cast line gave that name (bid)
--   3. an item use (food, potions, Juju, oils...): GetItemInfo, the items you carry, the scan, the consumables list
--   4. the name lookups OctoGear had before (spellbook, saved spells, the site's icon list, Bleed / Effect)
-- Cached by id and by name; nothing here asks the server. Every call into SuperWoW is checked and runs in pcall.

local U = OG_UI

local byId, byName = {}, {}
local function full(t)
  if type(t) ~= "string" or t == "" then return nil end
  if not string.find(t, "\\") then t = "Interface\\Icons\\" .. t end
  return t
end

-- 1. a spell id the game knows: its icon (a miss is kept too: SpellInfo answers from the game's own data)
local function spellTex(id)
  id = tonumber(id)
  if not id or id <= 0 then return nil end
  local c = byId[id]
  if c ~= nil then return c or nil end
  local tex
  if type(SpellInfo) == "function" then
    local ok, _, _, t = pcall(SpellInfo, id)
    if ok and type(t) == "string" and t ~= "" then tex = t end
  end
  if not tex then
    local s = type(OctoGearDB) == "table" and type(OctoGearDB.spells) == "table" and OctoGearDB.spells[id]
    if type(s) == "table" then tex = s.i end
  end
  tex = full(tex)
  byId[id] = tex or false
  return tex
end
U.SpellTexById = spellTex

-- 3. the item id of a consumable, by name (the shipped lists of every class)
local consIds, consIcs
local function consId(name)
  if not consIds then
    consIds, consIcs = {}, {}
    pcall(function()
      for _, C in pairs(type(OG_CONS) == "table" and OG_CONS or {}) do
        for _, list in pairs(type(C) == "table" and type(C.lists) == "table" and C.lists or {}) do
          for _, grp in ipairs(list) do
            for _, it in ipairs(type(grp) == "table" and grp.items or {}) do
              if it.n and it.id and not consIds[it.n] then consIds[it.n] = it.id end
              if it.n and it.ic and not consIcs[it.n] then consIcs[it.n] = it.ic end
            end
          end
        end
      end
    end)
  end
  return consIds[name]
end
-- 6.1.7: an item with no item id gets its icon from the site's icon list (ConsData's ic: Juicy Striped Melon)
function U.ConsListIcon(name)
  consId(name)
  local i = name and consIcs[name]
  if type(i) ~= "string" or i == "" then return nil end
  return "Interface\\Icons\\" .. i
end

-- 6.1.7 (Geo, 6 Dec): buffs a log names without a spell id (other players' buffs, talent procs). The game's own
-- icon of each, last in the name lookups, so a spell id or the spellbook still wins.
U.BUFF_ICONS = {
  ["Leader of the Pack"] = "Spell_Nature_UnyeildingStamina",
  ["Inspiration"] = "Spell_Holy_LayOnHands",
  ["Tricks of the Trade"] = "Ability_Rogue_TricksOftheTrade",
  ["Strength of Earth"] = "Spell_Nature_EarthBindTotem",
  ["Flametongue Totem Passive"] = "Spell_Nature_GuardianWard",
  ["Healing Way"] = "Spell_Nature_HealingWay",
  ["Judgement of Wisdom"] = "Spell_Holy_RighteousnessAura",
  ["Judgement of Light"] = "Spell_Holy_HealingAura",
  ["Furor"] = "Spell_Holy_BlessingOfStamina",
  ["Weakened Soul"] = "Spell_Holy_AshesToAshes",
  ["Well Fed"] = "Spell_Misc_Food",
  ["Food"] = "INV_Misc_Fork&Knife",
  ["Spirit of Zandalar"] = "Ability_Creature_Poison_05",
  -- 6.1.7 (item 17): spell 52865, the game's icon from the 18:23 /og report (SpellInfo)
  ["Midnight Comet"] = "Spell_Arcane_StarFire",
}

-- an icon was found after all: it leaves the missing list
local function found(name)
  local M = type(OctoGearDB) == "table" and OctoGearDB.missingIcons
  if type(M) == "table" and M[name] then M[name] = nil end
  if U.missingIcons then U.missingIcons[name] = nil end
end

U.IconFound = found
-- 6.1.7 (item 13): an icon a consumable got through a spell id (a cast line: Medivh's Merlot is spell 57106) is
-- remembered by name for the account (OctoGearDB.iconNames), so the Consumables tab, which has no spell id, can show
-- it. Only consumables and names on the missing list are kept, so the list stays small.
-- 6.1.7 (item 17): used = a log's cast lines name it; kept too when no other lookup has its icon (Midnight Comet)
function U.LearnIcon(name, tex, used)
  if not name or type(tex) ~= "string" or tex == "" or type(OctoGearDB) ~= "table" then return end
  local M = OctoGearDB.missingIcons
  local keep = consId(name) or (type(M) == "table" and M[name])
  if not keep and used and not (U.SpellIcon and U.SpellIcon(name, true)) then keep = true end
  if not keep then return end
  local short = string.gsub(tex, "^Interface\\Icons\\", "")
  if type(OctoGearDB.iconNames) ~= "table" then OctoGearDB.iconNames = {} end
  OctoGearDB.iconNames[name] = short
  found(name)
end
function U.LearnedIcon(name)
  local L = type(OctoGearDB) == "table" and OctoGearDB.iconNames
  local i = type(L) == "table" and name and L[name]
  if type(i) ~= "string" or i == "" then return nil end
  if not string.find(i, "\\") then i = "Interface\\Icons\\" .. i end
  return i
end
-- 6.1.7 (item 13): the icon a name has now (item by the consumables lists' id, bags, item scan, spell names), or nil;
-- /og report asks it for each name on the missing list and leaves out the ones that have one now
function U.IconKnown(name)
  if not name then return nil end
  local t = (U.ItemIcon and U.ItemIcon(name, consId(name))) or (U.SpellIcon and U.SpellIcon(name)) or U.ConsListIcon(name)
  if t then found(name) end
  return t
end

-- name, the spell id of that line (or nil), and the players whose casts may name the buff's id (a list of players)
function U.TLIcon(name, id, players)
  local t = spellTex(id)
  if t and name then U.LearnIcon(name, t) end
  if not t and name and players then
    for _, o in ipairs(players) do
      t = spellTex(o and o.bid and o.bid[name])
      if t then break end
    end
  end
  if not t and name then
    local c = byName[name]
    if c == nil then
      c = (U.ItemIcon and U.ItemIcon(name, consId(name))) or (U.SpellIcon and U.SpellIcon(name)) or U.ConsListIcon(name) or false
      byName[name] = c
    end
    t = c or nil
  end
  if t and name then found(name) end
  return t
end
-- the name lookups can change (spellbook ready, bags changed): asked again when the Fights tab opens
function U.TLIconReset() byName = {} end

-- ---------- icons OctoGear couldn't show (addendum 6 §10, addendum 8 §1) ----------
-- OctoGearDB.missingIcons[name] = { id = spell id or nil, n = count, t = last seen }. The count goes up once per
-- place it was missing in this session (a pull, the Consumables tab), not on every redraw. /og report reads it.
U.missingIcons = U.missingIcons or {}
local seen = {}
function U.MissingIcon(name, id, scope)
  if not name or name == "" then return end
  U.missingIcons[name] = true
  if type(OctoGearDB) ~= "table" then return end
  if type(OctoGearDB.missingIcons) ~= "table" then OctoGearDB.missingIcons = {} end
  local key = name .. "\t" .. tostring(scope or "")
  if seen[key] then return end
  seen[key] = true
  local m = OctoGearDB.missingIcons[name]
  if type(m) ~= "table" then m = { n = 0 } end
  m.n = (tonumber(m.n) or 0) + 1
  if tonumber(id) and tonumber(id) > 0 then m.id = tonumber(id) end
  m.t = time and time() or nil
  OctoGearDB.missingIcons[name] = m
end
