-- OctoGear 6.0.1: About tab (addendum 2 §11). One column, left-aligned, at most 560 px wide, 12 px between blocks.

local U = OG_UI
local W = 560
U.ABOUT = "A gear coach for Octo WoW. It shows how good your gear is for your spec, what to swap now, and what to get next and where. It also shows your fights and records your raids."

local P = {}
local function build(page)
  local t = U.Text(page, "sc", 17, U.C.fg); t:SetText("OctoGear"); t:SetPoint("TOPLEFT", 0, 0)
  P.ver = U.Text(page, "sans", 12.5, U.C.muted); P.ver:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -12)
  P.text = U.Text(page, "sans", 14, U.C.fg)
  P.text:SetWidth(W); P.text:SetJustifyH("LEFT"); P.text:SetJustifyV("TOP")
  -- line height 1.45: 14 px text + 6 px between lines; room for three lines
  if P.text.SetSpacing then P.text:SetSpacing(6) end
  P.text:SetHeight(3 * 20 + 2)
  P.text:SetPoint("TOPLEFT", P.ver, "BOTTOMLEFT", 0, -12)
  P.text:SetText(U.ABOUT)
end
local function refresh()
  if P.ver then P.ver:SetText("Version " .. U.Version() .. " · by Geomaster") end
end
U.AboutParts = P

U.AddTab("about", "About", build, refresh)
