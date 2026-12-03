-- OctoGear 6.0: links to other add-ons and the game (vision §3, design export §12). Every link hides when its add-on is missing.
--   ItemRack 1.98  : "Save to ItemRack" writes the Swap now set as "<Spec> · Octo" into Rack_User["Name of Realm"].Sets,
--                    in ItemRack's own format (what its Save button writes: slot = { name, id = "item:enchant:suffix" }, icon).
--   Atlas-CFM 1.60 : "Atlas" opens the Atlas window and runs its own item search for that item.
--   Raid resets    : the game's GetSavedInstanceInfo (what TurtleCalendar reads); shown only for raids you're saved to.

local U = OG_UI
local M = U.GearModel

-- ---------- ItemRack ----------
local INV = { Head = 1, Neck = 2, Shoulders = 3, Chest = 5, Waist = 6, Legs = 7, Boots = 8, Wrists = 9, Gloves = 10,
  Ring1 = 11, Ring2 = 12, Trinket1 = 13, Trinket2 = 14, Cloak = 15, Weapon = 16, ["Off-hand"] = 17 }
local ICON = { cat = "Interface\\Icons\\Ability_Druid_CatForm", bear = "Interface\\Icons\\Ability_Racial_BearForm",
  resto = "Interface\\Icons\\Spell_Nature_HealingTouch", bal = "Interface\\Icons\\Spell_Nature_StarFall" }

function U.ItemRackOK() return type(Rack_User) == "table" and ItemRack_EquipSet ~= nil end

-- ItemRack's item id "18821:92:0" from your saved links (keeps the enchant), else "18821:0:0"
local function rackId(c, id)
  local function look(e) if e and e.link then local _, _, x = string.find(e.link, "item:(%d+:%d+:%d+):%d+"); if x and string.find(x, "^" .. id .. ":") then return x end end end
  for _, e in pairs(c.equipped or {}) do local x = look(e); if x then return x end end
  for _, f in ipairs({ "bags", "bank" }) do for _, e in ipairs(c[f] or {}) do local x = look(e); if x then return x end end end
  return id .. ":0:0"
end

function U.RackSetName(mode)
  for _, s in ipairs(M.SPECS) do if s[2] == mode then return s[1] .. " · Octo" end end
  return "Octo"
end

-- returns the set name and how many slots it holds, or nil
function U.SaveItemRack(m)
  if not m or not U.ItemRackOK() or U.InCombat() then return nil end
  local c = U.Char(); if not c then return nil end
  local user = (UnitName("player") or "?") .. " of " .. (GetRealmName() or "?")
  Rack_User[user] = Rack_User[user] or { Sets = {} }
  Rack_User[user].Sets = Rack_User[user].Sets or {}
  local name = U.RackSetName(m.mode)
  local old = Rack_User[user].Sets[name]
  local set = { icon = ICON[m.mode] or ICON.cat, key = old and old.key, keyindex = old and old.keyindex }
  local n = 0
  for s, inv in pairs(INV) do
    local r = m.own[s]
    -- a two-hand weapon leaves the off-hand out, as ItemRack's own Save does
    if r and r.id and U.Score.active(m.own, s) then
      set[inv] = { name = r.name, id = rackId(c, tostring(r.id)) }
      n = n + 1
    end
  end
  Rack_User[user].Sets[name] = set
  return name, n
end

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
