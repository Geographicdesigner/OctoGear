-- OctoGear 6.1.1: /og report (spec: handover-6.0/og-report.md; addendum 8 §3). One small text file a tester sends to
-- Geomaster: every spell and item OctoGear saw, with the icon the game gives it, and the icons it couldn't show.
-- Merged in on Geo's OK (4 Dec): E (OctoGear's own Lua errors), P (which fallback each part used) and N (spec list
-- items not scanned yet). No damage numbers, no chat, no gear scores, no account name.
-- Out of combat only, in small steps per frame (a coroutine that yields), so the game never freezes. Every call into
-- SuperWoW / Nampower / other add-ons is checked first and runs in pcall (addendum 7 §3).
--
-- File (tab between fields):
--   OGREPORT 1
--   who    <name> <realm> <class> <guild>
--   addon  <version> <date time> superwow=<y/n> nampower=<y/n> atlas=<name version>
--   S      <spellId or -> <name> <rank> <icon>        (spells in the saved logs' CAST lines and the spellbook)
--   I      <itemId> <name or ?> <quality> <icon>       (gear, bags, bank, consumables used in the logs)
--   M      <name> <spellId or -> <count>                (OctoGearDB.missingIcons)
--   E      <count> <file:line> <message>                (OctoGearDB.errors)
--   P      <part> <path used>                           (sources, bank, files)
--   N      <spec> <not scanned count>
--   end    <S count> <I count> <M count> <E count> <P count> <N count>

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

-- ---------- E: OctoGear's own Lua errors, caught while playing ----------
-- Only errors from OctoGear's files are kept (at most 50 different ones, with a count). The game's error handler
-- (or another add-on's) still gets every error, as before.
local MAXERR = 50
-- 6.1.5: the version, read once at load (no game call may run inside the report's coroutine, see below)
local VER = GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or nil
local function keepError(msg)
  if type(msg) ~= "string" or not string.find(msg, "OctoGear", 1, true) then return end
  if type(OctoGearDB) ~= "table" then return end
  if type(OctoGearDB.errors) ~= "table" then OctoGearDB.errors = {} end
  local E = OctoGearDB.errors
  local _, _, where, text = string.find(msg, "OctoGear\\([^:\\]+:%d+):%s*(.*)$")
  local key = (where or "?") .. "\t" .. string.sub(text or msg, 1, 200)
  local e = E[key]
  if not e then
    local n = 0
    for _ in pairs(E) do n = n + 1 end
    if n >= MAXERR then return end
    e = { w = where or "?", m = string.sub(text or msg, 1, 200), n = 0 }
    E[key] = e
  end
  e.n = e.n + 1
  e.t = time and time() or nil
  e.v = VER   -- 6.1.5: the version that hit it
end
-- 6.1.2: pfUI (and ShaguError, ShaguTweaks) load after OctoGear and put in their own error handler without passing
-- errors on, so this one was dropped and OctoGear kept only its report errors. It's now put in again once every
-- add-on has loaded (each PLAYER_ENTERING_WORLD), around whatever handler is there then: that one still gets every
-- error and shows it as before.
local mine, lastMsg, lastAt
local function hook()
  if type(seterrorhandler) ~= "function" then return end
  local prev = (type(geterrorhandler) == "function" and geterrorhandler()) or _ERRORMESSAGE
  if prev == mine then return end
  mine = function(msg)
    -- the same error once, even if another add-on's handler that passes errors on ends up around this one twice
    local now = GetTime and GetTime() or 0
    if not (msg == lastMsg and now == lastAt) then
      lastMsg, lastAt = msg, now
      pcall(keepError, msg)
    end
    if type(prev) == "function" then return prev(msg) end
  end
  seterrorhandler(mine)
end
hook()
local hookFrame = CreateFrame("Frame")
hookFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
hookFrame:SetScript("OnEvent", function() hook() end)
OG_ReportKeepError = keepError   -- tests

-- ---------- helpers ----------
local function clean(s)
  s = tostring(s == nil and "" or s)
  s = string.gsub(s, "[\t\r\n]", " ")
  return s
end
local function iconShort(t)
  if type(t) ~= "string" or t == "" then return "" end
  local _, _, s = string.find(t, "[Ii]nterface\\[Ii]cons\\(.+)$")
  return s or t
end
local function yn(v) return v and "y" or "n" end
local function itemIdOf(link)
  local _, _, id = string.find(link or "", "item:(%d+)")
  return tonumber(id)
end
local function atlasName()
  if not GetAddOnMetadata then return "none" end
  for _, a in ipairs({ "Atlas-CFM", "AtlasLoot", "Atlas" }) do
    local loaded = IsAddOnLoaded and IsAddOnLoaded(a)
    if loaded then
      local ok, v = pcall(GetAddOnMetadata, a, "Version")
      return a .. " " .. ((ok and v and v ~= "") and v or "?")
    end
  end
  return "none"
end

-- ---------- SuperWoW and Nampower calls run on the game's main Lua thread ----------
-- 6.1.1 fix (Geo's test, 4 Dec): SuperWoW's functions (ImportFile, SpellInfo, ...) read their arguments from the
-- game's main Lua thread, not from a coroutine, so called inside the report's coroutine they failed with
-- "Usage: ImportFile(filename)" and the error escaped pcall. The coroutine now hands each such call to the main thread
-- (the OnUpdate runner), which runs it in pcall and passes the answer back.
-- 6.1.2 crash fix (Geo's test, 4 Dec 18:47, Errors/2026-12-04 18.47.28 Crash.txt): SuperWoW and Nampower also take
-- over some of the game's own functions (GetSpellName, GetSpellTexture...). Called inside the coroutine they got no
-- spell name and Nampower crashed the game. So now NO game or add-on call runs inside the coroutine: the coroutine
-- only scans text and fills tables, and every piece that asks the game anything runs on the main thread (onMain with
-- a function), in small pieces.
local MAIN = {}
local function pack(...) return arg end
-- inside the coroutine: run fn(...) on the main thread; returns pcall's results (ok, values...)
local function onMain(fn, ...) return coroutine.yield(MAIN, fn, unpack(arg)) end
-- on the main thread: resume until a plain step yield or the end, doing the coroutine's calls for it
local function drive(co)
  local r = pack(coroutine.resume(co))
  local guard = 0
  while r[1] and r[2] == MAIN and coroutine.status(co) ~= "dead" and guard < 2000 do
    guard = guard + 1
    local a = { n = 0 }
    for i = 4, r.n do a.n = a.n + 1; a[a.n] = r[i] end
    local res = pack(pcall(r[3], unpack(a)))
    r = pack(coroutine.resume(co, unpack(res)))
  end
  return r[1], r[2], r[3]
end
OG_ReportOnMain = onMain   -- tests
-- on the main thread, in pcall: fn's results (nil when it failed)
local function G(fn, ...)
  local r = pack(onMain(fn, unpack(arg)))
  if not r[1] then return nil end
  return r[2], r[3], r[4], r[5], r[6], r[7], r[8], r[9], r[10], r[11]
end

-- ---------- the report, step by step ----------
local CHUNK = 20000   -- characters of log text scanned per step
local PERSTEP = 40    -- spells / items looked up per step
-- 6.1.2 (addendum 9 §4): how far the report is, for the Settings button ("Making… 40%")
local progress = 0
local function prog(p) if p > progress then progress = math.min(99, math.floor(p)) end end

local lastCounts
local function build()
  local U = OG_UI
  local c = U and U.Char and G(U.Char)
  local lines = {}
  local function add(...) local t = {}; for i = 1, arg.n do t[i] = clean(arg[i]) end; table.insert(lines, table.concat(t, "\t")) end
  G(function()
    local name, realm = UnitName("player") or "?", GetRealmName and GetRealmName() or "?"
    local _, cls = UnitClass("player")
    local guild = GetGuildInfo and GetGuildInfo("player") or ""
    add("OGREPORT", 1)
    add("who", name, realm, cls or "?", guild or "")
    add("addon", GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or "?", date and date("%Y-%m-%d %H:%M") or "?",
      "superwow=" .. yn(SpellInfo or ExportFile or SUPERWOW_VERSION),
      "nampower=" .. yn(GetNampowerVersion or QueueSpellByName or GetSpellIdForName or WriteCustomFile),
      "atlas=" .. atlasName())
  end)
  if table.getn(lines) == 0 then add("OGREPORT", 1) end
  coroutine.yield()

  -- spells: every CAST line in the saved logs (all players), then the spellbook (and the pet's)
  local spellIds, spellName = {}, {}
  local order = {}
  local function addSpell(id, nm, rk)
    id = tonumber(id)
    if not id or id <= 0 or spellIds[id] then return end
    spellIds[id] = { n = nm, r = rk }
    table.insert(order, id)
  end
  local useNames = {}   -- names cast in the logs, for the consumables used (item lines)
  -- the same record pieces the Fights tab reads (UI_Players sources), but one file per step, so a big raid log
  -- is never read in one frame
  local function pieces(L)
    local out = {}
    if L.full then for _, s in ipairs(L.full) do local x = s; table.insert(out, function() return x end) end
    elseif L.file and type(ReadCustomFile) == "function" then
      table.insert(out, function() local ok, s = onMain(ReadCustomFile, L.file); return ok and s or nil end)
    elseif L.files and type(ImportFile) == "function" then
      for _, n in ipairs(L.files) do local nm = n; table.insert(out, function() local ok, s = onMain(ImportFile, nm); return ok and s or nil end) end
    end
    if type(L.ev) == "table" and table.getn(L.ev) > 0 then table.insert(out, function() return L.ev end) end
    return out
  end
  -- logs: 0-60 %, by pieces read
  local allPieces = {}
  for _, L in ipairs(c and c.logs or {}) do for _, get in ipairs(pieces(L)) do table.insert(allPieces, get) end end
  local nPieces = math.max(1, table.getn(allPieces))
  for pi, get in ipairs(allPieces) do
    prog(60 * (pi - 1) / nPieces)
    do
      coroutine.yield()
      local s = get()
      if type(s) == "table" then s = table.concat(s, "\n") end
      if type(s) == "string" then
        local len, pos = string.len(s), 1
        while pos <= len do
          -- a chunk ends at a line break, so no CAST line is cut in two
          local stop = math.min(len, pos + CHUNK)
          local nl = string.find(s, "\n", stop, true)
          stop = nl or len
          local part = string.sub(s, pos, stop)
          for nm, rk, id in string.gfind(part, "CAST|[^|\n]*|[^|\n]*|([^|\n]*)|([^|\n]*)|(%d+)|") do
            addSpell(id, nm, rk)
            useNames[nm] = true
          end
          pos = stop + 1
          coroutine.yield()
        end
      end
    end
  end
  -- the spellbook: Nampower can name a spell's id; otherwise the id the logs or the scan gave that name and rank
  local byNameRank = {}
  for id, x in pairs(spellIds) do byNameRank[(x.n or "") .. "|" .. (x.r or "")] = id end
  for id, s in pairs(type(OctoGearDB) == "table" and type(OctoGearDB.spells) == "table" and OctoGearDB.spells or {}) do
    if type(s) == "table" and s.n then byNameRank[s.n .. "|" .. (s.r or "")] = byNameRank[s.n .. "|" .. (s.r or "")] or tonumber(id) end
  end
  -- read on the main thread, PERSTEP spells per step (a slot with no name ends that book)
  local book = {}
  for _, kind in ipairs({ "spell", "pet" }) do
    local i, more = 1, true
    while more do
      more = G(function()
        if type(GetSpellName) ~= "function" then return false end
        for _ = 1, PERSTEP do
          local ok, nm, rk = pcall(GetSpellName, i, kind)
          if not ok or type(nm) ~= "string" or nm == "" then return false end
          local id = byNameRank[nm .. "|" .. (rk or "")]
          if not id and type(GetSpellIdForName) == "function" then
            local ok2, v = pcall(GetSpellIdForName, nm)
            if ok2 and tonumber(v) and tonumber(v) > 0 then id = tonumber(v) end
          end
          local tex
          if type(GetSpellTexture) == "function" then
            local ok3, t = pcall(GetSpellTexture, i, kind)
            if ok3 then tex = t end
          end
          table.insert(book, { id = id, n = nm, r = rk or "", i = tex })
          i = i + 1
        end
        return true
      end)
      coroutine.yield()
    end
  end
  for _, b in ipairs(book) do if b.id then addSpell(b.id, b.n, b.r) end end
  table.sort(order)
  local nS, done = 0, 0
  local nOrder = math.max(1, table.getn(order))
  for _, id in ipairs(order) do
    prog(62 + 18 * done / nOrder)
    if type(SpellInfo) == "function" then
      local ok, nm, rk, tex = onMain(SpellInfo, id)
      if ok and nm then add("S", id, nm, rk or "", iconShort(tex)); nS = nS + 1 end
    end
    done = done + 1
    if math.mod(done, PERSTEP) == 0 then coroutine.yield() end
  end
  -- spellbook spells with no id: still listed with their icon (the name and rank are what the icon lists need)
  for _, b in ipairs(book) do
    if not b.id then add("S", "-", b.n, b.r, iconShort(b.i)); nS = nS + 1 end
  end
  coroutine.yield()

  -- items: gear, bags, bank (Bagshui or OctoGear's own save), consumables used in the logs
  local items, iorder = {}, {}
  local function addItem(id) id = tonumber(id); if id and id > 0 and not items[id] then items[id] = true; table.insert(iorder, id) end end
  G(function()
    for slot = 1, 19 do if GetInventoryItemLink then addItem(itemIdOf(GetInventoryItemLink("player", slot))) end end
  end)
  coroutine.yield()
  G(function()
    for bag = 0, 4 do
      for slot = 1, (GetContainerNumSlots and GetContainerNumSlots(bag) or 0) do addItem(itemIdOf(GetContainerItemLink(bag, slot))) end
    end
  end)
  coroutine.yield()
  local bankPath = "own"
  local _, bIds = nil, nil
  if U.BagshuiBank then _, bIds = G(U.BagshuiBank) end
  if type(bIds) == "table" then bankPath = "bagshui"; for id in pairs(bIds) do addItem(id) end
  else for _, e in ipairs(c and c.bank or {}) do addItem(itemIdOf(e.link)) end end
  pcall(function()
    for _, C in pairs(type(OG_CONS) == "table" and OG_CONS or {}) do
      for _, list in pairs(type(C) == "table" and type(C.lists) == "table" and C.lists or {}) do
        for _, grp in ipairs(list) do
          for _, it in ipairs(type(grp) == "table" and grp.items or {}) do if it.n and useNames[it.n] then addItem(it.id) end end
        end
      end
    end
  end)
  table.sort(iorder)
  coroutine.yield()
  local nI = 0
  -- GetItemInfo only answers from the game's cache: no server question, no retries. PERSTEP items per step.
  local k = 1
  while k <= table.getn(iorder) do
    local from = k
    prog(80 + 10 * (k - 1) / math.max(1, table.getn(iorder)))
    G(function()
      for j = from, math.min(table.getn(iorder), from + PERSTEP - 1) do
        local id = iorder[j]
        local nm, q, tex
        if type(GetItemInfo) == "function" then
          local ok, a, _, cq, _, _, _, _, _, t = pcall(GetItemInfo, id)
          if ok and a then nm, q, tex = a, cq, t end
        end
        if nm then add("I", id, nm, q or "", iconShort(tex)) else add("I", id, "?", "", "") end
        nI = nI + 1
      end
    end)
    k = from + PERSTEP
    coroutine.yield()
  end

  -- missing icons
  local nM = 0
  local M = type(OctoGearDB) == "table" and type(OctoGearDB.missingIcons) == "table" and OctoGearDB.missingIcons or {}
  local mk = {}
  for nm in pairs(M) do table.insert(mk, nm) end
  table.sort(mk)
  for _, nm in ipairs(mk) do
    local m = M[nm]
    add("M", nm, (type(m) == "table" and m.id) or "-", (type(m) == "table" and m.n) or 1)
    nM = nM + 1
  end

  -- E: errors
  local nE = 0
  local E = type(OctoGearDB) == "table" and type(OctoGearDB.errors) == "table" and OctoGearDB.errors or {}
  local ek = {}
  -- 6.1.5: only errors this version hit. Older ones (no version, or another one) were fixed or are stale: dropped
  -- (the two /og report errors of 4 Dec stayed in every report since, fixed in 6.1.2)
  for k, e in pairs(E) do if type(e) ~= "table" or e.v ~= VER then E[k] = nil end end
  for k in pairs(E) do table.insert(ek, k) end
  table.sort(ek)
  for _, k in ipairs(ek) do local e = E[k]; if type(e) == "table" then add("E", e.n or 1, e.w or "?", e.m or ""); nE = nE + 1 end end
  coroutine.yield()

  -- P: which path each part used
  local nP = 0
  local srcPath = "shipped"
  if U.AtlasOK and G(U.AtlasOK) then srcPath = "atlas" elseif U.AtlasLootOK and G(U.AtlasLootOK) then srcPath = "atlasloot" end
  add("P", "sources", srcPath); nP = nP + 1
  add("P", "bank", bankPath); nP = nP + 1
  -- 6.1.2 (Geo, 4 Dec): all of OctoGear's files in one folder, so Nampower's CustomData comes first, as for the
  -- raid logs; SuperWoW's Imports only without Nampower
  local filesPath = (type(WriteCustomFile) == "function" and "nampower") or (type(ExportFile) == "function" and "superwow") or "saved"
  add("P", "files", filesPath); nP = nP + 1
  add("P", "spellinfo", type(SpellInfo) == "function" and "yes" or "no"); nP = nP + 1
  coroutine.yield()

  -- N: spec list items not scanned yet. The same rule as the Upgrades title (UI_Score hydrate: no item facts and not
  -- an item you have with its tooltip), counted straight from the list in small steps, without the score engine.
  local nN = 0
  local specs = U.Specs and G(U.Specs) or {}
  if type(specs) == "table" and table.getn(specs) > 0 then
    coroutine.yield()
    local D = U.Data and G(U.Data)
    coroutine.yield()
    local own = {}
    G(function()
      for _, it in ipairs(U.GearModel.Char(c).items or {}) do if it.id and it.tooltip and it.tooltip ~= "" then own[it.id] = true end end
    end)
    coroutine.yield()
    for _, sp in ipairs(specs) do
      -- 6.1.3: another class's spec has its own list (class file), run on the Druid spec it is hosted on
      -- (both ask UnitClass, so they run on the main thread like every game call here: 6.1.2 crash fix)
      local SD, host = D, sp[2]
      if U.DataFor and U.HostOf then
        local key = sp[2]
        local d2, h2 = G(function() return U.DataFor(key), U.HostOf(key) end)
        SD, host = d2 or D, h2 or key
        coroutine.yield()
      end
      local SH = type(SD) == "table" and type(SD.sheet) == "table" and SD.sheet[host]
      local miss = {}
      local n = 0
      -- one slot's list per step, on the main thread (U.ItemFacts asks the game)
      for _, sl in ipairs(type(SH) == "table" and SH.slots or {}) do
        local slot = sl
        G(function()
          for _, key in ipairs({ "items", "removed" }) do
            for _, x in ipairs(slot[key] or {}) do
              if x.id and not x.name and not miss[x.id] and not own[x.id] and not (U.ItemFacts and U.ItemFacts(x.id)) then
                miss[x.id] = true; n = n + 1
              end
            end
          end
        end)
        coroutine.yield()
      end
      add("N", sp[1], SH and n or "?")
      nN = nN + 1
      coroutine.yield()
    end
  end

  add("end", nS, nI, nM, nE, nP, nN)
  lastCounts = { s = nS, i = nI, m = nM }
  return table.concat(lines, "\n") .. "\n", filesPath
end

-- ---------- run it ----------
local co, waiting
-- 6.1.2 (addendum 9 §4): where the report goes on this game (the Settings path line) and what the last one had
function OG_ReportTarget()
  local name = UnitName("player") or "player"
  local file = "OctoGear-report-" .. name .. ".txt"
  if type(WriteCustomFile) == "function" then return "CustomData/" .. file, "nampower" end
  if type(ExportFile) == "function" then return "Imports/" .. file .. ".txt", "superwow" end
  local acc = GetCVar and GetCVar("accountName")
  acc = (acc and acc ~= "") and string.upper(acc) or "<account>"
  return "WTF/Account/" .. acc .. "/SavedVariables/OctoGear.lua", "saved"
end
-- running, percent, waiting for combat to end
function OG_ReportState() return co ~= nil, progress, waiting and true or false end
local runner = CreateFrame("Frame")
runner:Hide()
local function save(text, path)
  local name = UnitName("player") or "player"
  local file = "OctoGear-report-" .. name .. ".txt"
  -- CustomData first (where the raid logs go), then Imports, then the saved file. Each new report replaces the last.
  if path == "nampower" and type(WriteCustomFile) == "function" then
    local ok, r = pcall(WriteCustomFile, file, text, "w")
    if ok and r ~= false then say("Report saved to CustomData/" .. file .. " — send this file to Geomaster."); return "nampower" end
  end
  if (path == "nampower" or path == "superwow") and type(ExportFile) == "function" then
    local ok = pcall(ExportFile, file, text)
    if ok then say("Report saved to Imports/" .. file .. " — send this file to Geomaster."); return "superwow" end
  end
  OctoGearDB.report = text
  say("Report saved. Type /reload, then send WTF/Account/<account>/SavedVariables/OctoGear.lua to Geomaster.")
  return "saved"
end
runner:SetScript("OnUpdate", function()
  if not co then this:Hide(); return end
  if OG_UI and OG_UI.InCombat and OG_UI.InCombat() then
    if not waiting then waiting = true; say("Report waits until combat ends.") end
    return
  end
  waiting = false
  local ok, text, path = drive(co)
  if not ok then
    co = nil; this:Hide()
    pcall(keepError, "Interface\\AddOns\\OctoGear\\Report.lua:0: " .. tostring(text))
    say("The report stopped with an error. /og report tries again.")
    return
  end
  if coroutine.status(co) == "dead" then
    co = nil; this:Hide()
    OG_ReportLast = { text = text, path = save(text, path) }
    if type(OctoGearDB) == "table" and lastCounts then
      OctoGearDB.reportLast = { t = time and time() or nil, s = lastCounts.s, i = lastCounts.i, m = lastCounts.m, path = OG_ReportLast.path }
    end
    if OG_UI and OG_UI.RefreshReportBlock then pcall(OG_UI.RefreshReportBlock) end
  end
end)

function OG_Report()
  if co then say("Your report is still being made."); return end
  say("Making your report…")
  progress = 0
  co = coroutine.create(build)
  waiting = false
  runner:Show()
end
-- tests: run every step now (no combat check)
function OG_ReportRunAll()
  OG_Report()
  local guard = 0
  while co and guard < 100000 do
    local ok, text, path = drive(co)
    guard = guard + 1
    if not ok then co = nil; runner:Hide(); return nil, text end
    if coroutine.status(co) == "dead" then
      co = nil; runner:Hide(); OG_ReportLast = { text = text, path = save(text, path) }
      if type(OctoGearDB) == "table" and lastCounts then
        OctoGearDB.reportLast = { t = time and time() or nil, s = lastCounts.s, i = lastCounts.i, m = lastCounts.m, path = OG_ReportLast.path }
      end
      return OG_ReportLast
    end
  end
end
