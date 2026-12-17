// Exact modular checks for proofs/cyclotomic-intrinsic-lift-tower.md.
// Run with Node.js: node code/cyclotomic-intrinsic-lift-tower.js

"use strict";

function mod(x, m) {
  return (x % m + m) % m;
}
function power(x, n, m) {
  let result = 1n;
  for (; n; n >>= 1n, x = mod(x * x, m)) {
    if (n & 1n) result = mod(result * x, m);
  }
  return result;
}
function inverse(x, m) {
  let [r, s, u, v] = [m, mod(x, m), 0n, 1n];
  while (s !== 0n) {
    const q = r / s;
    [r, s, u, v] = [s, r - q * s, v, u - q * v];
  }
  if (r !== 1n) throw new Error("expected a unit");
  return mod(u, m);
}
function valuation(x, p) {
  if (x === 0n) throw new Error("insufficient precision for valuation");
  let n = 0n;
  while (x % p === 0n) { x /= p; n++; }
  return n;
}
function primeFactors(n) {
  const factors = [];
  for (let q = 2n; q * q <= n; q++) {
    if (n % q === 0n) {
      factors.push(q);
      while (n % q === 0n) n /= q;
    }
  }
  if (n > 1n) factors.push(n);
  return factors;
}
function divisorsWithMobius(d) {
  const pairs = [[d, 1]];
  for (const q of primeFactors(d)) {
    for (const [m, mu] of [...pairs]) pairs.push([m / q, -mu]);
  }
  return pairs;
}
function order(a, p) {
  let d = p - 1n;
  for (const q of primeFactors(d))
    while (d % q === 0n && power(a, d / q, p) === 1n) d /= q;
  return d;
}
function towerDifference(a, p, d, k, h) {
  const pairs = divisorsWithMobius(d);
  const phi = primeFactors(d).reduce((n, q) => n / q * (q - 1n), d);
  const t = k + h - 1n, guard = p ** t;
  const m = p ** (2n * (k + h) + 6n), large = m * guard;
  const q = p ** (h - 1n), x = power(a, q, large), y = power(x, p, large);
  let layer = 1n;
  for (const [v, mu] of pairs) {
    let top = mod(power(y, v, large) - 1n, large);
    let bottom = mod(power(x, v, large) - 1n, large);
    if (v === d) {
      if (top % guard !== 0n || bottom % guard !== 0n) throw new Error("lost guard");
      top /= guard; bottom /= guard;
    }
    const ratio = mod(top * inverse(bottom, m), m);
    layer = mod(layer * (mu === 1 ? ratio : inverse(ratio, m)), m);
  }
  const center = power(a, q * (p - 1n) * phi / 2n, m);
  return valuation(mod(layer - p * center, m), p);
}

const a = 2n;
for (const p of [5n, 17n, 257n, 1093n, 3511n, 330569n]) {
  if (primeFactors(p).length !== 1 || primeFactors(p)[0] !== p) throw new Error("not prime");
  const d = order(a, p), probe = p ** 8n;
  const k = valuation(mod(power(a, d, probe) - 1n, probe), p);
  const zeta = power(a, p ** 7n, probe);
  let slope = 0n;
  for (const [v, mu] of divisorsWithMobius(d)) {
    if (v === d) continue;
    const z = power(zeta, v, probe);
    slope = mod(slope + BigInt(mu) * v * (z + 1n) * inverse(z - 1n, probe), probe);
  }
  const dyadic = (d & (d - 1n)) === 0n;
  const sigma = dyadic ? null : valuation(slope, p);
  const results = [];
  for (let h = 1n; h <= 6n; h++) {
    const actual = towerDifference(a, p, d, k, h);
    const expected = dyadic ? 2n * k + 2n * h - 1n :
      k + h - 1n > sigma ? k + h + sigma : null;
    if (expected !== null && actual !== expected) throw new Error("unexpected valuation");
    results.push(actual.toString());
  }
  console.log("p=" + p + " d=" + d + " k=" + k + " sigma=" + (sigma ?? "dyadic") +
    " depth differences=" + results.join(", "));
}
