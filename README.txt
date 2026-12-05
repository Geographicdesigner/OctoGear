OctoGear
===================
Saves everything the Octo Druid Gear Planner needs:
  1. Your talents, worn gear, bags and professions (automatically, on login, logout and gear changes).
  2. Your bank (open your bank once).
  3. Octo's own item tooltips and icons, when you run /og scan. The scan first saves the icons of
     the spells the planner is still missing (SpellList.lua), instantly, with SuperWoW.
With this addon you don't need Bagshui or another bag addon for the planner.

Install
  Copy the OctoGear folder into  World of Warcraft/Interface/AddOns/
  Had OctoPlannerExport before? Keep it installed for one login: OctoGear copies its saved data once (logs,
  gear, talents, bank, item scan) and says so in chat. Then delete the old OctoPlannerExport folder.
  Make sure it is enabled on the character select screen (AddOns button).

Talents and gear
  Nothing to do. Log in on each character once, open your bank once, then log out.

Item facts (6.1)
  Item names, stats, icons and quality come from the game: your item scan, or the game's own item cache.
  An item the game hasn't shown yet says "Not scanned yet" and gets no score until it is scanned.
  Drop sources come from Atlas-CFM when its item list is ready, else AtlasLoot, else a small list in the add-on.
  The bank count reads Bagshui's save when its format is the known one, else OctoGear's own bank save.

Item scan (once per patch)
  /og scan        start, or continue where it stopped
  /og report      (6.1.1) writes one small report file for testers to send to Geomaster: spells, items and icons
                  OctoGear saw, icons it couldn't show, its own errors, and which fallbacks it used
  /og stop        pause
  /og speed N     items per second, 1 to 10 (default 4). Lower it if you ever get disconnected.
  /og rescan      throw away the saved items and start over
  /og             show progress and help
  About 10,500 items: roughly 45 minutes at the default speed. Stand somewhere quiet (a city, an inn).
  Progress is saved, so you can log out and continue later; it resumes when you log back in.

Target dummy runs
  /og dummy [name]   start recording, for example /og dummy opener. The clock starts at your first hit.
  /og dummy          type it again to stop. The run is saved with its damage, DPS and a breakdown per ability.
  A run still recording when you /reload or log out is saved automatically.
  /og dummy clear    delete this character's saved runs
  /og chat           chat record, kept apart from the fight log (say, yell, raid, guild, whispers,
                      channels, rolls), 14 days. Also turns on Logs/WoWChatLog.txt.
                      /og chat off | on   /og chat file off | on   /og chat clear
  Clearcasting: the Fights Timeline shows which ability used each one (hover the Clearcasting proc).
  Each run also measures how much each ability grows with attack power. Do runs at different
  attack power (no buffs, raid buffs, buffs plus consumables) to fill the planner's scaling table.
  /reload after your runs, then upload the file. The runs show on the planner's Rotation tab.

Fight log (raids and dungeons)
  /og log [name]     start, for example /og log mc. From then on everything is saved, in and
                      out of combat: all combat text (you, your group, enemies), every spell cast
                      near you with who cast it and on whom (needs SuperWoW), your energy, rage,
                      mana and health, your group and any swaps, your target, zone and resets.
                      Each fight also keeps a summary: hit table per ability, damage per target,
                      damage you took, deaths, consumables and buff uptime.
  /og log            while one is on: shows that it is still recording (it never stops it).
  /og log stop       stop and save it (end, off, done and finish work too).
                      For 10 minutes after, loot, rolls and trades still go into it, so the
                      planner shows who ended up with each item (Octo allows one trade in 10 min).
  /og log <new name> save the running one and start a new one.
  /og log clear      delete saved logs.
  With Nampower the log is also written to the game's "CustomData" folder as it goes
  (OctoGear_<date>_<raid>_<Name>.txt), so it never fills up and a crash only loses the last few
  minutes; upload that file with OctoGear.lua. Without Nampower, SuperWoW writes it in parts to the
  "imports" folder instead (octo_<start>_001.txt, ...; make a folder named imports next to WoW.exe
  if it is missing). /og log also turns on the game's own combat log
  (Logs/WoWCombatLog.txt) for other log sites, and turns it off again with /og log stop.
  With SuperWoW, "B" lines record where bosses stand and whom they face (from the raid's targets).
  A /reload, disconnect or logging out does not stop the log. When you log back in, a message in
  the middle of the screen says it is still recording. Upload the file afterwards.
  If the game crashes or you have to close it, the same log carries on when you log back in
  (OctoGear_run.txt in the CustomData folder remembers it; octo_run.txt in imports without Nampower).
  In a raid with no log running, one starts by itself (named after the raid, like bwl) and says
  so in chat. After you stop one yourself, it doesn't start again in that raid for 6 hours.
  5.13.1: a log recorded in a raid also stops by itself 5 minutes after you leave the raid instance
  5.13.2: other players' transmogged items are saved as the real item (name kept from the tooltip); /og tmog shows it for your target; /og scan first scans items seen on other players in your logs
  5.13.3: the scan also reads transmog item numbers, so their real item can be shown; clearer /og tmog text
  5.15.0: renamed to OctoGear: folder OctoGear, saved file SavedVariables/OctoGear.lua (OctoGearDB,
          OctoGearChatDB), slash command /og, chat prefix [OctoGear].
          Guild members: after installing OctoGear, DELETE the old OctoPlannerExport folder from Interface/AddOns,
          or both addons run at once. Your old settings and scanned items stay in the old saved file; the new
          addon starts fresh and saves everything again on your next login (open your bank once, run /og scan
          again if you use the item scan).
  5.14.3: a log started during a fight (a world boss already pulled) records the combat start, so the
          site counts that fight as a pull.
  5.14.2: the upload message also names logs that were not uploaded ("Skipped: … log (reason)"), and says
          "Nothing uploaded" when only logs were left out.
  5.14.1: the character data also saves the zone it was saved in (zone, ztype), so OctoGuide never
          uploads gear saved in a battleground.
  5.14: /og status shows the last upload to the OctoGear site; after a /reload or login a finished upload
        ("Upload done" or "Upload failed") is shown once in chat and in the middle of the screen (needs SuperWoW)
  or the raid group (not while dead or a ghost; coming back within 5 minutes cancels it). Then quit
  the game normally through the menu and upload OctoGear.lua: no command needed.
  Gear check (5.12): while a log is on, and only out of combat, the add-on inspects the players
  close to you, one every 2 seconds, and saves their worn gear in the log. Each player is checked
  once a minute, again right after every fight, and again when someone targets a boss before the
  pull. A line is written only when someone's gear changed. Nothing is inspected during a fight.
  5.12.1: it also saves each enchant as the game words it (like Agility +25) and any stone or oil on
  the weapons (like Elemental Sharpening Stone), for you and for the players it checks.
  /og gear           who in your group was checked in this log, and who wasn't close yet.
                      /og gear off | on

  While a log is on (5.13): raid groups with leader and assists, raid marks, and in fights
  the server's threat table of your target (once a second). With Nampower, gear is checked
  again as soon as it changes (out of combat only). /og dll shows if threat answers arrive.

Check your game mods
  /og dll            lists SuperWoW, UnitXP Service Pack 3, Nampower and SuperMacro with their versions,
                      with OK or MISSING next to each. The macros need all four (SuperMacro must be the
                      Turtle WoW version). The same list is saved with every log, so the planner shows who
                      recorded with which versions. It is also shown when you start a log.
  Some SuperWoW versions give positions in the opposite order. The addon works out the order by itself
  when you walk around outdoors for a few seconds, and the planner turns those maps the right way.

From 5.9
  Every fight summary is also written into the parts in the imports folder, so after a crash the
  imports folder alone still has the whole log.
  The whole record is saved as one long text per part. 5.8 saved one text per line, and a full raid
  (Molten Core is about 265,000 lines) went over what the game can load: the file failed to load at the
  next login and the add-on started again from empty. 5.9 rewrites old 5.8 records the new way at login.
  Only your 3 newest logs keep their whole record inside OctoGear.lua, so the file stays small
  and saves quickly. Older logs keep their fight summaries; their whole record stays in the imports folder.
  Remember: the game only writes OctoGear.lua when you /reload, log out or quit normally.
  Do that before you upload it.

Upload
  After logging out, upload  WTF/Account/<ACCOUNT>/SavedVariables/OctoGear.lua
  to the planner, or a zip of your whole WTF folder (it is picked up next to your bag addon file).

Updating from version 1
  Replace the folder and /reload (or relog). A running scan keeps its progress.
  Items scanned with version 1 have no icon yet; /og scan revisits them to add icons.

NEEDED FOR FIGHT LOGS
  SuperWoW, from the official page only: https://github.com/balakethelock/SuperWoW/releases
  Without it the addon still records, but the map on the Fights page has no positions.
