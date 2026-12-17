// Verify the local coefficient-ratio recovery from exact Gauss character counts.
// Run: node code/gauss-local-ratio-check.js
"use strict";
const mod = (x, m) => (x % m + m) % m;
function mp(x, n, m) {
  let y = 1n;
  for (; n; n >>= 1n, x = mod(x*x,m)) if (n&1n) y=mod(y*x,m);
  return y;
}
function inv(x, m) {
  let [a,b,u,v]=[m,mod(x,m),0n,1n];
  while (b) { const q=a/b; [a,b,u,v]=[b,a-q*b,v,u-q*v]; }
  if (a!==1n) throw new Error("not a unit");
  return mod(u,m);
}
const gcd=(a,b)=>b?gcd(b,a%b):a;
const fact=n=>{let z=1n;while(n>1)z*=BigInt(n--);return z;};
function exponentTable(p) {
  const P=BigInt(p);
  for(let g=2;g<p;g++) {
    const t=new Int32Array(p).fill(-1);
    let x=1,j=0;
    while(t[x]===-1){t[x]=j++;x=x*g%p;}
    if(j===p-1)return[g,t];
  }
  throw new Error("no generator");
}
// At fixed product-character exponent the scaling operation makes all nonzero
// sums equinumerous, since simultaneous scaling changes the product by an mth power.
function gaussPowerCoefficients(p,m,logs) {
  let dp=Array(p*m).fill(0n);dp[0]=1n;
  for(let j=0;j<m;j++){
    const next=Array(p*m).fill(0n);
    for(let s=0;s<p;s++)for(let l=0;l<m;l++){
      const c=dp[s*m+l];if(!c)continue;
      for(let x=1;x<p;x++)next[((s+x)%p)*m+(l+logs[x])%m]+=c;
    }
    dp=next;
  }
  return dp.slice(0,m).map((x,j)=>x-dp[m+j]);
}
function checkLocalRatios(p,m,K) {
 const P=BigInt(p), ids=Array.from({length:m-1},(_,i)=>i+1).filter(i=>gcd(i,m)===1), n=ids.length;
 const v=ids.map(i=>i-1), prefix=[0];
 for(const x of v)prefix.push(prefix[prefix.length-1]+x);
 const full=P**BigInt(K+prefix[n]), big=full*P, M=P**BigInt(K);
 const [gen,logs]=exponentTable(p), data=gaussPowerCoefficients(p,m,logs);
 const omega=mp(BigInt(gen),P**BigInt(K+prefix[n]),big), zeta=mp(omega,BigInt(p-1-(p-1)/m),big);
 const roots=[];
 for(const i of ids) {
   let u=0n;
   for(let j=0;j<m;j++)u=mod(u+data[j]*mp(zeta,BigInt(i*j),big),big);
   if(u%P)throw new Error("nonintegral normalized Gauss sum");
   roots.push(mod(BigInt(m%2?1:-1)*u/P,full));
 }
 const E=Array(n+1).fill(0n);E[0]=1n;
 for(const x of roots)for(let j=n;j>=1;j--)E[j]=mod(E[j]+x*E[j-1],full);
 const e=E.map((x,j)=>mod(x/P**BigInt(prefix[j]),M));
 const r=e.slice(1).map((x,j)=>mod(x*inv(e[j],M),M));
 const swaps=Array.from({length:n+1},()=>[]);
 for(let mask=1;mask<(1<<n);mask++){
   let pop=0,sum=0;
   for(let i=0;i<n;i++)if(mask>>i&1){pop++;sum+=v[i];}
   const d=sum-prefix[pop];if(d<=0||d>=K)continue;
   const out=[],ins=[];
   for(let i=0;i<pop;i++)if(!(mask>>i&1))out.push(i);
   for(let i=pop;i<n;i++)if(mask>>i&1)ins.push(i);
   swaps[pop].push({d,out,ins});
 }
 let g=r.map(x=>mod(x,P));
 for(let j=2;j<=K;j++){
   const Q=P**BigInt(j), correction=swaps.map(list=>{
     let z=1n;
     for(const {d,out,ins} of list){
       if(d>=j)continue;
       let c=P**BigInt(d);
       for(const i of ins)c=mod(c*g[i],Q);
       for(const i of out)c=mod(c*inv(g[i],Q),Q);
       z=mod(z+c,Q);
     }return z;
   });
   g=r.map((x,i)=>mod(x*correction[i]*inv(correction[i+1],Q),Q));
 }
 for(let i=0;i<n;i++){
   const x=mod(roots[i]/P**BigInt(v[i]),M);
   if(x!==g[i])throw new Error("local ratio mismatch p="+p+" m="+m+" i="+i);
   if(mod(g[i]*g[n-1-i],M)!==1n)throw new Error("reciprocity mismatch");
 }
 for(let i=0;i<=n;i++)if(e[i]!==e[n-i])throw new Error("coefficient reciprocity mismatch");
 return n;
}
let cases=0;
for(const [p,m] of [[11,5],[17,4],[17,8],[19,3],[19,6],[19,9],[31,10],[31,15],[41,5],[41,8],[41,10],[43,7]])cases+=checkLocalRatios(p,m,6);
console.log("All "+cases+" local roots verified at depth 6.");
