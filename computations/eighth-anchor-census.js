// node computations/eighth-anchor-census.js
// Exact finite check for p <= 20,000,000, p = 1 mod 8, 0 <= s <= 3,
// and factorial shifts c in {-3,-2,-1,1,2,3}. No probabilistic primality.
"use strict";
const X = 20_000_000;
const lim = Math.floor(Math.sqrt(X));
const composite = new Uint8Array(X+1);
composite[0] = composite[1] = 1;
for (let p=2; p<=lim; ++p)
  if (!composite[p])
    for (let z=p*p; z<=X; z+=p) composite[z]=1;

// The needed unsigned CM coordinates are unique for these primes.
const as = new Uint16Array(X+1), ds = new Uint16Array(X+1);
for (let A=1; A<=lim; A+=2)
  for (let j=1, p=A*A+8; p<=X; p+=8*(2*j+1), ++j)
    if (!composite[p]) as[p]=A;
for (let D=4; D<=lim; D+=4)
  for (let C=1, p=D*D+1; p<=X; p+=4*C+4, C+=2)
    if (!composite[p]) ds[p]=D;

let primeCount=0, candidateCount=0;
const multiples=[], squares=[], zero=[];
for (let p=17; p<=X; p+=8) {
  if (composite[p]) continue;
  ++primeCount;
  const A=as[p], D=ds[p];
  if (!A || !D) throw Error("Missing representation at "+p);
  const t=8*A*A*D%p;
  const P=BigInt(p), p2=P*P;
  for (let c=1; c<=3; ++c) {
    let u=c,v=1;
    for (let s=0; s<=3; ++s) {
      const u2=u*u%p, v2=v*v%p;
      const lhs=t*(u2*u2%p)%p, rhs=v2*v2%p;
      if (lhs===rhs || lhs===(p-rhs)%p) {
        ++candidateCount;
        const n=(p-1)/8+s;
        let f=1n; for (let j=1; j<=n; ++j) f=f*BigInt(j)%p2;
        for (const signed of [c,-c]) {
          const rec=[p,n,signed];
          const z=f+BigInt(signed);
          if (z%P!==0n) continue;
          if (n<=2 && (n===2?2:1)+signed===0) {zero.push(rec);continue;}
          multiples.push(rec);
          if (z%p2===0n) squares.push(rec);
        }
      }
      u=u*8%p;
      v=v*(8*s+7)%p;
    }
  }
}
console.log(JSON.stringify({X,primeCount,candidateCount,multiples,squares,zero},null,2));
