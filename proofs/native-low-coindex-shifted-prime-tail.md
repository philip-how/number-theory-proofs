# Weighted anatomical sieve removes native square-owner coindices up to the exponent 1−log 2

2 January 2027. AI-assisted partial theorem for homogeneous plus/minus-one families, not a resolution of Erdős #1102. This is a stronger direct version of the shifted-prime-divisor approach: instead of multiplying by the coindex and importing a complete shifted-prime count, sieve the actual coindex-linear polynomial with a weighted divisor anatomy constraint. It improves the earlier log-coindex exponent δ=0.086071… to any α<1−log 2=0.306852…, with a near-endpoint refinement.

All logarithms are natural unless a base is displayed. For an odd prime p put D_p=ord_p2, d_p=odd part of D_p, A_p=(p−1)/d_p.

**Theorem 1.** Set β=1−log 2. For every fixed 0<α<β there exists γ>0 such that uniformly X≥1 and large Y,
    #{m≤X: ∃ odd prime p>Y, d_p|m, A_p≤(log p)^α}
         ≪_α X/(log Y)^γ.                                  (1)
No assumption that p is Wieferich. For any fixed signed binary color s the same estimate holds with A_p replaced by the actual native coindex k_p=(p−1)/D_p on contacting primes, with a color-dependent constant. Simultaneously for colors s≤σ log_2 log p, α+σ<β, the analogous bound holds with some γ>0 depending on α+σ.

**Theorem 2 (near endpoint).** For every fixed C>sqrt(2) log 2 define, for sufficiently large p,
    K_C(p)=(log p)^β exp(−C sqrt(log log p · log log log p)).
Then uniformly all X≥1 and large Y, for some γ>0 depending only on C,
    #{m≤X: ∃ odd prime p>Y, d_p|m, A_p≤K_C(p)}
         ≪_C X/(log log Y)^γ.                              (2)
The same holds in any fixed color for its actual coindex k_p≤K_C(p), constants depending on the color. More generally allow arbitrary colors subject to the full product A_p≤K_C(p).

For a plus or minus binary color with squarefree pure-dyadic seed, removing all ordinary squared prime sources and all native W sources below either of these coindex cutoffs leaves a set of positive natural density of odd multipliers m. For full squarefree density it suffices that the distinct high-coindex native W rank labels which are R-rough have summable reciprocals for some fixed R; see §6 below. No such high-index bound proved here.

## 1. Uniform random-thinning weighted upper sieve

Let 0<t<1 be fixed (eventually t=1/2); for y large define Ω_y(n)=∑_{ℓ≤y prime} v_ℓ(n). For all T≥y and positive integers A we claim
    Σ_{y<d≤T, Ad+1 prime} t^{Ω_y(d)}
       ≪_t (A/φ(A))² T/(log y)^{2−t},                     (3)
and
    Σ_{n≤T} t^{Ω_y(n)} ≪_t T/(log y)^{1−t}.                (4)
For (3) take selected sieve primes 3<ℓ≤z=y^η with fixed sufficiently small η>0. At every selected prime ℓ not dividing A require that Ad+1 is not zero mod ℓ, excluding a single nonzero residue. In addition independently at each selected prime, with probability 1−t exclude residue d≡0 as well. If ℓ|A, impose only the random exclusion, since Ad+1 is never zero mod ℓ. For every admissible d>y with Ad+1 prime, the fixed conditions indeed hold (Ad+1>y>z), and the probability of surviving the random conditions is t^{ω_z'(d)}, where ω_z' counts the DISTINCT selected prime divisors. Since Ω_y(d)≥ω_z'(d), this probability is ≥t^{Ω_y(d)}. Thus the weighted sum is bounded by the expected number of surviving integers in the interval (y,T].

For each outcome the local forbidden count ρ(ℓ) is at most two, with ρ(ℓ)<ℓ. The product growth condition for the standard bounded-dimension upper-bound sieve holds uniformly by Mertens, since 0≤ρ(ℓ)≤2. Take upper level U=T^{1/4}; the ratio log U/log z is ≥1/(4η), arbitrarily large constant, since T≥y. The fundamental lemma upper weights supported on squarefree d≤U give the bound
    ≪ T ∏_{3<ℓ≤z}(1−ρ(ℓ)/ℓ) + O(U (1+log U)²)
with absolute constants independent of the outcome, A, y and T. For a standard bounded-dimension upper-weight reference see Tao–Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, JLMS 106 (2022), Lemma 3.2, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12663 . The exact CRT residue count error per squarefree modulus d is O(∏_{ℓ|d}ρ(ℓ))≤2^{ω(d)}; summing over d≤U gives the displayed error (even O(U log U) would suffice). In applying this sieve one may set ρ=0 at all unselected primes. The error is o(T/(log y)^2) uniformly T≥y, so harmless.

By independence the expected product equals
    ∏_{3<ℓ≤z, ℓ∤A}(1−(2−t)/ℓ)
    ·∏_{3<ℓ≤z, ℓ|A}(1−(1−t)/ℓ).
The first full product if all ℓ∤A is ≪_t(log y)^{−(2−t)} by Mertens (log z=η log y). At each prime dividing A the correction ratio is 1+1/(ℓ−(2−t))≤(1−1/ℓ)^{-2} for ℓ≥5 and 0<t<1. Hence total correction ≤(A/φ(A))². This proves (3).

For (4) impose no fixed conditions and use only the random independent zero-residue exclusion on 3<ℓ≤z. The identical sieve proof gives expected product ∏(1−(1−t)/ℓ)≪_t(log y)^{−(1−t)}, with the same negligible CRT error. Again survival probability of n is ≥t^{Ω_y(n)}. Both weighted bounds are uniform, and no analytic distribution of the values of Ad+1 beyond an upper sieve is used.

For later use, also the elementary weighted harmonic bound, uniform V≤y^5, is
    Σ_{n≤V} t^{Ω_y(n)}/n ≪_t (log y)^t.                  (5)
Expand the nonnegative Euler product over all primes ≤V, allowing arbitrary exponents, which only enlarges this sum. For ℓ≤y the factor is (1−t/ℓ)^{-1}; for y<ℓ≤V it is (1−1/ℓ)^{-1}. The former product is O((log y)^t) by Mertens, the latter O(1) because V≤y^5. This proves (5), including V<y.

## 2. An elementary large-Ω tail, uniformly even for a moving threshold

Let L=log log y. For 1≤w≤3/2 the multiplicative function w^{Ω_y(n)} is a divisor convolution of 1 with a nonnegative multiplicative function g, supported on y-smooth integers, with g(ℓ^a)=(w−1)w^{a−1} for ℓ≤y and a≥1. Therefore
    Σ_{m≤X} w^{Ω_y(m)}
       ≤ X ∏_{ℓ≤y}(1+(w−1)/(ℓ−w))
       ≪ X exp((w−1)L),
the last inequality by Mertens and uniform O(ℓ^-2) local logarithmic error (small ℓ handled by an absolute constant). Markov with w=1+ε, 0<ε≤1/2, gives
    #{m≤X: Ω_y(m)>(1+ε)L}
        ≪ X exp(−Q(1+ε)L),
    Q(u)=1−u+u log u.                                   (6)
All constants absolute for this ε range, so ε may vary with y. For fixed ε>0, Q(1+ε)>0; as ε→0, Q(1+ε)=ε²/2+O(ε³).

This elementary argument avoids requiring uniform moving-threshold constants from a fixed-parameter Hardy–Ramanujan theorem. The general anatomy principle is that of McNew–Pollack–Pomerance, *Numbers divisible by a large shifted prime and large torsion subgroups of CM elliptic curves*, IMRN 2017, §2.1, https://www.nathanmcnew.com/erdoswagstaff20.pdf, but the weighted coindex argument here does not require their estimate.

## 3. One logarithmic height band

Fix a sufficiently large y and consider all candidate prime witnesses in the band y²≤p<y⁴ with positive integer A≤K, where K will be a fixed power of log y or smaller. The candidate rank d=(p−1)/A satisfies y<d≤y⁴ for all large y (because K is polylogarithmic). Suppose d|m≤X. If X≤y no witness. Otherwise restrict first to m with Ω_y(m)≤(1+ε)L. Write m=d n and note exact additivity Ω_y(m)=Ω_y(d)+Ω_y(n), without any gcd assumption. Then
    # witness multipliers in the restricted set
       ≤ t^{−(1+ε)L} Σ_{A≤K} Σ_{y<d≤y⁴, Ad+1 prime} 
                t^{Ω_y(d)} Σ_{n≤X/d} t^{Ω_y(n)}.
Terms for d>X vanish and p-band restriction can be discarded inside this upper bound. We use two cases to estimate the weighted double sum prior to the factor t^{−(1+ε)L}.

Case I: X≥y⁵. For all d≤y⁴, X/d≥y, so by (4) each inner n-sum is at most O(X/[d(log y)^{1−t}]). Partial summation of (3), uniformly y≤T≤y⁴, yields
    Σ_{y<d≤y⁴, Ad+1 prime} t^{Ω_y(d)}/d
       ≪ (A/φ(A))² (log y)^{t−1}.
Indeed each endpoint term gives O((log y)^{t−2}), and integrating dt/t over this range supplies O(log y). Thus weighted double sum for each fixed A is
    ≪ (A/φ(A))² X (log y)^{2t−2}.

Case II: y<X<y⁵. Swap the d,n summations. If n≤X/y, set T=X/n≥y and apply (3) to its d-sum, dropping the d≤y⁴ bound. If n>X/y the original d-sum is empty. Then by (5) the weighted double sum for each fixed A is
    ≪ (A/φ(A))² X/(log y)^{2−t} Σ_{n≤X/y}t^{Ω_y(n)}/n
    ≪ (A/φ(A))² X (log y)^{2t−2}.
Hence this bound is uniform all X and avoids assuming a large cofactor. 

Use the elementary estimate Σ_{A≤K}(A/φ(A))²≪K. To see it, expand (A/φ(A))²=∑_{b|A}g'(b) with g' multiplicative supported on squarefree b and g'(ℓ)=(1−1/ℓ)^{-2}−1=O(1/ℓ). Summing multiples yields ≤K∏_ℓ(1+g'(ℓ)/ℓ)≪K by absolute convergence. This also handles K bounded. Combine with (6) and choose t=1/2. The complete band count is at most a constant times
    X [exp(−Q(1+ε)L) + K exp((−β+ε log 2)L)],            (7)
where β=1−log 2. This exact inequality is the main point: high Ω is counted just once across all coindices, not K times, and the weighted prime constraints gain the second sieve dimension on the low-Ω bulk.

## 4. Sum over logarithmic bands

Partition p by 2^j≤log p<2^{j+1} and take y=exp(2^{j−1}), L=(j−1)log 2. Then y²≤p<y⁴ as required, and log log p=L+O(1).

For Theorem 1 take K≪(log y)^α (constant factors for fixed color allowed), and choose fixed ε∈(0,1/2] small enough that ε log2<β−α. Formula (7) is ≪X exp(−γ_0 L) for some γ_0>0. Sum geometric tails from j≥floor(log_2 log Y) to infinity, giving (1), with constants if needed to cover initial finite j. For growing colors s≤σ log_2 log p, total multiplier at most O((log y)^{α+σ}); use α+σ in place of α. This proves the first theorem.

For Theorem 2, K≪exp(β L−C sqrt(L log L)) (evaluate the increasing endpoint function at log log p=L+O(1), changing log K by O(1)). Take fixed a satisfying sqrt(2)<a<C/log 2 and set ε=a sqrt(log L/L), which is ≤1/2 for large L. Then
    Q(1+ε)L = (a²/2) log L + o(1)
because ε³L=O((log L)^{3/2}/sqrt L)=o(1). The first term in (7) is O(L^{−a²/2}), and the second is O(exp(−(C−a log2) sqrt(L log L))). Since a²/2>1, both are summable over j≥J and jointly O(J^{-γ}) for some γ>0, e.g. any 0<γ<a²/2−1. With J=floor(log_2 log Y) this proves (2). No assertion at the threshold C=sqrt(2) log2.

## 5. Exact coindices on actual owner rows

For odd m in plus color s, p|2^{2^s m}+1 iff D_p=2^{s+1}d_p and d_p|m; for minus iff D_p=2^u d_p with u≤s and d_p|m. The multiplier A_p=(p−1)/d_p is 2^{s+1} k_p for the plus family and 2^u k_p for the minus. Fixed binary factors only change the band K by a fixed constant, which does not affect (1) or (2). Variable colors with s≤σ log_2 log p give the product factor O((log p)^σ), proving the asserted first-theorem growing-color version.

Because these counting statements allowed any pair (A,d) with Ad+1 prime satisfying the given height and multiplier range, no actual native W property was needed in deriving them. The full order identity only specializes the theorem to genuine actual owners.

## 6. Density consequence with explicit ordinary tail and remaining high labels

Let the pure-dyadic seed for one fixed signed color be squarefree. By LTE a contacting ordinary p with v_p(2^{p−1}−1)=1 gives a square precisely on multiples of p d_p among odd m; a native Wieferich p with greater depth gives a square precisely on multiples of d_p. For plus, midpoint factor 2^{D_p/2}+1 is exactly the p-divisible factor of 2^{D_p}−1 (p odd), and odd multiplier LTE applies. For minus use LTE directly. No native W rank d_p=1 is possible, because it would put p² in the seed. If the seed is not known squarefree we may only assert avoidance of nonseed W labels.

Ordinary moduli have summable reciprocals even across all binary colors: for any full order D≥2 all its primes satisfy p≡1 mod D, p|2^D−1. Their reciprocal sum for p≤D² is ≪log(2D)/D by summing over p=kD+1; above D² there are at most D primes, contributing O(1/D). Writing D=2^u d, d odd, thus
    Σ_{p odd} 1/(p d_p)
      ≪ Σ_{u≥0,d≥1 odd,2^u d≥2} log(2^{u+1}d)/(2^u d²)<∞.
Consequently ordinary multiple tails past height p>Y vanish uniformly in density. Theorems 1 and 2 show the same uniform vanishing for all native LOW-coindex W multiple tails. 

For clarity, the resulting positive-density argument is as follows. On odd m all relevant forbidden moduli are odd and ≥3. Finite prefix avoidance has positive CRT density (e.g. m≡1 modulo twice the lcm). Avoidance is decreasing in independent truncated valuations at odd primes in a uniform residue class modulo their lcm, and Harris's inequality gives nonnegative correlation between any two such avoidance events. Choose prefix sufficiently large that the union of all omitted ordinary and low W forbidden multiples has relative upper density <1/2; every finite truncation of that tail has avoidance density ≥1/2. The combined finite avoidance events retain at least half the prefix's positive density. Uniform tail convergence shows the full infinite avoidance set has natural density equal to the limit of finite truncations, and that limit is positive.

Now suppose for SOME fixed R≥2 the reciprocals of DISTINCT HIGH-coindex native W odd rank labels having all prime factors >R are summable. Add all odd prime moduli ≤R to the finite prefix, so other high labels cannot activate. The remaining high-label tails past rank cutoff d>H vanish uniformly by the convergent reciprocal sum, and any finitely many smaller ranks can be included in the finite prefix. Apply the identical Harris/tail argument including them. This proves the full fixed-color value is squarefree on a positive-natural-density set of R-rough odd m. A failure of squarefree infinitude in a squarefree-seed color therefore forces divergence of the distinct high-coindex rank reciprocal series even after discarding all ranks sharing any prime ≤R, for every fixed R. The high-sector cutoff is now as strong as Theorem 2, not merely the earlier δ exponent.

A finite menu of signed binary colors with squarefree seeds admits the same joint proof by the finite union bound and common CRT/Harris. Without such seed assumptions only nonseed native sources can be avoided jointly. The partial theorem does not establish any arbitrary higher native-index rarity or close any fixed-shift squarefree-infinitude problem.


---

# Sparse prime-product measure: almost logarithmic native coindex exclusion and weighted high-rank criterion

2 January 2027. AI-assisted partial theorem for homogeneous signed powers. This complements the natural-density theorem at exponent 1−log2 by trading ambient density for an unbounded sequence of genuine finite integer multipliers. The sparse product measure below is only a device to construct such integers; it does not identify a general squarefree solution of Erdős #1102.

**Theorem 1 (general log-band criterion).** Let K_j≥1 for large integers j, with ∑_j K_j/2^j<∞. For every subset S of odd primes with ∑_{ℓ∈S}1/ℓ=∞, there exists a deterministic profile 0<θ_ℓ≤1 on S, with θ_ℓ→0 along S, such that
    ∑_{ℓ∈S} θ_ℓ/ℓ=∞,
and the completely multiplicative weight a(d), defined by a(ℓ)=θ_ℓ on S and a(ℓ)=0 at all other odd primes, satisfies
    ∑_{p odd with 2^j≤log p<2^{j+1}, (p−1)/d_p≤K_j} a(d_p)/d_p <∞,    (1)
where the sum is over all sufficiently large j and all primes p in those bands, and d_p is the odd part of ord_p2. The sum counts primes, not merely distinct rank labels; hence the corresponding distinct-label sum also converges. We put a(2)=1 for nonnegative upper-bound estimates; only odd labels are used in the application.

In particular for any fixed ε>0, the low-coindex cutoff
    K(p)=log p/[log log p · (log log log p)^{1+ε}]                  (2)
fits (1), since K_j can be chosen ≪2^j/[j (log j)^{1+ε}]. Fixed multiplicative factors in K_j (including fixed binary color factors) preserve the theorem. More generally every sequence of band cutoffs satisfying the displayed summability condition is allowed. The bound does not use the actual order identity beyond the relation p−1=A d_p.

**Theorem 2 (actual infinite multipliers).** For any fixed plus/minus binary color s with squarefree pure-dyadic seed and any S as above, there is an unbounded sequence of odd S-smooth multipliers m (all prime divisors in S) avoiding all ordinary prime-square owners and all LOW-coindex native Wieferich square owners under the cutoff in Theorem 1. For full squarefreeness it suffices that, for some fixed R≥2, the reciprocals weighted by a(d) of the DISTINCT HIGH-coindex native W odd rank labels supported on S and having every prime factor >R are summable. The profile a depends on S and the chosen cutoff, not on actual W status. Under that additional weighted criterion the sequence can be taken R-rough. No claim of positive natural density is made. For finite signed menus the same proof applies jointly when their seeds are all squarefree.

## 1. Uniform weighted linear-prime upper sieve

Write μ(y)=∑_{3≤ℓ≤y, ℓ∈S} θ_ℓ/ℓ. Let θ_ℓ=0 at other odd primes. Uniformly for large y, all T≥y and integers A≥1, we prove
    Σ_{y<d≤T, Ad+1 prime} a(d)
       ≪ (A/φ(A))² T exp(μ(y))/(log y)².                      (3)
Use selected sieve primes 3<ℓ≤z=y^η, with fixed sufficiently small η>0. As in the weighted anatomical sieve, always exclude the nonzero residue d≡−1/A mod ℓ for ℓ∤A, and independently also exclude residue d≡0 mod ℓ with probability 1−θ_ℓ. At ℓ|A use only the random zero-residue exclusion. For any d counted on the left, Ad+1>y>z ensures all fixed exclusions. Its expected survival probability is ∏_{ℓ|d,3<ℓ≤z} θ_ℓ≥a(d), since 0≤θ_ℓ≤1 and a uses all multiplicities and primes. This also holds when some θ_ℓ=0.

Each outcome has ≤2 forbidden residues per prime, all less than ℓ. The standard bounded-dimension upper sieve at level U=T^{1/4} gives an upper bound ≪T∏(1−ρ(ℓ)/ℓ)+O(U(1+log U)²), uniformly over the outcome and profile, by Mertens product condition and CRT remainder per squarefree modulus d bounded by 2^{ω(d)}. Choose fixed η small so log U/log z≥1/(4η) is a sufficiently large constant for the fundamental lemma. For an upper-weight reference see Tao–Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, JLMS 106 (2022), Lemma 3.2, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12663 . The remainder is o(T/(log y)^2) uniformly T≥y.

Taking expectations factors the independent local contributions. At ℓ∤A their expectation is 1−(2−θ_ℓ)/ℓ; at ℓ|A it is 1−(1−θ_ℓ)/ℓ. The product of the first type over all selected primes is
    ≪ exp(−2∑_{3<ℓ≤z}1/ℓ+∑_{3<ℓ≤z} θ_ℓ/ℓ)
    ≪ exp(μ(y))/(log y)^2,
using log(1−x)≤−x and Mertens. The correction factor for ℓ|A is at most (1−1/ℓ)^−2 for ℓ≥5, so ≤(A/φ(A))² in total. This proves (3).

Partial summation over y<d≤y⁴ yields
    Σ_{y<d≤y⁴, Ad+1 prime} a(d)/d
       ≪ (A/φ(A))² exp(μ(y))/log y.                          (4)
For each band 2^j≤log p<2^{j+1}, set y_j=exp(2^{j−1}). From K_j/2^j→0 follows K_j≪log p uniformly within its band. Thus d_p=(p−1)/A_p lies in (y_j,y_j⁴] when A_p≤K_j, for all sufficiently large j. Sum (4) over A≤K_j and use the elementary mean bound Σ_{A≤K}(A/φ(A))²≪K, proved by expanding the square ratio into a nonnegative squarefree-divisor convolution with local coefficient O(1/ℓ), then summing multiples and using convergence of the resulting Euler product. Consequently the band contribution to (1) is
    ≪ (K_j/2^j) exp(μ(y_j)).                                (5)
All constants absolute, independent of the profile θ and S.

## 2. Construct an arbitrarily slow divergent prime mass

For any nonnegative summable sequence b_j=K_j/2^j, there exists a nondecreasing sequence h_j→∞, h_j≥1, such that ∑ b_j exp(h_j)<∞. For example choose an increasing index J_k so sum_{j≥J_k} b_j≤exp(−3k), and let h_j=k for J_k≤j<J_{k+1} (a finite prefix arbitrary). Then each block contributes at most exp(−2k).

Construct θ on S with μ(y_j)≤h_j+O(1) but μ(y)→∞. First set a positive baseline θ_ℓ=2^{−ℓ} on S, giving total mass bounded by one. At stage k≥1 choose a starting prime threshold beyond all preceding blocks and beyond y_{J} for some J with h_j≥2k for all j≥J. From that threshold forward, choose a finite consecutive block of primes of S with sum of reciprocals in [k+1,k+2], possible by divergence and each term ≤1. On this block add 1/(k+1) to θ_ℓ. Each block adds mass between 1 and <2. The baseline and added coefficients keep all θ_ℓ≤1, and θ_ℓ→0. At any band endpoint y_j that intersects block k (or follows it before next block), h_j≥2k and cumulative block mass ≤2k, so μ(y_j)≤h_j+1. Before the first block only bounded baseline matters. As stages exhaust, μ diverges. Substituting in (5) proves (1) by absolute summation. Finitely many omitted initial primes cause no issue.

This choice is constructive given cutoffs and a suitable divergent-harmonic prime subset; no information about W primes is used.

## 3. Turn weighted reciprocal convergence into actual finite integers

Give independent nonnegative integer variables V_ℓ for ℓ∈S the geometric law
    P(V_ℓ≥k)=(θ_ℓ/ℓ)^k for k≥0,
and set all other odd valuations to zero. The formal valuation vector has for every odd d the divisibility probability exactly a(d)/d. Since ∑ θ_ℓ/ℓ diverges, independence and the second Borel–Cantelli lemma imply infinitely many V_ℓ>0 almost surely. Every finite-coordinate product m_B=∏_{ℓ∈S,ℓ≤B}ℓ^{V_ℓ} is a genuine positive odd integer; along B→∞ these products tend to infinity almost surely. If the formal vector avoids a divisibility event d|M, then every finite-coordinate product avoids d|m_B, because its valuations are coordinatewise at most the formal ones. Thus a positive-probability set of infinite formal vectors avoiding an infinite forbidden-modulus family produces unbounded true integer multipliers with that avoidance.

For all odd moduli d≥3, their divisibility probabilities are <1. For any countable forbidden family with convergent sum of weighted reciprocals ∑a(d)/d, the probability of avoiding the FULL family is positive. Indeed decreasing avoidance events are positively associated by Harris's inequality on independent geometric coordinates; any finite intersection has probability ≥product of individual probabilities. The infinite product ∏_d(1−a(d)/d) is positive because the series converges and each factor positive, and continuity from above gives the same bound on the full avoidance event. One can prove Harris by induction on the finitely many independent coordinates involved, using the nonnegative covariance of same-direction monotone functions of one random variable and conditional expectation; infinite family follows by finite truncation. Because the unbounded-truncation property has probability one, a formal vector can be chosen also meeting it.

Ordinary square-owner moduli p d_p have convergent unweighted reciprocals: for each full order D, its primes p≡1 mod D divide 2^D−1; those ≤D² have reciprocal sum O(log(2D)/D), and the rest have reciprocal sum O(1/D) by at most D distinct divisors. Writing D=2^u d, d odd, gives Σ_p 1/(p d_p)≪Σ_{u,d}log(2^{u+1}d)/(2^u d²)<∞, omitting D=1. Hence their weighted sum also converges. Native W square-owner labels are d_p for actual matching color (LTE). Squarefree seed ensures native W d_p≠1. Low-coindex weighted sum converges by Theorem 1, including fixed binary factor 2^u between (p−1)/D_p and (p−1)/d_p. Thus the preceding avoidance argument yields unbounded odd S-smooth m avoiding all ordinary and LOW W sources. This proves the unconditional part of Theorem 2.

If for some R the distinct high labels supported on S and R-rough have summable weighted reciprocals, add the finitely many odd prime labels ℓ∈S, ℓ≤R to the forbidden family. This excludes all non-R-rough labels automatically; labels not supported on S never activate. The remaining high labels have the assumed weighted convergence. The same positive-probability and finite-coordinate argument gives unbounded squarefree actual rows in that fixed color, all m R-rough and S-smooth. For a finite menu of colors the argument applies to the union of their finitely many families and the union-weighted high criterion.

Consequently, if a squarefree-seed color has only finitely many truly squarefree rows, then for EVERY S with divergent prime reciprocal sum, for EVERY chosen summable-band low coindex cutoff and its constructed sparse profile θ, and EVERY fixed R, the weighted reciprocal series of the distinct HIGH coindex native W labels supported on S and R-rough must diverge. This is a necessary arithmetic covering condition, not a proof of actual convergence. All statements are about unbounded finite integers, not an invented sequence of shifted values. No unconditional fixed-shift squarefree-infinitude claim.


**Prime-rank corollary.** The distinct prime ranks with at least one low-coindex witness under the summable-band cutoff have summable reciprocals. Otherwise apply Theorem 1 of this addendum with S precisely that divergent-harmonic set of prime ranks: the weighted sum in (1) would contain at least one term θ_r/r for every r in S and hence diverge, contradicting (1). In particular every divergent-harmonic set of prime indices has infinitely many indices avoiding the low-coindex witnesses. This does not address high-coindex native prime ranks.


---

# Fixed-support prime links and minimal forbidden rank criterion for multiplicative cubes

2 January 2027. AI-assisted extension of the sparse-product near-logarithmic coindex theorem. This is a constructive greedy version, giving unweighted harmonic summability of every fixed-anchor low-index prime link and reducing a conditional full multiplicative IP cube to local tests on minimal high-index rank supports. No unrestricted high-index bound is established.

Fix any summable log-band coindex thresholds K_j≥1, j sufficiently large, with ∑ K_j/2^j<∞. Call p a LOW source if its total multiplier A_p=(p−1)/d_p≤K_j in the band 2^j≤log p<2^{j+1}, with d_p the odd part of ord_p2. For any fixed signed binary color one can instead use its actual coindex (p−1)/ord_p2, since the binary factor is bounded; multiplying all K_j by a fixed constant preserves summability. Examples include actual coindex ≤log p/[loglog p(logloglog p)^{1+ε}] for fixed ε>0, or any smaller cutoff. Finite early prime heights can be assigned to either sector.

## 1. Every fixed-anchor link of LOW rank labels has summable prime reciprocals

**Theorem.** For every fixed positive odd integer a, not necessarily squarefree, the set
    L_a = {r odd prime : ∃ odd prime p LOW with d_p=a r}
satisfies ∑_{r∈L_a}1/r<∞. No restriction that p is Wieferich or matches a particular color is used. Counting r with multiplicity over all p witnesses also gives a convergent series.

Indeed put y=exp(2^{j−1}) and fix a coindex multiplier A≤K_j. In the band y²≤p<y⁴, p−1=A a r. Since a is fixed and K_j≪log y, necessarily y<r≤y⁴ for all sufficiently large j depending on a. The two linear forms r and A a r+1 must both be prime. At each selected sieve prime 3<ℓ≤z=y^η (fixed sufficiently small η), the condition r prime excludes residue 0; if ℓ∤Aa the condition Aa r+1 prime excludes the distinct nonzero residue −1/(Aa). The actual prime values exceed y, so both exclusions are valid. If ℓ|Aa only residue 0 is excluded.

For T≥y, bounded-dimension two upper sieve at level U=T^{1/4} with standard fundamental-lemma weights gives
    #{y<r≤T: r, Aa r+1 prime}
       ≪ (Aa/φ(Aa))² T/(log y)². 
For completeness the local product is ≪(log y)^−2 times ∏_{ℓ|Aa,ℓ≥5}(1−1/ℓ)/(1−2/ℓ), bounded by (Aa/φ(Aa))² (each ℓ≥5). The uniform remainder O(U(1+log U)²) from CRT root counts ≤2^{ω(d)} is negligible. See Tao–Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, JLMS 106 (2022), Lemma 3.2, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12663, for standard bounded-dimension fundamental-lemma upper weights. The dimension condition is uniformly bounded by two by Mertens; log U/log z≥1/(4η) fixed large.

Partial summation over r≤y⁴ gives weighted reciprocal sum ≪(Aa/φ(Aa))²/log y. Since (Aa/φ(Aa))²≤(a/φ(a))²(A/φ(A))² and Σ_{A≤K}(A/φ(A))²≪K by the positive divisor convolution proof, the sum over all A in a band is ≪(a/φ(a))² K_j/2^j. Summation proves the theorem, including counting repeated witnesses. Finitely many early p contribute finitely many links. For a=1 this directly proves summability of all distinct prime LOW rank labels, not merely vanishing density; for arbitrary fixed a it likewise treats each fixed-anchor composite rank.

## 2. Minimal forbidden supports for squarefree multiplier cubes

In a fixed homogeneous signed color s, assume the pure-dyadic seed 2^{2^s}±1 is squarefree. Odd multiplier m has square-owner divisibility labels p d_p for ordinary matching primes and d_p for native W matching primes, by LTE. No native W label d_p=1 is possible, by squarefree seed. Ordinary labels have globally summable reciprocal series (group by full order D: ∑_{ord_p2=D}1/p≪log(2D)/D, then D=2^u d gives convergent ∑log(2^{u+1}d)/(2^u d²)). Hence their fixed-anchor prime links {r: ar ordinary label} have convergent reciprocal sum for every fixed a.

Let S be any subset of odd primes with divergent reciprocal sum. Restrict multiplier m to S-smooth squarefree products; any forbidden label that is nonsquarefree or contains a prime outside S can never divide such an m, and is discarded. Within the remaining family F of squarefree divisibility labels ≥3, let F_min be those inclusion-minimal under divisibility (no proper divisor in F). This deletion preserves the avoidance condition, because every forbidden label has a minimal forbidden divisor, by finite descent among its divisors. Call a minimal label HIGH-only if it is not an ordinary or LOW label and it has a native W source above the cutoff. Every member of F_min is either ordinary, LOW, or HIGH-only. If a label has both a LOW and a HIGH source, the LOW link theorem suffices for it.

**Conditional local criterion.** Suppose that for every squarefree anchor a supported on S (including a=1) that is itself admissible, meaning no member of F_min divides a, the link set
    H_a={r∈S prime : r∤a, ar∈F_min and ar is HIGH-only}
has convergent reciprocal sum. Then there exist infinitely many distinct primes r_1,r_2,…∈S such that every finite squarefree product of these primes gives a squarefree true shifted value in this color. It actually suffices to replace convergence by upper relative harmonic density zero in S, i.e.
    limsup_{X→∞} [Σ_{r∈H_a,r≤X}1/r]/[Σ_{r∈S,r≤X}1/r]=0.
This is a local sufficient criterion on the minimal high-rank family, not a global weighted reciprocals requirement. Global unweighted high-label reciprocal convergence would imply the local criterion, but we make no comparison with other weighted high-label conditions.

Proof: start with empty product M=1 (admissible by seed). Given a finite chosen prime set and admissible product M, consider any added new r∈S. A newly activated minimal forbidden divisor of Mr must contain r, since every divisor of M is already safe. Because all labels considered are squarefree, that divisor has form ar with a|M. Every a|M is admissible by downward closure. For each such finite anchor, its ordinary link is summable, its LOW link is summable by §1, and its HIGH-only link has relative harmonic density zero by hypothesis (convergent sum is a special case). The union over all finitely many a|M is of relative upper harmonic density zero in S. Remove also the finitely many already chosen primes and primes smaller than any desired bound. Since S has divergent harmonic mass, some r remains and can be chosen as large as desired. Then Mr is admissible. Induct to get an infinite increasing prime sequence; downward closure guarantees every finite product is admissible. All such products are actual finite multipliers. This proves the claim, with no probabilistic or global weighted summability assumption on the high links.

Ignoring HIGH-only labels altogether yields the unconditional same infinite multiplicative IP cube avoiding all ordinary and LOW sources. In particular arbitrary prescribed divergent-harmonic prime subsets S are allowed. Finite signed menus with squarefree seeds may combine the label families before taking minimal supports, and the same proof works.

## 3. Necessary local obstruction and exact scope

If the fixed color's true squarefree rows are only finite, then the local criterion must fail for every S with divergent reciprocal sum: there exists a squarefree admissible anchor a supported on S for which H_a has positive upper relative harmonic density in S. Equivalently some fixed-anchor family of minimal HIGH-only native square-owner rank labels ar carries a positive proportion in the upper harmonic sense of prime reciprocal mass in S. It cannot be supplied by ordinary labels or any low-coindex witnesses under the summable-band cutoff. This follows by contraposition of §2; it is a necessary condition for finite squarefree behavior, not a rarity estimate for actual HIGH labels.

For such an eventual-failure color, one may alternatively note a=1 already has a nearly-full high-link set: every sufficiently large prime r yields a nonsquarefree actual row, its only possible native W rank is r (seed W rank1 absent), and ordinary plus LOW links have convergent reciprocal total. Thus H_1 contains all sufficiently large primes except a summable subset. The local criterion is primarily useful for its stronger constructive cube conclusion, not a solution to this prime-rank obstruction. No assertion that any chosen color's actual high links are summable or density-zero has been proved; the unknown isolated high-index W prime ranks remain the obstacle.


---

# Near-linear logarithmic coindex necessary quantile at genuine prime-rank native failure

2 January 2027. AI-assisted quantitative consequence of the two-linear-form link sieve. This does not prove arbitrary high-coindex rarity: it says how large the coindices of genuine W witnesses must be if the fixed-color squarefree problem fails. It avoids extra loglog losses of summing pointwise singular factors.

For every X large, every fixed or varying positive odd integer a, and real K≥1, the number of primes r∈[X,2X] for which there is a prime p with d_p=a r and total multiplier A_p=(p−1)/d_p≤K is
    ≪ (a/φ(a))² K X/(log X)²,                           (1)
with absolute constant, uniform a,K. The same estimate with a color-specific constant holds for any fixed color s replacing total multiplier with its actual native coindex k_p=(p−1)/ord_p2 on its matching primes.

Indeed any witness gives p=A a r+1, with integer A≤K. Sieve r and Aa r+1 simultaneously at primes 3<ℓ≤X^η for fixed small η>0. Both values exceed X^η. If ℓ∤Aa, two distinct residues excluded; otherwise one. Standard dimension-two fundamental lemma with level X^{1/4}, uniform CRT error and Mertens bounds (as in the preceding fixed-link theorem) gives for fixed A:
    ≪ (Aa/φ(Aa))² X/(log X)².
Uniform even if A or a enormous: selected residue count is ≤2 and ℓ|Aa corrections bounded by full ratio squared, independent of size, and the remainder X^{1/4}(1+log X)² is absorbed in X/(log X)^2 uniformly. Then sum A≤K and use (Aa/φAa)²≤(A/φA)²(a/φa)² and Σ_{A≤K}(A/φA)²≪K. The last mean bound follows by squarefree divisor convolution local coefficient (1−1/ℓ)^{-2}−1=O(1/ℓ) and absolutely convergent reciprocal Euler majorant. No distribution of actual order among candidate primes is used.

## Fixed-color native witness quantile

Fix plus or minus s with squarefree pure seed. For prime multiplier r sufficiently large, any square divisor must come from a native Wieferich p with d_p=r: a W d_p=1 would contradict squarefree seed; an ordinary label p d_p dividing r forces p=r,d_p=1, which can happen only for the finitely many seed primes. Define k_min(r) as the minimum actual coindex among such native witnesses, with k_min(r)=∞ if none exists. Let P(X) be the number of primes in [X,2X]; by PNT P(X)∼X/log X. On all such primes r,
    # {r∈[X,2X] prime : k_min(r)≤u log X}
        ≤ C_s u P(X)                                      (2)
for all u≥1/log X (and zero for smaller u), with constant depending only on s.

In particular on a relative-density-one set in every dyadic prime-rank interval, any actual native W witnesses must have k_p>K(X) for any K(X)=o(log X). For example K(X)=log X/f(X) for any f→∞, no required loglog power loss. At least half the prime ranks have either no native W witness or minimum coindex ≥c_s log X for a fixed c_s>0. If this color is truly squarefree only finitely often, every sufficiently large r has a witness, so those ranks actually have HIGH native W owners and their primes satisfy p≫_s r log r. Moreover the following quantitative aggregate lower bound holds for every large X in that failure case:
    Σ_{r∈[X,2X] prime} log k_min(r)
       ≥ P(X) log log X − O_s(P(X)).                       (3)
To prove it, put Z(r)=max(0,log((log X)/k_min(r))). For z≥0, (2) implies the normalized count fraction with Z(r)>z is ≤min(1,C_s e^{-z}); beyond z>loglog X it is zero (k_min≥1). Integrating the tail yields mean Z≤O_s(1). Since log k_min(r)≥loglog X−Z(r), (3) follows. Thus failure forces geometric mean coindex ≫_s log X, not just occasional moderate high witnesses.

For each r choose one minimal-coindex native W owner p_r. Different prime ranks give distinct p_r. In the same failure case p_r−1≥k_min(r)r (with a fixed binary factor at plus), hence
    Σ_{r∈[X,2X] prime} log p_r
       ≥ Σ_{r∈[X,2X] prime} log r + P(X)loglog X − O_s(P(X)).
Each p_r² divides its actual row, so this is also a lower bound on the sum of logarithmic radical defects in those rows (at least log p_r per row). It is a necessary supply constraint, not an upper radical bound or contradiction.

## Quantitative finite-anchor extension

For any squarefree odd anchor M avoiding selected forbidden labels, possible new native labels dividing Mr after adjoining prime r must be b r for some b|M (excluding r|M). By (1), the number of r∈[X,2X] with any such label of total multiplier ≤K is
    ≪ [K X/(log X)²] ∑_{b|M}(b/φ(b))².
This extends the fixed-link sieve uniformly to growing banks of anchors. If the bracketed singular sum times K is o(log X), a relative-density-one set of prime extensions avoids all those new LOW native labels. This is a count on truly eligible order labels, but it may leave HIGH sources unconstrained. Neither the quantile bound nor the anchor extension closes the native high-index obstruction.
