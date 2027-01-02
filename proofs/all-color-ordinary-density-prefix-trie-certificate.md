# Explicit all-color ordinary-square-free multiplier density lies between 48.733% and 48.785%

2 January 2027. AI-assisted partial proof. Consolidated exact finite arithmetic and analytic tail certificate, extending the [redundancy-pruned bound](all-color-ordinary-density-redundancy-pruned.md). Only ordinary squares are screened, not native baseline squares.

---

## Part 1: Certified all-color ordinary-square-free multiplier density exceeds 48.715%

2 January 2027. Companion to the redundancy-pruned explicit all-color ordinary density theorem. Extends its exact finite product through P=16,000,000 and uses a sharper exact-integer cyclotomic/AP tail certificate. This is a sufficient avoidance density for ordinary squares in all signed dyadic colors simultaneously. It does not exclude unknown native baseline square primes.

As in the preceding note, for odd prime p let d_p be the odd part of ord_p 2. The artificial forbidden bank is all p d_p. Avoiding this bank on odd m ensures all signed colors 2^(2^s m)±1 avoid ordinary squares, by LTE. Delete redundant moduli p d_p whenever some smaller prime q|d_p has q d_q|d_p; inductive deletion preserves the exact finite avoidance event. Harris lower bounds the finite CRT density by the product over retained moduli (1−1/(p d_p)).

### 1. Exact finite product through sixteen million

The following independently structured sieve/trial-factorization program computes the finite prime-order product. Multiplicative modular arithmetic uses exact double integers: all products below P²=2.56×10^14<2^53. The integer division floors in powering/factoring are on small exact integers. The product is a downward-rounded BigInt bound at scale 10^12.

~~~javascript
const P=16000000, sieve=new Uint8Array(P+1),primes=[];
for(let i=2;i<=P;i++){
  if(sieve[i])continue;
  primes.push(i);
  if(i*i<=P)for(let j=i*i;j<=P;j+=i)sieve[j]=1;
}
const ds=new Uint32Array(P+1);
function pow(a,k,p){
  let r=1;
  while(k){if(k%2)r=r*a%p;a=a*a%p;k=Math.floor(k/2)}
  return r;
}
function pf(n){
  const a=[];
  for(const q of primes){
    if(q*q>n)break;
    if(n%q===0){a.push(q);do{n/=q}while(n%q===0)}
  }
  if(n>1)a.push(n);
  return a;
}
let count=0,drop=0,prod=1000000000000n;
for(const p of primes){
  if(p===2)continue;
  let ord=p-1;
  for(const q of pf(ord))
    while(ord%q===0&&pow(2,ord/q,p)===1)ord/=q;
  while(ord%2===0)ord/=2;
  ds[p]=ord;
  if(pf(ord).some(q=>ord%(q*ds[q])===0)){drop++;continue;}
  const m=BigInt(p*ord);
  prod=prod*(m-1n)/m;count++;
}
console.log(String(prod),count,drop);
// 487505327945 466337 564792
~~~

Thus finite relative odd-multiplier density is at least .487505327945.

### 2. Exact cyclotomic/AP tail through order M=4,000,000

Write t=ord_p2=2^u d, d odd. For p>P of exact order t, every such p divides Φ_t(2). Indeed p has order t and cannot divide any smaller 2^j−1, so from the cyclotomic factorization it divides Φ_t(2). The Möbius formula gives

    log Φ_t(2) = φ(t) log2 + Σ_{e|t} μ(t/e) log(1−2^{-e})
              ≤ φ(t) log2 +2,

because Σ_{e≥1}|log(1−2^{-e})|≤log2+(4/3)Σ_{e≥2}2^{-e}<2. This is valid also for t=1, with no odd primes of order 1. Since log P>16.58 and log2<.694, the number N_t of primes p>P of exact order t is bounded by the exact integer

    N=floor((694 φ(t)+2000)/16580).

For every such p, p=1+j t, j≥j0=floor((P−1)/t)+1. Hence their aggregate reciprocal sum, with distinct j, is at most

    (1/t) Σ_{j=j0}^{j0+N−1} 1/j
      ≤ (1/t) min(N/j0, (1/j0)+.694 k),

where k is the least nonnegative integer with 2^k j0≥j0+N. The latter bound follows from the decreasing harmonic integral and log ratio ≤k log2. Multiply by 1/d to bound the order-t contribution to the tail Σ 1/(p d_p).

If d is divisible by a known pure-dyadic order prime q (d_q=1), then q|p d and this forbidden modulus is redundant relative to the finite bank, so such d need not be included. We use only q=3,5,17,257,641,65537, all below P and with order a power of two; elementary trial division and modular powers verify these facts (also follows from their Fermat factors). No need for further redundancy deletion in the tail.

The following exact integer calculation bounds the summed tail through t=M. It uses the ordinary totient sieve. All N and j floors have exact small integer numerators/denominators; the floating quotient error is smaller than the smallest nonzero rational distance to an integer, so floor is exact. BigInt ceiling rounds every reciprocal bound UP at scale 10^18. We sum the lesser of two upward-rounded bounds for each t.

~~~javascript
const P=16000000,M=4000000;
let phi=new Uint32Array(M+1);
for(let i=0;i<=M;i++)phi[i]=i;
for(let i=2;i<=M;i++)if(phi[i]===i)
  for(let j=i;j<=M;j+=i)phi[j]-=phi[j]/i;
const pure=[3,5,17,257,641,65537];
let sum=0n,count=0,skip=0;
const S=10n**18n;
const ceil=(a,b)=>(a+b-1n)/b;
for(let t=1;t<=M;t++){
  let d=t;while(d%2===0)d/=2;
  if(pure.some(p=>d%p===0)){skip++;continue;}
  let N=Math.floor((694*phi[t]+2000)/16580);
  if(!N)continue;
  count++;
  let j=Math.floor((P-1)/t)+1,k=0,u=j;
  while(u<j+N){u*=2;k++;}
  let b=BigInt(t)*BigInt(j)*BigInt(d);
  let s1=ceil(BigInt(N)*S,b);
  let s2=ceil(BigInt(1000+694*k*j)*S,1000n*b);
  sum+=s1<s2?s1:s2;
}
console.log(String(sum),count,skip);
// 634755740982009 1996862 2003122
~~~

The totient updates phi[j]/i are integral because the distinct-prime factor i has not yet been removed when its loop runs. All non-BigInt arithmetic remains <2^53 (in particular k*j and 694*k*j). This gives tail ≤.000634755740982009 for t≤M.

### 3. Remaining infinite-order tail and final bound

For t>M ignore p>P and all redundancy. The earlier parity-aware analytic tail inequality gives

    E1(M) ≤ [2(1+log(2M))+2log2](1+.5log M)/M
               + [2+log(M−1)+log2]/(M−1).

This follows by summing the per-order reciprocal bound (1+log t)/t along powers of two, and the odd d>T tail by its integral, as proved in the earlier note. For M=4,000,000, use conservative logs log M<15.21, log(2M)<15.9, log2<.694, giving E1(M)<.00008017419. Combined full nonredundant tail reciprocal sum is <.000715.

The finite event already excludes every modulus in the tail deleted by a pure prime. For the remaining countable artificial moduli, the summable-tail union bound gives relative odd-multiplier density at least 1−.000715, and the exact density exists by finite CRT limits and summable tails. Harris correlation between finite and any finite truncation of remaining tail gives product lower bound; taking limits,

    density ≥ .487505327945 (1−.000715) > .48715.

Therefore strictly more than **48.715%** of odd multipliers simultaneously avoid ordinary prime squares in all signed dyadic colors. The true ordinary-safe set may be larger than this artificial-bank lower bound; no conclusion for native baseline-square avoidance or fixed-shift squarefree infinitude.


---

## Part 2: Prime-factor prefix trie strengthens exact all-color finite CRT density

2 January 2027. Companion to the 48.715% cyclotomic/AP tail certificate. A recursively conditioned Harris product captures shared order factors that the independent single-modulus product loses. With the same P=16,000,000 finite bank and certified tail <.000715, the resulting ordinary-safe odd multiplier density exceeds 48.733%.

For each retained odd forbidden modulus m=p d_p from the redundancy-pruned artificial bank, factor m as nondecreasing prime list (q_1,...,q_k), including repetitions. Make the usual prefix trie of these lists, root empty. Consider any node prefix product g. Conditional on g|odd multiplier m, write m=g v, where v is asymptotically uniform odd. Every forbidden modulus whose list begins at this node becomes a residual forbidden divisor of v. If a terminal list ends here, forbid residual 1 and set conditional density L_node=0. Otherwise split remaining lists by their next prime q. For each child, residuals in that branch are all divisible by q; avoidance is automatic when q∤v, while conditional on q|v, writing v=q z gives the child's residual event exactly. Hence the branch density is at least

    (1−1/q)+L_child/q.

Even if q occurs repeatedly, conditioning and dividing by q yields uniform odd z, and the residual lists retain their repeated q; no independence of repeated divisibility is assumed. All branch events are decreasing in the independent prime-valuation coordinates of v under the finite CRT density law. Thus Harris gives the recursive lower bound

    L_node = prod_{children q} ((q−1+L_child)/q),

with L_terminal=0, and L=1 for an empty family. The root value is a valid finite-bank lower density. Shared prefix conditioning is legitimate even if different branches share other prime factors, because only Harris, not independence, is used for their intersection. This dominates a product over all individual moduli (successive grouping improves conditional union avoidance).

The following exact-integer simulation evaluates that recursion, using lexicographically sorted factor lists and a stack instead of materializing the trie. Prime enumeration, trial factoring, order descent and redundancy deletion are the same exact arithmetic facts from the preceding cyclotomic/AP certificate; this version retains prime-factor multiplicities. Every probability calculation is downward-rounded using BigInt at scale 10^18. Closing a node pops its accumulated child-product lower bound, transforms it by (q−1+L_child)/q, and multiplies it into the parent's accumulator. Sorting groups shared prefixes contiguously, so each node is closed exactly once.

~~~javascript
const P=16000000,sieve=new Uint8Array(P+1),pr=[];
for(let i=2;i<=P;i++){
  if(sieve[i])continue;
  pr.push(i);
  if(i*i<=P)for(let j=i*i;j<=P;j+=i)sieve[j]=1;
}
const ds=new Uint32Array(P+1);
function pow(a,k,p){
  let r=1;
  while(k){if(k%2)r=r*a%p;a=a*a%p;k=Math.floor(k/2)}
  return r;
}
function pf(n){
  let a=[];
  for(const q of pr){
    if(q*q>n)break;
    if(n%q===0){do{a.push(q);n/=q}while(n%q===0)}
  }
  if(n>1)a.push(n);
  return a;
}
let arrays=[],drop=0;
for(const p of pr.slice(1)){
  let e=p-1;
  for(const q of new Set(pf(e)))
    while(e%q===0&&pow(2,e/q,p)===1)e/=q;
  while(e%2===0)e/=2;
  ds[p]=e;
  let fs=pf(e);
  if(fs.some(q=>e%(q*ds[q])===0)){drop++;continue}
  arrays.push([...fs,p]);
}
arrays.sort((a,b)=>{
  for(let i=0;i<Math.min(a.length,b.length);i++)
    if(a[i]!==b[i])return a[i]-b[i];
  return a.length-b.length;
});
const S=10n**18n;
let acc=[S],prev=[],nodes=0;
function close(k){
  for(let i=prev.length;i>k;i--){
    const q=BigInt(prev[i-1]),v=(S*(q-1n)+acc.pop())/q;
    acc[i-1]=acc[i-1]*v/S;
  }
}
for(const f of arrays){
  let k=0;
  while(k<prev.length&&k<f.length&&prev[k]===f[k])k++;
  close(k);
  for(let i=k;i<f.length;i++){acc.push(S);nodes++;}
  acc[f.length]=0n;prev=f;
}
close(0);
console.log(arrays.length,drop,nodes,String(acc[0]));
// 466337 564792 850307 487687535393210943
~~~

Every list is sorted because p>d_p and the trial factorization produces ascending factors. The resulting finite-bank density lower bound is .487687535393210943, compared to .487505327945 from the singleton-product certificate. Probability arithmetic and ordering are exact integer computations. As before all modular multiplies are exact doubles below 2^53. The preceding rigorous cyclotomic/AP tail certificate remains unchanged; it excludes only redundant pure-prime multiples and otherwise has total reciprocal tail <.000715. Harris at the finite/tail level and summable tail convergence therefore give full artificial-bank relative odd density at least

    .487687535393210943 × (1−.000715)
       = .487338838805404797... > .48733.

Thus more than **48.733%** of odd multipliers simultaneously avoid every ordinary square divisor across all signed dyadic colors 2^(2^s m)±1. The artificial bank still overcounts ordinary events at native primes; no native baseline-square exclusion and no fixed-shift squarefree-infinitude claim.



---

## Part 3: Two-sided certificate for simultaneous ordinary-square-free colors: 48.733%–48.785%

2 January 2027. Companion to the exact cyclotomic-tail and prime-prefix-trie lower certificates. Adds a rigorously rounded finite ordinary-prime Bonferroni UPPER bound, giving a narrow interval for the true simultaneous ordinary-safe density (not just its artificial-bank sufficient subset).

For odd prime p, let e=ord_p2=2^s d (d odd), and w_p=v_p(2^e−1). Call p ordinary when w_p=1, equivalently 2^(p−1)≠1 mod p² by LTE. An odd m avoids ordinary squares across all signs and colors 2^(2^j m)±1, j≥0, if and only if m avoids every multiple of p d for ordinary primes p. Necessity from the previous LTE argument: any ordinary square requires p d|m. Conversely if p d|m, when s=0 use minus color j=0, and when s≥1 use plus color j=s−1. In the former ord_p2=d divides m and LTE lifts p because p|m; in the latter, 2^e≡1 and 2^(e/2)≡−1 mod p, m/d odd, so the half-order plus factor gains at least one p-adic valuation by LTE. Since p∤d, this gives an actual square. (For e even, v_p(2^(e/2)+1)=w_p since the minus factor is prime to p.) Thus this is the exact ordinary forbidden-modulus bank, rather than only a sufficient screen. A natural density on odd multipliers exists by finite CRT limits and summable tails, because the ordinary bank is a subfamily of the summable artificial bank.

The lower density from the previous prime-prefix trie and cyclotomic/AP tail certificate is .487338838805404797... . For an upper bound, retain only finitely many *genuine ordinary* forbidden moduli. Use the same exact redundancy deletion through P0=4,000,000, although here deleting even a genuinely nonredundant ordinary modulus would only weaken the upper bound. Separate all retained pure-order primes (odd rank d=1), verify ordinariness by exact BigInt exponentiation mod p², and let C be the product of their ordinary avoidance densities (1−1/p). Every retained nonpure modulus p d is coprime to all pure-order primes in this bank: if a pure q divides d then q d_q=q divides d and the redundancy test would delete p d; if q=p, that modulus would be pure, contrary; no larger q divides d<p. Hence the event of avoiding all ordinary pure moduli is CRT-independent from the event of avoiding any union/intersection of retained nonpure moduli.

Take the 2000 smallest retained nonpure moduli, then discard any from nonordinary p by exact mod p² test. There are 1999 surviving genuinely ordinary moduli. For these m_i, relative density on odd multipliers of their union of forbidden multiples is at least

    S1−S2,  S1=Σ_i 1/m_i,    S2=Σ_{i<j} gcd(m_i,m_j)/(m_i m_j),

by the first two Bonferroni terms and exact CRT multiple densities. Consequently true all-color ordinary-safe density is ≤ C(1−S1+S2). This upper bound uses no approximation of dependence among nonpure moduli.

The following exact code computes an upward rational bound at scale 10^18. It uses downward-rounded individual S1 terms, upward-rounded S2 and pure product terms, and exact upward-rounded final bound. Order-finder modular multiplication below P0² is exact in IEEE doubles. The mod p² ordinariness checks and all probability denominator products are BigInts, since those products need not fit exactly in double precision. The gcd arguments themselves are integer moduli below P0² and exact.

~~~javascript
const P=4000000,sieve=new Uint8Array(P+1),pr=[];
for(let i=2;i<=P;i++){
  if(sieve[i])continue;
  pr.push(i);
  if(i*i<=P)for(let j=i*i;j<=P;j+=i)sieve[j]=1;
}
const ds=new Uint32Array(P+1);
function pow(a,k,p){
  let r=1;while(k){if(k%2)r=r*a%p;a=a*a%p;k=Math.floor(k/2)}
  return r;
}
function pf(n){
  let a=[];
  for(const q of pr){
    if(q*q>n)break;
    if(n%q===0){a.push(q);do n/=q;while(n%q===0)}
  }
  if(n>1)a.push(n);return a;
}
let arr=[],pure=[];
for(const p of pr.slice(1)){
  let e=p-1;
  for(const q of pf(e))while(e%q===0&&pow(2,e/q,p)===1)e/=q;
  while(e%2===0)e/=2;ds[p]=e;
  if(pf(e).some(q=>e%(q*ds[q])===0))continue;
  if(e===1)pure.push(p);else arr.push({p,e,m:p*e});
}
function ordinary(p){
  let x=2n,r=1n,k=BigInt(p-1),M=BigInt(p)**2n;
  while(k){if(k&1n)r=r*x%M;x=x*x%M;k>>=1n;}
  return r!==1n;
}
let goodpure=pure.filter(ordinary),S=10n**18n;
const ceil=(a,b)=>(a+b-1n)/b;
let pureprod=S;
for(const p of goodpure)pureprod=ceil(pureprod*BigInt(p-1),BigInt(p));
arr=arr.sort((a,b)=>a.m-b.m).slice(0,2000).filter(a=>ordinary(a.p));
function gcd(a,b){while(b){let t=a%b;a=b;b=t;}return a;}
let s1=0n,s2=0n;
for(let i=0;i<arr.length;i++){
  let m=BigInt(arr[i].m);s1+=S/m;
  for(let j=0;j<i;j++)
    s2+=ceil(S*BigInt(gcd(arr[i].m,arr[j].m)),m*BigInt(arr[j].m));
}
let U=ceil(pureprod*(S-s1+s2),S);
console.log(goodpure,String(pureprod),arr.length,String(s1),String(s2),String(U));
// [3,5,17,257,641,65537,114689,274177,319489,974849,2424833]
// 499211514816820881 1999 23676950051935375 916542523556340
// 487849257296730609
~~~

Every finite tested modulus is genuine ordinary, so the density upper bound is .487849257296730609. The exact lower certificate .487338838805404797... comes from a stronger artificial avoidance event and is therefore valid for the true ordinary-safe event. Together:

    .4873388388054047 < δ_ord < .4878492572967307.

Equivalently the proportion of odd multipliers simultaneously avoiding every ordinary square in every signed dyadic color is between **48.733% and 48.785%**, an interval of width under .052 percentage points. The density refers specifically to simultaneous avoidance across all colors and signs, not an individual color or full squarefreeness. Unknown native base-two square divisors remain outside the statement; no fixed-shift squarefree-infinitude result follows.

