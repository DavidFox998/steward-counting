// Belt test 3 scorer: ucum-lhc convertUnitTo(A, 1, B) per essence atom pair.
// Usage: NODE_PATH=<dir containing @lhncbc/ucum-lhc> node belt_test3_lhc.js pairs.json lhc.json
// Scored with @lhncbc/ucum-lhc 8.0.1 (Dec 26 comparison install).
const fs = require('fs');
const { UcumLhcUtils } = require('@lhncbc/ucum-lhc');
const U = UcumLhcUtils.getInstance();
const { pairs } = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
const out = pairs.map(p => {
  try {
    const r = U.convertUnitTo(p.from, 1, p.to);
    return { from: p.from, to: p.to, status: r.status,
             toVal: r.toVal === undefined ? null : r.toVal, msg: r.msg };
  } catch (e) {
    return { from: p.from, to: p.to, status: 'error', toVal: null,
             msg: [String(e)] };
  }
});
fs.writeFileSync(process.argv[3], JSON.stringify(out, null, 1));
console.log('done', out.length,
            'admitted', out.filter(r => r.status === 'succeeded').length);
