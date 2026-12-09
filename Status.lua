-- 5.14: upload status from the OctoGuide watcher on Geo's Mac.
-- The watcher builds the site files after a /reload or log out and writes one line to the imports folder:
--   <unix time>\t<ok|failed|pending|skipped>\t<what was uploaded>\t<reason if failed, or "Skipped: …">
-- 5.14.2: logs the watcher left out are named ("Skipped: Thunder Bluff log (…)"), so a skipped log is never
-- taken for one that is on the site. "skipped" = nothing was uploaded, only logs were left out.
-- SuperWoW adds ".txt" to every name, so ImportFile("octo_publish_status.txt") reads octo_publish_status.txt.txt.
-- After a /reload or login the add-on looks at that line every 15 seconds for up to 10 minutes and says once,
-- in chat and in the middle of the screen, when an upload is done or has failed. /og status shows the last one.
-- Without SuperWoW (no ImportFile) it does nothing.

local PREFIX = "|cff9f7aea[OctoGear]|r "
local STATUS_FILE = "octo_publish_status.txt"
local EVERY = 15        -- seconds between looks
local FOR = 600         -- look for up to 10 minutes after a /reload or login

local function say(msg) DEFAULT_CHAT_FRAME:AddMessage(PREFIX .. msg) end

-- the line as a table {t, state, what, why}, or nil when there is no file or it can't be read
function OG_StatusRead()
  if not ImportFile then return nil end
  local ok, text = pcall(ImportFile, STATUS_FILE)
  if not ok or type(text) ~= "string" then return nil end
  local _, _, t, state, what, why = string.find(text, "^(%d+)\t(%a+)\t([^\t\r\n]*)\t?([^\r\n]*)")
  if not t then return nil end
  return { t = tonumber(t), state = state, what = what or "", why = why or "" }
end

-- 6.1.7: also used by the strip's chat lines when Settings › Show strip notices is off
local function wording(s)
  local skipped = (string.find(s.why, "^Skipped:") and ". " .. s.why) or ""
  -- 6.1.8 (O33): the frame is translated; what and why come from the Mac watcher as they are
  if s.state == "ok" then
    return OG_L("Upload done: %s is on the site%s", s.what ~= "" and s.what or OG_L("the new files"), skipped)
  elseif s.state == "skipped" then
    return OG_L("Nothing uploaded%s", skipped)
  elseif s.state == "failed" then
    return OG_L("Upload failed: %s", s.why ~= "" and s.why or OG_L("no reason given"))
  elseif s.state == "pending" then
    return OG_L("Upload pending: %s%s", s.what ~= "" and s.what or OG_L("new files"), skipped)
  end
  return OG_L("Upload status: %s", s.state)
end

OG_StatusWording = wording

local function when(t)
  if OG_UI and OG_UI.Day and date then return OG_UI.Day(t) .. " " .. date("%H:%M", t) end   -- 6.1.8: French months too
  if date then return date("%d %b %H:%M", t) end
  return tostring(t)
end

-- shows a finished result once: the time of the last one shown is kept in the saved file
local function showIfNew(s)
  if not s or (s.state ~= "ok" and s.state ~= "failed" and s.state ~= "skipped") then return false end
  local db = OctoGearDB
  if type(db) ~= "table" then return false end
  if db.pubShown and s.t <= db.pubShown then return false end
  -- 6.0 (addendum 1): no chat line; the status strip shows the result.
  -- 6.1.7: the strip marks it shown (pubShown) when it draws it, and starts its 10 seconds then
  if OG_UI and OG_UI.StripStatusNow then OG_UI.StripStatusNow(); if OG_UI.RefreshStrip then OG_UI.RefreshStrip() end end
  return true
end

-- /og status
function OG_Status()
  if not ImportFile then say(OG_L("Upload status needs SuperWoW.")) return end
  local s = OG_StatusRead()
  if not s then say(OG_L("No upload status yet.")) return end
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
  if showIfNew(OG_StatusRead()) or waited >= FOR then watcher:Hide() end
end)

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:SetScript("OnEvent", function()
  if not ImportFile then return end
  -- PLAYER_ENTERING_WORLD also fires on every loading screen: only start once per /reload or login
  ev:UnregisterEvent("PLAYER_ENTERING_WORLD")
  -- an upload that finished while the game was closed is shown at once
  if showIfNew(OG_StatusRead()) then return end
  waited, sinceLook = 0, 0
  watcher:Show()
end)
