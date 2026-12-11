-- OctoGear class data: Paladin. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796996562-abc1. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.PALADIN = { version = "1796996562-abc1", specs = {
  { key = "c1", name = "Holy", host = "resto", w = { ["Healing"] = 1, ["SpellPower"] = 1, ["MP5"] = 5.7, ["Intellect"] = 4.5, ["Spirit"] = 0.1, ["SpellCrit"] = 33, ["Haste"] = 6.3 }, wsrc = "Measured from Dhorian's MC and Onyxia logs (6 and 9 Dec, 32 boss fights), solo, his talents 38/0/13; model B: Flash of Light nonstop for each real fight length, mana runs out first in 20 of 32 fights; crit includes Daybreak and Illumination; Spirit not measured (kept 0.1); crit from Intellect not counted (estimated, 11 Dec, Geo chose B)", sheet = [[
#S	Head	1
16955		174.3	ok		ony										
16854		170.8	ok		mc										
22091		123.5	ok		dungeon										
70057		121.6	ok		dungeon										
12633		104.0	ok		crafted										
47016		81.0	ok		bwl										
47024		80.5	ok		bwl										
47000		77.0	ok		mc										
47008		69.5	ok		mc										
60437		67.5	ok		rare										
16727		64.0	ok		dungeon										
22223		62.5	ok		dungeon										
18718		54.0	ok		dungeon										
81124		45.0	ok		dungeon										
81262		14.0	ok		mc										
61570		1.7	ok		dungeon										
16731		0.8	ok		dungeon										
#R
#S	Neck	1
19371		132.3	ok		bwl										
14558		104.4	ok		rare										
20685		96.6	ok		rep										
58221		96.0	ok		rep										
19885		94.1	ok		zg										
1443		92.0	ok		rare										
61015		89.0	ok		dungeon										
60412		87.8	ok		dungeon										
13141		80.1	ok		dungeon										
55496		76.4	ok		world										
83274		75.8	ok		rare										
60497		70.7	ok		dungeon										
22657		69.5	ok		rep										
17109		68.3	ok		mc										
19096		67.8	ok	H	rep										
19098		67.8	ok	A	rep										
81374		66.5	ok		rare										
19876		65.6	ok		zg										
18814		65.5	ok		mc										
18317		65.1	ok		dungeon										
22327		56.3	ok		dungeon										
61012		55.8	ok		rep										
60463		54.0	ok		dungeon										
61703		52.0	ok		dungeon										
51045		51.9	ok		dungeon										
18397		45.7	ok		dungeon										
22403		45.0	ok		dungeon										
61029		45.0	ok		dungeon										
60735		43.2	ok		dungeon										
12103		41.3	ok		dungeon										
60996		39.3	ok		dungeon										
19923		39.1	ok		zg										
18723		33.6	ok		dungeon										
18691		31.5	ok		dungeon										
80853		28.5	ok		rep										
60564		28.5	ok		dungeon										
18289		27.0	ok		dungeon										
13960		24.0	ok		dungeon										
33143		23.0	ok		rep										
19426		22.8	ok		rep										
18678		22.5	ok		rep										
23125		22.0	ok		dungeon										
56072		12.6	ok		crafted										
60997		6.3	ok		dungeon										
60790		2.1	ok		dungeon										
13002		1.5	ok		rare										
10829		1.5	ok		dungeon										
12929		0.5	ok		dungeon										
12059		0.5	ok		dungeon										
60420		0.2	ok		dungeon										
18404		0.0	ok		ony										
19856		0.0	ok		zg										
#R
#S	Shoulders	1
16953		98.5	ok		bwl										
16856		98.5	ok		mc										
12625		89.0	ok		crafted										
22093		61.5	ok		dungeon										
47001		60.5	ok		mc										
47017		60.3	ok		bwl										
20058		54.0	ok	A	pvp										
16729		50.0	ok		dungeon										
61038		48.0	ok		dungeon										
47025		43.0	ok		bwl										
47009		39.0	ok		mc										
18384		27.0	ok		dungeon										
14552		1.0	ok		rare										
60908		0.6	ok		rep										
18493		0.5	ok		dungeon										
#R
#S	Cloak	1
19430		125.7	ok		bwl										
19378		97.0	ok		bwl										
17078		96.5	ok		ony										
18208		90.3	ok		world										
18510		87.0	ok		dungeon										
83456		78.0	ok		dungeon										
18496		78.0	ok		dungeon										
60500		76.3	ok		dungeon										
18389		75.5	ok		dungeon										
13376		72.0	ok		dungeon										
20218		69.0	ok		dungeon										
58224		68.8	ok		rep										
19857		68.0	ok		zg										
18743		65.7	ok		dungeon										
18811		65.6	ok		mc										
50430		61.7	ok		dungeon										
19870		60.8	ok		zg										
12968		55.2	ok		dungeon										
80506		52.5	ok		rep										
80606		52.5	ok		rep										
22711		50.0	ok		zg										
33129		49.5	ok		rep										
22330		49.5	ok		dungeon										
58208		49.0	ok		mc										
20697		38.0	ok		rare										
81122		38.0	ok		dungeon										
20691		37.8	ok		rep										
61544		37.3	ok		rare										
81373		36.0	ok		rare										
18509		33.0	ok		dungeon										
60549		33.0	ok		dungeon										
19526		29.8	pvp		pvp	p									
19530		29.8	pvp		pvp	p									
13386		22.8	ok		dungeon										
17061		22.5	ok		dungeon										
51048		18.0	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
55056		11.0	ok		rep										
12608		1.6	ok		dungeon										
11812		0.6	ok		dungeon										
11677		0.6	ok		dungeon										
13122		0.6	ok		rare										
12967		0.5	ok		dungeon										
22712		0.0	ok		zg										
#R
#S	Chest	1
16958		173.1	ok		bwl										
16853		167.0	ok		mc										
61287		99.0	ok		kara10										
22089		90.5	ok		dungeon										
47018		90.0	ok		bwl										
13168		85.5	ok		dungeon										
18312		82.5	ok		dungeon										
47002		73.5	ok		mc										
16726		72.8	ok		dungeon										
19825		72.0	ok		zg										
47026		59.0	ok		bwl										
47010		53.3	ok		mc										
14624		28.5	ok		dungeon										
16730		0.6	ok		dungeon										
#R
#S	Wrists	1
16951		115.8	ok		bwl										
16857		84.8	ok		mc										
61257		65.0	ok		kara10										
19827		58.0	ok		zg										
47019		54.0	ok		bwl										
22088		48.5	ok		dungeon										
47027		40.5	ok		bwl										
47003		40.5	ok		mc										
18741		31.5	ok		dungeon										
16722		0.8	ok		dungeon										
16735		0.2	ok		dungeon										
#R
#S	Gloves	1
16956		139.6	ok		bwl										
20264		139.2	ok		zg										
16860		113.6	ok		mc										
47020		84.1	ok		bwl										
60799		78.0	ok		dungeon										
61253		77.5	ok		kara10										
47004		72.5	ok		mc										
22090		65.5	ok		dungeon										
47028		55.8	ok		bwl										
19057		40.5	ok		rep										
12637		40.5	ok		dungeon										
14622		22.8	ok		dungeon										
47012		16.6	ok		mc										
16724		1.4	ok		dungeon										
60791		1.1	ok		dungeon										
16737		0.8	ok		dungeon										
22714		0.0	ok		zg										
#R
#S	Waist	1
16952		139.0	ok		bwl										
16858		130.5	ok		mc										
19392		82.8	ok		bwl										
19826		81.0	ok		zg										
18702		78.0	ok		dungeon										
61290		70.0	ok		kara10										
16723		68.1	ok		dungeon										
22086		64.5	ok		dungeon										
47029		64.2	ok		bwl										
47005		60.5	ok		mc										
61062		57.0	ok		dungeon										
20042		54.0	ok	A	pvp										
47021		49.5	ok		bwl										
13384		45.9	ok		dungeon										
13077		41.5	ok		rare										
19051		36.0	ok		rep										
47013		33.3	ok		mc										
14620		22.8	ok		dungeon										
33125		1.2	ok		rep										
16736		0.4	ok		dungeon										
#R
#S	Legs	1
20266		157.9	ok		zg										
16954		151.5	ok		mc										
16855		151.5	ok		mc										
18739		118.5	ok		dungeon										
22092		91.5	ok		dungeon										
47030		88.5	ok		bwl										
47022		84.2	ok		bwl										
61244		84.0	ok		kara10										
47014		77.5	ok		mc										
47006		73.1	ok		mc										
16728		54.9	ok		dungeon										
14623		28.5	ok		dungeon										
22753		27.0	pvp	A	pvp	p									
81123		14.0	ok		dungeon										
13075		1.6	ok		rare										
16732		0.4	ok		dungeon										
#R
#S	Boots	1
16859		122.9	ok		mc										
16957		112.2	ok		bwl										
20265		110.2	ok		zg										
18824		107.0	ok		mc										
22087		88.8	ok		dungeon										
47023		73.5	ok		bwl										
61289		72.5	ok		kara10										
47031		63.2	ok		bwl										
47007		57.0	ok		mc										
22270		52.0	ok		dungeon										
18692		49.5	ok		dungeon										
20049		45.0	ok	A	pvp										
14621		34.2	ok		dungeon										
47015		27.0	ok		mc										
81362		22.5	ok		rare										
18806		18.0	ok		mc										
16725		0.9	ok		dungeon										
16734		0.3	ok		dungeon										
#R
#S	Rings	2
19138		115.5	ok		mc										
56066		106.2	ok		dungeon										
55360		105.3	ok		crafted										
19140		100.0	ok		mc										
19382		99.0	ok		bwl										
18543		92.3	ok		world										
22721		91.5	ok		zg										
56059		90.0	ok		crafted										
22681		89.8	ok		rep										
56032		87.2	ok		mc										
18403		87.0	ok		ony										
21179		86.1	ok		rep										
19863		83.8	ok		zg										
19905		81.3	ok		zg										
19920		79.2	ok		zg										
18314		79.2	ok		dungeon										
83468		78.0	ok		dungeon										
13345		77.2	ok		dungeon										
19403		75.0	ok		bwl										
20682		73.5	ok		rep										
18395		69.8	ok		dungeon										
17110		69.6	ok		mc										
60389		69.0	ok		rare										
60368		64.2	pvp		pvp	p									
22334		63.1	ok		dungeon										
18103		61.5	ok		dungeon										
60622		61.0	ok		dungeon										
83460		58.2	ok		dungeon										
13178		57.5	ok		dungeon										
19893		56.0	ok		zg										
13283		54.7	ok		dungeon										
61032		54.0	ok		dungeon										
60459		54.0	ok		dungeon										
56031		53.0	ok		kara10										
22257		51.7	ok		dungeon										
61251		50.4	ok		kara10										
13001		50.1	ok		rare										
12543		49.9	ok		dungeon										
12545		49.9	ok		dungeon										
60505		49.5	ok		dungeon										
81379		48.3	ok		rare										
61004		46.8	ok		rep										
13096		46.1	ok		rare										
61262		45.9	ok		kara10										
18022		45.8	ok		dungeon										
60415		45.2	ok		dungeon										
60725		45.0	ok		rep										
58222		45.0	ok		rep										
17045		45.0	ok		dungeon										
22326		44.1	ok		dungeon										
22433		44.0	ok		dungeon										
60665		42.5	ok		dungeon										
60004		40.0	pvp		pvp	p									
19518		38.8	pvp		pvp	p									
19522		38.8	pvp		pvp	p									
60793		36.7	ok		dungeon										
60367		35.5	pvp		pvp	p									
83449		35.4	ok		dungeon										
19147		33.0	ok		mc										
18398		31.9	ok		rep										
18684		31.5	ok		dungeon										
19434		27.0	ok		bwl										
61034		27.0	ok		dungeon										
13392		26.7	ok		dungeon										
19397		25.3	ok		bwl										
56093		22.8	ok		crafted										
22339		16.0	ok		dungeon										
55503		15.0	ok		world										
61588		14.0	ok		rare										
61294		12.0	ok		kara10										
60005		9.0	pvp		pvp	p									
60798		1.6	ok		dungeon										
50189		0.3	ok		dungeon										
60739		0.3	ok		dungeon										
60334		0.3	ok		dungeon										
19384		0.0	ok		bwl										
18813		0.0	ok		ony										
18821		0.0	ok		mc										
#R
#S	Trinkets	2
17064		163.2	ok		ony										
19395		123.0	ok		bwl										
61451		83.9	ok		kara10										
55135		79.8	ok		dungeon										
58231		77.3	ok		rep										
61700		69.9	ok		dungeon										
83563		66.2	ok		rep										
13968		66.0	ok		dungeon										
60551		66.0	ok		dungeon										
18371		62.7	ok		dungeon										
61531		61.5	ok		rare										
81364		61.0	ok		rare										
60461		54.3	ok		dungeon										
61564		45.0	ok		dungeon										
19379		44.0	ok		bwl										
58254		35.5	ok		rep										
55501		30.0	ok		world										
12930		29.0	ok		dungeon										
61450		26.0	ok		kara10										
61014		23.0	ok		dungeon										
11819		22.0	ok		dungeon										
60464		21.3	ok		dungeon										
60501		18.9	ok		dungeon										
61299		12.6	ok		kara10										
11832		12.0	ok		dungeon										
55363		6.3	ok		crafted										
60559		6.3	ok		dungeon										
60809		1.9	ok		dungeon										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
13965		0.0	ok		dungeon										
11815		0.0	ok		dungeon										
#R
#S	2H Weapon	1
61185		227.8	ok		kara10										
18803		192.0	ok		mc										
18717		139.9	ok		dungeon										
21188		106.0	ok		rep										
19900		99.0	ok		zg										
19357		96.3	ok		bwl										
22333		94.5	ok		dungeon										
55504		81.5	ok		world										
83262		74.0	ok		rare										
22208		74.0	ok		dungeon										
2801		64.4	ok		rare										
13056		12.6	ok		rare										
83461		1.8	ok		dungeon										
13047		1.2	ok		rare										
18822		0.0	ok		mc										
#R
#S	1H Weapon	1
19360		165.8	ok		bwl										
17103		127.0	ok		mc										
19890		124.5	ok		zg										
17105		106.5	ok		mc										
19864		100.5	ok		zg										
22713		84.8	ok		zg										
20698		76.1	ok		rare										
61006		64.0	ok		rep										
2243		59.5	ok		rare										
60696		52.5	ok		dungeon										
19964		50.2	ok		zg										
80532		49.0	ok		rep										
80632		49.0	ok		rep										
18396		48.0	ok		dungeon										
22383		47.0	ok		crafted										
20666		38.0	ok		rep										
18048		36.5	ok		dungeon										
18321		36.5	ok		dungeon										
22332		33.0	ok		dungeon										
11923		31.0	ok		dungeon										
58225		27.0	ok		rep										
22315		26.0	ok		dungeon										
17015		12.6	ok		dungeon										
83259		12.5	ok		rare										
81018		11.0	ok		dungeon										
61452		6.3	ok		kara10										
13028		1.2	ok		rare										
18348		0.0	ok		ony										
#R
#S	Off-hand	1
19348		127.6	ok		bwl										
21185		108.6	ok		rep										
17106		105.3	ok		mc										
33073		96.0	ok		bwl										
55498		94.5	ok		world										
19366		88.0	ok		bwl										
61268		87.0	ok		kara10										
61009		78.0	ok		rep										
80540		77.3	ok		rep										
80640		77.3	ok		rep										
18695		76.8	ok		dungeon										
13261		72.0	ok		dungeon										
80539		71.4	ok		rep										
80639		71.4	ok		rep										
22319		71.3	ok		dungeon										
55361		69.5	ok		crafted										
19312		69.4	ok		rep										
17067		68.6	ok		ony										
13353		68.5	ok		dungeon										
13205		68.5	ok		dungeon										
19891		67.5	ok		zg										
23156		67.5	ok		dungeon										
83261		67.3	ok		rare										
18536		65.7	ok		dungeon										
19142		65.0	ok		mc										
18485		63.5	ok		dungeon										
55038		61.3	ok		rep										
19922		55.0	ok		zg										
14528		54.7	ok		dungeon										
83453		54.0	ok		dungeon										
60417		51.9	ok		dungeon										
55362		51.6	ok		rep										
15805		50.6	ok		dungeon										
22253		49.5	ok		dungeon										
61028		48.0	ok		dungeon										
11928		45.5	ok		dungeon										
22329		42.0	ok		dungeon										
19915		41.3	ok		zg										
60803		40.6	ok		dungeon										
19310		40.5	ok		rep										
81125		37.3	ok		dungeon										
18523		37.0	ok		dungeon										
13385		36.8	ok		dungeon										
58213		36.0	ok		mc										
19315		33.0	ok		rep										
10835		32.2	ok		dungeon										
4696		24.1	ok		rare										
22336		20.0	ok		dungeon										
13083		19.7	ok		rare										
19308		17.1	ok		rep										
60726		15.0	ok		rep										
61025		1.2	ok		dungeon										
60387		0.8	ok		rare										
14002		0.8	ok		dungeon										
11935		0.4	ok		dungeon										
33155		0.0	ok		ony										
#R
#S	Relic	1
33086		0.0	ok		bwl										
33087		0.0	ok		ony										
58240		0.0	ok		mc										
61443		0.0	ok		kara10										
23201		0.0	ok		dungeon										
23203		0.0	ok		rare										
33235		0.0	ok		rep										
22401		0.0	ok		dungeon										
22400		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Healing Spells +24	24.0	ok			Defense:7|Stamina:10|Healing:24
	Healing and Spell Damage +12	12.0	ok			SpellPower:12
	Strength +8		ok			Strength:8
#G	Neck/Ring
	All Stats +3	13.8	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	Healing +12	12.0	ok			Healing:12
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Strength		ok			Strength:6
	+5 Strength		ok			Strength:5
	+6 Stamina		ok			Stamina:6
#G	Shoulders
	+33 Healing Spells	33.0	ok			Healing:33
	+2% Haste	12.6	ok			Haste:2
	+5 Fire Resistance		ok			
#G	Cloak
	Agility +3		ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Healing Spells +24	24.0	ok			Healing:24
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +9		ok			Stamina:9
#G	Gloves
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Defense +5		ok			Defense:5
	Strength +7		ok			Strength:7
#G	Waist
	Healing +8	8.0	ok			Healing:8
	+6 Agility		ok			Agility:6
	+5 Defense		ok			
#G	Legs
	Defense +7/Stamina +10/Healing Spells +24	24.0	ok			Defense:7|Stamina:10|Healing:24
	Healing and Spell Damage +12	12.0	ok			SpellPower:12
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Strength +8		ok			Strength:8
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Crusader		ok			
#G	1H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Crusader		ok			
#G	Off-hand
	Stamina +7		ok			Stamina:7
	Blocking +2%		ok			
]] },
  { key = "c2", name = "Protection", host = "bear", w = { ["AP"] = 1, ["Strength"] = 2.0, ["Agility"] = 1.5, ["Stamina"] = 2.2, ["Armor"] = 0.1, ["Defense"] = 1.0, ["Dodge"] = 15, ["Parry"] = 15, ["Block"] = 8, ["BlockValue"] = 0.6, ["SpellPower"] = 0.5, ["SpellDmg"] = 0.5, ["Crit"] = 20, ["Hit"] = 19.5, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "Tank estimate like Warrior Protection, plus spell power for Holy Shield and Consecration threat (estimated, pinned for review); Kings taken out of Strength (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
19372		245.5	ok		bwl										
60365		229.0	pvp		pvp	p									
61291		203.1	ok		kara10										
47016		196.6	ok		bwl										
47008		186.6	ok		mc										
21999		182.0	ok		dungeon										
47024		178.6	ok		bwl										
61047		178.2	ok		dungeon										
47000		165.6	ok		mc										
22411		164.4	ok		dungeon										
55530		162.4	ok		crafted										
20263		159.0	ok		zg										
61003		160.3	ok		rep										
60437		153.8	ok		rare										
82953		151.2	ok		dungeon										
22091		150.0	ok		dungeon										
61590		148.7	ok		dungeon										
16731		146.7	ok		dungeon										
81262		147.8	ok		mc										
81131		143.7	ok		dungeon										
12620		140.6	ok		dungeon										
60291		130.4	ok		dungeon										
16727		131.6	ok		dungeon										
11746		130.3	ok		dungeon										
81124		128.7	ok		dungeon										
18718		125.6	ok		dungeon										
16955		122.4	ok		ony										
19148		119.8	ok		rep										
22223		114.2	ok		dungeon										
18313		116.7	ok		dungeon										
60562		108.4	ok		dungeon										
12952		103.9	ok		dungeon										
20551		102.0	ok		crafted										
#R
#S	Neck	1
19383		80.8	ok		bwl										
18404		77.3	ok		ony										
22659		76.4	ok		rep										
19491		70.5	ok		rep										
18205		72.4	ok		ony										
17065		69.6	ok		mc										
19377		64.5	ok		bwl										
19856		60.0	ok		zg										
83458		60.0	ok		dungeon										
61012		57.6	ok		rep										
60348		54.7	ok		dungeon										
17782		51.1	ok		mc										
81263		53.2	ok		mc										
20695		53.0	ok		rare										
12059		50.2	ok		dungeon										
17044		52.0	ok		dungeon										
19095		51.0	ok	H	rep										
19097		51.0	ok	A	rep										
19534		50.4	pvp		pvp	p									
19538		50.4	pvp	A	pvp	p									
17111		50.3	ok		world										
11933		47.4	ok		dungeon										
61029		44.0	ok		dungeon										
11755		42.4	ok		dungeon										
22340		42.0	ok		dungeon										
19871		41.6	ok		zg										
60569		36.7	ok		dungeon										
55496		36.4	ok		world										
19426		35.2	ok		rep										
13177		34.5	ok		dungeon										
22657		34.2	ok		rep										
18814		32.4	ok		mc										
18381		29.5	ok		dungeon										
33143		28.5	ok		rep										
17109		27.8	ok		mc										
56063		26.4	ok		crafted										
60460		24.0	ok		dungeon										
13091		25.4	ok		rare										
81374		23.5	ok		rare										
1443		23.1	ok		rare										
22403		22.1	ok		dungeon										
16309		22.0	ok		dungeon										
61703		21.2	ok		dungeon										
60997		20.0	ok		dungeon										
18340		19.8	ok		dungeon										
13212		15.4	ok		dungeon										
19923		11.0	ok		zg										
19885		11.0	ok		zg										
23125		11.0	ok		dungeon										
60735		5.5	ok		dungeon										
61015		0.0	ok		dungeon										
#R
#S	Shoulders	1
19394		193.6	ok		bwl										
60364		183.7	pvp		pvp	p									
20057		175.2	ok	A	pvp										
47025		162.6	ok		bwl										
20058		159.1	ok	A	pvp										
22001		155.9	ok		dungeon										
47017		153.6	ok		bwl										
47009		149.0	ok		mc										
19878		141.9	ok		zg										
22093		141.5	ok		dungeon										
55531		136.4	ok		crafted										
47001		132.1	ok		mc										
60433		131.3	ok		dungeon										
61038		125.1	ok		dungeon										
19695		123.0	ok		rep										
16733		119.9	ok		dungeon										
58255		117.3	ok		rep										
12557		113.0	ok		dungeon										
13166		113.2	ok		dungeon										
18493		109.4	ok		dungeon										
60567		106.6	ok		dungeon										
13405		106.6	ok		dungeon										
18384		104.9	ok		dungeon										
16729		104.0	ok		dungeon										
60292		101.6	ok		dungeon										
16953		103.8	ok		bwl										
61649		92.0	ok		rep										
13955		75.8	ok		dungeon										
20683		72.5	ok		rep										
#R
#S	Cloak	1
18541		91.3	ok		world										
19398		86.6	ok		bwl										
17107		83.0	ok		mc										
20068		81.6	ok	H	pvp										
20073		81.6	ok	A	pvp										
20691		78.6	ok		rep										
19386		75.5	ok		bwl										
19436		70.2	ok		bwl										
61249		68.6	ok		kara10										
58258		72.5	ok		rep										
22712		72.4	ok		zg										
17102		71.2	ok		mc										
18204		69.1	ok		world										
19907		65.8	ok		zg										
23127		63.7	ok		dungeon										
80506		61.8	ok		rep										
80606		61.8	ok		rep										
13397		61.1	ok		dungeon										
18689		59.6	ok		dungeon										
61010		57.6	ok		rep										
22337		53.9	ok		dungeon										
55040		57.2	ok		rep										
13203		53.3	ok		dungeon										
19083		52.5	ok	H	rep										
19084		52.5	ok	A	rep										
19888		51.0	ok		zg										
11930		50.0	ok		dungeon										
18734		46.8	ok		dungeon										
18328		45.6	ok		dungeon										
18511		47.9	ok		dungeon										
13340		47.0	ok		dungeon										
21187		46.4	ok		rep										
22658		45.7	ok		crafted										
22269		45.4	ok		dungeon										
19378		45.3	ok		bwl										
18495		44.5	ok		dungeon										
81122		42.3	ok		dungeon										
55534		38.4	ok		crafted										
80759		38.4	ok		dungeon										
17078		37.8	ok		ony										
61261		37.8	ok		kara10										
20219		36.2	ok		dungeon										
55056		37.1	ok		rep										
19085		35.5	ok	H	rep										
19086		35.5	ok	A	rep										
12552		33.0	ok		dungeon										
81373		32.2	ok		rare										
12551		32.2	ok		dungeon										
60804		30.0	ok		dungeon										
22711		29.5	ok		zg										
18413		26.4	ok		dungeon										
13122		26.4	ok		rare										
20697		25.5	ok		rare										
61018		24.6	ok		dungeon										
18510		22.4	ok		dungeon										
58224		22.2	ok		rep										
15138		19.7	ok		ony										
14134		19.3	ok		crafted										
22660		18.1	ok		rep										
61593		18.0	ok		dungeon										
19857		16.7	ok		zg										
18811		14.4	ok		mc										
58208		13.1	ok		mc										
50430		12.8	ok		dungeon										
83465		12.6	ok		dungeon										
61544		10.9	ok		rare										
3475		5.0	ok		rare										
18382		4.4	ok		dungeon										
12905		4.3	ok		dungeon										
#R
#S	Chest	1
47026		238.8	ok		bwl										
60363		229.5	pvp		pvp	p									
47018		222.2	ok		bwl										
21997		206.6	ok		dungeon										
19825		199.5	ok		zg										
47010		192.1	ok		mc										
61037		184.0	ok		dungeon										
22089		182.8	ok		dungeon										
47002		177.0	ok		mc										
22669		174.7	ok		crafted										
83441		170.8	ok		dungeon										
55532		172.1	ok		crafted										
80507		168.3	ok		rep										
60426		169.3	ok		dungeon										
16730		163.5	ok		dungeon										
19693		163.5	ok		rep										
12618		155.9	ok		dungeon										
18503		154.9	ok		dungeon										
13394		149.7	ok		dungeon										
11678		144.6	ok		dungeon										
60290		138.7	ok		dungeon										
16726		137.9	ok		dungeon										
61287		131.6	ok		kara10										
13168		128.7	ok		dungeon										
22762		112.6	ok		rep										
20550		111.5	ok		crafted										
11604		108.1	ok		dungeon										
12628		86.1	ok		dungeon										
#R
#S	Wrists	1
19578		118.2	pvp		pvp	p									
47027		110.5	ok		bwl										
47019		106.7	ok		bwl										
21184		101.5	ok		rep										
21996		98.7	ok		dungeon										
60362		97.7	pvp		pvp	p									
33080		95.5	ok		bwl										
47011		96.2	ok		mc										
61366		94.2	ok		crafted										
47003		93.4	ok		mc										
19827		92.8	ok		zg										
19580		91.8	pvp		pvp	p									
55500		87.6	ok		world										
22088		87.4	ok		dungeon										
83459		86.1	ok		dungeon										
22671		84.9	ok		crafted										
18754		81.7	ok		dungeon										
60429		80.1	ok		dungeon										
18533		78.1	ok		dungeon										
22205		78.6	ok		dungeon										
61257		79.3	ok		kara10										
16735		75.4	ok		dungeon										
13951		76.2	ok		dungeon										
13400		74.4	ok		dungeon										
16722		68.1	ok		dungeon										
12936		68.2	ok		dungeon										
17014		60.7	ok		dungeon										
80851		58.3	ok		rep										
20687		30.9	ok		rep										
11767		26.1	ok		dungeon										
#R
#S	Gloves	1
47028		144.6	ok		bwl										
47012		142.3	ok		mc										
47020		142.5	ok		bwl										
58210		141.5	ok		mc										
21998		133.5	ok		dungeon										
19894		130.8	ok		zg										
60359		128.2	pvp		pvp	p									
22714		121.6	ok		zg										
60432		120.8	ok		dungeon										
47004		119.6	ok		mc										
22670		118.8	ok		crafted										
22090		116.9	ok		dungeon										
19057		112.9	ok		rep										
80510		110.0	ok		rep										
13162		110.8	ok		dungeon										
14525		108.2	ok		dungeon										
12639		109.9	ok		crafted										
61253		103.9	ok		kara10										
19164		102.7	ok		dungeon										
16737		99.1	ok		dungeon										
11745		96.5	ok		dungeon										
60287		96.0	ok		dungeon										
13072		98.0	ok		rare										
18383		91.6	ok		dungeon										
60791		88.1	ok		dungeon										
16724		86.4	ok		dungeon										
18722		84.4	ok		dungeon										
22763		77.4	ok		rep										
20549		74.6	ok		crafted										
20264		65.8	ok		zg										
12631		59.9	ok		crafted										
18326		54.6	ok		dungeon										
#R
#S	Waist	1
19137		175.1	ok		mc										
19392		150.2	ok		bwl										
21994		139.4	ok		dungeon										
47021		135.8	ok		bwl										
60358		135.4	pvp		pvp	p									
18547		133.0	ok		world										
47013		129.0	ok		mc										
80509		129.6	ok		rep										
19826		127.3	ok		zg										
47005		125.8	ok		mc										
47029		121.2	ok		bwl										
20041		121.8	ok	A	pvp										
13142		121.6	ok		dungeon										
60730		121.0	ok		rep										
22086		114.4	ok		dungeon										
50188		114.3	ok		dungeon										
20042		111.0	ok	A	pvp										
13502		110.9	ok		dungeon										
50428		108.2	ok		dungeon										
61062		104.4	ok		dungeon										
33125		106.3	ok		rep										
81376		105.6	ok		rare										
19087		99.4	ok	H	rep										
19091		99.4	ok	A	rep										
19051		99.7	ok		rep										
18529		91.8	ok		dungeon										
16736		90.2	ok		dungeon										
13384		89.6	ok		dungeon										
13077		87.1	ok		rare										
22197		88.1	ok		rep										
61290		85.7	ok		kara10										
16952		79.0	ok		bwl										
16723		73.9	ok		dungeon										
11703		74.8	ok		dungeon										
61648		70.1	ok		rep										
22764		70.2	ok		rep										
#R
#S	Legs	1
19402		240.0	ok		bwl										
22651		237.8	pvp	H	pvp	p									
22672		237.8	pvp	A	pvp	p									
22753		224.1	pvp	A	pvp	p									
47022		201.4	ok		bwl										
19855		195.6	ok		zg										
61365		187.1	ok		crafted										
22000		186.5	ok		dungeon										
60360		187.6	pvp		pvp	p									
47006		183.4	ok		mc										
47030		180.9	ok		bwl										
14554		175.7	ok		rare										
18861		175.8	ok		mc										
80511		172.6	ok		rep										
22092		171.7	ok		dungeon										
58228		169.2	ok		rep										
47014		167.7	ok		mc										
18380		164.1	ok		dungeon										
61591		164.9	ok		dungeon										
55058		163.5	ok		rep										
60434		162.8	ok		dungeon										
19694		159.6	ok		rep										
16732		151.2	ok		dungeon										
12619		151.7	ok		dungeon										
13498		150.6	ok		dungeon										
12935		146.5	ok		dungeon										
60289		144.0	ok		dungeon										
13075		145.2	ok		rare										
16728		138.5	ok		dungeon										
83466		137.2	ok		dungeon										
55533		141.6	ok		crafted										
11802		135.5	ok		dungeon										
18690		139.6	ok		dungeon										
17013		130.4	ok		dungeon										
61244		128.5	ok		kara10										
22328		120.9	ok		dungeon										
16954		118.9	ok		mc										
61058		117.7	ok		dungeon										
81123		111.7	ok		dungeon										
11927		89.2	ok		dungeon										
20671		76.6	ok		rep										
#R
#S	Boots	1
19387		190.9	ok		bwl										
47031		163.0	ok		bwl										
47015		154.4	ok		mc										
21995		150.5	ok		dungeon										
47023		151.4	ok		bwl										
60361		145.6	pvp		pvp	p									
61367		141.3	ok		crafted										
61007		141.9	ok		rep										
61246		135.5	ok		kara10										
61036		133.7	ok		dungeon										
20048		133.1	ok	A	pvp										
47007		130.1	ok		mc										
80508		128.3	ok		rep										
18806		129.8	ok		mc										
20049		124.1	ok	A	pvp										
60435		124.2	ok		dungeon										
58215		120.1	ok		mc										
22087		120.6	ok		dungeon										
19913		120.6	ok		zg										
13259		116.2	ok		dungeon										
13070		114.0	ok		rare										
13381		110.0	ok		dungeon										
16734		108.4	ok		dungeon										
18521		107.6	ok		dungeon										
12555		104.8	ok		dungeon										
16957		107.3	ok		bwl										
18692		102.1	ok		dungeon										
60288		100.0	ok		dungeon										
81362		101.8	ok		rare										
16725		98.0	ok		dungeon										
22270		94.7	ok		dungeon										
61289		94.6	ok		kara10										
58220		89.2	ok		rep										
14537		92.9	ok		dungeon										
11787		82.7	ok		dungeon										
20039		66.4	ok		dungeon										
#R
#S	Rings	2
19384		98.3	ok		bwl										
19432		89.4	ok		bwl										
17063		85.0	ok		mc										
19376		82.6	ok		bwl										
19325		79.7	ok		rep										
18821		77.6	ok		mc										
56062		72.0	ok		bwl										
60366		71.0	pvp		pvp	p									
2246		67.9	ok		rare										
22722		68.6	ok		zg										
19510		64.0	pvp	H	pvp	p									
19514		64.0	pvp		pvp	p									
19873		59.0	ok		zg										
18879		60.0	ok		mc										
20721		58.4	ok		rare										
18522		56.6	ok		dungeon										
60006		58.2	pvp		pvp	p									
19925		58.1	ok		zg										
19898		57.6	ok		zg										
61262		55.0	ok		kara10										
83264		55.3	ok		rare										
19912		55.2	ok		zg										
50189		55.1	ok		dungeon										
18813		53.7	ok		ony										
13373		51.7	ok		dungeon										
21182		51.5	ok		rep										
13098		51.4	ok		dungeon										
33123		48.2	ok		rep										
61545		49.5	ok		rare										
56094		47.6	ok		dungeon										
80760		47.0	ok		dungeon										
22331		47.4	ok		dungeon										
22255		47.4	ok		dungeon										
12548		47.4	ok		dungeon										
60695		48.3	ok		dungeon										
55359		47.8	ok		crafted										
60793		44.1	ok		dungeon										
22680		44.6	ok		rep										
81367		40.0	ok		rare										
55503		42.7	ok		world										
18701		42.3	ok		dungeon										
55259		40.5	ok		dungeon										
18500		42.0	ok		dungeon										
61533		40.0	ok		rare										
60561		36.0	ok		dungeon										
12544		38.4	ok		dungeon										
60499		38.0	ok		dungeon										
61034		37.8	ok		dungeon										
21189		37.1	ok		rep										
60334		33.7	ok		dungeon										
19138		34.6	ok		mc										
61294		34.6	ok		kara10										
17110		33.7	ok		mc										
58209		33.0	ok		mc										
60739		33.0	ok		dungeon										
11669		32.0	ok		dungeon										
56065		30.0	ok		crafted										
19403		30.3	ok		bwl										
20682		29.6	ok		rep										
61051		28.6	ok		dungeon										
18399		27.3	ok		rep										
19518		27.8	pvp		pvp	p									
19522		27.8	pvp		pvp	p									
56031		27.6	ok		kara10										
19893		27.5	ok		zg										
18403		26.6	ok		ony										
61032		26.6	ok		dungeon										
22721		26.6	ok		zg										
50192		26.4	ok		dungeon										
60465		24.0	ok		dungeon										
60367		26.3	pvp		pvp	p									
58227		26.0	ok		rep										
22339		23.4	ok		dungeon										
60005		22.1	pvp		pvp	p									
58256		22.0	ok		rep										
18315		22.0	ok		dungeon										
56059		20.0	ok		crafted										
61004		20.0	ok		rep										
19140		19.8	ok		mc										
41062		19.5	ok		rare										
83268		19.5	ok		rare										
13392		19.2	ok		dungeon										
55263		18.0	ok		crafted										
19147		16.5	ok		mc										
22433		16.5	ok		dungeon										
81379		10.5	ok		rare										
19397		9.5	ok		bwl										
13001		9.0	ok		rare										
12543		9.0	ok		dungeon										
12545		9.0	ok		dungeon										
61251		8.0	ok		kara10										
60622		8.0	ok		dungeon										
61588		7.0	ok		rare										
56032		6.5	ok		mc										
60415		5.5	ok		dungeon										
60665		5.5	ok		dungeon										
19863		0.0	ok		zg										
55360		0.0	ok		crafted										
60547		0.0	ok		dungeon										
#R
#S	Trinkets	2
19406		110.0	ok		bwl										
19431		67.4	ok		bwl										
61816		62.0	ok		kara10										
18537		49.0	ok		dungeon										
13965		40.0	ok		dungeon										
60559		38.4	ok		dungeon										
18406		37.0	ok		ony										
17082		35.2	ok		mc										
33081		33.0	ok		bwl										
13966		33.0	ok		dungeon										
18370		30.0	ok		dungeon										
17904		30.0	ok	A	rep										
17909		30.0	ok	H	rep										
58238		26.4	ok		mc										
55364		26.0	ok		crafted										
55363		24.2	ok		crafted										
19379		22.0	ok		bwl										
11815		20.0	ok		dungeon										
83563		16.0	ok		rep										
61299		15.0	ok		kara10										
55501		15.0	ok		world										
61700		15.0	ok		dungeon										
17902		15.0	ok	A	rep										
17903		15.0	ok	A	rep										
17907		15.0	ok	H	rep										
17908		15.0	ok	H	rep										
19024		15.0	ok		rep										
61059		14.5	ok		dungeon										
12930		14.5	ok		dungeon										
20071		13.2	ok	A	pvp										
20072		13.2	ok	H	pvp										
61450		13.0	ok		kara10										
61014		11.5	ok		dungeon										
81364		8.0	ok		rare										
60461		7.5	ok		dungeon										
60464		7.5	ok		dungeon										
60570		7.5	ok		dungeon										
11810		7.0	ok		dungeon										
11832		6.0	ok		dungeon										
19950		0.0	ok		zg										
61263		0.0	ok		kara10										
61451		0.0	ok		kara10										
58231		0.0	ok		rep										
61531		0.0	ok		rare										
#R
#S	2H Weapon	1
19364		1305.2	ok		bwl										
19357		1181.7	ok		bwl										
19358		1073.8	ok		bwl										
18542		1037.4	ok		world										
19854		1038.0	ok		zg										
19354		1082.4	ok		bwl										
12782		821.8	ok		dungeon										
19167		956.0	ok		dungeon										
81369		969.2	ok		rare										
33150		1176.6	ok		ony										
55495		1002.0	ok		world										
2801		962.1	ok		rare										
19323		970.6	ok		rep										
61595		859.3	ok		dungeon										
61044		883.3	ok		dungeon										
83440		858.6	ok		dungeon										
13003		766.1	ok		rare										
18822		989.8	ok		mc										
61016		875.0	ok		dungeon										
18759		832.6	ok		dungeon										
20669		832.0	ok		rep										
12784		843.8	ok		dungeon										
13167		804.0	ok		dungeon										
18538		915.6	ok		dungeon										
80531		867.4	ok		rep										
80534		867.4	ok		rep										
80537		867.4	ok		rep										
80538		867.4	ok		rep										
80547		867.4	ok		rep										
80631		867.4	ok		rep										
80634		867.4	ok		rep										
80637		867.4	ok		rep										
80638		867.4	ok		rep										
58232		915.0	ok		rep										
18420		80.0	ok		dungeon										
11816		751.6	ok		dungeon										
19946		902.0	ok		zg										
20660		795.6	ok		rep										
13163		820.6	ok		dungeon										
12776		753.8	ok		dungeon										
18520		834.6	ok		dungeon										
60498		889.4	ok		dungeon										
18502		821.2	ok		dungeon										
50429		820.9	ok		dungeon										
18324		767.8	ok		dungeon										
61277		1011.4	ok		kara10										
13047		770.0	ok		rare										
18725		781.6	ok		dungeon										
20696		825.2	ok		rare										
19353		1117.2	ok		bwl										
83461		835.3	ok		dungeon										
11931		778.0	ok		dungeon										
19334		1112.6	ok		bwl										
55504		937.9	ok		world										
19900		884.4	ok		zg										
22208		756.6	ok		dungeon										
11921		747.1	ok		dungeon										
61534		749.6	ok		rare										
60413		838.0	ok		dungeon										
18531		801.4	ok		dungeon										
83262		816.6	ok		rare										
61532		736.6	ok		rare										
17076		1117.8	ok		mc										
11786		727.8	ok		dungeon										
13056		728.8	ok		rare										
22314		783.3	ok		dungeon										
22333		785.5	ok		dungeon										
17104		1098.6	ok		mc										
12796		783.2	ok		dungeon										
11803		701.4	ok		dungeon										
60808		779.6	ok		dungeon										
33140		744.0	ok		rep										
17073		898.4	ok		mc										
60293		843.2	ok		dungeon										
21188		896.4	ok		rep										
40080		668.0	ok		dungeon										
#R
#S	1H Weapon	1
19363		963.3	ok		bwl										
19352		883.4	ok		bwl										
19360		937.6	ok		bwl										
55041		744.2	ok		rep										
18832		773.9	ok		mc										
19362		772.4	ok		bwl										
19335		837.4	ok		bwl										
18376		620.0	ok		dungeon										
19865		743.8	ok		zg										
60416		622.4	ok		dungeon										
2244		617.6	ok		rare										
19550		701.4	pvp	H	pvp	p									
19554		701.4	pvp		pvp	p									
84600		701.5	ok		rep										
19867		719.8	ok		zg										
13006		614.6	ok		rare										
19168		767.4	ok		dungeon										
33157		846.6	ok		ony										
19864		623.9	ok		zg										
18683		603.2	ok		dungeon										
13182		566.8	ok		dungeon										
22383		620.4	ok		crafted										
80530		636.8	ok		rep										
80533		636.8	ok		rep										
80536		636.8	ok		rep										
80630		636.8	ok		rep										
80633		636.8	ok		rep										
80636		636.8	ok		rep										
61453		763.7	ok		kara10										
22384		679.3	ok		crafted										
61046		645.3	ok		dungeon										
17105		662.9	ok		mc										
81260		697.6	ok		mc										
11702		547.0	ok		dungeon										
23132		606.6	ok		dungeon										
17103		773.2	ok		mc										
58216		566.8	ok		rep										
60565		552.4	ok		dungeon										
18044		560.3	ok		dungeon										
15806		591.5	ok		dungeon										
61295		660.4	ok		kara10										
19103		626.4	ok		rep										
19104		626.4	ok		rep										
18498		585.0	ok		dungeon										
10837		550.9	ok		dungeon										
61006		614.1	ok		rep										
60536		529.7	ok		dungeon										
18737		598.9	ok		dungeon										
80535		627.8	ok		rep										
80635		627.8	ok		rep										
13015		588.0	ok		rare										
12940		607.6	ok		dungeon										
60384		631.9	ok		rare										
20675		599.2	ok		rep										
18484		588.0	ok		dungeon										
81018		587.5	ok		dungeon										
13036		552.4	ok		rare										
18348		831.4	ok		ony										
19968		650.8	ok		zg										
17016		683.4	ok		dungeon										
11805		535.8	ok		dungeon										
17015		681.4	ok		dungeon										
61452		647.2	ok		kara10										
83269		687.8	ok		rare										
22322		584.2	ok		dungeon										
12774		529.6	ok		crafted										
19170		742.2	ok		dungeon										
13204		569.6	ok		dungeon										
20698		599.8	ok		rare										
19351		817.2	ok		bwl										
19890		592.8	ok		zg										
19901		639.2	ok		zg										
18671		553.2	ok		rep										
19964		582.0	ok		zg										
18310		549.3	ok		dungeon										
18048		558.6	ok		dungeon										
18321		548.8	ok		dungeon										
18396		575.8	ok		dungeon										
83259		554.8	ok		rare										
60696		6.0	ok		dungeon										
83564		695.8	ok		rep										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
60543		513.8	ok		dungeon										
#R
#S	Off-hand	1
19349		390.7	ok		bwl										
33155		386.3	ok		ony										
33135		353.9	ok		rep										
20688		350.9	ok		rep										
33073		339.9	ok		bwl										
17066		333.3	ok		mc										
58242		328.0	ok		mc										
19862		326.7	ok		zg										
19321		322.4	ok		rep										
18168		305.4	ok		mc										
40003		300.9	ok		dungeon										
58233		300.6	ok		rep										
61276		299.4	ok		kara10										
61009		295.2	ok		rep										
83444		293.6	ok		dungeon										
55498		287.9	ok		world										
80543		286.5	ok		rep										
80643		286.5	ok		rep										
18756		282.5	ok		dungeon										
60726		283.0	ok		rep										
61028		273.7	ok		dungeon										
23139		273.7	ok		dungeon										
18696		267.5	ok		dungeon										
18673		266.0	ok		rep										
12602		264.7	ok		dungeon										
22336		264.7	ok		dungeon										
18499		262.3	ok		dungeon										
13529		253.7	ok		dungeon										
10835		250.4	ok		dungeon										
1168		249.6	ok		rare										
13083		243.0	ok		rare										
11785		243.0	ok		dungeon										
13243		235.5	ok		dungeon										
13375		228.5	ok		dungeon										
60431		50.4	ok		dungeon										
13385		45.6	ok		dungeon										
19142		40.9	ok		mc										
55244		40.2	ok		crafted										
19366		34.6	ok		bwl										
61055		33.2	ok		dungeon										
23156		30.9	ok		dungeon										
55361		27.6	ok		crafted										
19891		26.6	ok		zg										
61268		26.6	ok		kara10										
22253		22.2	ok		dungeon										
19315		16.5	ok		rep										
80539		7.5	ok		rep										
80639		7.5	ok		rep										
60417		7.5	ok		dungeon										
22329		4.5	ok		dungeon										
#R
#S	Relic	1
33086		0.0	ok		bwl										
33087		0.0	ok		ony										
58240		0.0	ok		mc										
61443		0.0	ok		kara10										
23201		0.0	ok		dungeon										
23203		0.0	ok		rare										
33235		0.0	ok		rep										
22401		0.0	ok		dungeon										
22400		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Healing Spells +24	29.0	ok			Defense:7|Stamina:10|Healing:24
	Healing and Spell Damage +12	6.0	ok			SpellPower:12
	Strength +8	16.0	ok			Strength:8
#G	Neck/Ring
	Healing +12		ok			Healing:12
	+6 Strength	12.0	ok			Strength:6
	All Stats +3	17.1	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+5 Strength	10.0	ok			Strength:5
	+6 Stamina	13.2	ok			Stamina:6
	Spell Damage +5	2.5	ok			SpellPower:5
#G	Shoulders
	+33 Healing Spells		ok			Healing:33
	+5 Fire Resistance		ok			
	+2% Haste		ok			Haste:2
#G	Cloak
	Agility +3	4.5	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	+9 Damage and Healing Spells	4.5	ok			SpellPower:9
#G	Wrists
	Healing Spells +24		ok			Healing:24
	Spell Damage +12	6.0	ok			SpellPower:12
	Stamina +9	19.8	ok			Stamina:9
#G	Gloves
	+9 Damage and Healing Spells	4.5	ok			SpellPower:9
	Defense +5	5.0	ok			Defense:5
	Strength +7	14.0	ok			Strength:7
#G	Waist
	Healing +8		ok			Healing:8
	+6 Agility	9.0	ok			Agility:6
	+5 Defense		ok			
#G	Legs
	Defense +7/Stamina +10/Healing Spells +24	29.0	ok			Defense:7|Stamina:10|Healing:24
	+9 Damage and Healing Spells	4.5	ok			SpellPower:9
	Healing and Spell Damage +12	6.0	ok			SpellPower:12
	Strength +8	16.0	ok			Strength:8
#G	Boots
	+9 Damage and Healing Spells	4.5	ok			SpellPower:9
	+15 Stamina	33.0	ok			Stamina:15
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55		ok			Healing:55
	Crusader		ok			
#G	1H Weapon
	Healing Spells +55		ok			Healing:55
	Crusader		ok			
#G	Off-hand
	Stamina +7	15.4	ok			Stamina:7
	Blocking +2%		ok			
]] },
  { key = "c3", name = "Retribution", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.64, ["Agility"] = 1.5, ["Crit"] = 30, ["Hit"] = 20, ["Haste"] = 18, ["SpellPower"] = 0.4, ["SpellDmg"] = 0.4, ["Holy"] = 0.4, ["WSkill"] = 10, ["Armor Pen"] = 0.4, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "Octo forum ret math (Asd123: 1 Str = 2.9 AP) plus melee estimates (estimated, pinned for review); Kings taken out of Strength (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
19372		134.42	ok		bwl										
61291		126.0	ok		kara10										
47024		115.68	ok		bwl										
47008		106.3	ok		mc										
60365		99.04	pvp		pvp	p									
60291		93.5	ok		dungeon										
20263		89.58	ok		zg										
61047		88.08	ok		dungeon										
60562		86.4	ok		dungeon										
81131		79.32	ok		dungeon										
21999		77.52	ok		dungeon										
22411		76.96	ok		dungeon										
60437		69.04	ok		rare										
22091		65.84	ok		dungeon										
81124		64.32	ok		dungeon										
16731		53.1	ok		dungeon										
61003		49.68	ok		rep										
55530		47.52	ok		crafted										
11746		47.52	ok		dungeon										
22223		44.8	ok		dungeon										
16727		43.32	ok		dungeon										
18718		42.24	ok		dungeon										
47000		42.56	ok		mc										
82953		39.6	ok		dungeon										
61590		40.26	ok		dungeon										
47016		38.88	ok		bwl										
12620		31.68	ok		dungeon										
20551		30.0	ok		crafted										
16955		18.0	ok		ony										
81262		5.6	ok		mc										
#R
#S	Neck	1
19856		70.0	ok		zg										
18404		68.0	ok		ony										
19377		65.0	ok		bwl										
22659		60.0	ok		rep										
19491		54.9	ok		rep										
61029		50.4	ok		dungeon										
60997		48.0	ok		dungeon										
17782		41.82	ok		mc										
60348		41.12	ok		dungeon										
22340		42.5	ok		dungeon										
18205		42.0	ok		ony										
61012		36.32	ok		rep										
56072		36.0	ok		crafted										
12059		32.4	ok		dungeon										
60460		31.68	ok		dungeon										
11933		32.0	ok		dungeon										
17044		30.0	ok		dungeon										
17065		23.76	ok		mc										
17109		24.4	ok		mc										
19534		24.0	pvp		pvp	p									
19538		24.0	pvp	A	pvp	p									
81374		22.7	ok		rare										
18381		22.5	ok		dungeon										
33143		20.7	ok		rep										
19383		21.0	ok		bwl										
20695		20.0	ok		rare										
17111		19.5	ok		world										
13177		19.5	ok		dungeon										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
11755		15.84	ok		dungeon										
18814		13.6	ok		mc										
19923		8.8	ok		zg										
19426		8.8	ok		rep										
23125		8.8	ok		dungeon										
55496		8.0	ok		world										
22657		8.0	ok		rep										
61703		6.4	ok		dungeon										
60735		4.4	ok		dungeon										
1443		4.4	ok		rare										
22403		3.6	ok		dungeon										
19885		0.0	ok		zg										
61015		0.0	ok		dungeon										
#R
#S	Shoulders	1
61649		91.44	ok		rep										
19394		91.08	ok		bwl										
20057		85.08	ok	A	pvp										
47025		83.2	ok		bwl										
47009		82.32	ok		mc										
20058		73.02	ok	A	pvp										
22001		73.82	ok		dungeon										
22093		72.98	ok		dungeon										
60364		70.4	pvp		pvp	p									
60567		62.1	ok		dungeon										
60292		60.3	ok		dungeon										
19878		58.74	ok		zg										
61038		48.84	ok		dungeon										
55531		42.24	ok		crafted										
16733		42.54	ok		dungeon										
18493		39.6	ok		dungeon										
13405		36.96	ok		dungeon										
47017		36.48	ok		bwl										
58255		31.68	ok		rep										
60433		31.62	ok		dungeon										
16729		29.76	ok		dungeon										
12557		26.34	ok		dungeon										
47001		25.52	ok		mc										
20683		20.0	ok		rep										
19695		20.0	ok		rep										
13166		20.0	ok		dungeon										
18384		15.84	ok		dungeon										
16953		0.0	ok		bwl										
#R
#S	Cloak	1
61249		78.08	ok		kara10										
19436		66.24	ok		bwl										
20691		66.9	ok		rep										
61010		59.4	ok		rep										
18541		60.0	ok		world										
17102		57.0	ok		mc										
19398		50.0	ok		bwl										
22337		44.88	ok		dungeon										
58258		48.0	ok		rep										
20068		47.5	ok	H	pvp										
20073		47.5	ok	A	pvp										
20219		45.84	ok		dungeon										
80506		42.06	ok		rep										
80606		42.06	ok		rep										
23127		41.4	ok		dungeon										
13340		42.5	ok		dungeon										
21187		42.5	ok		rep										
19907		39.5	ok		zg										
55040		39.0	ok		rep										
18328		34.32	ok		dungeon										
18689		31.68	ok		dungeon										
13397		30.48	ok		dungeon										
18204		30.0	ok		world										
22712		28.0	ok		zg										
17107		23.76	ok		mc										
22269		25.5	ok		dungeon										
18511		25.5	ok		dungeon										
18811		25.2	ok		mc										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
18734		21.12	ok		dungeon										
12552		22.5	ok		dungeon										
13122		22.5	ok		rare										
81122		16.0	ok		dungeon										
13203		16.0	ok		dungeon										
60804		15.0	ok		dungeon										
19378		13.6	ok		bwl										
11930		10.5	ok		dungeon										
81373		10.5	ok		rare										
19857		9.2	ok		zg										
22711		9.2	ok		zg										
17078		8.0	ok		ony										
20697		8.0	ok		rare										
50430		6.4	ok		dungeon										
58208		6.4	ok		mc										
83465		6.4	ok		dungeon										
61593		6.0	ok		dungeon										
19085		5.6	ok	H	rep										
19086		5.6	ok	A	rep										
61544		5.6	ok		rare										
58224		5.2	ok		rep										
55056		4.4	ok		rep										
18510		0.0	ok		dungeon										
#R
#S	Chest	1
47026		129.88	ok		bwl										
47010		114.26	ok		mc										
21997		94.94	ok		dungeon										
22089		95.84	ok		dungeon										
80507		92.52	ok		rep										
19825		90.66	ok		zg										
60290		88.22	ok		dungeon										
83441		83.92	ok		dungeon										
60363		86.68	pvp		pvp	p									
61037		57.24	ok		dungeon										
16730		54.6	ok		dungeon										
47018		53.6	ok		bwl										
13394		50.16	ok		dungeon										
60426		46.68	ok		dungeon										
11678		45.54	ok		dungeon										
18503		42.24	ok		dungeon										
13168		38.88	ok		dungeon										
47002		37.68	ok		mc										
55532		38.0	ok		crafted										
16726		34.32	ok		dungeon										
22669		31.68	ok		crafted										
12618		31.68	ok		dungeon										
19693		20.0	ok		rep										
61287		7.2	ok		kara10										
#R
#S	Wrists	1
47027		84.38	ok		bwl										
33080		80.16	ok		bwl										
19578		66.66	pvp		pvp	p									
61366		65.52	ok		crafted										
21184		65.16	ok		rep										
47011		57.6	ok		mc										
19580		55.38	pvp		pvp	p									
55500		49.68	ok		world										
12936		50.0	ok		dungeon										
18533		44.88	ok		dungeon										
13400		45.84	ok		dungeon										
19827		43.08	ok		zg										
21996		41.4	ok		dungeon										
83459		39.6	ok		dungeon										
22088		40.46	ok		dungeon										
60362		37.76	pvp		pvp	p									
22205		36.9	ok		dungeon										
60429		31.68	ok		dungeon										
18754		31.68	ok		dungeon										
16722		24.48	ok		dungeon										
47019		23.76	ok		bwl										
47003		23.76	ok		mc										
16735		22.98	ok		dungeon										
22671		15.84	ok		crafted										
13951		10.5	ok		dungeon										
61257		4.4	ok		kara10										
#R
#S	Gloves	1
22714		100.16	ok		zg										
47028		89.58	ok		bwl										
21998		82.8	ok		dungeon										
47012		81.36	ok		mc										
60791		74.32	ok		dungeon										
60359		71.76	pvp		pvp	p									
58210		64.74	ok		mc										
22090		65.44	ok		dungeon										
18722		58.08	ok		dungeon										
80510		54.6	ok		rep										
60287		52.8	ok		dungeon										
11745		52.8	ok		dungeon										
13162		53.76	ok		dungeon										
16737		49.38	ok		dungeon										
19894		44.88	ok		zg										
14525		39.6	ok		dungeon										
60432		38.4	ok		dungeon										
16724		36.96	ok		dungeon										
47020		35.44	ok		bwl										
19057		31.68	ok		rep										
47004		32.0	ok		mc										
12639		30.0	ok		crafted										
22670		23.76	ok		crafted										
13072		23.76	ok		rare										
18326		21.12	ok		dungeon										
19164		18.0	ok		dungeon										
61253		7.6	ok		kara10										
20264		0.0	ok		zg										
#R
#S	Waist	1
19137		131.84	ok		mc										
19392		94.8	ok		bwl										
47013		90.66	ok		mc										
47029		85.04	ok		bwl										
61648		83.52	ok		rep										
80509		81.96	ok		rep										
21994		77.6	ok		dungeon										
20041		74.88	ok	A	pvp										
20042		72.24	ok	A	pvp										
22086		65.04	ok		dungeon										
19826		62.04	ok		zg										
60358		62.4	pvp		pvp	p									
13142		59.6	ok		dungeon										
19087		58.02	ok	H	rep										
19091		58.02	ok	A	rep										
18547		57.96	ok		world										
16736		47.46	ok		dungeon										
18529		44.88	ok		dungeon										
81376		48.0	ok		rare										
13502		44.04	ok		dungeon										
13384		39.9	ok		dungeon										
60730		39.12	ok		rep										
61062		36.48	ok		dungeon										
13077		37.26	ok		rare										
47005		36.08	ok		mc										
33125		38.0	ok		rep										
19051		31.68	ok		rep										
47021		29.04	ok		bwl										
50188		28.98	ok		dungeon										
16723		26.4	ok		dungeon										
50428		23.76	ok		dungeon										
61290		6.4	ok		kara10										
16952		0.0	ok		bwl										
#R
#S	Legs	1
19402		148.4	ok		bwl										
47030		148.2	ok		bwl										
61365		143.04	ok		crafted										
22651		131.84	pvp	H	pvp	p									
22672		131.84	pvp	A	pvp	p									
22753		124.16	pvp	A	pvp	p									
22000		112.5	ok		dungeon										
60289		110.58	ok		dungeon										
19855		95.04	ok		zg										
83466		95.64	ok		dungeon										
22092		93.24	ok		dungeon										
80511		91.74	ok		rep										
58228		88.52	ok		rep										
47014		87.36	ok		mc										
14554		82.8	ok		rare										
18380		83.1	ok		dungeon										
60360		81.04	pvp		pvp	p									
16732		77.22	ok		dungeon										
11802		73.92	ok		dungeon										
16728		64.8	ok		dungeon										
47006		62.56	ok		mc										
13075		62.1	ok		rare										
47022		58.08	ok		bwl										
55058		54.96	ok		rep										
12619		52.8	ok		dungeon										
60434		50.46	ok		dungeon										
18861		47.52	ok		mc										
61591		39.12	ok		dungeon										
19694		40.0	ok		rep										
12935		34.32	ok		dungeon										
13498		31.68	ok		dungeon										
20671		30.0	ok		rep										
61244		8.4	ok		kara10										
81123		5.6	ok		dungeon										
16954		0.0	ok		mc										
#R
#S	Boots	1
58215		64.74	ok		mc										
19387		102.8	ok		bwl										
47015		88.52	ok		mc										
61367		83.14	ok		crafted										
47031		84.3	ok		bwl										
21995		72.8	ok		dungeon										
80508		70.38	ok		rep										
61246		62.8	ok		kara10										
20049		60.6	ok	A	pvp										
20048		57.96	ok	A	pvp										
12555		56.46	ok		dungeon										
58220		52.8	ok		rep										
22087		51.48	ok		dungeon										
13070		50.46	ok		rare										
61036		45.18	ok		dungeon										
47023		42.96	ok		bwl										
18692		42.54	ok		dungeon										
13259		41.4	ok		dungeon										
60288		39.6	ok		dungeon										
22270		39.34	ok		dungeon										
60361		39.12	pvp		pvp	p									
60435		35.4	ok		dungeon										
47007		28.56	ok		mc										
16734		27.12	ok		dungeon										
13381		26.4	ok		dungeon										
16725		21.12	ok		dungeon										
19913		12.0	ok		zg										
61007		12.0	ok		rep										
81362		7.92	ok		rare										
18806		7.2	ok		mc										
61289		5.6	ok		kara10										
16957		0.0	ok		bwl										
#R
#S	Rings	2
19432		72.6	ok		bwl										
18821		73.2	ok		mc										
19384		68.0	ok		bwl										
21182		65.84	ok		rep										
19325		66.0	ok		rep										
17063		64.0	ok		mc										
81367		52.8	ok		rare										
80760		53.9	ok		dungeon										
56094		53.76	ok		dungeon										
19510		49.68	pvp	H	pvp	p									
19514		49.68	pvp		pvp	p									
60561		47.52	ok		dungeon										
56065		47.76	ok		crafted										
19898		50.0	ok		zg										
61545		50.0	ok		rare										
12548		45.84	ok		dungeon										
60366		43.76	pvp		pvp	p									
13098		46.0	ok		dungeon										
60006		44.0	pvp		pvp	p									
60739		43.0	ok		dungeon										
55259		40.62	ok		dungeon										
18500		42.5	ok		dungeon										
61262		38.76	ok		kara10										
19925		41.0	ok		zg										
18522		36.96	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
2246		36.9	ok		rare										
20721		36.48	ok		rare										
22255		36.48	ok		dungeon										
19873		35.76	ok		zg										
60465		31.68	ok		dungeon										
41062		34.0	ok		rare										
60793		31.62	ok		dungeon										
33123		26.4	ok		rep										
60334		25.62	ok		dungeon										
60499		27.0	ok		dungeon										
56062		24.84	ok		bwl										
19397		25.6	ok		bwl										
61004		25.2	ok		rep										
61251		24.4	ok		kara10										
18701		22.5	ok		dungeon										
18399		21.06	ok		rep										
13373		20.34	ok		dungeon										
19376		21.0	ok		bwl										
22331		18.48	ok		dungeon										
21189		20.0	ok		rep										
83268		20.0	ok		rare										
60547		20.0	ok		dungeon										
61034		18.0	ok		dungeon										
55263		18.0	ok		crafted										
19147		13.2	ok		mc										
12544		10.56	ok		dungeon										
20682		9.6	ok		rep										
19403		8.4	ok		bwl										
81379		8.4	ok		rare										
56031		8.0	ok		kara10										
17110		7.6	ok		mc										
18403		7.2	ok		ony										
61032		7.2	ok		dungeon										
22721		7.2	ok		zg										
56059		7.2	ok		crafted										
13001		7.2	ok		rare										
12543		7.2	ok		dungeon										
12545		7.2	ok		dungeon										
19518		6.4	pvp		pvp	p									
19522		6.4	pvp		pvp	p									
60622		6.4	ok		dungeon										
22339		6.4	ok		dungeon										
55503		6.0	ok		world										
61588		5.6	ok		rare										
56032		5.2	ok		mc										
60367		5.2	pvp		pvp	p									
19138		4.8	ok		mc										
61294		4.8	ok		kara10										
13392		4.8	ok		dungeon										
50189		4.5	ok		dungeon										
19893		4.4	ok		zg										
60415		4.4	ok		dungeon										
22433		4.4	ok		dungeon										
60665		4.4	ok		dungeon										
60005		3.6	pvp		pvp	p									
18813		0.0	ok		ony										
19140		0.0	ok		mc										
19863		0.0	ok		zg										
55360		0.0	ok		crafted										
#R
#S	Trinkets	2
19406		96.0	ok		bwl										
13965		60.0	ok		dungeon										
60501		54.0	ok		dungeon										
55364		46.0	ok		crafted										
61299		36.0	ok		kara10										
18537		34.0	ok		dungeon										
60461		24.0	ok		dungeon										
60464		24.0	ok		dungeon										
61263		20.0	ok		kara10										
11815		20.0	ok		dungeon										
55363		18.0	ok		crafted										
60559		18.0	ok		dungeon										
19379		17.6	ok		bwl										
83563		12.8	ok		rep										
55501		12.0	ok		world										
61700		12.0	ok		dungeon										
12930		11.6	ok		dungeon										
61450		10.4	ok		kara10										
61014		9.2	ok		dungeon										
60570		7.5	ok		dungeon										
81364		6.4	ok		rare										
11832		4.8	ok		dungeon										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
61451		0.0	ok		kara10										
58231		0.0	ok		rep										
61531		0.0	ok		rare										
#R
#S	2H Weapon	1
18822		1016.68	ok		mc										
19358		1069.28	ok		bwl										
19357		1171.14	ok		bwl										
58232		960.04	ok		rep										
19167		955.4	ok		dungeon										
83440		891.0	ok		dungeon										
19353		1090.68	ok		bwl										
61532		773.24	ok		rare										
18538		949.68	ok		dungeon										
18420		109.2	ok		dungeon										
19323		969.76	ok		rep										
2801		950.76	ok		rare										
81369		947.68	ok		rare										
20696		855.44	ok		rare										
18324		794.44	ok		dungeon										
20660		814.16	ok		rep										
61595		844.2	ok		dungeon										
83461		851.8	ok		dungeon										
18520		844.6	ok		dungeon										
50429		831.4	ok		dungeon										
12782		775.0	ok		dungeon										
19364		1232.6	ok		bwl										
18725		791.6	ok		dungeon										
13167		796.16	ok		dungeon										
60498		891.56	ok		dungeon										
80531		859.8	ok		rep										
80534		859.8	ok		rep										
80537		859.8	ok		rep										
80538		859.8	ok		rep										
80547		859.8	ok		rep										
80631		859.8	ok		rep										
80634		859.8	ok		rep										
80637		859.8	ok		rep										
80638		859.8	ok		rep										
11921		764.6	ok		dungeon										
11816		744.68	ok		dungeon										
18542		978.04	ok		world										
55495		952.4	ok		world										
13056		750.8	ok		rare										
19900		894.4	ok		zg										
61277		1005.4	ok		kara10										
33150		1122.0	ok		ony										
19854		976.4	ok		zg										
13003		741.14	ok		rare										
55504		943.52	ok		world										
61016		848.6	ok		dungeon										
11931		773.0	ok		dungeon										
19354		1011.48	ok		bwl										
12784		815.2	ok		dungeon										
83262		818.52	ok		rare										
13163		796.96	ok		dungeon										
61044		835.68	ok		dungeon										
20669		794.6	ok		rep										
22314		783.3	ok		dungeon										
12796		792.8	ok		dungeon										
13047		732.76	ok		rare										
11803		710.36	ok		dungeon										
19946		859.0	ok		zg										
12776		713.4	ok		dungeon										
22208		730.2	ok		dungeon										
17104		1098.6	ok		mc										
19334		1077.4	ok		bwl										
17076		1092.6	ok		mc										
60413		808.4	ok		dungeon										
60293		849.6	ok		dungeon										
61534		714.4	ok		rare										
18759		766.6	ok		dungeon										
17073		898.4	ok		mc										
60808		773.2	ok		dungeon										
21188		892.4	ok		rep										
40080		671.2	ok		dungeon										
22333		754.2	ok		dungeon										
33140		728.6	ok		rep										
#R
#S	1H Weapon	1
19362		762.76	ok		bwl										
19335		810.56	ok		bwl										
18832		789.66	ok		mc										
33157		818.6	ok		ony										
19352		876.96	ok		bwl										
19865		753.8	ok		zg										
19363		934.7	ok		bwl										
84600		709.68	ok		rep										
61453		737.3	ok		kara10										
55041		734.48	ok		rep										
2244		621.08	ok		rare										
19351		802.2	ok		bwl										
22384		689.8	ok		crafted										
61452		675.2	ok		kara10										
58216		577.04	ok		rep										
17016		701.08	ok		dungeon										
18498		566.2	ok		dungeon										
19103		636.0	ok		rep										
19104		636.0	ok		rep										
12940		620.16	ok		dungeon										
19550		694.96	pvp	H	pvp	p									
19554		694.96	pvp		pvp	p									
83564		695.8	ok		rep										
15806		597.26	ok		dungeon										
60536		537.38	ok		dungeon										
13036		564.32	ok		rare										
10837		555.24	ok		dungeon										
17015		695.4	ok		dungeon										
80530		630.92	ok		rep										
80533		630.92	ok		rep										
80536		630.92	ok		rep										
80630		630.92	ok		rep										
80633		630.92	ok		rep										
80636		630.92	ok		rep										
19360		907.2	ok		bwl										
11702		541.12	ok		dungeon										
60565		548.44	ok		dungeon										
81260		689.4	ok		mc										
83269		697.8	ok		rare										
22322		594.2	ok		dungeon										
60543		513.8	ok		dungeon										
12774		539.6	ok		crafted										
60416		603.2	ok		dungeon										
13006		599.0	ok		rare										
20675		599.2	ok		rep										
18484		588.0	ok		dungeon										
13015		583.76	ok		rare										
13204		575.36	ok		dungeon										
19968		644.28	ok		zg										
18376		588.28	ok		dungeon										
18683		581.28	ok		dungeon										
13182		544.88	ok		dungeon										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
18737		587.9	ok		dungeon										
17103		753.8	ok		mc										
61006		597.2	ok		rep										
18671		556.4	ok		rep										
11805		527.0	ok		dungeon										
17105		637.6	ok		mc										
19864		594.2	ok		zg										
20698		596.6	ok		rare										
19901		639.2	ok		zg										
61046		616.7	ok		dungeon										
22383		587.6	ok		crafted										
18310		549.3	ok		dungeon										
18044		533.9	ok		dungeon										
19964		580.4	ok		zg										
18048		557.2	ok		dungeon										
18321		547.4	ok		dungeon										
18396		574.6	ok		dungeon										
83259		553.6	ok		rare										
60696		4.8	ok		dungeon										
81018		564.4	ok		dungeon										
18348		805.0	ok		ony										
19890		579.6	ok		zg										
#R
#S	Off-hand	1
60431		58.2	ok		dungeon										
13385		33.12	ok		dungeon										
55244		19.92	ok		crafted										
19366		13.6	ok		bwl										
19315		13.2	ok		rep										
19142		11.6	ok		mc										
55361		8.0	ok		crafted										
19891		7.2	ok		zg										
61268		7.2	ok		kara10										
22253		7.2	ok		dungeon										
80539		6.0	ok		rep										
80639		6.0	ok		rep										
60417		6.0	ok		dungeon										
22329		3.6	ok		dungeon										
23156		3.6	ok		dungeon										
#R
#S	Relic	1
33086		0.0	ok		bwl										
33087		0.0	ok		ony										
58240		0.0	ok		mc										
61443		0.0	ok		kara10										
23201		0.0	ok		dungeon										
23203		0.0	ok		rare										
33235		0.0	ok		rep										
22401		0.0	ok		dungeon										
22400		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Defense +7/Stamina +10/Healing Spells +24		ok			Defense:7|Stamina:10|Healing:24
	Healing and Spell Damage +12	4.8	ok			SpellPower:12
	Strength +8	21.12	ok			Strength:8
#G	Neck/Ring
	Healing +12		ok			Healing:12
	+6 Strength	15.84	ok			Strength:6
	All Stats +3	12.42	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+5 Strength	13.2	ok			Strength:5
	+6 Stamina		ok			Stamina:6
	Spell Damage +5	2.0	ok			SpellPower:5
#G	Shoulders
	+33 Healing Spells		ok			Healing:33
	+5 Fire Resistance		ok			
	+2% Haste	36.0	ok			Haste:2
#G	Cloak
	Agility +3	4.5	ok			Agility:3
	+5 All Resistances		ok			
#G	Chest
	+9 Damage and Healing Spells	3.6	ok			SpellPower:9
#G	Wrists
	Healing Spells +24		ok			Healing:24
	Spell Damage +12	4.8	ok			SpellPower:12
	Stamina +9		ok			Stamina:9
#G	Gloves
	+9 Damage and Healing Spells	3.6	ok			SpellPower:9
	Defense +5		ok			Defense:5
	Strength +7	18.48	ok			Strength:7
#G	Waist
	Healing +8		ok			Healing:8
	+6 Agility	9.0	ok			Agility:6
	+5 Defense		ok			
#G	Legs
	Defense +7/Stamina +10/Healing Spells +24		ok			Defense:7|Stamina:10|Healing:24
	+9 Damage and Healing Spells	3.6	ok			SpellPower:9
	Healing and Spell Damage +12	4.8	ok			SpellPower:12
	Strength +8	21.12	ok			Strength:8
#G	Boots
	+9 Damage and Healing Spells	3.6	ok			SpellPower:9
	+15 Stamina		ok			Stamina:15
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55		ok			Healing:55
	Crusader		ok			
#G	1H Weapon
	Healing Spells +55		ok			Healing:55
	Crusader		ok			
#G	Off-hand
	Stamina +7		ok			Stamina:7
	Blocking +2%		ok			
]] },
}, sets = [[
#X	c_avenger_s_battlegear	Avenger's Battlegear	AQ40		3,5	5		aq40
#I	21389		Chest	
#I	21388		Feet	
#I	21390		Legs	
#I	21391		Shoulder	
#X	c_battlegear_of_eternal_justice	Battlegear of Eternal Justice	AQ20		2,3	3		aq20
#I	21397		Back	
#I	21396		Finger	
#X	c_battlegear_of_heroism	Battlegear of Heroism	Dungeon		2,4,6,8	8	T	dungeon
#I	21996		Wrist	
#I	21997		Chest	
#I	21998		Hands	
#I	21999		Head	
#I	22000		Legs	
#I	22001		Shoulder	
#X	c_battlegear_of_undead_slaying	Battlegear of Undead Slaying	Not out		3	3		soon
#I	23090		Wrist	
#I	23087		Chest	
#X	c_battlegear_of_valor	Battlegear of Valor	Dungeon		2,4,6,8	8	T	dungeon
#I	16734		Feet	
#I	16730		Chest	
#I	16737		Hands	
#I	16731		Head	
#I	16732		Legs	
#I	16733		Shoulder	
#X	c_bloody_gladiator_s_battlegear	Bloody Gladiator's Battlegear	PvP		2,4,6,8	8	T	pvp
#I	60365		Head	
#I	60364		Shoulder	
#I	60363		Chest	
#I	60362		Wrist	
#I	60361		Feet	
#I	60360		Legs	
#X	c_deathbone_guardian	Deathbone Guardian	Dungeon		2,3,4,5	5	T	dungeon
#I	14624		Chest	
#I	14622		Hands	
#I	14623		Legs	
#X	c_dreadslayer_s_rampage	Dreadslayer's Rampage	Kara 40		2	2		kara40
#I	55113		Head	
#X	c_dreamsteel_armor	Dreamsteel Armor	Crafted		2,4	4	T	crafted
#I	61364		Shoulder	
#I	61365		Legs	
#I	61366		Wrist	
#I	61367		Feet	
#X	c_freethinker_s_armor	Freethinker's Armor	ZG		2,3,5	5	T	zg
#I	19952		Trinket	
#I	19827		Wrist	
#I	19826		Waist	
#I	19825		Chest	
#X	c_judgement_armor	Judgement Armor	T2		3,5,8	8	T	bwl
#I	16958		Chest	
#I	16955		Head	
#I	16956		Hands	
#I	16954		Legs	
#I	16957		Feet	
#I	16953		Shoulder	
#X	c_judgement_battlegear	Judgement Battlegear	T2		3,5,8	8	T	bwl
#I	47026		Chest	
#I	47027		Wrist	
#I	47028		Hands	
#I	47029		Waist	
#I	47030		Legs	
#I	47031		Feet	
#X	c_judgement_battleplate	Judgement Battleplate	T2		3,5,8	8	T	bwl
#I	47018		Chest	
#I	47019		Wrist	
#I	47020		Hands	
#I	47021		Waist	
#I	47022		Legs	
#I	47023		Feet	
#X	c_lawbringer_armor	Lawbringer Armor	T1		3,5,8	8	T	mc
#I	16858		Waist	
#I	16859		Feet	
#I	16860		Hands	
#X	c_lawbringer_battlegear	Lawbringer Battlegear	T1		3,5,8	8	T	mc
#I	47009		Shoulder	
#I	47010		Chest	
#I	47011		Wrist	
#I	47012		Hands	
#I	47013		Waist	
#I	47014		Legs	
#I	47015		Feet	
#X	c_lawbringer_battleplate	Lawbringer Battleplate	T1		3,5,8	8	T	mc
#I	47001		Shoulder	
#I	47002		Chest	
#I	47003		Wrist	
#I	47004		Hands	
#I	47005		Waist	
#I	47006		Legs	
#I	47007		Feet	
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
#X	c_medivh_s_clarity	Medivh's Clarity	Kara 40		2	2		kara40
#I	61251		Finger	
#X	c_overlord_s_resolution	Overlord's Resolution	ZG		2	2	T	zg
#I	19912		Finger	
#X	c_possessions_of_the_lost	Possessions of the Lost	Dungeon		3	4	T	dungeon
#I	60790		Neck	
#I	60809		Trinket	
#I	60798		Finger	
#X	c_prayer_of_the_primal	Prayer of the Primal	ZG		2	2	T	zg
#I	19920		Finger	
#X	c_redemption_armor	Redemption Armor	T3		2,4,6,8	9		naxx
#I	22430		Feet	
#I	22431		Waist	
#I	22426		Hands	
#I	22428		Head	
#I	22427		Legs	
#I	22429		Shoulder	
#I	22425		Chest	
#I	23066		Finger	
#X	c_redemption_of_the_prophecy	Redemption of the Prophecy	AQ40		2,3	3		aq40
#I	21704		Feet	
#I	21889		Hands	
#X	c_rune_etched_armor	Rune-Etched Armor	Crafted		3,6	6	T	crafted
#I	60287		Hands	
#I	60288		Feet	
#I	60289		Legs	
#I	60290		Chest	
#I	60291		Head	
#I	60292		Shoulder	
#X	c_shard_of_the_gods	Shard of the Gods	T1		2	2	T	mc
#I	17082		Trinket	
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
#X	c_the_highlander_s_resolution	The Highlander's Resolution	PvP		2,3	3	T	pvp
#I	20048		Feet	
#I	20057		Shoulder	
#X	c_the_highlander_s_resolve	The Highlander's Resolve	PvP		2,3	3	T	pvp
#I	20049		Feet	
#I	20058		Shoulder	
#X	c_zanzil_s_concentration	Zanzil's Concentration	ZG		2	2	T	zg
#I	19905		Finger	
]], src = [[
1168	Rare spawn	World drop
1443	Rare spawn	World drop
2243	Rare spawn	World drop
2244	Rare spawn	World drop
2246	Rare spawn	World drop
2801	Rare spawn	World drop
3475	Rare spawn	World drop
4696	Rare spawn	World drop
10829	Sunken Temple	Sunken Temple
10835	Sunken Temple	Sunken Temple
10837	Sunken Temple	Sunken Temple
11604	Crafted	Crafted
11669	Blackrock Depths	Blackrock Depths
11677	Blackrock Depths	Blackrock Depths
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
11812	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11816	Blackrock Depths	Blackrock Depths
11819	Blackrock Depths	Blackrock Depths
11832	Blackrock Depths	Blackrock Depths
11921	Blackrock Depths	Blackrock Depths
11923	Blackrock Depths	Blackrock Depths
11927	Blackrock Depths	Blackrock Depths
11928	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11931	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
11935	Blackrock Depths	Blackrock Depths
12059	Quest	Quest
12103	Stratholme	Stratholme
12543	Quest	Quest
12544	Quest	Quest
12545	Quest	Quest
12548	Quest	Quest
12551	Blackrock Depths	Blackrock Depths
12552	Blackrock Depths	Blackrock Depths
12555	Blackrock Depths	Blackrock Depths
12557	Blackrock Depths	Blackrock Depths
12602	UBRS	Upper Blackrock Spire
12608	LBRS	Lower Blackrock Spire
12618	Crafted	Crafted
12619	Crafted	Crafted
12620	Crafted	Crafted
12625	Crafted	Crafted
12628	Crafted	Crafted
12631	Crafted	Crafted
12633	Crafted	Crafted
12637	LBRS	Lower Blackrock Spire
12639	Crafted	Crafted
12774	Crafted	Crafted
12776	Crafted	Crafted
12782	Crafted	Crafted
12784	Crafted	Crafted
12796	Crafted	Crafted
12905	UBRS	Upper Blackrock Spire
12929	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12935	UBRS	Upper Blackrock Spire
12936	UBRS	Upper Blackrock Spire
12940	UBRS	Upper Blackrock Spire
12952	UBRS	Upper Blackrock Spire
12967	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13001	Rare spawn	World drop
13002	Rare spawn	World drop
13003	Rare spawn	World drop
13006	Rare spawn	World drop
13015	Rare spawn	World drop
13028	Rare spawn	World drop
13036	Rare spawn	World drop
13047	Rare spawn	World drop
13056	Rare spawn	World drop
13070	Rare spawn	World drop
13072	Rare spawn	World drop
13075	Rare spawn	World drop
13077	Rare spawn	World drop
13083	Rare spawn	World drop
13091	Rare spawn	World drop
13096	Rare spawn	World drop
13098	UBRS	Upper Blackrock Spire
13122	Rare spawn	World drop
13141	UBRS	Upper Blackrock Spire
13142	UBRS	Upper Blackrock Spire
13162	LBRS	Lower Blackrock Spire
13163	LBRS	Lower Blackrock Spire
13166	LBRS	Lower Blackrock Spire
13167	LBRS	Lower Blackrock Spire
13168	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13178	LBRS	Lower Blackrock Spire
13182	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13204	LBRS	Lower Blackrock Spire
13205	LBRS	Lower Blackrock Spire
13212	LBRS	Lower Blackrock Spire
13243	Quest	Quest
13259	LBRS	Lower Blackrock Spire
13261	LBRS	Lower Blackrock Spire
13283	LBRS	Lower Blackrock Spire
13340	Stratholme	Stratholme
13345	Stratholme	Stratholme
13353	Stratholme	Stratholme
13373	Stratholme	Stratholme
13375	Stratholme	Stratholme
13376	Stratholme	Stratholme
13381	Stratholme	Stratholme
13384	Stratholme	Stratholme
13385	Stratholme	Stratholme
13386	Stratholme	Stratholme
13392	Stratholme	Stratholme
13394	Stratholme	Stratholme
13397	Stratholme	Stratholme
13400	Stratholme	Stratholme
13405	Stratholme	Stratholme
13498	UBRS	Upper Blackrock Spire
13502	UBRS	Upper Blackrock Spire
13529	Stratholme	Stratholme
13951	Scholomance	Scholomance
13955	Scholomance	Scholomance
13960	Scholomance	Scholomance
13965	Quest	Quest
13966	Quest	Quest
13968	Quest	Quest
14002	Quest	Quest
14134	Crafted	Crafted
14525	Scholomance	Scholomance
14528	Scholomance	Scholomance
14537	Scholomance	Scholomance
14552	Rare spawn	World drop
14554	Rare spawn	World drop
14558	Rare spawn	World drop
14620	Scholomance	Scholomance
14621	Scholomance	Scholomance
14622	Scholomance	Scholomance
14623	Scholomance	Scholomance
14624	Scholomance	Scholomance
15138	Ony	Crafted
15805	Quest	Quest
15806	Quest	Quest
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
16853	MC	Molten Core
16854	MC	Molten Core
16855	MC	Molten Core
16856	MC	Molten Core
16857	MC	Molten Core
16858	MC	Molten Core
16859	MC	Molten Core
16860	MC	Molten Core
16951	BWL	Blackwing Lair
16952	BWL	Blackwing Lair
16953	BWL	Blackwing Lair
16954	MC	Molten Core
16955	Ony	Onyxia's Lair
16956	BWL	Blackwing Lair
16957	BWL	Blackwing Lair
16958	BWL	Blackwing Lair
17013	Crafted	Crafted
17014	Crafted	Crafted
17015	Crafted	Crafted
17016	Crafted	Crafted
17044	Quest	Quest
17045	Quest	Quest
17061	Stratholme	Stratholme
17063	MC	Molten Core
17064	Ony	Onyxia's Lair
17065	MC	Molten Core
17066	MC	Molten Core
17067	Ony	Onyxia's Lair
17073	MC	Molten Core
17076	MC	Molten Core
17078	Ony	Onyxia's Lair
17082	MC	Molten Core
17102	MC	Molten Core
17103	MC	Molten Core
17104	MC	Molten Core
17105	MC	Molten Core
17106	MC	Molten Core
17107	MC	Molten Core
17109	MC	Molten Core
17110	MC	Molten Core
17111	Lord Kazzak	World boss
17782	MC	Molten Core
17902	Stormpike Guard	Reputation
17903	Stormpike Guard	Reputation
17904	Stormpike Guard	Reputation
17907	Stormpike Guard	Reputation
17908	Stormpike Guard	Reputation
17909	Stormpike Guard	Reputation
18022	Quest	Quest
18044	Blackrock Depths	Blackrock Depths
18048	UBRS	Upper Blackrock Spire
18103	UBRS	Upper Blackrock Spire
18168	MC	Crafted
18204	Lord Kazzak	World boss
18205	Ony	Onyxia's Lair
18208	Azuregos	World boss
18289	Dire Maul (East)	Dire Maul (East)
18310	Dire Maul (East)	Dire Maul (East)
18312	Dire Maul (East)	Dire Maul (East)
18313	Dire Maul (East)	Dire Maul (East)
18314	Dire Maul (East)	Dire Maul (East)
18315	Dire Maul (East)	Dire Maul (East)
18317	Dire Maul (East)	Dire Maul (East)
18321	Dire Maul (East)	Dire Maul (East)
18324	Dire Maul (East)	Dire Maul (East)
18326	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18340	Dire Maul (West)	Dire Maul (West)
18348	Ony	Quest
18370	Dire Maul (West)	Dire Maul (West)
18371	Dire Maul (West)	Dire Maul (West)
18376	Dire Maul (West)	Dire Maul (West)
18380	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18382	Dire Maul (West)	Dire Maul (West)
18383	Dire Maul (West)	Dire Maul (West)
18384	Dire Maul (West)	Dire Maul (West)
18389	Dire Maul (West)	Dire Maul (West)
18395	Dire Maul (West)	Dire Maul (West)
18396	Dire Maul (West)	Dire Maul (West)
18397	Dire Maul (West)	Dire Maul (West)
18398	Hydraxian Waterlords	Reputation
18399	Hydraxian Waterlords	Reputation
18403	Ony	Quest
18404	Ony	Quest
18406	Ony	Quest
18413	Crafted	Crafted
18420	Quest	Quest
18484	Dire Maul (North)	Dire Maul (North)
18485	Dire Maul (North)	Dire Maul (North)
18493	Dire Maul (North)	Dire Maul (North)
18495	Dire Maul (North)	Dire Maul (North)
18496	Dire Maul (North)	Dire Maul (North)
18498	Dire Maul (North)	Dire Maul (North)
18499	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18502	Dire Maul (North)	Dire Maul (North)
18503	Dire Maul (North)	Dire Maul (North)
18509	Crafted	Crafted
18510	Crafted	Crafted
18511	Crafted	Crafted
18520	Dire Maul (North)	Dire Maul (North)
18521	Dire Maul (North)	Dire Maul (North)
18522	Dire Maul (North)	Dire Maul (North)
18523	Dire Maul (North)	Dire Maul (North)
18529	Dire Maul (North)	Dire Maul (North)
18531	Dire Maul (North)	Dire Maul (North)
18533	Dire Maul (North)	Dire Maul (North)
18536	Quest	Quest
18537	Dire Maul (North)	Dire Maul (North)
18538	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	World boss
18542	Azuregos	World boss
18543	Lord Kazzak	World boss
18547	Azuregos	World boss
18671	Elemental Invasion	Event
18673	Elemental Invasion	Event
18678	Elemental Invasion	Event
18683	Scholomance	Scholomance
18684	Scholomance	Scholomance
18689	Scholomance	Scholomance
18690	Scholomance	Scholomance
18691	Scholomance	Scholomance
18692	Scholomance	Scholomance
18695	Scholomance	Scholomance
18696	Scholomance	Scholomance
18701	Karazhan Crypt	Karazhan Crypt
18702	Karazhan Crypt	Karazhan Crypt
18717	Stratholme	Stratholme
18718	Stratholme	Stratholme
18722	Stratholme	Stratholme
18723	Stratholme	Stratholme
18725	Stratholme	Stratholme
18734	Stratholme	Stratholme
18737	Stratholme	Stratholme
18739	Stratholme	Stratholme
18741	Stratholme	Stratholme
18743	Stratholme	Stratholme
18754	Dire Maul (West)	Dire Maul (West)
18756	Dire Maul (West)	Dire Maul (West)
18759	Scholomance	Scholomance
18803	MC	Molten Core
18806	MC	Molten Core
18811	MC	Molten Core
18813	Ony	Onyxia's Lair
18814	MC	Molten Core
18821	MC	Molten Core
18822	MC	Molten Core
18824	MC	Molten Core
18832	MC	Molten Core
18861	MC	Molten Core
18879	MC	Molten Core
19024	Gurubashi Arena	Event
19051	Crafted	Crafted
19057	Crafted	Crafted
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19085	Stormpike Guard	Reputation
19086	Stormpike Guard	Reputation
19087	Stormpike Guard	Reputation
19091	Stormpike Guard	Reputation
19095	Stormpike Guard	Reputation
19096	Stormpike Guard	Reputation
19097	Stormpike Guard	Reputation
19098	Stormpike Guard	Reputation
19103	Stormpike Guard	Reputation
19104	Stormpike Guard	Reputation
19137	MC	Molten Core
19138	MC	Molten Core
19140	MC	Molten Core
19142	MC	Molten Core
19147	MC	Molten Core
19148	Crafted	Crafted
19164	Crafted	Crafted
19167	Crafted	Crafted
19168	Crafted	Crafted
19170	Crafted	Crafted
19308	Stormpike Guard	Reputation
19310	Stormpike Guard	Reputation
19312	Stormpike Guard	Reputation
19315	Stormpike Guard	Reputation
19321	Stormpike Guard	Reputation
19323	Stormpike Guard	Reputation
19325	Stormpike Guard	Reputation
19334	BWL	Blackwing Lair
19335	BWL	Blackwing Lair
19348	BWL	Blackwing Lair
19349	BWL	Blackwing Lair
19351	BWL	Blackwing Lair
19352	BWL	Blackwing Lair
19353	BWL	Blackwing Lair
19354	BWL	Blackwing Lair
19357	BWL	Blackwing Lair
19358	BWL	Blackwing Lair
19360	BWL	Blackwing Lair
19362	BWL	Blackwing Lair
19363	BWL	Blackwing Lair
19364	BWL	Blackwing Lair
19366	BWL	Quest
19371	BWL	Blackwing Lair
19372	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19378	BWL	Blackwing Lair
19379	BWL	Blackwing Lair
19382	BWL	Blackwing Lair
19383	BWL	Quest
19384	BWL	Quest
19386	BWL	Blackwing Lair
19387	BWL	Blackwing Lair
19392	BWL	Blackwing Lair
19394	BWL	Blackwing Lair
19395	BWL	Blackwing Lair
19397	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19402	BWL	Blackwing Lair
19403	BWL	Blackwing Lair
19406	BWL	Blackwing Lair
19426	Darkmoon Faire	Reputation
19430	BWL	Blackwing Lair
19431	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19434	BWL	Blackwing Lair
19436	BWL	Blackwing Lair
19491	Darkmoon Faire	Reputation
19510	Honor	PvP
19514	Honor	PvP
19518	Honor	PvP
19522	Honor	PvP
19526	Honor	PvP
19530	Honor	PvP
19534	Honor	PvP
19538	Honor	PvP
19550	Honor	PvP
19554	Honor	PvP
19578	Honor	PvP
19580	Honor	PvP
19693	Crafted	Crafted
19694	Crafted	Crafted
19695	Crafted	Crafted
19825	ZG	Zul'Gurub
19826	ZG	Zul'Gurub
19827	ZG	Zul'Gurub
19854	ZG	Zul'Gurub
19855	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
19862	ZG	Zul'Gurub
19863	ZG	Zul'Gurub
19864	ZG	Zul'Gurub
19865	ZG	Zul'Gurub
19867	ZG	Zul'Gurub
19870	ZG	Zul'Gurub
19871	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19876	ZG	Zul'Gurub
19878	ZG	Zul'Gurub
19885	ZG	Zul'Gurub
19888	ZG	Zul'Gurub
19890	ZG	Zul'Gurub
19891	ZG	Zul'Gurub
19893	ZG	Zul'Gurub
19894	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19900	ZG	Zul'Gurub
19901	ZG	Zul'Gurub
19905	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19908	ZG	Zul'Gurub
19912	ZG	Zul'Gurub
19913	ZG	Zul'Gurub
19915	ZG	Zul'Gurub
19920	ZG	Zul'Gurub
19921	ZG	Zul'Gurub
19922	ZG	Zul'Gurub
19923	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19946	ZG	Zul'Gurub
19950	ZG	Quest
19964	ZG	Zul'Gurub
19968	ZG	Zul'Gurub
20039	Crafted	Crafted
20041	Honor	PvP
20042	Honor	PvP
20048	Honor	PvP
20049	Honor	PvP
20057	Honor	PvP
20058	Honor	PvP
20068	Honor	PvP
20071	Honor	PvP
20072	Honor	PvP
20073	Honor	PvP
20218	Quest	Quest
20219	Quest	Quest
20263	ZG	Zul'Gurub
20264	ZG	Zul'Gurub
20265	ZG	Zul'Gurub
20266	ZG	Zul'Gurub
20549	Crafted	Crafted
20550	Crafted	Crafted
20551	Crafted	Crafted
20660	Abyssal Council	Event
20666	Abyssal Council	Event
20669	Abyssal Council	Event
20671	Abyssal Council	Event
20675	Abyssal Council	Event
20682	Abyssal Council	Event
20683	Abyssal Council	Event
20685	Abyssal Council	Event
20687	Abyssal Council	Event
20688	Abyssal Council	Event
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20696	Rare spawn	World drop
20697	Rare spawn	World drop
20698	Rare spawn	World drop
20721	Rare spawn	World drop
21179	Cenarion Circle	Reputation
21182	Cenarion Circle	Reputation
21184	Cenarion Circle	Reputation
21185	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21188	Cenarion Circle	Reputation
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
22253	UBRS	Upper Blackrock Spire
22255	Blackrock Depths	Blackrock Depths
22257	Blackrock Depths	Blackrock Depths
22269	UBRS	Upper Blackrock Spire
22270	Blackrock Depths	Blackrock Depths
22314	Dire Maul (East)	Dire Maul (East)
22315	Dire Maul (East)	Dire Maul (East)
22319	LBRS	Lower Blackrock Spire
22322	LBRS	Lower Blackrock Spire
22326	Scholomance	Scholomance
22327	Stratholme	Stratholme
22328	Stratholme	Stratholme
22329	Stratholme	Stratholme
22330	Blackrock Depths	Blackrock Depths
22331	Scholomance	Scholomance
22332	Scholomance	Scholomance
22333	Scholomance	Scholomance
22334	Stratholme	Stratholme
22336	UBRS	Upper Blackrock Spire
22337	UBRS	Upper Blackrock Spire
22339	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22383	Crafted	Crafted
22384	Crafted	Crafted
22400	Blackrock Depths	Blackrock Depths
22401	Dire Maul (East)	Dire Maul (East)
22403	Stratholme	Stratholme
22411	Stratholme	Stratholme
22433	Scholomance	Scholomance
22651	Honor	PvP
22657	Argent Dawn	Reputation
22658	Crafted	Crafted
22659	Argent Dawn	Reputation
22660	Crafted	Crafted
22669	Crafted	Crafted
22670	Crafted	Crafted
22671	Crafted	Crafted
22672	Honor	PvP
22680	Argent Dawn	Reputation
22681	Argent Dawn	Reputation
22711	ZG	Zul'Gurub
22712	ZG	Zul'Gurub
22713	ZG	Zul'Gurub
22714	ZG	Zul'Gurub
22721	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22753	Honor	PvP
22762	Crafted	Crafted
22763	Crafted	Crafted
22764	Crafted	Crafted
23125	Stratholme	Stratholme
23127	Dire Maul (West)	Dire Maul (West)
23132	Scholomance	Scholomance
23139	Scholomance	Scholomance
23156	Scholomance	Scholomance
23201	Scholomance	Scholomance
23203	Rare spawn	World drop
33073	BWL	Blackwing Lair
33080	BWL	Blackwing Lair
33081	BWL	Blackwing Lair
33086	BWL	Blackwing Lair
33087	Ony	Onyxia's Lair
33123	Earthen Ring	Reputation
33125	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33135	Crafted	Crafted
33140	Draenei Exiles	Reputation
33143	Draenei Exiles	Reputation
33150	Ony	Onyxia's Lair
33155	Ony	Onyxia's Lair
33157	Ony	Onyxia's Lair
33235	Argent Dawn	Reputation
40003	Stormwind Vault	Stormwind Vault
40080	Quest	Quest
41062	Rare spawn	Rare spawn
47000	MC	Molten Core
47001	MC	Molten Core
47002	MC	Molten Core
47003	MC	Molten Core
47004	MC	Molten Core
47005	MC	Molten Core
47006	MC	Molten Core
47007	MC	Molten Core
47008	MC	Molten Core
47009	MC	Molten Core
47010	MC	Molten Core
47011	MC	Molten Core
47012	MC	Molten Core
47013	MC	Molten Core
47014	MC	Molten Core
47015	MC	Molten Core
47016	BWL	Blackwing Lair
47017	BWL	Blackwing Lair
47018	BWL	Blackwing Lair
47019	BWL	Blackwing Lair
47020	BWL	Blackwing Lair
47021	BWL	Blackwing Lair
47022	BWL	Blackwing Lair
47023	BWL	Blackwing Lair
47024	BWL	Blackwing Lair
47025	BWL	Blackwing Lair
47026	BWL	Blackwing Lair
47027	BWL	Blackwing Lair
47028	BWL	Blackwing Lair
47029	BWL	Blackwing Lair
47030	BWL	Blackwing Lair
47031	BWL	Blackwing Lair
50188	Karazhan Crypt	Karazhan Crypt
50189	Karazhan Crypt	Karazhan Crypt
50192	Karazhan Crypt	Karazhan Crypt
50428	The Black Morass	The Black Morass
50429	The Black Morass	The Black Morass
50430	The Black Morass	The Black Morass
51045	Hateforge Quarry	Hateforge Quarry
51048	Hateforge Quarry	Hateforge Quarry
55038	Wildhammer Clan	Reputation
55040	Wildhammer Clan	Reputation
55041	Wildhammer Clan	Reputation
55056	Crafted	Crafted
55058	Crafted	Crafted
55135	Quest	Quest
55244	Crafted	Crafted
55259	Crafted	Crafted
55263	Crafted	Crafted
55359	Crafted	Crafted
55360	Crafted	Crafted
55361	Crafted	Crafted
55362	Crafted	Crafted
55363	Crafted	Crafted
55364	Crafted	Crafted
55495	Cla'ckora	World boss
55496	Cla'ckora	World boss
55498	Cla'ckora	World boss
55500	Cla'ckora	World boss
55501	Cla'ckora	World boss
55503	Cla'ckora	World boss
55504	Cla'ckora	World boss
55530	Crafted	Crafted
55531	Crafted	Crafted
55532	Crafted	Crafted
55533	Crafted	Crafted
55534	Crafted	Crafted
56031	K10	Crafted
56032	MC	Crafted
56059	Crafted	Crafted
56062	BWL	Crafted
56063	Crafted	Crafted
56065	Crafted	Crafted
56066	Crafted	Crafted
56072	Crafted	Crafted
56093	Crafted	Crafted
56094	Crafted	Crafted
58208	MC	Molten Core
58209	MC	Molten Core
58210	MC	Molten Core
58213	MC	Molten Core
58215	MC	Molten Core
58216	Thorium Brotherhood	Reputation
58220	Thorium Brotherhood	Reputation
58221	Thorium Brotherhood	Reputation
58222	Thorium Brotherhood	Reputation
58224	Thorium Brotherhood	Reputation
58225	Argent Dawn	Reputation
58227	Argent Dawn	Reputation
58228	Argent Dawn	Reputation
58231	Argent Dawn	Reputation
58232	Argent Dawn	Reputation
58233	Argent Dawn	Reputation
58238	MC	Molten Core
58240	MC	Molten Core
58242	MC	Molten Core
58254	Shen'dralar	Reputation
58255	Shen'dralar	Reputation
58256	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60004	Honor	PvP
60005	Honor	PvP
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
60367	Honor	PvP
60368	Honor	PvP
60384	Rare spawn	Rare spawn
60387	Rare spawn	Rare spawn
60389	Rare spawn	Rare spawn
60412	Stormwind Vault	Stormwind Vault
60413	Stormwind Vault	Stormwind Vault
60415	Stormwind Vault	Stormwind Vault
60416	Stormwind Vault	Stormwind Vault
60417	Stormwind Vault	Stormwind Vault
60420	Stormwind Vault	Stormwind Vault
60426	Stormwind Vault	Stormwind Vault
60429	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60432	Stormwind Vault	Stormwind Vault
60433	Stormwind Vault	Stormwind Vault
60434	Stormwind Vault	Stormwind Vault
60435	Stormwind Vault	Stormwind Vault
60437	Rare spawn	Rare spawn
60459	Quest	Quest
60460	Quest	Quest
60461	Quest	Quest
60463	Quest	Quest
60464	Quest	Quest
60465	Quest	Quest
60497	Quest	Quest
60498	Quest	Quest
60499	Quest	Quest
60500	Stormwind Vault	Stormwind Vault
60501	Stormwind Vault	Stormwind Vault
60505	Stormwind Vault	Stormwind Vault
60536	Quest	Quest
60543	Hateforge Quarry	Hateforge Quarry
60547	Hateforge Quarry	Hateforge Quarry
60549	Hateforge Quarry	Hateforge Quarry
60551	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60562	Hateforge Quarry	Hateforge Quarry
60564	Hateforge Quarry	Hateforge Quarry
60565	Hateforge Quarry	Hateforge Quarry
60567	Hateforge Quarry	Hateforge Quarry
60569	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60622	Quest	Quest
60665	Quest	Quest
60695	Quest	Quest
60696	Quest	Quest
60725	Dalaran	Reputation
60726	Dalaran	Reputation
60730	Dalaran	Reputation
60735	Quest	Quest
60739	Quest	Quest
60790	Karazhan Crypt	Karazhan Crypt
60791	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60798	Karazhan Crypt	Karazhan Crypt
60799	Karazhan Crypt	Karazhan Crypt
60803	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60808	Karazhan Crypt	Karazhan Crypt
60809	Karazhan Crypt	Karazhan Crypt
60908	Crafted	Crafted
60996	Quest	Quest
60997	Quest	Quest
61003	Wardens of Time	Reputation
61004	Wardens of Time	Reputation
61006	Wardens of Time	Reputation
61007	Wardens of Time	Reputation
61009	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61014	The Black Morass	The Black Morass
61015	The Black Morass	The Black Morass
61016	The Black Morass	The Black Morass
61018	The Black Morass	The Black Morass
61025	The Black Morass	The Black Morass
61028	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61032	The Black Morass	The Black Morass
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
61185	K10	Crafted
61244	K10	Lower Karazhan Halls
61246	K10	Lower Karazhan Halls
61249	K10	Lower Karazhan Halls
61251	K10	Lower Karazhan Halls
61253	K10	Lower Karazhan Halls
61257	K10	Lower Karazhan Halls
61261	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61268	K10	Lower Karazhan Halls
61276	K10	Lower Karazhan Halls
61277	K10	Lower Karazhan Halls
61287	K10	Lower Karazhan Halls
61289	K10	Lower Karazhan Halls
61290	K10	Lower Karazhan Halls
61291	K10	Lower Karazhan Halls
61294	K10	Lower Karazhan Halls
61295	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61365	Crafted	Crafted
61366	Crafted	Crafted
61367	Crafted	Crafted
61443	K10	Lower Karazhan Halls
61450	K10	Lower Karazhan Halls
61451	K10	Lower Karazhan Halls
61452	K10	Lower Karazhan Halls
61453	K10	Lower Karazhan Halls
61531	Rare spawn	Rare spawn
61532	Rare spawn	Rare spawn
61533	Rare spawn	Rare spawn
61534	Rare spawn	Rare spawn
61544	Rare spawn	Rare spawn
61545	Rare spawn	Rare spawn
61564	The Black Morass	The Black Morass
61570	The Black Morass	The Black Morass
61588	Rare spawn	Rare spawn
61590	Stormwind Vault	Stormwind Vault
61591	Stormwind Vault	Stormwind Vault
61593	Stormwind Vault	Stormwind Vault
61595	Stormwind Vault	Stormwind Vault
61648	Crafted	Crafted
61649	Crafted	Crafted
61700	The Black Morass	The Black Morass
61703	Quest	Quest
61816	K10	Lower Karazhan Halls
70057	Karazhan Crypt	Karazhan Crypt
80506	Silvermoon Remnant	Reputation
80507	Silvermoon Remnant	Reputation
80508	Silvermoon Remnant	Reputation
80509	Silvermoon Remnant	Reputation
80510	Silvermoon Remnant	Reputation
80511	Silvermoon Remnant	Reputation
80530	Silvermoon Remnant	Reputation
80531	Silvermoon Remnant	Reputation
80532	Silvermoon Remnant	Reputation
80533	Silvermoon Remnant	Reputation
80534	Silvermoon Remnant	Reputation
80535	Silvermoon Remnant	Reputation
80536	Silvermoon Remnant	Reputation
80537	Silvermoon Remnant	Reputation
80538	Silvermoon Remnant	Reputation
80539	Silvermoon Remnant	Reputation
80540	Silvermoon Remnant	Reputation
80543	Silvermoon Remnant	Reputation
80547	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80630	Revantusk Trolls	Reputation
80631	Revantusk Trolls	Reputation
80632	Revantusk Trolls	Reputation
80633	Revantusk Trolls	Reputation
80634	Revantusk Trolls	Reputation
80635	Revantusk Trolls	Reputation
80636	Revantusk Trolls	Reputation
80637	Revantusk Trolls	Reputation
80638	Revantusk Trolls	Reputation
80639	Revantusk Trolls	Reputation
80640	Revantusk Trolls	Reputation
80643	Revantusk Trolls	Reputation
80759	LBRS	Lower Blackrock Spire
80760	LBRS	Lower Blackrock Spire
80851	Elemental Invasion	Event
80853	Elemental Invasion	Event
81018	Stratholme	Stratholme
81122	Stratholme	Stratholme
81123	Stratholme	Stratholme
81124	Stratholme	Stratholme
81125	Stratholme	Stratholme
81131	Stratholme	Stratholme
81260	MC	Molten Core
81262	MC	Molten Core
81263	MC	Molten Core
81362	Rare spawn	Rare spawn
81364	Rare spawn	Rare spawn
81367	Rare spawn	Rare spawn
81369	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81376	Rare spawn	Rare spawn
81379	Rare spawn	Rare spawn
82953	Quest	Quest
83259	Rare spawn	Rare spawn
83261	Rare spawn	Rare spawn
83262	Rare spawn	Rare spawn
83264	Rare spawn	Rare spawn
83268	Rare spawn	Rare spawn
83269	Rare spawn	Rare spawn
83274	Rare spawn	Rare spawn
83440	Karazhan Crypt	Karazhan Crypt
83441	Karazhan Crypt	Karazhan Crypt
83444	Karazhan Crypt	Karazhan Crypt
83449	Karazhan Crypt	Karazhan Crypt
83453	Karazhan Crypt	Karazhan Crypt
83456	Karazhan Crypt	Karazhan Crypt
83458	Karazhan Crypt	Karazhan Crypt
83459	Karazhan Crypt	Karazhan Crypt
83460	Karazhan Crypt	Karazhan Crypt
83461	Karazhan Crypt	Karazhan Crypt
83465	Karazhan Crypt	Karazhan Crypt
83466	Karazhan Crypt	Karazhan Crypt
83468	Karazhan Crypt	Karazhan Crypt
83563	Abyssal Council	Event
83564	Abyssal Council	Event
84600	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.PALADIN = { specs = { c1 = "c1", c2 = "c2", c3 = "c3" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c1 = "b" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c1 = "b" }, fx = { Intellect = 25 } },
          { n = "Gizzard Gum", id = 8424, ic = "INV_Misc_Food_30", tag = { c1 = "n", ["@c1"] = "n" }, fx = { Spirit = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "a" }, fx = { MP5 = 12 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c1 = "o" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c1 = "a" }, fx = { Intellect = 18, Spirit = 18 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c1 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c1 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c1 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c1 = "o" }, fx = { HP = 120 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", items = {
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = {  }, fx = { Healing = 24 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { c1 = "a" }, fx = { MP5 = 8 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Sweet Watermelon", id = 51718, ic = "inv_misc_food_111", tag = { c1 = "a" }, fx = { Intellect = 10 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "b" }, fx = { Intellect = 15 } },
          { n = "Kreeg's Stout Beatdown", id = 18284, ic = "INV_Drink_05", tag = { c1 = "o" }, fx = { Intellect = -5, Spirit = 25 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Mana Oil", id = 20748, ic = "INV_Potion_100", tag = { c1 = "a" }, fx = { Healing = 25, MP5 = 12 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c1 = "a" }, fx = { SpellCrit = 1, SpellPower = 36 } },
          { n = "Lesser Mana Oil", id = 20747, ic = "INV_Potion_99", tag = { c1 = "a" }, fx = { MP5 = 8 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c1 = "b" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c1 = "a" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c1 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c1 = "s" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, ic = "INV_Drink_16", tag = { c1 = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c1 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c1 = "u" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c1 = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c1 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c1 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c1 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c1 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c1 = "s" } },
        } },
      },
      c2 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c2 = "b" }, fx = { HP = 1200 } },
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c2 = "o" } },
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
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c2 = "a" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c2 = "b" }, fx = { Armor = 450 } },
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c2 = "a" } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c2 = "a" } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c2 = "a" } },
          { n = "Elixir of Greater Agility", id = 9187, ic = "INV_Potion_94", tag = { c2 = "a" } },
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
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = {  }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c2 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c2"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c2 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c2 = "b" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c2 = "b" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "n" }, fx = { Intellect = 15 } },
          { n = "Lung Juice Cocktail", id = 8411, ic = "INV_Drink_20", tag = { c2 = "a" } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c2 = "b" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c2 = "s" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c2 = "u" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c2 = "u" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c2 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c2 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c2 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c2 = "b" }, fx = { Crit = 2 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c2 = "a" } },
          { n = "Wizard Oil", tag = { c2 = "a" } },
          { n = "Immolation Oil", tag = { c2 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c2 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c2 = "s" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c2 = "s" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c2 = "n", ["@c2"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c2 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c2 = "a" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c2 = "a" } },
        } },
        { id = "extra", rule = "cShared", items = {
          { n = "Night Dragon's Breath", id = 11952, ic = "INV_Misc_Food_45", tag = { c2 = "s" } },
          { n = "Whipper Root Tuber", id = 11951, ic = "INV_Misc_Food_55", tag = { c2 = "s" } },
          { n = "Explosion Crystal", tag = { c2 = "a" } },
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
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c3 = "b" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c3 = "n" }, fx = { Armor = 450 } },
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c3 = "a" } },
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
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = { ["@c3"] = "n" }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c3 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c3"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c3 = "n" } },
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
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c3 = "b" }, fx = { Crit = 2 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c3 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c3 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c3 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c3 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c3 = "n" } },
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
} }
