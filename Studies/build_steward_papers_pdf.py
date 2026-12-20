#!/usr/bin/env python3
"""Build PDFs from the two Steward papers (markdown subset -> reportlab)."""
import html, os, re, sys
from reportlab.lib.pagesizes import LETTER
from reportlab.lib.units import inch
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.enums import TA_JUSTIFY, TA_CENTER
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, HRFlowable, KeepTogether
from reportlab.lib import colors

HERE = os.path.dirname(os.path.abspath(__file__))

def inline(s):
    codes = []
    def stash(m):
        codes.append(html.escape(m.group(1)))
        return f'\x00{len(codes)-1}\x00'
    s = re.sub(r'`([^`]+?)`', stash, s)
    s = html.escape(s)
    s = re.sub(r'\*\*(.+?)\*\*', lambda m: '<b>' + m.group(1).replace('*', '') + '</b>', s)
    s = re.sub(r'(?<!\*)\*([^*\n]+?)\*(?!\*)', r'<i>\1</i>', s)
    s = re.sub(r'\x00(\d+)\x00', lambda m: f'<font face="Courier" size="8.5">{codes[int(m.group(1))]}</font>', s)
    return s

STYLES = {
 'title': ParagraphStyle('title', fontName='Times-Bold', fontSize=17, leading=21, alignment=TA_CENTER, spaceAfter=6),
 'subtitle': ParagraphStyle('subtitle', fontName='Times-Italic', fontSize=11.5, leading=15, alignment=TA_CENTER, spaceAfter=10),
 'h2': ParagraphStyle('h2', fontName='Times-Bold', fontSize=13, leading=16, spaceBefore=14, spaceAfter=6),
 'body': ParagraphStyle('body', fontName='Times-Roman', fontSize=10.5, leading=14.5, alignment=TA_JUSTIFY, spaceAfter=7),
 'bullet': ParagraphStyle('bullet', parent=None, fontName='Times-Roman', fontSize=10.5, leading=14.5, alignment=TA_JUSTIFY, leftIndent=18, firstLineIndent=0, bulletIndent=6, spaceAfter=4),
 'cell': ParagraphStyle('cell', fontName='Times-Roman', fontSize=8.6, leading=11),
 'cellh': ParagraphStyle('cellh', fontName='Times-Bold', fontSize=8.6, leading=11),
 'meta': ParagraphStyle('meta', fontName='Times-Roman', fontSize=10, leading=14, alignment=TA_CENTER, spaceAfter=4),
}

def build(md_path, pdf_path):
    lines = open(md_path, encoding='utf-8').read().splitlines()
    story, i, first_h1 = [], 0, True
    while i < len(lines):
        line = lines[i].rstrip()
        if not line.strip():
            i += 1; continue
        if line.strip() == '---':
            story.append(HRFlowable(width='100%', thickness=0.6, spaceBefore=6, spaceAfter=10)); i += 1; continue
        if line.startswith('|'):
            rows = []
            while i < len(lines) and lines[i].startswith('|'):
                cells = [c.strip() for c in lines[i].strip().strip('|').split('|')]
                if not all(re.fullmatch(r':?-{2,}:?', c) for c in cells):
                    rows.append(cells)
                i += 1
            ncol = max(len(r) for r in rows)
            data = [[Paragraph(inline(c), STYLES['cellh'] if ri == 0 else STYLES['cell']) for c in r + ['']*(ncol-len(r))] for ri, r in enumerate(rows)]
            width = 6.5*inch
            t = Table(data, colWidths=[width/ncol]*ncol, repeatRows=1)
            t.setStyle(TableStyle([
                ('GRID', (0,0), (-1,-1), 0.4, colors.HexColor('#999999')),
                ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#eeeeee')),
                ('VALIGN', (0,0), (-1,-1), 'TOP'),
                ('TOPPADDING', (0,0), (-1,-1), 3), ('BOTTOMPADDING', (0,0), (-1,-1), 3),
                ('LEFTPADDING', (0,0), (-1,-1), 4), ('RIGHTPADDING', (0,0), (-1,-1), 4),
            ]))
            story.append(t); story.append(Spacer(1, 8)); continue
        if line.startswith('# '):
            story.append(Paragraph(inline(line[2:]), STYLES['title'])); i += 1; continue
        if line.startswith('## '):
            txt = line[3:]
            style = 'subtitle' if first_h1 and not re.match(r'^(Abstract|\d+\.)', txt) else 'h2'
            story.append(Paragraph(inline(txt), STYLES[style])); i += 1; continue
        if re.match(r'^\d+\.\s', line) or line.startswith('- '):
            items = []
            while i < len(lines) and (re.match(r'^\d+\.\s', lines[i]) or lines[i].startswith('- ')):
                txt = re.sub(r'^(\d+\.|-)\s+', '', lines[i])
                i += 1
                while i < len(lines) and lines[i].startswith('   ') and lines[i].strip():
                    txt += ' ' + lines[i].strip(); i += 1
                items.append(txt)
            for n, txt in enumerate(items, 1):
                story.append(Paragraph(inline(txt), STYLES['bullet'], bulletText=f'{n}.'))
            story.append(Spacer(1, 4)); continue
        # paragraph: gather until blank / heading / table / list
        buf = [line]; i += 1
        while i < len(lines) and lines[i].strip() and not lines[i].startswith(('#', '|', '- ')) and not re.match(r'^\d+\.\s', lines[i]) and lines[i].strip() != '---':
            buf.append(lines[i].strip()); i += 1
        txt = ' '.join(buf)
        style = 'meta' if txt.startswith('**David Fox') or txt.startswith('20 December') or txt.startswith('Source repository') or txt.startswith('Related minted') or txt.startswith('at inventory') else 'body'
        story.append(Paragraph(inline(txt), STYLES[style]))
    def footer(canvas, doc):
        canvas.saveState(); canvas.setFont('Times-Roman', 8.5)
        canvas.drawCentredString(LETTER[0]/2, 0.55*inch, f'Steward Counting — draft 2026-12-20, not yet minted · p. {doc.page}')
        canvas.restoreState()
    SimpleDocTemplate(pdf_path, pagesize=LETTER, leftMargin=inch, rightMargin=inch, topMargin=0.85*inch, bottomMargin=0.8*inch,
                      title=os.path.basename(md_path), author='David Fox (Opera Numerorum), with Beacon (AI agent, disclosed)').build(story, onFirstPage=footer, onLaterPages=footer)
    print('built', pdf_path)

if __name__ == '__main__':
    for name in ['SAINTS-SERIES-PAPER-2026-12-20', 'LORDS-PRAYER-PAPER-2026-12-20']:
        build(os.path.join(HERE, name + '.md'), os.path.join(HERE, name + '.pdf'))
