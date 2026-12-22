"use strict";
// Exact BigInt resultants and Hensel checks; no factorization of factorial values.
function run() {

function abs(x){return x<0n?-x:x}
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function trim(a){while(a.length>1&&a[a.length-1]===0n)a.pop();return a}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function poly(h,s=0){let a=[1n];for(let i=1;i<=h;i++)a=mul(a,[BigInt(s+i),1n]);a[0]-=1n;return a}
function respoly(f,g){
  let num=1n,den=1n;
  while(true){
    let m=f.length-1,n=g.length-1;
    if(m<n){[f,g]=[g,f];continue}
    if(n===0){if(g[0]===0n)return 0n;num*=abs(g[0])**BigInt(m);if(num%den!==0n)throw Error("nonintegral");return num/den}
    let b=g[n],r=f.slice(),d=m-n+1;
    for(let t=m;t>=n;t--){
      let a=r[t]||0n;
      for(let j=0;j<=t;j++)r[j]*=b;
      for(let j=0;j<=n;j++)r[t-n+j]-=a*g[j];
      r.pop();
    }
    trim(r); if(r.length===1&&r[0]===0n)return 0n;
    let c=0n;for(let a of r)c=gcd(c,a); if(c===0n)throw Error("zero");
    for(let i=0;i<r.length;i++)r[i]/=c;
    let k=r.length-1,e=m-n*d-k;
    num*=c**BigInt(n);if(e>=0)num*=abs(b)**BigInt(e);else den*=abs(b)**BigInt(-e);
    let z=gcd(num,den);num/=z;den/=z;
    [f,g]=[g,r];
  }
}
const cache=new Map;function res(h,k,s=h){let key=h+","+k+","+s;if(cache.has(key))return cache.get(key);let v=respoly(poly(h),poly(k,s));cache.set(key,v);return v}



const primes=[];for(let p=2;p<=300;p++){let ok=true;for(let d=2;d*d<=p;d++)if(p%d===0){ok=false;break}if(ok)primes.push(BigInt(p))}
function rough(G,span){for(let p of primes){if(p>BigInt(span))break;while(G%p===0n)G/=p;}return G}
function squarePrimes(x){if(x>1000000000000n)return null;let ps=[];for(let p=2n;p*p<=x;p+=(p===2n?1n:2n)){if(x%p===0n){x/=p;if(x%p===0n)ps.push(Number(p));while(x%p===0n)x/=p;}}return ps}
function checkLifts(h,k,l,p){
 if(p>100000)return {p,unresolved:true};
 let span=h+k+l,ordinary=[],lift=[],physical=[],bp=BigInt(p),B=bp*bp;
 function ev(s,d,r,t=0){let f=1n,x=BigInt(r)+bp*BigInt(t);for(let j=1;j<=d;j++)f=f*(x+BigInt(s+j))%B;return (f+B-1n)%B}
 for(let r=0;r<p;r++){
  if(![ev(0,h,r),ev(h,k,r),ev(h+k,l,r)].every(v=>v%bp===0n))continue;
  ordinary.push(r);
  let aa=[ev(0,h,r),ev(h,k,r),ev(h+k,l,r)].map(v=>v/bp%bp);
  let bb=[ev(0,h,r,1),ev(h,k,r,1),ev(h+k,l,r,1)].map((v,i)=>((v/bp-aa[i])%bp+bp)%bp);
  let t=-1,i=bb.findIndex(v=>v!==0n);
  if(i<0){if(aa.every(v=>v===0n))t=0;}
  else {for(let z=0;z<p;z++)if((aa[i]+BigInt(z)*bb[i])%bp===0n){t=z;break}}
  if(t>=0&&aa.every((a,i)=>(a+BigInt(t)*bb[i])%bp===0n)){
    if(![ev(0,h,r,t),ev(h,k,r,t),ev(h+k,l,r,t)].every(v=>v===0n))throw Error("lift mismatch");
    lift.push([r,t,i<0?"all":"unique"]);if(t===0&&r>=1&&r+span<p)physical.push(r);
  }
 }
 return {h,k,l,p,span,ordinary,lift,physical}
}


let K=40,total=0,rough2=0,rough5=0,roughAll=0,square=0,unresolved=[],nontrivial=[],candidates=[];
for(let h=2;h<=K;h++)for(let k=2;k<=K;k++)for(let l=2;l<=K;l++){
 total++;
 const span=h+k+l;
 let G=rough(gcd(res(h,k),res(k,l)),span);
 if(G===1n)continue;rough2++;
 for(let [a,b,s] of [[h+k,l,h+k],[h,k+l,h],[h,l,h+k]]){G=gcd(G,res(a,b,s));if(G===1n)break}
 if(G===1n)continue;rough5++;
 let ps=squarePrimes(G);
 if(ps&&ps.length===0){nontrivial.push([h,k,l,G.toString()]);continue}
 let ints=[[0,h],[h,k],[h+k,l],[0,h+k],[h,k+l],[0,span]];
 for(let i=0;i<ints.length;i++)for(let j=i+1;j<ints.length;j++){
  let [a,m]=ints[i],[b,n]=ints[j];
  if(G!==1n)G=gcd(G,res(m,n,b-a));
 }
 if(G===1n)continue;roughAll++;
 ps=squarePrimes(G)
 if(ps===null)unresolved.push([h,k,l,G.toString(),"large rough"])
 else if(ps.length===0)nontrivial.push([h,k,l,G.toString()])
 else {
  square++;
  for(let p of ps){let o=checkLifts(h,k,l,p);candidates.push({G:G.toString(),...o});if(o.unresolved||o.lift.length)unresolved.push([h,k,l,G.toString(),o])}
 }
}
return {K,total,rough2,rough5,roughAll,square,unresolved,candidates,nontrivialCount:nontrivial.length,cache:cache.size}


}
const result=run();
if(result.K!==40 || result.total!==59319 || result.rough2!==641 || result.rough5!==115 || result.roughAll!==2 || result.square!==2 || result.unresolved.length || result.nontrivialCount!==113) throw Error('unexpected certificate totals');
const candidates = result.candidates.map(x=>[x.h,x.k,x.l,x.p,x.ordinary,x.lift]);
if(JSON.stringify(candidates)!==JSON.stringify([[10,32,10,71,[9],[]],[24,30,24,83,[],[]]])) throw Error('unexpected lift candidates');
console.log(JSON.stringify(result,null,2));
