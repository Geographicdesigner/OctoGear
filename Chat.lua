-- OctoGear: chat record (5.11)
-- Keeps what people write in chat, apart from the fight log, in its own table (OctoGearChatDB).
-- It is saved in the same OctoGear.lua file, so one upload brings both, but the site keeps them separate.
-- Every line says which chat it came from (say, yell, party, raid, guild, whisper, a channel ...),
-- so the site can show them split by chat.
-- It also turns on the game's own chat log (Logs/WoWChatLog.txt).
--
-- Line format: "<seconds since the session start>\t<chat>\t<who>\t<text>"
-- chat is one of: say yell emote party raid rl rw bg bgl guild officer wfrom wto ch:<name> sys
--   npcsay npcyell npcemote npcwhisper   (rl = raid leader, rw = raid warning, wfrom/wto = whispers in/out)

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

local KEEP_DAYS = 14         -- sessions older than this are dropped at login
local MAX_LINES = 40000      -- and the oldest sessions go when all of them together pass this
local GAP = 30 * 60          -- a login within 30 minutes of the last line carries on the same session

local KIND = {
  CHAT_MSG_SAY = "say", CHAT_MSG_YELL = "yell", CHAT_MSG_EMOTE = "emote", CHAT_MSG_TEXT_EMOTE = "emote",
  CHAT_MSG_PARTY = "party", CHAT_MSG_RAID = "raid", CHAT_MSG_RAID_LEADER = "rl", CHAT_MSG_RAID_WARNING = "rw",
  CHAT_MSG_BATTLEGROUND = "bg", CHAT_MSG_BATTLEGROUND_LEADER = "bgl",
  CHAT_MSG_GUILD = "guild", CHAT_MSG_OFFICER = "officer",
  CHAT_MSG_WHISPER = "wfrom", CHAT_MSG_WHISPER_INFORM = "wto",
  CHAT_MSG_CHANNEL = "ch", CHAT_MSG_SYSTEM = "sys",
  CHAT_MSG_MONSTER_SAY = "npcsay", CHAT_MSG_MONSTER_YELL = "npcyell",
  CHAT_MSG_MONSTER_EMOTE = "npcemote", CHAT_MSG_MONSTER_WHISPER = "npcwhisper",
}

-- channels that only carry addon data, never words people wrote
local SKIP_CHANNEL = { lft = true }

local S          -- the current session
local db

local function initDB()
  if type(OctoGearChatDB) ~= "table" then OctoGearChatDB = {} end
  db = OctoGearChatDB
  db.v = 1
  if db.on == nil then db.on = true end
  if db.file == nil then db.file = true end
  db.sessions = db.sessions or {}
  return db
end

local function trim()
  local now = time()
  local keep, total = {}, 0
  -- newest first, so the oldest are the ones dropped
  for i = table.getn(db.sessions), 1, -1 do
    local s = db.sessions[i]
    local n = table.getn(s.lines or {})
    if s.t0 and now - s.t0 < KEEP_DAYS * 86400 and total + n <= MAX_LINES and n > 0 then
      table.insert(keep, 1, s); total = total + n
    end
  end
  db.sessions = keep
end

-- 6.1.8 (O42, fix E): with Nampower, finished chat sessions move out of the saved file into a plain text file in
-- CustomData (OctoGear_chat_<date>_<who>.txt, one "#octochat" line then the session's lines, as they were saved).
-- Nothing is cut: every line stays, readable. The saved file keeps only the session still going, so /reload,
-- login and logout stay short (the saved chat was 3.3 MB). Without Nampower nothing changes.
local function carriesOn(s)
  local name, realm = UnitName("player"), GetRealmName and GetRealmName() or ""
  return s and s.char == name and s.realm == realm and s.last and time() - s.last < GAP
end
local function moveOut()
  if type(WriteCustomFile) ~= "function" or type(ReadCustomFile) ~= "function" then return end
  local keep, n = {}, table.getn(db.sessions)
  for i, s in ipairs(db.sessions) do
    local moved = false
    if not (i == n and carriesOn(s)) and type(s.lines) == "table" and table.getn(s.lines) > 0 and s.t0 then
      local name = "OctoGear_chat_" .. date("%Y-%m-%d", s.t0) .. "_" .. string.gsub(s.char or "Unknown", "[^%w]", "") .. ".txt"
      local text = "#octochat\t" .. (s.char or "") .. "\t" .. (s.realm or "") .. "\t" .. s.t0 .. "\t" .. (s.date or "") .. "\n" .. table.concat(s.lines, "\n") .. "\n"
      local ok0, before = pcall(ReadCustomFile, name)
      local n0 = (ok0 and type(before) == "string") and string.len(before) or 0
      local okw, r = pcall(WriteCustomFile, name, text, "a")
      local ok1, after = pcall(ReadCustomFile, name)
      -- moved only when the file really grew by the whole session
      moved = okw and r ~= false and ok1 and type(after) == "string" and string.len(after) >= n0 + string.len(text)
    end
    if not moved then table.insert(keep, s) end
  end
  db.sessions = keep
end

local function startSession()
  local name, realm = UnitName("player"), GetRealmName and GetRealmName() or ""
  local last = db.sessions[table.getn(db.sessions)]
  if last and last.char == name and last.realm == realm and last.last and time() - last.last < GAP then
    S = last
  else
    S = { t0 = time(), date = date("%Y-%m-%d %H:%M:%S"), char = name, realm = realm, lines = {} }
    table.insert(db.sessions, S)
  end
end

-- addon traffic looks like "PWB:10610:A-O-09..." or "AuxData,..." : one word, no spaces, with : or ,
local function isAddonData(msg)
  if string.find(msg, " ") then return false end
  return string.len(msg) > 6 and string.find(msg, "^[%a_]+[%w_]*[:,]") ~= nil and string.find(msg, "%d") ~= nil
end

local function clean(s)
  s = string.gsub(s or "", "[\t\n\r]", " ")
  return s
end

local function record(event)
  if not db or not db.on or not S then return end
  local kind = KIND[event]
  if not kind then return end
  local msg, who = arg1 or "", arg2 or ""
  if msg == "" then return end
  if kind == "ch" then
    -- arg9 is the channel name; arg4 looks like "6. World"
    local cname = arg9
    if not cname or cname == "" then
      local _, _, n = string.find(arg4 or "", "^%d+%.%s*(.+)$")
      cname = n or arg4 or "?"
    end
    local _, _, base = string.find(cname, "^(.-)%s+%-%s+")   -- "General - Stormwind" -> "General"
    cname = base or cname
    if SKIP_CHANNEL[string.lower(cname)] or isAddonData(msg) then return end
    kind = "ch:" .. cname
  elseif kind ~= "sys" and isAddonData(msg) then
    return
  end
  local now = time()
  table.insert(S.lines, (now - S.t0) .. "\t" .. kind .. "\t" .. clean(who) .. "\t" .. clean(msg))
  S.last = now
end

local function fileLog()
  if not LoggingChat then return end
  if db.file and not LoggingChat() then LoggingChat(1) end
end

local ev = CreateFrame("Frame")
for e in pairs(KIND) do pcall(function() ev:RegisterEvent(e) end) end
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
  if event == "PLAYER_ENTERING_WORLD" then
    if not S then initDB(); moveOut(); trim(); startSession() end
    fileLog()
    return
  end
  record(event)
end)

function OG_Chat(arg)
  initDB()
  arg = string.lower(arg or "")
  if arg == "off" then db.on = false; say(OG_L("Chat record is off. /og chat on turns it back on."))
  elseif arg == "on" then db.on = true; say(OG_L("Chat record is on."))
  elseif arg == "file off" then
    db.file = false; if LoggingChat then LoggingChat(0) end; say(OG_L("The game's chat log file (Logs/WoWChatLog.txt) is off."))
  elseif arg == "file on" then
    db.file = true; fileLog(); say(OG_L("The game's chat log file (Logs/WoWChatLog.txt) is on."))
  elseif arg == "clear" then
    db.sessions = {}; S = nil; startSession(); say(OG_L("Saved chat deleted."))
  else
    local n = 0
    for _, s in ipairs(db.sessions) do n = n + table.getn(s.lines or {}) end
    say(OG_L(db.on and "Chat record is on: %d lines in %d sessions (kept %d days)." or "Chat record is off: %d lines in %d sessions (kept %d days).", n, table.getn(db.sessions), KEEP_DAYS) .. " " ..
      OG_L((LoggingChat and LoggingChat()) and "Game chat log file: on." or "Game chat log file: off."))
    say(OG_L("/og chat on | off    /og chat file on | off  (Logs/WoWChatLog.txt)    /og chat clear  delete saved chat"))
  end
end

-- 6.0: the window's Settings tab reads and sets the two chat switches without chat lines
function OG_ChatState() initDB(); return db.on and true or false, db.file and true or false end
function OG_ChatSet(which, on)
  initDB()
  if which == "on" then db.on = on and true or false
  elseif which == "file" then
    db.file = on and true or false
    if LoggingChat then LoggingChat(on and 1 or 0) end
  end
end
