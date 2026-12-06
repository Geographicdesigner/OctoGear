-- OctoGear consumables lists, from the OctoGear site (data/p-cons.json and the item ids in index.html).
-- Made by tools/build_consdata.py; do not edit by hand. Lists: class -> specs (spec -> list) and lists.
OG_CONS = {
  DRUID = {
    specs = { bal = "bal", bear = "feral", cat = "feral", resto = "resto" },
    lists = {
      bal = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, tag = { bal = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, tag = { bal = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { bal = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, tag = { bal = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, tag = { bal = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, tag = { bal = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, tag = { bal = "a" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, tag = { bal = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, tag = { bal = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, tag = { bal = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, tag = { bal = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, tag = { bal = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { bal = "o" }, fx = { Intellect = 16 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, tag = { bal = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, tag = { bal = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { bal = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = { bal = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, tag = { bal = "a" }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, tag = { bal = "a" }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = { bal = "a" }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, tag = { bal = "a" }, fx = { MP5 = 8 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { bal = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, tag = { bal = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { bal = "u" } },
          { n = "Superior Mana Potion", id = 13443, tag = { bal = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { bal = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, tag = { bal = "s" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, tag = { bal = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { bal = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { bal = "u" } },
          { n = "Dark Rune", id = 20520, tag = { bal = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { bal = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { bal = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { bal = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { bal = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { bal = "s" } },
        } },
      },
      feral = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, tag = { bear = "b", cat = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { bear = "b", cat = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, tag = { bear = "a", cat = "b" }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, tag = { bear = "b", cat = "a" }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, tag = { bear = "b", cat = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, tag = { bear = "a", cat = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, tag = { bear = "a", cat = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, tag = { bear = "b", cat = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, tag = { bear = "a", cat = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, tag = { bear = "b", cat = "n" }, fx = { Armor = 450 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { bear = "a", cat = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, tag = { bear = "a", cat = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, tag = { bear = "o", cat = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, tag = { bear = "a", cat = "a" }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, tag = { bear = "a", cat = "a" }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, tag = { bear = "a", cat = "a" }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = { bear = "a", cat = "a" }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, tag = { bear = "b", cat = "a" }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, tag = { bear = "a", cat = "a" }, fx = { Stamina = 25 } },
          { n = "Le Fishe Au Chocolat", id = 84040, tag = { bear = "a", cat = "a" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, tag = { bear = "a", cat = "a" }, fx = { Stamina = 10 } },
          { n = "Squid Eel Skewer", id = 42163, tag = { bear = "a", cat = "b" }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, tag = { bear = "a", cat = "a" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, tag = { bear = "a", cat = "a" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, tag = { bear = "n", cat = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", tag = { bear = "b", cat = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, tag = { bear = "b", cat = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { bear = "n", cat = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, tag = { bear = "b", cat = "o" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, tag = { bear = "s", cat = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, tag = { bear = "u", cat = "n" } },
          { n = "Juju Flurry", id = 12450, tag = { bear = "u", cat = "b" } },
          { n = "Free Action Potion", id = 5634, tag = { bear = "u", cat = "u" } },
          { n = "Restorative Potion", id = 9030, tag = { bear = "u", cat = "u" } },
          { n = "Lucidity Potion", id = 61225, tag = { bear = "u", cat = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, tag = { bear = "b", cat = "b" }, fx = { Crit = 2 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { bear = "n", cat = "u" } },
          { n = "Major Healing Potion", id = 13446, tag = { bear = "s", cat = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, tag = { bear = "s", cat = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, tag = { bear = "s", cat = "n" } },
          { n = "Mighty Rage Potion", id = 13442, tag = { bear = "a", cat = "n" } },
          { n = "Potion of Quickness", id = 61181, tag = { bear = "u", cat = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { bear = "s", cat = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { bear = "n", cat = "u" } },
          { n = "Dark Rune", id = 20520, tag = { bear = "n", cat = "u" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, tag = { bear = "s", cat = "s" } },
          { n = "Whipper Root Tuber", id = 11951, tag = { bear = "s", cat = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { bear = "s", cat = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { bear = "s", cat = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { bear = "s", cat = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { bear = "s", cat = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { bear = "s", cat = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { bear = "s", cat = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, tag = { bear = "s", cat = "s" } },
        } },
      },
      resto = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Distilled Wisdom", id = 13511, tag = { resto = "b" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { resto = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, tag = { resto = "b" }, fx = { Intellect = 25 } },
          { n = "Gizzard Gum", id = 8424, tag = { resto = "a" }, fx = { Spirit = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Mageblood Potion", id = 20007, tag = { resto = "b" }, fx = { MP5 = 12 } },
          { n = "Dreamshard Elixir", id = 61224, tag = { resto = "o" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of the Sages", id = 13447, tag = { resto = "a" }, fx = { Intellect = 18, Spirit = 18 } },
          { n = "Elixir of Greater Intellect", id = 9179, tag = { resto = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, tag = { resto = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { resto = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Fortitude", id = 3825, tag = { resto = "o" }, fx = { HP = 120 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { resto = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", items = {
          { n = "Empowering Herbal Salad", id = 83309, tag = { resto = "b" }, fx = { Healing = 24 } },
          { n = "Nightfin Soup", id = 13931, tag = { resto = "a" }, fx = { MP5 = 8 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = { resto = "a" }, fx = { Intellect = 10 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = { resto = "a" }, fx = { Haste = 2 } },
          { n = "Sweet Watermelon", id = 51718, tag = { resto = "a" }, fx = { Intellect = 10 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { resto = "b" }, fx = { Intellect = 15 } },
          { n = "Kreeg's Stout Beatdown", id = 18284, tag = { resto = "o" }, fx = { Intellect = -5, Spirit = 25 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Mana Oil", id = 20748, tag = { resto = "b" }, fx = { Healing = 25, MP5 = 12 } },
          { n = "Brilliant Wizard Oil", id = 20749, tag = { resto = "a" }, fx = { SpellCrit = 1, SpellPower = 36 } },
          { n = "Lesser Mana Oil", id = 20747, tag = { resto = "a" }, fx = { MP5 = 8 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { resto = "b" } },
          { n = "Superior Mana Potion", id = 13443, tag = { resto = "a" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { resto = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, tag = { resto = "s" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, tag = { resto = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { resto = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { resto = "u" } },
          { n = "Dark Rune", id = 20520, tag = { resto = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { resto = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { resto = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { resto = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { resto = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { resto = "s" } },
        } },
      },
    },
  },
}
