# Psalter Kernel

The Genevan Psalter as a Lean kernel: all 150 tunes declared in `StewardPsalterKernel.lean`, and the contrafactum census — the partition of the tunes into classes sharing one structure — proved complete in `ContrafactumCensus.lean`. A contrafactum is two units sharing one structure, differing in anchor; exact sequence equality decides membership.

`CENSUS-RESULTS.md` reports the census; `PSALM23-WITNESS.md` is the witness note for Psalm 23. Interval-motif families across the tunes are in `Motifs/`. Builds clean, Lean v4.12.0, no axiom, no `sorry`. The Psalter flagship paper is *The Psalter as Theorem*, DOI 10.5281/zenodo.25201011.
