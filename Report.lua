-- OctoGear 6.1.1: /og report (spec: handover-6.0/og-report.md; addendum 8 §3). One small text file a tester sends to
-- Geomaster: every spell and item OctoGear saw, with the icon the game gives it, and the icons it couldn't show.
-- Merged in on Geo's OK (4 Dec): E (OctoGear's own Lua errors), P (which fallback each part used) and N (spec list
-- items not scanned yet). No damage numbers, no chat, no gear scores, no account name.
-- Out of combat only, in small steps per frame (6.1.6: a step list, no coroutine), so the game never freezes. Every call into
-- SuperWoW / Nampower / other add-ons is checked first and runs in pcall (addendum 7 §3).
--
-- File (tab between fields):
--   OGREPORT 1
--   who    <name> <realm> <class> <guild>
--   addon  <version> <date time> superwow=<y/n> nampower=<y/n> atlas=<name version>
--   window failed to load                              (6.1.7 item 18: only when UI_Window.lua didn't load)
--   S      <spellId or -> <name> <rank> <icon>        (spells in the saved logs' CAST lines and the spellbook)
--   I      <itemId> <name or ?> <quality> <icon>       (gear, bags, bank, consumables used in the logs)
--   M      <name> <spellId or -> <count>                (OctoGearDB.missingIcons)
--   E      <count> <file:line> <message> <add-on> <ours y/n> <first> <last> <last event> <stack>
--          (OctoGearDB.errors; 6.1.6 Q5: every add-on's errors, newest 30; times YYYY-MM-DD HH:MM; stack lines joined by " < ")
--   P      <part> <path used>                           (sources, bank, files)
--   N      <spec> <not scanned count>
--   end    <S count> <I count> <M count> <E count> <P count> <N count>

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

-- ---------- E: Lua errors, caught while playing ----------
-- 6.1.6 (Q5, Geo 6 Dec): every Lua error is kept, not only OctoGear's (two "attempt to index a nil value" right after
-- a quest turn-in left no trace). For each: the message, the add-on and file:line when the message has them, a short
-- call stack (debugstack, when the client has it), the count, the first and last time, and the name of the last game
-- event before it (for a system message, its text: the quest turn-in). The newest 30 are kept (the oldest goes);
-- OctoGear's own are marked. The game's error handler (or another add-on's) still gets every error, as before. In
-- combat nothing more runs than storing the error: the event frame listens only to events that don't come in fights.
local MAXERR = 30
-- 6.1.5: the version, read once at load
local VER = GetAddOnMetadata and GetAddOnMetadata("OctoGear", "Version") or nil
local lastEv
local function oneLine(s, n) s = string.gsub(tostring(s or ""), "[\t\r\n]+", " "); return string.sub(s, 1, n or 200) end
local function keepError(msg, stack, printed)
  if type(msg) ~= "string" then return end
  if type(OctoGearDB) ~= "table" then return end
  if type(OctoGearDB.errors) ~= "table" then OctoGearDB.errors = {} end
  local E = OctoGearDB.errors
  -- Interface\AddOns\<add-on>\<file>:<line>: <text>
  local _, _, addon, where, text = string.find(msg, "[Ii]nterface\\[Aa]dd[Oo]ns\\([^\\]+)\\(.-:%d+):%s*(.*)$")
  -- 6.1.8 (O38): a message with no file and line (an add-on's own error(...) call that pfUI or ShaguError only
  -- prints): the first add-on line of the stack, past this catcher, says where it came from
  if not addon and type(stack) == "string" then
    for l in string.gfind(stack, "[^\n]+") do
      if not string.find(l, "OctoGear\\Report.lua", 1, true) then
        local _, _, a2, w2 = string.find(l, "[Ii]nterface\\[Aa]dd[Oo]ns\\([^\\]+)\\(.-:%d+):")
        if a2 then addon, where = a2, w2; break end
      end
    end
  end
  local ours = addon == "OctoGear"
  text = oneLine(text or msg, 200)
  if printed then text = oneLine("[printed, not thrown] " .. text, 200) end
  -- OctoGear's keep the 6.1.5 key, so older saves count on
  local key = (ours and "" or ((addon or "?") .. "/")) .. (where or "?") .. "\t" .. text
  local now = time and time() or nil
  local e = E[key]
  if not e then
    local n, oldK, oldT = 0, nil, nil
    for k, x in pairs(E) do
      n = n + 1
      local t = type(x) == "table" and x.t or 0
      if not oldT or t < oldT then oldK, oldT = k, t end
    end
    if n >= MAXERR and oldK then E[oldK] = nil end
    e = { w = where or "?", m = text, n = 0, a = addon or "?", f = now }
    E[key] = e
  end
  e.n = e.n + 1
  e.t = now
  e.f = e.f or now
  if ours then e.v = VER end   -- 6.1.5: the version that hit it (OctoGear's own errors)
  if type(stack) == "string" and stack ~= "" then
    -- 6.1.7 (item 17): the stack starts deeper (16 levels) and skips this catcher's own lines and "(tail call)",
    -- so the 4 lines kept show where the error really happened (the 64 SetText errors showed only Report.lua)
    local parts, all = {}, {}
    for l in string.gfind(stack, "[^\n]+") do
      l = string.gsub(l, "^%s*[Ii]nterface\\[Aa]dd[Oo]ns\\", "")
      if l ~= "" then
        if table.getn(all) < 4 then table.insert(all, l) end
        if not string.find(l, "OctoGear\\Report.lua", 1, true) and not string.find(l, "(tail call)", 1, true) then
          table.insert(parts, l)
          if table.getn(parts) >= 4 then break end
        end
      end
    end
    if table.getn(parts) == 0 then parts = all end
    e.s = oneLine(table.concat(parts, " < "), 300)
  end
  e.e = lastEv
end
-- the last game event before an error: events that don't come in fights only. A system message keeps its text
-- ("Additional Runecloth: Thunder Bluff completed."); other events only their name.
local evFrame = CreateFrame("Frame")
for _, ev in ipairs({ "CHAT_MSG_SYSTEM", "QUEST_COMPLETE", "QUEST_FINISHED", "QUEST_DETAIL", "QUEST_PROGRESS", "GOSSIP_SHOW",
  "MERCHANT_SHOW", "BANKFRAME_OPENED", "MAIL_SHOW", "TRADE_SHOW", "AUCTION_HOUSE_SHOW", "TRAINER_SHOW", "LOOT_OPENED",
  "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA" }) do
  pcall(function() evFrame:RegisterEvent(ev) end)
end
evFrame:SetScript("OnEvent", function()
  if event == "CHAT_MSG_SYSTEM" and arg1 then lastEv = event .. ": " .. string.sub(tostring(arg1), 1, 80)
  else lastEv = event end
end)
OG_ReportLastEvent = function() return lastEv end   -- tests
-- 6.1.2: pfUI (and ShaguError, ShaguTweaks) load after OctoGear and put in their own error handler without passing
-- errors on, so this one was dropped and OctoGear kept only its report errors. It's now put in again once every
-- add-on has loaded (each PLAYER_ENTERING_WORLD), around whatever handler is there then: that one still gets every
-- error and shows it as before.
local mine, lastMsg, lastAt
local inHandler = false
-- one error kept; the handler's errors once even if another add-on's handler ends up around this one twice
local function catch(msg, printed)
  if not printed then
    local now = GetTime and GetTime() or 0
    if msg == lastMsg and now == lastAt then return end
    lastMsg, lastAt = msg, now
  end
  local stack
  if type(debugstack) == "function" then local ok, st = pcall(debugstack, 3, 16, 0); if ok then stack = st end end
  pcall(keepError, msg, stack, printed)
end
-- 6.1.8 (O38): pfUI (pfUI.lua line 497) and ShaguError (ShaguError.lua line 6) replace the global error() with a
-- function that only prints "ERROR: ..." to chat. An add-on's own error(...) call then never reaches any error
-- handler, so /og report missed it (Geo, 7 Dec: ~50 such lines, no file, no line). The game's own error() is kept at
-- load; when it has been replaced, the one there is wrapped: the message and the caller's stack are kept first, then
-- it runs as before, with the same arguments and results. Without pfUI or ShaguError nothing is wrapped.
local ORIGERR = error
local errWrap, errPrev
local function hookError()
  if type(error) ~= "function" or error == ORIGERR or error == errWrap then return end
  errPrev = error
  errWrap = function(...)
    -- an add-on's own error(...) call; skipped while the handler passes an error on to it (kept there already)
    if type(arg[1]) == "string" and not inHandler then catch(arg[1], true) end
    return errPrev(unpack(arg))
  end
  error = errWrap
end
local function hook()
  pcall(hookError)
  if type(seterrorhandler) ~= "function" then return end
  local prev = (type(geterrorhandler) == "function" and geterrorhandler()) or _ERRORMESSAGE
  if prev == mine then return end
  mine = function(msg)
    catch(msg)
    if type(prev) ~= "function" then return end
    inHandler = true
    local ok, r = pcall(prev, msg)
    inHandler = false
    if not ok then ORIGERR(r, 0) end   -- an error inside that handler goes on as before
    return r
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

-- ---------- 6.1.6 (W28): the report is a list of small steps, run one per frame on the main thread ----------
-- Kaosslol's client (new Octo client, 6 Dec) has no coroutine library, so /og report stopped with "attempt to index
-- global 'coroutine'". The report used to be a coroutine that handed every game call to the main thread (6.1.1 and
-- 6.1.2 fixes: SuperWoW and Nampower calls must run on the main thread, never inside a coroutine). Now there is no
-- coroutine at all: each step is a plain function the OnUpdate runner calls, so every call is on the main thread on
-- every client, and the steps are the same size as before (CHUNK characters of log text, PERSTEP spells or items,
-- one slot's list). A step returns true when its part is done, nothing when it wants another frame.
local function pack(...) return arg end
-- a call into the game or another add-on, in pcall: its results, nil when it failed
local function G(fn, ...)
  local r = pack(pcall(fn, unpack(arg)))
  if not r[1] then return nil end
  return r[2], r[3], r[4], r[5], r[6], r[7], r[8], r[9], r[10], r[11]
end

local CHUNK = 20000   -- characters of log text scanned per step
local PERSTEP = 40    -- spells / items looked up per step
-- 6.1.2 (addendum 9 §4): how far the report is, for the Settings button ("Making… 40%")
local progress = 0
local function prog(p) if p > progress then progress = math.min(99, math.floor(p)) end end

local lastCounts
-- the report's steps, in order. Returns the step list and a function giving the text and the files path at the end.
local function newSteps()
  local U = OG_UI
  local c
  local lines = {}
  local function add(...) local t = {}; for i = 1, arg.n do t[i] = clean(arg[i]) end; table.insert(lines, table.concat(t, "\t")) end
  local steps = {}
  local function step(fn) table.insert(steps, fn) end
  local spellIds, order, useNames = {}, {}, {}
  local function addSpell(id, nm, rk)
    id = tonumber(id)
    if not id or id <= 0 or spellIds[id] then return end
    spellIds[id] = { n = nm, r = rk }
    table.insert(order, id)
  end
  local book = {}
  local items, iorder = {}, {}
  local function addItem(id) id = tonumber(id); if id and id > 0 and not items[id] then items[id] = true; table.insert(iorder, id) end end
  local nS, nI, nM, nE, nP, nN = 0, 0, 0, 0, 0, 0
  local bankPath, filesPath = "own", "saved"

  -- who and which add-on
  step(function()
    c = U and U.Char and G(U.Char)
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
      -- 6.1.8 (O33): the language the add-on shows, the Settings choice (auto = follows the client) and the client's own
      add("lang", OG_Lang and OG_Lang() or "en", (type(OctoGearDB) == "table" and OctoGearDB.lang) or "auto", GetLocale and GetLocale() or "?")
      if not (OG_UI and OG_UI.Toggle) then add("window", "failed to load") end
    end)
    if table.getn(lines) == 0 then add("OGREPORT", 1) end
    return true
  end)

  -- spells: every CAST line in the saved logs (all players), one log piece read per step, then CHUNK characters
  -- scanned per step (a chunk ends at a line break, so no CAST line is cut in two). Logs: 0-60 %.
  local allPieces, pi, s, pos
  local function pieces(L)
    local out = {}
    if L.full then for _, x in ipairs(L.full) do local y = x; table.insert(out, function() return y end) end
    elseif L.file and type(ReadCustomFile) == "function" then
      -- 6.1.8 (O42): one block file per step
      for _, n in ipairs(OG_LogFiles and OG_LogFiles(L) or { L.file }) do local nm = n; table.insert(out, function() return G(ReadCustomFile, nm) end) end
    elseif L.files and type(ImportFile) == "function" then
      for _, n in ipairs(L.files) do local nm = n; table.insert(out, function() return G(ImportFile, nm) end) end
    end
    if type(L.ev) == "table" and table.getn(L.ev) > 0 then table.insert(out, function() return L.ev end) end
    return out
  end
  step(function()
    if not allPieces then
      allPieces, pi = {}, 0
      for _, L in ipairs(c and c.logs or {}) do for _, get in ipairs(pieces(L)) do table.insert(allPieces, get) end end
      return
    end
    if s then
      local len = string.len(s)
      local stop = math.min(len, pos + CHUNK)
      stop = string.find(s, "\n", stop, true) or len
      local part = string.sub(s, pos, stop)
      for nm, rk, id in string.gfind(part, "CAST|[^|\n]*|[^|\n]*|([^|\n]*)|([^|\n]*)|(%d+)|") do
        addSpell(id, nm, rk)
        useNames[nm] = true
      end
      pos = stop + 1
      if pos > len then s = nil end
      return
    end
    pi = pi + 1
    local get = allPieces[pi]
    if not get then return true end
    prog(60 * (pi - 1) / math.max(1, table.getn(allPieces)))
    local x = get()
    if type(x) == "table" then x = table.concat(x, "\n") end
    if type(x) == "string" and x ~= "" then s, pos = x, 1 end
  end)

  -- the spellbook (and the pet's), PERSTEP spells per step: Nampower can name a spell's id; otherwise the id the logs
  -- or the scan gave that name and rank. A slot with no name ends that book.
  local byNameRank, kinds, ki, si
  step(function()
    if not byNameRank then
      byNameRank = {}
      for id, x in pairs(spellIds) do byNameRank[(x.n or "") .. "|" .. (x.r or "")] = id end
      for id, sp in pairs(type(OctoGearDB) == "table" and type(OctoGearDB.spells) == "table" and OctoGearDB.spells or {}) do
        if type(sp) == "table" and sp.n then byNameRank[sp.n .. "|" .. (sp.r or "")] = byNameRank[sp.n .. "|" .. (sp.r or "")] or tonumber(id) end
      end
      kinds, ki, si = { "spell", "pet" }, 1, 1
    end
    local kind = kinds[ki]
    if not kind then return true end
    local more = G(function()
      if type(GetSpellName) ~= "function" then return false end
      for _ = 1, PERSTEP do
        local ok, nm, rk = pcall(GetSpellName, si, kind)
        if not ok or type(nm) ~= "string" or nm == "" then return false end
        local id = byNameRank[nm .. "|" .. (rk or "")]
        if not id and type(GetSpellIdForName) == "function" then
          local ok2, v = pcall(GetSpellIdForName, nm)
          if ok2 and tonumber(v) and tonumber(v) > 0 then id = tonumber(v) end
        end
        local tex
        if type(GetSpellTexture) == "function" then
          local ok3, t = pcall(GetSpellTexture, si, kind)
          if ok3 then tex = t end
        end
        table.insert(book, { id = id, n = nm, r = rk or "", i = tex })
        si = si + 1
      end
      return true
    end)
    if not more then ki, si = ki + 1, 1 end
  end)

  -- S lines: SpellInfo for each id, PERSTEP per step (62-80 %), then the spellbook spells with no id
  local sj
  step(function()
    if not sj then
      for _, b in ipairs(book) do if b.id then addSpell(b.id, b.n, b.r) end end
      table.sort(order)
      sj = 1
    end
    local nOrder = math.max(1, table.getn(order))
    prog(62 + 18 * (sj - 1) / nOrder)
    for j = sj, math.min(table.getn(order), sj + PERSTEP - 1) do
      local id = order[j]
      if type(SpellInfo) == "function" then
        local nm, rk, tex = G(SpellInfo, id)
        if nm then add("S", id, nm, rk or "", iconShort(tex)); nS = nS + 1 end
        -- 6.1.7 (item 13): a consumable's icon found by its spell id is remembered by name (Medivh's Merlot)
        -- 6.1.7 (item 17): and so is any spell a log's cast lines name that has no other icon (Midnight Comet, 52865)
        if nm and tex and OG_UI and OG_UI.LearnIcon then pcall(OG_UI.LearnIcon, nm, tex, useNames[nm]) end
      end
    end
    sj = sj + PERSTEP
    if sj <= table.getn(order) then return end
    -- spellbook spells with no id: still listed with their icon (the name and rank are what the icon lists need)
    for _, b in ipairs(book) do
      if not b.id then add("S", "-", b.n, b.r, iconShort(b.i)); nS = nS + 1 end
    end
    return true
  end)

  -- items: gear, bags, bank (Bagshui or OctoGear's own save), consumables used in the logs
  step(function()
    G(function()
      for slot = 1, 19 do if GetInventoryItemLink then addItem(itemIdOf(GetInventoryItemLink("player", slot))) end end
    end)
    return true
  end)
  step(function()
    G(function()
      for bag = 0, 4 do
        for slot = 1, (GetContainerNumSlots and GetContainerNumSlots(bag) or 0) do addItem(itemIdOf(GetContainerItemLink(bag, slot))) end
      end
    end)
    return true
  end)
  step(function()
    local bIds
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
    return true
  end)
  -- GetItemInfo only answers from the game's cache: no server question, no retries. PERSTEP items per step (80-90 %).
  local k = 1
  step(function()
    if k > table.getn(iorder) then return true end
    prog(80 + 10 * (k - 1) / math.max(1, table.getn(iorder)))
    for j = k, math.min(table.getn(iorder), k + PERSTEP - 1) do
      local id = iorder[j]
      local nm, q, tex
      if type(GetItemInfo) == "function" then
        local ok, a, _, cq, _, _, _, _, _, t = pcall(GetItemInfo, id)
        if ok and a then nm, q, tex = a, cq, t end
      end
      if nm then add("I", id, nm, q or "", iconShort(tex)) else add("I", id, "?", "", "") end
      nI = nI + 1
    end
    k = k + PERSTEP
    if k > table.getn(iorder) then return true end
  end)

  -- missing icons and errors
  step(function()
    local M = type(OctoGearDB) == "table" and type(OctoGearDB.missingIcons) == "table" and OctoGearDB.missingIcons or {}
    local mk = {}
    -- 6.1.7 (item 13): a name that has an icon now (an older entry, or found since) leaves the list
    if OG_UI and OG_UI.SpellIconReset then pcall(OG_UI.SpellIconReset) end
    local known = {}
    for nm in pairs(M) do
      local ok, t = pcall(function() return OG_UI and OG_UI.IconKnown and OG_UI.IconKnown(nm) end)
      if ok and t then table.insert(known, nm) end
    end
    for _, nm in ipairs(known) do M[nm] = nil end
    for nm in pairs(M) do table.insert(mk, nm) end
    table.sort(mk)
    for _, nm in ipairs(mk) do
      local m = M[nm]
      add("M", nm, (type(m) == "table" and m.id) or "-", (type(m) == "table" and m.n) or 1)
      nM = nM + 1
    end
    nE = OG_ReportErrorLines and OG_ReportErrorLines(add) or 0
    return true
  end)

  -- P: which path each part used
  step(function()
    local srcPath = "shipped"
    if U.AtlasOK and G(U.AtlasOK) then srcPath = "atlas" elseif U.AtlasLootOK and G(U.AtlasLootOK) then srcPath = "atlasloot" end
    add("P", "sources", srcPath); nP = nP + 1
    add("P", "bank", bankPath); nP = nP + 1
    -- 6.1.2 (Geo, 4 Dec): all of OctoGear's files in one folder, so Nampower's CustomData comes first, as for the
    -- raid logs; SuperWoW's Imports only without Nampower
    filesPath = (type(WriteCustomFile) == "function" and "nampower") or (type(ExportFile) == "function" and "superwow") or "saved"
    add("P", "files", filesPath); nP = nP + 1
    add("P", "spellinfo", type(SpellInfo) == "function" and "yes" or "no"); nP = nP + 1
    return true
  end)

  -- N: spec list items not scanned yet. The same rule as the Upgrades title (UI_Score hydrate: no item facts and not
  -- an item you have with its tooltip), counted straight from the list, one slot's list per step, without the score
  -- engine. 6.1.3: another class's spec has its own list (class file), run on the Druid spec it is hosted on.
  local specs, D, own, spi, SH, slotI, miss, nmiss
  step(function()
    if not specs then
      specs = U.Specs and G(U.Specs) or {}
      if type(specs) ~= "table" or table.getn(specs) == 0 then return true end
      return
    end
    if not own then
      D = U.Data and G(U.Data)
      own = {}
      G(function()
        for _, it in ipairs(U.GearModel.Char(c).items or {}) do if it.id and it.tooltip and it.tooltip ~= "" then own[it.id] = true end end
      end)
      spi = 0
      return
    end
    if not SH and not slotI then
      spi = spi + 1
      local sp = specs[spi]
      if not sp then return true end
      local SD, host = D, sp[2]
      if U.DataFor and U.HostOf then
        local key = sp[2]
        local d2, h2 = G(function() return U.DataFor(key), U.HostOf(key) end)
        SD, host = d2 or D, h2 or key
      end
      SH = type(SD) == "table" and type(SD.sheet) == "table" and SD.sheet[host] or false
      slotI, miss, nmiss = 0, {}, 0
      return
    end
    slotI = slotI + 1
    local slot = type(SH) == "table" and SH.slots and SH.slots[slotI]
    if slot then
      G(function()
        for _, key in ipairs({ "items", "removed" }) do
          for _, x in ipairs(slot[key] or {}) do
            if x.id and not x.name and not miss[x.id] and not own[x.id] and not (U.ItemFacts and U.ItemFacts(x.id)) then
              miss[x.id] = true; nmiss = nmiss + 1
            end
          end
        end
      end)
      return
    end
    add("N", specs[spi][1], SH and nmiss or "?")
    nN = nN + 1
    SH, slotI = nil, nil
  end)

  local function finish()
    add("end", nS, nI, nM, nE, nP, nN)
    lastCounts = { s = nS, i = nI, m = nM }
    return table.concat(lines, "\n") .. "\n", filesPath
  end
  return steps, finish
end
-- one step of a running report: true when the whole report is done
local function runStep(R)
  local fn = R.steps[R.i]
  if not fn then return true end
  if fn() then R.i = R.i + 1 end
  return R.steps[R.i] == nil
end

-- E lines. OctoGear's own errors: only the ones this version hit (6.1.5: older ones were fixed or are stale, so they
-- are dropped; the two /og report errors of 4 Dec stayed in every report since). Other add-ons' errors (6.1.6, Q5):
-- all that are kept, whatever the version, since OctoGear can't tell when they were fixed; the 30 limit drops the
-- oldest. A saved error with no add-on name is from 6.1.5 or older, which kept only OctoGear's.
local function when(t) return (type(t) == "number" and date) and date("%Y-%m-%d %H:%M", t) or "" end
function OG_ReportErrorLines(add)
  local n = 0
  local E = type(OctoGearDB) == "table" and type(OctoGearDB.errors) == "table" and OctoGearDB.errors or {}
  local ek = {}
  for k, e in pairs(E) do
    local ours = type(e) == "table" and (e.a == nil or e.a == "OctoGear")
    if type(e) ~= "table" or (ours and e.v ~= VER) then E[k] = nil end
  end
  for k in pairs(E) do table.insert(ek, k) end
  table.sort(ek)
  for _, k in ipairs(ek) do
    local e = E[k]
    if type(e) == "table" then
      local ours = e.a == nil or e.a == "OctoGear"
      add("E", e.n or 1, e.w or "?", e.m or "", e.a or "OctoGear", ours and "y" or "n", when(e.f or e.t), when(e.t), e.e or "", e.s or "")
      n = n + 1
    end
  end
  return n
end

-- ---------- run it ----------
local cur, waiting   -- the running report: { steps, i, finish }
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
function OG_ReportState() return cur ~= nil, progress, waiting and true or false end
local runner = CreateFrame("Frame")
runner:Hide()
local function save(text, path)
  local name = UnitName("player") or "player"
  local file = "OctoGear-report-" .. name .. ".txt"
  -- CustomData first (where the raid logs go), then Imports, then the saved file. Each new report replaces the last.
  if path == "nampower" and type(WriteCustomFile) == "function" then
    local ok, r = pcall(WriteCustomFile, file, text, "w")
    if ok and r ~= false then say(OG_L("Report saved to CustomData/%s — send this file to Geomaster.", file)); return "nampower" end
  end
  if (path == "nampower" or path == "superwow") and type(ExportFile) == "function" then
    local ok = pcall(ExportFile, file, text)
    if ok then say(OG_L("Report saved to Imports/%s — send this file to Geomaster.", file)); return "superwow" end
  end
  -- 6.1.6 (W28): no SuperWoW or Nampower file writing (or it failed): say so plainly, then keep it in the saved file
  if path == "saved" then say(OG_L("Can't save the report as a file: SuperWoW and Nampower not found. See %s", "github.com/Geographicdesigner/OctoGear")) end
  OctoGearDB.report = text
  say(OG_L("Report saved. Type /reload, then send WTF/Account/<account>/SavedVariables/OctoGear.lua to Geomaster."))
  return "saved"
end
local function done(text, path)
  OG_ReportLast = { text = text, path = save(text, path) }
  if type(OctoGearDB) == "table" and lastCounts then
    OctoGearDB.reportLast = { t = time and time() or nil, s = lastCounts.s, i = lastCounts.i, m = lastCounts.m, path = OG_ReportLast.path }
  end
  return OG_ReportLast
end
-- one step; on the last one, the text. ok=false: it stopped with an error (text = the error)
local function stepOnce()
  local ok, fin = pcall(runStep, cur)
  if not ok then return false, fin end
  if not fin then return true end
  local ok2, text, path = pcall(cur.finish)
  if not ok2 then return false, text end
  return true, text, path, true
end
runner:SetScript("OnUpdate", function()
  if not cur then this:Hide(); return end
  if OG_UI and OG_UI.InCombat and OG_UI.InCombat() then
    if not waiting then waiting = true; say(OG_L("Report waits until combat ends.")) end
    return
  end
  waiting = false
  local ok, text, path, fin = stepOnce()
  if not ok then
    cur = nil; this:Hide()
    pcall(keepError, "Interface\\AddOns\\OctoGear\\Report.lua:0: " .. tostring(text))
    say(OG_L("The report stopped with an error. /og report tries again."))
    return
  end
  if fin then
    cur = nil; this:Hide()
    done(text, path)
    if OG_UI and OG_UI.RefreshReportBlock then pcall(OG_UI.RefreshReportBlock) end
  end
end)

function OG_Report()
  if cur then say(OG_L("Your report is still being made.")); return end
  say(OG_L("Making your report…"))
  progress = 0
  local steps, finish = newSteps()
  cur = { steps = steps, i = 1, finish = finish }
  waiting = false
  runner:Show()
end
-- tests: run every step now (no combat check)
function OG_ReportRunAll()
  OG_Report()
  local guard = 0
  while cur and guard < 100000 do
    guard = guard + 1
    local ok, text, path, fin = stepOnce()
    if not ok then cur = nil; runner:Hide(); return nil, text end
    if fin then cur = nil; runner:Hide(); return done(text, path) end
  end
end
