-- OctoGear class data: Warrior. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1797551662-7a97. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.WARRIOR = { version = "1797551662-7a97", specs = {
  { key = "c1", name = "Arms", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.0, ["Agility"] = 1.8, ["Crit"] = 37, ["Hit"] = 19.5, ["Haste"] = 20.7, ["Armor Pen"] = 0.42, ["WSkill"] = 10.8, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "Fury sim values (WarriorSim-TurtleWoW) with crit from Khoni's guide (Arms: 1% crit = 37 AP) (estimated, pinned for review); Strength 2.0 and Agility 1.8 solo (rule 22: WarriorSim without other players' buffs, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
19372		124.1	ok		bwl										
61291		117.0	ok		kara10										
47248		101.0	ok		bwl										
60365		98.5	pvp		pvp	p									
60562		94.0	ok		dungeon										
47240		85.2	ok		mc										
20263		81.8	ok		zg										
81131		81.0	ok		dungeon										
61047		80.0	ok		dungeon										
60291		78.5	ok		dungeon										
21999		73.0	ok		dungeon										
22411		67.0	ok		dungeon										
81124		63.0	ok		dungeon										
60437		62.0	ok		rare										
22091		53.6	ok		dungeon										
16731		46.2	ok		dungeon										
61003		45.6	ok		rep										
61590		37.8	ok		dungeon										
20551		37.0	ok		crafted										
16727		36.8	ok		dungeon										
55530		36.0	ok		crafted										
11746		36.0	ok		dungeon										
16963		34.0	ok		ony										
18718		32.0	ok		dungeon										
16866		30.0	ok		mc										
82953		30.0	ok		dungeon										
22223		30.0	ok		dungeon										
12620		24.0	ok		dungeon										
#R
#S	Neck	1
18404		78.1	ok		ony										
19856		77.0	ok		zg										
19377		73.5	ok		bwl										
22659		67.0	ok		rep										
60997		57.7	ok		dungeon										
19491		54.2	ok		rep										
18205		49.6	ok		ony										
22340		46.5	ok		dungeon										
61029		44.0	ok		dungeon										
56072		41.4	ok		crafted										
60348		35.5	ok		dungeon										
17782		35.0	ok		mc										
11933		32.0	ok		dungeon										
61012		30.4	ok		rep										
17044		30.0	ok		dungeon										
19534		28.8	pvp		pvp	p									
19538		28.8	pvp	A	pvp	p									
12059		27.2	ok		dungeon										
18381		27.0	ok		dungeon										
19383		25.2	ok		bwl										
60460		24.0	ok		dungeon										
17111		23.4	ok		world										
13177		23.4	ok		dungeon										
81374		23.4	ok		rare										
20695		20.0	ok		rare										
33143		19.0	ok		rep										
17065		18.0	ok		mc										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
11755		12.0	ok		dungeon										
#R
#S	Shoulders	1
19394		83.6	ok		bwl										
61649		83.4	ok		rep										
47249		81.3	ok		bwl										
20057		76.4	ok	A	pvp										
20212		76.4	ok	H	pvp										
47241		75.0	ok		mc										
22001		68.9	ok		dungeon										
60364		63.5	pvp		pvp	p									
22093		63.3	ok		dungeon										
60567		55.2	ok		dungeon										
19878		51.8	ok		zg										
60292		49.0	ok		dungeon										
61038		40.0	ok		dungeon										
16733		38.2	ok		dungeon										
55531		32.0	ok		crafted										
16868		30.0	ok		mc										
18493		30.0	ok		dungeon										
60433		28.6	ok		dungeon										
13405		28.0	ok		dungeon										
16961		26.0	ok		bwl										
16729		25.2	ok		dungeon										
12557		24.6	ok		dungeon										
58255		24.0	ok		rep										
13166		20.0	ok		dungeon										
20683		19.5	ok		rep										
19695		19.5	ok		rep										
18384		12.0	ok		dungeon										
#R
#S	Cloak	1
20691		67.7	ok		rep										
17102		67.5	ok		mc										
61249		63.5	ok		kara10										
19436		60.8	ok		bwl										
18541		59.5	ok		world										
61010		58.7	ok		rep										
58258		52.8	ok		rep										
20068		50.2	ok	H	pvp										
20073		50.2	ok	A	pvp										
19398		50.0	ok		bwl										
20219		49.0	ok		dungeon										
13340		47.0	ok		dungeon										
21187		46.5	ok		rep										
55040		45.9	ok		rep										
19907		42.9	ok		zg										
23127		38.0	ok		dungeon										
18204		37.0	ok		world										
80506		34.2	ok		rep										
80606		34.2	ok		rep										
22337		34.0	ok		dungeon										
22269		30.6	ok		dungeon										
18511		30.6	ok		dungeon										
13397		28.4	ok		dungeon										
22712		28.0	ok		zg										
12552		27.0	ok		dungeon										
13122		27.0	ok		rare										
18328		26.0	ok		dungeon										
18689		24.0	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
17107		18.0	ok		mc										
60804		18.0	ok		dungeon										
18734		16.0	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
11930		12.6	ok		dungeon										
81373		12.6	ok		rare										
#R
#S	Chest	1
47250		128.0	ok		bwl										
80507		91.0	ok		rep										
80607		91.0	ok		rep										
22089		90.6	ok		dungeon										
60363		86.0	pvp		pvp	p									
21997		84.9	ok		dungeon										
47242		83.5	ok		mc										
60290		75.0	ok		dungeon										
19822		73.0	ok		zg										
83441		66.0	ok		dungeon										
61037		50.0	ok		dungeon										
16730		48.0	ok		dungeon										
60426		42.0	ok		dungeon										
11678		41.8	ok		dungeon										
16865		40.0	ok		mc										
13394		38.0	ok		dungeon										
55532		38.0	ok		crafted										
16966		34.0	ok		bwl										
18503		32.0	ok		dungeon										
16726		26.0	ok		dungeon										
22669		24.0	ok		crafted										
12618		24.0	ok		dungeon										
13168		24.0	ok		dungeon										
19693		19.5	ok		rep										
#R
#S	Wrists	1
33080		75.0	ok		bwl										
47251		68.8	ok		bwl										
19578		57.8	pvp		pvp	p									
61366		56.7	ok		crafted										
12936		56.5	ok		dungeon										
21184		56.0	ok		rep										
47243		53.6	ok		mc										
19824		49.4	ok		zg										
13400		49.0	ok		dungeon										
19580		46.6	pvp		pvp	p									
55500		44.7	ok		world										
21996		38.0	ok		dungeon										
22088		34.2	ok		dungeon										
18533		34.0	ok		dungeon										
22205		32.6	ok		dungeon										
60362		32.0	pvp		pvp	p									
83459		30.0	ok		dungeon										
16959		26.0	ok		bwl										
60429		24.0	ok		dungeon										
18754		24.0	ok		dungeon										
16861		22.0	ok		mc										
16722		21.2	ok		dungeon										
16735		19.4	ok		dungeon										
13951		12.6	ok		dungeon										
22671		12.0	ok		crafted										
#R
#S	Gloves	1
47252		96.5	ok		bwl										
22714		94.5	ok		zg										
47244		77.1	ok		mc										
58223		77.0	ok		rep										
21998		77.0	ok		dungeon										
60791		73.5	ok		dungeon										
60359		73.0	pvp		pvp	p									
60625		64.1	ok		dungeon										
16863		63.5	ok		mc										
58210		59.0	ok		mc										
22090		59.0	ok		dungeon										
13162		55.0	ok		dungeon										
80510		48.0	ok		rep										
80610		48.0	ok		rep										
18722		44.0	ok		dungeon										
60287		40.0	ok		dungeon										
11745		40.0	ok		dungeon										
16737		39.4	ok		dungeon										
12639		37.0	ok		crafted										
60432		34.4	ok		dungeon										
16964		34.0	ok		bwl										
19894		34.0	ok		zg										
14525		30.0	ok		dungeon										
16724		28.0	ok		dungeon										
19057		24.0	ok		rep										
19164		21.6	ok		dungeon										
22670		18.0	ok		crafted										
13072		18.0	ok		rare										
18326		16.0	ok		dungeon										
#R
#S	Waist	1
19137		118.5	ok		mc										
61758		102.2	ok		dungeon										
19392		89.5	ok		bwl										
47253		89.0	ok		bwl										
19823		87.0	ok		zg										
80509		83.0	ok		rep										
80609		83.0	ok		rep										
61648		77.4	ok		rep										
21994		71.1	ok		dungeon										
20041		71.0	ok	A	pvp										
20204		71.0	ok	H	pvp										
47245		69.5	ok		mc										
22086		59.0	ok		dungeon										
81376		58.6	ok		rare										
60358		55.5	pvp		pvp	p									
18547		53.2	ok		world										
13142		49.5	ok		dungeon										
19087		48.6	ok	H	rep										
19091		48.6	ok	A	rep										
16864		42.0	ok		mc										
33125		41.1	ok		rep										
16736		40.6	ok		dungeon										
16960		40.0	ok		bwl										
13502		40.0	ok		dungeon										
60730		37.6	ok		rep										
13384		36.2	ok		dungeon										
13077		34.2	ok		rare										
18529		34.0	ok		dungeon										
50188		26.6	ok		dungeon										
61062		24.0	ok		dungeon										
19051		24.0	ok		rep										
16723		20.0	ok		dungeon										
50428		18.0	ok		dungeon										
#R
#S	Legs	1
19402		132.7	ok		bwl										
61365		122.7	ok		crafted										
22651		118.5	pvp	H	pvp	p									
22672		118.5	pvp	A	pvp	p									
47254		114.2	ok		bwl										
60289		108.0	ok		dungeon										
22000		106.8	ok		dungeon										
80511		92.4	ok		rep										
80611		92.4	ok		rep										
47246		89.0	ok		mc										
22092		87.0	ok		dungeon										
83466		84.4	ok		dungeon										
18380		83.2	ok		dungeon										
60360		81.0	pvp		pvp	p									
58228		80.7	ok		rep										
14554		76.0	ok		rare										
19855		72.0	ok		zg										
16732		65.8	ok		dungeon										
13075		57.0	ok		rare										
11802		56.0	ok		dungeon										
16728		54.4	ok		dungeon										
55058		49.6	ok		rep										
16867		48.0	ok		mc										
60434		44.2	ok		dungeon										
12619		40.0	ok		dungeon										
19694		39.0	ok		rep										
16962		38.0	ok		mc										
61591		37.6	ok		dungeon										
20671		37.0	ok		rep										
18861		36.0	ok		mc										
12935		26.0	ok		dungeon										
13498		24.0	ok		dungeon										
#R
#S	Boots	1
58215		59.0	ok		mc										
19387		95.5	ok		bwl										
47255		86.7	ok		bwl										
61367		68.8	ok		crafted										
80508		64.6	ok		rep										
80608		64.6	ok		rep										
47247		59.5	ok		mc										
21995		59.5	ok		dungeon										
20048		53.2	ok	A	pvp										
20208		53.2	ok	H	pvp										
12555		51.4	ok		dungeon										
61246		50.5	ok		kara10										
13070		44.2	ok		rare										
22087		42.0	ok		dungeon										
61036		40.2	ok		dungeon										
58220		40.0	ok		rep										
18692		38.2	ok		dungeon										
13259		38.0	ok		dungeon										
60361		34.0	pvp		pvp	p									
22270		31.0	ok		dungeon										
60435		30.8	ok		dungeon										
16862		30.0	ok		mc										
60288		30.0	ok		dungeon										
16965		26.0	ok		bwl										
16734		23.2	ok		dungeon										
13381		20.0	ok		dungeon										
16725		16.0	ok		dungeon										
19913		14.4	ok		zg										
61007		14.4	ok		rep										
81362		6.0	ok		rare										
#R
#S	Rings	2
18821		77.0	ok		mc										
19325		72.5	ok		rep										
19432		69.6	ok		bwl										
21182		68.5	ok		rep										
17063		67.8	ok		mc										
19384		67.5	ok		bwl										
19898		57.0	ok		zg										
56094		53.1	ok		dungeon										
13098		53.0	ok		dungeon										
60006		51.0	pvp		pvp	p									
60739		50.6	ok		dungeon										
61545		49.5	ok		rare										
12548		49.0	ok		dungeon										
80760		48.5	ok		dungeon										
18500		46.5	ok		dungeon										
19510		45.6	pvp	H	pvp	p									
19514		45.6	pvp		pvp	p									
56065		45.0	ok		crafted										
19925		44.7	ok		zg										
81367		40.0	ok		rare										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
55259		39.4	ok		dungeon										
60366		38.0	pvp		pvp	p									
60561		36.0	ok		dungeon										
61262		36.0	ok		kara10										
20721		35.6	ok		rare										
22255		35.6	ok		dungeon										
41062		34.2	ok		rare										
2246		32.6	ok		rare										
19873		32.4	ok		zg										
60499		32.4	ok		dungeon										
60793		28.6	ok		dungeon										
18522		28.0	ok		dungeon										
18701		27.0	ok		dungeon										
19376		25.2	ok		bwl										
60465		24.0	ok		dungeon										
56062		22.8	ok		bwl										
61034		21.6	ok		dungeon										
55263		21.6	ok		crafted										
60334		21.4	ok		dungeon										
60547		21.0	ok		dungeon										
18399		20.6	ok		rep										
33123		20.0	ok		rep										
21189		19.5	ok		rep										
83268		19.5	ok		rare										
13373		17.4	ok		dungeon										
22331		14.0	ok		dungeon										
12544		8.0	ok		dungeon										
50189		5.4	ok		dungeon										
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
60570		9.0	ok		dungeon										
#R
#S	2H Weapon	1
19364		1232.6	ok		bwl										
19353		1079.8	ok		bwl										
19357		1159.1	ok		bwl										
33150		1135.5	ok		ony										
17076		1099.6	ok		mc										
17104		1098.6	ok		mc										
19334		1084.0	ok		bwl										
18822		989.8	ok		mc										
19358		1066.0	ok		bwl										
19354		997.4	ok		bwl										
61277		989.4	ok		kara10										
19854		976.4	ok		zg										
18542		973.8	ok		world										
19323		971.6	ok		rep										
2801		952.5	ok		rare										
55495		951.4	ok		world										
81369		950.8	ok		rare										
18538		949.6	ok		dungeon										
19944		941.6	ok		zg										
19167		940.0	ok		dungeon										
55504		921.9	ok		world										
19900		901.4	ok		zg										
17073		898.4	ok		mc										
60498		878.6	ok		dungeon										
84603		876.8	ok		rep										
83440		875.6	ok		dungeon										
80531		866.8	ok		rep										
80534		866.8	ok		rep										
80537		866.8	ok		rep										
80538		866.8	ok		rep										
80547		866.8	ok		rep										
80631		866.8	ok		rep										
80634		866.8	ok		rep										
80637		866.8	ok		rep										
80638		866.8	ok		rep										
20696		859.2	ok		rare										
19946		858.0	ok		zg										
18520		851.6	ok		dungeon										
61016		848.6	ok		dungeon										
60293		843.2	ok		dungeon										
61595		841.1	ok		dungeon										
50429		837.9	ok		dungeon										
83461		835.3	ok		dungeon										
61044		827.5	ok		dungeon										
61030		823.4	ok		dungeon										
60413		815.4	ok		dungeon										
12784		815.2	ok		dungeon										
20660		799.2	ok		rep										
83262		799.0	ok		rare										
60383		798.8	ok		rare										
18725		798.6	ok		dungeon										
20669		794.6	ok		rep										
22314		793.8	ok		dungeon										
13163		791.6	ok		dungeon										
61532		757.6	ok		rare										
18324		784.8	ok		dungeon										
12796		783.2	ok		dungeon										
11931		780.0	ok		dungeon										
11921		778.1	ok		dungeon										
13167		777.6	ok		dungeon										
13372		777.6	ok		dungeon										
60808		774.2	ok		dungeon										
55037		773.8	ok		rep										
18759		766.6	ok		dungeon										
12782		755.8	ok		dungeon										
13056		755.2	ok		rare										
13003		736.0	ok		rare										
33140		730.4	ok		rep										
11816		727.4	ok		dungeon										
13047		723.8	ok		rare										
61534		719.8	ok		rare										
22208		715.8	ok		dungeon										
12776		712.4	ok		dungeon										
11803		701.4	ok		dungeon										
40080		668.0	ok		dungeon										
18420		97.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		938.6	ok		bwl										
19346		828.4	ok		bwl										
33157		821.6	ok		ony										
19352		872.2	ok		bwl										
19365		865.2	ok		bwl										
19335		804.8	ok		bwl										
19351		802.2	ok		bwl										
18348		805.0	ok		ony										
19362		760.6	ok		bwl										
18805		794.0	ok		mc										
18832		793.6	ok		mc										
61453		740.0	ok		kara10										
19859		760.8	ok		zg										
19865		760.8	ok		zg										
83564		695.8	ok		rep										
55041		737.0	ok		rep										
55494		718.4	ok		world										
83269		704.8	ok		rare										
84600		701.5	ok		rep										
17015		700.8	ok		dungeon										
81260		696.4	ok		mc										
22384		696.3	ok		crafted										
19542		695.8	pvp		pvp	p									
19546		695.8	pvp	A	pvp	p									
19896		695.0	ok		zg										
17016		693.9	ok		dungeon										
58257		693.8	ok		rep										
19550		686.0	pvp	H	pvp	p									
19554		686.0	pvp		pvp	p									
61452		684.9	ok		kara10										
18203		679.2	ok		mc										
61001		655.8	ok		rep										
81003		625.8	ok		zg										
61278		646.8	ok		kara10										
19968		639.8	ok		zg										
19901		639.2	ok		zg										
83446		637.4	ok		dungeon										
60410		635.4	ok		dungeon										
83445		634.2	ok		dungeon										
80528		628.2	ok		rep										
80530		628.2	ok		rep										
80533		628.2	ok		rep										
80536		628.2	ok		rep										
80628		628.2	ok		rep										
80630		628.2	ok		rep										
80633		628.2	ok		rep										
80636		628.2	ok		rep										
19103		626.4	ok		rep										
19104		626.4	ok		rep										
12783		626.0	ok		dungeon										
12940		624.6	ok		dungeon										
2244		623.6	ok		rare										
61063		623.4	ok		dungeon										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
61046		618.8	ok		dungeon										
19099		613.0	ok		rep										
19100		613.0	ok		rep										
22322		601.2	ok		dungeon										
13368		599.8	ok		dungeon										
20675		599.2	ok		rep										
60416		596.8	ok		dungeon										
5267		596.2	ok		rare										
18498		563.0	ok		dungeon										
15806		594.2	ok		dungeon										
61541		592.8	ok		rare										
13006		592.6	ok		rare										
18737		591.8	ok		dungeon										
22317		591.6	ok		dungeon										
60806		591.5	ok		dungeon										
18484		588.0	ok		dungeon										
18376		583.8	ok		dungeon										
13015		578.0	ok		rare										
20657		577.0	ok		rep										
18683		576.8	ok		dungeon										
22404		572.8	ok		dungeon										
13204		569.6	ok		dungeon										
13036		569.4	ok		rare										
58216		566.8	ok		rep										
81372		553.8	ok		rare										
18671		553.2	ok		rep										
10837		550.9	ok		dungeon										
18310		550.8	ok		dungeon										
12774		546.6	ok		crafted										
60543		513.8	ok		dungeon										
24222		543.0	ok		rare										
60565		541.4	ok		dungeon										
13182		540.4	ok		dungeon										
11702		537.8	ok		dungeon										
18044		535.4	ok		dungeon										
60536		530.6	ok		dungeon										
11805		523.8	ok		dungeon										
#R
#S	Off-hand	1
55133		526.2	ok		dungeon										
61755		380.3	ok		dungeon										
19866		375.3	ok		zg										
58207		364.8	ok		mc										
18392		285.6	ok		dungeon										
18202		343.2	ok		world										
61571		304.8	ok		dungeon										
60431		62.2	ok		dungeon										
13385		30.4	ok		dungeon										
55244		20.4	ok		crafted										
#R
#S	Ranged	1
33156		55.0	ok		ony										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
13173		26.6	ok		dungeon										
18323		24.9	ok		dungeon										
19350		24.0	ok		bwl										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
83452		21.6	ok		dungeon										
58239		20.7	ok		mc										
22318		20.0	ok		dungeon										
20038		19.8	ok		zg										
18680		19.8	ok		dungeon										
19993		18.0	ok		zg										
13023		18.0	ok		rare										
33078		16.0	ok		bwl										
13022		14.4	ok		rare										
20663		10.8	ok		rep										
19558		9.0	pvp	H	pvp	p									
19562		9.0	pvp		pvp	p									
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Agility +8	14.4	ok			Agility:8
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
#G	Neck/Ring
	+6 Strength	12.0	ok			Strength:6
	All Stats +3	11.4	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility	10.8	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.4	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	11.4	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Strength +9	18.0	ok			Strength:9
	Strength +7	14.0	ok			Strength:7
	Agility +7	12.6	ok			Agility:7
	Strength +5	10.0	ok			Strength:5
#G	Gloves
	Agility +7	12.6	ok			Agility:7
	Agility +5	9.0	ok			Agility:5
#G	Waist
	+6 Agility	10.8	ok			Agility:6
#G	Legs
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.4	ok			Agility:8
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
#G	Boots
	Agility +7	12.6	ok			Agility:7
	Agility +3	5.4	ok			Agility:3
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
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
  { key = "c2", name = "Fury", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.0, ["Agility"] = 1.8, ["Crit"] = 34.0, ["Hit"] = 19.5, ["Haste"] = 20.7, ["Armor Pen"] = 0.42, ["WSkill"] = 10.8, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "WarriorSim-TurtleWoW (Thrunk112, Turtle 1.18.1), Turtle pre-raid gear, dual wield, 4 x 50,000 runs, 5 Dec 2026 (per 1 attack power); Strength 2.0 and Agility 1.8 solo (rule 22: WarriorSim without other players' buffs, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
19372		124.1	ok		bwl										
61291		114.0	ok		kara10										
47248		98.0	ok		bwl										
60365		95.5	pvp		pvp	p									
60562		88.0	ok		dungeon										
47240		85.2	ok		mc										
20263		81.8	ok		zg										
61047		80.0	ok		dungeon										
60291		78.5	ok		dungeon										
81131		78.0	ok		dungeon										
21999		70.0	ok		dungeon										
22411		67.0	ok		dungeon										
60437		62.0	ok		rare										
81124		60.0	ok		dungeon										
22091		53.6	ok		dungeon										
16731		46.2	ok		dungeon										
61003		45.6	ok		rep										
61590		37.8	ok		dungeon										
16727		36.8	ok		dungeon										
55530		36.0	ok		crafted										
11746		36.0	ok		dungeon										
16963		34.0	ok		ony										
20551		34.0	ok		crafted										
18718		32.0	ok		dungeon										
16866		30.0	ok		mc										
82953		30.0	ok		dungeon										
22223		30.0	ok		dungeon										
12620		24.0	ok		dungeon										
#R
#S	Neck	1
18404		75.1	ok		ony										
19856		74.0	ok		zg										
19377		73.5	ok		bwl										
22659		64.0	ok		rep										
60997		54.7	ok		dungeon										
19491		54.2	ok		rep										
18205		46.6	ok		ony										
22340		46.5	ok		dungeon										
61029		44.0	ok		dungeon										
56072		41.4	ok		crafted										
60348		35.5	ok		dungeon										
17782		35.0	ok		mc										
11933		32.0	ok		dungeon										
61012		30.4	ok		rep										
17044		30.0	ok		dungeon										
19534		28.8	pvp		pvp	p									
19538		28.8	pvp	A	pvp	p									
12059		27.2	ok		dungeon										
18381		27.0	ok		dungeon										
19383		25.2	ok		bwl										
60460		24.0	ok		dungeon										
17111		23.4	ok		world										
13177		23.4	ok		dungeon										
81374		23.4	ok		rare										
20695		20.0	ok		rare										
33143		19.0	ok		rep										
17065		18.0	ok		mc										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
11755		12.0	ok		dungeon										
#R
#S	Shoulders	1
19394		83.6	ok		bwl										
61649		83.4	ok		rep										
47249		81.3	ok		bwl										
20057		76.4	ok	A	pvp										
20212		76.4	ok	H	pvp										
47241		72.0	ok		mc										
22001		68.9	ok		dungeon										
60364		63.5	pvp		pvp	p									
22093		63.3	ok		dungeon										
60567		55.2	ok		dungeon										
19878		51.8	ok		zg										
60292		49.0	ok		dungeon										
61038		40.0	ok		dungeon										
16733		38.2	ok		dungeon										
55531		32.0	ok		crafted										
16868		30.0	ok		mc										
18493		30.0	ok		dungeon										
60433		28.6	ok		dungeon										
13405		28.0	ok		dungeon										
16961		26.0	ok		bwl										
16729		25.2	ok		dungeon										
12557		24.6	ok		dungeon										
58255		24.0	ok		rep										
13166		20.0	ok		dungeon										
20683		19.5	ok		rep										
19695		19.5	ok		rep										
18384		12.0	ok		dungeon										
#R
#S	Cloak	1
20691		67.7	ok		rep										
17102		67.5	ok		mc										
61249		63.5	ok		kara10										
19436		60.8	ok		bwl										
18541		59.5	ok		world										
61010		58.7	ok		rep										
58258		52.8	ok		rep										
20068		50.2	ok	H	pvp										
20073		50.2	ok	A	pvp										
19398		50.0	ok		bwl										
13340		47.0	ok		dungeon										
21187		46.5	ok		rep										
20219		46.0	ok		dungeon										
55040		45.9	ok		rep										
19907		42.9	ok		zg										
23127		38.0	ok		dungeon										
80506		34.2	ok		rep										
80606		34.2	ok		rep										
22337		34.0	ok		dungeon										
18204		34.0	ok		world										
22269		30.6	ok		dungeon										
18511		30.6	ok		dungeon										
13397		28.4	ok		dungeon										
22712		28.0	ok		zg										
12552		27.0	ok		dungeon										
13122		27.0	ok		rare										
18328		26.0	ok		dungeon										
18689		24.0	ok		dungeon										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
17107		18.0	ok		mc										
60804		18.0	ok		dungeon										
18734		16.0	ok		dungeon										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
11930		12.6	ok		dungeon										
81373		12.6	ok		rare										
#R
#S	Chest	1
47250		122.0	ok		bwl										
80507		88.0	ok		rep										
80607		88.0	ok		rep										
22089		87.6	ok		dungeon										
21997		84.9	ok		dungeon										
47242		83.5	ok		mc										
60363		83.0	pvp		pvp	p									
60290		75.0	ok		dungeon										
19822		73.0	ok		zg										
83441		66.0	ok		dungeon										
61037		50.0	ok		dungeon										
16730		48.0	ok		dungeon										
60426		42.0	ok		dungeon										
11678		41.8	ok		dungeon										
16865		40.0	ok		mc										
13394		38.0	ok		dungeon										
55532		38.0	ok		crafted										
16966		34.0	ok		bwl										
18503		32.0	ok		dungeon										
16726		26.0	ok		dungeon										
22669		24.0	ok		crafted										
12618		24.0	ok		dungeon										
13168		24.0	ok		dungeon										
19693		19.5	ok		rep										
#R
#S	Wrists	1
33080		72.0	ok		bwl										
47251		68.8	ok		bwl										
19578		57.8	pvp		pvp	p									
61366		56.7	ok		crafted										
21184		56.0	ok		rep										
47243		53.6	ok		mc										
12936		53.5	ok		dungeon										
19824		49.4	ok		zg										
19580		46.6	pvp		pvp	p									
13400		46.0	ok		dungeon										
55500		44.7	ok		world										
21996		38.0	ok		dungeon										
22088		34.2	ok		dungeon										
18533		34.0	ok		dungeon										
22205		32.6	ok		dungeon										
60362		32.0	pvp		pvp	p									
83459		30.0	ok		dungeon										
16959		26.0	ok		bwl										
60429		24.0	ok		dungeon										
18754		24.0	ok		dungeon										
16861		22.0	ok		mc										
16722		21.2	ok		dungeon										
16735		19.4	ok		dungeon										
13951		12.6	ok		dungeon										
22671		12.0	ok		crafted										
#R
#S	Gloves	1
47252		93.5	ok		bwl										
22714		91.5	ok		zg										
47244		77.1	ok		mc										
58223		74.0	ok		rep										
21998		74.0	ok		dungeon										
60791		70.5	ok		dungeon										
60359		70.0	pvp		pvp	p									
60625		64.1	ok		dungeon										
16863		63.5	ok		mc										
58210		59.0	ok		mc										
22090		56.0	ok		dungeon										
13162		52.0	ok		dungeon										
80510		48.0	ok		rep										
80610		48.0	ok		rep										
18722		44.0	ok		dungeon										
60287		40.0	ok		dungeon										
11745		40.0	ok		dungeon										
16737		39.4	ok		dungeon										
60432		34.4	ok		dungeon										
16964		34.0	ok		bwl										
19894		34.0	ok		zg										
12639		34.0	ok		crafted										
14525		30.0	ok		dungeon										
16724		28.0	ok		dungeon										
19057		24.0	ok		rep										
19164		21.6	ok		dungeon										
22670		18.0	ok		crafted										
13072		18.0	ok		rare										
18326		16.0	ok		dungeon										
#R
#S	Waist	1
19137		115.5	ok		mc										
61758		102.2	ok		dungeon										
19392		89.5	ok		bwl										
47253		86.0	ok		bwl										
19823		84.0	ok		zg										
80509		80.0	ok		rep										
80609		80.0	ok		rep										
61648		77.4	ok		rep										
21994		71.1	ok		dungeon										
47245		69.5	ok		mc										
20041		68.0	ok	A	pvp										
20204		68.0	ok	H	pvp										
22086		56.0	ok		dungeon										
81376		55.6	ok		rare										
60358		55.5	pvp		pvp	p									
18547		53.2	ok		world										
13142		49.5	ok		dungeon										
19087		48.6	ok	H	rep										
19091		48.6	ok	A	rep										
16864		42.0	ok		mc										
33125		41.1	ok		rep										
16736		40.6	ok		dungeon										
16960		40.0	ok		bwl										
13502		40.0	ok		dungeon										
60730		37.6	ok		rep										
13384		36.2	ok		dungeon										
13077		34.2	ok		rare										
18529		34.0	ok		dungeon										
50188		26.6	ok		dungeon										
61062		24.0	ok		dungeon										
19051		24.0	ok		rep										
16723		20.0	ok		dungeon										
50428		18.0	ok		dungeon										
#R
#S	Legs	1
19402		132.7	ok		bwl										
61365		122.7	ok		crafted										
22651		115.5	pvp	H	pvp	p									
22672		115.5	pvp	A	pvp	p									
47254		114.2	ok		bwl										
60289		105.0	ok		dungeon										
22000		103.8	ok		dungeon										
80511		89.4	ok		rep										
80611		89.4	ok		rep										
47246		86.0	ok		mc										
83466		84.4	ok		dungeon										
22092		84.0	ok		dungeon										
58228		80.7	ok		rep										
18380		80.2	ok		dungeon										
60360		78.0	pvp		pvp	p									
14554		76.0	ok		rare										
19855		72.0	ok		zg										
16732		65.8	ok		dungeon										
13075		57.0	ok		rare										
11802		56.0	ok		dungeon										
16728		54.4	ok		dungeon										
55058		49.6	ok		rep										
16867		48.0	ok		mc										
60434		44.2	ok		dungeon										
12619		40.0	ok		dungeon										
19694		39.0	ok		rep										
16962		38.0	ok		mc										
61591		37.6	ok		dungeon										
18861		36.0	ok		mc										
20671		34.0	ok		rep										
12935		26.0	ok		dungeon										
13498		24.0	ok		dungeon										
#R
#S	Boots	1
58215		59.0	ok		mc										
19387		95.5	ok		bwl										
47255		86.7	ok		bwl										
61367		68.8	ok		crafted										
80508		64.6	ok		rep										
80608		64.6	ok		rep										
47247		59.5	ok		mc										
21995		59.5	ok		dungeon										
20048		53.2	ok	A	pvp										
20208		53.2	ok	H	pvp										
12555		51.4	ok		dungeon										
61246		50.5	ok		kara10										
13070		44.2	ok		rare										
22087		42.0	ok		dungeon										
61036		40.2	ok		dungeon										
58220		40.0	ok		rep										
18692		38.2	ok		dungeon										
13259		38.0	ok		dungeon										
60361		34.0	pvp		pvp	p									
22270		31.0	ok		dungeon										
60435		30.8	ok		dungeon										
16862		30.0	ok		mc										
60288		30.0	ok		dungeon										
16965		26.0	ok		bwl										
16734		23.2	ok		dungeon										
13381		20.0	ok		dungeon										
16725		16.0	ok		dungeon										
19913		14.4	ok		zg										
61007		14.4	ok		rep										
81362		6.0	ok		rare										
#R
#S	Rings	2
18821		74.0	ok		mc										
19432		69.6	ok		bwl										
19325		69.5	ok		rep										
17063		67.8	ok		mc										
19384		67.5	ok		bwl										
21182		65.5	ok		rep										
19898		54.0	ok		zg										
56094		53.1	ok		dungeon										
13098		50.0	ok		dungeon										
61545		49.5	ok		rare										
80760		48.5	ok		dungeon										
60006		48.0	pvp		pvp	p									
60739		47.6	ok		dungeon										
18500		46.5	ok		dungeon										
12548		46.0	ok		dungeon										
19510		45.6	pvp	H	pvp	p									
19514		45.6	pvp		pvp	p									
56065		45.0	ok		crafted										
19925		44.7	ok		zg										
81367		40.0	ok		rare										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
55259		39.4	ok		dungeon										
60366		38.0	pvp		pvp	p									
60561		36.0	ok		dungeon										
61262		36.0	ok		kara10										
20721		35.6	ok		rare										
22255		35.6	ok		dungeon										
41062		34.2	ok		rare										
2246		32.6	ok		rare										
19873		32.4	ok		zg										
60499		32.4	ok		dungeon										
60793		28.6	ok		dungeon										
18522		28.0	ok		dungeon										
18701		27.0	ok		dungeon										
19376		25.2	ok		bwl										
60465		24.0	ok		dungeon										
56062		22.8	ok		bwl										
61034		21.6	ok		dungeon										
55263		21.6	ok		crafted										
60334		21.4	ok		dungeon										
60547		21.0	ok		dungeon										
18399		20.6	ok		rep										
33123		20.0	ok		rep										
21189		19.5	ok		rep										
83268		19.5	ok		rare										
13373		17.4	ok		dungeon										
22331		14.0	ok		dungeon										
12544		8.0	ok		dungeon										
50189		5.4	ok		dungeon										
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
60570		9.0	ok		dungeon										
#R
#S	2H Weapon	1
19364		1232.6	ok		bwl										
19353		1079.8	ok		bwl										
19357		1159.1	ok		bwl										
33150		1135.5	ok		ony										
17104		1098.6	ok		mc										
17076		1096.6	ok		mc										
19334		1084.0	ok		bwl										
18822		989.8	ok		mc										
19358		1060.0	ok		bwl										
19354		997.4	ok		bwl										
61277		989.4	ok		kara10										
19854		976.4	ok		zg										
18542		973.8	ok		world										
19323		965.6	ok		rep										
55495		951.4	ok		world										
2801		949.5	ok		rare										
81369		944.8	ok		rare										
18538		943.6	ok		dungeon										
19944		941.6	ok		zg										
19167		937.0	ok		dungeon										
55504		921.9	ok		world										
19900		898.4	ok		zg										
17073		898.4	ok		mc										
60498		878.6	ok		dungeon										
84603		876.8	ok		rep										
83440		872.6	ok		dungeon										
80531		863.8	ok		rep										
80534		863.8	ok		rep										
80537		863.8	ok		rep										
80538		863.8	ok		rep										
80547		863.8	ok		rep										
80631		863.8	ok		rep										
80634		863.8	ok		rep										
80637		863.8	ok		rep										
80638		863.8	ok		rep										
19946		858.0	ok		zg										
20696		853.2	ok		rare										
18520		848.6	ok		dungeon										
61016		848.6	ok		dungeon										
60293		843.2	ok		dungeon										
61595		838.1	ok		dungeon										
83461		835.3	ok		dungeon										
50429		834.9	ok		dungeon										
61044		827.5	ok		dungeon										
61030		823.4	ok		dungeon										
12784		815.2	ok		dungeon										
60413		812.4	ok		dungeon										
20660		799.2	ok		rep										
83262		799.0	ok		rare										
60383		798.8	ok		rare										
18725		795.6	ok		dungeon										
20669		794.6	ok		rep										
22314		793.8	ok		dungeon										
13163		791.6	ok		dungeon										
61532		757.6	ok		rare										
12796		783.2	ok		dungeon										
18324		781.8	ok		dungeon										
13167		777.6	ok		dungeon										
13372		777.6	ok		dungeon										
11931		777.0	ok		dungeon										
60808		774.2	ok		dungeon										
55037		773.8	ok		rep										
11921		772.1	ok		dungeon										
18759		766.6	ok		dungeon										
12782		755.8	ok		dungeon										
13056		755.2	ok		rare										
13003		736.0	ok		rare										
33140		730.4	ok		rep										
11816		727.4	ok		dungeon										
13047		723.8	ok		rare										
61534		719.8	ok		rare										
22208		715.8	ok		dungeon										
12776		712.4	ok		dungeon										
11803		701.4	ok		dungeon										
40080		668.0	ok		dungeon										
18420		94.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		938.6	ok		bwl										
19346		828.4	ok		bwl										
33157		821.6	ok		ony										
19352		872.2	ok		bwl										
19365		862.2	ok		bwl										
19335		804.8	ok		bwl										
19351		802.2	ok		bwl										
18348		805.0	ok		ony										
19362		760.6	ok		bwl										
18805		791.0	ok		mc										
18832		790.6	ok		mc										
61453		740.0	ok		kara10										
19859		757.8	ok		zg										
19865		757.8	ok		zg										
83564		695.8	ok		rep										
55041		734.0	ok		rep										
55494		715.4	ok		world										
83269		701.8	ok		rare										
84600		701.5	ok		rep										
17015		700.8	ok		dungeon										
19542		695.8	pvp		pvp	p									
19546		695.8	pvp	A	pvp	p									
17016		693.9	ok		dungeon										
81260		693.4	ok		mc										
22384		693.3	ok		crafted										
19896		692.0	ok		zg										
58257		690.8	ok		rep										
19550		686.0	pvp	H	pvp	p									
19554		686.0	pvp		pvp	p									
61452		681.9	ok		kara10										
18203		679.2	ok		mc										
61001		655.8	ok		rep										
81003		625.8	ok		zg										
61278		646.8	ok		kara10										
19968		639.8	ok		zg										
19901		639.2	ok		zg										
83446		637.4	ok		dungeon										
60410		635.4	ok		dungeon										
83445		634.2	ok		dungeon										
80528		628.2	ok		rep										
80530		628.2	ok		rep										
80533		628.2	ok		rep										
80536		628.2	ok		rep										
80628		628.2	ok		rep										
80630		628.2	ok		rep										
80633		628.2	ok		rep										
80636		628.2	ok		rep										
19103		626.4	ok		rep										
19104		626.4	ok		rep										
61063		623.4	ok		dungeon										
12783		623.0	ok		dungeon										
12940		621.6	ok		dungeon										
2244		620.6	ok		rare										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
61046		618.8	ok		dungeon										
19099		613.0	ok		rep										
19100		613.0	ok		rep										
13368		599.8	ok		dungeon										
20675		599.2	ok		rep										
22322		598.2	ok		dungeon										
60416		596.8	ok		dungeon										
5267		596.2	ok		rare										
18498		563.0	ok		dungeon										
15806		594.2	ok		dungeon										
61541		592.8	ok		rare										
13006		592.6	ok		rare										
18737		591.8	ok		dungeon										
22317		591.6	ok		dungeon										
60806		591.5	ok		dungeon										
18484		588.0	ok		dungeon										
18376		583.8	ok		dungeon										
13015		578.0	ok		rare										
20657		577.0	ok		rep										
18683		576.8	ok		dungeon										
22404		572.8	ok		dungeon										
13204		569.6	ok		dungeon										
58216		566.8	ok		rep										
13036		566.4	ok		rare										
81372		553.8	ok		rare										
18671		553.2	ok		rep										
10837		550.9	ok		dungeon										
18310		550.8	ok		dungeon										
60543		513.8	ok		dungeon										
12774		543.6	ok		crafted										
24222		543.0	ok		rare										
60565		541.4	ok		dungeon										
13182		540.4	ok		dungeon										
11702		537.8	ok		dungeon										
18044		535.4	ok		dungeon										
60536		530.6	ok		dungeon										
11805		523.8	ok		dungeon										
#R
#S	Off-hand	1
55133		523.2	ok		dungeon										
61755		380.3	ok		dungeon										
19866		375.3	ok		zg										
58207		364.8	ok		mc										
18392		285.6	ok		dungeon										
18202		343.2	ok		world										
61571		304.8	ok		dungeon										
60431		62.2	ok		dungeon										
13385		30.4	ok		dungeon										
55244		20.4	ok		crafted										
#R
#S	Ranged	1
33156		52.0	ok		ony										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
13173		26.6	ok		dungeon										
18323		24.9	ok		dungeon										
19350		24.0	ok		bwl										
80546		22.0	ok		rep										
80646		22.0	ok		rep										
12653		22.0	ok		dungeon										
83452		21.6	ok		dungeon										
58239		20.7	ok		mc										
22318		20.0	ok		dungeon										
20038		19.8	ok		zg										
18680		19.8	ok		dungeon										
19993		18.0	ok		zg										
13023		18.0	ok		rare										
33078		16.0	ok		bwl										
13022		14.4	ok		rare										
20663		10.8	ok		rep										
19558		9.0	pvp	H	pvp	p									
19562		9.0	pvp		pvp	p									
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Agility +8	14.4	ok			Agility:8
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
#G	Neck/Ring
	+6 Strength	12.0	ok			Strength:6
	All Stats +3	11.4	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility	10.8	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.4	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	11.4	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Strength +9	18.0	ok			Strength:9
	Strength +7	14.0	ok			Strength:7
	Agility +7	12.6	ok			Agility:7
	Strength +5	10.0	ok			Strength:5
#G	Gloves
	Agility +7	12.6	ok			Agility:7
	Agility +5	9.0	ok			Agility:5
#G	Waist
	+6 Agility	10.8	ok			Agility:6
#G	Legs
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.4	ok			Agility:8
	Defense +7/Stamina +10/Block Value +15		ok			Defense:7|Stamina:10|BlockValue:15
#G	Boots
	Agility +7	12.6	ok			Agility:7
	Agility +3	5.4	ok			Agility:3
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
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
  { key = "c3", name = "Protection", host = "bear", w = { ["AP"] = 1, ["Strength"] = 2.0, ["Agility"] = 1.8, ["Stamina"] = 2.2, ["Armor"] = 0.1, ["Defense"] = 1.0, ["Dodge"] = 15, ["Parry"] = 15, ["Block"] = 8, ["BlockValue"] = 0.5, ["Crit"] = 25.8, ["Hit"] = 19.5, ["Haste"] = 20.7, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "Tank estimate: Khoni's tank stat order, 1 Str = 2.2 AP, Fury sim for damage stats (estimated, pinned for review); Strength 2.0 and Agility 1.8 solo (rule 22: WarriorSim without other players' buffs, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
19372		253.6	ok		bwl										
60365		234.8	pvp		pvp	p									
47248		210.0	ok		bwl										
61291		208.9	ok		kara10										
16963		202.6	ok		ony										
16866		189.8	ok		mc										
21999		187.8	ok		dungeon										
61047		184.2	ok		dungeon										
47240		181.2	ok		mc										
20263		165.3	ok		zg										
22411		164.4	ok		dungeon										
61003		163.9	ok		rep										
55530		162.4	ok		crafted										
60437		153.8	ok		rare										
81131		152.5	ok		dungeon										
61590		152.0	ok		dungeon										
82953		151.2	ok		dungeon										
16731		149.4	ok		dungeon										
22091		146.6	ok		dungeon										
12620		140.6	ok		dungeon										
81124		134.5	ok		dungeon										
16727		133.4	ok		dungeon										
60291		131.9	ok		dungeon										
11746		130.3	ok		dungeon										
18718		125.6	ok		dungeon										
60562		120.0	ok		dungeon										
19148		119.8	ok		rep										
18313		116.7	ok		dungeon										
20551		107.8	ok		crafted										
22223		107.7	ok		dungeon										
12952		103.9	ok		dungeon										
#R
#S	Neck	1
18404		86.7	ok		ony										
19383		85.0	ok		bwl										
22659		82.2	ok		rep										
18205		78.2	ok		ony										
19491		76.2	ok		rep										
19377		73.5	ok		bwl										
17065		69.6	ok		mc										
19856		65.8	ok		zg										
19576		64.0	ok		dungeon										
83458		60.0	ok		dungeon										
61012		56.0	ok		rep										
19534		55.2	pvp		pvp	p									
19538		55.2	pvp	A	pvp	p									
60348		54.7	ok		dungeon										
17111		54.2	ok		world										
81263		53.2	ok		mc										
20695		53.0	ok		rare										
17782		52.6	ok		mc										
17044		52.0	ok		dungeon										
12059		51.4	ok		dungeon										
19095		51.0	ok	H	rep										
19097		51.0	ok	A	rep										
11933		47.4	ok		dungeon										
22340		46.5	ok		dungeon										
60997		46.5	ok		dungeon										
61029		44.0	ok		dungeon										
11755		42.4	ok		dungeon										
19871		41.6	ok		zg										
56072		41.4	ok		crafted										
13177		38.4	ok		dungeon										
60569		36.7	ok		dungeon										
18381		34.0	ok		dungeon										
33143		30.0	ok		rep										
56063		26.4	ok		crafted										
13091		25.4	ok		rare										
60460		24.0	ok		dungeon										
81374		23.4	ok		rare										
16309		22.0	ok		dungeon										
18340		19.8	ok		dungeon										
13212		15.4	ok		dungeon										
#R
#S	Shoulders	1
19394		200.2	ok		bwl										
60364		183.7	pvp		pvp	p									
20057		180.6	ok	A	pvp										
20212		180.6	ok	H	pvp										
47249		172.4	ok		bwl										
16961		170.1	ok		bwl										
22001		159.8	ok		dungeon										
16868		155.6	ok		mc										
47241		155.2	ok		mc										
19878		145.2	ok		zg										
22093		138.8	ok		dungeon										
55531		136.4	ok		crafted										
61649		133.4	ok		rep										
60433		132.2	ok		dungeon										
19695		123.0	ok		rep										
16733		122.6	ok		dungeon										
61038		122.1	ok		dungeon										
58255		117.3	ok		rep										
12557		115.1	ok		dungeon										
13166		113.2	ok		dungeon										
18493		109.4	ok		dungeon										
60567		108.7	ok		dungeon										
13405		106.6	ok		dungeon										
16729		105.2	ok		dungeon										
18384		104.9	ok		dungeon										
60292		103.1	ok		dungeon										
13955		75.8	ok		dungeon										
20683		72.5	ok		rep										
#R
#S	Cloak	1
20691		103.8	ok		rep										
17102		99.7	ok		mc										
18541		91.3	ok		world										
19398		86.6	ok		bwl										
20068		84.3	ok	H	pvp										
20073		84.3	ok	A	pvp										
17107		83.0	ok		mc										
55040		82.1	ok		rep										
61010		81.3	ok		rep										
58258		77.3	ok		rep										
19386		75.5	ok		bwl										
19436		75.0	ok		bwl										
18204		74.9	ok		world										
22712		72.4	ok		zg										
19907		69.7	ok		zg										
61249		68.6	ok		kara10										
23127		66.7	ok		dungeon										
13397		63.5	ok		dungeon										
18689		59.6	ok		dungeon										
80506		58.5	ok		rep										
80606		58.5	ok		rep										
22337		53.9	ok		dungeon										
13203		53.3	ok		dungeon										
18511		53.0	ok		dungeon										
19083		52.5	ok	H	rep										
19084		52.5	ok	A	rep										
11930		52.1	ok		dungeon										
13340		51.5	ok		dungeon										
19888		51.0	ok		zg										
21187		50.9	ok		rep										
22269		50.5	ok		dungeon										
18734		46.8	ok		dungeon										
22658		45.7	ok		crafted										
18328		45.6	ok		dungeon										
18495		44.5	ok		dungeon										
81122		42.3	ok		dungeon										
20219		42.0	ok		dungeon										
55534		38.4	ok		crafted										
80759		38.4	ok		dungeon										
61261		37.8	ok		kara10										
12552		37.5	ok		dungeon										
81373		34.3	ok		rare										
60804		33.0	ok		dungeon										
12551		32.2	ok		dungeon										
13122		30.9	ok		rare										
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
60363		235.3	pvp		pvp	p									
47250		233.1	ok		bwl										
16966		218.7	ok		bwl										
19822		212.6	ok		zg										
21997		210.5	ok		dungeon										
16865		207.5	ok		mc										
47242		198.0	ok		mc										
61037		187.0	ok		dungeon										
22089		185.2	ok		dungeon										
80507		177.1	ok		rep										
80607		177.1	ok		rep										
22669		174.7	ok		crafted										
55532		172.1	ok		crafted										
83441		170.8	ok		dungeon										
60426		170.2	ok		dungeon										
16730		166.5	ok		dungeon										
19693		163.5	ok		rep										
12618		155.9	ok		dungeon										
18503		154.9	ok		dungeon										
13394		149.7	ok		dungeon										
11678		147.9	ok		dungeon										
60290		140.2	ok		dungeon										
16726		137.9	ok		dungeon										
13168		119.7	ok		dungeon										
22762		112.6	ok		rep										
20550		111.5	ok		crafted										
11604		108.1	ok		dungeon										
12628		86.1	ok		dungeon										
#R
#S	Wrists	1
16959		122.9	ok		bwl										
19578		121.5	pvp		pvp	p									
61366		114.9	ok		crafted										
19824		108.4	ok		zg										
55500		108.3	ok		world										
47251		106.3	ok		bwl										
47243		106.2	ok		mc										
16861		105.4	ok		mc										
21184		104.5	ok		rep										
21996		101.7	ok		dungeon										
33080		101.3	ok		bwl										
60362		97.7	pvp		pvp	p									
19580		93.9	pvp		pvp	p									
83459		86.1	ok		dungeon										
22088		86.1	ok		dungeon										
22671		84.9	ok		crafted										
18754		81.7	ok		dungeon										
22205		80.7	ok		dungeon										
13400		80.2	ok		dungeon										
60429		80.1	ok		dungeon										
13951		78.3	ok		dungeon										
18533		78.1	ok		dungeon										
16735		76.3	ok		dungeon										
12936		74.0	ok		dungeon										
16722		69.3	ok		dungeon										
17014		60.7	ok		dungeon										
80851		58.3	ok		rep										
20687		30.9	ok		rep										
11767		26.1	ok		dungeon										
#R
#S	Gloves	1
47252		174.0	ok		bwl										
16964		153.5	ok		bwl										
16863		152.7	ok		mc										
47244		152.5	ok		mc										
58210		146.0	ok		mc										
21998		139.3	ok		dungeon										
58223		139.1	ok		rep										
60359		134.0	pvp		pvp	p									
19894		130.8	ok		zg										
22714		127.4	ok		zg										
60432		121.8	ok		dungeon										
22670		118.8	ok		crafted										
13162		116.6	ok		dungeon										
12639		115.7	ok		crafted										
22090		114.7	ok		dungeon										
80510		113.0	ok		rep										
80610		113.0	ok		rep										
19057		111.5	ok		rep										
14525		108.2	ok		dungeon										
19164		106.3	ok		dungeon										
16737		100.0	ok		dungeon										
13072		98.0	ok		rare										
11745		96.5	ok		dungeon										
60287		96.0	ok		dungeon										
60791		93.9	ok		dungeon										
18383		91.6	ok		dungeon										
16724		86.4	ok		dungeon										
18722		84.4	ok		dungeon										
22763		77.4	ok		rep										
20549		74.6	ok		crafted										
12631		59.9	ok		crafted										
18326		54.6	ok		dungeon										
#R
#S	Waist	1
19137		180.9	ok		mc										
19392		175.7	ok		bwl										
16960		163.2	ok		bwl										
47253		156.8	ok		bwl										
61758		153.9	ok		dungeon										
21994		143.0	ok		dungeon										
80509		138.4	ok		rep										
80609		138.4	ok		rep										
18547		137.2	ok		world										
16864		137.1	ok		mc										
19823		136.9	ok		zg										
60358		135.4	pvp		pvp	p									
47245		133.6	ok		mc										
20041		127.6	ok	A	pvp										
20204		127.6	ok	H	pvp										
60730		124.6	ok		rep										
13142		121.6	ok		dungeon										
50188		116.4	ok		dungeon										
81376		115.0	ok		rare										
13502		113.9	ok		dungeon										
22086		112.7	ok		dungeon										
61648		111.5	ok		rep										
33125		109.9	ok		rep										
50428		108.2	ok		dungeon										
19087		101.5	ok	H	rep										
19091		101.5	ok	A	rep										
19051		98.5	ok		rep										
61062		98.4	ok		dungeon										
16736		92.3	ok		dungeon										
13384		92.3	ok		dungeon										
18529		91.8	ok		dungeon										
13077		89.8	ok		rare										
22197		88.1	ok		rep										
11703		74.8	ok		dungeon										
16723		73.9	ok		dungeon										
22764		70.2	ok		rep										
#R
#S	Legs	1
19402		247.2	ok		bwl										
22651		243.6	pvp	H	pvp	p									
22672		243.6	pvp	A	pvp	p									
47254		233.1	ok		bwl										
16962		213.3	ok		mc										
61365		207.8	ok		crafted										
19855		195.6	ok		zg										
22000		195.6	ok		dungeon										
60360		193.4	pvp		pvp	p									
47246		191.7	ok		mc										
16867		188.3	ok		mc										
80511		182.3	ok		rep										
80611		182.3	ok		rep										
14554		181.7	ok		rare										
18861		175.8	ok		mc										
58228		173.4	ok		rep										
22092		173.0	ok		dungeon										
18380		172.6	ok		dungeon										
61591		168.5	ok		dungeon										
55058		167.1	ok		rep										
60434		164.0	ok		dungeon										
19694		159.6	ok		rep										
16732		154.5	ok		dungeon										
60289		154.3	ok		dungeon										
12619		151.7	ok		dungeon										
13498		150.6	ok		dungeon										
13075		149.7	ok		rare										
12935		146.5	ok		dungeon										
83466		142.6	ok		dungeon										
55533		141.6	ok		crafted										
16728		140.9	ok		dungeon										
18690		139.6	ok		dungeon										
11802		135.5	ok		dungeon										
17013		130.4	ok		dungeon										
22328		120.9	ok		dungeon										
61058		117.7	ok		dungeon										
11927		89.2	ok		dungeon										
20671		82.4	ok		rep										
#R
#S	Boots	1
19387		196.9	ok		bwl										
47255		170.3	ok		bwl										
16965		164.9	ok		bwl										
21995		150.5	ok		dungeon										
60361		145.6	pvp		pvp	p									
16862		143.7	ok		mc										
61367		143.4	ok		crafted										
61007		142.2	ok		rep										
47247		141.8	ok		mc										
20048		137.3	ok	A	pvp										
20208		137.3	ok	H	pvp										
61036		136.4	ok		dungeon										
61246		135.5	ok		kara10										
80508		133.4	ok		rep										
80608		133.4	ok		rep										
60435		125.0	ok		dungeon										
58215		124.6	ok		mc										
19913		123.0	ok		zg										
13259		119.2	ok		dungeon										
22087		117.6	ok		dungeon										
13070		116.7	ok		rare										
13381		110.0	ok		dungeon										
16734		109.6	ok		dungeon										
12555		108.7	ok		dungeon										
18521		107.6	ok		dungeon										
18692		104.8	ok		dungeon										
81362		101.8	ok		rare										
60288		100.0	ok		dungeon										
16725		98.0	ok		dungeon										
14537		92.9	ok		dungeon										
22270		92.7	ok		dungeon										
58220		89.2	ok		rep										
11787		82.7	ok		dungeon										
20039		66.4	ok		dungeon										
#R
#S	Rings	2
19384		98.3	ok		bwl										
19432		96.0	ok		bwl										
17063		89.8	ok		mc										
19376		86.8	ok		bwl										
19325		85.5	ok		rep										
18821		83.4	ok		mc										
56062		73.8	ok		bwl										
60366		71.0	pvp		pvp	p									
56094		70.7	ok		dungeon										
2246		70.0	ok		rare										
22722		68.6	ok		zg										
19510		67.6	pvp	H	pvp	p									
19514		67.6	pvp		pvp	p									
60006		64.0	pvp		pvp	p									
19898		63.4	ok		zg										
19925		62.3	ok		zg										
20721		62.0	ok		rare										
19873		61.4	ok		zg										
18879		60.0	ok		mc										
61262		58.0	ok		kara10										
21182		57.3	ok		rep										
13098		57.2	ok		dungeon										
18522		56.6	ok		dungeon										
50189		56.0	ok		dungeon										
83264		55.3	ok		rare										
19912		55.2	ok		zg										
18813		53.7	ok		ony										
12548		53.2	ok		dungeon										
13373		52.6	ok		dungeon										
22255		51.0	ok		dungeon										
61545		49.5	ok		rare										
80760		48.5	ok		dungeon										
60695		48.3	ok		dungeon										
33123		48.2	ok		rep										
55359		47.8	ok		crafted										
22331		47.4	ok		dungeon										
18701		46.8	ok		dungeon										
18500		46.5	ok		dungeon										
60793		46.2	ok		dungeon										
22680		44.6	ok		rep										
55259		44.4	ok		dungeon										
60499		43.4	ok		dungeon										
61034		41.4	ok		dungeon										
81367		40.0	ok		rare										
61533		40.0	ok		rare										
60739		39.4	ok		dungeon										
12544		38.4	ok		dungeon										
21189		37.1	ok		rep										
60561		36.0	ok		dungeon										
60334		34.6	ok		dungeon										
58209		33.0	ok		mc										
56065		32.4	ok		crafted										
11669		32.0	ok		dungeon										
18399		29.4	ok		rep										
61051		28.6	ok		dungeon										
50192		26.4	ok		dungeon										
58227		26.0	ok		rep										
60465		24.0	ok		dungeon										
58256		22.0	ok		rep										
18315		22.0	ok		dungeon										
55263		21.6	ok		crafted										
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
60570		9.0	ok		dungeon										
11810		7.0	ok		dungeon										
61263		0.0	ok		kara10										
#R
#S	2H Weapon	1
19364		1305.2	ok		bwl										
33150		1208.1	ok		ony										
19357		1207.5	ok		bwl										
17076		1123.6	ok		mc										
19334		1119.2	ok		bwl										
19353		1117.2	ok		bwl										
17104		1098.6	ok		mc										
19358		1085.4	ok		bwl										
19354		1082.4	ok		bwl										
18542		1043.4	ok		world										
19854		1038.0	ok		zg										
61277		1011.4	ok		kara10										
55495		1002.0	ok		world										
18822		989.8	ok		mc										
19944		983.4	ok		zg										
19323		982.2	ok		rep										
81369		980.8	ok		rare										
2801		972.1	ok		rare										
19167		961.8	ok		dungeon										
18538		927.2	ok		dungeon										
55504		921.9	ok		world										
84603		912.0	ok		rep										
19946		902.0	ok		zg										
17073		898.4	ok		mc										
60498		891.8	ok		dungeon										
19900		890.2	ok		zg										
61044		883.3	ok		dungeon										
61016		875.0	ok		dungeon										
80531		873.2	ok		rep										
80534		873.2	ok		rep										
80537		873.2	ok		rep										
80538		873.2	ok		rep										
80547		873.2	ok		rep										
80631		873.2	ok		rep										
80634		873.2	ok		rep										
80637		873.2	ok		rep										
80638		873.2	ok		rep										
61595		865.1	ok		dungeon										
83440		864.4	ok		dungeon										
61030		856.4	ok		dungeon										
12784		843.8	ok		dungeon										
60413		843.8	ok		dungeon										
60293		843.2	ok		dungeon										
18520		840.4	ok		dungeon										
20696		836.8	ok		rare										
83461		835.3	ok		dungeon										
18759		832.6	ok		dungeon										
20669		832.0	ok		rep										
50429		826.7	ok		dungeon										
13163		824.2	ok		dungeon										
12782		821.8	ok		dungeon										
18502		821.2	ok		dungeon										
83262		816.6	ok		rare										
60383		814.2	ok		rare										
13167		804.0	ok		dungeon										
13372		804.0	ok		dungeon										
18531		801.4	ok		dungeon										
55037		800.2	ok		rep										
20660		799.2	ok		rep										
22314		793.8	ok		dungeon										
18725		787.4	ok		dungeon										
11931		783.8	ok		dungeon										
12796		783.2	ok		dungeon										
60808		779.6	ok		dungeon										
18324		773.6	ok		dungeon										
13003		771.2	ok		rare										
13056		770.2	ok		rare										
13047		770.0	ok		rare										
11921		758.7	ok		dungeon										
61534		755.0	ok		rare										
12776		753.8	ok		dungeon										
11816		751.6	ok		dungeon										
22208		746.6	ok		dungeon										
33140		745.8	ok		rep										
61532		736.6	ok		rare										
11786		727.8	ok		dungeon										
11803		701.4	ok		dungeon										
40080		668.0	ok		dungeon										
18420		85.8	ok		dungeon										
#R
#S	1H Weapon	1
19363		967.2	ok		bwl										
19352		887.6	ok		bwl										
19365		869.4	ok		bwl										
19346		857.0	ok		bwl										
33157		849.6	ok		ony										
19335		837.4	ok		bwl										
18348		831.4	ok		ony										
19351		817.2	ok		bwl										
18805		802.6	ok		mc										
18832		782.4	ok		mc										
19362		776.0	ok		bwl										
19168		767.4	ok		dungeon										
61453		766.4	ok		kara10										
55041		750.0	ok		rep										
19859		749.6	ok		zg										
19865		749.6	ok		zg										
19170		742.2	ok		dungeon										
17015		722.8	ok		dungeon										
19867		719.8	ok		zg										
55494		718.2	ok		world										
19896		712.4	ok		zg										
19542		711.2	pvp		pvp	p									
19546		711.2	pvp	A	pvp	p									
81260		703.4	ok		mc										
84600		701.5	ok		rep										
19550		701.4	pvp	H	pvp	p									
19554		701.4	pvp		pvp	p									
58257		698.0	ok		rep										
83564		695.8	ok		rep										
83269		693.6	ok		rare										
22384		685.1	ok		crafted										
17016		683.4	ok		dungeon										
18203		679.2	ok		mc										
61452		673.7	ok		kara10										
61001		671.2	ok		rep										
61295		658.9	ok		kara10										
19968		650.8	ok		zg										
61063		647.6	ok		dungeon										
61046		647.4	ok		dungeon										
61278		646.8	ok		kara10										
80528		639.2	ok		rep										
80530		639.2	ok		rep										
80533		639.2	ok		rep										
80536		639.2	ok		rep										
80628		639.2	ok		rep										
80630		639.2	ok		rep										
80633		639.2	ok		rep										
80636		639.2	ok		rep										
19901		639.2	ok		zg										
83446		637.4	ok		dungeon										
60410		635.4	ok		dungeon										
83445		634.2	ok		dungeon										
60384		631.9	ok		rare										
80535		627.8	ok		rep										
80635		627.8	ok		rep										
19103		626.4	ok		rep										
19104		626.4	ok		rep										
81003		625.8	ok		zg										
2244		623.4	ok		rare										
60416		622.4	ok		dungeon										
18376		620.0	ok		dungeon										
5267		618.2	ok		rare										
12783		614.8	ok		dungeon										
13006		614.6	ok		rare										
12940		613.4	ok		dungeon										
19099		613.0	ok		rep										
19100		613.0	ok		rep										
23132		606.6	ok		dungeon										
18683		603.2	ok		dungeon										
18737		602.8	ok		dungeon										
13368		599.8	ok		dungeon										
22404		599.2	ok		dungeon										
20675		599.2	ok		rep										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
15806		594.2	ok		dungeon										
61541		592.8	ok		rare										
22317		591.6	ok		dungeon										
22322		590.0	ok		dungeon										
20657		588.0	ok		rep										
13015		588.0	ok		rare										
18484		588.0	ok		dungeon										
18498		585.0	ok		dungeon										
60806		581.0	ok		dungeon										
13204		569.6	ok		dungeon										
13182		566.8	ok		dungeon										
58216		566.8	ok		rep										
18044		561.8	ok		dungeon										
24222		560.6	ok		rare										
13036		558.2	ok		rare										
81372		553.8	ok		rare										
18671		553.2	ok		rep										
60565		552.4	ok		dungeon										
10837		550.9	ok		dungeon										
18310		550.8	ok		dungeon										
11702		548.8	ok		dungeon										
11805		535.8	ok		dungeon										
12774		535.4	ok		crafted										
60536		530.6	ok		dungeon										
60543		513.8	ok		dungeon										
#R
#S	Off-hand	1
19349		383.4	ok		bwl										
33155		379.1	ok		ony										
33135		351.5	ok		rep										
20688		344.8	ok		rep										
17066		326.4	ok		mc										
58242		323.5	ok		mc										
19862		319.0	ok		zg										
19321		315.3	ok		rep										
18168		301.0	ok		mc										
40003		298.5	ok		dungeon										
61276		294.9	ok		kara10										
58233		294.1	ok		rep										
83444		289.4	ok		dungeon										
80543		279.9	ok		rep										
80643		279.9	ok		rep										
18756		278.6	ok		dungeon										
23139		267.1	ok		dungeon										
18673		261.3	ok		rep										
18696		261.2	ok		dungeon										
12602		260.7	ok		dungeon										
18499		256.6	ok		dungeon										
13529		249.9	ok		dungeon										
10835		248.7	ok		dungeon										
1168		245.6	ok		rare										
13083		240.6	ok		rare										
11785		239.4	ok		dungeon										
13243		231.6	ok		dungeon										
13375		224.7	ok		dungeon										
60431		93.6	ok		dungeon										
13385		48.0	ok		dungeon										
55244		42.6	ok		crafted										
61055		33.2	ok		dungeon										
#R
#S	Ranged	1
33156		43.8	ok		ony										
19350		43.8	ok		bwl										
17069		41.5	ok		mc										
61569		40.2	ok		dungeon										
20038		37.4	ok		zg										
58239		35.7	ok		mc										
19558		33.2	pvp	H	pvp	p									
19562		33.2	pvp		pvp	p									
80546		33.0	ok		rep										
80646		33.0	ok		rep										
22318		28.8	ok		dungeon										
19993		26.8	ok		zg										
13023		26.8	ok		rare										
13173		26.6	ok		dungeon										
18323		24.9	ok		dungeon										
13022		23.2	ok		rare										
12653		22.0	ok		dungeon										
83452		21.6	ok		dungeon										
18680		19.8	ok		dungeon										
20663		19.6	ok		rep										
33078		16.0	ok		bwl										
18729		6.6	ok		dungeon										
16007		0.0	ok		crafted										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Block Value +15	36.5	ok			Defense:7|Stamina:10|BlockValue:15
	Agility +8	14.4	ok			Agility:8
#G	Neck/Ring
	All Stats +3	18.0	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Strength	12.0	ok			Strength:6
	+6 Agility	10.8	ok			Agility:6
#G	Shoulders
	+30 Attack Power	30.0	ok			AP:30
	Armor Penetration +40		ok			
#G	Cloak
	Agility +3	5.4	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	18.0	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Health +100		ok			
#G	Wrists
	Strength +9	18.0	ok			Strength:9
	Strength +7	14.0	ok			Strength:7
	Agility +7	12.6	ok			Agility:7
	Strength +5	10.0	ok			Strength:5
#G	Gloves
	Agility +7	12.6	ok			Agility:7
	Agility +5	9.0	ok			Agility:5
#G	Waist
	+6 Agility	10.8	ok			Agility:6
#G	Legs
	Defense +7/Stamina +10/Block Value +15	36.5	ok			Defense:7|Stamina:10|BlockValue:15
	+1% Haste	20.7	ok			Haste:1
	Agility +8	14.4	ok			Agility:8
#G	Boots
	+15 Stamina	33.0	ok			Stamina:15
	Agility +7	12.6	ok			Agility:7
	Agility +3	5.4	ok			Agility:3
	Minor Speed Increase		ok			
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
19576	Quest	Quest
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
60625	Quest	Quest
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
61755	Quest	Quest
61758	Quest	Quest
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
          { n = "Blackroot Brew", id = 42014, ic = "inv_drink_33", tag = { c1 = "a" }, fx = { AP = 35 } },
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
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c1 = "n" }, fx = { Spirit = 30 } },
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
          { n = "Blackroot Brew", id = 42014, ic = "inv_drink_33", tag = { c2 = "a" }, fx = { AP = 35 } },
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
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c2 = "n" }, fx = { Spirit = 30 } },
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
          { n = "Blackroot Brew", id = 42014, ic = "inv_drink_33", tag = { c3 = "a" }, fx = { AP = 35 } },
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
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c3 = "n" }, fx = { Spirit = 30 } },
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
