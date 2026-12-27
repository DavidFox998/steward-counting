# The Behavioral Health Steward — Companion Guide

Entangled Technologies · First edition, December 27, 2026
A standalone guide, as each steward has its own.
Status: Brick 1 built and gated PASS, December 27, 2026 — 445 theorems
(271 in the Freud census, every one axiom-free; 174 in the model and
machinery, 33 axiom-free and 141 on the classical trio alone), zero
sorry, zero native_decide. The five stop notes are printed in this
guide. Tag, release, and mint follow on the author's word.

## What a steward is

Steward Counting is a verification discipline: pin an artifact
exactly, census its structure in Lean 4 until the count is itself a
theorem, and keep custody of the whole — what was counted, what was
refused, where it is written, and whether a stranger can recount the
same ledger without trusting us. Every steward in the family has its
own companion guide: one for the cuneiform, one for the law of
Washington, one for FHIR — and this one, for behavioral health.

This steward differs from the others in one decisive way. The
scripture and law stewards prove facts about a corpus; the theorems
are the product. Here the proving environment is a **runtime
environment**: kernel-checked structures that run live in service of a
person. We do not prove someone's illness, and we do not diagnose it.
The work is navigation and assistance — helping a person complete,
follow, and report the treatment their own doctors have set — with
their record assembled and in their own custody throughout.

In the direction of European AI law, it is an assistive device: in the
family of the ADA mobility aid, whose measure is that the person
becomes more mobile and more psychologically independent, never more
dependent on the machine. Human oversight is structural (EU AI Act,
Article 14): the person's consent, the doctor's judgment, the
machine's custody.

## The foundation it stands on

The taxonomy is Anna Freud's, on the rigorous spine the field built
over it. *The Ego and the Mechanisms of Defence* (1936; English 1937)
enumerates ten mechanisms in its fourth chapter and five further named
forms in its later chapters. Vaillant ordered the defenses by
adaptiveness; Perry's Defense Mechanism Rating Scales (DMRS) made the
ordering measurable: 30 defenses, 7 levels, 3 categories, and Overall
Defensive Functioning (ODF) — a weighted average on [1, 7], computed
exactly by the runtime, its bounds proved as theorems about the
instrument. Beside it stand the behavioral taxonomies (DBT's four
skills modules, the ACT hexaflex, the CBT forms) and the instrument
shelf (DMRS-SR-30, PHQ-9, GAD-7, PCL-5, AUDIT, C-SSRS), each pinned to
its published source, each scoring rule stated as theorem.

## How it is used for behavioral health

This is the layer that is live from day one, on the steward's own
scope — no doctor's hook-in required, because nothing here is medicine.

- **The daily ledger.** Sessions, habits, sleep, appointments, the
  week as lived — recorded once, dated, never rewritten. Corrections
  are new entries that name the old. What a counselor and a patient
  agreed to try is written down where both can see it, so week thirty
  is not rebuilt from memory.
- **Behavioral support between sessions.** The structures the field
  already uses, carried by the runtime: skills practice from the DBT
  modules, behavioral-activation scheduling, the CBT thought record,
  the CBT-I sleep diary. The steward prompts, tracks, and shows the
  record back — general empathetic guidance, in the open, with every
  piece of advice it gives logged (see Receipts, below).
- **Navigation.** Behavioral health fails people most often at the
  doors: which service, which waitlist, which number, what to bring.
  The steward's work is wayfinding — the right door, the record ready
  when the person arrives.
- **The crisis rule, ahead of every other function.** The platform
  never sits between a person in crisis and help. Crisis resources
  (988 in the United States) surface first, always; risk instruments
  are scored only together with their routing to human professionals.

## How it is used for psychology

The measurement layer — census, not interpretation.

- **Instruments on schedule.** The shelf above, administered at the
  cadence the psychologist sets, scored by kernel-checked code. The
  score is what the instrument says; a scoring failure prints on the
  face rather than smoothing over.
- **Trends a psychologist can read.** Scores over time, ODF over time,
  the distribution of defenses shifting or holding — presented as the
  ledger presents everything: dated, pinned to the instrument version
  that produced it, recountable by a stranger.
- **Receipts for advice.** The system is built on virtue: it can
  recognize what virtues need addressing, and it records the advice it
  gives in regards to virtue and what that advice is trying to promote
  within the behavior of the human. That record is the receipt — for
  the psychologist reviewing what the machine said between sessions,
  for insurance, and for the older reason that anyone who advises a
  human being should be able to show what they advised.

## How doctors use it with patients

The psychiatrist layer — and the heart of the design. The steward
gives the patient AI assistance in **completing, following, and
reporting** the treatment the doctor has set. The doctor sets it. That
order of operations never reverses.

- **Completing.** A treatment plan leaves the appointment as
  intentions; the steward turns it into a carried plan: the protocol
  as the doctor enacted it, the monitoring it calls for, the forms
  and instruments it schedules — assembled in one ledger the patient
  actually holds.
- **Following.** Medication enters the ledger only on the doctor's
  enactment — the hook-in. From there the steward keeps custody:
  doses stated in UCUM units (a dose string that fails UCUM parsing
  cannot form a ledger entry — a theorem about the constructor,
  enforced at runtime), reminders as the protocol sets them, and the
  four-state adherence record: prescribed, taken, refused, changed.
  Refusal is recorded with the same care as compliance; it is data
  for the doctor, not a fault in the patient. Monitoring checklists
  from named, pinned guidelines (metabolic monitoring, level
  cadences, movement scales) run on their cadence and report their
  own completion.
- **Reporting.** What returns to the doctor is a report the patient
  sends: adherence as recorded, instruments as scored, checklists as
  completed, the advice log as given — the fifteen-minute appointment
  carrying months of measured fact instead of months of remembering
  under pressure. In Washington the record travels through MyChart
  (Epic); the steward integrates as Epic provides, by SMART on FHIR,
  authorized by the patient, read on the patient's side. What returns
  to the clinic is the summary the patient hands over. Custody stays
  where the design puts it: with the person.

## Privacy

Answered from two stances. From the legislative stance: custody —
the record is the patient's own, pinned, dated, append-only, held
under HIPAA's rules by construction, disclosed by the patient's own
act. From the theological stance: steward counting retains privacy
the way scripture does — the words within scripture mean whatever
they mean to whoever is reading that scripture; the counting takes
the structure and leaves the meaning with the reader. The steward
counts structure. The meaning of a life stays with the person living
it, and with the professionals they choose to tell.

## The stop notes — what Brick 1 refused, and why it matters

A steward files its refusals with the same care as its counts, and for
a mental health agent's toolset the refusals are working equipment:
each one is a place where the tool must say "not pinned" instead of
improvising — exactly the places a lesser tool would guess, in a field
where a guess lands on a person. Brick 1 stopped five times:

1. **DMRS-SR-30 scoring.** The published source gives the 30 items,
   the response scale, and the 28 defenses scored — but not which item
   scores which defense. Without that key the scoring cannot be
   pinned, so it was not built. The ODF model stands ready to take the
   key the day it is pinned. *Lesson for the toolset: an instrument
   whose scoring key is unpublished is carried as a named gap, never
   reconstructed.*
2. **DBT skill names per module.** The named edition's manual is in
   copyright and no openly reachable copy lists the skills. The four
   modules are built; the skill census waits on a source we are
   entitled to count from. *A taxonomy is counted from its text or
   not at all.*
3. **The CBT forms** — thought record, behavioral-activation
   schedule, CBT-I sleep diary. No openly reachable copy of a named
   source could be fetched and hashed; the forms were not
   reconstructed from memory. *A form the agent hands a patient must
   be the form, pinned — not a plausible imitation of it.*
4. **Vaillant's own placements.** No source could be pinned, so the
   Vaillant-against-Perry conflicts are not assessed and not asserted;
   the model proceeds on the DMRS (Perry) witness alone. *Where two
   authorities differ, the tool names its witness and leaves the
   other column blank rather than merging them silently.*
5. **The ADA/APA 2004 antipsychotic consensus statement.** The
   publisher blocked the fetch; the monitoring checklist is pinned to
   NICE CG178 instead, and the statement is not used. *A guideline
   that cannot be read cannot be encoded — the checklist names the
   guideline it actually stands on.*

## What it will never do

No diagnosis. No treatment recommendation. No medication origination.
No build state in which a risk score exists without its routing to
human professionals. The steward measures, keeps custody, navigates,
and assists — and hands the human to the doctor with the record
intact.

## State of the work

Brick 1: built and gated PASS, December 27, 2026 (figures in the
status line above; gate report held by the gatekeeper). It covers the
Anna Freud census and token map (the token map held from publication
pending the translation's rights position — counts are facts and
carry no hold), the DMRS formal model, the protocol machinery, the
behavioral taxonomies, the instrument shelf, and the SMART-on-FHIR
integration specification against the Epic sandbox. Later bricks: the
live record layer, then production. Each return is gated — build
green, zero sorry, axioms the classical trio only — before anything
is claimed.

— Entangled Technologies, Washington State
