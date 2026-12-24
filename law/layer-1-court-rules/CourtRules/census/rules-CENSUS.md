# Census — Washington court rules (Law Steward, Layer 1)

Counted 2026-12-22 by Talitha, from the pinned official PDFs.
Machine-readable census: `census/census.json`; counting rules:
`census/RULES.md` (declared before counting, with the amendments the
books required); pins: `source/PIN-MANIFEST.md`.

## The pins

- **Statewide**: the eight sets of PLAN.md Layer 1 from
  courts.wa.gov, one official PDF per rule — **600 PDFs,
  29,302,720 bytes**, each SHA-256 hashed in the manifest
  (CrR 65, CrRLJ 76, ER 67, JuCR 82, RAP 180, RALJ 45, IRLJ 26,
  GR 59). No rule listed without a PDF; all files re-hashed clean.
- **Thurston County local**: Superior Court combined rules (eff.
  9/1/2026, county's own site) and District Court combined rules
  (courts.wa.gov-hosted, 9/1/2024 edition — the newest the official
  index carries), plus, on David's direction of 2026-12-22, the
  **91 Superior individual-rule PDFs** (9,855,165 bytes, hashed in
  `source/LOCAL-Thurston/individual-manifest.json`).

## The count

A word is a whitespace-delimited token as printed. Kinds: BODY (the
rule's operative text), TITLE WORDS (caption, apart), HIST (the
trailing bracketed adoption/amendment history), NOTE (Comment
sections), apparatus (contents and front matter in combined books).

**Statewide — 600 rules:**

| Set | Rules | Body | Title | Hist | Note |
|---|---:|---:|---:|---:|---:|
| CrR | 65 | 41,576 | 170 | 871 | 807 |
| CrRLJ | 76 | 44,512 | 202 | 910 | 123 |
| ER | 67 | 9,853 | 268 | 423 | 429 |
| JuCR | 82 | 20,988 | 332 | 845 | 0 |
| RAP | 180 | 50,359 | 710 | 2,776 | 0 |
| RALJ | 45 | 6,837 | 189 | 462 | 0 |
| IRLJ | 26 | 8,011 | 94 | 450 | 0 |
| GR | 59 | 45,382 | 249 | 830 | 8,004 |
| **Total** | **600** | **227,518** | **2,214** | **7,567** | **9,363** |

(GR's note words are its rules' long official comments — GR 22,
11.2, and 15 carry most of them.)

**Correction (v3, 2026-12-22).** The figures above are corrected
from the census as first issued: rule-number heading lines are
labels, not body words (1,520 label tokens across the four books,
1,134 of them statewide), and the Evidence Rules' terminal
"Comment <number>" blocks are notes, not body (429 words moved in
ER). Both catches were Claude's, made against the census data after
his build; the data's tokens never changed, only their kinds. The
build built from the earlier figures is superseded by a
regeneration against this corrected census.

**Thurston County local — counted as separate books, never mixed:**

| Book | Units | Body | Title | Hist | Note | Apparatus |
|---|---:|---:|---:|---:|---:|---:|
| Superior, combined (eff. 9/1/2026) | 91 rules | 31,674 | 268 | 1,280 | 108 | 1,066 |
| Superior, individual PDFs | 91 rules | 32,038 | 268 | 1,281 | 106 | — |
| District, combined (9/1/2024) | 11 rules | 2,613 | 49 | 56 | 0 | 84 |

The two Superior printings stand as separate books, counted apart,
neither governing. Their captions agree exactly (268 = 268) and
their histories within one word (1,280 against 1,281). Their bodies
differ by 364 words, and the difference is localized, not spread:
LGALR 9 accounts for 233 of it (the combined book prints that rule
shorter), and the rest is small drift in a handful of rules (LCR 87
+21, LCR 40 +10, LCAR 8.6 +10, LAPR 28 +8 against LCR 11, LCR 59 and
LJuCR 4 at −8 each) — the 2026 combined book and the separately
published per-rule PDFs are not the same printing, and the census
prints both rather than choosing. (An earlier pass at the combined
book, segmented by bare heading lines, misread its own figures —
body 32,873, titles 380 — because contents blocks posed as rules
and segments absorbed their neighbors; the anchor-segmented recount
above supersedes it, and the correction is recorded here because
the first figures were shown before the recount.) The District book
is genuinely slim — the eleven rules of its contents (LCRLJ 5, 26,
40, 54, 55; LCrRLJ 3.2, 3.4, 3.7, 6.1.1; LIRLJ 3.5, 6.6); its two
contents blocks stand in the apparatus, not as rules.

## How it was verified

- Every file was extracted two independent ways (pdftotext default
  and -layout). Agreement is on the canonical token multiset of the
  whole file (hyphen-broken words rejoined for the comparison only —
  the counts themselves never rejoin; see RULES.md). **689 of the
  693 files agree exactly.** The four that differ were inspected and
  ruled as extraction artifacts, counts standing from the default
  extraction: JuCR 7.7 (form numerals), RAP 1 and RAP 13 (form-
  caption punctuation), GR 40 (a two-column page -layout interleaves
  mid-word). The combined books are files in that count: their 102
  rule segments (91 + 11) were verified by the anchor segmentation
  itself and by conservation — each book's segments plus its
  apparatus reproduce its extracted token stream exactly (Superior:
  but for the one "Comment" heading word consumed as a kind marker).
- Pin counts were verified two ways at pinning (index rows against
  raw link counts, then files on disk), and all 693 files re-hashed
  in a separate pass with zero mismatches.

## Named limits

- The District combined PDF's currency past the courts.wa.gov index
  (9/1/2024 edition) is unverified; courts.wa.gov publishes local
  rules for convenience and the clerk of court holds the official
  record (GR 7(d)) — the Superior book comes from the court's own
  county page.
- Form-heavy rules (the CrR 4.2 plea forms, the RAP forms) are
  counted as printed text; their blank lines and checkboxes carry
  few words and the counts say so.
- This census counts the rules as pinned on 2026-12-22. Court rules
  amend on the Supreme Court's calendar (customarily September 1);
  an amendment is a new pin and a delta census, never a silent
  update.
