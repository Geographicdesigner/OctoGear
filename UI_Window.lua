-- OctoGear 6.0: the window OctoGear_Window (design export §6). Fixed 1160 x 700 px, never scrolls, movable by the
-- title bar, position saved per character, Esc closes, strata DIALOG. Stack: title bar 36 · header 80 · tabs 34 · body.
-- Tabs register themselves with OG_UI.AddTab(key, label, build, refresh); this file only draws the frame around them.
-- Nothing heavy runs in combat: a window open when combat starts stays as it is and refreshes after combat.

local U = OG_UI
local W, H = 1160, 700
local TITLE, HEAD, TABS = 36, 80, 34

local win = CreateFrame("Frame", "OctoGear_Window", UIParent)
U.win = win
win:SetWidth(W); win:SetHeight(H)
win:SetFrameStrata("DIALOG")
win:SetToplevel(true)
win:EnableMouse(true)
win:SetMovable(true)
win:SetClampedToScreen(true)
win:Hide()
table.insert(UISpecialFrames, "OctoGear_Window")
U.Box(win, { r = 8, fill = U.C.bg, fillA = 0.97 })
-- the 1 px border sits on its own frame above every child, so the title bar never covers it
local edge = CreateFrame("Frame", nil, win)
edge:SetAllPoints(win)
edge:SetFrameLevel(win:GetFrameLevel() + 20)
local edgeBox = U.Box(edge, { r = 8, line = U.C.line })

-- ---------- title bar (36) ----------
local tb = CreateFrame("Frame", nil, win)
tb:SetPoint("TOPLEFT", 0, 0); tb:SetPoint("TOPRIGHT", 0, 0); tb:SetHeight(TITLE + 1)
U.Box(tb, { r = 8, top = true, fill = U.C.panel })
U.HLine(tb, TITLE, U.C.line)
tb:EnableMouse(true)
tb:RegisterForDrag("LeftButton")
tb:SetScript("OnDragStart", function() win:StartMoving() end)
tb:SetScript("OnDragStop", function() win:StopMovingOrSizing(); U.SnapWin(); U.SavePos() end)
local title = U.Text(tb, "sc", 17, U.C.fg)
title:SetPoint("LEFT", 21, 0)
title:SetText("OctoGear")
local close = CreateFrame("Button", nil, tb)
close:SetWidth(24); close:SetHeight(24)
close:SetPoint("RIGHT", -11, 0)
close.box = U.Box(close, { r = 6, fill = U.C.bg, line = U.C.line })
close.fs = U.Text(close, "sans", 14, U.C.muted); close.fs:SetText("×")
U.Moves(close, close.fs, "CENTER", close, "CENTER", 0, 1)
U.React(close, U.LOOK.close)
U.OnClick(close, function() win:Hide() end)
-- 7.0 test (O47, Geo 10 Dec, option A): Live meter sits in the top bar, left of ×, on every tab
-- (it left the Fights title row; the meter still opens by itself in group content)
-- Geo 11 Dec: all three mini windows, in the Settings order (Meter, Threat, Dots; named OGMeter, OGThreat, OGDot before 11 Dec), each opens or closes its own.
-- U.liveBtn is the leftmost (the "In combat" tag sits left of it).
local dotBtn = U.Button(tb, "small", "Dots", function() if OG_Dot and OG_Dot.Toggle then OG_Dot.Toggle() end end)
dotBtn:SetPoint("RIGHT", close, "LEFT", -8, 0)
local thrBtn = U.Button(tb, "small", "Threat", function() if OG_ThreatToggle then OG_ThreatToggle() end end)
thrBtn:SetPoint("RIGHT", dotBtn, "LEFT", -6, 0)
local live = U.Button(tb, "small", "Meter", function() if OG_MeterToggle then OG_MeterToggle() end end)
live:SetPoint("RIGHT", thrBtn, "LEFT", -6, 0)
U.liveBtn = live
-- 6.1.8 (O39, FIX FIRST 1): "Updating gear… 42%" while a Gear build runs, small grey text right after the title,
-- on every tab; gone when the build is done
local busy = U.Text(tb, "sans", 12, U.C.muted)
busy:SetPoint("LEFT", title, "RIGHT", 12, 0)
busy:SetJustifyH("LEFT")
U.busyFs = busy
function U.SetUpdating(on, pct) busy:SetText(on and OG_L("Updating gear… %d%%", pct or 0) or "") end
if U.GearBusy then U.SetUpdating(U.GearBusy(), U.GearPct and U.GearPct()) end
-- 6.1.9 (Geo, 10 Dec): in combat the window's outline turns red and an "In combat" tag sits left of the close button
-- (the red of a death mark, U.C.pvp); both go back when the fight ends. Opening the window in combat also says so in
-- chat, once per fight.
local fightTag = U.Tag(tb)
-- with the meter build's Live meter button left of × (U.liveBtn), the tag sits left of that button instead
if U.liveBtn then fightTag:SetPoint("RIGHT", U.liveBtn, "LEFT", -8, 0) else fightTag:SetPoint("RIGHT", close, "LEFT", -10, 0) end
fightTag:Hide()
local saidThisFight
-- Geo 11 Dec: much redder in combat: a strong red, 2 px (a second ring 1 px inside the first)
local COMBAT_RED = U.C.combat   -- ff2d2d, shared with the "In combat" tag
local edge2 = CreateFrame("Frame", nil, win)
edge2:SetPoint("TOPLEFT", win, "TOPLEFT", 1, -1); edge2:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -1, 1)
edge2:SetFrameLevel(win:GetFrameLevel() + 20)
U.Box(edge2, { r = 8, line = COMBAT_RED })
edge2:Hide()
function U.SetCombatLook(on)
  edgeBox:SetLine(on and COMBAT_RED or U.C.line)
  if on then edge2:Show() else edge2:Hide() end
  if on then fightTag:Set("combat", OG_L("In combat")); fightTag:Show() else fightTag:Hide() end
end
function U.CombatLookOn() return fightTag:IsShown() and true or false end
local function sayCombat()
  if saidThisFight or not DEFAULT_CHAT_FRAME then return end
  saidThisFight = true
  DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("In combat: Gear and Fights wait until the fight ends."))
end

-- ---------- header (80) ----------
local hd = CreateFrame("Frame", nil, win)
hd:SetPoint("TOPLEFT", 0, -(TITLE + 1)); hd:SetPoint("TOPRIGHT", 0, -(TITLE + 1)); hd:SetHeight(HEAD)
local port = CreateFrame("Frame", nil, hd)
port:SetWidth(48); port:SetHeight(48)
port:SetPoint("TOPLEFT", 21, -16)
-- 6.0.2 (addendum 5 §7.2): the orange border was cut on the right and bottom. The portrait sits 1 px inside the
-- frame, and the border is drawn on its own frame above it, 1 px outside the portrait, so all four sides show.
U.Box(port, { r = 8, fill = U.C.panel })
local portTex = port:CreateTexture(nil, "ARTWORK")
portTex:SetPoint("TOPLEFT", 1, -1); portTex:SetPoint("BOTTOMRIGHT", -1, 1)
local portRing = CreateFrame("Frame", nil, port)
portRing:SetPoint("TOPLEFT", portTex, "TOPLEFT", -1, 1); portRing:SetPoint("BOTTOMRIGHT", portTex, "BOTTOMRIGHT", 1, -1)
portRing:SetFrameLevel(port:GetFrameLevel() + 2)
local portBox = U.Box(portRing, { r = 8, line = U.classHex() })
U.portRing, U.portTex = portRing, portTex
local nameFs = U.Text(hd, "sc", 22, U.classHex())
nameFs:SetPoint("TOPLEFT", port, "TOPRIGHT", 14, -1)
local specBtn = U.Button(hd, "button", "—", function() U.SpecMenu(this) end, true)
specBtn:SetPoint("LEFT", nameFs, "RIGHT", 10, 0)
-- 6.1.4 (W12a): a yellow warning sign 10 px right of the spec button when the spec's weights are estimated;
-- hover: the game tooltip, "Estimated weights" in yellow over the S6a sentence
local estSign = CreateFrame("Frame", nil, hd)
estSign:SetWidth(18); estSign:SetHeight(16)
estSign:SetPoint("LEFT", specBtn, "RIGHT", 10, 0)
estSign.tex = estSign:CreateTexture(nil, "ARTWORK"); estSign.tex:SetAllPoints(estSign)
estSign.tex:SetTexture(U.DIR .. "tex\\warn18.tga"); estSign.tex:SetTexCoord(0, 18 / 32, 0, 1)
estSign.tex:SetVertexColor(U.hex(U.C.check))
estSign:EnableMouse(true)
estSign:SetScript("OnEnter", function()
  GameTooltip:SetOwner(this, "ANCHOR_RIGHT")
  GameTooltip:SetText("Estimated weights", U.hex(U.C.check))
  local l = U.EstLine and U.EstLine()
  if l then GameTooltip:AddLine(l, 0.59, 0.63, 0.71, 1) end
  GameTooltip:Show()
end)
estSign:SetScript("OnLeave", function() GameTooltip:Hide() end)
estSign:Hide()
U.estSign = estSign
local who = U.Text(hd, "sans", 12.5, U.C.muted)
who:SetPoint("TOPLEFT", nameFs, "BOTTOMLEFT", 0, -7)
-- four number boxes, 150 px each, 8 px apart, right edge; plain labels and a hover (addendum 2 §6)
U.kpi = {}
U.KPI = {
  { "Gear score", "fg", "Everything you wear plus set bonuses. Hit past the cap doesn't count." },
  { "% of your best", "fg", "Your gear score out of the best score for your spec." },
  { "Better gear you own", "eq", "Items in your bags or bank that beat what you wear." },
  { "Gear to get", "fg", "Items you don't own yet that beat what you wear." },
}
for i = 4, 1, -1 do
  local b = U.NumBox(hd, 150, 56, "monoM", 18, 12, 7)
  b:SetPoint("RIGHT", -(21 + (4 - i) * 158), 0)
  b.lbl:SetText(U.KPI[i][1])
  b.num:SetTextColor(U.hex(U.C[U.KPI[i][2]]))
  U.Num(b.num, "—")
  b.tip, b.tipLine = U.KPI[i][1], U.KPI[i][3]
  b:EnableMouse(true)
  b:SetScript("OnEnter", function() U.TipShow(this) end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  U.kpi[i] = b
end

-- ---------- tabs (34) ----------
local tabRow = CreateFrame("Frame", nil, win)
tabRow:SetPoint("TOPLEFT", 0, -(TITLE + 1 + HEAD)); tabRow:SetPoint("TOPRIGHT", 0, -(TITLE + 1 + HEAD)); tabRow:SetHeight(TABS + 1)
U.HLine(tabRow, TABS, U.C.line, 1, 1)

-- ---------- body ----------
local body = CreateFrame("Frame", nil, win)
body:SetPoint("TOPLEFT", 21, -(TITLE + 1 + HEAD + TABS + 1 + 16))
body:SetPoint("BOTTOMRIGHT", -21, 17)
U.body = body
U.BODY_W = W - 42                          -- 1118
U.BODY_H = H - (TITLE + 1 + HEAD + TABS + 1) - 32 - 2   -- 514

U.tabs, U.tabOrder, U.cur = {}, {}, nil
function U.AddTab(key, label, build, refresh)
  local page = CreateFrame("Frame", nil, body)
  page:SetAllPoints(body)
  page:Hide()
  local t = { key = key, page = page, refresh = refresh, built = false, build = build }
  t.btn = U.Tab(tabRow, label, function() U.ShowTab(key) end)
  t.label = label   -- 6.1.8 (O33): English; U.ApplyLang shows it in the player's language
  local n = table.getn(U.tabOrder)
  if n == 0 then t.btn:SetPoint("BOTTOMLEFT", tabRow, "BOTTOMLEFT", 21, 1)
  else t.btn:SetPoint("LEFT", U.tabs[U.tabOrder[n]].btn, "RIGHT", 4, 0) end
  U.tabs[key] = t
  table.insert(U.tabOrder, key)
end
function U.ShowTab(key)
  local t = U.tabs[key]
  if not t then return end
  U.MenuHide()   -- 6.0.2 (addendum 5 §7.4): a tab switch closes the drop-down at once
  for k, x in pairs(U.tabs) do x.btn:SetPicked(k == key); if k ~= key then x.page:Hide() end end
  U.cur = key
  if not t.built then t.build(t.page); t.built = true end
  t.page:Show()
  -- 15 Dec (Geo): Settings is drawn in combat too (only switches and notes, nothing heavy); other tabs wait
  if t.refresh and (not U.InCombat() or t.inCombat) then t.refresh(t.page) end
  local c = U.Char(); if c then c.ui = c.ui or {}; c.ui.tab = key end
end

-- ---------- header contents ----------
function U.RefreshHeader()
  local name = UnitName("player") or "?"
  nameFs:SetText(name)
  nameFs:SetTextColor(U.hex(U.classHex()))
  portBox:SetLine(U.classHex())
  if SetPortraitTexture then SetPortraitTexture(portTex, "player") end
  local parts = {}
  local g = GetGuildInfo and GetGuildInfo("player")
  if g and g ~= "" then table.insert(parts, "<" .. g .. ">") end
  local cls = UnitClass("player")
  table.insert(parts, OG_L("Level %s %s %s", UnitLevel("player") or "?", UnitRace("player") or "", cls or ""))
  table.insert(parts, GetRealmName() or "")
  who:SetText(table.concat(parts, " · "))
  specBtn:SetLabel(U.SpecName and U.SpecName() or "—")
  if U.SpecEst and U.HasGear and U.HasGear() and U.SpecEst() then estSign:Show() else estSign:Hide() end
  -- 6.1 (addendum 6 §1): a class the site has no gear list for shows "—" in muted grey in all four boxes
  for i, b in ipairs(U.kpi) do b.num:SetTextColor(U.hex(U.HasGear and not U.HasGear() and U.C.muted or U.C[U.KPI[i][2]])) end
  if U.HeaderNumbers then U.HeaderNumbers() end
end

-- spec button: the player's own class specs (filled from the site data file, step 5)
function U.SpecMenu(anchor)
  if not U.Specs or U.InCombat() then return end
  local list = U.Specs()
  if not list or table.getn(list) == 0 then return end
  local shown = {}   -- 6.1.8 (O33): spec names in the player's language
  for i, s in ipairs(list) do shown[i] = { OG_L(s[1]), s[2], s[3] } end
  U.Menu(anchor, shown, function(v) U.SetSpec(v); U.RefreshHeader(); if U.cur and U.tabs[U.cur].refresh then U.tabs[U.cur].refresh(U.tabs[U.cur].page) end end)
end

-- a small drop-down list under a button: items = { {label, value, off}, ... }; off = shown in grey, not clickable.
-- opt: { w = width, right = true (lined up with the button's right edge) }
local menu
local MENU_ROWS = 12   -- a longer list scrolls, with a search box on top
function U.Menu(anchor, items, pick, opt)
  if not menu then
    -- a click anywhere outside the list closes it (an invisible cover over the screen, just under the list)
    local cover = CreateFrame("Button", "OctoGear_MenuCover", UIParent)
    cover:SetAllPoints(UIParent)
    cover:SetFrameStrata("DIALOG")
    -- 6.0.2 (addendum 5 §7.4): the cover sits under the window, so a click on a tab or a button in the window works
    -- the first time (and closes the list); a click anywhere else on the screen lands on the cover and closes it
    cover:SetFrameLevel(math.max(0, win:GetFrameLevel() - 1))
    cover:EnableMouse(true)
    cover:Hide()
    cover:SetScript("OnClick", function() menu:Hide() end)
    menu = CreateFrame("Frame", "OctoGear_Menu", win)
    menu:SetFrameLevel(win:GetFrameLevel() + 30)
    menu:EnableMouse(true)
    menu.cover = cover
    U.Box(menu, { r = 8, fill = U.C.panel, line = U.C.line })   -- a panel: radius 8 (addendum 9 §1)
    menu.rows = {}
    -- Esc (or any key) closes it; the key is never kept from the game for longer than that
    menu:EnableKeyboard(true)
    menu:SetScript("OnKeyDown", function() menu:Hide() end)
    menu:SetScript("OnShow", function() cover:SetFrameLevel(math.max(0, win:GetFrameLevel() - 1)); cover:Show() end)
    menu:SetScript("OnHide", function() cover:Hide(); U.menuAnchor = nil; if menu.search then menu.search:ClearFocus() end end)
    -- 6.1.7 test (urgent fix, 6 Dec): a list longer than MENU_ROWS gets a search box on top and shows MENU_ROWS rows
    -- at a time, scrolled with the mouse wheel or the bar on the right. Shorter lists look as before.
    local sb = CreateFrame("Frame", nil, menu)
    sb:SetPoint("TOPLEFT", 7, -7); sb:SetPoint("TOPRIGHT", -7, -7); sb:SetHeight(28)
    U.Box(sb, { r = 6, fill = U.C.bg, line = U.C.line })
    local e = CreateFrame("EditBox", nil, sb)
    e:SetPoint("TOPLEFT", 10, 0); e:SetPoint("BOTTOMRIGHT", -10, 0)
    e:SetAutoFocus(false)
    U.SetFont(e, "sans", 14); e:SetTextColor(U.hex(U.C.fg))
    e.inMenu = true
    local ph = U.Text(sb, "sans", 14, U.C.muted); ph:SetPoint("LEFT", sb, "LEFT", 10, U.DY(ph)); ph:SetText(OG_L("Search"))
    e:SetScript("OnTextChanged", function()
      local q = this:GetText() or ""
      if q == "" then ph:Show() else ph:Hide() end
      if q ~= menu.q then menu.q = q; menu.off = 0; if menu.refill then menu.refill() end end
    end)
    e:SetScript("OnEscapePressed", function() menu:Hide() end)
    e:SetScript("OnEnterPressed", function() this:ClearFocus() end)
    menu.sbox, menu.search, menu.ph = sb, e, ph
    -- the scroll bar: a 4 px track and a thumb; a press on it moves the list there, dragging follows the mouse
    local bar = CreateFrame("Button", nil, menu)
    bar:SetWidth(10); bar.inMenu = true
    local tr = U.Rect(bar, "BACKGROUND", U.C.rowline); tr:SetWidth(4)
    tr:SetPoint("TOP", bar, "TOP", 0, 0); tr:SetPoint("BOTTOM", bar, "BOTTOM", 0, 0)
    local th = U.Rect(bar, "ARTWORK", U.C.muted); th:SetWidth(4)
    bar.th = th
    local function fromCursor()
      local _, cy = GetCursorPosition()
      local top, h = bar:GetTop(), bar:GetHeight()
      if not cy or not top or not h or h <= 0 then return end
      local max = math.max(0, (menu.nf or 0) - MENU_ROWS)
      local y = top - cy / bar:GetEffectiveScale() - (bar.thH or 0) / 2
      local span = h - (bar.thH or 0)
      local off = span > 0 and math.floor(y / span * max + 0.5) or 0
      off = math.max(0, math.min(max, off))
      if off ~= menu.off then menu.off = off; if menu.refill then menu.refill() end end
    end
    bar:EnableMouse(true)
    bar:SetScript("OnMouseDown", function() this.drag = true; fromCursor() end)
    bar:SetScript("OnMouseUp", function() this.drag = nil end)
    bar:SetScript("OnUpdate", function() if this.drag then fromCursor() end end)
    bar:SetScript("OnHide", function() this.drag = nil end)
    menu.bar = bar
    menu.wheel = function()
      local max = math.max(0, (menu.nf or 0) - MENU_ROWS)
      local off = math.max(0, math.min(max, (menu.off or 0) - (arg1 or 0) * 3))
      if off ~= menu.off then menu.off = off; if menu.refill then menu.refill() end end
    end
    if menu.EnableMouseWheel then menu:EnableMouseWheel(true) end
    menu:SetScript("OnMouseWheel", menu.wheel)
    if bar.EnableMouseWheel then bar:EnableMouseWheel(true) end
    bar:SetScript("OnMouseWheel", menu.wheel)
    menu.mfs = U.Text(menu, "sans", 14, U.C.fg); menu.mfs:Hide()   -- measures every label, so the width never jumps
    menu.mrs = U.Text(menu, "mono", 11.5, U.C.muted); menu.mrs:Hide()
  end
  -- a new list starts with an empty search at the top; opt.keep redraws (Add player) keep both
  if not (menu:IsShown() and menu.anchor == anchor) then menu.q = ""; menu.off = 0; menu.search:SetText("") end
  -- 6.1: a row may carry a colour (it.c), a value on the right (it.r) and a picked fill (it.on); with opt.keep a pick
  -- leaves the list open and redraws it from opt.items() (Add player on the Timeline)
  local fill
  fill = function(items)
  for _, r in ipairs(menu.rows) do r:Hide() end
  local w = anchor:GetWidth()
  local n = table.getn(items)
  local long = n > MENU_ROWS
  -- the width from every label (not only the rows on screen)
  for _, it in ipairs(items) do
    U.SetFont(menu.mfs, "sans", it.r and 13 or 14); menu.mfs:SetText(it[1])
    menu.mrs:SetText(it.r or "")
    w = math.max(w, math.ceil(menu.mfs:GetStringWidth()) + 24 + (it.r and math.ceil(menu.mrs:GetStringWidth()) + 16 or 0))
  end
  if long then w = w + 10 end   -- room for the scroll bar
  -- the rows to show: with a search, only labels that hold the text (any case); then MENU_ROWS from menu.off
  local shown, top = items, 1
  if long then
    menu.sbox:Show(); menu.bar:Show()
    local q = string.lower(menu.q or "")
    if q ~= "" then
      shown = {}
      for _, it in ipairs(items) do
        local l = string.lower(string.gsub(tostring(it[1] or ""), "|c%x%x%x%x%x%x%x%x", ""))
        if string.find(l, q, 1, true) then table.insert(shown, it) end
      end
      if table.getn(shown) == 0 then shown = { { OG_L("No match"), nil, true } } end
    end
    menu.nf = table.getn(shown)
    local max = math.max(0, menu.nf - MENU_ROWS)
    menu.off = math.max(0, math.min(max, menu.off or 0))
    local view = {}
    for i = menu.off + 1, math.min(menu.nf, menu.off + MENU_ROWS) do table.insert(view, shown[i]) end
    shown, top = view, 42
  else
    menu.sbox:Hide(); menu.bar:Hide(); menu.nf = n; menu.off = 0
  end
  menu.refill = function() fill(opt and opt.keep and opt.items and opt.items() or items) end
  for i, it in ipairs(shown) do
    local r = menu.rows[i]
    if not r then
      r = CreateFrame("Button", nil, menu)
      r:SetHeight(28)
      r.fs = U.Text(r, "sans", 14, U.C.fg)
      r.rs = U.Text(r, "mono", 11.5, U.C.muted); r.rs:SetJustifyH("RIGHT")
      r.on = U.Rect(r, "BACKGROUND", U.C.picked); r.on:SetPoint("TOPLEFT", 0, 0); r.on:SetPoint("BOTTOMRIGHT", 0, 0); r.on:Hide()
      U.RowReact(r)
      r.inMenu = true
      U.Moves(r, r.fs, "LEFT", r, "LEFT", 12, 0)
      if r.EnableMouseWheel then r:EnableMouseWheel(true) end
      r:SetScript("OnMouseWheel", function() if menu.wheel and menu.bar:IsShown() then menu.wheel() end end)
      menu.rows[i] = r
    end
    local y = -(top + (i - 1) * 28)
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", 1, y); r:SetPoint("TOPRIGHT", long and -11 or -1, y)
    r.fs:SetText(it[1])
    r.fs:SetTextColor(U.hex(it[3] and U.C.gone or it.c or U.C.fg))
    U.SetFont(r.fs, "sans", it.r and 13 or 14)
    -- 6.1.2 (addendum 9 §3): rows keep their left alignment, centred up-down with the font offset
    r.moves = nil; U.Moves(r, r.fs, "LEFT", r, "LEFT", 12, U.DY(r.fs))
    r.rs:ClearAllPoints(); r.rs:SetPoint("RIGHT", r, "RIGHT", -10, U.DY(r.rs)); r.rs:SetText(it.r or "")
    if it.on then r.on:Show() else r.on:Hide() end
    local val = it[2]
    -- a pick closes the list at once (opt.keep: it stays open); a grey row does nothing
    if it[3] then r:SetScript("OnClick", nil); r:EnableMouse(false)
    elseif opt and opt.keep then
      r:EnableMouse(true); r:SetScript("OnClick", function() pick(val); fill(opt.items and opt.items() or items) end)
    else r:EnableMouse(true); r:SetScript("OnClick", function() menu:Hide(); pick(val) end) end
    r:Show()
  end
  if opt and opt.w then w = math.max(w, opt.w) end
  if long then
    -- the same height while searching: search box, then MENU_ROWS rows (336 px)
    menu:SetWidth(w); menu:SetHeight(top + MENU_ROWS * 28 + 1)
    local bar = menu.bar
    bar:ClearAllPoints(); bar:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -2, -(top + 2)); bar:SetPoint("BOTTOMRIGHT", menu, "BOTTOMRIGHT", -2, 3)
    local h = MENU_ROWS * 28 - 4
    local max = math.max(0, menu.nf - MENU_ROWS)
    if max == 0 then bar.th:Hide() else
      bar.thH = math.max(24, math.floor(h * MENU_ROWS / menu.nf + 0.5))
      bar.th:SetHeight(bar.thH); bar.th:ClearAllPoints()
      bar.th:SetPoint("TOP", bar, "TOP", 0, -math.floor((h - bar.thH) * menu.off / max + 0.5)); bar.th:Show()
    end
  else
    menu:SetWidth(w); menu:SetHeight(n * 28 + 2)
  end
  end
  fill(items)
  menu:ClearAllPoints()
  if opt and opt.right then menu:SetPoint("TOPRIGHT", anchor, "BOTTOMRIGHT", 0, -4) else menu:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -4) end
  if menu:IsShown() and menu.anchor == anchor then menu:Hide() else menu.anchor = anchor; menu:Show() end
  if menu:IsShown() and menu.sbox:IsShown() then menu.search:SetFocus() end   -- type at once to search
  U.menuAnchor = menu:IsShown() and anchor or nil
end
function U.MenuHide() if menu then menu:Hide() end end

-- ---------- scale, position, open ----------
-- 6.1 (addendum 6 §9): a 1 px border that lands between two screen pixels is rounded away. After it's placed and
-- after every drag, the window's left and top are put on whole screen pixels (at the window's own scale).
function U.PixelSize()
  local h = 768
  local r = GetCVar and GetCVar("gxResolution")
  if r then local _, _, ph = string.find(r, "%d+x(%d+)"); if ph then h = tonumber(ph) end end
  return 768 / h / win:GetEffectiveScale()   -- one screen pixel in the window's units
end
function U.SnapWin()
  local l, t = win:GetLeft(), win:GetTop()
  if not l or not t then return end
  local px = U.PixelSize()
  local ratio = UIParent:GetEffectiveScale() / win:GetEffectiveScale()
  local pl, pt = UIParent:GetLeft() * ratio, UIParent:GetTop() * ratio
  local x = math.floor((l - pl) / px + 0.5) * px
  local y = math.floor((t - pt) / px + 0.5) * px
  win:ClearAllPoints()
  win:SetPoint("TOPLEFT", UIParent, "TOPLEFT", x, y)
end
function U.ApplyScale()
  local s = U.ScaleFor()
  win:SetScale(s)
  if OctoGear_Strip then OctoGear_Strip:SetScale(s) end
end
function U.SavePos()
  local c = U.Char(); if not c then return end
  c.ui = c.ui or {}
  -- GetLeft / GetTop are in the window's own units (1 = 1 px); UIParent's edges are turned into the same units
  local ratio = UIParent:GetEffectiveScale() / win:GetEffectiveScale()
  c.ui.x = math.floor(win:GetLeft() - UIParent:GetLeft() * ratio + 0.5)
  c.ui.y = math.floor(win:GetTop() - UIParent:GetTop() * ratio + 0.5)
end
local function place()
  win:ClearAllPoints()
  local c = U.Char()
  if c and c.ui and c.ui.x then
    win:SetPoint("TOPLEFT", UIParent, "TOPLEFT", c.ui.x, c.ui.y)
  else
    -- default: x 360, y 120 of a 1920 x 1080 screen = centre, offset -20, +70 (design export §6)
    win:SetPoint("CENTER", UIParent, "CENTER", -20, 70)
  end
end
-- 6.1.5 (O24): a new window size. The window and the strip keep their top-left corner on the screen (their saved
-- places are in their own units, so they are turned into the new size's units). Returns the size set.
function U.SetSize(v)
  v = U.ClampSize(v)
  local c = U.Char()
  if not v or not c then return nil end
  c.ui = c.ui or {}
  local old = U.SizePct()
  c.ui.size = v
  if old ~= v then
    local k = old / v
    for _, f in ipairs({ "x", "y", "sx", "sy" }) do if c.ui[f] then c.ui[f] = math.floor(c.ui[f] * k + 0.5) end end
  end
  U.ApplyScale()
  if win:IsShown() then place(); U.SnapWin() end
  if U.PlaceStrip then U.PlaceStrip() end
  if U.RefreshSettings and win:IsShown() and U.cur == "settings" then U.RefreshSettings() end
  return v
end
function U.Toggle(tab)
  if win:IsShown() and not tab then win:Hide() return end
  U.ApplyScale()
  place()
  U.RefreshHeader()
  if not win:IsShown() then U.opens = (U.opens or 0) + 1 end   -- 6.1.8: a failed Gear build tries again on the next open
  U.ApplyLang(); win:Show()
  U.SetCombatLook(U.InCombat() and true or false)
  if U.InCombat() then sayCombat() end
  U.SnapWin()
  local c = U.Char()
  U.ShowTab(tab or (c and c.ui and c.ui.tab) or U.tabOrder[1])
  -- 6.2.2: the setup page, the first time the window opens after a new version (UI_Setup.lua)
  if U.SetupDue and U.SetupDue() and U.OpenSetup then U.OpenSetup() end
end
win:SetScript("OnHide", function() U.MenuHide() end)
win:SetScript("OnMouseDown", function() U.MenuHide() end)

-- events: scale changes, and a refresh after combat when the window stayed open
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
pcall(function() ev:RegisterEvent("UI_SCALE_CHANGED") end)
pcall(function() ev:RegisterEvent("DISPLAY_SIZE_CHANGED") end)
-- 6.1.8 (O33): the parts made when the file loads (tabs, number boxes) get their words once the saved language is known
local langDone
function U.ApplyLang()
  if langDone then return end
  langDone = true
  for _, k in ipairs(U.tabOrder) do
    local t = U.tabs[k]
    local w = OG_L(t.label)
    t.btn.fs:SetText(w); t.btn:SetWidth(U.BoxW(t.btn.fs, w, 15))
  end
  for i, b in ipairs(U.kpi) do b.lbl:SetText(OG_L(U.KPI[i][1])); b.tip, b.tipLine = OG_L(U.KPI[i][1]), OG_L(U.KPI[i][3]) end
end
ev:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then U.ApplyLang() end
  if event == "PLAYER_REGEN_DISABLED" then U.SetCombatLook(true) return end
  if event == "PLAYER_REGEN_ENABLED" then
    saidThisFight = nil
    U.SetCombatLook(false)
    if win:IsShown() then U.RefreshHeader(); if U.cur and U.tabs[U.cur].refresh then U.tabs[U.cur].refresh(U.tabs[U.cur].page) end end
    return
  end
  U.ApplyScale()
end)
