// Exact monotone finite-cover exclusion for <=248 unknown base-two Wieferich owners.
// External explicit input: no unknown W below 6.7*10^15 (Dorais-Klyve 2011).
// Therefore every unknown W contributes >2^105 to its rank cyclotomic factor via p^2.
"use strict";
const B=50000,K=248,L=105,S=1000000000000n;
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
const cap=new Uint32Array(B+1),allowed=new Uint8Array(B+1),forbidden=[];
let fixed=[];
for(const p of ps){
  if(p>K+3)break;if(p===2)continue;
  let d=1,a=2;while(a!==1){a=a*2%p;d++}
  fixed.push(p*d); // all p<=251 are ordinary, verified below
  let pp=BigInt(p),x=1n,b=2n,n=BigInt(p-1);
  for(;n;n>>=1n,b=b*b%(pp*pp))if(n&1n)x=x*b%(pp*pp);
  if(x===1n)throw Error("unexpected nonordinary small prime");
}
fixed.push(364,1755); // overcount by including both known Wieferich owners
for(let d=2;d<=B;d++){
  if(maxp[d]<=K+3){cap[d]=Math.floor((phi[d]+1)/L);allowed[d]=1}
}
// Upper bound in units 1/S, forcing >=r unknown slots divisible by Q.
// Tail d>B is relaxed to unlimited weight 1/(B+1).
function bound(Q=1,r=0){
  const forced=new Map();let left=r,total=0n;
  for(let d=Q===1?2:Q;Q!==1&&d<=B&&left;d+=Q){
    if(!allowed[d])continue;
    const take=Math.min(cap[d],left);
    if(take){total+=BigInt(take)*w[d];forced.set(d,take);left-=take}
  }
  total+=BigInt(left)*w[B+1];left=K-r;
  for(let d=2;d<=B&&left;d++){
    if(!allowed[d])continue;
    const take=Math.min(cap[d]-(forced.get(d)||0),left);
    if(take){total+=BigInt(take)*w[d];left-=take}
  }
  total+=BigInt(left)*w[B+1];
  return total+fixed.reduce((a,m)=>a+up(m),0n);
}
const trace=[];
for(;;){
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
  if(!nf.length)throw Error("relaxation did not exclude cover");
  trace.push({upper:v.toString(),eliminated:nf});
  for(const Q of nf){
    if(forbidden.some(x=>Q%x===0))continue;
    forbidden.push(Q);
    for(let d=Q;d<=B;d+=Q)allowed[d]=0;
    fixed=fixed.filter(m=>m%Q!==0);
  }
}
const actual={K,B,L,trace,remainingFixedPeriods:fixed};
if(trace.length!==8||trace[trace.length-1].upper!=="940961807564")throw Error("certificate mismatch");
console.log(JSON.stringify(actual,null,2));
