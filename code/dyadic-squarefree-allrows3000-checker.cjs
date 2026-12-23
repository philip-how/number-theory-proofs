// Exact classification of all 6000 signed dyadic rows through n=3000.
// First verify the shared prime bank with dyadic-cover-crt-rough-checker.cjs (PARI/GP).
// This sibling script recomputes the capacity census and verifies the classification array.
// External explicit input: no unknown W below 6.7*10^15 (Dorais-Klyve 2011).
// Therefore every unknown W contributes >2^105 to its rank cyclotomic factor via p^2.
"use strict";
const B=50000,K=1433,L=105,S=1000000000000n;
const sf=new Uint32Array(B+1),phi=new Uint32Array(B+1),maxp=new Uint32Array(B+1),ps=[];
phi[1]=1;
for(let i=2;i<=B;i++){
  if(!sf[i]){sf[i]=i;phi[i]=i-1;maxp[i]=i;ps.push(i)}
  for(const p of ps){
    if(i*p>B||p>sf[i])break;
    sf[i*p]=p;maxp[i*p]=Math.max(maxp[i],p);
    phi[i*p]=phi[i]*(i%p===0?p:p-1);
  }
}
function up(d){return (S+BigInt(d)-1n)/BigInt(d)}
const w=Array(B+2).fill(0n);for(let i=1;i<=B+1;i++)w[i]=up(i);
const raw={},refined=new Map();
for(let i=1;i<=3;i++)for(const [d,fs] of Object.entries(require('./dyadic-cover-primary-primebank-'+i+'.json'))){
 if(Object.hasOwn(raw,d))throw Error('duplicate rank');raw[d]=fs;
}
const D=6000,U=10000000, vals=[0n],Q0=6700000000000000n**2n;
for(let d=1;d<=D;d++){
  let v=(1n<<BigInt(d))-1n;
  for(let e=1;e<d;e++)if(d%e===0){if(v%vals[e]!==0n)throw Error('cyclotomic division');v/=vals[e]}
  vals.push(v);
}
function gcd(a,b){while(b){let c=a%b;a=b;b=c}return a}
function square(x){if(x<2n)return true;let a=1n<<BigInt(Math.ceil(x.toString(2).length/2));for(;;){const b=(a+x/a)/2n;if(b>=a)return a*a===x;a=b}}
const np=new Uint8Array(U+1);np[0]=np[1]=1;
for(let p=2;p*p<=U;p++)if(!np[p])for(let q=p*p;q<=U;q+=p)np[q]=1;
let baseSum=0,refinedSum=0,roughReduced=0,bankSum=0,bankRefined=0,primeSet=new Set();
let rawCap=[0,0],rankCap=[0,0];
for(let d=2;d<=D;d++){
 const orig=Math.floor((phi[d]+1)/L), arr=raw[d]||[[vals[d].toString(),0]];
 let fs=arr.map(x=>BigInt(x[0])),prod=1n,old=0,c=0;
 for(let i=0;i<fs.length;i++){
  if(fs[i]<2n||![0,1].includes(arr[i][1]))throw Error('bad factor');
  for(let j=0;j<i;j++)if(gcd(fs[i],fs[j])!==1n)throw Error('factor gcd');
  prod*=fs[i];if(arr[i][1])primeSet.add(fs[i].toString());else for(let z=Q0;z<=fs[i];z*=Q0)old++;
 }
 if(prod!==vals[d])throw Error('factor product');
 if(raw[d]){if(old>=orig)throw Error('no input refinement');bankSum+=orig;bankRefined+=old}
 old=Math.min(old,orig);rawCap[d]=old;
 if(old){
  // Only prime divisors q|d or q == 1 mod d can divide a cyclotomic value.
  const cand=[];let v=d;for(const p of ps){if(p*p>v)break;if(v%p===0){cand.push(p);while(v%p===0)v/=p}}if(v>1)cand.push(v);
  let f=fs.map((x,i)=>arr[i][1]?1n:x);
  function strip(q){const p=BigInt(q);for(let i=0;i<f.length;i++)if(f[i]>=Q0){while(f[i]%p===0n)f[i]/=p}}
  for(const q of cand)strip(q);
  // All remaining small primitive prime factors are in this residue class.
  for(let q=d+1;q<=U;q+=d)if(!np[q])strip(q);
  const R=BigInt(d%2===0?2*d:4*d);
  for(let a of f){if(a<Q0)continue;
   // All nontrivial residual factors are U-rough; nonsquare a means the cofactor cannot be 1.
   const lower=square(a)?1n:BigInt(U+1);
   const h=lower+(a%R-lower%R+R)%R;
   for(let z=Q0;z*h<=a;z*=Q0)c++;
  }
 }else c=0;
 c=Math.min(c,old);rankCap[d]=c;
 if(c<old)roughReduced+=old-c;
 if(c<orig){refined.set(d,c);baseSum+=orig;refinedSum+=c}
}
const meta=[Object.keys(raw).length,bankSum,bankRefined,primeSet.size,refined.size,baseSum,refinedSum,roughReduced,rankCap.findIndex(d=>d>0)];
console.log('rank census',meta.join(','));
const expectedMeta=[2389,17923,2169,4593,3623,49055,32027,1063,1229];
if(JSON.stringify(meta)!==JSON.stringify(expectedMeta))throw Error('rank census mismatch');
const firstByV2=Array.from({length:12},(_,a)=>rankCap.findIndex((v,d)=>v>0&&d%2**(a+1)===2**a));
console.log('first ranks by v2',firstByV2.join(','));
if(JSON.stringify(firstByV2)!==JSON.stringify([1229,1834,4804,2008,1904,2656,2752,2944,2816,3584,3072,-1]))throw Error('rank stratum mismatch');
const minus=ps.filter(r=>r<=3000&&rankCap[r]===0),plus=ps.filter(r=>r<=3000&&r!==3&&rankCap[2*r]===0),both=plus.filter(r=>rankCap[r]===0);
const exponentCounts=[minus.length,Math.max(...minus),plus.length,Math.max(...plus),both.length,Math.max(...both)];
if(JSON.stringify(exponentCounts)!==JSON.stringify([217,1489,209,1493,200,1459]))throw Error('prime exponent count mismatch');
console.log('prime exponent certs (count,largest; minus,plus,both)',exponentCounts.join(','));


function modpow(a,n,m){let b=1n;for(;n>0n;n>>=1n,a=a*a%m)if(n&1n)b=b*a%m;return b}
function cert(n,sgn){
 const N=BigInt(n);
 for(const p of ps){if(p>n)break;if(p===2||n%p)continue;const m=BigInt(p)**2n;if((modpow(2n,N,m)+BigInt(sgn)+m)%m===0n)return 'known-square';}
 for(const p of [1093,3511]){let m=BigInt(p)**2n;if((modpow(2n,N,m)+BigInt(sgn)+m)%m===0n)return 'known-square'}
 let lim=sgn===-1?n:2*n;
 for(let d=2;d<=lim;d++)if(lim%d===0&&(sgn===-1||n%d!==0)&&rankCap[d]!==0)return 'unknown-rank'
 return 'certified';
}
let sets=[[],[]],bad=[[],[]],unknown=[[],[]],bothall=[];
for(let n=1;n<=3000;n++){let c=[cert(n,-1),cert(n,1)];for(let i=0;i<2;i++)(c[i]==='certified'?sets[i]:c[i]==='known-square'?bad[i]:unknown[i]).push(n);if(c.every(a=>a==='certified'))bothall.push(n)}
console.log(JSON.stringify({certified:sets.map(a=>a.length),knownSquare:bad.map(a=>a.length),unknown:unknown.map(a=>a.length),both:bothall.length,firstUnknown:unknown.map(a=>a[0]),lastCertified:sets.map(a=>a.at(-1))}));
const actual={certified:sets,knownSquare:bad,unknown,both:bothall};
const expected=require('./dyadic-squarefree-rows-through3000.json');
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error('classification array mismatch');
console.log('verified all 6000 signed row classifications');
