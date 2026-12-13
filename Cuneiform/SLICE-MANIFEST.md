# Slice freeze manifest — cuneiform first count

Frozen 2026-12-12 22:52 PST by Beacon's builder, on David's order of
2026-12-12 (ePSD2 literary via Oracc, wedge-count table first).

## Corpus

- Project: **epsd2/literary** — ePSD2/ePSD Literary Corpus (Oracc).
- Slice: one composition, **Q000371, "The Sumerian king list"**
  (ETCSL 2.1.1, Old Babylonian composite; catalogue designation verbatim:
  "The Sumerian king list").
- Licence, verbatim from the project's own `metadata.json` inside the
  data release: `"license": "This data is released under the CC0 license"`,
  `"license-url": "https://creativecommons.org/publicdomain/zero/1.0/"`,
  `"UTC-timestamp": "2021-12-21T02:52:54"`. The Q000371 corpusjson file
  carries the same licence line and `"UTC-timestamp": "2021-12-21T02:46:01"`.
- Honest note for the gate: the epsd2/literary project page states the
  ETCSL core data was made available under CC BY-NC-SA 3.0 by its Oxford
  copyright holders. The Oracc data release itself — the artifact counted
  here — declares CC0 in its own metadata. Both statements are printed;
  the release licence governs this count, and the tension is Talitha's to
  rule on at the gate before any mint.

## Provenance of the bytes

Oracc's servers (oracc.museum.upenn.edu, oracc.org, oracc.iaas.upenn.edu,
oracc.ub.uni-muenchen.de, build-oracc.museum.upenn.edu) were unreachable
from the build VM on 2026-12-12: TLS handshake completes, server closes
with empty reply, on every host and retry. The data was therefore taken
from the Internet Archive's snapshot of the official Oracc file:

- Source URL: `http://oracc.museum.upenn.edu/json/epsd2-literary.zip`
- Snapshot: `http://web.archive.org/web/20220921062901id_/http://oracc.museum.upenn.edu/json/epsd2-literary.zip`
  (snapshot timestamp 2022-09-21T06:29:01Z)
- Fetched: 2026-12-12
- Zip: 44,261,896 bytes, 932 entries,
  SHA-256 `e6aea304e0d26c78f711aa40501176d3ff5ea027ae8f7ddd49e9410174f6b48a`
- Slice file `epsd2/literary/corpusjson/Q000371.json`: 2,451,529 bytes,
  SHA-256 `c81d9885a14a8254c6155fb60e371a893dc3042c85948dba685628a6baaa742a`
  (not committed here; over the 200 KB file limit — this manifest is the
  freeze record; the hash pins the bytes).

This is a 2021-12-21 data release via a 2022 snapshot, not the current
Oracc build. Declared as such; a re-freeze from live Oracc is a later
version, never a silent edit.

## Sign inventory source

- **OSL (Oracc Sign List, formerly OGSL)** — global registry of sign
  names, variants and readings.
- Licence, verbatim from the data file header:
  `@inote CC0: osl.asl and its associated files are placed in the public domain under a CC0 licence.`
- File: `00lib/osl.asl` from github.com/oracc/osl, head commit
  `9b5f358c2963` dated 2026-11-05T12:07:31Z, fetched 2026-12-12.
- osl.asl: 980,548 bytes,
  SHA-256 `b1555336f2595afb04d5da21aa78ce1d1f07421f34105ddc68629635fa852c0a`;
  3,239 signs parsed.
- The slice's frozen inventory (196 signs actually occurring) is
  `sign-inventory.tsv` in this folder,
  SHA-256 `a56b39ae85d694984caca6805bad0face3d58bde270aece9563d521e968f4941`.

## Wedge-count source

- **Noto Sans Cuneiform** font, Neo-Assyrian sign forms, SIL Open Font
  License 1.1 ("Copyright 2022 The Noto Project Authors
  (https://github.com/notofonts/cuneiform)"; "This Font Software is
  licensed under the SIL Open Font License, Version 1.1.").
- Fetched 2026-12-12 from google/fonts (ofl/notosanscuneiform).
  TTF SHA-256 recorded in README.
- Derivation method and its failure modes are declared in README before
  the count.
