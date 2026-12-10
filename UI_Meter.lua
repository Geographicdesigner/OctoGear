-- OctoGear Meter tab (7.0 test, O47), layout B (Geo, 10 Dec): bars on the left, the picked player's spells on
-- the right. Damage · Healing · Deaths · Interrupts, a fight picker and "Post to group". Plus the small pop-up
-- after a boss fight (Meter.lua decides when).
local U = OG_UI
local M = OG_Meter
if not (U and U.AddTab and M) then return end
local P, S = {}, { mode = "dmg", fight = nil, who = nil, off = 0, pick = 1 }
local LW, RX, RW, CT, CH = 520, 538, 580, 48, 466
local ROWS, RROWS, RH, RG = 11, 10, 30, 4
local MODES = { { "dmg", "Damage" }, { "heal", "Healing" }, { "dead", "Deaths" }, { "kick", "Interrupts" } }

local function cls(name, p) return U.CLASS[(p and p.class) or M.ClassOf(name) or ""] or U.C.fg end
local function fight() return S.fight or M.cur or M.fights[1] end
local function fightLabel(f)
  if f == M.cur then return OG_L("Current fight") .. " · " .. M.clock(M.Dur(f)) end
  return (f.name or "?") .. " · " .. M.clock(M.Dur(f))
end

local function card(page, x, w)
  local c = CreateFrame("Frame", nil, page)
  c:SetPoint("TOPLEFT", x, -CT); c:SetWidth(w); c:SetHeight(CH)
  U.Box(c, { r = 8, fill = U.C.panel, line = U.C.line })
  c.title = U.Text(c, "sc", 17, U.C.fg); c.title:SetPoint("TOPLEFT", 16, -16)
  c.sub = U.Text(c, "mono", 12.5, U.C.muted); c.sub:SetPoint("LEFT", c.title, "RIGHT", 12, 0)
  c.empty = U.Text(c, "sans", 13.5, U.C.muted); c.empty:SetPoint("TOPLEFT", 16, -51); c.empty:SetWidth(w - 32); c.empty:SetJustifyH("LEFT")
  return c
end

-- one bar row: rank · name · note ...... value · per second · share
local function barRow(parent, w, y, onClick)
  local r = CreateFrame("Button", nil, parent)
  r:SetPoint("TOPLEFT", 16, y); r:SetWidth(w); r:SetHeight(RH)
  local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
  r.bar = U.Rect(r, "BORDER", U.C.fg, 0.28); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
  r.sel = U.Box(r, { r = 4, line = U.C.epic }); if r.sel.edgeFrame then r.sel.edgeFrame:Hide() end
  r.rank = U.Text(r, "mono", 12, U.C.muted); r.rank:SetPoint("RIGHT", r, "LEFT", 34, U.DY(r.rank))
  r.name = U.Text(r, "sansB", 14, U.C.fg); r.name:SetPoint("LEFT", r, "LEFT", 44, U.DY(r.name))
  r.note = U.Text(r, "sans", 13, U.C.pvp); r.note:SetPoint("LEFT", r.name, "RIGHT", 10, 0)
  r.c3 = U.Text(r, "mono", 13, U.C.muted); r.c3:SetPoint("RIGHT", r, "RIGHT", -10, U.DY(r.c3))
  r.c2 = U.Text(r, "mono", 13, U.C.muted); r.c2:SetPoint("RIGHT", r, "RIGHT", -62, U.DY(r.c2))
  r.c1 = U.Text(r, "mono", 13, U.C.fg); r.c1:SetPoint("RIGHT", r, "RIGHT", -150, U.DY(r.c1))
  r:SetScript("OnClick", function() if onClick then onClick(this) end end)
  r:EnableMouseWheel(true)
  r:SetScript("OnMouseWheel", function() S.off = math.max(0, S.off - arg1); U.RefreshMeter() end)
  r:Hide()
  return r
end
local function fill(r, rank, name, col, note, c1, c2, c3, frac, picked)
  r.rank:SetText(rank or ""); r.name:SetText(name or ""); r.name:SetTextColor(U.hex(col or U.C.fg))
  r.note:SetText(note or ""); r.c1:SetText(c1 or ""); r.c2:SetText(c2 or ""); r.c3:SetText(c3 or "")
  if frac and frac > 0 then r.bar:SetVertexColor(U.hex(col or U.C.fg)); r.bar:SetWidth(math.max(1, frac * r:GetWidth())); r.bar:Show() else r.bar:Hide() end
  if r.sel.edgeFrame then if picked then r.sel.edgeFrame:Show() else r.sel.edgeFrame:Hide() end end
  r:Show()
end

-- the right card's spell rows: ability · amount · % · hits · crit · max
local COLS = { { "Ability", 10, "LEFT" }, { "Amount", 300 }, { "%", 350 }, { "Hits", 404 }, { "Crit", 464 }, { "Max", 538 } }
local function spellRow(parent, y)
  local r = CreateFrame("Frame", nil, parent)
  r:SetPoint("TOPLEFT", 16, y); r:SetWidth(RW - 32); r:SetHeight(RH)
  local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
  r.bar = U.Rect(r, "BORDER", U.C.fg, 0.2); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
  r.c = {}
  for i, c in ipairs(COLS) do
    local fs = U.Text(r, i == 1 and "sans" or "mono", 13, i == 3 and U.C.muted or U.C.fg)
    if c[3] == "LEFT" then fs:SetPoint("LEFT", r, "LEFT", c[2], U.DY(fs)) else fs:SetPoint("RIGHT", r, "LEFT", c[2], U.DY(fs)) end
    r.c[i] = fs
  end
  r:Hide()
  return r
end

local function build(page)
  P.page = page
  -- top row: the four modes, then Post to group and the fight picker on the right
  local x = 0
  P.chips = {}
  for _, m in ipairs(MODES) do
    local key = m[1]
    local c = U.Chip(page, OG_L(m[2]), function() U.MeterMode(key) end)
    c:SetPoint("TOPLEFT", x, -1); x = x + c:GetWidth() + 6
    P.chips[key] = c
  end
  P.fightBtn = U.Button(page, "button", "", function()
    if U.InCombat() then return end
    local items = {}
    if M.cur then table.insert(items, { fightLabel(M.cur), "cur" }) end
    for i, f in ipairs(M.fights) do table.insert(items, { fightLabel(f), i }) end
    U.Menu(this, items, function(v) S.fight = (v ~= "cur") and M.fights[v] or nil; S.who = nil; S.off = 0; S.pick = 1; U.RefreshMeter() end)
  end, true)
  P.fightBtn:AlignLeft()
  P.fightBtn:SetPoint("TOPRIGHT", 0, 0)
  P.post = U.Button(page, "button", OG_L("Post to group"), function()
    local f = fight(); if not f or f == M.cur then return end
    M.Post(f, S.mode == "heal" and "heal" or "dmg", "group")
  end)
  P.post:SetPoint("RIGHT", P.fightBtn, "LEFT", -8, 0)

  P.left = card(page, 0, LW)
  P.left:EnableMouseWheel(true)
  P.left:SetScript("OnMouseWheel", function() S.off = math.max(0, S.off - arg1); U.RefreshMeter() end)
  P.rows = {}
  for i = 1, ROWS do
    P.rows[i] = barRow(P.left, LW - 32, -51 - (i - 1) * (RH + RG), function(r) if r.key then S.who = r.key; S.pick = r.idx; U.RefreshMeter() end end)
  end
  P.right = card(page, RX, RW)
  P.head = CreateFrame("Frame", nil, P.right); P.head:SetPoint("TOPLEFT", 16, -51); P.head:SetWidth(RW - 32); P.head:SetHeight(24)
  for _, c in ipairs(COLS) do
    local fs = U.Text(P.head, "sansB", 11, U.C.muted)
    if c[3] == "LEFT" then fs:SetPoint("LEFT", P.head, "LEFT", c[2], U.DY(fs)) else fs:SetPoint("RIGHT", P.head, "LEFT", c[2], U.DY(fs)) end
    fs:SetText(string.upper(OG_L(c[1])))
  end
  P.srows = {}
  for i = 1, RROWS do P.srows[i] = spellRow(P.right, -79 - (i - 1) * (RH + RG)) end
  P.note = U.Text(P.right, "sans", 12.5, U.C.muted); P.note:SetPoint("BOTTOMLEFT", 16, 16); P.note:SetWidth(RW - 32); P.note:SetJustifyH("LEFT")
end

local function clearRight()
  P.head:Hide()
  for _, r in ipairs(P.srows) do r:Hide() end
  P.right.empty:SetText(""); P.note:SetText("")
end

-- the picked player's spells
local function showSpells(f, name)
  local p = f.players[name]
  local key = S.mode == "heal" and "hs" or "sp"
  local tot = p and (S.mode == "heal" and p.heal or p.dmg) or 0
  P.right.title:SetText(name or ""); P.right.title:SetTextColor(U.hex(cls(name, p)))
  P.right.sub:SetText(p and (M.comma(tot / M.Dur(f)) .. "/s") or "")
  if not p or tot == 0 then P.right.empty:SetText(OG_L("Nothing for this player in this fight.")); return end
  P.head:Show()
  local list = {}
  for sp, s in pairs(p[key]) do table.insert(list, { sp, s }) end
  table.sort(list, function(a, b) return a[2].a > b[2].a end)
  local top = list[1] and list[1][2].a or 1
  for i, r in ipairs(P.srows) do
    local x = list[i]
    if x then
      local s = x[2]
      local v = { x[1], M.comma(s.a), math.floor(s.a * 100 / tot + 0.5) .. "%", s.n, math.floor(s.c * 100 / s.n + 0.5) .. "%", M.comma(s.max) }
      for k = 1, 6 do r.c[k]:SetText(v[k]) end
      r.bar:SetVertexColor(U.hex(cls(name, p))); r.bar:SetWidth(math.max(1, s.a / top * 200))
      r:Show()
    else r:Hide() end
  end
  if table.getn(list) > RROWS then P.note:SetText(OG_L("%s more abilities not shown.", table.getn(list) - RROWS)) end
  if S.mode == "heal" then P.note:SetText(OG_L("Healing includes overhealing.")) end
end

function U.MeterMode(m) S.mode = m; S.off = 0; S.pick = 1; U.RefreshMeter() end
function U.RefreshMeter()
  if not P.page then return end
  for k, c in pairs(P.chips) do c:SetPicked(k == S.mode) end
  local f = fight()
  P.fightBtn:SetLabel(f and fightLabel(f) or OG_L("No fights yet"))
  P.fightBtn:ClearAllPoints(); P.fightBtn:SetPoint("TOPRIGHT", 0, 0)
  for _, r in ipairs(P.rows) do r:Hide(); r.key = nil end
  clearRight()
  local L, R = P.left, P.right
  L.sub:SetText(""); R.sub:SetText(""); R.title:SetText(""); L.empty:SetText("")
  local title = ({ dmg = "Damage", heal = "Healing", dead = "Deaths", kick = "Interrupts" })[S.mode]
  L.title:SetText(OG_L(title))
  if not f then L.empty:SetText(OG_L("No fights yet. Fight something, then open this tab.")); return end
  if S.mode == "dmg" or S.mode == "heal" then
    local list, d = M.Ranked(f, S.mode), M.Dur(f)
    local total = M.Total(f, S.mode)
    L.sub:SetText(M.comma(total))
    if not list[1] then L.empty:SetText(OG_L("Nothing yet in this fight.")) end
    if not S.who or not f.players[S.who] then S.who = list[1] and list[1].name end
    S.off = math.min(S.off, math.max(0, table.getn(list) - ROWS))
    local top = list[1] and list[1].v or 1
    for i, r in ipairs(P.rows) do
      local x = list[i + S.off]
      if x then
        fill(r, i + S.off, x.name, cls(x.name, x.p), nil, M.comma(x.v), M.comma(x.v / d) .. "/s", math.floor(x.v * 100 / math.max(1, total) + 0.5) .. "%", x.v / top, x.name == S.who)
        r.key = x.name
      end
    end
    if S.who then showSpells(f, S.who) end
  elseif S.mode == "dead" then
    L.sub:SetText(table.getn(f.deaths))
    if not f.deaths[1] then L.empty:SetText(OG_L("No deaths in this fight.")) end
    for i, r in ipairs(P.rows) do
      local x = f.deaths[i + S.off]
      if x then fill(r, M.clock(x.t), x.name, cls(x.name), x.hit and x.hit.spell or "", x.hit and M.comma(x.hit.amt) or "", nil, nil, nil, i + S.off == S.pick); r.key, r.idx = x.name, i + S.off end
    end
    local x = f.deaths[S.pick]
    R.title:SetText(OG_L("Death"))
    if x then
      R.empty:SetText(x.hit and OG_L("%s died at %s. Last hit: %s for %s from %s.", x.name, M.clock(x.t), x.hit.spell, M.comma(x.hit.amt), x.hit.src)
        or OG_L("%s died at %s.", x.name, M.clock(x.t)))
    end
  else
    L.sub:SetText(table.getn(f.kicks))
    if not f.kicks[1] then L.empty:SetText(OG_L("No interrupts in this fight.")) end
    local per = {}
    for i, r in ipairs(P.rows) do
      local x = f.kicks[i + S.off]
      if x then fill(r, M.clock(x.t), x.name, cls(x.name), (x.spell or "") .. " · " .. (x.foe or ""), nil, nil, nil, nil, false) end
    end
    for _, x in ipairs(f.kicks) do per[x.name] = (per[x.name] or 0) + 1 end
    R.title:SetText(OG_L("Interrupts by player"))
    local list = {}
    for n, c in pairs(per) do table.insert(list, { n, c }) end
    table.sort(list, function(a, b) return a[2] > b[2] end)
    local lines = {}
    for _, x in ipairs(list) do table.insert(lines, x[1] .. "  " .. x[2]) end
    R.empty:SetText(table.concat(lines, "\n"))
  end
end

U.AddTab("meter", "Meter", build, function() U.RefreshMeter() end)

-- the tab follows new fights; while it is open it shows the current fight every 2 s
M.OnNewFight = function() if P.page and P.page:IsVisible() then if S.fight == nil then S.who = nil end; U.RefreshMeter() end end
local tick = 0
M.OnTick = function()
  tick = tick + 1
  if math.mod(tick, 2) == 0 and M.cur and S.fight == nil and P.page and P.page:IsVisible() then U.RefreshMeter() end
end

-- ---------- the pop-up after a boss fight ----------
local pop
function M.ShowPop(f)
  if not pop then
    pop = CreateFrame("Button", "OctoGear_MeterPop", UIParent)
    pop:SetWidth(320); pop:SetHeight(150)
    pop:SetPoint("TOP", UIParent, "TOP", 0, -120)
    pop:SetFrameStrata("HIGH")
    U.Box(pop, { r = 8, fill = U.C.panel, line = U.C.line })
    pop.title = U.Text(pop, "sc", 15, U.C.boss); pop.title:SetPoint("TOPLEFT", 14, -12); pop.title:SetWidth(260); pop.title:SetJustifyH("LEFT")
    pop.sub = U.Text(pop, "mono", 12, U.C.muted); pop.sub:SetPoint("TOPLEFT", 14, -34)
    pop.rows = {}
    for i = 1, 3 do
      local r = CreateFrame("Frame", nil, pop)
      r:SetPoint("TOPLEFT", 14, -56 - (i - 1) * 24); r:SetWidth(292); r:SetHeight(20)
      local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
      r.bar = U.Rect(r, "BORDER", U.C.fg, 0.28); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
      r.name = U.Text(r, "sansB", 13, U.C.fg); r.name:SetPoint("LEFT", 8, U.DY(r.name))
      r.v = U.Text(r, "mono", 12, U.C.fg); r.v:SetPoint("RIGHT", -8, U.DY(r.v))
      pop.rows[i] = r
    end
    pop.hint = U.Text(pop, "sans", 12, U.C.muted); pop.hint:SetPoint("BOTTOMLEFT", 14, 10)
    pop.hint:SetText(OG_L("Click to open the meter."))
    local x = U.Text(pop, "sans", 16, U.C.muted); x:SetPoint("TOPRIGHT", -12, -8); x:SetText("×")
    pop:SetScript("OnClick", function() this:Hide(); if OG_OpenWindow then OG_OpenWindow("meter") end end)
    pop:SetScript("OnUpdate", function() this.left = (this.left or 0) - arg1; if this.left <= 0 then this:Hide() end end)
  end
  local list, d = M.Ranked(f, "dmg"), M.Dur(f)
  pop.title:SetText(f.name or "")
  pop.sub:SetText(M.MyLine(f) and string.gsub(M.MyLine(f), "^.-: ", M.clock(d) .. " · ") or M.clock(d))
  local top = list[1] and list[1].v or 1
  for i, r in ipairs(pop.rows) do
    local x = list[i]
    if x then
      r.name:SetText(i .. ". " .. x.name); r.name:SetTextColor(U.hex(cls(x.name, x.p)))
      r.v:SetText(M.comma(x.v / d) .. "/s")
      r.bar:SetVertexColor(U.hex(cls(x.name, x.p))); r.bar:SetWidth(math.max(1, x.v / top * 292)); r:Show()
    else r:Hide() end
  end
  pop.left = 15
  pop:Show()
end
