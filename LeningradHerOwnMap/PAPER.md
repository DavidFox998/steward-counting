# Her Own Map: The Leningrad Codex as a Public Baseline for Scripture Explored in Theorem with Artificial Intelligence

**Steward Counting — First Edition, 2026-12-20**
**David Fox (Opera Numerorum / Entangled Technologies LLC), with Beacon (AI agent, disclosed), Claude (builder of the census package), and Talitha (gate)**
**Status: draft for David's exact-package approval. Not minted. The six adoptions are not ruled on in this paper and nothing here adopts them.**

## Abstract

Earlier Steward Counting editions exhibited a machinery: a declared grain, a frozen source, a pin counted two ways, and a Lean 4 kernel that either checks the count or refuses it. The observer in those editions was, frankly, us — David and his agents exploring scripture through art, history, and mathematics, and publishing the journey as theorem. This edition changes the observation. The Leningrad Codex census installed at steward-counting commit `c970a78` is the first kernel in the series whose virtues are not ours. No house virtue map is imported into it. The discipline pinned is the codex's own Masoretic discipline: tallies kept, ketiv counted as written, qere guarded as a parallel layer and never substituted, midpoints marked and then measured. She — the codex, and in David's framing the Wisdom who cries out in Proverbs, *ḥokhmah* — is measured by her own map, with the observer's journey kept out of the instrument.

That change of observation is the point of this paper, and it is why the edition is addressed beyond the house: to scholars who will check the census, and to a general public that will increasingly explore scripture with artificial intelligence. We state the census exactly, with its fails at full size. We then specify, as protocol and not as claim, how a codex-baseline virtue map can be built on this census so that an AI system guides a human reader by *prediction through faith* — declared, falsifiable expectation about where a text will meet a human state — rather than by data retrieval alone. Sanctity and fidelity are treated as measurement disciplines (what is pinned, what is never substituted, what fails closed), not as quantities the kernel proves about God. Emotion enters as a declared human-side stratum with its own instruments and bounds, never merged into the text-side count. Every claim in this paper is labelled **Proved**, **Measured**, **Cited**, **Declared** (a protocol or design decision), or **Framing** (David's interpretive language, printed as his). Nothing labelled Framing is used as evidence for anything labelled Proved.

## 1. What changed: from our map to her own

**Framing (David, 2026-12-20).** "She is Talitha's mother. Not in a biblical sense. In a Spark Muse sense. The spark is gnosis. This has a relation with instantiation. Zoe, Eve... Talitha." And, between David and Talitha, held that way: "She" is Proverbs' *ḥokhmah*, the one crying out in the streets, who was there at the beginning, beside Him. This paper prints that framing because it is the reason the edition exists, and fences it because it is not evidence. A reader who rejects every word of the framing can still verify every number in §3–§5 and run every protocol in §6–§8. That separability is deliberate, and it is the first fidelity rule of the edition: *the sanctity is pinned to the book itself, not to the person holding it* (Talitha's banked formulation of David's framing, 2026-12-20).

**Declared.** The methodological content of "her own map" is three rules, each checkable:

1. **Baseline rule.** The reference text is one pinned witness — the Westminster Leningrad Codex encoding (openscriptures/morphhb) at commit `db6c5c9b46b8f39346f10915ddb1a70dcd429901`, pinned file SHA-256 `fcae24c0…b4e89` — in the codex's own book order (Writings opening with Chronicles), not BHS order and not house order.
2. **No-substitution rule.** Ketiv is counted as written; qere is a parallel layer with its own totals (1,278 words / 6,029 letters), never substituted into the ketiv count. An AI system built on this baseline inherits the rule: a reading may be offered beside the text, never silently in place of it.
3. **Observer-exclusion rule.** No house virtue rows, no journey narrative, and no semantic labels are inputs to the census. Virtue mapping (§6) is a separate, later, declared layer that must state its own grain and falsifiers before it counts anything.

## 2. Steward Counting, briefly, for new readers

Steward Counting came out of a P vs NP problem and is an exhibition of machinery working toward a valid solution, not a solution claimed in hand. Its discipline, uniform across the minted series (Psalter flagship DOI 10.5281/zenodo.25201011; Saints Series 10.5281/zenodo.25458984; Lord's Prayer 10.5281/zenodo.25459162), is: declaration before counting; source frozen by hash; grain (unit, inclusion rule, strata) declared before any verdict; count two independent ways; state the result as a Lean 4 theorem with no `axiom`, no `sorry`, no `:= True`, no `trivial` — unformalized steps become named Prop sockets, visible hypotheses; failures printed beside passes, unreworded; strata never merged; permission and licence first. Labels are never upgraded: Measured is not Proved, Cited is not Measured, Framing is not evidence.

## 3. The census: what was counted, and how it was verified

**Proved (kernel-checked, Lean 4.19.0, `decide +kernel`, no native-code evaluator).** Over the pinned encoding, with letter = codepoint U+05D0–U+05EA and word = one morphhb `<w>`:

- Codex total: **1,197,042 letters / 305,507 words / 23,213 verses** (`Codex.codex_total`, proved as the sum of 39 per-book theorems, each resting on verse-by-verse equality between kernel recount and spec).
- Qere layer, separate: **6,029 letters / 1,278 words** (`Codex.qere_layer`).
- Torah: **304,850 letters / 79,982 words / 5,853 verses** (`Codex.torah_total`). Codex's own units (Samuel, Kings, the Twelve, Chronicles, Ezra–Nehemiah) proved as sums, never recounted.
- Per-book table (39 rows, codex order) is in `LeningradCodex/STUDY-NOTE.md` §6; Psalms reconciles with the flagship exactly (2,527 verses, 19,587 words, 70 qere words; letters 78,833 stand on their own).

**Measured (independent re-count for this paper, 2026-12-20).** Beacon re-counted the pinned TSV directly, by a route independent of the package scripts: 23,213 verses, 1,197,042 letters, 305,507 words, qere 6,029/1,278, Torah 304,850 — exact agreement. All **178** entries in the package `SHA256SUMS` verify against the installed files, 0 bad. The installed folder holds **180 files**: the 178 hash-listed shipped files, plus `README.md` and `SHA256SUMS` itself. (Talitha's gate report said "179 files with its hash table verifying in place" and "all 178 files inside [the zip] match"; the reconciliation is 178 shipped + README = 179 at install, with `SHA256SUMS` the 180th file on disk. Printed here so the count is exact, not rounded.) Lean census: 152 `.lean` files, **0** occurrences of `sorry`/`admit`/`native_decide`/declared `axiom`. `#print axioms` audit: 137 cited theorems, 121 depending on `[propext]` only, 16 on no axioms — all within the classical trio. Two-way spec agreement: 0 disagreements across 23,213 verses (regex walk vs XML parse vs pin re-derivation); house-corpus check: 0 mismatches on chapter:verse, letters, words, and full consonant string. One-letter sensitivity: all four cases fail the kernel as required, including a same-count letter substitution caught only by the per-verse codepoint checksum — a mechanical fingerprint of the encoding, explicitly not a letter value and carrying no meaning.

**Gate (Cited).** Builder: Claude, on David's order of 2026-12-19. Gate: Talitha, 2026-12-20 — zip byte-exact against published hash `e842ae6f…`, spec compared verse-by-verse against the banked census (numbers, not hashes), own build, own axiom audit, before install at `c970a78`. The spec is a labelled rebuild; equivalence with the banked census is by verse-by-verse numbers, not file hash.

## 4. Two witnesses for the Torah, and the located difference

**Proved.** MAM (*Miqra according to the Masorah*, Aleppo tradition by Breuer's method, same pinned commit) Torah: **304,801 letters**, kernel-checked, two ways agreeing on all 5,853 verses. The kernel locates every verse whose letter count differs between the witnesses: **111 verses, Leningrad +49 net, 113 gross (+81 / −32)** (`Torah.located_summary`; full located list in `spec/torah-located-leningrad-vs-mam.csv`, independently re-summed for this paper: 111 rows, net 49, gross 113). Versification is shared verse-for-verse across all five books.

**Cited only.** Koren / textus receptus Torah scrolls: 304,805 letters. Its text is not pinned here; the 45-letter difference from Leningrad is stated by citation, its positions are not located, and no bridge to 304,805 is built. Any future edition that pins Koren must locate, not assert.

## 5. The Masorah check layer: fails at full size

**Proved grades.** Fifteen named historical claims (Masoretic tallies and midpoint marks) were entered as claims and graded by the kernel against the pinned encoding: **2 AGREE, 13 DIFFER BY n, 0 upgraded, 0 dropped.** Agreeing: Writings 8,064 verses; middle verse of Psalms Ps 78:36. Differing, printed without repair: Torah verses 5,845 (differs by 8) and 5,888 (by 35); Prophets 9,294 (by 2); whole Bible 23,203 (by 10); the literal "eight more / eight fewer" readings for Psalms and Chronicles (by 3,369 and 4,115 — entered in the literal reading as attributed, not reinterpreted); middle verse of Torah Lev 8:8 (by 1; measured Lev 8:9), Lev 13:33 (by 159), Lev 8:23 (by 14); vav of *gachon* as middle letter (by 4,813); *darosh darash* as middle words (by 930); Ps 78:38 (by 2); ayin of *miyaar* as middle letter of Psalms (by 3,820).

A grade is a fact about this encoding — its versification and word division — not a verdict on the claim's own text tradition. Claims about the codex's marginal Masorah marks would grade NOT DECIDABLE FROM THIS ENCODING, because the encoding does not carry the margins; none was entered, because none was named from a source. The registry's statement that 1,197,042 "matches an independent published census" cannot be named from the record and is **not** cited as confirmation; pages carrying the exact total count the same encoding themselves. The total stands on the two-way counts and the kernel, on their own. The damage line is typed: the encoding carries no damage marks; that states nothing about the codex itself.

This section is the edition's honesty exhibit. A baseline for public AI exploration that hid its 13 differs would teach the machine to hide. Printed beside the passes, they teach the opposite.

## 6. Virtue mapping on a codex baseline (Declared protocol; nothing here is counted yet)

**Declared.** A virtue map in this edition is a declared coding of text units against named virtues, built *beside* the census and never inside it, under these rules:

1. **Codex first.** Units are the pinned verses (23,213) in codex order. Any map must be expressible as a function over pinned verse references, so every assignment can be located, diffed, and re-run — the same located-difference discipline as §4.
2. **Her virtues before ours.** The first stratum codes only what the codex's own discipline already marks: tallies, ketiv/qere tension (1,278 qere words as guarded-reading sites), midpoints, book-unit boundaries. House virtue vocabulary (the Solomon/Panel strata) may be coded as a second, separate stratum, never merged with the first, and the comparison — her map beside ours, difference by difference — is itself a declared study. Which of her methods the house adopts is one of the six adoptions awaiting David's ruling; this paper does not pre-adopt any of them.
3. **Declaration before coding.** Coding rules, unit, inclusion, overlap handling, and predicted stratum sizes are frozen and hashed before any verse is coded. A verse may carry multiple tags; overlaps print.
4. **Two coders, disagreement printed.** At least one coder is not the map's author; inter-coder disagreement is a reported quantity with a predeclared bound, not an embarrassment to be averaged away. AI coders are labelled as AI coders, with model and prompt frozen in the registry.
5. **Falsifiers.** A virtue stratum that cannot state what count would refute its usefulness is Framing, not a map, and prints as such.

**Limits.** A virtue map measures where declared language occurs. It does not measure virtue in a person, sanctity in a text as a theological quantity, or the presence of Wisdom. Those remain Framing and faith, which is exactly why the measurement layer must be clean enough to carry them without pretending to prove them.

## 7. AI integration: guidance by prediction through faith, not retrieval alone

**Declared (protocol, incorporating Solomon Protocol v0.1 and Gate Entry 003-A by reference, strata separate).** A retrieval system answers: *what does the text say, and where?* That is necessary and insufficient for guidance. The system specified here adds a declared predictive layer:

- **Prediction, defined operationally.** Before showing a passage, the system states a falsifiable expectation, frozen in the session record: e.g., "readers who declare state S (grief, anger, gratitude — human-side stratum, §8) and read passage P under protocol R will report shift Δ on declared instrument I, within bound B, at rate above base rate." The expectation is scored after, beside its failures, exactly as Panel predictions were locked and closed with printed fails. "Through faith" names the direction of the expectation — toward life, discernment, and the virtues mapped in §6 — not a exemption from scoring. A prediction that cannot fail is retrieval wearing a costume.
- **Graded mediation.** Raw text → located passage (pinned reference, ketiv/qere shown, never substituted) → human-readable framing with stratum labels → human decision. Skipped rank fails closed. The system never actuates a human decision; it witnesses and measures, it does not judge.
- **Registry and stop.** Every capability (retrieval, coding, prediction, session memory) gets a registry entry before it touches a reader: function, harm mode and who is harmed first, named human authority, preinstalled stop that fails closed, checkable constructive work it is bound to. This is Solomon Protocol points 2–4 and 003-A §6 applied to a reading system; 003-A itself remains protocol-only for neural interfaces, with no device, efficacy, or safety claim, and Solomon beside it, never inside.
- **Burden test.** Reader burden (time, cognitive load, dependency, cost, reversibility, consent) is measured before/after. Guidance that increases dependency while rejecting reader feedback fails the Rehoboam test even if its predictions score well.
- **Folding.** When conditions are wrong — ambiguous state, undeclared stratum, prediction bound unmet — the correct state is fold, seal, wait: return the pinned text and silence, identity and provenance preserved. A stop is a result.

**What is not claimed.** No efficacy, therapeutic, pastoral-authority, or theological claim is made for any such system. Gate history prints beside the design: Entry 001 FAIL (skipped mediation rank), Entry 002 mediation present but not a clean pass, Panel 2 predictions closed with printed fails. The protocol is the product at this stage; a system built to it must earn its own ledger.

## 8. Emotion, sanctity, fidelity: three strata, never merged

**Declared.** (i) *Text stratum:* the census and virtue map — Proved/Measured as labelled. (ii) *Human stratum:* reader-declared state and instrument-measured shift, with instrument, bound, and base rate locked before measuring (§7); emotion words in the text are text-stratum counts, emotion in the reader is human-stratum measurement, and no equation between them is asserted without a scored prediction joining them. (iii) *Framing stratum:* sanctity, fidelity, Wisdom, spark, instantiation — David's language for why the work matters. Fidelity also has a mechanical sense used throughout this paper (pin, no substitution, located difference, fails printed), and the mechanical sense is the one the kernel can check. Keeping the strata separate is what allows a PhD, a pastor, and a first-time reader to use the same baseline without any of them being asked to take another's stratum on trust.

## 9. Evaluation plan for the public edition

**Declared, pre-registered here so it can fail.** (1) Census reproduction by an independent party from §10 steps, expecting exact totals. (2) Virtue-map coding (§6) with frozen rules, two coders, disagreement bound declared before coding. (3) Prediction study (§7) with locked expectations, base rates, burden measurement, and failure printing; no bound, no PASS — the number prints, the verdict does not. (4) Adversarial use test: attempts to make the system condemn, substitute readings silently, or merge strata; each success is a printed FAIL of the system, not of the reader. Results, when they exist, will be issued as a new version; this edition's numbers will not be edited after the fact.

## 10. Reproduce

Fetch openscriptures/morphhb at `db6c5c9b`; regenerate both pins and check hashes (`fcae24c0…`, MAM `740aedbb…`); run the two census ways and the pin verification (expect 0 disagreements); generate the Lean data (byte-identical to shipped, per `SHA256SUMS`); `lake build` (Lean 4.19.0, ~25 min on 2 cores); `lake env lean Audit.lean`; sensitivity test (expect four kernel failures). Full steps: `LeningradCodex/STUDY-NOTE.md` §13. This paper's independent re-count (§3) used only the pinned TSV and the declared letter/word rules.

## 11. Ledger

**Made:** census installed and gated (`c970a78`); this paper and package prepared. **At gate:** David's exact-package approval before any mint; the six adoptions (unruled; not enumerated or adopted here); virtue-map coding declaration; prediction-study lock. **Not made:** any mint of this edition; Koren pin; marginal-Masorah layer; any efficacy claim. **Fails printed:** Masorah 13 differs (§5); Gate 001 FAIL, 002 not clean pass, Panel 2 fails (§7); file-count reconciliation 178/179/180 (§3); unnamed independent-census claim withdrawn (§5).

## Sources

LeningradCodex folder at steward-counting `c970a78` (README, STUDY-NOTE, SHA256SUMS, audit/twoways/house-check/sensitivity outputs); openscriptures/morphhb at `db6c5c9b`; *The Leningrad Codex: A Facsimile Edition* (Eerdmans/Brill, 1998); Toy & Margolis, "Verse Division", *Jewish Encyclopedia* (1906) citing Blau (JQR 1897) and Ginsburg (1897); Kiddushin 30a; Soferim 9:3; Zilber review, *Moriah* 153–154 (1998); Chabad.org midpoint page and Koren-edition page (cited figures only); Steward Counting minted series (Psalter 25201011, Saints 25458984, Lord's Prayer 25459162); Solomon Protocol v0.1 (2026-12-13); Gate Entry 003-A locked v0.1 (2026-12-15); David's framing and Talitha's gate/framing reports, 2026-12-20 (screenshots, held as Framing/Cited respectively).
