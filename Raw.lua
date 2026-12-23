-- OctoGear: the full record (WoW 1.12 / Lua 5.0)
-- While /og log is on, this saves everything, in and out of combat, with the time since the log started:
--   every combat text line (you, your group, other players, enemies, pets), resets and boss emotes,
--   every spell cast near you with who cast it and on whom (SuperWoW): buffs, totems, blessings, heals, enemy casts,
--   your energy, rage, mana and health as they change (ticks, Furor, rage from hits),
--   your group and any swaps, your target, your zone, and when you enter and leave combat,
--   and the loot and money you and your group get,
--   and where you and your group stand: every second in combat, every 5 seconds out of combat (SuperWoW).
-- The planner splits it up. Lines: "time<TAB>code<TAB>text".

-- 400,000 lines covers a full 40-man Molten Core (200,000 ran out after about an hour)
local MAX_EV = 400000

-- other people's "gains 164 Mana from ..." lines are about a tenth of a raid log and the planner never uses them
local function skipLine(text)
  if not text then return false end
  local _, _, kind = string.find(text, "^%S+ gains %d+ (%a+) from ")
  return kind == "Mana" or kind == "Rage" or kind == "Energy"
end

-- combat text channels, saved as their number to keep the file small (the planner has the same list)
local CH = {
  "CHAT_MSG_COMBAT_SELF_HITS", "CHAT_MSG_COMBAT_SELF_MISSES", "CHAT_MSG_COMBAT_PET_HITS", "CHAT_MSG_COMBAT_PET_MISSES",
  "CHAT_MSG_COMBAT_PARTY_HITS", "CHAT_MSG_COMBAT_PARTY_MISSES", "CHAT_MSG_COMBAT_FRIENDLYPLAYER_HITS", "CHAT_MSG_COMBAT_FRIENDLYPLAYER_MISSES",
  "CHAT_MSG_COMBAT_HOSTILEPLAYER_HITS", "CHAT_MSG_COMBAT_HOSTILEPLAYER_MISSES", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_SELF_MISSES",
  "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_PARTY_MISSES", "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_HITS", "CHAT_MSG_COMBAT_CREATURE_VS_CREATURE_MISSES",
  "CHAT_MSG_COMBAT_FRIENDLY_DEATH", "CHAT_MSG_COMBAT_HOSTILE_DEATH", "CHAT_MSG_COMBAT_XP_GAIN",
  "CHAT_MSG_SPELL_SELF_DAMAGE", "CHAT_MSG_SPELL_SELF_BUFF", "CHAT_MSG_SPELL_PET_DAMAGE", "CHAT_MSG_SPELL_PET_BUFF",
  "CHAT_MSG_SPELL_PARTY_DAMAGE", "CHAT_MSG_SPELL_PARTY_BUFF", "CHAT_MSG_SPELL_FRIENDLYPLAYER_DAMAGE", "CHAT_MSG_SPELL_FRIENDLYPLAYER_BUFF",
  "CHAT_MSG_SPELL_HOSTILEPLAYER_DAMAGE", "CHAT_MSG_SPELL_HOSTILEPLAYER_BUFF", "CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE", "CHAT_MSG_SPELL_CREATURE_VS_SELF_BUFF",
  "CHAT_MSG_SPELL_CREATURE_VS_PARTY_DAMAGE", "CHAT_MSG_SPELL_CREATURE_VS_PARTY_BUFF", "CHAT_MSG_SPELL_CREATURE_VS_CREATURE_DAMAGE", "CHAT_MSG_SPELL_CREATURE_VS_CREATURE_BUFF",
  "CHAT_MSG_SPELL_DAMAGESHIELDS_ON_SELF", "CHAT_MSG_SPELL_DAMAGESHIELDS_ON_OTHERS", "CHAT_MSG_SPELL_AURA_GONE_SELF", "CHAT_MSG_SPELL_AURA_GONE_PARTY",
  "CHAT_MSG_SPELL_AURA_GONE_OTHER", "CHAT_MSG_SPELL_ITEM_ENCHANTMENTS", "CHAT_MSG_SPELL_BREAK_AURA",
  "CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS", "CHAT_MSG_SPELL_PERIODIC_PARTY_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_PARTY_BUFFS",
  "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_BUFFS", "CHAT_MSG_SPELL_PERIODIC_HOSTILEPLAYER_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_HOSTILEPLAYER_BUFFS",
  "CHAT_MSG_SPELL_PERIODIC_CREATURE_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_CREATURE_BUFFS", "CHAT_MSG_SPELL_FAILED_LOCALPLAYER",
  "CHAT_MSG_MONSTER_EMOTE", "CHAT_MSG_MONSTER_YELL", "CHAT_MSG_SYSTEM", "CHAT_MSG_LOOT", "CHAT_MSG_MONEY"
}
local CHN = {}
for i, e in ipairs(CH) do CHN[e] = i end
function OG_ChanCode(e) return CHN[e] end

local LOG, G0 = nil, 0
local wasOn = false   -- false until the start lines (zone, mods, group) are written for the current log
local full, warned = false, false
local gapAt = nil
local function clock() return GetTime() - G0 end
-- (re)attach to the running log; after a /reload, line the clock up again from the real time
local function attach()
  local l = OG_CurrentLog and OG_CurrentLog()
  if l ~= LOG then
    -- a new log (also one that takes over from a running log with /og log <name>) gets its own start lines
    LOG = l; full = false; wasOn = false
    if LOG then
      if not LOG.t0 then LOG.t0 = time(); LOG.ev = {}; G0 = GetTime(); if OG_RunNote then OG_RunNote(LOG) end
      else
        G0 = GetTime() - (time() - LOG.t0)
        -- picked up again after a log out or disconnect: note how long nothing was recorded
        local ev, last = LOG.ev or {}, nil
        local n = table.getn(ev)
        if n > 0 then local _, _, t = string.find(ev[n], "^([%d%.]+)\t"); last = tonumber(t) end
        last = last or LOG.lastT
        if last and (time() - LOG.t0) - last > 60 then gapAt = math.floor((time() - LOG.t0) - last) end
      end
      LOG.ev = LOG.ev or {}
    end
  end
  return LOG
end
-- ---------- the record written to files ----------
-- 6.0: with Nampower the record goes to one plain text file per log in the game's CustomData folder,
--   OctoGear_<YYYY-MM-DD>_<Dungeon>_<Who>.txt (file rules, 3 Dec 2026). Each part is added to the end of that
--   file (a "#octo" line, then its lines), so nothing is ever overwritten and a crash only loses the last few minutes.
-- Without Nampower: the 5.x parts in the "imports" folder (SuperWoW ExportFile, octo_<start>_001.txt, ...).
-- Without either, everything stays in the saved file as before. Only lines that were written are taken out of it.
local CHUNK = 15000
local KEEP_FULL = 3   -- logs that keep their whole record in the saved file
local exportBroken, exportSaid = false, false
local checked = {}    -- checked.done: this session's first write was checked (6.1.8: with the run note)

local function customOK() return WriteCustomFile ~= nil and ReadCustomFile ~= nil end
OG_CustomOK = customOK
local function readCustom(name)
  if not name or not ReadCustomFile then return nil end
  local ok, text = pcall(ReadCustomFile, name)
  if ok and type(text) == "string" then return text end
  return nil
end
local function writeCustom(name, text, mode)
  if not WriteCustomFile then return false end
  local ok, r = pcall(WriteCustomFile, name, text, mode)
  return ok and r ~= false
end

-- the site's short Atlas names (file rules §1)
local DUNGEON = { mc = "MC", ony = "Ony", bwl = "BWL", zg = "ZG", kara10 = "K10", kara40 = "K40",
  aq20 = "AQ20", aq40 = "AQ40", naxx = "Naxx", es = "ES" }
local ZONES = { ["Molten Core"] = "MC", ["Onyxia's Lair"] = "Ony", ["Blackwing Lair"] = "BWL", ["Zul'Gurub"] = "ZG",
  -- 6.1.9 (A): "Tower of Karazhan" is Kara 10 on Octo (see Fights.lua RAIDS)
  ["Karazhan"] = "K10", ["Lower Karazhan Halls"] = "K10", ["Tower of Karazhan"] = "K10",
  ["Ruins of Ahn'Qiraj"] = "AQ20", ["Ahn'Qiraj"] = "AQ40", ["Temple of Ahn'Qiraj"] = "AQ40", ["Naxxramas"] = "Naxx",
  ["Emerald Sanctum"] = "ES", ["Blackrock Depths"] = "BRD", ["Scholomance"] = "Scholo", ["Stratholme"] = "Strat",
  ["Stormwind Vault"] = "SWV" }
local function dungeonOf(L)
  local d = DUNGEON[string.lower(L.label or "")] or ZONES[L.zone or ""]
  if not d then d = string.gsub(L.label or "", "[^%w%-]", ""); if d == "" then d = "Log" end end
  return d
end

-- every "#octo" line at the start of a line: where it is, which log (t0) and which part
local function heads(text)
  local out, i = {}, 1
  while true do
    local a, b, t0, part = string.find(text, "#octo\t[^\t\n]*\t[^\t\n]*\t(%d+)\t(%d+)[^\n]*\n?", i)
    if not a then break end
    if a == 1 or string.sub(text, a - 1, a - 1) == "\n" then
      table.insert(out, { a = a, b = b, t0 = tonumber(t0), part = tonumber(part) })
    end
    i = b + 1
  end
  return out
end
-- one log's parts in its file, in order, without the "#octo" lines (the same text the 5.x part files gave)
local function sections(text, t0)
  text = string.gsub(text or "", "\r", "")
  local h, out = heads(text), {}
  for k, x in ipairs(h) do
    if x.t0 == t0 then
      local e = h[k + 1] and (h[k + 1].a - 1) or string.len(text)
      table.insert(out, string.sub(text, x.b + 1, e))
    end
  end
  return out
end
-- the highest part of this log that is in the file
local function lastPart(text, t0)
  local n = 0
  for _, x in ipairs(heads(string.gsub(text or "", "\r", ""))) do if x.t0 == t0 and x.part > n then n = x.part end end
  return n
end

-- this log's file: the one it already writes to, or a new name. Two logs of the same raid on the same day:
-- the second one gets _2, _3 (a file that holds another log is never written into).
local function fileFor(L)
  if L.file then return L.file end
  local base = "OctoGear_" .. date("%Y-%m-%d", math.floor(L.t0 or time())) .. "_" .. dungeonOf(L) .. "_" .. (UnitName("player") or "Unknown")
  for i = 1, 50 do
    local name = base .. (i > 1 and ("_" .. i) or "") .. ".txt"
    local got = readCustom(name)
    if not got or got == "" then return name end
    local h = heads(string.sub(got, 1, 400))
    if h[1] and h[1].t0 == math.floor(L.t0 or 0) then return name end
  end
  return nil
end
-- 6.1.8 (O42 part 3): one file per block of 15,000 lines. The first block keeps the log's name (L.file); the next
-- ones add _p2, _p3 ... (OctoGear_2026-12-07_MC_Geomaster_p2.txt). Opening a log, /og report and the Timeline then
-- read one small file per frame, never an 18 MB file at once. L.blocks lists them in order. A log started before
-- 6.1.8 keeps its first file (all its earlier blocks) and goes on in block files.
local SPLIT = true
local function blockName(first, part)
  if part <= 1 then return first end
  return (string.gsub(first, "%.txt$", "")) .. "_p" .. part .. ".txt"
end
OG_BlockName = blockName   -- tests
-- the log's CustomData files, in order
function OG_LogFiles(L)
  if OG_LogFinish then OG_LogFinish() end   -- 6.2.3: a block still being written is finished before anyone reads the files
  if not L then return {} end
  if L.blocks then return L.blocks end
  if L.file then return { L.file } end
  return {}
end
-- after a crash the saved file can be older than the log: find the file and the last part really written
-- (6.1.8: and the block files after it, read one by one; each is small)
function OG_CustomFind(L)
  if not customOK() or not L or not L.t0 then return nil, 0 end
  local name = fileFor(L)
  if not name then return nil, 0 end
  local t0 = math.floor(L.t0)
  local n = lastPart(readCustom(name), t0)
  local blocks = { name }
  while true do
    local nm = blockName(name, n + 1)
    local lp = lastPart(readCustom(nm), t0)
    if lp <= n then break end
    table.insert(blocks, nm); n = lp
  end
  if table.getn(blocks) > 1 then L.blocks = blocks end
  return name, n
end

-- 6.2.3 (Geo 17 Dec, freezes; the way Chronicle saves): a block is no longer written in one frame as one big text
-- (the header, the 15,000 lines and two more copies of it all at once). The "#octo" line is written at once, the lines
-- are handed to a writer that adds STEP lines per frame. Anything that needs the whole file first (a forced save:
-- log stop, leaving the instance; a loading screen, /reload or log out; reading the log's files) finishes it at once,
-- so the file is the same as before, in the same order.
local STEP = 1000
local pending = nil   -- { lines, n, pos, name }
local function drain(max)
  local p = pending
  if not p then return end
  local last = p.pos + max - 1
  if last >= p.n then last = p.n; p.lines[last + 1] = ""; last = last + 1 end
  -- an empty last element gives the line end after the last line without another copy
  writeCustom(p.name, table.concat(p.lines, "\n", p.pos, last) .. (last > p.n and "" or "\n"), "a")
  p.pos = last + 1
  if p.pos > p.n then pending = nil end
end
local function finishPending() while pending do drain(1000000) end end
OG_LogPending = function() return pending end   -- tests
OG_LogFinish = finishPending
local function flush(force)
  finishPending()
  if not LOG or exportBroken then return end
  -- a log that started in the imports folder carries on there
  local custom = customOK() and not LOG.files
  if not custom and (not ExportFile or not ImportFile) then return end
  local ev = LOG.ev
  local n = table.getn(ev)
  if n == 0 or (not force and n < CHUNK) then return end
  local part = (LOG.parts or 0) + 1
  local head = "#octo\t" .. (UnitName("player") or "?") .. "\t" .. (GetRealmName and GetRealmName() or "") .. "\t" .. (LOG.t0 or 0) .. "\t" .. part .. "\t" .. (LOG.label or "")
  local name
  local first
  if custom then
    first = fileFor(LOG)
    name = first and (SPLIT and blockName(first, part) or first)
    local ok = name ~= nil
    ok = ok and writeCustom(name, head .. "\n", "a")
    -- 6.1.8 (freeze fix C): the first write of a session is checked with the small run note (written, then read
    -- back), not by reading the whole log file back twice (about 0.2 s for an 18 MB log, and it could land in a
    -- fight). The run note is written again with the log's details right after this.
    if ok and not checked.done then
      local t = "check " .. time()
      ok = writeCustom("OctoGear_run.txt", t, "w") and readCustom("OctoGear_run.txt") == t
      if ok then checked.done = true end
    end
    if not ok then
      exportBroken = true
      DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("Can't write the log to CustomData. It stays in the saved file."))
      return
    end
    -- the lines: in steps over the next frames, or now for a forced save
    pending = { lines = ev, n = n, pos = 1, name = name }
    if force then finishPending() end
    LOG.file = first
    if name ~= first then
      LOG.blocks = LOG.blocks or { first }
      table.insert(LOG.blocks, name)
    end
  else
    local text = head .. "\n" .. table.concat(ev, "\n") .. "\n"
    name = string.format("octo_%d_%03d.txt", math.floor(LOG.t0 or 0), part)
    local ok = pcall(ExportFile, name, text)
    local okr, got = pcall(ImportFile, name)
    if not ok or not okr or type(got) ~= "string" or string.len(got) < string.len(text) - 2 then
      exportBroken = true
      DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("Can't write the log: make a folder named imports next to WoW.exe. The log stays in the saved file."))
      return
    end
    LOG.files = LOG.files or {}
    table.insert(LOG.files, name)
  end
  LOG.parts = part
  OG_RunNote(LOG)
  LOG.ev = {}
  full, warned = false, false
  exportSaid = true
end
OG_LogFlush = flush

-- 5.10: a note says which log is running. OctoGear.lua is only written on /reload, log out or a normal quit,
-- so after a crash or a forced restart the add-on didn't know a log had been running and the rest of the raid
-- wasn't recorded. At login this note lets the same log carry on.
-- 6.0: the note is OctoGear_run.txt in CustomData (with the log's file name); octo_run.txt in imports without Nampower.
local RUN = "OctoGear_run.txt"
function OG_RunNote(L)
  local text = "stopped"
  if L and L.live and L.t0 then
    text = math.floor(L.t0) .. "\t" .. (L.parts or 0) .. "\t" .. (L.date or L.t0) .. "\t" .. (L.label or "") .. "\t" .. (L.zone or "") .. "\t" .. (UnitName and UnitName("player") or "") .. "\t" .. (L.file or "")
  end
  if customOK() then writeCustom(RUN, text, "w") return end
  if ExportFile then pcall(ExportFile, "octo_run.txt", text) end
end
-- the note's text: the CustomData one once it exists, else the 5.x one in imports
function OG_RunText()
  local text = readCustom(RUN)
  if text then return text end
  if not ImportFile then return nil end
  local ok, t = pcall(ImportFile, "octo_run.txt")
  if ok and type(t) == "string" then return t end
  return nil
end
function OG_RunRead()
  local text = OG_RunText()
  if not text then return nil end
  local _, _, t0, parts, d, label, zone, who, file = string.find(text, "^(%d+)\t(%d+)\t(%d+)\t([^\t\r\n]*)\t([^\t\r\n]*)\t?([^\t\r\n]*)\t?([^\r\n]*)")
  if not t0 then return nil end
  -- the folder is shared by all characters: only the one that was recording carries on
  if who and who ~= "" and UnitName and who ~= UnitName("player") then return nil end
  return { t0 = tonumber(t0), parts = tonumber(parts), date = tonumber(d), label = label ~= "" and label or nil, zone = zone,
    file = (file and file ~= "") and file or nil }
end

-- the record is read back into the saved file (log.full), so OctoGear.lua alone holds the whole log:
-- when the log stops, and at login for any log with parts that aren't in yet. The files stay as a backup.
local function join(L)
  if not L or not (L.files or L.file) then return end
  -- 5.9: one long string per part, never one string per line. WoW loads the saved file as one Lua chunk, and
  -- Lua 5.0 allows only about 262,000 different strings in it: a full raid (MC is ~265,000 lines) went over,
  -- the game could not load the file, and the add-on started again from empty (all logs lost).
  local out = {}
  if L.files then
    if not ImportFile then return end
    for i, name in ipairs(L.files) do
      local ok, text = pcall(ImportFile, name)
      -- a part is missing: keep what was saved before, the planner names the missing files
      if not ok or type(text) ~= "string" then return end
      text = string.gsub(text, "#octo[^\r\n]*[\r\n]*", "")
      text = string.gsub(text, "\r", "")
      out[i] = text
    end
  end
  -- 6.1.8 (freeze fix B): a log written to CustomData (Nampower) keeps its whole record in that file only. Reading
  -- it back into the saved file froze the game when the log stopped (about 0.5 s for an 18 MB MC log) and made the
  -- saved file 32 MB, read on every /reload and written on every logout. Players, New loot and /og report read the
  -- file itself. Only the imports-folder parts (no Nampower) are still joined: there the saved copy is the only one.
  if table.getn(out) == 0 then return end
  L.full = out
  L.fullFmt = 2
  L.fullParts = table.getn(out)
end
OG_LogJoin = join
local jf = CreateFrame("Frame")
jf:RegisterEvent("PLAYER_ENTERING_WORLD")
jf:SetScript("OnEvent", function()
  jf:UnregisterEvent("PLAYER_ENTERING_WORLD")
  local db = OctoGearDB
  local c = db and db.chars and db.chars[(UnitName("player") or "?") .. " - " .. (GetRealmName() or "?")]
  if not c or not c.logs then return end
  if OG_ClientInfo then c.client = OG_ClientInfo() end
  -- only the newest logs keep their whole record inside OctoGear.lua, so the file stays small and
  -- saves quickly. Older logs keep their fight summaries; their whole record stays in its file.
  local n = table.getn(c.logs)
  local freed = false
  for i, L in ipairs(c.logs) do
    if i <= n - KEEP_FULL then
      if L.full and (L.files or L.file) then L.full = nil; L.fullParts = nil; L.trimmed = 1; freed = true end
    elseif L.file and not L.files then
      -- 6.1.8 (B): once, the whole-record copy of a CustomData log leaves the saved file when the file holds it all
      if L.full then
        local n = 0
        for _, x in ipairs(L.full) do if type(x) == "string" then n = n + string.len(x) end end
        local text = readCustom(L.file)
        if text then freed = true end
        if type(text) == "string" and string.len(text) >= n * 0.98 then L.full = nil; L.fullParts = nil; L.fullFmt = nil end
      end
    elseif L.files and not L.trimmed then
      local parts = table.getn(L.files)
      if (L.fullParts or 0) < parts or (L.full and L.fullFmt ~= 2) then join(L) end
    end
  end
  -- 6.1.8 (B): text dropped or read above (up to 25 MB the first time) is cleared now, on the loading screen.
  -- Left alone, the game clears it later in one go, in whatever frame it lands in (21 ms on the Mac, maybe in a fight).
  if freed and collectgarbage then pcall(collectgarbage) end
end)

local function put(code, text)
  if not attach() or full then return end
  -- 6.0.1: paused (you left the instance): nothing is recorded until you're back
  if LOG.paused then return end
  if table.getn(LOG.ev) >= CHUNK * 2 or (table.getn(LOG.ev) >= CHUNK and not UnitAffectingCombat("player")) then flush() end
  local ev = LOG.ev
  if table.getn(ev) >= MAX_EV then
    full = true
    DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("The full record is full at %d lines. /og log <new name> starts a new one.", MAX_EV))
    pcall(function() UIErrorsFrame:AddMessage(OG_L("Octo log is full. /og log <new name> starts a new one."), 1, 0.3, 0.3, 1, 8) end)
    return
  end
  if gapAt then local g = gapAt; gapAt = nil; table.insert(ev, string.format("%.1f\t%s\t%s", clock(), "L", g)) end
  if not warned and table.getn(ev) >= MAX_EV * 0.9 then
    warned = true
    DEFAULT_CHAT_FRAME:AddMessage("|cff9f7aea[OctoGear]|r " .. OG_L("The full record is 90% full. /og log <new name> saves it and starts a new one."))
  end
  local c = clock()
  LOG.lastT = c
  table.insert(ev, string.format("%.1f\t%s\t%s", c, code, text or ""))
end
OG_RawPut = put

-- ---------- group ----------
local lastGroup = ""
local function groupNow()
  local out = {}
  local function add(u, sub, rank)
    if not UnitExists(u) then return end
    local _, cls = UnitClass(u)
    table.insert(out, (UnitName(u) or "?") .. ":" .. (cls or "?") .. ":" .. (UnitLevel(u) or 0) .. ":" .. (sub or 0) .. ":" .. (rank or 0))
  end
  local n = GetNumRaidMembers and GetNumRaidMembers() or 0
  if n > 0 then
    for i = 1, n do local name, rank, sub = GetRaidRosterInfo(i); if name then add("raid" .. i, sub, rank) end end
  else
    add("player", 1, (IsPartyLeader and IsPartyLeader()) and 2 or 0)
    for i = 1, GetNumPartyMembers() do add("party" .. i, 1, (GetPartyLeaderIndex and GetPartyLeaderIndex() == i) and 2 or 0) end
  end
  table.sort(out)
  return table.concat(out, ",")
end
local function checkGroup(force)
  local g = groupNow()
  if force or g ~= lastGroup then lastGroup = g; put("G", g) end
end

-- ---------- your energy, rage, mana and health ----------
local last = {}
local function power()
  local p = UnitMana("player") or 0
  local t = UnitPowerType and UnitPowerType("player") or 0
  local key = "P" .. t
  if last.pt ~= t or last.p ~= p then last.pt = t; last.p = p; put(key, p .. "/" .. (UnitManaMax("player") or 0)) end
end
local function health()
  local h = UnitHealth("player") or 0
  if last.h ~= h then last.h = h; put("H", h .. "/" .. (UnitHealthMax("player") or 0)) end
end

-- ---------- every cast near you (SuperWoW) ----------
local names = {}
local function nameOf(guid)
  if not guid or guid == "" or guid == "0x0000000000000000" then return "" end
  local n = names[guid]
  if n then return n end
  -- your own casts: right after a login or /reload the game can still answer "Unknown" for your own GUID
  local _, me = UnitExists("player")
  if guid == me then n = UnitName("player") or "" else n = UnitName(guid) or "" end
  -- "Unknown" is never kept, so the real name is asked again on the next cast
  if n ~= "" and n ~= "Unknown" and n ~= UNKNOWNOBJECT then names[guid] = n end
  return n
end

local ev = CreateFrame("Frame")
for _, e in ipairs(CH) do ev:RegisterEvent(e) end
for _, e in ipairs({ "UNIT_ENERGY", "UNIT_RAGE", "UNIT_MANA", "UNIT_HEALTH", "UNIT_DISPLAYPOWER", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
  "PLAYER_TARGET_CHANGED", "PARTY_MEMBERS_CHANGED", "RAID_ROSTER_UPDATE", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD", "PLAYER_DEAD", "PLAYER_UNGHOST" }) do
  ev:RegisterEvent(e)
end
pcall(function() ev:RegisterEvent("UNIT_CASTEVENT") end)
-- 6.0.2: the order of the position numbers for this log (see "where everyone stands" below); declared here so
-- the log start below sets this one and not a global
local swapXY = false
ev:SetScript("OnEvent", function()
  if not attach() then wasOn = false return end
  if not wasOn then
    -- first event of a new or resumed log: write where we are and who is with us
    wasOn = true
    put("Z", (OG_Zone() or "") .. "|" .. (GetSubZoneText and GetSubZoneText() or ""))
    -- which game mods and versions recorded this (5.9), and the order of the position numbers once known
    if OG_ClientLine then put("V", OG_ClientLine()) end
    local db = OctoGearDB
    local sw = SUPERWOW_VERSION and tostring(SUPERWOW_VERSION) or "?"
    swapXY = false
    if db and db.xy and db.xy.order and db.xy.sw == sw then
      swapXY = db.xy.order == "yx"
      put("O", "xy")
    end
    checkGroup(true); last = {}; power(); health()
    -- 5.14.3: a log started (or resumed) during a fight, for example on a world boss already pulled, gets its
    -- combat start here; otherwise its first combat line is the end and the site found no pull (3 Dec 2026)
    if event ~= "PLAYER_REGEN_DISABLED" and UnitAffectingCombat("player") then put("C", "1") end
  end
  local c = CHN[event]
  if c then if not skipLine(arg1) then put(c, arg1) end return end
  if event == "UNIT_CASTEVENT" then
    if arg3 == "MAINHAND" or arg3 == "OFFHAND" then return end
    local sn, rank = "", ""
    if type(SpellInfo) == "function" then
      local ok, a, b = pcall(SpellInfo, arg4)
      if ok then sn = type(a) == "string" and a or nil; rank = type(b) == "string" and b or nil end
    end
    put("S", arg3 .. "|" .. nameOf(arg1) .. "|" .. nameOf(arg2) .. "|" .. (sn or arg4 or "") .. "|" .. (rank or "") .. "|" .. (arg4 or "") .. "|" .. (arg5 or 0))
  elseif event == "UNIT_ENERGY" or event == "UNIT_RAGE" or event == "UNIT_MANA" or event == "UNIT_DISPLAYPOWER" then
    if arg1 == "player" then power() end
  elseif event == "UNIT_HEALTH" then
    if arg1 == "player" then health() end
  elseif event == "PLAYER_REGEN_DISABLED" then put("C", "1")
  elseif event == "PLAYER_REGEN_ENABLED" then put("C", "0")
  elseif event == "PLAYER_TARGET_CHANGED" then
    local _, guid = UnitExists("target")
    put("T", (UnitName("target") or "") .. "|" .. (UnitLevel("target") or "") .. "|" .. (UnitClassification and UnitClassification("target") or "") .. "|" .. (type(guid) == "string" and guid or ""))
  elseif event == "PARTY_MEMBERS_CHANGED" or event == "RAID_ROSTER_UPDATE" then checkGroup()
  elseif event == "ZONE_CHANGED_NEW_AREA" or event == "PLAYER_ENTERING_WORLD" then
    put("Z", (OG_Zone() or "") .. "|" .. (GetSubZoneText and GetSubZoneText() or ""))
    checkGroup()
  elseif event == "PLAYER_DEAD" then put("D", "1")
  elseif event == "PLAYER_UNGHOST" then put("D", "0")
  end
end)

-- ---------- where everyone stands ----------
-- "X" lines: name:x:y;name:x:y in world yards (SuperWoW UnitPosition). Only people who moved more than a yard,
-- plus everyone every 10 seconds. Without SuperWoW, "Y" lines use the map position (0-1000) where the zone has a map.
local posLast, posFull, posT = {}, 0, 0
-- 6.0.2 (addendum 5 §6): some SuperWoW versions give the two position numbers the other way round. When the order
-- is known for this SuperWoW version at the start of a log, the add-on turns them back as it writes them and the
-- log says "O xy". When it isn't known yet, the log keeps the numbers as they come and the order is written once
-- it's found (Client.lua), as before, so one log never mixes the two.
function OG_PosSwapped() return swapXY end
local posNow = {}
-- Geo 12 Dec (freezes): no new tables or strings per sample. One unit list, unit names made once, and the
-- "last sent" pairs filled again in place. A Lua clean-up stops the game, so less garbage = fewer stops.
local RAIDU, PARTYU, UL, ULn = {}, {}, {}, 0
for i = 1, 40 do RAIDU[i] = "raid" .. i; RAIDU[i .. "t"] = "raid" .. i .. "target" end
for i = 1, 4 do PARTYU[i] = "party" .. i; PARTYU[i .. "t"] = "party" .. i .. "target" end
local TGT = { player = "playertarget" }
for i = 1, 40 do TGT[RAIDU[i]] = RAIDU[i .. "t"] end
for i = 1, 4 do TGT[PARTYU[i]] = PARTYU[i .. "t"] end
local function units()
  for i = ULn, 1, -1 do UL[i] = nil end
  local n = GetNumRaidMembers and GetNumRaidMembers() or 0
  if n > 0 then for i = 1, n do UL[i] = RAIDU[i] or ("raid" .. i) end; ULn = n
  else
    UL[1] = "player"; local k = GetNumPartyMembers() or 0
    for i = 1, k do UL[i + 1] = PARTYU[i] or ("party" .. i) end; ULn = k + 1
  end
  return UL
end
local function put2(t, a, b, c) if t then t[1], t[2], t[3] = a, b, c; return t end return { a, b, c } end
local OUT, POSPOOL = {}, {}
local function clearOut() for i = table.getn(OUT), 1, -1 do OUT[i] = nil end; table.setn(OUT, 0); return OUT end
local function samplePos()
  local now = GetTime()
  local all = now - posFull >= 10
  if all then posFull = now end
  local out, code = clearOut(), "X"
  for i = table.getn(posNow), 1, -1 do posNow[i] = nil end; table.setn(posNow, 0)
  local useMap = not UnitPosition
  if useMap then
    if WorldMapFrame and WorldMapFrame:IsVisible() then return end
    if SetMapToCurrentZone then SetMapToCurrentZone() end
    code = "Y"
  end
  for _, u in ipairs(units()) do
    if UnitExists(u) and not UnitIsDeadOrGhost(u) then
      local name = UnitName(u)
      local x, y
      if useMap then
        local a, b = GetPlayerMapPosition(u)
        if a and (a > 0 or b > 0) then x, y = math.floor(a * 1000 + 0.5), math.floor(b * 1000 + 0.5) end
      else
        local ok, a, b = pcall(UnitPosition, u)
        if ok and type(a) == "number" and type(b) == "number" then
          -- 6.2.3: table.insert, not posNow[k] = ...: after table.setn(posNow, 0) a plain assignment leaves the size
          -- at 0, so only one person was kept and boss positions (3 or more needed) were never found
          local k = table.getn(posNow) + 1; POSPOOL[k] = put2(POSPOOL[k], u, a, b); table.insert(posNow, POSPOOL[k])
          if swapXY then a, b = b, a end
          x, y = math.floor(a * 10 + 0.5) / 10, math.floor(b * 10 + 0.5) / 10
        end
      end
      if name and x then
        local l = posLast[name]
        if all or not l or math.abs(l[1] - x) + math.abs(l[2] - y) >= 1 then
          posLast[name] = put2(l, x, y)
          table.insert(out, name .. ":" .. x .. ":" .. y)
        end
      end
    end
  end
  if table.getn(out) > 0 then put(code, table.concat(out, ";")) end
end
-- "B" lines: where the bosses stand and which way they face, from what the raid has targeted (SuperWoW).
-- boss:x:y:facing:health%:target;...  facing in radians when the game gives it, else empty (the planner then
-- points the boss at its target). Only bosses (skull level or world boss), only in combat, only when something
-- changed, plus every 5 seconds.
local function pct(v, m) if not v or not m or m <= 0 then return 0 end return math.floor(v / m * 100 + 0.5) end
local bossLast, bossFull = {}, 0
-- SuperWoW only gives positions of friendly units, so a boss is found from how far raid members are from it
-- (UnitXP distanceBetween), like a GPS: least squares over up to 8 members. Rough by a yard or two.
local BP = {}   -- the up to 8 people used, filled again in place (no new tables per sample)
local function bossPos(t)
  -- 15 Dec: "UnitPosition and pcall(...)" kept only pcall's first value, so a and b were always nil
  local ok, a, b = false, nil, nil
  if UnitPosition then ok, a, b = pcall(UnitPosition, t) end
  if ok and type(a) == "number" and type(b) == "number" and (a ~= 0 or b ~= 0) then return a, b end
  if type(UnitXP) ~= "function" or not GeoXP then return nil end
  local P, n = BP, 0
  for _, m in ipairs(posNow) do
    local d = GeoXP("distanceBetween", m[1], t)   -- 15 Dec: safe call (no loading screen, units exist, pcall)
    if type(d) == "number" and d >= 0 and d < 100 then n = n + 1; P[n] = put2(P[n], m[2], m[3], d) end
    if n >= 8 then break end
  end
  if n < 3 then return nil end
  local x0, y0, d0 = P[1][1], P[1][2], P[1][3]
  local a11, a12, a22, b1, b2 = 0, 0, 0, 0, 0
  for i = 2, n do
    local ax, ay = 2 * (P[i][1] - x0), 2 * (P[i][2] - y0)
    local rhs = d0 * d0 - P[i][3] * P[i][3] + P[i][1] * P[i][1] - x0 * x0 + P[i][2] * P[i][2] - y0 * y0
    a11 = a11 + ax * ax; a12 = a12 + ax * ay; a22 = a22 + ay * ay; b1 = b1 + ax * rhs; b2 = b2 + ay * rhs
  end
  local det = a11 * a22 - a12 * a12
  if math.abs(det) < 0.001 then return nil end
  return (b1 * a22 - b2 * a12) / det, (a11 * b2 - a12 * b1) / det
end
local function sampleBoss()
  if not UnitPosition then return end
  local now = GetTime()
  local all = now - bossFull >= 5
  if all then bossFull = now end
  local out, seen = {}, {}
  for _, u in ipairs(units()) do
    local t = TGT[u] or (u .. "target")
    if UnitExists(t) and UnitCanAttack("player", t) and not UnitIsDead(t) then
      local c, lv = UnitClassification(t), UnitLevel(t)
      -- raid bosses (skull level), and dungeon bosses: elite and at least 2 levels above you
      if (c == "worldboss" or lv == -1 or ((c == "elite" or c == "rareelite") and lv >= (UnitLevel("player") or 60) + 2))
        and not (OG_IsDummy and OG_IsDummy(UnitName(t))) then
        local _, guid = UnitExists(t)
        local name = UnitName(t)
        local key = guid or name
        if name and not seen[key] then
          seen[key] = true
          local a, b = bossPos(t)
          if a then
            if swapXY then a, b = b, a end
            local x, y = math.floor(a * 10 + 0.5) / 10, math.floor(b * 10 + 0.5) / 10
            local f = ""
            -- with turned-back numbers the facing is left empty: the planner then points the boss at its target
            if UnitFacing and not swapXY then
              local okf, v = pcall(UnitFacing, t)
              if okf and v then f = math.floor(v * 100 + 0.5) / 100 end
            end
            local hp = pct(UnitHealth(t), UnitHealthMax(t))
            local tg = UnitName(t .. "target") or ""
            local l = bossLast[key]
            local moved = not l or math.abs(l[1] - x) + math.abs(l[2] - y) >= 1 or l[3] ~= f or l[5] ~= tg or math.abs(l[4] - hp) >= 3
            if all or moved then
              bossLast[key] = { x, y, f, hp, tg }
              table.insert(out, name .. ":" .. x .. ":" .. y .. ":" .. f .. ":" .. hp .. ":" .. tg)
            end
          end
        end
      end
    end
  end
  if table.getn(out) > 0 then put("B", table.concat(out, ";")) end
end
-- "H" lines: name:health%:power%:type;... (type 0 mana, 1 rage, 3 energy). Only in combat, only people whose
-- health or power moved 3% or more, plus everyone every 10 seconds. Feeds the raid frames on the planner's map.
local hpLast, hpFull = {}, 0
local function sampleHP()
  local now = GetTime()
  local all = now - hpFull >= 10
  if all then hpFull = now end
  local out = clearOut()
  for _, u in ipairs(units()) do
    if UnitExists(u) then
      local name = UnitName(u)
      local h = UnitIsDeadOrGhost(u) and 0 or pct(UnitHealth(u), UnitHealthMax(u))
      local m = pct(UnitMana(u), UnitManaMax(u))
      local t = UnitPowerType and UnitPowerType(u) or 0
      if name then
        local l = hpLast[name]
        if all or not l or math.abs(l[1] - h) >= 3 or math.abs(l[2] - m) >= 3 or l[3] ~= t then
          hpLast[name] = put2(l, h, m, t)
          table.insert(out, name .. ":" .. h .. ":" .. m .. ":" .. t)
        end
      end
    end
  end
  if table.getn(out) > 0 then put("H", table.concat(out, ";")) end
end
-- 7.0 test (Geo, 11 Dec: 1-2 fps in Alterac Valley fights): "R" lines, every 5 s while a log records:
-- fps|memory of all add-ons in KB (GetFramerate, gcinfo). Shows when the game slowed down and what was going on then.
-- 6.2.2 (Geo, 12 Dec): R = fps|memory KB|next clean-up at KB|longest frame ms|frames over 100 ms|calm clean-ups.
-- The fps average hides short freezes; the longest frame in the 5 s shows them, and the clean-up point shows
-- how close the game's next memory clean-up (a stop of every add-on) is.
local rateT, worst, slow, calmN, lastKb = 0, 0, 0, 0, nil
local GAP   -- room the game leaves between clean-ups, learnt from the game's own clean-ups
local function sampleRate(now)
  if now - rateT < 5 then return end
  rateT = now
  local fps = GetFramerate and GetFramerate() or nil
  local kb, thr
  if gcinfo then kb, thr = gcinfo() end
  -- the game just cleaned up by itself: remember how much room it gives until the next one
  if kb and thr and lastKb and kb < lastKb - 3000 and thr > kb then GAP = thr - kb end
  lastKb = kb
  if fps or kb then
    put("R", (fps and (math.floor(fps * 10 + 0.5) / 10) or "") .. "|" .. (kb or "") .. "|" .. (thr or "") .. "|"
      .. math.floor(worst * 1000 + 0.5) .. "|" .. slow .. "|" .. calmN)
  end
  worst, slow, calmN = 0, 0, 0
end
-- 6.2.2 (Geo, 12 Dec): clean-up between fights. 7 of the 12 clean-ups in the Scarlet Monastery logs fell in a fight.
-- 2 s after a fight ends, if the game's next clean-up is more than half due, it is done now, out of combat, and the
-- game's usual room is set again after it, so the next one isn't due before the next fight is over.
local calmAt, wasIn = nil, false
local function calmClean(now, inFight)
  if inFight then wasIn = true; calmAt = nil return end
  if wasIn then wasIn = false; calmAt = now + 2 end
  if not calmAt or now < calmAt then return end
  calmAt = nil
  if not (GAP and gcinfo and collectgarbage) then return end
  local kb, thr = gcinfo()
  if not thr or thr - kb > GAP / 2 then return end
  pcall(collectgarbage)
  local after = gcinfo()
  pcall(collectgarbage, after + GAP)
  lastKb = after; calmN = calmN + 1
end
OG_CalmClean = calmClean   -- tests
OG_SampleRate = sampleRate   -- tests

-- 7.0 test (Geo, 11 Dec): the battleground's final scoreboard, one "W" line when the match ends (a winner is set).
-- W = winner|match ms|battleground|column,column,...|row;row;...  winner: 0 Horde, 1 Alliance (the game's numbers).
-- row = name:faction:race:class:rank:killing blows:honorable kills:deaths:honor:n,n,... (the battleground's columns,
-- in the order of the column names). Damage and healing aren't in the game's scoreboard. Checked on Octo's Alterac
-- Valley (OctoGearBGProbe, 11 Dec): GetBattlefieldScore gives 9 values, GetBattlefieldStatData(player, column) the columns.
-- While a battleground log records, the scoreboard is asked for every 20 s (nothing is written until the end).
local function bgLog()
  if not attach() or not IsInInstance then return nil end
  local _, kind = IsInInstance()
  if kind ~= "pvp" then return nil end
  return OG_CurrentLog and OG_CurrentLog() or nil
end
local function clean(x) return (string.gsub(tostring(x == nil and "" or x), "[|;:,\t\n]", " ")) end
local function scoreLine()
  local n = GetNumBattlefieldScores and GetNumBattlefieldScores() or 0
  local nc = GetNumBattlefieldStats and GetNumBattlefieldStats() or 0
  local cols, rows = {}, {}
  for i = 1, nc do cols[i] = clean(GetBattlefieldStatInfo(i)) end
  for p = 1, n do
    local name, kb, hk, deaths, honor, faction, rank, race, class = GetBattlefieldScore(p)
    if name then
      local st = {}
      for i = 1, nc do local ok, v = pcall(GetBattlefieldStatData, p, i); st[i] = ok and tonumber(v) or 0 end
      table.insert(rows, clean(name) .. ":" .. clean(faction) .. ":" .. clean(race) .. ":" .. clean(class) .. ":" .. clean(rank)
        .. ":" .. clean(kb) .. ":" .. clean(hk) .. ":" .. clean(deaths) .. ":" .. clean(honor) .. ":" .. table.concat(st, ","))
    end
  end
  local run = GetBattlefieldInstanceRunTime and GetBattlefieldInstanceRunTime() or ""
  return GetBattlefieldWinner() .. "|" .. run .. "|" .. clean(OG_Zone() or "") .. "|"
    .. table.concat(cols, ",") .. "|" .. table.concat(rows, ";"), table.getn(rows)
end
local bgf = CreateFrame("Frame")
bgf:RegisterEvent("UPDATE_BATTLEFIELD_SCORE")
bgf:SetScript("OnEvent", function()
  local L = bgLog()
  if not L or L.bgScore or not GetBattlefieldWinner or not GetBattlefieldWinner() then return end
  local ok, line, n = pcall(scoreLine)
  if ok and n and n > 0 then put("W", line); L.bgScore = time() end
end)
local askT = 0
bgf:SetScript("OnUpdate", function()
  local now = GetTime()
  if now - askT < 20 then return end
  askT = now
  local L = bgLog()
  if L and not L.bgScore and RequestBattlefieldScoreData then RequestBattlefieldScoreData() end
end)
OG_BGScoreLine = scoreLine   -- tests
local pf = CreateFrame("Frame")
-- 6.2.3: a block still being written is finished before a loading screen, /reload or log out (nothing is lost)
pf:RegisterEvent("PLAYER_LEAVING_WORLD")
pf:RegisterEvent("PLAYER_LOGOUT")
pf:SetScript("OnEvent", function() finishPending() end)
pf:SetScript("OnUpdate", function()
  if pending then drain(STEP) end
  if not attach() then return end
  local now = GetTime()
  if arg1 then if arg1 > worst then worst = arg1 end if arg1 > 0.1 then slow = slow + 1 end end
  local inFight = UnitAffectingCombat("player")
  sampleRate(now)
  -- 6.2.3 (Geo 17 Dec): the forced clean-up between fights is off. A clean-up costs about the same however early it
  -- comes (0.4 s with 190 MB of add-on memory), so forcing it at half due only added freezes (17 -> 25 an hour in
  -- Geo's logs). The game cleans up by itself, as Chronicle leaves it. calmClean stays for the tests; the R line's
  -- last number stays 0.
  local every = inFight and 1 or 5
  if now - posT < every then return end
  posT = now
  samplePos()
  if every == 1 then sampleHP(); sampleBoss() end
end)
