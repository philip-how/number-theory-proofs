// Exact six-anchor phase + Simpson-branch finite-cover exclusion for <=1510 unknown base-two Wieferich owners.
// First verify the shared prime bank using dyadic-cover-crt-rough-checker.cjs (PARI/GP).
// External explicit input: no unknown W below 6.7*10^15 (Dorais-Klyve 2011).
// Therefore every unknown W contributes >2^105 to its rank cyclotomic factor via p^2.
"use strict";
const B=50000,K=1510,L=105,S=1000000000000n;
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
let fixed=[];const owner=new Map();
for(const p of ps){
  if(p>K+3)break;if(p===2||p===1093||p===3511)continue;
  let d=1,a=2;while(a!==1){a=a*2%p;d++}
  fixed.push(p*d);owner.set(p*d,p); // all p<=251 are ordinary, verified below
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


function lcmnum(a,b){return a/gcdnum(a,b)*b}
function invnum(a,m){
 if(m===1)return 0;
 let r0=a%m,r1=m,t0=1,t1=0;
 while(r1){const q=Math.floor(r0/r1);[r0,r1]=[r1,r0-q*r1];[t0,t1]=[t1,t0-q*t1]}
 if(r0!==1)throw Error("inverse");
 return ((t0%m)+m)%m;
}

const originalFixed=fixed.slice().sort((a,b)=>a-b);
const originalAllowed=allowed.slice();
function phasePatterns(anchors){
 let h=anchors.length,M0=1,moduli=[];
 for(let i=0;i<h;i++){const g=gcdnum(M0,anchors[i]);moduli.push(g);M0=M0/g*anchors[i]}
 if(M0>1e8)throw Error("lcm");
 const P=1<<h,L=Array(P).fill(1),parity=new Uint8Array(P),phase=Array(h).fill(0);
 for(let i=1;i<P;i++){const j=31-Math.clz32(i&-i),rest=i^(1<<j);L[i]=lcmnum(L[rest],anchors[j]);parity[i]=parity[rest]^1}
 const gs0=new Set([1]);
 for(let d=2;d<=B;d++)if(allowed[d]&&cap[d])gs0.add(gcdnum(d,M0));
 for(const d of fixed)gs0.add(gcdnum(d,M0));
 const gs=[...gs0].sort((a,b)=>a-b),gix=new Map(gs.map((g,i)=>[g,i]));
 const gmatrix=gs.map(g=>L.map(l=>gcdnum(g,l)));
 const seen=new Set(),patterns=[];
 function evaluate(){
  let rr=Array(P).fill(-1);rr[0]=0;
  for(let mask=1;mask<P;mask++){
   let j=31-Math.clz32(mask&-mask),rest=mask^(1<<j);
   if(rr[rest]<0)continue;
   let a=rr[rest],b=phase[j],l=L[rest],m=anchors[j],g=gcdnum(l,m);
   if((b-a)%g)continue;
   let v=(b-a)/g*invnum(l/g,m/g);if(!Number.isSafeInteger(v))throw Error("CRT product");
   let t=((v%(m/g))+m/g)%(m/g);
   rr[mask]=a+l*t;if(rr[mask]>=L[mask]||!Number.isSafeInteger(rr[mask]))throw Error("CRT");
  }
  let union=0;for(let i=1;i<P;i++)if(rr[i]>=0)union+=(parity[i]?1:-1)*M0/L[i];
  if(!Number.isInteger(union)||union<0||union>M0)throw Error("union");
  const mins=[],zeros=[];
  for(let i=0;i<gs.length;i++){
   const g=gs[i];if(zeros.some(z=>g%z===0)){mins[i]=0;continue}
   const ar=new Float64Array(g),norm=gmatrix[i];
   for(let mask=1;mask<P;mask++)if(rr[mask]>=0){
    let q=norm[mask],w=(parity[mask]?1:-1)*M0/L[mask]*q;
    if(!Number.isSafeInteger(w))throw Error("unsafe contribution");
    for(let x=rr[mask]%q;x<g;x+=q)ar[x]+=w;
   }
   let min=M0;for(let j=0;j<g;j++)min=Math.min(min,ar[j]);
   if(!Number.isInteger(min)||min<0||min>M0)throw Error("conditional");
   mins[i]=min;if(min===0)zeros.push(g);
  }
  const key=union+":"+mins.join(",");if(seen.has(key))return;
  seen.add(key);patterns.push({union,mins,phase:phase.slice()});
 }
 function rec(i){if(i===h){evaluate();return;}for(let x=0;x<moduli[i];x++){phase[i]=x;rec(i+1)}}
 rec(0);
 console.error('anchors',anchors,'orbits',moduli.reduce((a,b)=>a*b,1),'patterns',patterns.length,'M0',M0,'gcds',gs.length);
 return {M0,gix,patterns};
}
const h=6,baseAnchors=originalFixed.slice(0,h);
if(JSON.stringify(baseAnchors)!==JSON.stringify([6,20,21,110,136,155])||new Set(originalFixed).size!==originalFixed.length)throw Error("fixed period census");
const {M0,gix,patterns}=phasePatterns(baseAnchors);
if(M0!==4869480||patterns.length!==108||gix.size!==216)throw Error("phase census");
const baseAnchorSet=new Set(baseAnchors),alignedCache=new Map();
function alignedFor(anchors){
 const key=anchors.join(",");
 if(alignedCache.has(key))return alignedCache.get(key);
 const N=1<<anchors.length,lc=Array(N).fill(1n),best=Array(N).fill(0n),parity=new Uint8Array(N),M=anchors.reduce((a,m)=>a*BigInt(m)/gcd(a,BigInt(m)),1n);
 for(let i=1;i<N;i++){
  const j=31-Math.clz32(i&-i),rest=i^(1<<j),m=BigInt(anchors[j]);
  lc[i]=lc[rest]/gcd(lc[rest],m)*m;parity[i]=parity[rest]^1;
  best[i]=parity[i]?M/lc[i]:-M/lc[i];
 }
 for(let k=0;k<anchors.length;k++)for(let i=0;i<N;i++)if(i&(1<<k))best[i]+=best[i^(1<<k)];
 // Only a few distinct anchor sets should occur. Bound cache size.
 if(alignedCache.size>4)alignedCache.clear();
 const ret={best,M};alignedCache.set(key,ret);return ret;
}
function computeWeights(pattern){
 const additional=fixed.filter(d=>!baseAnchorSet.has(d)),anchors=baseAnchors.concat(additional.slice(0,16-h));
 const {best,M}=alignedFor(anchors);if(M%BigInt(M0)!==0n)throw Error("anchor lcm");
 const scale=M/BigInt(M0),losses=pattern.mins.map(x=>BigInt(x)*scale);
 function weight(d,first){
  let mask=0;for(let i=0;i<first;i++)if(gcdnum(d,anchors[i])===1)mask|=1<<i;
  const a=best[mask],b=losses[gix.get(gcdnum(d,M0))],loss=a>b?a:b,den=M*BigInt(d);
  return Number((S*(M-loss)+den-1n)/den);
 }
 let fixedBound=Number((S*BigInt(pattern.union)+BigInt(M0)-1n)/BigInt(M0));
 
 const opt=[];
 for(let i=0;i<additional.length;i++){
  const d=additional[i],v=weight(d,Math.min(h+i,anchors.length));
  if(i<16-h||!owner.has(d)){fixedBound+=v;continue}
  opt.push({d,p:owner.get(d),v,c:owner.get(d)-2});
 }
 opt.sort((a,b)=>{const u=b.v*a.c,v=a.v*b.c;if(!Number.isSafeInteger(u)||!Number.isSafeInteger(v))throw Error("ratio product");return u-v||a.d-b.d;});

 const weights=new Float64Array(B+2),order=[];
 weights[B+1]=Number(up(B+1));
 for(let d=2;d<=B;d++)if(allowed[d]&&cap[d]){
   weights[d]=weight(d,anchors.length);
   if(weights[d]>=weights[B+1])order.push(d);
 }
 order.sort((a,b)=>weights[b]-weights[a]||a-b);
 return {weights,order,fixedBound,opt};
}
function individualBound(cw,Q=1,r=0){
 const QQ=Array.isArray(Q)?Q:(Q===1?[]:[Q]);
 const pred=d=>QQ.some(Q=>d%Q===0);
 const {weights,order,fixedBound,opt}=cw;
 if(!Number.isSafeInteger(r)||r<0||r>K)throw Error("forced slot census");
 const forced=new Map();let left=r,total=0;
 for(const d of order){
  if(!left||!QQ.length)break;if(!pred(d))continue;
  const take=Math.min(cap[d],left);
  if(take){total+=take*weights[d];forced.set(d,take);left-=take}
 }
 total+=left*weights[B+1];left=K-r;
 for(const d of order){
  if(!left)break;
  const take=Math.min(cap[d]-(forced.get(d)||0),left);
  if(take){total+=take*weights[d];left-=take}
 }
 total+=left*weights[B+1];
 
 let budget=K+1,bonus=0;
 const req=new Map();
 for(const Q of QQ){
  const q=sf[Q],a=Math.round(Math.log(Q)/Math.log(q));
  if(q**a!==Q)throw Error('not prime power');
  req.set(q,Math.max(req.get(q)||0,a));
 }
 for(const [q,a] of req){
  budget-=a*(q-1);
  const x=opt.find(x=>x.p===q); if(x)bonus+=x.v;budget++;
 }
 if(budget<0)return -1n;
 for(const x of opt){
  if(req.has(x.p))continue;
  if(budget<=0)break;
  if(x.c<=budget){bonus+=x.v;budget-=x.c}
  else {bonus+=Number((BigInt(x.v)*BigInt(budget)+BigInt(x.c)-1n)/BigInt(x.c));break;}
 }
 let out=total+fixedBound+bonus;if(!Number.isSafeInteger(out))throw Error("unsafe sum");return BigInt(out);
}

const traces=[];let fails=0;
function forbid(Qs){
 for(const Q of Qs){if(forbidden.some(x=>Q%x===0))continue;forbidden.push(Q);for(let d=Q;d<=B;d+=Q)allowed[d]=0;fixed=fixed.filter(m=>m%Q!==0);}
}
function restore(st){fixed=st.fixed.slice();allowed.set(st.allowed);forbidden.length=0;forbidden.push(...st.forbidden)}
function state(){return {fixed:fixed.slice(),allowed:allowed.slice(),forbidden:forbidden.slice()}}
function dfs(pattern,forced=[],depth=0){
 const trace=[];let cw,v;
 for(let rnd=0;rnd<100;rnd++){
  if(forced.some(Q=>forbidden.some(q=>Q%q===0)))return {ok:true,trace,reason:"forced excluded"};
  cw=computeWeights(pattern);v=individualBound(cw);
  if(v<S){trace.push({upper:v.toString(),eliminated:[]});return {ok:true,trace};}
  // simultaneous forced primes: Simpson lower bound on union of moduli not dividing lowered LCM
  const unionBound=Qs=>{
   const byp=new Map();for(const Q of Qs){const q=sf[Q],a=Math.round(Math.log(Q)/Math.log(q));let o=byp.get(q);if(o)o.push(a);else byp.set(q,[a]);}
   let r=1;const minimal=[];
   for(const [q,as] of byp){let lo=Math.min(...as),hi=Math.max(...as);r+=(hi-lo+1)*(q-1);minimal.push(q**lo);}
   r=Math.max(0,r-fixed.filter(m=>minimal.some(Q=>m%Q===0)).length);
   if(r>K)return -1n;
   return individualBound(cw,minimal,r);
  };
  if(forced.length){const terminal=unionBound(forced);if(terminal<S)return {ok:true,trace,reason:"forced union",terminal:terminal.toString()};}
  const nf=[],candidates=[];
  for(const q of ps){
   if(q>K+3)break;
   for(let Q=q;Q<=B;Q*=q){
    if(forbidden.some(t=>Q%t===0))continue;
    const r=Math.max(0,q-fixed.filter(m=>m%Q===0).length);
    let u=r>K?-1n:individualBound(cw,Q,r);
    if(r>K||u<S){nf.push(Q);continue;}
    // simultaneous union with every currently forced prime
    if(forced.length&&unionBound([...forced,Q])<S){nf.push(Q);continue;}
    if(Q===q&&!forced.includes(Q))candidates.push({Q,u});
   }
  }
  trace.push({upper:v.toString(),forced,eliminated:nf});
  if(nf.length){forbid(nf);continue;}
  if(depth>=4)return {ok:false,trace,reason:"depth"};
  candidates.sort((a,b)=>Number(a.u-b.u));
  if(!candidates.length)return {ok:false,trace,reason:"no candidate"};
  // branch on lowest single-condition bound, with preference for largest prime (high Simpson toll)
  const Q=candidates[0].Q,st=state();
  const yes=dfs(pattern,[...forced,Q],depth+1);
  restore(st);
  forbid([Q]);const no=dfs(pattern,forced,yes.ok?depth:depth+1);
  restore(st);
  return {ok:no.ok&&yes.ok,trace,Q,no,yes};
 }
 return {ok:false,trace,reason:"round cap"};
}
for(let i=0;i<patterns.length;i++){

 const pattern=patterns[i];fixed=originalFixed.slice();allowed.set(originalAllowed);forbidden.length=0;
 const t=dfs(pattern);traces.push({i,phase:pattern.phase,...t});
 console.log(i,pattern.phase.join(","),t.ok?'excluded':'failed',t.trace.length,t.trace.at(-1)?.upper, "branch",t.Q);
 if(!t.ok)fails++;
}

let nodes=0,branches=0,leaves=0,proofLeaves=0,densityLeaves=0,forcedLeaves=0,otherLeaves=0,maxTerminal=0n,minTerminal=S,maxDepth=0;
function summarize(z,depth=0){
 nodes++;maxDepth=Math.max(maxDepth,depth);
 if(z.Q!==undefined){branches++;summarize(z.no,depth+1);summarize(z.yes,depth+1);return;}
 leaves++;
 if(!z.ok)return;
 proofLeaves++;
 let t;
 if(z.reason==="forced union"){forcedLeaves++;t=BigInt(z.terminal);}
 else if(z.reason==="forced excluded"){otherLeaves++;return;}
 else {densityLeaves++;t=BigInt(z.trace.at(-1).upper);}
 if(t>=S)throw Error("bad terminal bound");
 if(t>maxTerminal)maxTerminal=t;if(t<minTerminal)minTerminal=t;
}
for(const z of traces)summarize(z);
const summary={K,h,patterns:patterns.length,fails,nodes,branches,leaves,proofLeaves,densityLeaves,forcedLeaves,otherLeaves,maxDepth,minTerminal:minTerminal.toString(),maxTerminal:maxTerminal.toString()};
console.log(JSON.stringify({summary,traces}));

if(fails)process.exit(2);
