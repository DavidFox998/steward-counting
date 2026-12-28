// Belt test 2 scorer: ucum-lhc convertUnitTo(A, 1, B) for each pair.
// Usage: node belt_test2_lhc.js pairs.json lhc.json
// Requires @lhncbc/ucum-lhc (8.0.1 at scoring time) resolvable by node.
const fs = require('fs');
const { UcumLhcUtils } = require('@lhncbc/ucum-lhc');
const U = UcumLhcUtils.getInstance();
const { pairs } = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
const out = pairs.map(([from, to]) => {
  try {
    const r = U.convertUnitTo(from, 1, to);
    return { from, to, status: r.status,
             toVal: r.toVal === undefined ? null : r.toVal, msg: r.msg };
  } catch (e) {
    return { from, to, status: 'error', toVal: null, msg: [String(e)] };
  }
});
fs.writeFileSync(process.argv[3], JSON.stringify(out, null, 1));
console.log('done', out.length,
            'admitted', out.filter(r => r.status === 'succeeded').length);
