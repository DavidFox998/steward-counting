import json
c = json.load(open('census.json'))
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
def lean_list(ts):
    return '[' + ', '.join('"%s"' % t.replace('\\', '\\\\').replace('"', '\\"') for t in ts) + ']'
out = []
out.append('''/-
  STEWARD COUNT - Pasterski (2021), counted in Lean 4.

  Source: Sabrina Pasterski, "Lectures on Celestial Amplitudes",
  European Physical Journal C 81 (2021) 1062, arXiv:2108.04801v1
  [hep-th] 10 Aug 2021. Lecture notes for the 2021 SAGEX PhD School in
  Amplitudes, University of Copenhagen. These are Pasterski's lectures
  on celestial holography: the manifestation of asymptotic symmetries
  via soft theorems, their organization into currents in a celestial
  CFT, and the holographic dictionary. arXiv PDF sha256:
  f85e4ffe0cc299ebd00dc06cb6171c52d5ffca9232abfb24663c75119f8f1f87

  Reading (pinned): text extracted from the arXiv PDF in reading order
  (pdftotext); a hyphen at end of line before a lowercase letter joins
  the split word; a TOKEN is a maximal run of Unicode letters or
  digits, case-sensitive; every other character is a separator. Units:
  the front matter, sections 1-5 (each unit begins at the line carrying
  its section number, the title following), the Acknowledgements, and
  the References.

  The counted objects are the token lists below, held in chunks of 50.
  Every chunk carries its length and its first and last token as
  theorems; every unit count is proved from its chunks; the paper
  count from its units. Units with more than 25 chunks group their
  chunks in blocks of 25 for the count proof (an elaboration-memory
  measure only; the counted objects are unchanged). Each proof is
  checked by the Lean kernel: it either checks, or the build refuses.
  A stranger recounts by re-applying the reading above to the pinned
  PDF and comparing, not by trusting this file.

  Toolchain: Lean 4.12.0, core only, no imports, no sorry, no
  native_decide.
-/
''')
chunk_names = {}
for u in order:
    ts = units[u]
    chunks = [ts[i:i + CH] for i in range(0, len(ts), CH)]
    chunk_names[u] = []
    out.append('-- %s (%d tokens, %d chunks)' % (names[u], len(ts), len(chunks)))
    for j, ch in enumerate(chunks):
        cn = '%s_c%d' % (u, j + 1)
        chunk_names[u].append(cn)
        out.append('def %s : List String := %s' % (cn, lean_list(ch)))
        out.append('theorem %s_len : %s.length = %d := rfl' % (cn, cn, len(ch)))
        out.append('theorem %s_first : %s.head? = some "%s" := rfl' % (cn, cn, ch[0].replace('\\', '\\\\').replace('"', '\\"')))
        out.append('theorem %s_last : %s.getLast? = some "%s" := rfl' % (cn, cn, ch[-1].replace('\\', '\\\\').replace('"', '\\"')))
    cns = chunk_names[u]
    if len(cns) <= 25:
        out.append('def %s : List String := %s' % (u, ' ++ '.join(cns)))
        simp_args = ', '.join(['%s' % u, 'List.length_append'] + ['%s_len' % cn for cn in cns])
        out.append('theorem %s_count : %s.length = %d := by simp only [%s]' % (u, u, rep[u]['count'], simp_args))
    else:
        blocks = [cns[i:i + 25] for i in range(0, len(cns), 25)]
        block_chunks = [chunks[i:i + 25] for i in range(0, len(chunks), 25)]
        block_names = []
        for bi, blk in enumerate(blocks):
            bn = '%s_b%d' % (u, bi + 1)
            block_names.append(bn)
            out.append('def %s : List String := %s' % (bn, ' ++ '.join(blk)))
            simp_args = ', '.join(['%s' % bn, 'List.length_append'] + ['%s_len' % cn for cn in blk])
            blen = sum(len(c) for c in block_chunks[bi])
            out.append('theorem %s_len : %s.length = %d := by simp only [%s]' % (bn, bn, blen, simp_args))
        out.append('def %s : List String := %s' % (u, ' ++ '.join(block_names)))
        simp_args = ', '.join(['%s' % u, 'List.length_append'] + ['%s_len' % bn for bn in block_names])
        out.append('theorem %s_count : %s.length = %d := by simp only [%s]' % (u, u, rep[u]['count'], simp_args))
    out.append('')
haves = '\n'.join('  have h%d := %s_count' % (k + 1, u) for k, u in enumerate(order))
out.append('theorem paper_count : %s = %d := by\n%s\n  omega' % (
    ' + '.join('%s.length' % u for u in order), rep['TOTAL']['count'], haves))
open('PasterskiLectures.lean', 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print('written; chunks:', sum(len(v) for v in chunk_names.values()))
