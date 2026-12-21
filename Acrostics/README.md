# Acrostics

Acrostic structure in the Psalms, measured under a rule declared before counting: whether a psalm's verse-initial letters (and, in the generalised framework, initials at a declared unit, stride and offset, with superscriptions treated separately) realise the alphabet in order, and where they do not.

Source: Westminster Leningrad Codex (WLC) 4.20 text via the Open Scriptures Hebrew Bible (morphhb), frozen 2026-12-13 (SHA-256 `f8ca52eb…ec334`; WLC text public domain). The general framework is `AcrosticFramework.lean`; the Psalms application is `AcrosticPsalms.lean`. Data in `initials.json`; extraction in `extract.py` and `extract_generalized.py`; results in `RESULTS.md` and `RESULTS-GENERALIZED.md`. The generalised rule is applied outside the Psalter in `BeyondPsalms/`.
