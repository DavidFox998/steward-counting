# Study 1 — Steward pinning beyond scripture
2026-12-09. Declared pins filed before measurement:
`STEWARD-STUDY1-DECLARED-PINS-2026-12-09.md`. Failures beside passes.

## Declared method
Latin-script value table, declared before counting: **a1z26** (a=1…z=26),
case folded, accents folded to base letter (á→a, ñ→n — declared lossy),
non-letters excluded. Alternatives considered and not used for headline
numbers: Scrabble values, prime/positional weights. Reason for baseline:
human-auditable, zero fitted parameters — same discipline as VALUE-TABLES v1.
Unit: article/amendment where the corpus is articled; sentence otherwise;
both reported.

## Corpora and sources (retrieved 2026-12-09)
- UDHR English, 30 articles — un.org official text.
- UDHR Spanish, 30 articles — UN resolution text (jsdelivr `udhr` package mirror).
- US Bill of Rights, Amendments I–X — National Archives transcription (UCI mirror).
- GPL-3 legal prose, 180 sentences — local `/usr/share/common-licenses/GPL-3`.
- **Not obtained:** full US Constitution in machine-readable form through the
  browser route. H1 (≥95% sentence uniqueness, full Constitution) is therefore
  **untested as declared**; the Bill of Rights + GPL-3 are the legal-text
  measurements actually made. No number below is a Constitution number.

## Results vs declared hypotheses
| # | Hypothesis | Result | Verdict |
|---|---|---|---|
| H1 | Constitution sentences ≥95% unique | not measured (see above); BoR clauses 17/17, GPL-3 178/180 = 98.9% | UNTESTED / proxies pass |
| H2 | UDHR-EN articles 100%, sentences ≥95% | articles **30/30**, sentences **60/60** | PASS |
| H3 | UDHR-ES same thresholds | articles **30/30**, sentences **57/57** | PASS |
| H4 | word substitution changes pair ≥99%; letter change 100% | word 1394/1398 = **99.71%**; letter 1400/1400 = **100%** | PASS |
| H5 | no cross-language pair invariant | 0/30 equal pairs, 0/30 equal totals, 1/30 equal letter counts | PASS (honest null) |
| H6 | English words <15% unique | 155/1827 tokens = **8.5%**, max collision 135 | PASS |

Bill of Rights: amendments 10/10 unique, clauses 17/17 unique.
GPL-3: one collision in 180 sentences — pair (84, 976) shared by two
unrelated sentences. That is the failure, printed: at ~84 letters,
collision is possible, roughly 1-in-180 in this corpus. Short GPL
sentences (<60 letters, n=25) were 25/25 unique, so the collision is
not a short-text effect alone; it is birthday-paradox density in the
(letters,total) lattice. Scripture's 87.5% unique-pair rate over
37,376 verses vs ~99–100% here is mostly corpus size, not sanctity:
uniqueness decays as n grows toward lattice density. Pinning scales
like a fingerprint with a known collision rate, not like a proof of identity.

Example pins: UDHR Art. 3 EN (51, 637), ES (67, 671);
Amendment II (115, 1254); Amendment VIII (93, 1106).

## Misquotation detection
- Single-word substitution (random vocab word, 1,398 trials): detected
  99.71%. The 4 misses are same-pin word swaps (e.g. *directly*→*securing*,
  *shall*→*means* — different words, identical (letters,total)).
  120 of 503 vocabulary types sit in pin-collision groups
  (*cultural/petition/literary*; *religion/entitled*; *upon/only*).
- Single-letter substitution: 100% detected (by construction — total shifts).
- **Adjacent-word transposition: 0% detected (1,400 trials).** Pinning is
  order-blind: it is a bag-of-letters measure. Any permutation of the same
  letters — word swaps, anagrammatic rewriting — keeps the pin. This is
  the sharpest limit found, and it is structural, not fixable by a better
  value table. A positional stream (Steward already carries streams in the
  corpus editions) is the named remedy if order-sensitivity is wanted.

## Cross-language
Same article, two languages: pins never match (0/30), totals never match.
What *is* near-invariant is scale: ES/EN letter ratio mean 1.124
(range 0.885–1.352), letter counts correlate r=0.989, totals r=0.988 —
that is translation length-tracking, not a pin invariant. Mean value per
letter differs by language (EN 11.65, ES 10.70 under a1z26), so the total
carries a language fingerprint. Honest statement: **a pin identifies a
statement within one declared edition of one language; it does not
identify meaning across languages.** Cross-language identity would need
a declared alignment layer (article number does that job in UDHR already).

## Linguistics fit — what pinning is and is not
- **vs hashing:** a hash is stronger (collision-resistant, order-sensitive)
  and opaque. A pin is weaker and *auditable*: two small integers a human
  can recompute by hand, meaningful under ancient value tables
  (gematria/isopsephy/abjad are the historical instances), declared before
  measurement with falsifiers. Hashes answer "same bytes?"; pins answer
  "same statement, under a declared public measure?" — and fail in
  inspectable ways (same-pin words are listable, as above).
- **Citation integrity:** the natural home. Frozen, articled, much-quoted
  corpora — constitutions, declarations, codes, standardized translations,
  liturgies — where misquotation is common and detection at 99.7% per
  word-swap, with a two-integer citation suffix, is useful. Pin + article
  number is a checkable citation; pin alone is not (collisions exist).
- **Textual criticism:** pins can fingerprint witnesses/editions and flag
  where a copy diverges, but order-blindness and accent-folding mean they
  complement, never replace, collation. Variant readings that permute
  words are invisible to the pair.
- **Stylometry:** mean total/letter is a crude language/author statistic
  (EN 11.65 vs ES 10.70 here); the pair distribution over sentences is a
  weak style feature. Not competitive with modern stylometry; not the point.
- **Word level:** replicates Beacon's pilot — 8.5% unique. Pinning
  addresses statements, not words. Any product claim must say so.

## Bottom line for David
Pinning generalizes: 100% article/sentence uniqueness in UDHR EN+ES and
the Bill of Rights, 98.9% in 180 GPL-3 legal sentences, 99.71%
misquotation detection per word swap — under a value table declared
before counting, with no fitted parameters. Its limits are equally
measured: order-blind, word-weak, collision-prone as corpus size grows,
language-bound. Scripture was the proving ground because its corpora are
frozen and its value tables ancient; the method's second home is any
frozen, articled, much-quoted text — law first.
