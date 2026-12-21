# Rank 1 — The Samarra Stucco Census on the Corrected Spine

*Study note, 2026-12-19/20. Method as declared in SCOPE.md and corrected by FIRST-CENSUS-2026-12-19.md: the 1923* Wandschmuck *ornament catalog is the spine; museum records citing Herzfeld ornament numbers and carrying style attributions are measured shelves; the Met's casts are cross-check only. Every count in this note was taken two independent ways (structured API fields against the records' own descriptive text; script census against manual read). Where the two ways disagreed, the disagreement is printed and the reconciled figure is the one used. Nothing here is sent or presented; study note only.*

## 1. The spine: what was reachable, exactly

Ernst Herzfeld, *Der Wandschmuck der Bauten von Samarra und seine Ornamentik* (Forschungen zur islamischen Kunst II, 2; Berlin: Dietrich Reimer, 1923). Its bibliographic identity is verified: xii + 236 pp., 321 text figures, 101 plates (HathiTrust record 000583309). A full-view copy exists at HathiTrust (item mdp.39015016466057, rights pdus).

**The volume's pages were not reachable in this pass.** HathiTrust page-image delivery returned HTTP 403 to both the scripted route and the browser route (2026-12-19 and 2026-12-20); archive.org holds no copy (title searches 0; creator search surfaced only the 1910 *Samarra Aufnahmen* and the 1930 prehistoric-pottery volume). No ornament entry was encoded from the volume itself, and none was reconstructed from secondary description. **Ornaments encoded from the spine: 0.** What the spine contributes to this census is its attested footprint in the shelves:

- **Orn. 30** — British Museum OA+.11277 cites Herzfeld 1923, p. 33, pl. XXI, fig. 36, ornament 30.
- **Orn. 225, 233, 239** — cited with plate/figure references (Taf. LXXXV, Abb. 249) in the Smithsonian Herzfeld Papers, Photo File (see §5).
- The catalog therefore runs to **at least Orn. 239**. Its total number of entries is **not verified** from any reachable source and is not stated.

## 2. The V&A shelf — the encoded census

The V&A (CC0 API) holds 107 records with primary place Samarra. The declared shelf for this census is the union of the two architectural object types — "wall decoration" and "architecture fragment" — **37 records**, pulled in full (accession series A.xx-1922; the division of Herzfeld's finds, accessioned 1922). All 37 carry IIIF images; all 37 mention Herzfeld. The remaining 70 Samarra-place records (ceramics, glass, and further architectural pieces under other type labels) were not pulled; see "Remains undone."

**Materials, counted two ways.** By the structured materials field: plaster 28, (blank) 6, white marble 3. By the materials-and-techniques string: plaster-word 33, stone-word 3, (blank) 1. Reconciled against the descriptions, which name plaster or gypsum for the six field-blank records: **plaster wall pieces 34, stone 3** (A.63-1922 marble; A.62-1922 and A.64-1922 alabaster, both filed under "white marble" in the structured field — the discrepancy between the field and the descriptions is the V&A's, and is printed, not harmonized).

Of the 34 plaster pieces: **ornament 28, figural/pictorial 6** (three camel heads, three pictorial-frieze borders). Of the 28 ornaments, motif sequences were encoded in full for **23** and in part for **5** (the fragment preserves only part of the motif unit). The figural six were encoded as figural/border units. The encoding alphabet is the records' own descriptive vocabulary, fixed before grouping (data/va-encoding.json, with the code key).

### The encoding (V&A shelf)

| Accession | Code | Seq. | Style attribution, as printed | Herzfeld no. |
|---|---|---|---|---|
| A.99-1922 | VL | full | — | — |
| A.86-1922 | VL | full | — | 512 |
| A.87-1922 | VL | full | — | 512 |
| A.88-1922 | VL | full | — | 512 |
| A.89-1922 | VL | full | — | 512 |
| A.90-1922 | VL-var | full | — | — |
| A.92-1922 | TD | full | — | — |
| A.91-1922 | PV | partial | — | 512 |
| A.81-1922 | RB | full | Beveled Style | — |
| A.80:1-1922 | SP | full | Bevelled Style | — |
| A.124-1922 | FK | partial | Beveled Style; Herzfeld Style 1 (= Creswell C) | — |
| A.70-1922 | VS | full | Herzfeld style 'A' | 157 |
| A.71-1922 | PD | full | Bevelled Style; Herzfeld style A / Samarra 1 (= Creswell C) | — |
| A.94-1922 | FD | full | bevelled style (brief description only) | — |
| A.123-1922 | BS | full | Beveled Style | — |
| A.73-1922 | RT | full | Beveled Style | 884 |
| A.72-1922 | RT | full | Beveled Style (via pair record A.73) | 920 |
| A.79-1922 | PM | full | bevelled trefoil motif (brief description only) | — |
| A.93-1922 | PL | full | bevelled style | — |
| A.126-1922 | MR-base | partial | bevel-style | 728 |
| A.76-1922 | TL | full | Herzfeld's deep-cut style | — |
| A.75-1922 | FL | partial | Herzfeld's 'deep-cut' / Third Style | — |
| A.69-1922 | SM | full | Herzfeld style 3 (= Creswell style A) | — |
| A.82-1922 | IC | full | — | — |
| A.78-1922 | DG | full | — | — |
| A.77-1922 | GB | full | — | 511 |
| A.74-1922 | FP | full | — | — |
| A.125-1922 | MR-upper | partial | — | 728 |
| A.95-1922 | CH | full | — (figural) | — |
| A.97-1922 | CH | full | — (figural) | — |
| A.98-1922 | CH | full | — (figural) | — |
| A.84-1922 | PB | partial | — (pictorial border) | — |
| A.85-1922 | PB | partial | — (pictorial border) | — |
| A.83-1922 | PB | partial | — (pictorial border) | — |
| A.63-1922 | CO | full | — (marble) | I-N 32 (probable) |
| A.62-1922 | LF | full | — (alabaster) | — |
| A.64-1922 | SV | full | — (alabaster) | I-N 86 |

Code key (motif unit, from the records' descriptions): VL vine-leaf roundel · VL-var serrated vine-leaf roundel with hatched ground · TD teardrop-and-petal roundel · PV partial palmette volute · RB honeycomb entwined ribbon · SP conjoined-spiral repeat with pierced bosses · FK flask with central circle · VS vine-scroll/trefoil between quatrefoils · PD paddle-and-tulip repeat · FD fleur-de-lys/vase repeat with beaded strapwork · BS lobed boss over eight roundels · RT staggered bevel-edged rectilinear panels with drilled squares · PM pear motif with two circles, pearl collar · PL palmette volute in lozenge · MR merlon section · TL tulips from a chalice cup · FL fleur-de-lys with volutes, honeycomb surface · SM split palmette and vine leaf at a hexafoil border · IC interlacing-circle rosettes · DG trefoil diamond grid · GB drilled ball cluster · FP four-petal flowerhead · CH camel head · PB pearl-boss pictorial border · CO marble column panel · LF linen-fold · SV two-register vegetal scroll.

Herzfeld red inventory numbers are carried on **13 of the 37** records (512 ×5; 728 ×2; 157, 511, 884, 920, I-N 86 ×1 each; I-N 32 probable). Two records, A.69-1922 and A.70-1922, are parts of one corner element and carry two different sequences (SM / VS) between them — one object, two motif sequences, on the face of the records.

### Grouping by exact sequence equality

Pin collision nominates; exact sequence equality decides (the Contrafactum rule, as declared in the scope).

- **Exact class, 5 members — [VL]:** A.99, A.86, A.87, A.88, A.89 — five roundels, each described identically: carved in the shape of a vine leaf, incised lines. Four carry Herzfeld no. 512; A.99-1922 states no number. This is the only exact class of independent objects in the shelf.
- **Exact class, 2 records, 1 object — [RT]:** A.72 and A.73 are two sections of a single octagonal column (each record names the other as its pair). The equality is real and trivial: one object, two records.
- **Pin groups that do NOT resolve to exact equality:** the vine-leaf stem ×6 (A.90's serrated, hatched variant differs in sequence — a near miss, printed as one); camel heads ×3 (A.95, A.97, A.98 — the motif is one, the described details differ: moulding, relief depth, eye treatment); pictorial borders ×3 (A.83, A.84, A.85 — boss count, ground, and preservation differ); merlon sections ×2 (A.125 upper, A.126 base — both inv. 728, complementary sections, not the same sequence).

### Measured classes against Herzfeld's style attributions

Style language of any kind stands on **15 of the 37** records. The cataloguers mix notations — Herzfeld's numbered styles, his letter style, and Creswell's letters, sometimes equated in one breath ("Herzfeld's style A Samarra 1 (Creswell's style C)"). Attributions are reported above exactly as printed, not harmonized. The comparison, at measured type:

- **Bevel-named records: 11** (A.81, A.80:1, A.124, A.71, A.94, A.123, A.73, A.72, A.79, A.93, A.126) carrying **10 distinct motif sequences** (RT counted once). Agreement: every bevel-named record is a carved (not painted) plaster or, in the addendum below, marble piece — the manner is consistent at the level of technique. Disagreement, at the level this census measures: the beveled style does not correspond to any motif sequence; its members share none.
- **Style A / Style 1 group: 3 records, 3 sequences** (A.124 FK, A.70 VS, A.71 PD). No two equal.
- **Deep-cut group: 2 records, 2 sequences** (A.76 TL, A.75 FL) — the pair shares a surface treatment (honeycomb/crosshatch working), not a motif.
- **Style 3 group: 2 records, 2 sequences** (A.75 FL as "Third Style," A.69 SM as "style 3").
- **The one exact motif class, [VL] ×5, carries no style attribution in any of its five records.**

Measured conclusion, stated at its type: in this shelf, style attribution and motif sequence vary independently. Every attributed group spans distinct sequences; the single repeated exact sequence is unattributed. This is consistent with what Herzfeld's styles are — classes of carving manner, not of motif — and the census prints it as a measurement of the shelf, not as a judgment on the 1923 system, whose own definitions could not be read in this pass (§1).

## 3. The British Museum shelf

BM collection pages are script-rendered and its SPARQL endpoint returned no data in three attempts by two methods; the shelf below is built from BM record text surfaced through the search index — **11 records individually verified**, and no total for BM's Samarra holdings is claimed:

- **Carved/moulded stucco with style attribution: 2.** OA+.11277 — engaged capital, stucco, **style A**, citing Herzfeld 1923 p. 33, pl. XXI, fig. 36, **orn. 30**, find no. I.-N.884. (The same find number, 884, stands on V&A A.73-1922, an octagonal column section; the two records are different objects in different museums carrying one number — printed as found, unexplained.) OA+.10921 — palmette head, moulded stucco, **style B**. Two records, two different styles, two different motifs: on this shelf the attributions neither agree with each other nor repeat a sequence, and two records decide nothing further.
- **Painted plaster: 8** (OA+.11238, OA+.10995, OA+.11119, OA+.10872, OA+.11040, OA+.11229, OA+.10962, OA+.11131; the fragment OA+.10876 joins OA+.10872) — painting, the territory of Herzfeld's 1927 *Malereien* volume, outside this census's scope; listed so the shelf's shape is honest: most BM Samarra plaster is painted, not carved.
- **Undecorated plaster: 1** (OA+.10930, ceiling plaster, I.-N.494).

## 4. The Met cross-check

The Met's Samarra set numbers **167 records** (the first census's count and this pass's API count agree). Its stucco holdings are **4 records, all casts** (objectIDs 448169, 448170, 448171, 448172; Purchase, Edward C. Moore Jr. Gift, 1927): "Cast of a Dado Panel"; "Cast of a Ninth-Century Wall Panel Carved in the 'Beveled Style'"; "Casts of Dado Panels in the 'Beveled Style'"; "Cast of Wall Panel." Two of the four name the beveled style — cross-check agreement with the shelves above. None is public domain; **none carries an image or a motif description: UNREADABLE for motif purposes, ×4**, counted as their own line as the method requires.

## 5. Berlin and the Smithsonian — identified, not measured

- **Berlin, Museum für Islamische Kunst:** the V&A's object histories state that **100 panels of carved stucco** from Samarra were shipped to Germany and are now in Berlin. The SMB's Samarra project page records the excavation photograph archive: **1,250 negatives + 192 slides digitized (1,442 items, by February 2022)**. No Berlin object records were pulled in this pass (no verified record-level route); nothing Berlin is encoded or counted beyond these two published figures.
- **Smithsonian Institution, Ernst Herzfeld Papers (FSA.A.06), Photo File:** 19 records. Two surfaced in the first census cite the 1923 catalog directly (ornament nos. 225, 233, 239; Tafel LXXXV; Abb. 249). Attestation only — reproduction requires repository permission; no sequences encoded from photographs not seen.

**Addendum (surfaced, outside the declared shelf):** V&A O448936 — a marble architecture moulding, Herzfeld no. I-N 36, "carved in the Beveled Style," motif: raised oblong petal panel tapering to two round bosses above a raised band (Dar al-Khilafa). It surfaced through search, not through the two queried type classes; it is recorded here so the shelf's edge is visible, and it is not folded into the counts above.

## 6. UNREADABLE — the line as a whole

- The 1923 catalog's own entries: **all of them** — volume unreachable for page images (§1). Attested ornament numbers only: 30, 225, 233, 239.
- Met casts: **4** (no image, no motif description).
- Berlin object records: **not pulled** — the 100 panels are a published figure, not a census.
- BM Samarra holdings beyond the 11 verified records: **not countable** by the routes reachable in this pass.

## Remains undone

1. **The spine itself.** The whole census waits on the 1923 volume's plates: HathiTrust delivery unblocked (a library route, or the copy's page images by another holder), or a physical copy. Until then the ornament catalog — the thing the styles were defined on — is attested only at four numbers (30, 225, 233, 239) and its total is unverified.
2. **The V&A's other 70 Samarra-place records**, including further A.-series architectural pieces under other type labels (one surfaced in the addendum). The API's type filter silently returns the full set for non-vocabulary type terms, which is how the boundary was found; a full pull of the 107 with per-record type screening is the next pass's first job.
3. **Berlin object records** for the 100 stucco panels — the largest single shelf, unmeasured.
4. **The BM shelf in full** — needs a working route to BM record data (the SPARQL endpoint returned nothing in three attempts; the pages do not render to a text fetcher).
5. **Image-level encoding.** This pass encoded from the records' published descriptions. The V&A records all carry IIIF images; encoding the sequences from the images themselves — and checking description against image — is the verification pass this census has not yet had.
6. **The I.-N.884 duplication** (BM OA+.11277 / V&A A.73-1922) — flagged, unexplained; resolving it wants the excavation find lists, not the museum records.
