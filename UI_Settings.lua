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

local function cardTitle(parent, text) local t = U.Text(parent, "sc", 17, U.C.fg); t:SetText(text); return t end
local function note(parent, text) local t = U.Text(parent, "sans", 12.5, U.C.muted); t:SetText(text or ""); return t end
local function label(parent, text, w)
  local t = U.Text(parent, "sansB", 12, U.C.muted); t:SetText(string.upper(text)); if w then t:SetWidth(w) end; return t
end

local P = {}   -- the page's parts, filled by build

-- ---------- Recording ----------
local SWITCHES = {
  { "Gear check", "Nearby players, out of combat",
    function() return not (OctoGearDB and OctoGearDB.gearOff) end,
    function(on) if OctoGearDB then OctoGearDB.gearOff = (not on) and true or nil end end },
  { "Chat record", "Saved apart from logs",
    function() local a = OG_ChatState and OG_ChatState(); return a end,
    function(on) if OG_ChatSet then OG_ChatSet("on", on) end end },
  { "Chat log file", "Logs/WoWChatLog.txt",
    function() if not OG_ChatState then return false end local _, b = OG_ChatState(); return b end,
    function(on) if OG_ChatSet then OG_ChatSet("file", on) end end },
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
  for i, sw in ipairs(SWITCHES) do
    local rowF = CreateFrame("Frame", nil, c1); rowF:SetWidth(COLW)
    local l = label(rowF, sw[1], 130); l:SetPoint("LEFT", 0, 0)
    local idx = i
    local on = U.Chip(rowF, "On", function() if U.InCombat() then return end SWITCHES[idx][4](true); U.RefreshSettings() end)
    on:SetPoint("LEFT", 136, 0)
    local off = U.Chip(rowF, "Off", function() if U.InCombat() then return end SWITCHES[idx][4](false); U.RefreshSettings() end)
    off:SetPoint("LEFT", on, "RIGHT", 6, 0)
    put(rowF, 28, 6)
    put(note(c1, sw[2]), U.LH.nt, i < table.getn(SWITCHES) and 12 or 0)
    P.sw[i] = { on = on, off = off }
  end

  -- column 2: Item scan, then Status strip
  put = stack(c2)
  put(cardTitle(c2, "Item scan"), U.LH.ct, 12)
  P.scanText = U.Text(c2, "sans", 14, U.C.fg); P.scanText:SetWidth(COLW)
  put(P.scanText, U.LH.t14, 12)
  local btns = CreateFrame("Frame", nil, c2); btns:SetWidth(COLW)
  local scanNew = U.Button(btns, "small", "Scan new", function() if U.InCombat() then return end if OG_ScanNew then OG_ScanNew() end U.RefreshSettings(); U.RefreshStrip() end)
  scanNew:SetPoint("LEFT", 0, 0)
  local over = U.Button(btns, "smallgrey", "Start over", function() if U.InCombat() then return end if OG_ScanRestart then OG_ScanRestart() end U.RefreshSettings(); U.RefreshStrip() end)
  over:SetPoint("LEFT", scanNew, "RIGHT", 8, 0)
  put(btns, 24, 12)
  local sp = CreateFrame("Frame", nil, c2); sp:SetWidth(COLW)
  local sl = label(sp, "Speed", 70); sl:SetPoint("LEFT", 0, 0)
  P.speed = {}
  local prev
  for _, n in ipairs({ 2, 4, 8 }) do
    local v = n
    local ch = U.Chip(sp, n .. " / s", function() if OG_ScanSpeed then OG_ScanSpeed(v) end U.RefreshSettings() end)
    if prev then ch:SetPoint("LEFT", prev, "RIGHT", 6, 0) else ch:SetPoint("LEFT", 76, 0) end
    prev = ch
    P.speed[n] = ch
  end
  put(sp, 28, 12)
  put(note(c2, "Items per second"), U.LH.nt, 12 + 10)
  put(cardTitle(c2, "Status strip"), U.LH.ct, 12)
  local sb = CreateFrame("Frame", nil, c2); sb:SetWidth(COLW)
  P.move = U.Button(sb, "button", "Move", function()
    U.stripUnlocked = not U.stripUnlocked
    P.move.lit = U.stripUnlocked; P.move:Paint()
  end)
  P.move:SetPoint("LEFT", 0, 0)
  local save = U.Button(sb, "button", "Save gear", function() if U.InCombat() then return end if OG_SaveAll then OG_SaveAll() end end)
  save:SetPoint("LEFT", P.move, "RIGHT", 8, 0)
  put(sb, 30, 12)
  P.lastUp = note(c2, "")
  put(P.lastUp, U.LH.nt, 0)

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
end

-- ---------- refresh ----------
local function dllRows()
  local I = OG_ClientInfo and OG_ClientInfo() or {}
  local rows = {}
  local mine, newer = U.Version(), U.NewerVersion and U.NewerVersion()
  if newer then table.insert(rows, { "update", "UPDATE", "OctoGear", mine .. " → " .. newer })
  else table.insert(rows, { "ok", "OK", "OctoGear", mine }) end
  local function mod(name, v) if v then table.insert(rows, { "ok", "OK", name, v }) else table.insert(rows, { "missing", "MISSING", name, "" }) end end
  mod("SuperWoW", I.superwow)
  mod("UnitXP Service Pack 3", I.unitxp)
  mod("Nampower", I.nampower)
  local sm = I.supermacro
  if sm and not buffed then sm = nil end   -- only the Turtle WoW SuperMacro counts
  if sm then sm = string.gsub(sm, " %(.*%)$", "") end
  mod("SuperMacro (Turtle WoW)", sm)
  mod("Game client", I.client)
  return rows
end
U.DllRows = dllRows

function U.RefreshSettings()
  if not P.sw then return end
  for i, sw in ipairs(SWITCHES) do
    local on = sw[3]() and true or false
    P.sw[i].on:SetPicked(on); P.sw[i].off:SetPicked(not on)
  end
  local sc = OG_ScanInfo and OG_ScanInfo()
  if sc then
    if sc.running then P.scanText:SetText("Scan " .. U.Comma(sc.pos) .. " / " .. U.Comma(sc.total))
    elseif sc.finished then P.scanText:SetText("Finished " .. U.Day(sc.finished) .. " · " .. U.Comma(sc.total) .. " items in the list")
    else P.scanText:SetText(U.Comma(sc.total) .. " items in the list") end
    for n, ch in pairs(P.speed) do ch:SetPicked(sc.rate == n) end
  end
  local st = OG_StatusRead and OG_StatusRead()
  local word = st and ({ ok = "done", failed = "failed", pending = "pending" })[st.state]
  P.lastUp:SetText(st and word and ("Last upload: " .. word .. " · " .. date("%H:%M", st.t)) or "")
  local rows = dllRows()
  for i, r in ipairs(P.dll) do
    local d = rows[i]
    if d then
      r.tag:Set(d[1], d[2])
      r.name:ClearAllPoints(); r.name:SetPoint("LEFT", r.tag, "RIGHT", 10, 0)
      r.name:SetText(d[3]); r.ver:SetText(d[4]); r:Show()
    else r:Hide() end
  end
end

-- ---------- About (addendum 6 §7): at the bottom, full width, a section line above ----------
U.ABOUT = "A gear coach for Octo WoW. It shows how good your gear is for your spec, what to swap now, and what to get next and where. It also shows your fights and records your raids."
local function about(page)
  local txt = U.Text(page, "sans", 14, U.C.fg)
  txt:SetWidth(760); txt:SetJustifyH("LEFT"); txt:SetJustifyV("TOP")
  if txt.SetSpacing then txt:SetSpacing(6) end   -- line height 1.45
  txt:SetHeight(2 * 20 + 2)
  txt:SetPoint("BOTTOMLEFT", page, "BOTTOMLEFT", 0, 0)
  txt:SetText(U.ABOUT)
  local t = cardTitle(page, "About"); t:SetPoint("BOTTOMLEFT", txt, "TOPLEFT", 0, 6)
  P.aboutNote = note(page, ""); P.aboutNote:SetPoint("BOTTOMLEFT", t, "BOTTOMRIGHT", 12, 2)
  local ln = U.Rect(page, "BORDER", U.C.line); ln:SetHeight(1)
  ln:SetPoint("BOTTOMLEFT", t, "TOPLEFT", 0, 12); ln:SetPoint("RIGHT", page, "RIGHT", 0, 0)
  P.aboutText = txt
end
function U.AboutLine()
  return "OctoGear " .. U.Version() .. " · by Geomaster" .. (OG_DATA_DATE and (" · Data: " .. U.Day(OG_DATA_DATE)) or "")
end

U.AddTab("set", "Settings", function(pg) build(pg); about(pg) end, function()
  U.RefreshSettings()
  if P.aboutNote then P.aboutNote:SetText(U.AboutLine()) end
end)
