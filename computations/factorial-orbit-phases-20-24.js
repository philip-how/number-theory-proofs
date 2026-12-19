/* Exact finite check of the paired factorial phases in
   proofs/factorial-twentieth-and-twenty-fourth-orbit-phases.md.
   Run: node computations/factorial-orbit-phases-20-24.js */
const limit = 40000;
const composite = new Uint8Array(limit + 1);
for (let k = 2; k * k <= limit; k++) {
  if (!composite[k]) {
    for (let j = k * k; j <= limit; j += k) composite[j] = 1;
  }
}
const checked = { 20: 0, 24: 0 };
const pairedTame = [];
const pairedPositiveSquare = [];
for (let p = 3; p <= limit; p++) {
  if (composite[p]) continue;
  for (const [d, r, ca, cb, js] of [
    [20, 9, 1, 5, [1, 3]], [24, 11, 2, 3, [1, 5]],
  ]) {
    if (p % d !== r) continue;
    let a, b;
    for (let aa = 0; ca * aa * aa <= p; aa++) {
      const bb = Math.round(Math.sqrt((p - ca * aa * aa) / cb));
      if (ca * aa * aa + cb * bb * bb === p) {
        a = aa; b = bb; break;
      }
    }
    if (a === undefined) throw Error('Missing norm representation: ' + p);
    const anchor = j => {
      const k = d - ((j * r) % d); // r^-1 = r for these classes
      return (k * p + j) / d - 1;
    };
    const pairs = js.map(j => [anchor(j), anchor(j * r % d)]);
    const wanted = new Set(pairs.flat().flatMap(n => [n, p - 1 - n]));
    const f = new Map([[0, 1]]);
    const pp = p * p;
    let fac = 1;
    // Multiplication stays below p^3 < 2^53 and is exact in Number.
    for (let n = 1; n < p; n++) {
      fac = fac * n % pp;
      if (wanted.has(n)) f.set(n, fac);
    }
    for (const [n1, n2] of pairs) {
      const v = ((f.get(n1) % p) * (f.get(n2) % p)) % p;
      const sq = v * v % p;
      const z = (d === 20 ? 4 : 8) * a * a % p;
      if (sq !== p - z && (d !== 20 || sq !== z)) {
        throw Error(JSON.stringify({ p, d, n1, n2, a, b, sq, z }));
      }
      const isUnit = (n, m) => f.get(n) % m === 1 || f.get(n) % m === m - 1;
      if (isUnit(n1, p) && isUnit(n2, p)) pairedTame.push([d, p, n1, n2]);
      for (const n of new Set([n1, p - 1 - n1])) {
        for (const m of new Set([n2, p - 1 - n2])) {
          if (n > 0 && m > 0 && isUnit(n, pp) && isUnit(m, pp)) {
            pairedPositiveSquare.push([d, p, n, m]);
          }
        }
      }
    }
    checked[d]++;
  }
}
if (checked[20] !== 520 || checked[24] !== 525 ||
    JSON.stringify(pairedTame) !== '[[24,11,5,10]]' ||
    pairedPositiveSquare.length !== 0) {
  throw Error(JSON.stringify({ checked, pairedTame, pairedPositiveSquare }));
}
console.log(JSON.stringify({ limit, checked, pairedTame, pairedPositiveSquare }, null, 2));
