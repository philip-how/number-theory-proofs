# Exact finite early square-owner screen through prime 100,000,000
AI-assisted finite computational certificate, 28 December 2026. For all primes 3<p≤100,000,000 and integers 1≤n<p, p²|2^n+3 has precisely one solution in the scan: (p,n)=(937,395), exact depth2 (next p-adic digit434). No simultaneous base2/base3 Wieferich primes in scanned range. This is a finite certificate, not an infinite claim; no assertion about all actual n or p>bound.

Reason for complete one-candidate scan: for p∤6, write Q_p(a)=(a^{p−1}−1)/p modp. If 2^n≡−3 mod p², raise to p−1 and use binomial expansion to get n Q_p(2)≡Q_p(3) modp. If Q_p(2)≠0, there is exactly one residue n0 in [0,p−1]; test n0 directly (exclude0). If both quotients zero, need brute all n or separate method, but no such prime in range. If Q_p(2)=0,Q_p(3)≠0, impossible. Sieve counted 5,761,453 primes ≥5, equal π(10^8)−2. All powers and quotients exact BigInt.

Reproducible plain JS:
```js
let lim=100000000,small=new Uint8Array(10001),ps=[],hits=[],wie=[],count=0;
for(let p=2;p<=10000;p++)if(!small[p]){
 ps.push(p);for(let k=p*p;k<=10000;k+=p)small[k]=1;
}
function pow(a,n,m){let r=1n;while(n){if(n&1n)r=r*a%m;a=a*a%m;n>>=1n;}return r}
for(let lo=2;lo<=lim;lo+=1000000){
 let hi=Math.min(lim+1,lo+1000000),sieve=new Uint8Array(hi-lo);
 for(let p of ps){if(p*p>=hi)break;for(let k=Math.max(p*p,Math.ceil(lo/p)*p);k<hi;k+=p)sieve[k-lo]=1;}
 for(let p=Math.max(5,lo);p<hi;p++)if(!sieve[p-lo]){
  count++;let P=BigInt(p),m=P*P;
  let qa=(pow(2n,P-1n,m)-1n)/P,qb=(pow(3n,P-1n,m)-1n)/P;
  if(qa===0n){if(qb===0n)wie.push(p);continue;}
  let n=Number(qb*pow(qa,P-2n,P)%P);
  if(n&&pow(2n,BigInt(n),m)===m-3n)
   hits.push([p,n,Number((pow(2n,BigInt(n),m*P)+3n)/m%P)]);
 }
}
console.log({lim,count,hits,wie});
```
Output observed {lim:100000000,count:5761453,hits:[[937,395,434]],wie:[]}. Segmented sieve exact (base primes through sqrt lim=10000); all indexes and integer arithmetic within Number exact range for sieve, all modular powers BigInt. The result was independently reproduced in a separate C++ implementation (odd-only full sieve, Euclidean inverse, 128-bit modular arithmetic), with two base-2 Wieferich primes, no simultaneous base-2 and base-3 Wieferich primes, and exactly the one hit and next digit shown above. [Reproducible exact JavaScript checker](../checks/dyadic-plus3-early-owner-100m.js). Scope 1≤n<p, not all p² occurrence classes. Note this rare finite result is consistent with logarithmically slowly divergent heuristic, not evidence for eventual no early owners by itself.
