-- OctoGear 6.2.2: "Suggested gear" (Geo's mock-up, 15 Dec). The #1 item per slot for a spec, from the add-on's own
-- gear lists, with the filters the Upgrades list uses: no "check" or other-faction rows, no PvP rank above the open
-- one, nothing from the hidden PvP list, no "only against" items, released places only (the data's open sources) and
-- a known place. Rings and Trinkets: the top 2. A slot with no scored item shows a yellow WIP pill; a spec with no list
-- at all, one yellow WIP box. Nothing is hard-coded per class: new data fills the slots with no code change.
-- Shown on the Gear tab (the "Suggested" button, U.GearSuggest) and on the setup page's step 1 (read-only there:
-- the same rows; Atlas and Shift + Click work the same).

local U = OG_UI
local M = U.GearModel

-- the game's character window order: left column, right column, then the weapons row (only the slots the list has)
local LEFT = { { "Head", "Head" }, { "Neck", "Neck" }, { "Shoulders", "Shoulders" }, { "Cloak", "Back" }, { "Chest", "Chest" },
  { "Wrists", "Wrists" } }
local RIGHT = { { "Gloves", "Hands" }, { "Waist", "Waist" }, { "Legs", "Legs" }, { "Boots", "Feet" }, { "Rings", "Ring", 1 },
  { "Rings", "Ring", 2 }, { "Trinkets", "Trinket", 1 }, { "Trinkets", "Trinket", 2 } }
local WEAP = { { "2H Weapon", "Two-hand" }, { "1H Weapon", "One-hand" }, { "Off-hand", "Off-hand" }, { "Ranged", "Ranged" },
  { "Idol", "Idol" }, { "Relic", "Relic" } }
U.SUG_SLOTS = { L = LEFT, R = RIGHT, W = WEAP }   -- tests

-- the site's short place names (All classes site, cat_* and the overview's short names), EN and FR
local PLACE = {
  en = { mc = "Molten Core", ony = "Onyxia", bwl = "Blackwing Lair", zg = "Zul'Gurub", kara10 = "Karazhan 10", world = "World bosses",
    dungeon = "Dungeons", rare = "Rare & world", crafted = "Crafted", rep = "Reputation", pvp = "PvP & BG" },
  fr = { mc = "Cœur du Magma", ony = "Onyxia", bwl = "Aile noire", zg = "Zul'Gurub", kara10 = "Karazhan 10", world = "Boss mondiaux",
    dungeon = "Donjons", rare = "Rares", crafted = "Artisanat", rep = "Réputation", pvp = "JcJ & BG" },
}
U.SUG_PLACE = PLACE

local function myClass() local _, c = UnitClass("player"); return c end
-- the spec's data and its list: Druid specs read OG_DATA, other classes their class file (U.DataFor)
local function listFor(spec)
  if not spec then return nil end
  local D, host
  if myClass() == "DRUID" then D = U.Data and U.Data(); host = spec
  else D = U.DataFor and U.DataFor(spec); host = D and D.host end
  local sh = D and host and D.sheet and D.sheet[host]
  return D, sh
end

-- the rows a slot may suggest, best first: { {x = item row, v = value}, ... }
local function ranked(D, sl)
  local open = {}
  for _, c in ipairs(D.OPEN or {}) do open[c] = true end
  local hide = {}
  for _, id in ipairs(D.PVPHIDE or {}) do hide[tostring(id)] = true end
  local fac = UnitFactionGroup and UnitFactionGroup("player")
  local myF = (fac == "Alliance" and "A") or (fac == "Horde" and "H") or nil
  local maxRank = D.MAXRANK or 12
  local out = {}
  for i, x in ipairs(sl.items or {}) do
    local ok = x.id and x.value and x.value > 0
      and x.status ~= "check" and x.status ~= "alliance"
      and not (myF and x.fac and x.fac ~= myF)
      and not ((x.pvpRank or 0) > maxRank)
      and not hide[tostring(x.id)] and not x.onlyAgainst
      and x.cat and x.cat ~= "other" and open[x.cat] and PLACE.en[x.cat]
    if ok then table.insert(out, { x = x, v = x.value, i = i }) end
  end
  table.sort(out, function(a, b) if a.v ~= b.v then return a.v > b.v end return a.i < b.i end)
  return out
end
U.SuggestRanked = ranked   -- tests

-- { none = true } (no list), or { est = true|nil, L = {...}, R = {...}, W = {...} }; each row { slot = list slot,
-- label = English slot word, item = { id, name, cat, value } or nil (WIP) }
function U.SuggestFor(spec)
  local D, sh = listFor(spec)
  if not D then return nil end   -- Druid data isn't read in combat; the view keeps what it showed
  if not sh or not sh.slots or table.getn(sh.slots) == 0 then return { none = true } end
  local bySlot = {}
  for _, sl in ipairs(sh.slots) do bySlot[sl.slot] = sl end
  local cache = {}
  local function pick(slot, n)
    local sl = bySlot[slot]
    if not sl then return nil end
    if not cache[slot] then
      local r, seen, uniq = ranked(D, sl), {}, {}
      for _, e in ipairs(r) do if not seen[e.x.id] then seen[e.x.id] = true; table.insert(uniq, e) end end
      cache[slot] = uniq
    end
    local e = cache[slot][n or 1]
    return e and { id = e.x.id, name = e.x.name, cat = e.x.cat, value = e.v } or nil
  end
  local o = { L = {}, R = {}, W = {} }
  local any = false
  for _, part in ipairs({ { LEFT, o.L }, { RIGHT, o.R }, { WEAP, o.W } }) do
    for _, s in ipairs(part[1]) do
      if part[1] ~= WEAP or bySlot[s[1]] then
        local it = pick(s[1], s[3])
        if it then any = true end
        table.insert(part[2], { slot = s[1], label = s[2], item = it })
      end
    end
  end
  if not any then return { none = true } end
  o.est = (myClass() ~= "DRUID" and U.SpecEst and U.SpecEst(spec)) and true or nil
  return o
end

-- ---------- the view ----------
-- parent, width; opt = { note = English text key, back = function or nil (a Back button at the title line's end) }
-- view:Fill(spec, lang) draws it; lang = "en" / "fr" (the setup page passes its own pick)
local ROW, GAPX, LBLW = 34, 32, 74
function U.SuggestView(parent, w, opt)
  opt = opt or {}
  local v = CreateFrame("Frame", nil, parent)
  v:SetWidth(w); v:SetHeight(400)
  v.title = U.Text(v, "sc", 17, U.C.fg); v.title:SetPoint("TOPLEFT", 0, -3)
  v.wip = U.Tag(v); v.wip:SetPoint("LEFT", v.title, "RIGHT", 8, 0)
  U.TipOn(v.wip)
  if opt.back then
    v.back = U.Button(v, "sug", "Back", opt.back)
    v.back:SetPoint("TOPRIGHT", 0, 0)
  end
  v.note = U.Text(v, "sans", 12.5, U.C.muted); v.note:SetPoint("TOPLEFT", 0, -(26 + 4)); v.note:SetWidth(w); v.note:SetJustifyH("LEFT")
  local TOP = 26 + 4 + 18 + 10
  v.top = TOP
  local colW = math.floor((w - GAPX) / 2)
  v.colW = colW
  -- the yellow box for a spec with no list
  v.box = CreateFrame("Frame", nil, v); v.box:SetPoint("TOPLEFT", 0, -TOP); v.box:SetWidth(w); v.box:SetHeight(46)
  U.Box(v.box, { r = 8, fill = U.C.wipbg, line = U.C.check })
  v.box.t = U.Text(v.box, "sc", 17, U.C.fg); v.box.t:SetPoint("LEFT", 17, 0)
  v.box.p = U.Tag(v.box); v.box.p:SetPoint("LEFT", v.box.t, "RIGHT", 8, 0)
  v.box:Hide()
  v.rows = {}
  local function row(i)
    if v.rows[i] then return v.rows[i] end
    local r = CreateFrame("Frame", nil, v); r:SetWidth(colW); r:SetHeight(ROW)
    U.HLine(r, ROW - 1, U.C.rowline)
    r.slot = U.Text(r, "sans", 12.5, U.C.muted); r.slot:SetPoint("LEFT", 0, 0); r.slot:SetWidth(LBLW)
    r.icon = U.Icon(r, 28); r.icon:SetPoint("LEFT", LBLW, 0)
    U.ItemHover(r.icon, function() return r.link end)
    U.ShiftLink(r.icon, function() return r.link end)
    r.name = U.Text(r, "sansM", 14, U.C.fg); r.name:SetPoint("LEFT", r.icon, "RIGHT", 10, 0)
    r.nameLink = U.NameLink(r, r.name, function() return r.link end)
    r.atlas = U.Button(r, "small", "Atlas", function() local it = this:GetParent().item; if U.OpenAtlas and it then U.OpenAtlas(it) end end)
    r.atlas:SetPoint("RIGHT", 0, 0)
    r.place = U.Tag(r); U.TipOn(r.place)
    r.wip = U.Tag(r); r.wip:SetPoint("LEFT", r.icon, "RIGHT", 10, 0)
    v.rows[i] = r
    return r
  end
  local function fillRow(r, e, lang, redraw)
    r.slot:SetText(OG_LIn(lang, e.label))
    local it = e.item
    r.item, r.link = nil, nil
    if not it then
      r.icon:SetIcon(nil); r.name:SetText(""); r.name:Hide(); r.nameLink:Hide(); r.place:Hide(); r.atlas:Hide()
      r.wip:Set("wipsoft", "WIP"); r.wip.tipT = nil; r.wip:Show()
      return
    end
    r.wip:Hide()
    local info = M.Info(it.id)
    local name = info.name or it.name
    if not name and U.ItemFacts then local f = U.ItemFacts(it.id); name = f and f.name end
    if not info.tex or not info.name then U.AskItem(it.id, redraw) end
    r.item = { id = it.id, name = name }
    r.link = "item:" .. it.id .. ":0:0:0"
    r.icon:SetIcon(info.tex, info.q)
    r.name:SetTextColor(U.hex(info.q and U.QUALITY[info.q] or U.C.fg))
    -- the place pill (its hover: where exactly), then the Atlas button only with Atlas-CFM
    local atlasOn = U.AtlasOK and U.AtlasOK()
    if atlasOn then r.atlas:SetLabel(OG_LIn(lang, "Atlas")); r.atlas:Show() else r.atlas:Hide() end
    local pl = PLACE[lang == "fr" and "fr" or "en"][it.cat] or PLACE.en[it.cat] or ""
    r.place:Set("place", pl)
    local full = U.SourceOf and U.SourceOf(it.id)
    r.place.tipT = full and { pl, full } or nil
    r.place:ClearAllPoints()
    if atlasOn then r.place:SetPoint("RIGHT", r.atlas, "LEFT", -8, 0) else r.place:SetPoint("RIGHT", r, "RIGHT", 0, 0) end
    r.place:Show()
    local avail = colW - LBLW - 28 - 10 - 10 - r.place:GetWidth() - (atlasOn and (8 + r.atlas:GetWidth()) or 0)
    U.FitText(r.name, name or OG_LIn(lang, "Item %s", it.id), math.max(40, avail))
    r.name:Show(); r.nameLink:Show()
  end
  function v:Fill(spec, lang)
    lang = lang or (OG_Lang and OG_Lang()) or "en"
    self.spec, self.lang = spec, lang
    self.title:SetText(OG_LIn(lang, "Suggested gear"))
    if self.back then self.back:SetLabel(OG_LIn(lang, "Back (button)")) end
    self.note:SetText(OG_LIn(lang, opt.note or "A suggestion, not a must: wear what works for you. Atlas shows where an item drops; Shift + Click puts its link in chat."))
    local S = U.SuggestFor(spec)
    self.data = S
    for _, r in ipairs(self.rows) do r:Hide() end
    if not S then self.wip:Hide(); self.box:Hide(); return end
    local hover = { OG_LIn(lang, "WIP"), OG_LIn(lang, "Values for this spec are still estimated.") }
    if S.est then self.wip:Set("wipsoft", "WIP"); self.wip.tipT = hover; self.wip:Show() else self.wip:Hide() end
    if S.none then
      self.box.t:SetText(OG_LIn(lang, "Suggested gear")); self.box.p:Set("wipsoft", "WIP"); self.box:Show()
      self.wip:Hide()
      self:SetHeight(self.top + 46)
      return
    end
    self.box:Hide()
    local me = self
    local function redraw() if me:IsVisible() then me:Fill(me.spec, me.lang) end end
    local n = 0
    local function put(e, x, y)
      n = n + 1
      local r = row(n)
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", x, -y)
      fillRow(r, e, lang, redraw)
      r:Show()
    end
    for i, e in ipairs(S.L) do put(e, 0, self.top + (i - 1) * ROW) end
    for i, e in ipairs(S.R) do put(e, colW + GAPX, self.top + (i - 1) * ROW) end
    local wy = self.top + math.max(table.getn(S.L), table.getn(S.R)) * ROW + 10
    for i, e in ipairs(S.W) do
      local c = math.mod(i - 1, 2)
      put(e, c * (colW + GAPX), wy + math.floor((i - 1) / 2) * ROW)
    end
    self:SetHeight(wy + math.ceil(table.getn(S.W) / 2) * ROW)
  end
  return v
end
