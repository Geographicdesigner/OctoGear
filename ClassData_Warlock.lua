-- OctoGear class data: Warlock. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1797551662-7a97. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.WARLOCK = { version = "1797551662-7a97", specs = {
  { key = "c1", name = "Affliction", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Shadow"] = 1, ["SpellHit"] = 15.425, ["Haste"] = 13.18, ["SpellCrit"] = 0.464, ["Intellect"] = 0.008 }, wsrc = "Clown's Warlock OctoWoW sheet, Affliction sim", sheet = [[
#S	Head	1
61187		51.48	ok		kara10										
56060		50.45	ok		mc										
47276		46.79	ok		mc										
47284		46.39	ok		bwl										
22267		43.57	ok		dungeon										
16808		41.59	ok		mc										
22074		41.58	ok		dungeon										
19886		41.08	ok		zg										
56064		39.62	ok		dungeon										
19375		36.12	ok		bwl										
16929		33.59	ok		ony										
60724		31.55	ok		rep										
19999		31.31	ok		rep										
18727		30.06	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
60419		28.11	ok		dungeon										
83428		24.67	pvp		pvp	p									
55518		20.11	ok		crafted										
22225		18.12	ok		dungeon										
22757		18.0	ok		rep										
12752		16.58	ok		dungeon										
60540		15.59	ok		dungeon										
61252		15.05	ok		kara10										
13390		14.2	ok		dungeon										
18526		0.61	ok		dungeon										
80850		0.61	ok		rep										
60408		0.58	ok		dungeon										
82950		0.58	ok		dungeon										
16686		0.24	ok		dungeon										
12604		0.22	ok		dungeon										
11839		0.22	ok		dungeon										
16693		0.19	ok		dungeon										
14140		0.18	ok		crafted										
16698		0.18	ok		dungeon										
13986		0.16	ok		dungeon										
58226		0.14	ok		rep										
22720		0.12	ok		zg										
83451		0.12	ok		dungeon										
22302		0.12	ok		dungeon										
19132		0.11	ok		world										
3075		0.08	ok		rare										
#R
#S	Neck	1
18814		34.06	ok		mc										
17109		29.26	ok		mc										
19876		28.71	ok		zg										
56072		26.36	ok		crafted										
22403		24.49	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		20.09	ok		rep										
55496		20.08	ok		world										
18691		20.06	ok		dungeon										
61703		16.06	ok		dungeon										
12103		15.5	ok		dungeon										
60996		13.64	ok		dungeon										
60997		13.18	ok		dungeon										
61043		13.0	ok		dungeon										
18728		13.0	ok		dungeon										
1443		11.14	ok		rare										
60735		11.06	ok		dungeon										
81374		8.1	ok		rare										
61012		8.06	ok		rep										
58221		0.58	ok		rep										
60412		0.56	ok		dungeon										
18317		0.52	ok		dungeon										
19371		0.14	ok		bwl										
14558		0.11	ok		rare										
13141		0.11	ok		dungeon										
60463		0.1	ok		dungeon										
19885		0.09	ok		zg										
61015		0.08	ok		dungeon										
61029		0.08	ok		dungeon										
18397		0.08	ok		dungeon										
19096		0.08	ok	H	rep										
19098		0.08	ok	A	rep										
22327		0.07	ok		dungeon										
51045		0.07	ok		dungeon										
60497		0.06	ok		dungeon										
83274		0.06	ok		rare										
20685		0.05	ok		rep										
18289		0.05	ok		dungeon										
13960		0.04	ok		dungeon										
18678		0.04	ok		rep										
33143		0.04	ok		rep										
#R
#S	Shoulders	1
84601		39.18	ok		rep										
47285		36.34	ok		bwl										
19370		34.14	ok		bwl										
16807		31.52	ok		mc										
47277		29.35	ok		mc										
83464		24.14	ok		dungeon										
16932		23.58	ok		bwl										
20061		20.14	ok	A	pvp										
20176		20.14	ok	H	pvp										
18681		20.13	ok		dungeon										
22073		19.13	ok		dungeon										
83427		18.11	pvp		pvp	p									
61027		18.06	ok		dungeon										
16980		18.0	ok		rep										
83448		15.59	ok		dungeon										
20686		15.43	ok		rep										
19059		15.0	ok		rep										
55519		14.0	ok		crafted										
14538		13.07	ok		dungeon										
19849		12.15	ok		zg										
22412		12.14	ok		dungeon										
13013		11.16	ok		rare										
13185		8.14	ok		dungeon										
22758		7.0	ok		rep										
18720		0.59	ok		dungeon										
13374		0.18	ok		dungeon										
16689		0.18	ok		dungeon										
16695		0.17	ok		dungeon										
19050		0.14	ok		rep										
14139		0.14	ok		crafted										
16701		0.12	ok		dungeon										
11782		0.1	ok		dungeon										
14633		0.09	ok		dungeon										
22305		0.09	ok		dungeon										
22405		0.09	ok		dungeon										
51047		0.06	ok		dungeon										
#R
#S	Cloak	1
19857		38.5	ok		zg										
19378		34.11	ok		bwl										
18811		31.25	ok		mc										
61753		27.52	ok		dungeon										
55056		26.43	ok		rep										
22711		23.05	ok		zg										
60409		23.0	ok		dungeon										
17078		20.14	ok		ony										
20697		20.03	ok		rare										
51048		19.03	ok		dungeon										
58208		16.46	ok		mc										
50430		16.08	ok		dungeon										
83465		16.0	ok		dungeon										
18509		15.89	ok		dungeon										
22330		15.51	ok		dungeon										
61593		15.0	ok		dungeon										
61544		14.04	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
58224		13.46	ok		rep										
20691		13.24	ok		rep										
80506		12.07	ok		rep										
80606		12.07	ok		rep										
83456		0.54	ok		dungeon										
18496		0.54	ok		dungeon										
20218		0.53	ok		dungeon										
60549		0.46	ok		dungeon										
13376		0.13	ok		dungeon										
19430		0.1	ok		bwl										
18208		0.1	ok		world										
12968		0.1	ok		dungeon										
33129		0.09	ok		rep										
60500		0.09	ok		dungeon										
18389		0.09	ok		dungeon										
18510		0.08	ok		dungeon										
18743		0.06	ok		dungeon										
81373		0.06	ok		rare										
19870		0.05	ok		zg										
81122		0.05	ok		dungeon										
17061		0.04	ok		dungeon										
#R
#S	Chest	1
47286		55.81	ok		bwl										
65003		55.43	ok		world										
61284		50.55	ok		kara10										
14153		46.0	ok		crafted										
19682		42.53	ok		rep										
20033		42.43	ok		zg										
83426		40.98	pvp		pvp	p									
14136		40.1	ok		crafted										
47278		39.63	ok		mc										
16809		39.59	ok		mc										
80512		36.55	ok		rep										
80612		36.55	ok		rep										
16931		35.59	ok		bwl										
19156		32.0	ok		rep										
55520		31.56	ok		crafted										
18385		27.1	ok		dungeon										
21183		25.64	ok		rep										
22075		25.61	ok		dungeon										
19399		24.18	ok		bwl										
19145		24.05	ok		mc										
20032		22.18	ok		zg										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
60542		21.55	ok		dungeon										
22652		21.0	ok		crafted										
13314		20.16	ok		dungeon										
11924		18.1	ok		dungeon										
60425		16.07	ok		dungeon										
13388		15.16	ok		dungeon										
22756		12.0	ok		rep										
14626		8.1	ok		dungeon										
16688		0.25	ok		dungeon										
58237		0.2	ok		mc										
16690		0.19	ok		dungeon										
16700		0.17	ok		dungeon										
55052		0.16	ok		rep										
14138		0.16	ok		crafted										
18486		0.14	ok		dungeon										
12462		0.14	ok		dungeon										
22301		0.12	ok		dungeon										
61002		0.1	ok		rep										
60794		0.1	ok		dungeon										
18532		0.1	ok		dungeon										
10806		0.09	ok		dungeon										
61250		0.08	ok		kara10										
13346		0.04	ok		dungeon										
#R
#S	Wrists	1
19374		40.51	ok		bwl										
21186		36.42	ok		rep										
61362		26.42	ok		crafted										
19595		22.07	pvp		pvp	p									
19596		20.05	pvp		pvp	p									
47287		18.13	ok		bwl										
18263		18.0	ok		mc										
47279		16.12	ok		mc										
16934		16.1	ok		bwl										
16804		16.1	ok		mc										
19848		16.06	ok		zg										
56096		16.05	ok		dungeon										
22071		13.1	ok		dungeon										
83425		12.08	pvp		pvp	p									
18497		12.08	ok		dungeon										
55036		12.06	ok		rep										
22655		12.0	ok		crafted										
61282		11.08	ok		kara10										
19135		0.57	ok		world										
13107		0.14	ok		rare										
16683		0.12	ok		dungeon										
11962		0.12	ok		dungeon										
12626		0.11	ok		dungeon										
22667		0.09	ok		rep										
14629		0.09	ok		dungeon										
60548		0.09	ok		dungeon										
33124		0.08	ok		rep										
16697		0.08	ok		dungeon										
16703		0.08	ok		dungeon										
23129		0.07	ok		dungeon										
61245		0.06	ok		kara10										
22313		0.06	ok		dungeon										
13958		0.06	ok		dungeon										
#R
#S	Gloves	1
19407		43.13	ok		bwl										
47288		41.76	ok		bwl										
16928		35.55	ok		bwl										
61186		35.47	ok		kara10										
47280		34.75	ok		mc										
19929		34.5	ok		zg										
18407		33.0	ok		dungeon										
18808		31.0	ok		mc										
60907		30.0	ok		rep										
22077		29.55	ok		dungeon										
33127		28.43	ok		rep										
13253		26.05	ok		dungeon										
61363		25.06	ok		crafted										
80515		21.08	ok		rep										
80615		21.08	ok		rep										
23128		20.11	ok		dungeon										
83421		17.07	pvp		pvp	p									
61283		16.55	ok		kara10										
22256		16.09	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
16805		14.58	ok		mc										
14146		13.01	ok		crafted										
18387		0.58	ok		dungeon										
18369		0.54	ok		dungeon										
19369		0.16	ok		bwl										
18409		0.14	ok		dungeon										
18730		0.12	ok		dungeon										
16684		0.11	ok		dungeon										
61298		0.1	ok		kara10										
18693		0.1	ok		dungeon										
12554		0.1	ok		dungeon										
22304		0.09	ok		dungeon										
60424		0.08	ok		dungeon										
16692		0.08	ok		dungeon										
18408		0.07	ok		dungeon										
16705		0.07	ok		dungeon										
13181		0.07	ok		dungeon										
#R
#S	Waist	1
47289		43.55	ok		bwl										
19388		42.01	ok		bwl										
19400		35.1	ok		bwl										
61288		33.51	ok		kara10										
47281		33.3	ok		mc										
18809		33.0	ok		mc										
22716		29.06	ok		zg										
16933		28.56	ok		bwl										
19136		25.59	ok		mc										
60626		23.07	ok		dungeon										
16806		20.58	ok		mc										
20047		18.51	ok	A	pvp										
20163		18.51	ok	H	pvp										
80514		18.13	ok		rep										
80614		18.13	ok		rep										
19090		18.08	ok	H	rep										
19094		18.08	ok	A	rep										
81017		17.0	ok		dungeon										
13956		15.58	ok		dungeon										
83420		14.09	pvp		pvp	p									
18405		12.66	ok		dungeon										
22070		12.59	ok		dungeon										
18740		11.1	ok		dungeon										
12589		9.14	ok		dungeon										
61568		0.59	ok		dungeon										
16685		0.17	ok		dungeon										
16696		0.16	ok		dungeon										
60386		0.15	ok		rare										
20217		0.14	ok		zg										
13403		0.14	ok		dungeon										
16702		0.14	ok		dungeon										
19047		0.14	ok		rep										
58218		0.14	ok		rep										
23126		0.11	ok		dungeon										
22306		0.09	ok		dungeon										
11807		0.08	ok		dungeon										
61254		0.07	ok		kara10										
60909		0.07	ok		rep										
18327		0.07	ok		dungeon										
#R
#S	Legs	1
19133		64.0	ok		world										
61285		48.5	ok		kara10										
47290		46.38	ok		bwl										
19165		43.0	ok		rep										
19683		41.55	ok		rep										
16930		40.13	ok		mc										
22072		39.59	ok		dungeon										
47282		37.34	ok		mc										
22747		35.58	pvp	H	pvp	p									
22752		35.58	pvp	A	pvp	p									
22342		34.13	ok		dungeon										
61033		34.11	ok		dungeon										
13170		34.06	ok		dungeon										
16810		32.15	ok		mc										
80516		29.14	ok		rep										
80616		29.14	ok		rep										
19895		28.16	ok		zg										
55521		24.0	ok		crafted										
83423		23.1	pvp		pvp	p									
61361		22.69	ok		crafted										
12965		19.13	ok		dungeon										
18745		14.15	ok		dungeon										
61256		13.29	ok		kara10										
19385		0.56	ok		bwl										
20674		0.46	ok		rep										
18545		0.19	ok		world										
60667		0.19	ok		dungeon										
13389		0.16	ok		dungeon										
14577		0.16	ok		dungeon										
16687		0.16	ok		dungeon										
18386		0.16	ok		dungeon										
14632		0.14	ok		dungeon										
10807		0.14	ok		dungeon										
22303		0.12	ok		dungeon										
16694		0.12	ok		dungeon										
19899		0.11	ok		zg										
18872		0.11	ok		mc										
16699		0.11	ok		dungeon										
14137		0.11	ok		crafted										
11929		0.1	ok		dungeon										
51025		0.1	ok		rare										
11841		0.06	ok		dungeon										
#R
#S	Boots	1
16927		40.54	ok		bwl										
47291		38.35	ok		bwl										
61281		37.53	ok		kara10										
16803		33.51	ok		mc										
19131		32.08	ok		world										
47283		31.27	ok		mc										
19897		30.1	ok		zg										
65035		30.0	ok		dungeon										
18735		27.07	ok		dungeon										
81370		24.08	ok		rare										
80513		22.13	ok		rep										
80613		22.13	ok		rep										
19684		22.11	ok		rep										
11822		22.07	ok		dungeon										
83424		19.09	pvp		pvp	p									
60430		18.13	ok		dungeon										
18102		18.13	ok		dungeon										
20054		18.06	ok	A	pvp										
20159		18.06	ok	H	pvp										
22231		15.57	ok		dungeon										
19438		15.52	ok		bwl										
13101		13.09	ok		rare										
19056		13.0	ok		rep										
22076		12.11	ok		dungeon										
81261		11.13	ok		mc										
14631		11.08	ok		dungeon										
13391		7.12	ok		dungeon										
83266		5.07	ok		rare										
19391		0.14	ok		bwl										
60411		0.13	ok		dungeon										
50190		0.11	ok		dungeon										
16682		0.11	ok		dungeon										
15802		0.11	ok		crafted										
18697		0.11	ok		dungeon										
19437		0.1	ok		bwl										
61297		0.1	ok		kara10										
60728		0.1	ok		rep										
22247		0.1	ok		dungeon										
18507		0.1	ok		dungeon										
13282		0.1	ok		dungeon										
61056		0.09	ok		dungeon										
22311		0.09	ok		dungeon										
16691		0.08	ok		dungeon										
16704		0.07	ok		dungeon										
22245		0.07	ok		dungeon										
18295		0.05	ok		dungeon										
#R
#S	Rings	2
19403		36.52	ok		bwl										
19434		33.05	ok		bwl										
19147		33.0	ok		mc										
19397		32.18	ok		bwl										
60622		31.51	ok		dungeon										
22339		31.43	ok		dungeon										
61004		31.22	ok		rep										
61588		29.43	ok		rare										
61251		29.23	ok		kara10										
19893		26.51	ok		zg										
20682		24.09	ok		rep										
81379		21.05	ok		rare										
56031		20.46	ok		kara10										
17110		19.09	ok		mc										
22721		18.54	ok		zg										
18403		18.53	ok		ony										
56059		18.13	ok		crafted										
61032		18.06	ok		dungeon										
13001		18.06	ok		rare										
12543		18.06	ok		dungeon										
12545		18.06	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
19905		15.53	ok		zg										
58222		15.51	ok		rep										
55503		15.0	ok		world										
56032		13.54	ok		mc										
83468		13.54	ok		dungeon										
60367		13.04	pvp		pvp	p									
19138		12.18	ok		mc										
13392		12.02	ok		dungeon										
61294		12.0	ok		kara10										
22433		11.46	ok		dungeon										
60665		11.06	ok		dungeon										
60415		11.0	ok		dungeon										
60005		9.0	pvp		pvp	p									
18543		0.57	ok		world										
60389		0.53	ok		rare										
21179		0.53	ok		rep										
18103		0.46	ok		dungeon										
13345		0.14	ok		dungeon										
56066		0.13	ok		dungeon										
19140		0.1	ok		mc										
19863		0.1	ok		zg										
60459		0.1	ok		dungeon										
18395		0.1	ok		dungeon										
13283		0.1	ok		dungeon										
60505		0.09	ok		dungeon										
55360		0.09	ok		crafted										
19382		0.08	ok		bwl										
60725		0.08	ok		rep										
19920		0.08	ok		zg										
22681		0.08	ok		rep										
61262		0.08	ok		kara10										
18022		0.08	ok		dungeon										
17045		0.08	ok		dungeon										
13096		0.08	ok		rare										
18314		0.08	ok		dungeon										
60793		0.06	ok		dungeon										
18398		0.06	ok		rep										
22334		0.06	ok		dungeon										
18684		0.06	ok		dungeon										
22257		0.06	ok		dungeon										
61034		0.05	ok		dungeon										
22326		0.05	ok		dungeon										
60368		0.04	pvp		pvp	p									
33154		0.0	ok		ony										
#R
#S	Trinkets	2
19379		74.85	ok		bwl										
60464		43.61	ok		dungeon										
61450		41.43	ok		kara10										
60501		39.54	ok		dungeon										
61014		38.42	ok		dungeon										
83563		32.0	ok		rep										
61564		30.93	ok		dungeon										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
60461		28.64	ok		dungeon										
61299		26.36	ok		kara10										
60551		16.35	ok		dungeon										
81364		16.08	ok		rare										
61563		15.43	ok		dungeon										
55363		13.18	ok		crafted										
60559		13.18	ok		dungeon										
11832		12.0	ok		dungeon										
13968		0.93	ok		dungeon										
17064		0.13	ok		ony										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
#R
#S	2H Weapon	1
19355		95.68	ok		bwl										
19356		85.16	ok		bwl										
33152		80.69	ok		ony										
19884		57.93	ok		zg										
20069		54.01	ok	A	pvp										
20220		54.01	ok	H	pvp										
18842		53.74	ok		mc										
55365		48.62	ok		crafted										
22335		45.51	ok		dungeon										
61031		44.52	ok		dungeon										
17113		44.16	ok		world										
80541		40.51	ok		rep										
80641		40.51	ok		rep										
20654		34.07	ok		rep										
20258		32.13	ok		zg										
19566		32.08	pvp		pvp	p									
19570		32.08	pvp		pvp	p									
61264		30.0	ok		kara10										
23124		29.54	ok		dungeon										
60347		24.32	ok		dungeon										
60418		24.11	ok		dungeon										
18534		23.58	ok		dungeon										
19101		15.13	ok		rep										
19102		15.13	ok		rep										
13161		14.2	ok		dungeon										
55366		0.59	ok		crafted										
13249		0.24	ok		dungeon										
60383		0.22	ok		rare										
13000		0.2	ok		rare										
61454		0.18	ok		kara10										
33148		0.16	ok		rep										
60333		0.16	ok		dungeon										
19909		0.15	ok		zg										
33075		0.14	ok		bwl										
83471		0.14	ok		dungeon										
18311		0.14	ok		dungeon										
12532		0.14	ok		dungeon										
55060		0.13	ok		rep										
81375		0.13	ok		rare										
61567		0.12	ok		dungeon										
22394		0.12	ok		dungeon										
80542		0.1	ok		rep										
80642		0.1	ok		rep										
15854		0.1	ok		dungeon										
60546		0.09	ok		dungeon										
#R
#S	1H Weapon	1
19347		64.14	ok		bwl										
61006		52.47	ok		rep										
17103		40.56	ok		mc										
17070		40.54	ok		world										
20070		40.46	ok	A	pvp										
20214		40.46	ok	H	pvp										
18878		35.32	ok		mc										
19864		33.12	ok		zg										
20698		32.05	ok		rare										
17015		26.36	ok		dungeon										
19903		24.06	ok		zg										
22383		20.05	ok		crafted										
22688		19.06	ok		rep										
20720		19.0	ok		rare										
18372		19.0	ok		dungeon										
19964		16.0	ok		zg										
13964		14.06	ok		dungeon										
51046		13.0	ok		dungeon										
80529		12.06	ok		rep										
80629		12.06	ok		rep										
18396		12.06	ok		dungeon										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
13360		8.08	ok		dungeon										
11922		6.0	ok		dungeon										
22332		0.46	ok		dungeon										
81360		0.46	ok		rare										
61566		0.05	ok		dungeon										
58225		0.05	ok		rep										
18491		0.05	ok		dungeon										
22266		0.04	ok		dungeon										
#R
#S	Off-hand	1
19366		34.1	ok		bwl										
19309		34.0	ok		rep										
19891		33.51	ok		zg										
19315		33.0	ok		rep										
58213		30.91	ok		mc										
19142		29.06	ok		mc										
22329		24.89	ok		dungeon										
55361		20.09	ok		crafted										
61268		18.53	ok		kara10										
22253		18.06	ok		dungeon										
60387		15.43	ok		rare										
80539		15.08	ok		rep										
80639		15.08	ok		rep										
60417		15.06	ok		dungeon										
60803		14.04	ok		dungeon										
23156		9.1	ok		dungeon										
19922		0.46	ok		zg										
18695		0.14	ok		dungeon										
13261		0.13	ok		dungeon										
17067		0.12	ok		ony										
13353		0.12	ok		dungeon										
80540		0.1	ok		rep										
80640		0.1	ok		rep										
83453		0.1	ok		dungeon										
15805		0.09	ok		dungeon										
83261		0.08	ok		rare										
21185		0.08	ok		rep										
19310		0.07	ok		rep										
55038		0.07	ok		rep										
13385		0.06	ok		dungeon										
81125		0.06	ok		dungeon										
18536		0.06	ok		dungeon										
55362		0.05	ok		rep										
22319		0.04	ok		dungeon										
11928		0.04	ok		dungeon										
4696		0.04	ok		rare										
#R
#S	Ranged	1
19367		19.28	ok		bwl										
19861		18.0	ok		zg										
13396		14.0	ok		dungeon										
61020		14.0	ok		dungeon										
17077		13.26	ok		mc										
58253		13.18	ok		rep										
60427		13.0	ok		dungeon										
13938		11.03	ok		dungeon										
80544		11.03	ok		rep										
80644		11.03	ok		rep										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
20672		5.07	ok		rep										
55134		0.11	ok		dungeon										
18761		0.09	ok		dungeon										
19927		0.09	ok		zg										
83467		0.08	ok		dungeon										
19130		0.06	ok		world										
19435		0.06	ok		bwl										
22254		0.05	ok		dungeon										
58205		0.05	ok		mc										
61019		0.04	ok		dungeon										
60805		0.03	ok		dungeon										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
18483		0.0	ok		dungeon										
19967		0.0	ok		zg										
33076		0.0	ok		bwl										
80545		0.0	ok		rep										
80645		0.0	ok		rep										
84602		0.0	ok		rep										
#R
]], ench = [[
#G	Head
	+1% Haste	13.18	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Fire Spell Damage		ok			Fire:6
#G	Shoulders
	+2% Haste	26.36	ok			Haste:2
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Health +35		ok			
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +7		ok			Stamina:7
#G	Gloves
	Attack Speed +1%	13.18	ok			Haste:1
	Binds when picked up		ok			
	Minor Mount Speed Increase		ok			
#G	Legs
	+1% Haste	13.18	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c2", name = "Demonology", host = "bal", set = "Shadow", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Shadow"] = 1, ["SpellHit"] = 13.325, ["Haste"] = 11.873, ["SpellCrit"] = 7.611, ["Intellect"] = 0.127 }, wsrc = "Clown's Warlock OctoWoW sheet, SM/Ruin sim (Destruction weights, no Demonology weights yet)", sheet = [[
#S	Head	1
19375		53.27	ok		bwl										
61187		50.65	ok		kara10										
56060		49.14	ok		mc										
47284		48.18	ok		bwl										
47276		46.12	ok		mc										
22267		43.61	ok		dungeon										
16929		42.64	ok		ony										
19886		42.27	ok		zg										
16808		41.99	ok		mc										
22074		41.74	ok		dungeon										
56064		40.37	ok		dungeon										
60724		38.07	ok		rep										
83428		34.91	pvp		pvp	p									
19999		34.26	ok		rep										
12752		32.1	ok		dungeon										
61252		31.13	ok		kara10										
18727		31.02	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
60419		29.78	ok		dungeon										
55518		21.78	ok		crafted										
22225		19.91	ok		dungeon										
22757		18.0	ok		rep										
13390		17.18	ok		dungeon										
60540		15.86	ok		dungeon										
18526		9.9	ok		dungeon										
80850		9.9	ok		rep										
60408		9.52	ok		dungeon										
82950		9.52	ok		dungeon										
16686		3.81	ok		dungeon										
12604		3.56	ok		dungeon										
11839		3.43	ok		dungeon										
16693		3.05	ok		dungeon										
14140		2.92	ok		crafted										
16698		2.92	ok		dungeon										
13986		2.54	ok		dungeon										
58226		2.29	ok		rep										
22720		1.91	ok		zg										
83451		1.91	ok		dungeon										
22302		1.91	ok		dungeon										
19132		1.78	ok		world										
3075		1.27	ok		rare										
#R
#S	Neck	1
18814		34.89	ok		mc										
17109		29.14	ok		mc										
19876		26.85	ok		zg										
56072		23.75	ok		crafted										
22403		23.34	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.4	ok		rep										
55496		21.27	ok		world										
18691		20.89	ok		dungeon										
60996		19.48	ok		dungeon										
61703		17.02	ok		dungeon										
12103		14.47	ok		dungeon										
1443		13.29	ok		rare										
61043		13.0	ok		dungeon										
18728		13.0	ok		dungeon										
60735		11.89	ok		dungeon										
60997		11.87	ok		dungeon										
81374		9.65	ok		rare										
58221		9.39	ok		rep										
60412		9.14	ok		dungeon										
61012		9.02	ok		rep										
18317		8.5	ok		dungeon										
19371		2.29	ok		bwl										
14558		1.78	ok		rare										
13141		1.78	ok		dungeon										
60463		1.52	ok		dungeon										
19885		1.4	ok		zg										
61015		1.27	ok		dungeon										
61029		1.27	ok		dungeon										
18397		1.27	ok		dungeon										
19096		1.27	ok	H	rep										
19098		1.27	ok	A	rep										
22327		1.14	ok		dungeon										
51045		1.14	ok		dungeon										
60497		1.02	ok		dungeon										
83274		1.02	ok		rare										
20685		0.76	ok		rep										
18289		0.76	ok		dungeon										
13960		0.64	ok		dungeon										
18678		0.64	ok		rep										
33143		0.64	ok		rep										
#R
#S	Shoulders	1
84601		37.87	ok		rep										
47285		37.41	ok		bwl										
19370		36.16	ok		bwl										
16932		32.39	ok		bwl										
16807		30.85	ok		mc										
47277		30.54	ok		mc										
83464		26.29	ok		dungeon										
20061		22.16	ok	A	pvp										
20176		22.16	ok	H	pvp										
18681		22.03	ok		dungeon										
22073		21.03	ok		dungeon										
83427		19.78	pvp		pvp	p									
61027		19.02	ok		dungeon										
16980		18.0	ok		rep										
83448		15.86	ok		dungeon										
19059		15.0	ok		rep										
19849		14.41	ok		zg										
22412		14.29	ok		dungeon										
14538		14.14	ok		dungeon										
55519		14.0	ok		crafted										
13013		13.54	ok		rare										
20686		13.33	ok		rep										
13185		10.16	ok		dungeon										
18720		9.64	ok		dungeon										
22758		7.0	ok		rep										
13374		2.79	ok		dungeon										
16689		2.79	ok		dungeon										
16695		2.67	ok		dungeon										
19050		2.16	ok		rep										
14139		2.16	ok		crafted										
16701		1.91	ok		dungeon										
11782		1.52	ok		dungeon										
14633		1.4	ok		dungeon										
22305		1.4	ok		dungeon										
22405		1.4	ok		dungeon										
51047		1.02	ok		dungeon										
#R
#S	Cloak	1
19857		37.6	ok		zg										
19378		35.78	ok		bwl										
18811		31.02	ok		mc										
61753		26.85	ok		dungeon										
55056		24.33	ok		rep										
22711		23.76	ok		zg										
58208		23.61	ok		mc										
60409		23.0	ok		dungeon										
17078		22.16	ok		ony										
18509		20.94	ok		dungeon										
58224		20.61	ok		rep										
20697		20.51	ok		rare										
51048		19.51	ok		dungeon										
50430		17.27	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
22330		14.72	ok		dungeon										
61544		14.64	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
80506		13.14	ok		rep										
80606		13.14	ok		rep										
20691		12.76	ok		rep										
83456		8.88	ok		dungeon										
18496		8.88	ok		dungeon										
20218		8.63	ok		dungeon										
60549		7.61	ok		dungeon										
13376		2.03	ok		dungeon										
19430		1.65	ok		bwl										
18208		1.65	ok		world										
12968		1.52	ok		dungeon										
33129		1.4	ok		rep										
60500		1.4	ok		dungeon										
18389		1.4	ok		dungeon										
18510		1.27	ok		dungeon										
81373		1.02	ok		rare										
18743		0.89	ok		dungeon										
19870		0.76	ok		zg										
81122		0.76	ok		dungeon										
17061		0.64	ok		dungeon										
#R
#S	Chest	1
47286		55.37	ok		bwl										
65003		53.33	ok		world										
61284		50.36	ok		kara10										
83426		47.33	pvp		pvp	p									
14153		46.0	ok		crafted										
16931		44.64	ok		bwl										
19682		41.98	ok		rep										
14136		41.52	ok		crafted										
47278		40.5	ok		mc										
20033		40.33	ok		zg										
19145		40.13	ok		mc										
16809		39.86	ok		mc										
80512		36.36	ok		rep										
80612		36.36	ok		rep										
21183		35.41	ok		rep										
22075		34.9	ok		dungeon										
19156		32.0	ok		rep										
55520		31.48	ok		crafted										
60542		30.01	ok		dungeon										
18385		28.65	ok		dungeon										
19399		26.79	ok		bwl										
20032		24.92	ok		zg										
60425		23.73	ok		dungeon										
13314		22.54	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
11924		19.52	ok		dungeon										
13388		17.54	ok		dungeon										
22756		12.0	ok		rep										
14626		9.52	ok		dungeon										
16688		3.94	ok		dungeon										
58237		3.18	ok		mc										
16690		3.05	ok		dungeon										
16700		2.67	ok		dungeon										
55052		2.54	ok		rep										
14138		2.54	ok		crafted										
18486		2.29	ok		dungeon										
12462		2.16	ok		dungeon										
22301		1.91	ok		dungeon										
18532		1.65	ok		dungeon										
61002		1.52	ok		rep										
60794		1.52	ok		dungeon										
10806		1.4	ok		dungeon										
61250		1.27	ok		kara10										
13346		0.64	ok		dungeon										
#R
#S	Wrists	1
19374		39.6	ok		bwl										
21186		34.33	ok		rep										
61362		24.64	ok		crafted										
19595		23.14	pvp		pvp	p									
19596		20.76	pvp		pvp	p									
47287		20.03	ok		bwl										
18263		18.0	ok		mc										
47279		17.91	ok		mc										
16934		17.65	ok		bwl										
16804		17.52	ok		mc										
19848		17.02	ok		zg										
56096		16.76	ok		dungeon										
22071		14.52	ok		dungeon										
83425		13.27	pvp		pvp	p									
18497		13.27	ok		dungeon										
55036		13.02	ok		rep										
61282		12.27	ok		kara10										
22655		12.0	ok		crafted										
19135		9.26	ok		world										
13107		2.16	ok		rare										
16683		1.91	ok		dungeon										
11962		1.91	ok		dungeon										
12626		1.78	ok		dungeon										
22667		1.4	ok		rep										
14629		1.4	ok		dungeon										
60548		1.4	ok		dungeon										
33124		1.27	ok		rep										
16697		1.27	ok		dungeon										
16703		1.27	ok		dungeon										
23129		1.14	ok		dungeon										
61245		1.02	ok		kara10										
22313		1.02	ok		dungeon										
13958		0.89	ok		dungeon										
#R
#S	Gloves	1
19407		45.03	ok		bwl										
47288		40.61	ok		bwl										
16928		35.23	ok		bwl										
61186		34.52	ok		kara10										
19929		33.6	ok		zg										
47280		33.48	ok		mc										
18407		33.0	ok		dungeon										
60907		30.0	ok		rep										
22077		29.36	ok		dungeon										
18808		29.06	ok		mc										
14146		28.49	ok		crafted										
13253		26.76	ok		dungeon										
33127		26.33	ok		rep										
61363		25.89	ok		crafted										
61283		25.01	ok		kara10										
16805		23.52	ok		mc										
80515		22.27	ok		rep										
80615		22.27	ok		rep										
23128		21.78	ok		dungeon										
83421		18.14	pvp		pvp	p									
22256		17.4	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
18387		9.52	ok		dungeon										
18369		8.88	ok		dungeon										
19369		2.54	ok		bwl										
18409		2.29	ok		dungeon										
18730		1.91	ok		dungeon										
16684		1.78	ok		dungeon										
12554		1.65	ok		dungeon										
61298		1.52	ok		kara10										
18693		1.52	ok		dungeon										
22304		1.4	ok		dungeon										
60424		1.27	ok		dungeon										
16692		1.27	ok		dungeon										
18408		1.14	ok		dungeon										
16705		1.14	ok		dungeon										
13181		1.14	ok		dungeon										
#R
#S	Waist	1
47289		43.36	ok		bwl										
19388		40.19	ok		bwl										
16933		37.14	ok		bwl										
19400		36.52	ok		bwl										
19136		34.64	ok		mc										
47281		33.78	ok		mc										
18809		33.0	ok		mc										
61288		32.6	ok		kara10										
22716		29.89	ok		zg										
16806		29.52	ok		mc										
20047		26.37	ok	A	pvp										
20163		26.37	ok	H	pvp										
60626		24.14	ok		dungeon										
18405		22.79	ok		dungeon										
22070		21.64	ok		dungeon										
80514		20.03	ok		rep										
80614		20.03	ok		rep										
19090		19.27	ok	H	rep										
19094		19.27	ok	A	rep										
81017		17.0	ok		dungeon										
13956		15.74	ok		dungeon										
83420		15.4	pvp		pvp	p									
18740		12.52	ok		dungeon										
12589		11.29	ok		dungeon										
61568		9.64	ok		dungeon										
16685		2.67	ok		dungeon										
16696		2.54	ok		dungeon										
60386		2.41	ok		rare										
20217		2.16	ok		zg										
13403		2.16	ok		dungeon										
16702		2.16	ok		dungeon										
19047		2.16	ok		rep										
58218		2.16	ok		rep										
23126		1.78	ok		dungeon										
22306		1.4	ok		dungeon										
11807		1.27	ok		dungeon										
61254		1.14	ok		kara10										
60909		1.14	ok		rep										
18327		1.14	ok		dungeon										
#R
#S	Legs	1
19133		64.0	ok		world										
47290		48.05	ok		bwl										
61285		47.47	ok		kara10										
22747		44.39	pvp	H	pvp	p									
22752		44.39	pvp	A	pvp	p									
19165		43.0	ok		rep										
16930		42.03	ok		mc										
19683		41.23	ok		rep										
22072		39.86	ok		dungeon										
47282		38.41	ok		mc										
22342		36.03	ok		dungeon										
61033		35.78	ok		dungeon										
13170		35.02	ok		dungeon										
16810		34.41	ok		mc										
61361		33.17	ok		crafted										
80516		31.29	ok		rep										
80616		31.29	ok		rep										
19895		30.54	ok		zg										
83423		24.65	pvp		pvp	p									
55521		24.0	ok		crafted										
12965		21.03	ok		dungeon										
18745		16.41	ok		dungeon										
61256		13.65	ok		kara10										
19385		9.14	ok		bwl										
20674		7.61	ok		rep										
18545		3.05	ok		world										
60667		3.05	ok		dungeon										
13389		2.54	ok		dungeon										
14577		2.54	ok		dungeon										
16687		2.54	ok		dungeon										
18386		2.54	ok		dungeon										
14632		2.29	ok		dungeon										
10807		2.29	ok		dungeon										
22303		1.91	ok		dungeon										
16694		1.91	ok		dungeon										
19899		1.78	ok		zg										
18872		1.78	ok		mc										
16699		1.78	ok		dungeon										
14137		1.78	ok		crafted										
11929		1.52	ok		dungeon										
51025		1.52	ok		rare										
11841		0.89	ok		dungeon										
#R
#S	Boots	1
16927		40.1	ok		bwl										
47291		39.54	ok		bwl										
61281		36.98	ok		kara10										
19131		33.27	ok		world										
16803		32.72	ok		mc										
19897		31.52	ok		zg										
47283		31.27	ok		mc										
65035		30.0	ok		dungeon										
18735		28.14	ok		dungeon										
81370		25.27	ok		rare										
80513		24.03	ok		rep										
80613		24.03	ok		rep										
19684		23.78	ok		rep										
11822		23.14	ok		dungeon										
83424		20.4	pvp		pvp	p									
60430		20.03	ok		dungeon										
18102		20.03	ok		dungeon										
20054		19.02	ok	A	pvp										
20159		19.02	ok	H	pvp										
22231		15.61	ok		dungeon										
19438		14.85	ok		bwl										
13101		14.4	ok		rare										
22076		13.78	ok		dungeon										
81261		13.03	ok		mc										
19056		13.0	ok		rep										
14631		12.27	ok		dungeon										
13391		8.9	ok		dungeon										
83266		6.14	ok		rare										
19391		2.16	ok		bwl										
60411		2.03	ok		dungeon										
50190		1.78	ok		dungeon										
16682		1.78	ok		dungeon										
15802		1.78	ok		crafted										
18697		1.78	ok		dungeon										
61297		1.65	ok		kara10										
13282		1.65	ok		dungeon										
19437		1.52	ok		bwl										
60728		1.52	ok		rep										
22247		1.52	ok		dungeon										
18507		1.52	ok		dungeon										
61056		1.4	ok		dungeon										
22311		1.4	ok		dungeon										
16691		1.27	ok		dungeon										
16704		1.14	ok		dungeon										
22245		1.14	ok		dungeon										
18295		0.76	ok		dungeon										
#R
#S	Rings	2
19403		35.85	ok		bwl										
19434		33.76	ok		bwl										
19147		33.0	ok		mc										
19397		30.87	ok		bwl										
60622		30.6	ok		dungeon										
61004		30.51	ok		rep										
22339		29.33	ok		dungeon										
61251		28.64	ok		kara10										
56031		27.61	ok		kara10										
61588		27.33	ok		rare										
22721		26.75	ok		zg										
18403		26.63	ok		ony										
19893		25.6	ok		zg										
20682		25.4	ok		rep										
83468		21.88	ok		dungeon										
81379		21.76	ok		rare										
56032		21.75	ok		mc										
17110		20.4	ok		mc										
56059		20.03	ok		crafted										
61032		19.02	ok		dungeon										
13001		18.89	ok		rare										
12543		18.89	ok		dungeon										
12545		18.89	ok		dungeon										
22433		18.61	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
55503		15.0	ok		world										
19905		14.98	ok		zg										
19138		14.92	ok		mc										
58222		14.6	ok		rep										
60367		13.64	pvp		pvp	p									
13392		12.38	ok		dungeon										
61294		12.0	ok		kara10										
60665		11.89	ok		dungeon										
60415		11.0	ok		dungeon										
18543		9.26	ok		world										
60005		9.0	pvp		pvp	p									
60389		8.63	ok		rare										
21179		8.63	ok		rep										
18103		7.61	ok		dungeon										
13345		2.16	ok		dungeon										
56066		2.03	ok		dungeon										
19140		1.52	ok		mc										
19863		1.52	ok		zg										
60459		1.52	ok		dungeon										
18395		1.52	ok		dungeon										
13283		1.52	ok		dungeon										
60505		1.4	ok		dungeon										
55360		1.4	ok		crafted										
19382		1.27	ok		bwl										
60725		1.27	ok		rep										
19920		1.27	ok		zg										
22681		1.27	ok		rep										
61262		1.27	ok		kara10										
18022		1.27	ok		dungeon										
17045		1.27	ok		dungeon										
13096		1.27	ok		rare										
18314		1.27	ok		dungeon										
60793		1.02	ok		dungeon										
22257		1.02	ok		dungeon										
18398		0.89	ok		rep										
22334		0.89	ok		dungeon										
18684		0.89	ok		dungeon										
61034		0.76	ok		dungeon										
22326		0.76	ok		dungeon										
60368		0.64	pvp		pvp	p									
33154		0.0	ok		ony										
#R
#S	Trinkets	2
19379		70.65	ok		bwl										
60464		40.2	ok		dungeon										
61450		39.33	ok		kara10										
61014		36.33	ok		dungeon										
60501		35.62	ok		dungeon										
60461		34.48	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
60551		28.55	ok		dungeon										
61564		27.92	ok		dungeon										
61299		23.75	ok		kara10										
81364		17.27	ok		rare										
13968		15.22	ok		dungeon										
61563		13.33	ok		dungeon										
11832		12.0	ok		dungeon										
55363		11.87	ok		crafted										
60559		11.87	ok		dungeon										
17064		2.03	ok		ony										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
#R
#S	2H Weapon	1
19356		102.91	ok		bwl										
19355		97.39	ok		bwl										
33152		91.17	ok		ony										
20069		69.49	ok	A	pvp										
20220		69.49	ok	H	pvp										
18842		64.93	ok		mc										
19884		54.92	ok		zg										
55365		49.37	ok		crafted										
17113		46.54	ok		world										
22335		44.6	ok		dungeon										
61031		43.85	ok		dungeon										
80541		39.72	ok		rep										
80641		39.72	ok		rep										
23124		37.88	ok		dungeon										
20654		35.14	ok		rep										
20258		34.03	ok		zg										
19566		33.27	pvp		pvp	p									
19570		33.27	pvp		pvp	p									
18534		32.39	ok		dungeon										
61264		30.0	ok		kara10										
60418		25.78	ok		dungeon										
60347		25.03	ok		dungeon										
13161		17.18	ok		dungeon										
19101		17.03	ok		rep										
19102		17.03	ok		rep										
55366		9.64	ok		crafted										
13249		3.81	ok		dungeon										
60383		3.43	ok		rare										
13000		3.18	ok		rare										
61454		2.92	ok		kara10										
33148		2.54	ok		rep										
60333		2.54	ok		dungeon										
19909		2.41	ok		zg										
33075		2.29	ok		bwl										
83471		2.29	ok		dungeon										
18311		2.29	ok		dungeon										
12532		2.16	ok		dungeon										
55060		2.03	ok		rep										
81375		2.03	ok		rare										
61567		1.91	ok		dungeon										
22394		1.91	ok		dungeon										
80542		1.52	ok		rep										
80642		1.52	ok		rep										
15854		1.52	ok		dungeon										
60546		1.4	ok		dungeon										
#R
#S	1H Weapon	1
19347		66.16	ok		bwl										
61006		51.09	ok		rep										
17103		49.14	ok		mc										
17070		48.88	ok		world										
20070		47.61	ok	A	pvp										
20214		47.61	ok	H	pvp										
18878		36.03	ok		mc										
19864		34.91	ok		zg										
20698		32.76	ok		rare										
19903		25.02	ok		zg										
17015		23.75	ok		dungeon										
22383		20.76	ok		crafted										
22688		20.02	ok		rep										
20720		19.0	ok		rare										
18372		19.0	ok		dungeon										
19964		16.0	ok		zg										
13964		15.02	ok		dungeon										
18396		13.02	ok		dungeon										
51046		13.0	ok		dungeon										
80529		12.89	ok		rep										
80629		12.89	ok		rep										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
13360		9.27	ok		dungeon										
22332		7.61	ok		dungeon										
81360		7.61	ok		rare										
11922		6.0	ok		dungeon										
61566		0.76	ok		dungeon										
58225		0.76	ok		rep										
18491		0.76	ok		dungeon										
22266		0.64	ok		dungeon										
#R
#S	Off-hand	1
19366		35.52	ok		bwl										
19309		34.0	ok		rep										
19315		33.0	ok		rep										
19891		32.72	ok		zg										
19142		30.02	ok		mc										
22329		29.94	ok		dungeon										
58213		27.67	ok		mc										
61268		26.63	ok		kara10										
55361		21.4	ok		crafted										
22253		18.89	ok		dungeon										
80539		16.27	ok		rep										
80639		16.27	ok		rep										
60417		16.02	ok		dungeon										
60803		14.64	ok		dungeon										
60387		13.33	ok		rare										
23156		10.65	ok		dungeon										
19922		7.61	ok		zg										
18695		2.16	ok		dungeon										
13261		2.03	ok		dungeon										
17067		1.91	ok		ony										
13353		1.91	ok		dungeon										
80540		1.52	ok		rep										
80640		1.52	ok		rep										
83453		1.52	ok		dungeon										
15805		1.4	ok		dungeon										
83261		1.27	ok		rare										
21185		1.27	ok		rep										
19310		1.14	ok		rep										
55038		1.14	ok		rep										
13385		1.02	ok		dungeon										
81125		1.02	ok		dungeon										
18536		0.89	ok		dungeon										
55362		0.76	ok		rep										
22319		0.64	ok		dungeon										
11928		0.64	ok		dungeon										
4696		0.64	ok		rare										
#R
#S	Ranged	1
19367		19.4	ok		bwl										
19861		18.0	ok		zg										
13396		14.0	ok		dungeon										
61020		14.0	ok		dungeon										
17077		13.14	ok		mc										
60427		13.0	ok		dungeon										
58253		11.87	ok		rep										
13938		11.51	ok		dungeon										
80544		11.51	ok		rep										
80644		11.51	ok		rep										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
20672		6.14	ok		rep										
55134		1.78	ok		dungeon										
18761		1.4	ok		dungeon										
19927		1.4	ok		zg										
83467		1.27	ok		dungeon										
19130		0.89	ok		world										
19435		0.89	ok		bwl										
22254		0.76	ok		dungeon										
58205		0.76	ok		mc										
61019		0.64	ok		dungeon										
60805		0.51	ok		dungeon										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
18483		0.0	ok		dungeon										
19967		0.0	ok		zg										
33076		0.0	ok		bwl										
80545		0.0	ok		rep										
80645		0.0	ok		rep										
84602		0.0	ok		rep										
#R
]], ench = [[
#G	Head
	+1% Haste	11.87	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Fire Spell Damage		ok			Fire:6
#G	Shoulders
	+2% Haste	23.75	ok			Haste:2
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Health +35		ok			
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +7		ok			Stamina:7
#G	Gloves
	Attack Speed +1%	11.87	ok			Haste:1
	Binds when picked up		ok			
	Minor Mount Speed Increase		ok			
#G	Legs
	+1% Haste	11.87	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c3", name = "Destruction", host = "bal", set = "Shadow", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Shadow"] = 1, ["SpellHit"] = 13.325, ["Haste"] = 11.873, ["SpellCrit"] = 7.611, ["Intellect"] = 0.127 }, wsrc = "Clown's Warlock OctoWoW sheet, SM/Ruin sim", sheet = [[
#S	Head	1
19375		53.27	ok		bwl										
61187		50.65	ok		kara10										
56060		49.14	ok		mc										
47284		48.18	ok		bwl										
47276		46.12	ok		mc										
22267		43.61	ok		dungeon										
16929		42.64	ok		ony										
19886		42.27	ok		zg										
16808		41.99	ok		mc										
22074		41.74	ok		dungeon										
56064		40.37	ok		dungeon										
60724		38.07	ok		rep										
83428		34.91	pvp		pvp	p									
19999		34.26	ok		rep										
12752		32.1	ok		dungeon										
61252		31.13	ok		kara10										
18727		31.02	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
60419		29.78	ok		dungeon										
55518		21.78	ok		crafted										
22225		19.91	ok		dungeon										
22757		18.0	ok		rep										
13390		17.18	ok		dungeon										
60540		15.86	ok		dungeon										
18526		9.9	ok		dungeon										
80850		9.9	ok		rep										
60408		9.52	ok		dungeon										
82950		9.52	ok		dungeon										
16686		3.81	ok		dungeon										
12604		3.56	ok		dungeon										
11839		3.43	ok		dungeon										
16693		3.05	ok		dungeon										
14140		2.92	ok		crafted										
16698		2.92	ok		dungeon										
13986		2.54	ok		dungeon										
58226		2.29	ok		rep										
22720		1.91	ok		zg										
83451		1.91	ok		dungeon										
22302		1.91	ok		dungeon										
19132		1.78	ok		world										
3075		1.27	ok		rare										
#R
#S	Neck	1
18814		34.89	ok		mc										
17109		29.14	ok		mc										
19876		26.85	ok		zg										
56072		23.75	ok		crafted										
22403		23.34	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.4	ok		rep										
55496		21.27	ok		world										
18691		20.89	ok		dungeon										
60996		19.48	ok		dungeon										
61703		17.02	ok		dungeon										
12103		14.47	ok		dungeon										
1443		13.29	ok		rare										
61043		13.0	ok		dungeon										
18728		13.0	ok		dungeon										
60735		11.89	ok		dungeon										
60997		11.87	ok		dungeon										
81374		9.65	ok		rare										
58221		9.39	ok		rep										
60412		9.14	ok		dungeon										
61012		9.02	ok		rep										
18317		8.5	ok		dungeon										
19371		2.29	ok		bwl										
14558		1.78	ok		rare										
13141		1.78	ok		dungeon										
60463		1.52	ok		dungeon										
19885		1.4	ok		zg										
61015		1.27	ok		dungeon										
61029		1.27	ok		dungeon										
18397		1.27	ok		dungeon										
19096		1.27	ok	H	rep										
19098		1.27	ok	A	rep										
22327		1.14	ok		dungeon										
51045		1.14	ok		dungeon										
60497		1.02	ok		dungeon										
83274		1.02	ok		rare										
20685		0.76	ok		rep										
18289		0.76	ok		dungeon										
13960		0.64	ok		dungeon										
18678		0.64	ok		rep										
33143		0.64	ok		rep										
#R
#S	Shoulders	1
84601		37.87	ok		rep										
47285		37.41	ok		bwl										
19370		36.16	ok		bwl										
16932		32.39	ok		bwl										
16807		30.85	ok		mc										
47277		30.54	ok		mc										
83464		26.29	ok		dungeon										
20061		22.16	ok	A	pvp										
20176		22.16	ok	H	pvp										
18681		22.03	ok		dungeon										
22073		21.03	ok		dungeon										
83427		19.78	pvp		pvp	p									
61027		19.02	ok		dungeon										
16980		18.0	ok		rep										
83448		15.86	ok		dungeon										
19059		15.0	ok		rep										
19849		14.41	ok		zg										
22412		14.29	ok		dungeon										
14538		14.14	ok		dungeon										
55519		14.0	ok		crafted										
13013		13.54	ok		rare										
20686		13.33	ok		rep										
13185		10.16	ok		dungeon										
18720		9.64	ok		dungeon										
22758		7.0	ok		rep										
13374		2.79	ok		dungeon										
16689		2.79	ok		dungeon										
16695		2.67	ok		dungeon										
19050		2.16	ok		rep										
14139		2.16	ok		crafted										
16701		1.91	ok		dungeon										
11782		1.52	ok		dungeon										
14633		1.4	ok		dungeon										
22305		1.4	ok		dungeon										
22405		1.4	ok		dungeon										
51047		1.02	ok		dungeon										
#R
#S	Cloak	1
19857		37.6	ok		zg										
19378		35.78	ok		bwl										
18811		31.02	ok		mc										
61753		26.85	ok		dungeon										
55056		24.33	ok		rep										
22711		23.76	ok		zg										
58208		23.61	ok		mc										
60409		23.0	ok		dungeon										
17078		22.16	ok		ony										
18509		20.94	ok		dungeon										
58224		20.61	ok		rep										
20697		20.51	ok		rare										
51048		19.51	ok		dungeon										
50430		17.27	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
22330		14.72	ok		dungeon										
61544		14.64	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
80506		13.14	ok		rep										
80606		13.14	ok		rep										
20691		12.76	ok		rep										
83456		8.88	ok		dungeon										
18496		8.88	ok		dungeon										
20218		8.63	ok		dungeon										
60549		7.61	ok		dungeon										
13376		2.03	ok		dungeon										
19430		1.65	ok		bwl										
18208		1.65	ok		world										
12968		1.52	ok		dungeon										
33129		1.4	ok		rep										
60500		1.4	ok		dungeon										
18389		1.4	ok		dungeon										
18510		1.27	ok		dungeon										
81373		1.02	ok		rare										
18743		0.89	ok		dungeon										
19870		0.76	ok		zg										
81122		0.76	ok		dungeon										
17061		0.64	ok		dungeon										
#R
#S	Chest	1
47286		55.37	ok		bwl										
65003		53.33	ok		world										
61284		50.36	ok		kara10										
83426		47.33	pvp		pvp	p									
14153		46.0	ok		crafted										
16931		44.64	ok		bwl										
19682		41.98	ok		rep										
14136		41.52	ok		crafted										
47278		40.5	ok		mc										
20033		40.33	ok		zg										
19145		40.13	ok		mc										
16809		39.86	ok		mc										
80512		36.36	ok		rep										
80612		36.36	ok		rep										
21183		35.41	ok		rep										
22075		34.9	ok		dungeon										
19156		32.0	ok		rep										
55520		31.48	ok		crafted										
60542		30.01	ok		dungeon										
18385		28.65	ok		dungeon										
19399		26.79	ok		bwl										
20032		24.92	ok		zg										
60425		23.73	ok		dungeon										
13314		22.54	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
11924		19.52	ok		dungeon										
13388		17.54	ok		dungeon										
22756		12.0	ok		rep										
14626		9.52	ok		dungeon										
16688		3.94	ok		dungeon										
58237		3.18	ok		mc										
16690		3.05	ok		dungeon										
16700		2.67	ok		dungeon										
55052		2.54	ok		rep										
14138		2.54	ok		crafted										
18486		2.29	ok		dungeon										
12462		2.16	ok		dungeon										
22301		1.91	ok		dungeon										
18532		1.65	ok		dungeon										
61002		1.52	ok		rep										
60794		1.52	ok		dungeon										
10806		1.4	ok		dungeon										
61250		1.27	ok		kara10										
13346		0.64	ok		dungeon										
#R
#S	Wrists	1
19374		39.6	ok		bwl										
21186		34.33	ok		rep										
61362		24.64	ok		crafted										
19595		23.14	pvp		pvp	p									
19596		20.76	pvp		pvp	p									
47287		20.03	ok		bwl										
18263		18.0	ok		mc										
47279		17.91	ok		mc										
16934		17.65	ok		bwl										
16804		17.52	ok		mc										
19848		17.02	ok		zg										
56096		16.76	ok		dungeon										
22071		14.52	ok		dungeon										
83425		13.27	pvp		pvp	p									
18497		13.27	ok		dungeon										
55036		13.02	ok		rep										
61282		12.27	ok		kara10										
22655		12.0	ok		crafted										
19135		9.26	ok		world										
13107		2.16	ok		rare										
16683		1.91	ok		dungeon										
11962		1.91	ok		dungeon										
12626		1.78	ok		dungeon										
22667		1.4	ok		rep										
14629		1.4	ok		dungeon										
60548		1.4	ok		dungeon										
33124		1.27	ok		rep										
16697		1.27	ok		dungeon										
16703		1.27	ok		dungeon										
23129		1.14	ok		dungeon										
61245		1.02	ok		kara10										
22313		1.02	ok		dungeon										
13958		0.89	ok		dungeon										
#R
#S	Gloves	1
19407		45.03	ok		bwl										
47288		40.61	ok		bwl										
16928		35.23	ok		bwl										
61186		34.52	ok		kara10										
19929		33.6	ok		zg										
47280		33.48	ok		mc										
18407		33.0	ok		dungeon										
60907		30.0	ok		rep										
22077		29.36	ok		dungeon										
18808		29.06	ok		mc										
14146		28.49	ok		crafted										
13253		26.76	ok		dungeon										
33127		26.33	ok		rep										
61363		25.89	ok		crafted										
61283		25.01	ok		kara10										
16805		23.52	ok		mc										
80515		22.27	ok		rep										
80615		22.27	ok		rep										
23128		21.78	ok		dungeon										
83421		18.14	pvp		pvp	p									
22256		17.4	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
18387		9.52	ok		dungeon										
18369		8.88	ok		dungeon										
19369		2.54	ok		bwl										
18409		2.29	ok		dungeon										
18730		1.91	ok		dungeon										
16684		1.78	ok		dungeon										
12554		1.65	ok		dungeon										
61298		1.52	ok		kara10										
18693		1.52	ok		dungeon										
22304		1.4	ok		dungeon										
60424		1.27	ok		dungeon										
16692		1.27	ok		dungeon										
18408		1.14	ok		dungeon										
16705		1.14	ok		dungeon										
13181		1.14	ok		dungeon										
#R
#S	Waist	1
47289		43.36	ok		bwl										
19388		40.19	ok		bwl										
16933		37.14	ok		bwl										
19400		36.52	ok		bwl										
19136		34.64	ok		mc										
47281		33.78	ok		mc										
18809		33.0	ok		mc										
61288		32.6	ok		kara10										
22716		29.89	ok		zg										
16806		29.52	ok		mc										
20047		26.37	ok	A	pvp										
20163		26.37	ok	H	pvp										
60626		24.14	ok		dungeon										
18405		22.79	ok		dungeon										
22070		21.64	ok		dungeon										
80514		20.03	ok		rep										
80614		20.03	ok		rep										
19090		19.27	ok	H	rep										
19094		19.27	ok	A	rep										
81017		17.0	ok		dungeon										
13956		15.74	ok		dungeon										
83420		15.4	pvp		pvp	p									
18740		12.52	ok		dungeon										
12589		11.29	ok		dungeon										
61568		9.64	ok		dungeon										
16685		2.67	ok		dungeon										
16696		2.54	ok		dungeon										
60386		2.41	ok		rare										
20217		2.16	ok		zg										
13403		2.16	ok		dungeon										
16702		2.16	ok		dungeon										
19047		2.16	ok		rep										
58218		2.16	ok		rep										
23126		1.78	ok		dungeon										
22306		1.4	ok		dungeon										
11807		1.27	ok		dungeon										
61254		1.14	ok		kara10										
60909		1.14	ok		rep										
18327		1.14	ok		dungeon										
#R
#S	Legs	1
19133		64.0	ok		world										
47290		48.05	ok		bwl										
61285		47.47	ok		kara10										
22747		44.39	pvp	H	pvp	p									
22752		44.39	pvp	A	pvp	p									
19165		43.0	ok		rep										
16930		42.03	ok		mc										
19683		41.23	ok		rep										
22072		39.86	ok		dungeon										
47282		38.41	ok		mc										
22342		36.03	ok		dungeon										
61033		35.78	ok		dungeon										
13170		35.02	ok		dungeon										
16810		34.41	ok		mc										
61361		33.17	ok		crafted										
80516		31.29	ok		rep										
80616		31.29	ok		rep										
19895		30.54	ok		zg										
83423		24.65	pvp		pvp	p									
55521		24.0	ok		crafted										
12965		21.03	ok		dungeon										
18745		16.41	ok		dungeon										
61256		13.65	ok		kara10										
19385		9.14	ok		bwl										
20674		7.61	ok		rep										
18545		3.05	ok		world										
60667		3.05	ok		dungeon										
13389		2.54	ok		dungeon										
14577		2.54	ok		dungeon										
16687		2.54	ok		dungeon										
18386		2.54	ok		dungeon										
14632		2.29	ok		dungeon										
10807		2.29	ok		dungeon										
22303		1.91	ok		dungeon										
16694		1.91	ok		dungeon										
19899		1.78	ok		zg										
18872		1.78	ok		mc										
16699		1.78	ok		dungeon										
14137		1.78	ok		crafted										
11929		1.52	ok		dungeon										
51025		1.52	ok		rare										
11841		0.89	ok		dungeon										
#R
#S	Boots	1
16927		40.1	ok		bwl										
47291		39.54	ok		bwl										
61281		36.98	ok		kara10										
19131		33.27	ok		world										
16803		32.72	ok		mc										
19897		31.52	ok		zg										
47283		31.27	ok		mc										
65035		30.0	ok		dungeon										
18735		28.14	ok		dungeon										
81370		25.27	ok		rare										
80513		24.03	ok		rep										
80613		24.03	ok		rep										
19684		23.78	ok		rep										
11822		23.14	ok		dungeon										
83424		20.4	pvp		pvp	p									
60430		20.03	ok		dungeon										
18102		20.03	ok		dungeon										
20054		19.02	ok	A	pvp										
20159		19.02	ok	H	pvp										
22231		15.61	ok		dungeon										
19438		14.85	ok		bwl										
13101		14.4	ok		rare										
22076		13.78	ok		dungeon										
81261		13.03	ok		mc										
19056		13.0	ok		rep										
14631		12.27	ok		dungeon										
13391		8.9	ok		dungeon										
83266		6.14	ok		rare										
19391		2.16	ok		bwl										
60411		2.03	ok		dungeon										
50190		1.78	ok		dungeon										
16682		1.78	ok		dungeon										
15802		1.78	ok		crafted										
18697		1.78	ok		dungeon										
61297		1.65	ok		kara10										
13282		1.65	ok		dungeon										
19437		1.52	ok		bwl										
60728		1.52	ok		rep										
22247		1.52	ok		dungeon										
18507		1.52	ok		dungeon										
61056		1.4	ok		dungeon										
22311		1.4	ok		dungeon										
16691		1.27	ok		dungeon										
16704		1.14	ok		dungeon										
22245		1.14	ok		dungeon										
18295		0.76	ok		dungeon										
#R
#S	Rings	2
19403		35.85	ok		bwl										
19434		33.76	ok		bwl										
19147		33.0	ok		mc										
19397		30.87	ok		bwl										
60622		30.6	ok		dungeon										
61004		30.51	ok		rep										
22339		29.33	ok		dungeon										
61251		28.64	ok		kara10										
56031		27.61	ok		kara10										
61588		27.33	ok		rare										
22721		26.75	ok		zg										
18403		26.63	ok		ony										
19893		25.6	ok		zg										
20682		25.4	ok		rep										
83468		21.88	ok		dungeon										
81379		21.76	ok		rare										
56032		21.75	ok		mc										
17110		20.4	ok		mc										
56059		20.03	ok		crafted										
61032		19.02	ok		dungeon										
13001		18.89	ok		rare										
12543		18.89	ok		dungeon										
12545		18.89	ok		dungeon										
22433		18.61	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
55503		15.0	ok		world										
19905		14.98	ok		zg										
19138		14.92	ok		mc										
58222		14.6	ok		rep										
60367		13.64	pvp		pvp	p									
13392		12.38	ok		dungeon										
61294		12.0	ok		kara10										
60665		11.89	ok		dungeon										
60415		11.0	ok		dungeon										
18543		9.26	ok		world										
60005		9.0	pvp		pvp	p									
60389		8.63	ok		rare										
21179		8.63	ok		rep										
18103		7.61	ok		dungeon										
13345		2.16	ok		dungeon										
56066		2.03	ok		dungeon										
19140		1.52	ok		mc										
19863		1.52	ok		zg										
60459		1.52	ok		dungeon										
18395		1.52	ok		dungeon										
13283		1.52	ok		dungeon										
60505		1.4	ok		dungeon										
55360		1.4	ok		crafted										
19382		1.27	ok		bwl										
60725		1.27	ok		rep										
19920		1.27	ok		zg										
22681		1.27	ok		rep										
61262		1.27	ok		kara10										
18022		1.27	ok		dungeon										
17045		1.27	ok		dungeon										
13096		1.27	ok		rare										
18314		1.27	ok		dungeon										
60793		1.02	ok		dungeon										
22257		1.02	ok		dungeon										
18398		0.89	ok		rep										
22334		0.89	ok		dungeon										
18684		0.89	ok		dungeon										
61034		0.76	ok		dungeon										
22326		0.76	ok		dungeon										
60368		0.64	pvp		pvp	p									
33154		0.0	ok		ony										
#R
#S	Trinkets	2
19379		70.65	ok		bwl										
60464		40.2	ok		dungeon										
61450		39.33	ok		kara10										
61014		36.33	ok		dungeon										
60501		35.62	ok		dungeon										
60461		34.48	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
60551		28.55	ok		dungeon										
61564		27.92	ok		dungeon										
61299		23.75	ok		kara10										
81364		17.27	ok		rare										
13968		15.22	ok		dungeon										
61563		13.33	ok		dungeon										
11832		12.0	ok		dungeon										
55363		11.87	ok		crafted										
60559		11.87	ok		dungeon										
17064		2.03	ok		ony										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
#R
#S	2H Weapon	1
19356		102.91	ok		bwl										
19355		97.39	ok		bwl										
33152		91.17	ok		ony										
20069		69.49	ok	A	pvp										
20220		69.49	ok	H	pvp										
18842		64.93	ok		mc										
19884		54.92	ok		zg										
55365		49.37	ok		crafted										
17113		46.54	ok		world										
22335		44.6	ok		dungeon										
61031		43.85	ok		dungeon										
80541		39.72	ok		rep										
80641		39.72	ok		rep										
23124		37.88	ok		dungeon										
20654		35.14	ok		rep										
20258		34.03	ok		zg										
19566		33.27	pvp		pvp	p									
19570		33.27	pvp		pvp	p									
18534		32.39	ok		dungeon										
61264		30.0	ok		kara10										
60418		25.78	ok		dungeon										
60347		25.03	ok		dungeon										
13161		17.18	ok		dungeon										
19101		17.03	ok		rep										
19102		17.03	ok		rep										
55366		9.64	ok		crafted										
13249		3.81	ok		dungeon										
60383		3.43	ok		rare										
13000		3.18	ok		rare										
61454		2.92	ok		kara10										
33148		2.54	ok		rep										
60333		2.54	ok		dungeon										
19909		2.41	ok		zg										
33075		2.29	ok		bwl										
83471		2.29	ok		dungeon										
18311		2.29	ok		dungeon										
12532		2.16	ok		dungeon										
55060		2.03	ok		rep										
81375		2.03	ok		rare										
61567		1.91	ok		dungeon										
22394		1.91	ok		dungeon										
80542		1.52	ok		rep										
80642		1.52	ok		rep										
15854		1.52	ok		dungeon										
60546		1.4	ok		dungeon										
#R
#S	1H Weapon	1
19347		66.16	ok		bwl										
61006		51.09	ok		rep										
17103		49.14	ok		mc										
17070		48.88	ok		world										
20070		47.61	ok	A	pvp										
20214		47.61	ok	H	pvp										
18878		36.03	ok		mc										
19864		34.91	ok		zg										
20698		32.76	ok		rare										
19903		25.02	ok		zg										
17015		23.75	ok		dungeon										
22383		20.76	ok		crafted										
22688		20.02	ok		rep										
20720		19.0	ok		rare										
18372		19.0	ok		dungeon										
19964		16.0	ok		zg										
13964		15.02	ok		dungeon										
18396		13.02	ok		dungeon										
51046		13.0	ok		dungeon										
80529		12.89	ok		rep										
80629		12.89	ok		rep										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
13360		9.27	ok		dungeon										
22332		7.61	ok		dungeon										
81360		7.61	ok		rare										
11922		6.0	ok		dungeon										
61566		0.76	ok		dungeon										
58225		0.76	ok		rep										
18491		0.76	ok		dungeon										
22266		0.64	ok		dungeon										
#R
#S	Off-hand	1
19366		35.52	ok		bwl										
19309		34.0	ok		rep										
19315		33.0	ok		rep										
19891		32.72	ok		zg										
19142		30.02	ok		mc										
22329		29.94	ok		dungeon										
58213		27.67	ok		mc										
61268		26.63	ok		kara10										
55361		21.4	ok		crafted										
22253		18.89	ok		dungeon										
80539		16.27	ok		rep										
80639		16.27	ok		rep										
60417		16.02	ok		dungeon										
60803		14.64	ok		dungeon										
60387		13.33	ok		rare										
23156		10.65	ok		dungeon										
19922		7.61	ok		zg										
18695		2.16	ok		dungeon										
13261		2.03	ok		dungeon										
17067		1.91	ok		ony										
13353		1.91	ok		dungeon										
80540		1.52	ok		rep										
80640		1.52	ok		rep										
83453		1.52	ok		dungeon										
15805		1.4	ok		dungeon										
83261		1.27	ok		rare										
21185		1.27	ok		rep										
19310		1.14	ok		rep										
55038		1.14	ok		rep										
13385		1.02	ok		dungeon										
81125		1.02	ok		dungeon										
18536		0.89	ok		dungeon										
55362		0.76	ok		rep										
22319		0.64	ok		dungeon										
11928		0.64	ok		dungeon										
4696		0.64	ok		rare										
#R
#S	Ranged	1
19367		19.4	ok		bwl										
19861		18.0	ok		zg										
13396		14.0	ok		dungeon										
61020		14.0	ok		dungeon										
17077		13.14	ok		mc										
60427		13.0	ok		dungeon										
58253		11.87	ok		rep										
13938		11.51	ok		dungeon										
80544		11.51	ok		rep										
80644		11.51	ok		rep										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
20672		6.14	ok		rep										
55134		1.78	ok		dungeon										
18761		1.4	ok		dungeon										
19927		1.4	ok		zg										
83467		1.27	ok		dungeon										
19130		0.89	ok		world										
19435		0.89	ok		bwl										
22254		0.76	ok		dungeon										
58205		0.76	ok		mc										
61019		0.64	ok		dungeon										
60805		0.51	ok		dungeon										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
18483		0.0	ok		dungeon										
19967		0.0	ok		zg										
33076		0.0	ok		bwl										
80545		0.0	ok		rep										
80645		0.0	ok		rep										
84602		0.0	ok		rep										
#R
]], ench = [[
#G	Head
	+1% Haste	11.87	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Fire Spell Damage		ok			Fire:6
#G	Shoulders
	+2% Haste	23.75	ok			Haste:2
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Health +35		ok			
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +7		ok			Stamina:7
#G	Gloves
	Attack Speed +1%	11.87	ok			Haste:1
	Binds when picked up		ok			
	Minor Mount Speed Increase		ok			
#G	Legs
	+1% Haste	11.87	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c4", name = "Demonology", host = "bal", set = "Fire", base = "c2", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Fire"] = 1, ["SpellHit"] = 13.656, ["Haste"] = 0.461, ["SpellCrit"] = 10.369, ["Intellect"] = 0.173 }, wsrc = "Clown's Warlock OctoWoW sheet, Fire sim (Destruction weights, no Demonology weights yet)", sheet = [[
#S	Head	1
19375		59.89	ok		bwl										
61187		28.52	ok		kara10										
56060		37.83	ok		mc										
47284		37.96	ok		bwl										
47276		36.1	ok		mc										
22267		44.77	ok		dungeon										
16929		46.14	ok		ony										
19886		42.73	ok		zg										
16808		43.29	ok		mc										
22074		42.94	ok		dungeon										
56064		41.81	ok		dungeon										
60724		42.87	ok		rep										
83428		38.87	pvp		pvp	p									
19999		37.68	ok		rep										
12752		39.24	ok		dungeon										
61252		37.33	ok		kara10										
18727		31.38	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
60419		30.42	ok		dungeon										
55518		22.42	ok		crafted										
22225		20.6	ok		dungeon										
22757		18.0	ok		rep										
13390		18.33	ok		dungeon										
60540		17.12	ok		dungeon										
18526		13.48	ok		dungeon										
80850		39.48	ok		rep										
60408		12.96	ok		dungeon										
82950		12.96	ok		dungeon										
16686		5.19	ok		dungeon										
12604		4.84	ok		dungeon										
11839		4.67	ok		dungeon										
16693		4.15	ok		dungeon										
14140		3.98	ok		crafted										
16698		3.98	ok		dungeon										
13986		3.46	ok		dungeon										
58226		3.11	ok		rep										
22720		2.6	ok		zg										
83451		2.6	ok		dungeon										
22302		2.6	ok		dungeon										
19132		2.42	ok		world										
3075		44.73	ok		rare										
#R
#S	Neck	1
18814		35.21	ok		mc										
17109		18.19	ok		mc										
19876		16.37	ok		zg										
56072		0.92	ok		crafted										
22403		24.04	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.9	ok		rep										
55496		21.73	ok		world										
18691		1.21	ok		dungeon										
60996		10.83	ok		dungeon										
61703		17.38	ok		dungeon										
12103		15.21	ok		dungeon										
1443		14.11	ok		rare										
61043		0.0	ok		dungeon										
18728		0.0	ok		dungeon										
60735		12.21	ok		dungeon										
60997		0.46	ok		dungeon										
81374		10.25	ok		rare										
58221		12.79	ok		rep										
60412		12.45	ok		dungeon										
61012		9.38	ok		rep										
18317		11.58	ok		dungeon										
19371		3.11	ok		bwl										
14558		2.42	ok		rare										
13141		2.42	ok		dungeon										
60463		2.08	ok		dungeon										
19885		1.9	ok		zg										
61015		1.73	ok		dungeon										
61029		1.73	ok		dungeon										
18397		1.73	ok		dungeon										
19096		1.73	ok	H	rep										
19098		1.73	ok	A	rep										
22327		1.56	ok		dungeon										
51045		1.56	ok		dungeon										
60497		1.38	ok		dungeon										
83274		1.38	ok		rare										
20685		1.04	ok		rep										
18289		1.04	ok		dungeon										
13960		0.87	ok		dungeon										
18678		0.87	ok		rep										
33143		0.87	ok		rep										
#R
#S	Shoulders	1
84601		26.46	ok		rep										
47285		26.92	ok		bwl										
19370		36.94	ok		bwl										
16932		35.79	ok		bwl										
16807		31.73	ok		mc										
47277		20.09	ok		mc										
83464		3.11	ok		dungeon										
20061		22.94	ok	A	pvp										
20176		22.94	ok	H	pvp										
18681		22.77	ok		dungeon										
22073		21.77	ok		dungeon										
83427		20.42	pvp		pvp	p									
61027		19.38	ok		dungeon										
16980		18.0	ok		rep										
83448		17.12	ok		dungeon										
19059		15.0	ok		rep										
19849		15.29	ok		zg										
22412		15.11	ok		dungeon										
14538		1.56	ok		dungeon										
55519		14.0	ok		crafted										
13013		14.46	ok		rare										
20686		13.66	ok		rep										
13185		10.94	ok		dungeon										
18720		13.14	ok		dungeon										
22758		7.0	ok		rep										
13374		3.81	ok		dungeon										
16689		3.81	ok		dungeon										
16695		3.63	ok		dungeon										
19050		2.94	ok		rep										
14139		2.94	ok		crafted										
16701		2.6	ok		dungeon										
11782		2.08	ok		dungeon										
14633		1.9	ok		dungeon										
22305		1.9	ok		dungeon										
22405		1.9	ok		dungeon										
51047		1.38	ok		dungeon										
#R
#S	Cloak	1
19857		38.39	ok		zg										
19378		36.42	ok		bwl										
18811		20.02	ok		mc										
61753		27.73	ok		dungeon										
55056		24.66	ok		rep										
22711		24.04	ok		zg										
58208		26.37	ok		mc										
60409		0.0	ok		dungeon										
17078		22.94	ok		ony										
18509		24.03	ok		dungeon										
58224		23.37	ok		rep										
20697		20.69	ok		rare										
51048		19.69	ok		dungeon										
50430		17.73	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
22330		15.56	ok		dungeon										
61544		14.87	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
80506		13.56	ok		rep										
80606		13.56	ok		rep										
20691		1.67	ok		rep										
83456		12.1	ok		dungeon										
18496		12.1	ok		dungeon										
20218		11.75	ok		dungeon										
60549		10.37	ok		dungeon										
13376		2.77	ok		dungeon										
19430		2.25	ok		bwl										
18208		2.25	ok		world										
12968		2.08	ok		dungeon										
33129		1.9	ok		rep										
60500		1.9	ok		dungeon										
18389		1.9	ok		dungeon										
18510		1.73	ok		dungeon										
81373		1.38	ok		rare										
18743		1.21	ok		dungeon										
19870		1.04	ok		zg										
81122		1.04	ok		dungeon										
17061		0.87	ok		dungeon										
#R
#S	Chest	1
47286		45.44	ok		bwl										
65003		53.66	ok		world										
61284		51.42	ok		kara10										
83426		50.93	pvp		pvp	p									
14153		46.0	ok		crafted										
16931		48.14	ok		bwl										
19682		42.91	ok		rep										
14136		2.08	ok		crafted										
47278		41.98	ok		mc										
20033		40.66	ok		zg										
19145		46.33	ok		mc										
16809		41.12	ok		mc										
80512		37.42	ok		rep										
80612		37.42	ok		rep										
21183		39.17	ok		rep										
22075		38.48	ok		dungeon										
19156		32.0	ok		rep										
55520		32.6	ok		crafted										
60542		33.27	ok		dungeon										
18385		29.25	ok		dungeon										
19399		27.81	ok		bwl										
20032		25.98	ok		zg										
60425		27.83	ok		dungeon										
13314		23.46	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
11924		20.08	ok		dungeon										
13388		18.46	ok		dungeon										
22756		12.0	ok		rep										
14626		10.08	ok		dungeon										
16688		5.36	ok		dungeon										
58237		4.32	ok		mc										
16690		4.15	ok		dungeon										
16700		3.63	ok		dungeon										
55052		3.46	ok		rep										
14138		3.46	ok		crafted										
18486		3.11	ok		dungeon										
12462		2.94	ok		dungeon										
22301		2.6	ok		dungeon										
18532		2.25	ok		dungeon										
61002		2.08	ok		rep										
60794		2.08	ok		dungeon										
10806		1.9	ok		dungeon										
61250		1.73	ok		kara10										
13346		0.87	ok		dungeon										
#R
#S	Wrists	1
19374		40.39	ok		bwl										
21186		34.66	ok		rep										
61362		2.13	ok		crafted										
19595		23.56	pvp		pvp	p									
19596		21.04	pvp		pvp	p									
47287		20.77	ok		bwl										
18263		18.0	ok		mc										
47279		18.6	ok		mc										
16934		18.25	ok		bwl										
16804		18.08	ok		mc										
19848		17.38	ok		zg										
56096		17.04	ok		dungeon										
22071		15.08	ok		dungeon										
83425		13.73	pvp		pvp	p									
18497		13.73	ok		dungeon										
55036		13.38	ok		rep										
61282		12.73	ok		kara10										
22655		12.0	ok		crafted										
19135		12.62	ok		world										
13107		2.94	ok		rare										
16683		2.6	ok		dungeon										
11962		2.6	ok		dungeon										
12626		2.42	ok		dungeon										
22667		1.9	ok		rep										
14629		1.9	ok		dungeon										
60548		1.9	ok		dungeon										
33124		1.73	ok		rep										
16697		1.73	ok		dungeon										
16703		1.73	ok		dungeon										
23129		1.56	ok		dungeon										
61245		1.38	ok		kara10										
22313		1.38	ok		dungeon										
13958		1.21	ok		dungeon										
#R
#S	Gloves	1
19407		2.77	ok		bwl										
47288		30.4	ok		bwl										
16928		36.25	ok		bwl										
61186		12.34	ok		kara10										
19929		34.39	ok		zg										
47280		23.23	ok		mc										
18407		0.0	ok		dungeon										
60907		30.0	ok		rep										
22077		30.42	ok		dungeon										
18808		53.6	ok		mc										
14146		34.47	ok		crafted										
13253		27.04	ok		dungeon										
33127		26.66	ok		rep										
61363		26.21	ok		crafted										
61283		28.27	ok		kara10										
16805		26.96	ok		mc										
80515		22.73	ok		rep										
80615		22.73	ok		rep										
23128		2.42	ok		dungeon										
83421		18.56	pvp		pvp	p									
22256		17.9	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
18387		12.96	ok		dungeon										
18369		12.1	ok		dungeon										
19369		3.46	ok		bwl										
18409		3.11	ok		dungeon										
18730		2.6	ok		dungeon										
16684		2.42	ok		dungeon										
12554		2.25	ok		dungeon										
61298		2.08	ok		kara10										
18693		2.08	ok		dungeon										
22304		1.9	ok		dungeon										
60424		24.73	ok		dungeon										
16692		1.73	ok		dungeon										
18408		34.56	ok		dungeon										
16705		1.56	ok		dungeon										
13181		1.56	ok		dungeon										
#R
#S	Waist	1
47289		44.42	ok		bwl										
19388		41.77	ok		bwl										
16933		40.45	ok		bwl										
19400		37.08	ok		bwl										
19136		38.14	ok		mc										
47281		23.06	ok		mc										
18809		0.0	ok		mc										
61288		33.39	ok		kara10										
22716		30.21	ok		zg										
16806		32.96	ok		mc										
20047		29.41	ok	A	pvp										
20163		29.41	ok	H	pvp										
60626		24.56	ok		dungeon										
18405		26.69	ok		dungeon										
22070		25.14	ok		dungeon										
80514		20.77	ok		rep										
80614		20.77	ok		rep										
19090		19.73	ok	H	rep										
19094		19.73	ok	A	rep										
81017		0.0	ok		dungeon										
13956		16.94	ok		dungeon										
83420		15.9	pvp		pvp	p									
18740		13.08	ok		dungeon										
12589		12.11	ok		dungeon										
61568		13.14	ok		dungeon										
16685		3.63	ok		dungeon										
16696		3.46	ok		dungeon										
60386		3.29	ok		rare										
20217		2.94	ok		zg										
13403		2.94	ok		dungeon										
16702		2.94	ok		dungeon										
19047		2.94	ok		rep										
58218		2.94	ok		rep										
23126		2.42	ok		dungeon										
22306		1.9	ok		dungeon										
11807		15.73	ok		dungeon										
61254		1.56	ok		kara10										
60909		1.56	ok		rep										
18327		1.56	ok		dungeon										
#R
#S	Legs	1
19133		0.0	ok		world										
47290		37.79	ok		bwl										
61285		48.21	ok		kara10										
22747		47.79	pvp	H	pvp	p									
22752		47.79	pvp	A	pvp	p									
19165		43.0	ok		rep										
16930		42.77	ok		mc										
19683		42.25	ok		rep										
22072		41.12	ok		dungeon										
47282		27.92	ok		mc										
22342		2.77	ok		dungeon										
61033		2.42	ok		dungeon										
13170		35.38	ok		dungeon										
16810		35.29	ok		mc										
61361		37.21	ok		crafted										
80516		32.11	ok		rep										
80616		32.11	ok		rep										
19895		31.46	ok		zg										
83423		25.25	pvp		pvp	p									
55521		24.0	ok		crafted										
12965		21.77	ok		dungeon										
18745		17.29	ok		dungeon										
61256		2.88	ok		kara10										
19385		12.45	ok		bwl										
20674		10.37	ok		rep										
18545		4.15	ok		world										
60667		4.15	ok		dungeon										
13389		3.46	ok		dungeon										
14577		3.46	ok		dungeon										
16687		3.46	ok		dungeon										
18386		3.46	ok		dungeon										
14632		3.11	ok		dungeon										
10807		3.11	ok		dungeon										
22303		2.6	ok		dungeon										
16694		2.6	ok		dungeon										
19899		2.42	ok		zg										
18872		2.42	ok		mc										
16699		2.42	ok		dungeon										
14137		2.42	ok		crafted										
11929		2.08	ok		dungeon										
51025		2.08	ok		rare										
11841		1.21	ok		dungeon										
#R
#S	Boots	1
16927		41.08	ok		bwl										
47291		29.09	ok		bwl										
61281		37.91	ok		kara10										
19131		33.73	ok		world										
16803		33.56	ok		mc										
19897		32.08	ok		zg										
47283		20.36	ok		mc										
65035		30.0	ok		dungeon										
18735		1.56	ok		dungeon										
81370		1.73	ok		rare										
80513		24.77	ok		rep										
80613		24.77	ok		rep										
19684		24.42	ok		rep										
11822		23.56	ok		dungeon										
83424		20.9	pvp		pvp	p									
60430		20.77	ok		dungeon										
18102		20.77	ok		dungeon										
20054		19.38	ok	A	pvp										
20159		19.38	ok	H	pvp										
22231		16.77	ok		dungeon										
19438		15.73	ok		bwl										
13101		14.9	ok		rare										
22076		14.42	ok		dungeon										
81261		32.77	ok		mc										
19056		13.0	ok		rep										
14631		12.73	ok		dungeon										
13391		9.59	ok		dungeon										
83266		29.56	ok		rare										
19391		2.94	ok		bwl										
60411		2.77	ok		dungeon										
50190		2.42	ok		dungeon										
16682		2.42	ok		dungeon										
15802		2.42	ok		crafted										
18697		2.42	ok		dungeon										
61297		2.25	ok		kara10										
13282		2.25	ok		dungeon										
19437		2.08	ok		bwl										
60728		2.08	ok		rep										
22247		2.08	ok		dungeon										
18507		2.08	ok		dungeon										
61056		1.9	ok		dungeon										
22311		1.9	ok		dungeon										
16691		1.73	ok		dungeon										
16704		1.56	ok		dungeon										
22245		1.56	ok		dungeon										
18295		1.04	ok		dungeon										
#R
#S	Rings	2
19403		36.73	ok		bwl										
19434		1.04	ok		bwl										
19147		33.0	ok		mc										
19397		19.46	ok		bwl										
60622		31.39	ok		dungeon										
61004		19.33	ok		rep										
22339		29.66	ok		dungeon										
61251		17.5	ok		kara10										
56031		30.37	ok		kara10										
61588		27.66	ok		rare										
22721		29.93	ok		zg										
18403		29.75	ok		ony										
19893		26.39	ok		zg										
20682		25.9	ok		rep										
83468		12.1	ok		dungeon										
81379		22.04	ok		rare										
56032		24.93	ok		mc										
17110		20.9	ok		mc										
56059		20.77	ok		crafted										
61032		19.38	ok		dungeon										
13001		19.21	ok		rare										
12543		19.21	ok		dungeon										
12545		19.21	ok		dungeon										
22433		21.37	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
55503		15.0	ok		world										
19905		15.91	ok		zg										
19138		15.98	ok		mc										
58222		15.39	ok		rep										
60367		13.87	pvp		pvp	p									
13392		12.52	ok		dungeon										
61294		12.0	ok		kara10										
60665		23.21	ok		dungeon										
60415		11.0	ok		dungeon										
18543		12.62	ok		world										
60005		9.0	pvp		pvp	p									
60389		11.75	ok		rare										
21179		11.75	ok		rep										
18103		10.37	ok		dungeon										
13345		2.94	ok		dungeon										
56066		2.77	ok		dungeon										
19140		2.08	ok		mc										
19863		2.08	ok		zg										
60459		2.08	ok		dungeon										
18395		2.08	ok		dungeon										
13283		2.08	ok		dungeon										
60505		1.9	ok		dungeon										
55360		1.9	ok		crafted										
19382		1.73	ok		bwl										
60725		1.73	ok		rep										
19920		1.73	ok		zg										
22681		1.73	ok		rep										
61262		1.73	ok		kara10										
18022		1.73	ok		dungeon										
17045		1.73	ok		dungeon										
13096		1.73	ok		rare										
18314		1.73	ok		dungeon										
60793		1.38	ok		dungeon										
22257		1.38	ok		dungeon										
18398		1.21	ok		rep										
22334		1.21	ok		dungeon										
18684		1.21	ok		dungeon										
61034		1.04	ok		dungeon										
22326		1.04	ok		dungeon										
60368		0.87	pvp		pvp	p									
33154		23.0	ok		ony										
#R
#S	Trinkets	2
19379		71.31	ok		bwl										
60464		29.12	ok		dungeon										
61450		39.66	ok		kara10										
61014		36.66	ok		dungeon										
60501		1.38	ok		dungeon										
60461		25.83	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
60551		34.39	ok		dungeon										
61564		29.04	ok		dungeon										
61299		0.92	ok		kara10										
81364		17.73	ok		rare										
13968		20.74	ok		dungeon										
61563		13.66	ok		dungeon										
11832		12.0	ok		dungeon										
55363		0.46	ok		crafted										
60559		0.46	ok		dungeon										
17064		2.77	ok		ony										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
#R
#S	2H Weapon	1
19356		109.76	ok		bwl										
19355		99.19	ok		bwl										
33152		95.21	ok		ony										
20069		75.47	ok	A	pvp										
20220		75.47	ok	H	pvp										
18842		69.25	ok		mc										
19884		56.04	ok		zg										
55365		50.81	ok		crafted										
17113		47.46	ok		world										
22335		45.39	ok		dungeon										
61031		44.73	ok		dungeon										
80541		40.56	ok		rep										
80641		40.56	ok		rep										
23124		41.1	ok		dungeon										
20654		35.56	ok		rep										
20258		34.77	ok		zg										
19566		33.73	pvp		pvp	p									
19570		33.73	pvp		pvp	p									
18534		35.79	ok		dungeon										
61264		30.0	ok		kara10										
60418		26.42	ok		dungeon										
60347		14.4	ok		dungeon										
13161		18.33	ok		dungeon										
19101		17.77	ok		rep										
19102		17.77	ok		rep										
55366		13.14	ok		crafted										
13249		5.19	ok		dungeon										
60383		4.67	ok		rare										
13000		4.32	ok		rare										
61454		3.98	ok		kara10										
33148		3.46	ok		rep										
60333		3.46	ok		dungeon										
19909		3.29	ok		zg										
33075		3.11	ok		bwl										
83471		3.11	ok		dungeon										
18311		3.11	ok		dungeon										
12532		2.94	ok		dungeon										
55060		2.77	ok		rep										
81375		2.77	ok		rare										
61567		2.6	ok		dungeon										
22394		2.6	ok		dungeon										
80542		2.08	ok		rep										
80642		2.08	ok		rep										
15854		2.08	ok		dungeon										
60546		1.9	ok		dungeon										
#R
#S	1H Weapon	1
19347		66.94	ok		bwl										
61006		51.69	ok		rep										
17103		52.45	ok		mc										
17070		52.1	ok		world										
20070		50.37	ok	A	pvp										
20214		50.37	ok	H	pvp										
18878		25.4	ok		mc										
19864		35.6	ok		zg										
20698		33.04	ok		rare										
19903		25.38	ok		zg										
17015		0.92	ok		dungeon										
22383		21.04	ok		crafted										
22688		20.38	ok		rep										
20720		19.0	ok		rare										
18372		0.0	ok		dungeon										
19964		16.0	ok		zg										
13964		15.38	ok		dungeon										
18396		13.38	ok		dungeon										
51046		0.0	ok		dungeon										
80529		13.21	ok		rep										
80629		13.21	ok		rep										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
13360		9.73	ok		dungeon										
22332		10.37	ok		dungeon										
81360		10.37	ok		rare										
11922		6.0	ok		dungeon										
61566		1.04	ok		dungeon										
58225		1.04	ok		rep										
18491		1.04	ok		dungeon										
22266		17.86	ok		dungeon										
#R
#S	Off-hand	1
19366		36.08	ok		bwl										
19309		0.0	ok		rep										
19315		33.0	ok		rep										
19891		33.56	ok		zg										
19142		30.38	ok		mc										
22329		33.03	ok		dungeon										
58213		28.7	ok		mc										
61268		29.75	ok		kara10										
55361		21.9	ok		crafted										
22253		19.21	ok		dungeon										
80539		16.73	ok		rep										
80639		16.73	ok		rep										
60417		16.38	ok		dungeon										
60803		0.87	ok		dungeon										
60387		13.66	ok		rare										
23156		11.25	ok		dungeon										
19922		10.37	ok		zg										
18695		2.94	ok		dungeon										
13261		2.77	ok		dungeon										
17067		2.6	ok		ony										
13353		2.6	ok		dungeon										
80540		2.08	ok		rep										
80640		2.08	ok		rep										
83453		2.08	ok		dungeon										
15805		1.9	ok		dungeon										
83261		1.73	ok		rare										
21185		1.73	ok		rep										
19310		1.56	ok		rep										
55038		1.56	ok		rep										
13385		1.38	ok		dungeon										
81125		17.38	ok		dungeon										
18536		1.21	ok		dungeon										
55362		1.04	ok		rep										
22319		0.87	ok		dungeon										
11928		0.87	ok		dungeon										
4696		0.87	ok		rare										
#R
#S	Ranged	1
19367		8.54	ok		bwl										
19861		18.0	ok		zg										
13396		0.0	ok		dungeon										
61020		0.0	ok		dungeon										
17077		2.19	ok		mc										
60427		0.0	ok		dungeon										
58253		0.46	ok		rep										
13938		11.69	ok		dungeon										
80544		11.69	ok		rep										
80644		11.69	ok		rep										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
20672		6.56	ok		rep										
55134		2.42	ok		dungeon										
18761		1.9	ok		dungeon										
19927		1.9	ok		zg										
83467		1.73	ok		dungeon										
19130		1.21	ok		world										
19435		1.21	ok		bwl										
22254		1.04	ok		dungeon										
58205		1.04	ok		mc										
61019		0.87	ok		dungeon										
60805		0.69	ok		dungeon										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
18483		0.0	ok		dungeon										
19967		0.0	ok		zg										
33076		0.0	ok		bwl										
80545		0.0	ok		rep										
80645		0.0	ok		rep										
84602		0.0	ok		rep										
#R
]], ench = [[
#G	Head
	+1% Haste	0.46	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Fire Spell Damage	6.0	ok			Fire:6
#G	Shoulders
	+2% Haste	0.92	ok			Haste:2
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Health +35		ok			
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +7		ok			Stamina:7
#G	Gloves
	Attack Speed +1%	0.46	ok			Haste:1
	Binds when picked up		ok			
	Minor Mount Speed Increase		ok			
#G	Legs
	+1% Haste	0.46	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c5", name = "Destruction", host = "bal", set = "Fire", base = "c3", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Fire"] = 1, ["SpellHit"] = 13.656, ["Haste"] = 0.461, ["SpellCrit"] = 10.369, ["Intellect"] = 0.173 }, wsrc = "Clown's Warlock OctoWoW sheet, Fire sim", sheet = [[
#S	Head	1
19375		59.89	ok		bwl										
61187		28.52	ok		kara10										
56060		37.83	ok		mc										
47284		37.96	ok		bwl										
47276		36.1	ok		mc										
22267		44.77	ok		dungeon										
16929		46.14	ok		ony										
19886		42.73	ok		zg										
16808		43.29	ok		mc										
22074		42.94	ok		dungeon										
56064		41.81	ok		dungeon										
60724		42.87	ok		rep										
83428		38.87	pvp		pvp	p									
19999		37.68	ok		rep										
12752		39.24	ok		dungeon										
61252		37.33	ok		kara10										
18727		31.38	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
60419		30.42	ok		dungeon										
55518		22.42	ok		crafted										
22225		20.6	ok		dungeon										
22757		18.0	ok		rep										
13390		18.33	ok		dungeon										
60540		17.12	ok		dungeon										
18526		13.48	ok		dungeon										
80850		39.48	ok		rep										
60408		12.96	ok		dungeon										
82950		12.96	ok		dungeon										
16686		5.19	ok		dungeon										
12604		4.84	ok		dungeon										
11839		4.67	ok		dungeon										
16693		4.15	ok		dungeon										
14140		3.98	ok		crafted										
16698		3.98	ok		dungeon										
13986		3.46	ok		dungeon										
58226		3.11	ok		rep										
22720		2.6	ok		zg										
83451		2.6	ok		dungeon										
22302		2.6	ok		dungeon										
19132		2.42	ok		world										
3075		44.73	ok		rare										
#R
#S	Neck	1
18814		35.21	ok		mc										
17109		18.19	ok		mc										
19876		16.37	ok		zg										
56072		0.92	ok		crafted										
22403		24.04	ok		dungeon										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.9	ok		rep										
55496		21.73	ok		world										
18691		1.21	ok		dungeon										
60996		10.83	ok		dungeon										
61703		17.38	ok		dungeon										
12103		15.21	ok		dungeon										
1443		14.11	ok		rare										
61043		0.0	ok		dungeon										
18728		0.0	ok		dungeon										
60735		12.21	ok		dungeon										
60997		0.46	ok		dungeon										
81374		10.25	ok		rare										
58221		12.79	ok		rep										
60412		12.45	ok		dungeon										
61012		9.38	ok		rep										
18317		11.58	ok		dungeon										
19371		3.11	ok		bwl										
14558		2.42	ok		rare										
13141		2.42	ok		dungeon										
60463		2.08	ok		dungeon										
19885		1.9	ok		zg										
61015		1.73	ok		dungeon										
61029		1.73	ok		dungeon										
18397		1.73	ok		dungeon										
19096		1.73	ok	H	rep										
19098		1.73	ok	A	rep										
22327		1.56	ok		dungeon										
51045		1.56	ok		dungeon										
60497		1.38	ok		dungeon										
83274		1.38	ok		rare										
20685		1.04	ok		rep										
18289		1.04	ok		dungeon										
13960		0.87	ok		dungeon										
18678		0.87	ok		rep										
33143		0.87	ok		rep										
#R
#S	Shoulders	1
84601		26.46	ok		rep										
47285		26.92	ok		bwl										
19370		36.94	ok		bwl										
16932		35.79	ok		bwl										
16807		31.73	ok		mc										
47277		20.09	ok		mc										
83464		3.11	ok		dungeon										
20061		22.94	ok	A	pvp										
20176		22.94	ok	H	pvp										
18681		22.77	ok		dungeon										
22073		21.77	ok		dungeon										
83427		20.42	pvp		pvp	p									
61027		19.38	ok		dungeon										
16980		18.0	ok		rep										
83448		17.12	ok		dungeon										
19059		15.0	ok		rep										
19849		15.29	ok		zg										
22412		15.11	ok		dungeon										
14538		1.56	ok		dungeon										
55519		14.0	ok		crafted										
13013		14.46	ok		rare										
20686		13.66	ok		rep										
13185		10.94	ok		dungeon										
18720		13.14	ok		dungeon										
22758		7.0	ok		rep										
13374		3.81	ok		dungeon										
16689		3.81	ok		dungeon										
16695		3.63	ok		dungeon										
19050		2.94	ok		rep										
14139		2.94	ok		crafted										
16701		2.6	ok		dungeon										
11782		2.08	ok		dungeon										
14633		1.9	ok		dungeon										
22305		1.9	ok		dungeon										
22405		1.9	ok		dungeon										
51047		1.38	ok		dungeon										
#R
#S	Cloak	1
19857		38.39	ok		zg										
19378		36.42	ok		bwl										
18811		20.02	ok		mc										
61753		27.73	ok		dungeon										
55056		24.66	ok		rep										
22711		24.04	ok		zg										
58208		26.37	ok		mc										
60409		0.0	ok		dungeon										
17078		22.94	ok		ony										
18509		24.03	ok		dungeon										
58224		23.37	ok		rep										
20697		20.69	ok		rare										
51048		19.69	ok		dungeon										
50430		17.73	ok		dungeon										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
22330		15.56	ok		dungeon										
61544		14.87	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
80506		13.56	ok		rep										
80606		13.56	ok		rep										
20691		1.67	ok		rep										
83456		12.1	ok		dungeon										
18496		12.1	ok		dungeon										
20218		11.75	ok		dungeon										
60549		10.37	ok		dungeon										
13376		2.77	ok		dungeon										
19430		2.25	ok		bwl										
18208		2.25	ok		world										
12968		2.08	ok		dungeon										
33129		1.9	ok		rep										
60500		1.9	ok		dungeon										
18389		1.9	ok		dungeon										
18510		1.73	ok		dungeon										
81373		1.38	ok		rare										
18743		1.21	ok		dungeon										
19870		1.04	ok		zg										
81122		1.04	ok		dungeon										
17061		0.87	ok		dungeon										
#R
#S	Chest	1
47286		45.44	ok		bwl										
65003		53.66	ok		world										
61284		51.42	ok		kara10										
83426		50.93	pvp		pvp	p									
14153		46.0	ok		crafted										
16931		48.14	ok		bwl										
19682		42.91	ok		rep										
14136		2.08	ok		crafted										
47278		41.98	ok		mc										
20033		40.66	ok		zg										
19145		46.33	ok		mc										
16809		41.12	ok		mc										
80512		37.42	ok		rep										
80612		37.42	ok		rep										
21183		39.17	ok		rep										
22075		38.48	ok		dungeon										
19156		32.0	ok		rep										
55520		32.6	ok		crafted										
60542		33.27	ok		dungeon										
18385		29.25	ok		dungeon										
19399		27.81	ok		bwl										
20032		25.98	ok		zg										
60425		27.83	ok		dungeon										
13314		23.46	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
11924		20.08	ok		dungeon										
13388		18.46	ok		dungeon										
22756		12.0	ok		rep										
14626		10.08	ok		dungeon										
16688		5.36	ok		dungeon										
58237		4.32	ok		mc										
16690		4.15	ok		dungeon										
16700		3.63	ok		dungeon										
55052		3.46	ok		rep										
14138		3.46	ok		crafted										
18486		3.11	ok		dungeon										
12462		2.94	ok		dungeon										
22301		2.6	ok		dungeon										
18532		2.25	ok		dungeon										
61002		2.08	ok		rep										
60794		2.08	ok		dungeon										
10806		1.9	ok		dungeon										
61250		1.73	ok		kara10										
13346		0.87	ok		dungeon										
#R
#S	Wrists	1
19374		40.39	ok		bwl										
21186		34.66	ok		rep										
61362		2.13	ok		crafted										
19595		23.56	pvp		pvp	p									
19596		21.04	pvp		pvp	p									
47287		20.77	ok		bwl										
18263		18.0	ok		mc										
47279		18.6	ok		mc										
16934		18.25	ok		bwl										
16804		18.08	ok		mc										
19848		17.38	ok		zg										
56096		17.04	ok		dungeon										
22071		15.08	ok		dungeon										
83425		13.73	pvp		pvp	p									
18497		13.73	ok		dungeon										
55036		13.38	ok		rep										
61282		12.73	ok		kara10										
22655		12.0	ok		crafted										
19135		12.62	ok		world										
13107		2.94	ok		rare										
16683		2.6	ok		dungeon										
11962		2.6	ok		dungeon										
12626		2.42	ok		dungeon										
22667		1.9	ok		rep										
14629		1.9	ok		dungeon										
60548		1.9	ok		dungeon										
33124		1.73	ok		rep										
16697		1.73	ok		dungeon										
16703		1.73	ok		dungeon										
23129		1.56	ok		dungeon										
61245		1.38	ok		kara10										
22313		1.38	ok		dungeon										
13958		1.21	ok		dungeon										
#R
#S	Gloves	1
19407		2.77	ok		bwl										
47288		30.4	ok		bwl										
16928		36.25	ok		bwl										
61186		12.34	ok		kara10										
19929		34.39	ok		zg										
47280		23.23	ok		mc										
18407		0.0	ok		dungeon										
60907		30.0	ok		rep										
22077		30.42	ok		dungeon										
18808		53.6	ok		mc										
14146		34.47	ok		crafted										
13253		27.04	ok		dungeon										
33127		26.66	ok		rep										
61363		26.21	ok		crafted										
61283		28.27	ok		kara10										
16805		26.96	ok		mc										
80515		22.73	ok		rep										
80615		22.73	ok		rep										
23128		2.42	ok		dungeon										
83421		18.56	pvp		pvp	p									
22256		17.9	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
18387		12.96	ok		dungeon										
18369		12.1	ok		dungeon										
19369		3.46	ok		bwl										
18409		3.11	ok		dungeon										
18730		2.6	ok		dungeon										
16684		2.42	ok		dungeon										
12554		2.25	ok		dungeon										
61298		2.08	ok		kara10										
18693		2.08	ok		dungeon										
22304		1.9	ok		dungeon										
60424		24.73	ok		dungeon										
16692		1.73	ok		dungeon										
18408		34.56	ok		dungeon										
16705		1.56	ok		dungeon										
13181		1.56	ok		dungeon										
#R
#S	Waist	1
47289		44.42	ok		bwl										
19388		41.77	ok		bwl										
16933		40.45	ok		bwl										
19400		37.08	ok		bwl										
19136		38.14	ok		mc										
47281		23.06	ok		mc										
18809		0.0	ok		mc										
61288		33.39	ok		kara10										
22716		30.21	ok		zg										
16806		32.96	ok		mc										
20047		29.41	ok	A	pvp										
20163		29.41	ok	H	pvp										
60626		24.56	ok		dungeon										
18405		26.69	ok		dungeon										
22070		25.14	ok		dungeon										
80514		20.77	ok		rep										
80614		20.77	ok		rep										
19090		19.73	ok	H	rep										
19094		19.73	ok	A	rep										
81017		0.0	ok		dungeon										
13956		16.94	ok		dungeon										
83420		15.9	pvp		pvp	p									
18740		13.08	ok		dungeon										
12589		12.11	ok		dungeon										
61568		13.14	ok		dungeon										
16685		3.63	ok		dungeon										
16696		3.46	ok		dungeon										
60386		3.29	ok		rare										
20217		2.94	ok		zg										
13403		2.94	ok		dungeon										
16702		2.94	ok		dungeon										
19047		2.94	ok		rep										
58218		2.94	ok		rep										
23126		2.42	ok		dungeon										
22306		1.9	ok		dungeon										
11807		15.73	ok		dungeon										
61254		1.56	ok		kara10										
60909		1.56	ok		rep										
18327		1.56	ok		dungeon										
#R
#S	Legs	1
19133		0.0	ok		world										
47290		37.79	ok		bwl										
61285		48.21	ok		kara10										
22747		47.79	pvp	H	pvp	p									
22752		47.79	pvp	A	pvp	p									
19165		43.0	ok		rep										
16930		42.77	ok		mc										
19683		42.25	ok		rep										
22072		41.12	ok		dungeon										
47282		27.92	ok		mc										
22342		2.77	ok		dungeon										
61033		2.42	ok		dungeon										
13170		35.38	ok		dungeon										
16810		35.29	ok		mc										
61361		37.21	ok		crafted										
80516		32.11	ok		rep										
80616		32.11	ok		rep										
19895		31.46	ok		zg										
83423		25.25	pvp		pvp	p									
55521		24.0	ok		crafted										
12965		21.77	ok		dungeon										
18745		17.29	ok		dungeon										
61256		2.88	ok		kara10										
19385		12.45	ok		bwl										
20674		10.37	ok		rep										
18545		4.15	ok		world										
60667		4.15	ok		dungeon										
13389		3.46	ok		dungeon										
14577		3.46	ok		dungeon										
16687		3.46	ok		dungeon										
18386		3.46	ok		dungeon										
14632		3.11	ok		dungeon										
10807		3.11	ok		dungeon										
22303		2.6	ok		dungeon										
16694		2.6	ok		dungeon										
19899		2.42	ok		zg										
18872		2.42	ok		mc										
16699		2.42	ok		dungeon										
14137		2.42	ok		crafted										
11929		2.08	ok		dungeon										
51025		2.08	ok		rare										
11841		1.21	ok		dungeon										
#R
#S	Boots	1
16927		41.08	ok		bwl										
47291		29.09	ok		bwl										
61281		37.91	ok		kara10										
19131		33.73	ok		world										
16803		33.56	ok		mc										
19897		32.08	ok		zg										
47283		20.36	ok		mc										
65035		30.0	ok		dungeon										
18735		1.56	ok		dungeon										
81370		1.73	ok		rare										
80513		24.77	ok		rep										
80613		24.77	ok		rep										
19684		24.42	ok		rep										
11822		23.56	ok		dungeon										
83424		20.9	pvp		pvp	p									
60430		20.77	ok		dungeon										
18102		20.77	ok		dungeon										
20054		19.38	ok	A	pvp										
20159		19.38	ok	H	pvp										
22231		16.77	ok		dungeon										
19438		15.73	ok		bwl										
13101		14.9	ok		rare										
22076		14.42	ok		dungeon										
81261		32.77	ok		mc										
19056		13.0	ok		rep										
14631		12.73	ok		dungeon										
13391		9.59	ok		dungeon										
83266		29.56	ok		rare										
19391		2.94	ok		bwl										
60411		2.77	ok		dungeon										
50190		2.42	ok		dungeon										
16682		2.42	ok		dungeon										
15802		2.42	ok		crafted										
18697		2.42	ok		dungeon										
61297		2.25	ok		kara10										
13282		2.25	ok		dungeon										
19437		2.08	ok		bwl										
60728		2.08	ok		rep										
22247		2.08	ok		dungeon										
18507		2.08	ok		dungeon										
61056		1.9	ok		dungeon										
22311		1.9	ok		dungeon										
16691		1.73	ok		dungeon										
16704		1.56	ok		dungeon										
22245		1.56	ok		dungeon										
18295		1.04	ok		dungeon										
#R
#S	Rings	2
19403		36.73	ok		bwl										
19434		1.04	ok		bwl										
19147		33.0	ok		mc										
19397		19.46	ok		bwl										
60622		31.39	ok		dungeon										
61004		19.33	ok		rep										
22339		29.66	ok		dungeon										
61251		17.5	ok		kara10										
56031		30.37	ok		kara10										
61588		27.66	ok		rare										
22721		29.93	ok		zg										
18403		29.75	ok		ony										
19893		26.39	ok		zg										
20682		25.9	ok		rep										
83468		12.1	ok		dungeon										
81379		22.04	ok		rare										
56032		24.93	ok		mc										
17110		20.9	ok		mc										
56059		20.77	ok		crafted										
61032		19.38	ok		dungeon										
13001		19.21	ok		rare										
12543		19.21	ok		dungeon										
12545		19.21	ok		dungeon										
22433		21.37	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
55503		15.0	ok		world										
19905		15.91	ok		zg										
19138		15.98	ok		mc										
58222		15.39	ok		rep										
60367		13.87	pvp		pvp	p									
13392		12.52	ok		dungeon										
61294		12.0	ok		kara10										
60665		23.21	ok		dungeon										
60415		11.0	ok		dungeon										
18543		12.62	ok		world										
60005		9.0	pvp		pvp	p									
60389		11.75	ok		rare										
21179		11.75	ok		rep										
18103		10.37	ok		dungeon										
13345		2.94	ok		dungeon										
56066		2.77	ok		dungeon										
19140		2.08	ok		mc										
19863		2.08	ok		zg										
60459		2.08	ok		dungeon										
18395		2.08	ok		dungeon										
13283		2.08	ok		dungeon										
60505		1.9	ok		dungeon										
55360		1.9	ok		crafted										
19382		1.73	ok		bwl										
60725		1.73	ok		rep										
19920		1.73	ok		zg										
22681		1.73	ok		rep										
61262		1.73	ok		kara10										
18022		1.73	ok		dungeon										
17045		1.73	ok		dungeon										
13096		1.73	ok		rare										
18314		1.73	ok		dungeon										
60793		1.38	ok		dungeon										
22257		1.38	ok		dungeon										
18398		1.21	ok		rep										
22334		1.21	ok		dungeon										
18684		1.21	ok		dungeon										
61034		1.04	ok		dungeon										
22326		1.04	ok		dungeon										
60368		0.87	pvp		pvp	p									
33154		23.0	ok		ony										
#R
#S	Trinkets	2
19379		71.31	ok		bwl										
60464		29.12	ok		dungeon										
61450		39.66	ok		kara10										
61014		36.66	ok		dungeon										
60501		1.38	ok		dungeon										
60461		25.83	ok		dungeon										
83563		32.0	ok		rep										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
60551		34.39	ok		dungeon										
61564		29.04	ok		dungeon										
61299		0.92	ok		kara10										
81364		17.73	ok		rare										
13968		20.74	ok		dungeon										
61563		13.66	ok		dungeon										
11832		12.0	ok		dungeon										
55363		0.46	ok		crafted										
60559		0.46	ok		dungeon										
17064		2.77	ok		ony										
33081		0.0	ok		bwl										
19950		0.0	ok		zg										
#R
#S	2H Weapon	1
19356		109.76	ok		bwl										
19355		99.19	ok		bwl										
33152		95.21	ok		ony										
20069		75.47	ok	A	pvp										
20220		75.47	ok	H	pvp										
18842		69.25	ok		mc										
19884		56.04	ok		zg										
55365		50.81	ok		crafted										
17113		47.46	ok		world										
22335		45.39	ok		dungeon										
61031		44.73	ok		dungeon										
80541		40.56	ok		rep										
80641		40.56	ok		rep										
23124		41.1	ok		dungeon										
20654		35.56	ok		rep										
20258		34.77	ok		zg										
19566		33.73	pvp		pvp	p									
19570		33.73	pvp		pvp	p									
18534		35.79	ok		dungeon										
61264		30.0	ok		kara10										
60418		26.42	ok		dungeon										
60347		14.4	ok		dungeon										
13161		18.33	ok		dungeon										
19101		17.77	ok		rep										
19102		17.77	ok		rep										
55366		13.14	ok		crafted										
13249		5.19	ok		dungeon										
60383		4.67	ok		rare										
13000		4.32	ok		rare										
61454		3.98	ok		kara10										
33148		3.46	ok		rep										
60333		3.46	ok		dungeon										
19909		3.29	ok		zg										
33075		3.11	ok		bwl										
83471		3.11	ok		dungeon										
18311		3.11	ok		dungeon										
12532		2.94	ok		dungeon										
55060		2.77	ok		rep										
81375		2.77	ok		rare										
61567		2.6	ok		dungeon										
22394		2.6	ok		dungeon										
80542		2.08	ok		rep										
80642		2.08	ok		rep										
15854		2.08	ok		dungeon										
60546		1.9	ok		dungeon										
#R
#S	1H Weapon	1
19347		66.94	ok		bwl										
61006		51.69	ok		rep										
17103		52.45	ok		mc										
17070		52.1	ok		world										
20070		50.37	ok	A	pvp										
20214		50.37	ok	H	pvp										
18878		25.4	ok		mc										
19864		35.6	ok		zg										
20698		33.04	ok		rare										
19903		25.38	ok		zg										
17015		0.92	ok		dungeon										
22383		21.04	ok		crafted										
22688		20.38	ok		rep										
20720		19.0	ok		rare										
18372		0.0	ok		dungeon										
19964		16.0	ok		zg										
13964		15.38	ok		dungeon										
18396		13.38	ok		dungeon										
51046		0.0	ok		dungeon										
80529		13.21	ok		rep										
80629		13.21	ok		rep										
83259		12.0	ok		rare										
81018		11.0	ok		dungeon										
13360		9.73	ok		dungeon										
22332		10.37	ok		dungeon										
81360		10.37	ok		rare										
11922		6.0	ok		dungeon										
61566		1.04	ok		dungeon										
58225		1.04	ok		rep										
18491		1.04	ok		dungeon										
22266		17.86	ok		dungeon										
#R
#S	Off-hand	1
19366		36.08	ok		bwl										
19309		0.0	ok		rep										
19315		33.0	ok		rep										
19891		33.56	ok		zg										
19142		30.38	ok		mc										
22329		33.03	ok		dungeon										
58213		28.7	ok		mc										
61268		29.75	ok		kara10										
55361		21.9	ok		crafted										
22253		19.21	ok		dungeon										
80539		16.73	ok		rep										
80639		16.73	ok		rep										
60417		16.38	ok		dungeon										
60803		0.87	ok		dungeon										
60387		13.66	ok		rare										
23156		11.25	ok		dungeon										
19922		10.37	ok		zg										
18695		2.94	ok		dungeon										
13261		2.77	ok		dungeon										
17067		2.6	ok		ony										
13353		2.6	ok		dungeon										
80540		2.08	ok		rep										
80640		2.08	ok		rep										
83453		2.08	ok		dungeon										
15805		1.9	ok		dungeon										
83261		1.73	ok		rare										
21185		1.73	ok		rep										
19310		1.56	ok		rep										
55038		1.56	ok		rep										
13385		1.38	ok		dungeon										
81125		17.38	ok		dungeon										
18536		1.21	ok		dungeon										
55362		1.04	ok		rep										
22319		0.87	ok		dungeon										
11928		0.87	ok		dungeon										
4696		0.87	ok		rare										
#R
#S	Ranged	1
19367		8.54	ok		bwl										
19861		18.0	ok		zg										
13396		0.0	ok		dungeon										
61020		0.0	ok		dungeon										
17077		2.19	ok		mc										
60427		0.0	ok		dungeon										
58253		0.46	ok		rep										
13938		11.69	ok		dungeon										
80544		11.69	ok		rep										
80644		11.69	ok		rep										
22408		11.0	ok		dungeon										
61286		11.0	ok		kara10										
20672		6.56	ok		rep										
55134		2.42	ok		dungeon										
18761		1.9	ok		dungeon										
19927		1.9	ok		zg										
83467		1.73	ok		dungeon										
19130		1.21	ok		world										
19435		1.21	ok		bwl										
22254		1.04	ok		dungeon										
58205		1.04	ok		mc										
61019		0.87	ok		dungeon										
60805		0.69	ok		dungeon										
10836		0.0	ok		dungeon										
12605		0.0	ok		dungeon										
13004		0.0	ok		rare										
13534		0.0	ok		dungeon										
18338		0.0	ok		dungeon										
18483		0.0	ok		dungeon										
19967		0.0	ok		zg										
33076		0.0	ok		bwl										
80545		0.0	ok		rep										
80645		0.0	ok		rep										
84602		0.0	ok		rep										
#R
]], ench = [[
#G	Head
	+1% Haste	0.46	ok			Haste:1
#G	Neck/Ring
	Spell Damage +5	5.0	ok			SpellPower:5
	+6 Fire Spell Damage	6.0	ok			Fire:6
#G	Shoulders
	+2% Haste	0.92	ok			Haste:2
#G	Chest
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Health +35		ok			
#G	Wrists
	Spell Damage +12	12.0	ok			SpellPower:12
	Stamina +7		ok			Stamina:7
#G	Gloves
	Attack Speed +1%	0.46	ok			Haste:1
	Binds when picked up		ok			
	Minor Mount Speed Increase		ok			
#G	Legs
	+1% Haste	0.46	ok			Haste:1
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
}, sets = [[
#X	c_bloody_gladiator_s_regalia	Bloody Gladiator's Regalia	PvP		2,4,6,8	8	T	pvp
#I	83428		Head	
#I	83427		Shoulder	
#I	83426		Chest	
#I	83425		Wrist	
#I	83420		Waist	
#I	83424		Feet	
#I	83423		Legs	
#I	83421		Hands	
#X	c_deathmist_raiment	Deathmist Raiment	Dungeon		2,4,6,8	8	T	dungeon
#I	22070		Waist	
#I	22071		Wrist	
#I	22073		Shoulder	
#I	22074		Head	
#I	22076		Feet	
#I	22077		Hands	
#X	c_demoniac_s_threads	Demoniac's Threads	ZG		2,3,5	5	T	zg
#I	19957		Trinket	
#I	19848		Wrist	
#I	19849		Shoulder	
#I	20033		Chest	
#X	c_doomcaller_s_raiment	Doomcaller's Raiment	AQ40		3,5	5		aq40
#I	21337		Head	
#I	21338		Feet	
#I	21335		Shoulder	
#I	21336		Legs	
#X	c_dreadmist_raiment	Dreadmist Raiment	Dungeon		2,4,6,8	8	T	dungeon
#I	16705		Hands	
#X	c_dreamthread_regalia	Dreamthread Regalia	Crafted		2,4	4	T	crafted
#I	61360		Shoulder	
#I	61361		Legs	
#I	61362		Wrist	
#I	61363		Hands	
#X	c_felheart_attire	Felheart Attire	T1		3,5,8	8	T	mc
#I	47277		Shoulder	
#I	47278		Chest	
#I	47279		Wrist	
#I	47280		Hands	
#I	47281		Waist	
#I	47282		Legs	
#I	47283		Feet	
#X	c_felheart_raiment	Felheart Raiment	T1		3,5,8	8	T	mc
#I	16806		Waist	
#I	16804		Wrist	
#I	16805		Hands	
#I	16810		Legs	
#I	16809		Chest	
#I	16807		Shoulder	
#I	16808		Head	
#X	c_flarecore_regalia	Flarecore Regalia	Crafted		2,4,6	6	T	crafted
#I	16979		Hands	
#I	19165		Legs	
#I	16980		Shoulder	
#I	19156		Chest	
#I	18263		Wrist	
#I	65035		Feet	
#X	c_implements_of_unspoken_names	Implements of Unspoken Names	AQ20		2,3	3		aq20
#I	21417		Finger	
#I	21418		Back	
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
#X	c_nemesis_attire	Nemesis Attire	T2		3,5,8	8	T	bwl
#I	47286		Chest	
#I	47287		Wrist	
#I	47288		Hands	
#I	47289		Waist	
#I	47290		Legs	
#I	47291		Feet	
#X	c_nemesis_raiment	Nemesis Raiment	T2		3,5,8	8	T	bwl
#I	16933		Waist	
#I	16934		Wrist	
#I	16930		Legs	
#I	16931		Chest	
#I	16929		Head	
#I	16932		Shoulder	
#X	c_plagueheart_raiment	Plagueheart Raiment	T3		2,4,6,8	9		naxx
#I	22510		Waist	
#I	22511		Wrist	
#I	22506		Head	
#I	22509		Hands	
#I	22505		Legs	
#I	22508		Feet	
#I	22507		Shoulder	
#I	23063		Finger	
#X	c_prayer_of_the_primal	Prayer of the Primal	ZG		2	2	T	zg
#I	19920		Finger	
#X	c_regalia_of_undead_cleansing	Regalia of Undead Cleansing	Not out		3	3		soon
#I	23091		Wrist	
#X	c_the_defiler_s_intent	The Defiler's Intent	PvP		2,3	3	T	pvp
#I	20176		Shoulder	
#I	20159		Feet	
#I	20163		Waist	
#X	c_the_highlander_s_intent	The Highlander's Intent	PvP		2,3	3	T	pvp
#I	20054		Feet	
#I	20061		Shoulder	
#X	c_vestments_of_the_devout	Vestments of the Devout	Dungeon		2,4,6,8	8	T	dungeon
#I	16696		Waist	
#I	16697		Wrist	
#I	16695		Shoulder	
#I	16694		Legs	
#X	c_zanzil_s_concentration	Zanzil's Concentration	ZG		2	2	T	zg
#I	19905		Finger	
]], src = [[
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
12930	UBRS	Upper Blackrock Spire
12965	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
13004	Rare spawn	World drop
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
14153	Crafted	Crafted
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
16803	MC	Molten Core
16804	MC	Molten Core
16805	MC	Molten Core
16806	MC	Molten Core
16807	MC	Molten Core
16808	MC	Molten Core
16809	MC	Molten Core
16810	MC	Molten Core
16927	BWL	Blackwing Lair
16928	BWL	Blackwing Lair
16929	Ony	Onyxia's Lair
16930	MC	Molten Core
16931	BWL	Blackwing Lair
16932	BWL	Blackwing Lair
16933	BWL	Blackwing Lair
16934	BWL	Blackwing Lair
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
18372	Dire Maul (West)	Dire Maul (West)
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
18407	Crafted	Crafted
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
18728	Stratholme	Stratholme
18730	Stratholme	Stratholme
18735	Stratholme	Stratholme
18740	Stratholme	Stratholme
18743	Stratholme	Stratholme
18745	Stratholme	Stratholme
18761	Scholomance	Scholomance
18808	MC	Molten Core
18809	MC	Molten Core
18811	MC	Molten Core
18814	MC	Molten Core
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
19130	Azuregos	World boss
19131	Azuregos	World boss
19132	Azuregos	World boss
19133	Lord Kazzak	World boss
19135	Lord Kazzak	World boss
19136	MC	Molten Core
19138	MC	Molten Core
19140	MC	Molten Core
19142	MC	Molten Core
19145	MC	Molten Core
19147	MC	Molten Core
19156	Crafted	Crafted
19165	Crafted	Crafted
19309	Stormpike Guard	Reputation
19310	Stormpike Guard	Reputation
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
19682	Crafted	Crafted
19683	Crafted	Crafted
19684	Crafted	Crafted
19848	ZG	Zul'Gurub
19849	ZG	Zul'Gurub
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
19950	ZG	Quest
19964	ZG	Zul'Gurub
19967	ZG	Zul'Gurub
19999	Crafted	Crafted
20032	ZG	Zul'Gurub
20033	ZG	Zul'Gurub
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
22070	Quest	Quest upgrade
22071	Quest	Quest upgrade
22072	Quest	Quest upgrade
22073	Quest	Quest upgrade
22074	Quest	Quest upgrade
22075	Quest	Quest upgrade
22076	Quest	Quest upgrade
22077	Quest	Quest upgrade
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
33081	BWL	Blackwing Lair
33124	Earthen Ring	Reputation
33127	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33143	Draenei Exiles	Reputation
33148	Draenei Exiles	Reputation
33152	Ony	Onyxia's Lair
33154	Ony	Onyxia's Lair
47276	MC	Molten Core
47277	MC	Molten Core
47278	MC	Molten Core
47279	MC	Molten Core
47280	MC	Molten Core
47281	MC	Molten Core
47282	MC	Molten Core
47283	MC	Molten Core
47284	BWL	Blackwing Lair
47285	BWL	Blackwing Lair
47286	BWL	Blackwing Lair
47287	BWL	Blackwing Lair
47288	BWL	Blackwing Lair
47289	BWL	Blackwing Lair
47290	BWL	Blackwing Lair
47291	BWL	Blackwing Lair
50190	Karazhan Crypt	Karazhan Crypt
50430	The Black Morass	The Black Morass
51025	Rare spawn	Rare spawn
51045	Hateforge Quarry	Hateforge Quarry
51046	Hateforge Quarry	Hateforge Quarry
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
58253	Shen'dralar	Reputation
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
60409	Stormwind Vault	Stormwind Vault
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
61027	The Black Morass	The Black Morass
61029	The Black Morass	The Black Morass
61031	The Black Morass	The Black Morass
61032	The Black Morass	The Black Morass
61033	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61043	The Black Morass	The Black Morass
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
80850	Elemental Invasion	Event
81017	Stratholme	Stratholme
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
OG_CONS.WARLOCK = { specs = { c1 = "c1", c2 = "c2", c3 = "c3", c4 = "c4", c5 = "c5" }, lists = {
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
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c1 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c1 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c1 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c1 = "o" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c1 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c1 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c1 = "n" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c1 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c1 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c1 = "b" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c1 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c1 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c1 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = { c1 = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c1 = "a" }, fx = { SpellDmg = 22 } },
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
        } },
      },
      c2 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c2 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c2 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c2 = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c2 = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c2 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c2 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c2 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c2 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c2 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c2 = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c2 = "o" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c2 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c2 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c2 = "n" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c2 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c2 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c2 = "b" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c2 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c2 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c2 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = { c2 = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c2 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c2"] = "n" }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c2 = "o", ["@c2"] = "n" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c2 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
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
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c3 = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c3 = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c3 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c3 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c3 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c3 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c3 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c3 = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c3 = "o" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c3 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c3 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c3 = "a" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c3 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c3 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c3 = "b" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c3 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c3 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c3 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = { c3 = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c3 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c3"] = "n" }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c3 = "o", ["@c3"] = "n" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c3 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c3 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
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
      c4 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c4 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c4 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c4 = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c4 = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c4 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c4 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c4 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c4 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c4 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c4 = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c4 = "o" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c4 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c4 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c4 = "n" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c4 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c4 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c4 = "b" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c4 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c4 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c4 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = { c4 = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c4 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c4"] = "n" }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c4 = "o", ["@c4"] = "n" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c4 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c4 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c4 = "u" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c4 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c4 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c4 = "s" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c4 = "a" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, ic = "INV_Drink_16", tag = { c4 = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c4 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c4 = "u" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c4 = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c4 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c4 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c4 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c4 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c4 = "s" } },
        } },
      },
      c5 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Supreme Power", id = 13512, ic = "INV_Potion_41", tag = { c5 = "b" }, fx = { SpellDmg = 150 } },
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c5 = "o" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c5 = "o" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c5 = "o" }, fx = { Intellect = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Greater Arcane Elixir", id = 13454, ic = "INV_Potion_25", tag = { c5 = "b" }, fx = { SpellDmg = 35 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c5 = "b" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of Greater Nature Power", id = 50237, ic = "INV_Potion_106", tag = { c5 = "n" }, fx = { Nature = 55 } },
          { n = "Dreamtonic", id = 61423, ic = "INV_Potion_114", tag = { c5 = "a" }, fx = { SpellDmg = 35 } },
          { n = "Arcane Elixir", id = 9155, ic = "INV_Potion_30", tag = { c5 = "a" }, fx = { SpellDmg = 20 } },
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c5 = "o" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c5 = "o" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c5 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c5 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c5 = "a" }, fx = { Fire = 40 } },
          { n = "Elixir of Greater Frost Power", id = 55046, ic = "INV_Potion_13", tag = { c5 = "n" }, fx = { Frost = 40 } },
          { n = "Elixir of Greater Arcane Power", id = 55048, ic = "INV_Potion_81", tag = { c5 = "n" }, fx = { Arcane = 40 } },
          { n = "Elixir of Shadow Power", id = 9264, ic = "INV_Potion_46", tag = { c5 = "b" }, fx = { Shadow = 40 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Arcane Giant", id = 47412, ic = "inv_yellow_purple_elixir_2", tag = { c5 = "a" }, fx = { SpellDmg = 35, Strength = 25 } },
          { n = "Concoction of the Dreamwater", id = 47414, ic = "inv_green_pink_elixir_1", tag = { c5 = "a" }, fx = { AP = 35, SpellDmg = 35 } },
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c5 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", rank = true, items = {
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = { c5 = "b" }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = { c5 = "a" }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c5"] = "n" }, fx = { MP5 = 8 } },
          { n = "Hot Smoked Bass", id = 13929, ic = "INV_Misc_Fish_03", tag = { c5 = "o", ["@c5"] = "n" }, fx = { Spirit = 30 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c5 = "o" }, fx = { Intellect = 15 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c5 = "b" }, fx = { SpellCrit = 1, SpellDmg = 36 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c5 = "u" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c5 = "u" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c5 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c5 = "s" } },
          { n = "Potion of Quickness", id = 61181, ic = "INV_Potion_08", tag = { c5 = "a" } },
        } },
        { id = "drink", rule = "cStack", items = {
          { n = "Blessed Sunfruit Juice", id = 13813, ic = "INV_Drink_16", tag = { c5 = "u" } },
        } },
        { id = "stone", rule = "cStack", items = {
          { n = "Major Healthstone", id = 9421, ic = "INV_Stone_04", tag = { c5 = "s" } },
        } },
        { id = "rune", rule = "cShared", items = {
          { n = "Demonic Rune", id = 12662, ic = "INV_Misc_Rune_04", tag = { c5 = "u" } },
          { n = "Dark Rune", id = 20520, ic = "Spell_Shadow_SealOfKings", tag = { c5 = "u" } },
        } },
        { id = "prot", rule = "cStack", items = {
          { n = "Greater Fire Protection Potion", id = 13457, ic = "INV_Potion_117", tag = { c5 = "s" } },
          { n = "Greater Shadow Protection Potion", id = 13459, ic = "INV_Potion_23", tag = { c5 = "s" } },
          { n = "Greater Nature Protection Potion", id = 13458, ic = "INV_Potion_22", tag = { c5 = "s" } },
          { n = "Greater Frost Protection Potion", id = 13456, ic = "INV_Potion_20", tag = { c5 = "s" } },
          { n = "Greater Arcane Protection Potion", id = 13461, ic = "inv_potion_83", tag = { c5 = "s" } },
        } },
      },
} }
