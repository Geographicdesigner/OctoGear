-- OctoGear 6.1.8 (O33): French. OG_L("English text", ...) gives the text in the player's language.
-- The English text is the key; OG_FR (Locale_FR.lua) holds the French. A missing French text shows the English.
-- Blanks: %s and %d, filled from the extra arguments (string.format), only when there are some.
-- The language: OctoGearDB.lang ("en" / "fr"; nil = Auto, follows the game client). Changes apply after /reload.

OG_FR = OG_FR or {}
-- a key whose English words differ from the key (the same English word with two meanings): OG_EN[key] = English
OG_EN = { ["Hit (amount)"] = "Hit", ["Back (button)"] = "Back", ["On (target)"] = "On", ["On (switch)"] = "On", ["All (fights)"] = "All",
  ["Off (switch)"] = "Off" }

local cached
function OG_Lang()
  if cached then return cached end
  local db = OctoGearDB
  local l = type(db) == "table" and db.lang
  if l ~= "en" and l ~= "fr" then l = (GetLocale and GetLocale() == "frFR") and "fr" or "en" end
  -- the saved setting is read once it's loaded (VARIABLES_LOADED); before that, don't keep the guess
  if type(db) == "table" then cached = l end
  return l
end
function OG_LangReset() cached = nil end   -- tests

function OG_L(key, ...)
  if OG_L_SEEN then OG_L_SEEN[key] = true end   -- tests: every text asked for
  local t = OG_EN[key] or key
  if OG_Lang() == "fr" then t = OG_FR[key] or t end
  if arg.n > 0 then
    local ok, s = pcall(string.format, t, unpack(arg))
    if ok then return s end
    local e = OG_EN[key] or key
    if t ~= e then ok, s = pcall(string.format, e, unpack(arg)); if ok then return s end end
    return e
  end
  return t
end

-- 6.2.2: the same text in a given language (the setup page switches its words at once; the rest after /reload)
function OG_LIn(lang, key, ...)
  if OG_L_SEEN then OG_L_SEEN[key] = true end   -- tests: every text asked for
  local t = OG_EN[key] or key
  if lang == "fr" then t = OG_FR[key] or t end
  if arg.n > 0 then
    local ok, s = pcall(string.format, t, unpack(arg))
    if ok then return s end
    return OG_EN[key] or key
  end
  return t
end

-- Uppercase that also lifts French letters (é → É, œ → Œ); string.upper leaves them small.
function OG_Upper(s)
  s = string.upper(s or "")
  s = string.gsub(s, "\195([\160-\190])", function(c)
    local b = string.byte(c)
    if b == 183 then return "\195" .. c end   -- ÷ has no capital
    return "\195" .. string.char(b - 32)
  end)
  s = string.gsub(s, "\197\147", "\197\146")   -- œ → Œ
  return s
end
