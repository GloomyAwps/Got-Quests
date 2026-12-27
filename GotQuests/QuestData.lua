-- Built-in quest list for World of Warcraft: Forever (1.60.1).
-- Derived from QuestieDB 1.1.17 by the Questie team and contributors, reduced to the
-- fields ReQuest shows. Modified December 2026. Licensed under the GNU GPL v3; see LICENSE.md.
-- Each line: id|name|level|required level|area|base XP|race mask|class mask|side (1 Alliance, 2 Horde)|shareable (1 yes, ? not known)|quest giver|Horde quest giver if different|dungeon it leads to|needs one of these quests first|needs all of these first
local _, ns = ...

ns.questData = {
[==[
2|Sharptalon's Claw|30|20|331|2450|8589934770|||||||6383|
5|Jitters' Growling Gut|20|17|10|390|4294967373||1|1|Jitters||||
6|Bounty on Garrick Padfoot|5|2|9|335|4294967373||1|1|Deputy Willem|||18|
7|Kobold Camp Cleanup|2|1|9|170|4294967373||1|1|Marshal McBride|||783|
8|A Rogue's Deal|5|1|154|110|8589934770||2||Calvin Montague||||
9|The Killing Fields|15|8|40|1050|4294967373||1|1|Farmer Saldean||||
10|The Scrimshank Redemption|48|39|440|4400||||1|Senior Surveyor Fizzledowser|||82|
11|Riverpaw Gnoll Bounty|10|6|12|840|4294967373||1|1|Deputy Rainer|||76|
12|The People's Militia|12|9|40|910|4294967373||1|1|Gryan Stoutmantle||||
13|The People's Militia|14|9|40|980|4294967373||1|1|Gryan Stoutmantle|||12|
14|The People's Militia|17|9|40|1600|4294967373||1|1|Gryan Stoutmantle|||13|
15|Investigate Echo Ridge|3|1|9|250|4294967373||1|1|Marshal McBride|||7|
16|Give Gerard a Drink|1|1|12||4294967373||1|1|Gerard Tiller||||
17|Uldaman Reagent Run|42|38|1517|3450|4294967373||1|1|Ghak Healtouch|||2500|
18|Brotherhood of Thieves|4|2|9|355|4294967373||1|1|Deputy Willem|||783|
19|Tharil'zun|25|18|44|2550|4294967373||1|1|Marshal Marris||||20,98387
20|Blackrock Menace|21|18|44|1650|4294967373||1|1|Marshal Marris||||
21|Skirmish at Echo Ridge|5|1|9|450|4294967373||1|1|Marshal McBride|||15|
22|Goretusk Liver Pie|12|9|40|910|4294967373||1|1|Salma Saldean||||
23|Ursangous's Paw|24|20|331|1950|8589934770|||||||6383|
24|Shadumbra's Head|27|20|331|2200|8589934770|||||||6383|
25|Stonetalon Standstill|25|23|331|2000|8589934770||2|1|Mastok Wrilehiss||||
26|A Lesson to Learn|16|16|-263|115|8|1024|1|1|Mathrengyl Bearwalker||||
27|A Lesson to Learn|16|16|-263|115|32|1024|2|1|Turak Runetotem||||
28|Trial of the Lake|16|16|-263|880|32|1024||1|Dendrite Starblaze|||27|
29|Trial of the Lake|16|16|-263|880|8|1024||1|Dendrite Starblaze|||26|
30|Trial of the Sea Lion|16|16|-263|880|32|1024||1|Tajarri|||28|
31|Aquatic Form|16|16|-263|1150|32|1024|||Dendrite Starblaze|||30|
32|Rise of the Silithid|48|39|440|5450|8589934770||||Senior Surveyor Fizzledowser|||113|
33|Wolves Across the Border|2|1|9|170|4294967373||1|1|Eagan Peltskinner||||
34|An Unwelcome Guest|24|18|44|1950|4294967373||1|1|Martie Jainrose||||
35|Further Concerns|10|7|12|420|4294967373||1|1|Marshal Dughan|||40|
36|Westfall Stew|10|9|40|420|4294967373||1||Verna Furlbrow||||
37|Find the Lost Guards|10|7|12|210|4294967373||1|1|Guard Thomas|||35|
38|Westfall Stew|13|9|40|910|4294967373||1|1|Salma Saldean|||36|
39|Deliver Thomas' Report|10|7|12|1050|4294967373||1|1|Guard Thomas|||71|
40|A Fishy Peril|10|7|12|85|4294967373||1|1|Remy "Two Times"||||
45|Discover Rolf's Fate|10|7|12|420|4294967373|||1||||37|
46|Bounty on Murlocs|10|7|12|840|4294967373||1|1|Guard Thomas|||39|
47|Gold Dust Exchange|7|4|12|630|4294967373||1|1|Remy "Two Times"||||
48|Sweet Amber|44|40|40|3750|4294967373||1|1|Grimbooze Thunderbrew||||
49|Sweet Amber|44|40|40|4650|4294967373||1|1|Grimbooze Thunderbrew|||48|
50|Sweet Amber|44|40|40|4650|4294967373||1|1|Grimbooze Thunderbrew|||49|
51|Sweet Amber|44|40|40|4650|4294967373||1|1|Grimbooze Thunderbrew|||50|
52|Protect the Frontier|10|7|12|630|4294967373||1|1|Guard Thomas||||
53|Sweet Amber|44|40|40|5600|4294967373||1|1|Grimbooze Thunderbrew|||51|
54|Report to Goldshire|5|1|9|225|4294967373||1||Marshal McBride|||21|
55|Morbent Fel|32|20|10|3850|4294967373||1||Sven Yorgen|||325|
56|The Night Watch|24|18|10|1450|4294967373||1|1|Commander Althea Ebonlocke||||
57|The Night Watch|26|18|10|2100|4294967373||1|1|Commander Althea Ebonlocke|||56|
58|The Night Watch|30|18|10|2450|4294967373||1|1|Commander Althea Ebonlocke|||57|
59|Cloth and Leather Armor|10|7|12|210|4294967373||1||Marshal Dughan|||39|
60|Kobold Candles|7|3|12|475|4294967373||1|1|William Pestle||||
61|Shipment to Stormwind|7|3|12|790|4294967373||1||William Pestle|||60|
62|The Fargodeep Mine|7|4|12|475|4294967373||1|1|Marshal Dughan||||
63|Call of Water|23|20|-82|1400|8589934770|64|||Islen Waterseer|||220|
64|The Forgotten Heirloom|12|9|40|910|4294967373||1|1|Farmer Furlbrow||||
65|The Defias Brotherhood|18|14|40|1350|4294967373||1|1|Gryan Stoutmantle||||
66|The Legend of Stalvan|28|22|10|230|4294967373||1|1|Madame Eva||||
67|The Legend of Stalvan|28|22|10|1150|4294967373||1|1|Clerk Daltry|||66|
68|The Legend of Stalvan|28|22|10|1700|4294967373|||||||67|
69|The Legend of Stalvan|28|22|10|570|4294967373||1|1|Clerk Daltry|||68|
70|The Legend of Stalvan|28|22|10|1700|4294967373||1|1|Innkeeper Farley|||69|
71|Report to Thomas|10|7|12|210|4294967373|||||||45|
72|The Legend of Stalvan|28|22|10|230|4294967373||1|1|Caretaker Folsom|||70|
74|The Legend of Stalvan|28|22|10|1150|4294967373|||||||72|
75|The Legend of Stalvan|28|22|10|1150|4294967373||1|1|Marshal Haggard|||74|
76|The Jasperlode Mine|10|4|12|840|4294967373||1|1|Marshal Dughan|||62|
77|A Sticky Situation|48|42|47|4400|8589934770|||1|Gilveradin Sunchaser|||650|
78|The Legend of Stalvan|28|22|10|570|4294967373||1||Marshal Haggard|||75|
79|The Legend of Stalvan|28|22|10|230|4294967373||1||Tavernkeep Smitts|||78|
80|The Legend of Stalvan|28|22|10|230|4294967373||1||Commander Althea Ebonlocke|||79|
81|Ripple Delivery|48|42|1637|4400|8589934770||||Gilveradin Sunchaser|||77|
82|Noxious Lair Investigation|47|39|440|3150||||1|Senior Surveyor Fizzledowser|||992|
83|Red Linen Goods|9|4|12|780|4294967373||1|1|Sara Timberlain||||
84|Back to Billy|6|5|12|135|4294967373||1||"Auntie" Bernice Stonefield|||86|
85|Lost Necklace|6|5|12|135|4294967373||1|1|"Auntie" Bernice Stonefield||||
86|Pie for Billy|6|5|12|405|4294967373||1|1|Billy Maclure|||85|
87|Goldtooth|8|5|12|880|4294967373||1|1|Billy Maclure|||84|
88|Princess Must Die!|9|6|12|780|4294967373||1|1|Ma Stonefield||||
89|The Everstill Bridge|20|15|44|1550|4294967373||1|1|Foreman Oslow|||125|
90|Seasoned Wolf Kabobs|25|18|10|2000|4294967373||1|1|Chef Grual||||
91|Solomon's Law|23|17|44|1850|4294967373||1|1|Bailiff Conacher||||
92|Redridge Goulash|18|15|44|1350|4294967373||1|1|Chef Breanna||||
93|Dusky Crab Cakes|20|17|10|780|4294967373||1|1|Chef Grual|||5|
94|A Watchful Eye|21|20|44|1250|4294967373||1||Theocritus||||
95|Sven's Revenge|25|20|10|1000|4294967373||1|1|Sven Yorgen||||
96|Call of Water|23|20|-82|2750|8589934770|64|||Minor Manifestation of Water|||100|
97|The Legend of Stalvan|28|22|10|230|4294967373||1|1|Clerk Daltry|||80|
98|The Legend of Stalvan|35|22|10|4100|4294967373||1|1|Commander Althea Ebonlocke|||97|
99|Arugal's Folly|15|9|130|1350|8589934770||2|1|Dalar Dawnweaver|||424|
100|Call of Water|23|20|-82|185|8589934770|64||||||63|
101|The Totem of Infliction|25|18|10|2550|4294967373||1|1|Madame Eva||||
102|Patrolling Westfall|14|8|40|980|4294967373||1|1|Captain Danuvin||||
103|Keeper of the Flame|16|10|40|1150||||1|Captain Grayson||||
104|The Coastal Menace|20|15|40|1550||||1|Captain Grayson||||
105|Alas, Andorhal|60|50|28|8300|8589934770||2|1|High Executor Derrington|||5098|
106|Young Lovers|6|5|12|135|4294967373||1||Maybell Maclure||||
107|Note to William|6|5|12|135|4294967373||1||Gramma Stonefield|||111|
109|Report to Gryan Stoutmantle|10|9|12|630|4294967373||1|1|Farmer Saldean||||
110|Insect Part Analysis|48|39|440|440||||1|Senior Surveyor Fizzledowser|||10|
111|Speak with Gramma|6|5|12|135|4294967373||1|1|Tommy Joe Stonefield|||106|
112|Collecting Kelp|7|5|12|315|4294967373||1|1|William Pestle|||107|
113|Insect Part Analysis|48|39|440|440|||||Alchemist Pestlezugg|||110|
114|The Escape|7|5|12|790|4294967373||1||William Pestle|||112|
115|Shadow Magic|23|18|44|2300|4294967373||1|1|Marshal Marris||||20,98387
116|Dry Times|15|12|44|1050|4294967373||1|1|Barkeep Daniels||||
117|Thunderbrew|15|10|40||4294967373||1|1|Grimbooze Thunderbrew||||
118|The Price of Shoes|18|14|44|340|4294967373||1||Verner Osgood||||
119|Return to Verner|18|13|44|680|4294967373||1||Smith Argus|||118|
120|Messenger to Stormwind|14|14|44|490|4294967373||1||Magistrate Solomon||||
121|Messenger to Stormwind|14|14|44|245|4294967373||1||General Marcus Jonathan|||120|
122|Underbelly Scales|18|14|44|1700|4294967373||1|1|Verner Osgood|||119|
123|The Collector|10|7|12|210|4294967373||||||||
124|A Baying of Gnolls|20|15|44|1150|4294967373||1|1|Verner Osgood|||119|
125|The Lost Tools|16|15|44|880|4294967373||1|1|Foreman Oslow||||
126|Howling in the Hills|25|15|44|2000|4294967373||1|1|Verner Osgood|||124|
127|Selling Fish|21|16|44|1250|4294967373||1|1|Dockmaster Baren||||
128|Blackrock Bounty|25|20|44|2000|4294967373||1|1|Guard Howe||||
129|A Free Lunch|15|12|44|540|4294967373||1||Darcy||||
130|Visit the Herbalist|15|12|44|270|4294967373||1|1|Guard Parker|||129|
131|Delivering Daffodils|15|12|44|270|4294967373||1||Martie Jainrose|||130|
132|The Defias Brotherhood|18|14|40|680|4294967373||1||Wiley the Black|||65|
133|Ghoulish Effigy|27|20|10|1650|4294967373||1|1|Abercrombie|||159|
134|Ogre Thieves|30|20|10|1200|4294967373||1|1|Abercrombie|||133|
135|The Defias Brotherhood|18|14|40|680|4294967373||1||Gryan Stoutmantle|||132|
136|Captain Sander's Hidden Treasure|16|10|40|580|||||||||
138|Captain Sander's Hidden Treasure|16|10|40|580||||||||136|
139|Captain Sander's Hidden Treasure|16|10|40|580||||||||138|
140|Captain Sander's Hidden Treasure|16|10|40|1150||||||||139|
141|The Defias Brotherhood|18|14|40|340|4294967373||1||Master Mathias Shaw|||135|
142|The Defias Brotherhood|18|14|40|1350|4294967373||1|1|Gryan Stoutmantle|||141|
143|Messenger to Westfall|14|14|44|490|4294967373||1||Magistrate Solomon|||121|
144|Messenger to Westfall|14|14|44|245|4294967373||1||Gryan Stoutmantle|||143|
145|Messenger to Darkshire|18|18|44|1000|4294967373||1||Magistrate Solomon|||144|
146|Messenger to Darkshire|18|18|44|340|4294967373||1||Lord Ello Ebonlocke|||145|
147|Manhunt|10|7|12|840|4294967373||1|1|Marshal Dughan|||123|
148|Supplies from Darkshire|24|20|10|485|4294967373||1|1|Abercrombie||||
149|Ghost Hair Thread|24|20|10|485|4294967373||1||Madame Eva|||148|
150|Murloc Poachers|20|20|44|1550|4294967373||1|1|Dockmaster Baren||||
151|Poor Old Blanchy|14|9|40|1250|4294967373||1|1|Verna Furlbrow||||
152|The Coast Isn't Clear|19|10|40|1450||||1|Captain Grayson||||
153|Red Leather Bandanas|15|10|40|1050|4294967373||1|1|Scout Galiaan||||
154|Return the Comb|24|20|10|195|4294967373||1||Blind Mary|||149|
155|The Defias Brotherhood|18|14|40|1700|4294967373||1||The Defias Traitor|||142|
156|Gather Rot Blossoms|24|20|10|970|4294967373||1|1|Tavernkeep Smitts|||158|
157|Deliver the Thread|24|20|10|1450|4294967373||1||Madame Eva|||154|
158|Zombie Juice|24|20|10|485|4294967373||1|1|Abercrombie|||157|
159|Juice Delivery|24|20|10|970|4294967373||1||Tavernkeep Smitts|||156|
160|Note to the Mayor|30|20|10|610|4294967373||1||Abercrombie|||134|
161|A Dark Threat Looms|18|16|38|1350|4294967373||1||Chief Engineer Hinderweir VII|||199|
162|Rise of the Silithid|49|39|440|5700|4294967373||||Senior Surveyor Fizzledowser|||113|
163|Raven Hill|20|17|10|390|4294967373||1|1|Elaine Carevin||||
164|Deliveries to Sven|23|17|10|920|4294967373||1||Elaine Carevin||||
165|The Hermit|25|17|10|1000|4294967373||1|1|Elaine Carevin||||
166|The Defias Brotherhood|22|14|1581|2600|4294967373||1|1|Gryan Stoutmantle|||155|
167|Oh Brother...|20|15|1581|1550|4294967373||1|1|Wilder Thistlenettle||||
168|Collecting Memories|18|14|1581|1350|4294967373||1|1|Wilder Thistlenettle||||
169|WANTED: Gath'Ilzogg|26|15|44|2650|4294967373|||1|||||
170|A New Threat|2|1|132|170|4294967373||1|1|Balir Frosthammer|||179|
173|Worgen in the Woods|28|23|10|1150|4294967373||1|1|Calor||||
174|Look to the Stars|25|20|10|2000|4294967373||1|1|Viktori Prism'Antras||||
175|Look to the Stars|25|20|10|1000|4294967373||1|1|Viktori Prism'Antras|||174|
176|WANTED: "Hogger"|11|5|12|880|4294967373|||1|||||
177|Look to the Stars|25|20|10|1500|4294967373||1|1|Blind Mary|||175|
178|Theocritus' Retrieval|23|15|44|1400|4294967373||||||||
179|Dwarven Outfitters|1|1|132|80|4294967373||1|1|Sten Stoutarm||||
180|WANTED: Lieutenant Fangore|26|15|44|2650|4294967373|||1|||||
181|Look to the Stars|30|20|10|2450|4294967373||1|1|Viktori Prism'Antras|||177|
182|The Troll Cave|4|1|132|355|4294967373||1|1|Grelin Whitebeard||||
183|The Boar Hunter|3|1|132|250|4294967373||1|1|Talin Keeneye||||
184|Furlbrow's Deed|9|8|40|590|4294967373||||||||
185|Tiger Mastery|31|28|33|1250||||1|Ajeck Rouack|||583|
186|Tiger Mastery|33|28|33|1300||||1|Ajeck Rouack|||185|
187|Tiger Mastery|35|28|33|2050||||1|Ajeck Rouack|||186|
188|Tiger Mastery|37|28|33|2850||||1|Ajeck Rouack|||187|
189|Bloodscalp Ears|35|30|33|2050||||1|Kebok||||
190|Panther Mastery|31|28|33|1250||||1|Sir S. J. Erlgadin|||583|
191|Panther Mastery|33|28|33|1300||||1|Sir S. J. Erlgadin|||190|
192|Panther Mastery|38|28|33|2150||||1|Sir S. J. Erlgadin|||191|
193|Panther Mastery|40|28|33|3150||||1|Sir S. J. Erlgadin|||192|
194|Raptor Mastery|34|28|33|1350||||1|Hemet Nesingwary|||583|
195|Raptor Mastery|36|28|33|1400||||1|Hemet Nesingwary|||194|
196|Raptor Mastery|41|28|33|2450||||1|Hemet Nesingwary|||195|
197|Raptor Mastery|43|28|33|3600||||1|Hemet Nesingwary|||196|
198|Supplies to Private Thorsen|32|30|33|640|4294967373||||Krazek||||
199|A Dark Threat Looms|18|16|38|1350|4294967373|||||||250|
200|Bookie Herod|35|30|33|1350|4294967373||1|1|Lieutenant Doren|||215|
201|Investigate the Camp|32|28|33|255||||1|Krazek||||
202|Colonel Kurzen|40|30|33|3150|4294967373||1|1|Lieutenant Doren|||574|
203|The Second Rebellion|33|30|33|1950|4294967373||1|1|Sergeant Yohwa||||
204|Bad Medicine|34|30|33|2700|4294967373||1|1|Sergeant Yohwa||||
205|Troll Witchery|40|30|33|3150|4294967373||1|1|Brother Nimetz|||207|
206|Mai'Zoth|46|30|33|5050|4294967373||1|1|Brother Nimetz||||202,205
207|Kurzen's Mystery|38|30|33|3550|4294967373||1|1|Brother Nimetz||||204,203
208|Big Game Hunter|43|28|33|5350||||1|Hemet Nesingwary||||188,193,197
209|Skullsplitter Tusks|42|37|33|3450||||1|Kebok|||189|
210|Krazek's Cookery|37|32|33|1400|4294967373||1||Corporal Kaleb||||
211|Alas, Andorhal|60|50|28|8300|4294967373||1|1|Commander Ashlam Valorfist|||5097|
212|A Meal Served Cold|40|35|1519|3900|4294967373||1|1|Angus Stern||||
213|Hostile Takeover|36|31|33|2800||||1|Kebok||||
214|Red Silk Bandanas|17|14|1581|1250|4294967373||1|1|Scout Riell|||155|
215|Jungle Secrets|33|30|33|1300|4294967373||1|1|Private Thorsen||||
216|Between a Rock and a Thistlefur|24|21|331|1950|8589934770||2|1|Karang Amakkar||||
217|In Defense of the King's Lands|17|10|38|1600|4294967373||1|1|Captain Rugelfuss||||263,267
218|The Stolen Journal|5|1|132|560|4294967373||1|1|Grelin Whitebeard|||182|
219|Missing In Action|25|19|44|2550|4294967373||1||Corporal Keeshan||||
220|Call of Water|23|20|-82|460|8589934770|64|2||Brine|||1534|
221|Worgen in the Woods|29|23|10|1750|4294967373||1|1|Calor|||173|
222|Worgen in the Woods|31|23|10|1900|4294967373||1|1|Calor|||221|
223|Worgen in the Woods|31|23|10|3150|4294967373||1||Calor|||222|
224|In Defense of the King's Lands|12|10|38|910|4294967373||1|1|Mountaineer Cobbleflint||||
225|The Weathered Grave|35|28|10|690|4294967373|||1|||||
226|Wolves at Our Heels|21|19|10|1250|4294967373||1|1|Lars||||
227|Morgan Ladimore|35|28|10|275|4294967373||1|1|Sirra Von'Indi|||225|
228|Mor'Ladim|35|28|10|2750|4294967373||1|1|Commander Althea Ebonlocke|||227|
229|The Daughter Who Lived|35|28|10|275|4294967373||1|1|Commander Althea Ebonlocke|||228|
230|Sven's Camp|25|20|10|1000|4294967373|||||||95|
231|A Daughter's Love|35|28|10|1350|4294967373||1||Watcher Ladimore|||229|
232|Errand for Apothecary Zinge|45|38|1497|390|8589934770||2||Apothecary Zinge||||
233|Coldridge Valley Mail Delivery|3|1|132|190|4294967373||1||Sten Stoutarm|||179|
234|Coldridge Valley Mail Delivery|4|1|132|270|4294967373||1||Talin Keeneye|||233|
235|The Ashenvale Hunt|20|20|1637|155|8589934770||2|1|Warcaller Gorlach||||
237|In Defense of the King's Lands|15|10|38|1050|4294967373||1|1|Mountaineer Gravelgaw|||224|
238|Errand for Apothecary Zinge|45|38|1497|390|8589934770||2||Alessandro Luca|||232|
239|Westbrook Garrison Needs Help!|10|6|12|210|4294967373||1|1|Marshal Dughan|||76|
240|Return to Jitters|20|17|10|780|4294967373||1||Chef Grual|||93|
243|Into the Field|46|38|440|2000|8589934770||2||Apothecary Zinge|||238|
244|Encroaching Gnolls|16|11|44|290|4294967373||1|1|Guard Parker||||
245|Eight-Legged Menaces|21|17|10|1250|4294967373||1|1|Watcher Dodds||||
246|Assessing the Threat|17|11|44|950|4294967373||1|1|Deputy Feldon|||244|
247|The Hunt Completed|30|20|331|3050|8589934770||2|1|Senani Thunderheart||||2,23,24
248|Looking Further|22|20|44|1300|4294967373|||||||94|
249|Morganth|27|20|44|2750|4294967373||1|1|Theocritus|||248|
250|A Dark Threat Looms|18|16|38|680|4294967373||1|1|Chief Engineer Hinderweir VII||||
251|Translate Abercrombie's Note|30|20|10|245|4294967373||1||Lord Ello Ebonlocke|||160|
252|Translation to Ello|30|20|10|245|4294967373||1||Sirra Von'Indi|||401|
253|Bride of the Embalmer|30|20|10|3650|4294967373||1|1|Lord Ello Ebonlocke|||252|
254|Digging Through the Dirt|35|20|10||4294967373|||1|||||
255|Mercenaries|19|15|38|1800|4294967373||1|1|Magistrate Bluntnose||||
256|WANTED: Chok'sul|22|17|38|1750|4294967373|||1|||||
257|A Hunter's Boast|16|11|38|880|4294967373||1|1|Daryl the Youngling||||
258|A Hunter's Challenge|17|11|38|950|4294967373||1|1|Daryl the Youngling|||257|
261|Down the Scarlet Path|39|34|405|3000|4294967373||1|1|Brother Anton||||
262|The Shadowy Figure|25|20|10|510|4294967373||1||Sven Yorgen|||230|
263|In Defense of the King's Lands|15|10|38|1050|4294967373||1|1|Mountaineer Wallbang|||237|
264|Until Death Do Us Part|15|12|1638|540|8589934770||2||Clarice Foster||||
265|The Shadowy Search Continues|25|20|10|200|4294967373||1||Madame Eva|||262|
266|Inquire at the Inn|25|20|10|200|4294967373||1||Clerk Daltry|||265|
267|The Trogg Threat|12|10|38|910|4294967373||1|1|Captain Rugelfuss||||
268|Return to Sven|25|20|10|510|4294967373||1||Jitters|||453|
269|Seeking Wisdom|29|20|10|590|4294967373||1||Sven Yorgen|||323|
270|The Doomed Fleet|29|20|10|1200|4294967373||1|1|Bishop Farthing|||269|
271|Vyrin's Revenge|20|15|38|780|4294967373||1|1|Vyrin Swiftwind|||258|
272|Trial of the Sea Lion|16|16|-263|880|4294967304|1024||1|Tajarri|||29|
273|Resupplying the Excavation|15|10|38|270|4294967373||1|1|Jern Hornhelm|||302|
274|A Dark Threat Looms|18|16|38|340|4294967373||1||Ashlan Stonesmirk|||161|
275|Blisters on the Land|26|20|11|2650|4294967373||1|1|Rethiel the Greenwarden|||277|
276|Tramping Paws|21|20|11|1250|4294967373||1|1|Rethiel the Greenwarden||||
277|Fire Taboo|23|20|11|1850|4294967373||1|1|Rethiel the Greenwarden|||276|
278|A Dark Threat Looms|18|16|38|1350|4294967373||1|1|Chief Engineer Hinderweir VII|||274|
279|Claws from the Deep|22|20|11|1750|4294967373||1|1|Karl Boran||||
280|A Dark Threat Looms|18|16|38|680|4294967373||1||Chief Engineer Hinderweir VII|||278|
281|Reclaiming Goods|25|20|11|510|4294967373||1|1|Karl Boran|||279|
282|Senir's Observations|5|1|132|335|4294967373||1||Grelin Whitebeard|||218|
283|A Dark Threat Looms|20|16|38|1950|4294967373|||1||||280|
284|The Search Continues|25|20|11|510|4294967373|||1||||281|
285|Search More Hovels|25|20|11|1000|4294967373|||1||||284|
286|Return the Statuette|25|20|11|1500|4294967373|||||||285|
287|Frostmane Hold|9|7|1|590|4294967373||1|1|Senir Whitebeard||||
288|The Third Fleet|27|22|11|220|4294967373||1|1|First Mate Fitzsimmons||||
289|The Cursed Crew|29|22|11|1750|4294967373||1|1|First Mate Fitzsimmons|||288|
290|Lifting the Curse|30|22|11|1200|4294967373||1|1|First Mate Fitzsimmons|||289|
291|The Reports|10|1|1|420|4294967373||1||Senir Whitebeard||||287,98323
292|The Eye of Paleth|30|22|11|1200|4294967373|||||||290|
293|Cleansing the Eye|30|22|11|2450|4294967373||1||Glorin Steelbrow|||292|
294|Ormer's Revenge|24|22|11|1950|4294967373||1|1|Ormer Ironbraid||EXC||
295|Ormer's Revenge|27|22|11|2200|4294967373||1|1|Ormer Ironbraid||EXC|294|
296|Ormer's Revenge|29|22|11|2950|4294967373||1|1|Ormer Ironbraid||EXC|295|
297|Gathering Idols|18|13|38|1350|4294967373||1|1|Magmar Fellhew||||
298|Excavation Progress Report|15|10|38|270|4294967373||1||Prospector Ironband||||
299|Uncovering the Past|27|22|11|2200|4294967373||1|1|Prospector Whelgar||EXC||
301|Report to Ironforge|15|10|38|540|4294967373||1||Jern Hornhelm|||298|
302|Powder to Ironband|15|10|38|270|4294967373||1|1|Prospector Stormpike|||301|
303|The Dark Iron War|30|22|11|2450|4294967373||1|1|Motley Garmason||||
304|A Grim Task|34|26|11|3350|4294967373||1|1|Longbraid the Grim||||
305|In Search of the Excavation Team|24|21|11|970|4294967373||1|1|Tarrel Rockweaver||EXC||
306|In Search of the Excavation Team|24|21|11|485|4294967373||1||Merrin Rockweaver|||305|
307|Filthy Paws|15|9|38|1350|4294967373||1|1|Mountaineer Stormpike||||
308|Distracting Jarven|7|1|1||4294967373||1|1|Jarven Thunderbrew||||
309|Protecting the Shipment|15|10|38|1050|4294967373||1||Miran||EXC|454|
310|Bitter Rivals|6|2|1|135|4294967373||1||Marleth Barleybrew||||
311|Return to Marleth|7|2|1|630|4294967373|||||||310|
312|Tundra MacGrann's Stolen Stash|12|7|1|910|4294967373||1|1|Tundra MacGrann||||
313|The Grizzled Den|7|4|1|630|4294967373||1|1|Pilot Stonegear||||
314|Protecting the Herd|12|6|1|910|4294967373||1|1|Rudra Amberstill||||
315|The Perfect Stout|9|5|1|780|4294967373||1|1|Rejold Barleybrew||||
317|Stocking Jetsteam|6|2|1|680|4294967373||1|1|Pilot Bellowfiz||||
318|Evershine|7|2|1|160|4294967373||1|1|Pilot Bellowfiz|||317|
319|A Favor for Evershine|8|2|1|530|4294967373||1|1|Rejold Barleybrew|||318|
320|Return to Bellowfiz|8|2|1|880|4294967373||1||Rejold Barleybrew|||319|
321|Lightforge Iron|29|20|10|590|4294967373||1|1|Glorin Steelbrow|||270|
322|Blessed Arm|29|20|10|1200|4294967373||1||Glorin Steelbrow|||324|
323|Proving Your Worth|28|20|10|2300|4294967373||1|1|Sven Yorgen|||268|
324|The Lost Ingots|29|20|10|1750|4294967373|||1||||321|
325|Armed and Ready|29|20|10|590|4294967373||1||Grimand Elmore|||322|
328|The Hidden Key|37|30|33|1400|4294967373|||||||200|
329|The Spy Revealed!|37|30|33|1400|4294967373|||||||328|
330|Patrol Schedules|37|30|33|285|4294967373||1|1|Lieutenant Doren|||329|
331|Report to Doren|37|30|33|2850|4294967373||1|1|Corporal Sethman|||330|
332|Wine Shop Advert|2|1|1519|130|4294967373||1||Renato Gallina||||
333|Harlan Needs a Resupply|2|1|1519|85|4294967373||1||Harlan Bagley||||
334|Package for Thurman|2|1|1519|130|4294967373||1||Rema Schneider||||
335|A Noble Brew|30|25|1519|2450|4294967373||1|1|Zardeth of the Black Claw||||
336|A Noble Brew|30|25|1519|2450|4294967373||1||Zardeth of the Black Claw|||335|
337|An Old History Book|25|20|10|1500|4294967373||||||||
338|The Green Hills of Stranglethorn|40|30|33|4700||||1|Barnil Stonepot|||583|
339|Chapter I|40|30|33|780||||1|Barnil Stonepot||||
340|Chapter II|40|30|33|780||||1|Barnil Stonepot||||
341|Chapter III|40|30|33|780||||1|Barnil Stonepot||||
342|Chapter IV|40|30|33|780||||1|Barnil Stonepot||||
343|Speaking of Fortitude|24|20|1519|195|4294967373||1|1|Brother Kristoff||||
344|Brother Paxton|24|20|1519|485|4294967373||1|1|Milton Sheaf|||343|
345|Ink Supplies|24|20|1519|485|4294967373||1|1|Brother Paxton|||344|
346|Return to Kristoff|24|20|1519|1950|4294967373||1||Brother Paxton|||347|
347|Rethban Ore|24|20|1519|970|4294967373||1|1|Foreman Oslow|||345|
348|Stranglethorn Fever|45|40|33|5850||||1|Fin Fizracket||||
349|Stranglethorn Fever|45|32|33|||||1|Witch Doctor Unbagwa||||
350|Look to an Old Friend|31|16|1519|250|4294967373||1|1|Master Mathias Shaw|||393|
351|Find OOX-17/TN!|48|43|440|4400|||||||||
353|Stormpike's Delivery|15|9|1519|1050|4294967373||1||Grimand Elmore||||
354|Deaths in the Family|11|7|85|880|8589934770||2|1|Coleman Farthing||||
355|Speak with Sevren|10|7|85|85|8589934770||2|1|Coleman Farthing||||354,362
356|Rear Guard Patrol|11|6|85|660|8589934770||2|1|Deathguard Linnea||||
357|The Lich's Identity|8|5|1497|530|8589934770||2|1|Bethor Iceshard|||405|
358|Graverobbers|8|4|85|700|8589934770||2|1|Magistrate Sevren||||
359|Forsaken Duties|9|6|85|195|8589934770||2|1|Magistrate Sevren|||358|
360|Return to the Magistrate|9|6|85|390|8589934770||2|1|Deathguard Linnea|||359|
361|A Letter Undelivered|7|4|85|475|8589934770||||||||
362|The Haunted Mills|10|7|85|420|8589934770||2|1|Coleman Farthing||||
363|Rude Awakening|1|1|154|40|16||2|1|Undertaker Mordo||||
364|The Mindless Ones|2|1|154|170|8589934770||2|1|Shadow Priest Sarvis||||
365|Fields of Grief|7|4|85|630|8589934770||2|1|Deathguard Simmer||||
366|Return the Book|8|5|85|350|8589934770||2||Bethor Iceshard|||357|
367|A New Plague|6|6|85|540|8589934770||2|1|Apothecary Johaan||||
368|A New Plague|9|6|85|780|8589934770||2|1|Apothecary Johaan|||367|
369|A New Plague|11|6|85|220|8589934770||2|1|Apothecary Johaan|||368|
370|At War With The Scarlet Crusade|9|5|85|780|8589934770||2|1|Executor Zygand|||427|
371|At War With The Scarlet Crusade|10|5|85|840|8589934770||2|1|Executor Zygand|||370|
372|At War With The Scarlet Crusade|12|5|85|910|8589934770||2|1|Executor Zygand|||371|
373|The Unsent Letter|22|16|1519|870|4294967373||||||||
374|Proof of Demise|7|5|85|630|8589934770||2|1|Deathguard Burgess|||427|
375|The Chill of Death|8|7|85|700|8589934770||2|1|Gretchen Dedmar||||
376|The Damned|2|2|154|170|8589934770||2|1|Novice Elreth||||
377|Crime and Punishment|26|22|717|2100|4294967373||1|1|Councilman Millstipe||||
378|The Fury Runs Deep|27|22|717|2750|4294967373||1|1|Motley Garmason|||303|
379|Slake That Thirst|46|38|440|3050|8589934770|||1|Chief Engineer Bilgewhizzle|||243|
380|Night Web's Hollow|4|2|154|355|8589934770||2|1|Executor Arren|||376|
381|The Scarlet Crusade|4|2|154|355|8589934770||2|1|Executor Arren|||380|
382|The Red Messenger|5|2|154|670|8589934770||2|1|Executor Arren|||381|
383|Vital Intelligence|5|2|154|335|8589934770||2||Executor Arren|||382|
384|Beer Basted Boar Ribs|7|5|-304|630|4294967373||1|1|Ragnar Thunderbrew||||
385|Crocolisk Hunting|15|10|38|1050|4294967373||1|1|Marek Ironheart||||
386|What Comes Around...|25|22|717|2000|4294967373||1|1|Guard Berton||||
387|Quell the Uprising|26|22|717|2650|4294967373||1|1|Warden Thelwater||||
388|The Color of Blood|26|22|717|2650|4294967373||1|1|Nikova Raskol||||
389|Bazil Thredd|22|16|1519|435|4294967373||1|1|Baros Alexston||STK|373|
391|The Stockade Riots|29|16|717|2950|4294967373||1|1|Warden Thelwater|||389|
392|The Curious Visitor|29|16|1519|590|4294967373||1||Warden Thelwater|||391|
393|Shadow of the Past|29|16|1519|590|4294967373||1||Baros Alexston|||392|
394|The Head of the Beast|31|16|1519|250|4294967373||1|1|Elling Trias|||434|
395|Brotherhood's End|31|16|1519|630|4294967373||1|1|Master Mathias Shaw|||394|
396|An Audience with the King|31|16|1519|3750|4294967373||1||Baros Alexston|||395|
397|You Have Served Us Well|30|25|1519|245|65|256|1|1|Zardeth of the Black Claw|||336|
398|WANTED: Maggot Eye|10|6|85|840|8589934770|||1|||||
399|Humble Beginnings|15|10|1519|1050|4294967373||1|1|Baros Alexston||||
400|Tools for Steelgrill|5|2|1|110|4294967373||1||Tharek Blackstone||||
401|Wait for Sirra to Finish|30|20|10|1850|4294967373||1||Sirra Von'Indi|||251|
403|Guarded Thunderbrew Barrel|1|1|1||4294967373|||1|||||
404|A Putrid Task|6|4|85|405|8589934770||2|1|Deathguard Dillinger||||
405|The Prodigal Lich|8|5|85|175|8589934770||2||Magistrate Sevren|||358|
407|Fields of Grief|7|4|85|160|8589934770||2||Apothecary Johaan|||365|
408|The Family Crypt|13|7|85|910|8589934770||2|1|Magistrate Sevren|||355|
409|Proving Allegiance|12|5|85|680|8589934770||2||Gunther Arcanus|||366|
410|The Dormant Shade|10|5|85||8589934770|||1|||||
411|The Prodigal Lich Returns|12|5|85|910|8589934770||2||Gunther Arcanus|||409|
412|Operation Recombobulation|10|7|1|840|4294967373||1|1|Razzle Sprysprocket||||
413|Shimmer Stout|10|8|1|420|4294967373||1||Rejold Barleybrew|||315|
414|Stout to Kadrell|10|8|1|630|4294967373||1||Mountaineer Barleybrew|||413|
415|Rejold's New Brew|10|8|1|85|4294967373||1|1|Pilot Bellowfiz|||315|
416|Rat Catching|11|10|38|880|4294967373||1|1|Mountaineer Kadrell||||
417|A Pilot's Revenge|11|8|1|660|4294967373|||||||419|
418|Thelsamar Blood Sausages|11|7|38|880|4294967373||1|1|Vidra Hearthstove||||
419|The Lost Pilot|10|8|1|420|4294967373||1|1|Pilot Hammerfoot||||
420|Senir's Observations|5|1|132|335|4294967373||1||Mountaineer Thalos|||282|
421|Prove Your Worth|10|9|130|880|8589934770||2|1|Dalar Dawnweaver||||
422|Arugal's Folly|11|9|130|880|8589934770||2|1|Dalar Dawnweaver|||421|
423|Arugal's Folly|14|9|130|980|8589934770||2|1|Dalar Dawnweaver|||422|
424|Arugal's Folly|15|9|130|1050|8589934770||2|1|Dalar Dawnweaver|||423|
425|Ivar the Foul|12|10|130|680|8589934770||2|1|Rane Yorick|||91921|
426|The Mills Overrun|8|6|85|880|8589934770||2|1|Deathguard Dillinger|||404|
427|At War With The Scarlet Crusade|8|5|85|700|8589934770||2|1|Executor Zygand||||
428|Lost Deathstalkers|12|10|130|225|8589934770||2|1|High Executor Hadrec||||
429|Wild Hearts|11|10|130|440|8589934770||2|1|Rane Yorick||||
430|Return to Quinn|11|10|130|660|8589934770||2||Apothecary Renferrel|||429|
431|Candles of Beckoning|10|5|85||8589934770|||1|||||
432|Those Blasted Troggs!|9|5|1|590|4294967373||1|1|Foreman Stonebrow||||
433|The Public Servant|11|6|1|660|4294967373||1|1|Senator Mehr Stonehallow||||
434|The Attack!|31|16|1519|1900|4294967373||1||Tyrion|||2746|
435|Escorting Erland|11|10|130|880|8589934770||2||Deathstalker Erland||||
436|Ironband's Excavation|18|13|38|340|4294967373||1|1|Jern Hornhelm||||
437|The Dead Fields|14|10|130|980|8589934770||2|1|High Executor Hadrec||||
438|The Decrepit Ferry|16|10|130|880|8589934770||2|1|High Executor Hadrec|||437|
439|Rot Hide Clues|16|10|130|290|8589934770|||||||438|
440|The Engraved Ring|16|10|130|580|8589934770||2||High Executor Hadrec|||439|
441|Raleigh and the Undercity|16|10|130|580|8589934770||2||Magistrate Sevren|||440|
442|Assault on Fenris Isle|24|10|130|1950|8589934770||2|1|High Executor Hadrec|||448|
443|Rot Hide Ichor|17|10|130|1250|8589934770||2|1|High Executor Hadrec|||439|
444|Rot Hide Origins|17|10|130|315|8589934770||2||Apothecary Renferrel|||443|
445|Delivery to Silverpine Forest|10|9|85|630|8589934770||2||Apothecary Johaan||||
446|Thule Ravenclaw|16|10|130|290|8589934770||2||Bethor Iceshard|||444|
447|A Recipe For Death|12|9|130|910|8589934770||2|1|Apothecary Renferrel||||
448|Report to Hadrec|16|10|130|580|8589934770||2|1|Apothecary Renferrel|||446|
449|The Deathstalkers' Report|11|10|130|440|8589934770||2||Rane Yorick|||435|
450|A Recipe For Death|15|9|130|1350|8589934770||2|1|Master Apothecary Faranell|||447|
451|A Recipe For Death|18|9|130|2050|8589934770||2|1|Apothecary Renferrel|||450|
452|Pyrewood Ambush|15|12|130|1350|8589934770||2||Deathstalker Faerleia||||
453|Finding the Shadowy Figure|25|20|10|1000|4294967373||1||Tavernkeep Smitts|||266|
454|After the Ambush|15|10|38|105|4294967373||1|1|Huldar|||273|
455|The Algaz Gauntlet|21|19|11|1250|4294967373||1|1|Mountaineer Rockgar||||
456|The Balance of Nature|2|1|188|170|4294967373||1|1|Conservator Ilthalaine||||
457|The Balance of Nature|3|1|188|250|4294967373||1|1|Conservator Ilthalaine|||456|
458|The Woodland Protector|1|1|188|40|4294967373||1|1|Melithar Staghelm||||
459|The Woodland Protector|3|1|188|250|4294967373||1|1|Tarindrella|||458|
460|Resting in Pieces|17|12|130|630|8589934770||||||||
461|The Hidden Niche|18|12|130|680|8589934770|||||||460|
463|The Greenwarden|21|20|11|830|4294967373||1|1|First Mate Fitzsimmons||||
464|War Banners|28|23|11|2300|4294967373||1|1|Captain Stoutfist||||
465|Nek'rosh's Gambit|31|23|11|1900|4294967373||1||Captain Stoutfist||||464,98221
466|Search for Incendicite|22|20|1|1750|4294967373||1|1|Pilot Stonegear||||
467|Stonegear's Search|23|20|1|460|4294967373||1|1|Mountaineer Kadrell||||
468|Report to Mountaineer Rockgar|21|19|11|165|4294967373||1|1|Mountaineer Kadrell||||
469|Daily Delivery|21|18|11|830|4294967373||1||Einar Stonegrip||||
470|Digging Through the Ooze|24|19|11|2400|4294967373||1|1|Sida||||
471|Apprentice's Duties|26|18|11|2100|4294967373||1|1|James Halloran|||484|
472|Fall of Dun Modr|30|25|11|1200|4294967373||1|1|Harlo Barnaby||||
473|Report to Captain Stoutfist|28|23|11|230|4294967373||1|1|Valstag Ironjaw|||455|
474|Defeat Nek'rosh|32|23|11|2550|4294967373|||1||||465|
475|A Troubling Breeze|6|4|141|270|4294967373||1|1|Athridas Bearmantle||||
476|Gnarlpine Corruption|6|4|141|540|4294967373||1|1|Gaerolas Talvethren|||475|
477|Border Crossings|14|10|130|980|8589934770||2|1|Shadow Priest Allister||||
478|Maps and Runes|14|10|130|740|8589934770|||||||477|
479|Ambermill Investigations|16|10|130|1150|8589934770||2|1|Shadow Priest Allister|||482|
480|The Weaver|22|10|130|1750|8589934770||2|1|Shadow Priest Allister||||479,95981
481|Dalar's Analysis|14|10|130|100|8589934770||2||Shadow Priest Allister|||478|
482|Dalaran's Intentions|14|10|130|100|8589934770||2|1|Dalar Dawnweaver|||481|
483|The Relics of Wakening|9|4|141|780|4294967373||1|1|Athridas Bearmantle|||476|
484|Young Crocolisk Skins|22|18|11|1750|4294967373||1|1|James Halloran||||
485|Find OOX-09/HL!|48|43|47|4400|||||||||
486|Ursal the Mauler|12|4|141|1150|4294967373||1|1|Athridas Bearmantle|||483|
487|The Road to Darnassus|8|5|141|700|4294967373||1|1|Moon Priestess Amara||||
488|Zenn's Bidding|5|4|141|450|4294967373||1|1|Zenn Foulhoof||||
489|Seek Redemption!|7|4|141|630|4294967373||1|1|Sentinel Kyra Starsong|||488|
490|Bounty: Gnarlpine Furbolg|8|5|141|700|4294967373||1|1|Sentinel Shayla Nightbreeze||||
491|Wand to Bethor|18|12|130|1700|8589934770|||||||461|
492|A New Plague|11|6|85|880|8589934770||2||Apothecary Johaan|||369|
493|Journey to Hillsbrad Foothills|20|19|130|1150|8589934770||2||Apothecary Renferrel||||
494|Time To Strike|20|19|267|780|8589934770||2|1|Deathstalker Lesh||||
495|The Crown of Will|39|34|1497|300|8589934770||2|1|Sharlindra||||
496|Elixir of Suffering|22|19|267|175|8589934770||2|1|Apothecary Lydon||||
498|The Rescue|22|17|267|2200|8589934770||2|1|Krusk||||
499|Elixir of Suffering|22|19|267|1750|8589934770||2||Apothecary Lydon|||496|
500|Crushridge Bounty|36|30|36|3500|4294967373||1|1|Marshal Redpath||||
501|Elixir of Pain|24|21|267|1950|8589934770||2|1|Apothecary Lydon||||
502|Elixir of Pain|24|21|267|2900|8589934770||2||Apothecary Lydon|||501|
503|Gol'dir|36|29|267|2800|8589934770||2|1|Krusk|||533|
504|Crushridge Warmongers|40|30|36|4700|4294967373||1|1|Marshal Redpath|||500|
505|Syndicate Assassins|33|26|36|1950|4294967373||1|1|Magistrate Henry Maleb||||
506|Blackmoore's Legacy|36|29|267|2100|8589934770||2|1|Gol'dir|||503|
507|Lord Aliden Perenolde|42|29|267|4300|8589934770||2|1|Krusk|||506|
508|Taretha's Gift|40|29|267|3900|8589934770||||Elysa|||507|
509|Elixir of Agony|28|24|267|2300|8589934770||2|1|Apothecary Lydon||||
510|Foreboding Plans|34|26|36|1350|4294967373||||||||
511|Encrypted Letter|34|30|36|1350|4294967373||||||||
512|Noble Deaths|36|26|36|2800|4294967373||1|1|Magistrate Henry Maleb|||510|
513|Elixir of Agony|28|24|267|1150|8589934770||2||Apothecary Lydon|||509|
514|Letter to Stormpike|34|30|36|1350|4294967373||1||Loremaster Dibbs|||511|
515|Elixir of Agony|30|24|267|3050|8589934770||2||Master Apothecary Faranell|||513|
516|Beren's Peril|21|16|130|1250|8589934770||2|1|Shadow Priest Allister||||
517|Elixir of Agony|30|24|267|1200|8589934770||2|1|Apothecary Lydon|||515|
518|The Crown of Will|39|34|267|2250|8589934770||2|1|Melisara||||
519|The Crown of Will|41|34|267|3300|8589934770||2|1|Melisara|||518|
520|The Crown of Will|43|34|267|4450|8589934770||2|1|Melisara|||519|
521|The Crown of Will|43|34|267|3600|8589934770||2||Melisara|||520|
522|Assassin's Contract|38|30|36|710|4294967373||||||||
523|Baron's Demise|40|30|36|3900|4294967373||1|1|Magistrate Henry Maleb|||522|
524|Elixir of Agony|30|24|267|3650|8589934770||2||Apothecary Lydon|||517|
525|Further Mysteries|34|30|36|1350|4294967373||1||Prospector Stormpike|||514|
526|Lightforge Ingots|29|20|10|1750|4294967373||1|1|Glorin Steelbrow|||321|
527|Battle of Hillsbrad|24|19|267|1950|8589934770||2|1|High Executor Darthalia||||
528|Battle of Hillsbrad|25|19|267|2000|8589934770||2|1|High Executor Darthalia|||527|
529|Battle of Hillsbrad|26|19|267|2100|8589934770||2|1|High Executor Darthalia|||528|
530|A Husband's Revenge|20|10|130|1550|8589934770||2|1|Raleigh Andrean|||441|
531|Vyrin's Revenge|20|15|38|1550|4294967373||1||Daryl the Youngling|||271|
532|Battle of Hillsbrad|26|19|267|2100|8589934770||2|1|High Executor Darthalia|||529|
533|Infiltration|34|29|267|2700|8589934770||2|1|Krusk|||498|
535|Valik|34|29|36|270|8589934770||2|1|Henchman Valik||||
536|Down the Coast|30|25|267|1850|4294967373||1|1|Lieutenant Farren Orinelle||||
537|Dark Council|40|30|36|3150|4294967373||1|1|Magistrate Henry Maleb|||525|
538|Southshore|38|20|1519|710|4294967373||1|1|Milton Sheaf|||337|
539|Battle of Hillsbrad|28|19|267|2300|8589934770||2|1|High Executor Darthalia|||532|
540|Preserving Knowledge|38|20|1519|3550|4294967373||1|1|Loremaster Dibbs|||538|
541|Battle of Hillsbrad|30|19|267|2450|8589934770||2|1|High Executor Darthalia|||539|
542|Return to Milton|38|20|1519|3550|4294967373||1||Loremaster Dibbs|||540|
543|The Perenolde Tiara|40|30|1519|4700|4294967373||1|1|Count Remington Ridgewell||||
544|Prison Break In|33|30|267|3300|8589934770||2|1|Magus Wordeen Voidglare||||
545|Dalaran Patrols|35|30|36|2050|8589934770||2|1|Magus Wordeen Voidglare||||544,93680
546|Souvenirs of Death|25|20|267|2550|8589934770||2|1|Deathguard Samsa|||527|
547|Humbert's Sword|30|26|267|3050|8589934770||2|1|Deathguard Humbert||||
549|WANTED: Syndicate Personnel|22|17|267|1750|8589934770|||1|||||
550|Battle of Hillsbrad|32|19|267|2550|8589934770||2||High Executor Darthalia|||541|
551|The Ensorcelled Parchment|40|30|36|780|4294967373||||||||
552|Helcular's Revenge|33|29|267|2650|8589934770||2|1|Novice Thaivand||||
553|Helcular's Revenge|33|29|267|3300|8589934770||2||Novice Thaivand|||552|
554|Stormpike's Deciphering|40|28|36|1550|4294967373||1||Loremaster Dibbs|||551|
555|Soothing Turtle Bisque|31|28|267|2500|4294967373||1|1|Chef Jessen||||
556|Stone Tokens|33|30|267|2650|8589934770||2|1|Keeper Bel'varil||||
557|Bracers of Binding|33|30|267|2650|8589934770||2|1|Keeper Bel'varil|||556|
559|Farren's Proof|32|25|267|2550|4294967373||1|1|Lieutenant Farren Orinelle|||536|
560|Farren's Proof|32|25|267|255|4294967373||1||Lieutenant Farren Orinelle|||559|
561|Farren's Proof|32|25|267|255|4294967373||1|1|Marshal Redpath|||560|
562|Stormwind Ho!|32|25|267|1950|4294967373||1|1|Lieutenant Farren Orinelle|||561|
563|Reassignment|32|25|267|3200|4294967373||1||Lieutenant Farren Orinelle|||562|
564|Costly Menace|34|30|267|2700|4294967373||1|1|Darren Malvew||||
565|Bartolo's Yeti Fur Cloak|34|29|267|2700|4294967373||1|1|Bartolo Ginsetti||||
566|WANTED: Baron Vardus|40|35|267|3150|8589934770|||1||||549|
567|Dangerous!|28|19|267|2300|8589934770|||1|||||
568|The Defense of Grom'gol|36|33|33|2800|8589934770||2|1|Commander Aggro'gosh||||
569|The Defense of Grom'gol|37|33|33|2850|8589934770||2|1|Commander Aggro'gosh|||568|
570|Mok'thardin's Enchantment|38|33|33|2150|8589934770||2|1|Far Seer Mok'thardin||||
571|Mok'thardin's Enchantment|41|33|33|2450|8589934770||2|1|Far Seer Mok'thardin|||572|
572|Mok'thardin's Enchantment|41|33|33|2450|8589934770||2|1|Far Seer Mok'thardin|||570|
573|Mok'thardin's Enchantment|44|33|33|4650|8589934770||2|1|Far Seer Mok'thardin|||571|
574|Special Forces|38|30|33|2850|4294967373||1|1|Sergeant Yohwa||||203,204
575|Supply and Demand|31|26|33|1250||||1|Drizzlik||||
576|Keep An Eye Out|42|37|33|2550||||1|Dizzy One-Eye|||597|
577|Some Assembly Required|36|31|33|1400||||1|Drizzlik|||575|
578|The Stone of the Tides|37|32|33|2850|4294967373||||Baron Revilgaz|||616|
579|Stormwind Library|1|1|1519||4294967373||1|1|Donyal Tovald||||
580|Whiskey Slim's Lost Grog|50|40|33|4700||||1|Whiskey Slim||||
581|Hunt for Yenniku|34|30|33|2000|8589934770||2|1|Nimboya||||
582|Headhunting|37|30|33|2100|8589934770||2|1|Nimboya|||581|
583|Welcome to the Jungle|30|28|33|245||||1|Barnil Stonepot||||
584|Bloodscalp Clan Heads|41|30|33|3300|8589934770||2|1|Nimboya|||582|
585|Speaking with Nezzliok|40|30|33|2350|8589934770|||1||||584|
586|Speaking with Gan'zulah|46|30|33|4050|8589934770|||1||||584|
587|Up to Snuff|41|37|33|1650||||1|Deeg|||597|
588|The Fate of Yenniku|45|30|33|390|8589934770|||1|||||585,586
589|The Singing Crystals|45|30|33|3900|8589934770||2|1|Kin'weelay|||588|
590|A Rogue's Deal|5|1|154|110|8589934770||2||Calvin Montague|||8|
591|The Mind's Eye|46|30|33|5050|8589934770||2|1|Kin'weelay|||589|
592|Saving Yenniku|46|30|33|5050|8589934770||2||Kin'weelay|||591|
593|Filling the Soul Gem|46|1|33||8589934770|||1|Yenniku||||
594|Message in a Bottle|45|45|33|2900|||||||||
595|The Bloodsail Buccaneers|41|37|33|2450||||1|First Mate Crazz||||
596|Bloody Bone Necklaces|37|30|33|2100|8589934770||2|1|Kin'weelay||||
597|The Bloodsail Buccaneers|41|37|33|2450||||1||||595|
598|Split Bone Necklace|42|30|33|3450|8589934770||2|1|Kin'weelay||||596,629
599|The Bloodsail Buccaneers|41|37|33|820||||1|First Mate Crazz|||597|
600|Venture Company Mining|41|30|33|3300||||1|Crank Fizzlebub|||605|
601|Water Elementals|37|32|33|2850|4294967373|||1|Baron Revilgaz|||578|
602|Magical Analysis|37|32|33|1400|4294967373||||Baron Revilgaz|||601|
603|Ansirem's Key|37|32|33|1400|4294967373|||1|Archmage Ansirem Runeweaver|||602|
604|The Bloodsail Buccaneers|43|37|33|3600||||1|Fleet Master Seahorn|||599|
605|Singing Blue Shards|35|30|33|2750||||1|Crank Fizzlebub||||
606|Scaring Shaky|41|30|33|3300||||1|"Sea Wolf" MacKinley||||
607|Return to MacKinley|41|30|33|2450|||||"Shaky" Phillipe|||606|
608|The Bloodsail Buccaneers|45|37|33|4850||||1|Fleet Master Seahorn|||604|
609|Voodoo Dues|44|30|33|3750||||1|"Sea Wolf" MacKinley|||607|
610|"Pretty Boy" Duncan|39|32|33|2250|4294967373|||1|Catelyn the Blade|||603|
611|The Curse of the Tides|40|32|33|3150|4294967373||||Catelyn the Blade|||610|
613|Cracking Maury's Foot|44|30|33|4650||||1|"Sea Wolf" MacKinley|||609|
616|The Haunted Isle|37|32|33|285|4294967373|||1|Krazek||||
617|Akiris by the Bundle|43|38|33|3600||||1|Privateer Bloads||||
619|Enticing Negolash|52|35|33|||||1|||||
621|Zanzil's Secret|44|35|33|3750||||1|Crank Fizzlebub||||
622|Return to Corporal Kaleb|37|32|33|2850|4294967373||||Krazek|||627|
623|Akiris by the Bundle|43|38|33|2700|4294967373||||Privateer Bloads|||617|
624|Cortello's Riddle|43|35|33|3600|||||||||
625|Cortello's Riddle|43|35|33|3600||||1||||624|
626|Cortello's Riddle|51|35|33|6100||||1||||625|
627|Favor for Krazek|37|32|33|2100|4294967373|||1|Krazek|||210|
628|Excelsior|38|31|33|2850||||1|Drizzlik|||577|
629|The Vile Reef|37|30|33|2850|8589934770||2|1|Kin'weelay||||
630|Message in a Bottle|51|45|33|7350||||1|Princess Poobah|||594|
631|The Thandol Span|31|26|11|2500|4294967373||1|1|Rhag Garmason||||
632|The Thandol Span|31|26|11|2500|4294967373|||||||631|
633|The Thandol Span|31|26|11|2500|4294967373||1|1|Rhag Garmason|||632|
634|Plea to the Alliance|31|28|11|1250|4294967373||1|1|Rhag Garmason|||633|
635|Crystal in the Mountains|35|30|45|1350|||||||||
637|Sully Balloo's Letter|30|25|1537|2450|4294967373||||||||
638|Trollbane|37|32|33|710|8589934770||2|1|Nimboya||||
639|Sigil of Strom|37|32|45|2850|8589934770||2|1|Zengu||||
640|The Broken Sigil|40|32|45|3150|8589934770||2|1|Zengu|||639|
641|Sigil of Thoradin|40|32|45|315|8589934770||2||Tor'gan|||640|
642|The Princess Trapped|37|30|45|2850||||1|||||
643|Sigil of Arathor|41|32|45|3300|8589934770||2|1|Zengu|||641|
644|Sigil of Trollbane|42|32|45|3450|8589934770||2|1|Zengu|||643|
645|Trol'kalar|42|32|45|860|8589934770||2||Zengu|||644|
646|Trol'kalar|42|32|45|4300|8589934770|||||||645|
647|MacKreel's Moonshine|30|28|11|3050|4294967373||1||Foggy MacKreel||||
648|Rescue OOX-17/TN!|48|43|440|5450|||||Homing Robot OOX-17/TN|||351|
649|Ripple Recovery|48|42|1637|440|8589934770||2|1|Dran Droffers||||
650|Ripple Recovery|48|42|1637|4400|8589934770||2|1|Malton Droffers|||649|
651|Stones of Binding|38|30|45|2850||||1||||642|
652|Breaking the Keystone|42|30|45|3450||||1||||651|
653|Myzrael's Allies|40|30|45|2350|4294967373|||1||||652|
654|Tanaris Field Sampling|46|38|440|4050|8589934770|||||||379|
655|Hammerfall|34|29|45|270|8589934770||2|1|Gor'mul||||
656|Summoning the Princess|50|30|45|7100|||||Theldurin the Lost|||692|
657|Hints of a New Plague?|36|30|267||4294967373||1|1|Quae|||658|
658|Hints of a New Plague?|36|30|267|2800|4294967373||1|1|Quae|||659|
659|Hints of a New Plague?|33|30|267|1300|4294967373||1|1|Phin Odelic||||
660|Hints of a New Plague?|37|30|267|2850|4294967373||1||Kinelory|||657|
661|Hints of a New Plague?|37|30|267|3550|4294967373||1|1|Quae|||660|
662|Deep Sea Salvage|40|35|45|3150||||1|First Mate Nilzlix|||663|
663|Land Ho!|35|35|45|690||||1|Lolo the Lookout||||
664|Drowned Sorrows|40|35|45|3150||||1|Captain Steelgut|||663|
665|Sunken Treasure|40|35|45|3150|||||Professor Phizzlethorpe|||663|
666|Sunken Treasure|40|35|45|3900|||||Doctor Draxlegauge|||665|
667|Death From Below|44|35|45|4650|||||Shakes O'Breen|||670|
668|Sunken Treasure|40|35|45|1550|||||Doctor Draxlegauge|||666|
669|Sunken Treasure|40|35|45|3150|||||Shakes O'Breen|||668|
670|Sunken Treasure|40|35|45|3150|||||Fleet Master Seahorn|||669|
671|Foul Magics|33|30|45|2650|8589934770||2|1|Tor'gan||||
672|Raising Spirits|34|29|45|2700|8589934770||2|1|Tor'gan|||655|
673|Foul Magics|40|35|45|3150|8589934770||2|1|Tor'gan|||671|
674|Raising Spirits|34|29|45|270|8589934770||2||Tor'gan|||672|
675|Raising Spirits|34|29|45|270|8589934770||2|1|Gor'mul|||674|
676|The Hammer May Fall|32|30|267|2550|8589934770||2|1|Tallow||||
677|Call to Arms|32|30|45|2550|8589934770||2|1|Drum Fel||||
678|Call to Arms|38|30|45|2850|8589934770||2|1|Drum Fel|||677|
679|Call to Arms|40|30|45|3150|8589934770||2|1|Drum Fel|||678|
680|The Real Threat|40|30|45|3900|8589934770||2|1|Korin Fel|||678|
681|Northfold Manor|31|30|45|2500|4294967373||1|1|Captain Nials||||
682|Stromgarde Badges|37|30|45|3550|4294967373||1|1|Captain Nials|||681|
683|Sara Balloo's Plea|30|25|1537|1200|4294967373||1||Sara Balloo|||637|
684|WANTED: Marez Cowl|39|30|45|3750|4294967373|||1|||||
685|WANTED: Otto and Falconcrest|40|30|45|3900|4294967373|||1|||||
686|A King's Tribute|30|25|1537|1200|4294967373||1|1|King Magni Bronzebeard|||683|
687|Theldurin the Lost|40|30|45|1550||||1|Gerrig Bonegrip|Zaruk||653|
688|Myzrael's Allies|40|30|45|315|8589934770|||1||||652|
689|A King's Tribute|31|25|1537|2500|4294967373||1|1|Grand Mason Marblesten|||686|
690|Malin's Request|32|30|1519|1950|4294967373||1|1|Archmage Malin||||
691|Worth Its Weight in Gold|36|30|45|3500|4294967373||1|1|Apprentice Kryten||||
692|The Lost Fragments|41|30|3|3300|||||Theldurin the Lost|||687|
693|Wand over Fist|39|30|45|3000|4294967373||1|1|Skuerto|||691|
694|Trelane's Defenses|39|30|45|3000|4294967373||1|1|Skuerto|||693|
695|An Apprentice's Enchantment|39|30|45|300|4294967373||1||Apprentice Kryten|||694|
696|Attack on the Tower|39|30|45|3000|4294967373||1|1|Skuerto|||695|
697|Malin's Request|39|30|45|3750|4294967373||1||Skuerto|||696|
698|Lack of Surplus|40|35|8|3150|8589934770||2|1|Dar||||
699|Lack of Surplus|42|35|8|3450|8589934770||2|1|Tok'Kar|||698|
700|A King's Tribute|31|25|1537|2500|4294967373||1|1|Grand Mason Marblesten|||689|
701|Guile of the Raptor|37|29|45|2850|8589934770||2|1|Tor'gan|||675|
702|Guile of the Raptor|37|29|45|285|8589934770||2||Tor'gan|||701|
703|Barbecued Buzzard Wings|40|33|3|2350||||1|Rigglefuzz||||
704|Agmond's Fate|38|30|1517|2850|4294967373||1|1|Prospector Ironband|||739|
705|Pearl Diving|37|30|3|3550||||1|Rigglefuzz||||
706|Fiery Blaze Enchantments|45|40|3|3900|4294967373||1|1|Sigrun Ironhew||||
707|Ironband Wants You!|37|30|1537|710|4294967373||1|1|Prospector Stormpike||EXC||
709|Solution to Doom|40|30|1517|3150||||1|Theldurin the Lost||||
710|Study of the Elements: Rock|37|35|3|2850||||1|Lotwil Veriatus||||
711|Study of the Elements: Rock|39|35|3|3000||||1|Lotwil Veriatus|||710|
712|Study of the Elements: Rock|42|35|3|3450||||1|Lotwil Veriatus|||711|
713|Coolant Heads Prevail|37|35|3|2850||||1|Lotwil Veriatus||||
714|Gyro... What?|37|35|3|2850||||1|Lotwil Veriatus|||713|
715|Liquid Stone|37|35|3|2100||||1|Lucien Tosselwrench|||714|
716|Stone Is Better than Cloth|42|35|3|2550||||1|Lucien Tosselwrench|||712|
717|Tremors of the Earth|50|40|3|5900|4294967373||||Garek|||732|
718|Mirages|38|35|3|2150|4294967373||1|1|Sigrun Ironhew||||
719|A Dwarf and His Tools|35|35|3|2750|4294967373||1|1|Prospector Ryedol||||
720|A Sign of Hope|35|35|3|1350|4294967373|||1|||||
721|A Sign of Hope|35|35|1517|2750|4294967373||1|1|Prospector Ryedol|||720|
722|Amulet of Secrets|40|35|1517|3150|4294967373||1|1|Hammertoe Grez|||721|
723|Prospect of Faith|40|35|3|2350|4294967373||1||Hammertoe Grez|||722|
724|Prospect of Faith|40|35|3|3150|4294967373||1||Prospector Ryedol|||723|
725|Passing Word of a Threat|40|35|3|1550|4294967373||1||Historian Karnik|||724|
726|Passing Word of a Threat|40|35|3|2350|4294967373||1|1|Advisor Belgrum|||725|
727|To Ironforge for Yagyin's Digest|40|30|3|780|4294967373||||Theldurin the Lost|||709|
728|To the Undercity for Yagyin's Digest|40|30|3|780|8589934770||||Theldurin the Lost|||709|
729|The Absent Minded Prospector|20|15|148|1150|4294967373||1|1|Archaeologist Hollee||||
730|Trouble In Darkshore?|14|14|1657|490|4294967373||1|1|Chief Archaeologist Greywhisker||||
731|The Absent Minded Prospector|20|15|148|1950|4294967373||1||Prospector Remtravel|||729|
732|Tremors of the Earth|43|40|3|3600|4294967373|||1|Garek|||718|
733|Scrounging|40|35|3|3150|4294967373||1|1|Sigrun Ironhew|||718|
734|This Is Going to Be Hard|42|35|3|||||1|Lotwil Veriatus||||712,714
735|The Star, the Hand and the Heart|44|30|3|5600|4294967373||1||Gerrig Bonegrip|||727|
736|The Star, the Hand and the Heart|44|30|1497|5600|8589934770||2||Keeper Bel'dugur|||728|
737|Forbidden Knowledge|40|30|3|2350|||||Gerrig Bonegrip|Keeper Bel'dugur||735,736|
738|Find Agmond|38|30|3|1450|4294967373||1|1|Prospector Ironband||||
739|Murdaloc|42|30|3|3450|4294967373|||1||||738|
741|The Absent Minded Prospector|20|15|148|1150|4294967373||1||Archaeologist Hollee|||731|
742|The Ashenvale Hunt|20|20|1638|155|8589934770||2|1|Bluff Runner Windstrider||||
743|Dangers of the Windfury|8|5|215|700|8589934770||2|1|Ruul Eagletalon||||
744|Preparation for Ceremony|11|7|1638|880|8589934770||2|1|Eyahn Eagletalon||||
745|Sharing the Land|8|1|215|700|8589934770||2|1|Baine Bloodhoof||||
746|Dwarven Digging|8|6|215|700|8589934770||2|1|Baine Bloodhoof||||
747|The Hunt Begins|2|1|220|170|8589934770||2|1|Grull Hawkwind||||
748|Poison Water|5|4|215|450|32||2|1|Mull Thunderhorn||||
749|The Ravaged Caravan|8|5|215|530|8589934770||2|1|Morin Cloudstalker||||
750|The Hunt Continues|3|1|220|250|8589934770||2|1|Grull Hawkwind|||747|
751|The Ravaged Caravan|8|5|215|530|8589934770|||||||749|
752|A Humble Task|2|1|220|85|8589934770||2|1|Chief Hawkwind||||
753|A Humble Task|3|1|220|250|8589934770||2||Greatmother Hawkwind||||
754|Winterhoof Cleansing|6|4|215|540|32||2||Mull Thunderhorn|||748|
755|Rites of the Earthmother|3|1|220|250|8589934770||2|1|Chief Hawkwind|||753|
756|Thunderhorn Totem|7|4|215|630|32||2|1|Mull Thunderhorn|||754|
757|Rite of Strength|4|1|220|445|8589934770||2|1|Seer Graytongue|||755|
758|Thunderhorn Cleansing|8|4|215|700|32||2||Mull Thunderhorn|||756|
759|Wildmane Totem|10|4|215|840|32||2|1|Mull Thunderhorn|||758|
760|Wildmane Cleansing|10|4|215|1050|32||2||Mull Thunderhorn|||759|
761|Swoop Hunting|6|4|215|680|8589934770||2|1|Harken Windtotem||||
762|An Ambassador of Evil|44|35|3|4650|4294967373||1|1|Historian Karnik|||726|
763|Rites of the Earthmother|5|1|220|335|8589934770||2||Chief Hawkwind|||757|
764|The Venture Co.|10|5|215|630|8589934770||2|1|Morin Cloudstalker|||751|
765|Supervisor Fizsprocket|12|5|215|910|8589934770||2|1|Morin Cloudstalker|||751|
766|Mazzranache|8|5|215|700|8589934770||2|1|Maur Raincaller||||
767|Rite of Vision|6|3|215|55|8589934770||2|1|Baine Bloodhoof||||
768|Gathering Leather|8|4|1638|880|8589934770||2|1|Veren Tallstrider||||
769|Kodo Hide Bag|10|4|1638|420|8589934770||2|1|Veren Tallstrider||||
770|The Demon Scarred Cloak|12|6|215|910|8589934770||||||||
771|Rite of Vision|7|3|215|630|8589934770||2|1|Zarlman Two-Moons|||767|
772|Rite of Vision|7|3|215|475|8589934770||2||Zarlman Two-Moons|||771|
773|Rite of Wisdom|10|3|215|840|8589934770||2|1|Seer Wiserunner|||772|
775|Journey into Thunder Bluff|10|3|215|420|8589934770||2|1|Ancestral Spirit|||773|
776|Rites of the Earthmother|14|3|215|1250|8589934770||2|1|Cairne Bloodhoof|||775|
777|This Is Going to Be Hard|42|35|3||||||Lucien Tosselwrench|||734|
778|This Is Going to Be Hard|45|35|3|4850|||||Lotwil Veriatus|||777|
779|Seal of the Earth|50|40|3||4294967373|||1|||||
780|The Battleboars|4|1|220|445|8589934770||2|1|Grull Hawkwind|||750|
781|Attack on Camp Narache|4|1|220|355|8589934770||||||||
782|Broken Alliances|43|40|3|3600|8589934770||2|1|Gorn||||
783|A Threat Within|1|1|9|40|4294967373||1|1|Deputy Willem||||
784|Vanquish the Betrayers|7|3|14|630|8589934770||2|1|Gar'Thok||||
786|Thwarting Kolkar Aggression|8|5|14|700|8589934770||2|1|Lar Prowltusk||||
788|Cutting Teeth|2|1|363|170|8589934770||2|1|Gornek||||
789|Sting of the Scorpid|3|1|363|250|8589934770||2|1|Gornek|||788|
790|Sarkoth|5|1|363|450|8589934770||2|1|Hana'zua||||
791|Carry Your Weight|7|4|14|630|8589934770||2|1|Furl Scornbrow||||
792|Vile Familiars|4|2|363|445|8589934770|1247|2|1|Zureetha Fargaze||||
793|Broken Alliances|50|40|3|5900|8589934770||2||Gorn|||782|
794|Burning Blade Medallion|5|1|363|670|8589934770||2|1|Zureetha Fargaze|||792,1499|
795|Seal of the Earth|55|40|3||8589934770|||1|||||
804|Sarkoth|5|1|363|110|8589934770||2||Hana'zua|||790|
805|Report to Sen'jin Village|5|1|363|225|8589934770||2|1|Zureetha Fargaze|||794|
806|Dark Storms|12|4|14|910|8589934770||2|1|Orgnil Soulscar|||823|
808|Minshina's Skull|9|4|14|780|8589934770||2|1|Master Gadrin||||
809|Ak'Zeloth|13|4|14|455|8589934770||2|1|Neeru Fireblade|||829|
812|Need for a Cure|9|7|14|980|8589934770||2|1|Rhinag||||
813|Finding the Antidote|9|7|14||8589934770||2|1|Kor'ghan||||
815|Break a Few Eggs|8|6|14|700|8589934770||2|1|Cook Torka||||
816|Lost But Not Forgotten|11|8|14|880|8589934770||2|1|Misha Tor'kren||||
817|Practical Prey|8|5|14|700|8589934770||2|1|Vel'rin Fang||||
818|A Solvent Spirit|7|5|14|630|8589934770||2|1|Master Vornal||||
819|Chen's Empty Keg|15|11|17|1050|8589934770||||||||
821|Chen's Empty Keg|15|11|17|1350|8589934770||2|1|Brewmaster Drohn|||819|
822|Chen's Empty Keg|24|11|17|970|8589934770||2|1|Brewmaster Drohn|||821|
823|Report to Orgnil|7|4|14|315|8589934770||2|1|Master Gadrin||||
824|Je'neu of the Earthen Ring|27|23|331|2200|8589934770||2||Mastok Wrilehiss|||1918|
825|From The Wreckage....|8|3|14|700|8589934770||2|1|Gar'Thok|||784|
826|Zalazane|10|4|14|840|8589934770||2|1|Master Gadrin||||
827|Skull Rock|12|4|14|910|8589934770||2|1|Margoz|||828|
828|Margoz|12|4|14|90|8589934770||2|1|Orgnil Soulscar|||806|
829|Neeru Fireblade|12|4|14|455|8589934770||2||Margoz|||827|
830|The Admiral's Orders|7|1|14|630|8589934770||||||||
831|The Admiral's Orders|7|1|14|630|8589934770||2||Gar'Thok|||830|
832|Burning Shadows|12|4|14|680|8589934770||||||||
833|A Sacred Burial|10|7|215|630|8589934770||2|1|Lorekeeper Raintotem||||
834|Winds in the Desert|9|7|14|780||||1|Rezlak||||
835|Securing the Lines|11|7|14|880||||1|Rezlak|||834|
836|Rescue OOX-09/HL!|48|43|47|5450|||||Homing Robot OOX-09/HL|||485|
837|Encroachment|10|6|14|630|8589934770||2|1|Gar'Thok||||
838|Scholomance|55|55|28|560|8589934770||2|1|High Executor Derrington|||5098|
840|Conscript of the Horde|12|10|14|455|8589934770||2||Takrin Pathseeker||||
841|Another Power Source?|46|38|440||8589934770|||1|Chief Engineer Bilgewhizzle|||379|
842|Crossroads Conscription|12|10|14|910|8589934770||2||Kargal Battlescar|||840|
843|Gann's Reclamation|23|17|17|1850|8589934770||2|1|Gann Stonespire||||
844|Plainstrider Menace|12|10|17|910|8589934770||2|1|Sergra Darkthorn||||
845|The Zhevra|13|10|17|910|8589934770||2|1|Sergra Darkthorn|||844|
846|Revenge of Gann|26|17|17|2100|8589934770||2|1|Gann Stonespire|||843|
847|Guile of the Raptor|37|29|45|2850|8589934770||2|1|Gor'mul|||702|
848|Fungal Spores|15|10|17|1050|8589934770||2|1|Apothecary Helbrim||||
849|Revenge of Gann|26|17|17|2100|8589934770||2||Gann Stonespire|||846|
850|Kolkar Leaders|16|11|17|880|8589934770||2|1|Regthar Deathgate||||
851|Verog the Dervish|18|11|17|1000|8589934770||2|1|Regthar Deathgate|||850|
852|Hezrul Bloodmark|19|11|17|1100|8589934770||2|1|Regthar Deathgate|||851|
853|Apothecary Zamah|15|10|17|800|8589934770||2||Apothecary Helbrim|||848|
854|Journey to the Crossroads|12|9|215|225|32||2|1|Kirge Sternhorn||||
855|Centaur Bracers|14|9|17|1250|8589934770||2|1|Regthar Deathgate||||
857|The Tear of the Moons|30|22|17|2450|8589934770||2|1|Feegly the Exiled||||
858|Ignition|18|13|17|1350||||1|Wizzlecrank's Shredder||||
860|Sergra Darkthorn|10|10|17|85|8589934770||2|1|Melor Stonehoof|||861|
861|The Hunter's Way|10|10|215|840|8589934770||2|1|Skorn Whitecloud||||
862|Dig Rat Stew|23|15|-304|1850|8589934770||2|1|Grub||||
863|The Escape|18|13|17|1700|||||Wizzlecrank's Shredder|||858|
864|Return to Apothecary Zinge|46|38|1497|5050|8589934770||||Chief Engineer Bilgewhizzle|||654|
865|Raptor Horns|18|13|17|1350||||1|Mebok Mizzyrix||||
866|Root Samples|16|9|-24|1150||||1|Mebok Mizzyrix||||
867|Harpy Raiders|15|12|17|1050|8589934770||2|1|Darsok Swiftdagger||||
868|Egg Hunt|22|17|17|1750|8589934770||2||Korran||||
869|Raptor Thieves|13|9|17|910|8589934770||2|1|Gazrog||||
870|The Forgotten Pools|13|10|17|680|8589934770||2|1|Tonga Runetotem||||
871|Disrupt the Attacks|12|9|17|910|8589934770||2|1|Thork||||
872|The Disruption Ends|15|9|17|1050|8589934770||2|1|Thork|||871|
873|Isha Awak|27|10|17|2750|8589934770|||1|Mahren Skyseer|||874|
874|Mahren Skyseer|27|9|17|550|8589934770||2|1|Jorn Skyseer|||913|
875|Harpy Lieutenants|16|12|17|1150|8589934770||2|1|Darsok Swiftdagger|||867|
876|Serena Bloodfeather|20|12|17|1950|8589934770||2|1|Darsok Swiftdagger|||875|
877|The Stagnant Oasis|16|10|17|1150|8589934770||2||Tonga Runetotem|||870|
878|Tribes at War|21|14|17|1650|8589934770||2|1|Mangletooth||||
879|Betrayal from Within|25|17|17|1500|8589934770||2|1|Mangletooth|||5052|
880|Altered Beings|16|10|17|1150|8589934770||2|1|Tonga Runetotem|||877|
881|Echeyakee|16|10|17|1450|8589934770||2||Sergra Darkthorn|||903|
882|Ishamuhale|19|10|17|1800|8589934770||2|1|Jorn Skyseer|||3261|
883|Lakota'mani|22|10|17|1300|8589934770||||||||
884|Owatanka|24|10|17|1450|8589934770||||||||
885|Washte Pawne|25|10|17|1500|8589934770||||||||
886|The Barrens Oases|10|10|17|85|8589934770||2|1|Arch Druid Hamuul Runetotem||||
887|Southsea Freebooters|14|9|17|740||||1|Gazlowe||||
888|Stolen Booty|16|9|17|1150||||1|Gazlowe|||892|
889|Spirit of the Wind|20|14|17||8589934770||2|1|Mangletooth|||5052|
890|The Missing Shipment|14|9|17|100|||||Gazlowe|||887|
891|The Guns of Northwatch|20|13|17|1550|8589934770|||1|Captain Thalo'thas Brightsun||||
892|The Missing Shipment|14|9|17|100|||||Wharfmaster Dizzywig|||890|
893|Weapons of Choice|24|17|17|1950|8589934770||2|1|Tatternack Steelforge||||
894|Samophlange|14|10|17|740|||||Sputtervalve||||
895|WANTED: Baron Longshore|16|11|17|1150||||1|||||
896|Miner's Fortune|18|13|17|1700||||1|Wharfmaster Dizzywig||||
897|The Harvester|24|10|17|2400|8589934770||||||||
898|Free From the Hold|20|13|17|1950|8589934770||||Gilthares Firebough||||
899|Consumed by Hatred|20|14|17|1950|8589934770||2|1|Mankrik||||
900|Samophlange|14|10|17|490||||1||||894|
901|Samophlange|14|10|17|740||||||||900|
902|Samophlange|16|10|17|1150||||||||901|
903|Prowlers of the Barrens|15|10|17|1050|8589934770||2|1|Sergra Darkthorn|||845|
905|The Angry Scytheclaws|17|10|17|1250|8589934770||2|1|Sergra Darkthorn|||881|
906|Betrayal from Within|25|17|17|3050|8589934770||2||Mangletooth|||879|
907|Enraged Thunder Lizards|18|10|17|1700|8589934770||2|1|Jorn Skyseer|||882|
913|Cry of the Thunderhawk|20|10|17|1950|8589934770||2|1|Jorn Skyseer|||907|
914|Leaders of the Fang|22|11|718|2200|8589934770||2|1|Nara Wildmane|||1490|
916|Webwood Venom|4|3|188|355|4294967373||1|1|Gilshalan Windwalker||||
917|Webwood Egg|5|1|188|560|4294967373||1|1|Gilshalan Windwalker|||916|
918|Timberling Seeds|7|4|141|630|4294967373||1|1|Denalan||||
919|Timberling Sprouts|7|4|141|790|4294967373||1|1|Denalan||||
920|Tenaron's Summons|5|1|188|45|4294967373||1|1|Gilshalan Windwalker|||917|
921|Crown of the Earth|5|1|188|335|4294967373||1||Tenaron Stormgrip|||920|
922|Rellian Greenspyre|7|4|141|315|4294967373||1||Denalan|||918|
923|Tumors|9|4|141|980|4294967373||1|1|Rellian Greenspyre|||922|
924|The Demon Seed|14|9|14|1250|8589934770||2||Ak'Zeloth|||809|
926|Flawed Power Stone|14|1|14||8589934770|||1|||||
927|The Moss-twined Heart|12|5|141|455|4294967373||||||||
928|Crown of the Earth|5|1|188|225|4294967373||1||Tenaron Stormgrip|||921|
929|Crown of the Earth|5|1|141|335|4294967373||1||Corithras Moonrage|||928|
930|The Glowing Fruit|10|4|141|840|4294967373|||||||918|
931|The Shimmering Frond|10|4|141|840|4294967373|||||||918|
932|Twisted Hatred|8|4|141|700|4294967373||1|1|Tallonkai Swiftroot||||
933|Crown of the Earth|9|1|141|780|4294967373||1||Corithras Moonrage|||929|
935|Crown of the Earth|11|1|141|1100|4294967373||1||Corithras Moonrage|||7383|
936|Assisting Arch Druid Runetotem|50|47|1637|470|8589934770||2|1|Innkeeper Gryshka||||
937|The Enchanted Glade|11|6|141|440|4294967373||1|1|Sentinel Arynia Cloudsbreak||||
938|Mist|12|7|141|910|4294967373||1||Mist||||
939|Flute of Xavaric|54|49|361|5450|4294967373||||||||
940|Teldrassil|11|6|141|440|4294967373|||||||98398|
941|Planting the Heart|12|9|141|910|4294967373||1||Denalan|||927|
942|The Absent Minded Prospector|20|15|148|1550|4294967373||1||Chief Archaeologist Greywhisker|||741|
943|The Absent Minded Prospector|24|15|148|2400|4294967373||1|1|Archaeologist Flagongut|||942|
944|The Master's Glaive|17|12|148|630|4294967373||1||Onu|||948|
945|Therylune's Escape|18|10|148|1350|4294967373||1||Therylune||||
947|Cave Mushrooms|17|12|148|1250|4294967373||1||Barithras Moonshade||||
948|Onu|17|12|148|630|4294967373||1|1|Barithras Moonshade|||947|
949|The Twilight Camp|17|12|148|1250|4294967373|||1||||944|
950|Return to Onu|17|12|148|950|4294967373|||||||949|
951|Mathystra Relics|20|12|148|1950|4294967373||1|1|Onu|||950|
952|Grove of the Ancients|17|6|148|1250|4294967373||1||Arch Druid Fandral Staghelm|||940|
953|The Fall of Ameth'Aran|12|9|148|910|4294967373||1|1|Sentinel Tysha Moonblade||||
954|Bashal'Aran|12|7|148|680|4294967373||1|1|Thundris Windweaver||||
955|Bashal'Aran|12|7|148|910|4294967373||1|1|Asterion|||954|
956|Bashal'Aran|13|7|148|910|4294967373||1|1|Asterion|||955|
957|Bashal'Aran|13|7|148|680|4294967373||1||Asterion|||956|
958|Tools of the Highborne|12|9|148|910|4294967373||1|1|Thundris Windweaver||||
959|Trouble at the Docks|18|14|718|1350||||1|Crane Operator Bigglefuzz||||
960|Onu is Meditating|1|1|148||4294967373||1|1|Onu|||944|
961|Onu is Meditating|1|1|148||4294967373||1|1|Onu|||949|
962|Serpentbloom|18|14|718|1350|8589934770||2|1|Apothecary Zamah||||
963|For Love Eternal|16|11|148|880|4294967373||1|1|Cerellean Whiteclaw||||
964|Skeletal Fragments|57|55|28|4500|8589934770||2|1|Apothecary Dithers|||838|
965|The Tower of Althalaxx|18|13|148|680|4294967373||1|1|Sentinel Elissa Starbreeze||||
966|The Tower of Althalaxx|18|13|148|1350|4294967373||1|1|Balthule Shadowstrike|||965|
967|The Tower of Althalaxx|18|13|148|1000|4294967373||1||Balthule Shadowstrike|||966|
968|The Powers Below|18|10|148|1700|4294967373||||||||
969|Luck Be With You|60|55|618|6600||||1|Witch Doctor Mau'ari||||
970|The Tower of Althalaxx|21|13|148|1650|4294967373||1|1|Delgren the Purifier|||967|
971|Knowledge in the Deeps|23|18|719|2750|4294967373||1|1|Gerrig Bonegrip||||
972|Water Sapta|20|20|-82||8589934770|64||1|Islen Waterseer|||220|
973|The Tower of Althalaxx|24|13|148|1950|4294967373||1|1|Delgren the Purifier|||970|
974|Finding the Source|55|51|490|5650|||||Krakle||||
975|Cache of Mau'ari|60|55|618|||||1|Witch Doctor Mau'ari|||969|
976|Supplies to Auberdine|24|19|331|2900|4294967373||1||Feero Ironhand|||973|
977|Are We There, Yeti?|58|52|618|4650||||1|Umi Rumplesnicker|||3783|
978|Moontouched Wildkin|55|52|702|5650|4294967373||1|1|Erelas Ambersky|||3661|
979|Find Ranshalla|57|52|702|3000|4294967373||1|1|Erelas Ambersky|||978|
980|The New Springs|55|51|490|2800||||1|Krakle|||974|
981|The Tower of Althalaxx|31|13|148|2500|4294967373||1|1|Balthule Shadowstrike|||1143|
982|Deep Ocean, Vast Sea|17|13|148|1250|4294967373||1|1|Gorbold Steelhand||||
983|Buzzbox 827|10|7|148|840|4294967373||1|1|Wizbang Cranktoggle||||
984|How Big a Threat?|14|10|148|740|4294967373||1|1|Terenthis||||
985|How Big a Threat?|14|10|148|980|4294967373||1|1|Terenthis|||984|
986|A Lost Master|20|10|148|1550|4294967373||1|1|Terenthis|||985|
990|Trek to Ashenvale|19|15|331|365|4294967373||1|1|Sentinel Selarin|||994,995|
991|Raene's Cleansing|19|18|331|1450|4294967373||1|1|Raene Wolfrunner||||
992|Gadgetzan Water Survey|46|38|440|3050|||||Senior Surveyor Fizzledowser||||
993|A Lost Master|20|10|148|780|4294967373||1||Terenthis|||986|
994|Escape Through Force|22|10|148|1750|4294967373||1||Volcor|||993|
995|Escape Through Stealth|20|10|148|780|4294967373||1||Volcor|||993|
996|Corrupted Windblossom|55|48|361|560||||1|||||
997|Denalan's Earth|5|4|141|225|4294967373||1||Syral Bladeleaf||||
998|Corrupted Windblossom|55|48|361|560||||1|||||
1000|The New Frontier|55|54|1638|560|8589934770||2|1|Bluff Runner Windstrider||||
1001|Buzzbox 411|12|7|148|1150|4294967373|||1||||983|
1002|Buzzbox 323|14|7|148|980|4294967373|||1||||1001|
1003|Buzzbox 525|16|7|148|1150|4294967373|||1||||1002|
1004|The New Frontier|55|54|1497|560|8589934770||2|1|Harbinger Balthazad||||
1007|The Ancient Statuette|20|19|331|1150|4294967373||1|1|Talen||||
1008|The Zoram Strand|19|14|331|1450|4294967373||1|1|Shindrell Swiftfire||||
1009|Ruuzel|25|20|331|2550|4294967373||1|1|Talen|||1007|
1010|Bathran's Hair|20|20|331|780|4294967373||1|1|Orendil Broadleaf||||
1011|Forsaken Diseases|29|24|331|2350|4294967373||1|1|Kayneth Stillwind||||
1012|Insane Druids|32|24|331|3200|4294967373||1|1|Kayneth Stillwind|||1011|
1013|The Book of Ur|26|16|209|2100|8589934770||2|1|Keeper Bel'dugur||||
1014|Arugal Must Die|27|18|209|3300|8589934770||2|1|Dalar Dawnweaver||||
1015|The New Frontier|55|54|1519|560|4294967373||1|1|Crier Goodman||||
1016|Elemental Bracers|24|20|331|1950|4294967373||1||Sentinel Velene Starstrike||||
1017|Mage Summoner|25|20|331|2550|4294967373||1|1|Sentinel Velene Starstrike|||1016|
1018|The New Frontier|55|54|1637|560|8589934770||2|1|Warcaller Gorlach||||
1019|The New Frontier|55|54|1537|560|4294967373||1|1|Courier Hammerfall||||
1020|Orendil's Cure|20|20|331|1950|4294967373||1||Orendil Broadleaf|||1010|
1021|Vile Satyr! Dryads in Danger!|32|26|331|2550|4294967373||1|1|Illiyana||||
1022|The Howling Vale|30|25|331|2450|4294967373||1|1|Sentinel Melyria Frostshadow||||
1023|Raene's Cleansing|21|18|331|1250|4294967373||1||Teronis' Corpse|||991|
1024|Raene's Cleansing|21|18|331|830|4294967373||1||Raene Wolfrunner|||1023|
1025|An Aggressive Defense|24|18|331|1950|4294967373||1|1|Raene Wolfrunner|||1023|
1026|Raene's Cleansing|27|18|331|2200|4294967373||1|1|Shael'dryn|||1024|
1027|Raene's Cleansing|28|18|331|2300|4294967373||1|1|Shael'dryn|||1026|
1028|Raene's Cleansing|28|18|331|1700|4294967373||1||Shael'dryn|||1027|
1029|Raene's Cleansing|28|18|331|230|4294967373||1||Shael'dryn|||1055|
1030|Raene's Cleansing|28|18|331|1700|4294967373||1||Raene Wolfrunner|||1029|
1031|The Branch of Cenarius|32|26|331|2550|4294967373||1|1|Anilia|||1021|
1032|Satyr Slaying!|32|26|331|2550|4294967373||1|1|Illiyana|||1031|
1033|Elune's Tear|22|20|331|1750|4294967373||1|1|Pelturas Whitemoon|||1020|
1034|The Ruins of Stardust|23|20|331|1850|4294967373||1|1|Pelturas Whitemoon|||1033|
1035|Fallen Sky Lake|30|20|331|3050|4294967373||1|1|Pelturas Whitemoon|||1034|
1036|Avast Ye, Scallywag|60|55|33|660||||1|"Pretty Boy" Duncan||||
1037|Velinde Starsong|30|25|331|610|4294967373||1|1|Sentinel Melyria Frostshadow|||1022|
1038|Velinde's Effects|30|25|331|610|4294967373||1||Thyn'tel Bladeweaver|||1037|
1039|The Barrens Port|30|25|331|1200|4294967373||1|1|Thyn'tel Bladeweaver|||1038|
1040|Passage to Booty Bay|30|25|331|610|4294967373|||1|Wharfmaster Dizzywig|||1039|
1041|The Caravan Road|30|25|331|1200|4294967373|||1|Caravaneer Ruzzgot|||1040|
1042|The Carevin Family|30|25|331|245|4294967373||1|1|Clerk Daltry|||1041|
1043|The Scythe of Elune|30|25|331|2450|4294967373||1|1|Jonathan Carevin|||1042|
1044|Answered Questions|30|25|331|3050|4294967373||1|1|Jonathan Carevin|||1043|
1045|Raene's Cleansing|30|18|331|2450|4294967373||||Krolg|||1030|
1046|Raene's Cleansing|30|18|331|3050|4294967373|||1|Krolg|||1045|
1047|The New Frontier|55|54|1657|560|4294967373||1|1|Herald Moonstalker||||
1048|Into The Scarlet Monastery|42|33|796|5150|8589934770||2|1|Varimathras||||
1049|Compendium of the Fallen|38|28|796|3550|8589934754||2|1|Sage Truthseeker||||
1050|Mythology of the Titans|38|28|796|3550|4294967373||1|1|Librarian Mae Paledust||||
1051|Vorrel's Revenge|33|25|796|3300|8589934770||2|1|Vorrel Sengutz||||
1052|Down the Scarlet Path|40|34|405|1550|4294967373||1||Brother Anton|||261|
1053|In the Name of the Light|40|34|796|4700|4294967373||1|1|Raleigh the Devout|||1052|
1054|Culling the Threat|25|18|331|2000|4294967373||1|1|Raene Wolfrunner||||
1055|Raene's Cleansing|28|18|331|230|4294967373|||1||||1028|
1056|Journey to Stonetalon Peak|18|18|331|680|4294967373||1|1|Faldreas Goeth'Shael||||
1057|Reclaiming the Charred Vale|27|20|406|2200|4294967373||1|1|Keeper Albagorm||||
1058|Jin'Zil's Forest Magic|26|20|406|2100|8589934770||2|1|Witch Doctor Jin'Zil||||
1059|Reclaiming the Charred Vale|27|20|406|2200|4294967373||1|1|Keeper Albagorm|||1057|
1060|Letter to Jin'Zil|20|15|17|1550|8589934770||2||Darsok Swiftdagger|||876|
1061|The Spirits of Stonetalon|17|13|406|315|8589934770||2|1|Zor Lonetree||||
1062|Goblin Invaders|19|13|406|1450|8589934770||2|1|Seereth Stonebreak||||
1063|The Elder Crone|18|13|406|680|8589934770||2|1|Seereth Stonebreak|||1062|
1064|Forsaken Aid|18|13|1638|340|8589934770||2||Magatha Grimtotem|||1063|
1065|Journey to Tarren Mill|18|13|1638|1350|8589934770||2||Apothecary Zamah|||1064|
1066|Blood of Innocents|23|13|1638|1850|8589934770||2|1|Apothecary Lydon|||1065|
1067|Return to Thunder Bluff|23|13|1638|1400|8589934770||2||Apothecary Lydon|||1066|
1068|Shredding Machines|23|13|406|1850|8589934770||2|1|Seereth Stonebreak|||1062|
1069|Deepmoss Spider Eggs|20|15|17|1950||||1|Mebok Mizzyrix||||
1070|On Guard in Stonetalon|21|17|331|830|4294967373||1|1|Sentinel Thenysil||||
1071|A Gnome's Respite|21|17|406|1650|4294967373||1|1|Gaxim Rustfizzle|||1085|
1072|An Old Colleague|21|17|406|830|4294967373||1|1|Gaxim Rustfizzle|||1071|
1073|Ineptitude + Chemicals = Fun|21|17|406|1650|4294967373||1|1|Lomac Gearstrip|||1072|
]==],
[==[
1074|Ineptitude + Chemicals = Fun|21|17|406|830|4294967373||1||Lomac Gearstrip|||1073|
1075|A Scroll from Mauren|21|17|406|830|4294967373||1|1|Gaxim Rustfizzle|||1071|
1076|Devils in Westfall|21|17|406|1650|4294967373||1|1|Collin Mauren|||1075|
1077|Special Delivery for Gaxim|21|17|406|830|4294967373||1||Collin Mauren|||1076|
1078|Retrieval for Mauren|26|17|406|2100|4294967373||1|1|Collin Mauren||||
1079|Covert Ops - Alpha|22|17|406|2200|4294967373||1||Gaxim Rustfizzle||||1077,1074
1080|Covert Ops - Beta|22|17|406|2200|4294967373||1||Gaxim Rustfizzle||||1077,1074
1081|Reception from Tyrande|28|17|406|3400|4294967373||1|1|Sentinel Thenysil|||1082|
1082|Update for Sentinel Thenysil|22|17|406|870|4294967373||1|1|Kaela Shadowspear||||1083,1084
1083|Enraged Spirits|26|20|406|2100|4294967373||1|1|Kaela Shadowspear|||1091|
1084|Wounded Ancients|28|22|406|2300|4294967373||1|1|Kaela Shadowspear|||1091|
1085|On Guard in Stonetalon|21|17|331|165|4294967373||1|1|Kaela Shadowspear|||1070|
1086|The Flying Machine Airport|23|13|1638|2300|8589934770||2||Apothecary Zamah|||1067|
1087|Cenarius' Legacy|25|20|406|1500|8589934770||2|1|Braelyn Firehand||||
1088|Ordanus|29|20|406|2350|8589934770||2|1|Braelyn Firehand|||1087|
1089|The Den|29|20|406|2950|8589934770||2|1|Braelyn Firehand|||1088|
1090|Gerenzo's Orders|22|17|406|2200|||||Piznik||||
1091|Kaela's Update|22|17|406|175|4294967373||1||Gaxim Rustfizzle||||1079,1080
1092|Gerenzo's Orders|22|17|406|1300|||||Piznik|||1090|
1093|Super Reaper 6000|21|16|406|1650||||1|Ziz Fizziks||||
1094|Further Instructions|21|16|406|830|||||Ziz Fizziks|||1093|
1095|Further Instructions|27|16|406|1100||||1|Sputtervalve|||1094|
1096|Gerenzo Wrenchwhistle|27|16|406|2200||||1|Ziz Fizziks|||1095|
1097|Elmore's Task|15|9|1519|105|4294967373||1|1|Verner Osgood||||
1098|Deathstalkers in Shadowfang|25|18|209|2000|8589934770||2|1|High Executor Hadrec||||
1100|Lonebrow's Journal|34|29|400|1350|4294967373||||||||
1101|The Crone of the Kraul|34|29|1717|3350|4294967373||1|1|Falfindel Waywarder|||1100|
1102|A Vengeful Fate|34|29|1717|4050|8589934770||2|1|Auld Stonespire||||
1103|Call of Water|23|20|-82||8589934770|64|2|1|Tiev Mordune|||63|
1104|Salt Flat Venom|30|28|400|1850||||1|Fizzle Brassbolts||||
1105|Hardened Shells|30|28|400|2450||||1|Wizzle Brassbolts||||
1106|Martek the Exiled|35|26|400|1350|||||Fizzle Brassbolts||||1104,1105
1107|Encrusted Tail Fins|35|28|400|3450||||1|Wizzle Brassbolts||||1104,1105
1108|Indurium|39|28|400|3000||||1|Martek the Exiled|||1106|
1109|Going, Going, Guano!|33|30|1717|3300|8589934770||2|1|Master Apothecary Faranell||||
1110|Rocket Car Parts|31|28|400|2500||||1|Kravel Koalbeard||||
1111|Wharfmaster Dizzywig|36|30|400|1400|||||Kravel Koalbeard||||
1112|Parts for Kravel|36|30|400|1400|||||Wharfmaster Dizzywig|||1111|
1113|Hearts of Zeal|33|30|796|3300|8589934770||2|1|Master Apothecary Faranell|||1109|
1114|Delivery to the Gnomes|36|30|400|700|||||Kravel Koalbeard|||1112|
1115|The Rumormonger|36|30|400|1400||||1|Kravel Koalbeard|||1114|
1116|Dream Dust in the Swamp|36|30|8|3500||||1|Krazek|||1115|
1117|Rumors for Kravel|36|30|400|3500|||||Krazek|||1116|
1118|Back to Booty Bay|43|35|400|890|||||Kravel Koalbeard|||1117|
1119|Zanzil's Mixture and a Fool's Stout|44|35|400|3750|||||Crank Fizzlebub||||621,1118
1120|Get the Gnomes Drunk|44|35|400|375|||||Kravel Koalbeard|||1119|
1121|Get the Goblins Drunk|44|35|400|375|||||Kravel Koalbeard|||1119|
1122|Report Back to Fizzlebub|44|35|400|1850|||||Kravel Koalbeard|||1120,1121|
1123|Rabine Saturna|55|54|1638|1400|8589934770||2|1|Arch Druid Hamuul Runetotem|||1000,1004,1018|
1124|Wasteland|55|54|493|2800|||||Rabine Saturna|||1123,6762|
1125|The Spirits of Southwind|55|54|1377|5650||||1|Layo Starstrike|||1124|
1126|Hive in the Tower|57|54|1377|6000||||1|Layo Starstrike|||1125|
1130|Melor Sends Word|30|20|1638||8589934770||2|1|Jorn Skyseer||||
1131|Steelsnap|30|20|1638|2450|8589934770||2|1|Melor Stonehoof||||
1132|Fiora Longears|30|30|11|1200|4294967373||1|1|Red Jack Flint||||
1133|Journey to Astranaar|20|18|15|390|4294967373||1|1|Fiora Longears||||
1134|Pridewings of Stonetalon|21|18|331|1650|4294967373||1|1|Shindrell Swiftfire|||1008|
1135|Highperch Venom|30|25|15|3650|4294967373||1|1|Fiora Longears||||
1136|Frostmaw|37|26|1638|4250|8589934770||2||Melor Stonehoof|||1131|
1137|News for Fizzle|38|28|400|1450||||1|Martek the Exiled|||1108|
1138|Fruit of the Sea|17|15|148|1250|4294967373||1|1|Gubber Blump||||
1139|The Lost Tablets of Will|45|35|1517|5850|4294967373||1|1|Advisor Belgrum|||762|
1140|The Tower of Althalaxx|28|13|148|2300|4294967373||1|1|Delgren the Purifier|||973|
1141|The Family and the Fishing Pole|14|10|148|980|4294967373||1||Gubber Blump||||
1142|Mortality Wanes|30|25|1717|3050|4294967373||1|1|Heralath Fallowbrook||||
1143|The Tower of Althalaxx|31|13|148|2500|4294967373||1|1|Balthule Shadowstrike|||1167|
1144|Willix the Importer|30|23|1717|3050|||||Willix the Importer||||
1145|The Swarm Grows|33|29|17|1300|8589934770||2||Korran||||
1146|The Swarm Grows|33|29|1637|1950|8589934770||2||Belgrom Rockmaul|||1145|
1147|The Swarm Grows|35|29|400|2750|8589934770||2|1|Moktar Krin|||1146|
1148|Parts of the Swarm|35|28|400|2750|8589934770||||||||
1149|Test of Faith|26|25|400|1050|8589934770||2||Dorn Plainstalker||||
1150|Test of Endurance|30|25|400|2450|8589934770||2|1|Dorn Plainstalker|||1149|
1151|Test of Strength|30|25|400|3050|8589934770||2|1|Dorn Plainstalker|||1150|
1152|Test of Lore|30|25|400|1200|8589934770||2|1|Dorn Plainstalker|||1151|
1153|A New Ore Sample|29|25|17|2350|8589934770||2|1|Tatternack Steelforge|||893|
1154|Test of Lore|30|25|400|1850|8589934770||2|1|Braug Dimspirit|||1152|
1159|Test of Lore|30|25|400|1200|8589934770||2|1|Braug Dimspirit|||6627|
1160|Test of Lore|36|25|796|2100|8589934770||2|1|Parqual Fintallas|||1159|
1164|To Steal From Thieves|36|27|1497|2800|8589934770||2|1|Genavie Callow||||
1166|Overlord Mok'Morokk's Concern|43|38|15|4450|8589934770||2|1|Overlord Mok'Morokk||||
1167|The Tower of Althalaxx|28|13|148|570|4294967373||1|1|Delgren the Purifier|||1140|
1168|Army of the Black Dragon|43|38|15|3600|8589934770||2|1|Tharg||||
1169|Identifying the Brood|43|38|15|5350|8589934770||2|1|Draz'Zilb||||
1170|The Brood of Onyxia|43|38|15|360|8589934770||2|1|Draz'Zilb|||1169|
1171|The Brood of Onyxia|43|38|15|360|8589934770||2|1|Overlord Mok'Morokk|||1170|
1172|The Brood of Onyxia|45|38|15|4850|8589934770||2|1|Draz'Zilb|||1171|
1173|Challenge Overlord Mok'Morokk|45|38|15|4850|8589934770||2||Overlord Mok'Morokk|||1172|
1175|A Bump in the Road|33|28|400|2650||||1|Trackmaster Zherin||||
1176|Load Lightening|30|29|400|1850||||1|Pozzik||||
1177|Hungry!|36|32|15|2800||||1|Mudcrush Durtfeet||||
1178|Goblin Sponsorship|37|29|400|710||||1|Pozzik|||1176|
1179|The Brassbolts Brothers|30|28|400|2450|4294967373||1||Pilot Longbeard||||
1180|Goblin Sponsorship|37|29|400|710||||1|Gazlowe|||1178|
1181|Goblin Sponsorship|37|29|400|285||||1|Wharfmaster Lozgil|||1180|
1182|Goblin Sponsorship|37|29|400|2850||||1|Baron Revilgaz|||1181|
1183|Goblin Sponsorship|37|29|400|710|||||Baron Revilgaz|||1182|
1184|Parts of the Swarm|35|28|400|1350|8589934770||2|1|Korran|||1148|
1185|Under the Chitin Was...|57|54|493|3000||||1|Umber|||6845|
1186|The Eighteenth Pilot|37|29|400|285||||1|Pozzik|||1183|
1187|Razzeric's Tweaking|41|29|400|3300||||1|Razzeric|||1186|
1188|Safety First|41|29|400|820|||||Razzeric|||1187|
1189|Safety First|41|29|400|820|||||Shreev|||1188|
1190|Keeping Pace|41|29|400|1650||||1|Pozzik|||1137|
1191|Zamek's Distraction|41|29|400|||||1|Zamek||||
1192|Indurium Ore|42|29|400|||||1|Pozzik|||1194|
1193|A Broken Trap|60|56|2557|||||1|||||
1194|Rizzle's Schematics|41|29|400|1650||||||||1190|
1195|The Sacred Flame|25|20|1638|2550|8589934770||2|1|Zangen Stonehoof||||
1196|The Sacred Flame|29|20|1638|590|8589934770||2||Zangen Stonehoof|||1195|
1197|The Sacred Flame|29|20|1638|2350|8589934770||2||Rau Cliffrunner|||1196|
1198|In Search of Thaelrid|24|18|719|2400||||1|Dawnwatcher Shaedlass||||
1199|Twilight Falls|25|20|719|2550|4294967373|||1|Argent Guard Manados||||
1200|Blackfathom Villainy|27|18|719|1650|4294967373|||1|Argent Guard Thaelrid||||
1201|Theramore Spies|35|30|15|2750|8589934770||2|1|Nazeer Bloodpike||||
1202|The Theramore Docks|35|30|15|2750|8589934770||2|1|Nazeer Bloodpike|||1201|
1203|Jarl Needs a Blade|35|30|15|3450||||1|"Swamp Eye" Jarl|||1206|
1204|Mudrock Soup and Bugs|38|33|15|2850|4294967373||1|1|Morgan Stern||||
1205|Deadmire|45|35|15|3900|8589934770||2|1|Melor Stonehoof||||
1206|Jarl Needs Eyes|35|30|15|2750||||1|"Swamp Eye" Jarl|||1218|
1218|Soothing Spices|35|30|15|1350|||||"Swamp Eye" Jarl||||
1219|The Orc Report|35|30|15|690|4294967373||||||||
1220|Captain Vimes|35|30|15|2750|4294967373||1||Theramore Lieutenant|||1219|
1221|Blueleaf Tubers|26|20|1717|2100|||||Mebok Mizzyrix||||
1222|Stinky's Escape|37|30|15|2850|4294967373||||"Stinky" Ignatz||||
1238|The Lost Report|35|30|15|2050|8589934770||||||||
1239|The Severed Head|35|30|15|2050|8589934770|||||||1238|
1240|The Troll Witchdoctor|35|30|15|2750|8589934770||2||Nazeer Bloodpike|||1239|
1241|The Missing Diplomat|28|28|1519|230|4294967373||1||Bishop DeLavey|||1274|
1242|The Missing Diplomat|28|28|1519|230|4294967373||1||Jorgen|||1241|
1243|The Missing Diplomat|28|28|1519|230|4294967373||1||Elling Trias|||1242|
1244|The Missing Diplomat|30|28|1519|2450|4294967373||1|1|Watcher Backus|||1243|
1245|The Missing Diplomat|30|28|1519|245|4294967373||1||Watcher Backus|||1244|
1246|The Missing Diplomat|31|28|1519|250|4294967373||1|1|Elling Trias|||1245|
1247|The Missing Diplomat|31|28|1519|250|4294967373||1|1|Dashel Stonefist|||1447|
1248|The Missing Diplomat|33|28|1519|660|4294967373||1|1|Elling Trias|||1247|
1249|The Missing Diplomat|33|28|1519|1300|4294967373||1||Mikhail|||1248|
1250|The Missing Diplomat|33|28|1519|265|4294967373||1|1|Tapoke "Slim" Jahn|||1249|
1251|The Black Shield|35|30|15|690|8589934770||||||||
1252|Lieutenant Paval Reethe|40|30|15|780|4294967373|||||||1302,1282|
1253|The Black Shield|35|30|15|690|4294967373|||||||1302,1282|
1258|... and Bugs|40|33|15|3150|4294967373||1|1|Morgan Stern|||1204|
1259|Lieutenant Paval Reethe|40|30|15|315|4294967373||1|1|Captain Garran Vimes|||1252|
1260|Morgan Stern|38|33|15|710|4294967373||1|1|Angus Stern||||
1261|Marg Speaks|40|30|15|3150|8589934770|||1||||1240|
1262|Report to Zor|40|30|15|3150|8589934770||2||Nazeer Bloodpike|||1261|
1264|The Missing Diplomat|33|28|1519|1300|4294967373||1|1|Mikhail|||1250|
1265|The Missing Diplomat|35|28|1519|275|4294967373||1|1|Commander Samaul|||1264|
1266|The Missing Diplomat|36|28|1519|700|4294967373||1|1|Archmage Tervosh|||1265|
1267|The Missing Diplomat|38|28|1519|4300|4294967373||1|1|Lady Jaina Proudmoore|||1324|
1268|Suspicious Hoofprints|35|30|15|1350|8589934770|||1|||||
1269|Lieutenant Paval Reethe|37|30|15|710|8589934770||||||||
1270|Stinky's Escape|37|30|15|2850|8589934770||||"Stinky" Ignatz||||
1271|Feast at the Blue Recluse|37|30|15||4294967373||1|1|Angus Stern|||1222|
1273|Questioning Reethe|37|30|15|3550|8589934770||2||Ogron|||1269|
1274|The Missing Diplomat|28|28|1519|230|4294967373||1|1|Thomas||||
1275|Researching the Corruption|24|18|719|2400|4294967373||1|1|Gershala Nightwhisper||||
1276|The Black Shield|37|30|15|1400|8589934770||2||Krog||||1273,1323
1282|They Call Him Smiling Jim|35|30|15|275|4294967373||1|1|Guard Byron||||
1284|Suspicious Hoofprints|35|30|15|1350|4294967373|||1||||1282,1302|
1285|Daelin's Men|38|30|15|285|4294967373||1|1|Adjutant Tesoran|||1259|
1286|The Deserters|38|30|15|2850|4294967373||1|1|Captain Garran Vimes|||1285|
1287|The Deserters|38|30|15|2850|4294967373|||1|Balos Jacken|||1286|
1301|James Hyal|35|30|1519|690|4294967373||1|1|Connor Rivers||||
1302|James Hyal|35|30|11|690|4294967373||1|1|Vincent Hyal||||
1319|The Black Shield|35|30|15|275|4294967373||1||Captain Garran Vimes|||1253|
1320|The Black Shield|35|30|15|1350|4294967373||1|1|Caz Twosprocket|||1319|
1321|The Black Shield|35|30|15|275|8589934770||2||Krog|||1251|
1322|The Black Shield|37|30|15|2850|8589934770||2|1|Do'gol|||1321|
1323|The Black Shield|37|30|15|1400|8589934770||2|1|Do'gol|||1322|
1324|The Missing Diplomat|38|28|1519|2150|4294967373||1||Private Hendel|||1266|
1338|Stormpike's Order|14|9|38|980|4294967373||1||Mountaineer Stormpike||||
1339|Mountaineer Stormpike's Task|15|9|38|540|4294967373||1|1|Mountaineer Kadrell||||
1358|Sample for Helbrim|15|10|1497|1050|8589934770||2||Apothecary Zinge|||1359|
1359|Zinge's Delivery|15|10|1497|105|8589934770||2||Apothecary Renferrel|||3221|
1360|Reclaimed Treasures|43|33|1517|3600|4294967373||1|1|Krom Stoutarm||||
1361|Regthar Deathgate|32|30|405|640|8589934770||2|1|Krusk||||
1362|The Kolkar of Desolace|32|30|405|640|8589934770||2|1|Regthar Deathgate||||
1363|Mazen's Behest|41|37|1519|330|4294967373||1||Mazen Mac'Nadir||||
1364|Mazen's Behest|41|37|1519|3300|4294967373||1|1|Acolyte Dellis|||1363|
1365|Khan Dez'hepah|35|30|405|3450|8589934770||2|1|Felgur Twocuts||||
1366|Centaur Bounty|31|30|405|3750|8589934770||2|1|Felgur Twocuts|||1365|
1367|Magram Alliance|33|30|405|660|8589934770||2|1|Gurda Wildmane||||
1368|Gelkis Alliance|33|30|405|660|8589934770||2|1|Gurda Wildmane||||
1369|Broken Tears|33|30|405|2650||||1|Warug|||1367,1386|
1370|Stealing Supplies|35|30|405|1350||||1|Uthek the Wise|||1368,1384|
1371|Gizmo for Warug|35|30|405|2050||||1|Warug|||1369|
1372|Nothing But The Truth|42|37|10|345|8589934770||2|1|Deathstalker Zraedus||||
1373|Ongeku|37|30|405|2850||||1|Uthek the Wise|||1370|
1382|Strange Alliance|35|30|405|2050|4294967373||1|1|Captain Pentigast||||
1383|Nothing But The Truth|42|37|10|4300|8589934770||2|1|Apothecary Faustin|||1372|
1384|Raid on the Kolkar|32|30|405|2550|4294967373|||1|Uthek the Wise|||1382|
1385|Brutal Politics|35|30|405|2050|4294967373||1|1|Captain Pentigast||||
1386|Assault on the Kolkar|32|30|405|2550|4294967373|||1|Warug|||1385|
1387|Centaur Bounty|31|30|405|3750|4294967373||1|1|Corporal Melkins||||
1388|Nothing But The Truth|42|37|10|345|8589934770||2||Apothecary Faustin|||1383|
1389|Draenethyst Crystals|35|30|8|2750||||1|Magtoor||||
1391|Nothing But The Truth|42|37|10|2550|8589934770||2||Deathstalker Zraedus|||1388|
1392|Noboru the Cudgel|39|29|8|2250|||||||||
1393|Galen's Escape|38|30|8|2850|||||Galen Goodward||||
1394|Final Passage|36|25|400|4200|8589934770||2|1|Parqual Fintallas|||6628|
1395|Supplies for Nethergarde|45|40|10|2900|4294967373||1||Watchmaster Sorigal||||
1396|Encroaching Wildlife|37|30|8|2850|4294967373||1|1|Watcher Biggs||||
1398|Driftwood|42|30|8|3450|4294967373||1|1|Watcher Biggs|||1421|
1418|Neeka Bloodscar|35|30|8|1350|8589934770||2|1|Helgrum the Swift||||
1419|Coyote Thieves|40|30|3|3150|8589934770||2|1|Neeka Bloodscar||||
1420|Report to Helgrum|40|30|3|2350|8589934770||2||Neeka Bloodscar||||
1421|The Lost Caravan|35|30|8|2750|4294967373||1|1|Watcher Biggs|||1396|
1422|Threat From the Sea|45|35|8||8589934770||2|1|Tok'Kar|||699|
1423|The Lost Supplies|40|30|8||4294967373||||||||
1424|Pool of Tears|43|38|8|4450|8589934770||2|1|Fel'zerul||||
1425|Deliver the First Shipment|42|30|8|2550|4294967373||1||Watcher Biggs|||1398|
1426|Threat From the Sea|43|35|8|4450|8589934770||2|1|Katar|||1422|
1427|Threat From the Sea|43|35|8|3600|8589934770||2|1|Katar|||1426|
1428|Continued Threat|45|35|8|3900|8589934770||2|1|Katar|||1427|
1429|The Atal'ai Exile|44|38|8|3750|8589934770||2||Fel'zerul|||1424|
1430|Fresh Meat|44|35|8|3750|8589934770||2|1|Dar||||
1431|Alliance Relations|30|30|1637|610|8589934770||2|1|Craven Drok||||
1432|Alliance Relations|30|30|1637|1200|8589934770||2|1|Keldran|||1431|
1433|Alliance Relations|33|30|1637|265|8589934770||2|1|Takata Steelblade|||1432|
1434|Befouled by Satyr|33|25|1637|2650|8589934770||2|1|Takata Steelblade|||1432|
1435|The Burning of Spirits|33|25|1637|2650|8589934770||2||Maurin Bonesplitter|||1433|
1436|Alliance Relations|33|30|1637|2650|8589934770||2|1|Takata Steelblade||||1434,1435
1437|Vahlarriel's Search|33|30|405|1950|4294967373||1|1|Vahlarriel Demonslayer||||
1438|Vahlarriel's Search|33|30|405|2650|4294967373||1|1|Vahlarriel Demonslayer|||1465|
1439|Search for Tyranis|33|30|405|2650|4294967373|||1|Dalinda Malem|||1438|
1440|Return to Vahlarriel|33|30|405|3300|4294967373||||Dalinda Malem|||1439|
1442|Seeking the Kor Gem|22|20|-141|870|5|2|1|1|Thundris Windweaver||||
1444|Return to Fel'Zerul|44|38|47|3750|8589934770|||1|Atal'ai Exile|||1429|
1445|The Temple of Atal'Hakkar|50|38|1417|5900|8589934770||2|1|Fel'zerul|||1444|
1446|Jammal'an the Prophet|53|38|1417|6550||||1|Atal'ai Exile||||
1447|The Missing Diplomat|31|28|1519|1250|4294967373||1||Dashel Stonefist|||1246|
1448|In Search of The Temple|43|38|1519|3600|4294967373||1|1|Brohann Caskbelly||||
1449|To The Hinterlands|43|38|1519|1800|4294967373||1|1|Brohann Caskbelly|||1448|
1450|Gryphon Master Talonaxe|43|38|47|890|4294967373||1|1|Falstad Wildhammer|||1449|
1451|Rhapsody Shindigger|43|38|47|1800|4294967373||1|1|Gryphon Master Talonaxe|||1450|
1452|Rhapsody's Kalimdor Kocktail|43|38|47|3600|4294967373|||1|Rhapsody Shindigger|||1451|
1453|Reclaimers' Business in Desolace|33|30|1537|1300|4294967373||1|1|Roetten Stonehammer||||
1454|The Karnitol Shipwreck|39|30|405|3000|4294967373||1|1|Kreldig Ungor|||1453|
1455|The Karnitol Shipwreck|39|30|405|1500|4294967373|||1||||1454|
1456|The Karnitol Shipwreck|39|30|405|3000|4294967373||1||Kreldig Ungor|||1455|
1457|The Karnitol Shipwreck|39|30|405|2250|4294967373||1||Kreldig Ungor|||1456|
1458|Reagents for Reclaimers Inc.|33|30|405|2650|4294967373||1|1|Kreldig Ungor|||1453|
1459|Reagents for Reclaimers Inc.|35|30|405|2750|4294967373||1|1|Kreldig Ungor|||1458|
1462|Earth Sapta|4|4|-82||8589934770|64|2|1|Seer Ravenfeather|||1517,1520|
1463|Earth Sapta|4|4|-82||8589934770|64|2|1|Canaga Earthcaller|||1517,1520|
1464|Fire Sapta|13|10|-82||8589934770|64|2|1|Telf Joolam|||1525|
1465|Vahlarriel's Search|33|30|405|1950|4294967373|||||||1437|
1466|Reagents for Reclaimers Inc.|40|30|405|3150|4294967373||1|1|Kreldig Ungor|||1459|
1467|Reagents for Reclaimers Inc.|40|30|405|3150|4294967373||1||Kreldig Ungor|||1466|
1469|Rhapsody's Tale|43|38|47|2700|4294967373||||Rhapsody Shindigger|||1452|
1470|Piercing the Veil|3|1|-61|190|8589934770|256|2|1|Venya Marthand||||
1471|The Binding|10|10|-61|630|16|256|2||Carendin Halgar|||1473|
1472|Devourer of Souls|20|20|-61|155|8589934770|256|2|1|Carendin Halgar||||
1473|Creature of the Void|10|10|-61|630|16|256|2|1|Carendin Halgar||||
1474|The Binding|20|20|-61|1550|8589934770|256|2||Carendin Halgar|||1476|
1475|Into The Temple of Atal'Hakkar|50|41|1417|7100|4294967373||1|1|Brohann Caskbelly|||1469|
1476|Hearts of the Pure|20|20|-61|1550|8589934770|256|2||Godrick Farsan|||1472|
1477|Vital Supplies|45|40|1519|970|4294967373||1|1|High Sorcerer Andromath||||
1478|Halgar's Summons|10|10|-61|210|8589934770|256|2|1|Ageron Kargal||||
1480|The Corrupter|33|25|405|1300|8589934770||||||||
1481|The Corrupter|33|25|405|2650|8589934770||2|1|Maurin Bonesplitter|||1480|
1482|The Corrupter|35|25|405|2750|8589934770||2|1|Maurin Bonesplitter|||1481|
1483|Ziz Fizziks|21|16|17|415||||1|Sputtervalve||||
1484|The Corrupter|35|25|405|265|8589934770||2|1|Maurin Bonesplitter|||1482|
1485|Vile Familiars|4|1|-61|355|8589934770|256|2|1|Ruzan||||
1486|Deviate Hides|17|13|718|1600||||1|Nalpak||||
1487|Deviate Eradication|21|15|718|2050||||1|Ebru||||
1488|The Corrupter|40|25|405|3900|8589934770||2|1|Takata Steelblade|||1484|
1489|Hamuul Runetotem|16|12|718|290|8589934770||2|1|Tonga Runetotem|||880|
1490|Nara Wildmane|16|12|718|115|8589934770||2|1|Arch Druid Hamuul Runetotem|||1489|
1491|Smart Drinks|18|13|718|1350||||1|Mebok Mizzyrix|||865|
1492|Wharfmaster Dizzywig|11|9|17|440|8589934770||2||Apothecary Helbrim||||
1498|Path of Defense|10|10|-81|630|8589934770|1|2|1|Uzzek||||
1499|Vile Familiars|4|1|-61|35|8589934770|256|2|1|Ruzan|||1470,1485|
1501|Creature of the Void|11|10|-61|880|2|256|2|1|Gan'rul Bloodeye||||
1502|Thun'grim Firegaze|10|10|-81|210|8589934770|1|2|1|Uzzek|||1498,1819|
1503|Forged Steel|10|10|-81|840|8589934770|1|2|1|Thun'grim Firegaze|||1502|
1504|The Binding|11|10|-61|660|2|256|2||Gan'rul Bloodeye|||1501|
1505|Veteran Uzzek|10|10|-81|85|8589934770|1|2|1|Torm Ragetotem||||
1506|Gan'rul's Summons|10|10|-61|210|8589934770|256|2|1|Ophek||||
1507|Devourer of Souls|20|20|-61|155|8589934770|256|2|1|Gan'rul Bloodeye||||
1508|Blind Cazul|20|20|-61|390|8589934770|256|2|1|Cazul|||1507|
1509|News of Dogran|20|20|-61|390|8589934770|256|2|1|Zankaja|||1508|
1510|News of Dogran|20|20|-61|780|8589934770|256|2|1|Gazrog|||1509|
1511|Ken'zigla's Draught|20|20|-61|1550|8589934770|256|2||Ken'zigla|||1510|
1512|Love's Gift|20|20|-61|390|8589934770|256|2||Grunt Dogran|||1515|
1513|The Binding|20|20|-61|1150|8589934770|256|2||Gan'rul Bloodeye|||1512|
1514|Corrupted Windblossom|55|48|361|560||||1|||||
1515|Dogran's Captivity|20|20|-61|1150|8589934770|256|2||Grunt Logmar|||1511|
1516|Call of Earth|4|4|-82|270|8589934770|64|2|1|Canaga Earthcaller||||
1517|Call of Earth|4|4|-82|270|8589934770|64|2||Canaga Earthcaller|||1516,1519,92466,94373|
1518|Call of Earth|4|4|-82|445|8589934770|64|||Minor Manifestation of Earth|||1517,1520,92467,94374|
1519|Call of Earth|4|4|-82|270|8589934770|64|2|1|Seer Ravenfeather||||
1520|Call of Earth|4|4|-82|180|8589934770|64|2||Seer Ravenfeather|||1516,1519,92466,94373|
1521|Call of Earth|4|4|-82|445|8589934770|64|||Minor Manifestation of Earth|||1517,1520,92467,94374|
1522|Call of Fire|10|10|-82|420|8589934770|64|2|1|Searn Firewarder||||
1523|Call of Fire|10|10|-82|420|8589934770|64|2|1|Xanis Flameweaver||||
1524|Call of Fire|11|10|-82|660|8589934770|64|2||Kranal Fiss||||
1525|Call of Fire|12|10|-82|910|8589934770|64|2|1|Telf Joolam|||1524|
1526|Call of Fire|13|10|-82|1150|8589934770|64|2||Telf Joolam|||1525|
1527|Call of Fire|13|10|-82|1150|8589934770|64||||||1526|
1528|Call of Water|20|20|-82|780|8589934770|64|2|1|Searn Firewarder||||
1529|Call of Water|20|20|-82|780|8589934770|64|2|1|Xanis Flameweaver||||
1530|Call of Water|22|20|-82|435|8589934770|64||1|Islen Waterseer||||
1531|Call of Air|30|30|-82|2450|8589934770|64|2|1|Searn Firewarder||||
1532|Call of Air|30|30|-82|2450|8589934770|64|2|1|Xanis Flameweaver||||
1534|Call of Water|23|20|-82|1400|8589934770|64|2||Brine|||1536|
1535|Call of Water|22|20|-82|870|8589934770|64|2||Brine|||1530|
1536|Call of Water|22|20|-82|1300|8589934770|64|2||Brine|||1535|
1559|Flash Bomb Recipe|37|30|-201|||||1|Rigglefuzz|||705|
1560|Tooga's Quest|50|40|440|5900|||||Tooga||||
1578|Supplying the Front|12|1|-121|910|4294967373||1|1|Tormus Deepforge||||
1579|Gaffer Jacks|12|10|-101|455|4294967373||1|1|Wizbang Cranktoggle||||
1580|Electropellers|12|10|-101|910|4294967373||1|1|Wizbang Cranktoggle|||1579|
1581|Elixirs for the Bladeleafs|8|4|-181|700|4294967373||1|1|Syral Bladeleaf||||
1582|Moonglow Vest|18|8|-182|1350|4294967373||1|1|Lotherias||||
1598|The Stolen Tome|4|1|-61|355|4294967373|256|1|1|Drusilla La Salle||||
1599|Beginnings|4|1|-61|355|4294967373|256|1|1|Alamar Grimm||||
1618|Gearing Redridge|16|1|-121|1150|4294967373||1|1|Tormus Deepforge||||
1638|A Warrior's Training|10|10|-81|85|4294967373|1|1|1|Lyria Du Lac||||
1639|Bartleby the Drunk|10|10|-81|85|4294967373|1|1|1|Harry Burlguard||||
1640|Beat Bartleby|10|10|-81|210|4294967373|1|1||Bartleby|||1639,1678,1683|
1641|The Tome of Divinity|12|12|-141||1|2|1|1|Duthorian Rall||||
1642|The Tome of Divinity|12|12|-141|90|1|2|||||||
1643|The Tome of Divinity|12|12|-141|455|1|2|1|1|Duthorian Rall|||1642|
1644|The Tome of Divinity|13|12|-141|910|1|2|1|1|Stephanie Turner|||1643|
1645|The Tome of Divinity|12|12|-141||4|2|1|1|Tiza Battleforge||||
1646|The Tome of Divinity|12|12|-141|90|4|2|||||||
1647|The Tome of Divinity|12|12|-141|455|4|2|1|1|Tiza Battleforge|||1646|
1648|The Tome of Divinity|13|12|-141|910|4|2|1|1|John Turner|||1647|
1649|The Tome of Valor|20|20|-141|390|5|2|||||||
1650|The Tome of Valor|23|20|-141|1850|5|2|1|1|Duthorian Rall|||1649|
1651|The Tome of Valor|25|20|-141|1000|5|2|1||Daphne Stilwell|||1650|
1652|The Tome of Valor|25|20|-141|2550|5|2|1|1|Daphne Stilwell|||1651|
1653|The Test of Righteousness|21|20|-141|830|5|2|1|1|Duthorian Rall|||1652|
1654|The Test of Righteousness|22|20|-141|870|5|2|1||Jordan Stilwell|||1653|
1655|Bailor's Ore Shipment|22|20|-141|435|5|2|1|1|Bailor Stonehand||||
1656|A Task Unfinished|5|1|220|110|8589934770||2||Antur Fallow||||
1661|The Tome of Nobility|40|40|-141||5|2|1|1|Duthorian Rall||||
1665|Bartleby's Mug|10|10|-81|420|4294967373|1|1||Bartleby|||1640|
1666|Marshal Haggard|10|10|-81|420|4294967373|1|1|1|Harry Burlguard|||1665|
1667|Dead-tooth Jack|10|10|-81|840|4294967373|1|1|1|Marshal Haggard|||1666|
1678|Vejrek|11|10|-81|1100|4294967373|1|1|1|Muren Stormpike||||
1679|Muren Stormpike|10|10|-81|85|4294967373|1|1|1|Granis Swiftaxe||||
1680|Tormus Deepforge|11|10|-81|90|4294967373|1|1||Muren Stormpike|||1683,1678,1639|
1681|Ironband's Compound|11|10|-81|660|4294967373|1|1|1|Tormus Deepforge|||1683,1678,1639|
1682|Grey Iron Weapons|10|10|-81|630|4294967373|1|1|1|Tormus Deepforge|||1681|
1683|Vorlus Vilehoof|10|10|-81|840|4294967373|1|1|1|Elanaria||||
1684|Elanaria|10|10|-81|85|4294967373|1|1|1|Moon Priestess Amara||||
1685|Gakin's Summons|10|10|-61|420|4294967373|256|1|1|Remen Marcot||||
1686|The Shade of Elura|10|10|-81|840|4294967373|1|1|1|Elanaria|||1683,1678,1639|
1688|Surena Caledon|10|10|-61|630|4294967373|256|1|1|Gakin the Darkbinder||||
1689|The Binding|10|10|-61|630|4294967373|256|1||Gakin the Darkbinder|||1688|
1690|Wastewander Justice|43|40|440|3600||||1|Chief Engineer Bilgewhizzle||||
1691|More Wastewander Justice|44|40|440|3750||||1|Chief Engineer Bilgewhizzle|||1690|
1692|Smith Mathiel|10|10|-81|420|4294967373|1|1||Elanaria|||1686|
1693|Weapons of Elunite|10|10|-81|630|4294967373|1|1|1|Mathiel|||1692|
1698|Yorus Barleybrew|20|20|-81|155|4294967373|1|1|1|Kelv Sternhammer||||
1699|The Rethban Gauntlet|22|20|-81|1300|4294967373|1|1||Yorus Barleybrew||||
1700|Grimand Elmore|28|20|-81|570|1|1|1||Furen Longbeard|||1782|
1701|Fire Hardened Mail|28|20|-81|2300|4294967373|1|1||Furen Longbeard|||1702|
1702|The Shieldsmith|22|20|-81|435|4294967373|1|1||Yorus Barleybrew|||1699|
1703|Mathiel|28|20|-81|1150|8|1|1||Furen Longbeard|||1782|
1704|Klockmort Spannerspan|28|20|-81|570|68|1|1||Furen Longbeard|||1782|
1705|Burning Blood|28|20|-81|2300|4294967373|1|1|1|Grimand Elmore|||1782|
1706|Grimand's Armor|30|20|-81|3050|4294967373|1|1|1|Grimand Elmore|||1705|
1707|Water Pouch Bounty|44|40|440|2800||||1|Spigot Operator Luglunket||||
1708|Iron Coral|29|20|-81|1750|4294967373|1|1|1|Klockmort Spannerspan|||1782|
1709|Klockmort's Creation|30|20|-81|3050|4294967373|1|1|1|Klockmort Spannerspan|||1708|
1710|Sunscorched Shells|30|20|-81|1850|4294967373|1|1|1|Mathiel|||1782|
1711|Mathiel's Armor|30|20|-81|3050|4294967373|1|1|1|Mathiel|||1710|
1712|Cyclonian|40|30|-81|2350||1|||Bath'rah the Windwatcher|||1791|
1713|The Summoning|40|30|-81|2350||1|||Bath'rah the Windwatcher|||1712|
1714|Essence of the Exile|37|30|-81|||1||1|||||
1715|The Slaughtered Lamb|10|10|-61|420|4294967373|256|1|1|Lago Blackwrench||||
1716|Devourer of Souls|20|20|-61|780|4294967373|256|1|1|Gakin the Darkbinder||||
1717|Gakin's Summons|20|20|-61|390|4294967373|256|1|1|Lago Blackwrench||||
1718|The Islander|30|30|-81|610||1||1|Kelv Sternhammer|Torm Ragetotem|||
1719|The Affray|30|30|-81|2450||1|||Klannoc Macleod|||1718|
1738|Heartswood|20|20|-61|1550|4294967373|256|1||Takar the Seer|||1716|
1739|The Binding|20|20|-61|1150|4294967373|256|1||Gakin the Darkbinder|||1738|
1740|The Orb of Soran'ruk|25|20|-61|2550||256||1|Doan Karhan||||
1758|Tome of the Cabal|30|30|-61|610|4294967373|256||1|Strahad Farsan||||
1778|The Tome of Divinity|13|12|-141|230|4|2|1|1|John Turner|||1648|
1779|The Tome of Divinity|13|12|-141||4|2|1||Tiza Battleforge|||1778|
1780|The Tome of Divinity|13|12|-141|230|1|2|1|1|Stephanie Turner|||1644|
1781|The Tome of Divinity|13|12|-141||1|2|1||Duthorian Rall|||1780|
1782|Furen's Armor|28|20|-81|3400|4294967373|1|1|1|Furen Longbeard|||1701|
1783|The Tome of Divinity|13|12|-141|680|4|2|1|1|Muiredon Battleforge|||1779|
1784|The Tome of Divinity|13|12|-141|680|4|2|1||Narm Faulk|||1783|
1785|The Tome of Divinity|13|12|-141|1150|4|2|1|1|Muiredon Battleforge|||1784|
1786|The Tome of Divinity|13|12|-141|680|1|2|1|1|Gazin Tenorm|||1781|
1787|The Tome of Divinity|13|12|-141|680|1|2|1||Henze Faulk|||1786|
1788|The Tome of Divinity|13|12|-141|1150|1|2|1|1|Gazin Tenorm|||1787|
1789|The Symbol of Life|12|12|-141||4|2|1|1|Tiza Battleforge|||1779|
1790|The Symbol of Life|12|12|-141||1|2|1|1|Duthorian Rall|||1781|
1791|The Windwatcher|30|30|-81|245||1||1|Klannoc Macleod|||1719|
1792|Whirlwind Weapon|40|30|-81|3900||1||1|Bath'rah the Windwatcher|||1713|
1793|The Tome of Valor|20|20|-141||5|2|1|1|Duthorian Rall||||
1794|The Tome of Valor|20|20|-141||5|2|1|1|Tiza Battleforge||||
1795|The Binding|30|30|-61|2450||256|||Strahad Farsan|||1805,1804|
1796|Components for the Enchanted Gold Bloodrobe|31|31|-61|2500||256||1|Menara Voidrender||||
1798|Seeking Strahad|30|30|-61|610|4294967373|256|1|1|Lago Blackwrench||||
1799|Fragments of the Orb of Orahil|40|35|-61|3150||256||1|Menara Voidrender||||
1801|Tome of the Cabal|30|30|-61|610|8589934770|256||1|Strahad Farsan||||
1802|Tome of the Cabal|30|30|-61|2450|4294967373|256|1|1|Krom Stoutarm|||1758|
1803|Tome of the Cabal|30|30|-61|610|8589934770|256|2|1|Jorah Annison|||1801|
1804|Tome of the Cabal|30|30|-61|2450|4294967373|256|1||Krom Stoutarm|||1802|
1805|Tome of the Cabal|30|30|-61|2450|8589934770|256|2||Jorah Annison|||1803|
1806|The Test of Righteousness|22|20|-141|2200|5|2|1||Jordan Stilwell|||1654|
1818|Speak with Dillinger|10|10|-81|85|8589934770|1|2|1|Austil de Mon||||
1819|Ulag the Cleaver|10|10|-81|840|8589934770|1|2|1|Deathguard Dillinger||||
1820|Speak with Coleman|10|10|-81|210|8589934770|1|2|1|Deathguard Dillinger|||1498,1819|
1821|Agamand Heirlooms|11|10|-81|660|8589934770|1|2|1|Coleman Farthing|||1498,1819|
1822|Heirloom Weapon|11|10|-81|880|8589934770|1|2|1|Coleman Farthing|||1821|
1823|Speak with Ruga|20|20|-81|155|8589934770|1|2|1|Torm Ragetotem||||
1824|Trial at the Field of Giants|20|20|-81|1550|8589934770|1|2|1|Ruga Ragetotem||||
1825|Speak with Thun'grim|20|20|-81|780|8589934770|1|2|1|Ruga Ragetotem|||1824|
1838|Brutal Armor|30|20|-81|3650|8589934770|1|2||Thun'grim Firegaze|||1824|
1839|Ula'elek and the Brutal Gauntlets|30|20|-81|1200|8589934770|1|2|1|Thun'grim Firegaze|||1848|
1840|Orm Stonehoof and the Brutal Helm|30|20|-81|1200|8589934770|1|2|1|Thun'grim Firegaze|||1848|
1841|Velora Nitely and the Brutal Legguards|30|20|-81|1200|8589934770|1|2|1|Thun'grim Firegaze|||1848|
1842|Satyr Hooves|30|20|-81|1200|8589934770|1|2|1|Ula'elek|||1848|
1843|Brutal Gauntlets|30|20|-81|1850|8589934770|1|2|1|Ula'elek|||1842|
1844|Chimaeric Horn|30|20|-81|1200|8589934770|1|2|1|Orm Stonehoof|||1848|
1845|Brutal Helm|30|20|-81|1850|8589934770|1|2|1|Orm Stonehoof|||1844|
1846|Dragonmaw Shinbones|30|20|-81|1200|8589934770|1|2|1|Velora Nitely|||1848|
1847|Brutal Legguards|30|20|-81|1850|8589934770|1|2|1|Velora Nitely|||1846|
1848|Brutal Hauberk|30|20|-81|3050|8589934770|1|2|1|Thun'grim Firegaze|||1838|
1858|The Shattered Hand|13|10|-162|455|130|8|2||Therzok|||1963|
1859|Therzok|10|10|-162|210|2|8|2|1|Kaplak||||
1860|Speak with Jennea|10|10|-161|420|65|128|1|1|Zaldimar Wefhellt||||
1861|Mirror Lake|10|10|-161|840|4294967361|128|1||Jennea Cannon||||
1878|Water Pouch Bounty|44|40|440|375||||1|Spigot Operator Luglunket|||1707|
1879|Speak with Bink|10|10|-161|85|65|128|1|1|Magis Sparkmantle||||
1880|Mage-tastic Gizmonitor|10|10|-161|840|65|128|1|1|Bink||||
1881|Speak with Anastasia|10|10|-161|85|144|128|2|1|Cain Firesong||||
1882|The Balnir Farmstead|10|10|-161|840|144|128|2|1|Anastasia Hartwell||||
1883|Speak with Un'thuwa|10|10|-161|85|8589934770|128|2|1|Thurston Xane||||
1884|Ju-Ju Heaps|10|10|-161|840|146|128|2|1|Un'Thuwa||||
1885|Mennet Carkad|10|10|-162|210|16|8|2|1|Marion Call||||
1886|The Deathstalkers|13|10|-162|680|16|8|2|1|Mennet Carkad||||
1898|The Deathstalkers|13|10|-162|230|16|8|2||Mennet Carkad|||1886|
1899|The Deathstalkers|13|10|-162|230|16|8|2|1|Andron Gant|||1898|
1918|The Befouled Element|27|23|331|550|8589934770||||||||
1919|Report to Jennea|15|15|-161|105|65|128|1|1|Zaldimar Wefhellt||||
1920|Investigate the Blue Recluse|16|15|-161|1150|4294967361|128|1||Jennea Cannon||||
1921|Gathering Materials|15|15|-161|800|4294967361|128|1|1|Jennea Cannon|||1920|
1938|Ur's Treatise on Shadow Magic|28|26|-161|2300|4294967361|128|1|1|High Sorcerer Andromath||||
1939|High Sorcerer Andromath|26|26|-161|1050|65|128|1|1|Bink||||
1940|Pristine Spider Silk|26|26|-161|1600|4294967361|128|1|1|High Sorcerer Andromath|||1938|
1941|Manaweave Robe|15|15|-161|1050|65|128|1|1|Wynne Larson|||1921|
1942|Astral Knot Garment|26|26|-161|2100|65|128|1|1|Wynne Larson|||1940|
1943|Speak with Deino|26|26|-161|210|144|128|2|1|Anastasia Hartwell||||
1944|Waters of Xavian|26|26|-161|2100|146|128|2||Deino||||
1945|Laughing Sisters|26|26|-161|1600|144|128|2|1|Deino|||1944|
1946|Nether-lace Garment|26|26|-161|2100|144|128|2|1|Kil'hala|||1945|
1947|Journey to the Marsh|38|30|-161|285||128||1|Bink|Ursyn Ghull|||
1948|Items of Power|40|30|-161|3150||128|||Tabetha|||1947|
1949|Hidden Secrets|38|30|-161|1450||128||1|Tabetha|||1947|
1950|Get the Scoop|30|30|-161|1850||128||1|Magus Tirth|||1949|
1951|Rituals of Power|40|30|-161|3150||128||1|Magus Tirth|||1950|
1952|Mage's Wand|40|30|-161|3150||128|||Tabetha||||1948,1951
1953|Return to the Marsh|40|35|-161|315||128||1|Bink|Ursyn Ghull|||
1954|The Infernal Orb|40|35|-161|2350||128||1|Tabetha||||
1955|The Exorcism|40|35|-161|2350||128|||Tabetha|||1954|
1956|Power in Uldaman|40|35|-161|3900||128||1|Tabetha|||1955|
1957|Mana Surges|40|35|-161|2350||128|||Tabetha|||1956|
1958|Celestial Power|40|35|-161|3150||128||1|Tabetha|||1957|
1959|Report to Anastasia|15|15|-161|105|144|128|2|1|Cain Firesong||||
1960|Investigate the Alchemist Shop|16|15|-161|1150|146|128|2||Anastasia Hartwell||||
1961|Gathering Materials|15|15|-161|800|146|128|2|1|Anastasia Hartwell|||1960|
1962|Spellfire Robes|15|15|-161|1050|144|128|2|1|Josef Gregorian|||1961|
1963|The Shattered Hand|13|10|-162|680|130|8|2|1|Therzok||||
1978|The Deathstalkers|13|10|-162|910|16|8|2||Mennet Carkad|||1899|
1998|Fenwick Thatros|16|16|-162|880|16|8|2|1|Mennet Carkad||||
1999|Tools of the Trade|20|16|-162|1550|16|8|2|1|Mennet Carkad|||1998|
2038|Bingles' Missing Supplies|15|12|38|1050|4294967373||1|1|Bingles Blastenheimer||||
2039|Find Bingles|15|12|1537|270|4294967373||1|1|Gnoarn||||
2040|Underground Assault|20|15|1581|1550|4294967373||1|1|Shoni the Shilent||||
2041|Speak with Shoni|15|15|1537|270|4294967373||1|1|Gnoarn||||
2078|Gyromast's Revenge|20|14|148|1150|4294967373||1||Gelkak Gyromast|||2098|
2098|Gyromast's Retrieval|20|14|148|1550|4294967373||1|1|Gelkak Gyromast||||
2118|Plagued Lands|14|10|148|980|4294967373||1||Tharnariun Treetender||||
2138|Cleansing of the Infected|16|10|148|1150|4294967373||1|1|Tharnariun Treetender|||2118|
2139|Tharnariun's Hope|18|10|148|1350|4294967373||1|1|Tharnariun Treetender|||2138|
2158|Rest and Relaxation|5|1|12|110|4294967373||1|1|Falkhaan Isenstrider||||
2159|Dolanaar Delivery|5|1|141|110|4294967373||1||Porthannius||||
2160|Supplies to Tannok|5|1|1|110|4294967373||1||Hands Springsprocket||||
2161|A Peon's Burden|5|1|14|110|8589934770||2||Ukor||||
2178|Easy Strider Living|12|9|-304|910|4294967373||1|1|Alanndarian Nightsong||||
2198|The Shattered Necklace|41|37|1517|3300|4294967373||||||||
2199|Lore for a Price|41|37|1517|2450|4294967373||1|1|Talvash del Kissel|||2198|
2200|Back to Uldaman|42|37|1517|2550|4294967373||1||Talvash del Kissel|||2199|
2201|Find the Gems|43|37|1517|3600|4294967373||||Remains of a Paladin|||2200|
2202|Uldaman Reagent Run|42|36|1517|3450|8589934770||2|1|Jarkal Mossmeld|||2258|
2203|Badlands Reagent Run II|44|40|3|3750|8589934770||2||Jarkal Mossmeld|||2202|
2204|Restoring the Necklace|44|37|1517|930|4294967373|||1||||2201|
2205|Seek out SI: 7|10|10|-162|210|4294967373|8|1||Keryn Sylvius||||
2206|Snatch and Grab|10|10|-162|840|4294967373|8|1|1|Master Mathias Shaw|||2205|
2218|Road to Salvation|10|10|-162|420|4294967373|8|1|1|Hogral Bakkan||||
2238|Simple Subterfugin'|10|10|-162|840|4294967373|8|1|1|Hulfdan Blackbeard||GNO|2218|
2239|Onin's Report|10|10|-162|840|4294967373|8|1||Onin MacHammar|||2238|
2240|The Hidden Chamber|40|35|1517|3900|4294967373||1|1|Baelog||||
2241|The Apple Falls|10|10|-162|420|4294967373|8|1||Jannok Breezesong||||
2242|Destiny Calls|10|10|-162|840|4294967373|8|1|1|Syurna|||2241|
2258|Badlands Reagent Run|39|36|3|3000|8589934770||2|1|Jarkal Mossmeld||||
2259|Erion Shadewhisper|16|16|-162|115|4294967373|8|1|1|Jannok Breezesong||||
2260|Erion's Behest|16|16|-162|580|4294967373|8|1|1|Erion Shadewhisper||||
2278|The Platinum Discs|47|40|1517|4200|||||||||
2279|The Platinum Discs|47|40|1517|5250|4294967373|||||||2278|
2280|The Platinum Discs|47|40|1517|5250|8589934770|||||||2278|
2281|Redridge Rendezvous|16|16|-162|115|4294967373|8|1|1|Renzik "The Shiv"||||
2282|Alther's Mill|20|16|-162|1550|4294967373|8|1||Lucius|||2281|
2283|Necklace Recovery|41|37|1517|2450|8589934770||2|1|Dran Droffers||||
2284|Necklace Recovery, Take 2|41|37|1517|2450|8589934770||2|1|Dran Droffers|||2283|
2298|Kingly Shakedown|16|16|-162|115|4294967373|8|1|1|Hulfdan Blackbeard||||
2299|To Hulfdan!|16|16|-162|115|4294967373|8|1|1|Hogral Bakkan||||
2300|SI:7|16|16|-162|115|4294967373|8|1|1|Keryn Sylvius||||
2318|Translating the Journal|42|37|1517|860|8589934770||||Remains of a Paladin|||2284|
2338|Translating the Journal|42|37|1517|345|8589934770||2||Jarkal Mossmeld|||2318|
2339|Find the Gems and Power Source|44|37|1517|3750|8589934770||2||Jarkal Mossmeld|||2338|
2340|Deliver the Gems|44|37|1517|1850|8589934770||2||Jarkal Mossmeld|||2339|
2341|Necklace Recovery, Take 3|44|40|1517|5600|8589934770||2|1|Dran Droffers|||2340|
2342|Reclaimed Treasures|43|33|1517|3600|8589934770||2|1|Patrick Garrett||||
2359|Klaven's Tower|24|20|-162|1950|4294967373|8|1||Agent Kearnen|||2360|
2360|Mathias and the Defias|20|20|-162|390|4294967373|8|1|1|Master Mathias Shaw||||
2361|Restoring the Necklace|44|37|1517|5600|4294967373||1|1|Talvash del Kissel|||2204|
2378|Find the Shattered Hand|16|16|-162|115|8589934770|8|2|1|Mennet Carkad||||
2379|Zando'zan|16|16|-162||8589934770|8|2|1|Shenthul||||
2380|To Orgrimmar!|16|16|-162|115|8589934770|8|2|1|Kaplak||||
2381|Plundering the Plunderers|18|16|-162|1350|8589934770|8|||Wrenix the Wretched|||2382|
2382|Wrenix of Ratchet|16|16|-162|115|8589934770|8|2|1|Zando'zan|||2379|
2383|Simple Parchment|1|1|-81|40|2|1|2||Gornek|||788|
2398|The Lost Dwarves|40|35|1517|315|4294967373||1|1|Prospector Stormpike||||
2399|The Sprouted Fronds|10|4|141|85|4294967373|||1||||931|
2418|Power Stones|36|30|1517|3500||||1|Rigglefuzz||||
2438|The Emerald Dreamcatcher|6|1|141|405|4294967373||1|1|Tallonkai Swiftroot||||
2439|The Platinum Discs|47|40|1537|420|4294967373||1||High Explorer Magellas|||2279|
2440|The Platinum Discs|47|40|1638|420|8589934770||2||Sage Truthseeker|||2280|
2458|Deep Cover|20|20|-162|1150|8589934770|8|2||Shenthul|||2460|
2459|Ferocitas the Dream Eater|8|1|141|880|4294967373||1|1|Tallonkai Swiftroot|||2438|
2460|The Shattered Salute|20|20|-162|155|8589934770|8|2||Shenthul||||
2478|Mission: Possible But Not Probable|24|20|-162|1950|8589934770|8||1|Taskmaster Fizzule|||2458|
2479|Hinott's Assistance|26|20|-162|1050|8589934770|8|2||Shenthul|||2478|
2480|Hinott's Assistance|20|20|-162|155|8589934770|8|2||Serge Hinott|||2479|
2498|Return to Denalan|9|4|141|80|4294967373||1|1|Rellian Greenspyre|||923|
2499|Oakenscowl|9|4|141|980|4294967373||1|1|Denalan|||2498|
2500|Badlands Reagent Run|39|36|38|3000|4294967373||1|1|Ghak Healtouch||||
2501|Badlands Reagent Run II|44|40|38|3750|4294967373||1||Ghak Healtouch||||2500,17
2518|Tears of the Moon|12|5|1657|1150|4294967373||1|1|Priestess A'moora||||
2519|The Temple of the Moon|10|5|1657|85|4294967373||1|1|Sister Aquinne||||
2520|Sathrah's Sacrifice|12|5|1657|910|4294967373||1||Priestess A'moora|||2518|
2523|Corrupted Songflower|55|48|361|560||||1|||||
2541|The Sleeping Druid|8|3|141|700|4294967373||1|1|Oben Rageclaw||||
2561|Druid of the Claw|10|3|141|1050|4294967373||1||Oben Rageclaw|||2541|
2581|Snickerfang Jowls|50|45|4|4700||||1|Bloodmage Drazial||||
2582|Rage of Ages|50|45|4|||||1|Bloodmage Drazial|||2581|
2583|A Boar's Vitality|50|45|4|4700||||1|Bloodmage Drazial||||
2584|Spirit of the Boar|50|45|4|||||1|Bloodmage Drazial|||2583|
2585|The Decisive Striker|50|45|4|4700||||1|Bloodmage Drazial||||
2586|Salt of the Scorpok|50|45|4|||||1|Bloodmage Drazial|||2585|
2601|The Basilisk's Bite|50|45|4|4700||||1|Bloodmage Lynnore||||
2602|Infallible Mind|50|45|4|||||1|Bloodmage Lynnore|||2601|
2603|Vulture's Vigor|50|45|4|4700||||1|Bloodmage Lynnore||||
2604|Spiritual Domination|50|45|4|||||1|Bloodmage Lynnore|||2603|
2605|The Thirsty Goblin|49|44|440|4550||||1|Marin Noggenfogger||||
2606|In Good Taste|49|44|440|455|||||Marin Noggenfogger|||2605|
2607|The Touch of Zanzil|20|20|-162||4294967373|8|1|1|Master Mathias Shaw|||2359|
2608|The Touch of Zanzil|20|20|-162|155|4294967373|8|1||Doc Mixilpixil|||2607|
2609|The Touch of Zanzil|20|20|-162|1150|4294967373|8|1|1|Doc Mixilpixil|||2608|
2621|The Disgraced One|50|45|4|1200|8589934770|||1|Fallen Hero of the Horde|||2784|
2622|The Missing Orders|50|45|8|1200|8589934770||2|1|Dispatch Commander Ruag|||2621|
2623|The Swamp Talker|55|45|8|5650|8589934770||2|1|Bengor|||2622|
2641|Sprinkle's Secret Ingredient|49|44|440|4550||||1|Sprinkle|||2606|
2661|Delivery for Marin|49|44|440|455|||||Sprinkle|||2641|
2662|Noggenfogger Elixir|49|44|440||||||Marin Noggenfogger|||2661|
2681|The Stones That Bind Us|57|45|4|7550||||1|Fallen Hero of the Horde|||2801|
2701|Heroes of Old|57|45|4|6000|||||Corporal Thund Splithoof|||2702|
2702|Heroes of Old|57|45|4|3000|||||Fallen Hero of the Horde|||2681|
2721|Kirith|58|45|4|6200||||1|Fallen Hero of the Horde|||2701|
2741|The Super Egg-O-Matic|60|42|440|4950|||||||||
2742|Rin'ji is Trapped!|47|42|47|4200|8589934770||2||Rin'ji||||
2743|The Cover of Darkness|60|45|4|3300||||1|Spirit of Kirith|||2721|
2744|The Demon Hunter|60|45|4|6600||||1|Fallen Hero of the Horde|||2743|
2745|Infiltrating the Castle|31|16|1519|250|4294967373||1|1|Elling Trias|||350|
2746|Items of Some Consequence|31|16|1519|630|4294967373||1|1|Tyrion|||2745|
2747|An Extraordinary Egg|60|42|440|||||1|Curgle Cranklehop|||2741|
2748|A Fine Egg|60|42|440|||||1|Curgle Cranklehop|||2741|
2749|An Ordinary Egg|60|42|440|||||1|Curgle Cranklehop|||2741|
2750|A Bad Egg|60|42|440|||||1|Curgle Cranklehop|||2741|
2751|Barbaric Battlements|32|32|-121|2550|8589934770||2|1|Orokk Omosh||||
2752|On Iron Pauldrons|32|32|-121|2550|8589934770||2|1|Orokk Omosh|||2751|
2753|Trampled Under Foot|36|32|-121|2800|8589934770||2|1|Orokk Omosh|||2752|
2754|Horns of Frenzy|36|32|-121|2800|8589934770||2|1|Orokk Omosh|||2753|
2755|Joys of Omosh|36|32|-121|280|8589934770||2||Orokk Omosh|||2754|
2756|The Old Ways|40|40|-121|3150|8589934770||2|1|Aturk the Anvil||||
2757|Booty Bay or Bust!|40|40|-121|1550|8589934770||2||Ox|||2756|
2758|The Origins of Smithing|40|40|-121|3150|4294967373||1|1|Hank the Hammer||||
2759|In Search of Galvan|40|40|-121|1550|4294967373||1||Hank the Hammer|||2758|
2760|The Mithril Order|40|40|-121|3150|||||McGavan|||2757,2759|
2761|Smelt On, Smelt Off|45|40|-121|3900||||1|Galvan the Ancient|||2760|
2762|The Great Silver Deceiver|45|40|-121|3900||||1|Galvan the Ancient|||2760|
2763|The Art of the Imbue|45|40|-121|3900||||1|Galvan the Ancient|||2760|
2764|Galvan's Finest Pupil|45|40|-121|2900||||1|Galvan the Ancient|||2761|
2765|Expert Blacksmith!|45|40|-121|3900|||||Galvan the Ancient||||2761,2762,2763
2766|Find OOX-22/FE!|45|40|357|3900|||||||||
2767|Rescue OOX-22/FE!|45|40|357|4850|||||Homing Robot OOX-22/FE|||2766|
2768|Divino-matic Rod|47|40|978|6300||||1|Chief Engineer Bilgewhizzle||||
2769|The Brassbolts Brothers|46|40|400|405|4294967373||1|1|Klockmort Spannerspan||||
2770|Gahz'rilla|50|40|978|7100||||1|Wizzle Brassbolts||||
2771|A Good Head On Your Shoulders|45|40|-121|3900||||1|Trenton Lighthammer|||2764|
2772|The World At Your Feet|45|40|-121|3900||||1|Trenton Lighthammer|||2764|
2773|The Mithril Kid|45|40|-121|3900||||1|Trenton Lighthammer|||2764|
2781|WANTED: Caliph Scorpidsting|46|39|440|5050||||1|||||
2782|Rin'ji's Secret|47|42|47|2100|8589934770|||||||2742|
2783|Petty Squabbles|57|50|4|4500|4294967373|||1|Ambassador Ardalan||||
2784|Fall From Grace|50|45|4|470|8589934770|||1|Fallen Hero of the Horde||||
2801|A Tale of Sorrow|57|45|4|600||||1|Fallen Hero of the Horde|||2623,2783|
2821|The Mark of Quality|46|40|357|4050|4294967373||1|1|Pratt McGrubben||||
2822|The Mark of Quality|46|40|357|4050|8589934770||2|1|Jangdor Swiftstrider||||
2841|Rig Wars|35|25|133|2750|8589934770||2||Nogg||||
2842|Chief Engineer Scooty|35|20|133|275|8589934770||2|1|Sovik||||
2843|Gnomer-gooooone!|35|20|133||8589934770||||Scooty|||2842|
2844|The Giant Guardian|49|44|357|3400|4294967373||1|1|Rockbiter||||
2845|Wandering Shay|49|44|357|4550|4294967373||1||Shay Leafrunner|||2844|
2846|Tiara of the Deep|46|40|978|6050||||1|Tabetha||||
2847|Wild Leather Armor|45|30|-182|1950|4294967373||1|1|Pratt McGrubben||||
2848|Wild Leather Shoulders|45|30|-182|2900|4294967373||1|1|Pratt McGrubben|||2847|
2849|Wild Leather Vest|45|30|-182|2900|4294967373||1|1|Pratt McGrubben|||2847|
2850|Wild Leather Helmet|45|30|-182|2900|4294967373||1|1|Pratt McGrubben|||2847|
2851|Wild Leather Boots|45|30|-182|2900|4294967373||1|1|Pratt McGrubben||||2848,2849,2850
2852|Wild Leather Leggings|45|30|-182|2900|4294967373||1|1|Pratt McGrubben||||2848,2849,2850
2853|Master of the Wild Leather|45|30|-182|3900|4294967373||1||Pratt McGrubben||||2851,2852
2854|Wild Leather Armor|45|30|-182|1950|8589934770||2|1|Jangdor Swiftstrider||||
2855|Wild Leather Shoulders|45|30|-182|2900|8589934770||2|1|Jangdor Swiftstrider|||2854|
2856|Wild Leather Vest|45|30|-182|2900|8589934770||2|1|Jangdor Swiftstrider|||2854|
2857|Wild Leather Helmet|45|30|-182|2900|8589934770||2|1|Jangdor Swiftstrider|||2854|
2858|Wild Leather Boots|48|30|-182|2900|8589934770||2|1|Jangdor Swiftstrider||||2855,2856,2857
2859|Wild Leather Leggings|45|30|-182|2900|8589934770||2|1|Jangdor Swiftstrider||||2855,2856,2857
2860|Master of the Wild Leather|45|30|-182|3900|8589934770||2||Jangdor Swiftstrider||||2858,2859
2861|Tabetha's Task|46|40|978|405||||1|Bink|Anastasia Hartwell|||
2862|War on the Woodpaw|42|39|357|2550|8589934770||2|1|Hadoken Swiftstrider||||
2863|Alpha Strike|43|39|357|2700|8589934770||2|1|Hadoken Swiftstrider|||2862|
2864|Tran'rek|45|40|978|390||||1|Krazek||||
2865|Scarab Shells|45|40|978|3900||||1|Tran'rek||||
2866|The Ruins of Solarsal|43|40|357|2700|4294967373||1|1|Shandris Feathermoon||||
2867|Return to Feathermoon Stronghold|43|40|357|1800|4294967373|||1||||2866|
2869|Against the Hatecrest|43|40|357|2700|4294967373||1|1|Latronicus Moonspear|||3130|
2870|Against Lord Shalzaru|45|40|357|2900|4294967373||1|1|Latronicus Moonspear|||2869|
2871|Delivering the Relic|45|40|357|3900|4294967373||1||Latronicus Moonspear|||2870|
2872|Stoley's Debt|45|40|440|390||||1|"Sea Wolf" MacKinley||||
2873|Stoley's Shipment|45|40|440|3900||||1|Stoley||||
2874|Deliver to MacKinley|45|40|440|3900|||||Stoley|||2873|
2875|WANTED: Andre Firebeard|45|40|440|3900||||1|||||
2876|Ship Schedules|45|40|440|4850|||||||||
2877|Skulk Rock Clean-up|48|40|47|4400|4294967373||1|1|Fraggar Thundermantle||||
2878|Corrupted Songflower|55|48|361|560||||1|||||
2879|The Stave of Equinex|50|42|357|4700|4294967373||1||Troyas Moonbreeze|||2943|
2880|Troll Necklace Bounty|45|40|47|3900|4294967373||1|1|Fraggar Thundermantle||||
2881|Troll Necklace Bounty|45|40|47|390|4294967373||1|1|Fraggar Thundermantle|||2880|
2882|Cuergo's Gold|45|40|440||||||||||
2902|Woodpaw Investigation|43|39|357|1800|8589934770||2|1|Hadoken Swiftstrider|||2863|
2903|The Battle Plans|43|39|357|3600|8589934770|||||||2902|
2904|A Fine Mess|30|24|133|2450|||||Kernobee||||
2922|Save Techbot's Brain!|26|20|133|2650|4294967373||1|1|Tinkmaster Overspark||||
2923|Tinkmaster Overspark|26|20|133|210|4294967373||1|1|Brother Sarno||||
2924|Essential Artificials|30|24|133|3050|4294967373||1|1|Klockmort Spannerspan||||
2925|Klockmort's Essentials|30|24|133|245|4294967373||1|1|Mathiel||||
2926|Gnogaine|27|20|133|2200|4294967373||1||Ozzie Togglevolt||||
2927|The Day After|27|20|133|220|4294967373||1|1|Gnoarn||||
2928|Gyrodrillmatic Excavationators|30|20|133|2450|4294967373||1|1|Shoni the Shilent||||
2929|The Grand Betrayal|35|25|133|2750|4294967373||1|1|High Tinker Mekkatorque||||
2930|Data Rescue|30|25|133|3650|4294967373||1|1|Master Mechanic Castpipe||||
2931|Castpipe's Task|28|25|133|230|4294967373||1|1|Gaxim Rustfizzle||||
2932|Grim Message|42|35|47|3450|8589934770||2||Nimboya||||
2933|Venom Bottles|43|40|47|3600|8589934770||||||||
2934|Undamaged Venom Sac|45|40|47|3900|8589934770||2|1|Apothecary Lydon|||2933|
2935|Consult Master Gadrin|45|40|47|2900|8589934770||2|1|Apothecary Lydon|||2934|
2936|The Spider God|45|40|978|4850|8589934770||2|1|Master Gadrin|||2935|
2937|Summoning Shadra|55|40|47|8450|8589934770||2||Master Gadrin|||2936|
2938|Venom to the Undercity|55|40|47|8450|8589934770||2||Apothecary Lydon|||2937|
2939|In Search of Knowledge|47|42|357|420|4294967373||1|1|Troyas Moonbreeze||||
2940|Feralas: A History|47|42|357|420|4294967373|||1||||2939|
2941|The Borrower|48|42|357|1100|4294967373||1||Daryn Lightwind|||2940|
2942|The Morrow Stone|50|42|357|4700|4294967373|||||||2879|
2943|Return to Troyas|48|42|357|3300|4294967373||1||Daryn Lightwind|||2944|
2944|The Super Snapper FX|48|42|357|4400|4294967373||||Curgle Cranklehop|||2941|
2945|Grime-Encrusted Ring|34|28|133|2700|||||||||
2946|Seeing What Happens|50|45|1537|4700|4294967373||1||Historian Karnik|||2963|
2947|Return of the Ring|34|28|133|2700|4294967373|||||||2945|
2948|Gnome Improvement|35|28|1537|2750|4294967373||1||Talvash del Kissel|||2947|
2949|Return of the Ring|34|28|133|2700|8589934770|||||||2945|
2950|Nogg's Ring Redo|35|28|1637|2750|8589934770||2||Nogg|||2949|
2951|The Sparklematic 5200!|30|25|133|||||1|||||
2952|The Sparklematic 5200!|30|25|133|2450||||1||||2951,4601,4602|
2953|More Sparklematic Action|30|25|133|||||1||||2952,4605,4606|
2954|The Stone Watcher|50|45|440|4700|||||Stone Watcher of Norgannon|||2946,2966|
2962|The Only Cure is More Green Glow|30|20|133|2450|4294967373||1||Ozzie Togglevolt|||2926|
2963|Portents of Uldum|50|45|1537|470|4294967373||1|1|High Explorer Magellas|||2439|
2964|A Future Task|50|45|1537|4700|4294967373||1|1|Historian Karnik|||2977|
2965|Portents of Uldum|50|45|1638|470|8589934770||2|1|Sage Truthseeker|||2440|
2966|Seeing What Happens|50|45|1638|4700|8589934770||2||Nara Wildmane|||2965|
2967|Return to Thunder Bluff|50|45|1638|470|8589934770|||||||2954|
2968|A Future Task|50|45|1638|4700|8589934770||2|1|Nara Wildmane|||2967|
2969|Freedom for All Creatures|47|38|357|3150|4294967373||1||Kindal Moonweaver||||
2970|Doling Justice|47|38|357|3150|4294967373||1|1|Jer'kai Moonweaver|||2969|
2972|Doling Justice|47|38|357|5250|4294967373||1||Jer'kai Moonweaver|||2970|
2973|A New Cloak's Sheen|45|38|357|3900|8589934770||2|1|Krueg Skullsplitter||||
2974|A Grim Discovery|45|38|357|3900|8589934770||2|1|Krueg Skullsplitter|||2973|
2975|The Ogres of Feralas|43|38|357|2700|8589934770||2|1|Rok Orhan||||
2976|A Grim Discovery|45|37|357|4850|8589934770||2||Krueg Skullsplitter|||2974|
2977|Return to Ironforge|50|45|1537|470|4294967373|||||||2954|
2978|The Gordunni Scroll|43|38|357|1800|8589934770||||||||
2979|Dark Ceremony|46|38|357|4050|8589934770||2|1|Rok Orhan|||2978|
2980|The Ogres of Feralas|44|38|357|3750|8589934770||2|1|Rok Orhan|||2975|
2981|A Threat in Feralas|43|38|1637|890|8589934770||2|1|Belgrom Rockmaul||||
2982|The High Wilderness|44|39|357|3750|4294967373||1|1|Angelas Moonbreeze||||
2983|Call of Fire|10|10|-82|420|8589934770|64|2|1|Swart||||
2984|Call of Fire|10|10|-82|420|8589934770|64|2|1|Narm Skychaser||||
2985|Call of Water|20|20|-82|780|8589934770|64|2|1|Swart||||
2986|Call of Water|20|20|-82|780|8589934770|64|2|1|Narm Skychaser||||
2987|Gordunni Cobalt|43|38|357|3600|8589934770||2||Orwin Gizzmick||||
2988|Witherbark Cages|45|40|47|3900|4294967373||1|1|Gryphon Master Talonaxe||||
2989|The Altar of Zul|48|40|47|4400|4294967373||1|1|Gryphon Master Talonaxe|||2988|
2990|Thadius Grimshade|47|40|47|2100|4294967373||1||Gryphon Master Talonaxe|||2989|
2991|Nekrum's Medallion|47|40|978|5250|4294967373||1|1|Thadius Grimshade|||2990|
2992|The Divination|47|40|47|1050|4294967373||1||Thadius Grimshade|||2991|
2993|Return to the Hinterlands|47|40|47|2100|4294967373||1|1|Thadius Grimshade|||2992|
2994|Saving Sharpbeak|51|40|47|7350|4294967373||1|1|Gryphon Master Talonaxe|||2993|
2995|Lines of Communication|47|42|1497|3150|8589934770||2|1|Oran Snakewrithe||||
2996|Seeking Strahad|30|30|-61|610|8589934770|256|2|1|Gan'rul Bloodeye||||
2997|Tome of Divinity|12|12|-141|90|4|2|1|1|Azar Stronghammer||||
2998|Tome of Divinity|12|12|-141|225|1|2|1|1|Brother Wilhelm||||
2999|Tome of Divinity|12|12|-141|90|4|2|1|1|Brandur Ironhammer||||
3000|Tome of Divinity|12|12|-141|225|4|2|1|1|Lord Grayson Shadowbreaker||||
3001|Seeking Strahad|30|30|-61|610|8589934770|256|2|1|Carendin Halgar||||
3002|The Gordunni Orb|47|38|357|2100|8589934770||2||Rok Orhan|||2979|
3022|Handle With Care|47|42|440|2100|4294967373||||Curgle Cranklehop||||
3042|Troll Temper|45|40|978|3900||||1|Trenton Lighthammer||||
3062|Dark Heart|50|45|357|5900|8589934770||2|1|Talo Thornhoof||||
3063|Vengeance on the Northspring|50|45|357|3550|8589934770||2|1|Talo Thornhoof||||
3065|Simple Tablet|1|1|-81|40|128|1|2||Gornek|||788|
3082|Etched Tablet|1|1|-261|40|128|4|2||Gornek|||788|
3083|Encrypted Tablet|1|1|-162|40|128|8|2||Gornek|||788|
3084|Rune-Inscribed Tablet|1|1|-82|40|128|64|2||Gornek|||788|
3085|Hallowed Tablet|1|1|-262|40|128|16|2||Gornek|||788|
3086|Glyphic Tablet|1|1|-161|40|128|128|2||Gornek|||788|
3087|Etched Parchment|1|1|-261|40|2|4|2||Gornek|||788|
3088|Encrypted Parchment|1|1|-162|40|2|8|2||Gornek|||788|
3089|Rune-Inscribed Parchment|1|1|-82|40|2|64|2||Gornek|||788|
3090|Tainted Parchment|1|1|-61|40|2|256|2||Gornek|||788|
3091|Simple Note|1|1|-81|40|32|1|2||Grull Hawkwind|||747|
3092|Etched Note|1|1|-261|40|32|4|2||Grull Hawkwind|||747|
3093|Rune-Inscribed Note|1|1|-82|40|32|64|2||Grull Hawkwind|||747|
3094|Verdant Note|1|1|-263|40|32|1024|2||Grull Hawkwind|||747|
3095|Simple Scroll|1|1|-81|40|16|1|2||Shadow Priest Sarvis|||364|
3096|Encrypted Scroll|1|1|-162|40|16|8|2||Shadow Priest Sarvis|||364|
3097|Hallowed Scroll|1|1|-262|40|16|16|2||Shadow Priest Sarvis|||364|
3098|Glyphic Scroll|1|1|-161|40|16|128|2||Shadow Priest Sarvis|||364|
3099|Tainted Scroll|1|1|-61|40|16|256|2||Shadow Priest Sarvis|||364|
3100|Simple Letter|1|1|-81|40|1|1|1||Marshal McBride|||7|
3101|Consecrated Letter|1|1|-141|40|1|2|1||Marshal McBride|||7|
3102|Encrypted Letter|1|1|-162|40|1|8|1||Marshal McBride|||7|
3103|Hallowed Letter|1|1|-262|40|1|16|1||Marshal McBride|||7|
3104|Glyphic Letter|1|1|-161|40|1|128|1||Marshal McBride|||7|
3105|Tainted Letter|1|1|-61|40|1|256|1||Marshal McBride|||7|
3106|Simple Rune|1|1|-81|40|4|1|1||Sten Stoutarm|||179|
3107|Consecrated Rune|1|1|-141|40|4|2|1||Sten Stoutarm|||179|
3108|Etched Rune|1|1|-261|40|4|4|1||Sten Stoutarm|||179|
3109|Encrypted Rune|1|1|-162|40|4|8|1||Sten Stoutarm|||179|
3110|Hallowed Rune|1|1|-262|40|4|16|1||Sten Stoutarm|||179|
3112|Simple Memorandum|1|1|-81|40|64|1|1||Sten Stoutarm|||179|
3113|Encrypted Memorandum|1|1|-162|40|64|8|1||Sten Stoutarm|||179|
3114|Glyphic Memorandum|1|1|-161|40|64|128|1||Sten Stoutarm|||179|
3115|Tainted Memorandum|1|1|-61|40|64|256|1||Sten Stoutarm|||179|
3116|Simple Sigil|1|1|-81|40|8|1|1||Conservator Ilthalaine|||456|
3117|Etched Sigil|1|1|-261|40|8|4|1||Conservator Ilthalaine|||456|
3118|Encrypted Sigil|1|1|-162|40|8|8|1||Conservator Ilthalaine|||456|
3119|Hallowed Sigil|1|1|-262|40|8|16|1||Conservator Ilthalaine|||456|
3120|Verdant Sigil|1|1|-263|40|8|1024|1||Conservator Ilthalaine|||456|
3121|A Strange Request|45|40|357|1950|8589934770||2||Witch Doctor Uzer'i||||
3122|Return to Witch Doctor Uzer'i|45|40|357|970|8589934770||2||Neeru Fireblade|||3121|
3123|Testing the Vessel|47|40|357|4200|8589934770||2||Witch Doctor Uzer'i|||3122|
3124|Hippogryph Muisek|47|40|357|4200|8589934770||2||Witch Doctor Uzer'i|||3123|
3125|Faerie Dragon Muisek|45|40|357|3900|8589934770||2||Witch Doctor Uzer'i|||3124|
3126|Treant Muisek|50|40|357|4700|8589934770||2||Witch Doctor Uzer'i|||3125|
3127|Mountain Giant Muisek|50|40|357|4700|8589934770||2||Witch Doctor Uzer'i|||3126|
3128|Natural Materials|50|40|357|4700|8589934770||2|1|Witch Doctor Uzer'i|||3122|
3129|Weapons of Spirit|50|40|357|4700|8589934770||2||Witch Doctor Uzer'i||||3127,3128
3130|Against the Hatecrest|43|40|357|360|4294967373||1|1|Shandris Feathermoon|||2867|
3141|Loramus|57|45|16|600||||1|Loramus Thalipedes|||2744|
3161|Gahz'ridian|48|43|440|4400|||||Marvon Rivetseeker||||
3181|The Horn of the Beast|48|40|51|5450|4294967373||||||||
3182|Proof of Deed|48|40|38|4400|4294967373||1||Mountaineer Pebblebitty|||3181|
3201|At Last!|48|40|1537|4400|4294967373||1||Curator Thorius|||3182|
3221|Speak with Renferrel|12|10|130|90|8589934770||2|1|High Executor Hadrec|||449|
3261|Jorn Skyseer|18|10|17|135|8589934770||2|1|Sergra Darkthorn|||905|
3281|Stolen Silver|18|9|17|1350|8589934770||2|1|Gazrog|||869|
3301|Mura Runetotem|15|10|17|1050|8589934770||2||Tonga Runetotem|||880|
3321|Did You Lose This?|50|40|-121|7100|||||Trenton Lighthammer||||2771,2772,2773
3341|Bring the End|42|37|722|4300|8589934770||2|1|Andrew Brownell||||
3361|A Refugee's Quandary|3|3|132|250|4294967373||1|1|Felix Whindlebolt||||
3362|Thistleshrub Valley|50|45|440|4700||||1|Tran'rek||||
3363|Corrupted Songflower|55|48|361|560||||1|||||
3364|Scalding Mornbrew Delivery|5|4|132|225|4294967373||1||Nori Pridedrift||||
3365|Bring Back the Mug|5|4|132|450|4294967373||1||Durnan Furcutter|||3364|
3367|Suntara Stones|48|40|51|4400|4294967373||1||Dorius Stonetender||||
3368|Suntara Stones|48|40|51|4400|4294967373|||||||3367|
3369|In Nightmares|25|15|17|2000|8589934770||||Falla Sagewind|||6981|
3370|In Nightmares|25|15|17|2000|4294967373||||Falla Sagewind|||6981|
3371|Dwarven Justice|55|40|1537|5650|4294967373||1|1|Curator Thorius|||3368|
3372|Release Them|52|40|51|5100|4294967373|||1|Dying Archaeologist|||3371|
3373|The Essence of Eranikus|55|48|1417|2800|||||||||
3374|The Essence of Eranikus|55|48|8|560||||||||3373|
3375|Replacement Phial|42|37|1517||4294967373||1|1|Talvash del Kissel|||2201|
3376|Break Sharptusk!|5|3|220|670|8589934770||2|1|Brave Windfeather||||
3377|Prayer to Elune|50|40|51|470|4294967373||1|1|Zamael Lunthistle||||
3378|Prayer to Elune|50|40|51|5900|4294967373||1|1|Zamael Lunthistle|||3377|
3379|Shadoweaver|50|46|-264|4700||||1|Nilith Lokrav||||
3380|The Sunken Temple|51|46|1417|3650|8589934770||2|1|Witch Doctor Uzer'i||||
3382|A Crew Under Fire|57|48|16|6000|||||Captain Vanessa Beltis||||
3385|The Undermarket|50|46|-264|4700||||1|Nilith Lokrav|||3379|
3402|The Undermarket|50|43|-264|4700||||1|Nilith Lokrav|||3385|
3421|Return Trip|55|45|16|||||1|Nyrill||||
3441|Divine Retribution|48|40|51|440||||1|Velarok Windblade||||
3442|The Flawless Flame|48|40|51|4400||||1|Velarok Windblade|||3441|
3443|Forging the Shaft|48|40|51|4400||||1|Velarok Windblade|||3442|
3444|The Stone Circle|51|46|440|4900||||1|Marvon Rivetseeker|||3380,3445|
3445|The Sunken Temple|51|46|357|3650|4294967373||1|1|Angelas Moonbreeze||||
3446|Into the Depths|51|46|1417|4900|||||Marvon Rivetseeker|||3444|
3447|Secret of the Circle|51|46|1417|6100||||1|Marvon Rivetseeker|||3444|
3448|Passing the Burden|52|45|1537|510|4294967373||1|1|Historian Karnik||||
3449|Arcane Runes|52|45|1537|2550|4294967373||1||Tymor|||3448|
3450|An Easy Pickup|52|45|1537|510|4294967373||1|1|Tymor||||
3451|Signal for Pickup|52|45|1537|510|4294967373||1|1|Xiggs Fuselighter|||3450|
3452|The Flame's Casing|50|40|51|4700||||1|Velarok Windblade|||3443|
3453|The Torch of Retribution|50|40|51|470|||||Velarok Windblade|||3452|
3454|The Torch of Retribution|50|40|51|4700||||1|Velarok Windblade|||3453|
3461|Return to Tymor|52|45|1537|7600|4294967373||||Pilot Xiggs Fuselighter|||3449|
3462|Squire Maltrake|50|40|51|470||||1|Velarok Windblade|||3454|
3463|Set Them Ablaze!|52|40|51|7600|||||Squire Maltrake|||3462|
3481|Trinkets...|50|40|51|470||||1||||3463|
3483|Signal for Pickup|52|45|1537||4294967373||1|1|Xiggs Fuselighter|||3451|
3501|Everything Counts In Large Amounts|55|45|4|5650||||1|Kum'isha the Collector||||
3502|One Draenei's Junk...|55|45|4|||||1|Kum'isha the Collector|||3501|
3503|Meeting with the Master|55|45|16||||||Sanath Lim-yo||||
3505|Betrayed|53|44|1637|3950|8589934770||2|1|Ag'tor Bloodfist||||
3508|Breaking the Ward|58|45|16|3100|||||Loramus Thalipedes|||3141|
3509|The Name of the Beast|58|45|16|6200||||1|Loramus Thalipedes|||3508|
3510|The Name of the Beast|58|45|16|6200||||1|Lord Arkkoroc|||3509|
3511|The Name of the Beast|58|45|16|3100|||||Lord Arkkoroc|||3510|
3512|In Eranikus' Own Words|55|48|8|4200||||1|Itharius|||3374|
3513|The Runed Scroll|25|15|17|2550|8589934770||||||||
3514|Horde Presence|29|15|17|2950|8589934770||2||Kadrak|||3513|
3517|Stealing Knowledge|52|45|16|5100|8589934770||2|1|Jediga||||
3518|Delivery to Magatha Grimtotem|52|45|16|2550|8589934770||2||Jediga|||3517|
3519|A Friend in Need|4|2|188|90|4294967373||1|1|Iverron|||4495|
3520|Screecher Spirits|44|40|440|3750|||||Yeh'kinya||||
3521|Iverron's Antidote|4|2|188|355|4294967373||1|1|Dirania Silvershine|||3519|
3522|Iverron's Antidote|4|2|188|445|4294967373||1||Dirania Silvershine|||3521|
3523|Scourge of the Downs|37|32|722|285|||||Belnistrasz||||
3524|Washed Ashore|13|11|148|680|4294967373||1|1|Gwennyth Bly'Leggonde||||
3525|Extinguishing the Idol|37|32|722|4250|||||Belnistrasz|||3523|
3526|Goblin Engineering|47|30|-201|420|8589934770||2||Graham Van Talen||||
3527|The Prophecy of Mosh'aru|47|40|978|5250||||1|Yeh'kinya|||3520|
3528|The God Hakkar|53|40|1417|7900|||||Yeh'kinya|||4787|
3541|Delivery to Jes'rimon|52|45|16|2550|8589934770||2||Jediga|||3517|
3542|Delivery to Andron Gant|52|45|16|2550|8589934770||2||Jediga|||3517|
3561|Delivery to Archmage Xylem|52|45|16|2550|8589934770||2||Jediga|||3517|
3562|Magatha's Payment to Jediga|52|45|16|6350|8589934770||2||Magatha Grimtotem|||3518|
3563|Jes'rimon's Payment to Jediga|52|45|16|6350|8589934770||2||Jes'rimon|||3541|
3564|Andron's Payment to Jediga|52|45|16|6350|8589934770||2||Andron Gant|||3542|
3565|Xylem's Payment to Jediga|52|45|16|3800|8589934770||||Archmage Xylem|||3561|
3566|Rise, Obsidion!|52|45|51|7600|4294967373||||Dying Archaeologist|||3372|
3567|To the Top|25|25|357|||||1|Marli Wishrunner||||
3568|Seeping Corruption|52|45|1497|2550|8589934770||2||Chemist Cuely||||
3569|Seeping Corruption|52|45|1497|510|8589934770||2||Chemist Cuely|||3568|
3570|Seeping Corruption|52|45|1497|5100|8589934770||2|1|Chemist Cuely|||3569|
3601|Kim'jael Indeed!|53|47|16|6550||||1|Kim'jael||||
3602|Azsharite|58|45|16|7750|||||Loramus Thalipedes|||3511|
3621|The Formation of Felbane|58|45|16|4650|||||Loramus Thalipedes|||3602|
3625|Enchanted Azsharite Fel Weaponry|58|45|33|620|||||Galvan the Ancient|||3621|
3626|Return to the Blasted Lands|58|45|33|1550||||1|Galvan the Ancient|||3625|
3627|Uniting the Shattered Amulet|60|45|4|8300||||1|Fallen Hero of the Horde|||3626|
3628|You Are Rakh'likh, Demon|60|45|4|9950|||||Fallen Hero of the Horde|||3627|
3629|Goblin Engineering|47|30|-201|420|4294967373||1||Springspindle Fizzlegear||||
3630|Gnome Engineering|47|30|-201|420|4294967373||1||Lilliam Sparkspindle||||
3631|Summon Felsteed|40|40|-61|315|8589934770|256|2|1|Zevrost||||
3632|Gnome Engineering|47|30|-201|420|4294967373||1||Springspindle Fizzlegear||||
3633|Goblin Engineering|47|30|-201|420|||||Tinkerwiz||||
3634|Gnome Engineering|47|30|-201|420|4294967373||||Tinkerwiz||||
3635|Gnome Engineering|47|30|-201|420|8589934770||2||Graham Van Talen||||
3636|Bring the Light|42|39|722|4300|4294967373||1||Archbishop Benedictus||||
3637|Gnome Engineering|47|30|-201|420|8589934770||||Tinkerwiz||||
3638|The Pledge of Secrecy|47|30|-201|420|||||Nixx Sprocketspring|||3526,3629,3633,4181|
3639|Show Your Work|47|30|-201|3150||||1|Nixx Sprocketspring|||3638|
3640|The Pledge of Secrecy|47|30|-201|420|4294967373||1||Tinkmaster Overspark|||3630,3632,3634|
3641|Show Your Work|47|30|-201|3150|4294967373||1|1|Tinkmaster Overspark|||3640|
3642|The Pledge of Secrecy|47|30|-201|420|8589934770||||Oglethorpe Obnoticus|||3635,3637|
3643|Show Your Work|47|30|-201|3150|8589934770|||1|Oglethorpe Obnoticus|||3642|
3644|Membership Card Renewal|47|30|-201|||||1|Nixx Sprocketspring|||3639,3641,3643|
3645|Membership Card Renewal|47|30|-201|||||1|Oglethorpe Obnoticus|||3639,3641,3643|
3646|Membership Card Renewal|47|30|-201|||||1|Vazario Linkgrease|||3639,3641,3643|
3647|Membership Card Renewal|47|30|-201||4294967373||1|1|Tinkmaster Overspark|||3639,3641,3643|
3661|Favored of Elune?|47|42|702|4200|4294967373||1|1|Erelas Ambersky||||
3681|Tome of Divinity|12|12|-141|225|1|2|1|1|Brandur Ironhammer||||
3701|The Smoldering Ruins of Thaurissan|54|50|1537|5450|4294967373||1|1|Royal Historian Archesonus|||3702|
3702|The Smoldering Ruins of Thaurissan|54|50|1537|540|4294967373||1|1|Royal Historian Archesonus||||
3721|An OOX of Your Own|50|45|33|7100||||1|Oglethorpe Obnoticus||||648,836,2767
3741|Hilary's Necklace|15|12|44|1350||||1|Shawn||||
3761|Un'Goro Soil|50|47|1638|4700|8589934770||2|1|Arch Druid Hamuul Runetotem||||
3762|Assisting Arch Druid Runetotem|50|47|1638|470|8589934770||2|1|Innkeeper Pala||||
3763|Assisting Arch Druid Staghelm|50|47|1657|470|4294967373||1|1|Innkeeper Saelienne||||
3764|Un'Goro Soil|50|47|1657|4700|4294967373||1|1|Arch Druid Fandral Staghelm||||
3765|The Corruption Abroad|24|18|1519|1450|4294967373||1|1|Argos Nightwhisper||||
3781|Morrowgrain Research|50|47|1657|470|4294967373||1||Arch Druid Fandral Staghelm|||3764|
3782|Morrowgrain Research|50|47|1638|470|8589934770||2||Arch Druid Hamuul Runetotem|||3761|
3783|Are We There, Yeti?|56|52|618|4350||||1|Umi Rumplesnicker||||
3784|Assisting Arch Druid Runetotem|50|47|1497|470|8589934770||2|1|Innkeeper Norman||||
3785|Morrowgrain Research|50|47|1657|4700|4294967373||1||Mathrengyl Bearwalker|||3781|
3786|Morrowgrain Research|50|47|1638|4700|8589934770||2||Bashana Runetotem|||3782|
3787|Jonespyre's Request|50|47|1519|1200|4294967373||1|1|Tannysa|||3781|
3788|Jonespyre's Request|50|47|1116|470|4294967373||1|1|Innkeeper Shyria|||3781|
3789|Assisting Arch Druid Staghelm|50|47|1519|470|4294967373||1|1|Innkeeper Allison||||
3790|Assisting Arch Druid Staghelm|50|47|1537|470|4294967373||1|1|Innkeeper Firebrew||||
3791|The Mystery of Morrowgrain|50|47|1116|4700|4294967373||1||Quintis Jonespyre|||3781|
3792|Morrowgrain to Feathermoon Stronghold|55|47|1116|560|4294967373||1|1|Quintis Jonespyre|||3791|
3801|Dark Iron Legacy|52|48|1584|510||||1|Franclorn Forgewright||||
3802|Dark Iron Legacy|52|48|1584|5100||||1|Franclorn Forgewright|||3801|
3803|Morrowgrain to Darnassus|55|47|1657|4200|4294967373||1|1|Mathrengyl Bearwalker|||3785|
3804|Morrowgrain to Thunder Bluff|55|47|1638|560|8589934770||2|1|Bashana Runetotem|||3786|
3821|Dreadmaul Rock|52|48|3|5100|8589934770||2|1|Thal'trak Proudtusk||||
3822|Krom'Grul|53|48|46|5250|8589934770||2|1|Sha'ni Proudtusk|||3821|
3823|Extinguish the Firegut|52|48|46|5100|4294967373||1|1|Oralius||||
3824|Gor'tesh the Brute Lord|53|48|46|5250|4294967373||1|1|Oralius|||3823|
3825|Ogre Head On A Stick = Party|53|48|46|5250|4294967373||1||Oralius|||3824|
3841|An Orphan Looking For a Home|47|38|357|1050|4294967373||1||Kindal Moonweaver|||2972|
3842|A Short Incubation|47|38|357|2100|4294967373||1|1|Quentin|||3841|
3843|The Newest Member of the Family|47|38|357|4200|4294967373||1||Quentin|||3842|
3844|It's a Secret to Everybody|52|47|490|1250||||1|||||
3845|It's a Secret to Everybody|52|47|490|5100||||||||3844|
3861|CLUCK!|1|1|-284|10|4294967373|||1|Chicken||||
3881|Expedition Salvation|53|48|490|5250||||1|Williden Marshal||||
3882|Roll the Bones|51|49|490|4900||||1|Spark Nilminer||||
3883|Alien Ecology|52|48|490|5100|||||Hol'anyee Marshal||||
3884|Williden's Journal|50|48|490|3550|||||||||
3901|Rattling the Rattlecages|3|1|154|250|8589934770||2|1|Shadow Priest Sarvis|||364|
3902|Scavenging Deathknell|3|2|154|315|8589934770||2|1|Deathguard Saltain|||376|
3903|Milly Osworth|4|2|9|35|4294967373||1|1|Deputy Willem|||18|
3904|Milly's Harvest|4|2|9|180|4294967373||1|1|Milly Osworth|||18|
3905|Grape Manifest|4|2|9|355|4294967373||1||Milly Osworth|||3904|
3906|Disharmony of Flame|52|48|25|5100|8589934770||2|1|Thunderheart||||
3907|Disharmony of Fire|56|48|1584|7300|8589934770||2|1|Thunderheart|||3906|
3908|It's a Secret to Everybody|52|47|490|5100|||||Linken|||3845|
3909|The Videre Elixir|52|47|490|5100||||1|Donova Snowden|||3908|
3912|Meet at the Grave|52|47|490|5100|||||Donova Snowden|||3909|
3913|A Grave Situation|52|47|490|2550|||||Gaeriyan|||3912|
3914|Linken's Sword|52|47|490|5100||||||||3913|
3921|Wenikee Boltbucket|14|10|17|490|8589934770||||Sputtervalve|||902|
3922|Nugget Slugs|15|10|17|1050|8589934770|||1|Wenikee Boltbucket|||3921|
3923|Rilli Greasygob|18|10|17|340|8589934770||||Wenikee Boltbucket|||3922|
3924|Samophlange Manual|19|10|17|1800|8589934770||2|1|Rilli Greasygob|||3923|
3941|A Gnome's Assistance|52|47|490|1250||||1|Linken|||3914|
3942|Linken's Memory|54|47|490|5450||||1|J.D. Collie|||3941|
3961|Linken's Adventure|54|47|490|2700|||||J.D. Collie|||4005|
3962|It's Dangerous to Go Alone|56|47|490|7300|||||Linken|||3961|
3981|Commander Gor'shak|52|48|1584|5100|8589934770||2|1|Galamav the Marksman|||3906|
3982|What Is Going On?|54|48|1584|4100|8589934770||||Commander Gor'shak|||3981|
4001|What Is Going On?|54|48|1584|540|8589934770|||1|Commander Gor'shak|||3982|
4002|The Eastern Kingdoms|54|48|1584|540|8589934770||2|1|Thrall|||4001|
4003|The Royal Rescue|59|48|1584|8050|8589934770||2|1|Thrall|||4002|
4004|The Princess Saved?|60|48|1584|9950|8589934770|||1|Princess Moira Bronzebeard|||4003|
4005|Aquementas|54|47|490|5450|||||Eridan Bluewind|||4084|
4021|Counterattack!|20|11|17|1950|8589934770||2||Regthar Deathgate|||852|
4022|A Taste of Flame|54|52|46|5450||||1|Cyrus Therepentous|||3481|
4023|A Taste of Flame|54|52|46|5450||||1|Cyrus Therepentous||||
4024|A Taste of Flame|58|52|1584|6200|||||Cyrus Therepentous|||4022,4023|
4041|The Videre Elixir|52|47|357|||||1|Gregan Brewspewer||||
4061|The Rise of the Machines|54|52|46|5450|8589934770||2|1|Hierophant Theodora Mulvadania||||
4062|The Rise of the Machines|54|52|3|1350|8589934770||2||Hierophant Theodora Mulvadania|||4061|
4063|The Rise of the Machines|58|52|1584|6200|8589934770|||1|Lotwil Veriatus|||4062|
4081|KILL ON SIGHT: Dark Iron Dwarves|52|48|1584|5100|8589934770|||1|||||
4082|KILL ON SIGHT: High Ranking Dark Iron Officials|54|50|1584|5450|8589934770|||1||||4081|
4083|The Spectral Chalice|55|40|1584|560||||1|||||
4084|Silver Heart|54|47|490|5450||||1|Eridan Bluewind|||3942|
4101|Cleansing Felwood|55|48|361|5650|4294967373|||1|Arathandris Silversky||||
4102|Cleansing Felwood|55|48|361|5650|8589934770|||1|Maybess Riverbreeze||||
4103|Salve via Hunting|55|48|361|4200|4294967373|||1|Arathandris Silversky|||5882|
4104|Salve via Mining|55|48|361|4200|4294967373|||1|Arathandris Silversky|||5883|
4105|Salve via Gathering|55|48|361|4200|4294967373|||1|Arathandris Silversky|||5884|
4106|Salve via Skinning|55|48|361|4200|4294967373|||1|Arathandris Silversky|||5885|
4107|Salve via Disenchanting|55|48|361|4200|4294967373|||1|Arathandris Silversky|||5886|
4108|Salve via Hunting|55|48|361||8589934770|||1|Maybess Riverbreeze|||5887|
4109|Salve via Mining|55|48|361||8589934770|||1|Maybess Riverbreeze|||5888|
4110|Salve via Gathering|55|48|361||8589934770|||1|Maybess Riverbreeze|||5889|
4111|Salve via Skinning|55|48|361||8589934770|||1|Maybess Riverbreeze|||5890|
4112|Salve via Disenchanting|55|48|361||8589934770|||1|Maybess Riverbreeze|||5891|
4113|Corrupted Songflower|55|48|361|560||||1|||||
]==],
[==[
4114|Corrupted Songflower|55|48|361|560||||1|||||
4115|Corrupted Windblossom|55|48|361|560||||1|||||
4116|Corrupted Songflower|55|48|361|560||||1|||||
4117|Corrupted Whipper Root|55|48|361|560||||1|||||
4118|Corrupted Songflower|55|48|361|560||||1|||||
4119|Corrupted Night Dragon|55|48|361|560||||1|||||
4120|The Strength of Corruption|52|47|357|5100|8589934770||2|1|Talo Thornhoof||||
4121|Precarious Predicament|58|52|1584|7750|8589934770||2||Grark Lorkrub|||4122|
4122|Grark Lorkrub|58|52|1584|6200|8589934770||2||Lexlort|||4082|
4123|The Heart of the Mountain|55|50|1584|5650||||1|Maxwort Uberglint||||
4124|The Missing Courier|43|40|357|360|4294967373||1|1|Latronicus Moonspear||||
4125|The Missing Courier|43|40|357|2700|4294967373||1|1|Ginro Hearthkindle|||4124|
4126|Hurley Blackbreath|55|50|1584|5650|4294967373||1|1|Ragnar Thunderbrew||||
4127|Boat Wreckage|44|40|357|375|4294967373|||||||4125|
4128|Ragnar Thunderbrew|55|50|1584|560|4294967373||1|1|Enohar Thunderbrew||||
4129|The Knife Revealed|44|40|357|375|4294967373||1||Ginro Hearthkindle|||4127|
4130|Psychometric Reading|44|40|357|375|4294967373||1|1|Quintis Jonespyre|||4129|
4131|The Woodpaw Gnolls|44|40|357|2800|4294967373||1|1|Ginro Hearthkindle|||4130|
4132|Operation: Death to Angerforge|58|52|1584|7750|8589934770||2|1|Warlord Goretooth|||4121|
4133|Vivian Lagrave|55|50|1584|560|8589934770||2|1|Apothecary Zinge||||
4134|Lost Thunderbrew Recipe|55|50|1584|5650|8589934770||2|1|Shadowmage Vivian Lagrave||||
4135|The Writhing Deep|46|40|357|3050|4294967373|||||||4131|
4136|Ribbly Screwspigot|53|48|1584|2650||||1|Yuka Screwspigot||||
4141|Muigin and Larion|52|47|490|5100|4294967373||1|1|Muigin||||
4142|A Visit to Gregan|52|47|490|3800|4294967373||1||Muigin|||4141|
4143|Haze of Evil|52|47|490|5100|4294967373|||1|Gregan Brewspewer|||4142|
4144|Bloodpetal Sprouts|53|47|490|3950|4294967373||1|1|Muigin|||4143|
4145|Larion and Muigin|52|47|490|5100|8589934770||2|1|Larion||||
4146|Zapper Fuel|52|47|490|5100|8589934770||||Liv Rizzlefix|||4147|
4147|Marvon's Workshop|52|47|490|2550|8589934770||2|1|Larion|||4145|
4148|Bloodpetal Zapper|53|47|490|3950|8589934770||2|1|Larion|||4146|
4161|Recipe of the Kaldorei|7|1|-304|630|4294967373||1|1|Zarrin||||
4181|Goblin Engineering|47|30|-201|420|4294967373||1||Lilliam Sparkspindle||||
4182|Dragonkin Menace|54|48|46|5450|4294967373||1|1|Helendis Riverhorn||||
4183|The True Masters|54|48|46|4100|4294967373||1||Helendis Riverhorn|||4182|
4184|The True Masters|54|48|46|4100|4294967373||1||Magistrate Solomon|||4183|
4185|The True Masters|54|48|46|540|4294967373||1|1|Highlord Bolvar Fordragon|||4184|
4186|The True Masters|54|48|46|5450|4294967373||1||Highlord Bolvar Fordragon|||4185|
4201|The Love Potion|54|50|1584|5450|||||Mistress Nagmara||||
4221|Corrupted Windblossom|55|48|361|560||||1|||||
4222|Corrupted Windblossom|55|48|361|560||||1|||||
4223|The True Masters|54|48|46|540|4294967373||1|1|Magistrate Solomon|||4186|
4224|The True Masters|54|48|46|540|4294967373||1|1|Marshal Maxwell|||4223|
4241|Marshal Windsor|54|48|1584|5450|4294967373||1|1|Marshal Maxwell|||4224|
4242|Abandoned Hope|54|48|1584|5450|4294967373||1|1|Marshal Windsor|||4241|
4243|Chasing A-Me 01|53|48|490|2650||||1|Karna Remtravel||||
4244|Chasing A-Me 01|53|48|490|3950||||1|A-Me 01|||4243|
4245|Chasing A-Me 01|53|48|490|6550|||||A-Me 01|||4244|
4261|Ancient Spirit|56|49|361|7300|4294967373||1||Arei|||4442|
4262|Overmaster Pyron|52|48|25|5100|4294967373||1|1|Jalinda Sprig||||
4263|Incendius!|56|48|1584|5800|4294967373||1|1|Jalinda Sprig|||4262|
4264|A Crumpled Up Note|58|50|1584|6200|4294967373|||||||4242|
4265|Freed from the Hive|46|40|357|4050|4294967373|||||||4135|
4266|A Hero's Welcome|46|40|357|6050|4294967373||1|1|Ginro Hearthkindle|||4265|
4267|Rise of the Silithid|46|40|357|405|4294967373||1||Shandris Feathermoon|||4266|
4281|Thalanaar Delivery|44|40|357|2800|4294967373|||||||4131|
4282|A Shred of Hope|58|50|1584|6200|4294967373||1|1|Marshal Windsor|||4264|
4283|FIFTY! YEP!|56|50|46|5800|4294967373||1|1|Oralius||||
4284|Crystals of Power|53|47|490|5250||||1|J.D. Collie||||
4285|The Northern Pylon|53|47|490|3950||||1|J.D. Collie|||4284|
4286|The Good Stuff|56|50|1584|5800|4294967373||1|1|Oralius||||
4287|The Eastern Pylon|53|47|490|3950||||1|J.D. Collie|||4284|
4288|The Western Pylon|53|47|490|3950||||1|J.D. Collie|||4284|
4289|The Apes of Un'Goro|55|47|490|5650||||1|Torwa Pathfinder||||
4290|The Fare of Lar'korwi|53|48|490|5250||||1|Torwa Pathfinder||||
4291|The Scent of Lar'korwi|53|48|490|5250||||1|Torwa Pathfinder|||4290|
4292|The Bait for Lar'korwi|56|48|490|7300|||||Torwa Pathfinder|||4291|
4293|A Sample of Slime...|52|48|1497|5100|8589934770||2|1|Chemist Fuely||||
4294|... and a Batch of Ooze|56|48|1497|5800|8589934770||2|1|Chemist Fuely||||
4295|Rocknot's Ale|1|42|1584|||||1|Private Rocknot||||
4296|Tablet of the Seven|50|50|46|2350||||1|Maxwort Uberglint||||
4297|Food for Baby|47|38|357|4200|4294967373||1|1|Agnar Beastamer|||3843|
4298|Becoming a Parent|48|37|357|440|4294967373||1|1|Agnar Beastamer|||4297|
4300|Bone-Bladed Weapons|52|48|1637|5100|8589934770||2|1|Jes'rimon||||
4301|The Mighty U'cha|55|50|490|5650||||1|Torwa Pathfinder|||4289|
4321|Making Sense of It|53|47|490|530||||1|J.D. Collie||||4285,4287,4288
4322|Jail Break!|58|50|1584|7750|4294967373||1||Marshal Windsor|||4282|
4324|Yuka Screwspigot|53|48|1584|2650||||1|Yorba Screwspigot||||
4341|Kharan Mighthammer|59|50|1584|6400|4294967373||1|1|King Magni Bronzebeard|||3701|
4342|Kharan's Tale|59|50|1584|1600|4294967373|||1|Kharan Mighthammer|||4341|
4343|Corrupted Windblossom|55|48|361|560||||1|||||
4361|The Bearer of Bad News|59|50|1584|6400|4294967373|||1|Kharan Mighthammer|||4342|
4362|The Fate of the Kingdom|59|50|1584|8050|4294967373||1|1|King Magni Bronzebeard|||4361|
4363|The Princess's Surprise|59|50|1584|9650|4294967373|||1|Princess Moira Bronzebeard|||4362|
4381|Crystal Restore|53|47|490|||||1||||4321|
4382|Crystal Force|53|47|490|||||1||||4321|
4383|Crystal Ward|53|47|490|||||1||||4321|
4384|Crystal Yield|53|47|490|||||1||||4321|
4385|Crystal Charge|53|47|490|||||1||||4321|
4386|Crystal Spire|53|47|490|||||1||||4321|
4401|Corrupted Songflower|55|48|361|560||||1|||||
4402|Galgar's Cactus Apple Surprise|3|1|363|380|8589934770||2|1|Galgar|||788|
4403|Corrupted Windblossom|55|48|361|560||||1|||||
4421|The Corruption of the Jadefire|54|49|361|5450|4294967373|||1|Eridan Bluewind||||
4441|Felbound Ancients|54|49|361|5450|4294967373||||Eridan Bluewind|||939|
4442|Purified!|54|49|361|5450|4294967373|||1|Eridan Bluewind|||4441|
4443|Corrupted Whipper Root|55|48|361|560||||1|||||
4444|Corrupted Whipper Root|55|48|361|560||||1|||||
4445|Corrupted Whipper Root|55|48|361|560||||1|||||
4446|Corrupted Whipper Root|55|48|361|560||||1|||||
4447|Corrupted Night Dragon|55|48|361|560||||1|||||
4448|Corrupted Night Dragon|55|48|361|560||||1|||||
4449|Caught!|45|43|51|3900||||1|||||
4450|Ledger from Tanaris|46|43|51|5050||||||||4449|
4451|The Key to Freedom|47|43|51|5250|||||||||
4461|Corrupted Whipper Root|55|48|361|560||||1|||||
4462|Corrupted Night Dragon|55|48|361|560||||1|||||
4463|Libram of Rumination|55|50|46|||||1|Mathredis Firestar||||
4464|Corrupted Songflower|55|48|361|560||||1|||||
4465|Corrupted Songflower|55|48|361|560||||1|||||
4466|Corrupted Windblossom|55|48|361|560||||1|||||
4467|Corrupted Windblossom|55|48|361|560||||1|||||
4481|Libram of Constitution|55|50|46|||||1|Mathredis Firestar||||
4482|Libram of Tenacity|55|50|46|||||1|Mathredis Firestar||||
4483|Libram of Resilience|55|50|46|||||1|Mathredis Firestar||||
4484|Libram of Voracity|55|50|46|||||1|Mathredis Firestar||||
4485|The Tome of Nobility|40|40|-141|315|5|2|1|1|Tiza Battleforge||||
4486|The Tome of Nobility|40|40|-141|315|5|2|1|1|Brandur Ironhammer||||
4487|Summon Felsteed|40|40|-61|315|4294967373|256|1|1|Briarthorn||||
4488|Summon Felsteed|40|40|-61|315|4294967373|256|1|1|Demisette Cloyce||||
4489|Summon Felsteed|40|40|-61|315|8589934770|256|2|1|Kaal Soulreaper||||
4490|Summon Felsteed|40|40|-61|315||256||1|Strahad Farsan|||3631,4487,4488,4489|
4491|A Little Help From My Friends|55|50|490|5650|||||Ringo|||4492|
4492|Lost!|55|50|490|2800|||||Spraggle Frock||||
4493|March of the Silithid|53|50|1657|530|4294967373||1|1|Gracina Spiritmight|||162|
4494|March of the Silithid|53|50|1637|530|8589934770||2|1|Zilzibin Drumlore|||32,7732|
4495|A Good Friend|4|2|188|270|4294967373||1|1|Dirania Silvershine||||
4496|Bungle in the Jungle|53|50|440|5250||||1|Alchemist Pestlezugg|||4493,4494|
4501|Beware of Pterrordax|55|49|490|5650||||1|||||
4502|Volcanic Activity|55|49|490|5650||||1|Liv Rizzlefix||||
4503|Shizzle's Flyer|51|49|490|4900||||1|Shizzle||||
4504|Super Sticky|54|48|440|5450||||1|Tran'rek||||
4505|Well of Corruption|54|49|361|5450|8589934770||2||Winna Hazzard||||
4506|Corrupted Sabers|54|49|361|5450|8589934770||2||Winna Hazzard|||4505|
4507|Pawn Captures Queen|54|50|440|5450|||||Alchemist Pestlezugg|||4496|
4508|Calm Before the Storm|54|50|440|540|4294967373||||Alchemist Pestlezugg|||4507|
4509|Calm Before the Storm|54|50|440|540|8589934770||||Alchemist Pestlezugg|||4507|
4510|Calm Before the Storm|54|50|1657|8150|4294967373||1||Gracina Spiritmight|||4508|
4511|Calm Before the Storm|54|50|1637|8150|8589934770||2||Zilzibin Drumlore|||4509|
4512|A Little Slime Goes a Long Way|52|48|1537|6350|4294967373||1||Laris Geardawdle||||
4513|A Little Slime Goes a Long Way|54|48|1537|6800|4294967373||1||Laris Geardawdle|||4512|
4521|Wild Guardians|56|52|361|5800|8589934770||2|1|Trull Failbane||||
4542|Message to Freewind Post|25|23|400|510|8589934770||2||Brave Moonhorn||||
4561|Testing for Impurities - Un'Goro Crater|52|48|1497||8589934770|||1|||||
4581|Kayneth Stillwind|29|24|331|590|4294967373||1||Shindrell Swiftfire||||
4621|Avast Ye, Admiral!|60|55|33|9950||||1|Fleet Master Firallon||||
4641|Your Place in the World|1|1|363|40|8589934770||2|1|Kaltunk||||
4642|Melding of Influences|55|48|1497|7050|8589934770||2||Chemist Fuely||||4293,4294
4661|Testing for Corruption - Felwood|52|48|1497||8589934770|||1|||||
4681|Washed Ashore|14|11|148|980|4294967373||1|1|Gwennyth Bly'Leggonde|||3524|
4701|Put Her Down|59|55|1583|6400|4294967373||1|1|Helendis Riverhorn||||
4721|Wild Guardians|59|52|361|6400|8589934770||2|1|Trull Failbane|||4741|
4722|Beached Sea Turtle|13|11|148|455|4294967373|||||||4681|
4723|Beached Sea Creature|13|11|148|455|4294967373|||||||4681|
4724|The Pack Mistress|59|55|1583|6400|8589934770||2|1|Galamav the Marksman||||
4725|Beached Sea Turtle|15|12|148|540|4294967373|||||||4681|
4726|Broodling Essence|52|50|46|5100|||||Tinkee Steamboil||||
4727|Beached Sea Turtle|15|12|148|540|4294967373|||||||4681|
4728|Beached Sea Creature|14|12|148|490|4294967373|||||||4681|
4729|Kibler's Exotic Pets|59|55|1583|6400|||||Kibler||||
4730|Beached Sea Creature|16|12|148|580|4294967373|||||||4681|
4731|Beached Sea Turtle|19|13|148|730|4294967373|||||||4681|
4732|Beached Sea Turtle|19|13|148|730|4294967373|||||||4681|
4733|Beached Sea Creature|19|13|148|730|4294967373|||||||4681|
4734|Egg Freezing|60|57|1583|8300|||||Tinkee Steamboil|||4810|
4735|Egg Collection|60|57|1583|9950|||||Tinkee Steamboil|||4734|
4736|In Search of Menara Voidrender|31|31|-61|630|4294967373|256|1|1|Briarthorn||||
4737|In Search of Menara Voidrender|31|31|-61|630|8589934770|256|2|1|Zevrost||||
4738|In Search of Menara Voidrender|31|31|-61|630|4294967373|256|1|1|Demisette Cloyce||||
4739|In Search of Menara Voidrender|31|31|-61|630|8589934770|256|2|1|Kaal Soulreaper||||
4740|WANTED: Murkdeep!|18|15|148|1700|4294967373|||1|||||
4741|Wild Guardians|58|52|361|6200|8589934770||2|1|Trull Failbane|||4521|
4742|Seal of Ascension|60|57|1583|8300||||1|Scarshield Infiltrator||||
4743|Seal of Ascension|60|57|1583|9950|||||Scarshield Infiltrator|||4742|
4761|Thundris Windweaver|15|11|148|105|4294967373||1|1|Terenthis|||984|
4762|The Cliffspring River|15|11|148|800|4294967373||1||Thundris Windweaver|||4761|
4763|The Blackwood Corrupted|18|15|148|1700|4294967373||1||Thundris Windweaver|||4762|
4764|Doomrigger's Clasp|60|57|1583|1650|4294967373||1|1|Mayara Brightwing||||
4765|Delivery to Ridgewell|60|57|1583|6600|4294967373||1||Mayara Brightwing|||4764|
4766|Mayara Brightwing|60|57|1583|660|4294967373||1|1|Count Remington Ridgewell||||
4767|Wind Rider|29|25|400|1750|8589934770||2|1|Elu||||
4768|The Darkstone Tablet|60|57|1583|8300|8589934770||2|1|Shadowmage Vivian Lagrave||||
4769|Vivian Lagrave and the Darkstone Tablet|60|57|1583|660|8589934770||2|1|Apothecary Zinge||||
4770|Homeward Bound|29|25|400|2350|8589934770||2||Pao'ka Swiftmountain||||
4771|Dawn's Gambit|60|57|2057|9950|||||Betina Bigglezink|||5531|
4781|Components for the Enchanted Gold Bloodrobe|34|31|-61|2000||256||1|Menara Voidrender|||1796|
4782|Components for the Enchanted Gold Bloodrobe|34|31|-61|1350||256||1|Xizk Goodstitch|||4781|
4783|Components for the Enchanted Gold Bloodrobe|37|31|-61|2850||256||1|Menara Voidrender|||4782|
4784|Components for the Enchanted Gold Bloodrobe|37|31|-61|2100||256||1|Menara Voidrender|||4783|
4785|Fine Gold Thread|37|31|-61|||256||1|Xizk Goodstitch|||4783|
4786|The Completed Robe|38|31|-61|3550||256|||Menara Voidrender|||4784|
4787|The Ancient Egg|50|40|47|5900||||1|Yeh'kinya|||3527|
4788|The Final Tablets|58|40|1583|7750||||1|Prospector Ironboot|||5065|
4801|Frostsaber E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4802|Winterfall E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4803|Shardtooth E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4804|Chillwind E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4805|Ice Thistle E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4806|Frostmaul E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4807|Wildkin E'ko|60|55|618|||||1|Witch Doctor Mau'ari|||975|
4808|Felnok Steelspring|54|50|46|2700|||||Tinkee Steamboil|||4726|
4809|Chillwind Horns|54|50|618|5450||||1|Felnok Steelspring|||4808|
4810|Return to Tinkee|54|50|618|2700|||||Felnok Steelspring|||4809|
4811|The Red Crystal|14|12|148|490|4294967373||1|1|Sentinel Glynda Nal'Shea||||
4812|As Water Cascades|14|12|148|490|4294967373||1||Sentinel Glynda Nal'Shea|||4811|
4813|The Fragments Within|14|12|148|980|4294967373|||1||||4812|
4821|Alien Egg|26|24|400|2100|8589934770||2|1|Hagar Lightninghoof||||
4841|Pacify the Centaur|25|23|400|2000|8589934770||2|1|Cliffwatcher Longhorn||||
4842|Strange Sources|56|51|618|5800||||1|Donova Snowden|||980|
4861|Enraged Wildkin|59|53|618|3200|4294967373||1|1|Jaron Stoneshaper||||
4862|En-Ay-Es-Tee-Why|59|55|1583|6400||||1|Kibler||||
4863|Enraged Wildkin|59|53|618|3200|4294967373|||1||||4861|
4864|Enraged Wildkin|59|53|618|6400|4294967373|||1||||4863|
4865|Serpent Wild|26|24|400|1050|8589934770||2|1|Hagar Lightninghoof|||4821|
4866|Mother's Milk|60|55|1583|9950||||1|Ragged John||||
4867|Urok Doomhowl|60|55|1583|9950|||||Warosh||||
4881|Assassination Plot|28|23|400|2300|8589934770||||||||
4882|Guarding Secrets|59|52|618|3200|8589934770||||||||
4883|Guarding Secrets|59|52|618|6400|8589934770||2||Trull Failbane|||4882|
4901|Guardians of the Altar|59|52|618|4800|4294967373||1||Ranshalla|||979|
4902|Wildkin of Elune|57|52|618|6000|4294967373||1|1|Erelas Ambersky|||4901|
4903|Warlord's Command|60|55|1583|8300|8589934770||2||Warlord Goretooth||||
4904|Free at Last|29|25|400|2350|8589934770||2||Lakota Windsong||||
4906|Further Corruption|54|49|361|5450|4294967373|||1|Eridan Bluewind|||4421|
4907|Tinkee Steamboil|60|57|1583|660||||1|Felnok Steelspring|||4810|
4921|Lost in Battle|20|14|17|1150|8589934770||2|1|Mankrik||||
4941|Eitrigg's Wisdom|60|55|1637|6600|8589934770||2|1|Warlord Goretooth|||4903|
4961|Cleansing of the Orb of Orahil|40|35|-61|2350||256|||Tabetha||||1799,4962
4962|Shard of a Felhound|40|35|-61|2350||256|||Acolyte Wytula||||
4963|Shard of an Infernal|40|35|-61|2350||256|||Acolyte Magaz||||
4964|The Completed Orb of Dar'Orahil|40|35|-61|3900||256|||Menara Voidrender||||4976,4962
4965|Knowledge of the Orb of Orahil|35|35|-61|1350|4294967373|256|1|1|Briarthorn||||
4966|Protect Kanati Greycloud|28|23|400|2300|8589934770||2||Kanati Greycloud|||4881|
4967|Knowledge of the Orb of Orahil|35|35|-61|1350|8589934770|256|2|1|Zevrost||||
4968|Knowledge of the Orb of Orahil|35|35|-61|1350|4294967373|256|1|1|Demisette Cloyce||||
4969|Knowledge of the Orb of Orahil|35|35|-61|1350|8589934770|256|2|1|Kaal Soulreaper||||
4970|Frostsaber Provisions|60|58|618||4294967373||1|1|Rivern Frostwind||||
4971|A Matter of Time|56|53|28|5800|||||Chromie||||
4972|Counting Out Time|56|53|28|5800||||1|Chromie|||4971|
4973|Counting Out Time|56|53|28|580||||1|Chromie|||4972|
4974|For The Horde!|60|55|1583|9950|8589934770||2|1|Thrall|||4941|
4975|The Completed Orb of Noh'Orahil|40|35|-61|3900||256|||Menara Voidrender||||4976,4963
4976|Returning the Cleansed Orb|40|35|-61|1550||256|||Tabetha|||4961|
4981|Operative Bijou|59|55|1583|6400|8589934770||2|1|Lexlort||||
4982|Bijou's Belongings|59|55|1583|6400|8589934770|||1|Bijou|||4981|
4983|Bijou's Reconnaissance Report|59|55|1583|6400|8589934770||||Bijou|||4982|
4984|The Wildlife Suffers Too|54|51|28|4100||||1|Mulgris Deepriver||||
4985|The Wildlife Suffers Too|56|51|28|4350||||1|Mulgris Deepriver|||4984|
4986|Glyphed Oaken Branch|56|51|28|5800|4294967373||||Mulgris Deepriver|||4985|
4987|Glyphed Oaken Branch|56|51|28|5800|8589934770||||Mulgris Deepriver|||4985|
5001|Bijou's Belongings|59|55|1583|6400|4294967373|||1|Bijou||||
5002|Message to Maxwell|59|55|1583|6400|4294967373||||Bijou|||5001|
5021|Better Late Than Never|52|50|28|2550||||1|Janice Felstone||||
5022|Better Late Than Never|52|50|28|2550|4294967373|||||||5021|
5023|Better Late Than Never|52|50|28|2550|8589934770|||||||5021|
5041|Supplies for the Crossroads|14|9|17|980|8589934770||2|1|Thork||||
5042|Agamaggan's Strength|20|14|17||8589934770||2|1|Mangletooth|||5052|
5043|Agamaggan's Agility|20|14|17||8589934770||2|1|Mangletooth|||5052|
5044|Wisdom of Agamaggan|20|14|17||8589934770||2|1|Mangletooth|||5052|
5045|Rising Spirit|20|14|17||8589934770||2|1|Mangletooth|||5052|
5046|Razorhide|20|14|17||8589934770||2|1|Mangletooth|||5052|
5047|Pip Quickwit, At Your Service!|60|55|1583|6600|||||Pip Quickwit||||
5048|Good Natured Emma|52|50|1519|5100|4294967373||1||Royal Factor Bathrilor|||5022|
5049|The Jeremiah Blues|52|50|1497|5100|8589934770||2||Royal Overseer Bauhaus|||5023|
5050|Good Luck Charm|52|50|28|2550|||||Ol' Emma|Jeremiah Payson||5048,5049|
5051|Two Halves Become One|54|50|28|5450|||||Janice Felstone|||5050|
5052|Blood Shards of Agamaggan|21|14|17|1250|8589934770||2|1|Mangletooth|||878|
5054|Ursius of the Shardtooth|56|53|618|5800|8589934770|||1|Storm Shadowhoof||||
5055|Brumeran of the Chillwind|58|53|618|6200|8589934770|||1|Storm Shadowhoof|||5054|
5056|Shy-Rotam|60|53|618|8300|8589934770|||1|Storm Shadowhoof|||5055|
5057|Past Endeavors|60|53|618|3300|8589934770|||1|Storm Shadowhoof|||5056|
5058|Mrs. Dalson's Diary|55|52|28|||||1|||||
5059|Locked Away|55|52|28|||||1|||||
5060|Locked Away|55|52|28|7050|||||||||
5061|Aquatic Form|16|16|-263|1150|8|1024|||Dendrite Starblaze|||272|
5062|Sacred Fire|27|24|400|2200|8589934770||2|1|Motega Firemane|||4865|
5063|Cap of the Scarlet Savant|60|57|618|||||1||||5047|
5064|Grimtotem Spying|28|24|400|2300|8589934770||2|1|Cliffwatcher Longhorn|||4841|
5065|The Lost Tablets of Mosh'aru|58|40|139|7750||||1|Prospector Ironboot|||3528|
5066|A Call to Arms: The Plaguelands!|50|50|1519|470|4294967373||1|1|Crier Goodman||||
5067|Leggings of Arcana|60|57|618|||||1||||5047|
5068|Breastplate of Bloodthirst|60|57|618|||||1||||5047|
5081|Maxwell's Mission|60|55|1583|8300|4294967373||1|1|Marshal Maxwell|||5002|
5082|Threat of the Winterfall|56|52|618|5800||||1|Donova Snowden||||
5083|Winterfall Firewater|56|52|618|2900|||||||||
5084|Falling to Corruption|56|52|618|4350||||1|Donova Snowden|||5083|
5085|Mystery Goo|56|52|618|4350||||||||5084|
5086|Toxic Horrors|56|52|618|5800||||1|Donova Snowden|||5085|
5087|Winterfall Runners|57|52|618|6000||||1|Donova Snowden|||5086|
5088|Arikara|28|24|400|2300|8589934770||2||Magatha Grimtotem|||5062|
5089|General Drakkisath's Command|60|55|1583|6600|4294967373||||||||
5090|A Call to Arms: The Plaguelands!|50|50|1537|470|4294967373||1|1|Courier Hammerfall||||
5091|A Call to Arms: The Plaguelands!|50|50|1657|470|4294967373||1|1|Herald Moonstalker||||
5092|Clear the Way|52|50|28|5100|4294967373||1|1|Commander Ashlam Valorfist||||
5093|A Call to Arms: The Plaguelands!|50|50|28|470|8589934770||2|1|Warcaller Gorlach||||
5094|A Call to Arms: The Plaguelands!|50|50|28|470|8589934770||2|1|Harbinger Balthazad||||
5095|A Call to Arms: The Plaguelands!|50|50|28|470|8589934770||2|1|Bluff Runner Windstrider||||
5096|Scarlet Diversions|53|50|28|5250|8589934770||2||High Executor Derrington||||
5097|All Along the Watchtowers|56|50|28|5800|4294967373||1||Commander Ashlam Valorfist|||5092|
5098|All Along the Watchtowers|56|50|28|5800|8589934770||2||High Executor Derrington|||5096|
5102|General Drakkisath's Demise|60|55|1583|9950|4294967373||1|1|Marshal Maxwell|||5089|
5103|Hot Fiery Death|60|55|-121|6600||||1|||||
5121|High Chief Winterfall|59|52|618|6400||||1|Donova Snowden|||5087|
5122|The Medallion of Faith|60|55|2017|||||1|Aurius||||
5123|The Final Piece|59|52|618|3200||||||||5087|
5124|Fiery Plate Gauntlets|60|55|618|8300||||1|Malyfous Darkhammer|||5103|
5125|Aurius' Reckoning|60|55|2017|8300||||1|Aurius|||5122|
5126|Lorax's Tale|60|55|-121|660||67||1|Lorax||||
5127|The Demon Forge|60|55|1583|8300|||||Lorax|||5126|
5128|Words of the High Chief|59|52|618|6400|||||Donova Snowden|||5123|
5141|Dragonscale Leatherworking|55|40|-182|4200|4294967373||1|1|Peter Galen||||
5142|Little Pamela|55|50|139|2800||||1|Marlene Redpath||||
5143|Tribal Leatherworking|55|40|-182|4200|4294967373||1|1|Caryssia Moonhunter|||2853|
5144|Elemental Leatherworking|55|40|-182|4200|4294967373||1|1|Sarah Tanner||||
5145|Dragonscale Leatherworking|55|40|-182|4200|8589934770||2|1|Thorkaf Dragoneye||||
5146|Elemental Leatherworking|55|40|-182|4200|8589934770||2|1|Brumn Winterhoof||||
5147|WANTED: Arnak Grimtotem|29|25|400|2350|8589934770|||1|||||
5148|Tribal Leatherworking|55|40|-182|4200|8589934770||2|1|Se'Jib|||2860|
5149|Pamela's Doll|55|50|139|2800||||1|Pamela Redpath||||
5150|Dadanga is Hungry!|55|47|490|||||1|Dadanga||||
5151|Hypercapacitor Gizmo|30|24|400|3050|8589934770||2||Wizlo Bearingshiner||||
5152|Auntie Marlene|56|50|139|2900||||1|Pamela Redpath|||5149|
5153|A Strange Historian|56|50|139|4350||||1|Marlene Redpath|||5152|
5154|The Annals of Darrowshire|56|50|28|5800||||1|Chromie|||5153|
5155|Forces of Jaedenar|51|48|361|4900||||1|Greta Mosshoof||||
5156|Verifying the Corruption|54|48|361|6800||||1|Taronn Redfeather||||
5157|Collection of the Corrupt Water|52|48|361|3800|||||Greta Mosshoof|||5155|
5158|Seeking Spiritual Aid|52|48|361|2550|||||Greta Mosshoof|||5157|
5159|Cleansed Water Returns to Felwood|54|48|361|2700|||||Islen Waterseer|||5158|
5160|The Matron Protectorate|60|57|1583|6600|||||Awbee||||
5161|Wrath of the Blue Flight|60|57|618|660||||1|Haleh|||5160|
5162|Wrath of the Blue Flight|60|57|28|6600|||||Haleh|||5161|
5163|Are We There, Yeti?|58|52|618|7750|||||Umi Rumplesnicker|||977|
5164|Catalogue of the Wayward|60|57|28|660|||||Jeziba|||5162|
5165|Dousing the Flames of Protection|55|48|361|5650|||||Greta Mosshoof|||5159|
5166|Breastplate of the Chromatic Flight|60|57|28|9950||||1||||5164|
5167|Legplates of the Chromatic Defier|60|57|28|9950||||1||||5164|
5168|Heroes of Darrowshire|56|50|139|5800||||1|Carlin Redpath|||5210|
5181|Villains of Darrowshire|57|50|139|6000||||1|Carlin Redpath|||5210|
5201|Winterfall Intrusion|60|58|618||4294967373||1|1|Rivern Frostwind||||
5202|A Strange Red Key|55|49|361|5650|||||||||
5203|Rescue From Jaedenar|55|49|361|5650|||||Captured Arko'narin|||5202|
5204|Retribution of the Light|57|49|361|4500||||1|Jessir Moonbow|||5203|
5206|Marauders of Darrowshire|60|50|139|6600|||||Carlin Redpath||||5168,5181
5210|Brother Carlin|56|50|139|2900|||||Chromie|||5154|
5211|Defenders of Darrowshire|55|50|139|5650||||1|Carlin Redpath||||
5212|The Flesh Does Not Lie|60|55|2017|6600||||1|Betina Bigglezink||||
5213|The Active Agent|60|55|2017|6600||||1|Betina Bigglezink|||5212|
5214|The Great Ezra Grimm|60|55|2017|8300||||1|Smokey LaRue||||
5215|The Scourge Cauldrons|53|50|28|530|4294967373||1|1|Commander Ashlam Valorfist|||5092|
5216|Target: Felstone Field|53|50|28|5250|4294967373||1||High Priestess MacDonnell|||5215|
5217|Return to Chillwind Camp|53|50|28|2650|4294967373|||||||5216|
5218|Felstone Field Cauldron|53|50|28|530||||1||||5217,5230|
5219|Target: Dalson's Tears|55|50|28|5650|4294967373||1||High Priestess MacDonnell|||5217|
5220|Return to Chillwind Camp|55|50|28|2800|4294967373|||||||5219|
5221|Dalson's Tears Cauldron|55|50|28|560||||1||||5220,5232|
5222|Target: Writhing Haunt|55|50|28|5650|4294967373||1||High Priestess MacDonnell|||5220|
5223|Return to Chillwind Camp|55|50|28|2800|4294967373|||||||5222|
5224|Writhing Haunt Cauldron|55|50|28|560||||1||||5223,5234|
5225|Target: Gahrron's Withering|58|50|28|6200|4294967373||1||High Priestess MacDonnell|||5223|
5226|Return to Chillwind Camp|58|50|28|3100|4294967373|||||||5225|
5227|Gahrron's Withering Cauldron|58|50|28|620||||1||||5226,5236|
5228|The Scourge Cauldrons|53|50|28|530|8589934770||2|1|High Executor Derrington|||5096|
5229|Target: Felstone Field|53|50|28|5250|8589934770||2||Shadow Priestess Vandis|||5228|
5230|Return to the Bulwark|53|50|28|2650|8589934770|||||||5229|
5231|Target: Dalson's Tears|55|50|28|5650|8589934770||2||Shadow Priestess Vandis|||5230|
5232|Return to the Bulwark|55|50|28|2800|8589934770|||||||5231|
5233|Target: Writhing Haunt|55|50|28|5650|8589934770||2||Shadow Priestess Vandis|||5232|
5234|Return to the Bulwark|55|50|28|2800|8589934770|||||||5233|
5235|Target: Gahrron's Withering|58|50|28|6200|8589934770||2||Shadow Priestess Vandis|||5234|
5236|Return to the Bulwark|58|50|28|3100|8589934770|||||||5235|
5237|Mission Accomplished!|58|50|28|9300|4294967373||1|1|Commander Ashlam Valorfist|||5226|
5238|Mission Accomplished!|58|50|28|9300|8589934770||2|1|High Executor Derrington|||5236|
5241|Uncle Carlin|56|50|139|2900||||1|Pamela Redpath|||5149|
5242|A Final Blow|58|48|361|9300||||1|Greta Mosshoof|||5165|
5243|Houses of the Holy|60|55|2017|6600||||1|Leonid Barthalomew the Revered||||
5244|The Ruins of Kel'Theril|56|53|618|580|4294967373||1|1|Wynd Nightchaser||||
5245|Troubled Spirits of Kel'Theril|56|53|618|5800|4294967373||1||Jaron Stoneshaper|||5244|
5246|Fragments of the Past|56|53|139|5800|4294967373|||1|Aurora Skycaller|||5245|
5247|Fragments of the Past|57|53|139|6000|4294967373||||Aurora Skycaller|||5246|
5248|Tormented By the Past|58|53|139|4650|4294967373||||Aurora Skycaller|||5247|
5249|To Winterspring!|56|53|361|580|4294967373|||1|Ivy Leafrunner||||
5250|Starfall|56|53|702|580|4294967373||1|1|Daryn Lightwind||||
5251|The Archivist|60|55|2017|8300||||1|Duke Nicholas Zverenhoff||||
5252|Remorseful Highborne|58|53|618|4650|4294967373||1||Remorseful Highborne|||5248|
5253|The Crystal of Zin-Malor|58|53|618|6200|4294967373||1||Wynd Nightchaser|||5252|
5261|Eagan Peltskinner|2|1|9|85|4294967373||1|1|Deputy Willem|||783|
5262|The Truth Comes Crashing Down|60|55|2017|8300||||||||5251|
5263|Above and Beyond|60|55|2017|8300||||1|Duke Nicholas Zverenhoff|||5262|
5264|Lord Maxwell Tyrosus|60|55|139|6600||||1|Duke Nicholas Zverenhoff|||5263|
5265|The Argent Hold|60|55|139|9950||||1|Lord Maxwell Tyrosus|||5264|
5281|The Restless Souls|60|55|139|6600||||1|Caretaker Alen||STR||
5282|The Restless Souls|60|55|2017|8300|||||Egan|||5281|
5283|The Art of the Armorsmith|40|40|-121|3150|4294967373||1|1|Grumnus Steelshaper||||
5284|The Way of the Weaponsmith|40|40|-121|3150|4294967373||1|1|Ironus Coldsteel||||
5301|The Art of the Armorsmith|40|40|-121|3150|8589934770|3|2|1|Okothos Ironrager||||
5302|The Way of the Weaponsmith|40|40|-121|3150|8589934770||2|1|Borgosh Corebender||||
5305|Sweet Serenity|60|50|-121|8300||||1|Lilith the Lithe||STR||
5306|Snakestone of the Shadow Huntress|60|50|-121|8300||||1|Kilram||BRS||
5307|Corruption|60|50|-121|8300||||1|Seril Scourgebane||STR||
5321|The Sleeper Has Awakened|20|17|148|1550|4294967373||1||Kerlonian Evershade||||
5341|Barov Family Fortune|60|52|2057|6600|8589934770||2|1|Alexi Barov||||
5342|The Last Barov|60|52|28|8300|8589934770||2||Alexi Barov|||5341|
5343|Barov Family Fortune|60|52|2057|6600|4294967373||1|1|Weldon Barov||||
5344|The Last Barov|60|52|28|8300|4294967373||1||Weldon Barov|||5343|
5361|Family Tree|35|32|400|2050|8589934770||2||Cliffwatcher Longhorn||||
5381|Hand of Iruxos|38|32|405|2850|8589934770||2||Taiga Wisemane||||
5382|Doctor Theolen Krastinov, the Butcher|60|55|2057|6600||||1|Eva Sarkhoff||||
5384|Kirtonos the Herald|60|55|2057|8300|||||Eva Sarkhoff|||5515|
5385|The Remains of Trey Lightforge|57|49|361|7550|||||Remains of Trey Lightforge|||5204|
5386|Catch of the Day|37|32|405|2100|8589934770||2|1|Nataka Longhorn||||
5401|Argent Dawn Commission|55|50|28|560||||1|Argent Officer Pureheart||||
5402|Minion's Scourgestones|55|50|28|560||||1|Argent Officer Pureheart|||5401,5503,5405|
5403|Invader's Scourgestones|55|50|28|560||||1|Argent Officer Pureheart|||5401,5503,5405|
5404|Corruptor's Scourgestones|55|50|28|560||||1|Argent Officer Pureheart|||5401,5503,5405|
5405|Argent Dawn Commission|55|50|28|560||||1|Argent Officer Garush||||
5406|Corruptor's Scourgestones|55|50|28|560||||1|Argent Officer Garush|||5401,5503,5405|
5407|Invader's Scourgestones|55|50|28|560||||1|Argent Officer Garush|||5401,5503,5405|
5408|Minion's Scourgestones|55|50|28|560||||1|Argent Officer Garush|||5401,5503,5405|
5421|Fish in a Bucket|25|25|405||8589934770||2|1|Jinar'Zillen||||
5441|Lazy Peons|4|3|363|445|8589934770||2||Foreman Thazz'ril||||
5461|The Human, Ras Frostwhisper|60|57|28|6600||||1|Magistrate Marduke|||5384|
5462|The Dying, Ras Frostwhisper|60|57|28|4950|||||Magistrate Marduke|||5461|
5463|Menethil's Gift|60|57|2017|6600|||||Leonid Barthalomew the Revered|||5462|
5464|Menethil's Gift|60|57|139|8300||||||||5463|
5465|Soulbound Keepsake|60|57|28|4950|||||Leonid Barthalomew the Revered|||5464|
5466|The Lich, Ras Frostwhisper|60|57|2057|9950|||||Magistrate Marduke|||5465|
5481|Gordo's Task|5|5|85|225|8589934770||2|1|Gordo||||
5482|Doom Weed|6|5|85|540|8589934770||2|1|Junior Apothecary Holland|||5481|
5501|Bone Collector|39|33|405|2250||||1|Bibbly F'utzbuckle||||
5503|Argent Dawn Commission|55|50|139|560||||1|Duke Nicholas Zverenhoff||||
5504|Mantles of the Dawn|60|55|28|6600|8589934770|||1|Argent Quartermaster Hasana||||
5505|The Key to Scholomance|60|55|28|9950|4294967373||1|1|Alchemist Arbington|||5803|
5507|Mantles of the Dawn|60|55|28|6600|4294967373|||1|Argent Quartermaster Lightspark||||
5508|Corruptor's Scourgestones|55|50|139|560||||1|Duke Nicholas Zverenhoff|||5401,5503,5405|
5509|Invader's Scourgestones|55|50|139|560||||1|Duke Nicholas Zverenhoff|||5401,5503,5405|
5510|Minion's Scourgestones|55|50|139|560||||1|Duke Nicholas Zverenhoff|||5401,5503,5405|
5511|The Key to Scholomance|60|55|28|9950|8589934770||2|1|Apothecary Dithers|||5804|
5513|Mantles of the Dawn|60|55|139|6600||||1|Quartermaster Miranda Breechlock||||
5514|Mold Rhymes With...|57|55|28|600|8589934770||2||Apothecary Dithers|||964|
5515|Krastinov's Bag of Horrors|60|55|2057|6600||||1|Eva Sarkhoff|||5382|
5517|Chromatic Mantle of the Dawn|60|55|139|8300||||1|Quartermaster Miranda Breechlock||||
5518|The Gordok Ogre Suit|60|56|2557|6600||||1|Knot Thimblejack||||
5519|The Gordok Ogre Suit|60|56|2557|||||1|Knot Thimblejack|||5518|
5521|Chromatic Mantle of the Dawn|60|55|28|8300|4294967373|||1|Argent Quartermaster Lightspark||||
5522|Leonid Barthalomew|60|57|46|4950|||||Tinkee Steamboil|||4735|
5524|Chromatic Mantle of the Dawn|60|55|28|8300|8589934770|||1|Argent Quartermaster Hasana||||
5525|Free Knot!|60|57|2557|6600||||1|Knot Thimblejack||||
5526|Shards of the Felvine|60|56|493|8300|||||Rabine Saturna||DIRE|5527|
5527|A Reliquary of Purity|60|56|493|6600||||1|Rabine Saturna||||
5528|The Gordok Taste Test|60|57|2557|||||1|Stomper Kreeg||||
5529|Plagued Hatchlings|58|55|2057|6200||||1|Betina Bigglezink||||
5531|Betina Bigglezink|60|57|2057|1650|||||Leonid Barthalomew the Revered|||5522|
5533|Scholomance|55|55|28|560|4294967373||1|1|Commander Ashlam Valorfist|||5097|
5534|Kim'jael's "Missing" Equipment|53|47|16|6550||||1|Kim'jael|||3601|
5535|Spiritual Unrest|47|45|16|4200||||1|Loh'atu||||
5536|A Land Filled with Hatred|47|45|16|4200||||1|Loh'atu||||
5537|Skeletal Fragments|57|55|28|4500|4294967373||1|1|Alchemist Arbington|||5533|
5538|Mold Rhymes With...|57|55|28|600|4294967373||1||Alchemist Arbington|||5537|
5541|Ammo for Rumbleshot|6|5|1|540|4294967373||1|1|Loslor Rudge||||
5542|Demon Dogs|56|52|139|5800||||1|Tirion Fordring||||
5543|Blood Tinged Skies|56|52|139|5800||||1|Tirion Fordring||||
5544|Carrion Grubbage|56|52|139|5800||||1|Tirion Fordring||||
5545|A Bundle of Trouble|9|5|12|780|4294967373||1|1|Supervisor Raelen||||
5561|Kodo Roundup|34|30|405|2000|||||Smeed Scrabblescrew||||
5581|Portals of the Legion|38|32|405|3550|8589934770||2||Taiga Wisemane|||5381|
5582|Healthy Dragon Scale|58|55|2057|||||||||5529|
5601|Sister Pamela|55|50|139|560||||1|Jessica Redpath||||
5621|Garments of the Moon|4|5|-262|270|8|16|1|1|Laurna Morninglight||||
5622|In Favor of Elune|4|5|-262|90|8|16|1|1|Shanda||||
5623|In Favor of the Light|4|5|-262|90|1|16|1|1|Priestess Anetta||||
5624|Garments of the Light|4|5|-262|270|1|16|1|1|Priestess Josetta||||
5625|Garments of the Light|4|5|-262|270|68|16|1|1|Maxan Anvol||||
5626|In Favor of the Light|4|5|-262|90|68|16|1|1|Branstock Khalder||||
5627|Stars of Elune|10|10|-262||8|16|1|1|Priestess Alathea|||5628,5629,5630,5631,5632,5633|
5628|Returning Home|10|10|-262|210|8|16|1|1|Priestess Josetta||||
5629|Returning Home|10|10|-262|210|8|16|1|1|Laurna Morninglight||||
5630|Returning Home|10|10|-262|210|8|16|1|1|Maxan Anvol||||
5631|Returning Home|10|10|-262|210|8|16|1|1|High Priestess Laurena||||
5632|Returning Home|10|10|-262|210|8|16|1|1|Nara Meideros||||
5633|Returning Home|10|10|-262|210|8|16|1|1|High Priest Rohan||||
5634|Desperate Prayer|10|10|-262||4|16|1|1|High Priestess Laurena||||
5635|Desperate Prayer|10|10|-262|210|4|16|1|1|Priestess Josetta||||
5636|Desperate Prayer|10|10|-262|210|4|16|1|1|Laurna Morninglight||||
5637|Desperate Prayer|10|10|-262|210|4|16|1|1|Maxan Anvol||||
5638|Desperate Prayer|10|10|-262|210|4|16|1|1|Nara Meideros||||
5639|Desperate Prayer|10|10|-262|210|4|16|1|1|High Priest Rohan||||
5640|Desperate Prayer|10|10|-262||4|16|1||Priestess Alathea||||
5641|Chastise|20|20|-262||4|16|1|1|High Priest Rohan||||
5642|Shadowguard|20|20|-262|390|128|16|2|1|Miles Welsh||||
5643|Shadowguard|20|20|-262|390|128|16|2|1|Aelthalyste||||
5644|Dark Sacrifice|20|20|-262|390|16|16|2|1|Miles Welsh||||
5645|Chastise|20|20|-262|390|4|16|1|1|High Priestess Laurena||||
5646|Dark Sacrifice|20|20|-262|390|16|16|2|1|Ur'kyo||||
5647|Chastise|20|20|-262|390|4|16|1|1|Priestess Alathea||||
5648|Garments of Spirituality|4|5|-262|270|128|16|2|1|Tai'jin||||
5649|In Favor of Spirituality|4|5|-262|90|128|16|2|1|Ken'jai||||
5650|Garments of Darkness|4|5|-262|270|16|16|2|1|Dark Cleric Beryl||||
5651|In Favor of Darkness|4|5|-262|90|16|16|2|1|Dark Cleric Duesten||||
5652|Hex of Weakness|10|10|-262||128|16|2|1|Ur'kyo||||
5654|Hex of Weakness|10|10|-262|210|128|16|2|1|Tai'jin||||
5655|Hex of Weakness|10|10|-262|210|128|16|2|1|Var'jun||||
5656|Hex of Weakness|10|10|-262|210|128|16|2|1|Miles Welsh||||
5657|Hex of Weakness|10|10|-262|210|128|16|2|1|Aelthalyste||||
5658|Touch of Weakness|10|10|-262||16|16|2|1|Aelthalyste||||
5660|Touch of Weakness|10|10|-262|210|16|16|2|1|Tai'jin||||
5661|Touch of Weakness|10|10|-262|210|16|16|2|1|Var'jun||||
5662|Touch of Weakness|10|10|-262|210|16|16|2|1|Ur'kyo||||
5663|Touch of Weakness|10|10|-262|210|16|16|2|1|Miles Welsh||||
5672|Elune's Grace|20|20|-262||8|16|1|1|Priestess Alathea||||
5673|Elune's Grace|20|20|-262|390|8|16|1|1|High Priestess Laurena||||
5674|Elune's Grace|20|20|-262|390|8|16|1|1|Nara Meideros||||
5675|Elune's Grace|20|20|-262|390|8|16|1|1|High Priest Rohan||||
5676|Arcane Feedback|20|20|-262|390|1|16|1|1|High Priestess Laurena||||
5677|Arcane Feedback|20|20|-262|390|1|16|1|1|High Priest Rohan||||
5678|Arcane Feedback|20|20|-262|390|1|16|1||Priestess Alathea||||
5679|Dark Sacrifice|20|20|-262||16|16|2|1|Aelthalyste||||
5680|Shadowguard|20|20|-262||128|16|2|1|Ur'kyo||||
5713|One Shot.  One Kill.|15|10|148|1050|4294967373||1||Sentinel Aynasha||||
5721|The Battle of Darrowshire|60|55|139|8300|||||Chromie|||5941|
5722|Searching for the Lost Satchel|16|9|2437|880|8589934770||2|1|Rahauro||||
5723|Testing an Enemy's Strength|15|9|2437|800|8589934770||2|1|Rahauro||||
5724|Returning the Lost Satchel|16|9|2437|1450|8589934770||||Maur Grimtotem|||5722|
5725|The Power to Destroy...|16|9|2437|1450|8589934770||2|1|Varimathras||||
5726|Hidden Enemies|12|9|1637|910|8589934770||2|1|Thrall||||
5727|Hidden Enemies|12|9|1637|455|8589934770||2||Thrall|||5726|
5728|Hidden Enemies|16|9|2437|1150|8589934770||2|1|Thrall|||5727|
5729|Hidden Enemies|15|9|1637|105|8589934770||2|1|Thrall|||5728|
5730|Hidden Enemies|16|9|1637|1450|8589934770||2|1|Neeru Fireblade|||5729|
5741|Sceptre of Light|33|30|405|2650||||1|Azore Aldamort||||
5742|Redemption|56|52|139|580||||1|Tirion Fordring||||5542,5543,5544
5761|Slaying the Beast|16|9|2437|1150|8589934770||2|1|Neeru Fireblade||||
5762|Hemet Nesingwary|31|28|400|1250|||||Kravel Koalbeard||||
5763|Hunting in Stranglethorn|31|28|405|1250|8589934770||2||Roon Wildmane||||
5781|Of Forgotten Memories|57|52|139|6000||||1|Tirion Fordring|||5742|
5801|Fire Plume Forged|57|55|440|4500|4294967373||||Krinkle Goodsteel|||5538|
5802|Fire Plume Forged|57|55|440|4500|8589934770||||Krinkle Goodsteel|||5514|
5803|Araj's Scarab|60|55|28|4950|4294967373||1|1|Alchemist Arbington|||5801|
5804|Araj's Scarab|60|55|28|4950|8589934770||2|1|Apothecary Dithers|||5802|
5821|Bodyguard for Hire|35|30|405|2750|||||Cork Gizelton||||
5845|Of Lost Honor|58|52|139|6200||||1|Tirion Fordring|||5781|
5846|Of Love and Family|58|52|139|6200||||1|Tirion Fordring|||5845|
5848|Of Love and Family|60|52|2017|6600||||1|Artist Renfray|||5846|
5861|Find Myranda|60|52|28|4950|||||Tirion Fordring|||5848|
5862|Scarlet Subterfuge|60|52|28|6600|||||Myranda the Hag|||5861|
5863|The Dunemaul Compound|49|44|440|4550||||1|Andi Lynn||||
5881|Calling in the Reserves|28|23|406|1150|8589934770||2||Maggran Earthbinder||||
5882|Salve via Hunting|55|48|361|4200|4294967373|||1|Arathandris Silversky|||4101|
5883|Salve via Mining|55|48|361|4200|4294967373|||1|Arathandris Silversky|||4101|
5884|Salve via Gathering|55|48|361|4200|4294967373|||1|Arathandris Silversky|||4101|
5885|Salve via Skinning|55|48|361|4200|4294967373|||1|Arathandris Silversky|||4101|
5886|Salve via Disenchanting|55|48|361|4200|4294967373|||1|Arathandris Silversky|||4101|
5887|Salve via Hunting|55|48|361||8589934770|||1|Maybess Riverbreeze|||4102|
5888|Salve via Mining|55|48|361||8589934770|||1|Maybess Riverbreeze|||4102|
5889|Salve via Gathering|55|48|361||8589934770|||1|Maybess Riverbreeze|||4102|
5890|Salve via Skinning|55|48|361||8589934770|||1|Maybess Riverbreeze|||4102|
5891|Salve via Disenchanting|55|48|361||8589934770|||1|Maybess Riverbreeze|||4102|
5892|Irondeep Supplies|55|51|2597||4294967373||1|1|Stormpike Quartermaster||||
5893|Coldtooth Supplies|55|51|2597||8589934770||2|1|Frostwolf Quartermaster||||
5901|A Plague Upon Thee|55|48|85|5650|8589934770||2||Mickey Levine||||
5902|A Plague Upon Thee|55|48|85|2800|8589934770||2||Mickey Levine|||5901|
5903|A Plague Upon Thee|55|48|28|5650|4294967373||1||Nathaniel Dumah||||
5904|A Plague Upon Thee|55|48|28|2800|4294967373||1||Nathaniel Dumah|||5903|
5921|Moonglade|10|10|-263|210|8|1024|1||Mathrengyl Bearwalker||||
5922|Moonglade|10|10|-263|210|32|1024|2||Turak Runetotem||||
5923|Heeding the Call|10|10|-263|85|8|1024|1|1|Denatharion||||
5924|Heeding the Call|10|10|-263|85|8|1024|1|1|Theridran||||
5925|Heeding the Call|10|10|-263|85|8|1024|1|1|Kal||||
5926|Heeding the Call|10|10|-263|85|32|1024|2|1|Innkeeper Pala||||
5927|Heeding the Call|10|10|-263|85|32|1024|2|1|Innkeeper Gryshka||||
5928|Heeding the Call|10|10|-263|85|32|1024|2|1|Gennia Runetotem||||
5929|Great Bear Spirit|10|10|-263|420|8|1024||1|Dendrite Starblaze|||5921|
5930|Great Bear Spirit|10|10|-263|420|32|1024||1|Dendrite Starblaze|||5922|
5931|Back to Darnassus|10|10|-263|85|8|1024||1|Dendrite Starblaze|||5929|
5932|Back to Thunder Bluff|10|10|-263|85|32|1024||1|Dendrite Starblaze|||5930|
5941|Return to Chromie|60|50|139|3300|||||Carlin Redpath|||5206|
5942|Hidden Treasures|60|50|139|9950|||||Pamela Redpath|||5721|
5943|Gizelton Caravan|38|32|405|2850|||||Rigger Gizelton||||
5944|In Dreams|60|52|28|9950|||||Highlord Taelan Fordring|||5862|
5961|The Champion of the Banshee Queen|56|54|1497|1450|8589934770||2|1|Lady Sylvanas Windrunner||||
5981|Rampaging Giants|60|58|618||4294967373||1|1|Rivern Frostwind||||
6001|Body and Heart|10|10|-263|840|8|1024|1||Mathrengyl Bearwalker|||5931|
6002|Body and Heart|10|10|-263|840|32|1024|2||Turak Runetotem|||5932|
6004|Unfinished Business|56|50|28|5800||||1|Kirsta Deepshadow||||
6021|Zaeldarr the Outcast|55|50|139|4200||||1|Caretaker Alen||||
6022|To Kill With Purpose|58|54|139|6200|8589934770||2||Nathanos Blightcaller||||
6023|Unfinished Business|57|50|28|6000||||1|Kirsta Deepshadow|||6004|
6024|Hameya's Plea|60|54|139|6600||||1|||||
6025|Unfinished Business|58|50|28|6200||||1|Kirsta Deepshadow|||6023|
6026|That's Asking A Lot|58|54|139|6200||||1|Smokey LaRue||||
6027|Book of the Ancients|38|30|405|3550|||||Azore Aldamort|||5741|
6028|The Everlook Report|52|50|618|2550|4294967373||||Gregor Greystone||||
6029|The Everlook Report|52|50|618|2550|8589934770||||Gregor Greystone||||
6030|Duke Nicholas Zverenhoff|52|50|618|2550|||||Gregor Greystone||||
6031|Runecloth|55|50|1216|5650||||1|Meilosh||||
6032|Sacred Cloth|55|50|1216|5650||||1|Meilosh||||
6041|When Smokey Sings, I Get Violent|58|54|139|6200|||||Smokey LaRue|||6026|
6042|Un-Life's Little Annoyances|58|54|139|6200|8589934770||2|1|Nathanos Blightcaller||||
6061|Taming the Beast|10|10|-261|840|32|4|2||Yaw Sharpmane||||
6062|Taming the Beast|10|10|-261|840|130|4|2||Thotar||||
6063|Taming the Beast|10|10|-261|840|8|4|1||Dazalar||||
6064|Taming the Beast|10|10|-261|840|4|4|1||Grif Wildheart||||
6065|The Hunter's Path|10|10|-261|85|32|4|2|1|Kary Thunderhorn||||
6066|The Hunter's Path|10|10|-261|85|32|4|2|1|Sian'dur||||
6067|The Hunter's Path|10|10|-261|85|32|4|2|1|Thotar||||
6068|The Hunter's Path|10|10|-261|85|130|4|2|1|Sian'dur||||
6069|The Hunter's Path|10|10|-261|85|130|4|2|1|Kali Remik||||
6070|The Hunter's Path|10|10|-261|85|130|4|2|1|Kary Thunderhorn||||
6071|The Hunter's Path|10|10|-261|85|8|4|1|1|Jocaste||||
6073|The Hunter's Path|10|10|-261|85|8|4|1|1|Einris Brightspear||||
6074|The Hunter's Path|10|10|-261|85|4|4|1|1|Olmin Burningbeard||||
6075|The Hunter's Path|10|10|-261|85|4|4|1|1|Tristane Shadowstone||||
6076|The Hunter's Path|10|10|-261|85|4|4|1|1|Einris Brightspear||||
6081|Training the Beast|10|10|-261|420|146|4|2|1|Thotar|||6082|
6082|Taming the Beast|10|10|-261|840|130|4|2||Thotar|||6083|
6083|Taming the Beast|10|10|-261|840|130|4|2||Thotar|||6062|
6084|Taming the Beast|10|10|-261|840|4|4|1||Grif Wildheart|||6064|
6085|Taming the Beast|10|10|-261|840|4|4|1||Grif Wildheart|||6084|
6086|Training the Beast|10|10|-261|420|4|4|1|1|Grif Wildheart|||6085|
6087|Taming the Beast|10|10|-261|840|32|4|2||Yaw Sharpmane|||6061|
6088|Taming the Beast|10|10|-261|840|32|4|2||Yaw Sharpmane|||6087|
6089|Training the Beast|10|10|-261|420|32|4|2|1|Yaw Sharpmane|||6088|
6101|Taming the Beast|10|10|-261|840|8|4|1||Dazalar|||6063|
6102|Taming the Beast|10|10|-261|840|8|4|1||Dazalar|||6101|
6103|Training the Beast|10|10|-261|420|8|4|1|1|Dazalar|||6102|
6121|Lessons Anew|14|14|-263|100|4294967304|1024|1|1|Mathrengyl Bearwalker||||
6122|The Principal Source|14|14|-263|740|4294967304|1024|||Dendrite Starblaze|||6121|
6123|Gathering the Cure|14|14|-263|740|4294967304|1024|1|1|Alanndarian Nightsong|||6122|
6124|Curing the Sick|14|14|-263|740|4294967304|1024|1||Alanndarian Nightsong|||6123|
6125|Power over Poison|14|14|-263|980|8|1024||1|Dendrite Starblaze|||6124|
6126|Lessons Anew|14|14|-263|100|32|1024|2|1|Turak Runetotem||||
6127|The Principal Source|14|14|-263|740|32|1024|||Dendrite Starblaze|||6126|
6128|Gathering the Cure|14|14|-263|740|32|1024|2|1|Tonga Runetotem|||6127|
6129|Curing the Sick|14|14|-263|740|32|1024|2||Tonga Runetotem|||6128|
6130|Power over Poison|14|14|-263|980|32|1024||1|Dendrite Starblaze|||6129|
6132|Get Me Out of Here!|39|34|405|2250|||||Melizza Brimbuzzle||||
6133|The Ranger Lord's Behest|60|54|139|6600|8589934770||2|1|Nathanos Blightcaller||||
6134|Ghost-o-plasm Round Up|39|34|405|2250|||||Hornizz Brimbuzzle||||
6135|Duskwing, Oh How I Hate Thee...|60|56|139|6600|8589934770||2|1|Nathanos Blightcaller||||6022,6042,6133
6136|The Corpulent One|60|56|139|6600|8589934770||2|1|Nathanos Blightcaller||||6022,6042,6133
6141|Brother Anton|39|34|405|300|4294967373||1|1|Brother Crowley||||
6142|Clam Bait|35|31|405|2750|8589934770||2|1|Mai'Lahii||||
6143|Other Fish to Fry|36|32|405|2800|8589934770||2|1|Drulzegar Skraghook||||
6144|The Call to Command|60|56|139|660|8589934770||2|1|Nathanos Blightcaller||||6135,6136
6145|The Crimson Courier|60|56|139|6600|8589934770||2|1|Varimathras|||6144|
6146|Nathanos' Ruse|60|56|139|6600|8589934770||2||Nathanos Blightcaller|||6145|
6147|Return to Nathanos|60|56|139|3300|8589934770|||1|Crusader Lord Valdelmar|||6146|
6148|The Scarlet Oracle, Demetria|60|56|139|8300|8589934770||2||Nathanos Blightcaller||STR|6147|
6161|Claim Rackmore's Treasure!|36|30|405|2800||||1|||||
6162|A Husband's Last Battle|51|46|361|4900|8589934770||2|1|Dreka'Sur||||
6163|Ramstein|60|56|2017|6600|8589934770||2|1|Nathanos Blightcaller||||6135,6136
6164|Augustus' Receipt Book|55|50|139|1400||||1|Augustus the Touched||||
6181|A Swift Message|10|10|40|210|1||1||Quartermaster Lewis||||
6182|The First and the Last|60|56|1519|660|4294967373||1|1|Highlord Bolvar Fordragon||||
6183|Honor the Dead|60|56|1519|660|4294967373||1|1|Master Mathias Shaw|||6182|
6184|Flint Shadowmore|60|56|28|4950|4294967373||1|1|Master Mathias Shaw|||6183|
6185|The Eastern Plagues|60|56|139|8300|4294967373||1|1|Flint Shadowmore|||6184|
6186|The Blightcaller Cometh|60|56|1519|6600|4294967373||1|1|Flint Shadowmore|||6185|
6187|Order Must Be Restored|60|56|139|9950|4294967373||1|1|Highlord Bolvar Fordragon|||6186|
6261|Dungar Longdrink|10|10|40|210|1||1||Osric Strang|||6281|
6281|Continue to Stormwind|10|10|40|420|1||1||Thor|||6181|
6282|Harpies Threaten|26|18|406|2100|8589934770||2|1|Maggran Earthbinder||||
6283|Bloodfury Bloodline|26|18|406|2100|8589934770||2|1|Maggran Earthbinder|||6282|
6284|Arachnophobia|21|15|406|1650|8589934770|||1|||||
6285|Return to Lewis|10|10|40|1050|1||1||Dungar Longdrink|||6261|
6301|Cycle of Rebirth|23|17|406|1400|8589934770||2|1|Tammra Windfield||||
6321|Supplying the Sepulcher|10|10|130|210|16||2||Deathguard Podrig||||
6322|Michael Garrett|10|10|130|210|16||2||Gordon Wendham|||6323|
6323|Ride to the Undercity|10|10|130|420|16||2||Karos Razok|||6321|
6324|Return to Podrig|10|10|130|1050|16||2||Michael Garrett|||6322|
6341|The Bounty of Teldrassil|10|10|148|210|8||1||Nessa Shadowsong||||
6342|Flight to Auberdine|10|10|148|420|8||1||Vesprystus|||6341|
6343|Return to Nessa|10|10|148|1050|8||1||Laird|||6342|
6344|Nessa Shadowsong|10|10|1657|210|8||1|1|Mydrannul||||
6361|A Bundle of Hides|10|10|17|210|32||2||Jahan Hawkwing||||
6362|Ride to Thunder Bluff|10|10|17|420|32||2||Devrak|||6361|
6363|Tal the Wind Rider Master|10|10|17|210|32||2||Ahanu|||6362|
6364|Return to Jahan|10|10|17|1050|32||2||Tal|||6363|
6365|Meats to Orgrimmar|10|10|17|210|130||2||Zargh||||
6381|New Life|25|17|406|2000|8589934770||2||Tammra Windfield|||6301|
6382|The Ashenvale Hunt|20|20|17|390|8589934770||2|1|Jorn Skyseer|||882|
6383|The Ashenvale Hunt|20|20|331||8589934770||2|1|Senani Thunderheart||||
6384|Ride to Orgrimmar|10|10|17|420|130||2||Devrak|||6365|
6385|Doras the Wind Rider Master|10|10|17|210|130||2||Innkeeper Gryshka|||6384|
6386|Return to the Crossroads|10|10|17|1050|130||2||Doras|||6385|
6387|Honor Students|10|10|38|210|68||1||Brock Stoneseeker||||
6388|Gryth Thurden|10|10|38|210|68||1||Golnir Bouldertoe|||6391|
6389|A Plague Upon Thee|55|48|28|5650|4294967373|||||||5904|
6390|A Plague Upon Thee|55|48|28|5650|8589934770|||||||5902|
6391|Ride to Ironforge|10|10|38|420|68||1||Thorgrum Borrelson|||6387|
6392|Return to Brock|10|10|38|1050|68||1||Gryth Thurden|||6388|
6393|Elemental War|25|19|406|2000|8589934770||2|1|Tsunaman||||
6394|Thazz'ril's Pick|4|3|363|445|8589934770||2|1|Foreman Thazz'ril|||5441|
6395|Marla's Last Wish|5|3|154|450|8589934770||2|1|Novice Elreth|||376|
6401|Kaya's Alive|18|12|406|1000|8589934770||2|1|Makaba Flathoof|||6523|
6402|Stormwind Rendezvous|60|50|1519|660|4294967373||1|1|Marshal Maxwell|||4322|
6403|The Great Masquerade|60|50|1519|9950|4294967373||1||Reginald Windsor|||6402|
6421|Boulderslide Ravine|18|14|406|1350|8589934770||2|1|Mor'rogal||||
6441|Satyr Horns|26|21|331|2100|8589934770||2|1|Pixel||||
6442|Naga at the Zoram Strand|19|14|331|1450|8589934770||2|1|Marukai||||
6461|Blood Feeders|19|13|406|1450|8589934770||2|1|Xen'Zilla||||
6462|Troll Charm|24|19|331|1950|8589934770||2|1|Mitsuwa||||
6481|Earthen Arise|20|14|406|1550|8589934770||2||Mor'rogal|||6421|
6482|Freedom to Ruul|24|19|331|2400|8589934770||2||Ruul Snowhoof||||
6501|The Dragon's Eye|60|50|1519|6600|4294967373||1||Highlord Bolvar Fordragon|||6403,99435|
6502|Drakefire Amulet|60|50|1583|8300|4294967373|||1|Haleh|||6501|
6503|Ashenvale Outrunners|24|19|331|1950|8589934770||2|1|Kuray'bin||||
6504|The Lost Pages|30|23|331|3650|8589934770||2|1|Gurda Ragescar||||
6521|An Unholy Alliance|36|28|722|4200|8589934770||2|1|Varimathras|||6522|
6522|An Unholy Alliance|36|28|722|3500|8589934770||||||||
6523|Protect Kaya|18|12|406|1350|8589934770||2||Kaya Flathoof||||
6541|Report to Kadrak|19|17|17|145|8589934770||2|1|Thork||||
6542|Report to Kadrak|19|17|406|145|8589934770||2|1|Darn Talongrip||||
6543|The Warsong Reports|19|17|17|1800|8589934770||2||Kadrak||||
6544|Torek's Assault|24|20|331|2400|8589934770||2||Torek||||
6545|Warsong Runner Update|19|17|331||8589934770||2|1|Warsong Runner||||
6546|Warsong Outrider Update|25|17|331||8589934770||2|1|Warsong Outrider||||
6547|Warsong Scout Update|21|17|331||8589934770||2|1|Warsong Scout||||
6548|Avenge My Village|18|12|406|1350|8589934770||2|1|Makaba Flathoof||||
6561|Blackfathom Villainy|27|18|719|1650|8589934770|||1|Argent Guard Thaelrid||||
6562|Trouble in the Deeps|22|17|719|435|8589934770||2|1|Tsunaman||||
6563|The Essence of Aku'Mai|22|17|719|1750|8589934770||2|1|Je'neu Sancrea||||
6564|Allegiance to the Old Gods|22|17|719|1300|8589934770||||||||
6565|Allegiance to the Old Gods|26|17|719|2650|8589934770||2|1|Je'neu Sancrea|||6564|
6566|What the Wind Carries|60|55|1637|660|8589934770||2|1|Thrall|||4974|
6567|The Champion of the Horde|60|55|1637|3300|8589934770||2|1|Thrall|||6566|
6568|The Testament of Rexxar|60|55|405|4950|8589934770||2||Rexxar|||6567|
6569|Oculus Illusions|60|55|1583|6600|8589934770|||1|Myranda the Hag|||6568|
6570|Emberstrife|60|55|15|4950|8589934770||||Myranda the Hag|||6569|
6571|Warsong Supplies|27|22|331|2750|8589934770||2|1|Locke Okarr||||
6581|Warsong Saw Blades|27|22|331||8589934770||2|1|Pixel||||
6582|The Test of Skulls, Scryer|60|55|15|6600|8589934770|||1|Emberstrife|||6570|
6583|The Test of Skulls, Somnus|60|55|15|6600|8589934770|||1|Emberstrife|||6570|
6584|The Test of Skulls, Chronalis|60|55|15|6600|8589934770|||1|Emberstrife|||6570|
6585|The Test of Skulls, Axtroz|60|55|15|6600|8589934770|||1|Emberstrife||||6582,6583,6584
6601|Ascension...|60|55|15|4950|8589934770||||Emberstrife||BRS|6585|
6602|Blood of the Black Dragon Champion|60|55|1583|9950|8589934770||2|1|Rexxar|||6601|
6603|Trouble in Winterspring!|56|52|618|580||||1|Meggi Peppinrocker||||
6604|Enraged Wildkin|59|53|618|640|4294967373|||1|Harlo Wigglesworth||||
6605|A Strange One|54|49|618|540|8589934770|||1|Harlo Wigglesworth||||
6607|Nat Pagle, Angler Extreme|45|35|-101|3900||||1|Nat Pagle||||
6608|You Too Good.|45|35|-101|970|8589934770||2|1|Lumak||||
6609|I Got Nothin' Left!|45|35|-101|970|4294967373||1|1|Grimnur Stonebrand||||
6610|Clamlette Surprise|45|35|-304|3900||||1|Dirge Quikcleave||||
6611|To Gadgetzan You Go!|45|35|-304|970|8589934770||2|1|Zamja||||
6612|I Know A Guy...|45|35|-304|970|4294967373||1|1|Daryl Riknussun||||
6621|King of the Foulweald|26|21|331|2650|8589934770||2||Karang Amakkar|||216|
6622|Triage|45|35|-324|3900|8589934770||2||Doctor Gregory Victor||||
6623|Horde Trauma|45|35|-324|970|8589934770||2|1|Arnok||||
6624|Triage|45|35|-324|3900|4294967373||1||Doctor Gustaf VanHowzen||||
6625|Alliance Trauma|45|35|-324|970|4294967373||1|1|Nissa Firestone||||
6626|A Host of Evil|35|28|722|3450||||1|Myriam Moonsinger||||
6627|Test of Lore|30|25|400|245|8589934770||2|1|Braug Dimspirit|||1154|
6628|Test of Lore|30|25|400|245|8589934770||2|1|Parqual Fintallas|||1160|
6629|Kill Grundig Darkcloud|18|12|406|1350|8589934770||2|1|Makaba Flathoof|||6548|
6641|Vorsha the Lasher|23|20|331|2300|8589934770||2||Muglash||||
6661|Deeprun Rat Roundup|12|10|2257|910|4294967373||1||Monty||||
6662|Me Brother, Nipsy|12|10|2257|90|4294967373||1||Monty|||6661|
6681|The Manor, Ravenholdt|24|24|-162|1950||8|||||||
6701|Syndicate Emblems|60|24|-162|||8||1|Ravenholdt Guard|||6681|
6721|The Hunter's Path|10|10|1537|85|8|4|1|1|Olmin Burningbeard||||
6722|The Hunter's Path|10|10|131|85|8|4|1|1|Grif Wildheart||||
6741|More Booty!|60|51|2597||8589934770||2|1|Smith Regzar|||7224|
6761|The New Frontier|55|54|1657|560|4294967373||1|1|Arch Druid Fandral Staghelm|||1015,1019,1047|
6762|Rabine Saturna|55|54|1657|1400|4294967373||1|1|Mathrengyl Bearwalker|||6761|
6781|More Armor Scraps|60|51|2597||4294967373||1|1|Murgot Deepforge|||7223|
6801|Lokholar the Ice Lord|60|51|2597||8589934770||2|1|Primalist Thurloga||||
6825|Call of Air - Guse's Fleet|60|51|2597||8589934770||2|1|Wing Commander Guse||||
6826|Call of Air - Jeztor's Fleet|60|51|2597||8589934770||2|1|Wing Commander Jeztor||||
6827|Call of Air - Mulverick's Fleet|60|51|2597||8589934770||2|1|Wing Commander Mulverick||||
6844|Umber, Archivist|57|54|1377|3000|||||Layo Starstrike|||1126|
6845|Uncovering Past Secrets|57|54|493|7550||||1|Umber|||6844|
6846|Begin the Attack!|60|51|2597||4294967373||1|1|Field Marshal Teravaine||||
6881|Ivus the Forest Lord|60|51|2597||4294967373||1|1|Arch Druid Renferal||||
6921|Amongst the Ruins|27|21|719|2750|8589934770||2|1|Je'neu Sancrea||||
6922|Baron Aquanis|30|21|719|3050|8589934770||||||||
6941|Call of Air - Vipore's Fleet|60|51|2597||4294967373||1|1|Wing Commander Vipore||||
6942|Call of Air - Slidore's Fleet|60|51|2597||4294967373||1|1|Wing Commander Slidore||||
6943|Call of Air - Ichman's Fleet|60|51|2597||4294967373||1|1|Wing Commander Ichman||||
6981|The Glowing Shard|26|15|718|2650|||||||||
6982|Coldtooth Supplies|55|51|2597||4294967373||1|1|Stormpike Quartermaster||||
6985|Irondeep Supplies|55|51|2597||8589934770||2|1|Frostwolf Quartermaster||||
7001|Empty Stables|60|51|2597||8589934770||2||Frostwolf Stable Master||||
7002|Ram Hide Harnesses|60|51|2597||8589934770||2|1|Frostwolf Wolf Rider Commander||||
7003|Zapped Giants|48|45|357|4400|||||Zorbin Fandazzle||||
7026|Ram Riding Harnesses|60|51|2597||4294967373||1|1|Stormpike Ram Rider Commander||||
7027|Empty Stables|60|51|2597||4294967373||1||Stormpike Stable Master||||
7028|Twisted Evils|47|41|2100|5250||||1|Willow||||
7029|Vyletongue Corruption|47|41|2100|5250|8589934770||2||Vark Battlescar||||
7041|Vyletongue Corruption|47|41|2100|5250|4294967373||1||Talendria||||
7044|Legends of Maraudon|49|41|2100|3400||||1|Cavindra||||
7046|The Scepter of Celebras|49|41|2100|5700|||||Celebras the Redeemed|||7044|
7064|Corruption of Earth and Seed|51|45|2100|6100|8589934770|||1|Selendra||||
7065|Corruption of Earth and Seed|51|45|2100|6100|4294967373|||1|Keeper Marandis||||
7066|Seed of Life|51|45|2100|6100|||||Zaetar's Spirit||||
7067|The Pariah's Instructions|48|39|2100|5450|||||Centaur Pariah||||
7068|Shadowshard Fragments|42|39|2100|3450|8589934770||2|1|Uthel'nay||||
7070|Shadowshard Fragments|42|39|2100|3450|4294967373||1|1|Archmage Tervosh||||
7081|Alterac Valley Graveyards|60|51|2597|6600|4294967373||1|1|Sergeant Durgen Stormpike||||
7082|The Graveyards of Alterac|60|51|2597|6600|8589934770||2|1|Corporal Teeka Bloodsnarl||||
7101|Towers and Bunkers|60|51|2597|6600|8589934770||2|1|Corporal Teeka Bloodsnarl||||
7102|Towers and Bunkers|60|51|2597|6600|4294967373||1|1|Sergeant Durgen Stormpike||||
7121|The Quartermaster|60|51|2597|660|4294967373|||1|Mountaineer Boombellow||||
7122|Capture a Mine|60|51|2597|6600|4294967373||1|1|Sergeant Durgen Stormpike||||
7123|Speak with our Quartermaster|60|51|2597|660|8589934770||2|1|Jotek||||
7124|Capture a Mine|60|51|2597|6600|8589934770||2|1|Corporal Teeka Bloodsnarl||||
7141|The Battle of Alterac|60|58|2597|9950|4294967373||1|1|Prospector Stonehewer||||
7142|The Battle for Alterac|60|58|2597|9950|8589934770||2|1|Voggah Deathgrip||||
7161|Proving Grounds|60|51|2597|6600|8589934770||2|1|Warmaster Laggrond||||
7162|Proving Grounds|60|51|2597|6600|4294967373||1|1|Lieutenant Haggerdin||||
7163|Rise and Be Recognized|60|51|2597|6600|8589934770||2|1|Warmaster Laggrond|||7161|
7164|Honored Amongst the Clan|60|51|2597|6600|8589934770||2|1|Warmaster Laggrond|||7163|
7165|Earned Reverence|60|51|2597|8300|8589934770||2|1|Warmaster Laggrond|||7164|
7166|Legendary Heroes|60|51|2597|9950|8589934770||2|1|Warmaster Laggrond|||7165|
7167|The Eye of Command|60|51|2597|9950|8589934770||2|1|Warmaster Laggrond|||7166|
7168|Rise and Be Recognized|60|51|2597|6600|4294967373||1|1|Lieutenant Haggerdin|||7162|
7169|Honored Amongst the Guard|60|51|2597|6600|4294967373||1|1|Lieutenant Haggerdin|||7168|
7170|Earned Reverence|60|51|2597|8300|4294967373||1|1|Lieutenant Haggerdin|||7169|
7171|Legendary Heroes|60|51|2597|9950|4294967373||1|1|Lieutenant Haggerdin|||7170|
7172|The Eye of Command|60|51|2597|9950|4294967373||1|1|Lieutenant Haggerdin|||7171|
7181|The Legend of Korrak|60|51|2597|9950|8589934770||||||||
7201|The Last Element|54|48|1584|5450|8589934770||2|1|Shadowmage Vivian Lagrave|||3906|
7202|Korrak the Bloodrager|60|51|2597|9950|4294967373||||||||
7223|Armor Scraps|60|51|2597|6600|4294967373||1|1|Murgot Deepforge||||
7224|Enemy Booty|60|51|2597|6600|8589934770||2|1|Smith Regzar||||
7241|In Defense of Frostwolf|60|51|2597|6600|8589934770||2|1|Frostwolf Ambassador Rokhstrom||||
7261|The Sovereign Imperative|60|51|2597|6600|4294967373||1|1|Lieutenant Rotimer||||
7281|Brotherly Love|60|51|2597|6600|8589934770||2|1|Commander Louis Philips||||
7282|Brotherly Love|60|51|2597|6600|4294967373||1|1|Commander Karl Philips||||
7301|Fallen Sky Lords|60|51|2597|6600|4294967373||1|1|Commander Duffy||||
7302|Fallen Sky Lords|60|51|2597|6600|8589934770||2|1|Commander Mulfort||||
7321|Soothing Turtle Bisque|31|28|-304|2500|8589934770||2|1|Christoph Jeffcoat||||
7341|A Fair Trade|60|52|1637||8589934770||2|1|Bounty Hunter Kolark||||
7342|Arrows Are For Sissies|60|52|1537||4294967373||1|1|Artilleryman Sheldonore||||
7361|Favor Amongst the Darkspear|60|51|2597|9950|8589934770|||1|||||
7362|Ally of the Tauren|60|51|2597|9950|8589934770|||1|||||
7363|The Human Condition|60|51|2597|9950|8589934770|||1|||||
7366|The Archbishop's Mercy|60|51|2597|9950|4294967373|||1|||||
7381|The Return of Korrak|60|51|2597||8589934770||||||||
7382|Korrak the Everliving|60|51|2597||4294967373||||||||
7383|Crown of the Earth|11|1|141|660|4294967373||1||Corithras Moonrage|||933|
7385|A Gallon of Blood|60|51|2597||8589934770||2|1|Primalist Thurloga||||
7386|Crystal Cluster|60|51|2597||4294967373||1|1|Arch Druid Renferal||||
7424|What the Hoof?|60|55|2597||4294967373|||1|||||
7429|Free Knot!|60|57|2557|||||1|Knot Thimblejack|||5525|
7441|Pusillin and the Elder Azj'Tordin|58|54|2557|7750||||1|Azj'Tordin||||
7461|The Madness Within|60|56|2557|9950||||1|Shen'dralar Ancient||||
7463|Arcane Refreshment|60|60|-161|6600||128||1|Lorekeeper Lydros||DIRE||
7481|Elven Legends|60|54|2557|8300|8589934770||2|1|Sage Korolusk||||
7482|Elven Legends|60|54|2557|8300|4294967373||1|1|Scholar Runethorn||||
7483|Libram of Rapidity|60|54|2557|3300||||1|Lorekeeper Lydros|||7481,7482|
7484|Libram of Focus|60|54|2557|3300||||1|Lorekeeper Lydros|||7481,7482|
7485|Libram of Protection|60|54|2557|3300||||1|Lorekeeper Lydros|||7481,7482|
7488|Lethtendris's Web|57|54|2557|7550|4294967373||1|1|Latronicus Moonspear||||
7489|Lethtendris's Web|57|54|2557|7550|8589934770||2|1|Talo Thornhoof||||
7490|Victory for the Horde|60|60|1637|9950|8589934770|||||||6602|
7491|For All To See|60|60|1637|9950|8589934770||2|1|Thrall|||7490|
7492|Camp Mojache|57|54|2557|1500|8589934770||2|1|Harbinger Balthazad||||
7493|The Journey Has Just Begun|60|60|1637||8589934770||2|1|Overlord Runthak|||7491|
7494|Feathermoon Stronghold|57|54|2557|1500|4294967373||1|1|Crier Goodman||||
7495|Victory for the Alliance|60|60|1519|9950|4294967373|||||||6502|
7496|Celebrating Good Times|60|60|1519|9950|4294967373||1||Highlord Bolvar Fordragon|||7495|
7497|The Journey Has Just Begun|60|60|1519||4294967373||1|1|Major Mattingly|||7496|
7498|Garona: A Study on Stealth and Treachery|60|54|2557|6600||8|||||||
7499|Codex of Defense|60|54|2557|6600||1|||||||
7500|The Arcanist's Cookbook|60|54|2557|6600||128|||||||
7501|The Light and How To Swing It|60|54|2557|6600||2|||||||
7502|Harnessing Shadows|60|54|2557|6600||256|||||||
7503|The Greatest Race of Hunters|60|54|2557|6600||4|||||||
7504|Holy Bologna: What the Light Won't Tell You|60|54|2557|6600||16|||||||
7505|Frost Shock and You|60|54|2557|6600||64|||||||
7506|The Emerald Dream...|60|54|2557|6600||1024|||||||
7507|Nostro's Compendium|60|60|2557|6600||3|||||||
7508|The Forging of Quel'Serrar|60|60|2557|6600||3||||||7507|
7509|The Forging of Quel'Serrar|60|60|2159|9950||3|||Lorekeeper Lydros|||7508|
7541|Service to the Horde|40|30|15|1950|8589934770||2|1|Zor Lonetree|||1262|
7562|Mor'zul Bloodbringer|58|60|-61|620||256|||Spackle Thornberry|Martha Strain|||
7563|Rage of Blood|58|60|-61|7750||256||1|Mor'zul Bloodbringer||||
7564|Wildeyes|58|60|-61|3100||256|||Mor'zul Bloodbringer|||7563|
7581|The Prison's Bindings|60|60|-61|6600||256||1|Daio the Decrepit||DIRE||
7582|The Prison's Casing|60|60|-61|6600||256||1|Daio the Decrepit||||
7583|Suppression|60|60|-61|6600||256|||Daio the Decrepit||||7581,7582
7601|What Niby Commands|50|50|-61|||256||1|Niby the Almighty||||
7602|Flawless Fel Essence|55|50|-61|5650||256||1|Impsy|||7601|
7603|Kroshius' Infernal Core|55|50|-61|7050||256|||Impsy|||7602|
7623|Lord Banehollow|58|60|-61|6200||256|||Gorzeeki Wildeyes||||
7624|Ulathek the Traitor|58|60|-61|6200||256|||Lord Banehollow|||7623|
7625|Xorothian Stardust|60|60|-61|6600||256|||Lord Banehollow|||7624|
7626|Bell of Dethmoora|60|60|-61|6600||256|||Mor'zul Bloodbringer|||7564|
7627|Wheel of the Black March|60|60|-61|6600||256|||Mor'zul Bloodbringer|||7564|
7628|Doomsday Candle|60|60|-61|6600||256|||Mor'zul Bloodbringer|||7564|
7629|Imp Delivery|60|60|-61|6600||256|||Gorzeeki Wildeyes||SCH|7625|
7630|Arcanite|60|60|-61|6600||256|||Gorzeeki Wildeyes||||7626,7627,7628
7631|Dreadsteed of Xoroth|60|60|-61|6600||256|||Mor'zul Bloodbringer||||7629,7630
7637|Emphasis on Sacrifice|60|60|-141|660|5|2|1||Lord Grayson Shadowbreaker|||7638|
7638|Lord Grayson Shadowbreaker|60|60|-141|660|5|2|1||Duthorian Rall||||
7639|To Show Due Judgment|60|60|-141|660|5|2|1||High Priest Rohan|||7637|
7640|Exorcising Terrordale|60|60|-141|6600|5|2|1||Lord Grayson Shadowbreaker|||7639|
7641|The Work of Grimand Elmore|60|60|-141|660|5|2|1||Lord Grayson Shadowbreaker|||7640|
7642|Collection of Goods|60|60|-141|1650|5|2|1||Grimand Elmore||STR|7641|
7643|Ancient Equine Spirit|60|60|-141|4950|5|2|1||Lord Grayson Shadowbreaker||DIRE||7648
7644|Blessed Arcanite Barding|60|60|-141||5|2|||Ancient Equine Spirit|||7643|
7645|Manna-Enriched Horse Feed|60|60|-141|660|5|2|1||Merideth Carlson||||
7646|The Divination Scryer|60|60|-141|3300|5|2|1||Lord Grayson Shadowbreaker|||7644|
7647|Judgment and Redemption|60|60|-141|9950|5|2|1||Lord Grayson Shadowbreaker||SCH|7646|
7648|Grimand's Finest Work|60|60|-141|6600|5|2|1||Grimand Elmore|||7642|
7649|Enchanted Thorium Platemail: Volume I|60|60|-121|6600|||||||||
7650|Enchanted Thorium Platemail: Volume II|60|60|-121|9950|||||||||
7651|Enchanted Thorium Platemail: Volume III|60|55|-121|9950|||||||||
7652|A Blue Light Bargain|60|50|-121||||||Derotain Mudsipper||||
7653|Imperial Plate Belt|60|50|-121||||||Derotain Mudsipper|||7652|
7654|Imperial Plate Boots|60|50|-121||||||Derotain Mudsipper|||7652|
7655|Imperial Plate Bracer|60|50|-121||||||Derotain Mudsipper|||7652|
7656|Imperial Plate Chest|60|50|-121||||||Derotain Mudsipper|||7652|
7657|Imperial Plate Helm|60|50|-121||||||Derotain Mudsipper|||7652|
7658|Imperial Plate Leggings|60|50|-121||||||Derotain Mudsipper|||7652|
7659|Imperial Plate Shoulders|60|50|-121||||||Derotain Mudsipper|||7652|
7666|Again Into the Great Ossuary|60|60|-141||5|2|1||Lord Grayson Shadowbreaker|||7647|
7667|Material Assistance|60|58|-82|4950|8589934770|64|2||Sagorne Creststrider||||
7669|Again Into the Great Ossuary|60|58|-82||8589934770|64|2||Sagorne Creststrider|||7668,8258|
7670|Lord Grayson Shadowbreaker|60|60|-141||4294967373|2|1||Brandur Ironhammer||||
7701|WANTED: Overseer Maltorius|50|45|51|4700||||1|||||
7703|Unfinished Gordok Business|60|56|2557|8300|||||Captain Kromcrush||||
7721|Fuel for the Zapping|48|45|357|4400||||1|Zorbin Fandazzle||||
7722|What the Flux?|50|45|51|4700||||1|Master Smith Burninate||||
7723|Curse These Fat Fingers|49|45|51|4550||||1|Hansel Heavyhands||||
7724|Fiery Menace!|49|45|51|4550||||1|Hansel Heavyhands||||
7725|Again With the Zapped Giants|55|45|357|560|||||Zorbin Fandazzle|||7003|
7726|Refuel for the Zapping|55|45|357|560|||||Zorbin Fandazzle|||7721|
7727|Incendosaurs? Whateverosaur is More Like It|49|45|51|4550||||1|Hansel Heavyhands||||
7728|STOLEN: Smithing Tuyere and Lookout's Spyglass|48|45|51|4400||||1|||||
7729|JOB OPPORTUNITY: Culling the Competition|48|45|51|4400||||1|||||
7730|Zukk'ash Infestation|45|39|357|3900|8589934770||2|1|Hadoken Swiftstrider|||2903|
7731|Stinglasher|47|39|357|4200|8589934770||2|1|Hadoken Swiftstrider|||2903|
7732|Zukk'ash Report|48|39|357|4400|8589934770||2||Hadoken Swiftstrider||||7730,7731
7733|Improved Quality|48|40|357|4400|4294967373||1|1|Pratt McGrubben|||2821|
7734|Improved Quality|48|40|357|4400|8589934770||2|1|Jangdor Swiftstrider|||2822|
7735|Pristine Yeti Hide|48|40|357|2200|4294967373|||||||2821|
7738|Perfect Yeti Hide|48|40|357|440|8589934770|||||||2822|
7790|River Ends|57|53|139|600|||||Fallen Skyborne||||
7791|A Donation of Wool|60|12|1519|660|4294967373||1||Clavicus Knavingham||||
7792|A Donation of Wool|60|12|1657|660|4294967373||1||Raedon Duskstriker||||
7793|A Donation of Silk|60|26|1519|1650|4294967373||1||Clavicus Knavingham||||
7794|A Donation of Mageweave|60|40|1519|3300|4294967373||1||Clavicus Knavingham||||
7795|A Donation of Runecloth|60|50|1519|6600|4294967373||1||Clavicus Knavingham||||7791,7793,7794
7796|Additional Runecloth|60|50|1519||4294967373||1||Clavicus Knavingham|||7795|
7798|A Donation of Silk|60|26|1657|1650|4294967373||1||Raedon Duskstriker||||
7799|A Donation of Mageweave|60|40|1657|3300|4294967373||1||Raedon Duskstriker||||
7800|A Donation of Runecloth|60|50|1657|6600|4294967373||1||Raedon Duskstriker||||7792,7798,7799
7801|Additional Runecloth|60|50|1657||4294967373||1||Raedon Duskstriker|||7800|
7802|A Donation of Wool|60|12|1537|660|4294967373||1||Mistina Steelshield||||
7803|A Donation of Silk|60|26|1537|1650|4294967373||1||Mistina Steelshield||||
7804|A Donation of Mageweave|60|40|1537|3300|4294967373||1||Mistina Steelshield||||
7805|A Donation of Runecloth|60|50|1537|6600|4294967373||1||Mistina Steelshield||||7802,7803,7804
7806|Additional Runecloth|60|50|1537||4294967373||1||Mistina Steelshield|||7805|
7807|A Donation of Wool|60|12|1537|660|4294967373||1||Bubulo Acerbus||||
7808|A Donation of Silk|60|26|1537|1650|4294967373||1||Bubulo Acerbus||||
7809|A Donation of Mageweave|60|40|1537|3300|4294967373||1||Bubulo Acerbus||||
7810|Arena Master|55|1|33|560|||||||||
7811|A Donation of Runecloth|60|50|1537|6600|4294967373||1||Bubulo Acerbus||||7807,7808,7809
7812|Additional Runecloth|60|50|1537||4294967373||1||Bubulo Acerbus|||7811|
7813|A Donation of Wool|60|12|1497|660|8589934770||2||Ralston Farnsley||||
7814|A Donation of Silk|60|26|1497|1650|8589934770||2||Ralston Farnsley||||
7815|Snapjaws, Mon!|50|44|47|4700|8589934770||2|1|Katoom the Angler||||
7816|Gammerita, Mon!|48|44|47|4400|8589934770||2|1|Katoom the Angler||||
7817|A Donation of Mageweave|60|40|1497|3300|8589934770||2||Ralston Farnsley||||
7818|A Donation of Runecloth|60|50|1497|6600|8589934770||2||Ralston Farnsley||||7813,7814,7817
7819|Additional Runecloth|60|50|1497||8589934770||2||Ralston Farnsley|||7818|
7820|A Donation of Wool|60|12|1638|660|8589934770||2||Rumstag Proudstrider||||
7821|A Donation of Silk|60|26|1638|1650|8589934770||2||Rumstag Proudstrider||||
7822|A Donation of Mageweave|60|40|1638|3300|8589934770||2||Rumstag Proudstrider||||
7823|A Donation of Runecloth|60|50|1638|6600|8589934770||2||Rumstag Proudstrider||||7820,7821,7822
7824|A Donation of Runecloth|60|50|1637|6600|8589934770||2||Rashona Straglash||||7826,7827,7831
7825|Additional Runecloth|60|50|1638||8589934770||2||Rumstag Proudstrider|||7823|
7826|A Donation of Wool|60|12|1637|660|8589934770||2||Rashona Straglash||||
7827|A Donation of Silk|60|26|1637|1650|8589934770||2||Rashona Straglash||||
7828|Stalking the Stalkers|48|44|47|4400|8589934770||2|1|Huntsman Markhor||||
7829|Hunt the Savages|48|44|47|4400|8589934770||2|1|Huntsman Markhor||||
7830|Avenging the Fallen|48|44|47|4400|8589934770||2|1|Huntsman Markhor||||
7831|A Donation of Mageweave|60|40|1637|3300|8589934770||2||Rashona Straglash||||
7832|Additional Runecloth|60|50|1637||8589934770||2||Rashona Straglash|||7824|
7833|A Donation of Wool|60|12|1637|660|8589934770||2||Vehena||||
7834|A Donation of Silk|60|26|1637|1650|8589934770||2||Vehena||||
7835|A Donation of Mageweave|60|40|1637|3300|8589934770||2||Vehena||||
7836|A Donation of Runecloth|60|50|1637|6600|8589934770||2||Vehena||||7833,7834,7835
7837|Additional Runecloth|60|50|1637||8589934770||2||Vehena|||7836|
7838|Arena Grandmaster|55|1|33|||||1|Short John Mithril|||7810|
7839|Vilebranch Hooligans|48|44|47|4400|8589934770||2|1|Smith Slagtree||||
7840|Lard Lost His Lunch|49|44|47|4550|8589934770||2|1|Lard||||
7841|Message to the Wildhammer|48|44|47|4400|8589934770||2|1|Otho Moji'ko||||
7842|Another Message to the Wildhammer|48|44|47|5450|8589934770||2||Otho Moji'ko|||7841|
7843|The Final Message to the Wildhammer|50|44|47|5900|8589934770||2||Otho Moji'ko|||7842|
7844|Cannibalistic Cousins|48|44|47|4400|8589934770||2|1|Mystic Yayo'jin||||
7845|Kidnapped Elder Torntusk!|51|46|47|4900|8589934770||2|1|Primal Torntusk||||
7846|Recover the Key!|51|46|47|6100|8589934770||2||Elder Torntusk|||7845|
7847|Return to Primal Torntusk|51|46|47|4900|8589934770||2||Elder Torntusk|||7846|
7849|Separation Anxiety|50|46|47|5900|8589934770||2|1|Huntsman Markhor||||
7850|Dark Vessels|50|46|47|5900|8589934770||2|1|Primal Torntusk||||
7861|WANTED: Vile Priestess Hexx and Her Minions|51|46|47|6100|8589934770|||1|||||
7862|Job Opening: Guard Captain of Revantusk Village|51|46|47|6100|8589934770|||1|||||
]==],
[==[
7863|Sentinel Basic Care Package|34|25|3277|270|4294967373||1||Illiyana Moonblaze||||
7864|Sentinel Standard Care Package|44|35|3277|375|4294967373||1||Illiyana Moonblaze||||
7865|Sentinel Advanced Care Package|60|45|3277|660|4294967373||1||Illiyana Moonblaze||||
7866|Outrider Basic Care Package|34|25|3277|270|8589934770||2||Kelm Hargunth||||
7867|Outrider Standard Care Package|44|35|3277|375|8589934770||2||Kelm Hargunth||||
7868|Outrider Advanced Care Package|60|45|3277|660|8589934770||2||Kelm Hargunth||||
7877|The Treasure of the Shen'dralar|60|56|2557|660||||1|Shen'dralar Ancient|||7461|
7907|Darkmoon Beast Deck|55|1|-364|560|||||||||
7927|Darkmoon Portals Deck|55|1|-364|560|||||||||
7928|Darkmoon Warlords Deck|55|1|-364|560|||||||||
7929|Darkmoon Elementals Deck|55|1|-364|560|||||||||
8105|The Battle for Arathi Basin!|55|50|3358|5650|4294967373||1|1|Field Marshal Oslight||||
8114|Control Four Bases|60|60|3358|9950|4294967373||1|1|Field Marshal Oslight|||8105|
8115|Control Five Bases|60|60|3358|9950|4294967373||1|1|Field Marshal Oslight||||
8120|The Battle for Arathi Basin!|55|50|3358|5650|8589934770||2|1|Deathmaster Dwire||||
8121|Take Four Bases|60|60|3358|9950|8589934770||2|1|Deathmaster Dwire||||
8122|Take Five Bases|60|60|3358|9950|8589934770||2|1|Deathmaster Dwire||||
8151|The Hunter's Charm|52|50|-261|510||4|||Dorion|Holt Thunderhorn|||
8152|Rapid Escape|57|53|139|3000||||||||7790|
8153|Courser Antlers|52|50|-261|5100||4|||Ogtinc|||8151|
8166|The Battle for Arathi Basin!|45|40|3358|3900|4294967373||1|1|Field Marshal Oslight||||
8167|The Battle for Arathi Basin!|35|30|3358|2750|4294967373||1|1|Field Marshal Oslight||||
8168|The Battle for Arathi Basin!|25|20|3358|2000|4294967373||1|1|Field Marshal Oslight||||
8169|The Battle for Arathi Basin!|45|40|3358|3900|8589934770||2|1|Deathmaster Dwire||||
8170|The Battle for Arathi Basin!|35|30|3358|2750|8589934770||2|1|Deathmaster Dwire||||
8171|The Battle for Arathi Basin!|25|20|3358|2000|8589934770||2|1|Deathmaster Dwire||||
8181|Confront Yeh'kinya|58|40|19|6200||||1|Prospector Ironboot|||4788|
8182|The Hand of Rastakhan|58|40|440|9300||||1|Prospector Ironboot|||8181|
8193|Master Angler|60|1|-101||||||Riggle Bassbait||||
8194|Apprentice Angler|60|1|-101||||||Jang||||
8221|Rare Fish - Keefer's Angelfish|60|1|-101||||||Fishbot 5000||||
8224|Rare Fish - Dezian Queenfish|60|1|-101||||||Fishbot 5000||||
8225|Rare Fish - Brownell's Blue Striped Racer|60|1|-101||||||Fishbot 5000||||
8228|Could I get a Fishing Flier?|60|35|-101||8589934770||2|1|Grinkle||||
8229|Could I get a Fishing Flier?|60|35|-101||4294967373||1|1|Barrus||||
8231|Wavethrashing|52|50|-261|5100||4|||Ogtinc|||8153|
8232|The Green Drake|52|50|-261|6350||4|||Ogtinc|||8231|
8233|A Simple Request|52|50|-162|510||8|||Osborne the Night Man|Ormok|||
8234|Sealed Azure Bag|52|50|-162|5100||8||1|Lord Jorach Ravenholdt||||
8235|Encoded Fragments|52|50|-162|5100||8|||Archmage Xylem|||8234|
8236|The Azure Key|52|50|-162|6350||8|||Archmage Xylem|||8235|
8249|Junkboxes Needed|60|50|36|||||1|Fahrad||||
8250|Magecraft|52|50|-161|510||128|||Maginor Dumas|Archmage Shymm|||
8251|Magic Dust|52|50|-161|5100||128|||Archmage Xylem||||
8252|The Siren's Coral|52|50|-161|5100||128|||Archmage Xylem|||8251|
8253|Destroy Morphaz|52|50|-161|6350||128|||Archmage Xylem|||8252|
8254|Cenarion Aid|52|50|-262|510||16||1|Brother Joshua|Malakai Cross|||
8255|Of Coursers We Know|52|50|-262|5100||16||1|Ogtinc||||
8256|The Ichor of Undeath|52|50|-262|5100||16|||Ogtinc|||8255|
8257|Blood of Morphaz|52|50|-262|6350||16|||Ogtinc||ST|8256|
8258|The Darkreaver Menace|60|60|-82|9950|8589934770|64|2||Sagorne Creststrider||SCH|7667|
8260|Arathor Basic Care Package|34|25|3358|270|4294967373||1||Samuel Hawke||||
8261|Arathor Standard Care Package|44|35|3358|375|4294967373||1||Samuel Hawke||||
8262|Arathor Advanced Care Package|60|45|3358|660|4294967373||1||Samuel Hawke||||
8263|Defiler's Basic Care Package|34|25|3358|270|8589934770||2||Rutherford Twing||||
8264|Defiler's Standard Care Package|44|35|3358|375|8589934770||2||Rutherford Twing||||
8265|Defiler's Advanced Care Package|60|45|3358|660|8589934770||2||Rutherford Twing||||
8271|Hero of the Stormpike|60|51|2597|660|4294967373||1||Prospector Stonehewer|||7141|
8272|Hero of the Frostwolf|60|51|2597|660|8589934770||2||Voggah Deathgrip|||7142|
8273|Oran's Gratitude|47|42|47|4200|8589934770||2||Oran Snakewrithe|||2782|
8275|Taking Back Silithus|55|54|1537|2800|4294967373|||1|Cenarion Emissary Jademoon||||
8276|Taking Back Silithus|55|54|1637|2800|8589934770|||1|Cenarion Emissary Blackhoof||||
8277|Deadly Desert Venom|55|54|1377|5650||||1|Beetix Ficklespragg||||
8278|Noggle's Last Hope|57|54|1377|6000||||1|Beetix Ficklespragg|||8277|
8279|The Twilight Lexicon|60|54|1377|8300||||1|Hermit Ortell|||8285|
8280|Securing the Supply Lines|55|54|1377|5650||||1|Windcaller Proudhorn||||
8281|Stepping Up Security|57|54|1377|6000||||1|Windcaller Proudhorn|||8280|
8282|Noggle's Lost Satchel|58|54|1377|6200||||1|Noggle Ficklespragg|||8278|
8283|WANTED: Deathclasp, Terror of the Sands|59|54|1377|8050||||1|||||
8284|The Twilight Mystery|58|54|1377|6200||||1|Geologist Larksbane||||
8285|The Deserter|59|54|1377|4800|||||Geologist Larksbane|||8284|
8287|A Terrible Purpose|60|54|1377|6600|||||Hermit Ortell|||8279|
8304|Dearest Natalia|60|58|1377|6600||||1|Commander Mar'alith||||
8306|Into The Maw of Madness|60|58|1377|9950|||||Commander Mar'alith|||8304|
8307|Desert Recipe|57|54|-304|3000|||||Calandrath||||
8308|Brann Bronzebeard's Lost Letter|60|58|1377|8300|||||||||
8309|Glyph Chasing|60|58|1377|8300|||||Rutgar Glyphshaper|||8304|
8310|Breaking the Code|60|58|1377|8300||||1|Frankal Stonebridge|||8304|
8313|Sharing the Knowledge|57|54|-304|6000||||||||8307|
8314|Unraveling the Mystery|60|58|1377|4950|||||Rutgar Glyphshaper||||8309,8310
8315|The Calling|60|58|1377|9950|||||Geologist Larksbane|||8314|
8316|Armaments of War|60|58|1377|6600||1|||Geologist Larksbane|||8315|
8317|Kitchen Assistance|57|54|-304|3000|||||Calandrath|||8313|
8318|Secret Communication|60|57|1377|6600||||1|Bor Wildmane||||
8320|Twilight Geolords|60|60|1377|6600||||1|Huum Wildmane||||
8321|Vyral the Vile|60|60|1377|6600||||1|Huum Wildmane|||8320|
8323|True Believers|59|54|1377|6400||||1|Hermit Ortell|||8279|
8324|Still Believing|59|54|1377|||||1|Hermit Ortell|||8323|
8331|Aurel Goldleaf|60|60|1377|660|||||Huum Wildmane||||
8332|Dukes of the Council|60|60|1377|6600||||1|Aurel Goldleaf||||
8365|Pirate Hats Ahoy!|45|40|440|3900||||1|Haughty Modiste||||
8366|Southsea Shakedown|45|40|440|3900||||1|Security Chief Bilgewhizzle||||
8367|For Great Honor|60|51|1637|8300|8589934770||2|1|Horde Warbringer||||
8368|Battle of Warsong Gulch|19|10|3277|730|8589934770||2|1|Horde Warbringer||||
8369|Invaders of Alterac Valley|60|51|2597|8300|8589934770||2|1|Horde Warbringer||||
8370|Conquering Arathi Basin|29|20|3358|2350|8589934770||2|1|Horde Warbringer||||
8371|Concerted Efforts|60|51|1537|8300|4294967373||1|1|Alliance Brigadier General||||
8372|Fight for Warsong Gulch|19|10|3277|1450|4294967373||1|1|Alliance Brigadier General||||
8374|Claiming Arathi Basin|29|20|3358|2350|4294967373||1|1|Alliance Brigadier General||||
8375|Remember Alterac Valley!|60|51|2597|8300|4294967373||1|1|Alliance Brigadier General||||
8376|Armaments of War|60|58|1377|6600||2|||Geologist Larksbane|||8315|
8377|Armaments of War|60|58|1377|6600||4|||Geologist Larksbane|||8315|
8378|Armaments of War|60|58|1377|6600||8|||Geologist Larksbane|||8315|
8379|Armaments of War|60|58|1377|6600||16|||Geologist Larksbane|||8315|
8380|Armaments of War|60|58|1377|6600||64|||Geologist Larksbane|||8315|
8381|Armaments of War|60|58|1377|6600||384||1|Geologist Larksbane|||8315|
8382|Armaments of War|60|58|1377|6600||1024|||Geologist Larksbane|||8315|
8383|Remember Alterac Valley!|60|51|2597||4294967373||1|1|Alliance Brigadier General|||8375|
8384|Claiming Arathi Basin|29|20|3358|1200|4294967373||1|1|Alliance Brigadier General|||8374|
8385|Concerted Efforts|60|51|1537|6600|4294967373||1|1|Alliance Brigadier General|||8371|
8386|Fight for Warsong Gulch|19|10|3277|730|4294967373||1|1|Alliance Brigadier General|||8372|
8387|Invaders of Alterac Valley|60|51|2597||8589934770||2|1|Horde Warbringer|||8369|
8388|For Great Honor|60|51|1637||8589934770||2|1|Horde Warbringer|||8367|
8389|Battle of Warsong Gulch|19|10|3277|730|8589934770||2|1|Horde Warbringer|||8368|
8390|Conquering Arathi Basin|29|20|3358|1200|8589934770||2|1|Horde Warbringer|||8370|
8391|Claiming Arathi Basin|39|30|3358|1500|4294967373||1|1|Alliance Brigadier General|||8374,8393|
8392|Claiming Arathi Basin|49|40|3358|2250|4294967373||1|1|Alliance Brigadier General|||8374,8393,8394|
8393|Claiming Arathi Basin|39|30|3358|3000|4294967373||1|1|Alliance Brigadier General||||
8394|Claiming Arathi Basin|49|40|3358|4550|4294967373||1|1|Alliance Brigadier General||||
8395|Claiming Arathi Basin|59|50|3358|6400|4294967373||1|1|Alliance Brigadier General||||
8396|Claiming Arathi Basin|60|60|3358|6600|4294967373||1|1|Alliance Brigadier General||||
8397|Claiming Arathi Basin|59|50|3358|3200|4294967373||1|1|Alliance Brigadier General|||8374,8393,8394,8395|
8398|Claiming Arathi Basin|60|60|3358|3300|4294967373||1|1|Alliance Brigadier General|||8374,8393,8394,8395,8396|
8399|Fight for Warsong Gulch|29|20|3277|2350|4294967373||1|1|Alliance Brigadier General||||
8400|Fight for Warsong Gulch|39|30|3277|3000|4294967373||1|1|Alliance Brigadier General||||
8401|Fight for Warsong Gulch|49|40|3277|4550|4294967373||1|1|Alliance Brigadier General||||
8402|Fight for Warsong Gulch|59|50|3277|6400|4294967373||1|1|Alliance Brigadier General||||
8403|Fight for Warsong Gulch|60|60|3277|6600|4294967373||1|1|Alliance Brigadier General||||
8404|Fight for Warsong Gulch|29|20|3277|1200|4294967373||1|1|Alliance Brigadier General|||8372,8399|
8405|Fight for Warsong Gulch|39|30|3277|1500|4294967373||1|1|Alliance Brigadier General|||8372,8399,8400|
8406|Fight for Warsong Gulch|49|40|3277|2250|4294967373||1|1|Alliance Brigadier General|||8372,8399,8400,8401|
8407|Fight for Warsong Gulch|59|50|3277|3200|4294967373||1|1|Alliance Brigadier General|||8372,8399,8400,8401,8402|
8408|Fight for Warsong Gulch|60|60|3277|3300|4294967373||1|1|Alliance Brigadier General|||8372,8399,8400,8401,8402,8403|
8410|Elemental Mastery|50|50|-82|3800|8589934770|64|2||Beram Skychaser||||
8411|Mastering the Elements|50|50|-82|3800|8589934770|64||1|Bath'rah the Windwatcher||||
8412|Spirit Totem|52|50|-82|5100|8589934770|64|||Bath'rah the Windwatcher|||8410,8411|
8413|Da Voodoo|52|50|-82|6350|8589934770|64|||Bath'rah the Windwatcher|||8412|
8414|Dispelling Evil|52|50|-141|5100|5|2|1||Commander Ashlam Valorfist||||
8415|Chillwind Point|52|50|-141|510|5|2|1||Lord Grayson Shadowbreaker||||
8416|Inert Scourgestones|52|50|-141|2550|5|2|1||High Priest Thel'danis|||8414|
8417|A Troubled Spirit|50|50|-81|510||1|||Kelv Sternhammer|Torm Ragetotem|||
8418|Forging the Mightstone|52|50|-141|6350|5|2|1|1|Commander Ashlam Valorfist|||8416|
8419|An Imp's Request|52|50|-61|3800||256|||Demisette Cloyce|Zevrost|||
8420|Hot and Itchy|52|50|-61|3800||256|||Impsy||||
8421|The Wrong Stuff|52|50|-61|5100||256|||Impsy|||8419,8420|
8422|Trolls of a Feather|52|50|-61|6350||256|||Impsy||ST|8421|
8423|Warrior Kinship|52|50|-81|5100||1|||Fallen Hero of the Horde||||
8424|War on the Shadowsworn|52|50|-81|5100||1|||Fallen Hero of the Horde|||8423|
8425|Voodoo Feathers|52|50|-81|6350||1|||Fallen Hero of the Horde||ST|8424|
8426|Battle of Warsong Gulch|29|20|3277|1200|8589934770||2|1|Horde Warbringer||||
8427|Battle of Warsong Gulch|39|30|3277|1500|8589934770||2|1|Horde Warbringer||||
8428|Battle of Warsong Gulch|49|40|3277|4550|8589934770||2|1|Horde Warbringer||||
8429|Battle of Warsong Gulch|59|50|3277|6400|8589934770||2|1|Horde Warbringer||||
8430|Battle of Warsong Gulch|60|60|3277|6600|8589934770||2|1|Horde Warbringer||||
8431|Battle of Warsong Gulch|29|20|3277|1200|8589934770||2|1|Horde Warbringer|||8368,8426|
8432|Battle of Warsong Gulch|39|30|3277|1500|8589934770||2|1|Horde Warbringer|||8368,8426,8427|
8433|Battle of Warsong Gulch|49|40|3277|2250|8589934770||2|1|Horde Warbringer|||8368,8426,8427,8428|
8434|Battle of Warsong Gulch|59|50|3277|3200|8589934770||2|1|Horde Warbringer|||8368,8426,8427,8428,8429|
8435|Battle of Warsong Gulch|60|60|3277|3300|8589934770||2|1|Horde Warbringer|||8368,8426,8427,8428,8429,8430|
8436|Conquering Arathi Basin|39|30|3358|3000|8589934770||2|1|Horde Warbringer||||
8437|Conquering Arathi Basin|49|40|3358|4550|8589934770||2|1|Horde Warbringer||||
8438|Conquering Arathi Basin|59|50|3358|6400|8589934770||2|1|Horde Warbringer||||
8439|Conquering Arathi Basin|60|60|3358|6600|8589934770||2|1|Horde Warbringer||||
8440|Conquering Arathi Basin|39|30|3358|1500|8589934770||2|1|Horde Warbringer|||8370,8436|
8441|Conquering Arathi Basin|49|40|3358|2250|8589934770||2|1|Horde Warbringer|||8370,8436,8437|
8442|Conquering Arathi Basin|59|50|3358|3200|8589934770||2|1|Horde Warbringer|||8370,8436,8437,8438|
8443|Conquering Arathi Basin|60|60|3358|3300|8589934770||2|1|Horde Warbringer|||8370,8436,8437,8438,8439|
8460|Timbermaw Ally|48|45|361|4400||||1|Grazle||||
8461|Deadwood of the North|55|45|1769|5650||||1|Nafien||||
8462|Speak to Nafien|55|45|361|560||||1|Grazle|||8460|
8464|Winterfall Activity|58|45|1769|6200||||1|Salfa||||
8465|Speak to Salfa|55|45|361|560||||1|Nafien|||8461|
8466|Feathers for Grazle|55|45|361|560|||||Grazle|||8460|
8467|Feathers for Nafien|55|45|1769|560|||||Nafien|||8461|
8469|Beads for Salfa|56|50|1769|580|||||Salfa|||8464|
8470|Deadwood Ritual Totem|55|45|361|5650|||||||||
8471|Winterfall Ritual Totem|56|50|618|5800|||||||||
8481|The Root of All Evil|60|45|1769|6600|||||Gorn One Eye||||
8484|The Brokering of Peace|60|45|1769|9950|4294967373||||Gorn One Eye|||8481|
8485|The Brokering of Peace|60|45|1769|9950|8589934770||||Gorn One Eye|||8481|
8492|The Alliance Needs Copper Bars!|60|1|-365||4294967373||1|1|Sergeant Stonebrow||||
8493|The Alliance Needs More Copper Bars!|60|1|-365||4294967373||1||Sergeant Stonebrow|||8492|
8494|The Alliance Needs Iron Bars!|60|1|-365||4294967373||1|1|Corporal Carnes||||
8495|The Alliance Needs More Iron Bars!|60|1|-365||4294967373||1||Corporal Carnes|||8494|
8499|The Alliance Needs Thorium Bars!|60|1|-365||4294967373||1|1|Dame Twinbraid||||
8500|The Alliance Needs More Thorium Bars!|60|1|-365||4294967373||1||Dame Twinbraid|||8499|
8503|The Alliance Needs Stranglekelp!|60|1|-365||4294967373||1|1|Private Draxlegauge||||
8504|The Alliance Needs More Stranglekelp!|60|1|-365||4294967373||1||Private Draxlegauge|||8503|
8505|The Alliance Needs Purple Lotus!|60|1|-365||4294967373||1|1|Master Nightsong||||
8506|The Alliance Needs More Purple Lotus!|60|1|-365||4294967373||1||Master Nightsong|||8505|
8509|The Alliance Needs Arthas' Tears!|60|1|-365||4294967373||1|1|Sergeant Major Germaine||||
8510|The Alliance Needs More Arthas' Tears!|60|1|-365||4294967373||1||Sergeant Major Germaine|||8509|
8511|The Alliance Needs Light Leather!|60|1|-365||4294967373||1|1|Bonnie Stoneflayer||||
8512|The Alliance Needs Light Leather!|60|1|-365||4294967373||1||Bonnie Stoneflayer|||8511|
8513|The Alliance Needs Medium Leather!|60|1|-365||4294967373||1|1|Private Porter||||
8514|The Alliance Needs More Medium Leather!|60|1|-365||4294967373||1||Private Porter|||8513|
8515|The Alliance Needs Thick Leather!|60|1|-365||4294967373||1|1|Marta Finespindle||||
8516|The Alliance Needs More Thick Leather!|60|1|-365||4294967373||1||Marta Finespindle|||8515|
8517|The Alliance Needs Linen Bandages!|60|1|-365||4294967373||1|1|Sentinel Silversky||||
8518|The Alliance Needs More Linen Bandages!|60|1|-365||4294967373||1||Sentinel Silversky|||8517|
8520|The Alliance Needs Silk Bandages!|60|1|-365||4294967373||1|1|Nurse Stonefield||||
8521|The Alliance Needs More Silk Bandages!|60|1|-365||4294967373||1||Nurse Stonefield|||8520|
8522|The Alliance Needs Runecloth Bandages!|60|1|-365||4294967373||1|1|Keeper Moonshade||||
8523|The Alliance Needs More Runecloth Bandages!|60|1|-365||4294967373||1||Keeper Moonshade|||8522|
8524|The Alliance Needs Rainbow Fin Albacore!|60|1|-365||4294967373||1|1|Slicky Gastronome||||
8525|The Alliance Needs More Rainbow Fin Albacore!|60|1|-365||4294967373||1||Slicky Gastronome|||8524|
8526|The Alliance Needs Roast Raptor!|60|1|-365||4294967373||1|1|Sarah Sadwhistle||||
8527|The Alliance Needs More Roast Raptor!|60|1|-365||4294967373||1||Sarah Sadwhistle|||8526|
8528|The Alliance Needs Spotted Yellowtail!|60|1|-365||4294967373||1|1|Huntress Swiftriver||||
8529|The Alliance Needs More Spotted Yellowtail!|60|1|-365||4294967373||1||Huntress Swiftriver|||8528|
8532|The Horde Needs Copper Bars!|60|1|-365||8589934770||2|1|Miner Cromwell||||
8533|The Horde Needs More Copper Bars!|60|1|-365||8589934770||2||Miner Cromwell|||8532|
8542|The Horde Needs Tin Bars!|60|1|-365||8589934770||2|1|Grunt Maug||||
8543|The Horde Needs More Tin Bars!|60|1|-365||8589934770||2||Grunt Maug|||8542|
8545|The Horde Needs Mithril Bars!|60|1|-365||8589934770|||1|Senior Sergeant T'kelah||||
8546|The Horde Needs More Mithril Bars!|60|1|-365||8589934770||||Senior Sergeant T'kelah|||8545|
8549|The Horde Needs Peacebloom!|60|1|-365||8589934770||2|1|Herbalist Proudfeather||||
8550|The Horde Needs Peacebloom!|60|1|-365||8589934770||2||Herbalist Proudfeather|||8549|
8551|The Captain's Chest|47|35|33|3150||||1|Captain Hecklebury Smotts||||
8552|The Monogrammed Sash|50|40|33|2350|||||||||
8553|The Captain's Cutlass|50|40|33|470||||1|Captain Hecklebury Smotts|||8552|
8554|Facing Negolash|50|40|33|7100||||1|Sprogger|||615,8553|
8580|The Horde Needs Firebloom!|60|1|-365||8589934770||2|1|Batrider Pele'keiki||||
8581|The Horde Needs More Firebloom!|60|1|-365||8589934770||2||Batrider Pele'keiki|||8580|
8582|The Horde Needs Purple Lotus!|60|1|-365||8589934770|||1|Apothecary Jezel||||
8583|The Horde Needs More Purple Lotus!|60|1|-365||8589934770||||Apothecary Jezel|||8582|
8588|The Horde Needs Heavy Leather!|60|1|-365||8589934770|||1|Skinner Jamani||||
8589|The Horde Needs More Heavy Leather!|60|1|-365||8589934770||||Skinner Jamani|||8588|
8590|The Horde Needs Thick Leather!|60|1|-365||8589934770|||1|Sergeant Umala||||
8591|The Horde Needs More Thick Leather!|60|1|-365||8589934770||||Sergeant Umala|||8590|
8600|The Horde Needs Rugged Leather!|60|1|-365||8589934770|||1|Doctor Serratus||||
8601|The Horde Needs More Rugged Leather!|60|1|-365||8589934770||||Doctor Serratus|||8600|
8604|The Horde Needs Wool Bandages!|60|1|-365||8589934770||2|1|Healer Longrunner||||
8605|The Horde Needs More Wool Bandages!|60|1|-365||8589934770||2||Healer Longrunner|||8604|
8607|The Horde Needs Mageweave Bandages!|60|1|-365||8589934770|||1|Lady Callow||||
8608|The Horde Needs More Mageweave Bandages!|60|1|-365||8589934770||||Lady Callow|||8607|
8609|The Horde Needs Runecloth Bandages!|60|1|-365||8589934770|||1|Stoneguard Clayhoof||||
8610|The Horde Needs More Runecloth Bandages!|60|1|-365||8589934770||||Stoneguard Clayhoof|||8609|
8611|The Horde Needs Lean Wolf Steaks!|60|1|-365||8589934770||2|1|Bloodguard Rawtar||||
8612|The Horde Needs More Lean Wolf Steaks!|60|1|-365||8589934770||2||Bloodguard Rawtar|||8611|
8613|The Horde Needs Spotted Yellowtail!|60|1|-365||8589934770|||1|Fisherman Lin'do||||
8614|The Horde Needs More Spotted Yellowtail!|60|1|-365||8589934770||||Fisherman Lin'do|||8613|
8615|The Horde Needs Baked Salmon!|60|1|-365||8589934770||2|1|Chief Sharpclaw||||
8616|The Horde Needs More Baked Salmon!|60|1|-365||8589934770||2||Chief Sharpclaw|||8615|
8792|The Horde Needs Your Help!|60|1|-365|660|8589934770||2|1|Senior Sergeant Taiga||||
8793|The Horde Needs Your Help!|60|1|-365|9950|8589934770||2|1|Senior Sergeant Grimsford||||
8794|The Horde Needs Your Help!|60|1|-365|9950|8589934770||2|1|Senior Sergeant Kai'jin||||
8795|The Alliance Needs Your Help!|60|1|-365|660|4294967373||1|1|Master Sergeant Fizzlebolt||||
8796|The Alliance Needs Your Help!|60|1|-365|9950|4294967373||1|1|Master Sergeant Maclure||||
8797|The Alliance Needs Your Help!|60|1|-365|9950|4294967373||1|1|Master Sergeant Moonshadow||||
8798|A Yeti of Your Own|60|55|618||||||Umi Rumplesnicker|||5163|
8811|One Commendation Signet|60|1|-367||4294967373||1||Darnassus Commendation Officer||||
8812|One Commendation Signet|60|1|-367||4294967373||1||Gnomeregan Commendation Officer||||
8813|One Commendation Signet|60|1|-367||4294967373||1||Ironforge Commendation Officer||||
8814|One Commendation Signet|60|1|-367||4294967373||1||Stormwind Commendation Officer||||
8815|One Commendation Signet|60|1|-367||8589934770||2||Orgrimmar Commendation Officer||||
8816|One Commendation Signet|60|1|-367||8589934770||2||Darkspear Commendation Officer||||
8817|One Commendation Signet|60|1|-367||8589934770||||Undercity Commendation Officer||||
8818|One Commendation Signet|60|1|-367||8589934770||||Thunder Bluff Commendation Officer||||
8819|Ten Commendation Signets|60|1|-367||4294967373||1||Darnassus Commendation Officer||||
8820|Ten Commendation Signets|60|1|-367||4294967373||1||Gnomeregan Commendation Officer||||
8821|Ten Commendation Signets|60|1|-367||4294967373||1||Ironforge Commendation Officer||||
8822|Ten Commendation Signets|60|1|-367||4294967373||1||Stormwind Commendation Officer||||
8823|Ten Commendation Signets|60|1|-367||8589934770||2||Orgrimmar Commendation Officer||||
8824|Ten Commendation Signets|60|1|-367||8589934770||2||Darkspear Commendation Officer||||
8825|Ten Commendation Signets|60|1|-367||8589934770||||Thunder Bluff Commendation Officer||||
8826|Ten Commendation Signets|60|1|-367||8589934770||||Undercity Commendation Officer||||
8830|One Commendation Signet|60|1|-367||4294967373||1||Officer Maloof|||8811|
8831|Ten Commendation Signets|60|1|-367||4294967373||1||Officer Maloof|||8819|
8832|One Commendation Signet|60|1|-367||8589934770||2||Officer Redblade|||8815|
8833|Ten Commendation Signets|60|1|-367||8589934770||2||Officer Redblade|||8823|
8834|One Commendation Signet|60|1|-367||4294967373||1||Officer Ironbeard|||8812|
8835|Ten Commendation Signets|60|1|-367||4294967373||1||Officer Ironbeard|||8820|
8836|One Commendation Signet|60|1|-367||4294967373||1||Officer Lunalight|||8813|
8837|Ten Commendation Signets|60|1|-367||4294967373||1||Officer Lunalight|||8821|
8838|One Commendation Signet|60|1|-367||4294967373||1||Officer Porterhouse|||8814|
8839|Ten Commendation Signets|60|1|-367||4294967373||1||Officer Porterhouse|||8822|
8840|One Commendation Signet|60|1|-367||8589934770||2||Officer Gothena|||8816|
8841|Ten Commendation Signets|60|1|-367||8589934770||2||Officer Gothena|||8824|
8842|One Commendation Signet|60|1|-367||8589934770||2||Officer Thunderstrider|||8817|
8843|Ten Commendation Signets|60|1|-367||8589934770||2||Officer Thunderstrider|||8825|
8844|One Commendation Signet|60|1|-367||8589934770||2||Officer Vu'Shalay|||8818|
8845|Ten Commendation Signets|60|1|-367||8589934770||2||Officer Vu'Shalay|||8826|
8846|Five Signets for War Supplies|19|10|-365||4294967373||1||Field Marshal Snowfall||||
8847|Ten Signets for War Supplies|29|20|-365||4294967373||1||Field Marshal Snowfall||||
8848|Fifteen Signets for War Supplies|39|30|-365||4294967373||1||Field Marshal Snowfall||||
8849|Twenty Signets for War Supplies|49|40|-365||4294967373||1||Field Marshal Snowfall||||
8850|Thirty Signets for War Supplies|60|50|-365||4294967373||1||Field Marshal Snowfall||||
8851|Five Signets for War Supplies|19|10|-365||8589934770||2||Warlord Gorchuk||||
8852|Ten Signets for War Supplies|29|20|-365||8589934770||2||Warlord Gorchuk||||
8853|Fifteen Signets for War Supplies|39|30|-365||8589934770||2||Warlord Gorchuk||||
8854|Twenty Signets for War Supplies|49|40|-365||8589934770||2||Warlord Gorchuk||||
8855|Thirty Signets for War Supplies|60|50|-365||8589934770||2||Warlord Gorchuk||||
8893|The Super Egg-O-Matic|47|42|440|||||1||||2741|
8921|The Ectoplasmic Distiller|60|58|440|6600||||1|Mux Manascrambler|||8922,8923|
8922|A Supernatural Device|60|58|440|6600|4294967373||1||Deliana|||84147,84148,84149,84150,84151,84152,84153,84154,97447|
8923|A Supernatural Device|60|58|440|6600|8589934770||2||Mokvar|||84155,84156,84157,84158,84159,84160,84161,84162,97411|
8924|Hunting for Ectoplasm|60|58|440|6600|||||Mux Manascrambler|||8921|
8925|A Portable Power Source|60|58|440|6600||||1|Mux Manascrambler|||8924|
8928|A Shifty Merchant|60|58|440|3300||||1|Mux Manascrambler|||8925|
8929|In Search of Anthion|60|58|139|6600|4294967373||1||Deliana||STR|84163,84164,84165,84166,84167,84168,84169,84170,97448|
8930|In Search of Anthion|60|58|139|6600|8589934770||2||Mokvar||STR|84171,84172,84173,84174,84175,84176,84177,84178,97412|
8945|Dead Man's Plea|60|58|2017|8300||||1|Anthion Harmon|||8929,8930|
8946|Proof of Life|60|58|139|6600|||||Ysida Harmon|||8945|
8947|Anthion's Strange Request|60|58|139|6600||||1|Anthion Harmon|||8946|
8948|Anthion's Old Friend|60|58|2557|6600|||||Anthion Harmon|||8947|
8949|Falrin's Vendetta|60|58|2557|6600||||1|Falrin Treeshaper||BRS|8948|
8950|The Instigator's Enchantment|60|58|2557|6600||||1|Falrin Treeshaper|||8949|
8960|Bodley's Unfortunate Fate|60|58|25|1650||||1|Mokvar||BRS|84179,84180,84181,84182,84183,84184,84185,84186,84187,84188,84189,84190,84191,84192,84193,84194,97413,97449|
8961|Three Kings of Flame|60|58|25|6600||||1|Bodley|||8960|
8962|Components of Importance|60|58|25|6600||129||1|Bodley|||8961|
8963|Components of Importance|60|58|25|6600||1280||1|Bodley|||8961|
8964|Components of Importance|60|58|25|6600||12||1|Bodley|||8961|
8965|Components of Importance|60|58|25|6600||82||1|Bodley|||8961|
8966|The Left Piece of Lord Valthalak's Amulet|60|58|1583|8300||129|||Bodley|||8962,8963,8964,8965|
8967|The Left Piece of Lord Valthalak's Amulet|60|58|2557|8300||1280|||Bodley|||8962,8963,8964,8965|
8968|The Left Piece of Lord Valthalak's Amulet|60|58|2017|8300||12|||Bodley|||8962,8963,8964,8965|
8969|The Left Piece of Lord Valthalak's Amulet|60|58|2057|8300||82|||Bodley|||8962,8963,8964,8965|
8970|I See Alcaz Island In Your Future...|60|58|2079|6600|||||Bodley|||8966,8967,8968,8969|
8977|Return to Deliana|60|58|1537|6600|4294967373||||Mux Manascrambler|||8928|
8978|Return to Mokvar|60|58|1637|6600|8589934770||||Mux Manascrambler|||8928|
8985|More Components of Importance|60|58|25|6600||9||1|Bodley|||8970|
8986|More Components of Importance|60|58|25|6600||1090||1|Bodley|||8970|
8987|More Components of Importance|60|58|25|6600||144||1|Bodley|||8970|
8988|More Components of Importance|60|58|25|6600||260||1|Bodley|||8970|
8989|The Right Piece of Lord Valthalak's Amulet|60|58|1583|8300||1090|||Bodley|||8985,8986,8987,8988|
8990|The Right Piece of Lord Valthalak's Amulet|60|58|2557|8300||9|||Bodley|||8985,8986,8987,8988|
8991|The Right Piece of Lord Valthalak's Amulet|60|58|2017|8300||144|||Bodley|||8985,8986,8987,8988|
8992|The Right Piece of Lord Valthalak's Amulet|60|58|2057|8300||260|||Bodley|||8985,8986,8987,8988|
8994|Final Preparations|60|58|25|6600|||||Bodley|||8989,8990,8991,8992|
8995|Mea Culpa, Lord Valthalak|60|58|1583|9950|||||Bodley|||8994|
8996|Return to Bodley|60|58|25|660||||1|Spirit of Lord Valthalak|||8995|
8997|Back to the Beginning|60|58|1537|660|4294967373|||1|Bodley|||8996|
8998|Back to the Beginning|60|58|1637|660|8589934770|||1|Bodley|||8996|
9015|The Challenge|60|58|1584|6600|||||Falrin Treeshaper|||8950|
9051|Toxic Test|52|50|-263|5100||1024|||Torwa Pathfinder|||9052|
9052|Bloodpetal Poison|52|50|-263|5100||1024|||Torwa Pathfinder||||
9053|A Better Ingredient|52|50|-263|6350||1024|||Torwa Pathfinder||ST|9051|
9063|Torwa Pathfinder|52|50|-263|510||1024|||Mathrengyl Bearwalker|Turak Runetotem|||
9259|Traitor to the Bloodsail|60|30|33|||||1|Bloodsail Traitor||||
9266|Making Amends|60|40|618|||||1|Bronn Fitzwrench||||
9267|Mending Old Wounds|60|15|17||||||Mupsi Shacklefridd||||
9268|War at Sea|60|40|440|||||1|Rumsen Fizzlebrack||||
9272|Dressing the Part|55|49|33|||||1|Fleet Master Firallon||||
9362|Warlord Krellian|60|60|-161|9950||128||1|Archmage Xylem||||
9364|Fragmented Magic|60|60|-161|||128|||Archmage Xylem|||9362|
65593|Hearts of the Lovers|20|20|-61|1550|8589934770|256|2||Godrick Farsan|||1472|
65597|The Binding|20|20|-61|1550|8589934770|256|2||Carendin Halgar|||65593|
65601|Love Hurts|20|20|-61|390|8589934770|256|2||Cazul|||1507|
65602|What Is Love?|20|20|-61|1550|4294967373|256|1||Takar the Seer|||1716|
65603|The Binding|20|20|-61|1150|4294967373|256|1||Gakin the Darkbinder|||65602|
65604|The Binding|20|20|-61|1150|8589934770|256|2||Gan'rul Bloodeye|||65610|
65610|Wish You Were Here|27|20|-61|2200|8589934770|256|2||Magar|||65601|
76156|Stalk With The Earthmother|10|4|215|630|32|1093|2||Boarton Shadetotem||||
76160|Stalk With The Earthmother|11|4|215|660|32|1093|2||Boarton Shadetotem|||76156|
76240|Stalk With The Earthmother|11|4|215|880|32|1093|2||Boarton Shadetotem|||76160|
78088|A Strange Artifact|30|22|-141|2450|4294967373|2|||||||
78089|Advice From Stormwind|30|22|-141|1850|4294967373|2|1||Delgren the Purifier|||78088|
78090|A Second Opinion|30|22|-141||4294967373|2|1||Katherine the Pure|||78089|
78091|Earning Your Salt|30|22|-141|2450|4294967373|2|1||Ursula Deline|||78090|
78092|It Must Be Destroyed|30|22|-141|3050|4294967373|2|1||Ursula Deline|||78091|
78093|Return to Delgren|30|22|-141||4294967373|2||||||78092|
78124|Nar'thalas Almanac|20|1|1519||||||Garion Wendell|Owen Thadd|||
78127|The Dalaran Digest|20|1|1519||||||Garion Wendell|Owen Thadd|||
78142|Bewitchments and Glamours|20|1|1519||||||Garion Wendell|Owen Thadd|||
78143|Secrets of the Dreamers|20|1|1519||||||Garion Wendell|Owen Thadd|||
78145|Arcanic Systems Manual|20|1|1519||||||Garion Wendell|Owen Thadd|||
78146|Goaz Scrolls|20|1|1519|155|||||Garion Wendell|Owen Thadd|||
78147|Crimes Against Anatomy|20|1|1519||||||Garion Wendell|Owen Thadd|||
78148|Runes of the Sorcerer-Kings|20|1|1519|155|||||Garion Wendell|Owen Thadd|||
78149|Fury of the Land|20|1|1519||||||Garion Wendell|Owen Thadd|||
78150|Friend of the Library|20|1|1519||||||Garion Wendell|Owen Thadd|||
78261|The Horn of Xelthos|23|1|-162|1850||8|||||SFK||
78270|Goblin Lockpicks|23|1|-162|||8|||Veenix||SFK||
78307|The Horn of Xelthos|23|1|-162|||8||||||78261|
78676|The Eye of Bhossca|35|25|-162|3450||8|||||SM|78307|
78699|The Eye of Bhossca|35|25|-162|||8||||||78676|
78823|Terror of the Desert Skies|40|26|3|1550|||||||||
78830|Terror of the Desert Skies|40|26|3|3900|||||Hemet Nesingwary|||78823|
79007|... and that note you found|22|14|17|1750|8589934770||||||||
79008|... and that note you found|22|14|40|1750|4294967373||||||||
79091|Archmage Antonidas: The Unabridged Autobiography|20|1|1519||||||Garion Wendell|Owen Thadd|||
79092|Archmage Theocritus' Research Journal|20|1|1519|155|||||Garion Wendell|Owen Thadd|||
79093|Rumi of Gnomeregan: The Collected Works|20|1|1519|155|||||Garion Wendell|Owen Thadd|GNO||
79094|The Lessons of Ta'zo|20|1|1519|155|||||Garion Wendell|Owen Thadd|||
79095|The Apothecary's Metaphysical Primer|20|1|1519||||||Garion Wendell|Owen Thadd|||
79096|Ataeric: On Arcane Curiosities|20|1|1519||||||Garion Wendell|Owen Thadd|||
79097|Baxtan: On Destructive Magics|20|1|1519||||||Garion Wendell|Owen Thadd|||
79192|Stepping Stones|24|14|17|1950||||||||79007,79008|
79229|Highway Robbery|40|30|405|1550|||||||||
79235|On the Lam|40|30|405|1550|||||Bibbly F'utzbuckle|||79229|
79236|Cherry for Your Thoughts?|40|30|405|1550|||||Tokal|||79235|
79242|No Honor Among Thieves|40|30|405|3900|||||Tokal|||79236|
79358|Storm, Earth, and Fire|43|30|-82|3600|4294967373|64|1||Veyric Thunderhame|||96264|
79360|Elemental Aid|33|30|-82||8589934770|64|2||Rau Cliffrunner||RFK|1531,1532,96136|
79361|Storm, Earth, and Fire|43|30|-82|3600|8589934770|64|||Prate Cloudseer|||79364|
79362|Grant's Shield|25|18|10|2000|4294967373||||||||
79363|Silvia's Sword|27|18|10|2200|4294967373||||||||
79364|Eyes on the Sky|33|30|-82|265|8589934770|64|||Rau Cliffrunner|||79360|
79365|With Wind Beneath Your Wings|40|30|-82||34|64|||Bath'rah the Windwatcher||||
79366|Heed My Call|40|30|-82|3150|8589934770|64|2||Rau Cliffrunner|||79361|
79442|The Tempest's Weapons|40|30|-82|3900|8589934770|64|2||Rau Cliffrunner|||79366,96135|
79535|Basilisks: Should Petrification be Feared?|35|1|1519|275|||||Garion Wendell|Owen Thadd|||
79536|Greater Friend of the Library|35|20|1519||||||Garion Wendell|Owen Thadd||78150|
79624|Anyone Can Cook|40|32|45|1550|||||||||
79677|A Quick Grocery Run|40|26|45|3150|||||Skonk|||79624|
79678|Taste Testing|40|26|45|3150|||||Skonk|||79677|
79939|The Broken Hammer|40|35|-141|2350|4294967373|2|||||||
79940|A Lost Brother|40|35|-141|2350|4294967373|2|1||Katherine the Pure|||79939|
79945|Orders from the Grand Crusader|40|35|-141|2350|4294967373|2|||||||
79946|A Brother In Need|40|35|-141||4294967373|2|1||Katherine the Pure||SM|79945|
79947|Geomancy: The Stone-Cold Truth|35|1|1519||||||Garion Wendell|Owen Thadd|||
79948|Defensive Magics 101|35|1|1519||||||Garion Wendell|Owen Thadd|||
79949|A Web of Lies: Debunking Myths and Legends|35|1|1519||||||Garion Wendell|Owen Thadd|||
79950|Demons and You|35|1|1519||||||Garion Wendell|Owen Thadd|||
79951|Mummies: A Guide to the Unsavory Undead|35|1|1519||||||Garion Wendell|Owen Thadd|||
79952|RwlRwlRwlRwl!|35|1|1519||||||Garion Wendell|Owen Thadd|||
79953|A Ludite's Guide to Caring for Your Demonic Pet|35|1|1519||||||Garion Wendell|Owen Thadd|||
79963|By The Light's Grace|40|35|-141||4294967373|2|1||Aeonas|||79946|
79970|Aeonas the Vindicated|40|35|-141|2350|4294967373|2|1||Aeonas|||79963|
79974|Wet Job|32|14|406|2550||||||||79980|
79975|Eagle's Fist|32|14|146|2550||||||||79974|
79976|This Must Be The Place|32|14|1857|1950||||||||79975|
79980|Scramble|24|14|406|195||||||||79192|
80411|The Talisman of Kazdor|50|45|-162|4700||8||?|Fahrad||ZF|80526|
80453|Best Laid Plans|50|45|-162|470||8||?|Fahrad|||80411|
80454|One Last Drop|50|45|-162|4700||8||?|Zan Shivsproket|||80453|
80455|Biding Our Time|50|45|-162|||8||?||||80454|
80526|Fool Me Twice|50|45|-162|470||8||?|Fahrad||||
81762|Some Good News|50|45|-141|2350|4294967373|2|1|?|Aeonas the Vindicated|||79970|
81764|The Mysterious Merchant|50|45|-141|4700|4294967373|2|1|?|Katherine the Pure|||81762|
81765|Elrick, Paladin of the Silver Hand|50|45|-141|5900|4294967373|2|1|?|Elrick|||81764|
81766|The Bloody Missive|50|45|-141|5900|4294967373|2||?|||||
81790|Materials of Significance|53|45|-141||4294967373|2|1|?|Gregory||||
81885|The Ritual|53|45|-141|6550|4294967373|2|1|?|Aeonas the Vindicated||||
81900|The Burning Beast|54|45|3|2700||||?|||||
81917|Chains That Bind|54|45|4|5450||||?|Bloodmage Lynnore|||81900|
81919|Brought to Heel|54|45|4|6800||||?|Bloodmage Lynnore|||81917|
81924|Wisdom of the Guardians|50|40|-263|5900||1024||?|Tyrisius||||
81944|A Newly Discovered Purpose...|53|45|-141||4294967373|2||?|Brave Stonetorch||||
81947|Sanguine Sorcery|45|1|1519|390||||?|Garion Wendell|Owen Thadd|||
81949|Legends of the Tidesages|45|1|1519|||||?|Garion Wendell|Owen Thadd|||
81951|The Liminal and the Arcane|45|1|1519|||||?|Garion Wendell|Owen Thadd|||
81952|Everyday Etiquette|45|1|1519|390||||?|Garion Wendell|Owen Thadd|||
81953|Stonewrought Design|45|1|1519|390||||?|Garion Wendell|Owen Thadd|||
81954|Venomous Journeys|45|1|1519|||||?|Garion Wendell|Owen Thadd|||
81955|A Mind of Metal|45|1|1519|||||?|Garion Wendell|Owen Thadd|||
81956|Conjurer's Codex|45|1|1519|||||?|Garion Wendell|Owen Thadd|||
82062|Ever After|56|48|1584|||||?|Rugged Traveler||||
82084|A Lesson in Literacy|45|42|-161|3900||128||?|Garion Wendell|Owen Thadd|||
82135|The Price of Hope|53|44|-141|6550|4294967373|2|1|?|Aeonas the Vindicated|||81885|
82208|Greater Friend of the Library|45|35|1519|||||?|Garion Wendell|Owen Thadd||79536|
83934|Show Me the Money!|60|55|35|8300||||?|Pix Xizzix||||
84124|Legacy of Valor|60|55|-81|6600||1||?|||||
84135|Beach Bot|60|55|987|1650||||?|||||
84137|Mechanical Romance|60|55|2317|4950||||?||||84135|
84138|Frosty Favors|60|55|2317|4950||||?|Sebastian Jurgens|||84137|
84146|Red Bag Blues|60|55|618|6600||||?|Nami|||84138|
84147|An Earnest Proposition|60|58|1537||4294967373|1024|1|?|Deliana||||
84148|An Earnest Proposition|60|58|1537||4294967373|4|1|?|Deliana||||
84149|An Earnest Proposition|60|58|1537||4294967373|128|1|?|Deliana||||
84150|An Earnest Proposition|60|58|1537||4294967373|2|1|?|Deliana||||
84151|An Earnest Proposition|60|58|1537||4294967373|16|1|?|Deliana||||
84152|An Earnest Proposition|60|58|1537||4294967373|8|1|?|Deliana||||
84153|An Earnest Proposition|60|58|1537||4294967373|256|1|?|Deliana||||
84154|An Earnest Proposition|60|58|1537||4294967373|1|1|?|Deliana||||
84155|An Earnest Proposition|60|58|1637|6600|8589934770|1024|2|?|Mokvar||||
84156|An Earnest Proposition|60|58|1637|6600|8589934770|4|2|?|Mokvar||||
84157|An Earnest Proposition|60|58|1637|6600|8589934770|128|2|?|Mokvar||||
84158|An Earnest Proposition|60|58|1637|6600|8589934770|16|2|?|Mokvar||||
84159|An Earnest Proposition|60|58|1637|6600|8589934770|8|2|?|Mokvar||||
84160|An Earnest Proposition|60|58|1637|6600|8589934770|64|2|?|Mokvar||||
84161|An Earnest Proposition|60|58|1637|6600|8589934770|256|2|?|Mokvar||||
84162|An Earnest Proposition|60|58|1637|6600|8589934770|1|2|?|Mokvar||||
84163|Just Compensation|60|58|1537||4294967373|1024|1|?|Deliana|||8977|
84164|Just Compensation|60|58|1537||4294967373|4|1|?|Deliana|||8977|
84165|Just Compensation|60|58|1537||4294967373|128|1|?|Deliana|||8977|
84166|Just Compensation|60|58|1537||4294967373|2|1|?|Deliana|||8977|
84167|Just Compensation|60|58|1537||4294967373|16|1|?|Deliana|||8977|
84168|Just Compensation|60|58|1537||4294967373|8|1|?|Deliana|||8977|
84169|Just Compensation|60|58|1537||4294967373|256|1|?|Deliana|||8977|
84170|Just Compensation|60|58|1537||4294967373|1|1|?|Deliana|||8977|
84171|Just Compensation|60|58|1637|9950|8589934770|1024|2|?|Mokvar|||8978|
84172|Just Compensation|60|58|1637||8589934770|4|2|?|Mokvar|||8978|
84173|Just Compensation|60|58|1637|9950|8589934770|128|2|?|Mokvar|||8978|
84174|Just Compensation|60|58|1637|9950|8589934770|16|2|?|Mokvar|||8978|
84175|Just Compensation|60|58|1637|9950|8589934770|8|2|?|Mokvar|||8978|
84176|Just Compensation|60|58|1637||8589934770|64|2|?|Mokvar|||8978|
84177|Just Compensation|60|58|1637||8589934770|256|2|?|Mokvar|||8978|
84178|Just Compensation|60|58|1637|9950|8589934770|1|2|?|Mokvar|||8978|
84179|Anthion's Parting Words|60|58|1537||4294967373|1024||?|Anthion Harmon|||9015|
84180|Anthion's Parting Words|60|58|1537||4294967373|4||?|Anthion Harmon|||9015|
84181|Anthion's Parting Words|60|58|1537||4294967373|128||?|Anthion Harmon|||9015|
84182|Anthion's Parting Words|60|58|1537||4294967373|2||?|Anthion Harmon|||9015|
84183|Anthion's Parting Words|60|58|1537||4294967373|16||?|Anthion Harmon|||9015|
84184|Anthion's Parting Words|60|58|1537||4294967373|8||?|Anthion Harmon|||9015|
84185|Anthion's Parting Words|60|58|1537||4294967373|256||?|Anthion Harmon|||9015|
84186|Anthion's Parting Words|60|58|1537||4294967373|1||?|Anthion Harmon|||9015|
84187|Anthion's Parting Words|60|58|1637||8589934770|1024||?|Anthion Harmon|||9015|
84188|Anthion's Parting Words|60|58|1637||8589934770|4||?|Anthion Harmon|||9015|
84189|Anthion's Parting Words|60|58|1637||8589934770|128||?|Anthion Harmon|||9015|
84190|Anthion's Parting Words|60|58|1637||8589934770|16||?|Anthion Harmon|||9015|
84191|Anthion's Parting Words|60|58|1637||8589934770|8||?|Anthion Harmon|||9015|
84192|Anthion's Parting Words|60|58|1637||8589934770|64||?|Anthion Harmon|||9015|
84193|Anthion's Parting Words|60|58|1637||8589934770|256||?|Anthion Harmon|||9015|
84194|Anthion's Parting Words|60|58|1637||8589934770|1||?|Anthion Harmon|||9015|
84195|Saving the Best for Last|60|58|1537||4294967373|1024|1|?|Deliana|||8997|
84196|Saving the Best for Last|60|58|1537||4294967373|4|1|?|Deliana|||8997|
84197|Saving the Best for Last|60|58|1537||4294967373|128|1|?|Deliana|||8997|
84198|Saving the Best for Last|60|58|1537||4294967373|2|1|?|Deliana|||8997|
84199|Saving the Best for Last|60|58|1537||4294967373|16|1|?|Deliana|||8997|
84200|Saving the Best for Last|60|58|1537||4294967373|8|1|?|Deliana|||8997|
84201|Saving the Best for Last|60|58|1537||4294967373|256|1|?|Deliana|||8997|
84202|Saving the Best for Last|60|58|1537||4294967373|1|1|?|Deliana|||8997|
84203|Saving the Best for Last|60|58|1637||8589934770|1024|2|?|Mokvar|||8998|
84204|Saving the Best for Last|60|58|1637||8589934770|4|2|?|Mokvar|||8998|
84205|Saving the Best for Last|60|58|1637||8589934770|128|2|?|Mokvar|||8998|
84206|Saving the Best for Last|60|58|1637||8589934770|16|2|?|Mokvar|||8998|
84207|Saving the Best for Last|60|58|1637||8589934770|8|2|?|Mokvar|||8998|
84208|Saving the Best for Last|60|58|1637||8589934770|64|2|?|Mokvar|||8998|
84209|Saving the Best for Last|60|58|1637||8589934770|256|2|?|Mokvar|||8998|
84210|Saving the Best for Last|60|58|1637||8589934770|1|2|?|Mokvar|||8998|
84211|Poacher's Den|60|58|46|6600||||?|Red Bag|||84146|
84212|Bookin' it Back|60|58|618|6600||||?|Nami|||84211|
84213|Rift Away|62|58|2317|10550||||?|Sebastian Jurgens|||84212|
84318|Oi!|57|54|-141|6000||2||?|Orthas||||
84319|Oh No Ye Don't!|58|54|-141|6200||2||?|Orthas|||84318|
84330|A Wee Bit O' Necromancy|59|54|-141|||2||?|Orthas||STR|84319|
84332|A Thane's Gratitude|59|54|-141|||2||?||||84414|
84377|End of the Dark Horde|60|60|1519||4294967373|||?|||||
84394|Greater Friend of the Library|58|50|1519|||||?|Jennea Cannon|Oran Snakewrithe||82208|
84395|Undead Potatoes|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84396|Magma or Lava?|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84397|Northern Kalimdor - A Comprehensive Guide|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84398|A Study of the Light|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84399|Ka-Boom!|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84400|The Knight and the Lady|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84401|Scourge: Undead Menace or Misunderstood?|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84402|Necromancy 101|60|1|1519|||||?|Jennea Cannon|Oran Snakewrithe|||
84414|Send Me On Me Way|59|54|-141|3200||2||?|Rotting Dwarf Corpse|||84330|
86574|Stonetalon Supply Run|24|20|406|1950|4294967373|||?|Night Elf Courier||||
86576|Bloodfury Trinkets|26|18|406|2100|8589934770||2|?|Maggran Earthbinder||||
86577|A Sampling of Putrescence|55|48|361|5650||||?|Kelek Skykeeper||||
86585|Banner of the Fallen|17|10|38|1250|4294967373|||?|Mountaineer Ylva||||
86611|Stag Lord's Bauble|55|48|361|2800|4294967373|||?|||||
86612|Stag Lord's Bauble|55|48|361|2800|8589934770|||?|||||
86613|Excavation Tools|18|13|38|1350|4294967373|||?|||||
86614|Silver of the Waves|20|13|38|1550|4294967373|||?|||||
86615|Treaty Obligations|51|40|348|490|4294967373||1|?|Tove Redstone||||
86616|Repurposed Totems|48|45|47|4400|4294967373||1|?|Farseer Maret Firetend||||
86620|Fledgling Rescue|51|40|348|4900|4294967373||1|?|Gryphon Master Talonaxe||||
86667|Snowbound|10|10|38|420|4294967373||1|?|Grenhild Darktalon||||
86746|The Legashi Threat|53|47|16|5250||||?|Ekkal||||
86747|Legashi Horns|53|47|16|||||?|Ekkal|||86746|
86752|Report to Rageroar|53|47|16|530||||?|Ekkal|||86746|
86757|Slowing the Orc Advance|30|25|331|2450|4294967373||1|?|Shandrina||||
86758|Twisting the Knife|16|12|38|1150|4294967373||1|?|Marek Ironheart||||
86776|Ingredients for the Forge|30|15|38|2450|4294967373||1|?|Morhan Coppertongue||||
86777|Master Feardred|53|47|16|5250||||?|Korsa|||86791|
86784|Sticks and Bones|7|4|85|630|8589934770||2|?|Deathguard Bartholomew||||
86791|Missing Blackmaw Scouts|53|47|16|530||||?|Gatekeeper Rageroar|||86752|
86792|Thinning Their Forces|54|47|16|5450||||?|Korsa|||86791|
86796|Later, Satyr|54|47|16|5450||||?|Graal||||
86797|Return to Rageroar|53|47|16|530||||?|Korsa||||86777,86792
86798|Timbermaw Reinforcements|55|47|1769|560||||?|Gatekeeper Rageroar|||86797|
86799|Encroaching Corruption|53|47|16|530||||?|Furze||||
86804|An Unlikely Source|53|47|16|3950||||?|Elder Bramblesnap|||86799|
86812|Transmuted Tincture|53|47|16|3950||||?|Elder Bramblesnap|||86927|
86813|Potential Panacea|53|47|16|2650||||?|Elder Bramblesnap|||86812|
86814|Blackmaw Counter-Offensive|55|47|16|7050||||?|Gorn One Eye|||87346|
86925|Toil and Trouble|53|47|16|5250||||?||||86804|
86926|Felfire Burn, Cauldron Bubble|53|47|16|5250||||?||||86925|
86927|Running Firewater|53|47|16|5250||||?||||86926|
87288|Soft Saber Pelts|7|4|141|630|4294967373||1|?|Aldia||||
87295|Deflective Surface|52|46|4|5100|4294967373||1|?|Bernie Heisten||||
87346|Chieftain Bloodmaw|55|47|16|5650||||?|Gorn One Eye|||86798|
87451|Memories of Rockard|55|45|4|5650|8589934770|||?|||||
87491|Spark of Freedom|30|25|11|2450|4294967373|||?|Renegade Fire Elemental||||
87492|Uncanny Crystal|55|50|490|5650||||?|Torwa Pathfinder||||
87494|Microcrystal Contamination|55|45|490|5650||||?|||||
87760|Holy Diver|20|15|148|1550|4294967373||1|?|Gwennyth Bly'Leggonde||||4722,4723,4725,4727,4728,4730,4731,4732,4733
88756|Bring Back a Bang|31|25|11|2500|4294967373||1|?|Ashlan Stonesmirk||||
88807|Slay the Spitelash|48|45|16|4400|4294967373||1|?|Commander Truesong||||
88809|Preserving Eldarath|52|45|16|5100|4294967373||1|?|Commander Truesong|||88807|
88812|Reclaiming Ravencrest|55|47|16|5650|4294967373||1|?|Commander Truesong|||88807|
88813|The Head of the Serpent|55|47|16|5650|4294967373||1|?|Commander Truesong||||88809,88812
88821|Making Contact|51|47|16|490|4294967373||1|?|Commander Truesong|||88807|
88857|Saving a Sentinel|47|45|16|4200|4294967373|||?|Sentinel Keldara Sunblade||||
88884|Highborne Tablets|52|47|16|5100|4294967373|||?|Saria Fairmoon|||88917|
88917|Slithering Looters|52|47|16|5100|4294967373|||?|Saria Fairmoon|||88821|
89001|Home on the Range|48|45|16|4400|4294967373||1|?|Berdun Cliffbrew||||
89013|Gettin' Buzzed|48|45|16|4400|4294967373||1|?|Berdun Cliffbrew|||89001,91488|
89015|Deadliest Catch|56|50|16|5800|4294967373||1|?|Berdun Cliffbrew|||89228,91610|
89037|Murloc Thieves|52|47|16|5100|4294967373|||?|Saria Fairmoon|||88884|
89038|A Monumental Task|55|47|16|5650|4294967373|||?|Saria Fairmoon|||89037|
89053|Your Final Reward|55|47|16|5650|4294967373|||?|Saria Fairmoon|||89038|
89228|Winter Frontier Fishery|48|45|16|4400|4294967373||1|?|Berdun Cliffbrew|||89001,91488|
89470|Ill Tidings|55|47|16|2800|4294967373|||?||||89053|
90487|Ancient Allies|56|54|616|580||||?|Ketharas||||93747,95611
90647|The Staff of the Mountain|57|54|616|6000||||?|Ketharas||||92317,92335,92500
90702|Disturbed Grave|58|54|616|6200|4294967373|||?|||||
90750|More Work?|55|54|616|560|4294967373||1|?|Sefira Everbright|||92449,95026|
90789|Scalebeard|60|60|-161|||128||?|Archmage Xylem||||
90813|Pay Dirt!|53|50|16|6550|4294967373|||?|||||
90854|Leather for Inclement Weather|57|54|616|4500|8589934770||2|?|Zet'gan|||92449,95026|
90865|Eyes of the Watchers|58|54|616|6200||||?|Eluneth||||
90902|Rediscovering the Light|2|2|-141|85|8589934770|2|2|?|Aramis Hammerhand|||364|
91208|Coming to Terms|4|4|-141|180|8589934770|2|2|?|Aramis Hammerhand|||90902|
91209|Continue Your Training|4|4|-141|90|8589934770|2|2|?|Aramis Hammerhand||||
91282|A Second Home|11|8|-141|220|8589934770|2|2|?|Shari Stilwell||||
91285|Murlocs at the Gates|11|7|-141|880|8589934770|2|2|?|Breton Samuels||||
91294|Touring the Grounds|11|8|-141|440|8589934770|2|2|?|Breton Samuels|||91285|
91316|Making Repairs|11|8|-141|880|8589934770|2|2|?|Jorin Croge|||91294|
91317|The Tarnished|12|9|-141|910|8589934770|2|2|?|Danitha Morr|||91294|
91488|Home on the Range|48|45|16|4400|8589934770||2|?|Kurll||||
91497|Seals of the Sin'dorei|53|44|16|5250|8589934770|||?|Sin'dorei Tome of Summoning|||3505|
91500|An Explosive Gambit|55|44|16|4200|8589934770|||?|Sin'dorei Tome of Summoning|||91497|
91531|Revenge Exacted|55|44|1637|5650|8589934770||2|?|Ag'tor Bloodfist|||91500|
91538|Sin'dorei Tome of Summoning|55|44|16|560|8589934770|||?|Sin'dorei Tome of Summoning||||
91547|Sin'dorei Tome of Summoning|55|44|16|560|8589934770||2|?|Jediga|||91538|
91548|Vek'zol|55|44|4|7050|8589934770||2|?|Zevrost|||91547|
91564|Itching for a Fixing|57|54|616|3000|4294967373||1|?|Hnaz Blunderflame||||
91568|Long Walks on the Beach|51|45|16|4900|8589934770||2|?|Izvi Gildfizz||||
91569|Blue Gold|53|45|16|3950|8589934770||2|?|Izvi Gildfizz||||
91607|Pay Dirt!|53|50|16|6550|8589934770|||?|||||
91608|Gettin' Buzzed|48|45|16|4400|8589934770||2|?|Kurll|||89001,91488|
91610|Winter Frontier Fishery|48|45|16|4400|8589934770||2|?|Kurll|||89001,91488|
91611|Deadliest Catch|56|50|16|5800|8589934770||2|?|Kurll|||91610|
91685|Ley of the Land|54|45|16|6800|8589934770||2|?|Izvi Gildfizz|||91569|
91688|To the Summit of Eternity|59|54|616|640|4294967373||1|?|Sefira Everbright||||92449,92591
91696|Open Season|58|54|616|6200||||?|Barkskin Matriarch|||91698|
91697|Meet the Elders|57|54|616|600||||?|Osi Mistpaw|||93831|
91698|Barkskin Breakout|58|54|616|4650||||?|Barkskin Matriarch||||
91723|Delicate Instruments|8|6|12|530|4294967373||1|?|Hamish Bergwort||||
91724|Delicate Instruments|10|7|12|840|4294967373||1|?|Hamish Bergwort|||91723|
91725|Stolen Enchanting Supplies|10|7|12|630|4294967373||1|?|Blixie Fitzwink||||
91732|Good Steel|7|6|12|315|4294967373||1|?|Hagar Lowe||||
91733|Downstream|10|7|12|630|4294967373||1|?|Ormin Pelford||||
91734|Remote Contact|52|44|16|510|8589934770||2|?|Andron Gant||||
91735|Remote Contact|52|44|16|510|8589934770||2|?|Jes'rimon||||
91736|Applejack Still|1|1|12|||||?|||||
91737|Remote Contact|52|44|16|510|8589934770||2|?|Magatha Grimtotem||||
91738|An Apple Treat|10|7|12|630|4294967373||1|?|Sergeant De Vries||||
91740|Croaky's Head|11|7|12|880|4294967373|||?|||||
91741|Nibbled-On Book|2|1|24|85|4294967373|||?|||||
91743|Rascally Rodents|2|1|9|170|4294967373||1|?|Brother Paxton|||92124|
91745|Mining Consultant|3|1|9|25|4294967373||1|?|Brother Paxton|||91743|
91746|Elmpaw's Head|12|7|12|910|4294967373|||?|||||
91751|Rough Wolf Pelts|8|5|12|700|4294967373||1|?|Helene Peltskinner||||
91752|The Big Picture|3|1|9|315|4294967373||1|?|Kelsey Fargo|||91745|
91753|An Enchanting Lesson|7|5|12|475|4294967373||1|?|Kitta Firewind||||
91754|Rub Some Dirt In It|56|54|616|2900||||?|Hyacinth||||
91755|Leaves to Ligatures|56|54|616|5800||||?|Hyacinth||||
91758|Follow That Kobold!|4|1|9|35|4294967373||1|?|Marshal McBride|||91752|
91770|Bark Bite|56|54|616|580||||?|Hyacinth||||91754,91755
91772|Shhh! We're Hunting Kobolds|4|1|9|355|4294967373||1|?|Tordrin Sternblade|||91758|
91775|Book Return|6|1|12|680|4294967373||1|?|Marshal Dughan|||91772|
91777|Rare Books|7|1|12|790|4294967373||1|?|Marshal Dughan|||91775|
91794|Flags of Our Forebears|59|54|616|8050|8589934770||2|?|Kal'tinzan||||
91858|Diplomatic Incident|22|18|-141|435|8589934770|2|2|?|Danitha Morr||||
91859|A Curious Pair|22|18|-141|435|8589934770|2|2|?|Trevan Rol|||91858|
91860|A Grim Fate|22|18|-141|435|8589934770|2|2|?|Deathguard Baldren|||91859|
91861|Into Fenris Keep|22|18|-141|435|8589934770|2||?||||91860|
91862|Lumina Windsinger|22|18|-141|1750|8589934770|2|2|?|Lumina Windsinger|||91861|
91877|Demon Hunter's Hunter|55|55|16|560||||?|Loramus Thalipedes||||
91881|The Western Post|57|54|616|600|4294967373|||?|Curious Crow|||95316|
91882|The Grand Alliance|55|55|4|560|4294967373|||?|Ambassador Ardalan||||
91883|Spear of the Skylord|59|55|616|4800||||?|Skylord Omnuron||||
91899|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91900|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91901|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91902|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91903|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91904|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91905|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91906|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91907|A Sealed Crate|60|1|44|||||?|Marcy Baker|Dokimi|||
91920|Wild Eyes|11|10|130|440|8589934770||2|?|Quinn Yorick|||430|
91921|Return to Quinn (Again)|11|10|130|660|8589934770||2|?|Apothecary Renferrel|||91920|
91923|Celastrus the Bitter|57|54|616|7550||||?|Thylaen||||
91952|The Source of the Corruption|55|55|361|560||||?|Greta Mosshoof||||
92008|Premiere Parts|56|54|616|2900||||?|Kaylaena Springwhisper||||
92009|Crate Expectations|56|54|616|5800||||?|Nami|||92008|
92011|Rubble Rummage|58|54|616|6200||||?|Kaylaena Springwhisper|||92009|
92014|Fox Hole|57|54|616|6000|4294967373||1|?|Johun "Punchy" Dillas|||92015|
92015|Area Denial Skunks|56|54|616|1450|4294967373||1|?|Johun "Punchy" Dillas||||
92016|Rootwork|60|56|616|3300||||?|Marn Euhorn|||92017|
92017|Cleansing Winds|59|56|616|4800||||?|Marn Euhorn||||
92020|Hol'anyee's Big Book of Big Lizards|55|55|490|560||||?|Hol'anyee Marshal||||
92064|Tree Free|56|54|616|580|4294967373||1|?|Fenwick Togglespring|||92702|
92065|Blackmaw Reclamation|60|47|16554|||||?|Gatekeeper Rageroar|||86814|
92066|The Twin Bears|55|47|16554|||||?|Lorekeeper Nok||||
92067|Feeding Time!|55|45|16554|||||?|Flesh-Eating Lasher||||
92069|Claws That Rend, Tusks that Gore|58|45|16554|||||?|Ogtinc||||
92070|A Lost Memento|55|47|16554|||||?|||||
92094|Rocket Gnomes|57|52|616|600|4294967373||1|?|Wennzut Togglespring||||
92100|Anywhere But Here|58|54|616|4650||||?|Veteran of the Third War||||
92101|Lifted by Legacy|58|54|616|6200|8589934762|||?|Veteran of the Third War|||96550|
92102|Praise|58|54|616|6200|8589934762|||?|Veteran of the Third War|||92101|
92109|My First Alchemy Set|10|10|40|420|4294967373|||?|Odd Child||||
92110|My First Real Potion|10|10|40|420|4294967373|||?|Odd Child|||92109|
92111|Of Friend and Fur|57|54|616|600||||?|Brerufa|||93952|
92124|Book Inventory|2|1|9|15|4294967373||1|?|Brother Paxton|||91741|
92147|Highfeather Helper|58|55|616|6200||||?|Phoebe Highfeather||||
92169|Paying Back the Pact|59|54|616|8050||||?|Tiala Whitemane|||90647|
92171|Taking to New Heights|58|54|616|620||||?|Ketharas|||93773|
92189|Back to the Grind|57|54|616|4500|4294967373||1|?|Trigg Ironhand||||
92317|Stolen Life|58|54|616|4650||||?|Marrosis|||96939|
92328|Siegecraft|56|54|616|1450||||?|Kaylaena Springwhisper|||92011|
92329|Drum Up Trouble|60|54|616|8300||||?|Kaylaena Springwhisper|||92328|
92335|Ashes of the Legion Ascent|59|54|616|1600||||?|Renalard|||96964|
92343|Get to the Roots of It|55|45|16554||8589934770||2|?|Nara Wildmane|||92345,92346|
92344|Get to the Roots of It|55|45|16554||4294967373||1|?|Mathrengyl Bearwalker|||92345,92346|
92345|Beneath Nordrassil|55|45|16|560|4294967373||1|?|Commander Truesong||||
92346|Beneath Nordrassil|55|45|16|560|8589934770||2|?|Jediga||||
92401|A Frightened Request|22|15|16611||8589934770||2|?|Tabitha Heartweaver||||
92415|Remember That I Love You|22|15|16611||4294967373|||?|||||
92421|Light's Justice|22|15|16611||8589934770||2|?|Morbin Lightbane||||
92422|The Wrath of Rath'mael|22|15|16611||8589934770||2|?|Deathguard Kristof|||99156|
92432|An Alarming Request|33|30|279|660|4294967373|||?|Emissary Jacques||DAL||
92433|Now We're Cooking|57|54|616|3000|4294967373||1|?|Hnaz Blunderflame||||
92434|Blood in the Streets|34|30|279|270|8589934770||2|?|Magus Wordeen Voidglare|||545|
92446|Head Scratcher|60|54|616|8300|8589934770||2|?|Zet'gan|||92609|
92449|Blight No More|58|54|616|6200|4294967373||1|?|Sefira Everbright||||
92456|A Green Sample|33|24|16544||4294967373||1|?|Shylamiir||||
92457|Starving Arcane|33|24|16544||4294967373|||?|Image of Archmage Modera|||92432|
92458|Heart of Disruption|33|24|16544||4294967373|||?|Image of Archmage Modera|||92432|
92459|Friend of the Kirin Tor|33|24|279|265|4294967373|||?|Image of Archmage Modera||DAL|92458,96984|
92460|Coming of Age|1|1|16593|40||||?|Ailee Farheart||||
92461|Harmony in Balance|1|1|16593|80||||?|Rorian the Dayseeker|||92460|
92462|Infestation Investigation|2|1|16593|170||||?|Elatrell Featherlight|||92460|
92463|The Cirrusfly Queen|3|2|16593|315||||?|Elatrell Featherlight|||92462|
92464|Elemental Unrest|3|2|16593|25||||?|Rorian the Dayseeker||||
92465|Agitators|3|2|16593|250||||?|Yala Windwatcher||||
92466|Call of Earth|4|3|16593|270|8589934770|64|2|?|Windshaper Boro||||
92467|Call of Earth|4|3|16593|180|8589934770|64|2|?|Windshaper Boro|||1516,1519,92466,94373|
92468|Call of Earth|4|3|16593|355|8589934770|64||?|Minor Manifestation of Earth|||1517,1520,92467,94374|
92469|Return to Rorian|4|3|16593|35||||?|Yala Windwatcher|||92465|
92470|Foul Matriarch|5|2|16593|560||||?|Aetheen of the Gales|||92471|
92471|Aetheen of the Gales|4|4|16593|35||||?|Rorian the Dayseeker||||
92472|The Next Step|5|3|16593|225||||?|Aetheen of the Gales|||92470|
92473|Aggressive Encroachment|4|3|16593|355||||?|Valreaa Valewind|||92471|
92474|Falling With Style|2|2|16593|85|12884901888|||?|Myriaal Mistwake||||
92479|A Scribbled Letter|1|1|-81|40|1|4|1|?|Marshal McBride|||7|
92481|A Student of the Arcane|2|2|-161|85||128||?|Rorian the Dayseeker|||92461|
92482|The Way of the Hunter|2|2|-261|85||4||?|Rorian the Dayseeker|||92461|
92483|At Home in the Shadows|2|2|-162|85||8||?|Rorian the Dayseeker|||92461|
92484|Embracing the Elements|2|2|-82|85||64||?|Rorian the Dayseeker|||92461|
92485|A Student of Nature|2|2|-263|85||1024||?|Rorian the Dayseeker|||92461|
92489|Power Overwhelming|33|24|16544||4294967373||1|?|High Sorcerer Andromath||||
92500|A Bit of the Sky|58|54|616|620||||?|Skylord Omnuron|||92171|
92514|Welcome to Shen'dar Village|6|4|16593|135|8589934770|||?|Constable Aonda||||
92515|The Problem With Prideclaws|6|4|16593|540||||?|Indari Sunseam|||92514,93461|
92516|Hippogryph Harassment|7|4|16593|630||||?|Teeri Wellwind|||92514,93461|
92517|The Criminal Element|7|4|16593|475||||?|Constable Aonda|||92514,93461|
92519|Ward Restocking|36|30|45|2800|8589934770||2|?|Doctor Gregory Victor|||97539|
92528|Among the Faithful|8|5|16593|350||||?|Missionary Jasaan|||92529|
92529|Falaath Village|8|5|16593|350||||?|Sania Silverstream|||93036|
92532|The Warrior's Path|2|2|-81|85||1||?|Rorian the Dayseeker|||92461|
92533|Twisted Tools|60|56|616|6600||||?|Toron Rockhoof||||
92544|Al'Aketh Thugs|5|2|16593|560||||?|Hanaa Nightwind||||
92550|Havoc in the Highlands|8|5|16593|700||||?|Constable Aonda|||92528|
92551|Stolen Supplies|8|5|16593|530||||?|Danarii Bellowveil|||92528|
92553|Restocking the Larders|6|4|16593|405||||?|Zerril Softbreeze|||92514,93461|
92579|To Valanaar|8|6|16593|175|8589934770|||?|Constable Aonda||||92550,93927
92591|Final Death|59|57|616|6400|4294967373||1|?|Sefira Everbright||||
92592|Final Death|59|57|616|6400|8589934770||2|?|Zet'gan||||
92593|Avalanche of Corruption|59|54|616|3200|4294967373||1|?|Johun "Punchy" Dillas|||96992|
92594|Kindling, Kinda|56|54|616|4350||||?|Kaylaena Springwhisper||||
92595|The Windshapers|6|4|16593|135|8589934770||2|?|Illaya Amberwind||||
92596|The High Order|6|4|16593|135|4294967373||1|?|Rathiril Sunlance||||
92597|Reading the Leylines|4|2|16593|180|4294967296||1|?|Falorne Fallwind|||92461|
92598|The Gift of Skysight|4|2|16593|180|8589934592||2|?|Ventaari Brightwish||||
92609|Feathers in Flight|57|54|616|6000|8589934770||2|?|Zet'gan||||
92612|Aid from Moonglade|58|54|493|620||||?|Ketharas|||96131|
92640|Desperate Times|11|6|16593|660||||?|Talaanis Shadowsong|||94568|
92642|Disrupting Logistics|11|6|16593|440||||?|Yorana Windyreed|||93320|
92643|The Turncoat|11|6|16593|660||||?|Talaanis Shadowsong|||92881|
92644|Unfortunate News|11|6|16593|440||||?|Dead Cultist|||92643|
92645|Breaking the Breaker|11|6|16593|660||||?|Yorana Windyreed|||93320|
92646|Confront Lorthuna|12|7|16593|455|8589934770|||?|Valennia Stormfist|||93958|
92679|Blood Tithe|9|5|16593|390||||?|Alvarion Windfield||||
92682|Make Yourself Useful|9|5|16593|780||||?|Aamelia Windfield|||92679|
92683|Flutterfly Dust|9|5|16593|590||||?|Aamelia Windfield|||92679|
92684|Ornery Ornery Galestriders|9|5|16593|590||||?|Aamelia Windfield|||92679|
92685|The Hills Have Eyes|9|5|16593|780||||?|Aamelia Windfield||||92682,92683,92684
92693|Standing Our Ground|9|5|16593|195||||?|Aamelia Windfield|||92685|
92698|What Is My Purpose?|9|5|16593|195||||?|Malfunctioning Cyclone Construct|||92679|
92699|The Supreme Magister|9|4|16593|80|4294967373|||?|Valennia Stormfist|||92701|
92700|The Grand Skyseer|9|4|16593|80|8589934770|||?|Valennia Stormfist|||92579|
92701|To Valanaar|9|6|16593|80|4294967373|||?|Constable Aonda||||92550,93927
92702|Branch Out|56|54|616|580|4294967373||1|?|Fenwick Togglespring||||
92703|Deliver the News|9|5|16593|590||||?|Aamelia Windfield|||92693|
92706|WANTED: Bruuz|20|15|17|1950||||?|||||
92707|The Giant in the Den|33|30|45|3300|8589934770|||?|||||
92708|A Grand Adventure|12|7|16593|90|8589934770||2|?|Ayessa Dawnsinger|||92700|
92709|A Grand Adventure|12|7|16593|90|4294967373||1|?|Elaadrin Evengale|||92699|
92727|The Missing Scholar|10|4|16593|210|4294967373||1|?|Dondallion Whisperwind|||92699|
92741|Unwelcome Visitors|13|8|16593|910|4294967373||1|?|Iaadaria Bitterwind|||92699|
92742|Testing the Wells|12|9|40|455|4294967373||1|?|Alba Fairmoon||||
92743|A Conqueror's Crown|40|30|405|3150||||?|Warug|||1369|
92744|Murloc Gills|12|9|40|455|4294967373||1|?|Alba Fairmoon||||
92745|The State of the Mines|14|9|40|490|4294967373||1|?|Alba Fairmoon||||92742,92744
92747|Moonbrook Espionage|15|9|40|800|4294967373||1|?|Alba Fairmoon|||92745|
92748|Explosive Consultation|16|9|40|580|4294967373||1|?|Alba Fairmoon|||92747|
92749|A Dynamite Plan|16|9|40|580|4294967373||1|?|Sprite Jumpsprocket|||92748|
92750|Detonation at a Distance|16|9|40|115|4294967373||1|?|Sprite Jumpsprocket|||92748|
92751|Detonation at a Distance|16|9|40|115|4294967373||1|?|Jasper Fel|||92750|
92752|Explosive Consultation|16|9|40|580|4294967373||1|?|Sprite Jumpsprocket||||92749,92751
92753|Destruction in Deadmines|18|9|1581||4294967373||1|?|Alba Fairmoon|||92752|
92754|A New Need for Shadow Protection|35|30|405|2050||||?|Mirda|||1369|
92755|Mysterious Mysticism|35|30|405|2050||||?|Halea|||1370|
92811|Economic Warfare|60|1|405|||||?|Gorhak|||93226,94872|
92812|Economic Warfare|60|1|405|||||?|Molkar|||93227,94873|
92814|I Need a Tailor|35|30|405|2050||||?|Molkar|||1370|
92817|Leather Technique|35|30|405|2050||||?|Talra|||1370|
92818|Big, No, MASSIVE Iron Axes|35|30|405|2050||||?|Grolkar|||1369|
92819|Destruction in Deadmines|18|9|40|135|4294967373||1|?|Alba Fairmoon|||92753|
92833|Ve'han's Fall|60|54|616|8300||||?|Tiala Whitemane|||92169|
92834|Avenged Tenfold|11|6|16593|880|4294967373||1|?|Elaadrin Evengale|||92840|
92840|Catching Wind|11|5|16593|880|4294967373||1|?|Elaadrin Evengale|||99260|
92841|Valley of Bones|40|30|16651|315||||?|Warug|||92743|
92842|A Cousin Abroad|55|55|28|560||||?|Argent Officer Pureheart||||
92844|Mountain of Bones|42|35|16651|3450||||?|Orgrul|||92841|
92846|Outcast Necromancers|40|30|16651|2350||||?|Orgrul|||92841|
92847|Corrupting Tears|42|35|16651|3450||||?|Orgrul||||92844,92846
92849|The Missing Scholar|10|4|16593|840|4294967373|||?||||92727|
92850|The Missing Scholar|10|4|16593|840|4294967373||1|?|Fillion Flamebreeze|||92849|
92858|WANTED: Ohk'zi|43|39|357|4450|4294967373|||?|||||
92859|Shroud of the Winter Wilds|60|55|618|3300||||?|Evie Whirlbrew||||
92860|In Service of Zephras|12|6|16593|225|4294967373||1|?|Elaadrin Evengale|||92840|
92867|Ground to Keep|39|32|45|3000|4294967373|||?|Groundskeeper Lomar||||
92871|In Service of Zephras|11|6|16593|220|8589934770||2|?|Ayessa Dawnsinger|||93746|
92872|Dutiful Steps|38|32|45|2850|4294967373||1|?|Caretaker Alaric||||
92873|Proof of Concept|41|35|16651|2450||||?|Orgrul|||92847|
92878|Lost for Words|43|36|357|4450|8589934770||2|?|Blaise Montgomery||||
92880|Return to Valanaar|11|6|16593|440||||?|Yorana Windyreed||||92642,92645
92881|The High Elder's Request|11|6|16593|90||||?|Valennia Stormfist|||92880|
92893|No Mercy for the Weak|42|35|16651|2550||||?|Orgrul|||92873|
92894|Bone Raising|40|35|16651|2350||||?|Orgrul|||92873|
92909|Harvesting the Harvesters|15|8|40|800|4294967373||1|?|Ozwin Ironsprocket||||
92910|Harvesting the Harvesters|15|8|40|800|4294967373|||?|||||
92911|Harvesting the Harvesters|15|8|40|1050|4294967373||1|?|Ozwin Ironsprocket|||92910|
92914|Strange Pylons|43|35|16651|3600||||?|||||
92947|Making Our Move|12|7|16593|910||||?|Valennia Stormfist|||93065|
92959|The Dying Ancients|56|55|616|7300||||?|Fraxinus|||91770|
92960|Siphoned Ephemeral Essence|59|54|616|6400||||?|Elaena Moonwhisper||||
93016|A Brief History Lesson|43|35|16651|360||||?|Mordent Evenshade|||96018|
93030|The Knight of Mourning|58|50|85|620|8589934770|2||?|Knight of Mourning||||
93034|Valley of Bones|38|30|16651|285||||?|Uthek the Wise|||1373|
93035|Ravaging Ravagers|38|35|16651|1450||||?|Nerlokh|||93034|
93036|Infiltrating the Cult|8|5|16593|70||||?|Constable Aonda|||92517|
93037|Outing Outcasts|40|35|16651|2350||||?|Nerlokh|||93034|
93041|Facing the Truth|38|35|16651|710||||?|Nerlokh||||93035,93037
93044|A Cleansing Cry|38|35|405|2150||||?|Uthek the Wise|||93041|
93045|Test Your Theory|38|35|405|710||||?|Uthek the Wise|||93044|
93058|Saving Our Own|42|35|16651|2550||||?|Nerlokh|||93045|
93062|Bone Burying|42|35|16651|3450||||?|Nerlokh|||93045|
93065|Prepare for Battle|12|7|16593|455||||?|Valennia Stormfist|||92640|
93066|Bristleback Retreat|43|35|16651|3600||||?|Orgrul||||92893,92894
93072|Long-Term Solutions|43|30|16651|3600||||?|Hagiak|||93066|
93089|What Comes Next|13|7|16593|90|4294967373|||?|Talaanis Shadowsong|||94369|
93090|What Comes Next|13|7|16593|455|8589934770|||?|Talaanis Shadowsong|||93836|
93122|Checking Things Out|43|35|16651|360||||?|Nerlokh||||93058,93062
93125|Going Home|43|35|16651|2700||||?|Rokren||||93058,93062
93127|Summit Sentries|60|54|616|4950||||?|Tiala Whitemane|||93407|
93128|Khan Jehn|42|35|405|3450||||?|Nerlokh|||93122|
93129|Threat of Starvation|43|30|16651|1800||||?|Hagiak|||93066|
93159|The Strange Hermit|13|8|16593|230||||?|Strange Hermit||||
93160|The Forest's Bounty|13|8|16593|680||||?|Strange Hermit|||93159|
93161|The Ancient Hilt|1|1|16593|||||?|||||
93162|Head of the Obliterator|40|40|51|||||?|||||
93165|Mercy Falls on Deaf Ears|13|8|16593|910||||?|Vayn Moongaze|||94484,94493|
93172|Free the Hollows|13|8|16593|680||||?|Strange Hermit|||93159|
93176|My Little Friends|35|25|8|2750||||?|Amaryllis Webb||||
93188|Return to Orgrul|43|30|16651|360||||?|Hagiak||||93072,93129
93196|Khan Jehn|42|35|405|3450||||?|Orgrul|||93188|
93197|Mending Communications|58|56|616|3100||||?|Sebelia||||
93224|Carved Centaur Totems|40|30|405|2350|4294967373||1|?|Captain Pentigast||||
93225|Carved Centaur Totems|40|30|405|2350|8589934770||2|?|Gurda Wildmane||||
93226|Buying Friendship: Magram|45|30|405|390||||?|Captain Pentigast|Gorhak||93224,93225|
93227|Buying Friendship: Gelkis|45|30|405|390||||?|Captain Pentigast|Molkar||93224,93225|
93269|Top of the Post|58|56|616|620||||?|Innkeeper Vizzie|||93406|
93314|The Gods of the Summit|60|60|16597|||||?|Jereman||||
93317|Crab Season|9|4|16593|590||||?|Nyalah Brightfire||||
93318|WANTED: Vulgara the Insatiable|9|4|16593|780||||?||||92514,93461|
93319|Pilfered Windstones|7|4|16593|475||||?|Teeri Wellwind|||92514,93461|
93320|Tower Defense|11|6|16593|440||||?|Valennia Stormfist|||92860,92871|
93341|Forlorn Gardens|43|35|16651|1800||||?|Mithera|||93394|
93362|What They've Done to My Peonies|43|35|16651|3600||||?|Mithera|||93341|
93383|Contents Under Pressure|57|54|616|1500|4294967373|||?|Personal Survival Pack|||96559|
93394|Meeting the Magister|43|35|16651|360||||?|Mordent Evenshade|||93016|
93404|Rot and Regret|49|35|2100|||||?|Woodwyrd|||93594|
93406|Unfrozen Deliveries|56|56|616|4350||||?|Innkeeper Vizzie|||93197|
93407|A Thorn in the Paw|60|57|616|6600||||?|Tiala Whitemane||||
93422|Blackthorne Blackout|60|54|616|8300||||?|Rhylin Stonethorn||||
93429|Blood of My Blood|35|30|8|2750||||?|Karana||||
93430|Taking the Bait Back|35|30|8|2050||||?|Pelluk||||
93443|Lost Shipping Crate|36|36|33|280|4294967373|||?|||||
93444|Bait the Beast|60|56|616|8300||||?|Fayran Elthas||||92329,92533,93407
93450|Phantasmal Problems|42|35|16651|860||||?|Vindael|||93394|
93459|More Al'Aketh Ears|13|8|16593|||||?|Vayn Moongaze|||93165|
93461|Welcome to Shen'dar Village|6|4|16593|135|4294967373|||?|Constable Aonda||||
93464|The Visiting Mage|38|30|8|1450||||?|Magtoor|||1389|
93465|Notes on Draenethyst|40|30|405|3150||||?|Azore Aldamort|||93464|
93510|Wake Memories|58|54|616|6200|4294967381|||?|Veteran of the Third War|||96550|
93521|Challenger of the Gods|60|57|616|1650||||?||||92169|
93546|Spectral Iron Ore|42|35|16651|2550||||?|Vindael|||93450|
93547|A Thorny Solution|60|57|616|1650||||?|Tiala Whitemane|||93407|
93551|Praise|58|54|616|6200|4294967381|||?|Veteran of the Third War|||93510|
93552|Harvesting Windstones|4|2|16593|355||||?|Dalia the Collector|||92461|
93567|Ends Meet|58|56|616|3100||||?|Veteran of the Third War|||92102|
93568|Partially Digested Collar|45|35|16651|3900||||?|||||
93572|To Serve The Draenei|55|45|4|5650||||?|Kum'isha the Collector|||93685|
93574|Corpsefeeder's Carapace|45|35|16651|4850||||?|||||
93584|Cult Closure|60|56|616|6600||||?|Thisalee Crow||||
93585|This Light of Mine|34|30|8|2700|4294967373||1|?|Father Tuttle||||
93594|Word of the Woods|43|35|16651|360||||?|Mithera|||93341|
93601|Passing the Blame|45|35|16651|390||||?|Woodwyrd|||93404|
93604|Agamaggan's Blood|45|35|722|||||?|Kog'thug the Brave||RFK|93601|
93606|Not on Squealing Terms|45|35|16651|3900||||?|Kog'thug the Brave|||93604|
93609|Forlorn Necklace|45|35|16651|4850||||?||||93606|
93615|Kits and Cats|57|54|616|4500||||?|Shalla'kal||||
93617|Prey and Predator|57|54|616|3000||||?|Kala'th|||96978|
93644|Tattered Journal|45|35|16651|3900||||?|||||
93663|Lost in Transit|35|30|8|1350|8589934770||2|?|Dar||||
93678|Abridged Notes on Draenethyst|40|30|405|1550||||?|Azore Aldamort|||93465|
93679|Visions of Another|55|45|8|560||||?|Magtoor|||93678|
93680|Key to the City|33|30|279||8589934770||2|?|Magus Wordeen Voidglare||||
93684|The Found One|55|45|4|2800||||?|Magtoor|||93679|
93685|To Serve Kum'isha|55|45|4|8450||||?|Kum'isha the Collector|||93684|
93686|Kum'isha's Endeavors|55|45|4|5650||||?|Kum'isha the Collector|||93572|
93735|The Broken Construct|9|4|16593|590|8589934770||2|?|Ayessa Dawnsinger|||92700|
93736|Unwelcome Spirits|9|4|16593|780|8589934770||2|?|Endaria Mistgaze|||92700|
93737|The Broken Construct|9|4|16593|780|8589934770||2|?|Riaani Nightwind|||93735|
93738|The Broken Construct|9|4|16593|590|8589934770||2|?|Riaani Nightwind|||93737|
93739|Exploring the Horde|13|7|1637|1150|8589934592||2|?|Thrall|||95350|
93740|Blood for Blood|11|6|16593|660|8589934770||2|?|Ayessa Dawnsinger|||93746|
93746|A Firm Response|9|4|16593|590|8589934770||2|?|Ayessa Dawnsinger|||93738|
93747|Violence Into Verdure|56|54|616|1450||||?|Ketharas|||95568|
93759|The Bounty of Nature|56|54|616|4350||||?|Ketharas||||94479,95568,95569
93773|The Pact|58|54|616|3100||||?|Dendrite Starblaze|||95006|
93786|A Message in Blood|36|35|16591|2800|8589934770||2|?|Krom'rosh||||
93787|Food for the Taking|36|36|16591|2800|8589934770||2|?|Krom'rosh||||
93788|Borrowed Blades|38|36|16591|2850|8589934770||2|?|Kreza Darkthorn||||
93791|Speak with Belann|10|10|-161|420|4294967373|128||?|Anathamaas Aetherwind||||
93797|Boughs in the Wind|10|10|-161|840|4294967373|128||?|Belann Windwood|||93791|
93825|Barkbound Blessings|57|54|616|6000||||?|Suma Mossmane|||91697|
93826|Deal Dread to Deadwood|57|54|616|6000||||?|Elder Mistpaw|||91697|
93827|Windswept Wards|58|54|616|6200||||?|Thobon Sapclaw|||91697|
93828|Herbs of the Hollow|57|54|616|3000||||?|Fennar Mossmane||||
93830|Water of Hyjal|57|54|616|3000||||?|Fennar Mossmane||||
93831|Sweetpaw Jam|57|54|616|4500||||?|Osi Mistpaw|||92111|
93832|Shatter the Stonewatchers|58|54|616|4650||||?|Elder Mistpaw||||
93833|Wicked Wisdom|57|54|616|4500||||?|Elder Pinespeaker||||
93834|Burrow Beetles|57|54|616|3000||||?|Dala Fairmaw||||
93835|Confront Lorthuna|12|7|16593|455|4294967373|||?|Valennia Stormfist|||93958|
93836|The Fate of Zephras|12|7|16593|455|8589934770||2|?|Ayessa Dawnsinger|||92646|
93848|Work Well Done|60|54|616|6600||||?|Tiala Whitemane|||92833|
93862|Crate Return|60|1|44|||||?|Marcy Baker|Dokimi|||
93925|Beads for Brerufa|57|54|361|||||?|Brerufa|||93952|
93926|The Western Watch|8|5|16593|350||||?|Constable Aonda|||92528|
93927|A Last Request|8|5|16593|530||||?|Peacekeeper Vaaniel|||93926|
93948|Deliver the Signet|9|6|16593|390||||?|Constable Aonda||||92550,93927
93949|Bugged|8|6|16593|700||||?|Valennia Stormfist|||93948|
93951|A Little Beauty|7|4|16593|475||||?|Taleen Shimmerthread|||92514,93461|
93952|Balance Through Strength|57|54|616|4500||||?|Brerufa||||
93958|The Inner Sanctum|12|7|16593|910||||?|Hyusaa Quickbreeze|||92947|
93963|Exploring the Alliance|13|7|1519|1150|4294967296||1|?|Highlord Bolvar Fordragon|||94947|
93971|Farholde Scouting Report|45|36|16591|4850|8589934770|||?|||||
93976|The Goblin Trader|36|36|16591|280|8589934770||2|?|Kreza Darkthorn|||93788|
94003|The Skybreaker Bulwark|10|10|-81|840|12884901888|1||?|Seena Skybreaker||||
94004|Craftsman's Writ: Elixir of Ogre's Strength|60|10|16941|||||?|||||
94006|The Great Ursera Spirit|10|10|-263|840|12884901888|1024||?|Lotheluum Starbreeze||||
94007|Taming the Beast|10|10|-261|210|12884901888|4||?|Elayaa Easewind||||
94013|Taming the Beast|10|10|-261|840|12884901888|4||?|Quel'ana Quickgale|||94979|
94050|Training the Beast|10|10|-261|420|12884901888|4||?|Quel'ana Quickgale|||94013|
94212|Craftsman's Writ: Elixir of Wisdom|60|10|16941|||||?|||||
94213|Craftsman's Writ: Lesser Mana Potion|60|10|16941|||||?|||||
94214|Craftsman's Writ: Shadow Protection Potion|60|10|16941|||||?|||||
94215|Craftsman's Writ: Free Action Potion|60|10|16941|||||?|||||
94216|Craftsman's Writ: Elixir of Lesser Agility|60|10|16941|||||?|||||
94217|Craftsman's Writ: Lesser Troll's Blood Elixir|60|10|16941|||||?|||||
94218|Craftsman's Writ: Elixir of Defense|60|10|16941|||||?|||||
94219|Craftsman's Writ: Draught of Water Breathing|60|10|16941|||||?|||||
94220|Craftsman's Writ: Pearl-Handled Dagger|60|10|16941|||||?|||||
94221|Craftsman's Writ: Golden Rod|60|10|16941|||||?|||||
94222|Craftsman's Writ: Iridescent Hammer|60|10|16941|||||?|||||
94223|Craftsman's Writ: Silver Skeleton Key|60|10|16941|||||?|||||
94224|Craftsman's Writ: Heavy Bronze Mace|60|10|16941|||||?|||||
94225|Craftsman's Writ: Rough Bronze Leggings|60|10|16941|||||?|||||
94226|Craftsman's Writ: Green Iron Gauntlets|60|10|16941|||||?|||||
94227|Craftsman's Writ: Big Bronze Knife|60|10|16941|||||?|||||
94228|Craftsman's Writ: Green Iron Boots|60|10|16941|||||?|||||
94229|Craftsman's Writ: Ornate Spyglass|60|10|16941|||||?|||||
94230|Craftsman's Writ: Explosive Sheep|60|10|16941|||||?|||||
94231|Craftsman's Writ: Moonsight Rifle|60|10|16941|||||?|||||
94232|Craftsman's Writ: Minor Recombobulator|60|10|16941|||||?|||||
94233|Craftsman's Writ: Practice Lock|60|10|16941|||||?|||||
94234|Craftsman's Writ: Shadow Goggles|60|10|16941|||||?|||||
]==],
[==[
94235|Craftsman's Writ: Gnomish Universal Remote|60|10|16941|||||?|||||
94236|Craftsman's Writ: Big Bronze Bomb|60|10|16941|||||?|||||
94237|Craftsman's Writ: Crafted Solid Shot|60|10|16941|||||?|||||
94238|Craftsman's Writ: Heavy Leather Ball|60|10|16941|||||?|||||
94239|Craftsman's Writ: Fine Leather Pants|60|10|16941|||||?|||||
94240|Craftsman's Writ: Herbalist's Gloves|60|10|16941|||||?|||||
94241|Craftsman's Writ: Dark Leather Tunic|60|10|16941|||||?|||||
94242|Craftsman's Writ: Pilferer's Gloves|60|10|16941|||||?|||||
94243|Craftsman's Writ: Heavy Quiver|60|10|16941|||||?|||||
94244|Craftsman's Writ: Dark Leather Shoulders|60|10|16941|||||?|||||
94245|Craftsman's Writ: Barbaric Gloves|60|10|16941|||||?|||||
94246|Craftsman's Writ: Red Whelp Gloves|60|10|16941|||||?|||||
94247|Craftsman's Writ: Lesser Wizard's Robe|60|10|16941|||||?|||||
94248|Craftsman's Writ: Blue Overalls|60|10|16941|||||?|||||
94249|Craftsman's Writ: Azure Silk Hood|60|10|16941|||||?|||||
94250|Craftsman's Writ: Small Silk Pack|60|10|16941|||||?|||||
94251|Craftsman's Writ: Phoenix Pants|60|10|16941|||||?|||||
94252|Craftsman's Writ: Red Woolen Boots|60|10|16941|||||?|||||
94253|Craftsman's Writ: Colorful Kilt|60|10|16941|||||?|||||
94254|Craftsman's Writ: Greater Adept's Robe|60|10|16941|||||?|||||
94255|Craftsman's Writ: Spider Silk Slippers|60|10|16941|||||?|||||
94256|Craftsman's Writ: Frost Protection Potion|60|20|16941|||||?|||||
94257|Craftsman's Writ: Lesser Invisibility Potion|60|20|16941|||||?|||||
94258|Craftsman's Writ: Lesser Stoneshield Potion|60|20|16941|||||?|||||
94259|Craftsman's Writ: Nature Protection Potion|60|20|16941|||||?|||||
94260|Craftsman's Writ: Catseye Draught|60|20|16941|||||?|||||
94261|Craftsman's Writ: Great Rage Potion|60|20|16941|||||?|||||
94262|Craftsman's Writ: Mana Potion|60|20|16941|||||?|||||
94263|Craftsman's Writ: Fire Protection Potion|60|20|16941|||||?|||||
94264|Craftsman's Writ: Shadow Oil|60|20|16941|||||?|||||
94265|Craftsman's Writ: Goblin Rocket Fuel|60|20|16941|||||?|||||
94266|Craftsman's Writ: Elixir of Agility|60|20|16941|||||?|||||
94267|Craftsman's Writ: Wildvine Potion|60|20|16941|||||?|||||
94268|Craftsman's Writ: Steel Plate Helm|60|20|16941|||||?|||||
94269|Craftsman's Writ: Inlaid Mithril Cylinder|60|20|16941|||||?|||||
94270|Craftsman's Writ: Steel Weapon Chain|60|20|16941|||||?|||||
94271|Craftsman's Writ: Ornate Mithril Shoulders|60|20|16941|||||?|||||
94272|Craftsman's Writ: Blue Glittering Axe|60|20|16941|||||?|||||
94273|Craftsman's Writ: Moonsteel Broadsword|60|20|16941|||||?|||||
94274|Craftsman's Writ: Golden Scale Coif|60|20|16941|||||?|||||
94275|Craftsman's Writ: Solid Sharpening Stone|60|20|16941|||||?|||||
94276|Craftsman's Writ: Wicked Mithril Blade|60|20|16941|||||?|||||
94277|Craftsman's Writ: Truesilver Rod|60|20|16941|||||?|||||
94278|Craftsman's Writ: Golden Scale Gauntlets|60|20|16941|||||?|||||
94279|Craftsman's Writ: Heavy Mithril Axe|60|20|16941|||||?|||||
94280|Craftsman's Writ: Mechanical Dragonling|60|20|16941|||||?|||||
94281|Craftsman's Writ: Advanced Target Dummy|60|20|16941|||||?|||||
94282|Craftsman's Writ: Craftsman's Monocle|60|20|16941|||||?|||||
94283|Craftsman's Writ: Goblin Land Mine|60|20|16941|||||?|||||
94284|Craftsman's Writ: Catseye Ultra Goggles|60|20|16941|||||?|||||
94285|Craftsman's Writ: Unstable Trigger|60|20|16941|||||?|||||
94286|Craftsman's Writ: Flash Bomb|60|20|16941|||||?|||||
94287|Craftsman's Writ: Fire Goggles|60|20|16941|||||?|||||
94288|Craftsman's Writ: Mithril Frag Bomb|60|20|16941|||||?|||||
94289|Craftsman's Writ: Gyromatic Micro-Adjuster|60|20|16941|||||?|||||
94290|Craftsman's Writ: Mechanical Repair Kit|60|20|16941|||||?|||||
94291|Craftsman's Writ: Dark Iron Bomb|60|20|16941|||||?|||||
94292|Craftsman's Writ: Comfortable Leather Hat|60|20|16941|||||?|||||
94293|Craftsman's Writ: Guardian Cloak|60|20|16941|||||?|||||
94294|Craftsman's Writ: Dusky Bracers|60|20|16941|||||?|||||
94295|Craftsman's Writ: Wild Leather Helmet|60|20|16941|||||?|||||
94296|Craftsman's Writ: Wild Leather Shoulders|60|20|16941|||||?|||||
94297|Craftsman's Writ: Quickdraw Quiver|60|20|16941|||||?|||||
94298|Craftsman's Writ: Swift Boots|60|20|16941|||||?|||||
94299|Craftsman's Writ: Nightscape Shoulders|60|20|16941|||||?|||||
94300|Craftsman's Writ: Big Voodoo Mask|60|20|16941|||||?|||||
94301|Craftsman's Writ: Big Voodoo Robe|60|20|16941|||||?|||||
94302|Craftsman's Writ: Turtle Scale Breastplate|60|20|16941|||||?|||||
94303|Craftsman's Writ: Thick Leather Ammo Pouch|60|20|16941|||||?|||||
94304|Craftsman's Writ: Mageweave Bag|60|20|16941|||||?|||||
94305|Craftsman's Writ: Shadoweave Gloves|60|20|16941|||||?|||||
94306|Craftsman's Writ: Crimson Silk Robe|60|20|16941|||||?|||||
94307|Craftsman's Writ: Shadoweave Robe|60|20|16941|||||?|||||
94308|Craftsman's Writ: Enchanted Mageweave Pouch|60|20|16941|||||?|||||
94309|Craftsman's Writ: Star Belt|60|20|16941|||||?|||||
94310|Craftsman's Writ: Black Mageweave Vest|60|20|16941|||||?|||||
94311|Craftsman's Writ: Red Mageweave Pants|60|20|16941|||||?|||||
94312|Craftsman's Writ: Orange Martial Shirt|60|20|16941|||||?|||||
94313|Craftsman's Writ: White Bandit Mask|60|20|16941|||||?|||||
94314|Craftsman's Writ: Cindercloth Robe|60|20|16941|||||?|||||
94315|Craftsman's Writ: Earthen Silk Belt|60|20|16941|||||?|||||
94316|Craftsman's Writ: Potion of Demonslaying|60|35|16941|||||?|||||
94317|Craftsman's Writ: Dreamless Sleep Potion|60|35|16941|||||?|||||
94318|Craftsman's Writ: Greater Fire Protection Potion|60|35|16941|||||?|||||
94319|Craftsman's Writ: Draught of Detect Demon|60|35|16941|||||?|||||
94320|Craftsman's Writ: Gift of Arthas|60|35|16941|||||?|||||
94321|Craftsman's Writ: Flask of Chromatic Resistance|60|35|16941|||||?|||||
94322|Craftsman's Writ: Limited Invulnerability Potion|60|35|16941|||||?|||||
94323|Craftsman's Writ: Major Rejuvenation Potion|60|35|16941|||||?|||||
94324|Craftsman's Writ: Distilled Firewater|60|35|16941|||||?|||||
94325|Craftsman's Writ: Radiant Circlet|60|35|16941|||||?|||||
94326|Craftsman's Writ: Radiant Belt|60|35|16941|||||?|||||
94327|Craftsman's Writ: Orcish War Leggings|60|35|16941|||||?|||||
94328|Craftsman's Writ: Mithril Spurs|60|35|16941|||||?|||||
94329|Craftsman's Writ: Imperial Plate Chest|60|35|16941|||||?|||||
94330|Craftsman's Writ: Darkrune Gauntlets|60|35|16941|||||?|||||
94331|Craftsman's Writ: Huge Thorium Battleaxe|60|35|16941|||||?|||||
94332|Craftsman's Writ: Arcanite Skeleton Key|60|35|16941|||||?|||||
94333|Craftsman's Writ: Ebon Shiv|60|35|16941|||||?|||||
94334|Craftsman's Writ: Masterwork Target Dummy|60|35|16941|||||?|||||
94335|Craftsman's Writ: Green Lens|60|35|16941|||||?|||||
94336|Craftsman's Writ: Lifelike Mechanical Toad|60|35|16941|||||?|||||
94337|Craftsman's Writ: Gnomish Alarm-O-Bot|60|35|16941|||||?|||||
94338|Craftsman's Writ: Goblin Jumper Cables XL|60|35|16941|||||?|||||
94339|Craftsman's Writ: Field Repair Bot 74A|60|35|16941|||||?|||||
94340|Craftsman's Writ: Truesilver Transformer|60|35|16941|||||?|||||
94341|Craftsman's Writ: Sniper Scope|60|35|16941|||||?|||||
94342|Craftsman's Writ: Tranquil Mechanical Yeti|60|35|16941|||||?|||||
94343|Craftsman's Writ: Wicked Leather Pants|60|35|16941|||||?|||||
94344|Craftsman's Writ: Gordok Ogre Suit|60|35|16941|||||?|||||
94345|Craftsman's Writ: Volcanic Breastplate|60|35|16941|||||?|||||
94346|Craftsman's Writ: Runic Leather Headband|60|35|16941|||||?|||||
94347|Craftsman's Writ: Wicked Leather Bracers|60|35|16941|||||?|||||
94348|Craftsman's Writ: Chimeric Vest|60|35|16941|||||?|||||
94349|Craftsman's Writ: Heavy Scorpid Helm|60|35|16941|||||?|||||
94350|Craftsman's Writ: Runic Leather Bracers|60|35|16941|||||?|||||
94351|Craftsman's Writ: Frostsaber Boots|60|35|16941|||||?|||||
94352|Craftsman's Writ: Wizardweave Turban|60|35|16941|||||?|||||
94353|Craftsman's Writ: Runecloth Bag|60|35|16941|||||?|||||
94354|Craftsman's Writ: Runecloth Boots|60|35|16941|||||?|||||
94355|Craftsman's Writ: Tuxedo Jacket|60|35|16941|||||?|||||
94356|Craftsman's Writ: Felcloth Boots|60|35|16941|||||?|||||
94357|Craftsman's Writ: Cenarion Herb Bag|60|35|16941|||||?|||||
94358|Craftsman's Writ: Shadoweave Mask|60|35|16941|||||?|||||
94359|Craftsman's Writ: Ghostweave Vest|60|35|16941|||||?|||||
94360|Craftsman's Writ: Soul Pouch|60|35|16941|||||?|||||
94369|The Fate of Zephras|12|7|16593|90|4294967373||1|?|Elaadrin Evengale|||93835|
94373|Call of Earth|4|4|-82|270|4294967373|64|1|?|Teo Hammerstorm||||
94374|Call of Earth|4|4|-82|270|4294967373|64|1|?|Teo Hammerstorm|||1516,1519,92466,94373|
94375|Call of Earth|4|4|-82|445|4294967373|64||?|Minor Manifestation of Earth|||1517,1520,92467,94374|
94399|Ravasaur Provisions|60|58|490||8589934770||2|?|Mor'vek||||
94400|Silithid Intrusion|60|58|490||8589934770||2|?|Mor'vek||||
94401|Stomping Giants|60|58|490||8589934770||2|?|Mor'vek||||
94411|Meddlesome Mages|6|4|16593|405|8589934770||2|?|Illaya Amberwind|||92595|
94413|A Magical Affront|6|4|16593|540|4294967373||1|?|Rathiril Sunlance|||92596|
94414|The Anchors of Zephras|2|2|16593|85||||?|Halaan Hawk-Eye||||
94427|A Lesson in Divinity|12|12|-141|225|8589934770|2|2|?|Danitha Morr||||
94434|A Lesson in Divinity|12|12|-141|910|8589934770|2|2|?|Tanis Alderwood|||94427|
94435|A Lesson in Divinity|12|12|-141|225|8589934770|2|2|?|Tanis Alderwood|||94434|
94436|A Lesson in Divinity|12|12|-141|90|8589934770|2|2|?|Danitha Morr|||94435|
94438|A Lesson in Divinity|12|12|-141|910|8589934770|2|2|?|Deathguard Billmuth|||94436|
94440|A Lesson in Divinity|12|12|-141|680|8589934770|2|2|?|Deathguard Falgan|||94438|
94441|A Lesson in Divinity|12|12|-141|225|8589934770|2|2|?|Deathguard Billmuth|||94440|
94449|Call of Fire|10|10|-82|420|4294967373|64|1|?|Eldrun Stormbreaker||||
94465|Call of Fire|11|10|-82|660|4294967373|64|1|?|Bruegs Kindleborn||||
94466|Call of Fire|14|10|-82|980|4294967373|64|1|?|Braldir Ashmantle|||94465|
94467|Call of Fire|14|10|-82|1250|4294967373|64|1|?|Braldir Ashmantle|||94466|
94468|Call of Fire|14|10|-82|1250|4294967373|64||?||||94467|
94472|Earth Sapta|4|4|-82||4294967373|64|1|?|Teo Hammerstorm|||94373|
94473|Fire Sapta|13|10|-82||4294967373|64|1|?|Braldir Ashmantle|||94466|
94479|One Person's Trash|56|54|616|580||||?|||||
94480|A Gift From Our Enemies|36|36|16591|280|8589934770||2|?|Krom'rosh|||93787|
94481|A Serving of Strength|38|36|16591|2150|8589934770||2|?|Gorg|||94480|
94483|Show Them How It's Done|39|36|16591|3000|8589934770||2|?|Krom'rosh||||93786,93787
94484|Unnerving Silence|11|8|16593|220||||?|Lotheluum Starbreeze||||
94485|Tears of the Lady|12|8|16593|225||||?|Elegael Thornpaw|||94484,94493|
94486|Feathers for Binding|11|8|16593|880||||?|Elegael Thornpaw|||94484,94493|
94487|Unwanted and Unworthy|11|8|16593|880||||?|Elegael Thornpaw|||94484,94493|
94488|The Ties That Bind|11|8|16593|880||||?|Elegael Thornpaw||||94485,94486,94487
94489|The Wounds of Betrayal|12|8|16593|910||||?|Elegael Thornpaw||||94485,94486,94487
94490|Ripped Missive|12|9|16593|910||||?|||||94485,94486,94487
94491|The Fate of the Den|12|8|16593|455||||?|Elegael Thornpaw|||94490|
94493|A Sacrifice in Vain|11|8|16593|220||||?|Elegael Thornpaw||||
94494|Call of Water|20|20|-82|780|4294967373|64|1|?|Eldrun Stormbreaker||||
94495|Call of Water|22|20|-82|435|4294967373|64|1|?|Norric Lochthane|||94494|
94497|Call of Water|22|20|-82|870|4294967373|64|1|?|Hervdana Saegrund|||94495|
94499|Call of Water|22|20|-82|1300|4294967373|64|1|?|Hervdana Saegrund|||94497|
94500|Call of Water|23|20|-82|1400|4294967373|64|1|?|Hervdana Saegrund|||94499|
94501|Call of Water|23|20|-82|460|4294967373|64|1|?|Hervdana Saegrund|||94500|
94502|Call of Water|23|20|-82|1400|4294967373|64|1|?|Norric Lochthane|||94501|
94503|Call of Water|23|20|-82|185|4294967373|64||?||||94502|
94504|Barkskin Beginnings|57|54|616|3000||||?|Elder Mistpaw|||92111|
94505|Call of Water|23|20|-82|2750|4294967373|64||?|Minor Manifestation of Water|||94503|
94532|Gnoll Infestation|38|36|16591|2850|8589934770||2|?|Neza Bloodsnout|||96109|
94533|Snargl's Snout|40|36|16591|3150|8589934770||2|?|Neza Bloodsnout|||96109|
94535|Bristle Hills Bandits|38|36|16591|2850|8589934770||2|?|Kreza Darkthorn|||96109|
94556|Jom-jom's Escape|42|36|16591|4300|8589934770||2|?|Jom-jom||||
94568|The Cult's True Plans|11|6|16593|440||||?|Talaanis Shadowsong|||92644|
94613|My Kingdom for a Horse|38|36|16591|285|4294967373||1|?|Demar Brant||||
94614|Freshwater Fiends|38|36|16591|2850|4294967373||1|?|Benjy Wheeler||||
94615|Foal Play|38|36|16591|1450|4294967373||1|?|Benjy Wheeler|||94613|
94616|Water Sapta|20|20|-82||4294967373|64|1|?|Norric Lochthane|||94501|
94617|Coyote Huntin'|38|36|16591|2850|4294967373||1|?|Benjy Wheeler|||94615|
94618|Wheeler's Fleeing Steeds|38|36|16591|1450|4294967373||1|?|Benjy Wheeler|||94615|
94638|Strength and Mercy|10|10|-263|840|12884901888|1024||?|Urs'endris|||94006|
94668|Bloodmaster's Ring|41|36|16591|330|8589934770||2|?|Clugfist||||95424,95425
94669|Pay to Play|41|36|16591|330|8589934770|||?|Jezap Jinglesprocket|||94668|
94670|Bloodmaster's Ring|41|36|16591|4100|8589934770|||?|Jezap Jinglesprocket|||94669|
94672|Encroaching Twilight|41|36|16591|3300|8589934770||2|?|Tran'gul|||94483|
94678|Gnoll Infestation|38|36|16591|2850|4294967373||1|?|Cedric Dalton||||
94679|Snargl's Snout|40|36|16591|3150|4294967373||1|?|Cedric Dalton||||
94680|Twilight Missives|41|36|16591|2450|8589934770||2|?|Tran'gul|||94483|
94727|Digging for Answers|40|36|16591|315|8589934770||2|?|Tran'gul||||94672,94680
94733|Our Ogre Friend|41|36|16591|330|8589934770|||?|Jezap Jinglesprocket|||94964|
94734|A Boar's Delight|41|36|16591|3300|8589934770||2|?|Gobam|||94733|
94737|A Treat for a Friend|41|36|16591|330|8589934770||2|?|Gobam|||94734|
94739|Bloodmaster's Ring|42|36|16591|4300|8589934770|||?|Jezap Jinglesprocket|||94670|
94744|The Wayward Warrior|43|38|16591|360|8589934770||2|?|Krom'rosh|||95428|
94745|Carving a Path|44|38|16591|3750|8589934770||2|?|Da'grosh|||94744|
94748|Break Their Chains|44|38|16591|3750|8589934770||2|?|Da'grosh|||94744|
94768|Bring Me His Head|46|38|16591|5050|8589934770||2|?|Da'grosh||||94745,94748
94773|Divine Grace|10|10|-262||1|16|1|?|High Priestess Laurena||||
94774|Divine Grace|10|10|-262|210|1|16|1|?|Priestess Josetta||||
94775|Divine Grace|10|10|-262|210|1|16|1|?|Laurna Morninglight||||
94776|Divine Grace|10|10|-262|210|1|16|1|?|Maxan Anvol||||
94777|Divine Grace|10|10|-262|210|1|16|1|?|Nara Meideros||||
94778|Divine Grace|10|10|-262||1|16|1|?|High Priest Rohan||||
94779|Divine Grace|10|10|-262|210|1|16||?|||||
94782|The Western Post|57|54|616|600|8589934770|||?|Curious Crow|||95316|
94789|Call of Air|30|30|-82|2450|4294967373|64|1|?|Eldrun Stormbreaker||||
94792|Taming the Beast|10|10|-261|840|4294967373|4|1|?|Josephine Carson||||
94793|Training the Beast|10|10|-261|420|4294967373|4|1|?|Josephine Carson|||94864|
94817|Confounding Flash|10|10|-262||64|16|1|?|High Priestess Mims||||
94818|Contingency Plan|20|20|-262||64|16|1|?|High Priestess Mims||||
94819|Contingency Plan|20|20|-262|390|64|16|1|?|High Priestess Laurena||||
94820|Contingency Plan|20|20|-262|390|64|16|1|?|Priestess Alathea||||
94821|Confounding Flash|10|10|-262|210|64|16|1|?|High Priestess Laurena||||
94822|Confounding Flash|10|10|-262|210|64|16|1|?|Priestess Josetta||||
94823|Confounding Flash|10|10|-262|210|64|16|1|?|Laurna Morninglight||||
94824|Confounding Flash|10|10|-262|210|64|16|1|?|Maxan Anvol||||
94825|Confounding Flash|10|10|-262||64|16||?|||||
94826|Confounding Flash|10|10|-262|210|64|16||?|||||
94829|What We Lost|40|36|16591|2350|4294967373||1|?|Farmer Elbrim||||
94832|Belle's Ring|58|54|16591|620|4294967373||1|?|Sefira Everbright|||95218|
94841|Lost Shipping Crate|38|36|405|285|4294967373|||?|||||
94842|Unsavory Plant Food|38|36|16591|2850|4294967373||1|?|Halligan Turner||||
94843|From Seed to Sprout|38|36|16591|2150|4294967373||1|?|Halligan Turner|||94842|
94857|If a Tree Falls, and No One Hears...|39|36|16591|300|4294967373||1|?|Curly||||
94858|All That's Left|40|36|16591|2350|4294967373||1|?|Farmer Elbrim|||94829|
94861|Helping Hands|39|36|16591|3000|4294967373||1|?|Hurley|||94857|
94863|Taming the Beast|10|10|-261|840|4294967373|4|1|?|Josephine Carson|||94792|
94864|Taming the Beast|10|10|-261|840|4294967373|4|1|?|Josephine Carson|||94863|
94872|Buying Friendship: Magram|45|30|405|390|8589934770||2|?|Gurda Wildmane|||93224,93225|
94873|Buying Friendship: Gelkis|45|30|405|390|8589934770||2|?|Gurda Wildmane|||93224,93225|
94877|Saving Sunnyglade|40|36|16591|3150|4294967373||1|?|Demar Brant||||
94879|Scraps of Knowledge|40|36|16591|3150|4294967373||1|?|Ashe Amberhall||||
94881|Curious Trinkets|38|36|16591|2850|4294967373||1|?|Ashe Amberhall||||
94884|An Unsettling Discovery|41|36|16591|1650|4294967373||1|?|Apprentice Claire|||95562|
94885|Field Marshal's Log|40|36|16591|3150|4294967373|||?|||||
94886|The Western Front|44|38|16591|375|4294967373||1|?|Demar Brant|||94879|
94887|Saving Marshal Ryan|47|36|16591|2100|4294967373||1|?|Demar Brant|||94885|
94888|No Soldier Left Behind|44|38|16591|3750|4294967373||1|?|Sergeant Riftan|||94886|
94889|Carving a Path|44|38|16591|3750|4294967373||1|?|Sergeant Riftan|||94886|
94890|Bring Me His Head|46|38|16591|5050|4294967373||1|?|Sergeant Riftan||||94888,94889
94891|News to Farholde|46|38|16591|4050|4294967373||1|?|Sergeant Riftan|||94890|
94892|Dying Wish|47|36|16591|4200|4294967373||1|?|Marshal Ryan|||94887|
94893|Delivering Closure|47|36|16591|4200|4294967373||1|?|Demar Brant|||94892|
94894|The Twilight Threat|45|38|16591|4850|4294967373||1|?|Demar Brant|||94891|
94895|Lost Shipping Crate|38|36|405|285|8589934770|||?|||||
94896|Aid For The Refugees|11|8|16593|880||||?|Ealaane Nimbuswalker||||
94897|The Fate of a Loved One|11|8|16593|880||||?|Ealaane Nimbuswalker||||
94907|A Small Favor|44|36|16591|3750|4294967373||1|?|Ashe Amberhall|||94881|
94911|Child of Nature|10|10|-263|840|8589934592|1024|2|?|Muln Earthfury||||
94912|Child of Nature|10|10|-263|840|4294967296|1024||?|Archmage Ansirem Runeweaver||||
94913|Moonglade|10|10|-263|210|8589934592|1024|2|?|Turak Runetotem||||
94914|Moonglade|10|10|-263|210|4294967296|1024|1|?|Sheldras Moontree||||
94923|Hats Off|38|36|16591|2150|4294967373||1|?|Robbie Holmsby||||
94924|Hunting the Hunters|39|36|16591|3000|4294967373||1|?|Watcher Cornelius||||
94925|A Fur Trade|39|36|16591|3000|4294967373||1|?|Watcher Cornelius||||
94926|Drop the Hammer|45|38|16591|4850|4294967373|||?|||||
94927|Dunston Checks Out|44|38|16591|4650|4294967373|||?|Dunston Willis|||96126|
94928|A Few Furs for Friz|39|36|16591|300|4294967373||1|?|Watcher Cornelius|||94925|
94929|Deliver the Second Shipment|38|36|8|285|4294967373||1|?|Watcher Biggs|||1398|
94930|Lost Shipping Crate|38|36|400|285|8589934770|||?|||||
94931|Stolen Saws|38|36|16591|2850|4294967373||1|?|Halligan Turner||||
94946|The Magical City of Dalaran|13|7|16593|90|4294967373||1|?|Elaadrin Evengale|||93089|
94947|Welcome to Azeroth|13|7|1519|680|4294967296|||?|Denaaris Stargale||||
94961|Biting the Hand|40|36|16591|2350||||?|Fuzzle||||
94962|Bloodmaster's Ring|42|36|16591|4300|8589934770|||?|Jezap Jinglesprocket|||94739|
94963|Biting the Hand|40|36|16591|3150||||?|Fuzzle|||94961|
94964|Bloodmaster's Ring|43|36|16591|4450|8589934770|||?|Jezap Jinglesprocket|||94962|
94965|Bloodmaster's Ring|44|36|16591|4650|8589934770|||?|Jezap Jinglesprocket|||94737|
94968|Eye of Mugg|45|40|16842||8589934770||2|?|Krom'rosh|||95278|
94971|A Paladin's Steed|40|40|-141|780|16|2|2|?|Danitha Morr||||
94972|Tome of Twilight|44|39|16842||8589934770||2|?|Tran'gul|||95278|
94973|Krol'dok Moulding|41|38|16842|3300|8589934770|||?|||||
94974|Key Ingredients|41|38|16842|3300|8589934770||2|?|Kreza Darkthorn|||94973|
94975|A Token of Vengeance|42|38|16842||8589934770||2|?|Da'grosh|||94768|
94978|Taming the Beast|10|10|-261|840|12884901888|4||?|Quel'ana Quickgale||||
94979|Taming the Beast|10|10|-261|840|12884901888|4||?|Quel'ana Quickgale|||94978|
94980|Krol'dok Moulding|41|38|16842|3300|4294967373|||?|||||
94981|Key Ingredients|41|38|16842|3300|4294967373||1|?|Alphonse Dumas|||94980|
94982|Eye of Mugg|45|40|16842||4294967373||1|?|Demar Brant|||94890|
94983|Twilight Mementos|42|38|16842||4294967373||1|?|Sergeant Riftan|||94890|
94984|Tome of Twilight|44|39|16842||4294967373||1|?|Ashe Amberhall|||94907|
94992|Rescue Roundup|38|36|16591|2850|4294967373|||?|Lost Horse|||94618|
94997|Lingering Essence|42|38|16842|3450|4294967373||1|?|Sergeant Riftan|||94983|
94998|Curios of Curiosity|42|38|16842|3450|4294967373||1|?|Ashe Amberhall|||94997|
94999|Eyes for the Watchman|36|36|16591|700|4294967373||1|?|Eleanor Holmsby||||
95006|Stolen Power|58|54|2361|620||||?|Orokai|||96209|
95026|Blight No More|58|54|616|6200|8589934770||2|?|Zet'gan||||
95027|Feathers in Flight|57|54|616|6000|4294967373||1|?|Hnaz Blunderflame||||
95033|On the Other Side|41|40|16591|330|8589934770||2|?|Tan'jani||||
95034|The Debt|24|18|-141|195|8589934770|2|2|?|Lumina Windsinger|||96204|
95036|A Moon-Kissed Blade|25|20|-141||16|2|2|?|Lumina Windsinger|||95034|
95041|Data Hoarders|10|7|1|630|4294967373||1|?|Jemma Quikswitch||GNO||
95042|Seeking the Kor Gem|25|20|-141|2000|8589934770|2|2|?|Ulric Frostveil||||
95059|Frazzlespark's Crate|36|36|16591|280|4294967373|||?|Friz Frazzlespark||||
95062|Frazzlespark's Crate|36|36|16591|280|8589934770|||?|Friz Frazzlespark||||
95063|Bloodmaster's Ring|45|36|16591|4850|8589934770|||?|Jezap Jinglesprocket|||94965|
95064|Preventative Measures|39|36|16591|3000|4294967373||1|?|Watcher Cornelius|||94924|
95065|Fishin' Time|12|7|1519|680|4294967373||1|?|Gilbert Gray||||
95066|The Rog'mar Situation|39|36|16591|1500|4294967373||1|?|Watcher Cornelius||||95064,95426
95107|Deeproar Down|58|54|616|4650||||?|Elder Mistpaw||||
95108|Mystic Mix|58|54|616|4650||||?|Elder Pinespeaker||||
95111|An Underrated Talent|25|20|-141|1000|8589934770|2|2|?|Trevan Rol|||95036|
95118|Saltwater Savages|41|36|16591|3300||||?|Wharfmaster Whizzbuzz||||
95119|Unfriendly Competition|43|38|16591|3600||||?|Wharfmaster Whizzbuzz||||
95120|WANTED: Old Rot-Chum|42|36|16591|4300||||?|||||
95121|A Taste of the Sea|40|36|16591|3150||||?|Fimbo Greasemitz||||
95122|Unchecked Expansion|44|38|16591|3750||||?|Wharfmaster Whizzbuzz|||95119|
95123|A Blast Ye Scurvy Dogs!|44|38|16591|3750||||?|Wharfmaster Whizzbuzz|||95119|
95124|Admiral Lamora|45|38|16591|3900||||?|Wharfmaster Whizzbuzz|||95123|
95125|Ott's Masterwork|25|20|-141|1000|8589934770|2|2|?|Ott|||95111|
95126|The Moonsilver Blade|25|20|-141|1000|8589934770|2|2|?|Ott|||95125|
95140|Old Fire-Eye|26|20|-141|2650|8589934770|2|2|?|Lumina Windsinger|||95126|
95141|Report to Rog'mar|38|36|33|285|8589934770||2|?|Commander Aggro'gosh||||
95143|Finding Tan'jani|38|36|45|285|8589934770||2|?|Tor'gan||||
95144|Overseas Delivery|38|36|440|285||||?|Innkeeper Fizzgrimble||||
95147|The Lost Scout|37|36|16591|285|4294967373||1|?|Scout Bolain||||
95148|Southern Watch Gnoll Report|37|36|16591|285|4294967373||1|?|Cedric Dalton|||95147|
95156|Stuff 'Em and Stick 'Em|37|36|16591|2100|4294967373||1|?|Ember Bladewhisper||||
95161|Remember That I Love You|22|15|10|175|4294967373||1|?|Orphan Matron Nightingale|||92415|
95162|Paletusk Harvesting|41|38|16591|3300|8589934770||2|?|Na'zok||||
95163|Drive Them Back|40|38|16591|3150|8589934770||2|?|Na'zok||||
95165|See Ya, Scallywags!|44|38|16591|3750||||?|Wharfmaster Whizzbuzz|||95123|
95183|Step One: Rock|41|38|16591|1650|8589934770||2|?|Gorgegut||||95424,95425
95184|The Sharpest of Blades|38|36|16591|2850|4294967373||1|?|Ember Bladewhisper|||95156|
95189|Crest of Lordaeron|22|15|16611||4294967373|||?|||||
95194|Our Man in Theramore|53|48|15|1300|4294967373||1|?|Master Mathias Shaw||||
95195|Bloodied Insignia|22|15|16611||4294967373|||?|||||
95196|Watch Yer Back|53|48|15|1300|4294967373|||?|Sully McCleary|||95194|
95198|The Return of the King?|53|48|15|1300|4294967373||1|?|Sully McCleary|||95196|
95204|Crest of Lordaeron|22|15|16611||8589934770|||?|||||
95212|Never Saddle on Quality|10|7|1|630|4294967373||1|?|Rudra Amberstill||||
95213|Stolen Blasting Powder|10|7|1|85|4294967373|||?|||||
95214|Stolen Blasting Powder|10|7|1|840|4294967373||1|?|Quarrymaster Thesten|||95213|
95216|The New Plague|22|15|16611||8589934770|||?|Theodore Griffs|||451|
95217|The Quarry's Smith|10|7|1|630|4294967373||1|?|Frast Dokner||||
95218|More of the Same|56|54|616|580|4294967373||1|?|Daythor Brellan|||90750|
95219|From Port to Port|41|40|16591|330|4294967373|||?|Friz Frazzlespark||||
95248|To the Summit of Eternity|59|54|616|640|8589934770||2|?|Zet'gan||||92592,94782,95026
95250|Abominable Creatures|21|15|16611||4294967373|||?|||||
95254|WANTED: Trapclaw|42|36|16591|3450||||?|||||
95260|Terrors From the Deep|42|38|16591|345||||?|||||
95261|It Takes Guts|42|38|16591|3450||||?|Argo Brinewhistle|||95260|
95262|The Secret Prison|53|48|16620||4294967373||1|?|Sully McCleary|||95198|
95263|Somber News|53|48|16620||4294967373|||?||||95262|
95264|Shaw Needs To Know|53|48|1519|1300|4294967373||1|?|Sully McCleary|||95263|
95267|The Monster Surfaces|42|38|16591|3450||||?|Argo Brinewhistle|||95261|
95273|Water of Hyjal|59|54|616|6400||||?|Fennar Mossmane|||93830|
95278|It Is Time, Brother...|45|38|16591|390|8589934770||2|?|Da'grosh|||94768|
95283|The Missing Kor'kron|53|48|15|1300|8589934770||2|?|Eitrigg||||
95284|The Elite of the Elite|53|48|15|1300|8589934770||2|?|Nazeer Bloodpike||||
95285|Right Place, Wrong Time|53|48|15|1300|8589934770||2|?|Sergeant Ulka|||95284|
95288|Smuggler's Paradise|43|38|16591|3600||||?|Friz Frazzlespark|||93976,94928|
95293|Smuggler's Special|42|38|16591|1700||||?|Friz Frazzlespark|||95288|
95294|Smuggler's Bargain|42|38|16591|345||||?|Captain Haynes|||95293|
95295|I Know a Guy|40|36|16591|315||||?|Friz Frazzlespark|||95294|
95296|Shipping and Handling|40|36|16591|315||||?|Friz Frazzlespark|||95294|
95309|No Orc Left Behind|53|48|16620||8589934770||2|?|Sergeant Ulka|||95285|
95312|Coming to Collect|40|36|16591|315||||?|Tazzik|||95383|
95314|That Shadowvale Green Elixir|10|7|85|840|8589934770||2|?|Carolai Anise||||
95315|The Riverglades Report|38|36|45|285|4294967373||1|?|Captain Nials||||
95316|The Experimental Method|57|54|616|6000||||?|Curious Crow||||95380,96262
95317|Notation, Notation, Notation|57|54|616|6000||||?|Curious Crow||||
95318|Taste of Ash|57|54|616|6000||||?|Felflick|||95320|
95319|Crystalline Collection|57|54|616|6000||||?|Felflick|||95318|
95320|A Curious Question|57|54|616|600||||?|Curious Crow||||
95321|Tazzik's Dues|40|36|16591|3150||||?|Fizbuz Mithril|||95312|
95322|Get the Goods|40|36|16591|2350||||?|Caravaneer Ruzzgot|||95295|
95325|We've Been Robbed!|40|36|16591|2350||||?|Caravaneer Ruzzgot|||95322|
95326|The Big Payback|39|36|16591|3000||||?||||95325|
95327|All's Well That Ends Well|40|36|16591|3150||||?|Caravaneer Ruzzgot|||95326|
95328|Whispering Horror Residue|13|7|85|910|8589934770|||?|||||
95329|Out in the Field|38|36|16591|285|4294967373||1|?|Demar Brant|||94877|
95330|Love Thy Neighbor|37|36|16591|285|4294967373||1|?|Cassandra Wheeler||||
95349|The Earthen Ring|13|7|16593|90|8589934770||2|?|Ayessa Dawnsinger|||93090|
95350|Welcome to Azeroth|13|7|1637|680|8589934592||2|?|Alaana Stormwalker||||
95378|The Hydra's Head|58|54|616|6200||||?|Felflick|||95319|
95379|A Revenge So Sweet|58|54|616|6200||||?|Felflick|||95319|
95380|A Prolific Source|57|54|616|6000||||?|Curious Crow|||95317|
95383|Shipping and Handling|40|36|16591|315||||?|Wharfmaster Steamfizzle|||95296|
95384|Partial Mystical Notes|40|32|33|3150||||?|||||
95385|Torn Mystical Scroll|43|35|33|3600||||?|||||
95417|The Purple Ones|40|36|16591|315|8589934770||2|?|Clubtoe|||94727|
95418|Spread the Word|40|36|16591|315|8589934770||2|?|Clubtoe|||95427|
95420|Land of Giants|40|36|16591|315|8589934770||2|?|Tran'gul|||95418|
95424|Might Makes Right|41|36|16591|3300|8589934770||2|?|Clugfist|||95420|
95425|Unworthy Champion|42|36|16591|3450|8589934770||2|?|Clugfist|||95420|
95426|Rog'mar Supplies|39|36|16591|3000|4294967373||1|?|Watcher Cornelius|||94924|
95427|Twilight No More!|41|36|16591|3300|8589934770||2|?|Clubtoe||||95601,95602
95428|Clugfist's Decree|41|36|16591|330|8589934770||2|?|Clugfist||||95424,95425
95431|Rumblings of Discontent|41|38|16591|330|8589934770||2|?|Da'grosh|||94744|
95432|Rise Up!|43|36|16591|1800|8589934770||2|?|Crag'rog|||95431|
95433|Death to the Executioner|46|36|16591|5050|8589934770||2|?|Crag'rog|||95432|
95454|The Honor of the Kor'kron|53|48|16620||8589934770|||?|Commander Folkar|||95309|
95472|Consolation Prize|40|36|16591|2350||||?|Tazzik|||95321|
95483|Thrall Needs to Know|53|48|16620||8589934770|||?|Commander Folkar|||96369|
95494|Bruised Pride and Lion Hides|18|14|17|1350|8589934770||2|?|Vrang Wildgore||||
95495|The Hermit Tanner|18|14|17|135|8589934770||2|?|Vrang Wildgore||||95494,95507
95507|Vrang's Game|18|14|17|1000|8589934770||2|?|Vrang Wildgore||||
95508|Unwelcome Guests|18|14|17|1350|8589934770||2|?|Walton|||95621|
95511|Your First Feline Friend|40|40|1657|1550|8||1|?|Lelanai|||97074|
95534|Strahnbrad Mystery|36|25|36|2800||||?|||||
95561|Apple of My Eye|38|36|16591|1450|4294967373||1|?|Tessa Dawnbright|||94877|
95562|Cut Off the Heads|41|36|16591|3300|4294967373||1|?|Apprentice Claire||||95642,95643
95568|Seeds for a New Season|56|54|616|4350||||?|Ketharas||||
95569|Hope for Hatchlings|56|54|616|5800||||?|Ketharas||||
95599|The Old Key|42|35|357|3450||||?|||||
95601|The Purple Ones|40|36|16591|3150|8589934770|||?|Twilight Brute|||95417|
95602|Sickening Lights|40|36|16591|3150|8589934770||2|?|Clubtoe|||94727|
95603|Bats in the Belfry|38|36|16591|2150|4294967373|||?|Sister Rowland||||
95611|Rites of Respect|56|54|616|1450||||?|Ketharas|||93759|
95613|Keeping the Light On|38|36|16591|2150|4294967373|||?|Sister Rowland|||95603|
95615|In Memoriam|38|36|16591|2150|4294967373|||?|Sister Rowland|||95613|
95621|Trouble in the Valley|18|14|17|1000|8589934770||2|?|Walton|||95495|
95642|Abominable Magics|40|36|16591|3150|4294967373||1|?|Apprentice Claire||||
95643|Indiscriminate Purge|40|36|16591|3150|4294967373||1|?|Apprentice Claire||||
95646|Horrors in the Highland|31|24|16732||4294967373||1|?|Rethiel the Greenwarden|||275|
95647|Lost in the Thicket Things|31|24|16732||4294967373||1|?|Caitlin Grassman||||
95663|Dragonmaw Rumors|31|24|16732||8589934770||2|?|Zaruk||||
95664|Elder Knowledge|31|24|16732||8589934770|||?|||||
95682|Open the Maw|31|24|16732||8589934770||2|?|Deathstalker Agent|||95663|
95697|Changing Tastes|31|24|16732||8589934770||2|?|Borstan||||
95737|Seeking Caitlin|31|24|16732|1250|4294967373||1|?|Llana||||
95748|The Gurubashi Legends of Old|40|30|33|3150|8589934770||2|?|Kin'weelay|||629|
95753|Challenge of the Desert Wolf|45|37|-82|1950||64||?|Odd Totem||||
95766|Fine Feathered Friend|56|54|616|580||||?|Fraxinus|||91770|
95769|Threading a Solution|57|54|616|3000|8589934770||2|?|Kal'tinzan||||
95770|Locating the Lost City|40|30|33|3150|8589934770||2|?|Kin'weelay|||95748|
95771|A Taste of Darkness|10|6|12||4294967373|2|1|?|Ada Gelhardt||||
95772|Songblade Search|31|24|16732||4294967373||1|?|Dorin Songblade||||
95773|Enemies in the Water|37|30|33|2850|8589934770||2|?|Commander Aggro'gosh|||95748|
95774|Her Name Is Olgra|20|14|17|1550|8589934770||2|?|Mankrik|||4921|
95775|The Drowned City|40|30|16550||8589934770||2|?|Kin'weelay|||95770|
95776|The Only Good Brinescale...|38|30|16550||8589934770||2|?|Commander Aggro'gosh||||95770,95773
95786|An Acquaintance in Southshore|40|30|33|3150|4294967373||1|?|Brother Nimetz|||205|
95787|Take Two With Water|40|30|16550||4294967373||1|?|Loremaster Dibbs|||95786|
95788|Magics of the Drowned City|40|30|16550||4294967373||1|?|Loremaster Dibbs|||95786|
95789|Shady Saltseers|40|34|16550|||||?|Krazek||||
95790|Digestible Research|60|55|16667||4294967373|||?|||||
95791|The Saltseer Captain|40|34|16550|||||?|Krazek||||
95792|Clear 'em Out|42|36|16591|3450||||?|Gelinda Coppergleam||||
95793|Stemming the Demon Tide|59|54|616|6400||||?|Witherbeard||||
95795|Fallen in the Fen|31|24|16732||4294967373|||?|Daewyn Songblade|||95772|
95798|The Web of Magic|40|30|279|2350|4294967373||1|?|Loremaster Dibbs|||95788|
95799|Findings for the Explorer's League|40|30|1537|2350|4294967373||1|?|Loremaster Dibbs|||95787|
95803|A Token of Good Faith|12|9|-141|910|8589934770|2|2|?|Danitha Morr|||91317|
95805|Grace of An'she and Mu'sha|4|1|220|355|8589934770||2|?|Seer Graytongue|||755|
95809|Heartwoven|31|24|16732||4294967373|||?|Ardin Grassman|||95647|
95810|Lost Relic Carry|31|24|16732|1250|4294967373|||?|||||
95816|Sign Me Up!|60|1|44||4294967373|||?|||||
95817|Rotgath Stonebeard|60|1|1537||4294967373||1|?|Elaine Compton|||95816|
95818|A Quick Craft|60|1|1537||4294967373||1|?|Rotgath Stonebeard|||95817|
95819|Sign Me Up!|60|1|17||8589934770|||?|||||
95820|Karolek|60|1|1637||8589934770||2|?|Jornah|||95819|
95821|A Quick Craft|60|1|1637||8589934770||2|?|Karolek|||95820|
95882|WANTED: Scoutmaster Vargas|43|38|16591|4450|8589934770|||?|||||
95883|The Tortured Soul|23|20|130|1400||||?||||95884|
95884|The Offering Stone|23|20|130|185||||?|||||
95885|The Offering of Blood|23|20|130|1850||||?||||95883|
95912|WANTED: Blademaster Kaijo|42|38|16591|4300|4294967373|||?|||||
95913|Fit for a Princess|38|36|16591|2850|4294967373||1|?|Tessa Dawnbright|||95561|
95924|Panic at the Digsite|60|55|16667||4294967373||1|?|Curator Thorius||||
95925|Mapping the Way Forward|60|55|16667||4294967373||1|?|Curator Thorius||||
95926|The Dark Crystal|60|55|16667||8589934770||2|?|Master Apothecary Faranell||||
95928|Crystalline Elements|60|55|16667||8589934770||2|?|Mayena Earthseeker||||
95934|Proof of Profit|42|36|16591|3450||||?|Gelinda Coppergleam||||
95935|Hail the Dragonslayer|43|36|16591|4450|4294967373|||?|||||
95936|Hail the Dragonslayer|43|36|16591|4450|8589934770|||?|||||
95943|Foreman's Plight|38|36|16591|2150|4294967373||1|?|Bertrand Ironbrow||||
95951|Fetch 'n' Fletch|38|36|16591|2850|8589934770||2|?|Tan'jani||||
95955|Stick 'Em|39|36|16591|3000|8589934770||2|?|Tan'jani|||95951|
95957|Drink Up!|38|36|16591|285|4294967373|||?|Innkeeper Zizplink|||95988|
95961|Stepped Out|38|36|16591|285|4294967373||1|?|Tessa Dawnbright|||95913|
95975|Her World|41|36|16591|3300|4294967373||1|?|Gray Dawnbright|||95957|
95981|Watching the Roads|20|10|130|1550|8589934770||2|?|Shadow Priest Allister|||482|
95982|Not My Circus|38|36|16591|2850||||?|Jasper Geartoggle||||
95983|A Feast for Buzzards|38|36|16591|710|4294967373|||?|Picked Carcass||||
95984|Song of the Strider|39|36|16591|3000|4294967373||1|?|Watcher Cornelius|||95983|
95986|King of the Wild Plains|41|36|16591|3300|4294967373||1|?|Watcher Cornelius|||95984|
95988|Goes Down Smooth|38|36|16591|2850|4294967373|||?|Innkeeper Zizplink|||95961|
95991|WANTED: Ghostmaw|42|38|16591|4300|4294967373|||?|||||
95992|WANTED: Ghostmaw|42|38|16591|4300|8589934770|||?|||||
95998|The Great Outdoors|6|4|-666|405|4294967373||1|?|Sam Sarsaparilla||||
95999|WANTED: Incinerator Gar'im|25|16|44|2550|4294967373|||?|||||
96003|Drawing Down the Malevolent|60|54|616|6600||||?|Elaena Moonwhisper|||92960|
96009|High Stakes|38|36|16591|2150|4294967373||1|?|Bertrand Ironbrow|||95943|
96010|Fragments of the Pylons|41|35|16651|2450||||?|Mordent Evenshade|||92914|
96015|A Miner Problem|43|38|16591|3600|4294967373||1|?|Sergeant Riftan|||94886|
96016|The Tempest's Weapons|40|30|-82|3900|4294967373|64|1|?|Veyric Thunderhame|||79366,96135|
96018|Powering the Pylons|43|35|16651|3600||||?|Mordent Evenshade|||96010|
96025|As the Crow Flies|59|54|616|640||||?|Elaena Moonwhisper|||96003|
96026|Step Two: More Rock|41|38|16591|2450|8589934770||2|?|Hamur|||95183|
96031|Camping 101: Leatherworking|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96044|Camping 101: Blacksmithing|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96045|Camping 101: Alchemy|6|4|-666|270|4294967373||1|?|Vosur Brakthel|||95998,96101,96604,96605,96606,96607,96608|
96046|Camping 101: Mining|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96047|Camping 101: First Aid|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96050|Camping 101: Fishing|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96055|Camping 101: Herbalism|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96056|Camping 101: Skinning|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96057|Camping 101: Tailoring|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96058|Camping 101: Engineering|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96059|Camping 101: Enchanting|6|4|-666|270|4294967373||1|?|Thonys Pillarstone|||95998,96101,96604,96605,96606,96607,96608|
96060|Tempered Expectations|42|35|16651|3450||||?|Vindael|||93546|
96063|Gaseous Gold|38|36|16591|2850||||?|Sleebo Fizzlespout||||
96067|Rock 'em and Sock 'em|40|36|16591|2350||||?|Sleebo Fizzlespout|||96063|
96075|In Demand - Blackrock Legal Records|60|60|35||||||Pix Xizzix||BRD||
96076|In Demand - Ancient Elven Curiosities|60|60|35||||||Pix Xizzix||DIRE||
96077|Belle's Ring|58|54|616|6200|4294967373||1|?|Daythor Brellan|||94832|
96078|A Tale Spun Around the Fire|40|30|33|2350|8589934770||2|?|Kin'weelay|||95775|
96081|Wound Dressings|40|36|16591|1550|4294967373||1|?|Brother Lowley|||94877|
96082|Doctor's Orderly|40|36|16591|1550|4294967373||1|?|Brother Lowley|||96081|
96083|Clerical Quarantine|40|36|16591|315|4294967373||1|?|Brother Lowley|||96082|
96084|Something's in the Water|40|36|16591|3150|4294967373|||?|Sister Rowland|||96083|
96085|Upstream Contamination|42|36|16591|4300|4294967373|||?|Sister Rowland|||96084|
96087|In Demand - Plague Records|60|60|||||||Pix Xizzix||||
96088|In Demand - Titan Relics|60|60|35||||||Pix Xizzix||ST||
96101|The Great Outdoors|6|4|-666|405||||?|Raan Wildwind||||
96102|Camping 101: Tailoring|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
96103|A Feast for Buzzards|38|36|16591|710|8589934770|||?|Picked Carcass||||
96104|Song of the Strider|39|36|16591|3000|8589934770||2|?|Neza Bloodsnout|||96103|
96105|King of the Wild Plains|41|36|16591|3300|8589934770||2|?|Neza Bloodsnout|||96104|
96107|Feathers for Fletching|40|36|16591|3150|8589934770||2|?|Neza Bloodsnout||||
96108|Poison Tips|40|36|16591|2350|8589934770||2|?|Neza Bloodsnout|||96107|
96109|A Hunter's Quiver|40|36|16591|3150|8589934770||2|?|Neza Bloodsnout|||96108|
96125|In Need of Relief|43|38|16591|360|4294967373||1|?|Watcher Cornelius||||94924,94925
96126|An Ogre's Captive|44|38|16591|3750|4294967373|||?|Dunston Willis|||96125|
96130|Chakuyak|5|4|215|335|8589934770||2|?|Yaw Sharpmane|||757|
96131|An Oldstone But An Old Friend|58|54|616|620||||?|Curious Crow|||96321|
96135|Heed My Call|40|30|-82|3150|4294967373|64|1|?|Veyric Thunderhame|||79358|
96136|Call of Air|35|30|-82|2750|8589934770|64|2|?|Alaana Stormwalker||||
96137|Ira's Dagger|25|18|10|2000|4294967373|||?|||||
96138|Merrick's Bow|30|18|10|2450|4294967373|||?|||||
96139|The Valor Family|23|18|10|1400|4294967373||1|?|Sirra Von'Indi||||
96145|Past Wing and Claw|58|55|616|620||||?|Lisbael Highfeather||||
96204|The Windshaper's Wrath|22|18|-141|1750|8589934770|2|2|?|Lumina Windsinger|||91862|
96209|The Ancient, Orokai|58|54|2361|620||||?|Dendrite Starblaze|||92612|
96222|Khan Hratha|42|35|405|4300||||?|Umarak||||
96241|Talkin' bout Toxins, Mon|29|23|215|2350|8589934770||2|?|Mazu'kon||||
96243|Call of Earth|4|4|-82|180|4|64|1|?|Eldrun Stormbreaker||||
96246|Blackmaw Pouches|60|55|16554|||||?|Ekkal|||97327|
96252|Tarnished Treasures|58|55|616|3100||||?|Phoebe Highfeather||||
96255|Amalgamated Marrow|58|54|616|7750||||?||||96435|
96259|Defending the Dead|29|23|215|2350|8589934770||2|?|Muln Earthfury||||
96260|Stronger than Steel|29|23|215|1750|8589934770||2|?|Yorn Grimtotem||||
96261|The Broodmother|30|23|215|3050|8589934770||2|?|Muln Earthfury|||96259|
96262|Prickly Pinecones|57|54|616|4500||||?|Curious Crow|||95317|
96264|Elemental Aid|33|30|-82||4294967373|64|1|?|Veyric Thunderhame||RFK|94789|
96265|Secret of the Barrow Deeps|60|60|618|||1099||?|||||
96266|Secret of the Barrow Deeps|60|60|618|||1103||?|Thera Duskwhisper||||
96294|A Darker Truth|30|23|215|1850|8589934770|||?|||||
96296|Fetid Corruption|58|55|616|4650||||?|||||
96301|Power Wash|60|54|616|1650||||?|Marn Euhorn|||93444|
96302|Arch Absolution|60|56|616|3300||||?|Marn Euhorn|||92017|
96303|Memory Mist|60|54|616|3300||||?|Thisalee Crow|||93584|
96321|The Dying God|58|54|616|620||||?|Velician||||
96322|A Revenge Now Bitter|58|54|616|7750||||?|Felflick||||96255,95379
96332|A Little Payback|53|48|16620||8589934770||2|?|Sergeant Ulka|||95285|
96334|Blood Red Bandanas|53|48|16620||8589934770||2|?|Sergeant Ulka|||95285|
96335|The Man in the Iron Chains|53|48|16620|||||?|Mason Connery||||
96337|More Valuable Than Gold|53|48|16620|||||?|Mason Connery|||96335|
96339|Legacy Reward: Replica Ironforge Air Rifle|60|1|17|||||?|Innkeeper Wiley||||
96344|Friendly Advice|60|60||||1495||?|Aisarra Nightmeadow||||
96351|Skill Issue|60|60|616|||1495||?|Rhylin Stonethorn||||
96369|Bad News for Folkar|53|48|16620||8589934770|||?||||95454|
96376|State Secrets|53|48|16620||8589934770||2|?|Nazgrel|||96337|
96377|State Secrets|53|48|16620||4294967373||1|?|Renzik "The Shiv"|||96337|
96379|State Secrets|53|48|16620|||||?|Rix Xizzix|||96337|
96381|A Bit of Wet Work|53|48|16620||4294967373||1|?|Sully McCleary|||95198|
96383|Legacy Reward: Spectral Bear Cub|60|1|17|||7||?|Innkeeper Wiley||||
96390|Nip 'Em in the Bud|13|9|1|910|4294967373||1|?|Earthseer Farsen|||96392|
96391|Underground Map|15|9|1|1050|4294967373|||?|||||
96392|Farsen's Watch|13|9|1|680|4294967373||1|?|Earthseer Farsen||||
96393|Old Ironforge Incursion|16|9|16919||4294967373||1|?|Earthseer Farsen|||96391|
96394|The Restless Dead|15|10|16919||4294967373||1|?|Afadra Dunwall||||
96395|An Ancient Grudge|15|10|16919|||||?|Ghostly Attendant||||
96403|Important Heirlooms|15|10|16919|||||?|Thom Filch||||
96404|A Useful Concoction|60|60||||1218||?|Aisarra Nightmeadow||||
96408|A Visitor to Dun Morogh|13|9|1|680|4294967373||1|?|Beldin Steelgrill||||
96414|Choice Ammunition|60|60||||7||?|Aisarra Nightmeadow||||
96422|Dust to Dust|60|60||||402||?|Aisarra Nightmeadow||||
96435|A Fitting End|58|54|616|620||||?|Felflick|||95378|
96438|Battle at the Mannoroc Coven|40|35|-141|2350|4294967373|2|1|?|Katherine the Pure||||
96449|Aeonas's Secret Refuge|40|35|-141|2350|4294967373|2|1|?|Harold Riggs||||
96476|In Search of Aeonas|53|45|-141|2650|4294967373|2|1|?|Katherine the Pure|||81766|
96494|Gathering Storm|59|54|616|640|4294967373||1|?|Johun "Punchy" Dillas|||92593|
96529|A Shaw Deal|59|54|616|6400|4294967373||1|?|Johun "Punchy" Dillas|||96494|
96550|Battle Recall|58|54|616|1550||||?||||92100|
96558|Soldier's Solace|60|56|616|8300||||?|Veteran of the Third War|||93567|
96559|Supply Drop|57|54|616|3000|4294967373||1|?|Fenwick Togglespring|||92064|
96561|Last Wishes|60|56|616|3300||||?||||96558|
96601|CLUCK! CLUCK!|54|54|616|540||||?|Wild Chicken||||
96602|More Unstable Magic|58|48|16560||4294967373||1|?|Archmage Celindra|||96603|
96603|Unstable Magic|60|48|16544||4294967373||1|?|Archmage Celindra||||
96604|The Great Outdoors|6|4|-666|405|8589934770||2|?|Brakk||||
96605|The Great Outdoors|6|4|-666|405|8589934770||2|?|Kaga Wildhoof||||
96606|The Great Outdoors|6|4|-666|405|4294967373||1|?|Lyreena Duskblade||||
96607|The Great Outdoors|6|4|-666|405|8589934770||2|?|Eleanor Shackleton||||
96608|The Great Outdoors|6|4|-666|405|4294967373||1|?|Eric Brighthammer||||
96609|A Taste of Home|52|44|16544|5100|4294967373||1|?|Arille Azuregaze||||
96616|Herbs for the Bruised and Weary|57|54|616|4500|8589934770||2|?|Ortak Lomgok||||
96622|A Rest Without Pain|57|54|16848|600|8589934770||2|?|Ortak Lomgok|||96616|
96626|Camping 101: Cooking|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
96627|The Adventurer|6|4|-666|405|4294967373||1|?|Marshal McBride|||21|
96628|The Adventurer|6|4|-666|405|4294967373||1|?|Mountaineer Thalos|||282|
96629|Camping 101: Cooking|6|4|-666|270|4294967373||1|?|Eric Brighthammer|||95998,96101,96604,96605,96606,96607,96608|
96630|The Adventurer|6|4|-666|405|4294967373|||?||||921|
96634|Camping 101: Cooking|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
96638|The Adventurer|6|4|-666|405||||?|Aetheen of the Gales|||92470|
96646|Camping 101: Cooking|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
96652|The Adventurer|6|4|-666|405|8589934770|||?||||794|
96655|Camping 101: Cooking|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
96656|The Adventurer|6|4|-666|405|8589934770||2|?|Executor Arren|||382|
96658|Camping 101: Cooking|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
96659|The Adventurer|6|4|-666|405|8589934770||2|?|Chief Hawkwind|||757|
96661|Camping 101: Cooking|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
96666|Burrow Bonding|57|54|616|3000||||?|Elder Pinespeaker||||
96674|Ewe Wandered Off|56|54|16848|2900|4294967373|||?|Mirt||||
96676|Unsealing Blackthorne Pact|59|54|616|8050|4294967373||1|?|Master Mathias Shaw|||96529|
96770|The Witch Doctor's Head|46|39|978||4294967373|||?|Archmage Lan'dalock||||
96771|Vengeance of the Highborne|45|37|16842||4294967373||1|?|Ranath Nightstride||||
96772|The Dragon's Journal|53|46|16620||4294967373|||?|Archmage Lan'dalock||||
96773|The Coldbringer's Eye|41|34|722||4294967373|||?|Archmage Lan'dalock||||
96774|Ancient Gurubashi Idol|40|30|16550||8589934770||2|?|Mazu'kon||||
96775|Zum'rah's Head|46|42|978||8589934770||2|?|Mazu'kon||||
96776|An'she's Radiance|51|43|2100||8589934770||2|?|Olana Brighthoof||||
96779|Syndicate Sabotage|24|24|-162|1950||8||?|Myrokos Silentform|||6681|
96781|What's the Big Idea?|36|24|-162|2800||8||?|Myrokos Silentform|||6681|
96782|Covert Extraction|36|24|-162|2800||8||?|Myrokos Silentform|||96781|
96783|A Way In|36|24|-162|2800||8||?|Myrokos Silentform|||6681|
96784|Master of Disguise|36|24|-162|2800||8||?||||96783|
96785|Ain't No Telling|36|24|-162|2800||8||?|Anastasia Miller|||96784|
96786|The Syndicate Sting|36|24|-162|3500||8||?|Anastasia Miller|||96785|
96796|Woods Workshop|56|54|616|580||||?|Ketharas|||94479|
96797|The Orphan|54|45|4|4100|4294967373||1|?|Orphan Matron Aria||||
96798|Into the Darkness|54|45|4|5450|4294967373||1|?|Lieutenant Connar|||96797|
96799|A Heavy Responsibility|54|45|4|2700|4294967373||1|?|Lieutenant Connar|||96811|
96800|Past Due|38|30|796||4294967373||1|?|Magus Olvek||||
96811|Escaping the Shadows|54|45|4|5450|4294967373|||?|Sergeant Danneth|||96798|
96812|Thicker Than Water|54|45|16544|5450|4294967373|||?|Sergeant Danneth|||96799|
96821|Legging It|6|1|14|540|8589934770||2|?|Vel'rin Fang||||
96822|For Honor|7|3|14|475|8589934770||2|?|Turroc||||
96825|This Fruit Could Bite Back|6|3|14|540|8589934770||2|?|Cook Torka||||
96830|Farsight Guided|57|54|616|3000|8589934770||2|?|Thark Gorax||||
96833|Venom Maws|56|54|616|580|4294967373||1|?|Quintus Wainworth||||
96873|A Pain in the Neck|8|5|14|530|8589934770||2|?|Pa'zula||||
96874|This Is Spinal Axe|10|6|14|840|8589934770||2|?|Ug'thok||||
96875|Beasts of Thunder Ridge|10|6|14|840|8589934770||2|?|Kamari||||
96876|Ukor's Lost Pack|8|5|14|880|8589934770|||?|||||
96877|Halikor's Hoof|12|6|14|1150|8589934770|||?|||||
96895|The Argent Emissary|12|10|85|455|8589934770||2|?|Deathguard Terrence||||
96896|A Righteous Cause|12|10|85|90|8589934770||2|?|Leonid Barthalomew the Revered|||96899|
96897|The Cult of the Damned|12|10|85|910|8589934770|||?|Hadric Harlson|||96895|
96898|Remnants of War|12|10|85|910|8589934770|||?|Hadric Harlson|||96895|
96899|Bandarion Keep|12|10|85|455|8589934770|||?|Hadric Harlson||||96897,96898
96912|Field of Honor: Week 1|60|60|976|||||?|Wizzik Dustfizz||||
96913|Field of Honor: Week 2|60|60|3277|||||?|Wizzik Dustfizz|||96912|
96914|Field of Honor: Week 3|60|60|3277|||||?|Wizzik Dustfizz|||96913|
96915|Field of Honor: Week 4|60|60|3358|||||?|Wizzik Dustfizz|||96914|
96916|Field of Honor: Week 5|60|60|3358|||||?|Wizzik Dustfizz|||96915|
96917|Field of Honor: Week 6|60|60|16606|||||?|Wizzik Dustfizz|||96916|
96918|Field of Honor: Week 7|60|60|16606|||||?|Wizzik Dustfizz|||96917|
96930|The Capricious Corvid|58|54|616|620||||?|Ketharas|||93773|
96931|Heading Up the Mountain|58|54|616|620||||?|Curious Crow|||96930|
96939|The Balance of Life and Death|58|54|616|620||||?|Jereman|||96931|
96957|Bone Sweet Bone|58|54|616|4650||||?|Marrosis|||96939|
96959|Blademaster's Bonfires|59|56|616|3200||||?|Yashiro||||
96964|A Clever Creature|59|54|616|640||||?|Jereman|||96931|
96971|To Outfox a Demon|59|54|616|4800||||?|Renalard|||96964|
96978|Violent Venison|57|54|616|600||||?|Jereman|||96931|
96979|Sacred Refreshment|57|54|616|1500||||?|Galvinquam Leafsyre||||
96982|Your First Riding Kodo|40|40|215||32||2|?|Harb Clawhoof||||
96983|Yashiro's Windwalk|60|56|616|8300||||?|Yashiro|||96959|
96984|Heart of Disruption|33|24|16544||8589934770|||?|Image of Archmage Modera|||92434|
96986|The Grave Knight|33|24|16544||8589934770||2|?|Melisara||||
96987|Opportunistic Education|33|24|16544||8589934770|||?|Rexxie Copperclutch||||
96988|Source of Power|33|24|16544||8589934770||2|?|Doctor Martin Felben||||
96989|Your First Riding Raptor|40|40|14||128||2|?|Zjolnir||||
96991|Trail Assist|59|56|616|4800||||?|Galvinquam Leafsyre|||96979|
96992|Resupply|57|54|616|3000|4294967373||1|?|Johun "Punchy" Dillas|||92014|
96994|Your First Riding Wolf|40|40|1637||2||2|?|Ogunaro Wolfrunner||||
96996|Your First Riding Galestrider|40|40|16593|3150|12884901888|||?|Genn Fairweather||||
96997|A Steed in Death as They Were in Life|40|40|85||16||2|?|Zachariah Post||||
96998|Tribal Colors|58|54|616|620|8589934770|||?|||||
96999|Wrap Return|58|54|616|6200|8589934770||2|?|Zet'gan|||96998|
97000|Grain of Memory|57|54|616|3000|8589934770||2|?|Abigail Sawyer||||
97001|Sawyer's Legacy|57|54|616|6000|8589934770|||?||||97000|
97003|Chol'aruk the Ravener|21|15|17||8589934770||2|?|Gur'ak||||
97005|Chol'aruk the Ravener|21|15|17||4294967373||1|?|Bainham||||
97006|Notarized Claim|60|54|616|660|8589934770||2|?|Abigail Sawyer|||97001|
97007|Wood Remains|57|54|616|4500|8589934770||2|?|Royal Overseer Bauhaus|||97006|
97009|Maerion's Misery|59|56|616|6400||||?|Maerion Thaelemaches||||
97010|Blind Vengeance|59|56|616|3200||||?|Maerion Thaelemaches|||97009|
97017|Your First Riding Ram|40|40|1|1550|4||1|?|Veron Amberstill||||
97018|Learning to Ride|40|40|1||4||1|?|Ultham Ironhorn||||
97022|Report to Danitha|40|40|-141|780|8589934770|2|2|?|Garen Largo||||
97029|Eluvi'ana|1|1|16593|||||?|Ealaane Nimbuswalker|||93161|
97045|Your First Horse|40|40|12||1||1|?|Katie Hunter||||
97046|Your First Mechanostrider|40|40|1|1550|64||1|?|Milli Featherwhistle||||
97047|The Cook in the Cage|38|30|33|2850||||?|Wendel Mathers||||
97048|Returning to Port|38|30|33|2850||||?|Wendel Mathers|||97047|
97049|Essence of Seeping Slimes|60|55|16667||8589934770||2|?|Chemist Fuely||||
97065|Tip the Scales - Keefer's Angelfish|60|1|-101|||||?|"Flipfin"||||
97066|Tip the Scales - Brownell's Blue Striped Racer|60|1|-101|||||?|"Flipfin"||||
97067|Tip the Scales - Dezian Queenfish|60|1|-101|||||?|"Flipfin"||||
97074|Learning to Ride|40|40|1657||8||1|?|Jartsam||||
97119|Now We're Cooking|57|54|616|3000|8589934770||2|?|Ortak Lomgok||||
97130|Ancient Gurubashi Secrets|40|34|16550||4294967373|||?|Archmage Timear||||
97168|Material Assistance|60|58|-82|4950|4294967373|64|1|?|Eldrun Stormbreaker||||
97169|The Darkreaver Menace|60|58|-82||4294967373|64|1|?|Eldrun Stormbreaker||SCH|97168|
97170|Learning to Ride|40|40|12||1||1|?|Randal Hunter||||
97171|Your First Horse|40|40|11|1550|1||1|?|Unger Statforth||||
97173|Blackmaw Magic|59|52|16554||4294967373|||?|Archmage Timear||||
97174|A Worthy Endeavor|60|60|-141||8589934770|2|2|?|Alodan the Hopeful||||
97175|Due Sacrifice|60|60|-141||8589934770|2|2|?|Danitha Morr|||97174|
97176|Exorcising Terrordale|60|60|-141||8589934770|2|2|?|Danitha Morr|||97177|
97177|Acts of Mercy|60|60|-141||8589934770|2|2|?|Zayus|||97175|
97178|Ott of Tarren Mill|60|60|-141||8589934770|2|2|?|Danitha Morr||||
97179|Collection of Goods|60|60|-141||8589934770|2|2|?|Ott||STR|97178|
97180|Ott's Finest Work|60|60|-141||8589934770|2|2|?|Ott|||7642,97179|
97182|An Offering of Vengeance|60|60|-141||8589934770|2|2|?|Danitha Morr||DIRE||97176,97180
97183|Blessed Arcanite Barding|60|60|-141||8589934770|2||?|||||
97184|The Divination Scryer|60|60|-141||8589934770|2|2|?|Danitha Morr|||7644,97183|
97185|Justice and Retribution|60|60|-141||8589934770|2|2|?|Danitha Morr||SCH|7646,97184|
97186|Manna-Enriched Horse Feed|60|60|-141||8589934770|2|2|?|Nathanos Blightcaller||||
97188|Learning to Ride|40|40|1||64||1|?|Binjy Featherwhistle||||
97194|Learning to Ride|40|40|1637||2||2|?|Kildar||||
97196|The Coldbringer's Eye|41|34|722||8589934770||2|?|Sutara Plainstalker||||
97197|Fragment of the Firelands|55|46|1584||8589934770||2|?|Alaana Stormwalker||||
97198|Blackmaw Magic|59|52|16554||8589934770||2|?|Muln Earthfury||||
97200|Learning to Ride|40|40|1637||128||2|?|Xar'Ti||||
97203|Learning to Ride|40|40|85||16||2|?|Velma Warnam||||
97204|Learning to Ride|40|40|215||32||2|?|Kar Stormsinger||||
97205|Learning to Ride|40|40|16593||12884901888|||?|Genn Fairweather||||
97220|Philmor's Favor|15|9|1519|540|4294967373||1|?|Manifest Clerk Philmor||||
97222|Gatehouse Goods|15|9|1519|270|4294967373||1|?|Elaine Trias|||97220|
97223|Bloodtalon Matriarch|9|5|14|780|8589934770||2|?|Xar'Ti||||
97225|Forgotten Loa Idols|9|4|14|780|8589934770||2|?|Master Vornal||||
97234|Reading Room|18|13|1519|680|4294967373||1|?|Roy Lewells||||
97235|A Ring of Gems|60|60|618|||||?|Nelanna Keeneye||||
97236|Fang of Githyiss|5|1|188|450|4294967373|||?|||||
97237|Shelf Picked|18|13|1519|680|4294967373||1|?|Donyal Tovald|||97234|
97242|Yelmak's Medley|15|9|1637|105|8589934770||2|?|Kor'geld||||
97243|Call of Fire|10|10|-82|420|8589934592|64|2|?|Sessaria Skystride||||
97244|Call of Fire|10|10|-82|840|8589934592|64|2|?|Olariaan Swiftburn|||97243|
97245|Call of Fire|10|10|-82|840|8589934592|64|2|?|Olariaan Swiftburn|||97244|
97246|Meal Appeal|15|5|1637|105|8589934770||2|?|Thatog||||
97249|Favorite Food|15|5|1637|105|8589934770||2|?|Borstan|||97246|
97250|Wrongly Blamed, Justly Corrected|23|18|17|2300|8589934770||2|?|Grunt Logmar||||
97252|Secret of the Barrow Deeps|60|60|||8589934770|1024||?|||||
97253|Parts and Pieces|15|9|17|1050||||?|Wrenix the Wretched||||
97257|Call of Fire|10|10|-82|1050|8589934592|64|2|?|Olariaan Swiftburn|||97245|
97263|Your Package Has Arrived|2|1|1537|45|4294967373|||?|||||
97264|Shardtooth Pulling|58|55|618|6200|8589934770||2|?|Sarna Brownhorn||||
97265|Hate the Hatefury|33|28|405|2650|8589934770|||?|Aka'rai||||
97266|First One's Free|60|60|618|||||?|Nelanna Keeneye|||97235|
97267|Unsullied Owl Statuette|60|60|16871|||||?|||||
97270|Brawl at the Maul|60|55|3217|660||||?|||DIRE||
97271|Maul or Nothing!|60|55|3217|||||?|Griniblix the Spectator|||97270,99233,99234|
97275|Whuut's the Rush|15|9|1637|800|8589934770||2|?|Yelmak|||97242|
97277|Grund and Gozwin|6|4|77|405|4294967373|||?|Grund Drokda||||
97279|Wayward Weapons|2|1|363|170|8589934770||2|?|Gornek||||
97281|A Simmering Storm|11|7|14|880||||?|||||
97282|Stormy Potential|10|6|14|840||||?|Rezlak|||97281|
97284|Vahlarriel's Vengeance|33|30|405|2650|4294967373||1|?|Vahlarriel Demonslayer|||1465|
97286|Research Access|20|1|-161|||128||?|Garion Wendell|Owen Thadd||78124,78127,78142,78143,78145,78146,78147,78148,78149,79091,79092,79093,79094,79095,79096,79097,79535,79947,79948,79949,79950,79951,79952,79953,81947,81949,81951,81952,81953,81954,81955,81956,84395,84396,84397,84398,84399,84400,84401,84402|
97287|Shrewd Negotiations|33|24|279|265|8589934770||2|?|Magus Wordeen Voidglare|||92458,96984|
97288|Unending Torment|21|15|16611||8589934770|||?|||||
97289|Unending Torment|21|15|16611|1650|8589934770||2|?|Master Apothecary Faranell|||97288|
97290|Unending Torment|21|15|1497|1650|8589934770||2|?|Unfinished Abomination|||97289|
97291|Unending Torment|21|15|16611|1650|8589934770||2|?|Master Apothecary Faranell|||97290|
97292|Unending Torment|21|15|16611|1650|8589934770||2|?|Master Apothecary Faranell|||97291|
97319|A Cousin Abroad|55|55|28|560|8589934770|||?|Argent Officer Garush||||
97326|Rocks to Rests|15|5|1637|540|8589934770||2|?|Thra|||97249|
97327|Blackmaw Pouches|60|55|16554|||||?|Ekkal||||
97328|Anything of Value|35|30|33|2750||||?|||||
97329|Where's the Key?|35|30|33|2750||||?|Zimmix Sputterspark||||
97331|Zimmix's Great Escape|35|30|33|2750||||?|Zimmix Sputterspark|||97329|
97332|Twice Misplaced Trust|41|36|33|3300||||?|Wharfmaster Lozgil||||97328,97331
97378|Mirrorscale|50|45|357|4700|8589934770||2|?|Melor Stonehoof|||1205|
97386|The Offense of Grom'gol|44|38|33|4650|8589934770||2|?|Commander Aggro'gosh|||569|
97403|Two-Headed Ravagers|59|55|618|6400|8589934770||2|?|Rilan Howard||||
97404|Too Bad to Bear|59|55|618|6400|8589934770||2|?|Sarna Brownhorn||||97264,97403
97405|Noise Complaints|44|38|33|4650|4294967373|||?|Knaz Blunderflame||||
97411|An Earnest Proposition|60|58|1637||8589934770|2|2|?|Mokvar||||
97412|Just Compensation|60|58|1637||8589934770|2|2|?|Mokvar|||8978|
97413|Anthion's Parting Words|60|58|1637||8589934770|2||?|Anthion Harmon|||9015|
97414|Saving the Best for Last|60|58|1637||8589934770|2|2|?|Mokvar|||8998|
97420|Reduce, Reuse, Reconcile|36|31|33|2800|4294967373|||?|Gnaz Blunderflame||||
97446|Your First Riding Kodo|40|40|406||32||2|?|Tylana Clawhoof||||
97447|An Earnest Proposition|60|58|1537|6600|4294967373|64|1|?|Deliana||||
97448|Just Compensation|60|58|1537|9950|4294967373|64|1|?|Deliana|||8977|
97449|Anthion's Parting Words|60|58|1537||4294967373|64||?|Anthion Harmon|||9015|
97450|Saving the Best for Last|60|58|1537||4294967373|64|1|?|Deliana|||8997|
97453|Weed Whacked|38|33|33|1450|8589934770||2|?|Gemmil||||
97485|Traditions of the Bluff|10|3|1638|420|8589934770||2|?|Eylah Sunhorn||||
97490|Halt the Hail|60|56|616|6600||||?|Umaron Stragarelm||||
97530|Dunemaul Dues|47|40|440|4200||||?|Security Chief Bilgewhizzle||||
97534|Gritty Business|45|40|440|2900|8589934770|||?|Quinn||||
97536|Gnomish Garbage|45|40|440|2900|4294967373|||?|Jhordy Lapforge||||
97538|Pigments for Paints|26|20|406|2100|8589934770||2|?|Tah Winterhoof||||
97539|Silky Sutures|36|30|45|2800|8589934770||2|?|Doctor Gregory Victor||||
97540|Oasis|50|40|440|3550||||?|Tooga||||
97558|Hides for the Forsaken|11|6|85|660|8589934770||2|?|Shelene Rhobart||||
97583|WRIGGLE.|1|1|-284|10|8589934770||2|?|Excitable Slime||||
97617|Safety Checks|40|35|3|3150|4294967373|||?|Dorgaron||||
97663|Supplies and Studies|40|34|3|3150|8589934770||2|?|Mus'hale||||
97821|Mirage Mirror|42|37|3|4300||||?|||||
97883|End of the Dark Horde|60|60|1519||4294967373||1|?|Master Mathias Shaw|||84377|
97884|Armory of Sunnyglade|40|36|16591|3150|8589934770||2|?|Mirelle Tremayne||||
97891|Prompt Potion Runner|16|9|1497|1150|8589934770||2|?|Alessandro Luca||||
97894|Business in Auberdine|17|13|148|630|4294967373||1|?|Borgus Steelhand||||
97899|Camping 101: Alchemy|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97900|Camping 101: Blacksmithing|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97901|Camping 101: Enchanting|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97902|Camping 101: Engineering|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97903|Camping 101: First Aid|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97904|Camping 101: Fishing|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97905|Camping 101: Herbalism|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97906|Camping 101: Leatherworking|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97907|Camping 101: Mining|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97908|Camping 101: Skinning|6|4|-666|270|8589934770||2|?|Brakk|||95998,96101,96604,96605,96606,96607,96608|
97914|Expanding Horizons|17|13|1519|630|4294967373||1|?|Thundris Windweaver||||
97915|Camping 101: Alchemy|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97916|Camping 101: Blacksmithing|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97917|Camping 101: Enchanting|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97918|Camping 101: Engineering|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97919|Camping 101: First Aid|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97920|Camping 101: Fishing|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97921|Camping 101: Herbalism|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97922|Camping 101: Leatherworking|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97923|Camping 101: Mining|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97924|Camping 101: Skinning|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97925|Camping 101: Tailoring|6|4|-666|270|4294967373||1|?|Sam Sarsaparilla|||95998,96101,96604,96605,96606,96607,96608|
97926|Making Do|17|13|148|630|4294967373||1|?|Baros Alexston|||97914|
97927|Camping 101: Alchemy|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97928|Camping 101: Blacksmithing|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97929|Camping 101: Enchanting|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97930|Camping 101: Engineering|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97931|Camping 101: First Aid|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97932|Camping 101: Fishing|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97933|Camping 101: Herbalism|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97934|Camping 101: Leatherworking|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97935|Camping 101: Mining|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97936|Camping 101: Skinning|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97937|Camping 101: Tailoring|6|4|-666|270|8589934770||2|?|Kaga Wildhoof|||95998,96101,96604,96605,96606,96607,96608|
97938|Camping 101: Alchemy|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97939|Camping 101: Blacksmithing|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97940|Camping 101: Enchanting|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97941|Camping 101: Engineering|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97942|Camping 101: First Aid|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97943|Camping 101: Fishing|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97944|Camping 101: Herbalism|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97946|Camping 101: Leatherworking|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97948|Camping 101: Mining|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97949|Camping 101: Skinning|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97950|Camping 101: Tailoring|6|4|-666|270|4294967373||1|?|Lyreena Duskblade|||95998,96101,96604,96605,96606,96607,96608|
97951|Camping 101: Alchemy|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97952|Camping 101: Blacksmithing|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97953|Camping 101: Enchanting|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97954|Camping 101: Engineering|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97955|Camping 101: First Aid|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97956|Camping 101: Fishing|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97957|Camping 101: Herbalism|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97958|Camping 101: Leatherworking|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97959|Camping 101: Mining|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97960|Camping 101: Skinning|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97961|Camping 101: Tailoring|6|4|-666|270|8589934770||2|?|Eleanor Shackleton|||95998,96101,96604,96605,96606,96607,96608|
97963|Camping 101: Alchemy|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97964|Camping 101: Blacksmithing|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97965|Camping 101: First Aid|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97967|Camping 101: Fishing|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97968|Camping 101: Herbalism|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97969|Camping 101: Leatherworking|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97970|Camping 101: Mining|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97971|Camping 101: Skinning|6|4|-666|270||||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97972|Camping 101: Tailoring|6|4|-666|270|8589934770|||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97973|Camping 101: Tailoring|6|4|-666|270|4294967373|||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
97977|Nature's Call|3|1|188|250|4294967373||1|?|Tarindrella|||458|
97979|The Goddess Provides|1|1|-676|40|8||1|?|Shanda|||456|
97985|Thundering Hearts|33|25|1497|3300|8589934770||2|?|Calder Gray||||
97986|Argent Arbiter|57|53|139|600||||?|Argent Medic|||8152|
97987|Stormwind's High Order|57|53|139|6000|4294967373|||?|Adon|||98109|
97988|Orgrimmar's Windshapers|57|53|139|6000|8589934770|||?|Adon|||98109|
98013|Swelling Forces|20|12|148|1550|4294967373||1|?|Arbal|||950|
98021|Journey to Sentinel Hill|13|7|40|455|4294967296||1|?|Highlord Bolvar Fordragon|||94947|
98024|Journey to the Crossroads|13|7|17|455|8589934592||2|?|Thrall|||95350|
98025|WANTED: Jai'vhanel|13|10|148|1150|4294967373|||?|||||
98027|Gleaming Crescent Necklace|26|22|331|1600|4294967373|||?|||||
98028|Baron Marinous|21|17|148|1650|4294967373|||?|||||
98042|It's All Fun and Games Until...|17|12|148|1250|4294967373|||?||||949|
98046|Crown of the Earth|11|1|141|90|4294967373||1|?|Arch Druid Fandral Staghelm|||935|
98059|Hillsbrad's Hoard|27|23|267|2200|4294967373|||?|Captain McManus||||
98065|Crown of the Earth|11|1|141|90|4294967373||1|?|Lariia|||98046|
98067|Eyes of the Sentinels|11|1|1657|660|4294967373||1|?|Sentinel Dalia Sunblade||||
98069|Stolen Freewind Supplies|30|25|400|2450|8589934770||2|?|Jandia||||
98070|Stop the Screeching|30|25|400|2450|8589934770||2|?|Jandia||||
98071|Brewer's Trade|27|23|267|2200|4294967373||1|?|Brewmeister Bilger||||
98072|Crocs of the Sky|27|19|11|2200|4294967373||1|?|James Halloran|||471|
98093|Field to Clear|23|18|17|1850|8589934770|||?|Sulhasa||||
98094|Scout Support|25|19|267|1000|8589934770||2|?|High Executor Darthalia|||528|
98095|Valuable Vantages|25|19|267|2000|8589934770||2|?|Deathstalker Masoj|||98094|
98096|Sisters In Duty|47|45|16|420|4294967373||1|?|Sentinel Dalia Sunblade|||98067|
98109|Bleeding Edge|57|53|139|600||||?|Argent Medic|||97986|
98155|Pristine Pesterhide Pelts|29|24|400|2350|4294967373||1|?|Kristy Grant||||
98156|Packaged Pristine Pelts|29|24|400|2350|4294967373||1|?|Kristy Grant|||98155|
98166|Your First Horse|40|40|11|1550|1||1|?|Gregor MacVince||||
98189|Return the Statuette|25|20|11|200|4294967373||1|?|Karl Boran|||286|
98190|A Friend of the Family|25|20|1519|200|4294967373||1|?|Captain Stoutfist|||98189|
98191|A Friend of the Family|25|20|1519|2000|4294967373||1|?|Highlord Bolvar Fordragon|||98190|
98192|Skin Careful, Skin Sharp|43|38|15|3600|8589934770||2|?|Krak||||
98197|Spoils of War|22|18|11|1750|4294967373||1|?|Valstag Ironjaw||||
98203|Witch Doctor Ti'ik|49|45|47|5700|8589934770||2|?|Qujo||||
98205|Whelps are the Worst!|44|39|15|3750||||?|Drazzit Dripvalve||||
98208|Bloom of the Heavens|29|22|11|1750|4294967373|||?|Sylessa Duskwhisper||||
98209|Bloom of the Heavens|29|22|11|1200|4294967373|||?|Sylessa Duskwhisper|||98208|
98215|Dragon Scales, Post Burnt Tails|44|39|15|3750||||?|Drazzit Dripvalve||||
98216|Understanding Our Present|31|23|11|3150|4294967373||1|?|Prospector Whelgar|||299|
98219|The Shamed Lieutenant|30|20|1519|245|4294967373||1|?|Lord Grayson Shadowbreaker|||98191|
98221|From the Ashes|28|23|11|2300|4294967373||1|?|Captain Stoutfist||||
98223|Old Habits|31|23|11|1250|4294967373|||?||||98221|
98230|This Land Was Their Land|29|22|11|235|4294967373||1|?|Captain Stoutfist||||474,98223
98231|Active Ingredient|44|39|15|3750||||?|Gizzix Grimegurgle||||
98233|Sword in the Slime|42|36|15|3450|4294967373||1|?|Guard Jameson||||
98240|Crimson Crate Delivery|29|19|11|1200|4294967373||1|?|James Halloran|||98072|
98245|Razormaw Needling|29|21|11|2350|4294967373||1|?|Howin Kindfeather||||
98246|Trying Times|29|21|11|2350|4294967373||1|?|Howin Kindfeather||||
98247|Shipping Label|60|10|44|660|4294967373|||?|||||
98248|Shipping Label|60|10|17|660|8589934770|||?|||||
98251|Never Coming Back|23|18|1638|1400|8589934770||2|?|Va'xug Firefure||||
98252|A Void Path|23|18|331|920|8589934770||2|?|Va'xug Firefure|||98251|
98282|Alchemical Hazards|22|20|11|1750|4294967373||1|?|Caitlin Grassman||||
98283|Carnage|30|22|11|3050|4294967373||1|?|Rethiel the Greenwarden|||275|
98284|Camping 101: Enchanting|6|4|-666|270|8589934770|||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
98285|Camping 101: Engineering|6|4|-666|270||||?|Strange Hermit|||95998,96101,96604,96605,96606,96607,96608|
98286|Camping 101: Enchanting|6|4|-666|270|4294967373|||?|Raan Wildwind|||95998,96101,96604,96605,96606,96607,96608|
98287|Camping 101: Engineering|6|4|-666||4294967373|||?||||95998,96101,96604,96605,96606,96607,96608|
98291|Death to the Dragonmaw|30|22|11|3050|4294967373||1|?|Howin Kindfeather||||98245,98246
98293|Forced Disarmament|30|22|11|2450|4294967373|||?|||||
98297|Stopping the Cycle|34|24|11|2700|4294967373||1|?|Howin Kindfeather|||98291|
98298|Arugal's Folly|16|9|130|1150|8589934770||2|?|Dalar Dawnweaver|||99|
98299|Stop the Spread|20|9|130|1550|8589934770||2|?|Dalar Dawnweaver|||99|
98300|Word to Ironforge|34|24|1537|2700|4294967373||1|?|Howin Kindfeather|||98297|
98310|Gleaning Our Future|32|24|11|3200|4294967373||1|?|Prospector Whelgar|||98216|
98313|For Further Study|32|24|1537|255|4294967373||1|?|Prospector Whelgar|||98310|
98319|Secure the Mountain|8|4|1|350|4294967373||1|?|Mountaineer Gretchen|||98322|
98321|Flintfire's Shipment|7|4|1|630|4294967373||1|?|Tognus Flintfire||||
98322|Secure the Mountain|8|4|1|70|4294967373||1|?|Senir Whitebeard||||
98323|Secure the Mountain|8|4|1|70|4294967373||1|?|Mountaineer Gretchen|||98319|
98325|Blood and Thunder|60|55|1583|660|8589934770||2|?|Warlord Goretooth||||
98326|Frosthowl|9|5|1|780|4294967373||1|?|Gretta Ganter||||
98340|The Great Cat Spirit|20|20|-263|390|8589934624|1024|2|?|Turak Runetotem||||
98341|The Great Windborne Cat Spirit|20|20|-263|780|12884901888|1024||?|Dendrite Starblaze|||98340,98393|
98342|The Great Cat Spirit|20|20|-263|780|32|1024||?|Great Cat Spirit|||98405|
98362|To Thunder Bluff|20|20|-263|155|8589934624|1024||?|Dendrite Starblaze|||98731,98738,98739|
98372|An Unfortunate End|60|1|10|||||?|Night Watch Guard||||
98386|Alther's Mill|21|15|44|1650|4294967373||1|?|Foreman Oslow|||89|
98387|Blackrock Blockade|21|18|44|1650|4294967373||1|?|Marshal Marris||||
98389|A Light in the Darkness|4|2|154|355|8589934770||2|?|Aramis Hammerhand|||376|
98391|The Sisterhood of Elune|10|5|1657|85|4294967373||1|?|Laurna Morninglight||||
98392|Darkness in the Glade|12|6|141|910|4294967373||1|?|Sentinel Arynia Cloudsbreak|||937|
98393|The Great Cat Spirit|20|20|-263|390|4294967304|1024|1|?|Mathrengyl Bearwalker||||
98394|The Great Cat Spirit|20|20|-263|780|8|1024||?|Dendrite Starblaze|||98340,98393|
98396|The Great Cat Spirit|20|20|-263|780|8|1024||?|Great Cat Spirit|||98394|
98397|To Darnassus|20|20|-263|155|4294967304|1024||?|Dendrite Starblaze|||98731,98738,98739|
98398|The Oracle Tree|12|6|141|90|4294967373||1|?|Sentinel Arynia Cloudsbreak|||98392|
98403|Twisted Hatred|12|4|141|910|4294967373||1|?|Tallonkai Swiftroot|||932|
98404|The Great Windborne Cat Spirit|20|20|-263|780|12884901888|1024||?|Avatar of Saeyleenan|||98341|
98405|The Great Cat Spirit|20|20|-263|780|32|1024||?|Dendrite Starblaze|||98340,98393|
98407|Show of Force|17|11|44|950|4294967373||1|?|Deputy Feldon|||244|
98417|Vengeful Trail|28|23|331|1700|4294967373||1|?|Maseara Autumnmoon||||
98418|Shared Fury|30|23|331|2450|4294967373||1|?|Maseara Autumnmoon|||98417|
98423|The Treaty of Understanding|16|9|1||4294967373|||?|||||
98424|Fizsprocket's Notes|10|5|215|840|8589934770|||?|||||
98427|Ceasing Operations|12|5|215|1150|8589934770||2|?|Morin Cloudstalker|||98424|
98430|The Longwalkers|8|1|215|700|8589934770||2|?|Perith Stormhoof||||
98435|Thunderhorn's Report|10|4|215|85|32||2|?|Mull Thunderhorn|||760|
98459|A Lack of Virtue|21|18|11|165|4294967373||1|?|Tom "Half-fish" Wilson||||
98461|Unrequited Love|21|18|11|165|4294967373||1|?|Archaeologist Hollee||||
98462|Shroud of the Winter Wilds|60|55|618|||||?|Evie Whirlbrew|||92859|
98463|Talk of the Town|33|28|33|265|4294967373||1|?|Barkeep Kelly||||
98471|Message from the Supreme Magister|35|30|-368||4294967296|||?|||||
98476|More Unstable Magic|58|48|215||8589934770||2|?|Nuara Tremorhoof|||98477|
98477|Unstable Magic|60|48|215||8589934770||2|?|Nuara Tremorhoof||||
98512|Al'Aketh Assassins|11|6|16593|880||||?|Fendaal Windstone||||
98517|Call of Fire|10|10|-82|420|8589934592|64|2|?|Swart||||
98529|Junkboxes Needed|60|50|36|||8||?|Fahrad||||
98545|Leonid's Letter|12|10|85|90|8589934770||2|?|Leonid Barthalomew the Revered|||96896|
98574|Hallowed Memorandum|1|1|-262|40|64|16|1|?|Sten Stoutarm|||179|
98575|Tainted Tablet|1|1|-61|40|128|256|2|?|Gornek|||788|
98576|Glyphic Parchment|1|1|-161|40|2|128|2|?|Gornek|||788|
98581|Archaic Rune|1|1|-82|40|4294967373|64|1|?|Sten Stoutarm|||179|
98601|A Difficult Path|1|1|-141|40|8589934770|2|2|?|Shadow Priest Sarvis|||364|
98685|Libram of Binding|60|54|2557|3300||||?|Lorekeeper Lydros|||7481,7482|
98731|Blessings of the Great Cat Spirit|20|20|-263|780|8|1024||?|Great Cat Spirit|||98396|
98738|Blessings of the Great Windborne Cat Spirit|20|20|-263|780|12884901888|1024||?|Avatar of Saeyleenan|||98404|
98739|Blessings of the Great Cat Spirit|20|20|-263|780|32|1024||?|Great Cat Spirit|||98342|
]==],
[==[
98815|Highland Hides|28|24|16732|1150|4294967373||1|?|James Halloran|||484|
98823|Earthen Echo|31|24|16732||8589934770||2|?|Bashana Runetotem|||95664|
98824|Prehistoric Prism|31|24|16732||4294967373||1|?|Prospector Whelgar|||95810|
98887|Conflict at Darkspear Islands|39|30|16606|1500|8589934770||2|?|Horde Warbringer||||
98888|Conflict at Darkspear Islands|39|30|16606||8589934770||2|?|Horde Warbringer|||98887,98889,98891,98893|
98889|Conflict at Darkspear Islands|49|40|16606||8589934770||2|?|Horde Warbringer||||
98890|Conflict at Darkspear Islands|49|40|16606||8589934770||2|?|Horde Warbringer|||98887,98889,98891,98893|
98891|Conflict at Darkspear Islands|59|50|16606|6400|8589934770||2|?|Horde Warbringer||||
98892|Conflict at Darkspear Islands|59|50|16606||8589934770||2|?|Horde Warbringer|||98887,98889,98891,98893|
98893|Conflict at Darkspear Islands|60|60|16606||8589934770||2|?|Horde Warbringer||||
98894|Conflict at Darkspear Islands|60|60|16606||8589934770||2|?|Horde Warbringer|||98887,98889,98891,98893|
98895|Darkspear Islands Clash|39|30|16606|1500|4294967373||1|?|Alliance Brigadier General||||
98896|Darkspear Islands Clash|39|30|16606||4294967373||1|?|Alliance Brigadier General|||98895,98897,98899,98901|
98897|Darkspear Islands Clash|49|40|16606||4294967373||1|?|Alliance Brigadier General||||
98898|Darkspear Islands Clash|49|40|16606||4294967373||1|?|Alliance Brigadier General|||98895,98897,98899,98901|
98899|Darkspear Islands Clash|59|50|16606|6400|4294967373||1|?|Alliance Brigadier General||||
98900|Darkspear Islands Clash|59|50|16606||4294967373||1|?|Alliance Brigadier General|||98895,98897,98899,98901|
98901|Darkspear Islands Clash|60|60|16606||4294967373||1|?|Alliance Brigadier General||||
98902|Darkspear Islands Clash|60|60|16606||4294967373||1|?|Alliance Brigadier General|||98895,98897,98899,98901|
98903|The Battle for Darkspear Islands!|39|30|16606|3000|4294967373||1|?|Brelinda McFarry||||
98904|The Battle for Darkspear Islands!|49|40|16606|4550|4294967373||1|?|Brelinda McFarry||||
98905|The Battle for Darkspear Islands!|60|50|16606|6600|4294967373||1|?|Brelinda McFarry||||
98906|The Battle for Darkspear Islands!|39|30|16606|3000|8589934770||2|?|Nizook Boof||||
98907|The Battle for Darkspear Islands!|49|40|16606|4550|8589934770||2|?|Nizook Boof||||
98908|The Battle for Darkspear Islands!|60|50|16606|6600|8589934770||2|?|Nizook Boof||||
98910|Darkspear's Basic Care Package|39|30|16606||8589934770||2|?|Creeg Bothunk||||
98911|Darkspear's Standard Care Package|49|40|16606||8589934770||2|?|Creeg Bothunk||||
98912|Darkspear's Advanced Care Package|60|50|16606||8589934770||2|?|Creeg Bothunk||||
98913|Theramore Basic Care Package|39|30|16606||4294967373|||?|||||
98914|Darkspear's Standard Care Package|49|40|16606||4294967373|||?|||||
98915|Darkspear's Advanced Care Package|60|50|16606||4294967373||1|?|Bryanna Embreeze||||
98916|Take Full Control|60|50|16606||8589934770||2|?|Nizook Boof||||
98917|Darkspear Island Domination|60|50|16606||4294967373||1|?|Brelinda McFarry||||
98918|Conquering the Isles|60|50|16606|9950|4294967373||1|?|Brelinda McFarry||||
98919|Conquering the Island|60|50|16606|9950|8589934770||2|?|Nizook Boof||||
98969|The Eyes of the Spire|60|60|616||8589934770|321|2|?|Loren Ravenlock||BRS||
98970|The Eyes of the Spire|60|60|616||8589934770|1156|2|?|Loren Ravenlock||BRS||
98974|The Eyes of the Spire|60|60|616||8589934770|26|2|?|Loren Ravenlock||BRS||
98979|The Weight of the World|60|60|616||8589934770|26|2|?|Loren Ravenlock||STR||
98981|The Weight of the World|60|60|616||8589934770|321|2|?|Loren Ravenlock||STR||
99004|The Weight of the World|60|60|616||8589934770|1156|2|?|Loren Ravenlock||STR||
99008|Blood Pact|60|60|616||8589934770|1156|2|?|Loren Ravenlock||DIRE||
99010|Blood Pact|60|60|616||8589934770|26|2|?|Loren Ravenlock||DIRE||
99015|Blood Pact|60|60|616||8589934770|321|2|?|Loren Ravenlock||DIRE||
99019|Heart of Flesh, Heart of Stone|60|60|616||8589934770|321|2|?|Loren Ravenlock||SHT||
99020|Heart of Flesh, Heart of Stone|60|60|616||8589934770|1156|2|?|Loren Ravenlock||SHT||
99025|Heart of Flesh, Heart of Stone|60|60|616||8589934770|26|2|?|Loren Ravenlock||SHT||
99027|A Kingly Tribute|60|60|616||8589934770|321|2|?|Loren Ravenlock||DIRE||
99030|A Kingly Tribute|60|60|616||8589934770|26|2|?|Loren Ravenlock||DIRE||
99033|A Kingly Tribute|60|60|616||8589934770|1156|2|?|Loren Ravenlock||DIRE||
99036|The Path of Frost|60|60|616||8589934770|321|2|?|Loren Ravenlock||SCH||
99039|The Path of Frost|60|60|616||8589934770|26|2|?|Loren Ravenlock||SCH||
99042|The Path of Frost|60|60|616||8589934770|1156|2|?|Loren Ravenlock||SCH||
99046|The Lost Runner|9|4|141|80|4294967373||1|?|Sentinel Kyra Starsong||||
99047|Not Dead Yet|9|4|141|80|4294967373||1|?|Sentinel Eralya Leafshadow||||
99048|A Missing Hand|9|8|14|80|8589934770||2|?|Orgnil Soulscar||||
99049|Threat from Below|9|8|14|390|8589934770||2|?|Heglan Shadeeye|||99048|
99050|The Great Tree Provides|10|4|141|840|4294967373||1|?|Byancie|||99047|
99051|Threat from Below|11|8|14|880|8589934770||2|?|Orgnil Soulscar|||99049|
99052|Threat from Below|11|8|14|1100|8589934770||2|?|Orgnil Soulscar|||99051|
99053|Escaping Ban'ethil|10|4|141|840|4294967373||1|?|Sentinel Lynessa Duskblossom||||
99073|Easing Suffering|10|4|141|85|4294967373||1|?|Byancie|||99050|
99079|Longwalker Malah|9|4|215|80|8589934770||2|?|Brave Wildrunner||||
99080|Drive Them Out|11|4|215|880|8589934770||2|?|Baine Bloodhoof|||99101|
99081|Grim Tidings|9|4|215|80|8589934770||2|?|Malah Longwind|||99079|
99082|The High Chieftain|11|4|215|90|8589934770||2|?|Baine Bloodhoof|||99080|
99101|Our Ancient Enemy|9|4|215|80|8589934770||2|?|Brave Wildrunner|||99081|
99108|Sparring Match|6|4|215|270|8589934770||2|?|Krang Stonehoof||||
99123|Lost in the Shadows|8|4|14|700|8589934770||2|?|Pal'juh||||
99127|A Net Disaster|7|4|12|475|4294967373||1|?|Jason Mathers||||
99128|Slimy Menace|7|4|12|630|4294967373||1|?|Jason Mathers|||99127|
99129|A Man About a Murloc|7|4|12|65|4294967373||1|?|Jason Mathers|||99128|
99130|An Enticing Offer|7|4|12|630|4294967373||1|?|Remy "Two Times"|||99129|
99131|Baited for Success|7|4|12|65|4294967373||1|?|Remy "Two Times"|||99130|
99134|Discipline|6|4|85|405|8589934770||2|?|Executor Zygand||||
99141|Patience|6|4|85|405|8589934770||2|?|Executor Zygand||||
99142|Tomb Weed|11|5|85|880|8589934770||2|?|Junior Apothecary Holland|||5482|
99143|Bottles and Baubles|7|4|12|475|4294967373||1|?|Lee Brown||||
99144|Seeking Refuge|7|5|85|630|8589934770||2|?|Bareth Dawnstone||||
99152|As Above, So Below|12|10|85|910|8589934770||2|?|Hilda the Breaker|||96896|
99153|The One That Got Away|12|10|85|910|8589934770||2|?|Ephram Barbaro|||96896|
99156|Rear Guard Patrol|13|6|85|910|8589934770||2|?|Deathguard Linnea|||356|
99158|Dawn in the Mountains|8|5|1|70|4294967373||1|?|Maxan Anvol||||
99159|Finding Warmth|8|5|1|350|4294967373|||?|Father Gavin||||
99160|Rime's Wrath|8|5|1|530|4294967373|||?|Father Gavin|||99159|
99161|Rime's Wrath|8|5|1|700|4294967373|||?|Father Gavin|||99160|
99162|Treacherous Cold|8|5|1|700|4294967373|||?|Father Gavin|||99159|
99187|The Reliquary of Tyr|58|50|-141||8589934770|2||?|Knight of Mourning||BMH||
99191|A Donation of Wool|60|12|36|660|4294967373||1|?|Belanaa Windveil||||
99192|A Donation of Silk|60|26|36||4294967373||1|?|Belanaa Windveil||||
99193|A Donation of Mageweave|60|40|36||4294967373||1|?|Belanaa Windveil||||
99194|A Donation of Runecloth|60|50|36||4294967373||1|?|Belanaa Windveil||||99191,99192,99193
99195|Additional Runecloth|60|50|36||4294967373||1|?|Belanaa Windveil|||99194|
99196|A Donation of Wool|60|12|215||8589934770||2|?|Oura Stormspinner||||
99197|A Donation of Silk|60|26|215||8589934770||2|?|Oura Stormspinner||||
99198|A Donation of Mageweave|60|40|215||8589934770||2|?|Oura Stormspinner||||
99199|A Donation of Runecloth|60|50|215||8589934770||2|?|Oura Stormspinner||||99196,99197,99198
99200|Additional Runecloth|60|50|215||8589934770||2|?|Oura Stormspinner|||99199|
99201|Swift as the Wind|60|60|1637||128||2|?|Xar'Ti||||
99202|Swift as the Wind|60|60|215||32||2|?|Kar Stormsinger||||
99203|Swift as the Wind|60|60|16593||12884901888|||?|Genn Fairweather||||
99204|Swift as the Wind|60|60|1637||2||2|?|Kildar||||
99205|Swift as the Wind|60|60|1657||8||1|?|Jartsam||||
99206|Swift as the Wind|60|60|12||1||1|?|Randal Hunter||||
99207|Swift as the Wind|60|60|1||64||1|?|Binjy Featherwhistle||||
99208|Swift as the Wind|60|60|85||16||2|?|Velma Warnam||||
99209|Swift as the Wind|60|60|1||4||1|?|Ultham Ironhorn||||
99210|An Epic Ride|60|60|1||4||1|?|Veron Amberstill||||
99211|An Epic Ride|60|60|85||16||2|?|Zachariah Post||||
99212|An Epic Ride|60|60|1||64||1|?|Milli Featherwhistle||||
99213|An Epic Ride|60|60|12||1||1|?|Katie Hunter||||
99214|An Epic Ride|60|60|1657||8||1|?|Lelanai||||
99215|An Epic Ride|60|60|1637||2||2|?|Ogunaro Wolfrunner||||
99216|An Epic Ride|60|60|16593||12884901888|||?|Genn Fairweather||||
99217|An Epic Ride|60|60|215||32||2|?|Harb Clawhoof||||
99218|An Epic Ride|60|60|14||128||2|?|Zjolnir||||
99233|Brawl at the Maul|60|55|3217|660||||?|||DIRE||
99234|Brawl at the Maul|60|55|3217|||||?|||DIRE||
99257|A Heart of Crystal|43|35|16651|3600||||?|Historian Biraxas|||93394|
99258|Mana Mania|43|35|16651|4450||||?|Historian Biraxas|||99257|
99260|Fillion's Mission|10|5|16593|85|4294967373||1|?|Fillion Flamebreeze|||92850|
99326|Your First Horse|40|40|267||1||1|?|Merideth Carlson||||
99366|An Epic Ride|60|60|12||1||1|?|Gregor MacVince||||
99367|An Epic Ride|60|60|12||1||1|?|Merideth Carlson||||
99411|Kyle's Gone Missing!|7|5|215|630|8589934770||2|1|Ahab Wheathoof||||
99435|The Great Masquerade|60|50|1519|9950|4294967373||1|?|Squire Rowe|||6402|
99600|The Darkness Below|60|60|16597|||||?|Jereman|||93314|
99602|The Wild King Must Die|60|60|16597|||||?|Jereman|||99600|
99670|Return to Jereman|60|54|616|660||||?|Tiala Whitemane|||92833|
100282|Again Into the Great Ossuary|60|60|-141||8589934770|2|2|?|Danitha Morr||||
100360|You're Hired!|60|1|44||4294967373||1|?|Marcy Baker|||98247|
100361|You're Hired!|60|1|17||8589934770||2|?|Dokimi|||98248|
100362|Special Deliveries|60|1|44||4294967373||1|?|Marcy Baker|||100360|
100363|Special Deliveries|60|1|44||8589934770||2|?|Dokimi|||100361|
]==],
}
