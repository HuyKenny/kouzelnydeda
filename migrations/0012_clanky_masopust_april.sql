-- Blog posts 31. 12. 2026 (blog round 13): Masopust (carnival) 2027 and April Fools Day. Content migration, applied by the
-- static build (scripts/static/build.py). Event dates per kudyznudy.cz, Easter-based dates computed. Photos: Pexels.
DELETE FROM posts WHERE type = 'post' AND slug = 'masopust-2027';
INSERT INTO posts (id, type, slug, title, content_html, excerpt, published_at, modified_at, cat_id, image, image_card, image_alt, image_w, image_h, author, seo_title, seo_desc, status)
SELECT MAX(id) + 1, 'post', 'masopust-2027', 'Masopust 2027: kdy je, kam vyrazit a jednoduché masky', '<p><strong>Masopust 2027 trvá od 6. ledna do úterý 9. února.</strong> Popeleční středa, kterou začíná půst, je 10. února. Nejvíc průvodů masek proto chodí o víkendu 6. a 7. února a v samotné masopustní úterý.</p>

<h2>Kdy je masopust 2027</h2>
<table>
<caption>Hlavní dny masopustu 2027</caption>
<thead><tr><th scope="col">Den</th><th scope="col">Datum</th><th scope="col">Co se dělá</th></tr></thead>
<tbody>
<tr><td>Tři králové</td><td>6. ledna</td><td>masopustní období začíná</td></tr>
<tr><td>Tučný čtvrtek</td><td>4. února</td><td>zabijačka, koblihy, jí se dosyta</td></tr>
<tr><td>Masopustní neděle</td><td>7. února</td><td>hostina a tancovačka</td></tr>
<tr><td>Masopustní pondělí</td><td>8. února</td><td>zábava pokračuje</td></tr>
<tr><td>Masopustní úterý</td><td>9. února</td><td>průvod masek, pochovávání basy</td></tr>
<tr><td>Popeleční středa</td><td>10. února</td><td>začíná půst</td></tr>
</tbody>
</table>
<p>Datum se každý rok mění podle Velikonoc. Popeleční středa je vždy 46 dní před velikonoční nedělí a ta připadá v roce 2027 na 28. března. Více o jarních svátcích najdete v článku <a href="/velikonoce-2027/">Velikonoce 2027</a>.</p>

<h2>Co je masopust a proč se slaví</h2>
<p>Je to období hodování mezi Vánocemi a předvelikonočním půstem. Název nejspíš opravdu znamená „pustit maso“, tedy rozloučit se s ním. Stejný význam má i italské slovo <em>carnevale</em>, ze kterého máme karneval.</p>
<p>V Čechách a na Moravě je doložený od 13. století. Na Moravě mu říkají fašank, fašinek nebo ostatky, jinde končiny či voračky. Obchůzky s maskami na Hlinecku jsou zapsané na seznamu nehmotného dědictví UNESCO.</p>

<h2>Kam na masopust v roce 2027</h2>
<table>
<caption>Vybrané akce podle přehledu portálu Kudy z nudy</caption>
<thead><tr><th scope="col">Kdy</th><th scope="col">Kde</th></tr></thead>
<tbody>
<tr><td>23. ledna</td><td>Olomouc (Horní náměstí), Únětický pivovar, Dlaskův statek v Dolánkách</td></tr>
<tr><td>30. ledna</td><td>zámek Ctěnice, Jílové u Prahy, Svitavy, Řevničov</td></tr>
<tr><td>5. až 9. února</td><td>Strání (festival Fašank s mečovým tancem Pod šable), Postřekov</td></tr>
<tr><td>6. února</td><td>Valašské muzeum v přírodě, Nymburk, Litoměřice, Luhačovice, Chrudim</td></tr>
</tbody>
</table>
<p>Časy se můžou změnit podle počasí. Před cestou se podívejte na web obce nebo do <a href="https://www.kudyznudy.cz/aktuality/masopust-zacal-mame-pro-vas-tipy-z-celeho-ceska-n" rel="noopener" target="_blank">kalendáře Kudy z nudy</a>. Děti budou mít v tu dobu v některých okresech volno, termíny ukazuje přehled <a href="/jarni-prazdniny-2027/">jarních prázdnin 2027</a>.</p>

<h2>Tradiční masopustní masky</h2>
<ul>
<li><strong>Medvěd.</strong> Jedna z nejstarších masek a znamení plodnosti. Hospodyně si s ním musela zatančit.</li>
<li><strong>Klibna.</strong> Kobyla nebo šiml, často pro dva lidi pod jednou plachtou.</li>
<li><strong>Bába s nůší.</strong> Žertovná postava, pod kterou se obvykle skrýval muž.</li>
<li><strong>Laufr neboli strakatý.</strong> Vede průvod a má šaty z barevných ústřižků.</li>
<li><strong>Kominík.</strong> Kdo se nechá umazat sazemi, bude mít štěstí.</li>
<li><strong>Nevěsta a ženich.</strong> Role si muž a žena vymění.</li>
</ul>

<h2>Jednoduché masky na masopust za jeden večer</h2>
<ol>
<li><strong>Medvěd:</strong> hnědá mikina s kapucí, uši z plsti a kolem pasu provaz.</li>
<li><strong>Kominík:</strong> černé oblečení, čepice, štětka na láhve a trocha černé barvy na tvář.</li>
<li><strong>Strakatý:</strong> staré tepláky a tričko, na které přišijete nebo připnete barevné hadříky.</li>
<li><strong>Bába s nůší:</strong> dlouhá sukně, šátek, zástěra a proutěný koš na záda.</li>
<li><strong>Šašek:</strong> dvě různé ponožky, velký límec z papíru a rolničky na čepici.</li>
<li><strong>Papírová škraboška:</strong> pevný karton, otvory pro oči, tempery a gumička. Zvládnou ji i malé děti.</li>
</ol>
<p>Průvod chodí venku i několik hodin. Kostým si proto oblečte přes zimní bundu a dětem vyzkoušejte, jestli přes masku dobře vidí.</p>

<h2>Co se na masopust jí</h2>
<p>Hlavně to, co pak v půstu chybělo: jitrnice, jelita, ovar, tlačenka a huspenina. Ze sladkého koblihy, boží milosti a koláče. Masky dostávaly u každých dveří něco k snědku a panáka na zahřátí.</p>

<h2>Masopust doma nebo s partou</h2>
<p>Stačí hromada koblih, krabice se starým oblečením a hudba. Domluvte předem téma masek a vyhlaste cenu za tu nejlevnější. S dětmi můžete obejít sousedy, zazpívat a poprosit o koblihu. Další nápady na společný program má článek <a href="/zazitky-pro-partu-tipy/">zážitky pro partu</a>.</p>

<h2>Časté otázky</h2>
<h3>Kdy začíná a kdy končí masopust 2027?</h3>
<p>Začíná 6. ledna na Tři krále a končí o půlnoci z úterý 9. na středu 10. února.</p>
<h3>Co znamená pochovávání basy?</h3>
<p>Na konci poslední zábavy se žertem „pohřbí“ kontrabas. Hudba totiž měla až do Velikonoc utichnout.</p>
<h3>Je masopustní úterý státní svátek?</h3>
<p>Není, běžně se pracuje i chodí do školy. Proto většina obcí pořádá průvod v sobotu.</p>
<h3>Jaký je rozdíl mezi masopustem a karnevalem?</h3>
<p>Původ mají stejný. Masopust ale chodí po staveních a drží se tradičních masek, karneval bývá průvod nebo ples v libovolných kostýmech.</p>
<p><small>Foto: Heriberto Jahir Medina, <a href="https://www.pexels.com/photo/vibrant-carnival-parade-costumes-celebration-30994505/" rel="nofollow noopener" target="_blank">Pexels</a>. Termíny ověřené 31. prosince 2026.</small></p>', 'Kalendář masopustu 2027, vybrané průvody, tradiční postavy a šest masek, které zvládnete vyrobit za večer.', '2026-12-31 15:30:00', '2026-12-31 15:30:00', 431, '/wp-content/uploads/2026/12/masopust-2027.webp', '/wp-content/uploads/2026/12/masopust-2027-768.webp', 'Lidé v pestrých maskách v karnevalovém průvodu městem', 1600, 1067, 'Jan', 'Masopust 2027: kdy je, průvody a jednoduché masky', 'Masopust 2027 vrcholí v úterý 9. února. Kalendář hlavních dnů, průvody masek po celém Česku, tradiční postavy a masky, které vyrobíte za večer.', 'publish' FROM posts;
INSERT OR REPLACE INTO slugs (slug, kind, ref_id) SELECT slug, 'post', id FROM posts WHERE type = 'post' AND slug = 'masopust-2027';
DELETE FROM posts WHERE type = 'post' AND slug = 'april-zerty';
INSERT INTO posts (id, type, slug, title, content_html, excerpt, published_at, modified_at, cat_id, image, image_card, image_alt, image_w, image_h, author, seo_title, seo_desc, status)
SELECT MAX(id) + 1, 'post', 'april-zerty', 'Apríl: kdy je a aprílové žerty, které pobaví obě strany', '<p><strong>Apríl je 1. dubna a v roce 2027 připadá na čtvrtek.</strong> Státní svátek to není, takže budete mít po ruce kolegy, spolužáky i rodinu. Níže najdete žertíky, které zvládnete za pár minut a nikomu neublíží.</p>

<h2>Kdy je apríl a proč se slaví</h2>
<p>Slovo apríl pochází z latinského názvu dubna. V Čechách je zvyk doložený z roku 1690. Lidé se tehdy posílali pro nesmysly, třeba pro kohoutí vejce, zaječí peří nebo muší sádlo. Kdo naletěl, byl celý den aprílovým bláznem.</p>
<p>Odkud se tradice vzala, nikdo přesně neví. Jedna z teorií ji spojuje se změnou kalendáře a přesunem začátku roku, jiná hledá počátek v Anglii.</p>

<h2>Aprílové žerty pro děti doma</h2>
<ul>
<li><strong>Zamrzlá snídaně.</strong> Misku s cereáliemi a mlékem dejte večer do mrazáku. Ráno do ní zapíchněte lžíci a čekejte.</li>
<li><strong>Oči v lednici.</strong> Nalepte papírové oči na mléko, vejce i jogurty.</li>
<li><strong>Volské oko naruby.</strong> Bílý jogurt na talíři a doprostřed půlka meruňky z kompotu.</li>
<li><strong>Zmenšené boty.</strong> Do špičky dejte kousek papíru. Dítě bude přesvědčené, že přes noc vyrostlo.</li>
<li><strong>Vyměněné postele.</strong> Usnulé sourozence jen prohoďte, když je unesete.</li>
</ul>

<h2>Aprílové vtipy do školy</h2>
<ul>
<li>Domluvte se celá třída, že v 10.15 každý potichu upustí tužku.</li>
<li>Napište na tabuli „Neotáčet!“ a na druhou stranu „Říkali jsme neotáčet“.</li>
<li>Přesaďte se tak, aby každý seděl na cizím místě, a tvařte se jako obvykle.</li>
<li>Přineste krabici s nápisem „Pozor, koláčky“, ve které jsou kolečka z papíru.</li>
</ul>
<p>Učitele nechytejte při písemce a nesahejte na jeho věci. Vtip má pobavit i jeho.</p>

<h2>Žertíky do práce</h2>
<ul>
<li><strong>Tiskárna na hlas.</strong> Vyvěste cedulku, že nová tiskárna reaguje na povely. Chvíli poslouchejte.</li>
<li><strong>Myš, která nejde.</strong> Přes senzor nalepte papírek s nápisem „Apríl“.</li>
<li><strong>Zelenina v bonboniéře.</strong> Pod víko od čokolády narovnejte ředkvičky. Skutečnou bonboniéru mějte schovanou.</li>
<li><strong>Pozvánka na poradu o poradách.</strong> Pošlete ji kolegům, které dobře znáte, a hned ji odvolejte.</li>
</ul>

<h2>Aprílové zprávy na mobil</h2>
<ul>
<li>„Právě jsem ti poslal pizzu. Otevřeš? Aha, ty jsi v práci. Tak apríl.“</li>
<li>„Prosím tě, kde máme náhradní vodu do vodováhy?“</li>
<li>„Koupila jsem nám štěně. Je velké, chlupaté a bude spát na tvé půlce.“</li>
<li>„Ode dneška cvičíme každé ráno v pět. Budík už máš nastavený.“</li>
</ul>

<h2>Kdy už to není vtip</h2>
<p>Řiďte se jednoduše: po odhalení se mají smát oba. Vynechejte proto:</p>
<ul>
<li>falešné zprávy o nehodě, nemoci, těhotenství, rozchodu nebo výpovědi,</li>
<li>volání na tísňové linky a planý poplach,</li>
<li>jídlo pro někoho s alergií,</li>
<li>cokoli kluzkého na schodech a leknutí u lidí se slabým srdcem,</li>
<li>zničené oblečení nebo cizí telefon.</li>
</ul>
<p>Když se žert nepovede, omluvte se a ukliďte po sobě. Koláč ke kávě funguje spolehlivě.</p>

<h2>Slavné novinové apríly</h2>
<p>Média chytají čtenáře každý rok. ČT24 připomíná zprávu MF Dnes o praskající hrázi Brněnské přehrady, která na konci devadesátých let vyděsila část města. V roce 1997 se zase v budapešťské zoo „líhnul“ dinosaurus. Prvního dubna proto čtěte každou senzaci dvakrát.</p>

<h2>Místo žertu překvapení</h2>
<p>Apríl se dá i otočit. Řekněte, že večer musíte uklízet sklep, a místo toho vezměte partnera na večeři nebo kamarády na únikovku. Jak ji vybrat, radí článek <a href="/unikova-hra-jak-vybrat-a-co-cekat/">úniková hra</a>. Na domácí večer se hodí i <a href="/hry-na-silvestra/">společenské hry</a>, které jsme sepsali pro silvestra. Slaví někdo z přátel narozeniny kolem 1. dubna? Pošlete mu <a href="/vtipna-prani-k-narozeninam/">vtipné přání</a>.</p>

<h2>Časté otázky</h2>
<h3>Kdy je apríl?</h3>
<p>Každý rok 1. dubna. V roce 2027 je to čtvrtek, čtyři dny po <a href="/velikonoce-2027/">velikonoční neděli</a>.</p>
<h3>Píše se apríl s velkým písmenem?</h3>
<p>Ne, apríl se píše s malým a s dlouhým í. Vyvést někoho aprílem znamená napálit ho.</p>
<h3>Je apríl státní svátek?</h3>
<p>Není. Školy, úřady i obchody fungují normálně.</p>
<h3>Jak dlouho se smí žertovat?</h3>
<p>V Česku celý den. V Británii se podle zvyku žerty dělají jen do poledne a pak se posměch obrací proti vtipálkovi.</p>
<p><small>Foto: Nima Aksoy, <a href="https://www.pexels.com/photo/person-stepping-on-banana-12755550/" rel="nofollow noopener" target="_blank">Pexels</a>. Historie podle <a href="https://ct24.ceskatelevize.cz/clanek/archiv/april-den-vtipalku-145638" rel="noopener" target="_blank">ČT24</a>.</small></p>', 'Žertíky domů, do školy i do práce, zprávy na mobil a krátká historie prvního dubna.', '2026-12-31 15:30:00', '2026-12-31 15:30:00', 431, '/wp-content/uploads/2026/12/april-zerty.webp', '/wp-content/uploads/2026/12/april-zerty-768.webp', 'Bota těsně nad banánovou slupkou na zemi', 1600, 1067, 'Jan', 'Apríl 2027: kdy je a nejlepší aprílové žerty', 'Apríl je 1. dubna. Aprílové žerty pro děti, do školy i do práce, vtipné zprávy na mobil, původ zvyku a pravidlo, kdy už to vtip není.', 'publish' FROM posts;
INSERT OR REPLACE INTO slugs (slug, kind, ref_id) SELECT slug, 'post', id FROM posts WHERE type = 'post' AND slug = 'april-zerty';
-- links from older posts
UPDATE posts SET content_html = content_html || '<p>Na Tři krále začíná masopust. Kdy vrcholí a kam za průvody, shrnuje článek <a href="/masopust-2027/">Masopust 2027</a>.</p>' WHERE type = 'post' AND slug = 'tri-kralove-2027' AND content_html NOT LIKE '%/masopust-2027/%';
UPDATE posts SET content_html = content_html || '<p>První dva týdny prázdnin se potkají s průvody masek. Termíny má článek <a href="/masopust-2027/">Masopust 2027</a>.</p>' WHERE type = 'post' AND slug = 'jarni-prazdniny-2027' AND content_html NOT LIKE '%/masopust-2027/%';
UPDATE posts SET content_html = content_html || '<p>Máte rádi legraci? Podívejte se na <a href="/april-zerty/">aprílové žerty</a> pro děti, do školy i do práce.</p>' WHERE type = 'post' AND slug = 'vtipna-prani-k-narozeninam' AND content_html NOT LIKE '%/april-zerty/%';
UPDATE posts SET content_html = content_html || '<p>Čtyři dny po velikonoční neděli je 1. dubna. Nápady najdete v článku o <a href="/april-zerty/">aprílových žertech</a>.</p>' WHERE type = 'post' AND slug = 'velikonoce-2027' AND content_html NOT LIKE '%/april-zerty/%';
