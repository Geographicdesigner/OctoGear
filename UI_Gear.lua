-- OctoGear 6.0: Gear tab (design export §8). Three columns 330 · 370 · 370, 24 px apart, 10 px between blocks:
-- New loot · Swap now · Upgrades. Numbers come from UI_GearModel.lua (the site's own score chain).
-- The optimizer is heavy: it runs out of combat only, a few steps per frame, when the tab opens or your gear changes.
-- Registered first so the tabs read Gear · Fights · Settings.

local U = OG_UI
local M = U.GearModel
local S = U.Score
local C1, C2, C3, GAP = 330, 370, 370, 24
local P = {}          -- parts, filled by build
local model = {}      -- spec -> last finished model
local wantKey = {}    -- spec -> the gear it was built from
local swapOff, upOff = 0, 0
local function has(t, v) for _, x in ipairs(t or {}) do if x == v then return true end end; return false end

-- ---------- spec ----------
-- 6.1.3 (spec O-2): every class with a gear list on the All classes site. Druid specs are cat, bear, resto, bal;
-- another class's specs are c1, c2, ... from its ClassData file, each run on the Druid spec it is hosted on.
local function myClass() local _, c = UnitClass("player"); return c end
function U.Specs()
  if myClass() == "DRUID" then return M.SPECS end
  local o = {}
  -- Geo 11 Dec: no menu entry for the melee Survival hunter set; Lacerate picks it (U.Spec, Data 11 Dec)
  -- 6.2.2 (Lead 16 Dec, Geo option A): a spec with two weight sets (Warlock Demonology and Destruction) shows both,
  -- "Demonology · Shadow" then "Demonology · Fire"; the Fire record (set = "Fire", base = its Shadow key) follows its base
  local list = U.ClassSpecs and U.ClassSpecs() or {}
  for _, s in ipairs(list) do
    if s.name ~= U.MELEE_SV and not s.base then
      table.insert(o, { s.set and (s.name .. " · " .. s.set) or s.name, s.key })
      for _, f in ipairs(list) do if f.base == s.key then table.insert(o, { f.name .. " · " .. f.set, f.key }) end end
    end
  end
  return o
end
-- a melee weapon in the main hand (a hunter's main hand only ever holds a melee weapon): the live slot, else the save
local function meleeInHand(c)
  local ok, link = pcall(GetInventoryItemLink, "player", 16)
  if ok and link then return true end
  if ok and UnitExists and UnitExists("player") and GetInventoryItemLink then return false end
  local e = c and c.equipped and c.equipped.MainHandSlot
  return e and e.link and true or false
end
U.MeleeInHand = meleeInHand   -- tests
-- Data, 11 Dec (Geo's call): a Survival hunter is melee only with Lacerate 1/1 (Survival tree, row 5); weapons are
-- ignored (bow hunters wear strong melee weapons too). Lacerate is found by name, or on another language's client
-- by its place and icon (Survival tab, row 5, Ability_Gouge). Live talents first, else the saved ones.
local function hasLacerate(c)
  if GetNumTalents and GetTalentInfo then
    local ok, n = pcall(GetNumTalents, 3)
    if ok and n and n > 0 then
      for i = 1, n do
        local name, icon, tier, _, rank = GetTalentInfo(3, i)
        if name == "Lacerate" or (tier == 5 and icon and string.find(string.lower(icon), "ability_gouge", 1, true)) then
          return (rank or 0) >= 1
        end
      end
      return false
    end
  end
  for _, t in ipairs(c and c.talents or {}) do
    if t.name == "Lacerate" then return (t.rank or 0) >= 1 end
  end
  return false
end
U.HasLacerate = hasLacerate   -- tests
-- Survival with Lacerate 1/1 runs on the "Survival (melee)" set, else the ranged (bow) Survival set
local function hunterSet(list, key, c)
  if myClass() ~= "HUNTER" then return key end
  local name
  for _, s in ipairs(list) do if s.key == key then name = s.name end end
  if name ~= "Survival" and name ~= U.MELEE_SV then return key end
  local want = hasLacerate(c) and U.MELEE_SV or "Survival"
  for _, s in ipairs(list) do if s.name == want then return s.key end end
  return key
end
-- the talent tree with the most points, by name (the class file's spec names are the tree names)
local function bestTree()
  local best, bn = nil, 0
  for i = 1, 3 do
    local ok, name, _, pts = pcall(GetTalentTabInfo, i)
    if ok and name and (pts or 0) > bn then best, bn = name, pts end
  end
  return best
end
function U.Spec()
  local c = U.Char()
  if myClass() == "DRUID" then return M.DefaultSpec(c) end
  local list = U.ClassSpecs and U.ClassSpecs() or {}
  local pick = c and c.ui and c.ui.spec
  for _, s in ipairs(list) do if s.key == pick then return hunterSet(list, pick, c) end end
  local tree = bestTree()
  for _, s in ipairs(list) do if tree and s.name == tree then return hunterSet(list, s.key, c) end end
  return list[1] and list[1].key or nil
end
-- the Druid spec a spec runs on (a Druid spec runs on itself)
function U.HostOf(key)
  local s = U.SpecRec and U.SpecRec(key)
  return s and s.host or key
end
-- a class spec without weights on the site: its list is shown unranked, scores are "—" (spec O-2)
function U.SpecNoW(key)
  local s = U.SpecRec and U.SpecRec(key or U.Spec())
  return s and not s.w or false
end
-- 6.1.4 (W12a, S6a): weights the site marks "(estimated, pinned for review)": their source label, else nil
local EST = " (estimated, pinned for review)"
function U.SpecEst(key)
  local s = U.SpecRec and U.SpecRec(key or U.Spec())
  local w = s and s.w and s.wsrc
  if type(w) ~= "string" or string.len(w) <= string.len(EST) or string.sub(w, -string.len(EST)) ~= EST then return nil end
  return string.sub(w, 1, string.len(w) - string.len(EST))
end
-- 6.1.6 (S6a, Geo 6 Dec): no source names (no sims, guides or authors) in the add-on. The opening sentence, then
-- one plain line per spec. The sources stay in the class weights log and later on the site.
local EST_WHY = {
  WARRIOR = { Arms = "Based on a warrior simulation, adjusted for Arms.",
    Protection = "Based on warrior tank guides and simulated damage values." },
  PALADIN = { Holy = "Based on our reviewed healer weights, with more value on crit.",
    Protection = "Based on the warrior tank weights, plus spell power for threat.",
    Retribution = "Based on community stat math and melee estimates." },
  ROGUE = { Assassination = "Based on a Turtle rogue simulation on one player's raid gear.",
    Combat = "Based on a Turtle rogue simulation on one player's raid gear.",
    Subtlety = "Based on a Turtle rogue simulation on one player's raid gear." },
  PRIEST = { Discipline = "Based on our reviewed healer weights, with more value on Spirit.",
    Holy = "Based on our reviewed healer weights, with more value on Spirit.",
    Shadow = "Based on standard Classic caster values." },
  MAGE = { Arcane = "Based on a Turtle mage simulation, with hit valued like Fire.",
    Frost = "Based on the Fire Mage values, with less value on crit." },
  SHAMAN = { Elemental = "Based on standard Classic caster values.",
    Restoration = "Based on our reviewed healer weights, with more value on MP5." },
}
U.EST_WHY = EST_WHY   -- tests
-- the S6a sentence for a spec with estimated weights, else nil
function U.EstLine(key)
  local src = U.SpecEst(key)
  if not src then return nil end
  local cls, CLS = UnitClass("player")
  local s = U.SpecRec and U.SpecRec(key or U.Spec())
  local spec = (s and s.name) or (U.SpecName and U.SpecName()) or ""
  local why = EST_WHY[CLS or ""] and EST_WHY[CLS or ""][spec]
  local s = OG_L("Weights for %s %s are estimates. Scores may change.", cls or "", OG_L(spec))
  return why and (s .. " " .. OG_L(why)) or s
end
function U.HasGear() return table.getn(U.Specs()) > 0 end
function U.SpecName()
  if not U.HasGear() then return (UnitClass("player")) or "—" end
  local m = U.Spec()
  for _, s in ipairs(U.Specs()) do if s[2] == m then return OG_L(s[1]) end end
  local r = U.SpecRec and U.SpecRec(m)   -- a set the menu doesn't list (melee Survival)
  return r and OG_L(r.name) or "—"
end
function U.SetSpec(m)
  local c = U.Char(); if not c then return end
  c.ui = c.ui or {}; c.ui.spec = m
  swapOff, upOff = 0, 0
  P.enchOff = 0
end

-- 6.1.8 (freeze fix A): no coroutine on any client. The build runs again every frame and reuses every piece it
-- already made (S.memo); a few new heavy pieces run per frame (one gear slot, one optimizer pass), so no frame
-- freezes. Before 6.1.8 clients without the coroutine library (new Octo client 1.18.1 7272) ran the whole build in
-- one frame: about 1 s of freeze after every /reload or gear change.
-- ---------- the runner: a few pieces per frame, paused in combat ----------
local runner = CreateFrame("Frame")
runner:Hide()
local job, jobMode
local perFrame = 1
local function gearKey(c)
  local parts = {}
  for sk, e in pairs(c.equipped or {}) do table.insert(parts, sk .. "=" .. (e.link or "")) end
  table.sort(parts)
  for _, f in ipairs({ "bags", "bank" }) do for _, e in ipairs(c[f] or {}) do if e.t then table.insert(parts, f .. ":" .. (e.link or "")) end end end
  for _, x in pairs(c.talents or {}) do if x.rank and x.rank > 0 then table.insert(parts, (x.name or "") .. x.rank) end end
  -- 6.1.5 (O23): weapon skills and their bonuses change the hit cap
  local sk = {}
  for k, v in pairs(c.skills or {}) do table.insert(sk, k .. v .. "+" .. ((c.skillMod or {})[k] or 0)) end
  table.sort(sk); table.insert(parts, table.concat(sk, ","))
  local l = c.loot and c.loot[1]
  table.insert(parts, l and (l.id .. ":" .. l.t) or "")
  table.insert(parts, OG_DATA_VERSION or "")
  return table.concat(parts, "|")
end
-- 6.1.8 (O39 round 2): the finished result of each spec is kept in the saved file (only what the Gear tab shows,
-- about 8 to 15 KB a spec), with the gear key, the spec and the add-on version it was built from. After a /reload
-- it shows at once; it's built again only when one of those changed, and the old result stays on screen meanwhile.
local SHOWN = { "curScore", "ownScore", "allScore", "pct", "noW", "unscanned", "swaps", "ups", "ench", "loot", "hit", "cur", "own", "all" }   -- 6.2.2: all = the Optimizer set (Suggested)
local function copy(v, seen)
  if type(v) ~= "table" then
    if type(v) == "function" or type(v) == "userdata" then return nil end
    return v
  end
  if seen[v] then return seen[v] end
  local o = {}; seen[v] = o
  for k, x in pairs(v) do
    if type(k) ~= "table" and type(k) ~= "function" then o[k] = copy(x, seen) end
  end
  return o
end
-- 6.1.8 (O33): the language too, since the saved result holds words
-- 15 Dec (task 2): "loot2" = the New loot rules changed with no version step, so each spec builds once again
local function fullKey(c, mode) return gearKey(c) .. "|" .. tostring(mode) .. "|" .. U.Version() .. "|loot2|" .. (OG_Lang and OG_Lang() or "en") end
local function keep(c, mode, m)
  if not c or not m then return end
  local seen, snap = {}, {}
  for _, k in ipairs(SHOWN) do snap[k] = copy(m[k], seen) end
  c.gearSaved = c.gearSaved or {}
  c.gearSaved[mode] = { key = fullKey(c, mode), m = snap }
end
U.GearKeep = keep   -- tests
-- 6.1.8 (FIX FIRST 1): "Updating gear… 42%": pieces done ÷ the pieces the last build of this spec had (kept in
-- c.gearSteps), never 100% before it's done. A first build doesn't know its size (250 to 400 pieces): it counts up
-- on a curve that slows down but keeps moving, so it never sits at 99%.
local function pct()
  if not job then return nil end
  local k = job.sess.k or 0
  local all = job.c and job.c.gearSteps and job.c.gearSteps[job.mode]
  if all and all > 0 then return math.min(99, math.floor(k * 100 / all)) end
  return math.min(95, math.floor(100 * (1 - math.exp(-k / 220))))
end
local function setBusy() if U.SetUpdating then U.SetUpdating(job ~= nil, pct()) end end
U.GearBusy = function() return job ~= nil end
U.GearPct = pct
-- 6.1.8 (FIX FIRST 5): a build that fails never leaves the loading bars on forever. The Gear tab says so in one
-- line, the error goes to /og report, and the same gear is tried again once (the next time the window opens), then not until
-- the gear changes. A build still not done after 30 s out of combat counts as failed too.
local LIMIT = 30
local failed = {}   -- mode -> { key = gear key, n = tries that failed }
U.GearFailed = function(mode) return failed[mode] end
local function fail(mode, c, msg)
  local k = c and gearKey(c) or ""
  local f = failed[mode]
  failed[mode] = { key = k, n = (f and f.key == k and f.n or 0) + 1, opens = U.opens or 0 }
  U.gearError = msg
  if OG_ReportKeepError then pcall(OG_ReportKeepError, "Interface\\AddOns\\OctoGear\\UI_Gear.lua:0: Gear (" .. tostring(mode) .. ") couldn't load: " .. tostring(msg)) end
end

runner:SetScript("OnUpdate", function()
  if not job or U.InCombat() then return end
  -- time out of combat only: frames in combat return above, so a gap over 1 s (combat, a loading screen) isn't counted
  local now = GetTime()
  local dt = job.last and (now - job.last) or 0
  job.last = now
  job.busy = (job.busy or 0) + ((dt > 0 and dt < 1) and dt or 0)
  if job.busy > LIMIT then
    local mode, c = job.mode, job.c
    job = nil; runner:Hide(); setBusy()
    fail(mode, c, "not done after " .. LIMIT .. " s")
    if U.win and U.win:IsShown() and U.cur == "gear" then U.RefreshGear() end
    return
  end
  -- one heavy piece per frame (one gear slot or one optimizer pass, about 10 to 20 ms): the build takes a few
  -- seconds, and no frame stalls
  local sess = job.sess
  -- a frame that saved no new piece means the build can't move in pieces: finish it in one go (the old way)
  sess.n = 0; sess.left = sess.stuck and 1e9 or perFrame
  local k0 = sess.k or 0
  S.sess = sess
  sess.yielded = nil
  local ok, res = pcall(job.fn)
  S.sess = nil
  if not ok and (sess.yielded or res == S.YIELD) then
    if (sess.k or 0) == k0 then sess.stuck = true end
    setBusy()
    return
  end
  local mode = job.mode
  local c = job.c
  job = nil; runner:Hide(); setBusy()
  if not ok then
    fail(mode, c, res)
    if U.win and U.win:IsShown() and U.cur == "gear" then U.RefreshGear() end
    return
  end
  failed[mode] = nil
  if c then c.gearSteps = c.gearSteps or {}; c.gearSteps[mode] = sess.k or 0 end
  model[mode] = res
  keep(c, mode, res)
  if U.win and U.win:IsShown() then U.RefreshHeader(); if U.cur == "gear" then U.RefreshGear() end; if U.SetupShown and U.SetupShown() then U.RefreshSetup() end end
end)

local function start(mode)
  local c = U.Char()
  if not mode then return end
  local D = U.DataFor and U.DataFor(mode)
  local host = U.HostOf(mode)
  if not c or not D or not D.sheet[host] then return end
  local k = gearKey(c)
  -- 16 Dec (Geo: Balance stuck on "Working out"): a result without the Optimizer set (saved by an older build) counts
  -- as not built
  local have = model[mode] and (model[mode].all or model[mode].noW)
  if wantKey[mode] == k and (have or (job and jobMode == mode)) then return end
  -- failed with this gear: one more try, then wait for a gear change
  local f = failed[mode]
  if f and f.key == k and (f.n >= 2 or f.opens == (U.opens or 0)) then return end
  -- 6.1.8 (O39 round 2): the result kept from last time shows at once; same gear, spec and version: no build
  local sv = c.gearSaved and c.gearSaved[mode]
  if not model[mode] and type(sv) == "table" and type(sv.m) == "table" then
    model[mode] = sv.m
    -- 6.2.2: a result saved before it kept the Optimizer set (all) is built once more
    if sv.key == fullKey(c, mode) and (sv.m.all or sv.m.noW) then wantKey[mode] = k; return end
  end
  wantKey[mode] = k
  -- a build for another spec still running is dropped: that spec is asked for again next time it's shown
  if job and jobMode and jobMode ~= mode then wantKey[jobMode] = nil end
  jobMode = mode
  job = { sess = { m = {}, n = 0, left = 0 }, mode = mode, c = c, fn = function() return M.Build(host, c, D) end }
  runner:Show(); setBusy()
end
U.GearStart = start
-- run straight through (tests)
function U.GearRunNow()
  while job do
    local sess = job.sess
    sess.n = 0; sess.left = 1e9
    S.sess = sess
    sess.yielded = nil
    local ok, res = pcall(job.fn)
    S.sess = nil
    local mode, c = job.mode, job.c
    job = nil; runner:Hide(); setBusy()
    if not ok then fail(mode, c, res); return end
    model[mode] = res
    keep(c, mode, res)
    if U.win and U.win:IsShown() then U.RefreshHeader(); if U.cur == "gear" then U.RefreshGear() end; if U.SetupShown and U.SetupShown() then U.RefreshSetup() end end
  end
end
function U.GearModelFor(mode) return model[mode] end
-- gear, bags or loot changed: build again when someone looks
-- 6.1.5 (O26): no more looking every 3 s. Talents (only on a real change), gear and bags (2 s after the last change,
-- batched in OctoGear.lua) call this once; in combat it waits for the fight to end. start() builds only when the
-- gear key changed, and a closed window builds when it opens (U.RefreshGear).
local pendingGear = false
function U.GearChanged()
  if U.InCombat() then pendingGear = true return end
  pendingGear = false
  if U.win and U.win:IsShown() then start(U.Spec()) end
end
function OG_CharChanged(what) U.GearChanged() end

-- ---------- header numbers ----------
function U.HeaderNumbers()
  local m = model[U.Spec()]
  local k = U.kpi
  if not k or not k[1] then return end
  -- W15: no list, or a class spec without weights (6.1.3, spec O-2): the four boxes show "—"
  -- 6.1.8 (FIX FIRST 3): while loading (and with no list or weights) all four show the same plain grey "—"
  if not m or m.noW then for i = 1, 4 do U.Num(k[i].num, "—"); k[i].num:SetTextColor(U.hex(U.C.muted)) end return end
  for i = 1, 4 do k[i].num:SetTextColor(U.hex(U.C[U.KPI[i][2]])) end
  U.Num(k[1].num, M.Num(m.curScore, 1))
  U.Num(k[2].num, m.pct and (m.pct .. "%") or "—")
  U.Num(k[3].num, tostring(table.getn(m.swaps)))
  U.Num(k[4].num, tostring(table.getn(m.ups)))
end

-- ---------- small builders ----------
local function cardTitle(parent, text) local t = U.Text(parent, "sc", 17, U.C.fg); t:SetText(OG_L(text)); return t end
local function note(parent, size) local t = U.Text(parent, "sans", size or 12.5, U.C.muted); t:SetJustifyH("LEFT"); return t end
local function label(parent, text) local t = U.Text(parent, "sansB", 12, U.C.muted); t:SetText(OG_Upper(OG_L(text))); return t end
local function line1(fs, w, h) fs:SetWidth(w); fs:SetHeight(h); fs:SetJustifyH("LEFT") end   -- one line; the game cuts it with "..."

-- an item row: icon · name over "slot · where" · gain (· Atlas)
-- 6.1.2 (addendum 9 §2): the gain sits 10 px left of the Atlas button (or at the row's right end without it) at the
-- width its text needs, never cut; the name and the "slot · where" line take what's left, end in "…" and show the
-- whole text on hover. Laid out again on every fill, so a font that wasn't ready when the row was made can't overlap.
local function itemRow(parent, w, h, withAtlas)
  local r = CreateFrame("Frame", nil, parent)
  r:SetWidth(w); r:SetHeight(h)
  r.w = w
  U.HLine(r, h - 1, U.C.rowline)
  r.icon = U.Icon(r, 32); r.icon:SetPoint("LEFT", 0, 0)
  if withAtlas then
    r.atlas = U.Button(r, "small", OG_L("Atlas"), function() local it = this:GetParent().item; if U.OpenAtlas and it then U.OpenAtlas(it) end end)
    r.atlas:SetPoint("RIGHT", 0, 0)
  end
  r.gain = U.Text(r, "mono", 13, U.C.eq); r.gain:SetJustifyH("RIGHT")
  r.gain:SetPoint("RIGHT", 0, 0)
  -- 6.1.8: gray "Optional" tag before the gain when the item's value depends on the case (sheet field situ), with a hover
  r.opt = U.Tag(r); r.opt:Set("muted", OG_L("Optional")); r.opt:Hide()
  U.TipOn(r.opt)
  local textW = w - 32 - 10 - 60 - 10
  r.name = U.Text(r, "sansM", 13.5, U.C.fg); line1(r.name, textW, 17)
  r.name:SetPoint("BOTTOMLEFT", r.icon, "RIGHT", 10, 0)
  r.sub = note(r, 12); line1(r.sub, textW, 16)
  r.sub:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -1)
  -- hover on the "slot · where" line: the whole text when it doesn't fit
  r.subHover = CreateFrame("Frame", nil, r)
  r.subHover:SetPoint("TOPLEFT", r.sub, "TOPLEFT", 0, 0); r.subHover:SetPoint("BOTTOMRIGHT", r.sub, "BOTTOMRIGHT", 0, 0)
  r.subHover:EnableMouse(true)
  r.subHover:SetScript("OnEnter", function()
    local p = this:GetParent()
    if not p.subFull or not p.subCut then return end
    GameTooltip:SetOwner(this, "ANCHOR_CURSOR"); GameTooltip:SetText(p.subFull, 1, 1, 1, 1, true); GameTooltip:Show()
  end)
  r.subHover:SetScript("OnLeave", function() GameTooltip:Hide() end)
  -- place the gain and give the texts the rest (called after the gain's text is set)
  function r:Layout()
    local right = 0
    self.gain:ClearAllPoints()
    if self.atlas and self.atlas:IsShown() then
      self.gain:SetPoint("RIGHT", self.atlas, "LEFT", -10, 0)
      right = self.atlas:GetWidth() + 10
    else
      self.gain:SetPoint("RIGHT", self, "RIGHT", 0, 0)
    end
    local gw = self.gain:GetWidth() or 0
    if self.opt:IsShown() then
      self.opt:ClearAllPoints(); self.opt:SetPoint("RIGHT", self.gain, "LEFT", -8, 0)
      gw = gw + 8 + self.opt:GetWidth()
    end
    local tw = math.max(40, self.w - 32 - 10 - right - gw - 10)
    self.name:SetWidth(tw); self.sub:SetWidth(tw)
    self.nameCut = U.LabelW(self.name, self.name:GetText() or "") > tw
    self.subCut = U.LabelW(self.sub, self.subFull or "") > tw
  end
  U.ItemHover(r.icon, function() return r.link end)
  -- Shift + Click on the icon or the name: the item's link in chat (addendum 5 §5)
  U.ShiftLink(r.icon, function() return r.link end)
  r.nameLink = U.NameLink(r, r.name, function() return r.link end)
  return r
end
U.GearItemRow = itemRow   -- 6.2.2: the Suggested view uses the Swap now row as it is (Lead 16 Dec, rules.md: existing parts only)
-- 6.1.8: items whose value depends on the case (the sheet's situ field, per spec): OG_SITU from SiteData.lua
OG_T_SITU = { lion = "Works only when you're hit (2% chance). Better for tanks." }
function U.Situ(id)
  local t = OG_SITU and OG_SITU[U.Spec and U.Spec() or ""]
  local s = t and id and t[tonumber(id)]
  if s and OG_T_SITU[s] then return s end
end
local function fillRow(r, it, slotText, gain, reset, hit, why)
  if not it then r:Hide() return end
  local info = M.Info(it.id)
  r.item = it
  r.link = it.id and ("item:" .. it.id .. ":0:0:0") or nil
  r.icon:SetIcon(info.tex, info.q)
  if not info.tex and it.id then U.AskItem(it.id, function() if U.cur == "gear" then U.RefreshGear() end end) end
  r.name:SetText(it.name)
  r.name:SetTextColor(U.hex(info.q and U.QUALITY[info.q] or U.C.fg))
  -- 6.1.4 (G28): the hit floor note in yellow at the end of the line
  -- 6.1.5 (O25): a weapon's own bonuses for you ("+5 Axe skill (Orc)") after the slot words
  if why then slotText = slotText .. " · " .. why end
  local rs = reset and OG_L("reset %s", reset)
  r.sub:SetText(slotText .. (rs and ("|cffe0a066 · " .. rs .. "|r") or "") .. (hit and ("|cff" .. U.C.check .. " · " .. hit .. "|r") or ""))
  r.subFull = slotText .. (rs and (" · " .. rs) or "") .. (hit and (" · " .. hit) or "")
  U.Num(r.gain, gain)
  if r.atlas then if U.AtlasOK and U.AtlasOK() then r.atlas:Show() else r.atlas:Hide() end end
  local situ = U.Situ(it.id)
  if situ then r.opt.tipT = { OG_L("Optional"), OG_L(OG_T_SITU[situ] or "") }; r.opt:Show() else r.opt:Hide() end
  r:Layout()
  r:Show()
end

-- ---------- build ----------
local function build(page)
  local c1 = CreateFrame("Frame", nil, page); c1:SetPoint("TOPLEFT", 0, 0); c1:SetWidth(C1); c1:SetHeight(U.BODY_H)
  local c2 = CreateFrame("Frame", nil, page); c2:SetPoint("TOPLEFT", C1 + GAP, 0); c2:SetWidth(C2); c2:SetHeight(U.BODY_H)
  local c3 = CreateFrame("Frame", nil, page); c3:SetPoint("TOPLEFT", C1 + GAP + C2 + GAP, 0); c3:SetWidth(C3); c3:SetHeight(U.BODY_H)
  P.cols = { c1, c2, c3 }

  -- New loot
  P.lootTitle = cardTitle(c1, "New loot"); P.lootTitle:SetPoint("TOPLEFT", 0, 0)
  P.lootNone = note(c1); P.lootNone:SetText(OG_L("No loot yet")); P.lootNone:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10))
  P.lootWhen = note(c1); P.lootWhen:SetJustifyH("RIGHT"); P.lootWhen:SetPoint("TOPRIGHT", 0, -3)
  local L = CreateFrame("Frame", nil, c1); L:SetWidth(C1); L:SetHeight(U.BODY_H - U.LH.ct - 10)
  L:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10))
  P.loot = L
  L.icon = U.Icon(L, 36); L.icon:SetPoint("TOPLEFT", 0, 0)
  U.ItemHover(L.icon, function() return L.link end)
  U.ShiftLink(L.icon, function() return L.link end)
  local TW = C1 - 36 - 12
  L.name = U.Text(L, "sansM", 15, U.C.fg); L.name:SetPoint("TOPLEFT", L.icon, "TOPRIGHT", 12, 0); L.name:SetHeight(19); L.name:SetJustifyH("LEFT")
  L.tag = U.Tag(L); L.tag:SetPoint("LEFT", L.name, "RIGHT", 6, 0)
  L.nameLink = U.NameLink(L, L.name, function() return L.link end)
  L.line = note(L); line1(L.line, TW, 17); L.line:SetPoint("TOPLEFT", L.name, "BOTTOMLEFT", 0, -3)
  L.equip = U.Text(L, "sans", 12.5, U.C.check); L.equip:SetWidth(TW); L.equip:SetJustifyH("LEFT"); L.equip:SetJustifyV("TOP")
  L.equip:SetPoint("TOPLEFT", L.line, "BOTTOMLEFT", 0, -3)
  local bw = math.floor((C1 - 8) / 2)
  L.gainBox = U.NumBox(L, bw, 52, "mono", 17, 12, 8); L.gainBox.num:SetTextColor(U.hex(U.C.eq))
  L.rankBox = U.NumBox(L, bw, 52, "mono", 17, 12, 8)
  for _, b in ipairs({ L.gainBox, L.rankBox }) do b.lbl:SetWidth(bw - 24); b.lbl:SetHeight(16); b.lbl:SetJustifyH("LEFT") end
  L.verdict = U.Text(L, "sans", 13.5, U.C.fg); line1(L.verdict, C1, 17)
  L.enchLine = CreateFrame("Frame", nil, L); L.enchLine:SetWidth(C1); L.enchLine:SetHeight(1); U.HLine(L.enchLine, 0, U.C.line)
  L.enchLbl = label(L, "Best enchant")
  L.ench = U.Text(L, "sans", 13.5, U.C.fg); line1(L.ench, C1, 17)

  -- 6.1 (addendum 6 §2): the Enchants block sits in this column, under the loot (Other specs is gone): a section
  -- line, ENCHANTS · "Best on N of M slots", then one row per slot that isn't at its best. A row opens Atlas-CFM
  -- at that enchant (where to get it); without Atlas-CFM the rows don't react.
  P.enchSec = CreateFrame("Frame", nil, c1); P.enchSec:SetWidth(C1); P.enchSec:SetHeight(1); U.HLine(P.enchSec, 0, U.C.line)
  P.enchLbl = label(c1, "Enchants")
  P.ench1 = note(c1); P.ench1:SetJustifyH("RIGHT")
  P.enchRows = {}
  for i = 1, 12 do
    local r = CreateFrame("Button", nil, c1); r:SetWidth(C1); r:SetHeight(40)
    U.HLine(r, 39, U.C.rowline)
    -- 6.1.5 (O10, G10): slot label 76 px
    r.slot = U.Text(r, "sansB", 11, U.C.muted); line1(r.slot, 76, 15); r.slot:SetPoint("LEFT", 0, 0)
    r.gain = U.Text(r, "mono", 13, U.C.eq); r.gain:SetJustifyH("RIGHT"); r.gain:SetPoint("RIGHT", 0, 0)
    local tw = C1 - 76 - 8 - 56 - 8
    r.name = U.Text(r, "sans", 13.5, U.C.fg); line1(r.name, tw, 17); r.name:SetPoint("BOTTOMLEFT", r, "LEFT", 76 + 8, 0)
    r.now = note(r, 12); line1(r.now, tw, 16); r.now:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -1)
    U.RowReact(r)
    r:SetScript("OnClick", function() if this.ench and U.AtlasOK and U.AtlasOK() then U.OpenAtlas({ name = this.ench }) end end)
    r:Hide()
    P.enchRows[i] = r
  end
  P.enchMore = U.Button(c1, "more", "", function() P.enchOff = (P.enchOff or 0) + (P.enchFit or 1); U.RefreshGear() end)

  -- Swap now (6.1, addendum 6 §2): title, score line, the swap rows, then Equip right under the list, with
  -- "Open your bank first" next to it when a swap is in the bank
  local y = 0
  -- 16 Dec (Geo: everything aligned): Swap now and Upgrades titles on the New loot title line (TOPLEFT 0, 0), their
  -- content where New loot's starts (title line + 10)
  local TROW = U.LH.ct + 10
  local t2 = cardTitle(c2, "Swap now"); t2:SetPoint("TOPLEFT", 0, 0); P.swapTitle = t2
  -- Equip is the main button (addendum 4 §1-2); faded in combat with "Not in combat" on hover
  P.equip = U.Button(c2, "primary", OG_L("Equip"), function() U.GearEquip() end)
  P.equipNote = note(c2, 12)
  P.equipNote:SetPoint("LEFT", P.equip, "RIGHT", 8, 0)
  y = TROW
  P.from = U.Text(c2, "mono", 16, U.C.fg); P.from:SetPoint("TOPLEFT", 0, -y)
  P.gain = U.Text(c2, "mono", 16, U.C.eq); P.gain:SetPoint("LEFT", P.from, "RIGHT", 10, 0)
  -- 6.1.4 (G28): "Hit drops to 6% (cap 8%)" under the score line when the whole swap set leaves you under the cap
  P.hitLine = U.Text(c2, "sans", 12, U.C.check); P.hitLine:SetJustifyH("LEFT"); P.hitLine:SetWidth(C2)
  P.hitLine:SetPoint("TOPLEFT", 0, -(y + 21 + 6)); P.hitLine:Hide()
  y = y + 21 + 10
  P.swapRows = {}
  for i = 1, 6 do
    local r = itemRow(c2, C2, 40, false); r:SetPoint("TOPLEFT", 0, -(y + (i - 1) * 40)); P.swapRows[i] = r
  end
  P.swapY = y
  P.swapMore = U.Button(c2, "more", "", function() swapOff = swapOff + 6; U.RefreshGear() end)

  -- Upgrades: a 24 px title row with the source menu on its right (addendum 6 §2)
  local t3 = cardTitle(c3, "Upgrades"); t3:SetPoint("TOPLEFT", 0, 0)
  P.src = U.Button(c3, "more", OG_L("All sources") .. " ▾", function() U.GearSourceMenu(this) end)
  P.src:SetPoint("RIGHT", c3, "TOPRIGHT", 0, -U.LH.ct / 2)   -- centred on the title line
  -- 6.2.2 (mock-up 15 Dec): "Suggested" directly left of All sources; it swaps the tab body for the Suggested list
  P.sug = U.Button(c3, "sug", OG_L("Suggested"), function() U.GearSuggest(true) end)
  P.sug:SetPoint("RIGHT", P.src, "LEFT", -8, 0)
  P.sugView = U.SuggestView(page, U.BODY_W, { back = function() U.GearSuggest(false) end })
  P.sugView:SetPoint("TOPLEFT", 0, 0); P.sugView:Hide()
  -- 6.1 (addendum 7 §2): list items the game hasn't shown yet get no score and stay out of Swap now; their count here
  P.upTitle = t3
  P.upScan = note(c3); P.upScan:SetPoint("LEFT", t3, "RIGHT", 10, 0)
  P.upScanHover = CreateFrame("Frame", nil, c3); P.upScanHover:SetAllPoints(P.upScan); U.TipOn(P.upScanHover)
  P.upRows = {}
  for i = 1, 7 do
    local r = itemRow(c3, C3, 50, true); r:SetPoint("TOPLEFT", 0, -(TROW + (i - 1) * 50)); P.upRows[i] = r
  end
  P.upMore = U.Button(c3, "more", "", function() upOff = upOff + 7; U.RefreshGear() end)
  P.upEmpty = note(c3); P.upEmpty:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10)); P.upEmpty:SetWidth(C3); P.upEmpty:SetJustifyH("LEFT")
  -- 6.1.8 (O36): hunters' best quiver or ammo pouch (one row, no score) and warlocks' soul bag note, under the upgrades
  P.bagRow = itemRow(c3, C3, 50, true); P.bagRow:Hide()
  P.bagNote = note(c3); P.bagNote:SetWidth(C3); P.bagNote:SetJustifyH("LEFT"); P.bagNote:SetJustifyV("TOP"); P.bagNote:Hide()

  -- a class the site has no gear list for: one note instead of the three columns; New loot still shows
  local ng = CreateFrame("Frame", nil, page); ng:SetAllPoints(page); ng:Hide()
  P.noGear = ng
  local nt = cardTitle(ng, "Gear"); nt:SetPoint("TOPLEFT", 0, 0)
  ng.text = U.Text(ng, "sans", 14, U.C.fg); ng.text:SetWidth(640); ng.text:SetJustifyH("LEFT"); ng.text:SetJustifyV("TOP")
  if ng.text.SetSpacing then ng.text:SetSpacing(6) end
  ng.text:SetHeight(2 * 20 + 2); ng.text:SetPoint("TOPLEFT", nt, "BOTTOMLEFT", 0, -10)
  ng.note = note(ng); ng.note:SetWidth(640); ng.note:SetPoint("TOPLEFT", ng.text, "BOTTOMLEFT", 0, -10)
  ng.note:SetText(OG_L("Your newest loot shows here."))   -- O43 sample (Geo OK)
  ng.icon = U.Icon(ng, 36); ng.icon:SetPoint("TOPLEFT", ng.note, "BOTTOMLEFT", 0, -14)
  U.ItemHover(ng.icon, function() return ng.link end)
  U.ShiftLink(ng.icon, function() return ng.link end)
  ng.name = U.Text(ng, "sansM", 15, U.C.fg); ng.name:SetPoint("TOPLEFT", ng.icon, "TOPRIGHT", 12, 0); ng.name:SetJustifyH("LEFT")
  ng.nameLink = U.NameLink(ng, ng.name, function() return ng.link end)
  ng.when = note(ng); ng.when:SetPoint("TOPLEFT", ng.name, "BOTTOMLEFT", 0, -3)
end

-- ---------- Upgrades source menu (addendum 6 §2) ----------
-- the site's source kinds: raids, dungeons, everything else
local RAIDKIND = { mc = 1, bwl = 1, zg = 1, ony = 1, aq20 = 1, aq40 = 1, naxx = 1, kara10 = 1, kara40 = 1, es = 1 }
local function kindOf(r)
  if r.cat and RAIDKIND[r.cat] then return "raid" end
  if r.cat == "dungeon" then return "dungeon" end
  return "other"
end
U.GearKindOf = kindOf
local srcPick, srcName = "all", nil   -- nil: "All sources" in the player's language
local function srcMatch(r)
  if srcPick == "all" then return true end
  if srcPick == "raid" or srcPick == "dungeon" or srcPick == "other" then return kindOf(r) == srcPick end
  return (r.src or "") == srcPick
end
-- the menu's rows for this spec's upgrades: each kind, then its sources indented
function U.GearSourceItems(ups)
  local subs = { raid = {}, dungeon = {}, other = {} }
  local seen = {}
  for _, r in ipairs(ups or {}) do
    local k, n = kindOf(r), r.src or "?"
    if not seen[n] then seen[n] = true; table.insert(subs[k], n) end
  end
  local items = { { OG_L("All sources"), "all" } }
  local function kind(k, label)
    if table.getn(subs[k]) == 0 and k == "dungeon" then table.insert(items, { OG_L("Dungeons (none for you)"), "dungeon", true }) return end
    table.insert(items, { label, k })
    for _, n in ipairs(subs[k]) do table.insert(items, { "    " .. n, n }) end
  end
  kind("raid", OG_L("Raids")); kind("dungeon", OG_L("Dungeons")); kind("other", OG_L("Other"))
  return items
end
function U.GearSourceMenu(anchor)
  local m = model[U.Spec()]
  U.Menu(anchor, U.GearSourceItems(m and m.ups), function(v)
    srcPick = v
    for _, it in ipairs(U.GearSourceItems(m and m.ups)) do if it[2] == v then srcName = (string.gsub(it[1], "^%s+", "")) end end
    upOff = 0
    U.RefreshGear()
  end, { w = 200, right = true })
end
function U.GearSource(v, name) srcPick, srcName = v or "all", name; upOff = 0 end

-- ---------- refresh ----------
-- the page of rows to show and the number for "N more" (on the last page it counts the rows it goes back to)
local function page(list, off, n)
  local total = table.getn(list)
  if off >= total then off = 0 end
  local rest = total - (off + n)
  return off, (rest > 0 and rest) or off
end

local function bankOpen() return U.atBank end
local function swapNote(m)
  if not m or bankOpen() then return "" end
  for _, r in ipairs(m.swaps) do if r.where == "In bank" then return OG_L("Open your bank first") end end
  return ""
end
U.GearSwapNote = swapNote

local function drawLoot(m)
  local L = P.loot
  local o = m and m.loot
  -- 15 Dec (task 2, Geo): no item passes the New loot rules: no card at all (no title, no note, no empty box)
  if not o then L:Hide(); P.lootWhen:SetText(""); P.lootNone:Hide(); if m then P.lootTitle:Hide() else P.lootTitle:Show() end return end
  P.lootNone:Hide(); P.lootTitle:Show()
  L:Show()
  P.lootWhen:SetText(o.when)
  L.link = o.link
  L.icon:SetIcon(o.tex, o.q)
  L.name:SetText(o.name); L.name:SetTextColor(U.hex(o.q and U.QUALITY[o.q] or U.C.fg))
  L.name:SetWidth(math.min(math.ceil(L.name:GetStringWidth()) + 1, C1 - 48 - (o.tag and 70 or 0)))
  if o.tag then L.tag:Set(o.tagKind, OG_L(o.tag)); L.tag:Show() else L.tag:Hide() end
  L.line:SetText(o.line)
  L.equip:SetText(o.equip or "")
  -- the Equip: line may wrap; measure it, else count one line per 45 characters
  local eh = 0
  if o.equip then
    L.equip:SetHeight(0)
    eh = L.equip:GetHeight() or 0
    if eh < 1 then eh = 17 * math.max(1, math.ceil(string.len(o.equip) / 45)) end
    L.equip:SetHeight(eh)
    L.equip:Show()
  else L.equip:Hide() end
  local y = math.max(36, 19 + 3 + 17 + (o.equip and (3 + eh) or 0)) + 10
  L.gainBox:ClearAllPoints(); L.gainBox:SetPoint("TOPLEFT", 0, -y)
  L.rankBox:ClearAllPoints(); L.rankBox:SetPoint("TOPLEFT", L.gainBox, "TOPRIGHT", 8, 0)
  U.Num(L.gainBox.num, o.gain and M.Gain(o.gain, 2) or "—"); L.gainBox.lbl:SetText(o.vs or "")
  L.gainBox.num:SetTextColor(U.hex((o.gain and o.gain > 0) and U.C.eq or U.C.muted))
  U.Num(L.rankBox.num, o.rank); L.rankBox.lbl:SetText(o.rankL)
  y = y + 52 + 10
  if o.verdict then L.verdict:ClearAllPoints(); L.verdict:SetPoint("TOPLEFT", 0, -y); L.verdict:SetText(o.verdict); L.verdict:Show(); y = y + 17 + 10
  else L.verdict:Hide() end
  local function block(ln, lbl, fs, text, h)
    if not text then ln:Hide(); lbl:Hide(); fs:Hide() return end
    ln:ClearAllPoints(); ln:SetPoint("TOPLEFT", 0, -y); ln:Show()
    lbl:ClearAllPoints(); lbl:SetPoint("TOPLEFT", 0, -(y + 1 + 8)); lbl:Show()
    fs:ClearAllPoints(); fs:SetPoint("TOPLEFT", 0, -(y + 1 + 8 + U.LH.lbl + 3)); fs:SetText(text); fs:Show()
    y = y + 1 + 8 + U.LH.lbl + 3 + h + 10
  end
  block(L.enchLine, L.enchLbl, L.ench, o.ench, 17)
  P.lootBottom = y
end

-- the newest loot for a class without a gear list: icon, name and hover only
local function drawNoGear()
  local ng = P.noGear
  local cls = UnitClass("player") or "?"
  ng.text:SetText(OG_L("No gear lists for %s yet. Scores and upgrades show here once the site has them.", cls))
  local c = U.Char()
  local l = c and c.loot and c.loot[table.getn(c.loot)]
  if l and l.id then
    local name, _, q, _, _, _, _, _, tex = GetItemInfo(l.id)
    ng.link = "item:" .. l.id .. ":0:0:0"
    ng.icon:SetIcon(tex, q); ng.icon:Show()
    ng.name:SetText(name or OG_L("Item %s", l.id)); ng.name:SetTextColor(U.hex(q and U.QUALITY[q] or U.C.fg)); ng.name:Show()
    ng.when:SetText((l.z or "") .. (l.t and (" · " .. U.Day(l.t)) or "")); ng.when:Show()
    if not tex then U.AskItem(l.id, function() if U.cur == "gear" then U.RefreshGear() end end) end
  else ng.icon:Hide(); ng.name:Hide(); ng.when:Hide(); ng.link = nil end
end

-- 6.2.2: the Suggested list on (Back turns it off); kept while the session lasts
function U.GearSuggest(on)
  P.sugOn = on and true or nil
  U.RefreshGear()
end
function U.GearSuggestOn() return P.sugOn and true or false end
function U.RefreshGear()
  if not P.cols then return end
  -- 6.1: no gear list for this class
  local has = U.HasGear()
  if P.sugOn and has then
    for _, col in ipairs(P.cols) do col:Hide() end
    P.noGear:Hide()
    U.HeaderNumbers()
    P.sugView:Fill(U.Spec())
    P.sugView:Show()
    return
  end
  P.sugView:Hide()
  for _, col in ipairs(P.cols) do if has then col:Show() else col:Hide() end end
  if not has then P.noGear:Show(); U.HeaderNumbers(); drawNoGear(); return end
  P.noGear:Hide()
  local mode = U.Spec()
  if not U.InCombat() then start(mode) end
  local m = model[mode]
  U.HeaderNumbers()
  drawLoot(m)
  -- 6.1.8 (O42): no result yet (first build, nothing saved): the website's loading bars in the three lists
  -- 6.1.8 (FIX FIRST 2): New loot and Enchants each get their own bars (placed with the Enchants block below), so
  -- nothing touches the ENCHANTS label
  if not P.skel then
    P.skel = { U.Skeleton(P.cols[1], C1, { 1, 0.8, 0.6 }), U.Skeleton(P.cols[2], C2), U.Skeleton(P.cols[3], C3), U.Skeleton(P.cols[1], C1, { 1, 0.86, 0.94, 0.7 }) }
    P.skel[1]:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10)); P.skel[2]:SetPoint("TOPLEFT", 0, -P.swapY); P.skel[3]:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10))
    P.fail = note(P.cols[1], 12.5); P.fail:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10)); P.fail:SetWidth(C1)
    P.fail:SetText(OG_L("Gear couldn't load. Type /og report."))
  end
  -- 6.1.8 (FIX FIRST 5): a build that failed shows one line instead of loading bars forever
  local failedNow = not m and U.GearFailed(mode) and not U.GearBusy()
  for _, k in ipairs(P.skel) do if m or failedNow then k:Hide() else k:Show() end end
  if failedNow then P.fail:Show() else P.fail:Hide() end
  -- Swap now
  -- 6.1.4: the no-weights WIP pills are gone (every spec in the data has weights)
  if m and not m.noW then
    U.Num(P.from, M.Num(m.curScore, 1) .. " → " .. M.Num(m.ownScore, 1))
    local g = math.floor((m.ownScore - m.curScore) * 10 + 0.5) / 10
    U.Num(P.gain, g ~= 0 and M.Gain(g, 1) or "")
  elseif m then U.Num(P.from, "—"); U.Num(P.gain, "")
  else U.Num(P.from, ""); U.Num(P.gain, "") end   -- 6.1.8 (FIX FIRST 3): loading: only the bars, no dash
  local swaps = m and m.swaps or {}
  -- the hit line takes its own 16 px row (+6 above) and the rows move down with it
  local hitH = 0
  if m and m.hit then P.hitLine:SetText(m.hit); P.hitLine:Show(); hitH = 16 + 6 else P.hitLine:SetText(""); P.hitLine:Hide() end
  local off, moreN = page(swaps, swapOff, 6); swapOff = off
  for i = 1, 6 do
    local r = swaps[off + i]
    P.swapRows[i]:ClearAllPoints(); P.swapRows[i]:SetPoint("TOPLEFT", 0, -(P.swapY + hitH + (i - 1) * 40))
    if r then fillRow(P.swapRows[i], r.item, OG_L(r.slot) .. (r.where and (" · " .. OG_L(r.where)) or ""), M.Gain(r.eff, 1), nil, r.hit, r.why) else P.swapRows[i]:Hide() end
  end
  local shown = math.max(0, math.min(6, table.getn(swaps) - off))
  local y = P.swapY + hitH + shown * 40 + 10
  if moreN > 0 then P.swapMore:SetLabel(OG_L("%d more", moreN)); P.swapMore:ClearAllPoints(); P.swapMore:SetPoint("TOPLEFT", 0, -y); P.swapMore:Show(); y = y + 24 + 10
  else P.swapMore:Hide() end
  -- Equip right under the list
  P.equip:ClearAllPoints(); P.equip:SetPoint("TOPLEFT", 0, -y)
  -- Enchants block (column 1, under the loot)
  -- the loot frame starts under the title (LH.ct + 10); lootBottom already ends with its 10 px gap
  y = U.LH.ct + 10 + (P.loot:IsShown() and (P.lootBottom or 0) or (P.lootNone:IsShown() and (U.LH.nt + 10) or 0))
  if m and not P.loot:IsShown() then y = 0 end   -- 15 Dec (task 2): no New loot card: Enchants moves to the top
  if not m then y = U.LH.ct + 10 + (failedNow and (17 + 10) or (P.skel[1]:GetHeight() + 10)) end
  P.enchY = y
  P.enchSec:ClearAllPoints(); P.enchSec:SetPoint("TOPLEFT", 0, -y)
  P.enchLbl:ClearAllPoints(); P.enchLbl:SetPoint("TOPLEFT", 0, -(y + 1 + 8))
  P.ench1:ClearAllPoints(); P.ench1:SetPoint("TOPRIGHT", 0, -(y + 1 + 8))
  P.ench1:SetText(m and m.ench.line1 or "")
  y = y + 1 + 8 + U.LH.lbl + 6
  P.skel[4]:ClearAllPoints(); P.skel[4]:SetPoint("TOPLEFT", 0, -(y + 4))
  local er = m and m.ench.rows or {}
  -- as many rows as fit in the column; the rest behind "N more"
  local room = math.floor((U.BODY_H - y) / 40)
  local fit = room
  if table.getn(er) > room then fit = math.max(1, math.floor((U.BODY_H - y - 34) / 40)) end
  P.enchFit = fit
  local eoff, emore = page(er, P.enchOff or 0, fit); P.enchOff = eoff
  local atlas = U.AtlasOK and U.AtlasOK()
  for i = 1, 12 do
    local row, e = P.enchRows[i], er[eoff + i]
    if e and i <= fit then
      row:ClearAllPoints(); row:SetPoint("TOPLEFT", 0, -(y + (i - 1) * 40)); row.y = y + (i - 1) * 40
      row.slot:SetText(OG_Upper(OG_L(e.slot)))
      row.name:SetText(e.name)
      row.now:SetText(OG_L("Now: %s", e.now))
      U.Num(row.gain, M.Gain1(e.gain))
      row.gain:SetTextColor(U.hex(e.gain and U.C.eq or U.C.fg))
      -- 6.1.2 (addendum 9 §2): the gain keeps the width it needs; the name and "Now:" line take the rest
      local tw = math.max(40, C1 - 76 - 8 - (row.gain:GetWidth() or 56) - 8)
      row.name:SetWidth(tw); row.now:SetWidth(tw)
      row.ench = e.name
      row:EnableMouse(atlas and true or false)
      row:Show()
    else row:Hide() end
  end
  local eshown = math.max(0, math.min(fit, table.getn(er) - eoff))
  if emore > 0 then
    P.enchMore:SetLabel(OG_L("%d more", emore)); P.enchMore:ClearAllPoints(); P.enchMore:SetPoint("TOPLEFT", 0, -(y + eshown * 40 + 10)); P.enchMore:Show()
  else P.enchMore:Hide() end
  -- Equip: shown when there's something to swap
  if m and table.getn(swaps) > 0 then P.equip:Show() else P.equip:Hide() end
  P.equip:SetOff(U.InCombat(), OG_L("Not in combat"))
  P.equipNote:SetText(P.equip:IsShown() and swapNote(m) or "")
  -- Upgrades, filtered by the source menu
  local ups = {}
  for _, r in ipairs(m and m.ups or {}) do if srcMatch(r) then table.insert(ups, r) end end
  P.src:SetLabel((srcName or OG_L("All sources")) .. " ▾")
  if m and (m.unscanned or 0) > 0 then
    -- 6.2.2: room left of the Suggested button; a longer line ends in "…" (the whole line on hover)
    local full = OG_L("Not scanned yet: %d", m.unscanned)
    local room = C3 - math.ceil(U.LabelW(P.upTitle, P.upTitle:GetText() or "")) - 10 - 8 - P.sug:GetWidth() - 8 - P.src:GetWidth()
    local _, cut = U.FitText(P.upScan, full, math.max(30, room))
    P.upScanHover.tipT = cut and { full } or nil
    P.upScan:Show()
  else P.upScan:Hide(); P.upScanHover.tipT = nil end
  if m and table.getn(ups) == 0 and srcPick ~= "all" then P.upEmpty:SetText(OG_L("No upgrades from %s for your spec.", srcName or OG_L("All sources"))); P.upEmpty:Show()
  else P.upEmpty:Hide() end
  local uoff, umore = page(ups, upOff, 7); upOff = uoff
  for i = 1, 7 do
    local r = ups[uoff + i]
    if r then
      local reset = U.ResetFor and r.source and U.ResetFor(r.source) or nil
      fillRow(P.upRows[i], r.item, r.slot .. (r.src and (" · " .. r.src) or ""), M.Gain(r.eff, 1), reset, r.hit, r.why)
    else P.upRows[i]:Hide() end
  end
  local ushown = math.max(0, math.min(7, table.getn(ups) - uoff))
  local by = U.LH.ct + 10 + ushown * 50 + ((m and table.getn(ups) == 0 and P.upEmpty:IsShown()) and (U.LH.nt + 10) or 0)
  if umore > 0 then
    P.upMore:SetLabel(OG_L("%d more", umore)); P.upMore:ClearAllPoints()
    P.upMore:SetPoint("TOPLEFT", 0, -(U.LH.ct + 10 + ushown * 50 + 10)); P.upMore:Show()
    by = by + 10 + 24
  else P.upMore:Hide() end
  -- 6.1.8 (O36): the bag extras, 10 px under what is above
  local b = m and m.bag
  P.bagRow:ClearAllPoints(); P.bagNote:ClearAllPoints()
  if b and b.kind == "row" then
    P.bagRow:SetPoint("TOPLEFT", 0, -(by + 10))
    fillRow(P.bagRow, { id = b.id, name = (M.Info(b.id).name or b.name) }, b.sub, b.gain)
    P.bagRow.gain:SetTextColor(U.hex(U.C.fg))
    P.bagNote:Hide()
  elseif b and b.kind == "note" then
    P.bagNote:SetPoint("TOPLEFT", 0, -(by + 10)); P.bagNote:SetText(b.text); P.bagNote:Show()
    P.bagRow:Hide()
  else P.bagRow:Hide(); P.bagNote:Hide() end
end
U.GearParts = P

-- ---------- Equip: out of combat; bank items only while the bank is open ----------
local INV = { Head = 1, Neck = 2, Shoulders = 3, Chest = 5, Waist = 6, Legs = 7, Boots = 8, Wrists = 9, Gloves = 10,
  Ring1 = 11, Ring2 = 12, Trinket1 = 13, Trinket2 = 14, Cloak = 15, Weapon = 16, ["Off-hand"] = 17, Ranged = 18 }
local function findItem(id, bank)
  local bags = { 0, 1, 2, 3, 4 }
  if bank then for _, b in ipairs({ -1, 5, 6, 7, 8, 9, 10 }) do table.insert(bags, b) end end
  for _, b in ipairs(bags) do
    for s = 1, (GetContainerNumSlots(b) or 0) do
      local link = GetContainerItemLink(b, s)
      if link then local _, _, x = string.find(link, "item:(%d+)"); if x == tostring(id) then return b, s end end
    end
  end
end
U.GearFind = findItem
local queue, qWait = {}, 0
local eq = CreateFrame("Frame"); eq:Hide()
eq:SetScript("OnUpdate", function()
  qWait = qWait - (arg1 or 0)
  if qWait > 0 then return end
  if U.InCombat() or table.getn(queue) == 0 then queue = {}; eq:Hide(); return end
  local q = table.remove(queue, 1)
  local b, s = findItem(q.id, bankOpen())
  if b then
    PickupContainerItem(b, s)
    PickupInventoryItem(q.inv)
    if CursorHasItem and CursorHasItem() then ClearCursor() end
  end
  qWait = 0.3
end)
-- the slots to change, weapons first; returns the list and whether a bank item was left out
function U.GearEquipList(m, atBank)
  local out, skipped = {}, false
  if not m or m.noW then return out, false end
  local order = { "Weapon", "Off-hand", "Head", "Neck", "Shoulders", "Cloak", "Chest", "Wrists", "Gloves", "Waist", "Legs", "Boots", "Ring1", "Ring2", "Trinket1", "Trinket2" }
  for _, s in ipairs(order) do
    local n, c = m.own[s], m.cur[s]
    if n and S.active(m.own, s) and (not c or n.key ~= c.key) and n.owned and not has(n.owned, "equipped") then
      if has(n.owned, "bags") then table.insert(out, { id = n.id, inv = INV[s], s = s })
      elseif has(n.owned, "bank") then
        if atBank then table.insert(out, { id = n.id, inv = INV[s], s = s }) else skipped = true end
      end
    end
  end
  return out, skipped
end
function U.GearEquip()
  if U.InCombat() then return false end
  local m = model[U.Spec()]
  local list, skipped = U.GearEquipList(m, bankOpen())
  queue = list; qWait = 0
  if table.getn(queue) > 0 then eq:Show() end
  if P.equipNote then P.equipNote:SetText(skipped and OG_L("Open your bank first") or "") end
  return true, table.getn(list), skipped
end

-- ---------- events ----------
local ev = CreateFrame("Frame")
ev:RegisterEvent("BANKFRAME_OPENED")
ev:RegisterEvent("BANKFRAME_CLOSED")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function()
  -- Equip fades in combat and comes back after
  if event == "PLAYER_REGEN_DISABLED" or event == "PLAYER_REGEN_ENABLED" then
    if P.equip then P.equip:SetOff(event == "PLAYER_REGEN_DISABLED", OG_L("Not in combat")) end
    if event == "PLAYER_REGEN_ENABLED" and pendingGear then U.GearChanged() end
    return
  end
  if event == "BANKFRAME_OPENED" then U.atBank = true else U.atBank = false end
  if P.equipNote and P.equip and P.equip:IsShown() then P.equipNote:SetText(swapNote(model[U.Spec()])) end
end)

U.AddTab("gear", "Gear", function(pg) U.GearPage = pg; build(pg) end, function() U.RefreshGear() end)
