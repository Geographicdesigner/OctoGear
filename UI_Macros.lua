-- OctoGear Macros tab (O45). The site's macros for the spec picked in the header, then "Set up once".
-- Round 2 (Geo, 9 Dec 23:30): compact cards, 3 a row (362 px, 84 tall): the first icon · name (boss names in boss
-- orange) · On/Off, then the one-line macro in a copy box (click, then Ctrl+C). The short line and the full
-- description are in the hover. Druid: the spec's cards; Cat also gets the Buffs card. Every class: Mount speed gear.
-- Round 3 (Geo, 10 Dec): sub-tabs like the site's Macros page (Macros · Bosses · Utility, the last one remembered);
-- the copy box is replaced by "Make macro" (a normal game macro on the cursor, Macros.lua MAC.Make).
local U = OG_UI
local MAC = OG_Mac
-- the window didn't load (6.1.7 item 18): no tab, and no second error
if not (U and U.AddTab and MAC) then return end
local P = {}
local CW, GAP, CH, VG = 362, 16, 84, 12
local PAD = 10
local ICON = 28
U.MAC_LAYOUT = { CW = CW, GAP = GAP, CH = CH, VG = VG, BUFFS_H = 86, MOUNT_H = 52, SEC = 28 }

local function T(k)
  local L = OG_MACTEXT and (OG_MACTEXT[OG_Lang and OG_Lang() or "en"] or OG_MACTEXT.en) or {}
  local E = OG_MACTEXT and OG_MACTEXT.en or {}
  local v = L[k]; if v == nil then v = E[k] end
  return v
end
local function myClass() local _, c = UnitClass("player"); return c end
local function tex(name) return name and name ~= "" and ("Interface\\Icons\\" .. name) or nil end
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
  function f:Fill(c, passive)
    self.k, self.c = c.k, c
    local t   -- the first icon the card has (Tree: the group starts with an empty one)
    for _, x in ipairs(c.icons or {}) do if x and x ~= "" then t = x; break end end
    if t and t ~= "" then self.icon:SetIcon(tex(t)); self.icon:Show() else self.icon:Hide() end
    local title = T(c.k) or c.k
    self.title:SetTextColor(U.hex(c.boss and U.C.boss or U.C.fg))
    U.FitName(self.title, title, self.titleW)
    self.tipT = { title, join(T(c.k .. "S"), T(c.k .. "D")) }
    if passive then self.make:Hide(); self.desc:Hide(); self:SetHeight(U.MAC_LAYOUT.MOUNT_H)
    else
      self.make.tip = OG_L("Make macro")
      self.make.tipLine = OG_L("Makes the game macro %s with %s and this card's icon, then puts it on your cursor: drop it on your action bar. Click again later to pick up the same macro.", MAC.MacroName(c), c.code or "")
      self.make:SetOff(U.InCombat(), OG_L("Not in combat"))
      self.make:Show()
      U.FitText(self.desc, T(c.k .. "S") or "", CW - 2 * PAD - self.make:GetWidth() - 10)
      self.desc:Show()
      self:SetHeight(CH)
    end
    self.sw:Paint()
    self:Show()
  end
  return f
end

-- the Buffs card: the 4 buffs the cat buttons use on bosses, and when they start (full width, 2 rows)
local BUFFS = { { "e", "Molten Emberstone", "Emberstone", "inv_misc_gem_ruby_01" }, { "m", "Mighty Rage Potion", "Mighty Rage", "inv_potion_41" },
  { "j", "Juju Flurry", "Juju Flurry", "inv_misc_monsterscales_17" }, { "q", "Potion of Quickness", "Quickness", "inv_potion_08" } }
local function buffsCard(page)
  local w = U.BODY_W or 1118
  local f = CreateFrame("Frame", nil, page); f:SetWidth(w); f:SetHeight(U.MAC_LAYOUT.BUFFS_H)
  U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  U.TipOn(f)
  head(f, w, function() return MAC.IsOn("mCatBuffs") end, function(v) MAC.Set("mCatBuffs", v) end)
  f.rows = {}
  local y = PAD + ICON + 10
  local prev
  for i, b in ipairs(BUFFS) do
    local g = CreateFrame("Frame", nil, f); g:SetHeight(28)
    if prev then g:SetPoint("LEFT", prev, "RIGHT", 22, 0) else g:SetPoint("TOPLEFT", PAD, -y) end
    g.icon = U.Icon(g, 24); g.icon:SetPoint("LEFT", 0, 0); g.icon:EnableMouse(false)
    g.lbl = U.Text(g, "sansB", 12, U.C.muted); g.lbl:SetPoint("LEFT", g.icon, "RIGHT", 6, 0)
    local x = b[1]
    g.sw = onOff(g, function() local m = MAC.DB(); return m and m.b[x] and true or false end, function(v) MAC.SetBuff(x, v) end)
    g.b = b
    f.rows[i] = g
    prev = g
  end
  local nb = CreateFrame("Frame", nil, f); nb:SetWidth(44); nb:SetHeight(28)
  U.Box(nb, { r = 6, fill = U.C.bg, line = U.C.line })
  f.sec = U.Text(f, "sans", 12.5, U.C.muted); f.sec:SetPoint("TOPRIGHT", -PAD, -(y + 6))
  nb:SetPoint("RIGHT", f.sec, "LEFT", -6, 0)
  f.startLbl = U.Text(f, "sansB", 12, U.C.muted); f.startLbl:SetPoint("RIGHT", nb, "LEFT", -8, 0)
  local e = CreateFrame("EditBox", nil, nb)
  e:SetPoint("TOPLEFT", 6, 0); e:SetPoint("BOTTOMRIGHT", -6, 0)
  e:SetAutoFocus(false); e:SetNumeric(true); e:SetMaxLetters(2); e:SetJustifyH("CENTER")
  U.SetFont(e, "monoM", 13); e:SetTextColor(U.hex(U.C.fg))
  -- EditBox:HasFocus is newer than 1.12: kept here
  e:SetScript("OnEditFocusGained", function() this.focus = true; this:HighlightText() end)
  e:SetScript("OnEditFocusLost", function()
    this.focus = nil
    if not U.InCombat() then MAC.SetDelay(this:GetText()) end
    U.RefreshMacros()
  end)
  e:SetScript("OnEnterPressed", function() this:ClearFocus() end)
  e:SetScript("OnEscapePressed", function() this.focus = nil; this:ClearFocus() end)
  f.delay = e
  function f:Fill(c)
    local t = c and c.icons and c.icons[1]
    self.icon:SetIcon(tex(t)); self.icon:Show()
    local title = T("mCatBuffs") or OG_L("Buffs")
    U.FitName(self.title, title, self.titleW)
    self.tipT = { title, join(OG_L("Your cat buttons use these on bosses."), T("mTrkP")) }
    for _, g in ipairs(self.rows) do
      local b = g.b
      g.icon:SetIcon((U.ItemIcon and U.ItemIcon(b[2])) or tex(b[4]))
      g.lbl:SetText(OG_Upper(OG_L(b[3])))
      g.sw.on:ClearAllPoints(); g.sw.off:ClearAllPoints()
      g.sw.on:SetPoint("LEFT", g.lbl, "RIGHT", 8, 0); g.sw.off:SetPoint("LEFT", g.sw.on, "RIGHT", 6, 0)
      g:SetWidth(24 + 6 + U.LabelW(g.lbl, g.lbl:GetText() or "") + 8 + g.sw.on:GetWidth() + 6 + g.sw.off:GetWidth())
      g.sw:Paint()
    end
    self.startLbl:SetText(OG_Upper(OG_L("Start after")))
    local m = MAC.DB()
    if not self.delay.focus then self.delay:SetText(tostring(m and m.vd or 10)) end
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
  P.mount = newCard(page)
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
  for _, c in ipairs(passive) do if c.k == "mCatBuffs" then has.mac = true else has.util = true end end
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
    if (sub == "mac" and c.k == "mCatBuffs") or (sub == "util" and c.k ~= "mCatBuffs") then table.insert(passive, c) end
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
    if c.k == "mCatBuffs" then table.insert(out, { k = c.k, c = c, x = 0, y = y, w = U.BODY_W, h = L.BUFFS_H }); y = y + L.BUFFS_H + VG
    else table.insert(out, { k = c.k, c = c, x = 0, y = y, w = CW, h = L.MOUNT_H, passive = true }); y = y + L.MOUNT_H + VG end
  end
  return out
end

function U.RefreshMacros()
  if not P.page then return end
  for _, c in ipairs(P.cards) do c:Hide() end
  P.buffs:Hide(); P.mount:Hide()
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
  P.note:SetText(OG_L("On: OctoGear runs it, no SuperMacro needed. Changes work at once."))
  local n = 0
  for _, p in ipairs(U.MacroLayout()) do
    local f
    if p.k == "sec" then
      P.secLbl:ClearAllPoints(); P.secLbl:SetPoint("TOPLEFT", P.page, "TOPLEFT", 0, -(p.y + 2))
      P.secLbl:SetText(OG_Upper(OG_L("Set up once")))
      P.secNote:SetText(OG_L("Works by itself, never press it."))
    elseif p.k == "mCatBuffs" then f = P.buffs; f:Fill(p.c)
    elseif p.passive then f = P.mount; f:Fill(p.c, true)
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
