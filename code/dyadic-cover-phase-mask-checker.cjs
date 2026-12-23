// Exact phase-coupled finite-cover exclusion for <=1450 unknown base-two Wieferich owners.
// First verify the shared prime bank using dyadic-cover-crt-rough-checker.cjs (PARI/GP).
// External explicit input: no unknown W below 6.7*10^15 (Dorais-Klyve 2011).
// Therefore every unknown W contributes >2^105 to its rank cyclotomic factor via p^2.
"use strict";
const B=50000,K=1450,L=105,S=1000000000000n;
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
for(let i=1;i<=3;i++)for(const [d,fs] of Object.entries(require('./dyadic-cover-primary-primebank-'+i+'.json'))){if(Object.hasOwn(raw,d))throw Error('duplicate rank');raw[d]=fs;}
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
console.error('census',Object.keys(raw).length,bankSum,bankRefined,primeSet.size,'rough',refined.size,baseSum,refinedSum,roughReduced,'first',rankCap.findIndex(d=>d>0));
if(JSON.stringify([Object.keys(raw).length,bankSum,bankRefined,primeSet.size,refined.size,baseSum,refinedSum,roughReduced,rankCap.findIndex(d=>d>0)])!==JSON.stringify([2389,17923,2169,4593,3623,49055,32027,1063,1229]))throw Error('rank census mismatch');
const cap=new Uint32Array(B+1),allowed=new Uint8Array(B+1),forbidden=[];
let fixed=[];
for(const p of ps){
  if(p>K+3)break;if(p===2||p===1093||p===3511)continue;
  let d=1,a=2;while(a!==1){a=a*2%p;d++}
  fixed.push(p*d); // all p<=251 are ordinary, verified below
  let pp=BigInt(p),x=1n,b=2n,n=BigInt(p-1);
  for(;n;n>>=1n,b=b*b%(pp*pp))if(n&1n)x=x*b%(pp*pp);
  if(x===1n)throw Error("unexpected nonordinary small prime");
}
fixed.push(364,1755); // overcount by including both known Wieferich owners
for(let d=2;d<=B;d++){
  if(maxp[d]<=K+3){cap[d]=refined.get(d)??Math.floor((phi[d]+1)/L);allowed[d]=1}
}
// Upper bound in units 1/S, forcing >=r unknown slots divisible by Q.
// Tail d>B is relaxed to unlimited weight 1/(B+1).
function gcdnum(a,b){while(b){const c=a%b;a=b;b=c;}return a}

function computeWeights(){
 fixed.sort((a,b)=>a-b);
 const anchors=fixed.slice(0,16), N=1<<anchors.length;
 const lc=Array(N).fill(1n), best=Array(N).fill(0n),parity=new Uint8Array(N);
 const M=anchors.reduce((a,m)=>a*BigInt(m)/gcd(a,BigInt(m)),1n);
 for(let i=1;i<N;i++){
  const j=31-Math.clz32(i&-i),rest=i^(1<<j),m=BigInt(anchors[j]);
  lc[i]=lc[rest]/gcd(lc[rest],m)*m;parity[i]=parity[rest]^1;
  best[i]=parity[i]?M/lc[i]:-M/lc[i];
 }
 for(let k=0;k<anchors.length;k++)for(let i=0;i<N;i++)if(i&(1<<k))best[i]+=best[i^(1<<k)];
 let h=Math.min(4,anchors.length),P=1<<h;
 const g=Array(h).fill(1);
 for(let i=0;i<h;i++)for(let j=0;j<h;j++)if(i!==j){let q=gcdnum(anchors[i],anchors[j]);g[i]=g[i]/gcdnum(g[i],q)*q;}
 if(g.slice(1).reduce((a,x)=>a*x,1)>1000000){h=Math.min(3,h);P=1<<h;}
 const pattern=new Set(),phase=Array(h).fill(0);
 function rec(k){
  if(k<h){for(let v=0;v<g[k];v++){phase[k]=v;rec(k+1)}return;}
  let mask=0,bit=0;
  for(let i=0;i<h;i++)for(let j=0;j<i;j++,bit++)if((phase[i]-phase[j])%gcdnum(anchors[i],anchors[j])===0)mask|=1<<bit;
  pattern.add(mask);
 }
 if(h)rec(1);else pattern.add(0);
 function maskFor(d,first){let m=0;for(let i=0;i<first;i++)if(gcdnum(d,anchors[i])===1)m|=1<<i;return m}
 const fixedMask=fixed.map((d,i)=>maskFor(d,Math.min(i,anchors.length)));
 const dmask=Array(B+1).fill(0),order0=[];
 for(let d=2;d<=B;d++)if(allowed[d]&&cap[d]){dmask[d]=maskFor(d,anchors.length);order0.push(d)}
 const scenarios=[];
 for(const pat of pattern){
  const exact=Array(P).fill(0n);
  for(let z=1;z<P;z++){
   let bit=0,ok=true;
   for(let i=0;i<h;i++)for(let j=0;j<i;j++,bit++)if((z&(1<<i))&&(z&(1<<j))&&!(pat&(1<<bit)))ok=false;
   if(ok)exact[z]=parity[z]?M/lc[z]:-M/lc[z];
  }
  for(let k=0;k<h;k++)for(let i=0;i<P;i++)if(i&(1<<k))exact[i]+=exact[i^(1<<k)];
  function weight(d,m){const a=best[m],b=exact[m&(P-1)],loss=a>b?a:b,den=M*BigInt(d);return(S*(M-loss)+den-1n)/den;}
  let fixedBound=(S*exact[P-1]+M-1n)/M;
  for(let i=h;i<fixed.length;i++)fixedBound+=weight(fixed[i],fixedMask[i]);
  const weights=Array(B+2).fill(0n),order=order0.slice();
  for(const d of order)weights[d]=weight(d,dmask[d]);
  order.sort((a,b)=>Number(weights[b]-weights[a])||a-b);weights[B+1]=up(B+1);
  scenarios.push({weights,order:order.filter(d=>weights[d]>=weights[B+1]),fixedBound,pat});
 }
 console.error('scenarios',pattern.size,'anchors',anchors.slice(0,h));
 return scenarios;
}
let cw;
function individualBound(cw,Q=1,r=0){

  const {weights,order,fixedBound}=cw;
  const forced=new Map();let left=r,total=0n;
  for(const d of order){
    if(!left||Q===1)break;if(d%Q!==0)continue;
    const take=Math.min(cap[d],left);
    if(take){total+=BigInt(take)*weights[d];forced.set(d,take);left-=take}
  }
  total+=BigInt(left)*weights[B+1];left=K-r;
  for(const d of order){
    if(!left)break;
    const take=Math.min(cap[d]-(forced.get(d)||0),left);
    if(take){total+=BigInt(take)*weights[d];left-=take}
  }
  total+=BigInt(left)*weights[B+1];
  return total+fixedBound;
}

function bound(Q=1,r=0){
 let max=0n;
 for(const scenario of cw){
  let b=individualBound(scenario,Q,r);
  if(b>max)max=b;
  if(Q!==1&&max>=S)return max; // elimination only needs whether ALL patterns are below one
 }
 return max;
}
const trace=[];
for(;;){
  cw=computeWeights();
  const v=bound();
  if(v<S){
    trace.push({upper:v.toString(),eliminated:[]});
    break;
  }
  const nf=[];
  for(const p of ps){
    if(p>K+3)break;
    for(let Q=p;Q<=B;Q*=p){
      if(forbidden.some(x=>Q%x===0))continue;
      const r=Math.max(0,p-fixed.filter(m=>m%Q===0).length);
      if(r===0)continue;
      if(r>K||bound(Q,r)<S)nf.push(Q);
    }
  }
  if(!nf.length){console.log("not excluded",K,trace.length,v.toString());process.exit(2)}
  trace.push({upper:v.toString(),eliminated:nf});
  for(const Q of nf){
    if(forbidden.some(x=>Q%x===0))continue;
    forbidden.push(Q);
    for(let d=Q;d<=B;d+=Q)allowed[d]=0;
    fixed=fixed.filter(m=>m%Q!==0);
  }
}
const expected=["1080745739195","1040589037335","1029482711012","1023614614269","1015186796393","1009129569230","1000496964989","971609741978"];if(JSON.stringify(trace.map(t=>t.upper))!==JSON.stringify(expected))throw Error("trace mismatch");
const actual={K,B,L,splitCount:refined.size,baseSum,refinedSum,trace,remainingFixedPeriods:fixed};
console.log("excluded",K,trace.length,trace.map(x=>x.upper).join(","));
console.log(JSON.stringify(actual,null,2));

