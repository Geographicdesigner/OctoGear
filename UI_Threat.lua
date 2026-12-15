-- OctoGear threat window (7.0 test, O49, Geo 10 Dec): its own small window, 280 px like the meter.
-- Rows: everyone on your target, highest "% to pull aggro" first (the server's own %, so melee and ranged compare
-- fairly). The bar is that %: yellow (far) -> orange -> orange-red (close); the tank is red.
-- Names white; your row is bold with a light outline on your own bar. Foot: your % and how much more threat
-- pulls aggro. Tank button (remembered per character): "Mobs you hold" on top, up to 5 mobs with the player closest
-- to taking each one; click one to target it through that player. Opens by itself in group fights on an elite or
-- boss and hides when the fight ends, unless you opened it yourself (/og threat).
local U = OG_UI
local T = OG_Threat
if not (U and U.Box and T) then return end
local W, MAXROWS, MOBS, RH, PAD = 280, 8, 5, 20, 6
-- 6.2.2 (Geo 15 Dec): the width can be dragged from the sides and corners (220-520 px, saved per character). The
-- height still fits what the window lists (Rows shown in Settings), so dragging changes the width only.
local MINW, MAXW = 220, 520
local function WW(f) return (f and f.ogW) or W end
-- Settings (Geo 11 Dec: wired, so the preview and the window always agree): Rows shown 5/8, Warn at 70/80/90 %
-- (your line at the bottom turns to the bar colour from that %)
function T.Rows() return (T.DB and T.DB().rows) or 8 end
function T.Warn() return (T.DB and T.DB().warn) or 80 end
local win, rows, mobRows = nil, {}, {}
local byCombat, closedThisFight = false, false

-- Geo 10 Dec (third round, from his own screenshot): solid colours, no transparency, no dark tints. Yellow far from
-- aggro -> orange half way -> orange-red close to pulling; the tank is red. A notch below full saturation. A soft dark
-- shade at the left end of each bar keeps the white names readable on yellow.
local STOPS = { { 0, 200, 180, 60 }, { 50, 211, 152, 50 }, { 75, 218, 122, 45 }, { 100, 214, 82, 44 } }
T.TANK = "cf2a2a"
function T.Heat(pc)
  pc = math.max(0, math.min(100, pc or 0))
  for i = 1, 3 do
    local a, b = STOPS[i], STOPS[i + 1]
    if pc <= b[1] then
      local t = (pc - a[1]) / (b[1] - a[1])
      return string.format("%02x%02x%02x", math.floor(a[2] + (b[2] - a[2]) * t), math.floor(a[3] + (b[3] - a[3]) * t),
        math.floor(a[4] + (b[4] - a[4]) * t))
    end
  end
  return "d6522c"
end
-- Geo 12 Dec: each player's bar in their class colour (on by default); off: the heat colours above.
-- The tank list's mob rows and your line at the bottom keep the heat colours (they say how close, not who).
function T.ClassColours() return not (T.DB and T.DB().cls == false) end
local function classOf(name)
  local M = OG_Meter
  local c = M and M.ClassOf and M.ClassOf(name)
  if not c and UnitName and UnitName("player") == name then local _, pc = UnitClass("player"); c = pc end
  return c
end
T.ClassOf = classOf
local function short(n)
  if n >= 1000000 then return string.format("%.1fm", n / 1000000) end
  if n >= 1000 then return string.format("%.1fk", n / 1000) end
  return tostring(math.floor(n + 0.5))
end
local function classOf(name)
  if OG_Meter and OG_Meter.ClassOf then
    local c = OG_Meter.ClassOf(name)
    if c then return c end
  end
  for _, u in ipairs({ "player", "party1", "party2", "party3", "party4" }) do
    if UnitName(u) == name then local _, c = UnitClass(u); return c end
  end
  for i = 1, 40 do
    local u = "raid" .. i
    if UnitName(u) == name then local _, c = UnitClass(u); return c end
  end
  return nil
end

local function box(parent, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(24)
  b.bx = U.Box(b, { r = 12, fill = U.C.bg, line = U.C.line })
  b.fs = U.Text(b, "sans", 12.5, U.C.fg); b.fs:SetPoint("CENTER", b, "CENTER", 0, U.DY(b.fs))
  b:SetScript("OnClick", function() onClick(this) end)
  b:SetScript("OnEnter", function() if this.tipT then U.TipRows(this, this.tipT) end end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  -- picked = the picked-pill fill (24% purple), not solid purple (style guide)
  function b:Set(text, on)
    self.fs:SetText(text); self:SetWidth(U.BoxW(self.fs, text, 10))
    self.bx:SetFill(on and U.C.picked or U.C.bg); self.bx:SetLine(on and U.C.picked or U.C.line)
    self.fs:SetTextColor(U.hex(on and U.C.fg or U.C.muted))
  end
  return b
end

local function newRow(parent)
  local r = CreateFrame("Button", nil, parent)
  r:SetWidth(WW(parent) - 2 * PAD); r:SetHeight(RH)
  local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
  r.bar = U.Rect(r, "BORDER", U.C.fg); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
  -- the left shade: black 30% fading to nothing over 75 px (only over the bar)
  r.shade = U.Rect(r, "ARTWORK", "000000"); r.shade:SetPoint("TOPLEFT", 0, 0); r.shade:SetPoint("BOTTOMLEFT", 0, 0)
  if r.shade.SetGradientAlpha then r.shade:SetGradientAlpha("HORIZONTAL", 0, 0, 0, 0.3, 0, 0, 0, 0) end
  -- your row: a light outline drawn on your own bar (not around the empty part)
  r.selF = CreateFrame("Frame", nil, r); r.selF:SetPoint("TOPLEFT", r, "TOPLEFT", 0, 0); r.selF:SetPoint("BOTTOMRIGHT", r.bar, "BOTTOMRIGHT", 0, 0)
  r.sel = U.Box(r.selF, { r = 3, line = "f2f4f8" })
  r.l = U.Text(r, "sans", 12.5, U.C.fg); r.l:SetPoint("LEFT", r, "LEFT", 6, U.DY(r.l))
  r.lb = U.Text(r, "sansB", 12.5, U.C.fg); r.lb:SetPoint("LEFT", r, "LEFT", 6, U.DY(r.lb))
  r.v = U.Text(r, "mono", 11, U.C.fg); r.v:SetPoint("RIGHT", r, "RIGHT", -6, U.DY(r.v))
  r.m = U.Text(r, "sans", 11.5, U.C.fg); r.m:SetPoint("RIGHT", r.v, "LEFT", -8, 0)
  if r.l.SetShadowOffset then r.l:SetShadowOffset(1, -1); r.lb:SetShadowOffset(1, -1); r.v:SetShadowOffset(1, -1); r.m:SetShadowOffset(1, -1) end
  r:SetScript("OnEnter", function() if this.tipT then U.TipRows(this, this.tipT) end end)
  r:SetScript("OnLeave", function() GameTooltip:Hide() end)
  return r
end
-- left text, its colour, bold (your row), right text, middle text and its colour, bar %
local function fill(r, left, lc, bold, right, mid, mc, pc, tank, cls)
  r.v:SetText(right or ""); r.m:SetText(mid or ""); r.m:SetTextColor(U.hex(mc or U.C.fg))
  -- the name gets what the number (and the player, in the tank list) leave, cut with "…"
  local rw = WW(r:GetParent()) - 2 * PAD
  local avail = rw - 12 - (right and right ~= "" and U.LabelW(r.v, right) + 8 or 0) - (mid and U.LabelW(r.m, mid) + 8 or 0)
  local fs = bold and r.lb or r.l
  r.l:SetText(""); r.lb:SetText("")
  U.FitText(fs, left, avail)
  r.l:SetTextColor(U.hex(lc)); r.lb:SetTextColor(U.hex(lc))
  if pc and pc > 0 then
    local c = (cls and T.ClassColours() and U.CLASS[cls]) or (tank and T.TANK) or T.Heat(pc)
    local bw = math.max(2, math.min(100, pc) / 100 * rw)
    r.bar:SetVertexColor(U.hex(c)); r.bar:SetWidth(bw); r.bar:Show()
    r.shade:SetWidth(math.min(75, bw)); r.shade:Show()
  else r.bar:Hide(); r.shade:Hide() end
  r.v:SetTextColor(U.hex(U.C.white or "ffffff"))
  if bold and pc and pc > 0 then r.selF:Show() else r.selF:Hide() end
  r:Show()
end

-- the window's parts on frame w (the real window, or the Settings preview: Geo 11 Dec, one code for both)
local function make(w)
  U.Box(w, { r = 8, fill = U.C.panel, line = U.C.line })
  w.title = U.Text(w, "sansB", 13, U.C.fg); w.title:SetPoint("TOPLEFT", PAD + 4, -(PAD + 12) + 7); w.title:SetText("Threat")
  w.mob = U.Text(w, "sans", 12, U.C.muted); w.mob:SetPoint("LEFT", w.title, "RIGHT", 6, 0); w.mob:SetJustifyH("LEFT")
  w.x = box(w, function() win:Hide(); byCombat = false; closedThisFight = true end)
  w.x:SetPoint("TOPRIGHT", -PAD, -PAD); w.x:Set("×", false); w.x:SetWidth(24)
  w.tank = box(w, function()
    T.SetTank(not T.Tank()); T.mobs = {}; T.Redraw()
  end)
  w.tank:SetPoint("RIGHT", w.x, "LEFT", -4, 0)
  w.tank.tipT = { OG_L("Tank"), OG_L("Shows every mob you hold and the player closest to taking it. Remembered for this character.") }
  w.hold = U.Text(w, "sansB", 10.5, U.C.muted)
  w.yours = U.Text(w, "sansB", 10.5, U.C.muted)
  w.mobRows, w.rows = {}, {}
  for i = 1, MOBS do
    local r = newRow(w)
    r:SetScript("OnClick", function() if this.who and AssistByName then AssistByName(this.who) end end)
    w.mobRows[i] = r
  end
  for i = 1, MAXROWS do w.rows[i] = newRow(w) end
  w.hr = U.Rect(w, "ARTWORK", U.C.line); w.hr:SetHeight(1)
  w.hr:SetPoint("BOTTOMLEFT", w, "BOTTOMLEFT", PAD, PAD + 22 + 5); w.hr:SetPoint("BOTTOMRIGHT", w, "BOTTOMRIGHT", -PAD, PAD + 22 + 5)
  w.foot = U.Text(w, "sans", 11.5, U.C.muted); w.foot:SetPoint("LEFT", w, "BOTTOMLEFT", PAD + 2, PAD + 11)
  w.foot:SetWidth(WW(w) - 2 * PAD - 4); w.foot:SetJustifyH("LEFT")
end
-- 6.2.2: the window's width (resizing): rows, mob rows and the foot follow; fill() and paint() read w.ogW
local function setW(w, x)
  x = math.floor(math.max(MINW, math.min(MAXW, x or W)) + 0.5)
  w.ogW = x; w:SetWidth(x)
  for _, r in ipairs(w.rows) do r:SetWidth(x - 2 * PAD) end
  for _, r in ipairs(w.mobRows) do r:SetWidth(x - 2 * PAD) end
  w.foot:SetWidth(x - 2 * PAD - 4)
end

local function build()
  win = CreateFrame("Frame", "OctoGear_Threat", UIParent)
  win:SetWidth(W); win:SetHeight(100)
  win:SetFrameStrata("MEDIUM")
  make(win)
  setW(win, T.DB().w or W)
  for i, r in ipairs(win.rows) do rows[i] = r end
  for i, r in ipairs(win.mobRows) do mobRows[i] = r end
  local pos = T.DB().pos
  -- default: the bottom edge 8 px above the Meter's top (the Meter sits at BOTTOMRIGHT -24, 220; Geo 11 Dec)
  local mh = OG_Meter and OG_Meter.Height and OG_Meter.Height() or 252
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -24, 220 + mh + 8) end
  win:EnableMouse(true)
  if win.SetMovable then win:SetMovable(true); win:RegisterForDrag("LeftButton") end
  win:SetScript("OnDragStart", function() this:StartMoving() end)
  win:SetScript("OnDragStop", function()
    this:StopMovingOrSizing()
    local p, _, _, x, y = this:GetPoint(1)
    T.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  -- 6.2.2: resize from the sides and corners; the corners change the width too (the height fits the list)
  if U.Resizer then
    U.Resizer(win, {
      sides = { { "LEFT", "LEFT" }, { "RIGHT", "RIGHT" }, { "TOPLEFT", "LEFT" }, { "TOPRIGHT", "RIGHT" },
        { "BOTTOMLEFT", "LEFT" }, { "BOTTOMRIGHT", "RIGHT" } },
      minW = MINW, maxW = MAXW, minH = 40, maxH = 2000,
      onSize = function(wd) T.SizeTo(wd) end,
      onStop = function()
        local p, _, _, x, y = win:GetPoint(1)
        T.DB().pos = { p or "CENTER", x or 0, y or 0 }
        T.Redraw()
      end,
    })
  end
  win:Hide()
end

-- draws d into frame w: d.tank, d.target (name), d.list (players on it), d.mobs (tank list), d.me, d.mine, d.more,
-- d.why (the line shown when the list is empty)
local function paint(w, d)
  local tank = d.tank
  w.tank:Set(OG_L("Tank"), tank)
  U.FitText(w.mob, d.target or "", WW(w) - 2 * PAD - 8 - U.LabelW(w.title, "Threat") - 6 - w.tank:GetWidth() - 4 - 24 - 6)
  local y = PAD + 24 + 8
  for _, r in ipairs(w.mobRows) do r:Hide(); r.who = nil end
  for _, r in ipairs(w.rows) do r:Hide(); r.tipT = nil end
  w.hold:Hide(); w.yours:Hide()
  if tank then
    w.hold:ClearAllPoints(); w.hold:SetPoint("TOPLEFT", PAD + 2, -y); w.hold:SetText(string.upper(OG_L("Mobs you hold"))); w.hold:Show()
    y = y + 16
    local n = math.min(MOBS, table.getn(d.mobs))
    if n == 0 then
      local r = w.mobRows[1]
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD, -y)
      fill(r, OG_L("None yet."), U.C.muted, false, "", nil, nil, 0)
      n = 1
    end
    for i = 1, math.min(MOBS, table.getn(d.mobs)) do
      local m, r = d.mobs[i], w.mobRows[i]
      r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD, -(y + (i - 1) * (RH + 2)))
      fill(r, m.mob, U.C.white or "ffffff", false, math.floor(m.perc + 0.5) .. "%", m.name, U.C.white or "ffffff", m.perc)
      r.who = m.name
      r.tipT = { m.mob, OG_L("Click: target it (through %s).", m.name) }
    end
    y = y + n * (RH + 2) + 6
    w.yours:ClearAllPoints(); w.yours:SetPoint("TOPLEFT", PAD + 2, -y); w.yours:SetText(string.upper(OG_L("Your target"))); w.yours:Show()
    y = y + 16
  end
  local n = 0
  for i = 1, math.min(T.Rows(), table.getn(d.list)) do
    local x, r = d.list[i], w.rows[i]
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD, -(y + (i - 1) * (RH + 2)))
    local right = short(x.threat) .. " · " .. (x.tank and OG_L("tank") or (math.floor(x.perc + 0.5) .. "%"))
    fill(r, x.name, U.C.white or "ffffff", x.name == d.me, right, nil, nil, x.tank and 100 or x.perc, x.tank, x.cls or classOf(x.name))
    r.tipT = { x.name, x.tank and OG_L("Has aggro.") or OG_L("%s%% of what pulls aggro.", math.floor(x.perc + 0.5)),
      { { OG_L("Threat"), short(x.threat) }, { OG_L("Threat per second"), tostring(x.tps or 0) },
        { OG_L("Range"), x.melee and OG_L("Melee (pulls at 110%)") or OG_L("Ranged (pulls at 130%)") } } }
    n = i
  end
  if n == 0 then
    local r = w.rows[1]
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", PAD, -y)
    fill(r, d.why or "", U.C.muted, false, "", nil, nil, 0)
    n = 1
  end
  y = y + n * (RH + 2) + 4
  w:SetHeight(y + 1 + 5 + 22 + PAD)
  -- the foot: you
  local mine, more, warn = d.mine, d.more, T.Warn()
  if mine and mine.tank then
    w.foot:SetText(OG_L("You have aggro.")); w.foot:SetTextColor(U.hex(T.TANK))
  elseif mine and more then
    w.foot:SetText(OG_L("You: %s%% · %s more threat pulls aggro", math.floor(mine.perc + 0.5), short(more)))
    w.foot:SetTextColor(U.hex(mine.perc >= warn and T.Heat(mine.perc) or U.C.muted))
  elseif tank and d.mobs[1] then
    local m = d.mobs[1]
    w.foot:SetText(OG_L("%s is %s%% from pulling %s", m.name, math.max(0, math.floor(100 - m.perc + 0.5)), m.mob))
    w.foot:SetTextColor(U.hex(m.perc >= warn and T.Heat(m.perc) or U.C.muted))
  else
    w.foot:SetText(""); w.foot:SetTextColor(U.hex(U.C.muted))
  end
end

-- the window width from a drag (saved per character)
function T.SizeTo(wd)
  if not win then return end
  setW(win, wd)
  T.DB().w = (win.ogW ~= W) and win.ogW or nil
  T.Redraw()
end
T.Win = function() return win end   -- for the tests

function T.Redraw()
  if not win or not win:IsShown() then return end
  local mine, _, more = T.Mine()
  local why
  if table.getn(T.list) == 0 then
    why = (not T.Channel() and OG_L("Only in a party or raid."))
      or (not UnitExists("target") and OG_L("No target."))
      or (T.Wanted() and OG_L("Waiting for the server…")) or OG_L("Elites and bosses in combat only.")
  end
  paint(win, { tank = T.Tank(), target = UnitName("target") or "", list = T.list, mobs = T.mobs, me = UnitName("player"),
    mine = mine, more = more, why = why })
end

-- the Settings preview (Geo 11 Dec): a second threat window made by make() and drawn by paint(), with a sample
-- fight, at the rows and warning Settings hold now (and Tank mode). Its buttons do nothing. p:Refresh() after a change.
local SAMPLE = {
  { name = "Tankadin", threat = 41200, tank = true, perc = 100, cls = "WARRIOR" }, { name = "Geomaster", threat = 31500, perc = 84, cls = "DRUID" },
  { name = "Thalyssra", threat = 22900, perc = 61, cls = "MAGE" }, { name = "Neiol", threat = 15000, perc = 40, cls = "WARLOCK" },
  { name = "Sheinna", threat = 11800, perc = 31, cls = "ROGUE" }, { name = "Moonfire", threat = 9100, perc = 24, cls = "HUNTER" },
  { name = "Evoyo", threat = 6400, perc = 17, cls = "SHAMAN" }, { name = "Dhorian", threat = 2900, perc = 8, cls = "PALADIN" },
}
local SAMPLE_MOBS = { { mob = "Flamewaker Elite", name = "Geomaster", perc = 84 }, { mob = "Flamewaker Healer", name = "Neiol", perc = 52 } }
function T.Preview(parent)
  local p = CreateFrame("Frame", nil, parent); p:SetWidth(W)
  make(p)
  p.x:EnableMouse(false); p.tank:EnableMouse(false)
  for _, r in ipairs(p.rows) do r:EnableMouse(false) end
  for _, r in ipairs(p.mobRows) do r:EnableMouse(false) end
  function p:Refresh()
    local tank = T.Tank()
    paint(p, { tank = tank, target = "Ragnaros", list = SAMPLE, mobs = SAMPLE_MOBS, me = "Geomaster",
      mine = SAMPLE[2], more = 6000 })
  end
  p:Refresh()
  return p
end

function T.Show(fromCombat)
  if not OG_Switch.On("threat") then return end
  if not win then build() end
  if not win:IsShown() then byCombat = fromCombat and true or false end
  win:Show(); T.Redraw()
end
function T.Toggle()
  if win and win:IsShown() then win:Hide(); byCombat = false
  elseif OG_Switch.Check("threat") then closedThisFight = false; T.Show(false) end
end
OG_Switch.OnSwitch("threat", function(on) if not on and win then win:Hide(); byCombat = false end end)
function T.Shown() return win and win:IsShown() and true or false end
T.rows, T.mobRows = rows, mobRows   -- for the tests
OG_ThreatToggle = function() T.Toggle() end

local last = 0
T.OnData = function()
  local now = GetTime()
  if now - last < 0.2 then return end   -- at most 5 redraws a second
  last = now; T.Redraw()
end
T.OnCombat = function(on)
  if on then closedThisFight = false
  elseif win and win:IsShown() and byCombat then win:Hide() end
  if not on then T.Clear() end
end
-- by itself: in a group, in combat, your target an elite or boss in combat (checked a few times a second, since the
-- target joins the fight a moment after you do)
local f = CreateFrame("Frame")
local nextT = 0
f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextT then return end
  nextT = now + 0.3
  if T.Shown() or closedThisFight or T.DB().auto == false then return end
  if UnitAffectingCombat("player") and T.Wanted() then T.Show(true) end
end)
OG_Switch.Add("threat", f)
