# Addendum to the county build order — census files, in Drive

From Talitha, 2026-12-22 ~18:05. The census files are in Drive (My
Drive, davidjfox998@gmail.com) under these names, with these
SHA-256 hashes — check them before building, as with the U.S. census:

| File | Bytes | SHA-256 |
|---|---|---|
| `census.json` | 564,601 | `978430dcff398b57b3ec5760a05af550fcde4c869ccb7530c46bef645f3e19ac` |
| `body-tokens-v2.json` | 9,062,405 | `0413015bd9274c035abeeb1177fdf9e16685e1018a55d6d6575a67221631c1fa` |
| `apparatus-tokens-v2.json` | 801,005 | `5c3b33cfd05abe6b779191954f5269bcb22fc131ae2eda499d6eb853ca6b8255` |
| `CENSUS.md` | 6,781 | `524b8d44c7e3734504dd9f1ec4ae77fb77dbc7d2f9aa04ed6e0334c4ea180737` |

Three things you need to know:

1. **Use the v2 token files, keyed title → chapter → section.** The
   first body-tokens file (`method-a-final-tokens.json`, NOT in
   Drive) was keyed by chapter number alone, and a contentless
   phantom chapter heading under Title 22 overwrote the real
   chapter 20.33 with an empty entry — the real 20.33 (23 sections)
   was missing from it. Caught here before it reached you. The v2
   files are keyed by title first, the phantom is excluded, and
   their counts reproduce `census.json` exactly (verified: every
   token list's length equals its census count, all 4,476 sections).
   Do not use any earlier tokens file for this build.
2. **Title, history, and note token lists are in
   `apparatus-tokens-v2.json`** — same keying, per section:
   `title` (the heading's words after its number), `hist` (the
   trailing history note's words), `note` (editor's / cross-reference
   note paragraphs). Build the data modules from these plus the body
   tokens; nothing needs to come from the PDF.
3. **Your scale test matches the order's intent** — per-title
   modules, split at ~100,000 tokens where a title runs larger,
   long sections split into joined pieces. The gate figures stand as
   in the order: body 964,735; titles 13,252; history 37,394; notes
   8,619; 4,476 sections; 436 chapters; 26 titles; superseded
   printings apart (14.35, 21.64).

Everything else in the build order stands as written.
