// Exact finite ordinary/Wieferich order-bank checker for base 2.
// Node >=18. N is fixed at 10^7, so all Number modular multiplications
// use exact integers less than 10^14 < 2^53. Wild lifts and products are BigInt.
"use strict";
const N=10000000, sf=new Uint32Array(N+1), ps=[];
for(let i=2;i<=N;i++){
  if(!sf[i]){sf[i]=i;ps.push(i)}
  for(const p of ps){if(i*p>N||p>sf[i])break;sf[i*p]=p}
}
function pow(a,n,m){let x=1;for(;n;n=Math.floor(n/2),a=a*a%m)if(n%2)x=x*a%m;return x}
function bp(a,n,m){let x=1n;for(;n;n>>=1n,a=a*a%m)if(n&1n)x=x*a%m;return x}
function product(P){
  while(P.length>1){
    let Q=[];
    for(let i=0;i<P.length;i+=2)Q.push(i+1<P.length?P[i]*P[i+1]:P[i]);
    P=Q;
  }
  return P[0]||1n;
}
let counts=[0,0,0],non=[],hash=[0xcbf29ce484222325n,0xcbf29ce484222325n],mask=(1n<<64n)-1n;
let P=[],P2=[],safe1=[],safe2=[],den=[];
for(const p of ps){
  if(p===2)continue;
  let n=p-1,d=p-1;
  while(n>1){
    let q=sf[n];
    while(d%q===0&&pow(2,d/q,p)===1)d/=q;
    while(n%q===0)n/=q;
  }
  let pp=BigInt(p),w=bp(2n,BigInt(p-1),pp*pp)===1n;
  if(w)non.push({p,d});
  let Q=w?pp*pp:pp,D=BigInt(d),S=D*(d%2===1?2n:1n),a=Q-D,b=Q-S;
  safe1.push(a);safe2.push(b);den.push(Q);
  if(!w&&d===p-1){counts[0]++;P.push(pp);hash[0]=((hash[0]^pp)*0x100000001b3n)&mask}
  if(!w&&(d===p-1||(d%2===1&&2*d===p-1))){
    counts[1]++;P2.push(pp);hash[1]=((hash[1]^pp)*0x100000001b3n)&mask
  }
  if(!w)counts[2]++;
}
const summary=[P,P2,safe1,safe2,den].map(v=>{
  let s=product(v).toString();
  return {digits:s.length,first20:s.slice(0,20)};
});
const expected={
  N:10000000,primes:664579,counts:[248491,372985,664576],
  non:[{p:1093,d:364},{p:3511,d:1755}],
  hash:["f3e771db599aa508","7b3dff32649ac802"],
  summary:[
    {digits:1622975,first20:"99186312028341847003"},
    {digits:2436176,first20:"84128088606397032010"},
    {digits:2642478,first20:"29739053299778119868"},
    {digits:1862781,first20:"16368843391144716844"},
    {digits:4340858,first20:"32092200788035982157"}
  ]
};
const actual={N,primes:ps.length,counts,non,hash:hash.map(x=>x.toString(16)),summary};
if(JSON.stringify(actual)!==JSON.stringify(expected)) throw Error("certificate mismatch: "+JSON.stringify(actual));
console.log(JSON.stringify(actual,null,2));
