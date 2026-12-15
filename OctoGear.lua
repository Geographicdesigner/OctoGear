-- OctoGear (WoW 1.12 / Lua 5.0)
-- 1) Saves every character's talents when you log in or spend a point.
-- 2) /og scan asks the server for each item in ItemList.lua, slowly, and saves the tooltip text and icon.
-- 3) Saves what each character wears, carries and keeps in the bank (with tooltips, enchants and icons) and their professions.
-- Everything is written to WTF/Account/<ACCOUNT>/SavedVariables/OctoGear.lua when you log out or reload.
-- v3: nothing is read at logout any more (the game has already emptied bags and talents by then, which wiped v2's data);
--     gear, bags, talents and professions are saved while you play and never overwritten with empty data.

local VERSION = 5
local PREFIX = "|cff9f7aea[OctoGear]|r "
local DEFAULT_RATE = 4      -- items per second
local MAX_TRIES = 4         -- passes over an item before giving up on it
local RETRY_DELAY = 2       -- seconds before re-reading an item the server hasn't answered yet

local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end
-- 6.0 (addendum 1): log, scan and upload lines show on the status strip only, not in chat
local function quiet() end
-- 6.1.7: /og stop says what it stopped (texts kept in one place each, for French later; the log lines are in Fights.lua)
OG_T_STOP_SCAN = "Item scan paused at item %s of %s. /og scan continues."
OG_T_STOP_NONE = "Nothing to stop: no log or item scan is running."
-- 6.1.9: a training dummy (any target with "Dummy" in its name) is never a boss: the game marks the Heroic
-- Training Dummy "worldboss". Used by the fight log, the boss position lines and the gear checks.
function OG_IsDummy(name) return type(name) == "string" and string.find(name, "Dummy", 1, true) ~= nil end
local function comma(n)
  local s = tostring(math.floor(n or 0))
  while true do local k; s, k = string.gsub(s, "^(%d+)(%d%d%d)", "%1,%2"); if k == 0 then break end end
  return s
end

local function initDB()
  if type(OctoGearDB) ~= "table" then OctoGearDB = {} end
  local db = OctoGearDB
  db.version = VERSION
  db.chars = db.chars or {}
  db.items = db.items or {}
  db.scan = db.scan or { pos = 0, tries = {}, failed = {}, rate = DEFAULT_RATE, running = false }
  db.scan.tries = db.scan.tries or {}
  db.scan.failed = db.scan.failed or {}
  db.scan.rate = db.scan.rate or DEFAULT_RATE
  return db
end

-- ---------- talents ----------
local function saveTalents()
  local db = initDB()
  local name, realm = UnitName("player"), GetRealmName()
  if not name or not realm then return end
  local _, classToken = UnitClass("player")
  local c = { tabs = {}, talents = {} }
  local tabs = GetNumTalentTabs() or 0
  for tab = 1, tabs do
    local tabName, _, points = GetTalentTabInfo(tab)
    c.tabs[tab] = { name = tabName, points = points or 0 }
    local n = GetNumTalents(tab) or 0
    for i = 1, n do
      local tName, _, tier, column, rank, maxRank = GetTalentInfo(tab, i)
      if tName then
        table.insert(c.talents, { tab = tab, index = i, tier = tier, column = column, rank = rank or 0, max = maxRank, name = tName })
      end
    end
  end
  if table.getn(c.talents) == 0 then return end
  local key = name .. " - " .. realm
  local e = db.chars[key] or {}
  db.chars[key] = e
  e.name = name; e.realm = realm; e.class = classToken; e.race = UnitRace("player"); e.time = time()
  local lvl = UnitLevel("player"); if lvl and lvl > 0 then e.level = lvl end
  -- 6.1.5 (O26): the talents are kept with the character; the scores are built again only when a rank really changed
  -- (a new talent point alone, or a login with the same talents, changes nothing)
  local sig = {}
  for _, x in ipairs(c.talents) do if x.rank > 0 then table.insert(sig, x.tab .. "." .. x.index .. "=" .. x.rank) end end
  sig = table.concat(sig, ",")
  local was = e.talSig
  e.tabs = c.tabs; e.talents = c.talents; e.talSig = sig
  OG_SaveIdentity(e); OG_SaveZone(e)
  return was ~= sig
end
-- 6.2.0 A (Expansion_2, 10 Dec): the character's base stats as the game gives them (UnitStat's first return: no gear,
-- no buffs), so the site's Character sheet has real numbers for High Elf and Goblin and can check its sim table for
-- every other race. Key "base" in the character record, saved with the worn gear (login, /reload, gear changes); never in combat.
local BASEKEYS = { "str", "agi", "sta", "int", "spi" }
function OG_SaveBase(e)
  if not UnitStat or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
  local b = {}
  for i = 1, 5 do
    local v = UnitStat("player", i)
    if type(v) ~= "number" then return end
    b[BASEKEYS[i]] = v
  end
  local _, race = UnitRace("player")
  local _, cls = UnitClass("player")
  b.race, b.class, b.lvl, b.t = race, cls, UnitLevel("player"), time()
  e.base = b
end
-- 6.2.2 (Geo, 16 Dec): the zone as OctoGear saves it. The game calls Kara 10's zone "Tower of Karazhan"; logs, Fights,
-- the meter and New loot save its official name "Lower Karazhan Halls" (the site's Atlas name; "Tower of Karazhan" is
-- Kara 40 there). Kara 40 isn't out yet: when it is, it needs its own test here (the game may give it the same name).
-- Old logs keep "Tower of Karazhan" and still read as Kara 10 (Fights.lua RAIDS, Raw.lua ZONES).
local ZONENAME = { ["Tower of Karazhan"] = "Lower Karazhan Halls" }
function OG_Zone()
  local z = GetRealZoneText and GetRealZoneText() or ""
  return ZONENAME[z] or z
end
-- a zone name saved before 6.2.2 (a log still running across the update) in today's form
function OG_ZoneFix(z) return z and (ZONENAME[z] or z) end
-- 5.14.1: where the character was when its data was saved, so the site never takes gear saved in a
-- battleground (zone = the zone name, ztype = "pvp" in a battleground, "raid"/"party" in a dungeon, "none" outside)
function OG_SaveZone(e)
  e.zone = OG_Zone() or nil
  if e.zone == "" then e.zone = nil end
  e.ztype = nil
  if IsInInstance then local inI, kind = IsInInstance(); e.ztype = inI and kind or "none" end
end
-- gender, faction and guild for the planner's profile page (the guild can take a moment after login)
function OG_SaveIdentity(e)
  local sex = UnitSex and UnitSex("player"); if sex and sex > 1 then e.sex = sex end
  local fac = UnitFactionGroup and UnitFactionGroup("player"); if fac then e.faction = fac end
  if IsInGuild and IsInGuild() then
    local g, rank = GetGuildInfo("player")
    if g then e.guild = g; e.grank = rank end
  elseif IsInGuild then e.guild = nil; e.grank = nil end
end

-- ---------- what the character owns ----------
local gtip = CreateFrame("GameTooltip", "OPEGearTip", nil, "GameTooltipTemplate")
gtip:SetOwner(WorldFrame, "ANCHOR_NONE")
local function gearTooltip(setter)
  gtip:ClearLines(); gtip:SetOwner(WorldFrame, "ANCHOR_NONE"); setter(gtip)
  local n = gtip:NumLines() or 0
  if n == 0 then return nil end
  local lines = {}
  for i = 1, n do
    local l, r = getglobal("OPEGearTipTextLeft" .. i), getglobal("OPEGearTipTextRight" .. i)
    local lt = l and l:GetText() or ""
    local rt = r and r:IsShown() and r:GetText() or nil
    if rt and rt ~= "" then lt = lt .. "   " .. rt end
    table.insert(lines, lt)
  end
  return table.concat(lines, "\n")
end
local function linkId(link) local _, _, id = string.find(link or "", "item:(%d+)"); return tonumber(id) end
local function isGear(link) local id = linkId(link); if not id then return false end local _, _, _, _, _, _, _, loc = GetItemInfo(id); return loc and loc ~= "" end
local SLOTS = { "HeadSlot","NeckSlot","ShoulderSlot","ShirtSlot","ChestSlot","WaistSlot","LegsSlot","FeetSlot","WristSlot","HandsSlot","Finger0Slot","Finger1Slot","Trinket0Slot","Trinket1Slot","BackSlot","MainHandSlot","SecondaryHandSlot","RangedSlot","TabardSlot" }
local function charEntry()
  local db = initDB(); local name, realm = UnitName("player"), GetRealmName()
  if not name or not realm then return nil end
  local key = name .. " - " .. realm
  db.chars[key] = db.chars[key] or { name = name, realm = realm }
  return db.chars[key]
end
local function saveEquipped()
  local c = charEntry(); if not c then return end
  local out, n = {}, 0
  for _, sk in ipairs(SLOTS) do
    local slot = GetInventorySlotInfo(sk)
    local link = GetInventoryItemLink("player", slot)
    if link then
      n = n + 1
      local e = { link = link, icon = GetInventoryItemTexture("player", slot), t = gearTooltip(function(t) t:SetInventoryItem("player", slot) end) }
      -- 6.1.8 (O34): the enchant line as the game words it: the worn tooltip minus the same item without its enchant
      -- (same random suffix), so the Gear tab never has to guess which tooltip line is the enchant
      local _, _, id, en, rest = string.find(link, "item:(%d+):(%d+)(:[%d:]*)")
      if id and en ~= "0" and e.t and OG_EnchDiff then
        local plain = gearTooltip(function(t) t:SetHyperlink("item:" .. id .. ":0" .. (rest or "")) end)
        e.en = OG_EnchDiff(e.t, plain)
      end
      out[sk] = e
    end
  end
  if n > 0 then c.equipped = out; c.time = time(); OG_SaveZone(c) end
  OG_SaveBase(c)   -- 6.2.0 A: with the gear (login, /reload, gear changes)
end
local function scanBags(bags)
  local out, slots = {}, 0
  for _, bag in ipairs(bags) do
    local size = GetContainerNumSlots(bag) or 0
    slots = slots + size
    for slot = 1, size do
      local link = GetContainerItemLink(bag, slot)
      if link then
        local tex, count = GetContainerItemInfo(bag, slot)
        local e = { link = link, count = count, icon = tex, bag = bag }
        if isGear(link) then e.t = gearTooltip(function(t) t:SetBagItem(bag, slot) end) end
        table.insert(out, e)
      end
    end
  end
  return out, slots
end
local function saveBags(bags, field)
  local c = charEntry(); if not c then return end
  local out, slots = scanBags(bags)
  if slots > 0 then c[field] = out end  -- 0 slots means the game isn't ready (loading or logging out): keep what we had
end
-- 6.1 (addendum 6 section 5): the bank is read while it's open and kept in memory; when the bank closes, the
-- saved copy is written only if something changed (same items, counts and bags = nothing written)
local bankNow
local function sameBank(a, b)
  if not a or not b or table.getn(a) ~= table.getn(b) then return false end
  for i = 1, table.getn(a) do
    local x, y = a[i], b[i]
    if x.link ~= y.link or x.count ~= y.count or x.bag ~= y.bag then return false end
  end
  return true
end
function OG_BankClosed()
  local c = charEntry()
  local changed = false
  if c and bankNow and not sameBank(bankNow, c.bank) then c.bank = bankNow; changed = true end
  bankNow = nil
  return changed
end
local function saveSkills()
  local c = charEntry(); if not c then return end
  local out, mod, n = {}, {}, 0
  for i = 1, (GetNumSkillLines() or 0) do
    -- 6.1.5 (O23): the bonus too (race, talents and worn items: "Swords 300 +5"), for the weapon skill hit cap
    local sname, header, _, rank, _, modifier = GetSkillLineInfo(i)
    if sname and not header and rank then out[sname] = rank; n = n + 1; if modifier and modifier ~= 0 then mod[sname] = modifier end end
  end
  if n > 0 then c.skills = out; c.skillMod = mod end
end
-- spellbook: highest rank of every spell with its in-game tooltip (Octo's own numbers and extra ranks)
local function saveSpells()
  local c = charEntry(); if not c then return end
  local out, n = {}, 0
  for tab = 1, (GetNumSpellTabs() or 0) do
    local _, _, offset, num = GetSpellTabInfo(tab)
    for i = offset + 1, offset + (num or 0) do
      local sname, rank = GetSpellName(i, "spell")
      if sname then
        out[sname] = { r = rank or "", i = GetSpellTexture(i, "spell"), t = gearTooltip(function(t) t:SetSpell(i, "spell") end) }
        n = n + 1
      end
    end
  end
  if n > 0 then c.spells = out end
end
local atBank = false

-- ---------- item scan ----------
local tip = CreateFrame("GameTooltip", "OPEScanTip", nil, "GameTooltipTemplate")
tip:SetOwner(WorldFrame, "ANCHOR_NONE")

local function readTooltip(id)
  tip:ClearLines()
  tip:SetOwner(WorldFrame, "ANCHOR_NONE")
  tip:SetHyperlink("item:" .. id .. ":0:0:0")
  local n = tip:NumLines() or 0
  if n == 0 then return nil end
  local first = getglobal("OPEScanTipTextLeft1")
  if not first or not first:GetText() or first:GetText() == "" then return nil end
  local lines = {}
  for i = 1, n do
    local l = getglobal("OPEScanTipTextLeft" .. i)
    local r = getglobal("OPEScanTipTextRight" .. i)
    local lt = l and l:GetText() or ""
    local rt = r and r:IsShown() and r:GetText() or nil
    if rt and rt ~= "" then lt = lt .. "   " .. rt end
    table.insert(lines, lt)
  end
  return table.concat(lines, "\n")
end

local function iconOf(id)
  local _, _, _, _, _, _, _, _, tex = GetItemInfo(id)
  if tex then local _, _, short = string.find(tex, "([^\\]+)$"); return short or tex end
  return nil
end

-- 6.1 (addendum 7): one item read live from the game, for the Gear tab's lists. Only when the game already has the item
-- (GetItemInfo answers, so nothing is asked of the server); the tooltip is saved into the scan like a scanned item.
function OG_ReadItem(id)
  id = tonumber(id)
  if not id or not GetItemInfo(id) then return nil end
  local text = readTooltip(id)
  if not text or text == "" then return nil end
  local db = initDB()
  local _, _, quality = GetItemInfo(id)
  db.items[id] = { t = text, q = quality, i = iconOf(id) }
  return db.items[id]
end

local scanner = CreateFrame("Frame")
local acc, waiting = 0, {}   -- waiting[id] = time we asked

local function total() return table.getn(OG_ITEM_IDS or {}) end
-- 6.0: the window's Settings tab and the status strip read the scan state through this
function OG_ScanInfo()
  local db = initDB()
  local got = 0
  for _ in pairs(db.items) do got = got + 1 end
  return { pos = db.scan.pos or 0, total = total(), running = db.scan.running and true or false, finished = db.scan.finished, rate = db.scan.rate or DEFAULT_RATE, got = got }
end

-- 5.13.2: items other players wore in your logs (the gear check) that the scan hasn't saved yet are asked about first,
-- so the planner gets their tooltip and icon too. 5.13.3: transmog numbers (over 1,000,000) too: their tooltip names the real item
local function seenIds(db)
  local list, have = {}, {}
  for _, id in ipairs(OG_ITEM_IDS or {}) do have[id] = true end
  for _, c in pairs(db.chars or {}) do
    for _, L in pairs(type(c) == "table" and c.logs or {}) do
      for _, str in pairs(type(L) == "table" and L.gear or {}) do
        local _, _, items = string.find(str, "^([^|]*)")
        for id in string.gfind(items or "", "=(%d+):") do
          id = tonumber(id)
          if id and not have[id] and not (db.items[id] and db.items[id].i) then have[id] = true; table.insert(list, id) end
        end
      end
    end
  end
  return list
end

local function finishScan()
  local db = initDB()
  db.scan.running = false
  scanner:Hide()
  local got, failed = 0, 0
  for _ in pairs(db.items) do got = got + 1 end
  for _ in pairs(db.scan.failed) do failed = failed + 1 end
  db.scan.finished = time()
  quiet("Scan finished: " .. got .. " items saved, " .. failed .. " the server never answered. Log out to write the file.")
end

local function step()
  local db = initDB()
  local s = db.scan
  -- first, re-read items we asked for a moment ago
  local now = GetTime()
  for id, t in pairs(waiting) do
    if now - t >= RETRY_DELAY then
      local text = readTooltip(id)
      if text then
        local _, _, quality = GetItemInfo(id)
        db.items[id] = { t = text, q = quality, i = iconOf(id) }
        waiting[id] = nil
      else
        s.tries[id] = (s.tries[id] or 0) + 1
        if s.tries[id] >= MAX_TRIES then s.failed[id] = true; waiting[id] = nil
        else waiting[id] = now end
      end
      return
    end
  end
  -- then the items seen on other players, then the next item of the list
  if s.extra and table.getn(s.extra) > 0 then
    local id = table.remove(s.extra, 1)
    if not ((db.items[id] and db.items[id].i) or s.failed[id]) then
      local text = readTooltip(id)
      if text then local _, _, quality = GetItemInfo(id); db.items[id] = { t = text, q = quality, i = iconOf(id) }
      else waiting[id] = GetTime() end
    end
    return
  end
  if s.pos >= total() then
    local left = 0
    for _ in pairs(waiting) do left = left + 1 end
    if left == 0 then finishScan() end
    return
  end
  s.pos = s.pos + 1
  local id = OG_ITEM_IDS[s.pos]
  while ((db.items[id] and db.items[id].i) or s.failed[id]) and s.pos < total() do s.pos = s.pos + 1; id = OG_ITEM_IDS[s.pos] end
  if (db.items[id] and db.items[id].i) or s.failed[id] then return end
  local text = readTooltip(id)
  if text then
    local _, _, quality = GetItemInfo(id)
    db.items[id] = { t = text, q = quality, i = iconOf(id) }
  else
    waiting[id] = GetTime()
  end
  if math.mod(s.pos, 250) == 0 then
    quiet(string.format("%d / %d items (%d%%)", s.pos, total(), math.floor(s.pos * 100 / total())))
  end
end

scanner:SetScript("OnUpdate", function()
  -- 6.0: nothing runs in combat; the scan waits and carries on after the fight
  if UnitAffectingCombat("player") then return end
  local db = initDB()
  acc = acc + arg1
  local interval = 1 / (db.scan.rate or DEFAULT_RATE)
  if acc >= interval then acc = 0; step() end
end)
scanner:Hide()

local function startScan(restart)
  local db = initDB()
  if restart then db.items = {}; db.scan = { pos = 0, tries = {}, failed = {}, rate = db.scan.rate or DEFAULT_RATE } end
  db.scan.running = true
  db.scan.extra = seenIds(db)
  waiting = {}
  if table.getn(db.scan.extra) > 0 then quiet(table.getn(db.scan.extra) .. " items seen on other players in your logs are scanned first.") end
  scanner:Show()
  local mins = math.ceil((total() - db.scan.pos) / (db.scan.rate or DEFAULT_RATE) / 60)
  quiet(string.format("Scanning from item %d of %d, about %d min. Stay in a quiet place; /og stop pauses it. Progress is kept if you log out.", db.scan.pos, total(), mins))
end

-- ---------- events ----------
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_GUILD_UPDATE")
ev:RegisterEvent("GUILD_ROSTER_UPDATE")
ev:RegisterEvent("CHARACTER_POINTS_CHANGED")
ev:RegisterEvent("PLAYER_LOGOUT")
ev:RegisterEvent("BANKFRAME_OPENED")
ev:RegisterEvent("BANKFRAME_CLOSED")
ev:RegisterEvent("PLAYERBANKSLOTS_CHANGED")
ev:RegisterEvent("UNIT_INVENTORY_CHANGED")
ev:RegisterEvent("BAG_UPDATE")
ev:RegisterEvent("SKILL_LINES_CHANGED")
ev:RegisterEvent("LEARNED_SPELL_IN_TAB")
ev:RegisterEvent("SPELLS_CHANGED")
-- saves are batched a couple of seconds after the last change, so looting or swapping gear never stutters
local due = {}
local saver = CreateFrame("Frame")
saver:Hide()
saver:SetScript("OnUpdate", function()
  local now, left = GetTime(), false
  for what, t in pairs(due) do
    if now >= t then
      due[what] = nil
      -- 6.1.5 (O26): a real talent change, or gear and bags saved 2 s after the last change, tell the Gear tab once
      if what == "talents" then if saveTalents() and OG_CharChanged then OG_CharChanged("talents") end
      elseif what == "equipped" then saveEquipped(); if OG_CharChanged then OG_CharChanged("gear") end
      elseif what == "bags" then saveBags({ 0, 1, 2, 3, 4 }, "bags"); if OG_CharChanged then OG_CharChanged("gear") end
      elseif what == "skills" then saveSkills(); if OG_CharChanged then OG_CharChanged("skills") end
      elseif what == "spells" then saveSpells() end
    else left = true end
  end
  if not left then saver:Hide() end
end)
local function later(what, secs) due[what] = GetTime() + (secs or 2); saver:Show() end
local function saveAllNow() saveTalents(); saveEquipped(); saveBags({ 0, 1, 2, 3, 4 }, "bags"); saveSkills(); saveSpells() end
local greeted = false   -- the login line, once per session
ev:SetScript("OnEvent", function()
  initDB()
  if event == "PLAYER_LOGOUT" then return end  -- too late to read anything; the file is written from what was saved while playing
  if event == "PLAYER_GUILD_UPDATE" or event == "GUILD_ROSTER_UPDATE" then
    local e = OctoGearDB.chars and OctoGearDB.chars[(UnitName("player") or "?") .. " - " .. (GetRealmName() or "?")]
    if e then OG_SaveIdentity(e) end
    return
  end
  if event == "PLAYER_ENTERING_WORLD" then later("talents", 3); later("equipped", 3); later("bags", 3); later("skills", 3); later("spells", 4) end
  if event == "LEARNED_SPELL_IN_TAB" or event == "SPELLS_CHANGED" then later("spells", 3) end
  if event == "CHARACTER_POINTS_CHANGED" then later("talents", 1) end
  if event == "UNIT_INVENTORY_CHANGED" and arg1 == "player" then later("equipped") end
  if event == "BAG_UPDATE" then later("bags") end
  if event == "SKILL_LINES_CHANGED" then later("skills") end
  if event == "BANKFRAME_OPENED" then atBank = true end
  if event == "BANKFRAME_CLOSED" then atBank = false; OG_BankClosed() end
  if (event == "BANKFRAME_OPENED" or event == "PLAYERBANKSLOTS_CHANGED") and atBank then
    local out, slots = scanBags({ -1, 5, 6, 7, 8, 9, 10 })
    if slots > 0 then bankNow = out end
  end
  if event == "PLAYER_ENTERING_WORLD" and not greeted then
    greeted = true
    say(OG_L("%s · type /og to open", GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or "?"))
  end
  if event == "PLAYER_ENTERING_WORLD" and OctoGearDB.scan.running and not scanner:IsShown() then
    quiet("Resuming the item scan where it stopped (/og stop to pause).")
    startScan(false)
  end
end)

-- ---------- opening the window ----------
-- 6.1.7 (item 18, tester Neiol): when UI_Window.lua failed to load (an old install), every minimap click gave
-- "attempt to call field 'Toggle' (a nil value)". The minimap button, the strip and /og open the window here; without
-- the window they say so once per session, and /og report still works.
local winSaid
function OG_OpenWindow(tab)
  if OG_UI and OG_UI.Toggle then return OG_UI.Toggle(tab) end
  if not winSaid then winSaid = true; say(OG_L("OctoGear window failed to load, type /og report")) end
end

-- ---------- slash command ----------
SLASH_OCTOGEAR1 = "/og"
SlashCmdList["OCTOGEAR"] = function(msg)
  local db = initDB()
  msg = string.lower(msg or "")
  local _, _, cmd, arg = string.find(msg, "^(%S*)%s*(.-)$")
  if cmd == "scan" then OG_ScanNew()
  elseif cmd == "rescan" then startScan(true)
  elseif cmd == "stop" then
    -- 6.1.7: stops what is running: a log (recording or paused) is stopped and saved as /og log stop does,
    -- and a running item scan is paused. Each says so in chat.
    local did = OG_StopLog and OG_StopLog()
    if db.scan.running then
      db.scan.running = false; scanner:Hide()
      say(OG_L(OG_T_STOP_SCAN, comma(db.scan.pos), comma(total())))
      did = true
    end
    scanner:Hide()
    if not did then say(OG_L(OG_T_STOP_NONE)) end
  elseif cmd == "speed" then
    local n = tonumber(arg)
    if n and n >= 1 and n <= 10 then db.scan.rate = n; say(OG_L("Speed set to %d items per second.", n))
    else say(OG_L("Use /og speed 1 to 10, default %d. Go lower if you get disconnected.", DEFAULT_RATE)) end
  elseif cmd == "log" then
    OG_Log(arg)
  elseif cmd == "chat" then
    OG_Chat(arg)
  elseif cmd == "gear" then
    OG_Gear(arg)
  elseif cmd == "tmog" then
    if OG_GearTmog then OG_GearTmog() end
  elseif cmd == "dll" or cmd == "check" or cmd == "version" then
    OG_ClientSay()
    if OG_RaidInfo then say(OG_RaidInfo()) end
  elseif cmd == "setup" then   -- 6.2.2: the setup page again
    if OG_UI and OG_UI.OpenSetup then OG_UI.OpenSetup() end
  elseif cmd == "status" then
    if OG_Status then OG_Status() end
  elseif cmd == "talents" or cmd == "save" then
    OG_SaveAll()
  elseif cmd == "report" then
    if OG_Report then OG_Report() end
  elseif cmd == "size" then
    -- 6.1.5 (O24): /og size 150 (80-200, steps of 10); /og size alone says the size now
    local v = OG_UI and OG_UI.SetSize and arg ~= "" and OG_UI.SetSize((string.gsub(arg, "%%", "")))
    if v then say(OG_L("Window size %s%%.", v))
    elseif OG_UI and OG_UI.SizePct then say(OG_L("Window size %s%%. Type /og size 80 to 200, in steps of 10.", OG_UI.SizePct())) end
  else
    -- 6.0: /og (or anything it doesn't know) opens the window; the command list is no longer printed (addendum 1)
    OG_OpenWindow()
  end
end

-- /og scan, and Settings › Scan new: spell icons first, then the items still missing
function OG_ScanNew()
  local db = initDB()
  do
    -- spells first: SuperWoW reads their name and icon straight from the game, no waiting
    if SpellInfo and OG_SPELL_IDS then
      db.spells = db.spells or {}
      local got = 0
      for _, id in ipairs(OG_SPELL_IDS) do
        local ok, name, rank, tex = pcall(SpellInfo, id)
        if ok and name and tex then
          local _, _, short = string.find(tex, "([^\\]+)$")
          db.spells[id] = { n = name, r = rank, i = short or tex }
          got = got + 1
        end
      end
      quiet(got .. " of " .. table.getn(OG_SPELL_IDS) .. " spell icons saved.")
    end
    if db.scan.pos >= total() and not db.scan.running then
      -- second pass: keep everything already saved, only fill in items without an icon
      local missing = 0
      for _, id in ipairs(OG_ITEM_IDS) do local e = db.items[id]; if e and not e.i then missing = missing + 1 end end
      if missing == 0 and table.getn(seenIds(db)) == 0 then quiet("All items are saved with icons. Use /og rescan to start over.") return end
      db.scan.pos = 0; db.scan.tries = {}
      quiet(missing .. " saved items still need an icon; going through the list again (items that are done are skipped instantly).")
    end
    startScan(false)
  end
end
function OG_ScanRestart() startScan(true) end
function OG_ScanSpeed(n) local db = initDB(); db.scan.rate = n end
-- 6.1.3 (spec S3, R3): Settings › Save now saves quietly; no chat line
function OG_SaveAll()
  saveAllNow()
end
