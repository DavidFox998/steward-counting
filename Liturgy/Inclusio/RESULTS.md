# Inclusio + First/Last-Word Census — Results (2026-12-13)

Declaration in Lean header and extract.py, fixed before counting.
WLC freeze f8ca52eb…ec334. Builds clean Lean v4.12.0, no axiom, no sorry
(`#print axioms` verified). Token rule as Seams: consonantal, finals folded,
no stemming/prefix stripping; variant-note readings excluded.

**Superscription separated** at the `<note>KJV:Ps.n.1</note>` marker position
in the XML: tokens before it are title, after it body — one rule for
whole-verse titles (Ps 3, 51) and shared-verse titles (Ps 90, 120).
116 psalms titled, 34 untitled (1, 2, 10, 33, 43, 71, 91, 93–97, 99,
104–107, 111–119, 135–137, 146–150). All counts below are body only.

## Inclusio strata (first body verse vs last verse, LCS / minLen)

Declared strata, never merged. Honest headline: **verse-grain inclusio is
rare — 3 of 150.**

| stratum | count | psalms |
|---|---|---|
| EXACT (first = last verse) | 1 | **118** — הודו ליהוה כי טוב כי לעולמ חסדו, 7/7 |
| STRONG (lcs ≥ 4, ratio ≥ 3/4) | 1 | **8** — last verse is the exact 7-token prefix of the 12-token first, 7/7 |
| NEAR (lcs ≥ 3, ratio ≥ 1/2) | 1 | **136** — הודו … כי לעולמ חסדו frame, lcs 4, ratio 4/6 |
| NONE | 147 | — |

By book: STRONG in Book I; EXACT and NEAR in Book V; Books II–IV none.
Just below the NEAR threshold, printed not promoted: **103 and 104**
(lcs 4, ratio 4/9 — ברכי נפשי את יהוה returns inside the closing verse).
Next tier lcs 2 includes 70, 84, 20, 21, 122, 145, 146, 150, 135, 113.

Frame panels (separate from strata): first token = last token in exactly
**1 psalm (27: יהוה … יהוה)**. First two tokens = last two tokens
(הללו יה frame) in **8: 106, 113, 135, 146, 147, 148, 149, 150**.
First token occurs in last verse in 25 psalms; last token in first verse
in 18.

## First-word census (body)

84 distinct first tokens. Top: **יהוה 18, אלהימ 11, הללו 11**, אשרי 5,
אל 4, למה 3, אליכ 3, חנני 3, הודו 3.
By book, leading opener: I יהוה 9 (אשרי 3); II **אלהימ 8** (חנני 3) — the
Elohistic opening signature; III אלהימ 3; IV יהוה 4 (שירו 2, ברכי 2);
V **הללו 10** (יהוה 4, הודו 2, אשרי 2). Distinct per book: 29, 22, 15, 12, 29.

## Last-word census (body)

101 distinct last tokens — closings vary far more than openings.
Top: **יה 13**, יהוה 5, בו 4, סלה 4, ישראל 4, עולמ 4, הארצ 3, בכ 3.
By book: I בו 3, סלה 3; II ואלהי 2, אלהימ 2; III בכ 2;
IV יה 3, אלהינו 2; V **יה 10**, עולמ 3. Distinct per book: 35, 29, 16, 14, 29.

## Reading (labeled)

The book opens by address and closes by variation: 84 opening types against
101 closing types, openings concentrated (top three = 40/150), closings
dispersed except the הללו יה frame gathering at the end. Full-verse
inclusio is the exception, not the stitching — three psalms, two of them
the Hallel/Great-Hallel thanksgiving frame. What recurs is the frame pair
הללו יה (8) and the name at the threshold. Prover limit: Lean proves
relations over the extracted table/frequency lists; extraction and LCS are
script-computed from the frozen source.
