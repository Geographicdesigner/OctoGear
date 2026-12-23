-- OctoGear class data: Shaman. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1797551662-7a97. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.SHAMAN = { version = "1797551662-7a97", specs = {
  { key = "c1", name = "Elemental", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Nature"] = 1, ["Fire"] = 1, ["Intellect"] = 0.155, ["SpellHit"] = 11.8, ["SpellCrit"] = 9.2, ["Haste"] = 11.3 }, wsrc = "Measured from the game: Zool's Zandalarian Hero Charm windows in Geo's combat log (16 Nov-12 Dec, 43 windows) give damage per 1 spell power with his talents and boss debuffs: Lightning Bolt 1.00, Chain Lightning 0.91, Earth Shock 0.39 (about 12% uncertain). From his 2,900 hits: crit 25%, crits 2.02x, 3.8% resisted, these 3 spells 83% of his spell damage. Crit 9.2, hit 11.8, haste 11.3 (casting nonstop); Intellect = crit only (59.2 per 1%), mana not measured; Earthquake assumed to scale like his other spells; raid-buffed player, solo base assumed (estimated, 15 Dec)", sheet = [[
#S	Head	1
47128		52.2	ok		mc										
16947		45.77	ok		ony										
83443		42.82	ok		dungeon										
60357		42.58	pvp		pvp	p									
22097		35.68	ok		dungeon										
55054		30.06	ok		rep										
18546		19.88	ok		world										
16842		15.57	ok		mc										
61053		12.86	ok		dungeon										
18870		4.65	ok		mc										
10833		4.18	ok		dungeon										
16667		3.57	ok		dungeon										
47144		3.41	ok		bwl										
55526		2.48	ok		crafted										
19875		2.17	ok		zg										
47136		2.02	ok		bwl										
22013		1.86	ok		dungeon										
47120		1.71	ok		mc										
82952		1.55	ok		dungeon										
16677		1.55	ok		dungeon										
18817		1.4	ok		mc										
#R
#S	Neck	1
18814		35.09	ok		mc										
17109		28.85	ok		mc										
19876		25.12	ok		zg										
61270		24.0	ok		kara10										
56072		22.6	ok		crafted										
22403		22.04	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.71	ok		rep										
55496		21.55	ok		world										
60996		20.5	ok		dungeon										
80853		19.0	ok		rep										
18289		17.93	ok		dungeon										
51045		17.4	ok		dungeon										
61703		17.24	ok		dungeon										
1443		13.79	ok		rare										
12103		13.2	ok		dungeon										
60735		12.09	ok		dungeon										
58221		11.37	ok		rep										
60997		11.3	ok		dungeon										
60412		11.06	ok		dungeon										
18317		10.29	ok		dungeon										
81374		10.02	ok		rare										
61012		9.24	ok		rep										
19371		2.79	ok		bwl										
14558		2.17	ok		rare										
13141		2.17	ok		dungeon										
60463		1.86	ok		dungeon										
19885		1.71	ok		zg										
61015		1.55	ok		dungeon										
61029		1.55	ok		dungeon										
18397		1.55	ok		dungeon										
19096		1.55	ok	H	rep										
19098		1.55	ok	A	rep										
22327		1.4	ok		dungeon										
60497		1.24	ok		dungeon										
83274		1.24	ok		rare										
18691		1.09	ok		dungeon										
20685		0.93	ok		rep										
13960		0.78	ok		dungeon										
18678		0.78	ok		rep										
33143		0.78	ok		rep										
19856		0.0	ok		zg										
#R
#S	Shoulders	1
18829		41.86	ok		mc										
16945		35.3	ok		bwl										
60356		32.26	pvp		pvp	p									
47129		32.13	ok		mc										
16988		29.2	ok		dungeon										
20203		22.64	ok	H	pvp										
61708		21.17	ok		dungeon										
22101		20.02	ok		dungeon										
18494		19.55	ok		dungeon										
15049		18.63	ok		crafted										
11842		17.17	ok		dungeon										
16844		13.79	ok		mc										
60727		11.0	ok		rep										
47145		3.41	ok		bwl										
20158		2.79	ok	H	pvp										
19373		2.33	ok		bwl										
16669		2.33	ok		dungeon										
11722		2.33	ok		dungeon										
13133		2.17	ok		rare										
47137		1.71	ok		bwl										
22016		1.55	ok		dungeon										
47121		1.4	ok		mc										
81264		1.4	ok		mc										
14548		1.4	ok		dungeon										
18686		1.4	ok		dungeon										
16679		1.09	ok		dungeon										
#R
#S	Cloak	1
19857		36.35	ok		zg										
19378		36.17	ok		bwl										
18811		30.7	ok		mc										
61753		25.66	ok		dungeon										
58208		25.2	ok		mc										
22711		23.93	ok		zg										
55056		22.8	ok		rep										
17078		22.64	ok		ony										
58224		22.2	ok		rep										
18509		21.0	ok		dungeon										
13007		21.0	ok		rare										
20697		20.62	ok		rare										
51048		19.62	ok		dungeon										
50430		17.55	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
61544		14.78	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
22330		13.51	ok		dungeon										
80506		13.4	ok		rep										
80606		13.4	ok		rep										
20691		12.39	ok		rep										
83456		10.75	ok		dungeon										
18496		10.75	ok		dungeon										
20218		10.44	ok		dungeon										
60549		9.2	ok		dungeon										
13376		2.48	ok		dungeon										
19430		2.02	ok		bwl										
18208		2.02	ok		world										
12968		1.86	ok		dungeon										
33129		1.71	ok		rep										
60500		1.71	ok		dungeon										
18389		1.71	ok		dungeon										
18510		1.55	ok		dungeon										
81373		1.24	ok		rare										
18743		1.09	ok		dungeon										
19870		0.93	ok		zg										
81122		0.93	ok		dungeon										
17061		0.78	ok		dungeon										
#R
#S	Chest	1
16950		50.68	ok		bwl										
47130		47.45	ok		mc										
19828		45.53	ok		zg										
60355		39.03	pvp		pvp	p									
65039		38.2	ok		dungeon										
22102		37.53	ok		dungeon										
20479		34.25	ok		rep										
16841		25.39	ok		mc										
83462		24.62	ok		dungeon										
15048		24.26	ok		crafted										
47138		13.47	ok		bwl										
47146		3.88	ok		bwl										
16666		3.1	ok		dungeon										
13123		3.1	ok		rare										
19904		2.33	ok		zg										
14611		2.33	ok		dungeon										
20380		2.17	ok		rep										
13090		2.17	ok		dungeon										
80622		2.02	ok		rep										
16674		2.02	ok		dungeon										
14536		2.02	ok		dungeon										
22060		2.02	ok		dungeon										
47122		1.86	ok		mc										
18530		1.24	ok		dungeon										
#R
#S	Wrists	1
47131		27.32	ok		mc										
16943		18.79	ok		bwl										
84604		18.77	ok		rep										
60354		17.79	pvp		pvp	p									
81368		14.86	ok		rare										
19830		14.71	ok		zg										
22095		14.4	ok		dungeon										
20481		12.55	ok		rep										
61528		11.3	ok		rare										
16840		8.64	ok		mc										
47147		2.02	ok		bwl										
13179		1.71	ok		dungeon										
47139		1.55	ok		bwl										
60388		1.55	ok		rare										
16671		1.55	ok		dungeon										
19582		1.4	pvp		pvp	p									
47123		1.24	ok		mc										
13969		1.09	ok		dungeon										
22011		1.09	ok		dungeon										
13135		1.09	ok		rare										
18812		0.93	ok		mc										
19583		0.93	pvp		pvp	p									
20684		0.0	ok		rep										
#R
#S	Gloves	1
47132		41.43	ok		mc										
16948		36.29	ok		bwl										
22099		25.37	ok		dungeon										
61050		22.86	ok		dungeon										
20257		22.22	ok		zg										
12632		22.09	ok		crafted										
60351		20.33	pvp		pvp	p									
16839		20.22	ok		mc										
13344		17.7	ok		dungeon										
20480		17.17	ok		rep										
47140		12.85	ok		bwl										
47148		12.3	ok		bwl										
13244		2.33	ok		dungeon										
50191		1.86	ok		dungeon										
11730		1.86	ok		dungeon										
11814		1.71	ok		dungeon										
14615		1.55	ok		dungeon										
22015		1.55	ok		dungeon										
16672		1.55	ok		dungeon										
22343		1.4	ok		dungeon										
16676		1.4	ok		dungeon										
61013		1.24	ok		rep										
47124		1.24	ok		mc										
80625		1.24	ok		rep										
18527		1.24	ok		dungeon										
#R
#S	Waist	1
16944		34.99	ok		bwl										
19393		33.78	ok		bwl										
60350		33.26	pvp		pvp	p									
47133		32.16	ok		mc										
18676		30.09	ok		rep										
22098		28.51	ok		dungeon										
20195		28.13	ok	H	pvp										
16989		27.2	ok		dungeon										
18721		23.93	ok		dungeon										
61758		22.6	ok		dungeon										
19829		15.26	ok		zg										
16838		14.26	ok		mc										
19380		13.47	ok		bwl										
61041		12.4	ok		dungeon										
22242		12.24	ok		dungeon										
47149		11.99	ok		bwl										
11783		3.1	ok		dungeon										
55499		2.64	ok		world										
13950		2.64	ok		dungeon										
16673		2.64	ok		dungeon										
19088		1.86	ok	H	rep										
19092		1.86	ok	A	rep										
47141		1.55	ok		bwl										
80624		1.55	ok		rep										
18104		1.55	ok		dungeon										
22010		1.55	ok		dungeon										
47125		1.4	ok		mc										
14614		1.4	ok		dungeon										
18393		1.4	ok		dungeon										
16680		1.4	ok		dungeon										
22207		0.93	ok		dungeon										
#R
#S	Legs	1
19401		51.77	ok		bwl										
47134		51.7	ok		mc										
22676		46.37	pvp	H	pvp	p									
16946		45.37	ok		mc										
65006		43.08	ok		world										
22100		38.59	ok		dungeon										
60352		36.19	pvp		pvp	p									
83470		30.33	ok		dungeon										
20295		25.1	ok		crafted										
18378		20.48	ok		dungeon										
20260		18.33	ok		zg										
16843		14.95	ok		mc										
47150		12.45	ok		bwl										
58243		4.03	ok		mc										
55529		3.1	ok		crafted										
14522		3.1	ok		dungeon										
47126		2.79	ok		mc										
47142		2.64	ok		bwl										
19433		2.33	ok		bwl										
14612		2.33	ok		dungeon										
16668		2.33	ok		dungeon										
18524		2.02	ok		dungeon										
22017		1.86	ok		dungeon										
19887		1.71	ok		zg										
61054		1.71	ok		dungeon										
80626		1.71	ok		rep										
22690		1.55	ok		rep										
13383		1.55	ok		dungeon										
#R
#S	Boots	1
16949		39.13	ok		bwl										
47135		32.13	ok		mc										
60353		29.41	pvp		pvp	p									
22096		28.82	ok		dungeon										
20199		18.62	ok	H	pvp										
65015		18.48	ok		crafted										
58252		18.0	ok		rep										
20262		14.33	ok		zg										
47151		13.94	ok		bwl										
47143		13.32	ok		bwl										
16837		12.55	ok		mc										
33131		9.2	ok		rep										
47127		2.48	ok		mc										
83455		2.33	ok		dungeon										
18318		2.17	ok		dungeon										
19144		1.71	ok		mc										
13402		1.71	ok		dungeon										
20154		1.55	ok	H	pvp										
19919		1.55	ok		zg										
80623		1.55	ok		rep										
14616		1.55	ok		dungeon										
13284		1.55	ok		dungeon										
18379		1.4	ok		dungeon										
55039		0.93	ok		rep										
#R
#S	Rings	2
19403		34.66	ok		bwl										
19147		33.0	ok		mc										
19397		30.3	ok		bwl										
61004		30.08	ok		rep										
60622		29.35	ok		dungeon										
56031		29.2	ok		kara10										
22721		28.6	ok		zg										
18403		28.44	ok		ony										
61251		28.23	ok		kara10										
22339		27.8	ok		dungeon										
61588		25.8	ok		rare										
20682		25.71	ok		rep										
19893		24.35	ok		zg										
12926		24.0	ok		dungeon										
56032		23.6	ok		mc										
60665		23.09	ok		dungeon										
33154		23.0	ok		ony										
81379		21.93	ok		rare										
56093		21.0	ok		crafted										
17110		20.71	ok		mc										
56059		20.48	ok		crafted										
22433		20.2	ok		dungeon										
61032		19.24	ok		dungeon										
13001		19.09	ok		rare										
12543		19.09	ok		dungeon										
12545		19.09	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
56067		16.0	ok		dungeon										
19138		15.57	ok		mc										
55503		15.0	ok		world										
19905		13.82	ok		zg										
60367		13.78	pvp		pvp	p									
58222		13.35	ok		rep										
13392		12.47	ok		dungeon										
61294		12.0	ok		kara10										
61034		11.93	ok		dungeon										
18543		11.22	ok		world										
60415		11.0	ok		dungeon										
83468		10.75	ok		dungeon										
60389		10.44	ok		rare										
21179		10.44	ok		rep										
18103		9.2	ok		dungeon										
60005		9.0	pvp		pvp	p									
13345		2.64	ok		dungeon										
56066		2.48	ok		dungeon										
19140		1.86	ok		mc										
19863		1.86	ok		zg										
60459		1.86	ok		dungeon										
18395		1.86	ok		dungeon										
13283		1.86	ok		dungeon										
60505		1.71	ok		dungeon										
55360		1.71	ok		crafted										
19382		1.55	ok		bwl										
60725		1.55	ok		rep										
19920		1.55	ok		zg										
22681		1.55	ok		rep										
61262		1.55	ok		kara10										
18022		1.55	ok		dungeon										
17045		1.55	ok		dungeon										
13096		1.55	ok		rare										
18314		1.55	ok		dungeon										
60793		1.24	ok		dungeon										
22257		1.24	ok		dungeon										
18398		1.09	ok		rep										
22334		1.09	ok		dungeon										
18684		1.09	ok		dungeon										
19434		0.93	ok		bwl										
22326		0.93	ok		dungeon										
60368		0.78	pvp		pvp	p									
18821		0.0	ok		mc										
19325		0.0	ok		rep										
#R
#S	Trinkets	2
19379		67.6	ok		bwl										
60464		38.1	ok		dungeon										
61450		37.8	ok		kara10										
60461		35.5	ok		dungeon										
61014		34.8	ok		dungeon										
60501		33.9	ok		dungeon										
83563		32.0	ok		rep										
60551		30.2	ok		dungeon										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
61564		25.15	ok		dungeon										
61299		22.6	ok		kara10										
13968		18.4	ok		dungeon										
81364		17.55	ok		rare										
11832		12.0	ok		dungeon										
61563		11.8	ok		dungeon										
55363		11.3	ok		crafted										
60559		11.3	ok		dungeon										
17064		2.48	ok		ony										
33149		0.0	ok		ony										
19950		0.0	ok		zg										
61451		0.0	ok		kara10										
58211		0.0	ok		mc										
13965		0.0	ok		dungeon										
11819		0.0	ok		dungeon										
#R
#S	2H Weapon	1
19356		106.9	ok		bwl										
19355		96.76	ok		bwl										
33152		93.54	ok		ony										
20069		72.95	ok	A	pvp										
20220		72.95	ok	H	pvp										
18842		67.47	ok		mc										
21188		58.4	ok		rep										
19884		52.15	ok		zg										
55365		48.52	ok		crafted										
17113		47.1	ok		world										
22335		43.35	ok		dungeon										
61031		42.66	ok		dungeon										
23124		39.75	ok		dungeon										
80541		38.5	ok		rep										
80641		38.5	ok		rep										
81375		36.48	ok		rare										
944		36.0	ok		rare										
20654		35.4	ok		rep										
20258		34.48	ok		zg										
18534		34.37	ok		dungeon										
55504		33.71	ok		world										
19566		33.55	pvp		pvp	p									
19570		33.55	pvp		pvp	p									
61264		30.0	ok		kara10										
22333		29.33	ok		dungeon										
60418		26.17	ok		dungeon										
60347		24.94	ok		dungeon										
22208		21.86	ok		dungeon										
13161		17.88	ok		dungeon										
19101		17.48	ok		rep										
19102		17.48	ok		rep										
19357		14.4	ok		bwl										
61185		13.08	ok		kara10										
55366		11.68	ok		crafted										
13249		4.65	ok		dungeon										
60383		4.18	ok		rare										
18717		4.03	ok		dungeon										
13000		3.88	ok		rare										
18803		3.72	ok		mc										
61454		3.57	ok		kara10										
19900		3.41	ok		zg										
33148		3.1	ok		rep										
60333		3.1	ok		dungeon										
19909		2.95	ok		zg										
33075		2.79	ok		bwl										
83471		2.79	ok		dungeon										
18311		2.79	ok		dungeon										
12532		2.64	ok		dungeon										
55060		2.48	ok		rep										
61567		2.33	ok		dungeon										
22394		2.33	ok		dungeon										
80542		1.86	ok		rep										
80642		1.86	ok		rep										
83262		1.86	ok		rare										
15854		1.86	ok		dungeon										
60546		1.71	ok		dungeon										
#R
#S	1H Weapon	1
19360		86.79	ok		bwl										
19347		66.64	ok		bwl										
33130		56.2	ok		rep										
17070		50.75	ok		world										
20070		49.2	ok	A	pvp										
20214		49.2	ok	H	pvp										
18878		35.94	ok		mc										
17105		34.55	ok		mc										
61255		30.3	ok		kara10										
19903		25.24	ok		zg										
61566		21.93	ok		dungeon										
22688		20.24	ok		rep										
20720		19.0	ok		rare										
22266		17.77	ok		dungeon										
13964		15.24	ok		dungeon										
18048		14.78	ok		dungeon										
18321		14.78	ok		dungeon										
61022		14.0	ok		dungeon										
60696		13.4	ok		dungeon										
80529		13.09	ok		rep										
80629		13.09	ok		rep										
61452		11.3	ok		kara10										
19890		10.6	ok		zg										
13360		9.55	ok		dungeon										
81360		9.2	ok		rare										
60543		7.0	ok		dungeon										
11922		6.0	ok		dungeon										
2243		2.02	ok		rare										
22713		1.24	ok		zg										
20666		0.93	ok		rep										
18491		0.93	ok		dungeon										
60410		0.62	ok		dungeon										
80532		0.62	ok		rep										
80632		0.62	ok		rep										
18203		0.0	ok		mc										
#R
#S	Off-hand	1
19311		40.0	ok		rep										
19366		35.86	ok		bwl										
19315		33.0	ok		rep										
55498		31.6	ok		world										
19891		31.51	ok		zg										
19142		30.24	ok		mc										
22329		30.0	ok		dungeon										
61268		28.44	ok		kara10										
33073		26.48	ok		bwl										
58213		24.84	ok		mc										
55361		21.71	ok		crafted										
22336		20.0	ok		dungeon										
22253		19.09	ok		dungeon										
81125		17.24	ok		dungeon										
80539		16.55	ok		rep										
80639		16.55	ok		rep										
60417		16.24	ok		dungeon										
61025		16.0	ok		dungeon										
60726		15.0	ok		rep										
61028		13.24	ok		dungeon										
60387		11.8	ok		rare										
23156		11.02	ok		dungeon										
19922		9.2	ok		zg										
19348		3.1	ok		bwl										
18695		2.64	ok		dungeon										
13261		2.48	ok		dungeon										
17067		2.33	ok		ony										
13353		2.33	ok		dungeon										
13205		2.33	ok		dungeon										
18485		2.17	ok		dungeon										
17106		1.86	ok		mc										
80540		1.86	ok		rep										
80640		1.86	ok		rep										
83453		1.86	ok		dungeon										
14528		1.86	ok		dungeon										
15805		1.71	ok		dungeon										
83261		1.55	ok		rare										
61009		1.55	ok		rep										
21185		1.55	ok		rep										
19915		1.4	ok		zg										
19310		1.4	ok		rep										
55038		1.4	ok		rep										
13385		1.24	ok		dungeon										
18536		1.09	ok		dungeon										
10835		1.09	ok		dungeon										
55362		0.93	ok		rep										
60803		0.78	ok		dungeon										
22319		0.78	ok		dungeon										
11928		0.78	ok		dungeon										
4696		0.78	ok		rare										
13083		0.62	ok		rare										
#R
#S	Relic	1
23199		24.78	ok		rare										
33090		21.0	ok		bwl										
61292		7.18	ok		kara10										
22395		1.22	ok		dungeon										
58241		0.25	ok		mc										
33089		0.0	ok		ony										
33132		0.0	ok		rep										
23200		0.0	ok		dungeon										
61698		0.0	ok		dungeon										
61547		0.0	ok		rare										
22345		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	+1% Haste	11.3	ok			Haste:1
	Healing and Spell Damage +13/Intellect +15	15.33	ok			SpellPower:13|Intellect:15
#G	Neck/Ring
	All Stats +3	0.47	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility		ok			Agility:6
	Healing +12		ok			Healing:12
	+6 Strength		ok			Strength:6
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	22.6	ok			Haste:2
#G	Cloak
	Agility +3		ok			Agility:3
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	All Stats +2	0.31	ok			Strength:2|Agility:2|Stamina:2|Intellect:2|Spirit:2
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Strength +9		ok			Strength:9
	Strength +7		ok			Strength:7
#G	Gloves
	Attack Speed +1%	11.3	ok			Haste:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Waist
	+6 Agility		ok			Agility:6
#G	Legs
	Healing and Spell Damage +13/Intellect +15	15.33	ok			SpellPower:13|Intellect:15
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Agility +7		ok			Agility:7
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	Off-hand
	Blocking +2%		ok			
	Stamina +7		ok			Stamina:7
]] },
  { key = "c2", name = "Enhancement", host = "cat", w = { ["AP"] = 1, ["Strength"] = 2.15, ["Agility"] = 1.3, ["Intellect"] = 0.06, ["Crit"] = 24.9, ["Haste"] = 21.06, ["WSkill"] = 18.47, ["Armor Pen"] = 0.49, ["SpellPower"] = 0.52, ["SpellDmg"] = 0.52, ["Nature"] = 0.39, ["Fire"] = 0.14, ["SpellCrit"] = 2.82, ["SpellHit"] = 6.3, ["WDPS"] = 14, ["OHDPS"] = 7 }, wsrc = "Wildpants, spellhance sim (OctoWoW Hub, per 1 attack power); Kings taken out (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated)", sheet = [[
#S	Head	1
47136		94.53	ok		bwl										
18817		94.34	ok		mc										
19875		78.64	ok		zg										
47120		77.36	ok		mc										
60007		74.81	ok		kara10										
13359		64.9	ok		dungeon										
60573		61.91	ok		dungeon										
61053		47.29	ok		dungeon										
60357		46.3	pvp		pvp	p									
47128		42.08	ok		mc										
83565		41.0	ok		rep										
12953		38.0	ok		dungeon										
83258		30.0	ok		rare										
22013		29.32	ok		dungeon										
16677		26.6	ok		dungeon										
16947		21.36	ok		ony										
82952		20.1	ok		dungeon										
83443		18.39	ok		dungeon										
2245		16.9	ok		rare										
16667		16.43	ok		dungeon										
22097		16.26	ok		dungeon										
12636		15.6	ok		crafted										
11729		15.6	ok		dungeon										
55054		13.42	ok		rep										
18546		9.82	ok		world										
16842		7.62	ok		mc										
18870		1.8	ok		mc										
10833		1.62	ok		dungeon										
47144		1.32	ok		bwl										
55526		0.96	ok		crafted										
#R
#S	Neck	1
19856		64.9	ok		zg										
22659		54.9	ok		rep										
19491		46.2	ok		rep										
61029		46.1	ok		dungeon										
60997		45.96	ok		dungeon										
56072		42.12	ok		crafted										
18404		40.5	ok		ony										
18205		39.6	ok		ony										
19377		39.0	ok		bwl										
17782		34.45	ok		mc										
61012		32.24	ok		rep										
11933		32.0	ok		dungeon										
17044		30.0	ok		dungeon										
17109		29.98	ok		mc										
19876		28.14	ok		zg										
12059		26.7	ok		dungeon										
60460		25.8	ok		dungeon										
60996		23.88	ok		dungeon										
81374		21.84	ok		rare										
19534		20.8	pvp		pvp	p									
19538		20.8	pvp	A	pvp	p									
20695		20.0	ok		rare										
22340		19.5	ok		dungeon										
18381		19.5	ok		dungeon										
17065		19.35	ok		mc										
19383		18.2	ok		bwl										
18814		18.1	ok		mc										
19095		18.0	ok	H	rep										
19097		18.0	ok	A	rep										
33143		17.55	ok		rep										
60348		17.2	ok		dungeon										
17111		16.9	ok		world										
13177		16.9	ok		dungeon										
11755		12.9	ok		dungeon										
22403		11.46	ok		dungeon										
19923		11.44	ok		zg										
19426		11.44	ok		rep										
23125		11.44	ok		dungeon										
22657		11.06	ok		rep										
55496		11.0	ok		world										
61270		9.36	ok		kara10										
61703		8.8	ok		dungeon										
80853		7.41	ok		rep										
18289		6.99	ok		dungeon										
12103		6.84	ok		dungeon										
1443		6.8	ok		rare										
51045		6.78	ok		dungeon										
60735		6.14	ok		dungeon										
58221		3.66	ok		rep										
60412		3.54	ok		dungeon										
18317		3.24	ok		dungeon										
19371		1.08	ok		bwl										
14558		0.84	ok		rare										
13141		0.84	ok		dungeon										
60463		0.72	ok		dungeon										
19885		0.66	ok		zg										
61015		0.6	ok		dungeon										
18397		0.6	ok		dungeon										
19096		0.6	ok	H	rep										
19098		0.6	ok	A	rep										
22327		0.54	ok		dungeon										
60497		0.48	ok		dungeon										
83274		0.48	ok		rare										
18691		0.42	ok		dungeon										
20685		0.36	ok		rep										
13960		0.3	ok		dungeon										
18678		0.3	ok		rep										
#R
#S	Shoulders	1
47137		89.11	ok		bwl										
19373		55.7	ok		bwl										
60009		53.31	ok		kara10										
61756		51.75	ok		dungeon										
47121		47.99	ok		mc										
22016		41.1	ok		dungeon										
15051		40.0	ok		dungeon										
19691		31.2	ok		rep										
20158		29.68	ok	H	pvp										
18742		28.6	ok		dungeon										
18686		25.24	ok		dungeon										
81264		23.94	ok		mc										
60356		22.84	pvp		pvp	p									
61017		20.0	ok		dungeon										
22212		16.9	ok		dungeon										
47129		16.56	ok		mc										
18829		16.32	ok		mc										
16945		15.98	ok		bwl										
16679		14.72	ok		dungeon										
16669		13.8	ok		dungeon										
11722		13.8	ok		dungeon										
16988		13.22	ok		dungeon										
20203		11.42	ok	H	pvp										
60792		10.4	ok		dungeon										
22101		10.14	ok		dungeon										
18494		9.96	ok		dungeon										
15049		9.34	ok		crafted										
11842		8.64	ok		dungeon										
16844		6.8	ok		mc										
60727		5.72	ok		rep										
47145		1.32	ok		bwl										
13133		0.84	ok		rare										
14548		0.54	ok		dungeon										
#R
#S	Cloak	1
20691		62.48	ok		rep										
61010		55.56	ok		rep										
19436		55.2	ok		bwl										
17102		54.86	ok		mc										
19398		50.0	ok		bwl										
61249		47.3	ok		kara10										
20068		45.7	ok	H	pvp										
20073		45.7	ok	A	pvp										
58258		44.8	ok		rep										
61709		43.01	ok		dungeon										
18541		40.0	ok		world										
13340		39.5	ok		dungeon										
55040		39.26	ok		rep										
80506		37.83	ok		rep										
80606		37.83	ok		rep										
20219		37.8	ok		dungeon										
22337		36.55	ok		dungeon										
23127		34.5	ok		dungeon										
18811		30.96	ok		mc										
22712		28.0	ok		zg										
18328		27.95	ok		dungeon										
18689		25.8	ok		dungeon										
13397		25.45	ok		dungeon										
18204		24.9	ok		world										
19083		24.0	ok	H	rep										
19084		24.0	ok	A	rep										
22269		22.1	ok		dungeon										
18511		22.1	ok		dungeon										
21187		19.5	ok		rep										
12552		19.5	ok		dungeon										
13122		19.5	ok		rare										
17107		19.35	ok		mc										
19857		18.86	ok		zg										
19378		18.52	ok		bwl										
18734		17.2	ok		dungeon										
19907		16.9	ok		zg										
81122		16.36	ok		dungeon										
13203		16.0	ok		dungeon										
60804		13.0	ok		dungeon										
22711		12.32	ok		zg										
55056		12.02	ok		rep										
17078		11.42	ok		ony										
58208		11.14	ok		mc										
20697		10.64	ok		rare										
81373		9.58	ok		rare										
58224		9.58	ok		rep										
18509		9.12	ok		dungeon										
11930		9.1	ok		dungeon										
50430		8.92	ok		dungeon										
83465		8.32	ok		dungeon										
61593		7.8	ok		dungeon										
61544		7.58	ok		rare										
19085		7.28	ok	H	rep										
19086		7.28	ok	A	rep										
22330		6.96	ok		dungeon										
83456		3.42	ok		dungeon										
18496		3.42	ok		dungeon										
20218		3.3	ok		dungeon										
13007		2.94	ok		rare										
51048		2.9	ok		dungeon										
60549		2.82	ok		dungeon										
13376		0.96	ok		dungeon										
19430		0.78	ok		bwl										
18208		0.78	ok		world										
12968		0.72	ok		dungeon										
33129		0.66	ok		rep										
60500		0.66	ok		dungeon										
18389		0.66	ok		dungeon										
18510		0.6	ok		dungeon										
18743		0.42	ok		dungeon										
19870		0.36	ok		zg										
17061		0.3	ok		dungeon										
#R
#S	Chest	1
47138		120.5	ok		bwl										
61275		110.3	ok		kara10										
60574		105.72	ok		dungeon										
11726		95.95	ok		dungeon										
60008		95.41	ok		kara10										
33126		86.3	ok		rep										
47122		84.32	ok		mc										
19904		83.8	ok		zg										
83462		80.6	ok		dungeon										
18530		68.58	ok		dungeon										
11926		67.0	ok		dungeon										
19690		61.5	ok		rep										
22060		58.18	ok		dungeon										
20479		57.3	ok		rep										
14536		56.78	ok		dungeon										
15050		50.0	ok		dungeon										
13090		49.14	ok		dungeon										
60355		48.56	pvp		pvp	p									
80622		48.18	ok		rep										
22664		40.0	ok		crafted										
16674		38.83	ok		dungeon										
47130		37.5	ok		mc										
14611		35.4	ok		dungeon										
11820		32.8	ok		dungeon										
60784		32.5	ok		rare										
81371		28.0	ok		rare										
83260		27.95	ok		rare										
16950		26.0	ok		bwl										
20478		24.0	ok		rep										
19828		21.4	ok		zg										
20380		20.34	ok		rep										
65039		17.9	ok		dungeon										
22102		17.24	ok		dungeon										
15048		12.18	ok		crafted										
16841		10.68	ok		mc										
47146		1.5	ok		bwl										
16666		1.2	ok		dungeon										
13123		1.2	ok		rare										
#R
#S	Wrists	1
19582		48.94	pvp		pvp	p									
47123		39.73	ok		mc										
47139		38.5	ok		bwl										
19583		34.36	pvp		pvp	p									
22665		32.0	ok		crafted										
47131		29.12	ok		mc										
61647		28.2	ok		dungeon										
61280		27.35	ok		kara10										
84604		26.91	ok		rep										
18812		25.06	ok		mc										
13135		24.57	ok		rare										
22011		23.82	ok		dungeon										
83267		23.1	ok		rare										
61528		21.06	ok		rare										
58219		20.0	ok		rep										
16681		19.5	ok		dungeon										
20481		19.32	ok		rep										
20476		16.0	ok		rep										
18296		15.6	ok		dungeon										
18394		14.0	ok		dungeon										
61592		10.4	ok		dungeon										
11679		10.4	ok		dungeon										
60388		9.7	ok		rare										
16943		9.4	ok		bwl										
13211		9.1	ok		dungeon										
60354		8.88	pvp		pvp	p									
81368		7.48	ok		rare										
19830		7.42	ok		zg										
22095		7.3	ok		dungeon										
16840		4.14	ok		mc										
47147		0.78	ok		bwl										
13179		0.66	ok		dungeon										
16671		0.6	ok		dungeon										
13969		0.42	ok		dungeon										
20684		0.0	ok		rep										
18508		0.0	ok		dungeon										
#R
#S	Gloves	1
19143		78.9	ok		mc										
47140		98.31	ok		bwl										
19157		68.9	ok		rep										
47124		66.38	ok		mc										
61274		64.7	ok		kara10										
20257		62.17	ok		zg										
60577		52.85	ok		dungeon										
22715		49.6	ok		zg										
81019		49.3	ok		dungeon										
14615		44.85	ok		dungeon										
61266		43.16	ok		kara10										
60351		42.96	pvp		pvp	p									
22343		38.54	ok		dungeon										
19692		37.9	ok		rep										
80625		37.48	ok		rep										
47132		36.58	ok		mc										
16948		31.72	ok		bwl										
22410		29.9	ok		dungeon										
20480		26.84	ok		rep										
20477		24.0	ok		rep										
61013		23.88	ok		rep										
11730		23.17	ok		dungeon										
22666		22.0	ok		crafted										
16672		19.95	ok		dungeon										
50191		18.92	ok		dungeon										
22015		18.8	ok		dungeon										
16676		18.74	ok		dungeon										
11814		13.66	ok		dungeon										
61050		11.64	ok		dungeon										
22099		10.94	ok		dungeon										
13344		8.98	ok		dungeon										
12632		8.61	ok		crafted										
16839		8.28	ok		mc										
47148		4.02	ok		bwl										
13244		0.9	ok		dungeon										
18527		0.48	ok		dungeon										
#R
#S	Waist	1
61758		97.32	ok		dungeon										
19380		90.8	ok		bwl										
19393		86.32	ok		bwl										
61273		77.15	ok		kara10										
20150		62.9	ok	H	pvp										
47141		58.8	ok		bwl										
22195		56.9	ok		rep										
60576		53.31	ok		dungeon										
83273		48.6	ok		rare										
47125		47.14	ok		mc										
12634		44.0	ok		dungeon										
18393		43.64	ok		dungeon										
14614		41.94	ok		dungeon										
55499		39.27	ok		world										
22242		33.8	ok		dungeon										
16680		32.89	ok		dungeon										
47133		31.66	ok		mc										
60350		28.56	pvp		pvp	p									
22232		27.3	ok		dungeon										
61041		25.76	ok		dungeon										
80624		24.9	ok		rep										
22010		22.7	ok		dungeon										
16673		20.37	ok		dungeon										
22207		19.86	ok		dungeon										
19088		16.32	ok	H	rep										
19092		16.32	ok	A	rep										
16944		15.86	ok		bwl										
22098		14.76	ok		dungeon										
20195		12.54	ok	H	pvp										
18721		12.32	ok		dungeon										
16989		12.18	ok		dungeon										
18676		11.73	ok		rep										
19829		7.5	ok		zg										
16838		6.98	ok		mc										
47149		3.9	ok		bwl										
11783		1.2	ok		dungeon										
13950		1.02	ok		dungeon										
18104		0.6	ok		dungeon										
#R
#S	Legs	1
47142		91.87	ok		bwl										
47126		89.33	ok		mc										
65036		88.9	ok		dungeon										
22673		70.4	pvp	H	pvp	p									
22748		70.4	pvp	A	pvp	p									
60575		68.36	ok		dungeon										
22017		62.02	ok		dungeon										
47134		56.84	ok		mc										
19887		56.76	ok		zg										
15052		54.0	ok		dungeon										
22690		51.5	ok		rep										
11728		49.2	ok		dungeon										
61054		48.96	ok		dungeon										
14612		48.75	ok		dungeon										
61279		48.25	ok		kara10										
16678		46.7	ok		dungeon										
18524		43.88	ok		dungeon										
80626		43.56	ok		rep										
60352		43.16	pvp		pvp	p									
20260		41.47	ok		zg										
13130		35.1	ok		rare										
16668		34.5	ok		dungeon										
12964		34.0	ok		dungeon										
60503		33.8	ok		dungeon										
19433		25.6	ok		bwl										
20668		24.9	ok		rep										
16946		23.28	ok		mc										
19401		22.68	ok		bwl										
22676		21.86	pvp	H	pvp	p									
22100		19.86	ok		dungeon										
18378		18.12	ok		dungeon										
65006		16.02	ok		world										
83470		15.46	ok		dungeon										
20295		12.64	ok		crafted										
16843		7.38	ok		mc										
47150		4.08	ok		bwl										
58243		1.56	ok		mc										
55529		1.2	ok		crafted										
14522		1.2	ok		dungeon										
13383		0.6	ok		dungeon										
#R
#S	Boots	1
47143		73.59	ok		bwl										
33131		66.42	ok		rep										
55039		56.56	ok		rep										
60578		49.01	ok		dungeon										
47127		47.56	ok		mc										
11731		41.0	ok		dungeon										
58252		37.31	ok		rep										
16984		34.0	ok		rep										
19144		33.66	ok		mc										
14616		31.65	ok		dungeon										
22061		31.2	ok		dungeon										
61272		30.45	ok		kara10										
80623		29.5	ok		rep										
19919		27.9	ok		zg										
16675		27.3	ok		dungeon										
13967		26.0	ok		dungeon										
83455		25.6	ok		dungeon										
13402		22.76	ok		dungeon										
13284		22.7	ok		dungeon										
18379		22.54	ok		dungeon										
47151		22.08	ok		bwl										
20154		21.4	ok	H	pvp										
13260		20.8	ok		dungeon										
16949		20.2	ok		bwl										
60563		16.9	ok		dungeon										
47135		16.56	ok		mc										
22096		14.88	ok		dungeon										
60353		14.84	pvp		pvp	p									
16670		11.7	ok		dungeon										
61024		10.4	ok		dungeon										
20199		9.6	ok	H	pvp										
65015		9.28	ok		crafted										
20262		7.14	ok		zg										
16837		6.32	ok		mc										
18318		0.84	ok		dungeon										
#R
#S	Rings	2
18821		65.65	ok		mc										
19432		60.85	ok		bwl										
56094		50.81	ok		dungeon										
19384		48.0	ok		bwl										
19898		44.9	ok		zg										
56065		44.45	ok		crafted										
81367		43.0	ok		rare										
19510		41.4	pvp	H	pvp	p									
19514		41.4	pvp		pvp	p									
19325		40.9	ok		rep										
13098		40.9	ok		dungeon										
22722		40.0	ok		zg										
61533		40.0	ok		rare										
60366		39.35	pvp		pvp	p									
60006		38.9	pvp		pvp	p									
60561		38.7	ok		dungeon										
21182		37.8	ok		rep										
12548		37.8	ok		dungeon										
60739		37.5	ok		dungeon										
55259		34.1	ok		dungeon										
61262		32.95	ok		kara10										
19397		30.94	ok		bwl										
61004		30.72	ok		rep										
20721		30.65	ok		rare										
22255		30.65	ok		dungeon										
2246		30.6	ok		rare										
18522		30.1	ok		dungeon										
61545		30.0	ok		rare										
19873		29.75	ok		zg										
61251		29.74	ok		kara10										
80760		28.0	ok		dungeon										
60793		26.78	ok		dungeon										
60465		25.8	ok		dungeon										
22326		25.26	ok		dungeon										
60547		24.5	ok		dungeon										
60499		23.4	ok		dungeon										
33123		21.5	ok		rep										
60334		21.1	ok		dungeon										
17063		20.8	ok		mc										
56062		20.7	ok		bwl										
61034		20.25	ok		dungeon										
18500		19.5	ok		dungeon										
18701		19.5	ok		dungeon										
19376		18.2	ok		bwl										
19925		18.2	ok		zg										
19403		17.94	ok		bwl										
18399		17.7	ok		rep										
19147		17.16	ok		mc										
41062		17.15	ok		rare										
13373		16.8	ok		dungeon										
55263		15.6	ok		crafted										
60622		15.22	ok		dungeon										
22331		15.05	ok		dungeon										
22339		14.62	ok		dungeon										
61588		13.58	ok		rare										
56031		13.22	ok		kara10										
20682		13.14	ok		rep										
22721		12.72	ok		zg										
18403		12.66	ok		ony										
19893		12.62	ok		zg										
81379		11.28	ok		rare										
17110		10.54	ok		mc										
56059		10.32	ok		crafted										
56032		10.12	ok		mc										
61032		9.84	ok		dungeon										
13001		9.78	ok		rare										
12543		9.78	ok		dungeon										
12545		9.78	ok		dungeon										
12544		8.6	ok		dungeon										
22433		8.54	ok		dungeon										
19518		8.32	pvp		pvp	p									
19522		8.32	pvp		pvp	p									
56093		8.19	ok		crafted										
55503		7.8	ok		world										
60665		7.68	ok		dungeon										
19138		7.62	ok		mc										
19905		7.08	ok		zg										
60367		7.06	pvp		pvp	p									
58222		6.9	ok		rep										
13392		6.42	ok		dungeon										
61294		6.24	ok		kara10										
60415		5.72	ok		dungeon										
60005		4.68	pvp		pvp	p									
50189		3.9	ok		dungeon										
18543		3.6	ok		world										
83468		3.42	ok		dungeon										
12926		3.36	ok		dungeon										
60389		3.3	ok		rare										
21179		3.3	ok		rep										
33154		3.22	ok		ony										
18103		2.82	ok		dungeon										
56067		2.24	ok		dungeon										
13345		1.02	ok		dungeon										
56066		0.96	ok		dungeon										
19140		0.72	ok		mc										
19863		0.72	ok		zg										
60459		0.72	ok		dungeon										
18395		0.72	ok		dungeon										
13283		0.72	ok		dungeon										
60505		0.66	ok		dungeon										
55360		0.66	ok		crafted										
19382		0.6	ok		bwl										
60725		0.6	ok		rep										
19920		0.6	ok		zg										
22681		0.6	ok		rep										
18022		0.6	ok		dungeon										
17045		0.6	ok		dungeon										
13096		0.6	ok		rare										
18314		0.6	ok		dungeon										
22257		0.48	ok		dungeon										
18398		0.42	ok		rep										
22334		0.42	ok		dungeon										
18684		0.42	ok		dungeon										
19434		0.36	ok		bwl										
60368		0.3	pvp		pvp	p									
#R
#S	Trinkets	2
60501		63.18	ok		dungeon										
19406		56.0	ok		bwl										
55364		50.5	ok		crafted										
13965		49.8	ok		dungeon										
61299		42.12	ok		kara10										
19379		35.48	ok		bwl										
60464		35.16	ok		dungeon										
18537		34.0	ok		dungeon										
60461		31.68	ok		dungeon										
61263		24.5	ok		kara10										
55363		21.06	ok		crafted										
60559		21.06	ok		dungeon										
11815		20.0	ok		dungeon										
61450		19.82	ok		kara10										
61014		18.26	ok		dungeon										
83563		16.64	ok		rep										
55501		15.6	ok		world										
61700		15.6	ok		dungeon										
12930		15.08	ok		dungeon										
61564		13.2	ok		dungeon										
60551		11.94	ok		dungeon										
81364		8.92	ok		rare										
60570		6.5	ok		dungeon										
61563		6.3	ok		dungeon										
11832		6.24	ok		dungeon										
13968		5.64	ok		dungeon										
17064		0.96	ok		ony										
33149		0.0	ok		ony										
19950		0.0	ok		zg										
61451		0.0	ok		kara10										
58211		0.0	ok		mc										
11819		0.0	ok		dungeon										
#R
#S	2H Weapon	1
19353		1082.35	ok		bwl										
19357		1156.81	ok		bwl										
17104		1098.6	ok		mc										
19358		1045.85	ok		bwl										
19354		1000.7	ok		bwl										
61277		993.15	ok		kara10										
19323		950.25	ok		rep										
19944		947.75	ok		zg										
18538		928.7	ok		dungeon										
55504		921.65	ok		world										
19356		903.66	ok		bwl										
21188		902.84	ok		rep										
17073		898.4	ok		mc										
19900		890.62	ok		zg										
19355		880.02	ok		bwl										
33152		876.3	ok		ony										
84603		872.27	ok		rep										
83440		868.75	ok		dungeon										
61185		858.32	ok		kara10										
80531		854.7	ok		rep										
80547		854.7	ok		rep										
80631		854.7	ok		rep										
80634		854.7	ok		rep										
20696		837.4	ok		rare										
33075		832.68	ok		bwl										
18842		831.82	ok		mc										
18803		831.64	ok		mc										
61532		765.0	ok		rare										
61030		819.9	ok		dungeon										
61454		818.98	ok		kara10										
17113		816.48	ok		world										
12784		815.2	ok		dungeon										
20069		815.0	ok	A	pvp										
20220		815.0	ok	H	pvp										
61264		815.0	ok		kara10										
19884		812.64	ok		zg										
55365		811.7	ok		crafted										
944		810.04	ok		rare										
61044		809.8	ok		dungeon										
61031		806.1	ok		dungeon										
83262		802.42	ok		rare										
80541		798.36	ok		rep										
80641		798.36	ok		rep										
60383		795.92	ok		rare										
33148		795.0	ok		rep										
55060		794.76	ok		rep										
19101		787.16	ok		rep										
19102		787.16	ok		rep										
12796		785.45	ok		dungeon										
20258		782.0	ok		zg										
13167		781.95	ok		dungeon										
13372		781.95	ok		dungeon										
80542		779.12	ok		rep										
80642		779.12	ok		rep										
19909		778.14	ok		zg										
18324		776.6	ok		dungeon										
22335		775.7	ok		dungeon										
19566		773.24	pvp		pvp	p									
19570		773.24	pvp		pvp	p									
18534		770.22	ok		dungeon										
83471		768.28	ok		dungeon										
60418		767.92	ok		dungeon										
11931		767.9	ok		dungeon										
81375		767.42	ok		rare										
18759		766.6	ok		dungeon										
55037		765.3	ok		rep										
55366		759.78	ok		crafted										
22333		758.34	ok		dungeon										
61567		758.3	ok		dungeon										
18717		756.16	ok		dungeon										
22394		744.3	ok		dungeon										
13249		743.8	ok		dungeon										
13000		743.5	ok		rare										
13161		738.18	ok		dungeon										
23124		738.1	ok		dungeon										
20654		737.82	ok		rep										
60333		736.2	ok		dungeon										
11921		734.4	ok		dungeon										
11816		731.45	ok		dungeon										
13003		729.9	ok		rare										
22208		728.42	ok		dungeon										
33140		727.4	ok		rep										
13047		725.9	ok		rare										
11803		703.5	ok		dungeon										
60546		696.46	ok		dungeon										
18311		695.48	ok		dungeon										
12532		675.82	ok		dungeon										
18420		89.4	ok		dungeon										
60347		27.8	ok		dungeon										
15854		0.72	ok		dungeon										
#R
#S	1H Weapon	1
19363		932.1	ok		bwl										
19360		918.36	ok		bwl										
19346		821.9	ok		bwl										
19335		806.15	ok		bwl										
19365		855.05	ok		bwl										
19362		755.95	ok		bwl										
18805		781.9	ok		mc										
19859		748.7	ok		zg										
55041		725.95	ok		rep										
55494		706.9	ok		world										
81003		625.8	ok		zg										
17016		697.45	ok		dungeon										
19542		688.8	pvp		pvp	p									
19546		688.8	pvp	A	pvp	p									
61001		649.8	ok		rep										
81260		684.3	ok		mc										
84600		683.8	ok		rep										
19896		682.9	ok		zg										
19903		680.76	ok		zg										
18203		677.2	ok		mc										
58257		676.2	ok		rep										
61452		673.16	ok		kara10										
22384		664.7	ok		crafted										
61278		643.3	ok		kara10										
17105		642.16	ok		mc										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
60410		634.74	ok		dungeon										
83446		631.7	ok		dungeon										
2243		630.78	ok		rare										
19103		628.65	ok		rep										
19104		628.65	ok		rep										
83445		628.25	ok		dungeon										
19347		626.5	ok		bwl										
80528		625.4	ok		rep										
80530		625.4	ok		rep										
80533		625.4	ok		rep										
80628		625.4	ok		rep										
80630		625.4	ok		rep										
80633		625.4	ok		rep										
61063		623.4	ok		dungeon										
18878		622.92	ok		mc										
18498		563.75	ok		dungeon										
61046		615.3	ok		dungeon										
12783		614.5	ok		dungeon										
33130		609.66	ok		rep										
19099		608.0	ok		rep										
19100		608.0	ok		rep										
20070		607.42	ok	A	pvp										
20214		607.42	ok	H	pvp										
61255		603.87	ok		kara10										
61022		600.46	ok		dungeon										
13368		599.8	ok		dungeon										
20675		599.2	ok		rep										
60416		598.3	ok		dungeon										
17070		598.22	ok		world										
13006		594.1	ok		rare										
60806		593.25	ok		dungeon										
61541		592.8	ok		rare										
5267		591.2	ok		rare										
20720		590.88	ok		rare										
22688		589.96	ok		rep										
22322		589.1	ok		dungeon										
61566		588.15	ok		dungeon										
81360		587.72	ok		rare										
22317		586.35	ok		dungeon										
18737		585.3	ok		dungeon										
18376		584.85	ok		dungeon										
13360		582.96	ok		dungeon										
19890		582.96	ok		zg										
80529		582.06	ok		rep										
80629		582.06	ok		rep										
13015		579.35	ok		rare										
22713		578.68	ok		zg										
80532		578.44	ok		rep										
80632		578.44	ok		rep										
18683		577.85	ok		dungeon										
20657		577.0	ok		rep										
13964		576.16	ok		dungeon										
22404		572.8	ok		dungeon										
60543		516.53	ok		dungeon										
20666		571.56	ok		rep										
13204		570.95	ok		dungeon										
58216		569.2	ok		rep										
18048		559.18	ok		dungeon										
18671		553.95	ok		rep										
18321		549.38	ok		dungeon										
81372		549.3	ok		rare										
60565		543.05	ok		dungeon										
24222		543.0	ok		rare										
11702		536.0	ok		dungeon										
12774		534.5	ok		crafted										
18044		532.9	ok		dungeon										
10837		532.3	ok		dungeon										
11922		530.92	ok		dungeon										
22266		527.68	ok		dungeon										
11805		524.55	ok		dungeon										
60696		6.78	ok		dungeon										
18491		0.36	ok		dungeon										
#R
#S	Off-hand	1
55133		514.1	ok		dungeon										
18392		285.6	ok		dungeon										
61755		377.66	ok		dungeon										
58207		356.8	ok		mc										
18202		341.2	ok		world										
61571		301.8	ok		dungeon										
60431		60.67	ok		dungeon										
13385		28.08	ok		dungeon										
19366		18.4	ok		bwl										
19315		17.16	ok		rep										
55244		16.85	ok		crafted										
19891		16.32	ok		zg										
19142		15.56	ok		mc										
22329		13.8	ok		dungeon										
58213		13.08	ok		mc										
61268		12.66	ok		kara10										
55361		11.06	ok		crafted										
22253		9.78	ok		dungeon										
80539		8.4	ok		rep										
80639		8.4	ok		rep										
60417		8.28	ok		dungeon										
60387		6.3	ok		rare										
19311		5.6	ok		rep										
23156		5.46	ok		dungeon										
19922		2.82	ok		zg										
81125		2.72	ok		dungeon										
61025		2.24	ok		dungeon										
18695		1.02	ok		dungeon										
13261		0.96	ok		dungeon										
17067		0.9	ok		ony										
13353		0.9	ok		dungeon										
80540		0.72	ok		rep										
80640		0.72	ok		rep										
83453		0.72	ok		dungeon										
15805		0.66	ok		dungeon										
83261		0.6	ok		rare										
21185		0.6	ok		rep										
19310		0.54	ok		rep										
55038		0.54	ok		rep										
18536		0.42	ok		dungeon										
55362		0.36	ok		rep										
60803		0.3	ok		dungeon										
22319		0.3	ok		dungeon										
11928		0.3	ok		dungeon										
4696		0.3	ok		rare										
#R
#S	Relic	1
33089		69.2	ok		ony										
23199		30.83	ok		rare										
22395		6.62	ok		dungeon										
61292		5.57	ok		kara10										
33090		0.0	ok		bwl										
33132		0.0	ok		rep										
58241		0.0	ok		mc										
23200		0.0	ok		dungeon										
61698		0.0	ok		dungeon										
61547		0.0	ok		rare										
22345		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	+1% Haste	21.06	ok			Haste:1
	Healing and Spell Damage +13/Intellect +15	7.66	ok			SpellPower:13|Intellect:15
#G	Neck/Ring
	+6 Strength	12.9	ok			Strength:6
	All Stats +3	10.53	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility	7.8	ok			Agility:6
	Healing +12		ok			Healing:12
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	42.12	ok			Haste:2
#G	Cloak
	Agility +3	3.9	ok			Agility:3
	Armor +70		ok			Armor:70
#G	Chest
	All Stats +2	7.02	ok			Strength:2|Agility:2|Stamina:2|Intellect:2|Spirit:2
	+9 Damage and Healing Spells	4.68	ok			SpellPower:9
#G	Wrists
	Strength +9	19.35	ok			Strength:9
	Strength +7	15.05	ok			Strength:7
	Spell Damage +12	6.24	ok			SpellPower:12
#G	Gloves
	Attack Speed +1%	21.06	ok			Haste:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Waist
	+6 Agility	7.8	ok			Agility:6
#G	Legs
	Healing and Spell Damage +13/Intellect +15	7.66	ok			SpellPower:13|Intellect:15
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	Agility +7	9.1	ok			Agility:7
	+9 Damage and Healing Spells	4.68	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	15.6	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	15.6	ok			SpellPower:30
#G	Off-hand
	Blocking +2%		ok			
	Stamina +7		ok			Stamina:7
]] },
  { key = "c3", name = "Restoration", host = "resto", w = { ["Healing"] = 1, ["SpellPower"] = 1, ["MP5"] = 1.5, ["Intellect"] = 0.5, ["Spirit"] = 0.25, ["SpellCrit"] = 6, ["Haste"] = 8 }, wsrc = "Healer estimate from the approved Restoration Druid weights, more MP5 for shamans (estimated, pinned for review)", sheet = [[
#S	Head	1
47144		71.0	ok		bwl										
18870		66.5	ok		mc										
61757		58.25	ok		dungeon										
60357		55.0	pvp		pvp	p									
16947		50.5	ok		ony										
16842		46.75	ok		mc										
22097		45.5	ok		dungeon										
47128		44.0	ok		mc										
55526		39.0	ok		crafted										
55054		34.0	ok		rep										
18546		32.0	ok		world										
61053		17.0	ok		dungeon										
10833		16.25	ok		dungeon										
16667		14.5	ok		dungeon										
19875		7.0	ok		zg										
18817		6.75	ok		mc										
47136		6.5	ok		bwl										
83443		6.5	ok		dungeon										
16677		6.5	ok		dungeon										
22013		6.0	ok		dungeon										
47120		5.5	ok		mc										
82952		5.0	ok		dungeon										
2245		4.5	ok		rare										
#R
#S	Neck	1
19885		51.0	ok		zg										
14558		41.5	ok		rare										
20685		39.0	ok		rep										
61015		37.75	ok		dungeon										
18814		37.5	ok		mc										
18723		34.5	ok		dungeon										
83274		32.25	ok		rare										
17109		31.5	ok		mc										
55496		28.0	ok		world										
19923		26.5	ok		zg										
22657		25.5	ok		rep										
61012		25.0	ok		rep										
19426		24.0	ok		rep										
19371		22.5	ok		bwl										
23125		22.0	ok		dungeon										
22327		21.5	ok		dungeon										
61703		20.0	ok		dungeon										
1443		20.0	ok		rare										
19876		16.5	ok		zg										
60735		16.25	ok		dungeon										
56072		16.0	ok		crafted										
81374		14.5	ok		rare										
60497		14.25	ok		dungeon										
60412		14.0	ok		dungeon										
60996		14.0	ok		dungeon										
58221		13.0	ok		rep										
22403		13.0	ok		dungeon										
13141		11.5	ok		dungeon										
19096		11.0	ok	H	rep										
19098		11.0	ok	A	rep										
18317		11.0	ok		dungeon										
60997		8.0	ok		dungeon										
80853		7.5	ok		rep										
51045		7.5	ok		dungeon										
60564		7.5	ok		dungeon										
18397		6.75	ok		dungeon										
12103		6.5	ok		dungeon										
13960		6.25	ok		dungeon										
60463		6.0	ok		dungeon										
60790		5.25	ok		dungeon										
61029		5.0	ok		dungeon										
33143		3.75	ok		rep										
13002		3.75	ok		rare										
10829		3.75	ok		dungeon										
18691		3.5	ok		dungeon										
18289		3.0	ok		dungeon										
18678		2.5	ok		rep										
12929		1.25	ok		dungeon										
12059		1.25	ok		dungeon										
60420		0.5	ok		dungeon										
19856		0.0	ok		zg										
#R
#S	Shoulders	1
47145		44.5	ok		bwl										
60356		39.5	pvp		pvp	p									
16945		39.0	ok		bwl										
65001		37.0	ok		crafted										
16844		35.5	ok		mc										
20203		34.5	ok	H	pvp										
14548		33.75	ok		dungeon										
61708		32.0	ok		dungeon										
22101		30.5	ok		dungeon										
55527		26.0	ok		crafted										
16988		26.0	ok		dungeon										
47129		25.5	ok		mc										
18494		25.5	ok		dungeon										
15049		24.5	ok		crafted										
11842		24.0	ok		dungeon										
60727		11.0	ok		rep										
13133		10.75	ok		rare										
11722		10.0	ok		dungeon										
20158		9.0	ok	H	pvp										
16669		9.0	ok		dungeon										
18829		7.75	ok		mc										
19373		7.5	ok		bwl										
47137		5.5	ok		bwl										
22016		5.0	ok		dungeon										
47121		4.5	ok		mc										
81264		4.5	ok		mc										
18686		4.5	ok		dungeon										
16679		4.5	ok		dungeon										
#R
#S	Cloak	1
19430		48.5	ok		bwl										
18510		47.0	ok		dungeon										
19378		41.0	ok		bwl										
18208		39.5	ok		world										
19870		38.0	ok		zg										
60500		33.5	ok		dungeon										
18811		32.5	ok		mc										
18389		31.5	ok		dungeon										
19526		31.0	pvp		pvp	p									
19530		31.0	pvp		pvp	p									
17078		28.5	ok		ony										
19857		28.0	ok		zg										
22711		26.0	ok		zg										
58224		25.0	ok		rep										
50430		22.75	ok		dungeon										
58208		22.0	ok		mc										
20697		22.0	ok		rare										
61544		18.5	ok		rare										
80506		16.5	ok		rep										
80606		16.5	ok		rep										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
81122		14.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
18743		12.5	ok		dungeon										
20691		11.5	ok		rep										
55056		11.0	ok		rep										
83456		11.0	ok		dungeon										
18496		11.0	ok		dungeon										
20218		10.0	ok		dungeon										
12968		9.0	ok		dungeon										
13376		8.0	ok		dungeon										
18509		6.0	ok		dungeon										
13386		6.0	ok		dungeon										
60549		6.0	ok		dungeon										
33129		5.5	ok		rep										
22330		5.5	ok		dungeon										
12608		4.0	ok		dungeon										
81373		4.0	ok		rare										
17061		2.5	ok		dungeon										
51048		2.0	ok		dungeon										
11812		1.5	ok		dungeon										
11677		1.5	ok		dungeon										
13122		1.5	ok		rare										
12967		1.25	ok		dungeon										
#R
#S	Chest	1
47146		85.0	ok		bwl										
15047		66.0	ok		dungeon										
55528		49.5	ok		crafted										
60355		48.0	pvp		pvp	p									
16950		47.5	ok		bwl										
47130		47.5	ok		mc										
19828		47.5	ok		zg										
16841		45.75	ok		mc										
22102		45.5	ok		dungeon										
20479		37.5	ok		rep										
65039		35.0	ok		dungeon										
15048		31.5	ok		crafted										
83462		24.75	ok		dungeon										
47138		15.0	ok		bwl										
16666		15.0	ok		dungeon										
13123		15.0	ok		rare										
20380		13.0	ok		rep										
13090		10.5	ok		dungeon										
16674		8.0	ok		dungeon										
19904		7.5	ok		zg										
14536		7.5	ok		dungeon										
14611		7.5	ok		dungeon										
80622		6.5	ok		rep										
22060		6.5	ok		dungeon										
47122		6.0	ok		mc										
18530		4.0	ok		dungeon										
#R
#S	Wrists	1
47147		45.5	ok		bwl										
13969		36.5	ok		dungeon										
47131		28.5	ok		mc										
16943		25.0	ok		bwl										
19830		24.5	ok		zg										
16840		24.25	ok		mc										
60354		24.0	pvp		pvp	p									
22095		23.5	ok		dungeon										
20481		22.0	ok		rep										
84604		21.75	ok		rep										
81368		20.5	ok		rare										
13179		10.0	ok		dungeon										
61528		8.0	ok		rare										
16671		7.5	ok		dungeon										
83267		6.0	ok		rare										
13135		5.5	ok		rare										
47139		5.0	ok		bwl										
60388		5.0	ok		rare										
19582		4.5	pvp		pvp	p									
19583		4.5	pvp		pvp	p									
47123		4.0	ok		mc										
22011		3.5	ok		dungeon										
18812		3.0	ok		mc										
13211		1.5	ok		dungeon										
20684		0.0	ok		rep										
#R
#S	Gloves	1
47148		52.5	ok		bwl										
18527		48.0	ok		dungeon										
16948		36.0	ok		bwl										
16839		34.25	ok		mc										
22099		33.0	ok		dungeon										
47132		31.5	ok		mc										
20257		31.0	ok		zg										
61050		27.0	ok		dungeon										
60351		25.5	pvp		pvp	p									
13344		23.75	ok		dungeon										
20480		22.0	ok		rep										
13244		13.5	ok		dungeon										
47140		13.0	ok		bwl										
16672		9.0	ok		dungeon										
50191		7.0	ok		dungeon										
16676		7.0	ok		dungeon										
11730		6.0	ok		dungeon										
11814		5.5	ok		dungeon										
14615		5.0	ok		dungeon										
22015		5.0	ok		dungeon										
22343		4.5	ok		dungeon										
20296		4.5	ok		crafted										
61013		4.0	ok		rep										
47124		4.0	ok		mc										
80625		4.0	ok		rep										
12632		3.5	ok		crafted										
#R
#S	Waist	1
47149		48.5	ok		bwl										
60350		40.5	pvp		pvp	p									
16944		38.0	ok		bwl										
47133		37.5	ok		mc										
16838		36.25	ok		mc										
19393		36.0	ok		bwl										
19829		28.5	ok		zg										
22098		28.0	ok		dungeon										
18721		27.5	ok		dungeon										
20195		27.0	ok	H	pvp										
16989		24.0	ok		dungeon										
18104		17.0	ok		dungeon										
22242		16.75	ok		dungeon										
61041		15.5	ok		dungeon										
19380		15.0	ok		bwl										
11783		11.75	ok		dungeon										
13950		11.25	ok		dungeon										
16673		10.25	ok		dungeon										
55499		8.5	ok		world										
16680		7.25	ok		dungeon										
19088		6.0	ok	H	rep										
19092		6.0	ok	A	rep										
18676		5.25	ok		rep										
47141		5.0	ok		bwl										
80624		5.0	ok		rep										
22010		5.0	ok		dungeon										
47125		4.5	ok		mc										
14614		4.5	ok		dungeon										
18393		4.5	ok		dungeon										
22207		3.0	ok		dungeon										
12634		1.5	ok		dungeon										
#R
#S	Legs	1
47150		74.0	ok		bwl										
58243		59.0	ok		mc										
22676		57.0	pvp	H	pvp	p									
47134		52.0	ok		mc										
65000		51.0	ok		crafted										
16843		46.75	ok		mc										
60352		45.5	pvp		pvp	p									
55529		43.0	ok		crafted										
12945		43.0	ok		dungeon										
16946		41.5	ok		mc										
19401		41.5	ok		bwl										
83470		41.5	ok		dungeon										
22100		40.5	ok		dungeon										
20260		32.5	ok		zg										
20295		32.0	ok		crafted										
18378		28.5	ok		dungeon										
14522		25.5	ok		dungeon										
65006		21.5	ok		world										
13383		20.0	ok		dungeon										
61054		16.25	ok		dungeon										
16668		12.5	ok		dungeon										
47126		9.0	ok		mc										
47142		8.5	ok		bwl										
19433		7.5	ok		bwl										
14612		7.5	ok		dungeon										
18524		6.5	ok		dungeon										
22017		6.0	ok		dungeon										
19887		5.5	ok		zg										
80626		5.5	ok		rep										
22690		5.0	ok		rep										
16678		3.0	ok		dungeon										
13130		2.75	ok		rare										
#R
#S	Boots	1
47151		49.5	ok		bwl										
60353		37.0	pvp		pvp	p									
65002		37.0	ok		crafted										
16949		32.5	ok		bwl										
16837		28.5	ok		mc										
22096		27.5	ok		dungeon										
20262		27.0	ok		zg										
18318		27.0	ok		dungeon										
20199		26.0	ok	H	pvp										
47135		25.5	ok		mc										
65015		24.0	ok		crafted										
58252		18.0	ok		rep										
47143		14.5	ok		bwl										
47127		8.0	ok		mc										
83455		7.5	ok		dungeon										
33131		6.0	ok		rep										
19144		5.5	ok		mc										
13402		5.5	ok		dungeon										
20154		5.0	ok	H	pvp										
19919		5.0	ok		zg										
80623		5.0	ok		rep										
14616		5.0	ok		dungeon										
13284		5.0	ok		dungeon										
18379		4.5	ok		dungeon										
16670		4.25	ok		dungeon										
55039		3.0	ok		rep										
#R
#S	Rings	2
19382		60.5	ok		bwl										
19140		52.0	ok		mc										
55360		44.5	ok		crafted										
60004		40.0	pvp		pvp	p									
19863		37.0	ok		zg										
13178		36.5	ok		dungeon										
22334		36.0	ok		dungeon										
19147		33.0	ok		mc										
22681		33.0	ok		rep										
83460		33.0	ok		dungeon										
60368		32.5	pvp		pvp	p									
61251		29.75	ok		kara10										
20682		29.5	ok		rep										
22721		28.5	ok		zg										
61004		28.5	ok		rep										
18403		28.0	ok		ony										
17110		27.25	ok		mc										
19397		27.0	ok		bwl										
19403		27.0	ok		bwl										
56031		26.0	ok		kara10										
56059		26.0	ok		crafted										
56032		25.25	ok		mc										
81379		24.75	ok		rare										
19138		23.5	ok		mc										
18395		23.0	ok		dungeon										
13001		23.0	ok		rare										
12543		22.5	ok		dungeon										
12545		22.5	ok		dungeon										
19518		22.0	pvp		pvp	p									
19522		22.0	pvp		pvp	p									
61032		22.0	ok		dungeon										
60622		21.0	ok		dungeon										
22257		20.75	ok		dungeon										
60415		20.0	ok		dungeon										
22433		17.0	ok		dungeon										
56066		17.0	ok		dungeon										
13392		16.5	ok		dungeon										
19893		16.0	ok		zg										
22339		16.0	ok		dungeon										
60367		15.5	pvp		pvp	p									
55503		15.0	ok		world										
18543		14.5	ok		world										
21179		14.5	ok		rep										
60665		14.5	ok		dungeon										
19920		14.0	ok		zg										
18314		14.0	ok		dungeon										
61588		14.0	ok		rare										
18103		13.5	ok		dungeon										
19905		12.5	ok		zg										
61294		12.0	ok		kara10										
83449		12.0	ok		dungeon										
83468		11.0	ok		dungeon										
13345		10.25	ok		dungeon										
60389		10.0	ok		rare										
60005		9.0	pvp		pvp	p									
13096		7.75	ok		rare										
13283		7.75	ok		dungeon										
22326		7.5	ok		dungeon										
61262		7.25	ok		kara10										
18022		7.0	ok		dungeon										
60459		6.0	ok		dungeon										
56093		6.0	ok		crafted										
60793		5.75	ok		dungeon										
60505		5.5	ok		dungeon										
60725		5.0	ok		rep										
58222		5.0	ok		rep										
17045		5.0	ok		dungeon										
18398		4.5	ok		rep										
60798		4.0	ok		dungeon										
18684		3.5	ok		dungeon										
19434		3.0	ok		bwl										
61034		3.0	ok		dungeon										
50189		0.75	ok		dungeon										
60739		0.75	ok		dungeon										
60334		0.75	ok		dungeon										
18821		0.0	ok		mc										
19325		0.0	ok		rep										
#R
#S	Trinkets	2
19395		81.0	ok		bwl										
61451		54.5	ok		kara10										
19379		44.0	ok		bwl										
83563		41.0	ok		rep										
61700		40.5	ok		dungeon										
61531		40.5	ok		rare										
58231		39.5	ok		rep										
17064		32.0	ok		ony										
55501		30.0	ok		world										
60461		29.0	ok		dungeon										
12930		29.0	ok		dungeon										
61450		26.0	ok		kara10										
60501		24.0	ok		dungeon										
60464		23.0	ok		dungeon										
61014		23.0	ok		dungeon										
11819		22.0	ok		dungeon										
55135		21.0	ok		dungeon										
81364		21.0	ok		rare										
18371		16.5	ok		dungeon										
61299		16.0	ok		kara10										
58254		12.25	ok		rep										
13968		12.0	ok		dungeon										
60551		12.0	ok		dungeon										
11832		12.0	ok		dungeon										
55363		8.0	ok		crafted										
60559		8.0	ok		dungeon										
61564		5.0	ok		dungeon										
60809		4.75	ok		dungeon										
33149		0.0	ok		ony										
19950		0.0	ok		zg										
58211		0.0	ok		mc										
13965		0.0	ok		dungeon										
#R
#S	2H Weapon	1
33075		153.0	ok		bwl										
19356		115.0	ok		bwl										
33148		105.5	ok		rep										
61454		103.5	ok		kara10										
61185		102.75	ok		kara10										
19355		100.25	ok		bwl										
33152		100.0	ok		ony										
18803		96.0	ok		mc										
55060		87.5	ok		rep										
18842		79.5	ok		mc										
17113		72.0	ok		world										
20069		70.0	ok	A	pvp										
20220		70.0	ok	H	pvp										
61567		69.25	ok		dungeon										
22406		69.0	ok		dungeon										
19909		64.25	ok		zg										
11932		55.5	ok		dungeon										
55366		55.0	ok		crafted										
80542		53.25	ok		rep										
80642		53.25	ok		rep										
19884		53.0	ok		zg										
21188		52.0	ok		rep										
55365		48.25	ok		crafted										
22394		45.75	ok		dungeon										
23124		41.75	ok		dungeon										
83471		41.25	ok		dungeon										
20258		40.0	ok		zg										
80541		39.5	ok		rep										
80641		39.5	ok		rep										
20654		38.5	ok		rep										
18534		37.75	ok		dungeon										
55504		37.5	ok		world										
18717		37.25	ok		dungeon										
19566		37.0	pvp		pvp	p									
19570		37.0	pvp		pvp	p									
61031		37.0	ok		dungeon										
22335		35.0	ok		dungeon										
22333		34.5	ok		dungeon										
60418		33.0	ok		dungeon										
60347		31.75	ok		dungeon										
61264		30.0	ok		kara10										
13161		26.5	ok		dungeon										
83262		26.0	ok		rare										
22208		26.0	ok		dungeon										
19101		23.0	ok		rep										
19102		23.0	ok		rep										
18311		23.0	ok		dungeon										
60383		18.75	ok		rare										
19357		18.0	ok		bwl										
13000		18.0	ok		rare										
13249		17.5	ok		dungeon										
60546		13.25	ok		dungeon										
15854		13.25	ok		dungeon										
19900		11.0	ok		zg										
60333		10.0	ok		dungeon										
12532		8.5	ok		dungeon										
81375		8.0	ok		rare										
13937		5.0	ok		dungeon										
13047		3.0	ok		rare										
#R
#S	1H Weapon	1
19360		95.0	ok		bwl										
19347		78.5	ok		bwl										
19890		61.5	ok		zg										
17070		57.0	ok		world										
33130		56.5	ok		rep										
20070		46.0	ok	A	pvp										
20214		46.0	ok	H	pvp										
17105		45.5	ok		mc										
19965		40.0	ok		zg										
18878		38.5	ok		mc										
19903		38.5	ok		zg										
22713		36.0	ok		zg										
80532		33.0	ok		rep										
80632		33.0	ok		rep										
11923		31.0	ok		dungeon										
22315		26.0	ok		dungeon										
22688		23.0	ok		rep										
80529		20.0	ok		rep										
80629		20.0	ok		rep										
20720		19.0	ok		rare										
13964		18.0	ok		dungeon										
18048		16.5	ok		dungeon										
60696		16.5	ok		dungeon										
18321		16.5	ok		dungeon										
20666		14.0	ok		rep										
13360		13.0	ok		dungeon										
2243		9.0	ok		rare										
18491		8.75	ok		dungeon										
61452		8.0	ok		kara10										
81360		6.0	ok		rare										
11922		6.0	ok		dungeon										
61022		3.0	ok		dungeon										
61566		3.0	ok		dungeon										
13028		3.0	ok		rare										
22266		2.5	ok		dungeon										
60410		2.0	ok		dungeon										
18203		0.0	ok		mc										
#R
#S	Off-hand	1
19312		49.75	ok		rep										
19348		48.5	ok		bwl										
19366		40.0	ok		bwl										
61009		38.0	ok		rep										
18523		37.0	ok		dungeon										
21185		35.0	ok		rep										
22319		34.5	ok		dungeon										
19142		33.0	ok		mc										
19315		33.0	ok		rep										
33073		32.0	ok		bwl										
55498		31.5	ok		world										
80540		31.25	ok		rep										
80640		31.25	ok		rep										
55362		28.5	ok		rep										
19922		28.0	ok		zg										
61268		28.0	ok		kara10										
83261		27.75	ok		rare										
11928		27.0	ok		dungeon										
55038		26.5	ok		rep										
55361		25.5	ok		crafted										
19891		23.5	ok		zg										
80539		23.0	ok		rep										
80639		23.0	ok		rep										
22253		21.5	ok		dungeon										
60417		21.25	ok		dungeon										
22336		20.0	ok		dungeon										
17106		19.5	ok		mc										
61028		16.0	ok		dungeon										
23156		15.5	ok		dungeon										
60726		15.0	ok		rep										
22329		15.0	ok		dungeon										
18536		12.5	ok		dungeon										
17067		10.25	ok		ony										
13353		10.0	ok		dungeon										
13205		10.0	ok		dungeon										
60803		9.5	ok		dungeon										
18695		9.25	ok		dungeon										
15805		8.25	ok		dungeon										
18485		8.25	ok		dungeon										
13261		8.0	ok		dungeon										
14528		7.75	ok		dungeon										
81125		7.25	ok		dungeon										
19915		6.5	ok		zg										
4696		6.5	ok		rare										
13083		6.25	ok		rare										
83453		6.0	ok		dungeon										
13385		6.0	ok		dungeon										
10835		5.25	ok		dungeon										
19308		4.5	ok		rep										
19310		4.5	ok		rep										
58213		4.0	ok		mc										
61025		3.0	ok		dungeon										
60387		2.0	ok		rare										
14002		2.0	ok		dungeon										
11935		1.0	ok		dungeon										
#R
#S	Relic	1
33132		17.07	ok		rep										
61698		12.0	ok		dungeon										
23200		3.14	ok		dungeon										
33089		0.0	ok		ony										
33090		0.0	ok		bwl										
58241		0.0	ok		mc										
61292		0.0	ok		kara10										
23199		0.0	ok		rare										
61547		0.0	ok		rare										
22345		0.0	ok		dungeon										
22395		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Healing and Spell Damage +13/Intellect +15	20.5	ok			SpellPower:13|Intellect:15
	+1% Haste	8.0	ok			Haste:1
#G	Neck/Ring
	Healing +12	12.0	ok			Healing:12
	All Stats +3	2.25	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility		ok			Agility:6
	+6 Strength		ok			Strength:6
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	16.0	ok			Haste:2
#G	Cloak
	Agility +3		ok			Agility:3
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	All Stats +2	1.5	ok			Strength:2|Agility:2|Stamina:2|Intellect:2|Spirit:2
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Strength +9		ok			Strength:9
	Strength +7		ok			Strength:7
#G	Gloves
	Attack Speed +1%	8.0	ok			Haste:1
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Waist
	+6 Agility		ok			Agility:6
#G	Legs
	Healing and Spell Damage +13/Intellect +15	20.5	ok			SpellPower:13|Intellect:15
	Reinforced Armor +40/+5 Stamina		ok			Armor:40|Stamina:5
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Agility +7		ok			Agility:7
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	Off-hand
	Blocking +2%		ok			
	Stamina +7		ok			Stamina:7
]] },
  { key = "c4", name = "Tank", host = "bear", w = { ["AP"] = 1, ["Strength"] = 2.15, ["Agility"] = 1.3, ["Intellect"] = 0.06, ["Crit"] = 24.9, ["Haste"] = 21.06, ["WSkill"] = 18.47, ["Armor Pen"] = 0.49, ["SpellPower"] = 0.52, ["SpellDmg"] = 0.52, ["Nature"] = 0.39, ["Fire"] = 0.14, ["SpellCrit"] = 2.82, ["SpellHit"] = 6.3, ["WDPS"] = 14, ["OHDPS"] = 7, ["Stamina"] = 2.2, ["Armor"] = 0.1, ["Defense"] = 1.0, ["Dodge"] = 15, ["Block"] = 8, ["BlockValue"] = 0.5 }, wsrc = "Wildpants, spellhance tank sim (threat, not survival; OctoWoW Hub); Kings taken out (÷ 1.1, rule 22, estimated, 10 Dec); weapon DPS = 14 attack power (off hand 7; round C, 10 Dec, estimated); tank stats added 15 Dec like Paladin Protection (Stamina 2.2, Armor 0.1, Defense 1.0, Dodge 15, Block 8, BlockValue 0.5; no Parry), Geo's go (estimated)", sheet = [[
#S	Head	1
18817		184.14	ok		mc										
83565		178.1	ok		rep										
47136		177.73	ok		bwl										
60007		168.51	ok		kara10										
47120		155.66	ok		mc										
60357		149.4	pvp		pvp	p									
19875		143.14	ok		zg										
13359		139.0	ok		dungeon										
60573		131.61	ok		dungeon										
61053		127.99	ok		dungeon										
47128		122.58	ok		mc										
2245		118.2	ok		rare										
12636		115.0	ok		crafted										
16947		108.96	ok		ony										
22013		106.92	ok		dungeon										
11729		104.7	ok		dungeon										
12953		104.2	ok		dungeon										
83258		104.2	ok		rare										
16677		100.3	ok		dungeon										
18546		98.42	ok		world										
16842		94.72	ok		mc										
47144		91.12	ok		bwl										
82952		89.8	ok		dungeon										
22097		87.26	ok		dungeon										
55526		86.56	ok		crafted										
83443		78.09	ok		dungeon										
18870		76.0	ok		mc										
55054		75.32	ok		rep										
16667		74.73	ok		dungeon										
60566		60.1	ok		dungeon										
18319		58.7	ok		dungeon										
10833		28.72	ok		dungeon										
#R
#S	Neck	1
18205		92.0	ok		ony										
22659		81.3	ok		rep										
19383		78.0	ok		bwl										
17065		70.95	ok		mc										
19491		68.2	ok		rep										
19856		64.9	ok		zg										
18404		60.3	ok		ony										
83458		60.0	ok		dungeon										
61012		57.84	ok		rep										
81263		53.2	ok		mc										
20695		53.0	ok		rare										
17782		52.05	ok		mc										
17044		52.0	ok		dungeon										
19095		51.0	ok	H	rep										
19097		51.0	ok	A	rep										
12059		50.9	ok		dungeon										
17109		49.78	ok		mc										
17111		47.7	ok		world										
11933		47.4	ok		dungeon										
19534		47.2	pvp		pvp	p									
19538		47.2	pvp	A	pvp	p									
61029		46.1	ok		dungeon										
60997		45.96	ok		dungeon										
11755		43.3	ok		dungeon										
56072		42.12	ok		crafted										
19871		41.6	ok		zg										
19876		39.14	ok		zg										
19377		39.0	ok		bwl										
61270		37.96	ok		kara10										
55496		37.4	ok		world										
60569		36.7	ok		dungeon										
60348		36.4	ok		dungeon										
19426		35.64	ok		rep										
22657		35.26	ok		rep										
18814		33.5	ok		mc										
13177		31.9	ok		dungeon										
22403		29.06	ok		dungeon										
33143		28.55	ok		rep										
19371		27.48	ok		bwl										
12103		26.64	ok		dungeon										
18381		26.5	ok		dungeon										
56063		26.4	ok		crafted										
60460		25.8	ok		dungeon										
13091		25.4	ok		rare										
1443		24.4	ok		rare										
60996		23.88	ok		dungeon										
19096		22.6	ok	H	rep										
19098		22.6	ok	A	rep										
18289		22.39	ok		dungeon										
61703		22.0	ok		dungeon										
16309		22.0	ok		dungeon										
81374		21.84	ok		rare										
22327		20.34	ok		dungeon										
18340		19.8	ok		dungeon										
22340		19.5	ok		dungeon										
13141		18.44	ok		dungeon										
18691		18.02	ok		dungeon										
18678		17.9	ok		rep										
13212		15.4	ok		dungeon										
18397		13.8	ok		dungeon										
19885		11.66	ok		zg										
19923		11.44	ok		zg										
23125		11.44	ok		dungeon										
20685		11.36	ok		rep										
13960		11.3	ok		dungeon										
80853		7.41	ok		rep										
51045		6.78	ok		dungeon										
60735		6.14	ok		dungeon										
58221		3.66	ok		rep										
60412		3.54	ok		dungeon										
18317		3.24	ok		dungeon										
14558		0.84	ok		rare										
60463		0.72	ok		dungeon										
61015		0.6	ok		dungeon										
60497		0.48	ok		dungeon										
83274		0.48	ok		rare										
#R
#S	Shoulders	1
47137		160.51	ok		bwl										
60009		129.01	ok		kara10										
19373		118.3	ok		bwl										
47121		112.69	ok		mc										
22016		109.7	ok		dungeon										
20158		107.58	ok	H	pvp										
61756		105.15	ok		dungeon										
81264		104.84	ok		mc										
60356		99.14	pvp		pvp	p									
60792		98.0	ok		dungeon										
20203		87.12	ok	H	pvp										
15051		86.4	ok		dungeon										
47129		83.46	ok		mc										
16945		82.98	ok		bwl										
19691		81.8	ok		rep										
18829		80.42	ok		mc										
16988		79.72	ok		dungeon										
22212		79.3	ok		dungeon										
16679		78.72	ok		dungeon										
16844		75.9	ok		mc										
61017		75.4	ok		dungeon										
18742		75.0	ok		dungeon										
47145		74.92	ok		bwl										
18686		72.44	ok		dungeon										
16669		71.2	ok		dungeon										
22101		67.74	ok		dungeon										
60727		62.92	ok		rep										
18494		58.56	ok		dungeon										
11722		49.4	ok		dungeon										
14548		45.54	ok		dungeon										
13133		38.84	ok		rare										
15049		35.54	ok		crafted										
11842		33.24	ok		dungeon										
20680		29.8	ok		rep										
12588		27.8	ok		dungeon										
#R
#S	Cloak	1
20691		98.58	ok		rep										
17102		87.06	ok		mc										
19398		86.6	ok		bwl										
17107		84.35	ok		mc										
20068		79.8	ok	H	pvp										
20073		79.8	ok	A	pvp										
61010		78.16	ok		rep										
19386		75.5	ok		bwl										
55040		75.46	ok		rep										
18204		74.0	ok		world										
22712		72.4	ok		zg										
18541		71.8	ok		world										
19436		69.4	ok		bwl										
58258		69.3	ok		rep										
23127		63.2	ok		dungeon										
80506		62.13	ok		rep										
80606		62.13	ok		rep										
18689		61.4	ok		dungeon										
13397		60.55	ok		dungeon										
22337		56.45	ok		dungeon										
13203		53.3	ok		dungeon										
19083		52.5	ok	H	rep										
19084		52.5	ok	A	rep										
61249		52.4	ok		kara10										
19888		51.0	ok		zg										
11930		48.6	ok		dungeon										
18734		48.0	ok		dungeon										
18328		47.55	ok		dungeon										
19378		46.82	ok		bwl										
22658		45.7	ok		crafted										
33129		44.56	ok		rep										
18511		44.5	ok		dungeon										
18495		44.5	ok		dungeon										
13340		44.0	ok		dungeon										
19907		43.7	ok		zg										
55056		43.62	ok		rep										
81122		42.66	ok		dungeon										
20219		42.0	ok		dungeon										
22269		42.0	ok		dungeon										
17078		39.22	ok		ony										
55534		38.4	ok		crafted										
80759		38.4	ok		dungeon										
61261		37.8	ok		kara10										
18811		36.36	ok		mc										
19085		35.78	ok	H	rep										
19086		35.78	ok	A	rep										
22330		33.26	ok		dungeon										
12551		32.2	ok		dungeon										
81373		31.28	ok		rare										
22711		30.32	ok		zg										
18208		30.18	ok		world										
12552		30.0	ok		dungeon										
19430		28.58	ok		bwl										
60804		28.0	ok		dungeon										
17061		26.4	ok		dungeon										
18413		26.4	ok		dungeon										
20697		26.14	ok		rare										
58224		25.28	ok		rep										
18509		24.92	ok		dungeon										
61018		24.6	ok		dungeon										
19857		24.06	ok		zg										
21187		23.9	ok		rep										
13122		23.4	ok		rare										
18510		23.0	ok		dungeon										
13376		20.56	ok		dungeon										
18389		20.46	ok		dungeon										
15138		19.7	ok		ony										
14134		19.3	ok		crafted										
19870		18.56	ok		zg										
61593		18.3	ok		dungeon										
22660		18.1	ok		rep										
58208		16.24	ok		mc										
50430		13.72	ok		dungeon										
83465		12.92	ok		dungeon										
61544		11.48	ok		rare										
83456		8.12	ok		dungeon										
18496		7.72	ok		dungeon										
20218		7.5	ok		dungeon										
51048		7.1	ok		dungeon										
13007		7.04	ok		rare										
60549		6.92	ok		dungeon										
60500		5.36	ok		dungeon										
12968		5.22	ok		dungeon										
3475		5.0	ok		rare										
18743		4.62	ok		dungeon										
18382		4.4	ok		dungeon										
12905		4.3	ok		dungeon										
#R
#S	Chest	1
47138		217.1	ok		bwl										
60008		199.21	ok		kara10										
61275		194.5	ok		kara10										
47122		170.52	ok		mc										
19904		167.2	ok		zg										
11726		161.45	ok		dungeon										
33126		157.4	ok		rep										
60574		150.92	ok		dungeon										
22664		143.4	ok		crafted										
60355		140.96	pvp		pvp	p									
18530		133.68	ok		dungeon										
22060		132.08	ok		dungeon										
47130		130.3	ok		mc										
19690		128.2	ok		rep										
11820		124.4	ok		dungeon										
14611		119.4	ok		dungeon										
11926		118.4	ok		dungeon										
83462		118.2	ok		dungeon										
80622		117.08	ok		rep										
13090		116.94	ok		dungeon										
16950		113.8	ok		bwl										
16674		111.03	ok		dungeon										
60784		109.8	ok		rare										
65039		106.5	ok		dungeon										
19828		104.8	ok		zg										
15050		102.0	ok		dungeon										
20478		97.9	ok		rep										
20479		97.1	ok		rep										
20380		96.74	ok		rep										
83260		96.45	ok		rare										
22102		95.54	ok		dungeon										
81371		95.5	ok		rare										
14536		92.78	ok		dungeon										
16841		90.28	ok		mc										
12641		85.4	ok		dungeon										
47146		82.7	ok		bwl										
13123		75.1	ok		rare										
16666		66.8	ok		dungeon										
15048		45.98	ok		crafted										
#R
#S	Wrists	1
19582		92.94	pvp		pvp	p									
22665		91.5	ok		crafted										
47139		90.4	ok		bwl										
47123		84.63	ok		mc										
47131		80.62	ok		mc										
18812		69.06	ok		mc										
61280		68.95	ok		kara10										
18394		67.4	ok		dungeon										
19583		65.36	pvp		pvp	p									
16943		63.5	ok		bwl										
60354		61.08	pvp		pvp	p									
22011		58.32	ok		dungeon										
13135		57.47	ok		rare										
11679		55.5	ok		dungeon										
84604		54.61	ok		rep										
20476		53.7	ok		rep										
19830		51.02	ok		zg										
47147		50.48	ok		bwl										
16681		49.7	ok		dungeon										
22095		46.2	ok		dungeon										
83267		45.7	ok		rare										
16840		44.64	ok		mc										
18296		43.4	ok		dungeon										
13211		40.0	ok		dungeon										
13179		38.16	ok		dungeon										
60388		37.3	ok		rare										
20481		36.72	ok		rep										
58219		36.2	ok		rep										
18508		31.4	ok		dungeon										
16671		30.8	ok		dungeon										
13969		29.32	ok		dungeon										
61592		26.6	ok		dungeon										
81368		24.48	ok		rare										
61528		21.06	ok		rare										
20684		17.4	ok		rep										
11765		14.8	ok		dungeon										
#R
#S	Gloves	1
19143		119.6	ok		mc										
47140		161.41	ok		bwl										
61266		130.76	ok		kara10										
47124		125.78	ok		mc										
61274		118.2	ok		kara10										
20257		117.87	ok		zg										
60351		104.16	pvp		pvp	p									
22666		102.0	ok		crafted										
47132		100.38	ok		mc										
19692		99.1	ok		rep										
81019		98.2	ok		dungeon										
16948		97.02	ok		bwl										
19157		96.8	ok		rep										
22715		94.3	ok		zg										
14615		89.35	ok		dungeon										
60577		85.55	ok		dungeon										
22343		83.64	ok		dungeon										
80625		83.28	ok		rep										
22410		83.0	ok		dungeon										
20477		76.0	ok		rep										
61013		75.18	ok		rep										
11730		75.07	ok		dungeon										
22015		69.4	ok		dungeon										
47148		67.12	ok		bwl										
16839		65.48	ok		mc										
61050		62.24	ok		dungeon										
22099		61.54	ok		dungeon										
16676		60.34	ok		dungeon										
11814		59.36	ok		dungeon										
13344		54.08	ok		dungeon										
13244		53.8	ok		dungeon										
20480		51.74	ok		rep										
16672		50.55	ok		dungeon										
50191		48.32	ok		dungeon										
18527		41.18	ok		dungeon										
12632		30.41	ok		crafted										
13255		21.8	ok		dungeon										
#R
#S	Waist	1
19380		173.1	ok		bwl										
61758		149.02	ok		dungeon										
19393		142.42	ok		bwl										
61273		133.85	ok		kara10										
47141		125.5	ok		bwl										
20150		107.3	ok	H	pvp										
47125		103.84	ok		mc										
60350		96.06	pvp		pvp	p									
60576		93.71	ok		dungeon										
14614		86.34	ok		dungeon										
47133		86.16	ok		mc										
61041		80.56	ok		dungeon										
20195		80.34	ok	H	pvp										
19043		79.9	ok		rep										
22010		79.7	ok		dungeon										
22195		79.3	ok		rep										
16944		78.16	ok		bwl										
12634		77.1	ok		dungeon										
18393		77.04	ok		dungeon										
22207		70.56	ok		dungeon										
22242		70.1	ok		dungeon										
16989		66.68	ok		dungeon										
83273		66.4	ok		rare										
16680		65.39	ok		dungeon										
47149		64.0	ok		bwl										
55499		62.97	ok		world										
22098		62.96	ok		dungeon										
19088		62.62	ok	H	rep										
19092		62.62	ok	A	rep										
80624		61.7	ok		rep										
16838		57.08	ok		mc										
16673		52.87	ok		dungeon										
19829		51.6	ok		zg										
22232		47.5	ok		dungeon										
18721		45.72	ok		dungeon										
18676		45.13	ok		rep										
13950		43.52	ok		dungeon										
18104		41.2	ok		dungeon										
11783		20.2	ok		dungeon										
13387		20.2	ok		dungeon										
#R
#S	Legs	1
47142		180.27	ok		bwl										
47126		161.43	ok		mc										
22673		160.6	pvp	H	pvp	p									
22748		160.6	pvp	A	pvp	p									
47134		139.94	ok		mc										
22017		131.12	ok		dungeon										
65036		127.9	ok		dungeon										
19887		126.06	ok		zg										
22702		125.4	ok		dungeon										
60575		125.06	ok		dungeon										
12964		125.0	ok		dungeon										
61279		122.65	ok		kara10										
60352		122.56	pvp		pvp	p									
22690		120.6	ok		rep										
11728		120.6	ok		dungeon										
18524		120.28	ok		dungeon										
60503		117.4	ok		dungeon										
19433		116.2	ok		bwl										
19401		115.48	ok		bwl										
14612		115.45	ok		dungeon										
16946		113.88	ok		mc										
61054		113.66	ok		dungeon										
22676		112.06	pvp	H	pvp	p									
20260		109.27	ok		zg										
80626		105.56	ok		rep										
15052		103.6	ok		dungeon										
16678		91.4	ok		dungeon										
22100		88.96	ok		dungeon										
58243		86.86	ok		mc										
18378		85.32	ok		dungeon										
55529		84.5	ok		crafted										
16843		83.88	ok		mc										
47150		81.48	ok		bwl										
16668		81.4	ok		dungeon										
14522		77.2	ok		dungeon										
83470		74.76	ok		dungeon										
13130		64.2	ok		rare										
13383		57.1	ok		dungeon										
20668		56.9	ok		rep										
65006		52.92	ok		world										
20295		43.64	ok		crafted										
#R
#S	Boots	1
47143		146.39	ok		bwl										
33131		138.02	ok		rep										
19144		114.66	ok		mc										
47127		111.76	ok		mc										
60578		100.81	ok		dungeon										
55039		100.36	ok		rep										
58252		95.01	ok		rep										
61024		93.9	ok		dungeon										
16949		93.0	ok		bwl										
19048		93.0	ok		rep										
11731		92.9	ok		dungeon										
47151		92.68	ok		bwl										
61272		90.85	ok		kara10										
16984		89.4	ok		rep										
20154		87.3	ok	H	pvp										
18379		87.24	ok		dungeon										
60353		85.84	pvp		pvp	p									
80623		84.3	ok		rep										
47135		80.76	ok		mc										
13260		80.3	ok		dungeon										
60563		79.8	ok		dungeon										
14616		78.35	ok		dungeon										
22061		77.6	ok		dungeon										
19919		77.3	ok		zg										
18694		73.5	ok		dungeon										
20199		73.3	ok	H	pvp										
16675		71.1	ok		dungeon										
13402		70.96	ok		dungeon										
22096		70.08	ok		dungeon										
83455		69.3	ok		dungeon										
16837		68.32	ok		mc										
13284		66.1	ok		dungeon										
18047		62.1	ok		dungeon										
20262		56.54	ok		zg										
18318		55.64	ok		dungeon										
13967		50.7	ok		dungeon										
16670		35.7	ok		dungeon										
65015		32.88	ok		crafted										
#R
#S	Rings	2
19432		87.25	ok		bwl										
18821		83.25	ok		mc										
19376		79.8	ok		bwl										
19384		78.8	ok		bwl										
60366		72.35	pvp		pvp	p									
56062		71.7	ok		bwl										
22722		68.6	ok		zg										
56094		68.41	ok		dungeon										
2246		68.0	ok		rare										
19325		65.1	ok		rep										
19510		63.4	pvp	H	pvp	p									
19514		63.4	pvp		pvp	p									
60006		63.1	pvp		pvp	p									
19898		62.5	ok		zg										
18879		60.0	ok		mc										
19873		58.75	ok		zg										
18522		58.7	ok		dungeon										
20721		57.05	ok		rare										
13098		56.3	ok		dungeon										
83264		55.3	ok		rare										
19912		55.2	ok		zg										
61262		54.95	ok		kara10										
50189		54.5	ok		dungeon										
18813		53.7	ok		ony										
12548		53.2	ok		dungeon										
13373		52.0	ok		dungeon										
22331		48.45	ok		dungeon										
60695		48.3	ok		dungeon										
22255		46.05	ok		dungeon										
22680		44.6	ok		rep										
56065		44.45	ok		crafted										
60793		44.38	ok		dungeon										
81367		43.0	ok		rare										
55503		43.0	ok		world										
17063		42.8	ok		mc										
61004		41.72	ok		rep										
61034		40.05	ok		dungeon										
61533		40.0	ok		rare										
18701		39.3	ok		dungeon										
55259		39.1	ok		dungeon										
12544		39.0	ok		dungeon										
60561		38.7	ok		dungeon										
21182		37.8	ok		rep										
19403		37.74	ok		bwl										
60739		37.5	ok		dungeon										
22326		36.26	ok		dungeon										
19138		36.22	ok		mc										
19925		35.8	ok		zg										
61294		34.84	ok		kara10										
17110		34.74	ok		mc										
33123		34.7	ok		rep										
19893		34.62	ok		zg										
60499		34.4	ok		dungeon										
60334		34.3	ok		dungeon										
17045		33.6	ok		dungeon										
58209		33.0	ok		mc										
55359		32.8	ok		crafted										
11669		32.0	ok		dungeon										
58222		31.1	ok		rep										
19397		30.94	ok		bwl										
56031		30.82	ok		kara10										
20682		30.74	ok		rep										
22721		30.32	ok		zg										
18403		30.26	ok		ony										
22339		30.02	ok		dungeon										
61545		30.0	ok		rare										
61251		29.74	ok		kara10										
60505		29.26	ok		dungeon										
61051		28.6	ok		dungeon										
19518		28.12	pvp		pvp	p									
19522		28.12	pvp		pvp	p									
80760		28.0	ok		dungeon										
18543		27.8	ok		world										
61032		27.44	ok		dungeon										
60367		26.86	pvp		pvp	p									
19434		26.76	ok		bwl										
18399		26.5	ok		rep										
50192		26.4	ok		dungeon										
58227		26.0	ok		rep										
60465		25.8	ok		dungeon										
83468		25.42	ok		dungeon										
60547		24.5	ok		dungeon										
22681		22.6	ok		rep										
18022		22.6	ok		dungeon										
60368		22.3	pvp		pvp	p									
60005		22.28	pvp		pvp	p									
58256		22.0	ok		rep										
18315		22.0	ok		dungeon										
56059		21.32	ok		crafted										
19140		20.52	ok		mc										
19382		20.4	ok		bwl										
56067		19.84	ok		dungeon										
13392		19.62	ok		dungeon										
22433		19.54	ok		dungeon										
18500		19.5	ok		dungeon										
13283		18.32	ok		dungeon										
19920		18.2	ok		zg										
22257		18.08	ok		dungeon										
21189		17.6	ok		rep										
19147		17.16	ok		mc										
41062		17.15	ok		rare										
18395		16.12	ok		dungeon										
13096		16.0	ok		rare										
22334		15.82	ok		dungeon										
55263		15.6	ok		crafted										
60622		15.22	ok		dungeon										
61588		13.58	ok		rare										
81379		11.28	ok		rare										
56032		10.12	ok		mc										
13001		9.78	ok		rare										
12543		9.78	ok		dungeon										
12545		9.78	ok		dungeon										
18398		9.22	ok		rep										
56093		8.19	ok		crafted										
60665		7.68	ok		dungeon										
19905		7.08	ok		zg										
60415		5.72	ok		dungeon										
12926		3.36	ok		dungeon										
60389		3.3	ok		rare										
21179		3.3	ok		rep										
33154		3.22	ok		ony										
18103		2.82	ok		dungeon										
13345		1.02	ok		dungeon										
56066		0.96	ok		dungeon										
19863		0.72	ok		zg										
60459		0.72	ok		dungeon										
55360		0.66	ok		crafted										
60725		0.6	ok		rep										
18314		0.6	ok		dungeon										
18684		0.42	ok		dungeon										
#R
#S	Trinkets	2
19406		71.0	ok		bwl										
19431		65.0	ok		bwl										
60501		63.18	ok		dungeon										
61816		62.0	ok		kara10										
60559		59.46	ok		dungeon										
61299		57.12	ok		kara10										
55364		50.5	ok		crafted										
13965		49.8	ok		dungeon										
55363		45.26	ok		crafted										
19379		35.48	ok		bwl										
17082		35.2	ok		mc										
60464		35.16	ok		dungeon										
18537		34.0	ok		dungeon										
33081		33.0	ok		bwl										
13966		33.0	ok		dungeon										
60461		31.68	ok		dungeon										
18370		30.0	ok		dungeon										
17904		30.0	ok	A	rep										
17909		30.0	ok	H	rep										
58238		26.4	ok		mc										
61263		24.5	ok		kara10										
11815		20.0	ok		dungeon										
61450		19.82	ok		kara10										
61014		18.26	ok		dungeon										
83563		16.64	ok		rep										
55501		15.6	ok		world										
61700		15.6	ok		dungeon										
12930		15.08	ok		dungeon										
17902		15.0	ok	A	rep										
17903		15.0	ok	A	rep										
17907		15.0	ok	H	rep										
17908		15.0	ok	H	rep										
19024		15.0	ok		rep										
61059		14.5	ok		dungeon										
61564		13.2	ok		dungeon										
20071		13.2	ok	A	pvp										
20072		13.2	ok	H	pvp										
60551		11.94	ok		dungeon										
81364		8.92	ok		rare										
18406		7.0	ok		ony										
11810		7.0	ok		dungeon										
60570		6.5	ok		dungeon										
61563		6.3	ok		dungeon										
11832		6.24	ok		dungeon										
13968		5.64	ok		dungeon										
17064		0.96	ok		ony										
33149		0.0	ok		ony										
19950		0.0	ok		zg										
61451		0.0	ok		kara10										
58211		0.0	ok		mc										
11819		0.0	ok		dungeon										
#R
#S	2H Weapon	1
19353		1119.75	ok		bwl										
19357		1205.21	ok		bwl										
17104		1098.6	ok		mc										
19358		1087.65	ok		bwl										
19354		1055.7	ok		bwl										
61277		1015.15	ok		kara10										
19944		989.55	ok		zg										
19323		983.25	ok		rep										
19356		956.46	ok		bwl										
33152		931.3	ok		ony										
18538		928.7	ok		dungeon										
19355		928.42	ok		bwl										
55504		921.65	ok		world										
84603		907.47	ok		rep										
21188		902.84	ok		rep										
17073		898.4	ok		mc										
20069		896.6	ok	A	pvp										
20220		896.6	ok	H	pvp										
19900		890.62	ok		zg										
18803		886.64	ok		mc										
61185		878.12	ok		kara10										
61264		877.7	ok		kara10										
33075		874.48	ok		bwl										
80531		872.3	ok		rep										
80547		872.3	ok		rep										
80631		872.3	ok		rep										
80634		872.3	ok		rep										
61454		871.78	ok		kara10										
83440		868.75	ok		dungeon										
18842		867.02	ok		mc										
61044		865.6	ok		dungeon										
61030		852.9	ok		dungeon										
55365		844.7	ok		crafted										
12784		843.8	ok		dungeon										
19101		842.16	ok		rep										
19102		842.16	ok		rep										
55060		840.96	ok		rep										
33148		839.0	ok		rep										
20696		837.4	ok		rare										
19884		834.64	ok		zg										
18759		832.6	ok		dungeon										
61031		828.1	ok		dungeon										
61532		765.0	ok		rare										
83262		820.02	ok		rare										
19566		819.44	pvp		pvp	p									
19570		819.44	pvp		pvp	p									
17113		816.48	ok		world										
80542		812.12	ok		rep										
80642		812.12	ok		rep										
60383		811.32	ok		rare										
19909		811.14	ok		zg										
20258		810.6	ok		zg										
944		810.04	ok		rare										
13167		808.35	ok		dungeon										
13372		808.35	ok		dungeon										
18531		801.4	ok		dungeon										
22335		799.9	ok		dungeon										
80541		798.36	ok		rep										
80641		798.36	ok		rep										
81375		798.22	ok		rare										
18534		794.42	ok		dungeon										
55037		791.7	ok		rep										
22333		786.94	ok		dungeon										
12796		785.45	ok		dungeon										
18717		778.16	ok		dungeon										
22394		777.3	ok		dungeon										
18324		776.6	ok		dungeon										
13047		772.1	ok		rare										
83471		768.28	ok		dungeon										
60418		767.92	ok		dungeon										
11931		767.9	ok		dungeon										
13003		765.1	ok		rare										
13161		764.58	ok		dungeon										
55366		759.78	ok		crafted										
22208		759.22	ok		dungeon										
61567		758.3	ok		dungeon										
13249		757.0	ok		dungeon										
23124		755.7	ok		dungeon										
11816		755.65	ok		dungeon										
20654		751.02	ok		rep										
13000		743.5	ok		rare										
33140		742.8	ok		rep										
11921		737.4	ok		dungeon										
60333		736.2	ok		dungeon										
12532		719.82	ok		dungeon										
12776		714.8	ok		dungeon										
18311		713.08	ok		dungeon										
11803		703.5	ok		dungeon										
60546		696.46	ok		dungeon										
18420		89.4	ok		dungeon										
60347		27.8	ok		dungeon										
15854		0.72	ok		dungeon										
#R
#S	1H Weapon	1
19363		960.7	ok		bwl										
19346		850.5	ok		bwl										
19360		940.36	ok		bwl										
19335		838.75	ok		bwl										
19365		870.45	ok		bwl										
19362		771.35	ok		bwl										
18805		801.7	ok		mc										
55041		750.15	ok		rep										
19859		748.7	ok		zg										
19170		742.2	ok		dungeon										
55494		717.9	ok		world										
19896		711.5	ok		zg										
19542		704.2	pvp		pvp	p									
19546		704.2	pvp	A	pvp	p									
81260		702.5	ok		mc										
61001		665.2	ok		rep										
81003		625.8	ok		zg										
17016		697.45	ok		dungeon										
58257		691.6	ok		rep										
84600		683.8	ok		rep										
19903		680.76	ok		zg										
18203		677.2	ok		mc										
61452		673.16	ok		kara10										
22384		664.7	ok		crafted										
17105		664.16	ok		mc										
61295		658.9	ok		kara10										
61063		647.6	ok		dungeon										
20070		646.22	ok	A	pvp										
20214		646.22	ok	H	pvp										
61046		643.9	ok		dungeon										
61278		643.3	ok		kara10										
19347		641.9	ok		bwl										
18498		585.75	ok		dungeon										
18878		640.52	ok		mc										
80528		636.4	ok		rep										
80530		636.4	ok		rep										
80533		636.4	ok		rep										
80628		636.4	ok		rep										
80630		636.4	ok		rep										
80633		636.4	ok		rep										
19908		597.8	ok		zg										
19921		597.8	ok		zg										
60410		634.74	ok		dungeon										
83446		631.7	ok		dungeon										
2243		630.78	ok		rare										
19103		628.65	ok		rep										
19104		628.65	ok		rep										
83445		628.25	ok		dungeon										
80635		627.8	ok		rep										
60416		623.9	ok		dungeon										
18376		621.05	ok		dungeon										
13006		616.1	ok		rare										
12783		614.5	ok		dungeon										
5267		613.2	ok		rare										
61022		611.46	ok		dungeon										
33130		609.66	ok		rep										
19099		608.0	ok		rep										
19100		608.0	ok		rep										
22688		605.36	ok		rep										
18683		604.25	ok		dungeon										
20720		604.08	ok		rare										
61255		603.87	ok		kara10										
13368		599.8	ok		dungeon										
20675		599.2	ok		rep										
22404		599.2	ok		dungeon										
22713		598.48	ok		zg										
17070		598.22	ok		world										
18737		596.3	ok		dungeon										
19890		596.16	ok		zg										
13360		593.96	ok		dungeon										
20666		593.56	ok		rep										
60806		593.25	ok		dungeon										
61541		592.8	ok		rare										
80532		589.44	ok		rep										
80632		589.44	ok		rep										
13015		589.35	ok		rare										
22322		589.1	ok		dungeon										
61566		588.15	ok		dungeon										
20657		588.0	ok		rep										
81360		587.72	ok		rare										
22317		586.35	ok		dungeon										
80529		582.06	ok		rep										
80629		582.06	ok		rep										
13964		576.16	ok		dungeon										
60543		516.53	ok		dungeon										
13204		570.95	ok		dungeon										
58216		569.2	ok		rep										
24222		560.6	ok		rare										
18044		559.3	ok		dungeon										
18048		559.18	ok		dungeon										
11922		557.32	ok		dungeon										
60565		554.05	ok		dungeon										
18671		553.95	ok		rep										
18321		549.38	ok		dungeon										
81372		549.3	ok		rare										
11702		547.0	ok		dungeon										
11805		536.55	ok		dungeon										
12774		534.5	ok		crafted										
10837		532.3	ok		dungeon										
22266		527.68	ok		dungeon										
18491		11.36	ok		dungeon										
60696		6.78	ok		dungeon										
#R
#S	Off-hand	1
19349		383.4	ok		bwl										
33155		379.1	ok		ony										
33135		347.5	ok		rep										
20688		344.8	ok		rep										
33073		334.24	ok		bwl										
17106		328.72	ok		mc										
17066		326.4	ok		mc										
19348		325.2	ok		bwl										
58242		323.5	ok		mc										
19862		319.0	ok		zg										
19321		315.3	ok		rep										
18168		301.0	ok		mc										
40003		295.5	ok		dungeon										
61276		294.9	ok		kara10										
58233		294.1	ok		rep										
61009		291.4	ok		rep										
83444		290.15	ok		dungeon										
55498		287.18	ok		world										
19915		286.24	ok		zg										
18756		281.3	ok		dungeon										
80543		279.9	ok		rep										
80643		279.9	ok		rep										
60726		279.1	ok		rep										
61028		270.12	ok		dungeon										
23139		267.1	ok		dungeon										
18673		261.3	ok		rep										
18696		261.2	ok		dungeon										
22336		261.1	ok		dungeon										
12602		260.7	ok		dungeon										
18499		256.6	ok		dungeon										
13529		249.9	ok		dungeon										
18485		248.54	ok		dungeon										
14528		247.72	ok		dungeon										
10835		247.02	ok		dungeon										
1168		245.6	ok		rare										
11785		239.4	ok		dungeon										
13083		238.34	ok		rare										
13243		231.6	ok		dungeon										
13205		228.8	ok		dungeon										
13375		224.7	ok		dungeon										
60431		92.07	ok		dungeon										
13385		45.68	ok		dungeon										
19142		41.96	ok		mc										
55244		39.05	ok		crafted										
58213		37.28	ok		mc										
19366		36.0	ok		bwl										
19891		33.92	ok		zg										
61055		33.2	ok		dungeon										
23156		31.86	ok		dungeon										
61268		30.26	ok		kara10										
55361		28.66	ok		crafted										
22253		22.98	ok		dungeon										
17067		22.9	ok		ony										
15805		22.66	ok		dungeon										
19922		20.42	ok		zg										
60387		19.5	ok		rare										
13353		18.5	ok		dungeon										
55362		17.96	ok		rep										
19315		17.16	ok		rep										
18695		14.22	ok		dungeon										
22329		13.8	ok		dungeon										
18536		13.62	ok		dungeon										
13261		11.96	ok		dungeon										
11928		11.3	ok		dungeon										
22319		9.1	ok		dungeon										
80539		8.4	ok		rep										
80639		8.4	ok		rep										
60417		8.28	ok		dungeon										
19311		5.6	ok		rep										
81125		2.72	ok		dungeon										
61025		2.24	ok		dungeon										
83261		1.6	ok		rare										
80540		0.72	ok		rep										
80640		0.72	ok		rep										
83453		0.72	ok		dungeon										
21185		0.6	ok		rep										
19310		0.54	ok		rep										
55038		0.54	ok		rep										
60803		0.3	ok		dungeon										
4696		0.3	ok		rare										
#R
#S	Relic	1
33089		69.2	ok		ony										
23199		30.83	ok		rare										
22395		6.62	ok		dungeon										
61292		5.57	ok		kara10										
33090		0.0	ok		bwl										
33132		0.0	ok		rep										
58241		0.0	ok		mc										
23200		0.0	ok		dungeon										
61698		0.0	ok		dungeon										
61547		0.0	ok		rare										
22345		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	+1% Haste	21.06	ok			Haste:1
	Healing and Spell Damage +13/Intellect +15	7.66	ok			SpellPower:13|Intellect:15
#G	Neck/Ring
	+6 Strength	12.9	ok			Strength:6
	All Stats +3	17.13	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+6 Agility	7.8	ok			Agility:6
	Healing +12		ok			Healing:12
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	42.12	ok			Haste:2
#G	Cloak
	Agility +3	3.9	ok			Agility:3
	Armor +70	7.0	ok			Armor:70
#G	Chest
	All Stats +2	11.42	ok			Strength:2|Agility:2|Stamina:2|Intellect:2|Spirit:2
	+9 Damage and Healing Spells	4.68	ok			SpellPower:9
#G	Wrists
	Strength +9	19.35	ok			Strength:9
	Strength +7	15.05	ok			Strength:7
	Spell Damage +12	6.24	ok			SpellPower:12
#G	Gloves
	Attack Speed +1%	21.06	ok			Haste:1
	Reinforced Armor +40/+5 Stamina	15.0	ok			Armor:40|Stamina:5
#G	Waist
	+6 Agility	7.8	ok			Agility:6
#G	Legs
	Healing and Spell Damage +13/Intellect +15	7.66	ok			SpellPower:13|Intellect:15
	Reinforced Armor +40/+5 Stamina	15.0	ok			Armor:40|Stamina:5
#G	Boots
	Agility +7	9.1	ok			Agility:7
	+9 Damage and Healing Spells	4.68	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	15.6	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	15.6	ok			SpellPower:30
#G	Off-hand
	Blocking +2%		ok			
	Stamina +7	15.4	ok			Stamina:7
]] },
}, sets = [[
#X	c_augur_s_regalia	Augur's Regalia	ZG		2,3,5	5	T	zg
#I	19956		Trinket	
#I	19830		Wrist	
#I	19829		Waist	
#I	19828		Chest	
#X	c_battlegear_of_the_ten_storms	Battlegear of the Ten Storms	T2		3,5,8	8	T	bwl
#I	47136		Head	
#I	47137		Shoulder	
#I	47138		Chest	
#I	47139		Wrist	
#I	47140		Hands	
#I	47141		Waist	
#I	47142		Legs	
#I	47143		Feet	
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
#X	c_blue_dragon_mail	Blue Dragon Mail	Crafted		2,3,4	4	T	crafted
#I	15048		Chest	
#I	20295		Legs	
#I	15049		Shoulder	
#I	65015		Feet	
#X	c_earthfury_battlegear	Earthfury Battlegear	T1		3,5,8	8	T	mc
#I	47120		Head	
#I	47121		Shoulder	
#I	47122		Chest	
#I	47123		Wrist	
#I	47124		Hands	
#I	47125		Waist	
#I	47126		Legs	
#I	47127		Feet	
#X	c_earthfury_garb	Earthfury Garb	T1		3,5,8	8	T	mc
#I	47129		Shoulder	
#I	47130		Chest	
#I	47131		Wrist	
#I	47132		Hands	
#I	47133		Waist	
#I	47134		Legs	
#I	47135		Feet	
#X	c_fall_of_the_prophet	Fall of the Prophet	AQ40		2,3	3		aq40
#I	21705		Feet	
#I	21890		Hands	
#X	c_garb_of_the_ten_storms	Garb of the Ten Storms	T2		3,5,8	8	T	bwl
#I	16943		Wrist	
#I	16950		Chest	
#I	16945		Shoulder	
#I	16948		Hands	
#I	16949		Feet	
#I	16947		Head	
#I	16946		Legs	
#X	c_garb_of_the_undead_slayer	Garb of the Undead Slayer	Not out		3	3		soon
#I	23088		Chest	
#I	23092		Wrist	
#X	c_gift_of_the_gathering_storm	Gift of the Gathering Storm	AQ20		2,3	3		aq20
#I	21400		Back	
#X	c_hateforge_armor	Hateforge Armor	Crafted		2,4,6	6	T	crafted
#I	60573		Head	
#I	60574		Chest	
#I	60575		Legs	
#I	60576		Waist	
#I	60577		Hands	
#I	60578		Feet	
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
#X	c_red_dragon_mail	Red Dragon Mail	Crafted		2,3,4	4	T	crafted
#I	65000		Legs	
#I	65001		Shoulder	
#I	65002		Feet	
#I	15047		Chest	
#X	c_shard_of_the_gods	Shard of the Gods	T1		2	2	T	mc
#I	17082		Trinket	
#X	c_spirit_of_eskhandar	Spirit of Eskhandar	World		4	4	T	world
#I	18204		Back	
#I	18205		Neck	
#X	c_stormcaller_s_garb	Stormcaller's Garb	AQ40		3,5	5		aq40
#I	21373		Feet	
#I	21374		Chest	
#I	21375		Legs	
#I	21376		Shoulder	
#X	c_the_defiler_s_determination	The Defiler's Determination	PvP		2,3	3	T	pvp
#I	20158		Shoulder	
#I	20154		Feet	
#X	c_the_defiler_s_fortitude	The Defiler's Fortitude	PvP		2,3	3	T	pvp
#I	20199		Feet	
#I	20203		Shoulder	
#X	c_the_earthfury	The Earthfury	T1		3,5,8	8	T	mc
#I	16840		Wrist	
#I	16841		Chest	
#I	16844		Shoulder	
#I	16839		Hands	
#I	16842		Head	
#I	16843		Legs	
#X	c_the_earthshatterer	The Earthshatterer	T3		2,4,6,8	9		naxx
#I	22468		Feet	
#I	22470		Waist	
#I	22469		Hands	
#I	22465		Legs	
#I	22467		Shoulder	
#I	22464		Chest	
#I	22471		Wrist	
#I	23065		Finger	
#X	c_the_elements	The Elements	Dungeon		2,4,6,8	8	T	dungeon
#I	16670		Feet	
#I	16671		Wrist	
#I	16667		Head	
#I	16672		Hands	
#I	16668		Legs	
#I	16669		Shoulder	
#I	16666		Chest	
#X	c_the_five_thunders	The Five Thunders	Dungeon		2,4,6,8	8	T	dungeon
#I	22096		Feet	
#I	22097		Head	
#I	22098		Waist	
#I	22099		Hands	
#I	22100		Legs	
#I	22101		Shoulder	
#I	22102		Chest	
#X	c_the_gladiator	The Gladiator	Dungeon		2,3,4,5	5	T	dungeon
#I	11729		Head	
#I	11726		Chest	
#I	11728		Legs	
#I	11731		Feet	
#I	11730		Hands	
#X	c_the_ten_storms	The Ten Storms	T2		3,5,8	8	T	bwl
#I	47145		Shoulder	
#I	47146		Chest	
#I	47147		Wrist	
#I	47148		Hands	
#I	47149		Waist	
#I	47150		Legs	
#I	47151		Feet	
#X	c_towerforge_battlegear	Towerforge Battlegear	Crafted		2,3,4	4	T	crafted
#I	60007		Head	
#I	60008		Chest	
#I	60009		Shoulder	
#I	60010		Two-Hand	
#X	c_zanzil_s_concentration	Zanzil's Concentration	ZG		2	2	T	zg
#I	19905		Finger	
]], src = [[
944	Rare spawn	World drop
1168	Rare spawn	World drop
1443	Rare spawn	World drop
2243	Rare spawn	World drop
2245	Rare spawn	World drop
2246	Rare spawn	World drop
3475	Rare spawn	World drop
4696	Rare spawn	World drop
5267	Rare spawn	Crafted
10829	Sunken Temple	Sunken Temple
10833	Sunken Temple	Sunken Temple
10835	Sunken Temple	Sunken Temple
10837	Sunken Temple	Sunken Temple
11669	Blackrock Depths	Blackrock Depths
11677	Blackrock Depths	Blackrock Depths
11679	Blackrock Depths	Blackrock Depths
11702	Blackrock Depths	Blackrock Depths
11722	Blackrock Depths	Blackrock Depths
11726	Blackrock Depths	Blackrock Depths
11728	Blackrock Depths	Blackrock Depths
11729	Blackrock Depths	Blackrock Depths
11730	Blackrock Depths	Blackrock Depths
11731	Blackrock Depths	Blackrock Depths
11755	Blackrock Depths	Blackrock Depths
11765	Blackrock Depths	Blackrock Depths
11783	Blackrock Depths	Blackrock Depths
11785	Blackrock Depths	Blackrock Depths
11803	Blackrock Depths	Blackrock Depths
11805	Blackrock Depths	Blackrock Depths
11810	Blackrock Depths	Blackrock Depths
11812	Blackrock Depths	Blackrock Depths
11814	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11816	Blackrock Depths	Blackrock Depths
11819	Blackrock Depths	Blackrock Depths
11820	Blackrock Depths	Blackrock Depths
11832	Blackrock Depths	Blackrock Depths
11842	Blackrock Depths	Blackrock Depths
11921	Blackrock Depths	Blackrock Depths
11922	Blackrock Depths	Blackrock Depths
11923	Blackrock Depths	Blackrock Depths
11926	Blackrock Depths	Blackrock Depths
11928	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11931	Blackrock Depths	Blackrock Depths
11932	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
11935	Blackrock Depths	Blackrock Depths
12059	Quest	Quest
12103	Stratholme	Stratholme
12532	Blackrock Depths	Blackrock Depths
12543	Quest	Quest
12544	Quest	Quest
12545	Quest	Quest
12548	Quest	Quest
12551	Blackrock Depths	Blackrock Depths
12552	Blackrock Depths	Blackrock Depths
12588	UBRS	Upper Blackrock Spire
12602	UBRS	Upper Blackrock Spire
12608	LBRS	Lower Blackrock Spire
12632	Crafted	Crafted
12634	LBRS	Lower Blackrock Spire
12636	Crafted	Crafted
12641	Crafted	Crafted
12774	Crafted	Crafted
12776	Crafted	Crafted
12783	Crafted	Crafted
12784	Crafted	Crafted
12796	Crafted	Crafted
12905	UBRS	Upper Blackrock Spire
12926	UBRS	Upper Blackrock Spire
12929	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12945	Quest	Quest
12953	UBRS	Upper Blackrock Spire
12964	UBRS	Upper Blackrock Spire
12967	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
13002	Rare spawn	World drop
13003	Rare spawn	World drop
13006	Rare spawn	World drop
13007	Rare spawn	World drop
13015	Rare spawn	World drop
13028	Rare spawn	World drop
13047	Rare spawn	World drop
13083	Rare spawn	World drop
13090	UBRS	Upper Blackrock Spire
13091	Rare spawn	World drop
13096	Rare spawn	World drop
13098	UBRS	Upper Blackrock Spire
13122	Rare spawn	World drop
13123	Rare spawn	World drop
13130	Rare spawn	World drop
13133	Rare spawn	World drop
13135	Rare spawn	World drop
13141	UBRS	Upper Blackrock Spire
13161	LBRS	Lower Blackrock Spire
13167	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13178	LBRS	Lower Blackrock Spire
13179	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13204	LBRS	Lower Blackrock Spire
13205	LBRS	Lower Blackrock Spire
13211	LBRS	Lower Blackrock Spire
13212	LBRS	Lower Blackrock Spire
13243	Quest	Quest
13244	LBRS	Lower Blackrock Spire
13249	Quest	Quest
13255	LBRS	Lower Blackrock Spire
13260	UBRS	Upper Blackrock Spire
13261	LBRS	Lower Blackrock Spire
13283	LBRS	Lower Blackrock Spire
13284	LBRS	Lower Blackrock Spire
13340	Stratholme	Stratholme
13344	Stratholme	Stratholme
13345	Stratholme	Stratholme
13353	Stratholme	Stratholme
13359	Stratholme	Stratholme
13360	Stratholme	Stratholme
13368	Stratholme	Stratholme
13372	Stratholme	Stratholme
13373	Stratholme	Stratholme
13375	Stratholme	Stratholme
13376	Stratholme	Stratholme
13383	Stratholme	Stratholme
13385	Stratholme	Stratholme
13386	Stratholme	Stratholme
13387	Stratholme	Stratholme
13392	Stratholme	Stratholme
13397	Stratholme	Stratholme
13402	Stratholme	Stratholme
13529	Stratholme	Stratholme
13937	Scholomance	Scholomance
13950	Scholomance	Scholomance
13960	Scholomance	Scholomance
13964	Scholomance	Scholomance
13965	Quest	Quest
13966	Quest	Quest
13967	Scholomance	Scholomance
13968	Quest	Quest
13969	Scholomance	Scholomance
14002	Quest	Quest
14134	Crafted	Crafted
14522	Scholomance	Scholomance
14528	Scholomance	Scholomance
14536	Karazhan Crypt	Karazhan Crypt
14548	Scholomance	Scholomance
14558	Rare spawn	World drop
14611	Scholomance	Scholomance
14612	Scholomance	Scholomance
14614	Scholomance	Scholomance
14615	Scholomance	Scholomance
14616	Scholomance	Scholomance
15047	Crafted	Crafted
15048	Crafted	Crafted
15049	Crafted	Crafted
15050	Crafted	Crafted
15051	Crafted	Crafted
15052	Crafted	Crafted
15138	Ony	Crafted
15805	Quest	Quest
15854	Quest	Quest
16309	Quest	Quest
16666	UBRS	Upper Blackrock Spire
16667	Scholomance	Scholomance
16668	Stratholme	Stratholme
16669	UBRS	Upper Blackrock Spire
16670	LBRS	Lower Blackrock Spire
16671	Stratholme	Stratholme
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
16837	MC	Molten Core
16838	MC	Molten Core
16839	MC	Molten Core
16840	MC	Molten Core
16841	MC	Molten Core
16842	MC	Molten Core
16843	MC	Molten Core
16844	MC	Molten Core
16943	BWL	Blackwing Lair
16944	BWL	Blackwing Lair
16945	BWL	Blackwing Lair
16946	MC	Molten Core
16947	Ony	Onyxia's Lair
16948	BWL	Blackwing Lair
16949	BWL	Blackwing Lair
16950	BWL	Blackwing Lair
16984	Crafted	Crafted
16988	Crafted	Crafted
16989	Crafted	Crafted
17016	Crafted	Crafted
17044	Quest	Quest
17045	Quest	Quest
17061	Stratholme	Stratholme
17063	MC	Molten Core
17064	Ony	Onyxia's Lair
17065	MC	Molten Core
17066	MC	Molten Core
17067	Ony	Onyxia's Lair
17070	Azuregos	World boss
17073	MC	Molten Core
17078	Ony	Onyxia's Lair
17082	MC	Molten Core
17102	MC	Molten Core
17104	MC	Molten Core
17105	MC	Molten Core
17106	MC	Molten Core
17107	MC	Molten Core
17109	MC	Molten Core
17110	MC	Molten Core
17111	Lord Kazzak	World boss
17113	Lord Kazzak	World boss
17782	MC	Molten Core
17902	Stormpike Guard	Reputation
17903	Stormpike Guard	Reputation
17904	Stormpike Guard	Reputation
17907	Stormpike Guard	Reputation
17908	Stormpike Guard	Reputation
17909	Stormpike Guard	Reputation
18022	Quest	Quest
18044	Blackrock Depths	Blackrock Depths
18047	UBRS	Upper Blackrock Spire
18048	UBRS	Upper Blackrock Spire
18103	UBRS	Upper Blackrock Spire
18104	UBRS	Upper Blackrock Spire
18168	MC	Crafted
18202	Azuregos	World boss
18203	MC	Molten Core
18204	Lord Kazzak	World boss
18205	Ony	Onyxia's Lair
18208	Azuregos	World boss
18289	Dire Maul (East)	Dire Maul (East)
18296	Dire Maul (East)	Dire Maul (East)
18311	Dire Maul (East)	Dire Maul (East)
18314	Dire Maul (East)	Dire Maul (East)
18315	Dire Maul (East)	Dire Maul (East)
18317	Dire Maul (East)	Dire Maul (East)
18318	Dire Maul (East)	Dire Maul (East)
18319	Dire Maul (East)	Dire Maul (East)
18321	Dire Maul (East)	Dire Maul (East)
18324	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18340	Dire Maul (West)	Dire Maul (West)
18370	Dire Maul (West)	Dire Maul (West)
18371	Dire Maul (West)	Dire Maul (West)
18376	Dire Maul (West)	Dire Maul (West)
18378	Dire Maul (West)	Dire Maul (West)
18379	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18382	Dire Maul (West)	Dire Maul (West)
18389	Dire Maul (West)	Dire Maul (West)
18392	Dire Maul (West)	Dire Maul (West)
18393	Dire Maul (West)	Dire Maul (West)
18394	Dire Maul (West)	Dire Maul (West)
18395	Dire Maul (West)	Dire Maul (West)
18397	Dire Maul (West)	Dire Maul (West)
18398	Hydraxian Waterlords	Reputation
18399	Hydraxian Waterlords	Reputation
18403	Ony	Quest
18404	Ony	Quest
18406	Ony	Quest
18413	Crafted	Crafted
18420	Quest	Quest
18485	Dire Maul (North)	Dire Maul (North)
18491	Quest	Quest
18494	Dire Maul (North)	Dire Maul (North)
18495	Dire Maul (North)	Dire Maul (North)
18496	Dire Maul (North)	Dire Maul (North)
18498	Dire Maul (North)	Dire Maul (North)
18499	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18508	Crafted	Crafted
18509	Crafted	Crafted
18510	Crafted	Crafted
18511	Crafted	Crafted
18522	Dire Maul (North)	Dire Maul (North)
18523	Dire Maul (North)	Dire Maul (North)
18524	Dire Maul (North)	Dire Maul (North)
18527	Dire Maul (North)	Dire Maul (North)
18530	Dire Maul (North)	Dire Maul (North)
18531	Dire Maul (North)	Dire Maul (North)
18534	Dire Maul (North)	Dire Maul (North)
18536	Quest	Quest
18537	Dire Maul (North)	Dire Maul (North)
18538	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	World boss
18543	Lord Kazzak	World boss
18546	Lord Kazzak	World boss
18671	Elemental Invasion	Event
18673	Elemental Invasion	Event
18676	Elemental Invasion	Event
18678	Elemental Invasion	Event
18683	Scholomance	Scholomance
18684	Scholomance	Scholomance
18686	Scholomance	Scholomance
18689	Scholomance	Scholomance
18691	Scholomance	Scholomance
18694	Scholomance	Scholomance
18695	Scholomance	Scholomance
18696	Scholomance	Scholomance
18701	Karazhan Crypt	Karazhan Crypt
18717	Stratholme	Stratholme
18721	Stratholme	Stratholme
18723	Stratholme	Stratholme
18734	Stratholme	Stratholme
18737	Stratholme	Stratholme
18742	Stratholme	Stratholme
18743	Stratholme	Stratholme
18756	Dire Maul (West)	Dire Maul (West)
18759	Scholomance	Scholomance
18803	MC	Molten Core
18805	MC	Molten Core
18811	MC	Molten Core
18812	MC	Molten Core
18813	Ony	Onyxia's Lair
18814	MC	Molten Core
18817	MC	Molten Core
18821	MC	Molten Core
18829	MC	Molten Core
18842	MC	Molten Core
18870	MC	Molten Core
18878	MC	Molten Core
18879	MC	Molten Core
19024	Gurubashi Arena	Event
19043	Crafted	Crafted
19048	Crafted	Crafted
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19085	Stormpike Guard	Reputation
19086	Stormpike Guard	Reputation
19088	Stormpike Guard	Reputation
19092	Stormpike Guard	Reputation
19095	Stormpike Guard	Reputation
19096	Stormpike Guard	Reputation
19097	Stormpike Guard	Reputation
19098	Stormpike Guard	Reputation
19099	Stormpike Guard	Reputation
19100	Stormpike Guard	Reputation
19101	Stormpike Guard	Reputation
19102	Stormpike Guard	Reputation
19103	Stormpike Guard	Reputation
19104	Stormpike Guard	Reputation
19138	MC	Molten Core
19140	MC	Molten Core
19142	MC	Molten Core
19143	MC	Molten Core
19144	MC	Molten Core
19147	MC	Molten Core
19157	Crafted	Crafted
19170	Crafted	Crafted
19308	Stormpike Guard	Reputation
19310	Stormpike Guard	Reputation
19311	Stormpike Guard	Reputation
19312	Stormpike Guard	Reputation
19315	Stormpike Guard	Reputation
19321	Stormpike Guard	Reputation
19323	Stormpike Guard	Reputation
19325	Stormpike Guard	Reputation
19335	BWL	Blackwing Lair
19346	BWL	Blackwing Lair
19347	BWL	Blackwing Lair
19348	BWL	Blackwing Lair
19349	BWL	Blackwing Lair
19353	BWL	Blackwing Lair
19354	BWL	Blackwing Lair
19355	BWL	Blackwing Lair
19356	BWL	Blackwing Lair
19357	BWL	Blackwing Lair
19358	BWL	Blackwing Lair
19360	BWL	Blackwing Lair
19362	BWL	Blackwing Lair
19363	BWL	Blackwing Lair
19365	BWL	Blackwing Lair
19366	BWL	Quest
19371	BWL	Blackwing Lair
19373	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19378	BWL	Blackwing Lair
19379	BWL	Blackwing Lair
19380	BWL	Blackwing Lair
19382	BWL	Blackwing Lair
19383	BWL	Quest
19384	BWL	Quest
19386	BWL	Blackwing Lair
19393	BWL	Blackwing Lair
19395	BWL	Blackwing Lair
19397	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19401	BWL	Blackwing Lair
19403	BWL	Blackwing Lair
19406	BWL	Blackwing Lair
19426	Darkmoon Faire	Reputation
19430	BWL	Blackwing Lair
19431	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19433	BWL	Blackwing Lair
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
19542	Honor	PvP
19546	Honor	PvP
19566	Honor	PvP
19570	Honor	PvP
19582	Honor	PvP
19583	Honor	PvP
19690	Crafted	Crafted
19691	Crafted	Crafted
19692	Crafted	Crafted
19828	ZG	Zul'Gurub
19829	ZG	Zul'Gurub
19830	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
19859	ZG	Zul'Gurub
19862	ZG	Zul'Gurub
19863	ZG	Zul'Gurub
19870	ZG	Zul'Gurub
19871	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19875	ZG	Zul'Gurub
19876	ZG	Zul'Gurub
19884	ZG	Zul'Gurub
19885	ZG	Zul'Gurub
19887	ZG	Zul'Gurub
19888	ZG	Zul'Gurub
19890	ZG	Zul'Gurub
19891	ZG	Zul'Gurub
19893	ZG	Zul'Gurub
19896	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19900	ZG	Zul'Gurub
19903	ZG	Zul'Gurub
19904	ZG	Zul'Gurub
19905	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19908	ZG	Zul'Gurub
19909	ZG	Zul'Gurub
19912	ZG	Zul'Gurub
19915	ZG	Zul'Gurub
19919	ZG	Zul'Gurub
19920	ZG	Zul'Gurub
19921	ZG	Zul'Gurub
19922	ZG	Zul'Gurub
19923	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19944	ZG	Zul'Gurub
19950	ZG	Quest
19965	ZG	Zul'Gurub
20068	Honor	PvP
20069	Honor	PvP
20070	Honor	PvP
20071	Honor	PvP
20072	Honor	PvP
20073	Honor	PvP
20150	Honor	PvP
20154	Honor	PvP
20158	Honor	PvP
20195	Honor	PvP
20199	Honor	PvP
20203	Honor	PvP
20214	Honor	PvP
20218	Quest	Quest
20219	Quest	Quest
20220	Honor	PvP
20257	ZG	Zul'Gurub
20258	ZG	Zul'Gurub
20260	ZG	Zul'Gurub
20262	ZG	Zul'Gurub
20295	Crafted	Crafted
20296	Crafted	Crafted
20380	Crafted	Crafted
20476	Crafted	Crafted
20477	Crafted	Crafted
20478	Crafted	Crafted
20479	Crafted	Crafted
20480	Crafted	Crafted
20481	Crafted	Crafted
20654	Abyssal Council	Event
20657	Abyssal Council	Event
20666	Abyssal Council	Event
20668	Abyssal Council	Event
20675	Abyssal Council	Event
20680	Abyssal Council	Event
20682	Abyssal Council	Event
20684	Abyssal Council	Event
20685	Abyssal Council	Event
20688	Abyssal Council	Event
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20696	Rare spawn	World drop
20697	Rare spawn	World drop
20720	Rare spawn	World drop
20721	Rare spawn	World drop
21179	Cenarion Circle	Reputation
21182	Cenarion Circle	Reputation
21185	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21188	Cenarion Circle	Reputation
21189	Cenarion Circle	Reputation
22010	Quest	Quest upgrade
22011	Quest	Quest upgrade
22013	Quest	Quest upgrade
22015	Quest	Quest upgrade
22016	Quest	Quest upgrade
22017	Quest	Quest upgrade
22060	Quest	Quest upgrade
22061	Quest	Quest upgrade
22095	Quest	Quest upgrade
22096	Quest	Quest upgrade
22097	Quest	Quest upgrade
22098	Quest	Quest upgrade
22099	Quest	Quest upgrade
22100	Quest	Quest upgrade
22101	Quest	Quest upgrade
22102	Quest	Quest upgrade
22195	Crafted	Crafted
22207	Blackrock Depths	Blackrock Depths
22208	Blackrock Depths	Blackrock Depths
22212	Blackrock Depths	Blackrock Depths
22232	LBRS	Lower Blackrock Spire
22242	Blackrock Depths	Blackrock Depths
22253	UBRS	Upper Blackrock Spire
22255	Blackrock Depths	Blackrock Depths
22257	Blackrock Depths	Blackrock Depths
22266	Blackrock Depths	Blackrock Depths
22269	UBRS	Upper Blackrock Spire
22315	Dire Maul (East)	Dire Maul (East)
22317	Blackrock Depths	Blackrock Depths
22319	LBRS	Lower Blackrock Spire
22322	LBRS	Lower Blackrock Spire
22326	Scholomance	Scholomance
22327	Stratholme	Stratholme
22329	Stratholme	Stratholme
22330	Blackrock Depths	Blackrock Depths
22331	Scholomance	Scholomance
22333	Scholomance	Scholomance
22334	Stratholme	Stratholme
22335	UBRS	Upper Blackrock Spire
22336	UBRS	Upper Blackrock Spire
22337	UBRS	Upper Blackrock Spire
22339	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22343	UBRS	Upper Blackrock Spire
22345	Dire Maul (East)	Dire Maul (East)
22384	Crafted	Crafted
22394	Scholomance	Scholomance
22395	Blackrock Depths	Blackrock Depths
22403	Stratholme	Stratholme
22404	Stratholme	Stratholme
22406	Stratholme	Stratholme
22410	Stratholme	Stratholme
22433	Scholomance	Scholomance
22657	Argent Dawn	Reputation
22658	Crafted	Crafted
22659	Argent Dawn	Reputation
22660	Crafted	Crafted
22664	Crafted	Crafted
22665	Crafted	Crafted
22666	Crafted	Crafted
22673	Honor	PvP
22676	Honor	PvP
22680	Argent Dawn	Reputation
22681	Argent Dawn	Reputation
22688	Argent Dawn	Reputation
22690	Argent Dawn	Reputation
22702	Quest	Quest
22711	ZG	Zul'Gurub
22712	ZG	Zul'Gurub
22713	ZG	Zul'Gurub
22715	ZG	Zul'Gurub
22721	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22748	Honor	PvP
23124	Stratholme	Stratholme
23125	Stratholme	Stratholme
23127	Dire Maul (West)	Dire Maul (West)
23139	Scholomance	Scholomance
23156	Scholomance	Scholomance
23199	Rare spawn	World drop
23200	Scholomance	Scholomance
24222	Rare spawn	World drop
33073	BWL	Blackwing Lair
33075	BWL	Blackwing Lair
33081	BWL	Blackwing Lair
33089	Ony	Onyxia's Lair
33090	BWL	Blackwing Lair
33123	Earthen Ring	Reputation
33126	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33130	Earthen Ring	Reputation
33131	Earthen Ring	Reputation
33132	Earthen Ring	Reputation
33135	Crafted	Crafted
33140	Draenei Exiles	Reputation
33143	Draenei Exiles	Reputation
33148	Draenei Exiles	Reputation
33149	Ony	Onyxia's Lair
33152	Ony	Onyxia's Lair
33154	Ony	Onyxia's Lair
33155	Ony	Onyxia's Lair
40003	Stormwind Vault	Stormwind Vault
41062	Rare spawn	Rare spawn
47120	MC	Molten Core
47121	MC	Molten Core
47122	MC	Molten Core
47123	MC	Molten Core
47124	MC	Molten Core
47125	MC	Molten Core
47126	MC	Molten Core
47127	MC	Molten Core
47128	MC	Molten Core
47129	MC	Molten Core
47130	MC	Molten Core
47131	MC	Molten Core
47132	MC	Molten Core
47133	MC	Molten Core
47134	MC	Molten Core
47135	MC	Molten Core
47136	BWL	Blackwing Lair
47137	BWL	Blackwing Lair
47138	BWL	Blackwing Lair
47139	BWL	Blackwing Lair
47140	BWL	Blackwing Lair
47141	BWL	Blackwing Lair
47142	BWL	Blackwing Lair
47143	BWL	Blackwing Lair
47144	BWL	Blackwing Lair
47145	BWL	Blackwing Lair
47146	BWL	Blackwing Lair
47147	BWL	Blackwing Lair
47148	BWL	Blackwing Lair
47149	BWL	Blackwing Lair
47150	BWL	Blackwing Lair
47151	BWL	Blackwing Lair
50189	Karazhan Crypt	Karazhan Crypt
50191	Karazhan Crypt	Karazhan Crypt
50192	Karazhan Crypt	Karazhan Crypt
50430	The Black Morass	The Black Morass
51045	Hateforge Quarry	Hateforge Quarry
51048	Hateforge Quarry	Hateforge Quarry
55037	Wildhammer Clan	Reputation
55038	Wildhammer Clan	Reputation
55039	Wildhammer Clan	Reputation
55040	Wildhammer Clan	Reputation
55041	Wildhammer Clan	Reputation
55054	Crafted	Crafted
55056	Crafted	Crafted
55060	Crafted	Crafted
55133	Quest	Quest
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
55365	Crafted	Crafted
55366	Crafted	Crafted
55494	Cla'ckora	World boss
55496	Cla'ckora	World boss
55498	Cla'ckora	World boss
55499	Cla'ckora	World boss
55501	Cla'ckora	World boss
55503	Cla'ckora	World boss
55504	Cla'ckora	World boss
55526	Crafted	Crafted
55527	Crafted	Crafted
55528	Crafted	Crafted
55529	Crafted	Crafted
55534	Crafted	Crafted
56031	K10	Crafted
56032	MC	Crafted
56059	Crafted	Crafted
56062	BWL	Crafted
56063	Crafted	Crafted
56065	Crafted	Crafted
56066	Crafted	Crafted
56067	Crafted	Crafted
56072	Crafted	Crafted
56093	Crafted	Crafted
56094	Crafted	Crafted
58207	MC	Molten Core
58208	MC	Molten Core
58209	MC	Molten Core
58211	MC	Molten Core
58213	MC	Molten Core
58216	Thorium Brotherhood	Reputation
58219	Thorium Brotherhood	Reputation
58221	Thorium Brotherhood	Reputation
58222	Thorium Brotherhood	Reputation
58224	Thorium Brotherhood	Reputation
58227	Argent Dawn	Reputation
58231	Argent Dawn	Reputation
58233	Argent Dawn	Reputation
58238	MC	Molten Core
58241	MC	Molten Core
58242	MC	Molten Core
58243	MC	Molten Core
58252	Shen'dralar	Reputation
58254	Shen'dralar	Reputation
58256	Shen'dralar	Reputation
58257	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60004	Honor	PvP
60005	Honor	PvP
60006	Honor	PvP
60007	K10	Crafted
60008	K10	Crafted
60009	K10	Crafted
60333	Quest	Quest
60334	Quest	Quest
60347	Quest	Quest
60348	Quest	Quest
60350	Honor	PvP
60351	Honor	PvP
60352	Honor	PvP
60353	Honor	PvP
60354	Honor	PvP
60355	Honor	PvP
60356	Honor	PvP
60357	Honor	PvP
60366	Honor	PvP
60367	Honor	PvP
60368	Honor	PvP
60383	Rare spawn	Rare spawn
60387	Rare spawn	Rare spawn
60388	Rare spawn	Rare spawn
60389	Rare spawn	Rare spawn
60410	Stormwind Vault	Stormwind Vault
60412	Stormwind Vault	Stormwind Vault
60415	Stormwind Vault	Stormwind Vault
60416	Stormwind Vault	Stormwind Vault
60417	Stormwind Vault	Stormwind Vault
60418	Stormwind Vault	Stormwind Vault
60420	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60459	Quest	Quest
60460	Quest	Quest
60461	Quest	Quest
60463	Quest	Quest
60464	Quest	Quest
60465	Quest	Quest
60497	Quest	Quest
60499	Quest	Quest
60500	Stormwind Vault	Stormwind Vault
60501	Stormwind Vault	Stormwind Vault
60503	Stormwind Vault	Stormwind Vault
60505	Stormwind Vault	Stormwind Vault
60543	Hateforge Quarry	Hateforge Quarry
60546	Hateforge Quarry	Hateforge Quarry
60547	Hateforge Quarry	Hateforge Quarry
60549	Hateforge Quarry	Hateforge Quarry
60551	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60563	Hateforge Quarry	Hateforge Quarry
60564	Hateforge Quarry	Hateforge Quarry
60565	Hateforge Quarry	Hateforge Quarry
60566	Hateforge Quarry	Hateforge Quarry
60569	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60573	Crafted	Crafted
60574	Crafted	Crafted
60575	Crafted	Crafted
60576	Crafted	Crafted
60577	Crafted	Crafted
60578	Crafted	Crafted
60622	Quest	Quest
60665	Quest	Quest
60695	Quest	Quest
60696	Quest	Quest
60725	Dalaran	Reputation
60726	Dalaran	Reputation
60727	Dalaran	Reputation
60735	Quest	Quest
60739	Quest	Quest
60784	Rare spawn	World drop
60790	Karazhan Crypt	Karazhan Crypt
60792	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60798	Karazhan Crypt	Karazhan Crypt
60803	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60806	Karazhan Crypt	Karazhan Crypt
60809	Karazhan Crypt	Karazhan Crypt
60996	Quest	Quest
60997	Quest	Quest
61001	Wardens of Time	Reputation
61004	Wardens of Time	Reputation
61009	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61013	Wardens of Time	Reputation
61014	The Black Morass	The Black Morass
61015	The Black Morass	The Black Morass
61017	The Black Morass	The Black Morass
61018	The Black Morass	The Black Morass
61022	The Black Morass	The Black Morass
61024	The Black Morass	The Black Morass
61025	The Black Morass	The Black Morass
61028	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61030	The Black Morass	The Black Morass
61031	The Black Morass	The Black Morass
61032	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61041	The Black Morass	The Black Morass
61044	The Black Morass	The Black Morass
61046	The Black Morass	The Black Morass
61050	The Black Morass	The Black Morass
61051	The Black Morass	The Black Morass
61053	The Black Morass	The Black Morass
61054	The Black Morass	The Black Morass
61055	The Black Morass	The Black Morass
61059	The Black Morass	The Black Morass
61063	The Black Morass	The Black Morass
61185	K10	Crafted
61249	K10	Lower Karazhan Halls
61251	K10	Lower Karazhan Halls
61255	K10	Lower Karazhan Halls
61261	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61264	K10	Lower Karazhan Halls
61266	K10	Lower Karazhan Halls
61268	K10	Lower Karazhan Halls
61270	K10	Lower Karazhan Halls
61272	K10	Lower Karazhan Halls
61273	K10	Lower Karazhan Halls
61274	K10	Lower Karazhan Halls
61275	K10	Lower Karazhan Halls
61276	K10	Lower Karazhan Halls
61277	K10	Lower Karazhan Halls
61278	K10	Lower Karazhan Halls
61279	K10	Lower Karazhan Halls
61280	K10	Lower Karazhan Halls
61292	K10	Lower Karazhan Halls
61294	K10	Lower Karazhan Halls
61295	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61450	K10	Lower Karazhan Halls
61451	K10	Lower Karazhan Halls
61452	K10	Lower Karazhan Halls
61454	K10	Lower Karazhan Halls
61528	Rare spawn	Rare spawn
61531	Rare spawn	Rare spawn
61532	Rare spawn	Rare spawn
61533	Rare spawn	Rare spawn
61541	Rare spawn	Rare spawn
61544	Rare spawn	Rare spawn
61545	Rare spawn	Rare spawn
61547	Rare spawn	Rare spawn
61563	Stormwind Vault	Stormwind Vault
61564	The Black Morass	The Black Morass
61566	The Black Morass	The Black Morass
61567	The Black Morass	The Black Morass
61571	The Black Morass	The Black Morass
61588	Rare spawn	Rare spawn
61592	Stormwind Vault	Stormwind Vault
61593	Stormwind Vault	Stormwind Vault
61647	Quest	Quest
61698	The Black Morass	The Black Morass
61700	The Black Morass	The Black Morass
61703	Quest	Quest
61708	Quest	Quest
61709	Quest	Quest
61753	Quest	Quest
61755	Quest	Quest
61756	Quest	Quest
61757	Quest	Quest
61758	Quest	Quest
61816	K10	Lower Karazhan Halls
65000	Crafted	Crafted
65001	Crafted	Crafted
65002	Crafted	Crafted
65006	Crafted	Crafted
65015	Crafted	Crafted
65036	Crafted	Crafted
65039	Crafted	Crafted
80506	Silvermoon Remnant	Reputation
80528	Silvermoon Remnant	Reputation
80529	Silvermoon Remnant	Reputation
80530	Silvermoon Remnant	Reputation
80531	Silvermoon Remnant	Reputation
80532	Silvermoon Remnant	Reputation
80533	Silvermoon Remnant	Reputation
80539	Silvermoon Remnant	Reputation
80540	Silvermoon Remnant	Reputation
80541	Silvermoon Remnant	Reputation
80542	Silvermoon Remnant	Reputation
80543	Silvermoon Remnant	Reputation
80547	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80622	Revantusk Trolls	Reputation
80623	Revantusk Trolls	Reputation
80624	Revantusk Trolls	Reputation
80625	Revantusk Trolls	Reputation
80626	Revantusk Trolls	Reputation
80628	Revantusk Trolls	Reputation
80629	Revantusk Trolls	Reputation
80630	Revantusk Trolls	Reputation
80631	Revantusk Trolls	Reputation
80632	Revantusk Trolls	Reputation
80633	Revantusk Trolls	Reputation
80634	Revantusk Trolls	Reputation
80635	Revantusk Trolls	Reputation
80639	Revantusk Trolls	Reputation
80640	Revantusk Trolls	Reputation
80641	Revantusk Trolls	Reputation
80642	Revantusk Trolls	Reputation
80643	Revantusk Trolls	Reputation
80759	LBRS	Lower Blackrock Spire
80760	LBRS	Lower Blackrock Spire
80853	Elemental Invasion	Event
81003	ZG	Zul'Gurub
81019	Stratholme	Stratholme
81122	Stratholme	Stratholme
81125	Stratholme	Stratholme
81260	MC	Molten Core
81263	MC	Molten Core
81264	MC	Molten Core
81360	Rare spawn	Rare spawn
81364	Rare spawn	Rare spawn
81367	Rare spawn	Rare spawn
81368	Rare spawn	Rare spawn
81371	Rare spawn	Rare spawn
81372	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81375	Rare spawn	Rare spawn
81379	Rare spawn	Rare spawn
82952	Quest	Quest
83258	Rare spawn	Rare spawn
83260	Rare spawn	Rare spawn
83261	Rare spawn	Rare spawn
83262	Rare spawn	Rare spawn
83264	Rare spawn	Rare spawn
83267	Rare spawn	Rare spawn
83273	Rare spawn	Rare spawn
83274	Rare spawn	Rare spawn
83440	Karazhan Crypt	Karazhan Crypt
83443	Karazhan Crypt	Karazhan Crypt
83444	Karazhan Crypt	Karazhan Crypt
83445	Karazhan Crypt	Karazhan Crypt
83446	Karazhan Crypt	Karazhan Crypt
83449	Karazhan Crypt	Karazhan Crypt
83453	Karazhan Crypt	Karazhan Crypt
83455	Karazhan Crypt	Karazhan Crypt
83456	Karazhan Crypt	Karazhan Crypt
83458	Karazhan Crypt	Karazhan Crypt
83460	Karazhan Crypt	Karazhan Crypt
83462	Karazhan Crypt	Karazhan Crypt
83465	Karazhan Crypt	Karazhan Crypt
83468	Karazhan Crypt	Karazhan Crypt
83470	Karazhan Crypt	Karazhan Crypt
83471	Karazhan Crypt	Karazhan Crypt
83563	Abyssal Council	Event
83565	Abyssal Council	Event
84600	Wardens of Time	Reputation
84603	Wardens of Time	Reputation
84604	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.SHAMAN = { specs = { c1 = "c1", c2 = "c2", c3 = "c3", c4 = "c4" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c1 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c1 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c1 = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c1 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c1 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c1 = "b" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c1 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c1 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "n" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c1 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c1 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c1 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c1 = "a" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c1 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c1 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c1 = "n" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c1 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c1 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c1"] = "n" }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c1 = "o", ["@c1"] = "n" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c1 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c1 = "u" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c1 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c1 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c1 = "s" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c1 = "a" } },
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
          { n = "Juju Ember", id = 12455, ic = "INV_Misc_MonsterScales_15", tag = { c1 = "s" } },
        } },
        { id = "spec", rule = "cOne", items = {
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c1 = "o" } },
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
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c2"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c2 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c2 = "o" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c2 = "o" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "a" }, fx = { Intellect = 15 } },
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
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c2 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c2 = "u" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c2 = "n" } },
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
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c3 = "b" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c3 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c3 = "b" }, fx = { Intellect = 25 } },
          { n = "Gizzard Gum", id = 8424, ic = "INV_Misc_Food_30", tag = { c3 = "a" }, fx = { Spirit = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c3 = "b" }, fx = { MP5 = 12 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c3 = "o" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c3 = "a" }, fx = { Intellect = 18, Spirit = 18 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c3 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c3 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c3 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c3 = "o" }, fx = { HP = 120 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c3 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", items = {
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = {  }, fx = { Healing = 24 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Sweet Watermelon", id = 51718, ic = "inv_misc_food_111", tag = { c3 = "a" }, fx = { Intellect = 10 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c3 = "o" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "b" }, fx = { Intellect = 15 } },
          { n = "Kreeg's Stout Beatdown", id = 18284, ic = "INV_Drink_05", tag = { c3 = "o" }, fx = { Intellect = -5, Spirit = 25 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Mana Oil", id = 20748, ic = "INV_Potion_100", tag = { c3 = "b" }, fx = { Healing = 25, MP5 = 12 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c3 = "a" }, fx = { SpellCrit = 1, SpellPower = 36 } },
          { n = "Lesser Mana Oil", id = 20747, ic = "INV_Potion_99", tag = { c3 = "a" }, fx = { MP5 = 8 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c3 = "b" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c3 = "a" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c3 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c3 = "s" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, ic = "INV_Drink_16", tag = { c3 = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c3 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c3 = "u" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c3 = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c3 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c3 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c3 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c3 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c3 = "s" } },
        } },
      },
      c4 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of the Titans", id = 13510, ic = "INV_Potion_62", tag = { c4 = "b" }, fx = { HP = 1200 } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c4 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", rank = true, items = {
          { n = "Ground Scorpok Assay", id = 8412, ic = "INV_Misc_Dust_07", tag = {  }, fx = { Agility = 25 } },
          { n = "R.O.I.D.S.", id = 8410, ic = "INV_Stone_15", tag = {  }, fx = { Strength = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Elixir of the Mongoose", id = 13452, ic = "INV_Potion_32", tag = { c4 = "b" }, fx = { Agility = 25, Crit = 2 } },
          { n = "Elixir of Giants", id = 9206, ic = "INV_Potion_61", tag = { c4 = "a" }, fx = { Strength = 25 } },
          { n = "Winterfall Firewater", id = 12820, ic = "INV_Potion_92", tag = { c4 = "a" }, fx = { AP = 35 } },
          { n = "Blackroot Brew", id = 42014, ic = "inv_drink_33", tag = { c4 = "a" }, fx = { AP = 35 } },
          { n = "Juju Power", id = 12451, ic = "INV_Misc_MonsterScales_11", tag = { c4 = "b" }, fx = { Strength = 30 } },
          { n = "Juju Might", id = 12460, ic = "INV_Misc_MonsterScales_07", tag = { c4 = "a" }, fx = { AP = 40 } },
          { n = "Elixir of Superior Defense", id = 13445, ic = "INV_Potion_66", tag = { c4 = "b" }, fx = { Armor = 450 } },
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c4 = "a" } },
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
          { n = "Le Fishe Au Chocolat", id = 84040, ic = "INV_Misc_Fishe_Au_Chocolate", tag = {  }, fx = { Defense = 4, Dodge = 1 } },
          { n = "Gurubashi Gumbo", id = 53015, ic = "inv_misc_food_101", tag = {  } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c4 = "n" }, fx = { Spirit = 30 } },
          { n = "Squid Eel Skewer", id = 42163, ic = "INV_Misc_Food_68", tag = {  }, fx = { Agility = 20 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c4 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = { ["@c4"] = "n" }, fx = { Healing = 24 } },
          { n = "Danonzo's Tel'Abim Surprise", id = 60976, ic = "inv_misc_food_92", tag = { c4 = "n" } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot", ic = "INV_Drink_04", tag = { c4 = "b" }, fx = { Stamina = 25 } },
          { n = "Rumsey Rum Black Label", id = 21151, ic = "INV_Drink_04", tag = { c4 = "b" }, fx = { Stamina = 15 } },
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c4 = "a" }, fx = { Intellect = 15 } },
        } },
        { id = "hp", rule = "cStack", items = {
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c4 = "b" }, fx = { HP = 120 } },
          { n = "Major Troll's Blood Potion", id = 20004, ic = "INV_Potion_80", tag = { c4 = "s" } },
        } },
        { id = "spec", rule = "cStack", items = {
          { n = "Gift of Arthas", id = 9088, ic = "INV_Potion_28", tag = { c4 = "u" } },
          { n = "Juju Flurry", id = 12450, ic = "INV_Misc_MonsterScales_17", tag = { c4 = "u" } },
          { n = "Free Action Potion", id = 5634, ic = "INV_Potion_04", tag = { c4 = "u" } },
          { n = "Restorative Potion", id = 9030, ic = "INV_Potion_118", tag = { c4 = "u" } },
          { n = "Lucidity Potion", id = 61225, ic = "inv_potion_141", tag = { c4 = "u" } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Elemental Sharpening Stone", id = 18262, ic = "INV_Stone_02", tag = { c4 = "b" }, fx = { Crit = 2 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c4 = "a" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c4 = "a" } },
          { n = "Major Healing Potion", id = 13446, ic = "INV_Potion_54", tag = { c4 = "s" } },
          { n = "Major Rejuvenation Potion", id = 18253, ic = "INV_Potion_47", tag = { c4 = "s" } },
          { n = "Greater Stoneshield Potion", id = 13455, ic = "INV_Potion_69", tag = { c4 = "s" } },
          { n = "Mighty Rage Potion", id = 13442, ic = "inv_potion_125", tag = { c4 = "n", ["@c4"] = "n" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c4 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c4 = "s" } },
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
