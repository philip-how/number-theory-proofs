# Opposite-shift gap-four exceptional marker: near-top prime bound

1 January 2027. Addendum to the [arbitrary-shift short-gap transfer](factorial-short-gap-powerfree-transfer.md). The sole remaining paired h=4,k=2,d=−c exception forces exterior p|g(n), g(n)=n²+5n+5. We give a new upper height density-one restriction on even this exception by an elementary uniform Selberg sieve. This treats pairs, not generic singletons.

## Theorem

Fix H=H(X)≥1 with log(2H)=o(log X). Among X<n≤2X, the number admitting a prime p with p|n²+5n+5 and p≥g(n)/H is
O(X log(2H)/log X)=o(X).
Among prime n it is O(X log(2H)/(log X)²)=o(X/log X). The same prime-center estimate holds if n−i is prime for any fixed integer i (e.g. within a fixed factorial window). Therefore the exact opposite-shift gap-four square pair is absent on density-one integer and relative-density-one prime centers at prime heights p≥g(n)/H=n^{2−o(1)}. No actual factorial congruence beyond the necessary marker p|g(n) is needed.

## 1. Reduction and uniform sieve local data

Put t=g(n)/p∈Z, 1≤t≤H, and fix a root a mod t of g. For n=a+t m in the interval, p=F_{a,t}(m)=t m²+(2a+5)m+g(a)/t is a positive integer, irreducible quadratic of discriminant exactly 5. It is primitive (any common prime in all coefficients would square-divide discriminant 5). There are O(X/t) consecutive possible m, and since H=X^{o(1)}, uniformly X/t=X^{1−o(1)}→∞. Also p≥X²/H and n−i≫X, so prime values exceed every sieve prime used below.

Let ν_t(q) be the number of bad residues m mod a prime q, i.e. F_{a,t}(m)=0 modq for the integer-row count, or union with a+tm−i=0 modq for the prime-center count. Handle any q whose bad residues cover all q by discarding that progression (prime values exceed q). For q∤5t the map n=a+tm is invertible modq, so ν_t(q)=1+χ_5(q) for single p when q odd, where χ_5 is quadratic character of conductor5. For the joint sieve, also one linear root n=i; it is disjoint from quadratic roots unless q divides g(i), a fixed finite set. Hence generic ν_t(q)=2+χ_5(q) for q∤5t g(i), odd. At q=2 the quadratic g(n)=n²+n+1 is always odd and t is odd; the joint sieve at most one root. At q=5 with q∤t, handle as fixed exceptional prime.

If q|t and q≠5, q must split in Q√5 (since a is a root modq and q≠5; q=2 impossible), and 2a+5 is a unit modq. Thus F_{a,t} is a nonconstant linear polynomial modq with exactly one root. For prime centers, a−i is nonzero modq unless q|g(i); if zero, discard that progression as n−i cannot be prime large. Thus ν_t(q)=1 at q|t,q∤5g(i) for both sieves. At q=5|t, t has valuation1 since g(5k)=5 mod25 and all roots mod5 are 0. F_{a,t} is constant unit mod5 (a≡0 mod5, g(a)/t unit); joint prime center either impossible (i≡0 mod5) or nonzero mod5. All such fixed primes can be absorbed into a uniform constant depending on i only.

For κ=1 or2 according as single or joint sieve, Mertens' theorem together with the fixed nonprincipal χ_5 gives
V_t(z):=∏_{q≤z}(1−ν_t(q)/q) ≪_i (log(2z))^(−κ) ∏_{q|t, q split}(1+C/q),
with absolute fixed C (e.g. 8), because generic split q≥7 have root count κ+1, actual q|t root count1, and density ratio (1−1/q)/(1−(κ+1)/q)≤1+C/q. Generic inert q have κ−1 roots. All perturbations at fixed q are bounded unless progression discarded. Here the ordinary Mertens relation for primes in each fixed quadratic character class (or convergence of Σ_q χ_5(q)/q) gives generic log exponent κ. Uniform ν_t(q)≤3 and ν_t(q)<q whenever progression retained.

## 2. Elementary uniform Selberg bound (included to avoid any dependence on polynomial coefficient height)

Let N≍X/t, M denote the consecutive m interval of cardinality N, and z=N^(1/100). Drop primes ν_t(q)=0 from the sieve and consider squarefree d≤z using only retained primes ≤z. Let g_d=∏_{q|d}ν_t(q)/q, h_d=∏_{q|d}ν_t(q)/(q−ν_t(q)); both multiplicative on this set with value1 at d=1. Denote G(z)=Σ_{d≤z}h_d over these squarefree d. All actual prime p (and n−i if requested) avoid the bad roots modulo q≤z. For any real weights λ_d supported on the indicated d and λ_1=1, their indicator is at most
(Σ_{d: m is bad modulo every q|d} λ_d)^2.
Counting residues and expanding gives
#survivors ≤ N Σ_{d,e≤z}λ_dλ_e g_[d,e] + O(Σ_{d,e≤z}|λ_dλ_e|ν_t([d,e])),
where ν_t(d)=∏_{q|d}ν_t(q) by CRT, and each such residue count differs from N g_d by O(ν_t(d)).

For clarity, the minimizing Selberg weights follow directly from
g_[d,e]=g_d g_e Σ_{r|d,e} h_r^(−1).
Set y_r=h_r^(−1)Σ_{d:r|d} λ_d g_d; the quadratic main sum becomes Σ_r h_r y_r². Möbius inversion gives the constraint Σ_r μ(r)h_r y_r=λ_1=1. Take y_r=μ(r)/G(z). Inverting now gives
λ_d= μ(d) (h_d/g_d) G_d(z/d)/G(z),
where G_d excludes prime factors of d in the sum. Thus main term N/G(z), and |λ_d|≤∏_{q|d}(1−ν_t(q)/q)^−1≤4^ω(d) (ν_t≤3, proper residue restriction; q≥5 gives factor≤5/2, q=2,3 handled). With ν_t([d,e])≤3^{ω(d)+ω(e)}, the error is at most (Σ_{d≤z}12^{ω(d)})²≪ z^{2(1+log_2 12)}, since 12^ω(d)≤d^log_2 12. With z=N^0.01 this is O(N^0.1), negligible relative N/(log N)^κ.

Lower bound G(z) by a short Euler product. Let w=z^ε for a sufficiently small absolute ε>0, and put probability measure proportional to h_d on all squarefree d built from retained primes q≤w. Its total mass is ∏(1+h_q)=V_t(w)^−1. Expected log d is Σ_{q≤w} h_q/(1+h_q) logq=Σ ν_t(q)logq/q≪log w by Chebyshev/Mertens. Choose ε so this is ≤(1/2)log z; Markov gives at least half the mass on d≤z. Thus G(z)≥(1/2)V_t(w)^−1. With log w≍log N, the sieve bound yields
#prime outputs in this progression ≪_i (X/t)/(log X)^κ ∏_{q|t, split}(1+C/q) + O((X/t)^0.1),
uniform in t≤H=X^o(1), a, and i fixed.

## 3. Sum roots and denominators

For g(n)=n²+5n+5, root count ρ(t) multiplicative, with ρ(q^a)=2 for split q≠5 and a≥1 (simple Hensel), zero inert and at2, and ρ(5)=1, ρ(5^a)=0 for a≥2 as above. Thus
Σ_{t≤H} ρ(t)/t ∏_{q|t, split}(1+C/q)
≤ fixed constant × ∏_{q≤H, split}[1+2(1+C/q)/(q−1)]
≪ log(2H).
Indeed the log of the Euler product is Σ_{split q≤H}(2/q+O(q^-2))=loglog(2H)+O(1).

Summing the main sieve bounds over t and residue classes gives O_i(X log(2H)/(log X)^κ). The summed errors are bounded by H×H^{O(1)}X^0.1=X^(0.1+o(1)) (even trivial root-count bound ρ(t)≤t suffices), hence absorbed. This proves the theorem. For actual opposite-shift pair, p>n+4 and p²|P4(n)+1=(g(n))² implies p|g(n), so the condition t≤H applies at the stated near-top heights. No restriction on singleton owner or paired p at lower polynomial-marker heights.


## 4. Fixed power quotient windows

The same estimate extends uniformly to 1≤H≤X^(1−ε) for every fixed ε>0, with implied constant depending on ε and the fixed center shift i. Indeed N≍X/t≥X^ε so log N≥ε log X, and p≥X²/H≥X^(1+ε) exceeds all sieve primes. The summed error, using ρ(t)≤τ(t), is
≪ X^0.1 Σ_{t≤H} τ(t)t^(−0.1) ≪ X^0.1 H^0.9 log(2H)
≪ X^(1−0.9ε) log(2X)=o(X/log²X).
The main denominator sum remains O(log(2H)). Thus for H=X^δ, 0<δ≤1/2, the constants can be uniform in δ (take ε=1/2); the limsup relative proportion of opposite-gap-four candidate centers with p≥g(n)/X^δ is O(δ), both all integer centers and prime centers. This tends to zero as δ→0 but is not density zero at a fixed δ. No additional actual factorial congruence exploited.


## 5. All-height safe rows: elementary unconditional lower bound and named-preprint positive proportion

These deductions are for the actual opposite-shift paired exception marker g(n)=n²+5n+5 only.

Let A be the count of X<n≤2X with a prime p>n+4 dividing g(n), and L the sum of log p over these n. There is at most one such prime per n because (n+4)²>g(n) for large n. The total log mass satisfies L≤X log X+O(X): total Σ_{X<n≤2X}log g(n)=2Xlog X+O(X); subtract the contributions q≤X, counted only once each. The root count is Xρ(q)/q+O(ρ(q)), ρ(q)=1+χ_5(q) except finitely many q, so by PNT for the fixed quadratic progression Σ_{q≤X}ρ(q)log q/q=log X+O(1), while Σ_{q≤X}ρ(q)log q=O(X). Each q≤X disjoint from the counted exterior p. This gives the bound.

For fixed 0<a<1, n with exterior p≤X log^a X are o(X), because p>X, at most two roots per p in the length-X interval, and π(X log^a X)≪X/log^(1−a) X. Other primes have log p≥log X+a loglog X. Thus L≥A log X+(A−o(X))a loglog X, giving X−A≥(a−o(1))X loglog X/log X. Taking a→1 after the limit, or slowly such as 1−logloglog X/loglog X, proves an entirely elementary
#safe centers ≥(1−o(1)) X loglog X/log X
in every large dyad. Safe means no exterior prime dividing g(n), hence no opposite-shift paired square at any exterior height. Does not prove positive density.

**Relation to the earlier unconditional smooth-value result.** Positive lower natural density of safe rows already follows from Joni Teräväinen, [*On the Liouville function at polynomial arguments*, Proposition 2.10](https://preprint.press.jhu.edu/ajm/sites/default/files/AJM-teravainen-FINAL.pdf), as discussed in the [earlier collision census](factorial-p2-collision-census.md). Applied to this integral quadratic, the proposition yields a positive lower density of n-smooth values, which are necessarily safe. The elementary argument above instead gives an explicit lower bound in every sufficiently large dyadic interval without invoking that result. The following separate deduction gives an explicit uniform dyadic proportion from the stated quantitative root-distribution theorem; it is not the first positive lower-natural-density result.

**Stronger conditional-on-named-preprint deduction.** Brice Pouly, *A power saving for roots of quadratic congruences to prime moduli*, author-hosted manuscript https://hexagonmath.org/pdf/2612.08697v1, Corollary 1.2 (lines191–203 and displayed formula1.4 on manuscript p3), states for any fixed irreducible quadratic polynomial F of nonsquare discriminant, 1<α<56/55, X≤U<V≤X^α and I⊂[X,2X], for some δ(α)>0,
Σ_{n∈I∩Z} Σ_{U<p≤V,p|F(n)}1 = #(I∩Z) Σ_{U<p≤V}ρ_F(p)/p + O_{F,α}(X^(1−δ)).
The paper acknowledges substantial AI assistance. This is a named external preprint theorem as stated, not independently reproduced here. Its identifier is **hexagon:2612.08697v1**, NOT arXiv:2612.08697 (the official arXiv number belongs to an unrelated differential geometry paper). The theorem statement was directly read in its manuscript.

Apply it with F=g, I=(X,2X], U=2X+4, V=X^α. The B intermediate-prime count is (log α+o(1))X by fixed-character Mertens, and weighted log mass M_B=(α−1+o(1))Xlog X by partial summation, using uniform U,V error (O(X^(1−δ)log X) remains negligible). Every intermediate p lies above n+4, so belongs to A; no n counted twice. The lower band n+4<p≤2X+4 contributes only O(X/log X) n by ≤2 roots per p. All remaining p>X^α have log p≥α log X, so their number is at most
(L−M_B)/(α log X) ≤ ((2−α)/α+o(1))X.
Thus A/X ≤ log α+(2−α)/α+o(1)=log α−1+2/α+o(1), and safe proportion at least
2−2/α−log α−o(1)>0.
Letting α approach56/55 from below gives liminf safe dyadic proportion ≥1/28−log(56/55)≈0.017696. This is an all-height safe positive proportion of integer centers for the sole paired opposite-shift exception, with the named manuscript dependency explicitly retained. No prime-center version from this theorem alone (it sums over all integer n). It does not exclude generic isolated p² owners.
