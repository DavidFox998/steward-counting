import json, hashlib

# Token map for the steward count of Pasterski (2021).
# Built from census.json — the exact token lists produced by census.py
# (the census tokenizer and unit segmentation). This script tokenizes
# nothing itself; it only assigns coordinates to the census tokens.
# Chunking is the Lean census chunking of gen_lean.py: per unit, in
# reading order, chunks of 50 named <unit>_c<n> in PasterskiLectures.lean.
c = json.load(open('census.json', encoding='utf-8'))
units = c['units']; rep = c['report']
order = ['front', 'sec1', 'sec2', 'sec3', 'sec4', 'sec5', 'ack', 'refs']
names = {'front': 'front matter (title, author, abstract, contents)',
 'sec1': '1 Introduction',
 'sec2': '2 Kinematics of Scattering',
 'sec3': '3 Symmetry Enhancements',
 'sec4': '4 The Holographic Map',
 'sec5': '5 Literature Guide',
 'ack': 'Acknowledgements',
 'refs': 'References'}
CH = 50
pdf_sha = hashlib.sha256(open('pasterski-lectures-celestial-amplitudes.pdf', 'rb').read()).hexdigest()

entries = []
unit_meta = []
gchunk = 0
for u in order:
    ts = units[u]
    nch = (len(ts) + CH - 1) // CH
    unit_meta.append({'unit': u, 'name': names[u], 'count': len(ts), 'chunks': nch,
                      'first': ts[0], 'last': ts[-1]})
    for j, t in enumerate(ts):
        chunk_in_unit = j // CH + 1
        if j % CH == 0:
            gchunk += 1
        entries.append({
            'i': len(entries) + 1,
            'token': t,
            'unit': u,
            'unit_name': names[u],
            'unit_index': j + 1,
            'chunk': chunk_in_unit,
            'chunk_global': gchunk,
            'chunk_name': '%s_c%d' % (u, chunk_in_unit),
        })

total = len(entries)
distinct = len({e['token'] for e in entries})
assert total == rep['TOTAL']['count'], (total, rep['TOTAL']['count'])
assert distinct == rep['TOTAL']['distinct'], (distinct, rep['TOTAL']['distinct'])
assert gchunk == sum(m['chunks'] for m in unit_meta)
for m in unit_meta:
    assert m['count'] == rep[m['unit']]['count'], m['unit']

doc = {
 'source': 'Sabrina Pasterski, "Lectures on Celestial Amplitudes", European Physical Journal C 81 (2021) 1062, arXiv:2108.04801v1 [hep-th]',
 'pdf_sha256': pdf_sha,
 'reading': ('Text extracted from the arXiv PDF in reading order (pdftotext); a hyphen at end of line '
             'before a lowercase letter joins the split word; a token is a maximal run of Unicode letters '
             'or digits, case-sensitive; every other character is a separator. Tokenization and unit '
             'segmentation are exactly those of census.py / census.json; chunking is exactly that of '
             'gen_lean.py / PasterskiLectures.lean.'),
 'counts': {'tokens': total, 'chunks': gchunk, 'chunk_size': CH, 'distinct': distinct},
 'units': unit_meta,
 'fields': ('i = global index, 1-based, reading order; token = the token string; unit / unit_name = the '
            'census unit; unit_index = index within the unit, 1-based; chunk = chunk number within the '
            'unit, 1-based (the Lean census chunk <unit>_c<chunk>); chunk_global = chunk number across '
            'the whole paper, 1-based; chunk_name = the chunk definition name in PasterskiLectures.lean.'),
 'tokens': entries,
}
json.dump(doc, open('token-map.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

with open('token-map.tsv', 'w', encoding='utf-8') as f:
    f.write('index\ttoken\tunit\tunit_name\tunit_index\tchunk\tchunk_global\tchunk_name\n')
    for e in entries:
        f.write('%d\t%s\t%s\t%s\t%d\t%d\t%d\t%s\n' % (
            e['i'], e['token'], e['unit'], e['unit_name'], e['unit_index'],
            e['chunk'], e['chunk_global'], e['chunk_name']))
print('entries:', total, 'chunks:', gchunk, 'distinct:', distinct)
