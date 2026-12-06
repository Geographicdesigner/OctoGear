# OctoGear

An add-on for Octo (WoW 1.12). It saves your gear, bags, bank, talents and spellbook, shows gear scores, swaps and upgrades for every class and spec, and records your raids and dungeons for the OctoGear site.

**[Download OctoGear.zip](https://github.com/Geographicdesigner/OctoGear/raw/main/OctoGear.zip)**

## Install

1. Download **OctoGear.zip**.
2. Unzip it into `Interface/AddOns`, so the folder is named `OctoGear`.
3. Log in, or type `/reload`.

Or use the **Octo launcher**: add this repository's link, `https://github.com/Geographicdesigner/OctoGear`, to the launcher's add-on list. The launcher installs OctoGear and keeps it updated.

Coming from the old **OctoPlannerExport** add-on? Keep it installed for one login. OctoGear copies its saved data once and says so in chat. Then delete the `OctoPlannerExport` folder and remove its old link from the launcher.

## DLLs (client mods)

OctoGear works without them, with fewer features. They load through the **Octo launcher**. If you start `WoW.exe` directly, they don't load.

| DLL | What it does for OctoGear | Without it |
|---|---|---|
| **SuperWoW** | Records who cast what on whom, and where everyone stands. Writes log parts and `/og report` to the `Imports` folder. | Logs miss casts and positions. Logs and reports stay in the add-on's saved file. |
| **Nampower** | Writes each log as one file in the `CustomData` folder as it goes, so a log never fills up. Rechecks a player's gear as soon as it changes. | Logs go to the `Imports` folder (with SuperWoW) or the saved file. |
| **UnitXP Service Pack 3** | Distance and behind checks for the cat and bear macros, and boss positions. | Those checks are off. |

At login, OctoGear says in chat when SuperWoW or Nampower is missing. `/og dll` lists what it found.

## Recording

- Logs start by themselves when you enter a raid or a dungeon, named after it, and chat says "Recording …".
- Leaving pauses the log; going back in resumes the same log. After 5 minutes outside, it stops.
- A /reload, a loading screen or a crash doesn't split a log: the same log carries on.
- Attacking a world boss starts a log too. It stops 2 minutes after the boss dies.
- Where the files go:
  - with Nampower: `CustomData/OctoGear_<date>_<raid>_<Name>.txt`;
  - with SuperWoW only: parts in `Imports`;
  - with neither: `WTF/Account/<account>/SavedVariables/OctoGear.lua` (after /reload or logout).
- `/og log <name>` starts a log by hand, `/og log stop` stops it.

## Commands

| Command | What it does |
|---|---|
| `/og` | Opens the window: Gear, Fights, Consumables, Settings. |
| `/og size 80` to `200` | Window size in percent. |
| `/og log <name>` · `/og log stop` | Start or stop a log by hand. |
| `/og report` | Writes a small report for testers to send to Geomaster: spells, items and icons OctoGear saw, Lua errors, and what it couldn't find. Also in Settings › Report. |
| `/og scan` · `/og stop` | Reads Octo's item tooltips and icons, and pauses that. |
| `/og save` | Saves gear, bags and talents now. |
| `/og dummy [name]` · `/og dummy` | Records damage on a training dummy, then stops and saves the run. |
| `/og tmog` | Shows your target's worn items, with the real item behind any transmog. |
| `/og chat` · `/og chat off` | Keeps chat apart from the fight logs for 14 days (never shown on the site). |
| `/og dll` | Lists the DLLs and add-ons OctoGear found. |

## Item facts

Names, stats, icons and quality come from the game: your item scan, or the game's item cache. An item the game hasn't shown yet says "Not scanned yet" and gets no score. Drop sources come from Atlas-CFM, else AtlasLoot, else a short list inside the add-on.

Made by Geo (Geomaster on Octo).
