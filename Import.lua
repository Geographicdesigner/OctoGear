-- OctoGear 6.1: one-time copy of the old OctoPlannerExport add-on's saved data (addendum 6 section 8).
-- WoW only loads a saved file for an add-on installed under that folder name, so this works only while the old
-- add-on is still installed and loaded. Then, once (OctoGearDB.imported marks it):
--  - logs (with their part file names), gear and talent records, bank, and the item scan are copied into OctoGearDB;
--  - nothing OctoGear already has is overwritten: a log OctoGear has (same start time) stays OctoGear's, and a
--    character field OctoGear already has is kept;
--  - logs are copied newest first, only while the character has room under OctoGear's 10-log limit, so none of
--    OctoGear's own logs is pushed out by the copy;
--  - the old data is left untouched (everything is copied, never moved or shared).
-- Two add-ons at once: the old one must not record fights at the same time. While both are loaded, OctoGear stops
-- the old add-on's log (its own "/ope log stop", which saves it) and turns its log command off for the session.

local PREFIX = "|cff9f7aea[OctoGear]|r "
local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end
local MAX_LOGS = 10
-- character fields that are not data to copy (the old add-on's own state)
local SKIP = { logs = true }

local function copy(v)
  if type(v) ~= "table" then return v end
  local o = {}
  for k, x in pairs(v) do o[k] = copy(x) end
  return o
end
local function logKey(L) return L and (L.t0 or L.date) end

-- the copy itself (returns what was copied); old = OctoPlannerExportDB, db = OctoGearDB
function OG_ImportOld(old, db)
  local n = { chars = 0, logs = 0, skipped = 0, kept = 0, fields = 0, items = 0, spells = 0 }
  if type(old) ~= "table" or type(db) ~= "table" then return n end
  db.chars = db.chars or {}
  for key, oc in pairs(old.chars or {}) do
    if type(oc) == "table" then
      local c = db.chars[key]
      if not c then c = {}; db.chars[key] = c; n.chars = n.chars + 1 end
      -- character fields (gear, bags, bank, talents, spells, skills, ...): only the ones OctoGear doesn't have
      for k, v in pairs(oc) do
        if not SKIP[k] and c[k] == nil then c[k] = copy(v); n.fields = n.fields + 1 end
      end
      -- logs: the ones OctoGear doesn't have, newest first, while there is room
      if type(oc.logs) == "table" and table.getn(oc.logs) > 0 then
        c.logs = c.logs or {}
        local have = {}
        for _, L in ipairs(c.logs) do if logKey(L) then have[logKey(L)] = true end end
        local new = {}
        for _, L in ipairs(oc.logs) do
          if type(L) == "table" then
            if logKey(L) and have[logKey(L)] then n.kept = n.kept + 1 else table.insert(new, L) end
          end
        end
        table.sort(new, function(a, b) return (logKey(a) or 0) > (logKey(b) or 0) end)
        for _, L in ipairs(new) do
          if table.getn(c.logs) < MAX_LOGS then
            local x = copy(L)
            -- a log the old add-on left "recording" is copied as stopped: OctoGear never resumes the old one's log
            if x.live then x.live = nil; x.ended = x.ended or ((x.t0 or x.date or 0) + math.floor(x.lastT or 0)) end
            x.imported = 1
            table.insert(c.logs, x)
            n.logs = n.logs + 1
          else n.skipped = n.skipped + 1 end
        end
        table.sort(c.logs, function(a, b) return (logKey(a) or 0) < (logKey(b) or 0) end)
      end
    end
  end
  -- item scan: items and spells OctoGear hasn't saved yet; the scan position only when OctoGear has none
  if type(old.items) == "table" then
    db.items = db.items or {}
    for id, v in pairs(old.items) do if db.items[id] == nil then db.items[id] = copy(v); n.items = n.items + 1 end end
  end
  if type(old.spells) == "table" then
    db.spells = db.spells or {}
    for id, v in pairs(old.spells) do if db.spells[id] == nil then db.spells[id] = copy(v); n.spells = n.spells + 1 end end
  end
  if type(old.scan) == "table" and db.scan == nil then db.scan = copy(old.scan) end
  return n
end

-- ---------- the old add-on's logging ----------
local origLog = nil      -- the old add-on's own log command
local function stopOld()
  if origLog or type(OPE_Log) ~= "function" then return origLog ~= nil end
  origLog = OPE_Log
  -- its log, if one is recording, is stopped the old add-on's own way (saved, nothing lost)
  if type(OPE_CurrentLog) == "function" and OPE_CurrentLog() then pcall(origLog, "stop") end
  -- then its log command (and its automatic start in raids, which uses the same command) is off for the session
  OPE_Log = function()
    say(OG_L("The old OctoPlannerExport add-on doesn't record while OctoGear is on. OctoGear records your raids (/og log)."))
  end
  return true
end
OG_ImportStopOld = stopOld

-- ---------- at login ----------
local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
local wait = 0
f:SetScript("OnEvent", function()
  f:UnregisterEvent("PLAYER_ENTERING_WORLD")
  local loaded = IsAddOnLoaded and IsAddOnLoaded("OctoPlannerExport")
  if not loaded or type(OctoGearDB) ~= "table" then return end
  if not OctoGearDB.imported and type(OctoPlannerExportDB) == "table" then
    local n = OG_ImportOld(OctoPlannerExportDB, OctoGearDB)
    OctoGearDB.imported = { t = time(), logs = n.logs, kept = n.kept, skipped = n.skipped, chars = n.chars,
      fields = n.fields, items = n.items, spells = n.spells }
    -- nothing new (everything was already in OctoGear, like Geo's account copied by hand): the mark only
    if n.logs + n.chars + n.fields + n.items + n.spells > 0 then
      say(OG_L("Your old OctoPlannerExport data was copied. You can delete the OctoPlannerExport folder."))
    end
  end
  stopOld()
  -- the old add-on may pick its log back up a moment later (after a crash): look again for 10 seconds
  wait = 10
  f:SetScript("OnUpdate", function()
    wait = wait - (arg1 or 0)
    if origLog and type(OPE_CurrentLog) == "function" and OPE_CurrentLog() then pcall(origLog, "stop") end
    if wait <= 0 then f:SetScript("OnUpdate", nil) end
  end)
end)
