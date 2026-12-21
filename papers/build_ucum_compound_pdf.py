#!/usr/bin/env python3
"""Build the UCUM compound-expression paper PDF from its markdown
source, using only the Python standard library (no pandoc, LaTeX
or reportlab on the box). The output is an uncompressed,
ASCII-only PDF: every byte is < 128, so the file is valid UTF-8
text and can travel through text-only push/read-back channels
byte-identically. Core fonts only (Times, Courier).

Usage: python3 build_ucum_compound_pdf.py [source.md] [out.pdf]
"""
import re
import sys
import textwrap

PAGE_W, PAGE_H = 612, 792          # US Letter, points
MARGIN = 72
TEXT_W = PAGE_W - 2 * MARGIN

# Character widths for Times-Roman, thousandths of an em, for the
# printable ASCII range. Used only for line wrapping / centring.
TIMES_W = {
    ' ': 250, '!': 333, '"': 408, '#': 500, '$': 500, '%': 833,
    '&': 778, "'": 180, '(': 333, ')': 333, '*': 389, '+': 564,
    ',': 250, '-': 333, '.': 250, '/': 278, ':': 278, ';': 278,
    '<': 564, '=': 564, '>': 564, '?': 444, '@': 921,
    '[': 333, '\\': 278, ']': 333, '^': 469, '_': 500, '`': 333,
    '{': 480, '|': 200, '}': 480, '~': 541,
}
for _c in '0123456789':
    TIMES_W[_c] = 500
for _c, _w in zip('ABCDEFGHIJKLMNOPQRSTUVWXYZ',
                  [722, 667, 667, 722, 611, 556, 722, 722, 333, 389,
                   722, 611, 889, 722, 722, 556, 722, 667, 556, 611,
                   722, 722, 944, 722, 722, 611]):
    TIMES_W[_c] = _w
for _c, _w in zip('abcdefghijklmnopqrstuvwxyz',
                  [444, 500, 444, 500, 444, 333, 500, 500, 278, 278,
                   500, 278, 778, 500, 500, 500, 500, 333, 389, 278,
                   500, 500, 722, 500, 500, 444]):
    TIMES_W[_c] = _w

UNICODE_MAP = {
    '§': 'section ', '×': 'x', '·': '.', '—': '--', '–': '-',
    '−': '-', '→': '->', '≤': '<=', '≥': '>=', 'α': 'alpha',
    'µ': 'u', '°': 'deg ', '‘': "'", '’': "'", '“': '"',
    '”': '"', '…': '...', '∈': 'in', '≠': '!=',
}


def ascii_only(s):
    for k, v in UNICODE_MAP.items():
        s = s.replace(k, v)
    return s.encode('ascii', 'replace').decode('ascii')


def text_width(s, size, font='Times-Roman'):
    if font.startswith('Courier'):
        return len(s) * size * 0.6
    return sum(TIMES_W.get(c, 500) for c in s) * size / 1000.0


def wrap(s, size, width, font='Times-Roman'):
    """Greedy word wrap by measured width."""
    lines, cur = [], ''
    for word in s.split():
        trial = word if not cur else cur + ' ' + word
        if text_width(trial, size, font) <= width or not cur:
            cur = trial
        else:
            lines.append(cur)
            cur = word
    if cur:
        lines.append(cur)
    return lines or ['']


def strip_inline(s):
    s = re.sub(r'\[([^\]]+)\]\([^)]*\)', r'\1', s)   # links
    s = s.replace('**', '').replace('__', '')
    s = re.sub(r'(?<!\w)\*([^*]+)\*(?!\w)', r'\1', s)
    s = s.replace('`', '')
    return ascii_only(s).strip()


class Doc:
    def __init__(self):
        self.pages = [[]]      # list of (x, y, font, size, text)
        self.y = PAGE_H - MARGIN

    def new_page(self):
        self.pages.append([])
        self.y = PAGE_H - MARGIN

    def need(self, height):
        if self.y - height < MARGIN:
            self.new_page()

    def line(self, text, font='Times-Roman', size=10.5, leading=14.5,
             x=MARGIN, align='left', space_after=0):
        self.need(leading)
        tx = x
        if align == 'center':
            tx = (PAGE_W - text_width(text, size, font)) / 2
        self.pages[-1].append((tx, self.y, font, size, text))
        self.y -= leading + space_after

    def para(self, text, size=10.5, leading=14.5, indent=0,
             space_after=7, font='Times-Roman'):
        for ln in wrap(text, size, TEXT_W - indent, font):
            self.line(ln, font=font, size=size, leading=leading,
                      x=MARGIN + indent)
        self.y -= space_after

    def rule(self):
        self.need(16)
        self.pages[-1].append(('RULE', MARGIN, self.y + 4,
                               PAGE_W - MARGIN))
        self.y -= 12


def render_table(doc, rows):
    ncol = max(len(r) for r in rows)
    rows = [r + [''] * (ncol - len(r)) for r in rows]
    size = 8.2 if ncol > 5 else 9.0
    # Column widths proportional to longest cell, capped.
    weights = []
    for ci in range(ncol):
        w = max(text_width(r[ci], size) for r in rows)
        weights.append(min(max(w, 34), 190))
    total = sum(weights)
    widths = [TEXT_W * w / total for w in weights]
    for ri, row in enumerate(rows):
        font = 'Times-Bold' if ri == 0 else 'Times-Roman'
        cells = [wrap(c, size, widths[ci] - 8, font)
                 for ci, c in enumerate(row)]
        nlines = max(len(c) for c in cells)
        height = nlines * (size + 2.6) + 5
        doc.need(height)
        top = doc.y
        x = MARGIN
        for ci, cell in enumerate(cells):
            for li, ln in enumerate(cell):
                doc.pages[-1].append(
                    (x + 4, top - li * (size + 2.6), font, size, ln))
            x += widths[ci]
        doc.pages[-1].append(('RULE', MARGIN, top + size + 2,
                               PAGE_W - MARGIN))
        doc.y -= height
    doc.pages[-1].append(('RULE', MARGIN, doc.y + size + 2,
                           PAGE_W - MARGIN))
    doc.y -= 10


def build(md_path, pdf_path):
    lines = open(md_path, encoding='utf-8').read().splitlines()
    doc = Doc()
    i, first_h2 = 0, True
    while i < len(lines):
        raw = lines[i].rstrip()
        line = raw.strip()
        if not line:
            i += 1
            continue
        if line == '---':
            doc.rule()
            i += 1
            continue
        if line.startswith('```'):
            i += 1
            while i < len(lines) and not lines[i].startswith('```'):
                doc.line(ascii_only(lines[i]), font='Courier',
                         size=8.8, leading=12, x=MARGIN + 14)
                i += 1
            i += 1
            doc.y -= 7
            continue
        if line.startswith('|'):
            rows = []
            while i < len(lines) and lines[i].strip().startswith('|'):
                cells = [strip_inline(c) for c in
                         lines[i].strip().strip('|').split('|')]
                if not all(re.fullmatch(r':?-{2,}:?', c)
                           for c in cells):
                    rows.append(cells)
                i += 1
            render_table(doc, rows)
            continue
        if line.startswith('# '):
            doc.y -= 6
            for ln in wrap(strip_inline(line[2:]), 16.5, TEXT_W):
                doc.line(ln, font='Times-Bold', size=16.5,
                         leading=20, align='center')
            doc.y -= 4
            i += 1
            continue
        if line.startswith('## '):
            text = strip_inline(line[3:])
            if first_h2 and not re.match(r'^(Abstract|\d+\.)', text):
                for ln in wrap(text, 11.5, TEXT_W):
                    doc.line(ln, font='Times-Italic', size=11.5,
                             leading=15, align='center')
                doc.y -= 8
            else:
                doc.need(34)
                doc.y -= 8
                for ln in wrap(text, 12.5, TEXT_W):
                    doc.line(ln, font='Times-Bold', size=12.5,
                             leading=16)
                doc.y -= 3
            first_h2 = False
            i += 1
            continue
        if line.startswith('### '):
            doc.need(28)
            doc.y -= 5
            for ln in wrap(strip_inline(line[4:]), 11, TEXT_W):
                doc.line(ln, font='Times-Bold', size=11, leading=14)
            doc.y -= 2
            i += 1
            continue
        m = re.match(r'^(\d+)\.\s+(.*)', line)
        if m or line.startswith('- '):
            marker = (m.group(1) + '.') if m else '-'
            text = m.group(2) if m else line[2:]
            i += 1
            while i < len(lines) and lines[i].startswith('   ') \
                    and lines[i].strip():
                text += ' ' + lines[i].strip()
                i += 1
            wrapped = wrap(strip_inline(text), 10.5, TEXT_W - 24)
            for li, ln in enumerate(wrapped):
                doc.line((marker + ' ' if li == 0 else '   ') + ln,
                         x=MARGIN + 12)
            doc.y -= 3
            continue
        # Plain paragraph: gather continuation lines.
        text = line
        i += 1
        while i < len(lines) and lines[i].strip() and \
                not re.match(r'^(#|\||-|```|\d+\.\s)', lines[i].strip()):
            text += ' ' + lines[i].strip()
            i += 1
        doc.para(strip_inline(text))

    write_pdf(doc, pdf_path)
    return len(doc.pages)


def esc(s):
    return s.replace('\\', '\\\\').replace('(', '\\(') \
            .replace(')', '\\)')


def write_pdf(doc, pdf_path):
    fonts = {'Times-Roman': 'F1', 'Times-Bold': 'F2',
             'Times-Italic': 'F3', 'Courier': 'F4'}
    objects = []          # list of bytes, object i+1

    def add(body):
        objects.append(body if isinstance(body, bytes)
                       else body.encode('ascii'))
        return len(objects)

    # Placeholder order: 1 catalog, 2 pages, 3-6 fonts, then pages.
    add('')               # 1 catalog (filled below)
    add('')               # 2 pages (filled below)
    font_objs = {}
    for name in fonts:
        font_objs[name] = add(
            '<< /Type /Font /Subtype /Type1 /BaseFont /%s '
            '/Encoding /WinAnsiEncoding >>' % name)
    page_objs = []
    for pi, items in enumerate(doc.pages):
        stream = []
        for item in items:
            if item[0] == 'RULE':
                _, x1, y, x2 = item
                stream.append('0.5 w %.1f %.1f m %.1f %.1f l S'
                              % (x1, y, x2, y))
            else:
                x, y, font, size, text = item
                stream.append('BT /%s %.1f Tf %.1f %.1f Td (%s) Tj ET'
                              % (fonts[font], size, x, y, esc(text)))
        # Page number, centred at the foot.
        num = '- %d -' % (pi + 1)
        stream.append('BT /F1 9 Tf %.1f 44 Td (%s) Tj ET'
                      % ((PAGE_W - text_width(num, 9)) / 2, num))
        content = ('\n'.join(stream) + '\n').encode('ascii')
        content_obj = add(b'<< /Length %d >>\nstream\n' % len(content)
                          + content + b'endstream')
        res = ' '.join('/%s %d 0 R' % (fonts[n], font_objs[n])
                       for n in fonts)
        page_objs.append(add(
            '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 %d %d] '
            '/Resources << /Font << %s >> >> /Contents %d 0 R >>'
            % (PAGE_W, PAGE_H, res, content_obj)))
    objects[0] = b'<< /Type /Catalog /Pages 2 0 R >>'
    kids = ' '.join('%d 0 R' % n for n in page_objs)
    objects[1] = ('<< /Type /Pages /Kids [%s] /Count %d >>'
                  % (kids, len(page_objs))).encode('ascii')

    out = bytearray(b'%PDF-1.4\n')
    offsets = []
    for idx, body in enumerate(objects, 1):
        offsets.append(len(out))
        out += b'%d 0 obj\n' % idx + body + b'\nendobj\n'
    xref = len(out)
    out += b'xref\n0 %d\n' % (len(objects) + 1)
    out += b'0000000000 65535 f \n'
    for off in offsets:
        out += b'%010d 00000 n \n' % off
    out += (b'trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%d\n'
            b'%%%%EOF\n' % (len(objects) + 1, xref))
    assert all(b < 128 for b in out), 'PDF must stay ASCII-only'
    with open(pdf_path, 'wb') as fh:
        fh.write(out)


if __name__ == '__main__':
    src = sys.argv[1] if len(sys.argv) > 1 else \
        'UCUM-COMPOUND-PAPER-2026-12-21.md'
    dst = sys.argv[2] if len(sys.argv) > 2 else \
        'UCUM-COMPOUND-PAPER-2026-12-21.pdf'
    pages = build(src, dst)
    print('%s: %d pages' % (dst, pages))
