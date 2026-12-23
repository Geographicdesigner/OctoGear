-- OctoGear 6.2.2: the setup page (Geo's mock-up, 15 Dec; Lead's task next-setup-suggested.md). Inside OctoGear_Window,
-- under the same title bar: Welcome, then 4 steps (Gear, Consumables, Macros, Windows) and a footer with the language.
-- It opens by itself the first time the window opens after each new version (the last version seen is kept per
-- character, c.setupSeen, and compared with the toc version). Shown = seen: Esc, x or Done all close it for good.
-- /og setup opens it again. It only shows the switches' state: a window or macro turns on only when you turn it on.
-- Its words switch at once with the language chips (OG_LIn); the chips are Settings > Language (OctoGearDB.lang).

local U = OG_UI
if not (U and U.win) then return end   -- the window didn't load (its error is shown once): no setup page either
local M = U.GearModel
local win = U.win
local TITLE, HEAD, FOOT, PADX = 36, 80, 56, 21
local W, H = 1160, 700
local BODY_W = W - 2 * PADX                         -- 1118
local P = {}
U.SetupParts = P                                    -- tests

local STEPS = { "Gear", "Consumables", "Macros", "Windows" }
local CARDS = { "Suggested items for each slot.", "The best ones for your spec.", "Ready-made buttons and utility.",
  "Small windows to turn on or off." }
-- the four windows: names stay the same in every language; the sub line is Settings' own nav line
local WINS = { { "meter", "Meter", "Live damage and healing" }, { "threat", "Threat", "Aggro warning" },
  { "dot", "Dots", "Your debuffs on enemies" }, { "haki", "Haki", "Background helper" } }
-- Geo 18 Dec: Haki is left out of the release (OctoGear.toc); its row shows only when Haki is loaded
if not OG_Haki then table.remove(WINS, 4) end
local UTIL = { "mUtilHerb", "mUtilMount" }   -- the mock-up's order: Gathering gear, then Mount speed gear
U.SETUP_WINS, U.SETUP_UTIL = WINS, UTIL

local state = { step = 0, lang = "en" }
local function L(key, ...) return OG_LIn(state.lang, key, unpack(arg)) end
local function myClass() local _, c = UnitClass("player"); return c end

-- ---------- small builders ----------
local function txt(parent, font, size, color) return U.Text(parent, font, size, color) end
local function wipBox(parent, w)
  local b = CreateFrame("Frame", nil, parent); b:SetWidth(w); b:SetHeight(46)
  U.Box(b, { r = 8, fill = U.C.wipbg, line = U.C.check })
  b.t = U.Text(b, "sc", 17, U.C.fg); b.t:SetPoint("LEFT", 17, 0)
  b.p = U.Tag(b); b.p:SetPoint("LEFT", b.t, "RIGHT", 8, 0)
  function b:Set(title) self.t:SetText(title); self.p:Set("wipsoft", "WIP") end
  return b
end
local function titleNote(parent, w)
  local o = {}
  o.t = U.Text(parent, "sc", 17, U.C.fg); o.t:SetPoint("TOPLEFT", 0, -3)
  o.n = U.Text(parent, "sans", 12.5, U.C.muted); o.n:SetPoint("TOPLEFT", 0, -(26 + 4)); o.n:SetWidth(w); o.n:SetJustifyH("LEFT")
  return o
end
local function iconPath(ic)
  if not ic or ic == "" then return nil end
  if string.find(ic, "\\", 1, true) then return ic end
  return "Interface\\Icons\\" .. ic
end

-- ---------- the panel ----------
local function build()
  local sp = CreateFrame("Frame", "OctoGear_Setup", win)
  sp:SetPoint("TOPLEFT", 0, -(TITLE + 1)); sp:SetPoint("BOTTOMRIGHT", 0, 0)
  sp:SetFrameLevel(win:GetFrameLevel() + 10)
  sp:EnableMouse(true)
  local bgTop = U.Rect(sp, "BACKGROUND", U.C.bg)
  bgTop:SetPoint("TOPLEFT", 0, 0); bgTop:SetPoint("BOTTOMRIGHT", 0, 8)
  local bgLow = CreateFrame("Frame", nil, sp); bgLow:SetPoint("BOTTOMLEFT", 0, 0); bgLow:SetPoint("BOTTOMRIGHT", 0, 0); bgLow:SetHeight(16)
  bgLow:SetFrameLevel(sp:GetFrameLevel())
  U.Box(bgLow, { r = 8, fill = U.C.bg })
  sp:Hide()
  P.sp = sp
  sp:SetScript("OnHide", function() U.MenuHide() end)

  -- header (steps only): logo 48, OctoGear 22, Setup under it; step chips on the right
  local hd = CreateFrame("Frame", nil, sp); hd:SetPoint("TOPLEFT", 0, 0); hd:SetPoint("TOPRIGHT", 0, 0); hd:SetHeight(HEAD)
  P.hd = hd
  local lg = hd:CreateTexture(nil, "ARTWORK"); lg:SetWidth(48); lg:SetHeight(48); lg:SetPoint("TOPLEFT", PADX, -16)
  lg:SetTexture(U.DIR .. "media\\octogear-icon.tga")
  P.hName = txt(hd, "sc", 22, U.C.fg); P.hName:SetPoint("TOPLEFT", lg, "TOPRIGHT", 14, -1); P.hName:SetText("OctoGear")
  P.hSub = txt(hd, "sans", 12.5, U.C.muted); P.hSub:SetPoint("TOPLEFT", P.hName, "BOTTOMLEFT", 0, -4)
  P.chips = {}
  for i = 4, 1, -1 do
    local n = i
    local ch = U.Chip(hd, "", function() state.step = n; U.RefreshSetup() end)
    if i == 4 then ch:SetPoint("RIGHT", hd, "RIGHT", -PADX, 0) else ch:SetPoint("RIGHT", P.chips[i + 1], "LEFT", -6, 0) end
    P.chips[i] = ch
  end

  -- footer: a 1 px line on top; LANGUAGE + English / Français; on steps "N / 4", Back, Next (Done on step 4)
  local ft = CreateFrame("Frame", nil, sp); ft:SetPoint("BOTTOMLEFT", 0, 0); ft:SetPoint("BOTTOMRIGHT", 0, 0); ft:SetHeight(FOOT)
  U.HLine(ft, 0, U.C.line, 1, 1)
  P.ft = ft
  P.langL = txt(ft, "sansB", 12, U.C.muted); P.langL:SetPoint("LEFT", PADX, 0); P.langL:SetWidth(90)
  local function setLang(v)
    state.lang = v
    if type(OctoGearDB) == "table" then OctoGearDB.lang = v end
    U.RefreshSetup()
    if U.RefreshSettings and U.cur == "settings" then pcall(U.RefreshSettings) end
  end
  P.en = U.Chip(ft, "English", function() setLang("en") end); P.en:SetPoint("LEFT", PADX + 90, 0)
  P.fr = U.Chip(ft, "Français", function() setLang("fr") end); P.fr:SetPoint("LEFT", P.en, "RIGHT", 6, 0)
  P.next = U.Button(ft, "primary", "", function()
    if state.step >= 4 then U.CloseSetup() else state.step = state.step + 1; U.RefreshSetup() end
  end)
  P.next:SetPoint("RIGHT", ft, "RIGHT", -PADX, 0)
  P.back = U.Button(ft, "button", "", function() state.step = math.max(0, state.step - 1); U.RefreshSetup() end)
  P.back:SetPoint("RIGHT", P.next, "LEFT", -8, 0)
  P.count = txt(ft, "mono", 12.5, U.C.muted); P.count:SetPoint("RIGHT", P.back, "LEFT", -14, 0)

  -- Welcome (no header): logo 128, OctoGear 34, version, one line, 4 cards, Start and Skip; centred
  local wl = CreateFrame("Frame", nil, sp); wl:SetPoint("TOPLEFT", 0, 0); wl:SetPoint("BOTTOMRIGHT", 0, FOOT)
  P.wl = wl
  local col = CreateFrame("Frame", nil, wl); col:SetWidth(4 * 220 + 3 * 12); col:SetHeight(420); col:SetPoint("CENTER", 0, 0)
  P.wcol = col
  local big = col:CreateTexture(nil, "ARTWORK"); big:SetWidth(128); big:SetHeight(128); big:SetPoint("TOP", 0, 0)
  big:SetTexture(U.DIR .. "media\\octogear-logo-128.tga")
  P.wName = txt(col, "sc", 34, U.C.fg); P.wName:SetPoint("TOP", big, "BOTTOM", 0, -10); P.wName:SetText("OctoGear")
  P.wVer = txt(col, "mono", 13, U.C.muted); P.wVer:SetPoint("TOP", P.wName, "BOTTOM", 0, -4)
  P.wText = txt(col, "sans", 15, U.C.fg); P.wText:SetPoint("TOP", P.wVer, "BOTTOM", 0, -14); P.wText:SetWidth(560)
  P.wText:SetJustifyH("CENTER"); P.wText:SetJustifyV("TOP")
  if P.wText.SetSpacing then P.wText:SetSpacing(3) end
  P.cards = {}
  for i = 1, 4 do
    local c = CreateFrame("Frame", nil, col); c:SetWidth(220); c:SetHeight(76)
    U.Box(c, { r = 8, fill = U.C.panel, line = U.C.line })
    c.t = txt(c, "sc", 15, U.C.fg); c.t:SetPoint("TOPLEFT", 15, -11)
    c.s = txt(c, "sans", 12.5, U.C.muted); c.s:SetPoint("TOPLEFT", c.t, "BOTTOMLEFT", 0, -3); c.s:SetWidth(220 - 30)
    c.s:SetJustifyH("LEFT"); c.s:SetJustifyV("TOP")
    if c.s.SetSpacing then c.s:SetSpacing(1) end
    P.cards[i] = c
  end
  P.start = U.Button(col, "primary", "", function() state.step = 1; U.RefreshSetup() end)
  P.skip = U.Button(col, "button", "", function() state.step = 4; U.RefreshSetup() end)

  -- the steps' body: 16 px under the header, 16 px over the footer, 21 px from the sides
  local bd = CreateFrame("Frame", nil, sp); bd:SetPoint("TOPLEFT", PADX, -(HEAD + 16)); bd:SetPoint("BOTTOMRIGHT", -PADX, FOOT + 16)
  P.bd = bd
  -- SPEC + the spec chips (steps 1 to 3)
  P.specL = txt(bd, "sansB", 12, U.C.muted); P.specL:SetPoint("TOPLEFT", 0, -6); P.specL:SetWidth(90)
  P.specChips = {}
  local SPEC_H = 30 + 14

  -- step 1: the Suggested list, read-only (no Back button)
  P.gear = U.SuggestView(bd, BODY_W, { note = "A suggestion, not a must: wear what works for you. The Gear tab compares these items with yours." })
  P.gear:SetPoint("TOPLEFT", 0, -SPEC_H)

  -- step 2: the Best consumables for the spec, two columns of 44 px rows
  local cs = CreateFrame("Frame", nil, bd); cs:SetPoint("TOPLEFT", 0, -SPEC_H); cs:SetWidth(BODY_W); cs:SetHeight(400)
  P.cons = cs
  cs.hdr = titleNote(cs, BODY_W)
  cs.box = wipBox(cs, BODY_W); cs.box:SetPoint("TOPLEFT", 0, -58)
  cs.rows = {}
  local CW = math.floor((BODY_W - 32) / 2)
  P.consColW = CW
  for i = 1, 16 do
    local r = CreateFrame("Frame", nil, cs); r:SetWidth(CW); r:SetHeight(44)
    U.HLine(r, 43, U.C.rowline)
    r.icon = U.Icon(r, 28); r.icon:SetPoint("LEFT", 0, 0)
    r.name = txt(r, "sansM", 14, U.C.fg); r.name:SetPoint("LEFT", r.icon, "RIGHT", 12, 0)
    r.fx = txt(r, "sans", 12.5, U.C.muted); r.fx:SetPoint("RIGHT", 0, 0); r.fx:SetJustifyH("RIGHT")
    U.ItemHover(r.icon, function() return r.link end); U.ShiftLink(r.icon, function() return r.link end)
    r:SetPoint("TOPLEFT", math.mod(i - 1, 2) * (CW + 32), -(58 + math.floor((i - 1) / 2) * 44))
    r:Hide()
    cs.rows[i] = r
  end

  -- step 3: Class macros (left) and Utility (right)
  local mc = CreateFrame("Frame", nil, bd); mc:SetPoint("TOPLEFT", 0, -SPEC_H); mc:SetWidth(BODY_W); mc:SetHeight(400)
  P.mac = mc
  local left = CreateFrame("Frame", nil, mc); left:SetPoint("TOPLEFT", 0, 0); left:SetWidth(CW); left:SetHeight(400)
  local right = CreateFrame("Frame", nil, mc); right:SetPoint("TOPLEFT", CW + 32, 0); right:SetWidth(CW); right:SetHeight(400)
  mc.lh = titleNote(left, CW); mc.rh = titleNote(right, CW)
  mc.box = wipBox(left, CW); mc.box:SetPoint("TOPLEFT", 0, -58)
  mc.cards = {}
  for i = 1, 7 do
    local r = CreateFrame("Frame", nil, left); r:SetWidth(CW); r:SetHeight(52)
    U.HLine(r, 51, U.C.rowline)
    r.icon = U.Icon(r, 28); r.icon:SetPoint("LEFT", 0, 0)
    r.name = txt(r, "sansM", 14, U.C.fg); r.name:SetPoint("BOTTOMLEFT", r.icon, "RIGHT", 12, 1)
    r.sub = txt(r, "sans", 12.5, U.C.muted); r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -1)
    r:SetPoint("TOPLEFT", 0, -(58 + (i - 1) * 52))
    r:Hide()
    mc.cards[i] = r
  end
  mc.util = {}
  for i, k in ipairs(UTIL) do
    local key = k
    local r = CreateFrame("Frame", nil, right); r:SetWidth(CW); r:SetHeight(64)
    U.HLine(r, 63, U.C.rowline)
    r.icon = U.Icon(r, 28); r.icon:SetPoint("LEFT", 0, 0)
    r.sw = U.Switch(r, function(on) if OG_Mac and OG_Mac.Set then OG_Mac.Set(key, on) end; U.RefreshSetup() end)
    r.sw:SetPoint("RIGHT", 0, 0)
    -- name over a 2-line sub (the macro's short text wraps, as in the mock-up)
    r.name = txt(r, "sansM", 14, U.C.fg); r.name:SetPoint("TOPLEFT", 40, -6)
    r.sub = txt(r, "sans", 12.5, U.C.muted); r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, 0)
    r.sub:SetWidth(CW - 40 - 46); r.sub:SetHeight(34); r.sub:SetJustifyV("TOP")
    if r.sub.SetSpacing then r.sub:SetSpacing(1) end
    r:SetPoint("TOPLEFT", 0, -(58 + (i - 1) * 64))
    r.k = key
    mc.util[i] = r
  end

  -- step 4: the four windows, 560 px wide, 56 px rows: name, the Settings nav line, Off/On + switch
  local wn = CreateFrame("Frame", nil, bd); wn:SetPoint("TOPLEFT", 0, 0); wn:SetWidth(560); wn:SetHeight(400)
  P.win = wn
  wn.hdr = titleNote(wn, 560)
  wn.rows = {}
  for i, w in ipairs(WINS) do
    local feat = w[1]
    local r = CreateFrame("Frame", nil, wn); r:SetWidth(560); r:SetHeight(56)
    U.HLine(r, 55, U.C.rowline)
    r.name = txt(r, "sansB", 15, U.C.fg); r.name:SetPoint("BOTTOMLEFT", r, "LEFT", 0, 1); r.name:SetText(w[2])
    r.sub = txt(r, "sans", 12.5, U.C.muted); r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -1)
    r.sw = U.Switch(r, function(on) if OG_Switch then OG_Switch.Set(feat, on) end; U.RefreshSetup() end)
    r.sw:SetPoint("RIGHT", 0, 0)
    r.state = txt(r, "sansM", 14, U.C.muted); r.state:SetPoint("RIGHT", r.sw, "LEFT", -10, 0); r.state:SetJustifyH("RIGHT")
    r:SetPoint("TOPLEFT", 0, -(58 + (i - 1) * 56))
    r.feat = feat
    wn.rows[i] = r
  end
  wn.later = txt(wn, "sans", 12.5, U.C.muted); wn.later:SetPoint("TOPLEFT", 0, -(58 + table.getn(WINS) * 56 + 12))
end

-- ---------- filling ----------
local STATWORD = { AP = "Attack Power", SpellPower = "Spell Power", SpellDmg = "Spell Damage", SpellHit = "Spell Hit", SpellCrit = "Spell Crit",
  ["Crit +"] = "Crit", CastRegen = "Casting Regen", SpellPen = "Spell Penetration" }
local PCT = { Hit = 1, Crit = 1, ["Crit +"] = 1, Haste = 1, Dodge = 1, SpellHit = 1, SpellCrit = 1, CastRegen = 1 }
-- an item's effect: "+25 Agility · +2% Crit" (its stats, the Gear tab's words), biggest first
function U.SetupFx(fx, lang)
  local keys = {}
  for k in pairs(fx or {}) do table.insert(keys, k) end
  table.sort(keys, function(a, b) local x, y = fx[a] or 0, fx[b] or 0; if x ~= y then return x > y end return a < b end)
  local parts = {}
  for _, k in ipairs(keys) do
    table.insert(parts, "+" .. M.Num(fx[k], 2) .. (PCT[k] and "%" or "") .. " " .. OG_LIn(lang, STATWORD[k] or k))
  end
  return table.concat(parts, " · ")
end
-- the spec's Best consumables, in the Consumables tab's order: { {n, id, ic, fx} }
function U.SetupCons(spec)
  local list = U.ConsList and U.ConsList(spec)
  if not list then return nil end
  local out = {}
  for _, g in ipairs(list) do for _, it in ipairs(g.items) do if it.best then table.insert(out, it) end end end
  return out
end
-- the spec's macro cards: Druid only, no boss cards; spec buttons first, then the Buffs card (as the mock-up)
function U.SetupMacros(spec)
  if myClass() ~= "DRUID" then return nil end
  local tabs = OG_MACTABS or {}
  local list, passive = {}, {}
  local isP = {}
  for _, k in ipairs(OG_MACPASSIVE or {}) do isP[k] = true end
  for _, c in ipairs(tabs[spec] or {}) do
    if not c.boss then if isP[c.k] then table.insert(passive, c) else table.insert(list, c) end end
  end
  for _, c in ipairs(passive) do table.insert(list, c) end
  return list
end

local function fillSpecChips()
  for _, ch in ipairs(P.specChips) do ch:Hide() end
  local list = U.Specs and U.Specs() or {}
  local x = 90
  for i, s in ipairs(list) do
    local key = s[2]
    local ch = P.specChips[i]
    if not ch then
      ch = U.Chip(P.bd, "", function() state.spec = this.key; U.RefreshSetup() end)
      P.specChips[i] = ch
    end
    ch.key = key
    ch.fs:SetText(L(s[1])); ch:SetWidth(U.BoxW(ch.fs, L(s[1]), 11))
    ch:ClearAllPoints(); ch:SetPoint("TOPLEFT", x, -1)
    x = x + ch:GetWidth() + 6
    ch:SetPicked(key == state.spec)
    ch:Show()
  end
end

local function fillCons()
  local cs = P.cons
  cs.hdr.t:SetText(L("Consumables")); cs.hdr.n:SetText(L("The best ones for your spec. The Consumables tab shows the full list and what is in your bags."))
  local items = U.SetupCons(state.spec)
  for _, r in ipairs(cs.rows) do r:Hide() end
  if not items or table.getn(items) == 0 then cs.box:Set(L("Consumables")); cs.box:Show(); return end
  cs.box:Hide()
  for i, it in ipairs(items) do
    local r = cs.rows[i]
    if not r then break end
    local info = it.id and M.Info(it.id) or {}
    r.icon:SetIcon(info.tex or iconPath(it.ic), info.q)
    r.link = it.id and ("item:" .. it.id .. ":0:0:0") or nil
    local fx = U.SetupFx(it.fx, state.lang)
    r.fx:SetText(fx)
    local fw = fx ~= "" and math.ceil(U.LabelW(r.fx, fx)) or 0
    r.fx:SetWidth(math.max(1, fw))
    U.FitText(r.name, it.n, math.max(60, P.consColW - 28 - 12 - fw - 12))
    r:Show()
  end
end

local function fillMacros()
  local mc = P.mac
  local T = OG_MACTEXT and (OG_MACTEXT[state.lang] or OG_MACTEXT.en) or {}
  local E = OG_MACTEXT and OG_MACTEXT.en or {}   -- a card with no text in this language (Haki: English only) shows English
  T = setmetatable({}, { __index = function(_, k) local v = OG_MACTEXT and (OG_MACTEXT[state.lang] or E)[k]; if v == nil then v = E[k] end return v end })
  mc.lh.t:SetText(L("Class macros"))
  mc.rh.t:SetText(L("Utility")); mc.rh.n:SetText(L("They swap your gear by themselves. Turn on the ones you want."))
  local cards = U.SetupMacros(state.spec)
  for _, r in ipairs(mc.cards) do r:Hide() end
  if not cards or table.getn(cards) == 0 then
    mc.lh.n:SetText(L("Only for Druid for now.")); mc.box:Set(L("Class macros")); mc.box:Show()
  else
    mc.lh.n:SetText(L("Ready-made buttons for your spec. Copy them from the Macros tab."))
    mc.box:Hide()
    for i, c in ipairs(cards) do
      local r = mc.cards[i]
      if not r then break end
      local ic = OG_Mac and OG_Mac.CardIcon and OG_Mac.CardIcon(c)
      r.icon:SetIcon(iconPath(ic))
      U.FitText(r.name, T[c.k] or c.k, P.consColW - 40)
      U.FitText(r.sub, T[c.k .. "S"] or T[c.k .. "D"] or "", P.consColW - 40)
      r:Show()
    end
  end
  for _, r in ipairs(mc.util) do
    local c = OG_Mac and OG_Mac.Card and OG_Mac.Card(r.k)
    local ic = c and OG_Mac.CardIcon and OG_Mac.CardIcon(c)
    r.icon:SetIcon(iconPath(ic))
    U.FitText(r.name, T[r.k] or r.k, P.consColW - 40 - 46)
    r.sub:SetText(T[r.k .. "S"] or "")
    r.sw:SetPicked(OG_Mac and OG_Mac.IsOn and OG_Mac.IsOn(r.k))
    if c then r:Show() else r:Hide() end
  end
end

local function fillWindows()
  local wn = P.win
  wn.hdr.t:SetText(L("Windows")); wn.hdr.n:SetText(L("Small windows for fights. They start off: turn on the ones you want."))
  for i, r in ipairs(wn.rows) do
    local on = OG_Switch and OG_Switch.On(r.feat)
    r.sub:SetText(L(WINS[i][3]))
    r.state:SetText(on and L("On (switch)") or L("Off (switch)"))
    r.state:SetTextColor(U.hex(on and U.C.fg or U.C.muted))
    r.sw:SetPicked(on)
  end
  wn.later:SetText(L("Sizes and options are in Settings."))
end

function U.RefreshSetup()
  if not P.sp or not P.sp:IsShown() then return end
  local st = state.step
  local fr = state.lang == "fr"
  P.en:SetPicked(not fr); P.fr:SetPicked(fr)
  P.langL:SetText(OG_Upper(L("Language")))
  -- header and chips
  if st == 0 then P.hd:Hide() else P.hd:Show() end
  P.hSub:SetText(L("Setup"))
  for i, ch in ipairs(P.chips) do
    local lbl = i .. " · " .. L(STEPS[i])
    ch.fs:SetText(lbl); ch:SetWidth(U.BoxW(ch.fs, lbl, 11)); ch:SetPicked(st == i)
  end
  -- footer right side
  if st == 0 then P.next:Hide(); P.back:Hide(); P.count:Hide()
  else
    P.next:SetLabel(st == 4 and L("Done") or L("Next")); P.next:Show()
    P.back:SetLabel(L("Back (button)")); P.back:Show()
    U.Num(P.count, st .. " / 4"); P.count:Show()
  end
  -- Welcome
  if st == 0 then
    P.wl:Show(); P.bd:Hide()
    P.wVer:SetText(L("Version %s", U.Version()))
    P.wText:SetText(L("OctoGear helps you choose gear, consumables and macros for your spec. Here is a quick look at what it has."))
    local wt = L("OctoGear helps you choose gear, consumables and macros for your spec. Here is a quick look at what it has.")
    local th = math.max(1, U.TextLines(P.wText, wt, 560)) * (15 * 1.2 + 3)
    P.wText:SetHeight(th)
    local cy = 128 + 10 + 40 + 4 + 17 + 14 + th + 24
    local ch = 0
    for i, c in ipairs(P.cards) do
      c.t:SetText(i .. " · " .. L(STEPS[i])); c.s:SetText(L(CARDS[i]))
      local lh = 12.5 * 1.2 + 1                         -- line height + spacing
      local sh = math.max(1, U.TextLines(c.s, L(CARDS[i]), 220 - 30)) * lh
      c.s:SetHeight(sh)
      ch = math.max(ch, 11 + 19 + 3 + sh + 11)
    end
    for i, c in ipairs(P.cards) do
      c:SetHeight(ch); c:ClearAllPoints(); c:SetPoint("TOPLEFT", P.wcol, "TOPLEFT", (i - 1) * 232, -cy)
    end
    P.start:SetLabel(L("Start")); P.skip:SetLabel(L("Skip"))
    local bw = P.start:GetWidth() + 8 + P.skip:GetWidth()
    local by = cy + ch + 24
    P.start:ClearAllPoints(); P.start:SetPoint("TOPLEFT", P.wcol, "TOP", -bw / 2, -by)
    P.skip:ClearAllPoints(); P.skip:SetPoint("LEFT", P.start, "RIGHT", 8, 0)
    P.wcol:SetHeight(by + 30)
    return
  end
  P.wl:Hide(); P.bd:Show()
  -- the spec row on steps 1 to 3
  local withSpec = st <= 3
  if withSpec then P.specL:SetText(OG_Upper(L("Spec"))); P.specL:Show(); fillSpecChips()
  else P.specL:Hide(); for _, ch in ipairs(P.specChips) do ch:Hide() end end
  P.gear:Hide(); P.cons:Hide(); P.mac:Hide(); P.win:Hide()
  if st == 1 then P.gear:Show(); P.gear:Fill(state.spec, state.lang)
  elseif st == 2 then P.cons:Show(); fillCons()
  elseif st == 3 then P.mac:Show(); fillMacros()
  else P.win:Show(); fillWindows() end
end

-- ---------- open / close ----------
local function charRec()
  local c = U.Char and U.Char()
  if c then return c end
  local db = OctoGearDB
  if type(db) ~= "table" then return nil end
  db.chars = db.chars or {}
  local key = (UnitName("player") or "?") .. " - " .. (GetRealmName() or "?")
  db.chars[key] = db.chars[key] or { name = UnitName("player"), realm = GetRealmName() }
  return db.chars[key]
end
function U.OpenSetup(step)
  if not P.sp then build() end
  local c = charRec()
  if c then c.setupSeen = U.Version() end   -- shown = seen (Esc, x and Done all close it)
  if not win:IsShown() then U.Toggle() end
  state.step = step or 0
  state.lang = OG_Lang and OG_Lang() or "en"
  if type(OctoGearDB) == "table" and (OctoGearDB.lang == "en" or OctoGearDB.lang == "fr") then state.lang = OctoGearDB.lang end
  state.spec = U.Spec and U.Spec() or nil
  P.sp:Show()
  U.RefreshSetup()
end
function U.CloseSetup() if P.sp then P.sp:Hide() end end
function U.SetupShown() return P.sp and P.sp:IsShown() and true or false end
function U.SetupState() return state end   -- tests
-- the first open after a new version (per character); not in combat (the gear lists wait for the fight to end)
function U.SetupDue()
  local c = U.Char and U.Char()
  if U.InCombat and U.InCombat() then return false end
  return not (c and c.setupSeen == U.Version())
end
win:SetScript("OnHide", function() U.MenuHide(); if P.sp then P.sp:Hide() end end)
