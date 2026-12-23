// Prime-exponent generator-target bank; exact arithmetic, Node >=18.
"use strict";
const N=10000000,sf=new Uint32Array(N+1),ps=[];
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
let den=[],a=[],b=[];
for(const p of ps){
  if(p===2)continue;
  let n=p-1,d=p-1;
  while(n>1){
    let q=sf[n];
    while(d%q===0&&pow(2,d/q,p)===1)d/=q;
    while(n%q===0)n/=q;
  }
  let ph=d,t=d;
  while(t>1){
    let q=sf[t];
    ph=ph/q*(q-1);
    while(t%q===0)t/=q;
  }
  let pp=BigInt(p),w=bp(2n,BigInt(p-1),pp*pp)===1n;
  let m=BigInt(d)*(w?1n:pp),phi=BigInt(ph)*(w?1n:pp-1n),q=pp*pp;
  let phi2=phi*(m%4n===0n?1n:2n);
  den.push(q);a.push(q-phi);b.push(q-phi2);
}
const summary=[den,a,b].map(v=>{
  let s=product(v).toString();
  return {digits:s.length,first20:s.slice(0,20)};
});
const actual={N,primes:ps.length,summary};
const expected={N:10000000,primes:664579,summary:[
  {digits:8681702,first20:"69935392827927895946"},
  {digits:8584349,first20:"35485011957994334153"},
  {digits:8261901,first20:"17465249605724513993"}
]};
if(JSON.stringify(actual)!==JSON.stringify(expected)) throw Error("certificate mismatch "+JSON.stringify(actual));
console.log(JSON.stringify(actual,null,2));
