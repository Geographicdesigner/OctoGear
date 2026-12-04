-- OctoGear 6.1 (addendum 7 §3): where an item drops, checked before use, with a fallback for every version.
-- Never trust another add-on's version number: each call is checked (the function or table exists, a known item gives
-- the expected answer) and runs through pcall. Anything missing or failing falls back quietly: no error, no chat line.
--   1. Atlas-CFM (checked on 1.60): its finished item index, AtlasCFM.DataIndex.SourceCache / GetItemSource(id).
--      Used only once Atlas-CFM has built that index itself (DataIndex.isIndexed); OctoGear never starts the build,
--      because GetItemSource builds the whole index in one go when it isn't ready. The Atlas buttons show only then.
--   2. AtlasLoot (checked on the Turtle WoW edition 3.4.8): AtlasLoot_Data[table][boss] = { { id, icon, name, ... } }
--      and AtlasLoot_TableNames[boss] = { boss name, table, instance }. Only that layout is read. Source text only, no
--      button: its open call (AtlasLoot_ShowBossLoot) couldn't be tried in game, so it isn't used.
--   3. The shipped list in SiteData.lua (id -> short source, place), which always works.

local U = OG_UI

local KNOWN = 18814   -- Choker of the Fire Lord (Ragnaros, Molten Core): in both Atlas-CFM and AtlasLoot
local function clean(s)
  if type(s) ~= "string" then return nil end
  s = string.gsub(s, "|c%x%x%x%x%x%x%x%x", ""); s = string.gsub(s, "|r", "")
  s = string.gsub(s, "^%s+", ""); s = string.gsub(s, "%s+$", "")
  if s == "" then return nil end
  return s
end
U.SourceClean = clean

-- ---------- 1. Atlas-CFM ----------
local function atlasIndex()
  local A = type(AtlasCFM) == "table" and AtlasCFM or nil
  local I = A and type(A.DataIndex) == "table" and A.DataIndex or nil
  if not I or I.isIndexed ~= true or type(I.SourceCache) ~= "table" or type(I.GetItemSource) ~= "function" then return nil end
  return I
end
local function atlasSource(id)
  local I = atlasIndex()
  if not I then return nil end
  local ok, r = pcall(I.GetItemSource, tonumber(id))
  if ok then return clean(r) end
  return nil
end
-- Atlas-CFM answers: its index is ready, it knows the test item, and the window and search it opens with exist.
-- Cheap (one table lookup once the index is built), so it is asked each time the Gear tab draws.
function U.AtlasOK()
  local yes = false
  local ok = pcall(function()
    if atlasSource(KNOWN) and AtlasCFMFrame and type(AtlasCFM.SearchLib) == "table" and type(AtlasCFM.SearchLib.Search) == "function" then
      yes = true
    end
  end)
  return ok and yes
end

-- ---------- 2. AtlasLoot ----------
local alIndex, alTried = nil, false
local function alBuild()
  if alTried then return alIndex end
  if U.InCombat and U.InCombat() then return nil end
  -- not loaded (yet): asked again next time; once its tables are there they are read once per session
  if type(AtlasLoot_Data) ~= "table" or type(AtlasLoot_TableNames) ~= "table" then return nil end
  alTried = true
  local idx = {}
  local ok = pcall(function()
    for _, tbl in pairs(AtlasLoot_Data) do
      if type(tbl) == "table" then
        for key, list in pairs(tbl) do
          if type(key) == "string" and type(list) == "table" then
            for _, e in ipairs(list) do
              if type(e) == "table" and type(e[1]) == "number" and e[1] > 0 and not idx[e[1]] then idx[e[1]] = key end
            end
          end
        end
      end
    end
  end)
  -- the layout was the checked one only if the test item is there with its boss name
  local key = ok and idx[KNOWN]
  local nm = key and AtlasLoot_TableNames[key]
  if type(nm) ~= "table" or type(nm[1]) ~= "string" then return nil end
  alIndex = idx
  return alIndex
end
local function alSource(id)
  local idx = alBuild()
  local key = idx and idx[tonumber(id)]
  if not key then return nil end
  local out
  pcall(function()
    local nm = AtlasLoot_TableNames[key]
    if type(nm) ~= "table" then return end
    local boss, where = clean(nm[1]), clean(nm[3])
    if where then where = clean(string.gsub(where, "^%[[^%]]*%]%s*", "")) end
    if boss and where and where ~= boss then out = where .. " · " .. boss else out = boss or where end
  end)
  return out
end
function U.AtlasLootOK() return alBuild() ~= nil end

-- 6.1.2 (addendum 9 §2): the place name only once. "Blackwing Lair · Trash Mobs-Blackwing Lair" -> "Blackwing Lair ·
-- Trash Mobs". The place repeated at the end or the start of the rest (after "-", ":", in brackets) is dropped.
local function esc(x) return (string.gsub(x, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")) end
local function tidy(t)
  if type(t) ~= "string" then return t end
  local _, _, place, rest = string.find(t, "^(.-) · (.+)$")
  if not place or place == "" then return t end
  local e = esc(place)
  local r = rest
  r = string.gsub(r, "%s*%(" .. e .. "%)%s*$", "")
  r = string.gsub(r, "%s*·%s*" .. e .. "%s*$", "")
  r = string.gsub(r, "[%s%-:,]*" .. e .. "%s*$", "")
  r = string.gsub(r, "^" .. e .. "[%s%-:,]+", "")
  r = string.gsub(r, "^%s+", ""); r = string.gsub(r, "%s+$", "")
  if r == "" or r == place then return place end
  return place .. " · " .. r
end
U.TidySource = tidy

-- ---------- the chain ----------
-- text, place (for the raid reset), how ("atlas", "atlasloot", "shipped"); nil when nobody knows the item
function U.SourceOf(id)
  if not id then return nil end
  local D = U.Data and U.Data()
  local mine = D and D.src and D.src[tostring(id)]
  if not mine and U.ClassSrc then mine = U.ClassSrc(id) end
  local place = mine and mine.place ~= "" and mine.place or nil
  local t = atlasSource(id)
  if t then
    t = tidy((string.gsub(t, " %- ", " · ")))
    local _, _, p = string.find(t, "^(.-) · ")
    return t, place or p or t, "atlas"
  end
  t = tidy(alSource(id))
  if t then
    local _, _, p = string.find(t, "^(.-) · ")
    return t, place or p or t, "atlasloot"
  end
  if mine and mine.short and mine.short ~= "" then return tidy(mine.short), place, "shipped" end
  return nil
end
