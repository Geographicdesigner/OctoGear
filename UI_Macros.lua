-- OctoGear Macros tab (O45). The site's macros for the spec picked in the header, then "Set up once".
-- Round 2 (Geo, 9 Dec 23:30): compact cards, 3 a row (362 px, 84 tall): the first icon · name (boss names in boss
-- orange) · On/Off, then the one-line macro in a copy box (click, then Ctrl+C). The short line and the full
-- description are in the hover. Druid: the spec's cards; Cat also gets the Buffs card. Every class: Mount speed gear.
-- Round 3 (Geo, 10 Dec): sub-tabs like the site's Macros page (Macros · Bosses · Utility, the last one remembered);
-- the copy box is replaced by "Make macro" (a normal game macro on the cursor, Macros.lua MAC.Make).
-- 6.1.9 (Geo, 10 Dec): item 5: a card with an Off spell (the site's fb) shows "OFF CASTS [spell]" in its bottom row
-- (the short line moves to the hover). Item 6 (B3): the Buffs card is one card wide; each buff is a 36 px icon that
-- is its own switch (colour + purple frame = On, grey = Off), and "+" adds your own items from your bags.
local U = OG_UI
local MAC = OG_Mac
-- the window didn't load (6.1.7 item 18): no tab, and no second error
if not (U and U.AddTab and MAC) then return end
local P = {}
local CW, GAP, CH, VG = 362, 16, 84, 12
local PAD = 10
local ICON = 28
U.MAC_LAYOUT = { CW = CW, GAP = GAP, CH = CH, VG = VG, BUFFS_H = 104, MOUNT_H = 52, SEC = 28 }
local BPAD, BI, BGAP, BPER = 12, 36, 10, 7   -- Buffs card: padding, icon size, gap, icons a row
-- the Buffs card's height for n icons (the 4 site buffs + extras + "+")
function U.BuffsH(n) return BPAD + 28 + 16 + math.ceil(n / BPER) * BI + (math.ceil(n / BPER) - 1) * BGAP + BPAD end

local function T(k)
  local L = OG_MACTEXT and (OG_MACTEXT[OG_Lang and OG_Lang() or "en"] or OG_MACTEXT.en) or {}
  local E = OG_MACTEXT and OG_MACTEXT.en or {}
  local v = L[k]; if v == nil then v = E[k] end
  return v
end
local function myClass() local _, c = UnitClass("player"); return c end
local function tex(name) return name and name ~= "" and ("Interface\\Icons\\" .. name) or nil end
-- GetItemInfo's 9th value: the item's icon (Lua 5.0 has no select)
local function select9(a, b, c, d, e, f, g, h, i) return i end
local function isPassive(k) for _, x in ipairs(OG_MACPASSIVE or {}) do if x == k then return true end end end
local function join(a, b)
  if a and a ~= "" and b and b ~= "" then return a .. "\n" .. b end
  return (a and a ~= "" and a) or b or ""
end

local function onOff(parent, get, set)
  local off = U.Chip(parent, OG_L("Off"), function() if U.InCombat() then return end set(false); U.RefreshMacros() end)
  local on = U.Chip(parent, OG_L("On"), function() if U.InCombat() then return end set(true); U.RefreshMacros() end)
  on:SetPoint("RIGHT", off, "LEFT", -6, 0)
  return { on = on, off = off, get = get, Paint = function(self) local v = self.get(); self.on:SetPicked(v); self.off:SetPicked(not v) end }
end
-- the head row every card has: icon · name · On/Off
local function head(f, w, get, set)
  f.icon = U.Icon(f, ICON); f.icon:SetPoint("TOPLEFT", PAD, -PAD); f.icon:EnableMouse(false)
  f.sw = onOff(f, get, set)
  f.sw.off:SetPoint("TOPRIGHT", -PAD, -PAD)
  f.title = U.Text(f, "sc", 17, U.C.fg); f.title:SetPoint("LEFT", f.icon, "RIGHT", 8, 0)
  f.titleW = w - 2 * PAD - ICON - 8 - 8 - 86   -- room left of the On/Off chips
end

-- one macro card: icon · name · On/Off, then the short line and "Make macro" (a passive card has neither)
local function newCard(page)
  local f = CreateFrame("Frame", nil, page); f:SetWidth(CW); f:SetHeight(CH)
  U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  U.TipOn(f)
  head(f, CW, function() return f.k and MAC.IsOn(f.k) end, function(v) if f.k then MAC.Set(f.k, v) end end)
  f.make = U.Button(f, "small", OG_L("Make macro"), function()
    if not f.c then return end
    MAC.Make(f.c)
  end)
  f.make:SetPoint("BOTTOMRIGHT", -PAD, PAD)
  f.desc = U.Text(f, "sans", 12.5, U.C.muted); f.desc:SetPoint("LEFT", f, "BOTTOMLEFT", PAD, PAD + 12)
  -- item 5: OFF CASTS [spell ▾]
  f.offLbl = U.Text(f, "sansB", 12, U.C.muted); f.offLbl:SetPoint("LEFT", f, "BOTTOMLEFT", PAD, PAD + 12)
  f.offSel = U.Button(f, "smallgrey", "", function()
    if not f.c or U.InCombat() then return end
    local items = {}
    local cur = MAC.OffSpell(f.c)
    for _, v in ipairs(f.c.fbl or { f.c.fb }) do table.insert(items, { OG_L(v), v, on = (v == cur) }) end
    U.Menu(f.offSel, items, function(v) MAC.SetOffSpell(f.k, v); U.RefreshMacros() end)
  end, true)
  f.offSel:SetPoint("LEFT", f.offLbl, "RIGHT", 8, 0)
  function f:Fill(c, passive)
    self.k, self.c = c.k, c
    local t = MAC.CardIcon(c)   -- the card's one icon, the same as its macro's (Shred Opener: Ravage)
    if t and t ~= "" then self.icon:SetIcon(tex(t)); self.icon:Show() else self.icon:Hide() end
    local title = T(c.k) or c.k
    self.title:SetTextColor(U.hex(c.boss and U.C.boss or U.C.fg))
    U.FitName(self.title, title, self.titleW)
    self.tipT = { title, join(T(c.k .. "S"), T(c.k .. "D")) }
    if passive then self.make:Hide(); self.desc:Hide(); self.offLbl:Hide(); self.offSel:Hide(); self:SetHeight(U.MAC_LAYOUT.MOUNT_H)
    else
      self.make.tip = OG_L("Make macro")
      self.make.tipLine = OG_L("Makes the macro %s (%s) and puts it on your cursor. Drop it on your action bar.", MAC.MacroName(c), c.code or "")
      self.make:SetOff(U.InCombat(), OG_L("Not in combat"))
      self.make:Show()
      if c.fb then
        self.desc:Hide()
        self.offLbl:SetText(OG_Upper(OG_L("Off casts"))); self.offLbl:Show()
        local spell = OG_L(MAC.OffSpell(c) or c.fb)
        self.offSel:SetLabel(spell)
        -- a long spell name never pushes into "Make macro": the button stops at the room left, its name cut
        local room = CW - 2 * PAD - U.LabelW(self.offLbl, self.offLbl:GetText() or "") - 8 - self.make:GetWidth() - 10
        if self.offSel:GetWidth() > room then
          self.offSel:SetWidth(room)
          U.FitName(self.offSel.fs, spell, room - 2 * self.offSel.kind.pad - 13)
        end
        self.offSel.tip = OG_L("Off casts")
        self.offSel.tipLine = OG_L("When this card is Off, its button casts this spell.")
        self.offSel:SetOff(U.InCombat(), OG_L("Not in combat"))
        self.offSel:Show()
      else
        self.offLbl:Hide(); self.offSel:Hide()
        U.FitText(self.desc, T(c.k .. "S") or "", CW - 2 * PAD - self.make:GetWidth() - 10)
        self.desc:Show()
      end
      self:SetHeight(CH)
    end
    self.sw:Paint()
    self:Show()
  end
  return f
end

-- the Buffs card (6.1.9, B3): Buffs · START AFTER [10] s · On/Off, then one icon per buff; the icon is its own switch
local BUFFS = { { "e", "Molten Emberstone", "Emberstone", "inv_misc_gem_ruby_01" }, { "m", "Mighty Rage Potion", "Mighty Rage", "inv_potion_41" },
  { "z", "Zandalarian Hero Charm", "Hero Charm", nil, 19950 }, { "j", "Juju Flurry", "Juju Flurry", "inv_misc_monsterscales_17" }, { "q", "Potion of Quickness", "Quickness", "inv_potion_08" },
  { "t", "Tea with Sugar", "Tea with Sugar", nil, 15723 }, { "p", "Major Mana Potion", "Mana potion", nil, 13444 } }
U.MAC_BUFFS = BUFFS
-- what each site buff does (the hover's grey line)
local BUFFDO = { e = "Used before the first Rip.", m = "Mighty Rage or Quickness: one potion per fight.",
  j = "Used at the start of the fight.", q = "Mighty Rage or Quickness: one potion per fight." }
-- Balance Buffs (Data, 18 Dec): Juju when its buff isn't on you, Quickness once per fight
-- 19 Dec (Geo): Balance gets "+" too, like the cat card: its own items, used by the Moonkin button
-- 19 Dec 21:10 (Data): Zandalarian Hero Charm (z), Balance only: once at the boss pull from trinket slot 13 or 14
local BALDO = { z = "Used once at the boss pull, if it's worn and ready.", j = "Used when its buff isn't on you.", q = "Used once per fight.",
  t = "Under 30% mana, when Innervate is not up or ready.", p = "Under 30% mana, after Tea: Major, then Superior Mana Potion." }
local function isBuffs(k) return MAC.BUFFCARDS[k] and true or false end
-- the buffs one Buffs card shows: the cat card all four, the Balance card the ones its macro tracks
local function buffsFor(k)
  if k == "mCatBuffs" then
    local out = {}
    for _, b in ipairs(BUFFS) do if b[1] ~= "z" and b[1] ~= "t" and b[1] ~= "p" then table.insert(out, b) end end   -- Hero Charm, Tea, mana potion: Balance only
    return out
  end
  local want, out = {}, {}
  for _, t in ipairs((OG_MACTRK and OG_MACTRK[k]) or {}) do want[t[1]] = true end
  for _, b in ipairs(BUFFS) do if want[b[1]] then table.insert(out, b) end end
  return out
end
U.BuffsFor = buffsFor
-- how many icons a Buffs card shows (its buffs, your own items and "+")
local function buffsCount(k)
  return table.getn(buffsFor(k)) + table.getn(MAC.Extras(k)) + 1
end
local function newToggle(f)
  local t = CreateFrame("Button", nil, f); t:SetWidth(BI); t:SetHeight(BI)
  t.frameBox = U.Box(t, { r = 6, fill = U.C.panel, line = U.C.epic })
  t.tex = t:CreateTexture(nil, "ARTWORK"); t.tex:SetPoint("TOPLEFT", 2, -2); t.tex:SetPoint("BOTTOMRIGHT", -2, 2)
  t.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
  t.ring = U.Rect(t, "OVERLAY", U.C.fg, 0.12); t.ring:SetAllPoints(t); t.ring:Hide()
  t.cnt = U.Text(t, "monoM", 11, U.C.pvp, "OVERLAY"); t.cnt:SetPoint("BOTTOMRIGHT", -3, 3)
  t.plus = U.Text(t, "sans", 20, U.C.muted, "OVERLAY"); t.plus:SetPoint("CENTER", 0, 1); t.plus:SetText("+"); t.plus:Hide()
  if t.RegisterForClicks then t:RegisterForClicks("LeftButtonUp", "RightButtonUp") end
  t:SetScript("OnEnter", function() this.ring:Show(); if this.tipT then U.TipRows(this, this.tipT) end end)
  t:SetScript("OnLeave", function() this.ring:Hide(); GameTooltip:Hide() end)
  t:SetScript("OnClick", function() if this.click then this.click(arg1) end end)
  -- on: colour + purple frame; off: grey and dark, plain frame
  function t:Paint(on)
    self.frameBox:SetLine(on and U.C.epic or U.C.line)
    if self.tex.SetDesaturated then self.tex:SetDesaturated(not on) end
    self.tex:SetVertexColor(on and 1 or 0.55, on and 1 or 0.55, on and 1 or 0.55)
  end
  return t
end
local function buffsCard(page)
  local f = CreateFrame("Frame", nil, page); f:SetWidth(CW); f:SetHeight(U.MAC_LAYOUT.BUFFS_H)
  U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  f.key = "mCatBuffs"
  f.sw = onOff(f, function() return MAC.IsOn(f.key) end, function(v) MAC.Set(f.key, v) end)
  f.sw.off:SetPoint("TOPRIGHT", -BPAD, -BPAD)
  f.title = U.Text(f, "sc", 17, U.C.fg); f.title:SetPoint("LEFT", f, "TOPLEFT", BPAD, -(BPAD + 14))
  local hov = CreateFrame("Frame", nil, f); hov:SetPoint("TOPLEFT", f.title, "TOPLEFT", 0, 4); hov:SetPoint("BOTTOMRIGHT", f.title, "BOTTOMRIGHT", 0, -4)
  U.TipOn(hov); f.hov = hov
  f.startLbl = U.Text(f, "sansB", 12, U.C.muted); f.startLbl:SetPoint("LEFT", f.title, "RIGHT", 14, 0)
  local nb = CreateFrame("Frame", nil, f); nb:SetWidth(36); nb:SetHeight(24)
  U.Box(nb, { r = 6, fill = U.C.bg, line = U.C.line })
  nb:SetPoint("LEFT", f.startLbl, "RIGHT", 8, 0)
  f.sec = U.Text(f, "sans", 12.5, U.C.muted); f.sec:SetPoint("LEFT", nb, "RIGHT", 6, 0)
  local e = CreateFrame("EditBox", nil, nb)
  e:SetPoint("TOPLEFT", 4, 0); e:SetPoint("BOTTOMRIGHT", -4, 0)
  e:SetAutoFocus(false); e:SetNumeric(true); e:SetMaxLetters(2); e:SetJustifyH("CENTER")
  U.SetFont(e, "monoM", 13); e:SetTextColor(U.hex(U.C.fg))
  -- EditBox:HasFocus is newer than 1.12: kept here
  -- 22 Dec (Geo: the cat card followed the Balance card's "Start after"): the cat and Balance pages share this one card
  -- frame. The box now saves to the card it was opened on (e.k), even if the page changed before Enter or a click away.
  e:SetScript("OnEditFocusGained", function() this.focus = true; this.k = f.key; this:HighlightText() end)
  e:SetScript("OnEditFocusLost", function()
    if this.skip then return end
    this.focus = nil
    local k = this.k or f.key; this.k = nil
    if not U.InCombat() then MAC.SetDelay(this:GetText(), k) end
    U.RefreshMacros()
  end)
  e:SetScript("OnEnterPressed", function() this:ClearFocus() end)
  e:SetScript("OnEscapePressed", function() this.focus = nil; this:ClearFocus() end)
  f.delay = e
  f.icons = {}
  local function iconAt(i) local t = f.icons[i]; if not t then t = newToggle(f); f.icons[i] = t end; return t end
  -- the "+" menu: the usable items in your bags, with how many you carry
  local function addMenu(anchor, k)
    if U.InCombat() then return end
    -- 6.1.9 (Geo, 10 Dec): only damage buffs for your spec that you carry (no teleports, healing potions or food)
    -- 19 Dec: the card's own spec (Balance card: Balance items), whatever spec the page shows
    local dmg = U.ConsDamage and U.ConsDamage(k == "mBalBuffs" and "bal" or "cat") or {}
    local items = {}
    for _, x in ipairs(MAC.BagUsable()) do
      local d = dmg[x.n]
      if d then table.insert(items, { x.n, x, r = (d.best and (OG_L("Best") .. " · ") or "") .. x.count, v = d.v }) end
    end
    table.sort(items, function(a, b) return a.v > b.v end)
    if not items[1] then items = { { OG_L("No damage buffs in your bags"), nil, true } } end
    U.Menu(anchor, items, function(x) if x then MAC.AddExtra(x.n, x.tex, k); MAC.Rerun(); U.RefreshMacros() end end, { w = 250 })
  end
  function f:Fill(c)
    self.key = (c and c.k) or "mCatBuffs"
    local cat = self.key == "mCatBuffs"
    local title = T(self.key) or OG_L("Buffs")
    self.title:SetText(OG_L("Buffs"))
    -- 6.1.9 (Help chat text #8): buffs fire only on dungeon and raid bosses
    self.hov.tipT = { title, join(OG_L("Buffs fire on dungeon and raid bosses only."), T("mTrkP")) }
    for _, t in ipairs(self.icons) do t:Hide() end
    local m = MAC.DB() or { b = {} }
    local combat = U.InCombat()
    local list = {}
    local key = self.key
    for _, b in ipairs(buffsFor(self.key)) do
      local x = b[1]
      table.insert(list, { name = b[2], short = b[3], tex = (U.ItemIcon and U.ItemIcon(b[2])) or tex(b[4]) or (b[5] and GetItemInfo and select9(GetItemInfo(b[5]))) or tex("INV_Misc_QuestionMark"), on = MAC.BOf(self.key)[x] and true or false,
        does = OG_L((cat and BUFFDO or BALDO)[x]), set = function(v) MAC.SetBuff(x, v, key) end })
    end
    local d = math.floor(MAC.VdOf(self.key))
    for _, x in ipairs(MAC.Extras(key)) do
      local n = x.n
      table.insert(list, { name = n, extra = true, tex = (U.ItemIcon and U.ItemIcon(n)) or (x.tex ~= "" and x.tex) or tex("INV_Misc_QuestionMark"),
        on = x.on, does = OG_L("Your own item: used on a dungeon or raid boss after %d s, only when its buff isn't on you.", d),
        set = function(v) MAC.SetExtra(n, v, key); MAC.Rerun() end })
    end
    for i, it in ipairs(list) do
      local t = iconAt(i)
      t.plus:Hide(); t.tex:Show(); t.tex:SetTexture(it.tex)
      t:Paint(it.on)
      t.cnt:SetText((MAC.Owned and not MAC.Owned(it.name)) and "0" or "")
      local state = it.on and ("|cff" .. U.C.eq .. OG_L("On · used on bosses") .. "|r") or ("|cff" .. U.C.muted .. OG_L("Off") .. "|r")
      local how = combat and OG_L("Not in combat") or (it.on and OG_L("Click: turn off") or OG_L("Click: turn on"))
      local rows = { { how } }
      if it.extra and not combat then table.insert(rows, { OG_L("Right-click: remove") }) end
      t.tipT = { it.name, state .. "\n" .. it.does, rows }
      local item = it
      t.click = function(btn)
        if U.InCombat() then return end
        if btn == "RightButton" then
          if item.extra then MAC.RemoveExtra(item.name, key); MAC.Rerun(); U.RefreshMacros() end
          return
        end
        item.set(not item.on); U.RefreshMacros()
      end
      t:Show()
    end
    -- "+": add your own (cat card: the cat buttons use them; Balance card, 19 Dec: the Moonkin button)
    local n = table.getn(list) + 1
    do
      local p = iconAt(n)
      p.tex:Hide(); p.cnt:SetText(""); p.plus:Show(); p.frameBox:SetLine(U.C.line)
      local why = cat and "Pick a damage buff from your bags. Your cat buttons use it once on a boss."
        or "Pick a damage buff from your bags. Your Moonkin button uses it once on a boss."
      p.tipT = { OG_L("Add an item"), OG_L(why), combat and { { OG_L("Not in combat") } } or nil }
      p.click = function(btn) if btn ~= "RightButton" then addMenu(p, key) end end
      p:Show()
    end
    for i = 1, n do
      local t = self.icons[i]
      t:ClearAllPoints()
      t:SetPoint("TOPLEFT", self, "TOPLEFT", BPAD + math.mod(i - 1, BPER) * (BI + BGAP), -(BPAD + 28 + 16 + math.floor((i - 1) / BPER) * (BI + BGAP)))
    end
    self:SetHeight(U.BuffsH(n))
    self.startLbl:SetText(OG_Upper(OG_L("Start after")))
    -- the box was open on the other card's page: save it there now, then show this card's own value
    local e = self.delay
    if e.focus and e.k and e.k ~= self.key then
      local k = e.k
      e.focus, e.k, e.skip = nil, nil, true
      if not U.InCombat() then MAC.SetDelay(e:GetText(), k) end
      e:ClearFocus(); e.skip = nil   -- no second redraw from OnEditFocusLost while this one runs
    end
    if not self.delay.focus then self.delay:SetText(tostring(MAC.VdOf(self.key))) end
    self.sec:SetText("s")
    self.sw:Paint()
    self:Show()
  end
  return f
end

local function build(page)
  P.page = page
  P.cards = {}
  P.sub = {}
  local prev
  for _, q in ipairs({ { "mac", "mMacTab", "Macros" }, { "boss", "mBossTab", "Bosses" }, { "util", "mUtilTab", "Utility" } }) do
    local key, tk, en = q[1], q[2], q[3]
    local ch = U.Chip(page, T(tk) or OG_L(en), function()
      local ui = U.Char().ui or {}; U.Char().ui = ui
      ui.mtab = key; U.RefreshMacros()
    end)
    ch.key = key
    P.sub[key] = ch
  end
  P.note = U.Text(page, "sans", 12.5, U.C.muted); P.note:SetPoint("TOPRIGHT", page, "TOPRIGHT", 0, -7)
  P.secLbl = U.Text(page, "sansB", 12, U.C.muted)
  P.secNote = U.Text(page, "sans", 12.5, U.C.muted)
  P.secNote:SetPoint("LEFT", P.secLbl, "RIGHT", 12, 0)
  P.buffs = buffsCard(page)
  -- 15 Dec (task 4, Geo: Utility showed one card): one frame per passive card. They all shared P.mount, so the
  -- last one (Gathering gear) overwrote the first (Mount speed gear) and left a gap above it.
  P.mount = newCard(page)
  P.passive = { P.mount }
end
local function passiveAt(i)
  local c = P.passive[i]
  if not c then c = newCard(P.page); P.passive[i] = c end
  return c
end
local function cardAt(i)
  local c = P.cards[i]
  if not c then c = newCard(P.page); P.cards[i] = c end
  return c
end

-- the cards for this character: { normal cards }, { passive cards }
function U.MacroCards()
  local tabs = OG_MACTABS or {}
  local list, passive = {}, {}
  if myClass() == "DRUID" then
    local spec = U.Spec and U.Spec() or "cat"
    for _, c in ipairs(tabs[spec] or tabs.cat or {}) do
      if isPassive(c.k) then table.insert(passive, c) else table.insert(list, c) end
    end
  end
  for _, c in ipairs(tabs.util or {}) do table.insert(passive, c) end
  return list, passive
end
-- the sub-tabs this character has, in the site's order: Macros (spec buttons, Buffs), Bosses (only with boss cards), Utility
function U.MacroSubs()
  local list, passive = U.MacroCards()
  local has = {}
  for _, c in ipairs(list) do if c.boss then has.boss = true else has.mac = true end end
  for _, c in ipairs(passive) do if isBuffs(c.k) then has.mac = true else has.util = true end end
  local out = {}
  for _, k in ipairs({ "mac", "boss", "util" }) do if has[k] then table.insert(out, k) end end
  return out
end
-- the sub-tab shown: the last one picked when this character has it, else the first
function U.MacroSub()
  local subs = U.MacroSubs()
  local ui = U.Char().ui or {}
  for _, k in ipairs(subs) do if k == ui.mtab then return k end end
  return subs[1] or "util"
end
U.MacPanel = function() return P end   -- tests (15 Dec)
U.MAC_TOP = 42   -- the sub-tab row (28) + 14
-- where each piece goes: { k, x, y, w, h } (tests read this too); sub: the sub-tab (default: the one shown)
function U.MacroLayout(sub)
  sub = sub or U.MacroSub()
  local all, allP = U.MacroCards()
  local list, passive = {}, {}
  for _, c in ipairs(all) do
    if (sub == "boss") == (c.boss and true or false) and sub ~= "util" then table.insert(list, c) end
  end
  for _, c in ipairs(allP) do
    if (sub == "mac" and isBuffs(c.k)) or (sub == "util" and not isBuffs(c.k)) then table.insert(passive, c) end
  end
  local L, out = U.MAC_LAYOUT, {}
  local top = U.MAC_TOP
  for i, c in ipairs(list) do
    table.insert(out, { k = c.k, c = c, x = math.mod(i - 1, 3) * (CW + GAP), y = top + math.floor((i - 1) / 3) * (CH + VG), w = CW, h = CH })
  end
  local rows = math.ceil(table.getn(list) / 3)
  local y = top + (rows > 0 and (rows * (CH + VG) + 2) or 0)
  if table.getn(passive) == 0 then return out end
  table.insert(out, { k = "sec", x = 0, y = y, h = L.SEC })
  y = y + L.SEC
  for _, c in ipairs(passive) do
    if isBuffs(c.k) then
      local h = U.BuffsH(buffsCount(c.k))
      table.insert(out, { k = c.k, c = c, x = 0, y = y, w = CW, h = h }); y = y + h + VG
    else table.insert(out, { k = c.k, c = c, x = 0, y = y, w = CW, h = L.MOUNT_H, passive = true }); y = y + L.MOUNT_H + VG end
  end
  return out
end

function U.RefreshMacros()
  if not P.page then return end
  for _, c in ipairs(P.cards) do c:Hide() end
  P.buffs:Hide()
  for _, c in ipairs(P.passive) do c:Hide() end
  P.secLbl:SetText(""); P.secNote:SetText("")
  -- the sub-tab row: only the ones this character has, the shown one picked
  local cur, x = U.MacroSub(), 0
  for _, k in ipairs({ "mac", "boss", "util" }) do P.sub[k]:Hide() end
  for _, k in ipairs(U.MacroSubs()) do
    local ch = P.sub[k]
    ch:ClearAllPoints(); ch:SetPoint("TOPLEFT", P.page, "TOPLEFT", x, 0)
    ch:SetPicked(k == cur); ch:Show()
    x = x + ch:GetWidth() + 8
  end
  P.note:SetText("")   -- 15 Dec (Geo): the "no SuperMacro needed" note is gone
  local n, np = 0, 0
  for _, p in ipairs(U.MacroLayout()) do
    local f
    if p.k == "sec" then
      P.secLbl:ClearAllPoints(); P.secLbl:SetPoint("TOPLEFT", P.page, "TOPLEFT", 0, -(p.y + 2))
      P.secLbl:SetText(OG_Upper(OG_L("Set up once")))
      P.secNote:SetText(OG_L("Works by itself, never press it."))
    elseif isBuffs(p.k) then f = P.buffs; f:Fill(p.c)
    elseif p.passive then np = np + 1; f = passiveAt(np); f:Fill(p.c, true)
    else n = n + 1; f = cardAt(n); f:Fill(p.c) end
    if f then f:ClearAllPoints(); f:SetPoint("TOPLEFT", P.page, "TOPLEFT", p.x, -p.y) end
  end
end

-- Make macro and On/Off go grey in combat, and come back after
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function() if P.page and P.page:IsVisible() then U.RefreshMacros() end end)

U.AddTab("macros", "Macros", build, function() U.RefreshMacros() end)
