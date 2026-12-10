-- OctoGear class data: Priest. Built by ~/octo-logs/tools/build_classdata.py from the All classes site, version 1796908153-c375. Do not edit.
-- Item ids, values and tags only (spec O-2); names, stats and tooltips come from the game. UI_Data.lua keeps the player's class only.
OG_CLASSDATA = OG_CLASSDATA or {}
OG_CLASSDATA.PRIEST = { version = "1796908153-c375", specs = {
  { key = "c1", name = "Discipline", host = "resto", w = { ["Healing"] = 1, ["SpellPower"] = 1, ["MP5"] = 1.5, ["Intellect"] = 0.5, ["Spirit"] = 0.5, ["SpellCrit"] = 6, ["Haste"] = 6 }, wsrc = "Same as Holy Priest (estimated, pinned for review)", sheet = [[
#S	Head	1
19132		105.5	ok		world										
16921		73.5	ok		ony										
22720		69.5	ok		zg										
19375		63.5	ok		bwl										
60408		59.5	ok		dungeon										
83451		55.0	ok		dungeon										
22080		49.5	ok		dungeon										
14140		48.0	ok		crafted										
16813		46.5	ok		mc										
56064		46.5	ok		dungeon										
19886		46.0	ok		zg										
55368		45.0	ok		crafted										
61187		44.5	ok		kara10										
83428		43.0	pvp		pvp	p									
56060		41.5	ok		mc										
83472		38.5	ok		dungeon										
18727		38.0	ok		dungeon										
22267		37.0	ok		dungeon										
60419		35.0	ok		dungeon										
61252		33.5	ok		kara10										
13390		31.5	ok		dungeon										
61701		30.0	ok		dungeon										
55518		27.0	ok		crafted										
22225		25.5	ok		dungeon										
47206		23.5	ok		bwl										
33000		21.5	ok		mc										
60724		21.0	ok		rep										
18526		20.5	ok		dungeon										
13986		20.0	ok		dungeon										
19999		19.5	ok		rep										
16693		19.5	ok		dungeon										
12604		19.0	ok		dungeon										
82950		18.5	ok		dungeon										
22757		18.0	ok		rep										
33008		17.5	ok		bwl										
16686		17.5	ok		dungeon										
16698		17.5	ok		dungeon										
80850		17.5	ok		rep										
58226		16.5	ok		rep										
47198		15.5	ok		mc										
11839		15.0	ok		dungeon										
60540		10.0	ok		dungeon										
3075		10.0	ok		rare										
22302		7.5	ok		dungeon										
60385		3.5	ok		rare										
#R
#S	Neck	1
19885		52.5	ok		zg										
14558		44.0	ok		rare										
61015		40.0	ok		dungeon										
20685		39.0	ok		rep										
18814		37.5	ok		mc										
18723		36.0	ok		dungeon										
83274		34.0	ok		rare										
17109		32.0	ok		mc										
55496		28.0	ok		world										
61012		27.0	ok		rep										
19923		26.5	ok		zg										
19426		26.0	ok		rep										
22657		25.5	ok		rep										
22327		23.5	ok		dungeon										
19371		22.5	ok		bwl										
23125		22.0	ok		dungeon										
61703		20.0	ok		dungeon										
1443		20.0	ok		rare										
60735		18.0	ok		dungeon										
19876		16.5	ok		zg										
60412		16.0	ok		dungeon										
60497		15.5	ok		dungeon										
81374		14.5	ok		rare										
58221		13.0	ok		rep										
22403		13.0	ok		dungeon										
18317		12.5	ok		dungeon										
56072		12.0	ok		crafted										
60996		12.0	ok		dungeon										
13141		11.5	ok		dungeon										
19096		11.0	ok	H	rep										
19098		11.0	ok	A	rep										
60790		10.5	ok		dungeon										
13960		10.0	ok		dungeon										
12103		8.5	ok		dungeon										
18397		8.5	ok		dungeon										
80853		7.5	ok		rep										
13002		7.5	ok		rare										
51045		7.5	ok		dungeon										
60564		7.5	ok		dungeon										
10829		7.5	ok		dungeon										
60463		6.0	ok		dungeon										
60997		6.0	ok		dungeon										
61029		5.0	ok		dungeon										
33143		5.0	ok		rep										
18691		3.5	ok		dungeon										
18289		3.0	ok		dungeon										
12929		2.5	ok		dungeon										
18678		2.5	ok		rep										
12059		2.5	ok		dungeon										
60420		1.0	ok		dungeon										
#R
#S	Shoulders	1
16924		46.0	ok		bwl										
19370		42.5	ok		bwl										
19841		41.5	ok		zg										
51047		40.0	ok		dungeon										
84601		38.0	ok		rep										
22082		36.0	ok		dungeon										
83427		35.5	pvp		pvp	p									
20061		34.5	ok	A	pvp										
20176		34.5	ok	H	pvp										
14139		34.0	ok		crafted										
16816		32.5	ok		mc										
22405		31.5	ok		dungeon										
18681		28.0	ok		dungeon										
61027		26.5	ok		dungeon										
13185		22.0	ok		dungeon										
22412		21.0	ok		dungeon										
13013		21.0	ok		rare										
19050		20.5	ok		rep										
33001		19.0	ok		mc										
19059		19.0	ok		rep										
18720		19.0	ok		dungeon										
16980		18.0	ok		rep										
33009		15.5	ok		bwl										
47207		15.5	ok		bwl										
13374		15.5	ok		dungeon										
83448		15.0	ok		dungeon										
16695		15.0	ok		dungeon										
55519		14.0	ok		crafted										
16689		14.0	ok		dungeon										
47199		13.0	ok		mc										
18757		12.0	ok		dungeon										
16701		12.0	ok		dungeon										
14633		10.0	ok		dungeon										
83464		9.0	ok		dungeon										
22758		7.0	ok		rep										
11782		6.0	ok		dungeon										
22305		5.5	ok		dungeon										
14538		4.5	ok		dungeon										
#R
#S	Cloak	1
19430		48.5	ok		bwl										
18510		47.0	ok		dungeon										
18208		41.5	ok		world										
19378		41.0	ok		bwl										
19870		40.0	ok		zg										
60500		35.5	ok		dungeon										
19526		33.0	pvp		pvp	p									
19530		33.0	pvp		pvp	p									
18811		32.5	ok		mc										
18389		31.5	ok		dungeon										
17078		28.5	ok		ony										
19857		28.0	ok		zg										
22711		26.0	ok		zg										
58224		25.0	ok		rep										
50430		24.5	ok		dungeon										
58208		22.0	ok		mc										
20697		22.0	ok		rare										
61544		20.5	ok		rare										
80506		16.5	ok		rep										
80606		16.5	ok		rep										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
81122		14.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
18743		12.5	ok		dungeon										
12968		12.0	ok		dungeon										
55056		11.0	ok		rep										
83456		11.0	ok		dungeon										
18496		11.0	ok		dungeon										
20218		10.0	ok		dungeon										
20691		9.5	ok		rep										
13376		8.0	ok		dungeon										
12608		8.0	ok		dungeon										
18509		6.0	ok		dungeon										
13386		6.0	ok		dungeon										
60549		6.0	ok		dungeon										
33129		5.5	ok		rep										
22330		5.5	ok		dungeon										
81373		4.0	ok		rare										
11812		3.0	ok		dungeon										
11677		3.0	ok		dungeon										
13122		3.0	ok		rare										
12967		2.5	ok		dungeon										
17061		2.5	ok		dungeon										
51048		2.0	ok		dungeon										
#R
#S	Chest	1
14154		82.0	ok		dungeon										
16923		80.5	ok		bwl										
13346		76.0	ok		dungeon										
61250		75.0	ok		kara10										
61002		73.0	ok		rep										
58237		64.0	ok		mc										
18486		63.0	ok		dungeon										
22083		53.0	ok		dungeon										
61284		51.0	ok		kara10										
60794		50.0	ok		dungeon										
19145		47.5	ok		mc										
20032		45.5	ok		zg										
16815		45.0	ok		mc										
21183		42.0	ok		rep										
65003		40.0	ok		world										
13314		40.0	ok		dungeon										
41063		40.0	ok		rare										
80512		38.0	ok		rep										
80612		38.0	ok		rep										
60542		38.0	ok		dungeon										
83426		36.5	pvp		pvp	p									
33077		36.0	ok		bwl										
18385		36.0	ok		dungeon										
19399		35.0	ok		bwl										
19682		33.5	ok		rep										
19156		32.0	ok		rep										
13388		30.0	ok		dungeon										
11924		29.0	ok		dungeon										
33010		26.0	ok		bwl										
55520		24.5	ok		crafted										
12462		23.5	ok		dungeon										
61269		22.0	ok		kara10										
14138		22.0	ok		crafted										
18532		21.5	ok		dungeon										
22652		21.0	ok		crafted										
47208		20.0	ok		bwl										
14626		20.0	ok		dungeon										
16688		19.5	ok		dungeon										
16690		19.5	ok		dungeon										
10806		19.0	ok		dungeon										
55052		17.0	ok		rep										
60425		17.0	ok		dungeon										
16700		17.0	ok		dungeon										
33002		16.5	ok		mc										
47200		16.5	ok		mc										
61061		13.5	ok		dungeon										
22756		12.0	ok		rep										
22301		7.5	ok		dungeon										
14136		6.0	ok		crafted										
#R
#S	Wrists	1
16926		47.5	ok		bwl										
16819		39.0	ok		mc										
19843		35.5	ok		zg										
22667		35.0	ok		rep										
61245		34.0	ok		kara10										
50431		34.0	ok		dungeon										
19374		30.0	ok		bwl										
23129		29.0	ok		dungeon										
56096		28.0	ok		dungeon										
19595		26.5	pvp		pvp	p									
19596		26.0	pvp		pvp	p									
22079		25.0	ok		dungeon										
61362		24.5	ok		crafted										
13958		21.5	ok		dungeon										
61282		21.0	ok		kara10										
21186		21.0	ok		rep										
18497		20.0	ok		dungeon										
18263		18.0	ok		mc										
33011		17.5	ok		bwl										
83425		17.0	pvp		pvp	p									
60548		17.0	ok		dungeon										
19135		16.5	ok		world										
55036		16.0	ok		rep										
22655		12.0	ok		crafted										
47209		11.5	ok		bwl										
33003		10.0	ok		mc										
47201		10.0	ok		mc										
16683		10.0	ok		dungeon										
16697		10.0	ok		dungeon										
12626		9.5	ok		dungeon										
14629		9.0	ok		dungeon										
13107		8.5	ok		rare										
33124		8.5	ok		rep										
16703		8.5	ok		dungeon										
11962		7.5	ok		dungeon										
22313		4.0	ok		dungeon										
#R
#S	Gloves	1
16920		52.5	ok		bwl										
12554		45.5	ok		dungeon										
16812		42.0	ok		mc										
61363		40.5	ok		crafted										
61298		39.0	ok		kara10										
61040		39.0	ok		dungeon										
58229		37.5	ok		rep										
18409		36.5	ok		dungeon										
61283		33.0	ok		kara10										
13253		32.0	ok		dungeon										
80515		30.5	ok		rep										
80615		30.5	ok		rep										
60907		30.0	ok		rep										
19929		29.0	ok		zg										
14146		29.0	ok		crafted										
61186		28.0	ok		kara10										
33012		27.0	ok		bwl										
19369		26.0	ok		bwl										
22256		25.0	ok		dungeon										
22081		24.5	ok		dungeon										
83421		21.5	pvp		pvp	p									
33127		19.5	ok		rep										
16979		16.0	ok		rep										
18369		15.5	ok		dungeon										
22654		15.0	ok		crafted										
47210		15.0	ok		bwl										
18730		15.0	ok		dungeon										
16684		14.0	ok		dungeon										
18808		13.5	ok		mc										
18387		13.5	ok		dungeon										
16692		13.5	ok		dungeon										
13181		13.0	ok		dungeon										
33004		12.5	ok		mc										
47202		12.5	ok		mc										
16705		11.5	ok		dungeon										
18693		10.5	ok		dungeon										
10808		10.0	ok		dungeon										
19407		8.0	ok		bwl										
60424		8.0	ok		dungeon										
23128		7.0	ok		dungeon										
22304		5.5	ok		dungeon										
18408		4.5	ok		dungeon										
#R
#S	Waist	1
19400		51.5	ok		bwl										
61254		50.0	ok		kara10										
16925		44.5	ok		bwl										
18327		44.5	ok		dungeon										
19842		42.0	ok		zg										
19136		39.0	ok		mc										
16817		38.0	ok		mc										
60909		38.0	ok		rep										
80514		33.5	ok		rep										
80614		33.5	ok		rep										
22716		32.5	ok		zg										
60626		30.5	ok		dungeon										
18405		30.5	ok		dungeon										
61288		28.0	ok		kara10										
60386		27.5	ok		rare										
20047		27.0	ok	A	pvp										
20163		27.0	ok	H	pvp										
22078		26.5	ok		dungeon										
19090		23.0	ok	H	rep										
19094		23.0	ok	A	rep										
18740		22.5	ok		dungeon										
61568		21.5	ok		dungeon										
19388		21.0	ok		bwl										
33005		19.5	ok		mc										
83420		19.5	pvp		pvp	p									
20217		19.0	ok		zg										
12589		18.0	ok		dungeon										
19047		17.5	ok		rep										
33013		15.5	ok		bwl										
47211		15.5	ok		bwl										
16696		14.5	ok		dungeon										
47203		13.5	ok		mc										
13403		13.5	ok		dungeon										
16685		13.5	ok		dungeon										
16702		13.0	ok		dungeon										
11807		10.0	ok		dungeon										
13956		9.5	ok		dungeon										
58218		8.5	ok		rep										
23126		7.0	ok		dungeon										
81017		6.0	ok		dungeon										
22306		5.5	ok		dungeon										
20539		4.5	ok		crafted										
#R
#S	Legs	1
19385		101.0	ok		bwl										
61256		79.0	ok		kara10										
16922		77.5	ok		mc										
18386		61.0	ok		dungeon										
19899		54.0	ok		zg										
16814		54.0	ok		mc										
61361		54.0	ok		crafted										
22747		53.0	pvp	H	pvp	p									
22752		53.0	pvp	A	pvp	p									
14137		52.5	ok		crafted										
11841		52.5	ok		dungeon										
22085		48.5	ok		dungeon										
80516		45.5	ok		rep										
80616		45.5	ok		rep										
19165		43.0	ok		rep										
61285		42.0	ok		kara10										
51025		41.5	ok		rare										
13206		38.5	ok		dungeon										
19895		38.0	ok		zg										
13170		38.0	ok		dungeon										
12965		35.0	ok		dungeon										
19683		33.5	ok		rep										
55521		31.5	ok		crafted										
83423		29.5	pvp		pvp	p									
60667		29.5	ok		dungeon										
18745		29.5	ok		dungeon										
18872		28.0	ok		mc										
33014		26.0	ok		bwl										
47212		26.0	ok		bwl										
33006		24.0	ok		mc										
16687		20.5	ok		dungeon										
13389		20.0	ok		dungeon										
11929		20.0	ok		dungeon										
18545		19.0	ok		world										
16694		19.0	ok		dungeon										
47204		18.0	ok		mc										
10807		18.0	ok		dungeon										
16699		17.5	ok		dungeon										
14632		15.0	ok		dungeon										
11123		13.5	ok		dungeon										
14577		10.0	ok		dungeon										
20538		9.0	ok		crafted										
22342		8.0	ok		dungeon										
22303		7.5	ok		dungeon										
61033		7.0	ok		dungeon										
20674		6.0	ok		rep										
#R
#S	Boots	1
19437		74.0	ok		bwl										
19391		70.5	ok		bwl										
61297		55.0	ok		kara10										
16919		53.0	ok		bwl										
50190		47.5	ok		dungeon										
19131		44.5	ok		world										
19897		42.0	ok		zg										
60728		42.0	ok		rep										
22247		38.0	ok		dungeon										
80843		37.0	ok		rep										
18507		36.5	ok		dungeon										
80513		36.0	ok		rep										
80613		36.0	ok		rep										
61281		35.0	ok		kara10										
22084		35.0	ok		dungeon										
16811		34.5	ok		mc										
15802		33.5	ok		crafted										
22245		31.5	ok		dungeon										
65035		30.0	ok		dungeon										
19684		29.0	ok		rep										
11822		26.5	ok		dungeon										
60430		26.0	ok		dungeon										
18102		26.0	ok		dungeon										
83424		24.5	pvp		pvp	p									
13101		24.0	ok		rare										
81261		23.0	ok		mc										
33015		22.0	ok		bwl										
20054		22.0	ok	A	pvp										
20159		22.0	ok	H	pvp										
14631		20.5	ok		dungeon										
13391		17.5	ok		dungeon										
19056		16.5	ok		rep										
47213		16.0	ok		bwl										
16682		14.0	ok		dungeon										
16691		13.5	ok		dungeon										
33007		13.0	ok		mc										
47205		13.0	ok		mc										
13282		13.0	ok		dungeon										
18697		13.0	ok		dungeon										
83266		9.5	ok		rare										
16704		9.5	ok		dungeon										
22231		9.0	ok		dungeon										
60411		8.0	ok		dungeon										
19438		6.0	ok		bwl										
20537		6.0	ok		crafted										
61056		5.5	ok		dungeon										
22311		5.5	ok		dungeon										
81370		5.0	ok		rare										
18735		4.5	ok		dungeon										
12556		3.5	ok		dungeon										
18295		3.0	ok		dungeon										
13369		2.5	ok		dungeon										
#R
#S	Rings	2
19382		63.0	ok		bwl										
19140		52.0	ok		mc										
55360		44.5	ok		crafted										
60004		40.0	pvp		pvp	p									
19863		39.0	ok		zg										
22334		37.5	ok		dungeon										
13178		36.5	ok		dungeon										
60368		34.0	pvp		pvp	p									
19147		33.0	ok		mc										
22681		33.0	ok		rep										
83460		33.0	ok		dungeon										
61251		30.5	ok		kara10										
17110		30.0	ok		mc										
20682		29.5	ok		rep										
22721		28.5	ok		zg										
18403		28.0	ok		ony										
19403		27.0	ok		bwl										
56032		27.0	ok		mc										
61004		26.5	ok		rep										
56031		26.0	ok		kara10										
56059		26.0	ok		crafted										
81379		25.5	ok		rare										
19397		25.0	ok		bwl										
18395		25.0	ok		dungeon										
13001		24.5	ok		rare										
19138		23.5	ok		mc										
12543		23.5	ok		dungeon										
12545		23.5	ok		dungeon										
22257		22.5	ok		dungeon										
19518		22.0	pvp		pvp	p									
19522		22.0	pvp		pvp	p									
61032		22.0	ok		dungeon										
60622		21.0	ok		dungeon										
60415		20.0	ok		dungeon										
13392		19.5	ok		dungeon										
22433		17.0	ok		dungeon										
56066		17.0	ok		dungeon										
18543		16.5	ok		world										
19893		16.0	ok		zg										
22339		16.0	ok		dungeon										
60367		15.5	pvp		pvp	p									
55503		15.0	ok		world										
83449		15.0	ok		dungeon										
21179		14.5	ok		rep										
60665		14.5	ok		dungeon										
19920		14.0	ok		zg										
18314		14.0	ok		dungeon										
61588		14.0	ok		rare										
18103		13.5	ok		dungeon										
19905		12.5	ok		zg										
61294		12.0	ok		kara10										
13345		12.0	ok		dungeon										
83468		11.0	ok		dungeon										
13096		10.5	ok		rare										
60389		10.0	ok		rare										
61262		9.5	ok		kara10										
13283		9.5	ok		dungeon										
60005		9.0	pvp		pvp	p									
18022		9.0	ok		dungeon										
60798		8.0	ok		dungeon										
60793		7.5	ok		dungeon										
22326		7.5	ok		dungeon										
60459		6.0	ok		dungeon										
56093		6.0	ok		crafted										
60505		5.5	ok		dungeon										
18398		5.5	ok		rep										
60725		5.0	ok		rep										
58222		5.0	ok		rep										
17045		5.0	ok		dungeon										
18684		3.5	ok		dungeon										
19434		3.0	ok		bwl										
61034		3.0	ok		dungeon										
50189		1.5	ok		dungeon										
60739		1.5	ok		dungeon										
60334		1.5	ok		dungeon										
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
12930		29.0	ok		dungeon										
60461		27.0	ok		dungeon										
61450		26.0	ok		kara10										
61014		23.0	ok		dungeon										
11819		22.0	ok		dungeon										
55135		21.0	ok		dungeon										
60464		21.0	ok		dungeon										
81364		21.0	ok		rare										
60501		18.0	ok		dungeon										
18371		16.5	ok		dungeon										
58254		15.5	ok		rep										
61299		12.0	ok		kara10										
13968		12.0	ok		dungeon										
60551		12.0	ok		dungeon										
11832		12.0	ok		dungeon										
60809		9.5	ok		dungeon										
55363		6.0	ok		crafted										
60559		6.0	ok		dungeon										
61564		5.0	ok		dungeon										
19950		0.0	ok		zg										
18820		0.0	ok		mc										
22678		0.0	ok		rep										
#R
#S	2H Weapon	1
22589		178.0	ok		dungeon										
22630		176.5	ok		dungeon										
33075		163.0	ok		bwl										
19356		119.5	ok		bwl										
33148		109.0	ok		rep										
19355		104.5	ok		bwl										
61454		103.5	ok		kara10										
33152		100.0	ok		ony										
55060		92.0	ok		rep										
18842		83.0	ok		mc										
19909		73.0	ok		zg										
17113		72.0	ok		world										
61567		72.0	ok		dungeon										
22406		72.0	ok		dungeon										
20069		70.0	ok	A	pvp										
20220		70.0	ok	H	pvp										
55366		59.0	ok		crafted										
11932		58.0	ok		dungeon										
80542		56.5	ok		rep										
80642		56.5	ok		rep										
19884		53.0	ok		zg										
55365		51.5	ok		crafted										
22394		49.0	ok		dungeon										
83471		47.5	ok		dungeon										
23124		43.5	ok		dungeon										
20258		40.0	ok		zg										
80541		39.5	ok		rep										
80641		39.5	ok		rep										
18534		39.5	ok		dungeon										
61031		39.0	ok		dungeon										
20654		38.5	ok		rep										
19566		37.0	pvp		pvp	p									
19570		37.0	pvp		pvp	p									
60418		35.0	ok		dungeon										
22335		35.0	ok		dungeon										
60347		34.0	ok		dungeon										
61264		30.0	ok		kara10										
22631		27.5	ok		dungeon										
22632		27.5	ok		dungeon										
13161		26.5	ok		dungeon										
18311		25.0	ok		dungeon										
60383		24.0	ok		rare										
13000		23.5	ok		rare										
19101		23.0	ok		rep										
19102		23.0	ok		rep										
60546		21.0	ok		dungeon										
15854		20.5	ok		dungeon										
13249		20.0	ok		dungeon										
13937		10.0	ok		dungeon										
60333		10.0	ok		dungeon										
12532		8.5	ok		dungeon										
81375		8.0	ok		rare										
#R
#S	1H Weapon	1
19360		97.0	ok		bwl										
19347		78.5	ok		bwl										
19890		61.5	ok		zg										
17070		57.0	ok		world										
20070		46.0	ok	A	pvp										
20214		46.0	ok	H	pvp										
17105		45.5	ok		mc										
19965		40.0	ok		zg										
19903		40.0	ok		zg										
18878		36.5	ok		mc										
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
2243		11.5	ok		rare										
18491		10.0	ok		dungeon										
13028		6.0	ok		rare										
81360		6.0	ok		rare										
11922		6.0	ok		dungeon										
61022		3.0	ok		dungeon										
61566		3.0	ok		dungeon										
22266		2.5	ok		dungeon										
#R
#S	Off-hand	1
19312		52.0	ok		rep										
19366		40.0	ok		bwl										
18523		37.0	ok		dungeon										
21185		35.0	ok		rep										
80540		34.5	ok		rep										
80640		34.5	ok		rep										
22319		34.5	ok		dungeon										
19142		33.0	ok		mc										
19315		33.0	ok		rep										
55362		30.0	ok		rep										
11928		29.5	ok		dungeon										
83261		28.5	ok		rare										
55038		28.5	ok		rep										
19922		28.0	ok		zg										
61268		28.0	ok		kara10										
55361		25.5	ok		crafted										
19891		23.5	ok		zg										
60417		23.5	ok		dungeon										
80539		23.0	ok		rep										
80639		23.0	ok		rep										
22253		21.5	ok		dungeon										
23156		15.5	ok		dungeon										
22329		15.0	ok		dungeon										
17067		13.0	ok		ony										
13353		12.5	ok		dungeon										
18536		12.5	ok		dungeon										
60803		12.0	ok		dungeon										
15805		11.0	ok		dungeon										
81125		10.5	ok		dungeon										
4696		10.5	ok		rare										
18695		10.0	ok		dungeon										
13385		8.0	ok		dungeon										
13261		8.0	ok		dungeon										
61025		6.0	ok		dungeon										
83453		6.0	ok		dungeon										
19308		4.5	ok		rep										
19310		4.5	ok		rep										
58213		4.0	ok		mc										
60387		4.0	ok		rare										
11935		2.0	ok		dungeon										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	Mana Regen +4/Stamina +10/Healing Spells +24	30.0	ok			MP5:4|Stamina:10|Healing:24
	Healing and Spell Damage +12	12.0	ok			SpellPower:12
#G	Neck/Ring
	Healing +12	12.0	ok			Healing:12
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	12.0	ok			Haste:2
	+18 Spell Damage and Healing	18.0	ok			SpellPower:18
	+33 Healing Spells	33.0	ok			Healing:33
#G	Cloak
	Armor +70		ok			Armor:70
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	3.0	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Reinforced Armor +24/+3 Stamina		ok			Armor:24|Stamina:3
#G	Wrists
	Healing Spells +24	24.0	ok			Healing:24
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Waist
	Healing +8	8.0	ok			Healing:8
	+4 Intellect	2.0	ok			Intellect:4
#G	Legs
	Mana Regen +4/Stamina +10/Healing Spells +24	30.0	ok			MP5:4|Stamina:10|Healing:24
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c2", name = "Holy", host = "resto", w = { ["Healing"] = 1, ["SpellPower"] = 1, ["MP5"] = 1.5, ["Intellect"] = 0.5, ["Spirit"] = 0.5, ["SpellCrit"] = 6, ["Haste"] = 6 }, wsrc = "Healer estimate from the approved Restoration Druid weights, more Spirit for priests (estimated, pinned for review)", sheet = [[
#S	Head	1
19132		105.5	ok		world										
16921		73.5	ok		ony										
22720		69.5	ok		zg										
19375		63.5	ok		bwl										
60408		59.5	ok		dungeon										
83451		55.0	ok		dungeon										
22080		49.5	ok		dungeon										
14140		48.0	ok		crafted										
16813		46.5	ok		mc										
56064		46.5	ok		dungeon										
19886		46.0	ok		zg										
55368		45.0	ok		crafted										
61187		44.5	ok		kara10										
83428		43.0	pvp		pvp	p									
56060		41.5	ok		mc										
83472		38.5	ok		dungeon										
18727		38.0	ok		dungeon										
22267		37.0	ok		dungeon										
60419		35.0	ok		dungeon										
61252		33.5	ok		kara10										
13390		31.5	ok		dungeon										
61701		30.0	ok		dungeon										
55518		27.0	ok		crafted										
22225		25.5	ok		dungeon										
47206		23.5	ok		bwl										
33000		21.5	ok		mc										
60724		21.0	ok		rep										
18526		20.5	ok		dungeon										
13986		20.0	ok		dungeon										
19999		19.5	ok		rep										
16693		19.5	ok		dungeon										
12604		19.0	ok		dungeon										
82950		18.5	ok		dungeon										
22757		18.0	ok		rep										
33008		17.5	ok		bwl										
16686		17.5	ok		dungeon										
16698		17.5	ok		dungeon										
80850		17.5	ok		rep										
58226		16.5	ok		rep										
47198		15.5	ok		mc										
11839		15.0	ok		dungeon										
60540		10.0	ok		dungeon										
3075		10.0	ok		rare										
22302		7.5	ok		dungeon										
60385		3.5	ok		rare										
#R
#S	Neck	1
19885		52.5	ok		zg										
14558		44.0	ok		rare										
61015		40.0	ok		dungeon										
20685		39.0	ok		rep										
18814		37.5	ok		mc										
18723		36.0	ok		dungeon										
83274		34.0	ok		rare										
17109		32.0	ok		mc										
55496		28.0	ok		world										
61012		27.0	ok		rep										
19923		26.5	ok		zg										
19426		26.0	ok		rep										
22657		25.5	ok		rep										
22327		23.5	ok		dungeon										
19371		22.5	ok		bwl										
23125		22.0	ok		dungeon										
61703		20.0	ok		dungeon										
1443		20.0	ok		rare										
60735		18.0	ok		dungeon										
19876		16.5	ok		zg										
60412		16.0	ok		dungeon										
60497		15.5	ok		dungeon										
81374		14.5	ok		rare										
58221		13.0	ok		rep										
22403		13.0	ok		dungeon										
18317		12.5	ok		dungeon										
56072		12.0	ok		crafted										
60996		12.0	ok		dungeon										
13141		11.5	ok		dungeon										
19096		11.0	ok	H	rep										
19098		11.0	ok	A	rep										
60790		10.5	ok		dungeon										
13960		10.0	ok		dungeon										
12103		8.5	ok		dungeon										
18397		8.5	ok		dungeon										
80853		7.5	ok		rep										
13002		7.5	ok		rare										
51045		7.5	ok		dungeon										
60564		7.5	ok		dungeon										
10829		7.5	ok		dungeon										
60463		6.0	ok		dungeon										
60997		6.0	ok		dungeon										
61029		5.0	ok		dungeon										
33143		5.0	ok		rep										
18691		3.5	ok		dungeon										
18289		3.0	ok		dungeon										
12929		2.5	ok		dungeon										
18678		2.5	ok		rep										
12059		2.5	ok		dungeon										
60420		1.0	ok		dungeon										
#R
#S	Shoulders	1
16924		46.0	ok		bwl										
19370		42.5	ok		bwl										
19841		41.5	ok		zg										
51047		40.0	ok		dungeon										
84601		38.0	ok		rep										
22082		36.0	ok		dungeon										
83427		35.5	pvp		pvp	p									
20061		34.5	ok	A	pvp										
20176		34.5	ok	H	pvp										
14139		34.0	ok		crafted										
16816		32.5	ok		mc										
22405		31.5	ok		dungeon										
18681		28.0	ok		dungeon										
61027		26.5	ok		dungeon										
13185		22.0	ok		dungeon										
22412		21.0	ok		dungeon										
13013		21.0	ok		rare										
19050		20.5	ok		rep										
33001		19.0	ok		mc										
19059		19.0	ok		rep										
18720		19.0	ok		dungeon										
16980		18.0	ok		rep										
33009		15.5	ok		bwl										
47207		15.5	ok		bwl										
13374		15.5	ok		dungeon										
83448		15.0	ok		dungeon										
16695		15.0	ok		dungeon										
55519		14.0	ok		crafted										
16689		14.0	ok		dungeon										
47199		13.0	ok		mc										
18757		12.0	ok		dungeon										
16701		12.0	ok		dungeon										
14633		10.0	ok		dungeon										
83464		9.0	ok		dungeon										
22758		7.0	ok		rep										
11782		6.0	ok		dungeon										
22305		5.5	ok		dungeon										
14538		4.5	ok		dungeon										
#R
#S	Cloak	1
19430		48.5	ok		bwl										
18510		47.0	ok		dungeon										
18208		41.5	ok		world										
19378		41.0	ok		bwl										
19870		40.0	ok		zg										
60500		35.5	ok		dungeon										
19526		33.0	pvp		pvp	p									
19530		33.0	pvp		pvp	p									
18811		32.5	ok		mc										
18389		31.5	ok		dungeon										
17078		28.5	ok		ony										
19857		28.0	ok		zg										
22711		26.0	ok		zg										
58224		25.0	ok		rep										
50430		24.5	ok		dungeon										
58208		22.0	ok		mc										
20697		22.0	ok		rare										
61544		20.5	ok		rare										
80506		16.5	ok		rep										
80606		16.5	ok		rep										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
81122		14.0	ok		dungeon										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
18743		12.5	ok		dungeon										
12968		12.0	ok		dungeon										
55056		11.0	ok		rep										
83456		11.0	ok		dungeon										
18496		11.0	ok		dungeon										
20218		10.0	ok		dungeon										
20691		9.5	ok		rep										
13376		8.0	ok		dungeon										
12608		8.0	ok		dungeon										
18509		6.0	ok		dungeon										
13386		6.0	ok		dungeon										
60549		6.0	ok		dungeon										
33129		5.5	ok		rep										
22330		5.5	ok		dungeon										
81373		4.0	ok		rare										
11812		3.0	ok		dungeon										
11677		3.0	ok		dungeon										
13122		3.0	ok		rare										
12967		2.5	ok		dungeon										
17061		2.5	ok		dungeon										
51048		2.0	ok		dungeon										
#R
#S	Chest	1
14154		82.0	ok		dungeon										
16923		80.5	ok		bwl										
13346		76.0	ok		dungeon										
61250		75.0	ok		kara10										
61002		73.0	ok		rep										
58237		64.0	ok		mc										
18486		63.0	ok		dungeon										
22083		53.0	ok		dungeon										
61284		51.0	ok		kara10										
60794		50.0	ok		dungeon										
19145		47.5	ok		mc										
20032		45.5	ok		zg										
16815		45.0	ok		mc										
21183		42.0	ok		rep										
65003		40.0	ok		world										
13314		40.0	ok		dungeon										
41063		40.0	ok		rare										
80512		38.0	ok		rep										
80612		38.0	ok		rep										
60542		38.0	ok		dungeon										
83426		36.5	pvp		pvp	p									
33077		36.0	ok		bwl										
18385		36.0	ok		dungeon										
19399		35.0	ok		bwl										
19682		33.5	ok		rep										
19156		32.0	ok		rep										
13388		30.0	ok		dungeon										
11924		29.0	ok		dungeon										
33010		26.0	ok		bwl										
55520		24.5	ok		crafted										
12462		23.5	ok		dungeon										
61269		22.0	ok		kara10										
14138		22.0	ok		crafted										
18532		21.5	ok		dungeon										
22652		21.0	ok		crafted										
47208		20.0	ok		bwl										
14626		20.0	ok		dungeon										
16688		19.5	ok		dungeon										
16690		19.5	ok		dungeon										
10806		19.0	ok		dungeon										
55052		17.0	ok		rep										
60425		17.0	ok		dungeon										
16700		17.0	ok		dungeon										
33002		16.5	ok		mc										
47200		16.5	ok		mc										
61061		13.5	ok		dungeon										
22756		12.0	ok		rep										
22301		7.5	ok		dungeon										
14136		6.0	ok		crafted										
#R
#S	Wrists	1
16926		47.5	ok		bwl										
16819		39.0	ok		mc										
19843		35.5	ok		zg										
22667		35.0	ok		rep										
61245		34.0	ok		kara10										
50431		34.0	ok		dungeon										
19374		30.0	ok		bwl										
23129		29.0	ok		dungeon										
56096		28.0	ok		dungeon										
19595		26.5	pvp		pvp	p									
19596		26.0	pvp		pvp	p									
22079		25.0	ok		dungeon										
61362		24.5	ok		crafted										
13958		21.5	ok		dungeon										
61282		21.0	ok		kara10										
21186		21.0	ok		rep										
18497		20.0	ok		dungeon										
18263		18.0	ok		mc										
33011		17.5	ok		bwl										
83425		17.0	pvp		pvp	p									
60548		17.0	ok		dungeon										
19135		16.5	ok		world										
55036		16.0	ok		rep										
22655		12.0	ok		crafted										
47209		11.5	ok		bwl										
33003		10.0	ok		mc										
47201		10.0	ok		mc										
16683		10.0	ok		dungeon										
16697		10.0	ok		dungeon										
12626		9.5	ok		dungeon										
14629		9.0	ok		dungeon										
13107		8.5	ok		rare										
33124		8.5	ok		rep										
16703		8.5	ok		dungeon										
11962		7.5	ok		dungeon										
22313		4.0	ok		dungeon										
#R
#S	Gloves	1
16920		52.5	ok		bwl										
12554		45.5	ok		dungeon										
16812		42.0	ok		mc										
61363		40.5	ok		crafted										
61298		39.0	ok		kara10										
61040		39.0	ok		dungeon										
58229		37.5	ok		rep										
18409		36.5	ok		dungeon										
61283		33.0	ok		kara10										
13253		32.0	ok		dungeon										
80515		30.5	ok		rep										
80615		30.5	ok		rep										
60907		30.0	ok		rep										
19929		29.0	ok		zg										
14146		29.0	ok		crafted										
61186		28.0	ok		kara10										
33012		27.0	ok		bwl										
19369		26.0	ok		bwl										
22256		25.0	ok		dungeon										
22081		24.5	ok		dungeon										
83421		21.5	pvp		pvp	p									
33127		19.5	ok		rep										
16979		16.0	ok		rep										
18369		15.5	ok		dungeon										
22654		15.0	ok		crafted										
47210		15.0	ok		bwl										
18730		15.0	ok		dungeon										
16684		14.0	ok		dungeon										
18808		13.5	ok		mc										
18387		13.5	ok		dungeon										
16692		13.5	ok		dungeon										
13181		13.0	ok		dungeon										
33004		12.5	ok		mc										
47202		12.5	ok		mc										
16705		11.5	ok		dungeon										
18693		10.5	ok		dungeon										
10808		10.0	ok		dungeon										
19407		8.0	ok		bwl										
60424		8.0	ok		dungeon										
23128		7.0	ok		dungeon										
22304		5.5	ok		dungeon										
18408		4.5	ok		dungeon										
#R
#S	Waist	1
19400		51.5	ok		bwl										
61254		50.0	ok		kara10										
16925		44.5	ok		bwl										
18327		44.5	ok		dungeon										
19842		42.0	ok		zg										
19136		39.0	ok		mc										
16817		38.0	ok		mc										
60909		38.0	ok		rep										
80514		33.5	ok		rep										
80614		33.5	ok		rep										
22716		32.5	ok		zg										
60626		30.5	ok		dungeon										
18405		30.5	ok		dungeon										
61288		28.0	ok		kara10										
60386		27.5	ok		rare										
20047		27.0	ok	A	pvp										
20163		27.0	ok	H	pvp										
22078		26.5	ok		dungeon										
19090		23.0	ok	H	rep										
19094		23.0	ok	A	rep										
18740		22.5	ok		dungeon										
61568		21.5	ok		dungeon										
19388		21.0	ok		bwl										
33005		19.5	ok		mc										
83420		19.5	pvp		pvp	p									
20217		19.0	ok		zg										
12589		18.0	ok		dungeon										
19047		17.5	ok		rep										
33013		15.5	ok		bwl										
47211		15.5	ok		bwl										
16696		14.5	ok		dungeon										
47203		13.5	ok		mc										
13403		13.5	ok		dungeon										
16685		13.5	ok		dungeon										
16702		13.0	ok		dungeon										
11807		10.0	ok		dungeon										
13956		9.5	ok		dungeon										
58218		8.5	ok		rep										
23126		7.0	ok		dungeon										
81017		6.0	ok		dungeon										
22306		5.5	ok		dungeon										
20539		4.5	ok		crafted										
#R
#S	Legs	1
19385		101.0	ok		bwl										
61256		79.0	ok		kara10										
16922		77.5	ok		mc										
18386		61.0	ok		dungeon										
19899		54.0	ok		zg										
16814		54.0	ok		mc										
61361		54.0	ok		crafted										
22747		53.0	pvp	H	pvp	p									
22752		53.0	pvp	A	pvp	p									
14137		52.5	ok		crafted										
11841		52.5	ok		dungeon										
22085		48.5	ok		dungeon										
80516		45.5	ok		rep										
80616		45.5	ok		rep										
19165		43.0	ok		rep										
61285		42.0	ok		kara10										
51025		41.5	ok		rare										
13206		38.5	ok		dungeon										
19895		38.0	ok		zg										
13170		38.0	ok		dungeon										
12965		35.0	ok		dungeon										
19683		33.5	ok		rep										
55521		31.5	ok		crafted										
83423		29.5	pvp		pvp	p									
60667		29.5	ok		dungeon										
18745		29.5	ok		dungeon										
18872		28.0	ok		mc										
33014		26.0	ok		bwl										
47212		26.0	ok		bwl										
33006		24.0	ok		mc										
16687		20.5	ok		dungeon										
13389		20.0	ok		dungeon										
11929		20.0	ok		dungeon										
18545		19.0	ok		world										
16694		19.0	ok		dungeon										
47204		18.0	ok		mc										
10807		18.0	ok		dungeon										
16699		17.5	ok		dungeon										
14632		15.0	ok		dungeon										
11123		13.5	ok		dungeon										
14577		10.0	ok		dungeon										
20538		9.0	ok		crafted										
22342		8.0	ok		dungeon										
22303		7.5	ok		dungeon										
61033		7.0	ok		dungeon										
20674		6.0	ok		rep										
#R
#S	Boots	1
19437		74.0	ok		bwl										
19391		70.5	ok		bwl										
61297		55.0	ok		kara10										
16919		53.0	ok		bwl										
50190		47.5	ok		dungeon										
19131		44.5	ok		world										
19897		42.0	ok		zg										
60728		42.0	ok		rep										
22247		38.0	ok		dungeon										
80843		37.0	ok		rep										
18507		36.5	ok		dungeon										
80513		36.0	ok		rep										
80613		36.0	ok		rep										
61281		35.0	ok		kara10										
22084		35.0	ok		dungeon										
16811		34.5	ok		mc										
15802		33.5	ok		crafted										
22245		31.5	ok		dungeon										
65035		30.0	ok		dungeon										
19684		29.0	ok		rep										
11822		26.5	ok		dungeon										
60430		26.0	ok		dungeon										
18102		26.0	ok		dungeon										
83424		24.5	pvp		pvp	p									
13101		24.0	ok		rare										
81261		23.0	ok		mc										
33015		22.0	ok		bwl										
20054		22.0	ok	A	pvp										
20159		22.0	ok	H	pvp										
14631		20.5	ok		dungeon										
13391		17.5	ok		dungeon										
19056		16.5	ok		rep										
47213		16.0	ok		bwl										
16682		14.0	ok		dungeon										
16691		13.5	ok		dungeon										
33007		13.0	ok		mc										
47205		13.0	ok		mc										
13282		13.0	ok		dungeon										
18697		13.0	ok		dungeon										
83266		9.5	ok		rare										
16704		9.5	ok		dungeon										
22231		9.0	ok		dungeon										
60411		8.0	ok		dungeon										
19438		6.0	ok		bwl										
20537		6.0	ok		crafted										
61056		5.5	ok		dungeon										
22311		5.5	ok		dungeon										
81370		5.0	ok		rare										
18735		4.5	ok		dungeon										
12556		3.5	ok		dungeon										
18295		3.0	ok		dungeon										
13369		2.5	ok		dungeon										
#R
#S	Rings	2
19382		63.0	ok		bwl										
19140		52.0	ok		mc										
55360		44.5	ok		crafted										
60004		40.0	pvp		pvp	p									
19863		39.0	ok		zg										
22334		37.5	ok		dungeon										
13178		36.5	ok		dungeon										
60368		34.0	pvp		pvp	p									
19147		33.0	ok		mc										
22681		33.0	ok		rep										
83460		33.0	ok		dungeon										
61251		30.5	ok		kara10										
17110		30.0	ok		mc										
20682		29.5	ok		rep										
22721		28.5	ok		zg										
18403		28.0	ok		ony										
19403		27.0	ok		bwl										
56032		27.0	ok		mc										
61004		26.5	ok		rep										
56031		26.0	ok		kara10										
56059		26.0	ok		crafted										
81379		25.5	ok		rare										
19397		25.0	ok		bwl										
18395		25.0	ok		dungeon										
13001		24.5	ok		rare										
19138		23.5	ok		mc										
12543		23.5	ok		dungeon										
12545		23.5	ok		dungeon										
22257		22.5	ok		dungeon										
19518		22.0	pvp		pvp	p									
19522		22.0	pvp		pvp	p									
61032		22.0	ok		dungeon										
60622		21.0	ok		dungeon										
60415		20.0	ok		dungeon										
13392		19.5	ok		dungeon										
22433		17.0	ok		dungeon										
56066		17.0	ok		dungeon										
18543		16.5	ok		world										
19893		16.0	ok		zg										
22339		16.0	ok		dungeon										
60367		15.5	pvp		pvp	p									
55503		15.0	ok		world										
83449		15.0	ok		dungeon										
21179		14.5	ok		rep										
60665		14.5	ok		dungeon										
19920		14.0	ok		zg										
18314		14.0	ok		dungeon										
61588		14.0	ok		rare										
18103		13.5	ok		dungeon										
19905		12.5	ok		zg										
61294		12.0	ok		kara10										
13345		12.0	ok		dungeon										
83468		11.0	ok		dungeon										
13096		10.5	ok		rare										
60389		10.0	ok		rare										
61262		9.5	ok		kara10										
13283		9.5	ok		dungeon										
60005		9.0	pvp		pvp	p									
18022		9.0	ok		dungeon										
60798		8.0	ok		dungeon										
60793		7.5	ok		dungeon										
22326		7.5	ok		dungeon										
60459		6.0	ok		dungeon										
56093		6.0	ok		crafted										
60505		5.5	ok		dungeon										
18398		5.5	ok		rep										
60725		5.0	ok		rep										
58222		5.0	ok		rep										
17045		5.0	ok		dungeon										
18684		3.5	ok		dungeon										
19434		3.0	ok		bwl										
61034		3.0	ok		dungeon										
50189		1.5	ok		dungeon										
60739		1.5	ok		dungeon										
60334		1.5	ok		dungeon										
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
12930		29.0	ok		dungeon										
60461		27.0	ok		dungeon										
61450		26.0	ok		kara10										
61014		23.0	ok		dungeon										
11819		22.0	ok		dungeon										
55135		21.0	ok		dungeon										
60464		21.0	ok		dungeon										
81364		21.0	ok		rare										
60501		18.0	ok		dungeon										
18371		16.5	ok		dungeon										
58254		15.5	ok		rep										
61299		12.0	ok		kara10										
13968		12.0	ok		dungeon										
60551		12.0	ok		dungeon										
11832		12.0	ok		dungeon										
60809		9.5	ok		dungeon										
55363		6.0	ok		crafted										
60559		6.0	ok		dungeon										
61564		5.0	ok		dungeon										
19950		0.0	ok		zg										
18820		0.0	ok		mc										
22678		0.0	ok		rep										
#R
#S	2H Weapon	1
22589		178.0	ok		dungeon										
22630		176.5	ok		dungeon										
33075		163.0	ok		bwl										
19356		119.5	ok		bwl										
33148		109.0	ok		rep										
19355		104.5	ok		bwl										
61454		103.5	ok		kara10										
33152		100.0	ok		ony										
55060		92.0	ok		rep										
18842		83.0	ok		mc										
19909		73.0	ok		zg										
17113		72.0	ok		world										
61567		72.0	ok		dungeon										
22406		72.0	ok		dungeon										
20069		70.0	ok	A	pvp										
20220		70.0	ok	H	pvp										
55366		59.0	ok		crafted										
11932		58.0	ok		dungeon										
80542		56.5	ok		rep										
80642		56.5	ok		rep										
19884		53.0	ok		zg										
55365		51.5	ok		crafted										
22394		49.0	ok		dungeon										
83471		47.5	ok		dungeon										
23124		43.5	ok		dungeon										
20258		40.0	ok		zg										
80541		39.5	ok		rep										
80641		39.5	ok		rep										
18534		39.5	ok		dungeon										
61031		39.0	ok		dungeon										
20654		38.5	ok		rep										
19566		37.0	pvp		pvp	p									
19570		37.0	pvp		pvp	p									
60418		35.0	ok		dungeon										
22335		35.0	ok		dungeon										
60347		34.0	ok		dungeon										
61264		30.0	ok		kara10										
22631		27.5	ok		dungeon										
22632		27.5	ok		dungeon										
13161		26.5	ok		dungeon										
18311		25.0	ok		dungeon										
60383		24.0	ok		rare										
13000		23.5	ok		rare										
19101		23.0	ok		rep										
19102		23.0	ok		rep										
60546		21.0	ok		dungeon										
15854		20.5	ok		dungeon										
13249		20.0	ok		dungeon										
13937		10.0	ok		dungeon										
60333		10.0	ok		dungeon										
12532		8.5	ok		dungeon										
81375		8.0	ok		rare										
#R
#S	1H Weapon	1
19360		97.0	ok		bwl										
19347		78.5	ok		bwl										
19890		61.5	ok		zg										
17070		57.0	ok		world										
20070		46.0	ok	A	pvp										
20214		46.0	ok	H	pvp										
17105		45.5	ok		mc										
19965		40.0	ok		zg										
19903		40.0	ok		zg										
18878		36.5	ok		mc										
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
2243		11.5	ok		rare										
18491		10.0	ok		dungeon										
13028		6.0	ok		rare										
81360		6.0	ok		rare										
11922		6.0	ok		dungeon										
61022		3.0	ok		dungeon										
61566		3.0	ok		dungeon										
22266		2.5	ok		dungeon										
#R
#S	Off-hand	1
19312		52.0	ok		rep										
19366		40.0	ok		bwl										
18523		37.0	ok		dungeon										
21185		35.0	ok		rep										
80540		34.5	ok		rep										
80640		34.5	ok		rep										
22319		34.5	ok		dungeon										
19142		33.0	ok		mc										
19315		33.0	ok		rep										
55362		30.0	ok		rep										
11928		29.5	ok		dungeon										
83261		28.5	ok		rare										
55038		28.5	ok		rep										
19922		28.0	ok		zg										
61268		28.0	ok		kara10										
55361		25.5	ok		crafted										
19891		23.5	ok		zg										
60417		23.5	ok		dungeon										
80539		23.0	ok		rep										
80639		23.0	ok		rep										
22253		21.5	ok		dungeon										
23156		15.5	ok		dungeon										
22329		15.0	ok		dungeon										
17067		13.0	ok		ony										
13353		12.5	ok		dungeon										
18536		12.5	ok		dungeon										
60803		12.0	ok		dungeon										
15805		11.0	ok		dungeon										
81125		10.5	ok		dungeon										
4696		10.5	ok		rare										
18695		10.0	ok		dungeon										
13385		8.0	ok		dungeon										
13261		8.0	ok		dungeon										
61025		6.0	ok		dungeon										
83453		6.0	ok		dungeon										
19308		4.5	ok		rep										
19310		4.5	ok		rep										
58213		4.0	ok		mc										
60387		4.0	ok		rare										
11935		2.0	ok		dungeon										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	Mana Regen +4/Stamina +10/Healing Spells +24	30.0	ok			MP5:4|Stamina:10|Healing:24
	Healing and Spell Damage +12	12.0	ok			SpellPower:12
#G	Neck/Ring
	Healing +12	12.0	ok			Healing:12
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	12.0	ok			Haste:2
	+18 Spell Damage and Healing	18.0	ok			SpellPower:18
	+33 Healing Spells	33.0	ok			Healing:33
#G	Cloak
	Armor +70		ok			Armor:70
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	3.0	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Reinforced Armor +24/+3 Stamina		ok			Armor:24|Stamina:3
#G	Wrists
	Healing Spells +24	24.0	ok			Healing:24
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Waist
	Healing +8	8.0	ok			Healing:8
	+4 Intellect	2.0	ok			Intellect:4
#G	Legs
	Mana Regen +4/Stamina +10/Healing Spells +24	30.0	ok			MP5:4|Stamina:10|Healing:24
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Healing Spells +55	55.0	ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
  { key = "c3", name = "Shadow", host = "bal", w = { ["SpellPower"] = 1, ["SpellDmg"] = 1, ["Shadow"] = 1, ["Intellect"] = 0.145, ["SpellHit"] = 5.51, ["SpellCrit"] = 5.99, ["Haste"] = 1.65 }, wsrc = "wowsims-turtle shadow priest default weights (estimated, pinned for review); Intellect ÷ 1.1 to take out Kings (rule 22, estimated, 10 Dec)", sheet = [[
#S	Head	1
19375		50.46	ok		bwl										
47206		45.18	ok		bwl										
19886		42.45	ok		zg										
47198		38.61	ok		mc										
22267		36.12	ok		dungeon										
83428		33.76	pvp		pvp	p									
56064		32.99	ok		dungeon										
18727		31.16	ok		dungeon										
61187		30.48	ok		kara10										
60419		30.03	ok		dungeon										
61701		30.0	ok		dungeon										
83472		30.0	ok		dungeon										
16921		28.92	ok		ony										
56060		28.9	ok		mc										
61252		28.16	ok		kara10										
22080		26.46	ok		dungeon										
55518		22.03	ok		crafted										
60724		21.36	ok		rep										
22225		20.18	ok		dungeon										
22757		18.0	ok		rep										
13390		17.63	ok		dungeon										
19999		17.01	ok		rep										
16813		15.92	ok		mc										
33008		14.21	ok		bwl										
33000		8.6	ok		mc										
18526		8.6	ok		dungeon										
80850		8.6	ok		rep										
60540		8.41	ok		dungeon										
60408		8.16	ok		dungeon										
82950		8.16	ok		dungeon										
16686		4.35	ok		dungeon										
12604		4.06	ok		dungeon										
11839		3.91	ok		dungeon										
16693		3.48	ok		dungeon										
14140		3.34	ok		crafted										
16698		3.34	ok		dungeon										
13986		2.9	ok		dungeon										
58226		2.61	ok		rep										
22720		2.17	ok		zg										
83451		2.17	ok		dungeon										
22302		2.17	ok		dungeon										
19132		2.03	ok		world										
3075		1.45	ok		rare										
#R
#S	Neck	1
18814		35.02	ok		mc										
19923		22.0	ok		zg										
19426		22.0	ok		rep										
23125		22.0	ok		dungeon										
22657		21.6	ok		rep										
55496		21.45	ok		world										
18691		21.02	ok		dungeon										
17109		19.1	ok		mc										
61703		17.16	ok		dungeon										
22403		15.67	ok		dungeon										
1443		13.61	ok		rare										
61043		13.0	ok		dungeon										
18728		13.0	ok		dungeon										
60735		12.02	ok		dungeon										
81374		9.89	ok		rare										
61012		9.16	ok		rep										
19876		9.05	ok		zg										
58221		8.02	ok		rep										
60412		7.73	ok		dungeon										
60996		7.64	ok		dungeon										
18317		7.01	ok		dungeon										
12103		6.82	ok		dungeon										
56072		3.3	ok		crafted										
19371		2.61	ok		bwl										
14558		2.03	ok		rare										
13141		2.03	ok		dungeon										
60463		1.74	ok		dungeon										
19885		1.6	ok		zg										
60997		1.65	ok		dungeon										
61015		1.45	ok		dungeon										
61029		1.45	ok		dungeon										
18397		1.45	ok		dungeon										
19096		1.45	ok	H	rep										
19098		1.45	ok	A	rep										
22327		1.31	ok		dungeon										
51045		1.31	ok		dungeon										
60497		1.16	ok		dungeon										
83274		1.16	ok		rare										
20685		0.87	ok		rep										
18289		0.87	ok		dungeon										
13960		0.73	ok		dungeon										
18678		0.73	ok		rep										
33143		0.73	ok		rep										
#R
#S	Shoulders	1
19370		36.47	ok		bwl										
47207		30.05	ok		bwl										
84601		27.65	ok		rep										
83464		26.61	ok		dungeon										
47199		25.12	ok		mc										
20061		22.47	ok	A	pvp										
20176		22.47	ok	H	pvp										
18681		22.32	ok		dungeon										
83427		20.03	pvp		pvp	p									
61027		19.16	ok		dungeon										
22082		17.88	ok		dungeon										
16924		17.63	ok		bwl										
16980		18.0	ok		rep										
19059		15.0	ok		rep										
22412		14.61	ok		dungeon										
14538		14.31	ok		dungeon										
13013		13.9	ok		rare										
55519		14.0	ok		crafted										
16816		12.34	ok		mc										
13185		10.47	ok		dungeon										
33009		8.56	ok		bwl										
33001		8.6	ok		mc										
83448		8.41	ok		dungeon										
18720		8.31	ok		dungeon										
22758		7.0	ok		rep										
20686		5.51	ok		rep										
19841		3.48	ok		zg										
13374		3.19	ok		dungeon										
16689		3.19	ok		dungeon										
16695		3.05	ok		dungeon										
19050		2.47	ok		rep										
14139		2.47	ok		crafted										
16701		2.17	ok		dungeon										
11782		1.74	ok		dungeon										
14633		1.6	ok		dungeon										
22305		1.6	ok		dungeon										
22405		1.6	ok		dungeon										
51047		1.16	ok		dungeon										
#R
#S	Cloak	1
19378		36.03	ok		bwl										
19857		29.96	ok		zg										
22711		23.87	ok		zg										
60409		23.0	ok		dungeon										
17078		22.47	ok		ony										
58208		21.99	ok		mc										
18811		20.96	ok		mc										
20697		20.58	ok		rare										
51048		19.58	ok		dungeon										
58224		18.99	ok		rep										
50430		17.45	ok		dungeon										
55056		16.51	ok		rep										
83465		16.0	ok		dungeon										
61593		15.0	ok		dungeon										
61544		14.73	ok		rare										
19085		14.0	ok	H	rep										
19086		14.0	ok	A	rep										
80506		13.31	ok		rep										
80606		13.31	ok		rep										
18509		11.5	ok		dungeon										
83456		7.44	ok		dungeon										
18496		7.44	ok		dungeon										
22330		7.11	ok		dungeon										
20218		7.15	ok		dungeon										
60549		5.99	ok		dungeon										
20691		2.67	ok		rep										
13376		2.32	ok		dungeon										
19430		1.88	ok		bwl										
18208		1.88	ok		world										
12968		1.74	ok		dungeon										
33129		1.6	ok		rep										
60500		1.6	ok		dungeon										
18389		1.6	ok		dungeon										
18510		1.45	ok		dungeon										
81373		1.16	ok		rare										
18743		1.01	ok		dungeon										
19870		0.87	ok		zg										
81122		0.87	ok		dungeon										
17061		0.73	ok		dungeon										
#R
#S	Chest	1
65003		45.51	ok		world										
61284		42.83	ok		kara10										
14136		41.74	ok		crafted										
47208		38.99	ok		bwl										
83426		38.1	pvp		pvp	p									
19145		37.16	ok		mc										
47200		36.19	ok		mc										
19682		34.39	ok		rep										
21183		34.18	ok		rep										
16923		33.92	ok		bwl										
22083		32.31	ok		dungeon										
19156		32.0	ok		rep										
18385		28.89	ok		dungeon										
80512		28.83	ok		rep										
80612		28.83	ok		rep										
60542		28.59	ok		dungeon										
19399		27.19	ok		bwl										
20032		25.34	ok		zg										
55520		23.98	ok		crafted										
13314		22.9	ok		dungeon										
33077		22.0	ok		bwl										
61269		22.0	ok		kara10										
22652		21.0	ok		crafted										
11924		19.74	ok		dungeon										
13388		17.9	ok		dungeon										
16815		15.92	ok		mc										
60425		14.69	ok		dungeon										
22756		12.0	ok		rep										
14626		9.74	ok		dungeon										
33010		9.47	ok		bwl										
33002		8.7	ok		mc										
16688		4.5	ok		dungeon										
58237		3.62	ok		mc										
16690		3.48	ok		dungeon										
16700		3.05	ok		dungeon										
55052		2.9	ok		rep										
14138		2.9	ok		crafted										
18486		2.61	ok		dungeon										
12462		2.47	ok		dungeon										
22301		2.17	ok		dungeon										
18532		1.88	ok		dungeon										
61002		1.74	ok		rep										
60794		1.74	ok		dungeon										
10806		1.6	ok		dungeon										
61250		1.45	ok		kara10										
13346		0.73	ok		dungeon										
#R
#S	Wrists	1
19374		31.96	ok		bwl										
21186		26.51	ok		rep										
19595		23.31	pvp		pvp	p									
47209		21.32	ok		bwl										
19596		20.87	pvp		pvp	p									
47201		19.03	ok		mc										
18263		18.0	ok		mc										
16926		16.88	ok		bwl										
56096		16.87	ok		dungeon										
16819		15.03	ok		mc										
22079		14.31	ok		dungeon										
83425		13.45	pvp		pvp	p									
18497		13.45	ok		dungeon										
55036		13.16	ok		rep										
61282		12.45	ok		kara10										
22655		12.0	ok		crafted										
33011		8.31	ok		bwl										
19135		7.88	ok		world										
61362		4.31	ok		crafted										
13107		2.47	ok		rare										
16683		2.17	ok		dungeon										
11962		2.17	ok		dungeon										
33003		2.03	ok		mc										
12626		2.03	ok		dungeon										
22667		1.6	ok		rep										
14629		1.6	ok		dungeon										
19843		1.6	ok		zg										
60548		1.6	ok		dungeon										
33124		1.45	ok		rep										
16697		1.45	ok		dungeon										
16703		1.45	ok		dungeon										
23129		1.31	ok		dungeon										
61245		1.16	ok		kara10										
22313		1.16	ok		dungeon										
13958		1.01	ok		dungeon										
#R
#S	Gloves	1
19407		45.32	ok		bwl										
18407		33.0	ok		dungeon										
60907		30.0	ok		rep										
47210		28.98	ok		bwl										
47202		28.83	ok		mc										
13253		26.87	ok		dungeon										
61363		26.02	ok		crafted										
19929		25.96	ok		zg										
14146		25.43	ok		crafted										
16920		23.89	ok		bwl										
61283		23.59	ok		kara10										
80515		22.45	ok		rep										
80615		22.45	ok		rep										
23128		22.03	ok		dungeon										
22081		18.69	ok		dungeon										
33127		18.51	ok		rep										
83421		18.31	pvp		pvp	p									
22256		17.6	ok		dungeon										
16979		16.0	ok		rep										
22654		15.0	ok		crafted										
33012		14.45	ok		bwl										
61186		14.33	ok		kara10										
18808		13.77	ok		mc										
16812		13.18	ok		mc										
18387		8.16	ok		dungeon										
33004		7.83	ok		mc										
18369		7.44	ok		dungeon										
19369		2.9	ok		bwl										
18409		2.61	ok		dungeon										
18730		2.17	ok		dungeon										
16684		2.03	ok		dungeon										
12554		1.88	ok		dungeon										
61298		1.74	ok		kara10										
18693		1.74	ok		dungeon										
22304		1.6	ok		dungeon										
60424		1.45	ok		dungeon										
16692		1.45	ok		dungeon										
18408		1.31	ok		dungeon										
16705		1.31	ok		dungeon										
13181		1.31	ok		dungeon										
61040		0.0	ok		dungeon										
#R
#S	Waist	1
19400		36.74	ok		bwl										
19136		33.31	ok		mc										
18809		33.0	ok		mc										
22716		30.02	ok		zg										
47211		26.48	ok		bwl										
47203		25.47	ok		mc										
19388		24.92	ok		bwl										
61288		24.96	ok		kara10										
20047		24.86	ok	A	pvp										
20163		24.86	ok	H	pvp										
60626		24.31	ok		dungeon										
18405		21.62	ok		dungeon										
22078		21.4	ok		dungeon										
80514		20.32	ok		rep										
80614		20.32	ok		rep										
19090		19.45	ok	H	rep										
19094		19.45	ok	A	rep										
16925		17.77	ok		bwl										
81017		17.0	ok		dungeon										
83420		15.6	pvp		pvp	p									
18740		12.74	ok		dungeon										
16817		12.19	ok		mc										
12589		11.61	ok		dungeon										
33013		8.99	ok		bwl										
33005		8.46	ok		mc										
61568		8.31	ok		dungeon										
13956		8.27	ok		dungeon										
16685		3.05	ok		dungeon										
19842		2.9	ok		zg										
16696		2.9	ok		dungeon										
60386		2.76	ok		rare										
20217		2.47	ok		zg										
13403		2.47	ok		dungeon										
16702		2.47	ok		dungeon										
19047		2.47	ok		rep										
58218		2.47	ok		rep										
23126		2.03	ok		dungeon										
22306		1.6	ok		dungeon										
11807		1.45	ok		dungeon										
61254		1.31	ok		kara10										
60909		1.31	ok		rep										
18327		1.31	ok		dungeon										
#R
#S	Legs	1
19133		64.0	ok		world										
22747		43.02	pvp	H	pvp	p									
22752		43.02	pvp	A	pvp	p									
19165		43.0	ok		rep										
47212		42.47	ok		bwl										
61285		39.82	ok		kara10										
22342		36.32	ok		dungeon										
61033		36.03	ok		dungeon										
13170		35.16	ok		dungeon										
19683		33.69	ok		rep										
61361		32.05	ok		crafted										
22085		31.83	ok		dungeon										
80516		31.61	ok		rep										
80616		31.61	ok		rep										
19895		30.9	ok		zg										
47204		30.05	ok		mc										
16922		27.05	ok		mc										
83423		24.89	pvp		pvp	p									
55521		24.0	ok		crafted										
12965		21.32	ok		dungeon										
18745		16.76	ok		dungeon										
16814		15.48	ok		mc										
33014		9.47	ok		bwl										
33006		9.04	ok		mc										
19385		7.73	ok		bwl										
20674		5.99	ok		rep										
61256		3.68	ok		kara10										
18545		3.48	ok		world										
60667		3.48	ok		dungeon										
13389		2.9	ok		dungeon										
14577		2.9	ok		dungeon										
16687		2.9	ok		dungeon										
18386		2.9	ok		dungeon										
14632		2.61	ok		dungeon										
10807		2.61	ok		dungeon										
22303		2.17	ok		dungeon										
16694		2.17	ok		dungeon										
19899		2.03	ok		zg										
18872		2.03	ok		mc										
16699		2.03	ok		dungeon										
14137		2.03	ok		crafted										
11929		1.74	ok		dungeon										
51025		1.74	ok		rare										
11841		1.01	ok		dungeon										
#R
#S	Boots	1
19131		33.45	ok		world										
19897		31.74	ok		zg										
47213		30.4	ok		bwl										
65035		30.0	ok		dungeon										
61281		29.4	ok		kara10										
18735		28.31	ok		dungeon										
47205		26.54	ok		mc										
81370		25.45	ok		rare										
80513		24.32	ok		rep										
80613		24.32	ok		rep										
19684		24.03	ok		rep										
11822		23.31	ok		dungeon										
83424		20.6	pvp		pvp	p									
16919		20.47	ok		bwl										
60430		20.32	ok		dungeon										
18102		20.32	ok		dungeon										
20054		19.16	ok	A	pvp										
20159		19.16	ok	H	pvp										
13101		14.6	ok		rare										
22084		13.89	ok		dungeon										
16811		13.61	ok		mc										
81261		13.32	ok		mc										
19056		13.0	ok		rep										
14631		12.45	ok		dungeon										
13391		9.18	ok		dungeon										
22231		8.12	ok		dungeon										
19438		7.25	ok		bwl										
83266		6.31	ok		rare										
33015		3.53	ok		bwl										
19391		2.47	ok		bwl										
60411		2.32	ok		dungeon										
33007		2.03	ok		mc										
50190		2.03	ok		dungeon										
16682		2.03	ok		dungeon										
15802		2.03	ok		crafted										
18697		2.03	ok		dungeon										
61297		1.88	ok		kara10										
13282		1.88	ok		dungeon										
19437		1.74	ok		bwl										
60728		1.74	ok		rep										
22247		1.74	ok		dungeon										
18507		1.74	ok		dungeon										
61056		1.6	ok		dungeon										
22311		1.6	ok		dungeon										
16691		1.45	ok		dungeon										
16704		1.31	ok		dungeon										
22245		1.31	ok		dungeon										
18295		0.87	ok		dungeon										
#R
#S	Rings	2
19434		33.87	ok		bwl										
19147		33.0	ok		mc										
19403		28.25	ok		bwl										
56031		25.99	ok		kara10										
20682		25.6	ok		rep										
22721		25.3	ok		zg										
18403		25.15	ok		ony										
60622		22.96	ok		dungeon										
81379		21.87	ok		rare										
22339		21.51	ok		dungeon										
17110		20.6	ok		mc										
19397		20.65	ok		bwl										
83468		20.44	ok		dungeon										
56059		20.32	ok		crafted										
61004		20.38	ok		rep										
56032		20.3	ok		mc										
61588		19.51	ok		rare										
61032		19.16	ok		dungeon										
13001		19.02	ok		rare										
12543		19.02	ok		dungeon										
12545		19.02	ok		dungeon										
61251		18.52	ok		kara10										
19893		17.96	ok		zg										
22433		16.99	ok		dungeon										
19518		16.0	pvp		pvp	p									
19522		16.0	pvp		pvp	p									
19138		15.34	ok		mc										
55503		15.0	ok		world										
60367		13.73	pvp		pvp	p									
13392		12.44	ok		dungeon										
60665		12.02	ok		dungeon										
61294		12.0	ok		kara10										
60415		11.0	ok		dungeon										
60005		9.0	pvp		pvp	p									
18543		7.88	ok		world										
19905		7.4	ok		zg										
60389		7.15	ok		rare										
21179		7.15	ok		rep										
58222		6.96	ok		rep										
18103		5.99	ok		dungeon										
13345		2.47	ok		dungeon										
56066		2.32	ok		dungeon										
19140		1.74	ok		mc										
19863		1.74	ok		zg										
60459		1.74	ok		dungeon										
18395		1.74	ok		dungeon										
13283		1.74	ok		dungeon										
60505		1.6	ok		dungeon										
55360		1.6	ok		crafted										
19382		1.45	ok		bwl										
60725		1.45	ok		rep										
19920		1.45	ok		zg										
22681		1.45	ok		rep										
61262		1.45	ok		kara10										
18022		1.45	ok		dungeon										
17045		1.45	ok		dungeon										
13096		1.45	ok		rare										
18314		1.45	ok		dungeon										
60793		1.16	ok		dungeon										
22257		1.16	ok		dungeon										
18398		1.01	ok		rep										
22334		1.01	ok		dungeon										
18684		1.01	ok		dungeon										
61034		0.87	ok		dungeon										
22326		0.87	ok		dungeon										
60368		0.73	pvp		pvp	p									
83460		0.0	ok		dungeon										
#R
#S	Trinkets	2
19379		55.02	ok		bwl										
83563		32.0	ok		rep										
61450		31.51	ok		kara10										
55501		30.0	ok		world										
61700		30.0	ok		dungeon										
12930		29.0	ok		dungeon										
61014		28.51	ok		dungeon										
60461		22.64	ok		dungeon										
60464		22.16	ok		dungeon										
81364		17.45	ok		rare										
60551		17.49	ok		dungeon										
61564		12.47	ok		dungeon										
11832		12.0	ok		dungeon										
13968		11.98	ok		dungeon										
61563		5.51	ok		dungeon										
60501		4.95	ok		dungeon										
61299		3.3	ok		kara10										
17064		2.32	ok		ony										
55363		1.65	ok		crafted										
60559		1.65	ok		dungeon										
19950		0.0	ok		zg										
61451		0.0	ok		kara10										
18820		0.0	ok		mc										
22678		0.0	ok		rep										
#R
#S	2H Weapon	1
22630		166.19	ok		dungeon										
22589		165.66	ok		dungeon										
19356		100.19	ok		bwl										
19355		90.15	ok		bwl										
33152		90.05	ok		ony										
20069		66.43	ok	A	pvp										
20220		66.43	ok	H	pvp										
18842		63.92	ok		mc										
17113		46.9	ok		world										
55365		41.99	ok		crafted										
19884		39.47	ok		zg										
22335		36.96	ok		dungeon										
23124		36.44	ok		dungeon										
61031		36.25	ok		dungeon										
20654		35.31	ok		rep										
20258		34.32	ok		zg										
19566		33.45	pvp		pvp	p									
19570		33.45	pvp		pvp	p									
80541		32.1	ok		rep										
80641		32.1	ok		rep										
18534		31.02	ok		dungeon										
61264		30.0	ok		kara10										
60418		26.03	ok		dungeon										
13161		17.63	ok		dungeon										
19101		17.32	ok		rep										
19102		17.32	ok		rep										
60347		15.12	ok		dungeon										
55366		8.31	ok		crafted										
13249		4.35	ok		dungeon										
22631		4.06	ok		dungeon										
22632		4.06	ok		dungeon										
60383		3.91	ok		rare										
13000		3.62	ok		rare										
61454		3.34	ok		kara10										
33148		2.9	ok		rep										
60333		2.9	ok		dungeon										
19909		2.76	ok		zg										
33075		2.61	ok		bwl										
83471		2.61	ok		dungeon										
18311		2.61	ok		dungeon										
12532		2.47	ok		dungeon										
55060		2.32	ok		rep										
81375		2.32	ok		rare										
61567		2.17	ok		dungeon										
22394		2.17	ok		dungeon										
80542		1.74	ok		rep										
80642		1.74	ok		rep										
15854		1.74	ok		dungeon										
60546		1.6	ok		dungeon										
#R
#S	1H Weapon	1
19360		86.61	ok		bwl										
19347		66.47	ok		bwl										
17070		47.44	ok		world										
20070		45.99	ok	A	pvp										
20214		45.99	ok	H	pvp										
17105		34.45	ok		mc										
18878		26.12	ok		mc										
19903		25.16	ok		zg										
22688		20.16	ok		rep										
20720		19.0	ok		rare										
13349		19.0	ok		dungeon										
18372		19.0	ok		dungeon										
13964		15.16	ok		dungeon										
18048		14.73	ok		dungeon										
18321		14.73	ok		dungeon										
60696		13.31	ok		dungeon										
80529		13.02	ok		rep										
80629		13.02	ok		rep										
13360		9.45	ok		dungeon										
19890		7.3	ok		zg										
11922		6.0	ok		dungeon										
81360		5.99	ok		rare										
2243		1.88	ok		rare										
22713		1.16	ok		zg										
61566		0.87	ok		dungeon										
20666		0.87	ok		rep										
18491		0.87	ok		dungeon										
22266		0.73	ok		dungeon										
80532		0.58	ok		rep										
80632		0.58	ok		rep										
#R
#S	Off-hand	1
19366		35.74	ok		bwl										
19309		34.0	ok		rep										
19315		33.0	ok		rep										
19142		30.16	ok		mc										
19891		25.1	ok		zg										
61268		25.15	ok		kara10										
55361		21.6	ok		crafted										
22329		20.5	ok		dungeon										
22253		19.02	ok		dungeon										
80539		16.45	ok		rep										
80639		16.45	ok		rep										
60417		16.16	ok		dungeon										
60803		14.73	ok		dungeon										
58213		12.18	ok		mc										
23156		10.89	ok		dungeon										
19922		5.99	ok		zg										
60387		5.51	ok		rare										
18695		2.47	ok		dungeon										
13261		2.32	ok		dungeon										
17067		2.17	ok		ony										
13353		2.17	ok		dungeon										
80540		1.74	ok		rep										
80640		1.74	ok		rep										
83453		1.74	ok		dungeon										
15805		1.6	ok		dungeon										
83261		1.45	ok		rare										
21185		1.45	ok		rep										
19310		1.31	ok		rep										
55038		1.31	ok		rep										
13385		1.16	ok		dungeon										
81125		1.16	ok		dungeon										
18536		1.01	ok		dungeon										
55362		0.87	ok		rep										
22319		0.73	ok		dungeon										
11928		0.73	ok		dungeon										
4696		0.73	ok		rare										
#R
#S	Ranged	1
#R
]], ench = [[
#G	Head
	Mana Regen +4/Stamina +10/Healing Spells +24		ok			MP5:4|Stamina:10|Healing:24
	Healing and Spell Damage +12	12.0	ok			SpellPower:12
#G	Neck/Ring
	Healing +12		ok			Healing:12
	Spell Damage +5	5.0	ok			SpellPower:5
#G	Shoulders
	+2% Haste	3.3	ok			Haste:2
	+18 Spell Damage and Healing	18.0	ok			SpellPower:18
	+33 Healing Spells		ok			Healing:33
#G	Cloak
	Armor +70		ok			Armor:70
	+5 All Resistances		ok			
#G	Chest
	All Stats +3	0.43	ok			Strength:3|Agility:3|Stamina:3|Intellect:3|Spirit:3
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Reinforced Armor +24/+3 Stamina		ok			Armor:24|Stamina:3
#G	Wrists
	Healing Spells +24		ok			Healing:24
	Spell Damage +12	12.0	ok			SpellPower:12
#G	Gloves
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Waist
	Healing +8		ok			Healing:8
	+4 Intellect	0.58	ok			Intellect:4
#G	Legs
	Mana Regen +4/Stamina +10/Healing Spells +24		ok			MP5:4|Stamina:10|Healing:24
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
#G	Boots
	+9 Damage and Healing Spells	9.0	ok			SpellPower:9
	Minor Speed Increase		ok			
#G	2H Weapon
	Healing Spells +55		ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
#G	1H Weapon
	Healing Spells +55		ok			Healing:55
	Spell Damage +30	30.0	ok			SpellPower:30
]] },
}, sets = [[
#X	c_attire_of_prophecy	Attire of Prophecy	T1		3,5,8	8	T	mc
#I	33000		Head	
#I	33001		Shoulder	
#I	33002		Chest	
#I	33004		Hands	
#I	33005		Waist	
#I	33006		Legs	
#I	33007		Feet	
#X	c_attire_of_transcendence	Attire of Transcendence	T2		3,5,8	8	T	bwl
#I	33009		Shoulder	
#I	33010		Chest	
#I	33011		Wrist	
#I	33012		Hands	
#I	33013		Waist	
#I	33014		Legs	
#I	33015		Feet	
#X	c_bloody_gladiator_s_regalia	Bloody Gladiator's Regalia	PvP		2,4,6,8	8	T	pvp
#I	83428		Head	
#I	83427		Shoulder	
#I	83426		Chest	
#I	83425		Wrist	
#I	83420		Waist	
#I	83424		Feet	
#I	83423		Legs	
#I	83421		Hands	
#X	c_confessor_s_raiment	Confessor's Raiment	ZG		2,3,5	5	T	zg
#I	19958		Trinket	
#I	19843		Wrist	
#I	19842		Waist	
#I	19841		Shoulder	
#X	c_dreadmist_raiment	Dreadmist Raiment	Dungeon		2,4,6,8	8	T	dungeon
#I	16705		Hands	
#X	c_dreamthread_regalia	Dreamthread Regalia	Crafted		2,4	4	T	crafted
#I	61360		Shoulder	
#I	61361		Legs	
#I	61362		Wrist	
#I	61363		Hands	
#X	c_finery_of_infinite_wisdom	Finery of Infinite Wisdom	AQ20		2,3	3		aq20
#I	21411		Finger	
#I	21412		Back	
#X	c_flarecore_regalia	Flarecore Regalia	Crafted		2,4,6	6	T	crafted
#I	16979		Hands	
#I	19165		Legs	
#I	16980		Shoulder	
#I	19156		Chest	
#I	18263		Wrist	
#I	65035		Feet	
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
#X	c_possessions_of_the_lost	Possessions of the Lost	Dungeon		3	4	T	dungeon
#I	60790		Neck	
#I	60809		Trinket	
#I	60798		Finger	
#X	c_prayer_of_the_primal	Prayer of the Primal	ZG		2	2	T	zg
#I	19920		Finger	
#X	c_regalia_of_prophecy	Regalia of Prophecy	T1		3,5,8	8	T	mc
#I	47198		Head	
#I	47199		Shoulder	
#I	47200		Chest	
#I	47201		Wrist	
#I	47202		Hands	
#I	47203		Waist	
#I	47204		Legs	
#I	47205		Feet	
#X	c_regalia_of_transcendence	Regalia of Transcendence	T2		3,5,8	8	T	bwl
#I	47206		Head	
#I	47207		Shoulder	
#I	47208		Chest	
#I	47209		Wrist	
#I	47210		Hands	
#I	47211		Waist	
#I	47212		Legs	
#I	47213		Feet	
#X	c_regalia_of_undead_cleansing	Regalia of Undead Cleansing	Not out		3	3		soon
#I	23091		Wrist	
#X	c_regalia_of_the_oracle	Regalia of the Oracle	AQ40		3,5	5		aq40
#I	21349		Feet	
#I	21350		Shoulder	
#I	21352		Legs	
#I	21351		Chest	
#X	c_the_defiler_s_intent	The Defiler's Intent	PvP		2,3	3	T	pvp
#I	20176		Shoulder	
#I	20159		Feet	
#I	20163		Waist	
#X	c_the_highlander_s_intent	The Highlander's Intent	PvP		2,3	3	T	pvp
#I	20054		Feet	
#I	20061		Shoulder	
#X	c_vestments_of_faith	Vestments of Faith	T3		2,4,6,8	9		naxx
#I	22518		Waist	
#I	22519		Wrist	
#I	22517		Hands	
#I	22513		Legs	
#I	22512		Chest	
#I	22516		Feet	
#I	22515		Shoulder	
#I	23061		Finger	
#X	c_vestments_of_prophecy	Vestments of Prophecy	T1		3,5,8	8	T	mc
#I	16811		Feet	
#I	16813		Head	
#I	16817		Waist	
#I	16814		Legs	
#I	16816		Shoulder	
#I	16815		Chest	
#I	16819		Wrist	
#X	c_vestments_of_transcendence	Vestments of Transcendence	T2		3,5,8	8	T	bwl
#I	16925		Waist	
#I	16926		Wrist	
#I	16921		Head	
#I	16920		Hands	
#I	16924		Shoulder	
#X	c_vestments_of_the_devout	Vestments of the Devout	Dungeon		2,4,6,8	8	T	dungeon
#I	16696		Waist	
#I	16697		Wrist	
#I	16695		Shoulder	
#I	16694		Legs	
#X	c_vestments_of_the_virtuous	Vestments of the Virtuous	Dungeon		2,4,6,8	8	T	dungeon
#I	22078		Waist	
#I	22080		Head	
#I	22081		Hands	
#I	22082		Shoulder	
#I	22083		Chest	
#I	22084		Feet	
#I	22085		Legs	
#X	c_zanzil_s_concentration	Zanzil's Concentration	ZG		2	2	T	zg
#I	19905		Finger	
]], src = [[
1443	Rare spawn	World drop
2243	Rare spawn	World drop
3075	Rare spawn	World drop
4696	Rare spawn	World drop
10806	Sunken Temple	Sunken Temple
10807	Sunken Temple	Sunken Temple
10808	Sunken Temple	Sunken Temple
10829	Sunken Temple	Sunken Temple
11123	Quest	Quest
11677	Blackrock Depths	Blackrock Depths
11782	Blackrock Depths	Blackrock Depths
11807	Blackrock Depths	Blackrock Depths
11812	Blackrock Depths	Blackrock Depths
11819	Blackrock Depths	Blackrock Depths
11822	Blackrock Depths	Blackrock Depths
11832	Blackrock Depths	Blackrock Depths
11839	Blackrock Depths	Blackrock Depths
11841	Blackrock Depths	Blackrock Depths
11922	Blackrock Depths	Blackrock Depths
11923	Blackrock Depths	Blackrock Depths
11924	Blackrock Depths	Blackrock Depths
11928	Blackrock Depths	Blackrock Depths
11929	Blackrock Depths	Blackrock Depths
11932	Blackrock Depths	Blackrock Depths
11935	Blackrock Depths	Blackrock Depths
11962	Quest	Quest
12059	Quest	Quest
12103	Stratholme	Stratholme
12462	Sunken Temple	Sunken Temple
12532	Blackrock Depths	Blackrock Depths
12543	Quest	Quest
12545	Quest	Quest
12554	Blackrock Depths	Blackrock Depths
12556	Blackrock Depths	Blackrock Depths
12589	UBRS	Upper Blackrock Spire
12604	UBRS	Upper Blackrock Spire
12608	LBRS	Lower Blackrock Spire
12626	LBRS	Lower Blackrock Spire
12929	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12965	UBRS	Upper Blackrock Spire
12967	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
13002	Rare spawn	World drop
13013	Rare spawn	World drop
13028	Rare spawn	World drop
13096	Rare spawn	World drop
13101	Rare spawn	World drop
13107	Rare spawn	World drop
13122	Rare spawn	World drop
13141	UBRS	Upper Blackrock Spire
13161	LBRS	Lower Blackrock Spire
13170	LBRS	Lower Blackrock Spire
13178	LBRS	Lower Blackrock Spire
13181	LBRS	Lower Blackrock Spire
13185	LBRS	Lower Blackrock Spire
13206	LBRS	Lower Blackrock Spire
13249	Quest	Quest
13253	LBRS	Lower Blackrock Spire
13261	LBRS	Lower Blackrock Spire
13282	LBRS	Lower Blackrock Spire
13283	LBRS	Lower Blackrock Spire
13314	Scholomance	Scholomance
13345	Stratholme	Stratholme
13346	Stratholme	Stratholme
13349	Stratholme	Stratholme
13353	Stratholme	Stratholme
13360	Stratholme	Stratholme
13369	Stratholme	Stratholme
13374	Stratholme	Stratholme
13376	Stratholme	Stratholme
13385	Stratholme	Stratholme
13386	Stratholme	Stratholme
13388	Stratholme	Stratholme
13389	Stratholme	Stratholme
13390	Stratholme	Stratholme
13391	Stratholme	Stratholme
13392	Stratholme	Stratholme
13403	Stratholme	Stratholme
13937	Scholomance	Scholomance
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
14154	Crafted	Crafted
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
16811	MC	Molten Core
16812	MC	Molten Core
16813	MC	Molten Core
16814	MC	Molten Core
16815	MC	Molten Core
16816	MC	Molten Core
16817	MC	Molten Core
16819	MC	Molten Core
16919	BWL	Blackwing Lair
16920	BWL	Blackwing Lair
16921	Ony	Onyxia's Lair
16922	MC	Molten Core
16923	BWL	Blackwing Lair
16924	BWL	Blackwing Lair
16925	BWL	Blackwing Lair
16926	BWL	Blackwing Lair
16979	Crafted	Crafted
16980	Crafted	Crafted
17045	Quest	Quest
17061	Stratholme	Stratholme
17064	Ony	Onyxia's Lair
17067	Ony	Onyxia's Lair
17070	Azuregos	World boss
17078	Ony	Onyxia's Lair
17105	MC	Molten Core
17109	MC	Molten Core
17110	MC	Molten Core
17113	Lord Kazzak	World boss
18022	Quest	Quest
18048	UBRS	Upper Blackrock Spire
18102	UBRS	Upper Blackrock Spire
18103	UBRS	Upper Blackrock Spire
18208	Azuregos	World boss
18263	MC	Crafted
18289	Dire Maul (East)	Dire Maul (East)
18295	Dire Maul (East)	Dire Maul (East)
18311	Dire Maul (East)	Dire Maul (East)
18314	Dire Maul (East)	Dire Maul (East)
18317	Dire Maul (East)	Dire Maul (East)
18321	Dire Maul (East)	Dire Maul (East)
18327	Dire Maul (East)	Dire Maul (East)
18369	Quest	Quest
18371	Dire Maul (West)	Dire Maul (West)
18372	Dire Maul (West)	Dire Maul (West)
18385	Dire Maul (West)	Dire Maul (West)
18386	Dire Maul (West)	Dire Maul (West)
18387	Dire Maul (West)	Dire Maul (West)
18389	Dire Maul (West)	Dire Maul (West)
18395	Dire Maul (West)	Dire Maul (West)
18397	Dire Maul (West)	Dire Maul (West)
18398	Hydraxian Waterlords	Reputation
18403	Ony	Quest
18405	Crafted	Crafted
18407	Crafted	Crafted
18408	Crafted	Crafted
18409	Crafted	Crafted
18486	Crafted	Crafted
18491	Quest	Quest
18496	Dire Maul (North)	Dire Maul (North)
18497	Dire Maul (North)	Dire Maul (North)
18507	Dire Maul (North)	Dire Maul (North)
18509	Crafted	Crafted
18510	Crafted	Crafted
18523	Dire Maul (North)	Dire Maul (North)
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
18723	Stratholme	Stratholme
18727	Stratholme	Stratholme
18728	Stratholme	Stratholme
18730	Stratholme	Stratholme
18735	Stratholme	Stratholme
18740	Stratholme	Stratholme
18743	Stratholme	Stratholme
18745	Stratholme	Stratholme
18757	Dire Maul (West)	Dire Maul (West)
18808	MC	Molten Core
18809	MC	Molten Core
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
19308	Stormpike Guard	Reputation
19309	Stormpike Guard	Reputation
19310	Stormpike Guard	Reputation
19312	Stormpike Guard	Reputation
19315	Stormpike Guard	Reputation
19347	BWL	Blackwing Lair
19355	BWL	Blackwing Lair
19356	BWL	Blackwing Lair
19360	BWL	Blackwing Lair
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
19395	BWL	Blackwing Lair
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
19526	Honor	PvP
19530	Honor	PvP
19566	Honor	PvP
19570	Honor	PvP
19595	Honor	PvP
19596	Honor	PvP
19682	Crafted	Crafted
19683	Crafted	Crafted
19684	Crafted	Crafted
19841	ZG	Zul'Gurub
19842	ZG	Zul'Gurub
19843	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
19863	ZG	Zul'Gurub
19870	ZG	Zul'Gurub
19876	ZG	Zul'Gurub
19884	ZG	Zul'Gurub
19885	ZG	Zul'Gurub
19886	ZG	Zul'Gurub
19890	ZG	Zul'Gurub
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
19950	ZG	Quest
19965	ZG	Zul'Gurub
19999	Crafted	Crafted
20032	ZG	Zul'Gurub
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
20537	Crafted	Crafted
20538	Crafted	Crafted
20539	Crafted	Crafted
20654	Abyssal Council	Event
20666	Abyssal Council	Event
20674	Abyssal Council	Event
20682	Abyssal Council	Event
20685	Abyssal Council	Event
20686	Abyssal Council	Event
20691	Abyssal Council	Event
20697	Rare spawn	World drop
20720	Rare spawn	World drop
21179	Cenarion Circle	Reputation
21183	Cenarion Circle	Reputation
21185	Cenarion Circle	Reputation
21186	Cenarion Circle	Reputation
22078	Quest	Quest upgrade
22079	Quest	Quest upgrade
22080	Quest	Quest upgrade
22081	Quest	Quest upgrade
22082	Quest	Quest upgrade
22083	Quest	Quest upgrade
22084	Quest	Quest upgrade
22085	Quest	Quest upgrade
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
22315	Dire Maul (East)	Dire Maul (East)
22319	LBRS	Lower Blackrock Spire
22326	Scholomance	Scholomance
22327	Stratholme	Stratholme
22329	Stratholme	Stratholme
22330	Blackrock Depths	Blackrock Depths
22334	Stratholme	Stratholme
22335	UBRS	Upper Blackrock Spire
22339	UBRS	Upper Blackrock Spire
22342	UBRS	Upper Blackrock Spire
22394	Scholomance	Scholomance
22403	Stratholme	Stratholme
22405	Stratholme	Stratholme
22406	Stratholme	Stratholme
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
22678	Argent Dawn	Reputation
22681	Argent Dawn	Reputation
22688	Argent Dawn	Reputation
22711	ZG	Zul'Gurub
22713	ZG	Zul'Gurub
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
33000	MC	Molten Core
33001	MC	Molten Core
33002	MC	Molten Core
33003	MC	Molten Core
33004	MC	Molten Core
33005	MC	Molten Core
33006	MC	Molten Core
33007	MC	Molten Core
33008	BWL	Blackwing Lair
33009	BWL	Blackwing Lair
33010	BWL	Blackwing Lair
33011	BWL	Blackwing Lair
33012	BWL	Blackwing Lair
33013	BWL	Blackwing Lair
33014	BWL	Blackwing Lair
33015	BWL	Blackwing Lair
33075	BWL	Blackwing Lair
33077	BWL	Blackwing Lair
33124	Earthen Ring	Reputation
33127	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33143	Draenei Exiles	Reputation
33148	Draenei Exiles	Reputation
33152	Ony	Onyxia's Lair
41063	Rare spawn	Rare spawn
47198	MC	Molten Core
47199	MC	Molten Core
47200	MC	Molten Core
47201	MC	Molten Core
47202	MC	Molten Core
47203	MC	Molten Core
47204	MC	Molten Core
47205	MC	Molten Core
47206	BWL	Blackwing Lair
47207	BWL	Blackwing Lair
47208	BWL	Blackwing Lair
47209	BWL	Blackwing Lair
47210	BWL	Blackwing Lair
47211	BWL	Blackwing Lair
47212	BWL	Blackwing Lair
47213	BWL	Blackwing Lair
50189	Karazhan Crypt	Karazhan Crypt
50190	Karazhan Crypt	Karazhan Crypt
50430	The Black Morass	The Black Morass
50431	The Black Morass	The Black Morass
51025	Rare spawn	Rare spawn
51045	Hateforge Quarry	Hateforge Quarry
51047	Hateforge Quarry	Hateforge Quarry
51048	Hateforge Quarry	Hateforge Quarry
55036	Wildhammer Clan	Reputation
55038	Wildhammer Clan	Reputation
55052	Crafted	Crafted
55056	Crafted	Crafted
55060	Crafted	Crafted
55135	Quest	Quest
55360	Crafted	Crafted
55361	Crafted	Crafted
55362	Crafted	Crafted
55363	Crafted	Crafted
55365	Crafted	Crafted
55366	Crafted	Crafted
55368	Crafted	Crafted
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
56093	Crafted	Crafted
56096	Crafted	Crafted
58208	MC	Molten Core
58213	MC	Molten Core
58218	Thorium Brotherhood	Reputation
58221	Thorium Brotherhood	Reputation
58222	Thorium Brotherhood	Reputation
58224	Thorium Brotherhood	Reputation
58226	Argent Dawn	Reputation
58229	Argent Dawn	Reputation
58231	Argent Dawn	Reputation
58237	MC	Molten Core
58254	Shen'dralar	Reputation
60004	Honor	PvP
60005	Honor	PvP
60333	Quest	Quest
60334	Quest	Quest
60347	Quest	Quest
60367	Honor	PvP
60368	Honor	PvP
60383	Rare spawn	Rare spawn
60385	Rare spawn	Rare spawn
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
60420	Stormwind Vault	Stormwind Vault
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
60564	Hateforge Quarry	Hateforge Quarry
60622	Quest	Quest
60626	Quest	Quest
60665	Quest	Quest
60667	Quest	Quest
60696	Quest	Quest
60724	Dalaran	Reputation
60725	Dalaran	Reputation
60728	Dalaran	Reputation
60735	Quest	Quest
60739	Quest	Quest
60790	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60794	Karazhan Crypt	Karazhan Crypt
60798	Karazhan Crypt	Karazhan Crypt
60803	Karazhan Crypt	Karazhan Crypt
60809	Karazhan Crypt	Karazhan Crypt
60907	Crafted	Crafted
60909	Crafted	Crafted
60996	Quest	Quest
60997	Quest	Quest
61002	Wardens of Time	Reputation
61004	Wardens of Time	Reputation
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
61040	The Black Morass	The Black Morass
61043	The Black Morass	The Black Morass
61056	The Black Morass	The Black Morass
61061	The Black Morass	The Black Morass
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
61451	K10	Lower Karazhan Halls
61454	K10	Lower Karazhan Halls
61531	Rare spawn	Rare spawn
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
65003	Crafted	Crafted
65035	Crafted	Crafted
80506	Silvermoon Remnant	Reputation
80512	Silvermoon Remnant	Reputation
80513	Silvermoon Remnant	Reputation
80514	Silvermoon Remnant	Reputation
80515	Silvermoon Remnant	Reputation
80516	Silvermoon Remnant	Reputation
80529	Silvermoon Remnant	Reputation
80532	Silvermoon Remnant	Reputation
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
80632	Revantusk Trolls	Reputation
80639	Revantusk Trolls	Reputation
80640	Revantusk Trolls	Reputation
80641	Revantusk Trolls	Reputation
80642	Revantusk Trolls	Reputation
80843	Elemental Invasion	Event
80850	Elemental Invasion	Event
80853	Elemental Invasion	Event
81017	Stratholme	Stratholme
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
83449	Karazhan Crypt	Karazhan Crypt
83451	Karazhan Crypt	Karazhan Crypt
83453	Karazhan Crypt	Karazhan Crypt
83456	Karazhan Crypt	Karazhan Crypt
83460	Karazhan Crypt	Karazhan Crypt
83464	Karazhan Crypt	Karazhan Crypt
83465	Karazhan Crypt	Karazhan Crypt
83468	Karazhan Crypt	Karazhan Crypt
83471	Karazhan Crypt	Karazhan Crypt
83472	Karazhan Crypt	Karazhan Crypt
83563	Abyssal Council	Event
84601	Wardens of Time	Reputation
]] }
OG_CONS = OG_CONS or {}
OG_CONS.PRIEST = { specs = { c1 = "c1", c2 = "c2", c3 = "c3" }, lists = {
      c1 = {
        { id = "flask", rule = "cOne", items = {
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c1 = "b" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c1 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c1 = "b" }, fx = { Intellect = 25 } },
          { n = "Gizzard Gum", id = 8424, ic = "INV_Misc_Food_30", tag = { c1 = "a" }, fx = { Spirit = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c1 = "b" }, fx = { MP5 = 12 } },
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
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Sweet Watermelon", id = 51718, ic = "inv_misc_food_111", tag = { c1 = "a" }, fx = { Intellect = 10 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c1 = "b" }, fx = { Intellect = 15 } },
          { n = "Kreeg's Stout Beatdown", id = 18284, ic = "INV_Drink_05", tag = { c1 = "a" }, fx = { Intellect = -5, Spirit = 25 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Mana Oil", id = 20748, ic = "INV_Potion_100", tag = { c1 = "b" }, fx = { Healing = 25, MP5 = 12 } },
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
          { n = "Flask of Distilled Wisdom", id = 13511, ic = "inv_potion_120", tag = { c2 = "b" } },
        } },
        { id = "zanza", rule = "cOne", items = {
          { n = "Spirit of Zanza", id = 20079, ic = "INV_Potion_30", tag = { c2 = "b" }, fx = { Spirit = 50, Stamina = 50 } },
        } },
        { id = "blasted", rule = "cOne", items = {
          { n = "Cerebral Cortex Compound", id = 8423, ic = "INV_Potion_119", tag = { c2 = "b" }, fx = { Intellect = 25 } },
          { n = "Gizzard Gum", id = 8424, ic = "INV_Misc_Food_30", tag = { c2 = "a" }, fx = { Spirit = 25 } },
        } },
        { id = "elix", rule = "cStack", items = {
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c2 = "b" }, fx = { MP5 = 12 } },
          { n = "Dreamshard Elixir", id = 61224, ic = "INV_Potion_113", tag = { c2 = "o" }, fx = { SpellCrit = 2, SpellPower = 15 } },
          { n = "Elixir of the Sages", id = 13447, ic = "inv_potion_142", tag = { c2 = "a" }, fx = { Intellect = 18, Spirit = 18 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c2 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c2 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c2 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Fortitude", id = 3825, ic = "INV_Potion_43", tag = { c2 = "o" }, fx = { HP = 120 } },
        } },
        { id = "conc", rule = "cConc", items = {
          { n = "Concoction of the Emerald Mongoose", id = 47410, ic = "inv_blue_gold_elixir_2", tag = { c2 = "a" }, fx = { Agility = 25, SpellCrit = 2, SpellPower = 15 } },
        } },
        { id = "food", rule = "cOne", items = {
          { n = "Empowering Herbal Salad", id = 83309, ic = "INV_Misc_Food_Salad", tag = {  }, fx = { Healing = 24 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = {  }, fx = { MP5 = 8 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Sweet Watermelon", id = 51718, ic = "inv_misc_food_111", tag = { c2 = "a" }, fx = { Intellect = 10 } },
        } },
        { id = "alc", rule = "cOne", items = {
          { n = "Medivh's Merlot Blue", id = 61175, tag = { c2 = "b" }, fx = { Intellect = 15 } },
          { n = "Kreeg's Stout Beatdown", id = 18284, ic = "INV_Drink_05", tag = { c2 = "a" }, fx = { Intellect = -5, Spirit = 25 } },
        } },
        { id = "weap", rule = "cOne", items = {
          { n = "Brilliant Mana Oil", id = 20748, ic = "INV_Potion_100", tag = { c2 = "b" }, fx = { Healing = 25, MP5 = 12 } },
          { n = "Brilliant Wizard Oil", id = 20749, ic = "INV_Potion_105", tag = { c2 = "a" }, fx = { SpellCrit = 1, SpellPower = 36 } },
          { n = "Lesser Mana Oil", id = 20747, ic = "INV_Potion_99", tag = { c2 = "a" }, fx = { MP5 = 8 } },
        } },
        { id = "pot", rule = "cShared", items = {
          { n = "Major Mana Potion", id = 13444, ic = "INV_Potion_76", tag = { c2 = "b" } },
          { n = "Superior Mana Potion", id = 13443, ic = "INV_Potion_74", tag = { c2 = "a" } },
          { n = "Nordanaar Herbal Tea", id = 61675, tag = { c2 = "u" } },
          { n = "Limited Invulnerability Potion", id = 3387, ic = "INV_Potion_121", tag = { c2 = "s" } },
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
          { n = "Mageblood Potion", id = 20007, ic = "INV_Potion_45", tag = { c3 = "n" }, fx = { MP5 = 12 } },
          { n = "Elixir of Greater Intellect", id = 9179, ic = "INV_Potion_124", tag = { c3 = "a" }, fx = { Intellect = 25 } },
          { n = "Juju Guile", id = 12458, ic = "INV_Misc_MonsterScales_13", tag = { c3 = "o" }, fx = { Intellect = 30 } },
          { n = "Scroll of Intellect IV", id = 10308, tag = { c3 = "o" }, fx = { Intellect = 16 } },
          { n = "Elixir of Greater Firepower", id = 21546, ic = "INV_Potion_60", tag = { c3 = "n" }, fx = { Fire = 40 } },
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
          { n = "Danonzo's Tel'Abim Medley", id = 60978, ic = "INV_Misc_Food_73", tag = {  }, fx = { Haste = 2 } },
          { n = "Danonzo's Tel'Abim Delight", id = 60977, ic = "INV_Drink_21", tag = {  }, fx = { SpellDmg = 22 } },
          { n = "Runn Tum Tuber Surprise", id = 18254, ic = "INV_Misc_Food_63", tag = {  }, fx = { Intellect = 10 } },
          { n = "Juicy Striped Melon", ic = "inv_misc_food_22", tag = {  }, fx = { Intellect = 10 } },
          { n = "Nightfin Soup", id = 13931, ic = "INV_Drink_22", tag = { ["@c3"] = "n" }, fx = { MP5 = 8 } },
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
        { id = "extra", rule = "cOne", items = {
          { n = "Gizzard Gum", id = 8424, ic = "INV_Misc_Food_30", tag = { c3 = "a" } },
          { n = "Kreeg's Stout Beatdown", id = 18284, ic = "INV_Drink_05", tag = { c3 = "a" } },
        } },
      },
} }
