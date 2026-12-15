-- OctoGear 6.0.1: All players (addendum 3 §6). In the Fights tab's right column, in place of the picked fight, with Back.
-- Load reads the log's full record in small steps, only out of combat (it pauses in combat), and adds up every
-- player in the group for each fight: damage, healing, damage taken, deaths, and damage by ability.
-- Fights counted: the pull you clicked, or with none clicked, the pulls the chips (All / Bosses / Trash / wipes) show.
-- One list for everyone, sorted by the picked chip (Damage · Taken · Healing). Top 12, "N more" shows 12 more.
-- Your row is highlighted, and pinned as row 13 when you're outside the rows shown.
-- 6.0.2 (addendum 5 §3): click a player for the Fights Summary card filled with that player's data from the log
-- (damage by ability with hits, crits and ticks, by target, highlights, totals, casts). A block the log has no data
-- for is left out, never shown as zeros. Nothing is saved: the numbers live until /reload.

local U = OG_UI
local ROW_H = 28
local PER = 12
local STEP = 1000       -- lines read per frame
-- columns: name 150 · Damage 70 · DPS 48 · Healing 70 · HPS 48 · Taken 70 · Deaths 40, 10 px apart (556 px)
local COLS = { { "name", 150 }, { "d", 70, "Damage" }, { "dps", 48, "DPS" }, { "h", 70, "Healing" }, { "hps", 48, "HPS" },
  { "t", 70, "Taken" }, { "x", 54, "Deaths" }, { "k", 80, "Interrupts" }, { "u", 70, "Dispels" } }   -- 6.1.8 (O33): shown uppercase, in the player's language
-- 7.0 test (O47, Geo 10 Dec): Interrupts = enemy spells each player stopped ("You interrupt X's Y.", "Name interrupts X's Y.")
-- Dispels = casts of a cure on a group member ("Name casts Cleanse on X."); the log doesn't say if something came off
local DISPEL = { ["Remove Curse"] = 1, ["Remove Lesser Curse"] = 1, ["Dispel Magic"] = 1, ["Cleanse"] = 1, ["Purify"] = 1,
  ["Cure Poison"] = 1, ["Abolish Poison"] = 1, ["Cure Disease"] = 1, ["Abolish Disease"] = 1 }
-- 15 Dec (layout B, Geo): every number column sorts by a click on its header (the Damage · Taken · Healing chips went)
local SORTCOL = { d = "d", dps = "dps", h = "h", hps = "hps", t = "t", x = "x", k = "k", u = "u" }

local P = {}
local V = { sort = "d", page = 0, who = nil }   -- view state
local LD = nil                                    -- the running or finished load
U.PlayersParts = P

-- ---------- reading the log ----------
-- the record's text pieces: the joined parts (log.full), else the file itself, then the lines not yet written
-- 6.1.8 (B, O42 part 3): the record lives only in its CustomData files. Each file is a reading step of its own
-- (a function the readers call when they reach it), so a frame reads at most one block. The files of the last log
-- read are kept, so Players, the Timeline and other pulls of the same log read each file once.
local kept = { t0 = nil, text = {} }
local function sources(L)
  local out = {}
  if L.full then
    for _, s in ipairs(L.full) do table.insert(out, s) end
  elseif L.file and ReadCustomFile then
    if kept.t0 ~= L.t0 then kept.t0, kept.text = L.t0, {} end
    local files = OG_LogFiles and OG_LogFiles(L) or { L.file }
    local nf = table.getn(files)
    for i, nm in ipairs(files) do
      local name, last = nm, i == nf
      table.insert(out, function()
        -- a running log still adds to its last file: that one is read again when the block count changed
        local k = name .. (last and (":" .. (L.parts or 0)) or "")
        local t = kept.text[k]
        if not t then
          local ok, x = pcall(ReadCustomFile, name)
          t = (ok and type(x) == "string") and x or ""
          kept.text[k] = t
        end
        return t
      end)
    end
  elseif L.files and ImportFile then
    for _, n in ipairs(L.files) do local ok, s = pcall(ImportFile, n); if ok and type(s) == "string" then table.insert(out, s) end end
  end
  if L.ev and table.getn(L.ev) > 0 then table.insert(out, L.ev) end
  return out
end

U.LogSources = sources   -- 6.1: the Timeline reads the same record

local function newStats() return { d = 0, h = 0, t = 0, x = 0, k = 0, u = 0, ab = {}, tg = {}, ca = {}, cs = {}, td = 0 } end
local function get(fs, name)
  local o = fs[name]
  if not o then o = newStats(); fs[name] = o end
  return o
end
local function add(fs, name, key, amt) local o = get(fs, name); o[key] = o[key] + amt end
-- damage: kind "hit" | "crit" | "tick", on target tgt
local HITS = 0   -- damage lines counted so far (the group-time scan below looks for a change)
local function dmg(fs, name, spell, amt, kind, tgt)
  HITS = HITS + 1
  local o = get(fs, name)
  o.d = o.d + amt
  local a = o.ab[spell]
  if not a then a = { d = 0, h = 0, c = 0, t = 0, td = 0 }; o.ab[spell] = a end
  a.d = a.d + amt
  if kind == "tick" then a.t = a.t + 1; a.td = a.td + amt; o.td = o.td + amt else a.h = a.h + 1; if kind == "crit" then a.c = a.c + 1 end end
  if tgt and tgt ~= "" then o.tg[tgt] = (o.tg[tgt] or 0) + amt; a.tg = a.tg or {}; a.tg[tgt] = (a.tg[tgt] or 0) + amt end
end
local function cast(fs, name, spell) local o = get(fs, name); o.ca[spell] = (o.ca[spell] or 0) + 1 end
-- 6.1 (addendum 6 §4): casts from the SuperWoW CAST lines, procs left out (the Timeline's rule); a log with
-- CAST lines uses only these, an older log keeps the casts from the chat lines
local function castS(fs, name, spell) local o = get(fs, name); o.cs[spell] = (o.cs[spell] or 0) + 1 end

-- 6.2.2 (Lead 15 Dec, Snowball log): the meter's rules. A pet or helper ("Felguard (Mom)": this server puts the owner
-- in brackets) counts for its owner, its abilities shown as "Felguard (Mom): Legion Strike". Damage to you, a group
-- member or a group member's pet (Power Overwhelming, Soul Link, mind control) is never damage done.
local function ownerOf(name, mem)
  if not name then return nil end
  if mem[name] then return name end
  local _, _, o = string.find(name, " %((%S+)%)$")
  if o and mem[o] then return o, name end
end
local function friendly(t, mem) return t == "you" or ownerOf(t, mem) ~= nil end
U.PlayersOwnerOf = ownerOf   -- tests

-- one combat line inside fight fs. mem = group members (name -> class), me = your name
local function line(fs, x, mem, me)
  local _, _, a, b, c, d
  -- damage done (the same patterns as the site's Fights timeline), with the target and hit / crit / tick
  local done = false
  -- who a source counts for (nil: not the group); its pet's spells get the pet's name in front
  local function src(name, spell)
    local o, pn = ownerOf(name, mem)
    if pn then spell = pn .. ": " .. spell end
    return o, spell
  end
  _, _, a, d, c = string.find(x, "^Your (.-) hits (.-) for (%d+)")
  local kind = "hit"
  if not a then _, _, a, d, c = string.find(x, "^Your (.-) crits (.-) for (%d+)"); kind = "crit" end
  if a and d == "you" then done = true; if LD then LD.hurt[a] = true end   -- 6.1.8 (O35): "Your X hits you" is damage taken
  elseif a and friendly(d, mem) then done = true   -- your hit on a group member or a pet of the group
  elseif a then dmg(fs, me, a, tonumber(c), kind, d); done = true
  else
    kind = "hit"
    _, _, b, a, d, c = string.find(x, "^(.-)'s (.-) hits (.-) for (%d+)")
    if not b then _, _, b, a, d, c = string.find(x, "^(.-)'s (.-) crits (.-) for (%d+)"); kind = "crit" end
    local o, sp = src(b, a)
    if b and d == b then done = true; if LD then LD.hurt[a] = true end   -- 6.1.8 (O35): damage to yourself is never damage done (it stays damage taken)
    elseif o and friendly(d, mem) then done = true
    elseif o then dmg(fs, o, sp, tonumber(c), kind, d); done = true
    elseif not b then
      kind = "hit"
      _, _, d, c = string.find(x, "^You hit (.-) for (%d+)")
      if not c then _, _, d, c = string.find(x, "^You crit (.-) for (%d+)"); kind = "crit" end
      if c and friendly(d, mem) then done = true
      elseif c then dmg(fs, me, "Auto attack", tonumber(c), kind, d); done = true
      else
        kind = "hit"
        _, _, b, d, c = string.find(x, "^(.-) hits (.-) for (%d+)")
        if not b then _, _, b, d, c = string.find(x, "^(.-) crits (.-) for (%d+)"); kind = "crit" end
        local o, sp = src(b, "Auto attack")
        if o and friendly(d, mem) then done = true
        elseif o then dmg(fs, o, sp, tonumber(c), kind, d); done = true
        else
          _, _, d, c, a = string.find(x, "^(.-) suffers (%d+) .- from your (.-)%.")
          if a and friendly(d, mem) then done = true
          elseif a then dmg(fs, me, a, tonumber(c), "tick", d); done = true
          else
            _, _, d, c, b, a = string.find(x, "^(.-) suffers (%d+) .- from (.-)'s (.-)%.")
            local o2, sp2 = src(b, a or "")
            if b and d == b then done = true; if LD then LD.hurt[a] = true end   -- 6.1.8 (O35)
            elseif o2 and friendly(d, mem) then done = true
            elseif o2 then dmg(fs, o2, sp2, tonumber(c), "tick", d); done = true end
          end
        end
      end
    end
  end
  -- interrupts (7.0 test, O47)
  if not done and string.find(x, " interrupt", 1, true) then
    if string.find(x, "^You interrupt .-'s .-%.$") then add(fs, me, "k", 1) return end
    _, _, b = string.find(x, "^(%S+) interrupts .-'s .-%.$")
    if b and mem[b] then add(fs, b, "k", 1) return end
  end
  -- dispels (7.0 test, O47): a cure cast on a group member
  if not done and string.find(x, " on ", 1, true) then
    local _, _, who, sp, tg = string.find(x, "^(%S+) casts (.-) on (.-)%.$")
    if not who then _, _, sp, tg = string.find(x, "^You cast (.-) on (.-)%.$"); if sp then who = me end end
    if who and DISPEL[sp] and mem[who] and (tg == "you" or mem[tg]) then add(fs, who, "u", 1) end
  end
  -- casts the log writes ("X casts Y." / "X casts Y on Z." / "You cast Y.")
  if not done then
    _, _, a = string.find(x, "^You cast (.-) on .-%.$")
    if not a then _, _, a = string.find(x, "^You cast (.-)%.$") end
    if a then cast(fs, me, a); return end
    _, _, b, a = string.find(x, "^(%S+) casts (.-) on .-%.$")
    if not b then _, _, b, a = string.find(x, "^(%S+) casts (.-)%.$") end
    if b and mem[b] then cast(fs, b, a); return end
  end
  -- healing done (direct heals and heals over time)
  _, _, a, c = string.find(x, "^Your (.-) heals .- for (%d+)")
  if not a then _, _, a, c = string.find(x, "^Your (.-) critically heals .- for (%d+)") end
  if a then add(fs, me, "h", tonumber(c))
  else
    _, _, b, c = string.find(x, "^(%S+)'s .- heals .- for (%d+)")
    if not b then _, _, b, c = string.find(x, "^(%S+)'s .- critically heals .- for (%d+)") end
    if b and mem[b] then add(fs, b, "h", tonumber(c))
    else
      _, _, c = string.find(x, "^.- gains? (%d+) health from your ")
      if c then add(fs, me, "h", tonumber(c))
      else
        _, _, c, b = string.find(x, "^.- gains? (%d+) health from (%S+)'s ")
        if b and mem[b] then add(fs, b, "h", tonumber(c)) end
      end
    end
  end
  -- damage taken
  _, _, c = string.find(x, " hits you for (%d+)")
  if not c then _, _, c = string.find(x, " crits you for (%d+)") end
  if not c then _, _, c = string.find(x, "^You suffer (%d+) ") end
  if c then add(fs, me, "t", tonumber(c)) return end
  _, _, b, c = string.find(x, " hits (%S+) for (%d+)")
  if not b then _, _, b, c = string.find(x, " crits (%S+) for (%d+)") end
  if not b then _, _, b, c = string.find(x, "^(%S+) suffers (%d+) ") end
  if b and mem[b] then add(fs, b, "t", tonumber(c)) return end
  -- deaths
  if x == "You die." then add(fs, me, "x", 1) return end
  _, _, b = string.find(x, "^(%S+) dies%.$")
  if b and mem[b] then add(fs, b, "x", 1) end
end

-- start reading log L; done() is called when it's finished
function U.PlayersLoad(L)
  if not L then return end
  local me = UnitName("player") or "?"
  local fights = L.fights or {}
  local t0 = L.t0
  local ranges = {}
  for i, f in ipairs(fights) do
    local a = (f.at or 0) - (t0 or 0)
    ranges[i] = { a = a - 0.5, b = a + (f.dur or 0) + 1 }
  end
  local _, cls = UnitClass("player")
  -- 6.2.2 (Geo 15 Dec): a log saved before the group fight clock first gets its fights' group times from the record
  local scan = t0 and not L.gfix and table.getn(fights) > 0 or nil
  LD = { L = L, nf = table.getn(fights), src = sources(L), si = 1, pos = 1, fi = 1, ranges = ranges, scan = scan, gh = {},
    mem = { [me] = cls or "?" }, me = me, stats = {}, lines = 0, done = false, noRecord = not t0,
    book = U.Char() and U.Char().spells or nil, wide = {}, rw = {}, hurt = {} }
  for i = 1, table.getn(fights) do LD.stats[i] = {} end
  if LD.noRecord or table.getn(LD.src) == 0 then LD.done = true; LD.empty = true end
  U.RefreshPlayers()
end
-- 6.2.2 (Geo 15 Dec): old logs. Each fight was saved with your own time in combat; the group's fight is from its
-- first hit to its last. From the record: the group's hits (you, group members and their pets on an enemy) that
-- join a fight with gaps of 5 s or less, never into the pull before or after. The time saved before is kept in
-- f.oat / f.odur (put back with U.FightTimesUndo). New fights (f.gclock) already have the group's time.
local GAP = 5
function U.GroupTimes(L, hits)
  local fights = L.fights or {}
  local t0 = L.t0 or 0
  local n = table.getn(fights)
  local win = {}
  for i, f in ipairs(fights) do local a = (f.at or 0) - t0; win[i] = { a = a, b = a + (f.dur or 0) } end
  local nh = table.getn(hits)
  local j = 1
  for i, f in ipairs(fights) do
    if not f.gclock and not f.odur then
      local a, b = win[i].a, win[i].b
      local lo = (i > 1) and win[i - 1].b or -1 / 0
      local hi = (i < n) and win[i + 1].a or 1 / 0
      -- the hits inside the fight, then walk out from its first and last one
      while j <= nh and hits[j] < a do j = j + 1 end
      local s, e = a, b
      local k = j - 1
      local edge = a
      while k >= 1 and hits[k] > lo and edge - hits[k] <= GAP do edge = hits[k]; k = k - 1 end
      s = math.min(a, edge)
      local m = j
      while m <= nh and hits[m] <= b do m = m + 1 end
      edge = b
      while m <= nh and hits[m] < hi and hits[m] - edge <= GAP do edge = hits[m]; m = m + 1 end
      e = math.max(b, edge)
      if s < a - 0.05 or e > b + 0.05 then
        f.oat, f.odur = f.at, f.dur
        f.at = t0 + s
        f.dur = math.floor((e - s) * 10 + 0.5) / 10
        win[i] = { a = s, b = e }
      end
    end
  end
  L.gfix = 1
end
function U.FightTimesUndo(L)
  for _, f in ipairs(L.fights or {}) do
    if f.odur then f.at, f.dur, f.oat, f.odur = f.oat, f.odur, nil, nil end
  end
  L.gfix = nil
end
function U.PlayersStop() LD = nil; U.RefreshPlayers() end
function U.PlayersDebug() return LD and LD.stats end   -- the read's raw numbers (tests)
function U.PlayersLoading() return LD and not LD.done end
function U.PlayersReady(L) return LD and LD.done and LD.L == L and LD.nf == table.getn(L.fights or {}) end

-- one step: up to STEP lines, never in combat
local function step()
  local n = 0
  while n < STEP do
    local s = LD.src[LD.si]
    if not s and LD.scan then
      -- the scan is done: group times, then read again with the new ranges
      U.GroupTimes(LD.L, LD.gh)
      local t0 = LD.L.t0 or 0
      for i, f in ipairs(LD.L.fights or {}) do
        local a = (f.at or 0) - t0
        LD.ranges[i] = { a = a - 0.5, b = a + (f.dur or 0) + 1 }
      end
      LD.scan, LD.gh, LD.si, LD.pos, LD.fi, LD.hurt = nil, nil, 1, 1, 1, {}
      return
    end
    if not s then
      -- 6.1.8 (O35): raid-wide effects (the Timeline's rule) are not casts
      for _, fs in pairs(LD.stats) do for _, o in pairs(fs) do
        for sp in pairs(o.cs) do if U.TLIsWide(LD, sp, nil, LD.book) then o.cs[sp] = nil end end
        for sp, x in pairs(o.ab) do
          if U.TLIsWide(LD, sp, nil, LD.book) then
            o.d = o.d - x.d; o.td = o.td - x.td; o.ab[sp] = nil
            for tg, v in pairs(x.tg or {}) do o.tg[tg] = o.tg[tg] - v; if o.tg[tg] <= 0 then o.tg[tg] = nil end end
          end
        end
      end end
      LD.done = true; return
    end
    -- a file not read yet: reading it is this frame's work
    if type(s) == "function" then LD.src[LD.si] = s(); return end
    local text
    if type(s) == "table" then
      text = s[LD.pos]
      if not text then LD.si = LD.si + 1; LD.pos = 1 else LD.pos = LD.pos + 1 end
    else
      local e = string.find(s, "\n", LD.pos, true)
      if LD.pos > string.len(s) then LD.si = LD.si + 1; LD.pos = 1
      else
        text = string.sub(s, LD.pos, (e or 0) - 1)
        LD.pos = e and e + 1 or string.len(s) + 1
      end
    end
    if text then
      n = n + 1
      local _, _, t, code, x = string.find(text, "^([%d%.]+)\t(%w+)\t([^\r]*)")
      if LD.scan then
        -- the scan: the group list and the times of the group's hits on enemies
        if code == "G" then
          for name, c in string.gfind(x, "([^:,]+):(%u+):") do LD.mem[name] = c end
        elseif t and string.find(code, "^%d+$") then
          local h = HITS
          LD.scratch = LD.scratch or {}
          line(LD.scratch, x, LD.mem, LD.me)
          if HITS ~= h then table.insert(LD.gh, tonumber(t)) end
          if math.mod(LD.lines + n, 2000) == 0 then LD.scratch = {} end
        end
      elseif code == "G" then
        for name, c in string.gfind(x, "([^:,]+):(%u+):") do LD.mem[name] = c end
      elseif t and code == "S" and string.sub(x, 1, 5) == "CAST|" then
        t = tonumber(t)
        local _, _, cw, ct, cn, _, ci = string.find(x, "^CAST|([^|]*)|([^|]*)|([^|]*)|([^|]*)|([^|]*)")
        if cw and LD.mem[cw] then U.TLTrackWide(LD, cw, ct, cn, ci, t) end
        local r = LD.ranges
        while r[LD.fi] and t > r[LD.fi].b do LD.fi = LD.fi + 1 end
        local cur = r[LD.fi]
        if cur and t >= cur.a then
          local _, _, who, _, nm = string.find(x, "^CAST|([^|]*)|([^|]*)|([^|]*)")
          if who and LD.mem[who] and nm and nm ~= "" and U.TLIsCast(nm, LD.book) then
            LD.hasCast = true
            castS(LD.stats[LD.fi], who, nm)
          end
        end
      elseif t and string.find(code, "^%d+$") then
        t = tonumber(t)
        local r = LD.ranges
        while r[LD.fi] and t > r[LD.fi].b do LD.fi = LD.fi + 1 end
        local cur = r[LD.fi]
        if cur and t >= cur.a then line(LD.stats[LD.fi], x, LD.mem, LD.me) end
      end
    end
  end
  LD.lines = LD.lines + n
end
local runner = CreateFrame("Frame")
runner:SetScript("OnUpdate", function()
  if not LD or LD.done then return end
  if U.InCombat() then return end
  step()
  if LD.done then
    -- 7.0 test (option A): the log is read by itself in the background; the view changes only on a click
    U.RefreshFights()
  end
end)

-- ---------- the numbers for the fights counted ----------
local function rows()
  local L, list = U.FightsCounted()
  if not LD or not LD.done or LD.L ~= L or not list then return {}, 0 end
  local idx = {}
  for i, f in ipairs(L.fights or {}) do idx[f] = i end
  local tot, dur = {}, 0
  for _, f in ipairs(list) do
    local i = idx[f]
    dur = dur + (f.dur or 0)
    for name, o in pairs(i and LD.stats[i] or {}) do
      local t = tot[name]
      if not t then t = { name = name, d = 0, h = 0, t = 0, x = 0, k = 0, u = 0, td = 0, ab = {}, tg = {}, ca = {} }; tot[name] = t end
      t.d = t.d + o.d; t.h = t.h + o.h; t.t = t.t + o.t; t.x = t.x + o.x; t.k = t.k + (o.k or 0); t.u = t.u + (o.u or 0); t.td = t.td + o.td
      for s, v in pairs(o.ab) do
        local a = t.ab[s]
        if not a then a = { d = 0, h = 0, c = 0, t = 0, td = 0 }; t.ab[s] = a end
        a.d = a.d + v.d; a.h = a.h + v.h; a.c = a.c + v.c; a.t = a.t + v.t; a.td = a.td + (v.td or 0)
      end
      for s, v in pairs(o.tg) do t.tg[s] = (t.tg[s] or 0) + v end
      for s, v in pairs(LD.hasCast and o.cs or o.ca) do t.ca[s] = (t.ca[s] or 0) + v end
    end
  end
  local out = {}
  for _, t in pairs(tot) do
    if t.d > 0 or t.h > 0 or t.t > 0 or t.x > 0 or t.k > 0 or t.u > 0 then
      t.dps = dur > 0 and t.d / dur or 0
      t.hps = dur > 0 and t.h / dur or 0
      t.cls = LD.mem[t.name]
      t.dur = dur
      table.insert(out, t)
    end
  end
  local k = SORTCOL[V.sort] or "d"
  table.sort(out, function(a, b) if a[k] ~= b[k] then return a[k] > b[k] end return a.name < b.name end)
  return out, dur
end
U.PlayersRows = rows

-- 6.1.7 (item 16): one player's damage to bosses in the whole log (every pull, whatever the filter). You: the
-- Fights Summary's numbers (U.LogOnBoss), so both pages show the same %; others: from the log lines of every pull.
function U.PlayerOnBoss(L, name)
  if not L then return nil end
  local me = UnitName and UnitName("player")
  if name == me then return U.LogOnBoss(L) end
  if not LD or not LD.done or LD.L ~= L then return nil end
  local boss = {}
  for _, f in ipairs(L.fights or {}) do for n, x in pairs(f.tg or {}) do if x.boss then boss[n] = true end end end
  local c = { db = 0, d = 0, bosses = {} }
  local per = {}
  for i = 1, table.getn(L.fights or {}) do
    local o = LD.stats[i] and LD.stats[i][name]
    if o then
      for n, d in pairs(o.tg) do
        c.d = c.d + d
        if boss[n] then c.db = c.db + d; per[n] = (per[n] or 0) + d end
      end
    end
  end
  for n, d in pairs(per) do table.insert(c.bosses, { n = n, d = d }) end
  table.sort(c.bosses, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  return c
end

-- ---------- build ----------
function U.PlayersBuild(parent, RW)
  P.RW = RW
  -- 7.0 test (Geo 10 Dec, option A): the Fights title row (boss · stats · Summary · Players · Timeline) stays above
  -- this view, so the list starts 42 px down (30 px row + 12) and has no title or Back of its own
  local f = CreateFrame("Frame", nil, parent)
  f:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -(30 + 12)); f:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
  f:Hide()
  P.frame = f
  -- one player open: their name in class colour where Damage · Taken · Healing sit (the Players chip goes back)
  P.title = U.Text(f, "sc", 17, U.C.fg)
  P.title:SetPoint("LEFT", f, "TOPLEFT", 0, -14)
  P.chips = {}
  -- column labels: the header row is the first line (no chips above it any more); a click sorts by that column
  local y = 6
  P.heads = {}
  -- a header is never cut: its column grows to the label in the player's language (Geo 10 Dec, "DEAT…");
  -- when that runs past the right edge, the name column gives up the difference
  local total = 0
  for i, c in ipairs(COLS) do
    if i > 1 then
      local h = U.Text(f, "sansB", 12, U.C.muted)
      h:SetText(OG_Upper(OG_L(c[3]))); h:SetJustifyH("RIGHT")
      c[2] = math.max(c[2], U.TextFits(h, h:GetText()) + 2)
      h:SetWidth(c[2])
      P.heads[c[1]] = h
    end
    total = total + c[2] + (i > 1 and 10 or 0)
  end
  if total > RW then COLS[1][2] = COLS[1][2] - (total - RW) end
  local x = 0
  for i, c in ipairs(COLS) do
    if i > 1 then
      P.heads[c[1]]:SetPoint("TOPLEFT", x, -y)
      local hb = CreateFrame("Button", nil, f)
      hb:SetWidth(c[2]); hb:SetHeight(U.LH.lbl + 4); hb:SetPoint("TOPLEFT", x, -(y - 2))
      local key = c[1]
      hb:SetScript("OnEnter", function() local h = P.heads[key]; if h then h:SetTextColor(U.hex(U.C.white)) end end)
      hb:SetScript("OnLeave", function() U.RefreshPlayers() end)
      U.OnClick(hb, function() V.sort = key; V.page = 0; U.RefreshPlayers() end)
      P.headBtn = P.headBtn or {}
      P.headBtn[key] = hb
    end
    c.x = x
    x = x + c[2] + 10
  end
  P.nameHead = U.Text(f, "sansB", 12, U.C.muted); P.nameHead:SetText(OG_Upper(OG_L("Name"))); P.nameHead:SetPoint("TOPLEFT", 8, -y)
  y = y + U.LH.lbl + 6
  P.rowsTop = y
  P.rows = {}
  for i = 1, PER + 1 do
    local r = CreateFrame("Button", nil, f)
    r:SetWidth(RW); r:SetHeight(ROW_H)
    r:SetPoint("TOPLEFT", 0, -(y + (i - 1) * ROW_H))
    r.me = U.Rect(r, "BACKGROUND", U.C.picked); r.me:SetPoint("TOPLEFT", 0, 0); r.me:SetPoint("BOTTOMRIGHT", 0, 1); r.me:Hide()
    U.HLine(r, ROW_H - 1, U.C.rowline)
    U.RowReact(r)
    r.cells = {}
    for j, c in ipairs(COLS) do
      local fs
      if j == 1 then
        fs = U.Text(r, "sansM", 13.5, U.C.fg); fs:SetWidth(c[2] - 8); fs:SetJustifyH("LEFT")
        U.Moves(r, fs, "LEFT", r, "LEFT", 8, 0)
      else
        fs = U.Text(r, "mono", 12.5, U.C.muted); fs:SetWidth(c[2]); fs:SetJustifyH("RIGHT")
        U.Moves(r, fs, "LEFT", r, "LEFT", c.x, 0)
      end
      r.cells[c[1]] = fs
    end
    -- 15 Dec (Geo): the Fights title row shows "‹ All players" while one player is open, so the whole tab redraws
    U.OnClick(r, function() V.who = this.who; if U.RefreshFights then U.RefreshFights() else U.RefreshPlayers() end end)
    P.rows[i] = r
  end
  P.more = U.Button(f, "more", "", function() V.page = V.page + 1; U.RefreshPlayers() end)
  P.empty = U.Text(f, "sans", 13.5, U.C.muted); P.empty:SetPoint("TOPLEFT", 0, -P.rowsTop); P.empty:SetWidth(RW); P.empty:SetJustifyH("LEFT")
  -- one player: the Fights Summary card (addendum 5 §3), under a title row with their numbers and Back
  P.stats = U.Text(f, "mono", 12.5, U.C.muted); P.stats:SetPoint("LEFT", P.title, "RIGHT", 12, 0)
  P.titleHit = CreateFrame("Frame", nil, f); U.TipOn(P.titleHit); P.titleHit:EnableMouse(false)
  P.card = U.SummaryCard(f, RW, U.BODY_H - 2 * (30 + 12))
  P.card:SetPoint("TOPLEFT", 0, -(30 + 12))
  P.card:Hide()
end
-- the Players chip clicked again while one player is open: back to the list
function U.PlayersBackToList() V.who = nil end
function U.PlayersWho() return V.who end
function U.PlayersSort(k) V.sort = k; V.page = 0 end   -- tests
-- 15 Dec (Geo: "886 vs 885 is misleading"): your own damage, healing and taken in one pull from the log lines,
-- the same count the Players table uses; nil until the log is read (the Fights tab then uses its live count)
local mineIdx = setmetatable({}, { __mode = "k" })
function U.PullMine(L, f)
  if not LD or not LD.done or LD.L ~= L or LD.empty or not f then return nil end
  local idx = mineIdx[L]
  if not idx or idx.n ~= table.getn(L.fights or {}) then
    idx = { n = table.getn(L.fights or {}) }
    for j, x in ipairs(L.fights or {}) do idx[x] = j end
    mineIdx[L] = idx
  end
  local st = idx[f] and LD.stats[idx[f]]
  if not st then return nil end
  local o = st[LD.me]
  if not o then return { d = 0, h = 0, t = 0 } end
  return o
end
-- 15 Dec (layout B, Pulls): the group's damage per second in one pull, once the log is read; nil before
function U.PullRaidDps(L, f)
  if not LD or not LD.done or LD.L ~= L or not f or not f.dur or f.dur <= 0 then return nil end
  local i
  for j, x in ipairs(L.fights or {}) do if x == f then i = j; break end end
  local st = i and LD.stats[i]
  if not st then return nil end
  local d = 0
  for _, o in pairs(st) do d = d + (o.d or 0) end
  return d / f.dur
end

-- one player's numbers -> what the Summary card shows; only what the log has
local function playerSum(t)
  local L, list = U.FightsCounted()
  local dur = (t.dur and t.dur > 0) and t.dur or nil
  local o = { title = t.name, color = U.CLASS[t.cls or ""] or U.C.fg, dur = t.dur, barColor = U.CLASS[t.cls or ""] }
  local parts = {}
  if dur then table.insert(parts, U.Clock(dur)) end
  -- 6.1.8 (O37): a healer shows HPS in place of DPS (own characters by talents, others by more healing than damage)
  local rateTxt
  if dur and U.IsHealer(t.name, t.cls, t.d, t.h) then rateTxt = U.Comma(t.h / dur) .. " HPS"
  elseif t.d > 0 and dur then rateTxt = U.Comma(t.d / dur) .. " DPS" end
  if rateTxt then table.insert(parts, rateTxt) end
  if t.t > 0 then table.insert(parts, OG_L("%s taken", U.Comma(t.t))) end
  table.insert(parts, OG_L("%d deaths", t.x))
  o.stats = table.concat(parts, " · ")
  -- 6.1.2 (addendum 9 §2): the same parts with their keys, for the title row's shortening
  o.statParts = {}
  if dur then table.insert(o.statParts, { "time", U.Clock(dur) }) end
  if rateTxt then table.insert(o.statParts, { "dps", rateTxt }) end
  if t.t > 0 then table.insert(o.statParts, { "taken", OG_L("%s taken", U.Comma(t.t)) }) end
  table.insert(o.statParts, { "deaths", OG_L("%d deaths", t.x) })
  -- which targets are bosses: the fight summaries of the pulls counted know
  local boss = {}
  for _, f in ipairs(list or {}) do for n, x in pairs(f.tg or {}) do if x.boss then boss[n] = true end end end
  o.ab, o.total = {}, t.d
  for n, a in pairs(t.ab) do if a.d > 0 then table.insert(o.ab, { n = n, h = a.h, c = a.c, t = a.t, d = a.d, td = a.td or 0 }) end end
  table.sort(o.ab, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  o.tg = {}
  local onBoss = 0
  for n, d in pairs(t.tg) do if d > 0 then table.insert(o.tg, { n = n, d = d, boss = boss[n] or false }); if boss[n] then onBoss = onBoss + d end end end
  table.sort(o.tg, function(a, b) if a.d ~= b.d then return a.d > b.d end return a.n < b.n end)
  -- 6.1.7 (item 16): the site's rules, as in the Fights Summary. On bosses: the whole log whatever the filter
  -- (you: the same numbers as your Summary; others: their damage in every pull of the log). Deaths only when > 0.
  o.hl, o.hlTip = {}, {}
  if t.d > 0 then o.hl.most, o.hlTip.most, o.hl.overTime, o.hlTip.overTime = U.DamageHL(o.ab, t.d) end
  o.hl.onBoss, o.hlTip.onBoss = U.OnBossHL(U.PlayerOnBoss(L, t.name))
  if t.x > 0 then o.hl.deaths = t.x; o.hlTip.deaths = { t.x == 1 and U.T_HL.death1 or string.format(U.T_HL.deathN, t.x) } end
  o.tot = { dmg = t.d, dps = dur and t.d / dur or 0, taken = t.t, tps = dur and t.t / dur or 0 }
  o.casts = {}
  for n, u in pairs(t.ca) do table.insert(o.casts, { n = n, u = u }) end
  table.sort(o.casts, function(a, b) if a.u ~= b.u then return a.u > b.u end return a.n < b.n end)
  o.cons = {}
  return o
end
U.PlayerSum = playerSum

local function fill(r, t)
  r.who = t.name
  local nm = r.cells.name
  nm:SetText(t.name)
  nm:SetTextColor(U.hex(U.CLASS[t.cls or ""] or U.C.fg))
  local k = SORTCOL[V.sort]
  for _, c in ipairs(COLS) do
    local key = c[1]
    if key ~= "name" then
      local fs = r.cells[key]
      local v = t[key] or 0
      fs:SetText((key == "x" or key == "k" or key == "u") and tostring(v) or U.Comma(v))
      fs:SetTextColor(U.hex(key == k and U.C.fg or U.C.muted))
    end
  end
  if t.name == (LD and LD.me) then r.me:Show() else r.me:Hide() end
  r:Show()
end

function U.RefreshPlayers()
  if not P.frame or not P.frame:IsShown() then return end
  local list = rows()
  -- one player's damage by ability
  local who
  if V.who then for _, t in ipairs(list) do if t.name == V.who then who = t end end end
  if not who then V.who = nil end
  local showList = not who
  for _, hb in pairs(P.headBtn or {}) do if showList then hb:Show() else hb:Hide() end end
  P.nameHead:Hide(); for _, h in pairs(P.heads) do h:Hide() end
  P.card:Hide(); P.stats:SetText("")
  for _, r in ipairs(P.rows) do r:Hide() end
  P.more:Hide(); P.empty:SetText("")
  if who then
    local o = playerSum(who)
    P.title:SetText(o.title)
    P.title:SetTextColor(U.hex(o.color))
    P.title:Show()
    U.FitTitleRow(P.title, P.titleHit, P.stats, o.title, o.statParts, P.RW)
    P.card:Fill(o)
    return
  end
  P.title:SetText(""); P.title:Hide(); P.titleHit.tipT = nil; P.titleHit:EnableMouse(false)
  P.nameHead:Show(); for _, h in pairs(P.heads) do h:Show() end
  for key, h in pairs(P.heads) do h:SetTextColor(U.hex(key == SORTCOL[V.sort] and U.C.fg or U.C.muted)) end
  local n = table.getn(list)
  if n == 0 then
    local msg = "Not loaded yet."
    if LD and LD.done then msg = "No players in these fights." elseif U.PlayersLoading() then msg = "Loading… pauses in combat" end
    P.empty:SetText(OG_L(msg)) return
  end
  local pages = math.ceil(n / PER)
  if V.page >= pages then V.page = 0 end
  local first = V.page * PER
  local mine, shown = false, 0
  for i = 1, PER do
    local t = list[first + i]
    if t then fill(P.rows[i], t); shown = i; if t.name == LD.me then mine = true end end
  end
  -- you, pinned as row 13 when you're not in the rows shown
  if not mine then
    for _, t in ipairs(list) do if t.name == LD.me then fill(P.rows[PER + 1], t); shown = PER + 1 end end
  end
  if n > PER then
    local rest = n - first - PER
    if rest <= 0 then rest = first end      -- last page: back to the top
    P.more:SetLabel(OG_L("%d more", rest))
    P.more:ClearAllPoints(); P.more:SetPoint("TOPLEFT", 0, -(P.rowsTop + shown * ROW_H + 10))
    P.more:Show()
  end
end
