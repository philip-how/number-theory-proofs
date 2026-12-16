// Exact independent verification of primitive ordinary early hits.
// Run with Node.js. This uses only local integer arithmetic.
const N = 20_000_000;
const exponents = new Set([1, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]);
const composite = new Uint8Array(N + 1);
for (let q = 2; q * q <= N; ++q) if (!composite[q])
  for (let k = q * q; k <= N; k += q) composite[k] = 1;
function power(a, n, m) {
  let r = 1n;
  for (a %= m; n > 0n; n >>= 1n) {
    if (n & 1n) r = r * a % m;
    a = a * a % m;
  }
  return r;
}
function inverse(a, p) {
  let r = p, s = a, b = 0n, c = 1n;
  while (s) {
    const q = r / s;
    [r, s] = [s, r - q*s];
    [b, c] = [c, b - q*c];
  }
  if (r !== 1n) throw Error("nonunit");
  return (b % p + p) % p;
}
let ordinary = 0;
const wieferich2 = [], common = [], primitive = [], nonprimitive = [];
for (let p = 5; p <= N; p += 2) {
  if (composite[p]) continue;
  const P = BigInt(p), M = P*P;
  const E = power(2n, P-1n, M);
  const q2 = (E-1n)/P, q3 = (power(3n, P-1n, M)-1n)/P;
  if (q2 === 0n) {
    wieferich2.push(p);
    if (q3 === 0n) common.push(p);
    continue;
  }
  ++ordinary;
  const x = q3*inverse(q2, P)%P;
  if (!x) continue;
  const step = power(2n, x, M), wrap = inverse(2n*E%M, M);
  let u = 1n, v = 1n, n = 0n;
  for (let j = 1; j <= 31 && j < p; ++j) {
    n += x;
    u = u*step%M;
    if (n >= P) { n -= P; u = u*wrap%M; }
    v = v*3n%M;
    if (!exponents.has(j) || n === 0n || (u+v)%M !== 0n) continue;
    const target = j > 1 && n % BigInt(j) === 0n ? nonprimitive : primitive;
    target.push([p,j,Number(n)]);
  }
}
console.log({N, ordinary, wieferich2, common, primitive, nonprimitive});
