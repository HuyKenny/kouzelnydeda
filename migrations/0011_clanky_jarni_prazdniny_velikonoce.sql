-- Blog posts 25. 12. 2026 (blog round 3): spring school holidays 2027 by district and Easter 2027. Content migration, applied by the
-- static build (scripts/static/build.py). School dates per the ministry's calendar (finance.cz, e15.cz), Easter computed. Photos: Pexels.
DELETE FROM posts WHERE type = 'post' AND slug = 'jarni-prazdniny-2027';
INSERT INTO posts (id, type, slug, title, content_html, excerpt, published_at, modified_at, cat_id, image, image_card, image_alt, image_w, image_h, author, seo_title, seo_desc, status)
SELECT MAX(id) + 1, 'post', 'jarni-prazdniny-2027', 'Jarní prázdniny 2027: termíny podle okresů a kam s dětmi', '<p><strong>Jarní prázdniny 2027 začínají v pondělí 1. února a střídají se v šesti týdenních turnusech až do 14. března.</strong> Každý okres má jen jeden z nich. První skupina má navíc štěstí: v pátek 29. ledna jsou pololetní prázdniny, takže děti z Liberce, Jihlavy nebo Kladna zůstanou doma deset dní v kuse.</p>

<h2>Termíny jarních prázdnin 2027 podle okresů</h2>
<table>
<caption>Jarní prázdniny ve školním roce 2026/2027</caption>
<thead><tr><th scope="col">Termín</th><th scope="col">Okresy a obvody</th></tr></thead>
<tbody>
<tr><td><strong>1. – 7. února</strong></td><td>Česká Lípa, Jablonec nad Nisou, Liberec, Semily, Havlíčkův Brod, Jihlava, Pelhřimov, Třebíč, Žďár nad Sázavou, Kladno, Kolín, Kutná Hora, Písek, Náchod, Bruntál</td></tr>
<tr><td><strong>8. – 14. února</strong></td><td>Mladá Boleslav, Příbram, Tábor, Prachatice, Strakonice, Ústí nad Labem, Chomutov, Most, Jičín, Rychnov nad Kněžnou, Olomouc, Šumperk, Opava, Jeseník</td></tr>
<tr><td><strong>15. – 21. února</strong></td><td>Benešov, Beroun, Rokycany, České Budějovice, Český Krumlov, Klatovy, Trutnov, Pardubice, Chrudim, Svitavy, Ústí nad Orlicí, Ostrava-město, Prostějov</td></tr>
<tr><td><strong>22. – 28. února</strong></td><td>Praha 1 až 5, Blansko, Brno-město, Brno-venkov, Břeclav, Hodonín, Vyškov, Znojmo, Domažlice, Tachov, Louny, Karviná</td></tr>
<tr><td><strong>1. – 7. března</strong></td><td>Praha 6 až 10, Cheb, Karlovy Vary, Sokolov, Nymburk, Jindřichův Hradec, Litoměřice, Děčín, Přerov, Frýdek-Místek</td></tr>
<tr><td><strong>8. – 14. března</strong></td><td>Kroměříž, Uherské Hradiště, Vsetín, Zlín, Praha-východ, Praha-západ, Mělník, Rakovník, Plzeň-město, Plzeň-sever, Plzeň-jih, Hradec Králové, Teplice, Nový Jičín</td></tr>
</tbody>
</table>
<p>Rozhoduje, kde stojí <strong>škola</strong>, ne kde bydlíte. Když syn chodí na základku v Praze-západ a dcera na gymnázium v Praze 5, mají prázdniny každý jindy, první v březnu a druhá v únoru. Ověřte si to dřív, než zaplatíte zálohu na chalupu.</p>

<h2>Kam patří moje městská část v Praze</h2>
<p>Praha je rozdělená na dvě poloviny a menší městské části v tabulkách často chybí. K <strong>Praze 1 až 5</strong> (22. – 28. února) patří také Praha 11, 12, 13 a 16, Kunratice, Libuš, Lipence, Lochkov, Řeporyje, Slivenec, Šeberov, Újezd, Velká Chuchle, Zbraslav a Zličín.</p>
<p>K <strong>Praze 6 až 10</strong> (1. – 7. března) patří Praha 14, 15 a 17 až 22 a okrajové části na východě, například Běchovice nebo Kolovraty. Nejste-li si jistí, podívejte se na web školy, organizaci školního roku tam mívá na titulní stránce.</p>

<h2>Který turnus bude na horách nejplnější</h2>
<p>České hory plní hlavně turnusy s velkými městy. Praha má prázdniny rozdělené na dva týdny po sobě a v tom prvním se přidává Brno, takže <strong>od 22. února do 7. března</strong> počítejte s plnými parkovišti u vleků. Klidněji bývá v prvním únorovém týdnu, kdy na hory vyrážejí hlavně rodiny, které je mají za humny.</p>
<p>V březnu zase hrozí, že na nižších svazích bude ráno tvrdo a odpoledne bláto. Komu vyšel poslední turnus, ten udělá líp, když vybere vyšší středisko, nebo rovnou program, který sníh nepotřebuje.</p>
<ul>
<li><strong>Jeďte v neděli a vracejte se v pátek.</strong> V sobotu se mění turnusy v penzionech i na silnicích.</li>
<li><strong>Lyžujte ráno.</strong> První dvě hodiny po otevření bývá u vleků nejvolněji.</li>
<li><strong>Hledejte ubytování kousek od střediska.</strong> O deset kilometrů dál bývá volněji i levněji.</li>
<li><strong>Lyžařskou školu objednejte s ubytováním.</strong> O prázdninách bývá plno dřív než v penzionu.</li>
</ul>

<h2>Co dělat s dětmi, když nejezdíte na hory</h2>
<table>
<caption>Program na jarní prázdniny podle věku a počasí</caption>
<thead><tr><th scope="col">Kdo</th><th scope="col">Když je hezky</th><th scope="col">Když je hnusně</th></tr></thead>
<tbody>
<tr><td>Předškoláci</td><td>boby, krmení zvířat na farmě, zoo mimo sezónu</td><td>herna, plavecký bazén s brouzdalištěm, divadlo pro děti</td></tr>
<tr><td>Mladší školáci</td><td>bruslení venku, stezka v korunách stromů, výlet vlakem</td><td>aquapark, science centrum, keramická dílna</td></tr>
<tr><td>Starší děti a puberťáci</td><td>snowboard, výšlap na rozhlednu, večerní lyžování</td><td>úniková hra, lezecká stěna, trampolíny, motokáry v hale</td></tr>
</tbody>
</table>
<p>Víc nápadů, i s tím, na co si dát pozor při objednávání, najdete v článku <a href="/kam-s-detmi-v-zime/">kam s dětmi v zimě</a>. Chcete-li spojit výlet s noclehem, pomůže přehled <a href="/nejlepsi-zpusoby-jak-najit-ubytovani-pro-rodiny-s-detmi/">jak najít ubytování pro rodiny s dětmi</a>. A když potřebujete program na jeden den pro všechny, podívejte se na <a href="/darek-pro-celou-rodinu-zazitky/">zážitky pro celou rodinu</a>.</p>

<h2>Když nemáte volno na celý týden</h2>
<p>Pět pracovních dní dovolené na jarní prázdniny nemá každý. Rodiny to řeší nejčastěji takhle:</p>
<ol>
<li><strong>Půl na půl.</strong> Jeden rodič bere pondělí až středu, druhý zbytek. Na společný výlet zbyde víkend.</li>
<li><strong>Příměstský tábor.</strong> Pořádají je domy dětí a mládeže, sportovní kluby i knihovny. Přihlášky se otevírají v lednu a místa pro nejmenší mizí první.</li>
<li><strong>Tři dny u babičky, dva dny spolu.</strong> Babičce s dědou nechte domluvený program a hotový oběd na první den.</li>
</ol>

<h2>Další prázdniny a volna do konce školního roku</h2>
<table>
<caption>Volné dny ve druhém pololetí 2026/2027</caption>
<thead><tr><th scope="col">Volno</th><th scope="col">Termín</th></tr></thead>
<tbody>
<tr><td>Vysvědčení za pololetí</td><td>čtvrtek 28. ledna 2027</td></tr>
<tr><td>Pololetní prázdniny</td><td>pátek 29. ledna 2027</td></tr>
<tr><td>Jarní prázdniny</td><td>1. února – 14. března 2027, týden podle okresu</td></tr>
<tr><td>Velikonoce</td><td>25. – 29. března 2027 (čtvrtek až pondělí)</td></tr>
<tr><td>Konec školního roku</td><td>středa 30. června 2027</td></tr>
</tbody>
</table>
<p>Škola k tomu může přidat ředitelské volno, nejvýš pět dní za školní rok. Velikonoce přijdou v roce 2027 brzy, jen dva týdny po posledním jarním turnusu. Co je kdy volno a kdy se chodí na pomlázku, rozepisuje článek <a href="/velikonoce-2027/">Velikonoce 2027</a>.</p>

<h2>Časté otázky</h2>
<h3>Kdy jsou jarní prázdniny 2027 v Praze?</h3>
<p>Praha 1 až 5 má prázdniny 22. až 28. února, Praha 6 až 10 od 1. do 7. března. Praha-východ a Praha-západ až 8. až 14. března.</p>
<h3>Kdy jsou jarní prázdniny 2027 v Brně?</h3>
<p>Brno-město i Brno-venkov mají prázdniny od 22. do 28. února 2027.</p>
<h3>Kdy jsou jarní prázdniny 2027 v Ostravě?</h3>
<p>Ostrava-město od 15. do 21. února. Okolní okresy mají jiné termíny: Opava 8. až 14. února, Karviná 22. až 28. února, Frýdek-Místek 1. až 7. března a Nový Jičín 8. až 14. března.</p>
<h3>Mají jarní prázdniny i mateřské školy?</h3>
<p>Termíny platí pro základní a střední školy. Provoz školky o prázdninách si určuje ředitel, některé fungují normálně, jiné třídy spojují. Zeptejte se v té své.</p>
<p><em>Termíny odpovídají organizaci školního roku 2026/2027, kterou vyhlašuje ministerstvo školství. Zkontrolováno 25. 12. 2026. Foto: Macourt Media, <a href="https://www.pexels.com/photo/people-skiing-on-snow-covered-ground-9283159/" rel="nofollow noopener" target="_blank">Pexels</a>.</em></p>', 'Termíny všech šesti turnusů od 1. února do 14. března, rozdělení pražských částí a tipy, co s dětmi na horách i doma.', '2026-12-25 09:00:00', '2026-12-25 09:00:00', 431, '/wp-content/uploads/2026/12/jarni-prazdniny-2027.webp', '/wp-content/uploads/2026/12/jarni-prazdniny-2027-768.webp', 'Rodiče s dětmi na lyžařském svahu', 1600, 1067, 'Jan', 'Jarní prázdniny 2027: termíny podle okresů', 'Jarní prázdniny 2027 podle okresů: Praha, Brno, Ostrava i ostatní města, od 1. února do 14. března. Kdy budou hory nejplnější a co s dětmi mimo svah.', 'publish' FROM posts;
INSERT OR REPLACE INTO slugs (slug, kind, ref_id) SELECT slug, 'post', id FROM posts WHERE type = 'post' AND slug = 'jarni-prazdniny-2027';
DELETE FROM posts WHERE type = 'post' AND slug = 'velikonoce-2027';
INSERT INTO posts (id, type, slug, title, content_html, excerpt, published_at, modified_at, cat_id, image, image_card, image_alt, image_w, image_h, author, seo_title, seo_desc, status)
SELECT MAX(id) + 1, 'post', 'velikonoce-2027', 'Velikonoce 2027: kdy jsou, kdy je volno a co se slaví', '<p><strong>Velikonoční neděle připadá v roce 2027 na 28. března.</strong> Velký pátek je 26. března a Velikonoční pondělí 29. března. Školáci mají volno už od čtvrtka 25. března, takže pět dní v kuse. A pozor na budíky: ve stejnou neděli se mění čas na letní.</p>

<h2>Velikonoce 2027: přehled všech dnů</h2>
<table>
<caption>Velikonoční kalendář 2027</caption>
<thead><tr><th scope="col">Den</th><th scope="col">Datum</th><th scope="col">Volno?</th></tr></thead>
<tbody>
<tr><td>Popeleční středa (začátek půstu)</td><td>10. února</td><td>ne</td></tr>
<tr><td>Květná neděle</td><td>21. března</td><td>víkend</td></tr>
<tr><td>Zelený čtvrtek</td><td>25. března</td><td>jen školy</td></tr>
<tr><td><strong>Velký pátek</strong></td><td>26. března</td><td>státní svátek</td></tr>
<tr><td>Bílá sobota</td><td>27. března</td><td>víkend</td></tr>
<tr><td><strong>Boží hod velikonoční (neděle)</strong></td><td>28. března</td><td>víkend, změna času</td></tr>
<tr><td><strong>Velikonoční pondělí</strong></td><td>29. března</td><td>státní svátek</td></tr>
</tbody>
</table>
<p>Kdo pracuje od pondělí do pátku, má čtyři dny volna bez jediného dne dovolené. S dovolenou na Zelený čtvrtek je to pět dní jako ve škole. A když si vezmete čtyři dny po svátcích, od úterý 30. března do pátku 2. dubna, budete doma od 26. března do 4. dubna, tedy <strong>deset dní za čtyři dny dovolené</strong>.</p>

<h2>Proč jsou Velikonoce pokaždé jindy</h2>
<p>Velikonoční neděle je první neděle po prvním jarním úplňku. Církev přitom počítá s jarní rovnodenností pevně 21. března a s úplňkem podle tabulek, ne podle toho, co je zrovna na nebi. Nejdřív proto můžou Velikonoce přijít 22. března a nejpozději 25. dubna.</p>
<p>V roce 2027 vycházejí hodně brzy. Stejné datum, 28. března, se vrátí v roce 2032.</p>
<table>
<caption>Kdy budou Velikonoce v dalších letech</caption>
<thead><tr><th scope="col">Rok</th><th scope="col">Velikonoční neděle</th><th scope="col">Velikonoční pondělí</th></tr></thead>
<tbody>
<tr><td>2027</td><td>28. března</td><td>29. března</td></tr>
<tr><td>2028</td><td>16. dubna</td><td>17. dubna</td></tr>
<tr><td>2029</td><td>1. dubna</td><td>2. dubna</td></tr>
<tr><td>2030</td><td>21. dubna</td><td>22. dubna</td></tr>
<tr><td>2031</td><td>13. dubna</td><td>14. dubna</td></tr>
<tr><td>2032</td><td>28. března</td><td>29. března</td></tr>
</tbody>
</table>

<h2>Změna času o velikonoční neděli</h2>
<p>Na letní čas se přechází poslední březnovou neděli, a ta v roce 2027 vychází přesně na Velikonoce. V noci ze soboty na neděli se ve 2:00 posunou hodiny na 3:00 a noc bude o hodinu kratší. Kdo jde na ranní mši nebo má domluvený oběd na druhém konci republiky, ať si nastaví budík s rezervou. Koledníci mají výhodu, na pondělí už si tělo trochu zvykne.</p>

<h2>Co se dělá který den</h2>
<ul>
<li><strong>Zelený čtvrtek:</strong> zvony odlétají do Říma, děti je nahrazují řehtačkami. Jí se něco zeleného, aby byl člověk celý rok zdravý. Stačí špenát.</li>
<li><strong>Velký pátek:</strong> nejtišší den roku. Dřív se nepralo a nepracovalo se na poli, podle pověstí se otevírá hora Blaník s poklady.</li>
<li><strong>Bílá sobota:</strong> peče se beránek a mazanec, barví se vajíčka a plete pomlázka.</li>
<li><strong>Neděle:</strong> rodinný oběd, nejčastěji nádivka, jehněčí nebo králík.</li>
<li><strong>Pondělí:</strong> koleda. V řadě krajů se chodí jen do poledne, pak začínají mít právo na odplatu holky s kbelíkem.</li>
</ul>

<h2>Počasí: počítejte s březnem</h2>
<p>Konec března umí dvacet stupňů i sněhovou přeháňku. Na chalupu si vezměte dřevo a zimní bundy, na procházku nepromokavé boty. Pro hledání vajíček v zahradě mějte náhradní plán v bytě a čokoládová neschovávejte k radiátoru.</p>

<h2>Kam na prodloužený velikonoční víkend</h2>
<p>Čtyři dny volna chce využít spousta lidí naráz. Penziony přes Velikonoce často nabízejí jen celý pobyt od pátku do pondělí, jedna noc bývá výjimka.</p>
<ol>
<li><strong>Rodina s dětmi:</strong> farma, skanzen s velikonočním programem, aquapark. Tipy na každé počasí jsou v článku <a href="/nejlepsi-rodinne-aktivity-v-cr/">rodinné aktivity v Česku</a>.</li>
<li><strong>Dva bez dětí:</strong> wellness nebo lázně. Jak poznat dobrý balíček, vysvětluje článek <a href="/wellness-vikend-jak-vybrat/">jak vybrat wellness víkend</a>.</li>
<li><strong>Prarodiče:</strong> pobyt v lázních s polopenzí, klidně až po svátcích, kdy bývá volněji. Pomůže přehled <a href="/lazensky-pobyt-jako-darek/">lázeňský pobyt jako dárek</a>.</li>
<li><strong>Se psem:</strong> předem se zeptejte na poplatek a na to, jestli pes smí do jídelny. Víc v tipech na <a href="/pobyt-se-psem-nejlepsi-tipy/">pobyt se psem</a>.</li>
</ol>

<h2>Co ke koledě, když nechcete jen čokoládu</h2>
<p>Malým dětem stačí vajíčko a drobnost do kapsy: pastelky, bublifuk, semínka řeřichy s květináčem. Větším udělá radost společný výlet, třeba na <a href="/zazitky-pro-deti-na-narozeniny/">dětský zážitek</a>, který si můžou užít, až bude tepleji. Dospělí koledníci bývají spokojení s panákem a chlebíčkem.</p>

<h2>Časté otázky</h2>
<h3>Kdy jsou Velikonoce 2027?</h3>
<p>Velikonoční neděle je 28. března 2027. Volno začíná na Velký pátek 26. března a končí Velikonočním pondělím 29. března.</p>
<h3>Kdy mají školy velikonoční prázdniny?</h3>
<p>Školáci mají volno od čtvrtka 25. března. V pátek a v pondělí je státní svátek a do školy se jde v úterý 30. března 2027.</p>
<h3>Jsou o Velikonocích otevřené obchody?</h3>
<p>Na Velký pátek a o velikonoční neděli obchody prodávat smějí. Na Velikonoční pondělí musí mít prodejny nad 200 metrů čtverečních zavřeno, výjimku mají například lékárny, čerpací stanice a prodejny na nádražích a letištích.</p>
<h3>Kdy začíná půst před Velikonocemi 2027?</h3>
<p>Na Popeleční středu 10. února 2027. Masopust proto končí už v úterý 9. února.</p>
<h3>Kdy jsou jarní prázdniny 2027?</h3>
<p>Poslední turnus končí 14. března, dva týdny před Velikonocemi. Termíny podle okresů najdete v přehledu <a href="/jarni-prazdniny-2027/">jarních prázdnin 2027</a>.</p>
<p><em>Data svátků jsou vypočtená podle gregoriánského kalendáře a zkontrolovaná 25. 12. 2026. Foto: Simon Schlee, <a href="https://www.pexels.com/photo/colorful-easter-eggs-in-a-basket-outdoors-37112239/" rel="nofollow noopener" target="_blank">Pexels</a>.</em></p>', 'Velikonoční neděle je 28. března 2027. Přehled svátků a prázdnin, změna času a tipy na prodloužený víkend.', '2026-12-25 09:00:00', '2026-12-25 09:00:00', 431, '/wp-content/uploads/2026/12/velikonoce-2027.webp', '/wp-content/uploads/2026/12/velikonoce-2027-768.webp', 'Košík s barevnými velikonočními vajíčky na trávě', 1600, 1067, 'Jan', 'Velikonoce 2027: kdy jsou a které dny je volno', 'Velikonoce 2027 připadají na 28. března, volno je od 26. do 29. března. Kalendář svátků, prázdniny, změna času a jak získat deset dní volna.', 'publish' FROM posts;
INSERT OR REPLACE INTO slugs (slug, kind, ref_id) SELECT slug, 'post', id FROM posts WHERE type = 'post' AND slug = 'velikonoce-2027';
-- links from older posts
UPDATE posts SET content_html = content_html || '<p>Termíny podle okresů najdete v přehledu <a href="/jarni-prazdniny-2027/">jarních prázdnin 2027</a>.</p>' WHERE type = 'post' AND slug = 'kam-s-detmi-v-zime' AND content_html NOT LIKE '%/jarni-prazdniny-2027/%';
UPDATE posts SET content_html = content_html || '<p>Plánujete prodloužený víkend na jaře? Volné dny a svátky má článek <a href="/velikonoce-2027/">Velikonoce 2027</a>, týdny pro školáky přehled <a href="/jarni-prazdniny-2027/">jarních prázdnin 2027</a>.</p>' WHERE type = 'post' AND slug = 'nejlepsi-rodinne-aktivity-v-cr' AND content_html NOT LIKE '%/velikonoce-2027/%';
