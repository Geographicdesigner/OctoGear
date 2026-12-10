-- OctoGear 6.1: the Fights Timeline (addendum 6 section 3; prototype r5-app-prototype.html, the site's tlxMount).
-- In the right column of Fights, in place of the Summary card, for boss pulls. Numbers: UI_TimelineData.lua.
--  Top row: − / Fit / +, a divider, "Add player ▾", one chip per shown player, the zoom note on the right.
--  Grid: names column 150 px, the track the rest. Time axis, the DPS area (112 px), then per player a casts row and
--  a procs row, then BUTTONS AND ITEMS and OTHER BUFFS (N) with Show / Hide.
--  The DPS lines: 1.12 has no line drawing, so each line is drawn as 1 px wide columns, one per screen pixel, each
--  reaching from the line's height at that pixel to its height at the next (2 px thick). Dashes skip columns.
--  The axis and the DPS area stay put; the rows under them scroll up and down (mouse wheel on the names column,
--  or on the track when the whole fight fits). Zoomed in, the track scrolls sideways: drag it or use the wheel.

local U = OG_UI
local NW = 150                  -- names column
local AX, DPSH = 20, 112        -- axis and DPS area
local ROW, LBLH, OTHH = 24, 26, 30
local TOPROW, GAP = 24, 12
local MAXPXS = 160
local DASH = { nil, { 6, 4 }, { 2, 4 }, { 10, 4, 2, 4 }, { 4, 2 } }
local WHITE = "Interface\\Buttons\\WHITE8X8"
local POOLS = { "lines", "cols", "ticks", "icons", "bars", "texts", "nIcons", "samples", "chips" }

local V = { list = true, pxs = nil, off = 0, vy = 0, all = false, sel = {} }   -- view state
local P = {}
U.TimelineParts = P
U.TimelineView = V

-- ---------- small helpers ----------
local function mmss(t) t = math.max(0, t); return math.floor(t / 60) .. ":" .. string.format("%02d", math.mod(math.floor(t), 60)) end
local function mm1(t) t = math.max(0, t); return mmss(t) .. "." .. math.mod(math.floor(t * 10 + 0.0001), 10) end
U.TLClock = mm1
local function colOf(o) return U.CLASS[o and o.cls or ""] or U.C.muted end
local function rate(o) return U.TLIsHealer(o) and o.htotal or o.total end
local function unit(o) return U.TLIsHealer(o) and "HPS" or "DPS" end

-- pools: get() makes the next part when needed; done() hides the parts not used this time
local function pool(make)
  local list, used = {}, 0
  local o = {}
  function o.get() used = used + 1; local x = list[used]; if not x then x = make(); list[used] = x end; x:Show(); return x end
  function o.reset() used = 0 end
  function o.done() for i = used + 1, table.getn(list) do list[i]:Hide() end end
  function o.count() return used end
  function o.at(k) return list[k] end
  return o
end
local function rect(parent, layer, color, alpha)
  local t = parent:CreateTexture(nil, layer or "ARTWORK")
  t:SetTexture(WHITE); t:SetVertexColor(U.hex(color)); t:SetAlpha(alpha or 1)
  return t
end

-- ---------- build ----------
function U.TimelineBuild(parent, RW, BODY_W, H)
  local F = CreateFrame("Frame", nil, parent)
  F:SetPoint("TOPLEFT", 0, -(30 + 12)); F:SetWidth(RW); F:SetHeight(H)
  F:Hide()
  P.F, P.RW, P.FW, P.H = F, RW, BODY_W, H
  P.gridH = H - TOPROW - GAP

  -- top row
  local function zoomBtn(label, fn, w)
    local b = U.Button(F, "more", label, fn)
    if w then b:SetWidth(w) end   -- the label is centred by U.Button (6.1.2)
    return b
  end
  P.zOut = zoomBtn("−", function() U.TimelineZoom(-1) end, 28); P.zOut:SetPoint("TOPLEFT", 0, 0)
  P.zFit = zoomBtn(OG_L("Fit"), function() U.TimelineZoom(0) end); P.zFit:SetPoint("LEFT", P.zOut, "RIGHT", 6, 0)
  P.zIn = zoomBtn("+", function() U.TimelineZoom(1) end, 28); P.zIn:SetPoint("LEFT", P.zFit, "RIGHT", 6, 0)
  P.div = rect(F, "ARTWORK", U.C.line); P.div:SetWidth(1); P.div:SetHeight(18); P.div:SetPoint("LEFT", P.zIn, "RIGHT", 12, 0)
  P.add = U.Button(F, "smallgrey", OG_L("Add player"), function() U.TimelineAddMenu(this) end, true)
  P.add:SetPoint("LEFT", P.zIn, "RIGHT", 25, 0)
  P.chips = pool(function()
    -- 6.1.2 (addendum 9 §1, §3): 24 px, radius 12, 1 px solid outline in the class colour, label centred
    local b = CreateFrame("Button", nil, F); b:SetHeight(24)
    b.box = U.Box(b, { r = 12, fill = U.C.panel, line = U.C.line })
    b.fs = U.Text(b, "sans", 12.5, U.C.fg); b.fs:SetPoint("CENTER", U.DX(), U.DY(b.fs))
    b:SetScript("OnClick", function() U.TimelineToggle(this.who) end)
    b:SetScript("OnEnter", function()
      P.chipFocus = this.who; U.TimelineFocus()
      if table.getn(V.cur or {}) <= 1 then return end
      GameTooltip:SetOwner(this, "ANCHOR_BOTTOM"); GameTooltip:SetText(OG_L("Remove %s", this.who or ""), 1, 1, 1); GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide(); P.chipFocus = nil; U.TimelineFocus() end)
    return b
  end)
  P.note = U.Text(F, "sans", 12.5, U.C.muted); P.note:SetJustifyH("RIGHT"); P.note:SetPoint("RIGHT", F, "TOPRIGHT", 0, -12)

  -- grid: names column and track
  local top = -(TOPROW + GAP)
  P.NC = CreateFrame("Frame", nil, F); P.NC:SetPoint("TOPLEFT", 0, top); P.NC:SetWidth(NW); P.NC:SetHeight(P.gridH)
  P.TR = CreateFrame("Frame", nil, F); P.TR:SetPoint("TOPLEFT", NW, top); P.TR:SetHeight(P.gridH)
  P.TR:EnableMouse(true)
  if P.TR.EnableMouseWheel then P.TR:EnableMouseWheel(true) end
  if P.NC.EnableMouseWheel then P.NC:EnableMouseWheel(true); P.NC:EnableMouse(true) end
  P.lines = pool(function() local t = rect(F, "BORDER", U.C.rowline); t:SetHeight(1); return t end)
  P.cols = pool(function() return rect(P.TR, "ARTWORK", U.C.fg) end)
  P.ticks = pool(function() return U.Text(P.TR, "mono", 11, U.C.muted) end)
  P.icons = pool(function()
    local f = CreateFrame("Frame", nil, P.TR); f:SetWidth(14); f:SetHeight(14)
    f.ring = rect(f, "BACKGROUND", U.C.bg); f.ring:SetPoint("TOPLEFT", -1, 1); f.ring:SetPoint("BOTTOMRIGHT", 1, -1)
    f.back = rect(f, "BORDER", U.C.panel); f.back:SetAllPoints(f)
    f.tex = f:CreateTexture(nil, "ARTWORK"); f.tex:SetAllPoints(f); f.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    return f
  end)
  P.bars = pool(function()
    local f = CreateFrame("Frame", nil, P.TR); f:SetHeight(6)
    f.box = U.Box(f, { r = 3, fill = U.C.fg })
    f.flat = rect(f, "ARTWORK", U.C.fg); f.flat:SetAllPoints(f)
    return f
  end)
  -- names column parts
  P.texts = pool(function() return U.Text(P.NC, "sans", 12.5, U.C.fg) end)
  P.nIcons = pool(function()
    local f = CreateFrame("Frame", nil, P.NC); f:SetWidth(16); f:SetHeight(16)
    f.back = rect(f, "BORDER", U.C.panel); f.back:SetAllPoints(f)
    f.tex = f:CreateTexture(nil, "ARTWORK"); f.tex:SetAllPoints(f); f.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    return f
  end)
  P.samples = pool(function() return rect(P.NC, "ARTWORK", U.C.fg) end)
  P.othBtn = U.Button(P.NC, "more", OG_L("Show"), function() V.all = not V.all; U.RefreshTimeline() end)
  -- hover: cursor line and time
  P.cur = rect(P.TR, "OVERLAY", U.C.fg, 0.55); P.cur:SetWidth(1); P.cur:Hide()
  -- 6.1.9: the cursor time is one pill in its own frame above the grid: the time labels along the top are text on
  -- the grid frame and drew over the old flat background, mixing two times. Centred on the line, kept inside the grid.
  P.curPill = U.Tag(P.TR); P.curPill:SetFrameLevel(P.TR:GetFrameLevel() + 5); P.curPill:Hide()
  P.curT = P.curPill.fs
  P.msg = U.Text(F, "sans", 14, U.C.muted); P.msg:SetPoint("TOPLEFT", 0, top - 10); P.msg:SetWidth(600); P.msg:SetJustifyH("LEFT")

  -- mouse: drag sideways, wheel, hover
  P.TR:SetScript("OnMouseDown", function()
    if not GetCursorPosition then return end
    local x = GetCursorPosition()
    P.drag = { x = x / P.TR:GetEffectiveScale(), off = V.off }
  end)
  P.TR:SetScript("OnMouseUp", function() P.drag = nil end)
  P.TR:SetScript("OnHide", function() P.drag = nil end)
  P.TR:SetScript("OnMouseWheel", function()
    local d = arg1 or 0
    if P.zoomed then V.off = V.off - d * (P.TW / P.pxs) * 0.15; U.RefreshTimeline()
    else U.TimelineScroll(-d) end
  end)
  P.NC:SetScript("OnMouseWheel", function() U.TimelineScroll(-(arg1 or 0)) end)
  F:SetScript("OnUpdate", function() U.TimelineHover() end)
  F:SetScript("OnHide", function() GameTooltip:Hide(); P.hx = nil; P.legFocus = nil; P.chipFocus = nil end)

  -- the pull list's hide button: 20 x 40 on the left edge of the right column, in the middle
  local lb = CreateFrame("Button", nil, parent)
  lb:SetWidth(20); lb:SetHeight(40)
  lb:SetPoint("TOPLEFT", parent, "TOPLEFT", -22, -230)
  lb.box = U.Box(lb, { r = 6, fill = U.C.panel, line = U.C.line })
  lb.fs = U.Text(lb, "sans", 13, U.C.fg); lb.fs:SetPoint("CENTER", 0, 0)
  lb:SetScript("OnClick", function() V.list = not V.list; V.pxs = nil; V.off = 0; U.RefreshFights() end)
  lb:SetScript("OnEnter", function()
    GameTooltip:SetOwner(this, "ANCHOR_RIGHT")
    GameTooltip:SetText(OG_L(V.list and "Hide the pull list" or "Show the pull list"), 1, 1, 1); GameTooltip:Show()
  end)
  lb:SetScript("OnLeave", function() GameTooltip:Hide() end)
  lb:Hide()
  P.listBtn = lb
end

-- ---------- state ----------
local function keyOf(L) return tostring(L and L.t0) end
-- the players shown (at most 5), kept per log like the site; it starts with you alone
local function selected(T)
  local k = keyOf(P.L)
  local s = V.sel[k] or {}
  local out = {}
  for _, n in ipairs(s) do if T.D[n] then table.insert(out, n) end end
  if table.getn(out) == 0 then
    local me = UnitName("player")
    if me and T.D[me] then out = { me }
    else
      local names = {}
      for n in pairs(T.D) do table.insert(names, n) end
      table.sort(names)
      if names[1] then out = { names[1] } end
    end
  end
  V.sel[k] = out
  return out
end
function U.TimelineToggle(n)
  local T = P.T
  if not T or not n then return end
  local s = selected(T)
  local at
  for i, x in ipairs(s) do if x == n then at = i end end
  if at then
    if table.getn(s) <= 1 then return end      -- the last one shown can't be removed
    table.remove(s, at)
  else
    if table.getn(s) >= 5 then return end      -- at most 5
    table.insert(s, n)
  end
  U.RefreshTimeline()
end
-- "Add player ▾": everyone in the fight, A to Z (6.1.3, spec T13, Geo 4 Dec), with their average; a click adds or removes
function U.TimelineAddItems()
  local T = P.T
  if not T then return {} end
  local s, on, list = selected(T), {}, {}
  for _, n in ipairs(s) do on[n] = true end
  for n, o in pairs(T.D) do table.insert(list, { n = n, v = rate(o) / T.dur, o = o }) end
  table.sort(list, function(a, b) local la, lb = string.lower(a.n), string.lower(b.n); if la ~= lb then return la < lb end return a.n < b.n end)
  local out = {}
  for _, x in ipairs(list) do
    table.insert(out, { x.n, x.n, c = colOf(x.o), r = U.Comma(math.floor(x.v + 0.5)) .. " " .. unit(x.o), on = on[x.n] })
  end
  return out
end
function U.TimelineAddMenu(anchor)
  if not P.T then return end
  U.Menu(anchor, U.TimelineAddItems(), function(n) U.TimelineToggle(n) end, { w = 230, keep = true, items = U.TimelineAddItems })
end
function U.TimelineZoom(dir)
  if not P.T then return end
  local fit = P.TW / P.T.dur
  local cur = math.max(fit, V.pxs or fit)
  local mid = V.off + (P.TW / cur) / 2           -- keep the middle of the view in place
  if dir == 0 then V.pxs = nil
  elseif dir > 0 then V.pxs = math.min(MAXPXS, cur * 1.5)
  else
    local v = cur / 1.5
    if v <= fit * 1.01 then V.pxs = nil else V.pxs = v end
  end
  local now = math.max(fit, V.pxs or fit)
  V.off = mid - (P.TW / now) / 2
  U.RefreshTimeline()
end
function U.TimelineScroll(rows)
  V.vy = V.vy + rows * ROW
  U.RefreshTimeline()
end
-- the pull list is hidden only while the Timeline shows
function U.TimelineListHidden() return not V.list end

-- show the Timeline of pull f in log L (starts reading the log when needed); hide it
function U.TimelineShow(L, f, wide)
  if not P.F then return end
  if P.f ~= f then V.pxs = nil; V.off = 0; V.vy = 0; P.f = f end
  P.L = L
  P.wide = wide
  U.TLLoad(L, f)
  P.F:Show(); P.listBtn:Show()
  U.RefreshTimeline()
end
function U.TimelineHide()
  if not P.F then return end
  P.F:Hide(); P.listBtn:Hide()
end

-- ---------- drawing ----------
-- one line (player i, dash style i) as 1 px columns from x0 to x1; yAt(px) gives the height at a pixel
local function drawLine(color, i, x0, x1, yAt, shift, into, base)
  local d = DASH[i]
  local per = 0
  if d then for _, v in ipairs(d) do per = per + v end end
  local r, g, b = U.hex(color)
  for px = x0, x1 - 1 do
    local on = true
    if d then
      local m = math.mod(px + shift, per)
      local acc = 0
      on = false
      for j, v in ipairs(d) do
        if m < acc + v then on = math.mod(j, 2) == 1; break end
        acc = acc + v
      end
    end
    if on then
      local ya, yb = yAt(px), yAt(px + 1)
      if ya and yb then
        local t = into.get()
        t:SetVertexColor(r, g, b); t:SetAlpha(1)
        t:ClearAllPoints(); t:SetPoint("TOPLEFT", base, "TOPLEFT", px, -(math.min(ya, yb) - 1))
        t:SetWidth(1); t:SetHeight(math.abs(yb - ya) + 2)
      end
    end
  end
end

-- 6.1.1 (addendum 8 §1): by spell id first, then the name (UI_Icons.lua)
local function iconFor(n, id, players) return U.TLIcon(n, id, players) end

function U.RefreshTimeline()
  local F = P.F
  if not F or not F:IsShown() then return end
  local T = U.TLGet(P.L, P.f)
  -- 6.1.5 (O9, T5): the track is 646 px, or 970 px with the pull list hidden: 2 px past the column the body gives
  -- (644 / 968), into the window's 21 px side margin
  local W = (P.wide and P.FW or P.RW) + 2
  F:SetWidth(W)
  P.TW = W - NW
  P.TR:SetWidth(P.TW)
  P.listBtn.fs:SetText(V.list and "‹" or "›")
  P.hits = {}
  for _, k in ipairs(POOLS) do P[k].reset() end
  P.othBtn:Hide()
  P.dpsLbl, P.legend = nil, nil
  P.focus, P.legY, P.ranges, P.legNames = nil, {}, {}, {}
  local function finishPools() for _, k in ipairs(POOLS) do P[k].done() end end
  local ready = T and T.finished
  if not ready or T.empty or not next(T.D) then
    P.T = nil
    P.msg:Show()
    if not T then P.msg:SetText("")
    elseif T.empty then P.msg:SetText(OG_L("This log has no full record, so it has no timeline."))
    elseif not ready then P.msg:SetText(OG_L("Reading the log… it pauses in combat."))
    else P.msg:SetText(OG_L("Nothing to draw for this pull.")) end
    -- 6.1.8 (O42): the website's loading bars under the line while the log is read
    if T and not ready and not T.empty then
      if not P.skel then P.skel = U.Skeleton(F, 600); P.skel:SetPoint("TOPLEFT", P.msg, "BOTTOMLEFT", 0, -14) end
      P.skel:Show()
    elseif P.skel then P.skel:Hide() end
    for _, b in ipairs({ P.zOut, P.zFit, P.zIn, P.add }) do b:SetOff(true, OG_L("Waiting for the log")) end
    P.note:SetText("")
    P.cur:Hide(); P.curPill:Hide()
    finishPools()
    return
  end
  P.msg:Hide()
  if P.skel then P.skel:Hide() end
  for _, b in ipairs({ P.zFit, P.add }) do b:SetOff(false) end
  P.T = T
  local D, dur = T.D, T.dur
  local sel = selected(T)
  V.cur = sel
  local TW = P.TW
  local fit = TW / dur
  local pxs = math.max(fit, V.pxs or fit)
  P.pxs = pxs
  P.zoomed = pxs > fit * 1.01
  local span = TW / pxs
  if not P.zoomed then V.off = 0 end
  V.off = math.max(0, math.min(V.off, dur - span))
  local off = V.off
  local function X(t) return (t - off) * pxs end
  P.X = X
  P.zIn:SetOff(pxs >= MAXPXS, OG_L("Zoomed in all the way"))
  P.zOut:SetOff(not P.zoomed, OG_L("The whole fight shows"))

  -- top row: chips (every player: solid outline in the class colour; you: filled with it at 12%) and the note
  local prev = P.add
  for i, n in ipairs(sel) do
    local b = P.chips.get()
    local c = colOf(D[n])
    b.who = n
    b.fs:SetText(n .. " ×"); b.fs:SetTextColor(U.hex(c))
    b:SetWidth(U.BoxW(b.fs, n .. " ×", 10))
    b.box:SetLine(c)
    if i == 1 then b.box:SetFill(c, 0.12) else b.box:SetFill(U.C.panel, 1) end
    b:ClearAllPoints(); b:SetPoint("LEFT", prev, "RIGHT", 6, 0)
    prev = b
  end
  if P.zoomed then P.note:SetText(OG_L("Zoom %s× · scroll sideways", string.format("%.1f", pxs / fit)))
  else P.note:SetText(OG_L("Whole fight · 0:00 – %s", mmss(dur))) end

  local NC, TR = P.NC, P.TR
  local function hline(y, color)
    local t = P.lines.get(); t:SetVertexColor(U.hex(color or U.C.rowline))
    t:ClearAllPoints(); t:SetPoint("TOPLEFT", NC, "TOPLEFT", 0, -y); t:SetWidth(NW + TW)
  end
  local function text(font, size, color, str, point, x, y, w)
    local t = P.texts.get()
    U.SetFont(t, font, size); t:SetTextColor(U.hex(color)); t:SetText(str)
    t:SetJustifyH(point == "RIGHT" and "RIGHT" or "LEFT")
    t:ClearAllPoints(); t:SetPoint(point or "LEFT", NC, "TOPLEFT", x, -y)
    t:SetWidth(w or 0)
    if not w then t:SetWidth(math.ceil(t:GetStringWidth()) + 2) end
    return t
  end

  -- axis: a label every 30 s under 6 px per second, then every 10, 5 and 1 s as you zoom in
  local step = pxs < 6 and 30 or pxs < 14 and 10 or pxs < 40 and 5 or 1
  local t = math.ceil(off / step - 0.0001) * step
  while t <= math.min(dur, off + span) + 0.0001 do
    local k = P.ticks.get()
    k:SetText(mmss(t)); k:ClearAllPoints()
    local x = X(t)
    local w = k:GetStringWidth()
    if t == 0 or x - w / 2 < 0 then k:SetPoint("TOPLEFT", TR, "TOPLEFT", math.max(0, x), -3)
    elseif x + w / 2 > TW then k:SetPoint("TOPRIGHT", TR, "TOPLEFT", TW, -3)
    else k:SetPoint("TOP", TR, "TOPLEFT", x, -3) end
    t = t + step
  end
  hline(AX, U.C.line)

  -- DPS area: one shared scale (the highest point of the shown players); legend in the names column
  local MX, SM = 1, {}
  for _, n in ipairs(sel) do
    local o = D[n]
    o.sm = o.sm or U.TLSmooth(o)
    SM[n] = o.sm
    for _, v in ipairs(o.sm) do if v > MX then MX = v end end
  end
  P.SM, P.MX = SM, MX
  local anyH = false
  for _, n in ipairs(sel) do if U.TLIsHealer(D[n]) then anyH = true end end
  local base = anyH and "DPS · HPS" or "DPS"
  local nSel = table.getn(sel)
  local legTop = AX + (DPSH - (16 + nSel * 18)) / 2
  P.dpsLbl = text("sansB", 12, U.C.muted, base, "LEFT", 0, legTop + 8, NW - 8)
  P.dpsLbl.base = base
  P.legend = {}
  -- 6.1.7 (O31): each row is the line sample, then "Name 548 DPS" in the player's colour; a long name is cut to fit
  -- with the widest number that row can show (its peak)
  for i, n in ipairs(sel) do
    local o, c = D[n], colOf(D[n])
    local y = legTop + 16 + (i - 1) * 18 + 9
    local sa = P.samples.count() + 1
    drawLine(c, i, 0, 18, function() return y end, 0, P.samples, NC)
    P.ranges[i] = { sa, P.samples.count() }
    P.legY[i] = y
    local peak = 0
    for _, v in ipairs(SM[n]) do if v > peak then peak = v end end
    local fs = text("sans", 12, c, "", "LEFT", 24, y, NW - 28)
    P.legNames[i] = U.TLFitName(fs, n, U.Comma(math.floor(math.max(peak, rate(o) / dur) + 0.5)) .. " " .. unit(o), NW - 28)
    fs:SetText(P.legNames[i] .. " " .. U.Comma(math.floor(rate(o) / dur + 0.5)) .. " " .. unit(o))
    fs:SetAlpha(1)
    P.legend[i] = fs
  end
  for i, n in ipairs(sel) do
    local sm = SM[n]
    local N = table.getn(sm)
    local function yAt(px)
      local tt = off + (px + 0.5) / pxs
      if tt > dur then return nil end
      local fk = tt + 0.5
      local k = math.floor(fk)
      local fr = fk - k
      local a = sm[math.max(1, math.min(N, k))] or 0
      local b = sm[math.max(1, math.min(N, k + 1))] or 0
      return AX + 106 - (a * (1 - fr) + b * fr) / MX * 96
    end
    local ca = P.cols.count() + 1
    drawLine(colOf(D[n]), i, 0, TW, yAt, math.floor(off * pxs + 0.5), P.cols, TR)
    P.ranges[i][3], P.ranges[i][4] = ca, P.cols.count()
  end
  hline(AX + DPSH)

  -- rows under the DPS area (they scroll up and down)
  local rows = {}
  for _, n in ipairs(sel) do
    table.insert(rows, { kind = "casts", n = n, h = ROW })
    if table.getn(D[n].procs) > 0 then table.insert(rows, { kind = "procs", n = n, h = ROW }) end
  end
  local names, seen = {}, {}
  for _, n in ipairs(sel) do for _, b in ipairs(D[n].bnames) do if not seen[b] then seen[b] = true; table.insert(names, b) end end end
  local btn, rest = {}, {}
  for _, b in ipairs(names) do
    local isB = false
    for _, n in ipairs(sel) do if U.TLIsButton(D[n], b) then isB = true end end
    if isB then table.insert(btn, b) else table.insert(rest, b) end
  end
  table.sort(btn)
  local first = D[sel[1]]
  table.sort(rest, function(a, b)
    local ua, ub = U.TLUptime(first, a, dur), U.TLUptime(first, b, dur)
    if ua ~= ub then return ua > ub end
    return a < b
  end)
  P.btnNames, P.restNames = btn, rest
  local lanes = nSel
  local rowH = math.max(ROW, lanes * 8 + 10)
  if table.getn(btn) > 0 then
    table.insert(rows, { kind = "label", text = OG_L("Buttons and items"), h = LBLH })
    for _, b in ipairs(btn) do table.insert(rows, { kind = "buff", b = b, h = rowH }) end
  end
  table.insert(rows, { kind = "other", n = table.getn(rest), h = OTHH })
  if V.all then for _, b in ipairs(rest) do table.insert(rows, { kind = "buff", b = b, h = rowH }) end end

  local y0, regionH = AX + DPSH, P.gridH - (AX + DPSH)
  local total = 0
  for _, r in ipairs(rows) do total = total + r.h end
  V.vy = math.max(0, math.min(V.vy, total - regionH))
  local y = -V.vy
  P.rowsShown = 0
  for _, r in ipairs(rows) do
    local top = y0 + y
    if y >= 0 and y + r.h <= regionH then
      P.rowsShown = P.rowsShown + 1
      local mid = top + r.h / 2
      if r.kind == "casts" or r.kind == "procs" then
        local o = D[r.n]
        if r.kind == "casts" then
          local nm = text("sansM", 13, colOf(o), r.n, "LEFT", 0, mid)
          if nm:GetWidth() > 100 then nm:SetWidth(100) end
          text("mono", 11, U.C.muted, OG_L("casts"), "LEFT", nm:GetWidth() + 4, mid)
        else text("sans", 12, U.C.muted, OG_L("Procs"), "LEFT", 10, mid) end
        local list = r.kind == "casts" and o.casts or o.procs
        for _, c in ipairs(list) do
          local x = X(c.t)
          if c.t >= 0 and x >= 0 and x <= TW then
            local ic = P.icons.get()
            local tex = iconFor(c.n, c.id, { o })
            if tex then ic.tex:SetTexture(tex); ic.tex:Show(); ic.back:SetVertexColor(U.hex(U.C.panel))
            else ic.tex:Hide(); ic.back:SetVertexColor(U.hex("3a4560")); U.MissingIcon(c.n, c.id, T.key) end
            local ix = math.max(0, math.min(TW - 14, x - 7))
            ic:ClearAllPoints(); ic:SetPoint("TOPLEFT", TR, "TOPLEFT", ix, -(top + 5))
            table.insert(P.hits, { x1 = ix, x2 = ix + 14, y1 = top + 5, y2 = top + 19, kind = r.kind, who = r.n, c = c })
          end
        end
      elseif r.kind == "label" then
        text("sansB", 12, U.C.muted, OG_Upper(r.text), "LEFT", 0, top + r.h - 10)
      elseif r.kind == "other" then
        local l = text("sansB", 12, U.C.muted, OG_Upper(OG_L("Other buffs (%d)", r.n)), "LEFT", 0, mid)
        P.othBtn:SetLabel(OG_L(V.all and "Hide" or "Show"))
        P.othBtn:ClearAllPoints(); P.othBtn:SetPoint("LEFT", NC, "TOPLEFT", l:GetWidth() + 10, -mid)
        if r.n > 0 then P.othBtn:Show() end
      elseif r.kind == "buff" then
        local ic = P.nIcons.get()
        local who = {}
        for _, n in ipairs(sel) do table.insert(who, D[n]) end
        local tex = iconFor(r.b, nil, who)
        if tex then ic.tex:SetTexture(tex); ic.tex:Show() else ic.tex:Hide(); U.MissingIcon(r.b, nil, T.key) end
        ic:ClearAllPoints(); ic:SetPoint("LEFT", NC, "TOPLEFT", 0, -mid)
        local upW = 0
        if lanes == 1 then
          local u = text("mono", 12, U.C.muted, U.TLUptime(first, r.b, dur) .. "%", "RIGHT", NW - 10, mid)
          upW = u:GetWidth() + 6
        end
        text("sans", 12.5, U.C.fg, r.b, "LEFT", 22, mid, NW - 10 - 22 - upW)
        for i, n in ipairs(sel) do
          local o = D[n]
          local by = top + (r.h - lanes * 8) / 2 + (i - 1) * 8 + 1
          for _, ab in ipairs(o.buffs[r.b] or {}) do
            local a, e = math.max(0, ab[1]), math.min(dur, ab[2])
            local va, vb = math.max(a, off), math.min(e, off + span)
            if vb > va then
              local bar = P.bars.get()
              local x1, w = X(va), math.max(2, (vb - va) * pxs)
              bar:ClearAllPoints(); bar:SetPoint("TOPLEFT", TR, "TOPLEFT", x1, -by); bar:SetWidth(w)
              local c = colOf(o)
              if w >= 6 then bar.box:Show(true); bar.box:SetFill(c); bar.flat:Hide()
              else bar.box:Show(false); bar.flat:SetVertexColor(U.hex(c)); bar.flat:Show() end
              table.insert(P.hits, { x1 = x1, x2 = x1 + w, y1 = by - 1, y2 = by + 7, kind = "buff", who = n, b = r.b, a = a, e = e })
            end
          end
        end
      end
      if r.kind ~= "label" and r.kind ~= "other" then hline(top + r.h) end
    end
    y = y + r.h
  end
  P.rowsTotal, P.rowsH = total, regionH
  finishPools()
  P.hx = nil
  P.cur:Hide(); P.curPill:Hide()
end

-- ---------- hover ----------
local lastTip
local function tipFor(h)
  local o = P.T and P.T.D[h.who]
  if not o then return end
  GameTooltip:SetOwner(P.TR, "ANCHOR_CURSOR")
  local function row(k, v) GameTooltip:AddLine("|cff97a0b5" .. OG_L(k) .. "|r " .. v, 0.89, 0.91, 0.95) end
  if h.kind == "buff" then
    GameTooltip:SetText(h.b, 1, 1, 1)
    row("Who", h.who)
    row("From", mm1(h.a) .. " – " .. mm1(h.e))
    row("Lasted", string.format("%.1f s", h.e - h.a))
  else
    local c = h.c
    GameTooltip:SetText(c.n, 1, 1, 1)
    -- the game's spell text from your spellbook (your own casts)
    local ch = U.Char and U.Char()
    local sp = h.who == UnitName("player") and ch and ch.spells and ch.spells[c.n]
    if type(sp) == "table" and type(sp.t) == "string" then
      local i = 0
      for l in string.gfind(sp.t .. "\n", "(.-)\n") do
        i = i + 1
        if i > 1 and l ~= "" then GameTooltip:AddLine(l, 1, 0.82, 0, 1) end
      end
    end
    row("Who", h.who)
    row("At", mm1(c.t))
    if h.kind == "casts" then
      local hit = U.TLHitOf(o, c)
      if hit then row("Hit (amount)", U.Comma(hit.v) .. (hit.crit and (" " .. OG_L("(crit)")) or "")) end
      if c.on and c.on ~= "" then row("On (target)", c.on) end
    end
    -- Clearcasting (druids): which ability used it, or that it ran out
    if c.n == "Clearcasting" then
      local r, by = U.TLCCUse(o, c.t)
      if r == "used" then row("Used by", by)
      elseif r == "out" then GameTooltip:AddLine(OG_L("Ran out"), 0.59, 0.63, 0.71) end
    end
  end
  GameTooltip:Show()
end
U.TimelineTip = tipFor
function U.TimelineHover()
  local TR = P.TR
  if not P.T or not TR or not GetCursorPosition or not TR:GetLeft() then return end
  local cx, cy = GetCursorPosition()
  local s = TR:GetEffectiveScale()
  local x, y = cx / s - TR:GetLeft(), TR:GetTop() - cy / s
  if P.drag then
    local o = P.drag.off - (cx / s - P.drag.x) / P.pxs
    if math.abs(o - V.off) > 0.001 then V.off = o; U.RefreshTimeline() end
  end
  local inside = x >= 0 and x <= P.TW and y >= 0 and y <= P.gridH and (not MouseIsOver or MouseIsOver(P.F))
  local hx = inside and (V.off + x / P.pxs) or nil
  if hx and hx > P.T.dur then hx = nil end
  if hx then hx = math.floor(hx * 10 + 0.5) / 10 end
  if hx ~= P.hx then
    P.hx = hx
    -- names column: "DPS at 1:21.2" and each player's number at that second
    local hs = hx and math.floor(hx) + 1
    if P.dpsLbl and P.legend then
      local sel = V.cur or {}
      local first = sel[1] and P.T.D[sel[1]]
      P.dpsLbl:SetText(hx and first and OG_L("%s at %s", unit(first), mm1(hx)) or P.dpsLbl.base or "DPS")
      for i, n in ipairs(sel) do
        local o, sm = P.T.D[n], P.SM and P.SM[n]
        if o and sm and P.legend[i] then
          local v = hx and (sm[math.min(table.getn(sm), hs)] or 0) or rate(o) / P.T.dur
          P.legend[i]:SetText((P.legNames[i] or n) .. " " .. U.Comma(math.floor(v + 0.5)) .. " " .. unit(o))
        end
      end
    end
    if hx then
      local px = P.X(hx)
      P.cur:ClearAllPoints(); P.cur:SetPoint("TOPLEFT", TR, "TOPLEFT", px, 0); P.cur:SetHeight(P.gridH); P.cur:Show()
      P.curPill:Set("time", mm1(hx))
      local w = P.curPill:GetWidth() or 40
      local lx = math.max(0, math.min(px - math.floor(w / 2), P.TW - w))
      P.curPill:ClearAllPoints(); P.curPill:SetPoint("TOPLEFT", TR, "TOPLEFT", lx, 0); P.curPill:Show()
    else P.cur:Hide(); P.curPill:Hide() end
  end
  -- 6.1.7 (O31): the pointer on a legend row keeps that line
  local legHit
  if P.legY and x < 0 and x >= -NW and (not MouseIsOver or MouseIsOver(P.F)) then
    for i, ly in ipairs(P.legY) do if math.abs(y - ly) <= 9 then legHit = (V.cur or {})[i] end end
  end
  P.legFocus = legHit
  U.TimelineFocus()   -- does nothing while the focus is the same; after a redraw it dims again
  local hit
  if inside then
    for _, h in ipairs(P.hits or {}) do
      if x >= h.x1 and x <= h.x2 and y >= h.y1 and y <= h.y2 then hit = h; break end
    end
  end
  if hit ~= lastTip then
    lastTip = hit
    if hit then tipFor(hit) else GameTooltip:Hide() end
  end
end

-- 6.1.7 (O31): a cut name keeps whole letters (UTF-8) and ends with "…"
function U.TLFitName(fs, name, suffix, w)
  fs:SetText(name .. " " .. suffix)
  if fs:GetStringWidth() <= w then return name end
  local cut, b = name, nil
  while string.len(cut) > 1 do
    repeat
      b = string.byte(cut, string.len(cut))
      cut = string.sub(cut, 1, string.len(cut) - 1)
    until not b or b < 128 or b >= 192 or string.len(cut) == 0
    fs:SetText(cut .. "… " .. suffix)
    if fs:GetStringWidth() <= w then break end
  end
  return cut .. "…"
end

-- 6.1.7 (O31): hovering a legend row or a player's chip keeps that line; the others go to 30%; the pointer off restores
function U.TimelineFocus()
  local who = P.legFocus or P.chipFocus
  local sel = V.cur or {}
  local found
  for _, n in ipairs(sel) do if n == who then found = true end end
  if not found then who = nil end
  if who == P.focus then return end
  P.focus = who
  for i, n in ipairs(sel) do
    local a = (not who or n == who) and 1 or 0.3
    local r = P.ranges and P.ranges[i]
    if r then
      for k = r[1], r[2] do local t = P.samples.at(k); if t then t:SetAlpha(a) end end
      for k = r[3] or 1, r[4] or 0 do local t = P.cols.at(k); if t then t:SetAlpha(a) end end
    end
    if P.legend and P.legend[i] then P.legend[i]:SetAlpha(a) end
  end
end
