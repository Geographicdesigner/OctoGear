-- OctoGear 6.0: Fights tab (design export §9). Everything comes from the fight summaries the add-on already saves
-- after each fight (LOG.fights), so it never freezes the game. Two columns: 520 px · rest, 24 px apart.
-- Left: log drop-down (newest first), All / Bosses / Trash / Include wipes, one row per pull with a DPS bar.
-- Right: the picked fight (DPS, Time, Taken, Deaths, Consumables, damage by ability), All players, Dummy tests.
-- A wipe follows the site's rule: a boss pulled again later in the same log; the last pull counts as the kill.

local U = OG_UI
local LEFT_W = 520
local ROW_H = 36

local P = {}
-- picked = a pull you clicked (All players then counts only it; else the pulls the chips show)
local S = { log = nil, kind = "boss", wipes = false, sel = nil, picked = false, page = 0, players = false }

-- ---------- data ----------
-- 6.0.1 (addendum 2 §5): a log is named after the instance its fights were in (ZG -> Zul'Gurub); a world boss log
-- after the boss's zone. Hidden: test and dummy logs, logs with no pulls, and outdoor logs with only trash.
local RAIDZONE = { ["Molten Core"] = 1, ["Onyxia's Lair"] = 1, ["Blackwing Lair"] = 1, ["Zul'Gurub"] = 1,
  ["Ruins of Ahn'Qiraj"] = 1, ["Ahn'Qiraj"] = 1, ["Temple of Ahn'Qiraj"] = 1, ["Naxxramas"] = 1, ["Emerald Sanctum"] = 1,
  ["Karazhan"] = 1, ["Tower of Karazhan"] = 1, ["Lower Karazhan Halls"] = 1 }
function U.LogName(L)
  if not L then return "" end
  if L.inst and L.inst ~= "" then return L.inst end
  local first
  for _, f in ipairs(L.fights or {}) do
    if f.zone and f.zone ~= "" then
      if f.boss then return f.zone end
      first = first or f.zone
    end
  end
  return first or ((L.zone and L.zone ~= "") and L.zone) or L.label or "Log"
end
local function shown(L)
  if not L.fights or table.getn(L.fights) == 0 then return false end
  if string.find(string.lower((L.label or "") .. " " .. (L.inst or "")), "test") or string.find(string.lower(L.label or ""), "dummy") then return false end
  if L.inst or L.kind then return true end
  for _, f in ipairs(L.fights) do
    if f.boss or RAIDZONE[f.zone or ""] then return true end
  end
  return RAIDZONE[L.zone or ""] and true or false
end
local function logs()
  local c = U.Char()
  local out = {}
  if not c or not c.logs then return out end
  for i = table.getn(c.logs), 1, -1 do
    local L = c.logs[i]
    if shown(L) then table.insert(out, L) end
  end
  return out
end
U.FightLogs = logs

local function logLabel(L)
  return U.LogName(L) .. " · " .. U.DayTime(L.date or L.t0 or time())
end

-- marks wipes on a copy of the list: { f = fight, wipe = bool }
local function pulls(L)
  local out, lastOf = {}, {}
  for i, f in ipairs(L.fights or {}) do
    out[i] = { f = f, wipe = false }
    if f.boss then
      if lastOf[f.name] then out[lastOf[f.name]].wipe = true end
      lastOf[f.name] = i
    end
  end
  return out
end
U.FightPulls = pulls

local function dps(f) return (f.dur and f.dur > 0) and (f.dmg or 0) / f.dur or 0 end
U.FightDps = dps

local function filtered(L)
  local out = {}
  for _, p in ipairs(pulls(L)) do
    local isBoss = p.f.boss and true or false
    local ok = (S.kind == "all") or (S.kind == "boss" and isBoss) or (S.kind == "trash" and not isBoss)
    if ok and (S.wipes or not p.wipe) then table.insert(out, p) end
  end
  return out
end
U.FightFiltered = function(L, kind, wipes) local k, w = S.kind, S.wipes; S.kind, S.wipes = kind, wipes; local r = filtered(L); S.kind, S.wipes = k, w; return r end

local function summary(L)
  local bosses, seen = 0, {}
  for _, f in ipairs(L.fights or {}) do if f.boss and not seen[f.name] then seen[f.name] = true; bosses = bosses + 1 end end
  return table.getn(L.fights or {}) .. " fights · " .. bosses .. " bosses"
end
U.FightSummary = summary

-- ability icons (addendum 2 §8): your spellbook first, the main-hand weapon for auto attack, the item's icon for an
-- item effect (equipped or in your bags), then the spells the add-on saw cast (OctoGearDB.spells); else the empty square
local iconOf, bookOf, itemOf
local function spellbook()
  bookOf = {}
  if not GetSpellName or not GetSpellTexture then return end
  local i = 1
  while true do
    local n = GetSpellName(i, BOOKTYPE_SPELL or "spell")
    if not n then break end
    bookOf[n] = GetSpellTexture(i, BOOKTYPE_SPELL or "spell")
    i = i + 1
  end
end
local function items()
  itemOf = {}
  local function addLink(link, tex)
    local _, _, n = string.find(link or "", "%[(.-)%]")
    if n and tex then itemOf[n] = tex end
  end
  for slot = 1, 19 do
    if GetInventoryItemLink then addLink(GetInventoryItemLink("player", slot), GetInventoryItemTexture("player", slot)) end
  end
  for bag = 0, 4 do
    for slot = 1, (GetContainerNumSlots and GetContainerNumSlots(bag) or 0) do
      local tex = GetContainerItemInfo(bag, slot)
      addLink(GetContainerItemLink(bag, slot), tex)
    end
  end
end
function U.SpellIconReset() bookOf, itemOf = nil, nil end
function U.SpellIcon(name)
  if not name then return nil end
  if name == "Auto attack" and GetInventoryItemTexture then
    local t = GetInventoryItemTexture("player", 16)
    if t then return t end
  end
  if not bookOf then spellbook() end
  if bookOf[name] then return bookOf[name] end
  if not itemOf then items() end
  if itemOf[name] then return itemOf[name] end
  if not iconOf then
    iconOf = {}
    local sp = type(OctoGearDB) == "table" and OctoGearDB.spells or {}
    for _, s in pairs(sp) do if s.n and s.i and not iconOf[s.n] then iconOf[s.n] = s.i end end
  end
  local i = iconOf[name] or (name == "Auto attack" and iconOf["Attack"]) or nil
  if not i then return nil end
  if not string.find(i, "\\") then i = "Interface\\Icons\\" .. i end
  return i
end

-- the fight tip (addendum 1): first rule that fits, comparing only the fights in the list as shown.
-- Ties: the earlier pull wins (the addendum doesn't say; flagged for the UI chat).
local function topBy(list, val, low)
  local best, bv
  for _, p in ipairs(list) do
    local v = val(p.f)
    if not bv or (low and v < bv) or (not low and v > bv) then best, bv = p.f, v end
  end
  return best
end
local function topAbility(f)
  local n, d = nil, 0
  for name, a in pairs(f.ab or {}) do if (a.d or 0) > d or ((a.d or 0) == d and n and name < n) then n, d = name, a.d or 0 end end
  return n, d
end
function U.FightTip(list, f)
  if not f then return "" end
  if table.getn(list) >= 2 then
    if topBy(list, dps) == f then return "Your best DPS of this log." end
    if topBy(list, function(x) return x.dur or 0 end, true) == f then return "Fastest kill of this log: " .. U.Clock(f.dur) .. "." end
    if topBy(list, function(x) return x.taken or 0 end) == f then return "You took the most damage here: " .. U.Comma(f.taken or 0) .. "." end
    if topBy(list, function(x) return x.dur or 0 end) == f then return "Longest fight of this log: " .. U.Clock(f.dur) .. "." end
    if topBy(list, function(x) return table.getn(x.cons or {}) end) == f and table.getn(f.cons or {}) > 0 then
      return "Most consumables used: " .. table.getn(f.cons) .. "."
    end
  end
  local n, d = topAbility(f)
  if not n or (f.dmg or 0) <= 0 then return "" end
  return n .. " was " .. string.format("%.1f%%", d * 100 / f.dmg) .. " of your damage."
end

-- ---------- build ----------
local function build(page)
  local left = CreateFrame("Frame", nil, page); left:SetPoint("TOPLEFT", 0, 0); left:SetWidth(LEFT_W); left:SetHeight(U.BODY_H)
  local right = CreateFrame("Frame", nil, page); right:SetPoint("TOPLEFT", LEFT_W + 24, 0); right:SetPoint("BOTTOMRIGHT", 0, 0)
  P.left, P.right = left, right
  local RW = U.BODY_W - LEFT_W - 24   -- 574
  -- 6.0.1: the picked fight sits in its own frame; All players takes its place (addendum 3 §6)
  U.PlayersBuild(right, RW)
  right = CreateFrame("Frame", nil, P.right); right:SetAllPoints(P.right)
  P.view = right

  -- log drop-down + note
  P.logBtn = U.Button(left, "button", "", function()
    if U.InCombat() then return end
    local items = {}
    for _, L in ipairs(logs()) do table.insert(items, { logLabel(L), L }) end
    U.Menu(this, items, function(L) S.log = L; S.sel = nil; S.picked = false; S.page = 0; U.RefreshFights() end)
  end, true)
  P.logBtn:SetPoint("TOPLEFT", 0, 0)
  P.logNote = U.Text(left, "sans", 12.5, U.C.muted)
  P.logNote:SetPoint("LEFT", P.logBtn, "RIGHT", 10, 0)

  -- chips
  local chips = { { "All", "all" }, { "Bosses", "boss" }, { "Trash", "trash" } }
  P.chips = {}
  local prev
  for _, c in ipairs(chips) do
    local k = c[2]
    local ch = U.Chip(left, c[1], function() S.kind = k; S.sel = nil; S.picked = false; S.page = 0; U.RefreshFights() end)
    if prev then ch:SetPoint("LEFT", prev, "RIGHT", 6, 0) else ch:SetPoint("TOPLEFT", 0, -(30 + 10)) end
    prev = ch
    P.chips[k] = ch
  end
  P.wipeChip = U.Chip(left, "Include wipes", function() S.wipes = not S.wipes; S.sel = nil; S.picked = false; S.page = 0; U.RefreshFights() end)
  P.wipeChip:SetPoint("LEFT", prev, "RIGHT", 6, 0)

  -- pull rows (as many as fit)
  P.rowsTop = 30 + 10 + 28 + 10
  P.maxRows = math.floor((U.BODY_H - P.rowsTop) / ROW_H)
  P.rows = {}
  local barW = LEFT_W - 16 - 190 - 44 - 52 - 3 * 12
  for i = 1, P.maxRows do
    local r = CreateFrame("Button", nil, left)
    r:SetWidth(LEFT_W); r:SetHeight(ROW_H)
    r:SetPoint("TOPLEFT", 0, -(P.rowsTop + (i - 1) * ROW_H))
    r.sel = U.Rect(r, "BACKGROUND", U.C.picked); r.sel:SetPoint("TOPLEFT", 0, 0); r.sel:SetPoint("BOTTOMRIGHT", 0, 1); r.sel:Hide()
    U.HLine(r, ROW_H - 1, U.C.rowline)
    U.RowReact(r)
    r.name = U.Text(r, "sansM", 14, U.C.boss); r.name:SetWidth(190); r.name:SetJustifyH("LEFT")
    U.Moves(r, r.name, "LEFT", r, "LEFT", 8, 0)
    r.time = U.Text(r, "mono", 12.5, U.C.muted)
    U.Moves(r, r.time, "LEFT", r, "LEFT", 8 + 190 + 12, 0)
    r.track = CreateFrame("Frame", nil, r); r.track:SetWidth(barW); r.track:SetHeight(6)
    r.track:SetPoint("LEFT", 8 + 190 + 12 + 44 + 12, 0)
    U.Box(r.track, { r = 3, fill = U.C.rowline })
    r.bar = CreateFrame("Frame", nil, r.track); r.bar:SetPoint("TOPLEFT", 0, 0); r.bar:SetHeight(6); r.bar:SetWidth(barW)
    r.barBox = U.Box(r.bar, { r = 3, fill = U.classHex() })
    r.barW = barW
    r.dps = U.Text(r, "mono", 13, U.C.fg); r.dps:SetJustifyH("RIGHT")
    U.Moves(r, r.dps, "RIGHT", r, "RIGHT", -8, 0)
    U.OnClick(r, function() S.sel = this.fight; S.picked = true; U.RefreshFights() end)
    P.rows[i] = r
  end
  P.more = U.Button(left, "more", "", function() S.page = S.page + 1; U.RefreshFights() end)

  -- right: the picked fight
  P.title = U.Text(right, "sc", 17, U.C.boss); P.title:SetPoint("TOPLEFT", 0, 0); P.title:SetWidth(RW); P.title:SetHeight(U.LH.ct)
  P.boxes = {}
  local BW = (RW - 4 * 8) / 5
  for i, l in ipairs({ "DPS", "Time", "Taken", "Deaths", "Consumables" }) do
    local b = U.NumBox(right, BW, 52, "mono", 15, 10, 7)
    b:SetPoint("TOPLEFT", (i - 1) * (BW + 8), -(U.LH.ct + 12))
    b.lbl:SetText(l)
    P.boxes[i] = b
  end
  local y = U.LH.ct + 12 + 52 + 12
  local l1 = U.Text(right, "sansB", 12, U.C.muted); l1:SetText("DAMAGE BY ABILITY"); l1:SetPoint("TOPLEFT", 0, -y)
  local l2 = U.Text(right, "sansB", 12, U.C.muted); l2:SetText("DAMAGE · SHARE"); l2:SetPoint("TOPRIGHT", 0, -y); l2:SetJustifyH("RIGHT")
  y = y + U.LH.lbl + 12 - 6
  P.ab = {}
  for i = 1, 6 do
    local r = CreateFrame("Frame", nil, right); r:SetWidth(RW); r:SetHeight(28)
    r:SetPoint("TOPLEFT", 0, -(y + (i - 1) * 28))
    U.HLine(r, 27, U.C.rowline)
    r.icon = U.Icon(r, 22); r.icon:SetPoint("LEFT", 0, 0)
    r.name = U.Text(r, "sans", 13.5, U.C.fg); r.name:SetPoint("LEFT", 32, 0); r.name:SetWidth(RW - 22 - 80 - 52 - 30)
    r.dmg = U.Text(r, "mono", 12.5, U.C.fg); r.dmg:SetPoint("RIGHT", -(52 + 10), 0); r.dmg:SetJustifyH("RIGHT")
    r.share = U.Text(r, "mono", 12.5, U.C.muted); r.share:SetPoint("RIGHT", 0, 0); r.share:SetJustifyH("RIGHT")
    P.ab[i] = r
  end
  local tipH = U.LH.lbl + 2 + U.LH.t14
  local apH, dmH = 1 + 10 + 24, 1 + 10 + 24
  P.abRows = 6
  if y + 6 * 28 + 12 + tipH + 12 + apH + 12 + dmH > U.BODY_H then P.abRows = 5; P.ab[6]:Hide() end
  y = y + P.abRows * 28 + 12
  local tl = U.Text(right, "sansB", 12, U.C.muted); tl:SetText("TIP"); tl:SetPoint("TOPLEFT", 0, -y)
  P.tip = U.Text(right, "sans", 13.5, U.C.fg); P.tip:SetPoint("TOPLEFT", 0, -(y + U.LH.lbl + 2))
  P.tip:SetWidth(RW); P.tip:SetHeight(U.LH.t14); P.tip:SetJustifyH("LEFT")   -- one line; the game cuts it with "..."
  P.tipLbl = tl
  y = y + tipH + 12
  P.apY = y

  -- All players
  local ap = CreateFrame("Frame", nil, right); ap:SetPoint("TOPLEFT", 0, -y); ap:SetWidth(RW); ap:SetHeight(1 + 10 + 24)
  U.HLine(ap, 0, U.C.line)
  local apT = U.Text(ap, "sc", 17, U.C.fg); apT:SetText("All players"); apT:SetPoint("LEFT", 0, -5)
  P.apNote = U.Text(ap, "sans", 12.5, U.C.muted); P.apNote:SetPoint("LEFT", apT, "RIGHT", 12, 0)
  -- Load reads the log (out of combat); Stop while it reads; Show once it's read
  P.apBtn = U.Button(ap, "small", "Load", function()
    if U.PlayersLoading() then U.PlayersStop()
    elseif U.PlayersReady(S.log) then U.FightsShowPlayers(true)
    else U.PlayersLoad(S.log) end
    U.RefreshFights()
  end)
  P.apBtn:SetPoint("RIGHT", 0, -5)

  -- Dummy tests, at the bottom
  local dm = CreateFrame("Frame", nil, right); dm:SetPoint("BOTTOMLEFT", 0, 0); dm:SetWidth(RW); dm:SetHeight(1 + 10 + 24)
  U.HLine(dm, 0, U.C.line)
  local dmT = U.Text(dm, "sc", 17, U.C.fg); dmT:SetText("Dummy tests"); dmT:SetPoint("LEFT", 0, -5)
  P.dmNote = U.Text(dm, "sans", 12.5, U.C.muted); P.dmNote:SetPoint("LEFT", dmT, "RIGHT", 12, 0)
  P.dmBtn = U.Button(dm, "small", "Start", function()
    if OG_Dummy then OG_Dummy("") end
    U.RefreshFights()
  end)
  P.dmBtn:SetPoint("RIGHT", 0, -5)
end

-- ---------- refresh ----------
function U.RefreshFights()
  if not P.rows then return end
  local all = logs()
  local L = S.log
  local found = false
  for _, x in ipairs(all) do if x == L then found = true end end
  if not found then L = all[1]; S.log = L end
  for k, ch in pairs(P.chips) do ch:SetPicked(S.kind == k) end
  P.wipeChip:SetPicked(S.wipes)
  if not L then
    P.logBtn:SetLabel("No log"); P.logNote:SetText("")
    for _, r in ipairs(P.rows) do r:Hide() end
    P.more:Hide()
    P.title:SetText(""); P.tip:SetText("")
    for _, b in ipairs(P.boxes) do b.num:SetText("—") end
    for _, r in ipairs(P.ab) do r:Hide() end
  else
    P.logBtn:SetLabel(logLabel(L))
    P.logNote:SetText(summary(L))
    local list = filtered(L)
    local n = table.getn(list)
    -- rows that fit; with a "N more" button one row less
    local per = P.maxRows
    if n > per then per = math.floor((U.BODY_H - P.rowsTop - 10 - 24) / ROW_H) end
    local pages = math.max(1, math.ceil(n / per))
    if S.page >= pages then S.page = 0 end
    local first = S.page * per
    local maxD = 0
    for _, p in ipairs(list) do maxD = math.max(maxD, dps(p.f)) end
    if not S.sel and list[1] then S.sel = list[1].f end
    local shown = 0
    for i, r in ipairs(P.rows) do
      local p = (i <= per) and list[first + i] or nil
      if p then
        local f = p.f
        r.fight = f
        r.name:SetText(f.name or "Fight")
        r.name:SetTextColor(U.hex(f.boss and U.C.boss or U.C.fg))
        U.Num(r.time, U.Clock(f.dur))
        local d = dps(f)
        r.bar:SetWidth(math.max(1, maxD > 0 and r.barW * d / maxD or 1))
        r.barBox:SetFill(U.classHex())
        U.Num(r.dps, U.Comma(d))
        if S.sel == f then r.sel:Show() else r.sel:Hide() end
        r:Show()
        shown = i
      else r:Hide() end
    end
    if n > per then
      local rest = n - (first + shown)
      if rest <= 0 then rest = first end      -- last page: the button goes back to the first rows
      P.more:SetLabel(rest .. " more")
      P.more:ClearAllPoints(); P.more:SetPoint("TOPLEFT", 0, -(P.rowsTop + shown * ROW_H + 10))
      P.more:Show()
    else P.more:Hide() end

    -- the picked fight
    local f = S.sel
    if f then
      P.title:SetText(f.name or "Fight")
      P.title:SetTextColor(U.hex(f.boss and U.C.boss or U.C.fg))
      U.Num(P.boxes[1].num, U.Comma(dps(f)))
      U.Num(P.boxes[2].num, U.Clock(f.dur))
      U.Num(P.boxes[3].num, U.Comma(f.taken or 0))
      U.Num(P.boxes[4].num, tostring(table.getn(f.deaths or {})))
      U.Num(P.boxes[5].num, tostring(table.getn(f.cons or {})))
      local ab = {}
      for name, a in pairs(f.ab or {}) do if (a.d or 0) > 0 then table.insert(ab, { n = name, d = a.d }) end end
      table.sort(ab, function(a, b) return a.d > b.d end)
      local total = f.dmg or 0
      for i, r in ipairs(P.ab) do
        local a = (i <= P.abRows) and ab[i] or nil
        if a then
          r.name:SetText(a.n)
          U.Num(r.dmg, U.Comma(a.d))
          U.Num(r.share, total > 0 and string.format("%.1f%%", a.d * 100 / total) or "")
          r.icon:SetIcon(U.SpellIcon(a.n))
          r:Show()
        else r:Hide() end
      end
      P.tip:SetText(U.FightTip(list, f))
    end
  end

  -- All players: the button and note, and which view the right column shows
  if U.PlayersLoading() then
    P.apBtn:SetLabel("Stop"); P.apNote:SetText("Loading… pauses in combat")
  elseif L and U.PlayersReady(L) then
    P.apBtn:SetLabel("Show"); P.apNote:SetText(table.getn(U.PlayersRows()) .. " players")
  else
    P.apBtn:SetLabel("Load"); P.apNote:SetText(L and "Reads the log out of combat" or "")
  end
  if L then P.apBtn:SetOff(false) else P.apBtn:SetOff(true, "No log") end
  if S.players and L and U.PlayersReady(L) then
    P.view:Hide(); U.PlayersParts.frame:Show(); U.RefreshPlayers()
  else
    S.players = false; U.PlayersParts.frame:Hide(); P.view:Show()
  end

  -- dummy runs
  local c = U.Char()
  local runs = c and c.runs or {}
  local last = runs[table.getn(runs)]
  if last and last.dur and last.dur > 0 then
    P.dmNote:SetText((last.label or U.Day(last.date or time())) .. " · " .. U.Comma(last.total / last.dur))
  else P.dmNote:SetText("No runs yet") end
  P.dmBtn:SetLabel(OG_DummyRecording and OG_DummyRecording() and "Stop" or "Start")
end

-- for All players: the log and the pulls it counts (the clicked pull, else the pulls the chips show)
function U.FightsCounted()
  local L = S.log
  if not L then return nil end
  if S.picked and S.sel then return L, { S.sel } end
  local out = {}
  for _, p in ipairs(filtered(L)) do table.insert(out, p.f) end
  return L, out
end
function U.FightsShowPlayers(on) S.players = on and true or false end

U.AddTab("fights", "Fights", build, function() U.SpellIconReset(); U.RefreshFights() end)
