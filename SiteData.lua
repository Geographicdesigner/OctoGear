-- OctoGear site data. Built by ~/octo-logs/tools/build_sitedata.py from the live site, version 1796308267-ebfc. Do not edit.
-- Records are one per line, tab-separated, inside long strings; UI_Data.lua reads them when the window first needs them.
OG_DATA_VERSION = "1796308267-ebfc"
OG_DATA_DATE = 1796308267   -- 03 Dec 2026
OG_DATA = {}
OG_DATA.W = {["cat"] = {["AP"] = 1, ["Strength"] = 2.64, ["Agility"] = 2.76, ["Hit"] = 31.85, ["Crit"] = 30.13, ["Haste"] = 13.6, ["Armor Pen"] = 0.5, ["Stamina"] = 0, ["Armor"] = 0}, ["bear"] = {["Armor"] = 0.33, ["Stamina"] = 2.2, ["Defense"] = 0.46, ["AP"] = 1, ["Strength"] = 2.2, ["Agility"] = 1.57, ["Hit"] = 36.1, ["Crit +"] = 25.8, ["Haste"] = 26.6, ["Dodge"] = 0, ["Armor Pen"] = 0.5}, ["resto"] = {["SpellPower"] = 1, ["Healing"] = 1, ["MP5"] = 1, ["Intellect"] = 0.5, ["Spirit"] = 0.4, ["SpellCrit"] = 8, ["Haste"] = 8, ["Stamina"] = 0}, ["bal"] = {["SpellPower"] = 1, ["SpellDmg"] = 1, ["Nature"] = 0.47, ["Arcane"] = 0.53, ["SpellHit"] = 22.49, ["SpellCrit"] = 17, ["Haste"] = 12.85, ["SpellPen"] = 1.6, ["Intellect"] = 0.3, ["Spirit"] = 0.1, ["MP5"] = 0.2, ["Stamina"] = 0}}
OG_DATA.hc = {["cat"] = {8, 3}, ["bear"] = {8, 3}, ["bal"] = {16, 3}}
OG_DATA.LHIT = {["bal"] = {["k"] = "SpellHit", ["on"] = true}, ["cat"] = {["k"] = "Hit", ["on"] = false}, ["bear"] = {["k"] = "Hit", ["on"] = false}, ["resto"] = {["k"] = "SpellHit", ["on"] = false}}
OG_DATA.PVPHIDE = {"12584", "15196", "15197", "15198", "15199", "15200", "16335", "16341", "16342", "16345", "16437", "16440", "16441", "16442", "16443", "16444", "16446", "16448", "16449", "16450", "16451", "16452", "16453", "16454", "16455", "16456", "16457", "16459", "16462", "16463", "16465", "16466", "16467", "16468", "16471", "16472", "16473", "16474", "16475", "16476", "16477", "16478", "16479", "16480", "16483", "16484", "16486", "16497", "16504", "16532", "16533", "16534", "16535", "16536", "16539", "16540", "16541", "16542", "16543", "16544", "16545", "16548", "16549", "16550", "16551", "16552", "16554", "16555", "16558", "16560", "16561", "16562", "16563", "16564", "16565", "16566", "16567", "16568", "16569", "16571", "16573", "16574", "16577", "16578", "16579", "16580", "17578", "17579", "17580", "17581", "17583", "17584", "17586", "17588", "17590", "17591", "17592", "17593", "17602", "17603", "17604", "17605", "17607", "17608", "17618", "17620", "17622", "17623", "17624", "17625", "18427", "18428", "18429", "18430", "18432", "18434", "18435", "18436", "18437", "18440", "18441", "18442", "18443", "18444", "18445", "18447", "18448", "18449", "18452", "18453", "18454", "18455", "18456", "18457", "18461", "18606", "18607", "18825", "18826", "18827", "18828", "18830", "18831", "18833", "18834", "18835", "18836", "18837", "18838", "18839", "18840", "18841", "18843", "18844", "18845", "18846", "18847", "18848", "18849", "18850", "18851", "18852", "18853", "18854", "18855", "18856", "18857", "18858", "18859", "18860", "18862", "18863", "18864", "18865", "18866", "18867", "18868", "18869", "18871", "18873", "18874", "18876", "18877", "22843", "22852", "22855", "22856", "22857", "22858", "22859", "22860", "22862", "22863", "22864", "22865", "22867", "22868", "22869", "22870", "22872", "22873", "22874", "22875", "22876", "22877", "22878", "22879", "22880", "22881", "22882", "22883", "22884", "22885", "22886", "22887", "23243", "23244", "23251", "23252", "23253", "23254", "23255", "23256", "23257", "23258", "23259", "23260", "23261", "23262", "23263", "23264", "23272", "23273", "23274", "23275", "23276", "23277", "23278", "23279", "23280", "23281", "23282", "23283", "23284", "23285", "23286", "23287", "23288", "23289", "23290", "23291", "23292", "23293", "23294", "23295", "23296", "23297", "23298", "23299", "23300", "23301", "23302", "23303", "23304", "23305", "23306", "23307", "23308", "23309", "23310", "23311", "23312", "23313", "23314", "23315", "23316", "23317", "23318", "23319", "23451", "23452", "23453", "23454", "23455", "23456", "23464", "23465", "23466", "23467", "23468", "23469", "280589", "280590", "280591", "280592", "33542", "33543", "33544", "33545", "33546", "33547", "33554", "33555", "33556", "33557", "33558", "33559", "33560", "33561", "33562", "33563", "33564", "33565", "33572", "33573", "33574", "33575", "33576", "33577", "33578", "33579", "33580", "33581", "33582", "33583", "33764", "33765", "33766", "33767", "33768", "33769", "33776", "33777", "33778", "33779", "33780", "33781", "33782", "33783", "33784", "33785", "33786", "33787", "33794", "33795", "33796", "33797", "33798", "33799", "33800", "33801", "33802", "33803", "33804", "33805"}
OG_DATA.SETRANK = {["pvpr"] = {7, 10}, ["pvpw"] = {12, 13}, ["pvpf3"] = {14, 14}, ["pvpb3"] = {14, 14}, ["pvph3"] = {14, 14}}
OG_DATA.CSBASE = {["Tauren"] = {["Strength"] = 70, ["Agility"] = 55, ["Stamina"] = 72, ["Intellect"] = 95, ["Spirit"] = 112, ["hp"] = 2124, ["mana"] = 2389, ["res"] = {["Nature"] = 10}}, ["NightElf"] = {["Strength"] = 62, ["Agility"] = 65, ["Stamina"] = 69, ["Intellect"] = 100, ["Spirit"] = 110, ["hp"] = 1993, ["mana"] = 2464, ["res"] = {["Nature"] = 10}}}
OG_DATA.MAXRANK = 12
OG_DATA.OPEN = {"bwl", "zg", "mc", "ony", "kara10", "world", "dungeon", "rare", "crafted", "rep", "pvp", "other"}
OG_DATA.LATER = {"wbl", "soon", "aq20", "aq40", "es", "th", "naxx", "kara40"}
OG_DATA.TIER = {["th"] = 1, ["dungeon"] = 1, ["crafted"] = 1, ["rep"] = 1, ["other"] = 1, ["rare"] = 1, ["world"] = 2, ["ony"] = 2, ["mc"] = 2, ["zg"] = 2, ["kara10"] = 2, ["pvp"] = 2, ["bwl"] = 3, ["aq20"] = 4, ["wbl"] = 4, ["soon"] = 4, ["aq40"] = 5, ["es"] = 5, ["naxx"] = 6, ["kara40"] = 6}
OG_DATA.SETFX = {["cat"] = {["t1f"] = {[8] = {["Haste"] = 5}}}}
OG_DATA.HPSM = {["cat"] = 1.4, ["bear"] = 0.8}
OG_DATA.APDPS = 12
OG_DATA.MARKALI = "33147"
OG_DATA.MITK = {["Armor"] = 0.33, ["Stamina"] = 2.2, ["Defense"] = 0.46}
OG_DATA.EST = {[33149] = {["cat"] = 14, ["bear"] = 27}, [19949] = {["cat"] = 30, ["bear"] = 30}, [18853] = {["cat"] = 0, ["bear"] = 0}}
OG_DATA.WBOSS = {"Azuregos", "Cla'ckora", "Concavius", "Dark Reaver of Karazhan", "Emeriss", "Lethon", "Lord Kazzak", "Moo", "Nerubian Overseer", "Ostarius", "Spirit of Azuregos", "Taerar", "Ysondre"}
OG_DATA.parts = {}
OG_DATA.parts.sheet_cat = [[
#S	Head	1
55119	Forgotten Hide Helm	213.38	ok		kara40						Tower of Karazhan	K40	Strength:35|Agility:22|Crit:2|Armor:366|Stamina:22	Strength:35|Agility:22|Crit:2|Armor:366|Stamina:22	
47402	Helmet of the Talon	180.09	ok		kara40						Tower of Karazhan	K40	Strength:21|Agility:27|Crit:1|Armor Pen:40|Armor:209|Stamina:16	Strength:21|Agility:27|Crit:1|Armor Pen:40|Armor:209|Stamina:16	
33314	Eyes of the Sightless	173.9	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:196|Strength:19|Agility:23|Stamina:19|Crit:2	Armor:196|Strength:19|Agility:23|Stamina:19|Crit:2	
33386	Guile of the Ursa	169.89	ok		th						Chieftain Partath	Chieftain Partath	Strength:21|Agility:25|Hit:1|Haste:1|Armor:183|Stamina:26	Strength:21|Agility:25|Hit:1|Haste:1|Armor:183|Stamina:26	
47367	Genesis Helmet	162.3	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:15|Agility:22|Hit:1|Crit:1|Armor:192|Stamina:14	Strength:15|Agility:22|Hit:1|Crit:1|Armor:192|Stamina:14	
47354	Stormrage Helmet	154.02	ok		ony						Onyxia's Lair	Ony	Strength:15|Agility:19|Hit:1|Crit:1|Armor:183|Stamina:25|Defense:7	Strength:15|Agility:19|Hit:1|Crit:1|Armor:183|Stamina:25|Defense:7	
21455	Southwind Helm	153.53	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:21|Agility:24|Hit:1|Armor:164|Stamina:14	Strength:21|Agility:24|Hit:1|Armor:164|Stamina:14	
51788	Visage of the Forgotten	148.37	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	Strength:18|Agility:25|Hit:1|Armor:163|Stamina:22	Strength:18|Agility:25|Hit:1|Armor:163|Stamina:22	
65026	Depthstalker Helm	137.58	ok		crafted						Crafted · Leatherworking	Crafted	Strength:14|Agility:14|Hit:1|Crit:1|Armor:163|Stamina:14	Strength:14|Agility:14|Hit:1|Crit:1|Armor:163|Stamina:14	
61260	Flamescorched Hood	124.93	ok		kara10						Lower Karazhan Halls	K10	Strength:15|Agility:20|Crit:1|Armor:163|Stamina:20|Dodge:1	Strength:15|Agility:20|Crit:1|Armor:163|Stamina:20|Dodge:1	
22718	Blooddrenched Mask	124.4	ok		zg						Zul'Gurub	ZG	Armor:153|Agility:22|Stamina:17|Hit:2	Armor:153|Agility:22|Stamina:17|Hit:2	
47338	Cenarion Helmet	118.93	ok		mc						Molten Core	MC	Strength:19|Agility:14|Crit:1|Armor:163|Stamina:15	Strength:19|Agility:14|Crit:1|Armor:163|Stamina:15	
21614	Wormhide Protector	113.76	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:24|Armor:192|Stamina:26	Strength:18|Agility:24|Armor:192|Stamina:26	
60436	Sightless Leather Hood	108.9	ok		dungeon						Stormwind Vault	Stormwind Vault	Agility:17|Hit:1|Crit:1|Armor:143|Stamina:19	Agility:17|Hit:1|Crit:1|Armor:143|Stamina:19	
19945	Foror's Eyepatch	104.26	ok		zg						Zul'Gurub	ZG	AP:44|Crit:2|Armor:160|Stamina:19	AP:44|Crit:2|Armor:160|Stamina:19	
33530	Combatant's Dragonhide Helmet	103.09	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:158|Strength:13|Agility:14|Stamina:27|Intellect:10|Crit:1	
61060	Thornweave Mask	101.58	ok		dungeon						The Black Morass	The Black Morass	Strength:15|Hit:1|Crit:1|Armor:151|Stamina:15|Dodge:1	Strength:15|Hit:1|Crit:1|Armor:151|Stamina:15|Dodge:1	
82951	X-52 Stealth Ocular Implants	97.93	ok		dungeon						The Black Morass	The Black Morass	Strength:10|Agility:15|Crit:1|Armor:143|Stamina:18	Strength:10|Agility:15|Crit:1|Armor:143|Stamina:18	
21693	Guise of the Devourer	97.32	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:17|Agility:19|Armor:250|Stamina:36|Dodge:1	Strength:17|Agility:19|Armor:250|Stamina:36|Dodge:1	
12587	Eye of Rend	94.58	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:13|Crit:2|Armor:143|Stamina:7	Strength:13|Crit:2|Armor:143|Stamina:7	
13404	Mask of the Unforgiven	93.83	ok		dungeon						Stratholme	Stratholme	Hit:2|Crit:1|Armor:132|Stamina:12	Hit:2|Crit:1|Armor:132|Stamina:12	
83265	Demon Hunter's Blindfold	89.58	ok		rare						Rare spawn · Zareth Terrorblade	Rare spawn	Agility:10|Hit:1|Crit:1|Armor:62|Stamina:6	Agility:10|Hit:1|Crit:1|Armor:62|Stamina:6	
16707	Shadowcraft Cap	89.52	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Strength:13|Agility:20|Armor:141|Stamina:18	Strength:13|Agility:20|Armor:141|Stamina:18	
11925	Ghostshroud	84.12	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:12|Agility:19|Armor:132|Stamina:18	Strength:12|Agility:19|Armor:132|Stamina:18	
33128	Wolfsong's Cowl	80.9	ok		rep						Reputation · Earthen Ring	Earthen Ring	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	
83436	Bloody Gladiator's Headband	80.88	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:16|Agility:14|Armor:219|Stamina:22|Dodge:2	Strength:16|Agility:14|Armor:219|Stamina:22|Dodge:2	
33225	Assassins’ Hood	80.3	ok		pvp	p					Blood Ring	Honor	Armor:147|Stamina:18|Crit:2|AP:20	Armor:147|Stamina:18|Crit:2|AP:20	
55522	Ethereal Helmet	79.7	ok		crafted						Crafted · Leatherworking	Crafted	Armor:172|Agility:18|Stamina:18|AP:30	Armor:172|Agility:18|Stamina:18|AP:30	
11735	Ragefury Eyepatch	76.1	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:6|Crit:2	Strength:6|Crit:2	
83244	Freebooter's Pirate Hat	73.28	ok		rare						World drop (many creatures)	Rare spawn	AP:8|Strength:8|Agility:16|Armor:118|Stamina:8	AP:8|Strength:8|Agility:16|Armor:118|Stamina:8	
47381	Dreamwalker Helmet	71.9	ok		naxx						Naxxramas	Naxx	Armor:265|Stamina:31|Intellect:24|AP:40|Hit:1|Dodge:1|Defense:9	Armor:265|Stamina:31|Intellect:24|AP:40|Hit:1|Dodge:1|Defense:9	
58200	Eyes of the Beholder	67.48	ok		dungeon						Stormwrought Ruins	Stormwrought Ruins	Strength:11|Agility:9|Haste:1|Armor:102|Stamina:11	Strength:11|Agility:9|Haste:1|Armor:102|Stamina:11	
20623	Circlet of Restless Dreams	66.2	ok		wbl						World boss · Emeriss	Emeriss	Armor:183|Agility:24|Stamina:38	Armor:183|Agility:24|Stamina:38	
60612	Mixologist Goggles	64.97	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Agility:12|Hit:1|Armor:116|Stamina:15	Agility:12|Hit:1|Armor:116|Stamina:15	
16983	Molten Helm	63.5	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:156|Agility:23|Stamina:16	Armor:156|Agility:23|Stamina:16	
58099	Dragonmaw Helmet	63.48	ok		dungeon						Dragonmaw Retreat	Dragonmaw Retreat	AP:18|Strength:12|Agility:5	AP:18|Strength:12|Agility:5	
60258	Crown of Corruption	63.28	ok		dungeon						The Crescent Grove	The Crescent Grove	Agility:18|Haste:1|Armor:102|Stamina:5	Agility:18|Haste:1|Armor:102|Stamina:5	
19998	Bloodvine Lens	60.3	ok		rep						Zandalar Tribe	Zandalar Tribe	Armor:147|Stamina:12|Crit:2	Armor:147|Stamina:12|Crit:2	
18698	Tattered Leather Hood	59.45	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Agility:10|Hit:1|Armor:130|Stamina:22	Agility:10|Hit:1|Armor:130|Stamina:22	
18325	Felhide Cap	57.96	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Agility:21|Armor:134|Stamina:14	Agility:21|Armor:134|Stamina:14	
60414	Blademaster's Blindfold	55	ok		dungeon						Stormwind Vault	Stormwind Vault	Armor:147|Agility:9|Stamina:15|Crit:1	Armor:147|Agility:9|Stamina:15|Crit:1	
8345	Wolfshead Helm	28	ok		crafted						Crafted · Leatherworking	Crafted	Armor:109|Spirit:10|AP:28	Armor:109|Spirit:10|AP:28	
14539	Bone Ring Helm	15.84	ok		dungeon						Scholomance · Rattlegore	Scholomance	Armor:141|Strength:6|Stamina:30|Spirit:6	Armor:141|Strength:6|Stamina:30|Spirit:6	
16720	Wildheart Cowl	15.84	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	
22759	Bramblewood Helm	33.12	ok		crafted					3	Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:156|Agility:12|Stamina:15	Armor:156|Agility:12|Stamina:15	
23020	Polar Helmet	49.68	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:196|Agility:18|Stamina:24	Armor:196|Agility:18|Stamina:24	
81223	Chieftain's Ceremonial Headdress	19.32	ok	H	rep					3	Reputation · Thunder Bluff	Thunder Bluff	Armor:155|Agility:7|Stamina:7	Armor:155|Agility:7|Stamina:7	
#R
#S	Neck	1
47407	Choker of the Talon	147.09	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:16|Crit:1|Armor Pen:40	Strength:20|Agility:16|Crit:1|Armor Pen:40	
19377	Prestor's Talisman of Connivery	114.65	ok		bwl						Blackwing Lair	BWL	Agility:30|Hit:1	Agility:30|Hit:1	
18404	Onyxia Tooth Pendant	95.1	ok		ony						Onyxia's Lair	Ony	Agility:12|Hit:1|Crit:1|Stamina:9	Agility:12|Hit:1|Crit:1|Stamina:9	
23053	Stormrage's Talisman of Seething	86.26	ok		naxx						Naxxramas	Naxx	AP:26|Crit:2|Stamina:12	AP:26|Crit:2|Stamina:12	
33329	Dreambark Amulet	84.09	ok		th						Ursol	Ursol	Agility:14|Hit:1|Haste:1|Stamina:15	Agility:14|Hit:1|Haste:1|Stamina:15	
21809	Fury of the Forgotten Swarm	83.1	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:8|Hit:1|Crit:1	Strength:8|Hit:1|Crit:1	
19491	Amulet of the Darkmoon	78.84	ok		rep						Reputation · Darkmoon Faire	Darkmoon Faire	Strength:10|Agility:19|Stamina:10	Strength:10|Agility:19|Stamina:10	
21664	Barbed Choker	74.13	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:44|Crit:1|Stamina:10	AP:44|Crit:1|Stamina:10	
22340	Pendant of Celerity	73.25	ok		dungeon						Upper Blackrock Spire	UBRS	Agility:15|Hit:1	Agility:15|Hit:1	
55097	Choker of Chromatic Power	70.2	ok		kara40						Tower of Karazhan · Anomalus	K40	Strength:13|Agility:13|Stamina:13	Strength:13|Agility:13|Stamina:13	
19856	The Eye of Hakkar	70.13	ok		zg						Zul'Gurub	ZG	AP:40|Crit:1	AP:40|Crit:1	
33341	Pendant of Relentless Assault	69.21	ok		es						Timbermaw Hold	ES	Strength:9|Hit:1|Haste:1|Stamina:9	Strength:9|Hit:1|Haste:1|Stamina:9	
55507	Choker of Terminal Arcanum	68.6	ok		kara40						Tower of Karazhan	K40	Agility:15|Haste:2|Stamina:10	Agility:15|Haste:2|Stamina:10	
83234	Voidclaw Choker	67.09	ok		wbl						World boss · Concavius	Concavius	Strength:14|Crit:1	Strength:14|Crit:1	
55132	Pendant of Purified Demon's Blood	63.7	ok		kara40						Tower of Karazhan	K40	Stamina:27|Defense:11|Hit:2	Stamina:27|Defense:11|Hit:2	
21700	Pendant of the Qiraji Guardian	62	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:12|Agility:11|Stamina:17|Defense:6	Strength:12|Agility:11|Stamina:17|Defense:6	
22659	Medallion of the Dawn	60.13	ok		naxx						Reputation · Argent Dawn	Naxx	AP:30|Crit:1|Stamina:12	AP:30|Crit:1|Stamina:12	
22150	Beads of Ogre Might	55.85	ok		dungeon						Lower Blackrock Spire	LBRS	AP:24|Hit:1|Stamina:7	AP:24|Hit:1|Stamina:7	
83484	Desert Wind Talisman	54.8	check		wbl						World boss · Ostarius	Ostarius	Agility:10|Haste:2|Stamina:15	Agility:10|Haste:2|Stamina:15	
61029	Crocolisk Tooth Necklace	50.4	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	AP:24|Strength:10	AP:24|Strength:10	
20622	Dragonheart Necklace	50.4	ok		wbl						World boss · Emeriss	Emeriss	AP:24|Strength:10|Stamina:21	AP:24|Strength:10|Stamina:21	
23023	Sadist's Collar	50.13	ok		naxx						Naxxramas	Naxx	AP:20|Crit:1|Stamina:24	AP:20|Crit:1|Stamina:24	
58234	Pendant of Ember Blood	49.64	ok		dungeon						Dragonmaw Retreat	Dragonmaw Retreat	AP:20|Strength:6|Agility:5	AP:20|Strength:6|Agility:5	
33213	Teeth Adorned Necklace	48.6	ok		pvp	p					Blood Ring	Honor	Armor:50|Strength:9|Agility:9|Stamina:11	Armor:50|Strength:9|Agility:9|Stamina:11	
17782	Talisman of Binding Shard	48.12	ok		mc						Molten Core	MC	Strength:13|Agility:5|Stamina:8	Strength:13|Agility:8|Stamina:8	
33271	Pendant of the Bountiful	45.3	ok		th						Timbermaw Hold	Timbermaw Hold	Strength:12|Stamina:10|Haste:1	Strength:12|Stamina:10|Haste:1	
18205	Eskhandar's Collar	45.13	ok		ony						Onyxia's Lair	Ony	Crit:1|Armor Pen:30|Stamina:17|Dodge:1	Crit:1|Armor Pen:30|Stamina:17|Dodge:1	
19534	Scout's Medallion	44.2	ok	H	pvp	p					Warsong Gulch	Honor	Agility:16|Stamina:12	Agility:16|Stamina:12	
19538	Sentinel's Medallion	44.16	pvp		pvp	p	Battle Healer's / Outrider's equivalent (Warsong)		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Agility:16|Stamina:12	Agility:16|Stamina:12	
61012	Shard of Eternity	43.2	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:8|Agility:8|Armor:30|Stamina:8|Defense:5	Strength:8|Agility:8|Armor:30|Stamina:8|Defense:5	
21505	Choker of the Shifting Sands	42	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:42|Stamina:16	AP:42|Stamina:16	
18381	Evil Eye Pendant	41.4	ok		dungeon						Dire Maul (West) · Immol'thar	Dire Maul (West)	Agility:15|Defense:7	Agility:15|Defense:7	
19383	Master Dragonslayer's Medallion	38.6	ok		bwl						Blackwing Lair	BWL	Agility:14|Stamina:24|Defense:7	Agility:14|Stamina:24|Defense:7	
21506	Pendant of the Shifting Sands	37	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:14|Stamina:21|Defense:4	Strength:14|Stamina:21|Defense:4	
81374	Trickster's Necklace	35.9	ok		rare						Rare spawn · Xalvic Blackclaw	Rare spawn	Agility:13|Intellect:13|SpellPower:8	Agility:13|Intellect:13|SpellPower:8	
17111	Blazefury Medallion	35.88	ok		world						Lord Kazzak	Lord Kazzak	Agility:13	Agility:13	
13177	Talisman of Evasion	35.88	ok		dungeon						Lower Blackrock Spire · Voone	LBRS	Agility:13|Dodge:1	Agility:13|Dodge:1	
83233	Charm of Dark Domination	33.1	ok		wbl						World boss · Concavius	Concavius	Agility:12|Intellect:12|SpellPower:11	Agility:12|Intellect:12|SpellPower:11	
56090	Spellweaver Pendant	32.4	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:6|Agility:6|Stamina:5|Intellect:6	Strength:6|Agility:6|Stamina:5|Intellect:6	
11933	Imperial Jewel	32	ok		dungeon						Blackrock Depths	Blackrock Depths	Stamina:7|AP:32	Stamina:7|AP:32	
22732	Mark of C'Thun	31.9	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:24|Defense:10|Dodge:1|Hit:1	Stamina:24|Defense:10|Dodge:1|Hit:1	
61522	Choker of the Emerald Lord	31.9	ok		es						Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Hit:1|SpellHit:1|SpellPower:28	Hit:1|SpellHit:1|SpellPower:28	
12929	Emberfury Talisman	30.1	ok		dungeon						Upper Blackrock Spire · Pyroguard Emberseer	UBRS	Stamina:8|Spirit:5|Crit:1	Stamina:8|Spirit:5|Crit:1	
17044	Will of the Martyr	30	ok		dungeon						Stratholme	Stratholme	AP:30|Stamina:10	AP:30|Stamina:10	
61662	Stillward Amulet	29.8	ok		dungeon						Razorfen Downs	Razorfen Downs	Strength:3|Agility:3|Haste:1	Strength:3|Agility:3|Haste:1	
35006	Battlecharger's Insignia	26.4	ok		pvp	pT			2,500 honor		Hall of Legends · Akogg Tuskblood · 2500 Honor Points	Honor		Strength:10|Stamina:23	
11755	Verek's Collar	15.84	ok		dungeon						Blackrock Depths · Verek	Blackrock Depths	Strength:6|Stamina:7|Dodge:1	Strength:6|Stamina:7|Dodge:1	
13091	Medallion of Grand Marshal Morris	0	ok		rare						World drop	Rare spawn	Stamina:7|Defense:10	Stamina:7|Defense:10	
17065	Medallion of Steadfast Might	23.76	ok		mc					4	Molten Core · Magmadar	MC	Strength:9|Stamina:13|Dodge:1|Defense:8	Strength:9|Stamina:13|Dodge:1|Defense:8	
17109	Choker of Enlightenment	13.6	ok		mc					4	Molten Core · Lucifron	MC	Stamina:9|Intellect:10|Spirit:10|SpellPower:16|Haste:1	Stamina:9|Intellect:10|Spirit:10|SpellPower:16|Haste:1	
19095	Frostwolf Legionnaire's Pendant	18	ok	H	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:15|AP:18	Stamina:15|AP:18	
19097	Stormpike Soldier's Pendant	18	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:15|AP:18	Stamina:15|AP:18	
19876	Soul Corrupter's Necklace	13.6	ok		zg					4	Zul'Gurub · Hakkar	ZG	Stamina:5|Intellect:13|Spirit:8|SpellHit:1|Haste:1	Stamina:5|Intellect:13|Spirit:8|SpellHit:1|Haste:1	
20695	Abyssal War Beads	20	ok		rare					3	World drop	Rare spawn	Stamina:15|AP:20	Stamina:15|AP:20	
21702	Amulet of Foul Warding	24	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Stamina:12|AP:24	Stamina:12|AP:24	
33143	Draenethyst Necklace	27	ok		rep					3	Reputation · Draenei Exiles	Draenei Exiles	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	
33302	Forlorn Hope	27.2	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Stamina:8|Intellect:8|Spirit:2|Haste:2	Stamina:8|Intellect:8|Spirit:2|Haste:2	
42195	Ceremonial Furbolg Pendant	22.08	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Agility:8|Stamina:18|Defense:8	Agility:8|Stamina:18|Defense:8	
56072	Pendant of Instability	27.2	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Haste:2	Haste:2	
13212	Halycon's Spiked Collar	0	ok		dungeon					3	Lower Blackrock Spire	LBRS	Stamina:7	Stamina:7	
#R
#S	Shoulders	1
47403	Shoulderpads of the Talon	182.62	ok		kara40						Tower of Karazhan	K40	Strength:21|Agility:23|Hit:2|Armor:194|Stamina:20	Strength:21|Agility:23|Hit:2|Armor:194|Stamina:20	
33301	Spaulders of Unresolved Regrets	177.65	ok		th						Ursol	Ursol	Strength:27|Agility:27|Hit:1|Armor:181	Strength:27|Agility:27|Hit:1|Armor:181	
21665	Mantle of Wicked Revenge	125.04	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:16|Agility:30|Armor:170|Stamina:14	Strength:16|Agility:30|Armor:170|Stamina:14	
47368	Genesis Shoulderpads	119.2	ok		aq40						Temple of Ahn'Qiraj · Viscidus	AQ40	Strength:17|Agility:22|Haste:1|Armor:172|Stamina:19	Strength:17|Agility:22|Haste:1|Armor:172|Stamina:19	
33387	Burden of the Ursa	116.04	ok		th						Selenaxx Foulheart	Selenaxx Foulheart	Strength:22|Agility:21|Armor Pen:35|Armor:169|Stamina:23	Strength:22|Agility:21|Armor Pen:35|Armor:169|Stamina:23	
47339	Cenarion Shoulderpads	112.97	ok		mc						Molten Core	MC	Strength:14|Agility:16|Hit:1|Armor:150	Strength:14|Agility:16|Hit:1|Armor:150	
83435	Bloody Gladiator's Shoulders	107.45	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:14|Agility:14|Hit:1|Armor:208|Stamina:20	Strength:14|Agility:14|Hit:1|Armor:208|Stamina:20	
20689	Abyssal Leather Shoulders	102.05	ok		rep						Abyssal Council	Abyssal Council	Strength:13|Agility:13|Hit:1|Armor:141|Stamina:13	Strength:13|Agility:13|Hit:1|Armor:141|Stamina:13	
47382	Dreamwalker Shoulderpads	99.84	ok		naxx						Naxxramas	Naxx	Strength:19|Agility:18|Armor:290|Stamina:19|Defense:7|Dodge:1	Strength:19|Agility:18|Armor:290|Stamina:19|Defense:7|Dodge:1	
21474	Chitinous Shoulderguards	98.04	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:11|Agility:25|Armor:151|Stamina:7	Strength:11|Agility:25|Armor:151|Stamina:7	
47355	Stormrage Shoulderpads	89	ok		bwl						Blackwing Lair	BWL	Armor:270|Strength:17|Agility:16|Stamina:21|Defense:5	Armor:270|Strength:17|Agility:16|Stamina:21|Defense:5	
15058	Stormshroud Shoulders	88.98	ok		crafted						Crafted · Leatherworking	Crafted	AP:27|Hit:1|Crit:1|Armor:126|Stamina:12	AP:27|Hit:1|Crit:1|Armor:126|Stamina:12	
12927	Truestrike Shoulders	87.7	ok		dungeon						Upper Blackrock Spire · Emberseer	UBRS	Armor:129|Hit:2|AP:24	Armor:129|Hit:2|AP:24	
19389	Taut Dragonhide Shoulderpads	87.4	ok		bwl						Blackwing Lair	BWL	AP:46|Agility:15|Armor:170|Stamina:28	AP:46|Agility:15|Armor:170|Stamina:28	
15058	Stormshroud Shoulders	76.98	ok		crafted						Crafted · Leatherworking	Crafted	AP:15|Hit:1|Crit:1|Armor:126|Stamina:12	AP:27|Hit:1|Crit:1|Armor:126|Stamina:12	
22241	Dark Warder's Pauldrons	75.96	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:11|Agility:17|Armor:122|Stamina:7	Strength:11|Agility:17|Armor:122|Stamina:7	
33279	Pauldrons of Sinister Intent	75.6	ok		th						Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Strength:14|Agility:14	Strength:14|Agility:14	
33224	Subterfuge Epaulets	73.3	ok		pvp	p					Blood Ring	Honor	Armor:136|Agility:15|Stamina:17|Hit:1	Armor:136|Agility:15|Stamina:17|Hit:1	
19689	Blood Tiger Shoulders	70.2	ok		crafted						Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Strength:13|Agility:13|Armor:136|Stamina:13	Strength:13|Agility:12|Armor:136|Stamina:13	
18374	Flamescarred Shoulders	64.8	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Strength:12|Agility:12|Armor:131|Stamina:11	Strength:12|Agility:12|Armor:131|Stamina:11	
61586	Explorer's Shoulders	64.7	ok		rare						Rare Mobs	Rare spawn	Armor:111|Strength:13|Agility:11	Armor:111|Strength:13|Agility:11	
13358	Wyrmtongue Shoulders	63.48	ok		dungeon						Stratholme	Stratholme	Agility:23|Armor:132|Stamina:10	Agility:23|Armor:132|Stamina:10	
33531	Combatant's Dragonhide Epaulets	62.16	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:146|Strength:11|Agility:12|Stamina:23|Intellect:8	
13116	Spaulders of the Unseen	60.72	ok		rare						World drop	Rare spawn	Agility:22|Armor:129|Stamina:7	Agility:22|Armor:129|Stamina:7	
16708	Shadowcraft Spaulders	60.72	ok		dungeon						Stratholme	Stratholme	Agility:22|Armor:127|Stamina:9	Agility:22|Armor:127|Stamina:9	
20059	Highlander's Leather Shoulders	56.8	ok	A	rep						Reputation · The League of Arathor	The League of Arathor	Armor:219|Agility:9|Stamina:20|AP:32	Armor:219|Agility:9|Stamina:20|AP:32	
20194	Defiler's Leather Shoulders	56.8	ok		rep						Reputation · The League of Arathor	The League of Arathor	Armor:219|Agility:9|Stamina:20|AP:32	Armor:219|Agility:9|Stamina:20|AP:32	
14503	Death's Clutch	54	ok		dungeon						Scholomance · Ras Frostwhisper	Scholomance	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	
61356	Dreamhide Mantle	52.8	ok		crafted						Crafted · Leatherworking (pattern: Emerald Sanctum)	Crafted	Armor:148|Strength:20|Stamina:12|Intellect:9|Dodge:2	Armor:148|Strength:20|Stamina:12|Intellect:9|Dodge:2	
61045	Nexus Shoulderpads	46.9	ok		dungeon						The Black Morass	The Black Morass	Armor:174|Agility:17|Stamina:17	Armor:174|Agility:17|Stamina:17	
11685	Splinthide Shoulders	29.04	ok		dungeon					3	Blackrock Depths · Eviscerator	Blackrock Depths	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	
13257	Demonic Runed Spaulders	31.68	ok		dungeon					3	Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:126|Strength:12|Stamina:12|Intellect:14	Armor:126|Strength:12|Stamina:12|Intellect:14	
18699	Icy Tomb Spaulders	30.36	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:122|Agility:11|Stamina:11	Armor:122|Agility:11|Stamina:11	
20633	Unnatural Leather Spaulders	22	ok		wbl					4	World boss · Taerar	Taerar	Armor:169|Stamina:20|Spirit:10|AP:22	Armor:169|Stamina:20|Spirit:10|AP:22	
33368	Hydracoil Spaulders	13.6	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:131|Intellect:8|Haste:1	Armor:131|Intellect:8|Haste:1	
50193	Gravewalker Pauldrons	27.6	ok		dungeon					3	Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	
55523	Ethereal Shoulder Pads	31.85	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:159|Stamina:24|Hit:1	Armor:159|Stamina:24|Hit:1	
81167	Chieftain's Ceremonial Mantle	15.84	ok	H	rep					3	Reputation · Thunder Bluff	Thunder Bluff	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	
81361	Dampener's Pauldrons	11.04	ok		rare					3	Rare spawn · Tarangos	Rare spawn	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	
47397	Mantle of the Talon	13.6	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	
#R
#S	Cloak	1
55515	Felforged Nathrezan Veil	151.49	ok		kara40						Tower of Karazhan	K40	Strength:15|Agility:29|Hit:1|Armor:74|Stamina:15	Strength:15|Agility:29|Hit:1|Armor:74|Stamina:15	
21701	Cloak of Concentrated Hatred	105.05	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:11|Agility:16|Hit:1|Armor:56|Stamina:15	Strength:11|Agility:16|Hit:1|Armor:56|Stamina:15	
21710	Cloak of the Fallen God	100.8	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:11|Agility:26|Armor:66|Stamina:15	Strength:11|Agility:26|Armor:66|Stamina:15	
83486	Sandstalker's Shroud	96.79	check		wbl						World boss · Ostarius	Ostarius	Agility:19|Hit:1|Armor Pen:25|Armor:57|Stamina:12	Agility:19|Hit:1|Armor Pen:25|Armor:57|Stamina:12	
21409	Cloak of Unending Life	94.61	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:16|Strength:10|Agility:8|Crit:1|Armor:52|Stamina:10	AP:16|Strength:10|Agility:8|Crit:1|Armor:52|Stamina:10	
61249	Pelt of the Great Howler	89.93	ok		kara10						Lower Karazhan Halls	K10	Strength:22|Hit:1|Armor:51	Strength:22|Hit:1|Armor:51	
61010	Wing of the Time-Lord	88	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:11|Agility:11|Haste:1|Armor:50|Stamina:8	Strength:11|Agility:11|Haste:1|Armor:50|Stamina:8	
19436	Cloak of Draconic Might	86.4	ok		bwl						Blackwing Lair	BWL	Strength:16|Agility:16|Armor:54|Stamina:4	Strength:16|Agility:16|Armor:54|Stamina:4	
17102	Cloak of the Shrouded Mists	85.36	ok		mc						Molten Core	MC	Agility:26|Haste:1|Armor:57|Stamina:12	Agility:26|Haste:1|Armor:57|Stamina:12	
51733	Shadow-Weaver's Cape	83.12	ok		wbl						World boss · Nerubian Overseer	Nerubian Overseer	AP:50|Agility:12	AP:50|Agility:12	
20691	Windshear Cape	81.4	ok		rep						Event · Abyssal Council	Abyssal Council	Strength:10|Agility:15|Haste:1|Armor:53|Stamina:14	Strength:10|Agility:15|Haste:1|Armor:53|Stamina:14	
23045	Shroud of Dominion	80.13	ok		naxx						Naxxramas	Naxx	AP:50|Crit:1|Armor:68|Stamina:11	AP:50|Crit:1|Armor:68|Stamina:11	
51734	Shawl of Haunted Memories	76.4	ok		wbl						World boss · Nerubian Overseer	Nerubian Overseer	AP:40|Strength:10|Armor Pen:20|Armor:53|Stamina:12	AP:40|Strength:10|Armor Pen:20|Armor:53|Stamina:12	
55095	Cloak of the Bloody Ravager	74.72	ok		kara40						Tower of Karazhan · Anomalus	K40	Strength:18|Haste:2|Armor:66|Stamina:14	Strength:18|Haste:2|Armor:66|Stamina:14	
21187	Earthweave Cloak	73.25	ok		rep						Reputation · Cenarion Circle	Cenarion Circle	Agility:15|Hit:1	Agility:15|Hit:1	
18541	Puissant Cape	71.85	ok		world						Azuregos	Azuregos	AP:40|Hit:1|Armor:54|Stamina:12	AP:40|Hit:1|Armor:54|Stamina:12	
33265	Drape of Bestial Ferocity	70.2	ok		th						Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Strength:13|Agility:13	Strength:13|Agility:13	
58258	Royal Guard Chain Cloak	68.16	ok		rep						Reputation · Shen'dralar	Shen'dralar	AP:24|Agility:16|Armor:47|Stamina:9	AP:24|Agility:16|Armor:47|Stamina:9	
19907	Zulian Tigerhide Cloak	67.7	ok		zg						Zul'Gurub	ZG	Armor:48|Agility:13|Stamina:10|Hit:1	Armor:48|Agility:13|Stamina:10|Hit:1	
60488	Drape of the Herd	66.53	check		wbl						Moo	Moo	AP:10|Strength:10|Crit:1	AP:10|Strength:10|Crit:1	
61210	Veil of Nightmare	62.13	ok		es						Emerald Sanctum	ES	AP:32|Crit:1|Armor:57|Stamina:12	AP:32|Crit:1|Armor:57|Stamina:12	
21621	Cloak of the Golden Hive	61.92	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:13|Agility:10|Armor:59|Stamina:19|Defense:6	Strength:13|Agility:10|Armor:59|Stamina:19|Defense:6	
23030	Cloak of the Scourge	61.85	ok		naxx						Naxxramas	Naxx	AP:30|Hit:1|Armor:63|Stamina:23	AP:30|Hit:1|Armor:63|Stamina:23	
13340	Cape of the Black Baron	61.4	ok		dungeon						Stratholme	Stratholme	AP:20|Agility:15|Armor:45	AP:20|Agility:15|Armor:45	
20073	Cloak of the Honor Guard	58.84	ok	A	pvp						Reputation · The League of Arathor	Honor	AP:34|Agility:9|Armor:50|Stamina:13	AP:34|Agility:9|Armor:50|Stamina:13	
20068	Deathguard's Cloak	58.8	ok	H	rep						Reputation · The League of Arathor	The League of Arathor	Armor:55|Agility:9|Stamina:13|AP:34	Armor:55|Agility:9|Stamina:13|AP:34	
11626	Blackveil Cape	54.48	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:6|Agility:14|Armor:38	Strength:6|Agility:14|Armor:38	
23127	Cloak of Revanchion	54	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Armor:45|Strength:10|Agility:10|Stamina:11	Armor:45|Strength:10|Agility:10|Stamina:11	
51731	Venom Covered Cloak	54	ok		wbl						World boss · Nerubian Overseer	Nerubian Overseer	Armor:167|Strength:10|Agility:10|Stamina:20	Armor:167|Strength:10|Agility:10|Stamina:20	
55040	Skyfall Mantle	52.24	ok	A	kara40						Reputation · Wildhammer Clan	K40	Agility:14|Haste:1|Armor:54|Stamina:14	Agility:14|Haste:1|Armor:54|Stamina:14	
19398	Cloak of Firemaw	50	ok		bwl						Blackwing Lair	BWL	AP:50|Armor:58|Stamina:14	AP:50|Armor:58|Stamina:14	
80506	Quel'dorei Hero's Cloak	48.6	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:9|Agility:9|Armor:45|Stamina:9	Strength:9|Agility:9|Armor:45|Stamina:9	
80606	Revantusk Hero's Cloak	48.6	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:45|Strength:9|Agility:9|Stamina:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Stamina:9|Intellect:9|SpellPower:12	
22269	Shadow Prowler's Cloak	46.92	ok		dungeon						Upper Blackrock Spire	UBRS	Agility:17|Armor:45|Stamina:7	Agility:17|Armor:45|Stamina:7	
18511	Shifting Cloak	46.92	ok		dungeon						Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:48|Agility:17|Stamina:8|Dodge:1	Armor:48|Agility:17|Stamina:8|Dodge:1	
22337	Shroud of Domination	44.88	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:17|Armor:45|Stamina:7	Strength:17|Armor:45|Stamina:7	
12552	Blisterbane Wrap	41.4	ok		dungeon						Blackrock Depths	Blackrock Depths	Agility:15	Agility:15	
13122	Dark Phantom Cape	41.4	ok		rare						World drop	Rare spawn	Agility:15|Armor:39	Agility:15|Armor:39	
13397	Stoneskin Gargoyle Cape	40.56	ok		dungeon						Stratholme	Stratholme	Strength:7|Agility:8|Armor:43|Stamina:14	Strength:7|Agility:8|Armor:43|Stamina:14	
33306	Cloak of Unwavering Will	40	ok		th						Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:63|Stamina:15|AP:40|SpellPower:23	Armor:63|Stamina:15|AP:40|SpellPower:23	
18328	Shadewood Cloak	34.3	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Armor:42|Strength:13|Stamina:7	Armor:42|Strength:13|Stamina:7	
22938	Cryptfiend Silk Cloak	31.9	ok		naxx						Naxxramas	Naxx	Armor:203|Stamina:14|Defense:7|Dodge:1|Hit:1	Armor:203|Stamina:14|Defense:7|Dodge:1|Hit:1	
55274	Chain-Cloak of the Rookguard	31.9	ok		kara40						Tower of Karazhan · King (Chess fight)	K40	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	
21456	Sandstorm Cloak	31.7	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Armor:135|Strength:12|Stamina:12|Dodge:1|Defense:6	Armor:135|Strength:12|Stamina:12|Dodge:1|Defense:6	
18689	Phantasmal Cloak	31.68	ok		dungeon						Scholomance · Jandice Barov	Scholomance	Armor:114|Strength:12|Stamina:11	Armor:114|Strength:12|Stamina:11	
18204	Eskhandar's Pelt	30.1	ok		world						Lord Kazzak	Lord Kazzak	Armor:51|Stamina:20|Crit:1	Armor:51|Stamina:20|Crit:1	
12551	Stoneshield Cloak	0	ok		dungeon						Blackrock Depths · Trash	Blackrock Depths	Armor:190|Stamina:6	Armor:190|Stamina:6	
11930	The Emperor's New Cape	0	ok		dungeon						Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Armor:43|Stamina:16	Armor:43|Stamina:16	
13203	Armswake Cloak	16	ok		dungeon					3	Lower Blackrock Spire · Ghok Bashguud	LBRS	Armor:43|Stamina:15|AP:16	Armor:43|Stamina:15|AP:16	
17107	Dragon's Blood Cape	23.76	ok		mc					4	Molten Core · Ragnaros	MC	Armor:116|Strength:9|Stamina:22|Defense:5	Armor:116|Strength:9|Stamina:22|Defense:5	
18734	Pale Moon Cloak	21.12	ok		dungeon					3	Stratholme · Maleki the Pallid	Stratholme	Armor:44|Strength:8|Stamina:12	Armor:44|Strength:8|Stamina:12	
18811	Fireproof Cloak	13.6	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	
19083	Frostwolf Legionnaire's Cloak	24	ok	H	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Armor:43|Stamina:11|AP:24	Armor:43|Stamina:11|AP:24	
19084	Stormpike Soldier's Cloak	24	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Armor:43|Stamina:11|AP:24	Armor:43|Stamina:11|AP:24	
22712	Might of the Tribe	28	ok		zg					3	Zul'Gurub · High Priestess Jeklik	ZG	Armor:48|Stamina:18|AP:28	Armor:48|Stamina:18|AP:28	
33270	Slumberweave Cloak	13.6	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	
55084	Torn Wings of Midnight	13.6	ok		kara40					4	Tower of Karazhan · Keeper Gnarlmoon	K40	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	
55118	Kum'isha's Tattered Drape	13.6	ok		kara40					4	Tower of Karazhan · Sanv Tas'dal	K40	Armor:70|Stamina:10|Intellect:12|SpellPower:30|SpellHit:1|Haste:1	Armor:70|Stamina:10|Intellect:12|SpellPower:30|SpellHit:1|Haste:1	
60487	Cloak of the Moo Lord	10	ok		wbl					4	World boss · Moo	Moo	Armor:50|Stamina:10|AP:10	Armor:50|Stamina:10|AP:10	
60804	Shade of Reminisce	27.6	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Agility:10|Dodge:1	Agility:10|Dodge:1	
81122	Bloodfallen Cloak	16	ok		dungeon					3	Stratholme · Malor the Zealous	Stratholme	Armor:43|Stamina:10|Intellect:6|Healing:11|AP:16	Armor:43|Stamina:10|Intellect:6|Healing:11|AP:16	
81373	Shawl of the Satyr	19.32	ok		rare					3	Rare spawn · Xalvic Blackclaw	Rare spawn	Armor:41|Agility:7|Stamina:8|Intellect:8	Armor:41|Agility:7|Stamina:8|Intellect:8	
3475	Cloak of Flames	0	ok		rare					4	World drop	Rare spawn	Armor:50	Armor:50	
33215	Drape of Perseverance	12	ok		pvp					3	PvP · Blood Ring	Honor	Armor:97|Stamina:12|AP:12|SpellPower:7	Armor:97|Stamina:12|AP:12|SpellPower:7	
#R
#S	Chest	1
55513	Tunic of Demonic Deception	281.53	ok		kara40						Tower of Karazhan	K40	Strength:22|Agility:34|Hit:1|Crit:2|Armor Pen:75|Armor:271|Stamina:21	Strength:22|Agility:34|Hit:1|Crit:2|Armor Pen:75|Armor:271|Stamina:21	
55079	Ravenkeeper's Frenzied Embrace	204.2	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:45|Haste:2|Armor:253	Strength:20|Agility:45|Haste:2|Armor:253	
33388	Embrace of the Ursa	186.06	ok		th						Ursol	Ursol	Strength:24|Agility:22|Hit:1|Crit:1	Strength:24|Agility:22|Hit:1|Crit:1	
21680	Vest of Swift Execution	168.6	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:21|Agility:41|Armor:229|Stamina:20	Strength:21|Agility:41|Armor:229|Stamina:20	
47404	Raiments of the Talon	165.16	ok		kara40						Tower of Karazhan	K40	Strength:25|Agility:31|Haste:1|Armor:271|Stamina:24	Strength:25|Agility:31|Haste:1|Armor:271|Stamina:24	
47369	Genesis Raiments	158.74	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:27|Crit:2|Haste:2|Armor:253|Stamina:22	Strength:27|Crit:2|Haste:2|Armor:253|Stamina:22	
23226	Ghoul Skin Tunic	150.02	ok		naxx						Naxxramas	Naxx	Strength:34|Crit:2|Armor:369|Stamina:22	Strength:34|Crit:2|Armor:369|Stamina:22	
33241	Bramblehide Breastplate	141.14	ok		th						Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Strength:16|Agility:14|Crit:2	Strength:16|Agility:14|Crit:2	
47383	Dreamwalker Raiments	139.73	ok		naxx						Naxxramas	Naxx	Strength:21|Agility:19|Hit:1|Armor:380|Stamina:25|Defense:10	Strength:21|Agility:19|Hit:1|Armor:380|Stamina:25|Defense:10	
60390	Jacket of the Scarlet Admiral	136.21	ok		rare						Rare spawn · Admiral Barean Westwind	Rare spawn	Strength:13|Agility:26|Crit:1|Armor:195|Stamina:19	Strength:13|Agility:26|Crit:1|Armor:195|Stamina:19	
47340	Cenarion Raiments	126.29	ok		mc						Molten Core	MC	AP:42|Agility:19|Hit:1|Armor:200|Stamina:15	AP:42|Agility:19|Hit:1|Armor:200|Stamina:15	
19685	Primal Batskin Jerkin	120.17	ok		crafted						Zandalar Tribe	Crafted	Agility:32|Hit:1|Armor:181|Stamina:6	Agility:32|Hit:1|Armor:181|Stamina:6	
50427	Time-blackened Chestpiece	115.1	ok		dungeon						The Black Morass	The Black Morass	AP:20|Agility:12|Hit:1|Crit:1|Armor:205|Stamina:22	AP:20|Agility:12|Hit:1|Crit:1|Armor:205|Stamina:22	
83434	Bloody Gladiator's Tunic	114.26	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:10|Crit:2|Armor:246|Stamina:22	Strength:10|Agility:10|Crit:2|Armor:246|Stamina:22	
60910	Centaur Battle Harness	113.09	ok		dungeon						Magram Clan Centaur	Magram Clan Centaur	AP:12|Strength:5|Agility:16|Crit:1|Haste:1|Armor:173	AP:12|Strength:5|Agility:16|Crit:1|Haste:1|Armor:173	
47356	Stormrage Raiments	112.97	ok		bwl						Blackwing Lair	BWL	Strength:14|Agility:16|Hit:1|Armor:300|Stamina:33|Defense:8	Strength:14|Agility:16|Hit:1|Armor:300|Stamina:33|Defense:8	
19405	Malfurion's Blessed Bulwark	105.6	ok		crafted						Blackwing Lair	Crafted	Strength:40|Armor:395|Stamina:25	Strength:40|Armor:395|Stamina:25	
14637	Cadaverous Armor	103.2	ok		dungeon						Scholomance	Scholomance	AP:60|Strength:8|Agility:8|Armor:172	AP:60|Strength:8|Agility:8|Armor:172	
33532	Combatant's Dragonhide Hauberk	102.85	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:196|Strength:15|Agility:12|Stamina:25|Intellect:8|Crit:1	
80517	Quel'dorei Assassin's Tunic	99.1	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:181|Agility:25|Stamina:10|Crit:1	Armor:181|Agility:25|Stamina:10|Crit:1	
80617	Revantusk Stalker's Tunic	99.1	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:181|Agility:25|Stamina:10|Crit:1	Armor:181|Agility:25|Stamina:10|Crit:1	
21467	Thick Silithid Chestguard	97.56	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:15|Agility:21|Armor:258|Stamina:30	Strength:15|Agility:21|Armor:258|Stamina:30	
19688	Blood Tiger Breastplate	89.04	ok		crafted						Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Strength:17|Agility:16|Armor:181|Stamina:17	Strength:17|Agility:16|Armor:181|Stamina:17	
13944	Tombstone Breastplate	86.66	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Strength:10|Crit:2	Strength:10|Crit:2	
61543	Miner's Vest	82.93	ok		rare						Rare spawn · Letashaz	Rare spawn	Strength:20|Crit:1|Armor:163|Stamina:10	Strength:20|Crit:1|Armor:163|Stamina:10	
12793	Mixologist's Tunic	77.88	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:18|Agility:11|Armor:158|Stamina:18	Strength:18|Agility:11|Armor:158|Stamina:18	
65024	Earthguard Tunic	75.29	ok		crafted						Crafted · Leatherworking	Crafted	Strength:6|Agility:10|Hit:1|Armor:275|Stamina:25|Dodge:2	Strength:6|Agility:10|Hit:1|Armor:275|Stamina:25|Dodge:2	
80773	Damien's Sorrow	74.13	ok		dungeon						Stormwind Vault	Stormwind Vault	AP:44|Crit:1	AP:44|Crit:1	
15056	Stormshroud Armor	73.9	ok		crafted						Crafted · Leatherworking	Crafted	Armor:163|Crit:2|Haste:1	Armor:163|Crit:2|Haste:1	
16721	Shadowcraft Tunic	71.76	ok		dungeon						Upper Blackrock Spire · General Drakkisath	UBRS	Agility:26|Armor:176|Stamina:13	Agility:26|Armor:176|Stamina:13	
55524	Ethereal Tunic	71.7	ok		crafted						Crafted · Leatherworking	Crafted	Armor:238|Agility:18|Stamina:23|AP:22	Armor:238|Agility:18|Stamina:23|AP:22	
13378	Songbird Blouse	70.2	ok		dungeon						Stratholme · Hearthsinger Forresten	Stratholme	Strength:13|Agility:13|Armor:165|Stamina:13	Strength:13|Agility:13|Armor:165|Stamina:13	
15085	Wicked Leather Armor	69	ok		dungeon						Scholomance	Scholomance	Agility:25	Agility:25	
12603	Nightbrace Tunic	63.8	ok		dungeon						Upper Blackrock Spire · Solakar	UBRS	Armor:172|Agility:5|Stamina:10|AP:50	Armor:172|Agility:5|Stamina:10|AP:50	
18478	Hyena Hide Jerkin	55.2	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:154|Agility:20|Stamina:13	Armor:154|Agility:20|Stamina:13	
61023	Breastplate of the Wild Hunt	54	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	
15064	Warbear Harness	29.04	ok		crafted					3	Crafted · Leatherworking (pattern: Timbermaw Hold, Felwood)	Crafted	Armor:158|Strength:11|Stamina:27	Armor:158|Strength:11|Stamina:27	
19439	Interlaced Shadow Jerkin	28	ok		bwl					4	Blackwing Lair · Trash Mobs-Blackwing Lair	BWL	Armor:212|Stamina:25|AP:28	Armor:212|Stamina:25|AP:28	
22661	Polar Tunic	49.68	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:234|Agility:18|Stamina:26	Armor:234|Agility:18|Stamina:26	
80758	Carapace of the Spider Queen	46.08	ok		dungeon					3	Lower Blackrock Spire · Mother Smolderweb	LBRS	Armor:172|Strength:7|Agility:10|Stamina:15|Dodge:2	Armor:172|Strength:7|Agility:10|Stamina:15|Dodge:2	
23089	Tunic of Undead Slaying	0	ok		soon					3	Pre 60Sets	Pre 60Sets	Armor:176|Stamina:20	Armor:176|Stamina:20	
#R
#S	Wrists	1
21602	Qiraji Execution Bracers	115.61	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:15|Agility:16|Hit:1|Armor:103|Stamina:14	Strength:15|Agility:16|Hit:1|Armor:103|Stamina:14	
55089	Bands of the Surgebreaker	100.6	ok		kara40						Tower of Karazhan · Incantagos	K40	Armor:211|Agility:20|Stamina:25|Hit:1|Haste:1	Armor:211|Agility:20|Stamina:25|Hit:1|Haste:1	
61212	Sanctum Bark Wraps	94.6	ok		es						Emerald Sanctum · Solnius 1	ES	Strength:15|Agility:15|Haste:1|Armor:96|Stamina:14	Strength:15|Agility:15|Haste:1|Armor:96|Stamina:14	
19587	Forest Stalker's Bracers	86.76	pvp		pvp	p	Outrider's / Warsong equivalent		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Strength:13|Agility:19|Armor:86|Stamina:11	Strength:13|Agility:19|Armor:86|Stamina:11	
47384	Dreamwalker Wristguards	86.52	ok		naxx						Naxxramas · Gluth	Naxx	Strength:15|Agility:17|Armor:140|Stamina:24|Defense:6	Strength:15|Agility:17|Armor:140|Stamina:24|Defense:6	
42193	Timberclaw Bracers	76	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:139|Strength:10|Agility:10|Stamina:14|AP:22	Armor:139|Strength:10|Agility:10|Stamina:14|AP:22	
22668	Bracers of Subterfuge	75.72	ok		naxx						Reputation · Argent Dawn	Naxx	Strength:13|Agility:15|Armor:84|Stamina:12	Strength:13|Agility:15|Armor:84|Stamina:12	
19687	Primal Batskin Bracers	70.49	ok		crafted						Zandalar Tribe	Crafted	Agility:14|Hit:1	Agility:14|Hit:1	
21491	Scaled Bracers of the Gorger	67.8	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:10|Agility:15|Armor:87|Stamina:8	Strength:10|Agility:15|Armor:87|Stamina:8	
47341	Cenarion Wristguards	64.8	ok		mc						Molten Core	MC	Strength:12|Agility:12	Strength:12|Agility:12	
19146	Wristguards of Stability	63.36	ok		mc						Molten Core	MC	Strength:24|Armor:86|Stamina:8	Strength:24|Armor:86|Stamina:8	
20681	Abyssal Leather Bracers	59.4	ok		rep						Abyssal Council	Abyssal Council	Strength:11|Agility:11|Armor:82|Stamina:12	Strength:11|Agility:11|Armor:82|Stamina:12	
33363	Bracelet of the Ravager	59.17	ok		th						Selenaxx Foulheart	Selenaxx Foulheart	Strength:11|Crit:1|Armor:87|Stamina:13	Strength:11|Crit:1|Armor:87|Stamina:13	
61357	Dreamhide Bracers	58.56	ok		crafted						Crafted · Leatherworking	Crafted	Strength:18|Agility:4|Armor:87|Stamina:6	Strength:18|Agility:4|Armor:87|Stamina:6	
51783	Shadowskin Bracers	57.85	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	AP:26|Hit:1|Armor:140|Stamina:16	AP:26|Hit:1|Armor:140|Stamina:16	
61449	Searhide Bracers	56.76	ok		kara10						Lower Karazhan Halls	K10	Strength:10|Agility:11|Armor:106|Stamina:11	Strength:10|Agility:11|Armor:106|Stamina:11	
83263	Cuffs of the Justicar	56.04	ok		rare						Rare spawn · Crusader Larsarius	Rare spawn	Strength:16|Agility:5|Armor:81|Stamina:3	Strength:16|Agility:5|Armor:81|Stamina:3	
13120	Deepfury Bracers	51.96	ok		rare						World drop	Rare spawn	Strength:4|Agility:15|Armor:69|Stamina:4	Strength:4|Agility:15|Armor:69|Stamina:4	
18375	Bracers of the Eclipse	51.6	ok		dungeon						Dire Maul (West)	Dire Maul (West)	AP:24|Agility:10|Armor:76|Stamina:9	AP:24|Agility:10|Armor:76|Stamina:9	
22204	Wristguards of Renown	51.36	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:9|Agility:10|Armor:74|Stamina:10	Strength:9|Agility:10|Armor:74|Stamina:10	
83433	Bloody Gladiator's Bands	48.6	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:9|Agility:9|Armor:122|Stamina:13	Strength:9|Agility:9|Armor:122|Stamina:13	
12966	Blackmist Armguards	45.05	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:5|Hit:1|Armor:77|Stamina:13	Strength:5|Hit:1|Armor:77|Stamina:13	
16710	Shadowcraft Bracers	41.4	ok		dungeon						Stratholme	Stratholme	Agility:15|Armor:71|Stamina:7	Agility:15|Armor:71|Stamina:7	
47357	Stormrage Wristguards	39.6	ok		bwl						Blackwing Lair	BWL	Strength:15|Armor:120|Stamina:21|Defense:6	Strength:15|Armor:120|Stamina:21|Defense:6	
58251	Wristbands of Excellency	38.6	ok		rep						Reputation · Shen'dralar	Shen'dralar	Armor:75|Agility:14|Stamina:8	Armor:75|Agility:14|Stamina:8	
20615	Dragonspur Wraps	36	ok		wbl						World boss · Ysondre	Ysondre	Armor:97|Stamina:18|AP:36	Armor:97|Stamina:18|AP:36	
22663	Polar Bracers	33.1	ok		crafted						Crafted · Leatherworking	Crafted	Armor:102|Agility:12|Stamina:20	Armor:102|Agility:12|Stamina:20	
61565	Crochide Wrists	31.9	ok		dungeon						The Black Morass	The Black Morass	Armor:77|Hit:1	Armor:77|Hit:1	
18700	Malefic Bracers	0	ok		dungeon						Karazhan Crypt · Trash	Karazhan Crypt	Armor:72|Stamina:16	Armor:72|Stamina:16	
16714	Wildheart Bracers	18.48	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Strength:7|Intellect:15	Armor:71|Strength:7|Intellect:15	
21708	Beetle Scaled Wristguards	18	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Armor:95|Stamina:14|Intellect:12|AP:18	Armor:95|Stamina:14|Intellect:12|AP:18	
61188	Inscribed Runic Bracers	24	ok		crafted					4	Crafted · Leatherworking (pattern: Lower Karazhan Halls)	Crafted	Armor:86|Stamina:15|Dodge:1|AP:24	Armor:86|Stamina:15|Dodge:1|AP:24	
23093	Wristwraps of Undead Slaying	0	ok		soon					3	Pre 60Sets	Pre 60Sets	Armor:77|Stamina:10	Armor:77|Stamina:10	
47349	Stormrage Wristbands	13.6	ok		bwl					4	Blackwing Lair	BWL	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	
47375	Dreamwalker Wristbands	13.6	ok		naxx					4	Naxxramas	Naxx	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	
#R
#S	Gloves	1
21672	Gloves of Enforcement	160.97	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:28|Agility:20|Hit:1|Armor:140|Stamina:6	Strength:28|Agility:20|Hit:1|Armor:140|Stamina:6	
55125	Handwraps of Dead Winds	143.68	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:28|Haste:1|Armor:164|Stamina:17	Strength:20|Agility:28|Haste:1|Armor:164|Stamina:17	
47342	Cenarion Handguards	132.97	ok		mc						Molten Core	MC	Strength:17|Agility:21|Crit:1|Armor:125	Strength:17|Agility:21|Crit:1|Armor:125	
60729	Skulker's Gloves	110.3	ok	A	rep						Reputation · Dalaran	Dalaran	Armor:113|Strength:12|Agility:12|Stamina:10|Hit:1|Haste:1	Armor:113|Strength:12|Agility:12|Stamina:10|Hit:1|Haste:1	
83463	Rotworm Grips	109.25	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Strength:22|Agility:7|Hit:1|Armor:113|Stamina:9	Strength:22|Agility:7|Hit:1|Armor:113|Stamina:9	
47385	Dreamwalker Handwraps	107.76	ok		naxx						Naxxramas	Naxx	Strength:22|Agility:18|Armor:178|Stamina:21|Defense:7|Dodge:1	Strength:22|Agility:18|Armor:178|Stamina:21|Defense:7|Dodge:1	
21605	Gloves of the Hidden Temple	105.48	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:21|Armor:248|Stamina:22	Strength:18|Agility:21|Armor:248|Stamina:22	
47358	Stormrage Handguards	98.29	ok		bwl						Blackwing Lair · Firemaw	BWL	Strength:7|Agility:18|Crit:1|Armor:163|Stamina:15|Defense:6|Dodge:1	Strength:7|Agility:18|Crit:1|Armor:163|Stamina:15|Defense:6|Dodge:1	
61267	Sparkgrasp Gloves	94.93	ok		kara10						Lower Karazhan Halls	K10	Strength:12|Agility:12|Crit:1|Armor:111|Stamina:12	Strength:12|Agility:12|Crit:1|Armor:111|Stamina:12	
19686	Primal Batskin Gloves	91.3	ok		crafted						Zandalar Tribe	Crafted	Agility:10|Hit:2|Armor:113|Stamina:9	Agility:10|Hit:2|Armor:113|Stamina:9	
15063	Devilsaur Gauntlets	89.98	ok		crafted						Crafted · Leatherworking	Crafted	AP:28|Hit:1|Crit:1|Agility:16|Armor:113|Stamina:8	Armor:103|Stamina:9|AP:28|Crit:1	
83430	Bloody Gladiator's Gloves	85.85	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:10|Hit:1|Armor:155|Stamina:14	Strength:10|Agility:10|Hit:1|Armor:155|Stamina:14	
18544	Doomhide Gauntlets	80.64	ok		world						Lord Kazzak	Lord Kazzak	AP:42|Agility:14|Armor:133|Stamina:14	AP:42|Agility:14|Armor:133|Stamina:14	
867	Gloves of Holy Might	80.13	ok		rare	O					World drop	Rare spawn	AP:50|Crit:1|Armor:86	AP:50|Crit:1|Armor:86	
21278	Stormshroud Gloves	77.45	ok		crafted						Crafted · Leatherworking	Crafted	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	
80520	Quel'dorei Assassin's Vices	77.4	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:36|Agility:15|Armor:113|Stamina:10	AP:36|Agility:15|Armor:113|Stamina:10	
80620	Revantusk Stalker's Vices	77.4	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:113|Agility:15|Stamina:10|AP:36	Armor:113|Agility:15|Stamina:10|AP:36	
21682	Bile-Covered Gauntlets	73.32	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:10|Agility:17|Armor:203|Stamina:21	Strength:10|Agility:17|Armor:203|Stamina:21	
21501	Toughened Silithid Hide Gloves	70.44	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:11|Agility:15|Armor:182|Stamina:18	Strength:11|Agility:15|Armor:182|Stamina:18	
13957	Gargoyle Slashers	70.33	ok		dungeon						Scholomance	Scholomance	Strength:10|Agility:5|Crit:1|Armor:107|Stamina:12	Strength:10|Agility:5|Crit:1|Armor:107|Stamina:12	
18823	Aged Core Leather Gloves	69.73	ok		mc						Molten Core	MC	Strength:15|Crit:1|Armor:130|Stamina:15	Strength:15|Crit:1|Armor:130|Stamina:15	
20259	Shadow Panther Hide Gloves	69.73	ok		zg						Zul'Gurub	ZG	Strength:15|Crit:1|Armor:173|Stamina:10	Strength:15|Crit:1|Armor:173|Stamina:10	
55553	Gloves of the Primordial Burrower	69.7	ok		aq40						Temple of Ahn'Qiraj	AQ40	Armor:248|Strength:15|Stamina:10|Crit:1	Armor:248|Strength:15|Stamina:10|Crit:1	
33533	Combatant's Dragonhide Gloves	67.2	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:122|Strength:15|Agility:10|Stamina:22|Intellect:7	
12114	Nightfall Gloves	64.8	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:12|Agility:12|Armor:91	Strength:12|Agility:12|Armor:91	
19869	Blooddrenched Grips	64.1	ok		zg						Zul'Gurub	ZG	Armor:122|Stamina:12|AP:34|Crit:1	Armor:122|Stamina:12|AP:34|Crit:1	
16712	Shadowcraft Gloves	62.4	ok		dungeon						Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Strength:9|Agility:14|Armor:105|Stamina:9	Strength:9|Agility:14|Armor:105|Stamina:9	
21278	Stormshroud Gloves	61.98	ok		crafted						Crafted · Leatherworking	Crafted	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	
19049	Timbermaw Brawlers	60.72	ok		rep						Timbermaw Hold, Felwood	Timbermaw Hold, Felwood	Strength:23|Armor:112|Stamina:10	Strength:23|Armor:112|Stamina:10	
15063	Devilsaur Gauntlets	58.13	ok		crafted						Crafted · Leatherworking	Crafted	Armor:103|Stamina:9|AP:28|Crit:1	Armor:103|Stamina:9|AP:28|Crit:1	
51023	Vilebranch Grips	57.68	ok		rare						Rare spawn · Jal'akar	Rare spawn	AP:20|Strength:8|Agility:6|Armor:109	AP:20|Strength:8|Agility:6|Armor:109	
33226	Venomous Gloves	52.2	ok		pvp	p					Blood Ring	Honor	Armor:113|Agility:14|Stamina:16|Haste:1	Armor:113|Agility:14|Stamina:16|Haste:1	
60541	Electroconductive Mitts	51.7	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Armor:101|Strength:6|Agility:13|Stamina:7	Armor:101|Strength:6|Agility:13|Stamina:7	
22662	Polar Gloves	49.7	ok		crafted						Crafted · Leatherworking	Crafted	Armor:146|Agility:18|Stamina:18	Armor:146|Agility:18|Stamina:18	
58112	Dragonmaw Gloves	48.41	ok		dungeon						Dragonmaw Retreat	Dragonmaw Retreat	Agility:6|Hit:1	Agility:6|Hit:1	
14640	Cadaverous Gloves	44	ok		dungeon						Scholomance	Scholomance	Armor:107|Stamina:9|AP:44	Armor:107|Stamina:9|AP:44	
18377	Quickdraw Gloves	40.6	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Armor:109|Strength:7|Agility:8|Stamina:7|Dodge:1	Armor:109|Strength:7|Agility:8|Stamina:7|Dodge:1	
13395	Skul's Fingerbone Claws	40	ok		dungeon						Stratholme	Stratholme	Armor:105|Stamina:10|AP:40	Armor:105|Stamina:10|AP:40	
61518	Apefist Pummelers	39.6	ok		rare						Rare Mobs	Rare spawn	Armor:96|Strength:15	Armor:96|Strength:15	
18344	Stonebark Gauntlets	27.6	ok		dungeon					3	Dire Maul (West) · Trash Mobs-Dire Maul (West)	Dire Maul (West)	Armor:105|Agility:10|Stamina:10	Armor:105|Agility:10|Stamina:10	
18744	Plaguebat Fur Gloves	35.88	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:103|Agility:13|Stamina:14	Armor:103|Agility:13|Stamina:14	
21458	Gauntlets of New Life	29.04	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian the Unscarred	AQ20	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	
60504	Dreadskin Gloves	27.6	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:144|Agility:10|Stamina:16|Dodge:1	Armor:144|Agility:10|Stamina:16|Dodge:1	
61057	Arcanic Gloves	20	ok		dungeon					3	The Black Morass · Drifting Avatar of Sand	The Black Morass	Armor:163|Stamina:16|AP:20	Armor:163|Stamina:16|AP:20	
81378	Eveningstar Gloves	32.08	ok		rare					3	Rare spawn · Mallon The Moontouched	Rare spawn	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	
23081	Handwraps of Undead Slaying	0	ok		soon					3	Pre 60Sets	Pre 60Sets	Armor:110|Stamina:15	Armor:110|Stamina:15	
33389	Grasp of the Ursa	145.41	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:140|Strength:18|Agility:19|Stamina:19|Hit:1|Haste:1	Armor:140|Strength:18|Agility:19|Stamina:19|Hit:1|Haste:1	
#R
#S	Waist	1
55357	Sash of the Grand Betrayal	133.46	ok		kara40						Tower of Karazhan · Mephistroth	K40	AP:46|Crit:2|Haste:2|Armor:152|Stamina:16	AP:52|Crit:1|Haste:2|Armor:152|Stamina:16	
21586	Belt of Never-ending Agony	125.98	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:64|Hit:1|Crit:1|Armor:142|Stamina:20	AP:64|Hit:1|Crit:1|Armor:142|Stamina:20	
47386	Dreamwalker Girdle	115.73	ok		naxx						Naxxramas · Gluth	Naxx	Strength:14|Agility:17|Hit:1|Armor:137|Stamina:26|Defense:6|Dodge:1	Strength:18|Agility:17|Hit:1|Armor:137|Stamina:26|Defense:6|Dodge:1	
61359	Dreamhide Belt	105.16	ok		crafted						Crafted · Leatherworking	Crafted	Strength:19|Agility:15|Haste:1|Armor:108|Stamina:14	Strength:19|Agility:15|Haste:1|Armor:108|Stamina:14	
47359	Stormrage Girdle	104.93	ok		bwl						Blackwing Lair	BWL	Strength:12|Agility:15|Hit:1|Armor:126|Stamina:19|Defense:4|Dodge:1	Strength:12|Agility:15|Hit:1|Armor:126|Stamina:19|Defense:4|Dodge:1	
47343	Cenarion Girdle	103.09	ok		mc						Molten Core	MC	Strength:13|Agility:14|Crit:1|Armor:113|Stamina:12	Strength:13|Agility:14|Crit:1|Armor:113|Stamina:12	
33273	Sash of the Pathfinder	90.9	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:123|Agility:22|Stamina:15|Crit:1	Armor:123|Agility:22|Stamina:15|Crit:1	
81265	Ashskin Belt	84.13	ok		mc						Molten Core	MC	Strength:10|Agility:10|Crit:1|Armor:111|Stamina:15	Strength:10|Agility:10|Crit:1|Armor:111|Stamina:15	
21675	Thick Qirajihide Belt	84	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:13|Agility:18|Armor:186|Stamina:20|Dodge:1	Strength:13|Agility:18|Armor:186|Stamina:20|Dodge:1	
60550	Shadowruned Girdle	81.12	ok		dungeon						Hateforge Quarry	Hateforge Quarry	AP:20|Strength:18|Haste:1|Armor:91	AP:20|Strength:18|Haste:1|Armor:91	
13252	Cloudrunner Girdle	78.24	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:15|Agility:14|Armor:185	Strength:14|Agility:15|Armor:185	
19163	Molten Belt	77.28	ok		mc						Reputation · Thorium Brotherhood	MC	Agility:28|Armor:118|Stamina:16	Agility:28|Armor:118|Stamina:16	
83447	Clutch of Hivaxxis	76.92	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:44|Agility:7|Haste:1|Armor:157|Stamina:13	AP:44|Agility:7|Haste:1|Armor:157|Stamina:13	
80619	Revantusk Stalker's Belt	73.7	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:102|Agility:18|Stamina:12|AP:24	Armor:102|Agility:18|Stamina:12|AP:24	
80519	Quel'dorei Assassin's Belt	73.68	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:24|Agility:18|Armor:102|Stamina:12	AP:24|Agility:18|Armor:102|Stamina:12	
83429	Bloody Gladiator's Belt	70.32	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:12|Agility:14|Armor:143|Stamina:15	Strength:12|Agility:14|Armor:143|Stamina:15	
20045	Highlander's Leather Girdle	68.13	pvp	A	rep	p	Defiler's Leather Girdle		Defilers reputation (Arathi Basin)		Reputation · The League of Arathor	The League of Arathor	AP:38|Crit:1	AP:38|Crit:1	
20190	Defiler's Leather Girdle	68.1	ok		rep						Reputation · The League of Arathor	The League of Arathor	Armor:170|Stamina:9|Crit:1|AP:38	Armor:170|Stamina:9|Crit:1|AP:38	
20261	Shadow Panther Hide Belt	65.28	ok		zg						Zul'Gurub	ZG	Strength:8|Agility:16|Armor:102|Stamina:10|Dodge:1	Strength:8|Agility:16|Armor:102|Stamina:10|Dodge:1	
16713	Shadowcraft Belt	62.4	ok		dungeon						Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Strength:9|Agility:14|Armor:93|Stamina:10	Strength:9|Agility:14|Armor:93|Stamina:10	
13118	Serpentine Sash	62.4	ok		rare						World drop	Rare spawn	Strength:9|Agility:14|Armor:92|Stamina:14	Strength:9|Agility:14|Armor:92|Stamina:14	
22325	Belt of the Trickster	60.72	ok		dungeon						Lower Blackrock Spire	LBRS	Agility:22|Armor:97|Stamina:9	Agility:22|Armor:97|Stamina:9	
19396	Taut Dragonhide Belt	60	ok		bwl						Blackwing Lair	BWL	AP:60|Armor:126|Stamina:15|Dodge:1	AP:70|Armor:126|Stamina:15|Dodge:1	
19093	Stormpike Leather Girdle	56.64	ok	A	pvp	p			Frostwolf reputation (AV)		Reputation · Stormpike Guard	Honor	Strength:11|Agility:10|Armor:95|Stamina:15	Strength:11|Agility:10|Armor:95|Stamina:15	
19089	Frostwolf Leather Belt	56.6	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Armor:95|Strength:11|Agility:10|Stamina:15	Armor:95|Strength:11|Agility:10|Stamina:15	
19044	Might of the Timbermaw	55.4	ok		rep						Timbermaw Hold, Felwood	Timbermaw Hold, Felwood	Armor:93|Strength:21|Stamina:9	Armor:93|Strength:21|Stamina:9	
14502	Frostbite Girdle	54.6	ok		dungeon						Scholomance · Ras Frostwhisper	Scholomance	Armor:98|Strength:5|Agility:15|Stamina:15	Armor:98|Strength:5|Agility:15|Stamina:15	
11686	Girdle of Beastial Fury	51.1	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:89|Strength:8|Stamina:10|AP:30	Armor:89|Strength:8|Stamina:10|AP:30	
14636	Cadaverous Belt	40	ok		dungeon						Scholomance	Scholomance	Armor:97|Stamina:12|AP:40	Armor:97|Stamina:12|AP:40	
15088	Wicked Leather Belt	38.6	ok		dungeon						Stratholme	Stratholme	Armor:87|Agility:14|Stamina:13	Armor:87|Agility:14|Stamina:13	
18505	Mugger's Belt	30.13	ok		dungeon					3	Dire Maul (North) · Captain Kromcrush	Dire Maul (North)	Armor:98|Stamina:16|Crit:1	Armor:98|Stamina:16|Crit:1	
22761	Bramblewood Belt	27.6	ok		crafted					3	Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:108|Agility:10|Stamina:14	Armor:108|Agility:10|Stamina:14	
#R
#S	Legs	1
23071	Leggings of Apocalypse	185.42	ok		naxx						Naxxramas	Naxx	Strength:15|Agility:31|Crit:2|Armor:211|Stamina:23	Strength:15|Agility:31|Crit:2|Armor:211|Stamina:23	
47405	Pants of the Talon	178.11	ok		kara40						Tower of Karazhan	K40	AP:86|Hit:1|Crit:2|Armor:229|Stamina:18	AP:86|Hit:1|Crit:2|Armor:229|Stamina:18	
47370	Genesis Pants	169.38	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:25|Agility:15|Hit:1|Crit:1|Armor:207|Stamina:16	Strength:25|Agility:15|Hit:1|Crit:1|Armor:207|Stamina:16	
55109	Legwraps of Meticulous Planning	153.6	ok		kara40						Tower of Karazhan	K40	Strength:31|Agility:26|Armor:271|Stamina:25	Strength:31|Agility:26|Armor:271|Stamina:25	
47387	Dreamwalker Pants	148.69	ok		naxx						Naxxramas	Naxx	Strength:24|Agility:20|Crit:1|Armor:249|Stamina:29|Defense:10	Strength:24|Agility:20|Crit:1|Armor:249|Stamina:29|Defense:10	
65025	Flamewrath Leggings	148.37	ok		crafted						Crafted · Leatherworking	Crafted	Strength:18|Agility:25|Hit:1|Armor:175|Stamina:18	Strength:18|Agility:25|Hit:1|Armor:175|Stamina:18	
33326	Leggings of Untamed Strength	135.9	ok		th						Timbermaw Hold · Ursol	Timbermaw Hold	Strength:28|Hit:1|Crit:1	Strength:28|Hit:1|Crit:1	
47344	Cenarion Pants	131.85	ok		mc						Molten Core	MC	Strength:16|Agility:16|Hit:1|Haste:1|Armor:175|Stamina:16|Crit:1	Strength:16|Agility:16|Hit:1|Haste:1|Armor:175|Stamina:16|Crit:1	
83454	Deathrune Leggings	129.13	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:45|Strength:10|Agility:10|Crit:1	Armor:159|Strength:10|Agility:10|Crit:1	
61265	Leggings of the Inferno	127.57	ok		kara10						Lower Karazhan Halls	K10	Strength:16|Agility:20|Crit:1|Armor:159|Stamina:22|Dodge:1	Strength:16|Agility:20|Crit:1|Armor:159|Stamina:22|Dodge:1	
47360	Stormrage Pants	126.41	ok		mc						Molten Core	MC	Strength:17|Agility:18|Hit:1|Armor:225|Stamina:25|Defense:7	Strength:17|Agility:18|Hit:1|Armor:225|Stamina:25|Defense:7	
22740	Outrider's Leather Pants	115.7	ok		pvp	p					Warsong Gulch	Honor	Armor:257|Agility:31|Stamina:30|Crit:1	Armor:257|Agility:31|Stamina:30|Crit:1	
22749	Sentinel's Leather Pants	115.69	pvp		pvp	p	Outrider's Leather Pants		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Agility:31|Crit:1|Armor:257|Stamina:30	Agility:31|Crit:1|Armor:257|Stamina:30	
18736	Plaguehound Leggings	114.65	ok		dungeon						Stratholme	Stratholme	Agility:30|Hit:1|Armor:152|Stamina:6	Agility:30|Hit:1|Armor:152|Stamina:6	
61358	Dreamhide Leggings	112.56	ok		crafted						Crafted · Leatherworking	Crafted	Agility:26|Haste:3|Armor:228|Stamina:9|Dodge:1	Agility:26|Haste:3|Armor:228|Stamina:9|Dodge:1	
20665	Abyssal Leather Leggings	111.13	ok		rep						Abyssal Council	Abyssal Council	Strength:15|Agility:15|Crit:1|Armor:152|Stamina:15	Strength:15|Agility:15|Crit:1|Armor:152|Stamina:15	
80521	Quel'dorei Assassin's Leggings	109.8	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	
80621	Revantusk Stalker's Leggings	109.8	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	
20627	Dark Heart Pants	108.26	ok		wbl						World boss · Lethon	Lethon	AP:48|Crit:2|Armor:327|Stamina:22	AP:48|Crit:2|Armor:327|Stamina:22	
9652	Gryphon Rider's Leggings	108	ok		dungeon						Zul'Farrak	Zul'Farrak	Strength:20|Agility:20	Strength:20|Agility:20	
15062	Devilsaur Leggings	107.98	ok		crafted						Crafted · Leatherworking	Crafted	AP:46|Hit:1|Crit:1|Armor:148|Stamina:12	AP:46|Hit:1|Crit:1|Armor:148|Stamina:12	
65037	Molten Leggings	104.88	ok		crafted						Blackrock Depths	Crafted	Agility:38|Armor:174|Stamina:20	Agility:38|Armor:174|Stamina:20	
33534	Combatant's Dragonhide Leggings	104.77	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:170|Agility:14|Stamina:25|Intellect:8|Crit:1|AP:36	
83431	Bloody Gladiator's Pants	101.93	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:14|Agility:12|Hit:1|Armor:215|Stamina:20	Strength:12|Agility:14|Hit:1|Armor:215|Stamina:20	
16709	Shadowcraft Pants	100.68	ok		dungeon						Stratholme	Stratholme	Strength:12|Agility:25|Armor:150|Stamina:12	Strength:12|Agility:25|Armor:150|Stamina:12	
19889	Blooddrenched Leggings	96.6	ok		zg						Zul'Gurub	ZG	Agility:35|Armor:170|Stamina:15	Agility:35|Armor:170|Stamina:15	
55502	Iceplated Leggings	94	ok		world						Cla'ckora	Cla'ckora	Armor:175|Agility:21|Stamina:22|AP:36	Armor:175|Agility:21|Stamina:22|AP:36	
81365	Kargron's Leggings	86	ok		rare						Rare Mobs	Rare spawn	Armor:146|Strength:9|Agility:11|Hit:1	Armor:146|Strength:9|Agility:11|Hit:1	
22750	Sentinel's Lizardhide Pants	85.68	pvp		pvp	p	Outrider's Lizardhide Pants		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Strength:22|Agility:10|Armor:263|Stamina:22	Strength:22|Agility:10|Armor:263|Stamina:22	
83454	Deathrune Leggings	84.1	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:159|Strength:10|Agility:10|Crit:1	Armor:159|Strength:10|Agility:10|Crit:1	
55525	Ethereal Leggings	81	ok		crafted						Crafted · Leatherworking	Crafted	Armor:184|Strength:15|Agility:15|Stamina:22	Armor:184|Strength:15|Agility:15|Stamina:22	
83242	Freebooter's Pantaloons	76.04	ok		rare						World drop (many creatures)	Rare spawn	AP:8|Strength:8|Agility:17	AP:8|Strength:8|Agility:17	
12963	Blademaster Leggings	75.8	ok		dungeon						Upper Blackrock Spire	UBRS	Armor:154|Agility:5|Hit:1|Crit:1|Dodge:2	Armor:154|Agility:5|Hit:1|Crit:1|Dodge:2	
15065	Warbear Woolies	73.92	ok		crafted						Timbermaw Hold, Felwood	Crafted	Strength:28|Armor:142|Stamina:12|Crit:0.5	Strength:28|Armor:142|Stamina:12|Crit:0.5	
16719	Wildheart Kilt	67.4	ok		dungeon						Stratholme · Baron Rivendare	Stratholme	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	
33223	Field Scout Dungaress	60.5	ok		pvp	p					Blood Ring	Honor	Armor:158|Agility:17|Stamina:21|Haste:1|Dodge:1	Armor:158|Agility:17|Stamina:21|Haste:1|Dodge:1	
60797	Rotskin Leggings	57.8	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:140|Agility:16|Spirit:13|Haste:1	Armor:140|Agility:16|Spirit:13|Haste:1	
15057	Stormshroud Pants	57.3	ok		crafted						Crafted · Leatherworking	Crafted	Armor:138|Haste:2|Crit:1	Armor:138|Haste:2|Crit:1	
11821	Warstrife Leggings	15.84	ok		dungeon						Blackrock Depths · General Angerforge	Blackrock Depths	Armor:144|Strength:6|Stamina:12|Dodge:2	Armor:144|Strength:6|Stamina:12|Dodge:2	
14638	Cadaverous Leggings	52	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:150|Stamina:18|AP:52	Armor:150|Stamina:18|AP:52	
18298	Unbridled Leggings	29.04	ok		dungeon					3	Dire Maul (East) · Trash Mobs-Dire Maul (East)	Dire Maul (East)	Armor:140|Strength:11|Stamina:18	Armor:140|Strength:11|Stamina:18	
33390	Vigor of the Ursa	152.45	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:197|Strength:14|Agility:26|Stamina:26|Crit:1|Haste:1	Armor:197|Strength:14|Agility:26|Stamina:26|Crit:1|Haste:1	
47399	Trousers of the Talon	27.2	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	
#R
#S	Boots	1
47406	Treads of the Talon	148.81	ok		kara40						Tower of Karazhan	K40	Strength:23|Agility:21|Crit:1|Armor:175|Stamina:16	Strength:23|Agility:21|Crit:1|Armor:175|Stamina:16	
47388	Dreamwalker Treads	142.85	ok		naxx						Naxxramas	Naxx	Strength:18|Agility:23|Hit:1|Armor:284|Stamina:25|Defense:8	Strength:18|Agility:23|Hit:1|Armor:284|Stamina:25|Defense:8	
47371	Genesis Treads	142.37	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:22|Agility:19|Hit:1|Armor:158|Stamina:12	Strength:22|Agility:19|Hit:1|Armor:158|Stamina:12	
55104	Pawn's Advance	136.9	ok		kara40						Tower of Karazhan · King	K40	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	
21613	Wormhide Boots	135.84	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:32|Armor:163|Stamina:13	Strength:18|Agility:32|Armor:163|Stamina:13	
21493	Boots of the Vanguard	118.8	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:22|Agility:22|Armor:138|Stamina:11	Strength:22|Agility:22|Armor:138|Stamina:11	
55092	Manahide Slippers	113.38	ok		kara40						Tower of Karazhan	K40	Agility:18|Hit:2|Armor:175|Stamina:16	Agility:18|Hit:2|Armor:175|Stamina:16	
23073	Boots of Displacement	110	ok		naxx						Naxxramas · Gothik the Harvester	Naxx	Agility:30|Haste:2|Armor:166|Stamina:21	Agility:30|Haste:2|Armor:166|Stamina:21	
47345	Cenarion Treads	108.77	ok		mc						Molten Core	MC	AP:30|Agility:17|Hit:1|Armor:138|Stamina:12	AP:30|Agility:17|Hit:1|Armor:138|Stamina:12	
19381	Boots of the Shadow Flame	107.7	ok		bwl						Blackwing Lair	BWL	AP:44|Hit:2|Armor:286|Stamina:22	AP:44|Hit:2|Armor:286|Stamina:22	
33345	Treads of the Pathfinder	99.1	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:154|Agility:25|Stamina:18|Crit:1|Dodge:1	Armor:154|Agility:25|Stamina:18|Crit:1|Dodge:1	
83442	Miasma Walkers	90	ok		dungeon						Karazhan Crypt · Marrowspike	Karazhan Crypt	Strength:9|Agility:24|Armor:131|Stamina:9	Strength:9|Agility:24|Armor:131|Stamina:9	
19906	Blooddrenched Footpads	89.81	ok		zg						Zul'Gurub	ZG	Agility:21|Hit:1|Armor:129|Stamina:10	Agility:21|Hit:1|Armor:129|Stamina:10	
61271	Boots of Blazing Steps	89.2	ok		kara10						Lower Karazhan Halls	K10	Strength:14|Agility:14|Haste:1|Armor:129|Stamina:14	Strength:14|Agility:14|Haste:1|Armor:129|Stamina:14	
65027	Windwalker Boots	87.92	ok		crafted						Crafted · Leatherworking	Crafted	Agility:22|Haste:2|Armor:138|Stamina:10|Dodge:1	Agility:22|Haste:2|Armor:138|Stamina:10|Dodge:1	
58230	Plaguewalker Boots	83.8	ok		rep						Reputation · Argent Dawn	Argent Dawn	Strength:13|Agility:13|Haste:1	Strength:13|Agility:13|Haste:1	
58212	Treads of Scalding Rage	82.93	ok		dungeon						Molten Core	Molten Core	Strength:20|Crit:1|Armor:138|Stamina:15	Strength:20|Crit:1|Armor:138|Stamina:15	
21532	Drudge Boots	81.24	ok		aq20						Temple of Ahn'Qiraj	AQ20	Strength:13|Agility:17|Armor:156|Stamina:20	Strength:13|Agility:17|Armor:156|Stamina:20	
47361	Stormrage Treads	80.29	ok		bwl						Blackwing Lair	BWL	Strength:19|Crit:1|Armor:276|Stamina:24	Strength:19|Crit:1|Armor:276|Stamina:24	
80518	Quel'dorei Assassin's Boots	75.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:20|Agility:20|Armor:125|Stamina:10	AP:20|Agility:20|Armor:125|Stamina:10	
80618	Revantusk Stalker's Boots	75.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:125|Agility:20|Stamina:10|AP:20	Armor:125|Agility:20|Stamina:10|AP:20	
21645	Hive Tunneler's Boots	73.32	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:10|Agility:17|Armor:216|Stamina:30	Strength:10|Agility:17|Armor:216|Stamina:30	
61005	Boots of Flowing Sands	70.49	ok		rep						Reputation · Wardens of Time	Wardens of Time	Agility:14|Hit:1|Armor:187|Stamina:16	Agility:14|Hit:1|Armor:187|Stamina:16	
22472	Boots of Ferocity	70.2	check		dungeon						Dire Maul (East)	Dire Maul (East)	Strength:13|Agility:13|Armor:118|Stamina:13	Strength:13|Agility:13|Armor:118|Stamina:13	
12553	Swiftwalker Boots	68.5	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:115|Strength:4|Agility:21|Stamina:7	Armor:115|Strength:4|Agility:21|Stamina:7	
33535	Combatant's Dragonhide Boots	64.45	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:134|Strength:13|Stamina:21|Intellect:13|Crit:1	
18506	Mongoose Boots	63.48	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Agility:23|Armor:120|Stamina:9	Agility:23|Armor:120|Stamina:9	
20186	Defiler's Leather Boots	61.4	ok	H	rep						Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:15|Stamina:17|AP:20	Armor:224|Agility:15|Stamina:17|AP:20	
83432	Bloody Gladiator's Boots	59.52	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:12|Armor:179|Stamina:16	Strength:10|Agility:12|Armor:179|Stamina:16	
60807	Grave Robber's Treads	58.3	ok		dungeon						Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:121|Strength:10|Stamina:15|Spirit:11|Hit:1	Armor:121|Strength:10|Stamina:15|Spirit:11|Hit:1	
16711	Shadowcraft Boots	57.96	ok		dungeon						Scholomance	Scholomance	Agility:21|Armor:115|Stamina:9	Agility:21|Armor:115|Stamina:9	
11675	Shadefiend Boots	56.76	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:10|Agility:11	Strength:10|Agility:11	
17728	Albino Crocscale Boots	55.2	ok		dungeon						Maraudon	Maraudon	Agility:20|Armor:105|Stamina:5	Agility:20|Armor:105|Stamina:5	
83241	Freebooter's Footpads	52.96	ok		rare						World drop (many creatures)	Rare spawn	AP:4|Strength:6|Agility:12	AP:4|Strength:6|Agility:12	
33074	Taut Dragonhide Boots	52.2	ok		bwl						Blackwing Lair	BWL	Armor:154|Agility:14|Stamina:15|Haste:1	Armor:154|Agility:14|Stamina:15|Haste:1	
65100	Dragonspur Boots	50	ok		wbl						World boss · Emeriss	Emeriss	AP:50|Armor:154|Stamina:23	AP:50|Armor:154|Stamina:23	
65023	Boots of the Wind	49.48	ok		crafted						Crafted · Leatherworking	Crafted	Agility:13|Haste:1|Armor:95|Stamina:8	Agility:13|Haste:1|Armor:95|Stamina:8	
13210	Pads of the Dread Wolf	40	ok		dungeon						Lower Blackrock Spire	LBRS	Armor:116|Stamina:14|AP:40	Armor:116|Stamina:14|AP:40	
16982	Corehound Boots	38.6	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:131|Agility:14|Stamina:13	Armor:131|Agility:14|Stamina:13	
81219	Chieftain's Ceremonial Anklewraps	38.6	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:102|Agility:14|Intellect:11	Armor:102|Agility:14|Intellect:11	
18716	Ash Covered Boots	35.88	ok		dungeon						Stratholme · Archivist Galford	Stratholme	Armor:118|Agility:13|Stamina:13|Dodge:1	Armor:118|Agility:13|Stamina:13|Dodge:1	
14641	Cadaverous Walkers	24	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:118|Stamina:20|AP:24	Armor:118|Stamina:20|AP:24	
18043	Coal Miner Boots	23.76	ok		dungeon					3	Blackrock Depths · Hurley Blackbreath	Blackrock Depths	Armor:112|Strength:9|Stamina:17	Armor:112|Strength:9|Stamina:17	
20052	Highlander's Leather Boots	61.4	ok	A	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:15|Stamina:17|AP:20	Armor:224|Agility:15|Stamina:17|AP:20	
20053	Highlander's Lizardhide Boots	24.84	ok	A	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
20167	Defiler's Lizardhide Boots	24.84	ok	H	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
22760	Bramblewood Boots	16.56	ok		crafted					3	Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:132|Agility:6|Stamina:9	Armor:132|Agility:6|Stamina:9	
33252	Hazardous Environment Stompers	24	ok		th					3	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:148|Stamina:12|AP:24|SpellPower:14	Armor:148|Stamina:12|AP:24|SpellPower:14	
60568	Incendosaur Skin Boots	32	ok		dungeon					3	Hateforge Quarry · High Foreman Bargul Blackhammer	Hateforge Quarry	Armor:110|Stamina:12|AP:32	Armor:110|Stamina:12|AP:32	
33391	Path of the Ursa	100.32	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:154|Strength:15|Agility:22|Stamina:22	Armor:154|Strength:15|Agility:22|Stamina:22	
47353	Stormrage Slippers	13.6	ok		bwl					4	Blackwing Lair	BWL	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	
#R
#S	Rings	2
55353	Mephistroth's Cunning	133.77	ok		kara40						Tower of Karazhan	K40	Agility:32|Hit:1|Haste:1	Agility:32|Hit:1|Haste:1	
33275	Signet of Howling Nightmares	128.2	ok		th						Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Strength:13|Spirit:13|Hit:2|Crit:1	Strength:13|Spirit:13|Hit:2|Crit:1	
23038	Band of Unnatural Forces	113.98	ok		naxx						Naxxramas	Naxx	AP:52|Hit:1|Crit:1	AP:52|Hit:1|Crit:1	
17063	Band of Accuria	107.86	ok		mc						Molten Core	MC	Agility:16|Hit:2|Stamina:10	Agility:16|Hit:2|Stamina:10	
19432	Circle of Applied Force	100.32	ok		bwl						Blackwing Lair	BWL	Strength:15|Agility:22|Stamina:12	Strength:15|Agility:22|Stamina:12	
21205	Signet Ring of the Bronze Dragonflight	98.09	ok		soon						Reputation · Brood of Nozdormu	Reputation	Agility:24|Hit:1|Stamina:13	Agility:24|Hit:1|Stamina:13	
22961	Band of Reanimation	93.84	ok		naxx						Naxxramas	Naxx	Agility:34	Agility:34	
55508	Brand of Karazhan	90.33	ok		kara40						Tower of Karazhan	K40	Strength:17|Hit:1|Haste:1	Strength:17|Hit:1|Haste:1	
21189	Might of Cenarius	87.85	check		rep						Reputation · Cenarion Circle	Cenarion Circle	AP:56|Hit:1	AP:56|Hit:1	
83237	Band of Ancient Lethality	86.85	ok		wbl						World boss · Concavius	Concavius	Agility:15|Hit:1|Haste:1|Stamina:6	Agility:15|Hit:1|Haste:1|Stamina:6	
19384	Master Dragonslayer's Ring	79.85	ok		bwl						Blackwing Lair	BWL	AP:48|Hit:1|Stamina:14	AP:48|Hit:1|Stamina:14	
19325	Don Julio's Band	77.98	ok		pvp						Reputation · Stormpike Guard	Honor	AP:16|Hit:1|Crit:1|Stamina:11	AP:16|Hit:1|Crit:1|Stamina:11	
21182	Band of Earthen Might	77.82	ok		rep						Reputation · Cenarion Circle	Cenarion Circle	Strength:6|Hit:1|Crit:1	Strength:6|Hit:1|Crit:1	
21408	Band of Unending Life	75.88	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:10|Agility:13|Haste:1|Stamina:13	Strength:10|Agility:13|Haste:1|Stamina:13	
21596	Ring of the Godslayer	74.52	ok		aq40						Temple of Ahn'Qiraj	AQ40	Agility:27|Stamina:17	Agility:27|Stamina:17	
18821	Quick Strike Ring	73.33	ok		mc						Molten Core	MC	AP:30|Strength:5|Crit:1|Stamina:8	AP:30|Strength:5|Crit:1|Stamina:8	
18500	Tarnished Elven Ring	73.25	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Agility:15|Hit:1	Agility:15|Hit:1	
80760	Spireblade Band	72.05	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:10|Agility:5|Hit:1	Strength:10|Agility:15|Hit:1	
19925	Band of Jin	70.49	ok		zg						Zul'Gurub	ZG	Agility:14|Hit:1|Stamina:8	Agility:14|Hit:1|Stamina:8	
21677	Ring of the Qiraji Fury	70.13	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:40|Crit:1|Stamina:12	AP:40|Crit:1|Stamina:12	
19514	Protector's Band	64.8	ok		pvp						Warsong Gulch	Honor	Strength:12|Agility:12|Stamina:10	Strength:12|Agility:12|Stamina:10	
19510	Legionnaire's Band	64.8	ok	H	pvp	p					Warsong Gulch	Honor	Strength:12|Agility:12|Stamina:10	Strength:12|Agility:12|Stamina:10	
61545	Shadeflayer's Sigil	61.85	ok		rare						Rare Mobs	Rare spawn	AP:30|Hit:1	AP:30|Hit:1	
21477	Ring of Fury	61.85	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:30|Hit:1|Stamina:9	AP:30|Hit:1|Stamina:9	
20624	Ring of the Unliving	60.72	ok		wbl						World boss · Emeriss	Emeriss	Agility:22|Stamina:18	Agility:22|Stamina:18	
56094	Golden Runed Ring	59.44	ok		crafted						Lower Blackrock Spire	Crafted	Strength:9|Agility:8|Haste:1|Stamina:8|Crit:1	Strength:9|Agility:8|Haste:1|Stamina:8|Crit:1	
55259	Sapphire Luminescence	57	check		dungeon						Stratholme	Stratholme	Strength:8|Agility:13	Strength:8|Agility:13	
33249	Asphyxiating Root	53.6	ok		th						Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	AP:40|Haste:1	AP:40|Haste:1	
81367	Band of the Old Horde	52.8	ok		rare						Rare spawn · Blademaster Kargron	Rare spawn	Strength:20	Strength:20	
47389	Band of the Dreamwalker	52.8	ok		naxx						Naxxramas	Naxx	Strength:20|Armor:130|Stamina:25|Defense:5	Strength:20|Armor:130|Stamina:25|Defense:5	
60006	Ring of Blood	52.13	ok		pvp						Blood Ring	Honor	AP:22|Crit:1|Stamina:13	AP:22|Crit:1|Stamina:13	
17713	Blackstone Ring	51.85	ok		dungeon						Maraudon	Maraudon	AP:20|Hit:1|Stamina:6	AP:20|Hit:1|Stamina:6	
20721	Band of the Cultist	51.6	ok		rep						World drop	World drop	Strength:7|Agility:12|Stamina:12	Strength:7|Agility:12|Stamina:12	
22255	Magma Forged Band	51.6	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:7|Agility:12|Stamina:7	Strength:7|Agility:12|Stamina:7	
33214	Loop of Subterfuge	51.4	ok		pvp	p					Blood Ring	Honor	Strength:9|Agility:10|Stamina:12	Strength:9|Agility:10|Stamina:12	
61262	Royal Signet of Blackwald II	51.36	ok		kara10						Lower Karazhan Halls · Lord Blackwald II	K10	Strength:9|Agility:10|Stamina:10	Strength:9|Agility:10|Stamina:10	
19898	Seal of Jin	50.13	ok		zg						Zul'Gurub	ZG	AP:20|Crit:1|Stamina:8	AP:20|Crit:1|Stamina:8	
61406	Mark of the Worgen	50	ok		dungeon						Gilneas City	Gilneas City	AP:30|Armor Pen:40	AP:30|Armor Pen:40	
60499	Ring of Tyvadrius	49.68	ok		dungeon						The Black Morass	The Black Morass	Agility:18|Stamina:5	Agility:18|Stamina:5	
60561	Flameforged Lugnut	47.52	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Strength:18	Strength:18	
13098	Painweaver Band	46.13	ok		dungeon						Upper Blackrock Spire	UBRS	AP:16|Crit:1|Stamina:7	AP:16|Crit:1|Stamina:7	
56065	Opalstone Circle	45.84	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:9|Agility:8|Armor Pen:30	Strength:9|Agility:8|Armor Pen:30	
19873	Overlord's Crimson Band	45.8	ok		zg						Zul'Gurub	ZG	Strength:9|Agility:8|Stamina:10|Defense:7	Strength:9|Agility:8|Stamina:10|Defense:7	
2246	Myrmidon's Signet	45.72	ok		rare						World drop	Rare spawn	Strength:10|Agility:7|Stamina:17	Strength:10|Agility:7|Stamina:17	
60366	Gore Ring of the Gladiator	43.76	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	AP:20|Strength:9|Stamina:12	AP:20|Strength:9|Stamina:12	
33269	Signet of Screaming Nightmares	43.17	ok		th						Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Strength:-8|Agility:13|Hit:-1|Crit:2	Strength:-8|Agility:13|Hit:-1|Crit:2	
18701	Innervating Band	41.4	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Agility:15|Stamina:9	Agility:15|Stamina:9	
55258	Blue Starfire	40.6	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:7|Agility:8|Stamina:5	Strength:7|Agility:8|Stamina:5	
18302	Band of Vigor	40.4	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Strength:8|Agility:7|Stamina:7	Strength:8|Agility:7|Stamina:7	
60793	Signet of Expertise	40.4	ok		dungeon						Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Strength:8|Agility:7|Stamina:8|Intellect:8|Spirit:7	Strength:8|Agility:7|Stamina:8|Intellect:8|Spirit:7	
61533	Ring of the Forgotten Hero	40	ok		rare						Rare spawn · Margon the Mighty	Rare spawn	AP:40	AP:40	
22722	Seal of the Gurubashi Berserker	40	ok		zg						Zul'Gurub	ZG	Stamina:13|AP:40	Stamina:13|AP:40	
55228	Cinderfall Band	39	check		crafted						Crafted · Jewelcrafting	Crafted	AP:12|Strength:5|Agility:5|Stamina:6	AP:13|Strength:5|Agility:5|Stamina:6	
19376	Archimtiros' Ring of Reckoning	38.6	ok		bwl						Blackwing Lair	BWL	Agility:14|Stamina:28	Agility:14|Stamina:28	
18522	Band of the Ogre King	37	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Strength:14|Stamina:13	Strength:14|Stamina:13	
56062	Blackwing Signet of Command	32.4	ok		bwl						Blackwing Lair	BWL	Armor:100|Strength:6|Agility:6|Stamina:15|Defense:8	Armor:100|Strength:6|Agility:6|Stamina:15|Defense:8	
35002	Band of Martial Defiance	14	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7|AP:14	
15855	Ring of Protection	0	ok		soon						Quest: Hidden Treasures	Quest	Armor:150|Stamina:9	Armor:150|Stamina:9	
11669	Naglering	0	ok		dungeon						Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:50|Stamina:10|Defense:5	Armor:50|Stamina:10|Defense:5	
35004	Band of Martial Accuracy	0	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7	
13373	Band of Flesh	24.12	ok		dungeon					3	Stratholme · Ramstein the Gorger	Stratholme	Strength:6|Agility:3|Stamina:16	Strength:6|Agility:3|Stamina:16	
18399	Ocean's Breeze	29.88	ok		rep					3	Reputation · Hydraxian Waterlords	Hydraxian Waterlords	Strength:4|Agility:7|Stamina:4	Strength:4|Agility:7|Stamina:4	
19397	Ring of Blackrock	13.6	ok		bwl					4	Blackwing Lair · Firemaw	BWL	SpellPower:19|Haste:1	SpellPower:19|Haste:1	
21601	Ring of Emperor Vek'lor	33.12	ok		aq40					4	Temple of Ahn'Qiraj · The Twin Emperors	AQ40	Armor:100|Agility:12|Stamina:18|Defense:9	Armor:100|Agility:12|Stamina:18|Defense:9	
21695	Angelista's Touch	29.04	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Strength:11|Stamina:17|Dodge:1|Defense:6	Strength:11|Stamina:17|Dodge:1|Defense:6	
22326	Amalgam's Band	30.13	ok		dungeon					3	Scholomance · Kormok	Scholomance	Stamina:5|Intellect:6|Crit:1|MP5:3	Stamina:5|Intellect:6|Crit:1|MP5:3	
22331	Band of the Steadfast Hero	18.48	ok		dungeon					3	Scholomance · Kormok	Scholomance	Strength:7|Stamina:12|Defense:7	Strength:7|Stamina:12|Defense:7	
23018	Signet of the Fallen Defender	31.85	ok		naxx					4	Naxxramas · Instructor Razuvious	Naxx	Armor:140|Stamina:24|Hit:1	Armor:140|Stamina:24|Hit:1	
33123	Loop of Shattered Earth	26.4	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Strength:10|Stamina:6	Strength:10|Stamina:6	
33259	Ormanos' Hollow Finger	31.85	ok		th					3	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Armor:125|Stamina:15|Hit:1	Armor:125|Stamina:15|Hit:1	
41062	Peering Eyeball	31.85	ok		rare					3	Rare spawn · Professor Lysander	Rare spawn	Hit:1	Hit:1	
50189	Ring of Authority	8.28	ok		dungeon					3	Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:100|Agility:3|Stamina:8|Spirit:3|Dodge:1	Armor:100|Agility:3|Stamina:8|Spirit:3|Dodge:1	
55123	Loop of Hardened Slate	34.32	ok		kara40					4	Tower of Karazhan · Rupturan the Broken	K40	Armor:200|Strength:13|Stamina:19|Defense:7	Armor:200|Strength:13|Stamina:19|Defense:7	
55263	Twilight Opal Cascade	33.12	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Agility:12	Agility:12	
61004	Sandswept Ring of Arcanum	13.6	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Stamina:5|Intellect:5|Haste:1|SpellPower:18	Stamina:5|Intellect:5|Haste:1|SpellPower:18	
61034	Band of the Marsh Bog	33.12	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Agility:12|Stamina:9|Intellect:6|Nature:11	Agility:12|Stamina:9|Intellect:6|Nature:11	
61251	Medivh's Foresight	13.6	ok		kara10					4	Lower Karazhan Halls · Grizikil	K10	Intellect:6|Spirit:11|Haste:1|SpellPower:16	Intellect:6|Spirit:11|Haste:1|SpellPower:16	
83268	Demon Watcher's Ring	31.85	ok		rare					3	Rare spawn · Zareth Terrorblade	Rare spawn	Hit:1	Hit:1	
33328	Wispwoven Loop	13.6	ok		th					4	Timbermaw Hold	Timbermaw Hold	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	
55359	Blazefury Circlet	0	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:20|Stamina:14	Armor:20|Stamina:14	
58088	True Band of Sulfuras	13.6	ok		mc					4	Molten Core	MC	Stamina:11|Intellect:13|Haste:1|SpellPower:20	Stamina:11|Intellect:13|Haste:1|SpellPower:20	
58209	Sizzling Pyrestone Aureole	0	ok		mc					4	Molten Core	MC	Stamina:15	Stamina:15	
60334	Ring of Eldara	29.4	ok		dungeon					3	Dire Maul (West)	Dire Maul (West)	Strength:8|Agility:3|Stamina:6|Spirit:3	Strength:8|Agility:3|Stamina:6|Spirit:3	
61195	Ring of Nordrassil	15.84	ok		es					4	Emerald Sanctum	ES	Armor:120|Strength:6|Stamina:18|Dodge:2	Armor:120|Strength:6|Stamina:18|Dodge:2	
#R
#S	Trinkets	2
23206	Mark of the Champion	150	ok		naxx	O					Naxxramas	Naxx	AP:150	AP:150	
33147	Mar'kali, the Midnight Star	147	ok		rep						Reputation · Draenei Exiles	Draenei Exiles			
23041	Slayer's Crest	129	ok		naxx	P					Naxxramas	Naxx	AP:129	AP:129	
19406	Drake Fang Talisman	119.7	ok		bwl						Blackwing Lair	BWL	AP:56|Hit:2|Dodge:1	AP:56|Hit:2|Dodge:1	
22954	Kiss of the Spider	116.38	ok		naxx	P					Naxxramas	Naxx	Hit:1|Crit:1|Haste:4	Hit:1|Crit:1|Haste:10	
33284	Claw of the Befouler	92.4	ok		th	P					Selenaxx Foulheart	Selenaxx Foulheart	Strength:35	Strength:35	
61194	The Heart of Dreams	87.46	ok		es						Emerald Sanctum · Solnius 1	ES	Crit:2|Haste:2	Crit:2|Haste:2	
61243	Vial of Potent Venoms	84	ok		kara10	P					Lower Karazhan Halls	K10			
23570	Jom Gabbar	81.25	ok		aq40	P					Temple of Ahn'Qiraj	AQ40	AP:81.25	AP:81.25	
13209	Seal of the Dawn	81	ok		rep	O					Stratholme	Stratholme	AP:81	AP:81	
21180	Earthstrike	70	check		rep	P					Reputation · Cenarion Circle	Cenarion Circle	AP:70	AP:70	
14557	The Lion Horn of Stormwind	68	ok		rare						World drop	Rare spawn	Haste:5	Haste:5	
13965	Blackhand's Breadth	60.3	ok		dungeon						Upper Blackrock Spire	UBRS	Crit:2	Crit:2	
80674	Corrosive Core	51.85	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Hit:1|Armor Pen:40	Hit:1|Armor Pen:40	
55364	Guardbreaker Charm	51	ok		crafted						Crafted · Jewelcrafting	Crafted	AP:26|Armor Pen:50	AP:26|Armor Pen:50	
58211	Molten Emberstone	50	ok		mc	P					Molten Core	MC	AP:50	AP:50	
11815	Hand of Justice	50	ok		dungeon						Blackrock Depths	Blackrock Depths	AP:50	AP:20	
33211	Smuggled First War Insignia	43.2	ok		pvp	p					Blood Ring	Honor	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
19289	Darkmoon Card: Maelstrom	42	ok		rep						Dire Maul (East)	Dire Maul (East)			
33244	Kodiak's Collar	41.4	ok		th						Timbermaw Hold · Rotgrowl	Timbermaw Hold	Agility:15|SpellPower:18	Agility:15|SpellPower:18	
60501	Whip of Encouragement	40.8	ok		dungeon						Stormwind Vault · Vault Armory Equipment	Stormwind Vault	Haste:3	Haste:3	
33177	Draenic Ritual Drums	36.08	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	AP:14|Agility:8	AP:14|Agility:8	
58175	Blood-etched Fetish	35.68	ok		dungeon						Razorfen Downs	Razorfen Downs	Agility:8|Haste:1	Agility:8|Haste:1	
18537	Counterattack Lodestone	34	ok		dungeon						Dire Maul (North)	Dire Maul (North)	AP:34	AP:34	
55268	Quicksilver Whirl	31.68	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:12	Strength:12	
61299	Shawl of the Castellan	27.2	ok		kara10						Lower Karazhan Halls · Moroes	K10	Haste:2|Dodge:1	Haste:2|Dodge:1	
61263	Tooth of the Packlord	25	ok		kara10						Lower Karazhan Halls	K10			
41298	Overloaded Heating Coil	21	ok		rare						Rare spawn · M-0L1Y	Rare spawn			
61585	Brawling Trophy	20	ok		pvp	p			Blood Ring reputation		Rare Mobs	Honor	AP:20|Armor:40	AP:20|Armor:40	
33149	Battle Standard of the Broodcommander	14	ok		ony						Onyxia's Lair	Ony			
13966	Mark of Tyranny	0	ok		dungeon						Upper Blackrock Spire	UBRS	Armor:180|Dodge:1	Armor:180|Dodge:1	
11811	Smoking Heart of the Mountain	0	ok		dungeon						Blackrock Depths · Lord Roccor	Blackrock Depths	Armor:150	Armor:150	
17774	Mark of the Chosen	0	ok		dungeon						Maraudon · Quest: The Pariah's Instructions	Maraudon			
35005	Sigil of Authority	0	ok		pvp	pT			1,600 honor		Hall of Legends · Akogg Tuskblood · 1600 Honor Points	Honor			
58247	Champion's Insignia	0	ok	H	pvp	pT					Hall of Legends · Akogg Tuskblood · 5000 Honor Points, 250 Arena Points	Honor		Stamina:25	
55131	Shieldrender Talisman	84	ok		kara40	P					Tower of Karazhan	K40	AP:84	AP:84	
21670	Badge of the Swarmguard	0	ok		aq40						Temple of Ahn'Qiraj	AQ40			
55363	Grail of Forgotten Memories	13.6	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:11|Haste:1	Stamina:11|Haste:1	
60559	Hatereaver Cog	13.6	ok		dungeon					3	Hateforge Quarry · Hatereaver Annihilator	Hateforge Quarry	Armor:120|Stamina:12|Haste:1	Armor:120|Stamina:12|Haste:1	
60570	Dark Iron Hooked Net	13.8	ok		dungeon					3	Hateforge Quarry · High Foreman Bargul Blackhammer	Hateforge Quarry	Agility:5	Agility:5	
11810	Force of Will	0	ok		dungeon					3	Blackrock Depths	Blackrock Depths	Defense:7	Defense:7	
13164	Heart of the Scale	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
19287	Darkmoon Card: Heroism	0	ok		dungeon					4	Dire Maul (North)	Dire Maul (North)			
19948	Zandalarian Hero Badge	0	ok		zg					4	Zul'Gurub	ZG			
19949	Zandalarian Hero Medallion	0	ok		zg					4	Zul'Gurub	ZG			
22321	Heart of Wyrmthalak	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
33276	Unity of the Timbermaw	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	SpellPower:15	SpellPower:15	
55101	King's Edict	0	ok		kara40					4	Tower of Karazhan	K40	Stamina:17|Dodge:1|Defense:13	Stamina:17|Dodge:1|Defense:13	
55505	The Scythe of Elune	0	ok		bwl					5	Blackwing Lair	BWL	SpellCrit:2	SpellCrit:2	
#R
#S	2H Weapon	1
22632	Atiesh, Greatstaff of the Guardian	627.2	ok		naxx						Naxxramas	Naxx	AP:600|Haste:2|Agility:45|Stamina:22	AP:322|Haste:2|Agility:45|Stamina:22	
55116	Raka'shishi, Spear of the Adrift Hunt	533.56	ok		kara40						Tower of Karazhan	K40	AP:448|Agility:31|Stamina:41	AP:448|Agility:31|Stamina:41	
22798	Might of Menethil	519.06	ok		naxx						Naxxramas	Naxx	AP:406|Strength:20|Crit:2|Stamina:46	AP:406|Strength:20|Crit:2|Stamina:46	
33305	Vor’ethil, the Broken Shadow	458.48	ok		th						Ursol	Ursol	AP:294|Strength:52|Haste:2	AP:294|Strength:52|Haste:2	
23039	The Eye of Nerub	446.2	ok		naxx						Naxxramas	Naxx	AP:322|Haste:2|Agility:45|Stamina:22	AP:322|Haste:2|Agility:45|Stamina:22	
19357	Herald of Woe	366.36	ok		bwl						Blackwing Lair · Flamegor	BWL	AP:224|Strength:31|Agility:17|Haste:1|Stamina:22	AP:224|Strength:31|Agility:17|Haste:1|Stamina:22	
21635	Barb of the Sand Reaver	351.16	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:238|Agility:41|Stamina:31	AP:238|Agility:41|Stamina:31	
33150	Yoxtez, Black Breath of the Dragonflight	336.96	ok		ony						Onyxia's Lair	Ony	AP:224|Agility:36|Haste:1|Stamina:33	AP:224|Agility:36|Haste:1|Stamina:33	
61650	Jadestone Skewer	303.64	ok		es						Quest: The Claw of Erennius	ES	AP:196|Agility:39|Stamina:27	AP:196|Agility:39|Stamina:27	
84503	Nature's Gift	302.64	ok		es						Emerald Sanctum	ES	AP:168|Strength:28|Agility:22|Stamina:25|Dodge:1	AP:168|Strength:28|Agility:22|Stamina:25|Dodge:1	
19358	Draconic Maul	271.54	ok		bwl						Blackwing Lair · Trash Mobs	BWL	AP:140|Strength:27|Crit:2|Stamina:19	AP:140|Strength:27|Crit:2|Stamina:19	
33905	Partisan's Pig Sticker	261.49	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Strength:24|Stamina:36|Crit:1|AP:168	
84603	Rod of the Churning Hourglass	220.2	ok		rep						Reputation · Wardens of Time	Wardens of Time	AP:112|Strength:15|Agility:15|Haste:2|Stamina:16	AP:112|Strength:15|Agility:15|Haste:2|Stamina:16	
18803	Finkle's Lava Dredger	210	ok		mc						Molten Core · Majordomo Executus	MC	AP:210|Stamina:25	AP:210|Stamina:25	
19167	Blackfury	206.53	ok		dungeon						Blackrock Depths	Blackrock Depths	AP:84|Strength:35|Crit:1|Stamina:15	AP:84|Strength:35|Crit:1|Stamina:15	
55495	Zandalar Predator's Glaive	205.8	ok		world						Cla'ckora	Cla'ckora	Stamina:23|AP:36|Hit:2	Stamina:23|AP:36|Hit:2	
83440	Boneshatter Maul	192.53	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:70|Strength:35|Crit:1	AP:70|Strength:35|Crit:1	
50429	Spear of the Endless Hunt	183.98	ok		dungeon						The Black Morass · Antnormi	The Black Morass	AP:122|Hit:1|Crit:1	AP:122|Hit:1|Crit:1	
19944	Nat Pagle's Fish Terminator	178.24	ok		zg						Zul'Gurub	ZG	AP:70|Strength:41|Stamina:19	AP:70|Strength:41|Stamina:19	
19946	Tigule's Harpoon	175.7	ok		zg						Zul'Gurub	ZG	AP:112|Hit:2|Stamina:20	AP:112|Hit:2|Stamina:20	
83461	Cryptkeeper's Pike	167.85	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:70|Strength:25|Hit:1	AP:70|Strength:25|Hit:1	
81369	Blade of the Blademaster	161.14	ok		rare						Rare spawn · Blademaster Kargron	Rare spawn	AP:56|Strength:17|Crit:2|Stamina:17	AP:56|Strength:17|Crit:2|Stamina:17	
80538	Quel'dorei Ranger's Spear	150.13	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:120|Crit:1|Stamina:8	AP:120|Crit:1|Stamina:8	
80531	Quel'dorei Guardian's Warhammer	150.1	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
80631	Revantusk Watcher's Maul	150.1	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
80638	Revantusk Shadow Hunter's Striker	150.1	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
61044	Gavel of the Northwind	147.53	ok		dungeon						The Black Morass	The Black Morass	AP:84|Strength:12|Hit:1|Armor:250|Stamina:14	AP:84|Strength:12|Hit:1|Armor:250|Stamina:14	
20696	Crystal Spiked Maul	144.5	ok		rare						World drop	Rare spawn	Strength:16|Crit:2|AP:42	Strength:16|Crit:2|AP:42	
55100	Checkmate	137.6	ok		kara40						Tower of Karazhan	K40	Agility:40|Stamina:25|Haste:2	Agility:40|Stamina:25|Haste:2	
60498	Halberd of the Bronze Defender	133.36	ok		dungeon						The Black Morass	The Black Morass	AP:70|Strength:24|Stamina:6	AP:70|Strength:24|Stamina:6	
22314	Huntsman's Harpoon	110.6	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Agility:35|AP:14	Agility:35|AP:14	
19323	The Unstoppable Force	110.4	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Strength:19|Stamina:15|Crit:2	Strength:19|Stamina:15|Crit:2	
41076	Aspect of Seradane	109.1	ok		es						Emerald Sanctum	ES	Agility:28|Hit:1	Agility:28|Hit:1	
61595	Sharpened Iron Bar	101.6	ok		dungeon						Stormwind Vault	Stormwind Vault	Strength:15|Stamina:16|Hit:1|Crit:1	Strength:15|Stamina:16|Hit:1|Crit:1	
33901	Partisan's Pulverizer	93.49	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Strength:24|Stamina:36|Crit:1	
11921	Impervious Giant	92.1	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:30|Hit:1|Crit:2	Armor:30|Hit:1|Crit:2	
13056	Frenzied Striker	90.9	ok		rare						World drop	Rare spawn	Hit:2|Haste:2	Hit:2|Haste:2	
18725	Peacemaker	86.1	ok		dungeon						Stratholme	Stratholme	Crit:1|AP:56	Crit:1|AP:56	
18481	Skullcracking Mace	85.7	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Strength:22|Agility:10	Strength:22|Agility:10	
13167	Fist of Omokk	76.56	ok		dungeon						Lower Blackrock Spire · Omokk	LBRS	Strength:29|Stamina:12	Strength:29|Stamina:12	
13372	Slavedriver's Cane	76.56	ok		dungeon						Stratholme · Ramstein the Gorger	Stratholme	Strength:29|Stamina:12	Strength:29|Stamina:12	
55504	Anchor of the Wavecutter	66.2	ok		world						World boss · Cla'ckora	Cla'ckora	Strength:13|Intellect:11|Hit:1|SpellPower:32	Strength:13|Intellect:11|Hit:1|SpellPower:32	
61277	Fist of the Forgotten Order	66	ok		kara10						Lower Karazhan Halls	K10	Strength:25|Stamina:10	Strength:25|Stamina:10	
9449	Manual Crowd Pummeler	56.04	ok		dungeon						Gnomeregan · Crowd Pummeler 960	Gnomeregan	Strength:16|Agility:5	Strength:16|Agility:5	
61030	The Murkfisher	54	ok		dungeon						The Black Morass	The Black Morass	Strength:10|Agility:10|Stamina:15	Strength:10|Agility:10|Stamina:15	
61534	Fisher's Harpoon	49.7	ok		rare						Rare Mobs	Rare spawn	Agility:18|Stamina:16	Agility:18|Stamina:16	
12796	Hammer of the Titans	39.6	ok		dungeon						Stratholme	Stratholme	Strength:15	Strength:15	
11803	Force of Magma	37	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:14	Strength:14	
17182	Sulfuras, Hand of Ragnaros	31.7	ok		mc						Molten Core	MC	Strength:12|Stamina:12	Strength:12|Stamina:12	
60413	The Cruel Blade	30.1	ok		dungeon						Stormwind Vault	Stormwind Vault	Stamina:18|Crit:1	Stamina:18|Crit:1	
17073	Earthshaker	22	ok		mc						Molten Core	MC	AP:22	AP:22	
33140	Draenethyst Juggernaut	16.6	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	Agility:6|Stamina:7	Agility:6|Stamina:7	
40080	Thunderforge Lance	13.2	ok		dungeon						Maraudon	Maraudon	Strength:5	Strength:5	
943	Warden Staff	0	ok		rare						World drop	Rare spawn	Armor:260|Stamina:11|Defense:10	Armor:260|Stamina:11|Defense:10	
12776	Enchanted Battlehammer	63.7	ok		crafted					3	Crafted · Blacksmithing (pattern: Stratholme)	Crafted	Stamina:12|Dodge:1|Hit:2	Stamina:12|Dodge:1|Hit:2	
13047	Twig of the World Tree	36.96	ok		rare					3	World drop	Rare spawn	Strength:14|Stamina:21|Spirit:12	Strength:14|Stamina:21|Spirit:12	
18531	Unyielding Maul	28	ok		dungeon					3	Dire Maul (North) · Tribute Run	Dire Maul (North)	Armor:250|Stamina:12|Defense:8|AP:28	Armor:250|Stamina:12|Defense:8|AP:28	
20660	Stonecutting Glaive	109.68	ok		rep					3	Event · Abyssal Council	Abyssal Council	Strength:29|Agility:12	Strength:29|Agility:12	
21703	Hammer of Ji'zhi	42.24	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Strength:16|Stamina:26|Intellect:22|SpellPower:30	Strength:16|Stamina:26|Intellect:22|SpellPower:30	
21806	Gavel of Qiraji Authority	39.6	ok		aq20					3	Ruins of Ahn'Qiraj · Captain Qeez	AQ20	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	
22208	Lavastone Hammer	26.4	ok		dungeon					3	Blackrock Depths · Magmus	Blackrock Depths	Strength:10|Stamina:14|Intellect:12|SpellPower:20	Strength:10|Stamina:14|Intellect:12|SpellPower:20	
22801	Spire of Twilight	27.2	ok		naxx					4	Naxxramas · Thaddius	Naxx	Stamina:24|Intellect:30|Haste:2|MP5:8|Healing:178	Stamina:24|Intellect:30|Haste:2|MP5:8|Healing:178	
22809	Maul of the Redeemed Crusader	13.6	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Stamina:29|Intellect:20|Haste:1|SpellPower:40	Stamina:29|Intellect:20|Haste:1|SpellPower:40	
55037	Gryphon Tamer Longstaff	78.92	ok	A	rep					3	Reputation · Wildhammer Clan	Wildhammer Clan	Agility:17|Stamina:12|AP:32	Agility:17|Stamina:12|AP:32	
60383	Fleetmaster's Cane	24.84	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Agility:9|Stamina:7|Intellect:27|Spirit:21	Agility:9|Stamina:7|Intellect:27|Spirit:21	
61208	Staff of the Dreamer	13.6	ok		es					4	Emerald Sanctum · Solnius 1	ES	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	
61532	Grand Slammer	68.64	ok		rare					3	Rare spawn · Margon the Mighty	Rare spawn	Strength:26	Strength:26	
83262	Scarlet Wanderer's Hammer	47.52	ok		rare					3	Rare spawn · Crusader Larsarius	Rare spawn	Strength:18|Stamina:8|Intellect:12|Healing:20	Strength:18|Stamina:8|Intellect:12|Healing:20	
13393	Malown's Slam	0	ok		dungeon					3	Stratholme	Stratholme			
14531	Frightskull Shaft	0	ok		dungeon					3	Scholomance	Scholomance			
19874	Halberd of Smiting	0	ok		zg					4	Zul'Gurub	ZG			
19963	Pitchfork of Madness	0	ok		zg					3	Zul'Gurub	ZG			
#R
#S	1H Weapon	1
55276	Forgotten Raven's Mallet	392	ok		kara40						Tower of Karazhan	K40	AP:392|Armor:130|Stamina:15|Dodge:1	AP:392|Armor:130|Stamina:15|Dodge:1	
22988	The End of Dreams	322	ok		naxx						Naxxramas · Grobbulus	Naxx	AP:322|Stamina:13	AP:322|Stamina:13	
21268	Blessed Qiraji War Hammer	306.4	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:280|Strength:10|Armor:70|Stamina:12|Defense:8	AP:280|Strength:10|Armor:70|Stamina:12|Defense:8	
20580	Hammer of Bestial Fury	244.32	ok		wbl						World boss · Ysondre	Ysondre	AP:210|Strength:13|Armor:100|Stamina:13	AP:210|Strength:13|Armor:100|Stamina:13	
21407	Mace of Unending Life	239.08	ok		aq20						Ruins of Ahn'Qiraj · Moam	AQ20	AP:196|Strength:9|Agility:7|Armor:50|Stamina:10|Dodge:1	AP:196|Strength:9|Agility:7|Armor:50|Stamina:10|Dodge:1	
51797	Claw of the Wildshifter	179.6	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	AP:140|Strength:15|Armor:60|Stamina:6	AP:140|Strength:15|Armor:60|Stamina:6	
55115	Riftcarver's Implement	132.3	ok		kara40						Tower of Karazhan	K40	Strength:12|Agility:14|Crit:1|Hit:1	Strength:12|Agility:14|Crit:1|Hit:1	
22802	Kingsfall	106.1	ok		naxx						Naxxramas	Naxx	Agility:16|Crit:1|Hit:1	Agility:16|Crit:1|Hit:1	
22804	Maexxna's Fang	105.9	ok		naxx						Naxxramas	Naxx	Strength:10|Agility:10|AP:20|Hit:1	Strength:10|Agility:10|AP:20|Hit:1	
23044	Harbinger of Doom	84.1	ok		naxx						Naxxramas	Naxx	Agility:8|Stamina:8|Crit:1|Hit:1	Agility:8|Stamina:8|Crit:1|Hit:1	
22808	The Castigator	84	ok		naxx						Naxxramas	Naxx	Stamina:11|Crit:1|Hit:1|AP:22	Stamina:11|Crit:1|Hit:1|AP:22	
21244	Blessed Qiraji Pugio	80	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:7|Crit:1|Hit:1|AP:18	Stamina:7|Crit:1|Hit:1|AP:18	
19365	Claw of the Black Drake	64.5	ok		bwl						Blackwing Lair	BWL	Strength:13|Stamina:7|Crit:1	Strength:13|Stamina:7|Crit:1	
84600	Blackthorn's Blackjack	63.5	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:12|Hit:1	Strength:12|Hit:1	
22384	Persuader	62	ok		crafted						Crafted · Blacksmithing	Crafted	Hit:1|Crit:1	Hit:1|Crit:1	
58257	Noble's Letter Opener	60.5	ok		rep						Reputation · Shen'dralar	Shen'dralar	Agility:11|Stamina:7|Crit:1	Agility:11|Stamina:7|Crit:1	
55347	Thunderfall, Stormhammer of the Chief Thane	60.3	ok		kara40						Tower of Karazhan	K40	Crit:2	Crit:2	
21522	Shadowsong's Sorrow	59.6	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:9|Agility:13|Stamina:14	Strength:9|Agility:13|Stamina:14	
19859	Fang of the Faceless	58.1	ok		zg						Zul'Gurub	ZG	Crit:1|AP:28	Crit:1|AP:28	
83445	Marrowclaw Knuckles	57.1	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Strength:7|Agility:14	Strength:7|Agility:14	
81004	Sandswept Obsidian Dagger	55.9	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Hit:1|AP:24	Hit:1|AP:24	
33908	Partisan's Bludgeon	54.13	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
33911	Partisan's Right Claw	54.13	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
33914	Partisan's Razor	54.13	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
61740	Claw of Senthos	54.1	ok		es						Emerald Sanctum	ES	Stamina:5|Crit:1|AP:24	Stamina:5|Crit:1|AP:24	
18805	Core Hound Tooth	52.1	ok		mc						Molten Core	MC	Stamina:9|Crit:1|AP:22	Stamina:9|Crit:1|AP:22	
21715	Sand Polished Hammer	50.1	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Stamina:9|Crit:1|AP:20	Stamina:9|Crit:1|AP:20	
55041	Wildhammer Stormcaller	48.6	ok	A	rep						Reputation · Wildhammer Clan	Wildhammer Clan	Strength:7|Stamina:11|Crit:1	Strength:7|Stamina:11|Crit:1	
22317	Lefty's Brass Knuckle	46.3	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:5|Agility:12	Strength:5|Agility:12	
80528	Quel'dorei Assassin's Kris	43.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80530	Quel'dorei Guardian's Mace	43.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80628	Revantusk Stalker's Kris	43.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80630	Revantusk Watcher's Mace	43.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
58216	Hansel's Gavel	42.2	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Strength:16	Strength:16	
33312	The Herald of Nightmares	41.2	ok		th						Timbermaw Hold	Timbermaw Hold	Agility:10|Haste:1	Agility:10|Haste:1	
12783	Heartseeker	40.7	ok		dungeon						Stratholme	Stratholme	Strength:4|Crit:1	Strength:4|Crit:1	
55494	The Abyssal Pincer	40.7	ok		world						Cla'ckora	Cla'ckora	Strength:4|Stamina:5|Crit:1	Strength:4|Stamina:5|Crit:1	
19104	Stormstrike Hammer	39.6	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Strength:15	Strength:15	
60410	Willbreaker	38.8	ok		dungeon						Stormwind Vault · Black Bride	Stormwind Vault	Strength:4|Agility:3|Intellect:4|AP:20	Strength:4|Agility:3|Intellect:4|AP:20	
19542	Scout's Blade	38.6	ok	H	pvp	p					Warsong Gulch	Honor	Agility:14|Stamina:7	Agility:14|Stamina:7	
19546	Sentinel's Blade	38.6	ok		pvp	p					Warsong Gulch	Honor	Agility:14|Stamina:7	Agility:14|Stamina:7	
83446	Venom's Touch	38.4	ok		dungeon						Karazhan Crypt · Hivaxxis	Karazhan Crypt	Strength:2|Agility:12	Strength:2|Agility:12	
21126	Death's Sting	38	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:10|AP:38	Stamina:10|AP:38	
19346	Dragonfang Blade	35.9	ok		bwl						Blackwing Lair	BWL	Agility:13|Stamina:13	Agility:13|Stamina:13	
20578	Emerald Dragonfang	35.9	ok		wbl						Emerald Dragons	Emerald Dragons	Agility:13	Agility:13	
61001	Claw of the Infinite	33.1	ok		rep						Reputation · Wardens of Time	Wardens of Time	Agility:12|Stamina:7	Agility:12|Stamina:7	
11964	Swiftstrike Cudgel	31.9	ok		dungeon						Blackrock Depths	Blackrock Depths	Hit:1	Hit:1	
19896	Thekal's Grasp	30.1	ok		zg						Zul'Gurub	ZG	Stamina:13|Crit:1	Stamina:13|Crit:1	
22322	The Jaw Breaker	30.1	ok		dungeon						Lower Blackrock Spire	LBRS	Crit:1	Crit:1	
33242	Claw of Reckless Abandon	30.1	ok		th						Timbermaw Hold	Timbermaw Hold	Crit:1	Crit:1	
81360	Claw of Taranassz	30.1	ok		rare						Rare spawn · Tarangos	Rare spawn	SpellCrit:1|Crit:1	SpellCrit:1|Crit:1	
13368	Bonescraper	30	ok		dungeon						Stratholme	Stratholme	AP:30	AP:30	
5267	Scarlet Kris	27.6	ok		rare						World drop	Rare spawn	Agility:10|Stamina:10	Agility:10|Stamina:10	
19099	Glacial Blade	27.6	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Agility:10	Agility:10	
19100	Electrified Dagger	27.6	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Agility:10	Agility:10	
13006	Mass of McGowan	26.4	ok		rare						World drop	Rare spawn	Strength:10|Stamina:10	Strength:10|Stamina:10	
60416	Skull of Grarr	26.4	ok		dungeon						Stormwind Vault	Stormwind Vault	Armor:80|Strength:10|Stamina:8	Armor:80|Strength:10|Stamina:8	
21837	Anubisath Warhammer	26	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:7|AP:26	Stamina:7|AP:26	
60003	Remnants of an Old God	26	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:13|AP:26	Stamina:13|AP:26	
81372	The Black Claw	24.8	ok		rare						Rare spawn · Xalvic Blackclaw	Rare spawn	Agility:9	Agility:9	
13204	Bashguuder	23.8	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:9	Strength:9	
19335	Spineshatter	23.8	ok		bwl						Blackwing Lair	BWL	Strength:9|Stamina:13|Defense:4	Strength:9|Stamina:13|Defense:4	
61541	Letashaz's Right Claw	16	ok		rare						Rare Mobs	Rare spawn	AP:16	AP:16	
11805	Rubidium Hammer	13.2	ok		dungeon						Blackrock Depths · Bael Gar	Blackrock Depths	Armor:120|Strength:5	Armor:120|Strength:5	
18203	Eskhandar's Right Claw	11	ok		mc						Molten Core	MC	Agility:4	Agility:4	
868	Ardent Custodian	0	ok		rare						World drop	Rare spawn	Armor:100|Defense:5	Armor:100|Defense:5	
18044	Hurley's Tankard	0	ok		dungeon						Blackrock Depths · Guzzler	Blackrock Depths	Stamina:12	Stamina:12	
18376	Timeworn Mace	18.48	ok		dungeon					3	Dire Maul (West) · Prince Tortheldrin	Dire Maul (West)	Armor:120|Strength:7|Stamina:11	Armor:120|Strength:7|Stamina:11	
18671	Baron Charr's Sceptre	13.2	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Strength:5	Strength:5	
18683	Hammer of the Vesper	18.48	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Strength:7|Stamina:12	Strength:7|Stamina:12	
18878	Sorcerous Dagger	13.6	ok		mc					4	Molten Core · Lucifron	MC	Stamina:8|Intellect:17|SpellPower:22|Haste:1	Stamina:8|Intellect:17|SpellPower:22|Haste:1	
20657	Crystal Tipped Stiletto	24	ok		rep					3	Event · Abyssal Council	Abyssal Council	Stamina:5|AP:24	Stamina:5|AP:24	
21498	Qiraji Sacrificial Dagger	20	ok		aq20					4	Ruins of Ahn'Qiraj · Kurinnaxx	AQ20	Stamina:15|AP:20	Stamina:15|AP:20	
22404	Willey's Back Scratcher	10	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Stamina:12|AP:10	Stamina:12|AP:10	
24222	The Shadowfoot Stabber	18	ok		rare					3	World drop	Rare spawn	Stamina:8|AP:18	Stamina:8|AP:18	
61063	Rotmaw's Tooth	20	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Stamina:11|AP:20	Stamina:11|AP:20	
61255	Tuning Fork of Charged Lightning	13.6	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Nature:19|Haste:1	Nature:19|Haste:1	
61278	Vampiric Kris	19.32	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Agility:7	Agility:7	
12709	Finkle's Skinner	0	ok		dungeon					3	Upper Blackrock Spire	UBRS			
13218	Fang of the Crystal Spider	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
18758	Specter's Blade	0	ok		dungeon					3	Scholomance	Scholomance			
19961	Gri'lek's Grinder	0	ok		zg					3	Zul'Gurub	ZG			
46603	Dirk of the Beast	0	ok		dungeon					5	Legendary Items	Legendary Items	Stamina:11	Stamina:11	
#R
#S	Off-hand	1
60431	Almanac of Savagery	56.96	ok		dungeon						Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Strength:5|Agility:6|Haste:2|Armor:50|Stamina:12	Strength:5|Agility:6|Haste:2|Armor:50|Stamina:12	
83481	Failsafe Activation Key	56.69	ok		wbl						World boss · Ostarius	Ostarius	Agility:9|Hit:1|Armor:100|Stamina:16|Dodge:1	Agility:9|Hit:1|Armor:100|Stamina:16|Dodge:1	
13385	Tome of Knowledge	43.2	ok		dungeon						Stratholme · Archivist Galford	Stratholme	Strength:8|Agility:8|Stamina:8	Strength:8|Agility:8|Stamina:8	
33282	Fluctuating Rod	43.2	ok		th						Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
55279	Branch of Resolute Defense	33.12	ok		kara40						Tower of Karazhan	K40	Agility:12|Armor:125|Stamina:18|Defense:6|Dodge:1	Agility:12|Armor:125|Stamina:18|Defense:6|Dodge:1	
33266	Archdruid's Protection	31.9	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:110|Stamina:15|Hit:1	Armor:110|Stamina:15|Hit:1	
55244	Gemstone Compendium	30	ok		crafted						Crafted · Jewelcrafting	Crafted	Armor:90|Strength:3|Agility:8|Stamina:6	Armor:90|Strength:3|Agility:8|Stamina:6	
16768	Furbolg Medicine Pouch	0	ok		th						Reputation	Reputation	Stamina:10	Stamina:10	
33260	Sliver of Corrupted Draenethyst	13.6	ok		th					3	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Stamina:10|Haste:1|Healing:31	Stamina:10|Haste:1|Healing:31	
#R
#S	Idol	1
#R
]]
OG_DATA.parts.ench_cat = [[
#G	Head
61081	Gift of ferocity		check		B	
11647	Lesser Arcanum of Voracity (agility)	22.08	ok			Agility:8
11645	Lesser Arcanum of Voracity (strength)	21.12	ok			Strength:8
#G	Neck/Ring
56008	Briliant Opal Gemstone	16.56	ok			Agility:6
56014	Stunning Imperial Gemstone	16.2	ok			Strength:3|Agility:3
56015	Azerothian Ruby Gemstone	15.84	ok			Strength:6
56056	Burning star Gemstone	13.2	ok			Strength:5
#G	Shoulders
23548	Might of the scourge	56.13	ok	naxx	B	AP:26|Crit:1
20077	Zandalar Signet of Might	30	ok		B	AP:30
61437	Sigil of Quickness	27.2	ok			Haste:2
61438	Sigil of penetration	20	ok			Armor Pen:40
#G	Cloak
	Enchant Cloak - Lesser Agility	8.28	ok		B	Agility:3
#G	Chest
	Enchant Chest - Greater Stats	21.6	ok		B	Strength:4|Agility:4
	Enchant Chest - Stats	16.2	ok			Strength:3|Agility:3
#G	Wrists
	Enchant Bracer - Vampirism		ok			
	Enchant Bracer - Superior Strength	23.76	ok		B	Strength:9
	Enchant Bracer - Greater Agility	19.32	ok			Agility:7
	Enchant Bracer - Greater Strength	18.48	ok			Strength:7
#G	Gloves
	Enchant Gloves - Superior Agility	41.4	ok	aq40	B	Agility:15
	Enchant Gloves - Major Strength	23.76	ok		B	Strength:9
	Enchant Gloves - Greater Agility	19.32	ok			Agility:7
	Enchant Gloves - Greater Strength	18.48	ok			Strength:7
	Enchant Gloves - Minor Haste	13.6	ok			Haste:1
#G	Waist
61782	Mithril Belt Buckle	16.56	ok		B	Agility:6
61781	Iron Belt buckle	12.5	ok			Armor Pen:25
#G	Legs
11647	Lesser Arcanum of Voracity (agility)	22.08	ok		B	Agility:8
11645	Lesser Arcanum of Voracity (strength)	21.12	ok			Strength:8
92005	Invocation of Shattering	20	check		B	Armor Pen:40
18329	Lesser Arcanum of Rapidity	13.6	ok			Haste:1
#G	Boots
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Vampirism		ok			
	Enchant Boots - Greater Agility	19.32	ok		B	Agility:7
	Enchant Boots - Agility	13.8	ok			Agility:5
#G	2H Weapon
	Enchant 2H Weapon - Agility	69	ok		B	Agility:25
6043	Iron counterweight	40.8	ok			Haste:3
#G	1H Weapon
	Enchant Weapon - Agility	41.4	ok		B	Agility:15
	Enchatn Weapon - Strength	39.6	ok			Strength:15
]]
OG_DATA.parts.sheet_bear = [[
#S	Head	1
55119	Forgotten Hide Helm	332.32	ok		kara40						Tower of Karazhan	K40	Strength:35|Agility:22|Crit:2|Armor:366|Stamina:22	Strength:35|Agility:22|Crit:2|Armor:366|Stamina:22	
33386	Guile of the Ursa	265.74	ok		th						Chieftain Partath	Chieftain Partath	Strength:21|Agility:25|Hit:1|Haste:1|Armor:183|Stamina:26	Strength:21|Agility:25|Hit:1|Haste:1|Armor:183|Stamina:26	
47354	Stormrage Helmet	243.34	ok		ony						Onyxia's Lair	Ony	Strength:15|Agility:19|Hit:1|Crit:1|Armor:183|Stamina:25|Defense:7	Strength:15|Agility:19|Hit:1|Crit:1|Armor:183|Stamina:25|Defense:7	
33314	Eyes of the Sightless	236	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:196|Strength:19|Agility:23|Stamina:19|Crit:2	Armor:196|Strength:19|Agility:23|Stamina:19|Crit:2	
47381	Dreamwalker Helmet	235.89	ok		naxx						Naxxramas	Naxx	Armor:265|Stamina:31|Defense:9|AP:40|Hit:1|Dodge:1	Armor:265|Stamina:31|Defense:9|AP:40|Hit:1|Dodge:1	
83436	Bloody Gladiator's Headband	231.9	ok		pvp	p					Blood Ring	Honor	Armor:219|Strength:22|Agility:19|Stamina:37|Dodge:2	Armor:219|Strength:22|Agility:19|Stamina:37|Dodge:2	
21693	Guise of the Devourer	228.93	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:17|Agility:19|Armor:250|Stamina:36|Dodge:1	Strength:17|Agility:19|Armor:250|Stamina:36|Dodge:1	
47367	Genesis Helmet	223.6	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:15|Agility:22|Hit:1|Crit:1|Armor:192|Stamina:14	Strength:15|Agility:22|Hit:1|Crit:1|Armor:192|Stamina:14	
47402	Helmet of the Talon	218.56	ok		kara40						Tower of Karazhan	K40	Strength:21|Agility:27|Crit:1|Armor Pen:40|Armor:209|Stamina:16	Strength:21|Agility:27|Crit:1|Armor Pen:40|Armor:209|Stamina:16	
51788	Visage of the Forgotten	217.14	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	Strength:18|Agility:25|Hit:1|Armor:163|Stamina:22	Strength:18|Agility:25|Hit:1|Armor:163|Stamina:22	
21455	Southwind Helm	204.9	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:21|Agility:24|Hit:1|Armor:164|Stamina:14	Strength:21|Agility:24|Hit:1|Armor:164|Stamina:14	
65026	Depthstalker Helm	199.27	ok		crafted						Crafted · Leatherworking	Crafted	Strength:14|Agility:14|Hit:1|Crit:1|Armor:163|Stamina:14	Strength:14|Agility:14|Hit:1|Crit:1|Armor:163|Stamina:14	
21614	Wormhide Protector	197.84	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:24|Armor:192|Stamina:26	Strength:18|Agility:24|Armor:192|Stamina:26	
22718	Blooddrenched Mask	194.6	ok		zg						Zul'Gurub	ZG	Armor:153|Agility:22|Stamina:17|Hit:2	Armor:153|Agility:22|Stamina:17|Hit:2	
19945	Foror's Eyepatch	190.2	ok		zg						Zul'Gurub	ZG	AP:44|Crit:2|Armor:160|Stamina:19	AP:44|Crit:2|Armor:160|Stamina:19	
61260	Flamescorched Hood	187.99	ok		kara10						Lower Karazhan Halls	K10	Strength:15|Agility:20|Crit:1|Armor:163|Stamina:20|Dodge:1	Strength:15|Agility:20|Crit:1|Armor:163|Stamina:20|Dodge:1	
33530	Combatant's Dragonhide Helmet	187.92	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:158|Strength:13|Agility:14|Stamina:27|Intellect:10|Crit:1	
20623	Circlet of Restless Dreams	181.67	ok		wbl						World boss · Emeriss	Emeriss	Agility:24|Armor:183|Stamina:38	Agility:24|Armor:183|Stamina:38	
61060	Thornweave Mask	177.73	ok		dungeon						The Black Morass	The Black Morass	Strength:15|Hit:1|Crit:1|Armor:151|Stamina:15|Dodge:1	Strength:15|Hit:1|Crit:1|Armor:151|Stamina:15|Dodge:1	
60436	Sightless Leather Hood	177.58	ok		dungeon						Stormwind Vault	Stormwind Vault	Agility:17|Hit:1|Crit:1|Armor:143|Stamina:19	Agility:17|Hit:1|Crit:1|Armor:143|Stamina:19	
47338	Cenarion Helmet	176.37	ok		mc						Molten Core	MC	Strength:19|Agility:14|Crit:1|Armor:163|Stamina:15	Strength:19|Agility:14|Crit:1|Armor:163|Stamina:15	
13404	Mask of the Unforgiven	167.96	ok		dungeon						Stratholme	Stratholme	Hit:2|Crit:1|Armor:132|Stamina:12	Hit:2|Crit:1|Armor:132|Stamina:12	
33225	Assassins’ Hood	159.7	ok		pvp	p					Blood Ring	Honor	Armor:147|Stamina:18|Crit:2|AP:20	Armor:147|Stamina:18|Crit:2|AP:20	
82951	X-52 Stealth Ocular Implants	158.1	ok		dungeon						The Black Morass	The Black Morass	Armor:143|Strength:10|Agility:15|Stamina:18|Crit:1	Armor:143|Strength:10|Agility:15|Stamina:18|Crit:1	
55522	Ethereal Helmet	154.6	ok		crafted						Crafted · Leatherworking	Crafted	Armor:172|Agility:18|Stamina:18|AP:30	Armor:172|Agility:18|Stamina:18|AP:30	
33128	Wolfsong's Cowl	147.5	ok		rep						Reputation · Earthen Ring	Earthen Ring	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	
16707	Shadowcraft Cap	146.13	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Strength:13|Agility:20|Armor:141|Stamina:18	Strength:13|Agility:20|Armor:141|Stamina:18	
23020	Polar Helmet	145.7	ok		naxx						Naxxramas · Gothik the Harvester	Naxx	Armor:196|Agility:18|Stamina:24	Armor:196|Agility:18|Stamina:24	
18698	Tattered Leather Hood	143.1	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Agility:10|Hit:1|Armor:130|Stamina:22	Agility:10|Hit:1|Armor:130|Stamina:22	
12587	Eye of Rend	142.79	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:13|Crit:2|Armor:143|Stamina:7	Strength:13|Crit:2|Armor:143|Stamina:7	
11925	Ghostshroud	139.39	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:12|Agility:19|Armor:132|Stamina:18	Strength:12|Agility:19|Armor:132|Stamina:18	
14539	Bone Ring Helm	133.58	ok		dungeon						Scholomance · Rattlegore	Scholomance	Armor:141|Stamina:30|Strength:6|Agility:5	Armor:141|Stamina:30|Strength:6|Agility:5	
11735	Ragefury Eyepatch	128.2	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:132|Strength:6|Stamina:9|Crit:2	Armor:132|Strength:6|Stamina:9|Crit:2	
19998	Bloodvine Lens	126.5	ok		rep						Zandalar Tribe	Zandalar Tribe	Armor:147|Stamina:12|Crit:2	Armor:147|Stamina:12|Crit:2	
60612	Mixologist Goggles	126.22	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Agility:12|Hit:1|Armor:116|Stamina:15	Agility:12|Hit:1|Armor:116|Stamina:15	
9479	Embrace of the Lycan	123.74	ok		dungeon						Zul'Farrak	Zul'Farrak	Armor:118|Stamina:16|AP:32|Strength:8	Armor:118|Stamina:16|AP:32|Strength:8	
16983	Molten Helm	122.79	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:156|Stamina:16|Agility:23	Armor:156|Stamina:16|Agility:23	
58200	Eyes of the Beholder	122.79	ok		dungeon						Stormwrought Ruins	Stormwrought Ruins	Strength:11|Agility:9|Haste:1|Armor:102|Stamina:11	Strength:11|Agility:9|Haste:1|Armor:102|Stamina:11	
60414	Blademaster's Blindfold	121.4	ok		dungeon						Stormwind Vault	Stormwind Vault	Armor:147|Agility:9|Stamina:15|Crit:1	Armor:147|Agility:9|Stamina:15|Crit:1	
83265	Demon Hunter's Blindfold	111.26	ok		rare						Rare spawn · Zareth Terrorblade	Rare spawn	Agility:10|Hit:1|Crit:1|Armor:62|Stamina:6	Agility:10|Hit:1|Crit:1|Armor:62|Stamina:6	
83491	Swashbuckler Captain's Hat	109.7	ok		dungeon						Bloodsail Buccaneers	Bloodsail Buccaneers	Armor:109|Stamina:15|Agility:9|Haste:1	Armor:109|Stamina:15|Agility:9|Haste:1	
18325	Felhide Cap	107.99	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Agility:21|Armor:134|Stamina:14	Agility:21|Armor:134|Stamina:14	
83244	Freebooter's Pirate Hat	107.26	ok		rare						World drop (many creatures)	Rare spawn	AP:8|Strength:8|Agility:16|Armor:118|Stamina:8	AP:8|Strength:8|Agility:16|Armor:118|Stamina:8	
22759	Bramblewood Helm	103.3	ok		crafted						Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:156|Agility:12|Stamina:15	Armor:156|Agility:12|Stamina:15	
60258	Crown of Corruption	99.52	ok		dungeon						The Crescent Grove	The Crescent Grove	Agility:18|Haste:1|Armor:102|Stamina:5	Agility:18|Haste:1|Armor:102|Stamina:5	
15086	Wicked Leather Headband	99.3	ok		crafted						Crafted · Leatherworking	Crafted	Armor:118|Agility:16|Stamina:16	Armor:118|Agility:16|Stamina:16	
16720	Wildheart Cowl	81.7	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	
81223	Chieftain's Ceremonial Headdress	77.5	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:155|Agility:7|Stamina:7	Armor:155|Agility:7|Stamina:7	
8345	Wolfshead Helm	63.97	ok		crafted						Crafted · Leatherworking	Crafted	Armor:109|Spirit:10|AP:28	Armor:109|Spirit:10|AP:28	
#R
#S	Neck	1
55132	Pendant of Purified Demon's Blood	136.66	ok		kara40						Tower of Karazhan	K40	Stamina:27|Defense:11|Hit:2	Stamina:27|Defense:11|Hit:2	
33329	Dreambark Amulet	117.68	ok		th						Ursol	Ursol	Agility:14|Hit:1|Haste:1|Stamina:15	Agility:14|Hit:1|Haste:1|Stamina:15	
23053	Stormrage's Talisman of Seething	104	ok		naxx						Naxxramas	Naxx	AP:26|Crit:2|Stamina:12	AP:26|Crit:2|Stamina:12	
33341	Pendant of Relentless Assault	102.3	ok		es						Timbermaw Hold	ES	Strength:9|Hit:1|Haste:1|Stamina:9	Strength:9|Hit:1|Haste:1|Stamina:9	
83484	Desert Wind Talisman	101.9	check		wbl						World boss · Ostarius	Ostarius	Agility:10|Haste:2|Stamina:15	Agility:10|Haste:2|Stamina:15	
18404	Onyxia Tooth Pendant	100.54	ok		ony						Onyxia's Lair	Ony	Agility:12|Hit:1|Crit:1|Stamina:9	Agility:12|Hit:1|Crit:1|Stamina:9	
55507	Choker of Terminal Arcanum	98.75	ok		kara40						Tower of Karazhan	K40	Agility:15|Haste:2|Stamina:10	Agility:15|Haste:2|Stamina:10	
23023	Sadist's Collar	98.6	ok		naxx						Naxxramas	Naxx	AP:20|Crit:1|Stamina:24	AP:20|Crit:1|Stamina:24	
47407	Choker of the Talon	94.92	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:16|Crit:1|Armor Pen:40	Strength:20|Agility:16|Crit:1|Armor Pen:40	
22732	Mark of C'Thun	93.5	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:24|Defense:10|Hit:1|Dodge:1	Stamina:24|Defense:10|Hit:1|Dodge:1	
20622	Dragonheart Necklace	92.2	ok		wbl						World boss · Emeriss	Emeriss	Strength:10|Stamina:21|Intellect:7|AP:24	Strength:10|Stamina:21|Intellect:7|AP:24	
21664	Barbed Choker	91.8	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:10|Crit:1|AP:44	Stamina:10|Crit:1|AP:44	
21700	Pendant of the Qiraji Guardian	83.83	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:17|Defense:6|Strength:12|Agility:11	Stamina:17|Defense:6|Strength:12|Agility:11	
19377	Prestor's Talisman of Connivery	83.2	ok		bwl						Blackwing Lair	BWL	Agility:30|Hit:1	Agility:30|Hit:1	
22659	Medallion of the Dawn	82.2	ok		naxx						Reputation · Argent Dawn	Naxx	AP:30|Crit:1|Stamina:12	AP:30|Crit:1|Stamina:12	
21809	Fury of the Forgotten Swarm	79.5	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:8|Hit:1|Crit:1	Strength:8|Hit:1|Crit:1	
21506	Pendant of the Shifting Sands	78.84	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Stamina:21|Defense:4|Strength:14	Stamina:21|Defense:4|Strength:14	
19383	Master Dragonslayer's Medallion	78	ok		bwl						Blackwing Lair	BWL	Stamina:24|Defense:7|Agility:14	Stamina:24|Defense:7|Agility:14	
55097	Choker of Chromatic Power	77.61	ok		kara40						Tower of Karazhan · Anomalus	K40	Strength:13|Agility:13|Stamina:13	Strength:13|Agility:13|Stamina:13	
21505	Choker of the Shifting Sands	77.2	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:42|Stamina:16	AP:42|Stamina:16	
22150	Beads of Ogre Might	75.5	ok		dungeon						Lower Blackrock Spire	LBRS	AP:24|Hit:1|Stamina:7	AP:24|Hit:1|Stamina:7	
33271	Pendant of the Bountiful	75	ok		th						Timbermaw Hold	Timbermaw Hold	Strength:12|Stamina:10|Haste:1	Strength:12|Stamina:10|Haste:1	
33213	Teeth Adorned Necklace	74.6	ok		pvp	p					Blood Ring	Honor	Armor:50|Strength:9|Agility:9|Stamina:11	Armor:50|Strength:9|Agility:9|Stamina:11	
19491	Amulet of the Darkmoon	73.83	ok		rep						Reputation · Darkmoon Faire	Darkmoon Faire	Strength:10|Agility:19|Stamina:10	Strength:10|Agility:19|Stamina:10	
35006	Battlecharger's Insignia	72.6	ok		pvp	pT			2,500 honor		Hall of Legends · Akogg Tuskblood · 2500 Honor Points	Honor		Strength:10|Stamina:23	
81263	Lost Dark Iron Chain	71.88	ok		mc						Molten Core	MC	Armor:100|Stamina:16|Defense:8	Armor:100|Stamina:16|Defense:8	
19856	The Eye of Hakkar	65.8	ok		zg						Zul'Gurub	ZG	AP:40|Crit:1	AP:40|Crit:1	
18205	Eskhandar's Collar	63.2	ok		ony						Onyxia's Lair	Ony	Crit:1|Armor Pen:30|Stamina:17|Dodge:1	Crit:1|Armor Pen:30|Stamina:17|Dodge:1	
61012	Shard of Eternity	59.96	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:8|Agility:8|Armor:30|Stamina:8|Defense:5	Strength:8|Agility:8|Armor:30|Stamina:8|Defense:5	
22340	Pendant of Celerity	59.65	ok		dungeon						Upper Blackrock Spire	UBRS	Agility:15|Hit:1	Agility:15|Hit:1	
17782	Talisman of Binding Shard	58.76	ok		mc						Molten Core	MC	Strength:13|Agility:8|Stamina:8	Strength:13|Agility:8|Stamina:8	
83234	Voidclaw Choker	56.6	ok		wbl						World boss · Concavius	Concavius	Strength:14|Crit:1	Strength:14|Crit:1	
42195	Ceremonial Furbolg Pendant	55.8	ok		crafted						Crafted · Jewelcrafting	Crafted	Agility:8|Stamina:18|Defense:8	Agility:8|Stamina:18|Defense:8	
20695	Abyssal War Beads	53	ok		rare						World drop	Rare spawn	Stamina:15|AP:20	Stamina:15|AP:20	
22981	Gluth's Missing Collar	52.8	ok		naxx						Naxxramas	Naxx	Stamina:24	Stamina:24	
17065	Medallion of Steadfast Might	52.08	ok		mc						Molten Core · Magmadar	MC	Stamina:13|Defense:8|Strength:9|Dodge:1	Stamina:13|Defense:8|Strength:9|Dodge:1	
17044	Will of the Martyr	52	ok		dungeon						Stratholme	Stratholme	AP:30|Stamina:10	AP:30|Stamina:10	
19538	Sentinel's Medallion	51.52	pvp		pvp	p	Battle Healer's / Outrider's equivalent (Warsong)		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Agility:16|Stamina:12	Agility:16|Stamina:12	
19534	Scout's Medallion	51.5	ok	H	pvp	p					Warsong Gulch	Honor	Agility:16|Stamina:12	Agility:16|Stamina:12	
60569	Taskmaster's Tag	51.25	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Armor:75|Stamina:11|Defense:5	Armor:75|Stamina:11|Defense:5	
17111	Blazefury Medallion	51.2	ok		world						Lord Kazzak	Lord Kazzak	Agility:13|Stamina:14	Agility:13|Stamina:14	
19095	Frostwolf Legionnaire's Pendant	51	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Stamina:15|AP:18	Stamina:15|AP:18	
19097	Stormpike Soldier's Pendant	51	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Stamina:15|AP:18	Stamina:15|AP:18	
21702	Amulet of Foul Warding	50.4	ok		aq40						Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Stamina:12|AP:24	Stamina:12|AP:24	
11933	Imperial Jewel	47.4	ok		dungeon						Blackrock Depths	Blackrock Depths	Stamina:7|AP:32	Stamina:7|AP:32	
61029	Crocolisk Tooth Necklace	46	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	AP:24|Strength:10	AP:24|Strength:10	
60420	Amulet of Warding	45.1	ok		dungeon						Stormwind Vault · Arc'tiras / Vault Armory Equipment	Stormwind Vault	Armor:50|Stamina:13|Dodge:1	Armor:50|Stamina:13|Dodge:1	
22935	Touch of Frost	44	ok		naxx						Naxxramas	Naxx	Stamina:20	Stamina:20	
12929	Emberfury Talisman	43.4	ok		dungeon						Upper Blackrock Spire · Pyroguard Emberseer	UBRS	Stamina:8|Crit:1	Stamina:8|Crit:1	
21529	Amulet of Shadow Shielding	39.6	ok		aq40						Temple of Ahn'Qiraj · AQ Opening Quest Chain	AQ40	Stamina:18|Spirit:7	Stamina:18|Spirit:7	
33307	Choker of Endless Insomnia	39.6	ok		th						Timbermaw Hold	Timbermaw Hold	Stamina:18	Stamina:18	
61043	Eye of the Abyss	39.6	ok		dungeon						The Black Morass	The Black Morass	Stamina:18	Stamina:18	
61662	Stillward Amulet	37.91	ok		dungeon						Razorfen Downs	Razorfen Downs	Strength:3|Agility:3|Haste:1	Strength:3|Agility:3|Haste:1	
61522	Choker of the Emerald Lord	36.1	ok		es						Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Hit:1|SpellHit:1|SpellPower:28	Hit:1|SpellHit:1|SpellPower:28	
56090	Spellweaver Pendant	33.6	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:6|Agility:6|Stamina:5|Intellect:6	Strength:6|Agility:6|Stamina:5|Intellect:6	
18728	Anastari Heirloom	33	ok		dungeon						Stratholme	Stratholme	Stamina:15	Stamina:15	
33143	Draenethyst Necklace	29.9	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	
11755	Verek's Collar	28.6	ok		dungeon						Blackrock Depths · Verek	Blackrock Depths	Stamina:7|Strength:6	Stamina:7|Strength:6	
83458	Wormheart	27.5	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:50|Stamina:25|Strength:-20	Armor:50|Stamina:25|Strength:-20	
13177	Talisman of Evasion	20.41	ok		dungeon						Lower Blackrock Spire · Voone	LBRS	Agility:13|Dodge:1	Agility:13|Dodge:1	
13091	Medallion of Grand Marshal Morris	20	ok		rare						World drop	Rare spawn	Stamina:7|Defense:10	Stamina:7|Defense:10	
17109	Choker of Enlightenment	46.4	ok		mc					4	Molten Core · Lucifron	MC	Stamina:9|Intellect:10|Spirit:10|SpellPower:16|Haste:1	Stamina:9|Intellect:10|Spirit:10|SpellPower:16|Haste:1	
18381	Evil Eye Pendant	26.77	ok		dungeon					3	Dire Maul (West) · Immol'thar	Dire Maul (West)	Agility:15|Defense:7	Agility:15|Defense:7	
19871	Talisman of Protection	21.74	ok		zg					3	Zul'Gurub · High Priestess Mar'li	ZG	Stamina:8|Defense:9|Dodge:1	Stamina:8|Defense:9|Dodge:1	
19876	Soul Corrupter's Necklace	37.6	ok		zg					4	Zul'Gurub · Hakkar	ZG	Stamina:5|Intellect:13|Spirit:8|SpellHit:1|Haste:1	Stamina:5|Intellect:13|Spirit:8|SpellHit:1|Haste:1	
33302	Forlorn Hope	70.8	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Stamina:8|Intellect:8|Spirit:2|Haste:2	Stamina:8|Intellect:8|Spirit:2|Haste:2	
56072	Pendant of Instability	53.2	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Haste:2	Haste:2	
81374	Trickster's Necklace	20.41	ok		rare					4	Rare spawn · Xalvic Blackclaw	Rare spawn	Agility:13|Intellect:13|SpellPower:8	Agility:13|Intellect:13|SpellPower:8	
83233	Charm of Dark Domination	18.84	ok		wbl					4	World boss · Concavius	Concavius	Agility:12|Intellect:12|SpellPower:11	Agility:12|Intellect:12|SpellPower:11	
#R
#S	Shoulders	1
47403	Shoulderpads of the Talon	262.53	ok		kara40						Tower of Karazhan	K40	Strength:21|Agility:23|Hit:2|Armor:194|Stamina:20	Strength:21|Agility:23|Hit:2|Armor:194|Stamina:20	
83435	Bloody Gladiator's Shoulders	221.6	ok		pvp	p					Blood Ring	Honor	Armor:208|Strength:17|Agility:17|Stamina:24|Hit:1	Armor:208|Strength:17|Agility:17|Stamina:24|Hit:1	
47382	Dreamwalker Shoulderpads	210.78	ok		naxx						Naxxramas	Naxx	Strength:19|Agility:18|Armor:290|Stamina:19|Defense:7|Dodge:1	Strength:19|Agility:18|Armor:290|Stamina:19|Defense:7|Dodge:1	
33387	Burden of the Ursa	205.24	ok		th						Selenaxx Foulheart	Selenaxx Foulheart	Strength:22|Agility:21|Armor Pen:35|Armor:169|Stamina:23	Strength:22|Agility:21|Armor Pen:35|Armor:169|Stamina:23	
47355	Stormrage Shoulderpads	200.12	ok		bwl						Blackwing Lair	BWL	Armor:270|Stamina:21|Defense:5|Strength:17|Agility:16	Armor:270|Stamina:21|Defense:5|Strength:17|Agility:16	
33301	Spaulders of Unresolved Regrets	197.62	ok		th						Ursol	Ursol	Strength:27|Agility:27|Hit:1|Armor:181	Strength:27|Agility:27|Hit:1|Armor:181	
47368	Genesis Shoulderpads	197.1	ok		aq40						Temple of Ahn'Qiraj · Viscidus	AQ40	Strength:17|Agility:22|Haste:1|Armor:172|Stamina:19	Strength:17|Agility:22|Haste:1|Armor:172|Stamina:19	
19389	Taut Dragonhide Shoulderpads	187.25	ok		bwl						Blackwing Lair	BWL	AP:46|Agility:15|Armor:170|Stamina:28	AP:46|Agility:15|Armor:170|Stamina:28	
21665	Mantle of Wicked Revenge	169.2	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:16|Agility:30|Armor:170|Stamina:14	Strength:16|Agility:30|Armor:170|Stamina:14	
20059	Highlander's Leather Shoulders	162.4	pvp	A	rep	p	Defiler's Leather Shoulders		Defilers reputation (Arathi Basin)		Reputation · The League of Arathor	The League of Arathor	AP:32|Agility:9|Armor:219|Stamina:20	AP:32|Agility:9|Armor:219|Stamina:20	
20194	Defiler's Leather Shoulders	162.4	ok		rep						Reputation · The League of Arathor	The League of Arathor	Armor:219|Agility:9|Stamina:20|AP:32	Armor:219|Agility:9|Stamina:20|AP:32	
20689	Abyssal Leather Shoulders	160.24	ok		rep						Abyssal Council	Abyssal Council	Strength:13|Agility:13|Hit:1|Armor:141|Stamina:13	Strength:13|Agility:13|Hit:1|Armor:141|Stamina:13	
15058	Stormshroud Shoulders	156.88	ok		crafted						Crafted · Leatherworking	Crafted	AP:27|Hit:1|Crit:1|Armor:126|Stamina:12	Armor:126|Stamina:12|Crit:1|Hit:1|AP:15	
15058	Stormshroud Shoulders	144.9	ok		crafted						Crafted · Leatherworking	Crafted	Armor:126|Stamina:12|Crit:1|Hit:1|AP:15	Armor:126|Stamina:12|Crit:1|Hit:1|AP:15	
33224	Subterfuge Epaulets	141.9	ok		pvp	p					Blood Ring	Honor	Armor:136|Agility:15|Stamina:17|Hit:1	Armor:136|Agility:15|Stamina:17|Hit:1	
33531	Combatant's Dragonhide Epaulets	141.82	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:146|Strength:11|Agility:12|Stamina:23|Intellect:8	
47339	Cenarion Shoulderpads	141.52	ok		mc						Molten Core	MC	Strength:14|Agility:16|Hit:1|Armor:150	Strength:14|Agility:16|Hit:1|Armor:150	
55523	Ethereal Shoulder Pads	141.4	ok		crafted						Crafted · Leatherworking	Crafted	Armor:159|Stamina:24|Hit:1	Armor:159|Stamina:24|Hit:1	
33279	Pauldrons of Sinister Intent	140.5	ok		th						Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Armor:159|Strength:14|Agility:14|Stamina:16	Armor:159|Strength:14|Agility:14|Stamina:16	
12927	Truestrike Shoulders	138.77	ok		dungeon						Upper Blackrock Spire · Emberseer	UBRS	AP:24|Hit:2|Armor:129	AP:24|Hit:2|Armor:129	
61356	Dreamhide Mantle	138.08	ok		crafted						Crafted · Leatherworking (pattern: Emerald Sanctum)	Crafted	Armor:148|Stamina:12|Strength:20|Agility:12|Dodge:2	Armor:148|Stamina:12|Strength:20|Agility:12|Dodge:2	
21474	Chitinous Shoulderguards	128.68	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:11|Agility:25|Armor:151|Stamina:7	Strength:11|Agility:25|Armor:151|Stamina:7	
20633	Unnatural Leather Spaulders	121.8	ok		wbl						World boss · Taerar	Taerar	Armor:169|Stamina:20|Spirit:10|AP:22	Armor:169|Stamina:20|Spirit:10|AP:22	
61045	Nexus Shoulderpads	121.51	ok		dungeon						The Black Morass	The Black Morass	Armor:174|Stamina:17|Agility:17	Armor:174|Stamina:17|Agility:17	
19689	Blood Tiger Shoulders	120.92	ok		crafted						Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Strength:13|Agility:12|Armor:136|Stamina:13	Strength:13|Agility:12|Armor:136|Stamina:13	
10783	Atal'ai Spaulders	120.89	ok		dungeon						Sunken Temple	Sunken Temple	Armor:193|Stamina:13|Strength:13	Armor:193|Stamina:13|Strength:13	
22941	Polar Shoulder Pads	114.7	ok		naxx						Naxxramas	Naxx	Armor:181|Stamina:25	Armor:181|Stamina:25	
19139	Fireguard Shoulders	114.07	ok		mc						Molten Core	MC	Armor:159|Stamina:28	Armor:159|Stamina:28	
18374	Flamescarred Shoulders	112.67	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Strength:12|Agility:12|Armor:131|Stamina:11	Strength:12|Agility:12|Armor:131|Stamina:11	
12082	Wyrmhide Spaulders	109.49	ok		dungeon						Blackrock Depths · Quest: A Taste of Flame	Blackrock Depths	Armor:113|Hit:2	Armor:113|Hit:2	
22241	Dark Warder's Pauldrons	106.55	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:11|Agility:17|Armor:122|Stamina:7	Strength:11|Agility:17|Armor:122|Stamina:7	
14503	Death's Clutch	102.9	ok		dungeon						Scholomance · Ras Frostwhisper	Scholomance	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	
13358	Wyrmtongue Shoulders	101.67	ok		dungeon						Stratholme	Stratholme	Agility:23|Armor:132|Stamina:10	Agility:23|Armor:132|Stamina:10	
16708	Shadowcraft Spaulders	96.25	ok		dungeon						Stratholme	Stratholme	Agility:22|Armor:127|Stamina:9	Agility:22|Armor:127|Stamina:9	
13257	Demonic Runed Spaulders	94.4	ok		dungeon						Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:126|Strength:12|Stamina:12|Intellect:14	Armor:126|Strength:12|Stamina:12|Intellect:14	
60439	Chieftain's Mantle	93.84	ok		rare						Rare spawn · Kin'Tozo	Rare spawn	Armor:108|Stamina:10|AP:12|Strength:11	Armor:108|Stamina:10|AP:12|Strength:11	
19058	Golden Mantle of the Dawn	92.62	ok		rep						Reputation · Argent Dawn	Argent Dawn	Armor:134|Stamina:22|Dodge:1	Armor:134|Stamina:22|Dodge:1	
13116	Spaulders of the Unseen	92.51	ok		rare						World drop	Rare spawn	Agility:22|Armor:129|Stamina:7	Agility:22|Armor:129|Stamina:7	
11685	Splinthide Shoulders	85.1	ok		dungeon						Blackrock Depths · Eviscerator	Blackrock Depths	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	
61586	Explorer's Shoulders	82.5	ok		rare						Rare Mobs	Rare spawn	Armor:111|Strength:13|Agility:11	Armor:111|Strength:13|Agility:11	
18699	Icy Tomb Spaulders	81.7	ok		dungeon						Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:122|Agility:11|Stamina:11	Armor:122|Agility:11|Stamina:11	
11874	Clouddrift Mantle	81.21	ok		soon						Quest: Ancient Spirit	Quest	Armor:109|Strength:12|Agility:12	Armor:109|Strength:12|Agility:12	
81167	Chieftain's Ceremonial Mantle	76.9	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	
50193	Gravewalker Pauldrons	76.3	ok		dungeon						Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	
81361	Dampener's Pauldrons	66.5	ok		rare						Rare spawn · Tarangos	Rare spawn	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	
33368	Hydracoil Spaulders	69.83	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:131|Intellect:8|Haste:1	Armor:131|Intellect:8|Haste:1	
47397	Mantle of the Talon	115.48	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	
#R
#S	Cloak	1
55515	Felforged Nathrezan Veil	172	ok		kara40						Tower of Karazhan	K40	Armor:74|Strength:15|Agility:29|Stamina:15|Hit:1	Armor:74|Strength:15|Agility:29|Stamina:15|Hit:1	
55095	Cloak of the Bloody Ravager	145.38	ok		kara40						Tower of Karazhan · Anomalus	K40	Strength:18|Haste:2|Armor:66|Stamina:14	Strength:18|Haste:2|Armor:66|Stamina:14	
55274	Chain-Cloak of the Rookguard	141.58	ok		kara40						Tower of Karazhan · King (Chess fight)	K40	Armor:166|Stamina:22|Defense:5|Hit:1|Dodge:1	Armor:166|Stamina:22|Defense:5|Hit:1|Dodge:1	
23030	Cloak of the Scourge	137.49	ok		naxx						Naxxramas	Naxx	AP:30|Hit:1|Armor:63|Stamina:23	AP:30|Hit:1|Armor:63|Stamina:23	
22938	Cryptfiend Silk Cloak	137.11	ok		naxx						Naxxramas	Naxx	Armor:203|Stamina:14|Defense:7|Hit:1|Dodge:1	Armor:203|Stamina:14|Defense:7|Hit:1|Dodge:1	
21701	Cloak of Concentrated Hatred	136.9	ok		aq40						Temple of Ahn'Qiraj	AQ40	Armor:56|Strength:11|Agility:16|Stamina:15|Hit:1	Armor:56|Strength:11|Agility:16|Stamina:15|Hit:1	
51731	Venom Covered Cloak	136.81	check		wbl						World boss · Nerubian Overseer	Nerubian Overseer	Armor:167|Stamina:20|Strength:10|Agility:10	Armor:167|Stamina:20|Strength:10|Agility:10	
83486	Sandstalker's Shroud	123.64	check		wbl						World boss · Ostarius	Ostarius	Agility:19|Hit:1|Armor Pen:25|Armor:57|Stamina:12	Agility:19|Hit:1|Armor Pen:25|Armor:57|Stamina:12	
23045	Shroud of Dominion	122.44	ok		naxx						Naxxramas	Naxx	AP:50|Crit:1|Armor:68|Stamina:11	AP:50|Crit:1|Armor:68|Stamina:11	
20691	Windshear Cape	120.44	ok		rep						Event · Abyssal Council	Abyssal Council	Strength:10|Agility:15|Haste:1|Armor:53|Stamina:14	Strength:10|Agility:15|Haste:1|Armor:53|Stamina:14	
18541	Puissant Cape	120.32	ok		world						Azuregos	Azuregos	AP:40|Hit:1|Armor:54|Stamina:12	AP:40|Hit:1|Armor:54|Stamina:12	
33304	Ironweave Chaincloak	120.2	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:233|Stamina:18|Defense:8	Armor:233|Stamina:18|Defense:8	
21710	Cloak of the Fallen God	119.8	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:11|Agility:26|Armor:66|Stamina:15	Strength:11|Agility:26|Armor:66|Stamina:15	
51734	Shawl of Haunted Memories	115.89	ok		wbl						World boss · Nerubian Overseer	Nerubian Overseer	AP:40|Strength:10|Armor Pen:20|Armor:53|Stamina:12	AP:40|Strength:10|Armor Pen:20|Armor:53|Stamina:12	
21409	Cloak of Unending Life	115.52	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:16|Strength:10|Agility:8|Crit:1|Armor:52|Stamina:10	AP:16|Strength:10|Agility:8|Crit:1|Armor:52|Stamina:10	
17102	Cloak of the Shrouded Mists	112.63	ok		mc						Molten Core	MC	Agility:26|Haste:1|Armor:57|Stamina:12	Agility:26|Haste:1|Armor:57|Stamina:12	
51733	Shadow-Weaver's Cape	109.6	ok		wbl						World boss · Nerubian Overseer	Nerubian Overseer	Armor:53|Agility:10|Stamina:12|AP:50	Armor:53|Agility:10|Stamina:12|AP:50	
21621	Cloak of the Golden Hive	108.33	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:13|Agility:10|Armor:59|Stamina:19|Defense:6	Strength:13|Agility:10|Armor:59|Stamina:19|Defense:6	
17107	Dragon's Blood Cape	106.48	ok		mc						Molten Core · Ragnaros	MC	Armor:116|Stamina:22|Strength:9	Armor:116|Stamina:22|Strength:9	
61210	Veil of Nightmare	103.01	ok		es						Emerald Sanctum	ES	AP:32|Crit:1|Armor:57|Stamina:12	AP:32|Crit:1|Armor:57|Stamina:12	
61010	Wing of the Time-Lord	102.17	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:11|Agility:11|Haste:1|Armor:50|Stamina:8	Strength:11|Agility:11|Haste:1|Armor:50|Stamina:8	
61249	Pelt of the Great Howler	101.33	ok		kara10						Lower Karazhan Halls	K10	Strength:22|Hit:1|Armor:51	Strength:22|Hit:1|Armor:51	
21456	Sandstorm Cloak	100.1	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Armor:135|Strength:12|Stamina:12|Dodge:1|Defense:6	Armor:135|Strength:12|Stamina:12|Dodge:1|Defense:6	
19398	Cloak of Firemaw	99.94	ok		bwl						Blackwing Lair	BWL	AP:50|Armor:58|Stamina:14	AP:50|Armor:58|Stamina:14	
55040	Skyfall Mantle	97.2	ok	A	kara40						Reputation · Wildhammer Clan	K40	Agility:14|Haste:1|Armor:54|Stamina:14	Agility:14|Haste:1|Armor:54|Stamina:14	
20068	Deathguard's Cloak	94.9	ok	H	rep						Reputation · The League of Arathor	The League of Arathor	Armor:55|Agility:9|Stamina:13|AP:34	Armor:55|Agility:9|Stamina:13|AP:34	
33265	Drape of Bestial Ferocity	94.6	ok		th						Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:58|Strength:13|Agility:13|Stamina:12	Armor:58|Strength:13|Agility:13|Stamina:12	
19907	Zulian Tigerhide Cloak	94.35	ok		zg						Zul'Gurub	ZG	Agility:13|Hit:1|Armor:48|Stamina:10	Agility:13|Hit:1|Armor:48|Stamina:10	
33306	Cloak of Unwavering Will	93.8	ok		th						Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:63|Stamina:15|AP:40|SpellPower:23	Armor:63|Stamina:15|AP:40|SpellPower:23	
20073	Cloak of the Honor Guard	93.23	ok	A	pvp						Reputation · The League of Arathor	Honor	AP:34|Agility:9|Armor:50|Stamina:13	AP:34|Agility:9|Armor:50|Stamina:13	
18689	Phantasmal Cloak	90.42	ok		dungeon						Scholomance · Jandice Barov	Scholomance	Armor:114|Stamina:12|Strength:12	Armor:114|Stamina:12|Strength:12	
19436	Cloak of Draconic Might	86.94	ok		bwl						Blackwing Lair	BWL	Strength:16|Agility:16|Armor:54|Stamina:4	Strength:16|Agility:16|Armor:54|Stamina:4	
18204	Eskhandar's Pelt	86.63	ok		world						Lord Kazzak	Lord Kazzak	Armor:51|Stamina:20|Crit:1	Armor:51|Stamina:20|Crit:1	
58258	Royal Guard Chain Cloak	84.43	ok		rep						Reputation · Shen'dralar	Shen'dralar	AP:24|Agility:16|Armor:47|Stamina:9	AP:24|Agility:16|Armor:47|Stamina:9	
19386	Elementium Threaded Cloak	84.37	ok		bwl						Blackwing Lair	BWL	Armor:169|Stamina:13|Dodge:2	Armor:169|Stamina:13|Dodge:2	
22712	Might of the Tribe	83.44	ok		zg						Zul'Gurub · High Priestess Jeklik	ZG	Armor:48|Stamina:18|AP:28	Armor:48|Stamina:18|AP:28	
23127	Cloak of Revanchion	76.75	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Armor:45|Stamina:11|Strength:10|Agility:10	Armor:45|Stamina:11|Strength:10|Agility:10	
12551	Stoneshield Cloak	75.9	ok		dungeon						Blackrock Depths · Trash	Blackrock Depths	Armor:190|Stamina:6	Armor:190|Stamina:6	
21187	Earthweave Cloak	74.2	ok		rep						Reputation · Cenarion Circle	Cenarion Circle	Armor:44|Agility:15|Hit:1	Armor:44|Agility:15|Hit:1	
60488	Drape of the Herd	73.3	ok		wbl						Moo	Moo	Armor:47|Strength:10|AP:10|Crit:1	Armor:47|Strength:10|AP:10|Crit:1	
13397	Stoneskin Gargoyle Cape	73	ok		dungeon						Stratholme	Stratholme	Armor:43|Strength:7|Agility:8|Stamina:14	Armor:43|Strength:7|Agility:8|Stamina:14	
18413	Cloak of Warding	72.92	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:214|Defense:5	Armor:214|Defense:5	
19888	Overlord's Embrace	71.42	ok		zg						Zul'Gurub	ZG	Armor:140|Stamina:10|Defense:7	Armor:140|Stamina:10|Defense:7	
33215	Drape of Perseverance	70.4	ok		pvp	p					Blood Ring	Honor	Armor:97|Stamina:12|AP:12|SpellPower:7	Armor:97|Stamina:12|AP:12|SpellPower:7	
80606	Revantusk Hero's Cloak	68.6	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:45|Strength:9|Agility:9|Stamina:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Stamina:9|Intellect:9|SpellPower:12	
80506	Quel'dorei Hero's Cloak	68.58	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:9|Agility:9|Armor:45|Stamina:9	Strength:9|Agility:9|Armor:45|Stamina:9	
22337	Shroud of Domination	67.65	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:17|Armor:45|Stamina:7	Strength:17|Armor:45|Stamina:7	
21627	Cloak of Untold Secrets	65.7	ok		aq40						Temple of Ahn'Qiraj	AQ40	Armor:59|Stamina:21	Armor:59|Stamina:21	
13203	Armswake Cloak	63.19	ok		dungeon						Lower Blackrock Spire · Ghok Bashguud	LBRS	Armor:43|Stamina:15|AP:16	Armor:43|Stamina:15|AP:16	
19083	Frostwolf Legionnaire's Cloak	62.4	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Armor:43|Stamina:11|AP:24	Armor:43|Stamina:11|AP:24	
19084	Stormpike Soldier's Cloak	62.4	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Armor:43|Stamina:11|AP:24	Armor:43|Stamina:11|AP:24	
80759	Cloak of the Protector	61.92	ok		dungeon						Lower Blackrock Spire	LBRS	Armor:114|Stamina:10|Defense:5	Armor:114|Stamina:10|Defense:5	
11930	The Emperor's New Cape	60.38	ok		dungeon						Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Armor:43|Stamina:16|Agility:7	Armor:43|Stamina:16|Agility:7	
18511	Shifting Cloak	60.13	ok		dungeon						Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:48|Stamina:8|Agility:17|Dodge:1	Armor:48|Stamina:8|Agility:17|Dodge:1	
22658	Glacial Cloak	59.7	ok		crafted						Crafted · Tailoring	Crafted	Armor:61|Stamina:18	Armor:61|Stamina:18	
18734	Pale Moon Cloak	58.52	ok		dungeon						Stratholme · Maleki the Pallid	Stratholme	Armor:44|Stamina:12|Strength:8	Armor:44|Stamina:12|Strength:8	
13340	Cape of the Black Baron	58.4	ok		dungeon						Stratholme	Stratholme	AP:20|Agility:15|Armor:45	AP:20|Agility:15|Armor:45	
18328	Shadewood Cloak	57.9	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Armor:42|Strength:13|Stamina:7	Armor:42|Strength:13|Stamina:7	
22269	Shadow Prowler's Cloak	56.94	ok		dungeon						Upper Blackrock Spire	UBRS	Agility:17|Armor:45|Stamina:7	Agility:17|Armor:45|Stamina:7	
61316	Chainlinked Cloak	56.65	ok		dungeon						Gilneas City	Gilneas City	Armor:85|Stamina:13	Armor:85|Stamina:13	
20579	Green Dragonskin Cloak	56.2	ok		wbl						Emerald Dragons	Emerald Dragons	Armor:57|Stamina:17	Armor:57|Stamina:17	
60802	Shawl of the Forgotten	55.7	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:41|Stamina:11|AP:18	Armor:41|Stamina:11|AP:18	
12967	Bloodmoon Cloak	52.3	ok		dungeon						Upper Blackrock Spire · The Beast	UBRS	Armor:45|Stamina:17|Spirit:5	Armor:45|Stamina:17|Spirit:5	
81122	Bloodfallen Cloak	52.2	ok		dungeon						Stratholme · Malor the Zealous	Stratholme	Armor:43|Stamina:10|Intellect:6|Healing:11|AP:16	Armor:43|Stamina:10|Intellect:6|Healing:11|AP:16	
18495	Redoubt Cloak	51.07	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:45|Stamina:15|Defense:7	Armor:45|Stamina:15|Defense:7	
55534	Ley-Kissed Drape	50.8	ok		crafted						Crafted · Tailoring	Crafted	Armor:54|Stamina:15	Armor:54|Stamina:15	
61261	Battlescarred Cloak	48.84	ok		kara10						Lower Karazhan Halls	K10	Armor:48|Stamina:15	Armor:48|Stamina:15	
60487	Cloak of the Moo Lord	48.5	ok		wbl						World boss · Moo	Moo	Armor:50|Stamina:10|AP:10	Armor:50|Stamina:10|AP:10	
11626	Blackveil Cape	47.72	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:6|Agility:14|Armor:38	Strength:6|Agility:14|Armor:38	
11677	Graverot Cape	45.87	ok		dungeon						Blackrock Depths · Anub'shiah	Blackrock Depths	Armor:39|Stamina:15	Armor:39|Stamina:15	
33129	Drape of the Far Seer	43.6	ok		rep						Reputation · Earthen Ring	Earthen Ring	Armor:45|Stamina:12|Intellect:11|Defense:5	Armor:45|Stamina:12|Intellect:11|Defense:5	
12552	Blisterbane Wrap	43	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:39|Agility:15|Stamina:3	Armor:39|Agility:15|Stamina:3	
81373	Shawl of the Satyr	42.1	ok		rare						Rare spawn · Xalvic Blackclaw	Rare spawn	Armor:41|Agility:7|Stamina:8|Intellect:8	Armor:41|Agility:7|Stamina:8|Intellect:8	
83277	Dark Iron Adventurer Shawl	42	ok		rare						Rare spawn · Explorer Ashbeard	Rare spawn	Armor:34|Stamina:4|Agility:14	Armor:34|Stamina:4|Agility:14	
9512	Blackmetal Cape	40.73	ok		dungeon						Zul'Farrak	Zul'Farrak	Armor:33|Stamina:5|Agility:12	Armor:33|Stamina:5|Agility:12	
13122	Dark Phantom Cape	36.42	ok		rare						World drop	Rare spawn	Agility:15|Armor:39	Agility:15|Armor:39	
33178	Crystalwoven Drape	36.1	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	Armor:36|Strength:4|Stamina:7|Dodge:1	Armor:36|Strength:4|Stamina:7|Dodge:1	
18811	Fireproof Cloak	44.42	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	
33270	Slumberweave Cloak	50.14	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	
55084	Torn Wings of Midnight	48.38	ok		kara40					4	Tower of Karazhan · Keeper Gnarlmoon	K40	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	
55118	Kum'isha's Tattered Drape	71.7	ok		kara40					4	Tower of Karazhan · Sanv Tas'dal	K40	Armor:70|Stamina:10|Intellect:12|SpellPower:30|SpellHit:1|Haste:1	Armor:70|Stamina:10|Intellect:12|SpellPower:30|SpellHit:1|Haste:1	
60804	Shade of Reminisce	15.7	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Agility:10|Dodge:1	Agility:10|Dodge:1	
61593	Shadow Silk Cloak	17.61	ok		dungeon					3	Stormwind Vault · Trash Mobs-Stormwind Vault	Stormwind Vault	Armor:45|SpellPower:15|Defense:6	Armor:45|SpellPower:15|Defense:6	
#R
#S	Chest	1
55513	Tunic of Demonic Deception	362.61	ok		kara40						Tower of Karazhan	K40	Strength:22|Agility:34|Hit:1|Crit:2|Armor Pen:75|Armor:271|Stamina:21	Strength:22|Agility:34|Hit:1|Crit:2|Armor Pen:75|Armor:271|Stamina:21	
47383	Dreamwalker Raiments	297.13	ok		naxx						Naxxramas	Naxx	Strength:21|Agility:19|Hit:1|Armor:380|Stamina:25|Defense:10	Strength:21|Agility:19|Hit:1|Armor:380|Stamina:25|Defense:10	
23226	Ghoul Skin Tunic	296.57	ok		naxx						Naxxramas	Naxx	Strength:34|Crit:2|Armor:369|Stamina:22	Strength:34|Crit:2|Armor:369|Stamina:22	
47369	Genesis Raiments	296.09	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:27|Crit:2|Haste:2|Armor:253|Stamina:22	Strength:27|Crit:2|Haste:2|Armor:253|Stamina:22	
19405	Malfurion's Blessed Bulwark	273.35	ok		crafted						Blackwing Lair	Crafted	Strength:40|Armor:395|Stamina:25	Strength:40|Armor:395|Stamina:25	
47404	Raiments of the Talon	272.5	ok		kara40						Tower of Karazhan	K40	Strength:25|Agility:31|Haste:1|Armor:271|Stamina:24	Strength:25|Agility:31|Haste:1|Armor:271|Stamina:24	
47356	Stormrage Raiments	267.3	ok		bwl						Blackwing Lair	BWL	Strength:14|Agility:16|Hit:1|Armor:300|Stamina:33|Defense:8	Strength:14|Agility:16|Hit:1|Armor:300|Stamina:33|Defense:8	
33241	Bramblehide Breastplate	266.1	ok		th						Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:310|Strength:16|Agility:14|Stamina:25|Crit:2	Armor:310|Strength:16|Agility:14|Stamina:25|Crit:2	
55079	Ravenkeeper's Frenzied Embrace	251.34	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:45|Haste:2|Armor:253	Strength:20|Agility:45|Haste:2|Armor:253	
21680	Vest of Swift Execution	230.14	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:21|Agility:41|Armor:229|Stamina:20	Strength:21|Agility:41|Armor:229|Stamina:20	
83434	Bloody Gladiator's Tunic	218.88	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:10|Crit:2|Armor:246|Stamina:22	Strength:10|Agility:10|Crit:2|Armor:246|Stamina:22	
21467	Thick Silithid Chestguard	217.11	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:15|Agility:21|Armor:258|Stamina:30	Strength:15|Agility:21|Armor:258|Stamina:30	
50427	Time-blackened Chestpiece	216.79	ok		dungeon						The Black Morass	The Black Morass	AP:20|Agility:12|Hit:1|Crit:1|Armor:205|Stamina:22	AP:20|Agility:12|Hit:1|Crit:1|Armor:205|Stamina:22	
65024	Earthguard Tunic	210.75	ok		crafted						Crafted · Leatherworking	Crafted	Strength:6|Agility:10|Hit:1|Armor:275|Stamina:25|Dodge:2	Strength:6|Agility:10|Hit:1|Armor:275|Stamina:25|Dodge:2	
47340	Cenarion Raiments	206.93	ok		mc						Molten Core	MC	AP:42|Agility:19|Hit:1|Armor:200|Stamina:15	AP:42|Agility:19|Hit:1|Armor:200|Stamina:15	
60390	Jacket of the Scarlet Admiral	201.37	ok		rare						Rare spawn · Admiral Barean Westwind	Rare spawn	Strength:13|Agility:26|Crit:1|Armor:195|Stamina:19	Strength:13|Agility:26|Crit:1|Armor:195|Stamina:19	
60421	Damien's Sorrow	197.73	ok		dungeon						Stormwind Vault	Stormwind Vault	Armor:241|Stamina:22|AP:44|Crit:1	Armor:241|Stamina:22|AP:44|Crit:1	
33532	Combatant's Dragonhide Hauberk	197.32	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:196|Strength:15|Agility:12|Stamina:25|Intellect:8|Crit:1	
55524	Ethereal Tunic	179.4	ok		crafted						Crafted · Leatherworking	Crafted	Armor:238|Agility:18|Stamina:23|AP:22	Armor:238|Agility:18|Stamina:23|AP:22	
22661	Polar Tunic	162.68	ok		crafted						Crafted · Leatherworking	Crafted	Armor:234|Stamina:26|Agility:18	Armor:234|Stamina:26|Agility:18	
19688	Blood Tiger Breastplate	159.65	ok		crafted						Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Strength:17|Agility:16|Armor:181|Stamina:17	Strength:17|Agility:16|Armor:181|Stamina:17	
19685	Primal Batskin Jerkin	159.27	ok		crafted						Zandalar Tribe	Crafted	Agility:32|Hit:1|Armor:181|Stamina:6	Agility:32|Hit:1|Armor:181|Stamina:6	
60910	Centaur Battle Harness	157.61	ok		dungeon						Magram Clan Centaur	Magram Clan Centaur	AP:12|Strength:5|Agility:16|Crit:1|Haste:1|Armor:173	AP:12|Strength:5|Agility:16|Crit:1|Haste:1|Armor:173	
13944	Tombstone Breastplate	153.02	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Armor:174|Strength:10|Stamina:10|Crit:2	Armor:174|Strength:10|Stamina:10|Crit:2	
19439	Interlaced Shadow Jerkin	152.96	ok		bwl						Blackwing Lair · Trash Mobs-Blackwing Lair	BWL	Armor:212|Stamina:25|AP:28	Armor:212|Stamina:25|AP:28	
15064	Warbear Harness	148.64	ok		crafted						Crafted · Leatherworking (pattern: Timbermaw Hold, Felwood)	Crafted	Armor:158|Stamina:27|Strength:11|Crit:0.5|Dodge:0.5	Armor:158|Stamina:27|Strength:11|Crit:0.5|Dodge:0.5	
12793	Mixologist's Tunic	148.61	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:18|Agility:11|Armor:158|Stamina:18	Strength:18|Agility:11|Armor:158|Stamina:18	
61023	Breastplate of the Wild Hunt	147.3	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	
14637	Cadaverous Armor	146.92	ok		dungeon						Scholomance	Scholomance	AP:60|Strength:8|Agility:8|Armor:172	AP:60|Strength:8|Agility:8|Armor:172	
80617	Revantusk Stalker's Tunic	146.8	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:181|Agility:25|Stamina:10|Crit:1	Armor:181|Agility:25|Stamina:10|Crit:1	
80517	Quel'dorei Assassin's Tunic	146.78	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:181|Stamina:10|Agility:25|Crit:1	Armor:181|Stamina:10|Agility:25|Crit:1	
61543	Miner's Vest	145.59	ok		rare						Rare spawn · Letashaz	Rare spawn	Strength:20|Crit:1|Armor:163|Stamina:10	Strength:20|Crit:1|Armor:163|Stamina:10	
12603	Nightbrace Tunic	136.61	ok		dungeon						Upper Blackrock Spire · Solakar	UBRS	Armor:172|Agility:5|Stamina:10|AP:50	Armor:172|Agility:5|Stamina:10|AP:50	
13378	Songbird Blouse	132.06	ok		dungeon						Stratholme · Hearthsinger Forresten	Stratholme	Strength:13|Agility:13|Armor:165|Stamina:13	Strength:13|Agility:13|Armor:165|Stamina:13	
15056	Stormshroud Armor	131.99	ok		crafted						Crafted · Leatherworking	Crafted	Armor:163|Crit:2|Haste:1	Armor:163|Crit:2|Haste:1	
65022	Breastplate of the Earth	127.82	ok		crafted						Maraudon	Crafted	Armor:194|Stamina:17|Strength:12|Dodge:1	Armor:194|Stamina:17|Strength:12|Dodge:1	
16721	Shadowcraft Tunic	127.5	ok		dungeon						Upper Blackrock Spire · General Drakkisath	UBRS	Agility:26|Armor:176|Stamina:13	Agility:26|Armor:176|Stamina:13	
81218	Chieftain's Ceremonial Harness	123.8	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:155|Strength:16|Stamina:17	Armor:155|Strength:16|Stamina:17	
80758	Carapace of the Spider Queen	120.86	ok		dungeon						Lower Blackrock Spire · Mother Smolderweb	LBRS	Armor:172|Stamina:15|Strength:7|Agility:10|Dodge:2	Armor:172|Stamina:15|Strength:7|Agility:10|Dodge:2	
18478	Hyena Hide Jerkin	110.8	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:154|Agility:20|Stamina:13	Armor:154|Agility:20|Stamina:13	
17742	Fungus Shroud Armor	110.09	ok		dungeon						Maraudon	Maraudon	Armor:148|Stamina:10|Agility:25	Armor:148|Stamina:10|Agility:25	
15085	Wicked Leather Armor	106.1	ok		dungeon						Scholomance	Scholomance	Armor:156|Agility:25|Stamina:7	Armor:156|Agility:25|Stamina:7	
61613	Burnt Explorer's Tunic	69.9	ok		rare						Rare Mobs	Rare spawn	Armor:150|Agility:13	Armor:150|Agility:13	
33388	Embrace of the Ursa	278.49	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:225|Strength:24|Agility:22|Stamina:25|Crit +:1|Hit:1|Crit:1	Armor:225|Strength:24|Agility:22|Stamina:25|Crit +:1|Hit:1	
#R
#S	Wrists	1
55089	Bands of the Surgebreaker	218.73	ok		kara40						Tower of Karazhan · Incantagos	K40	Agility:20|Hit:1|Haste:1|Armor:211|Stamina:25	Agility:20|Hit:1|Haste:1|Armor:211|Stamina:25	
47384	Dreamwalker Wristguards	161.45	ok		naxx						Naxxramas · Gluth	Naxx	Strength:15|Agility:17|Armor:140|Stamina:24|Defense:6	Strength:15|Agility:17|Armor:140|Stamina:24|Defense:6	
21602	Qiraji Execution Bracers	159.01	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:15|Agility:16|Hit:1|Armor:103|Stamina:14	Strength:15|Agility:16|Hit:1|Armor:103|Stamina:14	
61212	Sanctum Bark Wraps	145.63	ok		es						Emerald Sanctum · Solnius 1	ES	Strength:15|Agility:15|Haste:1|Armor:96|Stamina:14	Strength:15|Agility:15|Haste:1|Armor:96|Stamina:14	
51783	Shadowskin Bracers	143.5	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	AP:26|Hit:1|Armor:140|Stamina:16	AP:26|Hit:1|Armor:140|Stamina:16	
42193	Timberclaw Bracers	136.4	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:139|Strength:10|Agility:10|Stamina:14|AP:22	Armor:139|Strength:10|Agility:10|Stamina:14|AP:22	
47357	Stormrage Wristguards	121.56	ok		bwl						Blackwing Lair	BWL	Strength:15|Armor:120|Stamina:21|Defense:6	Strength:15|Armor:120|Stamina:21|Defense:6	
19587	Forest Stalker's Bracers	111.01	pvp		pvp	p	Outrider's / Warsong equivalent		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Strength:13|Agility:19|Armor:86|Stamina:11	Strength:13|Agility:19|Armor:86|Stamina:11	
20615	Dragonspur Wraps	107.61	ok		wbl						World boss · Ysondre	Ysondre	Armor:97|Stamina:18|AP:36	Armor:97|Stamina:18|AP:36	
33363	Bracelet of the Ravager	107.31	ok		th						Selenaxx Foulheart	Selenaxx Foulheart	Strength:11|Crit:1|Armor:87|Stamina:13	Strength:11|Crit:1|Armor:87|Stamina:13	
22668	Bracers of Subterfuge	106.27	ok		naxx						Reputation · Argent Dawn	Naxx	Strength:13|Agility:15|Armor:84|Stamina:12	Strength:13|Agility:15|Armor:84|Stamina:12	
83433	Bloody Gladiator's Bands	102.79	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:9|Agility:9|Armor:122|Stamina:13	Strength:9|Agility:9|Armor:122|Stamina:13	
12966	Blackmist Armguards	101.11	ok		dungeon						Upper Blackrock Spire	UBRS	Strength:5|Hit:1|Armor:77|Stamina:13	Strength:5|Hit:1|Armor:77|Stamina:13	
19687	Primal Batskin Bracers	99.6	ok		crafted						Zandalar Tribe	Crafted	Armor:79|Agility:14|Stamina:7|Hit:1	Armor:79|Agility:14|Stamina:7|Hit:1	
19146	Wristguards of Stability	98.78	ok		mc						Molten Core	MC	Strength:24|Armor:86|Stamina:8	Strength:24|Armor:86|Stamina:8	
47341	Cenarion Wristguards	98.5	ok		mc						Molten Core	MC	Armor:88|Strength:12|Agility:12|Stamina:11|Intellect:12	Armor:88|Strength:12|Agility:12|Stamina:11|Intellect:12	
61449	Searhide Bracers	98.45	ok		kara10						Lower Karazhan Halls	K10	Strength:10|Agility:11|Armor:106|Stamina:11	Strength:10|Agility:11|Armor:106|Stamina:11	
22663	Polar Bracers	96.5	ok		crafted						Crafted · Leatherworking	Crafted	Armor:102|Stamina:20|Agility:12	Armor:102|Stamina:20|Agility:12	
20681	Abyssal Leather Bracers	94.93	ok		rep						Abyssal Council	Abyssal Council	Strength:11|Agility:11|Armor:82|Stamina:12	Strength:11|Agility:11|Armor:82|Stamina:12	
21491	Scaled Bracers of the Gorger	91.86	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:10|Agility:15|Armor:87|Stamina:8	Strength:10|Agility:15|Armor:87|Stamina:8	
61357	Dreamhide Bracers	87.79	ok		crafted						Crafted · Leatherworking	Crafted	Strength:18|Agility:4|Armor:87|Stamina:6	Strength:18|Agility:4|Armor:87|Stamina:6	
61188	Inscribed Runic Bracers	85.38	check		crafted						Crafted · Leatherworking (pattern: Lower Karazhan Halls)	Crafted	Armor:86|Stamina:15|AP:24|Dodge:1	Armor:86|Stamina:15|AP:24|Dodge:1	
18375	Bracers of the Eclipse	84.58	ok		dungeon						Dire Maul (West)	Dire Maul (West)	AP:24|Agility:10|Armor:76|Stamina:9	AP:24|Agility:10|Armor:76|Stamina:9	
22204	Wristguards of Renown	81.92	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:9|Agility:10|Armor:74|Stamina:10	Strength:9|Agility:10|Armor:74|Stamina:10	
21708	Beetle Scaled Wristguards	80.2	ok		aq40						Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Armor:95|Stamina:14|Intellect:12|AP:18	Armor:95|Stamina:14|Intellect:12|AP:18	
83263	Cuffs of the Justicar	76.38	ok		rare						Rare spawn · Crusader Larsarius	Rare spawn	Strength:16|Agility:5|Armor:81|Stamina:3	Strength:16|Agility:5|Armor:81|Stamina:3	
14550	Bladebane Armguards	73.67	ok		rare						World drop	Rare spawn	Armor:69|Stamina:10|Strength:6|Agility:10	Armor:69|Stamina:10|Strength:6|Agility:10	
18700	Malefic Bracers	69.95	ok		dungeon						Karazhan Crypt · Trash	Karazhan Crypt	Armor:72|Stamina:16|Agility:7	Armor:72|Stamina:16|Agility:7	
58251	Wristbands of Excellency	64.3	ok		rep						Reputation · Shen'dralar	Shen'dralar	Armor:75|Agility:14|Stamina:8	Armor:75|Agility:14|Stamina:8	
13120	Deepfury Bracers	63.92	ok		rare						World drop	Rare spawn	Strength:4|Agility:15|Armor:69|Stamina:4	Strength:4|Agility:15|Armor:69|Stamina:4	
16710	Shadowcraft Bracers	62.38	ok		dungeon						Stratholme	Stratholme	Agility:15|Armor:71|Stamina:7	Agility:15|Armor:71|Stamina:7	
61565	Crochide Wrists	61.5	ok		dungeon						The Black Morass	The Black Morass	Armor:77|Hit:1	Armor:77|Hit:1	
18710	Arena Bracers	61.34	ok		pvp	p			Blood Ring reputation		Gurubashi Arena	Honor	Armor:64|Stamina:14|Agility:6	Armor:64|Stamina:14|Agility:6	
61021	Shadowshifter Armguards	48.7	ok		dungeon						The Black Morass	The Black Morass	Armor:81|Stamina:10|Dodge:1	Armor:81|Stamina:10|Dodge:1	
16714	Wildheart Bracers	38.8	ok		dungeon						Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Strength:7|Intellect:15	Armor:71|Strength:7|Intellect:15	
47349	Stormrage Wristbands	58.94	ok		bwl					4	Blackwing Lair	BWL	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	
47375	Dreamwalker Wristbands	96.23	ok		naxx					4	Naxxramas	Naxx	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	
#R
#S	Gloves	1
55125	Handwraps of Dead Winds	206.08	ok		kara40						Tower of Karazhan	K40	Strength:20|Agility:28|Haste:1|Armor:164|Stamina:17	Strength:20|Agility:28|Haste:1|Armor:164|Stamina:17	
21605	Gloves of the Hidden Temple	202.81	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:21|Armor:248|Stamina:22	Strength:18|Agility:21|Armor:248|Stamina:22	
21672	Gloves of Enforcement	188.5	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:28|Agility:20|Hit:1|Armor:140|Stamina:6	Strength:28|Agility:20|Hit:1|Armor:140|Stamina:6	
47385	Dreamwalker Handwraps	184.82	ok		naxx						Naxxramas	Naxx	Strength:22|Agility:18|Armor:178|Stamina:21|Defense:7|Dodge:1	Strength:22|Agility:18|Armor:178|Stamina:21|Defense:7|Dodge:1	
60729	Skulker's Gloves	167.23	ok	A	rep						Reputation · Dalaran	Dalaran	Strength:12|Agility:12|Hit:1|Haste:1|Armor:113|Stamina:10	Strength:12|Agility:12|Hit:1|Haste:1|Armor:113|Stamina:10	
55553	Gloves of the Primordial Burrower	162.64	check		aq40						Temple of Ahn'Qiraj	AQ40	Armor:248|Stamina:10|Strength:15|Crit:1	Armor:248|Stamina:10|Strength:15|Crit:1	
21682	Bile-Covered Gauntlets	161.88	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:10|Agility:17|Armor:203|Stamina:21	Strength:10|Agility:17|Armor:203|Stamina:21	
47358	Stormrage Handguards	159.01	ok		bwl						Blackwing Lair · Firemaw	BWL	Strength:7|Agility:18|Crit:1|Armor:163|Stamina:15|Defense:6|Dodge:1	Strength:7|Agility:18|Crit:1|Armor:163|Stamina:15|Defense:6|Dodge:1	
21278	Stormshroud Gloves	157.07	ok		crafted						Crafted · Leatherworking	Crafted	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	AP:32|Hit:1|Haste:1|Crit:1|Armor:109|Stamina:12	
83430	Bloody Gladiator's Gloves	155.75	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:10|Hit:1|Armor:155|Stamina:14	Strength:10|Agility:10|Hit:1|Armor:155|Stamina:14	
83463	Rotworm Grips	152.58	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Strength:22|Agility:7|Hit:1|Armor:113|Stamina:9	Strength:22|Agility:7|Hit:1|Armor:113|Stamina:9	
21501	Toughened Silithid Hide Gloves	147.41	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:11|Agility:15|Armor:182|Stamina:18	Strength:11|Agility:15|Armor:182|Stamina:18	
19686	Primal Batskin Gloves	144.99	ok		crafted						Zandalar Tribe	Crafted	Agility:10|Hit:2|Armor:113|Stamina:9	Agility:10|Hit:2|Armor:113|Stamina:9	
15063	Devilsaur Gauntlets	143.69	ok		crafted						Crafted · Leatherworking	Crafted	Armor:103|Stamina:9|AP:28|Hit:1|Crit:1	Armor:103|Stamina:9|AP:28|Hit:1|Crit:1	
18544	Doomhide Gauntlets	138.67	ok		world						Lord Kazzak	Lord Kazzak	AP:42|Agility:14|Armor:133|Stamina:14	AP:42|Agility:14|Armor:133|Stamina:14	
20259	Shadow Panther Hide Gloves	137.89	ok		zg						Zul'Gurub	ZG	Strength:15|Crit:1|Armor:173|Stamina:10	Strength:15|Crit:1|Armor:173|Stamina:10	
47342	Cenarion Handguards	137.42	ok		mc						Molten Core	MC	Strength:17|Agility:21|Crit:1|Armor:125	Strength:17|Agility:21|Crit:1|Armor:125	
33533	Combatant's Dragonhide Gloves	137.36	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:122|Strength:15|Agility:10|Stamina:22|Intellect:7	
18823	Aged Core Leather Gloves	134.7	ok		mc						Molten Core	MC	Strength:15|Crit:1|Armor:130|Stamina:15	Strength:15|Crit:1|Armor:130|Stamina:15	
13258	Slaghide Gauntlets	134.31	ok		dungeon						Lower Blackrock Spire	LBRS	Armor:207|Stamina:15|Strength:15	Armor:207|Stamina:15|Strength:15	
61267	Sparkgrasp Gloves	134.07	ok		kara10						Lower Karazhan Halls	K10	Strength:12|Agility:12|Crit:1|Armor:111|Stamina:12	Strength:12|Agility:12|Crit:1|Armor:111|Stamina:12	
22662	Polar Gloves	127.38	ok		crafted						Crafted · Leatherworking	Crafted	Armor:146|Stamina:18|Strength:18	Armor:146|Stamina:18|Strength:18	
19869	Blooddrenched Grips	126.5	ok		zg						Zul'Gurub	ZG	Armor:122|Stamina:12|AP:34|Crit:1	Armor:122|Stamina:12|AP:34|Crit:1	
33226	Venomous Gloves	121.1	ok		pvp	p					Blood Ring	Honor	Armor:113|Agility:14|Stamina:16|Haste:1	Armor:113|Agility:14|Stamina:16|Haste:1	
80520	Quel'dorei Assassin's Vices	118.84	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:36|Agility:15|Armor:113|Stamina:10	AP:36|Agility:15|Armor:113|Stamina:10	
80620	Revantusk Stalker's Vices	118.8	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:113|Agility:15|Stamina:10|AP:36	Armor:113|Agility:15|Stamina:10|AP:36	
13957	Gargoyle Slashers	117.36	ok		dungeon						Scholomance	Scholomance	Strength:10|Agility:5|Crit:1|Armor:107|Stamina:12	Strength:10|Agility:5|Crit:1|Armor:107|Stamina:12	
21458	Gauntlets of New Life	110.2	ok		aq20						Ruins of Ahn'Qiraj · Ossirian the Unscarred	AQ20	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	
19049	Timbermaw Brawlers	109.56	ok		rep						Timbermaw Hold, Felwood	Timbermaw Hold, Felwood	Strength:23|Armor:112|Stamina:10	Strength:23|Armor:112|Stamina:10	
61057	Arcanic Gloves	108.99	ok		dungeon						The Black Morass · Drifting Avatar of Sand	The Black Morass	Armor:163|Stamina:16|AP:20	Armor:163|Stamina:16|AP:20	
867	Gloves of Holy Might	104.18	ok		rare	O					World drop	Rare spawn	AP:50|Crit:1|Armor:86	AP:50|Crit:1|Armor:86	
14640	Cadaverous Gloves	99.11	ok		dungeon						Scholomance	Scholomance	Armor:107|Stamina:9|AP:44	Armor:107|Stamina:9|AP:44	
60504	Dreadskin Gloves	98.42	ok		dungeon						Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:144|Stamina:16|Agility:10|Dodge:1	Armor:144|Stamina:16|Agility:10|Dodge:1	
13395	Skul's Fingerbone Claws	96.65	ok		dungeon						Stratholme	Stratholme	Armor:105|Stamina:10|AP:40	Armor:105|Stamina:10|AP:40	
16712	Shadowcraft Gloves	96.23	ok		dungeon						Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Strength:9|Agility:14|Armor:105|Stamina:9	Strength:9|Agility:14|Armor:105|Stamina:9	
18744	Plaguebat Fur Gloves	85.2	ok		dungeon						Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:103|Stamina:14|Agility:13	Armor:103|Stamina:14|Agility:13	
51023	Vilebranch Grips	82.99	ok		rare						Rare spawn · Jal'akar	Rare spawn	AP:20|Strength:8|Agility:6|Armor:109	AP:20|Strength:8|Agility:6|Armor:109	
60541	Electroconductive Mitts	82.34	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Armor:101|Stamina:7|Strength:6|Agility:13	Armor:101|Stamina:7|Strength:6|Agility:13	
18377	Quickdraw Gloves	79.33	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Armor:109|Stamina:7|Strength:7|Agility:8|Dodge:1	Armor:109|Stamina:7|Strength:7|Agility:8|Dodge:1	
12114	Nightfall Gloves	75.27	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:12|Agility:12|Armor:91	Strength:12|Agility:12|Armor:91	
18344	Stonebark Gauntlets	72.4	ok		dungeon						Dire Maul (West) · Trash Mobs-Dire Maul (West)	Dire Maul (West)	Armor:105|Agility:10|Stamina:10	Armor:105|Agility:10|Stamina:10	
61499	Ravenshire Gloves	72.38	ok		dungeon						Gilneas City	Gilneas City	Armor:86|Stamina:9|Strength:11	Armor:86|Stamina:9|Strength:11	
81378	Eveningstar Gloves	71.7	ok		rare						Rare spawn · Mallon The Moontouched	Rare spawn	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	
61518	Apefist Pummelers	64.7	ok		rare						Rare Mobs	Rare spawn	Armor:96|Strength:15	Armor:96|Strength:15	
33389	Grasp of the Ursa	220.13	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:140|Strength:18|Agility:19|Stamina:19|Hit:1|Haste:1	Armor:140|Strength:18|Agility:19|Stamina:19|Hit:1|Haste:1	
#R
#S	Waist	1
21586	Belt of Never-ending Agony	216.76	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:64|Hit:1|Crit:1|Armor:142|Stamina:20	AP:64|Hit:1|Crit:1|Armor:142|Stamina:20	
55357	Sash of the Grand Betrayal	216.36	ok		kara40						Tower of Karazhan · Mephistroth	K40	AP:52|Crit:1|Haste:2|Armor:152|Stamina:16	AP:52|Crit:1|Haste:2|Armor:152|Stamina:16	
47386	Dreamwalker Girdle	198.8	ok		naxx						Naxxramas · Gluth	Naxx	Armor:137|Strength:14|Agility:17|Stamina:26|Defense:6|Hit:1|Dodge:1	Armor:137|Strength:14|Agility:17|Stamina:26|Defense:6|Hit:1|Dodge:1	
47359	Stormrage Girdle	171.27	ok		bwl						Blackwing Lair	BWL	Strength:12|Agility:15|Hit:1|Armor:126|Stamina:19|Defense:4|Dodge:1	Strength:12|Agility:15|Hit:1|Armor:126|Stamina:19|Defense:4|Dodge:1	
21675	Thick Qirajihide Belt	162.24	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:13|Agility:18|Armor:186|Stamina:20|Dodge:1	Strength:13|Agility:18|Armor:186|Stamina:20|Dodge:1	
83447	Clutch of Hivaxxis	162	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:44|Agility:7|Haste:1|Armor:157|Stamina:13	AP:44|Agility:7|Haste:1|Armor:157|Stamina:13	
61359	Dreamhide Belt	158.39	ok		crafted						Crafted · Leatherworking	Crafted	Strength:19|Agility:15|Haste:1|Armor:108|Stamina:14	Strength:19|Agility:15|Haste:1|Armor:108|Stamina:14	
19396	Taut Dragonhide Belt	144.58	ok		bwl						Blackwing Lair	BWL	AP:70|Armor:126|Stamina:15|Dodge:1	AP:70|Armor:126|Stamina:15|Dodge:1	
47343	Cenarion Girdle	140.07	ok		mc						Molten Core	MC	Strength:13|Agility:14|Crit:1|Armor:113|Stamina:12	Strength:13|Agility:14|Crit:1|Armor:113|Stamina:12	
20190	Defiler's Leather Girdle	139.7	ok		rep						Reputation · The League of Arathor	The League of Arathor	Armor:170|Stamina:9|Crit:1|AP:38	Armor:170|Stamina:9|Crit:1|AP:38	
33273	Sash of the Pathfinder	133.9	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:123|Agility:22|Stamina:15|Crit:1	Armor:123|Agility:22|Stamina:15|Crit:1	
81265	Ashskin Belt	133.1	ok		mc						Molten Core	MC	Armor:111|Strength:10|Agility:10|Stamina:15|Crit:1	Armor:111|Strength:10|Agility:10|Stamina:15|Crit:1	
83429	Bloody Gladiator's Belt	128.57	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:12|Agility:14|Armor:143|Stamina:15	Strength:12|Agility:14|Armor:143|Stamina:15	
19163	Molten Belt	118.1	ok		mc						Reputation · Thorium Brotherhood	MC	Agility:28|Armor:118|Stamina:16	Agility:28|Armor:118|Stamina:16	
60550	Shadowruned Girdle	116.2	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Armor:91|Strength:18|AP:20|Haste:1	Armor:91|Strength:18|AP:20|Haste:1	
13252	Cloudrunner Girdle	115.4	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:14|Agility:15|Armor:185	Strength:14|Agility:15|Armor:185	
80519	Quel'dorei Assassin's Belt	112.32	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:24|Agility:18|Armor:102|Stamina:12	AP:24|Agility:18|Armor:102|Stamina:12	
80619	Revantusk Stalker's Belt	112.3	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:102|Agility:18|Stamina:12|AP:24	Armor:102|Agility:18|Stamina:12|AP:24	
19149	Lava Belt	106.59	ok		crafted						Reputation · Thorium Brotherhood	Crafted	Armor:223|Stamina:15	Armor:223|Stamina:15	
19089	Frostwolf Leather Belt	104.3	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Armor:95|Strength:11|Agility:10|Stamina:15	Armor:95|Strength:11|Agility:10|Stamina:15	
19093	Stormpike Leather Girdle	104.25	ok	A	pvp	p			Frostwolf reputation (AV)		Reputation · Stormpike Guard	Honor	Strength:11|Agility:10|Armor:95|Stamina:15	Strength:11|Agility:10|Armor:95|Stamina:15	
13118	Serpentine Sash	102.94	ok		rare						World drop	Rare spawn	Strength:9|Agility:14|Armor:92|Stamina:14	Strength:9|Agility:14|Armor:92|Stamina:14	
14502	Frostbite Girdle	99.89	ok		dungeon						Scholomance · Ras Frostwhisper	Scholomance	Armor:98|Strength:5|Agility:15|Stamina:15	Armor:98|Strength:5|Agility:15|Stamina:15	
11686	Girdle of Beastial Fury	99	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:89|Strength:8|Stamina:10|AP:30	Armor:89|Strength:8|Stamina:10|AP:30	
14636	Cadaverous Belt	98.41	ok		dungeon						Scholomance	Scholomance	Armor:97|Stamina:12|AP:40	Armor:97|Stamina:12|AP:40	
20261	Shadow Panther Hide Belt	98.38	ok		zg						Zul'Gurub	ZG	Strength:8|Agility:16|Armor:102|Stamina:10|Dodge:1	Strength:8|Agility:16|Armor:102|Stamina:10|Dodge:1	
19044	Might of the Timbermaw	96.69	ok		rep						Timbermaw Hold, Felwood	Timbermaw Hold, Felwood	Armor:93|Stamina:9|Strength:21	Armor:93|Stamina:9|Strength:21	
16713	Shadowcraft Belt	94.47	ok		dungeon						Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Strength:9|Agility:14|Armor:93|Stamina:10	Strength:9|Agility:14|Armor:93|Stamina:10	
18505	Mugger's Belt	93.34	ok		dungeon						Dire Maul (North) · Captain Kromcrush	Dire Maul (North)	Armor:98|Stamina:16|Crit:1	Armor:98|Stamina:16|Crit:1	
22325	Belt of the Trickster	86.35	ok		dungeon						Lower Blackrock Spire	LBRS	Agility:22|Armor:97|Stamina:9	Agility:22|Armor:97|Stamina:9	
18451	Hyena Hide Belt	85.31	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:87|Stamina:13|AP:28	Armor:87|Stamina:13|AP:28	
81221	Chieftain's Ceremonial Belt	84.3	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:88|Agility:10|Stamina:18	Armor:88|Agility:10|Stamina:18	
22761	Bramblewood Belt	82.1	ok		crafted						Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:108|Agility:10|Stamina:14	Armor:108|Agility:10|Stamina:14	
15088	Wicked Leather Belt	79.3	ok		dungeon						Stratholme	Stratholme	Armor:87|Agility:14|Stamina:13	Armor:87|Agility:14|Stamina:13	
20045	Highlander's Leather Girdle	139.7	ok	A	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:170|Stamina:9|Crit:1|AP:38	Armor:170|Stamina:9|Crit:1|AP:38	
#R
#S	Legs	1
47405	Pants of the Talon	288.87	ok		kara40						Tower of Karazhan	K40	AP:86|Hit:1|Crit:2|Armor:229|Stamina:18	AP:86|Hit:1|Crit:2|Armor:229|Stamina:18	
47387	Dreamwalker Pants	260.57	ok		naxx						Naxxramas	Naxx	Strength:24|Agility:20|Crit:1|Armor:249|Stamina:29|Defense:10	Strength:24|Agility:20|Crit:1|Armor:249|Stamina:29|Defense:10	
20627	Dark Heart Pants	255.91	ok		wbl						World boss · Lethon	Lethon	AP:48|Crit:2|Armor:327|Stamina:22	AP:48|Crit:2|Armor:327|Stamina:22	
23071	Leggings of Apocalypse	253.5	ok		naxx						Naxxramas	Naxx	Strength:15|Agility:31|Crit:2|Armor:211|Stamina:23	Strength:15|Agility:31|Crit:2|Armor:211|Stamina:23	
55109	Legwraps of Meticulous Planning	253.45	ok		kara40						Tower of Karazhan	K40	Strength:31|Agility:26|Armor:271|Stamina:25	Strength:31|Agility:26|Armor:271|Stamina:25	
47370	Genesis Pants	243.96	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:25|Agility:15|Hit:1|Crit:1|Armor:207|Stamina:16	Strength:25|Agility:15|Hit:1|Crit:1|Armor:207|Stamina:16	
33326	Leggings of Untamed Strength	242.7	ok		th						Timbermaw Hold · Ursol	Timbermaw Hold	Armor:190|Strength:28|Stamina:30|Crit:1|Haste:1	Armor:190|Strength:28|Stamina:30|Crit:1|Haste:1	
47360	Stormrage Pants	234.23	ok		mc						Molten Core	MC	Strength:17|Agility:18|Hit:1|Armor:225|Stamina:25|Defense:7	Strength:17|Agility:18|Hit:1|Armor:225|Stamina:25|Defense:7	
22740	Outrider's Leather Pants	225.3	ok		pvp	p					Warsong Gulch	Honor	Armor:257|Agility:31|Stamina:30|Crit:1	Armor:257|Agility:31|Stamina:30|Crit:1	
22749	Sentinel's Leather Pants	225.28	pvp		pvp	p	Outrider's Leather Pants		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Agility:31|Crit:1|Armor:257|Stamina:30	Agility:31|Crit:1|Armor:257|Stamina:30	
61358	Dreamhide Leggings	215.66	ok		crafted						Crafted · Leatherworking	Crafted	Agility:26|Haste:3|Armor:228|Stamina:9|Dodge:1	Agility:26|Haste:3|Armor:228|Stamina:9|Dodge:1	
65025	Flamewrath Leggings	212.3	ok		crafted						Crafted · Leatherworking	Crafted	Strength:18|Agility:25|Hit:1|Armor:175|Stamina:18	Strength:18|Agility:25|Hit:1|Armor:175|Stamina:18	
47344	Cenarion Pants	205.67	ok		mc						Molten Core	MC	Strength:16|Agility:16|Hit:1|Haste:1|Armor:175|Stamina:16|Crit:1	Strength:16|Agility:16|Hit:1|Haste:1|Armor:175|Stamina:16|Crit:1	
83431	Bloody Gladiator's Pants	199.43	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:12|Agility:14|Hit:1|Armor:215|Stamina:20	Strength:12|Agility:14|Hit:1|Armor:215|Stamina:20	
22750	Sentinel's Lizardhide Pants	199.29	pvp		pvp	p	Outrider's Lizardhide Pants		Warsong Outriders reputation (WSG)		Warsong Gulch	Honor	Strength:22|Agility:10|Armor:263|Stamina:22	Strength:22|Agility:10|Armor:263|Stamina:22	
33534	Combatant's Dragonhide Leggings	194.88	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:170|Agility:14|Stamina:25|Intellect:8|Crit:1|AP:36	
61265	Leggings of the Inferno	193.27	ok		kara10						Lower Karazhan Halls	K10	Strength:16|Agility:20|Crit:1|Armor:159|Stamina:22|Dodge:1	Strength:16|Agility:20|Crit:1|Armor:159|Stamina:22|Dodge:1	
15062	Devilsaur Leggings	183.14	ok		crafted						Crafted · Leatherworking	Crafted	AP:46|Hit:1|Crit:1|Armor:148|Stamina:12	AP:46|Hit:1|Crit:1|Armor:148|Stamina:12	
55502	Iceplated Leggings	175.1	ok		world						Cla'ckora	Cla'ckora	Armor:175|Agility:21|Stamina:22|AP:36	Armor:175|Agility:21|Stamina:22|AP:36	
55525	Ethereal Leggings	165.7	ok		crafted						Crafted · Leatherworking	Crafted	Armor:184|Strength:15|Agility:15|Stamina:22	Armor:184|Strength:15|Agility:15|Stamina:22	
20665	Abyssal Leather Leggings	165.51	ok		rep						Abyssal Council	Abyssal Council	Strength:15|Agility:15|Crit:1|Armor:152|Stamina:15	Strength:15|Agility:15|Crit:1|Armor:152|Stamina:15	
65037	Molten Leggings	161.08	ok		crafted						Blackrock Depths	Crafted	Agility:38|Armor:174|Stamina:20	Agility:38|Armor:174|Stamina:20	
80521	Quel'dorei Assassin's Leggings	158.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:30|Agility:18|Crit:1|Armor:158|Stamina:10	AP:30|Agility:18|Crit:1|Armor:158|Stamina:10	
80621	Revantusk Stalker's Leggings	158.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	Armor:158|Agility:18|Stamina:10|AP:30|Crit:1	
33223	Field Scout Dungaress	151.6	ok		pvp	p					Blood Ring	Honor	Armor:158|Agility:17|Stamina:21|Haste:1|Dodge:1	Armor:158|Agility:17|Stamina:21|Haste:1|Dodge:1	
15065	Warbear Woolies	147.76	ok		crafted						Timbermaw Hold, Felwood	Crafted	Strength:28|Armor:142|Stamina:12|Crit:0.5	Strength:28|Armor:142|Stamina:12|Crit:0.5	
18736	Plaguehound Leggings	146.56	ok		dungeon						Stratholme	Stratholme	Agility:30|Hit:1|Armor:152|Stamina:6	Agility:30|Hit:1|Armor:152|Stamina:6	
19889	Blooddrenched Leggings	144.05	ok		zg						Zul'Gurub	ZG	Agility:35|Armor:170|Stamina:15	Agility:35|Armor:170|Stamina:15	
16709	Shadowcraft Pants	141.55	ok		dungeon						Stratholme	Stratholme	Strength:12|Agility:25|Armor:150|Stamina:12	Strength:12|Agility:25|Armor:150|Stamina:12	
14638	Cadaverous Leggings	141.1	ok		dungeon						Scholomance · Instructor Malicia	Scholomance	Armor:150|Stamina:18|AP:52	Armor:150|Stamina:18|AP:52	
16719	Wildheart Kilt	127.7	ok		dungeon						Stratholme · Baron Rivendare	Stratholme	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	
15057	Stormshroud Pants	124.5	ok		crafted						Crafted · Leatherworking	Crafted	Armor:138|Haste:2|Crit:1	Armor:138|Haste:2|Crit:1	
81365	Kargron's Leggings	121.4	ok		rare						Rare Mobs	Rare spawn	Armor:146|Strength:9|Agility:11|Hit:1	Armor:146|Strength:9|Agility:11|Hit:1	
12963	Blademaster Leggings	120.6	ok		dungeon						Upper Blackrock Spire	UBRS	Armor:154|Agility:5|Hit:1|Crit:1|Dodge:2	Armor:154|Agility:5|Hit:1|Crit:1|Dodge:2	
83454	Deathrune Leggings	116	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:159|Strength:10|Agility:10|Crit:1	Armor:159|Strength:10|Agility:10|Crit:1	
18298	Unbridled Leggings	110	ok		dungeon						Dire Maul (East) · Trash Mobs-Dire Maul (East)	Dire Maul (East)	Armor:140|Stamina:18|AP:8|Strength:11|Agility:17	Armor:140|Stamina:18|AP:8|Strength:11|Agility:17	
15087	Wicked Leather Pants	101	ok		crafted						Crafted · Leatherworking	Crafted	Armor:131|Agility:20|Stamina:12	Armor:131|Agility:20|Stamina:12	
60797	Rotskin Leggings	97.9	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Armor:140|Agility:16|Spirit:13|Haste:1	Armor:140|Agility:16|Spirit:13|Haste:1	
11821	Warstrife Leggings	96.54	ok		dungeon						Blackrock Depths · General Angerforge	Blackrock Depths	Armor:144|Stamina:12|Strength:6|Agility:6|Dodge:2	Armor:144|Stamina:12|Strength:6|Agility:6|Dodge:2	
33390	Vigor of the Ursa	246.23	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:197|Strength:14|Agility:26|Stamina:26|Crit +:1|Haste:1|Crit:1	Armor:197|Strength:14|Agility:26|Stamina:26|Crit +:1|Haste:1	
47399	Trousers of the Talon	170.57	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	
#R
#S	Boots	1
47388	Dreamwalker Treads	264.21	ok		naxx						Naxxramas	Naxx	Strength:18|Agility:23|Hit:1|Armor:284|Stamina:25|Defense:8	Strength:18|Agility:23|Hit:1|Armor:284|Stamina:25|Defense:8	
55104	Pawn's Advance	262.15	ok		kara40						Tower of Karazhan · King	K40	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	
19381	Boots of the Shadow Flame	258.98	ok		bwl						Blackwing Lair	BWL	AP:44|Hit:2|Armor:286|Stamina:22	AP:44|Hit:2|Armor:286|Stamina:22	
47361	Stormrage Treads	211.48	ok		bwl						Blackwing Lair	BWL	Strength:19|Crit:1|Armor:276|Stamina:24	Strength:19|Crit:1|Armor:276|Stamina:24	
47406	Treads of the Talon	202.32	ok		kara40						Tower of Karazhan	K40	Strength:23|Agility:21|Crit:1|Armor:175|Stamina:16	Strength:23|Agility:21|Crit:1|Armor:175|Stamina:16	
23073	Boots of Displacement	201.28	ok		naxx						Naxxramas · Gothik the Harvester	Naxx	Agility:30|Haste:2|Armor:166|Stamina:21	Agility:30|Haste:2|Armor:166|Stamina:21	
55092	Manahide Slippers	193.41	ok		kara40						Tower of Karazhan	K40	Agility:18|Hit:2|Armor:175|Stamina:16	Agility:18|Hit:2|Armor:175|Stamina:16	
47371	Genesis Treads	192.87	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:22|Agility:19|Hit:1|Armor:158|Stamina:12	Strength:22|Agility:19|Hit:1|Armor:158|Stamina:12	
21645	Hive Tunneler's Boots	185.97	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:10|Agility:17|Armor:216|Stamina:30	Strength:10|Agility:17|Armor:216|Stamina:30	
21613	Wormhide Boots	172.23	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:18|Agility:32|Armor:163|Stamina:13	Strength:18|Agility:32|Armor:163|Stamina:13	
47345	Cenarion Treads	164.73	ok		mc						Molten Core	MC	AP:30|Agility:17|Hit:1|Armor:138|Stamina:12	AP:30|Agility:17|Hit:1|Armor:138|Stamina:12	
33345	Treads of the Pathfinder	155.5	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:154|Agility:25|Stamina:18|Crit:1|Dodge:1	Armor:154|Agility:25|Stamina:18|Crit:1|Dodge:1	
65027	Windwalker Boots	155.28	ok		crafted						Crafted · Leatherworking	Crafted	Agility:22|Haste:2|Armor:138|Stamina:10|Dodge:1	Agility:22|Haste:2|Armor:138|Stamina:10|Dodge:1	
20186	Defiler's Leather Boots	154.9	ok	H	rep						Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:15|Stamina:17|AP:20	Armor:224|Agility:15|Stamina:17|AP:20	
20052	Highlander's Leather Boots	154.87	pvp	A	rep	p	Defiler's Leather Boots		Defilers reputation (Arathi Basin)		Reputation · The League of Arathor	The League of Arathor	Armor:224|Stamina:17|AP:20|Agility:15	Armor:224|Stamina:17|AP:20|Agility:15	
61271	Boots of Blazing Steps	152.75	ok		kara10						Lower Karazhan Halls	K10	Strength:14|Agility:14|Haste:1|Armor:129|Stamina:14	Strength:14|Agility:14|Haste:1|Armor:129|Stamina:14	
21493	Boots of the Vanguard	152.68	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:22|Agility:22|Armor:138|Stamina:11	Strength:22|Agility:22|Armor:138|Stamina:11	
65100	Dragonspur Boots	151.42	ok		wbl						World boss · Emeriss	Emeriss	AP:50|Armor:154|Stamina:23	AP:50|Armor:154|Stamina:23	
21532	Drudge Boots	150.77	ok		aq20						Temple of Ahn'Qiraj	AQ20	Strength:13|Agility:17|Armor:156|Stamina:20	Strength:13|Agility:17|Armor:156|Stamina:20	
58212	Treads of Scalding Rage	148.34	ok		dungeon						Molten Core	Molten Core	Strength:20|Crit:1|Armor:138|Stamina:15	Strength:20|Crit:1|Armor:138|Stamina:15	
33535	Combatant's Dragonhide Boots	144.82	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:134|Strength:13|Stamina:21|Intellect:13|Crit:1	
83432	Bloody Gladiator's Boots	135.11	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	Strength:10|Agility:12|Armor:179|Stamina:16	Strength:10|Agility:12|Armor:179|Stamina:16	
19906	Blooddrenched Footpads	133.64	ok		zg						Zul'Gurub	ZG	Agility:21|Hit:1|Armor:129|Stamina:10	Agility:21|Hit:1|Armor:129|Stamina:10	
33074	Taut Dragonhide Boots	132.4	ok		bwl						Blackwing Lair	BWL	Armor:154|Agility:14|Stamina:15|Haste:1	Armor:154|Agility:14|Stamina:15|Haste:1	
60807	Grave Robber's Treads	131.03	ok		dungeon						Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:121|Stamina:15|Strength:10|Hit:1	Armor:121|Stamina:15|Strength:10|Hit:1	
20053	Highlander's Lizardhide Boots	125.5	ok	A	rep						Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
20167	Defiler's Lizardhide Boots	125.5	ok	H	rep						Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
83442	Miasma Walkers	120.51	ok		dungeon						Karazhan Crypt · Marrowspike	Karazhan Crypt	Strength:9|Agility:24|Armor:131|Stamina:9	Strength:9|Agility:24|Armor:131|Stamina:9	
61005	Boots of Flowing Sands	118.89	ok		rep						Reputation · Wardens of Time	Wardens of Time	Agility:14|Hit:1|Armor:187|Stamina:16	Agility:14|Hit:1|Armor:187|Stamina:16	
22472	Boots of Ferocity	116.55	check		dungeon						Dire Maul (East)	Dire Maul (East)	Strength:13|Agility:13|Armor:118|Stamina:13	Strength:13|Agility:13|Armor:118|Stamina:13	
58230	Plaguewalker Boots	115.5	ok		rep						Reputation · Argent Dawn	Argent Dawn	Armor:121|Strength:13|Agility:13|Haste:1	Armor:121|Strength:13|Agility:13|Haste:1	
80618	Revantusk Stalker's Boots	114.7	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Armor:125|Agility:20|Stamina:10|AP:20	Armor:125|Agility:20|Stamina:10|AP:20	
80518	Quel'dorei Assassin's Boots	114.65	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:20|Agility:20|Armor:125|Stamina:10	AP:20|Agility:20|Armor:125|Stamina:10	
13210	Pads of the Dread Wolf	109.08	ok		dungeon						Lower Blackrock Spire	LBRS	Armor:116|Stamina:14|AP:40	Armor:116|Stamina:14|AP:40	
14641	Cadaverous Walkers	106.94	ok		dungeon						Scholomance · Instructor Malicia	Scholomance	Armor:118|Stamina:20|AP:24	Armor:118|Stamina:20|AP:24	
11675	Shadefiend Boots	103.8	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:109|Strength:10|Agility:11|Stamina:13	Armor:109|Strength:10|Agility:11|Stamina:13	
33252	Hazardous Environment Stompers	99.2	ok		th						Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:148|Stamina:12|AP:24|SpellPower:14	Armor:148|Stamina:12|AP:24|SpellPower:14	
65023	Boots of the Wind	95.96	ok		crafted						Crafted · Leatherworking	Crafted	Agility:13|Haste:1|Armor:95|Stamina:8	Agility:13|Haste:1|Armor:95|Stamina:8	
18506	Mongoose Boots	95.51	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Agility:23|Armor:120|Stamina:9	Agility:23|Armor:120|Stamina:9	
12553	Swiftwalker Boots	95.12	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:4|Agility:21|Armor:115|Stamina:7	Strength:4|Agility:21|Armor:115|Stamina:7	
60568	Incendosaur Skin Boots	94.7	ok		dungeon						Hateforge Quarry · High Foreman Bargul Blackhammer	Hateforge Quarry	Armor:110|Stamina:12|AP:32	Armor:110|Stamina:12|AP:32	
18043	Coal Miner Boots	94.16	ok		dungeon						Blackrock Depths · Hurley Blackbreath	Blackrock Depths	Armor:112|Stamina:17|Strength:9	Armor:112|Stamina:17|Strength:9	
16982	Corehound Boots	93.8	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:131|Agility:14|Stamina:13	Armor:131|Agility:14|Stamina:13	
16711	Shadowcraft Boots	90.72	ok		dungeon						Scholomance	Scholomance	Agility:21|Armor:115|Stamina:9	Agility:21|Armor:115|Stamina:9	
18476	Mud Stained Boots	90	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Armor:106|Strength:10|Stamina:15	Armor:106|Strength:10|Stamina:15	
18716	Ash Covered Boots	87.95	ok		dungeon						Stratholme · Archivist Galford	Stratholme	Armor:118|Agility:13|Stamina:13|Dodge:1	Armor:118|Agility:13|Stamina:13|Dodge:1	
7390	Dusky Boots	83.83	ok		dungeon						Crafted · Leatherworking	Crafted	Armor:83|Stamina:5|Agility:12|Haste:1	Armor:83|Stamina:5|Agility:12|Haste:1	
19052	Dawn Treaders	77.2	ok		rep						Reputation · Argent Dawn	Argent Dawn	Armor:114|Stamina:18|Dodge:1	Armor:114|Stamina:18|Dodge:1	
17728	Albino Crocscale Boots	77.05	ok		dungeon						Maraudon	Maraudon	Agility:20|Armor:105|Stamina:5	Agility:20|Armor:105|Stamina:5	
22760	Bramblewood Boots	72.8	ok		crafted						Crafted · Leatherworking (pattern: Cenarion Circle)	Crafted	Armor:132|Agility:6|Stamina:9	Armor:132|Agility:6|Stamina:9	
61327	Boots of Espionage	66.66	ok		dungeon						Gilneas City	Gilneas City	Armor:102|Stamina:15|Dodge:1	Armor:102|Stamina:15|Dodge:1	
61587	Old Hunter's Boots	64.1	ok		rare						Rare Mobs	Rare spawn	Armor:102|Agility:11|Stamina:6	Armor:102|Agility:11|Stamina:6	
81219	Chieftain's Ceremonial Anklewraps	55.6	ok	H	rep						Reputation · Thunder Bluff	Thunder Bluff	Armor:102|Agility:14|Intellect:11	Armor:102|Agility:14|Intellect:11	
33391	Path of the Ursa	166.76	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:154|Strength:15|Agility:22|Stamina:22	Armor:154|Strength:15|Agility:22|Stamina:22	
47353	Stormrage Slippers	101.62	ok		bwl					4	Blackwing Lair	BWL	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	
#R
#S	Rings	2
47389	Band of the Dreamwalker	144.2	ok		naxx						Naxxramas	Naxx	Strength:20|Armor:130|Stamina:25|Defense:5	Strength:20|Armor:130|Stamina:25|Defense:5	
55123	Loop of Hardened Slate	139.6	ok		kara40						Tower of Karazhan · Rupturan the Broken	K40	Armor:200|Strength:13|Stamina:19|Defense:7	Armor:200|Strength:13|Stamina:19|Defense:7	
33269	Signet of Screaming Nightmares	136.7	ok		th						Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Agility:13|Stamina:13|Intellect:13|Crit:2|Hit:1	Agility:13|Stamina:13|Intellect:13|Crit:2|Hit:1	
23018	Signet of the Fallen Defender	135.1	ok		naxx						Naxxramas · Instructor Razuvious	Naxx	Armor:140|Stamina:24|Hit:1	Armor:140|Stamina:24|Hit:1	
33275	Signet of Howling Nightmares	126.6	ok		th						Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Strength:13|Spirit:13|Hit:2|Crit:1	Strength:13|Spirit:13|Hit:2|Crit:1	
17063	Band of Accuria	119.32	ok		mc						Molten Core	MC	Agility:16|Hit:2|Stamina:10	Agility:16|Hit:2|Stamina:10	
19384	Master Dragonslayer's Ring	114.9	ok		bwl						Blackwing Lair	BWL	AP:48|Hit:1|Stamina:14	AP:48|Hit:1|Stamina:14	
23038	Band of Unnatural Forces	113.9	ok		naxx						Naxxramas	Naxx	AP:52|Hit:1|Crit:1	AP:52|Hit:1|Crit:1	
55353	Mephistroth's Cunning	112.94	ok		kara40						Tower of Karazhan	K40	Agility:32|Hit:1|Haste:1	Agility:32|Hit:1|Haste:1	
33259	Ormanos' Hollow Finger	110.35	ok		th						Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Armor:125|Stamina:15|Hit:1	Armor:125|Stamina:15|Hit:1	
21205	Signet Ring of the Bronze Dragonflight	102.38	ok		soon						Reputation · Brood of Nozdormu	Reputation	Agility:24|Hit:1|Stamina:13	Agility:24|Hit:1|Stamina:13	
19325	Don Julio's Band	102.1	ok		pvp						Reputation · Stormpike Guard	Honor	AP:16|Hit:1|Crit:1|Stamina:11	AP:16|Hit:1|Crit:1|Stamina:11	
55508	Brand of Karazhan	100.1	ok		kara40						Tower of Karazhan	K40	Strength:17|Hit:1|Haste:1	Strength:17|Hit:1|Haste:1	
83237	Band of Ancient Lethality	99.45	ok		wbl						World boss · Concavius	Concavius	Agility:15|Hit:1|Haste:1|Stamina:6	Agility:15|Hit:1|Haste:1|Stamina:6	
56062	Blackwing Signet of Command	98.9	ok		bwl						Blackwing Lair	BWL	Strength:18|Agility:6|Armor:100|Stamina:6|Defense:8	Strength:18|Agility:6|Armor:100|Stamina:6|Defense:8	
21408	Band of Unending Life	97.61	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Strength:10|Agility:13|Haste:1|Stamina:13	Strength:10|Agility:13|Haste:1|Stamina:13	
21601	Ring of Emperor Vek'lor	95.58	ok		aq40						Temple of Ahn'Qiraj · The Twin Emperors	AQ40	Armor:100|Stamina:18|Defense:9|Agility:12	Armor:100|Stamina:18|Defense:9|Agility:12	
19432	Circle of Applied Force	93.94	ok		bwl						Blackwing Lair	BWL	Strength:15|Agility:22|Stamina:12	Strength:15|Agility:22|Stamina:12	
61195	Ring of Nordrassil	92.4	ok		es						Emerald Sanctum	ES	Armor:120|Stamina:18|Strength:6|Dodge:2	Armor:120|Stamina:18|Strength:6|Dodge:2	
21677	Ring of the Qiraji Fury	92.2	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:40|Crit:1|Stamina:12	AP:40|Crit:1|Stamina:12	
21477	Ring of Fury	85.9	ok		aq20						Ruins of Ahn'Qiraj	AQ20	AP:30|Hit:1|Stamina:9	AP:30|Hit:1|Stamina:9	
21200	Signet Ring of the Bronze Dragonflight	84.62	ok		soon						Reputation · Brood of Nozdormu	Reputation	Stamina:24|Defense:7|Strength:13	Stamina:24|Defense:7|Strength:13	
18821	Quick Strike Ring	84.4	ok		mc						Molten Core	MC	AP:30|Strength:5|Crit:1|Stamina:8	AP:30|Strength:5|Crit:1|Stamina:8	
19376	Archimtiros' Ring of Reckoning	83.58	ok		bwl						Blackwing Lair	BWL	Stamina:28|Agility:14	Stamina:28|Agility:14	
18879	Heavy Dark Iron Ring	82.6	ok		mc						Molten Core	MC	Armor:110|Stamina:20|Defense:5	Armor:110|Stamina:20|Defense:5	
21596	Ring of the Godslayer	79.79	ok		aq40						Temple of Ahn'Qiraj	AQ40	Agility:27|Stamina:17	Agility:27|Stamina:17	
18813	Ring of Binding	79.21	ok		ony						Onyxia's Lair	Ony	Armor:125|Stamina:16|Defense:6	Armor:125|Stamina:16|Defense:6	
60006	Ring of Blood	76.4	ok		pvp						Blood Ring	Honor	AP:22|Crit:1|Stamina:13	AP:22|Crit:1|Stamina:13	
56094	Golden Runed Ring	75.76	ok		crafted						Lower Blackrock Spire	Crafted	Strength:9|Agility:8|Haste:1|Stamina:8|Crit:1	Strength:9|Agility:8|Haste:1|Stamina:8|Crit:1	
19925	Band of Jin	75.68	ok		zg						Zul'Gurub	ZG	Agility:14|Hit:1|Stamina:8	Agility:14|Hit:1|Stamina:8	
21182	Band of Earthen Might	75.1	ok		rep						Reputation · Cenarion Circle	Cenarion Circle	Strength:6|Hit:1|Crit:1	Strength:6|Hit:1|Crit:1	
20624	Ring of the Unliving	74.14	ok		wbl						World boss · Emeriss	Emeriss	Agility:22|Stamina:18	Agility:22|Stamina:18	
2246	Myrmidon's Signet	70.39	ok		rare						World drop	Rare spawn	Strength:10|Agility:7|Stamina:17	Strength:10|Agility:7|Stamina:17	
17713	Blackstone Ring	69.3	ok		dungeon						Maraudon	Maraudon	AP:20|Hit:1|Stamina:6	AP:20|Hit:1|Stamina:6	
22722	Seal of the Gurubashi Berserker	68.6	ok		zg						Zul'Gurub	ZG	Stamina:13|AP:40	Stamina:13|AP:40	
19514	Protector's Band	67.24	ok		pvp						Warsong Gulch	Honor	Strength:12|Agility:12|Stamina:10	Strength:12|Agility:12|Stamina:10	
19510	Legionnaire's Band	67.2	ok	H	pvp	p					Warsong Gulch	Honor	Strength:12|Agility:12|Stamina:10	Strength:12|Agility:12|Stamina:10	
33249	Asphyxiating Root	66.6	ok		th						Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Haste:1|AP:40	Haste:1|AP:40	
60366	Gore Ring of the Gladiator	66.2	ok		pvp	p			Blood Ring reputation		Blood Ring	Honor	AP:20|Strength:9|Stamina:12	AP:20|Strength:9|Stamina:12	
61545	Shadeflayer's Sigil	66.1	ok		rare						Rare Mobs	Rare spawn	Hit:1|AP:30	Hit:1|AP:30	
80760	Spireblade Band	65.95	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:10|Agility:5|Hit:1	Strength:10|Agility:15|Hit:1	
21695	Angelista's Touch	64.4	ok		aq40						Temple of Ahn'Qiraj · The Bug Family	AQ40	Strength:11|Stamina:17|Dodge:1|Defense:6	Strength:11|Stamina:17|Dodge:1|Defense:6	
21196	Signet Ring of the Bronze Dragonflight	63.9	ok		soon						Reputation · Brood of Nozdormu	Reputation	Strength:10|Stamina:18|Defense:5	Strength:10|Stamina:18|Defense:5	
19898	Seal of Jin	63.4	ok		zg						Zul'Gurub	ZG	AP:20|Crit:1|Stamina:8	AP:20|Crit:1|Stamina:8	
33214	Loop of Subterfuge	61.9	ok		pvp	p					Blood Ring	Honor	Strength:9|Agility:10|Stamina:12	Strength:9|Agility:10|Stamina:12	
20721	Band of the Cultist	60.64	ok		rep						World drop	World drop	Strength:7|Agility:12|Stamina:12	Strength:7|Agility:12|Stamina:12	
18500	Tarnished Elven Ring	59.65	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Strength:10|Agility:15|Hit:1	Strength:10|Agility:15|Hit:1	
18522	Band of the Ogre King	59.4	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Stamina:13|Strength:14	Stamina:13|Strength:14	
19873	Overlord's Crimson Band	57.58	ok		zg						Zul'Gurub	ZG	Stamina:10|Defense:7|Strength:9|Agility:8	Stamina:10|Defense:7|Strength:9|Agility:8	
61262	Royal Signet of Blackwald II	57.5	ok		kara10						Lower Karazhan Halls · Lord Blackwald II	K10	Strength:9|Agility:10|Stamina:10	Strength:9|Agility:10|Stamina:10	
13098	Painweaver Band	57.2	ok		dungeon						Upper Blackrock Spire	UBRS	AP:16|Crit:1|Stamina:7	AP:16|Crit:1|Stamina:7	
83239	Signet of the Voidwalker	56.1	ok		wbl						World boss · Concavius	Concavius	Armor:50|Stamina:18|Dodge:1	Armor:50|Stamina:18|Dodge:1	
11118	Archaedic Stone of the Bear	56.1	ok		dungeon						Uldaman	Uldaman	Armor:50|Stamina:9|Strength:9	Armor:50|Stamina:9|Strength:9	
50189	Ring of Authority	55.31	ok		dungeon						Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:100|Stamina:8|Agility:3|Dodge:1	Armor:100|Stamina:8|Agility:3|Dodge:1	
21189	Might of Cenarius	53.7	ok		rep						Reputation · Cenarion Circle	Cenarion Circle	Stamina:8|Hit:1	Stamina:8|Hit:1	
41062	Peering Eyeball	53.6	ok		rare						Rare spawn · Professor Lysander	Rare spawn	Hit:1|Armor Pen:35	Hit:1|Armor Pen:35	
22961	Band of Reanimation	53.38	ok		naxx						Naxxramas	Naxx	Agility:34	Agility:34	
13373	Band of Flesh	53.11	ok		dungeon						Stratholme · Ramstein the Gorger	Stratholme	Stamina:16|Strength:6|Agility:3	Stamina:16|Strength:6|Agility:3	
22255	Magma Forged Band	49.64	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:7|Agility:12|Stamina:7	Strength:7|Agility:12|Stamina:7	
60793	Signet of Expertise	46.19	ok		dungeon						Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Stamina:8|Strength:8|Agility:7	Stamina:8|Strength:8|Agility:7	
55228	Cinderfall Band	45.05	check		crafted						Crafted · Jewelcrafting	Crafted	AP:13|Strength:5|Agility:5|Stamina:6	AP:13|Strength:5|Agility:5|Stamina:6	
22331	Band of the Steadfast Hero	45.02	ok		dungeon						Scholomance · Kormok	Scholomance	Stamina:12|Defense:7|Strength:7	Stamina:12|Defense:7|Strength:7	
81367	Band of the Old Horde	44	ok		rare						Rare spawn · Blademaster Kargron	Rare spawn	Strength:20	Strength:20	
18302	Band of Vigor	44	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Strength:8|Agility:7|Stamina:7	Strength:8|Agility:7|Stamina:7	
20600	Malfurion's Signet Ring	44	ok		wbl						Emerald Dragons	Emerald Dragons	Stamina:20	Stamina:20	
18701	Innervating Band	43.35	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Agility:15|Stamina:9	Agility:15|Stamina:9	
22680	Band of Resolution	41.9	ok		rep						Reputation · Argent Dawn	Argent Dawn	Stamina:18|Defense:5	Stamina:18|Defense:5	
21526	Band of Icy Depths	41.8	ok		world						Azuregos	Azuregos	Stamina:19	Stamina:19	
11669	Naglering	40.8	ok		dungeon						Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:50|Stamina:10|Defense:5	Armor:50|Stamina:10|Defense:5	
55259	Sapphire Luminescence	40.3	ok		dungeon						Stratholme	Stratholme	Strength:8|Agility:13|Defense:5	Strength:8|Agility:13|Defense:5	
61533	Ring of the Forgotten Hero	40	ok		rare						Rare spawn · Margon the Mighty	Rare spawn	AP:40	AP:40	
23028	Hailstone Band	39.6	ok		naxx						Naxxramas	Naxx	Stamina:18|Dodge:1	Stamina:18|Dodge:1	
60561	Flameforged Lugnut	39.6	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Strength:18	Strength:18	
60499	Ring of Tyvadrius	39.26	ok		dungeon						The Black Morass	The Black Morass	Agility:18|Stamina:5	Agility:18|Stamina:5	
83264	Ring of Sacrifice	39.05	ok		rare						Rare spawn · Crusader Larsarius	Rare spawn	Armor:25|Stamina:24|Strength:-10	Armor:25|Stamina:24|Strength:-10	
55258	Blue Starfire	39	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:7|Agility:8|Stamina:5	Strength:7|Agility:8|Stamina:5	
61034	Band of the Marsh Bog	38.6	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	Agility:12|Stamina:9|Intellect:6|Nature:11	Agility:12|Stamina:9|Intellect:6|Nature:11	
55359	Blazefury Circlet	37.4	check		crafted						Crafted · Jewelcrafting	Crafted	Armor:20|Stamina:14	Armor:20|Stamina:14	
10780	Mark of Hakkar	37.4	ok		dungeon						Sunken Temple	Sunken Temple	Strength:7|Stamina:10	Strength:7|Stamina:10	
22326	Amalgam's Band	36.8	ok		dungeon						Scholomance · Kormok	Scholomance	Stamina:5|Intellect:6|Crit:1|MP5:3	Stamina:5|Intellect:6|Crit:1|MP5:3	
83268	Demon Watcher's Ring	36.1	ok		rare						Rare spawn · Zareth Terrorblade	Rare spawn	Hit:1	Hit:1	
60334	Ring of Eldara	35.5	ok		dungeon						Dire Maul (West)	Dire Maul (West)	Strength:8|Agility:3|Stamina:6|Spirit:3	Strength:8|Agility:3|Stamina:6|Spirit:3	
33123	Loop of Shattered Earth	35.2	ok		rep						Reputation · Earthen Ring	Earthen Ring	Strength:10|Stamina:6	Strength:10|Stamina:6	
17045	Blood of the Martyr	33	ok		dungeon						Stratholme	Stratholme	Stamina:15|Intellect:10	Stamina:15|Intellect:10	
58209	Sizzling Pyrestone Aureole	33	ok		mc						Molten Core	MC	Stamina:15	Stamina:15	
61530	Ring of the Deep Sea	33	ok		rare						Rare Mobs	Rare spawn	Strength:9|Stamina:6|Spirit:5	Strength:9|Stamina:6|Spirit:5	
56065	Opalstone Circle	32.4	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:9|Agility:8	Strength:9|Agility:8	
35002	Band of Martial Defiance	29.4	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7|AP:14	
19912	Overlord's Onyx Band	24.2	ok		zg						Zul'Gurub	ZG	Stamina:11|Dodge:1	Stamina:11|Dodge:1	
35004	Band of Martial Accuracy	15.4	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7	
18399	Ocean's Breeze	28.59	ok		rep					3	Reputation · Hydraxian Waterlords	Hydraxian Waterlords	Strength:4|Agility:7|Stamina:4	Strength:4|Agility:7|Stamina:4	
19397	Ring of Blackrock	26.6	ok		bwl					4	Blackwing Lair · Firemaw	BWL	SpellPower:19|Haste:1	SpellPower:19|Haste:1	
55263	Twilight Opal Cascade	18.84	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Agility:12	Agility:12	
58256	Band of Eldretharr	2.76	ok		rep					3	Reputation · Shen'dralar	Shen'dralar	Defense:6	Defense:6	
61004	Sandswept Ring of Arcanum	37.6	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Stamina:5|Intellect:5|Haste:1|SpellPower:18	Stamina:5|Intellect:5|Haste:1|SpellPower:18	
61251	Medivh's Foresight	26.6	ok		kara10					4	Lower Karazhan Halls · Grizikil	K10	Intellect:6|Spirit:11|Haste:1|SpellPower:16	Intellect:6|Spirit:11|Haste:1|SpellPower:16	
33328	Wispwoven Loop	26.6	ok		th					4	Timbermaw Hold	Timbermaw Hold	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	
58088	True Band of Sulfuras	50.8	ok		mc					4	Molten Core	MC	Stamina:11|Intellect:13|Haste:1|SpellPower:20	Stamina:11|Intellect:13|Haste:1|SpellPower:20	
60547	Band of Calamity	0	ok		dungeon					3	Hateforge Quarry	Hateforge Quarry			
#R
#S	Trinkets	2
22954	Kiss of the Spider	327.9	ok		naxx	P					Naxxramas	Naxx	Hit:1|Crit:1|Haste:10	Hit:1|Crit:1|Haste:10	
23206	Mark of the Champion	150	ok		naxx	O					Naxxramas	Naxx	AP:150	AP:150	
17774	Mark of the Chosen	104.48	ok		dungeon	P					Maraudon · Quest: The Pariah's Instructions	Maraudon	Stamina:25|Strength:25|Agility:25	Stamina:25|Strength:25|Agility:25	
19406	Drake Fang Talisman	128.2	ok		bwl						Blackwing Lair	BWL	AP:56|Hit:2|Dodge:1	AP:56|Hit:2|Dodge:1	
23041	Slayer's Crest	107.3	ok		naxx						Naxxramas	Naxx	AP:64	AP:64	
61194	The Heart of Dreams	104.8	ok		es						Emerald Sanctum · Solnius 1	ES	Crit:2|Haste:2	Crit:2|Haste:2	
60559	Hatereaver Cog	92.6	ok		dungeon						Hateforge Quarry · Hatereaver Annihilator	Hateforge Quarry	Armor:120|Stamina:12|Haste:1	Armor:120|Stamina:12|Haste:1	
55131	Shieldrender Talisman	84	ok		kara40						Tower of Karazhan	K40	AP:84	AP:84	
60501	Whip of Encouragement	79.8	ok		dungeon						Stormwind Vault · Vault Armory Equipment	Stormwind Vault	Haste:3	Haste:3	
61816	Araxxna's Husk	79.2	ok		kara10						Lower Karazhan Halls	K10	Armor:140|Stamina:15|Dodge:1	Armor:140|Stamina:15|Dodge:1	
14557	The Lion Horn of Stormwind	66.5	ok		rare						World drop	Rare spawn	Haste:25	Haste:25	
13966	Mark of Tyranny	59.4	ok		dungeon						Upper Blackrock Spire	UBRS	Armor:180|Dodge:1	Armor:180|Dodge:1	
80674	Corrosive Core	56.1	ok		dungeon						Hateforge Quarry	Hateforge Quarry	Hit:1|Armor Pen:40	Hit:1|Armor Pen:40	
58247	Champion's Insignia	55	ok	H	pvp	pT					Hall of Legends · Akogg Tuskblood · 5000 Honor Points, 250 Arena Points	Honor		Stamina:25	
55275	Slivers of Nullification	55	ok		kara40						Tower of Karazhan	K40	Stamina:25	Stamina:25	
61299	Shawl of the Castellan	53.2	ok		kara10						Lower Karazhan Halls · Moroes	K10	Haste:2|Dodge:1	Haste:2|Dodge:1	
13965	Blackhand's Breadth	51.6	ok		dungeon						Upper Blackrock Spire	UBRS	Crit:2	Crit:2	
33153	Ignited Obsidian Scale	50	ok		ony						Onyxia's Lair	Ony			
11811	Smoking Heart of the Mountain	49.5	ok		dungeon						Blackrock Depths · Lord Roccor	Blackrock Depths	Armor:150	Armor:150	
33177	Draenic Ritual Drums	48.6	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	Agility:8|Stamina:10|AP:14	Agility:8|Stamina:10|AP:14	
61511	Scale of the Makrura	48.5	ok		rare						Rare spawn · Stoneshell	Rare spawn	Armor:140|Defense:5	Armor:140|Defense:5	
61059	Mossheart's Heart	47.85	ok		dungeon						The Black Morass	The Black Morass	Armor:145	Armor:145	
33211	Smuggled First War Insignia	47.8	ok		pvp	p					Blood Ring	Honor	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
21180	Earthstrike	46.7	ok		rep						Reputation · Cenarion Circle	Cenarion Circle			
55101	King's Edict	43.4	ok		kara40						Tower of Karazhan	K40	Stamina:17|Dodge:1|Defense:13	Stamina:17|Dodge:1|Defense:13	
17082	Shard of the Flame	35.2	ok		mc						Molten Core	MC	Stamina:16	Stamina:16	
18537	Counterattack Lodestone	34	ok		dungeon						Dire Maul (North)	Dire Maul (North)	AP:34	AP:34	
58211	Molten Emberstone	33.3	ok		mc						Molten Core	MC			
61585	Brawling Trophy	33.2	ok		pvp	p			Blood Ring reputation		Rare Mobs	Honor	AP:20|Armor:40	AP:20|Armor:40	
33081	Flask of Petrified Gold	33	ok		bwl						Blackwing Lair	BWL	Stamina:15	Stamina:15	
33248	Fetish of the Endless Bond	33	ok		th						Timbermaw Hold	Timbermaw Hold	Stamina:15	Stamina:15	
33277	Will of the Chieftain	33	ok		th						Timbermaw Hold	Timbermaw Hold	Stamina:15	Stamina:15	
84504	Lasher's Whip	33	ok		es						Emerald Sanctum	ES	Stamina:15	Stamina:15	
33149	Battle Standard of the Broodcommander	27	ok		ony						Onyxia's Lair	Ony			
55268	Quicksilver Whirl	26.4	ok		crafted						Crafted · Jewelcrafting	Crafted	Strength:12|Intellect:10	Strength:12|Intellect:10	
55364	Guardbreaker Charm	26	ok		crafted						Crafted · Jewelcrafting	Crafted	AP:26	AP:26	
61263	Tooth of the Packlord	25	ok		kara10						Lower Karazhan Halls	K10			
23570	Jom Gabbar	10.8	ok		aq40						Temple of Ahn'Qiraj	AQ40			
35005	Sigil of Authority	0	ok		pvp	pT			1,600 honor		Hall of Legends · Akogg Tuskblood · 1600 Honor Points	Honor			
11815	Hand of Justice	20	ok		dungeon						Blackrock Depths	Blackrock Depths	AP:20	AP:20	
33308	Whispering Fragment of Aln	0	ok		th						Peroth'arn	Peroth'arn			
11810	Force of Will	3.22	ok		dungeon					3	Blackrock Depths · General Angerforge	Blackrock Depths	Defense:7	Defense:7	
17902	Stormpike Insignia Rank 4	0	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17903	Stormpike Insignia Rank 5	0	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17904	Stormpike Insignia Rank 6	0	ok	A	rep					4	Reputation · Stormpike Guard	Stormpike Guard	Dodge:2	Dodge:2	
17907	Frostwolf Insignia Rank 4	0	ok	H	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17908	Frostwolf Insignia Rank 5	0	ok	H	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17909	Frostwolf Insignia Rank 6	0	ok	H	rep					4	Reputation · Stormpike Guard	Stormpike Guard	Dodge:2	Dodge:2	
18370	Vigilance Charm	0	ok		dungeon					3	Dire Maul (West) · Immol'thar	Dire Maul (West)	Dodge:2	Dodge:2	
19024	Arena Grand Master	0	ok		rep					3	Event · Gurubashi Arena	Gurubashi Arena	Dodge:1	Dodge:1	
19431	Styleen's Impeding Scarab	5.98	ok		bwl					4	Blackwing Lair · Flamegor	BWL	Defense:13	Defense:13	
33244	Kodiak's Collar	23.55	ok		th					3	Timbermaw Hold · Rotgrowl	Timbermaw Hold	Agility:15|SpellPower:18	Agility:15|SpellPower:18	
55363	Grail of Forgotten Memories	50.8	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:11|Haste:1	Stamina:11|Haste:1	
60570	Dark Iron Hooked Net	7.85	ok		dungeon					3	Hateforge Quarry · High Foreman Bargul Blackhammer	Hateforge Quarry	Agility:5	Agility:5	
65105	Scale of the Wakener	0	ok		wbl					4	World boss · Taerar	Taerar	Dodge:2	Dodge:2	
13209	Seal of the Dawn	0	ok		dungeon					3	Stratholme	Stratholme			
18406	Onyxia Blood Talisman	3.22	ok		ony					4	Onyxia's Lair	Ony	Defense:7	Defense:7	
19948	Zandalarian Hero Badge	0	ok		zg					4	Zul'Gurub	ZG			
21181	Grace of Earth	0	ok		rep					3	Reputation · Cenarion Circle	Cenarion Circle			
21647	Fetish of the Sand Reaver	0	ok		aq40					4	Temple of Ahn'Qiraj	AQ40			
21670	Badge of the Swarmguard	0	ok		aq40					4	Temple of Ahn'Qiraj	AQ40			
23001	Eye of Diminution	0	ok		naxx					4	Naxxramas	Naxx	SpellCrit:3	SpellCrit:3	
33276	Unity of the Timbermaw	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	SpellPower:15	SpellPower:15	
33284	Claw of the Befouler	0	ok		th					4	Timbermaw Hold	Timbermaw Hold			
61014	Temporal Anomaly	0	ok		dungeon					4	The Black Morass	The Black Morass	SpellHit:1|SpellPower:23	SpellHit:1|SpellPower:23	
#R
#S	2H Weapon	1
22632	Atiesh, Greatstaff of the Guardian	714.8	ok		naxx						Naxxramas	Naxx	AP:600|Haste:2|Agility:45|Stamina:28	AP:322|Haste:2|Agility:45|Stamina:22	
22798	Might of Menethil	602.8	ok		naxx						Naxxramas	Naxx	AP:406|Strength:20|Crit:2|Stamina:46	AP:406|Strength:20|Crit:2|Stamina:46	
55116	Raka'shishi, Spear of the Adrift Hunt	586.87	ok		kara40						Tower of Karazhan	K40	AP:448|Agility:31|Stamina:41	AP:448|Agility:31|Stamina:41	
33305	Vor’ethil, the Broken Shadow	461.6	ok		th						Ursol	Ursol	AP:294|Strength:52|Haste:2	AP:294|Strength:52|Haste:2	
23039	The Eye of Nerub	441.05	ok		naxx						Naxxramas	Naxx	AP:322|Haste:2|Agility:45|Stamina:22	AP:322|Haste:2|Agility:45|Stamina:22	
19357	Herald of Woe	393.89	ok		bwl						Blackwing Lair · Flamegor	BWL	AP:224|Strength:31|Agility:17|Haste:1|Stamina:22	AP:224|Strength:31|Agility:17|Haste:1|Stamina:22	
33150	Yoxtez, Black Breath of the Dragonflight	379.72	ok		ony						Onyxia's Lair	Ony	AP:224|Agility:36|Haste:1|Stamina:33	AP:224|Agility:36|Haste:1|Stamina:33	
21635	Barb of the Sand Reaver	370.57	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:238|Agility:41|Stamina:31	AP:238|Agility:41|Stamina:31	
33905	Partisan's Pig Sticker	325.8	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Strength:24|Stamina:36|Crit:1|AP:168	
84503	Nature's Gift	319.14	ok		es						Emerald Sanctum	ES	AP:168|Strength:28|Agility:22|Stamina:25|Dodge:1	AP:168|Strength:28|Agility:22|Stamina:25|Dodge:1	
61650	Jadestone Skewer	316.63	ok		es						Quest: The Claw of Erennius	ES	AP:196|Agility:39|Stamina:27	AP:196|Agility:39|Stamina:27	
19358	Draconic Maul	292.8	ok		bwl						Blackwing Lair · Trash Mobs	BWL	AP:140|Strength:27|Crit:2|Stamina:19	AP:140|Strength:27|Crit:2|Stamina:19	
18803	Finkle's Lava Dredger	265	ok		mc						Molten Core · Majordomo Executus	MC	AP:210|Stamina:25	AP:210|Stamina:25	
61044	Gavel of the Northwind	259.8	ok		dungeon						The Black Morass	The Black Morass	AP:84|Strength:12|Hit:1|Armor:250|Stamina:14	AP:84|Strength:12|Hit:1|Armor:250|Stamina:14	
84603	Rod of the Churning Hourglass	256.95	ok		rep						Reputation · Wardens of Time	Wardens of Time	AP:112|Strength:15|Agility:15|Haste:2|Stamina:16	AP:112|Strength:15|Agility:15|Haste:2|Stamina:16	
19946	Tigule's Harpoon	228.2	ok		zg						Zul'Gurub	ZG	AP:112|Hit:2|Stamina:20	AP:112|Hit:2|Stamina:20	
19167	Blackfury	219.8	ok		dungeon						Blackrock Depths	Blackrock Depths	AP:84|Strength:35|Crit:1|Stamina:15	AP:84|Strength:35|Crit:1|Stamina:15	
19944	Nat Pagle's Fish Terminator	202	ok		zg						Zul'Gurub	ZG	AP:70|Strength:41|Stamina:19	AP:70|Strength:41|Stamina:19	
55495	Zandalar Predator's Glaive	198.4	ok		world						Cla'ckora	Cla'ckora	Stamina:23|AP:36|Hit:2	Stamina:23|AP:36|Hit:2	
50429	Spear of the Endless Hunt	183.9	ok		dungeon						The Black Morass	The Black Morass	AP:122|Hit:1|Crit:1	AP:122|Hit:1|Crit:1	
81369	Blade of the Blademaster	182.4	ok		rare						Rare spawn · Blademaster Kargron	Rare spawn	AP:56|Strength:17|Crit:2|Stamina:17	AP:56|Strength:17|Crit:2|Stamina:17	
83440	Boneshatter Maul	172.8	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:70|Strength:35|Crit:1	AP:70|Strength:35|Crit:1	
55100	Checkmate	171	ok		kara40						Tower of Karazhan	K40	Agility:40|Stamina:25|Haste:2	Agility:40|Stamina:25|Haste:2	
80538	Quel'dorei Ranger's Spear	163.4	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	AP:120|Crit:1|Stamina:8	AP:120|Crit:1|Stamina:8	
80531	Quel'dorei Guardian's Warhammer	163.4	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
80631	Revantusk Watcher's Maul	163.4	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
80638	Revantusk Shadow Hunter's Striker	163.4	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Stamina:8|Crit:1|AP:120	Stamina:8|Crit:1|AP:120	
83461	Cryptkeeper's Pike	161.1	ok		dungeon						Karazhan Crypt	Karazhan Crypt	AP:70|Strength:25|Hit:1	AP:70|Strength:25|Hit:1	
33901	Partisan's Pulverizer	157.8	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Strength:24|Stamina:36|Crit:1	
18531	Unyielding Maul	140.58	ok		dungeon						Dire Maul (North) · Tribute Run	Dire Maul (North)	Armor:250|Stamina:12|Defense:8|AP:28	Armor:250|Stamina:12|Defense:8|AP:28	
60498	Halberd of the Bronze Defender	136	ok		dungeon						The Black Morass	The Black Morass	AP:70|Strength:24|Stamina:6	AP:70|Strength:24|Stamina:6	
61595	Sharpened Iron Bar	130.1	ok		dungeon						Stormwind Vault	Stormwind Vault	Strength:15|Stamina:16|Hit:1|Crit:1	Strength:15|Stamina:16|Hit:1|Crit:1	
20696	Crystal Spiked Maul	128.8	ok		rare						World drop	Rare spawn	Strength:16|Crit:2|AP:42	Strength:16|Crit:2|AP:42	
19323	The Unstoppable Force	126.4	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Strength:19|Stamina:15|Crit:2	Strength:19|Stamina:15|Crit:2	
61264	Ansirem's Runeweaver	125.95	ok		kara10						Lower Karazhan Halls · Moroes	K10	Armor:275|Stamina:16	Armor:275|Stamina:16	
13056	Frenzied Striker	125.4	ok		rare						World drop	Rare spawn	Hit:2|Haste:2	Hit:2|Haste:2	
943	Warden Staff	114.6	ok		rare						World drop	Rare spawn	Armor:260|Stamina:11|Defense:10	Armor:260|Stamina:11|Defense:10	
55272	Arcanum Baton	100.5	ok		crafted						Crafted · Jewelcrafting	Crafted	Agility:16|Stamina:14|AP:18|Haste:1	Agility:16|Stamina:14|AP:18|Haste:1	
12776	Enchanted Battlehammer	98.6	ok		crafted						Crafted · Blacksmithing (pattern: Stratholme)	Crafted	Stamina:12|Dodge:1|Hit:2	Stamina:12|Dodge:1|Hit:2	
11921	Impervious Giant	97.6	ok		dungeon						Blackrock Depths	Blackrock Depths	Armor:30|Hit:1|Crit:2	Armor:30|Hit:1|Crit:2	
21703	Hammer of Ji'zhi	92.4	ok		aq40						Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Strength:16|Stamina:26|Intellect:22|SpellPower:30	Strength:16|Stamina:26|Intellect:22|SpellPower:30	
13167	Fist of Omokk	90.2	ok		dungeon						Lower Blackrock Spire · Omokk	LBRS	Strength:29|Stamina:12	Strength:29|Stamina:12	
13372	Slavedriver's Cane	90.2	ok		dungeon						Stratholme · Ramstein the Gorger	Stratholme	Strength:29|Stamina:12	Strength:29|Stamina:12	
55037	Gryphon Tamer Longstaff	85.1	ok	A	rep						Reputation · Wildhammer Clan	Wildhammer Clan	Agility:17|Stamina:12|AP:32	Agility:17|Stamina:12|AP:32	
18725	Peacemaker	81.8	ok		dungeon						Stratholme	Stratholme	Crit:1|AP:56	Crit:1|AP:56	
41076	Aspect of Seradane	80.1	ok		es						Emerald Sanctum	ES	Agility:28|Hit:1	Agility:28|Hit:1	
13047	Twig of the World Tree	77	ok		rare						World drop	Rare spawn	Strength:14|Stamina:21|Spirit:12	Strength:14|Stamina:21|Spirit:12	
61277	Fist of the Forgotten Order	77	ok		kara10						Lower Karazhan Halls	K10	Strength:25|Stamina:10	Strength:25|Stamina:10	
61030	The Murkfisher	70.7	ok		dungeon						The Black Morass	The Black Morass	Strength:10|Agility:10|Stamina:15	Strength:10|Agility:10|Stamina:15	
22314	Huntsman's Harpoon	69	ok		dungeon						Dire Maul (East)	Dire Maul (East)	Agility:35|AP:14	Agility:35|AP:14	
13937	Headmaster's Charge	66	ok		dungeon						Scholomance · Darkmaster Gandling	Scholomance	Stamina:30|Spirit:20	Stamina:30|Spirit:20	
21806	Gavel of Qiraji Authority	66	ok		aq20						Ruins of Ahn'Qiraj · Captain Qeez	AQ20	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	
60413	The Cruel Blade	65.4	ok		dungeon						Stormwind Vault	Stormwind Vault	Stamina:18|Crit:1	Stamina:18|Crit:1	
55504	Anchor of the Wavecutter	64.7	ok		world						World boss · Cla'ckora	Cla'ckora	Strength:13|Intellect:11|Hit:1|SpellPower:32	Strength:13|Intellect:11|Hit:1|SpellPower:32	
61534	Fisher's Harpoon	63.5	ok		rare						Rare Mobs	Rare spawn	Agility:18|Stamina:16	Agility:18|Stamina:16	
17182	Sulfuras, Hand of Ragnaros	52.8	ok		mc						Molten Core	MC	Strength:12|Stamina:12	Strength:12|Stamina:12	
9449	Manual Crowd Pummeler	43.05	ok		dungeon						Gnomeregan · Crowd Pummeler 960	Gnomeregan	Strength:16|Agility:5	Strength:16|Agility:5	
12796	Hammer of the Titans	33	ok		dungeon						Stratholme	Stratholme	Strength:15	Strength:15	
11803	Force of Magma	30.8	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:14	Strength:14	
33140	Draenethyst Juggernaut	24.8	ok		rep						Reputation · Draenei Exiles	Draenei Exiles	Agility:6|Stamina:7	Agility:6|Stamina:7	
17073	Earthshaker	22	ok		mc						Molten Core	MC	AP:22	AP:22	
40080	Thunderforge Lance	11	ok		dungeon						Maraudon	Maraudon	Strength:5	Strength:5	
18502	Monstrous Glaive	57.4	ok		dungeon					3	Dire Maul (North) · Captain Kromcrush	Dire Maul (North)	Stamina:24|Defense:10	Stamina:24|Defense:10	
20660	Stonecutting Glaive	82.64	ok		rep					3	Event · Abyssal Council	Abyssal Council	Strength:29|Agility:12	Strength:29|Agility:12	
22208	Lavastone Hammer	52.8	ok		dungeon					3	Blackrock Depths · Magmus	Blackrock Depths	Strength:10|Stamina:14|Intellect:12|SpellPower:20	Strength:10|Stamina:14|Intellect:12|SpellPower:20	
22801	Spire of Twilight	106	ok		naxx					4	Naxxramas · Thaddius	Naxx	Stamina:24|Intellect:30|Haste:2|MP5:8|Healing:178	Stamina:24|Intellect:30|Haste:2|MP5:8|Healing:178	
22809	Maul of the Redeemed Crusader	90.4	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Stamina:29|Intellect:20|Haste:1|SpellPower:40	Stamina:29|Intellect:20|Haste:1|SpellPower:40	
60383	Fleetmaster's Cane	29.53	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Agility:9|Stamina:7|Intellect:27|Spirit:21	Agility:9|Stamina:7|Intellect:27|Spirit:21	
61208	Staff of the Dreamer	26.6	ok		es					4	Emerald Sanctum · Solnius 1	ES	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	
61532	Grand Slammer	57.2	ok		rare					3	Rare spawn · Margon the Mighty	Rare spawn	Strength:26	Strength:26	
83262	Scarlet Wanderer's Hammer	57.2	ok		rare					3	Rare spawn · Crusader Larsarius	Rare spawn	Strength:18|Stamina:8|Intellect:12|Healing:20	Strength:18|Stamina:8|Intellect:12|Healing:20	
13393	Malown's Slam	0	ok		dungeon					3	Stratholme	Stratholme			
14531	Frightskull Shaft	0	ok		dungeon					3	Scholomance	Scholomance			
19963	Pitchfork of Madness	0	ok		zg					3	Zul'Gurub	ZG			
#R
#S	1H Weapon	1
55276	Forgotten Raven's Mallet	467.9	ok		kara40						Tower of Karazhan	K40	AP:392|Armor:130|Stamina:15|Dodge:1	AP:392|Armor:130|Stamina:15|Dodge:1	
21268	Blessed Qiraji War Hammer	355.18	ok		aq40						Temple of Ahn'Qiraj	AQ40	AP:280|Strength:10|Armor:70|Stamina:12|Defense:8	AP:280|Strength:10|Armor:70|Stamina:12|Defense:8	
22988	The End of Dreams	350.6	ok		naxx						Naxxramas · Grobbulus	Naxx	AP:322|Stamina:13	AP:322|Stamina:13	
20580	Hammer of Bestial Fury	300.2	ok		wbl						World boss · Ysondre	Ysondre	AP:210|Strength:13|Armor:100|Stamina:13	AP:210|Strength:13|Armor:100|Stamina:13	
21407	Mace of Unending Life	265.29	ok		aq20						Ruins of Ahn'Qiraj · Moam	AQ20	AP:196|Strength:9|Agility:7|Armor:50|Stamina:10|Dodge:1	AP:196|Strength:9|Agility:7|Armor:50|Stamina:10|Dodge:1	
51797	Claw of the Wildshifter	206	ok		world						Dark Reaver of Karazhan	Dark Reaver of Karazhan	AP:140|Strength:15|Armor:60|Stamina:6	AP:140|Strength:15|Armor:60|Stamina:6	
55115	Riftcarver's Implement	110.3	ok		kara40						Tower of Karazhan	K40	Strength:12|Agility:14|Crit:1|Hit:1	Strength:12|Agility:14|Crit:1|Hit:1	
22808	The Castigator	108.1	ok		naxx						Naxxramas	Naxx	Stamina:11|Crit:1|Hit:1|AP:22	Stamina:11|Crit:1|Hit:1|AP:22	
21244	Blessed Qiraji Pugio	95.3	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:7|Crit:1|Hit:1|AP:18	Stamina:7|Crit:1|Hit:1|AP:18	
22804	Maexxna's Fang	93.8	ok		naxx						Naxxramas	Naxx	Strength:10|Agility:10|AP:20|Hit:1	Strength:10|Agility:10|AP:20|Hit:1	
23044	Harbinger of Doom	92.1	ok		naxx						Naxxramas	Naxx	Agility:8|Stamina:8|Crit:1|Hit:1	Agility:8|Stamina:8|Crit:1|Hit:1	
22802	Kingsfall	87	ok		naxx						Naxxramas	Naxx	Agility:16|Crit:1|Hit:1	Agility:16|Crit:1|Hit:1	
18376	Timeworn Mace	79.2	ok		dungeon						Dire Maul (West) · Prince Tortheldrin	Dire Maul (West)	Armor:120|Stamina:11|Strength:7	Armor:120|Stamina:11|Strength:7	
21522	Shadowsong's Sorrow	71	ok		aq40						Temple of Ahn'Qiraj	AQ40	Strength:9|Agility:13|Stamina:14	Strength:9|Agility:13|Stamina:14	
19365	Claw of the Black Drake	69.8	ok		bwl						Blackwing Lair	BWL	Strength:13|Stamina:7|Crit:1	Strength:13|Stamina:7|Crit:1	
18805	Core Hound Tooth	67.6	ok		mc						Molten Core	MC	Stamina:9|Crit:1|AP:22	Stamina:9|Crit:1|AP:22	
33908	Partisan's Bludgeon	67.4	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
33911	Partisan's Right Claw	67.4	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
33914	Partisan's Razor	67.4	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:8|Crit:1|AP:24	
60416	Skull of Grarr	66	ok		dungeon						Stormwind Vault	Stormwind Vault	Armor:80|Stamina:8|Strength:10	Armor:80|Stamina:8|Strength:10	
21715	Sand Polished Hammer	65.6	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Stamina:9|Crit:1|AP:20	Stamina:9|Crit:1|AP:20	
55041	Wildhammer Stormcaller	65.4	ok	A	rep						Reputation · Wildhammer Clan	Wildhammer Clan	Strength:7|Stamina:11|Crit:1	Strength:7|Stamina:11|Crit:1	
84600	Blackthorn's Blackjack	62.5	ok		rep						Reputation · Wardens of Time	Wardens of Time	Strength:12|Hit:1	Strength:12|Hit:1	
22384	Persuader	61.9	ok		crafted						Crafted · Blacksmithing	Crafted	Hit:1|Crit:1	Hit:1|Crit:1	
61740	Claw of Senthos	60.8	ok		es						Emerald Sanctum	ES	Stamina:5|Crit:1|AP:24	Stamina:5|Crit:1|AP:24	
81004	Sandswept Obsidian Dagger	60.1	ok		aq20						Ruins of Ahn'Qiraj	AQ20	Hit:1|AP:24	Hit:1|AP:24	
21126	Death's Sting	60	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:10|AP:38	Stamina:10|AP:38	
58257	Noble's Letter Opener	58.5	ok		rep						Reputation · Shen'dralar	Shen'dralar	Agility:11|Stamina:7|Crit:1	Agility:11|Stamina:7|Crit:1	
60003	Remnants of an Old God	54.6	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:13|AP:26	Stamina:13|AP:26	
19896	Thekal's Grasp	54.4	ok		zg						Zul'Gurub	ZG	Stamina:13|Crit:1	Stamina:13|Crit:1	
19859	Fang of the Faceless	53.8	ok		zg						Zul'Gurub	ZG	Crit:1|AP:28	Crit:1|AP:28	
21498	Qiraji Sacrificial Dagger	53	ok		aq20						Ruins of Ahn'Qiraj · Kurinnaxx	AQ20	Stamina:15|AP:20	Stamina:15|AP:20	
55347	Thunderfall, Stormhammer of the Chief Thane	51.6	ok		kara40						Tower of Karazhan	K40	Crit:2	Crit:2	
11805	Rubidium Hammer	50.6	ok		dungeon						Blackrock Depths · Bael Gar	Blackrock Depths	Armor:120|Strength:5	Armor:120|Strength:5	
19335	Spineshatter	50.2	ok		bwl						Blackwing Lair	BWL	Strength:9|Stamina:13|Defense:4	Strength:9|Stamina:13|Defense:4	
19346	Dragonfang Blade	49	ok		bwl						Blackwing Lair	BWL	Agility:13|Stamina:13	Agility:13|Stamina:13	
55494	The Abyssal Pincer	45.6	ok		world						Cla'ckora	Cla'ckora	Strength:4|Stamina:5|Crit:1	Strength:4|Stamina:5|Crit:1	
61063	Rotmaw's Tooth	44.2	ok		dungeon						The Black Morass · Rotmaw	The Black Morass	Stamina:11|AP:20	Stamina:11|AP:20	
13006	Mass of McGowan	44	ok		rare						World drop	Rare spawn	Strength:10|Stamina:10	Strength:10|Stamina:10	
33312	The Herald of Nightmares	42.3	ok		th						Timbermaw Hold	Timbermaw Hold	Agility:10|Haste:1	Agility:10|Haste:1	
18683	Hammer of the Vesper	41.8	ok		dungeon						Scholomance · Instructor Malicia	Scholomance	Strength:7|Stamina:12	Strength:7|Stamina:12	
21837	Anubisath Warhammer	41.4	ok		aq40						Temple of Ahn'Qiraj	AQ40	Stamina:7|AP:26	Stamina:7|AP:26	
80528	Quel'dorei Assassin's Kris	41.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80530	Quel'dorei Guardian's Mace	41.2	ok	A	rep						Reputation · Silvermoon Remnant	Silvermoon Remnant	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80628	Revantusk Stalker's Kris	41.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
80630	Revantusk Watcher's Mace	41.2	ok	H	rep						Reputation · Revantusk Trolls	Revantusk Trolls	Strength:8|Agility:8|Stamina:5	Strength:8|Agility:8|Stamina:5	
5267	Scarlet Kris	37.7	ok		rare						World drop	Rare spawn	Agility:10|Stamina:10	Agility:10|Stamina:10	
19542	Scout's Blade	37.4	ok	H	pvp	p					Warsong Gulch	Honor	Agility:14|Stamina:7	Agility:14|Stamina:7	
19546	Sentinel's Blade	37.4	ok		pvp	p					Warsong Gulch	Honor	Agility:14|Stamina:7	Agility:14|Stamina:7	
83445	Marrowclaw Knuckles	37.4	ok		dungeon						Karazhan Crypt	Karazhan Crypt	Strength:7|Agility:14	Strength:7|Agility:14	
22404	Willey's Back Scratcher	36.4	ok		dungeon						Stratholme · Cannon Master Willey	Stratholme	Stamina:12|AP:10	Stamina:12|AP:10	
11964	Swiftstrike Cudgel	36.1	ok		dungeon						Blackrock Depths	Blackrock Depths	Hit:1	Hit:1	
24222	The Shadowfoot Stabber	35.6	ok		rare						World drop	Rare spawn	Stamina:8|AP:18	Stamina:8|AP:18	
868	Ardent Custodian	35.3	ok		rare						World drop	Rare spawn	Armor:100|Defense:5	Armor:100|Defense:5	
58216	Hansel's Gavel	35.2	ok		rep						Reputation · Thorium Brotherhood	Thorium Brotherhood	Strength:16	Strength:16	
12783	Heartseeker	34.6	ok		dungeon						Stratholme	Stratholme	Strength:4|Crit:1	Strength:4|Crit:1	
61001	Claw of the Infinite	34.2	ok		rep						Reputation · Wardens of Time	Wardens of Time	Agility:12|Stamina:7	Agility:12|Stamina:7	
60410	Willbreaker	33.5	ok		dungeon						Stormwind Vault · Black Bride	Stormwind Vault	Strength:4|Agility:3|Intellect:4|AP:20	Strength:4|Agility:3|Intellect:4|AP:20	
18462	Jagged Bone Fist	33	ok		dungeon						Dire Maul (North)	Dire Maul (North)	Strength:8|Stamina:7	Strength:8|Stamina:7	
19104	Stormstrike Hammer	33	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Strength:15	Strength:15	
13368	Bonescraper	30	ok		dungeon						Stratholme	Stratholme	AP:30	AP:30	
22317	Lefty's Brass Knuckle	29.8	ok		dungeon						Blackrock Depths	Blackrock Depths	Strength:5|Agility:12	Strength:5|Agility:12	
18044	Hurley's Tankard	26.4	ok		dungeon						Blackrock Depths · Guzzler	Blackrock Depths	Stamina:12	Stamina:12	
60486	Fishbringer	26.4	ok		wbl						Moo	Moo	Stamina:12	Stamina:12	
22322	The Jaw Breaker	25.8	ok		dungeon						Lower Blackrock Spire	LBRS	Crit:1	Crit:1	
33242	Claw of Reckless Abandon	25.8	ok		th						Timbermaw Hold	Timbermaw Hold	Crit:1	Crit:1	
81360	Claw of Taranassz	25.8	ok		rare						Rare spawn · Tarangos	Rare spawn	SpellCrit:1|Crit:1	SpellCrit:1|Crit:1	
20578	Emerald Dragonfang	20.4	ok		wbl						Emerald Dragons	Emerald Dragons	Agility:13	Agility:13	
13204	Bashguuder	19.8	ok		dungeon						Lower Blackrock Spire	LBRS	Strength:9	Strength:9	
19170	Ebon Hand	19.8	ok		dungeon						Blackrock Depths	Blackrock Depths	Stamina:9	Stamina:9	
61541	Letashaz's Right Claw	16	ok		rare						Rare Mobs	Rare spawn	AP:16	AP:16	
19099	Glacial Blade	15.7	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Agility:10	Agility:10	
19100	Electrified Dagger	15.7	ok		rep						Reputation · Stormpike Guard	Stormpike Guard	Agility:10	Agility:10	
18203	Eskhandar's Right Claw	6.3	ok		mc						Molten Core	MC	Agility:4	Agility:4	
18671	Baron Charr's Sceptre	11	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Strength:5	Strength:5	
18878	Sorcerous Dagger	44.2	ok		mc					4	Molten Core · Lucifron	MC	Stamina:8|Intellect:17|SpellPower:22|Haste:1	Stamina:8|Intellect:17|SpellPower:22|Haste:1	
20657	Crystal Tipped Stiletto	35	ok		rep					3	Event · Abyssal Council	Abyssal Council	Stamina:5|AP:24	Stamina:5|AP:24	
61255	Tuning Fork of Charged Lightning	26.6	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Nature:19|Haste:1	Nature:19|Haste:1	
61278	Vampiric Kris	10.99	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Agility:7	Agility:7	
81372	The Black Claw	14.13	ok		rare					3	Rare spawn · Xalvic Blackclaw	Rare spawn	Agility:9	Agility:9	
83446	Venom's Touch	23.24	ok		dungeon					3	Karazhan Crypt · Hivaxxis	Karazhan Crypt	Strength:2|Agility:12	Strength:2|Agility:12	
12709	Finkle's Skinner	0	ok		dungeon					3	Upper Blackrock Spire	UBRS			
18758	Specter's Blade	0	ok		dungeon					3	Scholomance	Scholomance			
19166	Black Amnesty	0	ok		rep					4	Reputation · Thorium Brotherhood	Thorium Brotherhood			
19961	Gri'lek's Grinder	0	ok		zg					3	Zul'Gurub	ZG			
60422	The Ripper	0	ok		dungeon					4	Stormwind Vault	Stormwind Vault			
60806	Coldheart Icicle	0	ok		dungeon					3	Karazhan Crypt	Karazhan Crypt			
#R
#S	Off-hand	1
83481	Failsafe Activation Key	118.43	ok		wbl						World boss · Ostarius	Ostarius	Agility:9|Hit:1|Armor:100|Stamina:16|Dodge:1	Agility:9|Hit:1|Armor:100|Stamina:16|Dodge:1	
60431	Almanac of Savagery	116.52	ok		dungeon						Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Strength:5|Agility:6|Haste:2|Armor:50|Stamina:12	Strength:5|Agility:6|Haste:2|Armor:50|Stamina:12	
33266	Archdruid's Protection	105.4	ok		th						Timbermaw Hold	Timbermaw Hold	Armor:110|Stamina:15|Hit:1	Armor:110|Stamina:15|Hit:1	
55279	Branch of Resolute Defense	102.45	ok		kara40						Tower of Karazhan	K40	Agility:12|Armor:125|Stamina:18|Defense:6|Dodge:1	Agility:12|Armor:125|Stamina:18|Defense:6|Dodge:1	
55244	Gemstone Compendium	62.06	ok		crafted						Crafted · Jewelcrafting	Crafted	Armor:90|Stamina:6|Strength:3|Agility:8	Armor:90|Stamina:6|Strength:3|Agility:8	
61055	Tome of Riftmancy	53.9	ok		dungeon						The Black Morass	The Black Morass	Armor:90|Stamina:11	Armor:90|Stamina:11	
33282	Fluctuating Rod	47.8	ok		th						Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
13385	Tome of Knowledge	47.76	ok		dungeon						Stratholme · Archivist Galford	Stratholme	Strength:8|Agility:8|Stamina:8	Strength:8|Agility:8|Stamina:8	
16768	Furbolg Medicine Pouch	22	ok		th						Reputation	Reputation	Stamina:10	Stamina:10	
33260	Sliver of Corrupted Draenethyst	48.6	ok		th					3	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Stamina:10|Haste:1|Healing:31	Stamina:10|Haste:1|Healing:31	
#R
#S	Idol	1
#R
]]
OG_DATA.parts.ench_bear = [[
#G	Head
61081	Gift of ferocity		check			
18329	Lesser Arcanum of Rapidity	26.6	ok		B	Haste:1
11645	Lesser Arcanum of Voracity (strength)	17.6	ok			Strength:8
11647	Lesser Arcanum of Voracity (agility)	12.56	ok			Agility:8
#G	Neck/Ring
56014	Stunning Imperial Gemstone	17.91	ok		B	Stamina:3|Strength:3|Agility:3
56015	Azerothian Ruby Gemstone	13.2	ok		B	Strength:6
56017	Tempered Azerothian Gemstone	13.2	ok		B	Stamina:6
56056	Burning star Gemstone	11	ok			Strength:5
56008	Briliant Opal Gemstone	9.42	ok			Agility:6
#G	Shoulders
61437	Sigil of Quickness	53.2	ok		B	Haste:2
23548	Might of the scourge	51.8	ok	naxx		AP:26|Crit +:1
23549	Fortitude of the scourge	42.2	ok	naxx	B	Armor:100|Stamina:16
65033	Zandalar Signet of Tenacity	30.8	ok			Stamina:14
20077	Zandalar Signet of Might	30	ok			AP:30
61438	Sigil of penetration	20	ok			Armor Pen:40
#G	Cloak
	Enchant Cloak - Superior Defense	4.9	ok		B	Armor:70
	Enchant Cloak - Lesser Agility	4.71	ok		B	Agility:3
#G	Chest
	Enchant Chest - Greater Stats	23.88	ok		B	Stamina:4|Strength:4|Agility:4
	Enchant Chest - Stats	17.91	ok			Stamina:3|Strength:3|Agility:3
#G	Wrists
	Enchant Bracer - Vampirism		ok			
	Enchant Bracer - Superior Stamina	19.8	ok		B	Stamina:9
	Enchant Bracer - Superior Strength	19.8	ok		B	Strength:9
	Enchant Bracer - Greater Strength	15.4	ok			Strength:7
	Enchant Bracer - Greater Agility	10.99	ok			Agility:7
	Enchant Bracer - Greater Deflection	2.3	ok			Defense:5
#G	Gloves
	Enchant Gloves - Threat		ok	aq40		
	Enchant Gloves - Minor Haste	26.6	ok			Haste:1
	Enchant Gloves - Superior Agility	23.55	ok	aq40		Agility:15
	Enchant Gloves - Major Strength	19.8	ok			Strength:9
	Enchant Gloves - Greater Strength	15.4	ok			Strength:7
	Enchant Gloves - Greater Agility	10.99	ok			Agility:7
#G	Waist
61810	Bloody belt buckle		ok			
61781	Iron Belt buckle	12.5	ok		B	Armor Pen:25
61782	Mithril Belt Buckle	9.42	ok			Agility:6
61780	Bronze Belt Buckle	4.4	ok			Stamina:2
#G	Legs
18329	Lesser Arcanum of Rapidity	26.6	ok		B	Haste:1
92005	Invocation of Shattering	20	check			Armor Pen:40
11645	Lesser Arcanum of Voracity (strength)	17.6	ok			Strength:8
11647	Lesser Arcanum of Voracity (agility)	12.56	ok			Agility:8
#G	Boots
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Vampirism		ok			
	Enchant Boots - Superior Stamina	33	ok			Stamina:15
	Enchant Boots - Greater Agility	10.99	ok			Agility:7
	Enchant Boots - Agility	7.85	ok			Agility:5
#G	2H Weapon
6043	Iron counterweight	79.8	ok		B	Haste:3
	Enchant 2H Weapon - Agility	39.25	ok			Agility:25
#G	1H Weapon
	Enchant Weapon - Strength	33	ok		B	Strength:15
	Enchant Weapon - Agility	23.55	ok			Agility:15
]]
OG_DATA.parts.sheet_resto = [[
#S	Head	1
19132	Crystal Adorned Crown	104.2	ok		world					4	World boss · Azuregos	Azuregos	Armor:85|Intellect:14|Spirit:13|Healing:92	Armor:85|Intellect:14|Spirit:13|Healing:92	
20628	Deviate Growth Cap	88.5	ok		wbl					4	World boss · Lethon	Lethon	Armor:332|Stamina:19|Intellect:17|Healing:64|MP5:8|SpellCrit:1	Armor:332|Stamina:19|Intellect:17|Healing:64|MP5:8|SpellCrit:1	
22720	Zulian Headdress	68.1	ok		zg					3	Zul'Gurub · Shared	ZG	Armor:78|Intellect:15|Spirit:14|Healing:55	Armor:78|Intellect:15|Spirit:14|Healing:55	
19375	Mish'undare, Circlet of the Mind Flayer	66.6	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:102|Intellect:24|Spirit:9|SpellPower:35|SpellCrit:2	Armor:102|Intellect:24|Spirit:9|SpellPower:35|SpellCrit:2	
51789	Circlet of Forlorn Spirits	66	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:83|Intellect:20|Spirit:20|Healing:42|MP5:6	Armor:83|Intellect:20|Spirit:20|Healing:42|MP5:6	
60408	Crown of Lost Memories	59.7	ok		dungeon					3	Stormwind Vault · Black Bride	Stormwind Vault	Armor:75|Intellect:15|Spirit:18|Healing:37|SpellCrit:1	Armor:75|Intellect:15|Spirit:18|Healing:37|SpellCrit:1	
65102	Hood of Delusional Power	58	ok		wbl					4	World boss · Lethon	Lethon	Armor:94|Stamina:18|Intellect:20|MP5:8|SpellPower:40	Armor:94|Stamina:18|Intellect:20|MP5:8|SpellPower:40	
16900	Stormrage Cover	56.3	ok		ony					4	Onyxia's Lair · 	Ony	Armor:183|Intellect:31|Spirit:12|MP5:6|SpellPower:15|Healing:15	Armor:183|Intellect:31|Spirit:12|MP5:6|SpellPower:15|Healing:15	
83451	Cowl of Mivax	52.9	ok		dungeon					3	Karazhan Crypt · Hivaxxis	Karazhan Crypt	Armor:73|Intellect:15|Spirit:21|Healing:37|CastRegen:5	Armor:73|Intellect:15|Spirit:21|Healing:37|CastRegen:5	
18490	Insightful Hood	52.1	ok		dungeon					3	Dire Maul (North) · Cho'Rush the Observer	Dire Maul (North)	Armor:139|Intellect:15|Spirit:9|SpellCrit:1|Healing:33	Armor:139|Intellect:15|Spirit:9|SpellCrit:1|Healing:33	
83530	Turban of Veiled Mists	50	ok		wbl					4	World boss · Ostarius	Ostarius	Armor:93|Intellect:22|SpellPower:39|SpellHit:2	Armor:93|Intellect:22|SpellPower:39|SpellHit:2	
61187	Intricate Gyroscope Goggles	48.5	ok		crafted					4	Crafted · Engineering	Crafted	Armor:80|Agility:18|Intellect:15|Haste:2|SpellPower:25	Armor:80|Agility:18|Intellect:15|Haste:2|SpellPower:25	
14140	Mooncloth Circlet	46.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:71|Intellect:23|Spirit:15|Healing:29	Armor:71|Intellect:23|Spirit:15|Healing:29	
19886	The Hexxer's Cover	46	ok		zg					3	Zul'Gurub · Jindo	ZG	Armor:81|Intellect:10|SpellPower:41	Armor:81|Intellect:10|SpellPower:41	
56060	Crown of Molten Ascension	45.5	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:82|Intellect:11|Haste:2|SpellPower:24	Armor:82|Intellect:11|Haste:2|SpellPower:24	
22689	Sanctified Leather Helm	44.8	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Armor:149|Spirit:12|Healing:40	Armor:149|Spirit:12|Healing:40	
56064	Mastercrafted Diamond Crown	43	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:80|Intellect:24|SpellHit:1|SpellPower:24|MP5:7	Armor:80|Intellect:24|SpellHit:1|SpellPower:24|MP5:7	
55368	Crown of the Illustrious Queen	43	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Armor:74|Stamina:20|Spirit:20|Healing:35	Armor:74|Stamina:20|Spirit:20|Healing:35	
16834	Cenarion Helm	42.2	ok		mc					4	Molten Core · Garr	MC	Armor:163|Intellect:28|Spirit:13|SpellPower:12|Healing:11	Armor:163|Intellect:28|Spirit:13|SpellPower:12|Healing:11	
83428	Bloody Gladiator's Circlet	42	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:133|Intellect:24|SpellCrit:1|SpellPower:22	Armor:133|Intellect:24|SpellCrit:1|SpellPower:22	
51777	Necromancer's Visage	39	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:166|Intellect:18|SpellPower:30|SpellHit:1	Armor:166|Intellect:18|SpellPower:30|SpellHit:1	
61548	Witch Doctor's Mask	38.7	ok		rare					2	Rare spawn · Shadeflayer Goliath	Rare spawn	Armor:66|Intellect:11|Spirit:18|Healing:26	Armor:66|Intellect:11|Spirit:18|Healing:26	
55105	Bishop's Reverence	113.3	ok		kara40					4	Tower of Karazhan · King	K40	Armor:108|Intellect:23|Spirit:32|Healing:84|MP5:5	Armor:108|Intellect:23|Spirit:32|Healing:84|MP5:5	
21615	Don Rigoberto's Lost Hat	87	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Armor:100|Intellect:24|Healing:64|MP5:11	Armor:100|Intellect:24|Healing:64|MP5:11	
21669	Creeping Vine Helm	77.3	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:183|Stamina:26|Intellect:23|Spirit:17|Healing:59	Armor:183|Stamina:26|Intellect:23|Spirit:17|Healing:59	
22490	Dreamwalker Headpiece	74	ok		naxx					4	Naxxramas · Thaddius	Naxx	Armor:205|Spirit:20|Healing:66	Armor:205|Spirit:20|Healing:66	
47362	Genesis Helm	68.6	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:192|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	Armor:192|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	
41077	Yshgo'lar, Cowl of Fanatical Devotion	65.8	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:108|Intellect:22|Spirit:17|SpellPower:32|SpellCrit:2|SpellHit:2	Armor:108|Intellect:22|Spirit:17|SpellPower:32|SpellCrit:2|SpellHit:2	
23035	Preceptor's Hat	63	ok		naxx					4	Naxxramas · Heigan the Unclean	Naxx	Armor:102|Stamina:18|Intellect:24|SpellPower:51	Armor:102|Stamina:18|Intellect:24|SpellPower:51	
21472	Dustwind Turban	45	ok		aq20					4	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:86|Spirit:15|Healing:31|SpellCrit:1	Armor:86|Spirit:15|Healing:31|SpellCrit:1	
13102	Cassandra's Grace	47.6	ok		rare						World drop	Rare spawn	Armor:55|Spirit:9|Healing:44	Armor:55|Spirit:9|Healing:44	
22267	Spellweaver's Turban	37	ok		dungeon						Upper Blackrock Spire · Drakkisath	UBRS	Armor:73|Intellect:18|SpellPower:28|SpellHit:1	Armor:73|Intellect:18|SpellPower:28|SpellHit:1	
18727	Crimson Felt Hat	37.2	ok		dungeon						Stratholme · Magistrate Barthilas	Stratholme	Armor:68|Intellect:8|Spirit:8|SpellPower:30	Armor:68|Intellect:8|Spirit:8|SpellPower:30	
2721	Holy Shroud	35.4	ok		rare						World drop	Rare spawn	Armor:40|Spirit:6|Healing:33	Armor:40|Spirit:6|Healing:33	
33566	Corpsman's Dragonhide Helmet	35.8	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:158|Stamina:27|Intellect:18|Spirit:17|Healing:20	
3075	Eye of Flame	9	ok		rare					4	World drop	Rare spawn	Armor:70|Intellect:10|Spirit:10	Armor:70|Intellect:10|Spirit:10	
11839	Chief Architect's Monocle	14.7	ok		dungeon					3	Blackrock Depths · Fineous Darkvire	Blackrock Depths	Armor:64|Stamina:10|Intellect:27|Spirit:3	Armor:64|Stamina:10|Intellect:27|Spirit:3	
12604	Starfire Tiara	18	ok		dungeon					3	Upper Blackrock Spire · Jed Runewatcher	UBRS	Armor:69|Intellect:28|Spirit:10	Armor:69|Intellect:28|Spirit:10	
12960	Tribal War Feathers	40.5	ok		dungeon					3	Upper Blackrock Spire · Gyth	UBRS	Armor:137|Stamina:12|Intellect:15|Healing:33	Armor:137|Stamina:12|Intellect:15|Healing:33	
13113	Feathermoon Headdress	18.4	ok		rare					3	World drop	Rare spawn	Armor:143|Stamina:13|Intellect:20|Spirit:21	Armor:143|Stamina:13|Intellect:20|Spirit:21	
13390	The Postmaster's Band	30.5	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:70|Stamina:10|Intellect:25|Spirit:10|SpellPower:14	Armor:70|Stamina:10|Intellect:25|Spirit:10|SpellPower:14	
14539	Bone Ring Helm	5.4	ok		dungeon					3	Scholomance · Rattlegore	Scholomance	Armor:141|Strength:6|Agility:5|Stamina:30|Intellect:6|Spirit:6	Armor:141|Strength:6|Agility:5|Stamina:30|Intellect:6|Spirit:6	
16686	Magister's Crown	17	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:71|Stamina:11|Intellect:30|Spirit:5	Armor:71|Stamina:11|Intellect:30|Spirit:5	
16693	Devout Crown	18	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:71|Stamina:13|Intellect:24|Spirit:15	Armor:71|Stamina:13|Intellect:24|Spirit:15	
16698	Dreadmist Mask	16.3	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:71|Stamina:15|Intellect:23|Spirit:12	Armor:71|Stamina:15|Intellect:23|Spirit:12	
16707	Shadowcraft Cap	2	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:141|Strength:13|Agility:20|Stamina:18|Spirit:5	Armor:141|Strength:13|Agility:20|Stamina:18|Spirit:5	
16720	Wildheart Cowl	18	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20	
18526	Crown of the Ogre King	21.4	ok		dungeon					3	Dire Maul (North) · King Gordok	Dire Maul (North)	Armor:73|Stamina:16|Intellect:18|Spirit:11|SpellCrit:1	Armor:73|Stamina:16|Intellect:18|Spirit:11|SpellCrit:1	
19999	Bloodvine Goggles	17	ok		crafted					3	Crafted · Engineering	Crafted	Armor:75|SpellHit:2|SpellCrit:1|MP5:9	Armor:75|SpellHit:2|SpellCrit:1|MP5:9	
21484	Helm of Regrowth	40	ok		aq20					3	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Armor:162|Stamina:18|Intellect:28|Spirit:10|Healing:22	Armor:162|Stamina:18|Intellect:28|Spirit:10|Healing:22	
21517	Gnomish Turban of Psychic Might	24.5	ok		aq40					4	Temple of Ahn'Qiraj · AQ Opening Quest Chain	AQ40	Armor:93|Stamina:17|Intellect:31|MP5:9	Armor:93|Stamina:17|Intellect:31|MP5:9	
22225	Dragonskin Cowl	25.5	ok		dungeon					3	Upper Blackrock Spire · Gyth	UBRS	Armor:69|Stamina:12|Intellect:15|SpellPower:18	Armor:69|Stamina:12|Intellect:15|SpellPower:18	
22302	Ironweave Cowl	7.5	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Armor:203|Stamina:24|Intellect:15	Armor:203|Stamina:24|Intellect:15	
22407	Helm of the New Moon	34.3	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Armor:139|Stamina:14|Intellect:13|Spirit:12|SpellPower:23	Armor:139|Stamina:14|Intellect:13|Spirit:12|SpellPower:23	
22757	Sylvan Crown	18	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:80|Stamina:10|SpellPower:18	Armor:80|Stamina:10|SpellPower:18	
23032	Glacial Headdress	28.5	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:102|Stamina:20|Intellect:21|SpellPower:18	Armor:102|Stamina:20|Intellect:21|SpellPower:18	
33128	Wolfsong's Cowl	7	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	Armor:147|Strength:16|Agility:14|Stamina:19|Intellect:14	
33261	Crown of Draenic Corruption	68	ok		th					4	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Armor:94|Stamina:23|Intellect:24|SpellCrit:1|Haste:1|SpellPower:40	Armor:94|Stamina:23|Intellect:24|SpellCrit:1|Haste:1|SpellPower:40	
33343	Earth Warder's Visage	52	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:88|Intellect:16|SpellPower:37|MP5:7	Armor:88|Intellect:16|SpellPower:37|MP5:7	
51740	Crown of Skittering Shadows	20.8	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:84|Stamina:22|Intellect:16|Spirit:12|SpellCrit:1	Armor:84|Stamina:22|Intellect:16|Spirit:12|SpellCrit:1	
55518	Cosmic Headdress	27	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:88|Stamina:21|Intellect:14|SpellPower:20	Armor:88|Stamina:21|Intellect:14|SpellPower:20	
58226	Cowl of Resolve	14	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Armor:69|Stamina:15|Intellect:18|MP5:5	Armor:69|Stamina:15|Intellect:18|MP5:5	
60385	Westwind's Bicorne	2.8	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Armor:72|Agility:18|Stamina:8|Spirit:7|Crit:1	Armor:72|Agility:18|Stamina:8|Spirit:7|Crit:1	
60419	Necrolyte's Visage	35	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:75|Stamina:18|Intellect:14|SpellPower:28	Armor:75|Stamina:18|Intellect:14|SpellPower:28	
60489	Cap of the Cow Savant	36.5	ok		wbl					4	World boss · Cow King	Cow King	Armor:60|Stamina:13|Intellect:21|SpellPower:26	Armor:60|Stamina:13|Intellect:21|SpellPower:26	
60490	Cowskin Chapeau	34.7	ok		wbl					4	World boss · Moo	Moo	Armor:74|Intellect:11|Spirit:18|Healing:18|MP5:4	Armor:74|Intellect:11|Spirit:18|Healing:18|MP5:4	
60540	The Creator's Goggles	10	ok		dungeon					3	Hateforge Quarry · Engineer Figgles	Hateforge Quarry	Armor:62|Intellect:20|SpellHit:1	Armor:62|Intellect:20|SpellHit:1	
60724	Dalarani Conjurer's Hat	23	ok	A	rep					4	Reputation · Dalaran	Dalaran	Armor:87|Stamina:12|Intellect:30|SpellHit:2|SpellCrit:1	Armor:87|Stamina:12|Intellect:30|SpellHit:2|SpellCrit:1	
61252	Red Hat of Destruction	37.5	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	Armor:78|Stamina:15|Intellect:15|SpellPower:14|SpellCrit:2	Armor:78|Stamina:15|Intellect:15|SpellPower:14|SpellCrit:2	
61701	Wraps of the Transmogrified	30	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Armor:306|SpellPower:30	Armor:306|SpellPower:30	
65026	Depthstalker Helm	12.6	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:163|Strength:14|Agility:14|Stamina:14|Intellect:14|Spirit:14|Hit:1|Crit:1	Armor:163|Strength:14|Agility:14|Stamina:14|Intellect:14|Spirit:14|Hit:1|Crit:1	
80850	Circlet of the Living Volcano	19	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Armor:70|Stamina:10|Intellect:18|Spirit:5|SpellCrit:1	Armor:70|Stamina:10|Intellect:18|Spirit:5|SpellCrit:1	
83472	Cover of the Necromancer	36.8	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Armor:74|Spirit:17|SpellPower:30	Armor:74|Spirit:17|SpellPower:30	
11808	Circle of Flame	0	ok		dungeon					4	Blackrock Depths	Blackrock Depths	Armor:74|Stamina:20	Armor:74|Stamina:20	
13986	Crown of Caer Darrow	18	ok		dungeon					3	Scholomance	Scholomance	Armor:73|Stamina:8|Intellect:20|Spirit:20	Armor:73|Stamina:8|Intellect:20|Spirit:20	
21353	Genesis Circlet	68.6	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:192|Stamina:16|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	Armor:192|Stamina:16|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	
22109	Moonheart Cowl	46.1	ok		dungeon					4	Scholomance	Scholomance	Armor:150|Stamina:15|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:24	Armor:150|Stamina:15|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:24	
33095	Spellpower Goggles Xtreme Plus+	51	ok		bwl					4	Blackwing Lair	BWL	Armor:96|SpellPower:51	Armor:96|SpellPower:51	
33325	Helmet of Natural Benevolence	73.9	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:178|Stamina:20|Intellect:17|Spirit:16|Healing:53|MP5:6	Armor:178|Stamina:20|Intellect:17|Spirit:16|Healing:53|MP5:6	
33380	Guile of the Stag	47.5	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:94|Stamina:22|Intellect:19|Spirit:15|SpellPower:32|SpellHit:1	Armor:94|Stamina:22|Intellect:19|Spirit:15|SpellPower:32|SpellHit:1	
33674	Guile of the Deer	70.4	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:94|Stamina:22|Intellect:20|Spirit:21|Healing:46|MP5:6	Armor:94|Stamina:22|Intellect:20|Spirit:21|Healing:46|MP5:6	
47330	Cenarion Circlet	47.3	ok		mc					4	Molten Core	MC	Armor:163|Stamina:11|Intellect:23|Spirit:17|SpellCrit:1|SpellPower:21	Armor:163|Stamina:11|Intellect:23|Spirit:17|SpellCrit:1|SpellPower:21	
47338	Cenarion Helmet	9.5	ok		mc					4	Molten Core	MC	Armor:163|Strength:19|Agility:14|Stamina:15|Intellect:19|Crit:1	Armor:163|Strength:19|Agility:14|Stamina:15|Intellect:19|Crit:1	
47346	Stormrage Circlet	49.7	ok		ony					4	Onyxia's Lair	Ony	Armor:183|Stamina:19|Intellect:29|Spirit:13|SpellHit:1|SpellPower:30	Armor:183|Stamina:19|Intellect:29|Spirit:13|SpellHit:1|SpellPower:30	
47367	Genesis Helmet	16.9	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:192|Strength:15|Agility:22|Stamina:14|Intellect:21|Spirit:16|Crit:1|Hit:1	Armor:192|Strength:15|Agility:22|Stamina:14|Intellect:21|Spirit:16|Crit:1|Hit:1	
47372	Dreamwalker Circlet	58.3	ok		naxx					4	Naxxramas	Naxx	Armor:205|Stamina:23|Intellect:27|Spirit:22|SpellPower:28|SpellHit:2|SpellCrit:1	Armor:205|Stamina:23|Intellect:27|Spirit:22|SpellPower:28|SpellHit:2|SpellCrit:1	
47381	Dreamwalker Helmet	12	ok		naxx					4	Naxxramas	Naxx	Armor:265|Stamina:31|Intellect:24|AP:40|Hit:1|Dodge:1|Defense:9	Armor:265|Stamina:31|Intellect:24|AP:40|Hit:1|Dodge:1|Defense:9	
47390	Helm of the Talon	101.9	ok		kara40					4	Tower of Karazhan	K40	Armor:209|Stamina:27|Intellect:29|Spirit:26|Healing:77	Armor:209|Stamina:27|Intellect:29|Spirit:26|Healing:77	
47396	Circlet of the Talon	90.1	ok		kara40					4	Tower of Karazhan	K40	Armor:209|Stamina:25|Intellect:29|Spirit:29|SpellCrit:3|SpellPower:40	Armor:209|Stamina:25|Intellect:29|Spirit:29|SpellCrit:3|SpellPower:40	
47402	Helmet of the Talon	14	ok		kara40					4	Tower of Karazhan	K40	Armor:209|Strength:21|Agility:27|Stamina:16|Intellect:28|Crit:1	Armor:209|Strength:21|Agility:27|Stamina:16|Intellect:28|Crit:1	
82950	X-51 Arcane Ocular Implants	19.5	ok		dungeon					3	The Black Morass	The Black Morass	Armor:75|Stamina:18|Intellect:15|Spirit:10|SpellCrit:1	Armor:75|Stamina:18|Intellect:15|Spirit:10|SpellCrit:1	
#R
#S	Neck	1
19885	Jin'do's Evil Eye	51.9	ok		zg					4	Zul'Gurub · Jindo	ZG	Intellect:11|Spirit:6|Healing:44	Intellect:11|Spirit:6|Healing:44	
61015	Hollowbone Choker	37.6	ok		dungeon					3	Black Morass · Chronar	Black Morass	Intellect:10|Spirit:9|Healing:26|MP5:3	Intellect:10|Spirit:9|Healing:26|MP5:3	
18814	Choker of the Fire Lord	37.5	ok		mc					4	Molten Core · Ragnaros	MC	Intellect:7|SpellPower:34	Intellect:7|SpellPower:34	
18723	Animated Chain Necklace	35.4	ok		dungeon					3	Stratholme · Ramstein the Gorger	Stratholme	Stamina:7|Spirit:6|Healing:33	Stamina:7|Spirit:6|Healing:33	
83274	Charmed Voodoo Collar	31.8	ok		rare					4	Rare spawn · Jal'akar	Rare spawn	Intellect:8|Spirit:7|Healing:22|MP5:3	Intellect:8|Spirit:7|Healing:22|MP5:3	
17109	Choker of Enlightenment	27	ok		mc					4	Molten Core · Lucifron	MC	Intellect:10|Spirit:10|SpellPower:18	Intellect:10|Spirit:10|SpellPower:18	
55496	Polychromatic Pearl Necklace	27	ok		world					4	World boss · Clackora	Clackora	Stamina:12|Intellect:10|MP5:2|SpellPower:20	Stamina:12|Intellect:10|MP5:2|SpellPower:20	
61012	Shard of Eternity	26.2	ok		rep					4	Reputation · Wardens of Time	Wardens of Time	Armor:30|Agility:8|Intellect:8|Spirit:8|SpellPower:8|Healing:11|Defense:5	Armor:30|Agility:8|Intellect:8|Spirit:8|SpellPower:8|Healing:11|Defense:5	
22657	Amulet of the Dawn	25.5	ok		rep					4	Reputation · Argent Dawn	Argent Dawn	Intellect:11|SpellPower:20	Intellect:11|SpellPower:20	
19426	Orb of the Darkmoon	25.2	ok		rep					4	Reputation · Darkmoon Faire	Darkmoon Faire	Stamina:11|Spirit:8|SpellPower:22	Stamina:11|Spirit:8|SpellPower:22	
19923	Jeklik's Opaline Talisman	25	ok		zg					3	Zul'Gurub · Jeklik	ZG	SpellPower:22|MP5:3	SpellPower:22|MP5:3	
22327	Amulet of the Redeemed	22.7	ok		dungeon					3	Stratholme · Sothos Jarien	Stratholme	Intellect:9|Spirit:8|Healing:15	Intellect:9|Spirit:8|Healing:15	
23125	Chains of the Lich	22	ok		dungeon					3	Stratholme · Balzaphon	Stratholme	SpellPower:22	SpellPower:22	
60412	Blackteeth Necklace	17.2	ok		dungeon					3	Stormwind Vault · Volkan Cruelblade	Stormwind Vault	Intellect:12|Spirit:8|SpellCrit:1	Intellect:12|Spirit:8|SpellCrit:1	
83233	Charm of Dark Domination	17	ok		wbl					4	World boss · Concavius	Concavius	Agility:12|Intellect:12|SpellPower:11	Agility:12|Intellect:12|SpellPower:11	
56072	Pendant of Instability	16	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Haste:2	Haste:2	
19371	Pendant of the Fallen Dragon	15	ok		bwl					4	Blackwing Lair · Vaelastrasz	BWL	Intellect:12|MP5:9	Intellect:12|MP5:9	
81374	Trickster's Necklace	14.5	ok		rare					4	Rare spawn · Xalvic Blackclaw	Rare spawn	Intellect:13|SpellPower:8	Intellect:13|SpellPower:8	
18317	Tempest Talisman	13.9	ok		dungeon					3	Dire Maul (East) · Hydro	Dire Maul (East)	Intellect:7|Spirit:6|SpellCrit:1	Intellect:7|Spirit:6|SpellCrit:1	
22403	Diana's Pearl Necklace	13	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Stamina:8|Intellect:8|SpellHit:1|SpellPower:9	Stamina:8|Intellect:8|SpellHit:1|SpellPower:9	
19876	Soul Corrupter's Necklace	11.2	ok		zg					4	Zul'Gurub · Hakkar	ZG	Intellect:16|Spirit:8|SpellHit:1	Intellect:16|Spirit:8|SpellHit:1	
13141	Tooth of Gnarr	10	ok		dungeon					3	Upper Blackrock Spire · Drakkisath	UBRS	Intellect:14|MP5:3	Intellect:14|MP5:3	
21712	Amulet of the Fallen God	63	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Stamina:11|Healing:57|MP5:6	Stamina:11|Healing:57|MP5:6	
55112	Pendant of Forgiven Mistakes	62.5	ok		kara40					4	Tower of Karazhan · Echo	K40	Intellect:21|Healing:44|MP5:8	Intellect:21|Healing:44|MP5:8	
23036	Necklace of Necropsy	57	ok		naxx					4	Naxxramas · Heigan the Unclean	Naxx	Spirit:10|Healing:53	Spirit:10|Healing:53	
21507	Amulet of the Shifting Sands	52	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Healing:46|MP5:6	Healing:46|MP5:6	
21690	Angelista's Charm	44	ok		aq40					4	Temple of Ahn'Qiraj · Trio	AQ40	Intellect:14|Healing:31|MP5:6	Intellect:14|Healing:31|MP5:6	
21608	Amulet of Vek'nilash	37.5	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Intellect:5|SpellPower:27|SpellCrit:1	Intellect:5|SpellPower:27|SpellCrit:1	
23057	Gem of Trapped Innocents	34.5	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:9|Intellect:7|SpellPower:15|SpellCrit:2	Stamina:9|Intellect:7|SpellPower:15|SpellCrit:2	
21531	Drake Tooth Necklace	32	ok		aq40					4	Temple of Ahn'Qiraj · 	AQ40	Intellect:12|Healing:26	Intellect:12|Healing:26	
19096	Frostwolf Advisor's Pendant	9	ok		pvp						PvP · Battleground reputation	Honor	Stamina:10|Intellect:10|MP5:4	Stamina:10|Intellect:10|MP5:4	
19098	Stormpike Sage's Pendant	9	ok		pvp						PvP · Battleground reputation	Honor	Stamina:10|Intellect:10|MP5:4	Stamina:10|Intellect:10|MP5:4	
35007	Battlekeeper's Insignia	5	ok		pvp	pT			2,500 honor		Hall of Legends · Akogg Tuskblood · 2500 Honor Points	Honor		Stamina:23|Intellect:10	
1443	Jeweled Amulet of Cainwyn	20	ok		rare					4	World drop	Rare spawn	Stamina:8|Intellect:18|SpellPower:11	Stamina:8|Intellect:18|SpellPower:11	
10829	Dragon's Eye	6	ok		dungeon					3	Sunken Temple · Shade of Eranikus	Sunken Temple	Stamina:6|Spirit:15	Stamina:6|Spirit:15	
12103	Star of Mystaria	7.7	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Stamina:9|Intellect:9|Spirit:8|SpellHit:1	Stamina:9|Intellect:9|Spirit:8|SpellHit:1	
12929	Emberfury Talisman	2	ok		dungeon					3	Upper Blackrock Spire · Pyroguard Emberseer	UBRS	Stamina:8|Spirit:5|Crit:1	Stamina:8|Spirit:5|Crit:1	
13002	Lady Alizabeth's Pendant	6	ok		rare					3	World drop	Rare spawn	Stamina:8|Spirit:15	Stamina:8|Spirit:15	
13960	Heart of the Fiend	8.5	ok		dungeon					3	Scholomance · Kirtonos the Herald	Scholomance	Stamina:5|Intellect:5|Spirit:15	Stamina:5|Intellect:5|Spirit:15	
14558	Lady Maye's Pendant	42	ok		rare					4	World drop	Rare spawn	Intellect:14|Spirit:10|Healing:29|MP5:2	Intellect:14|Spirit:10|Healing:29|MP5:2	
18289	Barbed Thorn Necklace	3	ok		dungeon					3	Dire Maul (East) · Trash Mobs-Dire Maul (East)	Dire Maul (East)	Stamina:7|Intellect:6|Nature:17	Stamina:7|Intellect:6|Nature:17	
18397	Elder Magus Pendant	7.8	ok		dungeon					3	Dire Maul (West) · Magister Kalendris	Dire Maul (West)	Stamina:6|Intellect:10|Spirit:7	Stamina:6|Intellect:10|Spirit:7	
18678	Tempestria's Frozen Necklace	2.5	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Stamina:8|Intellect:5	Stamina:8|Intellect:5	
18691	Dark Advisor's Pendant	3.5	ok		dungeon					3	Scholomance · Vectus	Scholomance	Stamina:8|Intellect:7	Stamina:8|Intellect:7	
20622	Dragonheart Necklace	3.5	ok		wbl					4	World boss · Emeriss	Emeriss	Strength:10|Stamina:21|Intellect:7|AP:24	Strength:10|Stamina:21|Intellect:7|AP:24	
20685	Wavefront Necklace	35	ok		rep					4	Event · Abyssal Council	Abyssal Council	Stamina:5|Intellect:6|MP5:8|Healing:24	Stamina:5|Intellect:6|MP5:8|Healing:24	
21529	Amulet of Shadow Shielding	2.8	ok		aq40					4	Temple of Ahn'Qiraj · AQ Opening Quest Chain	AQ40	Stamina:18|Spirit:7	Stamina:18|Spirit:7	
21678	Necklace of Purity	14.5	ok		aq40					4	Temple of Ahn'Qiraj · Battleguard Sartura	AQ40	Stamina:9|Intellect:13|SpellPower:8	Stamina:9|Intellect:13|SpellPower:8	
22943	Malice Stone Pendant	32	ok		naxx					4	Naxxramas · Grand Widow Faerlina	Naxx	Stamina:9|Intellect:8|SpellPower:28|SpellPen:13	Stamina:9|Intellect:8|SpellPower:28|SpellPen:13	
22947	Pendant of Forgotten Names	11.7	ok		naxx					4	Naxxramas · Maexxna	Naxx	Intellect:13|Spirit:13|CastRegen:10	Intellect:13|Spirit:13|CastRegen:10	
33143	Draenethyst Necklace	4.5	ok		rep					3	Reputation · Draenei Exiles	Draenei Exiles	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	Strength:5|Agility:5|Stamina:5|Intellect:5|Spirit:5	
33238	Karrsh's Memento	24	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	SpellPower:24|CastRegen:4	SpellPower:24|CastRegen:4	
33302	Forlorn Hope	20.8	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Stamina:8|Intellect:8|Spirit:2|Haste:2	Stamina:8|Intellect:8|Spirit:2|Haste:2	
51045	Toxic Talisman	6.5	ok		dungeon					3	Hateforge Quarry · Har'gesh Doomcaller	Hateforge Quarry	Intellect:9|Nature:16|MP5:2	Intellect:9|Nature:16|MP5:2	
55078	Ley-attuned Choker	5	ok		kara40					4	Tower of Karazhan · Keeper Gnarlmoon	K40	Stamina:15|MP5:5	Stamina:15|MP5:5	
55097	Choker of Chromatic Power	24.7	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Strength:13|Agility:13|Stamina:13|Intellect:13|Spirit:13|SpellPower:13	Strength:13|Agility:13|Stamina:13|Intellect:13|Spirit:13|SpellPower:13	
58221	Flameseeker Necklace	15	ok		rep					3	Reputation · Thorium Brotherhood	Thorium Brotherhood	Intellect:14|SpellCrit:1	Intellect:14|SpellCrit:1	
60420	Amulet of Warding	0.8	ok		dungeon					3	Stormwind Vault · Arc'tiras / Vault Armory Equipment	Stormwind Vault	Armor:50|Stamina:13|Spirit:2|Dodge:1	Armor:50|Stamina:13|Spirit:2|Dodge:1	
60564	Empowered Power Core	5	ok		dungeon					3	Hateforge Quarry · Hatereaver Annihilator	Hateforge Quarry	CastRegen:5|MP5:5	CastRegen:5|MP5:5	
60790	Memento of the Lost	8.4	ok		dungeon					3	Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Spirit:21|CastRegen:5	Spirit:21|CastRegen:5	
61029	Crocolisk Tooth Necklace	5	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Strength:10|Intellect:10|AP:24	Strength:10|Intellect:10|AP:24	
61522	Choker of the Emerald Lord	28	ok		es					4	Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Hit:1|SpellHit:1|SpellPower:28	Hit:1|SpellHit:1|SpellPower:28	
80853	Thunderstruck Talisman	5	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Nature:19|MP5:5	Nature:19|MP5:5	
19613	Pristine Enchanted South Seas Kelp	10.1	ok		dungeon					4	Zul Gurub set	Zul Gurub set	Stamina:10|Intellect:13|Spirit:9	Stamina:10|Intellect:13|Spirit:9	
21504	Charm of the Shifting Sands	31	ok		aq20					4	Ruins of Ahn'Qiraj	AQ20	Stamina:9|Intellect:12|SpellPower:25	Stamina:9|Intellect:12|SpellPower:25	
22149	Beads of Ogre Mojo	19	ok		dungeon					3	Lower Blackrock Spire	LBRS	Stamina:7|Intellect:12|SpellPower:13	Stamina:7|Intellect:12|SpellPower:13	
33216	Rosary of Mending	34	ok		pvp					3	PvP · Blood Ring	Honor	Stamina:10|Intellect:6|Healing:29|MP5:2	Stamina:10|Intellect:6|Healing:29|MP5:2	
47395	Amulet of the Talon	90	ok		kara40					4	Tower of Karazhan	K40	Spirit:15|Healing:84	Spirit:15|Healing:84	
47401	Pendant of the Talon	43.5	ok		kara40					4	Tower of Karazhan	K40	Stamina:6|Intellect:11|SpellPower:22|SpellCrit:2|SpellPen:10	Stamina:6|Intellect:11|SpellPower:22|SpellCrit:2|SpellPen:10	
60497	Pendant of Tyvadrius	12	ok		dungeon					3	The Black Morass	The Black Morass	Intellect:8|Spirit:5|MP5:6	Intellect:8|Spirit:5|MP5:6	
61193	Verdant Eye Necklace	32	ok		es					4	Emerald Sanctum	ES	SpellPower:32|CastRegen:5	SpellPower:32|CastRegen:5	
61703	Talisman of the Dreamshaper	20	ok		dungeon					3	Dire Maul (East)	Dire Maul (East)	Stamina:6|Intellect:8|SpellPower:16	Stamina:6|Intellect:8|SpellPower:16	
81016	Bleeding Heart Talisman	0	ok		dungeon					3	Stratholme	Stratholme			
83458	Wormheart	0	ok		dungeon					3	Karazhan Crypt	Karazhan Crypt	Armor:50|Stamina:25	Armor:50|Stamina:25	
#R
#S	Shoulders	1
18810	Wild Growth Spaulders	72	ok		mc					4	Molten Core · Majordomo	MC	Armor:159|Intellect:12|Spirit:10|Healing:62	Armor:159|Intellect:12|Spirit:10|Healing:62	
19928	Animist's Spaulders	50.8	ok		zg					3	Zul'Gurub · Jeklik	ZG	Armor:201|Intellect:18|Spirit:12|Healing:37	Armor:201|Intellect:18|Spirit:12|Healing:37	
16902	Stormrage Pauldrons	48.5	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:169|Intellect:21|Spirit:10|MP5:4|SpellPower:15|Healing:15	Armor:169|Intellect:21|Spirit:10|MP5:4|SpellPower:15|Healing:15	
61360	Dreamthread Mantle	45.5	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:72|Intellect:19|Spirit:5|SpellPower:19|MP5:7|SpellCrit:1	Armor:72|Intellect:19|Spirit:5|SpellPower:19|MP5:7|SpellCrit:1	
81167	Chieftain's Ceremonial Mantle	42.3	ok	H	rep					3	Reputation · Thunder Bluff	Thunder Bluff	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	Armor:193|Strength:6|Intellect:9|Spirit:7|Healing:35	
19370	Mantle of the Blackwing Cabal	42	ok		bwl					4	Blackwing Lair · Razorgore	BWL	Armor:84|Intellect:16|SpellPower:34	Armor:84|Intellect:16|SpellPower:34	
84601	Grass of Eternity	38.8	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Armor:72|Spirit:12|Haste:1|SpellPower:26	Armor:72|Spirit:12|Haste:1|SpellPower:26	
16836	Cenarion Spaulders	36	ok		mc					4	Molten Core · Geddon	MC	Armor:150|Intellect:20|Spirit:10|MP5:4|SpellPower:11|Healing:7	Armor:150|Intellect:20|Spirit:10|MP5:4|SpellPower:11|Healing:7	
14139	Mooncloth Shoulders	32.9	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:65|Intellect:17|Spirit:11|Healing:20	Armor:65|Intellect:17|Spirit:11|Healing:20	
22405	Mantle of the Scarlet Crusade	30.3	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Armor:65|Stamina:11|Intellect:11|Spirit:12|Healing:20	Armor:65|Stamina:11|Intellect:11|Spirit:12|Healing:20	
51787	Spaulders of Insight	30.2	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:150|Intellect:14|Spirit:8|SpellHit:1|SpellPower:14|MP5:6	Armor:150|Intellect:14|Spirit:8|SpellHit:1|SpellPower:14|MP5:6	
83427	Bloody Gladiator's Amice	28.5	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:136|Intellect:13|SpellPower:16|MP5:6	Armor:136|Intellect:13|SpellPower:16|MP5:6	
20060	Highlander's Lizardhide Shoulders	28.5	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	
20175	Defiler's Lizardhide Shoulders	28.5	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	
18681	Burial Shawl	28	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:65|Intellect:16|SpellPower:20	Armor:65|Intellect:16|SpellPower:20	
61027	Epaulets of the Forgotten Past	25	ok		dungeon					3	Black Morass · Antnormi	Black Morass	Armor:70|Intellect:8|SpellPower:18|MP5:3	Armor:70|Intellect:8|SpellPower:18|MP5:3	
51047	Sacrosanct Epaulets	24.4	ok		dungeon					3	Hateforge Quarry · Hargesh Doomcaller	Hateforge Quarry	Armor:66|Spirit:11|Healing:18|MP5:2	Armor:66|Spirit:11|Healing:18|MP5:2	
18528	Cyclone Spaulders	23.1	ok		dungeon					3	Dire Maul (North) · TRIBUTERUN	Dire Maul (North)	Armor:129|Intellect:11|Spirit:9|SpellPower:14	Armor:129|Intellect:11|Spirit:9|SpellPower:14	
13867	Runecloth Shoulders	22.3	ok		crafted					2	Crafted · Tailoring	Crafted	Armor:59|Intellect:11|Spirit:12|SpellPower:12	Armor:59|Intellect:11|Spirit:12|SpellPower:12	
22412	Thuzadin Mantle	21	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:67|Stamina:11|Intellect:18|SpellPower:12	Armor:67|Stamina:11|Intellect:18|SpellPower:12	
55512	Forgotten Hide Pauldrons	91.3	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:202|Intellect:19|Spirit:22|Healing:73	Armor:202|Intellect:19|Spirit:22|Healing:73	
21694	Ternary Mantle	60.5	ok		aq40					4	Temple of Ahn'Qiraj · Trio	AQ40	Armor:86|Intellect:17|Spirit:20|Healing:44	Armor:86|Intellect:17|Spirit:20|Healing:44	
22491	Dreamwalker Spaulders	57.8	ok		naxx					4	Naxxramas · Patchwerk	Naxx	Armor:186|Spirit:12|MP5:5|Healing:48	Armor:186|Spirit:12|MP5:5|Healing:48	
22983	Rime Covered Mantle	53	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:94|Intellect:12|SpellPower:39|SpellCrit:1	Armor:94|Intellect:12|SpellPower:39|SpellCrit:1	
55126	Mantle of the Drifting Stars	52	ok		kara40					4	Tower of Karazhan · Rupturan	K40	Armor:196|Intellect:18|SpellPower:35|SpellCrit:1|SpellHit:1	Armor:196|Intellect:18|SpellPower:35|SpellCrit:1|SpellHit:1	
61214	Mantle of the Wakener	40.6	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:166|Intellect:14|Spirit:14|SpellPower:28|SpellHit:1	Armor:166|Intellect:14|Spirit:14|SpellPower:28|SpellHit:1	
47368	Genesis Shoulderpads	40.5	ok		aq40					4	Temple of Ahn'Qiraj · Viscidus	AQ40	Armor:172|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	Armor:172|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	
21468	Mantle of Maz'Nadir	31.3	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:78|Stamina:11|Intellect:15|Spirit:7|SpellPower:21	Armor:78|Stamina:11|Intellect:15|Spirit:7|SpellPower:21	
15061	Living Shoulders	36.2	ok		crafted						Crafted · Leatherworking	Crafted	Armor:117|Spirit:13|Healing:31	Armor:117|Spirit:13|Healing:31	
33567	Corpsman's Dragonhide Epaulets	33.1	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:146|Stamina:18|Intellect:15|Spirit:14|Healing:20	
11685	Splinthide Shoulders	14	ok		dungeon					3	Blackrock Depths · Eviscerator	Blackrock Depths	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	
11782	Boreal Mantle	6	ok		dungeon					3	Blackrock Depths · Warder Stilgiss	Blackrock Depths	Armor:61|Stamina:6|Intellect:12	Armor:61|Stamina:6|Intellect:12	
13013	Elder Wizard's Mantle	21	ok		rare					3	World drop	Rare spawn	Armor:60|Intellect:20|SpellPower:11	Armor:60|Intellect:20|SpellPower:11	
13116	Spaulders of the Unseen	2	ok		rare					3	World drop	Rare spawn	Armor:129|Agility:22|Stamina:7|Intellect:4	Armor:129|Agility:22|Stamina:7|Intellect:4	
13185	Sunderseer Mantle	20.9	ok		dungeon					3	Lower Blackrock Spire · Crystal Fang	LBRS	Armor:65|Stamina:4|Intellect:17|Spirit:11|SpellPower:8	Armor:65|Stamina:4|Intellect:17|Spirit:11|SpellPower:8	
13257	Demonic Runed Spaulders	7	ok		dungeon					3	Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:126|Strength:12|Stamina:12|Intellect:14	Armor:126|Strength:12|Stamina:12|Intellect:14	
13374	Soulstealer Mantle	14.6	ok		dungeon					3	Stratholme · Ramstein the Gorger	Stratholme	Armor:64|Intellect:22|Spirit:9	Armor:64|Intellect:22|Spirit:9	
14503	Death's Clutch	9	ok		dungeon					3	Scholomance · Ras Frostwhisper	Scholomance	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	Armor:131|Strength:10|Agility:10|Stamina:10|Intellect:10|Spirit:10	
14538	Deadwalker Mantle	4.5	ok		dungeon					3	Scholomance · Rattlegore	Scholomance	Armor:66|Stamina:19|Intellect:9	Armor:66|Stamina:19|Intellect:9	
14633	Necropile Mantle	9.1	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:65|Stamina:17|Intellect:11|Spirit:9	Armor:65|Stamina:17|Intellect:11|Spirit:9	
16689	Magister's Mantle	13.4	ok		dungeon					3	Scholomance · Ras Frostwhisper	Scholomance	Armor:64|Stamina:6|Intellect:22|Spirit:6	Armor:64|Stamina:6|Intellect:22|Spirit:6	
16695	Devout Mantle	14.1	ok		dungeon					3	Upper Blackrock Spire · Solakar Flamewreath	UBRS	Armor:64|Stamina:4|Intellect:21|Spirit:9	Armor:64|Stamina:4|Intellect:21|Spirit:9	
16701	Dreadmist Mantle	11.1	ok		dungeon					3	Scholomance · Jandice Barov	Scholomance	Armor:64|Stamina:14|Intellect:15|Spirit:9	Armor:64|Stamina:14|Intellect:15|Spirit:9	
16718	Wildheart Spaulders	12.2	ok		dungeon					3	Lower Blackrock Spire · Gizrul the Slavener	LBRS	Armor:127|Stamina:9|Intellect:18|Spirit:8	Armor:127|Stamina:9|Intellect:18|Spirit:8	
16980	Flarecore Mantle	18	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:76|Stamina:14|SpellPower:18	Armor:76|Stamina:14|SpellPower:18	
18720	Shroud of the Nathrezim	20	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Armor:67|Intellect:16|Spirit:10|SpellCrit:1	Armor:67|Intellect:16|Spirit:10|SpellCrit:1	
18757	Diabolic Mantle	8	ok		dungeon					3	Dire Maul (West) · Lord Hel'nurath	Dire Maul (West)	Armor:66|Stamina:16|MP5:8	Armor:66|Stamina:16|MP5:8	
19050	Mantle of the Timbermaw	16.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:68|Intellect:17|MP5:8	Armor:68|Intellect:17|MP5:8	
19059	Argent Shoulders	18.2	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:132|Stamina:20|Spirit:8|SpellPower:15	Armor:132|Stamina:20|Spirit:8|SpellPower:15	
19689	Blood Tiger Shoulders	5	ok		crafted					3	Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Armor:136|Strength:13|Agility:12|Stamina:13|Intellect:10	Armor:136|Strength:13|Agility:12|Stamina:13|Intellect:10	
20633	Unnatural Leather Spaulders	4	ok		wbl					4	World boss · Taerar	Taerar	Armor:169|Stamina:20|Spirit:10|AP:22	Armor:169|Stamina:20|Spirit:10|AP:22	
21686	Mantle of Phrenic Power	10	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:87|Stamina:20|Intellect:20	Armor:87|Stamina:20|Intellect:20	
22305	Ironweave Mantle	5.5	ok		dungeon					3	Blackrock Depths · Theldren	Blackrock Depths	Armor:155|Stamina:17|Intellect:11	Armor:155|Stamina:17|Intellect:11	
22758	Sylvan Shoulders	7	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:74|Stamina:18|SpellPower:7	Armor:74|Stamina:18|SpellPower:7	
22968	Glacial Mantle	16	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Armor:94|Stamina:18|SpellPower:16	Armor:94|Stamina:18|SpellPower:16	
33274	Moonblessed Spaulders	35.8	ok		th					3	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Armor:159|Stamina:6|Intellect:14|Spirit:12|SpellPower:24|CastRegen:3	Armor:159|Stamina:6|Intellect:14|Spirit:12|SpellPower:24|CastRegen:3	
33310	Mantle of the Usurper	11.5	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:94|Stamina:15|Intellect:13|MP5:5	Armor:94|Stamina:15|Intellect:13|MP5:5	
33368	Hydracoil Spaulders	12	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:131|Intellect:8|Haste:1	Armor:131|Intellect:8|Haste:1	
50193	Gravewalker Pauldrons	4.8	ok		dungeon					3	Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	Armor:137|Agility:10|Stamina:7|Spirit:12|Dodge:1	
51781	Necrotic Wake Mantle	13	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:76|Stamina:15|Intellect:10|MP5:8	Armor:76|Stamina:15|Intellect:10|MP5:8	
55519	Cosmic Mantle	14	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:82|Stamina:22|SpellPower:14	Armor:82|Stamina:22|SpellPower:14	
61356	Dreamhide Mantle	4.5	ok		crafted					4	Crafted · Leatherworking (pattern: Emerald Sanctum)	Crafted	Armor:148|Strength:20|Stamina:12|Intellect:9|Dodge:2	Armor:148|Strength:20|Stamina:12|Intellect:9|Dodge:2	
81361	Dampener's Pauldrons	7	ok		rare					3	Rare spawn · Tarangos	Rare spawn	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	Armor:129|Agility:4|Stamina:8|Intellect:14|Arcane:23	
83448	Amice of the Webweaver	14	ok		dungeon					3	Karazhan Crypt · Hivaxxis	Karazhan Crypt	Armor:68|Stamina:10|Intellect:20|Spirit:10|SpellHit:1	Armor:68|Stamina:10|Intellect:20|Spirit:10|SpellHit:1	
83464	Mantle of Twisted Damnation	9	ok		dungeon					4	Karazhan Crypt · Alarus	Karazhan Crypt	Armor:184|Stamina:11|Intellect:18|CastRegen:5	Armor:184|Stamina:11|Intellect:18|CastRegen:5	
21354	Genesis Mantle	40.5	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:172|Stamina:13|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	Armor:172|Stamina:13|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	
22112	Moonheart Spaulders	30.3	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:129|Stamina:12|Intellect:15|Spirit:12|SpellPower:18	Armor:129|Stamina:12|Intellect:15|Spirit:12|SpellPower:18	
33233	Mantle of Swift Incantations	19	ok		pvp					3	PvP · Blood Ring	Honor	Armor:69|Stamina:14|Intellect:6|Haste:2	Armor:69|Stamina:14|Intellect:6|Haste:2	
33381	Burden of the Stag	31	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:87|Stamina:20|Intellect:18|SpellPower:14|SpellHit:1|SpellCrit:1	Armor:87|Stamina:20|Intellect:18|SpellPower:14|SpellHit:1|SpellCrit:1	
33675	Burden of the Deer	54.8	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:87|Stamina:17|Intellect:18|Spirit:17|Healing:31|Haste:1	Armor:87|Stamina:17|Intellect:18|Spirit:17|Healing:31|Haste:1	
47331	Cenarion Mantle	25.6	ok		mc					4	Molten Core	MC	Armor:150|Stamina:6|Intellect:18|Spirit:14|SpellHit:1|SpellPower:11	Armor:150|Stamina:6|Intellect:18|Spirit:14|SpellHit:1|SpellPower:11	
47339	Cenarion Shoulderpads	7.5	ok		mc					4	Molten Core	MC	Armor:150|Strength:14|Agility:16|Intellect:15|Hit:1	Armor:150|Strength:14|Agility:16|Intellect:15|Hit:1	
47347	Stormrage Mantle	46.6	ok		bwl					4	Blackwing Lair	BWL	Armor:169|Stamina:14|Intellect:22|Spirit:9|SpellCrit:1|SpellPower:24	Armor:169|Stamina:14|Intellect:22|Spirit:9|SpellCrit:1|SpellPower:24	
47363	Genesis Spaulders	59.4	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:172|Stamina:12|Intellect:16|Spirit:21|SpellCrit:1|Healing:35	Armor:172|Stamina:12|Intellect:16|Spirit:21|SpellCrit:1|Healing:35	
47373	Dreamwalker Mantle	39.8	ok		naxx					4	Naxxramas	Naxx	Armor:186|Stamina:12|Intellect:18|Spirit:12|SpellPower:26|SpellHit:1	Armor:186|Stamina:12|Intellect:18|Spirit:12|SpellPower:26|SpellHit:1	
47391	Spaulders of the Talon	76.7	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Stamina:16|Intellect:25|Spirit:23|Healing:55|CastRegen:10	Armor:196|Stamina:16|Intellect:25|Spirit:23|Healing:55|CastRegen:10	
47397	Mantle of the Talon	65.9	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	
47403	Shoulderpads of the Talon	11	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Strength:21|Agility:23|Stamina:20|Intellect:22|Hit:2	Armor:196|Strength:21|Agility:23|Stamina:20|Intellect:22|Hit:2	
#R
#S	Cloak	1
18510	Hide of the Wild	47	ok		dungeon					4	Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:48|Intellect:10|Healing:42	Armor:48|Intellect:10|Healing:42	
51732	Silken Mantle of Dying Hope	46	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:165|Intellect:10|Spirit:10|Healing:31|MP5:6	Armor:165|Intellect:10|Spirit:10|Healing:31|MP5:6	
19430	Shroud of Pure Thought	44.5	ok		bwl					4	Blackwing Lair · Flamegor	BWL	Armor:57|Intellect:11|Healing:33|MP5:6	Armor:57|Intellect:11|Healing:33|MP5:6	
18208	Drape of Benediction	40.7	ok		world					4	World boss · Azuregos	Azuregos	Armor:52|Intellect:13|Spirit:8|Healing:31	Armor:52|Intellect:13|Spirit:8|Healing:31	
19870	Hakkari Loa Cloak	36.2	ok		zg					3	Zul'Gurub · Mandokir	ZG	Armor:50|Spirit:8|Healing:33	Armor:50|Spirit:8|Healing:33	
19378	Cloak of the Brood Lord	35	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:63|Intellect:14|SpellPower:28	Armor:63|Intellect:14|SpellPower:28	
60500	Cloak of Atonement	34.7	ok		dungeon					3	Stormwind Vault · Damian	Stormwind Vault	Armor:47|Intellect:11|Spirit:8|Healing:26	Armor:47|Intellect:11|Spirit:8|Healing:26	
51730	Shawl of Nerubian Silk	34	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:65|Intellect:12|SpellPower:28	Armor:65|Intellect:12|SpellPower:28	
19530	Caretaker's Cape	32.2	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:50|Stamina:12|Spirit:8|Healing:29	Armor:50|Stamina:12|Spirit:8|Healing:29	
19526	Battle Healer's Cloak	32.2	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:50|Stamina:12|Spirit:8|Healing:29	Armor:50|Stamina:12|Spirit:8|Healing:29	
18389	Cloak of the Cosmos	31.5	ok		dungeon					3	Dire Maul (West) · Immolthar	Dire Maul (West)	Armor:44|Intellect:11|Healing:26	Armor:44|Intellect:11|Healing:26	
19857	Cloak of Consumption	28	ok		zg					4	Zul'Gurub · Hakkar	ZG	Armor:52|Intellect:10|SpellPower:23|SpellHit:1	Armor:52|Intellect:10|SpellPower:23|SpellHit:1	
22711	Cloak of the Hakkari Worshipers	26	ok		zg					3	Zul'Gurub · Shared	ZG	Armor:48|Stamina:6|Intellect:6|SpellPower:23	Armor:48|Stamina:6|Intellect:6|SpellPower:23	
50430	Magic-infused Cloak	23.8	ok		dungeon					3	Black Morass · Time Lord Epochronos	Black Morass	Armor:48|Intellect:10|Spirit:7|SpellPower:16	Armor:48|Intellect:10|Spirit:7|SpellPower:16	
17078	Sapphiron Drape	22.5	ok		ony					4	Onyxia's Lair · 	Ony	Armor:55|Intellect:17|SpellPower:14	Armor:55|Intellect:17|SpellPower:14	
61544	Shawl of the Magician	19.7	ok		rare					3	Rare spawn · Letashaz	Rare spawn	Armor:39|Intellect:5|Spirit:8|SpellPower:14	Armor:39|Intellect:5|Spirit:8|SpellPower:14	
18350	Amplifying Cloak	18	ok		dungeon					2	Dire Maul (West) · Magister Kalendris	Dire Maul (West)	Armor:39|SpellPower:18	Armor:39|SpellPower:18	
80506	Quel'dorei Hero's Cloak	16.5	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	
80606	Revantusk Hero's Cloak	16.5	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	
83465	Shroud of Haunted Torment	16	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Armor:46|SpellPower:16|CastRegen:5	Armor:46|SpellPower:16|CastRegen:5	
61593	Shadow Silk Cloak	15	ok		dungeon					3	Stormwind Vault · Trash Mobs-Stormwind Vault	Stormwind Vault	Armor:45|SpellPower:15|Defense:6	Armor:45|SpellPower:15|Defense:6	
81122	Bloodfallen Cloak	14	ok		dungeon					3	Stratholme · Malor the Zealous	Stratholme	Armor:43|Intellect:6|Healing:11|AP:16	Armor:43|Intellect:6|Healing:11|AP:16	
55352	Cloak of Rapid Regeneration	69.6	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:74|Intellect:14|Spirit:9|Healing:53|MP5:6	Armor:74|Intellect:14|Spirit:9|Healing:53|MP5:6	
22960	Cloak of Suturing	57.8	ok		naxx					4	Naxxramas · Patchwerk	Naxx	Armor:63|Spirit:12|Healing:48|MP5:5	Armor:63|Spirit:12|Healing:48|MP5:5	
21583	Cloak of Clarity	56.8	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:66|Intellect:12|Spirit:7|Healing:40|MP5:8	Armor:66|Intellect:12|Spirit:7|Healing:40|MP5:8	
23050	Cloak of the Necropolis	39.5	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Armor:68|Intellect:11|SpellPower:26|SpellCrit:1|SpellHit:1	Armor:68|Intellect:11|SpellPower:26|SpellCrit:1|SpellHit:1	
55118	Kum'isha's Tattered Drape	35.5	ok		kara40					4	Tower of Karazhan · Sanv Tas'dal	K40	Armor:70|Intellect:11|SpellPower:30|SpellHit:1	Armor:70|Intellect:11|SpellPower:30|SpellHit:1	
22731	Cloak of the Devoured	35	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:66|Intellect:10|SpellPower:30|SpellHit:1	Armor:66|Intellect:10|SpellPower:30|SpellHit:1	
23017	Veil of Eclipse	33	ok		naxx					4	Naxxramas · Instructor Razuvious	Naxx	Armor:63|Intellect:10|SpellPower:28|SpellPen:10	Armor:63|Intellect:10|SpellPower:28|SpellPen:10	
21470	Cloak of the Savior	31.5	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:52|Intellect:11|Spirit:10|Healing:22	Armor:52|Intellect:11|Spirit:10|Healing:22	
11677	Graverot Cape	2.4	ok		dungeon					3	Blackrock Depths · Anub'shiah	Blackrock Depths	Armor:39|Stamina:15|Spirit:6	Armor:39|Stamina:15|Spirit:6	
11812	Cape of the Fire Salamander	2.4	ok		dungeon					3	Blackrock Depths · Ambassador Flamelash	Blackrock Depths	Armor:41|Stamina:9|Spirit:6	Armor:41|Stamina:9|Spirit:6	
12608	Butcher's Apron	6.4	ok		dungeon					3	Lower Blackrock Spire · Spirestone Butcher	LBRS	Armor:41|Stamina:7|Spirit:16	Armor:41|Stamina:7|Spirit:16	
12967	Bloodmoon Cloak	2	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:45|Stamina:17|Spirit:5	Armor:45|Stamina:17|Spirit:5	
12968	Frostweaver Cape	10.8	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:45|Intellect:12|Spirit:12	Armor:45|Intellect:12|Spirit:12	
13122	Dark Phantom Cape	2.4	ok		rare					3	World drop	Rare spawn	Armor:39|Agility:15|Spirit:6	Armor:39|Agility:15|Spirit:6	
13376	Royal Tribunal Cloak	8	ok		dungeon					3	Stratholme · Magistrate Barthilas	Stratholme	Armor:42|Stamina:7|Intellect:16	Armor:42|Stamina:7|Intellect:16	
13386	Archivist Cape	4	ok		dungeon					3	Stratholme · Archivist Galford	Stratholme	Armor:43|MP5:4	Armor:43|MP5:4	
17061	Juno's Shadow	2.5	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:41|Stamina:10|Intellect:5	Armor:41|Stamina:10|Intellect:5	
18496	Heliotrope Cloak	13	ok		dungeon					3	Dire Maul (North) · Guard Mol'dar	Dire Maul (North)	Armor:43|Intellect:10|SpellCrit:1	Armor:43|Intellect:10|SpellCrit:1	
18743	Gracious Cape	9.5	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:42|Intellect:7|MP5:6	Armor:42|Intellect:7|MP5:6	
18811	Fireproof Cloak	33.7	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	
19085	Frostwolf Advisor's Cloak	14	ok	H	pvp					3	PvP · Battleground reputation	Honor	Armor:43|Stamina:11|SpellPower:14	Armor:43|Stamina:11|SpellPower:14	
19086	Stormpike Sage's Cloak	14	ok	A	pvp					3	PvP · Battleground reputation	Honor	Armor:43|Stamina:11|SpellPower:14	Armor:43|Stamina:11|SpellPower:14	
20691	Windshear Cape	11.5	ok		rep					4	Event · Abyssal Council	Abyssal Council	Armor:53|Strength:10|Agility:15|Stamina:14|Intellect:7|Haste:1	Armor:53|Strength:10|Agility:15|Stamina:14|Intellect:7|Haste:1	
20697	Crystalline Threaded Cape	22	ok		rare					3	World drop	Rare spawn	Armor:45|Stamina:5|Intellect:4|SpellPower:20	Armor:45|Stamina:5|Intellect:4|SpellPower:20	
21697	Cape of the Trinity	27	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:57|Stamina:17|Intellect:12|SpellPower:21	Armor:57|Stamina:17|Intellect:12|SpellPower:21	
22330	Shroud of Arcane Mastery	5.5	ok		dungeon					3	Blackrock Depths · Theldren	Blackrock Depths	Armor:43|Stamina:10|Intellect:11|SpellHit:1	Armor:43|Stamina:10|Intellect:11|SpellHit:1	
33129	Drape of the Far Seer	5.5	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Armor:45|Stamina:12|Intellect:11|Defense:5	Armor:45|Stamina:12|Intellect:11|Defense:5	
33251	Drape of Contagion	42.4	ok		th					3	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:54|Intellect:10|Spirit:11|Healing:29|MP5:4	Armor:54|Intellect:10|Spirit:11|Healing:29|MP5:4	
33270	Slumberweave Cloak	37	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	
33306	Cloak of Unwavering Will	23	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:63|Stamina:15|AP:40|SpellPower:23	Armor:63|Stamina:15|AP:40|SpellPower:23	
51048	The Veil of Hatred	2	ok		dungeon					3	Hateforge Quarry · Har'gesh Doomcaller	Hateforge Quarry	Armor:42|Intellect:4	Armor:42|Intellect:4	
55056	Spellwoven Nobility Drape	11	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:52|Stamina:12|SpellPower:11|SpellHit:1	Armor:52|Stamina:12|SpellPower:11|SpellHit:1	
55084	Torn Wings of Midnight	41.6	ok		kara40					4	Tower of Karazhan · Keeper Gnarlmoon	K40	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	Armor:66|Intellect:8|Spirit:14|Haste:1|SpellPower:24|CastRegen:3	
55274	Chain-Cloak of the Rookguard	18	ok		kara40					4	Tower of Karazhan · King (Chess fight)	K40	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	
58208	Shroud of Flowing Magma	24	ok		mc					4	Molten Core · Incindis	MC	Armor:51|SpellPower:16|SpellCrit:1	Armor:51|SpellPower:16|SpellCrit:1	
58224	Cloak of Flowing Fire	25	ok		rep					4	Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:47|Stamina:5|SpellPower:13|SpellCrit:1|MP5:4	Armor:47|Stamina:5|SpellPower:13|SpellCrit:1|MP5:4	
81373	Shawl of the Satyr	4	ok		rare					3	Rare spawn · Xalvic Blackclaw	Rare spawn	Armor:41|Agility:7|Stamina:8|Intellect:8	Armor:41|Agility:7|Stamina:8|Intellect:8	
83456	Shroud of the Archlich	13	ok		dungeon					3	Karazhan Crypt · Archlich Enkhraz	Karazhan Crypt	Armor:47|Intellect:10|SpellCrit:1|SpellPen:10	Armor:47|Intellect:10|SpellCrit:1|SpellPen:10	
18382	Fluctuating Cloak	0	ok		dungeon					3	Dire Maul (West)	Dire Maul (West)	Armor:44	Armor:44	
20579	Green Dragonskin Cloak	0	ok		wbl					4	World boss	World boss	Armor:57|Stamina:17	Armor:57|Stamina:17	
33096	Shimmering Chromatic Cloak	14	ok		bwl					4	Blackwing Lair	BWL	Armor:59|Stamina:8|SpellCrit:1|SpellHit:1|SpellPower:6	Armor:59|Stamina:8|SpellCrit:1|SpellHit:1|SpellPower:6	
33215	Drape of Perseverance	7	ok		pvp					3	PvP · Blood Ring	Honor	Armor:97|Stamina:12|AP:12|SpellPower:7	Armor:97|Stamina:12|AP:12|SpellPower:7	
33217	Cape of the Enchantress	16	ok		pvp					3	PvP · Blood Ring	Honor	Armor:47|Stamina:12|SpellPower:16	Armor:47|Stamina:12|SpellPower:16	
51731	Venom Covered Cloak	0	ok		wbl					4	World boss	World boss	Armor:167|Strength:10|Agility:10|Stamina:20	Armor:167|Strength:10|Agility:10|Stamina:20	
58258	Royal Guard Chain Cloak	0	ok		rep					4	Reputation · Shendralar	Shendralar	Armor:47|Agility:16|Stamina:9|AP:24	Armor:47|Agility:16|Stamina:9|AP:24	
61261	Battlescarred Cloak	0	ok		kara10					3	Lower Karazhan Halls	K10	Armor:48|Stamina:15	Armor:48|Stamina:15	
#R
#S	Chest	1
51736	Plague-Infected Robe	85.2	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:110|Intellect:20|Spirit:13|Healing:70	Armor:110|Intellect:20|Spirit:13|Healing:70	
51737	Vestments of Eternal Autumn	83.6	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:234|Intellect:16|Spirit:24|Healing:66|CastRegen:7	Armor:234|Intellect:16|Spirit:24|Healing:66|CastRegen:7	
65021	Verdant Dreamer's Breastplate	78	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:246|Intellect:16|Spirit:20|Healing:62|CastRegen:5	Armor:246|Intellect:16|Spirit:20|Healing:62|CastRegen:5	
61250	Reedwoven Tunic	73.8	ok		kara10					3	Lower Karazhan Halls · Clawlord Howlfang	K10	Armor:95|Intellect:10|Spirit:12|Healing:64	Armor:95|Intellect:10|Spirit:12|Healing:64	
13346	Robes of the Exalted	72.4	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:89|Spirit:11|Healing:68	Armor:89|Spirit:11|Healing:68	
51738	Tunnel Fiend Carapace	72	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:263|Stamina:8|Intellect:8|SpellPower:60|SpellCrit:1	Armor:263|Stamina:8|Intellect:8|SpellPower:60|SpellCrit:1	
61002	Robe of the Custodian	69.6	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Armor:95|Intellect:12|Spirit:9|Healing:55|MP5:5	Armor:95|Intellect:12|Spirit:9|Healing:55|MP5:5	
16897	Stormrage Chestguard	69.3	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:225|Intellect:25|Spirit:17|SpellCrit:1|SpellPower:22|Healing:20	Armor:225|Intellect:25|Spirit:17|SpellCrit:1|SpellPower:22|Healing:20	
18486	Mooncloth Robe	61.8	ok		dungeon					3	Dire Maul (North) · Shendralar Provisioner	Dire Maul (North)	Armor:87|Intellect:18|Spirit:12|Healing:48	Armor:87|Intellect:18|Spirit:12|Healing:48	
20635	Jade Inlaid Vestments	60.6	ok		wbl					4	World boss · Ysondre	Ysondre	Armor:116|Intellect:20|Spirit:9|SpellPower:47	Armor:116|Intellect:20|Spirit:9|SpellPower:47	
19838	Zandalar Haruspex's Tunic	54.2	ok		zg					4	Zul'Gurub · Jeklik	ZG	Armor:287|Intellect:24|Spirit:23|Healing:33	Armor:287|Intellect:24|Spirit:23|Healing:33	
19145	Robe of Volatile Power	50.5	ok		mc					4	Molten Core · Lucifron	MC	Armor:102|Intellect:15|Spirit:10|SpellCrit:2|SpellPower:23	Armor:102|Intellect:15|Spirit:10|SpellCrit:2|SpellPower:23	
60794	Battle Bishop's Robe	50	ok		dungeon					3	Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Armor:122|Strength:12|Intellect:12|AP:28|Healing:44	Armor:122|Strength:12|Intellect:12|AP:28|Healing:44	
61284	Vest of Encroaching Darkness	49.4	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Armor:107|Intellect:16|Spirit:16|SpellHit:1|SpellPower:35	Armor:107|Intellect:16|Spirit:16|SpellHit:1|SpellPower:35	
16833	Cenarion Vestments	44.4	ok		mc					4	Molten Core · Golemagg the Incinerator	MC	Armor:200|Intellect:24|Spirit:16|MP5:3|SpellPower:12|Healing:11	Armor:200|Intellect:24|Spirit:16|MP5:3|SpellPower:12|Healing:11	
21183	Earthpower Vest	44	check		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Armor:93|Intellect:22|SpellCrit:1|SpellPower:25	Armor:93|Intellect:22|SpellCrit:1|SpellPower:25	
83426	Bloody Gladiator's Vestments	42	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:152|Intellect:12|SpellHit:1|SpellCrit:1|SpellPower:28	Armor:152|Intellect:12|SpellHit:1|SpellCrit:1|SpellPower:28	
65003	Robe of Sacrifice	40	ok		world					4	World boss · Kazzak	Kazzak	Armor:102|Stamina:22|SpellPower:40|SpellHit:1	Armor:102|Stamina:22|SpellPower:40|SpellHit:1	
41063	Doctor's Labcoat	40	ok		rare					3	Rare spawn · Professor Lysander	Rare spawn	Armor:87|Stamina:26|Healing:40	Armor:87|Stamina:26|Healing:40	
60542	Figgle's Coveralls	38.9	ok		dungeon					3	Hateforge Quarry · Engineer Figgles	Hateforge Quarry	Armor:75|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:21	Armor:75|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:21	
81066	Primalist's Vest	38.5	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:162|Intellect:11|Spirit:5|Healing:31	Armor:162|Intellect:11|Spirit:5|Healing:31	
13314	Alanna's Embrace	38	ok		dungeon					4	Scholomance · Ras Frostwhisper	Scholomance	Armor:96|Intellect:20|Spirit:20|SpellPower:20	Armor:96|Intellect:20|Spirit:20|SpellPower:20	
21663	Robes of the Guardian Saint	88	ok		aq40					4	Temple of Ahn'Qiraj · Fankriss	AQ40	Armor:117|Stamina:20|Intellect:22|Healing:70|MP5:7	Armor:117|Stamina:20|Intellect:22|Healing:70|MP5:7	
22488	Dreamwalker Tunic	81.6	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Armor:262|Spirit:19|Healing:66|MP5:8	Armor:262|Spirit:19|Healing:66|MP5:8	
61206	Robe of the Dreamways	66.6	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:118|Intellect:14|Spirit:14|SpellPower:46|SpellCrit:1	Armor:118|Intellect:14|Spirit:14|SpellPower:46|SpellCrit:1	
23220	Crystal Webbed Robe	62.5	ok		naxx					4	Naxxramas · Maexxna	Naxx	Armor:128|Stamina:25|Intellect:19|SpellPower:53	Armor:128|Stamina:25|Intellect:19|SpellPower:53	
21357	Genesis Vest	57.6	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:253|Intellect:24|Spirit:19|SpellCrit:1|SpellHit:1|SpellPower:30|SpellPen:20	Armor:253|Intellect:24|Spirit:19|SpellCrit:1|SpellHit:1|SpellPower:30|SpellPen:20	
21499	Vestments of the Shifting Sands	50.2	ok		aq20					4	Ruins of Ahn'Qiraj · Kurinnaxx	AQ20	Armor:102|Stamina:20|Intellect:14|Spirit:8|SpellPower:32|SpellCrit:1	Armor:102|Stamina:20|Intellect:14|Spirit:8|SpellPower:32|SpellCrit:1	
21671	Robes of the Battleguard	47.7	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:116|Stamina:23|Intellect:17|Spirit:8|SpellPower:36|SpellPen:20	Armor:116|Stamina:23|Intellect:17|Spirit:8|SpellPower:36|SpellPen:20	
21838	Garb of Royal Ascension	30	ok		aq40					4	Temple of Ahn'Qiraj · Trash	AQ40	Armor:109|Stamina:21|SpellPower:30|SpellHit:2	Armor:109|Stamina:21|SpellPower:30|SpellHit:2	
15059	Living Breastplate	36	ok		crafted						Crafted · Leatherworking	Crafted	Armor:169|Spirit:25|Healing:26	Armor:169|Spirit:25|Healing:26	
18385	Robe of Everlasting Night	35.5	ok		dungeon						Dire Maul (West) · Immolthar	Dire Maul (West)	Armor:88|Intellect:13|Spirit:5|SpellPower:27	Armor:88|Intellect:13|Spirit:5|SpellPower:27	
18373	Chestplate of Tranquility	35.4	ok		dungeon						Dire Maul (West) · Prince Tortheldrin	Dire Maul (West)	Armor:174|Intellect:20|Spirit:6|SpellPower:23	Armor:174|Intellect:20|Spirit:6|SpellPower:23	
33568	Corpsman's Dragonhide Hauberk	42.2	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:196|Stamina:25|Intellect:18|Spirit:18|Healing:26	
10806	Vestments of the Atal'ai Prophet	16.3	ok		dungeon					3	Sunken Temple · Jammal'an the Prophet	Sunken Temple	Armor:78|Intellect:11|Spirit:27	Armor:78|Intellect:11|Spirit:27	
11924	Robes of the Royal Crown	28	ok		dungeon					3	Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Armor:85|Stamina:19|Intellect:12|Spirit:10|SpellPower:18	Armor:85|Stamina:19|Intellect:12|Spirit:10|SpellPower:18	
12462	Embrace of the Wind Serpent	20.5	ok		dungeon					4	Sunken Temple · Avatar of Hakkar	Sunken Temple	Armor:86|Stamina:9|Intellect:17|Spirit:30	Armor:86|Stamina:9|Intellect:17|Spirit:30	
13378	Songbird Blouse	11.7	ok		dungeon					3	Stratholme · Hearthsinger Forresten	Stratholme	Armor:165|Strength:13|Agility:13|Stamina:13|Intellect:13|Spirit:13	Armor:165|Strength:13|Agility:13|Stamina:13|Intellect:13|Spirit:13	
13388	The Postmaster's Tunic	29	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:87|Stamina:13|Intellect:20|Spirit:10|SpellPower:15	Armor:87|Stamina:13|Intellect:20|Spirit:10|SpellPower:15	
14136	Robe of Winter Night	6	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:81|Intellect:12	Armor:81|Intellect:12	
14138	Mooncloth Vest	18	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:85|Stamina:12|Intellect:20|MP5:8	Armor:85|Stamina:12|Intellect:20|MP5:8	
14626	Necropile Robe	18.8	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:87|Stamina:22|Intellect:12|Spirit:12|SpellPower:8	Armor:87|Stamina:22|Intellect:12|Spirit:12|SpellPower:8	
15066	Ironfeather Breastplate	30.8	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:165|Intellect:24|Spirit:12|SpellPower:14	Armor:165|Intellect:24|Spirit:12|SpellPower:14	
16688	Magister's Robes	18.7	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Armor:89|Stamina:9|Intellect:31|Spirit:8	Armor:89|Stamina:9|Intellect:31|Spirit:8	
16690	Devout Robe	18	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Armor:89|Stamina:13|Intellect:24|Spirit:15	Armor:89|Stamina:13|Intellect:24|Spirit:15	
16700	Dreadmist Robe	15.7	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Armor:89|Stamina:20|Intellect:21|Spirit:13	Armor:89|Stamina:20|Intellect:21|Spirit:13	
16706	Wildheart Vest	18	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Armor:176|Stamina:13|Intellect:20|Spirit:20	Armor:176|Stamina:13|Intellect:20|Spirit:20	
16721	Shadowcraft Tunic	4.8	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Armor:176|Agility:26|Stamina:13|Spirit:12	Armor:176|Agility:26|Stamina:13|Spirit:12	
18532	Mindsurge Robe	16.5	ok		dungeon					3	Dire Maul (North) · Tribute Run	Dire Maul (North)	Armor:88|Stamina:12|Intellect:13|MP5:10	Armor:88|Stamina:12|Intellect:13|MP5:10	
19156	Flarecore Robe	32	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:102|Stamina:25|SpellPower:32	Armor:102|Stamina:25|SpellPower:32	
19399	Black Ash Robe	35	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:116|Stamina:21|Intellect:22|SpellPower:24	Armor:116|Stamina:21|Intellect:22|SpellPower:24	
19682	Bloodvine Vest	33.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:92|Stamina:11|Intellect:13|SpellHit:1|SpellPower:27	Armor:92|Stamina:11|Intellect:13|SpellHit:1|SpellPower:27	
19688	Blood Tiger Breastplate	6.5	ok		crafted					3	Crafted · Leatherworking (pattern: Zandalar Tribe)	Crafted	Armor:181|Strength:17|Agility:16|Stamina:17|Intellect:13	Armor:181|Strength:17|Agility:16|Stamina:17|Intellect:13	
20032	Flowing Ritual Robes	43.1	ok		zg					4	Zul'Gurub · High Priestess Mar'li	ZG	Armor:100|Stamina:15|Intellect:23|Spirit:24|SpellPower:22	Armor:100|Stamina:15|Intellect:23|Spirit:24|SpellPower:22	
21527	Darkwater Robes	8.5	ok		aq40					4	Temple of Ahn'Qiraj · AQ Opening Quest Chain	AQ40	Armor:117|Stamina:17|Intellect:17	Armor:117|Stamina:17|Intellect:17	
21696	Robes of the Triumvirate	18	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:114|Stamina:21|Intellect:22|MP5:7	Armor:114|Stamina:21|Intellect:22|MP5:7	
22301	Ironweave Robe	7.5	ok		dungeon					3	Stratholme · Sothos & Jarien	Stratholme	Armor:219|Stamina:24|Intellect:15	Armor:219|Stamina:24|Intellect:15	
22409	Tunic of the Crescent Moon	33.4	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:176|Stamina:14|Intellect:12|Spirit:11|SpellPower:15|SpellCrit:1	Armor:176|Stamina:14|Intellect:12|Spirit:11|SpellPower:15|SpellCrit:1	
22652	Glacial Vest	21	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:121|Stamina:26|SpellPower:21	Armor:121|Stamina:26|SpellPower:21	
22756	Sylvan Vest	12	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:98|Stamina:15|SpellPower:12	Armor:98|Stamina:15|SpellPower:12	
23085	Robe of Undead Cleansing	6.5	ok		soon					3	Event · Scourge Invasion	Event	Armor:89|Stamina:12|Intellect:13	Armor:89|Stamina:12|Intellect:13	
33077	Apron of Fuming Protection	33.2	ok		bwl					4	Blackwing Lair · Ezzel Darkbrewer	BWL	Armor:116|Stamina:24|Spirit:28|SpellPower:22	Armor:116|Stamina:24|Spirit:28|SpellPower:22	
33313	Vestments of Purgatorial Flames	27	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:124|Stamina:15|Intellect:22|SpellCrit:2	Armor:124|Stamina:15|Intellect:22|SpellCrit:2	
55043	Harness of the High Thane	37.5	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:250|Stamina:20|Intellect:27|SpellCrit:1|SpellHit:1|SpellPower:16	Armor:250|Stamina:20|Intellect:27|SpellCrit:1|SpellHit:1|SpellPower:16	
55052	Astronomer Raiments	15.6	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:122|Intellect:20|Spirit:14|Arcane:26	Armor:122|Intellect:20|Spirit:14|Arcane:26	
55520	Cosmic Vest	24.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:106|Stamina:18|Intellect:17|SpellPower:16|SpellHit:1	Armor:106|Stamina:18|Intellect:17|SpellPower:16|SpellHit:1	
58237	Emberwoven Binding Garments	62.1	ok		mc					4	Molten Core · Basalthar	MC	Armor:102|Intellect:25|Spirit:19|Healing:42	Armor:102|Intellect:25|Spirit:19|Healing:42	
60425	Shadowguard Robe	19	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:132|Stamina:20|Intellect:22|SpellCrit:1|SpellHit:1	Armor:132|Stamina:20|Intellect:22|SpellCrit:1|SpellHit:1	
61023	Breastplate of the Wild Hunt	29.2	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	
61061	Regenerating Robe	9	ok		dungeon					3	The Black Morass · Mossheart	The Black Morass	Armor:170|Stamina:23|MP5:9	Armor:170|Stamina:23|MP5:9	
61269	Clutchweave Robe	22	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:150|Stamina:20|SpellPower:22	Armor:150|Stamina:20|SpellPower:22	
61524	Naturecaller's Tunic	28.5	ok		es					4	Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Armor:237|Stamina:20|Intellect:21|Spirit:25|Nature:30|Arcane:30|SpellHit:1|SpellCrit:1	Armor:237|Stamina:20|Intellect:21|Spirit:25|Nature:30|Arcane:30|SpellHit:1|SpellCrit:1	
61543	Miner's Vest	3.2	ok		rare					3	Rare spawn · Letashaz	Rare spawn	Armor:163|Strength:20|Stamina:10|Spirit:8|Crit:1	Armor:163|Strength:20|Stamina:10|Spirit:8|Crit:1	
80512	Quel'dorei Magister's Robe	35	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	
80612	Revantusk Mystic's Robe	35	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	
22113	Moonheart Vest	46	ok		dungeon					4	Tier 0.5Sets	Tier 0.5Sets	Armor:185|Stamina:16|Intellect:20|Spirit:10|SpellCrit:1|SpellPower:24	Armor:185|Stamina:16|Intellect:20|Spirit:10|SpellCrit:1|SpellPower:24	
33232	Robes of the Tactician	37.5	ok		pvp					3	PvP · Blood Ring	Honor	Armor:92|Stamina:18|Intellect:13|Haste:1|SpellPower:23	Armor:92|Stamina:18|Intellect:13|Haste:1|SpellPower:23	
33382	Embrace of the Stag	58.5	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:116|Stamina:25|Intellect:21|SpellPower:32|Haste:2	Armor:116|Stamina:25|Intellect:21|SpellPower:32|Haste:2	
33676	Embrace of the Deer	83.5	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:116|Stamina:24|Intellect:23|Healing:64|MP5:8	Armor:116|Stamina:24|Intellect:23|Healing:64|MP5:8	
41702	Dress of Lunar Blessing	27.8	ok		rep					4	Event · Lunar Festival	Lunar Festival	Armor:96|Intellect:30|Spirit:12|SpellCrit:1	Armor:96|Intellect:30|Spirit:12|SpellCrit:1	
41703	Robes of Lunar Eve	45.2	ok		rep					4	Event · Lunar Festival	Lunar Festival	Armor:96|Intellect:16|Spirit:18|Healing:30	Armor:96|Intellect:16|Spirit:18|Healing:30	
47332	Cenarion Vest	42	ok		mc					4	Molten Core	MC	Armor:200|Stamina:16|Intellect:20|Spirit:10|SpellHit:1|SpellPower:28	Armor:200|Stamina:16|Intellect:20|Spirit:10|SpellHit:1|SpellPower:28	
47340	Cenarion Raiments	8.5	ok		mc					4	Molten Core	MC	Armor:200|Agility:19|Stamina:15|Intellect:17|AP:42|Hit:1	Armor:200|Agility:19|Stamina:15|Intellect:17|AP:42|Hit:1	
47348	Stormrage Vest	44	ok		bwl					4	Blackwing Lair	BWL	Armor:225|Stamina:21|Intellect:24|Spirit:15|SpellHit:2|SpellPower:26	Armor:225|Stamina:21|Intellect:24|Spirit:15|SpellHit:2|SpellPower:26	
47364	Genesis Vestments	88.1	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:253|Stamina:19|Intellect:23|Spirit:29|SpellCrit:1|Healing:51|MP5:6	Armor:253|Stamina:19|Intellect:23|Spirit:29|SpellCrit:1|Healing:51|MP5:6	
47369	Genesis Raiments	28	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:253|Strength:27|Stamina:22|Intellect:24|Haste:2|Crit:2	Armor:253|Strength:27|Stamina:22|Intellect:24|Haste:2|Crit:2	
47374	Dreamwalker Vest	72.8	ok		naxx					4	Naxxramas	Naxx	Armor:262|Stamina:16|Intellect:24|Spirit:22|SpellPower:44|SpellHit:1|SpellCrit:1	Armor:262|Stamina:16|Intellect:24|Spirit:22|SpellPower:44|SpellHit:1|SpellCrit:1	
47392	Vestments of the Talon	116.7	ok		kara40					4	Tower of Karazhan	K40	Armor:271|Stamina:28|Intellect:33|Spirit:28|Healing:81|SpellCrit:1	Armor:271|Stamina:28|Intellect:33|Spirit:28|Healing:81|SpellCrit:1	
47398	Vest of the Talon	86.8	ok		kara40					4	Tower of Karazhan	K40	Armor:271|Stamina:19|Intellect:26|Spirit:27|SpellPower:47|SpellHit:2|SpellCrit:2	Armor:271|Stamina:19|Intellect:26|Spirit:27|SpellPower:47|SpellHit:2|SpellCrit:2	
47404	Raiments of the Talon	22.5	ok		kara40					4	Tower of Karazhan	K40	Armor:271|Strength:25|Agility:31|Stamina:24|Intellect:29|Haste:1	Armor:271|Strength:25|Agility:31|Stamina:24|Intellect:29|Haste:1	
#R
#S	Wrists	1
16904	Stormrage Bracers	45.3	ok		bwl					4	Blackwing Lair · Razorgore	BWL	Armor:98|Intellect:15|Spirit:12|SpellPower:15|Healing:18	Armor:98|Intellect:15|Spirit:12|SpellPower:15|Healing:18	
60795	Naturalist Wristbands	36.4	ok		dungeon					3	Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Armor:79|Intellect:6|Spirit:11|Nature:19|Healing:29	Armor:79|Intellect:6|Spirit:11|Nature:19|Healing:29	
19840	Zandalar Haruspex's Bracers	33.9	ok		zg					4	Zul'Gurub · Jeklik	ZG	Armor:122|Intellect:11|Spirit:11|Healing:24	Armor:122|Intellect:11|Spirit:11|Healing:24	
61245	Bracers of Brambled Vines	33.2	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:42|Intellect:8|Spirit:8|Healing:26	Armor:42|Intellect:8|Spirit:8|Healing:26	
50431	Extremely Well Crafted Cuffs	31.2	ok		dungeon					3	Black Morass · Epidamu	Black Morass	Armor:43|Stamina:8|Spirit:8|Healing:24|MP5:4	Armor:43|Stamina:8|Spirit:8|Healing:24|MP5:4	
19374	Bracers of Arcane Accuracy	30	ok		bwl					4	Blackwing Lair · Lashlayer	BWL	Armor:50|Intellect:10|SpellHit:1|SpellPower:25	Armor:50|Intellect:10|SpellHit:1|SpellPower:25	
18525	Bracers of Prosperity	29	ok		dungeon					3	Dire Maul (North) · King Gordok	Dire Maul (North)	Armor:77|Intellect:10|Spirit:5|Healing:22	Armor:77|Intellect:10|Spirit:5|Healing:22	
22667	Bracers of Hope	28.4	ok		rep					4	Reputation · Argent Dawn	Argent Dawn	Armor:42|Spirit:11|Healing:24	Armor:42|Spirit:11|Healing:24	
23129	Bracers of Mending	27.7	ok		dungeon					3	Dire Maul (West) · Revanchion	Dire Maul (West)	Armor:38|Intellect:9|Spirit:13|Healing:18	Armor:38|Intellect:9|Spirit:13|Healing:18	
19595	Dryad's Wrist Bindings	26.5	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:47|Intellect:9|SpellPower:22	Armor:47|Intellect:9|SpellPower:22	
61362	Dreamthread Bracers	25.5	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:40|Intellect:7|Haste:2|MP5:6	Armor:40|Intellect:7|Haste:2|MP5:6	
16830	Cenarion Bracers	25.2	ok		mc					4	Molten Core · Trash	MC	Armor:88|Intellect:14|Spirit:13|SpellPower:6|Healing:7	Armor:88|Intellect:14|Spirit:13|SpellPower:6|Healing:7	
56096	Mastercrafted Diamond Bangles	25	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:44|Intellect:6|SpellPower:16|MP5:6	Armor:44|Intellect:6|SpellPower:16|MP5:6	
20626	Black Bark Wristbands	22.6	ok		wbl					4	World boss · Lethon	Lethon	Armor:51|Stamina:15|Intellect:6|Spirit:4|SpellPower:18	Armor:51|Stamina:15|Intellect:6|Spirit:4|SpellPower:18	
21186	Rockfury Bracers	21	check		rep					4	Reputation · Cenarion Circle	Cenarion Circle	Armor:42|Stamina:7|SpellPower:21|SpellHit:1	Armor:42|Stamina:7|SpellPower:21|SpellHit:1	
13208	Bleak Howler Armguards	20.6	ok		dungeon					3	Lower Blackrock Spire · Slavener	LBRS	Armor:75|Spirit:14|Healing:15	Armor:75|Spirit:14|Healing:15	
61282	Deepshadow Bracers	20	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Armor:42|Intellect:10|Spirit:10|SpellPower:11	Armor:42|Intellect:10|Spirit:10|SpellPower:11	
18497	Sublime Wristguards	19.4	ok		dungeon					3	Dire Maul (North) · Guard Moldar	Dire Maul (North)	Armor:37|Intellect:10|Spirit:6|SpellPower:12	Armor:37|Intellect:10|Spirit:6|SpellPower:12	
19135	Blacklight Bracer	17.7	ok		world					4	World boss · Kazzak	Kazzak	Armor:44|Intellect:13|Spirit:8|SpellCrit:1	Armor:44|Intellect:13|Spirit:8|SpellCrit:1	
15092	Runic Leather Bracers	17	ok		crafted					2	Crafted · Leatherworking	Crafted	Armor:63|Intellect:10|SpellPower:12	Armor:63|Intellect:10|SpellPower:12	
60548	Cuffs of Dawnfall	16.1	ok		dungeon					3	Hateforge Quarry · Hargesh Doomcaller	Hateforge Quarry	Armor:34|Intellect:11|Spirit:9|Healing:7	Armor:34|Intellect:11|Spirit:9|Healing:7	
18263	Flarecore Wraps	16	ok		mc					4	Molten Core · RANDOMBOSSDROPS	MC	Armor:44|Stamina:14|SpellPower:16	Armor:44|Stamina:14|SpellPower:16	
55130	Wristwraps of Exiled Radiance	62.4	ok		kara40					4	Tower of Karazhan · Kruul	K40	Armor:60|Intellect:10|Spirit:11|Healing:53	Armor:60|Intellect:10|Spirit:11|Healing:53	
21604	Bracelets of Royal Redemption	55.5	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:54|Intellect:11|Spirit:10|Healing:46	Armor:54|Intellect:11|Spirit:10|Healing:46	
47384	Dreamwalker Wristguards	53	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	
23021	The Soul Harvester's Bindings	38	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:55|Stamina:12|Intellect:8|SpellCrit:1|SpellPower:26	Armor:55|Stamina:12|Intellect:8|SpellCrit:1|SpellPower:26	
21611	Burrower Bracers	37	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Armor:54|Intellect:10|SpellPower:32	Armor:54|Intellect:10|SpellPower:32	
55106	Bindings of Contained Magic	33.5	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Armor:58|Intellect:15|SpellCrit:1|SpellPower:18	Armor:58|Intellect:15|SpellCrit:1|SpellPower:18	
21464	Shackles of the Unscarred	27	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:48|Intellect:12|SpellPower:21|SpellPen:10	Armor:48|Intellect:12|SpellPower:21|SpellPen:10	
21496	Bracers of Qiraji Command	10.5	ok		aq20					3	Ruins of Ahn'Qiraj · Rajaxx	AQ20	Armor:44|Intellect:13|MP5:4	Armor:44|Intellect:13|MP5:4	
12626	Funeral Cuffs	9	ok		dungeon					3	Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:37|Intellect:14|Spirit:5	Armor:37|Intellect:14|Spirit:5	
13107	Magiskull Cuffs	8.5	ok		rare					3	World drop	Rare spawn	Armor:38|Stamina:7|Intellect:17	Armor:38|Stamina:7|Intellect:17	
13958	Wyrmthalak's Shackles	20.1	ok		dungeon					3	Scholomance · Kirtonos the Herald	Scholomance	Armor:37|Intellect:7|Spirit:14|Healing:11	Armor:37|Intellect:7|Spirit:14|Healing:11	
14629	Necropile Cuffs	8.3	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:38|Stamina:12|Intellect:11|Spirit:7	Armor:38|Stamina:12|Intellect:11|Spirit:7	
16683	Magister's Bindings	9.5	ok		dungeon					3	Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Armor:35|Stamina:4|Intellect:15|Spirit:5	Armor:35|Stamina:4|Intellect:15|Spirit:5	
16697	Devout Bracers	9	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:35|Stamina:7|Intellect:10|Spirit:10	Armor:35|Stamina:7|Intellect:10|Spirit:10	
16703	Dreadmist Bracers	7.8	ok		dungeon					3	Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Armor:35|Stamina:10|Intellect:10|Spirit:7	Armor:35|Stamina:10|Intellect:10|Spirit:7	
16714	Wildheart Bracers	7.5	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Strength:7|Intellect:15	Armor:71|Strength:7|Intellect:15	
18726	Magistrate's Cuffs	4	ok		dungeon					3	Stratholme · Magistrate Barthilas	Stratholme	Armor:73|Stamina:15|MP5:4	Armor:73|Stamina:15|MP5:4	
21708	Beetle Scaled Wristguards	6	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Armor:95|Stamina:14|Intellect:12|AP:18	Armor:95|Stamina:14|Intellect:12|AP:18	
22313	Ironweave Bracers	4	ok		dungeon					3	Lower Blackrock Spire · Halycon	LBRS	Armor:108|Stamina:14|Intellect:8	Armor:108|Stamina:14|Intellect:8	
22655	Glacial Wrists	12	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:53|Stamina:20|SpellPower:12	Armor:53|Stamina:20|SpellPower:12	
23091	Bracers of Undead Cleansing	3.5	ok		soon					3	Event · Scourge Invasion	Event	Armor:39|Stamina:6|Intellect:7	Armor:39|Stamina:6|Intellect:7	
33124	Warden's Bracers	7.8	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Armor:37|Stamina:12|Intellect:10|Spirit:7	Armor:37|Stamina:12|Intellect:10|Spirit:7	
33298	Cuffs of the Enlightened	57.8	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Armor:55|Stamina:6|Intellect:12|Spirit:12|Healing:44|MP5:3	Armor:55|Stamina:6|Intellect:12|Spirit:12|Healing:44|MP5:3	
33333	Furbolg Medicine Wristwraps	37.8	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:49|Stamina:9|Intellect:8|Spirit:12|Healing:29	Armor:49|Stamina:9|Intellect:8|Spirit:12|Healing:29	
33344	Moonblessed Bracers	23	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:92|Stamina:7|Intellect:12|Spirit:10|SpellCrit:1|SpellPower:5	Armor:92|Stamina:7|Intellect:12|Spirit:10|SpellCrit:1|SpellPower:5	
55036	Lorekeeper Cuffs	16	ok	A	rep					3	Reputation · Wildhammer Clan	Wildhammer Clan	Armor:34|Stamina:6|Intellect:8|SpellPower:12	Armor:34|Stamina:6|Intellect:8|SpellPower:12	
60423	Bracers of Lost Souls	12.5	ok		dungeon					3	Stormwind Vault · Damian	Stormwind Vault	Armor:79|Stamina:6|Intellect:9|SpellHit:1|SpellPower:8	Armor:79|Stamina:6|Intellect:9|SpellHit:1|SpellPower:8	
61357	Dreamhide Bracers	3	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:87|Strength:18|Agility:4|Stamina:6|Intellect:6	Armor:87|Strength:18|Agility:4|Stamina:6|Intellect:6	
83425	Bloody Gladiator's Wraps	17	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:82|Stamina:12|Intellect:10|SpellPower:12	Armor:82|Stamina:12|Intellect:10|SpellPower:12	
83532	Bracers of the Crescent Moon	6	ok		wbl					4	World boss · Ostarius	Ostarius	Armor:97|Stamina:10|Intellect:12|Nature:23|Arcane:23|SpellHit:1	Armor:97|Stamina:10|Intellect:12|Nature:23|Arcane:23|SpellHit:1	
22108	Moonheart Bracers	22.8	ok		dungeon					4	Stratholme	Stratholme	Armor:81|Stamina:8|Intellect:12|Spirit:7|SpellPower:14	Armor:81|Stamina:8|Intellect:12|Spirit:7|SpellPower:14	
22495	Dreamwalker Bracers	53	ok		naxx					4	Naxxramas	Naxx	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	
33364	Bracelet of the Oracle	16.5	ok		th					3	Timbermaw Hold	Timbermaw Hold	Armor:46|Stamina:11|Intellect:9|MP5:4|Haste:1	Armor:46|Stamina:11|Intellect:9|MP5:4|Haste:1	
47333	Cenarion Wristbands	28.5	ok		mc					4	Molten Core	MC	Armor:88|Stamina:10|Intellect:13|Spirit:15|SpellPower:16	Armor:88|Stamina:10|Intellect:13|Spirit:15|SpellPower:16	
47341	Cenarion Wristguards	6	ok		mc					4	Molten Core	MC	Armor:88|Strength:12|Agility:12|Stamina:11|Intellect:12	Armor:88|Strength:12|Agility:12|Stamina:11|Intellect:12	
47349	Stormrage Wristbands	42.7	ok		bwl					4	Blackwing Lair	BWL	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	
47375	Dreamwalker Wristbands	41	ok		naxx					4	Naxxramas	Naxx	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	
#R
#S	Gloves	1
47358	Stormrage Handguards	57.5	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:140|Intellect:19|Spirit:15|SpellPower:22|Healing:20	Armor:140|Intellect:19|Spirit:15|SpellPower:22|Healing:20	
65038	Corehound Gloves	55	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:131|Intellect:22|Healing:44	Armor:131|Intellect:22|Healing:44	
61186	Gloves of Unwinding Mystery	45	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:64|Intellect:14|Haste:2|SpellPower:22	Armor:64|Intellect:14|Haste:2|SpellPower:22	
12554	Hands of the Exalted Herald	44.3	ok		dungeon					3	Blackrock Depths · Princess	Blackrock Depths	Armor:52|Intellect:13|Spirit:12|Healing:33	Armor:52|Intellect:13|Spirit:12|Healing:33	
20618	Gloves of Delusional Power	42	ok		wbl					4	World boss · Taerar	Taerar	Armor:72|Stamina:14|Intellect:16|MP5:6|SpellPower:28	Armor:72|Stamina:14|Intellect:16|MP5:6|SpellPower:28	
18309	Gloves of Restoration	41.5	ok		dungeon					3	Dire Maul (East) · Alzzin	Dire Maul (East)	Armor:105|Stamina:10|Intellect:9|Healing:37	Armor:105|Stamina:10|Intellect:9|Healing:37	
61040	Gloves of the Unknown	37.8	ok		dungeon					3	Black Morass · Antnormi	Black Morass	Armor:59|Stamina:13|Spirit:12|Healing:33	Armor:59|Stamina:13|Spirit:12|Healing:33	
61298	Overgrown Gloves	37.6	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	Armor:60|Intellect:12|Spirit:14|Healing:26	Armor:60|Intellect:12|Spirit:14|Healing:26	
61363	Dreamthread Gloves	36.7	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:61|Intellect:7|Spirit:3|SpellPower:25|MP5:7	Armor:61|Intellect:7|Spirit:3|SpellPower:25|MP5:7	
18409	Mooncloth Gloves	35	ok		dungeon					3	Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:55|Intellect:18|Spirit:15|Healing:20	Armor:55|Intellect:18|Spirit:15|Healing:20	
61283	Darkgrasp Gloves	33.9	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:60|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:16	Armor:60|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:16	
16831	Cenarion Gloves	33	ok		mc					4	Molten Core · Shazzrah	MC	Armor:125|Intellect:18|Spirit:15|SpellPower:11|Healing:7	Armor:125|Intellect:18|Spirit:15|SpellPower:11|Healing:7	
14146	Gloves of Spell Mastery	33	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:60|Intellect:10|SpellCrit:2|SpellPower:12	Armor:60|Intellect:10|SpellCrit:2|SpellPower:12	
21178	Gloves of Earthen Power	31.5	check		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Armor:109|Intellect:9|SpellPower:27	Armor:109|Intellect:9|SpellPower:27	
60907	Windbinder Gloves	30	ok		rep					3	Reputation · Gelkis Clan	Gelkis Clan	Armor:41|SpellPower:30	Armor:41|SpellPower:30	
80515	Quel'dorei Magister's Gloves	29	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:57|Intellect:10|SpellPower:21|MP5:3	Armor:57|Intellect:10|SpellPower:21|MP5:3	
80615	Revantusk Mystic's Gloves	29	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:57|Intellect:10|SpellPower:21|MP5:3	Armor:57|Intellect:10|SpellPower:21|MP5:3	
13253	Hands of Power	28.4	ok		dungeon					3	Lower Blackrock Spire · Zigris	LBRS	Armor:53|Spirit:6|SpellPower:26	Armor:53|Spirit:6|SpellPower:26	
12547	Mar Alom's Grip	25.2	ok		dungeon					3	Blackrock Depths · Trash	Blackrock Depths	Armor:100|Spirit:8|Healing:22	Armor:100|Spirit:8|Healing:22	
13184	Fallbrush Handgrips	24.4	ok		dungeon					3	Lower Blackrock Spire · Crystal Fang	LBRS	Armor:107|Spirit:11|Healing:20	Armor:107|Spirit:11|Healing:20	
22256	Mana Shaping Handwraps	24.3	ok		dungeon					3	Blackrock Depths · The Vault	Blackrock Depths	Armor:51|Intellect:11|Spirit:7|SpellPower:16	Armor:51|Intellect:11|Spirit:7|SpellPower:16	
19390	Taut Dragonhide Gloves	24	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:142|Intellect:20|SpellCrit:1|MP5:6	Armor:142|Intellect:20|SpellCrit:1|MP5:6	
55285	Crite's Holy Hands	83.3	ok		kara40					4	Tower of Karazhan · Gnarlmoon	K40	Armor:83|Intellect:19|Spirit:22|Healing:59|MP5:6	Armor:83|Intellect:19|Spirit:22|Healing:59|MP5:6	
55098	Gloves of Nourishment	78.5	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Armor:158|Intellect:17|Healing:64|MP5:6	Armor:158|Intellect:17|Healing:64|MP5:6	
55354	Khadgar's Guidance	60	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:90|Intellect:22|SpellPower:33|SpellCrit:2	Armor:90|Intellect:22|SpellPower:33|SpellCrit:2	
21617	Wasphide Gauntlets	59.4	ok		aq40					4	Temple of Ahn'Qiraj · Huhuran	AQ40	Armor:143|Spirit:16|Healing:53	Armor:143|Spirit:16|Healing:53	
22493	Dreamwalker Handguards	59.4	ok		naxx					4	Naxxramas · Maexxna	Naxx	Armor:158|Spirit:16|Healing:53	Armor:158|Spirit:16|Healing:53	
55107	Gloves of Leyline Convergence	55.1	ok		kara40					4	Tower of Karazhan · Echo	K40	Armor:83|Intellect:15|Spirit:19|SpellPower:32|SpellCrit:1	Armor:83|Intellect:15|Spirit:19|SpellPower:32|SpellCrit:1	
21462	Gloves of Dark Wisdom	50	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:69|Intellect:20|Healing:35|MP5:5	Armor:69|Intellect:20|Healing:35|MP5:5	
21619	Gloves of the Messiah	44.5	ok		aq40					4	Temple of Ahn'Qiraj · Huhuran	AQ40	Armor:74|Intellect:17|Healing:26|MP5:10	Armor:74|Intellect:17|Healing:26|MP5:10	
33569	Corpsman's Dragonhide Gloves	32.7	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:122|Stamina:19|Intellect:15|Spirit:13|Healing:20	
10808	Gloves of the Atal'ai Prophet	8	ok		dungeon					3	Sunken Temple · Jammal'an the Prophet	Sunken Temple	Armor:49|Strength:5|Stamina:6|Spirit:20	Armor:49|Strength:5|Stamina:6|Spirit:20	
13181	Demonskin Gloves	11.3	ok		dungeon					3	Lower Blackrock Spire · Burning Felguard	LBRS	Armor:51|Stamina:9|Intellect:9|Spirit:17	Armor:51|Stamina:9|Intellect:9|Spirit:17	
16684	Magister's Gloves	12.6	ok		dungeon					3	Scholomance · Doctor Theolen Krastinov	Scholomance	Armor:52|Stamina:9|Intellect:14|Spirit:14	Armor:52|Stamina:9|Intellect:14|Spirit:14	
16692	Devout Gloves	11.8	ok		dungeon					3	Stratholme · Archivist Galford	Stratholme	Armor:52|Stamina:9|Intellect:10|Spirit:17	Armor:52|Stamina:9|Intellect:10|Spirit:17	
16705	Dreadmist Wraps	10.1	ok		dungeon					3	Scholomance · Lorekeeper Polkelt	Scholomance	Armor:52|Stamina:13|Intellect:9|Spirit:14	Armor:52|Stamina:13|Intellect:9|Spirit:14	
16712	Shadowcraft Gloves	4	ok		dungeon					3	Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:105|Strength:9|Agility:14|Stamina:9|Spirit:10	Armor:105|Strength:9|Agility:14|Stamina:9|Spirit:10	
16717	Wildheart Gloves	12.9	ok		dungeon					3	Stratholme · The Unforgiven	Stratholme	Armor:105|Intellect:9|Spirit:21	Armor:105|Intellect:9|Spirit:21	
16899	Stormrage Gloves	57.5	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:140|Stamina:13|Intellect:19|Spirit:15|SpellPower:22|Healing:20	Armor:140|Stamina:13|Intellect:19|Spirit:15|SpellPower:22|Healing:20	
16979	Flarecore Gloves	16	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:61|Stamina:10|SpellPower:16	Armor:61|Stamina:10|SpellPower:16	
18387	Brightspark Gloves	15.5	ok		dungeon					3	Dire Maul (West) · Tsu'zee	Dire Maul (West)	Armor:53|Stamina:9|Intellect:15|SpellCrit:1	Armor:53|Stamina:9|Intellect:15|SpellCrit:1	
18408	Inferno Gloves	4.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:55|Intellect:9	Armor:55|Intellect:9	
18693	Shivery Handwraps	9.6	ok		dungeon					3	Scholomance · Ras Frostwhisper	Scholomance	Armor:55|Stamina:12|Intellect:12|Spirit:9	Armor:55|Stamina:12|Intellect:12|Spirit:9	
18730	Shadowy Laced Handwraps	12.5	ok		dungeon					3	Stratholme · Baroness Anastari	Stratholme	Armor:53|Intellect:15|MP5:5	Armor:53|Intellect:15|MP5:5	
18808	Gloves of the Hypnotic Flame	12.7	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:68|Stamina:18|Intellect:19|Spirit:8|SpellHit:2	Armor:68|Stamina:18|Intellect:19|Spirit:8|SpellHit:2	
19369	Gloves of Rapid Evolution	22.8	ok		bwl					4	Blackwing Lair · Razorgore the Untamed	BWL	Armor:70|Stamina:12|Intellect:20|Spirit:32|CastRegen:10	Armor:70|Stamina:12|Intellect:20|Spirit:32|CastRegen:10	
19407	Ebony Flame Gloves	8	ok		bwl					4	Blackwing Lair · Ebonroc	BWL	Armor:72|Stamina:17|Intellect:16	Armor:72|Stamina:17|Intellect:16	
19929	Bloodtinged Gloves	28	ok		zg					3	Zul'Gurub · Jin'do the Hexxer	ZG	Armor:62|Stamina:10|Intellect:10|Spirit:10|SpellPower:19|SpellHit:1	Armor:62|Stamina:10|Intellect:10|Spirit:10|SpellPower:19|SpellHit:1	
21458	Gauntlets of New Life	40	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian the Unscarred	AQ20	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	Armor:134|Strength:11|Stamina:19|Intellect:20|Healing:26|MP5:4	
21469	Gauntlets of Southwind	31.5	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:126|Stamina:11|Intellect:13|SpellPower:25	Armor:126|Stamina:11|Intellect:13|SpellPower:25	
21585	Dark Storm Gauntlets	44.5	ok		aq40					4	Temple of Ahn'Qiraj · C'Thun	AQ40	Armor:83|Stamina:19|Intellect:15|SpellPower:37|SpellHit:1	Armor:83|Stamina:19|Intellect:15|SpellPower:37|SpellHit:1	
21689	Gloves of Ebru	42.5	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:139|Stamina:15|Intellect:15|SpellPower:27|SpellCrit:1	Armor:139|Stamina:15|Intellect:15|SpellPower:27|SpellCrit:1	
21888	Gloves of the Immortal	8	ok		aq40					4	Temple of Ahn'Qiraj · Trash Mobs-Temple of Ahn'Qiraj	AQ40	Armor:188|Stamina:28|Intellect:16	Armor:188|Stamina:28|Intellect:16	
22304	Ironweave Gloves	5.5	ok		dungeon					3	Dire Maul (East) · Isalien	Dire Maul (East)	Armor:144|Stamina:17|Intellect:11	Armor:144|Stamina:17|Intellect:11	
22654	Glacial Gloves	15	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:76|Stamina:22|SpellPower:15	Armor:76|Stamina:22|SpellPower:15	
23084	Gloves of Undead Cleansing	5	ok		soon					3	Event · Scourge Invasion	Event	Armor:56|Stamina:10|Intellect:10	Armor:56|Stamina:10|Intellect:10	
23128	The Shadow's Grasp	7	ok		dungeon					3	Dire Maul (West) · Revanchion	Dire Maul (West)	Armor:55|Stamina:14|Intellect:14	Armor:55|Stamina:14|Intellect:14	
33127	Wraps of the Spirit Guide	18.2	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Armor:57|Stamina:14|Spirit:13|SpellPower:13|SpellHit:1	Armor:57|Stamina:14|Spirit:13|SpellPower:13|SpellHit:1	
33240	Furbolg Medicine Handwraps	45.4	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:66|Stamina:14|Intellect:8|Spirit:16|Healing:35|CastRegen:2	Armor:66|Stamina:14|Intellect:8|Spirit:16|Healing:35|CastRegen:2	
33272	Earth Warder's Grasp	38.5	ok		th					3	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Armor:66|Intellect:17|SpellPower:26|MP5:4	Armor:66|Intellect:17|SpellPower:26|MP5:4	
33303	Gloves of Sudden Betrayal	31	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Armor:79|Stamina:23|Intellect:18|SpellCrit:1|SpellHit:1|SpellPower:14	Armor:79|Stamina:23|Intellect:18|SpellCrit:1|SpellHit:1|SpellPower:14	
33367	Hydracoil Gauntlets	12	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:106|Spirit:10|Nature:27|SpellCrit:1	Armor:106|Spirit:10|Nature:27|SpellCrit:1	
42192	Witherhide Gloves	35.2	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:124|Intellect:12|Spirit:13|SpellPower:24	Armor:124|Intellect:12|Spirit:13|SpellPower:24	
51023	Vilebranch Grips	1.6	ok		rare					3	Rare spawn · Jal'akar	Rare spawn	Armor:109|Strength:8|Agility:6|Spirit:4|AP:20	Armor:109|Strength:8|Agility:6|Spirit:4|AP:20	
55050	Essence Infused Leather Gloves	22	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:113|Stamina:12|Intellect:8|SpellPower:18|SpellHit:1	Armor:113|Stamina:12|Intellect:8|SpellPower:18|SpellHit:1	
58229	Hierophant Gloves	36.2	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Armor:56|Stamina:13|Spirit:13|Healing:31	Armor:56|Stamina:13|Spirit:13|Healing:31	
60424	Grellskin Gloves	7.4	ok		dungeon					3	Stormwind Vault · Tham'Grarr	Stormwind Vault	Armor:57|Intellect:10|Spirit:6	Armor:57|Intellect:10|Spirit:6	
81378	Eveningstar Gloves	1.5	ok		rare					3	Rare spawn · Mallon The Moontouched	Rare spawn	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	Armor:109|Agility:8|Stamina:6|Intellect:3|AP:10	
83421	Bloody Gladiator's Handwraps	21.5	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:98|Stamina:15|Intellect:9|SpellPower:17	Armor:98|Stamina:15|Intellect:9|SpellPower:17	
22110	Moonheart Gloves	23.9	ok		dungeon					4	Stratholme	Stratholme	Armor:107|Stamina:12|Intellect:15|Spirit:11|SpellHit:1|SpellPower:12	Armor:107|Stamina:12|Intellect:15|Spirit:11|SpellHit:1|SpellPower:12	
33383	Grasp of the Stag	43.8	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:72|Stamina:17|Intellect:20|Spirit:12|SpellPower:21|SpellCrit:1	Armor:72|Stamina:17|Intellect:20|Spirit:12|SpellPower:21|SpellCrit:1	
33677	Grasp of the Deer	52.4	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:72|Stamina:17|Intellect:16|Spirit:16|Healing:22|Haste:2	Armor:72|Stamina:17|Intellect:16|Spirit:16|Healing:22|Haste:2	
47334	Cenarion Handwraps	37.1	ok		mc					4	Molten Core	MC	Armor:125|Stamina:11|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:15	Armor:125|Stamina:11|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:15	
47350	Stormrage Handwraps	41.4	ok		bwl					4	Blackwing Lair	BWL	Armor:140|Stamina:15|Intellect:16|Spirit:6|SpellPower:23|SpellCrit:1	Armor:140|Stamina:15|Intellect:16|Spirit:6|SpellPower:23|SpellCrit:1	
47376	Dreamwalker Handwraps	59.5	ok		naxx					4	Naxxramas	Naxx	Armor:158|Stamina:14|Intellect:19|Spirit:15|SpellPower:28|Haste:2	Armor:158|Stamina:14|Intellect:19|Spirit:15|SpellPower:28|Haste:2	
#R
#S	Waist	1
19162	Corehound Belt	70	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:118|Intellect:16|Healing:62	Armor:118|Intellect:16|Healing:62	
83531	Clutch of Mending Winds	69	ok		wbl					4	World boss · Ostarius	Ostarius	Armor:125|Intellect:20|Spirit:10|Healing:55	Armor:125|Intellect:20|Spirit:10|Healing:55	
61254	Reedmesh Belt	48.9	ok		kara10					3	Lower Karazhan Halls · Trash	K10	Armor:53|Intellect:9|Spirit:11|Healing:40	Armor:53|Intellect:9|Spirit:11|Healing:40	
16903	Stormrage Belt	46.5	ok		bwl					4	Blackwing Lair · Vaelastrasz	BWL	Armor:126|Intellect:23|Spirit:10|MP5:4|SpellPower:14|Healing:13	Armor:126|Intellect:23|Spirit:10|MP5:4|SpellPower:14|Healing:13	
19400	Firemaw's Clutch	46	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:64|Intellect:12|SpellPower:35|MP5:5	Armor:64|Intellect:12|SpellPower:35|MP5:5	
18391	Eyestalk Cord	42.5	ok		dungeon					3	Dire Maul (West) · Immolthar	Dire Maul (West)	Armor:98|Intellect:15|Healing:35	Armor:98|Intellect:15|Healing:35	
18327	Whipvine Cord	41.5	ok		dungeon					3	Dire Maul (East) · Alzzin	Dire Maul (East)	Armor:47|Intellect:9|MP5:6|Healing:31	Armor:47|Intellect:9|MP5:6|Healing:31	
19136	Mana Igniting Cord	41	ok		mc					4	Molten Core · Magmadar	MC	Armor:61|Intellect:16|SpellPower:25|SpellCrit:1	Armor:61|Intellect:16|SpellPower:25|SpellCrit:1	
60909	Dustguider Sash	35.5	ok		rep					3	Reputation · Magram Clan	Magram Clan	Armor:48|Intellect:9|Healing:26|MP5:5	Armor:48|Intellect:9|Healing:26|MP5:5	
16828	Cenarion Belt	35	ok		mc					4	Molten Core · Trash	MC	Armor:113|Intellect:22|Spirit:10|MP5:4|SpellPower:9|Healing:7	Armor:113|Intellect:22|Spirit:10|MP5:4|SpellPower:9|Healing:7	
61048	Girdle of Distant Stars	33.4	ok		dungeon					3	Black Morass · Chronar	Black Morass	Armor:104|Intellect:10|Spirit:11|SpellPower:16|SpellCrit:1	Armor:104|Intellect:10|Spirit:11|SpellPower:16|SpellCrit:1	
22716	Belt of Untapped Power	32.5	ok		zg					3	Zul'Gurub · Shared	ZG	Armor:54|Intellect:7|SpellPower:29	Armor:54|Intellect:7|SpellPower:29	
18405	Belt of the Archmage	32.5	ok		dungeon					4	Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:54|Intellect:25|SpellCrit:1|SpellPower:12	Armor:54|Intellect:25|SpellCrit:1|SpellPower:12	
19134	Flayed Doomguard Belt	31	ok		world					4	World boss · Kazzak	Kazzak	Armor:115|Intellect:18|SpellCrit:1|SpellPower:14	Armor:115|Intellect:18|SpellCrit:1|SpellPower:14	
80514	Quel'dorei Magister's Belt	31	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:52|Intellect:16|SpellPower:18|MP5:5	Armor:52|Intellect:16|SpellPower:18|MP5:5	
80614	Revantusk Mystic's Belt	31	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:52|Intellect:16|SpellPower:18|MP5:5	Armor:52|Intellect:16|SpellPower:18|MP5:5	
19839	Zandalar Haruspex's Belt	30.3	ok		zg					4	Zul'Gurub · Jeklik	ZG	Armor:165|Intellect:21|Spirit:12|Healing:15	Armor:165|Intellect:21|Spirit:12|Healing:15	
20046	Highlander's Lizardhide Girdle	29	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	
20171	Defiler's Lizardhide Girdle	29	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	
60386	Sash of the Northrend Expedition	27.5	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Armor:54|Intellect:19|Healing:18	Armor:54|Intellect:19|Healing:18	
61288	Nightwoven Belt	27	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	Armor:54|Intellect:10|Spirit:10|SpellHit:1|SpellPower:18	Armor:54|Intellect:10|Spirit:10|SpellHit:1|SpellPower:18	
19094	Stormpike Cloth Girdle	23	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:48|Intellect:10|SpellPower:18	Armor:48|Intellect:10|SpellPower:18	
21582	Grasp of the Old God	75.5	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:75|Intellect:19|Healing:59|MP5:7	Armor:75|Intellect:19|Healing:59|MP5:7	
47386	Dreamwalker Girdle	71.7	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	
21609	Regenerating Belt of Vek'nilash	69.2	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:133|Intellect:18|Spirit:13|Healing:55	Armor:133|Intellect:18|Spirit:13|Healing:55	
55355	Memory of the Last Guardian	59.7	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:82|Intellect:7|Spirit:13|SpellHit:1|SpellPower:51	Armor:82|Intellect:7|Spirit:13|SpellHit:1|SpellPower:51	
22730	Eyestalk Waist Cord	53.5	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:75|Intellect:9|SpellCrit:1|SpellPower:41	Armor:75|Intellect:9|SpellCrit:1|SpellPower:41	
55284	Dragunovi's Sash of Domination	39	ok		kara40					4	Tower of Karazhan · Trash	K40	Armor:70|Intellect:14|Spirit:15|SpellHit:2|SpellPower:26	Armor:70|Intellect:14|Spirit:15|SpellHit:2|SpellPower:26	
21500	Belt of the Inquisition	35.5	ok		aq20					3	Ruins of Ahn'Qiraj · Kurinnaxx	AQ20	Armor:56|Intellect:15|Healing:24|MP5:4	Armor:56|Intellect:15|Healing:24|MP5:4	
21494	Southwind's Grasp	30.5	ok		aq20					3	Ruins of Ahn'Qiraj · Rajaxx	AQ20	Armor:110|Intellect:13|SpellPower:16|SpellCrit:1	Armor:110|Intellect:13|SpellPower:16|SpellCrit:1	
14553	Sash of Mercy	57	ok		rare						World drop	Rare spawn	Armor:105|Spirit:10|Healing:53	Armor:105|Spirit:10|Healing:53	
11807	Sash of the Burning Heart	9	ok		dungeon					3	Blackrock Depths · Bael'Gar	Blackrock Depths	Armor:46|Stamina:10|Intellect:10|Spirit:10	Armor:46|Stamina:10|Intellect:10|Spirit:10	
12589	Dustfeather Sash	18	ok		dungeon					3	Upper Blackrock Spire · Solakar Flamewreath	UBRS	Armor:49|Stamina:10|Intellect:18|SpellPower:9	Armor:49|Stamina:10|Intellect:18|SpellPower:9	
12606	Crystallized Girdle	20.9	ok		dungeon					3	Upper Blackrock Spire · Solakar Flamewreath	UBRS	Armor:97|Stamina:6|Intellect:19|Spirit:6|SpellPower:9	Armor:97|Stamina:6|Intellect:19|Spirit:6|SpellPower:9	
13403	Grimgore Noose	12.5	ok		dungeon					3	Stratholme · Timmy the Cruel	Stratholme	Armor:47|Stamina:9|Intellect:17|Spirit:10	Armor:47|Stamina:9|Intellect:17|Spirit:10	
13956	Clutch of Andros	9.5	ok		dungeon					3	Scholomance · Kirtonos the Herald	Scholomance	Armor:49|Stamina:9|Intellect:19|SpellHit:1	Armor:49|Stamina:9|Intellect:19|SpellHit:1	
16685	Magister's Belt	12.9	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:46|Stamina:6|Intellect:21|Spirit:6	Armor:46|Stamina:6|Intellect:21|Spirit:6	
16696	Devout Belt	13.6	ok		dungeon					3	Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Armor:46|Stamina:4|Intellect:20|Spirit:9	Armor:46|Stamina:4|Intellect:20|Spirit:9	
16702	Dreadmist Belt	12.1	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:46|Stamina:10|Intellect:17|Spirit:9	Armor:46|Stamina:10|Intellect:17|Spirit:9	
16713	Shadowcraft Belt	3.6	ok		dungeon					3	Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Armor:93|Strength:9|Agility:14|Stamina:10|Spirit:9	Armor:93|Strength:9|Agility:14|Stamina:10|Spirit:9	
16716	Wildheart Belt	12.5	ok		dungeon					3	Lower Blackrock Spire · Trash Mobs-Lower Blackrock Spire	LBRS	Armor:93|Stamina:9|Intellect:17|Spirit:10	Armor:93|Stamina:9|Intellect:17|Spirit:10	
18504	Girdle of Insight	12.5	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:98|Stamina:9|Intellect:17|MP5:4	Armor:98|Stamina:9|Intellect:17|MP5:4	
18740	Thuzadin Sash	21.4	ok		dungeon					3	Stratholme · Nerub'enkan	Stratholme	Armor:49|Stamina:11|Intellect:12|Spirit:11|SpellPower:11	Armor:49|Stamina:11|Intellect:12|Spirit:11|SpellPower:11	
19047	Wisdom of the Timbermaw	14.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:46|Intellect:17|MP5:6	Armor:46|Intellect:17|MP5:6	
19090	Frostwolf Cloth Belt	23	ok	H	pvp					3	PvP · Battleground reputation	Honor	Armor:48|Stamina:11|Intellect:10|SpellPower:18	Armor:48|Stamina:11|Intellect:10|SpellPower:18	
19388	Angelista's Grasp	21	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:66|Stamina:17|Intellect:20|SpellPower:11|SpellHit:2	Armor:66|Stamina:17|Intellect:20|SpellPower:11|SpellHit:2	
20539	Runed Stygian Belt	3	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:50|Stamina:10|MP5:3	Armor:50|Stamina:10|MP5:3	
20625	Belt of the Dark Bog	22	ok		wbl					4	World boss · Lethon	Lethon	Armor:65|Stamina:16|Intellect:8|SpellPower:18	Armor:65|Stamina:16|Intellect:8|SpellPower:18	
22306	Ironweave Belt	5.5	ok		dungeon					3	Lower Blackrock Spire · Mor Grayhoof	LBRS	Armor:139|Stamina:17|Intellect:11	Armor:139|Stamina:17|Intellect:11	
23126	Waistband of Balzaphon	7	ok		dungeon					3	Stratholme · Balzaphon	Stratholme	Armor:48|Stamina:13|Intellect:14	Armor:48|Stamina:13|Intellect:14	
33245	Tealeaf Waistwrap	49	ok		th					3	Timbermaw Hold · Rotgrowl	Timbermaw Hold	Armor:119|Stamina:8|Intellect:12|Spirit:15|Healing:37|CastRegen:3	Armor:119|Stamina:8|Intellect:12|Spirit:15|Healing:37|CastRegen:3	
33290	Igniter's Scorchcloth	16	ok		th					3	Timbermaw Hold · Trioch the Devourer	Timbermaw Hold	Armor:61|Stamina:11|Intellect:16|Haste:1	Armor:61|Stamina:11|Intellect:16|Haste:1	
33315	Girdle of Withered Spirits	86.5	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:136|Stamina:12|Intellect:15|SpellCrit:2|Healing:57|MP5:6	Armor:136|Stamina:12|Intellect:15|SpellCrit:2|Healing:57|MP5:6	
42194	Deeproot Sash	41	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:56|Stamina:6|Intellect:16|Haste:1|SpellPower:25	Armor:56|Stamina:6|Intellect:16|Haste:1|SpellPower:25	
51784	Belt of Archaic Power	8	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:57|Stamina:10|Intellect:16|Arcane:29	Armor:57|Stamina:10|Intellect:16|Arcane:29	
58218	Sootsoaked Sash	8.5	ok		rep					3	Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:46|Stamina:10|Intellect:17	Armor:46|Stamina:10|Intellect:17	
61359	Dreamhide Belt	11.5	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:108|Strength:19|Agility:15|Stamina:14|Intellect:7|Haste:1	Armor:108|Strength:19|Agility:15|Stamina:14|Intellect:7|Haste:1	
61568	Overcharged Belt	22	ok		dungeon					3	The Black Morass · Trash Mobs-The Black Morass	The Black Morass	Armor:50|Intellect:16|Spirit:15|Arcane:13|SpellCrit:1	Armor:50|Intellect:16|Spirit:15|Arcane:13|SpellCrit:1	
81017	Girdle of Fading Hope	4	ok		dungeon					3	Stratholme · Malor the Zealous	Stratholme	Armor:49|Stamina:14|MP5:4	Armor:49|Stamina:14|MP5:4	
83420	Bloody Gladiator's Sash	19.5	ok		pvp					3	PvP · Blood Ring	Honor	Armor:95|Stamina:19|Intellect:11|SpellPower:14	Armor:95|Stamina:19|Intellect:11|SpellPower:14	
18809	Sash of Whispered Secrets	0	ok		mc					4	Molten Core	MC	Armor:61|Stamina:20	Armor:61|Stamina:20	
22106	Moonheart Belt	24.4	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:97|Stamina:12|Intellect:14|Spirit:11|SpellHit:1|SpellPower:13	Armor:97|Stamina:12|Intellect:14|Spirit:11|SpellHit:1|SpellPower:13	
22494	Dreamwalker Belt	71.7	ok		naxx					4	Naxxramas	Naxx	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	
47335	Cenarion Sash	27	ok		mc					4	Molten Core	MC	Armor:113|Stamina:13|Intellect:18|Spirit:10|SpellHit:1|SpellPower:14	Armor:113|Stamina:13|Intellect:18|Spirit:10|SpellHit:1|SpellPower:14	
47343	Cenarion Girdle	6.5	ok		mc					4	Molten Core	MC	Armor:113|Strength:13|Agility:14|Stamina:12|Intellect:13|Crit:1	Armor:113|Strength:13|Agility:14|Stamina:12|Intellect:13|Crit:1	
47351	Stormrage Sash	36.7	ok		bwl					4	Blackwing Lair	BWL	Armor:126|Stamina:16|Intellect:19|Spirit:13|SpellPower:22|SpellHit:1	Armor:126|Stamina:16|Intellect:19|Spirit:13|SpellPower:22|SpellHit:1	
47377	Dreamwalker Sash	44	ok		naxx					4	Naxxramas	Naxx	Armor:142|Stamina:12|Intellect:16|SpellPower:36|SpellHit:1	Armor:142|Stamina:12|Intellect:16|SpellPower:36|SpellHit:1	
#R
#S	Legs	1
19385	Empowered Leggings	100.6	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:103|Intellect:12|Spirit:24|Healing:77|SpellCrit:1	Armor:103|Intellect:12|Spirit:24|Healing:77|SpellCrit:1	
61256	Leggings of the Misty Marsh	78.8	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Armor:94|Intellect:14|Spirit:22|Healing:55|Haste:1	Armor:94|Intellect:14|Spirit:22|Healing:55|Haste:1	
16901	Stormrage Legguards	73.4	ok		mc					4	Molten Core · Ragnaros	MC	Armor:197|Intellect:26|Spirit:16|MP5:6|SpellPower:26|Healing:22	Armor:197|Intellect:26|Spirit:16|MP5:6|SpellPower:26|Healing:22	
18875	Salamander Scale Pants	67	ok		mc					4	Molten Core · Lucifron	MC	Armor:171|Intellect:14|Healing:51|MP5:9	Armor:171|Intellect:14|Healing:51|MP5:9	
18386	Padre's Trousers	58	ok		dungeon					3	Dire Maul (West) · Illyanna Ravenoak	Dire Maul (West)	Armor:76|Intellect:20|MP5:6|Healing:42	Armor:76|Intellect:20|MP5:6|Healing:42	
22752	Sentinel's Silk Leggings	54	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	
22747	Outrider's Silk Leggings	54	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	
16835	Cenarion Leggings	52.5	ok		mc					4	Molten Core · Magmadar	MC	Armor:175|Intellect:19|Spirit:20|SpellCrit:1|MP5:4|SpellPower:12|Healing:11	Armor:175|Intellect:19|Spirit:20|SpellCrit:1|MP5:4|SpellPower:12|Healing:11	
22750	Sentinel's Lizardhide Pants	52	ok		pvp					4	Warsong Gulch	Honor	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	
22741	Outrider's Lizardhide Pants	52	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	
61361	Dreamthread Kilt	52	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:84|Intellect:28|SpellCrit:1|SpellPower:22|MP5:8	Armor:84|Intellect:28|SpellCrit:1|SpellPower:22|MP5:8	
18682	Ghoul Skin Leggings	51.2	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:150|Stamina:20|Intellect:8|Spirit:8|Healing:44	Armor:150|Stamina:20|Intellect:8|Spirit:8|Healing:44	
11841	Senior Designer's Pantaloons	47.2	ok		dungeon					3	Blackrock Depths · Fineous Darkvire	Blackrock Depths	Armor:69|Spirit:18|Healing:40	Armor:69|Spirit:18|Healing:40	
19899	Ritualistic Legguards	45	ok		zg					3	Zul'Gurub · Thekal	ZG	Armor:84|Spirit:20|Healing:37	Armor:84|Spirit:20|Healing:37	
14137	Mooncloth Leggings	43.4	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:72|Spirit:21|Healing:35	Armor:72|Spirit:21|Healing:35	
80516	Quel'dorei Magister's Leggings	43	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:80|Intellect:18|SpellPower:29|MP5:5	Armor:80|Intellect:18|SpellPower:29|MP5:5	
80616	Revantusk Mystic's Leggings	43	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:80|Intellect:18|SpellPower:29|MP5:5	Armor:80|Intellect:18|SpellPower:29|MP5:5	
19165	Flarecore Leggings	43	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:94|Stamina:21|SpellPower:43	Armor:94|Stamina:21|SpellPower:43	
19877	Animist's Leggings	42.2	ok		zg					3	Zul'Gurub · Mandokir	ZG	Armor:240|Spirit:18|Healing:35	Armor:240|Spirit:18|Healing:35	
61285	Duskwrapped Leggings	41.1	ok		kara10					3	Lower Karazhan Halls · Clawlord Howlfang	K10	Armor:83|Intellect:9|Spirit:9|SpellHit:1|SpellPower:33	Armor:83|Intellect:9|Spirit:9|SpellHit:1|SpellPower:33	
51025	Vilebranch Seer's Dress	41	ok		rare					3	Rare spawn · Jal'akar	Rare spawn	Armor:68|Intellect:12|Spirit:5|Healing:33	Armor:68|Intellect:12|Spirit:5|Healing:33	
19895	Bloodtinged Kilt	38	ok		zg					3	Zul'Gurub · Mandokir	ZG	Armor:87|Intellect:20|SpellPower:28	Armor:87|Intellect:20|SpellPower:28	
55085	Magispark Leggings	97.5	ok		kara40					4	Tower of Karazhan · Incantagos	K40	Armor:116|Intellect:29|SpellCrit:2|SpellPower:67	Armor:116|Intellect:29|SpellCrit:2|SpellPower:67	
22489	Dreamwalker Legguards	82	ok		naxx					4	Naxxramas · Loatheb	Naxx	Armor:221|Spirit:20|Healing:66|MP5:8	Armor:221|Spirit:20|Healing:66|MP5:8	
23070	Leggings of Polarity	67	ok		naxx					4	Naxxramas · Thaddius	Naxx	Armor:112|Stamina:20|Intellect:14|SpellPower:44|SpellCrit:2	Armor:112|Stamina:20|Intellect:14|SpellPower:44|SpellCrit:2	
21356	Genesis Trousers	61.4	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Armor:207|Intellect:22|Spirit:16|SpellCrit:1|SpellHit:1|SpellPower:36	Armor:207|Intellect:22|Spirit:16|SpellCrit:1|SpellHit:1|SpellPower:36	
21461	Leggings of the Black Blizzard	60.2	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:97|Intellect:16|Spirit:8|SpellPower:41|SpellCrit:1	Armor:97|Intellect:16|Spirit:8|SpellPower:41|SpellCrit:1	
21698	Leggings of Immersion	51	ok		aq40					4	Temple of Ahn'Qiraj · Skeram	AQ40	Armor:190|Intellect:22|SpellHit:1|SpellPower:40	Armor:190|Intellect:22|SpellHit:1|SpellPower:40	
21676	Leggings of the Festering Swarm	11.5	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:101|Intellect:23	Armor:101|Intellect:23	
33570	Corpsman's Dragonhide Leggings	42.8	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:170|Stamina:22|Intellect:20|Spirit:17|Healing:26	
9402	Earthborn Kilt	16.4	ok		rare					3	World drop	Rare spawn	Armor:148|Intellect:12|Spirit:26|CastRegen:5	Armor:148|Intellect:12|Spirit:26|CastRegen:5	
10807	Kilt of the Atal'ai Prophet	16.2	ok		dungeon					3	Sunken Temple · Jammal'an the Prophet	Sunken Temple	Armor:69|Strength:4|Stamina:9|Intellect:18|Spirit:18	Armor:69|Strength:4|Stamina:9|Intellect:18|Spirit:18	
11823	Luminary Kilt	35.2	ok		dungeon					3	Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:147|Stamina:8|Intellect:20|Spirit:8|SpellPower:22	Armor:147|Stamina:8|Intellect:20|Spirit:8|SpellPower:22	
11929	Haunting Specter Leggings	17.2	ok		dungeon					3	Blackrock Depths · Summoner's Tomb	Blackrock Depths	Armor:71|Intellect:12|Spirit:28	Armor:71|Intellect:12|Spirit:28	
12965	Spiritshroud Leggings	33.4	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:78|Stamina:13|Intellect:16|Spirit:16|SpellPower:19	Armor:78|Stamina:13|Intellect:16|Spirit:16|SpellPower:19	
13169	Tressermane Leggings	32	ok		dungeon					3	Lower Blackrock Spire · Highlord Omokk	LBRS	Armor:148|Stamina:12|Intellect:14|Spirit:15|SpellPower:19	Armor:148|Stamina:12|Intellect:14|Spirit:15|SpellPower:19	
13170	Skyshroud Leggings	38	ok		dungeon					3	Lower Blackrock Spire · Highlord Omokk	LBRS	Armor:75|Stamina:8|Intellect:8|SpellPower:34	Armor:75|Stamina:8|Intellect:8|SpellPower:34	
13206	Wolfshear Leggings	36	ok		dungeon					3	Lower Blackrock Spire · Gizrul the Slavener	LBRS	Armor:76|Stamina:5|Spirit:25|Healing:26	Armor:76|Stamina:5|Spirit:25|Healing:26	
13389	The Postmaster's Trousers	18	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:76|Stamina:12|Intellect:20|Spirit:20	Armor:76|Stamina:12|Intellect:20|Spirit:20	
14545	Ghostloom Leggings	20.2	ok		dungeon					3	Scholomance · Jandice Barov	Scholomance	Armor:152|Stamina:10|Intellect:18|Spirit:13|MP5:6	Armor:152|Stamina:10|Intellect:18|Spirit:13|MP5:6	
14577	Skullsmoke Pants	10	ok		dungeon					3	Scholomance · Vectus	Scholomance	Armor:76|Stamina:20|Intellect:20	Armor:76|Stamina:20|Intellect:20	
14632	Necropile Leggings	13.8	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:76|Stamina:21|Intellect:18|Spirit:12	Armor:76|Stamina:21|Intellect:18|Spirit:12	
15060	Living Leggings	36	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:142|Stamina:8|Spirit:25|Healing:26	Armor:142|Stamina:8|Spirit:25|Healing:26	
16687	Magister's Leggings	18.4	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:76|Stamina:12|Intellect:20|Spirit:21	Armor:76|Stamina:12|Intellect:20|Spirit:21	
16694	Devout Skirt	16.7	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:76|Stamina:12|Intellect:15|Spirit:23	Armor:76|Stamina:12|Intellect:15|Spirit:23	
16699	Dreadmist Leggings	15.4	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:76|Stamina:15|Intellect:14|Spirit:21	Armor:76|Stamina:15|Intellect:14|Spirit:21	
16719	Wildheart Kilt	12.6	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14	
18390	Tanglemoss Leggings	23.2	ok		dungeon					3	Dire Maul (West) · Tendris Warpwood	Dire Maul (West)	Armor:150|Stamina:12|Intellect:20|Spirit:13|SpellCrit:1	Armor:150|Stamina:12|Intellect:20|Spirit:13|SpellCrit:1	
18545	Leggings of Arcane Supremacy	17.6	ok		world					4	World boss · Azuregos	Azuregos	Armor:93|Stamina:14|Intellect:24|Spirit:14|Arcane:36	Armor:93|Stamina:14|Intellect:24|Spirit:14|Arcane:36	
18745	Sacred Cloth Leggings	28.3	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Stamina:12|Intellect:19|Spirit:12|SpellPower:14	Armor:71|Stamina:12|Intellect:19|Spirit:12|SpellPower:14	
18872	Manastorm Leggings	21	ok		mc					4	Molten Core · Incindis	MC	Armor:85|Stamina:19|Intellect:14|MP5:14	Armor:85|Stamina:19|Intellect:14|MP5:14	
19683	Bloodvine Leggings	33.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:80|Stamina:10|Intellect:15|SpellHit:1|SpellPower:26	Armor:80|Stamina:10|Intellect:15|SpellHit:1|SpellPower:26	
20538	Runed Stygian Leggings	6	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:78|Stamina:13|MP5:6	Armor:78|Stamina:13|MP5:6	
22271	Leggings of Frenzied Magic	28.5	ok		dungeon					3	Blackrock Depths · Gorosh the Dervish	Blackrock Depths	Armor:142|Stamina:15|Intellect:15|SpellPower:16|MP5:5	Armor:142|Stamina:15|Intellect:15|SpellPower:16|MP5:5	
22303	Ironweave Pants	7.5	ok		dungeon					3	Scholomance · Kormok	Scholomance	Armor:207|Stamina:24|Intellect:15	Armor:207|Stamina:24|Intellect:15	
22342	Leggings of Torment	8	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Armor:78|Stamina:16|Intellect:16	Armor:78|Stamina:16|Intellect:16	
33255	Leggings of Pulsating Pustules	62.8	ok		th					4	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:101|Stamina:15|Intellect:14|Spirit:12|Haste:1|SpellPower:43	Armor:101|Stamina:15|Intellect:14|Spirit:12|Haste:1|SpellPower:43	
33316	Kilt of Futile Sacrifices	84	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:110|Stamina:20|Intellect:20|Spirit:30|Healing:62	Armor:110|Stamina:20|Intellect:20|Spirit:30|Healing:62	
51776	Plagued Mind Leggings	13	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:162|Stamina:18|Intellect:26|SpellHit:2|SpellPen:13	Armor:162|Stamina:18|Intellect:26|SpellHit:2|SpellPen:13	
55521	Cosmic Leggings	30	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:94|Stamina:20|Spirit:15|SpellPower:24	Armor:94|Stamina:20|Spirit:15|SpellPower:24	
61033	Nightwind Leggings	7	ok		dungeon					3	The Black Morass · Drifting Avatar of Sand	The Black Morass	Armor:144|Stamina:19|Intellect:14	Armor:144|Stamina:19|Intellect:14	
61358	Dreamhide Leggings	29.5	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:228|Agility:26|Stamina:9|Intellect:11|Dodge:1|Haste:3	Armor:228|Agility:26|Stamina:9|Intellect:11|Dodge:1|Haste:3	
83423	Bloody Gladiator's Britches	29.5	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:134|Stamina:25|Intellect:13|SpellPower:23	Armor:134|Stamina:25|Intellect:13|SpellPower:23	
18298	Unbridled Leggings	0	ok		dungeon					3	Dire Maul (East)	Dire Maul (East)	Armor:140|Strength:11|Stamina:18	Armor:140|Strength:11|Stamina:18	
22111	Moonheart Kilt	38.6	ok		dungeon					4	Stratholme	Stratholme	Armor:150|Stamina:15|Intellect:18|Spirit:14|SpellHit:1|SpellPower:24	Armor:150|Stamina:15|Intellect:18|Spirit:14|SpellHit:1|SpellPower:24	
33231	Spell Blasting Trousers	34	ok		pvp					3	PvP · Blood Ring	Honor	Armor:80|Stamina:20|SpellCrit:1|SpellPower:26	Armor:80|Stamina:20|SpellCrit:1|SpellPower:26	
33384	Vigor of the Stag	45.8	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:101|Stamina:17|Intellect:22|Spirit:12|SpellPower:30|SpellHit:2	Armor:101|Stamina:17|Intellect:22|Spirit:12|SpellPower:30|SpellHit:2	
33678	Vigor of the Deer	88.8	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:101|Stamina:18|Intellect:14|Spirit:22|Healing:66|MP5:7	Armor:101|Stamina:18|Intellect:14|Spirit:22|Healing:66|MP5:7	
47336	Cenarion Trousers	53.8	ok		mc					4	Molten Core	MC	Armor:175|Stamina:13|Intellect:22|Spirit:17|SpellCrit:1|SpellPower:28	Armor:175|Stamina:13|Intellect:22|Spirit:17|SpellCrit:1|SpellPower:28	
47344	Cenarion Pants	22.4	ok		mc					4	Molten Core	MC	Armor:175|Strength:16|Agility:16|Stamina:16|Intellect:16|Spirit:16|Hit:1|Haste:1	Armor:175|Strength:16|Agility:16|Stamina:16|Intellect:16|Spirit:16|Hit:1|Haste:1	
47352	Stormrage Trousers	61.8	ok		mc					4	Molten Core	MC	Armor:197|Stamina:21|Intellect:24|Spirit:17|SpellPower:35|SpellCrit:1	Armor:197|Stamina:21|Intellect:24|Spirit:17|SpellPower:35|SpellCrit:1	
47365	Genesis Leggings	81.4	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:207|Stamina:16|Intellect:22|Spirit:26|SpellCrit:2|Healing:44	Armor:207|Stamina:16|Intellect:22|Spirit:26|SpellCrit:2|Healing:44	
47370	Genesis Pants	14	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:207|Strength:25|Agility:15|Stamina:16|Intellect:28|Hit:1|Crit:1	Armor:207|Strength:25|Agility:15|Stamina:16|Intellect:28|Hit:1|Crit:1	
47378	Dreamwalker Trousers	71.4	ok		naxx					4	Naxxramas	Naxx	Armor:221|Stamina:17|Intellect:24|Spirit:21|SpellPower:43|SpellCrit:1	Armor:221|Stamina:17|Intellect:24|Spirit:21|SpellPower:43|SpellCrit:1	
47387	Dreamwalker Pants	9	ok		naxx					4	Naxxramas	Naxx	Armor:249|Strength:24|Agility:20|Stamina:29|Intellect:18|Defense:10|Crit:1	Armor:249|Strength:24|Agility:20|Stamina:29|Intellect:18|Defense:10|Crit:1	
47393	Leggings of the Talon	111.5	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:15|Intellect:29|Spirit:30|Healing:75|MP5:10	Armor:229|Stamina:15|Intellect:29|Spirit:30|Healing:75|MP5:10	
47399	Trousers of the Talon	85.8	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	
47405	Pants of the Talon	14	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:18|Intellect:28|Hit:1|Crit:2|AP:86	Armor:229|Stamina:18|Intellect:28|Hit:1|Crit:2|AP:86	
#R
#S	Boots	1
19437	Boots of Pure Thought	72.8	ok		bwl					4	Blackwing Lair · Trash	BWL	Armor:74|Intellect:12|Spirit:12|Healing:62	Armor:74|Intellect:12|Spirit:12|Healing:62	
61297	Marshtreader Slippers	53.3	ok		kara10					4	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:70|Intellect:13|Spirit:17|Healing:40	Armor:70|Intellect:13|Spirit:17|Healing:40	
16898	Stormrage Boots	47.9	ok		bwl					4	Blackwing Lair · Lashlayer	BWL	Armor:154|Intellect:17|Spirit:11|SpellCrit:1|SpellPower:14|Healing:13	Armor:154|Intellect:17|Spirit:11|SpellCrit:1|SpellPower:14|Healing:13	
20634	Boots of Fright	46.4	ok		wbl					4	World boss · Taerar	Taerar	Armor:154|Intellect:12|Spirit:11|SpellPower:36	Armor:154|Intellect:12|Spirit:11|SpellPower:36	
50190	Boots of the Holy Mentor	45.6	ok		dungeon					3	Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:63|Intellect:14|Spirit:9|Healing:33|MP5:2	Armor:63|Intellect:14|Spirit:9|Healing:33|MP5:2	
19131	Snowblind Shoes	42	ok		world					4	World boss · Azuregos	Azuregos	Armor:73|Intellect:10|SpellPower:32|MP5:5	Armor:73|Intellect:10|SpellPower:32|MP5:5	
60728	Boots of the Hermit Magi	41	ok	A	rep					3	Reputation · Dalaran	Dalaran	Armor:63|Intellect:12|Spirit:10|Healing:31	Armor:63|Intellect:12|Spirit:10|Healing:31	
13954	Verdant Footpads	37	ok		dungeon					3	Stratholme · Stonespine	Stratholme	Armor:118|Healing:37|Nature:24	Armor:118|Healing:37|Nature:24	
18507	Boots of the Full Moon	35.6	ok		dungeon					3	Dire Maul (North) · Captain Kromcrush	Dire Maul (North)	Armor:60|Intellect:12|Spirit:9|Healing:26	Armor:60|Intellect:12|Spirit:9|Healing:26	
19897	Betrayer's Boots	34.8	ok		zg					4	Zul'Gurub · Thekal	ZG	Armor:69|Spirit:12|SpellPower:30	Armor:69|Spirit:12|SpellPower:30	
19892	Animist's Boots	34.6	ok		zg					3	Zul'Gurub · Jindo	ZG	Armor:184|Spirit:14|Healing:29	Armor:184|Spirit:14|Healing:29	
80513	Quel'dorei Magister's Boots	34	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:63|Intellect:16|SpellPower:22|MP5:4	Armor:63|Intellect:16|SpellPower:22|MP5:4	
80613	Revantusk Mystic's Boots	34	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:63|Intellect:16|SpellPower:22|MP5:4	Armor:63|Intellect:16|SpellPower:22|MP5:4	
61281	Shadeweave Boots	33.7	ok		kara10					4	Lower Karazhan Halls · Clawlord Howlfang	K10	Armor:70|Intellect:13|Spirit:13|SpellHit:1|SpellPower:22	Armor:70|Intellect:13|Spirit:13|SpellHit:1|SpellPower:22	
16829	Cenarion Boots	33.5	ok		mc					4	Molten Core · Lucifron	MC	Armor:138|Intellect:13|Spirit:15|MP5:3|SpellPower:11|Healing:7	Armor:138|Intellect:13|Spirit:15|MP5:3|SpellPower:11|Healing:7	
15802	Mooncloth Boots	32.2	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:55|Intellect:14|Spirit:13|Healing:20	Armor:55|Intellect:14|Spirit:13|Healing:20	
22247	Faith Healer's Boots	30.8	ok		dungeon					3	Upper Blackrock Spire · Rend	UBRS	Armor:61|Spirit:12|Healing:26	Armor:61|Spirit:12|Healing:26	
18322	Waterspout Boots	30.4	ok		dungeon					3	Dire Maul (East) · Hydro	Dire Maul (East)	Armor:114|Intellect:6|Spirit:6|SpellPower:25	Armor:114|Intellect:6|Spirit:6|SpellPower:25	
22245	Soot Encrusted Footwear	30.1	ok		dungeon					3	Blackrock Depths · Panzor	Blackrock Depths	Armor:55|Intellect:9|Spirit:14|Healing:20	Armor:55|Intellect:9|Spirit:14|Healing:20	
65035	Flarecore Boots	30	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:74|Stamina:16|SpellPower:30	Armor:74|Stamina:16|SpellPower:30	
22275	Firemoss Boots	29	ok		dungeon					3	Blackrock Depths · Guzzler	Blackrock Depths	Armor:112|Intellect:18|Healing:20	Armor:112|Intellect:18|Healing:20	
19684	Bloodvine Boots	29	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:63|Intellect:14|SpellPower:22	Armor:63|Intellect:14|SpellPower:22	
22492	Dreamwalker Boots	66.6	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:171|Intellect:20|Spirit:14|Healing:46|MP5:5	Armor:171|Intellect:20|Spirit:14|Healing:46|MP5:5	
21810	Treads of the Wandering Nomad	50.4	ok		aq20					3	Ruins of Ahn'Qiraj · CAPTAIN	AQ20	Armor:69|Intellect:18|Spirit:11|Healing:37	Armor:69|Intellect:18|Spirit:11|Healing:37	
21600	Boots of Epiphany	43.5	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:84|Intellect:19|SpellPower:34	Armor:84|Intellect:19|SpellPower:34	
84502	Verdant Dreamer's Boots	39.4	ok		es					4	Emerald Sanctum · Trash	ES	Armor:150|Intellect:10|Spirit:16|SpellHit:1|SpellPower:28	Armor:150|Intellect:10|Spirit:16|SpellHit:1|SpellPower:28	
47366	Genesis Boots	37.1	ok		aq40					4	Temple of Ahn'Qiraj · Viscidus	AQ40	Armor:158|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	Armor:158|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	
55081	Manadrenched Feather Slippers	32.5	ok		kara40					4	Tower of Karazhan · Gnarlmoon	K40	Armor:91|Intellect:17|SpellPower:24	Armor:91|Intellect:17|SpellPower:24	
21489	Quicksand Waders	27.4	ok		aq20					3	Ruins of Ahn'Qiraj · Buru the Gorger	AQ20	Armor:70|Intellect:14|Spirit:11|SpellPower:16	Armor:70|Intellect:14|Spirit:11|SpellPower:16	
21648	Recomposed Boots	26.5	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:80|Stamina:21|Intellect:13|SpellPower:20	Armor:80|Stamina:21|Intellect:13|SpellPower:20	
11822	Omnicast Boots	26.5	ok		dungeon						Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:58|Intellect:9|SpellPower:22	Armor:58|Intellect:9|SpellPower:22	
33571	Corpsman's Dragonhide Boots	29.8	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:134|Stamina:20|Intellect:14|Spirit:12|Healing:18	
12556	High Priestess Boots	2.8	ok		dungeon					3	Blackrock Depths · Princess Moira Bronzebeard	Blackrock Depths	Armor:58|Stamina:20|Spirit:7	Armor:58|Stamina:20|Spirit:7	
13101	Wolfrunner Shoes	22.9	ok		rare					3	World drop	Rare spawn	Armor:58|Stamina:11|Intellect:11|Spirit:11|SpellPower:13	Armor:58|Stamina:11|Intellect:11|Spirit:11|SpellPower:13	
13282	Ogreseer Tower Boots	11.7	ok		dungeon					3	Lower Blackrock Spire · Spirestone Lord Magus	LBRS	Armor:58|Stamina:13|Intellect:13|Spirit:13	Armor:58|Stamina:13|Intellect:13|Spirit:13	
13369	Fire Striders	2	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Armor:61|Spirit:5	Armor:61|Spirit:5	
13391	The Postmaster's Treads	16.9	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:60|Stamina:14|Intellect:15|Spirit:6|SpellPower:7	Armor:60|Stamina:14|Intellect:15|Spirit:6|SpellPower:7	
13398	Boots of the Shrieker	21	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:120|Stamina:10|Intellect:10|Spirit:10|SpellPower:12	Armor:120|Stamina:10|Intellect:10|Spirit:10|SpellPower:12	
14631	Necropile Boots	19.6	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:60|Stamina:15|Intellect:10|Spirit:9|SpellPower:11	Armor:60|Stamina:15|Intellect:10|Spirit:9|SpellPower:11	
16682	Magister's Boots	12.6	ok		dungeon					3	Stratholme · Hearthsinger Forresten	Stratholme	Armor:58|Stamina:9|Intellect:14|Spirit:14	Armor:58|Stamina:9|Intellect:14|Spirit:14	
16691	Devout Sandals	11.8	ok		dungeon					3	Stratholme · Maleki the Pallid	Stratholme	Armor:58|Stamina:9|Intellect:10|Spirit:17	Armor:58|Stamina:9|Intellect:10|Spirit:17	
16704	Dreadmist Sandals	8.5	ok		dungeon					3	Stratholme · Baroness Anastari	Stratholme	Armor:58|Stamina:17|Intellect:9|Spirit:10	Armor:58|Stamina:17|Intellect:9|Spirit:10	
16715	Wildheart Boots	11.3	ok		dungeon					3	Lower Blackrock Spire · Mother Smolderweb	LBRS	Armor:115|Stamina:10|Intellect:9|Spirit:17	Armor:115|Stamina:10|Intellect:9|Spirit:17	
18102	Dragonrider Boots	26	ok		dungeon					3	Upper Blackrock Spire · Warchief Rend Blackhand	UBRS	Armor:61|Stamina:5|Intellect:16|SpellPower:18	Armor:61|Stamina:5|Intellect:16|SpellPower:18	
18295	Phasing Boots	3	ok		dungeon					3	Dire Maul (East) · Trash Mobs-Dire Maul (East)	Dire Maul (East)	Armor:54|Stamina:6|Intellect:6	Armor:54|Stamina:6|Intellect:6	
18697	Coldstone Slippers	11	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:54|Stamina:9|Intellect:14|MP5:4	Armor:54|Stamina:9|Intellect:14|MP5:4	
18735	Maleki's Footwraps	4.5	ok		dungeon					3	Stratholme · Maleki the Pallid	Stratholme	Armor:60|Stamina:9|Intellect:9	Armor:60|Stamina:9|Intellect:9	
19056	Argent Boots	15.8	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:107|Stamina:18|Spirit:7|SpellPower:13	Armor:107|Stamina:18|Spirit:7|SpellPower:13	
19391	Shimmering Geta	64.5	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:81|Stamina:13|Intellect:17|Healing:44|MP5:12	Armor:81|Stamina:13|Intellect:17|Healing:44|MP5:12	
19438	Ringo's Blizzard Boots	6	ok		bwl					4	Blackwing Lair · Trash Mobs-Blackwing Lair	BWL	Armor:75|Stamina:11|Intellect:12|SpellHit:1	Armor:75|Stamina:11|Intellect:12|SpellHit:1	
20053	Highlander's Lizardhide Boots	18	ok	A	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
20167	Defiler's Lizardhide Boots	18	ok	H	rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Agility:9|Stamina:17|SpellPower:18	Armor:224|Agility:9|Stamina:17|SpellPower:18	
20537	Runed Stygian Boots	4	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:61|Stamina:8|MP5:4	Armor:61|Stamina:8|MP5:4	
20631	Mendicant's Slippers	22.5	ok		wbl					4	World boss · Taerar	Taerar	Armor:80|Stamina:14|Intellect:23|MP5:11	Armor:80|Stamina:14|Intellect:23|MP5:11	
22231	Kayser's Boots of Precision	9	ok		dungeon					3	Lower Blackrock Spire · War Master Voone	LBRS	Armor:60|Stamina:11|Intellect:18|SpellHit:1	Armor:60|Stamina:11|Intellect:18|SpellHit:1	
22311	Ironweave Boots	5.5	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:150|Stamina:17|Intellect:11	Armor:150|Stamina:17|Intellect:11	
33252	Hazardous Environment Stompers	14	ok		th					3	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:148|Stamina:12|AP:24|SpellPower:14	Armor:148|Stamina:12|AP:24|SpellPower:14	
33264	Furbolg Medicine Footwraps	49.7	ok		th					3	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:75|Stamina:14|Intellect:9|Spirit:13|Healing:40|CastRegen:3	Armor:75|Stamina:14|Intellect:9|Spirit:13|Healing:40|CastRegen:3	
33280	Treads of the Blighted Messenger	38.2	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Armor:75|Intellect:18|Spirit:18|SpellPower:22	Armor:75|Intellect:18|Spirit:18|SpellPower:22	
60411	Boots of Crying Rivers	8	ok		dungeon					3	Stormwind Vault · Black Bride	Stormwind Vault	Armor:63|Stamina:14|Intellect:16	Armor:63|Stamina:14|Intellect:16	
60430	Runewarder's Boots	26	ok		dungeon					3	Stormwind Vault · Arc'tiras / Vault Armory Equipment	Stormwind Vault	Armor:112|Stamina:14|Intellect:16|SpellPower:18	Armor:112|Stamina:14|Intellect:16|SpellPower:18	
60807	Grave Robber's Treads	4.4	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Armor:121|Strength:10|Stamina:15|Spirit:11|Hit:1	Armor:121|Strength:10|Stamina:15|Spirit:11|Hit:1	
61056	Arcanoweave Boots	5.5	ok		dungeon					3	The Black Morass · Epidamu	The Black Morass	Armor:63|Stamina:15|Intellect:11	Armor:63|Stamina:15|Intellect:11	
61211	Sandals of Lucidity	17	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:81|Stamina:18|Intellect:18|SpellHit:2|SpellCrit:1	Armor:81|Stamina:18|Intellect:18|SpellHit:2|SpellCrit:1	
80843	Tideturner Boots	37	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Armor:60|Healing:37	Armor:60|Healing:37	
81261	Boots of Blistering Flames	22.2	ok		mc					4	Molten Core · Trash Mobs-Molten Core	MC	Armor:69|Stamina:16|Intellect:16|Spirit:8|SpellPower:11	Armor:69|Stamina:16|Intellect:16|Spirit:8|SpellPower:11	
81370	Footpads of the Corruptor	5	ok		rare					3	Rare spawn · Xalvic Blackclaw	Rare spawn	Armor:57|Intellect:10	Armor:57|Intellect:10	
83266	Sandals of the Demon Stalker	9.5	ok		rare					3	Rare spawn · Zareth Terrorblade	Rare spawn	Armor:59|Stamina:6|Intellect:9|SpellPower:5	Armor:59|Stamina:6|Intellect:9|SpellPower:5	
83424	Bloody Gladiator's Footwraps	24.5	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:116|Stamina:16|Intellect:11|SpellPower:19	Armor:116|Stamina:16|Intellect:11|SpellPower:19	
83442	Miasma Walkers	1.6	ok		dungeon					3	Karazhan Crypt · Marrowspike	Karazhan Crypt	Armor:131|Strength:9|Agility:24|Stamina:9|Spirit:4	Armor:131|Strength:9|Agility:24|Stamina:9|Spirit:4	
21355	Genesis Slippers	37.1	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:158|Stamina:16|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	Armor:158|Stamina:16|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	
22107	Moonheart Boots	32.8	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:127|Stamina:12|Intellect:12|Spirit:12|SpellCrit:1|SpellPower:14	Armor:127|Stamina:12|Intellect:12|Spirit:12|SpellCrit:1|SpellPower:14	
33234	Slippers of Cold Calculations	22.5	ok		pvp					3	PvP · Blood Ring	Honor	Armor:63|Stamina:13|Intellect:9|CastRegen:5|SpellPower:18	Armor:63|Stamina:13|Intellect:9|CastRegen:5|SpellPower:18	
33385	Path of the Stag	44.6	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:80|Stamina:18|Intellect:14|Spirit:14|SpellPower:16|SpellCrit:1|Haste:1	Armor:80|Stamina:18|Intellect:14|Spirit:14|SpellPower:16|SpellCrit:1|Haste:1	
33391	Path of the Ursa	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:154|Strength:15|Agility:22|Stamina:22	Armor:154|Strength:15|Agility:22|Stamina:22	
33679	Path of the Deer	56.4	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:80|Stamina:13|Intellect:14|Spirit:21|Healing:33|SpellCrit:1	Armor:80|Stamina:13|Intellect:14|Spirit:21|Healing:33|SpellCrit:1	
47337	Cenarion Slippers	37.4	ok		mc					4	Molten Core	MC	Armor:138|Stamina:9|Intellect:16|Spirit:11|SpellPower:25	Armor:138|Stamina:9|Intellect:16|Spirit:11|SpellPower:25	
47345	Cenarion Treads	7	ok		mc					4	Molten Core	MC	Armor:138|Agility:17|Stamina:12|Intellect:14|AP:30|Hit:1	Armor:138|Agility:17|Stamina:12|Intellect:14|AP:30|Hit:1	
47353	Stormrage Slippers	42.3	ok		bwl					4	Blackwing Lair	BWL	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	
47371	Genesis Treads	5	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:158|Strength:22|Agility:19|Stamina:12|Intellect:10|Hit:1	Armor:158|Strength:22|Agility:19|Stamina:12|Intellect:10|Hit:1	
47379	Dreamwalker Slippers	47	ok		naxx					4	Naxxramas	Naxx	Armor:171|Stamina:17|Intellect:18|SpellPower:22|SpellCrit:2	Armor:171|Stamina:17|Intellect:18|SpellPower:22|SpellCrit:2	
47394	Boots of the Talon	72.5	ok		kara40					4	Tower of Karazhan	K40	Armor:175|Stamina:21|Intellect:23|Spirit:15|Healing:55|CastRegen:10	Armor:175|Stamina:21|Intellect:23|Spirit:15|Healing:55|CastRegen:10	
47400	Slippers of the Talon	55.9	ok		kara40					4	Tower of Karazhan	K40	Armor:175|Stamina:18|Intellect:19|Spirit:11|SpellPower:34|SpellCrit:1	Armor:175|Stamina:18|Intellect:19|Spirit:11|SpellPower:34|SpellCrit:1	
47406	Treads of the Talon	9.5	ok		kara40					4	Tower of Karazhan	K40	Armor:175|Strength:23|Agility:21|Stamina:16|Intellect:19|Crit:1	Armor:175|Strength:23|Agility:21|Stamina:16|Intellect:19|Crit:1	
#R
#S	Rings	2
19382	Pure Elementium Band	62	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:10|Spirit:10|Healing:53	Intellect:10|Spirit:10|Healing:53	
19140	Cauterizing Band	52	ok		mc					4	Molten Core · Majordomo	MC	Intellect:12|Healing:46	Intellect:12|Healing:46	
55360	Ring of Unleashed Potential	42.5	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:11|Healing:33|MP5:4	Intellect:11|Healing:33|MP5:4	
60004	Loop of Triage	40	ok		pvp					4	PvP · Battleground reputation	Honor	Stamina:13|Healing:40	Stamina:13|Healing:40	
19863	Primalist's Seal	38.2	ok		zg					3	Zul'Gurub · Mandokir	ZG	Intellect:12|Spirit:8|Healing:29	Intellect:12|Spirit:8|Healing:29	
22334	Band of Mending	36.9	ok		dungeon					3	Stratholme · Sothos Jarien	Stratholme	Stamina:7|Intellect:7|Spirit:6|Healing:31	Stamina:7|Intellect:7|Spirit:6|Healing:31	
20632	Mindtear Band	34.5	ok		wbl					4	World boss · Taerar	Taerar	Intellect:9|SpellPower:22|SpellCrit:1	Intellect:9|SpellPower:22|SpellCrit:1	
13178	Rosewine Circle	34	ok		dungeon					3	Lower Blackrock Spire · Doomhowl	LBRS	MP5:5|Healing:29	MP5:5|Healing:29	
19147	Ring of Spell Power	33	ok		mc					4	Molten Core · Lucifron	MC	SpellPower:33	SpellPower:33	
60368	Loop of Field Medicine	31.9	ok		pvp					3	PvP · Battleground reputation	Honor	Intellect:5|Spirit:6|Healing:24|MP5:3	Intellect:5|Spirit:6|Healing:24|MP5:3	
22681	Band of Piety	31	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Stamina:10|Intellect:10|Healing:22|MP5:4	Stamina:10|Intellect:10|Healing:22|MP5:4	
22721	Band of Servitude	30.5	ok		zg					4	Zul'Gurub · Shared	ZG	Stamina:8|Intellect:9|SpellPower:18|SpellCrit:1	Stamina:8|Intellect:9|SpellPower:18|SpellCrit:1	
18403	Dragonslayer's Signet	30	ok		ony					4	Onyxia's Lair · 	Ony	Intellect:8|SpellCrit:1|SpellPower:18	Intellect:8|SpellCrit:1|SpellPower:18	
83460	Deepearth Signet	30	ok		dungeon					3	Karazhan Crypt · Corpsemuncher	Karazhan Crypt	Healing:24|MP5:6	Healing:24|MP5:6	
61004	Sandswept Ring of Arcanum	28.5	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Intellect:5|Haste:1|SpellPower:18	Intellect:5|Haste:1|SpellPower:18	
56032	Ruby Ring of Ruin	28.3	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:9|Spirit:7|SpellPower:13|SpellCrit:1	Intellect:9|Spirit:7|SpellPower:13|SpellCrit:1	
19397	Ring of Blackrock	28	ok		bwl					4	Blackwing Lair · Firemaw	BWL	SpellPower:19|MP5:9	SpellPower:19|MP5:9	
56031	Encrusted Gemstone Ring	28	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:8|SpellCrit:1|SpellPower:20	Stamina:8|SpellCrit:1|SpellPower:20	
19403	Band of Forced Concentration	27	ok		bwl					4	Blackwing Lair · Ebonroc	BWL	Intellect:12|SpellHit:1|SpellPower:21	Intellect:12|SpellHit:1|SpellPower:21	
56059	Shimmering Diamond Band	26	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:16|SpellPower:18	Intellect:16|SpellPower:18	
17110	Seal of the Archmagus	25.9	ok		mc					4	Molten Core · Geddon	MC	Intellect:11|Spirit:11|SpellPower:13|MP5:3	Intellect:11|Spirit:11|SpellPower:13|MP5:3	
81379	Shard of the Moon	25.2	ok		rare					4	Rare spawn · Mallon The Moontouched	Rare spawn	Intellect:6|Spirit:3|SpellPower:21	Intellect:6|Spirit:3|SpellPower:21	
18395	Emerald Flame Ring	24.2	ok		dungeon					3	Dire Maul (West) · Prince Tortheldrin	Dire Maul (West)	Intellect:12|Spirit:8|Healing:15	Intellect:12|Spirit:8|Healing:15	
19138	Band of Sulfuras	23.5	ok		mc					4	Molten Core · Ragnaros	MC	Intellect:23|SpellPower:12	Intellect:23|SpellPower:12	
61251	Medivh's Foresight	23.4	ok		kara10					4	Lower Karazhan Halls · Grizikil	K10	Intellect:6|Spirit:11|SpellPower:16|SpellHit:1	Intellect:6|Spirit:11|SpellPower:16|SpellHit:1	
61032	Band of Infinite Possibilities	22	ok		dungeon					3	Black Morass · Epidamu	Black Morass	Intellect:8|SpellPower:18	Intellect:8|SpellPower:18	
60005	Signet of the Battlecaster	22	ok		pvp					4	PvP · Battleground reputation	Honor	Stamina:13|SpellPower:22	Stamina:13|SpellPower:22	
22257	Bloodclot Band	21.8	ok		dungeon					3	Blackrock Depths · Gorosh	Blackrock Depths	Intellect:8|Spirit:7|Healing:15	Intellect:8|Spirit:7|Healing:15	
83240	Ring of the Whispering Mist	21	ok		wbl					4	World boss · Concavius	Concavius	Stamina:9|Spirit:10|Healing:11|MP5:6	Stamina:9|Spirit:10|Healing:11|MP5:6	
19522	Lorekeeper's Ring	20	ok		pvp					3	PvP · Battleground reputation	Honor	Stamina:9|SpellPower:16|MP5:4	Stamina:9|SpellPower:16|MP5:4	
22939	Band of Unanswered Prayers	61.3	ok		naxx					4	Naxxramas · Anub Rekhan	Naxx	Intellect:11|Spirit:12|Healing:51	Intellect:11|Spirit:12|Healing:51	
21620	Ring of the Martyr	56	ok		aq40					4	Temple of Ahn'Qiraj · Huhuran	AQ40	Stamina:10|Healing:51|MP5:5	Stamina:10|Healing:51|MP5:5	
55091	Loop of Infused Renewal	52.7	ok		kara40					4	Tower of Karazhan · Incantagos	K40	Intellect:11|Spirit:18|Healing:40	Intellect:11|Spirit:18|Healing:40	
61205	Ring of Nature's Duality	51.5	ok		es					4	Emerald Sanctum · Solnius 1	ES	Intellect:7|Nature:33|Healing:40|SpellCrit:1	Intellect:7|Nature:33|Healing:40|SpellCrit:1	
23064	Ring of The Dreamwalker	51.4	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:16|Intellect:16|Spirit:16|Healing:37	Stamina:16|Intellect:16|Spirit:16|Healing:37	
21709	Ring of the Fallen God	40	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Intellect:6|SpellPower:37|SpellHit:1	Intellect:6|SpellPower:37|SpellHit:1	
21210	Signet Ring of the Bronze Dragonflight	37.5	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Intellect:9|SpellPower:28|MP5:5	Intellect:9|SpellPower:28|MP5:5	
23031	Band of the Inevitable	36	ok		naxx					4	Naxxramas · Noth the Plaguebringer	Naxx	SpellPower:36|SpellHit:1	SpellPower:36|SpellHit:1	
16058	Fordring's Seal	39.5	ok		soon						Quest: In Dreams	Quest	Intellect:5|Healing:37	Intellect:5|Healing:37	
19518	Advisor's Ring	20	ok		pvp						PvP · Battleground reputation	Honor	Stamina:9|SpellPower:16|MP5:4	Stamina:9|SpellPower:16|MP5:4	
13001	Maiden's Circle	20.4	ok		rare						World drop	Rare spawn	Spirit:6|SpellPower:18	Spirit:6|SpellPower:18	
35001	Band of Martial Binding	18	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:6|SpellPower:18	
35003	Band of Martial Serenity	22	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7|Healing:22	
35004	Band of Martial Accuracy	0	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7	
13096	Band of the Hierophant	9.4	ok		rare					3	World drop	Rare spawn	Stamina:7|Intellect:10|Spirit:11	Stamina:7|Intellect:10|Spirit:11	
13283	Magus Ring	8.8	ok		dungeon					3	Lower Blackrock Spire · Spirestone Lord Magus	LBRS	Stamina:8|Intellect:12|Spirit:7	Stamina:8|Intellect:12|Spirit:7	
13345	Seal of Rivendare	11.3	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Intellect:17|Spirit:7	Intellect:17|Spirit:7	
13392	The Postmaster's Seal	18.3	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Stamina:6|Intellect:3|Spirit:12|SpellPower:12	Stamina:6|Intellect:3|Spirit:12|SpellPower:12	
18103	Band of Rumination	13	ok		dungeon					3	Upper Blackrock Spire · Warchief Rend Blackhand	UBRS	MP5:5|SpellCrit:1	MP5:5|SpellCrit:1	
18314	Ring of Demonic Guile	11	ok		dungeon					3	Dire Maul (East) · Alzzin the Wildshaper	Dire Maul (East)	Intellect:10|MP5:6	Intellect:10|MP5:6	
18398	Tidal Loop	5.1	ok		rep					3	Reputation · Hydraxian Waterlords	Hydraxian Waterlords	Stamina:4|Intellect:7|Spirit:4	Stamina:4|Intellect:7|Spirit:4	
18543	Ring of Entropy	17.7	ok		world					4	World boss · Lord Kazzak	Lord Kazzak	Stamina:11|Intellect:13|Spirit:8|SpellCrit:1	Stamina:11|Intellect:13|Spirit:8|SpellCrit:1	
18684	Dimly Opalescent Ring	3.5	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Intellect:7	Intellect:7	
19434	Band of Dark Dominion	3	ok		bwl					4	Blackwing Lair · Trash Mobs-Blackwing Lair	BWL	Stamina:12|Intellect:6	Stamina:12|Intellect:6	
19893	Zanzil's Seal	16	ok		zg					3	Zul'Gurub · Bloodlord Mandokir	ZG	Stamina:10|Intellect:10|SpellHit:1|SpellPower:11	Stamina:10|Intellect:10|SpellHit:1|SpellPower:11	
19905	Zanzil's Band	10.5	ok		zg					3	Zul'Gurub · High Priest Venoxis	ZG	Intellect:13|SpellHit:1|MP5:4	Intellect:13|SpellHit:1|MP5:4	
19920	Primalist's Band	11	ok		zg					3	Zul'Gurub · High Priestess Jeklik	ZG	Stamina:8|Intellect:10|MP5:6	Stamina:8|Intellect:10|MP5:6	
20682	Elemental Focus Band	29.5	ok		rep					4	Event · Abyssal Council	Abyssal Council	Stamina:8|Intellect:11|SpellPower:24	Stamina:8|Intellect:11|SpellPower:24	
21179	Band of Earthen Wrath	15	ok		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Intellect:8|SpellCrit:1|MP5:3	Intellect:8|SpellCrit:1|MP5:3	
21483	Ring of the Desert Winds	24.5	ok		aq20					3	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Intellect:9|SpellCrit:1|MP5:3|SpellPower:9	Intellect:9|SpellCrit:1|MP5:3|SpellPower:9	
21681	Ring of the Devoured	29.5	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Stamina:10|Intellect:13|MP5:8|Healing:15	Stamina:10|Intellect:13|MP5:8|Healing:15	
21707	Ring of Swarming Thought	26	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	SpellPower:26|SpellPen:20	SpellPower:26|SpellPen:20	
21836	Ritssyn's Ring of Chaos	33	ok		aq40					4	Temple of Ahn'Qiraj · Trash Mobs-Temple of Ahn'Qiraj	AQ40	Stamina:6|SpellPower:25|SpellCrit:1	Stamina:6|SpellPower:25|SpellCrit:1	
22326	Amalgam's Band	6	ok		dungeon					3	Scholomance · Kormok	Scholomance	Stamina:5|Intellect:6|Crit:1|MP5:3	Stamina:5|Intellect:6|Crit:1|MP5:3	
22339	Rune Band of Wizardry	16	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Stamina:7|SpellHit:1|SpellPower:16	Stamina:7|SpellHit:1|SpellPower:16	
22433	Don Mauricio's Band of Domination	19	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Stamina:5|SpellPower:11|SpellCrit:1	Stamina:5|SpellPower:11|SpellCrit:1	
23025	Seal of the Damned	29	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Stamina:17|SpellPower:21|SpellHit:1|SpellCrit:1	Stamina:17|SpellPower:21|SpellHit:1|SpellCrit:1	
23037	Ring of Spiritual Fervor	11.4	ok		naxx					4	Naxxramas · Loatheb	Naxx	Intellect:14|Spirit:11|CastRegen:10	Intellect:14|Spirit:11|CastRegen:10	
23237	Ring of the Eternal Flame	13	ok		naxx					4	Naxxramas · Trash Mobs-Naxxramas	Naxx	Intellect:10|SpellCrit:1	Intellect:10|SpellCrit:1	
33263	Promised Salvation	54	ok		th					4	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Spirit:15|Healing:48	Spirit:15|Healing:48	
33269	Signet of Screaming Nightmares	6.5	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Agility:13|Stamina:13|Intellect:13|Crit:2|Hit:1	Agility:13|Stamina:13|Intellect:13|Crit:2|Hit:1	
33275	Signet of Howling Nightmares	5.2	ok		th					4	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Strength:13|Spirit:13|Hit:2|Crit:1	Strength:13|Spirit:13|Hit:2|Crit:1	
33281	Foulthorn Ring	34	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Intellect:10|SpellCrit:1|SpellPower:21	Intellect:10|SpellCrit:1|SpellPower:21	
50189	Ring of Authority	1.2	ok		dungeon					3	Karazhan Crypt · Commander Andreon	Karazhan Crypt	Armor:100|Agility:3|Stamina:8|Spirit:3|Dodge:1	Armor:100|Agility:3|Stamina:8|Spirit:3|Dodge:1	
51782	Mindpiercer Band	18	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Stamina:12|Intellect:12|SpellPen:10|SpellPower:12	Stamina:12|Intellect:12|SpellPen:10|SpellPower:12	
55286	Ring of Holy Light	7.6	ok		kara40					4	Tower of Karazhan · Trash Mobs-Tower of Karazhan	K40	Spirit:19|SpellHit:2	Spirit:19|SpellHit:2	
55503	Loop of Unceasing Frost	15	ok		world					4	World boss · Cla'ckora	Cla'ckora	Stamina:16|SpellPower:15	Stamina:16|SpellPower:15	
56066	Deep Sapphire Circlet	14	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Intellect:16|CastRegen:5|MP5:6	Intellect:16|CastRegen:5|MP5:6	
56093	Stormcloud Signet	4	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Nature:21|MP5:4	Nature:21|MP5:4	
58222	Ring of the Brotherhood	5	ok		rep					4	Reputation · Thorium Brotherhood	Thorium Brotherhood	Stamina:11|Intellect:10|SpellHit:1	Stamina:11|Intellect:10|SpellHit:1	
60367	Auspicious Ring of the Seer	15.5	ok		pvp					3	PvP · Battleground reputation	Honor	Stamina:9|Intellect:5|SpellPower:13|SpellPen:10	Stamina:9|Intellect:5|SpellPower:13|SpellPen:10	
60389	The Frigid Star Ring	12	ok		rare					4	Rare spawn · Admiral Barean Westwind	Rare spawn	Intellect:8|SpellCrit:1	Intellect:8|SpellCrit:1	
60415	Ring of Twin Regeneration	17	ok		dungeon					3	Stormwind Vault · Tham'Grarr	Stormwind Vault	SpellPower:11|MP5:6	SpellPower:11|MP5:6	
60505	Ring of the Elder Warden	5.5	ok		dungeon					3	Stormwind Vault · Arc'tiras / Vault Armory Equipment	Stormwind Vault	Stamina:13|Intellect:11	Stamina:13|Intellect:11	
60725	Ring of Flowing Leylines	5	ok	A	rep					4	Reputation · Dalaran	Dalaran	Intellect:10|Arcane:30	Intellect:10|Arcane:30	
60793	Signet of Expertise	6.8	ok		dungeon					3	Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Strength:8|Agility:7|Stamina:8|Intellect:8|Spirit:7	Strength:8|Agility:7|Stamina:8|Intellect:8|Spirit:7	
60798	Loop of the Lost	6.4	ok		dungeon					3	Karazhan Crypt · Half-Buried Treasure Chest	Karazhan Crypt	Spirit:16|CastRegen:5	Spirit:16|CastRegen:5	
61034	Band of the Marsh Bog	3	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Agility:12|Stamina:9|Intellect:6|Nature:11	Agility:12|Stamina:9|Intellect:6|Nature:11	
61262	Royal Signet of Blackwald II	8.6	ok		kara10					4	Lower Karazhan Halls · Lord Blackwald II	K10	Strength:9|Agility:10|Stamina:10|Intellect:10|Spirit:9	Strength:9|Agility:10|Stamina:10|Intellect:10|Spirit:9	
61294	Dark Rider's Signet	12	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Stamina:13|SpellPower:12	Stamina:13|SpellPower:12	
61588	Arugal Family Sigil	14	ok		rare					3	Rare spawn · Firstborn of Arugal	Rare spawn	SpellHit:1|SpellPower:14	SpellHit:1|SpellPower:14	
83238	Ring of the Abyss Watcher	18	ok		wbl					4	World boss · Concavius	Concavius	Stamina:8|Intellect:8|SpellHit:1|SpellPower:14	Stamina:8|Intellect:8|SpellHit:1|SpellPower:14	
83449	Darksoul Band	10.8	ok		dungeon					3	Karazhan Crypt · Hivaxxis	Karazhan Crypt	Spirit:12|MP5:6	Spirit:12|MP5:6	
83468	Corpsekeeper's Charge	13	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Stamina:10|Intellect:10|SpellCrit:1	Stamina:10|Intellect:10|SpellCrit:1	
17045	Blood of the Martyr	5	ok		dungeon					3	Stratholme	Stratholme	Stamina:15|Intellect:10	Stamina:15|Intellect:10	
18022	Royal Seal of Alexis	8.2	ok		dungeon					3	Stratholme	Stratholme	Stamina:10|Intellect:10|Spirit:8	Stamina:10|Intellect:10|Spirit:8	
18315	Ring of Demonic Potency	0	ok		dungeon					3	Dire Maul (East)	Dire Maul (East)	Stamina:10	Stamina:10	
18760	Necromantic Band	0	ok		dungeon					3	Scholomance	Scholomance			
21687	Ukko's Ring of Darkness	0	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Stamina:13	Stamina:13	
33212	Sorcerer's Loop	15	ok		pvp					3	PvP · Blood Ring	Honor	Armor:50|Stamina:12|Intellect:8|SpellPower:11	Armor:50|Stamina:12|Intellect:8|SpellPower:11	
33218	Field Medic's Band	32	ok		pvp					3	PvP · Blood Ring	Honor	Stamina:10|Intellect:6|Healing:26|MP5:3	Stamina:10|Intellect:6|Healing:26|MP5:3	
33328	Wispwoven Loop	39	ok		th					4	Timbermaw Hold	Timbermaw Hold	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	
47380	Signet of the Dreamwalker	49.2	ok		naxx					4	Naxxramas	Naxx	Spirit:13|SpellPower:36|SpellCrit:1	Spirit:13|SpellPower:36|SpellCrit:1	
55263	Twilight Opal Cascade	0	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Agility:12	Agility:12	
55516	Felforged Nathrezan Circlet	50.5	ok		kara40					4	Tower of Karazhan	K40	Stamina:7|Intellect:11|SpellPower:29|SpellCrit:2	Stamina:7|Intellect:11|SpellPower:29|SpellCrit:2	
55517	Felforged Nathrezan Aureole	85.5	ok		kara40					4	Tower of Karazhan	K40	Stamina:10|Intellect:9|Healing:73|SpellCrit:1	Stamina:10|Intellect:9|Healing:73|SpellCrit:1	
58088	True Band of Sulfuras	34.5	ok		mc					4	Molten Core	MC	Stamina:11|Intellect:13|Haste:1|SpellPower:20	Stamina:11|Intellect:13|Haste:1|SpellPower:20	
58227	Band of Vitality	0	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Armor:40|Stamina:10	Armor:40|Stamina:10	
60334	Ring of Eldara	1.2	ok		dungeon					3	Dire Maul (West)	Dire Maul (West)	Strength:8|Agility:3|Stamina:6|Spirit:3	Strength:8|Agility:3|Stamina:6|Spirit:3	
84506	Sleeper's Ring	0	ok		es					4	Emerald Sanctum	ES			
#R
#S	Trinkets	2
19395	Rejuvenating Gem	75	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Healing:66|MP5:9	Healing:66|MP5:9	
61451	Sliver of Hope	51	ok		kara10					3	Lower Karazhan Halls · Clawlord Howlfang	K10	Healing:44|MP5:7	Healing:44|MP5:7	
18470	Royal Seal of Eldre'Thalas	45	ok		dungeon					3	Dire Maul (East) · Tome	Dire Maul (East)	SpellPower:23|Healing:22	SpellPower:23|Healing:22	
19379	Neltharion's Tear	44	ok		bwl					4	Blackwing Lair · Nefarian	BWL	SpellPower:44|SpellHit:2	SpellPower:44|SpellHit:2	
22268	Draconic Infused Emblem	38	ok		dungeon					3	Upper Blackrock Spire · Drakkisath	UBRS			SpellDmg:20|Healing:38
61700	Fabric of Time	37	ok		dungeon					3	Black Morass · Epidamu	Black Morass	SpellPower:30|MP5:7	SpellPower:30|MP5:7	
19950	Zandalarian Hero Charm	33.9	ok		zg					4	Zul'Gurub · Hakkar	ZG			SpellDmg:16.9|Healing:33.9
55501	Sphere of the Endless Gulch	30	ok		world					4	World boss · Clackora	Clackora	SpellPower:30	SpellPower:30	
18820	Talisman of Ephemeral Power	29.2	ok		mc					4	Molten Core · Magmadar	MC			SpellPower:29.2
12930	Briarwood Reed	29	ok		dungeon					3	Upper Blackrock Spire · Runewatcher	UBRS	SpellPower:29	SpellPower:29	
61450	The Mind's Key	26	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	SpellHit:1|SpellPower:26	SpellHit:1|SpellPower:26	
60501	Whip of Encouragement	24	ok		dungeon					3	Stormwind Vault · Vault Armory Equipment	Stormwind Vault	Haste:3	Haste:3	
61014	Temporal Anomaly	23	ok		dungeon					4	Black Morass · Antnormi	Black Morass	SpellHit:1|SpellPower:23	SpellHit:1|SpellPower:23	
11819	Second Wind	22	ok		dungeon					3	Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Healing:22	Healing:22	
81364	Scale of Malygos	21	ok		rare					3	Rare spawn · Tarangos	Rare spawn	Intellect:10|SpellPower:16|Arcane:16	Intellect:10|SpellPower:16|Arcane:16	
17064	Shard of the Scale	16	ok		ony					4	Onyxia's Lair · 	Ony	MP5:16	MP5:16	
60551	Pendant of the Faceless	16	ok		dungeon					4	Hateforge Quarry · Hargesh Doomcaller	Hateforge Quarry	SpellCrit:2|SpellHit:1	SpellCrit:2|SpellHit:1	
13968	Eye of the Beast	16	ok		dungeon					3	Lower Blackrock Spire · Wyrmthalak	LBRS	SpellCrit:2	SpellCrit:2	
61299	Shawl of the Castellan	16	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Dodge:1|Haste:2	Dodge:1|Haste:2	
11832	Burst of Knowledge	12	ok		dungeon					3	Blackrock Depths · Flamelash	Blackrock Depths	SpellPower:12	SpellPower:12	
18371	Mindtap Talisman	11	ok		dungeon					3	Dire Maul (West) · Magister Kalendris	Dire Maul (West)	MP5:11	MP5:11	
60559	Hatereaver Cog	8	ok		dungeon					3	Hateforge Quarry · Hatereaver Annihilator	Hateforge Quarry	Armor:120|Stamina:12|Haste:1	Armor:120|Stamina:12|Haste:1	
55363	Grail of Forgotten Memories	8	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:11|Haste:1	Stamina:11|Haste:1	
60809	Remains of the Lost	7.6	ok		dungeon					3	Karazhan Crypt · Trash	Karazhan Crypt	Spirit:19|CastRegen:5	Spirit:19|CastRegen:5	
61564	Chromie's Broken Pocket Watch	5	ok		dungeon					3	Black Morass · Trash	Black Morass	Intellect:10|SpellHit:2	Intellect:10|SpellHit:2	
51024	Cursed Idol	5	ok		rare					3	Rare spawn · Jal'akar	Rare spawn	MP5:5	MP5:5	
55268	Quicksilver Whirl	5	ok		crafted					2	Crafted · Jewelcrafting	Crafted	Strength:12|Intellect:10	Strength:12|Intellect:10	
55124	Pure Jewel of Draenor	77	ok		kara40					4	Tower of Karazhan · Rupturan	K40	Healing:77	Healing:77	
23047	Eye of the Dead	70	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Healing:70	Healing:70	
23046	The Restrained Essence of Sapphiron	61.7	ok		naxx					4	Naxxramas · Sapphiron	Naxx	SpellPower:40	SpellPower:40	SpellPower:21.7
55093	Remains of Overwhelming Power	51	ok		kara40					4	Tower of Karazhan · Anomalus	K40	SpellPower:51	SpellPower:51	
21891	Shard of the Fallen Star	39	ok		aq40					4	Temple of Ahn'Qiraj · Trash	AQ40	SpellPower:39	SpellPower:39	
61209	Shard of Nightmare	37	ok		es					4	Emerald Sanctum · Solnius 1	ES	SpellPower:37|SpellHit:1	SpellPower:37|SpellHit:1	
84501	Corrupted Reed	37	ok		es					4	Emerald Sanctum · Trash	ES	SpellPower:37	SpellPower:37	
23001	Eye of Diminution	24	ok		naxx					4	Naxxramas · Thaddius	Naxx	SpellCrit:3	SpellCrit:3	
35005	Sigil of Authority	0	ok		pvp	pT			1,600 honor		Hall of Legends · Akogg Tuskblood · 1600 Honor Points	Honor			
58247	Champion's Insignia	0	ok		pvp	pT					Hall of Legends · Akogg Tuskblood · 5000 Honor Points, 250 Arena Points	Honor		Stamina:25	
23027	Warmth of Forgiveness	43	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Healing:33|MP5:10	Healing:33|MP5:10	
33244	Kodiak's Collar	18	ok		th					3	Timbermaw Hold · Rotgrowl	Timbermaw Hold	Agility:15|SpellPower:18	Agility:15|SpellPower:18	
33276	Unity of the Timbermaw	15	ok		th					4	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	SpellPower:15	SpellPower:15	
33294	Droplet of Nordrassil	40	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	SpellDmg:80|SpellPower:40	SpellDmg:80|SpellPower:40	
33296	Shard of Dreams	55	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Healing:55|CastRegen:10	Healing:55|CastRegen:10	
42196	Timberheart Dreamcatcher	26	ok		crafted					4	Crafted · Enchanting	Crafted	SpellPower:26	SpellPower:26	
58231	Penchant of Humility	35	ok		rep					4	Reputation · Argent Dawn	Argent Dawn	Healing:26|MP5:9	Healing:26|MP5:9	
58254	Miniature Astrolabium	11.2	ok		rep					3	Reputation · Shen'dralar	Shen'dralar	Spirit:13|Arcane:16|MP5:6	Spirit:13|Arcane:16|MP5:6	
61527	Breath of Solnius	34.4	ok		es					4	Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Spirit:11|Healing:30	Spirit:11|Healing:30	
61531	Glowing Black Pearl	38	ok		rare					3	Rare spawn · Margon the Mighty	Rare spawn	Healing:33|MP5:5	Healing:33|MP5:5	
83563	Pearl of the Tides	38	ok		rep					4	Event · Abyssal Council	Abyssal Council	SpellPower:32|MP5:6	SpellPower:32|MP5:6	
833	Lifestone	0	ok		rare					4	World drop	Rare spawn			
17082	Shard of the Flame	0	ok		mc					4	Molten Core	MC	Stamina:16	Stamina:16	
17902	Stormpike Insignia Rank 4	0	ok		rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17903	Stormpike Insignia Rank 5	0	ok		rep					3	Reputation · Stormpike Guard	Stormpike Guard	Dodge:1	Dodge:1	
17904	Stormpike Insignia Rank 6	0	ok		rep					4	Reputation · Stormpike Guard	Stormpike Guard	Dodge:2	Dodge:2	
17907	Frostwolf Insignia Rank 4	0	ok		rep					3	Reputation · Frostwolf Clan	Frostwolf Clan	Dodge:1	Dodge:1	
17908	Frostwolf Insignia Rank 5	0	ok		rep					3	Reputation · Frostwolf Clan	Frostwolf Clan	Dodge:1	Dodge:1	
17909	Frostwolf Insignia Rank 6	0	ok		rep					4	Reputation · Frostwolf Clan	Frostwolf Clan	Dodge:2	Dodge:2	
18406	Onyxia Blood Talisman	0	ok		ony					4	Onyxia's Lair	Ony	Defense:7	Defense:7	
19287	Darkmoon Card: Heroism	0	ok		dungeon					4	Dire Maul (North)	Dire Maul (North)			
19290	Darkmoon Card: Twisting Nether	0	ok		dungeon					4	Scholomance	Scholomance			
19955	Wushoolay's Charm of Nature	0	ok		zg					4	Zul'Gurub	ZG			
20636	Hibernation Crystal	0	ok		wbl					4	World boss	World boss			
21326	Defender of the Timbermaw	0	ok		crafted					4	Reputation · Timbermaw Hold Felwood	Crafted			
21625	Scarab Brooch	0	ok		aq40					4	Temple of Ahn'Qiraj	AQ40			
22678	Talisman of Ascendance	0	ok		rep					4	Reputation · Argent Dawn	Argent Dawn			
33211	Smuggled First War Insignia	18.2	ok		pvp					3	PvP · Blood Ring	Honor	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
33284	Claw of the Befouler	0	ok		th					4	Timbermaw Hold	Timbermaw Hold			
55135	Shard of Leyflow	14	ok		dungeon					4	Stormwind Vault	Stormwind Vault	MP5:14	MP5:14	
61059	Mossheart's Heart	0	ok		dungeon					3	The Black Morass	The Black Morass	Armor:145	Armor:145	
61263	Tooth of the Packlord	0	ok		kara10					3	Lower Karazhan Halls	K10			
#R
#S	2H Weapon	1
19356	Staff of the Shadow Flame	121.7	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:29|Spirit:18|SpellCrit:2|SpellPower:84	Intellect:29|Spirit:18|SpellCrit:2|SpellPower:84	
20581	Staff of Rampant Growth	110	ok		wbl					4	World boss · Taerar	Taerar	Intellect:16|Healing:90|MP5:12	Intellect:16|Healing:90|MP5:12	
61185	Dawnstone Hammer	106.7	ok		crafted					4	Crafted · Blacksmithing	Crafted	Intellect:25|Spirit:13|SpellCrit:1|Healing:81	Intellect:25|Spirit:13|SpellCrit:1|Healing:81	
61454	Rod of Resuscitation	98.5	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Intellect:23|Healing:77|MP5:10	Intellect:23|Healing:77|MP5:10	
19355	Shadow Wing Focus Staff	94.8	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Intellect:32|Spirit:17|SpellHit:1|SpellPower:72	Intellect:32|Spirit:17|SpellHit:1|SpellPower:72	
18842	Staff of Dominance	83.6	ok		mc					4	Molten Core · Golemagg	MC	Intellect:34|Spirit:14|SpellCrit:1|SpellPower:53	Intellect:34|Spirit:14|SpellCrit:1|SpellPower:53	
20069	Ironbark Staff	74	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:200|Intellect:10|SpellCrit:2|SpellPower:53	Armor:200|Intellect:10|SpellCrit:2|SpellPower:53	
61567	Timewarper's Staff	70.9	ok		dungeon					3	Black Morass · Trash	Black Morass	Intellect:15|Spirit:11|Healing:59	Intellect:15|Spirit:11|Healing:59	
22406	Redemption	70.8	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Spirit:12|Healing:66	Spirit:12|Healing:66	
17113	Amberseal Keeper	66	ok		world					4	World boss · Kazzak	Kazzak	Intellect:20|MP5:12|SpellPower:44	Intellect:20|MP5:12|SpellPower:44	
19909	Will of Arlokk	60	ok		zg					4	Zul'Gurub · Arlokk	ZG	Spirit:35|Healing:46	Spirit:35|Healing:46	
55366	Spire of Channeled Power	59.4	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Intellect:16|Spirit:16|SpellCrit:1|Healing:37	Intellect:16|Spirit:16|SpellCrit:1|Healing:37	
11932	Guiding Stave of Wisdom	57	ok		dungeon					3	Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Spirit:10|Healing:53	Spirit:10|Healing:53	
21188	Fist of Cenarius	56	check		rep					4	Reputation · Cenarion Circle	Cenarion Circle	SpellPower:40|SpellCrit:2	SpellPower:40|SpellCrit:2	
80542	Quel'dorei Cleric's Staff	55.2	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:12|Spirit:13|Healing:44	Intellect:12|Spirit:13|Healing:44	
80642	Revantusk Mender's Cane	55.2	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:12|Spirit:13|Healing:44	Intellect:12|Spirit:13|Healing:44	
55365	Rudeus' Focusing Cane	50.2	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:15|Intellect:24|Spirit:13|SpellHit:1|SpellPower:33	Stamina:15|Intellect:24|Spirit:13|SpellHit:1|SpellPower:33	
22394	Staff of Metanoia	47.7	ok		dungeon					3	Scholomance · Jandice Barov	Scholomance	Intellect:15|Spirit:13|Healing:35	Intellect:15|Spirit:13|Healing:35	
22631	Atiesh, Greatstaff of the Guardian	324.8	ok		aq40					5	Temple of Ahn'Qiraj · C Thun	AQ40	Stamina:28|Intellect:28|Spirit:27|SpellDmg:150|Healing:300	Stamina:28|Intellect:28|Spirit:27|SpellDmg:150|Healing:300	
55348	Kirel'narak, the Death Sentence	222	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Intellect:34|SpellPower:180|SpellCrit:2|MP5:9	Intellect:34|SpellPower:180|SpellCrit:2|MP5:9	
22801	Spire of Twilight	207	ok		naxx					4	Naxxramas · Thaddius	Naxx	Stamina:30|Intellect:38|MP5:10|Healing:178	Stamina:30|Intellect:38|MP5:10|Healing:178	
61208	Staff of the Dreamer	172.3	ok		es					4	Emerald Sanctum · Solnius 1	ES	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	Intellect:25|Spirit:32|Healing:134|Haste:1|CastRegen:5|MP5:5	
21275	Blessed Qiraji Augur Staff	170	ok		aq40					4	Temple of Ahn'Qiraj · Skeram	AQ40	Intellect:24|Healing:143|MP5:15	Intellect:24|Healing:143|MP5:15	
22799	Soulseeker	157.5	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:30|Intellect:31|SpellPower:126|SpellCrit:2|SpellPen:25	Stamina:30|Intellect:31|SpellPower:126|SpellCrit:2|SpellPen:25	
22800	Brimstone Staff	136	ok		naxx					4	Naxxramas · Loatheb	Naxx	Stamina:31|Intellect:30|SpellHit:2|SpellPower:113|SpellCrit:1	Stamina:31|Intellect:30|SpellHit:2|SpellPower:113|SpellCrit:1	
21273	Blessed Qiraji Acolyte Staff	100.5	ok		aq40					4	Temple of Ahn'Qiraj · Skeram	AQ40	Intellect:33|SpellPower:76|SpellHit:2|SpellCrit:1	Intellect:33|SpellPower:76|SpellHit:2|SpellCrit:1	
18534	Rod of the Ogre Magi	40.8	ok		dungeon						Dire Maul (North) · TRIBUTERUN	Dire Maul (North)	Intellect:14|Spirit:7|SpellCrit:1|SpellPower:23	Intellect:14|Spirit:7|SpellCrit:1|SpellPower:23	
873	Staff of Jordan	35.9	ok		rare						World drop	Rare spawn	Intellect:11|Spirit:11|SpellPower:26	Intellect:11|Spirit:11|SpellPower:26	
18717	Hammer of the Grand Crusader	38.6	ok		dungeon						Stratholme · Balnazzar	Stratholme	Intellect:26|Spirit:9|Healing:22	Intellect:26|Spirit:9|Healing:22	
33902	Strategist's Destroyer	52	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Stamina:25|Intellect:24|SpellCrit:1|SpellPower:32	
33904	Strategist's War Staff	69.3	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Stamina:36|Intellect:23|Spirit:17|SpellPower:51	
12532	Spire of the Stoneshaper	8.5	ok		dungeon					3	Blackrock Depths · Trash Mobs-Blackrock Depths	Blackrock Depths	Stamina:20|Intellect:17	Stamina:20|Intellect:17	
13000	Staff of Hale Magefire	21.3	ok		rare					3	World drop	Rare spawn	Intellect:25|Spirit:22	Intellect:25|Spirit:22	
13047	Twig of the World Tree	4.8	ok		rare					3	World drop	Rare spawn	Strength:14|Stamina:21|Spirit:12	Strength:14|Stamina:21|Spirit:12	
13161	Trindlehaven Staff	26.5	ok		dungeon					3	Lower Blackrock Spire · Overlord Wyrmthalak	LBRS	Stamina:12|Intellect:25|SpellPower:14	Stamina:12|Intellect:25|SpellPower:14	
13937	Headmaster's Charge	8	ok		dungeon					4	Scholomance · Darkmaster Gandling	Scholomance	Stamina:30|Spirit:20	Stamina:30|Spirit:20	
18311	Quel'dorei Channeling Rod	20.2	ok		dungeon					3	Dire Maul (East) · Lethtendris	Dire Maul (East)	Stamina:8|Intellect:18|Spirit:8|MP5:8	Stamina:8|Intellect:18|Spirit:8|MP5:8	
18803	Finkle's Lava Dredger	96	ok		mc					4	Molten Core · Majordomo Executus	MC	Stamina:25|Intellect:24|Healing:84|AP:210	Stamina:25|Intellect:24|Healing:84|AP:210	
19101	Whiteout Staff	23	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:25|Intellect:16|SpellPower:15	Stamina:25|Intellect:16|SpellPower:15	
19102	Crackling Staff	23	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:25|Intellect:16|SpellPower:15	Stamina:25|Intellect:16|SpellPower:15	
19357	Herald of Woe	18	ok		bwl					4	Blackwing Lair · Flamegor	BWL	Strength:31|Agility:17|Stamina:22|Intellect:20|AP:224|Haste:1	Strength:31|Agility:17|Stamina:22|Intellect:20|AP:224|Haste:1	
19566	Advisor's Gnarled Staff	37	ok		pvp					3	PvP · Warsong Gulch	Honor	Stamina:21|Intellect:10|SpellPower:32	Stamina:21|Intellect:10|SpellPower:32	
19570	Lorekeeper's Staff	37	ok		pvp					3	PvP · Warsong Gulch	Honor	Stamina:21|Intellect:10|SpellPower:32	Stamina:21|Intellect:10|SpellPower:32	
19884	Jin'do's Judgement	46	ok		zg					4	Zul'Gurub · Jin'do the Hexxer	ZG	Stamina:10|Intellect:10|SpellHit:2|MP5:14|SpellPower:27	Stamina:10|Intellect:10|SpellHit:2|MP5:14|SpellPower:27	
20258	Zulian Ceremonial Staff	40	ok		zg					3	Zul'Gurub · Trash Mobs-Zul'Gurub	ZG	Stamina:13|Intellect:16|SpellPower:32	Stamina:13|Intellect:16|SpellPower:32	
20654	Amethyst War Staff	38.5	ok		rep					3	Event · Abyssal Council	Abyssal Council	Stamina:6|Intellect:9|SpellPower:34	Stamina:6|Intellect:9|SpellPower:34	
21128	Staff of the Qiraji Prophets	86.2	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Stamina:21|Intellect:22|Spirit:8|SpellPower:72	Stamina:21|Intellect:22|Spirit:8|SpellPower:72	
21452	Staff of the Ruins	85.1	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian the Unscarred	AQ20	Stamina:24|Intellect:23|Spirit:14|SpellPower:60|SpellCrit:1|SpellHit:1	Stamina:24|Intellect:23|Spirit:14|SpellPower:60|SpellCrit:1|SpellHit:1	
21703	Hammer of Ji'zhi	41	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Strength:16|Stamina:26|Intellect:22|SpellPower:30	Strength:16|Stamina:26|Intellect:22|SpellPower:30	
21806	Gavel of Qiraji Authority	33	ok		aq20					3	Ruins of Ahn'Qiraj · Captain Qeez	AQ20	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	
22208	Lavastone Hammer	26	ok		dungeon					3	Blackrock Depths · Magmus	Blackrock Depths	Strength:10|Stamina:14|Intellect:12|SpellPower:20	Strength:10|Stamina:14|Intellect:12|SpellPower:20	
22333	Hammer of Divine Might	34.5	ok		dungeon					3	Scholomance · Kormok	Scholomance	Stamina:13|Intellect:15|SpellPower:27	Stamina:13|Intellect:15|SpellPower:27	
22335	Lord Valthalak's Staff of Command	35	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Stamina:11|Intellect:10|SpellPower:30|SpellHit:1	Stamina:11|Intellect:10|SpellPower:30|SpellHit:1	
22809	Maul of the Redeemed Crusader	58	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Stamina:29|Intellect:20|Haste:1|SpellPower:40	Stamina:29|Intellect:20|Haste:1|SpellPower:40	
23124	Staff of Balzaphon	44.8	ok		dungeon					3	Stratholme · Balzaphon	Stratholme	Stamina:8|Intellect:10|Spirit:7|SpellPower:29|SpellCrit:1	Stamina:8|Intellect:10|Spirit:7|SpellPower:29|SpellCrit:1	
33075	Staff of Cleansing Vapors	159	ok		bwl					4	Blackwing Lair · Ezzel Darkbrewer	BWL	Stamina:19|Intellect:18|Spirit:40|Healing:134	Stamina:19|Intellect:18|Spirit:40|Healing:134	
33148	Alar'tar, Born from Hope	107.6	ok		rep					4	Reputation · Draenei Exiles	Draenei Exiles	Stamina:20|Intellect:20|Spirit:14|Healing:92	Stamina:20|Intellect:20|Spirit:14|Healing:92	
33152	Prestor's Rod of Command	102	ok		ony					4	Onyxia's Lair · Broodcommander Axelus	Ony	Stamina:25|Intellect:28|SpellCrit:1|SpellPower:80	Stamina:25|Intellect:28|SpellCrit:1|SpellPower:80	
33268	Beacon of the Emerald Dream	141	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Stamina:18|Intellect:20|Spirit:25|Healing:121|CastRegen:6	Stamina:18|Intellect:20|Spirit:25|Healing:121|CastRegen:6	
55060	Grandstaff of the Shen'dralar Elder	90.2	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:21|Intellect:16|Spirit:18|Healing:75	Stamina:21|Intellect:16|Spirit:18|Healing:75	
55504	Anchor of the Wavecutter	37.5	ok		world					4	World boss · Cla'ckora	Cla'ckora	Strength:13|Intellect:11|Hit:1|SpellPower:32	Strength:13|Intellect:11|Hit:1|SpellPower:32	
60383	Fleetmaster's Cane	21.9	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Agility:9|Stamina:7|Intellect:27|Spirit:21	Agility:9|Stamina:7|Intellect:27|Spirit:21	
60418	Sealbreaker Staff	34.2	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Intellect:14|Spirit:8|SpellPower:24|SpellPen:20	Intellect:14|Spirit:8|SpellPower:24|SpellPen:20	
60546	Doomcaller Staff	17.9	ok		dungeon					3	Hateforge Quarry · Har'gesh Doomcaller	Hateforge Quarry	Intellect:11|Spirit:31	Intellect:11|Spirit:31	
61031	Riftweaver	38.2	ok		dungeon					3	The Black Morass · Antnormi	The Black Morass	Stamina:10|Intellect:12|Spirit:8|SpellHit:1|SpellPower:29	Stamina:10|Intellect:12|Spirit:8|SpellHit:1|SpellPower:29	
61264	Ansirem's Runeweaver	30	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Armor:275|Stamina:16|SpellPower:30	Armor:275|Stamina:16|SpellPower:30	
80541	Quel'dorei Magister's Staff	36.5	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	
80641	Revantusk Mystic's Staff	36.5	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	
81375	Staff of the Lost Druid	8	ok		rare					3	Rare spawn · Mallon The Moontouched	Rare spawn	Stamina:14|Intellect:16|Arcane:34|Nature:34	Stamina:14|Intellect:16|Arcane:34|Nature:34	
83262	Scarlet Wanderer's Hammer	26	ok		rare					3	Rare spawn · Crusader Larsarius	Rare spawn	Strength:18|Stamina:8|Intellect:12|Healing:20	Strength:18|Stamina:8|Intellect:12|Healing:20	
83471	Staff of Alarus	45	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Intellect:18|Spirit:25|Healing:26	Intellect:18|Spirit:25|Healing:26	
13249	Argent Crusader	19	ok		dungeon					3	Stratholme	Stratholme	Stamina:6|Intellect:30|Spirit:10	Stamina:6|Intellect:30|Spirit:10	
33278	Maw of Gluttony	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	Stamina:20	Stamina:20	
60333	Azshara Keeper's Staff	10	ok		dungeon					3	Dire Maul (West)	Dire Maul (West)	Intellect:20|Arcane:20	Intellect:20|Arcane:20	
#R
#S	1H Weapon	1
19360	Lok'amir il Romathis	96.2	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:18|Spirit:8|SpellPower:84	Intellect:18|Spirit:8|SpellPower:84	
19347	Claw of Chromaggus	76.5	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Intellect:17|SpellPower:64|MP5:4	Intellect:17|SpellPower:64|MP5:4	
19890	Jin'do's Hexxer	63.5	ok		zg					4	Zul'Gurub · Jindo	ZG	Intellect:9|Healing:51|SpellCrit:1	Intellect:9|Healing:51|SpellCrit:1	
17070	Fang of the Mystics	57	ok		world					4	World boss · Azuregos	Azuregos	Intellect:10|SpellCrit:1|MP5:4|SpellPower:40	Intellect:10|SpellCrit:1|MP5:4|SpellPower:40	
20070	Sageclaw	48	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	
20214	Mindfang	48	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	
19965	Wushoolay's Poker	37	ok		zg					3	Zul'Gurub · Wushoolay	ZG	Healing:31|MP5:6	Healing:31|MP5:6	
19903	Fang of Venoxis	36.4	ok		zg					4	Zul'Gurub · Venoxis	ZG	Intellect:8|Spirit:6|SpellPower:24|MP5:6	Intellect:8|Spirit:6|SpellPower:24|MP5:6	
17105	Aurastone Hammer	35	ok		mc					4	Molten Core · Garr	MC	Intellect:10|MP5:5|SpellPower:25	Intellect:10|MP5:5|SpellPower:25	
22713	Zulian Scepter of Rites	34	ok		zg					3	Zul'Gurub · Shared	ZG	Stamina:9|Intellect:8|Healing:26|MP5:4	Stamina:9|Intellect:8|Healing:26|MP5:4	
80532	Quel'dorei Cleric's Hammer	33	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:4|Healing:31	Intellect:4|Healing:31	
80632	Revantusk Mender's Scepter	33	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:4|Healing:31	Intellect:4|Healing:31	
11923	The Hammer of Grace	31	ok		dungeon					3	Blackrock Depths · Tomb	Blackrock Depths	Healing:31	Healing:31	
18878	Sorcerous Dagger	28.5	ok		mc					4	Molten Core · Lucifron	MC	Intellect:17|SpellPower:20	Intellect:17|SpellPower:20	
22315	Hammer of Revitalization	26	ok		dungeon					3	Dire Maul (East) · Isalien	Dire Maul (East)	Stamina:5|Healing:26	Stamina:5|Healing:26	
22688	Verimonde's Last Resort	23	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Stamina:7|Intellect:8|SpellPower:19	Stamina:7|Intellect:8|SpellPower:19	
80529	Quel'dorei Magister's Channeling Blade	18.5	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:7|SpellPower:12|MP5:3	Intellect:7|SpellPower:12|MP5:3	
80629	Revantusk Mystic's Chanting Blade	18.5	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:7|SpellPower:12|MP5:3	Intellect:7|SpellPower:12|MP5:3	
23056	Hammer of the Twisting Nether	251.5	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:8|Intellect:11|Healing:238|MP5:8	Stamina:8|Intellect:11|Healing:238|MP5:8	
21839	Scepter of the False Prophet	199.5	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Stamina:10|Intellect:19|Healing:187|MP5:3	Stamina:10|Intellect:19|Healing:187|MP5:3	
22942	The Widow's Embrace	189.6	ok		naxx					4	Naxxramas · Grand Widow Faerlina	Naxx	Intellect:12|Spirit:14|Healing:178	Intellect:12|Spirit:14|Healing:178	
55128	Comet Signaller	147.5	ok		kara40					4	Tower of Karazhan · Kruul	K40	Intellect:15|SpellPower:140|SpellPen:10	Intellect:15|SpellPower:140|SpellPen:10	
55120	Al'Kazeth, Claw of Ruptured Elements	147.3	ok		kara40					4	Tower of Karazhan · Rupturan	K40	Intellect:13|Spirit:12|SpellPower:128|SpellHit:1|SpellCrit:1	Intellect:13|Spirit:12|SpellPower:128|SpellHit:1|SpellCrit:1	
21523	Fang of Korialstrasz	133.2	ok		aq40					4	Temple of Ahn'Qiraj · 	AQ40	Intellect:14|Spirit:13|Healing:121	Intellect:14|Spirit:13|Healing:121	
61651	Jadestone Mallet	116.2	ok		es					4	Quest: The Claw of Erennius	ES	Intellect:10|Spirit:13|Healing:106	Intellect:10|Spirit:13|Healing:106	
22988	The End of Dreams	106.5	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Intellect:13|SpellPower:95|AP:322|MP5:5	Intellect:13|SpellPower:95|AP:322|MP5:5	
7721	Hand of Righteousness	18.2	ok		dungeon						Scarlet Monastery · Whitemane	Scarlet Monastery	Spirit:8|Healing:15	Spirit:8|Healing:15	
18321	Energetic Rod	16.5	ok		dungeon						Dire Maul (East) · Alzzin	Dire Maul (East)	Intellect:5|SpellPower:14	Intellect:5|SpellPower:14	
33912	Physician's Battle Mace	100	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:14|Intellect:8|Healing:92|MP5:4	
33915	Strategist's Spellblade	63	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:14|Intellect:8|SpellCrit:1|SpellPower:51	
2243	Hand of Edward the Odd	10.5	ok		rare					4	World drop	Rare spawn	Intellect:13|Spirit:10	Intellect:13|Spirit:10	
11922	Blood-etched Blade	6	ok		dungeon					3	Blackrock Depths · Summoner's Tomb	Blackrock Depths	Stamina:12|SpellPower:6	Stamina:12|SpellPower:6	
13028	Bludstone Hammer	4.8	ok		rare					3	World drop	Rare spawn	Stamina:5|Spirit:12	Stamina:5|Spirit:12	
13360	Gift of the Elven Magi	13	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Stamina:5|Intellect:10|SpellPower:8	Stamina:5|Intellect:10|SpellPower:8	
13964	Witchblade	18	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Intellect:8|SpellPower:14	Intellect:8|SpellPower:14	
18048	Mastersmith's Hammer	16.5	ok		dungeon					3	Upper Blackrock Spire · Goraluk Anvilcrack	UBRS	Intellect:5|SpellPower:14	Intellect:5|SpellPower:14	
20666	Hardened Steel Warhammer	14	ok		rep					3	Event · Abyssal Council	Abyssal Council	Stamina:10|Intellect:6|Healing:11	Stamina:10|Intellect:6|Healing:11	
20720	Dark Whisper Blade	19	ok		rare					3	World drop	Rare spawn	Stamina:6|SpellPower:19	Stamina:6|SpellPower:19	
21466	Stinger of Ayamiss	47.5	ok		aq20					4	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Stamina:9|Intellect:7|SpellCrit:1|SpellPower:36	Stamina:9|Intellect:7|SpellCrit:1|SpellPower:36	
21802	The Lost Kris of Zedd	22	ok		aq20					3	Ruins of Ahn'Qiraj · Trash Mobs-Ruins of Ahn'Qiraj	AQ20	Stamina:6|SpellCrit:1|SpellPower:14	Stamina:6|SpellCrit:1|SpellPower:14	
22266	Flarethorn	2.5	ok		dungeon					3	Blackrock Depths · Gorosh the Dervish	Blackrock Depths	Intellect:5	Intellect:5	
22803	Midnight Haze	101	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Stamina:20|Intellect:12|SpellPower:95	Stamina:20|Intellect:12|SpellPower:95	
33130	Crackling Earthfury Claw	60.6	ok		rep					4	Reputation · Earthen Ring	Earthen Ring	Spirit:14|SpellPower:47|SpellCrit:1	Spirit:14|SpellPower:47|SpellCrit:1	
33283	Fang of the First Called	69.5	ok		th					4	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Stamina:11|Intellect:11|SpellPower:64	Stamina:11|Intellect:11|SpellPower:64	
55555	Ivonor, Maiden's Mallet	159.5	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Stamina:10|Intellect:9|Healing:143|MP5:4|SpellCrit:1	Stamina:10|Intellect:9|Healing:143|MP5:4|SpellCrit:1	
60410	Willbreaker	2	ok		dungeon					3	Stormwind Vault · Black Bride	Stormwind Vault	Strength:4|Agility:3|Intellect:4|AP:20	Strength:4|Agility:3|Intellect:4|AP:20	
61022	Dagger of the Currents	2	ok		dungeon					3	The Black Morass · Time-Lord Epochronos	The Black Morass	Stamina:5|Nature:14|MP5:2	Stamina:5|Nature:14|MP5:2	
61566	Windchanneler	3	ok		dungeon					3	The Black Morass · Trash Mobs-The Black Morass	The Black Morass	Intellect:6|Nature:21	Intellect:6|Nature:21	
84500	Lucid Nightmare	49.4	ok		es					4	Emerald Sanctum · Trash Mobs-Emerald Sanctum	ES	Intellect:10|Spirit:11|SpellPower:40|SpellHit:1	Intellect:10|Spirit:11|SpellPower:40|SpellHit:1	
6660	Julie's Dagger	0	ok		rare					3	World drop	Rare spawn			
21407	Mace of Unending Life	45.5	ok		aq20					4	Ruins of Ahn'Qiraj	AQ20	Armor:50|Strength:9|Agility:7|Stamina:10|Intellect:11|Dodge:1|SpellPower:40|AP:196	Armor:50|Strength:9|Agility:7|Stamina:10|Intellect:11|Dodge:1|SpellPower:40|AP:196	
61278	Vampiric Kris	0	ok		kara10					3	Lower Karazhan Halls	K10	Agility:7	Agility:7	
65004	Ornate Bloodstone Dagger	0	ok		pvp					4	PvP · Blood Ring	Honor			
#R
#S	Off-hand	1
83480	Tome of Infalliable Truth	55.5	ok		wbl					4	World boss · Ostarius	Ostarius	Intellect:9|Healing:51	Intellect:9|Healing:51	
19312	Lei of the Lifegiver	48.6	ok		pvp					4	PvP · Battleground reputation	Honor	Spirit:9|Healing:40|MP5:5	Spirit:9|Healing:40|MP5:5	
51778	Lost Crusader's Artifact	45.6	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Intellect:6|Spirit:4|Healing:29|SpellCrit:1|MP5:4	Intellect:6|Spirit:4|Healing:29|SpellCrit:1|MP5:4	
18523	Brightly Glowing Stone	37	ok		dungeon					3	Dire Maul (North) · King Gordok	Dire Maul (North)	Stamina:7|Healing:37	Stamina:7|Healing:37	
19366	Master Dragonslayer's Orb	35	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:14|SpellPower:28	Intellect:14|SpellPower:28	
20582	Trance Stone	34.1	ok		wbl					4	World boss · Taerar	Taerar	Stamina:9|Intellect:9|Spirit:9|SpellPower:26	Stamina:9|Intellect:9|Spirit:9|SpellPower:26	
80540	Quel'dorei Cleric's Tome	33.2	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:12|Spirit:13|Healing:22	Intellect:12|Spirit:13|Healing:22	
80640	Revantusk Mender's Mojo	33.2	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:12|Spirit:13|Healing:22	Intellect:12|Spirit:13|Healing:22	
19315	Therazane's Touch	33	ok		pvp					4	PvP · Battleground reputation	Honor	SpellPower:33	SpellPower:33	
22319	Tome of Divine Right	32.5	ok		dungeon					3	Lower Blackrock Spire · Grayhoof	LBRS	Intellect:5|Healing:26|MP5:4	Intellect:5|Healing:26|MP5:4	
21185	Earthcalm Orb	31	check		rep					4	Reputation · Cenarion Circle	Cenarion Circle	Intellect:10|MP5:8|Healing:18	Intellect:10|MP5:8|Healing:18	
19922	Arlokk's Hoodoo Stick	30	ok		zg					3	Zul'Gurub · Arlokk	ZG	Stamina:8|SpellCrit:1|Healing:22	Stamina:8|SpellCrit:1|Healing:22	
61268	Sigil of the Brood	30	ok		kara10					4	Lower Karazhan Halls · Brood Queen Araxxna	K10	Intellect:8|SpellPower:18|SpellCrit:1	Intellect:8|SpellPower:18|SpellCrit:1	
83261	Tome of the First Scripture	28.2	ok		rare					3	Rare spawn · Crusader Larsarius	Rare spawn	Armor:10|Intellect:10|Spirit:3|Healing:22	Armor:10|Intellect:10|Spirit:3|Healing:22	
11928	Thaurissan's Royal Scepter	26	ok		dungeon					3	Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Spirit:10|Healing:22	Spirit:10|Healing:22	
55361	Empowered Domination Rod	25.5	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:11|SpellPower:20	Intellect:11|SpellPower:20	
19891	Jin'do's Bag of Whammies	23.5	ok		zg					4	Zul'Gurub · Jindo	ZG	Intellect:11|SpellPower:18|SpellHit:1	Intellect:11|SpellPower:18|SpellHit:1	
80539	Quel'dorei Magister's Focus	22	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:10|SpellPower:15|MP5:2	Intellect:10|SpellPower:15|MP5:2	
55350	Censer of Soulwarding	84	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Spirit:15|Healing:70|MP5:8	Spirit:15|Healing:70|MP5:8	
23048	Sapphiron's Right Eye	71	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Intellect:10|Healing:62|MP5:4	Intellect:10|Healing:62|MP5:4	
23029	Noth's Frigid Heart	66.2	ok		naxx					4	Naxxramas · Noth the Plaguebringer	Naxx	Intellect:10|Spirit:8|Healing:53|MP5:5	Intellect:10|Spirit:8|Healing:53|MP5:5	
21666	Sartura's Might	59	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Intellect:6|Healing:51|MP5:5	Intellect:6|Healing:51|MP5:5	
23049	Sapphiron's Left Eye	38	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Stamina:12|Intellect:8|SpellPower:26|SpellCrit:1|SpellHit:1	Stamina:12|Intellect:8|SpellPower:26|SpellCrit:1|SpellHit:1	
21471	Talon of Furious Concentration	33	ok		aq20					4	Ruins of Ahn'Qiraj · Moam	AQ20	Intellect:8|SpellPower:21|SpellCrit:1	Intellect:8|SpellPower:21|SpellCrit:1	
21597	Royal Scepter of Vek'lor	32.5	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Intellect:9|SpellCrit:1|SpellHit:1|SpellPower:20	Intellect:9|SpellCrit:1|SpellHit:1|SpellPower:20	
22937	Gem of Nerubis	30	ok		naxx					4	Naxxramas · Anub Rekhan	Naxx	Stamina:14|Intellect:10|SpellPen:10|SpellPower:25	Stamina:14|Intellect:10|SpellPen:10|SpellPower:25	
9393	Beacon of Hope	23.6	ok		dungeon						Uldaman · Trash	Uldaman	Spirit:4|Healing:22	Spirit:4|Healing:22	
33916	Strategist's Tome of Destruction	27	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:15|Intellect:14|SpellPower:20	
33917	Physician's Tome of Mending	40.7	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:13|Intellect:13|Spirit:13|Healing:29	
4696	Lapidis Tankard of Tidesippe	8.9	ok		rare					3	World drop	Rare spawn	Intellect:5|Spirit:16	Intellect:5|Spirit:16	
11935	Magmus Stone	1.6	ok		dungeon					3	Blackrock Depths · Magmus	Blackrock Depths	Stamina:7|Spirit:4	Stamina:7|Spirit:4	
13261	Globe of D'sak	8	ok		dungeon					3	Lower Blackrock Spire · Spirestone Lord Magus	LBRS	Stamina:5|Intellect:16	Stamina:5|Intellect:16	
13353	Book of the Dead	11.5	ok		dungeon					4	Stratholme · Balnazzar	Stratholme	Stamina:8|Intellect:15|Spirit:10	Stamina:8|Intellect:15|Spirit:10	
13385	Tome of Knowledge	7.2	ok		dungeon					3	Stratholme · Archivist Galford	Stratholme	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8	
17067	Ancient Cornerstone Grimoire	11.9	ok		ony					4	Onyxia's Lair · Onyxia	Ony	Stamina:10|Intellect:15|Spirit:11	Stamina:10|Intellect:15|Spirit:11	
18695	Spellbound Tome	9.7	ok		dungeon					3	Scholomance · Ras Frostwhisper	Scholomance	Stamina:6|Intellect:17|Spirit:3	Stamina:6|Intellect:17|Spirit:3	
19142	Fire Runed Grimoire	33	ok		mc					4	Molten Core · Magmadar	MC	Stamina:12|Intellect:8|SpellPower:29	Stamina:12|Intellect:8|SpellPower:29	
19308	Tome of Arcane Domination	3	ok	A	pvp					4	PvP · Battleground reputation	Honor	Arcane:34|MP5:3	Arcane:34|MP5:3	
19310	Tome of the Ice Lord	4.5	ok	A	rep					4	Reputation · Stormpike Guard	Stormpike Guard	Intellect:9	Intellect:9	
22253	Tome of the Lost	21.5	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Stamina:6|Intellect:7|SpellPower:18	Stamina:6|Intellect:7|SpellPower:18	
22329	Scepter of Interminable Focus	17	ok		dungeon					3	Stratholme · Sothos & Jarien	Stratholme	SpellPower:9|SpellHit:1|SpellCrit:1	SpellPower:9|SpellHit:1|SpellCrit:1	
22994	Digested Hand of Power	16	ok		naxx					4	Naxxramas · Gluth	Naxx	Stamina:6|Intellect:8|MP5:12	Stamina:6|Intellect:8|MP5:12	
23156	Blackwood's Thigh	15.5	ok		dungeon					3	Scholomance · Lord Blackwood	Scholomance	Stamina:12|Intellect:13|SpellPower:9	Stamina:12|Intellect:13|SpellPower:9	
33260	Sliver of Corrupted Draenethyst	39	ok		th					3	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Stamina:10|Haste:1|Healing:31	Stamina:10|Haste:1|Healing:31	
33282	Fluctuating Rod	18.2	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
33300	Cenarius' Teachings	40	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Intellect:8|SpellPower:36	Intellect:8|SpellPower:36	
55038	Fallen Heroes' Hymnal	27.7	ok	A	rep					3	Reputation · Wildhammer Clan	Wildhammer Clan	Intellect:9|Spirit:8|Healing:20	Intellect:9|Spirit:8|Healing:20	
55362	Orb of Clairvoyance	29.4	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Stamina:8|Intellect:6|Spirit:6|Healing:24	Stamina:8|Intellect:6|Spirit:6|Healing:24	
58213	Smoldaris’ Fractured Eye	4	ok		mc					4	Molten Core · Smoldaris	MC	Stamina:11|Intellect:8|SpellHit:2	Stamina:11|Intellect:8|SpellHit:2	
60387	Sivaxis Tundra Shard	3.2	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Stamina:6|Spirit:8|SpellHit:1	Stamina:6|Spirit:8|SpellHit:1	
60417	Skull of Tham	22.6	ok		dungeon					3	Stormwind Vault · Tham'Grarr	Stormwind Vault	Intellect:8|Spirit:9|SpellPower:15	Intellect:8|Spirit:9|SpellPower:15	
60803	Claw of Darkness	9.5	ok		dungeon					3	Karazhan Crypt · Trash Mobs-Karazhan Crypt	Karazhan Crypt	Intellect:5|Spirit:10|MP5:3	Intellect:5|Spirit:10|MP5:3	
61025	Pyreflame Lantern	4.8	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Spirit:12	Spirit:12	
80639	Revantusk Mystic's Hex Skull	22	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:10|SpellPower:15|MP5:2	Intellect:10|SpellPower:15|MP5:2	
81125	Inquisitor's Orb	9.2	ok		dungeon					3	Stratholme · Malor the Zealous	Stratholme	Intellect:8|Spirit:13	Intellect:8|Spirit:13	
83453	Tome of Shivering Secrets	6	ok		dungeon					3	Karazhan Crypt · Archlich Enkhraz	Karazhan Crypt	Intellect:12	Intellect:12	
83482	Distress Signal Pulser	17	ok		wbl					4	World boss · Ostarius	Ostarius	Stamina:8|Intellect:12|SpellHit:2|SpellPower:11	Stamina:8|Intellect:12|SpellHit:2|SpellPower:11	
84509	Emerald Rod	18	ok		es					4	Emerald Sanctum · Trash Mobs-Emerald Sanctum	ES	Intellect:12|Spirit:10|MP5:8	Intellect:12|Spirit:10|MP5:8	
15805	Penelope's Rose	9.9	ok		dungeon					3	Scholomance	Scholomance	Stamina:10|Intellect:11|Spirit:11	Stamina:10|Intellect:11|Spirit:11	
33142	Draenethyst Scepter	0	ok		rep					3	Reputation · Draenei Exiles	Draenei Exiles			
33327	Branch of the Emerald Expanse	56.3	ok		th					4	Timbermaw Hold	Timbermaw Hold	Intellect:13|Spirit:12|Healing:42|MP5:3	Intellect:13|Spirit:12|Healing:42|MP5:3	
#R
#S	Idol	1
22398	Idol of Rejuvenation		ok		dungeon					3	Lower Blackrock Spire · Grayhoof	LBRS			
22399	Idol of Health		ok		aq40					4	Temple of Ahn'Qiraj · Viscidus	AQ40			
23004	Idol of Longevity		ok		naxx					4	Naxxramas · Instructor Razuvious	Naxx			
#R
]]
OG_DATA.parts.ench_resto = [[
#G	Head
19789	Prophetic Aura	28	ok			Healing:24|MP5:4|Stamina:10
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
19787	Presence of Sight	18	ok			SpellPower:18|SpellHit:1
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	4	ok			Intellect:8
11649	Lesser Arcanum of Voracity (spirit)	3.2	ok			Spirit:8
#G	Neck/Ring
56010	Beautiful Diamond Gemstone	12	ok			Healing:12
56001	Gleaming Jade Gemstone	7	ok			Healing:7
56007	Shining Sapphire Gemstone	3	ok			Intellect:6
56112	Ancient Dwarven Gemstone	3	ok			SpellPower:3
56077	Resurged Topaz Gemstone	2	ok			MP5:2
#G	Shoulders
23547	Resilience of the Scourge	36	ok			Healing:31|MP5:5
20078	Zandalar Signet of Serenity	33	ok			Healing:33
23545	Power of the Scourge	23	ok			SpellPower:15|SpellCrit:1
20076	Zandalar Signet of Mojo	18	ok			SpellPower:18
#G	Cloak
	Enchant Cloak - Subtlety		ok			
#G	Chest
	Enchant Chest - Greater Stats	3.6	ok			Intellect:4|Spirit:4|Stamina:4
	Enchant Chest - Mighty Mana		ok			
	Enchant Chest - Major Mana		ok			
#G	Wrists
	Enchant Bracer - Healing Power	24	ok			Healing:24
	Enchant Bracer - Mana Regeneration	4	ok			MP5:4
	Enchant Bracer - Superior Spirit	3.6	ok			Spirit:9
	Enchant Bracer - Greater Intellect	3.5	ok			Intellect:7
#G	Gloves
	Enchant Gloves - Healing Power	30	ok			Healing:30
	Enchant Gloves - Minor Haste	8	ok			Haste:1
#G	Waist
151	Truesilver Belt Buckle	8	ok			Healing:8
61785	Dreamsteel Belt Buckle	5	ok			Intellect:10
42203	Ceremonial Belt Buckle	2	ok			Intellect:4
#G	Legs
19789	Prophetic Aura	28	ok			Healing:24|MP5:4|Stamina:10
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
19787	Presence of Sight	18	ok			SpellPower:18|SpellHit:1
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	4	ok			Intellect:8
11649	Lesser Arcanum of Voracity (spirit)	3.2	ok			Spirit:8
#G	Boots
	Enchant Boots - Greater Spirit	4.8	ok			Spirit:12
	Enchant Boots - Major Intellect	4.5	ok			Intellect:9
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Superior Stamina		ok			Stamina:15
#G	2H Weapon
	Enchant Weapon - Healing Power	55	ok			Healing:55
	Enchant 2H Weapon - Major Intellect	4.5	ok			Intellect:9
	Enchant 2H Weapon - Major Spirit	3.6	ok			Spirit:9
#G	1H Weapon
	Enchant Weapon - Healing Power	55	ok			Healing:55
	Enchant Weapon - Mighty Intellect	11	ok			Intellect:22
	Enchant Weapon - Mighty Spirit	8	ok			Spirit:20
]]
OG_DATA.parts.sheet_bal = [[
#S	Head	1
83530	Turban of Veiled Mists	90.58	ok		wbl					4	World boss · Ostarius	Ostarius	Armor:93|Intellect:22|SpellPower:39|SpellHit:2	Armor:93|Intellect:22|SpellPower:39|SpellHit:2	
19375	Mish'undare, Circlet of the Mind Flayer	77.1	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:102|Intellect:24|Spirit:9|SpellPower:35|SpellCrit:2	Armor:102|Intellect:24|Spirit:9|SpellPower:35|SpellCrit:2	
60724	Dalarani Conjurer's Hat	70.98	ok	A	rep					4	Reputation · Dalaran	Dalaran	Armor:87|Intellect:30|SpellHit:2|SpellCrit:1	Armor:87|Intellect:30|SpellHit:2|SpellCrit:1	
19999	Bloodvine Goggles	63.78	ok		crafted					3	Crafted · Engineering	Crafted	Armor:75|SpellHit:2|SpellCrit:1|MP5:9	Armor:75|SpellHit:2|SpellCrit:1|MP5:9	
51777	Necromancer's Visage	57.89	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:166|Intellect:18|SpellPower:30|SpellHit:1	Armor:166|Intellect:18|SpellPower:30|SpellHit:1	
22267	Spellweaver's Turban	55.89	ok		dungeon					3	Upper Blackrock Spire · Drakkisath	UBRS	Armor:73|Intellect:18|SpellPower:28|SpellHit:1	Armor:73|Intellect:18|SpellPower:28|SpellHit:1	
61187	Intricate Gyroscope Goggles	55.2	ok		crafted					4	Crafted · Engineering	Crafted	Armor:80|Agility:18|Intellect:15|Haste:2|SpellPower:25	Armor:80|Agility:18|Intellect:15|Haste:2|SpellPower:25	
56064	Mastercrafted Diamond Crown	55.09	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:80|Intellect:24|SpellHit:1|SpellPower:24|MP5:7	Armor:80|Intellect:24|SpellHit:1|SpellPower:24|MP5:7	
56060	Crown of Molten Ascension	53	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:82|Intellect:11|Haste:2|SpellPower:24	Armor:82|Intellect:11|Haste:2|SpellPower:24	
61252	Red Hat of Destruction	52.5	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	Armor:78|Intellect:15|SpellPower:14|SpellCrit:2	Armor:78|Intellect:15|SpellPower:14|SpellCrit:2	
65102	Hood of Delusional Power	47.6	ok		wbl					4	World boss · Lethon	Lethon	Armor:94|Stamina:18|Intellect:20|MP5:8|SpellPower:40	Armor:94|Stamina:18|Intellect:20|MP5:8|SpellPower:40	
83428	Bloody Gladiator's Circlet	46.2	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:133|Intellect:24|SpellCrit:1|SpellPower:22	Armor:133|Intellect:24|SpellCrit:1|SpellPower:22	
19886	The Hexxer's Cover	44	ok		zg					3	Zul'Gurub · Jindo	ZG	Armor:81|Intellect:10|SpellPower:41	Armor:81|Intellect:10|SpellPower:41	
61039	Timeless Artificier's Optics	37.49	ok		dungeon					3	Black Morass · Antnormi	Black Morass	Armor:157|Stamina:17|Hit:1|SpellHit:1|SpellPower:15|AP:30	Armor:157|Stamina:17|Hit:1|SpellHit:1|SpellPower:15|AP:30	
18727	Crimson Felt Hat	33.2	ok		dungeon					3	Stratholme · Magistrate Barthilas	Stratholme	Armor:68|Intellect:8|Spirit:8|SpellPower:30	Armor:68|Intellect:8|Spirit:8|SpellPower:30	
60489	Cap of the Cow Savant	32.3	ok		wbl					4	World boss · Cow King	Cow King	Armor:60|Intellect:21|SpellPower:26	Armor:60|Intellect:21|SpellPower:26	
60419	Necrolyte's Visage	32.2	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:75|Intellect:14|SpellPower:28	Armor:75|Intellect:14|SpellPower:28	
83472	Cover of the Necromancer	31.7	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Armor:74|Spirit:17|SpellPower:30	Armor:74|Spirit:17|SpellPower:30	
61701	Wraps of the Transmogrified	30	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Armor:306|SpellPower:30	Armor:306|SpellPower:30	
60540	The Creator's Goggles	28.49	ok		dungeon					3	Hateforge Quarry · Engineer Figgles	Hateforge Quarry	Armor:62|Intellect:20|SpellHit:1	Armor:62|Intellect:20|SpellHit:1	
22407	Helm of the New Moon	28.1	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Armor:139|Stamina:14|Intellect:13|Spirit:12|SpellPower:23	Armor:139|Stamina:14|Intellect:13|Spirit:12|SpellPower:23	
16900	Stormrage Cover	26.7	ok		ony					4	Onyxia's Lair · 	Ony	Armor:183|Intellect:31|Spirit:12|MP5:6|SpellPower:15|Healing:15	Armor:183|Intellect:31|Spirit:12|MP5:6|SpellPower:15|Healing:15	
41077	Yshgo'lar, Cowl of Fanatical Devotion	119.28	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:108|Intellect:22|Spirit:17|SpellPower:32|SpellCrit:2|SpellHit:2	Armor:108|Intellect:22|Spirit:17|SpellPower:32|SpellCrit:2|SpellHit:2	
47362	Genesis Helm	74.4	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:192|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	Armor:192|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	
23035	Preceptor's Hat	58.2	ok		naxx					4	Naxxramas · Heigan the Unclean	Naxx	Armor:102|Stamina:18|Intellect:24|SpellPower:51	Armor:102|Stamina:18|Intellect:24|SpellPower:51	
23032	Glacial Headdress	24.3	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:102|Stamina:20|Intellect:21|SpellPower:18	Armor:102|Stamina:20|Intellect:21|SpellPower:18	
21472	Dustwind Turban	18.5	ok		aq20					4	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:86|Spirit:15|Healing:31|SpellCrit:1	Armor:86|Spirit:15|Healing:31|SpellCrit:1	
21517	Gnomish Turban of Psychic Might	11.1	ok		aq40					4	Temple of Ahn'Qiraj · AQ Opening Quest Chain	AQ40	Armor:93|Intellect:31|MP5:9	Armor:93|Intellect:31|MP5:9	
55105	Bishop's Reverence	11.1	ok		kara40					4	Tower of Karazhan · King	K40	Armor:108|Intellect:23|Spirit:32|Healing:84|MP5:5	Armor:108|Intellect:23|Spirit:32|Healing:84|MP5:5	
21484	Helm of Regrowth	9.4	ok		aq20					3	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Armor:162|Intellect:28|Spirit:10|Healing:22	Armor:162|Intellect:28|Spirit:10|Healing:22	
10041	Dreamweave Circlet	22.2	ok		crafted						Crafted · Tailoring	Crafted	Armor:58|Spirit:12|SpellPower:21	Armor:58|Spirit:12|SpellPower:21	
33548	Tactician's Dragonhide Helmet	41.7	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:158|Stamina:23|Intellect:18|Spirit:13|SpellCrit:1|SpellPower:18	
13390	The Postmaster's Band	22.5	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:70|Stamina:10|Intellect:25|Spirit:10|SpellPower:14	Armor:70|Stamina:10|Intellect:25|Spirit:10|SpellPower:14	
16834	Cenarion Helm	21.7	ok		mc					4	Molten Core · Garr	MC	Armor:163|Stamina:26|Intellect:28|Spirit:13|SpellPower:12|Healing:11	Armor:163|Stamina:26|Intellect:28|Spirit:13|SpellPower:12|Healing:11	
18490	Insightful Hood	22.4	ok		dungeon					3	Dire Maul (North) · Cho'Rush the Observer	Dire Maul (North)	Armor:139|Stamina:12|Intellect:15|Spirit:9|SpellCrit:1|Healing:33	Armor:139|Stamina:12|Intellect:15|Spirit:9|SpellCrit:1|Healing:33	
18526	Crown of the Ogre King	23.5	ok		dungeon					3	Dire Maul (North) · King Gordok	Dire Maul (North)	Armor:73|Stamina:16|Intellect:18|Spirit:11|SpellCrit:1	Armor:73|Stamina:16|Intellect:18|Spirit:11|SpellCrit:1	
20628	Deviate Growth Cap	23.7	ok		wbl					4	World boss · Lethon	Lethon	Armor:332|Stamina:19|Intellect:17|Healing:64|MP5:8|SpellCrit:1	Armor:332|Stamina:19|Intellect:17|Healing:64|MP5:8|SpellCrit:1	
22225	Dragonskin Cowl	22.5	ok		dungeon					3	Upper Blackrock Spire · Gyth	UBRS	Armor:69|Stamina:12|Intellect:15|SpellPower:18	Armor:69|Stamina:12|Intellect:15|SpellPower:18	
22757	Sylvan Crown	18	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:80|Stamina:10|SpellPower:18	Armor:80|Stamina:10|SpellPower:18	
33261	Crown of Draenic Corruption	77.05	ok		th					4	Timbermaw Hold · Ormanos the Cracked	Timbermaw Hold	Armor:94|Stamina:23|Intellect:24|SpellCrit:1|Haste:1|SpellPower:40	Armor:94|Stamina:23|Intellect:24|SpellCrit:1|Haste:1|SpellPower:40	
33343	Earth Warder's Visage	43.2	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:88|Intellect:16|SpellPower:37|MP5:7	Armor:88|Intellect:16|SpellPower:37|MP5:7	
51740	Crown of Skittering Shadows	23	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:84|Stamina:22|Intellect:16|Spirit:12|SpellCrit:1	Armor:84|Stamina:22|Intellect:16|Spirit:12|SpellCrit:1	
55518	Cosmic Headdress	24.2	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:88|Stamina:21|Intellect:14|SpellPower:20	Armor:88|Stamina:21|Intellect:14|SpellPower:20	
60408	Crown of Lost Memories	23.3	ok		dungeon					3	Stormwind Vault · Black Bride	Stormwind Vault	Armor:75|Intellect:15|Spirit:18|Healing:37|SpellCrit:1	Armor:75|Intellect:15|Spirit:18|Healing:37|SpellCrit:1	
80850	Circlet of the Living Volcano	22.9	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Armor:70|Stamina:10|Intellect:18|Spirit:5|SpellCrit:1	Armor:70|Stamina:10|Intellect:18|Spirit:5|SpellCrit:1	
21353	Genesis Circlet	74.4	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:192|Stamina:16|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	Armor:192|Stamina:16|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5	
22109	Moonheart Cowl	47.5	ok		dungeon					4	Scholomance	Scholomance	Armor:150|Stamina:15|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:24	Armor:150|Stamina:15|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:24	
33095	Spellpower Goggles Xtreme Plus+	51	ok		bwl					4	Blackwing Lair	BWL	Armor:96|SpellPower:51	Armor:96|SpellPower:51	
33380	Guile of the Stag	61.69	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:94|Stamina:22|Intellect:19|Spirit:15|SpellPower:32|SpellHit:1	Armor:94|Stamina:22|Intellect:19|Spirit:15|SpellPower:32|SpellHit:1	
47330	Cenarion Circlet	46.6	ok		mc					4	Molten Core	MC	Armor:163|Stamina:11|Intellect:23|Spirit:17|SpellCrit:1|SpellPower:21	Armor:163|Stamina:11|Intellect:23|Spirit:17|SpellCrit:1|SpellPower:21	
47346	Stormrage Circlet	62.49	ok		ony					4	Onyxia's Lair	Ony	Armor:183|Stamina:19|Intellect:29|Spirit:13|SpellHit:1|SpellPower:30	Armor:183|Stamina:19|Intellect:29|Spirit:13|SpellHit:1|SpellPower:30	
47372	Dreamwalker Circlet	100.28	ok		naxx					4	Naxxramas	Naxx	Armor:205|Stamina:23|Intellect:27|Spirit:22|SpellPower:28|SpellHit:2|SpellCrit:1	Armor:205|Stamina:23|Intellect:27|Spirit:22|SpellPower:28|SpellHit:2|SpellCrit:1	
47396	Circlet of the Talon	102.6	ok		kara40					4	Tower of Karazhan	K40	Armor:209|Stamina:25|Intellect:29|Spirit:29|SpellCrit:3|SpellPower:40	Armor:209|Stamina:25|Intellect:29|Spirit:29|SpellCrit:3|SpellPower:40	
82950	X-51 Arcane Ocular Implants	22.5	ok		dungeon					3	The Black Morass	The Black Morass	Armor:75|Stamina:18|Intellect:15|Spirit:10|SpellCrit:1	Armor:75|Stamina:18|Intellect:15|Spirit:10|SpellCrit:1	
#R
#S	Neck	1
18814	Choker of the Fire Lord	36.1	ok		mc					4	Molten Core · Ragnaros	MC	Intellect:7|SpellPower:34	Intellect:7|SpellPower:34	
22403	Diana's Pearl Necklace	33.89	ok		dungeon					3	Stratholme · Cannon Master Willey	Stratholme	Stamina:8|Intellect:8|SpellHit:1|SpellPower:9	Stamina:8|Intellect:8|SpellHit:1|SpellPower:9	
19876	Soul Corrupter's Necklace	28.09	ok		zg					4	Zul'Gurub · Hakkar	ZG	Intellect:16|Spirit:8|SpellHit:1	Intellect:16|Spirit:8|SpellHit:1	
56072	Pendant of Instability	25.7	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Haste:2	Haste:2	
55496	Polychromatic Pearl Necklace	23.4	ok		world					4	World boss · Clackora	Clackora	Stamina:12|Intellect:10|MP5:2|SpellPower:20	Stamina:12|Intellect:10|MP5:2|SpellPower:20	
22657	Amulet of the Dawn	23.3	ok		rep					4	Reputation · Argent Dawn	Argent Dawn	Intellect:11|SpellPower:20	Intellect:11|SpellPower:20	
12103	Star of Mystaria	23.29	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Spirit:8|SpellHit:1	Spirit:8|SpellHit:1	
19426	Orb of the Darkmoon	22.8	ok		rep					4	Reputation · Darkmoon Faire	Darkmoon Faire	Stamina:11|Spirit:8|SpellPower:22	Stamina:11|Spirit:8|SpellPower:22	
19923	Jeklik's Opaline Talisman	22.6	ok		zg					3	Zul'Gurub · Jeklik	ZG	SpellPower:22|MP5:3	SpellPower:22|MP5:3	
17109	Choker of Enlightenment	22	ok		mc					4	Molten Core · Lucifron	MC	Intellect:10|Spirit:10|SpellPower:18	Intellect:10|Spirit:10|SpellPower:18	
23125	Chains of the Lich	22	ok		dungeon					3	Stratholme · Balzaphon	Stratholme	SpellPower:22	SpellPower:22	
60412	Blackteeth Necklace	21.4	ok		dungeon					3	Stormwind Vault · Volkan Cruelblade	Stormwind Vault	Intellect:12|Spirit:8|SpellCrit:1	Intellect:12|Spirit:8|SpellCrit:1	
18317	Tempest Talisman	19.7	ok		dungeon					3	Dire Maul (East) · Hydro	Dire Maul (East)	Intellect:7|Spirit:6|SpellCrit:1	Intellect:7|Spirit:6|SpellCrit:1	
83233	Charm of Dark Domination	14.6	ok		wbl					4	World boss · Concavius	Concavius	Agility:12|Intellect:12|SpellPower:11	Agility:12|Intellect:12|SpellPower:11	
83484	Desert Wind Talisman	12.85	ok		wbl					4	World boss · Ostarius	Ostarius	Agility:15|Stamina:15|Crit:1|Haste:1	Agility:15|Stamina:15|Crit:1|Haste:1	
81374	Trickster's Necklace	11.9	ok		rare					4	Rare spawn · Xalvic Blackclaw	Rare spawn	Intellect:13|SpellPower:8	Intellect:13|SpellPower:8	
61270	Pendant of Shadra's Chosen	11.28	ok		kara10					4	Lower Karazhan Halls · Brood Queen Araxxna	K10	Stamina:13|Nature:24	Stamina:13|Nature:24	
61012	Shard of Eternity	11.2	ok		rep					4	Reputation · Wardens of Time	Wardens of Time	Armor:30|Agility:8|Intellect:8|Spirit:8|SpellPower:8|Healing:11|Defense:5	Armor:30|Agility:8|Intellect:8|Spirit:8|SpellPower:8|Healing:11|Defense:5	
51045	Toxic Talisman	10.62	ok		dungeon					3	Hateforge Quarry · Har'gesh Doomcaller	Hateforge Quarry	Intellect:9|Nature:16|MP5:2	Intellect:9|Nature:16|MP5:2	
18289	Barbed Thorn Necklace	9.79	ok		dungeon					3	Dire Maul (East) · Trash Mobs-Dire Maul (East)	Dire Maul (East)	Stamina:7|Intellect:6|Nature:17	Stamina:7|Intellect:6|Nature:17	
19371	Pendant of the Fallen Dragon	5.4	ok		bwl					4	Blackwing Lair · Vaelastrasz	BWL	Intellect:12|MP5:9	Intellect:12|MP5:9	
41330	Pendant of Arcane Radiance	5.3	ok		crafted					2	Crafted · Jewelcrafting	Crafted	Arcane:10	Arcane:10	
22943	Malice Stone Pendant	51.2	ok		naxx					4	Naxxramas · Grand Widow Faerlina	Naxx	Intellect:8|SpellPower:28|SpellPen:13	Intellect:8|SpellPower:28|SpellPen:13	
23057	Gem of Trapped Innocents	51.1	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:9|Intellect:7|SpellPower:15|SpellCrit:2	Stamina:9|Intellect:7|SpellPower:15|SpellCrit:2	
21608	Amulet of Vek'nilash	45.5	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Intellect:5|SpellPower:27|SpellCrit:1	Intellect:5|SpellPower:27|SpellCrit:1	
61193	Verdant Eye Necklace	32	ok		es					4	Emerald Sanctum · Solnius 1	ES	SpellPower:32|CastRegen:5	SpellPower:32|CastRegen:5	
21504	Charm of the Shifting Sands	28.6	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Intellect:12|SpellPower:25	Intellect:12|SpellPower:25	
55097	Choker of Chromatic Power	18.2	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Strength:13|Agility:13|Intellect:13|Spirit:13|SpellPower:13	Strength:13|Agility:13|Intellect:13|Spirit:13|SpellPower:13	
21678	Necklace of Purity	11.9	ok		aq40					4	Temple of Ahn'Qiraj · Battleguard Sartura	AQ40	Intellect:13|SpellPower:8	Intellect:13|SpellPower:8	
55112	Pendant of Forgiven Mistakes	7.9	ok		kara40					4	Tower of Karazhan · Echo	K40	Intellect:21|Healing:44|MP5:8	Intellect:21|Healing:44|MP5:8	
14558	Lady Maye's Pendant	5.6	ok		rare						World drop	Rare spawn	Intellect:14|Spirit:10|Healing:29|MP5:2	Intellect:14|Spirit:10|Healing:29|MP5:2	
1443	Jeweled Amulet of Cainwyn	16.4	ok		rare						World drop	Rare spawn	Intellect:18|SpellPower:11	Intellect:18|SpellPower:11	
13141	Tooth of Gnarr	4.8	ok		dungeon						Upper Blackrock Spire · Drakkisath	UBRS	Intellect:14|MP5:3	Intellect:14|MP5:3	
35007	Battlekeeper's Insignia	3	ok		pvp	pT			2,500 honor		Hall of Legends · Akogg Tuskblood · 2500 Honor Points	Honor		Stamina:23|Intellect:10	
33238	Karrsh's Memento	24	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	SpellPower:24|CastRegen:4	SpellPower:24|CastRegen:4	
58221	Flameseeker Necklace	21.2	ok		rep					3	Reputation · Thorium Brotherhood	Thorium Brotherhood	Intellect:14|SpellCrit:1	Intellect:14|SpellCrit:1	
61522	Choker of the Emerald Lord	50.49	ok		es					4	Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Hit:1|SpellHit:1|SpellPower:28	Hit:1|SpellHit:1|SpellPower:28	
80853	Thunderstruck Talisman	9.93	ok		rep					3	Event · Elemental Invasion	Elemental Invasion	Nature:19|MP5:5	Nature:19|MP5:5	
17782	Talisman of Binding Shard	0	ok		mc					5	Molten Core	MC	Strength:13|Agility:5|Stamina:8	Strength:13|Agility:5|Stamina:8	
22149	Beads of Ogre Mojo	16.6	ok		dungeon					3	Lower Blackrock Spire	LBRS	Stamina:7|Intellect:12|SpellPower:13	Stamina:7|Intellect:12|SpellPower:13	
47401	Pendant of the Talon	75.3	ok		kara40					4	Tower of Karazhan	K40	Stamina:6|Intellect:11|SpellPower:22|SpellCrit:2|SpellPen:10	Stamina:6|Intellect:11|SpellPower:22|SpellCrit:2|SpellPen:10	
56063	Talisman of Hinderance	0	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:12	Stamina:12	
60564	Empowered Power Core	1	ok		dungeon					3	Hateforge Quarry	Hateforge Quarry	CastRegen:5|MP5:5	CastRegen:5|MP5:5	
61703	Talisman of the Dreamshaper	18.4	ok		dungeon					3	Dire Maul (East)	Dire Maul (East)	Stamina:6|Intellect:8|SpellPower:16	Stamina:6|Intellect:8|SpellPower:16	
#R
#S	Shoulders	1
61360	Dreamthread Mantle	43.6	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:72|Intellect:19|Spirit:5|SpellPower:19|MP5:7|SpellCrit:1	Armor:72|Intellect:19|Spirit:5|SpellPower:19|MP5:7|SpellCrit:1	
51787	Spaulders of Insight	42.69	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:150|Intellect:14|Spirit:8|SpellHit:1|SpellPower:14|MP5:6	Armor:150|Intellect:14|Spirit:8|SpellHit:1|SpellPower:14|MP5:6	
84601	Grass of Eternity	40.05	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Armor:72|Spirit:12|Haste:1|SpellPower:26	Armor:72|Spirit:12|Haste:1|SpellPower:26	
19370	Mantle of the Blackwing Cabal	38.8	ok		bwl					4	Blackwing Lair · Razorgore	BWL	Armor:84|Intellect:16|SpellPower:34	Armor:84|Intellect:16|SpellPower:34	
15096	Runic Leather Shoulders	30.6	ok		crafted					2	Crafted · Leatherworking	Crafted	Armor:119|Intellect:12|SpellPower:11|SpellPen:10	Armor:119|Intellect:12|SpellPower:11|SpellPen:10	
83448	Amice of the Webweaver	29.49	ok		dungeon					3	Karazhan Crypt · Hivaxxis	Karazhan Crypt	Armor:68|Intellect:20|Spirit:10|SpellHit:1	Armor:68|Intellect:20|Spirit:10|SpellHit:1	
20060	Highlander's Lizardhide Shoulders	25.1	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	
20175	Defiler's Lizardhide Shoulders	25.1	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	Armor:219|Stamina:18|Intellect:17|SpellPower:20|CastRegen:5	
18681	Burial Shawl	24.8	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:65|Intellect:16|SpellPower:20	Armor:65|Intellect:16|SpellPower:20	
16902	Stormrage Pauldrons	23.1	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:169|Intellect:21|Spirit:10|MP5:4|SpellPower:15|Healing:15	Armor:169|Intellect:21|Spirit:10|MP5:4|SpellPower:15|Healing:15	
18720	Shroud of the Nathrezim	22.8	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Armor:67|Intellect:16|Spirit:10|SpellCrit:1	Armor:67|Intellect:16|Spirit:10|SpellCrit:1	
83427	Bloody Gladiator's Amice	21.1	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:136|Intellect:13|SpellPower:16|MP5:6	Armor:136|Intellect:13|SpellPower:16|MP5:6	
61027	Epaulets of the Forgotten Past	21	ok		dungeon					3	Black Morass · Antnormi	Black Morass	Armor:70|Intellect:8|SpellPower:18|MP5:3	Armor:70|Intellect:8|SpellPower:18|MP5:3	
83293	Pillager's Amice	19.7	ok		crafted					2	Crafted · Tailoring	Crafted	Armor:55|Intellect:9|SpellCrit:1	Armor:55|Intellect:9|SpellCrit:1	
16836	Cenarion Spaulders	18.8	ok		mc					4	Molten Core · Geddon	MC	Armor:150|Intellect:20|Spirit:10|MP5:4|SpellPower:11|Healing:7	Armor:150|Intellect:20|Spirit:10|MP5:4|SpellPower:11|Healing:7	
18528	Cyclone Spaulders	18.2	ok		dungeon					3	Dire Maul (North) · TRIBUTERUN	Dire Maul (North)	Armor:129|Intellect:11|Spirit:9|SpellPower:14	Armor:129|Intellect:11|Spirit:9|SpellPower:14	
16980	Flarecore Mantle	18	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:76|Stamina:14|SpellPower:18	Armor:76|Stamina:14|SpellPower:18	
22412	Thuzadin Mantle	17.4	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:67|Stamina:11|Intellect:18|SpellPower:12	Armor:67|Stamina:11|Intellect:18|SpellPower:12	
13867	Runecloth Shoulders	16.5	ok		crafted					2	Crafted · Tailoring	Crafted	Armor:59|Intellect:11|Spirit:12|SpellPower:12	Armor:59|Intellect:11|Spirit:12|SpellPower:12	
81361	Dampener's Pauldrons	16.39	ok		rare					3	Rare spawn · Tarangos	Rare spawn	Armor:129|Intellect:14|Arcane:23	Armor:129|Intellect:14|Arcane:23	
55126	Mantle of the Drifting Stars	79.89	ok		kara40					4	Tower of Karazhan · Rupturan	K40	Armor:196|Intellect:18|SpellPower:35|SpellCrit:1|SpellHit:1	Armor:196|Intellect:18|SpellPower:35|SpellCrit:1|SpellHit:1	
22983	Rime Covered Mantle	59.6	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:94|Intellect:12|SpellPower:39|SpellCrit:1	Armor:94|Intellect:12|SpellPower:39|SpellCrit:1	
61214	Mantle of the Wakener	56.09	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:166|Intellect:14|Spirit:14|SpellPower:28|SpellHit:1	Armor:166|Intellect:14|Spirit:14|SpellPower:28|SpellHit:1	
47368	Genesis Shoulderpads	49.7	ok		aq40					4	Temple of Ahn'Qiraj · Viscidus	AQ40	Armor:172|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	Armor:172|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	
21468	Mantle of Maz'Nadir	26.2	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:78|Stamina:11|Intellect:15|Spirit:7|SpellPower:21	Armor:78|Stamina:11|Intellect:15|Spirit:7|SpellPower:21	
22968	Glacial Mantle	16	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Armor:94|Stamina:18|SpellPower:16	Armor:94|Stamina:18|SpellPower:16	
55512	Forgotten Hide Pauldrons	7.9	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:202|Intellect:19|Spirit:22|Healing:73	Armor:202|Intellect:19|Spirit:22|Healing:73	
21694	Ternary Mantle	7.1	ok		aq40					4	Temple of Ahn'Qiraj · Trio	AQ40	Armor:86|Intellect:17|Spirit:20|Healing:44	Armor:86|Intellect:17|Spirit:20|Healing:44	
11624	Kentic Amice	18.5	ok		dungeon						Blackrock Depths · High Interrogator Gerstahn	Blackrock Depths	Armor:56|Intellect:13|Spirit:6|SpellPower:14	Armor:56|Intellect:13|Spirit:6|SpellPower:14	
33549	Tactician's Dragonhide Epaulets	21.3	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:146|Stamina:18|Intellect:15|Spirit:8|SpellPower:16	
11685	Splinthide Shoulders	12	ok		dungeon					3	Blackrock Depths · Eviscerator	Blackrock Depths	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	Armor:118|Strength:11|Stamina:10|Intellect:10|SpellPower:9	
13013	Elder Wizard's Mantle	17	ok		rare					3	World drop	Rare spawn	Armor:60|Intellect:20|SpellPower:11	Armor:60|Intellect:20|SpellPower:11	
13185	Sunderseer Mantle	14.2	ok		dungeon					3	Lower Blackrock Spire · Crystal Fang	LBRS	Armor:65|Stamina:4|Intellect:17|Spirit:11|SpellPower:8	Armor:65|Stamina:4|Intellect:17|Spirit:11|SpellPower:8	
19059	Argent Shoulders	15.8	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:132|Stamina:20|Spirit:8|SpellPower:15	Armor:132|Stamina:20|Spirit:8|SpellPower:15	
20686	Abyssal Cloth Amice	22.49	ok		rep					3	Event · Abyssal Council	Abyssal Council	Armor:72|SpellHit:1	Armor:72|SpellHit:1	
22758	Sylvan Shoulders	7	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:74|Stamina:18|SpellPower:7	Armor:74|Stamina:18|SpellPower:7	
33274	Moonblessed Spaulders	29.4	ok		th					3	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Armor:159|Stamina:6|Intellect:14|Spirit:12|SpellPower:24|CastRegen:3	Armor:159|Stamina:6|Intellect:14|Spirit:12|SpellPower:24|CastRegen:3	
55519	Cosmic Mantle	14	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:82|Stamina:22|SpellPower:14	Armor:82|Stamina:22|SpellPower:14	
21354	Genesis Mantle	49.7	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:172|Stamina:13|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	Armor:172|Stamina:13|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10	
22112	Moonheart Spaulders	23.7	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:129|Stamina:12|Intellect:15|Spirit:12|SpellPower:18	Armor:129|Stamina:12|Intellect:15|Spirit:12|SpellPower:18	
33381	Burden of the Stag	58.89	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:87|Stamina:20|Intellect:18|SpellPower:14|SpellHit:1|SpellCrit:1	Armor:87|Stamina:20|Intellect:18|SpellPower:14|SpellHit:1|SpellCrit:1	
47331	Cenarion Mantle	40.29	ok		mc					4	Molten Core	MC	Armor:150|Stamina:6|Intellect:18|Spirit:14|SpellHit:1|SpellPower:11	Armor:150|Stamina:6|Intellect:18|Spirit:14|SpellHit:1|SpellPower:11	
47347	Stormrage Mantle	48.5	ok		bwl					4	Blackwing Lair	BWL	Armor:169|Stamina:14|Intellect:22|Spirit:9|SpellCrit:1|SpellPower:24	Armor:169|Stamina:14|Intellect:22|Spirit:9|SpellCrit:1|SpellPower:24	
47363	Genesis Spaulders	23.9	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:172|Stamina:12|Intellect:16|Spirit:21|SpellCrit:1|Healing:35	Armor:172|Stamina:12|Intellect:16|Spirit:21|SpellCrit:1|Healing:35	
47373	Dreamwalker Mantle	55.09	ok		naxx					4	Naxxramas	Naxx	Armor:186|Stamina:12|Intellect:18|Spirit:12|SpellPower:26|SpellHit:1	Armor:186|Stamina:12|Intellect:18|Spirit:12|SpellPower:26|SpellHit:1	
47397	Mantle of the Talon	71.15	ok		kara40					4	Tower of Karazhan	K40	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	Armor:196|Stamina:11|Intellect:19|Spirit:16|SpellCrit:1|SpellPower:34|Haste:1	
#R
#S	Cloak	1
19857	Cloak of Consumption	48.49	ok		zg					4	Zul'Gurub · Hakkar	ZG	Armor:52|Intellect:10|SpellPower:23|SpellHit:1	Armor:52|Intellect:10|SpellPower:23|SpellHit:1	
60549	Shawl of End Times	37.8	ok		dungeon					3	Hateforge Quarry · Hargesh Doomcaller	Hateforge Quarry	Armor:41|SpellPen:13|SpellCrit:1	Armor:41|SpellPen:13|SpellCrit:1	
83456	Shroud of the Archlich	36	ok		dungeon					3	Karazhan Crypt · Archlich Enkhraz	Karazhan Crypt	Armor:47|Intellect:10|SpellCrit:1|SpellPen:10	Armor:47|Intellect:10|SpellCrit:1|SpellPen:10	
19378	Cloak of the Brood Lord	32.2	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:63|Intellect:14|SpellPower:28	Armor:63|Intellect:14|SpellPower:28	
51730	Shawl of Nerubian Silk	31.6	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:65|Intellect:12|SpellPower:28	Armor:65|Intellect:12|SpellPower:28	
22330	Shroud of Arcane Mastery	25.79	ok		dungeon					3	Blackrock Depths · Theldren	Blackrock Depths	Armor:43|Stamina:10|Intellect:11|SpellHit:1	Armor:43|Stamina:10|Intellect:11|SpellHit:1	
22711	Cloak of the Hakkari Worshipers	24.8	ok		zg					3	Zul'Gurub · Shared	ZG	Armor:48|Stamina:6|Intellect:6|SpellPower:23	Armor:48|Stamina:6|Intellect:6|SpellPower:23	
18496	Heliotrope Cloak	20	ok		dungeon					3	Dire Maul (North) · Guard Mol'dar	Dire Maul (North)	Armor:43|Intellect:10|SpellCrit:1	Armor:43|Intellect:10|SpellCrit:1	
50430	Magic-infused Cloak	19.7	ok		dungeon					3	Black Morass · Time Lord Epochronos	Black Morass	Armor:48|Intellect:10|Spirit:7|SpellPower:16	Armor:48|Intellect:10|Spirit:7|SpellPower:16	
17078	Sapphiron Drape	19.1	ok		ony					4	Onyxia's Lair · 	Ony	Armor:55|Intellect:17|SpellPower:14	Armor:55|Intellect:17|SpellPower:14	
18350	Amplifying Cloak	18	ok		dungeon					2	Dire Maul (West) · Magister Kalendris	Dire Maul (West)	Armor:39|SpellPower:18	Armor:39|SpellPower:18	
18509	Chromatic Cloak	17	ok		dungeon					4	Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:48|Stamina:10|SpellCrit:1	Armor:48|Stamina:10|SpellCrit:1	
61544	Shawl of the Magician	16.3	ok		rare					3	Rare spawn · Letashaz	Rare spawn	Armor:39|Intellect:5|Spirit:8|SpellPower:14	Armor:39|Intellect:5|Spirit:8|SpellPower:14	
83465	Shroud of Haunted Torment	16	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Armor:46|SpellPower:16|CastRegen:5	Armor:46|SpellPower:16|CastRegen:5	
61593	Shadow Silk Cloak	15	ok		dungeon					3	Stormwind Vault · Trash Mobs-Stormwind Vault	Stormwind Vault	Armor:45|SpellPower:15|Defense:6	Armor:45|SpellPower:15|Defense:6	
80506	Quel'dorei Hero's Cloak	14.7	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	
80606	Revantusk Hero's Cloak	14.7	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	Armor:45|Strength:9|Agility:9|Intellect:9|SpellPower:12	
19086	Stormpike Sage's Cloak	14	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:43|Stamina:11|SpellPower:14	Armor:43|Stamina:11|SpellPower:14	
19085	Frostwolf Advisor's Cloak	14	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:43|Stamina:11|SpellPower:14	Armor:43|Stamina:11|SpellPower:14	
61010	Wing of the Time-Lord	12.85	ok		rep					4	Reputation · Wardens of Time	Wardens of Time	Armor:50|Strength:11|Agility:11|Stamina:8|Haste:1	Armor:50|Strength:11|Agility:11|Stamina:8|Haste:1	
51732	Silken Mantle of Dying Hope	5.2	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:165|Intellect:10|Spirit:10|Healing:31|MP5:6	Armor:165|Intellect:10|Spirit:10|Healing:31|MP5:6	
12968	Frostweaver Cape	4.8	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:45|Intellect:12|Spirit:12	Armor:45|Intellect:12|Spirit:12	
23050	Cloak of the Necropolis	68.79	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Armor:68|Intellect:11|SpellPower:26|SpellCrit:1|SpellHit:1	Armor:68|Intellect:11|SpellPower:26|SpellCrit:1|SpellHit:1	
55118	Kum'isha's Tattered Drape	55.79	ok		kara40					4	Tower of Karazhan · Sanv Tas'dal	K40	Armor:70|Intellect:11|SpellPower:30|SpellHit:1	Armor:70|Intellect:11|SpellPower:30|SpellHit:1	
22731	Cloak of the Devoured	55.49	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:66|Intellect:10|SpellPower:30|SpellHit:1	Armor:66|Intellect:10|SpellPower:30|SpellHit:1	
23017	Veil of Eclipse	47	ok		naxx					4	Naxxramas · Instructor Razuvious	Naxx	Armor:63|Intellect:10|SpellPower:28|SpellPen:10	Armor:63|Intellect:10|SpellPower:28|SpellPen:10	
21697	Cape of the Trinity	24.6	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:57|Stamina:17|Intellect:12|SpellPower:21	Armor:57|Stamina:17|Intellect:12|SpellPower:21	
55274	Chain-Cloak of the Rookguard	18	ok		kara40					4	Tower of Karazhan · King (Chess fight)	K40	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	Armor:166|Stamina:22|Defense:5|Dodge:1|Hit:1|SpellPower:18	
55095	Cloak of the Bloody Ravager	12.85	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Armor:66|Strength:18|Stamina:14|Hit:1|Haste:1	Armor:66|Strength:18|Stamina:14|Hit:1|Haste:1	
55084	Torn Wings of Midnight	6.4	ok		kara40					4	Tower of Karazhan · Keeper Gnarlmoon	K40	Armor:66|Intellect:15|Spirit:19|CastRegen:10	Armor:66|Intellect:15|Spirit:19|CastRegen:10	
11623	Spritecaster Cape	15.7	ok		dungeon						Blackrock Depths · Houndmaster	Blackrock Depths	Armor:37|Stamina:4|Intellect:4|Spirit:5|SpellPower:14	Armor:37|Stamina:4|Intellect:4|Spirit:5|SpellPower:14	
18811	Fireproof Cloak	34.35	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	Armor:54|Intellect:9|Spirit:8|SpellPower:18|Haste:1	
20697	Crystalline Threaded Cape	21.2	ok		rare					3	World drop	Rare spawn	Armor:45|Stamina:5|Intellect:4|SpellPower:20	Armor:45|Stamina:5|Intellect:4|SpellPower:20	
33270	Slumberweave Cloak	39.85	ok		th					4	Timbermaw Hold · Archdruid Kronn	Timbermaw Hold	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	Armor:58|Stamina:2|Intellect:10|SpellPower:24|Haste:1	
33306	Cloak of Unwavering Will	23	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:63|Stamina:15|AP:40|SpellPower:23	Armor:63|Stamina:15|AP:40|SpellPower:23	
55056	Spellwoven Nobility Drape	33.49	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:52|Stamina:12|SpellPower:11|SpellHit:1	Armor:52|Stamina:12|SpellPower:11|SpellHit:1	
58208	Shroud of Flowing Magma	33	ok		mc					4	Molten Core · Incindis	MC	Armor:51|SpellPower:16|SpellCrit:1	Armor:51|SpellPower:16|SpellCrit:1	
58224	Cloak of Flowing Fire	30.8	ok		rep					4	Reputation · Thorium Brotherhood	Thorium Brotherhood	Armor:47|Stamina:5|SpellPower:13|SpellCrit:1|MP5:4	Armor:47|Stamina:5|SpellPower:13|SpellCrit:1|MP5:4	
33096	Shimmering Chromatic Cloak	45.49	ok		bwl					4	Blackwing Lair	BWL	Armor:59|Stamina:8|SpellCrit:1|SpellHit:1|SpellPower:6	Armor:59|Stamina:8|SpellCrit:1|SpellHit:1|SpellPower:6	
33215	Drape of Perseverance	7	ok		pvp					3	PvP · Blood Ring	Honor	Armor:97|Stamina:12|AP:12|SpellPower:7	Armor:97|Stamina:12|AP:12|SpellPower:7	
33217	Cape of the Enchantress	16	ok		pvp					3	PvP · Blood Ring	Honor	Armor:47|Stamina:12|SpellPower:16	Armor:47|Stamina:12|SpellPower:16	
#R
#S	Chest	1
51738	Tunnel Fiend Carapace	79.4	ok		wbl					4	World boss · Nerubian Overseer	Nerubian Overseer	Armor:263|Stamina:8|Intellect:8|SpellPower:60|SpellCrit:1	Armor:263|Stamina:8|Intellect:8|SpellPower:60|SpellCrit:1	
83426	Bloody Gladiator's Vestments	71.09	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:152|Intellect:12|SpellHit:1|SpellCrit:1|SpellPower:28	Armor:152|Intellect:12|SpellHit:1|SpellCrit:1|SpellPower:28	
61284	Vest of Encroaching Darkness	63.89	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Armor:107|Intellect:16|Spirit:16|SpellHit:1|SpellPower:35	Armor:107|Intellect:16|Spirit:16|SpellHit:1|SpellPower:35	
19145	Robe of Volatile Power	62.5	ok		mc					4	Molten Core · Lucifron	MC	Armor:102|Intellect:15|Spirit:10|SpellCrit:2|SpellPower:23	Armor:102|Intellect:15|Spirit:10|SpellCrit:2|SpellPower:23	
65003	Robe of Sacrifice	62.49	ok		world					4	World boss · Kazzak	Kazzak	Armor:102|Stamina:22|SpellPower:40|SpellHit:1	Armor:102|Stamina:22|SpellPower:40|SpellHit:1	
20635	Jade Inlaid Vestments	53.9	ok		wbl					4	World boss · Ysondre	Ysondre	Armor:116|Intellect:20|Spirit:9|SpellPower:47	Armor:116|Intellect:20|Spirit:9|SpellPower:47	
19682	Bloodvine Vest	53.39	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:92|Intellect:13|SpellHit:1|SpellPower:27	Armor:92|Intellect:13|SpellHit:1|SpellPower:27	
80512	Quel'dorei Magister's Robe	49.49	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	
80612	Revantusk Mystic's Robe	49.49	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	Armor:92|Intellect:16|SpellHit:1|MP5:6|SpellPower:21	
21183	Earthpower Vest	48.6	check		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Armor:93|Intellect:22|SpellCrit:1|SpellPower:25	Armor:93|Intellect:22|SpellCrit:1|SpellPower:25	
16897	Stormrage Chestguard	48.2	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Armor:225|Intellect:25|Spirit:17|SpellCrit:1|SpellPower:22|Healing:20	Armor:225|Intellect:25|Spirit:17|SpellCrit:1|SpellPower:22|Healing:20	
60425	Shadowguard Robe	46.09	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:132|Intellect:22|SpellCrit:1|SpellHit:1	Armor:132|Intellect:22|SpellCrit:1|SpellHit:1	
60542	Figgle's Coveralls	42.4	ok		dungeon					3	Hateforge Quarry · Engineer Figgles	Hateforge Quarry	Armor:75|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:21	Armor:75|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:21	
15090	Runic Leather Armor	40.89	ok		crafted					2	Crafted · Leatherworking	Crafted	Armor:158|Intellect:18|SpellHit:1|SpellPower:13	Armor:158|Intellect:18|SpellHit:1|SpellPower:13	
22409	Tunic of the Crescent Moon	36.7	ok		dungeon					3	Stratholme · Baron Rivendare	Stratholme	Armor:176|Stamina:14|Intellect:12|Spirit:11|SpellPower:15|SpellCrit:1	Armor:176|Stamina:14|Intellect:12|Spirit:11|SpellPower:15|SpellCrit:1	
19156	Flarecore Robe	32	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:102|Stamina:25|SpellPower:32	Armor:102|Stamina:25|SpellPower:32	
18385	Robe of Everlasting Night	31.4	ok		dungeon					3	Dire Maul (West) · Immolthar	Dire Maul (West)	Armor:88|Intellect:13|Spirit:5|SpellPower:27	Armor:88|Intellect:13|Spirit:5|SpellPower:27	
83294	Pillager's Robe	31.4	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:75|Stamina:11|Intellect:8|SpellPower:12|SpellCrit:1	Armor:75|Stamina:11|Intellect:8|SpellPower:12|SpellCrit:1	
18373	Chestplate of Tranquility	29.6	ok		dungeon					3	Dire Maul (West) · Prince Tortheldrin	Dire Maul (West)	Armor:174|Intellect:20|Spirit:6|SpellPower:23	Armor:174|Intellect:20|Spirit:6|SpellPower:23	
13314	Alanna's Embrace	28	ok		dungeon					4	Scholomance · Ras Frostwhisper	Scholomance	Armor:96|Intellect:20|Spirit:20|SpellPower:20	Armor:96|Intellect:20|Spirit:20|SpellPower:20	
19399	Black Ash Robe	26.6	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:114|Intellect:22|SpellPower:20	Armor:114|Intellect:22|SpellPower:20	
21357	Genesis Vest	110.59	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:253|Intellect:24|Spirit:19|SpellCrit:1|SpellHit:1|SpellPower:30|SpellPen:20	Armor:253|Intellect:24|Spirit:19|SpellCrit:1|SpellHit:1|SpellPower:30|SpellPen:20	
61524	Naturecaller's Tunic	78.29	ok		es					4	Emerald Sanctum · Favor of Erennius (ES Hard Mode)	ES	Armor:237|Intellect:21|Spirit:25|Nature:30|Arcane:30|SpellHit:1|SpellCrit:1	Armor:237|Intellect:21|Spirit:25|Nature:30|Arcane:30|SpellHit:1|SpellCrit:1	
21838	Garb of Royal Ascension	74.98	ok		aq40					4	Temple of Ahn'Qiraj · Trash	AQ40	Armor:109|Stamina:21|SpellPower:30|SpellHit:2	Armor:109|Stamina:21|SpellPower:30|SpellHit:2	
21671	Robes of the Battleguard	73.9	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:116|Stamina:23|Intellect:17|Spirit:8|SpellPower:36|SpellPen:20	Armor:116|Stamina:23|Intellect:17|Spirit:8|SpellPower:36|SpellPen:20	
61206	Robe of the Dreamways	68.6	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:118|Intellect:14|Spirit:14|SpellPower:46|SpellCrit:1	Armor:118|Intellect:14|Spirit:14|SpellPower:46|SpellCrit:1	
23220	Crystal Webbed Robe	58.7	ok		naxx					4	Naxxramas · Maexxna	Naxx	Armor:128|Stamina:25|Intellect:19|SpellPower:53	Armor:128|Stamina:25|Intellect:19|SpellPower:53	
21499	Vestments of the Shifting Sands	54	ok		aq20					4	Ruins of Ahn'Qiraj · Kurinnaxx	AQ20	Armor:102|Stamina:20|Intellect:14|Spirit:8|SpellPower:32|SpellCrit:1	Armor:102|Stamina:20|Intellect:14|Spirit:8|SpellPower:32|SpellCrit:1	
21696	Robes of the Triumvirate	8	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:114|Intellect:22|MP5:7	Armor:114|Intellect:22|MP5:7	
1716	Robe of the Magi	24.3	ok		rare						World drop	Rare spawn	Armor:58|Intellect:6|Spirit:5|SpellPower:22	Armor:58|Intellect:6|Spirit:5|SpellPower:22	
33550	Tactician's Dragonhide Hauberk	59.2	ok		pvp	pT			5,000 honor		Hall of Legends · Akogg Tuskblood · 5000 Honor Points	Honor		Armor:196|Stamina:22|Intellect:15|Spirit:7|SpellCrit:1|SpellPower:21|SpellPen:10	
11924	Robes of the Royal Crown	22.6	ok		dungeon					3	Blackrock Depths · Emperor Dagran Thaurissan	Blackrock Depths	Armor:85|Stamina:19|Intellect:12|Spirit:10|SpellPower:18	Armor:85|Stamina:19|Intellect:12|Spirit:10|SpellPower:18	
13388	The Postmaster's Tunic	22	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:87|Stamina:13|Intellect:20|Spirit:10|SpellPower:15	Armor:87|Stamina:13|Intellect:20|Spirit:10|SpellPower:15	
14626	Necropile Robe	12.8	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:87|Stamina:22|Intellect:12|Spirit:12|SpellPower:8	Armor:87|Stamina:22|Intellect:12|Spirit:12|SpellPower:8	
15066	Ironfeather Breastplate	22.4	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:165|Intellect:24|Spirit:12|SpellPower:14	Armor:165|Intellect:24|Spirit:12|SpellPower:14	
16833	Cenarion Vestments	21.4	ok		mc					4	Molten Core · Golemagg the Incinerator	MC	Armor:200|Stamina:23|Intellect:24|Spirit:16|MP5:3|SpellPower:12|Healing:11	Armor:200|Stamina:23|Intellect:24|Spirit:16|MP5:3|SpellPower:12|Healing:11	
20032	Flowing Ritual Robes	31.3	ok		zg					4	Zul'Gurub · High Priestess Mar'li	ZG	Armor:100|Stamina:15|Intellect:23|Spirit:24|SpellPower:22	Armor:100|Stamina:15|Intellect:23|Spirit:24|SpellPower:22	
22652	Glacial Vest	21	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:121|Stamina:26|SpellPower:21	Armor:121|Stamina:26|SpellPower:21	
22756	Sylvan Vest	12	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:98|Stamina:15|SpellPower:12	Armor:98|Stamina:15|SpellPower:12	
33077	Apron of Fuming Protection	24.8	ok		bwl					4	Blackwing Lair · Ezzel Darkbrewer	BWL	Armor:116|Stamina:24|Spirit:28|SpellPower:22	Armor:116|Stamina:24|Spirit:28|SpellPower:22	
33313	Vestments of Purgatorial Flames	40.6	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:124|Stamina:15|Intellect:22|SpellCrit:2	Armor:124|Stamina:15|Intellect:22|SpellCrit:2	
55043	Harness of the High Thane	63.59	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:250|Stamina:20|Intellect:27|SpellCrit:1|SpellHit:1|SpellPower:16	Armor:250|Stamina:20|Intellect:27|SpellCrit:1|SpellHit:1|SpellPower:16	
55052	Astronomer Raiments	21.18	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:122|Intellect:20|Spirit:14|Arcane:26	Armor:122|Intellect:20|Spirit:14|Arcane:26	
55520	Cosmic Vest	43.59	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:106|Stamina:18|Intellect:17|SpellPower:16|SpellHit:1	Armor:106|Stamina:18|Intellect:17|SpellPower:16|SpellHit:1	
61023	Breastplate of the Wild Hunt	19.6	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	Armor:252|Strength:10|Agility:10|Stamina:12|Intellect:12|Spirit:8|SpellPower:14|MP5:6	
61269	Clutchweave Robe	22	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:150|Stamina:20|SpellPower:22	Armor:150|Stamina:20|SpellPower:22	
22113	Moonheart Vest	48	ok		dungeon					4	Tier 0.5Sets	Tier 0.5Sets	Armor:185|Stamina:16|Intellect:20|Spirit:10|SpellCrit:1|SpellPower:24	Armor:185|Stamina:16|Intellect:20|Spirit:10|SpellCrit:1|SpellPower:24	
33232	Robes of the Tactician	39.75	ok		pvp					3	PvP · Blood Ring	Honor	Armor:92|Stamina:18|Intellect:13|Haste:1|SpellPower:23	Armor:92|Stamina:18|Intellect:13|Haste:1|SpellPower:23	
33241	Bramblehide Breastplate	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:310|Strength:16|Agility:14|Stamina:25|Crit:2	Armor:310|Strength:16|Agility:14|Stamina:25|Crit:2	
33382	Embrace of the Stag	64	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:116|Stamina:25|Intellect:21|SpellPower:32|Haste:2	Armor:116|Stamina:25|Intellect:21|SpellPower:32|Haste:2	
41702	Dress of Lunar Blessing	27.2	ok		rep					4	Event · Lunar Festival	Lunar Festival	Armor:96|Intellect:30|Spirit:12|SpellCrit:1	Armor:96|Intellect:30|Spirit:12|SpellCrit:1	
47332	Cenarion Vest	57.49	ok		mc					4	Molten Core	MC	Armor:200|Stamina:16|Intellect:20|Spirit:10|SpellHit:1|SpellPower:28	Armor:200|Stamina:16|Intellect:20|Spirit:10|SpellHit:1|SpellPower:28	
47348	Stormrage Vest	79.68	ok		bwl					4	Blackwing Lair	BWL	Armor:225|Stamina:21|Intellect:24|Spirit:15|SpellHit:2|SpellPower:26	Armor:225|Stamina:21|Intellect:24|Spirit:15|SpellHit:2|SpellPower:26	
47364	Genesis Vestments	28	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:253|Stamina:19|Intellect:23|Spirit:29|SpellCrit:1|Healing:51|MP5:6	Armor:253|Stamina:19|Intellect:23|Spirit:29|SpellCrit:1|Healing:51|MP5:6	
47374	Dreamwalker Vest	92.89	ok		naxx					4	Naxxramas	Naxx	Armor:262|Stamina:16|Intellect:24|Spirit:22|SpellPower:44|SpellHit:1|SpellCrit:1	Armor:262|Stamina:16|Intellect:24|Spirit:22|SpellPower:44|SpellHit:1|SpellCrit:1	
47392	Vestments of the Talon	29.7	ok		kara40					4	Tower of Karazhan	K40	Armor:271|Stamina:28|Intellect:33|Spirit:28|Healing:81|SpellCrit:1	Armor:271|Stamina:28|Intellect:33|Spirit:28|Healing:81|SpellCrit:1	
47398	Vest of the Talon	136.48	ok		kara40					4	Tower of Karazhan	K40	Armor:271|Stamina:19|Intellect:26|Spirit:27|SpellPower:47|SpellHit:2|SpellCrit:2	Armor:271|Stamina:19|Intellect:26|Spirit:27|SpellPower:47|SpellHit:2|SpellCrit:2	
#R
#S	Wrists	1
19374	Bracers of Arcane Accuracy	50.49	ok		bwl					4	Blackwing Lair · Lashlayer	BWL	Armor:50|Intellect:10|SpellHit:1|SpellPower:25	Armor:50|Intellect:10|SpellHit:1|SpellPower:25	
83532	Bracers of the Crescent Moon	49.09	ok		wbl					4	World boss · Ostarius	Ostarius	Armor:97|Intellect:12|Nature:23|Arcane:23|SpellHit:1	Armor:97|Intellect:12|Nature:23|Arcane:23|SpellHit:1	
21186	Rockfury Bracers	43.49	check		rep					4	Reputation · Cenarion Circle	Cenarion Circle	Armor:42|Stamina:7|SpellPower:21|SpellHit:1	Armor:42|Stamina:7|SpellPower:21|SpellHit:1	
60423	Bracers of Lost Souls	33.19	ok		dungeon					3	Stormwind Vault · Damian	Stormwind Vault	Armor:79|Intellect:9|SpellHit:1|SpellPower:8	Armor:79|Intellect:9|SpellHit:1|SpellPower:8	
61362	Dreamthread Bracers	29	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:40|Intellect:7|Haste:2|MP5:6	Armor:40|Intellect:7|Haste:2|MP5:6	
19595	Dryad's Wrist Bindings	24.7	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:47|Intellect:9|SpellPower:22	Armor:47|Intellect:9|SpellPower:22	
19135	Blacklight Bracer	21.7	ok		world					4	World boss · Kazzak	Kazzak	Armor:44|Intellect:13|Spirit:8|SpellCrit:1	Armor:44|Intellect:13|Spirit:8|SpellCrit:1	
16904	Stormrage Bracers	20.7	ok		bwl					4	Blackwing Lair · Razorgore	BWL	Armor:98|Intellect:15|Spirit:12|SpellPower:15|Healing:18	Armor:98|Intellect:15|Spirit:12|SpellPower:15|Healing:18	
20626	Black Bark Wristbands	20.2	ok		wbl					4	World boss · Lethon	Lethon	Armor:51|Stamina:15|Intellect:6|Spirit:4|SpellPower:18	Armor:51|Stamina:15|Intellect:6|Spirit:4|SpellPower:18	
56096	Mastercrafted Diamond Bangles	19	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Armor:44|Intellect:6|SpellPower:16|MP5:6	Armor:44|Intellect:6|SpellPower:16|MP5:6	
18263	Flarecore Wraps	16	ok		mc					4	Molten Core · RANDOMBOSSDROPS	MC	Armor:44|Stamina:14|SpellPower:16	Armor:44|Stamina:14|SpellPower:16	
18497	Sublime Wristguards	15.6	ok		dungeon					3	Dire Maul (North) · Guard Moldar	Dire Maul (North)	Armor:37|Intellect:10|Spirit:6|SpellPower:12	Armor:37|Intellect:10|Spirit:6|SpellPower:12	
61282	Deepshadow Bracers	15	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Armor:42|Intellect:10|Spirit:10|SpellPower:11	Armor:42|Intellect:10|Spirit:10|SpellPower:11	
15092	Runic Leather Bracers	15	ok		crafted					2	Crafted · Leatherworking	Crafted	Armor:63|Intellect:10|SpellPower:12	Armor:63|Intellect:10|SpellPower:12	
83425	Bloody Gladiator's Wraps	14	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:82|Intellect:10|SpellPower:11	Armor:82|Intellect:10|SpellPower:11	
22655	Glacial Wrists	12	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:53|Stamina:20|SpellPower:12	Armor:53|Stamina:20|SpellPower:12	
60795	Naturalist Wristbands	11.83	ok		dungeon					3	Karazhan Crypt · Guard Captain Gort	Karazhan Crypt	Armor:79|Intellect:6|Spirit:11|Nature:19|Healing:29	Armor:79|Intellect:6|Spirit:11|Nature:19|Healing:29	
16830	Cenarion Bracers	11.5	ok		mc					4	Molten Core · Trash	MC	Armor:88|Intellect:14|Spirit:13|SpellPower:6|Healing:7	Armor:88|Intellect:14|Spirit:13|SpellPower:6|Healing:7	
16683	Magister's Bindings	5	ok		dungeon					3	Upper Blackrock Spire · Trash Mobs-Upper Blackrock Spire	UBRS	Armor:35|Intellect:15|Spirit:5	Armor:35|Intellect:15|Spirit:5	
12626	Funeral Cuffs	4.7	ok		dungeon					3	Lower Blackrock Spire · Shadow Hunter Vosh'gajin	LBRS	Armor:37|Intellect:14|Spirit:5	Armor:37|Intellect:14|Spirit:5	
16714	Wildheart Bracers	4.5	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Intellect:15	Armor:71|Intellect:15	
19840	Zandalar Haruspex's Bracers	4.4	ok		zg					4	Zul'Gurub · Jeklik	ZG	Armor:122|Intellect:11|Spirit:11|Healing:24	Armor:122|Intellect:11|Spirit:11|Healing:24	
23021	The Soul Harvester's Bindings	45.4	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:55|Stamina:12|Intellect:8|SpellCrit:1|SpellPower:26	Armor:55|Stamina:12|Intellect:8|SpellCrit:1|SpellPower:26	
21464	Shackles of the Unscarred	40.6	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:48|Intellect:12|SpellPower:21|SpellPen:10	Armor:48|Intellect:12|SpellPower:21|SpellPen:10	
55106	Bindings of Contained Magic	39.5	ok		kara40					4	Tower of Karazhan · Anomalus	K40	Armor:58|Intellect:15|SpellCrit:1|SpellPower:18	Armor:58|Intellect:15|SpellCrit:1|SpellPower:18	
21611	Burrower Bracers	35	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Armor:54|Intellect:10|SpellPower:32	Armor:54|Intellect:10|SpellPower:32	
61212	Sanctum Bark Wraps	12.85	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:96|Agility:15|Stamina:14|Haste:1	Armor:96|Agility:15|Stamina:14|Haste:1	
55089	Bands of the Surgebreaker	12.85	ok		kara40					4	Tower of Karazhan · Incantagos	K40	Armor:211|Stamina:25|Hit:1|Haste:1	Armor:211|Stamina:25|Hit:1|Haste:1	
47384	Dreamwalker Wristguards	5.8	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5	
21496	Bracers of Qiraji Command	4.7	ok		aq20					3	Ruins of Ahn'Qiraj · Rajaxx	AQ20	Armor:44|Intellect:13|MP5:4	Armor:44|Intellect:13|MP5:4	
18709	Arena Wristguards	17.6	ok		rep						Event · Gurubashi Arena	Gurubashi Arena	Armor:31|Spirit:6|SpellCrit:1	Armor:31|Spirit:6|SpellCrit:1	
33344	Moonblessed Bracers	26.6	ok		th					3	Timbermaw Hold · Karrsh the Sentinel	Timbermaw Hold	Armor:92|Stamina:7|Intellect:12|Spirit:10|SpellCrit:1|SpellPower:5	Armor:92|Stamina:7|Intellect:12|Spirit:10|SpellCrit:1|SpellPower:5	
55036	Lorekeeper Cuffs	14.4	ok	A	rep					3	Reputation · Wildhammer Clan	Wildhammer Clan	Armor:34|Stamina:6|Intellect:8|SpellPower:12	Armor:34|Stamina:6|Intellect:8|SpellPower:12	
22108	Moonheart Bracers	18.3	ok		dungeon					4	Stratholme	Stratholme	Armor:81|Stamina:8|Intellect:12|Spirit:7|SpellPower:14	Armor:81|Stamina:8|Intellect:12|Spirit:7|SpellPower:14	
47333	Cenarion Wristbands	21.4	ok		mc					4	Molten Core	MC	Armor:88|Stamina:10|Intellect:13|Spirit:15|SpellPower:16	Armor:88|Stamina:10|Intellect:13|Spirit:15|SpellPower:16	
47349	Stormrage Wristbands	42.95	ok		bwl					4	Blackwing Lair	BWL	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1	
47375	Dreamwalker Wristbands	43.05	ok		naxx					4	Naxxramas	Naxx	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1	
#R
#S	Gloves	1
61186	Gloves of Unwinding Mystery	51.9	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:64|Intellect:14|Haste:2|SpellPower:22	Armor:64|Intellect:14|Haste:2|SpellPower:22	
14146	Gloves of Spell Mastery	49	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:60|Intellect:10|SpellCrit:2|SpellPower:12	Armor:60|Intellect:10|SpellCrit:2|SpellPower:12	
19929	Bloodtinged Gloves	42.49	ok		zg					3	Zul'Gurub · Jin'do the Hexxer	ZG	Armor:62|Spirit:10|SpellPower:19|SpellHit:1	Armor:62|Spirit:10|SpellPower:19|SpellHit:1	
61283	Darkgrasp Gloves	37.4	ok		kara10					3	Lower Karazhan Halls · Brood Queen Araxxna	K10	Armor:60|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:16	Armor:60|Intellect:11|Spirit:11|SpellCrit:1|SpellPower:16	
20618	Gloves of Delusional Power	34	ok		wbl					4	World boss · Taerar	Taerar	Armor:72|Stamina:14|Intellect:16|MP5:6|SpellPower:28	Armor:72|Stamina:14|Intellect:16|MP5:6|SpellPower:28	
60907	Windbinder Gloves	30	ok		rep					3	Reputation · Gelkis Clan	Gelkis Clan	Armor:41|SpellPower:30	Armor:41|SpellPower:30	
21178	Gloves of Earthen Power	29.7	check		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Armor:109|Intellect:9|SpellPower:27	Armor:109|Intellect:9|SpellPower:27	
47358	Stormrage Handguards	29.2	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:140|Intellect:19|Spirit:15|SpellPower:22|Healing:20	Armor:140|Intellect:19|Spirit:15|SpellPower:22|Healing:20	
61363	Dreamthread Gloves	28.8	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:61|Intellect:7|Spirit:3|SpellPower:25|MP5:7	Armor:61|Intellect:7|Spirit:3|SpellPower:25|MP5:7	
13253	Hands of Power	26.6	ok		dungeon					3	Lower Blackrock Spire · Zigris	LBRS	Armor:53|Spirit:6|SpellPower:26	Armor:53|Spirit:6|SpellPower:26	
80515	Quel'dorei Magister's Gloves	24.6	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:57|Intellect:10|SpellPower:21|MP5:3	Armor:57|Intellect:10|SpellPower:21|MP5:3	
80615	Revantusk Mystic's Gloves	24.6	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:57|Intellect:10|SpellPower:21|MP5:3	Armor:57|Intellect:10|SpellPower:21|MP5:3	
19390	Taut Dragonhide Gloves	24.2	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:142|Intellect:20|SpellCrit:1|MP5:6	Armor:142|Intellect:20|SpellCrit:1|MP5:6	
18387	Brightspark Gloves	21.5	ok		dungeon					3	Dire Maul (West) · Tsu'zee	Dire Maul (West)	Armor:53|Intellect:15|SpellCrit:1	Armor:53|Intellect:15|SpellCrit:1	
83421	Bloody Gladiator's Handwraps	21	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:98|Intellect:10|SpellPower:18	Armor:98|Intellect:10|SpellPower:18	
22256	Mana Shaping Handwraps	20	ok		dungeon					3	Blackrock Depths · The Vault	Blackrock Depths	Armor:51|Intellect:11|Spirit:7|SpellPower:16	Armor:51|Intellect:11|Spirit:7|SpellPower:16	
16831	Cenarion Gloves	17.9	ok		mc					4	Molten Core · Shazzrah	MC	Armor:125|Intellect:18|Spirit:15|SpellPower:11|Healing:7	Armor:125|Intellect:18|Spirit:15|SpellPower:11|Healing:7	
16979	Flarecore Gloves	16	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:61|Stamina:10|SpellPower:16	Armor:61|Stamina:10|SpellPower:16	
18808	Gloves of the Hypnotic Flame	15.5	ok		mc					4	Molten Core · Majordomo Executus	MC	Armor:67|Intellect:19|Spirit:8|SpellPower:9	Armor:67|Intellect:19|Spirit:8|SpellPower:9	
22654	Glacial Gloves	15	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:76|Stamina:22|SpellPower:15	Armor:76|Stamina:22|SpellPower:15	
13863	Runecloth Gloves	12.9	ok		crafted					2	Crafted · Tailoring	Crafted	Armor:45|Spirit:9|SpellPower:12	Armor:45|Spirit:9|SpellPower:12	
60729	Skulker's Gloves	12.85	ok	A	rep					3	Reputation · Dalaran	Dalaran	Armor:113|Agility:12|Stamina:10|Hit:1|Haste:1	Armor:113|Agility:12|Stamina:10|Hit:1|Haste:1	
55354	Khadgar's Guidance	73.6	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:90|Intellect:22|SpellPower:33|SpellCrit:2	Armor:90|Intellect:22|SpellPower:33|SpellCrit:2	
21585	Dark Storm Gauntlets	63.99	ok		aq40					4	Temple of Ahn'Qiraj · C'Thun	AQ40	Armor:83|Intellect:15|SpellPower:37|SpellHit:1	Armor:83|Intellect:15|SpellPower:37|SpellHit:1	
55107	Gloves of Leyline Convergence	55.4	ok		kara40					4	Tower of Karazhan · Echo	K40	Armor:83|Intellect:15|Spirit:19|SpellPower:32|SpellCrit:1	Armor:83|Intellect:15|Spirit:19|SpellPower:32|SpellCrit:1	
21689	Gloves of Ebru	48.5	ok		aq40					4	Temple of Ahn'Qiraj · The Bug Family	AQ40	Armor:139|Intellect:15|SpellPower:27|SpellCrit:1	Armor:139|Intellect:15|SpellPower:27|SpellCrit:1	
21469	Gauntlets of Southwind	28.9	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:126|Intellect:13|SpellPower:25	Armor:126|Intellect:13|SpellPower:25	
55285	Crite's Holy Hands	9.1	ok		kara40					4	Tower of Karazhan · Gnarlmoon	K40	Armor:83|Intellect:19|Spirit:22|Healing:59|MP5:6	Armor:83|Intellect:19|Spirit:22|Healing:59|MP5:6	
21619	Gloves of the Messiah	7.1	ok		aq40					4	Temple of Ahn'Qiraj · Huhuran	AQ40	Armor:74|Intellect:17|Healing:26|MP5:10	Armor:74|Intellect:17|Healing:26|MP5:10	
21462	Gloves of Dark Wisdom	7	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:69|Intellect:20|Healing:35|MP5:5	Armor:69|Intellect:20|Healing:35|MP5:5	
21318	Earth Warder's Gloves	22	ok		th						Timbermaw Hold · Quest: Winterfall Activity	Timbermaw Hold	Armor:47|SpellPower:22	Armor:47|SpellPower:22	
12464	Bloodfire Talons	18.9	ok		dungeon						Sunken Temple · Dreamscythe	Sunken Temple	Armor:96|Spirit:9|SpellPower:18	Armor:96|Spirit:9|SpellPower:18	
10019	Dreamweave Gloves	18.7	ok		crafted						Crafted · Tailoring	Crafted	Armor:41|Spirit:7|SpellPower:18	Armor:41|Spirit:7|SpellPower:18	
33551	Tactician's Dragonhide Gloves	36.6	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:122|Stamina:17|Intellect:13|Spirit:7|SpellPower:16|SpellPen:10	
16899	Stormrage Gloves	29.2	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:140|Stamina:13|Intellect:19|Spirit:15|SpellPower:22|Healing:20	Armor:140|Stamina:13|Intellect:19|Spirit:15|SpellPower:22|Healing:20	
33127	Wraps of the Spirit Guide	36.79	ok		rep					3	Reputation · Earthen Ring	Earthen Ring	Armor:57|Stamina:14|Spirit:13|SpellPower:13|SpellHit:1	Armor:57|Stamina:14|Spirit:13|SpellPower:13|SpellHit:1	
33272	Earth Warder's Grasp	31.9	ok		th					3	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	Armor:66|Intellect:17|SpellPower:26|MP5:4	Armor:66|Intellect:17|SpellPower:26|MP5:4	
33303	Gloves of Sudden Betrayal	58.89	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Armor:79|Stamina:23|Intellect:18|SpellCrit:1|SpellHit:1|SpellPower:14	Armor:79|Stamina:23|Intellect:18|SpellCrit:1|SpellHit:1|SpellPower:14	
33367	Hydracoil Gauntlets	30.69	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:106|Spirit:10|Nature:27|SpellCrit:1	Armor:106|Spirit:10|Nature:27|SpellCrit:1	
42192	Witherhide Gloves	28.9	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:124|Intellect:12|Spirit:13|SpellPower:24	Armor:124|Intellect:12|Spirit:13|SpellPower:24	
55050	Essence Infused Leather Gloves	42.89	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:113|Stamina:12|Intellect:8|SpellPower:18|SpellHit:1	Armor:113|Stamina:12|Intellect:8|SpellPower:18|SpellHit:1	
22110	Moonheart Gloves	40.09	ok		dungeon					4	Stratholme	Stratholme	Armor:107|Stamina:12|Intellect:15|Spirit:11|SpellHit:1|SpellPower:12	Armor:107|Stamina:12|Intellect:15|Spirit:11|SpellHit:1|SpellPower:12	
33383	Grasp of the Stag	45.2	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:72|Stamina:17|Intellect:20|Spirit:12|SpellPower:21|SpellCrit:1	Armor:72|Stamina:17|Intellect:20|Spirit:12|SpellPower:21|SpellCrit:1	
47334	Cenarion Handwraps	38.5	ok		mc					4	Molten Core	MC	Armor:125|Stamina:11|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:15	Armor:125|Stamina:11|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:15	
47350	Stormrage Handwraps	45.4	ok		bwl					4	Blackwing Lair	BWL	Armor:140|Stamina:15|Intellect:16|Spirit:6|SpellPower:23|SpellCrit:1	Armor:140|Stamina:15|Intellect:16|Spirit:6|SpellPower:23|SpellCrit:1	
47376	Dreamwalker Handwraps	60.9	ok		naxx					4	Naxxramas	Naxx	Armor:158|Stamina:14|Intellect:19|Spirit:15|SpellPower:28|Haste:2	Armor:158|Stamina:14|Intellect:19|Spirit:15|SpellPower:28|Haste:2	
#R
#S	Waist	1
19388	Angelista's Grasp	61.98	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:66|Intellect:20|SpellPower:11|SpellHit:2	Armor:66|Intellect:20|SpellPower:11|SpellHit:2	
19136	Mana Igniting Cord	46.8	ok		mc					4	Molten Core · Magmadar	MC	Armor:61|Intellect:16|SpellPower:25|SpellCrit:1	Armor:61|Intellect:16|SpellPower:25|SpellCrit:1	
61288	Nightwoven Belt	44.49	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	Armor:54|Intellect:10|Spirit:10|SpellHit:1|SpellPower:18	Armor:54|Intellect:10|Spirit:10|SpellHit:1|SpellPower:18	
19400	Firemaw's Clutch	39.6	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Armor:64|Intellect:12|SpellPower:35|MP5:5	Armor:64|Intellect:12|SpellPower:35|MP5:5	
61048	Girdle of Distant Stars	37.1	ok		dungeon					3	Black Morass · Chronar	Black Morass	Armor:104|Intellect:10|Spirit:11|SpellPower:16|SpellCrit:1	Armor:104|Intellect:10|Spirit:11|SpellPower:16|SpellCrit:1	
20046	Highlander's Lizardhide Girdle	36.8	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	
20171	Defiler's Lizardhide Girdle	36.8	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	Armor:170|Stamina:12|Intellect:6|SpellCrit:1|SpellPower:18	
18405	Belt of the Archmage	36.5	ok		dungeon					4	Dire Maul (North) · Thimblejack	Dire Maul (North)	Armor:54|Intellect:25|SpellCrit:1|SpellPower:12	Armor:54|Intellect:25|SpellCrit:1|SpellPower:12	
19134	Flayed Doomguard Belt	36.4	ok		world					4	World boss · Kazzak	Kazzak	Armor:115|Intellect:18|SpellCrit:1|SpellPower:14	Armor:115|Intellect:18|SpellCrit:1|SpellPower:14	
22716	Belt of Untapped Power	31.1	ok		zg					3	Zul'Gurub · Shared	ZG	Armor:54|Intellect:7|SpellPower:29	Armor:54|Intellect:7|SpellPower:29	
61568	Overcharged Belt	30.19	ok		dungeon					3	The Black Morass · Trash Mobs-The Black Morass	The Black Morass	Armor:50|Intellect:16|Spirit:15|Arcane:13|SpellCrit:1	Armor:50|Intellect:16|Spirit:15|Arcane:13|SpellCrit:1	
13956	Clutch of Andros	28.19	ok		dungeon					3	Scholomance · Kirtonos the Herald	Scholomance	Armor:49|Intellect:19|SpellHit:1	Armor:49|Intellect:19|SpellHit:1	
80514	Quel'dorei Magister's Belt	23.8	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:52|Intellect:16|SpellPower:18|MP5:5	Armor:52|Intellect:16|SpellPower:18|MP5:5	
80614	Revantusk Mystic's Belt	23.8	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:52|Intellect:16|SpellPower:18|MP5:5	Armor:52|Intellect:16|SpellPower:18|MP5:5	
16903	Stormrage Belt	22.7	ok		bwl					4	Blackwing Lair · Vaelastrasz	BWL	Armor:126|Intellect:23|Spirit:10|MP5:4|SpellPower:14|Healing:13	Armor:126|Intellect:23|Spirit:10|MP5:4|SpellPower:14|Healing:13	
19094	Stormpike Cloth Girdle	21	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:48|Intellect:10|SpellPower:18	Armor:48|Intellect:10|SpellPower:18	
19090	Frostwolf Cloth Belt	21	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:48|Intellect:10|SpellPower:18	Armor:48|Intellect:10|SpellPower:18	
20625	Belt of the Dark Bog	20.4	ok		wbl					4	World boss · Lethon	Lethon	Armor:65|Stamina:16|Intellect:8|SpellPower:18	Armor:65|Stamina:16|Intellect:8|SpellPower:18	
51784	Belt of Archaic Power	20.17	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:57|Intellect:16|Arcane:29	Armor:57|Intellect:16|Arcane:29	
16828	Cenarion Belt	17.4	ok		mc					4	Molten Core · Trash	MC	Armor:113|Intellect:22|Spirit:10|MP5:4|SpellPower:9|Healing:7	Armor:113|Intellect:22|Spirit:10|MP5:4|SpellPower:9|Healing:7	
18475	Oddly Magical Belt	16	ok		dungeon					2	Dire Maul (North) · TRIBUTERUN	Dire Maul (North)	Armor:44|Stamina:13|SpellPower:16	Armor:44|Stamina:13|SpellPower:16	
18740	Thuzadin Sash	15.7	ok		dungeon					3	Stratholme · Nerub'enkan	Stratholme	Armor:49|Intellect:12|Spirit:11|SpellPower:11	Armor:49|Intellect:12|Spirit:11|SpellPower:11	
55355	Memory of the Last Guardian	76.89	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:82|Intellect:7|Spirit:13|SpellHit:1|SpellPower:51	Armor:82|Intellect:7|Spirit:13|SpellHit:1|SpellPower:51	
55284	Dragunovi's Sash of Domination	76.68	ok		kara40					4	Tower of Karazhan · Trash	K40	Armor:70|Intellect:14|Spirit:15|SpellHit:2|SpellPower:26	Armor:70|Intellect:14|Spirit:15|SpellHit:2|SpellPower:26	
22730	Eyestalk Waist Cord	60.7	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:75|Intellect:9|SpellCrit:1|SpellPower:41	Armor:75|Intellect:9|SpellCrit:1|SpellPower:41	
21494	Southwind's Grasp	36.9	ok		aq20					3	Ruins of Ahn'Qiraj · Rajaxx	AQ20	Armor:110|Intellect:13|SpellPower:16|SpellCrit:1	Armor:110|Intellect:13|SpellPower:16|SpellCrit:1	
55357	Sash of the Grand Betrayal	25.7	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Armor:152|Stamina:16|AP:52|Crit:1|Haste:2	Armor:152|Stamina:16|AP:52|Crit:1|Haste:2	
47386	Dreamwalker Girdle	9	ok		naxx					4	Naxxramas · Gluth	Naxx	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4	
21582	Grasp of the Old God	7.1	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Armor:75|Intellect:19|Healing:59|MP5:7	Armor:75|Intellect:19|Healing:59|MP5:7	
21609	Regenerating Belt of Vek'nilash	6.7	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:133|Intellect:18|Spirit:13|Healing:55	Armor:133|Intellect:18|Spirit:13|Healing:55	
11662	Ban'thok Sash	37.79	ok		dungeon						Blackrock Depths · Okthor	Blackrock Depths	Armor:43|Stamina:10|Intellect:11|SpellHit:1|SpellPower:12	Armor:43|Stamina:10|Intellect:11|SpellHit:1|SpellPower:12	
4329	Star Belt	13.4	ok		crafted						Crafted · Tailoring	Crafted	Armor:30|Spirit:4|SpellPower:13	Armor:30|Spirit:4|SpellPower:13	
12589	Dustfeather Sash	14.4	ok		dungeon					3	Upper Blackrock Spire · Solakar Flamewreath	UBRS	Armor:49|Stamina:10|Intellect:18|SpellPower:9	Armor:49|Stamina:10|Intellect:18|SpellPower:9	
12606	Crystallized Girdle	15.3	ok		dungeon					3	Upper Blackrock Spire · Solakar Flamewreath	UBRS	Armor:97|Stamina:6|Intellect:19|Spirit:6|SpellPower:9	Armor:97|Stamina:6|Intellect:19|Spirit:6|SpellPower:9	
33315	Girdle of Withered Spirits	39.7	ok		th					4	Timbermaw Hold · Peroth'arn	Timbermaw Hold	Armor:136|Stamina:12|Intellect:15|SpellCrit:2|Healing:57|MP5:6	Armor:136|Stamina:12|Intellect:15|SpellCrit:2|Healing:57|MP5:6	
42194	Deeproot Sash	42.65	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:56|Stamina:6|Intellect:16|Haste:1|SpellPower:25	Armor:56|Stamina:6|Intellect:16|Haste:1|SpellPower:25	
83420	Bloody Gladiator's Sash	17.3	ok		pvp					3	PvP · Blood Ring	Honor	Armor:95|Stamina:19|Intellect:11|SpellPower:14	Armor:95|Stamina:19|Intellect:11|SpellPower:14	
22106	Moonheart Belt	40.79	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:97|Stamina:12|Intellect:14|Spirit:11|SpellHit:1|SpellPower:13	Armor:97|Stamina:12|Intellect:14|Spirit:11|SpellHit:1|SpellPower:13	
47335	Cenarion Sash	42.89	ok		mc					4	Molten Core	MC	Armor:113|Stamina:13|Intellect:18|Spirit:10|SpellHit:1|SpellPower:14	Armor:113|Stamina:13|Intellect:18|Spirit:10|SpellHit:1|SpellPower:14	
47351	Stormrage Sash	51.49	ok		bwl					4	Blackwing Lair	BWL	Armor:126|Stamina:16|Intellect:19|Spirit:13|SpellPower:22|SpellHit:1	Armor:126|Stamina:16|Intellect:19|Spirit:13|SpellPower:22|SpellHit:1	
47377	Dreamwalker Sash	63.29	ok		naxx					4	Naxxramas	Naxx	Armor:142|Stamina:12|Intellect:16|SpellPower:36|SpellHit:1	Armor:142|Stamina:12|Intellect:16|SpellPower:36|SpellHit:1	
#R
#S	Legs	1
51776	Plagued Mind Leggings	73.58	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Armor:162|Intellect:26|SpellHit:2|SpellPen:13	Armor:162|Intellect:26|SpellHit:2|SpellPen:13	
61285	Duskwrapped Leggings	59.09	ok		kara10					3	Lower Karazhan Halls · Clawlord Howlfang	K10	Armor:83|Intellect:9|Spirit:9|SpellHit:1|SpellPower:33	Armor:83|Intellect:9|Spirit:9|SpellHit:1|SpellPower:33	
22750	Sentinel's Lizardhide Pants	57.4	ok		pvp					4	Warsong Gulch	Honor	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	
22741	Outrider's Lizardhide Pants	57.4	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	Armor:257|Intellect:18|SpellCrit:1|SpellPower:35	
22752	Sentinel's Silk Leggings	57.2	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	
22747	Outrider's Silk Leggings	57.2	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	Armor:196|Stamina:23|Intellect:14|Spirit:10|SpellCrit:1|SpellPower:35	
19683	Bloodvine Leggings	52.99	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:80|Intellect:15|SpellHit:1|SpellPower:26	Armor:80|Intellect:15|SpellHit:1|SpellPower:26	
61361	Dreamthread Kilt	49	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:84|Intellect:28|SpellCrit:1|SpellPower:22|MP5:8	Armor:84|Intellect:28|SpellCrit:1|SpellPower:22|MP5:8	
19165	Flarecore Leggings	43	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:94|Stamina:21|SpellPower:43	Armor:94|Stamina:21|SpellPower:43	
61358	Dreamhide Leggings	41.85	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:228|Agility:26|Intellect:11|Dodge:1|Haste:3	Armor:228|Agility:26|Intellect:11|Dodge:1|Haste:3	
15095	Runic Leather Pants	41.49	ok		crafted					2	Crafted · Leatherworking	Crafted	Armor:135|Intellect:20|SpellHit:1|SpellPower:13	Armor:135|Intellect:20|SpellHit:1|SpellPower:13	
16835	Cenarion Leggings	37.5	ok		mc					4	Molten Core · Magmadar	MC	Armor:175|Intellect:19|Spirit:20|SpellCrit:1|MP5:4|SpellPower:12|Healing:11	Armor:175|Intellect:19|Spirit:20|SpellCrit:1|MP5:4|SpellPower:12|Healing:11	
16901	Stormrage Legguards	36.6	ok		mc					4	Molten Core · Ragnaros	MC	Armor:197|Intellect:26|Spirit:16|MP5:6|SpellPower:26|Healing:22	Armor:197|Intellect:26|Spirit:16|MP5:6|SpellPower:26|Healing:22	
13170	Skyshroud Leggings	36.4	ok		dungeon					3	Lower Blackrock Spire · Highlord Omokk	LBRS	Armor:75|Stamina:8|Intellect:8|SpellPower:34	Armor:75|Stamina:8|Intellect:8|SpellPower:34	
80516	Quel'dorei Magister's Leggings	35.4	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:80|Intellect:18|SpellPower:29|MP5:5	Armor:80|Intellect:18|SpellPower:29|MP5:5	
80616	Revantusk Mystic's Leggings	35.4	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:80|Intellect:18|SpellPower:29|MP5:5	Armor:80|Intellect:18|SpellPower:29|MP5:5	
19895	Bloodtinged Kilt	34	ok		zg					3	Zul'Gurub · Mandokir	ZG	Armor:87|Intellect:20|SpellPower:28	Armor:87|Intellect:20|SpellPower:28	
11823	Luminary Kilt	28.8	ok		dungeon					3	Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:147|Intellect:20|Spirit:8|SpellPower:22	Armor:147|Intellect:20|Spirit:8|SpellPower:22	
18545	Leggings of Arcane Supremacy	27.68	ok		world					4	World boss · Azuregos	Azuregos	Armor:93|Intellect:24|Spirit:14|Arcane:36	Armor:93|Intellect:24|Spirit:14|Arcane:36	
83423	Bloody Gladiator's Britches	24.6	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:134|Intellect:12|SpellPower:21	Armor:134|Intellect:12|SpellPower:21	
55085	Magispark Leggings	109.7	ok		kara40					4	Tower of Karazhan · Incantagos	K40	Armor:116|Intellect:29|SpellCrit:2|SpellPower:67	Armor:116|Intellect:29|SpellCrit:2|SpellPower:67	
21356	Genesis Trousers	83.69	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Armor:207|Intellect:22|Spirit:16|SpellCrit:1|SpellHit:1|SpellPower:36	Armor:207|Intellect:22|Spirit:16|SpellCrit:1|SpellHit:1|SpellPower:36	
23070	Leggings of Polarity	82.2	ok		naxx					4	Naxxramas · Thaddius	Naxx	Armor:112|Stamina:20|Intellect:14|SpellPower:44|SpellCrit:2	Armor:112|Stamina:20|Intellect:14|SpellPower:44|SpellCrit:2	
21698	Leggings of Immersion	69.09	ok		aq40					4	Temple of Ahn'Qiraj · Skeram	AQ40	Armor:190|Intellect:22|SpellHit:1|SpellPower:40	Armor:190|Intellect:22|SpellHit:1|SpellPower:40	
21461	Leggings of the Black Blizzard	63.6	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian	AQ20	Armor:97|Intellect:16|Spirit:8|SpellPower:41|SpellCrit:1	Armor:97|Intellect:16|Spirit:8|SpellPower:41|SpellCrit:1	
21676	Leggings of the Festering Swarm	6.9	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:101|Intellect:23	Armor:101|Intellect:23	
22489	Dreamwalker Legguards	3.6	ok		naxx					4	Naxxramas · Loatheb	Naxx	Armor:221|Spirit:20|Healing:66|MP5:8	Armor:221|Spirit:20|Healing:66|MP5:8	
9484	Spellshock Leggings	26	ok		dungeon						Zul'Farrak · Trash	Zul'Farrak	Armor:63|Intellect:10|SpellPower:23	Armor:63|Intellect:10|SpellPower:23	
33552	Tactician's Dragonhide Leggings	43.7	ok		pvp	pT			4,000 honor		Hall of Legends · Akogg Tuskblood · 4000 Honor Points	Honor		Armor:170|Stamina:21|Intellect:16|Spirit:9|SpellCrit:1|SpellPower:21	
12965	Spiritshroud Leggings	25.4	ok		dungeon					3	Upper Blackrock Spire · The Beast	UBRS	Armor:78|Stamina:13|Intellect:16|Spirit:16|SpellPower:19	Armor:78|Stamina:13|Intellect:16|Spirit:16|SpellPower:19	
13169	Tressermane Leggings	24.7	ok		dungeon					3	Lower Blackrock Spire · Highlord Omokk	LBRS	Armor:148|Stamina:12|Intellect:14|Spirit:15|SpellPower:19	Armor:148|Stamina:12|Intellect:14|Spirit:15|SpellPower:19	
18390	Tanglemoss Leggings	24.3	ok		dungeon					3	Dire Maul (West) · Tendris Warpwood	Dire Maul (West)	Armor:150|Stamina:12|Intellect:20|Spirit:13|SpellCrit:1	Armor:150|Stamina:12|Intellect:20|Spirit:13|SpellCrit:1	
18745	Sacred Cloth Leggings	20.9	ok		dungeon					3	Stratholme · Trash Mobs-Stratholme	Stratholme	Armor:71|Stamina:12|Intellect:19|Spirit:12|SpellPower:14	Armor:71|Stamina:12|Intellect:19|Spirit:12|SpellPower:14	
19385	Empowered Leggings	23	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Armor:103|Stamina:12|Intellect:12|Spirit:24|Healing:77|SpellCrit:1	Armor:103|Stamina:12|Intellect:12|Spirit:24|Healing:77|SpellCrit:1	
20674	Abyssal Cloth Pants	17	ok		rep					3	Event · Abyssal Council	Abyssal Council	Armor:77|SpellCrit:1	Armor:77|SpellCrit:1	
22271	Leggings of Frenzied Magic	21.5	ok		dungeon					3	Blackrock Depths · Gorosh the Dervish	Blackrock Depths	Armor:142|Stamina:15|Intellect:15|SpellPower:16|MP5:5	Armor:142|Stamina:15|Intellect:15|SpellPower:16|MP5:5	
33255	Leggings of Pulsating Pustules	61.25	ok		th					4	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:101|Stamina:15|Intellect:14|Spirit:12|Haste:1|SpellPower:43	Armor:101|Stamina:15|Intellect:14|Spirit:12|Haste:1|SpellPower:43	
33366	Hydracoil Trousers	44.98	ok		crafted					3	Crafted · Leatherworking	Crafted	Armor:154|Stamina:18|SpellHit:2	Armor:154|Stamina:18|SpellHit:2	
55521	Cosmic Leggings	25.5	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:94|Stamina:20|Spirit:15|SpellPower:24	Armor:94|Stamina:20|Spirit:15|SpellPower:24	
22111	Moonheart Kilt	53.29	ok		dungeon					4	Stratholme	Stratholme	Armor:150|Stamina:15|Intellect:18|Spirit:14|SpellHit:1|SpellPower:24	Armor:150|Stamina:15|Intellect:18|Spirit:14|SpellHit:1|SpellPower:24	
33231	Spell Blasting Trousers	43	ok		pvp					3	PvP · Blood Ring	Honor	Armor:80|Stamina:20|SpellCrit:1|SpellPower:26	Armor:80|Stamina:20|SpellCrit:1|SpellPower:26	
33384	Vigor of the Stag	82.78	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:101|Stamina:17|Intellect:22|Spirit:12|SpellPower:30|SpellHit:2	Armor:101|Stamina:17|Intellect:22|Spirit:12|SpellPower:30|SpellHit:2	
47336	Cenarion Trousers	53.3	ok		mc					4	Molten Core	MC	Armor:175|Stamina:13|Intellect:22|Spirit:17|SpellCrit:1|SpellPower:28	Armor:175|Stamina:13|Intellect:22|Spirit:17|SpellCrit:1|SpellPower:28	
47352	Stormrage Trousers	60.9	ok		mc					4	Molten Core	MC	Armor:197|Stamina:21|Intellect:24|Spirit:17|SpellPower:35|SpellCrit:1	Armor:197|Stamina:21|Intellect:24|Spirit:17|SpellPower:35|SpellCrit:1	
47365	Genesis Leggings	43.2	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:207|Stamina:16|Intellect:22|Spirit:26|SpellCrit:2|Healing:44	Armor:207|Stamina:16|Intellect:22|Spirit:26|SpellCrit:2|Healing:44	
47378	Dreamwalker Trousers	69.3	ok		naxx					4	Naxxramas	Naxx	Armor:221|Stamina:17|Intellect:24|Spirit:21|SpellPower:43|SpellCrit:1	Armor:221|Stamina:17|Intellect:24|Spirit:21|SpellPower:43|SpellCrit:1	
47399	Trousers of the Talon	127.18	ok		kara40					4	Tower of Karazhan	K40	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	Armor:229|Stamina:19|Intellect:26|Spirit:27|SpellPower:46|SpellHit:2|Haste:2	
#R
#S	Boots	1
61281	Shadeweave Boots	49.69	ok		kara10					4	Lower Karazhan Halls · Clawlord Howlfang	K10	Armor:70|Intellect:13|Spirit:13|SpellHit:1|SpellPower:22	Armor:70|Intellect:13|Spirit:13|SpellHit:1|SpellPower:22	
20634	Boots of Fright	40.7	ok		wbl					4	World boss · Taerar	Taerar	Armor:154|Intellect:12|Spirit:11|SpellPower:36	Armor:154|Intellect:12|Spirit:11|SpellPower:36	
16898	Stormrage Boots	37.2	ok		bwl					4	Blackwing Lair · Lashlayer	BWL	Armor:154|Intellect:17|Spirit:11|SpellCrit:1|SpellPower:14|Healing:13	Armor:154|Intellect:17|Spirit:11|SpellCrit:1|SpellPower:14|Healing:13	
19131	Snowblind Shoes	36	ok		world					4	World boss · Azuregos	Azuregos	Armor:73|Intellect:10|SpellPower:32|MP5:5	Armor:73|Intellect:10|SpellPower:32|MP5:5	
19897	Betrayer's Boots	31.2	ok		zg					4	Zul'Gurub · Thekal	ZG	Armor:69|Spirit:12|SpellPower:30	Armor:69|Spirit:12|SpellPower:30	
65035	Flarecore Boots	30	ok		crafted					4	Crafted · Tailoring	Crafted	Armor:74|Stamina:16|SpellPower:30	Armor:74|Stamina:16|SpellPower:30	
22231	Kayser's Boots of Precision	27.89	ok		dungeon					3	Lower Blackrock Spire · War Master Voone	LBRS	Armor:60|Intellect:18|SpellHit:1	Armor:60|Intellect:18|SpellHit:1	
80513	Quel'dorei Magister's Boots	27.6	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Armor:63|Intellect:16|SpellPower:22|MP5:4	Armor:63|Intellect:16|SpellPower:22|MP5:4	
80613	Revantusk Mystic's Boots	27.6	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Armor:63|Intellect:16|SpellPower:22|MP5:4	Armor:63|Intellect:16|SpellPower:22|MP5:4	
18322	Waterspout Boots	27.4	ok		dungeon					3	Dire Maul (East) · Hydro	Dire Maul (East)	Armor:114|Intellect:6|Spirit:6|SpellPower:25	Armor:114|Intellect:6|Spirit:6|SpellPower:25	
19684	Bloodvine Boots	26.2	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:63|Intellect:14|SpellPower:22	Armor:63|Intellect:14|SpellPower:22	
19438	Ringo's Blizzard Boots	26.09	ok		bwl					4	Blackwing Lair · Trash Mobs-Blackwing Lair	BWL	Armor:75|Intellect:12|SpellHit:1	Armor:75|Intellect:12|SpellHit:1	
65027	Windwalker Boots	25.7	ok		crafted					4	Crafted · Leatherworking	Crafted	Armor:138|Agility:22|Stamina:10|Haste:2|Dodge:1	Armor:138|Agility:22|Stamina:10|Haste:2|Dodge:1	
11822	Omnicast Boots	24.7	ok		dungeon					3	Blackrock Depths · Golem Lord Argelmach	Blackrock Depths	Armor:58|Intellect:9|SpellPower:22	Armor:58|Intellect:9|SpellPower:22	
60430	Runewarder's Boots	22.8	ok		dungeon					3	Stormwind Vault · Arc'tiras / Vault Armory Equipment	Stormwind Vault	Armor:112|Intellect:16|SpellPower:18	Armor:112|Intellect:16|SpellPower:18	
18102	Dragonrider Boots	22.8	ok		dungeon					3	Upper Blackrock Spire · Warchief Rend Blackhand	UBRS	Armor:61|Intellect:16|SpellPower:18	Armor:61|Intellect:16|SpellPower:18	
83424	Bloody Gladiator's Footwraps	21	ok		pvp					3	PvP · Battleground reputation	Honor	Armor:116|Intellect:10|SpellPower:18	Armor:116|Intellect:10|SpellPower:18	
20053	Highlander's Lizardhide Boots	18	ok		rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Stamina:17|SpellPower:18	Armor:224|Stamina:17|SpellPower:18	
20167	Defiler's Lizardhide Boots	18	ok		rep					3	Reputation · The League of Arathor	The League of Arathor	Armor:224|Stamina:17|SpellPower:18	Armor:224|Stamina:17|SpellPower:18	
16829	Cenarion Boots	17	ok		mc					4	Molten Core · Lucifron	MC	Armor:138|Intellect:13|Spirit:15|MP5:3|SpellPower:11|Healing:7	Armor:138|Intellect:13|Spirit:15|MP5:3|SpellPower:11|Healing:7	
47366	Genesis Boots	67.99	ok		aq40					4	Temple of Ahn'Qiraj · Viscidus	AQ40	Armor:158|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	Armor:158|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	
61211	Sandals of Lucidity	67.38	ok		es					4	Emerald Sanctum · Solnius 1	ES	Armor:81|Intellect:18|SpellHit:2|SpellCrit:1	Armor:81|Intellect:18|SpellHit:2|SpellCrit:1	
84502	Verdant Dreamer's Boots	55.09	ok		es					4	Emerald Sanctum · Trash	ES	Armor:150|Intellect:10|Spirit:16|SpellHit:1|SpellPower:28	Armor:150|Intellect:10|Spirit:16|SpellHit:1|SpellPower:28	
21600	Boots of Epiphany	39.7	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Armor:84|Intellect:19|SpellPower:34	Armor:84|Intellect:19|SpellPower:34	
55081	Manadrenched Feather Slippers	29.1	ok		kara40					4	Tower of Karazhan · Gnarlmoon	K40	Armor:91|Intellect:17|SpellPower:24	Armor:91|Intellect:17|SpellPower:24	
23073	Boots of Displacement	25.7	ok		naxx					4	Naxxramas · Gothik the Harvester	Naxx	Armor:166|Agility:30|Stamina:21|Haste:2	Armor:166|Agility:30|Stamina:21|Haste:2	
55104	Pawn's Advance	25.7	ok		kara40					4	Tower of Karazhan · King	K40	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	Armor:175|Stamina:15|AP:46|Hit:2|Haste:2	
21648	Recomposed Boots	23.9	ok		aq40					4	Temple of Ahn'Qiraj · Sartura	AQ40	Armor:80|Stamina:21|Intellect:13|SpellPower:20	Armor:80|Stamina:21|Intellect:13|SpellPower:20	
33553	Tactician's Dragonhide Boots	22.8	ok		pvp	pT			3,000 honor		Hall of Legends · Akogg Tuskblood · 3000 Honor Points	Honor		Armor:134|Stamina:19|Intellect:14|Spirit:6|SpellPower:18	
13101	Wolfrunner Shoes	17.4	ok		rare					3	World drop	Rare spawn	Armor:58|Stamina:11|Intellect:11|Spirit:11|SpellPower:13	Armor:58|Stamina:11|Intellect:11|Spirit:11|SpellPower:13	
13391	The Postmaster's Treads	12.1	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Armor:60|Stamina:14|Intellect:15|Spirit:6|SpellPower:7	Armor:60|Stamina:14|Intellect:15|Spirit:6|SpellPower:7	
13398	Boots of the Shrieker	16	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Armor:120|Stamina:10|Intellect:10|Spirit:10|SpellPower:12	Armor:120|Stamina:10|Intellect:10|Spirit:10|SpellPower:12	
13954	Verdant Footpads	11.28	ok		dungeon					3	Stratholme · Stonespine	Stratholme	Armor:118|Healing:37|Nature:24	Armor:118|Healing:37|Nature:24	
14631	Necropile Boots	14.9	ok		dungeon					3	Scholomance · Instructor Malicia	Scholomance	Armor:60|Stamina:15|Intellect:10|Spirit:9|SpellPower:11	Armor:60|Stamina:15|Intellect:10|Spirit:9|SpellPower:11	
19056	Argent Boots	13.7	ok		crafted					3	Crafted · Tailoring	Crafted	Armor:107|Stamina:18|Spirit:7|SpellPower:13	Armor:107|Stamina:18|Spirit:7|SpellPower:13	
21489	Quicksand Waders	21.3	ok		aq20					3	Ruins of Ahn'Qiraj · Buru the Gorger	AQ20	Armor:70|Stamina:14|Intellect:14|Spirit:11|SpellPower:16	Armor:70|Stamina:14|Intellect:14|Spirit:11|SpellPower:16	
33252	Hazardous Environment Stompers	14	ok		th					3	Timbermaw Hold · Loktanag the Vile	Timbermaw Hold	Armor:148|Stamina:12|AP:24|SpellPower:14	Armor:148|Stamina:12|AP:24|SpellPower:14	
33280	Treads of the Blighted Messenger	29.2	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Armor:75|Intellect:18|Spirit:18|SpellPower:22	Armor:75|Intellect:18|Spirit:18|SpellPower:22	
81261	Boots of Blistering Flames	16.6	ok		mc					4	Molten Core · Trash Mobs-Molten Core	MC	Armor:69|Stamina:16|Intellect:16|Spirit:8|SpellPower:11	Armor:69|Stamina:16|Intellect:16|Spirit:8|SpellPower:11	
83266	Sandals of the Demon Stalker	7.7	ok		rare					3	Rare spawn · Zareth Terrorblade	Rare spawn	Armor:59|Stamina:6|Intellect:9|SpellPower:5	Armor:59|Stamina:6|Intellect:9|SpellPower:5	
21355	Genesis Slippers	67.99	ok		aq40					4	Temple of Ahn'Qiraj	AQ40	Armor:158|Stamina:16|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	Armor:158|Stamina:16|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10	
22107	Moonheart Boots	35.8	ok		dungeon					4	Lower Blackrock Spire	LBRS	Armor:127|Stamina:12|Intellect:12|Spirit:12|SpellCrit:1|SpellPower:14	Armor:127|Stamina:12|Intellect:12|Spirit:12|SpellCrit:1|SpellPower:14	
33234	Slippers of Cold Calculations	20.7	ok		pvp					3	PvP · Blood Ring	Honor	Armor:63|Stamina:13|Intellect:9|CastRegen:5|SpellPower:18	Armor:63|Stamina:13|Intellect:9|CastRegen:5|SpellPower:18	
33385	Path of the Stag	51.45	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:80|Stamina:18|Intellect:14|Spirit:14|SpellPower:16|SpellCrit:1|Haste:1	Armor:80|Stamina:18|Intellect:14|Spirit:14|SpellPower:16|SpellCrit:1|Haste:1	
33679	Path of the Deer	23.3	ok		th					4	Timbermaw Hold	Timbermaw Hold	Armor:80|Stamina:13|Intellect:14|Spirit:21|Healing:33|SpellCrit:1	Armor:80|Stamina:13|Intellect:14|Spirit:21|Healing:33|SpellCrit:1	
47337	Cenarion Slippers	30.9	ok		mc					4	Molten Core	MC	Armor:138|Stamina:9|Intellect:16|Spirit:11|SpellPower:25	Armor:138|Stamina:9|Intellect:16|Spirit:11|SpellPower:25	
47353	Stormrage Slippers	39.05	ok		bwl					4	Blackwing Lair	BWL	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1	
47379	Dreamwalker Slippers	61.4	ok		naxx					4	Naxxramas	Naxx	Armor:171|Stamina:17|Intellect:18|SpellPower:22|SpellCrit:2	Armor:171|Stamina:17|Intellect:18|SpellPower:22|SpellCrit:2	
47400	Slippers of the Talon	57.8	ok		kara40					4	Tower of Karazhan	K40	Armor:175|Stamina:18|Intellect:19|Spirit:11|SpellPower:34|SpellCrit:1	Armor:175|Stamina:18|Intellect:19|Spirit:11|SpellPower:34|SpellCrit:1	
#R
#S	Rings	2
19403	Band of Forced Concentration	47.09	ok		bwl					4	Blackwing Lair · Ebonroc	BWL	Intellect:12|SpellHit:1|SpellPower:21	Intellect:12|SpellHit:1|SpellPower:21	
20632	Mindtear Band	41.7	ok		wbl					4	World boss · Taerar	Taerar	Intellect:9|SpellPower:22|SpellCrit:1	Intellect:9|SpellPower:22|SpellCrit:1	
61251	Medivh's Foresight	41.39	ok		kara10					4	Lower Karazhan Halls · Grizikil	K10	Intellect:6|Spirit:11|SpellPower:16|SpellHit:1	Intellect:6|Spirit:11|SpellPower:16|SpellHit:1	
83238	Ring of the Abyss Watcher	38.89	ok		wbl					4	World boss · Concavius	Concavius	Intellect:8|SpellHit:1|SpellPower:14	Intellect:8|SpellHit:1|SpellPower:14	
22339	Rune Band of Wizardry	38.49	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Stamina:7|SpellHit:1|SpellPower:16	Stamina:7|SpellHit:1|SpellPower:16	
22721	Band of Servitude	37.7	ok		zg					4	Zul'Gurub · Shared	ZG	Stamina:8|Intellect:9|SpellPower:18|SpellCrit:1	Stamina:8|Intellect:9|SpellPower:18|SpellCrit:1	
18403	Dragonslayer's Signet	37.4	ok		ony					4	Onyxia's Lair · 	Ony	Intellect:8|SpellCrit:1|SpellPower:18	Intellect:8|SpellCrit:1|SpellPower:18	
56031	Encrusted Gemstone Ring	37	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:8|SpellCrit:1|SpellPower:20	Stamina:8|SpellCrit:1|SpellPower:20	
19893	Zanzil's Seal	36.49	ok		zg					3	Zul'Gurub · Bloodlord Mandokir	ZG	Intellect:10|SpellHit:1|SpellPower:11	Intellect:10|SpellHit:1|SpellPower:11	
61588	Arugal Family Sigil	36.49	ok		rare					3	Rare spawn · Firstborn of Arugal	Rare spawn	SpellHit:1|SpellPower:14	SpellHit:1|SpellPower:14	
56032	Ruby Ring of Ruin	33.4	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:9|Spirit:7|SpellPower:13|SpellCrit:1	Intellect:9|Spirit:7|SpellPower:13|SpellCrit:1	
19147	Ring of Spell Power	33	ok		mc					4	Molten Core · Lucifron	MC	SpellPower:33	SpellPower:33	
61004	Sandswept Ring of Arcanum	32.35	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Intellect:5|Haste:1|SpellPower:18	Intellect:5|Haste:1|SpellPower:18	
51782	Mindpiercer Band	31.6	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Intellect:12|SpellPen:10|SpellPower:12	Intellect:12|SpellPen:10|SpellPower:12	
60367	Auspicious Ring of the Seer	30.5	ok		pvp					3	PvP · Battleground reputation	Honor	Intellect:5|SpellPower:13|SpellPen:10	Intellect:5|SpellPower:13|SpellPen:10	
22433	Don Mauricio's Band of Domination	28	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Stamina:5|SpellPower:11|SpellCrit:1	Stamina:5|SpellPower:11|SpellCrit:1	
19905	Zanzil's Band	27.19	ok		zg					3	Zul'Gurub · High Priest Venoxis	ZG	Intellect:13|SpellHit:1|MP5:4	Intellect:13|SpellHit:1|MP5:4	
81379	Shard of the Moon	23.1	ok		rare					4	Rare spawn · Mallon The Moontouched	Rare spawn	Intellect:6|Spirit:3|SpellPower:21	Intellect:6|Spirit:3|SpellPower:21	
56059	Shimmering Diamond Band	22.8	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:16|SpellPower:18	Intellect:16|SpellPower:18	
60005	Signet of the Battlecaster	22	ok		pvp					4	PvP · Battleground reputation	Honor	Stamina:13|SpellPower:22	Stamina:13|SpellPower:22	
18543	Ring of Entropy	21.7	ok		world					4	World boss · Lord Kazzak	Lord Kazzak	Intellect:13|Spirit:8|SpellCrit:1	Intellect:13|Spirit:8|SpellCrit:1	
19397	Ring of Blackrock	20.8	ok		bwl					4	Blackwing Lair · Firemaw	BWL	SpellPower:19|MP5:9	SpellPower:19|MP5:9	
61032	Band of Infinite Possibilities	20.4	ok		dungeon					3	Black Morass · Epidamu	Black Morass	Intellect:8|SpellPower:18	Intellect:8|SpellPower:18	
83468	Corpsekeeper's Charge	20	ok		dungeon					3	Karazhan Crypt · Alarus	Karazhan Crypt	Intellect:10|SpellCrit:1	Intellect:10|SpellCrit:1	
21179	Band of Earthen Wrath	20	check		rep					3	Reputation · Cenarion Circle	Cenarion Circle	Intellect:8|SpellCrit:1|MP5:3	Intellect:8|SpellCrit:1|MP5:3	
60389	The Frigid Star Ring	19.4	ok		rare					4	Rare spawn · Admiral Barean Westwind	Rare spawn	Intellect:8|SpellCrit:1	Intellect:8|SpellCrit:1	
19138	Band of Sulfuras	18.9	ok		mc					4	Molten Core · Ragnaros	MC	Intellect:23|SpellPower:12	Intellect:23|SpellPower:12	
60725	Ring of Flowing Leylines	18.9	ok	A	rep					4	Reputation · Dalaran	Dalaran	Intellect:10|Arcane:30	Intellect:10|Arcane:30	
17110	Seal of the Archmagus	18	ok		mc					4	Molten Core · Geddon	MC	Intellect:11|Spirit:11|SpellPower:13|MP5:3	Intellect:11|Spirit:11|SpellPower:13|MP5:3	
18103	Band of Rumination	18	ok		dungeon					3	Upper Blackrock Spire · Warchief Rend Blackhand	UBRS	MP5:5|SpellCrit:1	MP5:5|SpellCrit:1	
55094	Medivh's Hindsight	78.98	ok		kara40					4	Tower of Karazhan · Echo	K40	SpellCrit:2|SpellHit:2	SpellCrit:2|SpellHit:2	
21709	Ring of the Fallen God	61.29	ok		aq40					4	Temple of Ahn'Qiraj · C Thun	AQ40	Intellect:6|SpellPower:37|SpellHit:1	Intellect:6|SpellPower:37|SpellHit:1	
23025	Seal of the Damned	60.49	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Stamina:17|SpellPower:21|SpellHit:1|SpellCrit:1	Stamina:17|SpellPower:21|SpellHit:1|SpellCrit:1	
23031	Band of the Inevitable	58.49	ok		naxx					4	Naxxramas · Noth the Plaguebringer	Naxx	SpellPower:36|SpellHit:1	SpellPower:36|SpellHit:1	
21707	Ring of Swarming Thought	58	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	SpellPower:26|SpellPen:20	SpellPower:26|SpellPen:20	
55286	Ring of Holy Light	46.88	ok		kara40					4	Tower of Karazhan · Trash Mobs-Tower of Karazhan	K40	Spirit:19|SpellHit:2	Spirit:19|SpellHit:2	
21836	Ritssyn's Ring of Chaos	42	ok		aq40					4	Temple of Ahn'Qiraj · Trash Mobs-Temple of Ahn'Qiraj	AQ40	Stamina:6|SpellPower:25|SpellCrit:1	Stamina:6|SpellPower:25|SpellCrit:1	
55103	Royal Seal of Greymane	39.49	ok		kara40					4	Tower of Karazhan · King	K40	SpellHit:1|SpellCrit:1	SpellHit:1|SpellCrit:1	
13001	Maiden's Circle	18.6	ok		rare						World drop	Rare spawn	Spirit:6|SpellPower:18	Spirit:6|SpellPower:18	
12543	Songstone of Ironforge	20.5	ok		dungeon						Blackrock Depths · Quest: The Princess's Surprise	Blackrock Depths	Intellect:7|Spirit:4|SpellPower:18	Intellect:7|Spirit:4|SpellPower:18	
12545	Eye of Orgrimmar	18.4	ok		dungeon						Blackrock Depths · Quest: The Princess Saved?	Blackrock Depths	Spirit:4|SpellPower:18	Spirit:4|SpellPower:18	
19518	Advisor's Ring	16.8	ok		pvp						PvP · Battleground reputation	Honor	Stamina:9|SpellPower:16|MP5:4	Stamina:9|SpellPower:16|MP5:4	
19522	Lorekeeper's Ring	16.8	ok		pvp						PvP · Battleground reputation	Honor	Stamina:9|SpellPower:16|MP5:4	Stamina:9|SpellPower:16|MP5:4	
35001	Band of Martial Binding	18	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:6|SpellPower:18	
35004	Band of Martial Accuracy	0	ok		pvp	pT			1,150 honor		Hall of Legends · Akogg Tuskblood · 1150 Honor Points	Honor		Stamina:7	
13392	The Postmaster's Seal	14.1	ok		dungeon					3	Stratholme · Third Postbox Opened: Postmaster Malown	Stratholme	Stamina:6|Intellect:3|Spirit:12|SpellPower:12	Stamina:6|Intellect:3|Spirit:12|SpellPower:12	
20682	Elemental Focus Band	27.3	ok		rep					4	Event · Abyssal Council	Abyssal Council	Stamina:8|Intellect:11|SpellPower:24	Stamina:8|Intellect:11|SpellPower:24	
21206	Signet Ring of the Bronze Dragonflight	23.7	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Stamina:6|Intellect:7|SpellPower:21|MP5:3	Stamina:6|Intellect:7|SpellPower:21|MP5:3	
21207	Signet Ring of the Bronze Dragonflight	25	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Stamina:7|Intellect:8|SpellPower:22|MP5:3	Stamina:7|Intellect:8|SpellPower:22|MP5:3	
21208	Signet Ring of the Bronze Dragonflight	28.2	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Stamina:8|Intellect:8|SpellPower:25|MP5:4	Stamina:8|Intellect:8|SpellPower:25|MP5:4	
21209	Signet Ring of the Bronze Dragonflight	29.2	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Stamina:8|Intellect:8|SpellPower:26|MP5:4	Stamina:8|Intellect:8|SpellPower:26|MP5:4	
21210	Signet Ring of the Bronze Dragonflight	31.7	ok		soon					4	Reputation · Brood of Nozdormu	Reputation	Stamina:8|Intellect:9|SpellPower:28|MP5:5	Stamina:8|Intellect:9|SpellPower:28|MP5:5	
21483	Ring of the Desert Winds	29.3	ok		aq20					3	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Intellect:9|SpellCrit:1|MP5:3|SpellPower:9	Intellect:9|SpellCrit:1|MP5:3|SpellPower:9	
23237	Ring of the Eternal Flame	20	ok		naxx					4	Naxxramas · Trash Mobs-Naxxramas	Naxx	Intellect:10|SpellCrit:1	Intellect:10|SpellCrit:1	
33281	Foulthorn Ring	41	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Intellect:10|SpellCrit:1|SpellPower:21	Intellect:10|SpellCrit:1|SpellPower:21	
55503	Loop of Unceasing Frost	15	ok		world					4	World boss · Cla'ckora	Cla'ckora	Stamina:16|SpellPower:15	Stamina:16|SpellPower:15	
56093	Stormcloud Signet	10.67	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Nature:21|MP5:4	Nature:21|MP5:4	
58222	Ring of the Brotherhood	25.49	ok		rep					4	Reputation · Thorium Brotherhood	Thorium Brotherhood	Stamina:11|Intellect:10|SpellHit:1	Stamina:11|Intellect:10|SpellHit:1	
60415	Ring of Twin Regeneration	12.2	ok		dungeon					3	Stormwind Vault · Tham'Grarr	Stormwind Vault	SpellPower:11|MP5:6	SpellPower:11|MP5:6	
61034	Band of the Marsh Bog	6.97	ok		dungeon					3	The Black Morass · Rotmaw	The Black Morass	Agility:12|Stamina:9|Intellect:6|Nature:11	Agility:12|Stamina:9|Intellect:6|Nature:11	
61205	Ring of Nature's Duality	34.61	ok		es					4	Emerald Sanctum · Solnius 1	ES	Intellect:7|Nature:33|Healing:40|SpellCrit:1	Intellect:7|Nature:33|Healing:40|SpellCrit:1	
61294	Dark Rider's Signet	12	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Stamina:13|SpellPower:12	Stamina:13|SpellPower:12	
11669	Naglering	0	ok		dungeon					3	Blackrock Depths	Blackrock Depths	Armor:50|Stamina:10|Defense:5	Armor:50|Stamina:10|Defense:5	
33212	Sorcerer's Loop	13.4	ok		pvp					3	PvP · Blood Ring	Honor	Armor:50|Stamina:12|Intellect:8|SpellPower:11	Armor:50|Stamina:12|Intellect:8|SpellPower:11	
33328	Wispwoven Loop	50.05	ok		th					4	Timbermaw Hold	Timbermaw Hold	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	Intellect:14|SpellCrit:1|Haste:1|SpellPower:16	
47380	Signet of the Dreamwalker	54.3	ok		naxx					4	Naxxramas	Naxx	Spirit:13|SpellPower:36|SpellCrit:1	Spirit:13|SpellPower:36|SpellCrit:1	
55516	Felforged Nathrezan Circlet	66.3	ok		kara40					4	Tower of Karazhan	K40	Stamina:7|Intellect:11|SpellPower:29|SpellCrit:2	Stamina:7|Intellect:11|SpellPower:29|SpellCrit:2	
55517	Felforged Nathrezan Aureole	19.7	ok		kara40					4	Tower of Karazhan	K40	Stamina:10|Intellect:9|Healing:73|SpellCrit:1	Stamina:10|Intellect:9|Healing:73|SpellCrit:1	
58088	True Band of Sulfuras	36.75	ok		mc					4	Molten Core	MC	Stamina:11|Intellect:13|Haste:1|SpellPower:20	Stamina:11|Intellect:13|Haste:1|SpellPower:20	
61051	Blackthorn Band	0	ok		dungeon					3	The Black Morass	The Black Morass	Stamina:13	Stamina:13	
#R
#S	Trinkets	2
19379	Neltharion's Tear	88.98	ok		bwl					4	Blackwing Lair · Nefarian	BWL	SpellPower:44|SpellHit:2	SpellPower:44|SpellHit:2	
60551	Pendant of the Faceless	56.49	ok		dungeon					4	Hateforge Quarry · Hargesh Doomcaller	Hateforge Quarry	SpellCrit:2|SpellHit:1	SpellCrit:2|SpellHit:1	
61450	The Mind's Key	48.49	ok		kara10					3	Lower Karazhan Halls · Grizikil	K10	SpellHit:1|SpellPower:26	SpellHit:1|SpellPower:26	
61564	Chromie's Broken Pocket Watch	47.98	ok		dungeon					3	Black Morass · Trash	Black Morass	Intellect:10|SpellHit:2	Intellect:10|SpellHit:2	
61014	Temporal Anomaly	45.49	ok		dungeon					4	Black Morass · Antnormi	Black Morass	SpellHit:1|SpellPower:23	SpellHit:1|SpellPower:23	
19947	Nat Pagle's Broken Reel	47.23	ok		zg					3	Zul'Gurub · Gahzranka	ZG			SpellHit:2.1
60501	Whip of Encouragement	38.55	ok		dungeon					3	Stormwind Vault · Vault Armory Equipment	Stormwind Vault	Haste:3	Haste:3	
13968	Eye of the Beast	34	ok		dungeon					3	Lower Blackrock Spire · Wyrmthalak	LBRS	SpellCrit:2	SpellCrit:2	
61700	Fabric of Time	31.4	ok		dungeon					3	Black Morass · Epidamu	Black Morass	SpellPower:30|MP5:7	SpellPower:30|MP5:7	
55501	Sphere of the Endless Gulch	30	ok		world					4	World boss · Clackora	Clackora	SpellPower:30	SpellPower:30	
18820	Talisman of Ephemeral Power	29.2	ok		mc					4	Molten Core · Magmadar	MC			SpellPower:29.2
12930	Briarwood Reed	29	ok		dungeon					3	Upper Blackrock Spire · Runewatcher	UBRS	SpellPower:29	SpellPower:29	
81364	Scale of Malygos	27.48	ok		rare					3	Rare spawn · Tarangos	Rare spawn	Intellect:10|SpellPower:16|Arcane:16	Intellect:10|SpellPower:16|Arcane:16	
61299	Shawl of the Castellan	25.7	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Dodge:1|Haste:2	Dodge:1|Haste:2	
18470	Royal Seal of Eldre'Thalas	23	ok		dungeon					3	Dire Maul (East) · Tome	Dire Maul (East)	SpellPower:23|Healing:22	SpellPower:23|Healing:22	
61563	Grimoire of Grells	22.49	ok		dungeon					3	Stormwind Vault · Trash	Stormwind Vault	SpellHit:1	SpellHit:1	
22268	Draconic Infused Emblem	20.8	ok		dungeon					3	Upper Blackrock Spire · Drakkisath	UBRS			SpellDmg:20.8|Healing:39.6
19950	Zandalarian Hero Charm	34	ok		zg					4	Zul'Gurub · Hakkar	ZG			SpellDmg:34|Healing:68
60559	Hatereaver Cog	12.85	ok		dungeon					3	Hateforge Quarry · Hatereaver Annihilator	Hateforge Quarry	Armor:120|Stamina:12|Haste:1	Armor:120|Stamina:12|Haste:1	
55363	Grail of Forgotten Memories	12.85	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:11|Haste:1	Stamina:11|Haste:1	
11832	Burst of Knowledge	12	ok		dungeon					3	Blackrock Depths · Flamelash	Blackrock Depths	SpellPower:12	SpellPower:12	
56035	Stormcloud Sigil	9.87	ok		crafted					2	Crafted · Jewelcrafting	Crafted	Nature:21	Nature:21	
17064	Shard of the Scale	3.2	ok		ony					4	Onyxia's Lair · 	Ony	MP5:16	MP5:16	
55268	Quicksilver Whirl	3	ok		crafted					2	Crafted · Jewelcrafting	Crafted	Strength:12|Intellect:10	Strength:12|Intellect:10	
18371	Mindtap Talisman	2.2	ok		dungeon					3	Dire Maul (West) · Magister Kalendris	Dire Maul (West)	MP5:11	MP5:11	
60809	Remains of the Lost	1.9	ok		dungeon					3	Karazhan Crypt · Trash	Karazhan Crypt	Spirit:19|CastRegen:5	Spirit:19|CastRegen:5	
19395	Rejuvenating Gem	1.8	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Healing:66|MP5:9	Healing:66|MP5:9	
61451	Sliver of Hope	1.4	ok		kara10					3	Lower Karazhan Halls · Clawlord Howlfang	K10	Healing:44|MP5:7	Healing:44|MP5:7	
51024	Cursed Idol	1	ok		rare					3	Rare spawn · Jal'akar	Rare spawn	MP5:5	MP5:5	
23046	The Restrained Essence of Sapphiron	61.7	ok		naxx					4	Naxxramas · Sapphiron	Naxx	SpellPower:40	SpellPower:40	SpellPower:21.7
61209	Shard of Nightmare	59.49	ok		es					4	Emerald Sanctum · Solnius 1	ES	SpellPower:37|SpellHit:1	SpellPower:37|SpellHit:1	
23001	Eye of Diminution	51	ok		naxx					4	Naxxramas · Thaddius	Naxx	SpellCrit:3	SpellCrit:3	
55093	Remains of Overwhelming Power	51	ok		kara40					4	Tower of Karazhan · Anomalus	K40	SpellPower:51	SpellPower:51	
21891	Shard of the Fallen Star	39	ok		aq40					4	Temple of Ahn'Qiraj · Trash	AQ40	SpellPower:39	SpellPower:39	
84501	Corrupted Reed	37	ok		es					4	Emerald Sanctum · Trash	ES	SpellPower:37	SpellPower:37	
55087	Jewel of Wild Magics	34	ok		kara40					4	Tower of Karazhan · Incantagos	K40	SpellCrit:2	SpellCrit:2	
61194	The Heart of Dreams	25.7	ok		es					4	Emerald Sanctum · Solnius 1	ES	Haste:2|Crit:2	Haste:2|Crit:2	
35005	Sigil of Authority	0	ok		pvp	pT			1,600 honor		Hall of Legends · Akogg Tuskblood · 1600 Honor Points	Honor			
58247	Champion's Insignia	0	ok		pvp	pT					Hall of Legends · Akogg Tuskblood · 5000 Honor Points, 250 Arena Points	Honor		Stamina:25	
21473	Eye of Moam	200.3	ok		aq20					3	Ruins of Ahn'Qiraj · Moam	AQ20	SpellPen:120	SpellPen:120	SpellDmg:8.3
33244	Kodiak's Collar	18	ok		th					3	Timbermaw Hold · Rotgrowl	Timbermaw Hold	Agility:15|SpellPower:18	Agility:15|SpellPower:18	
33276	Unity of the Timbermaw	15	ok		th					4	Timbermaw Hold · Chieftain Partath	Timbermaw Hold	SpellPower:15	SpellPower:15	
33294	Droplet of Nordrassil	120	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	SpellDmg:80|SpellPower:40	SpellDmg:80|SpellPower:40	
42196	Timberheart Dreamcatcher	26	ok		crafted					4	Crafted · Enchanting	Crafted	SpellPower:26	SpellPower:26	
58254	Miniature Astrolabium	10.98	ok		rep					3	Reputation · Shen'dralar	Shen'dralar	Spirit:13|Arcane:16|MP5:6	Spirit:13|Arcane:16|MP5:6	
83563	Pearl of the Tides	33.2	ok		rep					4	Event · Abyssal Council	Abyssal Council	SpellPower:32|MP5:6	SpellPower:32|MP5:6	
13213	Smolderweb's Eye	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
13515	Ramstein's Lightning Bolts	0	ok		dungeon					3	Stratholme	Stratholme			
19289	Darkmoon Card: Maelstrom	0	ok		dungeon					4	Dire Maul (East)	Dire Maul (East)			
21488	Fetish of Chitinous Spikes	0	ok		aq20					3	Ruins of Ahn'Qiraj	AQ20			
33147	Mar'kali, the Midnight Star	0	ok		rep					4	Reputation · Draenei Exiles	Draenei Exiles			
33211	Smuggled First War Insignia	14.2	ok		pvp					3	PvP · Blood Ring	Honor	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
33248	Fetish of the Endless Bond	0	ok		th					4	Timbermaw Hold	Timbermaw Hold	Stamina:15	Stamina:15	
33253	Heart of Decay	0	ok		th					4	Timbermaw Hold	Timbermaw Hold			
41060	Refined Plague Strain	0	ok		rare					3	World drop	Rare spawn			
55505	The Scythe of Elune	34	ok		bwl					5	Blackwing Lair	BWL	SpellCrit:2	SpellCrit:2	
58244	Sigil of Ancient Accord	0	ok		mc					4	Molten Core	MC			
61059	Mossheart's Heart	0	ok		dungeon					3	The Black Morass	The Black Morass	Armor:145	Armor:145	
61243	Vial of Potent Venoms	0	ok		kara10					4	Lower Karazhan Halls	K10			
83450	Soul of the Spider	0	ok		dungeon					3	Karazhan Crypt	Karazhan Crypt			
84504	Lasher's Whip	0	ok		es					4	Emerald Sanctum	ES	Stamina:15	Stamina:15	
#R
#S	2H Weapon	1
19356	Staff of the Shadow Flame	128.5	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:29|Spirit:18|SpellCrit:2|SpellPower:84	Intellect:29|Spirit:18|SpellCrit:2|SpellPower:84	
19355	Shadow Wing Focus Staff	105.79	ok		bwl					4	Blackwing Lair · Firemaw	BWL	Intellect:32|Spirit:17|SpellHit:1|SpellPower:72	Intellect:32|Spirit:17|SpellHit:1|SpellPower:72	
20069	Ironbark Staff	90	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:200|Intellect:10|SpellCrit:2|SpellPower:53	Armor:200|Intellect:10|SpellCrit:2|SpellPower:53	
18842	Staff of Dominance	81.6	ok		mc					4	Molten Core · Golemagg	MC	Intellect:34|Spirit:14|SpellCrit:1|SpellPower:53	Intellect:34|Spirit:14|SpellCrit:1|SpellPower:53	
19884	Jin'do's Judgement	77.78	ok		zg					4	Zul'Gurub · Jin'do the Hexxer	ZG	Intellect:10|SpellHit:2|MP5:14|SpellPower:27	Intellect:10|SpellHit:2|MP5:14|SpellPower:27	
21188	Fist of Cenarius	74	check		rep					4	Reputation · Cenarion Circle	Cenarion Circle	SpellPower:40|SpellCrit:2	SpellPower:40|SpellCrit:2	
55365	Rudeus' Focusing Cane	63.99	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Stamina:15|Intellect:24|Spirit:13|SpellHit:1|SpellPower:33	Stamina:15|Intellect:24|Spirit:13|SpellHit:1|SpellPower:33	
60418	Sealbreaker Staff	61	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Intellect:14|Spirit:8|SpellPower:24|SpellPen:20	Intellect:14|Spirit:8|SpellPower:24|SpellPen:20	
81363	Staff of Azure Domination	58.59	ok		rare					4	Rare spawn · Tarangos	Rare spawn	Intellect:18|Spirit:17|SpellHit:1|SpellPower:29	Intellect:18|Spirit:17|SpellHit:1|SpellPower:29	
61031	Riftweaver	55.89	ok		dungeon					3	The Black Morass · Antnormi	The Black Morass	Intellect:12|Spirit:8|SpellHit:1|SpellPower:29	Intellect:12|Spirit:8|SpellHit:1|SpellPower:29	
22335	Lord Valthalak's Staff of Command	55.49	ok		dungeon					3	Upper Blackrock Spire · Lord Valthalak	UBRS	Stamina:11|Intellect:10|SpellPower:30|SpellHit:1	Stamina:11|Intellect:10|SpellPower:30|SpellHit:1	
17113	Amberseal Keeper	52.4	ok		world					4	World boss · Kazzak	Kazzak	Intellect:20|MP5:12|SpellPower:44	Intellect:20|MP5:12|SpellPower:44	
80541	Quel'dorei Magister's Staff	51.99	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	
80641	Revantusk Mystic's Staff	51.99	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	Intellect:11|SpellPower:25|MP5:6|SpellHit:1	
23124	Staff of Balzaphon	49.7	ok		dungeon					3	Stratholme · Balzaphon	Stratholme	Stamina:8|Intellect:10|Spirit:7|SpellPower:29|SpellCrit:1	Stamina:8|Intellect:10|Spirit:7|SpellPower:29|SpellCrit:1	
18534	Rod of the Ogre Magi	44.9	ok		dungeon					3	Dire Maul (North) · TRIBUTERUN	Dire Maul (North)	Intellect:14|Spirit:7|SpellCrit:1|SpellPower:23	Intellect:14|Spirit:7|SpellCrit:1|SpellPower:23	
55241	Garnet Guardian Stave	39.19	ok		crafted					2	Crafted · Jewelcrafting	Crafted	Intellect:9|SpellHit:1|SpellPower:14	Intellect:9|SpellHit:1|SpellPower:14	
81375	Staff of the Lost Druid	38.8	ok		rare					3	Rare spawn · Mallon The Moontouched	Rare spawn	Intellect:16|Arcane:34|Nature:34	Intellect:16|Arcane:34|Nature:34	
84603	Rod of the Churning Hourglass	38.55	ok		rep					3	Reputation · Wardens of Time	Wardens of Time	Agility:15|Stamina:16|Haste:3|AP:112	Agility:15|Stamina:16|Haste:3|AP:112	
20258	Zulian Ceremonial Staff	36.8	ok		zg					3	Zul'Gurub · Trash Mobs-Zul'Gurub	ZG	Intellect:16|SpellPower:32	Intellect:16|SpellPower:32	
55348	Kirel'narak, the Death Sentence	226	ok		kara40					4	Tower of Karazhan · Mephistroth	K40	Intellect:34|SpellPower:180|SpellCrit:2|MP5:9	Intellect:34|SpellPower:180|SpellCrit:2|MP5:9	
22799	Soulseeker	209.3	ok		naxx					4	Naxxramas · Kel Thuzard	Naxx	Stamina:30|Intellect:31|SpellPower:126|SpellCrit:2|SpellPen:25	Stamina:30|Intellect:31|SpellPower:126|SpellCrit:2|SpellPen:25	
22589	Atiesh, Greatstaff of the Guardian	206.98	ok		aq40					5	Temple of Ahn'Qiraj · C Thun	AQ40	Stamina:31|Intellect:32|Spirit:24|SpellHit:2|SpellPower:150	Stamina:31|Intellect:32|Spirit:24|SpellHit:2|SpellPower:150	
22800	Brimstone Staff	183.98	ok		naxx					4	Naxxramas · Loatheb	Naxx	Stamina:31|Intellect:30|SpellHit:2|SpellPower:113|SpellCrit:1	Stamina:31|Intellect:30|SpellHit:2|SpellPower:113|SpellCrit:1	
21273	Blessed Qiraji Acolyte Staff	147.88	ok		aq40					4	Temple of Ahn'Qiraj · Skeram	AQ40	Intellect:33|SpellPower:76|SpellHit:2|SpellCrit:1	Intellect:33|SpellPower:76|SpellHit:2|SpellCrit:1	
21452	Staff of the Ruins	107.79	ok		aq20					4	Ruins of Ahn'Qiraj · Ossirian the Unscarred	AQ20	Intellect:23|Spirit:14|SpellPower:60|SpellCrit:1|SpellHit:1	Intellect:23|Spirit:14|SpellPower:60|SpellCrit:1|SpellHit:1	
21128	Staff of the Qiraji Prophets	79.4	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Intellect:22|Spirit:8|SpellPower:72	Intellect:22|Spirit:8|SpellPower:72	
22809	Maul of the Redeemed Crusader	58.85	ok		naxx					4	Naxxramas · The Four Horsemen	Naxx	Intellect:20|Haste:1|SpellPower:40	Intellect:20|Haste:1|SpellPower:40	
873	Staff of Jordan	30.4	ok		rare						World drop	Rare spawn	Intellect:11|Spirit:11|SpellPower:26	Intellect:11|Spirit:11|SpellPower:26	
18082	Zum'rah's Vexing Cane	24	ok		dungeon						Zul'Farrak · Witch Doctor Zumrah	Zul'Farrak	Intellect:10|SpellPower:21	Intellect:10|SpellPower:21	
10844	Spire of Hakkar	19.6	ok		dungeon						Sunken Temple · Avatar of Hakkar	Sunken Temple	Spirit:16|SpellPower:18	Spirit:16|SpellPower:18	
33902	Strategist's Destroyer	56.2	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Stamina:25|Intellect:24|SpellCrit:1|SpellPower:32	
33904	Strategist's War Staff	59.6	ok		pvp	pT			18,000 honor		Hall of Legends · Gazol Madaxe · 8000 Honor Points	Honor		Stamina:36|Intellect:23|Spirit:17|SpellPower:51	
13161	Trindlehaven Staff	21.5	ok		dungeon					3	Lower Blackrock Spire · Overlord Wyrmthalak	LBRS	Stamina:12|Intellect:25|SpellPower:14	Stamina:12|Intellect:25|SpellPower:14	
19101	Whiteout Staff	19.8	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:25|Intellect:16|SpellPower:15	Stamina:25|Intellect:16|SpellPower:15	
19102	Crackling Staff	19.8	ok	A	rep					3	Reputation · Stormpike Guard	Stormpike Guard	Stamina:25|Intellect:16|SpellPower:15	Stamina:25|Intellect:16|SpellPower:15	
19566	Advisor's Gnarled Staff	35	ok		pvp					3	PvP · Warsong Gulch	Honor	Stamina:21|Intellect:10|SpellPower:32	Stamina:21|Intellect:10|SpellPower:32	
19570	Lorekeeper's Staff	35	ok		pvp					3	PvP · Warsong Gulch	Honor	Stamina:21|Intellect:10|SpellPower:32	Stamina:21|Intellect:10|SpellPower:32	
20654	Amethyst War Staff	36.7	ok		rep					3	Event · Abyssal Council	Abyssal Council	Stamina:6|Intellect:9|SpellPower:34	Stamina:6|Intellect:9|SpellPower:34	
21703	Hammer of Ji'zhi	36.6	ok		aq40					4	Temple of Ahn'Qiraj · The Prophet Skeram	AQ40	Strength:16|Stamina:26|Intellect:22|SpellPower:30	Strength:16|Stamina:26|Intellect:22|SpellPower:30	
21806	Gavel of Qiraji Authority	25	ok		aq20					3	Ruins of Ahn'Qiraj · Captain Qeez	AQ20	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	Strength:15|Stamina:15|Intellect:16|SpellPower:19|MP5:6	
22208	Lavastone Hammer	23.6	ok		dungeon					3	Blackrock Depths · Magmus	Blackrock Depths	Strength:10|Stamina:14|Intellect:12|SpellPower:20	Strength:10|Stamina:14|Intellect:12|SpellPower:20	
22333	Hammer of Divine Might	31.5	ok		dungeon					3	Scholomance · Kormok	Scholomance	Stamina:13|Intellect:15|SpellPower:27	Stamina:13|Intellect:15|SpellPower:27	
33152	Prestor's Rod of Command	105.4	ok		ony					4	Onyxia's Lair · Broodcommander Axelus	Ony	Stamina:25|Intellect:28|SpellCrit:1|SpellPower:80	Stamina:25|Intellect:28|SpellCrit:1|SpellPower:80	
55366	Spire of Channeled Power	23.4	ok		crafted					3	Crafted · Jewelcrafting	Crafted	Intellect:16|Spirit:16|SpellCrit:1|Healing:37	Intellect:16|Spirit:16|SpellCrit:1|Healing:37	
55504	Anchor of the Wavecutter	35.3	ok		world					4	World boss · Cla'ckora	Cla'ckora	Strength:13|Intellect:11|Hit:1|SpellPower:32	Strength:13|Intellect:11|Hit:1|SpellPower:32	
61185	Dawnstone Hammer	25.8	ok		crafted					4	Crafted · Blacksmithing	Crafted	Stamina:9|Intellect:25|Spirit:13|SpellCrit:1|Healing:81	Stamina:9|Intellect:25|Spirit:13|SpellCrit:1|Healing:81	
61264	Ansirem's Runeweaver	30	ok		kara10					4	Lower Karazhan Halls · Moroes	K10	Armor:275|Stamina:16|SpellPower:30	Armor:275|Stamina:16|SpellPower:30	
12969	Seeping Willow	0	ok		dungeon					3	Upper Blackrock Spire	UBRS			
33140	Draenethyst Juggernaut	0	ok		rep					3	Reputation · Draenei Exiles	Draenei Exiles	Agility:6|Stamina:7	Agility:6|Stamina:7	
41076	Aspect of Seradane	0	ok		es					4	Emerald Sanctum	ES	Agility:28|Hit:1	Agility:28|Hit:1	
60333	Azshara Keeper's Staff	16.6	ok		dungeon					3	Dire Maul (West)	Dire Maul (West)	Intellect:20|Arcane:20	Intellect:20|Arcane:20	
60546	Doomcaller Staff	6.4	ok		dungeon					3	Hateforge Quarry	Hateforge Quarry	Intellect:11|Spirit:31	Intellect:11|Spirit:31	
#R
#S	1H Weapon	1
19360	Lok'amir il Romathis	90.2	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:18|Spirit:8|SpellPower:84	Intellect:18|Spirit:8|SpellPower:84	
19347	Claw of Chromaggus	69.9	ok		bwl					4	Blackwing Lair · Chromaggus	BWL	Intellect:17|SpellPower:64|MP5:4	Intellect:17|SpellPower:64|MP5:4	
17070	Fang of the Mystics	60.8	ok		world					4	World boss · Azuregos	Azuregos	Intellect:10|SpellCrit:1|MP5:4|SpellPower:40	Intellect:10|SpellCrit:1|MP5:4|SpellPower:40	
20070	Sageclaw	57	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	
20214	Mindfang	57	ok		pvp					4	PvP · Battleground reputation	Honor	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	Armor:80|Stamina:14|SpellPower:40|SpellCrit:1	
17105	Aurastone Hammer	29	ok		mc					4	Molten Core · Garr	MC	Intellect:10|MP5:5|SpellPower:25	Intellect:10|MP5:5|SpellPower:25	
19903	Fang of Venoxis	28.2	ok		zg					4	Zul'Gurub · Venoxis	ZG	Intellect:8|Spirit:6|SpellPower:24|MP5:6	Intellect:8|Spirit:6|SpellPower:24|MP5:6	
18878	Sorcerous Dagger	25.1	ok		mc					4	Molten Core · Lucifron	MC	Intellect:17|SpellPower:20	Intellect:17|SpellPower:20	
61255	Tuning Fork of Charged Lightning	21.78	ok		kara10					3	Lower Karazhan Halls · Lord Blackwald II	K10	Nature:19|Haste:1	Nature:19|Haste:1	
22688	Verimonde's Last Resort	21.4	ok		rep					3	Reputation · Argent Dawn	Argent Dawn	Stamina:7|Intellect:8|SpellPower:19	Stamina:7|Intellect:8|SpellPower:19	
19890	Jin'do's Hexxer	19.7	ok		zg					4	Zul'Gurub · Jindo	ZG	Intellect:9|Healing:51|SpellCrit:1	Intellect:9|Healing:51|SpellCrit:1	
81360	Claw of Taranassz	17	ok		rare					3	Rare spawn · Tarangos	Rare spawn	SpellCrit:1|Crit:1	SpellCrit:1|Crit:1	
13964	Witchblade	16.4	ok		dungeon					3	Scholomance · Darkmaster Gandling	Scholomance	Intellect:8|SpellPower:14	Intellect:8|SpellPower:14	
18321	Energetic Rod	15.5	ok		dungeon					3	Dire Maul (East) · Alzzin	Dire Maul (East)	Intellect:5|SpellPower:14	Intellect:5|SpellPower:14	
18048	Mastersmith's Hammer	15.5	ok		dungeon					3	Upper Blackrock Spire · Goraluk Anvilcrack	UBRS	Intellect:5|SpellPower:14	Intellect:5|SpellPower:14	
80529	Quel'dorei Magister's Channeling Blade	14.7	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:7|SpellPower:12|MP5:3	Intellect:7|SpellPower:12|MP5:3	
80629	Revantusk Mystic's Chanting Blade	14.7	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:7|SpellPower:12|MP5:3	Intellect:7|SpellPower:12|MP5:3	
61566	Windchanneler	11.67	ok		dungeon					3	The Black Morass · Trash Mobs-The Black Morass	The Black Morass	Intellect:6|Nature:21	Intellect:6|Nature:21	
13360	Gift of the Elven Magi	11	ok		dungeon					3	Stratholme · Balnazzar	Stratholme	Intellect:10|SpellPower:8	Intellect:10|SpellPower:8	
61022	Dagger of the Currents	6.98	ok		dungeon					3	The Black Morass · Time-Lord Epochronos	The Black Morass	Stamina:5|Nature:14|MP5:2	Stamina:5|Nature:14|MP5:2	
55120	Al'Kazeth, Claw of Ruptured Elements	172.59	ok		kara40					4	Tower of Karazhan · Rupturan	K40	Intellect:13|Spirit:12|SpellPower:128|SpellHit:1|SpellCrit:1	Intellect:13|Spirit:12|SpellPower:128|SpellHit:1|SpellCrit:1	
55128	Comet Signaller	160.5	ok		kara40					4	Tower of Karazhan · Kruul	K40	Intellect:15|SpellPower:140|SpellPen:10	Intellect:15|SpellPower:140|SpellPen:10	
22988	The End of Dreams	99.9	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Intellect:13|SpellPower:95|AP:322|MP5:5	Intellect:13|SpellPower:95|AP:322|MP5:5	
22803	Midnight Haze	98.6	ok		naxx					4	Naxxramas · Grobbulus	Naxx	Stamina:20|Intellect:12|SpellPower:95	Stamina:20|Intellect:12|SpellPower:95	
84500	Lucid Nightmare	66.59	ok		es					4	Emerald Sanctum · Trash Mobs-Emerald Sanctum	ES	Intellect:10|Spirit:11|SpellPower:40|SpellHit:1	Intellect:10|Spirit:11|SpellPower:40|SpellHit:1	
21466	Stinger of Ayamiss	55.1	ok		aq20					4	Ruins of Ahn'Qiraj · Ayamiss the Hunter	AQ20	Intellect:7|SpellCrit:1|SpellPower:36	Intellect:7|SpellCrit:1|SpellPower:36	
21407	Mace of Unending Life	43.3	ok		aq20					4	Ruins of Ahn'Qiraj · Moam	AQ20	Armor:50|Strength:9|Agility:7|Intellect:11|Dodge:1|SpellPower:40|AP:196	Armor:50|Strength:9|Agility:7|Intellect:11|Dodge:1|SpellPower:40|AP:196	
21802	The Lost Kris of Zedd	31	ok		aq20					3	Ruins of Ahn'Qiraj · Trash Mobs-Ruins of Ahn'Qiraj	AQ20	Stamina:6|SpellCrit:1|SpellPower:14	Stamina:6|SpellCrit:1|SpellPower:14	
33915	Strategist's Spellblade	70.4	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:14|Intellect:8|SpellCrit:1|SpellPower:51	
11922	Blood-etched Blade	6	ok		dungeon					3	Blackrock Depths · Summoner's Tomb	Blackrock Depths	Stamina:12|SpellPower:6	Stamina:12|SpellPower:6	
20720	Dark Whisper Blade	19	ok		rare					3	World drop	Rare spawn	Stamina:6|SpellPower:19	Stamina:6|SpellPower:19	
33130	Crackling Earthfury Claw	65.4	ok		rep					4	Reputation · Earthen Ring	Earthen Ring	Spirit:14|SpellPower:47|SpellCrit:1	Spirit:14|SpellPower:47|SpellCrit:1	
33283	Fang of the First Called	67.3	ok		th					4	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Stamina:11|Intellect:11|SpellPower:64	Stamina:11|Intellect:11|SpellPower:64	
55555	Ivonor, Maiden's Mallet	20.5	ok		aq40					4	Temple of Ahn'Qiraj · Ouro	AQ40	Stamina:10|Intellect:9|Healing:143|MP5:4|SpellCrit:1	Stamina:10|Intellect:9|Healing:143|MP5:4|SpellCrit:1	
60543	Wrench of Creation	3.29	ok		dungeon					3	Hateforge Quarry · Engineer Figgles	Hateforge Quarry	Nature:7	Nature:7	
12582	Keris of Zul'Serak	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
12794	Masterwork Stormhammer	0	ok		dungeon					3	Upper Blackrock Spire	UBRS			
13183	Venomspitter	0	ok		dungeon					3	Lower Blackrock Spire	LBRS			
19100	Electrified Dagger	0	ok		rep					3	Reputation · Stormpike Guard	Stormpike Guard	Agility:10	Agility:10	
19908	Sceptre of Smiting	0	ok		zg					3	Zul'Gurub	ZG			
20578	Emerald Dragonfang	0	ok		wbl					4	World boss	World boss	Agility:13	Agility:13	
23221	Misplaced Servo Arm	0	ok		naxx					4	Naxxramas	Naxx			
33138	Draenethyst Kris	0	ok		rep					3	Reputation · Draenei Exiles	Draenei Exiles			
55041	Wildhammer Stormcaller	0	ok		rep					4	Reputation · Wildhammer Clan	Wildhammer Clan	Strength:7|Stamina:11|Crit:1	Strength:7|Stamina:11|Crit:1	
60422	The Ripper	0	ok		dungeon					4	Stormwind Vault	Stormwind Vault			
#R
#S	Off-hand	1
83482	Distress Signal Pulser	59.58	ok		wbl					4	World boss · Ostarius	Ostarius	Intellect:12|SpellHit:2|SpellPower:11	Intellect:12|SpellHit:2|SpellPower:11	
22329	Scepter of Interminable Focus	48.49	ok		dungeon					3	Stratholme · Sothos & Jarien	Stratholme	SpellPower:9|SpellHit:1|SpellCrit:1	SpellPower:9|SpellHit:1|SpellCrit:1	
19891	Jin'do's Bag of Whammies	43.79	ok		zg					4	Zul'Gurub · Jindo	ZG	Intellect:11|SpellPower:18|SpellHit:1	Intellect:11|SpellPower:18|SpellHit:1	
61268	Sigil of the Brood	37.4	ok		kara10					4	Lower Karazhan Halls · Brood Queen Araxxna	K10	Intellect:8|SpellPower:18|SpellCrit:1	Intellect:8|SpellPower:18|SpellCrit:1	
19315	Therazane's Touch	33	ok		pvp					4	PvP · Battleground reputation	Honor	SpellPower:33	SpellPower:33	
19366	Master Dragonslayer's Orb	32.2	ok		bwl					4	Blackwing Lair · Nefarian	BWL	Intellect:14|SpellPower:28	Intellect:14|SpellPower:28	
20582	Trance Stone	29.6	ok		wbl					4	World boss · Taerar	Taerar	Stamina:9|Intellect:9|Spirit:9|SpellPower:26	Stamina:9|Intellect:9|Spirit:9|SpellPower:26	
60431	Almanac of Savagery	25.7	ok		dungeon					3	Stormwind Vault · Aszosh Grimflame	Stormwind Vault	Armor:50|Strength:5|Agility:6|Stamina:12|Haste:2	Armor:50|Strength:5|Agility:6|Stamina:12|Haste:2	
55361	Empowered Domination Rod	23.3	ok		crafted					4	Crafted · Jewelcrafting	Crafted	Intellect:11|SpellPower:20	Intellect:11|SpellPower:20	
60387	Sivaxis Tundra Shard	23.29	ok		rare					3	Rare spawn · Admiral Barean Westwind	Rare spawn	Spirit:8|SpellHit:1	Spirit:8|SpellHit:1	
22253	Tome of the Lost	20.1	ok		dungeon					3	Upper Blackrock Spire · General Drakkisath	UBRS	Intellect:7|SpellPower:18	Intellect:7|SpellPower:18	
51778	Lost Crusader's Artifact	20	ok		world					4	World boss · Dark Reaver of Karazhan	Dark Reaver of Karazhan	Intellect:6|Spirit:4|Healing:29|SpellCrit:1|MP5:4	Intellect:6|Spirit:4|Healing:29|SpellCrit:1|MP5:4	
19308	Tome of Arcane Domination	18.62	ok		pvp					4	PvP · Battleground reputation	Honor	Arcane:34|MP5:3	Arcane:34|MP5:3	
80539	Quel'dorei Magister's Focus	18.4	ok	A	rep					3	Reputation · Silvermoon Remnant	Silvermoon Remnant	Intellect:10|SpellPower:15|MP5:2	Intellect:10|SpellPower:15|MP5:2	
80639	Revantusk Mystic's Hex Skull	18.4	ok	H	rep					3	Reputation · Revantusk Trolls	Revantusk Trolls	Intellect:10|SpellPower:15|MP5:2	Intellect:10|SpellPower:15|MP5:2	
19142	Fire Runed Grimoire	17.3	ok		mc					4	Molten Core · Magmadar	MC	Intellect:21|SpellPower:11	Intellect:21|SpellPower:11	
19922	Arlokk's Hoodoo Stick	17	ok		zg					3	Zul'Gurub · Arlokk	ZG	Stamina:8|SpellCrit:1|Healing:22	Stamina:8|SpellCrit:1|Healing:22	
23156	Blackwood's Thigh	12.9	ok		dungeon					3	Scholomance · Lord Blackwood	Scholomance	Stamina:12|Intellect:13|SpellPower:9	Stamina:12|Intellect:13|SpellPower:9	
23049	Sapphiron's Left Eye	67.89	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Stamina:12|Intellect:8|SpellPower:26|SpellCrit:1|SpellHit:1	Stamina:12|Intellect:8|SpellPower:26|SpellCrit:1|SpellHit:1	
21597	Royal Scepter of Vek'lor	62.19	ok		aq40					4	Temple of Ahn'Qiraj · Emperors	AQ40	Intellect:9|SpellCrit:1|SpellHit:1|SpellPower:20	Intellect:9|SpellCrit:1|SpellHit:1|SpellPower:20	
22937	Gem of Nerubis	44	ok		naxx					4	Naxxramas · Anub Rekhan	Naxx	Stamina:14|Intellect:10|SpellPen:10|SpellPower:25	Stamina:14|Intellect:10|SpellPen:10|SpellPower:25	
21471	Talon of Furious Concentration	40.4	ok		aq20					4	Ruins of Ahn'Qiraj · Moam	AQ20	Intellect:8|SpellPower:21|SpellCrit:1	Intellect:8|SpellPower:21|SpellCrit:1	
84509	Emerald Rod	6.2	ok		es					4	Emerald Sanctum · Trash Mobs-Emerald Sanctum	ES	Intellect:12|Spirit:10|MP5:8	Intellect:12|Spirit:10|MP5:8	
22994	Digested Hand of Power	4.8	ok		naxx					4	Naxxramas · Gluth	Naxx	Intellect:8|MP5:12	Intellect:8|MP5:12	
23029	Noth's Frigid Heart	4.8	ok		naxx					4	Naxxramas · Noth the Plaguebringer	Naxx	Intellect:10|Spirit:8|Healing:53|MP5:5	Intellect:10|Spirit:8|Healing:53|MP5:5	
23048	Sapphiron's Right Eye	3.8	ok		naxx					4	Naxxramas · Sapphiron	Naxx	Intellect:10|Healing:62|MP5:4	Intellect:10|Healing:62|MP5:4	
11904	Spirit of Aquementas	20	ok		soon						Quest: It's Dangerous to Go Alone	Quest	SpellPower:20	SpellPower:20	
7685	Orb of the Forgotten Seer	12	ok		dungeon						Scarlet Monastery · Bloodmage Thalnos	Scarlet Monastery	SpellPower:12	SpellPower:12	
33916	Strategist's Tome of Destruction	24.2	ok		pvp	pT			14,000 honor		Hall of Legends · Gazol Madaxe · 6000 Honor Points	Honor		Stamina:15|Intellect:14|SpellPower:20	
33282	Fluctuating Rod	14.2	ok		th					3	Timbermaw Hold · Selenaxx Foulheart	Timbermaw Hold	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	Strength:8|Agility:8|Stamina:8|Intellect:8|Spirit:8|SpellPower:11	
33300	Cenarius' Teachings	38.4	ok		th					4	Timbermaw Hold · Ursol	Timbermaw Hold	Intellect:8|SpellPower:36	Intellect:8|SpellPower:36	
58213	Smoldaris’ Fractured Eye	47.38	ok		mc					4	Molten Core · Smoldaris	MC	Stamina:11|Intellect:8|SpellHit:2	Stamina:11|Intellect:8|SpellHit:2	
60417	Skull of Tham	18.3	ok		dungeon					3	Stormwind Vault · Tham'Grarr	Stormwind Vault	Intellect:8|Spirit:9|SpellPower:15	Intellect:8|Spirit:9|SpellPower:15	
#R
#S	Idol	1
61293	Idol of the Moonfang		ok		kara10					4	Lower Karazhan Halls · Clawlord Howlfang	K10			
55497	Idol of Ebb and Flow		ok		world					4	World boss · Clackora	Clackora			
23197	Idol of the Moon		ok		rare					3	World drop	Rare spawn			
61455	Idol of the Emerald Rot		ok		es					4	Emerald Sanctum · Solnius 1	ES			
#R
]]
OG_DATA.parts.ench_bal = [[
#G	Head
19787	Presence of Sight	40.49	ok			SpellPower:18|SpellHit:1
92007	Invocation of Expansive Mind	40	ok			SpellPen:25
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	2.4	ok			Intellect:8
#G	Neck/Ring
56074	Graceful Agate Gemstone	9.6	ok			SpellPen:6
56016	Arcane Emerald Gemstone	5	ok			SpellDmg:5
42191	Crystalized Topaz Gemstone	4.77	ok			Arcane:9
56018	Enchanted Emerald Gemstone	4.23	ok			Nature:9
56112	Ancient Dwarven Gemstone	3	ok			SpellPower:3
#G	Shoulders
23545	Power of the Scourge	32	ok			SpellPower:15|SpellCrit:1
20076	Zandalar Signet of Mojo	18	ok			SpellPower:18
#G	Cloak
	Enchant Cloak - Subtlety		ok			
#G	Chest
	Enchant Chest - Greater Stats	1.6	ok			Intellect:4|Spirit:4|Stamina:4
	Enchant Chest - Mighty Mana		ok			
#G	Wrists
	Enchant Bracer - Superior Spell Penetration	24	ok			SpellPen:15
	Enchant Bracer - Spell Power	12	ok			SpellDmg:12
	Enchant Bracer - Greater Intellect	2.1	ok			Intellect:7
#G	Gloves
	Enchant Gloves - Minor Haste	12.85	ok			Haste:1
	Enchant Gloves - Arcane Power	10.6	ok			Arcane:20
	Enchant Gloves - Nature Power	9.4	ok			Nature:20
#G	Waist
61785	Dreamsteel Belt Buckle	3	ok			Intellect:10
42203	Ceremonial Belt Buckle	1.2	ok			Intellect:4
#G	Legs
19787	Presence of Sight	40.49	ok			SpellPower:18|SpellHit:1
92007	Invocation of Expansive Mind	40	ok			SpellPen:25
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	2.4	ok			Intellect:8
#G	Boots
	Enchant Boots - Major Intellect	2.7	ok			Intellect:9
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Superior Stamina		ok			Stamina:15
#G	2H Weapon
	Enchant Weapon - Spell Power	30	ok			SpellPower:30
	Enchant 2H Weapon - Major Intellect	2.7	ok			Intellect:9
#G	1H Weapon
	Enchant Weapon - Spell Power	30	ok			SpellPower:30
	Enchant Weapon - Mighty Intellect	6.6	ok			Intellect:22
]]
OG_DATA.parts.sets = [[
#X	t0	Wildheart Raiment	T0	cat,bear,resto,bal	2,4,6,8	8	T	dungeon
#B	2	
#B	4	AP:26|SpellPower:15
#B	6	AP:26|SpellPower:15
#B	8	AP:26|SpellPower:15
#T	2	+200 Armor.
#T	4	+26 Attack Power.
#T	4	Increases damage and healing done by magical spells and effects by up to 15.
#T	6	When struck in combat has a chance of returning 300 mana, 10 rage, or 40 energy to the wearer.
#T	8	+8 All Resistances.
#P	Wildheart Cowl
#P	Wildheart Spaulders
#P	Wildheart Vest
#P	Wildheart Bracers
#P	Wildheart Gloves
#P	Wildheart Belt
#P	Wildheart Kilt
#P	Wildheart Boots
#I	16720	Wildheart Cowl	Head	Armor:141|Strength:6|Stamina:10|Intellect:20|Spirit:20
#I	16718	Wildheart Spaulders	Shoulders	Armor:127|Stamina:9|Intellect:18|Spirit:8
#I	16706	Wildheart Vest	Chest	Armor:176|Stamina:13|Intellect:20|Spirit:20
#I	16714	Wildheart Bracers	Wrists	Armor:71|Strength:7|Intellect:15
#I	16717	Wildheart Gloves	Gloves	Armor:105|Intellect:9|Spirit:21
#I	16716	Wildheart Belt	Waist	Armor:93|Stamina:9|Intellect:17|Spirit:10
#I	16719	Wildheart Kilt	Legs	Armor:150|Strength:13|Agility:12|Stamina:14|Intellect:14|Spirit:14
#I	16715	Wildheart Boots	Boots	Armor:115|Stamina:10|Intellect:9|Spirit:17
#X	t1f	Cenarion Harness	T1	cat,bear	3,5,8	8	T	mc
#B	3	
#B	5	
#B	8	
#T	3	Reduces the cooldown of Faerie Fire (Feral) by 2 seconds.
#T	5	Reduces the energy cost of Tiger's Fury by 5.
#T	8	Ferocious Bite has a 20% chance per combo point spent to put you into a frenzy, increasing the attack speed of your next 5 attacks by 15%.
#P	Cenarion Helmet
#P	Cenarion Shoulderpads
#P	Cenarion Raiments
#P	Cenarion Wristguards
#P	Cenarion Handguards
#P	Cenarion Girdle
#P	Cenarion Pants
#P	Cenarion Treads
#I	47338	Cenarion Helmet	Head	Armor:163|Strength:19|Agility:14|Stamina:15|Intellect:19|Crit:1
#I	47339	Cenarion Shoulderpads	Shoulders	Armor:150|Strength:14|Agility:16|Intellect:15|Hit:1
#I	47340	Cenarion Raiments	Chest	Armor:200|Agility:19|Stamina:15|Intellect:17|AP:42|Hit:1
#I	47341	Cenarion Wristguards	Wrists	Armor:88|Strength:12|Agility:12|Stamina:11|Intellect:12
#I	47342	Cenarion Handguards	Gloves	Armor:125|Strength:17|Agility:21|Crit:1
#I	47343	Cenarion Girdle	Waist	Armor:113|Strength:13|Agility:14|Stamina:12|Intellect:13|Crit:1
#I	47344	Cenarion Pants	Legs	Armor:175|Strength:16|Agility:16|Stamina:16|Intellect:16|Spirit:16|Hit:1|Haste:1
#I	47345	Cenarion Treads	Boots	Armor:138|Agility:17|Stamina:12|Intellect:14|AP:30|Hit:1
#X	t1r	Cenarion Raiment	T1	resto	3,5,8	8	T	mc
#B	3	
#B	5	SpellCrit:2
#B	8	SpellCrit:2
#T	3	Damage dealt by Thorns increased by 4 and duration increased by 50%.
#T	5	Improves your chance to get a critical strike with spells by 2%.
#T	8	Reduces the cooldown of your Tranquility and Hurricane spells by 50%.
#P	Cenarion Helm
#P	Cenarion Spaulders
#P	Cenarion Vestments
#P	Cenarion Bracers
#P	Cenarion Gloves
#P	Cenarion Belt
#P	Cenarion Leggings
#P	Cenarion Boots
#I	16834	Cenarion Helm	Head	Armor:163|Stamina:26|Intellect:28|Spirit:13|SpellPower:12|Healing:11
#I	16836	Cenarion Spaulders	Shoulders	Armor:150|Stamina:13|Intellect:20|Spirit:10|MP5:4|SpellPower:11|Healing:7
#I	16833	Cenarion Vestments	Chest	Armor:200|Stamina:23|Intellect:24|Spirit:16|MP5:3|SpellPower:12|Healing:11
#I	16830	Cenarion Bracers	Wrists	Armor:88|Stamina:13|Intellect:14|Spirit:13|SpellPower:6|Healing:7
#I	16831	Cenarion Gloves	Gloves	Armor:125|Stamina:17|Intellect:18|Spirit:15|SpellPower:11|Healing:7
#I	16828	Cenarion Belt	Waist	Armor:113|Stamina:10|Intellect:22|Spirit:10|MP5:4|SpellPower:9|Healing:7
#I	16835	Cenarion Leggings	Legs	Armor:175|Stamina:18|Intellect:19|Spirit:20|SpellCrit:1|MP5:4|SpellPower:12|Healing:11
#I	16829	Cenarion Boots	Boots	Armor:138|Stamina:16|Intellect:13|Spirit:15|MP5:3|SpellPower:11|Healing:7
#X	t1b	Cenarion Regalia	T1	bal	3,5,8	8	T	mc
#B	3	SpellCrit:2
#B	5	SpellCrit:2
#B	8	SpellCrit:2
#T	3	Improves your chance to get a critical strike with spells by 2%.
#T	5	Reduce the Mana costs of your Balance spells by 15%.
#T	8	Your landing Balance spells have a 10% chance to heal the lowest health friendly target within 30 yards for 150 health.
#P	Cenarion Circlet
#P	Cenarion Mantle
#P	Cenarion Vest
#P	Cenarion Wristbands
#P	Cenarion Handwraps
#P	Cenarion Sash
#P	Cenarion Trousers
#P	Cenarion Slippers
#I	47330	Cenarion Circlet	Head	Armor:163|Stamina:11|Intellect:23|Spirit:17|SpellCrit:1|SpellPower:21
#I	47331	Cenarion Mantle	Shoulders	Armor:150|Stamina:6|Intellect:18|Spirit:14|SpellHit:1|SpellPower:11
#I	47332	Cenarion Vest	Chest	Armor:200|Stamina:16|Intellect:20|Spirit:10|SpellHit:1|SpellPower:28
#I	47333	Cenarion Wristbands	Wrists	Armor:88|Stamina:10|Intellect:13|Spirit:15|SpellPower:16
#I	47334	Cenarion Handwraps	Gloves	Armor:125|Stamina:11|Intellect:17|Spirit:14|SpellCrit:1|SpellPower:15
#I	47335	Cenarion Sash	Waist	Armor:113|Stamina:13|Intellect:18|Spirit:10|SpellHit:1|SpellPower:14
#I	47336	Cenarion Trousers	Legs	Armor:175|Stamina:13|Intellect:22|Spirit:17|SpellCrit:1|SpellPower:28
#I	47337	Cenarion Slippers	Boots	Armor:138|Stamina:9|Intellect:16|Spirit:11|SpellPower:25
#X	t2f	Stormrage Harness	T2	cat,bear	3,5,8	8	T	bwl
#B	3	
#B	5	
#B	8	
#T	3	Increase the damage and duration of Thorns by 100%.
#T	5	Reduces the Rage cost of your Savage Bite by 5.
#T	8	Increase Defenses by 30 while Frenzied Regeneration is active.
#P	Stormrage Helmet
#P	Stormrage Shoulderpads
#P	Stormrage Raiments
#P	Stormrage Wristguards
#P	Stormrage Handguards
#P	Stormrage Girdle
#P	Stormrage Pants
#P	Stormrage Treads
#I	47354	Stormrage Helmet	Head	Armor:183|Strength:15|Agility:19|Stamina:25|Defense:7|Hit:1|Crit:1
#I	47355	Stormrage Shoulderpads	Shoulders	Armor:270|Strength:17|Agility:16|Stamina:21|Defense:5
#I	47356	Stormrage Raiments	Chest	Armor:300|Strength:14|Agility:16|Stamina:33|Defense:8|Hit:1
#I	47357	Stormrage Wristguards	Wrists	Armor:120|Strength:15|Stamina:21|Defense:6
#I	47358	Stormrage Handguards	Gloves	Armor:163|Strength:7|Agility:18|Stamina:15|Defense:6|Crit:1|Dodge:1
#I	47359	Stormrage Girdle	Waist	Armor:126|Strength:12|Agility:15|Stamina:19|Defense:4|Hit:1|Dodge:1
#I	47360	Stormrage Pants	Legs	Armor:225|Strength:17|Agility:18|Stamina:25|Defense:7|Hit:1
#I	47361	Stormrage Treads	Boots	Armor:276|Strength:19|Stamina:24|Crit:1
#X	t2r	Stormrage Raiment	T2	resto	3,5,8	8	T	bwl
#B	3	CastRegen:15
#B	5	CastRegen:15
#B	8	CastRegen:15
#T	3	Allows 15% of your Mana regeneration to continue while casting.
#T	5	Reduces the casting time of your Regrowth spell by 0.2 sec.
#T	8	Increases the duration of your Rejuvenation spell by 2 sec.
#P	Stormrage Cover
#P	Stormrage Pauldrons
#P	Stormrage Chestguard
#P	Stormrage Bracers
#P	Stormrage Gloves
#P	Stormrage Belt
#P	Stormrage Legguards
#P	Stormrage Boots
#I	16900	Stormrage Cover	Head	Armor:183|Stamina:20|Intellect:31|Spirit:12|MP5:6|SpellPower:15|Healing:15
#I	16902	Stormrage Pauldrons	Shoulders	Armor:169|Stamina:14|Intellect:21|Spirit:10|MP5:4|SpellPower:15|Healing:15
#I	16897	Stormrage Chestguard	Chest	Armor:225|Stamina:20|Intellect:25|Spirit:17|SpellCrit:1|SpellPower:22|Healing:20
#I	16904	Stormrage Bracers	Wrists	Armor:98|Stamina:11|Intellect:15|Spirit:12|SpellPower:15|Healing:18
#I	16899	Stormrage Gloves	Gloves	Armor:140|Stamina:13|Intellect:19|Spirit:15|SpellPower:22|Healing:20
#I	16903	Stormrage Belt	Waist	Armor:126|Stamina:12|Intellect:23|Spirit:10|MP5:4|SpellPower:14|Healing:13
#I	16901	Stormrage Legguards	Legs	Armor:197|Stamina:17|Intellect:26|Spirit:16|MP5:6|SpellPower:26|Healing:22
#I	16898	Stormrage Boots	Boots	Armor:154|Stamina:15|Intellect:17|Spirit:11|SpellCrit:1|SpellPower:14|Healing:13
#X	t2b	Stormrage Regalia	T2	bal	3,5,8	8	T	bwl
#B	3	
#B	5	
#B	8	
#T	3	Increase the mana regeneration of Owlkin Frenzy by 1%.
#T	5	Critical strikes with your Balance spells shield you, absorbing 250 damage for 6 sec.
#T	8	Casting Moonfire reduces the Mana cost of your Moonfire by 12% for 6 sec. Stacks up to 3 times.
#P	Stormrage Circlet
#P	Stormrage Mantle
#P	Stormrage Vest
#P	Stormrage Wristbands
#P	Stormrage Handwraps
#P	Stormrage Sash
#P	Stormrage Trousers
#P	Stormrage Slippers
#I	47346	Stormrage Circlet	Head	Armor:183|Stamina:19|Intellect:29|Spirit:13|SpellHit:1|SpellPower:30
#I	47347	Stormrage Mantle	Shoulders	Armor:169|Stamina:14|Intellect:22|Spirit:9|SpellCrit:1|SpellPower:24
#I	47348	Stormrage Vest	Chest	Armor:225|Stamina:21|Intellect:24|Spirit:15|SpellHit:2|SpellPower:26
#I	47349	Stormrage Wristbands	Wrists	Armor:98|Intellect:11|Spirit:8|SpellPower:26|Haste:1
#I	47350	Stormrage Handwraps	Gloves	Armor:140|Stamina:15|Intellect:16|Spirit:6|SpellPower:23|SpellCrit:1
#I	47351	Stormrage Sash	Waist	Armor:126|Stamina:16|Intellect:19|Spirit:13|SpellPower:22|SpellHit:1
#I	47352	Stormrage Trousers	Legs	Armor:197|Stamina:21|Intellect:24|Spirit:17|SpellPower:35|SpellCrit:1
#I	47353	Stormrage Slippers	Boots	Armor:154|Stamina:11|Intellect:15|Spirit:17|SpellPower:20|Haste:1
#X	zg	Haruspex's Garb	ZG	resto,bal	2,3,5	5	T	zg
#B	2	MP5:4
#B	3	MP5:4
#B	5	MP5:4
#T	2	Restores 4 mana per 5 sec.
#T	3	Increases the duration of Faerie Fire by 5 sec.
#T	5	Increases the critical hit chance of your Starfire spell 3%.
#P	Pristine Enchanted South Seas Kelp
#P	Zandalar Haruspex's Tunic
#P	Zandalar Haruspex's Bracers
#P	Zandalar Haruspex's Belt
#P	Wushoolay's Charm of Nature
#I	19613	Pristine Enchanted South Seas Kelp	Neck	Stamina:10|Intellect:13|Spirit:9
#I	19838	Zandalar Haruspex's Tunic	Chest	Armor:287|Stamina:15|Intellect:24|Spirit:23|Healing:33
#I	19840	Zandalar Haruspex's Bracers	Wrists	Armor:122|Stamina:9|Intellect:11|Spirit:11|Healing:24
#I	19839	Zandalar Haruspex's Belt	Waist	Armor:165|Stamina:10|Intellect:21|Spirit:12|Healing:15
#I	19955	Wushoolay's Charm of Nature	Trinket	
#X	t25f	Genesis Harness	T2.5	cat,bear	3,5	5		aq40
#B	3	
#B	5	
#T	3	Reduces the Energy cost of Rake, Shred, and Claw by 3.
#T	5	Damage of your Rake and Rip have a 6% and 10% chance respectively to empower your next Shred, Rake or Claw, increasing its critical strike chance and damage by 15%.
#P	Genesis Helmet
#P	Genesis Shoulderpads
#P	Genesis Raiments
#P	Genesis Pants
#P	Genesis Treads
#I	47367	Genesis Helmet	Head	Armor:192|Strength:15|Agility:22|Stamina:14|Intellect:21|Spirit:16|Crit:1|Hit:1
#I	47368	Genesis Shoulderpads	Shoulders	Armor:172|Strength:17|Agility:22|Stamina:19|Intellect:21|Haste:1
#I	47369	Genesis Raiments	Chest	Armor:253|Strength:27|Stamina:22|Intellect:24|Haste:2|Crit:2
#I	47370	Genesis Pants	Legs	Armor:207|Strength:25|Agility:15|Stamina:16|Intellect:28|Hit:1|Crit:1
#I	47371	Genesis Treads	Boots	Armor:158|Strength:22|Agility:19|Stamina:12|Intellect:10|Hit:1
#X	t25r	Genesis Raiment	T2.5	resto	3,5	5		aq40
#B	3	
#B	5	
#T	3	Reduces the cast time of your Healing Touch spell by 0.3 sec.
#T	5	Your Healing Touch spells heal targets affected by Rejuvenation and Regrowth each for 10% more.
#P	Genesis Helm
#P	Genesis Spaulders
#P	Genesis Vestments
#P	Genesis Leggings
#P	Genesis Boots
#I	47362	Genesis Helm	Head	Armor:192|Stamina:18|Intellect:23|Spirit:26|SpellCrit:1|Healing:40|MP5:6
#I	47363	Genesis Spaulders	Shoulders	Armor:172|Stamina:12|Intellect:16|Spirit:21|SpellCrit:1|Healing:35
#I	47364	Genesis Vestments	Chest	Armor:253|Stamina:19|Intellect:23|Spirit:29|SpellCrit:1|Healing:51|MP5:6
#I	47365	Genesis Leggings	Legs	Armor:207|Stamina:16|Intellect:22|Spirit:26|SpellCrit:2|Healing:44
#I	47366	Genesis Boots	Boots	Armor:158|Stamina:14|Intellect:19|Spirit:17|SpellCrit:1|Healing:33
#X	t25b	Genesis Regalia	T2.5	bal	3,5	5		aq40
#B	3	SpellPower:40
#B	5	SpellPower:40
#T	3	Increases damage and healing done by magical spells and effects by up to 40.
#T	5	Reduces the cooldown of Rebirth by 10 minutes.
#P	Genesis Circlet
#P	Genesis Mantle
#P	Genesis Vest
#P	Genesis Trousers
#P	Genesis Slippers
#I	21353	Genesis Circlet	Head	Armor:192|Stamina:16|Intellect:20|Spirit:14|SpellCrit:2|SpellPower:32|MP5:5
#I	21354	Genesis Mantle	Shoulders	Armor:172|Stamina:13|Intellect:19|Spirit:10|SpellPower:27|SpellPen:10
#I	21357	Genesis Vest	Chest	Armor:253|Stamina:22|Intellect:24|Spirit:19|SpellCrit:1|SpellHit:1|SpellPower:30|SpellPen:20
#I	21356	Genesis Trousers	Legs	Armor:207|Stamina:19|Intellect:22|Spirit:16|SpellCrit:1|SpellHit:1|SpellPower:36
#I	21355	Genesis Slippers	Boots	Armor:158|Stamina:16|Intellect:17|Spirit:14|SpellHit:1|SpellPower:23|SpellPen:10
#X	t3f	Dreamwalker Harness	T3	cat,bear	2,4,6,8	9		naxx
#B	2	Dodge:2
#B	4	Dodge:2
#B	6	Dodge:2
#B	8	Dodge:2
#T	2	Increases your chance to dodge an attack by 2%.
#T	4	Increases your chance to hit with Growl and Challenging Roar by 5%.
#T	6	Increase the health contribution of Bear and Dire Bear Form by 25%.
#T	8	Using Savage Bite reduces all damage taken by 2% for 15 sec. Stacks up to 4 times.
#P	Dreamwalker Helmet
#P	Dreamwalker Shoulderpads
#P	Dreamwalker Raiments
#P	Dreamwalker Wristguards
#P	Dreamwalker Handwraps
#P	Dreamwalker Girdle
#P	Dreamwalker Pants
#P	Dreamwalker Treads
#P	Band of the Dreamwalker
#I	47381	Dreamwalker Helmet	Head	Armor:265|Stamina:31|Intellect:24|AP:40|Hit:1|Dodge:1|Defense:9
#I	47382	Dreamwalker Shoulderpads	Shoulders	Armor:290|Strength:19|Agility:18|Stamina:25|Dodge:1|Defense:7
#I	47383	Dreamwalker Raiments	Chest	Armor:380|Strength:21|Agility:19|Stamina:25|Defense:10|Hit:1
#I	47384	Dreamwalker Wristguards	Wrists	Armor:140|Strength:15|Agility:17|Stamina:24|Defense:6
#I	47385	Dreamwalker Handwraps	Gloves	Armor:178|Strength:22|Agility:18|Stamina:21|Defense:7|Dodge:1
#I	47386	Dreamwalker Girdle	Waist	Armor:137|Strength:14|Agility:17|Stamina:26|Defense:6|Hit:1|Dodge:1
#I	47387	Dreamwalker Pants	Legs	Armor:249|Strength:24|Agility:20|Stamina:29|Intellect:18|Defense:10|Crit:1
#I	47388	Dreamwalker Treads	Boots	Armor:284|Strength:18|Agility:23|Stamina:25|Defense:8|Hit:1
#I	47389	Band of the Dreamwalker	Ring	Armor:130|Strength:20|Stamina:25|Defense:5
#X	t3r	Dreamwalker Raiment	T3	resto	2,4,6,8	9		naxx
#B	2	
#B	4	
#B	6	
#B	8	
#T	2	Your Rejuvenation ticks have a chance to restore 60 mana, 8 energy, or 2 rage to your target.
#T	4	Reduces the mana cost of your Healing Touch, Regrowth, Rejuvenation, and Tranquility spells by 3%.
#T	6	Your initial cast and Regrowth ticks will increase the maximum health of your target by up to 50, stacking up to 7 times.
#T	8	On Healing Touch critical hits, you regain 30% of the mana cost of the spell.
#P	Dreamwalker Headpiece
#P	Dreamwalker Spaulders
#P	Dreamwalker Tunic
#P	Dreamwalker Bracers
#P	Dreamwalker Handguards
#P	Dreamwalker Belt
#P	Dreamwalker Legguards
#P	Dreamwalker Boots
#P	Ring of The Dreamwalker
#I	22490	Dreamwalker Headpiece	Head	Armor:205|Stamina:25|Intellect:31|Spirit:20|Healing:66
#I	22491	Dreamwalker Spaulders	Shoulders	Armor:186|Stamina:18|Intellect:22|Spirit:12|MP5:5|Healing:48
#I	22488	Dreamwalker Tunic	Chest	Armor:262|Stamina:29|Intellect:29|Spirit:19|Healing:66|MP5:8
#I	22495	Dreamwalker Bracers	Wrists	Armor:111|Stamina:14|Intellect:16|Healing:40|MP5:5
#I	22493	Dreamwalker Handguards	Gloves	Armor:158|Stamina:17|Intellect:22|Spirit:16|Healing:53
#I	22494	Dreamwalker Belt	Waist	Armor:142|Stamina:14|Intellect:23|Spirit:13|Healing:51|MP5:4
#I	22489	Dreamwalker Legguards	Legs	Armor:221|Stamina:22|Intellect:26|Spirit:20|Healing:66|MP5:8
#I	22492	Dreamwalker Boots	Boots	Armor:171|Stamina:20|Intellect:20|Spirit:14|Healing:46|MP5:5
#I	23064	Ring of The Dreamwalker	Ring	Stamina:16|Intellect:16|Spirit:16|Healing:46
#X	t3b	Dreamwalker Regalia	T3	bal	2,4,6,8	9		naxx
#B	2	
#B	4	
#B	6	
#B	8	
#T	2	Casting Innervate on a different friendly target now also applies an Innervate with 50% effectiveness on yourself.
#T	4	Increase the duration of Moonfire by 3 secs. and of Insect Swarm by 2 secs.
#T	6	Damage of your Moonfire and Insect Swarm has a 8% chance to increase Nature and Arcane damage taken by 3% for 6 sec.
#T	8	Entering an Eclipse increases your casting speed by 10% for 8 sec.
#P	Dreamwalker Circlet
#P	Dreamwalker Mantle
#P	Dreamwalker Vest
#P	Dreamwalker Wristbands
#P	Dreamwalker Handwraps
#P	Dreamwalker Sash
#P	Dreamwalker Trousers
#P	Dreamwalker Slippers
#P	Signet of the Dreamwalker
#I	47372	Dreamwalker Circlet	Head	Armor:205|Stamina:23|Intellect:27|Spirit:22|SpellPower:28|SpellHit:2|SpellCrit:1
#I	47373	Dreamwalker Mantle	Shoulders	Armor:186|Stamina:12|Intellect:18|Spirit:12|SpellPower:26|SpellHit:1
#I	47374	Dreamwalker Vest	Chest	Armor:262|Stamina:16|Intellect:24|Spirit:22|SpellPower:44|SpellHit:1|SpellCrit:1
#I	47375	Dreamwalker Wristbands	Wrists	Armor:111|Stamina:15|Intellect:14|SpellPower:26|Haste:1
#I	47376	Dreamwalker Handwraps	Gloves	Armor:158|Stamina:14|Intellect:19|Spirit:15|SpellPower:28|Haste:2
#I	47377	Dreamwalker Sash	Waist	Armor:142|Stamina:12|Intellect:16|SpellPower:36|SpellHit:1
#I	47378	Dreamwalker Trousers	Legs	Armor:221|Stamina:17|Intellect:24|Spirit:21|SpellPower:43|SpellCrit:1
#I	47379	Dreamwalker Slippers	Boots	Armor:171|Stamina:17|Intellect:18|SpellPower:22|SpellCrit:2
#I	47380	Signet of the Dreamwalker	Ring	Spirit:13|SpellPower:36|SpellCrit:1
#X	cad	Cadaverous Garb	Pre-raid	cat,bear	2,3,4,5	5	T	dungeon
#B	2	Defense:3
#B	3	Defense:3|AP:10
#B	4	Defense:3|AP:10
#B	5	Defense:3|AP:10|Hit:2
#T	2	Increased Defense +3.
#T	3	+10 Attack Power.
#T	4	+15 All Resistances.
#T	5	Improves your chance to hit by 2%.
#P	Cadaverous Armor
#P	Cadaverous Gloves
#P	Cadaverous Belt
#P	Cadaverous Leggings
#P	Cadaverous Walkers
#I	14637	Cadaverous Armor	Chest	Armor:172|Strength:8|Agility:8|AP:60
#I	14640	Cadaverous Gloves	Gloves	Armor:107|Stamina:9|AP:44
#I	14636	Cadaverous Belt	Waist	Armor:97|Stamina:12|AP:40
#I	14638	Cadaverous Leggings	Legs	Armor:150|Stamina:18|AP:52
#I	14641	Cadaverous Walkers	Boots	Armor:118|Stamina:20|AP:24
#X	dev	Devilsaur Armor	Pre-raid	cat,bear	2	2	T	crafted
#B	2	Hit:2
#T	2	Improves your chance to hit by 2%.
#P	Devilsaur Gauntlets
#P	Devilsaur Leggings
#I	15063	Devilsaur Gauntlets	Gloves	Armor:103|Stamina:9|AP:28|Crit:1
#I	15062	Devilsaur Leggings	Legs	Armor:148|Stamina:12|AP:46|Crit:1
#X	pvpr	Champion's Refuge	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	AP:40
#B	4	AP:40
#B	6	AP:40
#T	2	+40 Attack Power.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Champion's Dragonhide Headguard
#P	Champion's Dragonhide Shoulders
#P	Legionnaire's Dragonhide Chestpiece
#P	Blood Guard's Dragonhide Grips
#P	Legionnaire's Dragonhide Leggings
#P	Blood Guard's Dragonhide Treads
#I	23253	Champion's Dragonhide Headguard	Head	Armor:198|Strength:16|Agility:12|Stamina:16|Intellect:16|Spirit:8|SpellPower:18
#I	23254	Champion's Dragonhide Shoulders	Shoulders	Armor:206|Strength:12|Agility:6|Stamina:12|Intellect:12|Spirit:6|SpellPower:14
#I	22877	Legionnaire's Dragonhide Chestpiece	Chest	Armor:218|Strength:13|Agility:12|Stamina:13|Intellect:12|Crit:1|SpellPower:15
#I	22863	Blood Guard's Dragonhide Grips	Gloves	Armor:115|Strength:13|Agility:10|Stamina:12|Intellect:9
#I	22878	Legionnaire's Dragonhide Leggings	Legs	Armor:215|Strength:12|Agility:12|Stamina:12|Intellect:12|Spirit:5|SpellCrit:1|SpellPower:14
#I	22852	Blood Guard's Dragonhide Treads	Boots	Armor:126|Strength:13|Agility:6|Stamina:13|Intellect:6|Spirit:6|SpellPower:14
#X	pvpw	Warlord's Sanctuary	PvP	cat,bear	2,3,6	6	T	pvp
#B	2	
#B	3	
#B	6	AP:40
#T	2	+20 Stamina.
#T	2	Reduces damage taken from critical hits and damage over time effects by 3%.
#T	3	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+40 Attack Power.
#P	Warlord's Dragonhide Helmet
#P	Warlord's Dragonhide Epaulets
#P	Warlord's Dragonhide Hauberk
#P	General's Dragonhide Gloves
#P	General's Dragonhide Leggings
#P	General's Dragonhide Boots
#I	16550	Warlord's Dragonhide Helmet	Head	Armor:209|Strength:20|Agility:19|Stamina:19|Intellect:15|Spirit:7|SpellPower:18|Crit:1
#I	16551	Warlord's Dragonhide Epaulets	Shoulders	Armor:215|Strength:14|Agility:14|Stamina:13|Intellect:11|Spirit:11|SpellPower:18
#I	16549	Warlord's Dragonhide Hauberk	Chest	Armor:260|Strength:25|Agility:14|Stamina:19|Intellect:13|SpellPower:21|Crit:1
#I	16555	General's Dragonhide Gloves	Gloves	Armor:173|Strength:20|Agility:19|Stamina:15|SpellPower:12
#I	16552	General's Dragonhide Leggings	Legs	Armor:216|Strength:24|Agility:18|Stamina:18|Intellect:15|Spirit:13|Crit:1
#I	16554	General's Dragonhide Boots	Boots	Armor:176|Strength:18|Agility:11|Stamina:14|Intellect:10|Spirit:10|SpellPower:16
#X	pvpf1	Combatant's Sanctuary	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Combatant's Dragonhide Helmet
#P	Combatant's Dragonhide Epaulets
#P	Combatant's Dragonhide Hauberk
#P	Combatant's Dragonhide Gloves
#P	Combatant's Dragonhide Leggings
#P	Combatant's Dragonhide Boots
#I	33530	Combatant's Dragonhide Helmet	Head	Armor:158|Strength:13|Agility:14|Stamina:27|Intellect:10|Crit:1
#I	33531	Combatant's Dragonhide Epaulets	Shoulders	Armor:146|Strength:11|Agility:12|Stamina:23|Intellect:8
#I	33532	Combatant's Dragonhide Hauberk	Chest	Armor:196|Strength:15|Agility:12|Stamina:25|Intellect:8|Crit:1
#I	33533	Combatant's Dragonhide Gloves	Gloves	Armor:122|Strength:15|Agility:10|Stamina:22|Intellect:7
#I	33534	Combatant's Dragonhide Leggings	Legs	Armor:170|Agility:14|Stamina:25|Intellect:8|Crit:1|AP:36
#I	33535	Combatant's Dragonhide Boots	Boots	Armor:134|Strength:13|Stamina:21|Intellect:13|Crit:1
#X	pvpf2	Partisan's Sanctuary	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Partisan's Dragonhide Helmet
#P	Partisan's Dragonhide Epaulets
#P	Partisan's Dragonhide Hauberk
#P	Partisan's Dragonhide Gloves
#P	Partisan's Dragonhide Leggings
#P	Partisan's Dragonhide Boots
#I	33536	Partisan's Dragonhide Helmet	Head	Armor:183|Strength:16|Agility:18|Stamina:33|Intellect:14|Crit:1|Hit:1
#I	33537	Partisan's Dragonhide Epaulets	Shoulders	Armor:169|Strength:13|Agility:15|Stamina:26|Intellect:10|Crit:1
#I	33538	Partisan's Dragonhide Hauberk	Chest	Armor:225|Strength:17|Agility:14|Stamina:33|Intellect:10|Crit:1|Haste:1
#I	33539	Partisan's Dragonhide Gloves	Gloves	Armor:140|Strength:17|Agility:14|Stamina:25|Intellect:10|Crit:1
#I	33540	Partisan's Dragonhide Leggings	Legs	Armor:197|Agility:16|Stamina:33|Intellect:10|Crit:1|AP:42
#I	33541	Partisan's Dragonhide Boots	Boots	Armor:154|Strength:16|Stamina:26|Intellect:15|Crit:1
#X	pvpf3	Veteran's Sanctuary	PvP	cat,bear	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#P	Veteran's Dragonhide Helmet
#P	Veteran's Dragonhide Epaulets
#P	Veteran's Dragonhide Hauberk
#P	Veteran's Dragonhide Gloves
#P	Veteran's Dragonhide Leggings
#P	Veteran's Dragonhide Boots
#I	33542	Veteran's Dragonhide Helmet	Head	Armor:203|Strength:17|Agility:20|Stamina:38|Intellect:16|Crit:1|Hit:1|Dodge:1
#I	33543	Veteran's Dragonhide Epaulets	Shoulders	Armor:196|Strength:16|Agility:18|Stamina:31|Intellect:12|Crit:1|Haste:1
#I	33544	Veteran's Dragonhide Hauberk	Chest	Armor:262|Strength:17|Agility:16|Stamina:38|Intellect:16|Crit:1|Haste:1|AP:28
#I	33545	Veteran's Dragonhide Gloves	Gloves	Armor:156|Strength:17|Agility:14|Stamina:28|Intellect:12|Crit:1|Hit:1
#I	33546	Veteran's Dragonhide Leggings	Legs	Armor:220|Agility:18|Stamina:36|Intellect:13|Crit:2|AP:46
#I	33547	Veteran's Dragonhide Boots	Boots	Armor:164|Strength:15|Stamina:24|Intellect:14|Crit:2|Dodge:1
#X	pvpb1	Tactician's Sanctuary	PvP	bal	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Tactician's Dragonhide Helmet
#P	Tactician's Dragonhide Epaulets
#P	Tactician's Dragonhide Hauberk
#P	Tactician's Dragonhide Gloves
#P	Tactician's Dragonhide Leggings
#P	Tactician's Dragonhide Boots
#I	33548	Tactician's Dragonhide Helmet	Head	Armor:158|Stamina:23|Intellect:18|Spirit:13|SpellCrit:1|SpellPower:18
#I	33549	Tactician's Dragonhide Epaulets	Shoulders	Armor:146|Stamina:18|Intellect:15|Spirit:8|SpellPower:16
#I	33550	Tactician's Dragonhide Hauberk	Chest	Armor:196|Stamina:22|Intellect:15|Spirit:7|SpellCrit:1|SpellPower:21|SpellPen:10
#I	33551	Tactician's Dragonhide Gloves	Gloves	Armor:122|Stamina:17|Intellect:13|Spirit:7|SpellPower:16|SpellPen:10
#I	33552	Tactician's Dragonhide Leggings	Legs	Armor:170|Stamina:21|Intellect:16|Spirit:9|SpellCrit:1|SpellPower:21
#I	33553	Tactician's Dragonhide Boots	Boots	Armor:134|Stamina:19|Intellect:14|Spirit:6|SpellPower:18
#X	pvpb2	Strategist's Sanctuary	PvP	bal	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Strategist's Dragonhide Helmet
#P	Strategist's Dragonhide Epaulets
#P	Strategist's Dragonhide Hauberk
#P	Strategist's Dragonhide Gloves
#P	Strategist's Dragonhide Leggings
#P	Strategist's Dragonhide Boots
#I	33554	Strategist's Dragonhide Helmet	Head	Armor:183|Stamina:30|Intellect:24|Spirit:16|SpellCrit:1|SpellPower:26
#I	33555	Strategist's Dragonhide Epaulets	Shoulders	Armor:169|Stamina:23|Intellect:17|Spirit:9|SpellCrit:1|SpellPower:22
#I	33556	Strategist's Dragonhide Hauberk	Chest	Armor:225|Stamina:29|Intellect:18|Spirit:10|SpellCrit:1|SpellHit:1|SpellPower:24|SpellPen:10
#I	33557	Strategist's Dragonhide Gloves	Gloves	Armor:140|Stamina:22|Intellect:14|Spirit:8|SpellCrit:1|SpellPower:22|SpellPen:10
#I	33558	Strategist's Dragonhide Leggings	Legs	Armor:197|Stamina:29|Intellect:20|Spirit:9|SpellCrit:1|Haste:1|SpellPower:29
#I	33559	Strategist's Dragonhide Boots	Boots	Armor:154|Stamina:24|Intellect:17|Spirit:9|SpellPower:27
#X	pvpb3	Executor's Sanctuary	PvP	bal	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#P	Executor's Dragonhide Helmet
#P	Executor's Dragonhide Epaulets
#P	Executor's Dragonhide Hauberk
#P	Executor's Dragonhide Gloves
#P	Executor's Dragonhide Leggings
#P	Executor's Dragonhide Boots
#I	33560	Executor's Dragonhide Helmet	Head	Armor:193|Stamina:31|Intellect:22|Spirit:14|SpellCrit:2|SpellPower:37
#I	33561	Executor's Dragonhide Epaulets	Shoulders	Armor:186|Stamina:23|Intellect:16|Spirit:8|SpellCrit:2|SpellPower:22
#I	33562	Executor's Dragonhide Hauberk	Chest	Armor:211|Stamina:31|Intellect:20|Spirit:10|SpellCrit:2|SpellHit:1|SpellPower:32|SpellPen:10
#I	33563	Executor's Dragonhide Gloves	Gloves	Armor:156|Stamina:23|Intellect:15|Spirit:8|SpellCrit:2|SpellPower:22|SpellPen:10
#I	33564	Executor's Dragonhide Leggings	Legs	Armor:229|Stamina:35|Intellect:24|Spirit:11|SpellCrit:2|Haste:1|SpellPower:33
#I	33565	Executor's Dragonhide Boots	Boots	Armor:178|Stamina:27|Intellect:18|Spirit:8|SpellPower:38
#X	pvph1	Corpsman's Sanctuary	PvP	resto	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Corpsman's Dragonhide Helmet
#P	Corpsman's Dragonhide Epaulets
#P	Corpsman's Dragonhide Hauberk
#P	Corpsman's Dragonhide Gloves
#P	Corpsman's Dragonhide Leggings
#P	Corpsman's Dragonhide Boots
#I	33566	Corpsman's Dragonhide Helmet	Head	Armor:158|Stamina:27|Intellect:18|Spirit:17|Healing:20
#I	33567	Corpsman's Dragonhide Epaulets	Shoulders	Armor:146|Stamina:18|Intellect:15|Spirit:14|Healing:20
#I	33568	Corpsman's Dragonhide Hauberk	Chest	Armor:196|Stamina:25|Intellect:18|Spirit:18|Healing:26
#I	33569	Corpsman's Dragonhide Gloves	Gloves	Armor:122|Stamina:19|Intellect:15|Spirit:13|Healing:20
#I	33570	Corpsman's Dragonhide Leggings	Legs	Armor:170|Stamina:22|Intellect:20|Spirit:17|Healing:26
#I	33571	Corpsman's Dragonhide Boots	Boots	Armor:134|Stamina:20|Intellect:14|Spirit:12|Healing:18
#X	pvph2	Physician's Sanctuary	PvP	resto	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#P	Physician's Dragonhide Helmet
#P	Physician's Dragonhide Epaulets
#P	Physician's Dragonhide Hauberk
#P	Physician's Dragonhide Gloves
#P	Physician's Dragonhide Leggings
#P	Physician's Dragonhide Boots
#I	33572	Physician's Dragonhide Helmet	Head	Armor:183|Stamina:30|Intellect:23|Spirit:21|Healing:37
#I	33573	Physician's Dragonhide Epaulets	Shoulders	Armor:169|Stamina:22|Intellect:17|Spirit:15|Healing:33
#I	33574	Physician's Dragonhide Hauberk	Chest	Armor:225|Stamina:29|Intellect:23|Spirit:20|Healing:40|SpellCrit:1
#I	33575	Physician's Dragonhide Gloves	Gloves	Armor:140|Stamina:22|Intellect:17|Spirit:14|Healing:40
#I	33576	Physician's Dragonhide Leggings	Legs	Armor:197|Stamina:29|Intellect:23|Spirit:19|Healing:46
#I	33577	Physician's Dragonhide Boots	Boots	Armor:154|Stamina:24|Intellect:17|Spirit:13|Healing:24|SpellCrit:1
#X	pvph3	Field Medic's Sanctuary	PvP	resto	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#P	Field Medic's Dragonhide Helmet
#P	Field Medic's Dragonhide Epaulets
#P	Field Medic's Dragonhide Hauberk
#P	Field Medic's Dragonhide Gloves
#P	Field Medic's Dragonhide Leggings
#P	Field Medic's Dragonhide Boots
#I	33578	Field Medic's Dragonhide Helmet	Head	Armor:209|Stamina:35|Intellect:27|Spirit:24|Healing:73
#I	33579	Field Medic's Dragonhide Epaulets	Shoulders	Armor:196|Stamina:26|Intellect:20|Spirit:17|Healing:55
#I	33580	Field Medic's Dragonhide Hauberk	Chest	Armor:252|Stamina:32|Intellect:26|Spirit:22|Healing:73|SpellCrit:1
#I	33581	Field Medic's Dragonhide Gloves	Gloves	Armor:160|Stamina:25|Intellect:19|Spirit:14|Healing:53|Crit:1
#I	33582	Field Medic's Dragonhide Leggings	Legs	Armor:229|Stamina:34|Intellect:27|Spirit:22|Healing:68|MP5:5
#I	33583	Field Medic's Dragonhide Boots	Boots	Armor:183|Stamina:29|Intellect:20|Spirit:15|Healing:46|SpellCrit:1
]]
