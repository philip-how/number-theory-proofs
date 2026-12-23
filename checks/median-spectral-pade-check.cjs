// Exact finite checks for the median-spectral Padé proof.
// The finite checks support but do not replace the argument in the proof note.
'use strict';
const assert=require('node:assert/strict');
function choose(n,k) {if(k<0||k>n)return 0n; let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a;}
function product(a,b) {let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;}
function pade(K,j,nu) {
  const m=K-1-nu;
  assert(j>m);
  const P=Array.from({length:m+1},(_,l)=>(l%2?-1n:1n)*choose(m+nu-l,nu)*choose(j+nu,l));
  const Q=Array.from({length:nu+1},(_,l)=>choose(m+nu-l,m)*choose(j-m+l-1,l));
  return {P,Q,m};
}
let identities=0,crosses=0;
for(let K=1;K<=24;K++)for(let j=1;j<=48;j++)for(let nu=0;nu<K;nu++){
  if(j<=K-1-nu)continue;
  let {P,Q,m}=pade(K,j,nu);
  assert(P.at(-1)!==0n&&Q.at(-1)!==0n);
  let F=product(Q,Array.from({length:Math.min(j+1,K)},(_,l)=>(l%2?-1n:1n)*choose(j,l)));
  for(let l=0;l<K;l++)assert.equal(F[l]??0n,P[l]??0n);
  assert.equal(P.reduce((a,b)=>a+b,0n),(m%2?-1n:1n)*choose(j-1,m));
  identities++;
  if(nu+1<K){
    const {P:R,Q:S}=pade(K,j,nu+1), U=product(P,S),V=product(R,Q);
    assert.equal(U.length,K+1);
    for(let l=0;l<K;l++)assert.equal(U[l],V[l]??0n);
    assert(U[K]!==0n);crosses++;
  }
}
// Rational grids scaled by M=16*d. All values are small exact integers.
let seed=42;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let checked=0, floorChosen=0,ceilChosen=0;
for(let z=0;z<150000;z++){
  let d=1+rnd(12), a=rnd(4), K=1+rnd(30), u=Array.from({length:d},()=>rnd(31)-15).sort((a,b)=>b-a);
  if(u.reduce((x,y)=>x+y,0)<0)u=u.map(x=>x+15);
  const Bnum=u.slice(0,Math.floor(d/2)).reduce((x,y)=>x+2*y,0)+(d%2?u[Math.ceil(d/2)-1]:0);
  const Jnum=a*d+Bnum, mu=u[Math.ceil(d/2)-1]-a;
  if(Jnum===0) continue;
  assert(Math.abs(mu)*d<=Jnum);
  const M=16*d, t=rnd(129), ss=rnd(8)*2*d, TJ=2*t*Jnum, TM=rnd(K*M+1);
  const Delta=2*TM-K*M-TJ;
  if(Delta<=0)continue;
  const xx=2*d*t*a, mh=2*d*t*mu, th=((K-1)*M+ss+mh)/2;
  const map=u.map(b=>2*d*t*(b-a));
  const F=(v,ceil)=>xx+map.reduce((sum,b)=>sum+Math.max(v+(ceil?M-ss:0),(K-1)*M-v+(ceil?0:ss)+b),0)/d;
  assert.equal(F(th,false),((K-1)*M+ss+TJ)/2);
  assert.equal(F(th-M/2,true),(K*M-ss+TJ)/2);
  const n0=Math.floor(th/M+0.5),n1=Math.floor((th-M/2)/M+0.5);
  assert.equal(Math.abs(n0*M-th)+Math.abs(n1*M-(th-M/2)),M/2);
  let ok0=2*(TM-F(n0*M,false))>=Delta && n0>=0&&n0<K;
  let ok1=2*(TM-F(n1*M,true))>=Delta && n1>=0&&n1<K;
  assert(ok0||ok1,JSON.stringify({d,a,K,u,ss,TJ,TM,Delta,th,n0,n1}));
  checked++; if(ok0)floorChosen++;else ceilChosen++;
}
console.log({identities,crosses,checked,floorChosen,ceilChosen});
// Also check the two-neighbor-exponent exact monomial and phase inequality.
let dualCrosses=0,phaseChecks=0;
for(let K=1;K<=24;K++)for(let j=1;j<=48;j++)for(let n0=0;n0<K;n0++){
  if(j<=K-1-n0)continue;
  const {P,Q}=pade(K,j,n0);
  for(const n1 of [n0,n0-1]){
    if(n1<0||j+1<=K-1-n1)continue;
    const {P:R,Q:S}=pade(K,j+1,n1);
    let U=product(R,Q), V=product([1n,-1n],product(P,S));
    for(let l=0;l<K;l++)assert.equal(U[l]??0n,V[l]??0n);
    assert((U[K]??0n)!==(V[K]??0n));
    assert(Math.max(U.length,V.length)===K+1);
    dualCrosses++;
  }
}
for(let z=0;z<100000;z++){
 const M=16, K=1+rnd(30), s=2*rnd(8), mm=rnd(101)-50;
 const th=((K-1)*M+s+2*mm)/2, d0=Math.abs(Math.round(th/M)*M-th);
 const d1=Math.abs(Math.round((th-M/2)/M)*M-(th-M/2));
 const phase=Math.abs(2*d0-(M-s));
 assert.equal(Math.max(2*d0-(M-s),2*d1-s),phase);
 if(K%2===0)assert(phase<=2*Math.abs(mm));
 assert(phase<=M);
 phaseChecks++;
}
console.log({dualCrosses,phaseChecks});