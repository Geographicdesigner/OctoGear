-- OctoGear class data: Mage. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796859942-3368. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.MAGE = { version = "1796859942-3368", specs = {
  { key = "c1", name = "Arcane", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Arcane"] = 1, ["Intellect"] = 0.32, ["SpellHit"] = 25.39, ["SpellCrit"] = 14.97, ["Haste"] = 21.81 }, wsrc = "wowsims-turtle Arcane ST weights; hit from the Fire set (Arcane set gives 0) (estimated, pinned for review)", sheet = [[
#S	Head	1
60724		75.35	ok		rep										
61187		73.42	ok		kara10										
19375		72.62	ok		bwl										
56060		71.14	ok		mc										
19999		65.75	ok		rep										
16795		59.39	ok		mc										
22267		59.15	ok		dungeon										
56064		57.07	ok		dungeon										
47086		56.01	ok		bwl										
16914		55.29	ok		ony										
61252		48.74	ok		kara10										
83428		47.29	pvp		pvp	p									
22065		46.41	ok		dungeon										
47078		46.01	ok		mc										
19886		44.2	ok		zg										
18727		32.56	ok		dungeon										
60419		32.48	ok		dungeon										
60540		31.79	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
55518		24.48	ok		crafted										
22225		22.8	ok		dungeon										
13390		22.0	ok		dungeon										
18526		20.73	ok		dungeon										
80850		20.73	ok		rep										
60408		19.77	ok		dungeon										
82950		19.77	ok		dungeon										
22757		18.0	ok		rep										
16686		9.6	ok		dungeon										
12604		8.96	ok		dungeon										
11839		8.64	ok		dungeon										
16693		7.68	ok		dungeon										
14140		7.36	ok		crafted										
16698		7.36	ok		dungeon										
13986		6.4	ok		dungeon										
58226		5.76	ok		rep										
22720		4.8	ok		zg										
83451		4.8	ok		dungeon										
22302		4.8	ok		dungeon										
19132		4.48	ok		world										
3075		3.2	ok		rare										
#R
#S	Neck	1
19876		51.36	ok		zg										
56072		43.62	ok		crafted										
17109		41.01	ok		mc										
22403		36.95	ok		dungeon										
60996		36.78	ok		dungeon										
18814		36.24	ok		mc										
12103		28.27	ok		dungeon										
22657		23.52	ok		rep										
55496		23.2	ok		world										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
60997		21.81	ok		dungeon										
58221		19.45	ok		rep										
60412		18.81	ok		dungeon										
61703		18.56	ok		dungeon										
18317		17.21	ok		dungeon										
1443		16.76	ok		rare										
60735		13.24	ok		dungeon										
81374		12.16	ok		rare										
61012		10.56	ok		rep										
19371		5.76	ok		bwl										
14558		4.48	ok		rare										
13141		4.48	ok		dungeon										
60463		3.84	ok		dungeon										
19885		3.52	ok		zg										
61015		3.2	ok		dungeon										
61029		3.2	ok		dungeon										
18397		3.2	ok		dungeon										
19096		3.2	ok	H	rep										
19098		3.2	ok	A	rep										
22327		2.88	ok		dungeon										
51045		2.88	ok		dungeon										
60497		2.56	ok		dungeon										
83274		2.56	ok		rare										
18691		2.24	ok		dungeon										
20685		1.92	ok		rep										
18289		1.92	ok		dungeon										
13960		1.6	ok		dungeon										
18678		1.6	ok		rep										
33143		1.6	ok		rep										
#R
#S	Shoulders	1
16917		53.19	ok		bwl										
84601		47.81	ok		rep										
47087		44.29	ok		bwl										
19370		39.44	ok		bwl										
16797		38.09	ok		mc										
47079		33.21	ok		mc										
83448		31.79	ok		dungeon										
20061		25.44	ok	A	pvp										
20176		25.44	ok	H	pvp										
22068		25.44	ok		dungeon										
20686		25.39	ok		rep										
18681		25.12	ok		dungeon										
83427		22.48	pvp		pvp	p									
61027		20.56	ok		dungeon										
18720		20.09	ok		dungeon										
19845		18.72	ok		zg										
16980		18.0	ok		rep										
22412		17.76	ok		dungeon										
13013		17.4	ok		rare										
19059		15.0	ok		rep										
55519		14.0	ok		crafted										
13185		13.44	ok		dungeon										
13374		7.04	ok		dungeon										
16689		7.04	ok		dungeon										
22758		7.0	ok		rep										
16695		6.72	ok		dungeon										
83464		5.76	ok		dungeon										
19050		5.44	ok		rep										
14139		5.44	ok		crafted										
16701		4.8	ok		dungeon										
11782		3.84	ok		dungeon										
14633		3.52	ok		dungeon										
22305		3.52	ok		dungeon										
22405		3.52	ok		dungeon										
14538		2.88	ok		dungeon										
51047		2.56	ok		dungeon										
#R
#S	Cloak	1
19857		51.59	ok		zg										
18811		42.69	ok		mc										
18509		40.36	ok		dungeon										
19378		38.48	ok		bwl										
55056		36.39	ok		rep										
58208		30.97	ok		mc										
22330		28.91	ok		dungeon										
58224		27.97	ok		rep										
17078		25.44	ok		ony										
22711		24.92	ok		zg										
20691		24.05	ok		rep										
20697		21.28	ok		rare										
50430		19.2	ok		dungeon										
83456		18.17	ok		dungeon										
18496		18.17	ok		dungeon										
20218		17.53	ok		dungeon										
83465		16.0	ok		dungeon										
61544		15.6	ok		rare										
61593		15.0	ok		dungeon										
60549		14.97	ok		dungeon										
80506		14.88	ok		rep										
80606		14.88	ok		rep										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
13376		5.12	ok		dungeon										
19430		4.16	ok		bwl										
18208		4.16	ok		world										
12968		3.84	ok		dungeon										
33129		3.52	ok		rep										
60500		3.52	ok		dungeon										
18389		3.52	ok		dungeon										
18510		3.2	ok		dungeon										
81373		2.56	ok		rare										
18743		2.24	ok		dungeon										
19870		1.92	ok		zg										
81122		1.92	ok		dungeon										
17061		1.6	ok		dungeon										
51048		1.28	ok		dungeon										
#R
#S	Chest	1
83426		68.88	pvp		pvp	p									
61284		65.51	ok		kara10										
65003		65.39	ok		world										
16798		62.11	ok		mc										
20034		60.07	ok		zg										
22069		59.15	ok		dungeon										
14152		58.81	ok		dungeon										
19145		57.74	ok		mc										
19682		56.55	ok		rep										
16916		55.29	ok		bwl										
47088		51.69	ok		bwl										
80512		51.51	ok		rep										
80612		51.51	ok		rep										
47080		51.47	ok		mc										
60425		47.4	ok		dungeon										
21183		47.01	ok		rep										
55520		46.83	ok		crafted										
60542		39.49	ok		dungeon										
55052		32.4	ok		rep										
19156		32.0	ok		rep										
18385		31.16	ok		dungeon										
19399		31.04	ok		bwl										
20032		29.36	ok		zg										
13314		26.4	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
11924		21.84	ok		dungeon										
13388		21.4	ok		dungeon										
22652		21.0	ok		crafted										
22756		12.0	ok		rep										
14626		11.84	ok		dungeon										
16688		9.92	ok		dungeon										
58237		8.0	ok		mc										
16690		7.68	ok		dungeon										
16700		6.72	ok		dungeon										
14138		6.4	ok		crafted										
18486		5.76	ok		dungeon										
12462		5.44	ok		dungeon										
22301		4.8	ok		dungeon										
18532		4.16	ok		dungeon										
61002		3.84	ok		rep										
60794		3.84	ok		dungeon										
14136		3.84	ok		crafted										
10806		3.52	ok		dungeon										
61250		3.2	ok		kara10										
13346		1.6	ok		dungeon										
#R
#S	Wrists	1
19374		53.59	ok		bwl										
21186		46.39	ok		rep										
61362		45.86	ok		crafted										
16918		25.8	ok		bwl										
19595		24.88	pvp		pvp	p									
47089		23.52	ok		bwl										
19596		21.92	pvp		pvp	p									
16799		20.8	ok		mc										
19135		19.13	ok		world										
47081		18.24	ok		mc										
18263		18.0	ok		mc										
56096		17.92	ok		dungeon										
22063		17.84	ok		dungeon										
19846		17.52	ok		zg										
83425		15.2	pvp		pvp	p									
18497		15.2	ok		dungeon										
55036		14.56	ok		rep										
61282		14.2	ok		kara10										
22655		12.0	ok		crafted										
13107		5.44	ok		rare										
16683		4.8	ok		dungeon										
11962		4.8	ok		dungeon										
12626		4.48	ok		dungeon										
22667		3.52	ok		rep										
14629		3.52	ok		dungeon										
60548		3.52	ok		dungeon										
33124		3.2	ok		rep										
16697		3.2	ok		dungeon										
16703		3.2	ok		dungeon										
23129		2.88	ok		dungeon										
61245		2.56	ok		kara10										
22313		2.56	ok		dungeon										
13958		2.24	ok		dungeon										
#R
#S	Gloves	1
61186		57.1	ok		kara10										
18808		56.86	ok		mc										
47090		55.87	ok		bwl										
19929		47.59	ok		zg										
14146		45.14	ok		crafted										
22066		43.87	ok		dungeon										
47082		42.91	ok		mc										
16913		42.09	ok		bwl										
33127		38.39	ok		rep										
61283		34.49	ok		kara10										
60907		30.0	ok		rep										
13253		27.92	ok		dungeon										
61363		27.24	ok		crafted										
16801		24.44	ok		mc										
80515		24.2	ok		rep										
80615		24.2	ok		rep										
83421		19.88	pvp		pvp	p									
18387		19.77	ok		dungeon										
22256		19.52	ok		dungeon										
18369		18.17	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
19369		6.4	ok		bwl										
18409		5.76	ok		dungeon										
19407		5.12	ok		bwl										
18730		4.8	ok		dungeon										
23128		4.48	ok		dungeon										
16684		4.48	ok		dungeon										
12554		4.16	ok		dungeon										
61298		3.84	ok		kara10										
18693		3.84	ok		dungeon										
22304		3.52	ok		dungeon										
60424		3.2	ok		dungeon										
16692		3.2	ok		dungeon										
18408		2.88	ok		dungeon										
16705		2.88	ok		dungeon										
13181		2.88	ok		dungeon										
#R
#S	Waist	1
19388		68.18	ok		bwl										
16818		54.15	ok		bwl										
61288		46.59	ok		kara10										
22062		45.87	ok		dungeon										
16802		45.15	ok		mc										
19136		45.09	ok		mc										
19400		38.84	ok		bwl										
18405		34.97	ok		dungeon										
20047		34.89	ok	A	pvp										
20163		34.89	ok	H	pvp										
61568		33.09	ok		dungeon										
47083		32.13	ok		mc										
13956		31.47	ok		dungeon										
22716		31.24	ok		zg										
47091		26.44	ok		bwl										
60626		25.88	ok		dungeon										
80514		23.12	ok		rep										
80614		23.12	ok		rep										
19090		21.2	ok	H	rep										
19094		21.2	ok	A	rep										
83420		17.52	pvp		pvp	p									
18740		14.84	ok		dungeon										
12589		14.76	ok		dungeon										
16685		6.72	ok		dungeon										
16696		6.4	ok		dungeon										
60386		6.08	ok		rare										
20217		5.44	ok		zg										
13403		5.44	ok		dungeon										
16702		5.44	ok		dungeon										
19047		5.44	ok		rep										
58218		5.44	ok		rep										
23126		4.48	ok		dungeon										
22306		3.52	ok		dungeon										
11807		3.2	ok		dungeon										
61254		2.88	ok		kara10										
60909		2.88	ok		rep										
18327		2.88	ok		dungeon										
#R
#S	Legs	1
61285		61.27	ok		kara10										
19683		56.19	ok		rep										
22747		54.45	pvp	H	pvp	p									
22752		54.45	pvp	A	pvp	p									
16915		53.61	ok		mc										
58259		49.01	ok		rep										
47092		47.05	ok		bwl										
22067		46.01	ok		dungeon										
61361		45.93	ok		crafted										
18545		43.68	ok		world										
19165		43.0	ok		rep										
47084		42.45	ok		mc										
16796		42.33	ok		mc										
13170		36.56	ok		dungeon										
80516		34.76	ok		rep										
80616		34.76	ok		rep										
19895		34.4	ok		zg										
83423		27.16	pvp		pvp	p									
61256		26.29	ok		kara10										
12965		24.12	ok		dungeon										
55521		24.0	ok		crafted										
18745		20.08	ok		dungeon										
19385		18.81	ok		bwl										
20674		14.97	ok		rep										
60667		7.68	ok		dungeon										
13389		6.4	ok		dungeon										
14577		6.4	ok		dungeon										
16687		6.4	ok		dungeon										
18386		6.4	ok		dungeon										
14632		5.76	ok		dungeon										
10807		5.76	ok		dungeon										
22342		5.12	ok		dungeon										
22303		4.8	ok		dungeon										
16694		4.8	ok		dungeon										
19899		4.48	ok		zg										
61033		4.48	ok		dungeon										
18872		4.48	ok		mc										
16699		4.48	ok		dungeon										
14137		4.48	ok		crafted										
11929		3.84	ok		dungeon										
51025		3.84	ok		rare										
11841		2.24	ok		dungeon										
#R
#S	Boots	1
61281		51.55	ok		kara10										
19131		35.2	ok		world										
47093		34.8	ok		bwl										
16800		34.09	ok		mc										
19897		33.84	ok		zg										
16912		32.12	ok		bwl										
22231		31.15	ok		dungeon										
65035		30.0	ok		dungeon										
19438		29.23	ok		bwl										
80513		27.12	ok		rep										
80613		27.12	ok		rep										
19684		26.48	ok		rep										
22064		26.12	ok		dungeon										
11822		24.88	ok		dungeon										
60430		23.12	ok		dungeon										
18102		23.12	ok		dungeon										
83424		22.52	pvp		pvp	p									
47085		20.8	ok		mc										
20054		20.56	ok	A	pvp										
20159		20.56	ok	H	pvp										
13101		16.52	ok		rare										
81261		16.12	ok		mc										
14631		14.2	ok		dungeon										
19056		13.0	ok		rep										
13391		11.8	ok		dungeon										
83266		7.88	ok		rare										
19391		5.44	ok		bwl										
60411		5.12	ok		dungeon										
50190		4.48	ok		dungeon										
16682		4.48	ok		dungeon										
15802		4.48	ok		crafted										
18697		4.48	ok		dungeon										
61297		4.16	ok		kara10										
13282		4.16	ok		dungeon										
19437		3.84	ok		bwl										
60728		3.84	ok		rep										
22247		3.84	ok		dungeon										
18507		3.84	ok		dungeon										
61056		3.52	ok		dungeon										
22311		3.52	ok		dungeon										
16691		3.2	ok		dungeon										
81370		3.2	ok		rare										
18735		2.88	ok		dungeon										
16704		2.88	ok		dungeon										
22245		2.88	ok		dungeon										
18295		1.92	ok		dungeon										
#R
#S	Rings	2
19403		50.23	ok		bwl										
60622		44.59	ok		dungeon										
61004		41.41	ok		rep										
22339		41.39	ok		dungeon										
19397		40.81	ok		bwl										
61251		39.73	ok		kara10										
19893		39.59	ok		zg										
61588		39.39	ok		rare										
22721		35.85	ok		zg										
18403		35.53	ok		ony										
56031		34.97	ok		kara10										
60725		33.2	ok		rep										
19147		33.0	ok		mc										
56032		30.85	ok		mc										
19905		29.55	ok		zg										
58222		28.59	ok		rep										
20682		27.52	ok		rep										
22433		25.97	ok		dungeon										
56059		23.12	ok		crafted										
81379		22.92	ok		rare										
17110		22.52	ok		mc										
61032		20.56	ok		dungeon										
13001		20.24	ok		rare										
12543		20.24	ok		dungeon										
12545		20.24	ok		dungeon										
19138		19.36	ok		mc										
18543		19.13	ok		world										
83468		18.17	ok		dungeon										
60389		17.53	ok		rare										
21179		17.53	ok		rep										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
55503		15.0	ok		world										
18103		14.97	ok		dungeon										
60367		14.6	pvp		pvp	p									
60665		13.24	ok		dungeon										
13392		12.96	ok		dungeon										
61294		12.0	ok		kara10										
60415		11.0	ok		dungeon										
60005		9.0	pvp		pvp	p									
13345		5.44	ok		dungeon										
56066		5.12	ok		dungeon										
19140		3.84	ok		mc										
19863		3.84	ok		zg										
60459		3.84	ok		dungeon										
18395		3.84	ok		dungeon										
13283		3.84	ok		dungeon										
60505		3.52	ok		dungeon										
55360		3.52	ok		crafted										
19382		3.2	ok		bwl										
19920		3.2	ok		zg										
22681		3.2	ok		rep										
61262		3.2	ok		kara10										
18022		3.2	ok		dungeon										
17045		3.2	ok		dungeon										
13096		3.2	ok		rare										
18314		3.2	ok		dungeon										
60793		2.56	ok		dungeon										
22257		2.56	ok		dungeon										
18398		2.24	ok		rep										
22334		2.24	ok		dungeon										
18684		2.24	ok		dungeon										
19434		1.92	ok		bwl										
61034		1.92	ok		dungeon										
22326		1.92	ok		dungeon										
60368		1.6	pvp		pvp	p									
#R
#S	Trinkets	2
19379		94.78	ok		bwl										
60501		65.43	ok		dungeon										
60464		62.2	ok		dungeon										
60551		55.33	ok		dungeon										
61564		53.98	ok		dungeon										
60461		51.78	ok		dungeon										
61450		51.39	ok		kara10										
61014		48.39	ok		dungeon										
61299		43.62	ok		kara10										
81364		35.2	ok		rare										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
13968		29.94	ok		dungeon										
12930		29.0	ok		dungeon										
61563		25.39	ok		dungeon										
55363		21.81	ok		crafted										
60559		21.81	ok		dungeon										
58254		16.0	ok		rep										
11832		12.0	ok		dungeon										
17064		5.12	ok		ony										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
22589		211.02	ok		dungeon										
22630		189.22	ok		dungeon										
19356		123.22	ok		bwl										
19355		115.63	ok		bwl										
33152		103.93	ok		ony										
20069		86.14	ok	A	pvp										
20220		86.14	ok	H	pvp										
19884		80.98	ok		zg										
18842		78.85	ok		mc										
55365		66.07	ok		crafted										
22335		58.59	ok		dungeon										
61031		58.23	ok		dungeon										
80541		53.91	ok		rep										
80641		53.91	ok		rep										
17113		50.4	ok		world										
23124		47.17	ok		dungeon										
18534		42.45	ok		dungeon										
81375		39.12	ok		rare										
60347		38.25	ok		dungeon										
20258		37.12	ok		zg										
20654		36.88	ok		rep										
19566		35.2	pvp		pvp	p									
19570		35.2	pvp		pvp	p									
61264		30.0	ok		kara10										
60418		28.48	ok		dungeon										
60333		26.4	ok		dungeon										
13161		22.0	ok		dungeon										
19101		20.12	ok		rep										
19102		20.12	ok		rep										
55366		20.09	ok		crafted										
13249		9.6	ok		dungeon										
22631		8.96	ok		dungeon										
22632		8.96	ok		dungeon										
60383		8.64	ok		rare										
13000		8.0	ok		rare										
61454		7.36	ok		kara10										
33148		6.4	ok		rep										
19909		6.08	ok		zg										
33075		5.76	ok		bwl										
83471		5.76	ok		dungeon										
18311		5.76	ok		dungeon										
12532		5.44	ok		dungeon										
55060		5.12	ok		rep										
61567		4.8	ok		dungeon										
22394		4.8	ok		dungeon										
80542		3.84	ok		rep										
80642		3.84	ok		rep										
15854		3.84	ok		dungeon										
60546		3.52	ok		dungeon										
#R
#S	1H Weapon	1
19347		69.44	ok		bwl										
61006		64.31	ok		rep										
17103		58.81	ok		mc										
17070		58.17	ok		world										
20070		54.97	ok	A	pvp										
20214		54.97	ok	H	pvp										
18878		49.25	ok		mc										
17015		43.62	ok		dungeon										
19864		37.8	ok		zg										
20698		33.92	ok		rare										
19903		26.56	ok		zg										
22383		21.92	ok		crafted										
22688		21.56	ok		rep										
20720		19.0	ok		rare										
13964		16.56	ok		dungeon										
19964		16.0	ok		zg										
61594		16.0	ok		dungeon										
22332		14.97	ok		dungeon										
81360		14.97	ok		rare										
18396		14.56	ok		dungeon										
80529		14.24	ok		rep										
80629		14.24	ok		rep										
83259		12.0	ok		rare										
13360		11.2	ok		dungeon										
81018		11.0	ok		dungeon										
11922		6.0	ok		dungeon										
61566		1.92	ok		dungeon										
58225		1.92	ok		rep										
18491		1.92	ok		dungeon										
22266		1.6	ok		dungeon										
#R
#S	Off-hand	1
58213		53.34	ok		mc										
22329		49.36	ok		dungeon										
19891		46.91	ok		zg										
19366		37.84	ok		bwl										
61268		35.53	ok		kara10										
19308		34.0	ok		rep										
19315		33.0	ok		rep										
19142		31.56	ok		mc										
60387		25.39	ok		rare										
55361		23.52	ok		crafted										
22253		20.24	ok		dungeon										
80539		18.2	ok		rep										
80639		18.2	ok		rep										
60417		17.56	ok		dungeon										
19922		14.97	ok		zg										
23156		13.16	ok		dungeon										
18695		5.44	ok		dungeon										
13261		5.12	ok		dungeon										
17067		4.8	ok		ony										
13353		4.8	ok		dungeon										
80540		3.84	ok		rep										
80640		3.84	ok		rep										
83453		3.84	ok		dungeon										
15805		3.52	ok		dungeon										
83261		3.2	ok		rare										
21185		3.2	ok		rep										
19310		2.88	ok		rep										
55038		2.88	ok		rep										
13385		2.56	ok		dungeon										
81125		2.56	ok		dungeon										
18536		2.24	ok		dungeon										
55362		1.92	ok		rep										
60803		1.6	ok		dungeon										
22319		1.6	ok		dungeon										
11928		1.6	ok		dungeon										
4696		1.6	ok		rare										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	+1% Haste	21.81	ok			Haste:1
	Healing and Spell Damage +18/Spell Hit +1%	43.39	ok			SpellPower:18|SpellHit:1
#G	Neck/Ring
	+6 Arcane Spell Damage	6.0	ok			Arcane:6
	+9 Frost Spell Damage		ok			Frost:9
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	43.62	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Arcane Damage +20	20.0	ok			Arcane:20
	Attack Speed +1%	21.81	ok			Haste:1
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	1.28	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	43.39	ok			SpellPower:18|SpellHit:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	+1% Haste	21.81	ok			Haste:1
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c2", name = "Fire", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Fire"] = 1, ["Intellect"] = 0.59, ["SpellHit"] = 25.39, ["SpellCrit"] = 27.05, ["Haste"] = 13.26 }, wsrc = "wowsims-turtle Fire ST weights (Turtle-updated mage sim, alpha)", sheet = [[
#S	Head	1
19375		103.26	ok		bwl										
60724		95.53	ok		rep										
19999		77.83	ok		rep										
61252		76.95	ok		kara10										
16914		74.39	ok		ony										
56060		68.01	ok		mc										
83428		66.39	pvp		pvp	p									
16795		66.14	ok		mc										
22267		64.01	ok		dungeon										
80850		63.67	ok		rep										
56064		63.55	ok		dungeon										
22065		63.08	ok		dungeon										
61187		60.37	ok		kara10										
3075		48.9	ok		rare										
19886		46.9	ok		zg										
47086		40.03	ok		bwl										
18526		37.67	ok		dungeon										
60540		37.19	ok		dungeon										
60419		36.26	ok		dungeon										
60408		35.9	ok		dungeon										
82950		35.9	ok		dungeon										
18727		34.72	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
13390		28.75	ok		dungeon										
55518		28.26	ok		crafted										
22225		26.85	ok		dungeon										
47078		19.16	ok		mc										
22757		18.0	ok		rep										
16686		17.7	ok		dungeon										
12604		16.52	ok		dungeon										
11839		15.93	ok		dungeon										
16693		14.16	ok		dungeon										
14140		13.57	ok		crafted										
16698		13.57	ok		dungeon										
13986		11.8	ok		dungeon										
58226		10.62	ok		rep										
22720		8.85	ok		zg										
83451		8.85	ok		dungeon										
22302		8.85	ok		dungeon										
19132		8.26	ok		world										
#R
#S	Neck	1
19876		46.32	ok		zg										
60996		40.31	ok		dungeon										
22403		39.11	ok		dungeon										
18814		38.13	ok		mc										
58221		35.31	ok		rep										
17109		35.16	ok		mc										
60412		34.13	ok		dungeon										
18317		31.18	ok		dungeon										
12103		30.7	ok		dungeon										
56072		26.52	ok		crafted										
22657		26.49	ok		rep										
55496		25.9	ok		world										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
1443		21.62	ok		rare										
61703		20.72	ok		dungeon										
81374		15.67	ok		rare										
60735		15.13	ok		dungeon										
60997		13.26	ok		dungeon										
61012		12.72	ok		rep										
19371		10.62	ok		bwl										
14558		8.26	ok		rare										
13141		8.26	ok		dungeon										
60463		7.08	ok		dungeon										
19885		6.49	ok		zg										
61015		5.9	ok		dungeon										
61029		5.9	ok		dungeon										
18397		5.9	ok		dungeon										
19096		5.9	ok	H	rep										
19098		5.9	ok	A	rep										
22327		5.31	ok		dungeon										
51045		5.31	ok		dungeon										
60497		4.72	ok		dungeon										
83274		4.72	ok		rare										
18691		4.13	ok		dungeon										
20685		3.54	ok		rep										
18289		3.54	ok		dungeon										
13960		2.95	ok		dungeon										
18678		2.95	ok		rep										
33143		2.95	ok		rep										
#R
#S	Shoulders	1
16917		57.24	ok		bwl										
16797		54.49	ok		mc										
19370		44.03	ok		bwl										
84601		39.26	ok		rep										
83448		37.19	ok		dungeon										
18720		36.49	ok		dungeon										
47079		31.18	ok		mc										
20061		30.03	ok	A	pvp										
20176		30.03	ok	H	pvp										
22068		30.03	ok		dungeon										
18681		29.44	ok		dungeon										
83427		26.26	pvp		pvp	p									
20686		25.39	ok		rep										
19845		24.39	ok		zg										
13013		22.8	ok		rare										
61027		22.72	ok		dungeon										
22412		22.62	ok		dungeon										
47087		21.52	ok		bwl										
13185		18.03	ok		dungeon										
16980		18.0	ok		rep										
19059		15.0	ok		rep										
55519		14.0	ok		crafted										
13374		12.98	ok		dungeon										
16689		12.98	ok		dungeon										
16695		12.39	ok		dungeon										
83464		10.62	ok		dungeon										
19050		10.03	ok		rep										
14139		10.03	ok		crafted										
16701		8.85	ok		dungeon										
11782		7.08	ok		dungeon										
22758		7.0	ok		rep										
14633		6.49	ok		dungeon										
22305		6.49	ok		dungeon										
22405		6.49	ok		dungeon										
14538		5.31	ok		dungeon										
51047		4.72	ok		dungeon										
#R
#S	Cloak	1
19857		54.29	ok		zg										
18509		52.44	ok		dungeon										
58208		43.05	ok		mc										
19378		42.26	ok		bwl										
58224		40.05	ok		rep										
18811		36.57	ok		mc										
55056		36.39	ok		rep										
83456		32.95	ok		dungeon										
18496		32.95	ok		dungeon										
22330		31.88	ok		dungeon										
20218		31.77	ok		dungeon										
17078		30.03	ok		ony										
60549		27.05	ok		dungeon										
22711		26.54	ok		zg										
20697		22.36	ok		rare										
50430		21.9	ok		dungeon										
51048		21.36	ok		dungeon										
13007		21.0	ok		rare										
20691		17.39	ok		rep										
80506		17.31	ok		rep										
80606		17.31	ok		rep										
61544		16.95	ok		rare										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
13376		9.44	ok		dungeon										
19430		7.67	ok		bwl										
18208		7.67	ok		world										
12968		7.08	ok		dungeon										
33129		6.49	ok		rep										
60500		6.49	ok		dungeon										
18389		6.49	ok		dungeon										
18510		5.9	ok		dungeon										
81373		4.72	ok		rare										
18743		4.13	ok		dungeon										
19870		3.54	ok		zg										
81122		3.54	ok		dungeon										
17061		2.95	ok		dungeon										
#R
#S	Chest	1
19145		85.95	ok		mc										
83426		83.93	pvp		pvp	p									
16916		74.39	ok		bwl										
14152		74.13	ok		dungeon										
61284		69.83	ok		kara10										
16798		67.78	ok		mc										
20034		66.55	ok		zg										
60425		65.42	ok		dungeon										
65003		65.39	ok		world										
21183		65.03	ok		rep										
22069		64.01	ok		dungeon										
19682		60.06	ok		rep										
80512		55.83	ok		rep										
80612		55.83	ok		rep										
60542		54.54	ok		dungeon										
55520		51.42	ok		crafted										
47088		39.44	ok		bwl										
19399		36.98	ok		bwl										
47080		36.6	ok		mc										
20032		35.57	ok		zg										
18385		34.67	ok		dungeon										
19156		32.0	ok		rep										
13314		31.8	ok		dungeon										
13388		26.8	ok		dungeon										
11924		25.08	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
16688		18.29	ok		dungeon										
14626		15.08	ok		dungeon										
58237		14.75	ok		mc										
16690		14.16	ok		dungeon										
16700		12.39	ok		dungeon										
22756		12.0	ok		rep										
55052		11.8	ok		rep										
14138		11.8	ok		crafted										
18486		10.62	ok		dungeon										
12462		10.03	ok		dungeon										
22301		8.85	ok		dungeon										
18532		7.67	ok		dungeon										
61002		7.08	ok		rep										
60794		7.08	ok		dungeon										
14136		7.08	ok		crafted										
10806		6.49	ok		dungeon										
61250		5.9	ok		kara10										
13346		2.95	ok		dungeon										
#R
#S	Wrists	1
19374		56.29	ok		bwl										
21186		46.39	ok		rep										
19135		34.72	ok		world										
61362		30.65	ok		crafted										
16918		29.85	ok		bwl										
19595		27.31	pvp		pvp	p									
16799		24.85	ok		mc										
19596		23.54	pvp		pvp	p									
22063		21.08	ok		dungeon										
19846		20.49	ok		zg										
56096		19.54	ok		dungeon										
18263		18.0	ok		mc										
83425		17.9	pvp		pvp	p									
18497		17.9	ok		dungeon										
61282		16.9	ok		kara10										
55036		16.72	ok		rep										
22655		12.0	ok		crafted										
13107		10.03	ok		rare										
16683		8.85	ok		dungeon										
11962		8.85	ok		dungeon										
12626		8.26	ok		dungeon										
47089		6.49	ok		bwl										
22667		6.49	ok		rep										
14629		6.49	ok		dungeon										
60548		6.49	ok		dungeon										
33124		5.9	ok		rep										
16697		5.9	ok		dungeon										
16703		5.9	ok		dungeon										
23129		5.31	ok		dungeon										
61245		4.72	ok		kara10										
22313		4.72	ok		dungeon										
47081		4.13	ok		mc										
13958		4.13	ok		dungeon										
#R
#S	Gloves	1
18808		84.99	ok		mc										
14146		72.0	ok		crafted										
16913		58.49	ok		bwl										
19929		50.29	ok		zg										
61283		49.54	ok		kara10										
22066		47.65	ok		dungeon										
61186		43.78	ok		kara10										
33127		38.39	ok		rep										
18408		38.31	ok		dungeon										
18387		35.9	ok		dungeon										
47090		33.65	ok		bwl										
18369		32.95	ok		dungeon										
47082		31.88	ok		mc										
60907		30.0	ok		rep										
13253		29.54	ok		dungeon										
61363		29.13	ok		crafted										
16801		29.03	ok		mc										
60424		28.9	ok		dungeon										
80515		26.9	ok		rep										
80615		26.9	ok		rep										
22256		22.49	ok		dungeon										
83421		22.31	pvp		pvp	p									
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
19369		11.8	ok		bwl										
18409		10.62	ok		dungeon										
19407		9.44	ok		bwl										
18730		8.85	ok		dungeon										
23128		8.26	ok		dungeon										
16684		8.26	ok		dungeon										
12554		7.67	ok		dungeon										
61298		7.08	ok		kara10										
18693		7.08	ok		dungeon										
22304		6.49	ok		dungeon										
16692		5.9	ok		dungeon										
16705		5.31	ok		dungeon										
13181		5.31	ok		dungeon										
#R
#S	Waist	1
19388		73.58	ok		bwl										
19136		61.49	ok		mc										
16818		59.01	ok		bwl										
18405		53.8	ok		dungeon										
16802		50.01	ok		mc										
22062		49.65	ok		dungeon										
61288		49.29	ok		kara10										
20047		48.59	ok	A	pvp										
20163		48.59	ok	H	pvp										
19400		42.08	ok		bwl										
13956		36.6	ok		dungeon										
61568		36.49	ok		dungeon										
47083		34.72	ok		mc										
22716		33.13	ok		zg										
60626		28.31	ok		dungeon										
80514		27.44	ok		rep										
80614		27.44	ok		rep										
19090		23.9	ok	H	rep										
19094		23.9	ok	A	rep										
83420		20.49	pvp		pvp	p									
11807		19.9	ok		dungeon										
12589		19.62	ok		dungeon										
18740		18.08	ok		dungeon										
16685		12.39	ok		dungeon										
16696		11.8	ok		dungeon										
60386		11.21	ok		rare										
47091		10.03	ok		bwl										
20217		10.03	ok		zg										
13403		10.03	ok		dungeon										
16702		10.03	ok		dungeon										
19047		10.03	ok		rep										
58218		10.03	ok		rep										
23126		8.26	ok		dungeon										
22306		6.49	ok		dungeon										
61254		5.31	ok		kara10										
60909		5.31	ok		rep										
18327		5.31	ok		dungeon										
#R
#S	Legs	1
16915		72.98	ok		mc										
22747		70.31	pvp	H	pvp	p									
22752		70.31	pvp	A	pvp	p									
58259		67.03	ok		rep										
61361		65.57	ok		crafted										
22067		64.03	ok		dungeon										
61285		63.7	ok		kara10										
16796		60.62	ok		mc										
19683		60.24	ok		rep										
19165		43.0	ok		rep										
19895		39.8	ok		zg										
80516		39.62	ok		rep										
80616		39.62	ok		rep										
13170		38.72	ok		dungeon										
47092		38.26	ok		bwl										
47084		35.31	ok		mc										
19385		34.13	ok		bwl										
83423		30.67	pvp		pvp	p									
12965		28.44	ok		dungeon										
20674		27.05	ok		rep										
18745		25.21	ok		dungeon										
55521		24.0	ok		crafted										
61256		21.52	ok		kara10										
18545		14.16	ok		world										
60667		14.16	ok		dungeon										
13389		11.8	ok		dungeon										
14577		11.8	ok		dungeon										
16687		11.8	ok		dungeon										
18386		11.8	ok		dungeon										
14632		10.62	ok		dungeon										
10807		10.62	ok		dungeon										
22342		9.44	ok		dungeon										
22303		8.85	ok		dungeon										
16694		8.85	ok		dungeon										
19899		8.26	ok		zg										
61033		8.26	ok		dungeon										
18872		8.26	ok		mc										
16699		8.26	ok		dungeon										
14137		8.26	ok		crafted										
11929		7.08	ok		dungeon										
51025		7.08	ok		rare										
11841		4.13	ok		dungeon										
#R
#S	Boots	1
61281		55.06	ok		kara10										
16800		50.49	ok		mc										
81261		39.44	ok		mc										
19131		37.9	ok		world										
19897		37.08	ok		zg										
16912		36.44	ok		bwl										
22231		36.01	ok		dungeon										
83266		33.31	ok		rare										
19438		32.47	ok		bwl										
80513		31.44	ok		rep										
80613		31.44	ok		rep										
22064		30.44	ok		dungeon										
19684		30.26	ok		rep										
65035		30.0	ok		dungeon										
13369		29.0	ok		dungeon										
60430		27.44	ok		dungeon										
18102		27.44	ok		dungeon										
11822		27.31	ok		dungeon										
83424		25.49	pvp		pvp	p									
20054		22.72	ok	A	pvp										
20159		22.72	ok	H	pvp										
13101		19.49	ok		rare										
14631		16.9	ok		dungeon										
13391		15.85	ok		dungeon										
19056		13.0	ok		rep										
19391		10.03	ok		bwl										
60411		9.44	ok		dungeon										
47093		8.85	ok		bwl										
47085		8.85	ok		mc										
50190		8.26	ok		dungeon										
16682		8.26	ok		dungeon										
15802		8.26	ok		crafted										
18697		8.26	ok		dungeon										
61297		7.67	ok		kara10										
13282		7.67	ok		dungeon										
19437		7.08	ok		bwl										
60728		7.08	ok		rep										
22247		7.08	ok		dungeon										
18507		7.08	ok		dungeon										
61056		6.49	ok		dungeon										
22311		6.49	ok		dungeon										
16691		5.9	ok		dungeon										
81370		5.9	ok		rare										
18735		5.31	ok		dungeon										
16704		5.31	ok		dungeon										
22245		5.31	ok		dungeon										
18295		3.54	ok		dungeon										
#R
#S	Rings	2
19403		53.47	ok		bwl										
22721		50.36	ok		zg										
18403		49.77	ok		ony										
60622		47.29	ok		dungeon										
56031		47.05	ok		kara10										
56032		45.36	ok		mc										
19893		42.29	ok		zg										
22339		41.39	ok		dungeon										
61588		39.39	ok		rare										
22433		38.05	ok		dungeon										
18543		34.72	ok		world										
61004		34.21	ok		rep										
19905		33.06	ok		zg										
19147		33.0	ok		mc										
83468		32.95	ok		dungeon										
61251		32.8	ok		kara10										
19397		32.26	ok		bwl										
60389		31.77	ok		rare										
21179		31.77	ok		rep										
58222		31.29	ok		rep										
20682		30.49	ok		rep										
56059		27.44	ok		crafted										
18103		27.05	ok		dungeon										
60665		26.13	ok		dungeon										
19138		25.57	ok		mc										
17110		25.49	ok		mc										
81379		24.54	ok		rare										
12926		24.0	ok		dungeon										
33154		23.0	ok		ony										
61032		22.72	ok		dungeon										
13001		22.13	ok		rare										
12543		22.13	ok		dungeon										
12545		22.13	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
56067		16.0	ok		dungeon										
60367		15.95	pvp		pvp	p									
55503		15.0	ok		world										
13392		13.77	ok		dungeon										
61294		12.0	ok		kara10										
60415		11.0	ok		dungeon										
13345		10.03	ok		dungeon										
56066		9.44	ok		dungeon										
60005		9.0	pvp		pvp	p									
19140		7.08	ok		mc										
19863		7.08	ok		zg										
60459		7.08	ok		dungeon										
18395		7.08	ok		dungeon										
13283		7.08	ok		dungeon										
60505		6.49	ok		dungeon										
55360		6.49	ok		crafted										
19382		5.9	ok		bwl										
60725		5.9	ok		rep										
19920		5.9	ok		zg										
22681		5.9	ok		rep										
61262		5.9	ok		kara10										
18022		5.9	ok		dungeon										
17045		5.9	ok		dungeon										
13096		5.9	ok		rare										
18314		5.9	ok		dungeon										
60793		4.72	ok		dungeon										
22257		4.72	ok		dungeon										
18398		4.13	ok		rep										
22334		4.13	ok		dungeon										
18684		4.13	ok		dungeon										
19434		3.54	ok		bwl										
61034		3.54	ok		dungeon										
22326		3.54	ok		dungeon										
60368		2.95	pvp		pvp	p									
#R
#S	Trinkets	2
19379		94.78	ok		bwl										
60551		79.49	ok		dungeon										
61564		56.68	ok		dungeon										
60461		55.31	ok		dungeon										
13968		54.1	ok		dungeon										
60464		53.65	ok		dungeon										
61450		51.39	ok		kara10										
61014		48.39	ok		dungeon										
60501		39.78	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
61299		26.52	ok		kara10										
61563		25.39	ok		dungeon										
81364		21.9	ok		rare										
55363		13.26	ok		crafted										
60559		13.26	ok		dungeon										
11832		12.0	ok		dungeon										
17064		9.44	ok		ony										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
22630		221.21	ok		dungeon										
22589		219.66	ok		dungeon										
19356		155.21	ok		bwl										
19355		124.27	ok		bwl										
33152		123.57	ok		ony										
20069		113.0	ok	A	pvp										
20220		113.0	ok	H	pvp										
18842		100.11	ok		mc										
19884		83.68	ok		zg										
55365		72.55	ok		crafted										
23124		61.95	ok		dungeon										
61031		61.47	ok		dungeon										
22335		61.29	ok		dungeon										
18534		58.31	ok		dungeon										
80541		56.88	ok		rep										
80641		56.88	ok		rep										
17113		55.8	ok		world										
20258		41.44	ok		zg										
20654		39.31	ok		rep										
19566		37.9	pvp		pvp	p									
19570		37.9	pvp		pvp	p									
55366		36.49	ok		crafted										
944		36.0	ok		rare										
60347		34.29	ok		dungeon										
60418		32.26	ok		dungeon										
61264		30.0	ok		kara10										
13161		28.75	ok		dungeon										
19101		24.44	ok		rep										
19102		24.44	ok		rep										
13249		17.7	ok		dungeon										
22631		16.52	ok		dungeon										
22632		16.52	ok		dungeon										
60383		15.93	ok		rare										
13000		14.75	ok		rare										
61454		13.57	ok		kara10										
33148		11.8	ok		rep										
60333		11.8	ok		dungeon										
19909		11.21	ok		zg										
33075		10.62	ok		bwl										
83471		10.62	ok		dungeon										
18311		10.62	ok		dungeon										
12532		10.03	ok		dungeon										
55060		9.44	ok		rep										
81375		9.44	ok		rare										
61567		8.85	ok		dungeon										
22394		8.85	ok		dungeon										
80542		7.08	ok		rep										
80642		7.08	ok		rep										
15854		7.08	ok		dungeon										
60546		6.49	ok		dungeon										
#R
#S	1H Weapon	1
17103		74.13	ok		mc										
19347		74.03	ok		bwl										
17070		72.95	ok		world										
20070		67.05	ok	A	pvp										
20214		67.05	ok	H	pvp										
61006		65.93	ok		rep										
18878		45.29	ok		mc										
19864		41.85	ok		zg										
20698		35.54	ok		rare										
19903		28.72	ok		zg										
22332		27.05	ok		dungeon										
81360		27.05	ok		rare										
17015		26.52	ok		dungeon										
22688		23.72	ok		rep										
22383		23.54	ok		crafted										
22266		19.95	ok		dungeon										
20720		19.0	ok		rare										
13964		18.72	ok		dungeon										
18396		16.72	ok		dungeon										
80529		16.13	ok		rep										
80629		16.13	ok		rep										
19964		16.0	ok		zg										
13360		13.9	ok		dungeon										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
11922		6.0	ok		dungeon										
61566		3.54	ok		dungeon										
58225		3.54	ok		rep										
18491		3.54	ok		dungeon										
#R
#S	Off-hand	1
22329		61.44	ok		dungeon										
58213		55.5	ok		mc										
19891		49.88	ok		zg										
61268		49.77	ok		kara10										
19366		41.08	ok		bwl										
19311		40.0	ok		rep										
19142		33.72	ok		mc										
19315		33.0	ok		rep										
19922		27.05	ok		zg										
55361		26.49	ok		crafted										
60387		25.39	ok		rare										
22253		22.13	ok		dungeon										
80539		20.9	ok		rep										
80639		20.9	ok		rep										
81125		20.72	ok		dungeon										
60417		19.72	ok		dungeon										
23156		16.67	ok		dungeon										
61025		16.0	ok		dungeon										
18695		10.03	ok		dungeon										
13261		9.44	ok		dungeon										
17067		8.85	ok		ony										
13353		8.85	ok		dungeon										
80540		7.08	ok		rep										
80640		7.08	ok		rep										
83453		7.08	ok		dungeon										
15805		6.49	ok		dungeon										
83261		5.9	ok		rare										
21185		5.9	ok		rep										
19310		5.31	ok		rep										
55038		5.31	ok		rep										
13385		4.72	ok		dungeon										
18536		4.13	ok		dungeon										
55362		3.54	ok		rep										
60803		2.95	ok		dungeon										
22319		2.95	ok		dungeon										
11928		2.95	ok		dungeon										
4696		2.95	ok		rare										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	+1% Haste	13.26	ok			Haste:1
	Healing and Spell Damage +18/Spell Hit +1%	43.39	ok			SpellPower:18|SpellHit:1
#G	Neck/Ring
	+6 Arcane Spell Damage		ok			Arcane:6
	+9 Frost Spell Damage		ok			Frost:9
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	26.52	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Arcane Damage +20		ok			Arcane:20
	Attack Speed +1%	13.26	ok			Haste:1
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	2.36	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	43.39	ok			SpellPower:18|SpellHit:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	+1% Haste	13.26	ok			Haste:1
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c3", name = "Frost", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Frost"] = 1, ["Intellect"] = 0.5, ["SpellHit"] = 25, ["SpellCrit"] = 15, ["Haste"] = 13 }, wsrc = "Estimate from wowsims-turtle Fire weights, less crit for Frost (estimated, pinned for review)", sheet = [[
#S	Head	1
60724		80.0	ok		rep										
19375		77.0	ok		bwl										
19999		65.0	ok		rep										
16795		63.5	ok		mc										
22267		62.0	ok		dungeon										
56064		61.0	ok		dungeon										
16914		60.0	ok		ony										
61187		58.5	ok		kara10										
56060		55.5	ok		mc										
83428		52.0	pvp		pvp	p									
61252		51.5	ok		kara10										
22065		49.5	ok		dungeon										
19886		46.0	ok		zg										
60419		35.0	ok		dungeon										
60540		35.0	ok		dungeon										
18727		34.0	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
55518		27.0	ok		crafted										
13390		26.5	ok		dungeon										
47086		26.0	ok		bwl										
22225		25.5	ok		dungeon										
18526		24.0	ok		dungeon										
80850		24.0	ok		rep										
60408		22.5	ok		dungeon										
82950		22.5	ok		dungeon										
22757		18.0	ok		rep										
47078		18.0	ok		mc										
16686		15.0	ok		dungeon										
12604		14.0	ok		dungeon										
11839		13.5	ok		dungeon										
16693		12.0	ok		dungeon										
14140		11.5	ok		crafted										
16698		11.5	ok		dungeon										
13986		10.0	ok		dungeon										
58226		9.0	ok		rep										
22720		7.5	ok		zg										
83451		7.5	ok		dungeon										
22302		7.5	ok		dungeon										
19132		7.0	ok		world										
3075		5.0	ok		rare										
#R
#S	Neck	1
19876		44.5	ok		zg										
22403		38.0	ok		dungeon										
18814		37.5	ok		mc										
17109		34.0	ok		mc										
12103		29.5	ok		dungeon										
60996		28.0	ok		dungeon										
56072		26.0	ok		crafted										
22657		25.5	ok		rep										
55496		25.0	ok		world										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
58221		22.0	ok		rep										
23125		22.0	ok		dungeon										
60412		21.0	ok		dungeon										
61703		20.0	ok		dungeon										
1443		20.0	ok		rare										
18317		18.5	ok		dungeon										
60735		14.5	ok		dungeon										
81374		14.5	ok		rare										
41061		14.0	ok		rare										
60997		13.0	ok		dungeon										
61012		12.0	ok		rep										
19371		9.0	ok		bwl										
14558		7.0	ok		rare										
13141		7.0	ok		dungeon										
60463		6.0	ok		dungeon										
19885		5.5	ok		zg										
61015		5.0	ok		dungeon										
61029		5.0	ok		dungeon										
18397		5.0	ok		dungeon										
19096		5.0	ok	H	rep										
19098		5.0	ok	A	rep										
22327		4.5	ok		dungeon										
51045		4.5	ok		dungeon										
60497		4.0	ok		dungeon										
83274		4.0	ok		rare										
18691		3.5	ok		dungeon										
20685		3.0	ok		rep										
18289		3.0	ok		dungeon										
13960		2.5	ok		dungeon										
18678		2.5	ok		rep										
33143		2.5	ok		rep										
#R
#S	Shoulders	1
16917		55.5	ok		bwl										
19370		42.5	ok		bwl										
16797		41.0	ok		mc										
84601		39.0	ok		rep										
83448		35.0	ok		dungeon										
11782		30.0	ok		dungeon										
20061		28.5	ok	A	pvp										
20176		28.5	ok	H	pvp										
22068		28.5	ok		dungeon										
18681		28.0	ok		dungeon										
20686		25.0	ok		rep										
83427		25.0	pvp		pvp	p									
18720		23.0	ok		dungeon										
19845		22.5	ok		zg										
61027		22.0	ok		dungeon										
22412		21.0	ok		dungeon										
13013		21.0	ok		rare										
47087		20.0	ok		bwl										
47079		18.5	ok		mc										
16980		18.0	ok		rep										
13185		16.5	ok		dungeon										
19059		15.0	ok		rep										
55519		14.0	ok		crafted										
13374		11.0	ok		dungeon										
16689		11.0	ok		dungeon										
16695		10.5	ok		dungeon										
83464		9.0	ok		dungeon										
19050		8.5	ok		rep										
14139		8.5	ok		crafted										
16701		7.5	ok		dungeon										
22758		7.0	ok		rep										
14633		5.5	ok		dungeon										
22305		5.5	ok		dungeon										
22405		5.5	ok		dungeon										
14538		4.5	ok		dungeon										
51047		4.0	ok		dungeon										
#R
#S	Cloak	1
19857		53.0	ok		zg										
19378		41.0	ok		bwl										
18509		40.0	ok		dungeon										
55056		36.0	ok		rep										
18811		35.5	ok		mc										
58208		31.0	ok		mc										
22330		30.5	ok		dungeon										
17078		28.5	ok		ony										
58224		28.0	ok		rep										
22711		26.0	ok		zg										
20697		22.0	ok		rare										
50430		21.0	ok		dungeon										
83456		20.0	ok		dungeon										
18496		20.0	ok		dungeon										
20218		19.0	ok		dungeon										
20691		16.5	ok		rep										
80506		16.5	ok		rep										
80606		16.5	ok		rep										
61544		16.5	ok		rare										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
60549		15.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
13376		8.0	ok		dungeon										
19430		6.5	ok		bwl										
18208		6.5	ok		world										
12968		6.0	ok		dungeon										
33129		5.5	ok		rep										
60500		5.5	ok		dungeon										
18389		5.5	ok		dungeon										
18510		5.0	ok		dungeon										
81373		4.0	ok		rare										
18743		3.5	ok		dungeon										
19870		3.0	ok		zg										
81122		3.0	ok		dungeon										
17061		2.5	ok		dungeon										
51048		2.0	ok		dungeon										
#R
#S	Chest	1
83426		70.5	pvp		pvp	p									
61284		68.0	ok		kara10										
16798		65.5	ok		mc										
65003		65.0	ok		world										
20034		64.0	ok		zg										
22069		62.0	ok		dungeon										
14152		61.0	ok		dungeon										
19145		60.5	ok		mc										
16916		60.0	ok		bwl										
19682		58.5	ok		rep										
80512		54.0	ok		rep										
80612		54.0	ok		rep										
21183		51.0	ok		rep										
60425		51.0	ok		dungeon										
55520		49.5	ok		crafted										
14136		46.0	ok		crafted										
14340		43.0	ok		dungeon										
60542		41.5	ok		dungeon										
19399		35.0	ok		bwl										
47080		34.5	ok		mc										
20032		33.5	ok		zg										
18385		33.5	ok		dungeon										
19156		32.0	ok		rep										
13314		30.0	ok		dungeon										
47088		25.5	ok		bwl										
13388		25.0	ok		dungeon										
11924		24.0	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
16688		15.5	ok		dungeon										
14626		14.0	ok		dungeon										
58237		12.5	ok		mc										
22756		12.0	ok		rep										
16690		12.0	ok		dungeon										
16700		10.5	ok		dungeon										
55052		10.0	ok		rep										
14138		10.0	ok		crafted										
18486		9.0	ok		dungeon										
12462		8.5	ok		dungeon										
22301		7.5	ok		dungeon										
18532		6.5	ok		dungeon										
61002		6.0	ok		rep										
60794		6.0	ok		dungeon										
10806		5.5	ok		dungeon										
61250		5.0	ok		kara10										
13346		2.5	ok		dungeon										
#R
#S	Wrists	1
19374		55.0	ok		bwl										
21186		46.0	ok		rep										
61362		29.5	ok		crafted										
16918		28.5	ok		bwl										
19595		26.5	pvp		pvp	p									
16799		23.5	ok		mc										
19596		23.0	pvp		pvp	p									
19135		21.5	ok		world										
22063		20.0	ok		dungeon										
19846		19.5	ok		zg										
56096		19.0	ok		dungeon										
18263		18.0	ok		mc										
83425		17.0	pvp		pvp	p									
18497		17.0	ok		dungeon										
61282		16.0	ok		kara10										
55036		16.0	ok		rep										
22655		12.0	ok		crafted										
13107		8.5	ok		rare										
16683		7.5	ok		dungeon										
11962		7.5	ok		dungeon										
12626		7.0	ok		dungeon										
47089		5.5	ok		bwl										
22667		5.5	ok		rep										
14629		5.5	ok		dungeon										
60548		5.5	ok		dungeon										
33124		5.0	ok		rep										
16697		5.0	ok		dungeon										
16703		5.0	ok		dungeon										
23129		4.5	ok		dungeon										
61245		4.0	ok		kara10										
22313		4.0	ok		dungeon										
47081		3.5	ok		mc										
13958		3.5	ok		dungeon										
#R
#S	Gloves	1
18808		59.5	ok		mc										
19929		49.0	ok		zg										
14146		47.0	ok		crafted										
22066		46.0	ok		dungeon										
16913		45.0	ok		bwl										
61186		42.0	ok		kara10										
33127		38.0	ok		rep										
61283		36.5	ok		kara10										
47090		32.0	ok		bwl										
47082		30.5	ok		mc										
60907		30.0	ok		rep										
13253		29.0	ok		dungeon										
61363		28.5	ok		crafted										
16801		27.5	ok		mc										
80515		26.0	ok		rep										
80615		26.0	ok		rep										
18693		23.0	ok		dungeon										
18387		22.5	ok		dungeon										
83421		21.5	pvp		pvp	p									
22256		21.5	ok		dungeon										
18369		20.0	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
19369		10.0	ok		bwl										
18409		9.0	ok		dungeon										
19407		8.0	ok		bwl										
18730		7.5	ok		dungeon										
23128		7.0	ok		dungeon										
16684		7.0	ok		dungeon										
12554		6.5	ok		dungeon										
61298		6.0	ok		kara10										
22304		5.5	ok		dungeon										
60424		5.0	ok		dungeon										
16692		5.0	ok		dungeon										
18408		4.5	ok		dungeon										
16705		4.5	ok		dungeon										
13181		4.5	ok		dungeon										
#R
#S	Waist	1
19388		71.0	ok		bwl										
16818		57.0	ok		bwl										
19136		48.0	ok		mc										
61288		48.0	ok		kara10										
16802		48.0	ok		mc										
22062		48.0	ok		dungeon										
19400		41.0	ok		bwl										
18405		39.5	ok		dungeon										
20047		36.0	ok	A	pvp										
20163		36.0	ok	H	pvp										
13956		34.5	ok		dungeon										
22716		32.5	ok		zg										
60626		27.5	ok		dungeon										
23126		27.0	ok		dungeon										
80514		26.0	ok		rep										
80614		26.0	ok		rep										
61568		23.0	ok		dungeon										
19090		23.0	ok	H	rep										
19094		23.0	ok	A	rep										
47083		21.5	ok		mc										
83420		19.5	pvp		pvp	p									
12589		18.0	ok		dungeon										
18740		17.0	ok		dungeon										
16685		10.5	ok		dungeon										
16696		10.0	ok		dungeon										
60386		9.5	ok		rare										
47091		8.5	ok		bwl										
20217		8.5	ok		zg										
13403		8.5	ok		dungeon										
16702		8.5	ok		dungeon										
19047		8.5	ok		rep										
58218		8.5	ok		rep										
22306		5.5	ok		dungeon										
11807		5.0	ok		dungeon										
61254		4.5	ok		kara10										
60909		4.5	ok		rep										
18327		4.5	ok		dungeon										
#R
#S	Legs	1
61285		62.5	ok		kara10										
16915		58.5	ok		mc										
19683		58.5	ok		rep										
22747		57.0	pvp	H	pvp	p									
22752		57.0	pvp	A	pvp	p									
58259		53.0	ok		rep										
61361		51.0	ok		crafted										
22067		50.0	ok		dungeon										
16796		46.5	ok		mc										
19165		43.0	ok		rep										
19895		38.0	ok		zg										
80516		38.0	ok		rep										
80616		38.0	ok		rep										
13170		38.0	ok		dungeon										
83423		29.5	pvp		pvp	p									
12965		27.0	ok		dungeon										
47092		24.5	ok		bwl										
55521		24.0	ok		crafted										
18745		23.5	ok		dungeon										
47084		22.0	ok		mc										
19385		21.0	ok		bwl										
61256		20.0	ok		kara10										
20674		15.0	ok		rep										
18545		12.0	ok		world										
60667		12.0	ok		dungeon										
13389		10.0	ok		dungeon										
14577		10.0	ok		dungeon										
16687		10.0	ok		dungeon										
18386		10.0	ok		dungeon										
14632		9.0	ok		dungeon										
10807		9.0	ok		dungeon										
22342		8.0	ok		dungeon										
22303		7.5	ok		dungeon										
16694		7.5	ok		dungeon										
19899		7.0	ok		zg										
61033		7.0	ok		dungeon										
18872		7.0	ok		mc										
16699		7.0	ok		dungeon										
14137		7.0	ok		crafted										
11929		6.0	ok		dungeon										
51025		6.0	ok		rare										
11841		3.5	ok		dungeon										
#R
#S	Boots	1
19438		71.0	ok		bwl										
61281		53.5	ok		kara10										
19131		37.0	ok		world										
16800		37.0	ok		mc										
19897		36.0	ok		zg										
16912		35.0	ok		bwl										
22231		34.0	ok		dungeon										
65035		30.0	ok		dungeon										
80513		30.0	ok		rep										
80613		30.0	ok		rep										
19684		29.0	ok		rep										
60411		29.0	ok		dungeon										
22064		29.0	ok		dungeon										
11822		26.5	ok		dungeon										
60430		26.0	ok		dungeon										
18102		26.0	ok		dungeon										
83424		24.5	pvp		pvp	p									
80843		24.0	ok		rep										
20054		22.0	ok	A	pvp										
20159		22.0	ok	H	pvp										
81261		19.0	ok		mc										
13101		18.5	ok		rare										
14631		16.0	ok		dungeon										
13391		14.5	ok		dungeon										
19056		13.0	ok		rep										
83266		9.5	ok		rare										
19391		8.5	ok		bwl										
47093		7.5	ok		bwl										
47085		7.5	ok		mc										
50190		7.0	ok		dungeon										
16682		7.0	ok		dungeon										
15802		7.0	ok		crafted										
18697		7.0	ok		dungeon										
61297		6.5	ok		kara10										
13282		6.5	ok		dungeon										
19437		6.0	ok		bwl										
60728		6.0	ok		rep										
22247		6.0	ok		dungeon										
18507		6.0	ok		dungeon										
61056		5.5	ok		dungeon										
22311		5.5	ok		dungeon										
16691		5.0	ok		dungeon										
81370		5.0	ok		rare										
18735		4.5	ok		dungeon										
16704		4.5	ok		dungeon										
22245		4.5	ok		dungeon										
18295		3.0	ok		dungeon										
#R
#S	Rings	2
19403		52.0	ok		bwl										
60622		46.0	ok		dungeon										
19893		41.0	ok		zg										
22339		41.0	ok		dungeon										
61588		39.0	ok		rare										
22721		37.5	ok		zg										
18403		37.0	ok		ony										
56031		35.0	ok		kara10										
61004		33.5	ok		rep										
19147		33.0	ok		mc										
56032		32.5	ok		mc										
19397		32.0	ok		bwl										
61251		32.0	ok		kara10										
19905		31.5	ok		zg										
58222		30.0	ok		rep										
20682		29.5	ok		rep										
56059		26.0	ok		crafted										
22433		26.0	ok		dungeon										
17110		24.5	ok		mc										
81379		24.0	ok		rare										
19138		23.5	ok		mc										
61032		22.0	ok		dungeon										
18543		21.5	ok		world										
13001		21.5	ok		rare										
12543		21.5	ok		dungeon										
12545		21.5	ok		dungeon										
83468		20.0	ok		dungeon										
60389		19.0	ok		rare										
21179		19.0	ok		rep										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
60367		15.5	pvp		pvp	p									
55503		15.0	ok		world										
18103		15.0	ok		dungeon										
60665		14.5	ok		dungeon										
13392		13.5	ok		dungeon										
61294		12.0	ok		kara10										
60415		11.0	ok		dungeon										
60005		9.0	pvp		pvp	p									
13345		8.5	ok		dungeon										
56066		8.0	ok		dungeon										
19140		6.0	ok		mc										
19863		6.0	ok		zg										
60459		6.0	ok		dungeon										
18395		6.0	ok		dungeon										
13283		6.0	ok		dungeon										
60505		5.5	ok		dungeon										
55360		5.5	ok		crafted										
19382		5.0	ok		bwl										
60725		5.0	ok		rep										
19920		5.0	ok		zg										
22681		5.0	ok		rep										
61262		5.0	ok		kara10										
18022		5.0	ok		dungeon										
17045		5.0	ok		dungeon										
13096		5.0	ok		rare										
18314		5.0	ok		dungeon										
60793		4.0	ok		dungeon										
22257		4.0	ok		dungeon										
18398		3.5	ok		rep										
22334		3.5	ok		dungeon										
18684		3.5	ok		dungeon										
19434		3.0	ok		bwl										
61034		3.0	ok		dungeon										
22326		3.0	ok		dungeon										
60368		2.5	pvp		pvp	p									
#R
#S	Trinkets	2
19379		94.0	ok		bwl										
61564		55.0	ok		dungeon										
60551		55.0	ok		dungeon										
60464		53.0	ok		dungeon										
61450		51.0	ok		kara10										
61014		48.0	ok		dungeon										
60461		43.0	ok		dungeon										
60501		39.0	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
13968		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
61299		26.0	ok		kara10										
61563		25.0	ok		dungeon										
81364		21.0	ok		rare										
55363		13.0	ok		crafted										
60559		13.0	ok		dungeon										
11832		12.0	ok		dungeon										
17064		8.0	ok		ony										
18820		0.0	ok		mc										
58244		0.0	ok		mc										
#R
#S	2H Weapon	1
22589		216.0	ok		dungeon										
22630		194.5	ok		dungeon										
19356		128.5	ok		bwl										
19355		121.0	ok		bwl										
33152		109.0	ok		ony										
20069		88.0	ok	A	pvp										
20220		88.0	ok	H	pvp										
18842		85.0	ok		mc										
19884		82.0	ok		zg										
55365		70.0	ok		crafted										
61031		60.0	ok		dungeon										
22335		60.0	ok		dungeon										
80541		55.5	ok		rep										
80641		55.5	ok		rep										
17113		54.0	ok		world										
23124		49.0	ok		dungeon										
18534		45.0	ok		dungeon										
20258		40.0	ok		zg										
20654		38.5	ok		rep										
19566		37.0	pvp		pvp	p									
19570		37.0	pvp		pvp	p									
944		36.0	ok		rare										
60347		32.5	ok		dungeon										
60418		31.0	ok		dungeon										
61264		30.0	ok		kara10										
13161		26.5	ok		dungeon										
19101		23.0	ok		rep										
19102		23.0	ok		rep										
55366		23.0	ok		crafted										
13249		15.0	ok		dungeon										
22631		14.0	ok		dungeon										
22632		14.0	ok		dungeon										
60383		13.5	ok		rare										
13000		12.5	ok		rare										
61454		11.5	ok		kara10										
33148		10.0	ok		rep										
60333		10.0	ok		dungeon										
19909		9.5	ok		zg										
33075		9.0	ok		bwl										
83471		9.0	ok		dungeon										
18311		9.0	ok		dungeon										
12532		8.5	ok		dungeon										
55060		8.0	ok		rep										
81375		8.0	ok		rare										
61567		7.5	ok		dungeon										
22394		7.5	ok		dungeon										
80542		6.0	ok		rep										
80642		6.0	ok		rep										
15854		6.0	ok		dungeon										
60546		5.5	ok		dungeon										
#R
#S	1H Weapon	1
19347		72.5	ok		bwl										
61006		65.0	ok		rep										
17103		61.0	ok		mc										
17070		60.0	ok		world										
20070		55.0	ok	A	pvp										
20214		55.0	ok	H	pvp										
18878		43.5	ok		mc										
19864		40.5	ok		zg										
20698		35.0	ok		rare										
19903		28.0	ok		zg										
17015		26.0	ok		dungeon										
22688		23.0	ok		rep										
22383		23.0	ok		crafted										
20720		19.0	ok		rare										
13964		18.0	ok		dungeon										
19964		16.0	ok		zg										
18396		16.0	ok		dungeon										
80529		15.5	ok		rep										
80629		15.5	ok		rep										
22332		15.0	ok		dungeon										
81360		15.0	ok		rare										
61022		14.0	ok		dungeon										
13360		13.0	ok		dungeon										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
11922		6.0	ok		dungeon										
61566		3.0	ok		dungeon										
58225		3.0	ok		rep										
18491		3.0	ok		dungeon										
22266		2.5	ok		dungeon										
#R
#S	Off-hand	1
58213		54.0	ok		mc										
22329		49.0	ok		dungeon										
19891		48.5	ok		zg										
19366		40.0	ok		bwl										
19310		38.5	ok		rep										
61268		37.0	ok		kara10										
19142		33.0	ok		mc										
19315		33.0	ok		rep										
83453		29.0	ok		dungeon										
55361		25.5	ok		crafted										
60387		25.0	ok		rare										
22253		21.5	ok		dungeon										
80539		20.0	ok		rep										
80639		20.0	ok		rep										
60417		19.0	ok		dungeon										
23156		15.5	ok		dungeon										
19922		15.0	ok		zg										
18695		8.5	ok		dungeon										
13261		8.0	ok		dungeon										
17067		7.5	ok		ony										
13353		7.5	ok		dungeon										
80540		6.0	ok		rep										
80640		6.0	ok		rep										
15805		5.5	ok		dungeon										
83261		5.0	ok		rare										
21185		5.0	ok		rep										
55038		4.5	ok		rep										
13385		4.0	ok		dungeon										
81125		4.0	ok		dungeon										
18536		3.5	ok		dungeon										
55362		3.0	ok		rep										
60803		2.5	ok		dungeon										
22319		2.5	ok		dungeon										
11928		2.5	ok		dungeon										
4696		2.5	ok		rare										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	+1% Haste	13.0	ok			Haste:1
	Healing and Spell Damage +18/Spell Hit +1%	43.0	ok			SpellPower:18|SpellHit:1
#G	Neck/Ring
	+6 Arcane Spell Damage		ok			Arcane:6
	+9 Frost Spell Damage	9.0	ok			Frost:9
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	26.0	ok			Haste:2
#G	Cloak
	+5 All Resistances		ok			
	Armor +70		ok			Armor:70
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	Arcane Damage +20		ok			Arcane:20
	Attack Speed +1%	13.0	ok			Haste:1
	Binds when picked up		ok			
#G	Waist
	+4 Intellect	2.0	ok			Intellect:4
#G	Legs
	Healing and Spell Damage +18/Spell Hit +1%	43.0	ok			SpellPower:18|SpellHit:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	+1% Haste	13.0	ok			Haste:1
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
12626	LBRS	Lower Blackrock Spire
12926	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12965	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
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
13403	Stratholme	Stratholme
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
19437	BWL	Blackwing Lair
19438	BWL	Blackwing Lair
19518	Honor	PvP
19522	Honor	PvP
19566	Honor	PvP
19570	Honor	PvP
19595	Honor	PvP
19596	Honor	PvP
19682	Crafted	Crafted
19683	Crafted	Crafted
19684	Crafted	Crafted
19845	ZG	Zul'Gurub
19846	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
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
19929	ZG	Zul'Gurub
19964	ZG	Zul'Gurub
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
22412	Stratholme	Stratholme
22433	Scholomance	Scholomance
22589	Quest	Quest
22630	Quest	Quest
22631	Quest	Quest
22632	Quest	Quest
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
83468	Karazhan Crypt	Karazhan Crypt
83471	Karazhan Crypt	Karazhan Crypt
83472	Karazhan Crypt	Karazhan Crypt
83563	Abyssal Council	Event
84601	Wardens of Time	Reputation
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
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c1"] = "n" }, fx = { MP5 = 8 } },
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
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c2"] = "n" }, fx = { MP5 = 8 } },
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
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c3"] = "n" }, fx = { MP5 = 8 } },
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
