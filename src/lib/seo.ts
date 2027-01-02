// Titles, descriptions and robots as kouzelnydeda.cz printed them on WordPress (Rank Math templates + the child theme
// filters, 30. 10. 2026):
//   offer      "{name} | Kouzelný děda"                      description = excerpt (Rank Math %excerpt%)
//   category   "{name} – ověřené nabídky | Kouzelný děda" (≤ 62 chars, else "{name} | Kouzelný děda")
//   city       "Zážitky a pobyty {lok} | Kouzelný děda"
//   combo      "{cat} {lok} | Kouzelný děda"
//   store, blog category "{term} | Kouzelný děda"            post/page: the live snapshot (seo_title)
import { cislo, decode, stripTags } from './format';

export const SITE = 'Kouzelný děda';
const SEP = ' | ';

export const withSite = (t: string) => decode(t) + SEP + SITE;

/** mb_substr( 0, 157 ) . '…' when longer than 160 (the theme's descriptions). */
export function cut160(s: string): string {
  const t = s.replace(/\s+/g, ' ').trim();
  return t.length > 160 ? t.slice(0, 157) + '…' : t;
}
/** Rank Math %excerpt% / %term_description%: plain text, cut at a word boundary around 160 characters. */
export function clamp(text: string, max = 160): string {
  const t = text.replace(/\s+/g, ' ').trim();
  if (t.length <= max) return t;
  const cutAt = t.slice(0, max + 1);
  const i = cutAt.lastIndexOf(' ');
  return (i > max * 0.6 ? cutAt.slice(0, i) : t.slice(0, max)).replace(/[\s,;:–(-]+$/, '') + '…';
}

/** First title that fits the SERP (about 62 characters). */
const fit = (cands: string[], max = 62) => cands.find((t) => t.length <= max) ?? cands[cands.length - 1]!;
const kc = (n: number) => `${Math.round(n).toLocaleString('cs-CZ')} Kč`;
const YEAR = () => new Date().getFullYear();

/** Category: the keyword first, then what the searcher gets (count, from-price), the year for freshness, the brand last. */
export function categoryTitle(name: string, count = 0, min = 0): string {
  const n = decode(name);
  return fit([
    count && min ? `${n} ${YEAR()} – ${cislo(count)} nabídek od ${kc(min)}${SEP}${SITE}` : '',
    count && min ? `${n} – ${cislo(count)} nabídek od ${kc(min)}${SEP}${SITE}` : '',
    min ? `${n} od ${kc(min)}${SEP}${SITE}` : '',
    `${n} – nabídky a vouchery${SEP}${SITE}`,
    `${n}${SEP}${SITE}`,
  ].filter(Boolean));
}
export function categoryDesc(name: string, count: number, min = 0): string {
  const n = decode(name);
  return cut160(`${n}: ${cislo(count)} ověřených nabídek${min ? ` od ${kc(min)}` : ''}. Porovnejte ceny a hodnocení, voucher hned e-mailem – ideální i jako dárek.`);
}
export const cityTitle = (lok: string) => fit([`Zážitky a pobyty ${lok} – vouchery a dárky${SEP}${SITE}`, `Zážitky a pobyty ${lok}${SEP}${SITE}`]);
export const cityDesc = (nom: string, count: number) => cut160(`${nom}: ${cislo(count)} ověřených nabídek na zážitky, pobyty a wellness. Porovnejte ceny a vyberte tu pravou, voucher přijde hned e-mailem.`);
export const comboTitle = (cat: string, lok: string, count = 0) => fit([count ? `${decode(cat)} ${lok} – ${cislo(count)} nabídek${SEP}${SITE}` : '', `${decode(cat)} ${lok}${SEP}${SITE}`].filter(Boolean));
export const comboDesc = (cat: string, lok: string, count: number) => cut160(`${decode(cat)} ${lok}: ${cislo(count)} ověřených nabídek. Porovnejte ceny i hodnocení a vyberte tu pravou, voucher přijde hned e-mailem.`);

/** Cuts a long offer name at the last natural break (" – ", ": ", ", ", then a word) within `max` characters. */
function shorten(name: string, max: number): string {
  const t = decode(name).replace(/\s+/g, ' ').trim();
  if (t.length <= max) return t;
  const head = t.slice(0, max + 1);
  const br = Math.max(head.lastIndexOf(' – '), head.lastIndexOf(': '), head.lastIndexOf(', '), head.lastIndexOf(' - '));
  const i = br > max * 0.55 ? br : head.lastIndexOf(' ');
  return t.slice(0, i > 0 ? i : max).replace(/[\s,;:–-]+$/, '');
}
/** Offer: "{short name}, {place} – od 1 990 Kč | Kouzelný děda" (the custom Rank Math title of an old WordPress page wins). */
export function productTitle(name: string, short: string, where: string, price: number, custom = '', from = false, unit = ''): string {
  if (custom) return rmVars(custom, name);
  const base = decode(short || name);
  const place = where && where !== 'Česko' && !base.toLowerCase().includes(where.toLowerCase()) ? `, ${where}` : '';
  const pr = price > 0 ? ` – ${from || unit ? 'od ' : ''}${kc(price)}${unit ? '/' + unit.replace(/^za /, '') : ''}` : '';
  for (const b of [base + place, base]) {
    const t = `${b}${pr}${SEP}${SITE}`;
    if (t.length <= 62) return t;
    if (`${b}${pr}`.length <= 62) return `${b}${pr}`;
  }
  // variants of one offer share a long head and differ only in the last segment ("… – do Jilešovic za 2,5 hodiny"):
  // keep that segment so their titles stay distinct (on-page audit 2. 1. 2027: 17 duplicate titles in a 2 000 sample)
  const parts = base.split(/ [–-] |: /);
  if (parts.length > 1) {
    const last = parts[parts.length - 1]!.trim(), room = 62 - pr.length;
    if (last.length >= 4 && last.length <= room - 14) return `${shorten(parts[0]!, room - last.length - 3)} – ${last}${pr}`;
  }
  return `${shorten(base, 62 - pr.length)}${pr}`;
}
/** Whole sentences of the partner text that fit `room` characters (13. 12. 2026: the old cut at the last space/comma gave
 *  "Na výběr masáž v délce 30." and "Věnovat se vám bude."). Questions and 1–3 word scraps ("Skvělé.") are skipped. */
function leadSentences(raw: string, room: number): string {
  const text = stripTags(raw).replace(/\s+/g, ' ').trim();
  const sents = (text.match(/[^.!?]+[.!?]*(?=\s|$)/g) ?? []).map((x) => x.trim())
    .filter((x) => !x.endsWith('?') && x.split(' ').length >= 4).map((x) => x.replace(/[.!\s]+$/, ''));
  let out = '';
  for (const x of sents) {
    const next = out ? `${out}. ${x}` : x;
    if (next.length > room) break;
    out = next;
  }
  if (out || !sents[0]) return out;
  // one long first sentence: keep only a clean clause (cut at a comma/dash); a mid-phrase cut reads as a fragment, so then no lead
  const head = sents[0].slice(0, room + 1);
  const br = Math.max(head.lastIndexOf(', '), head.lastIndexOf(' – '), head.lastIndexOf(' - '));
  const cut = br > room * 0.5 ? head.slice(0, br).replace(/[\s,;:–-]+$/, '') : '';
  const w = cut.split(' ');
  return w.length >= 4 && !/^\d+$/.test(w[w.length - 1]!) && w[w.length - 1]!.length > 2 ? cut : '';
}
/** Offer description ≤ ~158 characters: what it is, where, the price, why now. */
export function productDesc(custom: string, name: string, lead: string, where: string, price: number, voucher = true, unit = ''): string {
  if (custom) return custom;
  const tail = voucher ? 'Voucher ihned e-mailem.' : 'Rezervace online.';
  const head = `${shorten(name, 70)}${where && where !== 'Česko' && !name.toLowerCase().includes(where.toLowerCase()) ? ` (${where})` : ''}.`;
  const pr = price > 0 ? ` Cena od ${kc(price)}${unit ? ' ' + unit : ''}.` : '';
  const room = 158 - head.length - pr.length - tail.length - 2;
  const first = room > 30 ? leadSentences(lead, room - 2) : '';
  const lead2 = first ? ` ${first}.` : '';
  return `${head}${lead2}${pr} ${tail}`.replace(/\s+/g, ' ').trim();
}
export const BLOG_TITLE = `Blog: tipy na cestování, zážitky a dovolenou${SEP}${SITE}`;
export const BLOG_DESC = 'Inspirace a praktické tipy na cestování, zážitky, wellness a dovolenou. Nápady na dárky i rady, jak vybrat ten správný pobyt nebo zážitek.';

/** Rank Math per-object template with %title%/%term%/%sep%/%sitename% filled. */
export function rmVars(tpl: string, name: string): string {
  return tpl.replace(/%(title|term)%/g, decode(name)).replace(/%sep%/g, '|').replace(/%sitename%/g, SITE).replace(/%currentyear%/g, String(new Date().getFullYear()))
    .replace(/%[a-z_]+%/g, '').replace(/\s{2,}/g, ' ').trim();
}
export function offerTitle(name: string, custom = ''): string {
  return custom ? rmVars(custom, name) : withSite(name);
}
/** Rank Math %excerpt%: whole when it (about) fits, else cut at the last word before 160 characters, no ellipsis. */
export function rmExcerpt(text: string): string {
  const t = text.replace(/\s+/g, ' ').trim();
  if (t.length <= 165) return t;
  const c = t.slice(0, 161);
  const i = c.lastIndexOf(' ');
  return (i > 100 ? c.slice(0, i) : t.slice(0, 160)).replace(/[\s,;:–-]+$/, '');
}
export function descFrom(custom: string, text: string, fallback = ''): string {
  if (custom) return custom;
  return rmExcerpt(stripTags(text) || fallback);
}
/** " – strana N" on paged listings (Rank Math %page%). */
export function paged(title: string, page: number): string {
  return page > 1 ? title.replace(new RegExp(`(\\s*\\|\\s*${SITE})?$`), ` – strana ${page}$1`) : title;
}

/** Rank Math robots meta: follow/nofollow, index/noindex, the object's extra flags, max-* defaults on indexable pages. */
export function robots(noindex: boolean, extra = ''): string[] {
  const parts = extra.split(',').map((x) => x.trim()).filter(Boolean);
  const flags = parts.filter((x) => !['index', 'noindex', 'follow', 'nofollow'].includes(x) && !x.startsWith('max-'));
  const head = [parts.includes('nofollow') ? 'nofollow' : 'follow', noindex ? 'noindex' : 'index', ...flags];
  return noindex ? head : [...head, 'max-snippet:-1', 'max-video-preview:-1', 'max-image-preview:large'];
}
