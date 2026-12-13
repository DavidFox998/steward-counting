# Cuneiform — symbol steward, design note

Opened 2026-12-12 at David's order. Blaise and Tilomai have begun work on
cuneiform; this folder is the steward side of that work — the design they
can build against, and the home for the first count when a sign inventory
is frozen.

## Why cuneiform is the bridge case

Steward counting never needed letters. It needs three declarations:

1. a **finite inventory of units**,
2. a **value table** (traditional where one exists, invented declared
   where not),
3. a **reading order** (the sequence the units are counted in).

Letters were the first inventory. Chinese was counted by codepoint,
Armenian by its traditional letter-numbers. Cuneiform is writing made of
physical impressions, and its inventories already exist: the sign lists,
Borger's numbering, Oracc's catalogues. It is the cleanest test of
steward beyond alphabets — and the doorway to symbols and iconography
generally (motif inventories such as Iconclass for images; the tilma of
Guadalupe's stars and flowers as a declared sequence).

## Candidate tables — to be ruled before any count

- **Wedge count.** Every sign is made of a countable number of wedge
  impressions. A value table that is physical, not assigned — a steward
  table of a new kind.
- **Sign-list number.** Borger / Oracc numbering as the value, declared
  as what it is: a modern catalogue order, not a tradition.
- **Reading values.** Where a sign carries a numeric reading in the
  tradition itself, that stratum is declared separately.

Per the table ruling of 2026-12-09, methods are stored so they can be
experimented with per project need and fit; invented tables are declared
invented, never dressed as tradition.

## The recognition fence

Steward does not recognize — it pins. Recognition (this cluster of
wedges is sign X) is the measurement layer: a frozen snapshot with
provenance, declared up front like a corpus freeze. A recognizer feeding
steward gives substitution detection for symbols, generalizing the
measured 99.71% word-substitution detection in text: a misread sign or a
swapped motif changes the pin, and the change is the alarm. The kernel
proves the count of the declared data; it does not prove the reading.
Provenance is ours to state plainly.

## Recipe for the first count

1. Source: a named tablet corpus with licence stated (Oracc / CDLI
   terms checked before anything is republished).
2. Inventory: the sign list frozen as a file, versioned.
3. Table: ruled and declared before counting.
4. Pins declared before the count; failures printed beside passes.
5. Lean spots by `decide`, no sorry, no axioms — same shape as every
   kernel. Mint only on Talitha gate PASS + David's word + licence
   clearance.

Nothing counted yet. This folder holds the design until the inventory
freeze.
