-- OctoGear 6.0: the status strip OctoGear_Strip under the minimap (design export §5).
-- 168 px wide, rows only for what has something to say: log state, last upload, a newer OctoGear, a running scan.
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
s.box = U.Box(s, { r = 6, fill = U.C.bg, fillA = 0.92, line = U.C.line })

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
  r.bar:SetHeight(4)
  r.bar:SetPoint("TOPLEFT", r, "BOTTOMLEFT", 13, -1); r.bar:SetPoint("TOPRIGHT", r, "BOTTOMRIGHT", 0, -1)
  U.Box(r.bar, { r = 0, fill = U.C.rowline })
  r.fill = U.Rect(r.bar, "ARTWORK", U.C.epic)
  r.fill:SetPoint("TOPLEFT", 0, 0); r.fill:SetPoint("BOTTOMLEFT", 0, 0)
  r.bar:Hide()
  s.rows[i] = r
  return r
end

-- each line: { dot = hex or nil, bold = "REC", left = text, leftColor = hex, right = text, bar = 0..1 }
local lines = {}
local function draw()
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
    if L.bar then
      r.bar:Show()
      local w = (WIDTH - 16 - 13) * math.max(0, math.min(1, L.bar))
      r.fill:SetWidth(math.max(1, w))
      y = y + 16 + 5 + 3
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
local function readStatus()
  if U.InCombat() then return lastStatus end
  local now = GetTime()
  if now - lastRead >= 30 then lastRead = now; lastStatus = OG_StatusRead and OG_StatusRead() or nil end
  return lastStatus
end
function U.StripStatusNow() lastRead = -100 end

function U.StripLines()
  local out = {}
  local L = OG_CurrentLog and OG_CurrentLog()
  if L then
    local where = L.zone and L.zone ~= "" and L.zone or nil
    local what = L.label and where and (L.label .. " · " .. where) or L.label or where or ""
    table.insert(out, { dot = U.C.pvp, bold = "REC", left = what, right = "/og log stop" })
    if L.date then table.insert(out, { left = "Since " .. date("%H:%M", L.date), leftColor = U.C.muted }) end
  else
    table.insert(out, { dot = U.C.gone, left = "No log", leftColor = U.C.muted, right = "/og log" })
  end
  local st = readStatus()
  s.failed = false
  if st then
    local hm = date("%H:%M", st.t)
    if st.state == "ok" then table.insert(out, { dot = U.C.eq, left = "Upload done", right = hm })
    elseif st.state == "pending" then table.insert(out, { dot = U.C.check, left = "Upload pending" })
    elseif st.state == "failed" then table.insert(out, { dot = U.C.pvp, bold = "Upload failed", leftColor = U.C.pvp, right = hm }); s.failed = true end
  end
  if U.NewerVersion and U.NewerVersion() then
    table.insert(out, { dot = U.C.next, left = "Update " .. U.NewerVersion(), leftColor = U.C.next, right = "you " .. U.Version() })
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
end

-- ---------- place, click, move ----------
local function anchorTo()
  -- under the minimap's zone-name box when it sits below the minimap (Geo's screen), else under the minimap
  local z, m = MinimapZoneTextButton, Minimap
  if z and m and z:IsVisible() and z:GetBottom() and m:GetBottom() and z:GetBottom() * z:GetEffectiveScale() < m:GetBottom() * m:GetEffectiveScale() then return z end
  return m or UIParent
end
function U.PlaceStrip()
  s:ClearAllPoints()
  local c = U.Char()
  if c and c.ui and c.ui.sx then
    s:SetPoint("TOPLEFT", UIParent, "TOPLEFT", c.ui.sx, c.ui.sy)
  else
    local a = anchorTo()
    s:SetPoint("TOP", a, "BOTTOM", 0, -6)
    if a ~= Minimap and Minimap then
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
s:SetScript("OnClick", function() if not this.moving then U.Toggle() end end)

-- ---------- refresh every 5 s ----------
local acc = 0
s:SetScript("OnUpdate", function()
  acc = acc + (arg1 or 0)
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
