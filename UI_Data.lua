-- OctoGear 6.0: reads the site data (SiteData.lua) into tables the first time the Gear tab or the score needs them.
-- SiteData.lua keeps the lists as long strings, one record per line, fields split by tabs; brackets travel as \1 \2.
-- Reading takes a moment, so it never runs in combat (OG_UI.Data() returns nil then; ask again after the fight).
-- 6.1 (addendum 7): the file ships no item facts. Rows hold the item id, the guide's value and tags; names, quality and
-- stats come from the game through U.ItemFacts (the add-on's item scan, else the game's own cache). D.src is the small
-- shipped source list (id -> short source, place), the last of the three sources (UI_Sources.lua).

local U = OG_UI
local D = nil

local function unq(s) if s == "" then return nil end return (string.gsub(string.gsub(s, "\1", "["), "\2", "]")) end
local function num(s) if s == "" then return nil end return tonumber(s) end

-- "a\tb\t\tc" -> {"a","b","","c"}
local function fields(line)
  local out, i, n = {}, 1, 0
  while true do
    local j = string.find(line, "\t", i, true)
    n = n + 1
    if not j then out[n] = string.sub(line, i); break end
    out[n] = string.sub(line, i, j - 1)
    i = j + 1
  end
  return out
end
U.Fields = fields

-- "Agility:22|Crit +:2" -> { Agility = 22, ["Crit +"] = 2 }
local function stats(s)
  local o = {}
  if not s or s == "" then return o end
  for part in string.gfind(s, "[^|]+") do
    local _, _, k, v = string.find(part, "^(.*):([^:]*)$")
    if k then o[unq(k)] = tonumber(v) end
  end
  return o
end
U.ParseStats = stats

local function lines(s) return string.gfind(s, "[^\n]+") end

local function item(f)
  local flags = f[7] or ""
  return {
    id = unq(f[1]), name = unq(f[2]), value = num(f[3]), status = unq(f[4]), fac = unq(f[5]), cat = unq(f[6]),
    pvp = string.find(flags, "p", 1, true) and true or false,
    proc = string.find(flags, "P", 1, true) and true or false,
    onlyAgainst = string.find(flags, "O", 1, true) and true or false,
    ttText = string.find(flags, "T", 1, true) and true or false,   -- the site scores this one from its tooltip text: no stats, no hit
    horde = unq(f[8]), pvpRank = num(f[9]), pvpReq = unq(f[10]), q = num(f[11]),
    source = unq(f[12]), short = unq(f[13]), st = stats(f[14]), full = stats(f[15]), est = (f[16] and f[16] ~= "") and stats(f[16]) or nil,
  }
end

local function sheet(s)
  local slots, cur, list = {}, nil, nil
  for line in lines(s) do
    local f = fields(line)
    if f[1] == "#S" then
      cur = { slot = f[2], cap = tonumber(f[3]), items = {}, removed = {} }
      table.insert(slots, cur); list = cur.items
    elseif f[1] == "#R" then list = cur.removed
    elseif list then table.insert(list, item(f)) end
  end
  return { slots = slots }
end

local function ench(s)
  local groups, g = {}, nil
  for line in lines(s) do
    local f = fields(line)
    if f[1] == "#G" then g = { slot = f[2], rows = {} }; table.insert(groups, g)
    elseif g then
      table.insert(g.rows, { id = unq(f[1]), name = unq(f[2]), value = num(f[3]), status = unq(f[4]), cat = unq(f[5]), bis = f[6] == "B", stats = stats(f[7]) })
    end
  end
  return { groups = groups }
end

local function list(s, sep) local o = {}; for x in string.gfind(s or "", "[^" .. sep .. "]+") do table.insert(o, x) end; return o end

local function sets(s)
  local out, byId, st = {}, {}, nil
  for line in lines(s) do
    local f = fields(line)
    if f[1] == "#X" then
      st = { id = f[2], name = unq(f[3]), tier = unq(f[4]), spec = list(f[5], ","), n = {}, size = tonumber(f[7]), open = f[8] == "T",
             cat = unq(f[9]), bonStats = {}, bon = {}, pieces = {}, items = {} }
      for _, n in ipairs(list(f[6], ",")) do table.insert(st.n, tonumber(n)) end
      table.insert(out, st); byId[st.id] = st
    elseif f[1] == "#B" then st.bonStats[tonumber(f[2])] = stats(f[3])
    elseif f[1] == "#T" then table.insert(st.bon, { tonumber(f[2]), unq(f[3]) })
    elseif f[1] == "#P" then table.insert(st.pieces, unq(f[2]))
    elseif f[1] == "#I" then table.insert(st.items, { id = unq(f[2]), name = unq(f[3] or ""), slot = unq(f[4]), stats = stats(f[5]) })
    end
  end
  return out, byId
end

-- all site data as tables; nil in combat or when SiteData.lua is missing
function U.Data()
  if D then return D end
  if not OG_DATA or not OG_DATA.parts then return nil end
  if U.InCombat and U.InCombat() then return nil end
  local P = OG_DATA.parts
  -- each spec's lists are read the first time that spec is asked for (about 1.5 MB each, so only what is used)
  local function lazy(prefix, read)
    return setmetatable({}, { __index = function(t, m)
      local src = P[prefix .. m]
      if not src then return nil end
      local v = read(src); rawset(t, m, v); return v
    end })
  end
  D = { sheet = lazy("sheet_", sheet), ench = lazy("ench_", ench), version = OG_DATA_VERSION, date = OG_DATA_DATE }
  D.sets, D.setById = sets(P.sets or "")
  D.src = {}
  for line in lines(P.src or "") do
    local f = fields(line)
    if f[1] ~= "" then D.src[f[1]] = { short = unq(f[2] or ""), place = unq(f[3] or "") } end
  end
  for k, v in pairs(OG_DATA) do if k ~= "parts" then D[k] = v end end
  return D
end

-- ---------- item facts from the game (addendum 7 §2) ----------
-- name, quality, icon and tooltip text (without the name line) for an item id, from the add-on's item scan
-- (OctoGearDB.items), else the game's own item cache (OG_ReadItem reads its tooltip and adds it to the scan).
-- nil = "Not scanned yet": no score, never filled in from memory. Not in combat (the Gear tab builds out of combat).
local FACTS, MISS = {}, {}
function U.ItemFacts(id)
  local n = tonumber(id)
  if not n then return nil end
  if FACTS[n] then return FACTS[n] end
  local db = type(OctoGearDB) == "table" and type(OctoGearDB.items) == "table" and OctoGearDB.items or nil
  local x = db and db[n]
  if not (x and type(x.t) == "string" and x.t ~= "") then
    x = nil
    -- the game's cache: asked again at most every 30 s per item
    local now = GetTime and GetTime() or 0
    if OG_ReadItem and not (U.InCombat and U.InCombat()) and (not MISS[n] or now - MISS[n] > 30) then
      local ok, r = pcall(OG_ReadItem, n)
      if ok and type(r) == "table" and type(r.t) == "string" and r.t ~= "" then x = r else MISS[n] = now end
    end
  end
  if not x then return nil end
  local nl = string.find(x.t, "\n", 1, true)
  local o = { name = nl and string.sub(x.t, 1, nl - 1) or x.t, tt = nl and string.sub(x.t, nl + 1) or "", q = x.q, i = x.i }
  FACTS[n] = o
  return o
end
function U.ItemFactsReset() FACTS, MISS = {}, {} end

-- the title bar's "Data: 3 Dec"
function U.DataDay() return OG_DATA_DATE and U.Day(OG_DATA_DATE) or nil end
