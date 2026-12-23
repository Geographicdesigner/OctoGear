-- OctoGear class data: Mage. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1797551662-7a97. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.MAGE = { version = "1797551662-7a97", specs = {
  { key = "c1", name = "Arcane", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Arcane"] = 1, ["Intellect"] = 1.79, ["SpellHit"] = 13.49, ["SpellCrit"] = 14.38, ["Haste"] = 6.94, ["MP5"] = 2.49, ["Spirit"] = 1.25 }, wsrc = "wowsims-turtle mage sim (alpha), solo: no other players' buffs or debuffs, no world buffs, real mana, own consumables, preset BiS gear, lvl 63 boss 2 min, 20,000 runs, 10 Dec 2026 (rule 22) — Arcane ST preset; hit from the Fire solo run (Arcane BiS gear is at the hit cap); Intellect, Spirit, MP5 and haste vary a lot between runs (estimated, pinned for review)", sheet = [[
#S	Head	1
19375		117.97	ok		bwl										
47086		117.76	ok		bwl										
16914		106.67	ok		ony										
56064		97.88	ok		dungeon										
60724		95.06	ok		rep										
16795		94.24	ok		mc										
12752		92.37	ok		dungeon										
83428		84.92	pvp		pvp	p									
22065		84.56	ok		dungeon										
47078		75.84	ok		mc										
22267		73.71	ok		dungeon										
13390		71.25	ok		dungeon										
61252		69.61	ok		kara10										
61187		65.73	ok		kara10										
19999		63.77	ok		rep										
60408		63.73	ok		dungeon										
12604		62.62	ok		dungeon										
16693		61.71	ok		dungeon										
13986		60.8	ok		dungeon										
18526		60.35	ok		dungeon										
16686		59.95	ok		dungeon										
14140		59.92	ok		crafted										
19886		58.9	ok		zg										
56060		57.57	ok		mc										
16698		56.17	ok		dungeon										
18727		54.32	ok		dungeon										
82950		53.73	ok		dungeon										
83451		53.1	ok		dungeon										
60419		53.06	ok		dungeon										
80850		52.85	ok		rep										
11839		52.08	ok		dungeon										
83472		51.25	ok		dungeon										
60540		49.29	ok		dungeon										
55518		45.06	ok		crafted										
22225		44.85	ok		dungeon										
58226		44.67	ok		rep										
22720		44.35	ok		zg										
19132		41.31	ok		world										
3075		30.4	ok		rare										
61701		30.0	ok		dungeon										
22302		26.85	ok		dungeon										
22757		18.0	ok		rep										
#R
#S	Neck	1
19371		54.63	ok		bwl										
19876		53.7	ok		zg										
17109		53.34	ok		mc										
18814		46.53	ok		mc										
60412		45.86	ok		dungeon										
1443		43.22	ok		rare										
55496		42.88	ok		world										
14558		42.54	ok		rare										
19600		42.27	ok		dungeon										
22657		39.69	ok		rep										
12103		39.6	ok		dungeon										
58221		39.44	ok		rep										
22403		36.81	ok		dungeon										
61015		36.62	ok		dungeon										
60497		35.51	ok		dungeon										
18317		34.41	ok		dungeon										
13141		32.53	ok		dungeon										
61012		32.32	ok		rep										
60735		32.28	ok		dungeon										
19426		32.0	ok		rep										
81374		31.27	ok		rare										
20685		30.66	ok		rep										
83274		30.54	ok		rare										
61703		30.32	ok		dungeon										
19923		29.47	ok		zg										
19096		27.86	ok	H	rep										
19098		27.86	ok	A	rep										
13960		27.7	ok		dungeon										
19885		27.19	ok		zg										
18397		26.65	ok		dungeon										
22327		26.11	ok		dungeon										
23125		22.0	ok		dungeon										
60463		21.48	ok		dungeon										
60996		21.32	ok		dungeon										
51045		21.09	ok		dungeon										
61029		17.9	ok		dungeon										
33143		15.2	ok		rep										
56072		13.88	ok		crafted										
18691		12.53	ok		dungeon										
18289		10.74	ok		dungeon										
18678		8.95	ok		rep										
60997		6.94	ok		dungeon										
#R
#S	Shoulders	1
16917		75.84	ok		bwl										
47087		71.25	ok		bwl										
19370		64.43	ok		bwl										
47079		62.91	ok		mc										
19845		62.09	ok		zg										
83448		61.79	ok		dungeon										
16797		61.02	ok		mc										
83427		60.49	pvp		pvp	p									
20061		60.39	ok	A	pvp										
20176		60.39	ok	H	pvp										
22068		59.18	ok		dungeon										
18720		55.52	ok		dungeon										
13185		52.18	ok		dungeon										
13374		50.63	ok		dungeon										
19050		50.35	ok		rep										
16695		48.84	ok		dungeon										
18681		48.64	ok		dungeon										
84601		47.94	ok		rep										
16689		46.88	ok		dungeon										
13013		46.8	ok		rare										
22412		44.22	ok		dungeon										
14139		44.18	ok		crafted										
61027		39.79	ok		dungeon										
16701		38.1	ok		dungeon										
22405		34.69	ok		dungeon										
83464		32.22	ok		dungeon										
51047		31.82	ok		dungeon										
14633		30.94	ok		dungeon										
19059		25.0	ok		rep										
11782		21.48	ok		dungeon										
22305		19.69	ok		dungeon										
16980		18.0	ok		rep										
14538		16.11	ok		dungeon										
55519		14.0	ok		crafted										
20686		13.49	ok		rep										
22758		7.0	ok		rep										
#R
#S	Cloak	1
19378		59.06	ok		bwl										
61753		58.22	ok		dungeon										
19857		54.39	ok		zg										
18811		51.05	ok		mc										
17078		50.43	ok		ony										
50430		42.65	ok		dungeon										
19430		38.21	ok		bwl										
58224		37.34	ok		rep										
12968		36.48	ok		dungeon										
22711		33.74	ok		zg										
18208		33.27	ok		world										
22330		33.18	ok		dungeon										
61544		32.95	ok		rare										
83456		32.28	ok		dungeon										
18496		32.28	ok		dungeon										
58208		30.38	ok		mc										
60500		29.69	ok		dungeon										
20218		28.7	ok		dungeon										
13376		28.64	ok		dungeon										
80506		28.11	ok		rep										
80606		28.11	ok		rep										
18509		27.87	ok		dungeon										
18743		27.47	ok		dungeon										
20697		27.16	ok		rare										
55056		24.49	ok		rep										
19870		20.74	ok		zg										
33129		19.69	ok		rep										
18389		19.69	ok		dungeon										
20691		19.47	ok		rep										
18510		17.9	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
60549		14.38	ok		dungeon										
81373		14.32	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
81122		10.74	ok		dungeon										
17061		8.95	ok		dungeon										
51048		7.16	ok		dungeon										
#R
#S	Chest	1
47088		114.47	ok		bwl										
16916		102.92	ok		bwl										
61284		97.13	ok		kara10										
47080		93.75	ok		mc										
20032		93.17	ok		zg										
19145		91.11	ok		mc										
22069		84.96	ok		dungeon										
20034		83.45	ok		zg										
16798		81.08	ok		mc										
13314		80.8	ok		dungeon										
55052		79.3	ok		rep										
21183		78.76	ok		rep										
80512		78.07	ok		rep										
80612		78.07	ok		rep										
14152		75.86	ok		dungeon										
83426		72.56	pvp		pvp	p									
60542		68.82	ok		dungeon										
58237		68.5	ok		mc										
12462		67.93	ok		dungeon										
60425		67.25	ok		dungeon										
16688		65.49	ok		dungeon										
19682		63.76	ok		rep										
19399		63.38	ok		bwl										
13388		63.3	ok		dungeon										
16690		61.71	ok		dungeon										
55520		59.92	ok		crafted										
33077		57.0	ok		bwl										
18385		56.52	ok		dungeon										
14138		55.72	ok		crafted										
16700		53.84	ok		dungeon										
65003		53.49	ok		world										
10806		53.44	ok		dungeon										
11924		51.98	ok		dungeon										
18532		48.17	ok		dungeon										
18486		47.22	ok		dungeon										
61002		45.18	ok		rep										
14626		44.48	ok		dungeon										
61250		32.9	ok		kara10										
19156		32.0	ok		rep										
22301		26.85	ok		dungeon										
13346		22.7	ok		dungeon										
61269		22.0	ok		kara10										
60794		21.48	ok		dungeon										
14136		21.48	ok		crafted										
22652		21.0	ok		crafted										
22756		12.0	ok		rep										
#R
#S	Wrists	1
47089		59.69	ok		bwl										
19374		56.39	ok		bwl										
16799		49.1	ok		mc										
47081		48.53	ok		mc										
16918		47.85	ok		bwl										
19135		47.65	ok		world										
19846		44.94	ok		zg										
22063		41.73	ok		dungeon										
56096		41.68	ok		dungeon										
61282		41.4	ok		kara10										
61362		41.35	ok		crafted										
19596		38.24	pvp		pvp	p									
19595		38.11	pvp		pvp	p									
18497		37.4	ok		dungeon										
21186		34.49	ok		rep										
22667		33.44	ok		rep										
16683		33.1	ok		dungeon										
23129		32.36	ok		dungeon										
12626		31.31	ok		dungeon										
60548		30.94	ok		dungeon										
13107		30.43	ok		rare										
16697		30.4	ok		dungeon										
13958		30.03	ok		dungeon										
83425		29.9	pvp		pvp	p									
14629		28.44	ok		dungeon										
11962		26.85	ok		dungeon										
33124		26.65	ok		rep										
16703		26.65	ok		dungeon										
55036		26.32	ok		rep										
61245		24.32	ok		kara10										
18263		18.0	ok		mc										
22313		14.32	ok		dungeon										
22655		12.0	ok		crafted										
#R
#S	Gloves	1
47090		87.05	ok		bwl										
19369		75.8	ok		bwl										
18808		70.99	ok		mc										
47082		69.68	ok		mc										
22066		65.05	ok		dungeon										
16913		65.02	ok		bwl										
61283		63.82	ok		kara10										
19929		62.89	ok		zg										
16801		61.93	ok		mc										
61363		58.71	ok		crafted										
14146		58.66	ok		crafted										
18409		50.97	ok		dungeon										
61186		47.94	ok		kara10										
80515		46.37	ok		rep										
80615		46.37	ok		rep										
22256		44.44	ok		dungeon										
13253		44.24	ok		dungeon										
18369		43.53	ok		dungeon										
33127		42.74	ok		rep										
16684		42.56	ok		dungeon										
18387		41.23	ok		dungeon										
18730		39.3	ok		dungeon										
16692		39.15	ok		dungeon										
61298		38.98	ok		kara10										
12554		38.27	ok		dungeon										
13181		37.36	ok		dungeon										
16705		33.61	ok		dungeon										
83421		33.11	pvp		pvp	p									
18693		32.73	ok		dungeon										
60907		30.0	ok		rep										
19407		28.64	ok		bwl										
60424		25.4	ok		dungeon										
23128		25.06	ok		dungeon										
22304		19.69	ok		dungeon										
18408		16.11	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
#R
#S	Waist	1
16818		78.71	ok		bwl										
47091		76.43	ok		bwl										
61568		74.77	ok		dungeon										
19400		73.91	ok		bwl										
19388		73.78	ok		bwl										
16802		72.21	ok		mc										
47083		71.9	ok		mc										
18405		71.13	ok		dungeon										
19136		68.02	ok		mc										
22062		63.3	ok		dungeon										
61288		61.89	ok		kara10										
80514		59.09	ok		rep										
80614		59.09	ok		rep										
20217		47.86	ok		zg										
13956		47.5	ok		dungeon										
16696		47.05	ok		dungeon										
60626		46.61	ok		dungeon										
18740		46.23	ok		dungeon										
19047		45.37	ok		rep										
16685		45.09	ok		dungeon										
20047		43.12	ok	A	pvp										
20163		43.12	ok	H	pvp										
13403		42.93	ok		dungeon										
16702		41.68	ok		dungeon										
22716		41.53	ok		zg										
12589		41.22	ok		dungeon										
19090		35.9	ok	H	rep										
19094		35.9	ok	A	rep										
60386		34.01	ok		rare										
83420		33.69	pvp		pvp	p									
18327		31.05	ok		dungeon										
58218		30.43	ok		rep										
11807		30.4	ok		dungeon										
61254		29.86	ok		kara10										
60909		28.56	ok		rep										
23126		25.06	ok		dungeon										
22306		19.69	ok		dungeon										
#R
#S	Legs	1
61361		106.42	ok		crafted										
47092		104.39	ok		bwl										
16915		98.96	ok		mc										
18545		96.46	ok		world										
58259		94.51	ok		rep										
47084		92.44	ok		mc										
22067		90.26	ok		dungeon										
16796		88.05	ok		mc										
22747		86.94	pvp	H	pvp	p									
22752		86.94	pvp	A	pvp	p									
61285		73.85	ok		kara10										
80516		73.67	ok		rep										
80616		73.67	ok		rep										
12965		67.64	ok		dungeon										
19683		66.34	ok		rep										
19385		65.86	ok		bwl										
19895		63.8	ok		zg										
18745		63.01	ok		dungeon										
16687		62.05	ok		dungeon										
13389		60.8	ok		dungeon										
18872		59.92	ok		mc										
61256		59.5	ok		kara10										
11929		56.48	ok		dungeon										
16694		55.6	ok		dungeon										
10807		54.72	ok		dungeon										
16699		51.31	ok		dungeon										
14137		51.31	ok		crafted										
18386		50.74	ok		dungeon										
60667		50.43	ok		dungeon										
19899		50.06	ok		zg										
13170		48.32	ok		dungeon										
14632		47.22	ok		dungeon										
83423		46.27	pvp		pvp	p									
19165		43.0	ok		rep										
55521		42.75	ok		crafted										
14577		35.8	ok		dungeon										
11841		35.03	ok		dungeon										
22342		28.64	ok		dungeon										
51025		27.73	ok		rare										
22303		26.85	ok		dungeon										
61033		25.06	ok		dungeon										
20674		14.38	ok		rep										
#R
#S	Boots	1
47093		79.35	ok		bwl										
61281		75.01	ok		kara10										
16800		68.27	ok		mc										
16912		68.14	ok		bwl										
19897		66.48	ok		zg										
47085		65.35	ok		mc										
19131		62.35	ok		world										
22064		62.14	ok		dungeon										
80513		60.6	ok		rep										
80613		60.6	ok		rep										
19391		60.31	ok		bwl										
81261		49.64	ok		mc										
19684		47.06	ok		rep										
60430		46.64	ok		dungeon										
18102		46.64	ok		dungeon										
13101		46.44	ok		rare										
22231		45.71	ok		dungeon										
61297		44.52	ok		kara10										
16682		42.56	ok		dungeon										
13391		41.35	ok		dungeon										
15802		41.31	ok		crafted										
50190		41.29	ok		dungeon										
14631		40.15	ok		dungeon										
13282		39.52	ok		dungeon										
16691		39.15	ok		dungeon										
83424		38.69	pvp		pvp	p									
11822		38.11	ok		dungeon										
19437		36.48	ok		bwl										
22247		36.48	ok		dungeon										
18697		35.02	ok		dungeon										
19438		34.97	ok		bwl										
60728		33.98	ok		rep										
22245		33.61	ok		dungeon										
18507		32.73	ok		dungeon										
20054		32.32	ok	A	pvp										
20159		32.32	ok	H	pvp										
65035		30.0	ok		dungeon										
60411		28.64	ok		dungeon										
16704		28.61	ok		dungeon										
19056		21.75	ok		rep										
83266		21.11	ok		rare										
61056		19.69	ok		dungeon										
22311		19.69	ok		dungeon										
81370		17.9	ok		rare										
18735		16.11	ok		dungeon										
18295		10.74	ok		dungeon										
#R
#S	Rings	2
19403		55.97	ok		bwl										
19138		53.17	ok		mc										
17110		52.44	ok		mc										
56032		52.24	ok		mc										
22721		48.49	ok		zg										
60725		47.9	ok		rep										
18543		47.65	ok		world										
61251		47.43	ok		kara10										
60622		47.39	ok		dungeon										
19905		46.72	ok		zg										
18403		46.7	ok		ony										
56059		46.64	ok		crafted										
20682		43.69	ok		rep										
56066		43.58	ok		dungeon										
19893		42.39	ok		zg										
13345		39.18	ok		dungeon										
13001		38.03	ok		rare										
21179		36.17	ok		rep										
12543		35.53	ok		dungeon										
12545		35.53	ok		dungeon										
81379		35.49	ok		rare										
56031		34.38	ok		kara10										
61004		33.89	ok		rep										
19147		33.0	ok		mc										
19920		32.84	ok		zg										
18314		32.84	ok		dungeon										
13392		32.37	ok		dungeon										
61032		32.32	ok		dungeon										
83468		32.28	ok		dungeon										
13096		31.65	ok		rare										
19863		31.48	ok		zg										
18395		31.48	ok		dungeon										
58222		31.39	ok		rep										
19382		30.4	ok		bwl										
13283		30.23	ok		dungeon										
55360		29.65	ok		crafted										
22339		29.49	ok		dungeon										
61262		29.15	ok		kara10										
60389		28.7	ok		rare										
18022		27.9	ok		dungeon										
22681		27.86	ok		rep										
61588		27.49	ok		rare										
18103		26.83	ok		dungeon										
19518		25.96	pvp		pvp	p									
19522		25.96	pvp		pvp	p									
19397		25.94	ok		bwl										
60415		25.94	ok		dungeon										
22433		25.38	ok		dungeon										
60368		23.92	pvp		pvp	p									
60665		23.53	ok		dungeon										
60793		23.07	ok		dungeon										
22257		23.07	ok		dungeon										
60367		21.95	pvp		pvp	p									
19140		21.48	ok		mc										
60459		21.48	ok		dungeon										
22334		20.03	ok		dungeon										
60505		19.69	ok		dungeon										
22326		18.21	ok		dungeon										
17045		17.9	ok		dungeon										
18398		17.53	ok		rep										
55503		15.0	ok		world										
18684		12.53	ok		dungeon										
61294		12.0	ok		kara10										
19434		10.74	ok		bwl										
61034		10.74	ok		dungeon										
60005		9.0	pvp		pvp	p									
#R
#S	Trinkets	2
19379		70.98	ok		bwl										
17064		68.48	ok		ony										
81364		49.9	ok		rare										
61700		47.43	ok		dungeon										
58254		47.19	ok		rep										
83563		46.94	ok		rep										
61564		44.88	ok		dungeon										
60551		42.25	ok		dungeon										
61450		39.49	ok		kara10										
61014		36.49	ok		dungeon										
60461		36.32	ok		dungeon										
60464		35.43	ok		dungeon										
55501		30.0	ok		world										
12930		29.0	ok		dungeon										
13968		28.76	ok		dungeon										
60501		20.82	ok		dungeon										
61299		13.88	ok		kara10										
61563		13.49	ok		dungeon										
11832		12.0	ok		dungeon										
55363		6.94	ok		crafted										
60559		6.94	ok		dungeon										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
19356		187.17	ok		bwl										
19355		172.02	ok		bwl										
18842		145.74	ok		mc										
33152		144.5	ok		ony										
17113		109.68	ok		world										
19884		106.74	ok		zg										
55365		105.7	ok		crafted										
20069		99.66	ok	A	pvp										
20220		99.66	ok	H	pvp										
33075		82.22	ok		bwl										
19909		77.76	ok		zg										
60383		74.58	ok		rare										
61031		73.97	ok		dungeon										
80541		73.12	ok		rep										
80641		73.12	ok		rep										
13000		72.25	ok		rare										
18534		71.19	ok		dungeon										
23124		70.03	ok		dungeon										
60347		69.62	ok		dungeon										
13249		66.2	ok		dungeon										
61454		66.07	ok		kara10										
83471		63.47	ok		dungeon										
55366		63.02	ok		crafted										
81375		62.64	ok		rare										
18311		62.14	ok		dungeon										
22335		61.39	ok		dungeon										
20258		60.64	ok		zg										
60418		59.06	ok		dungeon										
13161		58.75	ok		dungeon										
60546		58.44	ok		dungeon										
15854		57.73	ok		dungeon										
60333		55.8	ok		dungeon										
33148		53.3	ok		rep										
55060		51.14	ok		rep										
20654		50.11	ok		rep										
19566		49.9	pvp		pvp	p									
19570		49.9	pvp		pvp	p									
19101		43.64	ok		rep										
19102		43.64	ok		rep										
22394		43.1	ok		dungeon										
61567		40.6	ok		dungeon										
80542		37.73	ok		rep										
80642		37.73	ok		rep										
12532		30.43	ok		dungeon										
61264		30.0	ok		kara10										
#R
#S	1H Weapon	1
19347		104.39	ok		bwl										
17070		82.24	ok		world										
17103		75.86	ok		mc										
61006		61.23	ok		rep										
19903		60.76	ok		zg										
19864		59.85	ok		zg										
18878		59.37	ok		mc										
20070		54.38	ok	A	pvp										
20214		54.38	ok	H	pvp										
20698		50.21	ok		rare										
22688		33.32	ok		rep										
80529		32.0	ok		rep										
80629		32.0	ok		rep										
19964		30.94	ok		zg										
22383		30.74	ok		crafted										
13964		28.32	ok		dungeon										
18396		26.32	ok		dungeon										
13360		25.9	ok		dungeon										
18491		24.46	ok		dungeon										
20720		19.0	ok		rare										
83259		18.25	ok		rare										
61594		16.0	ok		dungeon										
22332		14.38	ok		dungeon										
81360		14.38	ok		rare										
17015		13.88	ok		dungeon										
81018		11.0	ok		dungeon										
61566		10.74	ok		dungeon										
58225		10.74	ok		rep										
22266		8.95	ok		dungeon										
11922		6.0	ok		dungeon										
#R
#S	Off-hand	1
19366		55.48	ok		bwl										
19891		51.18	ok		zg										
61268		46.7	ok		kara10										
19142		43.32	ok		mc										
19308		41.47	ok		rep										
58213		41.3	ok		mc										
17067		40.6	ok		ony										
60417		40.57	ok		dungeon										
55361		39.69	ok		crafted										
13353		39.35	ok		dungeon										
80539		37.88	ok		rep										
80639		37.88	ok		rep										
21185		37.82	ok		rep										
80540		37.73	ok		rep										
80640		37.73	ok		rep										
22329		36.87	ok		dungeon										
18695		34.18	ok		dungeon										
15805		33.44	ok		dungeon										
19315		33.0	ok		rep										
23156		32.27	ok		dungeon										
81125		30.57	ok		dungeon										
22253		30.53	ok		dungeon										
4696		28.95	ok		rare										
60803		28.92	ok		dungeon										
13261		28.64	ok		dungeon										
18536		27.47	ok		dungeon										
55038		26.11	ok		rep										
13385		24.32	ok		dungeon										
60387		23.49	ok		rare										
83261		21.65	ok		rare										
83453		21.48	ok		dungeon										
11928		21.45	ok		dungeon										
22319		18.91	ok		dungeon										
55362		18.24	ok		rep										
19310		16.11	ok		rep										
19922		14.38	ok		zg										
#R
#S	Ranged	1
19367		34.42	ok		bwl										
19927		27.19	ok		zg										
55134		25.06	ok		dungeon										
19435		24.98	ok		bwl										
17077		24.84	ok		mc										
61019		22.95	ok		dungeon										
83467		22.9	ok		dungeon										
20672		21.11	ok		rep										
18761		19.69	ok		dungeon										
13938		18.16	ok		dungeon										
80544		18.16	ok		rep										
80644		18.16	ok		rep										
19861		18.0	ok		zg										
18338		16.0	ok		dungeon										
22254		15.72	ok		dungeon										
19130		12.53	ok		world										
19967		12.45	ok		zg										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
58205		10.74	ok		mc										
18483		9.96	ok		dungeon										
84602		9.96	ok		rep										
60805		7.16	ok		dungeon										
58253		6.94	ok		rep										
80545		4.98	ok		rep										
80645		4.98	ok		rep										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13396		0.0	ok		dungeon										
13534		0.0	ok		dungeon										
33076		0.0	ok		bwl										
60427		0.0	ok		dungeon										
61020		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Healing and Spell Damage +18/Spell Hit +1%	31.49	ok			SpellPower:18|SpellHit:1
	+1% Haste	6.94	ok			Haste:1
#G	Neck/Ring
	+6 Arcane Spell Damage	6.0	ok			Arcane:6
	Spell Damage +5	5.0	ok			SpellPower:5
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	13.88	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Arcane Damage +20	20.0	ok			Arcane:20
	Attack Speed +1%	6.94	ok			Haste:1
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	7.16	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	31.49	ok			SpellPower:18|SpellHit:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	+1% Haste	6.94	ok			Haste:1
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c2", name = "Fire", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Fire"] = 1, ["Intellect"] = 1.06, ["SpellHit"] = 13.49, ["SpellCrit"] = 26.32, ["Haste"] = 17.51, ["MP5"] = 0.43, ["Spirit"] = 0.13 }, wsrc = "wowsims-turtle mage sim (alpha), solo: no other players' buffs or debuffs, no world buffs, real mana, own consumables, preset BiS gear, lvl 63 boss 2 min, 20,000 runs, 10 Dec 2026 (rule 22) — Fire ST preset", sheet = [[
#S	Head	1
19375		114.25	ok		bwl										
12752		95.81	ok		dungeon										
16914		87.31	ok		ony										
60724		85.1	ok		rep										
61252		82.54	ok		kara10										
56060		81.68	ok		mc										
83428		77.88	pvp		pvp	p									
61187		75.92	ok		kara10										
80850		72.05	ok		rep										
22065		71.77	ok		dungeon										
16795		67.03	ok		mc										
56064		65.94	ok		dungeon										
22267		60.57	ok		dungeon										
19999		57.17	ok		rep										
3075		54.9	ok		rare										
47086		52.76	ok		bwl										
19886		51.6	ok		zg										
18526		46.83	ok		dungeon										
60408		44.56	ok		dungeon										
82950		43.52	ok		dungeon										
60419		42.84	ok		dungeon										
13390		41.8	ok		dungeon										
18727		39.52	ok		dungeon										
55518		34.84	ok		crafted										
60540		34.69	ok		dungeon										
22225		33.9	ok		dungeon										
16686		32.45	ok		dungeon										
83472		32.21	ok		dungeon										
47078		31.23	ok		mc										
12604		30.98	ok		dungeon										
61701		30.0	ok		dungeon										
11839		29.01	ok		dungeon										
16693		27.39	ok		dungeon										
14140		26.33	ok		crafted										
16698		25.94	ok		dungeon										
13986		23.8	ok		dungeon										
58226		21.23	ok		rep										
83451		18.63	ok		dungeon										
22757		18.0	ok		rep										
22720		17.72	ok		zg										
19132		16.53	ok		world										
22302		15.9	ok		dungeon										
#R
#S	Neck	1
19876		45.82	ok		zg										
17109		45.41	ok		mc										
60996		43.83	ok		dungeon										
18814		41.42	ok		mc										
58221		41.16	ok		rep										
60412		40.08	ok		dungeon										
56072		35.02	ok		crafted										
18317		34.52	ok		dungeon										
22657		31.66	ok		rep										
55496		31.46	ok		world										
22403		30.97	ok		dungeon										
1443		30.08	ok		rare										
61703		24.48	ok		dungeon										
12103		24.07	ok		dungeon										
19923		23.29	ok		zg										
19426		23.04	ok		rep										
19371		22.95	ok		bwl										
23125		22.0	ok		dungeon										
81374		21.78	ok		rare										
60735		19.33	ok		dungeon										
61012		17.52	ok		rep										
60997		17.51	ok		dungeon										
14558		17.0	ok		rare										
13141		16.13	ok		dungeon										
61015		13.06	ok		dungeon										
60463		12.72	ok		dungeon										
19885		12.44	ok		zg										
19096		12.32	ok	H	rep										
19098		12.32	ok	A	rep										
60497		11.71	ok		dungeon										
18397		11.51	ok		dungeon										
83274		10.68	ok		rare										
61029		10.6	ok		dungeon										
22327		10.58	ok		dungeon										
51045		10.4	ok		dungeon										
20685		9.8	ok		rep										
18691		7.42	ok		dungeon										
13960		7.25	ok		dungeon										
18289		6.36	ok		dungeon										
33143		5.95	ok		rep										
18678		5.3	ok		rep										
#R
#S	Shoulders	1
16797		61.28	ok		mc										
16917		53.69	ok		bwl										
19370		52.02	ok		bwl										
84601		45.07	ok		rep										
18720		44.58	ok		dungeon										
20061		39.74	ok	A	pvp										
20176		39.74	ok	H	pvp										
22068		38.93	ok		dungeon										
18681		36.96	ok		dungeon										
83448		35.99	ok		dungeon										
83427		35.85	pvp		pvp	p									
47079		35.82	ok		mc										
19845		35.56	ok		zg										
47087		34.56	ok		bwl										
13013		32.2	ok		rare										
22412		31.08	ok		dungeon										
61027		27.77	ok		dungeon										
13185		27.45	ok		dungeon										
13374		24.49	ok		dungeon										
16689		24.1	ok		dungeon										
16695		23.43	ok		dungeon										
19050		21.46	ok		rep										
14139		19.45	ok		crafted										
83464		19.08	ok		dungeon										
16980		18.0	ok		rep										
16701		17.07	ok		dungeon										
19059		16.04	ok		rep										
55519		14.0	ok		crafted										
20686		13.49	ok		rep										
22405		13.22	ok		dungeon										
14633		12.83	ok		dungeon										
11782		12.72	ok		dungeon										
22305		11.66	ok		dungeon										
51047		10.3	ok		dungeon										
14538		9.54	ok		dungeon										
22758		7.0	ok		rep										
#R
#S	Cloak	1
19378		48.84	ok		bwl										
19857		47.09	ok		zg										
18811		46.09	ok		mc										
58208		42.32	ok		mc										
58224		41.04	ok		rep										
18509		39.81	ok		dungeon										
61753		39.38	ok		dungeon										
17078		38.02	ok		ony										
83456		36.92	ok		dungeon										
18496		36.92	ok		dungeon										
20218		34.8	ok		dungeon										
22711		29.36	ok		zg										
50430		27.51	ok		dungeon										
60549		26.32	ok		dungeon										
22330		25.15	ok		dungeon										
20691		24.93	ok		rep										
55056		24.49	ok		rep										
20697		24.24	ok		rare										
51048		23.24	ok		dungeon										
80506		21.54	ok		rep										
80606		21.54	ok		rep										
13007		21.0	ok		rare										
61544		20.34	ok		rare										
13376		16.96	ok		dungeon										
19430		16.36	ok		bwl										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
18208		14.82	ok		world										
12968		14.28	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
60500		12.7	ok		dungeon										
33129		11.66	ok		rep										
18389		11.66	ok		dungeon										
18510		10.6	ok		dungeon										
18743		10.0	ok		dungeon										
81373		8.48	ok		rare										
19870		7.4	ok		zg										
81122		6.36	ok		dungeon										
17061		5.3	ok		dungeon										
#R
#S	Chest	1
19145		92.84	ok		mc										
16916		86.92	ok		bwl										
14152		79.04	ok		dungeon										
83426		76.47	pvp		pvp	p									
21183		74.64	ok		rep										
61284		67.53	ok		kara10										
20034		65.93	ok		zg										
16798		65.75	ok		mc										
60425		63.13	ok		dungeon										
22069		61.74	ok		dungeon										
60542		60.41	ok		dungeon										
19682		54.27	ok		rep										
80512		54.03	ok		rep										
80612		54.03	ok		rep										
65003		53.49	ok		world										
47088		51.96	ok		bwl										
20032		49.5	ok		zg										
55520		47.51	ok		crafted										
19399		47.32	ok		bwl										
13314		43.8	ok		dungeon										
18385		41.43	ok		dungeon										
13388		37.5	ok		dungeon										
47080		36.36	ok		mc										
16688		33.9	ok		dungeon										
11924		32.02	ok		dungeon										
19156		32.0	ok		rep										
58237		28.97	ok		mc										
16690		27.39	ok		dungeon										
33077		25.64	ok		bwl										
14138		24.64	ok		crafted										
16700		23.95	ok		dungeon										
55052		23.02	ok		rep										
14626		22.28	ok		dungeon										
61269		22.0	ok		kara10										
12462		21.92	ok		dungeon										
22652		21.0	ok		crafted										
18486		20.64	ok		dungeon										
18532		18.08	ok		dungeon										
61002		16.04	ok		rep										
22301		15.9	ok		dungeon										
10806		15.17	ok		dungeon										
60794		12.72	ok		dungeon										
14136		12.72	ok		crafted										
61250		12.16	ok		kara10										
22756		12.0	ok		rep										
13346		6.73	ok		dungeon										
#R
#S	Wrists	1
19374		49.09	ok		bwl										
61362		45.02	ok		crafted										
19135		41.14	ok		world										
16918		36.9	ok		bwl										
21186		34.49	ok		rep										
16799		32.55	ok		mc										
19595		31.54	pvp		pvp	p									
22063		27.37	ok		dungeon										
19596		27.14	pvp		pvp	p									
19846		26.83	ok		zg										
56096		24.94	ok		dungeon										
18497		23.38	ok		dungeon										
61282		22.9	ok		kara10										
83425		22.6	pvp		pvp	p									
55036		20.48	ok		rep										
13107		18.02	ok		rare										
18263		18.0	ok		mc										
16683		16.55	ok		dungeon										
11962		15.9	ok		dungeon										
12626		15.49	ok		dungeon										
47089		13.74	ok		bwl										
22667		13.09	ok		rep										
60548		12.83	ok		dungeon										
14629		12.57	ok		dungeon										
22655		12.0	ok		crafted										
16697		11.9	ok		dungeon										
33124		11.51	ok		rep										
16703		11.51	ok		dungeon										
23129		11.23	ok		dungeon										
61245		9.52	ok		kara10										
47081		9.5	ok		mc										
13958		9.24	ok		dungeon										
22313		8.48	ok		dungeon										
#R
#S	Gloves	1
14146		75.24	ok		crafted										
18808		71.16	ok		mc										
16913		65.28	ok		bwl										
61186		58.86	ok		kara10										
61283		55.41	ok		kara10										
19929		44.39	ok		zg										
22066		43.63	ok		dungeon										
18408		42.54	ok		dungeon										
18387		42.22	ok		dungeon										
16801		38.32	ok		mc										
18369		38.09	ok		dungeon										
61363		35.82	ok		crafted										
60424		34.38	ok		dungeon										
13253		33.14	ok		dungeon										
80515		32.89	ok		rep										
80615		32.89	ok		rep										
47090		30.67	ok		bwl										
60907		30.0	ok		rep										
22256		28.57	ok		dungeon										
33127		28.18	ok		rep										
47082		27.49	ok		mc										
83421		26.54	pvp		pvp	p									
19369		25.36	ok		bwl										
18409		21.03	ok		dungeon										
18730		18.05	ok		dungeon										
19407		16.96	ok		bwl										
16684		16.66	ok		dungeon										
16979		16.0	ok		rep										
12554		15.34	ok		dungeon										
22654		15.0	ok		crafted										
23128		14.84	ok		dungeon										
61298		14.54	ok		kara10										
18693		13.89	ok		dungeon										
16692		12.81	ok		dungeon										
13181		11.75	ok		dungeon										
22304		11.66	ok		dungeon										
16705		11.36	ok		dungeon										
#R
#S	Waist	1
19136		68.28	ok		mc										
18405		64.82	ok		dungeon										
19388		59.18	ok		bwl										
16818		56.61	ok		bwl										
19400		50.73	ok		bwl										
20047		50.68	ok	A	pvp										
20163		50.68	ok	H	pvp										
16802		47.87	ok		mc										
22062		45.24	ok		dungeon										
61568		45.23	ok		dungeon										
61288		43.39	ok		kara10										
47083		42.31	ok		mc										
80514		37.11	ok		rep										
80614		37.11	ok		rep										
22716		36.42	ok		zg										
13956		33.63	ok		dungeon										
60626		33.32	ok		dungeon										
19090		28.6	ok	H	rep										
19094		28.6	ok	A	rep										
12589		28.08	ok		dungeon										
11807		25.9	ok		dungeon										
83420		25.66	pvp		pvp	p									
18740		25.15	ok		dungeon										
16685		23.04	ok		dungeon										
16696		22.37	ok		dungeon										
20217		21.03	ok		zg										
47091		20.62	ok		bwl										
19047		20.6	ok		rep										
60386		20.14	ok		rare										
13403		19.32	ok		dungeon										
16702		19.19	ok		dungeon										
58218		18.02	ok		rep										
23126		14.84	ok		dungeon										
18327		12.12	ok		dungeon										
60909		11.69	ok		rep										
22306		11.66	ok		dungeon										
61254		10.97	ok		kara10										
#R
#S	Legs	1
16915		85.59	ok		mc										
61361		81.44	ok		crafted										
58259		78.07	ok		rep										
22747		77.46	pvp	H	pvp	p									
22752		77.46	pvp	A	pvp	p									
22067		74.94	ok		dungeon										
16796		72.0	ok		mc										
61285		57.2	ok		kara10										
19683		55.39	ok		rep										
80516		50.23	ok		rep										
80616		50.23	ok		rep										
47092		49.58	ok		bwl										
19895		49.2	ok		zg										
47084		44.28	ok		mc										
19165		43.0	ok		rep										
13170		42.48	ok		dungeon										
19385		42.16	ok		bwl										
12965		38.04	ok		dungeon										
83423		36.78	pvp		pvp	p									
18745		35.7	ok		dungeon										
61256		35.21	ok		kara10										
18545		27.26	ok		world										
60667		26.73	ok		dungeon										
20674		26.32	ok		rep										
55521		25.95	ok		crafted										
16687		23.93	ok		dungeon										
13389		23.8	ok		dungeon										
18386		23.78	ok		dungeon										
10807		21.42	ok		dungeon										
14577		21.2	ok		dungeon										
18872		20.86	ok		mc										
14632		20.64	ok		dungeon										
16694		18.89	ok		dungeon										
16699		17.57	ok		dungeon										
14137		17.57	ok		crafted										
19899		17.44	ok		zg										
22342		16.96	ok		dungeon										
11929		16.36	ok		dungeon										
22303		15.9	ok		dungeon										
61033		14.84	ok		dungeon										
51025		13.37	ok		rare										
11841		9.76	ok		dungeon										
#R
#S	Boots	1
16800		58.45	ok		mc										
61281		50.96	ok		kara10										
81261		48.0	ok		mc										
16912		45.26	ok		bwl										
19131		44.75	ok		world										
19897		44.28	ok		zg										
80513		40.68	ok		rep										
80613		40.68	ok		rep										
22064		39.26	ok		dungeon										
83266		37.54	ok		rare										
19684		36.84	ok		rep										
60430		34.96	ok		dungeon										
18102		34.96	ok		dungeon										
22231		32.57	ok		dungeon										
11822		31.54	ok		dungeon										
83424		30.66	pvp		pvp	p									
65035		30.0	ok		dungeon										
13369		29.65	ok		dungeon										
20054		26.48	ok	A	pvp										
20159		26.48	ok	H	pvp										
19438		26.21	ok		bwl										
13101		26.09	ok		rare										
13391		23.68	ok		dungeon										
19391		23.18	ok		bwl										
14631		22.77	ok		dungeon										
47093		18.24	ok		bwl										
47085		18.24	ok		mc										
60411		16.96	ok		dungeon										
50190		16.87	ok		dungeon										
16682		16.66	ok		dungeon										
18697		16.56	ok		dungeon										
15802		16.53	ok		crafted										
61297		15.99	ok		kara10										
13282		15.47	ok		dungeon										
19437		14.28	ok		bwl										
22247		14.28	ok		dungeon										
60728		14.02	ok		rep										
19056		13.91	ok		rep										
18507		13.89	ok		dungeon										
16691		12.81	ok		dungeon										
61056		11.66	ok		dungeon										
22311		11.66	ok		dungeon										
22245		11.36	ok		dungeon										
16704		10.84	ok		dungeon										
81370		10.6	ok		rare										
18735		9.54	ok		dungeon										
18295		6.36	ok		dungeon										
#R
#S	Rings	2
22721		53.86	ok		zg										
18403		52.8	ok		ony										
56032		49.77	ok		mc										
19403		47.21	ok		bwl										
56031		46.32	ok		kara10										
61251		41.3	ok		kara10										
18543		41.14	ok		world										
61004		40.81	ok		rep										
60622		40.09	ok		dungeon										
22433		37.32	ok		dungeon										
83468		36.92	ok		dungeon										
19397		36.51	ok		bwl										
19138		36.38	ok		mc										
21179		36.09	ok		rep										
20682		35.66	ok		rep										
19893		35.09	ok		zg										
56059		34.96	ok		crafted										
60389		34.8	ok		rare										
19147		33.0	ok		mc										
17110		32.09	ok		mc										
22339		29.49	ok		dungeon										
60665		29.42	ok		dungeon										
19905		28.99	ok		zg										
18103		28.47	ok		dungeon										
81379		27.75	ok		rare										
61588		27.49	ok		rare										
61032		26.48	ok		dungeon										
13001		26.2	ok		rare										
12543		25.94	ok		dungeon										
12545		25.94	ok		dungeon										
58222		24.09	ok		rep										
12926		24.0	ok		dungeon										
33154		23.0	ok		ony										
56066		19.54	ok		dungeon										
13345		18.93	ok		dungeon										
60367		18.3	pvp		pvp	p									
19518		17.72	pvp		pvp	p									
19522		17.72	pvp		pvp	p									
13392		16.74	ok		dungeon										
56067		16.0	ok		dungeon										
55503		15.0	ok		world										
19863		13.76	ok		zg										
18395		13.76	ok		dungeon										
13283		13.63	ok		dungeon										
60415		13.58	ok		dungeon										
55360		13.38	ok		crafted										
19920		13.18	ok		zg										
18314		13.18	ok		dungeon										
19140		12.72	ok		mc										
60459		12.72	ok		dungeon										
22681		12.32	ok		rep										
13096		12.03	ok		rare										
61294		12.0	ok		kara10										
19382		11.9	ok		bwl										
61262		11.77	ok		kara10										
60505		11.66	ok		dungeon										
18022		11.64	ok		dungeon										
60725		10.6	ok		rep										
17045		10.6	ok		dungeon										
60793		9.39	ok		dungeon										
22257		9.39	ok		dungeon										
60005		9.0	pvp		pvp	p									
22334		8.2	ok		dungeon										
18398		7.94	ok		rep										
22326		7.65	ok		dungeon										
18684		7.42	ok		dungeon										
60368		7.37	pvp		pvp	p									
19434		6.36	ok		bwl										
61034		6.36	ok		dungeon										
#R
#S	Trinkets	2
19379		70.98	ok		bwl										
60551		66.13	ok		dungeon										
60461		58.83	ok		dungeon										
13968		52.64	ok		dungeon										
60501		52.53	ok		dungeon										
60464		46.0	ok		dungeon										
61450		39.49	ok		kara10										
61564		37.58	ok		dungeon										
61014		36.49	ok		dungeon										
61299		35.02	ok		kara10										
83563		34.58	ok		rep										
61700		33.01	ok		dungeon										
55501		30.0	ok		world										
12930		29.0	ok		dungeon										
81364		26.6	ok		rare										
17064		23.84	ok		ony										
55363		17.51	ok		crafted										
60559		17.51	ok		dungeon										
61563		13.49	ok		dungeon										
11832		12.0	ok		dungeon										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
19356		169.72	ok		bwl										
33152		136.0	ok		ony										
19355		129.62	ok		bwl										
18842		117.18	ok		mc										
20069		116.24	ok	A	pvp										
20220		116.24	ok	H	pvp										
55365		73.62	ok		crafted										
19884		70.6	ok		zg										
17113		70.36	ok		world										
23124		66.83	ok		dungeon										
18534		65.07	ok		dungeon										
61031		56.25	ok		dungeon										
22335		54.09	ok		dungeon										
80541		52.73	ok		rep										
80641		52.73	ok		rep										
20258		48.96	ok		zg										
60347		48.74	ok		dungeon										
55366		45.36	ok		crafted										
20654		43.54	ok		rep										
19566		42.6	pvp		pvp	p									
19570		42.6	pvp		pvp	p									
13161		40.5	ok		dungeon										
60418		39.88	ok		dungeon										
944		36.0	ok		rare										
13249		33.1	ok		dungeon										
19101		31.96	ok		rep										
19102		31.96	ok		rep										
60383		31.35	ok		rare										
61264		30.0	ok		kara10										
13000		29.36	ok		rare										
61454		28.68	ok		kara10										
19909		24.69	ok		zg										
33075		24.28	ok		bwl										
18311		23.56	ok		dungeon										
33148		23.02	ok		rep										
83471		22.33	ok		dungeon										
60333		21.2	ok		dungeon										
55060		19.3	ok		rep										
12532		18.02	ok		dungeon										
22394		17.59	ok		dungeon										
61567		17.33	ok		dungeon										
81375		16.96	ok		rare										
15854		16.49	ok		dungeon										
60546		15.69	ok		dungeon										
80542		14.41	ok		rep										
80642		14.41	ok		rep										
#R
#S	1H Weapon	1
19347		83.74	ok		bwl										
17103		79.04	ok		mc										
17070		78.64	ok		world										
20070		66.32	ok	A	pvp										
20214		66.32	ok	H	pvp										
18878		57.53	ok		mc										
61006		56.85	ok		rep										
19864		48.9	ok		zg										
20698		39.65	ok		rare										
19903		35.84	ok		zg										
17015		35.02	ok		dungeon										
22688		27.48	ok		rep										
22383		26.36	ok		crafted										
22332		26.32	ok		dungeon										
81360		26.32	ok		rare										
13964		22.48	ok		dungeon										
22266		22.3	ok		dungeon										
80529		20.71	ok		rep										
80629		20.71	ok		rep										
18396		20.48	ok		dungeon										
20720		19.0	ok		rare										
13360		18.6	ok		dungeon										
19964		18.58	ok		zg										
83259		12.65	ok		rare										
81018		11.0	ok		dungeon										
18491		8.3	ok		dungeon										
61566		6.36	ok		dungeon										
58225		6.36	ok		rep										
11922		6.0	ok		dungeon										
#R
#S	Off-hand	1
61268		52.8	ok		kara10										
22329		48.81	ok		dungeon										
19366		46.72	ok		bwl										
19891		43.15	ok		zg										
19311		40.0	ok		rep										
19142		37.48	ok		mc										
58213		35.46	ok		mc										
19315		33.0	ok		rep										
55361		31.66	ok		crafted										
80539		26.46	ok		rep										
80639		26.46	ok		rep										
19922		26.32	ok		zg										
81125		26.17	ok		dungeon										
22253		25.42	ok		dungeon										
60417		24.65	ok		dungeon										
23156		22.78	ok		dungeon										
18695		18.41	ok		dungeon										
61025		17.56	ok		dungeon										
17067		17.33	ok		ony										
13353		17.2	ok		dungeon										
13261		16.96	ok		dungeon										
60387		14.53	ok		rare										
80540		14.41	ok		rep										
80640		14.41	ok		rep										
21185		14.04	ok		rep										
15805		13.09	ok		dungeon										
83453		12.72	ok		dungeon										
83261		10.99	ok		rare										
55038		10.58	ok		rep										
18536		10.0	ok		dungeon										
19310		9.54	ok		rep										
13385		9.52	ok		dungeon										
60803		7.89	ok		dungeon										
4696		7.38	ok		rare										
55362		7.14	ok		rep										
22319		7.02	ok		dungeon										
11928		6.6	ok		dungeon										
#R
#S	Ranged	1
19367		36.23	ok		bwl										
17077		28.11	ok		mc										
19861		18.0	ok		zg										
58253		17.51	ok		rep										
13938		15.24	ok		dungeon										
80544		15.24	ok		rep										
80644		15.24	ok		rep										
55134		14.84	ok		dungeon										
20672		14.54	ok		rep										
19927		12.44	ok		zg										
18761		11.66	ok		dungeon										
83467		11.12	ok		dungeon										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
19435		9.57	ok		bwl										
19130		7.42	ok		world										
22254		7.22	ok		dungeon										
58205		6.36	ok		mc										
61019		5.3	ok		dungeon										
60805		4.24	ok		dungeon										
19967		2.15	ok		zg										
18483		1.72	ok		dungeon										
84602		1.72	ok		rep										
80545		0.86	ok		rep										
80645		0.86	ok		rep										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13396		0.0	ok		dungeon										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
33076		0.0	ok		bwl										
60427		0.0	ok		dungeon										
61020		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Healing and Spell Damage +18/Spell Hit +1%	31.49	ok			SpellPower:18|SpellHit:1
	+1% Haste	17.51	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Arcane Spell Damage		ok			Arcane:6
	+9 Frost Spell Damage		ok			Frost:9
#G	Shoulders
	+2% Haste	35.02	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Attack Speed +1%	17.51	ok			Haste:1
	Arcane Damage +20		ok			Arcane:20
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	4.24	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	31.49	ok			SpellPower:18|SpellHit:1
	+1% Haste	17.51	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c3", name = "Frost", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Frost"] = 1, ["Intellect"] = 1.06, ["SpellHit"] = 11.6, ["SpellCrit"] = 9.0, ["Haste"] = 11.0, ["MP5"] = 0.43, ["Spirit"] = 0.13 }, wsrc = "Measured from Kujaa in the 6 Dec MC logs (Khatini's and Dhorian's files): Frostbolt 67%, Icicle 30%; crit 9.0 (Frostbolt and Icicle crit for 2x), hit 11.6 (5.5% of his spells resisted, below the cap), haste 11.0 (casting nonstop); Icicle coefficient 0.46 worked out from his hits; Intellect, MP5 and Spirit kept from the Fire solo run (his mana isn't in the logs); raid-buffed player, solo base assumed (estimated, 12 Dec)", sheet = [[
#S	Head	1
19375		79.61	ok		bwl										
16914		69.99	ok		ony										
16795		65.14	ok		mc										
56064		64.05	ok		dungeon										
60724		64.0	ok		rep										
61187		62.9	ok		kara10										
83428		60.56	pvp		pvp	p									
12752		59.28	ok		dungeon										
22267		58.68	ok		dungeon										
56060		57.66	ok		mc										
22065		54.45	ok		dungeon										
19886		51.6	ok		zg										
61252		47.9	ok		kara10										
60419		42.84	ok		dungeon										
13390		41.8	ok		dungeon										
18727		39.52	ok		dungeon										
19999		36.07	ok		rep										
47086		35.44	ok		bwl										
55518		34.84	ok		crafted										
22225		33.9	ok		dungeon										
60540		32.8	ok		dungeon										
16686		32.45	ok		dungeon										
83472		32.21	ok		dungeon										
12604		30.98	ok		dungeon										
61701		30.0	ok		dungeon										
18526		29.51	ok		dungeon										
11839		29.01	ok		dungeon										
80850		28.73	ok		rep										
16693		27.39	ok		dungeon										
60408		27.24	ok		dungeon										
14140		26.33	ok		crafted										
82950		26.2	ok		dungeon										
16698		25.94	ok		dungeon										
47078		24.72	ok		mc										
13986		23.8	ok		dungeon										
58226		21.23	ok		rep										
83451		18.63	ok		dungeon										
22757		18.0	ok		rep										
22720		17.72	ok		zg										
19132		16.53	ok		world										
22302		15.9	ok		dungeon										
3075		11.9	ok		rare										
#R
#S	Neck	1
18814		41.42	ok		mc										
17109		38.9	ok		mc										
19876		37.42	ok		zg										
22657		31.66	ok		rep										
55496		31.46	ok		world										
1443		30.08	ok		rare										
22403		29.08	ok		dungeon										
61703		24.48	ok		dungeon										
58221		23.84	ok		rep										
19600		23.82	ok		dungeon										
19923		23.29	ok		zg										
19426		23.04	ok		rep										
19371		22.95	ok		bwl										
60412		22.76	ok		dungeon										
12103		22.18	ok		dungeon										
56072		22.0	ok		crafted										
23125		22.0	ok		dungeon										
81374		21.78	ok		rare										
60996		20.0	ok		dungeon										
60735		19.33	ok		dungeon										
61012		17.52	ok		rep										
18317		17.2	ok		dungeon										
14558		17.0	ok		rare										
13141		16.13	ok		dungeon										
41061		14.0	ok		rare										
61015		13.06	ok		dungeon										
60463		12.72	ok		dungeon										
19885		12.44	ok		zg										
19096		12.32	ok	H	rep										
19098		12.32	ok	A	rep										
60497		11.71	ok		dungeon										
18397		11.51	ok		dungeon										
60997		11.0	ok		dungeon										
83274		10.68	ok		rare										
61029		10.6	ok		dungeon										
22327		10.58	ok		dungeon										
51045		10.4	ok		dungeon										
20685		9.8	ok		rep										
18691		7.42	ok		dungeon										
13960		7.25	ok		dungeon										
18289		6.36	ok		dungeon										
33143		5.95	ok		rep										
18678		5.3	ok		rep										
#R
#S	Shoulders	1
19370		52.02	ok		bwl										
16917		51.8	ok		bwl										
16797		43.96	ok		mc										
20061		39.74	ok	A	pvp										
20176		39.74	ok	H	pvp										
22068		38.93	ok		dungeon										
84601		38.56	ok		rep										
18681		36.96	ok		dungeon										
11782		36.72	ok		dungeon										
83427		35.85	pvp		pvp	p									
19845		35.56	ok		zg										
83448		34.1	ok		dungeon										
13013		32.2	ok		rare										
22412		31.08	ok		dungeon										
47087		28.05	ok		bwl										
61027		27.77	ok		dungeon										
13185		27.45	ok		dungeon										
18720		27.26	ok		dungeon										
13374		24.49	ok		dungeon										
16689		24.1	ok		dungeon										
16695		23.43	ok		dungeon										
19050		21.46	ok		rep										
14139		19.45	ok		crafted										
83464		19.08	ok		dungeon										
47079		18.5	ok		mc										
16980		18.0	ok		rep										
16701		17.07	ok		dungeon										
19059		16.04	ok		rep										
55519		14.0	ok		crafted										
22405		13.22	ok		dungeon										
14633		12.83	ok		dungeon										
22305		11.66	ok		dungeon										
20686		11.6	ok		rep										
51047		10.3	ok		dungeon										
14538		9.54	ok		dungeon										
22758		7.0	ok		rep										
#R
#S	Cloak	1
19378		48.84	ok		bwl										
19857		45.2	ok		zg										
18811		39.58	ok		mc										
17078		38.02	ok		ony										
61753		37.49	ok		dungeon										
22711		29.36	ok		zg										
50430		27.51	ok		dungeon										
58208		25.0	ok		mc										
20697		24.24	ok		rare										
58224		23.72	ok		rep										
22330		23.26	ok		dungeon										
55056		22.6	ok		rep										
80506		21.54	ok		rep										
80606		21.54	ok		rep										
18509		20.6	ok		dungeon										
61544		20.34	ok		rare										
83456		19.6	ok		dungeon										
18496		19.6	ok		dungeon										
20691		18.42	ok		rep										
20218		17.48	ok		dungeon										
13376		16.96	ok		dungeon										
19430		16.36	ok		bwl										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
18208		14.82	ok		world										
12968		14.28	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
60500		12.7	ok		dungeon										
33129		11.66	ok		rep										
18389		11.66	ok		dungeon										
18510		10.6	ok		dungeon										
18743		10.0	ok		dungeon										
60549		9.0	ok		dungeon										
81373		8.48	ok		rare										
19870		7.4	ok		zg										
81122		6.36	ok		dungeon										
17061		5.3	ok		dungeon										
51048		4.24	ok		dungeon										
#R
#S	Chest	1
16916		69.6	ok		bwl										
61284		65.64	ok		kara10										
20034		64.04	ok		zg										
16798		63.86	ok		mc										
14152		61.72	ok		dungeon										
22069		59.85	ok		dungeon										
19145		58.2	ok		mc										
21183		57.32	ok		rep										
83426		57.26	pvp		pvp	p									
14136		52.72	ok		crafted										
19682		52.38	ok		rep										
80512		52.14	ok		rep										
80612		52.14	ok		rep										
65003		51.6	ok		world										
20032		49.5	ok		zg										
19399		47.32	ok		bwl										
55520		45.62	ok		crafted										
60425		43.92	ok		dungeon										
13314		43.8	ok		dungeon										
60542		43.09	ok		dungeon										
14340		43.0	ok		dungeon										
18385		41.43	ok		dungeon										
13388		37.5	ok		dungeon										
47088		34.64	ok		bwl										
47080		34.47	ok		mc										
16688		33.9	ok		dungeon										
11924		32.02	ok		dungeon										
19156		32.0	ok		rep										
58237		28.97	ok		mc										
16690		27.39	ok		dungeon										
33077		25.64	ok		bwl										
14138		24.64	ok		crafted										
16700		23.95	ok		dungeon										
55052		23.02	ok		rep										
14626		22.28	ok		dungeon										
61269		22.0	ok		kara10										
12462		21.92	ok		dungeon										
22652		21.0	ok		crafted										
18486		20.64	ok		dungeon										
18532		18.08	ok		dungeon										
61002		16.04	ok		rep										
22301		15.9	ok		dungeon										
10806		15.17	ok		dungeon										
60794		12.72	ok		dungeon										
61250		12.16	ok		kara10										
22756		12.0	ok		rep										
13346		6.73	ok		dungeon										
#R
#S	Wrists	1
19374		47.2	ok		bwl										
16918		36.9	ok		bwl										
21186		32.6	ok		rep										
16799		32.55	ok		mc										
61362		32.0	ok		crafted										
19595		31.54	pvp		pvp	p									
22063		27.37	ok		dungeon										
19596		27.14	pvp		pvp	p									
19846		26.83	ok		zg										
56096		24.94	ok		dungeon										
19135		23.82	ok		world										
18497		23.38	ok		dungeon										
61282		22.9	ok		kara10										
83425		22.6	pvp		pvp	p									
55036		20.48	ok		rep										
13107		18.02	ok		rare										
18263		18.0	ok		mc										
16683		16.55	ok		dungeon										
11962		15.9	ok		dungeon										
12626		15.49	ok		dungeon										
47089		13.74	ok		bwl										
22667		13.09	ok		rep										
60548		12.83	ok		dungeon										
14629		12.57	ok		dungeon										
22655		12.0	ok		crafted										
16697		11.9	ok		dungeon										
33124		11.51	ok		rep										
16703		11.51	ok		dungeon										
23129		11.23	ok		dungeon										
61245		9.52	ok		kara10										
47081		9.5	ok		mc										
13958		9.24	ok		dungeon										
22313		8.48	ok		dungeon										
#R
#S	Gloves	1
16913		47.96	ok		bwl										
61186		45.84	ok		kara10										
18808		44.38	ok		mc										
19929		42.5	ok		zg										
22066		41.74	ok		dungeon										
14146		40.6	ok		crafted										
16801		38.32	ok		mc										
61283		38.09	ok		kara10										
61363		35.82	ok		crafted										
13253		33.14	ok		dungeon										
80515		32.89	ok		rep										
80615		32.89	ok		rep										
18693		30.89	ok		dungeon										
60907		30.0	ok		rep										
47090		28.78	ok		bwl										
22256		28.57	ok		dungeon										
83421		26.54	pvp		pvp	p									
33127		26.29	ok		rep										
47082		25.6	ok		mc										
19369		25.36	ok		bwl										
18387		24.9	ok		dungeon										
18409		21.03	ok		dungeon										
18369		20.77	ok		dungeon										
18730		18.05	ok		dungeon										
19407		16.96	ok		bwl										
16684		16.66	ok		dungeon										
16979		16.0	ok		rep										
12554		15.34	ok		dungeon										
22654		15.0	ok		crafted										
23128		14.84	ok		dungeon										
61298		14.54	ok		kara10										
16692		12.81	ok		dungeon										
13181		11.75	ok		dungeon										
22304		11.66	ok		dungeon										
60424		11.38	ok		dungeon										
16705		11.36	ok		dungeon										
18408		9.54	ok		dungeon										
#R
#S	Waist	1
19388		55.4	ok		bwl										
16818		54.72	ok		bwl										
19136		50.96	ok		mc										
19400		50.73	ok		bwl										
18405		47.5	ok		dungeon										
16802		45.98	ok		mc										
22062		43.35	ok		dungeon										
61288		41.5	ok		kara10										
80514		37.11	ok		rep										
80614		37.11	ok		rep										
22716		36.42	ok		zg										
23126		34.84	ok		dungeon										
20047		33.36	ok	A	pvp										
20163		33.36	ok	H	pvp										
60626		33.32	ok		dungeon										
13956		31.74	ok		dungeon										
19090		28.6	ok	H	rep										
19094		28.6	ok	A	rep										
12589		28.08	ok		dungeon										
61568		27.91	ok		dungeon										
83420		25.66	pvp		pvp	p									
18740		25.15	ok		dungeon										
47083		24.99	ok		mc										
16685		23.04	ok		dungeon										
16696		22.37	ok		dungeon										
20217		21.03	ok		zg										
47091		20.62	ok		bwl										
19047		20.6	ok		rep										
60386		20.14	ok		rare										
13403		19.32	ok		dungeon										
16702		19.19	ok		dungeon										
58218		18.02	ok		rep										
18327		12.12	ok		dungeon										
11807		11.9	ok		dungeon										
60909		11.69	ok		rep										
22306		11.66	ok		dungeon										
61254		10.97	ok		kara10										
#R
#S	Legs	1
16915		68.27	ok		mc										
61361		64.12	ok		crafted										
58259		60.75	ok		rep										
22747		60.14	pvp	H	pvp	p									
22752		60.14	pvp	A	pvp	p									
22067		57.62	ok		dungeon										
61285		55.31	ok		kara10										
16796		54.68	ok		mc										
19683		53.5	ok		rep										
80516		50.23	ok		rep										
80616		50.23	ok		rep										
19895		49.2	ok		zg										
19165		43.0	ok		rep										
13170		42.48	ok		dungeon										
12965		38.04	ok		dungeon										
83423		36.78	pvp		pvp	p									
18745		35.7	ok		dungeon										
47092		32.26	ok		bwl										
61256		28.7	ok		kara10										
18545		27.26	ok		world										
47084		26.96	ok		mc										
60667		26.73	ok		dungeon										
55521		25.95	ok		crafted										
19385		24.84	ok		bwl										
16687		23.93	ok		dungeon										
13389		23.8	ok		dungeon										
18386		23.78	ok		dungeon										
10807		21.42	ok		dungeon										
14577		21.2	ok		dungeon										
18872		20.86	ok		mc										
14632		20.64	ok		dungeon										
16694		18.89	ok		dungeon										
16699		17.57	ok		dungeon										
14137		17.57	ok		crafted										
19899		17.44	ok		zg										
22342		16.96	ok		dungeon										
11929		16.36	ok		dungeon										
22303		15.9	ok		dungeon										
61033		14.84	ok		dungeon										
51025		13.37	ok		rare										
11841		9.76	ok		dungeon										
20674		9.0	ok		rep										
#R
#S	Boots	1
19438		64.32	ok		bwl										
61281		49.07	ok		kara10										
16912		45.26	ok		bwl										
19131		44.75	ok		world										
19897		44.28	ok		zg										
16800		41.13	ok		mc										
80513		40.68	ok		rep										
80613		40.68	ok		rep										
22064		39.26	ok		dungeon										
60411		37.96	ok		dungeon										
19684		36.84	ok		rep										
60430		34.96	ok		dungeon										
18102		34.96	ok		dungeon										
11822		31.54	ok		dungeon										
22231		30.68	ok		dungeon										
83424		30.66	pvp		pvp	p									
65035		30.0	ok		dungeon										
81261		29.0	ok		mc										
20054		26.48	ok	A	pvp										
20159		26.48	ok	H	pvp										
13101		26.09	ok		rare										
80843		24.0	ok		rep										
13391		23.68	ok		dungeon										
19391		23.18	ok		bwl										
14631		22.77	ok		dungeon										
47093		18.24	ok		bwl										
47085		18.24	ok		mc										
50190		16.87	ok		dungeon										
16682		16.66	ok		dungeon										
18697		16.56	ok		dungeon										
15802		16.53	ok		crafted										
61297		15.99	ok		kara10										
13282		15.47	ok		dungeon										
83266		14.54	ok		rare										
19437		14.28	ok		bwl										
22247		14.28	ok		dungeon										
60728		14.02	ok		rep										
19056		13.91	ok		rep										
18507		13.89	ok		dungeon										
16691		12.81	ok		dungeon										
61056		11.66	ok		dungeon										
22311		11.66	ok		dungeon										
22245		11.36	ok		dungeon										
16704		10.84	ok		dungeon										
81370		10.6	ok		rare										
18735		9.54	ok		dungeon										
18295		6.36	ok		dungeon										
#R
#S	Rings	2
19403		45.32	ok		bwl										
60622		38.2	ok		dungeon										
22721		36.54	ok		zg										
19138		36.38	ok		mc										
20682		35.66	ok		rep										
18403		35.48	ok		ony										
56059		34.96	ok		crafted										
61251		34.79	ok		kara10										
61004		34.3	ok		rep										
19893		33.2	ok		zg										
19147		33.0	ok		mc										
56032		32.45	ok		mc										
17110		32.09	ok		mc										
19397		30.0	ok		bwl										
56031		29.0	ok		kara10										
81379		27.75	ok		rare										
22339		27.6	ok		dungeon										
19905		27.1	ok		zg										
61032		26.48	ok		dungeon										
13001		26.2	ok		rare										
12543		25.94	ok		dungeon										
12545		25.94	ok		dungeon										
61588		25.6	ok		rare										
18543		23.82	ok		world										
58222		22.2	ok		rep										
22433		20.0	ok		dungeon										
83468		19.6	ok		dungeon										
56066		19.54	ok		dungeon										
13345		18.93	ok		dungeon										
21179		18.77	ok		rep										
60665		18.42	ok		dungeon										
60367		18.3	pvp		pvp	p									
19518		17.72	pvp		pvp	p									
19522		17.72	pvp		pvp	p									
60389		17.48	ok		rare										
13392		16.74	ok		dungeon										
55503		15.0	ok		world										
19863		13.76	ok		zg										
18395		13.76	ok		dungeon										
13283		13.63	ok		dungeon										
60415		13.58	ok		dungeon										
55360		13.38	ok		crafted										
19920		13.18	ok		zg										
18314		13.18	ok		dungeon										
19140		12.72	ok		mc										
60459		12.72	ok		dungeon										
22681		12.32	ok		rep										
13096		12.03	ok		rare										
61294		12.0	ok		kara10										
19382		11.9	ok		bwl										
61262		11.77	ok		kara10										
60505		11.66	ok		dungeon										
18022		11.64	ok		dungeon										
18103		11.15	ok		dungeon										
60725		10.6	ok		rep										
17045		10.6	ok		dungeon										
60793		9.39	ok		dungeon										
22257		9.39	ok		dungeon										
60005		9.0	pvp		pvp	p									
22334		8.2	ok		dungeon										
18398		7.94	ok		rep										
22326		7.65	ok		dungeon										
18684		7.42	ok		dungeon										
60368		7.37	pvp		pvp	p									
19434		6.36	ok		bwl										
61034		6.36	ok		dungeon										
#R
#S	Trinkets	2
19379		67.2	ok		bwl										
60464		37.6	ok		dungeon										
61450		37.6	ok		kara10										
60461		35.0	ok		dungeon										
61014		34.6	ok		dungeon										
83563		34.58	ok		rep										
61564		33.8	ok		dungeon										
61700		33.01	ok		dungeon										
60501		33.0	ok		dungeon										
55501		30.0	ok		world										
60551		29.6	ok		dungeon										
12930		29.0	ok		dungeon										
81364		26.6	ok		rare										
17064		23.84	ok		ony										
61299		22.0	ok		kara10										
13968		18.0	ok		dungeon										
11832		12.0	ok		dungeon										
61563		11.6	ok		dungeon										
55363		11.0	ok		crafted										
60559		11.0	ok		dungeon										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
19356		135.08	ok		bwl										
19355		127.73	ok		bwl										
33152		118.68	ok		ony										
18842		99.86	ok		mc										
20069		81.6	ok	A	pvp										
20220		81.6	ok	H	pvp										
55365		71.73	ok		crafted										
17113		70.36	ok		world										
19884		66.82	ok		zg										
61031		54.36	ok		dungeon										
22335		52.2	ok		dungeon										
80541		50.84	ok		rep										
80641		50.84	ok		rep										
23124		49.51	ok		dungeon										
20258		48.96	ok		zg										
18534		47.75	ok		dungeon										
20654		43.54	ok		rep										
19566		42.6	pvp		pvp	p									
19570		42.6	pvp		pvp	p									
60347		42.23	ok		dungeon										
13161		40.5	ok		dungeon										
60418		39.88	ok		dungeon										
944		36.0	ok		rare										
13249		33.1	ok		dungeon										
19101		31.96	ok		rep										
19102		31.96	ok		rep										
60383		31.35	ok		rare										
61264		30.0	ok		kara10										
13000		29.36	ok		rare										
61454		28.68	ok		kara10										
55366		28.04	ok		crafted										
19909		24.69	ok		zg										
33075		24.28	ok		bwl										
18311		23.56	ok		dungeon										
33148		23.02	ok		rep										
83471		22.33	ok		dungeon										
60333		21.2	ok		dungeon										
55060		19.3	ok		rep										
12532		18.02	ok		dungeon										
22394		17.59	ok		dungeon										
61567		17.33	ok		dungeon										
81375		16.96	ok		rare										
15854		16.49	ok		dungeon										
60546		15.69	ok		dungeon										
80542		14.41	ok		rep										
80642		14.41	ok		rep										
#R
#S	1H Weapon	1
19347		83.74	ok		bwl										
17103		61.72	ok		mc										
17070		61.32	ok		world										
61006		54.96	ok		rep										
18878		51.02	ok		mc										
20070		49.0	ok	A	pvp										
20214		49.0	ok	H	pvp										
19864		48.9	ok		zg										
20698		39.65	ok		rare										
19903		35.84	ok		zg										
22688		27.48	ok		rep										
22383		26.36	ok		crafted										
13964		22.48	ok		dungeon										
17015		22.0	ok		dungeon										
80529		20.71	ok		rep										
80629		20.71	ok		rep										
18396		20.48	ok		dungeon										
20720		19.0	ok		rare										
13360		18.6	ok		dungeon										
19964		18.58	ok		zg										
61022		14.86	ok		dungeon										
83259		12.65	ok		rare										
81018		11.0	ok		dungeon										
22332		9.0	ok		dungeon										
81360		9.0	ok		rare										
18491		8.3	ok		dungeon										
61566		6.36	ok		dungeon										
58225		6.36	ok		rep										
11922		6.0	ok		dungeon										
22266		5.3	ok		dungeon										
#R
#S	Off-hand	1
19366		46.72	ok		bwl										
19310		43.54	ok		rep										
19891		41.26	ok		zg										
19142		37.48	ok		mc										
83453		35.72	ok		dungeon										
61268		35.48	ok		kara10										
19315		33.0	ok		rep										
58213		31.68	ok		mc										
55361		31.66	ok		crafted										
22329		29.6	ok		dungeon										
80539		26.46	ok		rep										
80639		26.46	ok		rep										
22253		25.42	ok		dungeon										
60417		24.65	ok		dungeon										
23156		22.78	ok		dungeon										
18695		18.41	ok		dungeon										
17067		17.33	ok		ony										
13353		17.2	ok		dungeon										
13261		16.96	ok		dungeon										
80540		14.41	ok		rep										
80640		14.41	ok		rep										
21185		14.04	ok		rep										
15805		13.09	ok		dungeon										
60387		12.64	ok		rare										
83261		10.99	ok		rare										
55038		10.58	ok		rep										
81125		10.17	ok		dungeon										
18536		10.0	ok		dungeon										
13385		9.52	ok		dungeon										
19922		9.0	ok		zg										
60803		7.89	ok		dungeon										
4696		7.38	ok		rare										
55362		7.14	ok		rep										
22319		7.02	ok		dungeon										
11928		6.6	ok		dungeon										
#R
#S	Ranged	1
55134		38.84	ok		dungeon										
19367		29.72	ok		bwl										
19130		27.42	ok		world										
17077		21.6	ok		mc										
19861		18.0	ok		zg										
19108		16.0	ok		dungeon										
13938		15.24	ok		dungeon										
80544		15.24	ok		rep										
80644		15.24	ok		rep										
20672		14.54	ok		rep										
19927		12.44	ok		zg										
18761		11.66	ok		dungeon										
83467		11.12	ok		dungeon										
22408		11.0	ok		dungeon										
58253		11.0	ok		rep										
61286		11.0	ok		kara10										
19435		9.57	ok		bwl										
22254		7.22	ok		dungeon										
58205		6.36	ok		mc										
61019		5.3	ok		dungeon										
60805		4.24	ok		dungeon										
19967		2.15	ok		zg										
18483		1.72	ok		dungeon										
84602		1.72	ok		rep										
80545		0.86	ok		rep										
80645		0.86	ok		rep										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13396		0.0	ok		dungeon										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
33076		0.0	ok		bwl										
60427		0.0	ok		dungeon										
61020		0.0	ok		dungeon										
#R
]], ench = [[
#G	Head
	Healing and Spell Damage +18/Spell Hit +1%	29.6	ok			SpellPower:18|SpellHit:1
	+1% Haste	11.0	ok			Haste:1
#G	Neck/Ring
	+9 Frost Spell Damage	9.0	ok			Frost:9
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Arcane Spell Damage		ok			Arcane:6
#G	Shoulders
	+2% Haste	22.0	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Attack Speed +1%	11.0	ok			Haste:1
	Arcane Damage +20		ok			Arcane:20
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	4.24	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	29.6	ok			SpellPower:18|SpellHit:1
	+1% Haste	11.0	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
}, sets = [[
#X	c_arcanist_s_regalia	Arcanist's Regalia	T1		3,5,8	8	T	mc
#I	16802		Waist	
#I	16799		Wrist	
#I	16800		Feet	
#I	16801		Hands	
#I	16796		Legs	
#I	16797		Shoulder	
#I	16798		Chest	
#X	c_arcanist_s_vestments	Arcanist's Vestments	T1		3,5,8	8	T	mc
#I	47080		Chest	
#I	47081		Wrist	
#I	47082		Hands	
#I	47083		Waist	
#I	47084		Legs	
#I	47085		Feet	
#X	c_bloody_gladiator_s_regalia	Bloody Gladiator's Regalia	PvP		2,4,6,8	8	T	pvp
#I	83428		Head	
#I	83427		Shoulder	
#I	83426		Chest	
#I	83425		Wrist	
#I	83420		Waist	
#I	83424		Feet	
#I	83423		Legs	
#I	83421		Hands	
#X	c_dreadmist_raiment	Dreadmist Raiment	Dungeon		2,4,6,8	8	T	dungeon
#I	16705		Hands	
#X	c_dreamthread_regalia	Dreamthread Regalia	Crafted		2,4	4	T	crafted
#I	61360		Shoulder	
#I	61361		Legs	
#I	61362		Wrist	
#I	61363		Hands	
#X	c_enigma_regalia	Enigma Regalia	AQ40		3,5	5		aq40
#I	21344		Feet	
#I	21347		Head	
#I	21346		Legs	
#I	21345		Shoulder	
#X	c_flarecore_regalia	Flarecore Regalia	Crafted		2,4,6	6	T	crafted
#I	16979		Hands	
#I	19165		Legs	
#I	16980		Shoulder	
#I	19156		Chest	
#I	18263		Wrist	
#I	65035		Feet	
#X	c_frostfire_regalia	Frostfire Regalia	T3		2,4,6,8	9		naxx
#I	22502		Waist	
#I	22503		Wrist	
#I	22498		Head	
#I	22501		Hands	
#I	22497		Legs	
#I	22500		Feet	
#I	22499		Shoulder	
#I	23062		Finger	
#X	c_illusionist_s_attire	Illusionist's Attire	ZG		2,3,5	5	T	zg
#I	19959		Trinket	
#I	19846		Wrist	
#I	19845		Shoulder	
#I	20034		Chest	
#X	c_ironweave_battlesuit	Ironweave Battlesuit	Dungeon		2,4,6,8	8	T	dungeon
#I	22306		Waist	
#I	22311		Feet	
#I	22313		Wrist	
#I	22304		Hands	
#I	22305		Shoulder	
#I	22303		Legs	
#X	c_magister_s_regalia	Magister's Regalia	Dungeon		2,4,6,8	8	T	dungeon
#I	16686		Head	
#I	16687		Legs	
#I	16689		Shoulder	
#I	16688		Chest	
#X	c_mastercrafted_diamond_jewelry	Mastercrafted Diamond Jewelry	Crafted		2	2	T	crafted
#I	56096		Wrist	
#I	56064		Head	
#X	c_medivh_s_clarity	Medivh's Clarity	Kara 40		2	2		kara40
#I	61251		Finger	
#X	c_mooncloth_regalia	Mooncloth Regalia	Crafted		2,4,6	7	T	crafted
#I	14140		Head	
#I	14139		Shoulder	
#I	14138		Chest	
#I	18486		Chest	
#I	18409		Hands	
#I	14137		Legs	
#I	15802		Feet	
#X	c_necropile_raiment	Necropile Raiment	Dungeon		2,3,4,5	5	T	dungeon
#I	14632		Legs	
#I	14633		Shoulder	
#X	c_netherwind_regalia	Netherwind Regalia	T2		3,5,8	8	T	bwl
#I	16918		Wrist	
#I	16912		Feet	
#I	16914		Head	
#I	16917		Shoulder	
#I	16913		Hands	
#I	16915		Legs	
#I	16916		Chest	
#X	c_netherwind_vestments	Netherwind Vestments	T2		3,5,8	8	T	bwl
#I	47088		Chest	
#I	47089		Wrist	
#I	47090		Hands	
#I	47091		Waist	
#I	47092		Legs	
#I	47093		Feet	
#X	c_prayer_of_the_primal	Prayer of the Primal	ZG		2	2	T	zg
#I	19920		Finger	
#X	c_regalia_of_undead_cleansing	Regalia of Undead Cleansing	Not out		3	3		soon
#I	23091		Wrist	
#X	c_sorcerer_s_regalia	Sorcerer's Regalia	Dungeon		2,4,6,8	8	T	dungeon
#I	22062		Waist	
#I	22064		Feet	
#I	22065		Head	
#I	22066		Hands	
#I	22067		Legs	
#I	22068		Shoulder	
#I	22069		Chest	
#X	c_the_defiler_s_intent	The Defiler's Intent	PvP		2,3	3	T	pvp
#I	20176		Shoulder	
#I	20159		Feet	
#I	20163		Waist	
#X	c_the_highlander_s_intent	The Highlander's Intent	PvP		2,3	3	T	pvp
#I	20054		Feet	
#I	20061		Shoulder	
#X	c_trappings_of_vaulted_secrets	Trappings of Vaulted Secrets	AQ20		2,3	3		aq20
#I	21415		Back	
#X	c_vestments_of_the_devout	Vestments of the Devout	Dungeon		2,4,6,8	8	T	dungeon
#I	16696		Waist	
#I	16697		Wrist	
#I	16695		Shoulder	
#I	16694		Legs	
#X	c_zanzil_s_concentration	Zanzil's Concentration	ZG		2	2	T	zg
#I	19905		Finger	
]], src = [[
944	Rare spawn	World drop
1443	Rare spawn	World drop
3075	Rare spawn	World drop
4696	Rare spawn	World drop
10806	Sunken Temple	Sunken Temple
10807	Sunken Temple	Sunken Temple
10836	Sunken Temple	Sunken Temple
11782	Blackrock Depths	Blackrock Depths
11807	Blackrock Depths	Blackrock Depths
11822	Blackrock Depths	Blackrock Depths
11832	Blackrock Depths	Blackrock Depths
11839	Blackrock Depths	Blackrock Depths
11841	Blackrock Depths	Blackrock Depths
11922	Blackrock Depths	Blackrock Depths
11924	Blackrock Depths	Blackrock Depths
11928	Blackrock Depths	Blackrock Depths
11929	Blackrock Depths	Blackrock Depths
11962	Quest	Quest
12103	Stratholme	Stratholme
12462	Sunken Temple	Sunken Temple
12532	Blackrock Depths	Blackrock Depths
12543	Quest	Quest
12545	Quest	Quest
12554	Blackrock Depths	Blackrock Depths
12589	UBRS	Upper Blackrock Spire
12604	UBRS	Upper Blackrock Spire
12605	UBRS	Upper Blackrock Spire
12626	LBRS	Lower Blackrock Spire
12752	Quest	Quest
12926	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12965	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
13004	Rare spawn	World drop
13007	Rare spawn	World drop
13013	Rare spawn	World drop
13096	Rare spawn	World drop
13101	Rare spawn	World drop
13107	Rare spawn	World drop
13141	UBRS	Upper Blackrock Spire
13161	LBRS	Lower Blackrock Spire
13170	LBRS	Lower Blackrock Spire
13181	LBRS	Lower Blackrock Spire
13185	LBRS	Lower Blackrock Spire
13249	Quest	Quest
13253	LBRS	Lower Blackrock Spire
13261	LBRS	Lower Blackrock Spire
13282	LBRS	Lower Blackrock Spire
13283	LBRS	Lower Blackrock Spire
13314	Scholomance	Scholomance
13345	Stratholme	Stratholme
13346	Stratholme	Stratholme
13353	Stratholme	Stratholme
13360	Stratholme	Stratholme
13369	Stratholme	Stratholme
13374	Stratholme	Stratholme
13376	Stratholme	Stratholme
13385	Stratholme	Stratholme
13388	Stratholme	Stratholme
13389	Stratholme	Stratholme
13390	Stratholme	Stratholme
13391	Stratholme	Stratholme
13392	Stratholme	Stratholme
13396	Stratholme	Stratholme
13403	Stratholme	Stratholme
13534	Stratholme	Stratholme
13938	Scholomance	Scholomance
13956	Scholomance	Scholomance
13958	Scholomance	Scholomance
13960	Scholomance	Scholomance
13964	Scholomance	Scholomance
13968	Quest	Quest
13986	Quest	Quest
14136	Crafted	Crafted
14137	Crafted	Crafted
14138	Crafted	Crafted
14139	Crafted	Crafted
14140	Crafted	Crafted
14146	Crafted	Crafted
14152	Crafted	Crafted
14340	Scholomance	Scholomance
14538	Scholomance	Scholomance
14558	Rare spawn	World drop
14577	Scholomance	Scholomance
14626	Scholomance	Scholomance
14629	Scholomance	Scholomance
14631	Scholomance	Scholomance
14632	Scholomance	Scholomance
14633	Scholomance	Scholomance
15802	Crafted	Crafted
15805	Quest	Quest
15854	Quest	Quest
16682	Stratholme	Stratholme
16683	UBRS	Upper Blackrock Spire
16684	Scholomance	Scholomance
16685	Stratholme	Stratholme
16686	Scholomance	Scholomance
16687	Stratholme	Stratholme
16688	UBRS	Upper Blackrock Spire
16689	Scholomance	Scholomance
16690	UBRS	Upper Blackrock Spire
16691	Stratholme	Stratholme
16692	Stratholme	Stratholme
16693	Scholomance	Scholomance
16694	Stratholme	Stratholme
16695	UBRS	Upper Blackrock Spire
16696	UBRS	Upper Blackrock Spire
16697	Stratholme	Stratholme
16698	Scholomance	Scholomance
16699	Stratholme	Stratholme
16700	UBRS	Upper Blackrock Spire
16701	Scholomance	Scholomance
16702	Stratholme	Stratholme
16703	UBRS	Upper Blackrock Spire
16704	Stratholme	Stratholme
16705	Scholomance	Scholomance
16795	MC	Molten Core
16796	MC	Molten Core
16797	MC	Molten Core
16798	MC	Molten Core
16799	MC	Molten Core
16800	MC	Molten Core
16801	MC	Molten Core
16802	MC	Molten Core
16818	BWL	Blackwing Lair
16912	BWL	Blackwing Lair
16913	BWL	Blackwing Lair
16914	Ony	Onyxia's Lair
16915	MC	Molten Core
16916	BWL	Blackwing Lair
16917	BWL	Blackwing Lair
16918	BWL	Blackwing Lair
16979	Crafted	Crafted
16980	Crafted	Crafted
17015	Crafted	Crafted
17045	Quest	Quest
17061	Stratholme	Stratholme
17064	Ony	Onyxia's Lair
17067	Ony	Onyxia's Lair
17070	Azuregos	World boss
17077	MC	Molten Core
17078	Ony	Onyxia's Lair
17103	MC	Molten Core
17109	MC	Molten Core
17110	MC	Molten Core
17113	Lord Kazzak	World boss
18022	Quest	Quest
18102	UBRS	Upper Blackrock Spire
18103	UBRS	Upper Blackrock Spire
18208	Azuregos	World boss
18263	MC	Crafted
18289	Dire Maul (East)	Dire Maul (East)
18295	Dire Maul (East)	Dire Maul (East)
18311	Dire Maul (East)	Dire Maul (East)
18314	Dire Maul (East)	Dire Maul (East)
18317	Dire Maul (East)	Dire Maul (East)
18327	Dire Maul (East)	Dire Maul (East)
18338	Dire Maul (West)	Dire Maul (West)
18369	Quest	Quest
18385	Dire Maul (West)	Dire Maul (West)
18386	Dire Maul (West)	Dire Maul (West)
18387	Dire Maul (West)	Dire Maul (West)
18389	Dire Maul (West)	Dire Maul (West)
18395	Dire Maul (West)	Dire Maul (West)
18396	Dire Maul (West)	Dire Maul (West)
18397	Dire Maul (West)	Dire Maul (West)
18398	Hydraxian Waterlords	Reputation
18403	Ony	Quest
18405	Crafted	Crafted
18408	Crafted	Crafted
18409	Crafted	Crafted
18483	Dire Maul (North)	Dire Maul (North)
18486	Crafted	Crafted
18491	Quest	Quest
18496	Dire Maul (North)	Dire Maul (North)
18497	Dire Maul (North)	Dire Maul (North)
18507	Dire Maul (North)	Dire Maul (North)
18509	Crafted	Crafted
18510	Crafted	Crafted
18526	Dire Maul (North)	Dire Maul (North)
18532	Dire Maul (North)	Dire Maul (North)
18534	Dire Maul (North)	Dire Maul (North)
18536	Quest	Quest
18543	Lord Kazzak	World boss
18545	Azuregos	World boss
18678	Elemental Invasion	Event
18681	Scholomance	Scholomance
18684	Scholomance	Scholomance
18691	Scholomance	Scholomance
18693	Scholomance	Scholomance
18695	Scholomance	Scholomance
18697	Karazhan Crypt	Karazhan Crypt
18720	Stratholme	Stratholme
18727	Stratholme	Stratholme
18730	Stratholme	Stratholme
18735	Stratholme	Stratholme
18740	Stratholme	Stratholme
18743	Stratholme	Stratholme
18745	Stratholme	Stratholme
18761	Scholomance	Scholomance
18808	MC	Molten Core
18811	MC	Molten Core
18814	MC	Molten Core
18820	MC	Molten Core
18842	MC	Molten Core
18872	MC	Molten Core
18878	MC	Molten Core
19047	Crafted	Crafted
19050	Crafted	Crafted
19056	Crafted	Crafted
19059	Crafted	Crafted
19085	Stormpike Guard	Reputation
19086	Stormpike Guard	Reputation
19090	Stormpike Guard	Reputation
19094	Stormpike Guard	Reputation
19096	Stormpike Guard	Reputation
19098	Stormpike Guard	Reputation
19101	Stormpike Guard	Reputation
19102	Stormpike Guard	Reputation
19108	Quest	Quest
19130	Azuregos	World boss
19131	Azuregos	World boss
19132	Azuregos	World boss
19135	Lord Kazzak	World boss
19136	MC	Molten Core
19138	MC	Molten Core
19140	MC	Molten Core
19142	MC	Molten Core
19145	MC	Molten Core
19147	MC	Molten Core
19156	Crafted	Crafted
19165	Crafted	Crafted
19308	Stormpike Guard	Reputation
19310	Stormpike Guard	Reputation
19311	Stormpike Guard	Reputation
19315	Stormpike Guard	Reputation
19347	BWL	Blackwing Lair
19355	BWL	Blackwing Lair
19356	BWL	Blackwing Lair
19366	BWL	Quest
19367	BWL	Blackwing Lair
19369	BWL	Blackwing Lair
19370	BWL	Blackwing Lair
19371	BWL	Blackwing Lair
19374	BWL	Blackwing Lair
19375	BWL	Blackwing Lair
19378	BWL	Blackwing Lair
19379	BWL	Blackwing Lair
19382	BWL	Blackwing Lair
19385	BWL	Blackwing Lair
19388	BWL	Blackwing Lair
19391	BWL	Blackwing Lair
19397	BWL	Blackwing Lair
19399	BWL	Blackwing Lair
19400	BWL	Blackwing Lair
19403	BWL	Blackwing Lair
19407	BWL	Blackwing Lair
19426	Darkmoon Faire	Reputation
19430	BWL	Blackwing Lair
19434	BWL	Blackwing Lair
19435	BWL	Blackwing Lair
19437	BWL	Blackwing Lair
19438	BWL	Blackwing Lair
19518	Honor	PvP
19522	Honor	PvP
19566	Honor	PvP
19570	Honor	PvP
19595	Honor	PvP
19596	Honor	PvP
19600	Quest	Quest
19682	Crafted	Crafted
19683	Crafted	Crafted
19684	Crafted	Crafted
19845	ZG	Zul'Gurub
19846	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
19861	ZG	Zul'Gurub
19863	ZG	Zul'Gurub
19864	ZG	Zul'Gurub
19870	ZG	Zul'Gurub
19876	ZG	Zul'Gurub
19884	ZG	Zul'Gurub
19885	ZG	Zul'Gurub
19886	ZG	Zul'Gurub
19891	ZG	Zul'Gurub
19893	ZG	Zul'Gurub
19895	ZG	Zul'Gurub
19897	ZG	Zul'Gurub
19899	ZG	Zul'Gurub
19903	ZG	Zul'Gurub
19905	ZG	Zul'Gurub
19909	ZG	Zul'Gurub
19920	ZG	Zul'Gurub
19922	ZG	Zul'Gurub
19923	ZG	Zul'Gurub
19927	ZG	Zul'Gurub
19929	ZG	Zul'Gurub
19964	ZG	Zul'Gurub
19967	ZG	Zul'Gurub
19999	Crafted	Crafted
20032	ZG	Zul'Gurub
20034	ZG	Zul'Gurub
20047	Honor	PvP
20054	Honor	PvP
20061	Honor	PvP
20069	Honor	PvP
20070	Honor	PvP
20159	Honor	PvP
20163	Honor	PvP
20176	Honor	PvP
20214	Honor	PvP
20217	ZG	Quest
20218	Quest	Quest
20220	Honor	PvP
20258	ZG	Zul'Gurub
20654	Abyssal Council	Event
20672	Abyssal Council	Event
20674	Abyssal Council	Event
20682	Abyssal Council	Event
20685	Abyssal Council	Event
20686	Abyssal Council	Event
20691	Abyssal Council	Event
20697	Rare spawn	World drop
20698	Rare spawn	World drop
20720	Rare spawn	World drop
21179	Cenarion Circle	Reputation
21183	Cenarion Circle	Reputation
21185	Cenarion Circle	Reputation
21186	Cenarion Circle	Reputation
22062	Quest	Quest upgrade
22063	Quest	Quest upgrade
22064	Quest	Quest upgrade
22065	Quest	Quest upgrade
22066	Quest	Quest upgrade
22067	Quest	Quest upgrade
22068	Quest	Quest upgrade
22069	Quest	Quest upgrade
22225	UBRS	Upper Blackrock Spire
22231	LBRS	Lower Blackrock Spire
22245	Blackrock Depths	Blackrock Depths
22247	UBRS	Upper Blackrock Spire
22253	UBRS	Upper Blackrock Spire
22254	Blackrock Depths	Blackrock Depths
22256	Blackrock Depths	Blackrock Depths
22257	Blackrock Depths	Blackrock Depths
22266	Blackrock Depths	Blackrock Depths
22267	UBRS	Upper Blackrock Spire
22301	Stratholme	Stratholme
22302	UBRS	Upper Blackrock Spire
22303	Scholomance	Scholomance
22304	Dire Maul (East)	Dire Maul (East)
22305	Blackrock Depths	Blackrock Depths
22306	LBRS	Lower Blackrock Spire
22311	UBRS	Upper Blackrock Spire
22313	LBRS	Lower Blackrock Spire
22319	LBRS	Lower Blackrock Spire
22326	Scholomance	Scholomance
22327	Stratholme	Stratholme
22329	Stratholme	Stratholme
22330	Blackrock Depths	Blackrock Depths
22332	Scholomance	Scholomance
22334	Stratholme	Stratholme
22335	UBRS	Upper Blackrock Spire
22339	UBRS	Upper Blackrock Spire
22342	UBRS	Upper Blackrock Spire
22383	Crafted	Crafted
22394	Scholomance	Scholomance
22403	Stratholme	Stratholme
22405	Stratholme	Stratholme
22408	Stratholme	Stratholme
22412	Stratholme	Stratholme
22433	Scholomance	Scholomance
22652	Crafted	Crafted
22654	Crafted	Crafted
22655	Crafted	Crafted
22657	Argent Dawn	Reputation
22667	Argent Dawn	Reputation
22681	Argent Dawn	Reputation
22688	Argent Dawn	Reputation
22711	ZG	Zul'Gurub
22716	ZG	Zul'Gurub
22720	ZG	Zul'Gurub
22721	ZG	Zul'Gurub
22747	Honor	PvP
22752	Honor	PvP
22756	Crafted	Crafted
22757	Crafted	Crafted
22758	Crafted	Crafted
23124	Stratholme	Stratholme
23125	Stratholme	Stratholme
23126	Stratholme	Stratholme
23128	Dire Maul (West)	Dire Maul (West)
23129	Dire Maul (West)	Dire Maul (West)
23156	Scholomance	Scholomance
33075	BWL	Blackwing Lair
33076	BWL	Blackwing Lair
33077	BWL	Blackwing Lair
33124	Earthen Ring	Reputation
33127	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33143	Draenei Exiles	Reputation
33148	Draenei Exiles	Reputation
33152	Ony	Onyxia's Lair
33154	Ony	Onyxia's Lair
41061	Rare spawn	Rare spawn
47078	MC	Molten Core
47079	MC	Molten Core
47080	MC	Molten Core
47081	MC	Molten Core
47082	MC	Molten Core
47083	MC	Molten Core
47084	MC	Molten Core
47085	MC	Molten Core
47086	BWL	Blackwing Lair
47087	BWL	Blackwing Lair
47088	BWL	Blackwing Lair
47089	BWL	Blackwing Lair
47090	BWL	Blackwing Lair
47091	BWL	Blackwing Lair
47092	BWL	Blackwing Lair
47093	BWL	Blackwing Lair
50190	Karazhan Crypt	Karazhan Crypt
50430	The Black Morass	The Black Morass
51025	Rare spawn	Rare spawn
51045	Hateforge Quarry	Hateforge Quarry
51047	Hateforge Quarry	Hateforge Quarry
51048	Hateforge Quarry	Hateforge Quarry
55036	Wildhammer Clan	Reputation
55038	Wildhammer Clan	Reputation
55052	Crafted	Crafted
55056	Crafted	Crafted
55060	Crafted	Crafted
55134	Stormwind Vault	Stormwind Vault
55360	Crafted	Crafted
55361	Crafted	Crafted
55362	Crafted	Crafted
55363	Crafted	Crafted
55365	Crafted	Crafted
55366	Crafted	Crafted
55496	Cla'ckora	World boss
55501	Cla'ckora	World boss
55503	Cla'ckora	World boss
55518	Crafted	Crafted
55519	Crafted	Crafted
55520	Crafted	Crafted
55521	Crafted	Crafted
56031	K10	Crafted
56032	MC	Crafted
56059	Crafted	Crafted
56060	MC	Crafted
56064	Crafted	Crafted
56066	Crafted	Crafted
56067	Crafted	Crafted
56072	Crafted	Crafted
56096	Crafted	Crafted
58205	MC	Molten Core
58208	MC	Molten Core
58213	MC	Molten Core
58218	Thorium Brotherhood	Reputation
58221	Thorium Brotherhood	Reputation
58222	Thorium Brotherhood	Reputation
58224	Thorium Brotherhood	Reputation
58225	Argent Dawn	Reputation
58226	Argent Dawn	Reputation
58237	MC	Molten Core
58244	MC	Molten Core
58253	Shen'dralar	Reputation
58254	Shen'dralar	Reputation
58259	Shen'dralar	Reputation
60005	Honor	PvP
60333	Quest	Quest
60347	Quest	Quest
60367	Honor	PvP
60368	Honor	PvP
60383	Rare spawn	Rare spawn
60386	Rare spawn	Rare spawn
60387	Rare spawn	Rare spawn
60389	Rare spawn	Rare spawn
60408	Stormwind Vault	Stormwind Vault
60411	Stormwind Vault	Stormwind Vault
60412	Stormwind Vault	Stormwind Vault
60415	Stormwind Vault	Stormwind Vault
60417	Stormwind Vault	Stormwind Vault
60418	Stormwind Vault	Stormwind Vault
60419	Stormwind Vault	Stormwind Vault
60424	Stormwind Vault	Stormwind Vault
60425	Stormwind Vault	Stormwind Vault
60427	Stormwind Vault	Stormwind Vault
60430	Stormwind Vault	Stormwind Vault
60459	Quest	Quest
60461	Quest	Quest
60463	Quest	Quest
60464	Quest	Quest
60497	Quest	Quest
60500	Stormwind Vault	Stormwind Vault
60501	Stormwind Vault	Stormwind Vault
60505	Stormwind Vault	Stormwind Vault
60540	Hateforge Quarry	Hateforge Quarry
60542	Hateforge Quarry	Hateforge Quarry
60546	Hateforge Quarry	Hateforge Quarry
60548	Hateforge Quarry	Hateforge Quarry
60549	Hateforge Quarry	Hateforge Quarry
60551	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60622	Quest	Quest
60626	Quest	Quest
60665	Quest	Quest
60667	Quest	Quest
60724	Dalaran	Reputation
60725	Dalaran	Reputation
60728	Dalaran	Reputation
60735	Quest	Quest
60793	Karazhan Crypt	Karazhan Crypt
60794	Karazhan Crypt	Karazhan Crypt
60803	Karazhan Crypt	Karazhan Crypt
60805	Karazhan Crypt	Karazhan Crypt
60907	Crafted	Crafted
60909	Crafted	Crafted
60996	Quest	Quest
60997	Quest	Quest
61002	Wardens of Time	Reputation
61004	Wardens of Time	Reputation
61006	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61014	The Black Morass	The Black Morass
61015	The Black Morass	The Black Morass
61019	The Black Morass	The Black Morass
61020	The Black Morass	The Black Morass
61022	The Black Morass	The Black Morass
61025	The Black Morass	The Black Morass
61027	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61031	The Black Morass	The Black Morass
61032	The Black Morass	The Black Morass
61033	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61056	The Black Morass	The Black Morass
61186	K10	Crafted
61187	K10	Crafted
61245	K10	Lower Karazhan Halls
61250	K10	Lower Karazhan Halls
61251	K10	Lower Karazhan Halls
61252	K10	Lower Karazhan Halls
61254	K10	Lower Karazhan Halls
61256	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61264	K10	Lower Karazhan Halls
61268	K10	Lower Karazhan Halls
61269	K10	Lower Karazhan Halls
61281	K10	Lower Karazhan Halls
61282	K10	Lower Karazhan Halls
61283	K10	Lower Karazhan Halls
61284	K10	Lower Karazhan Halls
61285	K10	Lower Karazhan Halls
61286	K10	Lower Karazhan Halls
61288	K10	Lower Karazhan Halls
61294	K10	Lower Karazhan Halls
61297	K10	Lower Karazhan Halls
61298	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61361	Crafted	Crafted
61362	Crafted	Crafted
61363	Crafted	Crafted
61450	K10	Lower Karazhan Halls
61454	K10	Lower Karazhan Halls
61544	Rare spawn	Rare spawn
61563	Stormwind Vault	Stormwind Vault
61564	The Black Morass	The Black Morass
61566	The Black Morass	The Black Morass
61567	The Black Morass	The Black Morass
61568	The Black Morass	The Black Morass
61588	Rare spawn	Rare spawn
61593	Stormwind Vault	Stormwind Vault
61594	Stormwind Vault	Stormwind Vault
61700	The Black Morass	The Black Morass
61701	The Black Morass	The Black Morass
61703	Quest	Quest
61753	Quest	Quest
65003	Crafted	Crafted
65035	Crafted	Crafted
80506	Silvermoon Remnant	Reputation
80512	Silvermoon Remnant	Reputation
80513	Silvermoon Remnant	Reputation
80514	Silvermoon Remnant	Reputation
80515	Silvermoon Remnant	Reputation
80516	Silvermoon Remnant	Reputation
80529	Silvermoon Remnant	Reputation
80539	Silvermoon Remnant	Reputation
80540	Silvermoon Remnant	Reputation
80541	Silvermoon Remnant	Reputation
80542	Silvermoon Remnant	Reputation
80544	Silvermoon Remnant	Reputation
80545	Silvermoon Remnant	Reputation
80606	Revantusk Trolls	Reputation
80612	Revantusk Trolls	Reputation
80613	Revantusk Trolls	Reputation
80614	Revantusk Trolls	Reputation
80615	Revantusk Trolls	Reputation
80616	Revantusk Trolls	Reputation
80629	Revantusk Trolls	Reputation
80639	Revantusk Trolls	Reputation
80640	Revantusk Trolls	Reputation
80641	Revantusk Trolls	Reputation
80642	Revantusk Trolls	Reputation
80644	Revantusk Trolls	Reputation
80645	Revantusk Trolls	Reputation
80843	Elemental Invasion	Event
80850	Elemental Invasion	Event
81018	Stratholme	Stratholme
81122	Stratholme	Stratholme
81125	Stratholme	Stratholme
81261	MC	Molten Core
81360	Rare spawn	Rare spawn
81364	Rare spawn	Rare spawn
81370	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81375	Rare spawn	Rare spawn
81379	Rare spawn	Rare spawn
82950	Quest	Quest
83259	Rare spawn	Rare spawn
83261	Rare spawn	Rare spawn
83266	Rare spawn	Rare spawn
83274	Rare spawn	Rare spawn
83420	Honor	PvP
83421	Honor	PvP
83423	Honor	PvP
83424	Honor	PvP
83425	Honor	PvP
83426	Honor	PvP
83427	Honor	PvP
83428	Honor	PvP
83448	Karazhan Crypt	Karazhan Crypt
83451	Karazhan Crypt	Karazhan Crypt
83453	Karazhan Crypt	Karazhan Crypt
83456	Karazhan Crypt	Karazhan Crypt
83464	Karazhan Crypt	Karazhan Crypt
83465	Karazhan Crypt	Karazhan Crypt
83467	Karazhan Crypt	Karazhan Crypt
83468	Karazhan Crypt	Karazhan Crypt
83471	Karazhan Crypt	Karazhan Crypt
83472	Karazhan Crypt	Karazhan Crypt
83563	Abyssal Council	Event
84601	Wardens of Time	Reputation
84602	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.MAGE = { specs = { c1 = "c1", c2 = "c2", c3 = "c3" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c1 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c1 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c1 = "b" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c1 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c1 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c1 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c1 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c1 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "a" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c1 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c1 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c1 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c1 = "n" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c1 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c1 = "b" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c1 = "n" }, fx = { Shadow = 40 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c1 = "o" } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c1 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c1 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c1 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = { c1 = "a" }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = { c1 = "a" }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c1 = "o" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c1 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
          { n = "Blessed Wizard Oil", id = 23123, ic = "INV_Potion_138", tag = { c1 = "u" } },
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
        } },
      },
      c2 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c2 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c2 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c2 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c2 = "b" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c2 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c2 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c2 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c2 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c2 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c2 = "a" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c2 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c2 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c2 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c2 = "b" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c2 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c2 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c2 = "n" }, fx = { Shadow = 40 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c2 = "o" } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c2 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c2 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c2 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c2 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = { c2 = "a" }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = { c2 = "a" }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c2 = "o" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c2 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
          { n = "Blessed Wizard Oil", id = 23123, ic = "INV_Potion_138", tag = { c2 = "u" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "u" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c2 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c2 = "s" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c2 = "a" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, ic = "INV_Drink_16", tag = { c2 = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c2 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c2 = "u" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c2 = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c2 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c2 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c2 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c2 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c2 = "s" } },
        } },
      },
      c3 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c3 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c3 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c3 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c3 = "b" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c3 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c3 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c3 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c3 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c3 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c3 = "a" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c3 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c3 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c3 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c3 = "n" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c3 = "b" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c3 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c3 = "n" }, fx = { Shadow = 40 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c3 = "o" } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c3 = "a" } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c3 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c3 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c3 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = { c3 = "a" }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = { c3 = "a" }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c3 = "o" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c3 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
          { n = "Blessed Wizard Oil", id = 23123, ic = "INV_Potion_138", tag = { c3 = "u" } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c3 = "u" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c3 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c3 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c3 = "s" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c3 = "a" } },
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
} }
