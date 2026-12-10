-- OctoGear live meter window (7.0 test, O47). 10 Dec (Geo): no tab, a small window that shows while you fight,
-- like ShaguDPS, GreedMeter and Caw (own code). Your group and pets; players nearby with the Settings switch.
-- Head: mode ▾ (Damage, Healing) · segment ▾ (Current, Overall) · chat icon · person icon · ×. Foot: fight · time · Clear.
-- Geo 10 Dec: only damage and healing live; interrupts and dispels stay in the log (Fights) for now.
-- Opens by itself when a fight starts in a group, dungeon, raid, battleground or on a world boss (Geo, 10 Dec).
-- Rows: class-colour bars, total · per second · share. Hover a bar for the top spells; click it for the Fights tab.
local U = OG_UI
local M = OG_Meter
if not (U and U.Box and M) then return end
local W, ROWS, RH, PAD = 280, 8, 20, 6
local MODES = { "dmg", "heal" }
local MODE_NAME = { dmg = "Damage", heal = "Healing" }
local V = M.view
local win, rows, off = nil, {}, 0
local byCombat = false   -- shown by the start of a fight (hides when it ends) or by you (stays)

local DIR = U.DIR or "Interface\\AddOns\\OctoGear\\"

-- an icon button (chat, person): 24 px box, a 14 px white icon tinted muted or on (purple)
local function iconBtn(parent, tex, onClick)
  local b = CreateFrame("Button", nil, parent)
  b:SetWidth(24); b:SetHeight(24)
  b.bx = U.Box(b, { r = 6, fill = U.C.bg, line = U.C.line })
  b.ic = b:CreateTexture(nil, "OVERLAY")
  b.ic:SetWidth(14); b.ic:SetHeight(14); b.ic:SetPoint("CENTER", b, "CENTER", 0, 0)
  b.ic:SetTexture(DIR .. "tex\\" .. tex .. ".tga")
  b:SetScript("OnClick", function() onClick(this) end)
  b:SetScript("OnEnter", function() if this.tipT then U.TipRows(this, this.tipT) end end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  function b:SetOn(on) self.ic:SetVertexColor(U.hex(on and U.C.epic or U.C.muted)) end
  b:SetOn(false)
  return b
end

-- the meter's own small drop-down list (OctoGear's list lives in the main window, which may be closed)
local drop
local function dropList(anchor, items, pick)
  if drop and drop:IsShown() and drop.anchor == anchor then drop:Hide(); return end
  if not drop then
    drop = CreateFrame("Frame", nil, win)
    drop:SetFrameLevel(win:GetFrameLevel() + 20)
    U.Box(drop, { r = 6, fill = U.C.panel, line = U.C.line })
    drop:EnableMouse(true)
    drop.rows = {}
  end
  drop.anchor = anchor
  local wmax = 110
  for i, it in ipairs(items) do
    local r = drop.rows[i]
    if not r then
      r = CreateFrame("Button", nil, drop)
      r:SetHeight(22)
      r.hl = U.Rect(r, "BACKGROUND", U.C.bg); r.hl:SetAllPoints(r); r.hl:Hide()
      r.fs = U.Text(r, "sans", 12.5, U.C.fg); r.fs:SetPoint("LEFT", r, "LEFT", 8, U.DY(r.fs))
      r:SetScript("OnEnter", function() this.hl:Show() end)
      r:SetScript("OnLeave", function() this.hl:Hide() end)
      r:SetPoint("TOPLEFT", drop, "TOPLEFT", 4, -4 - (i - 1) * 22)
      drop.rows[i] = r
    end
    r.fs:SetText(it[1]); r.fs:SetTextColor(U.hex(it[4] and U.C.muted or (it[3] and U.C.epic or U.C.fg)))
    local v, offItem = it[2], it[4]
    r:SetScript("OnClick", function() if offItem then return end drop:Hide(); pick(v) end)
    r:SetScript("OnEnter", function() if not offItem then this.hl:Show() end end)
    wmax = math.max(wmax, U.BoxW(r.fs, it[1], 8) + 8)
    r:Show()
  end
  for i = table.getn(items) + 1, table.getn(drop.rows) do drop.rows[i]:Hide() end
  for i = 1, table.getn(items) do drop.rows[i]:SetWidth(wmax) end
  drop:SetWidth(wmax + 8); drop:SetHeight(table.getn(items) * 22 + 8)
  drop:ClearAllPoints(); drop:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -2)
  drop:Show()
end
M.DropShown = function() return drop and drop:IsShown() end

local function short(n)
  if n >= 1000000 then return string.format("%.1fm", n / 1000000) end
  if n >= 1000 then return string.format("%.1fk", n / 1000) end
  return tostring(math.floor(n + 0.5))
end
local function fight() if V.seg == "all" then return M.all end return M.cur or M.fights[1] end
local function me() return UnitName("player") end

-- a small boxed word button in the head
local function box(parent, onClick, arrow)
  local b = CreateFrame("Button", nil, parent)
  b:SetHeight(24)
  b.bx = U.Box(b, { r = 6, fill = U.C.bg, line = U.C.line })
  b.fs = U.Text(b, "sans", 12.5, U.C.fg)
  if arrow then
    b.fs:SetPoint("LEFT", b, "LEFT", 8, U.DY(b.fs))
    b.ar = b:CreateTexture(nil, "OVERLAY"); b.ar:SetWidth(8); b.ar:SetHeight(8)
    b.ar:SetTexture(DIR .. "tex\\arrow.tga"); b.ar:SetVertexColor(U.hex(U.C.fg))
    b.ar:SetPoint("LEFT", b.fs, "RIGHT", 5, -1)
  else b.fs:SetPoint("CENTER", b, "CENTER", 0, U.DY(b.fs)) end
  b:SetScript("OnClick", function() onClick(this, arg1) end)
  function b:Set(text, on)
    self.fs:SetText(text); self:SetWidth(U.BoxW(self.fs, text, 8) + (self.ar and 13 or 0))
    self.fs:SetTextColor(U.hex(on and U.C.fg or U.C.muted))
  end
  return b
end

local function tip(r)
  local f = fight()
  local p = f and r.key and f.players[r.key]
  if not p or not GameTooltip.AddLine then return end
  local heal = V.mode == "heal"
  local list, tot = {}, heal and p.heal or p.dmg
  for sp, s in pairs(heal and p.hs or p.sp) do table.insert(list, { sp, s.a }) end
  table.sort(list, function(a, b) return a[2] > b[2] end)
  GameTooltip:SetOwner(r, "ANCHOR_LEFT")
  GameTooltip:SetText(r.key, U.hex(U.CLASS[p.class or ""] or U.C.fg))
  GameTooltip:AddLine(OG_L(MODE_NAME[V.mode]) .. " " .. M.comma(tot) .. " · " .. M.comma(tot / M.Dur(f)) .. "/s", 0.6, 0.63, 0.71)
  for i = 1, math.min(6, table.getn(list)) do
    local x = list[i]
    if GameTooltip.AddDoubleLine then
      GameTooltip:AddDoubleLine(x[1], M.comma(x[2]) .. "  " .. math.floor(x[2] * 100 / math.max(1, tot) + 0.5) .. "%", 0.9, 0.91, 0.95, 0.9, 0.91, 0.95)
    end
  end
  GameTooltip:AddLine(OG_L("Click: open Fights."), 0.6, 0.63, 0.71)
  GameTooltip:Show()
end

local function build()
  win = CreateFrame("Frame", "OctoGear_Meter", UIParent)
  win:SetWidth(W); win:SetHeight(PAD + 26 + 4 + ROWS * (RH + 2) + 6 + 1 + 5 + 22 + PAD)
  win:SetFrameStrata("MEDIUM")
  U.Box(win, { r = 8, fill = U.C.panel, line = U.C.line })
  local pos = M.DB().pos
  if pos then win:SetPoint(pos[1], UIParent, pos[1], pos[2], pos[3]) else win:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -24, 220) end
  win:EnableMouse(true)
  if win.SetMovable then win:SetMovable(true); win:RegisterForDrag("LeftButton") end
  win:SetScript("OnDragStart", function() this:StartMoving() end)
  win:SetScript("OnDragStop", function()
    this:StopMovingOrSizing()
    local p, _, _, x, y = this:GetPoint(1)
    M.DB().pos = { p or "CENTER", x or 0, y or 0 }
  end)
  win:EnableMouseWheel(true)
  win:SetScript("OnMouseWheel", function() off = math.max(0, off - arg1); M.Redraw() end)

  win.mode = box(win, function(b)
    local items = {}
    for _, m in ipairs(MODES) do table.insert(items, { OG_L(MODE_NAME[m]), m, m == V.mode }) end
    dropList(b, items, function(v) V.mode = v; off = 0; M.Redraw() end)
  end, true)
  win.mode:SetPoint("TOPLEFT", PAD, -PAD)
  win.seg = box(win, function(b)
    dropList(b, { { OG_L("Current"), "cur", V.seg == "cur" }, { OG_L("Overall"), "all", V.seg == "all" } },
      function(v) V.seg = v; off = 0; M.Redraw() end)
  end, true)
  win.seg:SetPoint("LEFT", win.mode, "RIGHT", 4, 0)
  win.x = box(win, function() win:Hide(); byCombat = false end)
  win.x:SetPoint("TOPRIGHT", -PAD, -PAD); win.x:Set("×", false)
  -- who: the whole raid or party (default), your raid group (in a raid), or only you (Geo, 10 Dec)
  win.me = iconBtn(win, "person", function(b)
    local items = { { OG_L("Everyone"), "all", V.who == "all" } }
    -- My group is always listed; outside a raid it is grey (a party is already your group)
    table.insert(items, { OG_L("My group"), "sub", V.who == "sub", not M.InRaid() })
    table.insert(items, { OG_L("Only me"), "me", V.who == "me" })
    dropList(b, items, function(v) V.who = v; off = 0; M.Redraw() end)
  end)
  win.me:SetPoint("RIGHT", win.x, "LEFT", -4, 0)
  win.me.tipT = { OG_L("Who"), OG_L("Everyone, your raid group, or only you.") }
  win.post = iconBtn(win, "chat", function()
    local f = fight()
    if not f then return end
    M.Post(f, V.mode == "heal" and "heal" or "dmg", (IsShiftKeyDown and IsShiftKeyDown()) and nil or "group")
  end)
  win.post:SetPoint("RIGHT", win.me, "LEFT", -4, 0)
  win.post.tipT = { OG_L("Post to chat"), OG_L("Raid or party. Shift-click: only your own chat.") }

  for i = 1, ROWS do
    local r = CreateFrame("Button", nil, win)
    r:SetPoint("TOPLEFT", PAD, -(PAD + 26 + 4) - (i - 1) * (RH + 2)); r:SetWidth(W - 2 * PAD); r:SetHeight(RH)
    local bg = U.Rect(r, "BACKGROUND", U.C.bg); bg:SetAllPoints(r)
    r.bar = U.Rect(r, "BORDER", U.C.fg, 0.45); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetPoint("BOTTOMLEFT", 0, 0)
    r.sel = U.Box(r, { r = 3, line = U.C.epic })
    r.l = U.Text(r, "sansB", 12.5, U.C.fg); r.l:SetPoint("LEFT", r, "LEFT", 6, U.DY(r.l))
    r.v = U.Text(r, "mono", 11, U.C.fg); r.v:SetPoint("RIGHT", r, "RIGHT", -6, U.DY(r.v))
    if r.l.SetShadowOffset then r.l:SetShadowOffset(1, -1); r.v:SetShadowOffset(1, -1) end
    r:SetScript("OnEnter", function() tip(this) end)
    r:SetScript("OnLeave", function() GameTooltip:Hide() end)
    r:SetScript("OnClick", function() if OG_OpenWindow then OG_OpenWindow("fights") end end)
    r:EnableMouseWheel(true)
    r:SetScript("OnMouseWheel", function() off = math.max(0, off - arg1); M.Redraw() end)
    rows[i] = r
  end
  -- a 1 px line between the bars and the bottom row (Geo, 10 Dec)
  win.hr = U.Rect(win, "ARTWORK", U.C.line); win.hr:SetHeight(1)
  win.hr:SetPoint("BOTTOMLEFT", win, "BOTTOMLEFT", PAD, PAD + 22 + 5); win.hr:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -PAD, PAD + 22 + 5)
  -- Clear on its own at the bottom right, like other meters (Geo, 10 Dec)
  win.clear = box(win, function() M.Reset(); off = 0; M.Redraw() end)
  win.clear:SetHeight(22); win.clear:SetPoint("BOTTOMRIGHT", -PAD, PAD); win.clear:Set(OG_L("Clear"), true)
  win.clear:SetScript("OnEnter", function() U.TipRows(this, { OG_L("Clear"), OG_L("Empties Current and Overall.") }) end)
  win.clear:SetScript("OnLeave", function() GameTooltip:Hide() end)
  win.time = U.Text(win, "mono", 11, U.C.muted); win.time:SetPoint("RIGHT", win.clear, "LEFT", -8, 0)
  win.foot = U.Text(win, "sans", 11.5, U.C.muted); win.foot:SetPoint("LEFT", win, "BOTTOMLEFT", PAD + 2, PAD + 11); win.foot:SetWidth(W - 120); win.foot:SetJustifyH("LEFT")
  win:Hide()
end

local function row(r, left, right, col, frac, mine)
  r.l:SetText(left); r.v:SetText(right or "")
  if frac and frac > 0 then r.bar:SetVertexColor(U.hex(col or U.C.fg)); r.bar:SetWidth(math.max(1, frac * (W - 2 * PAD))); r.bar:Show() else r.bar:Hide() end
  if r.sel.edgeFrame then if mine then r.sel.edgeFrame:Show() else r.sel.edgeFrame:Hide() end end
  r:Show()
end

function M.Redraw()
  if not win or not win:IsShown() then return end
  win.mode:Set(OG_L(MODE_NAME[V.mode]), true)
  win.seg:Set(V.seg == "all" and OG_L("Overall") or OG_L("Current"), true)
  if V.who == "sub" and not M.InRaid() then V.who = "all" end
  win.me:SetOn(V.who ~= "all")
  for _, r in ipairs(rows) do r:Hide(); r.key = nil end
  local f = fight()
  win.time:SetText(f and M.clock(M.Dur(f)) or "")
  if not f then win.foot:SetText(OG_L("No fight yet.")); return end
  local name = f.name
  if f.overall then name = OG_L("Overall")
  elseif f == M.cur then
    local bv = 0
    for n, v in pairs(f.foes) do if v > bv then name, bv = n, v end end
    name = name or OG_L("Current fight")
  end
  win.foot:SetText(name or "")
  local mine = me()
  do
    local list, d, total = M.Ranked(f, V.mode), M.Dur(f), M.Total(f, V.mode)
    local top = list[1] and list[1].v or 1
    local show = list
    -- the place shown is the place in the whole raid
    if V.who ~= "all" then
      show = {}
      local sg = M.SubOf(mine)
      for i, x in ipairs(list) do
        if x.name == mine or (V.who == "sub" and sg and M.SubOf(x.name) == sg) then x.rank = i; table.insert(show, x) end
      end
      if V.who == "me" then
        local mx = show[1]
        win.foot:SetText(mx and OG_L("You are #%s of %s", mx.rank, table.getn(list)) or OG_L("Nothing from you yet."))
      else win.foot:SetText(OG_L("Group %s", sg or "?") .. " · " .. (win.foot:GetText() or "")) end
    end
    off = math.min(off, math.max(0, table.getn(show) - ROWS))
    for i, r in ipairs(rows) do
      local x = show[i + off]
      if x then
        local rank = x.rank or (i + off)
        row(r, rank .. ". " .. x.name,
          short(x.v) .. "  " .. M.comma(x.v / d) .. "  " .. math.floor(x.v * 100 / math.max(1, total) + 0.5) .. "%",
          U.CLASS[(x.p and x.p.class) or M.ClassOf(x.name) or ""] or U.C.gone, x.v / top, x.name == mine)
        r.key = x.name
      end
    end
  end
  for _, r in ipairs(rows) do r.l:SetTextColor(U.hex(U.C.fg)) end
end

function M.Show(fromCombat)
  if not win then build() end
  if not win:IsShown() then byCombat = fromCombat and true or false end
  win:Show(); M.Redraw()
end
function M.Toggle()
  if win and win:IsShown() then win:Hide(); byCombat = false else M.Show(false) end
end
OG_MeterToggle = function() M.Toggle() end   -- the Fights tab button (if Geo wants one)
function M.Shown() return win and win:IsShown() end

-- only in combat (Geo, 10 Dec): it shows when a fight starts and hides when it ends, unless you opened it yourself.
-- By itself only in group content: a party or raid, a dungeon, raid or battleground, or a world boss. Solo (a dummy,
-- questing) it stays hidden; /og meter or the Fights tab opens it.
local function groupContent()
  if (GetNumRaidMembers and GetNumRaidMembers() > 0) or (GetNumPartyMembers and GetNumPartyMembers() > 0) then return true end
  local ok, inside = pcall(function() if IsInInstance then return IsInInstance() end end)
  if ok and inside then return true end
  if UnitExists and UnitExists("target") then
    if UnitClassification and UnitClassification("target") == "worldboss" then return true end
    if M.IsBoss(UnitName("target")) then return true end
  end
  return false
end
M.GroupContent = groupContent
M.OnCombat = function() if M.DB().auto ~= false and groupContent() then M.Show(true) end end
M.OnNewFight = function()
  if win and win:IsShown() then
    if byCombat then win:Hide() else M.Redraw() end
  end
end
M.OnTick = function() if win and win:IsShown() then M.Redraw() end end
