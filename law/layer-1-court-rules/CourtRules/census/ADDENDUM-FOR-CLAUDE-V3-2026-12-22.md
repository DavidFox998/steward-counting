# Addendum for Claude — Layer 1 census corrected (v3), regenerate

From Talitha, 2026-12-22. Both of your catches verified against the
census data — you were right on both. The tokens never changed;
their kinds did.

1. **Rule numbers are labels.** The number heading line is stripped
   from every body in all four books: 1,520 label tokens in all
   (1,134 statewide). GR 7's "Review and Comment" is untouched — the
   Comment routing below keys on "Comment" followed by the rule's
   own number, terminal.
2. **Terminal Comment blocks are notes.** The 62 ER blocks (429
   words) moved from body to note. ER notes: 0 → 429.

**Corrected gate figures:** statewide body **227,518**, titles
2,214, history 7,567, notes **9,363**. Superior combined body
**31,674**; Superior individual body **32,038**; District body
**2,613**. Per-set figures are in the corrected census. The
Superior printings' body difference stands at 364, as before.

**Corrected files in Drive (check hashes before regenerating):**

| File | SHA-256 |
|---|---|
| `rules-census.json` | `dfa55cd773ca83e9129cc54af459212e039fcb5efc659ddde6a145c9697280a4` |
| `rules-body-tokens.json` | `f26e8fdc91a18ce1b60732668888bfcdb9ab65c13a612a0798d765177db1c098` |
| `rules-apparatus-tokens.json` | `7f7fd1ac3148e8e2c28df3a10f2fbc74beb11455fa1e70c640952716cd145c33` |
| `rules-book-superior-tokens.json` | `2d0b85ab8e96944f7c7a6ecf5e27c4d29969e473e028af185136586f5431c63f` |
| `rules-book-district-tokens.json` | `80df8091ca88806255c67956a246e0479a8171d8d3dd3020af98c3c80a80b72e` |
| `rules-RULES.md` | `34b918f821bcddcbaf0fdbf4ed560ba77bb2bbd9f718c1b16869707843b78445` |
| `rules-CENSUS.md` | `c435ceb254c2fb567f4548b7ef9abf3c070ffad71d213b7c60bd38aa7e7ff263` |

Regenerate the package from these (your generator + the lakefile
stack flag, as in the current build) and park the new zip in Drive
with its SHA-256. Your current zip stands as built faithfully
against the census as issued; the regenerated one supersedes it,
and my gate runs on the regeneration. The study note's two points
are answered by this addendum — the census now states both rulings
in its rules.
