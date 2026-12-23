// Revised exact certificate: 10,000 consecutive bad rows in each of
// 2^(n+i)+3 and 2^(n+i)-3, private also against every ±1 label.
// Run node dyadic-four-shift-cross-private-10000-bank.cjs [--bank] [--representative].
// No dependencies. The search proposes witnesses; separate exact checks
// certify the bank and the actual CRT representative.
"use strict";
const H=10000, P=2000000, K=60, B=1, L=2*P, cs=[3,-3];
function assert(ok,msg="assertion failed"){if(!ok)throw Error(msg)}
function mod(a,m){let r=a%m;return r<0?r+m:r}
function modB(a,m){let r=a%m;return r<0n?r+m:r}
function pow(a,n,p){let z=1;a=mod(a,p);while(n){if(n%2)z=z*a%p;a=a*a%p;n=Math.floor(n/2)}return z}
function powB(a,n,p){let z=1n;a=modB(a,p);n=BigInt(n);while(n){if(n&1n)z=z*a%p;a=a*a%p;n>>=1n}return z}
function gcd(a,b){while(b){const t=a%b;a=b;b=t}return a<0n?-a:a}
function inv(a,m){let z=0n,x=1n,r=m,s=a;while(s){const q=r/s;[r,s]=[s,r-q*s];[z,x]=[x,z-q*x]}assert(r===1n,"CRT coprimality");return modB(z,m)}
function dlog(b,d,p){
  const m=Math.ceil(Math.sqrt(d)), tbl=new Map;let v=1;
  for(let j=0;j<m;j++){tbl.set(v,j);v=v*2%p}
  const f=pow(2,(d-(m%d))%d,p);v=b;
  for(let i=0;i<=m;i++){const j=tbl.get(v);if(j!==undefined){const u=(i*m+j)%d;assert(pow(2,u,p)===b,"discrete log");return u}v=v*f%p}
  throw Error("missing discrete log");
}
const sieve=new Uint8Array(L+1);
for(let i=2;i*i<=L;i++)if(!sieve[i])for(let j=i*i;j<=L;j+=i)sieve[j]=1;
function prime(x){return x>=2&&!sieve[x]}
const rows=[], buckets=new Map;
function key(c,f,u){return c+":"+f+":"+u}
for(let k=2;k<=K;k+=2){
  for(let r=Math.ceil((P-1)/k);r<=Math.floor((L-1)/k);r++)if(prime(r)){
    const p=k*r+1;if(!prime(p)||pow(2,k,p)===1)continue;
    let f=k;
    for(let z=2;z<=f;z++)while(f%z===0&&pow(2,r*(f/z),p)===1)f/=z;
    const d=r*f,candidates={};
    for(const c of cs){
      const b=mod(-c,p);if(!b||pow(b,d,p)!==1)continue;
      const y=pow(2,r,p),t=pow(b,r,p);let v=1,u=0;
      while(u<f&&v!==t){v=v*y%p;u++}
      assert(u<f,"small phase");candidates[c]=u;
    }
    if(Object.keys(candidates).length){
      const row={p,r,k,f,d,candidates};rows.push(row);
      for(const c of cs)if(Object.hasOwn(candidates,c)){
        const ky=key(c,f,candidates[c]);if(!buckets.has(ky))buckets.set(ky,[]);
        buckets.get(ky).push(row);
      }
    }
  }
}
function exact(root,c){
  const {p,r,f,d}=root,pp=BigInt(p),p2=pp*pp,p3=p2*pp,b=mod(-c,p),u=dlog(b,d,p);
  const a=powB(2n,d,p2);if(a===1n)return null;
  assert((a-1n)%pp===0n,"tame order");
  const x=powB(2n,u,p2),rhs=-BigInt(c)-x;
  assert(rhs%pp===0n,"tame residue");
  const denom=Number((x%pp)*((a-1n)/pp)%pp),invv=pow(denom,p-2,p);
  const t=Number(modB(rhs/pp,pp)*BigInt(invv)%pp),u2=u+t*d;let u3=u2;
  assert(modB(powB(2n,u2,p2)+BigInt(c),p2)===0n,"square lift");
  if(modB(powB(2n,u3,p3)+BigInt(c),p3)===0n)u3+=p*d;
  const z3=modB(powB(2n,u3,p3)+BigInt(c),p3);
  assert(z3!==0n&&z3%p2===0n,"exact depth");
  return {u,u3,w:Number(z3/p2)};
}
const used=new Set, chosen=[], failed=[], labels=[];
const indices=new Map([...buckets.keys()].map(k=>[k,0]));let reject=0, crossReject=0;
for(const c of cs)for(let i=1;i<=H;i++){
  const ks=[];let cnt=0;
  for(let f=K;f>=1;f--){const ky=key(c,f,(i+B)%f),bs=buckets.get(ky);if(bs){ks.push(ky);cnt+=bs.length}}
  labels.push({c,i,ks,cnt});
}
labels.sort((a,b)=>a.cnt-b.cnt||a.c-b.c||a.i-b.i);
for(const v of labels){
  let winner;
  for(const ky of v.ks){
    let k=indices.get(ky);const bs=buckets.get(ky);
    while(k<bs.length){
      const row=bs[k++];if(used.has(row.r))continue;
      const x=exact(row,v.c);
      if(!x||(x.u-v.i)%row.r===0||(x.u3-v.i)%row.p===0){reject++;continue}
      const jm=mod(v.i-x.u,row.d), jp=row.d%2?0:mod(v.i+row.d/2-x.u,row.d);
      if((jm>=1&&jm<=H)||(jp>=1&&jp<=H)){crossReject++;continue}
      winner={p:row.p,r:row.r,f:row.f,d:row.d,i:v.i,c:v.c,...x};break;
    }
    indices.set(ky,k);if(winner)break;
  }
  if(winner){used.add(winner.r);chosen.push(winner)}else failed.push([v.c,v.i]);
}
assert(failed.length===0&&chosen.length===2*H,"incomplete bank");
chosen.sort((a,b)=>a.i-b.i||a.c-b.c);
let F=1n;for(const x of chosen)F=F/gcd(F,BigInt(x.f))*BigInt(x.f);
let N=BigInt(B), M=F;
for(const x of chosen){
  const p=BigInt(x.p),m=BigInt(x.r)*p*p,a=modB(BigInt(x.u3-x.i),m);
  assert(gcd(a,m)===1n,"not reduced");
  const t=modB((a-N%m)*inv(M%m,m),m);N+=M*t;M*=m;
}
assert(N>0n&&N<M&&N%F===1n,"CRT representative");
// Independent verifier: trial-division primality rather than the search sieve,
// exact BigInt exponentiation rather than number arithmetic, and direct
// evaluation of the reconstructed huge start modulo the actual p^3 orders.
function trialPrime(p){
  if(p<2)return false;if(p%2===0)return p===2;
  for(let k=3;k*k<=p;k+=2)if(p%k===0)return false;return true;
}
const seenP=new Set,seenR=new Set,seenLabel=new Set;
let minD=Infinity,minP=Infinity,maxP=0;
for(const x of chosen){
  const {p,r,f,d,c,i,u,u3,w}=x,pp=BigInt(p),rr=BigInt(r),dd=BigInt(d),p2=pp*pp,p3=p2*pp;
  assert(trialPrime(p)&&trialPrime(r)&&p>P&&p<L&&r>30000&&r<P,"primality/range");
  assert(!seenP.has(p)&&!seenR.has(r),"repeated primitive factor");seenP.add(p);seenR.add(r);
  const label=i+":"+c;
  assert(!seenLabel.has(label)&&i>=1&&i<=H&&(c===3||c===-3),"label");seenLabel.add(label);
  assert(d===r*f&&(p-1)%d===0&&f<=K&&d>2*H&&F%BigInt(f)===0n,"order/phase range");
  assert(u%f===(i+B)%f&&u3%d===u,"phase");
  assert(N%pp!==0n&&N%rr!==0n,"reduced wild rank");
  assert(powB(2n,dd,pp)===1n&&powB(2n,dd,p2)!==1n&&powB(2n,BigInt(f),pp)!==1n,"ordinary rank");
  for(let q=2;q<=f;q++)if(f%q===0&&trialPrime(q))assert(powB(2n,BigInt(d/q),pp)!==1n,"proper tame order");
  assert(powB(2n,BigInt(u),pp)===modB(-BigInt(c),pp),"independent tame log");
  const a=(N+BigInt(i))%(p2*dd);
  assert(a===BigInt(u3)%(p2*dd)&&M%(p2*dd)===0n,"actual CRT phase");
  assert(modB(powB(2n,a,p3)+BigInt(c),p3)===BigInt(w)*p2&&w>=1&&w<p,"actual exact depth 2");
  const n0=Number(N%dd);
  const jMinus=mod(-n0,d),jPlus=d%2?0:mod(d/2-n0,d);
  assert(!(jMinus>=1&&jMinus<=H)&&!(jPlus>=1&&jPlus<=H),"cross privacy vs ±1");
  let march=pow(2,Number((N+1n)%dd),p);for(let j=1;j<=H;j++){assert(march!==1&&march!==p-1,"direct cross privacy vs ±1");march=march*2%p}
  minD=Math.min(minD,d);minP=Math.min(minP,p);maxP=Math.max(maxP,p);
}
assert(seenLabel.size===2*H&&seenP.size===2*H&&seenR.size===2*H,"bank counts");
for(const r of seenR)assert(!seenP.has(r)&&F%BigInt(r)!==0n,"rank intersections");
for(const p of seenP)assert(F%BigInt(p)!==0n,"wild/phase intersections");
let fnv=14695981039346656037n;
const mask=(1n<<64n)-1n,q=1099511628211n;
const line=x=>[x.i,x.c,x.p,x.r,x.f,x.d,x.u,x.u3,x.w].join(",")+"\n";
for(const x of chosen)for(const ch of line(x))fnv=((fnv^BigInt(ch.charCodeAt(0)))*q)&mask;
const ns=N.toString(),ms=M.toString();
const result={H,labels:chosen.length,searchRows:rows.length,rankCount:new Set(rows.map(x=>x.r)).size,reject,crossReject,minD,minP,maxP,F:F.toString(),modDigits:ms.length,startDigits:ns.length,modBits:M.toString(2).length,startBits:N.toString(2).length,startHead:ns.slice(0,40),startTail:ns.slice(-40),modHead:ms.slice(0,40),modTail:ms.slice(-40),fnv:fnv.toString(16)};
assert(result.fnv==="8a28ee130bb51434"&&result.modDigits===368115&&result.startDigits===368115&&result.minD===130197&&result.crossReject===201,"reproduction mismatch");
console.log(JSON.stringify(result,null,2));
if(typeof process!=="undefined"&&process.argv.includes("--bank")){
  console.log("i,c,p,r,f,d,u,u3,w");
  for(const x of chosen)console.log(line(x).trimEnd());
}
if(typeof process!=="undefined"&&process.argv.includes("--representative")){
  console.log("N="+ns);console.log("M="+ms);
}
