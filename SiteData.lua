-- OctoGear site data. Built by ~/octo-logs/tools/build_sitedata.py from the live site, version 1796308267-ebfc. Do not edit.
-- Records are one per line, tab-separated, inside long strings; UI_Data.lua reads them when the window first needs them.
OG_DATA_VERSION = "1796308267-ebfc"
OG_DATA_DATE = 1796308267   -- 03 Dec 2026
OG_DATA = {}
OG_DATA.W = {["cat"] = {["AP"] = 1, ["Strength"] = 2.64, ["Agility"] = 2.76, ["Hit"] = 31.85, ["Crit"] = 30.13, ["Haste"] = 13.6, ["Armor Pen"] = 0.5, ["Stamina"] = 0, ["Armor"] = 0}, ["bear"] = {["Armor"] = 0.33, ["Stamina"] = 2.2, ["Defense"] = 0.46, ["AP"] = 1, ["Strength"] = 2.2, ["Agility"] = 1.57, ["Hit"] = 36.1, ["Crit +"] = 25.8, ["Haste"] = 26.6, ["Dodge"] = 0, ["Armor Pen"] = 0.5}, ["resto"] = {["SpellPower"] = 1, ["Healing"] = 1, ["MP5"] = 1, ["Intellect"] = 0.5, ["Spirit"] = 0.4, ["SpellCrit"] = 8, ["Haste"] = 8, ["Stamina"] = 0}, ["bal"] = {["SpellPower"] = 1, ["SpellDmg"] = 1, ["Nature"] = 0.47, ["Arcane"] = 0.53, ["SpellHit"] = 22.49, ["SpellCrit"] = 17, ["Haste"] = 12.85, ["SpellPen"] = 1.6, ["Intellect"] = 0.3, ["Spirit"] = 0.1, ["MP5"] = 0.2, ["Stamina"] = 0}}
OG_DATA.hc = {["cat"] = {8, 3}, ["bear"] = {8, 3}, ["bal"] = {16, 3}}
OG_DATA.LHIT = {["bal"] = {["k"] = "SpellHit", ["on"] = true}, ["cat"] = {["k"] = "Hit", ["on"] = false}, ["bear"] = {["k"] = "Hit", ["on"] = false}, ["resto"] = {["k"] = "SpellHit", ["on"] = false}}
OG_DATA.PVPHIDE = {"12584", "15196", "15197", "15198", "15199", "15200", "16335", "16341", "16342", "16345", "16437", "16440", "16441", "16442", "16443", "16444", "16446", "16448", "16449", "16450", "16451", "16452", "16453", "16454", "16455", "16456", "16457", "16459", "16462", "16463", "16465", "16466", "16467", "16468", "16471", "16472", "16473", "16474", "16475", "16476", "16477", "16478", "16479", "16480", "16483", "16484", "16486", "16497", "16504", "16532", "16533", "16534", "16535", "16536", "16539", "16540", "16541", "16542", "16543", "16544", "16545", "16548", "16549", "16550", "16551", "16552", "16554", "16555", "16558", "16560", "16561", "16562", "16563", "16564", "16565", "16566", "16567", "16568", "16569", "16571", "16573", "16574", "16577", "16578", "16579", "16580", "17578", "17579", "17580", "17581", "17583", "17584", "17586", "17588", "17590", "17591", "17592", "17593", "17602", "17603", "17604", "17605", "17607", "17608", "17618", "17620", "17622", "17623", "17624", "17625", "18427", "18428", "18429", "18430", "18432", "18434", "18435", "18436", "18437", "18440", "18441", "18442", "18443", "18444", "18445", "18447", "18448", "18449", "18452", "18453", "18454", "18455", "18456", "18457", "18461", "18606", "18607", "18825", "18826", "18827", "18828", "18830", "18831", "18833", "18834", "18835", "18836", "18837", "18838", "18839", "18840", "18841", "18843", "18844", "18845", "18846", "18847", "18848", "18849", "18850", "18851", "18852", "18853", "18854", "18855", "18856", "18857", "18858", "18859", "18860", "18862", "18863", "18864", "18865", "18866", "18867", "18868", "18869", "18871", "18873", "18874", "18876", "18877", "22843", "22852", "22855", "22856", "22857", "22858", "22859", "22860", "22862", "22863", "22864", "22865", "22867", "22868", "22869", "22870", "22872", "22873", "22874", "22875", "22876", "22877", "22878", "22879", "22880", "22881", "22882", "22883", "22884", "22885", "22886", "22887", "23243", "23244", "23251", "23252", "23253", "23254", "23255", "23256", "23257", "23258", "23259", "23260", "23261", "23262", "23263", "23264", "23272", "23273", "23274", "23275", "23276", "23277", "23278", "23279", "23280", "23281", "23282", "23283", "23284", "23285", "23286", "23287", "23288", "23289", "23290", "23291", "23292", "23293", "23294", "23295", "23296", "23297", "23298", "23299", "23300", "23301", "23302", "23303", "23304", "23305", "23306", "23307", "23308", "23309", "23310", "23311", "23312", "23313", "23314", "23315", "23316", "23317", "23318", "23319", "23451", "23452", "23453", "23454", "23455", "23456", "23464", "23465", "23466", "23467", "23468", "23469", "280589", "280590", "280591", "280592", "33542", "33543", "33544", "33545", "33546", "33547", "33554", "33555", "33556", "33557", "33558", "33559", "33560", "33561", "33562", "33563", "33564", "33565", "33572", "33573", "33574", "33575", "33576", "33577", "33578", "33579", "33580", "33581", "33582", "33583", "33764", "33765", "33766", "33767", "33768", "33769", "33776", "33777", "33778", "33779", "33780", "33781", "33782", "33783", "33784", "33785", "33786", "33787", "33794", "33795", "33796", "33797", "33798", "33799", "33800", "33801", "33802", "33803", "33804", "33805"}
OG_DATA.SETRANK = {["pvpr"] = {7, 10}, ["pvpw"] = {12, 13}, ["pvpf3"] = {14, 14}, ["pvpb3"] = {14, 14}, ["pvph3"] = {14, 14}}
OG_DATA.CSBASE = {["Tauren"] = {["Strength"] = 70, ["Agility"] = 55, ["Stamina"] = 72, ["Intellect"] = 95, ["Spirit"] = 112, ["hp"] = 2124, ["mana"] = 2389, ["res"] = {["Nature"] = 10}}, ["NightElf"] = {["Strength"] = 62, ["Agility"] = 65, ["Stamina"] = 69, ["Intellect"] = 100, ["Spirit"] = 110, ["hp"] = 1993, ["mana"] = 2464, ["res"] = {["Nature"] = 10}}}
OG_DATA.MAXRANK = 12
OG_DATA.OPEN = {"bwl", "zg", "mc", "ony", "kara10", "world", "dungeon", "rare", "crafted", "rep", "pvp", "other"}
OG_DATA.LATER = {"wbl", "soon", "aq20", "aq40", "es", "th", "naxx", "kara40"}
OG_DATA.TIER = {["th"] = 1, ["dungeon"] = 1, ["crafted"] = 1, ["rep"] = 1, ["other"] = 1, ["rare"] = 1, ["world"] = 2, ["ony"] = 2, ["mc"] = 2, ["zg"] = 2, ["kara10"] = 2, ["pvp"] = 2, ["bwl"] = 3, ["aq20"] = 4, ["wbl"] = 4, ["soon"] = 4, ["aq40"] = 5, ["es"] = 5, ["naxx"] = 6, ["kara40"] = 6}
OG_DATA.SETFX = {["cat"] = {["t1f"] = {[8] = {["Haste"] = 5}}}}
OG_DATA.HPSM = {["cat"] = 1.4, ["bear"] = 0.8}
OG_DATA.APDPS = 12
OG_DATA.MARKALI = "33147"
OG_DATA.MITK = {["Armor"] = 0.33, ["Stamina"] = 2.2, ["Defense"] = 0.46}
OG_DATA.EST = {[33149] = {["cat"] = 14, ["bear"] = 27}, [19949] = {["cat"] = 30, ["bear"] = 30}, [18853] = {["cat"] = 0, ["bear"] = 0}}
OG_DATA.WBOSS = {"Azuregos", "Cla'ckora", "Concavius", "Dark Reaver of Karazhan", "Emeriss", "Lethon", "Lord Kazzak", "Moo", "Nerubian Overseer", "Ostarius", "Spirit of Azuregos", "Taerar", "Ysondre"}
OG_DATA.parts = {}
OG_DATA.parts.sheet_cat = [[
#S	Head	1
55119		213.38	ok		kara40										
47402		180.09	ok		kara40										
33314		173.9	ok		th										
33386		169.89	ok		th										
47367		162.3	ok		aq40										
47354		154.02	ok		ony										
21455		153.53	ok		aq20										
51788		148.37	ok		world										
65026		137.58	ok		crafted										
61260		124.93	ok		kara10										
22718		124.4	ok		zg										
47338		118.93	ok		mc										
21614		113.76	ok		aq40										
60436		108.9	ok		dungeon										
19945		104.26	ok		zg										
33530		103.09	ok		pvp	pT			5,000 honor						
61060		101.58	ok		dungeon										
82951		97.93	ok		dungeon										
21693		97.32	ok		aq40										
12587		94.58	ok		dungeon										
13404		93.83	ok		dungeon										
83265		89.58	ok		rare										
16707		89.52	ok		dungeon										
11925		84.12	ok		dungeon										
33128		80.9	ok		rep										
83436		80.88	ok		pvp	p			Blood Ring reputation						
33225		80.3	ok		pvp	p									
55522		79.7	ok		crafted										
11735		76.1	ok		dungeon										
83244		73.28	ok		rare										
47381		71.9	ok		naxx										
58200		67.48	ok		dungeon										
20623		66.2	ok		wbl										
60612		64.97	ok		dungeon										
16983		63.5	ok		rep										
58099		63.48	ok		dungeon										
60258		63.28	ok		dungeon										
19998		60.3	ok		rep										
18698		59.45	ok		dungeon										
18325		57.96	ok		dungeon										
60414		55	ok		dungeon										
8345		28	ok		crafted										
14539		15.84	ok		dungeon										
16720		15.84	ok		dungeon										
22759		33.12	ok		crafted										
23020		49.68	ok		naxx										
81223		19.32	ok	H	rep										
#R
#S	Neck	1
47407		147.09	ok		kara40										
19377		114.65	ok		bwl										
18404		95.1	ok		ony										
23053		86.26	ok		naxx										
33329		84.09	ok		th										
21809		83.1	ok		aq20										
19491		78.84	ok		rep										
21664		74.13	ok		aq40										
22340		73.25	ok		dungeon										
55097		70.2	ok		kara40										
19856		70.13	ok		zg										
33341		69.21	ok		es										
55507		68.6	ok		kara40										
83234		67.09	ok		wbl										
55132		63.7	ok		kara40										
21700		62	ok		aq40										
22659		60.13	ok		naxx										
22150		55.85	ok		dungeon										
83484		54.8	check		wbl										
61029		50.4	ok		dungeon										
20622		50.4	ok		wbl										
23023		50.13	ok		naxx										
58234		49.64	ok		dungeon										
33213		48.6	ok		pvp	p									
17782		48.12	ok		mc										
33271		45.3	ok		th										
18205		45.13	ok		ony										
19534		44.2	ok	H	pvp	p									
19538		44.16	pvp		pvp	p	Battle Healer's / Outrider's equivalent (Warsong)		Warsong Outriders reputation (WSG)						
61012		43.2	ok		rep										
21505		42	ok		aq20										
18381		41.4	ok		dungeon										
19383		38.6	ok		bwl										
21506		37	ok		aq20										
81374		35.9	ok		rare										
17111		35.88	ok		world										
13177		35.88	ok		dungeon										
83233		33.1	ok		wbl										
56090		32.4	ok		crafted										
11933		32	ok		dungeon										
22732		31.9	ok		aq40										
61522		31.9	ok		es										
12929		30.1	ok		dungeon										
17044		30	ok		dungeon										
61662		29.8	ok		dungeon										
35006		26.4	ok		pvp	pT			2,500 honor						
11755		15.84	ok		dungeon										
13091		0	ok		rare										
17065		23.76	ok		mc										
17109		13.6	ok		mc										
19095		18	ok	H	rep										
19097		18	ok	A	rep										
19876		13.6	ok		zg										
20695		20	ok		rare										
21702		24	ok		aq40										
33143		27	ok		rep										
33302		27.2	ok		th										
42195		22.08	ok		crafted										
56072		27.2	ok		crafted										
13212		0	ok		dungeon										
#R
#S	Shoulders	1
47403		182.62	ok		kara40										
33301		177.65	ok		th										
21665		125.04	ok		aq40										
47368		119.2	ok		aq40										
33387		116.04	ok		th										
47339		112.97	ok		mc										
83435		107.45	ok		pvp	p			Blood Ring reputation						
20689		102.05	ok		rep										
47382		99.84	ok		naxx										
21474		98.04	ok		aq20										
47355		89	ok		bwl										
15058		88.98	ok		crafted										
12927		87.7	ok		dungeon										
19389		87.4	ok		bwl										
15058		76.98	ok		crafted										
22241		75.96	ok		dungeon										
33279		75.6	ok		th										
33224		73.3	ok		pvp	p									
19689		70.2	ok		crafted										
18374		64.8	ok		dungeon										
61586		64.7	ok		rare										
13358		63.48	ok		dungeon										
33531		62.16	ok		pvp	pT			4,000 honor						
13116		60.72	ok		rare										
16708		60.72	ok		dungeon										
20059		56.8	ok	A	rep										
20194		56.8	ok		rep										
14503		54	ok		dungeon										
61356		52.8	ok		crafted										
61045		46.9	ok		dungeon										
11685		29.04	ok		dungeon										
13257		31.68	ok		dungeon										
18699		30.36	ok		dungeon										
20633		22	ok		wbl										
33368		13.6	ok		crafted										
50193		27.6	ok		dungeon										
55523		31.85	ok		crafted										
81167		15.84	ok	H	rep										
81361		11.04	ok		rare										
47397		13.6	ok		kara40										
#R
#S	Cloak	1
55515		151.49	ok		kara40										
21701		105.05	ok		aq40										
21710		100.8	ok		aq40										
83486		96.79	check		wbl										
21409		94.61	ok		aq20										
61249		89.93	ok		kara10										
61010		88	ok		rep										
19436		86.4	ok		bwl										
17102		85.36	ok		mc										
51733		83.12	ok		wbl										
20691		81.4	ok		rep										
23045		80.13	ok		naxx										
51734		76.4	ok		wbl										
55095		74.72	ok		kara40										
21187		73.25	ok		rep										
18541		71.85	ok		world										
33265		70.2	ok		th										
58258		68.16	ok		rep										
19907		67.7	ok		zg										
60488		66.53	check		wbl										
61210		62.13	ok		es										
21621		61.92	ok		aq40										
23030		61.85	ok		naxx										
13340		61.4	ok		dungeon										
20073		58.84	ok	A	pvp										
20068		58.8	ok	H	rep										
11626		54.48	ok		dungeon										
23127		54	ok		dungeon										
51731		54	ok		wbl										
55040		52.24	ok	A	kara40										
19398		50	ok		bwl										
80506		48.6	ok	A	rep										
80606		48.6	ok	H	rep										
22269		46.92	ok		dungeon										
18511		46.92	ok		dungeon										
22337		44.88	ok		dungeon										
12552		41.4	ok		dungeon										
13122		41.4	ok		rare										
13397		40.56	ok		dungeon										
33306		40	ok		th										
18328		34.3	ok		dungeon										
22938		31.9	ok		naxx										
55274		31.9	ok		kara40										
21456		31.7	ok		aq20										
18689		31.68	ok		dungeon										
18204		30.1	ok		world										
12551		0	ok		dungeon										
11930		0	ok		dungeon										
13203		16	ok		dungeon										
17107		23.76	ok		mc										
18734		21.12	ok		dungeon										
18811		13.6	ok		mc										
19083		24	ok	H	rep										
19084		24	ok	A	rep										
22712		28	ok		zg										
33270		13.6	ok		th										
55084		13.6	ok		kara40										
55118		13.6	ok		kara40										
60487		10	ok		wbl										
60804		27.6	ok		dungeon										
81122		16	ok		dungeon										
81373		19.32	ok		rare										
3475		0	ok		rare										
33215		12	ok		pvp										
#R
#S	Chest	1
55513		281.53	ok		kara40										
55079		204.2	ok		kara40										
33388		186.06	ok		th										
21680		168.6	ok		aq40										
47404		165.16	ok		kara40										
47369		158.74	ok		aq40										
23226		150.02	ok		naxx										
33241		141.14	ok		th										
47383		139.73	ok		naxx										
60390		136.21	ok		rare										
47340		126.29	ok		mc										
19685		120.17	ok		crafted										
50427		115.1	ok		dungeon										
83434		114.26	ok		pvp	p			Blood Ring reputation						
60910		113.09	ok		dungeon										
47356		112.97	ok		bwl										
19405		105.6	ok		crafted										
14637		103.2	ok		dungeon										
33532		102.85	ok		pvp	pT			5,000 honor						
80517		99.1	ok	A	rep										
80617		99.1	ok	H	rep										
21467		97.56	ok		aq20										
19688		89.04	ok		crafted										
13944		86.66	ok		dungeon										
61543		82.93	ok		rare										
12793		77.88	ok		dungeon										
65024		75.29	ok		crafted										
80773		74.13	ok		dungeon										
15056		73.9	ok		crafted										
16721		71.76	ok		dungeon										
55524		71.7	ok		crafted										
13378		70.2	ok		dungeon										
15085		69	ok		dungeon										
12603		63.8	ok		dungeon										
18478		55.2	ok		dungeon										
61023		54	ok		dungeon										
15064		29.04	ok		crafted										
19439		28	ok		bwl										
22661		49.68	ok		crafted										
80758		46.08	ok		dungeon										
23089		0	ok		soon										
#R
#S	Wrists	1
21602		115.61	ok		aq40										
55089		100.6	ok		kara40										
61212		94.6	ok		es										
19587		86.76	pvp		pvp	p	Outrider's / Warsong equivalent		Warsong Outriders reputation (WSG)						
47384		86.52	ok		naxx										
42193		76	ok		th										
22668		75.72	ok		naxx										
19687		70.49	ok		crafted										
21491		67.8	ok		aq20										
47341		64.8	ok		mc										
19146		63.36	ok		mc										
20681		59.4	ok		rep										
33363		59.17	ok		th										
61357		58.56	ok		crafted										
51783		57.85	ok		world										
61449		56.76	ok		kara10										
83263		56.04	ok		rare										
13120		51.96	ok		rare										
18375		51.6	ok		dungeon										
22204		51.36	ok		dungeon										
83433		48.6	ok		pvp	p			Blood Ring reputation						
12966		45.05	ok		dungeon										
16710		41.4	ok		dungeon										
47357		39.6	ok		bwl										
58251		38.6	ok		rep										
20615		36	ok		wbl										
22663		33.1	ok		crafted										
61565		31.9	ok		dungeon										
18700		0	ok		dungeon										
16714		18.48	ok		dungeon										
21708		18	ok		aq40										
61188		24	ok		crafted										
23093		0	ok		soon										
47349		13.6	ok		bwl										
47375		13.6	ok		naxx										
#R
#S	Gloves	1
21672		160.97	ok		aq40										
55125		143.68	ok		kara40										
47342		132.97	ok		mc										
60729		110.3	ok	A	rep										
83463		109.25	ok		dungeon										
47385		107.76	ok		naxx										
21605		105.48	ok		aq40										
47358		98.29	ok		bwl										
61267		94.93	ok		kara10										
19686		91.3	ok		crafted										
15063		89.98	ok		crafted										
83430		85.85	ok		pvp	p			Blood Ring reputation						
18544		80.64	ok		world										
867		80.13	ok		rare	O									
21278		77.45	ok		crafted										
80520		77.4	ok	A	rep										
80620		77.4	ok	H	rep										
21682		73.32	ok		aq40										
21501		70.44	ok		aq20										
13957		70.33	ok		dungeon										
18823		69.73	ok		mc										
20259		69.73	ok		zg										
55553		69.7	ok		aq40										
33533		67.2	ok		pvp	pT			3,000 honor						
12114		64.8	ok		dungeon										
19869		64.1	ok		zg										
16712		62.4	ok		dungeon										
21278		61.98	ok		crafted										
19049		60.72	ok		rep										
15063		58.13	ok		crafted										
51023		57.68	ok		rare										
33226		52.2	ok		pvp	p									
60541		51.7	ok		dungeon										
22662		49.7	ok		crafted										
58112		48.41	ok		dungeon										
14640		44	ok		dungeon										
18377		40.6	ok		dungeon										
13395		40	ok		dungeon										
61518		39.6	ok		rare										
18344		27.6	ok		dungeon										
18744		35.88	ok		dungeon										
21458		29.04	ok		aq20										
60504		27.6	ok		dungeon										
61057		20	ok		dungeon										
81378		32.08	ok		rare										
23081		0	ok		soon										
33389		145.41	ok		th										
#R
#S	Waist	1
55357		133.46	ok		kara40										
21586		125.98	ok		aq40										
47386		115.73	ok		naxx										
61359		105.16	ok		crafted										
47359		104.93	ok		bwl										
47343		103.09	ok		mc										
33273		90.9	ok		th										
81265		84.13	ok		mc										
21675		84	ok		aq40										
60550		81.12	ok		dungeon										
13252		78.24	ok		dungeon										
19163		77.28	ok		mc										
83447		76.92	ok		dungeon										
80619		73.7	ok	H	rep										
80519		73.68	ok	A	rep										
83429		70.32	ok		pvp	p			Blood Ring reputation						
20045		68.13	pvp	A	rep	p	Defiler's Leather Girdle		Defilers reputation (Arathi Basin)						
20190		68.1	ok		rep										
20261		65.28	ok		zg										
16713		62.4	ok		dungeon										
13118		62.4	ok		rare										
22325		60.72	ok		dungeon										
19396		60	ok		bwl										
19093		56.64	ok	A	pvp	p			Frostwolf reputation (AV)						
19089		56.6	ok		rep										
19044		55.4	ok		rep										
14502		54.6	ok		dungeon										
11686		51.1	ok		dungeon										
14636		40	ok		dungeon										
15088		38.6	ok		dungeon										
18505		30.13	ok		dungeon										
22761		27.6	ok		crafted										
#R
#S	Legs	1
23071		185.42	ok		naxx										
47405		178.11	ok		kara40										
47370		169.38	ok		aq40										
55109		153.6	ok		kara40										
47387		148.69	ok		naxx										
65025		148.37	ok		crafted										
33326		135.9	ok		th										
47344		131.85	ok		mc										
83454		129.13	ok		dungeon										
61265		127.57	ok		kara10										
47360		126.41	ok		mc										
22740		115.7	ok		pvp	p									
22749		115.69	pvp		pvp	p	Outrider's Leather Pants		Warsong Outriders reputation (WSG)						
18736		114.65	ok		dungeon										
61358		112.56	ok		crafted										
20665		111.13	ok		rep										
80521		109.8	ok	A	rep										
80621		109.8	ok	H	rep										
20627		108.26	ok		wbl										
9652		108	ok		dungeon										
15062		107.98	ok		crafted										
65037		104.88	ok		crafted										
33534		104.77	ok		pvp	pT			4,000 honor						
83431		101.93	ok		pvp	p			Blood Ring reputation						
16709		100.68	ok		dungeon										
19889		96.6	ok		zg										
55502		94	ok		world										
81365		86	ok		rare										
22750		85.68	pvp		pvp	p	Outrider's Lizardhide Pants		Warsong Outriders reputation (WSG)						
83454		84.1	ok		dungeon										
55525		81	ok		crafted										
83242		76.04	ok		rare										
12963		75.8	ok		dungeon										
15065		73.92	ok		crafted										
16719		67.4	ok		dungeon										
33223		60.5	ok		pvp	p									
60797		57.8	ok		dungeon										
15057		57.3	ok		crafted										
11821		15.84	ok		dungeon										
14638		52	ok		dungeon										
18298		29.04	ok		dungeon										
33390		152.45	ok		th										
47399		27.2	ok		kara40										
#R
#S	Boots	1
47406		148.81	ok		kara40										
47388		142.85	ok		naxx										
47371		142.37	ok		aq40										
55104		136.9	ok		kara40										
21613		135.84	ok		aq40										
21493		118.8	ok		aq20										
55092		113.38	ok		kara40										
23073		110	ok		naxx										
47345		108.77	ok		mc										
19381		107.7	ok		bwl										
33345		99.1	ok		th										
83442		90	ok		dungeon										
19906		89.81	ok		zg										
61271		89.2	ok		kara10										
65027		87.92	ok		crafted										
58230		83.8	ok		rep										
58212		82.93	ok		dungeon										
21532		81.24	ok		aq20										
47361		80.29	ok		bwl										
80518		75.2	ok	A	rep										
80618		75.2	ok	H	rep										
21645		73.32	ok		aq40										
61005		70.49	ok		rep										
22472		70.2	check		dungeon										
12553		68.5	ok		dungeon										
33535		64.45	ok		pvp	pT			3,000 honor						
18506		63.48	ok		dungeon										
20186		61.4	ok	H	rep										
83432		59.52	ok		pvp	p			Blood Ring reputation						
60807		58.3	ok		dungeon										
16711		57.96	ok		dungeon										
11675		56.76	ok		dungeon										
17728		55.2	ok		dungeon										
83241		52.96	ok		rare										
33074		52.2	ok		bwl										
65100		50	ok		wbl										
65023		49.48	ok		crafted										
13210		40	ok		dungeon										
16982		38.6	ok		rep										
81219		38.6	ok	H	rep										
18716		35.88	ok		dungeon										
14641		24	ok		dungeon										
18043		23.76	ok		dungeon										
20052		61.4	ok	A	rep										
20053		24.84	ok	A	rep										
20167		24.84	ok	H	rep										
22760		16.56	ok		crafted										
33252		24	ok		th										
60568		32	ok		dungeon										
33391		100.32	ok		th										
47353		13.6	ok		bwl										
#R
#S	Rings	2
55353		133.77	ok		kara40										
33275		128.2	ok		th										
23038		113.98	ok		naxx										
17063		107.86	ok		mc										
19432		100.32	ok		bwl										
21205		98.09	ok		soon										
22961		93.84	ok		naxx										
55508		90.33	ok		kara40										
21189		87.85	check		rep										
83237		86.85	ok		wbl										
19384		79.85	ok		bwl										
19325		77.98	ok		pvp										
21182		77.82	ok		rep										
21408		75.88	ok		aq20										
21596		74.52	ok		aq40										
18821		73.33	ok		mc										
18500		73.25	ok		dungeon										
80760		72.05	ok		dungeon										
19925		70.49	ok		zg										
21677		70.13	ok		aq40										
19514		64.8	ok		pvp										
19510		64.8	ok	H	pvp	p									
61545		61.85	ok		rare										
21477		61.85	ok		aq20										
20624		60.72	ok		wbl										
56094		59.44	ok		crafted										
55259		57	check		dungeon										
33249		53.6	ok		th										
81367		52.8	ok		rare										
47389		52.8	ok		naxx										
60006		52.13	ok		pvp										
17713		51.85	ok		dungeon										
20721		51.6	ok		rep										
22255		51.6	ok		dungeon										
33214		51.4	ok		pvp	p									
61262		51.36	ok		kara10										
19898		50.13	ok		zg										
61406		50	ok		dungeon										
60499		49.68	ok		dungeon										
60561		47.52	ok		dungeon										
13098		46.13	ok		dungeon										
56065		45.84	ok		crafted										
19873		45.8	ok		zg										
2246		45.72	ok		rare										
60366		43.76	ok		pvp	p			Blood Ring reputation						
33269		43.17	ok		th										
18701		41.4	ok		dungeon										
55258		40.6	ok		crafted										
18302		40.4	ok		dungeon										
60793		40.4	ok		dungeon										
61533		40	ok		rare										
22722		40	ok		zg										
55228		39	check		crafted										
19376		38.6	ok		bwl										
18522		37	ok		dungeon										
56062		32.4	ok		bwl										
35002		14	ok		pvp	pT			1,150 honor						
15855		0	ok		soon										
11669		0	ok		dungeon										
35004		0	ok		pvp	pT			1,150 honor						
13373		24.12	ok		dungeon										
18399		29.88	ok		rep										
19397		13.6	ok		bwl										
21601		33.12	ok		aq40										
21695		29.04	ok		aq40										
22326		30.13	ok		dungeon										
22331		18.48	ok		dungeon										
23018		31.85	ok		naxx										
33123		26.4	ok		rep										
33259		31.85	ok		th										
41062		31.85	ok		rare										
50189		8.28	ok		dungeon										
55123		34.32	ok		kara40										
55263		33.12	ok		crafted										
61004		13.6	ok		rep										
61034		33.12	ok		dungeon										
61251		13.6	ok		kara10										
83268		31.85	ok		rare										
33328		13.6	ok		th										
55359		0	ok		crafted										
58088		13.6	ok		mc										
58209		0	ok		mc										
60334		29.4	ok		dungeon										
61195		15.84	ok		es										
#R
#S	Trinkets	2
23206		150	ok		naxx	O									
33147		147	ok		rep										
23041		129	ok		naxx	P									
19406		119.7	ok		bwl										
22954		116.38	ok		naxx	P									
33284		92.4	ok		th	P									
61194		87.46	ok		es										
61243		84	ok		kara10	P									
23570		81.25	ok		aq40	P									
13209		81	ok		rep	O									
21180		70	check		rep	P									
14557		68	ok		rare										
13965		60.3	ok		dungeon										
80674		51.85	ok		dungeon										
55364		51	ok		crafted										
58211		50	ok		mc	P									
11815		50	ok		dungeon										
33211		43.2	ok		pvp	p									
19289		42	ok		rep										
33244		41.4	ok		th										
60501		40.8	ok		dungeon										
33177		36.08	ok		rep										
58175		35.68	ok		dungeon										
18537		34	ok		dungeon										
55268		31.68	ok		crafted										
61299		27.2	ok		kara10										
61263		25	ok		kara10										
41298		21	ok		rare										
61585		20	ok		pvp	p			Blood Ring reputation						
33149		14	ok		ony										
13966		0	ok		dungeon										
11811		0	ok		dungeon										
17774		0	ok		dungeon										
35005		0	ok		pvp	pT			1,600 honor						
58247		0	ok	H	pvp	pT									
55131		84	ok		kara40	P									
21670		0	ok		aq40										
55363		13.6	ok		crafted										
60559		13.6	ok		dungeon										
60570		13.8	ok		dungeon										
11810		0	ok		dungeon										
13164		0	ok		dungeon										
19287		0	ok		dungeon										
19948		0	ok		zg										
19949		0	ok		zg										
22321		0	ok		dungeon										
33276		0	ok		th										
55101		0	ok		kara40										
55505		0	ok		bwl										
#R
#S	2H Weapon	1
22632		627.2	ok		naxx										
55116		533.56	ok		kara40										
22798		519.06	ok		naxx										
33305		458.48	ok		th										
23039		446.2	ok		naxx										
19357		366.36	ok		bwl										
21635		351.16	ok		aq40										
33150		336.96	ok		ony										
61650		303.64	ok		es										
84503		302.64	ok		es										
19358		271.54	ok		bwl										
33905		261.49	ok		pvp	pT			18,000 honor						
84603		220.2	ok		rep										
18803		210	ok		mc										
19167		206.53	ok		dungeon										
55495		205.8	ok		world										
83440		192.53	ok		dungeon										
50429		183.98	ok		dungeon										
19944		178.24	ok		zg										
19946		175.7	ok		zg										
83461		167.85	ok		dungeon										
81369		161.14	ok		rare										
80538		150.13	ok	A	rep										
80531		150.1	ok	A	rep										
80631		150.1	ok	H	rep										
80638		150.1	ok	H	rep										
61044		147.53	ok		dungeon										
20696		144.5	ok		rare										
55100		137.6	ok		kara40										
60498		133.36	ok		dungeon										
22314		110.6	ok		dungeon										
19323		110.4	ok		rep										
41076		109.1	ok		es										
61595		101.6	ok		dungeon										
33901		93.49	ok		pvp	pT			18,000 honor						
11921		92.1	ok		dungeon										
13056		90.9	ok		rare										
18725		86.1	ok		dungeon										
18481		85.7	ok		dungeon										
13167		76.56	ok		dungeon										
13372		76.56	ok		dungeon										
55504		66.2	ok		world										
61277		66	ok		kara10										
9449		56.04	ok		dungeon										
61030		54	ok		dungeon										
61534		49.7	ok		rare										
12796		39.6	ok		dungeon										
11803		37	ok		dungeon										
17182		31.7	ok		mc										
60413		30.1	ok		dungeon										
17073		22	ok		mc										
33140		16.6	ok		rep										
40080		13.2	ok		dungeon										
943		0	ok		rare										
12776		63.7	ok		crafted										
13047		36.96	ok		rare										
18531		28	ok		dungeon										
20660		109.68	ok		rep										
21703		42.24	ok		aq40										
21806		39.6	ok		aq20										
22208		26.4	ok		dungeon										
22801		27.2	ok		naxx										
22809		13.6	ok		naxx										
55037		78.92	ok	A	rep										
60383		24.84	ok		rare										
61208		13.6	ok		es										
61532		68.64	ok		rare										
83262		47.52	ok		rare										
13393		0	ok		dungeon										
14531		0	ok		dungeon										
19874		0	ok		zg										
19963		0	ok		zg										
#R
#S	1H Weapon	1
55276		392	ok		kara40										
22988		322	ok		naxx										
21268		306.4	ok		aq40										
20580		244.32	ok		wbl										
21407		239.08	ok		aq20										
51797		179.6	ok		world										
55115		132.3	ok		kara40										
22802		106.1	ok		naxx										
22804		105.9	ok		naxx										
23044		84.1	ok		naxx										
22808		84	ok		naxx										
21244		80	ok		aq40										
19365		64.5	ok		bwl										
84600		63.5	ok		rep										
22384		62	ok		crafted										
58257		60.5	ok		rep										
55347		60.3	ok		kara40										
21522		59.6	ok		aq40										
19859		58.1	ok		zg										
83445		57.1	ok		dungeon										
81004		55.9	ok		aq20										
33908		54.13	ok		pvp	pT			14,000 honor						
33911		54.13	ok		pvp	pT			14,000 honor						
33914		54.13	ok		pvp	pT			14,000 honor						
61740		54.1	ok		es										
18805		52.1	ok		mc										
21715		50.1	ok		aq20										
55041		48.6	ok	A	rep										
22317		46.3	ok		dungeon										
80528		43.2	ok	A	rep										
80530		43.2	ok	A	rep										
80628		43.2	ok	H	rep										
80630		43.2	ok	H	rep										
58216		42.2	ok		rep										
33312		41.2	ok		th										
12783		40.7	ok		dungeon										
55494		40.7	ok		world										
19104		39.6	ok		rep										
60410		38.8	ok		dungeon										
19542		38.6	ok	H	pvp	p									
19546		38.6	ok		pvp	p									
83446		38.4	ok		dungeon										
21126		38	ok		aq40										
19346		35.9	ok		bwl										
20578		35.9	ok		wbl										
61001		33.1	ok		rep										
11964		31.9	ok		dungeon										
19896		30.1	ok		zg										
22322		30.1	ok		dungeon										
33242		30.1	ok		th										
81360		30.1	ok		rare										
13368		30	ok		dungeon										
5267		27.6	ok		rare										
19099		27.6	ok		rep										
19100		27.6	ok		rep										
13006		26.4	ok		rare										
60416		26.4	ok		dungeon										
21837		26	ok		aq40										
60003		26	ok		aq40										
81372		24.8	ok		rare										
13204		23.8	ok		dungeon										
19335		23.8	ok		bwl										
61541		16	ok		rare										
11805		13.2	ok		dungeon										
18203		11	ok		mc										
868		0	ok		rare										
18044		0	ok		dungeon										
18376		18.48	ok		dungeon										
18671		13.2	ok		rep										
18683		18.48	ok		dungeon										
18878		13.6	ok		mc										
20657		24	ok		rep										
21498		20	ok		aq20										
22404		10	ok		dungeon										
24222		18	ok		rare										
61063		20	ok		dungeon										
61255		13.6	ok		kara10										
61278		19.32	ok		kara10										
12709		0	ok		dungeon										
13218		0	ok		dungeon										
18758		0	ok		dungeon										
19961		0	ok		zg										
46603		0	ok		dungeon										
#R
#S	Off-hand	1
60431		56.96	ok		dungeon										
83481		56.69	ok		wbl										
13385		43.2	ok		dungeon										
33282		43.2	ok		th										
55279		33.12	ok		kara40										
33266		31.9	ok		th										
55244		30	ok		crafted										
16768		0	ok		th										
33260		13.6	ok		th										
#R
#S	Idol	1
#R
]]
OG_DATA.parts.ench_cat = [[
#G	Head
61081	Gift of ferocity		check		B	
11647	Lesser Arcanum of Voracity (agility)	22.08	ok			Agility:8
11645	Lesser Arcanum of Voracity (strength)	21.12	ok			Strength:8
#G	Neck/Ring
56008	Briliant Opal Gemstone	16.56	ok			Agility:6
56014	Stunning Imperial Gemstone	16.2	ok			Strength:3|Agility:3
56015	Azerothian Ruby Gemstone	15.84	ok			Strength:6
56056	Burning star Gemstone	13.2	ok			Strength:5
#G	Shoulders
23548	Might of the scourge	56.13	ok	naxx	B	AP:26|Crit:1
20077	Zandalar Signet of Might	30	ok		B	AP:30
61437	Sigil of Quickness	27.2	ok			Haste:2
61438	Sigil of penetration	20	ok			Armor Pen:40
#G	Cloak
	Enchant Cloak - Lesser Agility	8.28	ok		B	Agility:3
#G	Chest
	Enchant Chest - Greater Stats	21.6	ok		B	Strength:4|Agility:4
	Enchant Chest - Stats	16.2	ok			Strength:3|Agility:3
#G	Wrists
	Enchant Bracer - Vampirism		ok			
	Enchant Bracer - Superior Strength	23.76	ok		B	Strength:9
	Enchant Bracer - Greater Agility	19.32	ok			Agility:7
	Enchant Bracer - Greater Strength	18.48	ok			Strength:7
#G	Gloves
	Enchant Gloves - Superior Agility	41.4	ok	aq40	B	Agility:15
	Enchant Gloves - Major Strength	23.76	ok		B	Strength:9
	Enchant Gloves - Greater Agility	19.32	ok			Agility:7
	Enchant Gloves - Greater Strength	18.48	ok			Strength:7
	Enchant Gloves - Minor Haste	13.6	ok			Haste:1
#G	Waist
61782	Mithril Belt Buckle	16.56	ok		B	Agility:6
61781	Iron Belt buckle	12.5	ok			Armor Pen:25
#G	Legs
11647	Lesser Arcanum of Voracity (agility)	22.08	ok		B	Agility:8
11645	Lesser Arcanum of Voracity (strength)	21.12	ok			Strength:8
92005	Invocation of Shattering	20	check		B	Armor Pen:40
18329	Lesser Arcanum of Rapidity	13.6	ok			Haste:1
#G	Boots
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Vampirism		ok			
	Enchant Boots - Greater Agility	19.32	ok		B	Agility:7
	Enchant Boots - Agility	13.8	ok			Agility:5
#G	2H Weapon
	Enchant 2H Weapon - Agility	69	ok		B	Agility:25
6043	Iron counterweight	40.8	ok			Haste:3
#G	1H Weapon
	Enchant Weapon - Agility	41.4	ok		B	Agility:15
	Enchatn Weapon - Strength	39.6	ok			Strength:15
]]
OG_DATA.parts.sheet_bear = [[
#S	Head	1
55119		332.32	ok		kara40										
33386		265.74	ok		th										
47354		243.34	ok		ony										
33314		236	ok		th										
47381		235.89	ok		naxx										
83436		231.9	ok		pvp	p									
21693		228.93	ok		aq40										
47367		223.6	ok		aq40										
47402		218.56	ok		kara40										
51788		217.14	ok		world										
21455		204.9	ok		aq20										
65026		199.27	ok		crafted										
21614		197.84	ok		aq40										
22718		194.6	ok		zg										
19945		190.2	ok		zg										
61260		187.99	ok		kara10										
33530		187.92	ok		pvp	pT			5,000 honor						
20623		181.67	ok		wbl										
61060		177.73	ok		dungeon										
60436		177.58	ok		dungeon										
47338		176.37	ok		mc										
13404		167.96	ok		dungeon										
33225		159.7	ok		pvp	p									
82951		158.1	ok		dungeon										
55522		154.6	ok		crafted										
33128		147.5	ok		rep										
16707		146.13	ok		dungeon										
23020		145.7	ok		naxx										
18698		143.1	ok		dungeon										
12587		142.79	ok		dungeon										
11925		139.39	ok		dungeon										
14539		133.58	ok		dungeon										
11735		128.2	ok		dungeon										
19998		126.5	ok		rep										
60612		126.22	ok		dungeon										
9479		123.74	ok		dungeon										
16983		122.79	ok		rep										
58200		122.79	ok		dungeon										
60414		121.4	ok		dungeon										
83265		111.26	ok		rare										
83491		109.7	ok		dungeon										
18325		107.99	ok		dungeon										
83244		107.26	ok		rare										
22759		103.3	ok		crafted										
60258		99.52	ok		dungeon										
15086		99.3	ok		crafted										
16720		81.7	ok		dungeon										
81223		77.5	ok	H	rep										
8345		63.97	ok		crafted										
#R
#S	Neck	1
55132		136.66	ok		kara40										
33329		117.68	ok		th										
23053		104	ok		naxx										
33341		102.3	ok		es										
83484		101.9	check		wbl										
18404		100.54	ok		ony										
55507		98.75	ok		kara40										
23023		98.6	ok		naxx										
47407		94.92	ok		kara40										
22732		93.5	ok		aq40										
20622		92.2	ok		wbl										
21664		91.8	ok		aq40										
21700		83.83	ok		aq40										
19377		83.2	ok		bwl										
22659		82.2	ok		naxx										
21809		79.5	ok		aq20										
21506		78.84	ok		aq20										
19383		78	ok		bwl										
55097		77.61	ok		kara40										
21505		77.2	ok		aq20										
22150		75.5	ok		dungeon										
33271		75	ok		th										
33213		74.6	ok		pvp	p									
19491		73.83	ok		rep										
35006		72.6	ok		pvp	pT			2,500 honor						
81263		71.88	ok		mc										
19856		65.8	ok		zg										
18205		63.2	ok		ony										
61012		59.96	ok		rep										
22340		59.65	ok		dungeon										
17782		58.76	ok		mc										
83234		56.6	ok		wbl										
42195		55.8	ok		crafted										
20695		53	ok		rare										
22981		52.8	ok		naxx										
17065		52.08	ok		mc										
17044		52	ok		dungeon										
19538		51.52	pvp		pvp	p	Battle Healer's / Outrider's equivalent (Warsong)		Warsong Outriders reputation (WSG)						
19534		51.5	ok	H	pvp	p									
60569		51.25	ok		dungeon										
17111		51.2	ok		world										
19095		51	ok		rep										
19097		51	ok		rep										
21702		50.4	ok		aq40										
11933		47.4	ok		dungeon										
61029		46	ok		dungeon										
60420		45.1	ok		dungeon										
22935		44	ok		naxx										
12929		43.4	ok		dungeon										
21529		39.6	ok		aq40										
33307		39.6	ok		th										
61043		39.6	ok		dungeon										
61662		37.91	ok		dungeon										
61522		36.1	ok		es										
56090		33.6	ok		crafted										
18728		33	ok		dungeon										
33143		29.9	ok		rep										
11755		28.6	ok		dungeon										
83458		27.5	ok		dungeon										
13177		20.41	ok		dungeon										
13091		20	ok		rare										
17109		46.4	ok		mc										
18381		26.77	ok		dungeon										
19871		21.74	ok		zg										
19876		37.6	ok		zg										
33302		70.8	ok		th										
56072		53.2	ok		crafted										
81374		20.41	ok		rare										
83233		18.84	ok		wbl										
#R
#S	Shoulders	1
47403		262.53	ok		kara40										
83435		221.6	ok		pvp	p									
47382		210.78	ok		naxx										
33387		205.24	ok		th										
47355		200.12	ok		bwl										
33301		197.62	ok		th										
47368		197.1	ok		aq40										
19389		187.25	ok		bwl										
21665		169.2	ok		aq40										
20059		162.4	pvp	A	rep	p	Defiler's Leather Shoulders		Defilers reputation (Arathi Basin)						
20194		162.4	ok		rep										
20689		160.24	ok		rep										
15058		156.88	ok		crafted										
15058		144.9	ok		crafted										
33224		141.9	ok		pvp	p									
33531		141.82	ok		pvp	pT			4,000 honor						
47339		141.52	ok		mc										
55523		141.4	ok		crafted										
33279		140.5	ok		th										
12927		138.77	ok		dungeon										
61356		138.08	ok		crafted										
21474		128.68	ok		aq20										
20633		121.8	ok		wbl										
61045		121.51	ok		dungeon										
19689		120.92	ok		crafted										
10783		120.89	ok		dungeon										
22941		114.7	ok		naxx										
19139		114.07	ok		mc										
18374		112.67	ok		dungeon										
12082		109.49	ok		dungeon										
22241		106.55	ok		dungeon										
14503		102.9	ok		dungeon										
13358		101.67	ok		dungeon										
16708		96.25	ok		dungeon										
13257		94.4	ok		dungeon										
60439		93.84	ok		rare										
19058		92.62	ok		rep										
13116		92.51	ok		rare										
11685		85.1	ok		dungeon										
61586		82.5	ok		rare										
18699		81.7	ok		dungeon										
11874		81.21	ok		soon										
81167		76.9	ok	H	rep										
50193		76.3	ok		dungeon										
81361		66.5	ok		rare										
33368		69.83	ok		crafted										
47397		115.48	ok		kara40										
#R
#S	Cloak	1
55515		172	ok		kara40										
55095		145.38	ok		kara40										
55274		141.58	ok		kara40										
23030		137.49	ok		naxx										
22938		137.11	ok		naxx										
21701		136.9	ok		aq40										
51731		136.81	check		wbl										
83486		123.64	check		wbl										
23045		122.44	ok		naxx										
20691		120.44	ok		rep										
18541		120.32	ok		world										
33304		120.2	ok		th										
21710		119.8	ok		aq40										
51734		115.89	ok		wbl										
21409		115.52	ok		aq20										
17102		112.63	ok		mc										
51733		109.6	ok		wbl										
21621		108.33	ok		aq40										
17107		106.48	ok		mc										
61210		103.01	ok		es										
61010		102.17	ok		rep										
61249		101.33	ok		kara10										
21456		100.1	ok		aq20										
19398		99.94	ok		bwl										
55040		97.2	ok	A	kara40										
20068		94.9	ok	H	rep										
33265		94.6	ok		th										
19907		94.35	ok		zg										
33306		93.8	ok		th										
20073		93.23	ok	A	pvp										
18689		90.42	ok		dungeon										
19436		86.94	ok		bwl										
18204		86.63	ok		world										
58258		84.43	ok		rep										
19386		84.37	ok		bwl										
22712		83.44	ok		zg										
23127		76.75	ok		dungeon										
12551		75.9	ok		dungeon										
21187		74.2	ok		rep										
60488		73.3	ok		wbl										
13397		73	ok		dungeon										
18413		72.92	ok		dungeon										
19888		71.42	ok		zg										
33215		70.4	ok		pvp	p									
80606		68.6	ok	H	rep										
80506		68.58	ok	A	rep										
22337		67.65	ok		dungeon										
21627		65.7	ok		aq40										
13203		63.19	ok		dungeon										
19083		62.4	ok		rep										
19084		62.4	ok		rep										
80759		61.92	ok		dungeon										
11930		60.38	ok		dungeon										
18511		60.13	ok		dungeon										
22658		59.7	ok		crafted										
18734		58.52	ok		dungeon										
13340		58.4	ok		dungeon										
18328		57.9	ok		dungeon										
22269		56.94	ok		dungeon										
61316		56.65	ok		dungeon										
20579		56.2	ok		wbl										
60802		55.7	ok		dungeon										
12967		52.3	ok		dungeon										
81122		52.2	ok		dungeon										
18495		51.07	ok		dungeon										
55534		50.8	ok		crafted										
61261		48.84	ok		kara10										
60487		48.5	ok		wbl										
11626		47.72	ok		dungeon										
11677		45.87	ok		dungeon										
33129		43.6	ok		rep										
12552		43	ok		dungeon										
81373		42.1	ok		rare										
83277		42	ok		rare										
9512		40.73	ok		dungeon										
13122		36.42	ok		rare										
33178		36.1	ok		rep										
18811		44.42	ok		mc										
33270		50.14	ok		th										
55084		48.38	ok		kara40										
55118		71.7	ok		kara40										
60804		15.7	ok		dungeon										
61593		17.61	ok		dungeon										
#R
#S	Chest	1
55513		362.61	ok		kara40										
47383		297.13	ok		naxx										
23226		296.57	ok		naxx										
47369		296.09	ok		aq40										
19405		273.35	ok		crafted										
47404		272.5	ok		kara40										
47356		267.3	ok		bwl										
33241		266.1	ok		th										
55079		251.34	ok		kara40										
21680		230.14	ok		aq40										
83434		218.88	ok		pvp	p			Blood Ring reputation						
21467		217.11	ok		aq20										
50427		216.79	ok		dungeon										
65024		210.75	ok		crafted										
47340		206.93	ok		mc										
60390		201.37	ok		rare										
60421		197.73	ok		dungeon										
33532		197.32	ok		pvp	pT			5,000 honor						
55524		179.4	ok		crafted										
22661		162.68	ok		crafted										
19688		159.65	ok		crafted										
19685		159.27	ok		crafted										
60910		157.61	ok		dungeon										
13944		153.02	ok		dungeon										
19439		152.96	ok		bwl										
15064		148.64	ok		crafted										
12793		148.61	ok		dungeon										
61023		147.3	ok		dungeon										
14637		146.92	ok		dungeon										
80617		146.8	ok	H	rep										
80517		146.78	ok	A	rep										
61543		145.59	ok		rare										
12603		136.61	ok		dungeon										
13378		132.06	ok		dungeon										
15056		131.99	ok		crafted										
65022		127.82	ok		crafted										
16721		127.5	ok		dungeon										
81218		123.8	ok	H	rep										
80758		120.86	ok		dungeon										
18478		110.8	ok		dungeon										
17742		110.09	ok		dungeon										
15085		106.1	ok		dungeon										
61613		69.9	ok		rare										
33388		278.49	ok		th										
#R
#S	Wrists	1
55089		218.73	ok		kara40										
47384		161.45	ok		naxx										
21602		159.01	ok		aq40										
61212		145.63	ok		es										
51783		143.5	ok		world										
42193		136.4	ok		th										
47357		121.56	ok		bwl										
19587		111.01	pvp		pvp	p	Outrider's / Warsong equivalent		Warsong Outriders reputation (WSG)						
20615		107.61	ok		wbl										
33363		107.31	ok		th										
22668		106.27	ok		naxx										
83433		102.79	ok		pvp	p			Blood Ring reputation						
12966		101.11	ok		dungeon										
19687		99.6	ok		crafted										
19146		98.78	ok		mc										
47341		98.5	ok		mc										
61449		98.45	ok		kara10										
22663		96.5	ok		crafted										
20681		94.93	ok		rep										
21491		91.86	ok		aq20										
61357		87.79	ok		crafted										
61188		85.38	check		crafted										
18375		84.58	ok		dungeon										
22204		81.92	ok		dungeon										
21708		80.2	ok		aq40										
83263		76.38	ok		rare										
14550		73.67	ok		rare										
18700		69.95	ok		dungeon										
58251		64.3	ok		rep										
13120		63.92	ok		rare										
16710		62.38	ok		dungeon										
61565		61.5	ok		dungeon										
18710		61.34	ok		pvp	p			Blood Ring reputation						
61021		48.7	ok		dungeon										
16714		38.8	ok		dungeon										
47349		58.94	ok		bwl										
47375		96.23	ok		naxx										
#R
#S	Gloves	1
55125		206.08	ok		kara40										
21605		202.81	ok		aq40										
21672		188.5	ok		aq40										
47385		184.82	ok		naxx										
60729		167.23	ok	A	rep										
55553		162.64	check		aq40										
21682		161.88	ok		aq40										
47358		159.01	ok		bwl										
21278		157.07	ok		crafted										
83430		155.75	ok		pvp	p			Blood Ring reputation						
83463		152.58	ok		dungeon										
21501		147.41	ok		aq20										
19686		144.99	ok		crafted										
15063		143.69	ok		crafted										
18544		138.67	ok		world										
20259		137.89	ok		zg										
47342		137.42	ok		mc										
33533		137.36	ok		pvp	pT			3,000 honor						
18823		134.7	ok		mc										
13258		134.31	ok		dungeon										
61267		134.07	ok		kara10										
22662		127.38	ok		crafted										
19869		126.5	ok		zg										
33226		121.1	ok		pvp	p									
80520		118.84	ok	A	rep										
80620		118.8	ok	H	rep										
13957		117.36	ok		dungeon										
21458		110.2	ok		aq20										
19049		109.56	ok		rep										
61057		108.99	ok		dungeon										
867		104.18	ok		rare	O									
14640		99.11	ok		dungeon										
60504		98.42	ok		dungeon										
13395		96.65	ok		dungeon										
16712		96.23	ok		dungeon										
18744		85.2	ok		dungeon										
51023		82.99	ok		rare										
60541		82.34	ok		dungeon										
18377		79.33	ok		dungeon										
12114		75.27	ok		dungeon										
18344		72.4	ok		dungeon										
61499		72.38	ok		dungeon										
81378		71.7	ok		rare										
61518		64.7	ok		rare										
33389		220.13	ok		th										
#R
#S	Waist	1
21586		216.76	ok		aq40										
55357		216.36	ok		kara40										
47386		198.8	ok		naxx										
47359		171.27	ok		bwl										
21675		162.24	ok		aq40										
83447		162	ok		dungeon										
61359		158.39	ok		crafted										
19396		144.58	ok		bwl										
47343		140.07	ok		mc										
20190		139.7	ok		rep										
33273		133.9	ok		th										
81265		133.1	ok		mc										
83429		128.57	ok		pvp	p			Blood Ring reputation						
19163		118.1	ok		mc										
60550		116.2	ok		dungeon										
13252		115.4	ok		dungeon										
80519		112.32	ok	A	rep										
80619		112.3	ok	H	rep										
19149		106.59	ok		crafted										
19089		104.3	ok		rep										
19093		104.25	ok	A	pvp	p			Frostwolf reputation (AV)						
13118		102.94	ok		rare										
14502		99.89	ok		dungeon										
11686		99	ok		dungeon										
14636		98.41	ok		dungeon										
20261		98.38	ok		zg										
19044		96.69	ok		rep										
16713		94.47	ok		dungeon										
18505		93.34	ok		dungeon										
22325		86.35	ok		dungeon										
18451		85.31	ok		dungeon										
81221		84.3	ok	H	rep										
22761		82.1	ok		crafted										
15088		79.3	ok		dungeon										
20045		139.7	ok	A	rep										
#R
#S	Legs	1
47405		288.87	ok		kara40										
47387		260.57	ok		naxx										
20627		255.91	ok		wbl										
23071		253.5	ok		naxx										
55109		253.45	ok		kara40										
47370		243.96	ok		aq40										
33326		242.7	ok		th										
47360		234.23	ok		mc										
22740		225.3	ok		pvp	p									
22749		225.28	pvp		pvp	p	Outrider's Leather Pants		Warsong Outriders reputation (WSG)						
61358		215.66	ok		crafted										
65025		212.3	ok		crafted										
47344		205.67	ok		mc										
83431		199.43	ok		pvp	p			Blood Ring reputation						
22750		199.29	pvp		pvp	p	Outrider's Lizardhide Pants		Warsong Outriders reputation (WSG)						
33534		194.88	ok		pvp	pT			4,000 honor						
61265		193.27	ok		kara10										
15062		183.14	ok		crafted										
55502		175.1	ok		world										
55525		165.7	ok		crafted										
20665		165.51	ok		rep										
65037		161.08	ok		crafted										
80521		158.2	ok	A	rep										
80621		158.2	ok	H	rep										
33223		151.6	ok		pvp	p									
15065		147.76	ok		crafted										
18736		146.56	ok		dungeon										
19889		144.05	ok		zg										
16709		141.55	ok		dungeon										
14638		141.1	ok		dungeon										
16719		127.7	ok		dungeon										
15057		124.5	ok		crafted										
81365		121.4	ok		rare										
12963		120.6	ok		dungeon										
83454		116	ok		dungeon										
18298		110	ok		dungeon										
15087		101	ok		crafted										
60797		97.9	ok		dungeon										
11821		96.54	ok		dungeon										
33390		246.23	ok		th										
47399		170.57	ok		kara40										
#R
#S	Boots	1
47388		264.21	ok		naxx										
55104		262.15	ok		kara40										
19381		258.98	ok		bwl										
47361		211.48	ok		bwl										
47406		202.32	ok		kara40										
23073		201.28	ok		naxx										
55092		193.41	ok		kara40										
47371		192.87	ok		aq40										
21645		185.97	ok		aq40										
21613		172.23	ok		aq40										
47345		164.73	ok		mc										
33345		155.5	ok		th										
65027		155.28	ok		crafted										
20186		154.9	ok	H	rep										
20052		154.87	pvp	A	rep	p	Defiler's Leather Boots		Defilers reputation (Arathi Basin)						
61271		152.75	ok		kara10										
21493		152.68	ok		aq20										
65100		151.42	ok		wbl										
21532		150.77	ok		aq20										
58212		148.34	ok		dungeon										
33535		144.82	ok		pvp	pT			3,000 honor						
83432		135.11	ok		pvp	p			Blood Ring reputation						
19906		133.64	ok		zg										
33074		132.4	ok		bwl										
60807		131.03	ok		dungeon										
20053		125.5	ok	A	rep										
20167		125.5	ok	H	rep										
83442		120.51	ok		dungeon										
61005		118.89	ok		rep										
22472		116.55	check		dungeon										
58230		115.5	ok		rep										
80618		114.7	ok	H	rep										
80518		114.65	ok	A	rep										
13210		109.08	ok		dungeon										
14641		106.94	ok		dungeon										
11675		103.8	ok		dungeon										
33252		99.2	ok		th										
65023		95.96	ok		crafted										
18506		95.51	ok		dungeon										
12553		95.12	ok		dungeon										
60568		94.7	ok		dungeon										
18043		94.16	ok		dungeon										
16982		93.8	ok		rep										
16711		90.72	ok		dungeon										
18476		90	ok		dungeon										
18716		87.95	ok		dungeon										
7390		83.83	ok		dungeon										
19052		77.2	ok		rep										
17728		77.05	ok		dungeon										
22760		72.8	ok		crafted										
61327		66.66	ok		dungeon										
61587		64.1	ok		rare										
81219		55.6	ok	H	rep										
33391		166.76	ok		th										
47353		101.62	ok		bwl										
#R
#S	Rings	2
47389		144.2	ok		naxx										
55123		139.6	ok		kara40										
33269		136.7	ok		th										
23018		135.1	ok		naxx										
33275		126.6	ok		th										
17063		119.32	ok		mc										
19384		114.9	ok		bwl										
23038		113.9	ok		naxx										
55353		112.94	ok		kara40										
33259		110.35	ok		th										
21205		102.38	ok		soon										
19325		102.1	ok		pvp										
55508		100.1	ok		kara40										
83237		99.45	ok		wbl										
56062		98.9	ok		bwl										
21408		97.61	ok		aq20										
21601		95.58	ok		aq40										
19432		93.94	ok		bwl										
61195		92.4	ok		es										
21677		92.2	ok		aq40										
21477		85.9	ok		aq20										
21200		84.62	ok		soon										
18821		84.4	ok		mc										
19376		83.58	ok		bwl										
18879		82.6	ok		mc										
21596		79.79	ok		aq40										
18813		79.21	ok		ony										
60006		76.4	ok		pvp										
56094		75.76	ok		crafted										
19925		75.68	ok		zg										
21182		75.1	ok		rep										
20624		74.14	ok		wbl										
2246		70.39	ok		rare										
17713		69.3	ok		dungeon										
22722		68.6	ok		zg										
19514		67.24	ok		pvp										
19510		67.2	ok	H	pvp	p									
33249		66.6	ok		th										
60366		66.2	ok		pvp	p			Blood Ring reputation						
61545		66.1	ok		rare										
80760		65.95	ok		dungeon										
21695		64.4	ok		aq40										
21196		63.9	ok		soon										
19898		63.4	ok		zg										
33214		61.9	ok		pvp	p									
20721		60.64	ok		rep										
18500		59.65	ok		dungeon										
18522		59.4	ok		dungeon										
19873		57.58	ok		zg										
61262		57.5	ok		kara10										
13098		57.2	ok		dungeon										
83239		56.1	ok		wbl										
11118		56.1	ok		dungeon										
50189		55.31	ok		dungeon										
21189		53.7	ok		rep										
41062		53.6	ok		rare										
22961		53.38	ok		naxx										
13373		53.11	ok		dungeon										
22255		49.64	ok		dungeon										
60793		46.19	ok		dungeon										
55228		45.05	check		crafted										
22331		45.02	ok		dungeon										
81367		44	ok		rare										
18302		44	ok		dungeon										
20600		44	ok		wbl										
18701		43.35	ok		dungeon										
22680		41.9	ok		rep										
21526		41.8	ok		world										
11669		40.8	ok		dungeon										
55259		40.3	ok		dungeon										
61533		40	ok		rare										
23028		39.6	ok		naxx										
60561		39.6	ok		dungeon										
60499		39.26	ok		dungeon										
83264		39.05	ok		rare										
55258		39	ok		crafted										
61034		38.6	ok		dungeon										
55359		37.4	check		crafted										
10780		37.4	ok		dungeon										
22326		36.8	ok		dungeon										
83268		36.1	ok		rare										
60334		35.5	ok		dungeon										
33123		35.2	ok		rep										
17045		33	ok		dungeon										
58209		33	ok		mc										
61530		33	ok		rare										
56065		32.4	ok		crafted										
35002		29.4	ok		pvp	pT			1,150 honor						
19912		24.2	ok		zg										
35004		15.4	ok		pvp	pT			1,150 honor						
18399		28.59	ok		rep										
19397		26.6	ok		bwl										
55263		18.84	ok		crafted										
58256		2.76	ok		rep										
61004		37.6	ok		rep										
61251		26.6	ok		kara10										
33328		26.6	ok		th										
58088		50.8	ok		mc										
60547		0	ok		dungeon										
#R
#S	Trinkets	2
22954		327.9	ok		naxx	P									
23206		150	ok		naxx	O									
17774		104.48	ok		dungeon	P									
19406		128.2	ok		bwl										
23041		107.3	ok		naxx										
61194		104.8	ok		es										
60559		92.6	ok		dungeon										
55131		84	ok		kara40										
60501		79.8	ok		dungeon										
61816		79.2	ok		kara10										
14557		66.5	ok		rare										
13966		59.4	ok		dungeon										
80674		56.1	ok		dungeon										
58247		55	ok	H	pvp	pT									
55275		55	ok		kara40										
61299		53.2	ok		kara10										
13965		51.6	ok		dungeon										
33153		50	ok		ony										
11811		49.5	ok		dungeon										
33177		48.6	ok		rep										
61511		48.5	ok		rare										
61059		47.85	ok		dungeon										
33211		47.8	ok		pvp	p									
21180		46.7	ok		rep										
55101		43.4	ok		kara40										
17082		35.2	ok		mc										
18537		34	ok		dungeon										
58211		33.3	ok		mc										
61585		33.2	ok		pvp	p			Blood Ring reputation						
33081		33	ok		bwl										
33248		33	ok		th										
33277		33	ok		th										
84504		33	ok		es										
33149		27	ok		ony										
55268		26.4	ok		crafted										
55364		26	ok		crafted										
61263		25	ok		kara10										
23570		10.8	ok		aq40										
35005		0	ok		pvp	pT			1,600 honor						
11815		20	ok		dungeon										
33308		0	ok		th										
11810		3.22	ok		dungeon										
17902		0	ok	A	rep										
17903		0	ok	A	rep										
17904		0	ok	A	rep										
17907		0	ok	H	rep										
17908		0	ok	H	rep										
17909		0	ok	H	rep										
18370		0	ok		dungeon										
19024		0	ok		rep										
19431		5.98	ok		bwl										
33244		23.55	ok		th										
55363		50.8	ok		crafted										
60570		7.85	ok		dungeon										
65105		0	ok		wbl										
13209		0	ok		dungeon										
18406		3.22	ok		ony										
19948		0	ok		zg										
21181		0	ok		rep										
21647		0	ok		aq40										
21670		0	ok		aq40										
23001		0	ok		naxx										
33276		0	ok		th										
33284		0	ok		th										
61014		0	ok		dungeon										
#R
#S	2H Weapon	1
22632		714.8	ok		naxx										
22798		602.8	ok		naxx										
55116		586.87	ok		kara40										
33305		461.6	ok		th										
23039		441.05	ok		naxx										
19357		393.89	ok		bwl										
33150		379.72	ok		ony										
21635		370.57	ok		aq40										
33905		325.8	ok		pvp	pT			18,000 honor						
84503		319.14	ok		es										
61650		316.63	ok		es										
19358		292.8	ok		bwl										
18803		265	ok		mc										
61044		259.8	ok		dungeon										
84603		256.95	ok		rep										
19946		228.2	ok		zg										
19167		219.8	ok		dungeon										
19944		202	ok		zg										
55495		198.4	ok		world										
50429		183.9	ok		dungeon										
81369		182.4	ok		rare										
83440		172.8	ok		dungeon										
55100		171	ok		kara40										
80538		163.4	ok	A	rep										
80531		163.4	ok	A	rep										
80631		163.4	ok	H	rep										
80638		163.4	ok	H	rep										
83461		161.1	ok		dungeon										
33901		157.8	ok		pvp	pT			18,000 honor						
18531		140.58	ok		dungeon										
60498		136	ok		dungeon										
61595		130.1	ok		dungeon										
20696		128.8	ok		rare										
19323		126.4	ok		rep										
61264		125.95	ok		kara10										
13056		125.4	ok		rare										
943		114.6	ok		rare										
55272		100.5	ok		crafted										
12776		98.6	ok		crafted										
11921		97.6	ok		dungeon										
21703		92.4	ok		aq40										
13167		90.2	ok		dungeon										
13372		90.2	ok		dungeon										
55037		85.1	ok	A	rep										
18725		81.8	ok		dungeon										
41076		80.1	ok		es										
13047		77	ok		rare										
61277		77	ok		kara10										
61030		70.7	ok		dungeon										
22314		69	ok		dungeon										
13937		66	ok		dungeon										
21806		66	ok		aq20										
60413		65.4	ok		dungeon										
55504		64.7	ok		world										
61534		63.5	ok		rare										
17182		52.8	ok		mc										
9449		43.05	ok		dungeon										
12796		33	ok		dungeon										
11803		30.8	ok		dungeon										
33140		24.8	ok		rep										
17073		22	ok		mc										
40080		11	ok		dungeon										
18502		57.4	ok		dungeon										
20660		82.64	ok		rep										
22208		52.8	ok		dungeon										
22801		106	ok		naxx										
22809		90.4	ok		naxx										
60383		29.53	ok		rare										
61208		26.6	ok		es										
61532		57.2	ok		rare										
83262		57.2	ok		rare										
13393		0	ok		dungeon										
14531		0	ok		dungeon										
19963		0	ok		zg										
#R
#S	1H Weapon	1
55276		467.9	ok		kara40										
21268		355.18	ok		aq40										
22988		350.6	ok		naxx										
20580		300.2	ok		wbl										
21407		265.29	ok		aq20										
51797		206	ok		world										
55115		110.3	ok		kara40										
22808		108.1	ok		naxx										
21244		95.3	ok		aq40										
22804		93.8	ok		naxx										
23044		92.1	ok		naxx										
22802		87	ok		naxx										
18376		79.2	ok		dungeon										
21522		71	ok		aq40										
19365		69.8	ok		bwl										
18805		67.6	ok		mc										
33908		67.4	ok		pvp	pT			14,000 honor						
33911		67.4	ok		pvp	pT			14,000 honor						
33914		67.4	ok		pvp	pT			14,000 honor						
60416		66	ok		dungeon										
21715		65.6	ok		aq20										
55041		65.4	ok	A	rep										
84600		62.5	ok		rep										
22384		61.9	ok		crafted										
61740		60.8	ok		es										
81004		60.1	ok		aq20										
21126		60	ok		aq40										
58257		58.5	ok		rep										
60003		54.6	ok		aq40										
19896		54.4	ok		zg										
19859		53.8	ok		zg										
21498		53	ok		aq20										
55347		51.6	ok		kara40										
11805		50.6	ok		dungeon										
19335		50.2	ok		bwl										
19346		49	ok		bwl										
55494		45.6	ok		world										
61063		44.2	ok		dungeon										
13006		44	ok		rare										
33312		42.3	ok		th										
18683		41.8	ok		dungeon										
21837		41.4	ok		aq40										
80528		41.2	ok	A	rep										
80530		41.2	ok	A	rep										
80628		41.2	ok	H	rep										
80630		41.2	ok	H	rep										
5267		37.7	ok		rare										
19542		37.4	ok	H	pvp	p									
19546		37.4	ok		pvp	p									
83445		37.4	ok		dungeon										
22404		36.4	ok		dungeon										
11964		36.1	ok		dungeon										
24222		35.6	ok		rare										
868		35.3	ok		rare										
58216		35.2	ok		rep										
12783		34.6	ok		dungeon										
61001		34.2	ok		rep										
60410		33.5	ok		dungeon										
18462		33	ok		dungeon										
19104		33	ok		rep										
13368		30	ok		dungeon										
22317		29.8	ok		dungeon										
18044		26.4	ok		dungeon										
60486		26.4	ok		wbl										
22322		25.8	ok		dungeon										
33242		25.8	ok		th										
81360		25.8	ok		rare										
20578		20.4	ok		wbl										
13204		19.8	ok		dungeon										
19170		19.8	ok		dungeon										
61541		16	ok		rare										
19099		15.7	ok		rep										
19100		15.7	ok		rep										
18203		6.3	ok		mc										
18671		11	ok		rep										
18878		44.2	ok		mc										
20657		35	ok		rep										
61255		26.6	ok		kara10										
61278		10.99	ok		kara10										
81372		14.13	ok		rare										
83446		23.24	ok		dungeon										
12709		0	ok		dungeon										
18758		0	ok		dungeon										
19166		0	ok		rep										
19961		0	ok		zg										
60422		0	ok		dungeon										
60806		0	ok		dungeon										
#R
#S	Off-hand	1
83481		118.43	ok		wbl										
60431		116.52	ok		dungeon										
33266		105.4	ok		th										
55279		102.45	ok		kara40										
55244		62.06	ok		crafted										
61055		53.9	ok		dungeon										
33282		47.8	ok		th										
13385		47.76	ok		dungeon										
16768		22	ok		th										
33260		48.6	ok		th										
#R
#S	Idol	1
#R
]]
OG_DATA.parts.ench_bear = [[
#G	Head
61081	Gift of ferocity		check			
18329	Lesser Arcanum of Rapidity	26.6	ok		B	Haste:1
11645	Lesser Arcanum of Voracity (strength)	17.6	ok			Strength:8
11647	Lesser Arcanum of Voracity (agility)	12.56	ok			Agility:8
#G	Neck/Ring
56014	Stunning Imperial Gemstone	17.91	ok		B	Stamina:3|Strength:3|Agility:3
56015	Azerothian Ruby Gemstone	13.2	ok		B	Strength:6
56017	Tempered Azerothian Gemstone	13.2	ok		B	Stamina:6
56056	Burning star Gemstone	11	ok			Strength:5
56008	Briliant Opal Gemstone	9.42	ok			Agility:6
#G	Shoulders
61437	Sigil of Quickness	53.2	ok		B	Haste:2
23548	Might of the scourge	51.8	ok	naxx		AP:26|Crit +:1
23549	Fortitude of the scourge	42.2	ok	naxx	B	Armor:100|Stamina:16
65033	Zandalar Signet of Tenacity	30.8	ok			Stamina:14
20077	Zandalar Signet of Might	30	ok			AP:30
61438	Sigil of penetration	20	ok			Armor Pen:40
#G	Cloak
	Enchant Cloak - Superior Defense	4.9	ok		B	Armor:70
	Enchant Cloak - Lesser Agility	4.71	ok		B	Agility:3
#G	Chest
	Enchant Chest - Greater Stats	23.88	ok		B	Stamina:4|Strength:4|Agility:4
	Enchant Chest - Stats	17.91	ok			Stamina:3|Strength:3|Agility:3
#G	Wrists
	Enchant Bracer - Vampirism		ok			
	Enchant Bracer - Superior Stamina	19.8	ok		B	Stamina:9
	Enchant Bracer - Superior Strength	19.8	ok		B	Strength:9
	Enchant Bracer - Greater Strength	15.4	ok			Strength:7
	Enchant Bracer - Greater Agility	10.99	ok			Agility:7
	Enchant Bracer - Greater Deflection	2.3	ok			Defense:5
#G	Gloves
	Enchant Gloves - Threat		ok	aq40		
	Enchant Gloves - Minor Haste	26.6	ok			Haste:1
	Enchant Gloves - Superior Agility	23.55	ok	aq40		Agility:15
	Enchant Gloves - Major Strength	19.8	ok			Strength:9
	Enchant Gloves - Greater Strength	15.4	ok			Strength:7
	Enchant Gloves - Greater Agility	10.99	ok			Agility:7
#G	Waist
61810	Bloody belt buckle		ok			
61781	Iron Belt buckle	12.5	ok		B	Armor Pen:25
61782	Mithril Belt Buckle	9.42	ok			Agility:6
61780	Bronze Belt Buckle	4.4	ok			Stamina:2
#G	Legs
18329	Lesser Arcanum of Rapidity	26.6	ok		B	Haste:1
92005	Invocation of Shattering	20	check			Armor Pen:40
11645	Lesser Arcanum of Voracity (strength)	17.6	ok			Strength:8
11647	Lesser Arcanum of Voracity (agility)	12.56	ok			Agility:8
#G	Boots
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Vampirism		ok			
	Enchant Boots - Superior Stamina	33	ok			Stamina:15
	Enchant Boots - Greater Agility	10.99	ok			Agility:7
	Enchant Boots - Agility	7.85	ok			Agility:5
#G	2H Weapon
6043	Iron counterweight	79.8	ok		B	Haste:3
	Enchant 2H Weapon - Agility	39.25	ok			Agility:25
#G	1H Weapon
	Enchant Weapon - Strength	33	ok		B	Strength:15
	Enchant Weapon - Agility	23.55	ok			Agility:15
]]
OG_DATA.parts.sheet_resto = [[
#S	Head	1
19132			ok		world										
20628			ok		wbl										
22720			ok		zg										
19375			ok		bwl										
51789			ok		world										
60408			ok		dungeon										
65102			ok		wbl										
16900			ok		ony										
83451			ok		dungeon										
18490			ok		dungeon										
83530			ok		wbl										
61187			ok		crafted										
14140			ok		crafted										
19886			ok		zg										
56060			ok		crafted										
22689			ok		rep										
56064			ok		crafted										
55368			ok		crafted										
16834			ok		mc										
83428			ok		pvp										
51777			ok		world										
61548			ok		rare										
55105			ok		kara40										
21615			ok		aq40										
21669			ok		aq40										
22490			ok		naxx										
47362			ok		aq40										
41077			ok		aq40										
23035			ok		naxx										
21472			ok		aq20										
13102			ok		rare										
22267			ok		dungeon										
18727			ok		dungeon										
2721			ok		rare										
33566			ok		pvp	pT			5,000 honor						
3075			ok		rare										
11839			ok		dungeon										
12604			ok		dungeon										
12960			ok		dungeon										
13113			ok		rare										
13390			ok		dungeon										
14539			ok		dungeon										
16686			ok		dungeon										
16693			ok		dungeon										
16698			ok		dungeon										
16707			ok		dungeon										
16720			ok		dungeon										
18526			ok		dungeon										
19999			ok		crafted										
21484			ok		aq20										
21517			ok		aq40										
22225			ok		dungeon										
22302			ok		dungeon										
22407			ok		dungeon										
22757			ok		crafted										
23032			ok		naxx										
33128			ok		rep										
33261			ok		th										
33343			ok		th										
51740			ok		wbl										
55518			ok		crafted										
58226			ok		rep										
60385			ok		rare										
60419			ok		dungeon										
60489			ok		wbl										
60490			ok		wbl										
60540			ok		dungeon										
60724			ok	A	rep										
61252			ok		kara10										
61701			ok		dungeon										
65026			ok		crafted										
80850			ok		rep										
83472			ok		dungeon										
11808			ok		dungeon										
13986			ok		dungeon										
21353			ok		aq40										
22109			ok		dungeon										
33095			ok		bwl										
33325			ok		th										
33380			ok		th										
33674			ok		th										
47330			ok		mc										
47338			ok		mc										
47346			ok		ony										
47367			ok		aq40										
47372			ok		naxx										
47381			ok		naxx										
47390			ok		kara40										
47396			ok		kara40										
47402			ok		kara40										
82950			ok		dungeon										
#R
#S	Neck	1
19885			ok		zg										
61015			ok		dungeon										
18814			ok		mc										
18723			ok		dungeon										
83274			ok		rare										
17109			ok		mc										
55496			ok		world										
61012			ok		rep										
22657			ok		rep										
19426			ok		rep										
19923			ok		zg										
22327			ok		dungeon										
23125			ok		dungeon										
60412			ok		dungeon										
83233			ok		wbl										
56072			ok		crafted										
19371			ok		bwl										
81374			ok		rare										
18317			ok		dungeon										
22403			ok		dungeon										
19876			ok		zg										
13141			ok		dungeon										
21712			ok		aq40										
55112			ok		kara40										
23036			ok		naxx										
21507			ok		aq20										
21690			ok		aq40										
21608			ok		aq40										
23057			ok		naxx										
21531			ok		aq40										
19096			ok		pvp										
19098			ok		pvp										
35007			ok		pvp	pT			2,500 honor						
1443			ok		rare										
10829			ok		dungeon										
12103			ok		dungeon										
12929			ok		dungeon										
13002			ok		rare										
13960			ok		dungeon										
14558			ok		rare										
18289			ok		dungeon										
18397			ok		dungeon										
18678			ok		rep										
18691			ok		dungeon										
20622			ok		wbl										
20685			ok		rep										
21529			ok		aq40										
21678			ok		aq40										
22943			ok		naxx										
22947			ok		naxx										
33143			ok		rep										
33238			ok		th										
33302			ok		th										
51045			ok		dungeon										
55078			ok		kara40										
55097			ok		kara40										
58221			ok		rep										
60420			ok		dungeon										
60564			ok		dungeon										
60790			ok		dungeon										
61029			ok		dungeon										
61522			ok		es										
80853			ok		rep										
19613			ok		dungeon										
21504			ok		aq20										
22149			ok		dungeon										
33216			ok		pvp										
47395			ok		kara40										
47401			ok		kara40										
60497			ok		dungeon										
61193			ok		es										
61703			ok		dungeon										
81016			ok		dungeon										
83458			ok		dungeon										
#R
#S	Shoulders	1
18810			ok		mc										
19928			ok		zg										
16902			ok		bwl										
61360			ok		crafted										
81167			ok	H	rep										
19370			ok		bwl										
84601			ok		rep										
16836			ok		mc										
14139			ok		crafted										
22405			ok		dungeon										
51787			ok		world										
83427			ok		pvp										
20060			ok		pvp										
20175			ok		pvp										
18681			ok		dungeon										
61027			ok		dungeon										
51047			ok		dungeon										
18528			ok		dungeon										
13867			ok		crafted										
22412			ok		dungeon										
55512			ok		kara40										
21694			ok		aq40										
22491			ok		naxx										
22983			ok		naxx										
55126			ok		kara40										
61214			ok		es										
47368			ok		aq40										
21468			ok		aq20										
15061			ok		crafted										
33567			ok		pvp	pT			4,000 honor						
11685			ok		dungeon										
11782			ok		dungeon										
13013			ok		rare										
13116			ok		rare										
13185			ok		dungeon										
13257			ok		dungeon										
13374			ok		dungeon										
14503			ok		dungeon										
14538			ok		dungeon										
14633			ok		dungeon										
16689			ok		dungeon										
16695			ok		dungeon										
16701			ok		dungeon										
16718			ok		dungeon										
16980			ok		crafted										
18720			ok		dungeon										
18757			ok		dungeon										
19050			ok		crafted										
19059			ok		crafted										
19689			ok		crafted										
20633			ok		wbl										
21686			ok		aq40										
22305			ok		dungeon										
22758			ok		crafted										
22968			ok		naxx										
33274			ok		th										
33310			ok		th										
33368			ok		crafted										
50193			ok		dungeon										
51781			ok		world										
55519			ok		crafted										
61356			ok		crafted										
81361			ok		rare										
83448			ok		dungeon										
83464			ok		dungeon										
21354			ok		aq40										
22112			ok		dungeon										
33233			ok		pvp										
33381			ok		th										
33675			ok		th										
47331			ok		mc										
47339			ok		mc										
47347			ok		bwl										
47363			ok		aq40										
47373			ok		naxx										
47391			ok		kara40										
47397			ok		kara40										
47403			ok		kara40										
#R
#S	Cloak	1
18510			ok		dungeon										
51732			ok		wbl										
19430			ok		bwl										
18208			ok		world										
19870			ok		zg										
19378			ok		bwl										
60500			ok		dungeon										
51730			ok		wbl										
19530			ok		pvp										
19526			ok		pvp										
18389			ok		dungeon										
19857			ok		zg										
22711			ok		zg										
50430			ok		dungeon										
17078			ok		ony										
61544			ok		rare										
18350			ok		dungeon										
80506			ok	A	rep										
80606			ok	H	rep										
83465			ok		dungeon										
61593			ok		dungeon										
81122			ok		dungeon										
55352			ok		kara40										
22960			ok		naxx										
21583			ok		aq40										
23050			ok		naxx										
55118			ok		kara40										
22731			ok		aq40										
23017			ok		naxx										
21470			ok		aq20										
11677			ok		dungeon										
11812			ok		dungeon										
12608			ok		dungeon										
12967			ok		dungeon										
12968			ok		dungeon										
13122			ok		rare										
13376			ok		dungeon										
13386			ok		dungeon										
17061			ok		dungeon										
18496			ok		dungeon										
18743			ok		dungeon										
18811			ok		mc										
19085			ok	H	pvp										
19086			ok	A	pvp										
20691			ok		rep										
20697			ok		rare										
21697			ok		aq40										
22330			ok		dungeon										
33129			ok		rep										
33251			ok		th										
33270			ok		th										
33306			ok		th										
51048			ok		dungeon										
55056			ok		crafted										
55084			ok		kara40										
55274			ok		kara40										
58208			ok		mc										
58224			ok		rep										
81373			ok		rare										
83456			ok		dungeon										
18382			ok		dungeon										
20579			ok		wbl										
33096			ok		bwl										
33215			ok		pvp										
33217			ok		pvp										
51731			ok		wbl										
58258			ok		rep										
61261			ok		kara10										
#R
#S	Chest	1
51736			ok		wbl										
51737			ok		wbl										
65021			ok		crafted										
61250			ok		kara10										
13346			ok		dungeon										
51738			ok		wbl										
61002			ok		rep										
16897			ok		bwl										
18486			ok		dungeon										
20635			ok		wbl										
19838			ok		zg										
19145			ok		mc										
60794			ok		dungeon										
61284			ok		kara10										
16833			ok		mc										
21183			check		rep										
83426			ok		pvp										
65003			ok		world										
41063			ok		rare										
60542			ok		dungeon										
81066			ok		crafted										
13314			ok		dungeon										
21663			ok		aq40										
22488			ok		naxx										
61206			ok		es										
23220			ok		naxx										
21357			ok		aq40										
21499			ok		aq20										
21671			ok		aq40										
21838			ok		aq40										
15059			ok		crafted										
18385			ok		dungeon										
18373			ok		dungeon										
33568			ok		pvp	pT			5,000 honor						
10806			ok		dungeon										
11924			ok		dungeon										
12462			ok		dungeon										
13378			ok		dungeon										
13388			ok		dungeon										
14136			ok		crafted										
14138			ok		crafted										
14626			ok		dungeon										
15066			ok		crafted										
16688			ok		dungeon										
16690			ok		dungeon										
16700			ok		dungeon										
16706			ok		dungeon										
16721			ok		dungeon										
18532			ok		dungeon										
19156			ok		crafted										
19399			ok		bwl										
19682			ok		crafted										
19688			ok		crafted										
20032			ok		zg										
21527			ok		aq40										
21696			ok		aq40										
22301			ok		dungeon										
22409			ok		dungeon										
22652			ok		crafted										
22756			ok		crafted										
23085			ok		soon										
33077			ok		bwl										
33313			ok		th										
55043			ok		crafted										
55052			ok		crafted										
55520			ok		crafted										
58237			ok		mc										
60425			ok		dungeon										
61023			ok		dungeon										
61061			ok		dungeon										
61269			ok		kara10										
61524			ok		es										
61543			ok		rare										
80512			ok	A	rep										
80612			ok	H	rep										
22113			ok		dungeon										
33232			ok		pvp										
33382			ok		th										
33676			ok		th										
41702			ok		rep										
41703			ok		rep										
47332			ok		mc										
47340			ok		mc										
47348			ok		bwl										
47364			ok		aq40										
47369			ok		aq40										
47374			ok		naxx										
47392			ok		kara40										
47398			ok		kara40										
47404			ok		kara40										
#R
#S	Wrists	1
16904			ok		bwl										
60795			ok		dungeon										
19840			ok		zg										
61245			ok		kara10										
50431			ok		dungeon										
19374			ok		bwl										
18525			ok		dungeon										
22667			ok		rep										
23129			ok		dungeon										
19595			ok		pvp										
61362			ok		crafted										
16830			ok		mc										
56096			ok		crafted										
20626			ok		wbl										
21186			check		rep										
13208			ok		dungeon										
61282			ok		kara10										
18497			ok		dungeon										
19135			ok		world										
15092			ok		crafted										
60548			ok		dungeon										
18263			ok		mc										
55130			ok		kara40										
21604			ok		aq40										
47384			ok		naxx										
23021			ok		naxx										
21611			ok		aq40										
55106			ok		kara40										
21464			ok		aq20										
21496			ok		aq20										
12626			ok		dungeon										
13107			ok		rare										
13958			ok		dungeon										
14629			ok		dungeon										
16683			ok		dungeon										
16697			ok		dungeon										
16703			ok		dungeon										
16714			ok		dungeon										
18726			ok		dungeon										
21708			ok		aq40										
22313			ok		dungeon										
22655			ok		crafted										
23091			ok		soon										
33124			ok		rep										
33298			ok		th										
33333			ok		th										
33344			ok		th										
55036			ok	A	rep										
60423			ok		dungeon										
61357			ok		crafted										
83425			ok		pvp										
83532			ok		wbl										
22108			ok		dungeon										
22495			ok		naxx										
33364			ok		th										
47333			ok		mc										
47341			ok		mc										
47349			ok		bwl										
47375			ok		naxx										
#R
#S	Gloves	1
47358			ok		bwl										
65038			ok		crafted										
61186			ok		crafted										
12554			ok		dungeon										
20618			ok		wbl										
18309			ok		dungeon										
61040			ok		dungeon										
61298			ok		kara10										
61363			ok		crafted										
18409			ok		dungeon										
61283			ok		kara10										
16831			ok		mc										
14146			ok		crafted										
21178			check		rep										
60907			ok		rep										
80515			ok	A	rep										
80615			ok	H	rep										
13253			ok		dungeon										
12547			ok		dungeon										
13184			ok		dungeon										
22256			ok		dungeon										
19390			ok		bwl										
55285			ok		kara40										
55098			ok		kara40										
55354			ok		kara40										
21617			ok		aq40										
22493			ok		naxx										
55107			ok		kara40										
21462			ok		aq20										
21619			ok		aq40										
33569			ok		pvp	pT			3,000 honor						
10808			ok		dungeon										
13181			ok		dungeon										
16684			ok		dungeon										
16692			ok		dungeon										
16705			ok		dungeon										
16712			ok		dungeon										
16717			ok		dungeon										
16899			ok		bwl										
16979			ok		crafted										
18387			ok		dungeon										
18408			ok		crafted										
18693			ok		dungeon										
18730			ok		dungeon										
18808			ok		mc										
19369			ok		bwl										
19407			ok		bwl										
19929			ok		zg										
21458			ok		aq20										
21469			ok		aq20										
21585			ok		aq40										
21689			ok		aq40										
21888			ok		aq40										
22304			ok		dungeon										
22654			ok		crafted										
23084			ok		soon										
23128			ok		dungeon										
33127			ok		rep										
33240			ok		th										
33272			ok		th										
33303			ok		th										
33367			ok		crafted										
42192			ok		crafted										
51023			ok		rare										
55050			ok		crafted										
58229			ok		rep										
60424			ok		dungeon										
81378			ok		rare										
83421			ok		pvp										
22110			ok		dungeon										
33383			ok		th										
33677			ok		th										
47334			ok		mc										
47350			ok		bwl										
47376			ok		naxx										
#R
#S	Waist	1
19162			ok		crafted										
83531			ok		wbl										
61254			ok		kara10										
16903			ok		bwl										
19400			ok		bwl										
18391			ok		dungeon										
18327			ok		dungeon										
19136			ok		mc										
60909			ok		rep										
16828			ok		mc										
61048			ok		dungeon										
22716			ok		zg										
18405			ok		dungeon										
19134			ok		world										
80514			ok	A	rep										
80614			ok	H	rep										
19839			ok		zg										
20046			ok		pvp										
20171			ok		pvp										
60386			ok		rare										
61288			ok		kara10										
19094			ok		pvp										
21582			ok		aq40										
47386			ok		naxx										
21609			ok		aq40										
55355			ok		kara40										
22730			ok		aq40										
55284			ok		kara40										
21500			ok		aq20										
21494			ok		aq20										
14553			ok		rare										
11807			ok		dungeon										
12589			ok		dungeon										
12606			ok		dungeon										
13403			ok		dungeon										
13956			ok		dungeon										
16685			ok		dungeon										
16696			ok		dungeon										
16702			ok		dungeon										
16713			ok		dungeon										
16716			ok		dungeon										
18504			ok		crafted										
18740			ok		dungeon										
19047			ok		crafted										
19090			ok	H	pvp										
19388			ok		bwl										
20539			ok		crafted										
20625			ok		wbl										
22306			ok		dungeon										
23126			ok		dungeon										
33245			ok		th										
33290			ok		th										
33315			ok		th										
42194			ok		crafted										
51784			ok		world										
58218			ok		rep										
61359			ok		crafted										
61568			ok		dungeon										
81017			ok		dungeon										
83420			ok		pvp										
18809			ok		mc										
22106			ok		dungeon										
22494			ok		naxx										
47335			ok		mc										
47343			ok		mc										
47351			ok		bwl										
47377			ok		naxx										
#R
#S	Legs	1
19385			ok		bwl										
61256			ok		kara10										
16901			ok		mc										
18875			ok		mc										
18386			ok		dungeon										
22752			ok		pvp										
22747			ok		pvp										
16835			ok		mc										
22750			ok		pvp										
22741			ok		pvp										
61361			ok		crafted										
18682			ok		dungeon										
11841			ok		dungeon										
19899			ok		zg										
14137			ok		crafted										
80516			ok	A	rep										
80616			ok	H	rep										
19165			ok		crafted										
19877			ok		zg										
61285			ok		kara10										
51025			ok		rare										
19895			ok		zg										
55085			ok		kara40										
22489			ok		naxx										
23070			ok		naxx										
21356			ok		aq40										
21461			ok		aq20										
21698			ok		aq40										
21676			ok		aq40										
33570			ok		pvp	pT			4,000 honor						
9402			ok		rare										
10807			ok		dungeon										
11823			ok		dungeon										
11929			ok		dungeon										
12965			ok		dungeon										
13169			ok		dungeon										
13170			ok		dungeon										
13206			ok		dungeon										
13389			ok		dungeon										
14545			ok		dungeon										
14577			ok		dungeon										
14632			ok		dungeon										
15060			ok		crafted										
16687			ok		dungeon										
16694			ok		dungeon										
16699			ok		dungeon										
16719			ok		dungeon										
18390			ok		dungeon										
18545			ok		world										
18745			ok		dungeon										
18872			ok		mc										
19683			ok		crafted										
20538			ok		crafted										
22271			ok		dungeon										
22303			ok		dungeon										
22342			ok		dungeon										
33255			ok		th										
33316			ok		th										
51776			ok		world										
55521			ok		crafted										
61033			ok		dungeon										
61358			ok		crafted										
83423			ok		pvp										
18298			ok		dungeon										
22111			ok		dungeon										
33231			ok		pvp										
33384			ok		th										
33678			ok		th										
47336			ok		mc										
47344			ok		mc										
47352			ok		mc										
47365			ok		aq40										
47370			ok		aq40										
47378			ok		naxx										
47387			ok		naxx										
47393			ok		kara40										
47399			ok		kara40										
47405			ok		kara40										
#R
#S	Boots	1
19437			ok		bwl										
61297			ok		kara10										
16898			ok		bwl										
20634			ok		wbl										
50190			ok		dungeon										
19131			ok		world										
60728			ok	A	rep										
13954			ok		dungeon										
18507			ok		dungeon										
19897			ok		zg										
19892			ok		zg										
80513			ok	A	rep										
80613			ok	H	rep										
61281			ok		kara10										
16829			ok		mc										
15802			ok		crafted										
22247			ok		dungeon										
18322			ok		dungeon										
22245			ok		dungeon										
65035			ok		crafted										
22275			ok		dungeon										
19684			ok		crafted										
22492			ok		naxx										
21810			ok		aq20										
21600			ok		aq40										
84502			ok		es										
47366			ok		aq40										
55081			ok		kara40										
21489			ok		aq20										
21648			ok		aq40										
11822			ok		dungeon										
33571			ok		pvp	pT			3,000 honor						
12556			ok		dungeon										
13101			ok		rare										
13282			ok		dungeon										
13369			ok		dungeon										
13391			ok		dungeon										
13398			ok		dungeon										
14631			ok		dungeon										
16682			ok		dungeon										
16691			ok		dungeon										
16704			ok		dungeon										
16715			ok		dungeon										
18102			ok		dungeon										
18295			ok		dungeon										
18697			ok		dungeon										
18735			ok		dungeon										
19056			ok		crafted										
19391			ok		bwl										
19438			ok		bwl										
20053			ok	A	rep										
20167			ok	H	rep										
20537			ok		crafted										
20631			ok		wbl										
22231			ok		dungeon										
22311			ok		dungeon										
33252			ok		th										
33264			ok		th										
33280			ok		th										
60411			ok		dungeon										
60430			ok		dungeon										
60807			ok		dungeon										
61056			ok		dungeon										
61211			ok		es										
80843			ok		rep										
81261			ok		mc										
81370			ok		rare										
83266			ok		rare										
83424			ok		pvp										
83442			ok		dungeon										
21355			ok		aq40										
22107			ok		dungeon										
33234			ok		pvp										
33385			ok		th										
33391			ok		th										
33679			ok		th										
47337			ok		mc										
47345			ok		mc										
47353			ok		bwl										
47371			ok		aq40										
47379			ok		naxx										
47394			ok		kara40										
47400			ok		kara40										
47406			ok		kara40										
#R
#S	Rings	2
19382			ok		bwl										
19140			ok		mc										
55360			ok		crafted										
60004			ok		pvp										
19863			ok		zg										
22334			ok		dungeon										
20632			ok		wbl										
13178			ok		dungeon										
19147			ok		mc										
60368			ok		pvp										
22681			ok		rep										
22721			ok		zg										
18403			ok		ony										
83460			ok		dungeon										
61004			ok		rep										
56032			ok		crafted										
19397			ok		bwl										
56031			ok		crafted										
19403			ok		bwl										
56059			ok		crafted										
17110			ok		mc										
81379			ok		rare										
18395			ok		dungeon										
19138			ok		mc										
61251			ok		kara10										
61032			ok		dungeon										
60005			ok		pvp										
22257			ok		dungeon										
83240			ok		wbl										
19522			ok		pvp										
22939			ok		naxx										
21620			ok		aq40										
55091			ok		kara40										
61205			ok		es										
23064			ok		naxx										
21709			ok		aq40										
21210			ok		soon										
23031			ok		naxx										
16058			ok		soon										
19518			ok		pvp										
13001			ok		rare										
35001			ok		pvp	pT			1,150 honor						
35003			ok		pvp	pT			1,150 honor						
35004			ok		pvp	pT			1,150 honor						
13096			ok		rare										
13283			ok		dungeon										
13345			ok		dungeon										
13392			ok		dungeon										
18103			ok		dungeon										
18314			ok		dungeon										
18398			ok		rep										
18543			ok		world										
18684			ok		dungeon										
19434			ok		bwl										
19893			ok		zg										
19905			ok		zg										
19920			ok		zg										
20682			ok		rep										
21179			ok		rep										
21483			ok		aq20										
21681			ok		aq40										
21707			ok		aq40										
21836			ok		aq40										
22326			ok		dungeon										
22339			ok		dungeon										
22433			ok		dungeon										
23025			ok		naxx										
23037			ok		naxx										
23237			ok		naxx										
33263			ok		th										
33269			ok		th										
33275			ok		th										
33281			ok		th										
50189			ok		dungeon										
51782			ok		world										
55286			ok		kara40										
55503			ok		world										
56066			ok		crafted										
56093			ok		crafted										
58222			ok		rep										
60367			ok		pvp										
60389			ok		rare										
60415			ok		dungeon										
60505			ok		dungeon										
60725			ok	A	rep										
60793			ok		dungeon										
60798			ok		dungeon										
61034			ok		dungeon										
61262			ok		kara10										
61294			ok		kara10										
61588			ok		rare										
83238			ok		wbl										
83449			ok		dungeon										
83468			ok		dungeon										
17045			ok		dungeon										
18022			ok		dungeon										
18315			ok		dungeon										
18760			ok		dungeon										
21687			ok		aq40										
33212			ok		pvp										
33218			ok		pvp										
33328			ok		th										
47380			ok		naxx										
55263			ok		crafted										
55516			ok		kara40										
55517			ok		kara40										
58088			ok		mc										
58227			ok		rep										
60334			ok		dungeon										
84506			ok		es										
#R
#S	Trinkets	2
19395			ok		bwl										
61451			ok		kara10										
18470			ok		dungeon										
19379			ok		bwl										
22268			ok		dungeon										SpellDmg:20|Healing:38
61700			ok		dungeon										
19950			ok		zg										SpellDmg:16.9|Healing:33.9
55501			ok		world										
18820			ok		mc										SpellPower:29.2
12930			ok		dungeon										
61450			ok		kara10										
60501			ok		dungeon										
61014			ok		dungeon										
11819			ok		dungeon										
81364			ok		rare										
17064			ok		ony										
60551			ok		dungeon										
13968			ok		dungeon										
61299			ok		kara10										
11832			ok		dungeon										
18371			ok		dungeon										
60559			ok		dungeon										
55363			ok		crafted										
60809			ok		dungeon										
61564			ok		dungeon										
51024			ok		rare										
55268			ok		crafted										
55124			ok		kara40										
23047			ok		naxx										
23046			ok		naxx										SpellPower:21.7
55093			ok		kara40										
21891			ok		aq40										
61209			ok		es										
84501			ok		es										
23001			ok		naxx										
35005			ok		pvp	pT			1,600 honor						
58247			ok		pvp	pT									
23027			ok		naxx										
33244			ok		th										
33276			ok		th										
33294			ok		th										
33296			ok		th										
42196			ok		crafted										
58231			ok		rep										
58254			ok		rep										
61527			ok		es										
61531			ok		rare										
83563			ok		rep										
833			ok		rare										
17082			ok		mc										
17902			ok		rep										
17903			ok		rep										
17904			ok		rep										
17907			ok		rep										
17908			ok		rep										
17909			ok		rep										
18406			ok		ony										
19287			ok		dungeon										
19290			ok		dungeon										
19955			ok		zg										
20636			ok		wbl										
21326			ok		crafted										
21625			ok		aq40										
22678			ok		rep										
33211			ok		pvp										
33284			ok		th										
55135			ok		dungeon										
61059			ok		dungeon										
61263			ok		kara10										
#R
#S	2H Weapon	1
19356			ok		bwl										
20581			ok		wbl										
61185			ok		crafted										
61454			ok		kara10										
19355			ok		bwl										
18842			ok		mc										
20069			ok		pvp										
61567			ok		dungeon										
22406			ok		dungeon										
17113			ok		world										
19909			ok		zg										
55366			ok		crafted										
11932			ok		dungeon										
21188			check		rep										
80542			ok	A	rep										
80642			ok	H	rep										
55365			ok		crafted										
22394			ok		dungeon										
22631			ok		aq40										
55348			ok		kara40										
22801			ok		naxx										
61208			ok		es										
21275			ok		aq40										
22799			ok		naxx										
22800			ok		naxx										
21273			ok		aq40										
18534			ok		dungeon										
873			ok		rare										
18717			ok		dungeon										
33902			ok		pvp	pT			18,000 honor						
33904			ok		pvp	pT			18,000 honor						
12532			ok		dungeon										
13000			ok		rare										
13047			ok		rare										
13161			ok		dungeon										
13937			ok		dungeon										
18311			ok		dungeon										
18803			ok		mc										
19101			ok	A	rep										
19102			ok	A	rep										
19357			ok		bwl										
19566			ok		pvp										
19570			ok		pvp										
19884			ok		zg										
20258			ok		zg										
20654			ok		rep										
21128			ok		aq40										
21452			ok		aq20										
21703			ok		aq40										
21806			ok		aq20										
22208			ok		dungeon										
22333			ok		dungeon										
22335			ok		dungeon										
22809			ok		naxx										
23124			ok		dungeon										
33075			ok		bwl										
33148			ok		rep										
33152			ok		ony										
33268			ok		th										
55060			ok		crafted										
55504			ok		world										
60383			ok		rare										
60418			ok		dungeon										
60546			ok		dungeon										
61031			ok		dungeon										
61264			ok		kara10										
80541			ok	A	rep										
80641			ok	H	rep										
81375			ok		rare										
83262			ok		rare										
83471			ok		dungeon										
13249			ok		dungeon										
33278			ok		th										
60333			ok		dungeon										
#R
#S	1H Weapon	1
19360			ok		bwl										
19347			ok		bwl										
19890			ok		zg										
17070			ok		world										
20070			ok		pvp										
20214			ok		pvp										
19965			ok		zg										
19903			ok		zg										
17105			ok		mc										
22713			ok		zg										
80532			ok	A	rep										
80632			ok	H	rep										
11923			ok		dungeon										
18878			ok		mc										
22315			ok		dungeon										
22688			ok		rep										
80529			ok	A	rep										
80629			ok	H	rep										
23056			ok		naxx										
21839			ok		aq40										
22942			ok		naxx										
55128			ok		kara40										
55120			ok		kara40										
21523			ok		aq40										
61651			ok		es										
22988			ok		naxx										
7721			ok		dungeon										
18321			ok		dungeon										
33912			ok		pvp	pT			14,000 honor						
33915			ok		pvp	pT			14,000 honor						
2243			ok		rare										
11922			ok		dungeon										
13028			ok		rare										
13360			ok		dungeon										
13964			ok		dungeon										
18048			ok		dungeon										
20666			ok		rep										
20720			ok		rare										
21466			ok		aq20										
21802			ok		aq20										
22266			ok		dungeon										
22803			ok		naxx										
33130			ok		rep										
33283			ok		th										
55555			ok		aq40										
60410			ok		dungeon										
61022			ok		dungeon										
61566			ok		dungeon										
84500			ok		es										
6660			ok		rare										
21407			ok		aq20										
61278			ok		kara10										
65004			ok		pvp										
#R
#S	Off-hand	1
83480			ok		wbl										
19312			ok		pvp										
51778			ok		world										
18523			ok		dungeon										
19366			ok		bwl										
20582			ok		wbl										
80540			ok	A	rep										
80640			ok	H	rep										
19315			ok		pvp										
22319			ok		dungeon										
21185			check		rep										
19922			ok		zg										
61268			ok		kara10										
83261			ok		rare										
11928			ok		dungeon										
55361			ok		crafted										
19891			ok		zg										
80539			ok	A	rep										
55350			ok		kara40										
23048			ok		naxx										
23029			ok		naxx										
21666			ok		aq40										
23049			ok		naxx										
21471			ok		aq20										
21597			ok		aq40										
22937			ok		naxx										
9393			ok		dungeon										
33916			ok		pvp	pT			14,000 honor						
33917			ok		pvp	pT			14,000 honor						
4696			ok		rare										
11935			ok		dungeon										
13261			ok		dungeon										
13353			ok		dungeon										
13385			ok		dungeon										
17067			ok		ony										
18695			ok		dungeon										
19142			ok		mc										
19308			ok	A	pvp										
19310			ok	A	rep										
22253			ok		dungeon										
22329			ok		dungeon										
22994			ok		naxx										
23156			ok		dungeon										
33260			ok		th										
33282			ok		th										
33300			ok		th										
55038			ok	A	rep										
55362			ok		crafted										
58213			ok		mc										
60387			ok		rare										
60417			ok		dungeon										
60803			ok		dungeon										
61025			ok		dungeon										
80639			ok	H	rep										
81125			ok		dungeon										
83453			ok		dungeon										
83482			ok		wbl										
84509			ok		es										
15805			ok		dungeon										
33142			ok		rep										
33327			ok		th										
#R
#S	Idol	1
22398			ok		dungeon										
22399			ok		aq40										
23004			ok		naxx										
#R
]]
OG_DATA.parts.ench_resto = [[
#G	Head
19789	Prophetic Aura	28	ok			Healing:24|MP5:4|Stamina:10
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
19787	Presence of Sight	18	ok			SpellPower:18|SpellHit:1
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	4	ok			Intellect:8
11649	Lesser Arcanum of Voracity (spirit)	3.2	ok			Spirit:8
#G	Neck/Ring
56010	Beautiful Diamond Gemstone	12	ok			Healing:12
56001	Gleaming Jade Gemstone	7	ok			Healing:7
56007	Shining Sapphire Gemstone	3	ok			Intellect:6
56112	Ancient Dwarven Gemstone	3	ok			SpellPower:3
56077	Resurged Topaz Gemstone	2	ok			MP5:2
#G	Shoulders
23547	Resilience of the Scourge	36	ok			Healing:31|MP5:5
20078	Zandalar Signet of Serenity	33	ok			Healing:33
23545	Power of the Scourge	23	ok			SpellPower:15|SpellCrit:1
20076	Zandalar Signet of Mojo	18	ok			SpellPower:18
#G	Cloak
	Enchant Cloak - Subtlety		ok			
#G	Chest
	Enchant Chest - Greater Stats	3.6	ok			Intellect:4|Spirit:4|Stamina:4
	Enchant Chest - Mighty Mana		ok			
	Enchant Chest - Major Mana		ok			
#G	Wrists
	Enchant Bracer - Healing Power	24	ok			Healing:24
	Enchant Bracer - Mana Regeneration	4	ok			MP5:4
	Enchant Bracer - Superior Spirit	3.6	ok			Spirit:9
	Enchant Bracer - Greater Intellect	3.5	ok			Intellect:7
#G	Gloves
	Enchant Gloves - Healing Power	30	ok			Healing:30
	Enchant Gloves - Minor Haste	8	ok			Haste:1
#G	Waist
151	Truesilver Belt Buckle	8	ok			Healing:8
61785	Dreamsteel Belt Buckle	5	ok			Intellect:10
42203	Ceremonial Belt Buckle	2	ok			Intellect:4
#G	Legs
19789	Prophetic Aura	28	ok			Healing:24|MP5:4|Stamina:10
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
19787	Presence of Sight	18	ok			SpellPower:18|SpellHit:1
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	4	ok			Intellect:8
11649	Lesser Arcanum of Voracity (spirit)	3.2	ok			Spirit:8
#G	Boots
	Enchant Boots - Greater Spirit	4.8	ok			Spirit:12
	Enchant Boots - Major Intellect	4.5	ok			Intellect:9
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Superior Stamina		ok			Stamina:15
#G	2H Weapon
	Enchant Weapon - Healing Power	55	ok			Healing:55
	Enchant 2H Weapon - Major Intellect	4.5	ok			Intellect:9
	Enchant 2H Weapon - Major Spirit	3.6	ok			Spirit:9
#G	1H Weapon
	Enchant Weapon - Healing Power	55	ok			Healing:55
	Enchant Weapon - Mighty Intellect	11	ok			Intellect:22
	Enchant Weapon - Mighty Spirit	8	ok			Spirit:20
]]
OG_DATA.parts.sheet_bal = [[
#S	Head	1
83530			ok		wbl										
19375			ok		bwl										
60724			ok	A	rep										
19999			ok		crafted										
51777			ok		world										
22267			ok		dungeon										
61187			ok		crafted										
56064			ok		crafted										
56060			ok		crafted										
61252			ok		kara10										
65102			ok		wbl										
83428			ok		pvp										
19886			ok		zg										
61039			ok		dungeon										
18727			ok		dungeon										
60489			ok		wbl										
60419			ok		dungeon										
83472			ok		dungeon										
61701			ok		dungeon										
60540			ok		dungeon										
22407			ok		dungeon										
16900			ok		ony										
41077			ok		aq40										
47362			ok		aq40										
23035			ok		naxx										
23032			ok		naxx										
21472			ok		aq20										
21517			ok		aq40										
55105			ok		kara40										
21484			ok		aq20										
10041			ok		crafted										
33548			ok		pvp	pT			5,000 honor						
13390			ok		dungeon										
16834			ok		mc										
18490			ok		dungeon										
18526			ok		dungeon										
20628			ok		wbl										
22225			ok		dungeon										
22757			ok		crafted										
33261			ok		th										
33343			ok		th										
51740			ok		wbl										
55518			ok		crafted										
60408			ok		dungeon										
80850			ok		rep										
21353			ok		aq40										
22109			ok		dungeon										
33095			ok		bwl										
33380			ok		th										
47330			ok		mc										
47346			ok		ony										
47372			ok		naxx										
47396			ok		kara40										
82950			ok		dungeon										
#R
#S	Neck	1
18814			ok		mc										
22403			ok		dungeon										
19876			ok		zg										
56072			ok		crafted										
55496			ok		world										
22657			ok		rep										
12103			ok		dungeon										
19426			ok		rep										
19923			ok		zg										
17109			ok		mc										
23125			ok		dungeon										
60412			ok		dungeon										
18317			ok		dungeon										
83233			ok		wbl										
83484			ok		wbl										
81374			ok		rare										
61270			ok		kara10										
61012			ok		rep										
51045			ok		dungeon										
18289			ok		dungeon										
19371			ok		bwl										
41330			ok		crafted										
22943			ok		naxx										
23057			ok		naxx										
21608			ok		aq40										
61193			ok		es										
21504			ok		aq20										
55097			ok		kara40										
21678			ok		aq40										
55112			ok		kara40										
14558			ok		rare										
1443			ok		rare										
13141			ok		dungeon										
35007			ok		pvp	pT			2,500 honor						
33238			ok		th										
58221			ok		rep										
61522			ok		es										
80853			ok		rep										
17782			ok		mc										
22149			ok		dungeon										
47401			ok		kara40										
56063			ok		crafted										
60564			ok		dungeon										
61703			ok		dungeon										
#R
#S	Shoulders	1
61360			ok		crafted										
51787			ok		world										
84601			ok		rep										
19370			ok		bwl										
15096			ok		crafted										
83448			ok		dungeon										
20060			ok		pvp										
20175			ok		pvp										
18681			ok		dungeon										
16902			ok		bwl										
18720			ok		dungeon										
83427			ok		pvp										
61027			ok		dungeon										
83293			ok		crafted										
16836			ok		mc										
18528			ok		dungeon										
16980			ok		crafted										
22412			ok		dungeon										
13867			ok		crafted										
81361			ok		rare										
55126			ok		kara40										
22983			ok		naxx										
61214			ok		es										
47368			ok		aq40										
21468			ok		aq20										
22968			ok		naxx										
55512			ok		kara40										
21694			ok		aq40										
11624			ok		dungeon										
33549			ok		pvp	pT			4,000 honor						
11685			ok		dungeon										
13013			ok		rare										
13185			ok		dungeon										
19059			ok		crafted										
20686			ok		rep										
22758			ok		crafted										
33274			ok		th										
55519			ok		crafted										
21354			ok		aq40										
22112			ok		dungeon										
33381			ok		th										
47331			ok		mc										
47347			ok		bwl										
47363			ok		aq40										
47373			ok		naxx										
47397			ok		kara40										
#R
#S	Cloak	1
19857			ok		zg										
60549			ok		dungeon										
83456			ok		dungeon										
19378			ok		bwl										
51730			ok		wbl										
22330			ok		dungeon										
22711			ok		zg										
18496			ok		dungeon										
50430			ok		dungeon										
17078			ok		ony										
18350			ok		dungeon										
18509			ok		dungeon										
61544			ok		rare										
83465			ok		dungeon										
61593			ok		dungeon										
80506			ok	A	rep										
80606			ok	H	rep										
19086			ok		pvp										
19085			ok		pvp										
61010			ok		rep										
51732			ok		wbl										
12968			ok		dungeon										
23050			ok		naxx										
55118			ok		kara40										
22731			ok		aq40										
23017			ok		naxx										
21697			ok		aq40										
55274			ok		kara40										
55095			ok		kara40										
55084			ok		kara40										
11623			ok		dungeon										
18811			ok		mc										
20697			ok		rare										
33270			ok		th										
33306			ok		th										
55056			ok		crafted										
58208			ok		mc										
58224			ok		rep										
33096			ok		bwl										
33215			ok		pvp										
33217			ok		pvp										
#R
#S	Chest	1
51738			ok		wbl										
83426			ok		pvp										
61284			ok		kara10										
19145			ok		mc										
65003			ok		world										
20635			ok		wbl										
19682			ok		crafted										
80512			ok	A	rep										
80612			ok	H	rep										
21183			check		rep										
16897			ok		bwl										
60425			ok		dungeon										
60542			ok		dungeon										
15090			ok		crafted										
22409			ok		dungeon										
19156			ok		crafted										
18385			ok		dungeon										
83294			ok		crafted										
18373			ok		dungeon										
13314			ok		dungeon										
19399			ok		bwl										
21357			ok		aq40										
61524			ok		es										
21838			ok		aq40										
21671			ok		aq40										
61206			ok		es										
23220			ok		naxx										
21499			ok		aq20										
21696			ok		aq40										
1716			ok		rare										
33550			ok		pvp	pT			5,000 honor						
11924			ok		dungeon										
13388			ok		dungeon										
14626			ok		dungeon										
15066			ok		crafted										
16833			ok		mc										
20032			ok		zg										
22652			ok		crafted										
22756			ok		crafted										
33077			ok		bwl										
33313			ok		th										
55043			ok		crafted										
55052			ok		crafted										
55520			ok		crafted										
61023			ok		dungeon										
61269			ok		kara10										
22113			ok		dungeon										
33232			ok		pvp										
33241			ok		th										
33382			ok		th										
41702			ok		rep										
47332			ok		mc										
47348			ok		bwl										
47364			ok		aq40										
47374			ok		naxx										
47392			ok		kara40										
47398			ok		kara40										
#R
#S	Wrists	1
19374			ok		bwl										
83532			ok		wbl										
21186			check		rep										
60423			ok		dungeon										
61362			ok		crafted										
19595			ok		pvp										
19135			ok		world										
16904			ok		bwl										
20626			ok		wbl										
56096			ok		crafted										
18263			ok		mc										
18497			ok		dungeon										
61282			ok		kara10										
15092			ok		crafted										
83425			ok		pvp										
22655			ok		crafted										
60795			ok		dungeon										
16830			ok		mc										
16683			ok		dungeon										
12626			ok		dungeon										
16714			ok		dungeon										
19840			ok		zg										
23021			ok		naxx										
21464			ok		aq20										
55106			ok		kara40										
21611			ok		aq40										
61212			ok		es										
55089			ok		kara40										
47384			ok		naxx										
21496			ok		aq20										
18709			ok		rep										
33344			ok		th										
55036			ok	A	rep										
22108			ok		dungeon										
47333			ok		mc										
47349			ok		bwl										
47375			ok		naxx										
#R
#S	Gloves	1
61186			ok		crafted										
14146			ok		crafted										
19929			ok		zg										
61283			ok		kara10										
20618			ok		wbl										
60907			ok		rep										
21178			check		rep										
47358			ok		bwl										
61363			ok		crafted										
13253			ok		dungeon										
80515			ok	A	rep										
80615			ok	H	rep										
19390			ok		bwl										
18387			ok		dungeon										
83421			ok		pvp										
22256			ok		dungeon										
16831			ok		mc										
16979			ok		crafted										
18808			ok		mc										
22654			ok		crafted										
13863			ok		crafted										
60729			ok	A	rep										
55354			ok		kara40										
21585			ok		aq40										
55107			ok		kara40										
21689			ok		aq40										
21469			ok		aq20										
55285			ok		kara40										
21619			ok		aq40										
21462			ok		aq20										
21318			ok		th										
12464			ok		dungeon										
10019			ok		crafted										
33551			ok		pvp	pT			3,000 honor						
16899			ok		bwl										
33127			ok		rep										
33272			ok		th										
33303			ok		th										
33367			ok		crafted										
42192			ok		crafted										
55050			ok		crafted										
22110			ok		dungeon										
33383			ok		th										
47334			ok		mc										
47350			ok		bwl										
47376			ok		naxx										
#R
#S	Waist	1
19388			ok		bwl										
19136			ok		mc										
61288			ok		kara10										
19400			ok		bwl										
61048			ok		dungeon										
20046			ok		pvp										
20171			ok		pvp										
18405			ok		dungeon										
19134			ok		world										
22716			ok		zg										
61568			ok		dungeon										
13956			ok		dungeon										
80514			ok	A	rep										
80614			ok	H	rep										
16903			ok		bwl										
19094			ok		pvp										
19090			ok		pvp										
20625			ok		wbl										
51784			ok		world										
16828			ok		mc										
18475			ok		dungeon										
18740			ok		dungeon										
55355			ok		kara40										
55284			ok		kara40										
22730			ok		aq40										
21494			ok		aq20										
55357			ok		kara40										
47386			ok		naxx										
21582			ok		aq40										
21609			ok		aq40										
11662			ok		dungeon										
4329			ok		crafted										
12589			ok		dungeon										
12606			ok		dungeon										
33315			ok		th										
42194			ok		crafted										
83420			ok		pvp										
22106			ok		dungeon										
47335			ok		mc										
47351			ok		bwl										
47377			ok		naxx										
#R
#S	Legs	1
51776			ok		world										
61285			ok		kara10										
22750			ok		pvp										
22741			ok		pvp										
22752			ok		pvp										
22747			ok		pvp										
19683			ok		crafted										
61361			ok		crafted										
19165			ok		crafted										
61358			ok		crafted										
15095			ok		crafted										
16835			ok		mc										
16901			ok		mc										
13170			ok		dungeon										
80516			ok	A	rep										
80616			ok	H	rep										
19895			ok		zg										
11823			ok		dungeon										
18545			ok		world										
83423			ok		pvp										
55085			ok		kara40										
21356			ok		aq40										
23070			ok		naxx										
21698			ok		aq40										
21461			ok		aq20										
21676			ok		aq40										
22489			ok		naxx										
9484			ok		dungeon										
33552			ok		pvp	pT			4,000 honor						
12965			ok		dungeon										
13169			ok		dungeon										
18390			ok		dungeon										
18745			ok		dungeon										
19385			ok		bwl										
20674			ok		rep										
22271			ok		dungeon										
33255			ok		th										
33366			ok		crafted										
55521			ok		crafted										
22111			ok		dungeon										
33231			ok		pvp										
33384			ok		th										
47336			ok		mc										
47352			ok		mc										
47365			ok		aq40										
47378			ok		naxx										
47399			ok		kara40										
#R
#S	Boots	1
61281			ok		kara10										
20634			ok		wbl										
16898			ok		bwl										
19131			ok		world										
19897			ok		zg										
65035			ok		crafted										
22231			ok		dungeon										
80513			ok	A	rep										
80613			ok	H	rep										
18322			ok		dungeon										
19684			ok		crafted										
19438			ok		bwl										
65027			ok		crafted										
11822			ok		dungeon										
60430			ok		dungeon										
18102			ok		dungeon										
83424			ok		pvp										
20053			ok		rep										
20167			ok		rep										
16829			ok		mc										
47366			ok		aq40										
61211			ok		es										
84502			ok		es										
21600			ok		aq40										
55081			ok		kara40										
23073			ok		naxx										
55104			ok		kara40										
21648			ok		aq40										
33553			ok		pvp	pT			3,000 honor						
13101			ok		rare										
13391			ok		dungeon										
13398			ok		dungeon										
13954			ok		dungeon										
14631			ok		dungeon										
19056			ok		crafted										
21489			ok		aq20										
33252			ok		th										
33280			ok		th										
81261			ok		mc										
83266			ok		rare										
21355			ok		aq40										
22107			ok		dungeon										
33234			ok		pvp										
33385			ok		th										
33679			ok		th										
47337			ok		mc										
47353			ok		bwl										
47379			ok		naxx										
47400			ok		kara40										
#R
#S	Rings	2
19403			ok		bwl										
20632			ok		wbl										
61251			ok		kara10										
83238			ok		wbl										
22339			ok		dungeon										
22721			ok		zg										
18403			ok		ony										
56031			ok		crafted										
19893			ok		zg										
61588			ok		rare										
56032			ok		crafted										
19147			ok		mc										
61004			ok		rep										
51782			ok		world										
60367			ok		pvp										
22433			ok		dungeon										
19905			ok		zg										
81379			ok		rare										
56059			ok		crafted										
60005			ok		pvp										
18543			ok		world										
19397			ok		bwl										
61032			ok		dungeon										
83468			ok		dungeon										
21179			check		rep										
60389			ok		rare										
19138			ok		mc										
60725			ok	A	rep										
17110			ok		mc										
18103			ok		dungeon										
55094			ok		kara40										
21709			ok		aq40										
23025			ok		naxx										
23031			ok		naxx										
21707			ok		aq40										
55286			ok		kara40										
21836			ok		aq40										
55103			ok		kara40										
13001			ok		rare										
12543			ok		dungeon										
12545			ok		dungeon										
19518			ok		pvp										
19522			ok		pvp										
35001			ok		pvp	pT			1,150 honor						
35004			ok		pvp	pT			1,150 honor						
13392			ok		dungeon										
20682			ok		rep										
21206			ok		soon										
21207			ok		soon										
21208			ok		soon										
21209			ok		soon										
21210			ok		soon										
21483			ok		aq20										
23237			ok		naxx										
33281			ok		th										
55503			ok		world										
56093			ok		crafted										
58222			ok		rep										
60415			ok		dungeon										
61034			ok		dungeon										
61205			ok		es										
61294			ok		kara10										
11669			ok		dungeon										
33212			ok		pvp										
33328			ok		th										
47380			ok		naxx										
55516			ok		kara40										
55517			ok		kara40										
58088			ok		mc										
61051			ok		dungeon										
#R
#S	Trinkets	2
19379			ok		bwl										
60551			ok		dungeon										
61450			ok		kara10										
61564			ok		dungeon										
61014			ok		dungeon										
19947			ok		zg										SpellHit:2.1
60501			ok		dungeon										
13968			ok		dungeon										
61700			ok		dungeon										
55501			ok		world										
18820			ok		mc										SpellPower:29.2
12930			ok		dungeon										
81364			ok		rare										
61299			ok		kara10										
18470			ok		dungeon										
61563			ok		dungeon										
22268			ok		dungeon										SpellDmg:20.8|Healing:39.6
19950			ok		zg										SpellDmg:34|Healing:68
60559			ok		dungeon										
55363			ok		crafted										
11832			ok		dungeon										
56035			ok		crafted										
17064			ok		ony										
55268			ok		crafted										
18371			ok		dungeon										
60809			ok		dungeon										
19395			ok		bwl										
61451			ok		kara10										
51024			ok		rare										
23046			ok		naxx										SpellPower:21.7
61209			ok		es										
23001			ok		naxx										
55093			ok		kara40										
21891			ok		aq40										
84501			ok		es										
55087			ok		kara40										
61194			ok		es										
35005			ok		pvp	pT			1,600 honor						
58247			ok		pvp	pT									
21473			ok		aq20										SpellDmg:8.3
33244			ok		th										
33276			ok		th										
33294			ok		th										
42196			ok		crafted										
58254			ok		rep										
83563			ok		rep										
13213			ok		dungeon										
13515			ok		dungeon										
19289			ok		dungeon										
21488			ok		aq20										
33147			ok		rep										
33211			ok		pvp										
33248			ok		th										
33253			ok		th										
41060			ok		rare										
55505			ok		bwl										
58244			ok		mc										
61059			ok		dungeon										
61243			ok		kara10										
83450			ok		dungeon										
84504			ok		es										
#R
#S	2H Weapon	1
19356			ok		bwl										
19355			ok		bwl										
20069			ok		pvp										
18842			ok		mc										
19884			ok		zg										
21188			check		rep										
55365			ok		crafted										
60418			ok		dungeon										
81363			ok		rare										
61031			ok		dungeon										
22335			ok		dungeon										
17113			ok		world										
80541			ok	A	rep										
80641			ok	H	rep										
23124			ok		dungeon										
18534			ok		dungeon										
55241			ok		crafted										
81375			ok		rare										
84603			ok		rep										
20258			ok		zg										
55348			ok		kara40										
22799			ok		naxx										
22589			ok		aq40										
22800			ok		naxx										
21273			ok		aq40										
21452			ok		aq20										
21128			ok		aq40										
22809			ok		naxx										
873			ok		rare										
18082			ok		dungeon										
10844			ok		dungeon										
33902			ok		pvp	pT			18,000 honor						
33904			ok		pvp	pT			18,000 honor						
13161			ok		dungeon										
19101			ok	A	rep										
19102			ok	A	rep										
19566			ok		pvp										
19570			ok		pvp										
20654			ok		rep										
21703			ok		aq40										
21806			ok		aq20										
22208			ok		dungeon										
22333			ok		dungeon										
33152			ok		ony										
55366			ok		crafted										
55504			ok		world										
61185			ok		crafted										
61264			ok		kara10										
12969			ok		dungeon										
33140			ok		rep										
41076			ok		es										
60333			ok		dungeon										
60546			ok		dungeon										
#R
#S	1H Weapon	1
19360			ok		bwl										
19347			ok		bwl										
17070			ok		world										
20070			ok		pvp										
20214			ok		pvp										
17105			ok		mc										
19903			ok		zg										
18878			ok		mc										
61255			ok		kara10										
22688			ok		rep										
19890			ok		zg										
81360			ok		rare										
13964			ok		dungeon										
18321			ok		dungeon										
18048			ok		dungeon										
80529			ok	A	rep										
80629			ok	H	rep										
61566			ok		dungeon										
13360			ok		dungeon										
61022			ok		dungeon										
55120			ok		kara40										
55128			ok		kara40										
22988			ok		naxx										
22803			ok		naxx										
84500			ok		es										
21466			ok		aq20										
21407			ok		aq20										
21802			ok		aq20										
33915			ok		pvp	pT			14,000 honor						
11922			ok		dungeon										
20720			ok		rare										
33130			ok		rep										
33283			ok		th										
55555			ok		aq40										
60543			ok		dungeon										
12582			ok		dungeon										
12794			ok		dungeon										
13183			ok		dungeon										
19100			ok		rep										
19908			ok		zg										
20578			ok		wbl										
23221			ok		naxx										
33138			ok		rep										
55041			ok		rep										
60422			ok		dungeon										
#R
#S	Off-hand	1
83482			ok		wbl										
22329			ok		dungeon										
19891			ok		zg										
61268			ok		kara10										
19315			ok		pvp										
19366			ok		bwl										
20582			ok		wbl										
60431			ok		dungeon										
55361			ok		crafted										
60387			ok		rare										
22253			ok		dungeon										
51778			ok		world										
19308			ok		pvp										
80539			ok	A	rep										
80639			ok	H	rep										
19142			ok		mc										
19922			ok		zg										
23156			ok		dungeon										
23049			ok		naxx										
21597			ok		aq40										
22937			ok		naxx										
21471			ok		aq20										
84509			ok		es										
22994			ok		naxx										
23029			ok		naxx										
23048			ok		naxx										
11904			ok		soon										
7685			ok		dungeon										
33916			ok		pvp	pT			14,000 honor						
33282			ok		th										
33300			ok		th										
58213			ok		mc										
60417			ok		dungeon										
#R
#S	Idol	1
61293			ok		kara10										
55497			ok		world										
23197			ok		rare										
61455			ok		es										
#R
]]
OG_DATA.parts.ench_bal = [[
#G	Head
19787	Presence of Sight	40.49	ok			SpellPower:18|SpellHit:1
92007	Invocation of Expansive Mind	40	ok			SpellPen:25
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	2.4	ok			Intellect:8
#G	Neck/Ring
56074	Graceful Agate Gemstone	9.6	ok			SpellPen:6
56016	Arcane Emerald Gemstone	5	ok			SpellDmg:5
42191	Crystalized Topaz Gemstone	4.77	ok			Arcane:9
56018	Enchanted Emerald Gemstone	4.23	ok			Nature:9
56112	Ancient Dwarven Gemstone	3	ok			SpellPower:3
#G	Shoulders
23545	Power of the Scourge	32	ok			SpellPower:15|SpellCrit:1
20076	Zandalar Signet of Mojo	18	ok			SpellPower:18
#G	Cloak
	Enchant Cloak - Subtlety		ok			
#G	Chest
	Enchant Chest - Greater Stats	1.6	ok			Intellect:4|Spirit:4|Stamina:4
	Enchant Chest - Mighty Mana		ok			
#G	Wrists
	Enchant Bracer - Superior Spell Penetration	24	ok			SpellPen:15
	Enchant Bracer - Spell Power	12	ok			SpellDmg:12
	Enchant Bracer - Greater Intellect	2.1	ok			Intellect:7
#G	Gloves
	Enchant Gloves - Minor Haste	12.85	ok			Haste:1
	Enchant Gloves - Arcane Power	10.6	ok			Arcane:20
	Enchant Gloves - Nature Power	9.4	ok			Nature:20
#G	Waist
61785	Dreamsteel Belt Buckle	3	ok			Intellect:10
42203	Ceremonial Belt Buckle	1.2	ok			Intellect:4
#G	Legs
19787	Presence of Sight	40.49	ok			SpellPower:18|SpellHit:1
92007	Invocation of Expansive Mind	40	ok			SpellPen:25
19788	Hoodoo Hex	18	ok			SpellPower:18|Stamina:10
18330	Arcanum of Focus	12	ok			SpellPower:12
11648	Lesser Arcanum of Voracity (intellect)	2.4	ok			Intellect:8
#G	Boots
	Enchant Boots - Major Intellect	2.7	ok			Intellect:9
	Enchant Boots - Minor Speed		ok			
	Enchant Boots - Superior Stamina		ok			Stamina:15
#G	2H Weapon
	Enchant Weapon - Spell Power	30	ok			SpellPower:30
	Enchant 2H Weapon - Major Intellect	2.7	ok			Intellect:9
#G	1H Weapon
	Enchant Weapon - Spell Power	30	ok			SpellPower:30
	Enchant Weapon - Mighty Intellect	6.6	ok			Intellect:22
]]
OG_DATA.parts.sets = [[
#X	t0	Wildheart Raiment	T0	cat,bear,resto,bal	2,4,6,8	8	T	dungeon
#B	2	
#B	4	AP:26|SpellPower:15
#B	6	AP:26|SpellPower:15
#B	8	AP:26|SpellPower:15
#T	2	+200 Armor.
#T	4	+26 Attack Power.
#T	4	Increases damage and healing done by magical spells and effects by up to 15.
#T	6	When struck in combat has a chance of returning 300 mana, 10 rage, or 40 energy to the wearer.
#T	8	+8 All Resistances.
#I	16720		Head	
#I	16718		Shoulders	
#I	16706		Chest	
#I	16714		Wrists	
#I	16717		Gloves	
#I	16716		Waist	
#I	16719		Legs	
#I	16715		Boots	
#X	t1f	Cenarion Harness	T1	cat,bear	3,5,8	8	T	mc
#B	3	
#B	5	
#B	8	
#T	3	Reduces the cooldown of Faerie Fire (Feral) by 2 seconds.
#T	5	Reduces the energy cost of Tiger's Fury by 5.
#T	8	Ferocious Bite has a 20% chance per combo point spent to put you into a frenzy, increasing the attack speed of your next 5 attacks by 15%.
#I	47338		Head	
#I	47339		Shoulders	
#I	47340		Chest	
#I	47341		Wrists	
#I	47342		Gloves	
#I	47343		Waist	
#I	47344		Legs	
#I	47345		Boots	
#X	t1r	Cenarion Raiment	T1	resto	3,5,8	8	T	mc
#B	3	
#B	5	SpellCrit:2
#B	8	SpellCrit:2
#T	3	Damage dealt by Thorns increased by 4 and duration increased by 50%.
#T	5	Improves your chance to get a critical strike with spells by 2%.
#T	8	Reduces the cooldown of your Tranquility and Hurricane spells by 50%.
#I	16834		Head	
#I	16836		Shoulders	
#I	16833		Chest	
#I	16830		Wrists	
#I	16831		Gloves	
#I	16828		Waist	
#I	16835		Legs	
#I	16829		Boots	
#X	t1b	Cenarion Regalia	T1	bal	3,5,8	8	T	mc
#B	3	SpellCrit:2
#B	5	SpellCrit:2
#B	8	SpellCrit:2
#T	3	Improves your chance to get a critical strike with spells by 2%.
#T	5	Reduce the Mana costs of your Balance spells by 15%.
#T	8	Your landing Balance spells have a 10% chance to heal the lowest health friendly target within 30 yards for 150 health.
#I	47330		Head	
#I	47331		Shoulders	
#I	47332		Chest	
#I	47333		Wrists	
#I	47334		Gloves	
#I	47335		Waist	
#I	47336		Legs	
#I	47337		Boots	
#X	t2f	Stormrage Harness	T2	cat,bear	3,5,8	8	T	bwl
#B	3	
#B	5	
#B	8	
#T	3	Increase the damage and duration of Thorns by 100%.
#T	5	Reduces the Rage cost of your Savage Bite by 5.
#T	8	Increase Defenses by 30 while Frenzied Regeneration is active.
#I	47354		Head	
#I	47355		Shoulders	
#I	47356		Chest	
#I	47357		Wrists	
#I	47358		Gloves	
#I	47359		Waist	
#I	47360		Legs	
#I	47361		Boots	
#X	t2r	Stormrage Raiment	T2	resto	3,5,8	8	T	bwl
#B	3	CastRegen:15
#B	5	CastRegen:15
#B	8	CastRegen:15
#T	3	Allows 15% of your Mana regeneration to continue while casting.
#T	5	Reduces the casting time of your Regrowth spell by 0.2 sec.
#T	8	Increases the duration of your Rejuvenation spell by 2 sec.
#I	16900		Head	
#I	16902		Shoulders	
#I	16897		Chest	
#I	16904		Wrists	
#I	16899		Gloves	
#I	16903		Waist	
#I	16901		Legs	
#I	16898		Boots	
#X	t2b	Stormrage Regalia	T2	bal	3,5,8	8	T	bwl
#B	3	
#B	5	
#B	8	
#T	3	Increase the mana regeneration of Owlkin Frenzy by 1%.
#T	5	Critical strikes with your Balance spells shield you, absorbing 250 damage for 6 sec.
#T	8	Casting Moonfire reduces the Mana cost of your Moonfire by 12% for 6 sec. Stacks up to 3 times.
#I	47346		Head	
#I	47347		Shoulders	
#I	47348		Chest	
#I	47349		Wrists	
#I	47350		Gloves	
#I	47351		Waist	
#I	47352		Legs	
#I	47353		Boots	
#X	zg	Haruspex's Garb	ZG	resto,bal	2,3,5	5	T	zg
#B	2	MP5:4
#B	3	MP5:4
#B	5	MP5:4
#T	2	Restores 4 mana per 5 sec.
#T	3	Increases the duration of Faerie Fire by 5 sec.
#T	5	Increases the critical hit chance of your Starfire spell 3%.
#I	19613		Neck	
#I	19838		Chest	
#I	19840		Wrists	
#I	19839		Waist	
#I	19955		Trinket	
#X	t25f	Genesis Harness	T2.5	cat,bear	3,5	5		aq40
#B	3	
#B	5	
#T	3	Reduces the Energy cost of Rake, Shred, and Claw by 3.
#T	5	Damage of your Rake and Rip have a 6% and 10% chance respectively to empower your next Shred, Rake or Claw, increasing its critical strike chance and damage by 15%.
#I	47367		Head	
#I	47368		Shoulders	
#I	47369		Chest	
#I	47370		Legs	
#I	47371		Boots	
#X	t25r	Genesis Raiment	T2.5	resto	3,5	5		aq40
#B	3	
#B	5	
#T	3	Reduces the cast time of your Healing Touch spell by 0.3 sec.
#T	5	Your Healing Touch spells heal targets affected by Rejuvenation and Regrowth each for 10% more.
#I	47362		Head	
#I	47363		Shoulders	
#I	47364		Chest	
#I	47365		Legs	
#I	47366		Boots	
#X	t25b	Genesis Regalia	T2.5	bal	3,5	5		aq40
#B	3	SpellPower:40
#B	5	SpellPower:40
#T	3	Increases damage and healing done by magical spells and effects by up to 40.
#T	5	Reduces the cooldown of Rebirth by 10 minutes.
#I	21353		Head	
#I	21354		Shoulders	
#I	21357		Chest	
#I	21356		Legs	
#I	21355		Boots	
#X	t3f	Dreamwalker Harness	T3	cat,bear	2,4,6,8	9		naxx
#B	2	Dodge:2
#B	4	Dodge:2
#B	6	Dodge:2
#B	8	Dodge:2
#T	2	Increases your chance to dodge an attack by 2%.
#T	4	Increases your chance to hit with Growl and Challenging Roar by 5%.
#T	6	Increase the health contribution of Bear and Dire Bear Form by 25%.
#T	8	Using Savage Bite reduces all damage taken by 2% for 15 sec. Stacks up to 4 times.
#I	47381		Head	
#I	47382		Shoulders	
#I	47383		Chest	
#I	47384		Wrists	
#I	47385		Gloves	
#I	47386		Waist	
#I	47387		Legs	
#I	47388		Boots	
#I	47389		Ring	
#X	t3r	Dreamwalker Raiment	T3	resto	2,4,6,8	9		naxx
#B	2	
#B	4	
#B	6	
#B	8	
#T	2	Your Rejuvenation ticks have a chance to restore 60 mana, 8 energy, or 2 rage to your target.
#T	4	Reduces the mana cost of your Healing Touch, Regrowth, Rejuvenation, and Tranquility spells by 3%.
#T	6	Your initial cast and Regrowth ticks will increase the maximum health of your target by up to 50, stacking up to 7 times.
#T	8	On Healing Touch critical hits, you regain 30% of the mana cost of the spell.
#I	22490		Head	
#I	22491		Shoulders	
#I	22488		Chest	
#I	22495		Wrists	
#I	22493		Gloves	
#I	22494		Waist	
#I	22489		Legs	
#I	22492		Boots	
#I	23064		Ring	
#X	t3b	Dreamwalker Regalia	T3	bal	2,4,6,8	9		naxx
#B	2	
#B	4	
#B	6	
#B	8	
#T	2	Casting Innervate on a different friendly target now also applies an Innervate with 50% effectiveness on yourself.
#T	4	Increase the duration of Moonfire by 3 secs. and of Insect Swarm by 2 secs.
#T	6	Damage of your Moonfire and Insect Swarm has a 8% chance to increase Nature and Arcane damage taken by 3% for 6 sec.
#T	8	Entering an Eclipse increases your casting speed by 10% for 8 sec.
#I	47372		Head	
#I	47373		Shoulders	
#I	47374		Chest	
#I	47375		Wrists	
#I	47376		Gloves	
#I	47377		Waist	
#I	47378		Legs	
#I	47379		Boots	
#I	47380		Ring	
#X	cad	Cadaverous Garb	Pre-raid	cat,bear	2,3,4,5	5	T	dungeon
#B	2	Defense:3
#B	3	Defense:3|AP:10
#B	4	Defense:3|AP:10
#B	5	Defense:3|AP:10|Hit:2
#T	2	Increased Defense +3.
#T	3	+10 Attack Power.
#T	4	+15 All Resistances.
#T	5	Improves your chance to hit by 2%.
#I	14637		Chest	
#I	14640		Gloves	
#I	14636		Waist	
#I	14638		Legs	
#I	14641		Boots	
#X	dev	Devilsaur Armor	Pre-raid	cat,bear	2	2	T	crafted
#B	2	Hit:2
#T	2	Improves your chance to hit by 2%.
#I	15063		Gloves	
#I	15062		Legs	
#X	pvpr	Champion's Refuge	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	AP:40
#B	4	AP:40
#B	6	AP:40
#T	2	+40 Attack Power.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	23253		Head	
#I	23254		Shoulders	
#I	22877		Chest	
#I	22863		Gloves	
#I	22878		Legs	
#I	22852		Boots	
#X	pvpw	Warlord's Sanctuary	PvP	cat,bear	2,3,6	6	T	pvp
#B	2	
#B	3	
#B	6	AP:40
#T	2	+20 Stamina.
#T	2	Reduces damage taken from critical hits and damage over time effects by 3%.
#T	3	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+40 Attack Power.
#I	16550		Head	
#I	16551		Shoulders	
#I	16549		Chest	
#I	16555		Gloves	
#I	16552		Legs	
#I	16554		Boots	
#X	pvpf1	Combatant's Sanctuary	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33530		Head	
#I	33531		Shoulders	
#I	33532		Chest	
#I	33533		Gloves	
#I	33534		Legs	
#I	33535		Boots	
#X	pvpf2	Partisan's Sanctuary	PvP	cat,bear	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33536		Head	
#I	33537		Shoulders	
#I	33538		Chest	
#I	33539		Gloves	
#I	33540		Legs	
#I	33541		Boots	
#X	pvpf3	Veteran's Sanctuary	PvP	cat,bear	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#I	33542		Head	
#I	33543		Shoulders	
#I	33544		Chest	
#I	33545		Gloves	
#I	33546		Legs	
#I	33547		Boots	
#X	pvpb1	Tactician's Sanctuary	PvP	bal	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33548		Head	
#I	33549		Shoulders	
#I	33550		Chest	
#I	33551		Gloves	
#I	33552		Legs	
#I	33553		Boots	
#X	pvpb2	Strategist's Sanctuary	PvP	bal	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33554		Head	
#I	33555		Shoulders	
#I	33556		Chest	
#I	33557		Gloves	
#I	33558		Legs	
#I	33559		Boots	
#X	pvpb3	Executor's Sanctuary	PvP	bal	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#I	33560		Head	
#I	33561		Shoulders	
#I	33562		Chest	
#I	33563		Gloves	
#I	33564		Legs	
#I	33565		Boots	
#X	pvph1	Corpsman's Sanctuary	PvP	resto	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+20 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33566		Head	
#I	33567		Shoulders	
#I	33568		Chest	
#I	33569		Gloves	
#I	33570		Legs	
#I	33571		Boots	
#X	pvph2	Physician's Sanctuary	PvP	resto	2,4,6	6	T	pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+30 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 3%.
#I	33572		Head	
#I	33573		Shoulders	
#I	33574		Chest	
#I	33575		Gloves	
#I	33576		Legs	
#I	33577		Boots	
#X	pvph3	Field Medic's Sanctuary	PvP	resto	2,4,6	6		pvp
#B	2	
#B	4	
#B	6	
#T	2	Reduces the mana cost of all shapeshifting by 15%.
#T	4	Increases your movement speed by 15% while in Bear, Cat, or Travel Form. Only active outdoors.
#T	6	+35 Stamina.
#T	6	Reduces damage taken from critical hits and damage over time effects by 6%.
#I	33578		Head	
#I	33579		Shoulders	
#I	33580		Chest	
#I	33581		Gloves	
#I	33582		Legs	
#I	33583		Boots	
]]
OG_DATA.parts.src = [[
833	Rare spawn	World drop
867	Rare spawn	World drop
868	Rare spawn	World drop
873	Rare spawn	World drop
943	Rare spawn	World drop
1443	Rare spawn	World drop
1716	Rare spawn	World drop
2243	Rare spawn	World drop
2246	Rare spawn	World drop
2721	Rare spawn	World drop
3075	Rare spawn	World drop
3475	Rare spawn	World drop
4329	Crafted	Crafted
4696	Rare spawn	World drop
5267	Rare spawn	World drop
6660	Rare spawn	World drop
7390	Crafted	Crafted
7685	Scarlet Monastery	Scarlet Monastery
7721	Scarlet Monastery	Scarlet Monastery
8345	Crafted	Crafted
9393	Uldaman	Uldaman
9402	Rare spawn	World drop
9449	Gnomeregan	Gnomeregan
9479	Zul'Farrak	Zul'Farrak
9484	Zul'Farrak	Zul'Farrak
9512	Zul'Farrak	Zul'Farrak
9652	Zul'Farrak	Zul'Farrak
10019	Crafted	Crafted
10041	Crafted	Crafted
10780	Sunken Temple	Sunken Temple
10783	Sunken Temple	Sunken Temple
10806	Sunken Temple	Sunken Temple
10807	Sunken Temple	Sunken Temple
10808	Sunken Temple	Sunken Temple
10829	Sunken Temple	Sunken Temple
10844	Sunken Temple	Sunken Temple
11118	Uldaman	Uldaman
11623	Blackrock Depths	Blackrock Depths
11624	Blackrock Depths	Blackrock Depths
11626	Blackrock Depths	Blackrock Depths
11662	Blackrock Depths	Blackrock Depths
11669	Blackrock Depths	Blackrock Depths
11675	Blackrock Depths	Blackrock Depths
11677	Blackrock Depths	Blackrock Depths
11685	Blackrock Depths	Blackrock Depths
11686	Blackrock Depths	Blackrock Depths
11735	Blackrock Depths	Blackrock Depths
11755	Blackrock Depths	Blackrock Depths
11782	Blackrock Depths	Blackrock Depths
11803	Blackrock Depths	Blackrock Depths
11805	Blackrock Depths	Blackrock Depths
11807	Blackrock Depths	Blackrock Depths
11808	Blackrock Depths	Blackrock Depths
11810	Blackrock Depths	Blackrock Depths
11811	Blackrock Depths	Blackrock Depths
11812	Blackrock Depths	Blackrock Depths
11815	Blackrock Depths	Blackrock Depths
11819	Blackrock Depths	Blackrock Depths
11821	Blackrock Depths	Blackrock Depths
11822	Blackrock Depths	Blackrock Depths
11823	Blackrock Depths	Blackrock Depths
11832	Blackrock Depths	Blackrock Depths
11839	Blackrock Depths	Blackrock Depths
11841	Blackrock Depths	Blackrock Depths
11874	Quest	Quest: Ancient Spirit
11904	Quest	Quest: It's Dangerous to Go Alone
11921	Blackrock Depths	Blackrock Depths
11922	Blackrock Depths	Blackrock Depths
11923	Blackrock Depths	Blackrock Depths
11924	Blackrock Depths	Blackrock Depths
11925	Blackrock Depths	Blackrock Depths
11928	Blackrock Depths	Blackrock Depths
11929	Blackrock Depths	Blackrock Depths
11930	Blackrock Depths	Blackrock Depths
11932	Blackrock Depths	Blackrock Depths
11933	Blackrock Depths	Blackrock Depths
11935	Blackrock Depths	Blackrock Depths
11964	Blackrock Depths	Blackrock Depths
12082	Blackrock Depths	Blackrock Depths
12103	Stratholme	Stratholme
12114	Blackrock Depths	Blackrock Depths
12462	Sunken Temple	Sunken Temple
12464	Sunken Temple	Sunken Temple
12532	Blackrock Depths	Blackrock Depths
12543	Blackrock Depths	Blackrock Depths
12545	Blackrock Depths	Blackrock Depths
12547	Blackrock Depths	Blackrock Depths
12551	Blackrock Depths	Blackrock Depths
12552	Blackrock Depths	Blackrock Depths
12553	Blackrock Depths	Blackrock Depths
12554	Blackrock Depths	Blackrock Depths
12556	Blackrock Depths	Blackrock Depths
12582	LBRS	Lower Blackrock Spire
12587	UBRS	Upper Blackrock Spire
12589	UBRS	Upper Blackrock Spire
12603	UBRS	Upper Blackrock Spire
12604	UBRS	Upper Blackrock Spire
12606	UBRS	Upper Blackrock Spire
12608	LBRS	Lower Blackrock Spire
12626	LBRS	Lower Blackrock Spire
12709	UBRS	Upper Blackrock Spire
12776	Crafted	Crafted
12783	Stratholme	Stratholme
12793	Blackrock Depths	Blackrock Depths
12794	UBRS	Upper Blackrock Spire
12796	Stratholme	Stratholme
12927	UBRS	Upper Blackrock Spire
12929	UBRS	Upper Blackrock Spire
12930	UBRS	Upper Blackrock Spire
12960	UBRS	Upper Blackrock Spire
12963	UBRS	Upper Blackrock Spire
12965	UBRS	Upper Blackrock Spire
12966	UBRS	Upper Blackrock Spire
12967	UBRS	Upper Blackrock Spire
12968	UBRS	Upper Blackrock Spire
12969	UBRS	Upper Blackrock Spire
13000	Rare spawn	World drop
13001	Rare spawn	World drop
13002	Rare spawn	World drop
13006	Rare spawn	World drop
13013	Rare spawn	World drop
13028	Rare spawn	World drop
13047	Rare spawn	World drop
13056	Rare spawn	World drop
13091	Rare spawn	World drop
13096	Rare spawn	World drop
13098	UBRS	Upper Blackrock Spire
13101	Rare spawn	World drop
13102	Rare spawn	World drop
13107	Rare spawn	World drop
13113	Rare spawn	World drop
13116	Rare spawn	World drop
13118	Rare spawn	World drop
13120	Rare spawn	World drop
13122	Rare spawn	World drop
13141	UBRS	Upper Blackrock Spire
13161	LBRS	Lower Blackrock Spire
13164	LBRS	Lower Blackrock Spire
13167	LBRS	Lower Blackrock Spire
13169	LBRS	Lower Blackrock Spire
13170	LBRS	Lower Blackrock Spire
13177	LBRS	Lower Blackrock Spire
13178	LBRS	Lower Blackrock Spire
13181	LBRS	Lower Blackrock Spire
13183	LBRS	Lower Blackrock Spire
13184	LBRS	Lower Blackrock Spire
13185	LBRS	Lower Blackrock Spire
13203	LBRS	Lower Blackrock Spire
13204	LBRS	Lower Blackrock Spire
13206	LBRS	Lower Blackrock Spire
13208	LBRS	Lower Blackrock Spire
13209	Stratholme	Stratholme
13210	LBRS	Lower Blackrock Spire
13212	LBRS	Lower Blackrock Spire
13213	LBRS	Lower Blackrock Spire
13218	LBRS	Lower Blackrock Spire
13249	Stratholme	Stratholme
13252	LBRS	Lower Blackrock Spire
13253	LBRS	Lower Blackrock Spire
13257	LBRS	Lower Blackrock Spire
13258	LBRS	Lower Blackrock Spire
13261	LBRS	Lower Blackrock Spire
13282	LBRS	Lower Blackrock Spire
13283	LBRS	Lower Blackrock Spire
13314	Scholomance	Scholomance
13340	Stratholme	Stratholme
13345	Stratholme	Stratholme
13346	Stratholme	Stratholme
13353	Stratholme	Stratholme
13358	Stratholme	Stratholme
13360	Stratholme	Stratholme
13368	Stratholme	Stratholme
13369	Stratholme	Stratholme
13372	Stratholme	Stratholme
13373	Stratholme	Stratholme
13374	Stratholme	Stratholme
13376	Stratholme	Stratholme
13378	Stratholme	Stratholme
13385	Stratholme	Stratholme
13386	Stratholme	Stratholme
13388	Stratholme	Stratholme
13389	Stratholme	Stratholme
13390	Stratholme	Stratholme
13391	Stratholme	Stratholme
13392	Stratholme	Stratholme
13393	Stratholme	Stratholme
13395	Stratholme	Stratholme
13397	Stratholme	Stratholme
13398	Scholomance	Scholomance
13403	Stratholme	Stratholme
13404	Stratholme	Stratholme
13515	Stratholme	Stratholme
13863	Crafted	Crafted
13867	Crafted	Crafted
13937	Scholomance	Scholomance
13944	Scholomance	Scholomance
13954	Stratholme	Stratholme
13956	Scholomance	Scholomance
13957	Scholomance	Scholomance
13958	Scholomance	Scholomance
13960	Scholomance	Scholomance
13964	Scholomance	Scholomance
13965	UBRS	Upper Blackrock Spire
13966	UBRS	Upper Blackrock Spire
13968	LBRS	Lower Blackrock Spire
13986	Scholomance	Scholomance
14136	Crafted	Crafted
14137	Crafted	Crafted
14138	Crafted	Crafted
14139	Crafted	Crafted
14140	Crafted	Crafted
14146	Crafted	Crafted
14502	Scholomance	Scholomance
14503	Scholomance	Scholomance
14531	Scholomance	Scholomance
14538	Scholomance	Scholomance
14539	Scholomance	Scholomance
14545	Scholomance	Scholomance
14550	Rare spawn	World drop
14553	Rare spawn	World drop
14557	Rare spawn	World drop
14558	Rare spawn	World drop
14577	Scholomance	Scholomance
14626	Scholomance	Scholomance
14629	Scholomance	Scholomance
14631	Scholomance	Scholomance
14632	Scholomance	Scholomance
14633	Scholomance	Scholomance
14636	Scholomance	Scholomance
14637	Scholomance	Scholomance
14638	Scholomance	Scholomance
14640	Scholomance	Scholomance
14641	Scholomance	Scholomance
15056	Crafted	Crafted
15057	Crafted	Crafted
15058	Crafted	Crafted
15059	Crafted	Crafted
15060	Crafted	Crafted
15061	Crafted	Crafted
15062	Crafted	Crafted
15063	Crafted	Crafted
15064	Crafted	Crafted
15065	Crafted	Timbermaw Hold, Felwood
15066	Crafted	Crafted
15085	Scholomance	Scholomance
15086	Crafted	Crafted
15087	Crafted	Crafted
15088	Stratholme	Stratholme
15090	Crafted	Crafted
15092	Crafted	Crafted
15095	Crafted	Crafted
15096	Crafted	Crafted
15802	Crafted	Crafted
15805	Scholomance	Scholomance
15855	Quest	Quest: Hidden Treasures
16058	Quest	Quest: In Dreams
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
16706	UBRS	Upper Blackrock Spire
16707	Scholomance	Scholomance
16708	Stratholme	Stratholme
16709	Stratholme	Stratholme
16710	Stratholme	Stratholme
16711	Scholomance	Scholomance
16712	LBRS	Lower Blackrock Spire
16713	UBRS	Upper Blackrock Spire
16714	Stratholme	Stratholme
16715	LBRS	Lower Blackrock Spire
16716	LBRS	Lower Blackrock Spire
16717	Stratholme	Stratholme
16718	LBRS	Lower Blackrock Spire
16719	Stratholme	Stratholme
16720	Scholomance	Scholomance
16721	UBRS	Upper Blackrock Spire
16768	Reputation	Reputation
16828	MC	Molten Core
16829	MC	Molten Core
16830	MC	Molten Core
16831	MC	Molten Core
16833	MC	Molten Core
16834	MC	Molten Core
16835	MC	Molten Core
16836	MC	Molten Core
16897	BWL	Blackwing Lair
16898	BWL	Blackwing Lair
16899	BWL	Blackwing Lair
16900	Ony	Onyxia's Lair
16901	MC	Molten Core
16902	BWL	Blackwing Lair
16903	BWL	Blackwing Lair
16904	BWL	Blackwing Lair
16979	Crafted	Crafted
16980	Crafted	Crafted
16982	Thorium Brotherhood	Reputation
16983	Thorium Brotherhood	Reputation
17044	Stratholme	Stratholme
17045	Stratholme	Stratholme
17061	Stratholme	Stratholme
17063	MC	Molten Core
17064	Ony	Onyxia's Lair
17065	MC	Molten Core
17067	Ony	Onyxia's Lair
17070	Azuregos	World boss
17073	MC	Molten Core
17078	Ony	Onyxia's Lair
17082	MC	Molten Core
17102	MC	Molten Core
17105	MC	Molten Core
17107	MC	Molten Core
17109	MC	Molten Core
17110	MC	Molten Core
17111	Lord Kazzak	Lord Kazzak
17113	Kazzak	World boss
17182	MC	Molten Core
17713	Maraudon	Maraudon
17728	Maraudon	Maraudon
17742	Maraudon	Maraudon
17774	Maraudon	Maraudon
17782	MC	Molten Core
17902	Stormpike Guard	Reputation
17903	Stormpike Guard	Reputation
17904	Stormpike Guard	Reputation
17907	Stormpike Guard	Reputation
17908	Stormpike Guard	Reputation
17909	Stormpike Guard	Reputation
18022	Stratholme	Stratholme
18043	Blackrock Depths	Blackrock Depths
18044	Blackrock Depths	Blackrock Depths
18048	UBRS	Upper Blackrock Spire
18082	Zul'Farrak	Zul'Farrak
18102	UBRS	Upper Blackrock Spire
18103	UBRS	Upper Blackrock Spire
18203	MC	Molten Core
18204	Lord Kazzak	Lord Kazzak
18205	Ony	Onyxia's Lair
18208	Azuregos	World boss
18263	MC	Molten Core
18289	Dire Maul (East)	Dire Maul (East)
18295	Dire Maul (East)	Dire Maul (East)
18298	Dire Maul (East)	Dire Maul (East)
18302	Dire Maul (East)	Dire Maul (East)
18309	Dire Maul (East)	Dire Maul (East)
18311	Dire Maul (East)	Dire Maul (East)
18314	Dire Maul (East)	Dire Maul (East)
18315	Dire Maul (East)	Dire Maul (East)
18317	Dire Maul (East)	Dire Maul (East)
18321	Dire Maul (East)	Dire Maul (East)
18322	Dire Maul (East)	Dire Maul (East)
18325	Dire Maul (East)	Dire Maul (East)
18327	Dire Maul (East)	Dire Maul (East)
18328	Dire Maul (East)	Dire Maul (East)
18344	Dire Maul (West)	Dire Maul (West)
18350	Dire Maul (West)	Dire Maul (West)
18370	Dire Maul (West)	Dire Maul (West)
18371	Dire Maul (West)	Dire Maul (West)
18373	Dire Maul (West)	Dire Maul (West)
18374	Dire Maul (West)	Dire Maul (West)
18375	Dire Maul (West)	Dire Maul (West)
18376	Dire Maul (West)	Dire Maul (West)
18377	Dire Maul (West)	Dire Maul (West)
18381	Dire Maul (West)	Dire Maul (West)
18382	Dire Maul (West)	Dire Maul (West)
18385	Dire Maul (West)	Dire Maul (West)
18386	Dire Maul (West)	Dire Maul (West)
18387	Dire Maul (West)	Dire Maul (West)
18389	Dire Maul (West)	Dire Maul (West)
18390	Dire Maul (West)	Dire Maul (West)
18391	Dire Maul (West)	Dire Maul (West)
18395	Dire Maul (West)	Dire Maul (West)
18397	Dire Maul (West)	Dire Maul (West)
18398	Hydraxian Waterlords	Reputation
18399	Hydraxian Waterlords	Reputation
18403	Ony	Onyxia's Lair
18404	Ony	Onyxia's Lair
18405	Dire Maul (North)	Dire Maul (North)
18406	Ony	Onyxia's Lair
18408	Crafted	Crafted
18409	Dire Maul (North)	Dire Maul (North)
18413	Dire Maul (North)	Dire Maul (North)
18451	Dire Maul (North)	Dire Maul (North)
18462	Dire Maul (North)	Dire Maul (North)
18470	Dire Maul (East)	Dire Maul (East)
18475	Dire Maul (North)	Dire Maul (North)
18476	Dire Maul (North)	Dire Maul (North)
18478	Dire Maul (North)	Dire Maul (North)
18481	Dire Maul (North)	Dire Maul (North)
18486	Dire Maul (North)	Dire Maul (North)
18490	Dire Maul (North)	Dire Maul (North)
18495	Dire Maul (North)	Dire Maul (North)
18496	Dire Maul (North)	Dire Maul (North)
18497	Dire Maul (North)	Dire Maul (North)
18500	Dire Maul (North)	Dire Maul (North)
18502	Dire Maul (North)	Dire Maul (North)
18504	Crafted	Crafted
18505	Dire Maul (North)	Dire Maul (North)
18506	Dire Maul (North)	Dire Maul (North)
18507	Dire Maul (North)	Dire Maul (North)
18509	Dire Maul (North)	Dire Maul (North)
18510	Dire Maul (North)	Dire Maul (North)
18511	Dire Maul (North)	Dire Maul (North)
18522	Dire Maul (North)	Dire Maul (North)
18523	Dire Maul (North)	Dire Maul (North)
18525	Dire Maul (North)	Dire Maul (North)
18526	Dire Maul (North)	Dire Maul (North)
18528	Dire Maul (North)	Dire Maul (North)
18531	Dire Maul (North)	Dire Maul (North)
18532	Dire Maul (North)	Dire Maul (North)
18534	Dire Maul (North)	Dire Maul (North)
18537	Dire Maul (North)	Dire Maul (North)
18541	Azuregos	Azuregos
18543	Lord Kazzak	World boss
18544	Lord Kazzak	Lord Kazzak
18545	Azuregos	World boss
18671	Elemental Invasion	Event
18678	Elemental Invasion	Event
18681	Scholomance	Scholomance
18682	Scholomance	Scholomance
18683	Scholomance	Scholomance
18684	Scholomance	Scholomance
18689	Scholomance	Scholomance
18691	Scholomance	Scholomance
18693	Scholomance	Scholomance
18695	Scholomance	Scholomance
18697	Karazhan Crypt	Karazhan Crypt
18698	Karazhan Crypt	Karazhan Crypt
18699	Karazhan Crypt	Karazhan Crypt
18700	Karazhan Crypt	Karazhan Crypt
18701	Karazhan Crypt	Karazhan Crypt
18709	Gurubashi Arena	Event
18710	Honor	Gurubashi Arena
18716	Stratholme	Stratholme
18717	Stratholme	Stratholme
18720	Stratholme	Stratholme
18723	Stratholme	Stratholme
18725	Stratholme	Stratholme
18726	Stratholme	Stratholme
18727	Stratholme	Stratholme
18728	Stratholme	Stratholme
18730	Stratholme	Stratholme
18734	Stratholme	Stratholme
18735	Stratholme	Stratholme
18736	Stratholme	Stratholme
18740	Stratholme	Stratholme
18743	Stratholme	Stratholme
18744	Stratholme	Stratholme
18745	Stratholme	Stratholme
18757	Dire Maul (West)	Dire Maul (West)
18758	Scholomance	Scholomance
18760	Scholomance	Scholomance
18803	MC	Molten Core
18805	MC	Molten Core
18808	MC	Molten Core
18809	MC	Molten Core
18810	MC	Molten Core
18811	MC	Molten Core
18813	Ony	Onyxia's Lair
18814	MC	Molten Core
18820	MC	Molten Core
18821	MC	Molten Core
18823	MC	Molten Core
18842	MC	Molten Core
18872	MC	Molten Core
18875	MC	Molten Core
18878	MC	Molten Core
18879	MC	Molten Core
19024	Gurubashi Arena	Event
19044	Timbermaw Hold, Felwood	Timbermaw Hold, Felwood
19047	Crafted	Crafted
19049	Timbermaw Hold, Felwood	Timbermaw Hold, Felwood
19050	Crafted	Crafted
19052	Argent Dawn	Reputation
19056	Crafted	Crafted
19058	Argent Dawn	Reputation
19059	Crafted	Crafted
19083	Stormpike Guard	Reputation
19084	Stormpike Guard	Reputation
19085	Honor	PvP
19086	Honor	PvP
19089	Stormpike Guard	Reputation
19090	Honor	PvP
19093	Honor	Reputation
19094	Honor	PvP
19095	Stormpike Guard	Reputation
19096	Honor	PvP
19097	Stormpike Guard	Reputation
19098	Honor	PvP
19099	Stormpike Guard	Reputation
19100	Stormpike Guard	Reputation
19101	Stormpike Guard	Reputation
19102	Stormpike Guard	Reputation
19104	Stormpike Guard	Reputation
19131	Azuregos	World boss
19132	Azuregos	World boss
19134	Kazzak	World boss
19135	Kazzak	World boss
19136	MC	Molten Core
19138	MC	Molten Core
19139	MC	Molten Core
19140	MC	Molten Core
19142	MC	Molten Core
19145	MC	Molten Core
19146	MC	Molten Core
19147	MC	Molten Core
19149	Crafted	Reputation
19156	Crafted	Crafted
19162	Crafted	Crafted
19163	MC	Reputation
19165	Crafted	Crafted
19166	Thorium Brotherhood	Reputation
19167	Blackrock Depths	Blackrock Depths
19170	Blackrock Depths	Blackrock Depths
19287	Dire Maul (North)	Dire Maul (North)
19289	Dire Maul (East)	Dire Maul (East)
19290	Scholomance	Scholomance
19308	Honor	PvP
19310	Stormpike Guard	Reputation
19312	Honor	PvP
19315	Honor	PvP
19323	Stormpike Guard	Reputation
19325	Honor	Reputation
19335	BWL	Blackwing Lair
19346	BWL	Blackwing Lair
19347	BWL	Blackwing Lair
19355	BWL	Blackwing Lair
19356	BWL	Blackwing Lair
19357	BWL	Blackwing Lair
19358	BWL	Blackwing Lair
19360	BWL	Blackwing Lair
19365	BWL	Blackwing Lair
19366	BWL	Blackwing Lair
19369	BWL	Blackwing Lair
19370	BWL	Blackwing Lair
19371	BWL	Blackwing Lair
19374	BWL	Blackwing Lair
19375	BWL	Blackwing Lair
19376	BWL	Blackwing Lair
19377	BWL	Blackwing Lair
19378	BWL	Blackwing Lair
19379	BWL	Blackwing Lair
19381	BWL	Blackwing Lair
19382	BWL	Blackwing Lair
19383	BWL	Blackwing Lair
19384	BWL	Blackwing Lair
19385	BWL	Blackwing Lair
19386	BWL	Blackwing Lair
19388	BWL	Blackwing Lair
19389	BWL	Blackwing Lair
19390	BWL	Blackwing Lair
19391	BWL	Blackwing Lair
19395	BWL	Blackwing Lair
19396	BWL	Blackwing Lair
19397	BWL	Blackwing Lair
19398	BWL	Blackwing Lair
19399	BWL	Blackwing Lair
19400	BWL	Blackwing Lair
19403	BWL	Blackwing Lair
19405	Crafted	Blackwing Lair
19406	BWL	Blackwing Lair
19407	BWL	Blackwing Lair
19426	Darkmoon Faire	Reputation
19430	BWL	Blackwing Lair
19431	BWL	Blackwing Lair
19432	BWL	Blackwing Lair
19434	BWL	Blackwing Lair
19436	BWL	Blackwing Lair
19437	BWL	Blackwing Lair
19438	BWL	Blackwing Lair
19439	BWL	Blackwing Lair
19491	Darkmoon Faire	Reputation
19510	Honor	Warsong Gulch
19514	Honor	Warsong Gulch
19518	Honor	PvP
19522	Honor	PvP
19526	Honor	PvP
19530	Honor	PvP
19534	Honor	Warsong Gulch
19538	Honor	Warsong Gulch
19542	Honor	Warsong Gulch
19546	Honor	Warsong Gulch
19566	Honor	PvP
19570	Honor	PvP
19587	Honor	Warsong Gulch
19595	Honor	PvP
19613	Zul Gurub set	Zul Gurub set
19682	Crafted	Crafted
19683	Crafted	Crafted
19684	Crafted	Crafted
19685	Crafted	Zandalar Tribe
19686	Crafted	Zandalar Tribe
19687	Crafted	Zandalar Tribe
19688	Crafted	Crafted
19689	Crafted	Crafted
19838	ZG	Zul'Gurub
19839	ZG	Zul'Gurub
19840	ZG	Zul'Gurub
19856	ZG	Zul'Gurub
19857	ZG	Zul'Gurub
19859	ZG	Zul'Gurub
19863	ZG	Zul'Gurub
19869	ZG	Zul'Gurub
19870	ZG	Zul'Gurub
19871	ZG	Zul'Gurub
19873	ZG	Zul'Gurub
19874	ZG	Zul'Gurub
19876	ZG	Zul'Gurub
19877	ZG	Zul'Gurub
19884	ZG	Zul'Gurub
19885	ZG	Zul'Gurub
19886	ZG	Zul'Gurub
19888	ZG	Zul'Gurub
19889	ZG	Zul'Gurub
19890	ZG	Zul'Gurub
19891	ZG	Zul'Gurub
19892	ZG	Zul'Gurub
19893	ZG	Zul'Gurub
19895	ZG	Zul'Gurub
19896	ZG	Zul'Gurub
19897	ZG	Zul'Gurub
19898	ZG	Zul'Gurub
19899	ZG	Zul'Gurub
19903	ZG	Zul'Gurub
19905	ZG	Zul'Gurub
19906	ZG	Zul'Gurub
19907	ZG	Zul'Gurub
19908	ZG	Zul'Gurub
19909	ZG	Zul'Gurub
19912	ZG	Zul'Gurub
19920	ZG	Zul'Gurub
19922	ZG	Zul'Gurub
19923	ZG	Zul'Gurub
19925	ZG	Zul'Gurub
19928	ZG	Zul'Gurub
19929	ZG	Zul'Gurub
19944	ZG	Zul'Gurub
19945	ZG	Zul'Gurub
19946	ZG	Zul'Gurub
19947	ZG	Zul'Gurub
19948	ZG	Zul'Gurub
19949	ZG	Zul'Gurub
19950	ZG	Zul'Gurub
19955	ZG	Zul'Gurub
19961	ZG	Zul'Gurub
19963	ZG	Zul'Gurub
19965	ZG	Zul'Gurub
19998	Zandalar Tribe	Zandalar Tribe
19999	Crafted	Crafted
20032	ZG	Zul'Gurub
20045	The League of Arathor	Reputation
20046	Honor	PvP
20052	The League of Arathor	Reputation
20053	The League of Arathor	Reputation
20059	The League of Arathor	Reputation
20060	Honor	PvP
20068	The League of Arathor	Reputation
20069	Honor	PvP
20070	Honor	PvP
20073	Honor	Reputation
20167	The League of Arathor	Reputation
20171	Honor	PvP
20175	Honor	PvP
20186	The League of Arathor	Reputation
20190	The League of Arathor	Reputation
20194	The League of Arathor	Reputation
20214	Honor	PvP
20258	ZG	Zul'Gurub
20259	ZG	Zul'Gurub
20261	ZG	Zul'Gurub
20537	Crafted	Crafted
20538	Crafted	Crafted
20539	Crafted	Crafted
20578	Emerald Dragons	Emerald Dragons
20579	Emerald Dragons	Emerald Dragons
20580	Ysondre	World boss
20581	Taerar	World boss
20582	Taerar	World boss
20600	Emerald Dragons	Emerald Dragons
20615	Ysondre	World boss
20618	Taerar	World boss
20622	Emeriss	World boss
20623	Emeriss	World boss
20624	Emeriss	World boss
20625	Lethon	World boss
20626	Lethon	World boss
20627	Lethon	World boss
20628	Lethon	World boss
20631	Taerar	World boss
20632	Taerar	World boss
20633	Taerar	World boss
20634	Taerar	World boss
20635	Ysondre	World boss
20636	World boss	World boss
20654	Abyssal Council	Event
20657	Abyssal Council	Event
20660	Abyssal Council	Event
20665	Abyssal Council	Abyssal Council
20666	Abyssal Council	Event
20674	Abyssal Council	Event
20681	Abyssal Council	Abyssal Council
20682	Abyssal Council	Event
20685	Abyssal Council	Event
20686	Abyssal Council	Event
20689	Abyssal Council	Abyssal Council
20691	Abyssal Council	Event
20695	Rare spawn	World drop
20696	Rare spawn	World drop
20697	Rare spawn	World drop
20720	Rare spawn	World drop
20721	World drop	World drop
21126	AQ40	Temple of Ahn'Qiraj
21128	AQ40	Temple of Ahn'Qiraj
21178	Cenarion Circle	Reputation
21179	Cenarion Circle	Reputation
21180	Cenarion Circle	Reputation
21181	Cenarion Circle	Reputation
21182	Cenarion Circle	Reputation
21183	Cenarion Circle	Reputation
21185	Cenarion Circle	Reputation
21186	Cenarion Circle	Reputation
21187	Cenarion Circle	Reputation
21188	Cenarion Circle	Reputation
21189	Cenarion Circle	Reputation
21196	Reputation	Reputation
21200	Reputation	Reputation
21205	Reputation	Reputation
21206	Reputation	Reputation
21207	Reputation	Reputation
21208	Reputation	Reputation
21209	Reputation	Reputation
21210	Reputation	Reputation
21244	AQ40	Temple of Ahn'Qiraj
21268	AQ40	Temple of Ahn'Qiraj
21273	AQ40	Temple of Ahn'Qiraj
21275	AQ40	Temple of Ahn'Qiraj
21278	Crafted	Crafted
21318	Timbermaw Hold	Timbermaw Hold
21326	Crafted	Reputation
21353	AQ40	Temple of Ahn'Qiraj
21354	AQ40	Temple of Ahn'Qiraj
21355	AQ40	Temple of Ahn'Qiraj
21356	AQ40	Temple of Ahn'Qiraj
21357	AQ40	Temple of Ahn'Qiraj
21407	AQ20	Ruins of Ahn'Qiraj
21408	AQ20	Ruins of Ahn'Qiraj
21409	AQ20	Ruins of Ahn'Qiraj
21452	AQ20	Ruins of Ahn'Qiraj
21455	AQ20	Ruins of Ahn'Qiraj
21456	AQ20	Ruins of Ahn'Qiraj
21458	AQ20	Ruins of Ahn'Qiraj
21461	AQ20	Ruins of Ahn'Qiraj
21462	AQ20	Ruins of Ahn'Qiraj
21464	AQ20	Ruins of Ahn'Qiraj
21466	AQ20	Ruins of Ahn'Qiraj
21467	AQ20	Ruins of Ahn'Qiraj
21468	AQ20	Ruins of Ahn'Qiraj
21469	AQ20	Ruins of Ahn'Qiraj
21470	AQ20	Ruins of Ahn'Qiraj
21471	AQ20	Ruins of Ahn'Qiraj
21472	AQ20	Ruins of Ahn'Qiraj
21473	AQ20	Ruins of Ahn'Qiraj
21474	AQ20	Ruins of Ahn'Qiraj
21477	AQ20	Ruins of Ahn'Qiraj
21483	AQ20	Ruins of Ahn'Qiraj
21484	AQ20	Ruins of Ahn'Qiraj
21488	AQ20	Ruins of Ahn'Qiraj
21489	AQ20	Ruins of Ahn'Qiraj
21491	AQ20	Ruins of Ahn'Qiraj
21493	AQ20	Ruins of Ahn'Qiraj
21494	AQ20	Ruins of Ahn'Qiraj
21496	AQ20	Ruins of Ahn'Qiraj
21498	AQ20	Ruins of Ahn'Qiraj
21499	AQ20	Ruins of Ahn'Qiraj
21500	AQ20	Ruins of Ahn'Qiraj
21501	AQ20	Ruins of Ahn'Qiraj
21504	AQ20	Ruins of Ahn'Qiraj
21505	AQ20	Ruins of Ahn'Qiraj
21506	AQ20	Ruins of Ahn'Qiraj
21507	AQ20	Ruins of Ahn'Qiraj
21517	AQ40	Temple of Ahn'Qiraj
21522	AQ40	Temple of Ahn'Qiraj
21523	AQ40	Temple of Ahn'Qiraj
21526	Azuregos	Azuregos
21527	AQ40	Temple of Ahn'Qiraj
21529	AQ40	Temple of Ahn'Qiraj
21531	AQ40	Temple of Ahn'Qiraj
21532	AQ20	Temple of Ahn'Qiraj
21582	AQ40	Temple of Ahn'Qiraj
21583	AQ40	Temple of Ahn'Qiraj
21585	AQ40	Temple of Ahn'Qiraj
21586	AQ40	Temple of Ahn'Qiraj
21596	AQ40	Temple of Ahn'Qiraj
21597	AQ40	Temple of Ahn'Qiraj
21600	AQ40	Temple of Ahn'Qiraj
21601	AQ40	Temple of Ahn'Qiraj
21602	AQ40	Temple of Ahn'Qiraj
21604	AQ40	Temple of Ahn'Qiraj
21605	AQ40	Temple of Ahn'Qiraj
21608	AQ40	Temple of Ahn'Qiraj
21609	AQ40	Temple of Ahn'Qiraj
21611	AQ40	Temple of Ahn'Qiraj
21613	AQ40	Temple of Ahn'Qiraj
21614	AQ40	Temple of Ahn'Qiraj
21615	AQ40	Temple of Ahn'Qiraj
21617	AQ40	Temple of Ahn'Qiraj
21619	AQ40	Temple of Ahn'Qiraj
21620	AQ40	Temple of Ahn'Qiraj
21621	AQ40	Temple of Ahn'Qiraj
21625	AQ40	Temple of Ahn'Qiraj
21627	AQ40	Temple of Ahn'Qiraj
21635	AQ40	Temple of Ahn'Qiraj
21645	AQ40	Temple of Ahn'Qiraj
21647	AQ40	Temple of Ahn'Qiraj
21648	AQ40	Temple of Ahn'Qiraj
21663	AQ40	Temple of Ahn'Qiraj
21664	AQ40	Temple of Ahn'Qiraj
21665	AQ40	Temple of Ahn'Qiraj
21666	AQ40	Temple of Ahn'Qiraj
21669	AQ40	Temple of Ahn'Qiraj
21670	AQ40	Temple of Ahn'Qiraj
21671	AQ40	Temple of Ahn'Qiraj
21672	AQ40	Temple of Ahn'Qiraj
21675	AQ40	Temple of Ahn'Qiraj
21676	AQ40	Temple of Ahn'Qiraj
21677	AQ40	Temple of Ahn'Qiraj
21678	AQ40	Temple of Ahn'Qiraj
21680	AQ40	Temple of Ahn'Qiraj
21681	AQ40	Temple of Ahn'Qiraj
21682	AQ40	Temple of Ahn'Qiraj
21686	AQ40	Temple of Ahn'Qiraj
21687	AQ40	Temple of Ahn'Qiraj
21689	AQ40	Temple of Ahn'Qiraj
21690	AQ40	Temple of Ahn'Qiraj
21693	AQ40	Temple of Ahn'Qiraj
21694	AQ40	Temple of Ahn'Qiraj
21695	AQ40	Temple of Ahn'Qiraj
21696	AQ40	Temple of Ahn'Qiraj
21697	AQ40	Temple of Ahn'Qiraj
21698	AQ40	Temple of Ahn'Qiraj
21700	AQ40	Temple of Ahn'Qiraj
21701	AQ40	Temple of Ahn'Qiraj
21702	AQ40	Temple of Ahn'Qiraj
21703	AQ40	Temple of Ahn'Qiraj
21707	AQ40	Temple of Ahn'Qiraj
21708	AQ40	Temple of Ahn'Qiraj
21709	AQ40	Temple of Ahn'Qiraj
21710	AQ40	Temple of Ahn'Qiraj
21712	AQ40	Temple of Ahn'Qiraj
21715	AQ20	Ruins of Ahn'Qiraj
21802	AQ20	Ruins of Ahn'Qiraj
21806	AQ20	Ruins of Ahn'Qiraj
21809	AQ20	Ruins of Ahn'Qiraj
21810	AQ20	Ruins of Ahn'Qiraj
21836	AQ40	Temple of Ahn'Qiraj
21837	AQ40	Temple of Ahn'Qiraj
21838	AQ40	Temple of Ahn'Qiraj
21839	AQ40	Temple of Ahn'Qiraj
21888	AQ40	Temple of Ahn'Qiraj
21891	AQ40	Temple of Ahn'Qiraj
22106	LBRS	Lower Blackrock Spire
22107	LBRS	Lower Blackrock Spire
22108	Stratholme	Stratholme
22109	Scholomance	Scholomance
22110	Stratholme	Stratholme
22111	Stratholme	Stratholme
22112	LBRS	Lower Blackrock Spire
22113	Tier 0.5Sets	Tier 0.5Sets
22149	LBRS	Lower Blackrock Spire
22150	LBRS	Lower Blackrock Spire
22204	Blackrock Depths	Blackrock Depths
22208	Blackrock Depths	Blackrock Depths
22225	UBRS	Upper Blackrock Spire
22231	LBRS	Lower Blackrock Spire
22241	Blackrock Depths	Blackrock Depths
22245	Blackrock Depths	Blackrock Depths
22247	UBRS	Upper Blackrock Spire
22253	UBRS	Upper Blackrock Spire
22255	Blackrock Depths	Blackrock Depths
22256	Blackrock Depths	Blackrock Depths
22257	Blackrock Depths	Blackrock Depths
22266	Blackrock Depths	Blackrock Depths
22267	UBRS	Upper Blackrock Spire
22268	UBRS	Upper Blackrock Spire
22269	UBRS	Upper Blackrock Spire
22271	Blackrock Depths	Blackrock Depths
22275	Blackrock Depths	Blackrock Depths
22301	Stratholme	Stratholme
22302	UBRS	Upper Blackrock Spire
22303	Scholomance	Scholomance
22304	Dire Maul (East)	Dire Maul (East)
22305	Blackrock Depths	Blackrock Depths
22306	LBRS	Lower Blackrock Spire
22311	UBRS	Upper Blackrock Spire
22313	LBRS	Lower Blackrock Spire
22314	Dire Maul (East)	Dire Maul (East)
22315	Dire Maul (East)	Dire Maul (East)
22317	Blackrock Depths	Blackrock Depths
22319	LBRS	Lower Blackrock Spire
22321	LBRS	Lower Blackrock Spire
22322	LBRS	Lower Blackrock Spire
22325	LBRS	Lower Blackrock Spire
22326	Scholomance	Scholomance
22327	Stratholme	Stratholme
22329	Stratholme	Stratholme
22330	Blackrock Depths	Blackrock Depths
22331	Scholomance	Scholomance
22333	Scholomance	Scholomance
22334	Stratholme	Stratholme
22335	UBRS	Upper Blackrock Spire
22337	UBRS	Upper Blackrock Spire
22339	UBRS	Upper Blackrock Spire
22340	UBRS	Upper Blackrock Spire
22342	UBRS	Upper Blackrock Spire
22384	Crafted	Crafted
22394	Scholomance	Scholomance
22398	LBRS	Lower Blackrock Spire
22399	AQ40	Temple of Ahn'Qiraj
22403	Stratholme	Stratholme
22404	Stratholme	Stratholme
22405	Stratholme	Stratholme
22406	Stratholme	Stratholme
22407	Stratholme	Stratholme
22409	Stratholme	Stratholme
22412	Stratholme	Stratholme
22433	Scholomance	Scholomance
22472	Dire Maul (East)	Dire Maul (East)
22488	Naxx	Naxxramas
22489	Naxx	Naxxramas
22490	Naxx	Naxxramas
22491	Naxx	Naxxramas
22492	Naxx	Naxxramas
22493	Naxx	Naxxramas
22494	Naxx	Naxxramas
22495	Naxx	Naxxramas
22589	AQ40	Temple of Ahn'Qiraj
22631	AQ40	Temple of Ahn'Qiraj
22632	Naxx	Naxxramas
22652	Crafted	Crafted
22654	Crafted	Crafted
22655	Crafted	Crafted
22657	Argent Dawn	Reputation
22658	Crafted	Crafted
22659	Naxx	Reputation
22661	Crafted	Crafted
22662	Crafted	Crafted
22663	Crafted	Crafted
22667	Argent Dawn	Reputation
22668	Naxx	Reputation
22678	Argent Dawn	Reputation
22680	Argent Dawn	Reputation
22681	Argent Dawn	Reputation
22688	Argent Dawn	Reputation
22689	Argent Dawn	Reputation
22711	ZG	Zul'Gurub
22712	ZG	Zul'Gurub
22713	ZG	Zul'Gurub
22716	ZG	Zul'Gurub
22718	ZG	Zul'Gurub
22720	ZG	Zul'Gurub
22721	ZG	Zul'Gurub
22722	ZG	Zul'Gurub
22730	AQ40	Temple of Ahn'Qiraj
22731	AQ40	Temple of Ahn'Qiraj
22732	AQ40	Temple of Ahn'Qiraj
22740	Honor	Warsong Gulch
22741	Honor	PvP
22747	Honor	PvP
22749	Honor	Warsong Gulch
22750	Honor	Warsong Gulch
22752	Honor	PvP
22756	Crafted	Crafted
22757	Crafted	Crafted
22758	Crafted	Crafted
22759	Crafted	Crafted
22760	Crafted	Crafted
22761	Crafted	Crafted
22798	Naxx	Naxxramas
22799	Naxx	Naxxramas
22800	Naxx	Naxxramas
22801	Naxx	Naxxramas
22802	Naxx	Naxxramas
22803	Naxx	Naxxramas
22804	Naxx	Naxxramas
22808	Naxx	Naxxramas
22809	Naxx	Naxxramas
22935	Naxx	Naxxramas
22937	Naxx	Naxxramas
22938	Naxx	Naxxramas
22939	Naxx	Naxxramas
22941	Naxx	Naxxramas
22942	Naxx	Naxxramas
22943	Naxx	Naxxramas
22947	Naxx	Naxxramas
22954	Naxx	Naxxramas
22960	Naxx	Naxxramas
22961	Naxx	Naxxramas
22968	Naxx	Naxxramas
22981	Naxx	Naxxramas
22983	Naxx	Naxxramas
22988	Naxx	Naxxramas
22994	Naxx	Naxxramas
23001	Naxx	Naxxramas
23004	Naxx	Naxxramas
23017	Naxx	Naxxramas
23018	Naxx	Naxxramas
23020	Naxx	Naxxramas
23021	Naxx	Naxxramas
23023	Naxx	Naxxramas
23025	Naxx	Naxxramas
23027	Naxx	Naxxramas
23028	Naxx	Naxxramas
23029	Naxx	Naxxramas
23030	Naxx	Naxxramas
23031	Naxx	Naxxramas
23032	Naxx	Naxxramas
23035	Naxx	Naxxramas
23036	Naxx	Naxxramas
23037	Naxx	Naxxramas
23038	Naxx	Naxxramas
23039	Naxx	Naxxramas
23041	Naxx	Naxxramas
23044	Naxx	Naxxramas
23045	Naxx	Naxxramas
23046	Naxx	Naxxramas
23047	Naxx	Naxxramas
23048	Naxx	Naxxramas
23049	Naxx	Naxxramas
23050	Naxx	Naxxramas
23053	Naxx	Naxxramas
23056	Naxx	Naxxramas
23057	Naxx	Naxxramas
23064	Naxx	Naxxramas
23070	Naxx	Naxxramas
23071	Naxx	Naxxramas
23073	Naxx	Naxxramas
23081	Pre 60Sets	Pre 60Sets
23084	Event	Event
23085	Event	Event
23089	Pre 60Sets	Pre 60Sets
23091	Event	Event
23093	Pre 60Sets	Pre 60Sets
23124	Stratholme	Stratholme
23125	Stratholme	Stratholme
23126	Stratholme	Stratholme
23127	Dire Maul (West)	Dire Maul (West)
23128	Dire Maul (West)	Dire Maul (West)
23129	Dire Maul (West)	Dire Maul (West)
23156	Scholomance	Scholomance
23197	Rare spawn	World drop
23206	Naxx	Naxxramas
23220	Naxx	Naxxramas
23221	Naxx	Naxxramas
23226	Naxx	Naxxramas
23237	Naxx	Naxxramas
23570	AQ40	Temple of Ahn'Qiraj
24222	Rare spawn	World drop
33074	BWL	Blackwing Lair
33075	BWL	Blackwing Lair
33077	BWL	Blackwing Lair
33081	BWL	Blackwing Lair
33095	BWL	Blackwing Lair
33096	BWL	Blackwing Lair
33123	Earthen Ring	Reputation
33124	Earthen Ring	Reputation
33127	Earthen Ring	Reputation
33128	Earthen Ring	Reputation
33129	Earthen Ring	Reputation
33130	Earthen Ring	Reputation
33138	Draenei Exiles	Reputation
33140	Draenei Exiles	Reputation
33142	Draenei Exiles	Reputation
33143	Draenei Exiles	Reputation
33147	Draenei Exiles	Reputation
33148	Draenei Exiles	Reputation
33149	Ony	Onyxia's Lair
33150	Ony	Onyxia's Lair
33152	Ony	Onyxia's Lair
33153	Ony	Onyxia's Lair
33177	Draenei Exiles	Reputation
33178	Draenei Exiles	Reputation
33211	Honor	Blood Ring
33212	Honor	PvP
33213	Honor	Blood Ring
33214	Honor	Blood Ring
33215	Honor	PvP
33216	Honor	PvP
33217	Honor	PvP
33218	Honor	PvP
33223	Honor	Blood Ring
33224	Honor	Blood Ring
33225	Honor	Blood Ring
33226	Honor	Blood Ring
33231	Honor	PvP
33232	Honor	PvP
33233	Honor	PvP
33234	Honor	PvP
33238	Timbermaw Hold	Timbermaw Hold
33240	Timbermaw Hold	Timbermaw Hold
33241	Timbermaw Hold	Timbermaw Hold
33242	Timbermaw Hold	Timbermaw Hold
33244	Timbermaw Hold	Timbermaw Hold
33245	Timbermaw Hold	Timbermaw Hold
33248	Timbermaw Hold	Timbermaw Hold
33249	Timbermaw Hold	Timbermaw Hold
33251	Timbermaw Hold	Timbermaw Hold
33252	Timbermaw Hold	Timbermaw Hold
33253	Timbermaw Hold	Timbermaw Hold
33255	Timbermaw Hold	Timbermaw Hold
33259	Timbermaw Hold	Timbermaw Hold
33260	Timbermaw Hold	Timbermaw Hold
33261	Timbermaw Hold	Timbermaw Hold
33263	Timbermaw Hold	Timbermaw Hold
33264	Timbermaw Hold	Timbermaw Hold
33265	Timbermaw Hold	Timbermaw Hold
33266	Timbermaw Hold	Timbermaw Hold
33268	Timbermaw Hold	Timbermaw Hold
33269	Timbermaw Hold	Timbermaw Hold
33270	Timbermaw Hold	Timbermaw Hold
33271	Timbermaw Hold	Timbermaw Hold
33272	Timbermaw Hold	Timbermaw Hold
33273	Timbermaw Hold	Timbermaw Hold
33274	Timbermaw Hold	Timbermaw Hold
33275	Timbermaw Hold	Timbermaw Hold
33276	Timbermaw Hold	Timbermaw Hold
33277	Timbermaw Hold	Timbermaw Hold
33278	Timbermaw Hold	Timbermaw Hold
33279	Timbermaw Hold	Timbermaw Hold
33280	Timbermaw Hold	Timbermaw Hold
33281	Timbermaw Hold	Timbermaw Hold
33282	Timbermaw Hold	Timbermaw Hold
33283	Timbermaw Hold	Timbermaw Hold
33284	Selenaxx Foulheart	Selenaxx Foulheart
33290	Timbermaw Hold	Timbermaw Hold
33294	Timbermaw Hold	Timbermaw Hold
33296	Timbermaw Hold	Timbermaw Hold
33298	Timbermaw Hold	Timbermaw Hold
33300	Timbermaw Hold	Timbermaw Hold
33301	Ursol	Ursol
33302	Timbermaw Hold	Timbermaw Hold
33303	Timbermaw Hold	Timbermaw Hold
33304	Timbermaw Hold	Timbermaw Hold
33305	Ursol	Ursol
33306	Timbermaw Hold	Timbermaw Hold
33307	Timbermaw Hold	Timbermaw Hold
33308	Peroth'arn	Peroth'arn
33310	Timbermaw Hold	Timbermaw Hold
33312	Timbermaw Hold	Timbermaw Hold
33313	Timbermaw Hold	Timbermaw Hold
33314	Timbermaw Hold	Timbermaw Hold
33315	Timbermaw Hold	Timbermaw Hold
33316	Timbermaw Hold	Timbermaw Hold
33325	Timbermaw Hold	Timbermaw Hold
33326	Timbermaw Hold	Timbermaw Hold
33327	Timbermaw Hold	Timbermaw Hold
33328	Timbermaw Hold	Timbermaw Hold
33329	Ursol	Ursol
33333	Timbermaw Hold	Timbermaw Hold
33341	ES	Timbermaw Hold
33343	Timbermaw Hold	Timbermaw Hold
33344	Timbermaw Hold	Timbermaw Hold
33345	Timbermaw Hold	Timbermaw Hold
33363	Selenaxx Foulheart	Selenaxx Foulheart
33364	Timbermaw Hold	Timbermaw Hold
33366	Crafted	Crafted
33367	Crafted	Crafted
33368	Crafted	Crafted
33380	Timbermaw Hold	Timbermaw Hold
33381	Timbermaw Hold	Timbermaw Hold
33382	Timbermaw Hold	Timbermaw Hold
33383	Timbermaw Hold	Timbermaw Hold
33384	Timbermaw Hold	Timbermaw Hold
33385	Timbermaw Hold	Timbermaw Hold
33386	Chieftain Partath	Chieftain Partath
33387	Selenaxx Foulheart	Selenaxx Foulheart
33388	Ursol	Ursol
33389	Timbermaw Hold	Timbermaw Hold
33390	Timbermaw Hold	Timbermaw Hold
33391	Timbermaw Hold	Timbermaw Hold
33530	Honor	Hall of Legends
33531	Honor	Hall of Legends
33532	Honor	Hall of Legends
33533	Honor	Hall of Legends
33534	Honor	Hall of Legends
33535	Honor	Hall of Legends
33548	Honor	Hall of Legends
33549	Honor	Hall of Legends
33550	Honor	Hall of Legends
33551	Honor	Hall of Legends
33552	Honor	Hall of Legends
33553	Honor	Hall of Legends
33566	Honor	Hall of Legends
33567	Honor	Hall of Legends
33568	Honor	Hall of Legends
33569	Honor	Hall of Legends
33570	Honor	Hall of Legends
33571	Honor	Hall of Legends
33674	Timbermaw Hold	Timbermaw Hold
33675	Timbermaw Hold	Timbermaw Hold
33676	Timbermaw Hold	Timbermaw Hold
33677	Timbermaw Hold	Timbermaw Hold
33678	Timbermaw Hold	Timbermaw Hold
33679	Timbermaw Hold	Timbermaw Hold
33901	Honor	Hall of Legends
33902	Honor	Hall of Legends
33904	Honor	Hall of Legends
33905	Honor	Hall of Legends
33908	Honor	Hall of Legends
33911	Honor	Hall of Legends
33912	Honor	Hall of Legends
33914	Honor	Hall of Legends
33915	Honor	Hall of Legends
33916	Honor	Hall of Legends
33917	Honor	Hall of Legends
35001	Honor	Hall of Legends
35002	Honor	Hall of Legends
35003	Honor	Hall of Legends
35004	Honor	Hall of Legends
35005	Honor	Hall of Legends
35006	Honor	Hall of Legends
35007	Honor	Hall of Legends
40080	Maraudon	Maraudon
41060	Rare spawn	World drop
41062	Rare spawn	Rare spawn
41063	Rare spawn	Rare spawn
41076	ES	Emerald Sanctum
41077	AQ40	Temple of Ahn'Qiraj
41298	Rare spawn	Rare spawn
41330	Crafted	Crafted
41702	Lunar Festival	Event
41703	Lunar Festival	Event
42192	Crafted	Crafted
42193	Timbermaw Hold	Timbermaw Hold
42194	Crafted	Crafted
42195	Crafted	Crafted
42196	Crafted	Crafted
46603	Legendary Items	Legendary Items
47330	MC	Molten Core
47331	MC	Molten Core
47332	MC	Molten Core
47333	MC	Molten Core
47334	MC	Molten Core
47335	MC	Molten Core
47336	MC	Molten Core
47337	MC	Molten Core
47338	MC	Molten Core
47339	MC	Molten Core
47340	MC	Molten Core
47341	MC	Molten Core
47342	MC	Molten Core
47343	MC	Molten Core
47344	MC	Molten Core
47345	MC	Molten Core
47346	Ony	Onyxia's Lair
47347	BWL	Blackwing Lair
47348	BWL	Blackwing Lair
47349	BWL	Blackwing Lair
47350	BWL	Blackwing Lair
47351	BWL	Blackwing Lair
47352	MC	Molten Core
47353	BWL	Blackwing Lair
47354	Ony	Onyxia's Lair
47355	BWL	Blackwing Lair
47356	BWL	Blackwing Lair
47357	BWL	Blackwing Lair
47358	BWL	Blackwing Lair
47359	BWL	Blackwing Lair
47360	MC	Molten Core
47361	BWL	Blackwing Lair
47362	AQ40	Temple of Ahn'Qiraj
47363	AQ40	Temple of Ahn'Qiraj
47364	AQ40	Temple of Ahn'Qiraj
47365	AQ40	Temple of Ahn'Qiraj
47366	AQ40	Temple of Ahn'Qiraj
47367	AQ40	Temple of Ahn'Qiraj
47368	AQ40	Temple of Ahn'Qiraj
47369	AQ40	Temple of Ahn'Qiraj
47370	AQ40	Temple of Ahn'Qiraj
47371	AQ40	Temple of Ahn'Qiraj
47372	Naxx	Naxxramas
47373	Naxx	Naxxramas
47374	Naxx	Naxxramas
47375	Naxx	Naxxramas
47376	Naxx	Naxxramas
47377	Naxx	Naxxramas
47378	Naxx	Naxxramas
47379	Naxx	Naxxramas
47380	Naxx	Naxxramas
47381	Naxx	Naxxramas
47382	Naxx	Naxxramas
47383	Naxx	Naxxramas
47384	Naxx	Naxxramas
47385	Naxx	Naxxramas
47386	Naxx	Naxxramas
47387	Naxx	Naxxramas
47388	Naxx	Naxxramas
47389	Naxx	Naxxramas
47390	K40	Tower of Karazhan
47391	K40	Tower of Karazhan
47392	K40	Tower of Karazhan
47393	K40	Tower of Karazhan
47394	K40	Tower of Karazhan
47395	K40	Tower of Karazhan
47396	K40	Tower of Karazhan
47397	K40	Tower of Karazhan
47398	K40	Tower of Karazhan
47399	K40	Tower of Karazhan
47400	K40	Tower of Karazhan
47401	K40	Tower of Karazhan
47402	K40	Tower of Karazhan
47403	K40	Tower of Karazhan
47404	K40	Tower of Karazhan
47405	K40	Tower of Karazhan
47406	K40	Tower of Karazhan
47407	K40	Tower of Karazhan
50189	Karazhan Crypt	Karazhan Crypt
50190	Karazhan Crypt	Karazhan Crypt
50193	Karazhan Crypt	Karazhan Crypt
50427	The Black Morass	The Black Morass
50429	The Black Morass	The Black Morass
50430	Black Morass	Black Morass
50431	Black Morass	Black Morass
51023	Rare spawn	Rare spawn
51024	Rare spawn	Rare spawn
51025	Rare spawn	Rare spawn
51045	Hateforge Quarry	Hateforge Quarry
51047	Hateforge Quarry	Hateforge Quarry
51048	Hateforge Quarry	Hateforge Quarry
51730	Nerubian Overseer	World boss
51731	Nerubian Overseer	World boss
51732	Nerubian Overseer	World boss
51733	Nerubian Overseer	World boss
51734	Nerubian Overseer	World boss
51736	Nerubian Overseer	World boss
51737	Nerubian Overseer	World boss
51738	Nerubian Overseer	World boss
51740	Nerubian Overseer	World boss
51776	Dark Reaver of Karazhan	World boss
51777	Dark Reaver of Karazhan	World boss
51778	Dark Reaver of Karazhan	World boss
51781	Dark Reaver of Karazhan	World boss
51782	Dark Reaver of Karazhan	World boss
51783	Dark Reaver of Karazhan	Dark Reaver of Karazhan
51784	Dark Reaver of Karazhan	World boss
51787	Dark Reaver of Karazhan	World boss
51788	Dark Reaver of Karazhan	Dark Reaver of Karazhan
51789	Dark Reaver of Karazhan	World boss
51797	Dark Reaver of Karazhan	Dark Reaver of Karazhan
55036	Wildhammer Clan	Reputation
55037	Wildhammer Clan	Reputation
55038	Wildhammer Clan	Reputation
55040	K40	Reputation
55041	Wildhammer Clan	Reputation
55043	Crafted	Crafted
55050	Crafted	Crafted
55052	Crafted	Crafted
55056	Crafted	Crafted
55060	Crafted	Crafted
55078	K40	Tower of Karazhan
55079	K40	Tower of Karazhan
55081	K40	Tower of Karazhan
55084	K40	Tower of Karazhan
55085	K40	Tower of Karazhan
55087	K40	Tower of Karazhan
55089	K40	Tower of Karazhan
55091	K40	Tower of Karazhan
55092	K40	Tower of Karazhan
55093	K40	Tower of Karazhan
55094	K40	Tower of Karazhan
55095	K40	Tower of Karazhan
55097	K40	Tower of Karazhan
55098	K40	Tower of Karazhan
55100	K40	Tower of Karazhan
55101	K40	Tower of Karazhan
55103	K40	Tower of Karazhan
55104	K40	Tower of Karazhan
55105	K40	Tower of Karazhan
55106	K40	Tower of Karazhan
55107	K40	Tower of Karazhan
55109	K40	Tower of Karazhan
55112	K40	Tower of Karazhan
55115	K40	Tower of Karazhan
55116	K40	Tower of Karazhan
55118	K40	Tower of Karazhan
55119	K40	Tower of Karazhan
55120	K40	Tower of Karazhan
55123	K40	Tower of Karazhan
55124	K40	Tower of Karazhan
55125	K40	Tower of Karazhan
55126	K40	Tower of Karazhan
55128	K40	Tower of Karazhan
55130	K40	Tower of Karazhan
55131	K40	Tower of Karazhan
55132	K40	Tower of Karazhan
55135	Stormwind Vault	Stormwind Vault
55228	Crafted	Crafted
55241	Crafted	Crafted
55244	Crafted	Crafted
55258	Crafted	Crafted
55259	Stratholme	Stratholme
55263	Crafted	Crafted
55268	Crafted	Crafted
55272	Crafted	Crafted
55274	K40	Tower of Karazhan
55275	K40	Tower of Karazhan
55276	K40	Tower of Karazhan
55279	K40	Tower of Karazhan
55284	K40	Tower of Karazhan
55285	K40	Tower of Karazhan
55286	K40	Tower of Karazhan
55347	K40	Tower of Karazhan
55348	K40	Tower of Karazhan
55350	K40	Tower of Karazhan
55352	K40	Tower of Karazhan
55353	K40	Tower of Karazhan
55354	K40	Tower of Karazhan
55355	K40	Tower of Karazhan
55357	K40	Tower of Karazhan
55359	Crafted	Crafted
55360	Crafted	Crafted
55361	Crafted	Crafted
55362	Crafted	Crafted
55363	Crafted	Crafted
55364	Crafted	Crafted
55365	Crafted	Crafted
55366	Crafted	Crafted
55368	Crafted	Crafted
55494	Cla'ckora	Cla'ckora
55495	Cla'ckora	Cla'ckora
55496	Clackora	World boss
55497	Clackora	World boss
55501	Clackora	World boss
55502	Cla'ckora	Cla'ckora
55503	Cla'ckora	World boss
55504	Cla'ckora	World boss
55505	BWL	Blackwing Lair
55507	K40	Tower of Karazhan
55508	K40	Tower of Karazhan
55512	K40	Tower of Karazhan
55513	K40	Tower of Karazhan
55515	K40	Tower of Karazhan
55516	K40	Tower of Karazhan
55517	K40	Tower of Karazhan
55518	Crafted	Crafted
55519	Crafted	Crafted
55520	Crafted	Crafted
55521	Crafted	Crafted
55522	Crafted	Crafted
55523	Crafted	Crafted
55524	Crafted	Crafted
55525	Crafted	Crafted
55534	Crafted	Crafted
55553	AQ40	Temple of Ahn'Qiraj
55555	AQ40	Temple of Ahn'Qiraj
56031	Crafted	Crafted
56032	Crafted	Crafted
56035	Crafted	Crafted
56059	Crafted	Crafted
56060	Crafted	Crafted
56062	BWL	Blackwing Lair
56063	Crafted	Crafted
56064	Crafted	Crafted
56065	Crafted	Crafted
56066	Crafted	Crafted
56072	Crafted	Crafted
56090	Crafted	Crafted
56093	Crafted	Crafted
56094	Crafted	Lower Blackrock Spire
56096	Crafted	Crafted
58088	MC	Molten Core
58099	Dragonmaw Retreat	Dragonmaw Retreat
58112	Dragonmaw Retreat	Dragonmaw Retreat
58175	Razorfen Downs	Razorfen Downs
58200	Stormwrought Ruins	Stormwrought Ruins
58208	MC	Molten Core
58209	MC	Molten Core
58211	MC	Molten Core
58212	Molten Core	Molten Core
58213	MC	Molten Core
58216	Thorium Brotherhood	Reputation
58218	Thorium Brotherhood	Reputation
58221	Thorium Brotherhood	Reputation
58222	Thorium Brotherhood	Reputation
58224	Thorium Brotherhood	Reputation
58226	Argent Dawn	Reputation
58227	Argent Dawn	Reputation
58229	Argent Dawn	Reputation
58230	Argent Dawn	Reputation
58231	Argent Dawn	Reputation
58234	Dragonmaw Retreat	Dragonmaw Retreat
58237	MC	Molten Core
58244	MC	Molten Core
58247	Honor	Hall of Legends
58251	Shen'dralar	Reputation
58254	Shen'dralar	Reputation
58256	Shen'dralar	Reputation
58257	Shen'dralar	Reputation
58258	Shen'dralar	Reputation
60003	AQ40	Temple of Ahn'Qiraj
60004	Honor	PvP
60005	Honor	PvP
60006	Honor	Blood Ring
60258	The Crescent Grove	The Crescent Grove
60333	Dire Maul (West)	Dire Maul (West)
60334	Dire Maul (West)	Dire Maul (West)
60366	Honor	Blood Ring
60367	Honor	PvP
60368	Honor	PvP
60383	Rare spawn	Rare spawn
60385	Rare spawn	Rare spawn
60386	Rare spawn	Rare spawn
60387	Rare spawn	Rare spawn
60389	Rare spawn	Rare spawn
60390	Rare spawn	Rare spawn
60408	Stormwind Vault	Stormwind Vault
60410	Stormwind Vault	Stormwind Vault
60411	Stormwind Vault	Stormwind Vault
60412	Stormwind Vault	Stormwind Vault
60413	Stormwind Vault	Stormwind Vault
60414	Stormwind Vault	Stormwind Vault
60415	Stormwind Vault	Stormwind Vault
60416	Stormwind Vault	Stormwind Vault
60417	Stormwind Vault	Stormwind Vault
60418	Stormwind Vault	Stormwind Vault
60419	Stormwind Vault	Stormwind Vault
60420	Stormwind Vault	Stormwind Vault
60421	Stormwind Vault	Stormwind Vault
60422	Stormwind Vault	Stormwind Vault
60423	Stormwind Vault	Stormwind Vault
60424	Stormwind Vault	Stormwind Vault
60425	Stormwind Vault	Stormwind Vault
60430	Stormwind Vault	Stormwind Vault
60431	Stormwind Vault	Stormwind Vault
60436	Stormwind Vault	Stormwind Vault
60439	Rare spawn	Rare spawn
60486	Moo	Moo
60487	Moo	World boss
60488	Moo	Moo
60489	Cow King	World boss
60490	Moo	World boss
60497	The Black Morass	The Black Morass
60498	The Black Morass	The Black Morass
60499	The Black Morass	The Black Morass
60500	Stormwind Vault	Stormwind Vault
60501	Stormwind Vault	Stormwind Vault
60504	Stormwind Vault	Stormwind Vault
60505	Stormwind Vault	Stormwind Vault
60540	Hateforge Quarry	Hateforge Quarry
60541	Hateforge Quarry	Hateforge Quarry
60542	Hateforge Quarry	Hateforge Quarry
60543	Hateforge Quarry	Hateforge Quarry
60546	Hateforge Quarry	Hateforge Quarry
60547	Hateforge Quarry	Hateforge Quarry
60548	Hateforge Quarry	Hateforge Quarry
60549	Hateforge Quarry	Hateforge Quarry
60550	Hateforge Quarry	Hateforge Quarry
60551	Hateforge Quarry	Hateforge Quarry
60559	Hateforge Quarry	Hateforge Quarry
60561	Hateforge Quarry	Hateforge Quarry
60564	Hateforge Quarry	Hateforge Quarry
60568	Hateforge Quarry	Hateforge Quarry
60569	Hateforge Quarry	Hateforge Quarry
60570	Hateforge Quarry	Hateforge Quarry
60612	Hateforge Quarry	Hateforge Quarry
60724	Dalaran	Reputation
60725	Dalaran	Reputation
60728	Dalaran	Reputation
60729	Dalaran	Reputation
60790	Karazhan Crypt	Karazhan Crypt
60793	Karazhan Crypt	Karazhan Crypt
60794	Karazhan Crypt	Karazhan Crypt
60795	Karazhan Crypt	Karazhan Crypt
60797	Karazhan Crypt	Karazhan Crypt
60798	Karazhan Crypt	Karazhan Crypt
60802	Karazhan Crypt	Karazhan Crypt
60803	Karazhan Crypt	Karazhan Crypt
60804	Karazhan Crypt	Karazhan Crypt
60806	Karazhan Crypt	Karazhan Crypt
60807	Karazhan Crypt	Karazhan Crypt
60809	Karazhan Crypt	Karazhan Crypt
60907	Gelkis Clan	Reputation
60909	Magram Clan	Reputation
60910	Magram Clan Centaur	Magram Clan Centaur
61001	Wardens of Time	Reputation
61002	Wardens of Time	Reputation
61004	Wardens of Time	Reputation
61005	Wardens of Time	Reputation
61010	Wardens of Time	Reputation
61012	Wardens of Time	Reputation
61014	The Black Morass	The Black Morass
61015	Black Morass	Black Morass
61021	The Black Morass	The Black Morass
61022	The Black Morass	The Black Morass
61023	The Black Morass	The Black Morass
61025	The Black Morass	The Black Morass
61027	Black Morass	Black Morass
61029	The Black Morass	The Black Morass
61030	The Black Morass	The Black Morass
61031	The Black Morass	The Black Morass
61032	Black Morass	Black Morass
61033	The Black Morass	The Black Morass
61034	The Black Morass	The Black Morass
61039	Black Morass	Black Morass
61040	Black Morass	Black Morass
61043	The Black Morass	The Black Morass
61044	The Black Morass	The Black Morass
61045	The Black Morass	The Black Morass
61048	Black Morass	Black Morass
61051	The Black Morass	The Black Morass
61055	The Black Morass	The Black Morass
61056	The Black Morass	The Black Morass
61057	The Black Morass	The Black Morass
61059	The Black Morass	The Black Morass
61060	The Black Morass	The Black Morass
61061	The Black Morass	The Black Morass
61063	The Black Morass	The Black Morass
61185	Crafted	Crafted
61186	Crafted	Crafted
61187	Crafted	Crafted
61188	Crafted	Crafted
61193	ES	Emerald Sanctum
61194	ES	Emerald Sanctum
61195	ES	Emerald Sanctum
61205	ES	Emerald Sanctum
61206	ES	Emerald Sanctum
61208	ES	Emerald Sanctum
61209	ES	Emerald Sanctum
61210	ES	Emerald Sanctum
61211	ES	Emerald Sanctum
61212	ES	Emerald Sanctum
61214	ES	Emerald Sanctum
61243	K10	Lower Karazhan Halls
61245	K10	Lower Karazhan Halls
61249	K10	Lower Karazhan Halls
61250	K10	Lower Karazhan Halls
61251	K10	Lower Karazhan Halls
61252	K10	Lower Karazhan Halls
61254	K10	Lower Karazhan Halls
61255	K10	Lower Karazhan Halls
61256	K10	Lower Karazhan Halls
61260	K10	Lower Karazhan Halls
61261	K10	Lower Karazhan Halls
61262	K10	Lower Karazhan Halls
61263	K10	Lower Karazhan Halls
61264	K10	Lower Karazhan Halls
61265	K10	Lower Karazhan Halls
61267	K10	Lower Karazhan Halls
61268	K10	Lower Karazhan Halls
61269	K10	Lower Karazhan Halls
61270	K10	Lower Karazhan Halls
61271	K10	Lower Karazhan Halls
61277	K10	Lower Karazhan Halls
61278	K10	Lower Karazhan Halls
61281	K10	Lower Karazhan Halls
61282	K10	Lower Karazhan Halls
61283	K10	Lower Karazhan Halls
61284	K10	Lower Karazhan Halls
61285	K10	Lower Karazhan Halls
61288	K10	Lower Karazhan Halls
61293	K10	Lower Karazhan Halls
61294	K10	Lower Karazhan Halls
61297	K10	Lower Karazhan Halls
61298	K10	Lower Karazhan Halls
61299	K10	Lower Karazhan Halls
61316	Gilneas City	Gilneas City
61327	Gilneas City	Gilneas City
61356	Crafted	Crafted
61357	Crafted	Crafted
61358	Crafted	Crafted
61359	Crafted	Crafted
61360	Crafted	Crafted
61361	Crafted	Crafted
61362	Crafted	Crafted
61363	Crafted	Crafted
61406	Gilneas City	Gilneas City
61449	K10	Lower Karazhan Halls
61450	K10	Lower Karazhan Halls
61451	K10	Lower Karazhan Halls
61454	K10	Lower Karazhan Halls
61455	ES	Emerald Sanctum
61499	Gilneas City	Gilneas City
61511	Rare spawn	Rare spawn
61518	Rare spawn	Rare Mobs
61522	ES	Emerald Sanctum
61524	ES	Emerald Sanctum
61527	ES	Emerald Sanctum
61530	Rare spawn	Rare Mobs
61531	Rare spawn	Rare spawn
61532	Rare spawn	Rare spawn
61533	Rare spawn	Rare spawn
61534	Rare spawn	Rare Mobs
61541	Rare spawn	Rare Mobs
61543	Rare spawn	Rare spawn
61544	Rare spawn	Rare spawn
61545	Rare spawn	Rare Mobs
61548	Rare spawn	Rare spawn
61563	Stormwind Vault	Stormwind Vault
61564	Black Morass	Black Morass
61565	The Black Morass	The Black Morass
61566	The Black Morass	The Black Morass
61567	Black Morass	Black Morass
61568	The Black Morass	The Black Morass
61585	Honor	Rare Mobs
61586	Rare spawn	Rare Mobs
61587	Rare spawn	Rare Mobs
61588	Rare spawn	Rare spawn
61593	Stormwind Vault	Stormwind Vault
61595	Stormwind Vault	Stormwind Vault
61613	Rare spawn	Rare Mobs
61650	ES	Quest: The Claw of Erennius
61651	ES	Quest: The Claw of Erennius
61662	Razorfen Downs	Razorfen Downs
61700	Black Morass	Black Morass
61701	The Black Morass	The Black Morass
61703	Dire Maul (East)	Dire Maul (East)
61740	ES	Emerald Sanctum
61816	K10	Lower Karazhan Halls
65003	Kazzak	World boss
65004	Honor	PvP
65021	Crafted	Crafted
65022	Crafted	Maraudon
65023	Crafted	Crafted
65024	Crafted	Crafted
65025	Crafted	Crafted
65026	Crafted	Crafted
65027	Crafted	Crafted
65035	Crafted	Crafted
65037	Crafted	Blackrock Depths
65038	Crafted	Crafted
65100	Emeriss	World boss
65102	Lethon	World boss
65105	Taerar	World boss
80506	Silvermoon Remnant	Reputation
80512	Silvermoon Remnant	Reputation
80513	Silvermoon Remnant	Reputation
80514	Silvermoon Remnant	Reputation
80515	Silvermoon Remnant	Reputation
80516	Silvermoon Remnant	Reputation
80517	Silvermoon Remnant	Reputation
80518	Silvermoon Remnant	Reputation
80519	Silvermoon Remnant	Reputation
80520	Silvermoon Remnant	Reputation
80521	Silvermoon Remnant	Reputation
80528	Silvermoon Remnant	Reputation
80529	Silvermoon Remnant	Reputation
80530	Silvermoon Remnant	Reputation
80531	Silvermoon Remnant	Reputation
80532	Silvermoon Remnant	Reputation
80538	Silvermoon Remnant	Reputation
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
80617	Revantusk Trolls	Reputation
80618	Revantusk Trolls	Reputation
80619	Revantusk Trolls	Reputation
80620	Revantusk Trolls	Reputation
80621	Revantusk Trolls	Reputation
80628	Revantusk Trolls	Reputation
80629	Revantusk Trolls	Reputation
80630	Revantusk Trolls	Reputation
80631	Revantusk Trolls	Reputation
80632	Revantusk Trolls	Reputation
80638	Revantusk Trolls	Reputation
80639	Revantusk Trolls	Reputation
80640	Revantusk Trolls	Reputation
80641	Revantusk Trolls	Reputation
80642	Revantusk Trolls	Reputation
80674	Hateforge Quarry	Hateforge Quarry
80758	LBRS	Lower Blackrock Spire
80759	LBRS	Lower Blackrock Spire
80760	LBRS	Lower Blackrock Spire
80773	Stormwind Vault	Stormwind Vault
80843	Elemental Invasion	Event
80850	Elemental Invasion	Event
80853	Elemental Invasion	Event
81004	AQ20	Ruins of Ahn'Qiraj
81016	Stratholme	Stratholme
81017	Stratholme	Stratholme
81066	Crafted	Crafted
81122	Stratholme	Stratholme
81125	Stratholme	Stratholme
81167	Thunder Bluff	Reputation
81218	Thunder Bluff	Reputation
81219	Thunder Bluff	Reputation
81221	Thunder Bluff	Reputation
81223	Thunder Bluff	Reputation
81261	MC	Molten Core
81263	MC	Molten Core
81265	MC	Molten Core
81360	Rare spawn	Rare spawn
81361	Rare spawn	Rare spawn
81363	Rare spawn	Rare spawn
81364	Rare spawn	Rare spawn
81365	Rare spawn	Rare Mobs
81367	Rare spawn	Rare spawn
81369	Rare spawn	Rare spawn
81370	Rare spawn	Rare spawn
81372	Rare spawn	Rare spawn
81373	Rare spawn	Rare spawn
81374	Rare spawn	Rare spawn
81375	Rare spawn	Rare spawn
81378	Rare spawn	Rare spawn
81379	Rare spawn	Rare spawn
82950	The Black Morass	The Black Morass
82951	The Black Morass	The Black Morass
83233	Concavius	World boss
83234	Concavius	World boss
83237	Concavius	World boss
83238	Concavius	World boss
83239	Concavius	World boss
83240	Concavius	World boss
83241	Rare spawn	World drop (many creatures)
83242	Rare spawn	World drop (many creatures)
83244	Rare spawn	World drop (many creatures)
83261	Rare spawn	Rare spawn
83262	Rare spawn	Rare spawn
83263	Rare spawn	Rare spawn
83264	Rare spawn	Rare spawn
83265	Rare spawn	Rare spawn
83266	Rare spawn	Rare spawn
83268	Rare spawn	Rare spawn
83274	Rare spawn	Rare spawn
83277	Rare spawn	Rare spawn
83293	Crafted	Crafted
83294	Crafted	Crafted
83420	Honor	PvP
83421	Honor	PvP
83423	Honor	PvP
83424	Honor	PvP
83425	Honor	PvP
83426	Honor	PvP
83427	Honor	PvP
83428	Honor	PvP
83429	Honor	Blood Ring
83430	Honor	Blood Ring
83431	Honor	Blood Ring
83432	Honor	Blood Ring
83433	Honor	Blood Ring
83434	Honor	Blood Ring
83435	Honor	Blood Ring
83436	Honor	Blood Ring
83440	Karazhan Crypt	Karazhan Crypt
83442	Karazhan Crypt	Karazhan Crypt
83445	Karazhan Crypt	Karazhan Crypt
83446	Karazhan Crypt	Karazhan Crypt
83447	Karazhan Crypt	Karazhan Crypt
83448	Karazhan Crypt	Karazhan Crypt
83449	Karazhan Crypt	Karazhan Crypt
83450	Karazhan Crypt	Karazhan Crypt
83451	Karazhan Crypt	Karazhan Crypt
83453	Karazhan Crypt	Karazhan Crypt
83454	Karazhan Crypt	Karazhan Crypt
83456	Karazhan Crypt	Karazhan Crypt
83458	Karazhan Crypt	Karazhan Crypt
83460	Karazhan Crypt	Karazhan Crypt
83461	Karazhan Crypt	Karazhan Crypt
83463	Karazhan Crypt	Karazhan Crypt
83464	Karazhan Crypt	Karazhan Crypt
83465	Karazhan Crypt	Karazhan Crypt
83468	Karazhan Crypt	Karazhan Crypt
83471	Karazhan Crypt	Karazhan Crypt
83472	Karazhan Crypt	Karazhan Crypt
83480	Ostarius	World boss
83481	Ostarius	World boss
83482	Ostarius	World boss
83484	Ostarius	World boss
83486	Ostarius	World boss
83491	Bloodsail Buccaneers	Bloodsail Buccaneers
83530	Ostarius	World boss
83531	Ostarius	World boss
83532	Ostarius	World boss
83563	Abyssal Council	Event
84500	ES	Emerald Sanctum
84501	ES	Emerald Sanctum
84502	ES	Emerald Sanctum
84503	ES	Emerald Sanctum
84504	ES	Emerald Sanctum
84506	ES	Emerald Sanctum
84509	ES	Emerald Sanctum
84600	Wardens of Time	Reputation
84601	Wardens of Time	Reputation
84603	Wardens of Time	Reputation
]]
