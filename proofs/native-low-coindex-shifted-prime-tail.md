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
