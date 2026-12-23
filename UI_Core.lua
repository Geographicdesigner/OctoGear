-- OctoGear 6.0: shared look for the window and the status strip (WoW 1.12 / Lua 5.0)
-- Sizes are board pixels: the window and the strip are scaled so 1 unit = 1 screen pixel (design export §1).
-- Colours, fonts and shapes: design export §2-4 and §7. Every shape is a white texture tinted with SetVertexColor,
-- drawn 9-slice style (WoW 1.12 has no rounded corners). A font or texture that fails to load falls back to the
-- game font or square corners, never to a broken frame (design export §12).

OG_UI = OG_UI or {}
local U = OG_UI

local DIR = "Interface\\AddOns\\OctoGear\\"
U.DIR = DIR
local WHITE = "Interface\\Buttons\\WHITE8X8"

-- ---------- colours (design export §2) ----------
local function hex(h)
  return tonumber(string.sub(h, 1, 2), 16) / 255, tonumber(string.sub(h, 3, 4), 16) / 255, tonumber(string.sub(h, 5, 6), 16) / 255
end
U.hex = hex
U.C = {
  bg = "0c111b", panel = "131a28", line = "26304a", rowline = "1b2336", fg = "e4e8f1", muted = "97a0b5",
  epic = "b77cf0", picked = "2a1f3d", eq = "7cc487", bags = "72bcc2", bank = "a3a8e0", next = "e0a066",
  pvp = "de8a98", check = "e7c85a", boss = "e8770a", gone = "5f6880", white = "ffffff", ver = "b4bccd",
  combat = "ff2d2d",   -- 15 Dec (Geo): the combat outline's red, shared by the "In combat" tag
  wipbg = "352d0f",
  placebg = "232c40",  -- 6.2.2: the Suggested list's place pill (text: ver)    -- 6.2.2: the WIP pill and box fill (yellow text on it, the standing WIP look)
}
U.QUALITY = { [0] = "9d9d9d", [1] = "e6e6e6", [2] = "3ddc3d", [3] = "4aa3ff", [4] = "c27cff", [5] = "ff9a2e" }
-- class colours from the style guide tokens (class-*)
U.CLASS = { DRUID = "ff7d0a", HUNTER = "abd473", MAGE = "69ccf0", PALADIN = "f58cba", PRIEST = "ffffff", ROGUE = "fff569",
            SHAMAN = "0070de", WARLOCK = "9482c9", WARRIOR = "c79c6e" }
function U.classHex()
  local _, cls = UnitClass("player")
  return U.CLASS[cls or ""] or U.C.fg
end

-- ---------- fonts (design export §3) ----------
U.FONT = {
  sc = DIR .. "fonts\\AlegreyaSC-Bold.ttf",
  sans = DIR .. "fonts\\AlegreyaSans-Regular.ttf",
  sansM = DIR .. "fonts\\AlegreyaSans-Medium.ttf",
  sansB = DIR .. "fonts\\AlegreyaSans-Bold.ttf",
  mono = DIR .. "fonts\\IBMPlexMono-Regular.ttf",
  monoM = DIR .. "fonts\\IBMPlexMono-Medium.ttf",
}
local GAME_FONT = "Fonts\\FRIZQT__.TTF"
U.fontFailed = {}

-- a FontString in one of the fonts above; size in board px; colour as hex
function U.Text(parent, font, size, color, layer)
  local fs = parent:CreateFontString(nil, layer or "OVERLAY")
  U.SetFont(fs, font, size)
  fs:SetTextColor(hex(color or U.C.fg))
  fs:SetJustifyH("LEFT")
  if fs.SetJustifyV then fs:SetJustifyV("MIDDLE") end
  fs:SetShadowOffset(0, 0)
  -- 6.0.1 (addendum 2 §4): at least font size + 4 px tall and centred, so no letter is cut at the top or bottom
  fs:SetHeight(math.ceil(size) + 4)
  fs.ogFont, fs.ogSize = font, size
  return fs
end
-- a number: the text, and a width that always fits it.
-- 6.0.2 (addendum 5 §7.1): addendum 4's "measured + 4" still cut numbers in game: the game draws our fonts at whole
-- pixels on the scaled window, so the text comes out wider than GetStringWidth() says (and it says 0 before the
-- font is ready). The width is now the larger of the measured width with 15% spare and the most the text can take
-- in its font (IBM Plex Mono: every sign 0.6 em; Alegreya Sans: no sign wider than 0.62 em for these texts).
local EM = { mono = 0.6, monoM = 0.6, sans = 0.62, sansM = 0.62, sansB = 0.64, sc = 0.72 }
function U.TextFits(fs, text)
  local n = string.len(string.gsub(text or "", "[\128-\191]", ""))   -- UTF-8: count signs, not bytes
  local est = n * (fs.ogSize or 13) * (EM[fs.ogFont or "sans"] or 0.65)
  local sw = fs:GetStringWidth() or 0
  return math.ceil(math.max(sw * 1.15 + 6, est + 4))
end
-- 6.1.2 (addendum 9 §3): up-down, one offset per font so the middle of the capital letters sits on the box's middle.
-- In em (times the font size = px, up is +). Worked out from the fonts' own metrics (hhea line box vs. cap height);
-- NOT measured in game yet. At 11-17 px every offset is under half a pixel.
U.FONT_DY = { sc = 0.015, sans = -0.0205, sansM = -0.021, sansB = -0.022, mono = 0.026, monoM = 0.026 }
-- 6.1.3 (spec C3, Geo 4 Dec): plus a measured offset per window mode, read from the game's gxMaximize setting.
-- Geo's crops, 4 Dec: windowed, labels sat 1-2 px right and 0.5-1.5 px low; Maximized, about 1.5 px right and
-- 0.5-1 px low (chips, buttons, BEST tag). X and Y here correct that (px, up and right are +). The sum is rounded to
-- whole screen pixels (1 board px = 1 screen px, W4), so a label never lands between two pixels.
U.MODE_DXY = { win = { -1.5, 1 }, max = { -1.5, 0.75 } }
function U.WinMode()
  local ok, v = pcall(GetCVar, "gxMaximize")
  return (ok and tostring(v) == "1") and "max" or "win"
end
-- 6.1.5 (O24): at a window size other than 100% one board px is f screen px; the sum is worked out and rounded in
-- screen px (the C3 offsets are screen px), then turned back into board px. The size read when the window was built.
local function sf() local f = U.sizeF or 1; if f <= 0 then f = 1 end return f end
function U.DY(fs)
  local f = sf()
  return math.floor((U.FONT_DY[fs.ogFont or "sans"] or 0) * (fs.ogSize or 13) * f + U.MODE_DXY[U.WinMode()][2] + 0.5) / f
end
-- left-right, for labels centred in their box (buttons, chips, tags, tabs, Timeline chips)
function U.DX(base) local f = sf(); return math.floor((base or 0) * f + U.MODE_DXY[U.WinMode()][1] + 0.5) / f end
-- 6.1.2: a word label's width, from the fonts' own sign widths (UI_FontWidths.lua) + 5%: U.TextFits takes the
-- widest sign for every letter, which is right for numbers (they must never be cut) but makes word boxes ~35% too
-- wide. A centred label has no width of its own, so the game never cuts it even if it draws a pixel wider.
local function utf8(text)
  local out, i, n = {}, 1, string.len(text)
  while i <= n do
    local c = string.byte(text, i)
    local cp, len = c, 1
    if c >= 240 then cp, len = math.mod(c, 8), 4 elseif c >= 224 then cp, len = math.mod(c, 16), 3 elseif c >= 192 then cp, len = math.mod(c, 32), 2 end
    for k = 1, len - 1 do cp = cp * 64 + math.mod(string.byte(text, i + k) or 128, 64) end
    table.insert(out, cp)
    i = i + len
  end
  return out
end
function U.LabelW(fs, text)
  text = string.gsub(string.gsub(text or "", "|c%x%x%x%x%x%x%x%x", ""), "|r", "")
  local Wt = type(OG_FONT_W) == "table" and OG_FONT_W[fs.ogFont or "sans"]
  if not Wt then return U.TextFits(fs, text) end
  local em = 0
  for _, cp in ipairs(utf8(text)) do em = em + (Wt[cp] or 0.62) end
  return math.ceil(em * (fs.ogSize or 13) * 1.05) + 1
end
-- 6.1.4 (W27): how many lines a text takes in a box w px wide (word wrap, from the fonts' own sign widths), or the
-- game's own unwrapped width / w when that says more. Used to give each block the height of its real text.
function U.TextLines(fs, text, w)
  text = string.gsub(string.gsub(text or "", "|c%x%x%x%x%x%x%x%x", ""), "|r", "")
  if text == "" or not w or w <= 0 then return 0 end
  -- exact sign widths (no padding: a padded measure wraps lines the game keeps on one)
  local Wt = type(OG_FONT_W) == "table" and OG_FONT_W[fs.ogFont or "sans"]
  local size = fs.ogSize or 13
  local function width(t)
    if not Wt then return U.LabelW(fs, t) end
    local em = 0
    for _, cp in ipairs(utf8(t)) do em = em + (Wt[cp] or 0.62) end
    return em * size
  end
  local sp = width(" ")
  local n = 0
  for para in string.gfind(text .. "\n", "([^\n]*)\n") do
    n = n + 1
    local cur = 0
    for word in string.gfind(para, "%S+") do
      local ww = width(word)
      if cur == 0 then cur = ww
      elseif cur + sp + ww <= w then cur = cur + sp + ww
      else n = n + 1; cur = ww end
    end
  end
  local g = 0
  if fs.GetStringWidth then
    local old = fs:GetText()
    fs:SetText(text)
    local sw = fs:GetStringWidth() or 0
    g = math.ceil(sw / w)
    fs:SetText(old)
  end
  return math.max(n, g)
end
-- 6.1.4 (W27): a multi-line text with a set line height (S6/S6a: 20 px). The game draws each line at the font's own
-- line box (Alegreya Sans: 1.2 em = 16.8 px at 14) plus the spacing, so "spacing 6" made 23 px lines and the
-- 6.1.3 About text ran out of its box. Measured once per font and size on a probe; returns the line pitch used.
local LINEBOX = {}
function U.SetLineHeight(fs, lh)
  local key = (fs.ogFont or "sans") .. ":" .. (fs.ogSize or 13)
  local h = LINEBOX[key]
  if not h then
    local p = (fs.GetParent and fs:GetParent() or UIParent):CreateFontString(nil, "OVERLAY")
    local font, size = fs:GetFont()
    if font then p:SetFont(font, size or fs.ogSize or 13) end
    p:SetText("Ag")
    h = p:GetHeight() or 0
    if h <= 0 or h > 3 * (fs.ogSize or 13) then h = 1.2 * (fs.ogSize or 13) end
    p:SetText(""); p:Hide()
    LINEBOX[key] = h
  end
  if fs.SetSpacing then fs:SetSpacing(math.max(0, lh - h)) end
  return math.max(lh, h)
end
-- the width of a box around a label: the label + padding on both sides + the 1 px border on both sides
function U.BoxW(fs, text, pad) return U.LabelW(fs, text) + 2 * pad + 2 end
-- 6.1.2 (addendum 9 §2, option C): a title row's stats line that must fit in avail px. parts = { {key, text}, ... }
-- (keys time, dps, taken, deaths). Full first; then without deaths; then without taken; then "time · DPS" only.
-- A number is never cut: the line is set with U.Num (its full width) and returned with its width.
function U.FitStats(fs, parts, avail)
  local function join(skip)
    local t = {}
    for _, p in ipairs(parts or {}) do if not skip[p[1]] then table.insert(t, p[2]) end end
    return table.concat(t, " · ")
  end
  local tries = { {}, { deaths = true }, { deaths = true, taken = true } }
  local text
  for _, skip in ipairs(tries) do
    text = join(skip)
    fs:SetText(text)
    if U.TextFits(fs, text) <= (avail or 0) then break end
  end
  U.Num(fs, text)
  return text
end
function U.Num(fs, text)
  -- measure with room to spare first: a string squeezed into an older, narrower width can measure short
  fs:SetWidth(2000)
  fs:SetText(text or "")
  fs:SetWidth(U.TextFits(fs, text))
end
-- 6.1.7 (item 15): a name in at most avail px: a longer one ends in "…", cut on whole letters (UTF-8). Measured with
-- the fonts' sign widths (U.LabelW). Sets the text and the width; returns the text shown and true when it was cut.
-- Numbers keep U.Num (never cut); this is for names from the game (abilities, targets, bosses, players, items).
function U.FitText(fs, text, avail)
  text = text or ""
  fs:SetWidth(2000)
  if U.LabelW(fs, text) <= avail then fs:SetText(text); fs:SetWidth(math.min(avail, U.LabelW(fs, text))); return text, false end
  local cut, b = text, nil
  while string.len(cut) > 1 do
    repeat
      b = string.byte(cut, string.len(cut))
      cut = string.sub(cut, 1, string.len(cut) - 1)
    until not b or b < 128 or b >= 192 or string.len(cut) == 0
    cut = string.gsub(cut, "[%s·]+$", "")
    if U.LabelW(fs, cut .. "…") <= avail then break end
  end
  local shown = cut .. "…"
  fs:SetText(shown); fs:SetWidth(math.max(1, math.min(avail, U.LabelW(fs, shown))))
  return shown, true
end
-- 6.1.7 (item 15): a number in at most avail px. Never cut: a long one steps its font down (to 11 px at least).
-- Returns the size used.
function U.NumIn(fs, text, avail, size)
  size = size or fs.ogBase or fs.ogSize or 13
  fs.ogBase = size
  local s = size
  while true do
    if s ~= fs.ogSize then U.SetFont(fs, fs.ogFont, s); fs.ogSize = s end
    if U.LabelW(fs, text) <= avail or s <= 11 then break end
    s = s - 1
  end
  U.Num(fs, text)
  if fs:GetWidth() > avail and U.LabelW(fs, text) <= avail then fs:SetWidth(avail) end
  return s
end
-- 6.1.7 (item 15): a title row (name, 12 px, stats) in avail px. The name gets what is left after the shortest
-- stats ("time · DPS"); a longer name ends in "…" and shows in full on hover (hit = a frame over the name).
function U.FitTitleRow(title, hit, stats, full, parts, avail)
  local t = {}
  for _, p in ipairs(parts or {}) do if p[1] ~= "deaths" and p[1] ~= "taken" then table.insert(t, p[2]) end end
  local short = table.concat(t, " · ")
  stats:SetText(short)
  local minW = short ~= "" and (U.TextFits(stats, short) + 12) or 0
  local _, cut = U.FitText(title, full, math.max(40, avail - minW))
  if hit then
    hit:ClearAllPoints(); hit:SetPoint("TOPLEFT", title, "TOPLEFT", 0, 0); hit:SetPoint("BOTTOMRIGHT", title, "BOTTOMRIGHT", 0, 0)
    hit.tipT = cut and { full } or nil
    hit:EnableMouse(cut and true or false)
  end
  if parts then U.FitStats(stats, parts, avail - (title:GetWidth() or 0) - 12) end
  return cut
end
-- 6.1.7 (item 15): a name in a row, w px wide: ends in "…" when longer; owner (the row) shows it in full on hover
function U.FitName(fs, text, w, owner)
  local _, cut = U.FitText(fs, text, w)
  if owner then owner.tipT = cut and { text } or nil end
  return cut
end
-- a hover with a title, a grey line and rows (left, right), for pills and cut names; tip = { title, sub, rows }.
-- 6.1.7: named TipRows (U.TipShow is U.React's one-line hover, set further down) and kept in tipT, never tip: a table there
-- made GameTooltip:SetText fail, 64 errors in the 18:23 report, raised inside Atlas-CFM's SetText wrapper).
function U.TipRows(owner, tip)
  if not tip or not tip[1] then return end
  GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
  GameTooltip:SetText(tostring(tip[1]), 1, 1, 1)
  if tip[2] and tip[2] ~= "" then GameTooltip:AddLine(tip[2], 0.62, 0.65, 0.72, true) end
  for _, r in ipairs(tip[3] or {}) do GameTooltip:AddDoubleLine(r[1], r[2] or "", 0.85, 0.87, 0.9, 1, 1, 1) end
  GameTooltip:Show()
end
function U.TipOn(f)
  f:EnableMouse(true)
  f:SetScript("OnEnter", function() U.TipRows(this, this.tipT) end)
  f:SetScript("OnLeave", function() GameTooltip:Hide() end)
end
function U.SetFont(fs, font, size)
  local path = U.FONT[font] or U.FONT.sans
  fs.ogFont, fs.ogSize = font, size   -- U.TextFits and U.DY read these (6.1.2)
  if not fs:SetFont(path, size) then
    U.fontFailed[font] = true
    fs:SetFont(GAME_FONT, size)
  end
end

-- ---------- shapes (design export §4) ----------
local P2 = { [3] = 8, [4] = 8, [6] = 16, [8] = 16, [10] = 32, [12] = 32, [14] = 32 }
U.texFailed = false

local function tex(f, layer, color, alpha)
  local t = f:CreateTexture(nil, layer)
  t:SetTexture(WHITE)
  t:SetVertexColor(hex(color))
  t:SetAlpha(alpha or 1)
  return t
end
local function corner(f, layer, file, r, quarter, color, alpha)
  local t = f:CreateTexture(nil, layer)
  local ok = t:SetTexture(DIR .. "tex\\" .. file)
  if not ok then t:Hide(); return nil end
  local p = P2[r] or 32
  local a, b = r / p, 2 * r / p
  if quarter == "TL" then t:SetTexCoord(0, a, 0, a)
  elseif quarter == "TR" then t:SetTexCoord(a, b, 0, a)
  elseif quarter == "BL" then t:SetTexCoord(0, a, a, b)
  else t:SetTexCoord(a, b, a, b) end
  t:SetWidth(r); t:SetHeight(r)
  -- 6.1.6 (W28, Kaosslol's fix): the full form (point, frame, point, x, y); the point-only form is refused on the
  -- new Octo client ("Usage: <unnamed>:SetPoint(...)" at login, and the window never built)
  local pt = quarter == "TL" and "TOPLEFT" or quarter == "TR" and "TOPRIGHT" or quarter == "BL" and "BOTTOMLEFT" or "BOTTOMRIGHT"
  t:SetPoint(pt, f, pt, 0, 0)
  t:SetVertexColor(hex(color))
  t:SetAlpha(alpha or 1)
  return t
end

-- Paints a rounded box on frame f (fill and/or 1 px border). o = { r, fill, fillA, line, lineA, top (top corners only) }
-- Returns a handle with :SetFill(hex) / :SetLine(hex) so states (picked, failed) can change colour.
function U.Box(f, o)
  local r = o.r or 0
  local h = { fills = {}, lines = {} }
  local round = r > 0
  -- corners first: if their texture is missing, everything is drawn square instead
  local cf, cl = {}, {}
  -- 6.1.1 (addendum 8 §2): the border sits on its own frame above the box (like the portrait ring), so a picture or
  -- a child frame never covers it
  local ef = f
  if o.line and CreateFrame then
    ef = CreateFrame("Frame", nil, f)
    ef:SetAllPoints(f)
    if f.GetFrameLevel and ef.SetFrameLevel then ef:SetFrameLevel((f:GetFrameLevel() or 1) + 2) end
    h.edgeFrame = ef
  end
  if round then
    local qs = o.top and { "TL", "TR" } or { "TL", "TR", "BL", "BR" }
    for _, q in ipairs(qs) do
      if o.fill then local t = corner(f, "BACKGROUND", "fill" .. r .. ".tga", r, q, o.fill, o.fillA); if not t then round = false else cf[q] = t end end
      if o.line then local t = corner(ef, "OVERLAY", "ring" .. r .. ".tga", r, q, o.line, o.lineA); if not t then round = false else cl[q] = t end end
    end
    if not round then
      U.texFailed = true
      for _, t in pairs(cf) do t:Hide() end
      for _, t in pairs(cl) do t:Hide() end
      cf, cl = {}, {}
    end
  end
  local R = round and r or 0
  local RB = (round and not o.top) and r or 0   -- radius at the bottom
  if o.fill then
    local c = tex(f, "BACKGROUND", o.fill, o.fillA)
    c:SetPoint("TOPLEFT", R, 0); c:SetPoint("BOTTOMRIGHT", -R, 0)
    table.insert(h.fills, c)
    if R > 0 then
      local l = tex(f, "BACKGROUND", o.fill, o.fillA)
      l:SetPoint("TOPLEFT", 0, -R); l:SetPoint("BOTTOMLEFT", 0, RB); l:SetWidth(R)
      local rr = tex(f, "BACKGROUND", o.fill, o.fillA)
      rr:SetPoint("TOPRIGHT", 0, -R); rr:SetPoint("BOTTOMRIGHT", 0, RB); rr:SetWidth(R)
      table.insert(h.fills, l); table.insert(h.fills, rr)
      if o.top then
        -- square bottom corners: the side strips reach the bottom (RB = 0 above)
      end
    end
    for _, t in pairs(cf) do table.insert(h.fills, t) end
  end
  if o.line then
    -- 6.1.1 (addendum 8 §2): a solid 1 px edge is drawn as a 3 px strip of tex\\edgeh / edgev with the line in its
    -- middle row. At 1:1 it's the same sharp 1 px line inside the box; when the screen scales the game window a
    -- little (a Mac window that doesn't fit), the texture is filtered instead of a pixel row being dropped.
    -- side: "T", "B", "L", "R"
    local function edge(side, a, b)
      local t
      local horiz = side == "T" or side == "B"
      -- 6.1.2 (addendum 9 §1): one outline rule, no dashed outlines anywhere
      do
        t = ef:CreateTexture(nil, "OVERLAY")
        local strip = t:SetTexture(DIR .. "tex\\" .. (horiz and "edgeh.tga" or "edgev.tga"))
        if not strip then t:SetTexture(WHITE) end
        t:SetVertexColor(hex(o.line)); t:SetAlpha(o.lineA or 1)
        local th = strip and 3 or 1
        if strip then if horiz then t:SetTexCoord(0, 1, 0, 0.375) else t:SetTexCoord(0, 0.375, 0, 1) end end
        local d = strip and 1 or 0   -- the strip starts 1 px outside the box, so its middle row is the box's edge row
        if side == "T" then t:SetPoint("TOPLEFT", a, d); t:SetPoint("TOPRIGHT", -a, d); t:SetHeight(th)
        elseif side == "B" then t:SetPoint("BOTTOMLEFT", a, -d); t:SetPoint("BOTTOMRIGHT", -a, -d); t:SetHeight(th)
        elseif side == "L" then t:SetPoint("TOPLEFT", -d, -a); t:SetPoint("BOTTOMLEFT", -d, b); t:SetWidth(th)
        else t:SetPoint("TOPRIGHT", d, -a); t:SetPoint("BOTTOMRIGHT", d, b); t:SetWidth(th) end
      end
      table.insert(h.lines, t)
    end
    edge("T", R)
    if not o.top then edge("B", RB) end
    if not o.noSides then
      edge("L", R, RB)
      edge("R", R, RB)
    end
    for _, t in pairs(cl) do table.insert(h.lines, t) end
  end
  function h:SetFill(c, a) for _, t in ipairs(self.fills) do t:SetVertexColor(hex(c)); if a then t:SetAlpha(a) end end end
  function h:SetLine(c, a) for _, t in ipairs(self.lines) do t:SetVertexColor(hex(c)); if a then t:SetAlpha(a) end end end
  function h:Show(on) for _, t in ipairs(self.fills) do if on then t:Show() else t:Hide() end end for _, t in ipairs(self.lines) do if on then t:Show() else t:Hide() end end end
  return h
end

-- a 1 px horizontal line across frame f at y (from the top), in a colour
function U.HLine(f, y, color, x1, x2)
  local t = tex(f, "BORDER", color or U.C.line)
  t:SetHeight(1)
  t:SetPoint("TOPLEFT", x1 or 0, -y); t:SetPoint("TOPRIGHT", -(x2 or 0), -y)
  return t
end
function U.Rect(f, layer, color, alpha) return tex(f, layer or "ARTWORK", color, alpha) end

-- ---------- hover and press (addendum 4 §3) ----------
-- Every clickable part has three looks: normal, hover (mouse over it) and pressed (button held; the label and icon
-- move 1 px down). A part that can't be used right now is drawn at 40% with no hover or press; its hover says why.
-- look(b, state) paints the part; b.moves = { {region, point, rel, relPoint, x, y}, ... } are what moves on press.
function U.Moves(b, region, point, rel, relPoint, x, y)
  b.moves = b.moves or {}
  table.insert(b.moves, { region, point, rel, relPoint, x or 0, y or 0 })
  region:ClearAllPoints(); region:SetPoint(point, rel, relPoint, x or 0, y or 0)
end
local function tipShow(b)
  local title, line = b.tip, b.tipLine
  if b.off then title, line = b.offWhy, nil end
  if not title then return end
  GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
  GameTooltip:SetText(title, 1, 1, 1)
  if line then GameTooltip:AddLine(line, 0.59, 0.63, 0.71, 1) end
  GameTooltip:Show()
end
U.TipShow = tipShow
function U.React(b, look)
  b.look = look
  function b:Paint()
    local st = "normal"
    if not self.off then st = (self.down and "pressed") or (self.over and "hover") or "normal" end
    self.state = st
    self.look(self, st)
    for _, m in ipairs(self.moves or {}) do
      local down = st == "pressed" and not (self.isTab and self.picked)
      m[1]:ClearAllPoints(); m[1]:SetPoint(m[2], m[3], m[4], m[5], m[6] - (down and 1 or 0))
    end
    self:SetAlpha(self.off and 0.4 or 1)
  end
  -- SetOff(true, "Not in combat"): faded, no hover, no press, no click
  function b:SetOff(off, why)
    self.off = off and true or nil
    self.offWhy = why
    if self.off then self.down = nil end
    self:Paint()
  end
  b:SetScript("OnEnter", function()
    this.over = true; this:Paint(); tipShow(this)
    if this.onEnter and not this.off then this.onEnter() end
  end)
  b:SetScript("OnLeave", function()
    this.over, this.down = nil, nil; this:Paint(); GameTooltip:Hide()
    if this.onLeave then this.onLeave() end
  end)
  b:SetScript("OnMouseDown", function()
    -- a press anywhere in the window closes an open drop-down at once (not its own button: that one toggles it)
    if U.MenuHide and not this.inMenu and this ~= U.menuAnchor then U.MenuHide() end
    if not this.off then this.down = true; this:Paint() end
  end)
  b:SetScript("OnMouseUp", function() this.down = nil; this:Paint() end)
  b:Paint()
end
-- the click, skipped while the part is off
function U.OnClick(b, fn)
  if fn then b:SetScript("OnClick", function() if this.off then return end fn() end) end
end
-- the looks from addendum 4's table
local LOOK = {}
U.LOOK = LOOK
LOOK.primary = function(b, st)
  local c = (st == "hover" and "c597f3") or (st == "pressed" and "9d62d6") or U.C.epic
  b.box:SetFill(c); b.box:SetLine(c)
end
LOOK.button = function(b, st)
  b.box:SetFill(st == "pressed" and U.C.picked or U.C.panel)
  b.box:SetLine((st ~= "normal" or b.lit) and U.C.epic or U.C.line)
end
LOOK.small = function(b, st)
  b.box:SetFill((st == "hover" and U.C.picked) or (st == "pressed" and "3a2a55") or U.C.panel)
  b.box:SetLine(U.C.epic)
end
LOOK.more = function(b, st)
  b.box:SetFill(st == "pressed" and U.C.picked or U.C.panel)
  b.box:SetLine(st == "normal" and U.C.line or U.C.epic)
  b.fs:SetTextColor(hex(st == "normal" and U.C[b.kind.text] or U.C.fg))
end
LOOK.smallgrey = LOOK.more
LOOK.sug = LOOK.small
-- 6.1.5 (O27): the Update button: red, filled, when a newer version was heard; otherwise a plain "Up to date"
LOOK.update = function(b, st)
  if b.newer then
    local c = (st == "hover" and "e6a1ad") or (st == "pressed" and "c97683") or U.C.pvp
    b.box:SetFill(c); b.box:SetLine(c); b.fs:SetTextColor(hex(U.C.bg))
  else
    b.box:SetFill(U.C.panel); b.box:SetLine(U.C.line); b.fs:SetTextColor(hex(U.C.muted))
  end
end
LOOK.chip = function(b, st)
  if b.picked then
    b.box:SetFill(U.C.picked); b.box:SetLine(U.C.epic); b.fs:SetTextColor(hex(U.C.fg))
  else
    b.box:SetFill(st == "pressed" and U.C.picked or U.C.panel)
    b.box:SetLine(st == "normal" and U.C.line or U.C.epic)
    b.fs:SetTextColor(hex(st == "normal" and U.C.muted or U.C.fg))
  end
end
LOOK.tab = function(b, st)
  if b.picked then
    b.box:Show(true); b.box:SetFill(U.C.epic); b.fs:SetTextColor(hex(U.C.white))
  elseif st == "normal" then
    b.box:Show(false); b.fs:SetTextColor(hex(U.C.muted))
  else
    b.box:Show(true); b.box:SetFill(st == "hover" and U.C.panel or U.C.picked); b.fs:SetTextColor(hex(U.C.fg))
  end
end
LOOK.close = function(b, st)
  b.box:SetFill(st == "pressed" and U.C.picked or U.C.bg)
  b.box:SetLine(st == "normal" and U.C.line or U.C.epic)
  b.fs:SetTextColor(hex(st == "normal" and U.C.muted or U.C.fg))
end
-- a clickable row (pulls, players, menu rows): b.hl is its hover fill
LOOK.row = function(b, st)
  if st == "normal" then b.hl:Hide() else b.hl:SetVertexColor(hex(st == "hover" and U.C.rowline or U.C.picked)); b.hl:Show() end
end
function U.RowReact(r)
  r.hl = U.Rect(r, "BACKGROUND", U.C.rowline); r.hl:SetPoint("TOPLEFT", 0, 0); r.hl:SetPoint("BOTTOMRIGHT", 0, 1); r.hl:Hide()
  U.React(r, LOOK.row)
end

-- ---------- shared parts (design export §7) ----------
-- 6.1.5 (O24): the Window size slider, 80-200% in steps of 10. The track is the add-on's progress bar (6 px, 3 px
-- corners, rowline, class colour fill, as the Fights pull rows and the strip); a 12 px round thumb; the value on the
-- right. Drag or click to pick, the wheel steps by 10; the size is set when the mouse is let go.
function U.SizeSlider(parent, w)
  local s = CreateFrame("Frame", nil, parent); s:SetWidth(w); s:SetHeight(24)
  local tw = w - 6 - 6 - 44
  s.tw = tw
  s.track = CreateFrame("Frame", nil, s); s.track:SetWidth(tw); s.track:SetHeight(6); s.track:SetPoint("LEFT", 6, 0)
  U.Box(s.track, { r = 3, fill = U.C.rowline })
  s.fill = CreateFrame("Frame", nil, s.track); s.fill:SetPoint("LEFT", 0, 0); s.fill:SetHeight(6); s.fill:SetWidth(6)
  s.fillBox = U.Box(s.fill, { r = 3, fill = U.classHex() })
  s.thumb = CreateFrame("Frame", nil, s); s.thumb:SetWidth(12); s.thumb:SetHeight(12)
  -- above the track and its fill (the fill is the track's child, one level up): the handle sits on top of the bar
  if s.thumb.SetFrameLevel and s.track.GetFrameLevel then s.thumb:SetFrameLevel((s.track:GetFrameLevel() or 1) + 3) end
  U.Box(s.thumb, { r = 6, fill = U.C.fg })
  s.val = U.Text(s, "mono", 13, U.C.fg); s.val:SetJustifyH("RIGHT")
  s.val:SetPoint("RIGHT", 0, 0)
  local function at(v) return (v - U.SIZE_MIN) / (U.SIZE_MAX - U.SIZE_MIN) * tw end
  function s:SetValue(v)
    v = U.ClampSize(v) or 100
    self.v = v
    local x = math.floor(at(v) + 0.5)
    self.fill:SetWidth(math.max(6, x))
    self.thumb:ClearAllPoints(); self.thumb:SetPoint("CENTER", self.track, "LEFT", x, 0)
    U.Num(self.val, v .. "%")
  end
  local function fromCursor()
    local cx = GetCursorPosition()
    local l = s.track:GetLeft()
    if not cx or not l then return s.v end
    local x = cx / s.track:GetEffectiveScale() - l
    return U.ClampSize(U.SIZE_MIN + x / tw * (U.SIZE_MAX - U.SIZE_MIN))
  end
  s:EnableMouse(true)
  s:SetScript("OnMouseDown", function() this.drag = true; this:SetValue(fromCursor()) end)
  s:SetScript("OnUpdate", function() if this.drag then local v = fromCursor(); if v ~= this.v then this:SetValue(v) end end end)
  s:SetScript("OnMouseUp", function() this.drag = nil; if U.SetSize then U.SetSize(this.v) end end)
  if s.EnableMouseWheel then s:EnableMouseWheel(true) end
  s:SetScript("OnMouseWheel", function()
    local v = U.ClampSize((this.v or 100) + (arg1 or 0) * U.SIZE_STEP)
    this:SetValue(v); if U.SetSize then U.SetSize(v) end
  end)
  s:SetScript("OnEnter", function()
    GameTooltip:SetOwner(this, "ANCHOR_RIGHT"); GameTooltip:SetText(OG_L("Window size"), 1, 1, 1)
    GameTooltip:AddLine(OG_L("Also in chat: /og size 80 to 200"), 0.59, 0.63, 0.71, 1); GameTooltip:Show()
  end)
  s:SetScript("OnLeave", function() GameTooltip:Hide() end)
  s:SetValue(100)
  return s
end
local function frame(parent, w, h)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(h)
  if w then b:SetWidth(w) end
  return b
end

-- kind: "primary" | "button" | "small" | "more" | "smallgrey" (Start over: grey border, light text)
-- 6.1.2 (addendum 9 §3): padding each side at least 14 for big buttons, 10 for small ones
local KIND = {
  primary = { h = 30, pad = 14, font = "sansB", size = 14, fill = "epic", line = "epic", text = "white" },
  button = { h = 30, pad = 14, font = "sans", size = 14, fill = "panel", line = "line", text = "fg" },
  small = { h = 24, pad = 10, font = "sans", size = 12.5, fill = "panel", line = "epic", text = "epic" },
  more = { h = 24, pad = 10, font = "sans", size = 12.5, fill = "panel", line = "line", text = "muted" },
  smallgrey = { h = 24, pad = 10, font = "sans", size = 12.5, fill = "panel", line = "line", text = "fg" },
  update = { h = 30, pad = 14, font = "sansB", size = 14, fill = "panel", line = "line", text = "muted" },
  -- 6.2.2: the Gear tab's Suggested and Back buttons (26 px, purple outline, mock-up 15 Dec)
  sug = { h = 26, pad = 12, font = "sans", size = 12.5, fill = "panel", line = "epic", text = "epic" },
}
function U.Button(parent, kind, label, onClick, arrow)
  local k = KIND[kind] or KIND.button
  local b = frame(parent, nil, k.h)
  b.box = U.Box(b, { r = 6, fill = U.C[k.fill], line = U.C[k.line] })
  b.fs = U.Text(b, k.font, k.size, U.C[k.text])
  b.kind = k
  b.kindName = kind
  if arrow then
    b.arrow = b:CreateTexture(nil, "OVERLAY")
    if b.arrow:SetTexture(DIR .. "tex\\arrow.tga") then
      b.arrow:SetWidth(8); b.arrow:SetHeight(8); b.arrow:SetVertexColor(hex(U.C[k.text]))
    else b.arrow:Hide(); b.arrow = nil end
  end
  -- 6.1.2 (addendum 9 §3): the label is centred both ways (with an arrow, label + arrow are centred together);
  -- a select-style button (AlignLeft: the log picker) keeps its label on the left and the arrow on the right
  local function place(self)
    self.moves = nil
    if self.leftAlign then U.Moves(self, self.fs, "LEFT", self, "LEFT", self.kind.pad + 1, U.DY(self.fs))
    else U.Moves(self, self.fs, "CENTER", self, "CENTER", U.DX(self.arrow and -6.5 or 0), U.DY(self.fs)) end
  end
  function b:AlignLeft() self.leftAlign = true; place(self) end
  function b:SetLabel(text)
    self.fs:SetText(text)
    -- the label as it fits (never squeezed) + padding on both sides + the 1 px border on both sides
    local w = U.BoxW(self.fs, text, self.kind.pad)
    if self.arrow then
      self.arrow:ClearAllPoints(); self.arrow:SetPoint("LEFT", self.fs, "RIGHT", 5, -1)
      w = w + 13
    end
    self:SetWidth(w)
  end
  place(b)
  b:SetLabel(label or "")
  U.React(b, LOOK[kind] or LOOK.button)
  U.OnClick(b, onClick)
  return b
end

-- chip: 28 px pill (radius 14); picked = purple border and tint. Label centred, padding 11 each side (addendum 9 §3).
function U.Chip(parent, label, onClick)
  local b = frame(parent, nil, 28)
  b.box = U.Box(b, { r = 14, fill = U.C.panel, line = U.C.line })
  b.fs = U.Text(b, "sansM", 12.5, U.C.muted)
  U.Moves(b, b.fs, "CENTER", b, "CENTER", U.DX(), U.DY(b.fs))
  b.fs:SetText(label)
  b:SetWidth(U.BoxW(b.fs, label, 11))
  function b:SetPicked(on) self.picked = on; self:Paint() end
  U.React(b, LOOK.chip)
  U.OnClick(b, onClick)
  return b
end

-- tag: 20 px pill. kind: bags | bank | ok | update | bis | missing
local TAG = {
  bags = { fill = "bags", text = "bg" }, bank = { fill = "bank", text = "bg" }, ok = { fill = "eq", text = "bg" },
  update = { fill = "next", text = "bg" }, bis = { line = "next", text = "next" }, missing = { line = "pvp", text = "pvp" },
  muted = { line = "muted", text = "muted" },
  combat = { line = "combat", text = "combat" },   -- 15 Dec (Geo: "the colors don't match"): the window outline's red
  time = { fill = "bg", line = "muted", text = "fg" },   -- 6.1.9: the Timeline cursor time (filled, so nothing shows through)
  wip = { fill = "check", text = "bg" },   -- 6.1.3: yellow WIP pill (spec O-2)
  wipsoft = { fill = "wipbg", text = "check" },
  place = { fill = "placebg", text = "ver" },   -- 6.2.2: where an item drops (Suggested list)   -- 6.2.2: the standing WIP look, yellow text on #352d0f
}
function U.Tag(parent)
  local t = CreateFrame("Frame", nil, parent)
  t:SetHeight(20)
  t.boxes = {}
  t.fs = U.Text(t, "sansB", 11, U.C.bg)
  t.fs:SetPoint("CENTER", U.DX(), U.DY(t.fs))
  function t:Set(kind, label)
    local k = TAG[kind] or TAG.ok
    if not self.boxes[kind] then
      self.boxes[kind] = U.Box(self, { r = 10, fill = k.fill and U.C[k.fill], line = k.line and U.C[k.line] })
    end
    for kk, bx in pairs(self.boxes) do bx:Show(kk == kind) end
    self.fs:SetText(label)
    self.fs:SetTextColor(hex(U.C[k.text]))
    self:SetWidth(U.BoxW(self.fs, label, 8))   -- padding 8 each side (addendum 9 §3)
  end
  return t
end

-- 6.2.2: the 36 x 20 On/Off switch (Settings' own, shared with the setup page). onClick(newState)
function U.Switch(parent, onClick)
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
  t:SetPicked(false)
  return t
end

-- tab: 34 px, top corners rounded 8, Alegreya SC 17
function U.Tab(parent, label, onClick)
  local b = frame(parent, nil, 34)
  b.box = U.Box(b, { r = 8, top = true, fill = U.C.epic })
  b.fs = U.Text(b, "sc", 17, U.C.muted)
  U.Moves(b, b.fs, "CENTER", b, "CENTER", U.DX(), U.DY(b.fs))
  b.fs:SetText(label)
  b:SetWidth(U.BoxW(b.fs, label, 15))
  b.isTab = true
  function b:SetPicked(on) self.picked = on; self:Paint() end
  -- a picked tab doesn't react to hover or press (addendum 4 §3)
  U.React(b, function(self, st) if self.picked then st = "normal" end LOOK.tab(self, st) end)
  U.OnClick(b, onClick)
  return b
end

-- number box: fill panel, 1 px line, radius 8. Returns frame with .num and .lbl
function U.NumBox(parent, w, h, numFont, numSize, padX, padY)
  local f = CreateFrame("Frame", nil, parent)
  f:SetWidth(w); f:SetHeight(h)
  f.box = U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  f.num = U.Text(f, numFont or "monoM", numSize or 18, U.C.fg)
  -- 6.1.2 (addendum 9 §3): left as before, only the up-down font offset added
  f.num:SetPoint("TOPLEFT", (padX or 12) + 1, -((padY or 7) + 1) + U.DY(f.num))
  f.lbl = U.Text(f, "sans", 12, U.C.muted)
  f.lbl:SetPoint("BOTTOMLEFT", (padX or 12) + 1, (padY or 7) + 1 + U.DY(f.lbl))
  return f
end

-- item / ability icon: game texture with a 1 px border in the quality colour, radius 4
function U.Icon(parent, size, quality)
  local f = CreateFrame("Button", nil, parent)
  f:SetWidth(size); f:SetHeight(size)
  f.frameBox = U.Box(f, { r = 4, fill = U.C.panel, line = quality and U.QUALITY[quality] or U.C.line })
  f.tex = f:CreateTexture(nil, "ARTWORK")
  f.tex:SetPoint("TOPLEFT", 1, -1); f.tex:SetPoint("BOTTOMRIGHT", -1, 1)
  f.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  function f:SetIcon(path, q)
    if path then self.tex:SetTexture(path); self.tex:Show() else self.tex:Hide() end
    self.frameBox:SetLine(q and U.QUALITY[q] or U.C.line)
  end
  return f
end

-- ---------- numbers and words ----------
function U.Comma(n)
  if not n then return "—" end
  local neg = n < 0
  local s = string.format("%d", math.floor(math.abs(n) + 0.5))
  local out = ""
  local sep = OG_Lang and OG_Lang() == "fr" and " " or ","   -- 6.1.8 (O33): French writes 1 234
  while string.len(s) > 3 do out = sep .. string.sub(s, -3) .. out; s = string.sub(s, 1, -4) end
  return (neg and "-" or "") .. s .. out
end
function U.Clock(secs)
  secs = math.floor((secs or 0) + 0.5)
  return string.format("%d:%02d", math.floor(secs / 60), math.mod(secs, 60))
end
local MON = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
local MON_FR = { "janv.", "févr.", "mars", "avr.", "mai", "juin", "juil.", "août", "sept.", "oct.", "nov.", "déc." }
function U.Day(t)                                                                               -- 3 Dec / 3 déc.
  local m = tonumber(date("%m", t))
  return tonumber(date("%d", t)) .. " " .. ((OG_Lang and OG_Lang() == "fr") and MON_FR[m] or MON[m])
end
function U.DayTime(t) return U.Day(t) .. ", " .. date("%H:%M", t) end                          -- 3 Dec, 01:56

-- 6.2.3 (Lead 16 Dec 04:15, Bagshui.Tooltips.lua:316 "arithmetic on a nil value"): OctoGear's tooltips sat "at the
-- mouse" with ANCHOR_CURSOR, which gives the tooltip no points, so its GetTop / GetBottom are nil and add-ons that
-- place things next to the tooltip (Bagshui's Alt / Ctrl / Shift info tooltip) failed. Now the tooltip is placed
-- with a real point at the mouse and follows it while shown: the same look, and GetTop / GetBottom always work.
local tipOwner
local function tipPlace()
  if not GetCursorPosition then return end
  local s = UIParent:GetEffectiveScale()
  if not s or s == 0 then s = 1 end
  local x, y = GetCursorPosition()
  x, y = (x or 0) / s, (y or 0) / s
  local W, H = UIParent:GetWidth() or 0, UIParent:GetHeight() or 0
  local w, h = GameTooltip:GetWidth() or 0, GameTooltip:GetHeight() or 0
  -- like the game's cursor tooltip: above and to the right of the mouse, turned over at the screen's edges
  local right = W > 0 and x + w > W
  local down = H > 0 and y + 4 + h > H
  local pt = (down and "TOP" or "BOTTOM") .. (right and "RIGHT" or "LEFT")
  GameTooltip:ClearAllPoints()
  GameTooltip:SetPoint(pt, UIParent, "BOTTOMLEFT", x, down and (y - 4) or (y + 4))
end
local tipFollow = CreateFrame("Frame")
tipFollow:Hide()
tipFollow:SetScript("OnUpdate", function()
  local owned = tipOwner and GameTooltip:IsShown()
  if owned and GameTooltip.IsOwned then owned = GameTooltip:IsOwned(tipOwner) end
  if not owned then tipOwner = nil; tipFollow:Hide() return end
  tipPlace()
end)
-- use in place of GameTooltip:SetOwner(owner, "ANCHOR_CURSOR"); call U.TipShown() after GameTooltip:Show()
function U.TipAtMouse(owner)
  GameTooltip:SetOwner(owner, "ANCHOR_NONE")
  tipOwner = owner
  tipPlace()
  tipFollow:Show()
end
-- after Show: the size is known now, so place it again (turned over at the screen's edges)
function U.TipShown() if tipOwner then tipPlace() end end
U.TipPlace = tipPlace   -- tests

-- tooltips: items by link, abilities by spell name from the saved spellbook
function U.ItemHover(f, getLink)
  f:SetScript("OnEnter", function()
    local link = getLink()
    if not link then return end
    -- 16 Dec (Geo): at the mouse, so the icon and the name show it in the same place
    U.TipAtMouse(this)
    local _, _, item = string.find(link, "(item:[%d:]+)")
    GameTooltip:SetHyperlink(item or link)
    GameTooltip:Show()
    U.TipShown()
  end)
  f:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

-- ---------- Shift + Click: the item's link in the chat box (addendum 5 §5; style guide rules.md, 4 Dec) ----------
-- Like the game's own bags: Shift + Click on an item (its icon or its name) puts the item link in the chat box,
-- opening the box when it's closed. A normal click does what it did before. The link is the game's own item link,
-- so it opens in the Atlas like any other item link.
-- link: "item:19406:0:0:0" (or a full link); the name and quality come from the game, else the add-on's save
local GAMEQ = { [0] = "9d9d9d", [1] = "ffffff", [2] = "1eff00", [3] = "0070dd", [4] = "a335ee", [5] = "ff8000" }
function U.ChatLink(link)
  if not link then return nil end
  if string.find(link, "|H", 1, true) then return link end
  local _, _, item = string.find(link, "(item:[%d:]+)")
  local _, _, id = string.find(item or "", "item:(%d+)")
  if not id then return nil end
  local name, _, q = GetItemInfo(tonumber(id))
  local x = type(OctoGearDB) == "table" and OctoGearDB.items and OctoGearDB.items[tonumber(id)]
  if not name and x and x.t then name = string.gsub(x.t, "\n.*$", "") end
  if not q and x then q = x.q end
  if not name then return nil end
  -- the game's own link colours (ITEM_QUALITY_COLORS), not the add-on's display colours, so the link is the game's
  local hexq = GAMEQ[q or 1] or GAMEQ[1]
  return "|cff" .. hexq .. "|H" .. item .. "|h[" .. name .. "]|h|r"
end
function U.PutLink(link)
  local l = U.ChatLink(link)
  if not l then return false end
  local box = ChatFrameEditBox
  if box and box:IsVisible() then box:Insert(l)
  elseif ChatFrame_OpenChat then ChatFrame_OpenChat(l)
  else return false end
  return true
end
-- f: a Button (an icon) or any frame; getLink() gives the item's link. Keeps f's own click for a normal click.
function U.ShiftLink(f, getLink)
  if f.RegisterForClicks then f:RegisterForClicks("LeftButtonUp") end
  local own = f:GetScript("OnClick")
  f:SetScript("OnClick", function()
    if IsShiftKeyDown and IsShiftKeyDown() then U.PutLink(getLink()) return end
    if own then own() end
  end)
end
-- a clickable cover over a FontString (an item's name): its hover shows the item, Shift + Click links it
function U.NameLink(parent, fs, getLink)
  local b = CreateFrame("Button", nil, parent)
  b:SetPoint("TOPLEFT", fs, "TOPLEFT", 0, 0); b:SetPoint("BOTTOMRIGHT", fs, "BOTTOMRIGHT", 0, 0)
  b:EnableMouse(true)
  U.ItemHover(b, function() return getLink() end)
  U.ShiftLink(b, getLink)
  return b
end

-- ---------- an item the game hasn't seen yet: ask for it once, then draw again (addendum 5 §7.5) ----------
-- GetItemInfo gives no icon for an item that isn't in the game's cache (Crystal Adorned Crown in Upgrades). A hidden
-- tooltip set to the item makes the game fetch it, the same as hovering it. Out of combat only, once per item.
local asked, qtip, qframe, qwait = {}, nil, nil, 0
-- 6.1.7: true once an item was asked for and its answer had time to come (1.5 s)
function U.ItemAsked(id) local t = asked[tonumber(id) or 0]; return (t and GetTime() - t >= 1.5) and true or false end
function U.AskItem(id, redraw)
  id = tonumber(id)
  if not id or asked[id] or U.InCombat() then return end
  asked[id] = GetTime()
  if not qtip then
    qtip = CreateFrame("GameTooltip", "OctoGear_AskTip", UIParent, "GameTooltipTemplate")
    qframe = CreateFrame("Frame")
    qframe:Hide()
    qframe:SetScript("OnUpdate", function()
      qwait = qwait - (arg1 or 0)
      if qwait > 0 then return end
      qframe:Hide()
      if qframe.redraw and not U.InCombat() then qframe.redraw() end
    end)
  end
  qtip:SetOwner(UIParent, "ANCHOR_NONE")
  qtip:SetHyperlink("item:" .. id .. ":0:0:0")
  qtip:Hide()
  qframe.redraw = redraw
  qwait = 1.5
  qframe:Show()
end

-- never in combat (vision §6, design export §12)
function U.InCombat() return UnitAffectingCombat and UnitAffectingCombat("player") end

-- 1 board px = 1 screen px at 100% (design export §1)
local function screenH()
  local _, _, w, h = string.find(GetCVar("gxResolution") or "", "(%d+)x(%d+)")
  return tonumber(h) or 1080
end
-- 6.1.5 (O24): window size for big screens. First open picks it from the screen height (1440p 100%, 2160p 150%,
-- 2880p and up 200%; smaller screens 100%) and keeps it with the character; Settings › Window size and /og size <n>
-- change it (80-200%, steps of 10%). The layout is the same at every size: the whole window and the strip scale.
U.SIZE_MIN, U.SIZE_MAX, U.SIZE_STEP = 80, 200, 10
function U.DefaultSize()
  local p = math.floor(screenH() / 14.4 / 10 + 0.5) * 10
  return math.max(100, math.min(200, p))
end
function U.ClampSize(v)
  v = tonumber(v)
  if not v then return nil end
  v = math.floor(v / 10 + 0.5) * 10
  return math.max(U.SIZE_MIN, math.min(U.SIZE_MAX, v))
end
function U.SizePct()
  local c = U.Char()
  local v = c and c.ui and U.ClampSize(c.ui.size)
  if v then return v end
  v = U.DefaultSize()
  if c then c.ui = c.ui or {}; c.ui.size = v end   -- first open: picked once, then kept per character
  return v
end
function U.ScaleFor()
  local h = screenH()
  local eff = UIParent:GetEffectiveScale()
  if not eff or eff <= 0 then eff = 1 end
  U.sizeF = U.sizeF or (U.SizePct() / 100)
  return (768 / h) / eff * U.SizePct() / 100
end

-- the character's saved table (gear, logs, runs, window position)
function U.Char()
  local db = OctoGearDB
  if type(db) ~= "table" or type(db.chars) ~= "table" then return nil end
  return db.chars[(UnitName("player") or "?") .. " - " .. (GetRealmName() or "?")]
end
-- 6.1.8 (O37): is this player a healer in this pull? Your own characters (any character in OctoGear's save on this
-- realm): the talent tree with the most points (Restoration druid, Holy or Discipline priest, Holy paladin,
-- Restoration shaman). Everyone else (the log has no talents for them): a class that can heal whose healing is
-- larger than their damage. Returns the answer and what it used ("talents" or "healing").
local HEALTREE = { DRUID = { Restoration = 1 }, PRIEST = { Holy = 1, Discipline = 1 }, PALADIN = { Holy = 1 },
  SHAMAN = { Restoration = 1 } }
function U.IsHealer(name, cls, d, h)
  local ht = HEALTREE[cls or ""]
  if not ht or (h or 0) <= 0 then return false, "healing" end
  local db = OctoGearDB
  local c = name and type(db) == "table" and type(db.chars) == "table" and db.chars[name .. " - " .. (GetRealmName() or "?")]
  if type(c) == "table" and type(c.tabs) == "table" then
    local top, tp = nil, 0
    for i = 1, 3 do local t = c.tabs[i]; if type(t) == "table" and (t.points or 0) > tp then top, tp = t.name, t.points end end
    if top then return ht[top] ~= nil, "talents" end
  end
  return (h or 0) > (d or 0), "healing"
end
function U.Version() return GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or "?" end

-- ---------- 6.1.8 (O42): the website's loading look ----------
-- Grey rounded bars with a lighter band sweeping across them every 1.6 s, like the site's skeleton (.fskel), shown
-- where a list is still loading. Cheap: one OnUpdate while shown moves one band texture pair per bar.
-- U.Skeleton(parent, w, rows) returns a frame (TOPLEFT it yourself); rows = bar widths as parts of w (default 5 bars).
local SK_H, SK_GAP, SK_LOOP, SK_BAND = 12, 12, 1.6, 0.35
function U.Skeleton(parent, w, rows)
  rows = rows or { 1, 0.86, 0.94, 0.7, 0.82 }
  local f = CreateFrame("Frame", nil, parent)
  f:SetWidth(w); f:SetHeight(table.getn(rows) * (SK_H + SK_GAP) - SK_GAP)
  f.bars = {}
  for i, part in ipairs(rows) do
    local b = CreateFrame("Frame", nil, f)
    local bw = math.floor(w * part + 0.5)
    b:SetWidth(bw); b:SetHeight(SK_H)
    b:SetPoint("TOPLEFT", f, "TOPLEFT", 0, -(i - 1) * (SK_H + SK_GAP))
    U.Box(b, { r = 6, fill = U.C.line })
    -- the band: two halves, fading in and out (the panel colour shows through, as on the site)
    local l, r = U.Rect(b, "OVERLAY", U.C.panel), U.Rect(b, "OVERLAY", U.C.panel)
    for _, t in ipairs({ l, r }) do t:SetHeight(SK_H) end
    table.insert(f.bars, { f = b, w = bw, l = l, r = r })
  end
  local cr, cg, cb = U.hex(U.C.panel)
  local PEAK = 0.55
  -- place one half from x0 to x1 inside the bar, its alpha going a0 -> a1 (cut at the bar's edges, the fade kept)
  local function put(t, bar, x0, x1, a0, a1)
    local a, z = math.max(0, x0), math.min(bar.w, x1)
    if z - a < 1 then t:Hide() return end
    t:ClearAllPoints(); t:SetPoint("TOPLEFT", bar.f, "TOPLEFT", a, 0); t:SetWidth(z - a); t:Show()
    local fa = a0 + (a1 - a0) * (a - x0) / (x1 - x0)
    local fz = a0 + (a1 - a0) * (z - x0) / (x1 - x0)
    if t.SetGradientAlpha then t:SetGradientAlpha("HORIZONTAL", cr, cg, cb, fa, cr, cg, cb, fz)
    else t:SetAlpha((fa + fz) / 2) end
  end
  local function draw()
    local p = math.mod(GetTime(), SK_LOOP) / SK_LOOP
    for _, bar in ipairs(f.bars) do
      local bw = math.floor(bar.w * SK_BAND)
      local x = -bw + p * (bar.w + bw)
      put(bar.l, bar, x, x + bw / 2, 0, PEAK); put(bar.r, bar, x + bw / 2, x + bw, PEAK, 0)
    end
  end
  f:SetScript("OnUpdate", draw)
  f:SetScript("OnShow", draw)
  draw()
  return f
end
