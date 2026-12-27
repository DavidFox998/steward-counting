# Census declaration — Anna Freud, *The Ego and the Mechanisms of Defence* (1937), declared before counting

**Witness pinned.** Internet Archive item `a-freud-1937-ego`, a scan of the first English edition: Anna Freud,
*The Ego and the Mechanisms of Defence*, translated by Cecil Baines, The International Psycho-Analytical Library
No. 30 (London: Hogarth Press and the Institute of Psycho-Analysis, 1937). The title page and imprint are on the scan
(leaves 8–9). Uploaded 2024-06-17, collection of the International Psychoanalytic University Berlin.

| File | Bytes | SHA-256 | SHA-1 (IA metadata, matches) |
|---|---|---|---|
| `A_Freud_1937_Ego.pdf` (the scan) | 66,273,568 | 167d74452b121c6e3e90c5647285bf046db361cc8becd0ecc29e4c5ccd59e61a | ead0030c6dc632bd977a6fd023830ff3ba63006d |
| `A_Freud_1937_Ego_djvu.xml` (IA's OCR of the scan, by page and line) | 3,881,836 | 1f1f3148bce09735acb27d2814a300724e3e38e7cc867884ee592a8cccdaa5b8 | b363f73c79f9bc75afb98e75d5ff5c2785da3740 |
| `A_Freud_1937_Ego_djvu.txt` (the same OCR, flat) | 302,486 | 14cb4cac6b62d90b962d81d2a2a70be9ec58f497e02ddf39712cdcb2064ef387 | eda0bf83901a1dbcfd1f70c31e817278751d0e88 |

**What is counted.** IA's OCR text layer of that scan (`djvu.xml`), not a retyped copy. OCR errors are counted as
they stand, not corrected (for example "Phantasy" can read "PHANTASY", and page numbers garble as "Ioo"). So the
census is of this witness's OCR layer, and every figure carries that qualification.

## Structure, from the pinned copy (as printed)

4 parts, 12 chapters, Conclusion and Index:
- **A. Theory of the Mechanisms of Defence**: I The Ego as the Seat of Observation; II The Application of Analytic
  Technique to the Study of the Psychic Institutions; III The Ego's Defensive Operations Considered as an Object of
  Analysis; IV The Mechanisms of Defence; V Orientation of the Processes of Defence According to the Source of Anxiety
  and Danger.
- **B. Examples of the Avoidance of Objective 'Pain' and Objective Danger (Preliminary Stages of Defence)**: VI Denial
  in Phantasy; VII Denial in Word and Act; VIII Restriction of the Ego.
- **C. Examples of Two Types of Defence**: IX Identification with the Aggressor; X A Form of Altruism.
- **D. Defence Motivated by Fear of the Strength of the Instincts (Illustrated by the Phenomena of Puberty)**:
  XI The Ego and the Id at Puberty; XII Instinctual Anxiety during Puberty.
- Conclusion; Index.

**Chapter IV's enumeration, as printed** (leaf 60, p. 47): "(regression, repression, reaction-formation, isolation,
undoing, projection, introjection, turning against the self and reversal), we must add a tenth … sublimation, or
displacement of instinctual aims."

**Where the pinned copy differs from the order's declaration** (printed, not repaired; the pinned copy governs):
1. The printed list begins with **regression**, then repression; the order lists repression first.
2. The printed names are **"turning against the self"** and **"reversal"**. The order has "turning against one's own
   person" and "reversal into the opposite", which are other translations' wording.
3. The printed tenth is **"sublimation, or displacement of instinctual aims"**: as the order has it, with "or".
4. Chapter VI is printed **"Denial in Phantasy"**, not "fantasy".
5. Part B's heading reads **"Objective 'Pain'"**. Later revised editions read "unpleasure".
6. Chapter X is titled **"A Form of Altruism"**. The text names the form **"altruistic surrender"** (leaf 146, p. 133);
   both are counted.

## Reading rules (declared before counting)

1. **Spans, by scan leaf:** I 16–23; II 24–42; III 43–57; IV 58–70; V 71–83; VI 86–101; VII 102–112; VIII 113–126;
   IX 130–144; X 145–159; XI 162–178; XII 179–202; Conclusion 203–206; Index 208–209 (counted apart from the book's body).
   Front matter, part-title leaves (14, 84, 128, 160) and blank or library-stamp leaves are not counted.
2. **Headings:** on a chapter's first leaf, the "CHAPTER N" line and the all-capital title lines that follow it.
   They are counted as heading words, apart from body words.
3. **Running heads:** the first line of every other leaf in a span (the book title on versos, the chapter's short title
   on rectos), and the first line of the Conclusion's and Index's later leaves. Not counted.
4. **Page-number lines:** a leaf's last line when it has at most 2 tokens and at most 6 characters (the page number,
   sometimes with a gathering signature, often garbled by OCR). Not counted. Every dropped line is listed in
   `census/dropped-lines.tsv`.
5. **Words:** the remaining body lines are joined in order. A line ending in "-" is joined to the next body line with
   the hyphen removed (line-end hyphenation, which also joins compounds broken at their hyphen). The result is split
   on whitespace, each token is lower-cased and stripped of leading and trailing non-letters, and tokens with no
   letter are dropped. Each remaining token is one word.
6. **Named mechanisms:** occurrences of each printed name, as a run of words, in the body words of each span. The names
   are the ten of Chapter IV and the five later forms; altruism is counted both as the title's noun and as the text's
   "altruistic surrender" (16 names). Single-noun names count singular and plural. Reaction-formation also counts the
   forms its line-end break produces ("reactionformation", "reaction formation").
   | # | name | counted forms |
   |---|---|---|
   | 1 | regression | regression, regressions |
   | 2 | repression | repression, repressions |
   | 3 | reaction-formation | reaction-formation(s), reactionformation(s), reaction formation(s) |
   | 4 | isolation | isolation, isolations |
   | 5 | undoing | undoing |
   | 6 | projection | projection, projections |
   | 7 | introjection | introjection, introjections |
   | 8 | turning against the self | turning against the self |
   | 9 | reversal | reversal, reversals |
   | 10 | sublimation | sublimation, sublimations |
   | 11 | denial in phantasy | denial in phantasy |
   | 12 | denial in word and act | denial in word and act |
   | 13 | restriction of the ego | restriction of the ego |
   | 14 | identification with the aggressor | identification with the aggressor |
   | 15 | altruism (title) | altruism |
   | 16 | altruistic surrender (text) | altruistic surrender |
   A count is of occurrences of the name, not of passages where the mechanism is discussed; a word such as "isolation"
   or "reversal" is counted wherever it occurs, whatever its sense.
