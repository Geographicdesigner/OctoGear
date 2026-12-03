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
U.Box(edge, { r = 8, line = U.C.line })

-- ---------- title bar (36) ----------
local tb = CreateFrame("Frame", nil, win)
tb:SetPoint("TOPLEFT", 0, 0); tb:SetPoint("TOPRIGHT", 0, 0); tb:SetHeight(TITLE + 1)
U.Box(tb, { r = 8, top = true, fill = U.C.panel })
U.HLine(tb, TITLE, U.C.line)
tb:EnableMouse(true)
tb:RegisterForDrag("LeftButton")
tb:SetScript("OnDragStart", function() win:StartMoving() end)
tb:SetScript("OnDragStop", function() win:StopMovingOrSizing(); U.SavePos() end)
local title = U.Text(tb, "sc", 17, U.C.fg)
title:SetPoint("LEFT", 21, 0)
title:SetText("OctoGear")
local dataDate = U.Text(tb, "mono", 11.5, U.C.muted)
dataDate:SetPoint("LEFT", title, "RIGHT", 12, 0)
local close = CreateFrame("Button", nil, tb)
close:SetWidth(24); close:SetHeight(24)
close:SetPoint("RIGHT", -11, 0)
close.box = U.Box(close, { r = 6, fill = U.C.bg, line = U.C.line })
close.fs = U.Text(close, "sans", 14, U.C.muted); close.fs:SetText("×")
U.Moves(close, close.fs, "CENTER", close, "CENTER", 0, 1)
U.React(close, U.LOOK.close)
U.OnClick(close, function() win:Hide() end)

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
local who = U.Text(hd, "sans", 12.5, U.C.muted)
who:SetPoint("TOPLEFT", nameFs, "BOTTOMLEFT", 0, -7)
-- four number boxes, 150 px each, 8 px apart, right edge; plain labels and a hover (addendum 2 §6)
U.kpi = {}
U.KPI = {
  { "Gear score", "fg", "Everything you wear plus set bonuses, without hit past the cap." },
  { "% of your best", "fg", "Your gear score out of the best possible score for your spec." },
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
  if not U.InCombat() and t.refresh then t.refresh(t.page) end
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
  table.insert(parts, "Level " .. (UnitLevel("player") or "?") .. " " .. (UnitRace("player") or "") .. " " .. (cls or ""))
  table.insert(parts, GetRealmName() or "")
  who:SetText(table.concat(parts, " · "))
  dataDate:SetText(OG_DATA_DATE and ("Data: " .. U.Day(OG_DATA_DATE)) or "")
  specBtn:SetLabel(U.SpecName and U.SpecName() or "—")
  if U.HeaderNumbers then U.HeaderNumbers() end
end

-- spec button: the player's own class specs (filled from the site data file, step 5)
function U.SpecMenu(anchor)
  if not U.Specs or U.InCombat() then return end
  local list = U.Specs()
  if not list or table.getn(list) == 0 then return end
  U.Menu(anchor, list, function(v) U.SetSpec(v); U.RefreshHeader(); if U.cur and U.tabs[U.cur].refresh then U.tabs[U.cur].refresh(U.tabs[U.cur].page) end end)
end

-- a small drop-down list under a button: items = { {label, value}, ... }
local menu
function U.Menu(anchor, items, pick)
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
    U.Box(menu, { r = 6, fill = U.C.panel, line = U.C.line })
    menu.rows = {}
    -- Esc (or any key) closes it; the key is never kept from the game for longer than that
    menu:EnableKeyboard(true)
    menu:SetScript("OnKeyDown", function() menu:Hide() end)
    menu:SetScript("OnShow", function() cover:SetFrameLevel(math.max(0, win:GetFrameLevel() - 1)); cover:Show() end)
    menu:SetScript("OnHide", function() cover:Hide(); U.menuAnchor = nil end)
  end
  for _, r in ipairs(menu.rows) do r:Hide() end
  local w = anchor:GetWidth()
  for i, it in ipairs(items) do
    local r = menu.rows[i]
    if not r then
      r = CreateFrame("Button", nil, menu)
      r:SetHeight(28)
      r.fs = U.Text(r, "sans", 14, U.C.fg)
      U.RowReact(r)
      r.inMenu = true
      U.Moves(r, r.fs, "LEFT", r, "LEFT", 12, 0)
      menu.rows[i] = r
    end
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", 1, -(1 + (i - 1) * 28)); r:SetPoint("TOPRIGHT", -1, -(1 + (i - 1) * 28))
    r.fs:SetText(it[1])
    local val = it[2]
    -- a pick closes the list at once
    r:SetScript("OnClick", function() menu:Hide(); pick(val) end)
    r:Show()
    w = math.max(w, math.ceil(r.fs:GetStringWidth()) + 24)
  end
  menu:SetWidth(w); menu:SetHeight(table.getn(items) * 28 + 2)
  menu:ClearAllPoints(); menu:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -4)
  if menu:IsShown() and menu.anchor == anchor then menu:Hide() else menu.anchor = anchor; menu:Show() end
  U.menuAnchor = menu:IsShown() and anchor or nil
end
function U.MenuHide() if menu then menu:Hide() end end

-- ---------- scale, position, open ----------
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
function U.Toggle(tab)
  if win:IsShown() and not tab then win:Hide() return end
  U.ApplyScale()
  place()
  U.RefreshHeader()
  win:Show()
  local c = U.Char()
  U.ShowTab(tab or (c and c.ui and c.ui.tab) or U.tabOrder[1])
end
win:SetScript("OnHide", function() U.MenuHide() end)
win:SetScript("OnMouseDown", function() U.MenuHide() end)

-- events: scale changes, and a refresh after combat when the window stayed open
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
pcall(function() ev:RegisterEvent("UI_SCALE_CHANGED") end)
pcall(function() ev:RegisterEvent("DISPLAY_SIZE_CHANGED") end)
ev:SetScript("OnEvent", function()
  if event == "PLAYER_REGEN_ENABLED" then
    if win:IsShown() then U.RefreshHeader(); if U.cur and U.tabs[U.cur].refresh then U.tabs[U.cur].refresh(U.tabs[U.cur].page) end end
    return
  end
  U.ApplyScale()
end)
