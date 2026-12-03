-- OctoGear 6.0: links to other add-ons and the game (vision §3, design export §12). Every link hides when its add-on is missing.
-- 6.0.1: the gear-set link is gone (addendum 4 §1).
--   Atlas-CFM 1.60 : "Atlas" opens the Atlas window and runs its own item search for that item.
--   Raid resets    : the game's GetSavedInstanceInfo (what TurtleCalendar reads); shown only for raids you're saved to.

local U = OG_UI
local M = U.GearModel

-- ---------- Atlas-CFM ----------
function U.AtlasOK() return AtlasCFMFrame ~= nil and type(AtlasCFM) == "table" and type(AtlasCFM.SearchLib) == "table" and AtlasCFM.SearchLib.Search ~= nil end
function U.OpenAtlas(it)
  if not it or not it.name or not U.AtlasOK() then return end
  AtlasCFMFrame:Show()
  if AtlasCFM.Quest and AtlasCFM.Quest.UI and AtlasCFM.Quest.UI.InsideAtlasFrame then AtlasCFM.Quest.UI.InsideAtlasFrame:Hide() end
  if AtlasCFMLootItemsFrame then AtlasCFMLootItemsFrame:Show() end
  if AtlasCFMLootSearchBox and AtlasCFMLootSearchBox.SetText then AtlasCFMLootSearchBox:SetText(it.name) end
  AtlasCFM.SearchLib.Search(it.name)
end

-- ---------- raid resets ----------
local saved = {}   -- lower-case instance name -> { reset = seconds left when read, at = time() }
local function readSaved()
  saved = {}
  local n = GetNumSavedInstances and GetNumSavedInstances() or 0
  for i = 1, n do
    -- Turtle WoW gives name, reset, id (as TurtleCalendar reads it); if the numbers look the other way round, swap them
    local name, a, b = GetSavedInstanceInfo(i)
    local reset = a
    if type(a) == "number" and type(b) == "number" and a > 14 * 86400 and b <= 14 * 86400 then reset = b end
    if name and type(reset) == "number" and reset > 0 then saved[string.lower(name)] = { reset = reset, at = time() } end
  end
end
U.ReadSaved = readSaved
-- "5d 12h", or "3h 20m" under a day
function U.ResetText(secs)
  secs = math.floor(secs or 0)
  if secs <= 0 then return nil end
  local d, h, mi = math.floor(secs / 86400), math.floor(math.mod(secs, 86400) / 3600), math.floor(math.mod(secs, 3600) / 60)
  if d > 0 then return d .. "d " .. h .. "h" end
  return h .. "h " .. mi .. "m"
end
-- the item's source text is "Blackwing Lair · Nefarian": the part before " · " is the instance
function U.ResetFor(source)
  if not source then return nil end
  local _, _, place = string.find(source, "^(.-) · ")
  place = string.lower(place or source)
  local s = saved[place]
  if not s then return nil end
  return U.ResetText(s.reset - (time() - s.at))
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("UPDATE_INSTANCE_INFO")
ev:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then if RequestRaidInfo then RequestRaidInfo() end return end
  readSaved()
  if U.win and U.win:IsShown() and U.cur == "gear" and not U.InCombat() and U.RefreshGear then U.RefreshGear() end
end)
