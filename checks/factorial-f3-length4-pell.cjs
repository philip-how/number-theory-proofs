// Exact finite certificate for length-four type F3 intervals.
// All N <= 10^500 and all possible a<N (the proof note bounds a<11000).
// No dependencies; run with Node.js. All Pell arithmetic is BigInt.
"use strict";
const assert = require("node:assert/strict");

const A_MAX = 11000;
const N_MAX = 10n ** 500n;
const U_MAX = N_MAX*N_MAX + 5n*N_MAX + 5n;

function isqrt(n) {
  if (n < 0n) throw new Error("negative square root");
  if (n < 2n) return n;
  let z = 1n << BigInt((n.toString(2).length + 1) >> 1);
  for (;;) {
    const w = (z + n/z) >> 1n;
    if (w >= z) return z;
    z = w;
  }
}

const spf = new Uint32Array(A_MAX + 1);
for (let p = 2; p <= A_MAX; ++p) {
  if (!spf[p]) {
    for (let j = p; j <= A_MAX; j += p) if (!spf[j]) spf[j] = p;
  }
}

const active = new Set();
const seen = new Set();
let D = 1n;
let eligible = 0, pellCount = 0, cfSteps = 0, powers = 0, maxSteps = 0;
const solutions = [];

for (let a = 1; a <= A_MAX; ++a) {
  // Toggle each prime once per multiplicity in a to obtain sf(a!).
  let z = a;
  while (z > 1) {
    const p = spf[z];
    assert(p >= 2);
    if (active.has(p)) {
      active.delete(p);
      D /= BigInt(p);
    } else {
      active.add(p);
      D *= BigInt(p);
    }
    z /= p;
  }
  const key = D.toString();
  if (seen.has(key)) continue; // the first a is the smallest possible.
  seen.add(key);
  if (D === 1n || D > U_MAX*U_MAX - 1n) continue;
  ++eligible;

  const a0 = isqrt(D);
  assert(a0*a0 < D && (a0+1n)*(a0+1n) > D);
  let m = 0n, d = 1n, aa = a0;
  let h0 = 0n, h1 = 1n, j0 = 1n, j1 = 0n;
  let fund = null, steps = 0;
  for (;;) {
    const h = aa*h1 + h0, j = aa*j1 + j0;
    ++steps;
    if (h > U_MAX) break; // all later convergent numerators are larger.

    const mNext = d*aa - m;
    const dNext = (D - mNext*mNext) / d;
    // For sqrt(D) convergents, p_i^2-D q_i^2=(-1)^(i+1)d_(i+1).
    // The counter starts at 1 for i=0. Check the exact norm at every hit.
    if (dNext === 1n && steps % 2 === 0) {
      assert.equal(h*h-D*j*j,1n);
      fund = [h,j];
      break;
    }

    [h0,h1] = [h1,h];
    [j0,j1] = [j1,j];
    m = mNext;
    d = dNext;
    aa = (a0+m)/d;
  }
  cfSteps += steps;
  maxSteps = Math.max(steps,maxSteps);
  if (!fund) continue;
  ++pellCount;

  const [u0,v0] = fund;
  let u = u0, v = v0;
  // All positive integer Pell solutions are powers of u0+v0 sqrt(D).
  while (u <= U_MAX) {
    ++powers;
    const z4 = 4n*u+5n, w = isqrt(z4);
    if (w*w === z4 && w >= 5n && (w-5n)%2n === 0n) {
      const N = (w-5n)/2n;
      if (N > BigInt(a) && N <= N_MAX) {
        assert.equal((N+1n)*(N+2n)*(N+3n)*(N+4n),D*v*v);
        solutions.push({a,N:String(N),D:String(D),u:String(u),v:String(v)});
      }
    }
    [u,v] = [u*u0+D*v*v0,u*v0+v*u0];
  }
}

const result = { Amax:A_MAX, Nmax_exp:500, unique:seen.size,
  eligible, pellCount, cfSteps, maxSteps, powers, solutions };
console.log(JSON.stringify(result));
assert.equal(seen.size,10897);
assert.equal(eligible,6648);
assert.equal(pellCount,40);
assert.equal(cfSteps,6400011);
assert.equal(maxSteps,1988);
assert.equal(powers,9777);
assert.deepEqual(solutions,[]);
