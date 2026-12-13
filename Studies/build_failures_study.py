#!/usr/bin/env python3
"""Build STEWARD-FAILURES-STUDY-2026-12-13.pdf from FAILURES-STUDY-2026-12-13.md.

House style follows build_cuneiform_paper.py (LETTER, serif, centered
title, ruled tables), Liberation Serif so diacritics render; falls
back to reportlab Times. The markdown beside this script is the full
text source; this script renders it (headings, paragraphs, tables,
lists). Edit the markdown, re-run, and the PDF follows.

Run: python3 build_failures_study.py [output.pdf]
Requires: reportlab.
"""
import os
import re
import sys
from xml.sax.saxutils import escape

from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_JUSTIFY
from reportlab.lib.pagesizes import LETTER
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import inch
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import (Paragraph, SimpleDocTemplate, Spacer,
                                Table, TableStyle)

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, 'FAILURES-STUDY-2026-12-13.md')
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
    HERE, 'STEWARD-FAILURES-STUDY-2026-12-13.pdf')

FONT_DIR = '/usr/share/fonts/truetype/liberation'
FACES = {
    'Serif': 'LiberationSerif-Regular.ttf',
    'Serif-Bold': 'LiberationSerif-Bold.ttf',
    'Serif-Italic': 'LiberationSerif-Italic.ttf',
    'Serif-BoldItalic': 'LiberationSerif-BoldItalic.ttf',
}
if all(os.path.exists(os.path.join(FONT_DIR, f)) for f in FACES.values()):
    for name, fname in FACES.items():
        pdfmetrics.registerFont(TTFont(name, os.path.join(FONT_DIR, fname)))
    pdfmetrics.registerFontFamily(
        'Serif', normal='Serif', bold='Serif-Bold',
        italic='Serif-Italic', boldItalic='Serif-BoldItalic')
    SERIF, BOLD, ITALIC = 'Serif', 'Serif-Bold', 'Serif-Italic'
else:
    SERIF, BOLD, ITALIC = 'Times-Roman', 'Times-Bold', 'Times-Italic'

title = ParagraphStyle('t', fontName=BOLD, fontSize=25, leading=30,
                       alignment=TA_CENTER)
sub = ParagraphStyle('s', fontName=ITALIC, fontSize=13, leading=17,
                     alignment=TA_CENTER,
                     textColor=colors.HexColor('#444444'))
h = ParagraphStyle('h', fontName=BOLD, fontSize=15, leading=19,
                   spaceBefore=16, spaceAfter=6)
h2 = ParagraphStyle('h2', fontName=BOLD, fontSize=12.5, leading=16,
                    spaceBefore=12, spaceAfter=4)
b = ParagraphStyle('b', fontName=SERIF, fontSize=11.5, leading=16.5,
                   alignment=TA_JUSTIFY, spaceAfter=8)
c = ParagraphStyle('c', parent=b, alignment=TA_CENTER)
cell = ParagraphStyle('cell', fontName=SERIF, fontSize=10, leading=13)
cellb = ParagraphStyle('cellb', parent=cell, fontName=BOLD)


def inline(text):
    text = escape(text)
    text = re.sub(r'\*\*(.+?)\*\*', r'<b>\1</b>', text)
    text = re.sub(r'(?<!\*)\*([^*]+?)\*(?!\*)', r'<i>\1</i>', text)
    text = re.sub(r'`([^`]+?)`', r'<i>\1</i>', text)
    return text


def make_table(rows):
    ncol = max(len(r) for r in rows)
    widths = [6.5 * inch / ncol] * ncol
    if ncol == 3:
        widths = [1.6 * inch, 2.2 * inch, 2.7 * inch]
    if ncol == 2:
        widths = [2.6 * inch, 3.9 * inch]
    data = []
    for i, r in enumerate(rows):
        style = cellb if i == 0 else cell
        data.append([Paragraph(inline(x.strip()), style) for x in r])
    t = Table(data, colWidths=widths, repeatRows=1)
    t.setStyle(TableStyle([
        ('LINEBELOW', (0, 0), (-1, 0), 0.8, colors.black),
        ('LINEBELOW', (0, -1), (-1, -1), 0.8, colors.black),
        ('VALIGN', (0, 0), (-1, -1), 'TOP'),
        ('TOPPADDING', (0, 0), (-1, -1), 4),
        ('BOTTOMPADDING', (0, 0), (-1, -1), 4),
        ('LEFTPADDING', (0, 0), (-1, -1), 4),
        ('RIGHTPADDING', (0, 0), (-1, -1), 4),
    ]))
    return t


def parse(md):
    story = []
    lines = md.split('\n')
    i = 0
    seen_title = False
    while i < len(lines):
        line = lines[i].rstrip()
        if not line.strip():
            i += 1
            continue
        if line.startswith('|'):
            rows = []
            while i < len(lines) and lines[i].strip().startswith('|'):
                cells = [x for x in lines[i].strip().strip('|').split('|')]
                if not all(re.fullmatch(r'[\s:\-]+', x) for x in cells):
                    rows.append(cells)
                i += 1
            story.append(make_table(rows))
            story.append(Spacer(1, 8))
            continue
        if line.startswith('# '):
            story.append(Paragraph(inline(line[2:]), title))
            story.append(Spacer(1, 6))
            seen_title = True
            i += 1
            continue
        if line.startswith('## '):
            style = sub if not seen_title or 'Calibration' in line else h
            story.append(Paragraph(inline(line[3:]), style))
            i += 1
            continue
        if line.startswith('### '):
            story.append(Paragraph(inline(line[4:]), h2))
            i += 1
            continue
        # paragraph / list item: gather wrapped lines
        buf = [line.strip()]
        i += 1
        while i < len(lines) and lines[i].strip() and not re.match(
                r'^(#|\||- |\d+\. )', lines[i].strip()):
            buf.append(lines[i].strip())
            i += 1
        text = ' '.join(buf)
        if text.startswith('- '):
            story.append(Paragraph(inline(text[2:]), b,
                                   bulletText='•'))
        elif re.match(r'^\d+\. ', text):
            num, rest = text.split('. ', 1)
            story.append(Paragraph(inline(rest), b,
                                   bulletText=num + '.'))
        elif text.startswith('*') and text.endswith('*'):
            story.append(Paragraph(inline(text), c))
        else:
            story.append(Paragraph(inline(text), b))
    return story


def footer(canvas, doc):
    canvas.saveState()
    canvas.setFont(SERIF, 9)
    canvas.setFillColor(colors.HexColor('#555555'))
    canvas.drawCentredString(
        LETTER[0] / 2, 0.55 * inch,
        'Steward Counting — A Study of the Failures — '
        'failures beside passes — page %d' % doc.page)
    canvas.restoreState()


def main():
    md = open(SRC, encoding='utf-8').read()
    doc = SimpleDocTemplate(OUT, pagesize=LETTER,
                            leftMargin=inch, rightMargin=inch,
                            topMargin=0.9 * inch, bottomMargin=0.9 * inch,
                            title='Steward Counting — A Study of the Failures',
                            author='David Fox / Opera Numerorum — Beacon')
    doc.build(parse(md), onFirstPage=footer, onLaterPages=footer)
    print('wrote', OUT, os.path.getsize(OUT), 'bytes')


if __name__ == '__main__':
    main()
