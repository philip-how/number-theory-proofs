# Exact singleton quadratic-character screens at nonsplit twelfths

*AI-assisted unconditional proof note.* Genuine pointwise ordinary (hence square) owner exclusion at the stated positions. This concerns primes p≡5 mod24, not the published complementary twelfths for p≡11 mod24 or split twelfths p≡1 mod12. No generic fixed-shift conclusion.

Let p=24k+5 be prime, χ=(·/p), and set
 a=(p−5)/12=2k,   b=(5p−1)/12=10k+2.
Then
                  χ(a!)=(-1)^k,     χ(b!)=−(-1)^k.             (1)
In particular for any fixed nonzero integer c and sufficiently large p, exactly one of these two rows is excluded by the necessary quadratic character test for p|n!+c. Their two reflections p−1−a, p−1−b have the same respective quadratic characters by Wilson, since χ(−1)=1. Thus for p≥29, at least two of these four distinct actual factorial rows are guaranteed free of this particular ordinary p owner, and hence of its square, for every such p without assuming companion contact.

## Direct finite character identities (no analytic class-number input)

For nonprincipal even character η modulo p put Sη(x)=∑_{1≤j<px}η(j) at nonintegral endpoints px, with Sη(0)=0. Reflection gives Sη(1−x)=−Sη(x). For integer m≥2 coprime to p,
    ∑_{i=0}^{m−1}Sη((x+i)/m)=barη(m) Sη(x)                 (2)
at endpoints in question. Indeed subtract the sum ∑Sη(i/m), which is zero by reflection. The difference counts j with ip/m<j<(i+x)p/m. The map j↦m j−ip is a bijection from these intervals onto integers 1≤r<px: for each r there is exactly one i∈[0,m−1] making r+ip divisible by m, since p is invertible mod m. The character transforms by η(j)=barη(m)η(r). All fractions below have denominators coprime to p, so no endpoint equality occurs except i=0, excluded by j>0.

For p≡5 mod24, χ even and χ(2)=χ(3)=−1 by quadratic reciprocity. Doubling at x=1/3 gives Sχ(1/6)+Sχ(2/3)=−Sχ(1/3), hence Sχ(1/6)=0. Doubling at x=1/6 now gives
                  Sχ(1/12)−Sχ(5/12)=0.
Tripling at x=1/4 gives Sχ(1/12)+Sχ(5/12)+Sχ(3/4)=−Sχ(1/4), hence
                  Sχ(1/12)+Sχ(5/12)=0.
Therefore both sums vanish. Exactly half of the first a and first b integers are quadratic nonresidues, since a=2k,b=10k+2, giving signs (1). Wilson reflection χ(n! (p−1−n)!)=χ((-1)^{n+1})=1 proves the reflected assertion.

## Exact fixed offset consequences

For integer offset t define signed nonzero rational
 g_t(d)=∏_{j=1}^t (12j−d)/12 when t≥0, and g_t(d)= [∏_{j=t+1}^0(12j−d)/12]^(−1) when t<0.
Here d=5 at a and d=1 at b; empty product one. For fixed t and sufficiently large p the physical factorial transfer equals g_t(d) modp. Thus the necessary tests are
 p|(a+t)!+c ⇒ χ(c/g_t(5))=(-1)^k,
 p|(b+t)!+c ⇒ χ(c/g_t(1))=−(-1)^k.
Reflected rows have the same condition with c g_t(d) in place of c/g_t(d), which is equivalent because χ is quadratic. Every fixed rational test passes on exactly half of the primes p≡5 mod24 and fails on the other half: its primitive quadratic conductor has 2-adic part at most 8, so the two compatible lifts to the modulus with 48 replacing 24 agree on χ(r) while switching k parity; prime number theorem in fixed reduced progressions gives equal counts. This includes rational squares and negative squares, whose character is constant on the progression. The finitely many primes dividing numerator or denominator are omitted. For c=1,t=0 the lower a misses every p≡29 mod48, the b misses every p≡5 mod48, and so do their respective reflections.

Exact finite checker:
```javascript
function prime(p){for(let q=2;q*q<=p;q++)if(p%q===0)return false;return true}
function pow(a,e,p){let r=1;while(e){if(e%2)r=r*a%p;a=a*a%p;e=Math.floor(e/2)}return r}
let checked=0;
for(let p=5;p<10000;p+=24)if(prime(p)){
  let k=(p-5)/24,a=2*k,b=10*k+2,f=1,fa=1,fb=1;
  for(let j=1;j<=b;j++){f=f*j%p;if(j===a)fa=f;if(j===b)fb=f}
  let t=k%2?p-1:1;
  if(pow(fa,(p-1)/2,p)!==t||pow(fb,(p-1)/2,p)!==(p-t))throw Error("mismatch "+p);
  checked++;
}
console.log("PASS",checked);
```
The checker passes all 157 primes p≡5 mod24 below 10,000. The case p=5 has a=0,b=2 and b is its own reflection; the signs remain correct. Four distinct rows are guaranteed for p≥29. The sufficiently large stipulation applies to nonzero offsets and fixed shifts.

## Independent finite offset banks across both nonsplit twelfth anchors

For arbitrary sufficiently large fixed T, choose lower offsets t=(q+5)/12 for primes q≡7 mod12 in (6T,12T−5], and upper offsets t=(q+1)/12 for primes q≡11 mod12 in (6T,12T−1], in both cases omitting q|c. Let the total number be M≫T/log T by fixed-progressions PNT. For each chosen position use the necessary quadratic test above (or its reflected version, same test). As p tends to infinity among primes p≡5 mod24, these M tests have exactly the joint limiting law of independent fair trials, even combining the two anchors. This means density 2^{−M} for any specified pass/fail pattern, an upper bound for actual simultaneous passes, not an assertion of actual hits.

Proof: order offsets separately on each side, and write r_i=c/g_t(d). The private prime q_i=12t−d occurs to odd valuation −1 at its own offset and every later offset on that side, never earlier. It cannot occur in the other side's numerator factors, which have the other residue modulo12 and are all <2q_i; powers of12 in denominators irrelevant. Take cyclotomic base B=Q(ζ_48); these primes q_i>6T are unramified and avoid c, so their ideal valuations of rational numbers equal ordinary valuations. The resulting parity matrix is block-triangular with diagonal ones, yielding rank M in B^×/B^{×2}. Therefore B(r_1^{1/2},...,r_M^{1/2})/B has degree 2^M, and is Galois over Q. For each fixed base Frobenius class p=5 or29 mod48, its 2^M lifts yield every sign vector (χ_p(r_i)) exactly once. The target signs (±)(−1)^k are fixed on each class. Conjugacy invariance holds since everything is abelian over Q (quadratic extensions composited with abelian B). Chebotarev proves the stated independence. The growing short-window mean half-screen also follows from [the factorial character distribution theorem](factorial-character-distribution-over-primes.md), already applicable to these nonsplit rational anchors; that mean theorem is not claimed new. The new information is the exact baseline and hence exact individual/fixed finite-menu arithmetic restrictions.


## Growing simultaneous two-sign screens (30 December 2026)

An extension of the preceding exact twelfth-anchor and transfer-character results, not an unrestricted density-zero result for actual prime owners. All logarithms natural.

### Theorem
There exists an absolute constant a>0 such that for every sufficiently large X there are at least X^{1−o(1)} distinct primes p in [X,2X], p≡29 mod48, for each of which **both** n!−1 and n!+1 are coprime to this particular p at every row
 n = (p−5)/12 + t  OR  n = p−1−(p−5)/12+t,   |t|≤a log X.
In particular p² is not an owner in either of the two simultaneous symmetric corridors. The exponent notation means at least X^{1−δ} for every fixed δ>0 and all sufficiently large X depending on δ. This concerns a selected subset of primes, whose relative density need not be positive.

There is also a conditional longer-window version. Assuming GRH for Dirichlet L-functions, fix 0<η<1/(2log2). Put H=floor((η/12)log X loglog X), y=12H+5 and K=#{prime ℓ:5≤ℓ≤y}. The number of primes selected by the explicit prescription below is asymptotic to
                         X/(16·2^K·log X)
                       = X^{1−η log2+o(1)},
and all these primes have both-sign clean corridors with |t|≤H.

### 1. Exact character prescription
For a positive integer H, put y=12H+5 and
 Q=48∏_{5≤ℓ≤y, ℓ prime}ℓ,
 K=#{prime ℓ:5≤ℓ≤y}.
Select primes p≡29 mod48 satisfying (p/ℓ)=(3/ℓ) for every prime 5≤ℓ≤y. These are exactly a collection of φ(Q)/(16·2^K) reduced residue classes modulo Q: the CRT separates the modulus 48 and each odd prime ℓ≥5; the Legendre condition selects half of the nonzero residues at each ℓ.

Every selected p is greater than y since p≠2,3 and must be prime to Q. Put n0=(p−5)/12. All the indices n0+t (|t|≤H) are nonnegative and below p, since p>12H+5. For χ=(·/p), we have χ(−1)=+1, χ(2)=χ(3)=−1, and by the preceding exact anchor theorem χ(n0!)=−1 (the integer k=(p−5)/24 is odd for p≡29 mod48). For every odd positive integer A≤y coprime to 6, reciprocity and multiplicativity give
 χ(A)=∏_{ℓ|A}(p/ℓ)^{v_ℓ(A)}=(3/A),
where the right hand side is the ordinary Jacobi symbol. The multiplicative formula remains valid for A=1; all factors lie in the prescribed prime bank.

For 1≤j≤H, n0+j≡(12j−5)/12 (mod p); for 0≤j≤H−1, n0−j≡−(12j+5)/12. Both positive numerators are ≤y and coprime to 6, respectively 7 and 5 modulo12. Their Jacobi symbols (3/A) equal −1 by quadratic reciprocity. Since χ(12)=−1 and χ(−1)=+1, every one of these transfer factors is a quadratic residue mod p. Consequently χ((n0+t)!)=−1 for every |t|≤H. As ±1 both have character +1, neither n!+1 nor n!−1 vanishes mod p on this interval. Wilson reflection gives the same character at n'=p−1−n because n!(p−1−n)!≡(−1)^{n+1} modp and χ(−1)=1. This proves exactly the two symmetric corridors, including n'= (11p−7)/12−t. No condition on any other exterior prime.

### 2. Unconditional near-linear exponent many selected primes
We use a standard quantitative form of the Gallagher–Linnik prime number theorem in arithmetic progressions, including exceptional-zero treatment. For fixed sufficiently large constant A and q→∞, with log X/log q in [A, A+1], it gives uniformly for reduced b mod q, every fixed ε>0,
 θ(2X;q,b)−θ(X;q,b) ≫_{A,ε} X q^{−ε}/φ(q).                       (2)
Here θ is the log-weighted count of primes. This follows directly from Gallagher's bounds as recorded in Montgomery–Vaughan, Multiplicative Number Theory (author's volume 3 lecture notes), §28.8, Theorems 28.16–28.17, equations (28.78) and proof of Theorem 28.18, https://personal.science.psu.edu/rcv4/Vol3/Vol3.pdf#page=247 . In the no-exceptional-zero case, the pointwise error in θ(x;q,b) relative to x/φ(q) is O(exp(−log x/(κ log q))+(log x/log q)^2/q) with fixed κ≥3. Choose A large so the difference of the two main terms dominates the errors. In the exceptional case β=1−δ, 0<δ<1/(κ log q), the main term for φ(q)θ(x;q,b) is x−χ_1(b)x^β/β and error
 O(δ(log x)x [exp(−log x/log q)+(log x)/(q log q)]).
On [X,2X] the main difference is at least X−((2X)^β−X^β)/β = X(1−ξ^{−δ}) for some ξ∈[X,2X]. As δ log(2X)≤(A+2)/κ, this is at least δ X log X exp(−(A+2)/κ). The errors at X and 2X combined are O(δ X log X [exp(−A)+O_A(1/q)]), and are less than half this lower bound for A chosen sufficiently large (κ fixed). Siegel's lower bound δ≫_ε q^{−ε} (even if the primitive exceptional conductor is a proper divisor of q) then yields (2). These implied constants may be ineffective, which is immaterial to the asymptotic exponent. The input is θ itself, so no additional prime-power subtraction is needed.

Take a sufficiently small fixed η>0 of the form 1/(A+1/2), with A as above, and H=floor(η log X/12), so y=12H+5=η log X+O(1). By the PNT, log Q∼y, hence log X/log Q→A+1/2 as needed for (2). K∼y/log y=O(log X/loglog X). Summing (2) over the φ(Q)/(16·2^K) allowed classes and dividing log(2X), the selected-prime count is
 ≫_{A,ε} X Q^{−ε}/(16·2^K·log(2X)) = X^{1−η ε−o(1)}.
Since ε>0 is arbitrary, this gives X^{1−o(1)} selected primes. The exact floor H permits any constant a strictly between 0 and η/12 for sufficiently large X.

Simpler fallback without quantitative Gallagher/Siegel: ordinary Linnik p≪Q^L in each allowed residue class, where L is an absolute exponent, gives X^{η−o(1)} distinct selected primes ≤X when y∼η log X and η<1/L. Different classes give distinct primes; p>y holds automatically. This also yields infinitely many growing-width screens but not the asserted near-linear exponent in dyadic intervals.

### 3. GRH conditional longer windows
Take H,y,K as in the conditional theorem, again Q as in (1). For p∈[X,2X] all relevant primes are coprime to Q for large X. The indicator of the prescription is
  1_{p≡29 (48)} ∏_{5≤ℓ≤y} [1+(3/ℓ)(p/ℓ)]/2.
Expand the base condition in all 16 Dirichlet characters mod48, and the product in its 2^K subsets. Every resulting character modQ has coefficient of modulus 1/(16·2^K). Only the empty subset with principal base character is principal, by conductor separation at primes ℓ≥5. On GRH the standard uniform prime character-sum estimate for nonprincipal characters (by explicit formula, e.g. Granville–Soundararajan, Character Sums to Smooth Moduli are Small, §2, Proposition 2.1 proof, https://www.cambridge.org/core/services/aop-cambridge-core/content/view/65D8AFB7DE3386CEC8EF0ED4288C369B/S0008414X00005897a.pdf/character-sums-to-smooth-moduli-are-small.pdf#page=5) is O(√X log²(QX)) on this interval after removing log weights; the imprimitive correction is harmless (indeed p>X>y). Since the sum of absolute coefficient weights is one, the aggregate nonprincipal error is the same. Thus the selected-prime count is
 (π(2X)−π(X))/(16·2^K) + O(√X log²(QX)).
Now log Q∼y=η log X loglog X, K∼η log X. The main term is X^{1−η log2+o(1)}, which dominates X^{1/2+o(1)} error when η<1/(2log2). This proves the conditional asymptotic.

Scope: these are many selected primes with true simultaneous nonsplit ordinary-prime exclusion and hence square-owner exclusion. No claim that other primes near the twelfth centers are rare, that any factorial row is squarefree, or that #1102 is solved.