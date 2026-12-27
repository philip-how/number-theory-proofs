// Independent finite diagnostics for dyadic-uncentered-Pell-kernel-split-two-class.md.
// Run: node checks/uncentered-pell-split-two-check.js
const assert = require("node:assert/strict");
function isqrt(n) {
  if(n<0n)return -1n;
  if(n<2n)return n;
  let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));
  for(;;){const y=(x+n/x)>>1n;if(y>=x)return x;x=y;}
}
function factor(n) {
  const fs=[];
  for(let p=2n;p*p<=n;p=p===2n?3n:p+2n) {
    if(n%p===0n) {
      let e=0;while(n%p===0n){n/=p;e++;}fs.push([p,e]);
    }
  }
  if(n>1n)fs.push([n,1]);return fs;
}
function sfFrom(fs) {
  let D=1n,y=1n;
  for(const [p,e] of fs){if(e%2)D*=p;y*=p**BigInt(Math.floor(e/2));}
  return [D,y];
}
function sq(n){const b=isqrt(n);return b>=0n&&b*b===n?b:null;}
function powmod(a,b,m){let r=1n;a%=m;while(b){if(b&1n)r=r*a%m;a=a*a%m;b>>=1n;}return r;}
function vp(x,p){if(!x)return 1e9;let v=0;while(x%p===0n){x/=p;v++;}return v;}
const checks={fundamentalEven:0,fundamentalOdd:0,classOrder:0,localDepth:0};
const rows=[];
for(let n=4;n<=36;n++){
  const m=Math.floor(n/2),x=1n<<BigInt(m),A=(1n<<BigInt(n))+1n,fs=factor(A),[D,y]=sfFrom(fs);
  assert.equal(D*y*y,A);
  // Brute first positive generalized Pell rational part.
  let first=0n;
  for(let x0=1n;x0<=x;x0++){
    const u=BigInt(n%2+1)*x0*x0+1n;
    if(u%D===0n&&sq(u/D)!==null){first=x0;break;}
  }
  assert.equal(first,x,"First Pell solution n="+n);
  checks[n%2?"fundamentalOdd":"fundamentalEven"]++;
  if(n%2===0){
    // Search balanced norm generators for every candidate divisor of m-1.
    // Exact integer upper bound on |Tr eta|, exceeding 2^(j/2)(sqrt(eps)+1/sqrt(eps)).
    let cls=0;
    for(let j=1;j<=m-1;j++)if((m-1)%j===0){
      const bound=(1n<<BigInt(Math.ceil((m+j+2)/2)))+(1n<<BigInt(Math.ceil(j/2)));
      let found=false;
      for(let T=0n;T<=bound&&!found;T++)for(const sign of [1n,-1n]){
        const b2=T*T-sign*4n*(1n<<BigInt(j));
        if(b2<0n||b2%D!==0n)continue;
        const b=sq(b2/D);if(b===null||(T-b)%2n)continue;
        const a=(T-b)/2n;
        // O_K=Z[omega], eta=a+b*omega; divisible by both split primes iff a,b even.
        if(a%2n===0n&&b%2n===0n)continue;
        found=true;break;
      }
      if(found){cls=j;break;}
    }
    assert.equal(cls,m===5?1:m-1,"Class order n="+n);
    checks.classOrder++;
    rows.push([n,String(D),cls]);
  }
  // Exact field coefficients of eps^4-1 (even) or eps^2-1 (odd).
  // Norm reciprocity makes conjugate valuations equal in split local fields.
  const d=n%2?2n*D:D;
  const mul=(z,w)=>[z[0]*w[0]+d*z[1]*w[1],z[0]*w[1]+z[1]*w[0]];
  const eps=n%2?[4n*x*x+1n,2n*x*y]:[x,y];
  let z=mul(eps,eps);if(n%2===0)z=mul(z,z);z[0]-=1n;
  for(const [p,h] of fs)if(p>=5n&&BigInt(n)%p!==0n){
    const rational=2*vp(z[0],p),anti=2*vp(z[1],p)+(h%2);
    assert.equal(Math.min(rational,anti),h,"Local unit depth at n="+n+", p="+p);
    checks.localDepth++;
  }
}
const p=1093n,n=182n;
const residue=(powmod(2n,n,p**3n)+1n)%(p**3n);
assert.equal(vp(residue,p),2);
console.log(JSON.stringify({checks,rows,knownWieferich:{p:String(p),n:String(n),depth:2,expectedSUnitLogIndex:String(p)}},null,2));
