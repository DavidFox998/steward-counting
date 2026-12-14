#!/usr/bin/env python3
"""Ashrei census of the Psalter (David order 2026-12-13 23:00 PST).

DECLARATION (fixed before counting):
Source: WLC 4.20 Ps.xml via OSHB morphhb, freeze SHA-256
  f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334
  (same freeze as Acrostics/Superscriptions/Liturgy/DivineNames/Vocabulary).
  WLC text public domain; OSHB morphology CC BY 4.0.
Unit: token = main-text <w> element (words inside <note>, ketiv/qere
  variants, excluded — same rule as DivineNames/Extremes/Vocabulary).
  Verse numbers are the MT numbers carried by the freeze (superscription
  counted in verse 1 where it stands there).
Panels, distinguished and NEVER merged:
  ASHREI (primary): lemma 835 (אשרי, "blessed/happy"), any form,
    including suffixed אַשְׁרֶיךָ (128:2). NOT lemma 834 (אשר, relative
    pronoun) and NOT lemma 838 (אשר, "step": consonantal אֲשֻׁרַי
    "my steps" at 17:5, 40:3, 73:2 is a homograph of אשרי at
    consonantal grain — see reconciliation note in RESULTS.md).
  BARUKH (primary): lemma 1288 (ברך) in Qal passive participle form
    (morph segment Vqs*): בָּרוּךְ sg. and בְּרוּכִים pl. (115:15) —
    the "blessed be / blessed is" formula.
  Secondary panels (printed, never merged into the primaries):
    MEVORAKH: lemma 1288 Pual participle (morph VPs*), מְבֹרָךְ.
    VERB1288: every lemma-1288 token (all stems/forms, incl. barukh).
    BERAKHAH: lemma 1293 (בְּרָכָה, noun "blessing").
Crossings: five books (1-41, 42-72, 73-89, 90-106, 107-150; Liturgy
  b7eb11de) and the declared primary-genre partition (Genre 434a4b0d,
  tradition-labeled there; genre assignment is not proved here).
Position panel: token index within its verse (0-based) for primaries.
Prover limit: Lean proves counts/placement over the extracted location
  lists, not the extraction itself. Lemma/morph identity is OSHB's
  analysis. No theorem proves translation, genre, or liturgical use;
  "blessed" renderings above are labels, not proved senses.
"""
import xml.etree.ElementTree as ET, json, collections, hashlib, pathlib, sys

NS = '{http://www.bibletechnologies.net/2003/OSIS/namespace}'
CANDIDATES = [pathlib.Path(p) for p in sys.argv[1:]] + [
    pathlib.Path('/home/hatch/workspace/acrostics-work/Ps.xml'),
    pathlib.Path('Ps.xml')]
PS = next(p for p in CANDIDATES if p.exists())
sha = hashlib.sha256(PS.read_bytes()).hexdigest()
assert sha == 'f8ca52eb40aff5bbcc69f5d9a4e6a668d93a5756d616e233986fa6602abec334', sha

GENRES = {  # declared partition, Genre 434a4b0d (tradition-labeled)
 'lament':[3,5,6,7,10,12,13,17,22,25,26,28,31,35,38,39,41,42,43,44,51,52,54,55,56,57,58,59,60,61,63,64,69,70,71,74,77,79,80,83,85,86,88,90,94,102,109,120,123,126,129,130,137,140,141,142,143],
 'thanksgiving':[9,30,32,34,40,66,75,92,107,116,118,124,138],
 'hymn':[8,24,29,33,46,47,48,50,65,67,68,76,81,87,93,95,96,97,98,99,100,103,104,105,106,108,111,113,114,115,117,122,134,135,136,139,145,146,147,148,149,150],
 'wisdom':[1,14,15,19,36,37,49,53,73,78,112,119,127,128,133],
 'royal':[2,18,20,21,45,72,89,101,110,132,144],
 'trust':[4,11,16,23,27,62,84,91,121,125,131],
 'other':[82]}
assert sorted(p for v in GENRES.values() for p in v) == list(range(1,151))
genre_of = {p:g for g,ps in GENRES.items() for p in ps}
BOOKS = [(1,41),(42,72),(73,89),(90,106),(107,150)]
def book(p): return next(i for i,(a,b) in enumerate(BOOKS) if a<=p<=b)

tree = ET.parse(PS); root = tree.getroot()
parent = {c:p for p in root.iter() for c in p}
def in_note(e):
    while e is not None:
        if e.tag == NS+'note': return True
        e = parent.get(e)
    return False

verses = []
for v in root.iter(NS+'verse'):
    osis = v.get('osisID')
    if not osis: continue
    _,ch,vs = osis.split('.')
    words = [(w.text, w.get('lemma'), w.get('morph'))
             for w in v.iter(NS+'w') if not in_note(w)]
    verses.append((int(ch), int(vs), words))
assert len(verses) == 2527, len(verses)

def bases(lemma):
    return [s.split()[0].rstrip('+') for s in (lemma or '').split('/')
            if s and s[0].isdigit()]

panels = {'ashrei':[], 'barukh':[], 'mevorakh':[], 'verb1288':[], 'berakhah':[]}
for ch,vs,words in verses:
    for i,(t,lem,mor) in enumerate(words):
        b = bases(lem); mor = mor or ''
        hit = {'psalm':ch,'verse':vs,'index':i,'form':t,'lemma':lem,'morph':mor,
               'book':book(ch)+1,'genre':genre_of[ch]}
        if '835' in b: panels['ashrei'].append(hit)
        if '1288' in b:
            panels['verb1288'].append(hit)
            if 'Vqs' in mor: panels['barukh'].append(hit)
            if 'VPs' in mor: panels['mevorakh'].append(hit)
        if '1293' in b: panels['berakhah'].append(hit)

def summary(hits):
    return {'total':len(hits),
            'psalms':sorted(set(h['psalm'] for h in hits)),
            'n_psalms':len(set(h['psalm'] for h in hits)),
            'by_book':[sum(1 for h in hits if h['book']==i+1) for i in range(5)],
            'by_genre':{g:sum(1 for h in hits if h['genre']==g) for g in GENRES},
            'verse_initial':sum(1 for h in hits if h['index']==0)}
out = {k:{'hits':v,'summary':summary(v)} for k,v in panels.items()}
# overlap / co-location of the two primaries
a_ps = set(h['psalm'] for h in panels['ashrei'])
b_ps = set(h['psalm'] for h in panels['barukh'])
out['overlap'] = {'both_psalms':sorted(a_ps & b_ps),
                  'ashrei_only':sorted(a_ps-b_ps), 'barukh_only':sorted(b_ps-a_ps),
                  'neither_count':150-len(a_ps|b_ps)}
for k,v in out.items():
    if k!='overlap': print(k, v['summary'])
print('overlap', out['overlap'])
print('ashrei locs', [(h['psalm'],h['verse'],h['index']) for h in panels['ashrei']])
print('barukh locs', [(h['psalm'],h['verse'],h['index']) for h in panels['barukh']])
here = pathlib.Path(__file__).parent
json.dump(out, open(here/'ashrei.json','w'), ensure_ascii=False, indent=1)

# ---- Lean generation ----
def locs(hits): return '['+', '.join(f"({h['psalm']}, {h['verse']})" for h in hits)+']'
def lst(xs): return '['+', '.join(map(str,xs))+']'
A,B = panels['ashrei'], panels['barukh']
sa,sb = summary(A), summary(B)
genre_order = list(GENRES)
lean = f"""/-
Ashrei census of the Psalter — declaration before counting
(2026-12-13, David order). Source WLC 4.20 Ps.xml via OSHB, freeze
SHA-256 f8ca52eb…ec334 (same freeze as the Liturgy series).
Panels distinguished, never merged:
  ashrei  = lemma 835 (אשרי), incl. suffixed 128:2; NOT 834 (relative)
            and NOT 838 ("step"; consonantal homograph, see RESULTS).
  barukh  = lemma 1288 Qal passive participle (morph Vqs*), incl.
            plural 115:15.
Secondary panels in RESULTS/ashrei.json only: mevorakh (VPs*),
all lemma-1288 tokens, berakhah noun (1293).
Crossings: five books (Liturgy b7eb11de); declared genre partition
(Genre 434a4b0d, tradition-labeled there, not proved here).
Locations are (psalm, MT verse) from the freeze; token index in
ashrei.json. Prover limit: Lean proves counts/placement over these
extracted lists, not the extraction; lemma/morph identity is OSHB's.
No axiom, no sorry. The kernel decides.
-/
def ashrei : List (Nat × Nat) := {locs(A)}
def barukh : List (Nat × Nat) := {locs(B)}
def ashreiByBook : List Nat := {lst(sa['by_book'])}
def barukhByBook : List Nat := {lst(sb['by_book'])}
/-- Genre order: lament, thanksgiving, hymn, wisdom, royal, trust, other. -/
def ashreiByGenre : List Nat := {lst([sa['by_genre'][g] for g in genre_order])}
def barukhByGenre : List Nat := {lst([sb['by_genre'][g] for g in genre_order])}
def ashreiPsalms : List Nat := {lst(sa['psalms'])}
def barukhPsalms : List Nat := {lst(sb['psalms'])}
theorem ashrei_total : ashrei.length = {sa['total']} := by decide
theorem barukh_total : barukh.length = {sb['total']} := by decide
theorem ashrei_psalm_count : ashreiPsalms.length = {sa['n_psalms']} := by decide
theorem barukh_psalm_count : barukhPsalms.length = {sb['n_psalms']} := by decide
theorem ashrei_by_book_sums : ashreiByBook.foldl (·+·) 0 = ashrei.length := by decide
theorem barukh_by_book_sums : barukhByBook.foldl (·+·) 0 = barukh.length := by decide
theorem ashrei_by_genre_sums : ashreiByGenre.foldl (·+·) 0 = ashrei.length := by decide
theorem barukh_by_genre_sums : barukhByGenre.foldl (·+·) 0 = barukh.length := by decide
/-- Locations are not quite nodup: 144:15 carries ashrei twice. -/
theorem ashrei_dup_144_15 : ashrei.count (144, 15) = 2 := by decide
theorem barukh_nodup : barukh.Nodup := by decide
/-- Gateway frame: ashrei opens the book (1:1) and stands in 2:12. -/
theorem gateway : ashrei.head? = some (1, 1) ∧ ashrei.count (2, 12) = 1 := by decide
/-- Book-end doxologies carry barukh: 41:14, 72:18, 89:53, 106:48. -/
theorem doxology_barukh :
    barukh.count (41, 14) = 1 ∧ barukh.count (72, 18) = 1 ∧
    barukh.count (89, 53) = 1 ∧ barukh.count (106, 48) = 1 := by decide
#print axioms ashrei_total
#print axioms doxology_barukh
"""
open(here/'Ashrei.lean','w').write(lean)
print('ok')
