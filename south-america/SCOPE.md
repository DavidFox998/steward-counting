# Scope: Spanish and Portuguese Bible Pins for Steward Counting

Prepared 2026-12-23. A "pin" here means one specific edition's digital text,
hashed and counted whole (OT+NT), in the native language. For each candidate
edition: identity, rights holder, license state, machine-readable sources that
actually exist, and caveats. Items that could not be confirmed from web
sources in this pass are marked **UNVERIFIED**. Presence of a text in an
online corpus is *not* the same as a license to use it; the two are recorded
separately throughout.

---

## Spanish

### 1. Reina-Valera 1960 (RVR1960)

- **Edition:** *Santa Biblia, Versión Reina-Valera 1960*. The standard
  Protestant Spanish Bible across Latin America.
- **Publisher / rights holder:** © 1960 Sociedades Bíblicas en América
  Latina; renewed © 1988 Sociedades Bíblicas Unidas (United Bible
  Societies). The American Bible Society manages rights and permissions
  (americanbible.org/rights-and-permissions). "Reina-Valera 1960®" is also
  a registered trademark of the United Bible Societies.
- **License state:** **Copyrighted, all rights reserved.** ABS's published
  fair-use policy allows quotation of up to 500 verses without written
  permission (provided they are not 50% of a book or 25% of the total
  work). A whole-Bible pin is far outside that allowance and would require
  a written license from UBS/ABS.
- **Machine-readable sources:** The full text circulates in developer
  corpora — e.g. GitHub `thiagobodruk/bible` carries it as `es_rvr1960`
  (per-verse JSON/XML), and `develop4God/bible_versions` carries an
  RVR1960 SQLite file — but the corpus maintainers themselves state that
  each text belongs to its owners; no UBS license travels with these
  copies. Licensed digital distribution exists through Bible-society
  channels and apps. A Digital Bible Library entry is **UNVERIFIED** in
  this pass.
- **Caveats:** Text in scraped corpora derives from a crawler (the
  thiagobodruk README warns of minor encoding/syntax issues), so even
  apart from licensing, a pin sourced there would need collation against
  a printed edition. Protestant 66-book canon.

### 2. Reina-Valera 1909 / "Antigua" (RV1909)

- **Edition:** *Santa Biblia — Reina Valera 1909*, the 1909 revision of the
  Reina-Valera line (the text often meant by "Reina-Valera Antigua").
- **Publisher / rights holder:** Originally a Bible-society revision;
  no living rights holder asserts rights in the 1909 text.
- **License state:** **Public domain** — stated expressly by eBible.org
  ("Dominio Público") and confirmed by age (pre-1931 publication).
- **Machine-readable sources:**
  - eBible.org, module `spaRV1909` — USFM zip at
    https://ebible.org/Scriptures/spaRV1909_usfm.zip (source files dated
    2015-08-10), plus HTML/PDF/SWORD derivatives on the same details
    page. Format: USFM, complete OT+NT.
  - Also present in `seven1m/open-bibles` (USFX XML) among its Spanish
    public-domain texts, and in app corpora (e.g. HelloAO `spa_r09`).
  - A Project Gutenberg transcription is cited by secondary sources
    (no. 5881 — **UNVERIFIED** in this pass).
- **Caveats:** Early-20th-century Castilian orthography (a feature for a
  pin, not a defect — the pin is of *this* edition). A few verses are
  numbered differently from modern English Bibles. Protestant 66-book
  canon; no deuterocanonicals.

### 3. Cipriano de Valera 1602 — *Biblia del Cántaro*

- **Edition:** *La Biblia, que es los sacros libros del Viejo y Nuevo
  Testamento*, 2nd edition, revised by Cipriano de Valera, Amsterdam:
  Lorenzo Jacobi, 1602 — Valera's revision of Reina's 1569 *Biblia del
  Oso*, and the fountainhead of the whole Reina-Valera line.
- **Publisher / rights holder:** None; 1602 imprint.
- **License state:** **Public domain** by antiquity.
- **Machine-readable sources:** **No openly licensed, structured
  (USFM/USFX/plain-text) corpus of the genuine 1602 text was verified.**
  What exists:
  - Facsimile scans only (image PDFs, not searchable text): Google
    Books scan (Google attaches non-commercial use terms to its scan),
    a ~134 MB / 871-page facsimile PDF sold via libroscristianosx.com,
    and a digitized copy at the Biblioteca Histórica, Universidad
    Complutense de Madrid (biblioteca.ucm.es/historica/cantaro).
  - A chapter-by-chapter HTML transcription at bibliatodo.com ("Reina
    Valera Antigua 1602") — provenance and license unstated, so its
    fidelity to the 1602 printing is **UNVERIFIED**.
  - **Trap to avoid:** eBible.org's `spav1602p` and most "1602" texts in
    apps are the *Santa Biblia Valera 1602 Purificada* — a modern
    revision (finished 2007, published 2008, by a Baptist church in
    Monterrey, Mexico; eBible lists its license as "Other — verify").
    It is a 21st-century derivative, not the 1602 text.
- **Caveats:** A true 1602 pin would require fresh transcription/OCR from
  a facsimile — a project in itself. The 1602 printing also places the
  deuterocanonical books in a separate section between the Testaments,
  so a pin must state in advance whether that section is counted.

### 4. Biblia de Jerusalén — Latin American edition

- **Edition:** *Biblia de Jerusalén Latinoamericana* (Desclée de Brouwer,
  Bilbao, 2000), adapted from the Spanish Jerusalem Bible (1998) to Latin
  American Spanish by a team at the Universidad Pontificia de México with
  Colombian and Argentine collaborators, approved by CELAM; revised as
  *Nueva Biblia de Jerusalén Latinoamericana*, © 2007.
- **Publisher / rights holder:** Editorial Desclée De Brouwer, S.A.
  (Bilbao); the translation is the work of the École Biblique's Spanish
  team ("Equipo de traductores de la Biblia de Jerusalén").
- **License state:** **Copyrighted, all rights reserved** — © 2007
  Editorial Desclée De Brouwer; third parties quote it only "con
  permiso" (see USCCB and Liguori credit pages). No public fair-use
  schedule was found; permission must be sought from the publisher.
- **Machine-readable sources:** Licensed access only — e.g. the text is
  carried in Logos/biblia.com under license. No open or downloadable
  full-text corpus was verified.
- **Caveats:** Catholic 73-book canon (counts are not comparable to the
  66-book Reina-Valera pins without a stated canon rule). Do not confuse
  with the Spain edition (1998/2019), which uses *vosotros* forms.

### 5. Biblia Latinoamericana (Bernardo Hurault)

- **Edition:** *La Biblia Latinoamérica / Biblia Latinoamericana*,
  translated in Chile by a team directed by Fr. Bernardo Hurault and
  Fr. Ramón Ricciardi; translation completed 1970, first complete
  edition Madrid 1972 (some sources date the first pastoral edition to
  1970 — the discrepancy is in the sources themselves). Revised as
  *La Biblia Latinoamérica* (2004). Commissioned by the Sociedad
  Bíblica Católica Internacional (SOBICAIN).
- **Publisher / rights holder:** © Ramón Ricciardi y Bernardo Hurault,
  1972. Co-published by Ediciones Paulinas (Madrid) and Editorial Verbo
  Divino (Estella); the printed notice forbids reproduction of the text
  without permission of Ediciones Paulinas.
- **License state:** **Copyrighted, all rights reserved.**
- **Machine-readable sources:** No open full-text corpus verified.
  Licensed excerpts appear in Logos/biblia.com (e.g. a commentary volume
  embedding the Gospel and Epistles of John). The whole text is otherwise
  print/app distribution through San Pablo and Verbo Divino.
- **Caveats:** Catholic 73-book canon, with book names that differ from
  Protestant usage (e.g. Ecclesiasticus as "Sirácida", Epistles as
  "Cartas") — relevant to any unit-naming scheme. The edition's famous
  pastoral footnotes are a separate copyrighted layer from the biblical
  text.

---

## Portuguese

### 6. Almeida Revista e Corrigida (ARC) — incl. the 1911 and 1969 printings

- **Edition / lineage:** João Ferreira de Almeida's translation (NT 1681;
  complete Bible 1750) as revised by the British and Foreign Bible
  Society: the *Revista e Corrigida* text was produced in Lisbon in 1898,
  first edition Lisbon 1900. Printings and revisions since: Lisbon
  reprint **1911**; first Brazilian printing 1944 (Imprensa Bíblica
  Brasileira / JUERP); Sociedade Bíblica do Brasil (SBB) revisions
  **1949, 1969** (the 1969 "RC69" is reckoned the second edition),
  **1995** ("Edição de 1995") and **2009**.
- **Publisher / rights holder:** Sociedade Bíblica do Brasil for the
  modern editions (a parallel IBB/JUERP line also exists in Brazil).
- **License state:** **Split by printing — this is the key fact.**
  - The Lisbon 1900/1911 text: **public domain** (Project Gutenberg
    catalogues its transcription as "Public domain in the USA").
  - The SBB editions are **copyrighted and asserted**: "Texto da Bíblia
    © 1995 por Sociedade Bíblica do Brasil"; current ARC reads
    "© Copyright © 2009 Sociedade Bíblica do Brasil. Todos os direitos
    reservados. Texto bíblico utilizado com autorização." Whether the
    1969 SBB revision, taken alone, remains under copyright in Brazil is
    not stated by any source found — **treat RC69 as claimed, not free.**
- **Machine-readable sources:**
  - Project Gutenberg no. 62383 — *A Biblia Sagrada, Contendo o Velho e
    o Novo Testamento*, the Lisbon 1911 reprint of the 1900 Revista e
    Corrigida (https://www.gutenberg.org/ebooks/62383): plain text /
    EPUB / HTML, complete OT+NT, proofread by Distributed
    Proofreaders.
  - GitHub `seven1m/open-bibles`, file `por-arc1911.usfx.xml` (USFX
    XML, listed as Public Domain); the same 1911 text circulates as the
    CrossWire SWORD module **PorAlmeida1911**, and as `por-almeida`
    in forks of open-bibles.
  - The SBB 1969 text circulates as `pt_rc69` in `thiagobodruk/bible`
    (JSON/XML) — machine-readable but **without** an SBB license (see
    the RVR1960 caveat: availability ≠ permission).
  - SBB's current ARC is distributed under authorization (e.g.
    bibliaonline.com.br).
- **Caveats:** The 1911 text is in pre-reform Portuguese orthography
  ("Escripturas", "Moysés") — again, a property of the pinned edition.
  Gutenberg's transcriber notes some cross-references in the print are
  wrong and were left as printed; references are apparatus, not text.
  Protestant 66-book canon.

### 7. Almeida Revista e Atualizada (ARA)

- **Edition:** *Almeida Revista e Atualizada*, SBB: New Testament 1951,
  complete Bible 1st edition **1959**; 2nd edition **1993** (orthography
  later conformed to the 2009 Portuguese spelling agreement). Based on
  the critical texts (Nestle-Aland / Biblia Hebraica Stuttgartensia),
  unlike ARC's Textus Receptus base.
- **Publisher / rights holder:** Sociedade Bíblica do Brasil — SBB is
  the rights owner of ARC, ARA, TB, NTLH and NAA (per SBB/Wikipedia).
- **License state:** **Copyrighted** — "Almeida Revista e Atualizada
  © Copyright © 1993 Sociedade Bíblica do Brasil. Todos os direitos
  reservados. Texto bíblico utilizado com autorização."
- **Machine-readable sources:** Licensed channels only (bibliaonline,
  YouVersion, Logos resource `bb-sbb-ra`). Crawler-built copies exist in
  GitHub corpora without an SBB license. No open corpus.
- **Caveats:** Because ARA is effectively a fresh translation in places,
  its counts will diverge from ARC's materially; it is a different pin,
  not a variant of one.

### 8. Almeida Corrigida Fiel (ACF)

- **Edition:** *Almeida Corrigida Fiel* ("Bíblia Fiel"), Sociedade
  Bíblica Trinitariana do Brasil (SBTB): copyright notices run
  © 1994, 1995, 2007, 2011 SBTB (NT 1994 / complete Bible 1995, with
  later revisions). A Textus Receptus / Masoretic-based revision of
  Almeida, independent of SBB.
- **Publisher / rights holder:** Sociedade Bíblica Trinitariana do
  Brasil (SBTB), São Paulo.
- **License state:** **Copyrighted, all rights reserved, and actively
  enforced.** SBTB grants use "com autorização" only; in December 2026
  the independent "ACF Online" reading service shut down expressly for
  lack of a copyright concession from SBTB — a useful signal of the
  holder's posture toward unlicensed digital use.
- **Machine-readable sources:** Authorized reading at bibliaonline.com.br
  and in apps under SBTB license. No open USFM/USFX/plain-text corpus
  verified; copies in code repositories carry no SBTB license.
- **Caveats:** Protestant 66-book canon. Not to be confused with SBB's
  ARC despite the similar name — different holder, different text.

### 9. Almeida Século 21 (AS21)

- **Edition:** *Bíblia Sagrada Almeida Século 21*, Editora Vida Nova,
  complete Bible 1st edition **2008** (2nd ed. 2010, 3rd ed. 2013). A
  deep revision of the *Almeida Revisada* published by Imprensa Bíblica
  Brasileira in 1967, coordinated by Luiz Sayão and a multi-church
  translation commission. (A library record shows an AS21 New Testament
  dated 2006 — **UNVERIFIED**.)
- **Publisher / rights holder:** Sociedade Religiosa Edições Vida Nova —
  "os direitos relativos à versão Bíblia Almeida Século 21 pertencem
  exclusivamente à Sociedade Religiosa Edições Vida Nova" (© 2008);
  rights in the underlying 1967 Revisada remain with JUERP (holder of
  the IBB mark).
- **License state:** **Copyrighted, all rights reserved.**
- **Machine-readable sources:** Print and licensed app distribution
  only; Vida Nova publishes sample PDFs of front matter, not the text.
  No open full-text corpus verified.
- **Caveats:** Two layers of rights (Vida Nova's revision over JUERP's
  base text) would both be engaged by any license request.

---

## Comparison table

| Edition | Year(s) | Rights holder | License state | Machine-readable source | Complete? |
|---|---|---|---|---|---|
| Reina-Valera 1960 | 1960 (renewed 1988) | Sociedades Bíblicas Unidas / UBS; ABS manages | Copyrighted; ≤500 verses fair use only | GitHub corpora (`es_rvr1960`) without license; licensed apps | Yes (66 books) |
| Reina-Valera 1909 | 1909 | None asserted | **Public domain** | eBible.org `spaRV1909` USFM zip; open-bibles USFX | Yes (66 books) |
| Valera 1602 (Cántaro) | 1602 | None | Public domain (text) | Facsimile scans only; HTML transcription of unstated provenance; **no verified structured corpus** | Yes, incl. separate deuterocanon section |
| Biblia de Jerusalén (LatAm) | 2000; rev. 2007 | Editorial Desclée De Brouwer | Copyrighted | Logos/biblia.com under license only | Yes (73 books) |
| Biblia Latinoamericana | 1972 (rev. 2004) | © Ricciardi & Hurault; Ediciones Paulinas / Verbo Divino | Copyrighted | No open corpus verified | Yes (73 books) |
| Almeida RC — Lisbon 1911 | 1900, repr. 1911 | None asserted | **Public domain** | Project Gutenberg 62383 (text/EPUB); `por-arc1911.usfx.xml`; CrossWire PorAlmeida1911 | Yes (66 books) |
| Almeida RC — SBB editions | 1949 / 1969 / 1995 / 2009 | Sociedade Bíblica do Brasil | Copyrighted (© 1995, © 2009 asserted; RC69 status unstated) | `pt_rc69` in GitHub corpora without license; authorized sites | Yes (66 books) |
| Almeida Revista e Atualizada | 1959; 2nd ed. 1993 | Sociedade Bíblica do Brasil | Copyrighted (© 1993) | Licensed channels only | Yes (66 books) |
| Almeida Corrigida Fiel | 1994/1995; rev. 2007, 2011 | Sociedade Bíblica Trinitariana do Brasil | Copyrighted, actively enforced | Authorized sites/apps only | Yes (66 books) |
| Almeida Século 21 | 2008 | Edições Vida Nova (base text: JUERP) | Copyrighted | None open verified | Yes (66 books) |

---

## Quechua follow-on (one paragraph)

The two anchor texts for a future Quechua pin are the Cusco and South
Bolivian full Bibles, both Bible-society productions: for Cusco Quechua
[quz], *Diospa Simin Qelqa* (Sociedades Bíblicas Unidas / Sociedad
Bíblica Peruana, Lima, 1988, ed. William Mitchell — the first complete
Cusco Bible, produced interconfessionally; revised edition 2004; a
separate Bibles International Cusco New Testament followed in 2011);
for Ayacucho Quechua [quy], *Chuya Qellqa* (SBP/UBS, Lima, 1987); and
for South Bolivian Quechua [quh], the first complete Quechua Bible of
any variety (1986, Sociedad Bíblica Boliviana / UBS, without
deuterocanonicals; interconfessional new edition 1996, extended
edition with deuterocanonicals 2004). All of these remain in copyright
with their Bible societies, and their digital lives run through the
Digital Bible Library / find.bible under restricted licenses and
through apps (e.g. Faith Comes By Hearing's Bible.is audio for Cusco);
whether an openly downloadable USFM of the Cusco 1988/2004 text exists
is **UNVERIFIED** — eBible.org's openly downloadable Quechua holdings
are chiefly Wycliffe New Testaments under CC BY-NC-ND (e.g. South
Bolivian NT `quh`, © 2011 Wycliffe), which are neither the main Cusco
nor Bolivian full Bibles nor openly licensed for unrestricted reuse.
A Quechua pin therefore starts with a permission conversation with the
Sociedad Bíblica Peruana / UBS, not with a download.

---

## Recommendation

**Spanish — pin the Reina-Valera 1909 from eBible.org (`spaRV1909`).**
It is the only Spanish candidate that is simultaneously (a) expressly
public domain, (b) available as a complete, structured, downloadable
text (USFM, OT+NT) from a stable steward source, and (c) textually the
historic Reina-Valera line David described — the 1909 revision stands
in direct descent from Valera 1602, so the pin keeps the four-century
story while being countable today. RVR1960 is the living text but is
UBS-copyrighted with only a 500-verse fair-use allowance: it is a
license request, not a pin. The genuine 1602 is public domain but has
no verified machine-readable text; it is a transcription project, not
a pin.

**Portuguese — pin the Almeida Revista e Corrigida, Lisbon 1911
printing, from Project Gutenberg no. 62383, cross-checked against
`seven1m/open-bibles`' `por-arc1911.usfx.xml` (or the CrossWire
PorAlmeida1911 module).** The 1900/1911 Lisbon text is public domain
and complete in two independent digital witnesses (Gutenberg's
Distributed-Proofreaders transcription and the USFX/SWORD line), which
lets the pin be verified against itself before counting. Every later
Almeida — SBB's ARC editions of 1995/2009, ARA, SBTB's ACF, Vida
Nova's AS21 — is held and asserted by its publisher, so the 1911
printing is the only Almeida that can be pinned without a license.

The pairing is also coherent: the Spanish and Portuguese pins are the
two Bible societies' "revised and corrected" texts of the same era,
both public domain, both complete — one method, two languages, no
permissions outstanding.
