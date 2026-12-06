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

-- ---------- 6.1.7 (O32 + strip notices): the update row and the upload rows ----------
-- One switch, Settings › Minimap strip › Show strip notices (on by default, saved for the account as
-- OctoGearDB.stripNotices = false when off). It covers the update row and the upload rows (pending, done, failed).
-- On: the update row shows once per new version (OctoGearDB.updBannerSeen), for 10 seconds or until the strip is
-- clicked; "Upload pending" stays while the watcher's file says pending; "Upload done" shows for 10 seconds from when
-- the add-on first sees it, once per result (OctoGearDB.pubShown keeps its time); "Upload failed" stays (red frame).
-- Off: none of these rows; each goes to chat as one line instead, once per version / per status line.
-- REC, Paused, the scan row and "Drag to move" don't change. Settings' red "Update to <version>" button stays.
-- Texts: UI_Settings.lua (U.T_UPD_*) and Status.lua (OG_StatusWording), one place each, for French later (O33).
local NOTICE_S = 10
local bannerUntil, doneUntil, doneT = nil, nil, nil
local function chat(msg) if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end end
function U.StripNoticesOn()
  local d = OctoGearDB
  if type(d) ~= "table" then return true end
  -- the 6.1.7 test build saved "Show update banner" off as updBanner = false: carried over once
  if d.updBanner ~= nil then if d.updBanner == false and d.stripNotices == nil then d.stripNotices = false end; d.updBanner = nil end
  return d.stripNotices ~= false
end
function U.SetStripNotices(on)
  if type(OctoGearDB) ~= "table" then return end
  if on then OctoGearDB.stripNotices = nil else OctoGearDB.stripNotices = false end
  OctoGearDB.updBanner = nil
  if not on then bannerUntil, doneUntil = nil, nil end
  if U.RefreshStrip then U.RefreshStrip() end
end
-- true while the update row should show; off: one chat line per new version
function U.UpdateBannerNow()
  local v = U.NewerVersion and U.NewerVersion()
  if not v then bannerUntil = nil; return false end
  local d = OctoGearDB
  local on = U.StripNoticesOn()
  if bannerUntil then
    if on and GetTime() < bannerUntil then return true end
    bannerUntil = nil
    return false
  end
  if d.updBannerSeen and U.CompareVersion(v, d.updBannerSeen) ~= 1 then return false end
  d.updBannerSeen = v
  if not on then chat(string.format(U.T_UPD_CHAT, v, U.Version())); return false end
  bannerUntil = GetTime() + NOTICE_S
  return true
end
-- the upload row for this status line, or nil; off: one chat line per status line
local function uploadRow(st)
  local d = OctoGearDB
  if not st or type(d) ~= "table" then doneUntil = nil; return nil end
  local on = U.StripNoticesOn()
  local words = OG_StatusWording and OG_StatusWording(st) or ("Upload " .. st.state)
  if st.state == "pending" then
    if on then return { dot = U.C.check, left = "Upload pending" } end
    if d.pubPendTold ~= st.t then d.pubPendTold = st.t; chat(words .. ".") end
    return nil
  end
  -- a finished result (ok, failed, skipped) is new once: its time goes in pubShown
  if not d.pubShown or st.t > d.pubShown then
    d.pubShown = st.t
    if st.state == "ok" and on then doneUntil, doneT = GetTime() + NOTICE_S, st.t end
    if not on and (st.state == "ok" or st.state == "failed") then chat(words .. ".") end
  end
  if not on then doneUntil = nil; return nil end
  local hm = date("%H:%M", st.t)
  if st.state == "ok" and doneUntil and doneT == st.t then
    if GetTime() < doneUntil then return { dot = U.C.eq, left = "Upload done", right = hm } end
    doneUntil = nil
  elseif st.state == "failed" then
    s.failed = true
    return { dot = U.C.pvp, bold = "Upload failed", leftColor = U.C.pvp, right = hm }
  end
  return nil
end
U.BannerUntil = function() return bannerUntil end   -- tests
U.DoneUntil = function() return doneUntil end       -- tests
-- 6.1.7 test-build names, kept so nothing breaks
U.UpdateBannerOn = U.StripNoticesOn
U.SetUpdateBanner = U.SetStripNotices

function U.StripLines()
  local out = {}
  local L = OG_CurrentLog and OG_CurrentLog()
  if L then
    local name = (U.LogName and U.LogName(L)) or L.inst or L.label or L.zone or ""
    if L.paused then
      table.insert(out, { dot = U.C.check, left = "Paused · " .. name, right = date("%H:%M", L.paused) })
    else
      table.insert(out, { dot = U.C.pvp, bold = "REC", left = name, right = L.date and date("%H:%M", L.date) or "" })
    end
  end
  s.failed = false
  local ur = uploadRow(readStatus())
  if ur then table.insert(out, ur) end
  if U.UpdateBannerNow() then
    table.insert(out, { dot = U.C.next, left = string.format(U.T_UPD_ROW, U.NewerVersion()), leftColor = U.C.next, right = string.format(U.T_UPD_YOU, U.Version()) })
  end
  -- 6.1.3 (spec S3): while Settings › Move strip is on, a sample row keeps the strip on screen so it can be dragged
  if U.stripUnlocked and table.getn(out) == 0 then
    table.insert(out, { dot = U.C.epic, left = "Drag to move", right = date("%H:%M") })
  end
  local sc = OG_ScanInfo and OG_ScanInfo()
  if sc and sc.running and sc.total > 0 then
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
-- 6.1.7 (O32): a click also puts the update row away (the window opens as before)
s:SetScript("OnClick", function()
  if this.moving then return end
  if bannerUntil then bannerUntil = nil; U.RefreshStrip() end
  U.Toggle()
end)

-- ---------- refresh every 5 s, re-anchor every 1 s ----------
-- its own frame: the strip is hidden when there is nothing to say, and a hidden frame gets no OnUpdate
local tick = CreateFrame("Frame")
local acc, acc1, lastBottom = 0, 0, nil
tick:SetScript("OnUpdate", function()
  local e = arg1 or 0
  acc = acc + e; acc1 = acc1 + e
  if (bannerUntil and GetTime() >= bannerUntil) or (doneUntil and GetTime() >= doneUntil) then U.RefreshStrip() end
  if acc1 >= 1 then
    acc1 = 0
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
  U.ApplyScale()
  U.PlaceStrip()
  U.RefreshStrip()
end)
