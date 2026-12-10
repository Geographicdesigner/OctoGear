-- OctoGear Dot window and the icons above enemy health bars (7.0 test, O50, Geo 10 Dec).
-- The window has no buttons (style guide: play windows show only what helps you decide); its sizes and switches
-- live in the Settings tab. Rows: raid mark · mob name with a thin health bar · your debuffs (soonest out first),
-- then other players' worth-knowing debuffs, smaller and faded. Each icon shows its time left at the bottom on a
-- dark plate: "4.2" under 10 s, "42" under a minute, "2m" from a minute up; red under 3 s; an empty red box = fell
-- off. Click a row: target that mob. Above enemy health bars (SuperWoW tells which mob a bar is): the same icons,
-- bigger; the health bars themselves are never changed.
local U = OG_UI
local D = OG_Dot
if not (U and U.Box and D) then return end
local PAD = 6
local win, rows = nil, {}
local manual = nil   -- true: opened with /og dot, false: closed with /og dot, nil: by itself

D.SIZES = { icon = { 20, 24, 32 }, width = { 260, 320, 400 }, plate = { 24, 32, 40 } }
local function set(k, def) local v = D.DB()[k]; return v or def end
function D.IconSize() return set("icon", 24) end
function D.Width() return set("width", 320) end
function D.PlateSize() return set("plate", 32) end
function D.WinOn() return D.DB().win ~= false end
function D.PlatesOn() return D.DB().plates ~= false end

-- one icon: the spell texture, a 1 px border (light = yours, red = under 3 s or gone, grey = someone else's) and the
-- time on a dark plate at the bottom
local function newIcon(parent)
  local b = CreateFrame("Frame", nil, parent)
  b.tex = b:CreateTexture(nil, "ARTWORK"); b.tex:SetPoint("TOPLEFT", 1, -1); b.tex:SetPoint("BOTTOMRIGHT", -1, 1)
  b.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  b.bx = U.Box(b, { r = 3, line = U.C.fg })
  b.plate = U.Rect(b, "OVERLAY", "080a10", 0.78)
  b.t = b:CreateFontString(nil, "OVERLAY")
  b.t:SetPoint("BOTTOM", b, "BOTTOM", 0, 3)
  b.plate:SetPoint("TOPLEFT", b.t, "TOPLEFT", -3, 1); b.plate:SetPoint("BOTTOMRIGHT", b.t, "BOTTOMRIGHT", 3, -1)
  return b
end
local function paintIcon(b, x, size, other)
  local sz = other and math.floor(size * 0.72 + 0.5) or size
  b:SetWidth(sz); b:SetHeight(sz)
  local e = x.e
  if x.gone then b.tex:SetTexture(nil) else b.tex:SetTexture(e.icon or "Interface\\Icons\\INV_Misc_QuestionMark") end
  local low = x.gone or (x.left and x.left < 3)
  local line = (low and not other) and "e5544a" or (other and U.C.line or "e4e8f1")
  b.bx:SetLine(line)
  U.SetFont(b.t, "mono", math.max(8, math.floor(sz * 0.36)))
  local txt = (not x.gone) and D.Clock(x.left) or ""
  b.t:SetText(txt); b.t:SetTextColor(U.hex((low and not other) and "e5544a" or "ffffff"))
  if txt == "" then b.plate:Hide() else b.plate:Show() end
  b:SetAlpha(other and 0.55 or 1)
  b:Show()
end
local function markTex(t, i)
  t:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
  local c = math.mod(i - 1, 4) * 0.25; local r = math.floor((i - 1) / 4) * 0.25
  t:SetTexCoord(c, c + 0.25, r, r + 0.25)
end

local function newRow()
  local r = CreateFrame("Button", nil, win)
  r.mark = r:CreateTexture(nil, "ARTWORK"); r.mark:SetWidth(14); r.mark:SetHeight(14); r.mark:SetPoint("LEFT", 0, 0)
  r.name = U.Text(r, "sans", 12, U.C.fg); r.name:SetPoint("TOPLEFT", 20, -2); r.name:SetJustifyH("LEFT")
  r.hpBg = U.Rect(r, "BORDER", U.C.rowline); r.hpBg:SetHeight(3); r.hpBg:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -4)
  r.hp = U.Rect(r, "ARTWORK", "c03d3d"); r.hp:SetHeight(3); r.hp:SetPoint("TOPLEFT", r.hpBg, "TOPLEFT", 0, 0)
  r.icons = {}
  r:SetScript("OnClick", function() if this.guid and TargetUnit then pcall(TargetUnit, this.guid) end end)
  return r
end

local function build()
  win = CreateFrame("Frame", "OctoGear_Dot", UIParent)
  win:SetWidth(D.Width()); win:SetHeight(60); win:SetFrameStrata("MEDIUM")
  U.Box(win, { r = 8, fill = U.C.panel, line = U.C.line })
  local pos = D.DB().pos
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("LEFT", UIParent, "CENTER", 220, -60) end
  win:EnableMouse(true)
  if win.SetMovable then win:SetMovable(true); win:RegisterForDrag("LeftButton") end
  win:SetScript("OnDragStart", function() this:StartMoving() end)
  win:SetScript("OnDragStop", function()
    this:StopMovingOrSizing()
    local p, _, _, x, y = this:GetPoint(1)
    D.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  win.lbl = U.Text(win, "sansB", 10.5, U.C.muted); win.lbl:SetPoint("TOPLEFT", PAD + 4, -PAD - 2); win.lbl:SetText("DOT")
  win:Hide()
end

function D.Redraw()
  if not win or not win:IsShown() then return end
  local size, w = D.IconSize(), D.Width()
  win:SetWidth(w)
  local rh = math.max(size + 6, 30)
  local nameW = math.max(90, math.floor(w * 0.36))
  local y = PAD + 18
  local list = D.List()
  for _, r in ipairs(rows) do r:Hide() end
  for i, g in ipairs(list) do
    local r = rows[i] or newRow(); rows[i] = r
    r.guid = g
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD + 4, -y); r:SetWidth(w - 2 * PAD - 8); r:SetHeight(rh)
    local m = D.mobs[g]
    local ok, mk = pcall(GetRaidTargetIndex, g)
    if ok and mk then markTex(r.mark, mk); r.mark:Show() else r.mark:Hide() end
    U.FitText(r.name, m.name or "?", nameW)
    r.hpBg:SetWidth(nameW)
    local ok1, h = pcall(UnitHealth, g); local ok2, hm = pcall(UnitHealthMax, g)
    local frac = (ok1 and ok2 and h and hm and hm > 0) and (h / hm) or 1
    r.hp:SetWidth(math.max(1, nameW * frac))
    local mine, other = D.Icons(g)
    local x = 20 + nameW + 8
    local n = 0
    for _, ic in ipairs(r.icons) do ic:Hide() end
    local function put(item, isOther)
      n = n + 1
      local b = r.icons[n] or newIcon(r); r.icons[n] = b
      paintIcon(b, item, size, isOther)
      b:ClearAllPoints(); b:SetPoint("LEFT", r, "LEFT", x, 0)
      x = x + b:GetWidth() + 4
    end
    for _, it in ipairs(mine) do if x + size <= w - 2 * PAD then put(it, false) end end
    for _, it in ipairs(other) do if x + size * 0.72 <= w - 2 * PAD then put(it, true) end end
    r:Show()
    y = y + rh + 4
  end
  win:SetHeight(y + PAD)
end

local function wanted()
  if manual ~= nil then return manual end
  if not D.WinOn() or D.DB().off then return false end
  return table.getn(D.order) > 0
end
function D.Show() if not win then build() end; win:Show(); D.Redraw() end
function D.Toggle()
  if win and win:IsShown() then manual = false; win:Hide() else manual = true; D.Show() end
end
function D.Shown() return win and win:IsShown() and true or false end
D.rows = rows   -- tests

-- ---------- above enemy health bars ----------
-- the game's health bars are unnamed children of WorldFrame; with SuperWoW, bar:GetName(1) is its mob's GUID.
-- Dot hangs one small frame on each bar it has something for, above the bar; the bar itself is never touched.
local plates = {}   -- plate frame -> our icon row
local function plateGuid(f)
  if f:GetName() then return nil end
  local ok, g = pcall(f.GetName, f, 1)
  if ok and g and string.find(g, "^0x") then return g end
  return nil
end
local function platesTick()
  local on = D.PlatesOn() and not D.DB().off and table.getn(D.order) > 0
  for f, row in pairs(plates) do row:Hide() end
  if not on or not WorldFrame or not WorldFrame.GetChildren then return end
  local kids = { WorldFrame:GetChildren() }
  local size = D.PlateSize()
  for _, f in ipairs(kids) do
    if f:IsVisible() then
      local g = plateGuid(f)
      if g and D.mobs[g] then
        local row = plates[f]
        if not row then
          row = CreateFrame("Frame", nil, f); row.icons = {}
          row:SetPoint("BOTTOM", f, "TOP", 0, 4); row:SetHeight(size)
          plates[f] = row
        end
        local mine, other = D.Icons(g)
        for _, ic in ipairs(row.icons) do ic:Hide() end
        local x, n = 0, 0
        local function put(item, isOther)
          n = n + 1
          local b = row.icons[n] or newIcon(row); row.icons[n] = b
          paintIcon(b, item, size, isOther)
          b:ClearAllPoints(); b:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", x, 0)
          x = x + b:GetWidth() + 3
        end
        for _, it in ipairs(mine) do put(it, false) end
        for _, it in ipairs(other) do put(it, true) end
        if n > 0 then row:SetWidth(x - 3); row:SetHeight(size); row:Show() end
      end
    end
  end
end
D.PlatesTick = platesTick
D.plates = plates   -- tests

D.OnChange = function()
  if wanted() then if not D.Shown() then D.Show() else D.Redraw() end
  elseif win and win:IsShown() then win:Hide() end
end
D.OnCombat = function(on) if not on then manual = nil end; D.OnChange() end
local f = CreateFrame("Frame")
local nextT = 0
f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextT then return end
  nextT = now + 0.1
  if table.getn(D.order) == 0 and not D.Shown() then
    for _, row in pairs(plates) do row:Hide() end
    return
  end
  D.OnChange()
  platesTick()
end)
