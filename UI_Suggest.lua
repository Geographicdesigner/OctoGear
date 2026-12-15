-- OctoGear 6.2.2: "Suggested gear" (Geo's mock-up, 15 Dec). Lead 15 Dec 23:30 (point 0, Geo): it shows the site's
-- Optimizer set, the "best possible" plan the Gear tab already works out (UI_Score.lua optimiseBest, ported from the
-- site): the whole set scored together, gear hit only up to the cap minus your talent hit, weapon skill lowering the
-- cap, set bonuses, weapons as a set (one-hand + off-hand, or a two-hand). Nothing is picked slot by slot any more,
-- except the Idol / Relic row, which the Optimizer doesn't hold (its best scored item, or WIP).
-- 16 Dec: the rows are the Swap now rows (see "the view" below). A slot with nothing on its list shows its slot name
-- and "No items on the gear list yet"; a spec with no list at all, one yellow WIP box.
-- Shown on the Gear tab (the "Suggested" button, U.GearSuggest) and on the setup page's step 1 (the same rows).

local U = OG_UI
local M = U.GearModel

-- the 14 armor and jewelry slots, 7 + 7 (task point 2), as the Optimizer's plan names them; then the weapons block
-- 16 Dec (next-16dec-suggested-look.md, Geo's OK): the Gear tab's slot words
local LEFT = { { "Head", "Head" }, { "Neck", "Neck" }, { "Shoulders", "Shoulders" }, { "Cloak", "Cloak" }, { "Chest", "Chest" },
  { "Wrists", "Wrists" }, { "Gloves", "Gloves" } }
local RIGHT = { { "Waist", "Waist" }, { "Legs", "Legs" }, { "Boots", "Boots" }, { "Ring1", "Ring 1" }, { "Ring2", "Ring 2" },
  { "Trinket1", "Trinket 1" }, { "Trinket2", "Trinket 2" } }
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
  -- 16 Dec: worn items say nothing; "In bags" / "In bank" as words in the note line, like Swap now
  if w.equipped then return nil elseif w.bags then return "In bags" elseif w.bank then return "In bank" end
end
U.SuggestHave = haveOf   -- tests
local function planItem(r)
  if not r or not r.id or r.id == "" then return nil end
  return { id = r.id, name = r.name, cat = r.cat, value = r.value, have = haveOf(r.owned), src = U.SourceOf and U.SourceOf(r.id) }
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
    -- 16 Dec: a build that failed (or none running) never leaves "Working out" up for good: the Gear tab's line
    if not (U.GearBusy and U.GearBusy()) and U.GearFailed and U.GearFailed(spec) then return { failed = true } end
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
  -- 16 Dec: Ranged (wands for Priest, Mage and Warlock from the class lists), then the relic; one list with the weapons
  if plan.Ranged or bySlot.Ranged then add(o.X, "Ranged", "Ranged", planItem(plan.Ranged)) end
  -- Idol / Relic: not part of the Optimizer's plan; its best scored item, or WIP
  local mine = {}
  for _, it in ipairs(m.X and m.X.CHAR and m.X.CHAR.items or {}) do mine[tostring(it.id)] = it.where end
  local RELIC = ({ PALADIN = "Libram", SHAMAN = "Totem" })[myClass() or ""] or "Relic"
  for _, s in ipairs({ { "Idol", "Idol" }, { "Relic", RELIC } }) do
    local sl = bySlot[s[1]]
    if sl then
      local r = ranked(D, sl)[1]
      add(o.X, s[1], s[2], r and { id = r.x.id, name = r.x.name, cat = r.x.cat, value = r.v, have = haveOf(mine[tostring(r.x.id)]),
        src = U.SourceOf and U.SourceOf(r.x.id) } or nil)
    end
  end
  for _, e in ipairs(o.X) do table.insert(o.W, e) end
  if not any then return { none = true } end
  o.est = (myClass() ~= "DRUID" and U.SpecEst and U.SpecEst(spec)) and true or nil
  o.score = m.allScore
  return o
end

-- ---------- the view ----------
-- parent, width; opt = { note = English text key, back = function or nil (a Back button at the title line's end) }
-- view:Fill(spec, lang) draws it; lang = "en" / "fr" (the setup page passes its own pick)
-- 16 Dec (next-16dec-suggested-look.md, Geo's OK 00:37; rules.md: existing parts only): every row is the Gear tab's
-- Swap now row (G14: 40 px, 32 px icon, name Medium 13.5 in quality colour, one note line 12 muted, row line) without
-- the gain: "<slot> · <source> · In bags". Clicking it opens Atlas-CFM at the item (as the enchant rows, G12), hover is
-- the game tooltip, Shift + Click the link. Card title + Back on one line (Upgrades header), two columns 7 + 7, then the
-- weapons, Ranged and the relic in the same columns straight after (no line, no gap).
local ROW, GAPX = 40, 24
function U.SuggestView(parent, w, opt)
  opt = opt or {}
  local v = CreateFrame("Frame", nil, parent)
  v:SetWidth(w); v:SetHeight(400)
  -- 16 Dec (Geo: a couple of pixels lower than the Gear tab and Consumables): the title sits where New loot's and the
  -- Consumables title sit (TOPLEFT 0, 0); the rows start where New loot's content starts (title line + 10)
  v.title = U.Text(v, "sc", 17, U.C.fg); v.title:SetPoint("TOPLEFT", 0, 0)
  local TY = (math.ceil(17) + 4) / 2   -- the title's middle, for the Back button
  v.wip = U.Tag(v); v.wip:SetPoint("LEFT", v.title, "RIGHT", 8, 0)
  U.TipOn(v.wip)
  if opt.back then
    v.back = U.Button(v, "sug", "Back", opt.back)
    v.back:SetPoint("RIGHT", v, "TOPRIGHT", 0, -TY)
  end
  -- the setup page keeps its own sentence (its approved mock-up); the Gear tab has none
  local TOP = U.LH.ct + 10
  if opt.note then
    v.note = U.Text(v, "sans", 12.5, U.C.muted); v.note:SetPoint("TOPLEFT", 0, -(U.LH.ct + 4)); v.note:SetWidth(w); v.note:SetJustifyH("LEFT")
    TOP = U.LH.ct + 4 + 18 + 10
  end
  v.top = TOP
  local colW = math.floor((w - GAPX) / 2)
  v.colW = colW
  -- the yellow box for a spec with no list, or the line while the set is worked out
  v.box = CreateFrame("Frame", nil, v); v.box:SetPoint("TOPLEFT", 0, -TOP); v.box:SetWidth(w); v.box:SetHeight(46)
  U.Box(v.box, { r = 8, fill = U.C.wipbg, line = U.C.check })
  v.box.t = U.Text(v.box, "sc", 17, U.C.fg); v.box.t:SetPoint("LEFT", 17, 0)
  v.box.p = U.Tag(v.box); v.box.p:SetPoint("LEFT", v.box.t, "RIGHT", 8, 0)
  v.box:Hide()
  v.rows = {}
  local function open(r) if r.item and U.AtlasOK and U.AtlasOK() then U.OpenAtlas(r.item) end end
  local function row(i)
    if v.rows[i] then return v.rows[i] end
    local r = U.GearItemRow(v, colW, ROW, false)
    -- the whole row is a clickable row (H2: hover fill, pressed); a click opens Atlas-CFM, without it nothing happens.
    -- 16 Dec (Geo: hover turned the row grey): the row itself takes the mouse, so its hover fill (BACKGROUND) stays
    -- under the icon and the texts; nothing is laid over the row
    r:EnableMouse(true)
    U.RowReact(r)
    local up = r:GetScript("OnMouseUp")
    r:SetScript("OnMouseUp", function() local was = this.down; up(); if was then open(r) end end)
    -- the icon, the name and the note line keep their own hover (tooltip, full note) and pass the row's hover and
    -- press on, so the row lights and clicks as one
    local hb = r
    r.hit = r   -- tests
    local function pass(f)
      local en, le = f:GetScript("OnEnter"), f:GetScript("OnLeave")
      f:SetScript("OnEnter", function() hb.over = true; hb:Paint(); if en then en() end end)
      f:SetScript("OnLeave", function() hb.over, hb.down = nil, nil; hb:Paint(); if le then le() end end)
      f:SetScript("OnMouseDown", function() hb.down = true; hb:Paint() end)
    end
    for _, f in ipairs({ r.icon, r.nameLink }) do
      pass(f)
      f:SetScript("OnClick", function()
        hb.down = nil; hb:Paint()
        if IsShiftKeyDown and IsShiftKeyDown() then U.PutLink(r.link) return end
        open(r)
      end)
    end
    if r.subHover then
      pass(r.subHover)
      r.subHover:SetScript("OnMouseUp", function() hb.down = nil; hb:Paint(); if MouseIsOver and MouseIsOver(this) then open(r) end end)
    end
    v.rows[i] = r
    return r
  end
  local function fillRow(r, e, lang, redraw)
    local it = e.item
    r.item, r.link = nil, nil
    r.gain:SetText(""); r.opt:Hide()
    if not it then
      -- a slot with nothing on its list: the slot name and the note, no icon box
      r.icon:Hide(); r.nameLink:Hide()
      r.name:SetText(OG_LIn(lang, e.label)); r.name:SetTextColor(U.hex(U.C.muted))
      r.sub:SetText(OG_LIn(lang, "No items on the gear list yet")); r.subFull = nil
      r.name:ClearAllPoints(); r.name:SetPoint("BOTTOMLEFT", r, "LEFT", 0, 0)
      r:Layout(); r.name:SetWidth(colW); r.sub:SetWidth(colW)
      return
    end
    r.icon:Show(); r.nameLink:Show()
    r.name:ClearAllPoints(); r.name:SetPoint("BOTTOMLEFT", r.icon, "RIGHT", 10, 0)
    local info = M.Info(it.id)
    local name = info.name or it.name
    if not name and U.ItemFacts then local f = U.ItemFacts(it.id); name = f and f.name end
    if not info.tex or not info.name then U.AskItem(it.id, redraw) end
    r.item = { id = it.id, name = name }
    r.link = "item:" .. it.id .. ":0:0:0"
    r.icon:SetIcon(info.tex, info.q)
    r.name:SetText(name or OG_LIn(lang, "Item %s", it.id))
    r.name:SetTextColor(U.hex(info.q and U.QUALITY[info.q] or U.C.fg))
    -- "<slot> · <source> · In bags": the Upgrades source (G21), the Swap now "In bags" word
    local parts = { OG_LIn(lang, e.label) }
    local src = it.src or PLACE[lang == "fr" and "fr" or "en"][it.cat or ""]
    if src and src ~= "" then table.insert(parts, src) end
    if it.have then table.insert(parts, OG_LIn(lang, it.have)) end
    local t = table.concat(parts, " · ")
    r.sub:SetText(t); r.subFull = t
    r:Layout()
  end
  function v:Fill(spec, lang)
    lang = lang or (OG_Lang and OG_Lang()) or "en"
    self.spec, self.lang = spec, lang
    self.title:SetText(OG_LIn(lang, "Suggested gear"))
    if self.back then self.back:SetLabel(OG_LIn(lang, "Back (button)")) end
    if self.note then self.note:SetText(OG_LIn(lang, opt.note)) end
    local S = U.SuggestFor(spec)
    self.data = S
    for _, r in ipairs(self.rows) do r:Hide() end
    if not S then self.wip:Hide(); self.box:Hide(); return end
    local hover = { OG_LIn(lang, "WIP"), OG_LIn(lang, "Values for this spec are still estimated.") }
    if S.est then self.wip:Set("wipsoft", "WIP"); self.wip.tipT = hover; self.wip:Show() else self.wip:Hide() end
    if S.busy or S.failed then
      self.wip:Hide()
      self.box.t:SetText(OG_LIn(lang, S.failed and "Gear couldn't load. Type /og report." or "Working out the best set…")); self.box.p:Hide(); self.box:Show()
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
    for i, e in ipairs(S.L) do put(e, 0, self.top + (i - 1) * ROW) end
    for i, e in ipairs(S.R) do put(e, colW + GAPX, self.top + (i - 1) * ROW) end
    -- the weapon set, Ranged and the relic straight after, two to a line in the same columns
    local wy = self.top + math.max(table.getn(S.L), table.getn(S.R)) * ROW
    for i, e in ipairs(S.W) do
      put(e, math.mod(i - 1, 2) * (colW + GAPX), wy + math.floor((i - 1) / 2) * ROW)
    end
    self:SetHeight(wy + math.ceil(table.getn(S.W) / 2) * ROW)
  end
  return v
end
