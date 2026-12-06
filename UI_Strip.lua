-- OctoGear 6.0: the status strip OctoGear_Strip under the minimap (design export §5).
-- 168 px wide, rows only for what has something to say: log state, last upload, a newer OctoGear, a running scan.
-- 6.0.1 (addendum 2 §3, addendum 3 §4): hidden when nothing is happening (no "No log" row). Anchored 6 px under the
-- lowest frame below the minimap (pfUI's zone panel, pfUI-locplus' zone box, the game's zone button), and moves
-- again when those show or hide. REC row with the start time, Paused row with the pause time.
-- Click opens the window; Shift + drag moves it (Settings › Move unlocks a plain drag). Position saved per character.
-- It reads the upload status file at most every 30 s and never in combat; the rest is cheap state.

local U = OG_UI
local WIDTH = 168

local s = CreateFrame("Button", "OctoGear_Strip", UIParent)
U.strip = s
s:SetWidth(WIDTH); s:SetHeight(28)
s:SetFrameStrata("MEDIUM")
s:SetMovable(true)
s:SetClampedToScreen(true)
s:EnableMouse(true)
s:RegisterForDrag("LeftButton")
s.box = U.Box(s, { r = 8, fill = U.C.bg, fillA = 0.92, line = U.C.line })   -- a panel: radius 8 (addendum 9 §1)

-- rows: dot · text · right text (16 px tall, 3 px apart, padding 5 / 7)
s.rows = {}
local function row(i)
  local r = s.rows[i]
  if r then return r end
  r = CreateFrame("Frame", nil, s)
  r:SetHeight(16)
  r.dot = r:CreateTexture(nil, "ARTWORK")
  r.dot:SetWidth(7); r.dot:SetHeight(7)
  r.dot:SetPoint("LEFT", 0, 0)
  if not r.dot:SetTexture("Interface\\AddOns\\OctoGear\\tex\\dot.tga") then r.dot:SetTexture("Interface\\Buttons\\WHITE8X8") end
  r.dot:SetTexCoord(0, 7 / 8, 0, 7 / 8)
  r.left = U.Text(r, "sans", 12, U.C.fg)
  r.left:SetPoint("LEFT", 13, 0)
  r.bold = U.Text(r, "sansB", 12, U.C.fg)
  r.bold:SetPoint("LEFT", 13, 0)
  r.right = U.Text(r, "mono", 11, U.C.muted)
  r.right:SetPoint("RIGHT", 0, 0)
  r.right:SetJustifyH("RIGHT")
  r.bar = CreateFrame("Frame", nil, r)
  -- 6.1.5 (O20): the same bar as the Fights pull rows: 6 px, 3 px corners, rowline track, class colour fill
  r.bar:SetHeight(6)
  r.bar:SetPoint("TOPLEFT", r, "BOTTOMLEFT", 13, -1); r.bar:SetPoint("TOPRIGHT", r, "BOTTOMRIGHT", 0, -1)
  U.Box(r.bar, { r = 3, fill = U.C.rowline })
  r.fill = CreateFrame("Frame", nil, r.bar)
  r.fill:SetPoint("TOPLEFT", 0, 0); r.fill:SetHeight(6); r.fill:SetWidth(1)
  r.fillBox = U.Box(r.fill, { r = 3, fill = U.classHex() })
  r.bar:Hide()
  s.rows[i] = r
  return r
end

-- each line: { dot = hex or nil, bold = "REC", left = text, leftColor = hex, right = text, bar = 0..1 }
local lines = {}
local cut = {}      -- full texts of the rows that were cut, for the hover
local function draw()
  cut = {}
  local y = 6        -- 1 px border + 5 px padding
  local n = 0
  for i, L in ipairs(lines) do
    local r = row(i)
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", 8, -y); r:SetPoint("TOPRIGHT", -8, -y)
    if L.dot then r.dot:SetVertexColor(U.hex(L.dot)); r.dot:Show() else r.dot:Hide() end
    local lx = 13
    if L.bold then
      r.bold:SetText(L.bold); r.bold:SetTextColor(U.hex(L.leftColor or U.C.fg)); r.bold:Show()
      lx = 13 + math.ceil(r.bold:GetStringWidth()) + 4
    else r.bold:Hide() end
    r.left:ClearAllPoints(); r.left:SetPoint("LEFT", lx, 0)
    r.left:SetText(L.left or "")
    r.left:SetTextColor(U.hex(L.leftColor or U.C.fg))
    r.right:SetText(L.right or "")
    -- 6.1.2 (addendum 9 §2): the text ends 6 px before the right text and is cut with "…"; the full text shows
    -- when you hover the strip. The right text always gets its full width.
    local rw = (L.right and L.right ~= "") and (U.TextFits(r.right, L.right) + 6) or 0
    local avail = WIDTH - 16 - lx - rw
    r.left:SetWidth(avail); r.left:SetJustifyH("LEFT")
    if U.LabelW(r.left, L.left or "") > avail then
      table.insert(cut, (L.bold and (L.bold .. " ") or "") .. (L.left or "") .. ((L.right and L.right ~= "") and ("  " .. L.right) or ""))
    end
    if L.bar then
      r.bar:Show()
      local w = (WIDTH - 16 - 13) * math.max(0, math.min(1, L.bar))
      r.fill:SetWidth(math.max(6, math.floor(w + 0.5)))
      r.fillBox:SetFill(U.classHex())
      y = y + 16 + 7 + 3
    else
      r.bar:Hide()
      y = y + 16 + 3
    end
    r:Show()
    n = i
  end
  for i = n + 1, table.getn(s.rows) do s.rows[i]:Hide() end
  s:SetHeight(y - 3 + 6)
end

-- ---------- what the rows say ----------
local lastStatus, lastRead = nil, -100
-- 6.1.7: every 30 s, every 5 s while an upload is pending (so "Upload done" follows within about 5 s)
local function readStatus()
  if U.InCombat() then return lastStatus end
  local now = GetTime()
  local every = (lastStatus and lastStatus.state == "pending") and 5 or 30
  if now - lastRead >= every then lastRead = now; lastStatus = OG_StatusRead and OG_StatusRead() or nil end
  return lastStatus
end
s:SetScript("OnEnter", function()
  if table.getn(cut) == 0 then return end
  GameTooltip:SetOwner(this, "ANCHOR_BOTTOMLEFT")
  for i, t in ipairs(cut) do if i == 1 then GameTooltip:SetText(t, 1, 1, 1) else GameTooltip:AddLine(t, 1, 1, 1) end end
  GameTooltip:Show()
end)
s:SetScript("OnLeave", function() GameTooltip:Hide() end)
U.StripCut = function() return cut end   -- tests
function U.StripStatusNow() lastRead = -100 end

-- ---------- 6.1.7 (item 14): the strip is all or nothing ----------
-- Settings › Minimap strip › Show minimap strip (on by default, saved for the account as OctoGearDB.stripOn = false
-- when off). It covers every row. Something new: a recording starts, a recording pauses, an upload finishes (done or
-- failed), a newer version is known, an item scan starts. Each counts once: what was shown is saved for the account
-- (OctoGearDB.stripSeen; pubShown for uploads, updBannerSeen for versions), so a /reload or login brings nothing back.
-- On: each new thing shows for 10 s, then the strip hides; a click hides it at once and opens the window.
-- Off: the strip never shows (only "Drag to move" while Settings › Move strip is on); each new thing goes to chat
-- as one line instead. Not new things: "Upload pending", a recording that resumes, a scan that goes on or finishes.
-- Texts: UI_Settings.lua (U.T_STRIP*, U.T_UPD_*) and Status.lua (OG_StatusWording), one place each, for French later.
local POP_S = 10
local pops = {}   -- kind -> GetTime() it hides: rec, pause, up, upd, scan
local function chat(msg) if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end end
function U.StripOn()
  local d = OctoGearDB
  if type(d) ~= "table" then return true end
  -- the switches of the earlier 6.1.7 test builds aren't carried over: everyone starts On
  d.updBanner, d.stripNotices, d.pubPendTold = nil, nil, nil
  return d.stripOn ~= false
end
function U.SetStripOn(on)
  if type(OctoGearDB) ~= "table" then return end
  if on then OctoGearDB.stripOn = nil else OctoGearDB.stripOn = false end
  if not on then pops = {} end
  if U.RefreshStrip then U.RefreshStrip() end
end
local function logName(L) return (U.LogName and U.LogName(L)) or L.inst or L.label or L.zone or "" end
local function pop(kind, line)
  if U.StripOn() then pops[kind] = GetTime() + POP_S elseif line then chat(line) end
end
-- looks for new things and starts their 10 s (or sends their chat line); called on every refresh
local function notice(L, st, sc)
  local d = OctoGearDB
  if type(d) ~= "table" then return end
  local seen = d.stripSeen
  local first = type(seen) ~= "table"
  if first then seen = {}; d.stripSeen = seen end
  -- recording starts / pauses (the log's start time and its pause time are its keys)
  if L then
    local key = tostring(L.t0 or L.date) .. " " .. tostring(L.inst or L.label or L.zone or "")
    if L.paused then
      local pk = key .. " " .. L.paused
      if seen.pause ~= pk then
        seen.pause = pk; seen.rec = seen.rec or key
        if not first then pop("pause", string.format(U.T_STRIP_PAUSE, logName(L), date("%H:%M", L.paused))) end
      end
    elseif seen.rec ~= key then
      seen.rec = key
      if not first then pop("rec", string.format(U.T_STRIP_REC, logName(L), date("%H:%M", L.date or time()))) end
    end
  end
  -- an upload finished
  if st and (st.state == "ok" or st.state == "failed") and (not d.pubShown or st.t > d.pubShown) then
    d.pubShown = st.t
    if not first then pop("up", (OG_StatusWording and OG_StatusWording(st) or ("Upload " .. st.state)) .. ".") end
  end
  -- a newer version (once per version)
  local v = U.NewerVersion and U.NewerVersion()
  if v and not (d.updBannerSeen and U.CompareVersion(v, d.updBannerSeen) ~= 1) then
    d.updBannerSeen = v
    if not first then pop("upd", string.format(U.T_UPD_CHAT, v, U.Version())) end
  end
  -- an item scan starts (one that resumes after a /reload or login was already seen)
  local running = sc and sc.running and sc.total > 0
  if running and not seen.scan then
    seen.scan = 1
    if not first then pop("scan", string.format(U.T_STRIP_SCAN, U.Comma(sc.pos), U.Comma(sc.total))) end
  elseif not running then seen.scan = nil end
end
local function live(kind)
  local t = pops[kind]
  if t and GetTime() < t then return true end
  pops[kind] = nil
end
U.StripPops = function() return pops end   -- tests
-- 6.1.7 test-build names, kept so nothing breaks
U.StripNoticesOn, U.SetStripNotices = U.StripOn, U.SetStripOn
U.UpdateBannerOn, U.SetUpdateBanner = U.StripOn, U.SetStripOn

function U.StripLines()
  local out = {}
  local L = OG_CurrentLog and OG_CurrentLog()
  local st = readStatus()
  local sc = OG_ScanInfo and OG_ScanInfo()
  notice(L, st, sc)
  s.failed = false
  if U.StripOn() then
    if L and L.paused and live("pause") then
      table.insert(out, { dot = U.C.check, left = "Paused · " .. logName(L), right = date("%H:%M", L.paused) })
    elseif L and not L.paused and live("rec") then
      table.insert(out, { dot = U.C.pvp, bold = "REC", left = logName(L), right = L.date and date("%H:%M", L.date) or "" })
    end
    if st and live("up") then
      local hm = date("%H:%M", st.t)
      if st.state == "ok" then table.insert(out, { dot = U.C.eq, left = "Upload done", right = hm })
      elseif st.state == "failed" then
        s.failed = true
        table.insert(out, { dot = U.C.pvp, bold = "Upload failed", leftColor = U.C.pvp, right = hm })
      end
    end
    local v = U.NewerVersion and U.NewerVersion()
    if v and live("upd") then
      table.insert(out, { dot = U.C.next, left = string.format(U.T_UPD_ROW, v), leftColor = U.C.next, right = string.format(U.T_UPD_YOU, U.Version()) })
    end
  end
  -- 6.1.3 (spec S3): while Settings › Move strip is on, a sample row keeps the strip on screen so it can be dragged
  if U.stripUnlocked and table.getn(out) == 0 then
    table.insert(out, { dot = U.C.epic, left = "Drag to move", right = date("%H:%M") })
  end
  if U.StripOn() and sc and sc.running and sc.total > 0 and live("scan") then
    local p = sc.pos / sc.total
    table.insert(out, { dot = U.C.epic, left = "Scan " .. U.Comma(sc.pos) .. " / " .. U.Comma(sc.total), right = math.floor(p * 100) .. "%", bar = p })
  end
  return out
end

function U.RefreshStrip()
  lines = U.StripLines()
  s.box:SetLine(s.failed and U.C.pvp or U.C.line)
  draw()
  if table.getn(lines) == 0 then s:Hide() else s:Show() end
end

-- ---------- place, click, move ----------
-- the lowest visible frame under the minimap: pfUI's zone panel (and the micro-button panel under it when it's on),
-- pfUI-locplus' zone box when it was moved under the minimap, the game's zone-name button; else the minimap itself
local CANDIDATES = { "pfPanelMinimap", "pfPanelMicroButton", "CentralZoneFrame", "MinimapZoneTextButton" }
local function bottomOf(f) local b = f and f:GetBottom(); return b and b * f:GetEffectiveScale() end
local function anchorTo()
  local m = pfMinimap or Minimap
  local mb = bottomOf(m)
  if not mb then return m or UIParent end
  local best, bestB = m, mb
  local ml, mr = m:GetLeft(), m:GetRight()
  for _, n in ipairs(CANDIDATES) do
    local f = getglobal(n)
    local b = f and f:IsVisible() and bottomOf(f)
    local l, r = f and f:GetLeft(), f and f:GetRight()
    -- only frames below the minimap and overlapping it sideways (a zone box left at the top of the screen doesn't count)
    if b and l and r and ml and mr and b < bestB and f:GetTop() and f:GetTop() * f:GetEffectiveScale() <= mb + 2
      and r * f:GetEffectiveScale() > ml * m:GetEffectiveScale() and l * f:GetEffectiveScale() < mr * m:GetEffectiveScale() then
      best, bestB = f, b
    end
  end
  return best
end
U.StripAnchor = anchorTo
function U.PlaceStrip()
  s:ClearAllPoints()
  local c = U.Char()
  if c and c.ui and c.ui.sx then
    s:SetPoint("TOPLEFT", UIParent, "TOPLEFT", c.ui.sx, c.ui.sy)
  else
    local a = anchorTo()
    s.anchor = a
    s:SetPoint("TOP", a, "BOTTOM", 0, -6)
    if a ~= Minimap and Minimap and Minimap:GetLeft() and a:GetBottom() then
      s:ClearAllPoints()
      -- keep it centred on the minimap, 6 px under the zone box
      local ratio = a:GetEffectiveScale() / s:GetEffectiveScale()
      local mr = Minimap:GetEffectiveScale() / s:GetEffectiveScale()
      local cx = (Minimap:GetLeft() + Minimap:GetRight()) / 2 * mr
      local up = UIParent:GetTop() * UIParent:GetEffectiveScale() / s:GetEffectiveScale()
      s:SetPoint("TOPLEFT", UIParent, "TOPLEFT", cx - WIDTH / 2, a:GetBottom() * ratio - up - 6)
    end
  end
end
U.stripUnlocked = false
s:SetScript("OnDragStart", function()
  if U.stripUnlocked or IsShiftKeyDown() then this.moving = true; this:StartMoving() end
end)
s:SetScript("OnDragStop", function()
  if not this.moving then return end
  this.moving = false
  this:StopMovingOrSizing()
  local c = U.Char()
  if c then
    c.ui = c.ui or {}
    local ratio = UIParent:GetEffectiveScale() / this:GetEffectiveScale()
    c.ui.sx = math.floor(this:GetLeft() - UIParent:GetLeft() * ratio + 0.5)
    c.ui.sy = math.floor(this:GetTop() - UIParent:GetTop() * ratio + 0.5)
  end
end)
-- 6.1.7: a click hides the strip at once (every row's 10 s ends) and opens the window as before
s:SetScript("OnClick", function()
  if this.moving then return end
  pops = {}; U.RefreshStrip()
  OG_OpenWindow()   -- 6.1.7 (item 18)
end)

-- ---------- refresh and re-anchor every 1 s ----------
-- its own frame: the strip is hidden when there is nothing to say, and a hidden frame gets no OnUpdate
local tick = CreateFrame("Frame")
local acc, acc1, lastBottom = 0, 0, nil
tick:SetScript("OnUpdate", function()
  local e = arg1 or 0
  acc = acc + e; acc1 = acc1 + e
  if acc1 >= 1 then
    acc1 = 0
    -- 6.1.7: new things and the end of a row's 10 s are looked at every second (cheap; the status file keeps its own pace)
    U.RefreshStrip()
    local c = U.Char()
    if not (c and c.ui and c.ui.sx) and not s.moving then
      local a = anchorTo()
      local b = a and a.GetBottom and a:GetBottom()
      if a ~= s.anchor or b ~= lastBottom then lastBottom = b; U.PlaceStrip() end
    end
  end
  if acc < 5 then return end
  acc = 0
  U.RefreshStrip()
end)
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
  if U.ApplyScale then U.ApplyScale() end   -- 6.1.7 (item 18): no error each zone change when the window failed to load
  U.PlaceStrip()
  U.RefreshStrip()
end)
