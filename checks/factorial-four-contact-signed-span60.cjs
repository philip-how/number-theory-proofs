"use strict";
// Exact integer signed-transfer certificate, span ≤60.
function run(S,minSpan) {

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

function polys(h,s,eta){let a=[1n];for(let i=1;i<=h;i++)a=mul(a,[BigInt(s+i),1n]);a[0]-=BigInt(eta);return a}
const cache=new Map;
function res(h,k,s,e1,e2){let key=[h,k,s,e1,e2].join(",");if(cache.has(key))return cache.get(key);let v=respoly(polys(h,0,e1),polys(k,s,e2));cache.set(key,v);return v}
function rough(G,span){if(G===0n)throw Error("adjacent pair resultant zero");for(let d=2;d<=span;d++){let b=BigInt(d);while(G%b===0n)G/=b;}return G}
function squarePrimes(x){if(x>1000000000000n)return null;let ps=[];for(let p=2n;p*p<=x;p+=(p===2n?1n:2n)){if(x%p===0n){x/=p;if(x%p===0n)ps.push(Number(p));while(x%p===0n)x/=p;}}return ps}
function checkLifts(h,k,l,e1,e2,e3,p){
 if(p>100000)return {p,unresolved:true};
 let span=h+k+l,ordinary=[],lift=[],physical=[],bp=BigInt(p),B=bp*bp;
 function ev(s,d,eta,r,t=0){let f=1n,x=BigInt(r)+bp*BigInt(t);for(let j=1;j<=d;j++)f=f*(x+BigInt(s+j))%B;return (f+B-BigInt(eta))%B}
 for(let r=0;r<p;r++){
  let v=[ev(0,h,e1,r),ev(h,k,e2,r),ev(h+k,l,e3,r)]
  if(!v.every(v=>v%bp===0n))continue;
  ordinary.push(r)
  let aa=v.map(v=>v/bp%bp);
  let bb=[ev(0,h,e1,r,1),ev(h,k,e2,r,1),ev(h+k,l,e3,r,1)].map((v,i)=>((v/bp-aa[i])%bp+bp)%bp)
  let t=-1,i=bb.findIndex(v=>v!==0n)
  if(i<0){if(aa.every(v=>v===0n))t=0}
  else {for(let z=0;z<p;z++)if((aa[i]+BigInt(z)*bb[i])%bp===0n){t=z;break}}
  if(t>=0&&aa.every((a,i)=>(a+BigInt(t)*bb[i])%bp===0n)){
    if(![ev(0,h,e1,r,t),ev(h,k,e2,r,t),ev(h+k,l,e3,r,t)].every(v=>v===0n))throw Error("lift mismatch");
    lift.push([r,t,i<0?"all":"unique"]);if(t===0&&r>=1&&r+span<p)physical.push(r)
  }
 }
 return {h,k,l,e1,e2,e3,p,span,ordinary,lift,physical}
}
let total=0,rough2=0,rough5=0,roughAll=0,nontrivial=0,candidates=[],unresolved=[],started=Date.now();
for(let h=2;h<=S-4;h++){
 for(let k=2;k<=S-h-2;k++)for(let l=2;l<=S-h-k;l++)for(let e1 of [-1,1])for(let e2 of [-1,1])for(let e3 of [-1,1]){
 const span=h+k+l;if(span<=minSpan)continue;total++;
 let G=rough(gcd(res(h,k,h,e1,e2),res(k,l,k,e2,e3)),span);
 if(G===1n)continue;rough2++;
 for(let [a,b,s,u,v] of [[h+k,l,h+k,e1*e2,e3],[h,k+l,h,e1,e2*e3],[h,l,h+k,e1,e3]]){G=gcd(G,res(a,b,s,u,v));if(G===1n)break}
 if(G===1n)continue;rough5++;
 let ps=squarePrimes(G)
 if(ps&&ps.length===0){nontrivial++;continue}
 let ints=[[0,h,e1],[h,k,e2],[h+k,l,e3],[0,h+k,e1*e2],[h,k+l,e2*e3],[0,span,e1*e2*e3]];
 for(let i=0;i<ints.length;i++)for(let j=i+1;j<ints.length;j++){
  let [a,m,u]=ints[i],[b,n,v]=ints[j];
  if(G!==1n)G=gcd(G,res(m,n,b-a,u,v));
 }
 if(G===1n)continue;roughAll++;
 ps=squarePrimes(G)
 if(ps===null)unresolved.push([h,k,l,e1,e2,e3,G.toString(),"large rough"])
 else if(ps.length===0)nontrivial++
 else for(let p of ps){let o=checkLifts(h,k,l,e1,e2,e3,p);candidates.push({G:G.toString(),...o});if(o.unresolved||o.lift.length)unresolved.push([h,k,l,e1,e2,e3,G.toString(),o])}
 }
}
return {S,total,rough2,rough5,roughAll,nontrivial,candidates,unresolved,elapsed:(Date.now()-started)/1000,cache:cache.size}


}
const small=run(40,0), extra=run(60,40);
for(const [v,t,r2,r5,n,c] of [[small,62160,1270,287,285,3],[extra,171920,1858,505,500,5]]){
 if(v.total!==t||v.rough2!==r2||v.rough5!==r5||v.nontrivial!==n||v.candidates.length!==c||v.unresolved.length||v.candidates.some(x=>x.lift.length))throw Error('unexpected certificate totals');
}
console.log(JSON.stringify({small,extra},null,2));