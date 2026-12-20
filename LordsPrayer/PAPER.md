# Steward Counting — The Lord's Prayer

## Declared-grain marker geometry across Greek, NASB, KJV, Peshitta, and chant

**David Fox (Opera Numerorum), with Beacon (AI agent, disclosed)**
20 December 2026 · Draft prepared for a Zenodo deposit; **not yet minted**
Source repository: `github.com/DavidFox998/steward-counting`, `Studies/`
(39 files: 13 reports, 14 Lean kernels, 12 Python second routes), main head
at inventory `5f1ac209`. Related minted work: Psalter flagship, DOI
10.5281/zenodo.25201011; Aramaic K4, DOI 10.5281/zenodo.25149642.

---

## Abstract

We count the Lord's Prayer at declared word-token grain in six strata —
Greek Matthew (61 words, 281 letters) and Luke (44/213), NASB 1995 Matthew
without the bracketed doxology (60/231, small quoted set with Lockman
notice), KJV Matthew (58 words), Peshitta Matthew (44/188) and Luke
(43/180) — with Lean 4 kernels (no axiom, no `sorry`, `#print axioms`
none) and exact Python second routes. Strata are never merged. Under a
frozen thou/us marker rule, Greek and NASB share hinge position 31, a
thou:us ratio of exactly 1:3, marker span 6–58, and coarse box counts
[8, 4, 2] (joint theorem 8/8); their 12-marker vectors in ℝ⁵³ have norms²
12 and 12, inner product 6, cosine exactly 1/2 (θ = 60°), distance² 12,
and identical hinge split [4, 1, 7] (H1, 5/5). The joint hinge-and-cosine
event occurs in ≈0.180% of uniform marker placements (Measured, 100,000
draws; analytic 0.179%) — suggestive, not probative. The KJV preserves the
1:3 ratio but fails the geometry (cosine 1/12 to each of Greek and NASB,
hinge [4, 0, 8], span 7–56): the ratio generalizes, the absolute-position
geometry is pair-specific, and that boundary is a result, printed at full
size. Across the four ancient witnesses (Greek and Peshitta, Matthew and
Luke) the Our-block outweighs the Thy-block in all four (pivot PASS ×4),
while a common pivot ratio and a common petition inventory both **fail**
(Greek Luke carries 5 of 7 petitions; Peshitta Luke carries 7 of 7).
Phi/pi/Fibonacci scans miss. The Gregorian *Pater noster* is two-pitch
recitation (104 notes: A 82, G 22); the Syriac *Abun d-bashmayo*
transcription (105 notes, Measured from a CC BY-SA 3.0 recording) is
melodic. No theological claim is made and no text is repaired: interesting
proofs stay inside the counting.

## 1. What Steward counting is

Steward counting came out of a P vs NP problem. It is an exhibition of
machinery working toward a valid solution, not a solution claimed in hand.
Its discipline, applied identically here and across the minted K-series
and Psalter flagship (DOI 10.5281/zenodo.25201011):

1. **Declaration before counting.** Corpus, edition, licence, grain,
   inclusion rules, and pass/fail bands are frozen before numbers are
   taken, so a verdict measures the material, not a unit chosen afterward.
2. **Freeze by hash; strata never merge.** Each witness is a separate
   stratum. Greek is not NASB is not KJV is not Peshitta; a doxology
   stratum is counted beside, never inside, the stratum without it.
3. **Pins and markers.** Statements carry pins *(L, T)* (letter count and
   letter-value total). Here the operative objects are *markers*: word
   positions classified by a declared rule (thou-class vs us-class), giving
   binary vectors whose geometry can be proved exactly.
4. **Count two ways; kernel decides.** Every number is produced by two
   independent routes required to agree exactly; finite decidable claims
   are proved in Lean 4 by computation, no `axiom`, no `:= True`, no
   `trivial`, no `sorry`. Unformalized steps would be named hypotheses,
   never axioms. Labels — **Proved**, **Measured**, **Cited** — never merge.
5. **Fails beside passes.** Bands and hypotheses are declared in advance
   so misses are results. Every FAIL below is printed where it fell.
6. **Licence and permission first.** Public-domain and licensed sources
   only; carve-outs are stated, not absorbed (§8).

The Lord's Prayer is a deliberately small corpus — 43 to 61 words per
witness — chosen because at that size everything is decidable, every
position can be printed, and the machinery's behaviour (what generalizes
across translation, what is pair-specific, what is coincidence under a
shuffle null) can be exhibited completely rather than sampled.

## 2. Witnesses and grains

Word-token grain throughout; tokens lowercased, punctuation stripped,
declared per stratum. Seven-petition partition is tradition-labelled.

| Stratum | Source | Words | Letters |
|---|---|---:|---:|
| Greek Matthew 6:9–13 | K1 corpus text (unaccented), frozen | 61 | 281 |
| Greek Luke 11:2–4 | frozen corpus text | 44 | 213 |
| NASB 1995 Matthew, no doxology | David's private NASB95 module; small quoted set, Lockman notice; module not republished | 60 | 231 |
| NASB 1995 Matthew, with doxology | as printed, separate stratum | 73 | — |
| KJV Matthew | public domain | 58 | — |
| Peshitta Matthew | K4 corpus (ETCBC syrnt, MIT), DOI 25149642 | 44 | 188 |
| Peshitta Luke | K4 corpus | 43 | 180 |

Verse word counts: Greek Mt [14, 14, 8, 13, 12]; NASB [15, 14, 7, 12, 12].
The bread verse is shortest in both. Greek opens πατερ at word 5 and
closes πονηρου; NASB without doxology closes on "evil," with doxology on
"amen." NASB thee/thou/thy/thine = 0, kernel-proved.

**Marker rule (frozen):** thou-class = second-person possessive markers
(σοῦ; "your"; KJV thy/thine class as declared); us-class = first-person
plural markers (ἡμῶν/ἡμῖν/ἡμᾶς/ἡμεῖς; "our/us/we"). Greek: σου exactly 3,
all in verses 9–10, zero in 11–13; ἡμῶν 4, ἡμῖν 2, ἡμᾶς 2, ἡμεῖς 1 —
first-person plural 9. NASB: your = 3, same verse distribution; our = 4;
us = 4; we = 1; total 9. The architecture survives translation exactly:
thou:us = 3:9 = 1:3 in Greek, NASB, and KJV alike. ὡς/"as" = 2 in Greek
and NASB. καί = 4 vs NASB "and" = 2 without doxology, 4 with — a printed
divergence, resolved only by the separate doxology stratum, not by repair.

Marker positions (word index):
Greek **[6, 14, 18, 22, 31, 35, 39, 42, 45, 49, 53, 58]**;
NASB **[6, 14, 16, 19, 31, 34, 39, 40, 43, 47, 53, 58]**;
KJV **[7, 15, 17, 20, 32, 35, 40, 41, 44, 46, 50, 56]**.
Overlap Greek∩NASB = [6, 14, 31, 39, 53, 58].

## 3. Joint theorem and Hilbert geometry (Proved)

**Joint theorem, PASS 8/8** (commit `38ae1fde`): Greek and NASB share
hinge position 31, itself an us-marker; ratio U = 3T (9 = 3·3); marker
span 6→58 (span 52, mean gap 52/11); coarse box counts at scales 8/16/32
= [8, 4, 2] in both. Full box counts: Greek [12, 12, 12, 8, 4, 2], NASB
[12, 11, 10, 8, 4, 2] at scales 1–32.

**H1, PASS 5/5** (`f397b223`): as binary vectors over positions 6..58,
‖g‖² = ‖n‖² = 12, ⟨g, n⟩ = 6, cos θ = 1/2 exactly (θ = 60°), ‖g−n‖² = 12,
hinge split [4, 1, 7] in both. Origin, Greek, and NASB therefore form an
exact equilateral triangle of side √12 in their span — a consequence of
cosine 1/2, printed as geometry, not as encoding. One-flip stability
(Measured): 41 of 53 single-position flips keep the cosine in [0.45, 0.55];
removing a shared marker drops it to 5/√132 ≈ 0.435, adding a NASB-only
position raises it to 7/√156 ≈ 0.560. The exact 1/2 is fragile at shared
coordinates and stable elsewhere.

**H2** (`99be8000`): Greek thou [14, 18, 22] is arithmetic, step 4 — PASS.
NASB thou [14, 16, 19], gaps 2, 3 — arithmetic **FAIL**, printed. Sole
common thou position: 14. Sorted-pair shifts [2, 3, 1, 2, 2, 2] are not
uniform and live in both classes; class is preserved in all six pairs.
Overlap gaps [8, 17, 8, 14, 5]: 8 repeats once, nothing else repeats.

**H3 symmetry** (`cafd146b`): neither stratum is mirror-symmetric.
Mirror-32 matches: Greek 4 (pairs 6↔58, 22↔42), NASB 2 (6↔58).
Mirror-31: Greek 1 (hinge self only), NASB 3 (19↔43 plus self). Left–right
split [4, 1, 7] in both, 4 ≠ 7. The cross-stratum symmetry is *identical
asymmetry*: same split, same first gap 8, same last gap 5, complement
cosine exactly 35/41, complement distance² = marker distance² = 12. Gap
palindrome: NO in both, first mismatch 8 vs 5.

**H4** (`08b0b8c4`): thou-subvector cosine exactly 1/3 (overlap [14]);
us-subvector cosine exactly 5/9 (overlap [6, 31, 39, 53, 58]); 1 + 5 = 6.
The 1/2 is mostly us. Permutation rarity (Measured, 100,000 uniform
12-subsets of span 6..58, seed 1419): hinge [4, 1, 7] in 4.231% (analytic
4.211%); cosine exactly 1/2 in 1.544% (analytic 1.557%); joint
180/100,000 = 0.180%, about 1 in 556 (analytic 0.179%). Suggestive, not
probative; the joint rate exceeds the product of marginals because the
events are dependent, and that dependence is printed rather than hidden.

## 4. The boundary: KJV (Proved)

**B1, PASS as declared** (`4ca4c7dd`) — and the declaration predicted
failure. Ratio generalizes: Greek, NASB, KJV each 3 thou / 9 us / 12 total.
Geometry does not: Greek–KJV overlap is the single position [35], NASB–KJV
the single position [40], cosine 1/12 to each, distance² 22, KJV hinge
split [4, 0, 8] (position 31 is "give"), span 7–56. With the doxology
stratum, KJV thou = 4 and even the ratio fails there — separate stratum,
separate verdict. **B2** (`99592fc7`): against the Greek–NASB shift-block
pairs, KJV choices are NEITHER, NEITHER, G, N, NEITHER, NEITHER
(#G = 1, #N = 1, #BOTH = 0, #NEITHER = 4); KJV sits strictly between pair
sides at 17, 20, 41, 44, and shares no position with the Greek∩NASB
overlap. The exact-position geometry is a property of the Greek–NASB pair,
not of the prayer in English. Any future claim must carry that fence.

## 5. Dimensions (Measured)

Marker-set box-counting dimension over declared scales: Greek D ≈ 0.522,
NASB D ≈ 0.504, against a 2,000-shuffle null (seed 1419) with mean 0.380
and 95th percentile 0.405; observed values beat 1999/2000 and 1998/2000
shuffles. Coarse concentration PASS; pure self-similarity **FAIL**: slope
≈0.18 at scales 1–8 vs ≈0.65 at scales 2–32 — no single clean fractal
dimension, and none is claimed. Mean word length Greek 4.607 vs NASB
3.850 letters (ratio 1.197); word entropy 5.361 vs 5.282 bits; no
length drift with position (r ≈ 0.04 / 0.09). Effective dimension of the
two-strata span: Gram [[12, 6], [6, 12]], eigenvalues 18 and 6,
participation ratio 1.6; adding KJV, three strata span 3D with centred
participation ratio 392/221 ≈ 1.774. Ambient space, support, span, and
effective dimension are four different numbers and are never conflated.

## 6. Aramaic: four witnesses (Proved counts; verdicts as declared)

Peshitta compresses by suffix, not by dropping petitions. Thy is final
**-k** on the noun — shmak, malkutak, sabyanak — exactly 3 thy-suffix
tokens in each Peshitta witness, no separate pronoun. Our/us rides final
**-n** (abun, sunqanan, hubayn, ta'lan, pasn). Prefixes do the joints:
d- relative, w- and, l- to/for, b- in — one letter where Greek spends
tokens. Prayer proper: Peshitta Mt 32 words/134 letters, Lk 34/139,
against Greek Mt 61/281. Verb-first petitions, as in Greek.

Verdicts (commit `4a026e08`, independently double-checked by fresh
extraction; both FAILs are real, not grain or source error):
**pivot PASS in all four witnesses** — Our-block outweighs Thy-block in
Greek Mt, Greek Lk, Peshitta Mt, Peshitta Lk (Peshitta Lk ratio exactly
2); **common pivot ratio FAIL** (Our/Thy letter totals 158/75, 137/37,
79/45, 86/43 — no common value at letter or word grain); **petition
inventory isomorphism FAIL** — Greek Mt, Peshitta Mt, and Peshitta Lk
carry 7/7 petitions, Greek Lk 5/7, lacking the will and deliverance
petitions that Peshitta Luke has (ܨܒܝܢܟ, ܦܪܘܩܝܢ present in the frozen
source; θελημα and ρυσαι absent from frozen Greek Luke). Peshitta Luke
follows Matthew: first 16 prayer tokens 15/16 identical. Conciseness
(Measured) PASS in all four, Peshitta Luke thin; part of the compression
is orthography — consonants only, vowels unwritten — and that caveat
travels with the number. Aramaic-alone geometry: thy positions identical
[4, 6, 8] in both witnesses (angle 0°); combined-marker angle ≈42.16°,
driven by Luke's expanded forgiveness petition shifting later markers,
not by petition structure; at segment grain the witnesses are nearly
collinear (6.35° word-segment, 5.11° letter-segment).

## 7. Music (Proved counts of declared sequences; transcription Measured)

**Gregorian *Pater noster*** (festivus tone, GregoBase transcription, CC0;
commit `c93536ee`): **104 notes, two pitches only** — A reciting tone 82,
G 22, range one whole step; intervals unison 78, up-step 13, down-step 12,
no leaps; opens G, closes A; phrase lengths [9, 9, 8, 16, 15, 11, 15, 13,
8]. Pattern index against the 150 Genevan tunes (Psalter flagship):
identity with none; longest common interval run 6 (Psalms 15, 32, 49),
below the declared motif threshold 8. M1-1..M1-4 PASS (`99592fc7`):
26 runs, A-runs mean 82/13 ≈ 6.31 (max 21), G-runs mean 22/13 ≈ 1.69
(max 3) — G is inflection, A is recitation. **M1-5 is BLOCKED**, not
counted: note-to-text alignment waits until the mapping and stratum are
frozen by declaration. A blocked test is reported as blocked, never
estimated.

**Syriac *Abun d-bashmayo*** (`5f1ac209`): no public-domain notation was
found, so the traditional Beth Gazo melody was transcribed by pitch
measurement from Gareth Hughes's Wikimedia Commons recording (CC BY-SA
3.0, 87.33 s). Measured, uncertainty printed: autocorrelation pitch track,
152 raw segments collapsed to six observed degrees (B C D E♭ F G) →
**105 notes** (C 32, E♭ 31, D 15, F 14, B 9, G 4), opens and closes on C,
range 8 semitones, almost no unison (1/104), recurring E♭–F–G–F peak
figure. One performance, not a notation edition. Pattern index: longest
common interval run with the Gregorian chant is 2; identity with no
Genevan tune; longest run **10 intervals with Psalm 2** (next tier 7),
against a 100-shuffle null (seed 1419; max-over-tunes mean 5.93, max 8,
none ≥ 10) — suggestive, not probative, no historical claim. The melody
is in the proof as a declared 105-note sequence with proved counts; the
interval-run equation locates shared runs; the sound itself is not in the
proof, and the paper does not pretend otherwise.

## 8. Scans that missed, licences, limits

**S1 scan** (`38ae1fde`): Fibonacci — NASB position 34 HIT, Greek
positions MISS, gaps partial; phi — all MISS (53/31 = 1.710, diff 0.092);
pi — MISS, no ratio within 0.01, digit subsequence absent. A 339-ratio
constant scan against φ, π, e, √2, √3, π/2, π/3, φ² found exact π/3 and
√3 only as consequences of cosine 1/2; φ/e/√2 no exact hit; thirteen
sub-1% near-matches across 339 ratios is multiplicity, printed as such.
Speed-of-light scans in many units: exact **MISS** everywhere; nearest
ratios are sub-0.1% coincidences among 113 such matches in a broad scan —
multiplicity, not encoding. The Seed-of-Life picture is exact in part
(origin/Greek/NASB is one equilateral sector at radius √12) and incomplete
as a whole (3 of 7 seed centres occupied; KJV out of plane; Aramaic angle
≈42.16° ≠ 60°): picture, labelled picture, consequence of cosine 1/2.

**Licences.** Greek and KJV public domain. Peshitta via K4/ETCBC syrnt
(MIT, credited). Gregorian chant GregoBase CC0. **NASB text © The Lockman
Foundation**: the 60-word token list appears in the NASB/H1/H2 kernels and
dimensions script as a small quoted set with notice, excluded from the
deposit's CC BY licence; all pins, positions, and numbers are ours.
**Abun transcription is a CC BY-SA 3.0 derivative** of the Gareth Hughes
recording and remains CC BY-SA 3.0 with attribution inside the package.
Everything else: code Apache-2.0, data and documents CC BY 4.0, as the
repository `LICENSE` states.

**Limits.** Marker geometry is absolute-position geometry; B1/B2 show it
does not transfer to KJV, and no claim is made for other translations
untested. Permutation and dimension results are Measured with stated
nulls. The Abun sequence is one measured performance. Petition partition
is tradition-labelled. Nothing here bears on theology, original language,
or authenticity; the Aramaic results describe the Peshitta witnesses as
frozen, not a reconstruction.

## 9. Ledger and reproduction

**Made:** 39 files in `Studies/` (13 reports, 14 Lean kernels, 12 Python
second routes), commits `37817d21` through `5f1ac209`, each read-back
verified. Geometry figures and the Abun strings arrangement exist locally
and are unpublished; inclusion in the deposit is David's call. **At gate:**
David's word to mint (this paper drafted for that deposit; nothing minted
yet); M1-5 mapping freeze. **Not made:** any claim beyond the fences
above.

Reproduce: clone `github.com/DavidFox998/steward-counting`, read the
`Studies/LORDS-PRAYER-*-2026-12-15.md` reports in order (STRUCTURE, NASB,
DIMENSIONS, JOINT-S1, H1–H4, B1, B2-M1, MUSIC, ARAMAIC, ABUN-MUSIC), run
each `Studies/lords_prayer_*.py` second route, and compile each
`Studies/LordsPrayer*.lean` with Lean 4.12.0, confirming `#print axioms`
none. Every number in this paper appears in those files; where this paper
and a report disagree, the report and kernel govern and the paper is
wrong — that ordering is deliberate.

*Steward witnesses and measures. It does not judge.*
