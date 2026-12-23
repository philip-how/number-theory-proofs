// Deterministic exact certificate for prime-order ordinary witness banks
// for fixed dyadic shifts c=+3 and c=-3.
// Run: node dyadic-prime-order-progression-banks.cjs [--bank]
// Search arithmetic modulo p uses exact Number products (<2^53).
// Independent trial-division and BigInt checks certify all selected entries.
"use strict";
const P=20000000, K=120, L=2*P;
function assert(ok,msg="assertion failed"){if(!ok)throw Error(msg)}
function pow(a,n,p){let z=1;a=(a%p+p)%p;while(n){if(n%2)z=z*a%p;a=a*a%p;n=Math.floor(n/2)}return z}
function powB(a,n,p){let z=1n;a=(a%p+p)%p;n=BigInt(n);while(n){if(n&1n)z=z*a%p;a=a*a%p;n>>=1n}return z}
function trialPrime(p){if(p<2)return false;if(p%2===0)return p===2;for(let k=3;k*k<=p;k+=2)if(p%k===0)return false;return true}
const sieve=new Uint8Array(L+1);
for(let i=2;i*i<=L;i++)if(!sieve[i])for(let j=i*i;j<=L;j+=i)sieve[j]=1;
function prime(x){return x>=2&&!sieve[x]}
const plus=[],minus=[];let baseOrderCount=0,reject2=0,reject3=0;
for(let k=2;k<=K;k+=2){
  for(let r=Math.ceil((P-1)/k);r<=Math.floor((L-1)/k);r++)if(prime(r)){
    const p=k*r+1;if(!prime(p)||pow(2,r,p)!==1)continue;
    baseOrderCount++;
    const c=pow(-3,r,p)===1?3:pow(3,r,p)===1?-3:0;
    if(!c)continue;
    const pp=BigInt(p),p2=pp*pp;
    if(powB(2n,r,p2)===1n){reject2++;continue}
    if(powB(3n,p-1,p2)===1n){reject3++;continue}
    (c===3?plus:minus).push({p,r,k,c});
  }
}
const used=new Set,A=[],B=[];
for(const x of plus)if(!used.has(x.r)){used.add(x.r);A.push(x)}
for(const x of minus)if(!used.has(x.r)){used.add(x.r);B.push(x)}
assert(A.length===2130&&B.length===23982,"bank count");
const seenP=new Set,seenR=new Set;
let minP=L,maxP=P,minPlusR=P,minMinusR=P;
let totalCeil=0n,stats=[];
for(const [c,rows,e] of [[3,A,13996],[-3,B,167262]]){
  let num=1n,den=1n,R=1n,sumCeil=0n,minR=P;
  for(const x of rows){
    const {p,r,k}=x,pp=BigInt(p),rr=BigInt(r);
    assert(x.c===c&&trialPrime(p)&&trialPrime(r),"independent prime check");
    assert(p===k*r+1&&k>=2&&k<=K&&k%2===0&&p>P&&p<L&&r>160000&&r<P,"shape/range");
    assert(!seenP.has(p)&&!seenR.has(r),"disjoint pairs");seenP.add(p);seenR.add(r);
    assert(powB(2n,rr,pp)===1n&&2n%pp!==1n,"prime order");
    assert(powB(BigInt(-c),rr,pp)===1n&&((BigInt(-c)%pp+pp)%pp)!==1n,"nontrivial tame log");
    assert(powB(2n,rr,pp*pp)!==1n&&powB(3n,pp-1n,pp*pp)!==1n,"ordinary and nonzero square exponent");
    const a=pp+rr-1n,b=pp*rr;
    num*=a;den*=b;R*=rr;sumCeil+=(10n**12n*a+b-1n)/b;
    minP=Math.min(minP,p);maxP=Math.max(maxP,p);minR=Math.min(minR,r);
  }
  if(c===3)minPlusR=minR;else minMinusR=minR;
  assert(10n**BigInt(e)*num<den,"delta upper bound");
  if(c===3)assert(2n*10n**13996n*num<den,"plus half bound");
  else assert(2n*10n**13996n*num<den,"minus half bound");
  totalCeil+=sumCeil;
  const rs=R.toString();
  stats.push({c,bank:rows.length,minR,Rdigits:rs.length,Rhead:rs.slice(0,40),Rtail:rs.slice(-40),deltaBoundExponent:e,sumCeil:sumCeil.toString()});
}
for(const r of seenR)assert(!seenP.has(r),"cross pair intersection");
const rows=[...A,...B].sort((x,y)=>x.c-y.c||x.p-y.p);
// For every prime-order bank pair, check reducedness of shifted end exponent n=u+i
// for all offsets i=0,...,2129 (+3) and 0,...,23981 (−3). Use the Fermat quotient for the wild condition.
const Hplus=2130,Hminus=23982,offsetBad={3:[], "-3":[]},offsetCounts={3:new Uint16Array(Hplus),"-3":new Uint16Array(Hminus)};
let offsetTests=0;
for(const {c,p,r} of rows){
  const P=BigInt(p),M=P*P;
  const q2=Number((powB(2n,p-1,M)-1n)/P),q3=Number((powB(3n,p-1,M)-1n)/P);
  let t=(-c+p)%p,w=q3,H=c===3?Hplus:Hminus;
  assert(q2>0&&q3>0,"nonzero Fermat quotient");
  for(let i=0;i<H;i++){
    const tame=t===1,wild=w===0;
    if(tame||wild){offsetCounts[c][i]++;offsetBad[c].push([p,i,tame?"tame":"",wild?"wild":""])}
    t*=2;if(t>=p)t-=p;w+=q2;if(w>=p)w-=p;offsetTests++;
  }
}
assert(offsetTests===579673224,"offset test count");
for(const c of [3,-3])assert(offsetCounts[c][0]===0&&Math.max(...offsetCounts[c])===1,"offset Hall condition");
assert(offsetBad[3].length===1&&offsetBad[-3].length===63,"offset failure counts");
let fnv=14695981039346656037n;const mask=(1n<<64n)-1n,q=1099511628211n;
const line=x=>[x.c,x.p,x.r,x.k].join(",")+"\n";
for(const x of rows)for(const ch of line(x))fnv=((fnv^BigInt(ch.charCodeAt(0)))*q)&mask;
assert(fnv.toString(16)==="568e4928e8a2e4cf"&&totalCeil===3425268695n,"reproduction mismatch");
console.log(JSON.stringify({P,K,baseOrderCount,plusCandidates:plus.length,minusCandidates:minus.length,reject2,reject3,stats,minP,maxP,distinctPairs:rows.length,offsetTests,offsetBad,totalCeil:totalCeil.toString(),allUntouchedLowerNumerator:(10n**12n-totalCeil).toString(),densityDenominator:"1000000000000",checksum:fnv.toString(16)},null,2));
if(typeof process!=="undefined"&&process.argv.includes("--bank")){
  console.log("c,p,r,k");for(const x of rows)console.log(line(x).trimEnd());
}
