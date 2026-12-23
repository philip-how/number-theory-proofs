// Standalone certificate for simultaneous fixed-shift prime-order progression banks.
"use strict";
const P=20000000,L=2*P,K=120,B=36;
function assert(ok,msg="assertion failed"){if(!ok)throw Error(msg)}
function pow(a,n,p){let z=1;a=(a%p+p)%p;while(n){if(n%2)z=z*a%p;a=a*a%p;n=Math.floor(n/2)}return z}
function powB(a,n,p){let z=1n;a=(a%p+p)%p;n=BigInt(n);while(n){if(n&1n)z=z*a%p;a=a*a%p;n>>=1n}return z}
function trialPrime(p){if(p<2)return false;if(p%2===0)return p===2;for(let k=3;k*k<=p;k+=2)if(p%k===0)return false;return true}
const sieve=new Uint8Array(L+1);
for(let i=2;i*i<=L;i++)if(!sieve[i])for(let j=i*i;j<=L;j+=i)sieve[j]=1;
function prime(x){return x>=2&&!sieve[x]}
let candidateCount=0;const pool=[],usedR=new Set();
for(let k=2;k<=K;k+=2)for(let r=Math.ceil((P-1)/k);r<=Math.floor((L-1)/k);r++){
  const p=k*r+1;if(!prime(r)||!prime(p)||pow(2,r,p)!==1)continue;candidateCount++;
  if(usedR.has(r)||powB(2n,r,BigInt(p)**2n)===1n)continue;
  usedR.add(r);pool.push({p,r,k});
}
const cs=Array.from({length:201},(_,i)=>i-100).filter(c=>Math.abs(c)>=2&&!(c>0&&(c&(c-1))===0));
const bs=Object.fromEntries(cs.map(c=>[c,[]])),spf=new Uint8Array(101);
for(let q=2;q<=100;q++)if(!spf[q])for(let i=q;i<=100;i+=q)if(!spf[i])spf[i]=q;
for(let j=0;j<pool.length;j++){
  const {p,r}=pool[j],v=Array(101);v[1]=1;
  for(let x=2;x<=100;x++)v[x]=spf[x]===x?pow(x,r,p):v[spf[x]]*v[x/spf[x]]%p;
  for(let x=2;x<=100;x++){if(v[x]===1)bs[-x].push(j);if(v[x]===p-1&&bs[x])bs[x].push(j)}
}
assert(cs.length===192&&candidateCount===39269&&pool.length===39175,"candidate counts");
assert([9,18,36,72].every(c=>bs[c].length===144&&bs[c].every((x,i)=>x===bs[9][i])),"identical minimum pools");
cs.sort((a,b)=>bs[a].length-bs[b].length||a-b);
const used=new Set(),rows=[];
for(const c of cs){
  let n=0;
  for(const j of bs[c]){if(used.has(j))continue;const {p,r,k}=pool[j];
    if(powB(BigInt(Math.abs(c)),p-1,BigInt(p)**2n)===1n)continue;
    used.add(j);rows.push({c,p,r,k});if(++n===B)break
  }
  assert(n===B,"incomplete assignment for "+c);
}
// Independent trial division and BigInt conditions for all selected pairs.
const seen=new Set(),count={},sum={};
let minP=L,maxP=P,minR=P,maxR=0,totalCeil=0n,prod=1n;
for(const {c,p,r,k} of rows){
  const pp=BigInt(p),rr=BigInt(r),p2=pp*pp,a=pp+rr-1n,b=pp*rr;
  assert(trialPrime(p)&&trialPrime(r)&&p===k*r+1&&p>P&&p<L&&r>160000&&r<P,"prime shape");
  assert(!seen.has(p)&&!seen.has(r),"global collision");seen.add(p);seen.add(r);
  assert(powB(2n,r,pp)===1n&&powB(BigInt(-c),r,pp)===1n&&BigInt(-c)%pp!==1n,"target log");
  assert(powB(2n,r,p2)!==1n&&powB(BigInt(Math.abs(c)),p-1,p2)!==1n,"ordinary");
  minP=Math.min(minP,p);maxP=Math.max(maxP,p);minR=Math.min(minR,r);maxR=Math.max(maxR,r);
  count[c]=(count[c]||0)+1;sum[c]=(sum[c]||0n)+(10n**12n*a+b-1n)/b;totalCeil+=(10n**12n*a+b-1n)/b;
}
assert(rows.length===6912&&cs.every(c=>count[c]===36),"final bank counts");
let minProduct=null,minProductC=0;
for(const c of cs){
  let R=1n,num=1n,den=1n;
  for(const x of rows)if(x.c===c){const p=BigInt(x.p),r=BigInt(x.r);R*=r;num*=p+r-1n;den*=p*r;}
  if(minProduct===null||R<minProduct){minProduct=R;minProductC=c;}
  assert(192n*10n**210n*num<den,"density bound for "+c);
}
assert(minProduct.toString().length===214&&minProductC===72&&totalCeil===1180471049n,"exact modulus size/density summary");
// Every selected pair has reduced lifted exponent after any of the offsets -35,...,0.
let offsetTests=0;
for(const {c,p,r} of rows){
  const pp=BigInt(p),M=pp*pp,tar=((BigInt(-c)%pp)+pp)%pp;
  const a=powB(BigInt(Math.abs(c)),p-1,M),w=powB(2n,p-1,M);
  let t=1n,wt=1n;
  for(let k=0;k<B;k++){
    assert(t*tar%pp!==1n&&wt*a%M!==1n,"nonreduced offset phase");
    t=t*2n%pp;wt=wt*w%M;offsetTests++;
  }
}
assert(offsetTests===248832,"offset test count");
rows.sort((a,b)=>a.c-b.c||a.p-b.p);
let fnv=14695981039346656037n;const mask=(1n<<64n)-1n,q=1099511628211n,line=x=>[x.c,x.p,x.r,x.k].join(",")+"\n";
for(const x of rows)for(const ch of line(x))fnv=((fnv^BigInt(ch.charCodeAt(0)))*q)&mask;
assert(fnv.toString(16)==="13f9974bbe10a242","checksum reproducibility");
console.log(JSON.stringify({candidateCount,pool:pool.length,shifts:cs.length,perShift:B,selected:rows.length,minimumMembership:144,offsetTests,minP,maxP,minR,maxR,totalCeil:totalCeil.toString(),minProductC,minProductDigits:minProduct.toString().length,minProductHead:minProduct.toString().slice(0,20),checksum:fnv.toString(16)},null,2));
if(typeof process!=="undefined"&&process.argv.includes("--bank")){console.log("c,p,r,k");for(const x of rows)console.log(line(x).trimEnd())}
