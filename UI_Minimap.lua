-- OctoGear 6.0.1: minimap button (addendum 2 §2). Round, 32 x 32, the standard minimap border, the OctoGear icon.
-- Click opens or closes the window. Drag moves it around the minimap; the place is saved per character.
-- Named OctoGearMinimapButton and a child of Minimap, so button collectors (pfUI's addon buttons) pick it up.

local U = OG_UI
local DIR = "Interface\\AddOns\\OctoGear\\"

local b = CreateFrame("Button", "OctoGearMinimapButton", Minimap)
U.minimapButton = b
b:SetWidth(32); b:SetHeight(32)
b:SetFrameStrata("MEDIUM")
b:SetFrameLevel(8)
b:RegisterForClicks("LeftButtonUp")
b:RegisterForDrag("LeftButton")
b:SetMovable(true)

b.icon = b:CreateTexture(nil, "BACKGROUND")
b.icon:SetWidth(20); b.icon:SetHeight(20)
b.icon:SetTexture(DIR .. "media\\octogear-icon")
U.Moves(b, b.icon, "CENTER", b, "CENTER", 0, 1)

b.border = b:CreateTexture(nil, "OVERLAY")
b.border:SetWidth(54); b.border:SetHeight(54)
b.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
b.border:SetPoint("TOPLEFT", 0, 0)

-- hover: the game's round highlight; pressed: the icon goes 1 px down and darkens a little
b.hl = b:CreateTexture(nil, "HIGHLIGHT")
b.hl:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
b.hl:SetBlendMode("ADD")
b.hl:SetAllPoints(b)
U.React(b, function(self, st)
  if st == "pressed" then self.icon:SetVertexColor(0.8, 0.8, 0.8) else self.icon:SetVertexColor(1, 1, 1) end
end)
b.tip = "OctoGear"
b.tipLine = "Click to open"

-- place on the minimap's edge at the saved angle (degrees, 0 = right, counter-clockwise)
local function angle()
  local c = U.Char()
  return c and c.ui and c.ui.mm or 200
end
function U.PlaceMinimapButton()
  local a = math.rad(angle())
  local r = (Minimap:GetWidth() or 140) / 2 + 5
  b:ClearAllPoints()
  b:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
end

b:SetScript("OnDragStart", function()
  this.dragging = true
  this:SetScript("OnUpdate", function()
    local mx, my = GetCursorPosition()
    local s = Minimap:GetEffectiveScale()
    local cx, cy = Minimap:GetCenter()
    if not cx then return end
    local deg = math.deg(math.atan2(my / s - cy, mx / s - cx))
    local c = U.Char()
    if c then c.ui = c.ui or {}; c.ui.mm = math.floor(deg + 0.5) end
    U.PlaceMinimapButton()
  end)
end)
b:SetScript("OnDragStop", function()
  this:SetScript("OnUpdate", nil)
  this.dragging = nil
  this.down = nil; this:Paint()
end)
U.OnClick(b, function() OG_OpenWindow() end)   -- 6.1.7 (item 18): no error when the window failed to load

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
  b.tip = "OctoGear " .. U.Version()
  b.tipLine = OG_L("Click to open")
  U.PlaceMinimapButton()
end)
