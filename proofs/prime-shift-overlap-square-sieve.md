# Square-divisor cutoffs for growing prime shifts by overlap spacing

*AI-assisted proof note.* The shift is prime and ranges over a growing interval. The main cutoff includes common-Wieferich squares, uses no abc, and does not prove a fixed-shift theorem. The optional checked-abc improvement is labeled separately. The final section uses the published Bourgain–Chang bounds to improve both exponents by fixed positive powers: beyond (X^{4/3}) for all prime squares and (X^{5/3}) for ordinary prime squares when the prime shift range is proportional to (X).

## Statement
Fix c>0 and a finite nonempty menu K of distinct nonzero odd integers, of cardinality k. For large X put B=cX. Use uniformly weighted pairs (n,q) with 1≤n≤X, q≤B prime, and consider all values 2^n+k_i q, k_i∈K. Ignore the finite primes q dividing 2∏k_i (negligible), and if needed the O(log X) rows where a value is nonpositive. Let r_p be the number of distinct unit residues among the k_i modulo p² for odd p. Assume r_p<φ(p²) for every odd p (e.g. K={1} or {−1,1}), and put
    ρ_K=∏_{p≥3}(1−r_p/[p(p−1)])>0.
Let Y₀(X),Y₁(X)→∞ with Y₀=o(X^(4/3)(log X)^(2/3)) and Y₁=o(X^(5/3)(log X)^(1/3)). Then the proportion of pairs on which every menu value avoids ALL p² with p≤Y₀ AND ordinary p² with p≤Y₁ tends exactly to ρ_K. “Ordinary” means 2^(p−1)≠1 mod p². There is still positive lower density when Y₀=ε₀ X^(4/3)(log X)^(2/3), Y₁=ε₁ X^(5/3)(log X)^(1/3) for sufficiently small positive constants depending on c,K. Taking K={1} gives full Euler product ∏_(odd p)(1−1/[p(p−1)]). All p including 1093,3511 and any further Wieferich primes are treated in Y₀.

## Exact finite-shift sieve and p up to a fixed multiple of X
Fix U. For each odd p≤U, p|k_i gives no hit because 2^n is a unit. In q among the unit residues modulo p², the bad set is exactly {−2^n k_i^(−1):p∤k_i}; it has cardinality r_p independent of n. With modulus M_U=∏_(3≤p≤U)p², CRT gives exactly φ(M_U)∏_(3≤p≤U)(1−r_p/φ(p²)) good unit residues for every n. Dirichlet/PNT for each of the finitely many progressions modulo M_U gives the same normalized density uniformly over all these residue sets, because there are only finitely many of them as n varies. Thus finite cutoff survival is precisely the finite product plus o_U(1) in the actual pairs. This is why local independence holds even though q must be prime. The factors are positive by admissibility and the product converges since r_p≤k. There is no p=2 obstruction: q and every k_i are odd.

Fix η∈(0,1/2) such as 1/4. For U<p≤B^η, ordinary or not, use Brun–Titchmarsh for the at most k required prime-q unit residues modulo p²; because log(B/p²)≥(1−2η)log B, normalized row loss is O_{K,η}(∑_{p>U}p^−2). For B^η<p≤X^(3/4), the integer count q≤B in each residue is ≤ B/p²+1; normalized loss is O_K(B^−η log B+X^−1/4 log X)=o(1). For p in X^(3/4)<p≤R=CX, choose fixed C large in terms of c,K. At each n there are at most k possible q (p²>B). If two different n,n+h hit at this p, then p² | 2^h k_i q_i−k_j q_j. For 1≤h≤c₀ log X, this is nonzero by parity and its absolute value is <p², since |k_i q_i|≪X and p²≥X^(3/2). Thus hit exponents n are spaced by ≫log X, irrespective of the square-period and whether p is Wieferich. Summing at most O_K(X/log X+1) incident pairs per p through CX costs O_{c,K}(1/log X) normalized. Send U→∞ only after these estimates. In particular no ordinary-vs-W separation, no W counting hypothesis, and no hidden single-hit assumption at p≈B≈X is needed in the lower range.

## Overlap spacing above R
Let B_*=max_i|k_i|·B, and m_p=ord_(p²)2. Take r distinct q from all actual hits at this p and choose one menu multiplier and exponent for each. A fixed q and fixed multiplier can hit in at most one class mod m_p; hence total incident pairs at p ≤kr(X/m_p+1). For t≥2 and p²≥4 B_*^t put L_t=1+floor(log₂[p²/(4 B_*^t)]). For a t-subset S of selected q, the product of its congruences gives 2^(∑ n_i)≡(−1)^t∏ k_i q_i mod p². If two distinct t-subset sums differ by integer h with 0≤h<L_t, multiplying the lower product by 2^h gives two integers congruent modulo p². They differ because any q on one subset but not the other is absent from all opposite factors and from every k and from 2. Their absolute difference is at most (2^h+1)B_*^t<p², contradiction.

If m_p>X, use actual exponent sums on an interval of length tX: binom(r,t)≤1+tX/L_t, so r≪_t1+(X/L_t)^(1/t), and each q gives ≤k pairs. If m_p≤X, choose each representative exponent as a residue modulo m_p. The subset sums are spaced on that circle as well, by choosing the short forward cyclic difference h and using 2^m_p≡1 mod p². Thus binom(r,t)≤1+m_p/L_t and r≪_t1+(m_p/L_t)^(1/t). This remains valid if r<t or L_t≥m_p. For t=2, the low-period pair count is therefore
    O_K(X/m_p + X/(sqrt(m_p L_2))).
Selecting one multiplier per distinct q in the spacing argument preserves the unique prime support property; the factor k at counting time includes all possible multiplier hit classes.

## All primes above R
Choose C so p²≥4 B_*² and R≥X. On a prime dyad P<p≤2P, let d_p=ord_p2, so d_p≤m_p. The product ∏_{d≤D}(2^d−1) has log O(D²), hence # {p in dyad:m_p≤D}≪ min(D²,P)/log P, by Chebyshev for the other cap. Integrating gives Σ m_p^(−1/2)≪P^(3/4)/log P and Σ m_p^−1≪P^(1/2)/log P (also over the low-period subset). Up to P≤X^(1+δ), 0<δ<1/3 fixed, use L_2≥1. The normalized low-period loss is O(X^(−1/4+3δ/4)); high-period loss is O(X^(−1/2+δ)), both o(1) (δ<1/3 suffices). On p>X^(1+δ), L_2≫_δ log X. Sum dyadics through Y₀; the normalized low-period loss is
    O( Y₀^(3/4)/(X sqrt log X) + Y₀^(1/2)/X ),
and high-period loss is O(Y₀/(X^(3/2) sqrt log X)) (also absorb constant terms in the high-period bound). At critical Y₀=ε₀ X^(4/3)(log X)^(2/3), only the first term is nonvanishing and equals O(ε₀^(3/4)). This includes W primes without any reciprocal-order premise.

## Ordinary primes above R
For ordinary p, m_p=p d_p>X. Up to 2 B_*^(3/2) use t=2. The initial range R<p≤X^(1+δ) is already o(1); above it L_2≫log X, and total normalized loss through 2 B_*^(3/2) is O(1/sqrt log X). Above 2 B_*^(3/2) switch to t=3. Up to X^(3/2+δ') with 0<δ'<1/6, L_3≥1 gives normalized loss O(X^(−1/6+δ')). (Here L_3 is the spacing integer for t=3, not an iterated logarithm.) For larger p this spacing is ≫log X, giving normalized ordinary loss through Y₁ of O(Y₁/[X^(5/3)(log X)^(1/3)]). At scale ε₁ this costs O(ε₁).

Union bounds jointly apply to both specified cutoffs. The finite-cutoff survivor density gives the matching limsup of ρ_K for Y₀→∞. This proves the limiting density and positive lower density at small fixed constants. The result cannot by itself conclude any fixed shift works, since the successful prime shifts may tend to infinity with X.
## Stronger unconditional ALL-prime cutoff via rough triple products

The all-prime cutoff actually reaches
     Y₀ = X^(4/3) exp(o((log X)^(1/3)))
with the same exact limiting survivor density (and Y₀=X^(4/3)exp(ε(log X)^(1/3)) costs at most O_(c,K)(ε), yielding positive lower density for small ε jointly with the ordinary cutoff). Use the preceding estimates only through P₀=X^(4/3), where their loss is o(1). Trimming q≤B/log B loses o(1) of all row pairs. The stronger argument considers P₀<p≤P₀ exp(u(X)), with u(X)=O((log X)^(1/3)). In this full band N=B³/p² is X^(1/3−o(1)), and p≫N.

For the selected distinct hit shifts at p with m=m_p≤X, take all 3-subsets. For each phase sum modulo m and each product of the three menu multipliers (finitely many possibilities), the products Q=q₁q₂q₃ are distinct positive integers ≤B³ in one residue class modulo p². They have no prime factor below B/log B. The progression Q=r+p²j contains O(N) possible integer j; for any prime ℓ≤N^(1/8), exactly one class of j mod ℓ makes Q divisible by ℓ, because ℓ≠p. A Selberg upper bound gives O(N/log N) such rough Q uniformly in the progression residue; a proof is below. Since log N≍log X, each phase contributes O_K(N/log X) products. Consequently
     binom(r,3) ≪_K m B³/(p² log X),
     r ≪_K 1+ B m^(1/3)/[p^(2/3)(log X)^(1/3)].
The total actual pair incidences at p are at most O_K(X/m)·r, using m≤X. Rank-one integration with exponent 2/3 gives Σ_{p~P} m_p^(−2/3)≪P^(2/3)/log P. Thus on each dyad the new term has normalized cost O((log X)^−1/3), with the factor P^(−2/3) exactly canceling the period moment. The additive X/m term is negligible even when summed through the whole band by the previous 1/m rank bound. There are O(1+u(X)) dyads, so the normalized cost is O((1+u(X))/(log X)^(1/3)). For m>X keep the two-product spacing estimate r≪√(X/log X), yielding total normalized high-period cost Y₀/(X^(3/2)√log X)=o(1). This enlarged all-prime cutoff does not interfere with any ordinary p cutoff proven above.

Elementary upper sieve inside the progression (only needed for the uniform O(N/log N)): take z=floor(N^(1/8)) and G=Σ_{d≤z}μ²(d)/φ(d)≫log z. For squarefree d≤z introduce real Selberg coefficients by y_k=μ(k)/(φ(k)G) for squarefree k≤z and y_k=0 otherwise, then λ_d/d=Σ_{j≤z/d}μ(j)y_{dj}. Möbius inversion gives λ₁=1, λ_d=0 for nonsquarefree d, and |λ_d|≤d/φ(d)≤d. At a rough Q only d=1 in the support divides it, so the square of Σ_{d|Q}λ_d is 1. Expanding and counting j gives upper bound N Σ_{d,e} λ_dλ_e/[d,e]+O((Σ|λ_d|)²), because congruence modulo each [d,e] still selects exactly one residue. The main quadratic form equals Σ_k φ(k)y_k²=1/G, by gcd(d,e)=Σ_{k|d,e}φ(k). Error O(z⁴)≪N^(1/2), proving the estimate. The lower bound on G follows already from the elementary positive density of squarefree integers and φ(d)≤d.

Optional checked-abc refinement (not needed above): on p>X only Wieferich primes can have m_p≤X. Since p W of rank d divides 2^d−1 to depth ≥2, the [effective-abc defect budget](effective-abc-high-square-witnesses.md) gives Σ_{p W,d_p≤D}log p≪D²/L_3(D). Integrating in a dyad for m_p^(−2/3) improves the bound by a factor L_3(P)^(−1/3) (split m<P^(1/4) first; on larger m the iterated logs are comparable; transition is sqrt(P L_3(P))). Thus the band width u may be o((log X L_3(X))^(1/3)) with the checked theorem. Neither cutoff gives any fixed prime shift infinitude.
## Distribution of survivor fractions by prime shift
For each fixed menu K, define R_X(q) as the fraction of sampled exponents n surviving both cutoffs. The empirical law of R_X(q) over prime q≤B converges in Wasserstein-1 to R_∞(Q), where Q has independent Haar-unit components Q_p∈Z_p^×, and R_∞(Q) is Haar measure on Zhat of exponents avoiding every p² for all menu values with q replaced by Q_p. At finite U, the exponent sieve is periodic with a period depending only on U, so R_X truncated at U differs uniformly over q from the corresponding Haar measure R_U by O_U(1/X). Prime AP over fixed modulus gives the law of these Q residues. The proved high-prime incidence bound plus the O(Σ_{p>U}1/p²) middle-prime tail gives mean truncation error tending to zero as U→∞. This uses the little-oh cutoff ranges, not necessarily the selected positive-density constant endpoints.

Exact zero-atom description: R_∞=0 occurs, almost surely over Q, if and only if a finite family of bad congruences already covers all exponents. In fact conditioning on Q_p for p≤U, and applying Fubini over every early surviving exponent, each future p independently removes probability r_p/φ(p²), so
    E[R_U−R_∞ | Q_{≤U}] = R_U (1−∏_{p>U}(1−r_p/φ(p²))).
Consequently P(R_∞=0, R_U>0)≤Σ_{p>U}r_p/φ(p²). If all R_U>0 but R_∞=0 the same bound holds for every U and tends to 0. This criterion does not imply that finite covering is impossible for every potential Q.

Concrete K={1} consequence: an independent exact modular scan of every odd prime through U=1,000,000 yielded only 1093 and 3511 as base-2 Wieferich primes. The algorithm is a sieve of Eratosthenes followed by deterministic binary modular exponentiation of 2^(p−1) mod p² for each p. Their periods mod p² are 364,1755; include also p=3,5,7,13 with periods 6,20,21,156, respectively. The sum of their reciprocal periods is 0.274014 or less, so this group of at most six singleton congruences cannot cover all exponents, for ANY choice of Q residues. Its joint period has prime divisors only 2,3,5,7,13. Process all remaining p≤U in increasing order; each is ordinary, and its period p·d_p contributes the new prime p not dividing any earlier period, including the fixed initial group. Refine any surviving exponent progression along the p factor to avoid this one bad class; a nonempty progression always survives. Thus R_U≥1/L_U deterministically, with L_U the full joint period. The tail sum is ≤1/U using Σ_{m>U}1/[m(m−1)]=1/U. Conditional Markov then gives P(R_∞≥1/(2L_U)) ≥1−2/U. Via distribution convergence, a liminf of at least 1−2·10^−6 of growing prime shifts q≤B have R_X(q)>1/(3L_U), a fixed positive threshold (tiny, but independent of X). This is not a fixed q infinitude statement, and the finite scan and sorted CRT argument suffice for the quoted explicit bound.
## Larger polynomial prime-shift menus
If B≈X^α with any fixed α≥3/2, the exact all-square survivor limit ρ_K holds through Y=o(B√(X log X)), with positive lower density at a sufficiently small fixed multiple. In particular B≈X^(3/2) gives an all-square cutoff X²√log X. The lower-prime proof above works unchanged with integer residue counting up to B^(3/4) and parity/no-consecutive-hit gaps ≫log B from there through C B. Choose C large enough that p≥CB implies t=2 spacing is defined. For medium p≤B X^δ with any fixed 0<δ<min(α/3,1/2), use L₂≥1: low-period dyadic rank contribution is O((B X^δ)^(3/4)/B)=o(1), high periods O(X^(δ−1/2))=o(1); the harmless 1/m term is smaller. For p>B X^δ, L₂≫log X. The GLOBAL reciprocal low-period rank bound over p≥CB with m_p≤X is
    Σ m_p^−1/2 ≪ X^(3/2)/log B,   Σ m_p^−1 ≪ X/log B,
by integrating the cumulative all-prime log rank budget O(D²) up to X and dividing by log B. Thus normalized low-period loss in this entire range is O(X^(3/2)/(B√log X)+X/B)=o(1). High periods use multiplicity at most k and t=2, costing O(Y/(B√(X log X))). All hypotheses and non-fixed-shift limitations are as before. The near-full-by-shift law follows identically whenever the normalized tail error vanishes.
Quantitative survivor fractions, stronger than the 1/L_U fallback: for K={1} or K={−1,1}, write k=1 or 2. On the initial group S={3,5,7,13,1093,3511}, union bound retains at least 1−kΣ_{p∈S}1/m_p, where the listed periods give sum 0.27401302401302396 (the exact sum is rational). Every later ordinary p≤U supplies a new prime p; in EACH prior allowed residue class, the fraction removed by its at most k forbidden classes is ≤k/p (because their p-coordinate is prescribed and initially uniform). Hence uniformly in Q,
    R_U ≥ (1−kΣ_{p∈S}1/m_p) · ∏_{3≤p≤U,p∉S}(1−k/p).
For reproducibility, with D=10^12 initialize z=D, run a prime sieve through U=10^6 also testing 2^(p−1) mod p² as above, and for each p∉S, p odd, update z←floor(z(p−k)/p). The downward-rounded z values are 192839452942 (k=1), 36163523898 (k=2). Multiplying by the exact rational initial factor and again rounding down yields R_U≥0.139998931292 and ≥0.016344970813 respectively. Conditional relative Markov at one-half implies liminf proportion at least 1−2·10^−6 of prime shifts with R_X(q)>0.069 in the single-shift menu and at least 1−4·10^−6 with R_X(q)>0.008 for both signs. Uses the sharper cutoff little-oh ranges on X, and still does not keep q fixed.
## Polynomial improvements using Bourgain–Chang (strongest unconditional exponents)

There exists δ>0 independent of c,K such that the SAME exact Euler survivor density holds for all-square cutoff Y₀=X^(4/3+δ/4) AND ordinary cutoff Y₁=X^(5/3+δ/10). Shrink δ≤1/10 if desired. This doubles as a simpler way to extend beyond the rough triple-product logarithmic range when using this published analytic input.

Primary input: [Bourgain and Chang, C. R. Math. 339 (2004), Theorems 2.1 and 2.5](https://doi.org/10.1016/j.crma.2004.08.007). Modulus q=p² satisfies their bounded sum of prime-power exponents and p>q^ε₀ (e.g. ε₀=1/4). Use their ε=1/16. If d_p=ord_p2≥p^(1/4), the premise O_p(2)>q^ε holds. Theorem 2.1 bounds every coprime-frequency exponential sum over H=<2 mod p²>, whose projection has size d_p, by O(m_p p^(−δ₀)), δ₀>0. Theorem 2.5 bounds the corresponding sum along 2^s for 1≤s≤T by O(T p^(−δ₀)) for T=t floor X, t=2 or3, since p≤X² and T>q^ε. Multiplication by a fixed unit changes only the frequency. Use a common lower δ₀ from the two theorems.

Elementary Fourier transfer: for interval I=[1,N]⊂[0,p²), its Fourier coefficients at h≠0 satisfy |Ihat(h)|/p²≪1/min(h,p²−h). Thus the coprime frequencies contribute O(length·p^(−δ₀)log p). Frequencies h=pc, 1≤c≤p−1, have bound O(1/[p min(c,p−c)]) and even with trivial exponential-sum bound contribute O(length·log p/p). The principal term is length·N/p². Shrinking δ to absorb logs, both complete H cosets and incomplete powers multiplied by a unit have interval count
    ≪ length·(N/p²+p^−δ).
This uses no extra finite-field result for nonunits.

Take p beyond a large constant times B∼X, so B^2<p²; and beyond 2 B_*^(3/2) for t=3, so B^3<p². For distinct prime shifts choose one representative hit and one multiplier as before. For each t-subset, partition by the product of its multipliers (fixed finitely many). The products Q of its q shifts are distinct positive integers ≤B^t, and therefore have distinct residues mod p². Each Q belongs to the appropriate fixed H coset; if m_p>X, it has expression as the appropriate unit multiple of 2^S for an actual exponent sum 1≤S≤tX, with distinct products in the same multiplier class forcing distinct sums. The interval estimate yields, for d_p≥p^(1/4),
    r^t ≪_K 1+m_p(B^t/p²+p^−δ) when m_p≤X,
    r^t ≪_K 1+X(B^t/p²+p^−δ) when m_p>X.
Here r is the number of distinct prime shifts at p; the harmless +1 handles r<t. All relevant q and multipliers are units at p.

For low m_p≤X (necessarily W above p>X) take t=2. The number of incident pairs per p is O_K(X/m_p + X m_p^−1/2(B/p+p^−δ/2)). Rank integration gives for each dyad p~P normalized contributions O(P^1/2/X + P^−1/4 + P^(3/4−δ/2)/X). If d_p<p^(1/4), then m_p=d_p in this branch; use combinatorial r≪m_p^1/2 without any gap and truncated rank integration Σ_{m_p≤(2P)^1/4}m_p^−1/2≪P^3/8/log P, giving normalized O(P^3/8/X). With Y₀=X^(4/3+δ/4), the potentially growing analytic term is power-saving because (4/3+δ/4)(3/4−δ/2)<1. All the stated dyadic bounds sum to o(1).

For high m_p>X use t=2 through Y₀, which is <X^(3/2) by δ≤1/10. The analytic contributions normalized per dyad are O(P/X²+X^−1/2+P^(1−δ/2)/X^(3/2)); small d_p exceptions use #p≪P^1/2/logP and r≪X^1/2. Thus all prime-square loss above CX through Y₀ is o(1).

For the additional ordinary tail, m_p>X always for p>CX. The earlier elementary t=2 argument reaches 2 B_*^(3/2) with o(1) normalized loss. Switch thereafter to t=3 interval count. Above this, high periods with large d_p have normalized dyadic costs O(P/X²+P^(1/3)/X^(2/3)+P^(1−δ/3)/X^(5/3)); at Y₁=X^(5/3+δ/10) these decay by powers, since (5/3+δ/10)(1−δ/3)<5/3 and Y₁<X². Small d_p exceptions again have #p≪P^1/2/logP and combinatorial r≪X^1/3. Thus this extension also has zero limiting tail cost. All local Euler-product, shifted-menu empirical laws, and explicit per-shift positive fractions apply with these stronger polynomial cutoff values (or any smaller cutoffs tending to infinity). No assertion follows for a fixed q or for untruncated squares.

## An explicit larger fraction of surviving rows per prime shift

The finite-period union bound alone gives stronger constants than the sorted insertion bound. At \(U=10^6\), the exact rounded-up sum of \(10^{12}/m_p\) over all odd primes \(p\le U\), with \(m_p=\operatorname{ord}_{p^2}(2)\), is 320650859654. Hence \(R_U\ge0.679349140346\) for the single shift and \(R_U\ge0.358698280692\) for the simultaneous two signs, uniformly in the Haar coordinates. Given \(R_U\), the conditional mean lost after this cutoff is at most \((k/U)R_U\) for menu size \(k\). The conditional Markov bound at one-half, then the empirical limit, gives:

- A lower limiting proportion at least \(1-2\cdot10^{-6}\) of growing prime shifts has more than 0.339 of rows surviving for the single shift.
- A lower limiting proportion at least \(1-4\cdot10^{-6}\) has more than 0.179 of rows surviving both signs.

One may also use thresholds 0.599 and 0.299 at the expense of exceptional proportions \(9\cdot10^{-6}\) and \(13\cdot10^{-6}\), respectively, by testing the limiting thresholds 0.600 and 0.300. These are still truncated square tests on growing shift families.

The finite sum is reproducible with exact integer arithmetic:

~~~js
const U=10**6, scale=10n**12n, sp=new Int32Array(U+1);
for(let p=2;p<=U;p++) if(!sp[p]){
  sp[p]=p; for(let k=p*p;k<=U;k+=p) if(!sp[k]) sp[k]=p;
}
function power(a,e,m){
  let r=1n;
  for(;e;e/=2n,a=a*a%m) if(e%2n) r=r*a%m;
  return r;
}
let sum=0n, W=[];
for(let p=3;p<=U;p+=2) if(sp[p]===p){
  const P=BigInt(p); let d=p-1, z=d;
  while(z>1){
    const q=sp[z];
    while(z%q===0) z/=q;
    while(d%q===0 && power(2n,BigInt(d/q),P)===1n) d/=q;
  }
  const w=power(2n,P-1n,P*P)===1n;
  if(w) W.push([p,d]);
  const m=BigInt(w?d:p*d);
  sum+=(scale+m-1n)/m;
}
if(sum!==320650859654n||JSON.stringify(W)!=="[[1093,364],[3511,1755]]") throw Error("sum");
~~~

## Uniform short intervals of integer shifts
There is a fixed ε>0 such that for every integer interval I⊂[1,CX] of length H≥X^(1−ε), the proportion of (n,q), 1≤n≤X, q∈I, passing the simultaneous all-square cutoff X^(4/3+ε) and ordinary cutoff X^(5/3+ε) for 2^n+k_i q tends uniformly to
    (3/4) · ∏_(p odd)(1−r_p/p²),
for any fixed finite odd multipliers k_i. Here r_p is again the number of distinct unit k_i choices mod p². At p=2 and n≥2, all k_i are odd and bad q is exactly 0 mod4, yielding factor 3/4. For any fixed finite prime set the CRT conditions on uniform integer q in I give this product uniformly in n and moving I, with O(fixed modulus/H) error. For K={1} (or both signs with local r_p=2 for odd p), this is a squarefree sieve density for arbitrary short moving integer-shift intervals, not just primes; the K={1} density is 1/ζ(2).

For U<p≤X^(.6), count at most H/p²+1 shifts per n and multiplier: normalized loss ≪_K Σ_{p>U}p^−2 + X^(.6)/H. For X^(.6)<p≤CX (replace C by a larger fixed constant so later p exceed all |k_i q|), H≤CX<p². For d_p≥p^.25 the Bourgain–Chang interval transfer on the actual moving q interval gives at most O_K(X(H/p²+p^−δ)) total hits per p: use the complete power subgroup over one period and repeat ≤2X/m_p times if m_p≤X, or the incomplete powers at length X if m_p>X. Replacing coefficients by −k_i^−1 is valid for all such large p. Small d_p dyadic exceptional count is O(P^.5/log P) and trivial ≤kX hit pairs per prime. Relative to XH the total medium loss is o(1) if ε≤δ/100.

The high p product argument needs only one change: a product Q of t distinct integer shifts q≤CX can have multiple t-subsets, but at most d_t(Q)=X^o(1) representations for fixed t=2,3, by the standard fixed-order divisor bound and Q≤(CX)^t. Partition by signed multiplier products as before. Distinct Q still force distinct residues for p² above the product height, and if m_p>X they force distinct actual exponent sums within each multiplier-product class. Thus the complete and incomplete Bourgain–Chang bounds for r^t gain only a factor X^o(1). For small d exceptions, use the same multiplicity bound with the elementary count of available m_p cyclic phases (low periods) or O(X) exponent sums (high periods), giving r≤X^o(1) m_p^(1/t) or X^(1/t+o(1)). These are enough; no parity or log-gap performance is needed in the high range.

After normalizing by XH instead of Xπ(B), the old high-range power estimates incur at most X^(ε+o(1)) loss. All powers still decay at claimed cutoffs when ε≤δ/100, δ small. In the ordinary transition through 2(max|k|CX)^(3/2), use the ANALYTIC t=2 bound: the P^(1−δ/2)/X^(3/2) term decays by a strict power at this endpoint, unlike the elementary spacing-only log gain. Then t=3 gives the ordinary exponent. The local upper bound applies since the all-square cutoff tends to infinity. The same proof can keep q odd (then omit the 3/4 factor) or choose an admissible fixed congruence progression in q, with an adjusted finite local factor. The point remains that H tends to infinity; fixed shifts are not settled.
## Product-width improvement for every interval of length H≥X^λ, λ>2/3

Fix any λ in (2/3,1], C>0, and the same finite odd multiplier menu. There is ε=ε(λ)>0 such that for EVERY integer interval I⊂[1,CX] of length H≥X^λ, the uniform integer-pair survivor density described above holds jointly through all-square cutoff
    Y₀=H^(4/3) X^ε
and ordinary cutoff
    Y₁=H X^(2/3+ε).
This is also uniform in the starting exponent window N+1,…,N+X for arbitrary N≥0. In particular H=X^(3/4) gives all squares through X^(1+ε) and ordinary through X^(17/12+ε). The Euler factor is (3/4)∏_(p odd)(1−r_p/p²), where r_p counts distinct unit multipliers mod p². Restricting q to odd integers removes the 3/4 factor. No growth bound on 2^N is invoked.

To prove it, choose κ with 2(1−λ)<κ<λ. Up to p≤X^κ after a fixed cutoff U, integer residue count removes at most O_K(Σ_{p>U}p^−2+X^κ/H), so the finite CRT limit transfers there. For p>X^κ ignore finitely many p dividing a multiplier. In each t-subset of selected distinct q shifts the unsigned product Q belongs now to an integer interval of width T_t≪(CX)^(t−1)H, by the mean value theorem for the t-th power. Partition by the fixed product of menu multipliers. Allow a factor X^o(1) for the divisor-bound multiplicity of the same Q (t=2,3 fixed). If T_t<p² use Bourgain–Chang interval discrepancy exactly as in the preceding section, now on that actual moving interval; no requirement that its left end be below p². If T_t≥p², there are O(T_t/p²) product lifts of each residue; hence the trivial count over m possible residues or over O(X) exponent sums already gives the same main term without error. Thus for d_p≥p^.25
   r^t ≪ X^o(1) D [T_t/p²+p^−δ],
with D=m_p for low period m_p≤X and D=X for high period, and with additive O(1) allowed. For d_p<p^.25 the same statement holds with error p^−δ replaced by 1 (trivial residue/phase count). The high-period incomplete-sum estimate is translation-invariant in exponent start by absorbing 2^(tN) into the unit multiplier. All sums below include an absorbable X^o(1), and work at p≤Y₀,Y₁<X² by choosing ε small.

For all primes through Y₀ use t=2. At low periods, the normalized dyadic main term is O(√(X/H) P^−1/4); this is polynomially small already at P=X^κ by κ>2(1−λ). The analytic error term is O(P^(3/4−δ/2)/H), also small at Y₀ for ε sufficiently small. The trivial additive term is O(P^1/2/H). Low-d exceptions replace the rank moment P^3/4 by the truncated P^3/8, which deals with the missing p^−δ. For high periods the main is O(H^−1/2); the error is O(P^(1−δ/2)/(X^1/2 H)); low d exceptions are even smaller by the rank count O(P^1/2/log P). Thus the all-square tail vanishes.

For ordinary p≤X, any remaining low-p loss after p>X^κ can simply be counted per fixed q by the one residue modulo p d_p: the main reciprocal-period tail Σ_{p>X^κ}1/(p d_p)→0 by rank or d_p≫log p, and π(X)/X→0. For ordinary p>X, m_p>X. Use t=3 immediately, with wrap allowed: normalized main term O(P^(1/3)/H^(2/3)), error O(P^(1−δ/3)/(X^(2/3)H)); both are polynomially small through Y₁ because λ>2/3 and ε can be arbitrarily small fixed. Small-d exceptions again use rank count and trivial interval. Sum O(log X) bands without loss of convergence. Fixed local cutoff gives the matching limsup. As before, H grows; no individual fixed shift is proved squarefree infinitely often.
