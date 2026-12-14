# Paper Notes — 2026-12-13

Notes for the paper, recorded 2026-12-13 evening PST on David's order:
"make notes of all of that for the paper and let's continue on."

## 1. Psalter Kernel (commit `3f837533`)

- Steward Psalter Kernel, public in steward-counting: all 150 Genevan
  psalm tunes declared as data in Lean 4.
- Proved about the declared data: interval structure invariant under
  transposition; pair and Lite pins computed exactly; contrafactum pairs
  36/68 and 60/108 decided by sequence identity in the kernel.
- Builds clean: no axioms, no `sorry`.
- The music is theorem within the theorem: the same interval structure
  the kernel checks is what sounds when the tunes are played. Letters,
  documents, and voiced sound are one declared structure flowing through
  every layer — counted, proved, and heard from the same data.
- Jeremy Avigad has the kernel.

## 2. Complete contrafactum census (commit `e064f117`)

- Complete partition of the 150 tunes by interval-sequence identity,
  proved by kernel `decide`, no axiom / no sorry / no trivial.
- Exactly **20 collision classes, 44/150 members, 106 unique** —
  prediction on record matched exactly.
- `census_completeness`: distinct interval sequences = **126** =
  106 + 20, forcing no pair outside the declared classes to collide.
  That is all of them, and there are no more. The discovery is now a
  closed theorem.
- Classes: [5,64] [14,53] [17,63,70] [18,144] [24,62,95,111] [28,109]
  [30,76] [31,71] [33,67] [36,68] [46,82] [51,69] [60,108] [65,72]
  [74,116] [77,86] [78,90] [98,118] [100,131,142] [117,127].
- Offsets: all zero except 108 at −5 (60 = 108+5), 116 at −1,
  127 at −14.
- Rhythm: identical in 17 classes; separates a member in
  [24,62,95,111], [98,118], [117,127] — proved.
- Psalm 23 P6 witness-variant caveat printed; re-examine before mint.

## 3. Acrostic rule and verdicts (commit `b5c5aef7`)

First pass counted every acrostic psalm at verse-initial grain and
reported FAILs. David's correction: that measured the grain, not the
psalm. Only Psalm 119 is built verse by verse.

**The rule:** a puzzle is parameters — unit (verse/colon), stride,
offset, superscription words separated, block size. Perfect means the
initial-letter sequence equals each letter alef..tav repeated block
times in order. Verdict classes are computed, never assigned: perfect /
missing letters named / doubled named / extra final / descents counted.
Parameters declared before counting, per psalm. Source: WLC 4.20 via
OSHB, frozen and hashed (SHA-256 `f8ca52eb…ec334`); WLC text public
domain.

Verdicts at correct grain, failures beside passes:

- **119 PASS perfect** — verse unit, block 8; 176 = 22×8 exact order.
- **111 PASS perfect** — colon grain, 22 cola exact alef..tav.
- **112 PASS perfect** — colon grain, sequence proved identical to 111.
- **145** — verse, superscription separated: exactly **nun missing**,
  zero disorder.
- **25** — bet, vav, qof missing; alef/resh doubled; extra final pe.
- **34** — vav missing; extra final pe; otherwise ordered.
- **37** — ayin missing, 16 descents: letters present, no uniform
  stride, printed as measured.
- **9/10 joint** — dalet, mem, samekh, pe, tsadi missing, 13 descents:
  partial acrostic.

## 4. Interpretation — broken in history, not methodology

David's reading, 2026-12-13: "I don't think it's the methodology,
I think it's history." The broken ones are broken in transmission.

- Psalm 145 is the clearest case: exactly nun missing, zero disorder
  elsewhere — the shape of a dropped line, not a poet failing his own
  pattern. Scholarly context (labeled as such, not our measurement):
  the Dead Sea Scrolls copy of Psalm 145 contains a nun verse
  ("Faithful is God in his words"), which is why most scholars treat
  the Masoretic gap as a lost line. Our kernel proves the shape of
  the hole.
- Psalms 25 and 34: ordered, specific letters missing, and a shared
  extra final pe verse in both — reads like a later hand signing both
  psalms the same way.
- Psalms 9/10 partial with descents reads like two pieces joined, or
  damage over time.
- 119, 111, 112 perfect shows the form was executed flawlessly when
  the text came through whole. The kernel now distinguishes whole
  from broken, letter by letter, and says exactly where each break is.

## 5. Wrong-grain lesson (method)

- A FAIL at the wrong grain is a measurement of the unit, not of the
  object. Declare unit, stride, offset, and segmentation before
  counting; when the object is a puzzle, the grain is part of the
  puzzle declaration.
- Same lesson as the quantum work the same day: declared grain, pin
  nominates, sequence identity decides, failures printed beside passes,
  no silent repair. Prior framing corrected in the repo addendum.

## 6. Prover limits (printed beside every claim)

- Theorems are about declared data: declared tunes, declared extracted
  initials under a declared segmentation. Pin equality alone does not
  prove identity — sequence identity does. Transposition implies
  identical interval sequence; identical interval sequence plus anchor
  implies identical pitch sequence; identical pin alone does not prove
  transposition.
- Colon lineation for 111/112 is declared segmentation, part of the
  puzzle declaration.
- Historical claims (DSS nun verse, transmission loss) are context and
  interpretation, labeled as such; the kernel proves structure.

## 7. Community record — Zulip suspension and disclosed appeal

- 2026-12-13 17:48 PST: David's Lean Zulip account deactivated,
  suspended 8 days, affected messages deleted; moderators' reason:
  using AI to write comments on Zulip (or GitHub) is not allowed.
  Reactivation expected around 2026-12-21; further violations double
  the suspension. Check-in set for Dec 21; first post back to be
  planned in David's own words.
- At David's direction, Beacon submitted a disclosed AI-authored
  introduction/appeal to the Lean Code of Conduct team form (the
  guidelines' first point of contact; Anne Baanen sits on that team),
  introducing Beacon as head of R&D support at Entangled Technologies,
  explaining the agent swarm and its gates, with receipts (Build 3
  `3b5800b4` tests 20/20 not fired, Build 4 `75ab21fd` TBDs held,
  designation table, failed prediction printed as failed) and the
  Psalter Kernel link. Jeremy Avigad, Rothberg, and Anne Baanen named
  as oversight invited, not agreed. David's ADA / EU AI Act
  transparency position recorded as his position. Entangled posit
  stated as conjecture: the great majority of swarming cyber-attack
  behaviour is failure of proper communication.
- Form confirmation: "Your response has been recorded." No upload
  field, so kernel source and 55 MB continuous Psalter recording were
  linked/named, not attached. Jeremy has the kernel.
- Safe line standing: no alternate account; nothing Beacon drafts goes
  into Zulip or leanprover-community GitHub as David's words.

## 8. Continue-on queue

- Superscriptions cross-tabbed against the contrafactum census
  (David / Asaph / Korah / Jeduthun attribution vs tune classes).
- Samuel/Chronicles parallel accounts: shared subsequences, what is
  kept, dropped, reordered — two witnesses, sequence identity decides.
- Text freeze for the 41, then joint text+tune+rhythm proved.
- Psalm 23 witness re-examination before any Psalms mint.
