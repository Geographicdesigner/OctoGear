-- OctoGear 6.1: Consumables tab (addendum 6 section 5; prototype r5-app-prototype.html).
-- The site's list for your class and spec (ConsData.lua, from the site's p-cons.json), in four columns with the
-- prototype's groups. Each row: icon · name · BEST (the site's best picks) · how many you have (bags + bank).
-- Items the site marks "not for this spec" are left out. No "need" counts: the site has none.
-- Counts: the bags live from the game; the bank from Bagshui's saved data when Bagshui is loaded (read only),
-- else from OctoGear's own saved copy of the bank.

local U = OG_UI
local GAP, ROW, LBL, GGAP = 24, 28, 22, 12
local COLW = math.floor((U.BODY_W - 3 * GAP) / 4)   -- 261
local TOP = 21 + 14                                 -- title row and its gap

-- the prototype's groups, made of the site's cards (by card id); cards not named here go under "Other"
local GROUPS = {
  { "Flask, Zanza, Blasted Lands", { flask = 1, zanza = 1, blasted = 1 } },
  { "Elixirs", { elix = 1, conc = 1 } },
  { "Food and drink", { food = 1, alc = 1, drink = 1 } },
  { "Weapon and buffs", { weap = 1, spec = 1, hp = 1 } },
  { "Ammo", { ammo = 1 } },   -- 6.1.8 (O36): hunters only, right after the weapon oils and stones
  { "Potions and runes", { pot = 1, rune = 1, stone = 1, salve = 1, extra = 1 } },
  { "Protection", { prot = 1 } },
  { "Poisons", { poison = 1 } },
}

local P = {}
U.ConsParts = P

-- ---------- data ----------
-- 6.1.7 (K8): "Best for you", the main site's live rule (consTag / consVal / EXCL, site 1796549307-6734; the All classes
-- site 7758 checks an "@<spec>" tag first). Items that don't stack: of the ones in a card not marked "n", when one of them
-- is marked best, the one worth most for this spec (its stats times the spec's weights) is best and the others are
-- alternatives. A rank card (food) has the one worth most as best. Other tags stay as the data says.
local EXCL = { { "Elixir of Giants", "Juju Power" }, { "Juju Might", "Winterfall Firewater" },
  { "Juju Guile", "Scroll of Intellect IV" }, { "Arcane Elixir", "Greater Arcane Elixir" } }
local function inGroup(g, n) for _, x in ipairs(g) do if x == n then return true end end end
-- the site's consVal: weights times stats, Bear reads Crit as "Crit +", rounded to one decimal
local function consVal(fx, W, host)
  if not fx or not W then return 0 end
  local v = 0
  for k, q in pairs(fx) do
    local kk = (host == "bear" and k == "Crit") and "Crit +" or k
    v = v + (W[kk] or 0) * q
  end
  return math.floor(v * 10 + 0.5) / 10
end
U.ConsVal = consVal
-- 6.1.8 (O36): the All classes site's Ammo card rule. Only the kind that fits the worn ranged weapon (arrows for bows
-- and crossbows, bullets for guns; both when none is known) and the faction's own (Ice Threaded is Alliance only);
-- best = the most damage per second of its kind, the rest alternatives, the others hidden.
local function ammoKind()
  local c = U.Char and U.Char()
  local e = c and c.equipped and c.equipped.RangedSlot
  local t = e and e.t
  if not t or not (U.Score and U.Score.weaponLine) then return nil end
  local ln = U.Score.weaponLine(t)
  if ln == "Guns" then return "Bullet" end
  if ln == "Bows" or ln == "Crossbows" then return "Arrow" end
  return nil
end
local function ammoTag(card, it)
  local kind = ammoKind()
  local fac = (UnitFactionGroup and UnitFactionGroup("player")) == "Alliance" and "A" or "H"
  local function ok(x) return (not kind or x.ak == kind) and (not x.afac or x.afac == fac) end
  if not ok(it) then return "n" end
  local top = 0
  for _, x in ipairs(card.items or {}) do if ok(x) and x.ak == it.ak and (x.dps or 0) > top then top = x.dps or 0 end end
  return (it.dps or 0) == top and "b" or "a"
end
U.ConsAmmoKind = ammoKind
-- the site's consTag(c, it) for one item of a card; W nil (no weights): the data's tag
local function consTag(card, it, spec, W, host)
  if card.id == "ammo" then return ammoTag(card, it) end
  local t = it.tag or {}
  if t["@" .. spec] then return t["@" .. spec] end
  if not W then return t[spec] end
  local function no(x) return x.tag and x.tag[spec] == "n" end
  if card.rank then
    if no(it) then return "n" end
    local best
    for _, x in ipairs(card.items or {}) do
      if not no(x) and (not best or consVal(x.fx, W, host) > consVal(best.fx, W, host)) then best = x end
    end
    return it == best and "b" or "a"
  end
  local tag = t[spec]
  for _, g in ipairs(EXCL) do
    if inGroup(g, it.n) then
      local mem, anyB = {}, false
      for _, x in ipairs(card.items or {}) do
        if inGroup(g, x.n) and x.tag and x.tag[spec] ~= "n" then
          table.insert(mem, x); if x.tag[spec] == "b" then anyB = true end
        end
      end
      if anyB then
        local top = mem[1]
        for i = 2, table.getn(mem) do if consVal(mem[i].fx, W, host) > consVal(top.fx, W, host) then top = mem[i] end end
        tag = (it == top) and "b" or (tag == "n" and "n" or "a")
      end
      break
    end
  end
  return tag
end
U.ConsTag = consTag
-- this spec's weights and the Druid form it runs on (Druid: OG_DATA.W; other classes: the class file's spec weights)
local function specW(cls, spec)
  if cls == "DRUID" then return OG_DATA and OG_DATA.W and OG_DATA.W[spec], spec end
  local s = U.SpecRec and U.SpecRec(spec)
  return s and s.w, s and s.host
end
-- 6.1.9 (Geo, 10 Dec): the items the Buffs card's "+" may offer: this spec's list, only those that raise a damage stat
-- this spec values (its weight above 0), and that you can use in a fight (no food, drinks, weapon stones or ammo).
-- { [name] = { best = true|nil, v = value } }
local DMG = { Strength = 1, Agility = 1, AP = 1, Crit = 1, Hit = 1, Haste = 1, ArP = 1, SpellDmg = 1, SpellCrit = 1,
  SpellPower = 1, SpellHit = 1, Nature = 1, Fire = 1, Frost = 1, Shadow = 1, Arcane = 1, Holy = 1 }
local NOFIGHT = { food = true, alc = true, weap = true, ammo = true }
function U.ConsDamage(forSpec)
  local _, cls = UnitClass("player")
  local C = type(OG_CONS) == "table" and OG_CONS[cls or ""]
  local spec = forSpec or (U.Spec and U.Spec()) or nil   -- 19 Dec: each Buffs card asks for its own spec
  local lname = C and C.specs and spec and C.specs[spec]
  local cards = lname and C.lists and C.lists[lname]
  local out = {}
  if not cards then return out end
  local W, host = specW(cls, spec)
  for _, card in ipairs(cards) do
    if not NOFIGHT[card.id] then
      for _, it in ipairs(card.items or {}) do
        local tag = consTag(card, it, spec, W, host)
        local dv = 0
        for k, q in pairs(it.fx or {}) do
          local kk = (host == "bear" and k == "Crit") and "Crit +" or k
          if DMG[k] and W then dv = dv + (W[kk] or 0) * q end
        end
        if tag ~= "n" and tag ~= "u" and tag ~= "s" and dv > 0 then out[it.n] = { best = tag == "b", v = dv } end
      end
    end
  end
  return out
end
-- 6.1.9: the items whose buff doesn't stack with this one: the rest of a "one only" card (cOne), and its EXCL pair
function U.ConsRivals(n)
  local out = {}
  local _, cls = UnitClass("player")
  local C = type(OG_CONS) == "table" and OG_CONS[cls or ""]
  local spec = U.Spec and U.Spec() or nil
  local lname = C and C.specs and spec and C.specs[spec]
  for _, card in ipairs((lname and C.lists and C.lists[lname]) or {}) do
    if card.rule == "cOne" and inGroup((function() local t = {} for _, x in ipairs(card.items or {}) do table.insert(t, x.n) end return t end)(), n) then
      for _, x in ipairs(card.items or {}) do if x.n ~= n then table.insert(out, x.n) end end
    end
  end
  for _, g in ipairs(EXCL) do
    if inGroup(g, n) then for _, x in ipairs(g) do if x ~= n then table.insert(out, x) end end end
  end
  return out
end
-- the list for this class and spec: { { label, items = { {n, id, best} } } }, or nil when the site has none
-- 6.2.2: want = another spec of yours (the setup page's spec chips); nil = the header's spec
function U.ConsList(want)
  local _, cls = UnitClass("player")
  local C = type(OG_CONS) == "table" and OG_CONS[cls or ""]
  if not C then return nil end
  local spec = want or (U.Spec and U.Spec()) or nil
  local lname = C.specs and spec and C.specs[spec]
  local cards = lname and C.lists and C.lists[lname]
  if not cards then return nil end
  local W, host = specW(cls, spec)
  local groups, other = {}, { label = "Other", items = {} }
  for i, g in ipairs(GROUPS) do groups[i] = { label = g[1], items = {} } end
  for _, card in ipairs(cards) do
    local into = other
    for i, g in ipairs(GROUPS) do if g[2][card.id] then into = groups[i] end end
    for _, it in ipairs(card.items or {}) do
      -- "n": not for this spec (6.1.3: other classes' rank cards carry "@<spec>" = "n" for stats the spec doesn't use)
      local tag = consTag(card, it, spec, W, host)
      local at = it.tag and it.tag["@" .. spec]
      if tag ~= "n" and at ~= "n" then table.insert(into.items, { n = it.n, id = it.id, best = tag == "b", ic = it.ic, fx = it.fx }) end
    end
  end
  table.insert(groups, other)
  local out = {}
  for _, g in ipairs(groups) do if table.getn(g.items) > 0 then table.insert(out, g) end end
  return out
end

local function nameOf(link) local _, _, n = string.find(link or "", "%[(.-)%]"); return n end
-- Bagshui's saved bank for this character, or nil (read only; never written).
-- 6.1 (addendum 7 §3, checked on Bagshui 1.0.5): read only when Bagshui is loaded, BagshuiData.dataVersion is 1, and
-- BagshuiData.characters["Name - Realm"].bank.inventory[bag][slot] holds items with a numeric id and count in the bank
-- bags (-1 and 5-10). Anything else (another data version, an item without them, an error) gives nil, so the counts
-- use OctoGear's own bank save instead, quietly.
local BANKBAGS = { -1, 5, 6, 7, 8, 9, 10 }
function U.BagshuiBank()
  if not (IsAddOnLoaded and IsAddOnLoaded("Bagshui")) or type(BagshuiData) ~= "table" then return nil end
  local out, ids
  local ok = pcall(function()
    if BagshuiData.dataVersion ~= 1 then return end
    local key = (UnitName("player") or "") .. " - " .. (GetRealmName() or "")
    local ch = type(BagshuiData.characters) == "table" and BagshuiData.characters[key]
    local inv = type(ch) == "table" and type(ch.bank) == "table" and ch.bank.inventory
    if type(inv) ~= "table" then return end
    local o, n, d = {}, 0, {}
    for _, b in ipairs(BANKBAGS) do
      local bag = inv[b]
      if bag ~= nil and type(bag) ~= "table" then return end
      for _, e in pairs(bag or {}) do
        if type(e) ~= "table" then return end
        if e.emptySlot ~= 1 and (e.itemLink or e.name or e.id) then
          -- every item must have the fields this was checked with; one that doesn't means another layout
          if type(e.id) ~= "number" or type(e.count) ~= "number" then return end
          local nm = nameOf(e.itemLink) or (type(e.name) == "string" and e.name ~= "" and e.name) or nil
          if nm and e.id > 0 and e.count > 0 then o[nm] = (o[nm] or 0) + e.count; n = n + 1; d[e.id] = true end
        end
      end
    end
    if n > 0 then out, ids = o, d end
  end)
  if not ok then return nil end
  return out, ids   -- 6.1.1: the item ids too, for /og report
end
-- name -> count in bags (live) and bank; also the icons seen, by name
function U.ConsCounts()
  local n, icon = {}, {}
  for b = 0, 4 do
    for s = 1, (GetContainerNumSlots(b) or 0) do
      local link = GetContainerItemLink(b, s)
      local nm = nameOf(link)
      if nm then
        local tex, count = GetContainerItemInfo(b, s)
        n[nm] = (n[nm] or 0) + (count or 1)
        if tex then icon[nm] = tex end
      end
    end
  end
  local bank, from = U.BagshuiBank(), "Bagshui"
  if not bank then
    from = "OctoGear"
    bank = {}
    local c = U.Char()
    for _, e in ipairs(c and c.bank or {}) do
      local nm = nameOf(e.link)
      if nm then bank[nm] = (bank[nm] or 0) + (e.count or 1); if e.icon then icon[nm] = icon[nm] or e.icon end end
    end
  end
  for nm, k in pairs(bank) do n[nm] = (n[nm] or 0) + k end
  return n, icon, from
end

-- ---------- layout: groups fill the columns top to bottom; a group continues in the next column only when at
-- least three of its rows fit, else it starts in the next column. Returns the placed rows.
function U.ConsLayout(groups, H)
  local placed, col, y = {}, 1, 0
  local function newCol() col = col + 1; y = 0 end
  for _, g in ipairs(groups) do
    local i, n = 1, table.getn(g.items)
    while i <= n and col <= 4 do
      local gap = (y > 0) and GGAP or 0
      local room = math.floor((H - y - gap - LBL) / ROW)
      local left = n - i + 1
      if room >= left or (room >= 3 and y > 0) or (y == 0 and room >= 1) then
        y = y + gap
        table.insert(placed, { col = col, y = y, label = g.label })
        y = y + LBL
        local k = math.min(room, left)
        -- never leave one or two rows of a group alone at the top of the next column
        if k < left and left - k < 3 and y > LBL then k = math.max(3, left - 3); if k > room then k = room end end
        for j = 0, k - 1 do table.insert(placed, { col = col, y = y, item = g.items[i + j] }); y = y + ROW end
        i = i + k
        if i <= n then newCol() end
      else newCol() end
    end
  end
  return placed, col
end

-- ---------- build ----------
local function build(page)
  P.title = U.Text(page, "sc", 17, U.C.fg); P.title:SetPoint("TOPLEFT", 0, 0)
  P.note = U.Text(page, "sans", 12.5, U.C.muted); P.note:SetPoint("BOTTOMLEFT", P.title, "BOTTOMRIGHT", 12, 1)
  -- 6.1.3 (spec O-3): other classes' lists are the Druid lists with the class rules: a yellow WIP pill after the title
  P.wip = U.Tag(page); P.wip:Set("wip", "WIP"); P.wip:SetPoint("LEFT", P.title, "RIGHT", 8, 0); P.wip:Hide()
  P.none = U.Text(page, "sans", 14, U.C.fg); P.none:SetWidth(640); P.none:SetJustifyH("LEFT"); P.none:SetJustifyV("TOP")
  if P.none.SetSpacing then P.none:SetSpacing(6) end
  P.none:SetHeight(2 * 20 + 2); P.none:SetPoint("TOPLEFT", P.title, "BOTTOMLEFT", 0, -10); P.none:Hide()
  P.cols = {}
  for i = 1, 4 do
    local c = CreateFrame("Frame", nil, page); c:SetWidth(COLW); c:SetHeight(U.BODY_H - TOP)
    c:SetPoint("TOPLEFT", (i - 1) * (COLW + GAP), -TOP)
    P.cols[i] = c
  end
  P.lbls, P.rows = {}, {}
end
local function lblAt(i)
  local l = P.lbls[i]
  if not l then l = U.Text(P.cols[1], "sansB", 12, U.C.muted); l:SetHeight(LBL); l:SetJustifyV("TOP"); P.lbls[i] = l end
  return l
end
local function rowAt(i)
  local r = P.rows[i]
  if r then return r end
  r = CreateFrame("Button", nil, P.cols[1]); r:SetWidth(COLW); r:SetHeight(ROW)
  U.HLine(r, ROW - 1, U.C.rowline)
  r.icon = U.Icon(r, 20); r.icon:SetPoint("LEFT", 0, 0); r.icon:EnableMouse(false)
  r.count = U.Text(r, "mono", 12.5, U.C.eq); r.count:SetJustifyH("RIGHT"); r.count:SetPoint("RIGHT", 0, 0)
  r.tag = U.Tag(r); r.tag:SetHeight(18)
  r.name = U.Text(r, "sans", 13, U.C.fg); r.name:SetHeight(16); r.name:SetJustifyH("LEFT")
  r.name:SetPoint("LEFT", r.icon, "RIGHT", 8, 0)
  U.ItemHover(r, function() return r.link end)
  U.ShiftLink(r, function() return r.link end)
  P.rows[i] = r
  return r
end

function U.RefreshCons()
  if not P.cols then return end
  local groups = U.ConsList()
  for _, l in ipairs(P.lbls) do l:Hide() end
  for _, r in ipairs(P.rows) do r:Hide() end
  if not groups then
    local cls = UnitClass("player") or "?"
    P.title:SetText(OG_L("Consumables")); P.note:SetText(""); P.wip:Hide()
    P.none:SetText(OG_L("No Consumables list for %s yet. It shows here once the site has one.", cls))
    P.none:Show()
    return
  end
  P.none:Hide()
  P.title:SetText(OG_L("Consumables for %s", U.SpecName and U.SpecName() or ""))
  local _, me = UnitClass("player")
  P.note:ClearAllPoints()
  if me ~= "DRUID" then P.wip:Show(); P.note:SetPoint("BOTTOMLEFT", P.title, "BOTTOMRIGHT", 12 + P.wip:GetWidth() + 8, 1)
  else P.wip:Hide(); P.note:SetPoint("BOTTOMLEFT", P.title, "BOTTOMRIGHT", 12, 1) end
  local have, icons = U.ConsCounts()
  local best, got = 0, 0
  for _, g in ipairs(groups) do for _, it in ipairs(g.items) do
    if it.best then best = best + 1; if (have[it.n] or 0) > 0 then got = got + 1 end end
  end end
  P.note:SetText(OG_L("Best picks in your bags: %d of %d · counts from bags and bank", got, best))
  local placed = U.ConsLayout(groups, U.BODY_H - TOP)
  local nl, nr = 0, 0
  for _, p in ipairs(placed) do
    local col = P.cols[p.col]
    if p.label then
      nl = nl + 1
      local l = lblAt(nl); l:SetParent(col); l:ClearAllPoints(); l:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -p.y)
      l:SetText(OG_Upper(OG_L(p.label))); l:Show()
    else
      nr = nr + 1
      local r, it = rowAt(nr), p.item
      r:SetParent(col); r:ClearAllPoints(); r:SetPoint("TOPLEFT", col, "TOPLEFT", 0, -p.y)
      local k = have[it.n] or 0
      r.link = it.id and ("item:" .. it.id .. ":0:0:0") or nil
      -- 6.1.7 (item 13): the same icon lookup as the Fights tab: the game's (by id), your bags, the item scan, then
      -- the spell of that name (Medivh's Merlot); an icon found takes the name off the missing list. An item the game
      -- hasn't loaded yet counts as missing only after it was asked for (not on the first frame after login).
      local tex = (U.ItemIcon and U.ItemIcon(it.n, it.id)) or icons[it.n] or U.ConsListIcon(it.n)
      r.icon:SetIcon(tex)
      if tex then U.IconFound(it.n)
      elseif it.id then
        local asked = U.ItemAsked(it.id)
        U.AskItem(it.id, function() if U.cur == "cons" then U.RefreshCons() end end)
        if asked then U.MissingIcon(it.n, nil, "cons") end
      else U.MissingIcon(it.n, nil, "cons") end
      r.name:SetText(it.n)
      r.name:SetTextColor(U.hex(k > 0 and U.C.fg or U.C.muted))
      U.Num(r.count, tostring(k))
      r.count:SetTextColor(U.hex(k > 0 and U.C.eq or U.C.gone))
      local right = r.count:GetWidth() + 8
      if it.best then
        r.tag:Set("bis", "BEST"); r.tag:ClearAllPoints(); r.tag:SetPoint("RIGHT", r, "RIGHT", -right, 0); r.tag:Show()
        right = right + r.tag:GetWidth() + 8
      else r.tag:Hide() end
      U.FitName(r.name, it.n, COLW - 20 - 8 - right)   -- 6.1.7: "…" when long; the name's hover is the item tooltip
      r:Show()
    end
  end
end

-- icons the game, the bags and the save don't have: U.MissingIcon (UI_Icons.lua) keeps them for the report

U.AddTab("cons", "Consumables", build, function() U.RefreshCons() end)
