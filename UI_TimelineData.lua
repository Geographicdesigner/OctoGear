-- OctoGear 6.1: the Fights Timeline's numbers (addendum 6 section 3), the site's rules (tlxData in index.html).
-- Reads the raid's log record for one boss pull in small steps, only out of combat (it pauses in combat), like
-- All players: from 30 minutes before the pull (long buffs) to the pull's end, then stops reading.
--  - DPS: damage in 1-second bins from the pull's start (smoothed when drawn). HPS for a player with no damage.
--  - Casts: the SuperWoW CAST lines, without procs (TLData.lua: the site's FPROC list; your spellbook always counts).
--  - Procs: CAST lines in that list, kept only when a single class uses that proc.
--  - Buffs: "gains" / "fades" lines; still on at the end = on until the end; clipped to the pull. "1 extra attack" left out.
--  - Buttons and items: a buff the player gave themself by casting that spell or using that item, in or before the
--    pull (same name or spell id). Not forms, stances or buffs for others (TLData notBtn ids, or cast on another player).
-- Nothing is saved: the numbers live until /reload.

local U = OG_UI
local STEP = 1000              -- lines read per frame
local BEFORE = 1800            -- buffs: read from 30 minutes before the pull

local TL = nil                 -- the running or finished read
local CACHE = {}               -- finished reads, by log and pull

-- ---------- the site's rules ----------
local function isProc(n)
  local R = OG_TL or {}
  if R.proc and R.proc[n] then return true end
  for _, p in ipairs(R.procPat or {}) do if string.find(n, p) then return true end end
  return false
end
-- a cast, not a proc: your spellbook always counts (the site uses the shown character's spellbook for everyone)
local function isCast(n, book)
  if book and book[n] then return true end
  return not isProc(n)
end
U.TLIsCast = isCast
-- 6.1.8 (O35): a raid-wide effect is not a cast. The game logs some boss effects (Unhatching Blaze) as every player
-- casting it on themself at the same moment, and hurting themself with it. A spell cast on yourself (the line names you
-- as the target) by 3 or more group members within 1 second (same spell id, else same name) is marked in W.wide; it
-- counts only when that spell also hurts its own caster somewhere in the read (W.hurt), so a shout or an area spell
-- three players use at once stays a cast. Lists drop it when the read is done (your spellbook still counts).
local function trackWide(W, who, tgt, nm, id, t)
  if tgt ~= who then return end
  local k = id ~= "" and id or nm
  local r = W.rw[k]
  if not r or t - r.t > 1 then r = { t = t, who = {}, n = 0 }; W.rw[k] = r end
  if not r.who[who] then r.who[who] = true; r.n = r.n + 1 end
  if r.n >= 3 then W.wide[k] = true; W.wide[nm] = true end
end
U.TLTrackWide = trackWide
local function isWide(W, nm, id, book)
  if book and book[nm] then return false end
  if not (W.hurt and W.hurt[nm]) then return false end
  return (id and id ~= "" and W.wide[id]) or W.wide[nm] or false
end
U.TLIsWide = isWide
local function strip(n)
  n = string.gsub(n, "^%s+", ""); n = string.gsub(n, "%s+$", "")
  n = string.gsub(n, "%.$", ""); n = string.gsub(n, "%s*%(%d+%)$", "")
  return n
end
local function r2(x) return math.floor(x * 100 + 0.5) / 100 end
local function split(x)
  local q, i = {}, 1
  while true do
    local j = string.find(x, "|", i, true)
    if not j then table.insert(q, string.sub(x, i)); break end
    table.insert(q, string.sub(x, i, j - 1)); i = j + 1
  end
  return q
end

local function player(T, n)
  local o = T.D[n]
  if not o then
    o = { casts = {}, procs = {}, hits = {}, autos = {}, open = {}, iv = {}, bid = {}, own = {}, gave = {},
      dps = {}, hps = {}, total = 0, htotal = 0 }
    for k = 1, T.N do o.dps[k] = 0; o.hps[k] = 0 end
    T.D[n] = o
  end
  return o
end

-- one SuperWoW CAST line: CAST|caster|target|spell|rank|id|...
local function castLine(T, t, x)
  local q = split(x)
  local who, tgt, nm, id = q[2] or "", q[3] or "", q[4] or "", q[6] or ""
  local mem = T.mem
  if tgt ~= "" and mem[tgt] then player(T, tgt).bid[nm] = id
  elseif tgt == "" and mem[who] then player(T, who).bid[nm] = id end
  local cast = isCast(nm, T.book)
  if mem[who] then trackWide(T, who, tgt, nm, id, t) end
  if mem[who] and t >= T.from and t <= T.e and cast then
    local o = player(T, who)
    o.own[nm] = true
    if id ~= "" then o.own[id] = true end
    if tgt ~= "" and tgt ~= who then o.gave[nm] = true end
  end
  if t < T.s - 3 or not mem[who] then return end
  local c = { t = r2(t - T.s), n = nm, id = id, on = tgt }
  if cast then table.insert(player(T, who).casts, c)
  else
    table.insert(player(T, who).procs, c)
    local k = id ~= "" and id or nm
    T.pcls[k] = T.pcls[k] or {}
    T.pcls[k][mem[who]] = true
  end
end

-- one combat line
local function chatLine(T, t, x)
  local mem, me = T.mem, T.me
  local _, _, a, b, c, d
  -- buffs on
  local who, n
  -- 6.1.8 (O37): "X gains N health from Y's Renew." is a heal tick, not a buff (it goes on to the heals below)
  local hot = string.find(x, "^.- gains? %d+ health from ")
  if not hot then _, _, n = string.find(x, "^You gain (.-)%.$") end
  if n then who = me
  else
    if not hot then _, _, a, n = string.find(x, "^(%S+) gains (.-)%.$") end
    if a and mem[a] then who = a else n = nil end
  end
  if who then
    if not string.find(n, "%d+ Energy") and not string.find(n, "%d+ Rage") and not string.find(n, "%d+ Mana")
      and not string.find(n, "%d+ health") then
      local o = player(T, who); n = strip(n)
      if not o.open[n] then o.open[n] = t end
    end
    return
  end
  -- buffs off
  _, _, n = string.find(x, "^(.-) fades from you%.$")
  if n then who = me
  else
    _, _, n, a = string.find(x, "^(.-) fades from (%S+)%.$")
    if a and mem[a] then who = a else n = nil end
  end
  if who then
    local o = player(T, who); n = strip(n)
    if o.open[n] then
      o.iv[n] = o.iv[n] or {}
      table.insert(o.iv[n], { o.open[n], t })
      o.open[n] = nil
    end
    return
  end
  if t < T.s then return end
  local k = math.min(T.N, math.floor(t - T.s) + 1)
  local rt = r2(t - T.s)
  local function hit(name, ab, amt, crit, kind)
    local o = player(T, name)
    amt = tonumber(amt)
    table.insert(o.hits, { t = rt, n = ab, v = amt, crit = crit, kind = kind, k = k })
    if kind == "heal" then o.hps[k] = o.hps[k] + amt else o.dps[k] = o.dps[k] + amt end
  end
  local ytg
  _, _, a, ytg, c = string.find(x, "^Your (.-) hits (.-) for (%d+)")
  if a and ytg == "you" then T.hurt[a] = true; return end   -- 6.1.8 (O35): "Your X hits you" is damage taken
  if a then return hit(me, a, c, false) end
  _, _, a, ytg, c = string.find(x, "^Your (.-) crits (.-) for (%d+)")
  if a and ytg == "you" then T.hurt[a] = true; return end
  if a then return hit(me, a, c, true) end
  local tg
  _, _, b, a, tg, c = string.find(x, "^(%S+)'s (.-) hits (.-) for (%d+)")
  if not b then _, _, b, a, tg, c = string.find(x, "^(%S+)'s (.-) crits (.-) for (%d+)"); d = b and true end
  if b and tg == b then T.hurt[a] = true; return end   -- 6.1.8 (O35): damage to yourself is never damage done
  if b and mem[b] then return hit(b, a, c, d and true or false) end
  d = nil
  _, _, c = string.find(x, "^You hit .- for (%d+)")
  if not c then _, _, c = string.find(x, "^You crit .- for (%d+)"); d = c and true end
  if c then
    local o = player(T, me); table.insert(o.autos, { t = rt, v = tonumber(c), crit = d and true or false })
    o.dps[k] = o.dps[k] + tonumber(c); return
  end
  d = nil
  _, _, b, c = string.find(x, "^(%S+) hits .- for (%d+)")
  if not b then _, _, b, c = string.find(x, "^(%S+) crits .- for (%d+)"); d = b and true end
  if b and mem[b] then
    local o = player(T, b); table.insert(o.autos, { t = rt, v = tonumber(c), crit = d and true or false })
    o.dps[k] = o.dps[k] + tonumber(c); return
  end
  _, _, a, c = string.find(x, "^Your (.-) critically heals .- for (%d+)")
  if a then return hit(me, a, c, true, "heal") end
  _, _, a, c = string.find(x, "^Your (.-) heals .- for (%d+)")
  if a then return hit(me, a, c, false, "heal") end
  _, _, b, a, c = string.find(x, "^(%S+)'s (.-) critically heals .- for (%d+)")
  d = b and true
  if not b then _, _, b, a, c = string.find(x, "^(%S+)'s (.-) heals .- for (%d+)") end
  if b and mem[b] then return hit(b, a, c, d and true or false, "heal") end
  -- 6.1.8 (O37): heal-over-time ticks, to the caster; ticks with no caster (potions, healthstones) don't count
  if hot then
    _, _, c, a = string.find(x, "^.- gains? (%d+) health from your (.-)%.$")
    if a then return hit(me, a, c, false, "heal") end
    _, _, c, b, a = string.find(x, "^.- gains? (%d+) health from (%S+)'s (.-)%.$")
    if b and mem[b] then return hit(b, a, c, false, "heal") end
    return
  end
  _, _, c, a = string.find(x, "^.- suffers (%d+) .- from your (.-)%.")
  if a then return hit(me, a, c, false, "dot") end
  local vi
  _, _, vi, c, b, a = string.find(x, "^(.-) suffers (%d+) .- from (%S+)'s (.-)%.")
  if b and vi == b then T.hurt[a] = true; return end   -- 6.1.8 (O35)
  if b and mem[b] then return hit(b, a, c, false, "dot") end
end

-- test hook (fake game only): lines read one by one, healing totals per player
function U.TLChatLineTest(mem, me, lines)
  local T = { mem = mem, me = me, s = 0, N = 10, D = {}, hurt = {}, pcls = {} }
  for _, x in ipairs(lines) do chatLine(T, 1, x) end
  for _, o in pairs(T.D) do o.htotal = 0; for k = 1, T.N do o.htotal = o.htotal + o.hps[k] end end
  return T
end

-- after the last line: procs one class uses, buffs clipped to the pull, totals; players with nothing are left out
local function finish(T)
  local s, e, dur = T.s, T.e, T.dur
  for nm, o in pairs(T.D) do
    -- 6.1.8 (O35): raid-wide effects leave the casts and procs
    local kc = {}
    for _, c in ipairs(o.casts) do if not isWide(T, c.n, c.id, T.book) then table.insert(kc, c) else o.own[c.n] = nil; if c.id ~= "" then o.own[c.id] = nil end end end
    o.casts = kc
    -- and their damage is not damage done
    local kh = {}
    for _, h in ipairs(o.hits) do
      if h.kind ~= "heal" and isWide(T, h.n, nil, T.book) then o.dps[h.k] = o.dps[h.k] - h.v else table.insert(kh, h) end
    end
    o.hits = kh
    local keep = {}
    for _, c in ipairs(o.procs) do if isWide(T, c.n, c.id, T.book) then c.wide = true end end
    for _, c in ipairs(o.procs) do
      local cl = T.pcls[c.id ~= "" and c.id or c.n]
      local n = 0
      for _ in pairs(cl or {}) do n = n + 1 end
      if n == 1 and not c.wide then table.insert(keep, c) end
    end
    o.procs = keep
    for n, a in pairs(o.open) do o.iv[n] = o.iv[n] or {}; table.insert(o.iv[n], { a, e + 5 }) end
    o.open = nil
    o.buffs, o.bnames = {}, {}
    for n, list in pairs(o.iv) do
      if not string.find(n, "^1 extra attack") then
        local sg = {}
        for _, ab in ipairs(list) do
          if ab[2] > s and ab[1] < e then table.insert(sg, { r2(math.max(ab[1], s) - s), r2(math.min(ab[2], e) - s) }) end
        end
        if table.getn(sg) > 0 then o.buffs[n] = sg; table.insert(o.bnames, n) end
      end
    end
    -- Clearcasting, raw (for "Used by" / "Ran out")
    o.cc = {}
    for _, ab in ipairs(o.iv["Clearcasting"] or {}) do table.insert(o.cc, { ab[1] - s, ab[2] - s }) end
    o.iv = nil
    for k = 1, T.N do o.total = o.total + o.dps[k]; o.htotal = o.htotal + o.hps[k] end
    o.cls = T.mem[nm]; o.name = nm
    if table.getn(o.casts) == 0 and o.total == 0 and o.htotal == 0 then T.D[nm] = nil end
  end
end

-- ---------- reading in steps ----------
local function step(T)
  local n = 0
  while n < STEP do
    local src = T.src[T.si]
    if not src then T.done = true; return end
    -- 6.1.8 (O42): a file not read yet: reading it is this frame's work
    if type(src) == "function" then T.src[T.si] = src(); return end
    local text
    if type(src) == "table" then
      text = src[T.pos]
      if not text then T.si = T.si + 1; T.pos = 1 else T.pos = T.pos + 1 end
    else
      if T.pos > string.len(src) then T.si = T.si + 1; T.pos = 1
      else
        local e = string.find(src, "\n", T.pos, true)
        text = string.sub(src, T.pos, (e or 0) - 1)
        T.pos = e and e + 1 or string.len(src) + 1
      end
    end
    if text then
      n = n + 1
      local _, _, t, code, x = string.find(text, "^([%d%.]+)\t(%w+)\t([^\r]*)")
      if code == "G" then
        for name, c in string.gfind(x, "([^:,]+):(%u+):") do T.mem[name] = c end
      elseif t then
        t = tonumber(t)
        if t > T.e + 0.5 then T.done = true; return end
        if t >= T.from then
          if code == "S" then
            if string.sub(x, 1, 5) == "CAST|" then castLine(T, t, x) end
          elseif string.find(code, "^%d+$") then chatLine(T, t, x) end
        end
      end
    end
  end
end

local function key(L, f) return tostring(L.t0) .. "|" .. tostring(f.at) end

-- start reading the Timeline of pull f in log L (or reuse a finished read)
function U.TLLoad(L, f)
  if not L or not f then return end
  local k = key(L, f)
  if CACHE[k] then TL = CACHE[k]; return end
  if TL and TL.key == k then return end
  local me = UnitName("player") or "?"
  local _, cls = UnitClass("player")
  local s = (f.at or 0) - (L.t0 or 0)
  local dur = math.max(1, f.dur or 0)
  local c = U.Char and U.Char()
  TL = { key = k, L = L, f = f, s = s, e = s + (f.dur or 0), from = s - BEFORE, dur = dur, N = math.floor(dur) + 1,
    src = U.LogSources and U.LogSources(L) or {}, si = 1, pos = 1, mem = { [me] = cls or "?" }, me = me,
    book = c and c.spells or nil, D = {}, pcls = {}, wide = {}, rw = {}, hurt = {}, done = false, lines = 0 }
  if not L.t0 or table.getn(TL.src) == 0 then TL.done = true; TL.empty = true; CACHE[k] = TL; return end
end
-- the read for pull f of log L: (data, done). data = { dur, D = players } once done
function U.TLGet(L, f)
  if not TL or not L or not f or TL.key ~= key(L, f) then return nil, false end
  return TL, TL.done
end
-- read everything now (tests and /og tl): no combat check
function U.TLRunAll()
  while TL and not TL.done do step(TL) end
  if TL and not TL.finished then finish(TL); TL.finished = true; CACHE[TL.key] = TL end
end
U.TLStep = function() if TL and not TL.done then step(TL) end end

local runner = CreateFrame("Frame")
runner:SetScript("OnUpdate", function()
  if not TL or TL.finished then return end
  if U.InCombat and U.InCombat() then return end
  if not TL.done then step(TL) end
  if TL.done and not TL.finished then
    finish(TL); TL.finished = true; CACHE[TL.key] = TL
    if U.RefreshTimeline then U.RefreshTimeline() end
  end
end)

-- ---------- numbers for drawing ----------
-- uptime in % of the pull
function U.TLUptime(o, n, dur)
  local u = 0
  for _, ab in ipairs(o.buffs[n] or {}) do u = u + math.max(0, math.min(ab[2], dur) - math.max(ab[1], 0)) end
  return math.floor(u / dur * 100 + 0.5)
end
-- 6.1.8 (O37): healer by role (U.IsHealer: your own characters' talents, else more healing than damage)
function U.TLIsHealer(o) return (U.IsHealer(o.name, o.cls, o.total, o.htotal)) end
-- per-second rate smoothed over 5 s (each point = the average of itself and 2 s on each side)
function U.TLSmooth(o)
  local a = U.TLIsHealer(o) and o.hps or o.dps
  local out, n = {}, table.getn(a)
  for i = 1, n do
    local s, k = 0, 0
    for j = i - 2, i + 2 do if j >= 1 and j <= n then s = s + a[j]; k = k + 1 end end
    out[i] = s / k
  end
  return out
end
-- the hit of a cast: the same ability within 0.35 s, not a heal
function U.TLHitOf(o, c)
  for _, h in ipairs(o.hits) do
    if h.n == c.n and math.abs(h.t - c.t) < 0.35 and not h.kind then return h end
  end
end
-- a buff the player gave themself (casting that spell or using that item), not a form, stance or buff for others
function U.TLIsButton(o, n)
  if not o then return false end
  local id = o.bid[n]
  if not (o.own[n] or (id and id ~= "" and o.own[id])) then return false end
  if id and id ~= "" and OG_TL and OG_TL.notBtn and OG_TL.notBtn[tonumber(id) or -1] then return false end
  if o.gave[n] then return false end
  return true
end
-- Clearcasting (druids): the ability that used the proc at time t, "ran out", or nil when the log can't say
function U.TLCCUse(o, t)
  if o.cls ~= "DRUID" then return nil end
  for _, ab in ipairs(o.cc or {}) do
    if ab[1] >= t - 0.5 and ab[1] <= t + 1.5 then
      local best, bd
      for _, c in ipairs(o.casts) do
        local d = math.abs(c.t - ab[2])
        if d <= 0.5 and (not bd or d < bd) then best, bd = c, d end
      end
      if best then return "used", best.n end
      return "out"
    end
  end
  return nil
end
