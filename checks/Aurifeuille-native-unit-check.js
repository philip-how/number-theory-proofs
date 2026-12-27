// Finite diagnostics only; not a proof of the eventual unit theorem.
const assert = require("node:assert/strict");

const isPrime = n => {
  for (let d = 2; d*d <= n; d++) if (n%d === 0) return false;
  return true;
};
function product(a,b,T) {
  return [a[0]*b[0]+a[1]*b[1]*(T*T+1n), a[0]*b[1]+a[1]*b[0]];
}
function pellRealPart(k,T) {
  // Real part of (T+sqrt(T^2+1))^k.
  let z=[1n,0n], a=[T,1n];
  while(k>0) {
    if(k&1) z=product(z,a,T);
    k>>=1;
    if(k) a=product(a,a,T);
  }
  return z[0];
}
const max=500, primes=[];
for(let k=3;k<=max+3;k+=2) if(isPrime(k)) primes.push(k);
let trials=0, hits=[];
for(let j=1;j<=max;j++) for(const k of primes) {
  if(k>j+3) break; // P_k(1)>2^(k-1)-1/2 rules out larger k.
  for(const sign of [-1n,1n]) {
    const X=(1n<<BigInt(j+1))+sign;
    let lo=1n, hi=1n<<BigInt(Math.ceil((j+2)/k));
    assert(pellRealPart(k,hi)>X);
    if(pellRealPart(k,lo)>X) continue;
    while(lo+1n<hi) {
      let mid=(lo+hi)>>1n;
      if(pellRealPart(k,mid)<=X) lo=mid;
      else hi=mid;
    }
    trials++;
    if(pellRealPart(k,lo)===X) hits.push({j,k,sign:String(sign),T:String(lo)});
  }
}
assert.deepEqual(hits,[{j:2,k:3,sign:"-1",T:"1"}]);
assert.equal(trials,42076);
console.log("Pell index scan PASS:",{max,trials,hits});

const mod=(v,M)=>(v%M+M)%M;
function pow(a,n,M) {
  let z=1n;
  for(;n;n>>=1n,a=a*a%M) if(n&1n) z=z*a%M;
  return z;
}
function henselRoot(v,p) {
  let r=0n;
  for(;r<p;r++) if((r*r-v)%p===0n) break;
  assert(r<p);
  for(let k=0n;k<p;k++) if(mod((r+k*p)**2n-v,p*p)===0n) return r+k*p;
  throw Error("Hensel failure");
}
const p=1093n,j=45n,a=2n**j,x=2n*a*a,M=p*p;
const Lp=x+1n+2n*a,Lm=x+1n-2n*a;
assert.equal(Lm%M,0n); assert.notEqual(Lm%(M*p),0n);
assert.notEqual(Lp%p,0n);
assert.equal(pow(2n,182n,M),M-1n);
assert(isPrime(Number(p)));
assert.notEqual(pow(2n,52n,p),1n); // order 364 cannot lose the factor 7
assert.notEqual(pow(2n,28n,p),1n); // nor the factor 13
const sigma=-1n,I=mod(2n*a+sigma,M),rad=henselRoot(2n*Lp,p);
const Xi=mod(rad*((M+1n)/2n),M);
const tau=mod(I-2n*sigma+2n*Xi,M);
const opposite=mod(2n*a-sigma+rad,M);
assert.equal(mod(I*I+1n,M),0n);
assert.equal(mod(Xi*Xi-(1n-sigma*I),M),0n);
assert.equal(tau,opposite);
assert.equal(tau,771464n);
const digit=(pow(tau,p-1n,M)-1n)/p;
assert.equal(digit,1049n);
console.log("Native W opposite-unit check PASS:",{p:String(p),m:91,I:String(I),radical:String(rad),Xi:String(Xi),tau:String(tau),digit:String(digit)});
