-- 5.14: upload status from the OctoGuide watcher on Geo's Mac.
-- The watcher builds the site files after a /reload or log out and writes one line to the imports folder:
--   <unix time>\t<ok|failed|pending|skipped>\t<what was uploaded>\t<reason if failed, or "Skipped: …">
-- 5.14.2: logs the watcher left out are named ("Skipped: Thunder Bluff log (…)"), so a skipped log is never
-- taken for one that is on the site. "skipped" = nothing was uploaded, only logs were left out.
-- SuperWoW adds ".txt" to every name, so ImportFile("octo_publish_status.txt") reads octo_publish_status.txt.txt.
-- After a /reload or login the add-on looks at that line every 15 seconds for up to 10 minutes and says once,
-- in chat and in the middle of the screen, when an upload is done or has failed. /ope status shows the last one.
-- Without SuperWoW (no ImportFile) it does nothing.

local PREFIX = "|cff9f7aea[Octo Planner Export]|r "
local STATUS_FILE = "octo_publish_status.txt"
local EVERY = 15        -- seconds between looks
local FOR = 600         -- look for up to 10 minutes after a /reload or login

local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

-- the line as a table {t, state, what, why}, or nil when there is no file or it can't be read
function OPE_StatusRead()
  if not ImportFile then return nil end
  local ok, text = pcall(ImportFile, STATUS_FILE)
  if not ok or type(text) ~= "string" then return nil end
  local _, _, t, state, what, why = string.find(text, "^(%d+)\t(%a+)\t([^\t\r\n]*)\t?([^\r\n]*)")
  if not t then return nil end
  return { t = tonumber(t), state = state, what = what or "", why = why or "" }
end

local function wording(s)
  local skipped = (string.find(s.why, "^Skipped:") and ". " .. s.why) or ""
  if s.state == "ok" then
    return "Upload done: " .. (s.what ~= "" and s.what or "the new files") .. " is on the site" .. skipped
  elseif s.state == "skipped" then
    return "Nothing uploaded" .. skipped
  elseif s.state == "failed" then
    return "Upload failed: " .. (s.why ~= "" and s.why or "no reason given")
  elseif s.state == "pending" then
    return "Upload pending: " .. (s.what ~= "" and s.what or "new files") .. " (the watcher is still working)" .. skipped
  end
  return "Upload status: " .. s.state
end

local function when(t)
  if date then return date("%d %b %H:%M", t) end
  return tostring(t)
end

-- shows a finished result once: the time of the last one shown is kept in the saved file
local function showIfNew(s)
  if not s or (s.state ~= "ok" and s.state ~= "failed" and s.state ~= "skipped") then return false end
  local db = OctoPlannerExportDB
  if type(db) ~= "table" then return false end
  if db.pubShown and s.t <= db.pubShown then return false end
  db.pubShown = s.t
  local msg = wording(s)
  say(msg)
  if s.state == "skipped" then
    pcall(function() UIErrorsFrame:AddMessage(msg, 1, 0.8, 0.2, 1, 8) end)
  elseif s.state == "ok" then
    pcall(function() UIErrorsFrame:AddMessage(msg, 0.4, 1, 0.4, 1, 8) end)
  else
    pcall(function() UIErrorsFrame:AddMessage(msg, 1, 0.3, 0.3, 1, 8) end)
  end
  return true
end

-- /ope status
function OPE_Status()
  if not ImportFile then say("Upload status needs SuperWoW (it reads " .. STATUS_FILE .. " in the imports folder).") return end
  local s = OPE_StatusRead()
  if not s then say("No upload status yet.") return end
  say(wording(s) .. " (" .. when(s.t) .. ").")
end

-- after a /reload or login: the watcher writes "pending" about a minute after the saved file changes,
-- so keep looking for 10 minutes and stop as soon as a new result has been shown
local watcher = CreateFrame("Frame")
local waited, sinceLook = 0, 0
watcher:Hide()
watcher:SetScript("OnUpdate", function()
  local dt = arg1 or 0
  waited = waited + dt
  sinceLook = sinceLook + dt
  if sinceLook < EVERY then return end
  sinceLook = 0
  if showIfNew(OPE_StatusRead()) or waited >= FOR then watcher:Hide() end
end)

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
  if not ImportFile then return end
  -- PLAYER_ENTERING_WORLD also fires on every loading screen: only start once per /reload or login
  ev:UnregisterEvent("PLAYER_ENTERING_WORLD")
  -- an upload that finished while the game was closed is shown at once
  if showIfNew(OPE_StatusRead()) then return end
  waited, sinceLook = 0, 0
  watcher:Show()
end)
