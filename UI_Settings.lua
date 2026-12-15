-- OctoGear 7.0 test: Settings tab in the approved option B (Geo 10 Dec, canvas B2/B3/B4).
-- A left list (200 px, divider on its right) picks the page: General (three columns), OGMeter, OGThreat or OGDot.
-- The card of a window page is 520 px wide, with its preview under it. Settings that already work are wired;
-- the NEW ones in the mock are drawn as approved but do nothing yet. Sizes in px are drag bars with the Window size
-- slider's look (Geo 11 Dec); counts and % stay chips.

local U = OG_UI
local NAV_W = 200
local PAGE_X = NAV_W + 20                      -- 220: the right side starts here
local GEN_W = U.BODY_W - PAGE_X                -- 898
local COLW = math.floor((GEN_W - 2 * 28) / 3)  -- 280: General's columns
local CARD_W = 450
-- Geo 11 Dec: each preview is the real window at its real size, so it sits beside the card (under it, the Meter
-- at 10 rows would not fit the 514 px page). Column: 16 px gap, 432 px = the widest Dot window (400) + 16 each side.
local PV_X = CARD_W + 16
local PV_W = GEN_W - PV_X
local ROW_H = 34                               -- every row: min-height 34 (mock)
local ROW_GAP = 6                              -- margin-top 6 between rows (mock)
local CHIP_GAP = 5                             -- gap between chips (mock)

-- line heights of the board's text styles (CSS line-height × size), used to stack blocks like the board
U.LH = { ct = 21, nt = 17.5, lbl = 16, t14 = 17 }

local function stack(col)
  local y = 0
  return function(region, h, gap, x)
    region:ClearAllPoints()
    region:SetPoint("TOPLEFT", col, "TOPLEFT", x or 0, -y)
    if region.SetHeight and h then region:SetHeight(h) end
    y = y + h + (gap or 0)
    return y
  end
end
U.Stack = stack

-- window names are names, the same in every language (Geo 11 Dec): "Threat" stays Threat in French, not Menace
local NAMES = { Meter = true, Threat = true, Dots = true, Haki = true, Rings = true }
local function cardTitle(parent, text) local t = U.Text(parent, "sc", 17, U.C.fg); t:SetText(NAMES[text] and text or OG_L(text)); return t end
local function note(parent, text) local t = U.Text(parent, "sans", 12.5, U.C.muted); t:SetText(text and text ~= "" and OG_L(text) or ""); return t end
local function label(parent, text, w)
  local t = U.Text(parent, "sansB", 12, U.C.muted); t:SetText(OG_Upper(OG_L(text))); if w then t:SetWidth(w) end; return t
end

-- 6.1.7 (O32): the update banner's texts, one place each. 6.1.8 (O33): English keys, shown through OG_L
U.T_UPD_BANNER = "Show minimap strip"   -- 6.1.7 (item 14): one switch for the whole strip
-- 6.1.7 (item 14): with the strip off, these go to chat (one place each, for French later)
U.T_STRIP_REC = "Recording \"%s\" (since %s)."
U.T_STRIP_PAUSE = "Paused \"%s\" at %s. It stops after 5 minutes outside."
U.T_STRIP_SCAN = "Item scan started at item %s of %s. /og stop pauses it."
U.T_UPD_CHAT = "OctoGear %s is out (you have %s). See Settings to update."
U.T_UPD_ROW = "Update %s"
U.T_UPD_YOU = "you %s"

local P = {}   -- the page's parts, filled by build
U.SettingsParts = P   -- tests

-- ---------- Recording (General) and the Meter's Players nearby ----------
local SWITCHES = {
  { "Gear check", "Nearby players, out of combat",
    function() return not (OctoGearDB and OctoGearDB.gearOff) end,
    function(on) if OctoGearDB then OctoGearDB.gearOff = (not on) and true or nil end end },
  { "Chat record", "Saved apart from fight logs",
    function() local a = OG_ChatState and OG_ChatState(); return a end,
    function(on) if OG_ChatSet then OG_ChatSet("on", on) end end },
  { "Chat log file", "Logs/WoWChatLog.txt",
    function() if not OG_ChatState then return false end local _, b = OG_ChatState(); return b end,
    function(on) if OG_ChatSet then OG_ChatSet("file", on) end end },
  -- 7.0 test (O47, Geo 10 Dec): the live meter counts only your group unless this is on (shown on OGMeter)
  { "Players nearby", "Count players outside your group",
    function() return OctoGearDB and OctoGearDB.meter and OctoGearDB.meter.nearby and true or false end,
    function(on) if OctoGearDB then OctoGearDB.meter = OctoGearDB.meter or {}; OctoGearDB.meter.nearby = on and true or nil end end },
}
local GENERAL_SWITCHES = 3

-- ---------- small controls ----------
-- an On/Off toggle: a 36 x 20 round pill (epic when on, line when off) with a 14 px white knob
local function toggle(parent, onClick)
  local t = CreateFrame("Button", nil, parent)
  t:SetWidth(36); t:SetHeight(20)
  t.onF = CreateFrame("Frame", nil, t); t.onF:SetAllPoints(t); U.Box(t.onF, { r = 10, fill = U.C.epic })
  t.offF = CreateFrame("Frame", nil, t); t.offF:SetAllPoints(t); U.Box(t.offF, { r = 10, fill = U.C.line })
  -- a full 16 px circle, 2 px from the pill's edge on every side, drawn above the pill (Geo 11 Dec: it was cut flat)
  t.knob = CreateFrame("Frame", nil, t); t.knob:SetWidth(16); t.knob:SetHeight(16)
  if t.knob.SetFrameLevel and t.GetFrameLevel then t.knob:SetFrameLevel((t:GetFrameLevel() or 1) + 4) end
  U.Box(t.knob, { r = 8, fill = U.C.white })
  function t:SetPicked(on)
    self.on = on and true or false
    if self.on then self.onF:Show(); self.offF:Hide() else self.onF:Hide(); self.offF:Show() end
    self.knob:ClearAllPoints()
    if self.on then self.knob:SetPoint("RIGHT", t, "RIGHT", -2, 0) else self.knob:SetPoint("LEFT", t, "LEFT", 2, 0) end
  end
  U.OnClick(t, function() if onClick then onClick(not t.on) end end)
  return t
end

-- a size drag bar with the Window size slider's look (U.SizeSlider): a 6 px track (radius 3), the fill in your class
-- colour, a 12 px round thumb, the value in px at the right end. Drag, click or wheel; onSet(v) runs when let go.
local function sizeBar(parent, lo, hi, step, v0, onSet, unit)
  local w, vw = 240, 52
  local s = CreateFrame("Frame", nil, parent); s:SetWidth(w); s:SetHeight(24)
  local tw = w - 6 - 6 - vw
  s.track = CreateFrame("Frame", nil, s); s.track:SetWidth(tw); s.track:SetHeight(6); s.track:SetPoint("LEFT", s, "LEFT", 6, 0)
  U.Box(s.track, { r = 3, fill = U.C.rowline })
  s.fill = CreateFrame("Frame", nil, s.track); s.fill:SetPoint("LEFT", s.track, "LEFT", 0, 0); s.fill:SetHeight(6); s.fill:SetWidth(6)
  U.Box(s.fill, { r = 3, fill = U.classHex() })
  s.thumb = CreateFrame("Frame", nil, s); s.thumb:SetWidth(12); s.thumb:SetHeight(12)
  if s.thumb.SetFrameLevel and s.track.GetFrameLevel then s.thumb:SetFrameLevel((s.track:GetFrameLevel() or 1) + 3) end
  U.Box(s.thumb, { r = 6, fill = U.C.fg })
  s.val = U.Text(s, "mono", 13, U.C.fg); s.val:SetJustifyH("RIGHT"); s.val:SetPoint("RIGHT", s, "RIGHT", 0, 0)
  local function clamp(v)
    v = lo + math.floor(((v or lo) - lo) / step + 0.5) * step
    if v < lo then v = lo elseif v > hi then v = hi end
    return v
  end
  function s:SetValue(v)
    v = clamp(v); self.v = v
    local x = math.floor((v - lo) / (hi - lo) * tw + 0.5)
    self.fill:SetWidth(math.max(6, x))
    self.thumb:ClearAllPoints(); self.thumb:SetPoint("CENTER", self.track, "LEFT", x, 0)
    self.val:SetText(v .. " " .. (unit or "px"))
  end
  local function fromCursor()
    local cx = GetCursorPosition()
    local l = s.track:GetLeft()
    if not cx or not l then return s.v end
    return clamp(lo + (cx / s.track:GetEffectiveScale() - l) / tw * (hi - lo))
  end
  s:EnableMouse(true)
  s:SetScript("OnMouseDown", function() this.drag = true; this:SetValue(fromCursor()) end)
  s:SetScript("OnUpdate", function() if this.drag then local v = fromCursor(); if v ~= this.v then this:SetValue(v); if onSet then onSet(v) end end end end)   -- the window and preview follow while you drag
  s:SetScript("OnMouseUp", function() this.drag = nil; if onSet then onSet(this.v) end; U.RefreshSettings() end)
  if s.EnableMouseWheel then s:EnableMouseWheel(true) end
  s:SetScript("OnMouseWheel", function()
    this:SetValue((this.v or lo) + (arg1 or 0) * step); if onSet then onSet(this.v) end
  end)
  s:SetValue(v0)
  return s
end

-- a row of number chips at the right of a row, centred on it; onPick(value) runs on a click;
-- picked is the value shown as on. Returns a table: value -> chip. Chips with no onPick are drawn only.
local function chips(row, opts, picked, onPick)
  local g = CreateFrame("Frame", nil, row); g:SetHeight(28)
  local out, prev, total = {}, nil, 0
  for _, o in ipairs(opts) do
    local v = o[1]
    local ch = U.Chip(g, o[2], function() if onPick then onPick(v) end U.RefreshSettings() end)
    if prev then ch:SetPoint("LEFT", prev, "RIGHT", CHIP_GAP, 0) else ch:SetPoint("LEFT", g, "LEFT", 0, 0) end
    total = total + (ch:GetWidth() or 0) + (prev and CHIP_GAP or 0)
    ch:SetPicked(v == picked)
    out[v] = ch; prev = ch
  end
  g:SetWidth(total); g:SetPoint("RIGHT", row, "RIGHT", 0, 0)
  return out
end

-- a small number box (Geo 11 Dec): chip look, type a number, Enter sets it. hint shows while empty.
local function numBox(parent, w, letters, hint, onEnter)
  local e = CreateFrame("EditBox", nil, parent); e:SetWidth(w); e:SetHeight(28)
  e.box = U.Box(e, { r = 14, fill = U.C.panel, line = U.C.line })
  if e.SetAutoFocus then e:SetAutoFocus(false) end
  if e.SetNumeric then e:SetNumeric(true) end
  if e.SetMaxLetters then e:SetMaxLetters(letters) end
  if e.SetFont then e:SetFont(U.FONT.mono or U.FONT.sans, 12.5) end
  if e.SetTextColor then e:SetTextColor(U.hex(U.C.fg)) end
  if e.SetJustifyH then e:SetJustifyH("CENTER") end
  if e.SetTextInsets then e:SetTextInsets(4, 4, 0, 0) end
  e.hint = U.Text(e, "sansM", 12.5, U.C.muted); e.hint:SetText(hint or ""); e.hint:SetPoint("CENTER", e, "CENTER", 0, 0)
  e:SetScript("OnEnterPressed", function() local v = tonumber(this:GetText()); if v then onEnter(v) end; this:ClearFocus() end)
  e:SetScript("OnEscapePressed", function() this:ClearFocus(); U.RefreshSettings() end)
  e:SetScript("OnEditFocusGained", function() this.hint:Hide() end)
  e:SetScript("OnEditFocusLost", function() U.RefreshSettings() end)
  return e
end

-- one card row: a title (with NEW when the mock shows it), an optional sub line, and the control at the right
-- (ctl(rowFrame) places it, centred on the row as in the mock's align-items: center)
local function cardRow(inner, put, title, sub, isNew, ctl)
  local r = CreateFrame("Frame", nil, inner); r:SetWidth(CARD_W - 32); r:SetHeight(ROW_H)
  local l = U.Text(r, "sansM", 14, U.C.fg); l:SetText(OG_L(title))
  if sub then
    -- title (17) + sub line (15) as one 32 px block, centred on the 34 px row like the control
    l:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -1)
    local s = U.Text(r, "sans", 12, U.C.muted); s:SetText(OG_L(sub)); s:SetPoint("TOPLEFT", r, "TOPLEFT", 0, -18)
  else
    l:SetPoint("LEFT", r, "LEFT", 0, 0)   -- one line: on the control's centre line, no empty space under it
  end
  if ctl then ctl(r) end
  put(r, ROW_H, ROW_GAP)
  return r
end

-- a window's card: a box 520 px wide, title + note, the rows (filled by rowsFn(inner, put)); returns the y under it
local function card(page, y, title, text, rowsFn)
  local box = CreateFrame("Frame", nil, page); box:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -y); box:SetWidth(CARD_W)
  U.Box(box, { r = 8, fill = U.C.panel, line = U.C.line })
  local inner = CreateFrame("Frame", nil, box); inner:SetPoint("TOPLEFT", box, "TOPLEFT", 16, -14); inner:SetWidth(CARD_W - 32)
  local place = stack(inner)
  local bottom = 0   -- the y under the last thing placed (each row adds ROW_GAP after itself)
  local function put(region, h, gap) bottom = place(region, h, gap); return bottom end
  put(cardTitle(inner, title), U.LH.ct, 0)
  if text and text ~= "" then put(note(inner, text), U.LH.nt, 4) end
  rowsFn(inner, put)
  inner:SetHeight(bottom); box:SetHeight(bottom + 14 + 14)
  return y + bottom + 14 + 14 + 6   -- 6 px under the card, where the preview's label starts
end

-- the preview: a label, then a plain dark panel 520 px wide. The content (cw x ch) sits centred in the panel,
-- with at least 16 px on every side (the mock's padding). drawFn(content) places the bars.
local function preview(page, key, make)
  local lab = label(page, "Preview"); lab:SetPoint("TOPLEFT", page, "TOPLEFT", PV_X, 0)
  local top = U.LH.lbl + 4
  local pv = CreateFrame("Frame", nil, page); pv:SetPoint("TOPLEFT", page, "TOPLEFT", PV_X, -top); pv:SetWidth(PV_W)
  U.Box(pv, { r = 8, fill = U.C.bg, line = U.C.line })
  local c = make and make(pv)
  if not c then pv:SetHeight(64); return top + 64 end
  c:SetPoint("CENTER", pv, "CENTER", 0, 0)
  if c.EnableMouse then c:EnableMouse(false) end
  local pr = { pv = pv, c = c, top = top }
  function pr:Refresh()
    self.c:Refresh()
    self.pv:SetHeight(math.floor(self.c:GetHeight() + 32 + 0.5))
    P.pageBottom[key] = math.max(P.cardBottom[key] or 0, self.top + self.pv:GetHeight())
  end
  P.previews[key] = pr
  pr:Refresh()
  return P.pageBottom[key]
end
-- "What it does" under a window's card (Geo 11 Dec): one place for every explanation, in the card's row order,
-- then a few extra tips. The rows themselves carry no grey line (it was said twice). Plain words, one line each.
-- items: { term, text }; the term in white, the rest grey, wrapped to the card's width. Returns the y under it.
local function howTo(page, y, items)
  local lab = label(page, "What it does"); lab:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -y)
  y = y + U.LH.lbl + 6
  for _, it in ipairs(items) do
    local t = U.Text(page, "sans", 12.5, U.C.muted)
    local txt = "|cffe4e8f1" .. OG_L(it[1]) .. "|r  " .. OG_L(it[2])
    t:SetWidth(CARD_W); t:SetJustifyH("LEFT"); if t.SetJustifyV then t:SetJustifyV("TOP") end
    t:SetText(txt)
    local n = math.max(1, U.TextLines(t, txt, CARD_W))
    t:SetHeight(n * 16 + 2); t:SetPoint("TOPLEFT", page, "TOPLEFT", 0, -y)
    y = y + n * 16 + 2
  end
  return y
end

-- previews redraw only when a setting changes (sample data: nothing to follow during a fight)
local function refreshPreview(key)
  local pr = P.previews and P.previews[key]
  if pr then pr:Refresh() end
end

-- ---------- pages ----------
local function buildGeneral(page)
  local c1 = CreateFrame("Frame", nil, page); c1:SetPoint("TOPLEFT", PAGE_X, 0); c1:SetWidth(COLW); c1:SetHeight(U.BODY_H)
  local c2 = CreateFrame("Frame", nil, page); c2:SetPoint("TOPLEFT", PAGE_X + COLW + 28, 0); c2:SetWidth(COLW); c2:SetHeight(U.BODY_H)
  local c3 = CreateFrame("Frame", nil, page); c3:SetPoint("TOPLEFT", PAGE_X + 2 * (COLW + 28), 0); c3:SetWidth(GEN_W - 2 * (COLW + 28)); c3:SetHeight(U.BODY_H)
  P.cols = { c1, c2, c3 }
  P.genPage = page

  -- column 1: Recording (its three switches), then Report
  local put = stack(c1)
  put(cardTitle(c1, "Recording"), U.LH.ct, 12)
  P.sw = {}
  for i = 1, GENERAL_SWITCHES do
    local sw = SWITCHES[i]
    local rowF = CreateFrame("Frame", nil, c1); rowF:SetWidth(COLW)
    local idx = i
    local off = U.Chip(rowF, OG_L("Off"), function() SWITCHES[idx][4](false); U.RefreshSettings() end)   -- 15 Dec (Geo): works in combat
    off:SetPoint("RIGHT", rowF, "RIGHT", 0, 0)
    local on = U.Chip(rowF, OG_L("On"), function() SWITCHES[idx][4](true); U.RefreshSettings() end)
    on:SetPoint("RIGHT", off, "LEFT", -6, 0)
    local l = label(rowF, sw[1]); l:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, 0)
    local n = note(rowF, sw[2]); n:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, -U.LH.lbl)
    n:SetWidth(COLW - (on:GetWidth() or 0) - 6 - (off:GetWidth() or 0) - 12); n:SetJustifyH("LEFT")
    P.recBottom = put(rowF, U.LH.lbl + U.LH.nt, 12)
    P.sw[i] = { on = on, off = off, note = n }
  end

  -- the Report block sits under Recording (6.1.4, spec S5)
  local W3 = COLW
  P.repLine = U.Rect(c1, "BORDER", U.C.line); P.repLine:SetHeight(1); P.repLine:SetWidth(COLW)
  P.repLine:SetPoint("TOPLEFT", c1, "TOPLEFT", 0, -(P.recBottom + 12))
  local R = CreateFrame("Frame", nil, c1); R:SetWidth(W3); R:SetHeight(200)
  P.rep = R
  R.top = P.recBottom + 12 + 1 + 10
  R:SetPoint("TOPLEFT", c1, "TOPLEFT", 0, -R.top)
  local rput = stack(R)
  rput(cardTitle(R, "Report"), U.LH.ct, 6)
  R.note = note(R, "A file of the spells and items OctoGear saw, for Geomaster.")
  R.note:SetWidth(W3); R.note:SetJustifyH("LEFT"); R.note:SetJustifyV("TOP")
  R.noteH = math.max(1, U.TextLines(R.note, R.note:GetText(), W3)) * U.LH.nt
  rput(R.note, R.noteH, 6)
  R.btn = U.Button(R, "small", OG_L("Make report"), function()
    if U.InCombat() then return end
    if OG_Report then OG_Report() end
    U.RefreshReportBlock()
  end)
  rput(R.btn, 24, 6)
  R.lbl = label(R, "Saved to · game folder")
  rput(R.lbl, U.LH.lbl, 6)
  R.box = CreateFrame("Frame", nil, R); R.box:SetWidth(W3)
  U.Box(R.box, { r = 6, fill = U.C.panel, line = U.C.line })
  R.path = U.Text(R.box, "mono", 12, U.C.fg); R.path:SetJustifyH("LEFT")
  R.path:SetWidth(W3 - 2 * 10 - 2); R.path:SetHeight(16)
  R.path:SetPoint("LEFT", 10 + 1, U.DY(R.path))
  R.box:EnableMouse(true)
  R.box:SetScript("OnEnter", function()
    if not R.pathCut then return end
    GameTooltip:SetOwner(this, "ANCHOR_TOPLEFT"); GameTooltip:SetText(R.pathFull or "", 1, 1, 1, 1, true); GameTooltip:Show()
  end)
  R.box:SetScript("OnLeave", function() GameTooltip:Hide() end)
  rput(R.box, 28, 6)
  R.hint = note(R, "Type /reload first"); R.hint:SetJustifyH("RIGHT")
  R.hint:SetPoint("RIGHT", R.lbl, "LEFT", W3, 0); R.hint:Hide()
  R.last = note(R, "")
  R.last:SetWidth(W3); R.last:SetJustifyH("LEFT")
  R.y = rput(R.last, U.LH.nt, 0)
  R:SetHeight(R.y)
  P.col1Bottom = R.top + R.y
  R.tick = 0
  R:SetScript("OnUpdate", function()
    this.tick = this.tick + (arg1 or 0)
    if this.tick < 0.25 then return end
    this.tick = 0
    local running = OG_ReportState and OG_ReportState()
    if running or this.wasRunning then U.RefreshReportBlock() end
    this.wasRunning = running
  end)

  -- column 2: Item scan, then Minimap strip, then Site upload
  put = stack(c2)
  put(cardTitle(c2, "Item scan"), U.LH.ct, 12)
  P.scanText = U.Text(c2, "sans", 14, U.C.fg); P.scanText:SetWidth(COLW)
  put(P.scanText, U.LH.t14, 12)
  local btns = CreateFrame("Frame", nil, c2); btns:SetWidth(COLW)
  local scanNew = U.Button(btns, "small", OG_L("Scan new"), function() if U.InCombat() then return end if OG_ScanNew then OG_ScanNew() end U.RefreshSettings(); U.RefreshStrip() end)
  scanNew:SetPoint("LEFT", 0, 0)
  local over = U.Button(btns, "smallgrey", OG_L("Start over"), function() if U.InCombat() then return end if OG_ScanRestart then OG_ScanRestart() end U.RefreshSettings(); U.RefreshStrip() end)
  over:SetPoint("LEFT", scanNew, "RIGHT", 8, 0)
  put(btns, 24, 12)
  local sp = CreateFrame("Frame", nil, c2); sp:SetWidth(COLW)
  local sl = label(sp, "Speed", 70); sl:SetPoint("LEFT", 0, 0)
  P.speed = {}
  local prev
  for _, n in ipairs({ 2, 4, 8 }) do
    local v = n
    local ch = U.Chip(sp, OG_L("%d / s", n), function() if OG_ScanSpeed then OG_ScanSpeed(v) end U.RefreshSettings() end)
    if prev then ch:SetPoint("LEFT", prev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 76, 0) end
    prev = ch
    P.speed[n] = ch
  end
  put(sp, 28, 12)
  put(note(c2, "Items per second"), U.LH.nt, 12)
  local function wrapNote(text) local n = note(c2, text); n:SetWidth(COLW); n:SetJustifyH("LEFT"); n:SetJustifyV("TOP"); return n end
  local function noteH(n) return math.max(1, U.TextLines(n, n:GetText(), COLW)) * U.LH.nt end
  put(cardTitle(c2, "Minimap strip"), U.LH.ct, 8)
  local n1 = wrapNote("Shows recording, uploads and updates."); put(n1, noteH(n1), 10)
  local ub2 = CreateFrame("Frame", nil, c2); ub2:SetWidth(COLW)
  local ul = label(ub2, U.T_UPD_BANNER, 160); ul:SetPoint("LEFT", 0, 0)
  P.bannerOn = U.Chip(ub2, OG_L("On"), function() U.SetStripOn(true); U.RefreshSettings() end)
  P.bannerOn:SetPoint("LEFT", 166, 0)
  P.bannerOff = U.Chip(ub2, OG_L("Off"), function() U.SetStripOn(false); U.RefreshSettings() end)
  P.bannerOff:SetPoint("LEFT", P.bannerOn, "RIGHT", 6, 0)
  P.bannerRow = ub2
  put(ub2, 28, 6)
  local mb = CreateFrame("Frame", nil, c2); mb:SetWidth(COLW)
  P.move = U.Button(mb, "button", OG_L("Move strip"), function()
    U.stripUnlocked = not U.stripUnlocked
    P.move:SetLabel(OG_L(U.stripUnlocked and "Done" or "Move strip"))
    P.move.lit = U.stripUnlocked; P.move:Paint()
    if U.RefreshStrip then U.RefreshStrip() end
  end)
  P.move:SetPoint("LEFT", 0, 0)
  put(mb, 30, 12)
  put(cardTitle(c2, "Site upload"), U.LH.ct, 6)   -- 6 (was 8): room for the About line under it (Geo 11 Dec)
  local n2 = wrapNote("Saves your gear, bags, bank and talents for the site."); put(n2, noteH(n2), 10)
  local sb = CreateFrame("Frame", nil, c2); sb:SetWidth(COLW)
  P.save = U.Button(sb, "button", OG_L("Save now"), function() if U.InCombat() then return end if OG_SaveAll then OG_SaveAll() end end)
  P.save:SetPoint("LEFT", 0, 0)
  put(sb, 30, 10)
  P.lastUp = note(c2, "")
  P.col2Bottom = put(P.lastUp, U.LH.nt, 0)

  -- column 3: DLL, then Up to date, Window size, Language
  put = stack(c3)
  put(cardTitle(c3, "DLL"), U.LH.ct, 8)
  P.dll = {}
  for i = 1, 7 do
    local r = CreateFrame("Frame", nil, c3); r:SetWidth(c3:GetWidth())
    U.HLine(r, 35, U.C.rowline)
    r.tag = U.Tag(r); r.tag:SetPoint("LEFT", 0, 0)
    r.name = U.Text(r, "sans", 14, U.C.fg)
    r.ver = U.Text(r, "mono", 13, U.C.ver); r.ver:SetPoint("RIGHT", 0, 0); r.ver:SetJustifyH("RIGHT")
    put(r, 36, 0)
    P.dll[i] = r
  end
  local X3 = CreateFrame("Frame", nil, c3); X3:SetWidth(c3:GetWidth())
  P.c3x = X3
  local xput = stack(X3)
  local ub = CreateFrame("Frame", nil, X3); ub:SetWidth(c3:GetWidth())
  P.upd = U.Button(ub, "update", OG_L("Up to date"), function() if U.ShowUpdateBox then U.ShowUpdateBox() end end)
  P.upd:SetPoint("LEFT", 0, 0)
  xput(ub, 30, 12)
  xput(cardTitle(X3, "Window size"), U.LH.ct, 8)
  P.size = U.SizeSlider(X3, c3:GetWidth())
  xput(P.size, 24, 12)
  local lr = CreateFrame("Frame", nil, X3); lr:SetWidth(c3:GetWidth())
  local ll = label(lr, "Language", 80); ll:SetPoint("LEFT", 0, 0)
  P.langLbl = ll
  P.lang = {}
  local lprev
  for _, o in ipairs({ { "auto", OG_L("Auto") }, { "en", "English" }, { "fr", "Français" } }) do
    local v = o[1]
    local ch = U.Chip(lr, o[2], function()
      if type(OctoGearDB) == "table" then OctoGearDB.lang = (v ~= "auto") and v or nil end
      U.RefreshSettings()
    end)
    if lprev then ch:SetPoint("LEFT", lprev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 86, 0) end
    lprev = ch
    P.lang[v] = ch
  end
  X3.h = xput(lr, 28, 0)
  P.reload = U.Button(lr, "small", OG_L("Reload"), function() if ReloadUI then ReloadUI() end end)   -- 15 Dec (Geo): works in combat too
  P.reload:SetPoint("LEFT", 0, 0); P.reload:Hide()
  P.reload.tip, P.reload.tipLine = OG_L("Language"), OG_L("Applies after a reload.")
  X3:SetHeight(X3.h)
end

-- Geo 12 Dec: each window page's On switch, on the card's top line, right of the title ("On" + the switch; as its own
-- row it pushed three pages past the 514 px body). Off is fully off (OG_Switch in Meter.lua): no events, no timers.
P.on = {}
local function onSwitch(inner, feat)
  local t = toggle(inner, function(on)
    OG_Switch.Set(feat, on)
    U.RefreshSettings()
  end)
  t:SetPoint("RIGHT", inner, "TOPRIGHT", 0, -math.floor(U.LH.ct / 2 + 0.5))
  local l = U.Text(inner, "sansM", 14, U.C.fg); l:SetText(OG_L("On (switch)"))
  l:SetPoint("RIGHT", t, "LEFT", -10, 0)
  P.on[feat] = t
end

-- OGMeter: the live meter's card and preview (B2)
local function buildMeter(page)
  local M = OG_Meter
  local f = CreateFrame("Frame", nil, page); f:SetPoint("TOPLEFT", PAGE_X, 0); f:SetWidth(GEN_W); f:SetHeight(U.BODY_H)
  P.meterPage = f
  local y = card(f, 0, "Meter", nil, function(inner, put)
    onSwitch(inner, "meter")
    cardRow(inner, put, "Meter window", nil, false, function(r)
      P.meterAuto = toggle(r, function(on) M.DB().auto = (not on) and false or nil; U.RefreshSettings() end)
      P.meterAuto:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Players nearby", nil, false, function(r)
      P.meterNear = toggle(r, function(on) SWITCHES[4][4](on); U.RefreshSettings() end)
      P.meterNear:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Rows shown", nil, true, function(r)
      -- your own number (Geo 11 Dec): a small box after the chips, 3-14, Enter to set
      local function pick(v)
        v = math.max(M.ROWS_MIN, math.min(M.ROWS_MAX, math.floor(v)))
        M.DB().rows = (v ~= 10) and v or nil; M.Redraw(); U.RefreshSettings()
      end
      local e = numBox(r, 48, 2, "#", pick); e:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      P.meterOwn = e
      P.meterRows = chips(r, { { 5, "5" }, { 8, "8" }, { 10, "10" } }, M.Rows(), function(v) pick(v) end)
      local _, any = next(P.meterRows)
      local g = any and any:GetParent()
      if g then g:ClearAllPoints(); g:SetPoint("RIGHT", e, "LEFT", -CHIP_GAP, 0) end
    end)
    cardRow(inner, put, "Bar height", nil, true, function(r)
      P.meterBar = sizeBar(r, 16, 24, 1, M.BarH(), function(v) M.DB().bar = (v ~= 20) and v or nil; M.Redraw(); refreshPreview("meter") end)
      P.meterBar:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Window position", nil, false, function(r)
      local b = U.Button(r, "small", OG_L("Move"), function() if M and M.Show then M.Show(false) end end)   -- shows it: drag it
      b:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
  end)
  P.cardBottom.meter = howTo(f, y + 10, {
    { "Meter window", "Opens by itself when a group, dungeon or raid fight starts, and on world bosses." },
    { "Players nearby", "Also counts players outside your group that your combat log sees (about 40 yards)." },
    { "Rows shown", "How many players the window lists. Pick one or type your own (3 to 14), then Enter." },
    { "Bar height", "The height of each bar." },
    { "Window position", "Move opens the window so you can drag it." },
    { "Current / Overall", "This fight only, or everything since you last pressed Clear." },
    { "Bars", "Hover one for that player's top spells. Click it to open Fights." },
  })
  preview(f, "meter", M and M.Preview)
end

-- OGThreat: the threat window's card and preview (B3)
local function buildThreat(page)
  local T = OG_Threat
  local f = CreateFrame("Frame", nil, page); f:SetPoint("TOPLEFT", PAGE_X, 0); f:SetWidth(GEN_W); f:SetHeight(U.BODY_H)
  P.threatPage = f
  P.thr = {}
  local y = card(f, 0, "Threat", nil, function(inner, put)
    onSwitch(inner, "threat")
    cardRow(inner, put, "Threat window", nil, false, function(r)
      P.thr.auto = toggle(r, function(on)
        if T and T.DB then if on then T.DB().auto = nil else T.DB().auto = false end end
        U.RefreshSettings(); if T and T.Redraw then T.Redraw() end
      end)
      P.thr.auto:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Tank mode", nil, false, function(r)
      P.thr.tank = toggle(r, function(on)
        if T and T.SetTank then T.SetTank(on) end
        U.RefreshSettings(); if T and T.Redraw then T.Redraw() end
      end)
      P.thr.tank:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Rows shown", nil, true, function(r)
      P.thrRows = chips(r, { { 5, "5" }, { 8, "8" } }, T.Rows(), function(v) T.DB().rows = (v ~= 8) and v or nil; T.Redraw() end)
    end)
    cardRow(inner, put, "Warn at", nil, true, function(r)
      P.thrWarn = chips(r, { { 70, "70 %" }, { 80, "80 %" }, { 90, "90 %" } }, T.Warn(), function(v)
        T.DB().warn = (v ~= 80) and v or nil; T.Redraw()
      end)
    end)
    cardRow(inner, put, "Class colours", nil, false, function(r)
      P.thr.cls = toggle(r, function(on)
        if T and T.DB then if on then T.DB().cls = nil else T.DB().cls = false end end
        U.RefreshSettings(); if T and T.Redraw then T.Redraw() end
      end)
      P.thr.cls:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    cardRow(inner, put, "Window position", nil, false, function(r)
      local b = U.Button(r, "small", OG_L("Move"), function() if T and T.Show then T.Show(false) end end)   -- shows it: drag it
      b:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
  end)
  P.cardBottom.threat = howTo(f, y + 10, {
    { "Threat window", "Opens by itself in group fights on elites and bosses." },
    { "Tank mode", "Adds \"Mobs you hold\": each mob you tank and who is closest to taking it. Click one to target it." },
    { "Rows shown", "How many players the list shows." },
    { "Warn at", "Your line at the bottom turns orange from this %." },
    { "Window position", "Move opens the window so you can drag it." },
    { "Class colours", "Each player's bar in their class colour. Off: yellow is safe, orange is getting close, red is the tank." },
  })
  preview(f, "threat", T and T.Preview)
end

-- OGDot: the Dot window's card and preview (B4). Dot window, Above health bars and the three sizes are wired;
-- Other players' debuffs is drawn only.
local function buildDot(page)
  local D = OG_Dot
  local f = CreateFrame("Frame", nil, page); f:SetPoint("TOPLEFT", PAGE_X, 0); f:SetWidth(GEN_W); f:SetHeight(U.BODY_H)
  P.dotPage = f
  P.dot = {}
  P.dotSize = {}
  local DSW = {
    { "Dots window", nil, "win" },
    { "Above health bars", nil, "plates" },
  }
  -- label, sub line, DB key, default, min, max, step (drag bars: the mock's chip range, Geo 11 Dec)
  local SZ = {
    { "Icon size", nil, "icon", 32, 28, 40, 1 },
    { "Window width", nil, "width", 320, 260, 400, 10 },
    { "Above bars", nil, "plate", 40, 32, 48, 1 },
  }
  local y = card(f, 0, "Dots", nil, function(inner, put)
    onSwitch(inner, "dot")
    for _, sw in ipairs(DSW) do
      local key = sw[3]
      cardRow(inner, put, sw[1], sw[2], false, function(r)
        local t = toggle(r, function(on)
          if D and D.DB then if on then D.DB()[key] = nil else D.DB()[key] = false end end
          U.RefreshSettings(); if D and D.OnChange then D.OnChange() end
        end)
        t:SetPoint("RIGHT", r, "RIGHT", 0, 0)
        P.dot[key] = { on = t, off = t }
        if key == "plates" then
          -- how far away health bars show (Nampower), in yards, left of the switch
          local e = numBox(r, 52, 3, "", function(v) if D.SetBarDistance then D.SetBarDistance(v) end; U.RefreshSettings() end)
          e:SetPoint("RIGHT", t, "LEFT", -40, 0)
          e.unit = U.Text(r, "sans", 12, U.C.muted); e.unit:SetText(OG_L("yd")); e.unit:SetPoint("LEFT", e, "RIGHT", 6, 0)
          P.dotDist = e
        end
      end)
    end
    cardRow(inner, put, "Other players' debuffs", nil, false, function(r)
      local t = toggle(r, function(on)
        D.DB().others = (not on) and false or nil
        U.RefreshSettings(); if D.Redraw then D.Redraw() end
      end)
      t:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      P.dot.others = { on = t, off = t }
    end)
    for _, z in ipairs(SZ) do
      local key, def = z[3], z[4]
      cardRow(inner, put, z[1], z[2], false, function(r)
        P.dotSize[key] = sizeBar(r, z[5], z[6], z[7], (D and D.DB and D.DB()[key]) or def, function(val)
          if D and D.DB then D.DB()[key] = (val ~= def) and val or nil end
          if D and D.Redraw then D.Redraw() end
          refreshPreview("dot")
        end)
        P.dotSize[key]:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      end)
    end
    cardRow(inner, put, "Window position", nil, false, function(r)
      local b
      b = U.Button(r, "small", OG_L("Move"), function()
        if D and D.SetMoving then D.SetMoving(not D.moving) end
        b:SetLabel(OG_L(D.moving and "Done" or "Move"))
      end)
      b:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      P.dotMove = b
    end)
  end)
  P.cardBottom.dot = howTo(f, y + 10, {
    { "Dots window", "Opens by itself when you fight. Click a row to target that mob." },
    { "Above health bars", "Icons over enemy bars. Yards: how far bars show." },
    { "Other players' debuffs", "Faded icons: bleeds, Sunder, Faerie Fire." },
    { "Sizes", "Icons, window width and the icons above health bars." },
    { "Window position", "Move shows a frame to drag the window. Done when it's placed." },
    { "Red number", "Under 3 seconds left: recast." },
  })
  preview(f, "dot", D and D.Preview)
end

-- Haki (Geo 11 Dec, mock haki-settings-r1): a background helper, nothing on screen. One card: the yards box shared
-- with Dots (the same Nampower distance), then one switch per part that works. Part 1: boss swing timing.
local function buildHaki(page)
  local H = OG_Haki
  local f = CreateFrame("Frame", nil, page); f:SetPoint("TOPLEFT", PAGE_X, 0); f:SetWidth(GEN_W); f:SetHeight(U.BODY_H)
  P.haki = {}
  local PARTS = { { "Boss swing timing", "swing" }, { "Cast finish", "cast" }, { "Time to kill", "ttk" }, { "Out of mana", "mana" } }
  local y = card(f, 0, "Haki", "Works in the background. Shows nothing.", function(inner, put)
    -- Range: its own row (Geo 11 Dec: on the title line it crowded the note). The same box and number as Dots';
    -- "yd" ends on the switches' right edge.
    onSwitch(inner, "haki")
    local D = OG_Dot
    cardRow(inner, put, "Range", nil, false, function(r)
      local e = numBox(r, 52, 3, "", function(v) if D and D.SetBarDistance then D.SetBarDistance(v) end; U.RefreshSettings() end)
      e.unit = U.Text(r, "sans", 12, U.C.muted); e.unit:SetText(OG_L("yd"))
      if e.unit.SetJustifyH then e.unit:SetJustifyH("RIGHT") end
      e.unit:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      e:SetPoint("RIGHT", r, "RIGHT", -20, 0)
      P.hakiDist = e
    end)
    -- Show on screen (test, off by default) and its background (0-100 %, default 0: none)
    cardRow(inner, put, "Show on screen", nil, false, function(r)
      local t = toggle(r, function(on)
        if H and H.DB then H.DB().show = on and true or nil end
        if H and H.Redraw then H.Redraw() end
        U.RefreshSettings()
      end)
      t:SetPoint("RIGHT", r, "RIGHT", 0, 0)
      P.hakiShow = t
    end)
    cardRow(inner, put, "Background", nil, false, function(r)
      P.hakiBg = sizeBar(r, 0, 100, 5, (H and H.DB and H.DB().bg) or 0, function(val)
        if H and H.DB then H.DB().bg = (val > 0) and val or nil end
        if H and H.Redraw then H.Redraw() end
      end, "%")
      P.hakiBg:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    end)
    for _, pt in ipairs(PARTS) do
      local key = pt[2]
      cardRow(inner, put, pt[1], nil, false, function(r)
        local t = toggle(r, function(on)
          if H and H.DB then if on then H.DB()[key] = nil else H.DB()[key] = false end end
          if H and H.Reset then H.Reset() end
          U.RefreshSettings()
        end)
        t:SetPoint("RIGHT", r, "RIGHT", 0, 0)
        P.haki[key] = t
      end)
    end
  end)
  P.cardBottom.haki = y
  y = howTo(f, y, {
    { "Range", "How far Haki and Dots see. Same number in both." },
    { "Show on screen", "Short lines while you test. Background 0 %: none. Move: Dots › Move." },
    { "Boss swing timing", "When the boss hits next." },
    { "Cast finish", "When an enemy's cast ends." },
    { "Time to kill", "How long your target has left." },
    { "Out of mana", "How long your mana lasts. Who runs out first." },
  })
  P.pageBottom.haki = y
end

-- Rings (Geo 15 Dec): the two ground lines patch-R.mpq draws under the creatures in OG_RINGS. One switch each; the
-- choice applies after a restart with "Switch rings.command" (Haki.lua RingsApply). Haki off: no lines.
local function buildRings(page)
  local H = OG_Haki
  local f = CreateFrame("Frame", nil, page); f:SetPoint("TOPLEFT", PAGE_X, 0); f:SetWidth(GEN_W); f:SetHeight(U.BODY_H)
  P.rings = {}
  local ROWS = { { "Attack range", "reach" }, { "Aggro range", "aggro" } }
  local y = card(f, 0, "Rings", "Lines on the ground under training dummies and BWL bosses. Needs patch-R.", function(inner, put)
    for _, rw in ipairs(ROWS) do
      local which = rw[2]
      cardRow(inner, put, rw[1], nil, false, function(r)
        local t = toggle(r, function(on)
          if H and H.SetRing then H.SetRing(which, on) end
          U.RefreshSettings()
        end)
        t:SetPoint("RIGHT", r, "RIGHT", 0, 0)
        P.rings[which] = t
      end)
    end
  end)
  P.cardBottom.rings = y
  y = howTo(f, y, {
    { "Attack range", "Orange line. Your nose past it: you can hit." },
    { "Aggro range", "Red line. For a level 60. Bosses: 23 yd." },
    { "To apply", "Quit the game, run Switch rings.command, start again." },
    { "True numbers", "/og rings with a target: its range and how far you are." },
  })
  P.pageBottom.rings = y
end

-- the list on the left: four rows, the open one highlighted (fill picked, border epic)
local NAV = {
  { "gen", "General", "Scan, recording, language, report" },
  { "meter", "Meter", "Live damage and healing" },
  { "threat", "Threat", "Aggro warning" },
  { "dot", "Dots", "Your debuffs on enemies" },
  { "haki", "Haki", "Background helper" },
  { "rings", "Rings", "Attack and aggro range" },
}
if not OG_RINGS then table.remove(NAV) end   -- no RingData.lua (releases): no Rings page
local function buildNav(page)
  local nav = CreateFrame("Frame", nil, page); nav:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0); nav:SetWidth(NAV_W); nav:SetHeight(U.BODY_H)
  local div = U.Rect(nav, "BORDER", U.C.line); div:SetWidth(1); div:SetHeight(U.BODY_H); div:SetPoint("TOPRIGHT", nav, "TOPRIGHT", 0, 0)
  P.navRows = {}
  for i, n in ipairs(NAV) do
    local key = n[1]
    local r = CreateFrame("Button", nil, nav); r:SetPoint("TOPLEFT", nav, "TOPLEFT", 0, -(i - 1) * 60); r:SetWidth(NAV_W - 13); r:SetHeight(56)
    local sel = CreateFrame("Frame", nil, r); sel:SetAllPoints(r)
    U.Box(sel, { r = 6, fill = U.C.picked, line = U.C.epic })
    sel:Hide()
    -- the text sits on its own frame above the selection box, so the box doesn't hide it
    local txt = CreateFrame("Frame", nil, r); txt:SetAllPoints(r)
    local t = U.Text(txt, "sansB", 15, U.C.muted); t:SetText(n[2]); t:SetPoint("TOPLEFT", r, "TOPLEFT", 12, -10)
    local s = U.Text(txt, "sans", 12, U.C.muted); s:SetText(OG_L(n[3])); s:SetPoint("TOPLEFT", r, "TOPLEFT", 12, -30)
    U.OnClick(r, function() U.ShowSettingsPage(key) end)
    P.navRows[key] = { sel = sel, title = t }
  end
end

function U.ShowSettingsPage(key)
  P.page = key
  for k, pg in pairs(P.pages or {}) do if k == key then pg:Show() else pg:Hide() end end
  for k, row in pairs(P.navRows or {}) do
    if k == key then row.sel:Show(); row.title:SetTextColor(U.hex(U.C.fg)) else row.sel:Hide(); row.title:SetTextColor(U.hex(U.C.muted)) end
  end
  U.RefreshSettings()
end

local function build(page)
  P.pages = {}
  P.pageBottom = {}   -- each window page's lowest y (tests: it must fit U.BODY_H)
  P.cardBottom, P.previews = {}, {}
  buildNav(page)
  local g = CreateFrame("Frame", nil, page); g:SetPoint("TOPLEFT", 0, 0); g:SetWidth(U.BODY_W); g:SetHeight(U.BODY_H)
  P.pages.gen = g
  buildGeneral(g)
  local m = CreateFrame("Frame", nil, page); m:SetPoint("TOPLEFT", 0, 0); m:SetWidth(U.BODY_W); m:SetHeight(U.BODY_H)
  P.pages.meter = m
  buildMeter(m)
  local t = CreateFrame("Frame", nil, page); t:SetPoint("TOPLEFT", 0, 0); t:SetWidth(U.BODY_W); t:SetHeight(U.BODY_H)
  P.pages.threat = t
  buildThreat(t)
  local d = CreateFrame("Frame", nil, page); d:SetPoint("TOPLEFT", 0, 0); d:SetWidth(U.BODY_W); d:SetHeight(U.BODY_H)
  P.pages.dot = d
  buildDot(d)
  local hk = CreateFrame("Frame", nil, page); hk:SetPoint("TOPLEFT", 0, 0); hk:SetWidth(U.BODY_W); hk:SetHeight(U.BODY_H)
  P.pages.haki = hk
  buildHaki(hk)
  if OG_RINGS then
    local rg = CreateFrame("Frame", nil, page); rg:SetPoint("TOPLEFT", 0, 0); rg:SetWidth(U.BODY_W); rg:SetHeight(U.BODY_H)
    P.pages.rings = rg
    buildRings(rg)
  end
  U.ShowSettingsPage("gen")
end

-- 6.1.2 (addendum 9 §4): the Report block's button, path and last line
function U.RefreshReportBlock()
  local R = P.rep
  if not R then return end
  local running, pct, waiting = false, 0, false
  if OG_ReportState then running, pct, waiting = OG_ReportState() end
  R.btn:SetLabel(running and OG_L("Making… %d%%", pct or 0) or OG_L("Make report"))
  if U.InCombat() then R.btn:SetOff(true, OG_L("Waits until combat ends"))
  else R.btn:SetOff(running, OG_L("Making the report")) end
  local path, how = "—", "saved"
  if OG_ReportTarget then path, how = OG_ReportTarget() end
  R.pathFull = path
  R.path:SetText(path)
  R.pathCut = U.LabelW(R.path, path) > (R.path:GetWidth() or 0)
  if how == "saved" then R.hint:Show() else R.hint:Hide() end
  local L = type(OctoGearDB) == "table" and OctoGearDB.reportLast
  if type(L) == "table" and L.t then
    R.last:SetText(OG_L("Last: %s %s · %s spells · %s items · %s missing icons", U.Day(L.t), date("%H:%M", L.t),
      U.Comma(L.s or 0), U.Comma(L.i or 0), U.Comma(L.m or 0)))
  else R.last:SetText(OG_L("No report yet")) end
end

-- ---------- refresh ----------
local function dllRows()
  local I = OG_ClientInfo and OG_ClientInfo() or {}
  local rows = {}
  local mine, newer = U.Version(), U.NewerVersion and U.NewerVersion()
  if newer then table.insert(rows, { "update", OG_Upper(OG_L("Update")), "OctoGear", mine .. " → " .. newer })
  else table.insert(rows, { "ok", "OK", "OctoGear", mine }) end
  local function mod(name, v) if v then table.insert(rows, { "ok", "OK", name, v }) else table.insert(rows, { "missing", OG_Upper(OG_L("Missing")), name, "" }) end end
  mod("SuperWoW", I.superwow)
  mod("UnitXP Service Pack 3", I.unitxp)
  mod("Nampower", I.nampower)
  local sm = I.supermacro
  if sm and not buffed then sm = nil end   -- only the Turtle WoW SuperMacro counts
  if sm then sm = string.gsub(sm, " %(.*%)$", "") end
  mod("SuperMacro (Turtle WoW)", sm)
  mod(OG_L("Game client"), I.client)
  return rows
end
U.DllRows = dllRows

function U.RefreshSettings()
  if not P.sw then return end
  if P.bannerOn then local on = U.StripOn(); P.bannerOn:SetPicked(on); P.bannerOff:SetPicked(not on) end
  for i, sw in ipairs(SWITCHES) do
    if P.sw[i] then
      local on = sw[3]() and true or false
      P.sw[i].on:SetPicked(on); P.sw[i].off:SetPicked(not on)
    end
  end
  if P.meterNear then P.meterNear:SetPicked(SWITCHES[4][3]()) end
  local M, T = OG_Meter, OG_Threat
  if P.meterAuto and M then
    P.meterAuto:SetPicked(M.DB().auto ~= false)
    local n = M.Rows()
    for v, ch in pairs(P.meterRows) do ch:SetPicked(v == n) end
    local own = n ~= 5 and n ~= 8 and n ~= 10
    if P.meterOwn and not (P.meterOwn.HasFocus and P.meterOwn:HasFocus()) then
      P.meterOwn:SetText(own and tostring(n) or "")
      if own then P.meterOwn.hint:Hide() else P.meterOwn.hint:Show() end
      P.meterOwn.box:SetLine(own and U.C.epic or U.C.line); P.meterOwn.box:SetFill(own and U.C.picked or U.C.panel)
    end
    if not P.meterBar.drag then P.meterBar:SetValue(M.BarH()) end
  end
  if P.thrRows and T then
    for v, ch in pairs(P.thrRows) do ch:SetPicked(v == T.Rows()) end
    for v, ch in pairs(P.thrWarn) do ch:SetPicked(v == T.Warn()) end
  end
  for k, pr in pairs(P.previews or {}) do pr:Refresh() end
  if P.dot and OG_Dot then
    local d = OG_Dot.DB()
    for key, c in pairs(P.dot) do local on = d[key] ~= false; c.on:SetPicked(on) end
    local cur = { icon = OG_Dot.IconSize(), width = OG_Dot.Width(), plate = OG_Dot.PlateSize() }
    for key, sl in pairs(P.dotSize or {}) do if not sl.drag then sl:SetValue(cur[key]) end end
  end
  if P.dotDist and OG_Dot and OG_Dot.BarDistance then
    local e, v = P.dotDist, OG_Dot.BarDistance()
    if not (e.HasFocus and e:HasFocus()) then
      if v then e:SetText(tostring(math.floor(v + 0.5))); e.hint:Hide(); e:Show(); e.unit:Show()
      else e:Hide(); e.unit:Hide() end   -- no Nampower: no distance to set
    end
  end
  if P.on and OG_Switch then for feat, t in pairs(P.on) do t:SetPicked(OG_Switch.On(feat)) end end
  if P.haki and OG_Haki then
    for key, t in pairs(P.haki) do t:SetPicked(OG_Haki.On(key)) end
    if P.hakiShow then P.hakiShow:SetPicked(OG_Haki.DB().show == true) end
    if P.hakiBg and not P.hakiBg.drag then P.hakiBg:SetValue(OG_Haki.DB().bg or 0) end
  end
  if P.rings and OG_Haki and OG_Haki.RingOn then
    for which, t in pairs(P.rings) do t:SetPicked(OG_Haki.RingOn(which)) end
  end
  if P.hakiDist and OG_Dot and OG_Dot.BarDistance then
    local e, v = P.hakiDist, OG_Dot.BarDistance()
    if not (e.HasFocus and e:HasFocus()) then
      if v then e:SetText(tostring(math.floor(v + 0.5))); e.hint:Hide(); e:Show(); e.unit:Show()
      else e:Hide(); e.unit:Hide() end
    end
  end
  if P.thr and OG_Threat then
    local auto = OG_Threat.DB().auto ~= false
    P.thr.auto:SetPicked(auto)
    P.thr.tank:SetPicked(OG_Threat.Tank())
    if P.thr.cls and OG_Threat.ClassColours then P.thr.cls:SetPicked(OG_Threat.ClassColours()) end
  end
  local sc = OG_ScanInfo and OG_ScanInfo()
  if sc then
    if sc.running then P.scanText:SetText(OG_L("Scan %s / %s", U.Comma(sc.pos), U.Comma(sc.total)))
    elseif sc.finished then P.scanText:SetText(OG_L("Finished %s · %s items in the list", U.Day(sc.finished), U.Comma(sc.total)))
    else P.scanText:SetText(OG_L("%s items in the list", U.Comma(sc.total))) end
    for n, ch in pairs(P.speed) do ch:SetPicked(sc.rate == n) end
  end
  local st = OG_StatusRead and OG_StatusRead()
  local word = st and ({ ok = "Last upload: done · %s", failed = "Last upload: failed · %s", pending = "Last upload: pending · %s" })[st.state]
  P.lastUp:SetText(st and word and OG_L(word, date("%H:%M", st.t)) or "")
  local rows = dllRows()
  local shown = 0
  for i, r in ipairs(P.dll) do
    local d = rows[i]
    if d then
      r.tag:Set(d[1], d[2])
      r.name:ClearAllPoints(); r.name:SetPoint("LEFT", r.tag, "RIGHT", 10, 0)
      r.name:SetText(d[3]); r.ver:SetText(d[4]); r:Show()
      shown = i
    else r:Hide() end
  end
  P.col3Bottom = U.LH.ct + 8 + shown * 36
  if P.c3x then
    P.c3x:ClearAllPoints(); P.c3x:SetPoint("TOPLEFT", P.cols[3], "TOPLEFT", 0, -(P.col3Bottom + 12))
    local newer = U.NewerVersion and U.NewerVersion()
    if newer then P.upd:SetLabel(OG_L("Update to %s", newer)); P.upd:SetOff(false)
    else P.upd:SetLabel(OG_L("Up to date")); P.upd:SetOff(true, OG_L("No newer version seen from other players")) end
    P.upd.newer = newer; P.upd:Paint()
    P.size:SetValue(U.SizePct())
    local lv = type(OctoGearDB) == "table" and OctoGearDB.lang
    if lv ~= "en" and lv ~= "fr" then lv = "auto" end
    for v, ch in pairs(P.lang or {}) do ch:SetPicked(v == lv) end
    local want = (lv == "auto") and ((GetLocale and GetLocale() == "frFR") and "fr" or "en") or lv
    if P.reload then
      if want ~= OG_Lang() then P.reload:Show(); P.langLbl:Hide() else P.reload:Hide(); P.langLbl:Show() end
    end
    P.col3Bottom = P.col3Bottom + 12 + P.c3x.h
  end
  if P.rep then U.RefreshReportBlock() end
end

-- ---------- About (addendum 6 §7): at the bottom, full width, a section line above ----------
-- Geo 11 Dec: back, on the General page only (it had been taken off the whole Settings tab for the OGDot overlap)
-- 6.1.4 (S6, Geo 5 Dec): one line. (S6a) the estimated-weights line is its own block under it.
-- (W27) every text takes its measured height and the block grows upward from the bottom.
U.ABOUT = "Gear help for Octo WoW: what to wear, what to get, and how your fights went."   -- O43 sample (Geo OK)
local ABOUT_LH, EST_LH = 20, 20
local function about(page)
  local W = GEN_W   -- right of the page list (it has its own divider line)
  local txt = U.Text(page, "sans", 14, U.C.fg)
  txt:SetWidth(W); txt:SetJustifyH("LEFT"); txt:SetJustifyV("TOP")
  P.aboutLH = U.SetLineHeight(txt, ABOUT_LH)   -- line height 20 (the font's own line box + spacing)
  txt:SetText(OG_L(U.ABOUT))
  local t = cardTitle(page, "About"); t:SetPoint("BOTTOMLEFT", txt, "TOPLEFT", 0, 6)
  P.aboutNote = note(page, ""); P.aboutNote:SetPoint("BOTTOMLEFT", t, "BOTTOMRIGHT", 12, 2)
  local ln = U.Rect(page, "BORDER", U.C.line); ln:SetHeight(1)
  ln:SetPoint("BOTTOMLEFT", t, "TOPLEFT", 0, 12); ln:SetPoint("RIGHT", page, "RIGHT", 0, 0)
  P.aboutText, P.aboutTitle, P.aboutLine = txt, t, ln
  -- S6a: a 16 x 14 warning sign, 6 px, then the yellow text (Alegreya Sans Medium 14, line height 20), full width
  local E = CreateFrame("Frame", nil, page); E:SetWidth(W); E:SetHeight(EST_LH)
  E.sign = E:CreateTexture(nil, "ARTWORK"); E.sign:SetWidth(16); E.sign:SetHeight(14)
  E.sign:SetTexture(U.DIR .. "tex\\warn16.tga"); E.sign:SetTexCoord(0, 1, 0, 14 / 16)
  E.sign:SetVertexColor(U.hex(U.C.check))
  E.sign:SetPoint("TOPLEFT", E, "TOPLEFT", 0, -3)
  E.text = U.Text(E, "sansM", 14, U.C.check)
  E.text:SetWidth(W - 16 - 6); E.text:SetJustifyH("LEFT"); E.text:SetJustifyV("TOP")
  P.estLH = U.SetLineHeight(E.text, EST_LH)
  E.text:SetPoint("TOPLEFT", E, "TOPLEFT", 16 + 6, 0)
  E:Hide()
  P.est = E
end
-- lays the About block out from the bottom up with measured heights; returns the y (from the top) of its section line
function U.LayoutAbout(page)
  if not P.aboutText then return nil end
  local E, txt = P.est, P.aboutText
  local l = U.EstLine and U.HasGear and U.HasGear() and U.EstLine() or nil
  local estH = 0
  if l then
    E.text:SetText(l)
    estH = math.max(1, U.TextLines(E.text, l, E.text:GetWidth())) * P.estLH
    E.text:SetHeight(estH); E:SetHeight(estH)
    E:ClearAllPoints(); E:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", PAGE_X, 0)
    E:Show()
  else E:Hide() end
  local aH = math.max(1, U.TextLines(txt, OG_L(U.ABOUT), txt:GetWidth())) * P.aboutLH
  txt:SetHeight(aH)
  txt:ClearAllPoints(); txt:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", PAGE_X, l and (estH + 10) or 0)
  -- from the top of the page: section line, 12, title (21), 6, text, [10, estimated line]
  P.aboutTop = U.BODY_H - ((l and (estH + 10) or 0) + aH + 6 + U.LH.ct + 12 + 1)
  return P.aboutTop
end
function U.AboutLine()
  -- the data date: the player's class file for other classes (its site version starts with the build time), else Druid's
  local d = OG_DATA_DATE
  local _, me = UnitClass("player")
  local cd = me and me ~= "DRUID" and type(OG_CLASSDATA) == "table" and OG_CLASSDATA[me]
  if cd and cd.version then local _, _, n = string.find(cd.version, "^(%d+)"); if n then d = tonumber(n) end end
  return d and OG_L("OctoGear %s · by Geomaster · Data: %s", U.Version(), U.Day(d)) or OG_L("OctoGear %s · by Geomaster", U.Version())
end

U.AddTab("set", "Settings", function(pg) build(pg); about(P.pages.gen) end, function()
  U.RefreshSettings()
  if P.aboutNote then P.aboutNote:SetText(U.AboutLine()) end
  if P.aboutText then U.LayoutAbout(P.aboutText:GetParent()) end
end)
U.tabs.set.inCombat = true   -- 15 Dec (Geo): Settings opens and redraws in combat (U.ShowTab)
