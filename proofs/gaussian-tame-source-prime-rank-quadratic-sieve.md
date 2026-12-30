# Density-one Gaussian tame-source exclusion at all even native ranks with a prescribed prime divisor

30 December 2026. AI-assisted partial proof, extending the elementary pointwise tame-identity height restriction in [natural +1 companion source](plus-one-natural-cofactor-residue-source.md), §§2 and 8. This is a sieve of an exceptional arithmetic *source shape*, not an exclusion of all square owners.

**Theorem.** Fix any positive function K(r)=o(log r) as r→∞ (no monotonicity needed). For a relative-density-one set of odd rational primes r there exists no prime p in the range
    p ≤ r² K(r)²,
    r | p−1,
    p=2t(t+1)+1 for some integer t≥1.                      (1)
More quantitatively, on r∈[X,2X], putting K_X=max(1,sup_(r∈[X,2X]) K(r)), the number of exceptional primes r is O(X K_X/log² X) for all sufficiently large X, with an absolute implied constant.

Consequently on this density-one set of r, simultaneously for **every** even exponent n and actual exact-depth-two owner p>3 of 2^n+1 whose multiplicative rank ord_p(2) is divisible by r, the Gaussian natural aggregate cofactor source cannot be identity in the tame residue quotient when p≤r²K(r)². In particular no dyadic color has to be fixed: all native ranks 2^(j+1)r, j≥1, are covered together in the same height range. Taking K(r)=log r/L(r) with arbitrary L(r)→∞, the cutoff reaches r² log²r/L(r)². The proof does not use any Wieferich count. The source can remain nontrivial, so the theorem does not rule out arbitrary actual p² owners.

## 1. Reduction to two fixed-discriminant quadratic prime profiles

The earlier Gaussian calculation for n even, X=2^(n/2), oriented generator π_p=a+ib of norm p, gives S=[1/V] at exact depth two with V=2ab. If its image in the tame quotient (Z/p)^*/μ4 is identity, then |V|=p−1 and (|a|−|b|)²=1. In particular p=2t(t+1)+1 for t=min(|a|,|b|)≥1. We only invoke this established necessary shape, and do not need its sufficiency.

If r|p−1 then r|t(t+1) since r odd, and one of t,t+1 is divisible by r because they are coprime. Thus t=kr or t=kr−1 with integer k≥1, and
    p=f_{k,±}(r):=2k²r² ± 2kr+1.
For p≤r²K(r)², one has k≤K(r)+1, since either t or t+1 is at most √(p/2)+1. Consequently for r∈[X,2X] it suffices to count prime pairs (r,f_{k,±}(r)) with 1≤k≤K_X+1. Notice that this reduction forgets the actual owner equation and native valuation, becoming a valid upper bound.

## 2. Uniform dimension-two upper sieve

For each fixed k≥1 and sign, the number of integers v∈[X,2X] for which both v and f_{k,±}(v) are prime is
    ≪ X (k/φ(k))² / log² X,                                (2)
with absolute implied constant, uniformly in k (in particular in the needed small menu). Here φ is the Euler totient. This is the ordinary Selberg upper-bound sieve for the two polynomial values, not an assumed prime-pair asymptotic. We give the setup and uniformity details.

At each odd rational prime ℓ not dividing k, the quadratic has discriminant −4k², hence 1+χ_4(ℓ) roots, where χ_4 is the nontrivial quadratic character modulo 4. None of those roots is v=0 because f_{k,±}(0)=1. The forbidden residue set for v f_{k,±}(v) therefore has size
    ρ_k(ℓ)=2+χ_4(ℓ)       (ℓ∤k, ℓ odd).
If ℓ|k then the quadratic is identically 1 modulo ℓ, so ρ_k(ℓ)=1. At ℓ=2 the quadratic is always odd; the single forbidden class is v=0. All odd local densities ρ_k(ℓ)/ℓ are strictly below one (at ℓ=3 the count is 1; when the count is 3 the prime is at least 5).

For clarity apply the usual Selberg quadratic sieve to odd primes ℓ≤Z, with Z=X^η for a sufficiently small fixed η>0, and divisor support d≤D=X^(1/16). If d is squarefree supported on these primes, CRT gives
    # {v∈[X,2X]: d|v f_{k,±}(v)}
       = X ρ_k(d)/d + O(ρ_k(d)),
where ρ_k(d)=∏_(ℓ|d)ρ_k(ℓ), with the constant absolute. Put g(ℓ)=ρ_k(ℓ)/ℓ. The standard Selberg upper-sieve denominator is
    G(D)=Σ_(d≤D, d squarefree, ℓ|d⇒ℓ≤Z odd) ∏_(ℓ|d) g(ℓ)/(1−g(ℓ)).
Its full untruncated product is ∏_(3≤ℓ≤Z)(1−g(ℓ))^(−1). In the corresponding normalized positive divisor weights the expected log d equals Σ_(3≤ℓ≤Z) g(ℓ)logℓ≤3Σ_(ℓ≤Z)logℓ/ℓ=O(log Z) uniformly in k. Taking η small enough, Markov's inequality retains at least half the product weight below D; hence G(D) is bounded below by a constant times the full product.

The product with generic density (2+χ_4(ℓ))/ℓ is ≍(log Z)² by the fixed-modulus prime Mertens estimate (the χ_4 weighted sum of reciprocal primes is bounded, and quadratic and higher logarithmic terms converge absolutely). If ℓ|k and χ_4(ℓ)=−1 the generic density was already 1/ℓ. If ℓ|k and χ_4(ℓ)=1 the ratio of the modified inverse product factor to the generic inverse product factor is (ℓ−3)/(ℓ−1). Its inverse equals (ℓ/(ℓ−1))² (1+O(ℓ^(−2))) uniformly for ℓ≥5, with a convergent product of correction factors. It follows that
    G(D) ≫ (log Z)² (φ(k)/k)².
This constant is independent of k.

For the standard minimizing Selberg weights λ_d (λ_1=1, squarefree supported d≤D), the positive truncated-product formula bounds |λ_d|≤∏_(ℓ|d)(1−g(ℓ))^(−1)≤d: all odd local factors satisfy this simple inequality. The dimension-independent expansion of the squared weights gives the main term X/G(D), with the CRT rounding error bounded by
    Σ_(d,e≤D)|λ_d λ_e| ρ_k([d,e]) ≤ Σ_(d,e≤D)(de)² = O(D^6),
since ρ_k(ℓ)≤3≤ℓ for odd ℓ. This is o(X/log² X) with the chosen D. Both prime values v and f_{k,±}(v) exceed Z for all sufficiently large X, uniformly in k≥1, since v≥X and f_{k,±}(v)≥v² when v≥2. They survive the small-prime sieve. Therefore (2) follows. This uses the same classical quadratic Selberg upper-bound weight formula as the [reciprocal-rank graph sieve](fermat-reciprocal-rank-cutoffs.md) and [all-rank reciprocal-index frontier](all-rank-native-reciprocal-index-frontier.md), with the fixed quadratic character determining the average local dimension here.

## 3. Summation and actual source interpretation

The elementary divisor expansion for f(k)=(k/φ(k))² gives Σ_(k≤Y) f(k)≪Y uniformly for Y≥1. Indeed f(k)=∏_(ℓ|k)(1−1/ℓ)^(−2); expanding this as Σ_(d|k) μ²(d)∏_(ℓ|d)((1−1/ℓ)^(−2)−1) shows the mean bound via the absolute convergence of the Euler product with local increments O(1/ℓ²) after dividing by d. Summing (2) over both signs and k≤K_X+1 proves the exceptional count O(X K_X/log² X). Since K_X=o(log X), it is o(X/log X), and the dyadic sum yields relative density zero among prime r≤X. (For a nonmonotone K(r), the assumed o(log r) bound is uniform once r is sufficiently large, so the dyadic conclusion is unchanged.)

Finally, a prime divisor r of ord_p(2) is necessarily a divisor of p−1, since ord_p(2)|p−1. Thus every actual even-row depth-two Gaussian tame-identity owner at a rank divisible by such an r would supply a forbidden pair (1). No restriction on n, its other prime factors, ord_p(2)'s remaining part, or the dyadic color is used in the sieve. This proves the simultaneous actual-source exclusion as stated. It neither excludes nontrivial tame sources nor proves squarefree recurrence.
