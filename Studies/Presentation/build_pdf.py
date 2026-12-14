#!/usr/bin/env python3
"""Dependency-free PDF builder for The Psalter as Theorem.

Usage:
    python3 build_pdf.py                 # SLIDES.md -> psalter-slides.pdf
    python3 build_pdf.py ONE-PAGER.md psalter-one-pager.pdf

Pure standard library: writes a minimal, valid PDF with Helvetica.
Non-Latin-1 characters are transliterated/stripped (source markdown
remains canonical). Speaker notes (<!-- notes: ... -->) are excluded.
"""
import re
import sys
import textwrap
from pathlib import Path

TRANSLIT = {
    "הללו יה": "halelu-yah",
    "יהוה": "YHWH",
    "אלהים": "Elohim",
    "אשרי": "ashrei",
    "—": "--",
    "–": "-",
    "·": "|",
    "×": "x",
    "∩": "and",
    "≥": ">=",
    "→": "->",
    "“": '"',
    "”": '"',
    "‘": "'",
    "’": "'",
}


def sanitize(text: str) -> str:
    for src, dst in TRANSLIT.items():
        text = text.replace(src, dst)
    text = text.replace("**", "").replace("`", "")
    text = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    return text.encode("latin-1", "replace").decode("latin-1").replace("?", "")


def parse_slides(md: str):
    md = re.sub(r"<!--.*?-->", "", md, flags=re.S)
    slides = []
    for chunk in re.split(r"\n---\n", md):
        lines = [sanitize(l.rstrip()) for l in chunk.strip().splitlines()]
        lines = [l for l in lines if l.strip()]
        if lines:
            slides.append(lines)
    return slides


def esc(text: str) -> str:
    return text.replace("\\", r"\\").replace("(", r"\(").replace(")", r"\)")


def page_stream(lines, width=960, height=540, compact=False):
    """Render one slide: first '# ' line is the title, rest is body."""
    title, body = "", []
    for line in lines:
        if line.startswith("# ") and not title:
            title = line[2:].strip()
        elif line.startswith("## "):
            body.append(("sub", line[3:].strip()))
        elif line.startswith("#"):
            body.append(("sub", line.lstrip("# ").strip()))
        else:
            body.append(("body", line))
    ops = ["0.08 0.10 0.16 rg", f"0 0 {width} {height} re f"]
    ops.append("0.85 0.72 0.35 rg")
    ops.append(f"0 {height - 8} {width} 8 re f")
    y = height - (56 if compact else 90)
    ops.append("1 1 1 rg")
    for wrapped in textwrap.wrap(title, width=52 if compact else 44) or [""]:
        tf = 22 if compact else 34
        ops.append(f"BT /F1 {tf} Tf {36 if compact else 56} {y} Td ({esc(wrapped)}) Tj ET")
        y -= 27 if compact else 42
    y -= 18
    for kind, line in body:
        if kind == "sub":
            ops.append("0.85 0.72 0.35 rg")
            for wrapped in textwrap.wrap(line, width=88 if compact else 72):
                ops.append(f"BT /F1 {13 if compact else 19} Tf {36 if compact else 56} {y} Td ({esc(wrapped)}) Tj ET")
                y -= 17 if compact else 26
            ops.append("1 1 1 rg")
            y -= 6
        else:
            indent = 36 if compact else 56
            text = line
            if line.startswith("- "):
                text = "-  " + line[2:]
                indent = 48 if compact else 72
            elif re.match(r"\d+\. ", line):
                indent = 48 if compact else 72
            for i, wrapped in enumerate(textwrap.wrap(text, width=104 if compact else 88)):
                x = indent if i == 0 else indent + 18
                ops.append(f"BT /F2 {10.5 if compact else 17} Tf {x} {y} Td ({esc(wrapped)}) Tj ET")
                y -= 13.5 if compact else 24
            y -= 3 if compact else 6
        if y < 40:
            break
    ops.append("0.65 0.68 0.75 rg")
    ops.append(
        f"BT /F2 11 Tf 56 28 Td (The Psalter as Theorem - David Fox with Beacon "
        f"\\(AI, disclosed\\) - steward-counting) Tj ET"
    )
    return "\n".join(ops).encode("latin-1")


def build_pdf(slides, out: Path, width=960, height=540, compact=False):
    objects = []

    def add(body: bytes) -> int:
        objects.append(body)
        return len(objects)  # 1-based object number

    font1 = add(b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>")
    font2 = add(b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>")
    page_ids = []
    for lines in slides:
        stream = page_stream(lines, width, height, compact)
        content = add(
            b"<< /Length %d >>\nstream\n%s\nendstream" % (len(stream), stream)
        )
        page = add(
            (
                f"<< /Type /Page /Parent {{PAGES}} /MediaBox [0 0 {width} {height}] "
                f"/Contents {content} 0 R /Resources << /Font "
                f"<< /F1 {font1} 0 R /F2 {font2} 0 R >> >> >>"
            ).encode()
        )
        page_ids.append(page)
    kids = " ".join(f"{p} 0 R" for p in page_ids)
    pages = add(f"<< /Type /Pages /Kids [{kids}] /Count {len(page_ids)} >>".encode())
    catalog = add(f"<< /Type /Catalog /Pages {pages} 0 R >>".encode())

    out_bytes = bytearray(b"%PDF-1.4\n")
    offsets = []
    for i, body in enumerate(objects, start=1):
        body = body.replace(b"{PAGES}", f"{pages} 0 R".encode())
        offsets.append(len(out_bytes))
        out_bytes += f"{i} 0 obj\n".encode() + body + b"\nendobj\n"
    xref = len(out_bytes)
    out_bytes += f"xref\n0 {len(objects) + 1}\n".encode()
    out_bytes += b"0000000000 65535 f \n"
    for off in offsets:
        out_bytes += f"{off:010d} 00000 n \n".encode()
    out_bytes += (
        f"trailer\n<< /Size {len(objects) + 1} /Root {catalog} 0 R >>\n"
        f"startxref\n{xref}\n%%EOF\n"
    ).encode()
    out.write_bytes(bytes(out_bytes))
    return len(slides)


def main(argv):
    here = Path(__file__).resolve().parent
    src = Path(argv[1]) if len(argv) > 1 else here / "SLIDES.md"
    dst = Path(argv[2]) if len(argv) > 2 else here / "psalter-slides.pdf"
    slides = parse_slides(src.read_text(encoding="utf-8"))
    if "ONE-PAGER" in src.name.upper():
        # One-pager: single tall page set from the whole document.
        raw = [l for slide in slides for l in slide]
        lines = []
        for line in raw:  # join wrapped paragraph lines before re-wrapping
            if (lines and not line.startswith("#")
                    and not lines[-1].startswith("#")
                    and not line[:3].strip().rstrip(".").isdigit()):
                lines[-1] = lines[-1].rstrip() + " " + line.strip()
            else:
                lines.append(line)
        n = build_pdf([lines], dst, width=612, height=792, compact=True)
    else:
        n = build_pdf(slides, dst)
    print(f"wrote {dst} ({n} page(s), {dst.stat().st_size} bytes)")


if __name__ == "__main__":
    main(sys.argv)
