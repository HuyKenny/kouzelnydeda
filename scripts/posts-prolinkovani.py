#!/usr/bin/env python3
"""Appends one internal-link paragraph (to the matching money categories) to published blog posts that have no internal link
in their body (idempotent, marker <!--kd-rel-->), and links the two posts that rank for "pobyt pro dva" to the category/landings.

    STATIC_DB=data/state.db python3 scripts/posts-prolinkovani.py [--apply]
"""
import os, re, sqlite3, sys, unicodedata
db = os.environ.get('STATIC_DB', 'data/state.db')
apply = '--apply' in sys.argv
c = sqlite3.connect(db)
cats = dict(c.execute('select slug, count_total from categories where noindex=0'))
asc = lambda s: unicodedata.normalize('NFKD', s).encode('ascii', 'ignore').decode().lower()
RULES = [
    (r'wellness|lazn|relax|spa\b|sauna|masaz', [('wellness-pobyty', 'wellness pobyty'), ('pobyty-pro-dva', 'pobyty pro dva'), ('masaze', 'masáže')]),
    (r'zamek|romantic|telc|vikend', [('romanticke-pobyty', 'romantické pobyty'), ('pobyty-pro-dva', 'pobyty pro dva'), ('vikendove-pobyty', 'víkendové pobyty')]),
    (r'chorvat|more\b|mor[ei]|plaz', [('dovolena-chorvatsko', 'dovolenou v Chorvatsku'), ('dovolena-u-more', 'dovolenou u moře')]),
    (r'deti|detmi|rodin|kocarek|aquapalace|aquapark', [('rodinne-pobyty', 'rodinné pobyty'), ('zazitky-pro-deti', 'zážitky pro děti')]),
    (r'hory|horach|sumav|krusn|krkonos|lyz|svycar|jeseni|beskyd', [('pobyty-na-horach', 'pobyty na horách'), ('dovolena-v-cesku', 'dovolenou v Česku')]),
    (r'cyklo|turist|vodack|aktiv|plavani|hvezd|zvirat|pozorovani', [('aktivni-dovolena', 'aktivní dovolenou'), ('vodni-zazitky', 'vodní zážitky')]),
    (r'restaur|jidl|kuchyn|vino|pivo|alkohol|gastro', [('degustace-vina-a-piva', 'degustace vína a piva'), ('jidlo-a-piti', 'jídlo a pití')]),
    (r'kultur|pamat|festival|muze|vylet', [('kultura-a-vylety', 'kulturu a výlety'), ('zazitky', 'zážitky')]),
    (r'senior|duchod', [('lazenske-pobyty', 'lázeňské pobyty'), ('pobyty-pro-seniory', 'pobyty pro seniory')]),
]
DEFAULT = [('pobyty', 'pobyty a dovolenou'), ('zazitky', 'zážitky'), ('zazitkove-darky', None)]
def para(pairs):
    a = [f'<a href="/{s}/">{l}</a>' for s, l in pairs if l and cats.get(s, 0) >= 10]
    a = a[:3]
    if len(a) < 2: return ''
    return '<!--kd-rel--><p>Hledáte konkrétní nabídky? Podívejte se na ' + ', '.join(a[:-1]) + ' nebo ' + a[-1] + ' a porovnejte ceny u ověřených partnerů.</p>'
n = 0
for pid, slug, title, html in c.execute("select id,slug,title,content_html from posts where status='publish' and type='post'").fetchall():
    if '<!--kd-rel-->' in html or re.search(r'href="(?:https?://(?:www\.)?kouzelnydeda\.cz)?/[a-z0-9-]+/', html): continue
    t = asc(slug + ' ' + title); pairs = next((p for r, p in RULES if re.search(r, t)), DEFAULT)
    p = para(pairs)
    if not p: continue
    n += 1
    if apply: c.execute('update posts set content_html=? where id=?', (html + '\n' + p, pid))
print('posts to link:', n)
# the two posts ranking for "pobyt pro dva" (pos 9–13) must pass the page strength to the category + landings
KEY = {
 'wellness-pobyt-pro-dva': '<!--kd-rel--><p>Konkrétní nabídky najdete v kategorii <a href="/pobyty-pro-dva/">pobyty pro dva</a>, ve výběru <a href="/wellness-pro-dva/">wellness pro dva</a> a mezi <a href="/wellness-pobyty/">wellness pobyty</a>. Pokud chcete mít vířivku jen pro sebe, vyberte <a href="/pokoje-s-virivkou/">pokoj s vířivkou</a> nebo <a href="/privatni-wellness/">privátní wellness</a>. Jako dárek poslouží <a href="/poukaz-na-wellness/">poukaz na wellness</a>.</p>',
 'romanticky-pobyt-pro-dva-tipy': '<!--kd-rel--><p>Vyberte si z <a href="/romanticke-pobyty/">romantických pobytů</a> a <a href="/pobyty-pro-dva/">pobytů pro dva</a>. Víkend s vlastní vířivkou najdete v kategorii <a href="/pokoje-s-virivkou/">pokoje s vířivkou</a>, víkend bez dlouhého plánování ve <a href="/vikendove-pobyty-pro-dva/">víkendech pro dva</a> a dárek v podobě <a href="/poukaz-na-pobyt/">poukazu na pobyt</a>.</p>',
}
for s, p in KEY.items():
    r = c.execute('select id,content_html from posts where slug=?', (s,)).fetchone()
    if r and '<!--kd-rel-->' not in r[1]:
        print('key post', s)
        if apply: c.execute("update posts set content_html=?, offers_cat=case when offers_cat is null or offers_cat='' then 'pobyty-pro-dva' else offers_cat end where id=?", (r[1] + '\n' + p, r[0]))
c.commit()
