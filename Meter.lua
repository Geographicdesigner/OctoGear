-- OctoGear: meter (7.0 test, O47). WoW 1.12 / Lua 5.0
-- Damage, healing, deaths and interrupts of everyone friendly your combat log shows (about 40 yards): you, your group,
-- your group's pets (counted for their owner) and other players nearby. Read from the combat text.
-- 10 Dec (Geo): no tab; a small live window shown while you fight (UI_Meter.lua). Fights keeps the per-pull detail.
-- The patterns are built from the game's own combat strings, so any client language works (English fallbacks below).
-- Own idea from looking at ShaguDPS, DPSMate, DamageMeters, GreedMeter and Caw (10 Dec); no code copied.
-- Kept in memory only: the last 20 fights and the session's total (Overall). Raw.lua and Fights.lua are not touched.
-- ---------- On / Off for Meter, Threat, Dots and Haki (Geo 12 Dec) ----------
-- Off is fully off: the feature's frames stop listening to events and lose their OnUpdate, so it does no work at
-- all (its windows are hidden too). On again puts both back, no /reload. Saved as OctoGearDB.<feature>.off = true
-- (nil = on, the default). Meter loads first of the four (toc), so the switch lives here.
OG_Switch = { FEATS = { "meter", "threat", "dot", "haki" }, parts = {}, hooks = {} }
local S = OG_Switch
function S.On(feat)
  local d = OctoGearDB and OctoGearDB[feat]
  return not (d and d.off)
end
local function anyOn(feats)
  for i = 1, table.getn(feats) do if S.On(feats[i]) then return true end end
  return false
end
local function applyPart(p)
  local on = anyOn(p.feats)
  if on == p.on then return end
  p.on = on
  local f = p.f
  for i = 1, table.getn(p.ev) do if on then f:RegisterEvent(p.ev[i]) else f:UnregisterEvent(p.ev[i]) end end
  for i = 1, table.getn(p.maybe) do
    local e = p.maybe[i]
    if on then pcall(function() f:RegisterEvent(e) end) else pcall(function() f:UnregisterEvent(e) end) end
  end
  f:SetScript("OnUpdate", on and p.upd or nil)
end
-- a frame of a feature, after its events and OnUpdate are set: feats is one name, or a list (it runs while any is
-- on); events are the ones it registered; maybe the ones some clients lack (Nampower, SuperWoW)
function S.Add(feats, f, events, maybe)
  if type(feats) == "string" then feats = { feats } end
  local p = { feats = feats, f = f, ev = events or {}, maybe = maybe or {}, upd = f:GetScript("OnUpdate"), on = true }
  table.insert(S.parts, p)
  applyPart(p)
  return p
end
function S.Apply() for i = 1, table.getn(S.parts) do applyPart(S.parts[i]) end end
-- fn(on) runs when a feature is switched (and at login for one saved as off): hide windows, clear data
function S.OnSwitch(feat, fn) S.hooks[feat] = S.hooks[feat] or {}; table.insert(S.hooks[feat], fn) end
local function runHooks(feat, on) for _, fn in ipairs(S.hooks[feat] or {}) do pcall(fn, on) end end
function S.Set(feat, on)
  if not OctoGearDB then return end
  OctoGearDB[feat] = OctoGearDB[feat] or {}
  OctoGearDB[feat].off = (not on) and true or nil
  S.Apply()
  runHooks(feat, on and true or false)
end
-- the saved settings arrive at VARIABLES_LOADED: a feature saved as off stops there
do
  local vl = CreateFrame("Frame")
  S.loginFrame = vl   -- the switch's own: one event, once a session (not part of the Meter)
  vl:RegisterEvent("VARIABLES_LOADED")
  vl:SetScript("OnEvent", function()
    -- 6.2.2 (setup page, Lead 15 Dec): a new install starts with all four Off. An install with saved data keeps what it
    -- has (nil = on, as before). The characters already saved are noted, so a macro default can tell new from old.
    if type(OctoGearDB) ~= "table" or next(OctoGearDB) == nil then
      OctoGearDB = type(OctoGearDB) == "table" and OctoGearDB or {}
      for _, k in ipairs(S.FEATS) do OctoGearDB[k] = { off = true } end
      S.fresh = true
    end
    S.knownChars = {}
    for k in pairs(type(OctoGearDB.chars) == "table" and OctoGearDB.chars or {}) do S.knownChars[k] = true end
    S.Apply()
    for _, k in ipairs(S.FEATS) do if not S.On(k) then runHooks(k, false) end end
  end)
end
local OFF_SAY = { meter = "Meter is off. Turn it on in Settings.", threat = "Threat is off. Turn it on in Settings.",
  dot = "Dots is off. Turn it on in Settings.", haki = "Haki is off. Turn it on in Settings." }
-- for /og meter, threat, dot, haki and the window buttons: false (and a chat line) while the feature is off
function S.Check(feat)
  if S.On(feat) then return true end
  DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L(OFF_SAY[feat]))
  return false
end

OG_Meter = {}
local M = OG_Meter
local MAX_FIGHTS = 20
local QUIET_END = 3     -- a fight ends 3 s after the last line once nobody in the group is in combat
M.fights = {}           -- newest first
M.cur = nil             -- the fight going on now
M.all = { players = {}, deaths = {}, kicks = {}, dur = 0, overall = true }   -- every fight since login or /og meter reset

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end
local function L(s, ...) if OG_L then return OG_L(s, unpack(arg)) end return string.format(s, unpack(arg)) end
local function comma(n)
  local s, out = string.format("%d", math.floor((n or 0) + 0.5)), ""
  while string.len(s) > 3 do out = "," .. string.sub(s, -3) .. out; s = string.sub(s, 1, -4) end
  return s .. out
end
local function clock(s) s = math.floor((s or 0) + 0.5); return string.format("%d:%02d", math.floor(s / 60), math.mod(s, 60)) end
M.comma, M.clock = comma, clock

-- ---------- the game's combat strings (English when the client has none) ----------
local EN = {
  SPELLLOGCRITSCHOOLSELFOTHER = "Your %s crits %s for %d %s damage.", SPELLLOGSCHOOLSELFOTHER = "Your %s hits %s for %d %s damage.",
  SPELLLOGCRITSELFOTHER = "Your %s crits %s for %d.", SPELLLOGSELFOTHER = "Your %s hits %s for %d.",
  COMBATHITCRITSCHOOLSELFOTHER = "You crit %s for %d %s damage.", COMBATHITSCHOOLSELFOTHER = "You hit %s for %d %s damage.",
  COMBATHITCRITSELFOTHER = "You crit %s for %d.", COMBATHITSELFOTHER = "You hit %s for %d.",
  PERIODICAURADAMAGESELFOTHER = "%s suffers %d %s damage from your %s.",
  DAMAGESHIELDSELFOTHER = "You reflect %d %s damage to %s.",
  SPELLLOGCRITSCHOOLOTHERSELF = "%s's %s crits you for %d %s damage.", SPELLLOGSCHOOLOTHERSELF = "%s's %s hits you for %d %s damage.",
  SPELLLOGCRITOTHERSELF = "%s's %s crits you for %d.", SPELLLOGOTHERSELF = "%s's %s hits you for %d.",
  COMBATHITCRITSCHOOLOTHERSELF = "%s crits you for %d %s damage.", COMBATHITSCHOOLOTHERSELF = "%s hits you for %d %s damage.",
  COMBATHITCRITOTHERSELF = "%s crits you for %d.", COMBATHITOTHERSELF = "%s hits you for %d.",
  PERIODICAURADAMAGEOTHERSELF = "You suffer %d %s damage from %s's %s.",
  SPELLLOGCRITSCHOOLOTHEROTHER = "%s's %s crits %s for %d %s damage.", SPELLLOGSCHOOLOTHEROTHER = "%s's %s hits %s for %d %s damage.",
  SPELLLOGCRITOTHEROTHER = "%s's %s crits %s for %d.", SPELLLOGOTHEROTHER = "%s's %s hits %s for %d.",
  PERIODICAURADAMAGEOTHEROTHER = "%s suffers %d %s damage from %s's %s.",
  COMBATHITCRITSCHOOLOTHEROTHER = "%s crits %s for %d %s damage.", COMBATHITSCHOOLOTHEROTHER = "%s hits %s for %d %s damage.",
  COMBATHITCRITOTHEROTHER = "%s crits %s for %d.", COMBATHITOTHEROTHER = "%s hits %s for %d.",
  DAMAGESHIELDOTHEROTHER = "%s reflects %d %s damage to %s.",
  HEALEDCRITSELFSELF = "Your %s critically heals you for %d.", HEALEDSELFSELF = "Your %s heals you for %d.",
  HEALEDCRITSELFOTHER = "Your %s critically heals %s for %d.", HEALEDSELFOTHER = "Your %s heals %s for %d.",
  HEALEDCRITOTHERSELF = "%s's %s critically heals you for %d.", HEALEDOTHERSELF = "%s's %s heals you for %d.",
  HEALEDCRITOTHEROTHER = "%s's %s critically heals %s for %d.", HEALEDOTHEROTHER = "%s's %s heals %s for %d.",
  PERIODICAURAHEALOTHERSELF = "You gain %d health from %s's %s.", PERIODICAURAHEALSELFSELF = "You gain %d health from %s.",
  PERIODICAURAHEALSELFOTHER = "%s gains %d health from your %s.", PERIODICAURAHEALOTHEROTHER = "%s gains %d health from %s's %s.",
  UNITDIESSELF = "You die.", UNITDIESOTHER = "%s dies.",
  SPELLINTERRUPTSELFOTHER = "You interrupt %s's %s.", SPELLINTERRUPTOTHEROTHER = "%s interrupts %s's %s.",
  SPELLCASTGOSELFTARGETTED = "You cast %s on %s.", SPELLCASTGOSELF = "You cast %s.",
  SPELLCASTGOOTHERTARGETTED = "%s casts %s on %s.", SPELLCASTGOOTHER = "%s casts %s.",
}
-- kind, then which argument is the source, spell, target and amount ("me" = you, "melee" = a white hit), crit
-- Order matters: the first pattern that fits wins, so "Your ..." and "...'s ..." come before the plain ones.
local RULES = {
  { "SPELLLOGCRITSCHOOLSELFOTHER", "d", "me", 1, 2, 3, true }, { "SPELLLOGSCHOOLSELFOTHER", "d", "me", 1, 2, 3 },
  { "SPELLLOGCRITSELFOTHER", "d", "me", 1, 2, 3, true }, { "SPELLLOGSELFOTHER", "d", "me", 1, 2, 3 },
  { "COMBATHITCRITSCHOOLSELFOTHER", "d", "me", "melee", 1, 2, true }, { "COMBATHITSCHOOLSELFOTHER", "d", "me", "melee", 1, 2 },
  { "COMBATHITCRITSELFOTHER", "d", "me", "melee", 1, 2, true }, { "COMBATHITSELFOTHER", "d", "me", "melee", 1, 2 },
  { "PERIODICAURADAMAGESELFOTHER", "d", "me", 4, 1, 2 }, { "DAMAGESHIELDSELFOTHER", "d", "me", "shield", 3, 1 },
  { "HEALEDCRITSELFSELF", "h", "me", 1, "me", 2, true }, { "HEALEDSELFSELF", "h", "me", 1, "me", 2 },
  { "HEALEDCRITSELFOTHER", "h", "me", 1, 2, 3, true }, { "HEALEDSELFOTHER", "h", "me", 1, 2, 3 },
  { "PERIODICAURAHEALOTHERSELF", "h", 2, 3, "me", 1 }, { "PERIODICAURAHEALSELFSELF", "h", "me", 2, "me", 1 },
  { "PERIODICAURAHEALSELFOTHER", "h", "me", 3, 1, 2 },
  { "SPELLINTERRUPTSELFOTHER", "i", "me", 2, 1 }, { "UNITDIESSELF", "x", nil, nil, "me" },
  { "SPELLLOGCRITSCHOOLOTHERSELF", "d", 1, 2, "me", 3, true }, { "SPELLLOGSCHOOLOTHERSELF", "d", 1, 2, "me", 3 },
  { "SPELLLOGCRITOTHERSELF", "d", 1, 2, "me", 3, true }, { "SPELLLOGOTHERSELF", "d", 1, 2, "me", 3 },
  { "PERIODICAURADAMAGEOTHERSELF", "d", 3, 4, "me", 1 },
  { "COMBATHITCRITSCHOOLOTHERSELF", "d", 1, "melee", "me", 2, true }, { "COMBATHITSCHOOLOTHERSELF", "d", 1, "melee", "me", 2 },
  { "COMBATHITCRITOTHERSELF", "d", 1, "melee", "me", 2, true }, { "COMBATHITOTHERSELF", "d", 1, "melee", "me", 2 },
  { "HEALEDCRITOTHERSELF", "h", 1, 2, "me", 3, true }, { "HEALEDOTHERSELF", "h", 1, 2, "me", 3 },
  { "HEALEDCRITOTHEROTHER", "h", 1, 2, 3, 4, true }, { "HEALEDOTHEROTHER", "h", 1, 2, 3, 4 },
  { "PERIODICAURAHEALOTHEROTHER", "h", 3, 4, 1, 2 },
  { "SPELLINTERRUPTOTHEROTHER", "i", 1, 3, 2 },
  { "SPELLLOGCRITSCHOOLOTHEROTHER", "d", 1, 2, 3, 4, true }, { "SPELLLOGSCHOOLOTHEROTHER", "d", 1, 2, 3, 4 },
  { "SPELLLOGCRITOTHEROTHER", "d", 1, 2, 3, 4, true }, { "SPELLLOGOTHEROTHER", "d", 1, 2, 3, 4 },
  { "PERIODICAURADAMAGEOTHEROTHER", "d", 4, 5, 1, 2 }, { "DAMAGESHIELDOTHEROTHER", "d", 1, "shield", 4, 2 },
  { "COMBATHITCRITSCHOOLOTHEROTHER", "d", 1, "melee", 2, 3, true }, { "COMBATHITSCHOOLOTHEROTHER", "d", 1, "melee", 2, 3 },
  { "COMBATHITCRITOTHEROTHER", "d", 1, "melee", 2, 3, true }, { "COMBATHITOTHEROTHER", "d", 1, "melee", 2, 3 },
  { "UNITDIESOTHER", "x", nil, nil, 1 },
  -- casts: only to learn who summoned a helper (a trinket's dragonling, a totem), see owner()
  { "SPELLCASTGOSELFTARGETTED", "c", "me", 1, 2 }, { "SPELLCASTGOSELF", "c", "me", 1 },
  { "SPELLCASTGOOTHERTARGETTED", "c", 1, 2, 3 }, { "SPELLCASTGOOTHER", "c", 1, 2 },
}

-- a game format string ("%s's %s hits %s for %d.", or "%2$s ... %1$s" in some languages) as an anchored pattern,
-- plus which argument each capture is
local function compile(fmt)
  local pat, order, n, i, len = "^", {}, 0, 1, string.len(fmt)
  while i <= len do
    local _, e, num, t = string.find(fmt, "^%%(%d*)%$?([sd])", i)
    if e then
      n = n + 1; order[n] = tonumber(num) or n
      pat = pat .. (t == "d" and "(%d+)" or "(.-)"); i = e + 1
    else
      local c = string.sub(fmt, i, i)
      if string.find(c, "[%^%$%(%)%%%.%[%]%*%+%-%?]") then pat = pat .. "%" .. c else pat = pat .. c end
      i = i + 1
    end
  end
  return pat .. "$", order
end
M.compile = compile
-- 12 Dec (speed, Geo "minimize Meter"): the longest plain text of a format string (" heals ", "You hit "). A line can
-- only fit the pattern if it holds that text, so a plain find (fast, no pattern) rules most patterns out first.
-- Same results: it never rejects a line the pattern would take.
local function literal(fmt)
  local best, cur, i, len = "", "", 1, string.len(fmt)
  while i <= len do
    local _, e = string.find(fmt, "^%%%d*%$?[sd]", i)
    if e then
      if string.len(cur) > string.len(best) then best = cur end
      cur = ""; i = e + 1
    else cur = cur .. string.sub(fmt, i, i); i = i + 1 end
  end
  if string.len(cur) > string.len(best) then best = cur end
  return best
end
M.literal = literal
local compiled
local function rules()
  if compiled then return compiled end
  compiled = {}
  for _, r in ipairs(RULES) do
    local fmt = getglobal(r[1]) or EN[r[1]]
    if type(fmt) == "string" and fmt ~= "" then
      local pat, order = compile(fmt)
      local lit = literal(fmt)
      table.insert(compiled, { pat = pat, order = order, r = r, lit = (lit ~= "") and lit or nil })
    end
  end
  return compiled
end

-- ---------- your group: name -> class, pets -> owner ----------
local me
local group, pets = {}, {}
local subs = {}                   -- raid member -> raid group 1-8
local friends, classes = {}, {}   -- other friendly players seen in the combat log, and their class once seen
local summons = {}                -- helper name -> who cast it last ("Arcanite Dragonling", "Searing Totem")
local function readGroup()
  me = UnitName("player")
  group, pets = {}, {}
  local function add(u, pu)
    local n = UnitName(u)
    if n and n ~= UNKNOWNOBJECT then
      local _, c = UnitClass(u); group[n] = c or "?"
      local pn = pu and UnitName(pu)
      if pn and pn ~= UNKNOWNOBJECT and pn ~= n then pets[pn] = n end
    end
  end
  add("player", "pet")
  for i = 1, GetNumPartyMembers() do add("party" .. i, "partypet" .. i) end
  subs = {}
  for i = 1, GetNumRaidMembers() do
    add("raid" .. i, "raidpet" .. i)
    local n, _, sg = GetRaidRosterInfo(i)
    if n and sg then subs[n] = sg end
  end
end
-- in a raid: the raid group (1-8) a player is in; nil outside a raid
function M.SubOf(name) return subs[name] end
function M.InRaid() return next(subs) ~= nil end
M.ReadGroup = readGroup
-- 6.2.2 (Lead 15 Dec): you, a group member or a group member's pet ("Felguard (Mom)"). Damage to them is never
-- damage done, in the meter and in the Fights tab (Fights.lua, UI_Players.lua)
function M.Friendly(name)
  if not name then return false end
  if name == "you" or name == me or group[name] or pets[name] then return true end
  local _, _, o = string.find(name, " %((%S+)%)$")
  return (o and group[o]) and true or false
end
function M.SetGroup(g, p) group, pets, summons = g or {}, p or {}, {}; me = UnitName("player") end   -- tests: a log's group
function M.ClassOf(name) return group[name] or classes[name] end
-- a friendly player you target or mouse over: remember the class for their bar colour
local function seen(u)
  if UnitIsPlayer and UnitIsPlayer(u) and (not UnitIsFriend or UnitIsFriend("player", u)) then
    local n = UnitName(u); local _, c = UnitClass(u)
    if n and c then classes[n] = c; friends[n] = true end
  end
end

-- the player a name counts for (a pet or a summoned helper counts for its owner), and the spell's label.
-- Players outside your group only with the Settings switch "Meter: players nearby" on (Geo, 10 Dec: off by default).
local function nearbyOn() return M.DB and M.DB().nearby end
M.NearbyOn = nearbyOn
local function owner(name)
  if not name then return nil end
  if group[name] then return name end
  if pets[name] then return pets[name], name end
  -- this server names pets and helpers "Wolf (Azutaki)": the owner is in the brackets
  local _, _, o = string.find(name, "%((%S+)%)$")
  if o and (group[o] or (friends[o] and nearbyOn())) then return o, name end
  local s = summons[name] or summons[(string.gsub(name, " [IVX]+$", ""))]
  if s and (group[s] or nearbyOn()) then return s, name end
  if friends[name] and nearbyOn() then return name end
end

-- ---------- fights ----------
-- 6.2.2 (Geo 15 Dec): the fight's start and end are the group fight clock's (Fights.lua, OG_GroupFight), the same
-- as the Fights tab: from the first in the group to enter combat to the last to leave it
local function clockStart() local g = OG_GroupFight; return g and g.Start and g.Start() end
local function newFight()
  local t = GetTime()
  local g = OG_GroupFight
  if g and g.Begin and not g.on then g.Begin(t) end   -- the first hit in the group starts the group's fight
  local s = clockStart()
  M.cur = { start = (s and s <= t) and s or t, last = t, players = {}, deaths = {}, kicks = {}, foes = {}, lastHit = {} }
  return M.cur
end
local function actor(f, name)
  local p = f.players[name]
  if not p then p = { dmg = 0, heal = 0, sp = {}, hs = {} }; f.players[name] = p end
  p.class = p.class or M.ClassOf(name)
  return p
end
local function addSpell(t, spell, amt, crit)
  local s = t[spell]
  if not s then s = { n = 0, a = 0, c = 0, max = 0 }; t[spell] = s end
  s.n = s.n + 1; s.a = s.a + amt
  if crit then s.c = s.c + 1 end
  if amt > s.max then s.max = amt end
end

local bossSet
local function isBoss(name)
  if not name then return false end
  if not bossSet then
    bossSet = {}
    for _, n in ipairs(OG_BOSSNAMES or {}) do bossSet[n] = true end
    for _, n in ipairs(OG_DATA and OG_DATA.WBOSS or {}) do bossSet[n] = true end
  end
  return bossSet[name] or false
end
M.IsBoss = isBoss

-- the meter's lines go here (tests call it too): one combat text line
local MELEE, SHIELD = "Melee", "Damage shield"
-- hint: which side the channel says is a friendly player ("src", "tgt", "both")
-- 12 Dec (Geo: fps drops in 6.2.0): no table or function is made per line any more. string.find's captures go into
-- two tables made once (CAP, ARG); it used to build a table for every rule tried on every line (about 460 KB/s
-- in a 200-lines-a-second raid).
local CAP, ARG = {}, {}
local function get(v) if v == "me" then return me elseif type(v) == "number" then return ARG[v] end return v end
function M.Line(text, hint)
  if not text or text == "" then return end
  if not me then readGroup() end
  -- "You hit X for 100. (20 resisted)": the trailer is dropped (only looked for when the line has a bracket)
  if string.find(text, "(", 1, true) then text = string.gsub(text, "%.%s+%(.*$", ".") end
  local list = rules()
  for i = 1, table.getn(list) do
    local c = list[i]
    local s1, c1, c2, c3, c4, c5, c6, c7, c8
    if not c.lit or string.find(text, c.lit, 1, true) then
      s1, _, c1, c2, c3, c4, c5, c6, c7, c8 = string.find(text, c.pat)
    end
    if s1 then
      CAP[1], CAP[2], CAP[3], CAP[4], CAP[5], CAP[6], CAP[7], CAP[8] = c1, c2, c3, c4, c5, c6, c7, c8
      for k = 1, 8 do ARG[k] = nil end
      local order = c.order
      for k = 1, table.getn(order) do ARG[order[k]] = CAP[k] end
      local r = c.r
      local src, spell, tgt, amt = get(r[3]), get(r[4]), get(r[5]), tonumber(get(r[6]))
      if spell == "melee" then spell = MELEE elseif spell == "shield" then spell = SHIELD end
      if (hint == "src" or hint == "both") and src and not group[src] and not pets[src] then friends[src] = true end
      if (hint == "tgt" or hint == "both") and tgt and not group[tgt] and not pets[tgt] then friends[tgt] = true end
      return M.Add(r[2], src, spell, tgt, amt, r[7])
    end
  end
end

function M.Add(kind, src, spell, tgt, amt, crit)
  if kind == "c" then
    -- the cast's name is the helper's name; it belongs to the caster until someone else casts it
    if src and spell and (group[src] or friends[src]) then summons[spell] = src end
    return
  end
  local who, pet = owner(src)
  local victim = owner(tgt)
  local f = M.cur
  if kind == "d" then
    if who and not victim then
      f = f or newFight()
      local sp = pet and (pet .. ": " .. spell) or spell
      local p = actor(f, who); p.dmg = p.dmg + amt; addSpell(p.sp, sp, amt, crit)
      p = actor(M.all, who); p.dmg = p.dmg + amt; addSpell(p.sp, sp, amt, crit)
      f.foes[tgt] = (f.foes[tgt] or 0) + amt
      f.last = GetTime()
    elseif victim and not who and f then
      -- one table per player, filled again on each hit (a death takes a copy)
      local h = f.lastHit[victim]
      if not h then h = {}; f.lastHit[victim] = h end
      h.src, h.spell, h.amt = src, spell, amt
    end
  elseif kind == "h" then
    if who and victim and f then
      local sp = pet and (pet .. ": " .. spell) or spell
      local p = actor(f, who); p.heal = p.heal + amt; addSpell(p.hs, sp, amt, crit)
      p = actor(M.all, who); p.heal = p.heal + amt; addSpell(p.hs, sp, amt, crit)
      f.last = GetTime()
    end
  elseif kind == "x" then
    if f and group[tgt] then
      local h = f.lastHit[tgt]
      local d = { name = tgt, t = GetTime() - f.start, hit = h and { src = h.src, spell = h.spell, amt = h.amt } }
      table.insert(f.deaths, d); table.insert(M.all.deaths, d)
    end
  elseif kind == "i" then
    if f and who then
      local k = { name = who, spell = spell, foe = tgt, t = GetTime() - f.start }
      table.insert(f.kicks, k); table.insert(M.all.kicks, k)
    end
  end
end

local function groupInCombat()
  if UnitAffectingCombat("player") or UnitAffectingCombat("pet") then return true end
  for i = 1, GetNumRaidMembers() do if UnitAffectingCombat("raid" .. i) then return true end end
  for i = 1, GetNumPartyMembers() do if UnitAffectingCombat("party" .. i) then return true end end
end

function M.Total(f, mode)
  local t = 0
  for _, p in pairs(f.players) do t = t + (mode == "heal" and p.heal or p.dmg) end
  return t
end
function M.Dur(f)
  if f.overall then return math.max(1, f.dur + (M.cur and (M.cur.last - M.cur.start) or 0)) end
  return math.max(1, (f.stop or GetTime()) - f.start)
end
function M.Reset() M.fights, M.cur = {}, nil; M.all = { players = {}, deaths = {}, kicks = {}, dur = 0, overall = true } end
-- Overall starts again when you enter a dungeon, raid or battleground (like DPSMate's "reset on entering an instance")
local lastZone
local function zoneCheck()
  local ok, inside, kind = pcall(function() if IsInInstance then return IsInInstance() end end)
  local z = GetRealZoneText and GetRealZoneText() or ""
  if ok and inside and z ~= "" and z ~= lastZone and lastZone ~= nil then M.Reset(); if M.Redraw then M.Redraw() end end
  if z ~= "" then lastZone = z end
end
M.ZoneCheck = zoneCheck

-- the fight's name: the enemy that took the most damage
local function close()
  local f = M.cur
  if not f then return end
  M.cur = nil
  local best, bv = nil, 0
  for n, v in pairs(f.foes) do if v > bv then best, bv = n, v end end
  if not best then return end   -- nothing was hit: not a fight
  local g = OG_GroupFight
  f.stop = (g and not g.on and g.stop and g.stop >= f.start and g.stop >= f.last - QUIET_END) and g.stop or f.last
  M.all.dur = M.all.dur + math.max(1, f.stop - f.start)
  f.name = best
  f.boss = isBoss(best)
  f.lastHit = nil
  table.insert(M.fights, 1, f)
  while table.getn(M.fights) > MAX_FIGHTS do table.remove(M.fights) end
  if M.OnFightEnd then M.OnFightEnd(f) end
end
M.Close = close

-- ---------- listening ----------
local CHANNELS = {
  "CHAT_MSG_COMBAT_SELF_HITS", "CHAT_MSG_SPELL_SELF_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE",
  "CHAT_MSG_SPELL_SELF_BUFF", "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS", "CHAT_MSG_SPELL_DAMAGESHIELDS_ON_SELF",
  "CHAT_MSG_COMBAT_PET_HITS", "CHAT_MSG_SPELL_PET_DAMAGE",
  "CHAT_MSG_COMBAT_PARTY_HITS", "CHAT_MSG_SPELL_PARTY_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_PARTY_DAMAGE",
  "CHAT_MSG_SPELL_PARTY_BUFF", "CHAT_MSG_SPELL_PERIODIC_PARTY_BUFFS",
  -- this server sends other players' heals here, your own party's too (BM 11 Dec: every heal of Dhorian's, a paladin
  -- in Geo's group, came on HOSTILEPLAYER_BUFF). Only group members (or nearby players with the switch on) count.
  "CHAT_MSG_SPELL_HOSTILEPLAYER_BUFF", "CHAT_MSG_SPELL_PERIODIC_HOSTILEPLAYER_BUFFS",
  "CHAT_MSG_COMBAT_FRIENDLYPLAYER_HITS", "CHAT_MSG_SPELL_FRIENDLYPLAYER_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_DAMAGE",
  "CHAT_MSG_SPELL_FRIENDLYPLAYER_BUFF", "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_BUFFS",
  "CHAT_MSG_SPELL_DAMAGESHIELDS_ON_OTHERS", "CHAT_MSG_SPELL_PERIODIC_CREATURE_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_HOSTILEPLAYER_DAMAGE",
  "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE",
  "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_HITS", "CHAT_MSG_SPELL_CREATURE_VS_PARTY_DAMAGE",
  "CHAT_MSG_COMBAT_FRIENDLY_DEATH",
  "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_HITS", "CHAT_MSG_SPELL_CREATURE_VS_CREATURE_DAMAGE",   -- summoned helpers
}
local f = CreateFrame("Frame")
M.frame = f
local EVENTS = {}
for _, e in ipairs(CHANNELS) do table.insert(EVENTS, e) end
for _, e in ipairs({ "PLAYER_ENTERING_WORLD", "PARTY_MEMBERS_CHANGED", "RAID_ROSTER_UPDATE", "UNIT_PET", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
  "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT" }) do table.insert(EVENTS, e) end
for _, e in ipairs(EVENTS) do f:RegisterEvent(e) end
-- which side of each channel's lines is a friendly player (worked out once per channel: HINT)
local function hintOf0(ev)
  if string.find(ev, "FRIENDLYPLAYER", 1, true) or string.find(ev, "PARTY", 1, true) then
    if string.find(ev, "PERIODIC", 1, true) and string.find(ev, "DAMAGE", 1, true) then return "tgt" end
    if string.find(ev, "BUFF", 1, true) then return "both" end
    if string.find(ev, "CREATURE_VS", 1, true) then return "tgt" end
    return "src"
  end
end
local HINT = {}
for _, e in ipairs(CHANNELS) do HINT[e] = hintOf0(e) or false end
local function hintOf(ev)
  local h = HINT[ev]
  if h == nil then h = hintOf0(ev) or false; HINT[ev] = h end
  return h or nil
end
M.HintOf = hintOf   -- tests
f:SetScript("OnEvent", function()
  if HINT[event] ~= nil then M.Line(arg1, hintOf(event))
  elseif string.sub(event, 1, 9) == "CHAT_MSG_" then M.Line(arg1, hintOf(event))
  elseif event == "PLAYER_REGEN_DISABLED" then if not M.cur then newFight() end; if M.OnCombat then M.OnCombat() end
  elseif event == "PLAYER_TARGET_CHANGED" then seen("target")
  elseif event == "UPDATE_MOUSEOVER_UNIT" then seen("mouseover")
  elseif event == "PLAYER_ENTERING_WORLD" then readGroup(); zoneCheck()
  else readGroup() end
end)
local wait = 0
f:SetScript("OnUpdate", function()
  wait = wait - arg1
  if wait > 0 then return end
  wait = 1
  if M.cur and not groupInCombat() and GetTime() - M.cur.last >= QUIET_END then close() end
  if M.OnTick then M.OnTick() end
end)
S.Add("meter", f, EVENTS)
-- off: the group is read again when it comes back on (it may have changed meanwhile)
S.OnSwitch("meter", function(on) if on then readGroup() end end)

-- ---------- chat ----------
local MODES = { dmg = "Damage", heal = "Healing" }
-- 12 Dec (speed): one list and its entries, filled again on each call (use it at once: the next call overwrites it)
local RANKED, RPOOL = {}, {}
local function byValue(x, y) return x.v > y.v end
function M.Ranked(fi, mode)
  local list = RANKED
  local n = 0
  for name, p in pairs(fi.players) do
    local v = mode == "heal" and p.heal or p.dmg
    if v > 0 then
      n = n + 1
      local x = RPOOL[n]; if not x then x = {}; RPOOL[n] = x end
      x.name, x.v, x.p, x.rank = name, v, p, nil
      list[n] = x
    end
  end
  for k = table.getn(list), n + 1, -1 do list[k] = nil end
  table.setn(list, n)
  if n > 1 then table.sort(list, byValue) end
  return list
end
function M.ChatLines(fi, mode, n)
  mode = mode or "dmg"
  local d, total = M.Dur(fi), M.Total(fi, mode)
  local out = { L("OctoGear %s: %s, %s", L(MODES[mode]), fi.overall and L("Overall") or fi.name or L("Current fight"), clock(d)) }
  for i, x in ipairs(M.Ranked(fi, mode)) do
    if i > (n or 5) then break end
    table.insert(out, string.format("%d. %s %s (%s/s, %d%%)", i, x.name, comma(x.v), comma(x.v / d), math.floor(x.v * 100 / math.max(1, total) + 0.5)))
  end
  return out
end
-- where = nil: your own chat window; "group": raid, else party, else your own window; or SAY / PARTY / RAID / GUILD
function M.Post(fi, mode, where)
  fi = fi or M.fights[1]
  if not fi then say(L("No fight yet.")); return end
  if where == "group" then where = GetNumRaidMembers() > 0 and "RAID" or GetNumPartyMembers() > 0 and "PARTY" or nil end
  for _, line in ipairs(M.ChatLines(fi, mode, 5)) do
    if where then SendChatMessage(line, where) else say((string.gsub(line, "^OctoGear ", ""))) end
  end
end

local function db()
  if not OctoGearDB then return {} end
  OctoGearDB.meter = OctoGearDB.meter or {}
  return OctoGearDB.meter
end
M.DB = db
M.view = { mode = "dmg", seg = "cur", who = "all" }   -- who: all (the whole raid or party) | sub (your raid group) | me   -- what the window shows; /og meter chat posts the same

-- /og meter (show or hide the window) · on/off (show by itself in combat) · reset · chat|say|party|raid|guild [heal]
function M.Slash(a)
  local _, _, w1, w2 = string.find(a or "", "^(%S*)%s*(%S*)")
  if w1 == "on" or w1 == "off" then
    db().auto = (w1 == "on")
    say(w1 == "on" and L("Meter shows by itself when you fight in a group.") or L("Meter stays hidden. Type /og meter to show it."))
    return
  end
  if w1 == "reset" then M.Reset(); if M.Redraw then M.Redraw() end; say(L("Meter cleared.")); return end
  local CH = { chat = "me", say = "SAY", party = "PARTY", raid = "RAID", guild = "GUILD", group = "group" }
  local ch = CH[w1] or CH[w2]
  if ch then
    local mode = (w1 == "heal" or w2 == "heal") and "heal" or (M.view.mode == "heal" and "heal" or "dmg")
    local fi = M.view.seg == "all" and M.all or (M.cur or M.fights[1])
    M.Post(fi, mode, ch ~= "me" and ch or nil)
  elseif M.Toggle then M.Toggle() end
end
local oldSlash = SlashCmdList["OCTOGEAR"]
if oldSlash then
  SlashCmdList["OCTOGEAR"] = function(msg)
    local _, _, cmd, rest = string.find(string.lower(msg or ""), "^(%S*)%s*(.-)$")
    if cmd == "meter" then M.Slash(rest) else oldSlash(msg) end
  end
end

-- after a boss: one chat line with your DPS and place
local function myLine(fi)
  local list, d = M.Ranked(fi, "dmg"), M.Dur(fi)
  for i, x in ipairs(list) do
    if x.name == me then return L("%s %s: you %s DPS, #%s of %s.", fi.name, clock(d), comma(x.v / d), i, table.getn(list)) end
  end
end
M.MyLine = myLine
M.OnFightEnd = function(fi)
  if M.OnNewFight then M.OnNewFight(fi) end
  if not fi.boss then return end
  local line = myLine(fi)
  if line then say(line .. " " .. L("/og meter chat for the top 5.")) end
end
