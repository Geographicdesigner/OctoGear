-- OctoGear Macros (O45, O46). The site's macros, run by OctoGear: no SuperMacro paste needed.
--   * Each macro has On/Off per character (Macros tab). Off by default (6.2.2: Mount speed gear too, for new characters).
--   * A macro that is on runs at login (after SuperMacro), out of combat, one per frame. Its code is the site's code
--     byte for byte (MacroData.lua); only the `local VO` / `local VD` lines change, from the Buffs card.
--   * A pasted SuperMacro copy of the same macro is replaced: its named frames stop, its guards are cleared, then
--     OctoGear's copy runs. Turning a macro off stops its frames now; its button works until the next /reload.
--   * buffed(name, unit) is added only when no other add-on has it (SuperMacro has its own).
--   * 6.1.9 (item 5): a card turned Off casts one spell (its "Off casts" pick, default the site's fb): the card's
--     button function (/script GeoCat6()) is replaced by a small one, so the same button works without a /reload.
--     Only after the player turned the card Off (a card never touched leaves a pasted SuperMacro copy alone).
--   * 6.1.9 (item 6): your own extra items on the Buffs card (picked from the usable items in your bags): the cat
--     buttons use one per press on a boss once "Start after" has passed, each once a fight.
--   * O46: after a boss dies, the buffs you used (and when) or missed are kept in the fight (F.mb). 6.1.9 (Geo, 10 Dec):
--     no chat line and no Tip line; they already show in the Timeline and Consumables.
local PREFIX = "|cff9f7aea[OctoGear]|r "
local G = getfenv(0)
local MAC = {}
OG_Mac = MAC
-- Geo 18 Dec: Haki is left out of the release (OctoGear.toc). Its Resto card "Tree: Haki heal" calls OG_HakiHeal(),
-- so the card is there only when Haki is loaded.
if not OG_HakiHeal then
  for _, list in pairs(OG_MACTABS or {}) do
    for i = table.getn(list), 1, -1 do if list[i].k == "mTreeHaki" then table.remove(list, i) end end
  end
  if OG_MACCODE then OG_MACCODE.mTreeHaki = nil end
end

local TRK = { e = "Molten Emberstone", m = "Mighty Rage Potion", j = "Juju Flurry", q = "Potion of Quickness" }
local SHORT = { ["Molten Emberstone"] = "Emberstone", ["Mighty Rage Potion"] = "Mighty Rage", ["Juju Flurry"] = "Juju Flurry",
  ["Potion of Quickness"] = "Quickness" }
local BUFFNAME = { ["Mighty Rage Potion"] = "Mighty Rage", ["Juju Flurry"] = "Juju Flurry", ["Potion of Quickness"] = "Quickness" }
MAC.TRK, MAC.SHORT = TRK, SHORT
-- 6.2.2 (setup page, Lead 15 Dec): both Utility macros start Off for a new character. A character saved before this
-- version that never touched Mount speed gear had it On (the old default): MAC.DB keeps that On for them.
MAC.DEFAULT_ON = {}
MAC.OLD_DEFAULT_ON = { mUtilMount = true }
local VAEL = "Vaelastrasz the Corrupt"

-- ---------- saved settings ----------
local function charKey() return (UnitName("player") or "?") .. " - " .. (GetRealmName() or "?") end
function MAC.DB()
  local db = OctoGearDB
  if type(db) ~= "table" then return nil end
  db.chars = db.chars or {}
  local c = db.chars[charKey()]
  if not c then c = { name = UnitName("player"), realm = GetRealmName() }; db.chars[charKey()] = c end
  local m = c.mac
  if type(m) ~= "table" then m = {}; c.mac = m end
  if type(m.on) ~= "table" then m.on = {} end
  -- 6.2.2: a character saved before this session (OG_Switch.knownChars, from VARIABLES_LOADED) keeps the old defaults
  if not m.oldDef and OG_Switch and OG_Switch.knownChars then
    if OG_Switch.knownChars[charKey()] then
      for k, v in pairs(MAC.OLD_DEFAULT_ON) do if m.on[k] == nil then m.on[k] = v end end
    end
    m.oldDef = true
  end
  if type(m.b) ~= "table" then m.b = { e = true, m = true, j = true, q = true } end
  if m.b.z == nil then m.b.z = true end   -- 19 Dec 21:10: Zandalarian Hero Charm, on like the site's default
  if type(m.vd) ~= "number" then m.vd = 10 end
  -- 20 Dec (Geo): each Buffs card keeps its own switches and "Start after" (Balance 1 s no longer moves the cat card).
  -- First run: both cards start from the old shared values; m.b and m.vd stay for older builds.
  if type(m.bk) ~= "table" then m.bk = {} end
  if type(m.vdk) ~= "table" then m.vdk = {} end
  for _, k in ipairs({ "mCatBuffs", "mBalBuffs" }) do
    if type(m.bk[k]) ~= "table" then local t = {}; for x, v in pairs(m.b) do t[x] = v end; m.bk[k] = t end
    if type(m.vdk[k]) ~= "number" then m.vdk[k] = m.vd end
  end
  -- 20 Dec 15:50 (Data): Tea with Sugar (t) and mana potion (p), Balance card only, on like the site's default
  if m.bk.mBalBuffs.t == nil then m.bk.mBalBuffs.t = true end
  if m.bk.mBalBuffs.p == nil then m.bk.mBalBuffs.p = true end
  return m
end
-- the card whose switches a macro uses: the Vael button uses the cat card's
local function cardOf(k) if k == "mBalBuffs" then return "mBalBuffs" end return "mCatBuffs" end
function MAC.BOf(k) local m = MAC.DB(); if not m then return {} end return m.bk[cardOf(k)] end
function MAC.VdOf(k) local m = MAC.DB(); if not m then return 10 end return tonumber(m.vdk[cardOf(k)]) or 10 end
local function myClass() local _, c = UnitClass("player"); return c end
-- the macros this class has: Druid: every tab; everyone: Utility
function MAC.ForClass(k)
  if not OG_MACTABS then return false end
  for t, list in pairs(OG_MACTABS) do
    if t == "util" or myClass() == "DRUID" then
      for _, c in ipairs(list) do if c.k == k then return true end end
    end
  end
  return false
end
function MAC.IsOn(k)
  local m = MAC.DB(); if not m or not MAC.ForClass(k) then return false end
  if m.on[k] == nil then return MAC.DEFAULT_ON[k] or false end
  return m.on[k] and true or false
end

-- ---------- 6.1.9 (item 5): Off casts one spell ----------
function MAC.Card(k)
  for _, list in pairs(OG_MACTABS or {}) do for _, c in ipairs(list) do if c.k == k then return c end end end
end
-- the function a card's button calls: "/script GeoCat6()" -> "GeoCat6"
function MAC.FnName(c) local _, _, f = string.find((c and c.code) or "", "^/script%s+([%w_]+)%(%)%s*$"); return f end
function MAC.OffSpell(c)
  local m = MAC.DB()
  local v = m and m.fb and m.fb[c.k]
  if v then for _, x in ipairs(c.fbl or {}) do if x == v then return v end end end   -- a pick no longer in the list: default
  return c.fb
end
function MAC.SetOffSpell(k, v) local m = MAC.DB(); if m then m.fb = m.fb or {}; m.fb[k] = v; if MAC.Retune then MAC.Retune(k) end end end
local function linkName(link) local _, _, n = string.find(link or "", "%[(.-)%]"); return n end
-- bag and slot of an item by name, or nil
local function findBag(name)
  for b = 0, 4 do
    for s = 1, (GetContainerNumSlots(b) or 0) do
      if linkName(GetContainerItemLink(b, s)) == name then return b, s end
    end
  end
end
MAC.FindBag = findBag
-- a spell by name, or an item in the bags by name (Stratholme Holy Water)
function MAC.UseOrCast(name)
  if not name then return end
  local b, s = findBag(name)
  if b then UseContainerItem(b, s)
  -- the game reads "(…)" at the end as a rank: "Faerie Fire (Feral)" cast nothing (Geo, 10 Dec). "()" = highest rank
  elseif string.find(name, "%)$") and not string.find(name, "%(Rank") then CastSpellByName(name .. "()")
  else CastSpellByName(name) end
end
MAC.offFn = {}
-- the card's button casts its Off spell from now on (read on every press, so a new pick works at once)
function MAC.OffStub(k)
  local c = MAC.Card(k); local fn = MAC.FnName(c)
  if not c or not fn or not c.fb then return false end
  local f = function() MAC.UseOrCast(MAC.OffSpell(c)) end
  MAC.offFn[k] = f
  G[fn] = f
  return true
end

-- ---------- 6.1.9 (item 6): your own extra items on the Buffs card ----------
-- 19 Dec (Geo): the Balance Buffs card has its own list too (m.xb); the cat card keeps m.x. k = the Buffs card's key.
local function xkey(k) return k == "mBalBuffs" and "xb" or "x" end
function MAC.Extras(k)
  local m = MAC.DB(); if not m then return {} end
  local f = xkey(k)
  if type(m[f]) ~= "table" then m[f] = {} end
  return m[f]
end
function MAC.AddExtra(name, tex, k)
  if not name then return end
  for _, x in ipairs(MAC.Extras(k)) do if x.n == name then return end end
  table.insert(MAC.Extras(k), { n = name, on = true, tex = tex })
end
function MAC.RemoveExtra(name, k)
  local list = MAC.Extras(k)
  for i, x in ipairs(list) do if x.n == name then table.remove(list, i); return end end
end
function MAC.SetExtra(name, on, k) for _, x in ipairs(MAC.Extras(k)) do if x.n == name then x.on = on and true or false end end end
local function isExtra(name)
  for _, k in ipairs({ "mCatBuffs", "mBalBuffs" }) do
    for _, x in ipairs(MAC.Extras(k)) do if x.n == name then return x end end
  end
end
-- items in the bags with a "Use:" line (one entry per name, with the count and icon), not the 4 site buffs
local useTip
function MAC.BagUsable()
  if not useTip then useTip = CreateFrame("GameTooltip", "OGUseTip", UIParent, "GameTooltipTemplate") end
  local out, seen = {}, {}
  local skip = {}
  for _, v in pairs(MAC.TRK or {}) do skip[v] = true end
  for b = 0, 4 do
    for s = 1, (GetContainerNumSlots(b) or 0) do
      local n = linkName(GetContainerItemLink(b, s))
      if n and not skip[n] then
        local tex, count = GetContainerItemInfo(b, s)
        if seen[n] then seen[n].count = seen[n].count + (count or 1)
        else
          useTip:SetOwner(UIParent, "ANCHOR_NONE"); useTip:SetBagItem(b, s)
          local use = false
          for i = 2, (useTip:NumLines() or 0) do
            local fs = getglobal("OGUseTipTextLeft" .. i)
            local t = fs and fs:GetText()
            if t and (string.find(t, "^Use:") or string.find(t, "^Utiliser")) then use = true; break end
          end
          useTip:Hide()
          if use then seen[n] = { n = n, tex = tex, count = count or 1 }; table.insert(out, seen[n]) end
        end
      end
    end
  end
  table.sort(out, function(a, b) return a.n < b.n end)
  return out
end

-- ---------- "Make macro" (O45 round 3, Geo 10 Dec) ----------
-- One click: a normal game macro (not SuperMacro) in the character's own list, with the card's one line, a short
-- name and the card's icon, then on the cursor to drop on the action bar. Never made twice: a macro of that name
-- is reused only when its body is exactly the card's line. Out of combat only.
-- Round 4 (Geo, 10 Dec 00:45, tested in game): the action bar cuts names to about 5 letters, so no "OG" prefix and
-- every name 5 letters or fewer, all different. Shred Opener gets the Ravage icon.
MAC.MACNAME = { mCatBleed = "Bleed", mCatOpen = "Open", mCatNoBleed = "Shred", mCatNBOpen = "Ravag", mCharge = "Charg",
  mCatVael = "Vael", mNefHoly = "Holy", mBearST = "Maul", mBearAoE = "Swipe", mBirdStar = "Moon", mTreeAoE = "Group",
  mTreeOne = "One", mRestoHT = "Touch", mTreeHaki = "Haki", mBirdHurricane = "Hurri",
  mRestoDispel = "Disp" }
-- the names the 10 Dec 00:37 test build used: a macro of that name with the card's line is renamed, not made again
MAC.OLDNAME = { mCatBleed = "OG Bleeds", mCatOpen = "OG Bleeds Open", mCatNoBleed = "OG Shred", mCatNBOpen = "OG Shred Open",
  mCharge = "OG Charge", mCatVael = "OG Vael", mNefHoly = "OG Nef Water", mBearST = "OG Bear", mBearAoE = "OG Bear Pack",
  mBirdStar = "OG Moonkin", mTreeAoE = "OG Tree", mTreeOne = "OG Tree One", mRestoHT = "OG HT" }
MAC.MACICON = { mCatNBOpen = "ability_druid_ravage" }
MAC.MAX_CHAR_MACROS = 18
function MAC.MacroName(c) return MAC.MACNAME[c.k] or string.sub(c.k or "?", 1, 5) end
-- the one icon of a card (the card and its macro show the same one)
-- 6.1.9 (Geo, 10 Dec, in game): a card with an Off spell shows that spell's icon (Bleeds Opener: Prowl), and a new
-- pick changes it; the game's own icon from the spellbook, else the item's, else the card's
local function shortTex(path) local _, _, s = string.find(path or "", "([^\\]+)$"); return s end
function MAC.SpellTex(name)
  if not name or not GetSpellName then return nil end
  local i = 1
  while true do
    local n = GetSpellName(i, "spell")
    if not n then break end
    if n == name then return GetSpellTexture(i, "spell") end
    i = i + 1
  end
  -- 15 Dec (Boomfasa, TurtleMail.lua:659 "Usage: GetContainerItemInfo(index, slot)"): "x and f()" kept only f's first
  -- value, so the slot was always nil. Both are read now, and the game is asked only with two numbers.
  local b, sl
  if MAC.FindBag then b, sl = MAC.FindBag(name) end
  if type(b) == "number" and type(sl) == "number" and GetContainerItemInfo then
    local ok, tex = pcall(GetContainerItemInfo, b, sl)
    if ok then return tex end
  end
end
function MAC.CardIcon(c)
  if c.fb then
    local t = shortTex(MAC.SpellTex(MAC.OffSpell(c)))
    if t then return t end
  end
  if MAC.MACICON[c.k] then return MAC.MACICON[c.k] end
  for _, t in ipairs(c.icons or {}) do if t and t ~= "" then return t end end
end
-- spelled as the game's macro icon list has it: this client keeps a macro icon only when it gets the icon's NAME
-- (the same fix SuperMacro needs here); no match: the name as the data has it
function MAC.IconName(c)
  local want = MAC.CardIcon(c)
  if not want then return "INV_Misc_QuestionMark" end
  local lw = string.lower(want)
  for i = 1, (GetNumMacroIcons and GetNumMacroIcons() or 0) do
    local t = GetMacroIconInfo(i)
    local _, _, short = string.find(t or "", "([^\\]+)$")
    if short and string.lower(short) == lw then return short end
  end
  return want
end
local function say(text) if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. text) end end
local function trimEnd(t) return (string.gsub(t or "", "%s+$", "")) end
-- 6.1.9: the macro's text. A card with an Off spell starts with "#showtooltip <spell>": SuperCleveRoidMacros (and
-- ClassicAPI) then show that spell's icon, hover and cooldown on the action bar; the game itself skips the line.
-- 6.1.9 (Geo, 10 Dec: Faerie Fire (Feral) showed no cooldown on the bar): the game's spell lookup reads "(Feral)" as a
-- rank, for casting and for "#showtooltip" alike (ClassicAPI resolves both through it), so such names get "()" here too
function MAC.SpellArg(n)
  if n and string.find(n, "%)$") and not string.find(n, "%(Rank") then return n .. "()" end
  return n
end
function MAC.Body(c)
  local sp = c.fb and MAC.OffSpell(c)
  if sp then return "#showtooltip " .. MAC.SpellArg(sp) .. "\n" .. c.code end
  return c.code
end
-- the macro called name: 0 = none; same = exactly this card's text; ours = this card's line, with or without an older
-- "#showtooltip" first line (the 10 Dec builds), so it's updated, never made twice
local function ownMacro(name, c)
  local i = GetMacroIndexByName(name)
  if not i or i == 0 then return 0, false end
  local _, _, body = GetMacroInfo(i)
  body = trimEnd(body)
  if body == trimEnd(MAC.Body(c)) then return i, true end
  local code = trimEnd(c.code)
  if body == code then return i, false, true end
  local _, _, rest = string.find(body, "^#showtooltip[^\n]*\n(.*)$")
  if rest and trimEnd(rest) == code then return i, false, true end
  return i, false
end
-- the card's macro, if you made one: its icon and #showtooltip line follow the Off pick (out of combat only)
function MAC.Retune(k)
  local c = MAC.Card(k)
  if not c or not c.code or (UnitAffectingCombat and UnitAffectingCombat("player")) then return end
  local i, same, ours = ownMacro(MAC.MacroName(c), c)
  if i > 0 and not same and ours then EditMacro(i, MAC.MacroName(c), MAC.IconName(c), MAC.Body(c)); return true end
end
function MAC.RetuneAll()
  for _, list in pairs(OG_MACTABS or {}) do for _, c in ipairs(list) do if c.fb then MAC.Retune(c.k) end end end
end
local function pickup(i)
  if CursorHasItem and CursorHasItem() then ClearCursor() end
  PickupMacro(i)
end
-- returns "made" | "picked" | "renamed" | "taken" | "full" | "combat" | "failed"
function MAC.Make(c)
  if not c or not c.code or c.code == "" then return "failed" end
  if UnitAffectingCombat and UnitAffectingCombat("player") then return "combat" end
  local name = MAC.MacroName(c)
  local i, same, ours = ownMacro(name, c)
  if i > 0 and same then pickup(i); return "picked", i end
  if i > 0 and ours then EditMacro(i, name, MAC.IconName(c), MAC.Body(c)); pickup(i); return "picked", i end
  if i > 0 then
    say(OG_L("You already have a different macro called %s. Rename it, then click again.", name))
    return "taken"
  end
  -- the test build's "OG …" macro with this line: renamed and given the new icon, so there is never a second one
  local old = MAC.OLDNAME[c.k]
  local o, osame = 0, false
  if old then
    local oours
    o, osame, oours = ownMacro(old, c)
    osame = osame or oours
  end
  if o > 0 and osame then
    EditMacro(o, name, MAC.IconName(c), MAC.Body(c))
    i = GetMacroIndexByName(name)
    if i and i > 0 then pickup(i); say(OG_L("Renamed the macro %s to %s.", old, name)); return "renamed", i end
  end
  local _, nChar = GetNumMacros()
  if (nChar or 0) >= MAC.MAX_CHAR_MACROS then
    say(OG_L("Your character's macro list is full (%d). Delete one, then click again.", MAC.MAX_CHAR_MACROS))
    return "full"
  end
  i = CreateMacro(name, MAC.IconName(c), MAC.Body(c), nil, 1)
  -- macros are kept in name order: the new one's place is looked up by name
  i = GetMacroIndexByName(name)
  if not i or i == 0 then say(OG_L("The macro couldn't be made: %s", name)); return "failed" end
  pickup(i)
  say(OG_L("Made the macro %s: drop it on your action bar.", name))
  return "made", i
end

-- ---------- buffed(name, unit) for players without SuperMacro ----------
local tip
local function scan(unit, i, debuff)
  if not tip then tip = CreateFrame("GameTooltip", "OGMacTip", UIParent, "GameTooltipTemplate") end
  tip:SetOwner(UIParent, "ANCHOR_NONE")
  if debuff then tip:SetUnitDebuff(unit, i) else tip:SetUnitBuff(unit, i) end
  local fs = getglobal("OGMacTipTextLeft1")
  local t = fs and fs:GetText()
  tip:Hide()
  return t
end
function OG_Buffed(name, unit)
  unit = unit or "player"
  local want = string.lower(name or "")
  for i = 1, 32 do
    local t = scan(unit, i)
    if not t then break end
    if string.find(string.lower(t), want, 1, true) then return "buff", i, t end
  end
  for i = 1, 64 do
    local t = scan(unit, i, true)
    if not t then break end
    if string.find(string.lower(t), want, 1, true) then return "debuff", i, t end
  end
end
local function ensureBuffed() if type(G.buffed) ~= "function" then G.buffed = OG_Buffed end end

-- ---------- code ----------
local function voLine(k)
  local b = MAC.BOf(k)
  local parts = {}
  for _, x in ipairs({ "e", "t", "z", "j", "q", "m", "p" }) do
    if x == "p" then
      if k == "mBalBuffs" then table.insert(parts, "p = " .. (b.p and "true" or "false")) end   -- Balance only
    elseif x == "z" then
      if k == "mBalBuffs" then table.insert(parts, "z = " .. (b.z and "true" or "false")) end   -- Balance only
    elseif x == "t" then
      if k == "mCatVael" then table.insert(parts, "t = true") end   -- Tiger's Fury: always on (Geo, 9 Dec)
      if k == "mBalBuffs" then table.insert(parts, "t = " .. (b.t and "true" or "false")) end   -- Balance: Tea with Sugar
    else table.insert(parts, x .. " = " .. (b[x] and "true" or "false")) end
  end
  return "local VO = {" .. table.concat(parts, ", ") .. "}", "local VD = " .. math.floor(MAC.VdOf(k))
end
-- the Buffs cards (passive, no button) and the function each defines: cat (6.1.9) and Balance (Data, 18 Dec)
MAC.BUFFCARDS = { mCatBuffs = "GeoBuffs", mBalBuffs = "GeoBalBuffs" }
function MAC.Code(k)
  local code = OG_MACCODE and OG_MACCODE[k]
  if not code then return nil end
  if MAC.BUFFCARDS[k] or k == "mCatVael" then
    local vo, vd = voLine(k)
    code = string.gsub(code, "\nlocal VO = {[^\n]*}\n", "\n" .. vo .. "\n", 1)
    code = string.gsub(code, "^local VO = {[^\n]*}\n", vo .. "\n", 1)
    code = string.gsub(code, "\nlocal VD = %d+\n", "\n" .. vd .. "\n", 1)
    code = string.gsub(code, "^local VD = %d+\n", vd .. "\n", 1)
  end
  return code
end
-- stop the frames a copy of this macro left (OctoGear's own or a pasted SuperMacro one) and clear its guards
function MAC.Stop(k)
  for _, g in ipairs((OG_MACGUARD and OG_MACGUARD[k]) or {}) do
    local f = G[g]
    if type(f) == "table" and not f.SetScript then
      -- 6.1.9: a plain state table (Holy Water's GHW) read every frame by an unnamed frame we can't reach: emptied,
      -- not removed, so that frame goes idle instead of an error every frame; a new run reuses it
      for key in pairs(f) do f[key] = nil end
    else
      if type(f) == "table" then
        if f.UnregisterAllEvents then f:UnregisterAllEvents() end
        f:SetScript("OnEvent", nil); f:SetScript("OnUpdate", nil)
      end
      G[g] = nil
    end
  end
end
MAC.err, MAC.ran = {}, {}
function MAC.Run(k)
  local code = MAC.Code(k); if not code then return false end
  ensureBuffed()
  MAC.Stop(k)
  local fn, err = loadstring(code, "OctoGear " .. k)
  if fn then
    local ok, e = pcall(fn)
    if ok then MAC.ran[k] = true; MAC.err[k] = nil; MAC.WrapExtras(k); MAC.WrapBuffs(k); return true end
    err = e
  end
  MAC.err[k] = err
  if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. OG_L("A macro couldn't load: %s", MAC.Title(k))) end
  return false
end
-- the buttons that use a Buffs card: each press first uses one extra item when it's time (item 6)
-- 19 Dec (Geo): the Balance Moonkin button (mBirdStar, the one that runs GeoBalBuffs) uses the Balance card's own items
MAC.EXTRA_CARDS = { mCatBleed = "mCatBuffs", mCatOpen = "mCatBuffs", mCatNoBleed = "mCatBuffs", mCatNBOpen = "mCatBuffs",
  mBirdStar = "mBalBuffs" }
local wrapped = {}
function MAC.WrapExtras(k)
  if not MAC.EXTRA_CARDS[k] then return end
  local fn = MAC.FnName(MAC.Card(k)); if not fn then return end
  local orig = G[fn]
  if type(orig) ~= "function" or orig == wrapped[fn] then return end
  local bk = MAC.EXTRA_CARDS[k]
  local w = function(a1, a2, a3) MAC.UseExtra(bk); return orig(a1, a2, a3) end
  wrapped[fn] = w
  G[fn] = w
end
-- 6.1.9 (Geo, 10 Dec): buffs only in dungeons and raids, never in the open world. The site's GeoBuffs is wrapped (its
-- code stays byte for byte): outside an instance it does nothing.
function MAC.InDungeon() return OG_InstNow and OG_InstNow() ~= nil or false end
local wrappedBuffs = {}
function MAC.WrapBuffs(k)
  local fn = MAC.BUFFCARDS[k]; if not fn then return end
  local orig = G[fn]
  if type(orig) ~= "function" or orig == wrappedBuffs[fn] then return end
  local w = function(a1, a2, a3) if not MAC.InDungeon() then return end; return orig(a1, a2, a3) end
  wrappedBuffs[fn] = w
  G[fn] = w
end
function MAC.Title(k)
  local T = OG_MACTEXT and (OG_MACTEXT[OG_Lang and OG_Lang() or "en"] or OG_MACTEXT.en) or {}
  return T[k] or (OG_MACTEXT and OG_MACTEXT.en and OG_MACTEXT.en[k]) or k
end

-- ---------- runner: one macro per frame, never in combat ----------
local queue, ready = {}, false
local runner = CreateFrame("Frame")
local function queued(k) for _, x in ipairs(queue) do if x == k then return true end end end
function MAC.Queue(k) if not queued(k) then table.insert(queue, k) end; runner:Show() end
function MAC.QueueAll()
  if not OG_MACCODE then return end
  local keys = {}
  for k in pairs(OG_MACCODE) do table.insert(keys, k) end
  table.sort(keys)
  local m = MAC.DB()
  for _, k in ipairs(keys) do
    if MAC.IsOn(k) then MAC.Queue(k)
    elseif m and m.on[k] == false and MAC.ForClass(k) then MAC.Queue("off:" .. k) end
  end
end
function MAC.Set(k, on)
  local m = MAC.DB(); if not m then return end
  m.on[k] = on and true or false
  if on then MAC.Queue(k) else MAC.Stop(k); MAC.ran[k] = nil; MAC.OffStub(k) end
end
-- Buffs card: a switch or the start time changed: the macros that read them run again
function MAC.SetBuff(x, on, k) local m = MAC.DB(); if m then MAC.BOf(k)[x] = on and true or false; MAC.Rerun() end end
function MAC.SetDelay(s, k) local m = MAC.DB(); if m then m.vdk[cardOf(k)] = math.max(0, math.min(60, math.floor(tonumber(s) or 10))); MAC.Rerun() end end
function MAC.Rerun()
  for _, k in ipairs({ "mCatBuffs", "mBalBuffs", "mCatVael" }) do if MAC.IsOn(k) then MAC.Queue(k) end end
end
-- true when this queued key's button function isn't there yet ("off:k": the Off stub's function)
function MAC.Missing(q)
  local k = string.sub(q, 1, 4) == "off:" and string.sub(q, 5) or q
  local fn = MAC.FnName(MAC.Card(k)) or MAC.BUFFCARDS[k]
  return fn ~= nil and type(G[fn]) ~= "function"
end
local wait = 0
runner:Hide()
runner:SetScript("OnUpdate", function()
  if not ready then
    wait = wait - (arg1 or 0)
    if wait > 0 then return end
    ready = true
  end
  local k
  if UnitAffectingCombat and UnitAffectingCombat("player") then
    -- 19 Dec (Geo): logged in mid-fight, the buttons said "attempt to call global 'GeoCat6' (a nil value)" until the
    -- fight ended. In combat, a macro whose button function doesn't exist yet still loads (one per frame); the rest wait.
    for i, q in ipairs(queue) do
      if MAC.Missing(q) then k = table.remove(queue, i); break end
    end
    if not k then return end
  else
    k = table.remove(queue, 1)
  end
  if k and string.sub(k, 1, 4) == "off:" then MAC.OffStub(string.sub(k, 5))
  elseif k then MAC.Run(k) end
  if not queue[1] then this:Hide() end
end)

-- ---------- O46: the buffs you used on a boss ----------
local T0, used, pre, dead = nil, {}, {}, {}
local function trackedName(n)
  for _, v in pairs(TRK) do if v == n then return true end end
  return isExtra(n) and true or false
end
local function noteUse(name)
  if not name or not trackedName(name) then return end
  if T0 then if not used[name] then used[name] = math.floor(GetTime() - T0 + 0.5) end
  else pre[name] = GetTime() end
end
local origUse = UseContainerItem
UseContainerItem = function(bag, slot, a3, a4)
  noteUse(linkName(GetContainerItemLink and GetContainerItemLink(bag, slot)))
  return origUse(bag, slot, a3, a4)
end
local origInv = UseInventoryItem
UseInventoryItem = function(slot, a2)
  noteUse(linkName(GetInventoryItemLink and GetInventoryItemLink("player", slot)))
  return origInv(slot, a2)
end
-- one extra item per press, on a boss, once "Start after" has passed, each once a fight, when its cooldown is ready
-- 6.1.9 (Geo, 10 Dec): an extra is used only when its buff isn't on you, nor a buff it doesn't stack with (the site's
-- consumables rules: one item of a "one only" card, the Juju Power / Elixir of Giants kind of pairs). Still at most
-- once a fight. The buff's name where it isn't the item's name:
MAC.XBUFF = { ["R.O.I.D.S."] = "Rage of Ages", ["Ground Scorpok Assay"] = "Strike of the Scorpok",
  ["Elixir of Giants"] = "Elixir of the Giants" }
function MAC.BuffOn(item)
  local B = G.buffed
  if type(B) ~= "function" or not item then return false end
  return B(MAC.XBUFF[item] or item) and true or false
end
-- true when this item's buff, or one it doesn't stack with, is on you
function MAC.Blocked(item)
  if MAC.BuffOn(item) then return true end
  local U = OG_UI
  for _, r in ipairs((U and U.ConsRivals and U.ConsRivals(item)) or {}) do if MAC.BuffOn(r) then return true end end
  return false
end
local onAtPull = {}   -- extras whose buff was on at the pull (20 Dec)
function MAC.UseExtra(k)
  k = k or "mCatBuffs"
  local m = MAC.DB(); if not m or not T0 or not MAC.IsOn(k) then return end
  if not (UnitExists and UnitExists("target")) or UnitClassification("target") ~= "worldboss" then return end
  if OG_IsDummy and OG_IsDummy(UnitName("target")) then return end
  if not MAC.InDungeon() then return end   -- dungeons and raids only (Geo, 10 Dec)
  if GetTime() - T0 < MAC.VdOf(k) then return end
  for _, x in ipairs(MAC.Extras(k)) do
    if x.on and (not used[x.n] or onAtPull[x.n]) and not MAC.Blocked(x.n) then
      local b, s = findBag(x.n)
      if b then
        local start = GetContainerItemCooldown and GetContainerItemCooldown(b, s)
        if not start or start == 0 then if onAtPull[x.n] then onAtPull[x.n] = nil; used[x.n] = nil end; UseContainerItem(b, s); return x.n end
      end
    end
  end
end
local function owned(name)
  for b = 0, 4 do
    for s = 1, (GetContainerNumSlots(b) or 0) do
      if linkName(GetContainerItemLink(b, s)) == name then return true end
    end
  end
  for s = 13, 14 do if linkName(GetInventoryItemLink("player", s)) == name then return true end end
end
MAC.Owned = owned
-- the list for one fight: { { n = "Emberstone", t = 12 }, { n = "Juju Flurry", miss = 1 } }; t = -1 is before the pull
function MAC.BuffList(boss)
  local m = MAC.DB(); if not m then return nil end
  if myClass() ~= "DRUID" then return nil end
  if not (MAC.IsOn("mCatBuffs") or (boss == VAEL and MAC.IsOn("mCatVael"))) then return nil end
  local out = {}
  local cb = MAC.BOf("mCatBuffs")
  local function add(x)
    local name = TRK[x]
    if used[name] then table.insert(out, { n = SHORT[name], t = used[name] }); return true end
  end
  local function miss(x)
    local name = TRK[x]
    if cb[x] and owned(name) then table.insert(out, { n = SHORT[name], miss = 1 }) end
  end
  if cb.e and not add("e") then miss("e") end
  -- one potion per fight: Mighty Rage first, Quickness if Mighty Rage is missing
  local pm = add("m")
  local pq = add("q")
  if not pm and not pq then
    if cb.m and owned(TRK.m) then miss("m") elseif cb.q then miss("q") end
  end
  if cb.j and not add("j") then miss("j") end
  for _, x in ipairs(MAC.Extras()) do
    if used[x.n] then table.insert(out, { n = x.n, t = used[x.n] })
    elseif x.on and owned(x.n) then table.insert(out, { n = x.n, miss = 1 }) end
  end
  if not out[1] then return nil end
  return out
end
function MAC.LineParts(list, green, red, grey)
  local p = {}
  for _, x in ipairs(list or {}) do
    if x.miss then table.insert(p, "|cff" .. red .. OG_L("%s missed", OG_L(x.n)) .. "|r")
    elseif x.t and x.t < 0 then table.insert(p, "|cff" .. green .. OG_L("%s pre-pull", OG_L(x.n)) .. "|r")
    else table.insert(p, "|cff" .. green .. OG_L("%s %d s", OG_L(x.n), x.t or 0) .. "|r") end
  end
  return table.concat(p, "|cff" .. grey .. " · |r")
end
-- Fights.lua calls this for every kept fight, before it's saved
function OG_FightDone(F)
  if not F or not F.boss or not F.name then return end
  local d = dead[F.name]
  if not d or not F.dur or GetTime() - d > F.dur + 10 then return end   -- a wipe: nothing
  local list = MAC.BuffList(F.name)
  if not list then return end
  F.mb = list   -- kept with the fight; 6.1.9 (Geo, 10 Dec): no chat line and no Tip line any more
end

-- ---------- events ----------
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("CHAT_MSG_COMBAT_HOSTILE_DEATH")
local started = false
ev:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then
    if started then return end
    started = true
    wait = 2   -- after SuperMacro has run its own copies at login
    MAC.QueueAll()
    MAC.RetuneAll()   -- 6.1.9: macros made before get the #showtooltip line and the Off spell's icon
  elseif event == "PLAYER_REGEN_DISABLED" then
    T0, used, dead, onAtPull = GetTime(), {}, {}, {}   -- only a boss that dies in this pull counts
    for name, at in pairs(pre) do if GetTime() - at <= 120 then used[name] = -1 end end
    pre = {}
    local B = G.buffed
    if type(B) == "function" then
      for name, buff in pairs(BUFFNAME) do if not used[name] and B(buff) then used[name] = -1 end end
      -- an extra whose buff is already on at the pull counts as used before the pull (the fight's list shows it so).
      -- 20 Dec (K10 log): it may still be used once if the buff fades during the fight (Firewater faded 45 s into a boss)
      for _, k in ipairs({ "mCatBuffs", "mBalBuffs" }) do
        for _, x in ipairs(MAC.Extras(k)) do if not used[x.n] and MAC.BuffOn(x.n) then used[x.n] = -1; onAtPull[x.n] = true end end
      end
    end
  elseif event == "PLAYER_REGEN_ENABLED" then
    -- Fights.lua ends the fight on this same event; keep the uses a moment so OG_FightDone still sees them
    T0 = nil
  elseif event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
    local _, _, who = string.find(arg1 or "", "^(.+) dies%.$")
    if who then dead[who] = GetTime() end
  end
end)
-- tests
function MAC._Reset() T0, used, pre, dead, queue, ready, wait, started = nil, {}, {}, {}, {}, false, 0, false end
function MAC._State() return { T0 = T0, used = used, pre = pre, dead = dead, queue = queue } end
