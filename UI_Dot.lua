-- OctoGear Dot window and the icons above enemy health bars (7.0 test, O50, Geo 10 Dec).
-- The window has no buttons (style guide: play windows show only what helps you decide); its sizes and switches
-- live in the Settings tab. Geo 11 Dec: the window looks exactly like its Settings preview, and the preview is drawn
-- by this same code (D.Preview), so the two can never differ. Rows: raid mark · the mob's bar (red = its health,
-- its name inside) · your debuffs (soonest out first), then other players' worth-knowing debuffs, smaller and faded.
-- Each icon shows its time left in the middle, bold: "4.2" under 10 s, "42" under a minute, "2m" from a minute up;
-- red under 3 s. Click a row: target that mob. Above enemy health bars (SuperWoW tells which mob a bar is): the same
-- icons at their own size; the health bars themselves are never changed.
local U = OG_UI
local D = OG_Dot
if not (U and U.Box and D) then return end
local PAD = 6
local BAR_H, ICON_GAP, ROW_GAP = 22, 3, 3   -- the preview's (mock B4) bar height and gaps
local win, rows = nil, {}
local manual = nil   -- true: opened with /og dot, false: closed with /og dot, nil: by itself

-- 7.0 test (approved option B, OGDot): icon 28/32/40 and above bars 32/40/48, the mock's values (the mock wins)
D.SIZES = { icon = { 28, 32, 40 }, width = { 260, 320, 400 }, plate = { 32, 40, 48 } }
local function set(k, def) local v = D.DB()[k]; return v or def end
function D.IconSize() return set("icon", 32) end
function D.Width() return set("width", 320) end
function D.PlateSize() return set("plate", 40) end
function D.WinOn() return D.DB().win ~= false end
function D.PlatesOn() return D.DB().plates ~= false end
function D.OthersOn() return D.DB().others ~= false end   -- Settings: Other players' debuffs (Geo 11 Dec: wired)
-- How far away enemy health bars show, in yards (Geo 11 Dec): Nampower's own setting NP_NameplateDistance (41 when
-- Nampower starts). Settings saves your number and sets it again at every login. nil = no Nampower.
-- Geo 12 Dec (fps): 41 yards by default, and at most 60 (was 200): every extra yard is more health bars for pfUI
-- and the Dots scan to update. Once, at the next login, a saved number other than 41 goes back to 41 (distReset
-- remembers it was done, so a number set after that stays).
D.DIST_MIN, D.DIST_MAX, D.DIST_DEFAULT = 10, 60, 41
function D.BarDistance()
  local ok, v = pcall(GetCVar, "NP_NameplateDistance")
  return ok and tonumber(v) or nil
end
function D.SetBarDistance(v)
  if not D.BarDistance() then return false end
  v = math.max(D.DIST_MIN, math.min(D.DIST_MAX, math.floor(v)))
  D.DB().dist = v
  pcall(SetCVar, "NP_NameplateDistance", tostring(v))
  return true
end
do
  local ev = CreateFrame("Frame")
  ev:RegisterEvent("PLAYER_ENTERING_WORLD")
  ev:SetScript("OnEvent", function()
    local db = D.DB()
    if not db.distReset and OctoGearDB then
      if db.dist and db.dist ~= D.DIST_DEFAULT then db.dist = D.DIST_DEFAULT end
      db.distReset = 1
    end
    local v = db.dist
    if v and v > D.DIST_MAX then v = D.DIST_MAX; db.dist = v end
    if v and D.BarDistance() then pcall(SetCVar, "NP_NameplateDistance", tostring(v)) end
  end)
  OG_Switch.Add(OG_Haki and { "dot", "haki" } or "dot", ev, { "PLAYER_ENTERING_WORLD" })   -- the range is shared by Dots and Haki (when Haki is loaded)
end

-- one icon: the spell texture, a 1 px border (light = yours, red = under 3 s or gone, grey = someone else's) and the
-- time in the middle, bold, with a dark shadow so it reads on any spell picture
local function newIcon(parent)
  local b = CreateFrame("Frame", nil, parent)
  b.tex = b:CreateTexture(nil, "ARTWORK"); b.tex:SetPoint("TOPLEFT", 1, -1); b.tex:SetPoint("BOTTOMRIGHT", -1, 1)
  b.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
  b.bx = U.Box(b, { r = 3, line = U.C.fg })
  b.tf = CreateFrame("Frame", nil, b); b.tf:SetAllPoints(b)
  if b.tf.SetFrameLevel then b.tf:SetFrameLevel(b:GetFrameLevel() + 4) end
  b.t = U.Text(b.tf, "sansB", 17, U.C.white); b.t:SetJustifyH("CENTER"); b.t:SetPoint("CENTER", b, "CENTER", 0, 0)
  if b.t.SetShadowOffset then b.t:SetShadowOffset(1, -1) end
  if b.t.SetShadowColor then b.t:SetShadowColor(0, 0, 0, 1) end
  return b
end
-- 12 Dec (fps, Geo "reduce the FPS drop"): the icon remembers what it shows (size, picture, colour state, font
-- size, time text, alpha) and tells the game only what changed. Before, every pass set all of it again on every
-- icon, 10 times a second, even when nothing moved. Mostly only the time text changes now.
local NOTEX = {}   -- "no picture yet" (SetTexture(nil) is a real value: a gone debuff)
local Q_ICON = "Interface\\Icons\\INV_Misc_QuestionMark"
local function paintIcon(b, x, size, other)
  local sz = other and math.floor(size * 0.72 + 0.5) or size
  if b.pSz ~= sz then b:SetWidth(sz); b:SetHeight(sz); b.pSz = sz end
  local e = x.e
  local tex = (not x.gone) and (e.icon or Q_ICON) or nil
  if b.pTex == nil then b.pTex = NOTEX end
  if b.pTex ~= (tex or false) then b.tex:SetTexture(tex); b.pTex = tex or false end
  local low = x.gone or (x.left and x.left < 3)
  local state = (low and not other) and 1 or (other and 2 or 3)
  if b.pState ~= state then
    b.bx:SetLine(state == 1 and "ff5a4e" or (state == 2 and U.C.line or U.C.fg))
    b.t:SetTextColor(U.hex(state == 1 and "ff5a4e" or "ffffff"))
    b.pState = state
  end
  local fs = math.max(9, math.floor(sz * 0.53 + 0.5))
  if b.pFont ~= fs then U.SetFont(b.t, "sansB", fs); b.pFont = fs end
  local txt = (not x.gone) and D.Clock(x.left) or ""
  if b.pTxt ~= txt then b.t:SetText(txt); b.pTxt = txt; D.textSets = (D.textSets or 0) + 1 end
  local a = other and 0.55 or 1
  if b.pA ~= a then b:SetAlpha(a); b.pA = a end
  if not b:IsShown() then b:Show() end
end
-- hides icons k and up on a row (only the ones still shown)
local function hideFrom(r, k)
  local list = r.icons
  for i = k, table.getn(list) do local b = list[i]; if b:IsShown() then b:Hide() end end
end
local function markTex(t, i)
  t:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcons")
  local c = math.mod(i - 1, 4) * 0.25; local r = math.floor((i - 1) / 4) * 0.25
  t:SetTexCoord(c, c + 0.25, r, r + 0.25)
end

-- one row: the raid mark, the mob's bar (22 px, radius 3: dark track, red health fill, the name inside) and icons
local function newRow(parent)
  local r = CreateFrame("Button", nil, parent)
  r.mark = r:CreateTexture(nil, "ARTWORK"); r.mark:SetWidth(14); r.mark:SetHeight(14); r.mark:SetPoint("LEFT", 0, 0)
  r.hpF = CreateFrame("Frame", nil, r); r.hpF:SetHeight(BAR_H)
  r.hpBg = U.Box(r.hpF, { r = 3, fill = U.C.rowline })
  r.hpFill = CreateFrame("Frame", nil, r.hpF); r.hpFill:SetPoint("TOPLEFT", r.hpF, "TOPLEFT", 0, 0); r.hpFill:SetHeight(BAR_H)
  r.hp = U.Box(r.hpFill, { r = 3, fill = "8f2a2a" })
  r.nf = CreateFrame("Frame", nil, r.hpF); r.nf:SetAllPoints(r.hpF)
  if r.nf.SetFrameLevel then r.nf:SetFrameLevel(r.hpF:GetFrameLevel() + 4) end
  r.name = U.Text(r.nf, "sans", 11, U.C.white); r.name:SetPoint("LEFT", r.nf, "LEFT", 5, 0); r.name:SetJustifyH("LEFT")
  r.icons = {}
  r:SetScript("OnClick", function() if this.guid and TargetUnit then pcall(TargetUnit, this.guid) end end)
  -- while moving, a drag on a row moves the window
  if r.RegisterForDrag then r:RegisterForDrag("LeftButton") end
  r:SetScript("OnDragStart", function() if D.moving and win then win:StartMoving() end end)
  r:SetScript("OnDragStop", function() if win then win:GetScript("OnDragStop")() end end)
  return r
end

-- Geo 11 Dec (asked more than once): no background, only the bars and the icons. The panel and its "OGDot" label
-- show only while you move the window (Settings: Move); you drag it by that frame.
local function makeWin(w)
  w.mv = CreateFrame("Frame", nil, w)
  w.mv:SetPoint("TOPLEFT", w, "TOPLEFT", -PAD, PAD + 20); w.mv:SetPoint("BOTTOMRIGHT", w, "BOTTOMRIGHT", PAD, -PAD)
  U.Box(w.mv, { r = 8, fill = U.C.panel, line = U.C.epic })
  w.lbl = U.Text(w.mv, "sansB", 10.5, U.C.fg); w.lbl:SetPoint("TOPLEFT", w.mv, "TOPLEFT", PAD + 4, -PAD - 2)
  w.lbl:SetText(OG_L("Dots · drag me, then Done in Settings"))
  w.mv:Hide()
end

-- one icon k on row r at x (anchor LEFT in the window, BOTTOMLEFT above a health bar); returns the next x.
-- 12 Dec (fps): a plain function, no closure made per row and per redraw.
local EMPTY = {}
local function putIcon(r, k, item, size, isOther, x, anchor)
  local b = r.icons[k] or newIcon(r); r.icons[k] = b
  paintIcon(b, item, size, isOther)
  if b.pX ~= x or b.pAnchor ~= anchor then
    b:ClearAllPoints(); b:SetPoint(anchor, r, anchor, x, 0); b.pX, b.pAnchor = x, anchor
    D.moves = (D.moves or 0) + 1
  end
  return x + b.pSz + ICON_GAP
end

-- draws a list of enemies into a window frame w (the real window or the preview):
-- each { guid, name, frac (health 0-1), mark, mine = { icon items }, other = { icon items } }
local function layout(w, rowsT, list)
  local size, width = D.IconSize(), D.Width()
  w:SetWidth(width)
  local rh = math.max(size, BAR_H)
  local barW = math.floor(width * 0.375 + 0.5)   -- 120 at the default 320 (the preview's bar)
  local inner = width - 2 * PAD - 8
  local y = 0
  for _, r in ipairs(rowsT) do r:Hide() end
  local n = 0
  for i, it in ipairs(list) do
    local r = rowsT[i] or newRow(w); rowsT[i] = r
    r.guid = it.guid
    r:ClearAllPoints(); r:SetPoint("TOPLEFT", w, "TOPLEFT", PAD + 4, -y); r:SetWidth(inner); r:SetHeight(rh)
    local bx = 0
    if it.mark then markTex(r.mark, it.mark); r.mark:Show(); bx = 18 else r.mark:Hide() end
    r.hpF:ClearAllPoints(); r.hpF:SetPoint("LEFT", r, "LEFT", bx, 0); r.hpF:SetWidth(barW)
    r.hpFill:SetWidth(math.max(6, math.floor(barW * math.max(0, math.min(1, it.frac or 1)) + 0.5)))
    -- the name is fitted only when it or the bar width changes (fitting measures it letter by letter)
    local nm = it.name or "?"
    if r.fitName ~= nm or r.fitW ~= barW then U.FitText(r.name, nm, barW - 10); r.fitName, r.fitW = nm, barW end
    local x, k = bx + barW + 4, 0
    local mine, other = it.mine or EMPTY, it.other or EMPTY
    for j = 1, table.getn(mine) do if x + size <= inner then k = k + 1; x = putIcon(r, k, mine[j], size, false, x, "LEFT") end end
    if D.OthersOn() then
      for j = 1, table.getn(other) do if x + size * 0.72 <= inner then k = k + 1; x = putIcon(r, k, other[j], size, true, x, "LEFT") end end
    end
    hideFrom(r, k + 1)
    r:Show()
    y = y + rh + ROW_GAP; n = i
  end
  w:SetHeight(math.max(1, n > 0 and (y - ROW_GAP) or 0))
end

-- the icons above one enemy health bar, into row (a frame hung on the bar); returns how many
-- 12 Dec (fps): only what changed is set (see paintIcon); the row's size only when it changes
local function paintPlate(row, mine, other, size)
  local x, n = 0, 0
  for j = 1, table.getn(mine) do n = n + 1; x = putIcon(row, n, mine[j], size, false, x, "BOTTOMLEFT") end
  if D.OthersOn() then for j = 1, table.getn(other) do n = n + 1; x = putIcon(row, n, other[j], size, true, x, "BOTTOMLEFT") end end
  hideFrom(row, n + 1)
  if n > 0 then
    local w = x - ICON_GAP
    if row.pW ~= w then row:SetWidth(w); row.pW = w end
    if row.pH ~= size then row:SetHeight(size); row.pH = size end
  end
  return n
end

local function build()
  win = CreateFrame("Frame", "OctoGear_Dot", UIParent)
  win:SetWidth(D.Width()); win:SetHeight(60); win:SetFrameStrata("MEDIUM")
  makeWin(win)
  local pos = D.DB().pos
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("LEFT", UIParent, "CENTER", 220, -60) end
  -- no background: the window itself takes no clicks (the rows do); the move frame drags it
  win:EnableMouse(false)
  if win.SetMovable then win:SetMovable(true) end
  win:SetScript("OnDragStop", function()
    win:StopMovingOrSizing()
    local p, _, _, x, y = win:GetPoint(1)
    D.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  win.mv:EnableMouse(true)
  if win.mv.RegisterForDrag then win.mv:RegisterForDrag("LeftButton") end
  win.mv:SetScript("OnDragStart", function() win:StartMoving() end)
  win.mv:SetScript("OnDragStop", function() win:GetScript("OnDragStop")() end)
  win:Hide()
end
-- Settings: Move. On: the window shows (with sample rows if no fight) inside a frame you drag. Off: back to normal.
function D.SetMoving(on)
  D.moving = on and true or nil
  if D.moving then D.Show() end
  if win then if D.moving then win.mv:Show() else win.mv:Hide() end end
  D.OnChange()
end

local REDRAW, ENTRY = {}, {}
function D.Redraw()
  if not win or not win:IsShown() then return end
  -- 12 Dec (fps): the list and its entries are made once and filled again
  local mobs = D.List()
  local list = REDRAW
  for k = table.getn(list), 1, -1 do list[k] = nil end
  table.setn(list, 0)
  if D.moving and table.getn(mobs) == 0 then list = D.SAMPLE end
  for i = 1, table.getn(mobs) do
    local g = mobs[i]
    local m = D.mobs[g]
    local ok, mk = pcall(GetRaidTargetIndex, g)
    local ok1, h = pcall(UnitHealth, g); local ok2, hm = pcall(UnitHealthMax, g)
    local frac = (ok1 and ok2 and h and hm and hm > 0) and (h / hm) or 1
    local mine, other = D.Icons(g)
    local it = ENTRY[i]; if not it then it = {}; ENTRY[i] = it end
    it.guid, it.name, it.frac, it.mark, it.mine, it.other = g, m and m.name, frac, ok and mk or nil, mine, other
    list[i] = it
  end
  -- 22 Dec (Geo: the window blinked all raid, and showed mobs you no longer fight): in Lua 5.0 table.setn(list, 0)
  -- fixes getn at 0, so the loop above never emptied the list and old mobs' entries (frozen timers) stayed after the
  -- new ones; the layout drew them whenever the list was shorter than before. The size is now set to what was filled.
  if list == REDRAW then table.setn(list, table.getn(mobs)) end
  layout(win, rows, list)
end

-- the Settings preview (Geo 11 Dec): a second Dot window and an enemy health bar with its icons, drawn by the code
-- above with sample debuffs, at the sizes Settings holds now. p:Refresh() redraws it after a change.
local IC = "Interface\\Icons\\"
local function sample(icon, left) return { e = { icon = IC .. icon }, left = left } end
local SAMPLE = {
  { name = "Flamewaker Healer", frac = 0.82,
    mine = { sample("Spell_Shadow_AbominationExplosion", 17), sample("Spell_Shadow_CurseOfSargeras", 9.4), sample("Spell_Fire_Immolation", 2.1) },
    other = { sample("Ability_Warrior_Sunder", 24) } },
  { name = "Flamewaker Elite", frac = 0.64,
    mine = { sample("Spell_Shadow_AbominationExplosion", 21), sample("Spell_Shadow_CurseOfSargeras", 14) }, other = {} },
}
D.SAMPLE = SAMPLE
local PLATE_W, PLATE_H = 120, 26
function D.Preview(parent)
  local p = CreateFrame("Frame", nil, parent)
  local w = CreateFrame("Frame", nil, p); makeWin(w); w.rows = {}
  w:SetPoint("TOP", p, "TOP", 0, 0)
  -- a stand-in for the game's enemy health bar (the game draws the real one; Dot never changes it)
  local pl = CreateFrame("Frame", nil, p); pl:SetWidth(PLATE_W); pl:SetHeight(PLATE_H)
  pl.name = U.Text(pl, "sans", 11, "ff5a4e"); pl.name:SetPoint("TOP", pl, "TOP", 0, 0); pl.name:SetJustifyH("CENTER")
  pl.name:SetText(SAMPLE[1].name)
  pl.track = U.Rect(pl, "BORDER", "000000", 0.8); pl.track:SetHeight(8)
  pl.track:SetPoint("BOTTOMLEFT", pl, "BOTTOMLEFT", 0, 0); pl.track:SetPoint("BOTTOMRIGHT", pl, "BOTTOMRIGHT", 0, 0)
  pl.hp = U.Rect(pl, "ARTWORK", "c8201a"); pl.hp:SetHeight(6); pl.hp:SetWidth(math.floor((PLATE_W - 2) * SAMPLE[1].frac))
  pl.hp:SetPoint("BOTTOMLEFT", pl, "BOTTOMLEFT", 1, 1)
  pl.row = CreateFrame("Frame", nil, pl); pl.row.icons = {}
  pl.row:SetPoint("BOTTOM", pl, "TOP", 0, 4)   -- as on a real bar (platesTick)
  p.win, p.plate = w, pl
  function p:Refresh()
    layout(w, w.rows, SAMPLE)
    local h = w:GetHeight()
    local size = D.PlateSize()
    if D.PlatesOn() then
      paintPlate(pl.row, SAMPLE[1].mine, SAMPLE[1].other, size)
      pl:ClearAllPoints(); pl:SetPoint("TOP", w, "BOTTOM", 0, -(16 + size + 4)); pl:Show()
      h = h + 16 + size + 4 + PLATE_H
    else pl:Hide() end
    p:SetWidth(math.max(w:GetWidth(), pl.row:GetWidth() or 0)); p:SetHeight(h)
  end
  p:Refresh()
  return p
end

-- 22 Dec: shown only when a mob has something of yours (a mob with only other players' debuffs is known but not
-- listed; it used to show the window for one pass each time someone else's debuff landed)
local function anyMine()
  for _, g in ipairs(D.order) do local m = D.mobs[g]; if m and next(m.mine) then return true end end
  return false
end
local function wanted()
  if D.moving then return true end
  if manual ~= nil then return manual end
  if not D.WinOn() or D.DB().off then return false end
  return anyMine()
end
function D.Show() if not OG_Switch.On("dot") then return end; if not win then build() end; win:Show(); D.Redraw() end
function D.Toggle()
  if win and win:IsShown() then manual = false; win:Hide()
  elseif OG_Switch.Check("dot") then manual = true; D.Show() end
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
-- 7.0 test (Geo 10 Dec, DECIDED A): when the game hides the bar far away, the plate still shows the mob's name.
-- A plate with no GUID then gets the icons of the tracked mob with that name (the first one, if two share it).
-- 12 Dec (fps): one index table, emptied and filled again; each bar's regions read once (they never change)
local IDX = {}
local function nameIndex()
  for k in pairs(IDX) do IDX[k] = nil end
  for g, m in pairs(D.mobs) do if m.name and not IDX[m.name] then IDX[m.name] = g end end
  return IDX
end
local regionsOf = {}
local function plateNameGuid(f, idx)
  local regs = regionsOf[f]
  if not regs then
    local ok, t = pcall(function() return { f:GetRegions() } end)
    if not ok then return nil end
    regs = t; regionsOf[f] = regs
  end
  for _, r in ipairs(regs) do
    if r.GetObjectType and r:GetObjectType() == "FontString" then
      local t = r:GetText()
      if t and idx[t] then return idx[t] end
    end
  end
  return nil
end
-- Geo 12 Dec (ZG screenshot): the icons sat behind the next health bars. A row belongs to its bar, so it took the
-- bar's layer, and pfUI puts every bar on BACKGROUND (the target's on LOW). The rows go on LOW at level 20: above
-- every health bar, the target's too, and still under the windows (MEDIUM). Set again each pass: pfUI changes
-- its bars' layer when the target changes, and that can carry over to the rows.
local PLATE_STRATA, PLATE_LEVEL = "LOW", 20
local function onTop(row)
  if row.GetFrameStrata and row:GetFrameStrata() ~= PLATE_STRATA then row:SetFrameStrata(PLATE_STRATA) end
  if row.GetFrameLevel and row:GetFrameLevel() ~= PLATE_LEVEL then row:SetFrameLevel(PLATE_LEVEL) end
end
D.PLATE_STRATA = PLATE_STRATA

local kids, kidsN = {}, nil
-- 12 Dec (fps): rows are no longer all hidden first and shown again; a row not seen this pass is hidden at the end
local pass = 0
local function hideUnseen()
  for _, row in pairs(plates) do if row.seen ~= pass and row:IsShown() then row:Hide() end end
end
local function platesTick()
  local on = D.PlatesOn() and not D.DB().off and table.getn(D.order) > 0
  pass = pass + 1
  if not on or not WorldFrame or not WorldFrame.GetChildren then hideUnseen(); return end
  -- the world's frames are read again only when their number changes (health bars are made once and reused)
  local nk = WorldFrame.GetNumChildren and WorldFrame:GetNumChildren() or -1
  if nk ~= kidsN or nk == -1 then kids = { WorldFrame:GetChildren() }; kidsN = nk end
  local size = D.PlateSize()
  local byName = nameIndex()
  for _, f in ipairs(kids) do
    if f:IsVisible() then
      local g = plateGuid(f) or plateNameGuid(f, byName)
      if g and D.mobs[g] then
        local row = plates[f]
        if not row then
          row = CreateFrame("Frame", nil, f); row.icons = {}
          row:SetPoint("BOTTOM", f, "TOP", 0, 4); row:SetHeight(size)
          plates[f] = row
        end
        onTop(row)
        local mine, other = D.Icons(g)
        if paintPlate(row, mine, other, size) > 0 then
          row.seen = pass
          if not row:IsShown() then row:Show() end
        end
      end
    end
  end
  hideUnseen()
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
-- 12 Dec (fps): the window is redrawn when an event changed something (D.dirty, set by Dot.lua) and otherwise at
-- most 4 times a second for its clocks; the health bars' pass stays at 10 a second (it only sets what changed)
local nextWin = 0
f:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextT then return end
  nextT = now + 0.1
  if table.getn(D.order) == 0 and not D.Shown() then
    if D.dirty then D.dirty = nil; D.OnChange() end
    pass = pass + 1; hideUnseen()
    return
  end
  if D.dirty or now >= nextWin then
    D.dirty = nil; nextWin = now + 0.25
    D.OnChange()
  end
  platesTick()
end)
OG_Switch.Add("dot", f)
OG_Switch.OnSwitch("dot", function(on)
  if on then return end
  manual = nil
  if win then win:Hide() end
  for _, row in pairs(plates) do row:Hide() end
end)

-- 7.0 test (Geo 11 Dec): OGMeter, OGThreat and OGDot never cover each other. Checked 4 times a second, on the real
-- boxes on screen (so saved positions, row counts and the UI scale are all counted). Only a window that overlaps
-- another is moved, and only for this session (nothing saved): a window dragged where it covers nothing stays.
-- Threat over Meter: Threat goes 8 px above the Meter (under it if there is no room above). Dot over either: Dot goes
-- 8 px to their left (to their right if there is no room). Nothing moves while the mouse button is held (a drag).
local GAP = 8
local function onScreen(f)
  if not (f and f:IsShown()) then return nil end
  local l, b, w, h = f:GetLeft(), f:GetBottom(), f:GetWidth(), f:GetHeight()
  if not (l and b and w and h) then return nil end
  local sc = f:GetEffectiveScale()
  return { l = l * sc, b = b * sc, r = (l + w) * sc, t = (b + h) * sc, s = sc }
end
local function hits(a, c) return a and c and a.l < c.r and c.l < a.r and a.b < c.t and c.b < a.t end
local function screenSize()
  local sc = UIParent:GetEffectiveScale()
  return UIParent:GetWidth() * sc, UIParent:GetHeight() * sc
end
-- moves f by dx, dy screen pixels, kept inside the screen, on its own anchor point
local function shift(f, a, dx, dy)
  local sw, sh = screenSize()
  if a.l + dx < 0 then dx = -a.l elseif a.r + dx > sw then dx = sw - a.r end
  if a.b + dy < 0 then dy = -a.b elseif a.t + dy > sh then dy = sh - a.t end
  if dx == 0 and dy == 0 then return end
  local p, rel, rp, x, y = f:GetPoint(1)
  if not p then return end
  f:ClearAllPoints()
  f:SetPoint(p, rel or UIParent, rp or p, (x or 0) + dx / a.s, (y or 0) + dy / a.s)
end
local function keepApart()
  if IsMouseButtonDown and IsMouseButtonDown("LeftButton") then return end
  local mw, tw, dw = getglobal("OctoGear_Meter"), getglobal("OctoGear_Threat"), getglobal("OctoGear_Dot")
  local m, t = onScreen(mw), onScreen(tw)
  if hits(m, t) then
    local _, sh = screenSize()
    local g = GAP * t.s
    if m.t + g + (t.t - t.b) <= sh then shift(tw, t, 0, (m.t + g) - t.b)
    else shift(tw, t, 0, (m.b - g) - t.t) end
    t = onScreen(tw)
  end
  local d = onScreen(dw)
  if not d then return end
  local others = {}
  if m then table.insert(others, m) end
  if t then table.insert(others, t) end
  for _, o in ipairs(others) do
    if hits(d, o) then
      local g = GAP * d.s
      if o.l - g - (d.r - d.l) >= 0 then shift(dw, d, (o.l - g) - d.r, 0)
      else shift(dw, d, (o.r + g) - d.l, 0) end
      d = onScreen(dw)
    end
  end
end
U.KeepWindowsApart = keepApart   -- tests
local keeper = CreateFrame("Frame")
local nextK = 0
keeper:SetScript("OnUpdate", function()
  local now = GetTime()
  if now < nextK then return end
  nextK = now + 0.25
  keepApart()
end)
-- runs while any of the three windows can show (Haki's lines move with Dots)
OG_Switch.Add({ "meter", "threat", "dot" }, keeper)
