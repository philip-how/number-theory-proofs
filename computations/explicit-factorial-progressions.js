// Finite algebra/CRT certificate for factorial-explicit-quadratic-shared-square-exclusions.md.
// Run with Node.js. All calculations are exact integer arithmetic.
"use strict";
const assert = require("node:assert/strict");
const Z = 0n;
const mul = (a,b) => {
  const c = Array(a.length+b.length-1).fill(Z);
  a.forEach((x,i)=>b.forEach((y,j)=>c[i+j]+=x*y));
  return c;
};
const add = (a,b) => Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??Z)+(b[i]??Z));
const scale = (a,m) => a.map(x=>x*m);
const square = a => mul(a,a);
const evalPoly = (a,t) => a.reduceRight((v,x)=>v*t+x,Z);
const mod = (x,m) => (x%m+m)%m;
const shift = (a,t0) => a.reduceRight((v,x)=>add(mul(v,[t0,1n]),[x]),[Z]);
const isPositiveBeyond = (a,t0) => {
  const b=shift(a,t0);
  assert(b[0]>Z && b.every(c=>c>=Z));
};
const YScaled = P => add(add(square(P),scale(P,1500n)),[450000n]);
const P=[225n,200n,-110n,0n,1n];
const Fs=[
  add(square([-65n,5n,1n]),scale(square([10n,1n]),-5n)),
  add(square([-15n,-5n,1n]),[0n,0n,-5n]),
  add(square([-45n,-5n,1n]),scale(square([-30n,3n]),-5n)),
  add(square([5n,5n,1n]),[0n,0n,-45n])
];
assert.deepEqual(YScaled(P),mul(Fs[0],Fs[1]));
assert.deepEqual(YScaled(add(P,[-1200n])),mul(Fs[2],Fs[3]));
const t0=3173656640963655n, step=3873143523549300n;
const primes=[311n,331n,349n,359n];
for(const p of [7n,11n,13n,...primes]){
  for(let j=2n;j*j<=p;j++) assert.notEqual(p%j,Z);
  assert.equal(step%p,Z);
}
assert.equal(step%300n,Z);
assert.equal(mod(evalPoly(P,t0),300n),Z);
for(let i=0;i<4;i++){
  const p=primes[i];
  assert.equal(mod(evalPoly(Fs[i],t0),p),Z);
  isPositiveBeyond(Fs[i],1000n);
  isPositiveBeyond(add(scale(add(P,[-1200n]),p),scale(Fs[i],-300n)),1000n);
  isPositiveBeyond(add(P,[-1200n-300n*p]),1000n);
}
assert.equal(mod(evalPoly(P,t0)+300n,7n),Z);
assert.equal(mod(evalPoly(P,t0)+600n,11n),Z);
assert.equal(mod(2n*evalPoly(P,t0)+300n,13n),Z);
const dcr=[50n,-55n,0n,1n];
for(let a=0n;a<3n;a++)assert.notEqual(mod(evalPoly(dcr,a),3n),Z);
// At a critical root, P(T)≡225+150T−55T² modulo the derivative.
assert.deepEqual(add(add(P,scale(mul(dcr,[0n,1n]),-1n)),[-225n,-150n,55n]),[Z,Z,Z,Z,Z]);
// Trace over the irreducible cubic: Tr 1=3, Tr T=0, Tr T²=110.
assert.equal(3n*225n-55n*110n,-5375n);
assert.notEqual((-5375n)%300n,Z);
for(const p of [3n,7n]){
  let points=1;
  for(let x=0n;x<p;x++)for(let y=0n;y<p;y++)
    if(mod(y*y-x*x*x-54n*x*x-25n*x,p)===Z)points++;
  assert.equal(points,p===3n?4:8);
}
const qr = m => new Set(Array.from({length:Number(m)},(_,i)=>mod(BigInt(i)**2n,m)));
for(const [d,a,b,m] of [[-1n,54n,25n,16n],[-5n,54n,25n,16n],[2n,-108n,2816n,5n],[22n,-108n,2816n,5n]]){
  const ell=m===16n?2n:5n, residues=qr(m);
  for(let u=0n;u<m;u++)for(let v=0n;v<m;v++){
    if(u%ell===Z&&v%ell===Z)continue;
    assert(!residues.has(mod(d*u**4n+a*u*u*v*v+(b/d)*v**4n,m)));
  }
}
console.log("Quartic identities, CRT, inequalities, and local descent checks passed.");
