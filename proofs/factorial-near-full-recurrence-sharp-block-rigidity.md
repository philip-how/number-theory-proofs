# Sharp block rigidity of near-full factorial divisibility under exact recurrence
1 January 2027. Complementary stability barrier to the existing near-full-factorial property-P perturbation construction. The result quantifies exactly when sufficiently tiny perturbations with an exact recurrence block are forced to be the actual factorial. It is not a square-owner exclusion or property-P decision.

## 1. Constant-lag block: exact divisibility and sharp denominator bound

Fix integers R≥1, 0≤k≤R, s>R. Suppose positive integers B_{s+i}, 0≤i≤k, have the exact consecutive recurrence
    B_{s+i+1}=(s+i+1) B_{s+i}, 0≤i<k,
and match the near-full factorial residue
    B_{s+i}≡(s+i)! mod (s+i−R)! .
Put D_i=(s+i)!/(s+i−R)!, a product of R consecutive positive integers. The relative perturbation δ=B_{s+i}/(s+i)!−1 is independent of i. The residue matching is equivalent to δ D_i∈Z for every i. In particular, if δ≠0 its reduced positive denominator divides g=gcd(D_0,...,D_k), so |δ|≥1/g. Conversely every integer multiple of 1/g meets all congruences and the recurrence whenever B remain positive. Thus the minimum nonzero positive relative perturbation is EXACTLY 1/g.

Let
    C = product_{j=s+k−R+1}^s j
(with empty product 1 when k=R), the common interval product of length R−k. Write a=s−R+1, and (x)_j=x(x+1)...(x+j−1), with (x)_0=1. Then
    D_i/C = E_i = (a+i)_{k−i}(a+R)_i.
The alternating binomial identity
    Σ_{i=0}^k (−1)^i binom(k,i) E_i = (−R)_k
gives gcd(E_0,...,E_k) | T=R!/(R−k)!.
For completeness, elementary proof of the identity: for a positive a,
    (a+i)_{k−i} = (a)_k/(a)_i.
As a degree-k polynomial of b, S(b)=Σ_{i=0}^k (−1)^i binom(k,i)(b)_i/(a)_i has leading coefficient (−1)^k/(a)_k. At b=a+j, 0≤j<k, the ratio (a+j)_i/(a)_i=(a+i)_j/(a)_j is a polynomial of i of degree j, annihilated by its kth finite difference. So S has these k roots and is (a−b)_k/(a)_k. Insert b=a+R and multiply by (a)_k. The identity also holds for k=0 directly.

It follows that
    C | gcd D_i | C·R!/(R−k)!,
and every nontrivial perturbation must satisfy
    |δ| >= [C R!/(R−k)!]^(−1).                              (1)
This upper bound on gcd is sharp as a function of s for fixed R,k: if s+1≡0 mod T, then a≡−R modT, E_0≡(−R)_k≡0 modT, and E_i for i≥1 contains the factor a+R≡0. Hence every E_i is divisible T and their gcd equals T, proving gcd D_i=C T. There are infinitely many starts in this progression. For arbitrary s the simple relative perturbation 1/C is always feasible, choosing B_{s+i}=(1+1/C)(s+i)!, because C divides all D_i. Thus the leading exponent cost of recurrence steps is tight between these two explicit factors.

At k=R, C=1 and gcd D_i=R! exactly for every s: every product of R consecutive integers is divisible by R!, and the alternating binomial identity supplies the reverse divisibility. Therefore an exact recurrence block of at least R transitions with constant lag R and relative perturbation satisfying |δ|<1/R! must equal the actual factorial on the whole block.

## 2. Variable lags and a quantitative upper bound on nontrivial block length

The rigidity implication extends to ANY physical block s..s+k with lags R_{s+i}≤R, even if they vary irregularly. Indeed their quotients (s+i)!/(s+i−R_{s+i})! divide the constant-R quotients D_i; consequently a permissible common relative perturbation for variable lags also meets every constant-R congruence. Its denominator divides gcd D_i, so (1) remains a necessary condition for 0≤k≤R. If an exact recurrence block has at least R transitions and all its lags are ≤R, apply the k=R subblock; relative error <1/R! forces equality on the full block by recurrence. For nondecreasing lags, any exact recurrence block s..m with m−R_m≥s satisfies m−s≥R_m and the same conclusion with R=R_m.

Suppose R=o(s), 0≤k≤R, and the near-full quantitative approximation on an exact block is
    |δ|≤s^(−R+Δ)
for some Δ≥0. If it is nontrivial, (1) implies
    (R−Δ)log s ≤ log C + log T
       ≤ (R−k)log s + k log R ,
since every factor of C is ≤s and T≤R^k. Thus
    k log(s/R) ≤ Δ log s.                                (2)
There is no asymptotic error in this bound. In particular for subpower lag R=s^o(1) and Δ=o(R), a nontrivial exact recurrence block can have at most (1+o(1))Δ=o(R) transitions. Even without subpower lag, (2) gives the explicit tradeoff. At k≥R use the k=R subblock; if Δ log s <R log(s/R), no such nontrivial block exists.

The leading rate is sharp: for constant lag and arbitrary s, δ=1/C gives log |δ|=−(R−k)log s+O(R²/s) as R=o(s), and at the starts attaining maximal gcd the denominator gains the additional exact T=R^{↓k} factor. Hence increasing the number of exact recurrence transitions costs essentially one missing top factorial factor per transition, with the explicit correction in (2).

This explains why the earlier near-full CRT property-P models use block lengths k much smaller than the lag R when their relative approximations lose only n^{o(R)} beyond the maximal n^{−R} scale. It does not conflict with them. For fixed bounded lag R, any perturbation tending to zero that preserves an exact recurrence block of R transitions must locally coincide with n!. Conversely density-one transitions with possibly isolated failures need not give such a fixed block at every row; if all nontrivial rows have constant bounded lag and |δ|<1/R!, a run of R internal exact transitions is impossible, so the maximum consecutive exact-transition run is R−1. If a sequence is nontrivial at every sufficiently large row, its exact transitions have upper asymptotic density at most (R−1)/R in this situation, by partition into disjoint blocks of R transitions. This demonstrates a genuine difference between bounded lags and diverging lags for near-full perturbation models. It does not assert that actual factorial has or lacks any fixed-shift squarefree recurrence.