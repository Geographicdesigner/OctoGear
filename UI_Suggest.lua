-- OctoGear 6.2.2: "Suggested gear" (Geo's mock-up, 15 Dec). Lead 15 Dec 23:30 (point 0, Geo): it shows the site's
-- Optimizer set, the "best possible" plan the Gear tab already works out (UI_Score.lua optimiseBest, ported from the
-- site): the whole set scored together, gear hit only up to the cap minus your talent hit, weapon skill lowering the
-- cap, set bonuses, weapons as a set (one-hand + off-hand, or a two-hand). Nothing is picked slot by slot any more,
-- except the Idol / Relic row, which the Optimizer doesn't hold (its best scored item, or WIP).
-- A slot the set leaves empty shows a yellow WIP pill; a spec with no list at all, one yellow WIP box.
-- Shown on the Gear tab (the "Suggested" button, U.GearSuggest) and on the setup page's step 1 (read-only there:
-- the same rows; Atlas and Shift + Click work the same).

local U = OG_UI
local M = U.GearModel

-- the 14 armor and jewelry slots, 7 + 7 (task point 2), as the Optimizer's plan names them; then the weapons block
local LEFT = { { "Head", "Head" }, { "Neck", "Neck" }, { "Shoulders", "Shoulders" }, { "Cloak", "Back" }, { "Chest", "Chest" },
  { "Wrists", "Wrists" }, { "Gloves", "Hands" } }
local RIGHT = { { "Waist", "Waist" }, { "Legs", "Legs" }, { "Boots", "Feet" }, { "Ring1", "Ring" }, { "Ring2", "Ring" },
  { "Trinket1", "Trinket" }, { "Trinket2", "Trinket" } }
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
-- a row of the Optimizer's plan as the view shows it
-- what you already have: "Worn", "In bags" or "In bank" (task point 4; bank from the saved bank scan), or nil
local function haveOf(where)
  if type(where) ~= "table" then return nil end
  local w = {}
  for _, x in ipairs(where) do w[x] = true end
  if w.equipped then return "Worn" elseif w.bags then return "In bags" elseif w.bank then return "In bank" end
end
U.SuggestHave = haveOf   -- tests
local function planItem(r)
  if not r or not r.id or r.id == "" then return nil end
  return { id = r.id, name = r.name, cat = r.cat, value = r.value, have = haveOf(r.owned) }
end
-- { busy = true } (the Optimizer is still working this spec out), { none = true } (no list), or
-- { est = true|nil, L = {...}, R = {...}, W = {...} }; each row { slot, label = English slot word, item = {...} or nil }
function U.SuggestFor(spec)
  local D, sh = listFor(spec)
  if not D then return nil end   -- Druid data isn't read in combat; the view keeps what it showed
  if not sh or not sh.slots or table.getn(sh.slots) == 0 then return { none = true } end
  local m = U.GearModelFor and U.GearModelFor(spec)
  if not (m and (m.all or m.noW)) then
    if U.GearStart and not (U.InCombat and U.InCombat()) then U.GearStart(spec) end
    return { busy = true }
  end
  if m.noW or not m.all then return { none = true } end
  local plan = m.all
  local bySlot = {}
  for _, sl in ipairs(sh.slots) do bySlot[sl.slot] = sl end
  local o = { L = {}, R = {}, W = {} }
  local any = false
  local function add(part, slot, label, it)
    if it then any = true end
    table.insert(part, { slot = slot, label = label, item = it })
  end
  for _, s in ipairs(LEFT) do add(o.L, s[1], s[2], planItem(plan[s[1]])) end
  for _, s in ipairs(RIGHT) do add(o.R, s[1], s[2], planItem(plan[s[1]])) end
  -- weapons as the Optimizer holds them: a two-hand alone, or a one-hand with its off-hand
  -- o.W = the weapon set (one grid row: a two-hand alone, or one-hand + off-hand side by side); o.X = the rows after it
  o.X = {}
  local wpn = plan.Weapon
  if wpn and wpn.twoH then add(o.W, "2H Weapon", "Two-hand", planItem(wpn))
  else
    add(o.W, "1H Weapon", "One-hand", planItem(wpn))
    if bySlot["Off-hand"] then add(o.W, "Off-hand", "Off-hand", planItem(plan["Off-hand"])) end
  end
  if plan.Ranged or bySlot.Ranged then add(o.X, "Ranged", "Ranged", planItem(plan.Ranged)) end
  -- Idol / Relic: not part of the Optimizer's plan; its best scored item, or WIP
  local mine = {}
  for _, it in ipairs(m.X and m.X.CHAR and m.X.CHAR.items or {}) do mine[tostring(it.id)] = it.where end
  for _, s in ipairs({ { "Idol", "Idol" }, { "Relic", "Relic" } }) do
    local sl = bySlot[s[1]]
    if sl then
      local r = ranked(D, sl)[1]
      add(o.X, s[1], s[2], r and { id = r.x.id, name = r.x.name, cat = r.x.cat, value = r.v, have = haveOf(mine[tostring(r.x.id)]) } or nil)
    end
  end
  if not any then return { none = true } end
  o.est = (myClass() ~= "DRUID" and U.SpecEst and U.SpecEst(spec)) and true or nil
  o.score = m.allScore
  return o
end

-- ---------- the view ----------
-- parent, width; opt = { note = English text key, back = function or nil (a Back button at the title line's end) }
-- view:Fill(spec, lang) draws it; lang = "en" / "fr" (the setup page passes its own pick)
-- task points 2-3 (15 Dec): one row height for both columns, 36 px icon with a 12 px gap, the icon's top on the name's top,
-- the pills (where it drops, what you have) on a second line under the name
local ROW, GAPX, LBLW, ICON, IGAP, PAD = 42, 32, 74, 36, 12, 3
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
  v.sep = U.Rect(v, "ARTWORK", U.C.line); v.sep:SetHeight(1); v.sep:Hide()
  v.rows = {}
  local function row(i)
    if v.rows[i] then return v.rows[i] end
    local r = CreateFrame("Frame", nil, v); r:SetWidth(colW); r:SetHeight(ROW)
    U.HLine(r, ROW - 1, U.C.rowline)
    r.slot = U.Text(r, "sans", 12.5, U.C.muted); r.slot:SetPoint("TOPLEFT", 0, -PAD - 1); r.slot:SetWidth(LBLW)
    r.icon = U.Icon(r, ICON); r.icon:SetPoint("TOPLEFT", LBLW, -PAD)
    U.ItemHover(r.icon, function() return r.link end)
    U.ShiftLink(r.icon, function() return r.link end)
    r.name = U.Text(r, "sansM", 14, U.C.fg); r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", IGAP, 0)
    r.nameLink = U.NameLink(r, r.name, function() return r.link end)
    r.atlas = U.Button(r, "small", "Atlas", function() local it = this:GetParent().item; if U.OpenAtlas and it then U.OpenAtlas(it) end end)
    r.atlas:SetPoint("TOPRIGHT", 0, -PAD)
    r.place = U.Tag(r); U.TipOn(r.place)
    r.place:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", IGAP, 0)
    r.have = U.Tag(r)
    r.have:SetPoint("LEFT", r.place, "RIGHT", 6, 0)
    r.wip = U.Tag(r); r.wip:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", IGAP, 0)
    v.rows[i] = r
    return r
  end
  local function fillRow(r, e, lang, redraw)
    r.slot:SetText(OG_LIn(lang, e.label))
    local it = e.item
    r.item, r.link = nil, nil
    if not it then
      r.icon:SetIcon(nil); r.name:SetText(""); r.name:Hide(); r.nameLink:Hide(); r.place:Hide(); r.have:Hide(); r.atlas:Hide()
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
    if pl ~= "" then r.place:Show() else r.place:Hide() end
    r.have:ClearAllPoints()
    if pl ~= "" then r.have:SetPoint("LEFT", r.place, "RIGHT", 6, 0) else r.have:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", IGAP, 0) end
    if it.have then r.have:Set("place", OG_LIn(lang, it.have)); r.have:Show() else r.have:Hide() end
    local avail = colW - LBLW - ICON - IGAP - (atlasOn and (8 + r.atlas:GetWidth()) or 0)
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
    -- the Optimizer is still working this spec out (the Gear tab's "Updating gear" build): one line, filled when done
    self.sep:Hide()
    if S.busy then
      self.wip:Hide()
      self.box.t:SetText(OG_LIn(lang, "Working out the best set…")); self.box.p:Hide(); self.box:Show()
      self:SetHeight(self.top + 46)
      return
    end
    self.box.p:Show()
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
    -- 7 + 7, a 1 px line, the weapon set on one row (two-hand alone, or one-hand + off-hand), then Ranged / Idol / Relic
    for i, e in ipairs(S.L) do put(e, 0, self.top + (i - 1) * ROW) end
    for i, e in ipairs(S.R) do put(e, colW + GAPX, self.top + (i - 1) * ROW) end
    local ly = self.top + math.max(table.getn(S.L), table.getn(S.R)) * ROW + 6
    self.sep:ClearAllPoints(); self.sep:SetPoint("TOPLEFT", 0, -ly); self.sep:SetWidth(2 * colW + GAPX); self.sep:Show()
    local wy = ly + 1 + 6
    for i, e in ipairs(S.W) do put(e, (i - 1) * (colW + GAPX), wy) end
    if table.getn(S.W) > 0 then wy = wy + ROW end
    local X = S.X or {}
    for i, e in ipairs(X) do
      local c = math.mod(i - 1, 2)
      put(e, c * (colW + GAPX), wy + math.floor((i - 1) / 2) * ROW)
    end
    self:SetHeight(wy + math.ceil(table.getn(X) / 2) * ROW)
  end
  return v
end
