// Exact signed occupancy census for odd primes p <= 50000.
// Usage: node computations/signed-factorial-occupancy.js [limit]
"use strict";
const assert = require("node:assert/strict");
const limit = process.argv[2] === undefined ? 50000 : Number(process.argv[2]);
assert(Number.isInteger(limit) && limit >= 3 && limit <= 50000);
const composite = new Uint8Array(limit + 1);
for (let p = 2; p * p <= limit; p++) {
  if (!composite[p]) for (let m = p * p; m <= limit; m += p) composite[m] = 1;
}
const out = {
  limit, primes: 0, rows: 0, deficit: 0, forced: 0, adjusted: 0,
  short: 0, shortByGap: {}, target: []
};
for (let p = 3; p <= limit; p += 2) {
  if (composite[p]) continue;
  const p2 = p * p, last = new Map();
  let residue = 1, forced = 0;
  out.primes++;
  for (let n = 1; n < p; n++) {
    // The integer product is < p^3 < 2^53 throughout.
    residue = (residue * n) % p2;
    const key = Math.min(residue, p2 - residue), prior = last.get(key);
    if (prior !== undefined) {
      const h = n - prior;
      out.deficit++;
      if (h === 4 && (prior * prior + 5 * prior + 5) % p === 0) forced++;
      if (h <= Math.floor(Math.log(p))) {
        out.short++;
        out.shortByGap[h] = (out.shortByGap[h] || 0) + 1;
      }
    }
    last.set(key, n);
    if (n > 1 && key === 1) out.target.push([p, n, residue === 1 ? 1 : -1]);
    out.rows++;
  }
  // The excluded p=3,5 have no forced usable edge.
  assert.equal(forced, p > 5 && (p % 5 === 1 || p % 5 === 4) ? 2 : 0);
  out.forced += forced;
}
out.adjusted = out.deficit - out.forced;
console.log(JSON.stringify(out, null, 2));
