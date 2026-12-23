-- OctoGear 7.0 test (O50, Geo 10 Dec): Dot, your debuffs on every mob in combat (WoW 1.12 / Lua 5.0, own code).
-- Needs Nampower (its spell events and GetSpellDuration); without it Dot stays off and says so in /og status.
-- How it knows:
--   SPELL_GO_SELF (itemId, spellId, caster, target, ...): you cast a spell on a mob. If the game says the spell lasts
--     (GetSpellDuration > 0, your talents included), Dot starts its timer on that mob.
--   SPELL_MISS_SELF (caster, target, spellId, ...): resisted, missed or immune: the timer goes.
--   DEBUFF_ADDED_OTHER (guid, slot, spellId, ...): a debuff landed on a mob. Yours confirms the timer; another
--     player's counts if it's one worth knowing (bleeds, armor, curses, marks), shown small and faded.
--   DEBUFF_REMOVED_OTHER (guid, slot, spellId, ...): it fell off. It goes at once (7.0 test, Geo 10 Dec: no empty box left behind).
--   UNIT_DIED (guid): the mob is gone. Leaving combat clears everything.
OG_Dot = {}
local D = OG_Dot
D.mobs = {}      -- guid -> { name, first = GetTime(), mine = { [spellName] = entry }, other = { [spellName] = entry } }
D.order = {}     -- guids in the order you first put something on them
-- entry = { id = spellId, name, icon, start, dur, gone = GetTime() when it fell off or nil, ok = confirmed }

-- other players' debuffs worth seeing on a mob (by name, every rank)
local OTHERS = {
  ["Rend"] = 1, ["Rake"] = 1, ["Rip"] = 1, ["Rupture"] = 1, ["Garrote"] = 1, ["Deep Wound"] = 1, ["Pounce Bleed"] = 1,
  ["Faerie Fire"] = 1, ["Faerie Fire (Feral)"] = 1, ["Sunder Armor"] = 1, ["Expose Armor"] = 1,
  ["Curse of Recklessness"] = 1, ["Curse of the Elements"] = 1, ["Curse of Shadow"] = 1, ["Hunter's Mark"] = 1,
  ["Demoralizing Shout"] = 1, ["Demoralizing Roar"] = 1, ["Thunder Clap"] = 1, ["Shadow Vulnerability"] = 1,
  ["Fire Vulnerability"] = 1, ["Winter's Chill"] = 1, ["Judgement of Wisdom"] = 1, ["Judgement of Light"] = 1,
  ["Judgement of the Crusader"] = 1,
}
D.OTHERS = OTHERS
-- one copy per mob, whoever cast it (Geo 11 Dec, ZG: his Faerie Fire and the other druid's showed side by side).
-- Bleeds and other DoTs are one per caster, so they are not here.
local ONE = {
  ["Faerie Fire"] = 1, ["Faerie Fire (Feral)"] = 1, ["Sunder Armor"] = 1, ["Expose Armor"] = 1,
  ["Curse of Recklessness"] = 1, ["Curse of the Elements"] = 1, ["Curse of Shadow"] = 1, ["Hunter's Mark"] = 1,
  ["Demoralizing Shout"] = 1, ["Demoralizing Roar"] = 1, ["Thunder Clap"] = 1, ["Shadow Vulnerability"] = 1,
  ["Fire Vulnerability"] = 1, ["Winter's Chill"] = 1, ["Judgement of Wisdom"] = 1, ["Judgement of Light"] = 1,
  ["Judgement of the Crusader"] = 1,
}
D.ONE = ONE
local CHECK = 0.8   -- seconds after your cast: is your debuff really on the mob?

local function db()
  if not OctoGearDB then return {} end
  OctoGearDB.dot = OctoGearDB.dot or {}
  return OctoGearDB.dot
end
D.DB = db
function D.Ready() return GetSpellDuration ~= nil end

local function info(id)
  local name, icon
  if GetSpellNameAndRankForId then local ok, n = pcall(GetSpellNameAndRankForId, id); if ok then name = n end end
  if (not name) and SpellInfo then local ok, n, _, t = pcall(SpellInfo, id); if ok then name, icon = n, t end end
  if not icon and GetSpellRecField and GetSpellIconTexture then
    local ok, iid = pcall(GetSpellRecField, id, "spellIconID")
    if ok and iid then local ok2, t = pcall(GetSpellIconTexture, iid); if ok2 then icon = t end end
  end
  if icon and not string.find(icon, "\\", 1, true) then icon = "Interface\\Icons\\" .. icon end
  return name, icon
end
D.Info = info
local function duration(id)
  local ok, ms = pcall(GetSpellDuration, id)
  if ok and ms and ms > 0 then return ms / 1000 end
  return nil
end
local function realGuid(g) return g and g ~= "" and not string.find(g, "^0x0+$") end
local function hostile(g)
  if not realGuid(g) then return false end
  if UnitIsPlayer and UnitIsPlayer(g) then return false end
  if UnitCanAttack then local ok, a = pcall(UnitCanAttack, "player", g); if ok then return a and true or false end end
  return true
end
local function mob(g)
  local m = D.mobs[g]
  if not m then
    m = { first = GetTime(), mine = {}, other = {} }
    D.mobs[g] = m
    table.insert(D.order, g)
  end
  local ok, n = pcall(UnitName, g)
  if ok and n then m.name = n end
  return m
end
local function drop(g)
  D.mobs[g] = nil
  for i, x in ipairs(D.order) do if x == g then table.remove(D.order, i) break end end
end
function D.Clear() D.mobs, D.order = {}, {} end
-- 12 Dec (Geo: fps drops in 6.2.0): an event only marks the window as changed; the 0.1 s tick (UI_Dot) redraws
-- once. It used to redraw on every combat event as well as on the tick.
local function changed() D.dirty = true end

-- the events, one function each (tests call them directly)
-- 15 Dec (Geo, LBRS: Demoralizing Roar showed only on the targeted mob): a spell cast with no target that lasts
-- (Demoralizing Roar or Shout, Thunder Clap, Frost Nova, Psychic Scream, Howl of Terror...) is kept for 1 s. When the
-- game then puts that debuff on a hostile mob, it is YOUR timer there, full size, as for a targeted spell.
local AREA_SECS = 1
local area   -- { id, name, icon, dur, t }
function D.Cast(spellId, target)
  if not realGuid(target) then
    local dur = duration(spellId)
    local name, icon = info(spellId)
    if dur and name then area = { id = spellId, name = name, icon = icon, dur = dur, t = GetTime() } end
    return
  end
  if not hostile(target) then return end
  local dur = duration(spellId)
  if not dur then return end
  local name, icon = info(spellId)
  if not name then return end
  local m = mob(target)
  m.mine[name] = { id = spellId, name = name, icon = icon, start = GetTime(), dur = dur, check = true, src = "cast" }
  D.pending = true
  changed()
end
function D.Miss(target, spellId)
  local m = D.mobs[target]
  if not m then return end
  local name = info(spellId)
  local e = name and m.mine[name]
  if e and e.id == spellId and GetTime() - e.start < 2 then
    m.mine[name] = nil
    if not next(m.mine) then drop(target) end
    changed()
  end
end
function D.Added(guid, spellId)
  local name, icon = info(spellId)
  if not name then return end
  local m = D.mobs[guid]
  local e = m and m.mine[name]
  if e and GetTime() - e.start < 1.5 then
    e.ok = true; e.gone = nil
    if ONE[name] and m.other[name] then m.other[name] = nil; changed() end   -- yours replaced theirs
    return
  end
  -- your no-target spell landing on this mob (see AREA_SECS above)
  if area and area.name == name and GetTime() - area.t <= AREA_SECS and hostile(guid) then
    m = m or mob(guid)
    m.mine[name] = { id = area.id, name = name, icon = area.icon or icon, start = area.t, dur = area.dur, check = true, ok = true, src = "area" }
    m.other[name] = nil
    D.pending = true
    changed()
    return
  end
  if OTHERS[name] and hostile(guid) and (m or UnitAffectingCombat(guid)) then
    m = m or mob(guid)
    -- one-per-mob spells: someone else's new copy replaced yours
    if e and not e.gone and ONE[name] then m.mine[name] = nil end
    if not (m.mine[name] and not m.mine[name].gone) then
      m.other[name] = { id = spellId, name = name, icon = icon, start = GetTime(), dur = duration(spellId) }
      changed()
    end
  end
end
-- is a debuff with this spell still on the mob (someone else's copy came off, not yours)?
local function stillOn(guid, spellId)
  if not UnitDebuff then return false end
  for i = 1, 16 do
    local ok, tex, _, _, id = pcall(UnitDebuff, guid, i)
    if not ok or not tex then break end
    if id == spellId then return true end
  end
  return false
end
D.StillOn = stillOn
-- CHECK s after each cast: if the game never put your debuff on the mob, the timer goes. This covers what the
-- combat log doesn't say: bleeds on bleed-immune mobs (Gurubashi Berserkers: Rake hits, the bleed never lands),
-- a lower rank that can't replace a higher one (Faerie Fire Rank 3 under another druid's Rank 4), and any other
-- silent fail. Dodges, resists and "immune" lines already went through D.Miss.
function D.Check()
  if not D.pending then return end
  local now, more = GetTime(), false
  for g, m in pairs(D.mobs) do
    for name, e in pairs(m.mine) do
      if e.check then
        if now - e.start < CHECK then more = true
        else
          e.check = nil
          local seen = UnitExists and UnitExists(g)
          if e.ok or not seen or stillOn(g, e.id) then
            if ONE[name] and m.other[name] then m.other[name] = nil end
          else
            m.mine[name] = nil   -- the mob stays known (others' debuffs on it); D.List hides it while nothing of yours is on it
          end
          changed()
        end
      end
    end
  end
  D.pending = more
end
function D.Removed(guid, spellId)
  local m = D.mobs[guid]
  if not m then return end
  local name = info(spellId)
  if not name then return end
  local e = m.mine[name]
  if e and not e.gone then
    local left = e.dur - (GetTime() - e.start)
    -- a copy of the same spell from another player came off while yours has time left: keep yours
    if left > 1.5 and stillOn(guid, spellId) then return end
    e.gone = GetTime()
    changed()
    return
  end
  if m.other[name] then m.other[name] = nil; changed() end
end
function D.Died(guid) if D.mobs[guid] then drop(guid); changed() end end

-- what the window and the health-bar icons show for one mob: yours first (soonest to run out first), then others'.
-- 12 Dec (fps): the lists and their items are the mob's own tables, filled again on each call (nothing new is
-- made). Use them right away; the next call for that mob overwrites them.
local EMPTY = {}
local function soonest(a, b)
  if a.gone ~= b.gone then return a.gone end
  return a.left < b.left
end
local function fillList(list, pool, n, e, left, gone)
  local it = pool[n]
  if not it then it = {}; pool[n] = it end
  it.e, it.left, it.gone = e, left, gone
  list[n] = it
end
function D.Icons(guid)
  local m = D.mobs[guid]
  if not m then return EMPTY, EMPTY end
  local now = GetTime()
  m.oMine = m.oMine or {}; m.oOther = m.oOther or {}; m.pMine = m.pMine or {}; m.pOther = m.pOther or {}
  local mine, other = m.oMine, m.oOther
  local n = 0
  for _, e in pairs(m.mine) do
    local left = e.gone and 0 or (e.dur - (now - e.start))
    if left <= 0 and not e.gone then e.gone = e.start + e.dur end
    if e.gone then m.mine[e.name] = nil
    else n = n + 1; fillList(mine, m.pMine, n, e, math.max(0, left), e.gone and true or false) end
  end
  for k = table.getn(mine), n + 1, -1 do mine[k] = nil end
  table.setn(mine, n)
  if n > 1 then table.sort(mine, soonest) end
  n = 0
  for _, e in pairs(m.other) do
    local left = e.dur and (e.dur - (now - e.start)) or nil
    if left and left <= 0 then m.other[e.name] = nil
    else n = n + 1; fillList(other, m.pOther, n, e, left, nil) end
  end
  for k = table.getn(other), n + 1, -1 do other[k] = nil end
  table.setn(other, n)
  return mine, other
end
-- mobs to list: ones you put something on, still alive, newest last; a mob with nothing left of yours goes
local LIST = {}
function D.List()
  local out = LIST
  for k = table.getn(out), 1, -1 do out[k] = nil end
  table.setn(out, 0)
  for i = table.getn(D.order), 1, -1 do
    local g = D.order[i]
    local mine = D.Icons(g)
    if table.getn(mine) == 0 then drop(g)
    else
      local ok, dead = pcall(UnitIsDead, g)
      if ok and dead then drop(g)
      -- 18 Dec: a mob the game no longer has (another zone, far out of sight) goes too. Only with SuperWoW, where
      -- UnitExists takes a GUID; without it UnitExists(guid) is always false and would empty the list.
      elseif SUPERWOW_VERSION and UnitExists then
        local ok2, here = pcall(UnitExists, g)
        if ok2 and not here then drop(g)
        else
          -- 20 Dec (Geo, Blasted Lands: fighting one boar, the list still showed a hyena and a Black Slayer):
          -- a mob at 0 health is dead, and a mob that was in combat and no longer is (left behind, reset, killed)
          -- goes too, even with time left on your debuff. "Was in combat" first, so a mob you just hit stays.
          local ok3, h = pcall(UnitHealth, g)
          local ok4, c = pcall(UnitAffectingCombat, g)
          local m = D.mobs[g]
          if ok3 and h == 0 then drop(g)
          elseif ok4 and m then
            if c then m.fought = true elseif m.fought then drop(g) end
          end
        end
      end
    end
  end
  for _, g in ipairs(D.order) do table.insert(out, g) end
  return out
end
-- "4.2" under 10 s, "42" under a minute, "2m" from a minute up
function D.Clock(s)
  if not s then return "" end
  if s >= 60 then return math.floor(s / 60 + 0.5) .. "m" end
  if s < 10 then return string.format("%.1f", s) end
  return tostring(math.floor(s))
end

local f = CreateFrame("Frame")
D.frame = f
local acc = 0
f:SetScript("OnUpdate", function()
  if not D.pending then return end
  acc = acc + (arg1 or 0)
  if acc < 0.2 then return end
  acc = 0
  D.Check()
end)
local MAYBE = { "SPELL_GO_SELF", "SPELL_MISS_SELF", "DEBUFF_ADDED_OTHER", "DEBUFF_REMOVED_OTHER", "UNIT_DIED",
  "PLAYER_REGEN_ENABLED", "PLAYER_REGEN_DISABLED", "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST",
  "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD" }
-- 18 Dec (Geo, bug of 17 Dec: after dying in the Blasted Lands, its mobs came back in the list in Winterspring):
-- dying, coming back, a new zone or a loading screen start the list empty, whatever combat says
local RESET = { PLAYER_DEAD = 1, PLAYER_ALIVE = 1, PLAYER_UNGHOST = 1, ZONE_CHANGED_NEW_AREA = 1, PLAYER_ENTERING_WORLD = 1 }
for _, ev in ipairs(MAYBE) do
  pcall(function() f:RegisterEvent(ev) end)
end
f:SetScript("OnEvent", function()
  if RESET[event] then D.Clear(); D.pending = nil; changed(); return end
  if event == "PLAYER_REGEN_ENABLED" then D.Clear(); changed(); if D.OnCombat then D.OnCombat(false) end return end
  if event == "PLAYER_REGEN_DISABLED" then if D.OnCombat then D.OnCombat(true) end return end
  if not D.Ready() or db().off then return end
  if event == "SPELL_GO_SELF" then D.Cast(arg2, arg4)
  elseif event == "SPELL_MISS_SELF" then D.Miss(arg2, arg3)
  elseif event == "DEBUFF_ADDED_OTHER" then D.Added(arg1, arg3)
  elseif event == "DEBUFF_REMOVED_OTHER" then D.Removed(arg1, arg3)
  elseif event == "UNIT_DIED" then D.Died(arg1) end
end)
-- 12 Dec: Dots' off (/og dot off, or Settings) is now the full off of the other three windows
OG_Switch.Add("dot", f, nil, MAYBE)
OG_Switch.OnSwitch("dot", function(on) if not on then D.Clear(); D.pending = nil end end)

-- /og dot (show or hide the window) · on/off
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. msg) end
function D.Slash(a)
  local _, _, w1 = string.find(a or "", "^(%S*)")
  if not D.Ready() then say(OG_L("Dots needs Nampower.")) return end
  if w1 == "on" or w1 == "off" then
    OG_Switch.Set("dot", w1 == "on")
    say(w1 == "on" and OG_L("Dots is on.") or OG_L("Dots is off."))
    if D.OnChange then D.OnChange() end
    if OG_UI and OG_UI.RefreshSettings then pcall(OG_UI.RefreshSettings) end
    return
  end
  if w1 == "why" then   -- 20 Dec (Geo: rows of mobs you don't fight): one chat line per listed mob, what the game says about it
    if not next(D.mobs) then say("Dots: no mobs listed.") return end
    for _, g in ipairs(D.order) do
      local m = D.mobs[g]
      local function q(fn) local ok, v = pcall(fn, g); if not ok then return "err" end return tostring(v) end
      local parts = {}
      for n, e in pairs(m.mine) do
        table.insert(parts, n .. " " .. string.format("%.0f", e.dur - (GetTime() - e.start)) .. "s " .. (e.src or "?") .. (e.ok and " ok" or ""))
      end
      say((m.name or "?") .. " " .. g .. ": exists " .. q(UnitExists) .. ", combat " .. q(UnitAffectingCombat) ..
        ", hp " .. q(UnitHealth) .. ", dead " .. q(UnitIsDead) .. ", fought " .. tostring(m.fought) ..
        ", sw " .. tostring(SUPERWOW_VERSION) .. " | " .. table.concat(parts, ", "))
    end
    return
  end
  if not OG_Switch.Check("dot") then return end
  if D.Toggle then D.Toggle() end
end
local oldSlash = SlashCmdList["OCTOGEAR"]
if oldSlash then
  SlashCmdList["OCTOGEAR"] = function(msg)
    local _, _, cmd, rest = string.find(string.lower(msg or ""), "^(%S*)%s*(.-)$")
    if cmd == "dot" then D.Slash(rest) else oldSlash(msg) end
  end
end
