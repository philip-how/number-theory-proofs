'use strict';

// For each signed shift |c| <= 100000, test every reduced prime-exponent
// class modulo 30 for a recurring ordinary square witness p <= 277.
const N = 100000, P = 277, M = 30;
function gcd(a, b) {
  while (b) [a, b] = [b, a % b];
  return a;
}
function modpow(a, e, m) {
  let y = 1;
  while (e) {
    if (e % 2) y = y * a % m;
    a = a * a % m;
    e = Math.floor(e / 2);
  }
  return y;
}
function prime(p) {
  for (let a = 2; a * a <= p; ++a) if (p % a === 0) return false;
  return p > 1;
}
const classes = Array.from({length: M}, (_, j) => j).filter(j => gcd(j, M) === 1);
const full = (1 << classes.length) - 1;
const seen = new Uint16Array(2 * N + 1);
let open = Array.from({length: 2 * N + 1}, (_, i) => i - N);
let last = null;
for (let p = 3; p <= P; p += 2) {
  const q = p * p;
  if (!prime(p) || M % p === 0 || modpow(2, p - 1, q) === 1) continue;
  let d = 1;
  for (let t = 2; t !== 1; t = 2 * t % p) ++d;
  const g = gcd(d, M), base = modpow(2, p, q);
  const mask = new Uint16Array(p), teich = new Uint32Array(p);
  for (let a = 0, t = 1, z = 1; a < d; ++a, t = 2 * t % p, z = z * base % q) {
    if (gcd(a, d) !== 1) continue;
    teich[t] = z;
    for (let j = 0; j < classes.length; ++j) {
      if ((a - classes[j]) % g === 0) mask[t] |= 1 << j;
    }
  }
  open = open.filter(c => {
    const u = ((-c % q) + q) % q, t = u % p;
    if (u !== teich[t]) seen[c + N] |= mask[t];
    if (seen[c + N] !== full) return true;
    last = [c, p];
    return false;
  });
}
if (JSON.stringify(open) !== '[-1,0,1]') throw new Error(JSON.stringify(open));
if (!open.every(c => seen[c + N] === 0)) throw new Error('Unexpected exceptional mask');
console.log(JSON.stringify({range: [-N, N], P, M, classes, open, last}));
