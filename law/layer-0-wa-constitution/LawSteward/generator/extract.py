#!/usr/bin/env python3
"""Law Steward generator, stage 1: pinned PDF -> categorised census JSON.

Usage: python3 -I extract.py <washington-state-constitution.pdf> <out.json>

Reads Part (A) of the Code Reviser's edition of the Constitution of the State of
Washington. Every word of every unit is tagged with one category:
  HEAD  section heading words ("SECTION 3 PERSONAL RIGHTS.")       -> body
  CUR   current text, incl. editorial brackets such as [except] and [Note: ...]   -> body
  AMN   bracketed amendment notes: [AMENDMENT ...], [Repealed by AMENDMENT ...],
        [Stricken by AMENDMENT ...], [This section stricken by AMENDMENT ...] -> apparatus
  HIST  superseded versions printed in place ("Amendment N (year) — ...",
        "Original text — ..."), with their own notes                           -> apparatus
  XREF  the Code Reviser's italic cross-references set between sections
        ("Governmental continuity during emergency periods: Art. 2 Section 42.")
  RNOTE unbracketed "Note:" / "Reviser's note:" paragraphs
The mapping of XREF and RNOTE to body/apparatus/neither is a reading, stated in the README.
"""
import hashlib, json, re, sys
import pymupdf

PIN_SHA256 = "5f46f377eee219c6bbf8bae1761f97f5a6f2a196ed2a847ddc78ee322a76e8ff"
PIN_BYTES = 1939842
FOOTER_Y = 740
PARA_X = (80, 96)

def lines_of(doc):
    for pno, page in enumerate(doc):
        for b in page.get_text("dict")["blocks"]:
            for l in b.get("lines", []):
                spans = [s for s in l["spans"] if s["text"]]
                text = "".join(s["text"] for s in spans)
                if not text.strip() or l["bbox"][1] > FOOTER_Y:
                    continue
                # words with font class; a word split across spans takes its first span's class
                words = []
                cur, cls, glue = "", None, False
                for s in spans:
                    fc = "B" if "Bold" in s["font"] else ("I" if "Ital" in s["font"] else "R")
                    for ch in s["text"]:
                        if ch.isspace():
                            if cur: words.append([cur, cls]); cur = ""
                        else:
                            if not cur: cls = fc
                            cur += ch
                if cur: words.append([cur, cls])
                yield dict(page=pno + 1, x=l["bbox"][0], text=text.strip(), words=words)

ART_RE = re.compile(r"^ARTICLE ([IVXL]+)$")
SEC_RE = re.compile(r"^SECTION (\d+[A-Za-z]?(?:\([a-z]\))?)(?=[\s.])")
HIST_RE = re.compile(r"^(Amendment \d+(?:, part,?)?(?: \(\d{4}\))?(?: and Amendment \d+ \(\d{4}\))? —|Original text —|ORIGINAL TEXT —)")
NOTE_RE = re.compile(r"^(Note:|Reviser's note:)")
AMN_RE = re.compile(r"^\[(AMENDMENT|Amendment|Repealed by AMENDMENT|Stricken by AMENDMENT|This section stricken by)\b")

def main(pdf_path, out_path):
    raw = open(pdf_path, "rb").read()
    sha = hashlib.sha256(raw).hexdigest()
    if sha != PIN_SHA256 or len(raw) != PIN_BYTES:
        sys.exit(f"PIN MISMATCH: sha256 {sha}, {len(raw)} bytes. Stopping.")
    L = list(lines_of(pymupdf.open(pdf_path)))
    start = next(i for i, l in enumerate(L) if l["text"] == "PREAMBLE" and l["words"][0][1] == "B")
    end = next(i for i, l in enumerate(L) if i > start and l["text"].startswith("(B) Constitutional Amendments"))
    L = L[start:end]

    # de-hyphenation: a line ending letter+"-" joins its last word with the next line's first word
    dehyph = []
    for i in range(len(L) - 1):
        w = L[i]["words"]
        if w and re.search(r"[A-Za-z]-$", w[-1][0]) and L[i + 1]["words"]:
            nxt = L[i + 1]["words"].pop(0)
            dehyph.append((L[i]["page"], w[-1][0] + "|" + nxt[0]))
            w[-1][0] = w[-1][0][:-1] + nxt[0]

    units, titles, excluded = [], {}, []
    art, state, cur = None, None, None
    for l in L:
        t = l["text"]; bold0 = l["words"] and l["words"][0][1] == "B"
        para = PARA_X[0] <= l["x"] <= PARA_X[1]
        if (m := ART_RE.match(t)) and bold0:
            art = m.group(1); titles[art] = []; state = "title"; cur = None; continue
        if t == "PREAMBLE" and bold0:
            art = "PREAMBLE"; cur = dict(article="PREAMBLE", section="text", lines=[]); units.append(cur)
            state = "unit"; continue
        if t == "CERTIFICATE" and bold0:
            state = "excluded"; continue
        if state == "excluded":
            excluded.extend(w for w, _ in l["words"]); continue
        if not l["words"]:
            continue
        if state == "title":
            if bold0 and t.upper() == t and not SEC_RE.match(t):
                titles[art].append(t); continue
            state = "unit"
            if not SEC_RE.match(t):
                cur = dict(article=art, section="whole" if art == "XXVI" else "opening", lines=[]); units.append(cur)
        if (sm := SEC_RE.match(t)) and bold0 and para:
            cur = dict(article=art, section=sm.group(1), lines=[]); units.append(cur)
        cur["lines"].append(dict(l, para=para))

    out = []
    for u in units:
        # flatten the unit into words carrying their line context, so look-ahead crosses line ends
        flat = []
        for lid, l in enumerate(u["lines"]):
            nW = len(l["words"])
            for wi, (w, fc) in enumerate(l["words"]):
                flat.append(dict(w=w, fc=fc, lid=lid, first=wi == 0, last=wi == nW - 1, line=l))
        tagged = []
        mode = "body"            # body | hist
        in_rnote = False
        bracket = None           # None | "AMN" | "ED"
        for i, e in enumerate(flat):
            w, fc, l = e["w"], e["fc"], e["line"]
            pos = (e["lid"], e["first"], e["last"])
            if e["first"]:
                t = l["text"]
                bold0 = l["words"][0][1] == "B"
                if HIST_RE.match(t) and bold0:
                    mode = "hist"; in_rnote = False
                elif NOTE_RE.match(t):
                    in_rnote = True               # a Reviser's note may open at any line start
                # otherwise a Reviser's note runs on, through all its paragraphs, to the next structural heading
            if in_rnote:
                tagged.append((w, "RNOTE", pos)); continue
            if mode == "hist":
                tagged.append((w, "HIST", pos)); continue
            if bracket is None:
                k = w.find("[")
                if k >= 0:
                    probe = w[k:] + " " + " ".join(x["w"] for x in flat[i + 1:i + 4])
                    if AMN_RE.match(probe):
                        if k > 0:
                            tagged.append((w[:k], "CUR", pos)); w = w[k:]
                        bracket = "AMN"
                    else:
                        bracket = "ED"
            if bracket == "AMN":
                tagged.append((w, "AMN", pos))
            elif bracket == "ED":
                tagged.append((w, "CUR", pos))
            elif e["lid"] == 0 and fc == "B":
                tagged.append((w, "HEAD", pos))
            elif fc == "I":
                tagged.append((w, "XREF", pos))
            else:
                tagged.append((w, "CUR", pos))
            if bracket and "]" in w:
                bracket = None
        # italic runs in the body region: standalone editorial notes only if they occupy whole lines
        # between sentence breaks; otherwise inline emphasis in the current text ("Provided,", "bona fide")
        i = 0
        while i < len(tagged):
            if tagged[i][1] != "XREF":
                i += 1; continue
            j = i
            while j + 1 < len(tagged) and tagged[j + 1][1] == "XREF":
                j += 1
            starts_line = tagged[i][2][1]
            ends_line = tagged[j][2][2]
            prev_ok = i == 0 or re.search(r"[.\]:;]$", tagged[i - 1][0])
            next_ok = j + 1 == len(tagged) or tagged[j + 1][2][1]
            standalone = starts_line and ends_line and prev_ok and next_ok and tagged[j][0].endswith(".")
            if not standalone:
                for k in range(i, j + 1):
                    tagged[k] = (tagged[k][0], "CUR", tagged[k][2])
            i = j + 1
        tagged = [(w, c) for w, c, _ in tagged]
        out.append(dict(article=u["article"], section=u["section"],
                        first_page=u["lines"][0]["page"] if u["lines"] else None, words=tagged))

    json.dump(dict(pin_sha256=sha, pin_bytes=len(raw), units=out, titles=titles,
                   excluded_certificate=excluded, dehyphenations=dehyph),
              open(out_path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
