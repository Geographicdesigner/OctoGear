-- OctoGear 6.0: Settings tab (design export §10). Three equal columns, 28 px apart, 12 px between blocks:
-- Recording switches · Item scan and Status strip · DLL list (OctoGear first).
-- The switches set the same saved settings as the /og commands, without chat lines.

local U = OG_UI
local COLW = math.floor((U.BODY_W - 2 * 28) / 3)   -- 354

-- line heights of the board's text styles (CSS line-height × size), used to stack blocks like the board
U.LH = { ct = 21, nt = 17.5, lbl = 16, t14 = 17 }

local function stack(col)
  local y = 0
  return function(region, h, gap, x)
    region:ClearAllPoints()
    region:SetPoint("TOPLEFT", col, "TOPLEFT", x or 0, -y)
    if region.SetHeight and h then region:SetHeight(h) end
    y = y + h + (gap or 0)
    return y
  end
end
U.Stack = stack

local function cardTitle(parent, text) local t = U.Text(parent, "sc", 17, U.C.fg); t:SetText(OG_L(text)); return t end
local function note(parent, text) local t = U.Text(parent, "sans", 12.5, U.C.muted); t:SetText(text and text ~= "" and OG_L(text) or ""); return t end
local function label(parent, text, w)
  local t = U.Text(parent, "sansB", 12, U.C.muted); t:SetText(OG_Upper(OG_L(text))); if w then t:SetWidth(w) end; return t
end

-- 6.1.7 (O32): the update banner's texts, one place each. 6.1.8 (O33): English keys, shown through OG_L
U.T_UPD_BANNER = "Show minimap strip"   -- 6.1.7 (item 14): one switch for the whole strip
-- 6.1.7 (item 14): with the strip off, these go to chat (one place each, for French later)
U.T_STRIP_REC = "Recording \"%s\" (since %s)."
U.T_STRIP_PAUSE = "Paused \"%s\" at %s. It stops after 5 minutes outside."
U.T_STRIP_SCAN = "Item scan started at item %s of %s. /og stop pauses it."
U.T_UPD_CHAT = "OctoGear %s is out (you have %s). See Settings to update."
U.T_UPD_ROW = "Update %s"
U.T_UPD_YOU = "you %s"

local P = {}   -- the page's parts, filled by build
U.SettingsParts = P   -- tests

-- ---------- Recording ----------
local SWITCHES = {
  { "Gear check", "Nearby players, out of combat",
    function() return not (OctoGearDB and OctoGearDB.gearOff) end,
    function(on) if OctoGearDB then OctoGearDB.gearOff = (not on) and true or nil end end },
  { "Chat record", "Saved apart from fight logs",
    function() local a = OG_ChatState and OG_ChatState(); return a end,
    function(on) if OG_ChatSet then OG_ChatSet("on", on) end end },
  { "Chat log file", "Logs/WoWChatLog.txt",
    function() if not OG_ChatState then return false end local _, b = OG_ChatState(); return b end,
    function(on) if OG_ChatSet then OG_ChatSet("file", on) end end },
  -- 7.0 test (O47, Geo 10 Dec): the live meter counts only your group unless this is on
  { "Meter nearby", "Players outside your group too",
    function() return OctoGearDB and OctoGearDB.meter and OctoGearDB.meter.nearby and true or false end,
    function(on) if OctoGearDB then OctoGearDB.meter = OctoGearDB.meter or {}; OctoGearDB.meter.nearby = on and true or nil end end },
}

local function build(page)
  local c1 = CreateFrame("Frame", nil, page); c1:SetPoint("TOPLEFT", 0, 0); c1:SetWidth(COLW); c1:SetHeight(U.BODY_H)
  local c2 = CreateFrame("Frame", nil, page); c2:SetPoint("TOPLEFT", COLW + 28, 0); c2:SetWidth(COLW); c2:SetHeight(U.BODY_H)
  local c3 = CreateFrame("Frame", nil, page); c3:SetPoint("TOPLEFT", 2 * (COLW + 28), 0); c3:SetWidth(U.BODY_W - 2 * (COLW + 28)); c3:SetHeight(U.BODY_H)
  P.cols = { c1, c2, c3 }

  -- column 1: Recording
  local put = stack(c1)
  put(cardTitle(c1, "Recording"), U.LH.ct, 12)
  P.sw = {}
  -- 7.0 test (Geo 10 Dec: more compact): each switch is one block, name and note on the left, On · Off on the right
  for i, sw in ipairs(SWITCHES) do
    local rowF = CreateFrame("Frame", nil, c1); rowF:SetWidth(COLW)
    local idx = i
    local off = U.Chip(rowF, OG_L("Off"), function() if U.InCombat() then return end SWITCHES[idx][4](false); U.RefreshSettings() end)
    off:SetPoint("RIGHT", rowF, "RIGHT", 0, 0)
    local on = U.Chip(rowF, OG_L("On"), function() if U.InCombat() then return end SWITCHES[idx][4](true); U.RefreshSettings() end)
    on:SetPoint("RIGHT", off, "LEFT", -6, 0)
    local l = label(rowF, sw[1]); l:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, 0)
    local n = note(rowF, sw[2]); n:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, -U.LH.lbl)
    n:SetWidth(COLW - (on:GetWidth() or 0) - 6 - (off:GetWidth() or 0) - 12); n:SetJustifyH("LEFT")
    P.recBottom = put(rowF, U.LH.lbl + U.LH.nt, i < table.getn(SWITCHES) and 12 or 0)
    P.sw[i] = { on = on, off = off, note = n }
  end

  -- 7.0 test (O50, Geo 10 Dec): Dot's switches and sizes live here, never on its window
  if OG_Dot and OG_Dot.SIZES then
    local D = OG_Dot
    put(cardTitle(c1, "Dot"), U.LH.ct, 12)
    P.dot = {}
    local DSW = {
      { "Dot window", "Shows by itself when you fight; /og dot", "win" },
      { "Above health bars", "Your debuffs over the enemy bars (V)", "plates" },
    }
    for i, sw in ipairs(DSW) do
      local key = sw[3]
      local rowF = CreateFrame("Frame", nil, c1); rowF:SetWidth(COLW)
      local off = U.Chip(rowF, OG_L("Off"), function() D.DB()[key] = false; U.RefreshSettings(); if D.OnChange then D.OnChange() end end)
      off:SetPoint("RIGHT", rowF, "RIGHT", 0, 0)
      local on = U.Chip(rowF, OG_L("On"), function() D.DB()[key] = nil; U.RefreshSettings(); if D.OnChange then D.OnChange() end end)
      on:SetPoint("RIGHT", off, "LEFT", -6, 0)
      local l = label(rowF, sw[1]); l:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, 0)
      local n = note(rowF, sw[2]); n:SetPoint("TOPLEFT", rowF, "TOPLEFT", 0, -U.LH.lbl)
      n:SetWidth(COLW - (on:GetWidth() or 0) - 6 - (off:GetWidth() or 0) - 12); n:SetJustifyH("LEFT")
      put(rowF, U.LH.lbl + U.LH.nt, 12)
      P.dot[key] = { on = on, off = off }
    end
    -- sizes: three chips each, in px (like Speed above)
    local SZ = { { "Icon size", "icon", 24 }, { "Window width", "width", 320 }, { "Above bars", "plate", 32 } }
    P.dotSize = {}
    for _, z in ipairs(SZ) do
      local key, def = z[2], z[3]
      local rowF = CreateFrame("Frame", nil, c1); rowF:SetWidth(COLW)
      local l = label(rowF, z[1], 120); l:SetPoint("LEFT", 0, 0)
      P.dotSize[key] = {}
      local prev
      for _, v in ipairs(D.SIZES[key]) do
        local val = v
        local ch = U.Chip(rowF, val .. " px", function()
          D.DB()[key] = (val ~= def) and val or nil; U.RefreshSettings(); if D.Redraw then D.Redraw() end
        end)
        if prev then ch:SetPoint("LEFT", prev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 126, 0) end
        prev = ch
        P.dotSize[key][val] = ch
      end
      put(rowF, 28, 8)
    end
  end

  -- column 2: Item scan, then Status strip
  put = stack(c2)
  put(cardTitle(c2, "Item scan"), U.LH.ct, 12)
  P.scanText = U.Text(c2, "sans", 14, U.C.fg); P.scanText:SetWidth(COLW)
  put(P.scanText, U.LH.t14, 12)
  local btns = CreateFrame("Frame", nil, c2); btns:SetWidth(COLW)
  local scanNew = U.Button(btns, "small", OG_L("Scan new"), function() if U.InCombat() then return end if OG_ScanNew then OG_ScanNew() end U.RefreshSettings(); U.RefreshStrip() end)
  scanNew:SetPoint("LEFT", 0, 0)
  local over = U.Button(btns, "smallgrey", OG_L("Start over"), function() if U.InCombat() then return end if OG_ScanRestart then OG_ScanRestart() end U.RefreshSettings(); U.RefreshStrip() end)
  over:SetPoint("LEFT", scanNew, "RIGHT", 8, 0)
  put(btns, 24, 12)
  local sp = CreateFrame("Frame", nil, c2); sp:SetWidth(COLW)
  local sl = label(sp, "Speed", 70); sl:SetPoint("LEFT", 0, 0)
  P.speed = {}
  local prev
  for _, n in ipairs({ 2, 4, 8 }) do
    local v = n
    local ch = U.Chip(sp, OG_L("%d / s", n), function() if OG_ScanSpeed then OG_ScanSpeed(v) end U.RefreshSettings() end)
    if prev then ch:SetPoint("LEFT", prev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 76, 0) end
    prev = ch
    P.speed[n] = ch
  end
  put(sp, 28, 12)
  -- 6.1.7 (O32, W27): 12 px to the next block, as between Minimap strip and Site upload (was 22), so the new row fits
  put(note(c2, "Items per second"), U.LH.nt, 12)
  -- 6.1.3 (spec S3, Geo 4 Dec): two blocks, Minimap strip and Site upload
  local function wrapNote(text) local n = note(c2, text); n:SetWidth(COLW); n:SetJustifyH("LEFT"); n:SetJustifyV("TOP"); return n end
  -- 6.1.4 (W27): a note takes the height of its real wrapped lines (both fit one line; they reserved two before)
  local function noteH(n) return math.max(1, U.TextLines(n, n:GetText(), COLW)) * U.LH.nt end
  put(cardTitle(c2, "Minimap strip"), U.LH.ct, 8)
  local n1 = wrapNote("Shows recording, uploads and updates."); put(n1, noteH(n1), 10)
  -- 6.1.7 (O32 + strip notices): the update and upload rows, on by default, saved for the account
  -- (OctoGearDB.stripNotices = false is off; off sends them to chat);
  -- a 28 px row (the chips' height), 6 px above the Move strip button, like the Recording switches
  local ub2 = CreateFrame("Frame", nil, c2); ub2:SetWidth(COLW)
  local ul = label(ub2, U.T_UPD_BANNER, 160); ul:SetPoint("LEFT", 0, 0)
  P.bannerOn = U.Chip(ub2, OG_L("On"), function() U.SetStripOn(true); U.RefreshSettings() end)
  P.bannerOn:SetPoint("LEFT", 166, 0)
  P.bannerOff = U.Chip(ub2, OG_L("Off"), function() U.SetStripOn(false); U.RefreshSettings() end)
  P.bannerOff:SetPoint("LEFT", P.bannerOn, "RIGHT", 6, 0)
  P.bannerRow = ub2
  put(ub2, 28, 6)
  local mb = CreateFrame("Frame", nil, c2); mb:SetWidth(COLW)
  P.move = U.Button(mb, "button", OG_L("Move strip"), function()
    U.stripUnlocked = not U.stripUnlocked
    P.move:SetLabel(OG_L(U.stripUnlocked and "Done" or "Move strip"))
    P.move.lit = U.stripUnlocked; P.move:Paint()
    if U.RefreshStrip then U.RefreshStrip() end
  end)
  P.move:SetPoint("LEFT", 0, 0)
  put(mb, 30, 12)

  put(cardTitle(c2, "Site upload"), U.LH.ct, 8)
  local n2 = wrapNote("Saves your gear, bags, bank and talents for the site."); put(n2, noteH(n2), 10)
  local sb = CreateFrame("Frame", nil, c2); sb:SetWidth(COLW)
  P.save = U.Button(sb, "button", OG_L("Save now"), function() if U.InCombat() then return end if OG_SaveAll then OG_SaveAll() end end)
  P.save:SetPoint("LEFT", 0, 0)
  put(sb, 30, 10)
  P.lastUp = note(c2, "")
  P.col2Bottom = put(P.lastUp, U.LH.nt, 0)

  -- column 3: DLL
  put = stack(c3)
  put(cardTitle(c3, "DLL"), U.LH.ct, 8)
  P.dll = {}
  for i = 1, 7 do
    local r = CreateFrame("Frame", nil, c3); r:SetWidth(c3:GetWidth())
    U.HLine(r, 35, U.C.rowline)
    r.tag = U.Tag(r); r.tag:SetPoint("LEFT", 0, 0)
    r.name = U.Text(r, "sans", 14, U.C.fg)
    r.ver = U.Text(r, "mono", 13, U.C.ver); r.ver:SetPoint("RIGHT", 0, 0); r.ver:SetJustifyH("RIGHT")
    put(r, 36, 0)
    P.dll[i] = r
  end

  -- 6.1.5 (O27, O24): under the DLL list (placed under its last row in U.RefreshSettings): the Update button, then
  -- Window size. One frame so it follows the list when it has fewer rows.
  local X3 = CreateFrame("Frame", nil, c3); X3:SetWidth(c3:GetWidth())
  P.c3x = X3
  local xput = stack(X3)
  local ub = CreateFrame("Frame", nil, X3); ub:SetWidth(c3:GetWidth())
  P.upd = U.Button(ub, "update", OG_L("Up to date"), function() if U.ShowUpdateBox then U.ShowUpdateBox() end end)
  P.upd:SetPoint("LEFT", 0, 0)
  xput(ub, 30, 12)
  xput(cardTitle(X3, "Window size"), U.LH.ct, 8)
  P.size = U.SizeSlider(X3, c3:GetWidth())
  xput(P.size, 24, 12)
  -- 6.1.8 (O33): Language, saved for the account (OctoGearDB.lang; nil = Auto, follows the game client).
  -- It applies after a reload: the window's words are set when it's made. One row like the switches (label, chips);
  -- after a change, a "Reload" button takes the label's place until the reload (the column has no room for a line).
  local lr = CreateFrame("Frame", nil, X3); lr:SetWidth(c3:GetWidth())
  local ll = label(lr, "Language", 80); ll:SetPoint("LEFT", 0, 0)
  P.langLbl = ll
  P.lang = {}
  local lprev
  for _, o in ipairs({ { "auto", OG_L("Auto") }, { "en", "English" }, { "fr", "Français" } }) do
    local v = o[1]
    local ch = U.Chip(lr, o[2], function()
      if type(OctoGearDB) == "table" then OctoGearDB.lang = (v ~= "auto") and v or nil end
      U.RefreshSettings()
    end)
    if lprev then ch:SetPoint("LEFT", lprev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 86, 0) end
    lprev = ch
    P.lang[v] = ch
  end
  X3.h = xput(lr, 28, 0)
  P.reload = U.Button(lr, "small", OG_L("Reload"), function() if U.InCombat() then return end if ReloadUI then ReloadUI() end end)
  P.reload:SetPoint("LEFT", 0, 0); P.reload:Hide()
  P.reload.tip, P.reload.tipLine = OG_L("Language"), OG_L("Applies after a reload.")
  X3:SetHeight(X3.h)

  -- 6.1.4 (spec S5, Geo 5 Dec): Report in the left column under Recording: a section line 12 px under the
  -- last switch note, 10 px under the line, 6 px between its rows (it was under the DLL list)
  local W3 = COLW
  P.repLine = U.Rect(c1, "BORDER", U.C.line); P.repLine:SetHeight(1); P.repLine:SetWidth(COLW)
  P.repLine:SetPoint("TOPLEFT", c1, "TOPLEFT", 0, -(P.recBottom + 12))
  local R = CreateFrame("Frame", nil, c1); R:SetWidth(W3); R:SetHeight(200)
  P.rep = R
  R.top = P.recBottom + 12 + 1 + 10
  R:SetPoint("TOPLEFT", c1, "TOPLEFT", 0, -R.top)
  local rput = stack(R)
  rput(cardTitle(R, "Report"), U.LH.ct, 6)
  R.note = note(R, "A file of the spells and items OctoGear saw, for Geomaster.")
  R.note:SetWidth(W3); R.note:SetJustifyH("LEFT"); R.note:SetJustifyV("TOP")
  -- W27: the note's real wrapped height
  R.noteH = math.max(1, U.TextLines(R.note, R.note:GetText(), W3)) * U.LH.nt
  rput(R.note, R.noteH, 6)
  R.btn = U.Button(R, "small", OG_L("Make report"), function()
    if U.InCombat() then return end
    if OG_Report then OG_Report() end
    U.RefreshReportBlock()
  end)
  rput(R.btn, 24, 6)
  R.lbl = label(R, "Saved to · game folder")
  rput(R.lbl, U.LH.lbl, 6)
  R.box = CreateFrame("Frame", nil, R); R.box:SetWidth(W3)
  U.Box(R.box, { r = 6, fill = U.C.panel, line = U.C.line })
  R.path = U.Text(R.box, "mono", 12, U.C.fg); R.path:SetJustifyH("LEFT")
  R.path:SetWidth(W3 - 2 * 10 - 2); R.path:SetHeight(16)
  R.path:SetPoint("LEFT", 10 + 1, U.DY(R.path))
  R.box:EnableMouse(true)
  R.box:SetScript("OnEnter", function()
    if not R.pathCut then return end
    GameTooltip:SetOwner(this, "ANCHOR_TOPLEFT"); GameTooltip:SetText(R.pathFull or "", 1, 1, 1, 1, true); GameTooltip:Show()
  end)
  R.box:SetScript("OnLeave", function() GameTooltip:Hide() end)
  rput(R.box, 28, 6)
  -- the saved-file case: "Type /reload first" on the label's row, at the right (the column has no room for a line)
  R.hint = note(R, "Type /reload first"); R.hint:SetJustifyH("RIGHT")
  R.hint:SetPoint("RIGHT", R.lbl, "LEFT", W3, 0); R.hint:Hide()
  R.last = note(R, "")
  R.last:SetWidth(W3); R.last:SetJustifyH("LEFT")
  R.y = rput(R.last, U.LH.nt, 0)
  R:SetHeight(R.y)
  P.col1Bottom = R.top + R.y
  -- while a report runs: "Making… 40%", a few times a second
  R.tick = 0
  R:SetScript("OnUpdate", function()
    this.tick = this.tick + (arg1 or 0)
    if this.tick < 0.25 then return end
    this.tick = 0
    local running = OG_ReportState and OG_ReportState()
    if running or this.wasRunning then U.RefreshReportBlock() end
    this.wasRunning = running
  end)
end

-- 6.1.2 (addendum 9 §4): the Report block's button, path and last line
function U.RefreshReportBlock()
  local R = P.rep
  if not R then return end
  local running, pct, waiting = false, 0, false
  if OG_ReportState then running, pct, waiting = OG_ReportState() end
  R.btn:SetLabel(running and OG_L("Making… %d%%", pct or 0) or OG_L("Make report"))
  if U.InCombat() then R.btn:SetOff(true, OG_L("Waits until combat ends"))
  else R.btn:SetOff(running, OG_L("Making the report")) end
  local path, how = "—", "saved"
  if OG_ReportTarget then path, how = OG_ReportTarget() end
  R.pathFull = path
  R.path:SetText(path)
  R.pathCut = U.LabelW(R.path, path) > (R.path:GetWidth() or 0)
  -- the saved-file case: the game writes it at /reload or logout
  if how == "saved" then R.hint:Show() else R.hint:Hide() end
  local L = type(OctoGearDB) == "table" and OctoGearDB.reportLast
  if type(L) == "table" and L.t then
    R.last:SetText(OG_L("Last: %s %s · %s spells · %s items · %s missing icons", U.Day(L.t), date("%H:%M", L.t),
      U.Comma(L.s or 0), U.Comma(L.i or 0), U.Comma(L.m or 0)))
  else R.last:SetText(OG_L("No report yet")) end
end

-- ---------- refresh ----------
local function dllRows()
  local I = OG_ClientInfo and OG_ClientInfo() or {}
  local rows = {}
  local mine, newer = U.Version(), U.NewerVersion and U.NewerVersion()
  if newer then table.insert(rows, { "update", OG_Upper(OG_L("Update")), "OctoGear", mine .. " → " .. newer })
  else table.insert(rows, { "ok", "OK", "OctoGear", mine }) end
  local function mod(name, v) if v then table.insert(rows, { "ok", "OK", name, v }) else table.insert(rows, { "missing", OG_Upper(OG_L("Missing")), name, "" }) end end
  mod("SuperWoW", I.superwow)
  mod("UnitXP Service Pack 3", I.unitxp)
  mod("Nampower", I.nampower)
  local sm = I.supermacro
  if sm and not buffed then sm = nil end   -- only the Turtle WoW SuperMacro counts
  if sm then sm = string.gsub(sm, " %(.*%)$", "") end
  mod("SuperMacro (Turtle WoW)", sm)
  mod(OG_L("Game client"), I.client)
  return rows
end
U.DllRows = dllRows

function U.RefreshSettings()
  if not P.sw then return end
  if P.bannerOn then local on = U.StripOn(); P.bannerOn:SetPicked(on); P.bannerOff:SetPicked(not on) end
  for i, sw in ipairs(SWITCHES) do
    local on = sw[3]() and true or false
    P.sw[i].on:SetPicked(on); P.sw[i].off:SetPicked(not on)
  end
  if P.dot and OG_Dot then
    local d = OG_Dot.DB()
    for key, c in pairs(P.dot) do local on = d[key] ~= false; c.on:SetPicked(on); c.off:SetPicked(not on) end
    local cur = { icon = OG_Dot.IconSize(), width = OG_Dot.Width(), plate = OG_Dot.PlateSize() }
    for key, chips in pairs(P.dotSize) do for v, ch in pairs(chips) do ch:SetPicked(v == cur[key]) end end
  end
  local sc = OG_ScanInfo and OG_ScanInfo()
  if sc then
    if sc.running then P.scanText:SetText(OG_L("Scan %s / %s", U.Comma(sc.pos), U.Comma(sc.total)))
    elseif sc.finished then P.scanText:SetText(OG_L("Finished %s · %s items in the list", U.Day(sc.finished), U.Comma(sc.total)))
    else P.scanText:SetText(OG_L("%s items in the list", U.Comma(sc.total))) end
    for n, ch in pairs(P.speed) do ch:SetPicked(sc.rate == n) end
  end
  local st = OG_StatusRead and OG_StatusRead()
  local word = st and ({ ok = "Last upload: done · %s", failed = "Last upload: failed · %s", pending = "Last upload: pending · %s" })[st.state]
  P.lastUp:SetText(st and word and OG_L(word, date("%H:%M", st.t)) or "")
  local rows = dllRows()
  local shown = 0
  for i, r in ipairs(P.dll) do
    local d = rows[i]
    if d then
      r.tag:Set(d[1], d[2])
      r.name:ClearAllPoints(); r.name:SetPoint("LEFT", r.tag, "RIGHT", 10, 0)
      r.name:SetText(d[3]); r.ver:SetText(d[4]); r:Show()
      shown = i
    else r:Hide() end
  end
  P.col3Bottom = U.LH.ct + 8 + shown * 36
  -- 6.1.5 (O27): "Update to <version>" (red, filled) only when a newer version was heard from other players
  if P.c3x then
    P.c3x:ClearAllPoints(); P.c3x:SetPoint("TOPLEFT", P.cols[3], "TOPLEFT", 0, -(P.col3Bottom + 12))
    local newer = U.NewerVersion and U.NewerVersion()
    if newer then P.upd:SetLabel(OG_L("Update to %s", newer)); P.upd:SetOff(false)
    else P.upd:SetLabel(OG_L("Up to date")); P.upd:SetOff(true, OG_L("No newer version seen from other players")) end
    P.upd.newer = newer; P.upd:Paint()
    P.size:SetValue(U.SizePct())
    local lv = type(OctoGearDB) == "table" and OctoGearDB.lang
    if lv ~= "en" and lv ~= "fr" then lv = "auto" end
    for v, ch in pairs(P.lang or {}) do ch:SetPicked(v == lv) end
    -- a language other than the one shown: "Reload now" under the row
    local want = (lv == "auto") and ((GetLocale and GetLocale() == "frFR") and "fr" or "en") or lv
    if P.reload then
      if want ~= OG_Lang() then P.reload:Show(); P.langLbl:Hide() else P.reload:Hide(); P.langLbl:Show() end
    end
    P.col3Bottom = P.col3Bottom + 12 + P.c3x.h
  end
  if P.rep then U.RefreshReportBlock() end
end

-- ---------- About (addendum 6 §7): at the bottom, full width, a section line above ----------
-- 6.1.4 (S6, Geo 5 Dec): one line. (S6a) the estimated-weights line is its own block under it.
-- (W27) every text takes its measured height and the block grows upward from the bottom.
U.ABOUT = "Gear help for Octo WoW: what to wear, what to get, and how your fights went."   -- O43 sample (Geo OK)
local ABOUT_LH, EST_LH = 20, 20
local function about(page)
  local W = U.BODY_W
  local txt = U.Text(page, "sans", 14, U.C.fg)
  txt:SetWidth(W); txt:SetJustifyH("LEFT"); txt:SetJustifyV("TOP")
  P.aboutLH = U.SetLineHeight(txt, ABOUT_LH)   -- line height 20 (the font's own line box + spacing)
  txt:SetText(OG_L(U.ABOUT))
  local t = cardTitle(page, "About"); t:SetPoint("BOTTOMLEFT", txt, "TOPLEFT", 0, 6)
  P.aboutNote = note(page, ""); P.aboutNote:SetPoint("BOTTOMLEFT", t, "BOTTOMRIGHT", 12, 2)
  local ln = U.Rect(page, "BORDER", U.C.line); ln:SetHeight(1)
  ln:SetPoint("BOTTOMLEFT", t, "TOPLEFT", 0, 12); ln:SetPoint("RIGHT", page, "RIGHT", 0, 0)
  P.aboutText, P.aboutTitle, P.aboutLine = txt, t, ln
  -- S6a: a 16 x 14 warning sign, 6 px, then the yellow text (Alegreya Sans Medium 14, line height 20), full width
  local E = CreateFrame("Frame", nil, page); E:SetWidth(W); E:SetHeight(EST_LH)
  E.sign = E:CreateTexture(nil, "ARTWORK"); E.sign:SetWidth(16); E.sign:SetHeight(14)
  E.sign:SetTexture(U.DIR .. "tex\\warn16.tga"); E.sign:SetTexCoord(0, 1, 0, 14 / 16)
  E.sign:SetVertexColor(U.hex(U.C.check))
  E.sign:SetPoint("TOPLEFT", E, "TOPLEFT", 0, -3)
  E.text = U.Text(E, "sansM", 14, U.C.check)
  E.text:SetWidth(W - 16 - 6); E.text:SetJustifyH("LEFT"); E.text:SetJustifyV("TOP")
  P.estLH = U.SetLineHeight(E.text, EST_LH)
  E.text:SetPoint("TOPLEFT", E, "TOPLEFT", 16 + 6, 0)
  E:Hide()
  P.est = E
end
-- lays the About block out from the bottom up with measured heights; returns the y (from the top) of its section line
function U.LayoutAbout(page)
  if not P.aboutText then return nil end
  local E, txt = P.est, P.aboutText
  local l = U.EstLine and U.HasGear and U.HasGear() and U.EstLine() or nil
  local estH = 0
  if l then
    E.text:SetText(l)
    estH = math.max(1, U.TextLines(E.text, l, E.text:GetWidth())) * P.estLH
    E.text:SetHeight(estH); E:SetHeight(estH)
    E:ClearAllPoints(); E:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
    E:Show()
  else E:Hide() end
  local aH = math.max(1, U.TextLines(txt, OG_L(U.ABOUT), txt:GetWidth())) * P.aboutLH
  txt:SetHeight(aH)
  txt:ClearAllPoints(); txt:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, l and (estH + 10) or 0)
  -- from the top of the page: section line, 12, title (21), 6, text, [10, estimated line]
  P.aboutTop = U.BODY_H - ((l and (estH + 10) or 0) + aH + 6 + U.LH.ct + 12 + 1)
  return P.aboutTop
end
function U.AboutLine()
  -- the data date: the player's class file for other classes (its site version starts with the build time), else Druid's
  local d = OG_DATA_DATE
  local _, me = UnitClass("player")
  local cd = me and me ~= "DRUID" and type(OG_CLASSDATA) == "table" and OG_CLASSDATA[me]
  if cd and cd.version then local _, _, n = string.find(cd.version, "^(%d+)"); if n then d = tonumber(n) end end
  return d and OG_L("OctoGear %s · by Geomaster · Data: %s", U.Version(), U.Day(d)) or OG_L("OctoGear %s · by Geomaster", U.Version())
end

U.AddTab("set", "Settings", function(pg) build(pg); about(pg) end, function()
  U.RefreshSettings()
  if P.aboutNote then P.aboutNote:SetText(U.AboutLine()) end
  if P.aboutText then U.LayoutAbout(P.aboutText:GetParent()) end
end)
