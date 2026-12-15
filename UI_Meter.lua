-- OctoGear live meter window (7.0 test, O47). 10 Dec (Geo): no tab, a small window that shows while you fight,
-- like ShaguDPS, GreedMeter and Caw (own code). Your group and pets; players nearby with the Settings switch.
-- Head: mode ▾ (Damage, Healing) · segment ▾ (Current, Overall) · chat icon · person icon · ×. Foot: fight · time · Clear.
-- Geo 10 Dec: only damage and healing live; interrupts and dispels stay in the log (Fights) for now.
-- Opens by itself when a fight starts in a group, dungeon, raid, battleground or on a world boss (Geo, 10 Dec).
-- Rows: class-colour bars, total · per second · share. Hover a bar for the top spells; click it for the Fights tab.
local U = OG_UI
local M = OG_Meter
if not (U and U.Box and M) then return end
local W, PAD, MAXROWS = 280, 6, 14
-- 6.2.2 (Geo 15 Dec): the window can be resized by dragging its edges and corners. Width 260-520 px (the bars and
-- names stretch); height picks the rows shown (3-14, the same number as Rows shown in Settings). Saved per character.
local MINW, MAXW = 260, 520
M.MINW, M.MAXW = MINW, MAXW

-- 6.2.2: drag-to-resize for the meter and threat windows. Invisible 5 px bands on the edges and 9 px corners call
-- the game's own StartSizing; a small dot grip shows the bottom-right corner. o.sides: the edges and corners to use,
-- each { point, sizing point } (the threat window turns its corners into width-only sizing). o.onSize(w, h) while
-- dragging, o.onStop() after.
local EDGE, CORNER = 5, 9
local SIDES = {
  TOP = { "TOPLEFT", CORNER, 0, "TOPRIGHT", -CORNER, 0, nil, EDGE }, BOTTOM = { "BOTTOMLEFT", CORNER, 0, "BOTTOMRIGHT", -CORNER, 0, nil, EDGE },
  LEFT = { "TOPLEFT", 0, -CORNER, "BOTTOMLEFT", 0, CORNER, EDGE, nil }, RIGHT = { "TOPRIGHT", 0, -CORNER, "BOTTOMRIGHT", 0, CORNER, EDGE, nil },
  TOPLEFT = { "TOPLEFT", 0, 0, nil, 0, 0, CORNER, CORNER }, TOPRIGHT = { "TOPRIGHT", 0, 0, nil, 0, 0, CORNER, CORNER },
  BOTTOMLEFT = { "BOTTOMLEFT", 0, 0, nil, 0, 0, CORNER, CORNER }, BOTTOMRIGHT = { "BOTTOMRIGHT", 0, 0, nil, 0, 0, CORNER, CORNER },
}
function U.Resizer(win, o)
  if not (win.SetResizable and win.StartSizing) then return end
  win:SetResizable(true)
  if win.SetMinResize then win:SetMinResize(o.minW, o.minH or 40) end
  if win.SetMaxResize then win:SetMaxResize(o.maxW, o.maxH or 2000) end
  win.edges = {}
  for _, s in ipairs(o.sides) do
    local d, how = SIDES[s[1]], s[2]
    local e = CreateFrame("Frame", nil, win)
    e:SetFrameLevel(win:GetFrameLevel() + 30)
    e:SetPoint(d[1], win, d[1], d[2], d[3])
    if d[4] then e:SetPoint(d[4], win, d[4], d[5], d[6]) end
    if d[7] then e:SetWidth(d[7]) end
    if d[8] then e:SetHeight(d[8]) end
    e:EnableMouse(true)
    e:SetScript("OnMouseDown", function()
      if arg1 ~= "LeftButton" then return end
      win.sizing = true; win:StartSizing(how)
    end)
    e:SetScript("OnMouseUp", function()
      if not win.sizing then return end
      win:StopMovingOrSizing(); win.sizing = false
      if o.onStop then o.onStop() end
    end)
    win.edges[s[1]] = e
  end
  -- the grip: three small dots in the bottom-right corner (muted)
  local g = win.edges.BOTTOMRIGHT
  if g then
    for _, xy in ipairs({ { -2, 2 }, { -5, 2 }, { -2, 5 } }) do
      local d = U.Rect(g, "OVERLAY", U.C.muted); d:SetWidth(2); d:SetHeight(2)
      d:SetPoint("BOTTOMRIGHT", g, "BOTTOMRIGHT", xy[1], xy[2])
    end
  end
  win:SetScript("OnSizeChanged", function() if win.sizing and o.onSize then o.onSize(win:GetWidth(), win:GetHeight()) end end)
end
local MODES = { "dmg", "heal" }
-- Settings (Geo 11 Dec: wired, so the preview and the window always agree): Rows shown 5/8/10 or your own 3-14
-- (10 by default), Bar height 16-24 px
M.ROWS_MIN, M.ROWS_MAX = 3, MAXROWS
function M.Rows() return (M.DB and M.DB().rows) or 10 end
function M.BarH() return (M.DB and M.DB().bar) or 20 end
-- the window's height at its row count (the Threat window's default sits 8 px above it, Geo 11 Dec)
function M.Height() return PAD + 26 + 4 + M.Rows() * (M.BarH() + 2) + 6 + 1 + 5 + 22 + PAD end
local MODE_NAME = { dmg = "Damage", heal = "Healing" }
local V = M.view
local win, rows, off = nil, {}, 0
local byCombat = false   -- shown by the start of a fight (hides when it ends) or by you (stays)

local DIR = U.DIR or "Interface\\AddOns\\OctoGear\\"

-- an icon button (chat, person): 24 px box, a 14 px white icon tinted muted or on (purple)
local function iconBtn(parent, tex, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetWidth(24); b:SetHeight(24)
  b.bx = U.Box(b, { r = 6, fill = U.C.bg, line = U.C.line })
  b.ic = b:CreateTexture(nil, "OVERLAY")
  b.ic:SetWidth(14); b.ic:SetHeight(14); b.ic:SetPoint("CENTER", b, "CENTER", 0, 0)
  b.ic:SetTexture(DIR .. "tex\\" .. tex .. ".tga")
  b:SetScript("OnClick", function() onClick(this) end)
  b:SetScript("OnEnter", function() if this.tipT then U.TipRows(this, this.tipT) end end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  function b:SetOn(on) self.ic:SetVertexColor(U.hex(on and U.C.epic or U.C.muted)) end
  b:SetOn(false)
  return b
end

-- the meter's own small drop-down list (OctoGear's list lives in the main window, which may be closed)
local drop
local function dropList(anchor, items, pick)
  if drop and drop:IsShown() and drop.anchor == anchor then drop:Hide(); return end
  if not drop then
    drop = CreateFrame("Frame", nil, win)
    drop:SetFrameLevel(win:GetFrameLevel() + 20)
    U.Box(drop, { r = 6, fill = U.C.panel, line = U.C.line })
    drop:EnableMouse(true)
    drop.rows = {}
  end
  drop.anchor = anchor
  local wmax = 110
  for i, it in ipairs(items) do
    local r = drop.rows[i]
    if not r then
      r = CreateFrame("Button", nil, drop)
      r:SetHeight(22)
      r.hl = U.Rect(r, "BACKGROUND", U.C.bg); r.hl:SetAllPoints(r); r.hl:Hide()
      r.fs = U.Text(r, "sans", 12.5, U.C.fg); r.fs:SetPoint("LEFT", r, "LEFT", 8, U.DY(r.fs))
      r:SetScript("OnEnter", function() this.hl:Show() end)
      r:SetScript("OnLeave", function() this.hl:Hide() end)
      r:SetPoint("TOPLEFT", drop, "TOPLEFT", 4, -4 - (i - 1) * 22)
      drop.rows[i] = r
    end
    r.fs:SetText(it[1]); r.fs:SetTextColor(U.hex(it[4] and U.C.muted or (it[3] and U.C.epic or U.C.fg)))
    local v, offItem = it[2], it[4]
    r:SetScript("OnClick", function() if offItem then return end drop:Hide(); pick(v) end)
    r:SetScript("OnEnter", function() if not offItem then this.hl:Show() end end)
    wmax = math.max(wmax, U.BoxW(r.fs, it[1], 8) + 8)
    r:Show()
  end
  for i = table.getn(items) + 1, table.getn(drop.rows) do drop.rows[i]:Hide() end
  for i = 1, table.getn(items) do drop.rows[i]:SetWidth(wmax) end
  drop:SetWidth(wmax + 8); drop:SetHeight(table.getn(items) * 22 + 8)
  drop:ClearAllPoints(); drop:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -2)
  drop:Show()
end
M.DropShown = function() return drop and drop:IsShown() end

local function short(n)
  if n >= 1000000 then return string.format("%.1fm", n / 1000000) end
  if n >= 1000 then return string.format("%.1fk", n / 1000) end
  return tostring(math.floor(n + 0.5))
end
local function fight() if V.seg == "all" then return M.all end return M.cur or M.fights[1] end
local function me() return UnitName("player") end

-- a small boxed word button in the head
local function box(parent, onClick, arrow)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(24)
  b.bx = U.Box(b, { r = 6, fill = U.C.bg, line = U.C.line })
  b.fs = U.Text(b, "sans", 12.5, U.C.fg)
  if arrow then
    b.fs:SetPoint("LEFT", b, "LEFT", 8, U.DY(b.fs))
    b.ar = b:CreateTexture(nil, "OVERLAY"); b.ar:SetWidth(8); b.ar:SetHeight(8)
    b.ar:SetTexture(DIR .. "tex\\arrow.tga"); b.ar:SetVertexColor(U.hex(U.C.fg))
    b.ar:SetPoint("LEFT", b.fs, "RIGHT", 5, -1)
  else b.fs:SetPoint("CENTER", b, "CENTER", 0, U.DY(b.fs)) end
  b:SetScript("OnClick", function() onClick(this, arg1) end)
  function b:Set(text, on)
    self.fs:SetText(text); self:SetWidth(U.BoxW(self.fs, text, 8) + (self.ar and 13 or 0))
    self.fs:SetTextColor(U.hex(on and U.C.fg or U.C.muted))
  end
  return b
end

-- Geo 11 Dec: numbers in fixed columns. The values are padded with spaces and drawn in the mono font (every sign
-- the same width), right-aligned, so each column lines up whatever the number of digits.
local function pad(t, n) t = tostring(t); return string.rep(" ", math.max(0, n - string.len(t))) .. t end
-- the tooltip's right-hand texts we switched to mono, and their own fonts, put back when the tooltip goes
local tipFonts = {}
local function tipRestore()
  for fs, f in pairs(tipFonts) do fs:SetFont(f[1], f[2], f[3]) end
  tipFonts = {}
end
local function tipHide() GameTooltip:Hide(); tipRestore() end
local function tip(r)
  local f = fight()
  local p = f and r.key and f.players[r.key]
  if not p or not GameTooltip.AddLine then return end
  local heal = V.mode == "heal"
  local list, tot = {}, heal and p.heal or p.dmg
  for sp, s in pairs(heal and p.hs or p.sp) do table.insert(list, { sp, s.a }) end
  table.sort(list, function(a, b) return a[2] > b[2] end)
  GameTooltip:SetOwner(r, "ANCHOR_LEFT")
  GameTooltip:SetText(r.key, U.hex(U.CLASS[p.class or ""] or U.C.fg))
  GameTooltip:AddLine(OG_L(MODE_NAME[V.mode]) .. " " .. M.comma(tot) .. " · " .. M.comma(tot / M.Dur(f)) .. "/s", 0.6, 0.63, 0.71)
  local n, nw, want = math.min(6, table.getn(list)), 0, {}
  for i = 1, n do nw = math.max(nw, string.len(M.comma(list[i][2]))) end
  for i = 1, n do
    local x = list[i]
    local right = pad(M.comma(x[2]), nw) .. "  " .. pad(math.floor(x[2] * 100 / math.max(1, tot) + 0.5) .. "%", 4)
    want[right] = true
    if GameTooltip.AddDoubleLine then
      GameTooltip:AddDoubleLine(x[1], right, 0.9, 0.91, 0.95, 0.9, 0.91, 0.95)
    end
  end
  GameTooltip:AddLine(OG_L("Click: open Fights."), 0.6, 0.63, 0.71)
  GameTooltip:Show()
  -- the spell lines' right-hand texts in mono (found by their text: another add-on may add lines, like a guild line)
  tipRestore()
  for i = 1, (GameTooltip.NumLines and GameTooltip:NumLines() or 0) do
    local fs = getglobal("GameTooltipTextRight" .. i)
    if fs and fs.GetText and want[fs:GetText() or ""] and fs.GetFont then
      local a, b, c = fs:GetFont()
      if a then tipFonts[fs] = { a, b, c }; fs:SetFont(U.FONT.mono, 11) end
    end
  end
  if next(tipFonts) then GameTooltip:Show() end   -- again, so the tooltip takes the mono texts' width
end

-- the window's parts on frame w (the real window, or the Settings preview: Geo 11 Dec, one code for both)
local function make(w)
  U.Box(w, { r = 8, fill = U.C.panel, line = U.C.line })
  w.mode = box(w, function(b)
    local items = {}
    for _, m in ipairs(MODES) do table.insert(items, { OG_L(MODE_NAME[m]), m, m == V.mode }) end
    dropList(b, items, function(v) V.mode = v; off = 0; M.Redraw() end)
  end, true)
  w.mode:SetPoint("TOPLEFT", PAD, -PAD)
  w.seg = box(w, function(b)
    dropList(b, { { OG_L("Current"), "cur", V.seg == "cur" }, { OG_L("Overall"), "all", V.seg == "all" } },
      function(v) V.seg = v; off = 0; M.Redraw() end)
  end, true)
  w.seg:SetPoint("LEFT", w.mode, "RIGHT", 4, 0)
  w.x = box(w, function() win:Hide(); byCombat = false end)
  w.x:SetPoint("TOPRIGHT", -PAD, -PAD); w.x:Set("×", false)
  -- who: the whole raid or party (default), your raid group (in a raid), or only you (Geo, 10 Dec)
  w.me = iconBtn(w, "person", function(b)
    local items = { { OG_L("Everyone"), "all", V.who == "all" } }
    -- My group is always listed; outside a raid it is grey (a party is already your group)
    table.insert(items, { OG_L("My group"), "sub", V.who == "sub", not M.InRaid() })
    table.insert(items, { OG_L("Only me"), "me", V.who == "me" })
    dropList(b, items, function(v) V.who = v; off = 0; M.Redraw() end)
  end)
  w.me:SetPoint("RIGHT", w.x, "LEFT", -4, 0)
  w.me.tipT = { OG_L("Who"), OG_L("Everyone, your raid group, or only you.") }
  w.post = iconBtn(w, "chat", function()
    local f = fight()
    if not f then return end
    M.Post(f, V.mode == "heal" and "heal" or "dmg", (IsShiftKeyDown and IsShiftKeyDown()) and nil or "group")
  end)
  w.post:SetPoint("RIGHT", w.me, "LEFT", -4, 0)
  w.post.tipT = { OG_L("Post to chat"), OG_L("Raid or party. Shift-click: only your own chat.") }
  w.rows = {}
  for i = 1, MAXROWS do
    local r = CreateFrame("Button", nil, w)
    r:SetWidth((w.ogW or W) - 2 * PAD)
    local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
    r.bar = U.Rect(r, "BORDER", U.C.fg, 0.45); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
    r.sel = U.Box(r, { r = 3, line = U.C.epic })
    r.l = U.Text(r, "sansB", 12.5, U.C.fg); r.l:SetPoint("LEFT", r, "LEFT", 6, U.DY(r.l))
    r.v = U.Text(r, "mono", 11, U.C.fg); r.v:SetPoint("RIGHT", r, "RIGHT", -6, U.DY(r.v))
    if r.l.SetShadowOffset then r.l:SetShadowOffset(1, -1); r.v:SetShadowOffset(1, -1) end
    r:SetScript("OnEnter", function() tip(this) end)
    r:SetScript("OnLeave", function() tipHide() end)
    r:SetScript("OnClick", function() tipRestore(); if OG_OpenWindow then OG_OpenWindow("fights") end end)
    r:EnableMouseWheel(true)
    r:SetScript("OnMouseWheel", function() off = math.max(0, off - arg1); M.Redraw() end)
    w.rows[i] = r
  end
  -- a 1 px line between the bars and the bottom row (Geo, 10 Dec)
  w.hr = U.Rect(w, "ARTWORK", U.C.line); w.hr:SetHeight(1)
  w.hr:SetPoint("BOTTOMLEFT", w, "BOTTOMLEFT", PAD, PAD + 22 + 5); w.hr:SetPoint("BOTTOMRIGHT", w, "BOTTOMRIGHT", -PAD, PAD + 22 + 5)
  -- Clear on its own at the bottom right, like other meters (Geo, 10 Dec)
  w.clear = box(w, function() M.Reset(); off = 0; M.Redraw() end)
  w.clear:SetHeight(22); w.clear:SetPoint("BOTTOMRIGHT", -PAD, PAD); w.clear:Set(OG_L("Clear"), true)
  w.clear:SetScript("OnEnter", function() U.TipRows(this, { OG_L("Clear"), OG_L("Empties Current and Overall.") }) end)
  w.clear:SetScript("OnLeave", function() GameTooltip:Hide() end)
  w.time = U.Text(w, "mono", 11, U.C.muted); w.time:SetPoint("RIGHT", w.clear, "LEFT", -8, 0)
  w.foot = U.Text(w, "sans", 11.5, U.C.muted); w.foot:SetPoint("LEFT", w, "BOTTOMLEFT", PAD + 2, PAD + 11); w.foot:SetWidth((w.ogW or W) - 120); w.foot:SetJustifyH("LEFT")
end
-- 6.2.2: the window's width (resizing): the rows, their bars (row() reads w.ogW) and the foot follow
local function setW(w, x)
  x = math.floor(math.max(MINW, math.min(MAXW, x or W)) + 0.5)
  w.ogW = x; w:SetWidth(x)
  for _, r in ipairs(w.rows) do r:SetWidth(x - 2 * PAD) end
  w.foot:SetWidth(x - 120)
end
-- the space around the rows (head, gaps, foot)
local CHROME = PAD + 26 + 4 + 6 + 1 + 5 + 22 + PAD
-- rows shown and bar height from Settings: places the rows and sets the window's height
local function relayout(w)
  local n, rh = M.Rows(), M.BarH()
  for i, r in ipairs(w.rows) do
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD, -(PAD + 26 + 4) - (i - 1) * (rh + 2)); r:SetHeight(rh)
    if i > n then r:Hide() end
  end
  -- while you drag an edge the window keeps the height you drag to; it snaps to whole rows when you let go
  if not w.sizing then w:SetHeight(M.Height()) end
end

local function build()
  win = CreateFrame("Frame", "OctoGear_Meter", UIParent)
  win:SetWidth(W); win:SetHeight(M.Height())
  win:SetFrameStrata("MEDIUM")
  make(win)
  setW(win, M.DB().w or W)
  rows = win.rows
  local pos = M.DB().pos
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -24, 220) end
  win:EnableMouse(true)
  if win.SetMovable then win:SetMovable(true); win:RegisterForDrag("LeftButton") end
  win:SetScript("OnDragStart", function() this:StartMoving() end)
  win:SetScript("OnDragStop", function()
    this:StopMovingOrSizing()
    local p, _, _, x, y = this:GetPoint(1)
    M.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  win:EnableMouseWheel(true)
  win:SetScript("OnMouseWheel", function() off = math.max(0, off - arg1); M.Redraw() end)
  -- 6.2.2: resize from every edge and corner. The height picks the rows (the same setting as Rows shown).
  U.Resizer(win, {
    sides = { { "TOP", "TOP" }, { "BOTTOM", "BOTTOM" }, { "LEFT", "LEFT" }, { "RIGHT", "RIGHT" },
      { "TOPLEFT", "TOPLEFT" }, { "TOPRIGHT", "TOPRIGHT" }, { "BOTTOMLEFT", "BOTTOMLEFT" }, { "BOTTOMRIGHT", "BOTTOMRIGHT" } },
    minW = MINW, maxW = MAXW,
    minH = CHROME + M.ROWS_MIN * (16 + 2), maxH = CHROME + M.ROWS_MAX * (24 + 2),
    onSize = function(wd, h) M.SizeTo(wd, h) end,
    onStop = function()
      relayout(win)
      local p, _, _, x, y = win:GetPoint(1)
      M.DB().pos = { p or "CENTER", x or 0, y or 0 }
      if U.RefreshSettings then pcall(U.RefreshSettings) end
    end,
  })
  relayout(win)
  win:Hide()
end

-- the window size from a drag: the width as dragged, the rows that fit the height (saved like Rows shown)
function M.SizeTo(wd, h)
  if not win then return end
  setW(win, wd)
  M.DB().w = (win.ogW ~= W) and win.ogW or nil
  local n = math.floor((h - CHROME) / (M.BarH() + 2) + 0.5)
  n = math.max(M.ROWS_MIN, math.min(M.ROWS_MAX, n))
  if n ~= M.Rows() then M.DB().rows = (n ~= 10) and n or nil end
  M.Redraw()
end
M.Win = function() return win end   -- for the tests

local function row(r, left, right, col, frac, mine)
  r.l:SetText(left); r.v:SetText(right or "")
  local rw = (r:GetParent().ogW or W) - 2 * PAD
  if frac and frac > 0 then r.bar:SetVertexColor(U.hex(col or U.C.fg)); r.bar:SetWidth(math.max(1, frac * rw)); r.bar:Show() else r.bar:Hide() end
  if r.sel.edgeFrame then if mine then r.sel.edgeFrame:Show() else r.sel.edgeFrame:Hide() end end
  r:Show()
end

local SHOW = {}
function M.Redraw()
  if not win or not win:IsShown() then return end
  relayout(win)
  win.mode:Set(OG_L(MODE_NAME[V.mode]), true)
  win.seg:Set(V.seg == "all" and OG_L("Overall") or OG_L("Current"), true)
  if V.who == "sub" and not M.InRaid() then V.who = "all" end
  win.me:SetOn(V.who ~= "all")
  for _, r in ipairs(rows) do r:Hide(); r.key = nil end
  local f = fight()
  win.time:SetText(f and M.clock(M.Dur(f)) or "")
  if not f then win.foot:SetText(OG_L("No fight yet.")); return end
  local name = f.name
  if f.overall then name = OG_L("Overall")
  elseif f == M.cur then
    local bv = 0
    for n, v in pairs(f.foes) do if v > bv then name, bv = n, v end end
    name = name or OG_L("Current fight")
  end
  win.foot:SetText(name or "")
  local mine = me()
  do
    local list, d, total = M.Ranked(f, V.mode), M.Dur(f), M.Total(f, V.mode)
    local top = list[1] and list[1].v or 1
    local show = list
    -- the place shown is the place in the whole raid
    if V.who ~= "all" then
      show = SHOW   -- 12 Dec (speed): one table, emptied and filled again
      for k = table.getn(show), 1, -1 do show[k] = nil end
      table.setn(show, 0)
      local sg = M.SubOf(mine)
      for i, x in ipairs(list) do
        if x.name == mine or (V.who == "sub" and sg and M.SubOf(x.name) == sg) then x.rank = i; table.insert(show, x) end
      end
      if V.who == "me" then
        local mx = show[1]
        win.foot:SetText(mx and OG_L("You are #%s of %s", mx.rank, table.getn(list)) or OG_L("Nothing from you yet."))
      else win.foot:SetText(OG_L("Group %s", sg or "?") .. " · " .. (win.foot:GetText() or "")) end
    end
    off = math.min(off, math.max(0, table.getn(show) - M.Rows()))
    for i = 1, M.Rows() do
      local r, x = rows[i], show[i + off]
      if x then
        local rank = x.rank or (i + off)
        row(r, rank .. ". " .. x.name,
          pad(short(x.v), 6) .. " " .. pad(M.comma(x.v / d), 5) .. " " .. pad(math.floor(x.v * 100 / math.max(1, total) + 0.5) .. "%", 4),
          U.CLASS[(x.p and x.p.class) or M.ClassOf(x.name) or ""] or U.C.gone, x.v / top, x.name == mine)
        r.key = x.name
      end
    end
  end
  for _, r in ipairs(rows) do r.l:SetTextColor(U.hex(U.C.fg)) end
end

-- the Settings preview (Geo 11 Dec): a second meter window made by make() and painted by row(), with a sample
-- fight, at the rows and bar height Settings holds now. Its buttons do nothing. p:Refresh() after a change.
local SAMPLE = {
  { "Geomaster", "DRUID", 18240 }, { "Thalyssra", "HUNTER", 14770 }, { "Neiol", "HUNTER", 11680 },
  { "Moonfire", "MAGE", 9480 }, { "Sheinna", "ROGUE", 8310 }, { "Jeanotsecour", "WARLOCK", 7020 },
  { "Evoyo", "HUNTER", 5900 }, { "Tankadin", "PALADIN", 4210 }, { "Dhorian", "PALADIN", 2380 }, { "Brakk", "WARRIOR", 1650 },
  { "Lyra", "PRIEST", 1210 }, { "Torvald", "SHAMAN", 980 }, { "Kessa", "ROGUE", 760 }, { "Orin", "WARLOCK", 540 },
}
function M.Preview(parent)
  local p = CreateFrame("Frame", nil, parent); p:SetWidth(W)
  make(p)
  for _, b in ipairs({ p.mode, p.seg, p.x, p.me, p.post, p.clear }) do b:EnableMouse(false) end
  for _, r in ipairs(p.rows) do r:EnableMouse(false); if r.EnableMouseWheel then r:EnableMouseWheel(false) end end
  p.mode:Set(OG_L("Damage"), true); p.seg:Set(OG_L("Current"), true); p.me:SetOn(false)
  p.foot:SetText("Ragnaros"); p.time:SetText(M.clock and M.clock(45) or "0:45")
  function p:Refresh()
    relayout(p)
    local top, total = SAMPLE[1][3], 0
    for _, x in ipairs(SAMPLE) do total = total + x[3] end
    for i = 1, M.Rows() do
      local x = SAMPLE[i] or SAMPLE[table.getn(SAMPLE)]
      row(p.rows[i], i .. ". " .. x[1], pad(short(x[3]), 6) .. " " .. pad(M.comma(x[3] / 45), 5) .. " " .. pad(math.floor(x[3] * 100 / total + 0.5) .. "%", 4),
        U.CLASS[x[2]] or U.C.gone, x[3] / top, i == 1)
      p.rows[i].l:SetTextColor(U.hex(U.C.fg))
    end
  end
  p:Refresh()
  return p
end

function M.Show(fromCombat)
  if not OG_Switch.On("meter") then return end
  if not win then build() end
  if not win:IsShown() then byCombat = fromCombat and true or false end
  win:Show(); M.Redraw()
end
function M.Toggle()
  if win and win:IsShown() then win:Hide(); byCombat = false
  elseif OG_Switch.Check("meter") then M.Show(false) end
end
OG_Switch.OnSwitch("meter", function(on) if not on and win then win:Hide(); byCombat = false end end)
OG_MeterToggle = function() M.Toggle() end   -- the Fights tab button (if Geo wants one)
function M.Shown() return win and win:IsShown() end

-- only in combat (Geo, 10 Dec): it shows when a fight starts and hides when it ends, unless you opened it yourself.
-- By itself only in group content: a party or raid, a dungeon, raid or battleground, or a world boss. Solo (a dummy,
-- questing) it stays hidden; /og meter or the Fights tab opens it.
local function groupContent()
  if (GetNumRaidMembers and GetNumRaidMembers() > 0) or (GetNumPartyMembers and GetNumPartyMembers() > 0) then return true end
  local ok, inside = pcall(function() if IsInInstance then return IsInInstance() end end)
  if ok and inside then return true end
  if UnitExists and UnitExists("target") then
    if UnitClassification and UnitClassification("target") == "worldboss" then return true end
    if M.IsBoss(UnitName("target")) then return true end
  end
  return false
end
M.GroupContent = groupContent
M.OnCombat = function() if M.DB().auto ~= false and groupContent() then M.Show(true) end end
M.OnNewFight = function()
  if win and win:IsShown() then
    if byCombat then win:Hide() else M.Redraw() end
  end
end
M.OnTick = function() if win and win:IsShown() then M.Redraw() end end
