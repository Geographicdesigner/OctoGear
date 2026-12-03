-- OctoGear 6.0: Gear tab. Registered first so the tabs read Gear · Fights · Settings.
-- The tab's content comes with step 7 (after the site data file and the score, steps 5–6).

local U = OG_UI
U.AddTab("gear", "Gear", function(page) U.GearPage = page end, function() if U.RefreshGear then U.RefreshGear() end end)
