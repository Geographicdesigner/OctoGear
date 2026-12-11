-- OctoGear 7.0 test (Geo 11 Dec, mock haki-onscreen-r1): Haki on screen, for testing. Off by default.
-- Up to four short lines: the boss's next hit, your target's cast, time to kill, who runs out of mana first.
-- A line shows only while Haki has an answer. Text like the Dots window (white, 1 px black shadow); an optional
-- plain panel behind it, 0-100 % (Settings › Haki › Background, default 0: none). Moved with Settings › Dots › Move.
-- Its own file so it can go without touching Haki.lua. Updates 10 times a second; nothing is made while it runs.
local H = OG_Haki
local U = OG_UI
if not H or not U then return end

local LINE_H, PAD, WORD_W, NUM_W = 22, 6, 46, 34
local RED = "ff5a4e"
local win, lines

function H.ShowOn() return H.DB().show == true end
function H.BgAlpha() return (H.DB().bg or 0) / 100 end

local function shadow(fs) if fs.SetShadowOffset then fs:SetShadowOffset(1, -1) end; if fs.SetShadowColor then fs:SetShadowColor(0, 0, 0, 1) end end

local function build()
  win = CreateFrame("Frame", "OctoGear_Haki", UIParent)
  win:SetWidth(220); win:SetHeight(4 * LINE_H + 2 * PAD); win:SetFrameStrata("MEDIUM")
  local pos = H.DB().pos
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("TOPLEFT", UIParent, "CENTER", -560, 40) end
  win:EnableMouse(false)
  if win.SetMovable then win:SetMovable(true) end
  -- the background: the window colour, its strength set by the frame's alpha
  win.bg = CreateFrame("Frame", nil, win); win.bg:SetAllPoints(win)
  U.Box(win.bg, { r = 6, fill = U.C.bg })
  -- the move frame (only while moving)
  win.mv = CreateFrame("Frame", nil, win)
  win.mv:SetPoint("TOPLEFT", win, "TOPLEFT", -PAD, PAD + 20); win.mv:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", PAD, -PAD)
  U.Box(win.mv, { r = 8, fill = U.C.panel, line = U.C.epic })
  win.mv.lbl = U.Text(win.mv, "sansB", 10.5, U.C.fg); win.mv.lbl:SetPoint("TOPLEFT", win.mv, "TOPLEFT", PAD + 4, -PAD - 2)
  win.mv.lbl:SetText(OG_L("Haki · drag me, then Done in Settings"))
  win.mv:EnableMouse(true)
  if win.mv.RegisterForDrag then win.mv:RegisterForDrag("LeftButton") end
  win.mv:SetScript("OnDragStart", function() win:StartMoving() end)
  win.mv:SetScript("OnDragStop", function()
    win:StopMovingOrSizing()
    local p, _, _, x, y = win:GetPoint(1)
    H.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  win.mv:Hide()
  -- the text sits above the background and the move frame
  local top = CreateFrame("Frame", nil, win); top:SetAllPoints(win)
  if top.SetFrameLevel and win.mv.GetFrameLevel then top:SetFrameLevel((win.mv:GetFrameLevel() or 1) + 4) end
  lines = {}
  for i = 1, 4 do
    local l = {}
    l.w = U.Text(top, "sans", 12, U.C.white); l.w:SetWidth(WORD_W)
    l.n = U.Text(top, "sansB", 17, U.C.white); l.n:SetWidth(NUM_W); l.n:SetJustifyH("RIGHT")
    l.x = U.Text(top, "sans", 12, U.C.white)
    for _, fs in ipairs({ l.w, l.n, l.x }) do shadow(fs) end
    lines[i] = l
  end
  win:Hide()
end

-- one line: word, number, the rest
local function put(i, word, num, rest, red)
  local l = lines[i]
  l.w:SetText(OG_L(word)); l.n:SetText(num); l.x:SetText(rest or "")
  l.n:SetTextColor(U.hex(red and RED or U.C.white))
  local y = -PAD - (i - 1) * LINE_H
  l.w:ClearAllPoints(); l.w:SetPoint("LEFT", win, "TOPLEFT", PAD + 4, y - LINE_H / 2)
  l.n:ClearAllPoints(); l.n:SetPoint("LEFT", l.w, "RIGHT", 6, 0)
  l.x:ClearAllPoints(); l.x:SetPoint("LEFT", l.n, "RIGHT", 6, 0)
  l.w:Show(); l.n:Show(); l.x:Show()
end
local function hideFrom(i) for k = i, 4 do local l = lines[k]; l.w:Hide(); l.n:Hide(); l.x:Hide() end end

local function num(s) if s < 10 then return string.format("%.1f", s) end return tostring(math.floor(s + 0.5)) end
local function short(name) if name and string.len(name) > 14 then return string.sub(name, 1, 13) .. "…" end return name end

-- what the lines say now; returns how many
function H.Lines(sample)
  local n = 0
  if sample then
    put(1, "Hit in", "0.4", OG_L("on %s", "Pivita"), true); put(2, "Cast", "1.2", "Thunderclap")
    put(3, "Dies in", "34", ""); put(4, "Mana", "29", OG_L("%s first", "Kloe"))
    return 4
  end
  local s = H.Swing()
  if s then n = n + 1; local who = H.SwingTarget(); put(n, "Hit in", num(s), who and OG_L("on %s", short(who)) or "", s < 0.5) end
  local c, sp = H.CastLeft()
  if c then n = n + 1; put(n, "Cast", num(c), short(sp)) end
  local k = H.TimeToKill()
  if k then n = n + 1; put(n, "Dies in", num(k), "") end
  local _, who, m = H.NeedsMana()
  if who then n = n + 1; put(n, "Mana", num(m), OG_L("%s first", short(who))) end
  hideFrom(n + 1)
  return n
end

function H.Redraw()
  if not win then build() end
  if not OG_Switch.On("haki") then win:Hide() return end
  local moving = H.moving
  if not (H.ShowOn() or moving) then win:Hide() return end
  win.bg:SetAlpha(H.BgAlpha())
  local n = H.Lines(moving)
  if moving then win.mv:Show() else win.mv:Hide() end
  win:SetHeight(math.max(1, n) * LINE_H + 2 * PAD)
  if n == 0 and not moving then win:Hide() else win:Show() end
end
function H.Win() return win end

-- moved together with the Dots window (Settings › Dots › Move / Done)
local D = OG_Dot
if D and D.SetMoving then
  local old = D.SetMoving
  D.SetMoving = function(on)
    old(on)
    H.moving = (on and H.ShowOn()) and true or nil
    H.Redraw()
  end
end

local tick = CreateFrame("Frame")
local acc = 0
tick:SetScript("OnUpdate", function()
  acc = acc + (arg1 or 0)
  if acc < 0.1 then return end
  acc = 0
  if H.ShowOn() or H.moving or (win and win:IsShown()) then H.Redraw() end
end)
OG_Switch.Add("haki", tick)
OG_Switch.OnSwitch("haki", function(on) if not on and win then win:Hide() end end)
