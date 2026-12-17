// Exact finite-field count verification of split rational factorial anchor lifts.
// Run: node code/factorial-rational-anchor-gauss-check.js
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
function faulhaber(j,t,M) {
  let dif=Array.from({length:j+1},(_,i)=>BigInt(i)**BigInt(j)), s=0n, bin=1n;
  for(let a=0;a<=j;a++){
    bin=mod(bin*(t-BigInt(a))*inv(BigInt(a+1),M),M);
    s=mod(s+dif[0]*bin,M);
    dif=dif.slice(1).map((x,i)=>x-dif[i]);
  }
  return s;
}
function rational(num,den,M){return mod(num*inv(den,M),M);}
function logNearOne(x,P,K,M) {
  if(mod(x-1n,P)!==0n)throw new Error("not 1 mod p");
  let z=0n;
  for(let j=1;j<K;j++)z=mod(z+BigInt(j%2?1:-1)*mp(x-1n,BigInt(j),M)*inv(BigInt(j),M),M);
  return z;
}
function normalizedFactorial(n,q,a,m,P,M) {
  let x=mod(fact(n),M);
  const A=BigInt(a),E=BigInt(m);
  if(n>=q)for(let j=1;j<=n-q;j++) x=mod(x*E*inv(E*BigInt(j)-A,M),M);
  else for(let j=n-q+1;j<=0;j++) x=mod(x*(E*BigInt(j)-A)*inv(E,M),M);
  return x;
}
function harmonic(n,j,M) {
  let h=0n;
  for(let x=1;x<=n;x++)h=mod(h+mp(inv(BigInt(x),M),BigInt(j),M),M);
  return h;
}
function mobius(n) {
  let mu=1;
  for(let q=2;q*q<=n;q++)if(n%q===0){n/=q;mu=-mu;if(n%q===0)return 0;}
  return n>1?-mu:mu;
}
function traceGauss(m,p,coeff) {
  let t=0n;
  for(let i=0;i<m;i++) {
    let rs=0;
    for(let d=1;d<=m;d++)if(m%d===0&&i%d===0)rs+=d*mobius(m/d);
    t+=BigInt(rs)*coeff[i];
  }
  if(t%BigInt(p)!==0n)throw new Error("nonintegral trace");
  return BigInt(m%2?1:-1)*t/BigInt(p);
}
let count=0;
for(const [p,m] of [[11,5],[17,4],[17,8],[19,3],[19,6],[19,9],[31,10],[31,15],[41,5],[41,8],[41,10]]){
  const P=BigInt(p), E=BigInt(m), [gen,logs]=exponentTable(p), r=(p-1)/m;
  const coeff=gaussPowerCoefficients(p,m,logs);
  const T=traceGauss(m,p,coeff);
  let ell=2;while(m%ell)ell++;
  let mm=m,b=0;while(mm%ell===0){mm/=ell;b++;}
  if(mm===1&&(T%BigInt(ell)**BigInt(b-1)!==0n||T%BigInt(ell)**BigInt(b)===0n))
    throw new Error("unexpected trace valuation");
  for(let K=2;K<=5;K++){
    const M=P**BigInt(K), W=(fact(p-1)+1n)/P;
    const logU=logNearOne(mod(1n-P*W,M),P,K,M);
    for(let a=1;a<m;a++)if(gcd(a,m)===1){
      const q=a*r, big=P**BigInt(K+a);
      const w=mp(BigInt(gen),P**BigInt(K+a-1),big);
      const zeta=mp(w,BigInt(p-1-r),big);
      let X=0n;
      for(let k=0;k<m;k++)X=mod(X+coeff[k]*mp(zeta,BigInt(a*k),big),big);
      X=mod(BigInt((m+a)%2?-1:1)*X,big); // (-1)^(a+1) Xi_a times p.
      const guard=P**BigInt(a);
      if(X%guard!==0n)throw new Error("unexpected Gauss valuation");
      const G=mod(X/guard,M), t=rational(-BigInt(a),E,M);
      for(let n=Math.max(0,q-4);n<=Math.min(p-1,q+4);n++){
        const nf=normalizedFactorial(n,q,a,m,P,M);
        const actual=logNearOne(mod(G*mp(nf,E,M),M),P,K,M);
        let expect=mod(BigInt(a)*logU,M);
        for(let j=1;j<K;j++){
          const part1=mod(-E*BigInt(j%2?1:-1)*faulhaber(j,t,M)*harmonic(p-1,j,M),M);
          const part2=mod(E*mp(-t,BigInt(j),M)*harmonic(n,j,M),M);
          expect=mod(expect+P**BigInt(j)*inv(BigInt(j),M)*(part1+part2),M);
        }
        if(actual!==expect)throw new Error("Mismatch at p="+p+", m="+m+", a="+a+", n="+n+", K="+K);
        count++;
      }
    }
  }
}
console.log("Exact checks passed: "+count);
