# Published-examples denominator (not wild traffic) — 2026-12-27

This answers the open "wild-traffic denominator" equipment item
with the nearest public denominator already pinned in this repo,
and it does **not** close that item as wild traffic. The corpus
is HL7's own published FHIR examples — synthetic, editors'
examples. **No patient data, no hospital data, no vendor traffic,
no clinical claim, no endorsement claim.** FHIR® is HL7's
trademark; this steward is not HL7 and is not endorsed by it.

Every census number below was recomputed from the two census-2
TSV files by script (reproduction at the end), not copied from
the verdict documents. The recomputed counts agree with
`fhir/VERDICT.md` and `fhir/r6/VERDICT-R6.md`, and the recomputed
file hashes match the hashes printed in `fhir/census/CENSUS.md`
(R4) and `fhir/r6/PIN-RECORD-R6.md` (R6).

## Denominator, declared before counting

- **Unit (occurrence grain).** One row = one JSON object typed
  Quantity, SimpleQuantity, Age, Count, Distance, Duration or
  MoneyQuantity by the FHIR snapshots, as found by the census-2
  walk (`fhir/CENSUS-RULES.md` rule 5), including datatypes,
  extensions and nested resources. Repeated codes count once per
  occurrence. There are no duplicate paths in either file
  (recomputed: 0 and 0), so occurrence and path grains coincide
  here, but distinct-code grain does not.
- **Corpora.** R4: `fhir/census/census2.tsv`, Quantities from
  HL7's published R4 (v4.0.1) example set, 2,912 example files
  (pinned corpus size, `fhir/PIN-RECORD.md`). R6:
  `fhir/census/r6-census2.tsv`, Quantities from the R6 build
  (6.0.0-snapshot1) example set, 2,338 example files (pinned
  corpus size, `fhir/r6/PIN-RECORD-R6.md`). No sampling: every
  row in each file is counted.
- **Classes.** Each row carries one verdict from the census:
  `VALID` / `INVALID` (UCUM code judged against the house UCUM
  essence v2.3), `DIMENSION-MISMATCH` (valid UCUM code whose
  dimension contradicts a datatype-fixed dimension),
  `NOT-UCUM` (a code in a system other than
  `http://unitsofmeasure.org`), `NO-CODE` (a value with no
  code), and `NO-SYSTEM` (declared in the census rules; zero
  rows in both files, recomputed). `NO-CODE` and `NOT-UCUM`
  rows are **not UCUM failures** — they are Quantities the UCUM
  gate never reaches.
- **Three rate denominators, never mixed.**
  (1) *All Quantities* — prevalence in the example corpus.
  (2) *Coded* — rows with any code (all except `NO-CODE`).
  (3) *UCUM-coded* — `VALID + INVALID + DIMENSION-MISMATCH`;
  only against this denominator is a pass rate meaningful.
- **Distinct-code grain** is reported separately: exact,
  case-sensitive code strings (`mL` and `ml` are two codes),
  no normalization. It measures vocabulary diversity, not
  prevalence.
- **R4 and R6 are not pooled.** The R6 build carries examples
  over from R4 and changes datatype definitions, so a pooled
  total would double-count carried examples and mix snapshots.
  Cross-corpus comparison is at distinct-code level and in
  rate differences, with composition warnings printed.

## Results — R4 (1,893 Quantities)

| Verdict | n | % of all (1,893) | % of coded (615) | % of UCUM-coded (526) |
|---|---:|---:|---:|---:|
| VALID | 501 | 26.47% | 81.46% | 95.25% |
| INVALID | 24 | 1.27% | 3.90% | 4.56% |
| DIMENSION-MISMATCH | 1 | 0.05% | 0.16% | 0.19% |
| NOT-UCUM | 89 | 4.70% | 14.47% | — |
| NO-CODE | 1,278 | 67.51% | — | — |
| NO-SYSTEM | 0 | 0.00% | — | — |

Coded in any system: 615 (32.49% of all). UCUM-coded: 526
(27.79% of all, 85.53% of coded). Not reached by the UCUM gate:
1,367 (72.21%). UCUM pass rate where the gate applies:
501/526 = 95.25%; INVALID + DIMENSION-MISMATCH = 25/526 = 4.75%.

INVALID codes (8 distinct / 24 occurrences): `ea` ×10, `mEq` ×4,
`TAB` ×2, `drop` ×2, `mcg` ×2, `month` ×2, `tbl` ×1, `ml/hr` ×1.
DIMENSION-MISMATCH: `b` (barn) on an Age, ×1. NOT-UCUM systems:
v3-orderableDrugForm ×76, SNOMED CT ×11,
medicationknowledge-package-type ×1, ISO 11073 ×1.

## Results — R6 build (2,236 Quantities)

| Verdict | n | % of all (2,236) | % of coded (772) | % of UCUM-coded (664) |
|---|---:|---:|---:|---:|
| VALID | 661 | 29.56% | 85.62% | 99.55% |
| INVALID | 2 | 0.09% | 0.26% | 0.30% |
| DIMENSION-MISMATCH | 1 | 0.04% | 0.13% | 0.15% |
| NOT-UCUM | 108 | 4.83% | 13.99% | — |
| NO-CODE | 1,464 | 65.47% | — | — |
| NO-SYSTEM | 0 | 0.00% | — | — |

Coded in any system: 772 (34.53% of all). UCUM-coded: 664
(29.70% of all, 86.01% of coded). Not reached by the UCUM gate:
1,572 (70.30%). UCUM pass rate where the gate applies:
661/664 = 99.55%; INVALID + DIMENSION-MISMATCH = 3/664 = 0.45%.

INVALID: `{delivered dose}` ×2 — an annotation used alone as a
code. DIMENSION-MISMATCH: the same pedigree Age coded `b`, ×1.
NOT-UCUM systems: v3-orderableDrugForm ×94, SNOMED CT ×10,
ISO 11073 ×3, and `http://snomed.info.sct` ×1 (a dotted variant
of the SNOMED system URI, counted as printed).

## Distinct codes, datatypes, concentration

| Grain | R4 | R6 |
|---|---|---|
| Distinct coded strings / coded occurrences | 66 / 615 (19 singletons) | 83 / 772 (21 singletons) |
| Distinct UCUM codes / UCUM-coded occurrences | 50 / 526 (10 singletons) | 66 / 664 (15 singletons) |
| Distinct VALID codes / VALID occurrences | 41 / 501 (7 singletons) | 64 / 661 (14 singletons) |
| Distinct INVALID codes | 8 | 1 |
| Distinct NOT-UCUM codes | 17 | 17 |
| Example files containing ≥1 Quantity | 224 of 2,912 (7.69%) | 294 of 2,338 (12.57%) |
| Example files containing ≥1 UCUM-coded Quantity | 173 (5.94%) | 234 (10.01%) |
| Top-6 VALID codes' share of VALID occurrences | 310/501 = 61.88% | 357/661 = 54.01% |

Datatype mix (recomputed; no Count, Distance or MoneyQuantity
rows occur in either file): R4 — SimpleQuantity 1,018 (53.78%),
Quantity 804 (42.47%), Duration 36, Age 35. R6 — Quantity 1,742
(77.91%), SimpleQuantity 405 (18.11%), Duration 54, Age 35.
The mix shift alone forbids reading R4→R6 rate changes
(VALID +3.10 pp of all; INVALID −1.18 pp; NO-CODE −2.04 pp;
total Quantities 1,893 → 2,236, +343) as a quality trend: the
denominator's composition changed between snapshots.

Distinct-code overlap: every R4 VALID code (41) also occurs as
VALID in R6; R6 adds 23 VALID codes (`Hz`, `L/min`, `U/L`,
`[cup_us]`, `[oz_av]`, `cm[H2O]`, `g/d`, `g/mol`, `kcal`,
`kcal/ml`, `mL/(8.h)`, `mg/d`, `mg/dL`, `ml/h`, `mm`, `mo`,
`ng/mL`, `nmol/L`, `s`, `ug`, `us`, `{inhaler}`, `{tablet}`),
for a union of 64. At UCUM-coded level the union is 74 distinct
codes (R4 50, R6 66, both 42); the 8 R4-only UCUM codes are
exactly its 8 INVALID codes, and the R6-only set is the 23 new
VALID codes plus `{delivered dose}`.

Annotation-bearing UCUM codes (the grain-fence surface):
R4 — 20 occurrences, 3 distinct (`{score}` ×15,
`mL/min/{1.73_m2}` ×4, `{scoop}` ×1), all VALID. R6 — 25
occurrences, 6 distinct (`{score}` ×15, `mL/min/{1.73_m2}` ×4,
`{delivered dose}` ×2 INVALID, `{inhaler}` ×2, `{tablet}` ×1,
`{scoop}` ×1). Census `VALID` means essence-valid; it does not
test conversion, so it says nothing about annotation-erasing
conversion, which the Steward grain fence refuses by design
(`{beats}/min` ≠ `/min`). A wild-traffic claim built on these
rows would inherit that fence untested.

## Comparison with the authored 180-case conformance corpus

The authored corpus (`UCUM-CONFORMANCE-FUZZ-2026-12-22.md`,
comparison re-run 2026-12-26) is 180 independently authored
expressions with declared expected outcomes — 146 parse-expected,
34 refuse-expected, 72 conversion-value and 22 conversion-refuse
cases, across lab/vitals/dosing/env/grain/fence/grammar/prefix/
coeff strata — measured at 180/180. The published-examples
denominator is larger in occurrences and smaller in every other
grain that matters:

| Grain | Authored corpus | R4 examples | R6 examples |
|---|---:|---:|---:|
| Cases / Quantity occurrences | 180 | 1,893 (10.52×) | 2,236 (12.42×) |
| UCUM-coded occurrences | — (all 180 are UCUM expressions) | 526 (2.92×) | 664 (3.69×) |
| Distinct UCUM code strings | ≤180 by construction | 50 (0.28×) | 66 (0.37×) |
| Distinct VALID code strings | — | 41 (0.23×) | 64 (0.36×) |
| Declared expected outcomes | 180 (parse/refuse, kind, canonical, conversion value/refusal) | 0 | 0 |
| Designed refusal / fence cases | 34 refuse-expected, incl. grain 16 + fence 24 strata | 0 designed; 24 INVALID found | 0 designed; 2 INVALID found |

So the two denominators measure different things and neither
supersedes the other. The authored 180 measures *behavior
against declared expectations*, including the grain fence and
conversion refusal, over a vocabulary chosen to stress the
grammar. The published examples measure *prevalence and
vocabulary in the editors' corpus*: a narrow, concentrated
vocabulary (41–64 distinct VALID codes, top 6 carrying
54–62% of VALID occurrences) in which roughly seven Quantities
in ten carry no UCUM code at all and are never gated. Quoting
"95.25% / 99.55% VALID" without the UCUM-coded denominator
(526 / 664) beside the all-Quantities denominator (1,893 /
2,236) would overstate the gate's reach by construction; both
are printed above wherever either is used.

## Printed limits

- **Published examples are not wild traffic.** They are HL7
  editors' synthetic examples, written to illustrate the
  specification. Selection, duplication of templates, and
  carry-over between R4 and R6 are editorial, not clinical or
  operational. No rate here estimates a rate in any hospital,
  vendor system, or message stream, and no confidence interval
  is offered: there is no sampling frame to infer from.
- **No patient, hospital, or vendor data** was used or is
  claimed; no clinical claim and no endorsement claim follows.
- **The headline denominator is mostly ungated.** 72.21% (R4)
  and 70.30% (R6) of Quantities carry no UCUM code (mostly
  Range bounds and plain counts among the NO-CODE rows), so
  the UCUM gate's measured reach in this corpus is the
  UCUM-coded minority, printed beside every pass rate.
- **Verdicts are inherited, rows are recounted.** This study
  recomputes counts, rates and distinct codes from the census-2
  TSVs; it does not re-walk the example zips or re-run the UCUM
  classifier against the essence. If the census classifier
  misjudged a code, this recount reproduces that judgment
  faithfully. Hash agreement with the pin records shows the
  files counted are the files pinned, nothing more.
- **Grain fence untested here.** Census validity is
  essence-validity of a code string in place; conversion,
  annotation erasure, and kind fences are exercised only by
  the authored corpus. Annotation-bearing codes are counted
  above so the size of that untested surface is visible.
- **R6 is a build snapshot** (6.0.0-snapshot1), not a release;
  its datatype mix differs sharply from R4, and its census was
  produced with the nearest available engine model. R4→R6
  differences are descriptive of two editorial snapshots, not
  a measured improvement trend.
- **What would close the wild-traffic item** is unchanged: a
  declared corpus of real traffic with provenance, licence and
  privacy basis stated before counting, a sampling frame, and
  the same three denominators (all / coded / UCUM-coded) plus
  distinct-code grain. Until then the honest label for this
  denominator is *published examples*, and the equipment item
  stays open under its wild-traffic name.

## Reproduction

Run from the repo root. The script reads only the two TSVs
(columns: path, datatype, code with `-` for none, verdict,
detail) and prints every census count cited above.

```sh
python3 - <<'PY'
import collections, hashlib, pathlib, re
B = pathlib.Path("fhir/census")
UCUM = ("VALID", "INVALID", "DIMENSION-MISMATCH")
def load(name):
    raw = (B / name).read_bytes()
    rows = [l.split("\t") for l in raw.decode().splitlines()]
    assert all(len(r) == 5 for r in rows)
    print(name, "sha256", hashlib.sha256(raw).hexdigest(), "rows", len(rows),
          "dup_paths", len(rows) - len({r[0] for r in rows}))
    return rows
def show(label, rows, corpus_files):
    n = len(rows); v = collections.Counter(r[3] for r in rows)
    coded = [r for r in rows if r[2] != "-"]
    ucum = [r for r in rows if r[3] in UCUM]
    print(label, "verdicts", dict(v), "sum", sum(v.values()))
    for k in ("VALID","INVALID","DIMENSION-MISMATCH","NOT-UCUM","NO-CODE","NO-SYSTEM"):
        print(f"  {k} {v[k]} {100*v[k]/n:.2f}% of all")
    print(f"  coded {len(coded)} ({100*len(coded)/n:.2f}%), UCUM-coded {len(ucum)} "
          f"({100*len(ucum)/n:.2f}% of all, {100*len(ucum)/len(coded):.2f}% of coded), "
          f"VALID/UCUM-coded {v['VALID']}/{len(ucum)}={100*v['VALID']/len(ucum):.2f}%")
    print("  datatypes", dict(collections.Counter(r[1] for r in rows).most_common()))
    for name, sub in [("coded",coded),("UCUM",ucum),
                      ("VALID",[r for r in rows if r[3]=="VALID"]),
                      ("INVALID",[r for r in rows if r[3]=="INVALID"]),
                      ("NOT-UCUM",[r for r in rows if r[3]=="NOT-UCUM"])]:
        c = collections.Counter(r[2] for r in sub)
        print(f"  distinct {name}: {len(c)} / {len(sub)} occ, singletons "
              f"{sum(x==1 for x in c.values())}")
    print("  INVALID codes", dict(collections.Counter(
        r[2] for r in rows if r[3]=="INVALID").most_common()))
    print("  NOT-UCUM systems", dict(collections.Counter(
        r[4] for r in rows if r[3]=="NOT-UCUM").most_common()))
    ann = [r for r in ucum if "{" in r[2]]
    print("  annotation-bearing UCUM", len(ann), "occ,",
          len({r[2] for r in ann}), "distinct",
          dict(collections.Counter(r[2] for r in ann).most_common()))
    fname = lambda p: re.match(r"^(.*?\.json)(?:\.|$)", p).group(1)
    print("  files with Quantities", len({fname(r[0]) for r in rows}),
          f"of {corpus_files} pinned corpus files; UCUM-coded files",
          len({fname(r[0]) for r in ucum}))
    top6 = sum(x for _, x in collections.Counter(
        r[2] for r in rows if r[3]=="VALID").most_common(6))
    print(f"  top-6 VALID codes {top6}/{v['VALID']}={100*top6/v['VALID']:.2f}%")
r4 = load("census2.tsv");    show("R4", r4, 2912)
r6 = load("r6-census2.tsv"); show("R6", r6, 2338)
for name, vs in [("VALID", {"VALID"}), ("UCUM", set(UCUM))]:
    a = {r[2] for r in r4 if r[3] in vs}; b = {r[2] for r in r6 if r[3] in vs}
    print(f"overlap {name}: R4 {len(a)} R6 {len(b)} both {len(a&b)} "
          f"union {len(a|b)} R4-only {sorted(a-b)} R6-only {sorted(b-a)}")
PY
```

Observed output (2026-12-27, this clone):

```text
census2.tsv sha256 da63508c82c5e2091c35aa4008950a6d969edbdbbfcea06315593a0fc2785d18 rows 1893 dup_paths 0
R4 verdicts {'NO-CODE': 1278, 'NOT-UCUM': 89, 'INVALID': 24, 'VALID': 501, 'DIMENSION-MISMATCH': 1} sum 1893
  VALID 501 26.47% of all
  INVALID 24 1.27% of all
  DIMENSION-MISMATCH 1 0.05% of all
  NOT-UCUM 89 4.70% of all
  NO-CODE 1278 67.51% of all
  NO-SYSTEM 0 0.00% of all
  coded 615 (32.49%), UCUM-coded 526 (27.79% of all, 85.53% of coded), VALID/UCUM-coded 501/526=95.25%
  datatypes {'SimpleQuantity': 1018, 'Quantity': 804, 'Duration': 36, 'Age': 35}
  distinct coded: 66 / 615 occ, singletons 19
  distinct UCUM: 50 / 526 occ, singletons 10
  distinct VALID: 41 / 501 occ, singletons 7
  distinct INVALID: 8 / 24 occ, singletons 2
  distinct NOT-UCUM: 17 / 89 occ, singletons 9
  INVALID codes {'ea': 10, 'mEq': 4, 'TAB': 2, 'drop': 2, 'mcg': 2, 'month': 2, 'tbl': 1, 'ml/hr': 1}
  NOT-UCUM systems {'http://terminology.hl7.org/CodeSystem/v3-orderableDrugForm': 76, 'http://snomed.info/sct': 11, 'http://terminology.hl7.org/CodeSystem/medicationknowledge-package-type': 1, 'urn:iso:std:iso:11073:10101': 1}
  annotation-bearing UCUM 20 occ, 3 distinct {'{score}': 15, 'mL/min/{1.73_m2}': 4, '{scoop}': 1}
  files with Quantities 224 of 2912 pinned corpus files; UCUM-coded files 173
  top-6 VALID codes 310/501=61.88%
r6-census2.tsv sha256 022fc804432d15de6206afe561b242ce1470e8db1f1602738acf3ac15ba478d8 rows 2236 dup_paths 0
R6 verdicts {'NO-CODE': 1464, 'VALID': 661, 'NOT-UCUM': 108, 'INVALID': 2, 'DIMENSION-MISMATCH': 1} sum 2236
  VALID 661 29.56% of all
  INVALID 2 0.09% of all
  DIMENSION-MISMATCH 1 0.04% of all
  NOT-UCUM 108 4.83% of all
  NO-CODE 1464 65.47% of all
  NO-SYSTEM 0 0.00% of all
  coded 772 (34.53%), UCUM-coded 664 (29.70% of all, 86.01% of coded), VALID/UCUM-coded 661/664=99.55%
  datatypes {'Quantity': 1742, 'SimpleQuantity': 405, 'Duration': 54, 'Age': 35}
  distinct coded: 83 / 772 occ, singletons 21
  distinct UCUM: 66 / 664 occ, singletons 15
  distinct VALID: 64 / 661 occ, singletons 14
  distinct INVALID: 1 / 2 occ, singletons 0
  distinct NOT-UCUM: 17 / 108 occ, singletons 6
  INVALID codes {'{delivered dose}': 2}
  NOT-UCUM systems {'http://terminology.hl7.org/CodeSystem/v3-orderableDrugForm': 94, 'http://snomed.info/sct': 10, 'urn:iso:std:iso:11073:10101': 3, 'http://snomed.info.sct': 1}
  annotation-bearing UCUM 25 occ, 6 distinct {'{score}': 15, 'mL/min/{1.73_m2}': 4, '{delivered dose}': 2, '{inhaler}': 2, '{tablet}': 1, '{scoop}': 1}
  files with Quantities 294 of 2338 pinned corpus files; UCUM-coded files 234
  top-6 VALID codes 357/661=54.01%
overlap VALID: R4 41 R6 64 both 41 union 64 R4-only [] R6-only ['Hz', 'L/min', 'U/L', '[cup_us]', '[oz_av]', 'cm[H2O]', 'g/d', 'g/mol', 'kcal', 'kcal/ml', 'mL/(8.h)', 'mg/d', 'mg/dL', 'ml/h', 'mm', 'mo', 'ng/mL', 'nmol/L', 's', 'ug', 'us', '{inhaler}', '{tablet}']
overlap UCUM: R4 50 R6 66 both 42 union 74 R4-only ['TAB', 'drop', 'ea', 'mEq', 'mcg', 'ml/hr', 'month', 'tbl'] R6-only ['Hz', 'L/min', 'U/L', '[cup_us]', '[oz_av]', 'cm[H2O]', 'g/d', 'g/mol', 'kcal', 'kcal/ml', 'mL/(8.h)', 'mg/d', 'mg/dL', 'ml/h', 'mm', 'mo', 'ng/mL', 'nmol/L', 's', 'ug', 'us', '{delivered dose}', '{inhaler}', '{tablet}']
```
