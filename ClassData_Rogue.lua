-- OctoGear class data: Rogue. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796413593-af33. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.ROGUE = { version = "1796413593-af33", specs = {
  { key = "c1", name = "Assassination", host = "cat", w = { ["AP"] = 1, ["Agility"] = 2.38, ["Strength"] = 1.26, ["Crit"] = 17.92, ["Hit"] = 29.44, ["Haste"] = 18.56, ["WSkill"] = 10.8 }, wsrc = "Same as Combat (wowsims-turtle rogue defaults) (estimated, pinned for review)", sheet = [[
#S	Head	1
22718		111.24	ok		zg										
16908		106.12	ok		ony										
65026		98.32	ok		crafted										
22005		96.18	ok		dungeon										
16821		91.0	ok		mc										
60436		87.82	ok		dungeon										
61260		84.42	ok		kara10										
19945		79.84	ok		zg										
13404		76.8	ok		dungeon										
83436		72.94	pvp		pvp	p									
55522		72.84	ok		crafted										
83265		71.16	ok		rare										
61060		66.26	ok		dungeon										
82951		66.22	ok		dungeon										
16707		63.98	ok		dungeon										
11925		60.34	ok		dungeon										
16983		54.74	ok		rep										
33128		53.48	ok		rep										
18698		53.24	ok		dungeon										
12587		52.22	ok		dungeon										
18325		49.98	ok		dungeon										
11735		43.4	ok		dungeon										
60414		39.34	ok		dungeon										
19998		35.84	ok		rep										
22759		28.56	ok		rep										
14539		19.46	ok		dungeon										
81223		16.66	ok	H	rep										
16720		7.56	ok		dungeon										
#R
#S	Neck	1
19377		100.84	ok		bwl										
18404		75.92	ok		ony										
22340		65.14	ok		dungeon										
19856		57.92	ok		zg										
19491		57.82	ok		rep										
22659		47.92	ok		rep										
60348		39.52	ok		dungeon										
19534		38.08	pvp		pvp	p									
19538		38.08	pvp	A	pvp	p									
56072		37.12	ok		crafted										
61029		36.6	ok		dungeon										
60997		36.48	ok		dungeon										
18381		35.7	ok		dungeon										
19383		33.32	ok		bwl										
11933		32.0	ok		dungeon										
17111		30.94	ok		world										
13177		30.94	ok		dungeon										
81374		30.94	ok		rare										
17044		30.0	ok		dungeon										
61012		29.12	ok		rep										
17782		28.28	ok		mc										
12059		22.12	ok		dungeon										
20695		20.0	ok		rare										
33143		18.2	ok		rep										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
18205		17.92	ok		ony										
60460		15.12	ok		dungeon										
17065		11.34	ok		mc										
11755		7.56	ok		dungeon										
#R
#S	Shoulders	1
19389		135.7	ok		bwl										
16823		95.1	ok		mc										
19835		92.16	ok		zg										
83435		91.32	pvp		pvp	p									
22008		86.56	ok		dungeon										
16832		84.98	ok		bwl										
12927		82.88	ok		dungeon										
15058		62.36	ok		crafted										
60346		55.22	ok		dungeon										
13358		54.74	ok		dungeon										
22241		54.32	ok		dungeon										
20059		53.42	ok	A	pvp										
20194		53.42	ok	H	rep										
13116		52.36	ok		rare										
16708		52.36	ok		dungeon										
19689		44.94	ok		rep										
18374		43.68	ok		dungeon										
61045		40.46	ok		dungeon										
14503		36.4	ok		dungeon										
55523		29.44	ok		crafted										
20689		29.44	ok		rep										
18699		26.18	ok		dungeon										
50193		23.8	ok		dungeon										
13257		15.12	ok		dungeon										
11685		13.86	ok		dungeon										
81361		9.52	ok		rare										
81167		7.56	ok	H	rep										
#R
#S	Cloak	1
17102		80.44	ok		mc										
18541		69.44	ok		world										
20691		66.86	ok		rep										
21187		65.14	ok		rep										
58258		62.08	ok		rep										
19907		60.38	ok		zg										
19436		58.24	ok		bwl										
61249		57.16	ok		kara10										
13340		55.7	ok		dungeon										
20068		55.42	ok	H	pvp										
20073		55.42	ok	A	pvp										
61010		54.96	ok		rep										
55040		51.88	ok		rep										
19398		50.0	ok		bwl										
22269		40.46	ok		dungeon										
18511		40.46	ok		dungeon										
23127		36.4	ok		dungeon										
12552		35.7	ok		dungeon										
13122		35.7	ok		rare										
80506		32.76	ok		rep										
80606		32.76	ok		rep										
22712		28.0	ok		zg										
13397		27.86	ok		dungeon										
20219		25.48	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
60804		23.8	ok		dungeon										
22337		21.42	ok		dungeon										
18204		17.92	ok		world										
11930		16.66	ok		dungeon										
81373		16.66	ok		rare										
18328		16.38	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
18689		15.12	ok		dungeon										
17107		11.34	ok		mc										
18734		10.08	ok		dungeon										
#R
#S	Chest	1
16905		153.8	ok		bwl										
22009		132.66	ok		dungeon										
19685		105.6	ok		rep										
16820		99.54	ok		mc										
60390		96.18	ok		rare										
50427		95.92	ok		dungeon										
60910		92.86	ok		rep										
14637		89.12	ok		dungeon										
19834		79.84	ok		zg										
83434		79.52	pvp		pvp	p									
80517		77.42	ok		rep										
80617		77.42	ok		rep										
55524		64.84	ok		crafted										
60421		61.92	ok		dungeon										
12603		61.9	ok		dungeon										
16721		61.88	ok		dungeon										
65024		60.8	ok		crafted										
19688		59.5	ok		rep										
15056		54.4	ok		crafted										
19405		50.4	ok		bwl										
12793		48.86	ok		dungeon										
13944		48.44	ok		dungeon										
13378		47.32	ok		dungeon										
61543		43.12	ok		rare										
22661		42.84	ok		crafted										
61023		36.4	ok		dungeon										
80758		32.62	ok		dungeon										
19439		28.0	ok		bwl										
15064		13.86	ok		rep										
#R
#S	Wrists	1
16911		84.18	ok		bwl										
19687		62.76	ok		rep										
19587		61.6	pvp		pvp	p									
22668		52.08	ok		rep										
19589		51.8	pvp		pvp	p									
22004		48.3	ok		dungeon										
18375		47.8	ok		dungeon										
16825		47.6	ok		mc										
19836		44.66	ok		zg										
13120		40.74	ok		rare										
61449		38.78	ok		kara10										
12966		35.74	ok		dungeon										
16710		35.7	ok		dungeon										
22204		35.14	ok		dungeon										
58251		33.32	ok		rep										
83433		32.76	pvp		pvp	p									
61357		32.2	ok		crafted										
83263		32.06	ok		rare										
19146		30.24	ok		mc										
61565		29.44	ok		dungeon										
22663		28.56	ok		crafted										
61188		24.0	ok		kara10										
18700		16.66	ok		dungeon										
16714		8.82	ok		dungeon										
#R
#S	Gloves	1
60729		91.68	ok		rep										
18823		90.82	ok		mc										
16826		87.4	ok		mc										
19686		82.68	ok		rep										
18544		75.32	ok		world										
83463		73.82	ok		dungeon										
80520		71.7	ok		rep										
80620		71.7	ok		rep										
16907		71.54	ok		bwl										
22006		68.74	ok		dungeon										
21278		68.0	ok		crafted										
83430		65.84	pvp		pvp	p									
61267		61.6	ok		kara10										
19869		51.92	ok		zg										
15063		45.92	ok		crafted										
16712		44.66	ok		dungeon										
51023		44.36	ok		rare										
14640		44.0	ok		dungeon										
22662		42.84	ok		crafted										
13957		42.42	ok		dungeon										
13395		40.0	ok		dungeon										
60541		38.5	ok		dungeon										
20259		36.82	ok		zg										
18744		30.94	ok		dungeon										
81378		29.04	ok		rare										
19049		28.98	ok		rep										
18377		27.86	ok		dungeon										
60504		23.8	ok		dungeon										
18344		23.8	ok		dungeon										
61057		20.0	ok		dungeon										
#R
#S	Waist	1
81265		108.32	ok		mc										
20216		82.78	ok		zg										
16910		81.9	ok		bwl										
83447		79.22	ok		dungeon										
61359		78.2	ok		crafted										
18505		71.92	ok		dungeon										
19396		70.0	ok		bwl										
16827		69.72	ok		mc										
80519		66.84	ok		rep										
80619		66.84	ok		rep										
19163		66.64	ok		rep										
60550		61.24	ok		dungeon										
22002		59.36	ok		dungeon										
20045		55.92	ok	A	pvp										
20190		55.92	ok	H	rep										
13252		53.34	ok		dungeon										
22325		52.36	ok		dungeon										
20261		48.16	ok		zg										
83429		44.8	pvp		pvp	p									
16713		44.66	ok		dungeon										
13118		44.66	ok		rare										
14502		42.0	ok		dungeon										
11686		40.08	ok		dungeon										
14636		40.0	ok		dungeon										
19089		37.66	ok	H	rep										
19093		37.66	ok	A	rep										
13962		29.26	ok		dungeon										
19044		26.46	ok		rep										
22761		23.8	ok		rep										
11866		10.08	ok		dungeon										
#R
#S	Legs	1
16909		119.84	ok		mc										
61358		117.56	ok		crafted										
65025		111.62	ok		crafted										
16822		109.06	ok		mc										
18736		100.84	ok		dungeon										
22007		97.58	ok		dungeon										
22740		91.7	pvp	H	pvp	p									
22749		91.7	pvp	A	pvp	p									
80521		90.76	ok		rep										
80621		90.76	ok		rep										
65037		90.44	ok		dungeon										
55502		85.98	ok		world										
61265		85.68	ok		kara10										
19889		83.3	ok		zg										
83431		81.52	pvp		pvp	p									
16709		74.62	ok		dungeon										
81365		66.96	ok		rare										
15062		63.92	ok		crafted										
12963		59.26	ok		dungeon										
15057		55.04	ok		crafted										
55525		54.6	ok		crafted										
83454		54.32	ok		dungeon										
14638		52.0	ok		dungeon										
16719		44.94	ok		dungeon										
15065		35.28	ok		rep										
11821		21.84	ok		dungeon										
20665		17.92	ok		rep										
18298		13.86	ok		dungeon										
#R
#S	Boots	1
33074		116.68	ok		bwl										
19381		102.88	ok		bwl										
16906		96.5	ok		bwl										
65027		89.48	ok		crafted										
19906		79.42	ok		zg										
61271		69.52	ok		kara10										
83442		68.46	ok		dungeon										
80518		67.6	ok		rep										
80618		67.6	ok		rep										
58230		65.88	ok		rep										
61005		62.76	ok		rep										
16824		61.88	ok		mc										
60666		60.08	ok		dungeon										
22003		57.12	ok		dungeon										
20052		55.7	ok	A	pvp										
20186		55.7	ok	H	pvp										
12553		55.02	ok		dungeon										
18506		54.74	ok		dungeon										
16711		49.98	ok		dungeon										
22472		47.32	ok		dungeon										
83432		43.54	pvp		pvp	p									
58212		43.12	ok		mc										
60807		42.04	ok		dungeon										
13210		40.0	ok		dungeon										
11675		38.78	ok		dungeon										
16982		33.32	ok		rep										
60568		32.0	ok		dungeon										
18716		30.94	ok		dungeon										
14641		24.0	ok		dungeon										
20053		21.42	ok	A	pvp										
20167		21.42	ok	H	pvp										
22760		14.28	ok		rep										
18043		11.34	ok		dungeon										
#R
#S	Rings	2
17063		96.96	ok		mc										
19384		77.44	ok		bwl										
19432		71.26	ok		bwl										
18500		65.14	ok		dungeon										
19325		63.36	ok		rep										
19925		62.76	ok		zg										
61545		59.44	ok		rare										
21182		54.92	ok		rep										
18821		54.22	ok		mc										
80760		53.94	ok		dungeon										
56094		48.94	ok		dungeon										
19510		43.68	pvp	H	pvp	p									
19514		43.68	pvp		pvp	p									
60499		42.84	ok		dungeon										
55259		41.02	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19898		37.92	ok		zg										
20721		37.38	ok		rare										
22255		37.38	ok		dungeon										
18701		35.7	ok		dungeon										
61262		35.14	ok		kara10										
13098		33.92	ok		dungeon										
19376		33.32	ok		bwl										
60739		32.68	ok		dungeon										
60006		31.92	pvp		pvp	p									
60366		31.34	pvp		pvp	p									
19873		30.38	ok		zg										
56065		30.38	ok		crafted										
21189		29.44	ok		rep										
41062		29.44	ok		rare										
83268		29.44	ok		rare										
2246		29.26	ok		rare										
61034		28.56	ok		dungeon										
55263		28.56	ok		crafted										
60793		26.74	ok		dungeon										
12548		25.48	ok		dungeon										
81367		25.2	ok		rare										
60561		22.68	ok		dungeon										
56062		21.84	ok		bwl										
18399		21.7	ok		rep										
18522		17.64	ok		dungeon										
60334		17.22	ok		dungeon										
60465		15.12	ok		dungeon										
13373		14.7	ok		dungeon										
33123		12.6	ok		rep										
22331		8.82	ok		dungeon										
50189		7.14	ok		dungeon										
12544		5.04	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		114.88	ok		bwl										
60501		55.68	ok		dungeon										
61299		37.12	ok		kara10										
13965		35.84	ok		dungeon										
18537		34.0	ok		dungeon										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		18.56	ok		crafted										
60559		18.56	ok		dungeon										
60570		11.9	ok		dungeon										
61263		0.0	ok		kara10										
#R
#S	1H Weapon	1
19346		84.94	ok		bwl										
33157		77.8	ok		ony										
19335		65.34	ok		bwl										
61453		64.62	ok		kara10										
19351		54.0	ok		bwl										
19352		50.96	ok		bwl										
18832		50.68	ok		mc										
61001		50.16	ok		rep										
22384		47.36	ok		crafted										
19859		45.92	ok		zg										
19865		45.92	ok		zg										
84600		44.56	ok		rep										
58257		44.1	ok		rep										
81003		43.2	ok		zg										
83564		43.2	ok		rep										
83445		42.14	ok		dungeon										
18805		39.92	ok		mc										
17015		37.12	ok		dungeon										
22317		34.86	ok		dungeon										
19365		34.3	ok		bwl										
19542		33.32	pvp		pvp	p									
19546		33.32	pvp	A	pvp	p									
15806		32.76	ok		dungeon										
60543		32.4	ok		dungeon										
60410		32.18	ok		dungeon										
83446		31.08	ok		dungeon										
13368		30.0	ok		dungeon										
80528		29.12	ok		rep										
80530		29.12	ok		rep										
80536		29.12	ok		rep										
80628		29.12	ok		rep										
80630		29.12	ok		rep										
80636		29.12	ok		rep										
18484		28.0	ok		dungeon										
55041		26.74	ok		rep										
2244		26.74	ok		rare										
20657		24.0	ok		rep										
19099		23.8	ok		rep										
19100		23.8	ok		rep										
5267		23.8	ok		rare										
55494		22.96	ok		world										
12783		22.96	ok		dungeon										
12940		22.96	ok		dungeon										
60536		22.26	ok		dungeon										
13036		21.7	ok		rare										
19908		21.6	ok		zg										
81372		21.42	ok		rare										
58216		20.16	ok		rep										
61063		20.0	ok		dungeon										
19104		18.9	ok		rep										
24222		18.0	ok		rare										
19896		17.92	ok		zg										
83269		17.92	ok		rare										
22322		17.92	ok		dungeon										
19550		17.64	pvp	H	pvp	p									
19554		17.64	pvp		pvp	p									
61278		16.66	ok		kara10										
61541		16.0	ok		rare										
60416		12.6	ok		dungeon										
13006		12.6	ok		rare										
19901		12.0	ok		zg										
18310		11.9	ok		dungeon										
18044		11.9	ok		dungeon										
13204		11.34	ok		dungeon										
22404		10.0	ok		dungeon										
18203		9.52	ok		mc										
19968		8.82	ok		zg										
18376		8.82	ok		dungeon										
18683		8.82	ok		dungeon										
13182		8.82	ok		dungeon										
18671		6.3	ok		rep										
11805		6.3	ok		dungeon										
18816		0.0	ok		mc										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
18392		64.8	ok		dungeon										
60431		57.7	ok		dungeon										
55133		47.92	ok		dungeon										
19866		40.0	ok		zg										
58207		38.08	ok		mc										
13385		29.12	ok		dungeon										
55244		22.82	ok		crafted										
61571		14.28	ok		dungeon										
18202		9.52	ok		world										
#R
#S	Ranged	1
17069		51.44	ok		mc										
61569		48.0	ok		dungeon										
18323		36.58	ok		dungeon										
33156		29.26	ok		ony										
83452		28.56	ok		dungeon										
20038		26.18	ok		zg										
18680		26.18	ok		dungeon										
13173		25.48	ok		dungeon										
19350		24.0	ok		bwl										
19993		23.8	ok		zg										
13023		23.8	ok		rare										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
22318		20.0	ok		dungeon										
13022		19.04	ok		rare										
58239		18.56	ok		mc										
20663		14.28	ok		rep										
19558		11.9	pvp	H	pvp	p									
19562		11.9	pvp		pvp	p									
33078		10.08	ok		bwl										
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	+1% Haste	18.56	ok			Haste:1
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
#G	Neck/Ring
	+6 Agility	14.28	ok			Agility:6
#G	Shoulders
	+2% Haste	37.12	ok			Haste:2
#G	Cloak
	Agility +3	7.14	ok			Agility:3
#G	Chest
	All Stats +3	10.92	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
#G	Wrists
	Agility +5	11.9	ok			Agility:5
	Agility +7	16.66	ok			Agility:7
	Stamina +7		ok			Stamina:7
#G	Gloves
	Agility +7	16.66	ok			Agility:7
#G	Waist
	+6 Agility	14.28	ok			Agility:6
#G	Legs
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	Agility +7	16.66	ok			Agility:7
	Minor Speed Increase		ok			
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Agility +15	35.7	ok			Agility:15
	Crusader		ok			
]] },
  { key = "c2", name = "Combat", host = "cat", w = { ["AP"] = 1, ["Agility"] = 2.38, ["Strength"] = 1.26, ["Crit"] = 17.92, ["Hit"] = 29.44, ["Haste"] = 18.56, ["WSkill"] = 10.8 }, wsrc = "wowsims-turtle rogue default weights (Classic values); weapon skill from the warrior sim (estimated, pinned for review)", sheet = [[
#S	Head	1
22718		111.24	ok		zg										
16908		106.12	ok		ony										
65026		98.32	ok		crafted										
22005		96.18	ok		dungeon										
16821		91.0	ok		mc										
60436		87.82	ok		dungeon										
61260		84.42	ok		kara10										
19945		79.84	ok		zg										
13404		76.8	ok		dungeon										
83436		72.94	pvp		pvp	p									
55522		72.84	ok		crafted										
83265		71.16	ok		rare										
61060		66.26	ok		dungeon										
82951		66.22	ok		dungeon										
16707		63.98	ok		dungeon										
11925		60.34	ok		dungeon										
16983		54.74	ok		rep										
33128		53.48	ok		rep										
18698		53.24	ok		dungeon										
12587		52.22	ok		dungeon										
18325		49.98	ok		dungeon										
11735		43.4	ok		dungeon										
60414		39.34	ok		dungeon										
19998		35.84	ok		rep										
22759		28.56	ok		rep										
14539		19.46	ok		dungeon										
81223		16.66	ok	H	rep										
16720		7.56	ok		dungeon										
#R
#S	Neck	1
19377		100.84	ok		bwl										
18404		75.92	ok		ony										
22340		65.14	ok		dungeon										
19856		57.92	ok		zg										
19491		57.82	ok		rep										
22659		47.92	ok		rep										
60348		39.52	ok		dungeon										
19534		38.08	pvp		pvp	p									
19538		38.08	pvp	A	pvp	p									
56072		37.12	ok		crafted										
61029		36.6	ok		dungeon										
60997		36.48	ok		dungeon										
18381		35.7	ok		dungeon										
19383		33.32	ok		bwl										
11933		32.0	ok		dungeon										
17111		30.94	ok		world										
13177		30.94	ok		dungeon										
81374		30.94	ok		rare										
17044		30.0	ok		dungeon										
61012		29.12	ok		rep										
17782		28.28	ok		mc										
12059		22.12	ok		dungeon										
20695		20.0	ok		rare										
33143		18.2	ok		rep										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
18205		17.92	ok		ony										
60460		15.12	ok		dungeon										
17065		11.34	ok		mc										
11755		7.56	ok		dungeon										
#R
#S	Shoulders	1
19389		135.7	ok		bwl										
16823		95.1	ok		mc										
19835		92.16	ok		zg										
83435		91.32	pvp		pvp	p									
22008		86.56	ok		dungeon										
16832		84.98	ok		bwl										
12927		82.88	ok		dungeon										
15058		62.36	ok		crafted										
60346		55.22	ok		dungeon										
13358		54.74	ok		dungeon										
22241		54.32	ok		dungeon										
20059		53.42	ok	A	pvp										
20194		53.42	ok	H	rep										
13116		52.36	ok		rare										
16708		52.36	ok		dungeon										
19689		44.94	ok		rep										
18374		43.68	ok		dungeon										
61045		40.46	ok		dungeon										
14503		36.4	ok		dungeon										
55523		29.44	ok		crafted										
20689		29.44	ok		rep										
18699		26.18	ok		dungeon										
50193		23.8	ok		dungeon										
13257		15.12	ok		dungeon										
11685		13.86	ok		dungeon										
81361		9.52	ok		rare										
81167		7.56	ok	H	rep										
#R
#S	Cloak	1
17102		80.44	ok		mc										
18541		69.44	ok		world										
20691		66.86	ok		rep										
21187		65.14	ok		rep										
58258		62.08	ok		rep										
19907		60.38	ok		zg										
19436		58.24	ok		bwl										
61249		57.16	ok		kara10										
13340		55.7	ok		dungeon										
20068		55.42	ok	H	pvp										
20073		55.42	ok	A	pvp										
61010		54.96	ok		rep										
55040		51.88	ok		rep										
19398		50.0	ok		bwl										
22269		40.46	ok		dungeon										
18511		40.46	ok		dungeon										
23127		36.4	ok		dungeon										
12552		35.7	ok		dungeon										
13122		35.7	ok		rare										
80506		32.76	ok		rep										
80606		32.76	ok		rep										
22712		28.0	ok		zg										
13397		27.86	ok		dungeon										
20219		25.48	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
60804		23.8	ok		dungeon										
22337		21.42	ok		dungeon										
18204		17.92	ok		world										
11930		16.66	ok		dungeon										
81373		16.66	ok		rare										
18328		16.38	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
18689		15.12	ok		dungeon										
17107		11.34	ok		mc										
18734		10.08	ok		dungeon										
#R
#S	Chest	1
16905		153.8	ok		bwl										
22009		132.66	ok		dungeon										
19685		105.6	ok		rep										
16820		99.54	ok		mc										
60390		96.18	ok		rare										
50427		95.92	ok		dungeon										
60910		92.86	ok		rep										
14637		89.12	ok		dungeon										
19834		79.84	ok		zg										
83434		79.52	pvp		pvp	p									
80517		77.42	ok		rep										
80617		77.42	ok		rep										
55524		64.84	ok		crafted										
60421		61.92	ok		dungeon										
12603		61.9	ok		dungeon										
16721		61.88	ok		dungeon										
65024		60.8	ok		crafted										
19688		59.5	ok		rep										
15056		54.4	ok		crafted										
19405		50.4	ok		bwl										
12793		48.86	ok		dungeon										
13944		48.44	ok		dungeon										
13378		47.32	ok		dungeon										
61543		43.12	ok		rare										
22661		42.84	ok		crafted										
61023		36.4	ok		dungeon										
80758		32.62	ok		dungeon										
19439		28.0	ok		bwl										
15064		13.86	ok		rep										
#R
#S	Wrists	1
16911		84.18	ok		bwl										
19687		62.76	ok		rep										
19587		61.6	pvp		pvp	p									
22668		52.08	ok		rep										
19589		51.8	pvp		pvp	p									
22004		48.3	ok		dungeon										
18375		47.8	ok		dungeon										
16825		47.6	ok		mc										
19836		44.66	ok		zg										
13120		40.74	ok		rare										
61449		38.78	ok		kara10										
12966		35.74	ok		dungeon										
16710		35.7	ok		dungeon										
22204		35.14	ok		dungeon										
58251		33.32	ok		rep										
83433		32.76	pvp		pvp	p									
61357		32.2	ok		crafted										
83263		32.06	ok		rare										
19146		30.24	ok		mc										
61565		29.44	ok		dungeon										
22663		28.56	ok		crafted										
61188		24.0	ok		kara10										
18700		16.66	ok		dungeon										
16714		8.82	ok		dungeon										
#R
#S	Gloves	1
60729		91.68	ok		rep										
18823		90.82	ok		mc										
16826		87.4	ok		mc										
19686		82.68	ok		rep										
18544		75.32	ok		world										
83463		73.82	ok		dungeon										
80520		71.7	ok		rep										
80620		71.7	ok		rep										
16907		71.54	ok		bwl										
22006		68.74	ok		dungeon										
21278		68.0	ok		crafted										
83430		65.84	pvp		pvp	p									
61267		61.6	ok		kara10										
19869		51.92	ok		zg										
15063		45.92	ok		crafted										
16712		44.66	ok		dungeon										
51023		44.36	ok		rare										
14640		44.0	ok		dungeon										
22662		42.84	ok		crafted										
13957		42.42	ok		dungeon										
13395		40.0	ok		dungeon										
60541		38.5	ok		dungeon										
20259		36.82	ok		zg										
18744		30.94	ok		dungeon										
81378		29.04	ok		rare										
19049		28.98	ok		rep										
18377		27.86	ok		dungeon										
60504		23.8	ok		dungeon										
18344		23.8	ok		dungeon										
61057		20.0	ok		dungeon										
#R
#S	Waist	1
81265		108.32	ok		mc										
20216		82.78	ok		zg										
16910		81.9	ok		bwl										
83447		79.22	ok		dungeon										
61359		78.2	ok		crafted										
18505		71.92	ok		dungeon										
19396		70.0	ok		bwl										
16827		69.72	ok		mc										
80519		66.84	ok		rep										
80619		66.84	ok		rep										
19163		66.64	ok		rep										
60550		61.24	ok		dungeon										
22002		59.36	ok		dungeon										
20045		55.92	ok	A	pvp										
20190		55.92	ok	H	rep										
13252		53.34	ok		dungeon										
22325		52.36	ok		dungeon										
20261		48.16	ok		zg										
83429		44.8	pvp		pvp	p									
16713		44.66	ok		dungeon										
13118		44.66	ok		rare										
14502		42.0	ok		dungeon										
11686		40.08	ok		dungeon										
14636		40.0	ok		dungeon										
19089		37.66	ok	H	rep										
19093		37.66	ok	A	rep										
13962		29.26	ok		dungeon										
19044		26.46	ok		rep										
22761		23.8	ok		rep										
11866		10.08	ok		dungeon										
#R
#S	Legs	1
16909		119.84	ok		mc										
61358		117.56	ok		crafted										
65025		111.62	ok		crafted										
16822		109.06	ok		mc										
18736		100.84	ok		dungeon										
22007		97.58	ok		dungeon										
22740		91.7	pvp	H	pvp	p									
22749		91.7	pvp	A	pvp	p									
80521		90.76	ok		rep										
80621		90.76	ok		rep										
65037		90.44	ok		dungeon										
55502		85.98	ok		world										
61265		85.68	ok		kara10										
19889		83.3	ok		zg										
83431		81.52	pvp		pvp	p									
16709		74.62	ok		dungeon										
81365		66.96	ok		rare										
15062		63.92	ok		crafted										
12963		59.26	ok		dungeon										
15057		55.04	ok		crafted										
55525		54.6	ok		crafted										
83454		54.32	ok		dungeon										
14638		52.0	ok		dungeon										
16719		44.94	ok		dungeon										
15065		35.28	ok		rep										
11821		21.84	ok		dungeon										
20665		17.92	ok		rep										
18298		13.86	ok		dungeon										
#R
#S	Boots	1
33074		116.68	ok		bwl										
19381		102.88	ok		bwl										
16906		96.5	ok		bwl										
65027		89.48	ok		crafted										
19906		79.42	ok		zg										
61271		69.52	ok		kara10										
83442		68.46	ok		dungeon										
80518		67.6	ok		rep										
80618		67.6	ok		rep										
58230		65.88	ok		rep										
61005		62.76	ok		rep										
16824		61.88	ok		mc										
60666		60.08	ok		dungeon										
22003		57.12	ok		dungeon										
20052		55.7	ok	A	pvp										
20186		55.7	ok	H	pvp										
12553		55.02	ok		dungeon										
18506		54.74	ok		dungeon										
16711		49.98	ok		dungeon										
22472		47.32	ok		dungeon										
83432		43.54	pvp		pvp	p									
58212		43.12	ok		mc										
60807		42.04	ok		dungeon										
13210		40.0	ok		dungeon										
11675		38.78	ok		dungeon										
16982		33.32	ok		rep										
60568		32.0	ok		dungeon										
18716		30.94	ok		dungeon										
14641		24.0	ok		dungeon										
20053		21.42	ok	A	pvp										
20167		21.42	ok	H	pvp										
22760		14.28	ok		rep										
18043		11.34	ok		dungeon										
#R
#S	Rings	2
17063		96.96	ok		mc										
19384		77.44	ok		bwl										
19432		71.26	ok		bwl										
18500		65.14	ok		dungeon										
19325		63.36	ok		rep										
19925		62.76	ok		zg										
61545		59.44	ok		rare										
21182		54.92	ok		rep										
18821		54.22	ok		mc										
80760		53.94	ok		dungeon										
56094		48.94	ok		dungeon										
19510		43.68	pvp	H	pvp	p									
19514		43.68	pvp		pvp	p									
60499		42.84	ok		dungeon										
55259		41.02	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19898		37.92	ok		zg										
20721		37.38	ok		rare										
22255		37.38	ok		dungeon										
18701		35.7	ok		dungeon										
61262		35.14	ok		kara10										
13098		33.92	ok		dungeon										
19376		33.32	ok		bwl										
60739		32.68	ok		dungeon										
60006		31.92	pvp		pvp	p									
60366		31.34	pvp		pvp	p									
19873		30.38	ok		zg										
56065		30.38	ok		crafted										
21189		29.44	ok		rep										
41062		29.44	ok		rare										
83268		29.44	ok		rare										
2246		29.26	ok		rare										
61034		28.56	ok		dungeon										
55263		28.56	ok		crafted										
60793		26.74	ok		dungeon										
12548		25.48	ok		dungeon										
81367		25.2	ok		rare										
60561		22.68	ok		dungeon										
56062		21.84	ok		bwl										
18399		21.7	ok		rep										
18522		17.64	ok		dungeon										
60334		17.22	ok		dungeon										
60465		15.12	ok		dungeon										
13373		14.7	ok		dungeon										
33123		12.6	ok		rep										
22331		8.82	ok		dungeon										
50189		7.14	ok		dungeon										
12544		5.04	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		114.88	ok		bwl										
60501		55.68	ok		dungeon										
61299		37.12	ok		kara10										
13965		35.84	ok		dungeon										
18537		34.0	ok		dungeon										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		18.56	ok		crafted										
60559		18.56	ok		dungeon										
60570		11.9	ok		dungeon										
61263		0.0	ok		kara10										
#R
#S	1H Weapon	1
19346		84.94	ok		bwl										
33157		77.8	ok		ony										
19335		65.34	ok		bwl										
61453		64.62	ok		kara10										
19351		54.0	ok		bwl										
19352		50.96	ok		bwl										
18832		50.68	ok		mc										
61001		50.16	ok		rep										
22384		47.36	ok		crafted										
19859		45.92	ok		zg										
19865		45.92	ok		zg										
84600		44.56	ok		rep										
58257		44.1	ok		rep										
81003		43.2	ok		zg										
83564		43.2	ok		rep										
83445		42.14	ok		dungeon										
18805		39.92	ok		mc										
17015		37.12	ok		dungeon										
22317		34.86	ok		dungeon										
19365		34.3	ok		bwl										
19542		33.32	pvp		pvp	p									
19546		33.32	pvp	A	pvp	p									
15806		32.76	ok		dungeon										
60543		32.4	ok		dungeon										
60410		32.18	ok		dungeon										
83446		31.08	ok		dungeon										
13368		30.0	ok		dungeon										
80528		29.12	ok		rep										
80530		29.12	ok		rep										
80536		29.12	ok		rep										
80628		29.12	ok		rep										
80630		29.12	ok		rep										
80636		29.12	ok		rep										
18484		28.0	ok		dungeon										
55041		26.74	ok		rep										
2244		26.74	ok		rare										
20657		24.0	ok		rep										
19099		23.8	ok		rep										
19100		23.8	ok		rep										
5267		23.8	ok		rare										
55494		22.96	ok		world										
12783		22.96	ok		dungeon										
12940		22.96	ok		dungeon										
60536		22.26	ok		dungeon										
13036		21.7	ok		rare										
19908		21.6	ok		zg										
81372		21.42	ok		rare										
58216		20.16	ok		rep										
61063		20.0	ok		dungeon										
19104		18.9	ok		rep										
24222		18.0	ok		rare										
19896		17.92	ok		zg										
83269		17.92	ok		rare										
22322		17.92	ok		dungeon										
19550		17.64	pvp	H	pvp	p									
19554		17.64	pvp		pvp	p									
61278		16.66	ok		kara10										
61541		16.0	ok		rare										
60416		12.6	ok		dungeon										
13006		12.6	ok		rare										
19901		12.0	ok		zg										
18310		11.9	ok		dungeon										
18044		11.9	ok		dungeon										
13204		11.34	ok		dungeon										
22404		10.0	ok		dungeon										
18203		9.52	ok		mc										
19968		8.82	ok		zg										
18376		8.82	ok		dungeon										
18683		8.82	ok		dungeon										
13182		8.82	ok		dungeon										
18671		6.3	ok		rep										
11805		6.3	ok		dungeon										
18816		0.0	ok		mc										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
18392		64.8	ok		dungeon										
60431		57.7	ok		dungeon										
55133		47.92	ok		dungeon										
19866		40.0	ok		zg										
58207		38.08	ok		mc										
13385		29.12	ok		dungeon										
55244		22.82	ok		crafted										
61571		14.28	ok		dungeon										
18202		9.52	ok		world										
#R
#S	Ranged	1
17069		51.44	ok		mc										
61569		48.0	ok		dungeon										
18323		36.58	ok		dungeon										
33156		29.26	ok		ony										
83452		28.56	ok		dungeon										
20038		26.18	ok		zg										
18680		26.18	ok		dungeon										
13173		25.48	ok		dungeon										
19350		24.0	ok		bwl										
19993		23.8	ok		zg										
13023		23.8	ok		rare										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
22318		20.0	ok		dungeon										
13022		19.04	ok		rare										
58239		18.56	ok		mc										
20663		14.28	ok		rep										
19558		11.9	pvp	H	pvp	p									
19562		11.9	pvp		pvp	p									
33078		10.08	ok		bwl										
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	+1% Haste	18.56	ok			Haste:1
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
#G	Neck/Ring
	+6 Agility	14.28	ok			Agility:6
#G	Shoulders
	+2% Haste	37.12	ok			Haste:2
#G	Cloak
	Agility +3	7.14	ok			Agility:3
#G	Chest
	All Stats +3	10.92	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
#G	Wrists
	Agility +5	11.9	ok			Agility:5
	Agility +7	16.66	ok			Agility:7
	Stamina +7		ok			Stamina:7
#G	Gloves
	Agility +7	16.66	ok			Agility:7
#G	Waist
	+6 Agility	14.28	ok			Agility:6
#G	Legs
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	Agility +7	16.66	ok			Agility:7
	Minor Speed Increase		ok			
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Agility +15	35.7	ok			Agility:15
	Crusader		ok			
]] },
  { key = "c3", name = "Subtlety", host = "cat", w = { ["AP"] = 1, ["Agility"] = 2.38, ["Strength"] = 1.26, ["Crit"] = 17.92, ["Hit"] = 29.44, ["Haste"] = 18.56, ["WSkill"] = 10.8 }, wsrc = "Same as Combat (wowsims-turtle rogue defaults) (estimated, pinned for review)", sheet = [[
#S	Head	1
22718		111.24	ok		zg										
16908		106.12	ok		ony										
65026		98.32	ok		crafted										
22005		96.18	ok		dungeon										
16821		91.0	ok		mc										
60436		87.82	ok		dungeon										
61260		84.42	ok		kara10										
19945		79.84	ok		zg										
13404		76.8	ok		dungeon										
83436		72.94	pvp		pvp	p									
55522		72.84	ok		crafted										
83265		71.16	ok		rare										
61060		66.26	ok		dungeon										
82951		66.22	ok		dungeon										
16707		63.98	ok		dungeon										
11925		60.34	ok		dungeon										
16983		54.74	ok		rep										
33128		53.48	ok		rep										
18698		53.24	ok		dungeon										
12587		52.22	ok		dungeon										
18325		49.98	ok		dungeon										
11735		43.4	ok		dungeon										
60414		39.34	ok		dungeon										
19998		35.84	ok		rep										
22759		28.56	ok		rep										
14539		19.46	ok		dungeon										
81223		16.66	ok	H	rep										
16720		7.56	ok		dungeon										
#R
#S	Neck	1
19377		100.84	ok		bwl										
18404		75.92	ok		ony										
22340		65.14	ok		dungeon										
19856		57.92	ok		zg										
19491		57.82	ok		rep										
22659		47.92	ok		rep										
60348		39.52	ok		dungeon										
19534		38.08	pvp		pvp	p									
19538		38.08	pvp	A	pvp	p									
56072		37.12	ok		crafted										
61029		36.6	ok		dungeon										
60997		36.48	ok		dungeon										
18381		35.7	ok		dungeon										
19383		33.32	ok		bwl										
11933		32.0	ok		dungeon										
17111		30.94	ok		world										
13177		30.94	ok		dungeon										
81374		30.94	ok		rare										
17044		30.0	ok		dungeon										
61012		29.12	ok		rep										
17782		28.28	ok		mc										
12059		22.12	ok		dungeon										
20695		20.0	ok		rare										
33143		18.2	ok		rep										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
18205		17.92	ok		ony										
60460		15.12	ok		dungeon										
17065		11.34	ok		mc										
11755		7.56	ok		dungeon										
#R
#S	Shoulders	1
19389		135.7	ok		bwl										
16823		95.1	ok		mc										
19835		92.16	ok		zg										
83435		91.32	pvp		pvp	p									
22008		86.56	ok		dungeon										
16832		84.98	ok		bwl										
12927		82.88	ok		dungeon										
15058		62.36	ok		crafted										
60346		55.22	ok		dungeon										
13358		54.74	ok		dungeon										
22241		54.32	ok		dungeon										
20059		53.42	ok	A	pvp										
20194		53.42	ok	H	rep										
13116		52.36	ok		rare										
16708		52.36	ok		dungeon										
19689		44.94	ok		rep										
18374		43.68	ok		dungeon										
61045		40.46	ok		dungeon										
14503		36.4	ok		dungeon										
55523		29.44	ok		crafted										
20689		29.44	ok		rep										
18699		26.18	ok		dungeon										
50193		23.8	ok		dungeon										
13257		15.12	ok		dungeon										
11685		13.86	ok		dungeon										
81361		9.52	ok		rare										
81167		7.56	ok	H	rep										
#R
#S	Cloak	1
17102		80.44	ok		mc										
18541		69.44	ok		world										
20691		66.86	ok		rep										
21187		65.14	ok		rep										
58258		62.08	ok		rep										
19907		60.38	ok		zg										
19436		58.24	ok		bwl										
61249		57.16	ok		kara10										
13340		55.7	ok		dungeon										
20068		55.42	ok	H	pvp										
20073		55.42	ok	A	pvp										
61010		54.96	ok		rep										
55040		51.88	ok		rep										
19398		50.0	ok		bwl										
22269		40.46	ok		dungeon										
18511		40.46	ok		dungeon										
23127		36.4	ok		dungeon										
12552		35.7	ok		dungeon										
13122		35.7	ok		rare										
80506		32.76	ok		rep										
80606		32.76	ok		rep										
22712		28.0	ok		zg										
13397		27.86	ok		dungeon										
20219		25.48	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
60804		23.8	ok		dungeon										
22337		21.42	ok		dungeon										
18204		17.92	ok		world										
11930		16.66	ok		dungeon										
81373		16.66	ok		rare										
18328		16.38	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
18689		15.12	ok		dungeon										
17107		11.34	ok		mc										
18734		10.08	ok		dungeon										
#R
#S	Chest	1
16905		153.8	ok		bwl										
22009		132.66	ok		dungeon										
19685		105.6	ok		rep										
16820		99.54	ok		mc										
60390		96.18	ok		rare										
50427		95.92	ok		dungeon										
60910		92.86	ok		rep										
14637		89.12	ok		dungeon										
19834		79.84	ok		zg										
83434		79.52	pvp		pvp	p									
80517		77.42	ok		rep										
80617		77.42	ok		rep										
55524		64.84	ok		crafted										
60421		61.92	ok		dungeon										
12603		61.9	ok		dungeon										
16721		61.88	ok		dungeon										
65024		60.8	ok		crafted										
19688		59.5	ok		rep										
15056		54.4	ok		crafted										
19405		50.4	ok		bwl										
12793		48.86	ok		dungeon										
13944		48.44	ok		dungeon										
13378		47.32	ok		dungeon										
61543		43.12	ok		rare										
22661		42.84	ok		crafted										
61023		36.4	ok		dungeon										
80758		32.62	ok		dungeon										
19439		28.0	ok		bwl										
15064		13.86	ok		rep										
#R
#S	Wrists	1
16911		84.18	ok		bwl										
19687		62.76	ok		rep										
19587		61.6	pvp		pvp	p									
22668		52.08	ok		rep										
19589		51.8	pvp		pvp	p									
22004		48.3	ok		dungeon										
18375		47.8	ok		dungeon										
16825		47.6	ok		mc										
19836		44.66	ok		zg										
13120		40.74	ok		rare										
61449		38.78	ok		kara10										
12966		35.74	ok		dungeon										
16710		35.7	ok		dungeon										
22204		35.14	ok		dungeon										
58251		33.32	ok		rep										
83433		32.76	pvp		pvp	p									
61357		32.2	ok		crafted										
83263		32.06	ok		rare										
19146		30.24	ok		mc										
61565		29.44	ok		dungeon										
22663		28.56	ok		crafted										
61188		24.0	ok		kara10										
18700		16.66	ok		dungeon										
16714		8.82	ok		dungeon										
#R
#S	Gloves	1
60729		91.68	ok		rep										
18823		90.82	ok		mc										
16826		87.4	ok		mc										
19686		82.68	ok		rep										
18544		75.32	ok		world										
83463		73.82	ok		dungeon										
80520		71.7	ok		rep										
80620		71.7	ok		rep										
16907		71.54	ok		bwl										
22006		68.74	ok		dungeon										
21278		68.0	ok		crafted										
83430		65.84	pvp		pvp	p									
61267		61.6	ok		kara10										
19869		51.92	ok		zg										
15063		45.92	ok		crafted										
16712		44.66	ok		dungeon										
51023		44.36	ok		rare										
14640		44.0	ok		dungeon										
22662		42.84	ok		crafted										
13957		42.42	ok		dungeon										
13395		40.0	ok		dungeon										
60541		38.5	ok		dungeon										
20259		36.82	ok		zg										
18744		30.94	ok		dungeon										
81378		29.04	ok		rare										
19049		28.98	ok		rep										
18377		27.86	ok		dungeon										
60504		23.8	ok		dungeon										
18344		23.8	ok		dungeon										
61057		20.0	ok		dungeon										
#R
#S	Waist	1
81265		108.32	ok		mc										
20216		82.78	ok		zg										
16910		81.9	ok		bwl										
83447		79.22	ok		dungeon										
61359		78.2	ok		crafted										
18505		71.92	ok		dungeon										
19396		70.0	ok		bwl										
16827		69.72	ok		mc										
80519		66.84	ok		rep										
80619		66.84	ok		rep										
19163		66.64	ok		rep										
60550		61.24	ok		dungeon										
22002		59.36	ok		dungeon										
20045		55.92	ok	A	pvp										
20190		55.92	ok	H	rep										
13252		53.34	ok		dungeon										
22325		52.36	ok		dungeon										
20261		48.16	ok		zg										
83429		44.8	pvp		pvp	p									
16713		44.66	ok		dungeon										
13118		44.66	ok		rare										
14502		42.0	ok		dungeon										
11686		40.08	ok		dungeon										
14636		40.0	ok		dungeon										
19089		37.66	ok	H	rep										
19093		37.66	ok	A	rep										
13962		29.26	ok		dungeon										
19044		26.46	ok		rep										
22761		23.8	ok		rep										
11866		10.08	ok		dungeon										
#R
#S	Legs	1
16909		119.84	ok		mc										
61358		117.56	ok		crafted										
65025		111.62	ok		crafted										
16822		109.06	ok		mc										
18736		100.84	ok		dungeon										
22007		97.58	ok		dungeon										
22740		91.7	pvp	H	pvp	p									
22749		91.7	pvp	A	pvp	p									
80521		90.76	ok		rep										
80621		90.76	ok		rep										
65037		90.44	ok		dungeon										
55502		85.98	ok		world										
61265		85.68	ok		kara10										
19889		83.3	ok		zg										
83431		81.52	pvp		pvp	p									
16709		74.62	ok		dungeon										
81365		66.96	ok		rare										
15062		63.92	ok		crafted										
12963		59.26	ok		dungeon										
15057		55.04	ok		crafted										
55525		54.6	ok		crafted										
83454		54.32	ok		dungeon										
14638		52.0	ok		dungeon										
16719		44.94	ok		dungeon										
15065		35.28	ok		rep										
11821		21.84	ok		dungeon										
20665		17.92	ok		rep										
18298		13.86	ok		dungeon										
#R
#S	Boots	1
33074		116.68	ok		bwl										
19381		102.88	ok		bwl										
16906		96.5	ok		bwl										
65027		89.48	ok		crafted										
19906		79.42	ok		zg										
61271		69.52	ok		kara10										
83442		68.46	ok		dungeon										
80518		67.6	ok		rep										
80618		67.6	ok		rep										
58230		65.88	ok		rep										
61005		62.76	ok		rep										
16824		61.88	ok		mc										
60666		60.08	ok		dungeon										
22003		57.12	ok		dungeon										
20052		55.7	ok	A	pvp										
20186		55.7	ok	H	pvp										
12553		55.02	ok		dungeon										
18506		54.74	ok		dungeon										
16711		49.98	ok		dungeon										
22472		47.32	ok		dungeon										
83432		43.54	pvp		pvp	p									
58212		43.12	ok		mc										
60807		42.04	ok		dungeon										
13210		40.0	ok		dungeon										
11675		38.78	ok		dungeon										
16982		33.32	ok		rep										
60568		32.0	ok		dungeon										
18716		30.94	ok		dungeon										
14641		24.0	ok		dungeon										
20053		21.42	ok	A	pvp										
20167		21.42	ok	H	pvp										
22760		14.28	ok		rep										
18043		11.34	ok		dungeon										
#R
#S	Rings	2
17063		96.96	ok		mc										
19384		77.44	ok		bwl										
19432		71.26	ok		bwl										
18500		65.14	ok		dungeon										
19325		63.36	ok		rep										
19925		62.76	ok		zg										
61545		59.44	ok		rare										
21182		54.92	ok		rep										
18821		54.22	ok		mc										
80760		53.94	ok		dungeon										
56094		48.94	ok		dungeon										
19510		43.68	pvp	H	pvp	p									
19514		43.68	pvp		pvp	p									
60499		42.84	ok		dungeon										
55259		41.02	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19898		37.92	ok		zg										
20721		37.38	ok		rare										
22255		37.38	ok		dungeon										
18701		35.7	ok		dungeon										
61262		35.14	ok		kara10										
13098		33.92	ok		dungeon										
19376		33.32	ok		bwl										
60739		32.68	ok		dungeon										
60006		31.92	pvp		pvp	p									
60366		31.34	pvp		pvp	p									
19873		30.38	ok		zg										
56065		30.38	ok		crafted										
21189		29.44	ok		rep										
41062		29.44	ok		rare										
83268		29.44	ok		rare										
2246		29.26	ok		rare										
61034		28.56	ok		dungeon										
55263		28.56	ok		crafted										
60793		26.74	ok		dungeon										
12548		25.48	ok		dungeon										
81367		25.2	ok		rare										
60561		22.68	ok		dungeon										
56062		21.84	ok		bwl										
18399		21.7	ok		rep										
18522		17.64	ok		dungeon										
60334		17.22	ok		dungeon										
60465		15.12	ok		dungeon										
13373		14.7	ok		dungeon										
33123		12.6	ok		rep										
22331		8.82	ok		dungeon										
50189		7.14	ok		dungeon										
12544		5.04	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		114.88	ok		bwl										
60501		55.68	ok		dungeon										
61299		37.12	ok		kara10										
13965		35.84	ok		dungeon										
18537		34.0	ok		dungeon										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		18.56	ok		crafted										
60559		18.56	ok		dungeon										
60570		11.9	ok		dungeon										
61263		0.0	ok		kara10										
#R
#S	1H Weapon	1
19346		84.94	ok		bwl										
33157		77.8	ok		ony										
19335		65.34	ok		bwl										
61453		64.62	ok		kara10										
19351		54.0	ok		bwl										
19352		50.96	ok		bwl										
18832		50.68	ok		mc										
61001		50.16	ok		rep										
22384		47.36	ok		crafted										
19859		45.92	ok		zg										
19865		45.92	ok		zg										
84600		44.56	ok		rep										
58257		44.1	ok		rep										
81003		43.2	ok		zg										
83564		43.2	ok		rep										
83445		42.14	ok		dungeon										
18805		39.92	ok		mc										
17015		37.12	ok		dungeon										
22317		34.86	ok		dungeon										
19365		34.3	ok		bwl										
19542		33.32	pvp		pvp	p									
19546		33.32	pvp	A	pvp	p									
15806		32.76	ok		dungeon										
60543		32.4	ok		dungeon										
60410		32.18	ok		dungeon										
83446		31.08	ok		dungeon										
13368		30.0	ok		dungeon										
80528		29.12	ok		rep										
80530		29.12	ok		rep										
80536		29.12	ok		rep										
80628		29.12	ok		rep										
80630		29.12	ok		rep										
80636		29.12	ok		rep										
18484		28.0	ok		dungeon										
55041		26.74	ok		rep										
2244		26.74	ok		rare										
20657		24.0	ok		rep										
19099		23.8	ok		rep										
19100		23.8	ok		rep										
5267		23.8	ok		rare										
55494		22.96	ok		world										
12783		22.96	ok		dungeon										
12940		22.96	ok		dungeon										
60536		22.26	ok		dungeon										
13036		21.7	ok		rare										
19908		21.6	ok		zg										
81372		21.42	ok		rare										
58216		20.16	ok		rep										
61063		20.0	ok		dungeon										
19104		18.9	ok		rep										
24222		18.0	ok		rare										
19896		17.92	ok		zg										
83269		17.92	ok		rare										
22322		17.92	ok		dungeon										
19550		17.64	pvp	H	pvp	p									
19554		17.64	pvp		pvp	p									
61278		16.66	ok		kara10										
61541		16.0	ok		rare										
60416		12.6	ok		dungeon										
13006		12.6	ok		rare										
19901		12.0	ok		zg										
18310		11.9	ok		dungeon										
18044		11.9	ok		dungeon										
13204		11.34	ok		dungeon										
22404		10.0	ok		dungeon										
18203		9.52	ok		mc										
19968		8.82	ok		zg										
18376		8.82	ok		dungeon										
18683		8.82	ok		dungeon										
13182		8.82	ok		dungeon										
18671		6.3	ok		rep										
11805		6.3	ok		dungeon										
18816		0.0	ok		mc										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
18392		64.8	ok		dungeon										
60431		57.7	ok		dungeon										
55133		47.92	ok		dungeon										
19866		40.0	ok		zg										
58207		38.08	ok		mc										
13385		29.12	ok		dungeon										
55244		22.82	ok		crafted										
61571		14.28	ok		dungeon										
18202		9.52	ok		world										
#R
#S	Ranged	1
17069		51.44	ok		mc										
61569		48.0	ok		dungeon										
18323		36.58	ok		dungeon										
33156		29.26	ok		ony										
83452		28.56	ok		dungeon										
20038		26.18	ok		zg										
18680		26.18	ok		dungeon										
13173		25.48	ok		dungeon										
19350		24.0	ok		bwl										
19993		23.8	ok		zg										
13023		23.8	ok		rare										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
22318		20.0	ok		dungeon										
13022		19.04	ok		rare										
58239		18.56	ok		mc										
20663		14.28	ok		rep										
19558		11.9	pvp	H	pvp	p									
19562		11.9	pvp		pvp	p									
33078		10.08	ok		bwl										
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	+1% Haste	18.56	ok			Haste:1
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
#G	Neck/Ring
	+6 Agility	14.28	ok			Agility:6
#G	Shoulders
	+2% Haste	37.12	ok			Haste:2
#G	Cloak
	Agility +3	7.14	ok			Agility:3
#G	Chest
	All Stats +3	10.92	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
#G	Wrists
	Agility +5	11.9	ok			Agility:5
	Agility +7	16.66	ok			Agility:7
	Stamina +7		ok			Stamina:7
#G	Gloves
	Agility +7	16.66	ok			Agility:7
#G	Waist
	+6 Agility	14.28	ok			Agility:6
#G	Legs
	Attack Power +28/Dodge +1%	28.0	ok			AP:28|Dodge:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	Agility +7	16.66	ok			Agility:7
	Minor Speed Increase		ok			
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Agility +15	35.7	ok			Agility:15
	Crusader		ok			
]] },
}, sets = [[
#X	c_bloodfang_armor	Bloodfang Armor	T2		3,5,8	8	T	bwl
#I	16910		Waist	
#I	16906		Feet	
#I	16911		Wrist	
#I	16905		Chest	
#I	16907		Hands	
#I	16908		Head	
#I	16909		Legs	
#X	c_bloody_gladiator_s_vestments	Bloody Gladiator's Vestments	PvP		2,4,6,8	8	T	pvp
#I	83436		Head	
#I	83433		Wrist	
#I	83432		Feet	
#I	83431		Legs	
#I	83430		Hands	
#I	83429		Waist	
#X	c_bonescythe_armor	Bonescythe Armor	T3		2,4,6,8	9		naxx
#I	22483		Wrist	
#I	22481		Hands	
#I	22478		Head	
#I	22477		Legs	
#I	22479		Shoulder	
#I	22480		Feet	
#I	22482		Waist	
#I	23060		Finger	
#X	c_cadaverous_garb	Cadaverous Garb	Dungeon		2,3,4,5	5	T	dungeon
#I	14640		Hands	
#I	14638		Legs	
#I	14641		Feet	
#X	c_convergence_of_the_elements	Convergence of the Elements	Crafted		2,3,4	4	T	crafted
#I	65024		Chest	
#I	65025		Legs	
#I	65026		Head	
#I	65027		Feet	
#X	c_darkmantle_armor	Darkmantle Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	22003		Feet	
#I	22004		Wrist	
#I	22005		Head	
#I	22006		Hands	
#I	22007		Legs	
#I	22008		Shoulder	
#I	22009		Chest	
#X	c_deathdealer_s_embrace	Deathdealer's Embrace	AQ40		3,5	5		aq40
#I	21361		Shoulder	
#I	21362		Legs	
#I	21364		Chest	
#X	c_devilsaur_armor	Devilsaur Armor	Crafted		2	2	T	crafted
#I	15062		Legs	
#I	15063		Hands	
#X	c_dreamhide_battlegarb	Dreamhide Battlegarb	Crafted		2,4	4	T	crafted
#I	61356		Shoulder	
#I	61357		Wrist	
#I	61358		Legs	
#I	61359		Waist	
#X	c_emblems_of_veiled_shadows	Emblems of Veiled Shadows	AQ20		2,3	3		aq20
#I	21406		Back	
#X	c_madcap_s_outfit	Madcap's Outfit	ZG		2,3,5	5	T	zg
#I	19954		Trinket	
#I	19836		Wrist	
#I	19835		Shoulder	
#I	19834		Chest	
#X	c_major_mojo_infusion	Major Mojo Infusion	ZG		2	2	T	zg
#I	19925		Finger	
#X	c_nightslayer_armor	Nightslayer Armor	T1		3,5,8	8	T	mc
#I	16827		Waist	
#I	16825		Wrist	
#I	16820		Chest	
#I	16821		Head	
#I	16826		Hands	
#X	c_shadowcraft_armor	Shadowcraft Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	16711		Feet	
#I	16721		Chest	
#I	16708		Shoulder	
#I	16709		Legs	
#I	16712		Hands	
#I	16707		Head	
#X	c_spirit_of_eskhandar	Spirit of Eskhandar	World		4	4	T	world
#I	18204		Back	
#I	18205		Neck	
#X	c_stormshroud_armor	Stormshroud Armor	Crafted		2,3,4	4	T	crafted
#I	15056		Chest	
#I	15057		Legs	
#I	15058		Shoulder	
#I	21278		Hands	
#X	c_the_defiler_s_purpose	The Defiler's Purpose	Reputation		2,3	3	T	rep
#I	20190		Waist	
#I	20194		Shoulder	
#X	c_the_defiler_s_will	The Defiler's Will	PvP		2,3	3	T	pvp
#I	20171		Waist	
#I	20175		Shoulder	
#X	c_the_highlander_s_purpose	The Highlander's Purpose	PvP		2,3	3	T	pvp
#I	20052		Feet	
#I	20059		Shoulder	
#X	c_the_highlander_s_will	The Highlander's Will	PvP		2,3	3	T	pvp
#I	20053		Feet	
#I	20060		Shoulder	
#X	c_warbear_armor	Warbear Armor	Crafted		2	2	T	crafted
#I	15064		Chest	
#I	15065		Legs	
#X	c_wildheart_raiment	Wildheart Raiment	Dungeon		2,4,6,8	8	T	dungeon
#I	16716		Waist	
#I	16715		Feet	
#I	16714		Wrist	
#I	16720		Head	
#I	16718		Shoulder	
#I	16719		Legs	
#I	16717		Hands	
]], src = [[
2244	Rare spawn	World drop
2246	Rare spawn	World drop
5267	Rare spawn	Crafted
11675	Blackrock Depths	Blackrock Depths
11685	Blackrock Depths	Blackrock Depths
11686	Blackrock Depths	Blackrock Depths
11735	Blackrock Depths	Blackrock Depths
11755	Blackrock Depths	Blackrock Depths
11805	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11821	Blackrock Depths	Blackrock Depths
11866	Quest	Quest
11925	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
12059	Quest	Quest
12544	Quest	Quest
12548	Quest	Quest
12552	Blackrock Depths	Blackrock Depths
12553	Blackrock Depths	Blackrock Depths
12587	UBRS	Upper Blackrock Spire
12603	UBRS	Upper Blackrock Spire
12653	LBRS	Lower Blackrock Spire
12783	Crafted	Crafted
12793	Blackrock Depths	Blackrock Depths
12927	UBRS	Upper Blackrock Spire
12940	UBRS	Upper Blackrock Spire
12963	UBRS	Upper Blackrock Spire
12966	UBRS	Upper Blackrock Spire
13006	Rare spawn	World drop
13022	Rare spawn	World drop
13023	Rare spawn	World drop
13036	Rare spawn	World drop
13098	UBRS	Upper Blackrock Spire
13116	Rare spawn	World drop
13118	Rare spawn	World drop
13120	Rare spawn	World drop
13122	Rare spawn	World drop
13173	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13182	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13204	LBRS	Lower Blackrock Spire
13210	LBRS	Lower Blackrock Spire
13252	LBRS	Lower Blackrock Spire
13257	LBRS	Lower Blackrock Spire
13340	Stratholme	Stratholme
13358	Stratholme	Stratholme
13368	Stratholme	Stratholme
13373	Stratholme	Stratholme
13378	Stratholme	Stratholme
13385	Stratholme	Stratholme
13395	Stratholme	Stratholme
13397	Stratholme	Stratholme
13404	Stratholme	Stratholme
13944	Scholomance	Scholomance
13957	Scholomance	Scholomance
13962	Quest	Quest
13965	Quest	Quest
14502	Scholomance	Scholomance
14503	Scholomance	Scholomance
14539	Scholomance	Scholomance
14636	Scholomance	Scholomance
14637	Scholomance	Scholomance
14638	Scholomance	Scholomance
14640	Scholomance	Scholomance
14641	Scholomance	Scholomance
15056	Crafted	Crafted
15057	Crafted	Crafted
15058	Crafted	Crafted
15062	Crafted	Crafted
15063	Crafted	Crafted
15064	Crafted	Crafted
15065	Crafted	Crafted
15806	Quest	Quest
16007	Crafted	Crafted
16707	Scholomance	Scholomance
16708	Stratholme	Stratholme
16709	Stratholme	Stratholme
16710	Stratholme	Stratholme
16711	Scholomance	Scholomance
16712	LBRS	Lower Blackrock Spire
16713	UBRS	Upper Blackrock Spire
16714	Stratholme	Stratholme
16719	Stratholme	Stratholme
16720	Scholomance	Scholomance
16721	UBRS	Upper Blackrock Spire
16820	MC	Molten Core
16821	MC	Molten Core
16822	MC	Molten Core
16823	MC	Molten Core
16824	MC	Molten Core
16825	MC	Molten Core
16826	MC	Molten Core
16827	MC	Molten Core
16832	BWL	Blackwing Lair
16905	BWL	Blackwing Lair
16906	BWL	Blackwing Lair
16907	BWL	Blackwing Lair
16908	Ony	Onyxia's Lair
16909	MC	Molten Core
16910	BWL	Blackwing Lair
16911	BWL	Blackwing Lair
16982	Crafted	Crafted
16983	Crafted	Crafted
17015	Crafted	Crafted
17044	Quest	Quest
17063	MC	Molten Core
17065	MC	Molten Core
17069	MC	Molten Core
17102	MC	Molten Core
17107	MC	Molten Core
17111	Lord Kazzak	World boss
17782	MC	Molten Core
18043	Blackrock Depths	Blackrock Depths
18044	Blackrock Depths	Blackrock Depths
18202	Azuregos	World boss
18203	MC	Molten Core
18204	Lord Kazzak	World boss
18205	Ony	Onyxia's Lair
18298	Dire Maul (East)	Dire Maul (East)
18310	Dire Maul (East)	Dire Maul (East)
18323	Dire Maul (East)	Dire Maul (East)
18325	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18344	Dire Maul (West)	Dire Maul (West)
18374	Dire Maul (West)	Dire Maul (West)
18375	Dire Maul (West)	Dire Maul (West)
18376	Dire Maul (West)	Dire Maul (West)
18377	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18392	Dire Maul (West)	Dire Maul (West)
18399	Hydraxian Waterlords	Reputation
18404	Ony	Quest
18484	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18505	Dire Maul (North)	Dire Maul (North)
18506	Crafted	Crafted
18511	Crafted	Crafted
18522	Dire Maul (North)	Dire Maul (North)
18537	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	World boss
18544	Lord Kazzak	World boss
18671	Elemental Invasion	Event
18680	Scholomance	Scholomance
18683	Scholomance	Scholomance
18689	Scholomance	Scholomance
18698	Karazhan Crypt	Karazhan Crypt
18699	Karazhan Crypt	Karazhan Crypt
18700	Karazhan Crypt	Karazhan Crypt
18701	Karazhan Crypt	Karazhan Crypt
18716	Stratholme	Stratholme
18734	Stratholme	Stratholme
18736	Stratholme	Stratholme
18744	Stratholme	Stratholme
18805	MC	Molten Core
18816	MC	Molten Core
18821	MC	Molten Core
18823	MC	Molten Core
18832	MC	Molten Core
19044	Crafted	Crafted
19049	Crafted	Crafted
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19089	Stormpike Guard	Reputation
19093	Stormpike Guard	Reputation
19095	Stormpike Guard	Reputation
19097	Stormpike Guard	Reputation
19099	Stormpike Guard	Reputation
19100	Stormpike Guard	Reputation
19104	Stormpike Guard	Reputation
19146	MC	Molten Core
19163	Crafted	Crafted
19325	Stormpike Guard	Reputation
19335	BWL	Blackwing Lair
19346	BWL	Blackwing Lair
19350	BWL	Blackwing Lair
19351	BWL	Blackwing Lair
19352	BWL	Blackwing Lair
19365	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19381	BWL	Blackwing Lair
19383	BWL	Quest
19384	BWL	Quest
19389	BWL	Blackwing Lair
19396	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19405	BWL	Blackwing Lair
19406	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19436	BWL	Blackwing Lair
19439	BWL	Blackwing Lair
19491	Darkmoon Faire	Reputation
19510	Honor	PvP
19514	Honor	PvP
19534	Honor	PvP
19538	Honor	PvP
19542	Honor	PvP
19546	Honor	PvP
19550	Honor	PvP
19554	Honor	PvP
19558	Honor	PvP
19562	Honor	PvP
19587	Honor	PvP
19589	Honor	PvP
19685	Crafted	Crafted
19686	Crafted	Crafted
19687	Crafted	Crafted
19688	Crafted	Crafted
19689	Crafted	Crafted
19834	ZG	Zul'Gurub
19835	ZG	Zul'Gurub
19836	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19859	ZG	Zul'Gurub
19865	ZG	Zul'Gurub
19866	ZG	Zul'Gurub
19869	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19889	ZG	Zul'Gurub
19896	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19901	ZG	Zul'Gurub
19906	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19908	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19945	ZG	Zul'Gurub
19968	ZG	Zul'Gurub
19993	ZG	Zul'Gurub
19998	Crafted	Crafted
20038	ZG	Zul'Gurub
20045	Honor	PvP
20052	Honor	PvP
20053	Honor	PvP
20059	Honor	PvP
20068	Honor	PvP
20073	Honor	PvP
20167	Honor	PvP
20186	Honor	PvP
20190	The League of Arathor	Reputation
20194	The League of Arathor	Reputation
20216	ZG	Quest
20219	Quest	Quest
20259	ZG	Zul'Gurub
20261	ZG	Zul'Gurub
20657	Abyssal Council	Event
20663	Abyssal Council	Event
20665	Abyssal Council	Event
20689	Abyssal Council	Event
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20721	Rare spawn	World drop
21182	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21189	Cenarion Circle	Reputation
21278	Crafted	Crafted
22002	Quest	Quest upgrade
22003	Quest	Quest upgrade
22004	Quest	Quest upgrade
22005	Quest	Quest upgrade
22006	Quest	Quest upgrade
22007	Quest	Quest upgrade
22008	Quest	Quest upgrade
22009	Quest	Quest upgrade
22204	Blackrock Depths	Blackrock Depths
22241	Blackrock Depths	Blackrock Depths
22255	Blackrock Depths	Blackrock Depths
22269	UBRS	Upper Blackrock Spire
22317	Blackrock Depths	Blackrock Depths
22318	Blackrock Depths	Blackrock Depths
22322	LBRS	Lower Blackrock Spire
22325	LBRS	Lower Blackrock Spire
22331	Scholomance	Scholomance
22337	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22384	Crafted	Crafted
22404	Stratholme	Stratholme
22472	Dire Maul (East)	Dire Maul (East)
22659	Argent Dawn	Reputation
22661	Crafted	Crafted
22662	Crafted	Crafted
22663	Crafted	Crafted
22668	Argent Dawn	Reputation
22712	ZG	Zul'Gurub
22718	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22740	Honor	PvP
22749	Honor	PvP
22759	Crafted	Crafted
22760	Crafted	Crafted
22761	Crafted	Crafted
23127	Dire Maul (West)	Dire Maul (West)
24222	Rare spawn	World drop
33074	BWL	Blackwing Lair
33078	BWL	Blackwing Lair
33123	Earthen Ring	Reputation
33128	Earthen Ring	Reputation
33143	Draenei Exiles	Reputation
33156	Ony	Onyxia's Lair
33157	Ony	Onyxia's Lair
41062	Rare spawn	Rare spawn
50189	Karazhan Crypt	Karazhan Crypt
50193	Karazhan Crypt	Karazhan Crypt
50427	The Black Morass	The Black Morass
51023	Rare spawn	Rare spawn
55040	Wildhammer Clan	Reputation
55041	Wildhammer Clan	Reputation
55133	Quest	Quest
55244	Crafted	Crafted
55259	Crafted	Crafted
55263	Crafted	Crafted
55363	Crafted	Crafted
55364	Crafted	Crafted
55494	Cla'ckora	World boss
55502	Cla'ckora	World boss
55522	Crafted	Crafted
55523	Crafted	Crafted
55524	Crafted	Crafted
55525	Crafted	Crafted
56062	BWL	Crafted
56065	Crafted	Crafted
56072	Crafted	Crafted
56094	Crafted	Crafted
58207	MC	Molten Core
58212	MC	Molten Core
58216	Thorium Brotherhood	Reputation
58230	Argent Dawn	Reputation
58239	MC	Molten Core
58251	Shen'dralar	Reputation
58257	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60006	Honor	PvP
60334	Quest	Quest
60346	Quest	Quest
60348	Quest	Quest
60366	Honor	PvP
60390	Rare spawn	Rare spawn
60410	Stormwind Vault	Stormwind Vault
60414	Stormwind Vault	Stormwind Vault
60416	Stormwind Vault	Stormwind Vault
60421	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60436	Stormwind Vault	Stormwind Vault
60460	Quest	Quest
60465	Quest	Quest
60499	Quest	Quest
60501	Stormwind Vault	Stormwind Vault
60504	Stormwind Vault	Stormwind Vault
60536	Quest	Quest
60541	Hateforge Quarry	Hateforge Quarry
60543	Hateforge Quarry	Hateforge Quarry
60547	Hateforge Quarry	Hateforge Quarry
60550	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60568	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60666	Quest	Quest
60729	Dalaran	Reputation
60739	Quest	Quest
60793	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60806	Karazhan Crypt	Karazhan Crypt
60807	Karazhan Crypt	Karazhan Crypt
60910	Crafted	Crafted
60997	Quest	Quest
61001	Wardens of Time	Reputation
61005	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61023	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61045	The Black Morass	The Black Morass
61057	The Black Morass	The Black Morass
61060	The Black Morass	The Black Morass
61063	The Black Morass	The Black Morass
61188	K10	Crafted
61249	K10	Lower Karazhan Halls
61260	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61265	K10	Lower Karazhan Halls
61267	K10	Lower Karazhan Halls
61271	K10	Lower Karazhan Halls
61278	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61357	Crafted	Crafted
61358	Crafted	Crafted
61359	Crafted	Crafted
61449	K10	Lower Karazhan Halls
61453	K10	Lower Karazhan Halls
61533	Rare spawn	Rare spawn
61541	Rare spawn	Rare spawn
61543	Rare spawn	Rare spawn
61545	Rare spawn	Rare spawn
61565	The Black Morass	The Black Morass
61569	The Black Morass	The Black Morass
61571	The Black Morass	The Black Morass
65024	Crafted	Crafted
65025	Crafted	Crafted
65026	Crafted	Crafted
65027	Crafted	Crafted
65037	Crafted	Crafted
80506	Silvermoon Remnant	Reputation
80517	Silvermoon Remnant	Reputation
80518	Silvermoon Remnant	Reputation
80519	Silvermoon Remnant	Reputation
80520	Silvermoon Remnant	Reputation
80521	Silvermoon Remnant	Reputation
80528	Silvermoon Remnant	Reputation
80530	Silvermoon Remnant	Reputation
80536	Silvermoon Remnant	Reputation
80546	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80617	Revantusk Trolls	Reputation
80618	Revantusk Trolls	Reputation
80619	Revantusk Trolls	Reputation
80620	Revantusk Trolls	Reputation
80621	Revantusk Trolls	Reputation
80628	Revantusk Trolls	Reputation
80630	Revantusk Trolls	Reputation
80636	Revantusk Trolls	Reputation
80646	Revantusk Trolls	Reputation
80758	LBRS	Lower Blackrock Spire
80760	LBRS	Lower Blackrock Spire
81003	ZG	Zul'Gurub
81122	Stratholme	Stratholme
81167	Thunder Bluff	Reputation
81223	Thunder Bluff	Reputation
81265	MC	Molten Core
81361	Rare spawn	Rare spawn
81365	Rare spawn	Rare spawn
81367	Rare spawn	Rare spawn
81372	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81378	Rare spawn	Rare spawn
82951	Quest	Quest
83263	Rare spawn	Rare spawn
83265	Rare spawn	Rare spawn
83268	Rare spawn	Rare spawn
83269	Rare spawn	Rare spawn
83429	Honor	PvP
83430	Honor	PvP
83431	Honor	PvP
83432	Honor	PvP
83433	Honor	PvP
83434	Honor	PvP
83435	Honor	PvP
83436	Honor	PvP
83442	Karazhan Crypt	Karazhan Crypt
83445	Karazhan Crypt	Karazhan Crypt
83446	Karazhan Crypt	Karazhan Crypt
83447	Karazhan Crypt	Karazhan Crypt
83452	Karazhan Crypt	Karazhan Crypt
83454	Karazhan Crypt	Karazhan Crypt
83463	Karazhan Crypt	Karazhan Crypt
83564	Abyssal Council	Event
84600	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.ROGUE = { specs = { c1 = "c1", c2 = "c2", c3 = "c3" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, tag = { c1 = "n", ["@c1"] = "n" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { c1 = "b" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, tag = {  } },
          { n = "R.O.I.D.S.", id = 8410, tag = {  } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, tag = { c1 = "b" } },
          { n = "Elixir of Giants", id = 9206, tag = { c1 = "b" } },
          { n = "Winterfall Firewater", id = 12820, tag = { c1 = "b" } },
          { n = "Juju Power", id = 12451, tag = { c1 = "a" } },
          { n = "Juju Might", id = 12460, tag = { c1 = "a" } },
          { n = "Elixir of Superior Defense", id = 13445, tag = { c1 = "n", ["@c1"] = "n" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { c1 = "a" } },
          { n = "Concoction of the Arcane Giant", id = 47412, tag = { c1 = "a" } },
          { n = "Concoction of the Dreamwater", id = 47414, tag = { c1 = "a" } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, tag = {  } },
          { n = "Power Mushroom", id = 51720, tag = {  } },
          { n = "Mightfish Steak", id = 13934, tag = {  } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = {  } },
          { n = "Hardened Mushroom", id = 51717, tag = {  } },
          { n = "Dirge's Kickin' Chimaerok Chops", tag = {  } },
          { n = "Le Fishe Au Chocolat", id = 84040, tag = { ["@c1"] = "n" } },
          { n = "Gurubashi Gumbo", id = 53015, tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, tag = {  } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Empowering Herbal Salad", id = 83309, tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, tag = { c1 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", tag = { c1 = "o" } },
          { n = "Rumsey Rum Black Label", id = 21151, tag = { c1 = "o" } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "n" } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, tag = { c1 = "o" } },
          { n = "Major Troll's Blood Potion", tag = { c1 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, tag = { c1 = "n" } },
          { n = "Juju Flurry", id = 12450, tag = { c1 = "b" } },
          { n = "Free Action Potion", id = 5634, tag = { c1 = "u" } },
          { n = "Restorative Potion", id = 9030, tag = { c1 = "u" } },
          { n = "Lucidity Potion", id = 61225, tag = { c1 = "u" } },
          { n = "Thistle Tea", id = 7676, tag = { c1 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, tag = { c1 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { c1 = "n" } },
          { n = "Major Healing Potion", id = 13446, tag = { c1 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, tag = { c1 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Potion of Quickness", id = 61181, tag = { c1 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c1 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, tag = { c1 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { c1 = "n" } },
          { n = "Dark Rune", id = 20520, tag = { c1 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, tag = { c1 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, tag = { c1 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { c1 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { c1 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { c1 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { c1 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { c1 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { c1 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, tag = { c1 = "s" } },
        } },
        { id = "poison", rule = "cOne", items = {
          { n = "Instant Poison VI", id = 8928, tag = { c1 = "a" } },
          { n = "Deadly Poison V", id = 20844, tag = { c1 = "a" } },
          { n = "Agitating Poison", id = 65032, tag = { c1 = "a" } },
          { n = "Dissolvent Poison II", id = 54010, tag = { c1 = "a" } },
          { n = "Corrosive Poison II", id = 47409, tag = { c1 = "a" } },
          { n = "Crippling Poison II", id = 3776, tag = { c1 = "u" } },
          { n = "Mind-numbing Poison III", id = 9186, tag = { c1 = "u" } },
          { n = "Wound Poison", id = 10918, tag = { c1 = "u" } },
        } },
      },
      c2 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, tag = { c2 = "n", ["@c2"] = "n" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { c2 = "b" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, tag = {  } },
          { n = "R.O.I.D.S.", id = 8410, tag = {  } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, tag = { c2 = "b" } },
          { n = "Elixir of Giants", id = 9206, tag = { c2 = "b" } },
          { n = "Winterfall Firewater", id = 12820, tag = { c2 = "b" } },
          { n = "Juju Power", id = 12451, tag = { c2 = "a" } },
          { n = "Juju Might", id = 12460, tag = { c2 = "a" } },
          { n = "Elixir of Superior Defense", id = 13445, tag = { c2 = "n", ["@c2"] = "n" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { c2 = "a" } },
          { n = "Concoction of the Arcane Giant", id = 47412, tag = { c2 = "a" } },
          { n = "Concoction of the Dreamwater", id = 47414, tag = { c2 = "a" } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, tag = {  } },
          { n = "Power Mushroom", id = 51720, tag = {  } },
          { n = "Mightfish Steak", id = 13934, tag = {  } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = {  } },
          { n = "Hardened Mushroom", id = 51717, tag = {  } },
          { n = "Dirge's Kickin' Chimaerok Chops", tag = {  } },
          { n = "Le Fishe Au Chocolat", id = 84040, tag = { ["@c2"] = "n" } },
          { n = "Gurubashi Gumbo", id = 53015, tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, tag = {  } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Empowering Herbal Salad", id = 83309, tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, tag = { c2 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", tag = { c2 = "o" } },
          { n = "Rumsey Rum Black Label", id = 21151, tag = { c2 = "o" } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "n" } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, tag = { c2 = "o" } },
          { n = "Major Troll's Blood Potion", tag = { c2 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, tag = { c2 = "n" } },
          { n = "Juju Flurry", id = 12450, tag = { c2 = "b" } },
          { n = "Free Action Potion", id = 5634, tag = { c2 = "u" } },
          { n = "Restorative Potion", id = 9030, tag = { c2 = "u" } },
          { n = "Lucidity Potion", id = 61225, tag = { c2 = "u" } },
          { n = "Thistle Tea", id = 7676, tag = { c2 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, tag = { c2 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { c2 = "n" } },
          { n = "Major Healing Potion", id = 13446, tag = { c2 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, tag = { c2 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Potion of Quickness", id = 61181, tag = { c2 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, tag = { c2 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { c2 = "n" } },
          { n = "Dark Rune", id = 20520, tag = { c2 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, tag = { c2 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, tag = { c2 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { c2 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { c2 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { c2 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { c2 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { c2 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { c2 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, tag = { c2 = "s" } },
        } },
        { id = "poison", rule = "cOne", items = {
          { n = "Instant Poison VI", id = 8928, tag = { c2 = "a" } },
          { n = "Deadly Poison V", id = 20844, tag = { c2 = "a" } },
          { n = "Agitating Poison", id = 65032, tag = { c2 = "a" } },
          { n = "Dissolvent Poison II", id = 54010, tag = { c2 = "a" } },
          { n = "Corrosive Poison II", id = 47409, tag = { c2 = "a" } },
          { n = "Crippling Poison II", id = 3776, tag = { c2 = "u" } },
          { n = "Mind-numbing Poison III", id = 9186, tag = { c2 = "u" } },
          { n = "Wound Poison", id = 10918, tag = { c2 = "u" } },
        } },
      },
      c3 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, tag = { c3 = "n", ["@c3"] = "n" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, tag = { c3 = "b" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, tag = {  } },
          { n = "R.O.I.D.S.", id = 8410, tag = {  } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, tag = { c3 = "b" } },
          { n = "Elixir of Giants", id = 9206, tag = { c3 = "b" } },
          { n = "Winterfall Firewater", id = 12820, tag = { c3 = "b" } },
          { n = "Juju Power", id = 12451, tag = { c3 = "a" } },
          { n = "Juju Might", id = 12460, tag = { c3 = "a" } },
          { n = "Elixir of Superior Defense", id = 13445, tag = { c3 = "n", ["@c3"] = "n" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, tag = { c3 = "a" } },
          { n = "Concoction of the Arcane Giant", id = 47412, tag = { c3 = "a" } },
          { n = "Concoction of the Dreamwater", id = 47414, tag = { c3 = "a" } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, tag = {  } },
          { n = "Power Mushroom", id = 51720, tag = {  } },
          { n = "Mightfish Steak", id = 13934, tag = {  } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, tag = {  } },
          { n = "Hardened Mushroom", id = 51717, tag = {  } },
          { n = "Dirge's Kickin' Chimaerok Chops", tag = {  } },
          { n = "Le Fishe Au Chocolat", id = 84040, tag = { ["@c3"] = "n" } },
          { n = "Gurubashi Gumbo", id = 53015, tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, tag = {  } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Empowering Herbal Salad", id = 83309, tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, tag = { c3 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", tag = { c3 = "o" } },
          { n = "Rumsey Rum Black Label", id = 21151, tag = { c3 = "o" } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "n" } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, tag = { c3 = "o" } },
          { n = "Major Troll's Blood Potion", tag = { c3 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, tag = { c3 = "n" } },
          { n = "Juju Flurry", id = 12450, tag = { c3 = "b" } },
          { n = "Free Action Potion", id = 5634, tag = { c3 = "u" } },
          { n = "Restorative Potion", id = 9030, tag = { c3 = "u" } },
          { n = "Lucidity Potion", id = 61225, tag = { c3 = "u" } },
          { n = "Thistle Tea", id = 7676, tag = { c3 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, tag = { c3 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, tag = { c3 = "n" } },
          { n = "Major Healing Potion", id = 13446, tag = { c3 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, tag = { c3 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Potion of Quickness", id = 61181, tag = { c3 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c3 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, tag = { c3 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, tag = { c3 = "n" } },
          { n = "Dark Rune", id = 20520, tag = { c3 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, tag = { c3 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, tag = { c3 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, tag = { c3 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, tag = { c3 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, tag = { c3 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, tag = { c3 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, tag = { c3 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, tag = { c3 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, tag = { c3 = "s" } },
        } },
        { id = "poison", rule = "cOne", items = {
          { n = "Instant Poison VI", id = 8928, tag = { c3 = "a" } },
          { n = "Deadly Poison V", id = 20844, tag = { c3 = "a" } },
          { n = "Agitating Poison", id = 65032, tag = { c3 = "a" } },
          { n = "Dissolvent Poison II", id = 54010, tag = { c3 = "a" } },
          { n = "Corrosive Poison II", id = 47409, tag = { c3 = "a" } },
          { n = "Crippling Poison II", id = 3776, tag = { c3 = "u" } },
          { n = "Mind-numbing Poison III", id = 9186, tag = { c3 = "u" } },
          { n = "Wound Poison", id = 10918, tag = { c3 = "u" } },
        } },
      },
} }
