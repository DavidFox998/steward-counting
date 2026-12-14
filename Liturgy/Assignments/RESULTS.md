# Daily / Festival Assignments — Results (2026-12-13)

David order 2026-12-13 22:44 PST. Declaration in Lean header.
**Tradition labeled, not proved use:** assignments are received liturgical
tradition declared as lists; theorems are only about where those lists fall
against structure proved earlier in the series (five books / collections,
Liturgy `b7eb11de`; primary attribution, Superscriptions; contrafactum census
classes, `e064f117`; royal/enthronement declared lists). No theorem proves
historical performance, date, or authorship. Builds clean Lean v4.12.0,
no axiom, no sorry.

## Declared tradition

- Daily psalms of the week (Mishnah Tamid 7:4 tradition), Sunday–Saturday:
  **24, 48, 82, 94, 81, 93, 92** (92 = Sabbath).
- Festival Hallel **113–118**; Great Hallel **136**;
  Songs of Ascents **120–134** (pilgrim/festival tradition).
  Festival set := Hallel ++ [136] ++ Ascents.

## Proved placement

- Daily: 7 distinct, Sabbath 92 last; week order is not psalm order
  (Wednesday 94 → Thursday 81; Friday 93 → Sabbath 92).
- **Daily by book [1,1,2,3,0]** — the week draws Books I–IV, none from Book V.
- Daily attribution in week order: David (24), Korah (48), Asaph (82),
  untitled (94), Asaph (81), untitled (93), genre-only (92) — the week
  crosses the collections.
- Daily inside the Elohistic section 42–83: [48, 82, 81] (3 of 7).
- Daily ∩ enthronement = [93] (Friday); daily ∩ royal = ∅.
- Daily in contrafactum census classes: [24, 82] (2 of 7).
- **Festival: 22 distinct, by book [0,0,0,0,22]** — wholly Book V.
- **Daily ∩ festival = ∅**; union 29 distinct psalms.
- Festival attribution: genre-only 11, untitled 5, David 5, Solomon 1,
  Asaph 0, Korah 0. Hallel attribution [genre-only, untitled ×3,
  genre-only, untitled] — the festival core is unattributed in the titles.
- Festival ∩ royal = [132]; festival ∩ enthronement = ∅;
  festival ∩ Elohistic = ∅.
- Festival in census classes: [116, 117, 118, 127, 131] (5 of 22).

Reading, labeled as reading: the daily week is a cross-section of the older
books and named collections; the festival sets sit entire in Book V and are
mostly title-unattributed. The two assignment layers do not overlap at all.
