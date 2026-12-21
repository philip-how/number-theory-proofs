// Exact arithmetic certificate for the D5 and D6 density limits.
// Node.js >= 18, no packages.  Finite union c<=100; analytical tail
// for c>=1000 is bounded in the associated proof using Rosser--Schoenfeld.
"use strict";
const assert = require("node:assert/strict");
function sieve(N) {
  const a=Array(N+1).fill(true);
  a[0]=a[1]=false;
  for(let i=2;i*i<=N;i++) if(a[i])
    for(let j=i*i;j<=N;j+=i)a[j]=false;
  return a.flatMap((v,i)=>v?[i]:[]);
}
const ps=sieve(999), C=100, small=ps.filter(p=>p<=11),
  rest=ps.filter(p=>p>11&&p<=C);
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
function isqrt(n){
  if(n<2n)return n;
  let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));
  for(;;){let y=(x+n/x)/2n;if(y>=x)return x;x=y;}
}
// Update the exact squarefree component of c!, via parity of v_p(c).
function update(factors,d,c) {
  let a=c;
  function toggle(p) {
    if(factors.has(p)){factors.delete(p);d/=BigInt(p);}
    else {factors.add(p);d*=BigInt(p);}
  }
  for(const p of ps) {
    if(p*p>a)break;
    let odd=0;
    while(a%p===0){a/=p;odd^=1;}
    if(odd)toggle(p);
  }
  if(a>1)toggle(a);
  return d;
}
// Verify that every squarefree number selected at any of the five small
// primes already meets a criterion (one of c=2,3,6,7,11).
let factors=new Set(),d=1n, tests=[],singleton=new Set();
for(let c=2;c<=C;c++) {
  d=update(factors,d,c);
  for(const p of small) if(factors.has(p)&&BigInt(p)**2n>d)singleton.add(p);
  let mask=0;
  for(let j=0;j<rest.length;j++)if(factors.has(rest[j]))mask|=1<<j;
  tests.push({d,mask});
}
assert.equal(singleton.size,5);
const N=1<<rest.length, prod=new Array(N);
prod[0]=1n;
for(let m=1;m<N;m++) {
  const bit=m&-m;
  prod[m]=prod[m^bit]*BigInt(rest[31-Math.clz32(bit)]);
}
// A mask qualifies if it contains a qualifying subset of s(c!).
// Subset zeta closure implements this union exactly.
const good=new Uint8Array(N);
for(const {d,mask} of tests) {
  for(let m=mask;;m=(m-1)&mask) {
    if(prod[m]*prod[m]>d)good[m]=1;
    if(!m)break;
  }
}
for(let j=0;j<rest.length;j++) {
  const bit=1<<j;
  for(let m=0;m<N;m++)if(m&bit)good[m]|=good[m^bit];
}
let count=0, sn=0n, sd=rest.reduce((a,p)=>a*BigInt(p+1),1n), P=prod[N-1];
for(let m=0;m<N;m++)if(!good[m]){count++;sn+=P/prod[m];}
let n=sn*small.reduce((a,p)=>a*BigInt(p),1n),
  den=sd*small.reduce((a,p)=>a*BigInt(p+1),1n);
let g=gcd(n,den);n/=g;den/=g;
assert.equal(count,66808);
assert.equal(n,3356086572215662855995376424033n);
assert.equal(den,10185856932689370390693150720000n);
// n/den is the exact conditional squarefree probability of no event c<=100.

// Tail conditional on the five small primes absent.  For c>100, apply
// Markov to G=product of selected primes dividing d_c; E[G] is the
// product of 2p/(p+1) over p>11 dividing d_c.
const S=10n**40n;
let total=0n;
factors=new Set();d=1n;
for(let c=2;c<=999;c++) {
  d=update(factors,d,c);
  if(c<101)continue;
  let a=1n,b=isqrt(d);
  for(const p of factors)if(p>11){a*=2n*BigInt(p);b*=BigInt(p+1);}
  total+=(S*a+b-1n)/b;
}
assert.equal(total,13475582289846797828184720632266n);
// From c>=1000 the analytic tail is <10^-32.
const T=total+10n**8n;
const pd=den*S*6912n, qlo=n*S*6912n-den*T*2310n, qhi=n*S*6912n;
// Here qlo/pd <= total survival conditional on squarefree <= qhi/pd.

// Outward bounds for pi from the alternating series and Machin's formula.
const SP=10n**50n;
function atanBounds(q) {
  let lo=0n,hi=0n;
  for(let k=0;k<40;k++) {
    const de=BigInt(2*k+1)*q**BigInt(2*k+1), fl=SP/de, ce=(SP+de-1n)/de;
    if(k%2===0){lo+=fl;hi+=ce;}else{lo-=ce;hi-=fl;}
  }
  const de=81n*q**81n;hi+=(SP+de-1n)/de;
  return [lo,hi];
}
const [l5,u5]=atanBounds(5n), [l239,u239]=atanBounds(239n),
  pl=16n*l5-4n*u239, pu=16n*u5-4n*l239;
const scale=10n**12n;
function fl(a,b){return a*scale/b;}
function ce(a,b){return (a*scale+b-1n)/b;}
const D5lo=fl(6n*(pd-qhi)*SP**2n,pd*pu**2n),
  D5hi=ce(6n*(pd-qlo)*SP**2n,pd*pl**2n),
  D6lo=fl(6n*qlo*SP**2n,pd*pu**2n),
  D6hi=ce(6n*qhi*SP**2n,pd*pl**2n);
assert.deepEqual([D5lo,D5hi,D6lo,D6hi],
  [407624270496n,407624270771n,200302831083n,200302831358n]);
console.log("D5 (scaled by 10^12):",String(D5lo),String(D5hi));
console.log("D6 (scaled by 10^12):",String(D6lo),String(D6hi));
