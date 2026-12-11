-- OctoGear class data: Hunter. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796996562-abc1. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.HUNTER = { version = "1796996562-abc1", specs = {
  { key = "c1", name = "Beast Mastery", host = "cat", w = { ["Agility"] = 2.45, ["Crit"] = 32, ["Haste"] = 14, ["Hit"] = 30, ["AP"] = 1, ["RAP"] = 1, ["RDPS"] = 14 }, wsrc = "Clown's MM Hunter sheet (OctoWoW Hub) (Marksmanship weights, no Beast Mastery weights yet); Kings taken out (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
18817		108.0	ok		mc										
16939		98.15	ok		ony										
16846		88.35	ok		mc										
19875		92.0	ok		zg										
22013		83.9	ok		dungeon										
13359		72.0	ok		dungeon										
82952		66.75	ok		dungeon										
16677		49.0	ok		dungeon										
83565		36.75	ok		rep										
12953		38.0	ok		dungeon										
2245		31.85	ok		rare										
12636		29.4	ok		crafted										
11729		29.4	ok		dungeon										
83258		30.0	ok		rare										
#R
#S	Neck	1
19377		103.5	ok		bwl										
18404		91.4	ok		ony										
19856		72.0	ok		zg										
22340		66.75	ok		dungeon										
22659		62.0	ok		rep										
19491		46.55	ok		rep										
60997		46.0	ok		dungeon										
19534		39.2	pvp		pvp	p									
19538		39.2	pvp	A	pvp	p									
18381		36.75	ok		dungeon										
19383		34.3	ok		bwl										
17111		31.85	ok		world										
13177		31.85	ok		dungeon										
81374		31.85	ok		rare										
18205		32.0	ok		ony										
11933		32.0	ok		dungeon										
17044		30.0	ok		dungeon										
56072		28.0	ok		crafted										
61029		24.0	ok		dungeon										
61012		19.6	ok		rep										
20695		20.0	ok		rare										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
17782		12.25	ok		mc										
33143		12.25	ok		rep										
12059		9.8	ok		dungeon										
#R
#S	Shoulders	1
16848		88.8	ok		mc										
16937		86.35	ok		bwl										
61017		80.0	ok		dungeon										
81264		74.1	ok		mc										
19691		58.8	ok		rep										
22016		61.4	ok		dungeon										
20055		53.9	ok	A	pvp										
20158		53.9	ok	H	pvp										
19831		53.9	ok		zg										
18742		53.9	ok		dungeon										
19373		46.55	ok		bwl										
18686		46.55	ok		dungeon										
60356		42.25	pvp		pvp	p									
15051		40.0	ok		dungeon										
22212		31.85	ok		dungeon										
20680		30.0	ok		rep										
16679		26.95	ok		dungeon										
60792		19.6	ok		dungeon										
#R
#S	Cloak	1
17102		77.7	ok		mc										
21187		66.75	ok		rep										
18541		70.0	ok		world										
58258		63.2	ok		rep										
19907		61.85	ok		zg										
13340		56.75	ok		dungeon										
20068		56.05	ok	H	pvp										
20073		56.05	ok	A	pvp										
20691		50.75	ok		rep										
55040		48.3	ok		rep										
19398		50.0	ok		bwl										
22269		41.65	ok		dungeon										
18511		41.65	ok		dungeon										
19436		39.2	ok		bwl										
61010		38.5	ok		rep										
12552		36.75	ok		dungeon										
13122		36.75	ok		rare										
18204		32.0	ok		world										
22712		28.0	ok		zg										
23127		24.5	ok		dungeon										
60804		24.5	ok		dungeon										
80506		22.05	ok		rep										
80606		22.05	ok		rep										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
13397		19.6	ok		dungeon										
11930		17.15	ok		dungeon										
81373		17.15	ok		rare										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
#R
#S	Chest	1
16942		115.3	ok		bwl										
83462		99.05	ok		dungeon										
80522		98.1	ok		rep										
80622		98.1	ok		rep										
16845		95.7	ok		mc										
11726		98.3	ok		dungeon										
61275		100.0	ok		kara10										
22060		93.25	ok		dungeon										
19904		90.0	ok		zg										
19690		86.05	ok		rep										
18530		81.0	ok		dungeon										
33126		72.3	ok		rep										
60784		61.25	ok		rare										
20479		60.55	ok		rep										
16674		51.45	ok		dungeon										
14536		56.0	ok		dungeon										
15050		50.0	ok		dungeon										
20380		36.75	ok		rep										
60355		39.35	pvp		pvp	p									
22664		40.0	ok		crafted										
13090		34.3	ok		dungeon										
11820		29.4	ok		dungeon										
81371		28.0	ok		rare										
14611		24.5	ok		dungeon										
20478		24.0	ok		rep										
#R
#S	Wrists	1
18812		76.55	ok		mc										
16935		56.35	ok		bwl										
19582		57.6	pvp		pvp	p									
16850		49.0	ok		mc										
60388		47.15	ok		rare										
13211		47.15	ok		dungeon										
22011		44.1	ok		dungeon										
18508		41.0	ok		dungeon										
16681		36.75	ok		dungeon										
19833		34.0	ok		zg										
19583		34.0	pvp		pvp	p									
83267		31.15	ok		rare										
18296		29.4	ok		dungeon										
22665		32.0	ok		crafted										
20481		24.5	ok		rep										
61592		19.6	ok		dungeon										
11679		19.6	ok		dungeon										
61280		20.0	ok		kara10										
58219		20.0	ok		rep										
13135		17.15	ok		rare										
20476		16.0	ok		rep										
18394		14.0	ok		dungeon										
61528		14.0	ok		rare										
84604		12.25	ok		rep										
#R
#S	Gloves	1
16852		104.1	ok		mc										
19157		106.0	ok		rep										
16940		81.0	ok		bwl										
19143		86.0	ok		mc										
50191		81.3	ok		dungeon										
22715		78.55	ok		zg										
61013		74.1	ok		rep										
22015		64.3	ok		dungeon										
22410		56.35	ok		dungeon										
61274		62.0	ok		kara10										
61266		55.65	ok		kara10										
19692		56.5	ok		rep										
80525		48.5	ok		rep										
80625		48.5	ok		rep										
60351		46.7	pvp		pvp	p									
22343		38.0	ok		dungeon										
20480		34.3	ok		rep										
16676		34.3	ok		dungeon										
81019		34.7	ok		dungeon										
13255		30.0	ok		dungeon										
11814		24.5	ok		dungeon										
11730		22.05	ok		dungeon										
20477		24.0	ok		rep										
22666		22.0	ok		crafted										
#R
#S	Waist	1
19380		90.0	ok		bwl										
22232		81.45	ok		dungeon										
16936		81.0	ok		bwl										
55499		80.0	ok		world										
19832		79.0	ok		zg										
16851		76.1	ok		mc										
22010		71.65	ok		dungeon										
61273		72.0	ok		kara10										
20043		70.0	ok	A	pvp										
20150		70.0	ok	H	pvp										
18393		66.3	ok		dungeon										
80524		66.95	ok		rep										
80624		66.95	ok		rep										
22195		64.0	ok		rep										
19393		50.75	ok		bwl										
83273		44.25	ok		rare										
12634		44.0	ok		dungeon										
61041		36.75	ok		dungeon										
22207		36.75	ok		dungeon										
14614		29.4	ok		dungeon										
19088		29.4	ok	H	rep										
19092		29.4	ok	A	rep										
16680		24.5	ok		dungeon										
60350		22.05	pvp		pvp	p									
22242		19.6	ok		dungeon										
#R
#S	Legs	1
22673		147.75	pvp	H	pvp	p									
22748		147.75	pvp	A	pvp	p									
16938		137.95	ok		mc										
65036		126.0	ok		dungeon										
16847		110.4	ok		mc										
22017		100.6	ok		dungeon										
19887		90.8	ok		zg										
61279		96.0	ok		kara10										
22690		81.0	ok		rep										
13130		66.15	ok		rare										
60503		63.7	ok		dungeon										
16678		63.7	ok		dungeon										
18524		66.3	ok		dungeon										
80526		57.85	ok		rep										
80626		57.85	ok		rep										
15052		54.0	ok		dungeon										
19433		46.55	ok		bwl										
11728		44.1	ok		dungeon										
61054		34.3	ok		dungeon										
12964		34.0	ok		dungeon										
14612		29.4	ok		dungeon										
20668		32.0	ok		rep										
18378		14.7	ok		dungeon										
16668		14.7	ok		dungeon										
#R
#S	Boots	1
13967		79.0	ok		dungeon										
16941		73.5	ok		bwl										
16849		68.6	ok		mc										
61272		64.3	ok		kara10										
22061		58.8	ok		dungeon										
19919		51.45	ok		zg										
16675		51.45	ok		dungeon										
55039		54.05	ok		rep										
14616		52.05	ok		dungeon										
61024		49.6	ok		dungeon										
83455		46.55	ok		dungeon										
80523		43.85	ok		rep										
80623		43.85	ok		rep										
19144		44.5	ok		mc										
13402		41.65	ok		dungeon										
13284		41.65	ok		dungeon										
20050		39.2	ok	A	pvp										
20154		39.2	ok	H	pvp										
13260		39.2	ok		dungeon										
11731		36.75	ok		dungeon										
60563		31.85	ok		dungeon										
16984		34.0	ok		rep										
16670		22.05	ok		dungeon										
18379		22.0	ok		dungeon										
#R
#S	Rings	2
17063		99.2	ok		mc										
19384		78.0	ok		bwl										
19325		78.0	ok		rep										
18500		66.75	ok		dungeon										
19925		64.3	ok		zg										
18821		62.0	ok		mc										
61545		60.0	ok		rare										
19432		53.9	ok		bwl										
19898		52.0	ok		zg										
60499		44.1	ok		dungeon										
13098		48.0	ok		dungeon										
60739		46.9	ok		dungeon										
60006		46.0	pvp		pvp	p									
80760		42.25	ok		dungeon										
18701		36.75	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19376		34.3	ok		bwl										
56094		33.6	ok		dungeon										
55259		31.85	ok		dungeon										
19510		29.4	pvp	H	pvp	p									
19514		29.4	pvp		pvp	p									
61034		29.4	ok		dungeon										
20721		29.4	ok		rare										
55263		29.4	ok		crafted										
22255		29.4	ok		dungeon										
21189		30.0	ok		rep										
41062		30.0	ok		rare										
83268		30.0	ok		rare										
61262		24.5	ok		kara10										
19873		19.6	ok		zg										
56065		19.6	ok		crafted										
60366		20.0	pvp		pvp	p									
60793		17.15	ok		dungeon										
18399		17.15	ok		rep										
2246		17.15	ok		rare										
56062		14.7	ok		bwl										
50189		7.35	ok		dungeon										
60334		7.35	ok		dungeon										
13373		7.35	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		116.0	ok		bwl										
13965		64.0	ok		dungeon										
60501		42.0	ok		dungeon										
18537		34.0	ok		dungeon										
61299		28.0	ok		kara10										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		14.0	ok		crafted										
60559		14.0	ok		dungeon										
60570		12.25	ok		dungeon										
61263		0.0	ok		kara10										
58211		0.0	ok		mc										
#R
#S	2H Weapon	1
33150		102.2	ok		ony										
50429		100.0	ok		dungeon										
2801		96.3	ok		rare										
55495		96.0	ok		world										
22314		85.75	ok		dungeon										
18520		92.0	ok		dungeon										
18725		88.0	ok		dungeon										
13056		88.0	ok		rare										
19364		86.0	ok		bwl										
80534		82.0	ok		rep										
80537		82.0	ok		rep										
80538		82.0	ok		rep										
80547		82.0	ok		rep										
80634		82.0	ok		rep										
80637		82.0	ok		rep										
80638		82.0	ok		rep										
55037		73.65	ok		rep										
19900		76.0	ok		zg										
19854		72.0	ok		zg										
84603		64.75	ok		rep										
11931		68.0	ok		dungeon										
61016		66.0	ok		dungeon										
12784		62.0	ok		dungeon										
19946		60.0	ok		zg										
19334		53.9	ok		bwl										
18542		49.0	ok		world										
20669		54.0	ok		rep										
61534		44.1	ok		rare										
13003		41.65	ok		rare										
17104		36.0	ok		mc										
13163		29.4	ok		dungeon										
20660		29.4	ok		rep										
17076		32.0	ok		mc										
60413		32.0	ok		dungeon										
61030		24.5	ok		dungeon										
18759		26.0	ok		dungeon										
60383		22.05	ok		rare										
60498		19.6	ok		dungeon										
60808		0.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		67.85	ok		bwl										
58257		58.95	ok		rep										
19859		60.0	ok		zg										
19865		60.0	ok		zg										
18832		54.05	ok		mc										
18805		54.0	ok		mc										
61452		46.0	ok		kara10										
19352		34.3	ok		bwl										
19542		34.3	pvp		pvp	p									
19546		34.3	pvp	A	pvp	p									
83445		34.3	ok		dungeon										
19346		31.85	ok		bwl										
18737		31.85	ok		dungeon										
19362		29.4	ok		bwl										
61001		29.4	ok		rep										
83446		29.4	ok		dungeon										
22317		29.4	ok		dungeon										
19896		32.0	ok		zg										
81260		32.0	ok		mc										
83269		32.0	ok		rare										
12774		32.0	ok		crafted										
13368		30.0	ok		dungeon										
60410		27.35	ok		dungeon										
17015		28.0	ok		dungeon										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
33157		24.5	ok		ony										
19099		24.5	ok		rep										
19100		24.5	ok		rep										
5267		24.5	ok		rare										
61453		22.05	ok		kara10										
15806		22.05	ok		dungeon										
81372		22.05	ok		rare										
20657		24.0	ok		rep										
80528		19.6	ok		rep										
80533		19.6	ok		rep										
80536		19.6	ok		rep										
80628		19.6	ok		rep										
80633		19.6	ok		rep										
80636		19.6	ok		rep										
61063		20.0	ok		dungeon										
61278		17.15	ok		kara10										
61046		17.15	ok		dungeon										
24222		18.0	ok		rare										
11702		14.7	ok		dungeon										
61541		16.0	ok		rare										
18310		12.25	ok		dungeon										
19901		12.0	ok		zg										
18203		9.8	ok		mc										
22404		10.0	ok		dungeon										
60536		7.35	ok		dungeon										
17016		0.0	ok		dungeon										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
55133		62.0	ok		dungeon										
60431		42.7	ok		dungeon										
58207		39.2	ok		mc										
19866		40.0	ok		zg										
13385		19.6	ok		dungeon										
55244		19.6	ok		crafted										
61571		14.7	ok		dungeon										
18202		9.8	ok		world										
17067		0.0	ok		ony										
#R
#S	Ranged	1
17069		606.4	ok		mc										
61569		501.8	ok		dungeon										
18323		454.55	ok		dungeon										
83452		519.4	ok		dungeon										
20038		551.95	ok		zg										
18680		463.75	ok		dungeon										
19993		514.5	ok		zg										
13023		475.3	ok		rare										
19350		651.2	ok		bwl										
80546		488.2	ok		rep										
80646		488.2	ok		rep										
12653		444.8	ok		dungeon										
13022		415.8	ok		rare										
22318		456.8	ok		dungeon										
13173		514.15	ok		dungeon										
20663		444.5	ok		rep										
58239		543.2	ok		mc										
19558		526.05	pvp	H	pvp	p									
19562		526.05	pvp		pvp	p									
16007		448.2	ok		crafted										
#R
]], ench = [[
#G	Head
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	+1% Haste	14.0	ok			Haste:1
	Agility +8	19.6	ok			Agility:8
#G	Neck/Ring
	+6 Agility	14.7	ok			Agility:6
#G	Shoulders
	+2% Haste	28.0	ok			Haste:2
	+30 Attack Power	30.0	ok			AP:30
#G	Cloak
	Agility +3	7.35	ok			Agility:3
#G	Chest
	All Stats +3	7.35	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Binds when picked up		ok			
#G	Wrists
	Agility +7	17.15	ok			Agility:7
	Agility +5	12.25	ok			Agility:5
	Binds when picked up		ok			
#G	Gloves
	Agility +7	17.15	ok			Agility:7
	Binds when picked up		ok			
#G	Waist
	+6 Agility	14.7	ok			Agility:6
#G	Legs
	+1% Haste	14.0	ok			Haste:1
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	Binds when picked up		ok			
#G	Boots
	Agility +5	12.25	ok			Agility:5
	Agility +7	17.15	ok			Agility:7
#G	2H Weapon
	Agility +15	36.75	ok			Agility:15
#G	1H Weapon
	Agility +15	36.75	ok			Agility:15
#G	Off-hand
	Agility +15	36.75	ok			Agility:15
#G	Ranged
	Scope (+2% Ranged Crit)		ok			
	Scope (+7 Damage)		ok			
]] },
  { key = "c2", name = "Marksmanship", host = "cat", w = { ["Agility"] = 2.45, ["Crit"] = 39, ["Haste"] = 14, ["Hit"] = 30, ["AP"] = 1, ["RAP"] = 1, ["RDPS"] = 14 }, wsrc = "Clown's MM Hunter sheet (OctoWoW Hub); crit 39 with Lock and Load (raid log 7 Dec, estimated); Kings taken out (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
18817		122.0	ok		mc										
16939		105.15	ok		ony										
16846		95.35	ok		mc										
19875		106.0	ok		zg										
22013		83.9	ok		dungeon										
13359		79.0	ok		dungeon										
82952		66.75	ok		dungeon										
16677		49.0	ok		dungeon										
83565		36.75	ok		rep										
12953		38.0	ok		dungeon										
2245		31.85	ok		rare										
12636		29.4	ok		crafted										
11729		29.4	ok		dungeon										
83258		30.0	ok		rare										
#R
#S	Neck	1
19377		103.5	ok		bwl										
18404		98.4	ok		ony										
19856		79.0	ok		zg										
22340		66.75	ok		dungeon										
22659		69.0	ok		rep										
19491		46.55	ok		rep										
60997		53.0	ok		dungeon										
19534		39.2	pvp		pvp	p									
19538		39.2	pvp	A	pvp	p									
18381		36.75	ok		dungeon										
19383		34.3	ok		bwl										
17111		31.85	ok		world										
13177		31.85	ok		dungeon										
81374		31.85	ok		rare										
18205		39.0	ok		ony										
11933		32.0	ok		dungeon										
17044		30.0	ok		dungeon										
56072		28.0	ok		crafted										
61029		24.0	ok		dungeon										
61012		19.6	ok		rep										
20695		20.0	ok		rare										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
17782		12.25	ok		mc										
33143		12.25	ok		rep										
12059		9.8	ok		dungeon										
#R
#S	Shoulders	1
16848		88.8	ok		mc										
16937		86.35	ok		bwl										
61017		80.0	ok		dungeon										
81264		74.1	ok		mc										
19691		58.8	ok		rep										
22016		68.4	ok		dungeon										
20055		53.9	ok	A	pvp										
20158		53.9	ok	H	pvp										
19831		53.9	ok		zg										
18742		53.9	ok		dungeon										
19373		46.55	ok		bwl										
18686		46.55	ok		dungeon										
60356		42.25	pvp		pvp	p									
15051		40.0	ok		dungeon										
22212		31.85	ok		dungeon										
20680		30.0	ok		rep										
16679		26.95	ok		dungeon										
60792		19.6	ok		dungeon										
#R
#S	Cloak	1
17102		77.7	ok		mc										
21187		66.75	ok		rep										
18541		70.0	ok		world										
58258		63.2	ok		rep										
19907		61.85	ok		zg										
13340		56.75	ok		dungeon										
20068		56.05	ok	H	pvp										
20073		56.05	ok	A	pvp										
20691		50.75	ok		rep										
55040		48.3	ok		rep										
19398		50.0	ok		bwl										
22269		41.65	ok		dungeon										
18511		41.65	ok		dungeon										
19436		39.2	ok		bwl										
61010		38.5	ok		rep										
12552		36.75	ok		dungeon										
13122		36.75	ok		rare										
18204		39.0	ok		world										
22712		28.0	ok		zg										
23127		24.5	ok		dungeon										
60804		24.5	ok		dungeon										
80506		22.05	ok		rep										
80606		22.05	ok		rep										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
13397		19.6	ok		dungeon										
11930		17.15	ok		dungeon										
81373		17.15	ok		rare										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
#R
#S	Chest	1
16942		122.3	ok		bwl										
83462		99.05	ok		dungeon										
80522		98.1	ok		rep										
80622		98.1	ok		rep										
16845		102.7	ok		mc										
11726		112.3	ok		dungeon										
61275		114.0	ok		kara10										
22060		100.25	ok		dungeon										
19904		97.0	ok		zg										
19690		100.05	ok		rep										
18530		88.0	ok		dungeon										
33126		72.3	ok		rep										
60784		61.25	ok		rare										
20479		60.55	ok		rep										
16674		51.45	ok		dungeon										
14536		56.0	ok		dungeon										
15050		50.0	ok		dungeon										
20380		36.75	ok		rep										
60355		46.35	pvp		pvp	p									
22664		40.0	ok		crafted										
13090		34.3	ok		dungeon										
11820		29.4	ok		dungeon										
81371		28.0	ok		rare										
14611		24.5	ok		dungeon										
20478		24.0	ok		rep										
#R
#S	Wrists	1
18812		76.55	ok		mc										
16935		56.35	ok		bwl										
19582		57.6	pvp		pvp	p									
16850		49.0	ok		mc										
60388		47.15	ok		rare										
13211		47.15	ok		dungeon										
22011		44.1	ok		dungeon										
18508		41.0	ok		dungeon										
16681		36.75	ok		dungeon										
19833		34.0	ok		zg										
19583		34.0	pvp		pvp	p									
83267		31.15	ok		rare										
18296		29.4	ok		dungeon										
22665		32.0	ok		crafted										
20481		24.5	ok		rep										
61592		19.6	ok		dungeon										
11679		19.6	ok		dungeon										
61280		20.0	ok		kara10										
58219		20.0	ok		rep										
13135		17.15	ok		rare										
20476		16.0	ok		rep										
18394		14.0	ok		dungeon										
61528		14.0	ok		rare										
84604		12.25	ok		rep										
#R
#S	Gloves	1
16852		104.1	ok		mc										
19157		113.0	ok		rep										
16940		88.0	ok		bwl										
19143		93.0	ok		mc										
50191		81.3	ok		dungeon										
22715		85.55	ok		zg										
61013		74.1	ok		rep										
22015		64.3	ok		dungeon										
22410		56.35	ok		dungeon										
61274		69.0	ok		kara10										
61266		55.65	ok		kara10										
19692		63.5	ok		rep										
80525		48.5	ok		rep										
80625		48.5	ok		rep										
60351		53.7	pvp		pvp	p									
22343		38.0	ok		dungeon										
20480		34.3	ok		rep										
16676		34.3	ok		dungeon										
81019		34.7	ok		dungeon										
13255		30.0	ok		dungeon										
11814		24.5	ok		dungeon										
11730		22.05	ok		dungeon										
20477		24.0	ok		rep										
22666		22.0	ok		crafted										
#R
#S	Waist	1
19380		97.0	ok		bwl										
22232		81.45	ok		dungeon										
16936		88.0	ok		bwl										
55499		80.0	ok		world										
19832		79.0	ok		zg										
16851		83.1	ok		mc										
22010		71.65	ok		dungeon										
61273		79.0	ok		kara10										
20043		77.0	ok	A	pvp										
20150		77.0	ok	H	pvp										
18393		73.3	ok		dungeon										
80524		66.95	ok		rep										
80624		66.95	ok		rep										
22195		71.0	ok		rep										
19393		50.75	ok		bwl										
83273		51.25	ok		rare										
12634		44.0	ok		dungeon										
61041		36.75	ok		dungeon										
22207		36.75	ok		dungeon										
14614		29.4	ok		dungeon										
19088		29.4	ok	H	rep										
19092		29.4	ok	A	rep										
16680		24.5	ok		dungeon										
60350		22.05	pvp		pvp	p									
22242		19.6	ok		dungeon										
#R
#S	Legs	1
22673		154.75	pvp	H	pvp	p									
22748		154.75	pvp	A	pvp	p									
16938		144.95	ok		mc										
65036		133.0	ok		dungeon										
16847		117.4	ok		mc										
22017		107.6	ok		dungeon										
19887		97.8	ok		zg										
61279		96.0	ok		kara10										
22690		88.0	ok		rep										
13130		66.15	ok		rare										
60503		63.7	ok		dungeon										
16678		63.7	ok		dungeon										
18524		73.3	ok		dungeon										
80526		57.85	ok		rep										
80626		57.85	ok		rep										
15052		54.0	ok		dungeon										
19433		46.55	ok		bwl										
11728		44.1	ok		dungeon										
61054		34.3	ok		dungeon										
12964		34.0	ok		dungeon										
14612		29.4	ok		dungeon										
20668		39.0	ok		rep										
18378		14.7	ok		dungeon										
16668		14.7	ok		dungeon										
#R
#S	Boots	1
13967		79.0	ok		dungeon										
16941		73.5	ok		bwl										
16849		68.6	ok		mc										
61272		64.3	ok		kara10										
22061		58.8	ok		dungeon										
19919		51.45	ok		zg										
16675		51.45	ok		dungeon										
55039		61.05	ok		rep										
14616		52.05	ok		dungeon										
61024		49.6	ok		dungeon										
83455		46.55	ok		dungeon										
80523		43.85	ok		rep										
80623		43.85	ok		rep										
19144		44.5	ok		mc										
13402		41.65	ok		dungeon										
13284		41.65	ok		dungeon										
20050		39.2	ok	A	pvp										
20154		39.2	ok	H	pvp										
13260		39.2	ok		dungeon										
11731		36.75	ok		dungeon										
60563		31.85	ok		dungeon										
16984		34.0	ok		rep										
16670		22.05	ok		dungeon										
18379		22.0	ok		dungeon										
#R
#S	Rings	2
17063		99.2	ok		mc										
19384		78.0	ok		bwl										
19325		85.0	ok		rep										
18500		66.75	ok		dungeon										
19925		64.3	ok		zg										
18821		69.0	ok		mc										
61545		60.0	ok		rare										
19432		53.9	ok		bwl										
19898		59.0	ok		zg										
60499		44.1	ok		dungeon										
13098		55.0	ok		dungeon										
60739		53.9	ok		dungeon										
60006		53.0	pvp		pvp	p									
80760		42.25	ok		dungeon										
18701		36.75	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19376		34.3	ok		bwl										
56094		33.6	ok		dungeon										
55259		31.85	ok		dungeon										
19510		29.4	pvp	H	pvp	p									
19514		29.4	pvp		pvp	p									
61034		29.4	ok		dungeon										
20721		29.4	ok		rare										
55263		29.4	ok		crafted										
22255		29.4	ok		dungeon										
21189		30.0	ok		rep										
41062		30.0	ok		rare										
83268		30.0	ok		rare										
61262		24.5	ok		kara10										
19873		19.6	ok		zg										
56065		19.6	ok		crafted										
60366		20.0	pvp		pvp	p									
60793		17.15	ok		dungeon										
18399		17.15	ok		rep										
2246		17.15	ok		rare										
56062		14.7	ok		bwl										
50189		7.35	ok		dungeon										
60334		7.35	ok		dungeon										
13373		7.35	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		116.0	ok		bwl										
13965		78.0	ok		dungeon										
60501		42.0	ok		dungeon										
18537		34.0	ok		dungeon										
61299		28.0	ok		kara10										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		14.0	ok		crafted										
60559		14.0	ok		dungeon										
60570		12.25	ok		dungeon										
61263		0.0	ok		kara10										
58211		0.0	ok		mc										
#R
#S	2H Weapon	1
33150		102.2	ok		ony										
50429		107.0	ok		dungeon										
2801		103.3	ok		rare										
55495		96.0	ok		world										
22314		85.75	ok		dungeon										
18520		99.0	ok		dungeon										
18725		95.0	ok		dungeon										
13056		88.0	ok		rare										
19364		86.0	ok		bwl										
80534		89.0	ok		rep										
80537		89.0	ok		rep										
80538		89.0	ok		rep										
80547		89.0	ok		rep										
80634		89.0	ok		rep										
80637		89.0	ok		rep										
80638		89.0	ok		rep										
55037		73.65	ok		rep										
19900		83.0	ok		zg										
19854		72.0	ok		zg										
84603		64.75	ok		rep										
11931		75.0	ok		dungeon										
61016		66.0	ok		dungeon										
12784		62.0	ok		dungeon										
19946		60.0	ok		zg										
19334		53.9	ok		bwl										
18542		49.0	ok		world										
20669		54.0	ok		rep										
61534		44.1	ok		rare										
13003		41.65	ok		rare										
17104		36.0	ok		mc										
13163		29.4	ok		dungeon										
20660		29.4	ok		rep										
17076		39.0	ok		mc										
60413		39.0	ok		dungeon										
61030		24.5	ok		dungeon										
18759		26.0	ok		dungeon										
60383		22.05	ok		rare										
60498		19.6	ok		dungeon										
60808		0.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		67.85	ok		bwl										
58257		65.95	ok		rep										
19859		67.0	ok		zg										
19865		67.0	ok		zg										
18832		61.05	ok		mc										
18805		61.0	ok		mc										
61452		53.0	ok		kara10										
19352		34.3	ok		bwl										
19542		34.3	pvp		pvp	p									
19546		34.3	pvp	A	pvp	p									
83445		34.3	ok		dungeon										
19346		31.85	ok		bwl										
18737		31.85	ok		dungeon										
19362		29.4	ok		bwl										
61001		29.4	ok		rep										
83446		29.4	ok		dungeon										
22317		29.4	ok		dungeon										
19896		39.0	ok		zg										
81260		39.0	ok		mc										
83269		39.0	ok		rare										
12774		39.0	ok		crafted										
13368		30.0	ok		dungeon										
60410		27.35	ok		dungeon										
17015		28.0	ok		dungeon										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
33157		24.5	ok		ony										
19099		24.5	ok		rep										
19100		24.5	ok		rep										
5267		24.5	ok		rare										
61453		22.05	ok		kara10										
15806		22.05	ok		dungeon										
81372		22.05	ok		rare										
20657		24.0	ok		rep										
80528		19.6	ok		rep										
80533		19.6	ok		rep										
80536		19.6	ok		rep										
80628		19.6	ok		rep										
80633		19.6	ok		rep										
80636		19.6	ok		rep										
61063		20.0	ok		dungeon										
61278		17.15	ok		kara10										
61046		17.15	ok		dungeon										
24222		18.0	ok		rare										
11702		14.7	ok		dungeon										
61541		16.0	ok		rare										
18310		12.25	ok		dungeon										
19901		12.0	ok		zg										
18203		9.8	ok		mc										
22404		10.0	ok		dungeon										
60536		7.35	ok		dungeon										
17016		0.0	ok		dungeon										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
55133		69.0	ok		dungeon										
60431		42.7	ok		dungeon										
58207		39.2	ok		mc										
19866		40.0	ok		zg										
13385		19.6	ok		dungeon										
55244		19.6	ok		crafted										
61571		14.7	ok		dungeon										
18202		9.8	ok		world										
17067		0.0	ok		ony										
#R
#S	Ranged	1
17069		606.4	ok		mc										
61569		501.8	ok		dungeon										
18323		454.55	ok		dungeon										
83452		519.4	ok		dungeon										
20038		551.95	ok		zg										
18680		463.75	ok		dungeon										
19993		514.5	ok		zg										
13023		475.3	ok		rare										
19350		651.2	ok		bwl										
80546		488.2	ok		rep										
80646		488.2	ok		rep										
12653		444.8	ok		dungeon										
13022		415.8	ok		rare										
22318		456.8	ok		dungeon										
13173		514.15	ok		dungeon										
20663		444.5	ok		rep										
58239		543.2	ok		mc										
19558		526.05	pvp	H	pvp	p									
19562		526.05	pvp		pvp	p									
16007		448.2	ok		crafted										
#R
]], ench = [[
#G	Head
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	+1% Haste	14.0	ok			Haste:1
	Agility +8	19.6	ok			Agility:8
#G	Neck/Ring
	+6 Agility	14.7	ok			Agility:6
#G	Shoulders
	+2% Haste	28.0	ok			Haste:2
	+30 Attack Power	30.0	ok			AP:30
#G	Cloak
	Agility +3	7.35	ok			Agility:3
#G	Chest
	All Stats +3	7.35	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Binds when picked up		ok			
#G	Wrists
	Agility +7	17.15	ok			Agility:7
	Agility +5	12.25	ok			Agility:5
	Binds when picked up		ok			
#G	Gloves
	Agility +7	17.15	ok			Agility:7
	Binds when picked up		ok			
#G	Waist
	+6 Agility	14.7	ok			Agility:6
#G	Legs
	+1% Haste	14.0	ok			Haste:1
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	Binds when picked up		ok			
#G	Boots
	Agility +5	12.25	ok			Agility:5
	Agility +7	17.15	ok			Agility:7
#G	2H Weapon
	Agility +15	36.75	ok			Agility:15
#G	1H Weapon
	Agility +15	36.75	ok			Agility:15
#G	Off-hand
	Agility +15	36.75	ok			Agility:15
#G	Ranged
	Scope (+2% Ranged Crit)		ok			
	Scope (+7 Damage)		ok			
]] },
  { key = "c3", name = "Survival", host = "cat", w = { ["Agility"] = 2.45, ["Crit"] = 32, ["Haste"] = 14, ["Hit"] = 30, ["AP"] = 1, ["RAP"] = 1, ["RDPS"] = 14 }, wsrc = "Clown's MM Hunter sheet (OctoWoW Hub) (Marksmanship weights, no Survival weights yet); Kings taken out (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
18817		108.0	ok		mc										
16939		98.15	ok		ony										
16846		88.35	ok		mc										
19875		92.0	ok		zg										
22013		83.9	ok		dungeon										
13359		72.0	ok		dungeon										
82952		66.75	ok		dungeon										
16677		49.0	ok		dungeon										
83565		36.75	ok		rep										
12953		38.0	ok		dungeon										
2245		31.85	ok		rare										
12636		29.4	ok		crafted										
11729		29.4	ok		dungeon										
83258		30.0	ok		rare										
#R
#S	Neck	1
19377		103.5	ok		bwl										
18404		91.4	ok		ony										
19856		72.0	ok		zg										
22340		66.75	ok		dungeon										
22659		62.0	ok		rep										
19491		46.55	ok		rep										
60997		46.0	ok		dungeon										
19534		39.2	pvp		pvp	p									
19538		39.2	pvp	A	pvp	p									
18381		36.75	ok		dungeon										
19383		34.3	ok		bwl										
17111		31.85	ok		world										
13177		31.85	ok		dungeon										
81374		31.85	ok		rare										
18205		32.0	ok		ony										
11933		32.0	ok		dungeon										
17044		30.0	ok		dungeon										
56072		28.0	ok		crafted										
61029		24.0	ok		dungeon										
61012		19.6	ok		rep										
20695		20.0	ok		rare										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
17782		12.25	ok		mc										
33143		12.25	ok		rep										
12059		9.8	ok		dungeon										
#R
#S	Shoulders	1
16848		88.8	ok		mc										
16937		86.35	ok		bwl										
61017		80.0	ok		dungeon										
81264		74.1	ok		mc										
19691		58.8	ok		rep										
22016		61.4	ok		dungeon										
20055		53.9	ok	A	pvp										
20158		53.9	ok	H	pvp										
19831		53.9	ok		zg										
18742		53.9	ok		dungeon										
19373		46.55	ok		bwl										
18686		46.55	ok		dungeon										
60356		42.25	pvp		pvp	p									
15051		40.0	ok		dungeon										
22212		31.85	ok		dungeon										
20680		30.0	ok		rep										
16679		26.95	ok		dungeon										
60792		19.6	ok		dungeon										
#R
#S	Cloak	1
17102		77.7	ok		mc										
21187		66.75	ok		rep										
18541		70.0	ok		world										
58258		63.2	ok		rep										
19907		61.85	ok		zg										
13340		56.75	ok		dungeon										
20068		56.05	ok	H	pvp										
20073		56.05	ok	A	pvp										
20691		50.75	ok		rep										
55040		48.3	ok		rep										
19398		50.0	ok		bwl										
22269		41.65	ok		dungeon										
18511		41.65	ok		dungeon										
19436		39.2	ok		bwl										
61010		38.5	ok		rep										
12552		36.75	ok		dungeon										
13122		36.75	ok		rare										
18204		32.0	ok		world										
22712		28.0	ok		zg										
23127		24.5	ok		dungeon										
60804		24.5	ok		dungeon										
80506		22.05	ok		rep										
80606		22.05	ok		rep										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
13397		19.6	ok		dungeon										
11930		17.15	ok		dungeon										
81373		17.15	ok		rare										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
#R
#S	Chest	1
16942		115.3	ok		bwl										
83462		99.05	ok		dungeon										
80522		98.1	ok		rep										
80622		98.1	ok		rep										
16845		95.7	ok		mc										
11726		98.3	ok		dungeon										
61275		100.0	ok		kara10										
22060		93.25	ok		dungeon										
19904		90.0	ok		zg										
19690		86.05	ok		rep										
18530		81.0	ok		dungeon										
33126		72.3	ok		rep										
60784		61.25	ok		rare										
20479		60.55	ok		rep										
16674		51.45	ok		dungeon										
14536		56.0	ok		dungeon										
15050		50.0	ok		dungeon										
20380		36.75	ok		rep										
60355		39.35	pvp		pvp	p									
22664		40.0	ok		crafted										
13090		34.3	ok		dungeon										
11820		29.4	ok		dungeon										
81371		28.0	ok		rare										
14611		24.5	ok		dungeon										
20478		24.0	ok		rep										
#R
#S	Wrists	1
18812		76.55	ok		mc										
16935		56.35	ok		bwl										
19582		57.6	pvp		pvp	p									
16850		49.0	ok		mc										
60388		47.15	ok		rare										
13211		47.15	ok		dungeon										
22011		44.1	ok		dungeon										
18508		41.0	ok		dungeon										
16681		36.75	ok		dungeon										
19833		34.0	ok		zg										
19583		34.0	pvp		pvp	p									
83267		31.15	ok		rare										
18296		29.4	ok		dungeon										
22665		32.0	ok		crafted										
20481		24.5	ok		rep										
61592		19.6	ok		dungeon										
11679		19.6	ok		dungeon										
61280		20.0	ok		kara10										
58219		20.0	ok		rep										
13135		17.15	ok		rare										
20476		16.0	ok		rep										
18394		14.0	ok		dungeon										
61528		14.0	ok		rare										
84604		12.25	ok		rep										
#R
#S	Gloves	1
16852		104.1	ok		mc										
19157		106.0	ok		rep										
16940		81.0	ok		bwl										
19143		86.0	ok		mc										
50191		81.3	ok		dungeon										
22715		78.55	ok		zg										
61013		74.1	ok		rep										
22015		64.3	ok		dungeon										
22410		56.35	ok		dungeon										
61274		62.0	ok		kara10										
61266		55.65	ok		kara10										
19692		56.5	ok		rep										
80525		48.5	ok		rep										
80625		48.5	ok		rep										
60351		46.7	pvp		pvp	p									
22343		38.0	ok		dungeon										
20480		34.3	ok		rep										
16676		34.3	ok		dungeon										
81019		34.7	ok		dungeon										
13255		30.0	ok		dungeon										
11814		24.5	ok		dungeon										
11730		22.05	ok		dungeon										
20477		24.0	ok		rep										
22666		22.0	ok		crafted										
#R
#S	Waist	1
19380		90.0	ok		bwl										
22232		81.45	ok		dungeon										
16936		81.0	ok		bwl										
55499		80.0	ok		world										
19832		79.0	ok		zg										
16851		76.1	ok		mc										
22010		71.65	ok		dungeon										
61273		72.0	ok		kara10										
20043		70.0	ok	A	pvp										
20150		70.0	ok	H	pvp										
18393		66.3	ok		dungeon										
80524		66.95	ok		rep										
80624		66.95	ok		rep										
22195		64.0	ok		rep										
19393		50.75	ok		bwl										
83273		44.25	ok		rare										
12634		44.0	ok		dungeon										
61041		36.75	ok		dungeon										
22207		36.75	ok		dungeon										
14614		29.4	ok		dungeon										
19088		29.4	ok	H	rep										
19092		29.4	ok	A	rep										
16680		24.5	ok		dungeon										
60350		22.05	pvp		pvp	p									
22242		19.6	ok		dungeon										
#R
#S	Legs	1
22673		147.75	pvp	H	pvp	p									
22748		147.75	pvp	A	pvp	p									
16938		137.95	ok		mc										
65036		126.0	ok		dungeon										
16847		110.4	ok		mc										
22017		100.6	ok		dungeon										
19887		90.8	ok		zg										
61279		96.0	ok		kara10										
22690		81.0	ok		rep										
13130		66.15	ok		rare										
60503		63.7	ok		dungeon										
16678		63.7	ok		dungeon										
18524		66.3	ok		dungeon										
80526		57.85	ok		rep										
80626		57.85	ok		rep										
15052		54.0	ok		dungeon										
19433		46.55	ok		bwl										
11728		44.1	ok		dungeon										
61054		34.3	ok		dungeon										
12964		34.0	ok		dungeon										
14612		29.4	ok		dungeon										
20668		32.0	ok		rep										
18378		14.7	ok		dungeon										
16668		14.7	ok		dungeon										
#R
#S	Boots	1
13967		79.0	ok		dungeon										
16941		73.5	ok		bwl										
16849		68.6	ok		mc										
61272		64.3	ok		kara10										
22061		58.8	ok		dungeon										
19919		51.45	ok		zg										
16675		51.45	ok		dungeon										
55039		54.05	ok		rep										
14616		52.05	ok		dungeon										
61024		49.6	ok		dungeon										
83455		46.55	ok		dungeon										
80523		43.85	ok		rep										
80623		43.85	ok		rep										
19144		44.5	ok		mc										
13402		41.65	ok		dungeon										
13284		41.65	ok		dungeon										
20050		39.2	ok	A	pvp										
20154		39.2	ok	H	pvp										
13260		39.2	ok		dungeon										
11731		36.75	ok		dungeon										
60563		31.85	ok		dungeon										
16984		34.0	ok		rep										
16670		22.05	ok		dungeon										
18379		22.0	ok		dungeon										
#R
#S	Rings	2
17063		99.2	ok		mc										
19384		78.0	ok		bwl										
19325		78.0	ok		rep										
18500		66.75	ok		dungeon										
19925		64.3	ok		zg										
18821		62.0	ok		mc										
61545		60.0	ok		rare										
19432		53.9	ok		bwl										
19898		52.0	ok		zg										
60499		44.1	ok		dungeon										
13098		48.0	ok		dungeon										
60739		46.9	ok		dungeon										
60006		46.0	pvp		pvp	p									
80760		42.25	ok		dungeon										
18701		36.75	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19376		34.3	ok		bwl										
56094		33.6	ok		dungeon										
55259		31.85	ok		dungeon										
19510		29.4	pvp	H	pvp	p									
19514		29.4	pvp		pvp	p									
61034		29.4	ok		dungeon										
20721		29.4	ok		rare										
55263		29.4	ok		crafted										
22255		29.4	ok		dungeon										
21189		30.0	ok		rep										
41062		30.0	ok		rare										
83268		30.0	ok		rare										
61262		24.5	ok		kara10										
19873		19.6	ok		zg										
56065		19.6	ok		crafted										
60366		20.0	pvp		pvp	p									
60793		17.15	ok		dungeon										
18399		17.15	ok		rep										
2246		17.15	ok		rare										
56062		14.7	ok		bwl										
50189		7.35	ok		dungeon										
60334		7.35	ok		dungeon										
13373		7.35	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		116.0	ok		bwl										
13965		64.0	ok		dungeon										
60501		42.0	ok		dungeon										
18537		34.0	ok		dungeon										
61299		28.0	ok		kara10										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
55363		14.0	ok		crafted										
60559		14.0	ok		dungeon										
60570		12.25	ok		dungeon										
61263		0.0	ok		kara10										
58211		0.0	ok		mc										
#R
#S	2H Weapon	1
33150		102.2	ok		ony										
50429		100.0	ok		dungeon										
2801		96.3	ok		rare										
55495		96.0	ok		world										
22314		85.75	ok		dungeon										
18520		92.0	ok		dungeon										
18725		88.0	ok		dungeon										
13056		88.0	ok		rare										
19364		86.0	ok		bwl										
80534		82.0	ok		rep										
80537		82.0	ok		rep										
80538		82.0	ok		rep										
80547		82.0	ok		rep										
80634		82.0	ok		rep										
80637		82.0	ok		rep										
80638		82.0	ok		rep										
55037		73.65	ok		rep										
19900		76.0	ok		zg										
19854		72.0	ok		zg										
84603		64.75	ok		rep										
11931		68.0	ok		dungeon										
61016		66.0	ok		dungeon										
12784		62.0	ok		dungeon										
19946		60.0	ok		zg										
19334		53.9	ok		bwl										
18542		49.0	ok		world										
20669		54.0	ok		rep										
61534		44.1	ok		rare										
13003		41.65	ok		rare										
17104		36.0	ok		mc										
13163		29.4	ok		dungeon										
20660		29.4	ok		rep										
17076		32.0	ok		mc										
60413		32.0	ok		dungeon										
61030		24.5	ok		dungeon										
18759		26.0	ok		dungeon										
60383		22.05	ok		rare										
60498		19.6	ok		dungeon										
60808		0.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		67.85	ok		bwl										
58257		58.95	ok		rep										
19859		60.0	ok		zg										
19865		60.0	ok		zg										
18832		54.05	ok		mc										
18805		54.0	ok		mc										
61452		46.0	ok		kara10										
19352		34.3	ok		bwl										
19542		34.3	pvp		pvp	p									
19546		34.3	pvp	A	pvp	p									
83445		34.3	ok		dungeon										
19346		31.85	ok		bwl										
18737		31.85	ok		dungeon										
19362		29.4	ok		bwl										
61001		29.4	ok		rep										
83446		29.4	ok		dungeon										
22317		29.4	ok		dungeon										
19896		32.0	ok		zg										
81260		32.0	ok		mc										
83269		32.0	ok		rare										
12774		32.0	ok		crafted										
13368		30.0	ok		dungeon										
60410		27.35	ok		dungeon										
17015		28.0	ok		dungeon										
20675		28.0	ok		rep										
18484		28.0	ok		dungeon										
33157		24.5	ok		ony										
19099		24.5	ok		rep										
19100		24.5	ok		rep										
5267		24.5	ok		rare										
61453		22.05	ok		kara10										
15806		22.05	ok		dungeon										
81372		22.05	ok		rare										
20657		24.0	ok		rep										
80528		19.6	ok		rep										
80533		19.6	ok		rep										
80536		19.6	ok		rep										
80628		19.6	ok		rep										
80633		19.6	ok		rep										
80636		19.6	ok		rep										
61063		20.0	ok		dungeon										
61278		17.15	ok		kara10										
61046		17.15	ok		dungeon										
24222		18.0	ok		rare										
11702		14.7	ok		dungeon										
61541		16.0	ok		rare										
18310		12.25	ok		dungeon										
19901		12.0	ok		zg										
18203		9.8	ok		mc										
22404		10.0	ok		dungeon										
60536		7.35	ok		dungeon										
17016		0.0	ok		dungeon										
60806		0.0	ok		dungeon										
#R
#S	Off-hand	1
55133		62.0	ok		dungeon										
60431		42.7	ok		dungeon										
58207		39.2	ok		mc										
19866		40.0	ok		zg										
13385		19.6	ok		dungeon										
55244		19.6	ok		crafted										
61571		14.7	ok		dungeon										
18202		9.8	ok		world										
17067		0.0	ok		ony										
#R
#S	Ranged	1
17069		606.4	ok		mc										
61569		501.8	ok		dungeon										
18323		454.55	ok		dungeon										
83452		519.4	ok		dungeon										
20038		551.95	ok		zg										
18680		463.75	ok		dungeon										
19993		514.5	ok		zg										
13023		475.3	ok		rare										
19350		651.2	ok		bwl										
80546		488.2	ok		rep										
80646		488.2	ok		rep										
12653		444.8	ok		dungeon										
13022		415.8	ok		rare										
22318		456.8	ok		dungeon										
13173		514.15	ok		dungeon										
20663		444.5	ok		rep										
58239		543.2	ok		mc										
19558		526.05	pvp	H	pvp	p									
19562		526.05	pvp		pvp	p									
16007		448.2	ok		crafted										
#R
]], ench = [[
#G	Head
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	+1% Haste	14.0	ok			Haste:1
	Agility +8	19.6	ok			Agility:8
#G	Neck/Ring
	+6 Agility	14.7	ok			Agility:6
#G	Shoulders
	+2% Haste	28.0	ok			Haste:2
	+30 Attack Power	30.0	ok			AP:30
#G	Cloak
	Agility +3	7.35	ok			Agility:3
#G	Chest
	All Stats +3	7.35	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Binds when picked up		ok			
#G	Wrists
	Agility +7	17.15	ok			Agility:7
	Agility +5	12.25	ok			Agility:5
	Binds when picked up		ok			
#G	Gloves
	Agility +7	17.15	ok			Agility:7
	Binds when picked up		ok			
#G	Waist
	+6 Agility	14.7	ok			Agility:6
#G	Legs
	+1% Haste	14.0	ok			Haste:1
	Ranged Attack Power +24/Stamina +10/Hit +1%	54.0	ok			RAP:24|Stamina:10|Hit:1
	Binds when picked up		ok			
#G	Boots
	Agility +5	12.25	ok			Agility:5
	Agility +7	17.15	ok			Agility:7
#G	2H Weapon
	Agility +15	36.75	ok			Agility:15
#G	1H Weapon
	Agility +15	36.75	ok			Agility:15
#G	Off-hand
	Agility +15	36.75	ok			Agility:15
#G	Ranged
	Scope (+2% Ranged Crit)		ok			
	Scope (+7 Damage)		ok			
]] },
  { key = "c4", name = "Survival (melee)", host = "cat", w = { ["Strength"] = 0.96, ["Agility"] = 1.2, ["AP"] = 1, ["RAP"] = 0.04, ["Crit"] = 7.6, ["Hit"] = 13.2, ["Haste"] = 5.4, ["WDPS"] = 13.4, ["OHDPS"] = 6.7, ["RDPS"] = 0.6 }, wsrc = "Ycar's boss damage in Dhorian's MC and Onyxia logs, 6 and 9 Dec (79% melee, 4% shots, 18% traps and Serpent Sting); 1 Strength = 1 melee attack power for hunters; melee abilities assumed to scale like white hits; crit, hit and haste at about 650 unbuffed attack power (estimated, 11 Dec); weapon DPS = 14 attack power (off hand 7)", sheet = [[
#S	Head	1
18817		59.2	ok		mc										
13359		47.6	ok		dungeon										
19875		43.2	ok		zg										
60007		42.6	ok		kara10										
16939		40.0	ok		ony										
22013		39.6	ok		dungeon										
12953		38.0	ok		dungeon										
16846		35.2	ok		mc										
82952		31.2	ok		dungeon										
83258		30.0	ok		rare										
83565		27.6	ok		rep										
16677		24.0	ok		dungeon										
60573		23.64	ok		dungeon										
61053		18.24	ok		dungeon										
2245		15.6	ok		rare										
12636		14.4	ok		crafted										
11729		14.4	ok		dungeon										
16667		6.72	ok		dungeon										
#R
#S	Neck	1
19377		49.2	ok		bwl										
19856		47.6	ok		zg										
22659		37.6	ok		rep										
18404		35.2	ok		ony										
61029		33.6	ok		dungeon										
19491		32.4	ok		rep										
11933		32.0	ok		dungeon										
22340		31.2	ok		dungeon										
17044		30.0	ok		dungeon										
60348		20.88	ok		dungeon										
20695		20.0	ok		rare										
19534		19.2	pvp		pvp	p									
19538		19.2	pvp	A	pvp	p									
17782		18.48	ok		mc										
18381		18.0	ok		dungeon										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
61012		17.28	ok		rep										
19383		16.8	ok		bwl										
17111		15.6	ok		world										
13177		15.6	ok		dungeon										
81374		15.6	ok		rare										
12059		14.4	ok		dungeon										
60997		13.0	ok		dungeon										
60460		11.52	ok		dungeon										
56072		10.8	ok		crafted										
33143		10.8	ok		rep										
17065		8.64	ok		mc										
18205		7.6	ok		ony										
11755		5.76	ok		dungeon										
#R
#S	Shoulders	1
61017		46.4	ok		dungeon										
16848		42.0	ok		mc										
16937		40.8	ok		bwl										
15051		40.0	ok		dungeon										
19373		36.24	ok		bwl										
81264		34.8	ok		mc										
60009		33.0	ok		kara10										
19691		28.8	ok		rep										
20055		26.4	ok	A	pvp										
20158		26.4	ok	H	pvp										
19831		26.4	ok		zg										
18742		26.4	ok		dungeon										
18686		22.8	ok		dungeon										
22016		22.0	ok		dungeon										
60356		19.2	pvp		pvp	p									
22212		15.6	ok		dungeon										
20680		13.2	ok		rep										
16679		13.2	ok		dungeon										
60792		9.6	ok		dungeon										
16669		5.76	ok		dungeon										
11722		5.76	ok		dungeon										
#R
#S	Cloak	1
18541		53.2	ok		world										
19398		50.0	ok		bwl										
20068		44.8	ok	H	pvp										
20073		44.8	ok	A	pvp										
58258		43.2	ok		rep										
13340		38.0	ok		dungeon										
17102		36.6	ok		mc										
19436		34.56	ok		bwl										
61249		34.32	ok		kara10										
20691		33.0	ok		rep										
21187		31.2	ok		rep										
19907		28.8	ok		zg										
22712		28.0	ok		zg										
61010		27.0	ok		rep										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
55040		22.2	ok		rep										
23127		21.6	ok		dungeon										
22269		20.4	ok		dungeon										
18511		20.4	ok		dungeon										
80506		19.44	ok		rep										
80606		19.44	ok		rep										
12552		18.0	ok		dungeon										
13122		18.0	ok		rare										
13397		16.32	ok		dungeon										
22337		16.32	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
20219		13.36	ok		dungeon										
18328		12.48	ok		dungeon										
60804		12.0	ok		dungeon										
18689		11.52	ok		dungeon										
17107		8.64	ok		mc										
11930		8.4	ok		dungeon										
81373		8.4	ok		rare										
18734		7.68	ok		dungeon										
18204		7.6	ok		world										
#R
#S	Chest	1
33126		68.24	ok		rep										
19904		65.6	ok		zg										
80522		58.8	ok		rep										
80622		58.8	ok		rep										
14536		56.0	ok		dungeon										
61275		51.2	ok		kara10										
15050		50.0	ok		dungeon										
16942		48.4	ok		bwl										
83462		45.6	ok		dungeon										
11726		44.48	ok		dungeon										
22664		40.0	ok		crafted										
18530		39.28	ok		dungeon										
16845		38.8	ok		mc										
22060		37.6	ok		dungeon										
60574		35.68	ok		dungeon										
60008		35.08	ok		kara10										
13090		30.24	ok		dungeon										
60784		30.0	ok		rare										
16674		30.0	ok		dungeon										
20479		28.2	ok		rep										
81371		28.0	ok		rare										
19690		26.0	ok		rep										
20478		24.0	ok		rep										
11926		22.88	ok		dungeon										
11820		22.08	ok		dungeon										
14611		21.6	ok		dungeon										
20380		18.0	ok		rep										
83260		12.48	ok		rare										
60355		11.2	pvp		pvp	p									
#R
#S	Wrists	1
19582		47.6	pvp		pvp	p									
18812		36.0	ok		mc										
19583		34.0	pvp		pvp	p									
22665		32.0	ok		crafted										
16935		27.6	ok		bwl										
16850		24.0	ok		mc										
83267		22.4	ok		rare										
60388		21.6	ok		rare										
13211		21.6	ok		dungeon										
22011		21.6	ok		dungeon										
61280		20.0	ok		kara10										
58219		20.0	ok		rep										
16681		18.0	ok		dungeon										
20476		16.0	ok		rep										
13135		15.12	ok		rare										
18296		14.4	ok		dungeon										
18394		14.0	ok		dungeon										
20481		12.0	ok		rep										
84604		10.8	ok		rep										
61592		9.6	ok		dungeon										
11679		9.6	ok		dungeon										
61528		5.4	ok		rare										
18508		1.64	ok		dungeon										
19833		1.36	ok		zg										
#R
#S	Gloves	1
19157		64.8	ok		rep										
19143		61.6	ok		mc										
16852		48.0	ok		mc										
22343		38.0	ok		dungeon										
61274		37.6	ok		kara10										
81019		36.8	ok		dungeon										
80525		36.0	ok		rep										
80625		36.0	ok		rep										
61013		34.8	ok		rep										
16940		31.6	ok		bwl										
50191		30.68	ok		dungeon										
22715		30.4	ok		zg										
22015		30.0	ok		dungeon										
22410		27.6	ok		dungeon										
61266		25.8	ok		kara10										
20477		24.0	ok		rep										
22666		22.0	ok		crafted										
20257		20.08	ok		zg										
60577		20.08	ok		dungeon										
19692		19.6	ok		rep										
20480		16.8	ok		rep										
16676		16.8	ok		dungeon										
14615		16.24	ok		dungeon										
11730		15.6	ok		dungeon										
60351		14.8	pvp		pvp	p									
13255		13.2	ok		dungeon										
11814		12.0	ok		dungeon										
16672		8.64	ok		dungeon										
#R
#S	Waist	1
19380		57.0	ok		bwl										
61273		47.6	ok		kara10										
20043		45.6	ok	A	pvp										
20150		45.6	ok	H	pvp										
12634		44.0	ok		dungeon										
22195		39.6	ok		rep										
19393		38.76	ok		bwl										
22232		38.4	ok		dungeon										
19832		37.2	ok		zg										
80524		36.4	ok		rep										
80624		36.4	ok		rep										
22010		33.6	ok		dungeon										
16936		31.6	ok		bwl										
16851		29.2	ok		mc										
14614		25.92	ok		dungeon										
55499		25.24	ok		world										
18393		24.4	ok		dungeon										
83273		21.28	ok		rare										
16680		20.64	ok		dungeon										
60576		19.8	ok		dungeon										
61041		18.0	ok		dungeon										
22207		18.0	ok		dungeon										
22242		17.28	ok		dungeon										
19088		14.4	ok	H	rep										
19092		14.4	ok	A	rep										
60350		10.8	pvp		pvp	p									
16673		8.64	ok		dungeon										
#R
#S	Legs	1
65036		84.8	ok		dungeon										
22673		62.8	pvp	H	pvp	p									
22748		62.8	pvp	A	pvp	p									
61279		62.4	ok		kara10										
16938		58.0	ok		mc										
15052		54.0	ok		dungeon										
16847		46.0	ok		mc										
80526		41.6	ok		rep										
80626		41.6	ok		rep										
22017		41.2	ok		dungeon										
60575		39.72	ok		dungeon										
16678		36.96	ok		dungeon										
19887		36.4	ok		zg										
12964		34.0	ok		dungeon										
11728		33.12	ok		dungeon										
13130		32.4	ok		rare										
22690		31.6	ok		rep										
60503		31.2	ok		dungeon										
61054		30.24	ok		dungeon										
14612		28.8	ok		dungeon										
18524		24.4	ok		dungeon										
19433		22.8	ok		bwl										
16668		18.72	ok		dungeon										
20260		14.4	ok		zg										
20668		7.6	ok		rep										
18378		7.2	ok		dungeon										
#R
#S	Boots	1
13967		37.2	ok		dungeon										
16941		36.0	ok		bwl										
16984		34.0	ok		rep										
16849		33.6	ok		mc										
14616		32.64	ok		dungeon										
19144		32.0	ok		mc										
61272		30.0	ok		kara10										
22061		28.8	ok		dungeon										
80523		27.6	ok		rep										
80623		27.6	ok		rep										
11731		27.6	ok		dungeon										
19919		25.2	ok		zg										
16675		25.2	ok		dungeon										
33131		24.88	ok		rep										
61024		22.8	ok		dungeon										
83455		22.8	ok		dungeon										
18379		22.0	ok		dungeon										
13402		20.4	ok		dungeon										
13284		20.4	ok		dungeon										
20050		19.2	ok	A	pvp										
20154		19.2	ok	H	pvp										
13260		19.2	ok		dungeon										
55039		18.4	ok		rep										
60578		17.88	ok		dungeon										
60563		15.6	ok		dungeon										
58252		12.48	ok		rep										
16670		10.8	ok		dungeon										
#R
#S	Rings	2
19384		61.2	ok		bwl										
17063		45.6	ok		mc										
61545		43.2	ok		rare										
18821		42.4	ok		mc										
19432		40.8	ok		bwl										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
19325		36.8	ok		rep										
18500		31.2	ok		dungeon										
19925		30.0	ok		zg										
80760		28.8	ok		dungeon										
60366		28.64	pvp		pvp	p									
19898		27.6	ok		zg										
21182		26.56	ok		rep										
19510		25.92	pvp	H	pvp	p									
19514		25.92	pvp		pvp	p									
56094		23.64	ok		dungeon										
13098		23.6	ok		dungeon										
55259		23.28	ok		dungeon										
60499		21.6	ok		dungeon										
60006		21.6	pvp		pvp	p									
20721		21.12	ok		rare										
22255		21.12	ok		dungeon										
61262		20.64	ok		kara10										
60739		20.0	ok		dungeon										
81367		19.2	ok		rare										
19873		18.24	ok		zg										
56065		18.24	ok		crafted										
18701		18.0	ok		dungeon										
2246		18.0	ok		rare										
60561		17.28	ok		dungeon										
19376		16.8	ok		bwl										
60793		16.08	ok		dungeon										
61034		14.4	ok		dungeon										
55263		14.4	ok		crafted										
18522		13.44	ok		dungeon										
12548		13.36	ok		dungeon										
21189		13.2	ok		rep										
41062		13.2	ok		rare										
83268		13.2	ok		rare										
56062		12.96	ok		bwl										
18399		12.24	ok		rep										
60465		11.52	ok		dungeon										
60334		11.28	ok		dungeon										
33123		9.6	ok		rep										
13373		9.36	ok		dungeon										
22331		6.72	ok		dungeon										
12544		3.84	ok		dungeon										
50189		3.6	ok		dungeon										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		82.4	ok		bwl										
18537		34.0	ok		dungeon										
55364		26.0	ok		crafted										
11815		20.0	ok		dungeon										
60501		16.2	ok		dungeon										
13965		15.2	ok		dungeon										
61299		10.8	ok		kara10										
60570		6.0	ok		dungeon										
55363		5.4	ok		crafted										
60559		5.4	ok		dungeon										
61263		0.0	ok		kara10										
58211		0.0	ok		mc										
#R
#S	2H Weapon	1
19364		1183.46	ok		bwl										
33150		1053.6	ok		ony										
17104		1053.06	ok		mc										
19334		1026.04	ok		bwl										
17076		1024.66	ok		mc										
19353		1017.3	ok		bwl										
19854		937.64	ok		zg										
19354		933.66	ok		bwl										
18822		907.3	ok		mc										
18542		906.34	ok		world										
55495		901.24	ok		world										
19944		862.12	ok		zg										
2801		857.72	ok		rare										
19167		838.5	ok		dungeon										
81369		838.2	ok		rare										
19900		836.84	ok		zg										
18538		832.28	ok		dungeon										
61016		815.06	ok		dungeon										
60498		813.86	ok		dungeon										
19946		810.3	ok		zg										
80534		803.98	ok		rep										
80537		803.98	ok		rep										
80538		803.98	ok		rep										
80547		803.98	ok		rep										
80634		803.98	ok		rep										
80637		803.98	ok		rep										
80638		803.98	ok		rep										
60293		797.52	ok		dungeon										
18520		789.86	ok		dungeon										
84603		788.24	ok		rep										
12784		782.92	ok		dungeon										
61030		773.34	ok		dungeon										
50429		770.34	ok		dungeon										
83461		770.18	ok		dungeon										
20669		762.86	ok		rep										
60383		759.86	ok		rare										
61595		757.46	ok		dungeon										
60413		752.64	ok		dungeon										
22314		741.48	ok		dungeon										
18725		738.96	ok		dungeon										
13163		738.04	ok		dungeon										
18759		734.86	ok		dungeon										
55037		733.12	ok		rep										
20660		731.0	ok		rep										
60808		720.92	ok		dungeon										
11931		720.3	ok		dungeon										
13372		716.6	ok		dungeon										
18324		698.54	ok		dungeon										
12782		694.78	ok		dungeon										
13056		683.08	ok		rare										
13003		680.3	ok		rare										
61534		679.54	ok		rare										
11816		670.46	ok		dungeon										
40080		634.6	ok		dungeon										
#R
#S	1H Weapon	1
19363		893.12	ok		bwl										
19352		814.14	ok		bwl										
19365		787.9	ok		bwl										
19346		786.1	ok		bwl										
33157		781.16	ok		ony										
18805		733.1	ok		mc										
18832		718.48	ok		mc										
19362		713.14	ok		bwl										
61453		703.58	ok		kara10										
19859		701.58	ok		zg										
19865		701.58	ok		zg										
19542		658.66	pvp		pvp	p									
19546		658.66	pvp	A	pvp	p									
55494		655.98	ok		world										
18203		648.0	ok		mc										
83269		646.78	ok		rare										
19550		643.24	pvp	H	pvp	p									
19554		643.24	pvp		pvp	p									
17016		642.66	ok		dungeon										
17015		641.94	ok		dungeon										
81260		638.74	ok		mc										
19896		637.4	ok		zg										
58257		630.5	ok		rep										
61001		621.42	ok		rep										
61278		615.42	ok		kara10										
61452		613.32	ok		kara10										
19901		612.32	ok		zg										
19968		605.7	ok		zg										
60410		603.64	ok		dungeon										
83446		601.9	ok		dungeon										
61063		597.54	ok		dungeon										
83445		593.02	ok		dungeon										
80528		589.46	ok		rep										
80533		589.46	ok		rep										
80536		589.46	ok		rep										
80628		589.46	ok		rep										
80633		589.46	ok		rep										
80636		589.46	ok		rep										
61046		588.62	ok		dungeon										
19103		585.24	ok		rep										
19099		581.5	ok		rep										
19100		581.5	ok		rep										
13368		575.38	ok		dungeon										
20675		574.72	ok		rep										
61541		568.08	ok		rare										
12783		567.54	ok		dungeon										
12940		566.2	ok		dungeon										
5267		565.42	ok		rare										
18484		564.0	ok		dungeon										
2244		562.38	ok		rare										
18737		559.64	ok		dungeon										
60806		556.1	ok		dungeon										
15806		555.44	ok		dungeon										
22317		555.2	ok		dungeon										
20657		553.3	ok		rep										
22404		548.68	ok		dungeon										
13015		544.64	ok		rare										
18498		534.1	ok		dungeon										
81372		525.36	ok		rare										
18310		524.58	ok		dungeon										
24222		520.5	ok		rare										
10837		516.1	ok		dungeon										
13036		514.32	ok		rare										
13182		510.56	ok		dungeon										
60565		507.7	ok		dungeon										
11702		503.98	ok		dungeon										
12774		495.36	ok		crafted										
60536		494.84	ok		dungeon										
#R
#S	Off-hand	1
55133		477.12	ok		dungeon										
19866		360.93	ok		zg										
58207		340.8	ok		mc										
18202		326.4	ok		world										
61571		288.6	ok		dungeon										
60431		22.8	ok		dungeon										
13385		17.28	ok		dungeon										
55244		12.48	ok		crafted										
17067		0.0	ok		ony										
#R
#S	Ranged	1
17069		58.96	ok		mc										
19350		50.88	ok		bwl										
33156		50.68	ok		ony										
80546		41.98	ok		rep										
80646		41.98	ok		rep										
33078		41.7	ok		bwl										
12653		40.12	ok		dungeon										
22318		38.72	ok		dungeon										
61569		38.22	ok		dungeon										
13173		36.42	ok		dungeon										
20038		35.7	ok		zg										
83452		35.4	ok		dungeon										
18323		34.68	ok		dungeon										
19993		33.0	ok		zg										
18680		31.92	ok		dungeon										
13023		31.32	ok		rare										
58239		28.08	ok		mc										
19558		28.02	pvp	H	pvp	p									
19562		28.02	pvp		pvp	p									
13022		26.58	ok		rare										
20663		25.62	ok		rep										
16007		19.18	ok		crafted										
#R
]], ench = [[
#G	Head
	Ranged Attack Power +24/Stamina +10/Hit +1%	14.16	ok			RAP:24|Stamina:10|Hit:1
	+1% Haste	5.4	ok			Haste:1
	Agility +8	9.6	ok			Agility:8
#G	Neck/Ring
	+6 Agility	7.2	ok			Agility:6
#G	Shoulders
	+2% Haste	10.8	ok			Haste:2
	+30 Attack Power	30.0	ok			AP:30
#G	Cloak
	Agility +3	3.6	ok			Agility:3
#G	Chest
	All Stats +3	6.48	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Binds when picked up		ok			
#G	Wrists
	Agility +7	8.4	ok			Agility:7
	Agility +5	6.0	ok			Agility:5
	Binds when picked up		ok			
#G	Gloves
	Agility +7	8.4	ok			Agility:7
	Binds when picked up		ok			
#G	Waist
	+6 Agility	7.2	ok			Agility:6
#G	Legs
	+1% Haste	5.4	ok			Haste:1
	Ranged Attack Power +24/Stamina +10/Hit +1%	14.16	ok			RAP:24|Stamina:10|Hit:1
	Binds when picked up		ok			
#G	Boots
	Agility +5	6.0	ok			Agility:5
	Agility +7	8.4	ok			Agility:7
#G	2H Weapon
	Agility +15	18.0	ok			Agility:15
#G	1H Weapon
	Agility +15	18.0	ok			Agility:15
#G	Off-hand
	Agility +15	18.0	ok			Agility:15
#G	Ranged
	Scope (+2% Ranged Crit)		ok			
	Scope (+7 Damage)		ok			
]] },
}, sets = [[
#X	c_beastmaster_armor	Beastmaster Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	22011		Wrist	
#I	22061		Feet	
#I	22013		Head	
#I	22015		Hands	
#I	22016		Shoulder	
#I	22017		Legs	
#I	22060		Chest	
#X	c_beaststalker_armor	Beaststalker Armor	Dungeon		2,4,6,8	8	T	dungeon
#I	16680		Waist	
#I	16675		Feet	
#I	16681		Wrist	
#I	16677		Head	
#I	16674		Chest	
#I	16678		Legs	
#I	16679		Shoulder	
#X	c_black_dragon_mail	Black Dragon Mail	Crafted		2,3,4	4	T	crafted
#I	16984		Feet	
#I	15050		Chest	
#I	15052		Legs	
#I	15051		Shoulder	
#X	c_bloodmail_regalia	Bloodmail Regalia	Dungeon		2,3,4,5	5	T	dungeon
#I	14614		Waist	
#I	14616		Feet	
#I	14611		Chest	
#I	14612		Legs	
#X	c_bloodsoul_embrace	Bloodsoul Embrace	Crafted		3	3	T	crafted
#I	19690		Chest	
#I	19691		Shoulder	
#I	19692		Hands	
#X	c_bloody_gladiator_s_pursuit	Bloody Gladiator's Pursuit	PvP		2,4,6,8	8	T	pvp
#I	60357		Head	
#I	60356		Shoulder	
#I	60355		Chest	
#I	60354		Wrist	
#I	60353		Feet	
#I	60352		Legs	
#X	c_cryptstalker_armor	Cryptstalker Armor	T3		2,4,6,8	9		naxx
#I	22440		Feet	
#I	22442		Waist	
#I	22441		Hands	
#I	22438		Head	
#I	22439		Shoulder	
#I	22443		Wrist	
#I	23067		Finger	
#X	c_giantstalker_armor	Giantstalker Armor	T1		3,5,8	8	T	mc
#I	16851		Waist	
#I	16849		Feet	
#I	16850		Wrist	
#I	16848		Shoulder	
#I	16852		Hands	
#I	16846		Head	
#I	16847		Legs	
#X	c_major_mojo_infusion	Major Mojo Infusion	ZG		2	2	T	zg
#I	19925		Finger	
#X	c_predator_s_armor	Predator's Armor	ZG		2,3,5	5	T	zg
#I	19953		Trinket	
#I	19833		Wrist	
#I	19832		Waist	
#I	19831		Shoulder	
#X	c_spirit_of_eskhandar	Spirit of Eskhandar	World		4	4	T	world
#I	18204		Back	
#I	18205		Neck	
#X	c_striker_s_garb	Striker's Garb	AQ40		3,5	5		aq40
#I	21370		Chest	
#I	21368		Legs	
#I	21367		Shoulder	
#X	c_the_defiler_s_determination	The Defiler's Determination	PvP		2,3	3	T	pvp
#I	20158		Shoulder	
#I	20154		Feet	
#X	c_the_elements	The Elements	Dungeon		2,4,6,8	8	T	dungeon
#I	16670		Feet	
#I	16671		Wrist	
#I	16667		Head	
#I	16672		Hands	
#I	16668		Legs	
#I	16669		Shoulder	
#I	16666		Chest	
#X	c_the_gladiator	The Gladiator	Dungeon		2,3,4,5	5	T	dungeon
#I	11729		Head	
#I	11726		Chest	
#I	11728		Legs	
#I	11731		Feet	
#I	11730		Hands	
#X	c_the_highlander_s_determination	The Highlander's Determination	PvP		2,3	3	T	pvp
#I	20050		Feet	
#I	20055		Shoulder	
#X	c_trappings_of_the_unseen_path	Trappings of the Unseen Path	AQ20		2,3	3		aq20
#I	21403		Back	
#I	21402		Finger	
]], src = [[
2244	Rare spawn	World drop
2245	Rare spawn	World drop
2246	Rare spawn	World drop
2801	Rare spawn	World drop
5267	Rare spawn	Crafted
10837	Sunken Temple	Sunken Temple
11679	Blackrock Depths	Blackrock Depths
11702	Blackrock Depths	Blackrock Depths
11722	Blackrock Depths	Blackrock Depths
11726	Blackrock Depths	Blackrock Depths
11728	Blackrock Depths	Blackrock Depths
11729	Blackrock Depths	Blackrock Depths
11730	Blackrock Depths	Blackrock Depths
11731	Blackrock Depths	Blackrock Depths
11755	Blackrock Depths	Blackrock Depths
11814	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11816	Blackrock Depths	Blackrock Depths
11820	Blackrock Depths	Blackrock Depths
11926	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11931	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
12059	Quest	Quest
12544	Quest	Quest
12548	Quest	Quest
12552	Blackrock Depths	Blackrock Depths
12634	LBRS	Lower Blackrock Spire
12636	Crafted	Crafted
12653	LBRS	Lower Blackrock Spire
12774	Crafted	Crafted
12782	Crafted	Crafted
12783	Crafted	Crafted
12784	Crafted	Crafted
12940	UBRS	Upper Blackrock Spire
12953	UBRS	Upper Blackrock Spire
12964	UBRS	Upper Blackrock Spire
13003	Rare spawn	World drop
13015	Rare spawn	World drop
13022	Rare spawn	World drop
13023	Rare spawn	World drop
13036	Rare spawn	World drop
13056	Rare spawn	World drop
13090	UBRS	Upper Blackrock Spire
13098	UBRS	Upper Blackrock Spire
13122	Rare spawn	World drop
13130	Rare spawn	World drop
13135	Rare spawn	World drop
13163	LBRS	Lower Blackrock Spire
13173	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13182	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13211	LBRS	Lower Blackrock Spire
13255	LBRS	Lower Blackrock Spire
13260	UBRS	Upper Blackrock Spire
13284	LBRS	Lower Blackrock Spire
13340	Stratholme	Stratholme
13359	Stratholme	Stratholme
13368	Stratholme	Stratholme
13372	Stratholme	Stratholme
13373	Stratholme	Stratholme
13385	Stratholme	Stratholme
13397	Stratholme	Stratholme
13402	Stratholme	Stratholme
13965	Quest	Quest
13967	Scholomance	Scholomance
14536	Karazhan Crypt	Karazhan Crypt
14611	Scholomance	Scholomance
14612	Scholomance	Scholomance
14614	Scholomance	Scholomance
14615	Scholomance	Scholomance
14616	Scholomance	Scholomance
15050	Crafted	Crafted
15051	Crafted	Crafted
15052	Crafted	Crafted
15806	Quest	Quest
16007	Crafted	Crafted
16667	Scholomance	Scholomance
16668	Stratholme	Stratholme
16669	UBRS	Upper Blackrock Spire
16670	LBRS	Lower Blackrock Spire
16672	UBRS	Upper Blackrock Spire
16673	UBRS	Upper Blackrock Spire
16674	UBRS	Upper Blackrock Spire
16675	Stratholme	Stratholme
16676	LBRS	Lower Blackrock Spire
16677	Scholomance	Scholomance
16678	Stratholme	Stratholme
16679	LBRS	Lower Blackrock Spire
16680	UBRS	Upper Blackrock Spire
16681	Stratholme	Stratholme
16845	MC	Molten Core
16846	MC	Molten Core
16847	MC	Molten Core
16848	MC	Molten Core
16849	MC	Molten Core
16850	MC	Molten Core
16851	MC	Molten Core
16852	MC	Molten Core
16935	BWL	Blackwing Lair
16936	BWL	Blackwing Lair
16937	BWL	Blackwing Lair
16938	MC	Molten Core
16939	Ony	Onyxia's Lair
16940	BWL	Blackwing Lair
16941	BWL	Blackwing Lair
16942	BWL	Blackwing Lair
16984	Crafted	Crafted
17015	Crafted	Crafted
17016	Crafted	Crafted
17044	Quest	Quest
17063	MC	Molten Core
17065	MC	Molten Core
17067	Ony	Onyxia's Lair
17069	MC	Molten Core
17076	MC	Molten Core
17102	MC	Molten Core
17104	MC	Molten Core
17107	MC	Molten Core
17111	Lord Kazzak	World boss
17782	MC	Molten Core
18202	Azuregos	World boss
18203	MC	Molten Core
18204	Lord Kazzak	World boss
18205	Ony	Onyxia's Lair
18296	Dire Maul (East)	Dire Maul (East)
18310	Dire Maul (East)	Dire Maul (East)
18323	Dire Maul (East)	Dire Maul (East)
18324	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18378	Dire Maul (West)	Dire Maul (West)
18379	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18393	Dire Maul (West)	Dire Maul (West)
18394	Dire Maul (West)	Dire Maul (West)
18399	Hydraxian Waterlords	Reputation
18404	Ony	Quest
18484	Dire Maul (North)	Dire Maul (North)
18498	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18508	Crafted	Crafted
18511	Crafted	Crafted
18520	Dire Maul (North)	Dire Maul (North)
18522	Dire Maul (North)	Dire Maul (North)
18524	Dire Maul (North)	Dire Maul (North)
18530	Dire Maul (North)	Dire Maul (North)
18537	Dire Maul (North)	Dire Maul (North)
18538	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	World boss
18542	Azuregos	World boss
18680	Scholomance	Scholomance
18686	Scholomance	Scholomance
18689	Scholomance	Scholomance
18701	Karazhan Crypt	Karazhan Crypt
18725	Stratholme	Stratholme
18734	Stratholme	Stratholme
18737	Stratholme	Stratholme
18742	Stratholme	Stratholme
18759	Scholomance	Scholomance
18805	MC	Molten Core
18812	MC	Molten Core
18817	MC	Molten Core
18821	MC	Molten Core
18822	MC	Molten Core
18832	MC	Molten Core
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19088	Stormpike Guard	Reputation
19092	Stormpike Guard	Reputation
19095	Stormpike Guard	Reputation
19097	Stormpike Guard	Reputation
19099	Stormpike Guard	Reputation
19100	Stormpike Guard	Reputation
19103	Stormpike Guard	Reputation
19143	MC	Molten Core
19144	MC	Molten Core
19157	Crafted	Crafted
19167	Crafted	Crafted
19325	Stormpike Guard	Reputation
19334	BWL	Blackwing Lair
19346	BWL	Blackwing Lair
19350	BWL	Blackwing Lair
19352	BWL	Blackwing Lair
19353	BWL	Blackwing Lair
19354	BWL	Blackwing Lair
19362	BWL	Blackwing Lair
19363	BWL	Blackwing Lair
19364	BWL	Blackwing Lair
19365	BWL	Blackwing Lair
19373	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19380	BWL	Blackwing Lair
19383	BWL	Quest
19384	BWL	Quest
19393	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19406	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19433	BWL	Blackwing Lair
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
19582	Honor	PvP
19583	Honor	PvP
19690	Crafted	Crafted
19691	Crafted	Crafted
19692	Crafted	Crafted
19831	ZG	Zul'Gurub
19832	ZG	Zul'Gurub
19833	ZG	Zul'Gurub
19854	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19859	ZG	Zul'Gurub
19865	ZG	Zul'Gurub
19866	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19875	ZG	Zul'Gurub
19887	ZG	Zul'Gurub
19896	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19900	ZG	Zul'Gurub
19901	ZG	Zul'Gurub
19904	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19919	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19944	ZG	Zul'Gurub
19946	ZG	Zul'Gurub
19968	ZG	Zul'Gurub
19993	ZG	Zul'Gurub
20038	ZG	Zul'Gurub
20043	Honor	PvP
20050	Honor	PvP
20055	Honor	PvP
20068	Honor	PvP
20073	Honor	PvP
20150	Honor	PvP
20154	Honor	PvP
20158	Honor	PvP
20219	Quest	Quest
20257	ZG	Zul'Gurub
20260	ZG	Zul'Gurub
20380	Crafted	Crafted
20476	Crafted	Crafted
20477	Crafted	Crafted
20478	Crafted	Crafted
20479	Crafted	Crafted
20480	Crafted	Crafted
20481	Crafted	Crafted
20657	Abyssal Council	Event
20660	Abyssal Council	Event
20663	Abyssal Council	Event
20668	Abyssal Council	Event
20669	Abyssal Council	Event
20675	Abyssal Council	Event
20680	Abyssal Council	Event
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20721	Rare spawn	World drop
21182	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21189	Cenarion Circle	Reputation
22010	Quest	Quest upgrade
22011	Quest	Quest upgrade
22013	Quest	Quest upgrade
22015	Quest	Quest upgrade
22016	Quest	Quest upgrade
22017	Quest	Quest upgrade
22060	Quest	Quest upgrade
22061	Quest	Quest upgrade
22195	Crafted	Crafted
22207	Blackrock Depths	Blackrock Depths
22212	Blackrock Depths	Blackrock Depths
22232	LBRS	Lower Blackrock Spire
22242	Blackrock Depths	Blackrock Depths
22255	Blackrock Depths	Blackrock Depths
22269	UBRS	Upper Blackrock Spire
22314	Dire Maul (East)	Dire Maul (East)
22317	Blackrock Depths	Blackrock Depths
22318	Blackrock Depths	Blackrock Depths
22331	Scholomance	Scholomance
22337	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22343	UBRS	Upper Blackrock Spire
22404	Stratholme	Stratholme
22410	Stratholme	Stratholme
22659	Argent Dawn	Reputation
22664	Crafted	Crafted
22665	Crafted	Crafted
22666	Crafted	Crafted
22673	Honor	PvP
22690	Argent Dawn	Reputation
22712	ZG	Zul'Gurub
22715	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22748	Honor	PvP
23127	Dire Maul (West)	Dire Maul (West)
24222	Rare spawn	World drop
33078	BWL	Blackwing Lair
33123	Earthen Ring	Reputation
33126	Earthen Ring	Reputation
33131	Earthen Ring	Reputation
33143	Draenei Exiles	Reputation
33150	Ony	Onyxia's Lair
33156	Ony	Onyxia's Lair
33157	Ony	Onyxia's Lair
40080	Quest	Quest
41062	Rare spawn	Rare spawn
50189	Karazhan Crypt	Karazhan Crypt
50191	Karazhan Crypt	Karazhan Crypt
50429	The Black Morass	The Black Morass
55037	Wildhammer Clan	Reputation
55039	Wildhammer Clan	Reputation
55040	Wildhammer Clan	Reputation
55133	Quest	Quest
55244	Crafted	Crafted
55259	Crafted	Crafted
55263	Crafted	Crafted
55363	Crafted	Crafted
55364	Crafted	Crafted
55494	Cla'ckora	World boss
55495	Cla'ckora	World boss
55499	Cla'ckora	World boss
56062	BWL	Crafted
56065	Crafted	Crafted
56072	Crafted	Crafted
56094	Crafted	Crafted
58207	MC	Molten Core
58211	MC	Molten Core
58219	Thorium Brotherhood	Reputation
58239	MC	Molten Core
58252	Shen'dralar	Reputation
58257	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60006	Honor	PvP
60007	K10	Crafted
60008	K10	Crafted
60009	K10	Crafted
60293	Crafted	Crafted
60334	Quest	Quest
60348	Quest	Quest
60350	Honor	PvP
60351	Honor	PvP
60355	Honor	PvP
60356	Honor	PvP
60366	Honor	PvP
60383	Rare spawn	Rare spawn
60388	Rare spawn	Rare spawn
60410	Stormwind Vault	Stormwind Vault
60413	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60460	Quest	Quest
60465	Quest	Quest
60498	Quest	Quest
60499	Quest	Quest
60501	Stormwind Vault	Stormwind Vault
60503	Stormwind Vault	Stormwind Vault
60536	Quest	Quest
60547	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60563	Hateforge Quarry	Hateforge Quarry
60565	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60573	Crafted	Crafted
60574	Crafted	Crafted
60575	Crafted	Crafted
60576	Crafted	Crafted
60577	Crafted	Crafted
60578	Crafted	Crafted
60739	Quest	Quest
60784	Rare spawn	World drop
60792	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60806	Karazhan Crypt	Karazhan Crypt
60808	Karazhan Crypt	Karazhan Crypt
60997	Quest	Quest
61001	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61013	Wardens of Time	Reputation
61016	The Black Morass	The Black Morass
61017	The Black Morass	The Black Morass
61024	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61030	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61041	The Black Morass	The Black Morass
61046	The Black Morass	The Black Morass
61053	The Black Morass	The Black Morass
61054	The Black Morass	The Black Morass
61063	The Black Morass	The Black Morass
61249	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61266	K10	Lower Karazhan Halls
61272	K10	Lower Karazhan Halls
61273	K10	Lower Karazhan Halls
61274	K10	Lower Karazhan Halls
61275	K10	Lower Karazhan Halls
61278	K10	Lower Karazhan Halls
61279	K10	Lower Karazhan Halls
61280	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61452	K10	Lower Karazhan Halls
61453	K10	Lower Karazhan Halls
61528	Rare spawn	Rare spawn
61533	Rare spawn	Rare spawn
61534	Rare spawn	Rare spawn
61541	Rare spawn	Rare spawn
61545	Rare spawn	Rare spawn
61569	The Black Morass	The Black Morass
61571	The Black Morass	The Black Morass
61592	Stormwind Vault	Stormwind Vault
61595	Stormwind Vault	Stormwind Vault
65036	Crafted	Crafted
80506	Silvermoon Remnant	Reputation
80522	Silvermoon Remnant	Reputation
80523	Silvermoon Remnant	Reputation
80524	Silvermoon Remnant	Reputation
80525	Silvermoon Remnant	Reputation
80526	Silvermoon Remnant	Reputation
80528	Silvermoon Remnant	Reputation
80533	Silvermoon Remnant	Reputation
80534	Silvermoon Remnant	Reputation
80536	Silvermoon Remnant	Reputation
80537	Silvermoon Remnant	Reputation
80538	Silvermoon Remnant	Reputation
80546	Silvermoon Remnant	Reputation
80547	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80622	Revantusk Trolls	Reputation
80623	Revantusk Trolls	Reputation
80624	Revantusk Trolls	Reputation
80625	Revantusk Trolls	Reputation
80626	Revantusk Trolls	Reputation
80628	Revantusk Trolls	Reputation
80633	Revantusk Trolls	Reputation
80634	Revantusk Trolls	Reputation
80636	Revantusk Trolls	Reputation
80637	Revantusk Trolls	Reputation
80638	Revantusk Trolls	Reputation
80646	Revantusk Trolls	Reputation
80760	LBRS	Lower Blackrock Spire
81019	Stratholme	Stratholme
81122	Stratholme	Stratholme
81260	MC	Molten Core
81264	MC	Molten Core
81367	Rare spawn	Rare spawn
81369	Rare spawn	Rare spawn
81371	Rare spawn	Rare spawn
81372	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
82952	Quest	Quest
83258	Rare spawn	Rare spawn
83260	Rare spawn	Rare spawn
83267	Rare spawn	Rare spawn
83268	Rare spawn	Rare spawn
83269	Rare spawn	Rare spawn
83273	Rare spawn	Rare spawn
83445	Karazhan Crypt	Karazhan Crypt
83446	Karazhan Crypt	Karazhan Crypt
83452	Karazhan Crypt	Karazhan Crypt
83455	Karazhan Crypt	Karazhan Crypt
83461	Karazhan Crypt	Karazhan Crypt
83462	Karazhan Crypt	Karazhan Crypt
83565	Abyssal Council	Event
84603	Wardens of Time	Reputation
84604	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.HUNTER = { specs = { c1 = "c1", c2 = "c2", c3 = "c3", c4 = "c4" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c1 = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "a" }, fx = { Spirit = 50, Stamina = 50 } },
          { n = "Swiftness of Zanza", id = 20081, ic = "INV_Potion_31", tag = { c1 = "a" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = { ["@c1"] = "n" }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c1 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c1 = "n" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c1 = "n" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c1 = "n" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c1 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c1 = "n", ["@c1"] = "n" }, fx = { Armor = 450 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c1 = "n" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c1 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = { ["@c1"] = "n" }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = { ["@c1"] = "n" }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = { ["@c1"] = "n" }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c1"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { ["@c1"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c1"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c1 = "a" }, fx = { RAP = 45 } },
          { n = "Sour Mountain Berry", id = 51711, ic = "INV_Misc_Food_74", tag = { c1 = "a" } },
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
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c1 = "n" }, fx = { Crit = 2 } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c1 = "n", ["@c1"] = "n" } },
        } },
        { id = "ammo", rule = "cOne", items = {
          { n = "Miniature Cannon Balls", id = 13377, ic = "INV_Ammo_Bullet_02", tag = { c1 = "a" }, ak = "Bullet", dps = 20.5 },
          { n = "Doomshot", id = 12654, ic = "Ability_Hunter_CriticalShot", tag = { c1 = "a" }, ak = "Arrow", dps = 20 },
          { n = "Enchanted Thorium Shells", id = 42202, ic = "INV_Ammo_Bullet_03", tag = { c1 = "a" }, ak = "Bullet", dps = 19 },
          { n = "Rockshard Pellets", id = 11630, ic = "INV_Ammo_Bullet_02", tag = { c1 = "a" }, ak = "Bullet", dps = 18 },
          { n = "Thorium Shells", id = 15997, ic = "INV_Ammo_Bullet_03", tag = { c1 = "a" }, ak = "Bullet", dps = 17.5 },
          { n = "Ice Threaded Bullet", id = 19317, ic = "Spell_Frost_FrostBlast", tag = { c1 = "a" }, ak = "Bullet", dps = 16.5, afac = "A" },
          { n = "Ice Threaded Arrow", id = 19316, ic = "Spell_Frost_IceShard", tag = { c1 = "a" }, ak = "Arrow", dps = 16.5, afac = "A" },
          { n = "Mithril Gyro-Shot", id = 10513, ic = "INV_Ammo_Bullet_01", tag = { c1 = "a" }, ak = "Bullet", dps = 15 },
          { n = "Hi-Impact Mithril Slugs", id = 10512, ic = "INV_Ammo_Bullet_01", tag = { c1 = "a" }, ak = "Bullet", dps = 12.5 },
          { n = "Precision Arrow", id = 9399, ic = "INV_Ammo_Arrow_01", tag = { c1 = "a" }, ak = "Arrow", dps = 11.5 },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c1 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c1 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c1 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c1 = "n", ["@c1"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c1 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c1 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c1 = "a" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c1 = "a" } },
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
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c2 = "a" }, fx = { Spirit = 50, Stamina = 50 } },
          { n = "Swiftness of Zanza", id = 20081, ic = "INV_Potion_31", tag = { c2 = "a" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = { ["@c2"] = "n" }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c2 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c2 = "n" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c2 = "n" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c2 = "n" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c2 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c2 = "n", ["@c2"] = "n" }, fx = { Armor = 450 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c2 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c2 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c2 = "n" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c2 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = { ["@c2"] = "n" }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = { ["@c2"] = "n" }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = { ["@c2"] = "n" }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c2"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { ["@c2"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c2"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c2 = "a" }, fx = { RAP = 45 } },
          { n = "Sour Mountain Berry", id = 51711, ic = "INV_Misc_Food_74", tag = { c2 = "a" } },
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
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c2 = "n" }, fx = { Crit = 2 } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c2 = "n", ["@c2"] = "n" } },
        } },
        { id = "ammo", rule = "cOne", items = {
          { n = "Miniature Cannon Balls", id = 13377, ic = "INV_Ammo_Bullet_02", tag = { c2 = "a" }, ak = "Bullet", dps = 20.5 },
          { n = "Doomshot", id = 12654, ic = "Ability_Hunter_CriticalShot", tag = { c2 = "a" }, ak = "Arrow", dps = 20 },
          { n = "Enchanted Thorium Shells", id = 42202, ic = "INV_Ammo_Bullet_03", tag = { c2 = "a" }, ak = "Bullet", dps = 19 },
          { n = "Rockshard Pellets", id = 11630, ic = "INV_Ammo_Bullet_02", tag = { c2 = "a" }, ak = "Bullet", dps = 18 },
          { n = "Thorium Shells", id = 15997, ic = "INV_Ammo_Bullet_03", tag = { c2 = "a" }, ak = "Bullet", dps = 17.5 },
          { n = "Ice Threaded Bullet", id = 19317, ic = "Spell_Frost_FrostBlast", tag = { c2 = "a" }, ak = "Bullet", dps = 16.5, afac = "A" },
          { n = "Ice Threaded Arrow", id = 19316, ic = "Spell_Frost_IceShard", tag = { c2 = "a" }, ak = "Arrow", dps = 16.5, afac = "A" },
          { n = "Mithril Gyro-Shot", id = 10513, ic = "INV_Ammo_Bullet_01", tag = { c2 = "a" }, ak = "Bullet", dps = 15 },
          { n = "Hi-Impact Mithril Slugs", id = 10512, ic = "INV_Ammo_Bullet_01", tag = { c2 = "a" }, ak = "Bullet", dps = 12.5 },
          { n = "Precision Arrow", id = 9399, ic = "INV_Ammo_Arrow_01", tag = { c2 = "a" }, ak = "Arrow", dps = 11.5 },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c2 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c2 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c2 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c2 = "a" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c2 = "a" } },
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
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c3 = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c3 = "a" }, fx = { Spirit = 50, Stamina = 50 } },
          { n = "Swiftness of Zanza", id = 20081, ic = "INV_Potion_31", tag = { c3 = "a" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = { ["@c3"] = "n" }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c3 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c3 = "n" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c3 = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c3 = "a" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c3 = "a" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c3 = "n", ["@c3"] = "n" }, fx = { Armor = 450 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c3 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c3 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c3 = "n" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c3 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = { ["@c3"] = "n" }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = { ["@c3"] = "n" }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = { ["@c3"] = "n" }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c3"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { ["@c3"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c3"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c3 = "a" }, fx = { RAP = 45 } },
          { n = "Sour Mountain Berry", id = 51711, ic = "INV_Misc_Food_74", tag = { c3 = "a" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c3 = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c3 = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c3 = "o" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c3 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c3 = "n" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c3 = "b" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c3 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c3 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c3 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c3 = "a" }, fx = { Crit = 2 } },
          { n = "Consecrated Sharpening Stone", id = 23122, ic = "INV_Stone_SharpeningStone_02", tag = { c3 = "u" } },
        } },
        { id = "ammo", rule = "cOne", items = {
          { n = "Miniature Cannon Balls", id = 13377, ic = "INV_Ammo_Bullet_02", tag = { c3 = "a" }, ak = "Bullet", dps = 20.5 },
          { n = "Doomshot", id = 12654, ic = "Ability_Hunter_CriticalShot", tag = { c3 = "a" }, ak = "Arrow", dps = 20 },
          { n = "Enchanted Thorium Shells", id = 42202, ic = "INV_Ammo_Bullet_03", tag = { c3 = "a" }, ak = "Bullet", dps = 19 },
          { n = "Rockshard Pellets", id = 11630, ic = "INV_Ammo_Bullet_02", tag = { c3 = "a" }, ak = "Bullet", dps = 18 },
          { n = "Thorium Shells", id = 15997, ic = "INV_Ammo_Bullet_03", tag = { c3 = "a" }, ak = "Bullet", dps = 17.5 },
          { n = "Ice Threaded Bullet", id = 19317, ic = "Spell_Frost_FrostBlast", tag = { c3 = "a" }, ak = "Bullet", dps = 16.5, afac = "A" },
          { n = "Ice Threaded Arrow", id = 19316, ic = "Spell_Frost_IceShard", tag = { c3 = "a" }, ak = "Arrow", dps = 16.5, afac = "A" },
          { n = "Mithril Gyro-Shot", id = 10513, ic = "INV_Ammo_Bullet_01", tag = { c3 = "a" }, ak = "Bullet", dps = 15 },
          { n = "Hi-Impact Mithril Slugs", id = 10512, ic = "INV_Ammo_Bullet_01", tag = { c3 = "a" }, ak = "Bullet", dps = 12.5 },
          { n = "Precision Arrow", id = 9399, ic = "INV_Ammo_Arrow_01", tag = { c3 = "a" }, ak = "Arrow", dps = 11.5 },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c3 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c3 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c3 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c3 = "n", ["@c3"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c3 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c3 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c3 = "a" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c3 = "a" } },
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
      c4 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c4 = "o" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c4 = "a" }, fx = { Spirit = 50, Stamina = 50 } },
          { n = "Swiftness of Zanza", id = 20081, ic = "INV_Potion_31", tag = { c4 = "a" } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = {  }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c4 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c4 = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c4 = "n" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c4 = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c4 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c4 = "n", ["@c4"] = "n" }, fx = { Armor = 450 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c4 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c4 = "a" }, fx = { Agility = 25, Crit = 2, SpellDmg = 15 } },
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c4 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c4 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Smoked Desert Dumplings", id = 20452, ic = "INV_Misc_Food_64", tag = {  }, fx = { Strength = 20 } },
          { n = "Power Mushroom", id = 51720, ic = "inv_mushroom_14", tag = {  }, fx = { Strength = 20 } },
          { n = "Mightfish Steak", id = 13934, ic = "INV_Misc_Food_47", tag = {  }, fx = { Strength = 20 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Hardened Mushroom", id = 51717, ic = "inv_mushroom_15", tag = {  }, fx = { Stamina = 25 } },
          { n = "Dirge's Kickin' Chimaerok Chops", id = 21023, ic = "INV_Misc_Food_65", tag = {  }, fx = { Dodge = 2, Stamina = 30 } },
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c4"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { ["@c4"] = "n" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c4"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c4 = "a" }, fx = { RAP = 45 } },
          { n = "Sour Mountain Berry", id = 51711, ic = "INV_Misc_Food_74", tag = { c4 = "a" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c4 = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c4 = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c4 = "n" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c4 = "o" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c4 = "n" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c4 = "n" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c4 = "b" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c4 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c4 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c4 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c4 = "n" }, fx = { Crit = 2 } },
        } },
        { id = "ammo", rule = "cOne", items = {
          { n = "Miniature Cannon Balls", id = 13377, ic = "INV_Ammo_Bullet_02", tag = { c4 = "a" }, ak = "Bullet", dps = 20.5 },
          { n = "Doomshot", id = 12654, ic = "Ability_Hunter_CriticalShot", tag = { c4 = "a" }, ak = "Arrow", dps = 20 },
          { n = "Enchanted Thorium Shells", id = 42202, ic = "INV_Ammo_Bullet_03", tag = { c4 = "a" }, ak = "Bullet", dps = 19 },
          { n = "Rockshard Pellets", id = 11630, ic = "INV_Ammo_Bullet_02", tag = { c4 = "a" }, ak = "Bullet", dps = 18 },
          { n = "Thorium Shells", id = 15997, ic = "INV_Ammo_Bullet_03", tag = { c4 = "a" }, ak = "Bullet", dps = 17.5 },
          { n = "Ice Threaded Bullet", id = 19317, ic = "Spell_Frost_FrostBlast", tag = { c4 = "a" }, ak = "Bullet", dps = 16.5, afac = "A" },
          { n = "Ice Threaded Arrow", id = 19316, ic = "Spell_Frost_IceShard", tag = { c4 = "a" }, ak = "Arrow", dps = 16.5, afac = "A" },
          { n = "Mithril Gyro-Shot", id = 10513, ic = "INV_Ammo_Bullet_01", tag = { c4 = "a" }, ak = "Bullet", dps = 15 },
          { n = "Hi-Impact Mithril Slugs", id = 10512, ic = "INV_Ammo_Bullet_01", tag = { c4 = "a" }, ak = "Bullet", dps = 12.5 },
          { n = "Precision Arrow", id = 9399, ic = "INV_Ammo_Arrow_01", tag = { c4 = "a" }, ak = "Arrow", dps = 11.5 },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c4 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c4 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c4 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c4 = "n", ["@c4"] = "n" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c4 = "n", ["@c4"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c4 = "b" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c4 = "u" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c4 = "a" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c4 = "a" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, ic = "INV_Misc_Food_45", tag = { c4 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, ic = "INV_Misc_Food_55", tag = { c4 = "s" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c4 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c4 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c4 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c4 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c4 = "s" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c4 = "s" } },
        } },
        { id = "salve", rule = "cStack", items = {
          { n = "Major Healing Salve", id = 42129, ic = "major_healing_salve_1", tag = { c4 = "s" } },
        } },
      },
} }
