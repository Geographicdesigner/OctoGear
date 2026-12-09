-- OctoGear Macros tab (O45). The site's macros for the spec picked in the header, then "Set up once".
-- Cards: 261 px (the Consumables column), 4 a row: icons · On/Off · name (boss names in boss orange) · short line ·
-- the one-line macro in a copy box (click, then Ctrl+C). Hover: the site's description.
-- Druid: the spec's cards; Cat also gets the Buffs card. Every class: Mount speed gear (Set up once).
local U = OG_UI
local MAC = OG_Mac
-- the window didn't load (6.1.7 item 18): no tab, and no second error
if not (U and U.AddTab and MAC) then return end
local P = {}
local CW, GAP, CH, VG = 261, 24, 152, 16
local PAD = 12

local function T(k)
  local L = OG_MACTEXT and (OG_MACTEXT[OG_Lang and OG_Lang() or "en"] or OG_MACTEXT.en) or {}
  local E = OG_MACTEXT and OG_MACTEXT.en or {}
  local v = L[k]; if v == nil then v = E[k] end
  return v
end
local function myClass() local _, c = UnitClass("player"); return c end
local function tex(name) return name and name ~= "" and ("Interface\\Icons\\" .. name) or nil end
local function isPassive(k) for _, x in ipairs(OG_MACPASSIVE or {}) do if x == k then return true end end end

local function onOff(parent, get, set)
  local off = U.Chip(parent, OG_L("Off"), function() if U.InCombat() then return end set(false); U.RefreshMacros() end)
  local on = U.Chip(parent, OG_L("On"), function() if U.InCombat() then return end set(true); U.RefreshMacros() end)
  on:SetPoint("RIGHT", off, "LEFT", -6, 0)
  return { on = on, off = off, get = get, Paint = function(self) local v = self.get(); self.on:SetPicked(v); self.off:SetPicked(not v) end }
end
local function copyBox(parent, w)
  local lb = CreateFrame("Frame", nil, parent); lb:SetWidth(w); lb:SetHeight(28)
  U.Box(lb, { r = 6, fill = U.C.bg, line = U.C.line })
  local e = CreateFrame("EditBox", nil, lb)
  e:SetPoint("TOPLEFT", 9, 0); e:SetPoint("BOTTOMRIGHT", -9, 0)
  e:SetAutoFocus(false)
  U.SetFont(e, "mono", 12); e:SetTextColor(U.hex(U.C.fg))
  e:SetScript("OnEditFocusGained", function() this:HighlightText() end)
  e:SetScript("OnMouseUp", function() this:SetFocus(); this:HighlightText() end)
  e:SetScript("OnTextChanged", function() if this.want and this:GetText() ~= this.want then this:SetText(this.want); this:HighlightText() end end)
  e:SetScript("OnEscapePressed", function() this:ClearFocus() end)
  e:SetScript("OnEnterPressed", function() this:ClearFocus() end)
  function lb:Set(text) e.want = text; e:SetText(text) end
  lb.edit = e
  return lb
end

-- one macro card
local function newCard(page)
  local f = CreateFrame("Frame", nil, page); f:SetWidth(CW); f:SetHeight(CH)
  U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  U.TipOn(f)
  f.icons = {}
  for i = 1, 3 do
    local ic = U.Icon(f, 32); ic:SetPoint("TOPLEFT", PAD + (i - 1) * 36, -PAD); ic:EnableMouse(false)
    f.icons[i] = ic
  end
  f.sw = onOff(f, function() return f.k and MAC.IsOn(f.k) end, function(v) if f.k then MAC.Set(f.k, v) end end)
  f.sw.off:SetPoint("TOPRIGHT", -PAD, -(PAD + 2))
  f.title = U.Text(f, "sc", 17, U.C.fg); f.title:SetPoint("TOPLEFT", PAD, -(PAD + 32 + 6))
  f.note = U.Text(f, "sans", 12.5, U.C.muted); f.note:SetWidth(CW - 2 * PAD); f.note:SetHeight(35)
  f.note:SetJustifyV("TOP"); f.note:SetPoint("TOPLEFT", PAD, -(PAD + 32 + 6 + U.LH.ct + 2))
  f.code = copyBox(f, CW - 2 * PAD); f.code:SetPoint("BOTTOMLEFT", PAD, PAD)
  function f:Fill(c, passive)
    self.k = c.k
    for i, ic in ipairs(self.icons) do
      local t = c.icons and c.icons[i]
      if t and t ~= "" then ic:SetIcon(tex(t)); ic:Show() else ic:Hide() end
    end
    local title = T(c.k) or c.k
    self.title:SetTextColor(U.hex(c.boss and U.C.boss or U.C.fg))
    U.FitName(self.title, title, CW - 2 * PAD)
    self.note:SetText(T(c.k .. "S") or T(c.k .. "D") or "")
    self.tipT = { title, T(c.k .. "D") or "" }
    if passive then self.code:Hide(); self:SetHeight(144) else self.code:Set(c.code or ""); self.code:Show(); self:SetHeight(CH) end
    self.sw:Paint()
    self:Show()
  end
  return f
end

-- the Buffs card: the 4 buffs the cat buttons use on bosses, and when they start
local BUFFS = { { "e", "Molten Emberstone", "Emberstone", "inv_misc_gem_ruby_01" }, { "m", "Mighty Rage Potion", "Mighty Rage", "inv_potion_41" },
  { "j", "Juju Flurry", "Juju Flurry", "inv_misc_monsterscales_17" }, { "q", "Potion of Quickness", "Quickness", "inv_potion_08" } }
local function buffsCard(page)
  local w = 3 * CW + 2 * GAP
  local f = CreateFrame("Frame", nil, page); f:SetWidth(w); f:SetHeight(144)
  U.Box(f, { r = 8, fill = U.C.panel, line = U.C.line })
  f.title = U.Text(f, "sc", 17, U.C.fg); f.title:SetPoint("TOPLEFT", PAD, -PAD)
  f.note = U.Text(f, "sans", 12.5, U.C.muted); f.note:SetPoint("TOPLEFT", PAD, -(PAD + U.LH.ct + 2))
  f.sw = onOff(f, function() return MAC.IsOn("mCatBuffs") end, function(v) MAC.Set("mCatBuffs", v) end)
  f.sw.off:SetPoint("TOPRIGHT", -PAD, -PAD)
  f.rows = {}
  local y = PAD + U.LH.ct + 2 + U.LH.nt + 10
  local colW = (w - 2 * PAD) / 4
  for i, b in ipairs(BUFFS) do
    local g = CreateFrame("Frame", nil, f); g:SetWidth(colW); g:SetHeight(28)
    g:SetPoint("TOPLEFT", PAD + (i - 1) * colW, -y)
    g.icon = U.Icon(g, 24); g.icon:SetPoint("LEFT", 0, 0); g.icon:EnableMouse(false)
    g.lbl = U.Text(g, "sansB", 12, U.C.muted); g.lbl:SetPoint("LEFT", g.icon, "RIGHT", 8, 0)
    local x = b[1]
    g.sw = onOff(g, function() local m = MAC.DB(); return m and m.b[x] and true or false end, function(v) MAC.SetBuff(x, v) end)
    g.b = b
    f.rows[i] = g
  end
  y = y + 28 + 10
  f.startLbl = U.Text(f, "sansB", 12, U.C.muted); f.startLbl:SetPoint("TOPLEFT", PAD, -(y + 6))
  local nb = CreateFrame("Frame", nil, f); nb:SetWidth(44); nb:SetHeight(28)
  U.Box(nb, { r = 6, fill = U.C.bg, line = U.C.line })
  nb:SetPoint("LEFT", f.startLbl, "RIGHT", 8, 0)
  local e = CreateFrame("EditBox", nil, nb)
  e:SetPoint("TOPLEFT", 6, 0); e:SetPoint("BOTTOMRIGHT", -6, 0)
  e:SetAutoFocus(false); e:SetNumeric(true); e:SetMaxLetters(2); e:SetJustifyH("CENTER")
  U.SetFont(e, "monoM", 13); e:SetTextColor(U.hex(U.C.fg))
  local function save() if not U.InCombat() then MAC.SetDelay(e:GetText()) end; e:ClearFocus(); U.RefreshMacros() end
  e:SetScript("OnEnterPressed", save)
  e:SetScript("OnEditFocusLost", function() if this.saving then return end this.saving = true; MAC.SetDelay(this:GetText()); this.saving = nil; U.RefreshMacros() end)
  e:SetScript("OnEscapePressed", function() this:ClearFocus() end)
  f.delay = e
  f.sec = U.Text(f, "sans", 12.5, U.C.muted); f.sec:SetPoint("LEFT", nb, "RIGHT", 6, 0)
  f.trk = U.Text(f, "sans", 12.5, U.C.muted); f.trk:SetPoint("LEFT", f.sec, "RIGHT", 18, 0)
  function f:Fill()
    self.title:SetText(T("mCatBuffs") or OG_L("Buffs"))
    self.note:SetText(OG_L("Your cat buttons use these on bosses."))
    for _, g in ipairs(self.rows) do
      local b = g.b
      g.icon:SetIcon((U.ItemIcon and U.ItemIcon(b[2])) or tex(b[4]))
      g.lbl:SetText(OG_Upper(OG_L(b[3])))
      g.sw.on:ClearAllPoints(); g.sw.off:ClearAllPoints()
      g.sw.on:SetPoint("LEFT", g.lbl, "RIGHT", 8, 0); g.sw.off:SetPoint("LEFT", g.sw.on, "RIGHT", 6, 0)
      g.sw:Paint()
    end
    self.startLbl:SetText(OG_Upper(OG_L("Start after")))
    local m = MAC.DB()
    if not self.delay:HasFocus() then self.delay:SetText(tostring(m and m.vd or 10)) end
    self.sec:SetText("s")
    self.trk:SetText(T("mTrkP") or "")
    self.sw:Paint()
    self:Show()
  end
  -- EditBox:HasFocus is newer than 1.12: track it here
  e:SetScript("OnEditFocusGained", function() this.focus = true; this:HighlightText() end)
  local lost = e:GetScript("OnEditFocusLost")
  e:SetScript("OnEditFocusLost", function() this.focus = nil; lost() end)
  function e:HasFocus() return self.focus end
  return f
end

local function build(page)
  P.page = page
  P.cards = {}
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

function U.RefreshMacros()
  if not P.page then return end
  local list, passive = U.MacroCards()
  for _, c in ipairs(P.cards) do c:Hide() end
  P.buffs:Hide(); P.mount:Hide()
  for i, c in ipairs(list) do
    local f = cardAt(i)
    f:ClearAllPoints()
    f:SetPoint("TOPLEFT", P.page, "TOPLEFT", math.mod(i - 1, 4) * (CW + GAP), -math.floor((i - 1) / 4) * (CH + VG))
    f:Fill(c)
  end
  local rows = math.ceil(table.getn(list) / 4)
  local y = rows > 0 and (rows * (CH + VG) + 2) or 0
  P.secLbl:ClearAllPoints(); P.secLbl:SetPoint("TOPLEFT", P.page, "TOPLEFT", 0, -(y + 2))
  P.secLbl:SetText(OG_Upper(OG_L("Set up once")))
  P.secNote:SetText(OG_L("Works by itself, never press it."))
  y = y + 28
  local x = 0
  for _, c in ipairs(passive) do
    if c.k == "mCatBuffs" then
      P.buffs:ClearAllPoints(); P.buffs:SetPoint("TOPLEFT", P.page, "TOPLEFT", x, -y); P.buffs:Fill()
      x = x + 3 * (CW + GAP)
    else
      P.mount:ClearAllPoints(); P.mount:SetPoint("TOPLEFT", P.page, "TOPLEFT", x, -y); P.mount:Fill(c, true)
      x = x + CW + GAP
    end
  end
end

U.AddTab("macros", "Macros", build, function() U.RefreshMacros() end)
