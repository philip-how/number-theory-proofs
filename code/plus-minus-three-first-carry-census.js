const B = 400_000_000, block = 20_000_000;
const base = [], small = new Uint8Array(Math.floor(Math.sqrt(B)) + 1);
for (let u = 3; u < small.length; u += 2) if (!small[u]) {
  base.push(u);
  for (let v = u * u; v < small.length; v += 2 * u) small[v] = 1;
}
function power(a, e, m) {
  let z = 1n;
  for (; e; e = Math.floor(e / 2)) {
    if (e % 2) z = z * a % m;
    a = a * a % m;
  }
  return z;
}
function inverse(a, p) {
  let b = p, x = 1n, y = 0n;
  while (b) {
    const c = a / b;
    [a, b] = [b, a - c * b];
    [x, y] = [y, x - c * y];
  }
  if (a !== 1n) throw new Error("nonunit");
  return (x % p + p) % p;
}
function prime(n) {
  if (n < 2 || n % 2 === 0) return n === 2;
  for (let d = 3; d * d <= n; d += 2) if (n % d === 0) return false;
  return true;
}
let checked = 0;
const W2 = [], common = [], hits = [];
for (let lo = 0; lo < B; lo += block) {
  const hi = Math.min(B, lo + block);
  const sieve = new Uint8Array((hi - lo) / 2);
  for (const p of base) {
    if (p * p >= hi) break;
    let first = Math.max(p * p, p * Math.ceil((lo + 1) / p));
    if (first % 2 === 0) first += p;
    for (let v = first; v < hi; v += 2 * p) sieve[(v - lo - 1) / 2] = 1;
  }
  for (let t = lo + 1; t < hi; t += 2) {
    if (t < 5 || sieve[(t - lo - 1) / 2]) continue;
    ++checked;
    const p = BigInt(t), m = p * p;
    const q2 = (power(2n, t - 1, m) - 1n) / p;
    const q3 = (power(3n, t - 1, m) - 1n) / p;
    if (q2 === 0n) {
      W2.push(t);
      if (q3 === 0n) common.push(t);
      continue;
    }
    const w = Number(q3 * inverse(q2, p) % p);
    let tame = Number(power(2n, w, p));
    for (let j = 0; j <= 2; ++j) {
      const n = w + j * t;
      if (n > 0 && (tame === 3 || tame === t - 3)) {
        const sign = tame === 3 ? -3 : +3;
        const target = sign === -3 ? 3n : m - 3n;
        if (power(2n, n, m) !== target) throw new Error("inconsistent lift");
        hits.push([sign, j, n, t, prime(n)]);
      }
      tame *= 2;
      if (tame >= t) tame -= t;
    }
  }
}
console.log(JSON.stringify({checked, W2, common, hits}, null, 2));
