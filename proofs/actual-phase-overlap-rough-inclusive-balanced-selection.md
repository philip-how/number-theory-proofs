# Retain every rough cofactor prime in the phase-weighted balanced selection

2 January 2027. Companion to the phase-overlap weighted order occupancy theorem, improving its actual overlap-selection range from δ<4/27 to the full δ<1/4. The rough primes need not be thrown away to obtain concentration: include them all deterministically.

Use the actual fixed independent signed-pair setup and finite rational residue menu of the companion, including V squarefree or with a sole repeated prime, V≤n^{1+δ}, S its simple product. Fix 0<δ<1/4. Work on relative-density-one prime rows n∼X; write L=log X. The prior exact actual overlap theorem and finite-j-bin repeated-power screen give

    log O(S) ≥ ((2−5δ)/3−ε)L,
    log S ≥ (1−δ/5−ε)L.

Strip ELP G as in the companion: R=S/gcd(S,G), removed log mass ≤(δ+ε)L, gcd(R,D(R))=1. Remove actual primes q≤L^{3−ζ} or e_q≤L^{2−ζ} (fixed ζ>0 small) losing o(L) logarithmic mass by the rank-two/BT phase prune. Let U be the retained product. Then for arbitrarily small fixed error ε' (all previous screens taken with strict margins),

    log U ≥ (1−6δ/5−ε')L > L/2,
    log O(U) ≥ (κ1−ε')L,          κ1=(2−8δ)/3 >0,
    log U ≤ (1+δ+o(1))L.                                          (1)

Here overlap loss is at most the log of each removed prime product, as in the companion. Unlike the first proof, keep all the rough primes in U.

Let Q be product of q|U with q>exp(L^ν), W=U/Q. The same stripped rough compatible prefix theorem, taking λ_r<6/11 sufficiently near its endpoint, gives fixed ν<1 close to 1 and

    log Q ≤ (11δ/6+ε')L < L/2.                                    (2)

The final < is strict for δ<1/4 since 11δ/6<11/24. The assertion is intermediate after the ELP strip, without requiring an extra δ in (2), as explained and audited in the companion.

To select d, include every prime of Q and then independently include each prime of W with probability

    θ = (L/2−log Q)/log W.

Equations (1)–(2) make 0<θ<1, both bounded away from the endpoints uniformly in the row (for fixed δ and errors). Writing r=log Q/L, u=log U/L, we have θ=(.5−r)/(u−r). This is decreasing in u and in r in the relevant region u>.5; hence, after arbitrarily small errors,

    θ ≥ θ_0−o_fixed(1),         θ_0=(3−11δ)/(6−5δ)>0.              (3)

More precisely for every fixed small ε'' one can take all scope margins so θ≥θ_0−ε'' for all large X. This uses u≤1+δ+o(1), r≤11δ/6+ε'. The ratio has no zero denominator because log W≥(1−6δ/5−11δ/6−O(ε'))L>0.

Then E log d=L/2 and Var(log d)≤L^ν log W=o(L²), since only smooth primes are random and log q≤L^ν on W. For each order-prime-level ℓ^a with m primes of U whose orders contain it, overlap count is (m−1)_+. Enumerate these eligible primes; each prime has independent selection with probability θ or 1. The probability of selecting its i-th prime, i≥2, AND at least one earlier eligible prime is ≥θ², since one specific earlier prime has selection probability ≥θ, independently (including deterministic choices). Summing gives E log O(d)≥θ² log O(U). Equivalently monotone coupling with uniform Bernoulli θ on all U proves this lower bound directly.

For every fixed

    0<κ<κ1 θ_0² = ((2−8δ)/3) [(3−11δ)/(6−5δ)]²,                 (4)

and every fixed η>0, there is d satisfying

    X^{1/2−η}≤d≤X^{1/2+η}, O(d)≥X^κ, gcd(d,D(d))=1.              (5)

Indeed the mean overlap exceeds (κ+c)L with fixed c>0 by (1),(3),(4) and small errors. Chebyshev bounds failure of the product window by o(1); overlap is uniformly bounded by log U=O(L), so same expectation contradiction as companion establishes (5). All lower prime/order-height prunes remain valid for d, including its deterministically included rough primes.

Now apply the unchanged phase-weighted exact-order catalogue and balanced CRT/hyperbola argument of companion §§1,3–4, with this new overlap κ. Every entropy/diversity conclusion there holds over the enlarged δ<1/4 range:

* For any fixed 0<t0<1−4δ/(1+κ) and 0≤B<3−8δ/(1+κ)−2t0, one must have σ_{−t0}(D(S))>(log n)^B.
* For each ε>0, K(S)>(log n)^{1−4δ/(1+κ)−ε}, where K counts distinct exact-order values.
* For each fixed 0<t<1−4δ/(1+κ), K(S) log(2+σ_{−t}(D(S)))≫log n.

The companion's rough-exclusive selection may provide a stronger numeric κ in its narrower δ<4/27 range; take the better of the two permitted (strict) κ bounds in that range. The present result does not require the smooth part by itself to exceed X^{1/2}. It uses roughness only to bound deterministic starting product below X^{1/2}, and smoothness to control the variance of the remainder. This is the key structural improvement. No unrestricted cofactor or singleton exclusion, no H or fixed-shift squarefree infinitude claim.
