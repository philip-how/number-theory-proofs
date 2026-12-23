// Exact upper reciprocal mass through 10^7 and exact small-period menu count.
"use strict";
const N=10000000,sf=new Uint32Array(N+1),ps=[];
for(let i=2;i<=N;i++){
  if(!sf[i]){sf[i]=i;ps.push(i)}
  for(const p of ps){if(i*p>N||p>sf[i])break;sf[i*p]=p}
}
function pow(a,n,m){let x=1;for(;n;n=Math.floor(n/2),a=a*a%m)if(n%2)x=x*a%m;return x}
function bp(a,n,m){let x=1n;for(;n;n>>=1n,a=a*a%m)if(n&1n)x=x*a%m;return x}
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a}
const S=1000000000000n;
let upper=0n,lower=0n,ordinaryCount=0,bank=[],M=1;
for(const p of ps){
  if(p===2)continue;
  let n=p-1,d=p-1;
  while(n>1){
    let q=sf[n];while(d%q===0&&pow(2,d/q,p)===1)d/=q;
    while(n%q===0)n/=q;
  }
  let pp=BigInt(p);
  if(bp(2n,BigInt(p-1),pp*pp)===1n)continue;
  let m=pp*BigInt(d);ordinaryCount++;upper+=(S+m-1n)/m;lower+=S/m;
  if(p<=17){bank.push([p,d,p*d]);M=M*(p*d)/gcd(M,p*d)}
}
let clear=0;
for(let n=0;n<M;n++){
  let ok=true;
  for(const [p,d,m] of bank){
    for(let j of [0,1]){
      let a=(n-j+m)%m;
      if(a===0||(d%2===0&&a===m/2)){ok=false;break}
    }
    if(!ok)break;
  }
  if(ok)clear++;
}
const actual={N,ordinaryCount,upper:upper.toString(),lower:lower.toString(),bank,M,clear};
const expected={N:10000000,ordinaryCount:664576,upper:"317334955668",lower:"317334291093",
  bank:[[3,2,6],[5,4,20],[7,3,21],[11,10,110],[13,12,156],[17,8,136]],
  M:2042040,clear:516516};
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("certificate mismatch "+JSON.stringify(actual));
console.log(JSON.stringify(actual,null,2));
