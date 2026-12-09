-- OctoGear class data: Warrior. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796754161-19b3. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.WARRIOR = { version = "1796754161-19b3", specs = {
  { key = "c1", name = "Arms", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.26, ["Agility"] = 1.86, ["Crit"] = 37, ["Hit"] = 19.5, ["Haste"] = 20.7, ["Armor Pen"] = 0.42, ["WSkill"] = 10.8 }, wsrc = "Fury sim values (WarriorSim-TurtleWoW) with crit from Khoni's guide (Arms: 1% crit = 37 AP) (estimated, pinned for review)", sheet = [[
#S	Head	1
19372		133.0	ok		bwl										
61291		123.5	ok		kara10										
47248		109.32	ok		bwl										
60365		101.36	pvp		pvp	p									
60562		96.6	ok		dungeon										
47240		93.84	ok		mc										
20263		88.78	ok		zg										
61047		86.92	ok		dungeon										
60291		85.3	ok		dungeon										
81131		84.98	ok		dungeon										
21999		77.68	ok		dungeon										
22411		70.64	ok		dungeon										
81124		66.38	ok		dungeon										
60437		64.86	ok		rare										
22091		58.48	ok		dungeon										
16731		50.64	ok		dungeon										
61003		49.44	ok		rep										
61590		40.8	ok		dungeon										
55530		40.68	ok		crafted										
11746		40.68	ok		dungeon										
16727		40.54	ok		dungeon										
16963		38.42	ok		ony										
20551		37.0	ok		crafted										
18718		36.16	ok		dungeon										
16866		33.9	ok		mc										
82953		33.9	ok		dungeon										
22223		33.9	ok		dungeon										
12620		27.12	ok		dungeon										
#R
#S	Neck	1
18404		78.82	ok		ony										
19856		77.0	ok		zg										
19377		75.3	ok		bwl										
22659		67.0	ok		rep										
19491		57.94	ok		rep										
60997		57.7	ok		dungeon										
18205		49.6	ok		ony										
22340		47.4	ok		dungeon										
61029		46.6	ok		dungeon										
56072		41.4	ok		crafted										
17782		38.68	ok		mc										
60348		37.58	ok		dungeon										
61012		32.96	ok		rep										
11933		32.0	ok		dungeon										
12059		30.04	ok		dungeon										
17044		30.0	ok		dungeon										
19534		29.76	pvp		pvp	p									
19538		29.76	pvp	A	pvp	p									
18381		27.9	ok		dungeon										
60460		27.12	ok		dungeon										
19383		26.04	ok		bwl										
17111		24.18	ok		world										
13177		24.18	ok		dungeon										
81374		24.18	ok		rare										
33143		20.6	ok		rep										
17065		20.34	ok		mc										
20695		20.0	ok		rare										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
11755		13.56	ok		dungeon										
#R
#S	Shoulders	1
19394		90.64	ok		bwl										
61649		88.86	ok		rep										
47249		87.72	ok		bwl										
20057		83.2	ok	A	pvp										
20212		83.2	ok	H	pvp										
47241		75.0	ok		mc										
22001		73.06	ok		dungeon										
22093		67.08	ok		dungeon										
60364		66.1	pvp		pvp	p									
60567		59.52	ok		dungeon										
19878		56.62	ok		zg										
60292		54.5	ok		dungeon										
61038		43.46	ok		dungeon										
16733		41.6	ok		dungeon										
55531		36.16	ok		crafted										
16868		33.9	ok		mc										
18493		33.9	ok		dungeon										
13405		31.64	ok		dungeon										
60433		31.1	ok		dungeon										
16961		29.38	ok		bwl										
16729		27.78	ok		dungeon										
58255		27.12	ok		rep										
12557		26.58	ok		dungeon										
13166		20.0	ok		dungeon										
20683		19.5	ok		rep										
19695		19.5	ok		rep										
18384		13.56	ok		dungeon										
#R
#S	Cloak	1
20691		71.2	ok		rep										
61249		69.22	ok		kara10										
17102		69.06	ok		mc										
19436		65.92	ok		bwl										
61010		61.9	ok		rep										
18541		59.5	ok		world										
58258		53.76	ok		rep										
20068		50.74	ok	H	pvp										
20073		50.74	ok	A	pvp										
20219		50.56	ok		dungeon										
19398		50.0	ok		bwl										
13340		47.9	ok		dungeon										
21187		47.4	ok		rep										
55040		46.74	ok		rep										
19907		43.68	ok		zg										
23127		41.2	ok		dungeon										
22337		38.42	ok		dungeon										
80506		37.08	ok		rep										
80606		37.08	ok		rep										
18204		37.0	ok		world										
22269		31.62	ok		dungeon										
18511		31.62	ok		dungeon										
13397		30.7	ok		dungeon										
18328		29.38	ok		dungeon										
22712		28.0	ok		zg										
12552		27.9	ok		dungeon										
13122		27.9	ok		rare										
18689		27.12	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
17107		20.34	ok		mc										
60804		18.6	ok		dungeon										
18734		18.08	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
11930		13.02	ok		dungeon										
81373		13.02	ok		rare										
#R
#S	Chest	1
47250		135.02	ok		bwl										
80507		96.28	ok		rep										
80607		96.28	ok		rep										
22089		95.48	ok		dungeon										
47242		91.82	ok		mc										
21997		91.14	ok		dungeon										
60363		89.12	pvp		pvp	p									
60290		81.28	ok		dungeon										
19822		79.88	ok		zg										
83441		73.28	ok		dungeon										
61037		54.76	ok		dungeon										
16730		52.5	ok		dungeon										
60426		45.72	ok		dungeon										
11678		45.32	ok		dungeon										
16865		45.2	ok		mc										
13394		42.94	ok		dungeon										
16966		38.42	ok		bwl										
55532		38.0	ok		crafted										
18503		36.16	ok		dungeon										
16726		29.38	ok		dungeon										
22669		27.12	ok		crafted										
12618		27.12	ok		dungeon										
13168		27.12	ok		dungeon										
19693		19.5	ok		rep										
#R
#S	Wrists	1
33080		79.94	ok		bwl										
47251		74.96	ok		bwl										
19578		63.4	pvp		pvp	p									
21184		61.54	ok		rep										
61366		61.38	ok		crafted										
47243		58.48	ok		mc										
12936		56.5	ok		dungeon										
19824		53.56	ok		zg										
19580		51.44	pvp		pvp	p									
13400		50.56	ok		dungeon										
55500		47.82	ok		world										
21996		41.2	ok		dungeon										
18533		38.42	ok		dungeon										
22088		37.08	ok		dungeon										
22205		35.62	ok		dungeon										
60362		34.34	pvp		pvp	p									
83459		33.9	ok		dungeon										
16959		29.38	ok		bwl										
60429		27.12	ok		dungeon										
18754		27.12	ok		dungeon										
16861		24.86	ok		mc										
16722		23.26	ok		dungeon										
16735		21.4	ok		dungeon										
22671		13.56	ok		crafted										
13951		13.02	ok		dungeon										
#R
#S	Gloves	1
47252		101.7	ok		bwl										
22714		99.44	ok		zg										
47244		82.5	ok		mc										
58223		82.2	ok		rep										
21998		82.2	ok		dungeon										
60791		76.88	ok		dungeon										
60359		75.34	pvp		pvp	p									
16863		69.22	ok		mc										
58210		64.06	ok		mc										
22090		61.86	ok		dungeon										
13162		57.34	ok		dungeon										
80510		52.5	ok		rep										
80610		52.5	ok		rep										
18722		49.72	ok		dungeon										
60287		45.2	ok		dungeon										
11745		45.2	ok		dungeon										
16737		44.0	ok		dungeon										
16964		38.42	ok		bwl										
19894		38.42	ok		zg										
60432		37.48	ok		dungeon										
12639		37.0	ok		crafted										
14525		33.9	ok		dungeon										
16724		31.64	ok		dungeon										
19057		27.12	ok		rep										
19164		22.32	ok		dungeon										
22670		20.34	ok		crafted										
13072		20.34	ok		rare										
18326		18.08	ok		dungeon										
#R
#S	Waist	1
19137		126.56	ok		mc										
47253		95.76	ok		bwl										
19392		95.66	ok		bwl										
19823		93.5	ok		zg										
80509		87.24	ok		rep										
80609		87.24	ok		rep										
61648		82.08	ok		rep										
47245		76.0	ok		mc										
21994		75.72	ok		dungeon										
20041		75.42	ok	A	pvp										
20204		75.42	ok	H	pvp										
22086		61.86	ok		dungeon										
81376		59.32	ok		rare										
60358		58.1	pvp		pvp	p									
18547		57.68	ok		world										
19087		53.7	ok	H	rep										
19091		53.7	ok	A	rep										
13142		53.4	ok		dungeon										
16864		47.46	ok		mc										
16960		45.2	ok		bwl										
16736		44.66	ok		dungeon										
13502		43.46	ok		dungeon										
33125		41.82	ok		rep										
60730		40.4	ok		rep										
13384		39.34	ok		dungeon										
18529		38.42	ok		dungeon										
13077		37.08	ok		rare										
50188		28.84	ok		dungeon										
61062		27.12	ok		dungeon										
19051		27.12	ok		rep										
16723		22.6	ok		dungeon										
50428		20.34	ok		dungeon										
#R
#S	Legs	1
19402		143.24	ok		bwl										
61365		132.06	ok		crafted										
22651		126.56	pvp	H	pvp	p									
22672		126.56	pvp	A	pvp	p									
47254		115.04	ok		bwl										
60289		114.62	ok		dungeon										
22000		113.96	ok		dungeon										
80511		97.34	ok		rep										
80611		97.34	ok		rep										
83466		92.24	ok		dungeon										
22092		91.76	ok		dungeon										
47246		89.0	ok		mc										
18380		87.64	ok		dungeon										
58228		86.22	ok		rep										
60360		83.86	pvp		pvp	p									
14554		82.4	ok		rare										
19855		81.36	ok		zg										
16732		72.44	ok		dungeon										
11802		63.28	ok		dungeon										
13075		61.8	ok		rare										
16728		60.08	ok		dungeon										
16867		54.24	ok		mc										
55058		53.96	ok		rep										
60434		48.38	ok		dungeon										
12619		45.2	ok		dungeon										
16962		42.94	ok		mc										
18861		40.68	ok		mc										
61591		40.4	ok		dungeon										
19694		39.0	ok		rep										
20671		37.0	ok		rep										
12935		29.38	ok		dungeon										
13498		27.12	ok		dungeon										
#R
#S	Boots	1
58215		118.06	ok		mc										
19387		101.9	ok		bwl										
47255		93.3	ok		bwl										
61367		75.98	ok		crafted										
80508		70.04	ok		rep										
80608		70.04	ok		rep										
47247		64.7	ok		mc										
21995		64.7	ok		dungeon										
20048		57.68	ok	A	pvp										
20208		57.68	ok	H	pvp										
12555		55.82	ok		dungeon										
61246		55.7	ok		kara10										
13070		48.38	ok		rare										
22087		45.72	ok		dungeon										
58220		45.2	ok		rep										
61036		43.86	ok		dungeon										
18692		41.6	ok		dungeon										
13259		41.2	ok		dungeon										
60361		36.08	pvp		pvp	p									
22270		34.16	ok		dungeon										
16862		33.9	ok		mc										
60288		33.9	ok		dungeon										
60435		33.76	ok		dungeon										
16965		29.38	ok		bwl										
16734		25.52	ok		dungeon										
13381		22.6	ok		dungeon										
16725		18.08	ok		dungeon										
19913		14.88	ok		zg										
61007		14.88	ok		rep										
81362		6.78	ok		rare										
#R
#S	Rings	2
18821		78.3	ok		mc										
19432		74.82	ok		bwl										
19325		72.5	ok		rep										
21182		70.06	ok		rep										
17063		68.76	ok		mc										
19384		67.5	ok		bwl										
19898		57.0	ok		zg										
56094		55.92	ok		dungeon										
13098		53.0	ok		dungeon										
80760		51.4	ok		dungeon										
60006		51.0	pvp		pvp	p									
60739		50.72	ok		dungeon										
12548		50.56	ok		dungeon										
61545		49.5	ok		rare										
19510		49.44	pvp	H	pvp	p									
19514		49.44	pvp		pvp	p									
56065		47.82	ok		crafted										
18500		47.4	ok		dungeon										
19925		45.54	ok		zg										
81367		45.2	ok		rare										
55259		42.26	ok		dungeon										
60561		40.68	ok		dungeon										
60366		40.34	pvp		pvp	p									
22722		40.0	ok		zg										
61533		40.0	ok		rare										
61262		38.94	ok		kara10										
20721		38.14	ok		rare										
22255		38.14	ok		dungeon										
2246		35.62	ok		rare										
19873		35.22	ok		zg										
41062		34.2	ok		rare										
60499		33.48	ok		dungeon										
18522		31.64	ok		dungeon										
60793		31.1	ok		dungeon										
18701		27.9	ok		dungeon										
60465		27.12	ok		dungeon										
19376		26.04	ok		bwl										
56062		24.72	ok		bwl										
60334		23.66	ok		dungeon										
33123		22.6	ok		rep										
61034		22.32	ok		dungeon										
55263		22.32	ok		crafted										
18399		22.06	ok		rep										
60547		21.0	ok		dungeon										
21189		19.5	ok		rep										
83268		19.5	ok		rare										
13373		19.14	ok		dungeon										
22331		15.82	ok		dungeon										
12544		9.04	ok		dungeon										
50189		5.58	ok		dungeon										
#R
#S	Trinkets	2
19406		95.0	ok		bwl										
13965		74.0	ok		dungeon										
60501		62.1	ok		dungeon										
55364		47.0	ok		crafted										
61299		41.4	ok		kara10										
18537		34.0	ok		dungeon										
61263		21.0	ok		kara10										
55363		20.7	ok		crafted										
60559		20.7	ok		dungeon										
11815		20.0	ok		dungeon										
60570		9.3	ok		dungeon										
#R
#S	2H Weapon	1
18822		181.32	ok		mc										
19358		135.02	ok		bwl										
19353		124.82	ok		bwl										
18538		123.72	ok		dungeon										
19357		122.38	ok		bwl										
19323		116.94	ok		rep										
19167		116.1	ok		dungeon										
83440		116.1	ok		dungeon										
2801		114.18	ok		rare										
81369		112.42	ok		rare										
61532		112.16	ok		rare										
20696		110.16	ok		rare										
18420		104.8	ok		dungeon										
84603		103.2	ok		rep										
18520		97.0	ok		dungeon										
18324		95.76	ok		dungeon										
50429		94.5	ok		dungeon										
11921		93.5	ok		dungeon										
18725		93.0	ok		dungeon										
19944		92.66	ok		zg										
61595		90.4	ok		dungeon										
20660		87.86	ok		rep										
33150		87.66	ok		ony										
80531		87.0	ok		rep										
80534		87.0	ok		rep										
80537		87.0	ok		rep										
80538		87.0	ok		rep										
80547		87.0	ok		rep										
80631		87.0	ok		rep										
80634		87.0	ok		rep										
80637		87.0	ok		rep										
80638		87.0	ok		rep										
19364		86.0	ok		bwl										
19900		81.0	ok		zg										
13056		80.4	ok		rare										
83461		76.0	ok		dungeon										
55495		75.0	ok		world										
18542		73.36	ok		world										
11931		73.0	ok		dungeon										
19854		72.0	ok		zg										
60498		69.12	ok		dungeon										
12782		67.8	ok		dungeon										
13003		67.78	ok		rare										
61016		66.0	ok		dungeon										
13167		65.54	ok		dungeon										
13372		65.54	ok		dungeon										
22314		65.1	ok		dungeon										
55037		63.62	ok		rep										
12784		62.0	ok		dungeon										
11816		61.02	ok		dungeon										
61277		56.5	ok		kara10										
20669		54.0	ok		rep										
13163		53.96	ok		dungeon										
19354		49.72	ok		bwl										
55504		48.88	ok		world										
61044		46.62	ok		dungeon										
61030		41.2	ok		dungeon										
19334		40.92	ok		bwl										
83262		40.68	ok		rare										
19946		39.0	ok		zg										
12776		39.0	ok		dungeon										
17076		37.0	ok		mc										
60413		37.0	ok		dungeon										
17104		36.0	ok		mc										
12796		33.9	ok		dungeon										
61534		33.48	ok		rare										
13047		31.64	ok		rare										
11803		31.64	ok		dungeon										
18759		26.0	ok		dungeon										
60293		22.6	ok		dungeon										
22208		22.6	ok		dungeon										
17073		22.0	ok		mc										
60808		21.0	ok		dungeon										
60383		16.74	ok		rare										
40080		11.3	ok		dungeon										
33140		11.16	ok		rep										
#R
#S	1H Weapon	1
19362		85.86	ok		bwl										
19346		78.18	ok		bwl										
19335		74.34	ok		bwl										
18832		74.08	ok		mc										
33157		72.6	ok		ony										
19365		66.38	ok		bwl										
19859		65.0	ok		zg										
19865		65.0	ok		zg										
19363		60.18	ok		bwl										
61453		59.94	ok		kara10										
18805		59.0	ok		mc										
61452		57.7	ok		kara10										
19352		57.68	ok		bwl										
58257		57.46	ok		rep										
22384		56.5	ok		crafted										
19351		54.0	ok		bwl										
55041		52.82	ok		rep										
2244		52.82	ok		rare										
84600		46.62	ok		rep										
55494		46.04	ok		world										
12783		46.04	ok		dungeon										
12940		46.04	ok		dungeon										
61001		43.92	ok		rep										
13036		43.78	ok		rare										
18498		43.7	ok		dungeon										
81003		43.2	ok		zg										
83564		43.2	ok		rep										
83445		41.86	ok		dungeon										
17015		41.4	ok		dungeon										
17016		37.62	ok		dungeon										
15806		37.08	ok		dungeon										
19896		37.0	ok		zg										
81260		37.0	ok		mc										
83269		37.0	ok		rare										
22322		37.0	ok		dungeon										
12774		37.0	ok		crafted										
58216		36.16	ok		rep										
60410		34.62	ok		dungeon										
19103		33.9	ok		rep										
19104		33.9	ok		rep										
22317		33.62	ok		dungeon										
10837		33.06	ok		dungeon										
80528		32.96	ok		rep										
80530		32.96	ok		rep										
80533		32.96	ok		rep										
80536		32.96	ok		rep										
80628		32.96	ok		rep										
80630		32.96	ok		rep										
80633		32.96	ok		rep										
80636		32.96	ok		rep										
60536		32.7	ok		dungeon										
60543		32.4	ok		dungeon										
19550		31.64	pvp	H	pvp	p									
19554		31.64	pvp		pvp	p									
13368		30.0	ok		dungeon										
11702		29.24	ok		dungeon										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
83446		26.84	ok		dungeon										
19542		26.04	pvp		pvp	p									
19546		26.04	pvp	A	pvp	p									
60565		24.86	ok		dungeon										
18737		24.18	ok		dungeon										
20657		24.0	ok		rep										
60416		22.6	ok		dungeon										
13006		22.6	ok		rare										
19908		21.6	ok		zg										
19921		21.6	ok		zg										
13015		20.34	ok		rare										
13204		20.34	ok		dungeon										
61063		20.0	ok		dungeon										
19099		18.6	ok		rep										
19100		18.6	ok		rep										
5267		18.6	ok		rare										
24222		18.0	ok		rare										
81372		16.74	ok		rare										
61541		16.0	ok		rare										
19968		15.82	ok		zg										
18376		15.82	ok		dungeon										
18683		15.82	ok		dungeon										
13182		15.82	ok		dungeon										
61278		13.02	ok		kara10										
61046		13.02	ok		dungeon										
19901		12.0	ok		zg										
18671		11.3	ok		rep										
11805		11.3	ok		dungeon										
60806		10.5	ok		dungeon										
22404		10.0	ok		dungeon										
18310		9.3	ok		dungeon										
18044		9.3	ok		dungeon										
18203		7.44	ok		mc										
18348		0.0	ok		ony										
#R
#S	Off-hand	1
55133		67.0	ok		dungeon										
18392		64.8	ok		dungeon										
60431		63.86	ok		dungeon										
19866		40.0	ok		zg										
13385		32.96	ok		dungeon										
58207		29.76	ok		mc										
55244		21.66	ok		crafted										
61571		11.16	ok		dungeon										
18202		7.44	ok		world										
#R
#S	Ranged	1
33156		57.34	ok		ony										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
13173		28.84	ok		dungeon										
18323		25.08	ok		dungeon										
19350		24.0	ok		bwl										
83452		22.32	ok		dungeon										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
58239		20.7	ok		mc										
20038		20.46	ok		zg										
18680		20.46	ok		dungeon										
22318		20.0	ok		dungeon										
19993		18.6	ok		zg										
13023		18.6	ok		rare										
33078		18.08	ok		bwl										
13022		14.88	ok		rare										
20663		11.16	ok		rep										
19558		9.3	pvp	H	pvp	p									
19562		9.3	pvp		pvp	p									
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
	Agility +8	14.88	ok			Agility:8
#G	Neck/Ring
	All Stats +3	12.36	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Strength	13.56	ok			Strength:6
	+6 Agility	11.16	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.58	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	12.36	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Agility +7	13.02	ok			Agility:7
	Strength +9	20.34	ok			Strength:9
	Strength +7	15.82	ok			Strength:7
	Strength +5	11.3	ok			Strength:5
#G	Gloves
	Agility +7	13.02	ok			Agility:7
	Agility +5	9.3	ok			Agility:5
#G	Waist
	+6 Agility	11.16	ok			Agility:6
#G	Legs
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.88	ok			Agility:8
#G	Boots
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
	Agility +3	5.58	ok			Agility:3
	Agility +7	13.02	ok			Agility:7
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Blocking +2%		ok			
	Crusader		ok			
#G	Ranged
	Scope (+5 Damage)		ok			
]] },
  { key = "c2", name = "Fury", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.26, ["Agility"] = 1.86, ["Crit"] = 34.0, ["Hit"] = 19.5, ["Haste"] = 20.7, ["Armor Pen"] = 0.42, ["WSkill"] = 10.8 }, wsrc = "WarriorSim-TurtleWoW (Thrunk112, Turtle 1.18.1), Turtle pre-raid gear, dual wield, 4 x 50,000 runs, 5 Dec 2026 (per 1 attack power)", sheet = [[
#S	Head	1
19372		133.0	ok		bwl										
61291		120.5	ok		kara10										
47248		106.32	ok		bwl										
60365		98.36	pvp		pvp	p									
47240		93.84	ok		mc										
60562		90.6	ok		dungeon										
20263		88.78	ok		zg										
61047		86.92	ok		dungeon										
60291		85.3	ok		dungeon										
81131		81.98	ok		dungeon										
21999		74.68	ok		dungeon										
22411		70.64	ok		dungeon										
60437		64.86	ok		rare										
81124		63.38	ok		dungeon										
22091		58.48	ok		dungeon										
16731		50.64	ok		dungeon										
61003		49.44	ok		rep										
61590		40.8	ok		dungeon										
55530		40.68	ok		crafted										
11746		40.68	ok		dungeon										
16727		40.54	ok		dungeon										
16963		38.42	ok		ony										
18718		36.16	ok		dungeon										
20551		34.0	ok		crafted										
16866		33.9	ok		mc										
82953		33.9	ok		dungeon										
22223		33.9	ok		dungeon										
12620		27.12	ok		dungeon										
#R
#S	Neck	1
18404		75.82	ok		ony										
19377		75.3	ok		bwl										
19856		74.0	ok		zg										
22659		64.0	ok		rep										
19491		57.94	ok		rep										
60997		54.7	ok		dungeon										
22340		47.4	ok		dungeon										
18205		46.6	ok		ony										
61029		46.6	ok		dungeon										
56072		41.4	ok		crafted										
17782		38.68	ok		mc										
60348		37.58	ok		dungeon										
61012		32.96	ok		rep										
11933		32.0	ok		dungeon										
12059		30.04	ok		dungeon										
17044		30.0	ok		dungeon										
19534		29.76	pvp		pvp	p									
19538		29.76	pvp	A	pvp	p									
18381		27.9	ok		dungeon										
60460		27.12	ok		dungeon										
19383		26.04	ok		bwl										
17111		24.18	ok		world										
13177		24.18	ok		dungeon										
81374		24.18	ok		rare										
33143		20.6	ok		rep										
17065		20.34	ok		mc										
20695		20.0	ok		rare										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
11755		13.56	ok		dungeon										
#R
#S	Shoulders	1
19394		90.64	ok		bwl										
61649		88.86	ok		rep										
47249		87.72	ok		bwl										
20057		83.2	ok	A	pvp										
20212		83.2	ok	H	pvp										
22001		73.06	ok		dungeon										
47241		72.0	ok		mc										
22093		67.08	ok		dungeon										
60364		66.1	pvp		pvp	p									
60567		59.52	ok		dungeon										
19878		56.62	ok		zg										
60292		54.5	ok		dungeon										
61038		43.46	ok		dungeon										
16733		41.6	ok		dungeon										
55531		36.16	ok		crafted										
16868		33.9	ok		mc										
18493		33.9	ok		dungeon										
13405		31.64	ok		dungeon										
60433		31.1	ok		dungeon										
16961		29.38	ok		bwl										
16729		27.78	ok		dungeon										
58255		27.12	ok		rep										
12557		26.58	ok		dungeon										
13166		20.0	ok		dungeon										
20683		19.5	ok		rep										
19695		19.5	ok		rep										
18384		13.56	ok		dungeon										
#R
#S	Cloak	1
20691		71.2	ok		rep										
61249		69.22	ok		kara10										
17102		69.06	ok		mc										
19436		65.92	ok		bwl										
61010		61.9	ok		rep										
18541		59.5	ok		world										
58258		53.76	ok		rep										
20068		50.74	ok	H	pvp										
20073		50.74	ok	A	pvp										
19398		50.0	ok		bwl										
13340		47.9	ok		dungeon										
20219		47.56	ok		dungeon										
21187		47.4	ok		rep										
55040		46.74	ok		rep										
19907		43.68	ok		zg										
23127		41.2	ok		dungeon										
22337		38.42	ok		dungeon										
80506		37.08	ok		rep										
80606		37.08	ok		rep										
18204		34.0	ok		world										
22269		31.62	ok		dungeon										
18511		31.62	ok		dungeon										
13397		30.7	ok		dungeon										
18328		29.38	ok		dungeon										
22712		28.0	ok		zg										
12552		27.9	ok		dungeon										
13122		27.9	ok		rare										
18689		27.12	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
17107		20.34	ok		mc										
60804		18.6	ok		dungeon										
18734		18.08	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
11930		13.02	ok		dungeon										
81373		13.02	ok		rare										
#R
#S	Chest	1
47250		129.02	ok		bwl										
80507		93.28	ok		rep										
80607		93.28	ok		rep										
22089		92.48	ok		dungeon										
47242		91.82	ok		mc										
21997		91.14	ok		dungeon										
60363		86.12	pvp		pvp	p									
60290		81.28	ok		dungeon										
19822		79.88	ok		zg										
83441		73.28	ok		dungeon										
61037		54.76	ok		dungeon										
16730		52.5	ok		dungeon										
60426		45.72	ok		dungeon										
11678		45.32	ok		dungeon										
16865		45.2	ok		mc										
13394		42.94	ok		dungeon										
16966		38.42	ok		bwl										
55532		38.0	ok		crafted										
18503		36.16	ok		dungeon										
16726		29.38	ok		dungeon										
22669		27.12	ok		crafted										
12618		27.12	ok		dungeon										
13168		27.12	ok		dungeon										
19693		19.5	ok		rep										
#R
#S	Wrists	1
33080		76.94	ok		bwl										
47251		74.96	ok		bwl										
19578		63.4	pvp		pvp	p									
21184		61.54	ok		rep										
61366		61.38	ok		crafted										
47243		58.48	ok		mc										
19824		53.56	ok		zg										
12936		53.5	ok		dungeon										
19580		51.44	pvp		pvp	p									
55500		47.82	ok		world										
13400		47.56	ok		dungeon										
21996		41.2	ok		dungeon										
18533		38.42	ok		dungeon										
22088		37.08	ok		dungeon										
22205		35.62	ok		dungeon										
60362		34.34	pvp		pvp	p									
83459		33.9	ok		dungeon										
16959		29.38	ok		bwl										
60429		27.12	ok		dungeon										
18754		27.12	ok		dungeon										
16861		24.86	ok		mc										
16722		23.26	ok		dungeon										
16735		21.4	ok		dungeon										
22671		13.56	ok		crafted										
13951		13.02	ok		dungeon										
#R
#S	Gloves	1
47252		98.7	ok		bwl										
22714		96.44	ok		zg										
47244		82.5	ok		mc										
58223		79.2	ok		rep										
21998		79.2	ok		dungeon										
60791		73.88	ok		dungeon										
60359		72.34	pvp		pvp	p									
16863		69.22	ok		mc										
58210		64.06	ok		mc										
22090		58.86	ok		dungeon										
13162		54.34	ok		dungeon										
80510		52.5	ok		rep										
80610		52.5	ok		rep										
18722		49.72	ok		dungeon										
60287		45.2	ok		dungeon										
11745		45.2	ok		dungeon										
16737		44.0	ok		dungeon										
16964		38.42	ok		bwl										
19894		38.42	ok		zg										
60432		37.48	ok		dungeon										
12639		34.0	ok		crafted										
14525		33.9	ok		dungeon										
16724		31.64	ok		dungeon										
19057		27.12	ok		rep										
19164		22.32	ok		dungeon										
22670		20.34	ok		crafted										
13072		20.34	ok		rare										
18326		18.08	ok		dungeon										
#R
#S	Waist	1
19137		123.56	ok		mc										
19392		95.66	ok		bwl										
47253		92.76	ok		bwl										
19823		90.5	ok		zg										
80509		84.24	ok		rep										
80609		84.24	ok		rep										
61648		82.08	ok		rep										
47245		76.0	ok		mc										
21994		75.72	ok		dungeon										
20041		72.42	ok	A	pvp										
20204		72.42	ok	H	pvp										
22086		58.86	ok		dungeon										
60358		58.1	pvp		pvp	p									
18547		57.68	ok		world										
81376		56.32	ok		rare										
19087		53.7	ok	H	rep										
19091		53.7	ok	A	rep										
13142		53.4	ok		dungeon										
16864		47.46	ok		mc										
16960		45.2	ok		bwl										
16736		44.66	ok		dungeon										
13502		43.46	ok		dungeon										
33125		41.82	ok		rep										
60730		40.4	ok		rep										
13384		39.34	ok		dungeon										
18529		38.42	ok		dungeon										
13077		37.08	ok		rare										
50188		28.84	ok		dungeon										
61062		27.12	ok		dungeon										
19051		27.12	ok		rep										
16723		22.6	ok		dungeon										
50428		20.34	ok		dungeon										
#R
#S	Legs	1
19402		143.24	ok		bwl										
61365		132.06	ok		crafted										
22651		123.56	pvp	H	pvp	p									
22672		123.56	pvp	A	pvp	p									
47254		115.04	ok		bwl										
60289		111.62	ok		dungeon										
22000		110.96	ok		dungeon										
80511		94.34	ok		rep										
80611		94.34	ok		rep										
83466		92.24	ok		dungeon										
22092		88.76	ok		dungeon										
58228		86.22	ok		rep										
47246		86.0	ok		mc										
18380		84.64	ok		dungeon										
14554		82.4	ok		rare										
19855		81.36	ok		zg										
60360		80.86	pvp		pvp	p									
16732		72.44	ok		dungeon										
11802		63.28	ok		dungeon										
13075		61.8	ok		rare										
16728		60.08	ok		dungeon										
16867		54.24	ok		mc										
55058		53.96	ok		rep										
60434		48.38	ok		dungeon										
12619		45.2	ok		dungeon										
16962		42.94	ok		mc										
18861		40.68	ok		mc										
61591		40.4	ok		dungeon										
19694		39.0	ok		rep										
20671		34.0	ok		rep										
12935		29.38	ok		dungeon										
13498		27.12	ok		dungeon										
#R
#S	Boots	1
58215		118.06	ok		mc										
19387		101.9	ok		bwl										
47255		93.3	ok		bwl										
61367		75.98	ok		crafted										
80508		70.04	ok		rep										
80608		70.04	ok		rep										
47247		64.7	ok		mc										
21995		64.7	ok		dungeon										
20048		57.68	ok	A	pvp										
20208		57.68	ok	H	pvp										
12555		55.82	ok		dungeon										
61246		55.7	ok		kara10										
13070		48.38	ok		rare										
22087		45.72	ok		dungeon										
58220		45.2	ok		rep										
61036		43.86	ok		dungeon										
18692		41.6	ok		dungeon										
13259		41.2	ok		dungeon										
60361		36.08	pvp		pvp	p									
22270		34.16	ok		dungeon										
16862		33.9	ok		mc										
60288		33.9	ok		dungeon										
60435		33.76	ok		dungeon										
16965		29.38	ok		bwl										
16734		25.52	ok		dungeon										
13381		22.6	ok		dungeon										
16725		18.08	ok		dungeon										
19913		14.88	ok		zg										
61007		14.88	ok		rep										
81362		6.78	ok		rare										
#R
#S	Rings	2
18821		75.3	ok		mc										
19432		74.82	ok		bwl										
19325		69.5	ok		rep										
17063		68.76	ok		mc										
19384		67.5	ok		bwl										
21182		67.06	ok		rep										
56094		55.92	ok		dungeon										
19898		54.0	ok		zg										
80760		51.4	ok		dungeon										
13098		50.0	ok		dungeon										
61545		49.5	ok		rare										
19510		49.44	pvp	H	pvp	p									
19514		49.44	pvp		pvp	p									
60006		48.0	pvp		pvp	p									
56065		47.82	ok		crafted										
60739		47.72	ok		dungeon										
12548		47.56	ok		dungeon										
18500		47.4	ok		dungeon										
19925		45.54	ok		zg										
81367		45.2	ok		rare										
55259		42.26	ok		dungeon										
60561		40.68	ok		dungeon										
60366		40.34	pvp		pvp	p									
22722		40.0	ok		zg										
61533		40.0	ok		rare										
61262		38.94	ok		kara10										
20721		38.14	ok		rare										
22255		38.14	ok		dungeon										
2246		35.62	ok		rare										
19873		35.22	ok		zg										
41062		34.2	ok		rare										
60499		33.48	ok		dungeon										
18522		31.64	ok		dungeon										
60793		31.1	ok		dungeon										
18701		27.9	ok		dungeon										
60465		27.12	ok		dungeon										
19376		26.04	ok		bwl										
56062		24.72	ok		bwl										
60334		23.66	ok		dungeon										
33123		22.6	ok		rep										
61034		22.32	ok		dungeon										
55263		22.32	ok		crafted										
18399		22.06	ok		rep										
60547		21.0	ok		dungeon										
21189		19.5	ok		rep										
83268		19.5	ok		rare										
13373		19.14	ok		dungeon										
22331		15.82	ok		dungeon										
12544		9.04	ok		dungeon										
50189		5.58	ok		dungeon										
#R
#S	Trinkets	2
19406		95.0	ok		bwl										
13965		68.0	ok		dungeon										
60501		62.1	ok		dungeon										
55364		47.0	ok		crafted										
61299		41.4	ok		kara10										
18537		34.0	ok		dungeon										
61263		21.0	ok		kara10										
55363		20.7	ok		crafted										
60559		20.7	ok		dungeon										
11815		20.0	ok		dungeon										
60570		9.3	ok		dungeon										
#R
#S	2H Weapon	1
18822		181.32	ok		mc										
19358		129.02	ok		bwl										
19353		124.82	ok		bwl										
19357		122.38	ok		bwl										
18538		117.72	ok		dungeon										
19167		113.1	ok		dungeon										
83440		113.1	ok		dungeon										
61532		112.16	ok		rare										
2801		111.18	ok		rare										
19323		110.94	ok		rep										
81369		106.42	ok		rare										
20696		104.16	ok		rare										
84603		103.2	ok		rep										
18420		101.8	ok		dungeon										
18520		94.0	ok		dungeon										
18324		92.76	ok		dungeon										
19944		92.66	ok		zg										
50429		91.5	ok		dungeon										
18725		90.0	ok		dungeon										
20660		87.86	ok		rep										
33150		87.66	ok		ony										
11921		87.5	ok		dungeon										
61595		87.4	ok		dungeon										
19364		86.0	ok		bwl										
80531		84.0	ok		rep										
80534		84.0	ok		rep										
80537		84.0	ok		rep										
80538		84.0	ok		rep										
80547		84.0	ok		rep										
80631		84.0	ok		rep										
80634		84.0	ok		rep										
80637		84.0	ok		rep										
80638		84.0	ok		rep										
13056		80.4	ok		rare										
19900		78.0	ok		zg										
83461		76.0	ok		dungeon										
55495		75.0	ok		world										
18542		73.36	ok		world										
19854		72.0	ok		zg										
11931		70.0	ok		dungeon										
60498		69.12	ok		dungeon										
12782		67.8	ok		dungeon										
13003		67.78	ok		rare										
61016		66.0	ok		dungeon										
13167		65.54	ok		dungeon										
13372		65.54	ok		dungeon										
22314		65.1	ok		dungeon										
55037		63.62	ok		rep										
12784		62.0	ok		dungeon										
11816		61.02	ok		dungeon										
61277		56.5	ok		kara10										
20669		54.0	ok		rep										
13163		53.96	ok		dungeon										
19354		49.72	ok		bwl										
55504		48.88	ok		world										
61044		46.62	ok		dungeon										
61030		41.2	ok		dungeon										
19334		40.92	ok		bwl										
83262		40.68	ok		rare										
19946		39.0	ok		zg										
12776		39.0	ok		dungeon										
17104		36.0	ok		mc										
17076		34.0	ok		mc										
60413		34.0	ok		dungeon										
12796		33.9	ok		dungeon										
61534		33.48	ok		rare										
13047		31.64	ok		rare										
11803		31.64	ok		dungeon										
18759		26.0	ok		dungeon										
60293		22.6	ok		dungeon										
22208		22.6	ok		dungeon										
17073		22.0	ok		mc										
60808		21.0	ok		dungeon										
60383		16.74	ok		rare										
40080		11.3	ok		dungeon										
33140		11.16	ok		rep										
#R
#S	1H Weapon	1
19362		85.86	ok		bwl										
19346		78.18	ok		bwl										
19335		74.34	ok		bwl										
33157		72.6	ok		ony										
18832		71.08	ok		mc										
19365		63.38	ok		bwl										
19859		62.0	ok		zg										
19865		62.0	ok		zg										
19363		60.18	ok		bwl										
61453		59.94	ok		kara10										
19352		57.68	ok		bwl										
18805		56.0	ok		mc										
61452		54.7	ok		kara10										
58257		54.46	ok		rep										
19351		54.0	ok		bwl										
22384		53.5	ok		crafted										
55041		49.82	ok		rep										
2244		49.82	ok		rare										
84600		46.62	ok		rep										
61001		43.92	ok		rep										
18498		43.7	ok		dungeon										
81003		43.2	ok		zg										
83564		43.2	ok		rep										
55494		43.04	ok		world										
12783		43.04	ok		dungeon										
12940		43.04	ok		dungeon										
83445		41.86	ok		dungeon										
17015		41.4	ok		dungeon										
13036		40.78	ok		rare										
17016		37.62	ok		dungeon										
15806		37.08	ok		dungeon										
58216		36.16	ok		rep										
60410		34.62	ok		dungeon										
19896		34.0	ok		zg										
81260		34.0	ok		mc										
83269		34.0	ok		rare										
22322		34.0	ok		dungeon										
12774		34.0	ok		crafted										
19103		33.9	ok		rep										
19104		33.9	ok		rep										
22317		33.62	ok		dungeon										
10837		33.06	ok		dungeon										
80528		32.96	ok		rep										
80530		32.96	ok		rep										
80533		32.96	ok		rep										
80536		32.96	ok		rep										
80628		32.96	ok		rep										
80630		32.96	ok		rep										
80633		32.96	ok		rep										
80636		32.96	ok		rep										
60536		32.7	ok		dungeon										
60543		32.4	ok		dungeon										
19550		31.64	pvp	H	pvp	p									
19554		31.64	pvp		pvp	p									
13368		30.0	ok		dungeon										
11702		29.24	ok		dungeon										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
83446		26.84	ok		dungeon										
19542		26.04	pvp		pvp	p									
19546		26.04	pvp	A	pvp	p									
60565		24.86	ok		dungeon										
18737		24.18	ok		dungeon										
20657		24.0	ok		rep										
60416		22.6	ok		dungeon										
13006		22.6	ok		rare										
19908		21.6	ok		zg										
19921		21.6	ok		zg										
13015		20.34	ok		rare										
13204		20.34	ok		dungeon										
61063		20.0	ok		dungeon										
19099		18.6	ok		rep										
19100		18.6	ok		rep										
5267		18.6	ok		rare										
24222		18.0	ok		rare										
81372		16.74	ok		rare										
61541		16.0	ok		rare										
19968		15.82	ok		zg										
18376		15.82	ok		dungeon										
18683		15.82	ok		dungeon										
13182		15.82	ok		dungeon										
61278		13.02	ok		kara10										
61046		13.02	ok		dungeon										
19901		12.0	ok		zg										
18671		11.3	ok		rep										
11805		11.3	ok		dungeon										
60806		10.5	ok		dungeon										
22404		10.0	ok		dungeon										
18310		9.3	ok		dungeon										
18044		9.3	ok		dungeon										
18203		7.44	ok		mc										
18348		0.0	ok		ony										
#R
#S	Off-hand	1
18392		64.8	ok		dungeon										
55133		64.0	ok		dungeon										
60431		63.86	ok		dungeon										
19866		40.0	ok		zg										
13385		32.96	ok		dungeon										
58207		29.76	ok		mc										
55244		21.66	ok		crafted										
61571		11.16	ok		dungeon										
18202		7.44	ok		world										
#R
#S	Ranged	1
33156		54.34	ok		ony										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
13173		28.84	ok		dungeon										
18323		25.08	ok		dungeon										
19350		24.0	ok		bwl										
83452		22.32	ok		dungeon										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
58239		20.7	ok		mc										
20038		20.46	ok		zg										
18680		20.46	ok		dungeon										
22318		20.0	ok		dungeon										
19993		18.6	ok		zg										
13023		18.6	ok		rare										
33078		18.08	ok		bwl										
13022		14.88	ok		rare										
20663		11.16	ok		rep										
19558		9.3	pvp	H	pvp	p									
19562		9.3	pvp		pvp	p									
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
	Agility +8	14.88	ok			Agility:8
#G	Neck/Ring
	All Stats +3	12.36	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Strength	13.56	ok			Strength:6
	+6 Agility	11.16	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.58	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	12.36	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Agility +7	13.02	ok			Agility:7
	Strength +9	20.34	ok			Strength:9
	Strength +7	15.82	ok			Strength:7
	Strength +5	11.3	ok			Strength:5
#G	Gloves
	Agility +7	13.02	ok			Agility:7
	Agility +5	9.3	ok			Agility:5
#G	Waist
	+6 Agility	11.16	ok			Agility:6
#G	Legs
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.88	ok			Agility:8
#G	Boots
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
	Agility +3	5.58	ok			Agility:3
	Agility +7	13.02	ok			Agility:7
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Blocking +2%		ok			
	Crusader		ok			
#G	Ranged
	Scope (+5 Damage)		ok			
]] },
  { key = "c3", name = "Protection", host = "bear", w = { ["AP"] = 1, ["Strength"] = 2.2, ["Agility"] = 1.86, ["Stamina"] = 2.2, ["Armor"] = 0.1, ["Defense"] = 1.0, ["Dodge"] = 15, ["Parry"] = 15, ["Block"] = 8, ["BlockValue"] = 0.5, ["Crit"] = 25.8, ["Hit"] = 19.5, ["Haste"] = 20.7 }, wsrc = "Tank estimate: Khoni's tank stat order, 1 Str = 2.2 AP, Fury sim for damage stats (estimated, pinned for review)", sheet = [[
#S	Head	1
19372		260.82	ok		bwl										
60365		237.0	pvp		pvp	p									
47248		216.4	ok		bwl										
61291		213.9	ok		kara10										
16963		206.0	ok		ony										
16866		192.8	ok		mc										
21999		191.4	ok		dungeon										
61047		189.8	ok		dungeon										
47240		188.04	ok		mc										
20263		170.96	ok		zg										
22411		167.2	ok		dungeon										
61003		167.02	ok		rep										
55530		166.0	ok		crafted										
60437		156.0	ok		rare										
81131		155.7	ok		dungeon										
61590		154.46	ok		dungeon										
82953		154.2	ok		dungeon										
16731		152.94	ok		dungeon										
22091		150.52	ok		dungeon										
12620		143.0	ok		dungeon										
60291		137.2	ok		dungeon										
81124		137.1	ok		dungeon										
16727		136.36	ok		dungeon										
11746		133.9	ok		dungeon										
18718		128.8	ok		dungeon										
60562		122.0	ok		dungeon										
19148		119.8	ok		rep										
18313		116.7	ok		dungeon										
22223		110.7	ok		dungeon										
20551		107.8	ok		crafted										
12952		103.9	ok		dungeon										
#R
#S	Neck	1
18404		87.42	ok		ony										
19383		85.84	ok		bwl										
22659		82.2	ok		rep										
19491		79.34	ok		rep										
18205		78.2	ok		ony										
19377		75.3	ok		bwl										
17065		71.4	ok		mc										
19856		65.8	ok		zg										
83458		60.0	ok		dungeon										
61012		58.08	ok		rep										
60348		56.3	ok		dungeon										
19534		56.16	pvp		pvp	p									
19538		56.16	pvp	A	pvp	p									
17782		55.5	ok		mc										
17111		54.98	ok		world										
12059		53.64	ok		dungeon										
81263		53.2	ok		mc										
20695		53.0	ok		rare										
17044		52.0	ok		dungeon										
19095		51.0	ok	H	rep										
19097		51.0	ok	A	rep										
22340		47.4	ok		dungeon										
11933		47.4	ok		dungeon										
60997		46.5	ok		dungeon										
61029		46.0	ok		dungeon										
11755		43.6	ok		dungeon										
19871		41.6	ok		zg										
56072		41.4	ok		crafted										
13177		39.18	ok		dungeon										
60569		36.7	ok		dungeon										
18381		34.9	ok		dungeon										
33143		31.3	ok		rep										
56063		26.4	ok		crafted										
60460		26.4	ok		dungeon										
13091		25.4	ok		rare										
81374		24.18	ok		rare										
16309		22.0	ok		dungeon										
18340		19.8	ok		dungeon										
13212		15.4	ok		dungeon										
#R
#S	Shoulders	1
19394		205.92	ok		bwl										
20057		186.08	ok	A	pvp										
20212		186.08	ok	H	pvp										
60364		185.7	pvp		pvp	p									
47249		177.56	ok		bwl										
16961		172.7	ok		bwl										
22001		163.18	ok		dungeon										
16868		158.6	ok		mc										
47241		155.2	ok		mc										
19878		149.06	ok		zg										
22093		141.86	ok		dungeon										
55531		139.6	ok		crafted										
61649		137.6	ok		rep										
60433		134.22	ok		dungeon										
16733		125.34	ok		dungeon										
61038		124.9	ok		dungeon										
19695		123.0	ok		rep										
58255		119.7	ok		rep										
12557		116.72	ok		dungeon										
13166		113.2	ok		dungeon										
18493		112.4	ok		dungeon										
60567		112.12	ok		dungeon										
13405		109.4	ok		dungeon										
60292		107.4	ok		dungeon										
16729		107.24	ok		dungeon										
18384		106.1	ok		dungeon										
13955		75.8	ok		dungeon										
20683		72.5	ok		rep										
#R
#S	Cloak	1
20691		106.7	ok		rep										
17102		101.26	ok		mc										
18541		91.3	ok		world										
19398		86.6	ok		bwl										
20068		84.84	ok	H	pvp										
20073		84.84	ok	A	pvp										
17107		84.8	ok		mc										
61010		83.9	ok		rep										
55040		82.94	ok		rep										
19436		79.16	ok		bwl										
58258		78.26	ok		rep										
19386		75.5	ok		bwl										
18204		74.9	ok		world										
61249		73.0	ok		kara10										
22712		72.4	ok		zg										
19907		70.48	ok		zg										
23127		69.3	ok		dungeon										
13397		65.38	ok		dungeon										
18689		62.0	ok		dungeon										
80506		60.84	ok		rep										
80606		60.84	ok		rep										
22337		57.3	ok		dungeon										
18511		54.02	ok		dungeon										
13203		53.3	ok		dungeon										
11930		52.52	ok		dungeon										
19083		52.5	ok	H	rep										
19084		52.5	ok	A	rep										
13340		52.4	ok		dungeon										
21187		51.8	ok		rep										
22269		51.52	ok		dungeon										
19888		51.0	ok		zg										
18734		48.4	ok		dungeon										
18328		48.2	ok		dungeon										
22658		45.7	ok		crafted										
18495		44.5	ok		dungeon										
20219		43.2	ok		dungeon										
81122		42.3	ok		dungeon										
55534		38.4	ok		crafted										
80759		38.4	ok		dungeon										
12552		38.4	ok		dungeon										
61261		37.8	ok		kara10										
81373		34.72	ok		rare										
60804		33.6	ok		dungeon										
12551		32.2	ok		dungeon										
13122		31.8	ok		rare										
18413		26.4	ok		dungeon										
61018		24.6	ok		dungeon										
15138		19.7	ok		ony										
14134		19.3	ok		crafted										
22660		18.1	ok		rep										
3475		5.0	ok		rare										
18382		4.4	ok		dungeon										
12905		4.3	ok		dungeon										
#R
#S	Chest	1
47250		238.5	ok		bwl										
60363		237.7	pvp		pvp	p									
16966		222.1	ok		bwl										
19822		218.1	ok		zg										
21997		215.48	ok		dungeon										
16865		211.5	ok		mc										
47242		204.4	ok		mc										
61037		190.8	ok		dungeon										
22089		189.12	ok		dungeon										
80507		181.3	ok		rep										
80607		181.3	ok		rep										
22669		177.1	ok		crafted										
83441		176.4	ok		dungeon										
60426		173.2	ok		dungeon										
55532		172.1	ok		crafted										
16730		170.1	ok		dungeon										
19693		163.5	ok		rep										
12618		158.3	ok		dungeon										
18503		158.1	ok		dungeon										
13394		153.5	ok		dungeon										
11678		150.76	ok		dungeon										
60290		145.1	ok		dungeon										
16726		140.5	ok		dungeon										
13168		122.1	ok		dungeon										
22762		112.6	ok		rep										
20550		111.5	ok		crafted										
11604		108.1	ok		dungeon										
12628		86.1	ok		dungeon										
#R
#S	Wrists	1
19578		125.96	pvp		pvp	p									
16959		125.5	ok		bwl										
61366		118.5	ok		crafted										
19824		111.78	ok		zg										
47251		111.26	ok		bwl										
55500		110.7	ok		world										
47243		110.12	ok		mc										
21184		108.9	ok		rep										
16861		107.6	ok		mc										
33080		105.1	ok		bwl										
21996		104.3	ok		dungeon										
60362		99.5	pvp		pvp	p									
19580		97.72	pvp		pvp	p									
83459		89.1	ok		dungeon										
22088		88.44	ok		dungeon										
22671		86.1	ok		crafted										
18754		84.1	ok		dungeon										
22205		83.12	ok		dungeon										
60429		82.5	ok		dungeon										
18533		81.5	ok		dungeon										
13400		81.4	ok		dungeon										
13951		78.72	ok		dungeon										
16735		77.88	ok		dungeon										
12936		74.0	ok		dungeon										
16722		70.94	ok		dungeon										
17014		60.7	ok		dungeon										
80851		58.3	ok		rep										
20687		30.9	ok		rep										
11767		26.1	ok		dungeon										
#R
#S	Gloves	1
47252		178.0	ok		bwl										
16863		157.1	ok		mc										
16964		156.9	ok		bwl										
47244		156.82	ok		mc										
58210		150.1	ok		mc										
21998		143.3	ok		dungeon										
58223		143.1	ok		rep										
60359		135.8	pvp		pvp	p									
19894		134.2	ok		zg										
22714		131.2	ok		zg										
60432		124.28	ok		dungeon										
22670		120.6	ok		crafted										
13162		118.4	ok		dungeon										
22090		116.9	ok		dungeon										
80510		116.6	ok		rep										
80610		116.6	ok		rep										
12639		115.7	ok		crafted										
19057		113.9	ok		rep										
14525		111.2	ok		dungeon										
19164		107.02	ok		dungeon										
16737		103.58	ok		dungeon										
11745		100.5	ok		dungeon										
60287		100.0	ok		dungeon										
13072		99.8	ok		rare										
60791		96.5	ok		dungeon										
18383		91.6	ok		dungeon										
16724		89.2	ok		dungeon										
18722		88.8	ok		dungeon										
22763		77.4	ok		rep										
20549		74.6	ok		crafted										
12631		59.9	ok		crafted										
18326		56.2	ok		dungeon										
#R
#S	Waist	1
19137		187.1	ok		mc										
19392		180.66	ok		bwl										
16960		167.2	ok		bwl										
47253		162.0	ok		bwl										
21994		146.72	ok		dungeon										
19823		141.9	ok		zg										
80509		141.8	ok		rep										
80609		141.8	ok		rep										
16864		141.3	ok		mc										
18547		140.84	ok		world										
47245		138.6	ok		mc										
60358		137.4	pvp		pvp	p									
20041		131.0	ok	A	pvp										
20204		131.0	ok	H	pvp										
60730		126.92	ok		rep										
13142		124.6	ok		dungeon										
50188		118.22	ok		dungeon										
13502		116.7	ok		dungeon										
81376		115.72	ok		rare										
61648		115.1	ok		rep										
22086		114.9	ok		dungeon										
33125		110.62	ok		rep										
50428		110.0	ok		dungeon										
19087		105.52	ok	H	rep										
19091		105.52	ok	A	rep										
19051		100.9	ok		rep										
61062		100.8	ok		dungeon										
16736		95.52	ok		dungeon										
18529		95.2	ok		dungeon										
13384		94.84	ok		dungeon										
13077		92.14	ok		rare										
22197		88.1	ok		rep										
16723		75.9	ok		dungeon										
11703		74.8	ok		dungeon										
22764		70.2	ok		rep										
#R
#S	Legs	1
19402		255.64	ok		bwl										
22651		249.8	pvp	H	pvp	p									
22672		249.8	pvp	A	pvp	p									
47254		233.94	ok		bwl										
16962		217.1	ok		mc										
61365		215.0	ok		crafted										
19855		202.8	ok		zg										
22000		201.26	ok		dungeon										
60360		195.6	pvp		pvp	p									
16867		193.1	ok		mc										
47246		191.7	ok		mc										
14554		186.9	ok		rare										
80511		186.28	ok		rep										
80611		186.28	ok		rep										
18861		179.4	ok		mc										
58228		177.84	ok		rep										
22092		176.8	ok		dungeon										
18380		176.14	ok		dungeon										
61591		170.82	ok		dungeon										
55058		170.62	ok		rep										
60434		167.34	ok		dungeon										
16732		159.76	ok		dungeon										
19694		159.6	ok		rep										
60289		159.6	ok		dungeon										
12619		155.7	ok		dungeon										
13075		153.6	ok		rare										
13498		153.0	ok		dungeon										
12935		149.1	ok		dungeon										
83466		148.88	ok		dungeon										
16728		145.38	ok		dungeon										
55533		141.6	ok		crafted										
11802		141.1	ok		dungeon										
18690		139.6	ok		dungeon										
17013		130.4	ok		dungeon										
22328		120.9	ok		dungeon										
61058		117.7	ok		dungeon										
11927		89.2	ok		dungeon										
20671		82.4	ok		rep										
#R
#S	Boots	1
19387		202.1	ok		bwl										
47255		175.64	ok		bwl										
16965		167.5	ok		bwl										
21995		154.5	ok		dungeon										
61367		149.02	ok		crafted										
60361		147.2	pvp		pvp	p									
16862		146.7	ok		mc										
47247		145.8	ok		mc										
61007		142.68	ok		rep										
20048		140.94	ok	A	pvp										
20208		140.94	ok	H	pvp										
61246		139.5	ok		kara10										
61036		139.34	ok		dungeon										
80508		137.82	ok		rep										
80608		137.82	ok		rep										
58215		128.7	ok		mc										
60435		127.36	ok		dungeon										
19913		123.48	ok		zg										
13259		121.8	ok		dungeon										
22087		120.6	ok		dungeon										
13070		120.04	ok		rare										
12555		112.28	ok		dungeon										
13381		112.0	ok		dungeon										
16734		111.44	ok		dungeon										
18521		107.6	ok		dungeon										
18692		107.54	ok		dungeon										
60288		103.0	ok		dungeon										
81362		102.4	ok		rare										
16725		99.6	ok		dungeon										
22270		95.2	ok		dungeon										
58220		93.2	ok		rep										
14537		92.9	ok		dungeon										
11787		82.7	ok		dungeon										
20039		66.4	ok		dungeon										
#R
#S	Rings	2
19432		100.32	ok		bwl										
19384		98.3	ok		bwl										
17063		90.76	ok		mc										
19376		87.64	ok		bwl										
19325		85.5	ok		rep										
18821		84.4	ok		mc										
56062		75.36	ok		bwl										
56094		72.98	ok		dungeon										
60366		72.8	pvp		pvp	p									
2246		72.42	ok		rare										
19510		70.72	pvp	H	pvp	p									
19514		70.72	pvp		pvp	p									
22722		68.6	ok		zg										
20721		64.12	ok		rare										
60006		64.0	pvp		pvp	p									
19873		63.68	ok		zg										
19898		63.4	ok		zg										
19925		63.14	ok		zg										
61262		60.4	ok		kara10										
18879		60.0	ok		mc										
18522		59.4	ok		dungeon										
21182		58.5	ok		rep										
13098		57.2	ok		dungeon										
50189		56.18	ok		dungeon										
83264		55.3	ok		rare										
19912		55.2	ok		zg										
12548		54.4	ok		dungeon										
13373		53.98	ok		dungeon										
18813		53.7	ok		ony										
22255		53.12	ok		dungeon										
80760		50.8	ok		dungeon										
33123		50.2	ok		rep										
61545		49.5	ok		rare										
22331		48.8	ok		dungeon										
60695		48.3	ok		dungeon										
60793		48.22	ok		dungeon										
55359		47.8	ok		crafted										
18701		47.7	ok		dungeon										
18500		47.4	ok		dungeon										
55259		46.78	ok		dungeon										
22680		44.6	ok		rep										
60499		44.48	ok		dungeon										
81367		44.0	ok		rare										
61034		42.12	ok		dungeon										
61533		40.0	ok		rare										
60561		39.6	ok		dungeon										
60739		39.52	ok		dungeon										
12544		39.2	ok		dungeon										
21189		37.1	ok		rep										
60334		36.38	ok		dungeon										
56065		34.68	ok		crafted										
58209		33.0	ok		mc										
11669		32.0	ok		dungeon										
18399		30.62	ok		rep										
61051		28.6	ok		dungeon										
50192		26.4	ok		dungeon										
60465		26.4	ok		dungeon										
58227		26.0	ok		rep										
55263		22.32	ok		crafted										
58256		22.0	ok		rep										
18315		22.0	ok		dungeon										
41062		19.5	ok		rare										
83268		19.5	ok		rare										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		110.0	ok		bwl										
19431		65.0	ok		bwl										
60501		62.1	ok		dungeon										
61816		62.0	ok		kara10										
60559		59.1	ok		dungeon										
61299		56.4	ok		kara10										
13965		51.6	ok		dungeon										
18537		49.0	ok		dungeon										
55363		44.9	ok		crafted										
18406		37.0	ok		ony										
17082		35.2	ok		mc										
33081		33.0	ok		bwl										
13966		33.0	ok		dungeon										
18370		30.0	ok		dungeon										
17904		30.0	ok	A	rep										
17909		30.0	ok	H	rep										
58238		26.4	ok		mc										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
17902		15.0	ok	A	rep										
17903		15.0	ok	A	rep										
17907		15.0	ok	H	rep										
17908		15.0	ok	H	rep										
19024		15.0	ok		rep										
61059		14.5	ok		dungeon										
20071		13.2	ok	A	pvp										
20072		13.2	ok	H	pvp										
60570		9.3	ok		dungeon										
11810		7.0	ok		dungeon										
61263		0.0	ok		kara10										
#R
#S	2H Weapon	1
19357		168.92	ok		bwl										
33150		160.26	ok		ony										
19364		158.6	ok		bwl										
19358		152.8	ok		bwl										
18542		142.0	ok		world										
81369		141.4	ok		rare										
84603		137.5	ok		rep										
19167		135.8	ok		dungeon										
19854		133.6	ok		zg										
19354		133.4	ok		bwl										
2801		132.94	ok		rare										
19944		132.0	ok		zg										
12782		132.0	ok		dungeon										
19323		126.4	ok		rep										
55495		125.6	ok		world										
61595		113.5	ok		dungeon										
83440		102.8	ok		dungeon										
13003		102.02	ok		rare										
61044		101.7	ok		dungeon										
18538		100.0	ok		dungeon										
13056		95.4	ok		rare										
80531		93.4	ok		rep										
80534		93.4	ok		rep										
80537		93.4	ok		rep										
80538		93.4	ok		rep										
80547		93.4	ok		rep										
80631		93.4	ok		rep										
80634		93.4	ok		rep										
80637		93.4	ok		rep										
80638		93.4	ok		rep										
18822		92.4	ok		mc										
61016		92.4	ok		dungeon										
18759		92.0	ok		dungeon										
18420		91.8	ok		dungeon										
20669		91.4	ok		rep										
12784		90.6	ok		dungeon										
13167		90.2	ok		dungeon										
13372		90.2	ok		dungeon										
55037		90.02	ok		rep										
20696		86.8	ok		rare										
20660		86.12	ok		rep										
18520		85.8	ok		dungeon										
13163		85.72	ok		dungeon										
11816		83.6	ok		dungeon										
50429		83.3	ok		dungeon										
19946		83.0	ok		zg										
18324		83.0	ok		dungeon										
18725		81.8	ok		dungeon										
60498		80.88	ok		dungeon										
12776		80.4	ok		dungeon										
18502		77.8	ok		dungeon										
61277		77.0	ok		kara10										
13047		77.0	ok		rare										
11931		76.8	ok		dungeon										
19334		76.12	ok		bwl										
19353		74.8	ok		bwl										
83461		74.5	ok		dungeon										
11921		74.1	ok		dungeon										
61030		73.6	ok		dungeon										
19900		69.8	ok		zg										
61534		68.68	ok		rare										
60413		65.4	ok		dungeon										
22314		65.1	ok		dungeon										
17076		61.0	ok		mc										
18531		59.4	ok		dungeon										
83262		57.2	ok		rare										
61532		57.2	ok		rare										
11786		54.4	ok		dungeon										
22208		52.8	ok		dungeon										
55504		48.1	ok		world										
17104		36.0	ok		mc										
12796		33.0	ok		dungeon										
60383		32.14	ok		rare										
11803		30.8	ok		dungeon										
33140		26.56	ok		rep										
60808		26.4	ok		dungeon										
17073		22.0	ok		mc										
60293		22.0	ok		dungeon										
40080		11.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		88.78	ok		bwl										
19352		72.24	ok		bwl										
19365		69.8	ok		bwl										
18805		67.6	ok		mc										
55041		65.4	ok		rep										
17015		63.4	ok		dungeon										
18832		62.34	ok		mc										
58257		61.66	ok		rep										
19362		57.52	ok		bwl										
19896		54.4	ok		zg										
19859		53.8	ok		zg										
19865		53.8	ok		zg										
19346		52.78	ok		bwl										
19335		52.4	ok		bwl										
2244		52.2	ok		rare										
18376		51.6	ok		dungeon										
60416		47.6	ok		dungeon										
33157		46.6	ok		ony										
61452		46.5	ok		kara10										
19550		46.2	pvp	H	pvp	p									
19554		46.2	pvp		pvp	p									
84600		45.9	ok		rep										
55494		45.6	ok		world										
22384		45.3	ok		crafted										
19867		45.0	ok		zg										
61063		44.2	ok		dungeon										
81260		44.0	ok		mc										
13006		44.0	ok		rare										
19168		43.6	ok		dungeon										
80528		43.48	ok		rep										
80530		43.48	ok		rep										
80533		43.48	ok		rep										
80536		43.48	ok		rep										
80628		43.48	ok		rep										
80630		43.48	ok		rep										
80633		43.48	ok		rep										
80636		43.48	ok		rep										
61453		43.14	ok		kara10										
18683		41.8	ok		dungeon										
13182		41.8	ok		dungeon										
61046		41.62	ok		dungeon										
19542		41.44	pvp		pvp	p									
19546		41.44	pvp	A	pvp	p									
83445		41.44	ok		dungeon										
5267		40.6	ok		rare										
11702		39.76	ok		dungeon										
61001		37.72	ok		rep										
23132		36.8	ok		dungeon										
15806		36.54	ok		dungeon										
22404		36.4	ok		dungeon										
18044		35.7	ok		dungeon										
24222		35.6	ok		rare										
58216		35.2	ok		rep										
60565		35.2	ok		dungeon										
18737		35.18	ok		dungeon										
20657		35.0	ok		rep										
12783		34.6	ok		dungeon										
12940		34.6	ok		dungeon										
60410		34.38	ok		dungeon										
22317		33.32	ok		dungeon										
19103		33.0	ok		rep										
19104		33.0	ok		rep										
18498		33.0	ok		dungeon										
10837		32.7	ok		dungeon										
13036		32.4	ok		rare										
60536		31.98	ok		dungeon										
61295		31.7	ok		kara10										
80535		30.0	ok		rep										
80635		30.0	ok		rep										
13368		30.0	ok		dungeon										
13015		29.8	ok		rare										
60384		28.5	ok		rare										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
83446		26.72	ok		dungeon										
18348		26.4	ok		ony										
19968		26.4	ok		zg										
17016		26.4	ok		dungeon										
83269		25.8	ok		rare										
22322		25.8	ok		dungeon										
12774		25.8	ok		crafted										
11805		23.0	ok		dungeon										
19170		19.8	ok		dungeon										
13204		19.8	ok		dungeon										
19099		18.6	ok		rep										
19100		18.6	ok		rep										
81372		16.74	ok		rare										
61541		16.0	ok		rare										
19351		15.0	ok		bwl										
61278		13.02	ok		kara10										
19901		12.0	ok		zg										
18671		11.0	ok		rep										
18310		9.3	ok		dungeon										
18203		7.44	ok		mc										
81003		0.0	ok		zg										
83564		0.0	ok		rep										
19908		0.0	ok		zg										
19921		0.0	ok		zg										
60806		0.0	ok		dungeon										
60543		0.0	ok		dungeon										
#R
#S	Off-hand	1
19349		383.4	ok		bwl										
33155		379.1	ok		ony										
33135		351.98	ok		rep										
20688		344.8	ok		rep										
17066		326.4	ok		mc										
58242		323.5	ok		mc										
19862		319.0	ok		zg										
19321		315.3	ok		rep										
18168		301.0	ok		mc										
40003		298.86	ok		dungeon										
61276		294.9	ok		kara10										
58233		294.1	ok		rep										
83444		290.4	ok		dungeon										
18756		282.2	ok		dungeon										
80543		279.9	ok		rep										
80643		279.9	ok		rep										
23139		267.1	ok		dungeon										
18673		261.3	ok		rep										
18696		261.2	ok		dungeon										
12602		260.7	ok		dungeon										
18499		256.6	ok		dungeon										
10835		250.26	ok		dungeon										
13529		249.9	ok		dungeon										
1168		245.6	ok		rare										
13083		240.9	ok		rare										
11785		239.4	ok		dungeon										
13243		231.6	ok		dungeon										
13375		224.7	ok		dungeon										
60431		94.96	ok		dungeon										
13385		50.08	ok		dungeon										
55244		43.68	ok		crafted										
61055		33.2	ok		dungeon										
#R
#S	Ranged	1
33156		45.6	ok		ony										
19350		43.8	ok		bwl										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
20038		38.06	ok		zg										
58239		35.7	ok		mc										
19558		33.5	pvp	H	pvp	p									
19562		33.5	pvp		pvp	p									
80546		33.0	ok		rep										
80646		33.0	ok		rep										
22318		28.8	ok		dungeon										
13173		28.42	ok		dungeon										
19993		27.4	ok		zg										
13023		27.4	ok		rare										
18323		25.08	ok		dungeon										
13022		23.68	ok		rare										
83452		22.32	ok		dungeon										
12653		22.0	ok		dungeon										
18680		20.46	ok		dungeon										
20663		19.96	ok		rep										
33078		17.6	ok		bwl										
18729		6.6	ok		dungeon										
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Block Value +15	36.5	ok			Defense:7|Stamina:10|BlockValue:15
	Agility +8	14.88	ok			Agility:8
#G	Neck/Ring
	All Stats +3	18.78	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Strength	13.2	ok			Strength:6
	+6 Agility	11.16	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.58	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	18.78	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Agility +7	13.02	ok			Agility:7
	Strength +9	19.8	ok			Strength:9
	Strength +7	15.4	ok			Strength:7
	Strength +5	11.0	ok			Strength:5
#G	Gloves
	Agility +7	13.02	ok			Agility:7
	Agility +5	9.3	ok			Agility:5
#G	Waist
	+6 Agility	11.16	ok			Agility:6
#G	Legs
	Defense +7/Stamina +10/Block Value +15	36.5	ok			Defense:7|Stamina:10|BlockValue:15
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.88	ok			Agility:8
#G	Boots
	+15 Stamina	33.0	ok			Stamina:15
	Minor Speed Increase		ok			
	Agility +3	5.58	ok			Agility:3
	Agility +7	13.02	ok			Agility:7
#G	2H Weapon
	Crusader		ok			
#G	1H Weapon
	Crusader		ok			
#G	Off-hand
	Blocking +2%		ok			
	Crusader		ok			
#G	Ranged
	Scope (+5 Damage)		ok			
]] },
}, sets = [[
#X	c_armor_of_might	Armor of Might	T1		3,5,8	8	T	mc
#I	47240		Head	
#I	47242		Chest	
#I	47243		Wrist	
#I	47244		Hands	
#I	47245		Waist	
#I	47246		Legs	
#I	47247		Feet	
#X	c_armor_of_wrath	Armor of Wrath	T2		3,5,8	8	T	bwl
#I	47248		Head	
#I	47249		Shoulder	
#I	47252		Hands	
#I	47253		Waist	
#I	47254		Legs	
#I	47255		Feet	
#X	c_battlegear_of_heroism	Battlegear of Heroism	Dungeon		2,4,6,8	8	T	dungeon
#I	21996		Wrist	
#I	21997		Chest	
#I	21998		Hands	
#I	21999		Head	
#I	22000		Legs	
#I	22001		Shoulder	
#X	c_battlegear_of_might	Battlegear of Might	T1		3,5,8	8	T	mc
#I	16864		Waist	
#I	16865		Chest	
#I	16863		Hands	
#I	16866		Head	
#I	16867		Legs	
#I	16868		Shoulder	
#I	16862		Feet	
#X	c_battlegear_of_undead_slaying	Battlegear of Undead Slaying	Not out		3	3		soon
#I	23090		Wrist	
#I	23087		Chest	
#X	c_battlegear_of_unyielding_strength	Battlegear of Unyielding Strength	AQ20		2,3	3		aq20
#I	21394		Back	
#X	c_battlegear_of_valor	Battlegear of Valor	Dungeon		2,4,6,8	8	T	dungeon
#I	16734		Feet	
#I	16730		Chest	
#I	16737		Hands	
#I	16731		Head	
#I	16732		Legs	
#I	16733		Shoulder	
#X	c_battlegear_of_wrath	Battlegear of Wrath	T2		3,5,8	8	T	bwl
#I	16966		Chest	
#I	16964		Hands	
#I	16963		Head	
#I	16962		Legs	
#I	16961		Shoulder	
#I	16965		Feet	
#I	16960		Waist	
#X	c_bloody_gladiator_s_battlegear	Bloody Gladiator's Battlegear	PvP		2,4,6,8	8	T	pvp
#I	60365		Head	
#I	60364		Shoulder	
#I	60363		Chest	
#I	60362		Wrist	
#I	60361		Feet	
#I	60360		Legs	
#X	c_conqueror_s_battlegear	Conqueror's Battlegear	AQ40		3,5	5		aq40
#I	21331		Chest	
#I	21333		Feet	
#I	21332		Legs	
#I	21330		Shoulder	
#X	c_dreadnaught_s_battlegear	Dreadnaught's Battlegear	T3		2,4,6,8	9		naxx
#I	22423		Wrist	
#I	22421		Hands	
#I	22422		Waist	
#I	22418		Head	
#I	22419		Shoulder	
#I	22420		Feet	
#I	23059		Finger	
#X	c_dreadslayer_s_rampage	Dreadslayer's Rampage	Kara 40		2	2		kara40
#I	55113		Head	
#X	c_dreamsteel_armor	Dreamsteel Armor	Crafted		2,4	4	T	crafted
#I	61364		Shoulder	
#I	61365		Legs	
#I	61366		Wrist	
#I	61367		Feet	
#X	c_lightforge_armor	Lightforge Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	16723		Waist	
#I	16725		Feet	
#I	16726		Chest	
#I	16724		Hands	
#I	16728		Legs	
#I	16729		Shoulder	
#I	16727		Head	
#X	c_major_mojo_infusion	Major Mojo Infusion	ZG		2	2	T	zg
#I	19925		Finger	
#X	c_overlord_s_resolution	Overlord's Resolution	ZG		2	2	T	zg
#I	19912		Finger	
#X	c_rune_etched_armor	Rune-Etched Armor	Crafted		3,6	6	T	crafted
#I	60287		Hands	
#I	60288		Feet	
#I	60289		Legs	
#I	60290		Chest	
#I	60291		Head	
#I	60292		Shoulder	
#X	c_soulforge_armor	Soulforge Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	22087		Feet	
#I	22088		Wrist	
#I	22089		Chest	
#I	22090		Hands	
#I	22091		Head	
#I	22092		Legs	
#I	22093		Shoulder	
#X	c_spirit_of_eskhandar	Spirit of Eskhandar	World		4	4	T	world
#I	18204		Back	
#I	18205		Neck	
#X	c_the_defiler_s_resolution	The Defiler's Resolution	PvP		2,3	3	T	pvp
#I	20204		Waist	
#I	20208		Feet	
#X	c_the_highlander_s_resolution	The Highlander's Resolution	PvP		2,3	3	T	pvp
#I	20048		Feet	
#I	20057		Shoulder	
#X	c_vindicator_s_battlegear	Vindicator's Battlegear	ZG		2,3,5	5	T	zg
#I	19951		Trinket	
#I	19824		Wrist	
#I	19823		Waist	
#I	19822		Chest	
]], src = [[
1168	Rare spawn	World drop
2244	Rare spawn	World drop
2246	Rare spawn	World drop
2801	Rare spawn	World drop
3475	Rare spawn	World drop
5267	Rare spawn	Crafted
10835	Sunken Temple	Sunken Temple
10837	Sunken Temple	Sunken Temple
11604	Crafted	Crafted
11669	Blackrock Depths	Blackrock Depths
11678	Blackrock Depths	Blackrock Depths
11702	Blackrock Depths	Blackrock Depths
11703	Blackrock Depths	Blackrock Depths
11745	Blackrock Depths	Blackrock Depths
11746	Blackrock Depths	Blackrock Depths
11755	Blackrock Depths	Blackrock Depths
11767	Blackrock Depths	Blackrock Depths
11785	Blackrock Depths	Blackrock Depths
11786	Blackrock Depths	Blackrock Depths
11787	Blackrock Depths	Blackrock Depths
11802	Blackrock Depths	Blackrock Depths
11803	Blackrock Depths	Blackrock Depths
11805	Blackrock Depths	Blackrock Depths
11810	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11816	Blackrock Depths	Blackrock Depths
11921	Blackrock Depths	Blackrock Depths
11927	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11931	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
12059	Quest	Quest
12544	Quest	Quest
12548	Quest	Quest
12551	Blackrock Depths	Blackrock Depths
12552	Blackrock Depths	Blackrock Depths
12555	Blackrock Depths	Blackrock Depths
12557	Blackrock Depths	Blackrock Depths
12602	UBRS	Upper Blackrock Spire
12618	Crafted	Crafted
12619	Crafted	Crafted
12620	Crafted	Crafted
12628	Crafted	Crafted
12631	Crafted	Crafted
12639	Crafted	Crafted
12653	LBRS	Lower Blackrock Spire
12774	Crafted	Crafted
12776	Crafted	Crafted
12782	Crafted	Crafted
12783	Crafted	Crafted
12784	Crafted	Crafted
12796	Crafted	Crafted
12905	UBRS	Upper Blackrock Spire
12935	UBRS	Upper Blackrock Spire
12936	UBRS	Upper Blackrock Spire
12940	UBRS	Upper Blackrock Spire
12952	UBRS	Upper Blackrock Spire
13003	Rare spawn	World drop
13006	Rare spawn	World drop
13015	Rare spawn	World drop
13022	Rare spawn	World drop
13023	Rare spawn	World drop
13036	Rare spawn	World drop
13047	Rare spawn	World drop
13056	Rare spawn	World drop
13070	Rare spawn	World drop
13072	Rare spawn	World drop
13075	Rare spawn	World drop
13077	Rare spawn	World drop
13083	Rare spawn	World drop
13091	Rare spawn	World drop
13098	UBRS	Upper Blackrock Spire
13122	Rare spawn	World drop
13142	UBRS	Upper Blackrock Spire
13162	LBRS	Lower Blackrock Spire
13163	LBRS	Lower Blackrock Spire
13166	LBRS	Lower Blackrock Spire
13167	LBRS	Lower Blackrock Spire
13168	LBRS	Lower Blackrock Spire
13173	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13182	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13204	LBRS	Lower Blackrock Spire
13212	LBRS	Lower Blackrock Spire
13243	Quest	Quest
13259	LBRS	Lower Blackrock Spire
13340	Stratholme	Stratholme
13368	Stratholme	Stratholme
13372	Stratholme	Stratholme
13373	Stratholme	Stratholme
13375	Stratholme	Stratholme
13381	Stratholme	Stratholme
13384	Stratholme	Stratholme
13385	Stratholme	Stratholme
13394	Stratholme	Stratholme
13397	Stratholme	Stratholme
13400	Stratholme	Stratholme
13405	Stratholme	Stratholme
13498	UBRS	Upper Blackrock Spire
13502	UBRS	Upper Blackrock Spire
13529	Stratholme	Stratholme
13951	Scholomance	Scholomance
13955	Scholomance	Scholomance
13965	Quest	Quest
13966	Quest	Quest
14134	Crafted	Crafted
14525	Scholomance	Scholomance
14537	Scholomance	Scholomance
14554	Rare spawn	World drop
15138	Ony	Crafted
15806	Quest	Quest
16007	Crafted	Crafted
16309	Quest	Quest
16722	Scholomance	Scholomance
16723	Stratholme	Stratholme
16724	Stratholme	Stratholme
16725	Stratholme	Stratholme
16726	UBRS	Upper Blackrock Spire
16727	Scholomance	Scholomance
16728	Stratholme	Stratholme
16729	UBRS	Upper Blackrock Spire
16730	UBRS	Upper Blackrock Spire
16731	Scholomance	Scholomance
16732	Stratholme	Stratholme
16733	UBRS	Upper Blackrock Spire
16734	Scholomance	Scholomance
16735	UBRS	Upper Blackrock Spire
16736	Stratholme	Stratholme
16737	Stratholme	Stratholme
16861	MC	Molten Core
16862	MC	Molten Core
16863	MC	Molten Core
16864	MC	Molten Core
16865	MC	Molten Core
16866	MC	Molten Core
16867	MC	Molten Core
16868	MC	Molten Core
16959	BWL	Blackwing Lair
16960	BWL	Blackwing Lair
16961	BWL	Blackwing Lair
16962	MC	Molten Core
16963	Ony	Onyxia's Lair
16964	BWL	Blackwing Lair
16965	BWL	Blackwing Lair
16966	BWL	Blackwing Lair
17013	Crafted	Crafted
17014	Crafted	Crafted
17015	Crafted	Crafted
17016	Crafted	Crafted
17044	Quest	Quest
17063	MC	Molten Core
17065	MC	Molten Core
17066	MC	Molten Core
17069	MC	Molten Core
17073	MC	Molten Core
17076	MC	Molten Core
17082	MC	Molten Core
17102	MC	Molten Core
17104	MC	Molten Core
17107	MC	Molten Core
17111	Lord Kazzak	World boss
17782	MC	Molten Core
17902	Stormpike Guard	Reputation
17903	Stormpike Guard	Reputation
17904	Stormpike Guard	Reputation
17907	Stormpike Guard	Reputation
17908	Stormpike Guard	Reputation
17909	Stormpike Guard	Reputation
18044	Blackrock Depths	Blackrock Depths
18168	MC	Crafted
18202	Azuregos	World boss
18203	MC	Molten Core
18204	Lord Kazzak	World boss
18205	Ony	Onyxia's Lair
18310	Dire Maul (East)	Dire Maul (East)
18313	Dire Maul (East)	Dire Maul (East)
18315	Dire Maul (East)	Dire Maul (East)
18323	Dire Maul (East)	Dire Maul (East)
18324	Dire Maul (East)	Dire Maul (East)
18326	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18340	Dire Maul (West)	Dire Maul (West)
18348	Ony	Quest
18370	Dire Maul (West)	Dire Maul (West)
18376	Dire Maul (West)	Dire Maul (West)
18380	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18382	Dire Maul (West)	Dire Maul (West)
18383	Dire Maul (West)	Dire Maul (West)
18384	Dire Maul (West)	Dire Maul (West)
18392	Dire Maul (West)	Dire Maul (West)
18399	Hydraxian Waterlords	Reputation
18404	Ony	Quest
18406	Ony	Quest
18413	Crafted	Crafted
18420	Quest	Quest
18484	Dire Maul (North)	Dire Maul (North)
18493	Dire Maul (North)	Dire Maul (North)
18495	Dire Maul (North)	Dire Maul (North)
18498	Dire Maul (North)	Dire Maul (North)
18499	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18502	Dire Maul (North)	Dire Maul (North)
18503	Dire Maul (North)	Dire Maul (North)
18511	Crafted	Crafted
18520	Dire Maul (North)	Dire Maul (North)
18521	Dire Maul (North)	Dire Maul (North)
18522	Dire Maul (North)	Dire Maul (North)
18529	Dire Maul (North)	Dire Maul (North)
18531	Dire Maul (North)	Dire Maul (North)
18533	Dire Maul (North)	Dire Maul (North)
18537	Dire Maul (North)	Dire Maul (North)
18538	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	World boss
18542	Azuregos	World boss
18547	Azuregos	World boss
18671	Elemental Invasion	Event
18673	Elemental Invasion	Event
18680	Scholomance	Scholomance
18683	Scholomance	Scholomance
18689	Scholomance	Scholomance
18690	Scholomance	Scholomance
18692	Scholomance	Scholomance
18696	Scholomance	Scholomance
18701	Karazhan Crypt	Karazhan Crypt
18718	Stratholme	Stratholme
18722	Stratholme	Stratholme
18725	Stratholme	Stratholme
18729	Stratholme	Stratholme
18734	Stratholme	Stratholme
18737	Stratholme	Stratholme
18754	Dire Maul (West)	Dire Maul (West)
18756	Dire Maul (West)	Dire Maul (West)
18759	Scholomance	Scholomance
18805	MC	Molten Core
18813	Ony	Onyxia's Lair
18821	MC	Molten Core
18822	MC	Molten Core
18832	MC	Molten Core
18861	MC	Molten Core
18879	MC	Molten Core
19024	Gurubashi Arena	Event
19051	Crafted	Crafted
19057	Crafted	Crafted
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19087	Stormpike Guard	Reputation
19091	Stormpike Guard	Reputation
19095	Stormpike Guard	Reputation
19097	Stormpike Guard	Reputation
19099	Stormpike Guard	Reputation
19100	Stormpike Guard	Reputation
19103	Stormpike Guard	Reputation
19104	Stormpike Guard	Reputation
19137	MC	Molten Core
19148	Crafted	Crafted
19164	Crafted	Crafted
19167	Crafted	Crafted
19168	Crafted	Crafted
19170	Crafted	Crafted
19321	Stormpike Guard	Reputation
19323	Stormpike Guard	Reputation
19325	Stormpike Guard	Reputation
19334	BWL	Blackwing Lair
19335	BWL	Blackwing Lair
19346	BWL	Blackwing Lair
19349	BWL	Blackwing Lair
19350	BWL	Blackwing Lair
19351	BWL	Blackwing Lair
19352	BWL	Blackwing Lair
19353	BWL	Blackwing Lair
19354	BWL	Blackwing Lair
19357	BWL	Blackwing Lair
19358	BWL	Blackwing Lair
19362	BWL	Blackwing Lair
19363	BWL	Blackwing Lair
19364	BWL	Blackwing Lair
19365	BWL	Blackwing Lair
19372	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19383	BWL	Quest
19384	BWL	Quest
19386	BWL	Blackwing Lair
19387	BWL	Blackwing Lair
19392	BWL	Blackwing Lair
19394	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19402	BWL	Blackwing Lair
19406	BWL	Blackwing Lair
19431	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19436	BWL	Blackwing Lair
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
19578	Honor	PvP
19580	Honor	PvP
19693	Crafted	Crafted
19694	Crafted	Crafted
19695	Crafted	Crafted
19822	ZG	Zul'Gurub
19823	ZG	Zul'Gurub
19824	ZG	Zul'Gurub
19854	ZG	Zul'Gurub
19855	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19859	ZG	Zul'Gurub
19862	ZG	Zul'Gurub
19865	ZG	Zul'Gurub
19866	ZG	Zul'Gurub
19867	ZG	Zul'Gurub
19871	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19878	ZG	Zul'Gurub
19888	ZG	Zul'Gurub
19894	ZG	Zul'Gurub
19896	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19900	ZG	Zul'Gurub
19901	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19908	ZG	Zul'Gurub
19912	ZG	Zul'Gurub
19913	ZG	Zul'Gurub
19921	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19944	ZG	Zul'Gurub
19946	ZG	Zul'Gurub
19968	ZG	Zul'Gurub
19993	ZG	Zul'Gurub
20038	ZG	Zul'Gurub
20039	Crafted	Crafted
20041	Honor	PvP
20048	Honor	PvP
20057	Honor	PvP
20068	Honor	PvP
20071	Honor	PvP
20072	Honor	PvP
20073	Honor	PvP
20204	Honor	PvP
20208	Honor	PvP
20212	Honor	PvP
20219	Quest	Quest
20263	ZG	Zul'Gurub
20549	Crafted	Crafted
20550	Crafted	Crafted
20551	Crafted	Crafted
20657	Abyssal Council	Event
20660	Abyssal Council	Event
20663	Abyssal Council	Event
20669	Abyssal Council	Event
20671	Abyssal Council	Event
20675	Abyssal Council	Event
20683	Abyssal Council	Event
20687	Abyssal Council	Event
20688	Abyssal Council	Event
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20696	Rare spawn	World drop
20721	Rare spawn	World drop
21182	Cenarion Circle	Reputation
21184	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21189	Cenarion Circle	Reputation
21994	Quest	Quest upgrade
21995	Quest	Quest upgrade
21996	Quest	Quest upgrade
21997	Quest	Quest upgrade
21998	Quest	Quest upgrade
21999	Quest	Quest upgrade
22000	Quest	Quest upgrade
22001	Quest	Quest upgrade
22086	Quest	Quest upgrade
22087	Quest	Quest upgrade
22088	Quest	Quest upgrade
22089	Quest	Quest upgrade
22090	Quest	Quest upgrade
22091	Quest	Quest upgrade
22092	Quest	Quest upgrade
22093	Quest	Quest upgrade
22197	Crafted	Crafted
22205	Blackrock Depths	Blackrock Depths
22208	Blackrock Depths	Blackrock Depths
22223	Blackrock Depths	Blackrock Depths
22255	Blackrock Depths	Blackrock Depths
22269	UBRS	Upper Blackrock Spire
22270	Blackrock Depths	Blackrock Depths
22314	Dire Maul (East)	Dire Maul (East)
22317	Blackrock Depths	Blackrock Depths
22318	Blackrock Depths	Blackrock Depths
22322	LBRS	Lower Blackrock Spire
22328	Stratholme	Stratholme
22331	Scholomance	Scholomance
22337	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22384	Crafted	Crafted
22404	Stratholme	Stratholme
22411	Stratholme	Stratholme
22651	Honor	PvP
22658	Crafted	Crafted
22659	Argent Dawn	Reputation
22660	Crafted	Crafted
22669	Crafted	Crafted
22670	Crafted	Crafted
22671	Crafted	Crafted
22672	Honor	PvP
22680	Argent Dawn	Reputation
22712	ZG	Zul'Gurub
22714	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22762	Crafted	Crafted
22763	Crafted	Crafted
22764	Crafted	Crafted
23127	Dire Maul (West)	Dire Maul (West)
23132	Scholomance	Scholomance
23139	Scholomance	Scholomance
24222	Rare spawn	World drop
33078	BWL	Blackwing Lair
33080	BWL	Blackwing Lair
33081	BWL	Blackwing Lair
33123	Earthen Ring	Reputation
33125	Earthen Ring	Reputation
33135	Crafted	Crafted
33140	Draenei Exiles	Reputation
33143	Draenei Exiles	Reputation
33150	Ony	Onyxia's Lair
33155	Ony	Onyxia's Lair
33156	Ony	Onyxia's Lair
33157	Ony	Onyxia's Lair
40003	Stormwind Vault	Stormwind Vault
40080	Quest	Quest
41062	Rare spawn	Rare spawn
47240	MC	Molten Core
47241	MC	Molten Core
47242	MC	Molten Core
47243	MC	Molten Core
47244	MC	Molten Core
47245	MC	Molten Core
47246	MC	Molten Core
47247	MC	Molten Core
47248	BWL	Blackwing Lair
47249	BWL	Blackwing Lair
47250	BWL	Blackwing Lair
47251	BWL	Blackwing Lair
47252	BWL	Blackwing Lair
47253	BWL	Blackwing Lair
47254	BWL	Blackwing Lair
47255	BWL	Blackwing Lair
50188	Karazhan Crypt	Karazhan Crypt
50189	Karazhan Crypt	Karazhan Crypt
50192	Karazhan Crypt	Karazhan Crypt
50428	The Black Morass	The Black Morass
50429	The Black Morass	The Black Morass
55037	Wildhammer Clan	Reputation
55040	Wildhammer Clan	Reputation
55041	Wildhammer Clan	Reputation
55058	Crafted	Crafted
55133	Quest	Quest
55244	Crafted	Crafted
55259	Crafted	Crafted
55263	Crafted	Crafted
55359	Crafted	Crafted
55363	Crafted	Crafted
55364	Crafted	Crafted
55494	Cla'ckora	World boss
55495	Cla'ckora	World boss
55500	Cla'ckora	World boss
55504	Cla'ckora	World boss
55530	Crafted	Crafted
55531	Crafted	Crafted
55532	Crafted	Crafted
55533	Crafted	Crafted
55534	Crafted	Crafted
56062	BWL	Crafted
56063	Crafted	Crafted
56065	Crafted	Crafted
56072	Crafted	Crafted
56094	Crafted	Crafted
58207	MC	Molten Core
58209	MC	Molten Core
58210	MC	Molten Core
58215	MC	Molten Core
58216	Thorium Brotherhood	Reputation
58220	Thorium Brotherhood	Reputation
58223	Thorium Brotherhood	Reputation
58227	Argent Dawn	Reputation
58228	Argent Dawn	Reputation
58233	Argent Dawn	Reputation
58238	MC	Molten Core
58239	MC	Molten Core
58242	MC	Molten Core
58255	Shen'dralar	Reputation
58256	Shen'dralar	Reputation
58257	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60006	Honor	PvP
60287	Crafted	Crafted
60288	Crafted	Crafted
60289	Crafted	Crafted
60290	Crafted	Crafted
60291	Crafted	Crafted
60292	Crafted	Crafted
60293	Crafted	Crafted
60334	Quest	Quest
60348	Quest	Quest
60358	Honor	PvP
60359	Honor	PvP
60360	Honor	PvP
60361	Honor	PvP
60362	Honor	PvP
60363	Honor	PvP
60364	Honor	PvP
60365	Honor	PvP
60366	Honor	PvP
60383	Rare spawn	Rare spawn
60384	Rare spawn	Rare spawn
60410	Stormwind Vault	Stormwind Vault
60413	Stormwind Vault	Stormwind Vault
60416	Stormwind Vault	Stormwind Vault
60426	Stormwind Vault	Stormwind Vault
60429	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60432	Stormwind Vault	Stormwind Vault
60433	Stormwind Vault	Stormwind Vault
60434	Stormwind Vault	Stormwind Vault
60435	Stormwind Vault	Stormwind Vault
60437	Rare spawn	Rare spawn
60460	Quest	Quest
60465	Quest	Quest
60498	Quest	Quest
60499	Quest	Quest
60501	Stormwind Vault	Stormwind Vault
60536	Quest	Quest
60543	Hateforge Quarry	Hateforge Quarry
60547	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60562	Hateforge Quarry	Hateforge Quarry
60565	Hateforge Quarry	Hateforge Quarry
60567	Hateforge Quarry	Hateforge Quarry
60569	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60695	Quest	Quest
60730	Dalaran	Reputation
60739	Quest	Quest
60791	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60806	Karazhan Crypt	Karazhan Crypt
60808	Karazhan Crypt	Karazhan Crypt
60997	Quest	Quest
61001	Wardens of Time	Reputation
61003	Wardens of Time	Reputation
61007	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61016	The Black Morass	The Black Morass
61018	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61030	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61036	The Black Morass	The Black Morass
61037	The Black Morass	The Black Morass
61038	The Black Morass	The Black Morass
61044	The Black Morass	The Black Morass
61046	The Black Morass	The Black Morass
61047	The Black Morass	The Black Morass
61051	The Black Morass	The Black Morass
61055	The Black Morass	The Black Morass
61058	The Black Morass	The Black Morass
61059	The Black Morass	The Black Morass
61062	The Black Morass	The Black Morass
61063	The Black Morass	The Black Morass
61246	K10	Lower Karazhan Halls
61249	K10	Lower Karazhan Halls
61261	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61276	K10	Lower Karazhan Halls
61277	K10	Lower Karazhan Halls
61278	K10	Lower Karazhan Halls
61291	K10	Lower Karazhan Halls
61295	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61365	Crafted	Crafted
61366	Crafted	Crafted
61367	Crafted	Crafted
61452	K10	Lower Karazhan Halls
61453	K10	Lower Karazhan Halls
61532	Rare spawn	Rare spawn
61533	Rare spawn	Rare spawn
61534	Rare spawn	Rare spawn
61541	Rare spawn	Rare spawn
61545	Rare spawn	Rare spawn
61569	The Black Morass	The Black Morass
61571	The Black Morass	The Black Morass
61590	Stormwind Vault	Stormwind Vault
61591	Stormwind Vault	Stormwind Vault
61595	Stormwind Vault	Stormwind Vault
61648	Crafted	Crafted
61649	Crafted	Crafted
61816	K10	Lower Karazhan Halls
80506	Silvermoon Remnant	Reputation
80507	Silvermoon Remnant	Reputation
80508	Silvermoon Remnant	Reputation
80509	Silvermoon Remnant	Reputation
80510	Silvermoon Remnant	Reputation
80511	Silvermoon Remnant	Reputation
80528	Silvermoon Remnant	Reputation
80530	Silvermoon Remnant	Reputation
80531	Silvermoon Remnant	Reputation
80533	Silvermoon Remnant	Reputation
80534	Silvermoon Remnant	Reputation
80535	Silvermoon Remnant	Reputation
80536	Silvermoon Remnant	Reputation
80537	Silvermoon Remnant	Reputation
80538	Silvermoon Remnant	Reputation
80543	Silvermoon Remnant	Reputation
80546	Silvermoon Remnant	Reputation
80547	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80607	Revantusk Trolls	Reputation
80608	Revantusk Trolls	Reputation
80609	Revantusk Trolls	Reputation
80610	Revantusk Trolls	Reputation
80611	Revantusk Trolls	Reputation
80628	Revantusk Trolls	Reputation
80630	Revantusk Trolls	Reputation
80631	Revantusk Trolls	Reputation
80633	Revantusk Trolls	Reputation
80634	Revantusk Trolls	Reputation
80635	Revantusk Trolls	Reputation
80636	Revantusk Trolls	Reputation
80637	Revantusk Trolls	Reputation
80638	Revantusk Trolls	Reputation
80643	Revantusk Trolls	Reputation
80646	Revantusk Trolls	Reputation
80759	LBRS	Lower Blackrock Spire
80760	LBRS	Lower Blackrock Spire
80851	Elemental Invasion	Event
81003	ZG	Zul'Gurub
81122	Stratholme	Stratholme
81124	Stratholme	Stratholme
81131	Stratholme	Stratholme
81260	MC	Molten Core
81263	MC	Molten Core
81362	Rare spawn	Rare spawn
81367	Rare spawn	Rare spawn
81369	Rare spawn	Rare spawn
81372	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81376	Rare spawn	Rare spawn
82953	Quest	Quest
83262	Rare spawn	Rare spawn
83264	Rare spawn	Rare spawn
83268	Rare spawn	Rare spawn
83269	Rare spawn	Rare spawn
83440	Karazhan Crypt	Karazhan Crypt
83441	Karazhan Crypt	Karazhan Crypt
83444	Karazhan Crypt	Karazhan Crypt
83445	Karazhan Crypt	Karazhan Crypt
83446	Karazhan Crypt	Karazhan Crypt
83452	Karazhan Crypt	Karazhan Crypt
83458	Karazhan Crypt	Karazhan Crypt
83459	Karazhan Crypt	Karazhan Crypt
83461	Karazhan Crypt	Karazhan Crypt
83466	Karazhan Crypt	Karazhan Crypt
83564	Abyssal Council	Event
84600	Wardens of Time	Reputation
84603	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.WARRIOR = { specs = { c1 = "c1", c2 = "c2", c3 = "c3" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c1 = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = {  }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c1 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c1 = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c1 = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c1 = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c1 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c1 = "n" }, fx = { Armor = 450 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c1 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c1 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = {  }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = {  }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = {  }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c1"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c1 = "n", ["@c1"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { c1 = "n", ["@c1"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c1 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c1 = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c1 = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c1 = "o" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c1 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c1 = "n" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c1 = "b" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c1 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c1 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c1 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c1 = "b" }, fx = { Crit = 2 } },
          { n = "Dense Sharpening Stone", id = 12404, ic = "INV_Stone_SharpeningStone_05", tag = { c1 = "a" } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c1 = "u" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c1 = "n" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c1 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c1 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c1 = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c1 = "b" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c1 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c1 = "u" } },
          { n = "Great Rage Potion", id = 5633, ic = "INV_Potion_21", tag = { c1 = "a" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c1 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c1 = "n" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c1 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, ic = "INV_Misc_Food_45", tag = { c1 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, ic = "INV_Misc_Food_55", tag = { c1 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c1 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c1 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c1 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c1 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c1 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c1 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, ic = "major_healing_salve_1", tag = { c1 = "s" } },
        } },
      },
      c2 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c2 = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c2 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = {  }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c2 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c2 = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c2 = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c2 = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c2 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c2 = "n" }, fx = { Armor = 450 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c2 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c2 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c2 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = {  }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = {  }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = {  }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c2"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c2 = "n", ["@c2"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { c2 = "n", ["@c2"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c2 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c2 = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c2 = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c2 = "o" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c2 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c2 = "n" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c2 = "b" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c2 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c2 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c2 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c2 = "b" }, fx = { Crit = 2 } },
          { n = "Dense Sharpening Stone", id = 12404, ic = "INV_Stone_SharpeningStone_05", tag = { c2 = "a" } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c2 = "u" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "n" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c2 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c2 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c2 = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c2 = "b" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c2 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "u" } },
          { n = "Great Rage Potion", id = 5633, ic = "INV_Potion_21", tag = { c2 = "a" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c2 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c2 = "n" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c2 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, ic = "INV_Misc_Food_45", tag = { c2 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, ic = "INV_Misc_Food_55", tag = { c2 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c2 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c2 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c2 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c2 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c2 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c2 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, ic = "major_healing_salve_1", tag = { c2 = "s" } },
        } },
      },
      c3 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c3 = "b" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c3 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = {  }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c3 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c3 = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c3 = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c3 = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c3 = "a" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c3 = "b" }, fx = { Armor = 450 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c3 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c3 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c3 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = {  }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = {  }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = {  }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = {  }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c3 = "n", ["@c3"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { c3 = "n", ["@c3"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c3 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c3 = "b" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c3 = "b" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c3 = "b" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c3 = "s" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c3 = "u" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c3 = "u" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c3 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c3 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c3 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c3 = "b" }, fx = { Crit = 2 } },
          { n = "Dense Sharpening Stone", id = 12404, ic = "INV_Stone_SharpeningStone_05", tag = { c3 = "a" } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c3 = "u" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c3 = "n" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c3 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c3 = "s" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c3 = "s" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c3 = "a" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c3 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c3 = "s" } },
          { n = "Great Rage Potion", id = 5633, ic = "INV_Potion_21", tag = { c3 = "a" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c3 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c3 = "n" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c3 = "n" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, ic = "INV_Misc_Food_45", tag = { c3 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, ic = "INV_Misc_Food_55", tag = { c3 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c3 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c3 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c3 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c3 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c3 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c3 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, ic = "major_healing_salve_1", tag = { c3 = "s" } },
        } },
      },
} }
