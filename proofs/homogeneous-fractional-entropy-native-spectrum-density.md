# Fractional entropy tilts and exact squarefree-multiplier reduction for homogeneous fixed-shift density

1 January 2027. AI-assisted proof note. This is a genuine extension of proofs/homogeneous-fixed-shift-B-free-density-squarepart-transfer.md: positive upper/logarithmic density for the actual ±1 colors is stable under every finite-entropy downward tilt of the independent prime valuations, including all hard caps but also fractional tail suppressions whose linear cost would diverge. The resulting weighted native-spectrum criteria need no prefix-owner bound and permit divergent ordinary reciprocal rank sum. No unproved native spectrum hypothesis is asserted as fact.

Fix a squarefree homogeneous seed color and its exact set B of odd forbidden moduli for multipliers m, as in the prior B-free theorem (plus, minus, or both). B may be deduplicated and reduced to its primitive divisibility-minimal subfamily; in particular 1∉B. Let P be the product geometric Haar law for odd-prime valuations V_l with P(V_l≥j)=l^−j, j≥0. Its exact avoidance probability
    δ=P(no b∈B divides U)
equals the upper natural density and logarithmic density relative to odd multipliers of the genuine fixed shifted powers, by the classical Davenport–Erdős theorem and the prior odd restriction argument. Positive δ therefore proves actual fixed-shift squarefree infinitude. The original natural density may not exist in general.

## 1. Exact positivity equivalence under squarefree multipliers and arbitrary sparse caps

Suppose A is a simultaneous family of upper valuation caps V_l<k_l, with k_l∈{1,2,...,∞}, such that Σ_(l:k_l<∞) l^−k_l<∞. Then P(A)=∏(1−l^−k_l)>0. Both A and the B-free event are coordinatewise decreasing in prime valuations. The usual product-measure positive association (Harris) gives
    P(B-free | A) ≥ δ.
For rigor apply the finite-dimensional inequality to finite caps and finite forbidden subsets, then pass to decreasing limits; all probabilities used in conditioning are bounded below by P(A)>0. Conversely δ≥P(A) P(B-free | A). Hence δ>0 if and only if conditional avoidance under ANY such caps is positive. This is stronger than just the prior sufficient cap product: positivity is invariant under these additional arithmetic restrictions.

In particular choose k_l=2 for every odd prime l. This is legitimate since Σ_l l^−2<∞. Conditional on A (squarefree odd multiplier), the valuations are independent Bernoulli with probability 1/(l+1) of V_l=1. All nonsquarefree forbidden periods are impossible. Thus positive actual upper/log density in a homogeneous color is EXACTLY equivalent to positive avoidance probability for ONLY the squarefree forbidden moduli, with local probabilities 1/(l+1). No information about native prime-power rank l^j, j≥2, is needed for this positive-density criterion (although they still matter for finite versus infinite *zero-density* good rows). The same finite-CRT counting and uniform tail of square divisors gives the conditional law under actual squarefree odd m, if desired, but the Haar positivity equivalence suffices for actual fixed-shift infinitude. More generally one can remove every period containing a prime power l^{k_l} from the spectrum without changing positivity.

An analogous statement holds for any decreasing measurable event of positive Haar measure, by the product Harris inequality; the explicit caps are the version used below.

## 2. Fractional tail tilt, entropy cost, and exact zero-density invariance

Fix arbitrary numbers θ_{l,j}∈[0,1] for each odd prime l and j≥1, and impose the square-summable cost condition
    C := Σ_l Σ_{j≥1} (1−θ_{l,j})²/l^j <∞.                   (1)
Define a NEW independent valuation law Q by
    Q(V_l≥j)=l^−j ∏_(1≤h≤j) θ_{l,h}.
These tails decrease to zero and define a valid distribution, stochastically dominated by the original geometric law. For b odd write
    Wθ(b)=Q(b|U)= b^−1 ∏_{l^j|b,\,l\ prime,\,j≥1} θ_{l,j}. (2)
This notation includes each exponent level up to v_l(b).

For each prime l, expose the geometric variable as a sequence of survival bits: given V_l≥j−1, the next bit survives with probability 1/l under P and θ_{l,j}/l under Q. Use the relative entropy chain rule on a finite truncation of those bits. The Bernoulli divergence satisfies
    D(Bern(θ/l)||Bern(1/l)) ≤ (1−θ)²/(l−1),
by D(Q'||P')≤χ²(Q'||P') and direct evaluation of the two differences ±(1−θ)/l. The probability of reaching level j under Q is at most l^−(j−1). Thus entropy of the truncated Q_l relative to P_l is bounded by
    Σ_{j≥1} l^(−j+1)(1−θ_{l,j})²/(l−1)
      ≤ (3/2) Σ_{j≥1}(1−θ_{l,j})²/l^j
for odd l≥3. Add over any finite prime-coordinate collection by independence; the total finite-dimensional entropy is always ≤(3/2)C, even if θ=0 at some levels. There is no requirement that the *linear* suppression cost Σ(1−θ)/l converges. This finite-dimensional argument does not rely on any unproved infinite-product absolute-continuity assertion.

Let q=Q(B-free) computed in the tilted product law. Because each coordinate is stochastically smaller, and the B-free event is decreasing, q≥δ (first finite subsets, then decreasing limits). Conversely if q>0, each finite-subset avoidance event E has Q(E)≥q and depends on finitely many truncated coordinates. The elementary binary relative entropy inequality gives
    Q(E) log(1/P(E)) − h(Q(E)) ≤ D(Q||P)_finite ≤(3/2)C,
where h is binary entropy ≤log2. Hence P(E)≥exp(−[(3/2)C+log2]/q)>0 uniformly over finite forbidden subsets; passing to the limit gives
    δ ≥ exp(−[(3/2)C+log2]/q)>0.                         (3)
Therefore δ=0 if and only if q=0 for EVERY downward tilt satisfying (1). Equivalently, positivity under ANY one such law implies positivity of the actual fixed-shift density. This is a rigorous structural alternative, not a probabilistic interpretation of one fixed integer shift.

By Harris in Q, the avoidance probability of any finite B'⊂B is at least ∏_(b∈B')(1−Wθ(b)). Since 1∉B and Wθ(b)≤1/b≤1/3, a simple sufficient condition for q>0, hence δ>0, is
    Σ_(b∈B) Wθ(b)<∞.                                    (4)
Only the native portion need be checked, since the ordinary lifted-period reciprocal sum is unconditionally finite for each color (prior proof). One can use the larger actual native catalogue rather than B if convenient, though primitive deduplication can be much stronger. Any hard cap is a θ=0 at a level; (1) then exactly incorporates summably reciprocal caps. This extends the earlier hard-cap and reciprocal-transversal methods with finite quadratic-cost fractional suppressions. No claim that arbitrary primitive spectra admit such a tilt or that this is logically strictly stronger than every possible integral transversal criterion is made.

The exact necessary obstruction under δ=0 is consequently that for every θ with (1), even the tilted native reciprocal mass in (4) must diverge. This is distinct from demanding divergence only of the untilted reciprocal mass or of a fixed cap-weighted residual. In particular because the event is stable under A from §1, one may first delete all nonsquarefree b at cost of forcing θ_{l,2}=0 (finite Σ_l l^−2), then choose fractional θ_{l,1} for the remaining squarefree periods.

## 3. Explicit prime-like but potentially nonsummable native-rank spectrum criterion

Let B_nat now be the distinct squarefree primitive native forbidden moduli in a fixed squarefree homogeneous color. For its odd ranks b in dyad 2^j≤b<2^(j+1), let W_j=Σ 1/b over that band. Suppose constants α∈[0,1/2), C_1>0, γ>0 satisfy
    W_j ≪ j^−1 exp(C_1(log j)^α),                           (5)
and the low-factor-count portion obeys
    Σ_{b∈B_nat:\,\omega(b)<γ loglog b} 1/b <∞.             (6)
These allow a divergent full reciprocal sum at or above harmonic scale; for example W_j~1/j is not ruled out. Then δ>0 for the actual fixed homogeneous shift in this color, with no prefix-owner condition.

Choose β∈(1/2,1−α), possible since α<1/2. For sufficiently large odd primes l let
    θ_{l,1}=max(0,1−K/(loglog l)^β),
where K>0 fixed; choose any finite small-l values in [0,1]. Let θ_{l,2}=0 and θ_{l,j}=1 for j≥3, so every nonsquarefree b has weight zero. The cost (1) is finite: the depth-two caps cost Σ_l l^−2, while prime-level cost for large l is
    K² Σ_l 1/[l(loglog l)^(2β)]<∞
by the prime reciprocal Mertens bound and partial summation (equivalently integral ∫_{u≥u0}u^−2β du). All small primes have finite cost. For any squarefree b in the high-factor-count portion, either its product of θ vanishes, or
    ∏_{l|b} θ_{l,1}
      ≤ exp(−K Σ_{l|b, large} (loglog l)^−β)
      ≤ exp(−(Kγ−o(1))(loglog b)^(1−β)).
The finite small-prime menu costs O(1) in the factor count, and loglog l≤loglog b for l|b. In dyad j, loglog b=log j+O(1), so for large j the tilted mass under (5) is at most
    C j^−1 exp(C_1(log j)^α − c_2(log j)^(1−β)).
This is summable since 1−β>α; substitute u=log j in the integral. The low-factor-count portion is summable by (6) and θ≤1. Thus (4) holds and proves the claim.

One natural situation giving (5) with α=0 is the global W count hypothesis W(X)=O(log X/loglog X), with ANY fixed implied constant. For fixed seed color s, a native prime of rank 2^(s+1)b divides the actual cyclotomic shifted-power factor at multiplier b, hence p≤exp(O_s(b)); the number of distinct native b in dyad R=2^j is therefore O_s(R/log R) under that global hypothesis. Divide by R to obtain (5). Together with summable low-ω squarefree native rank spectrum (6), this gives positive fixed-color density without requiring the whole native reciprocal sum to converge or any bound on prefix owners. It is stronger than the finite-good-prime criterion in its density conclusion; (6) itself implies a sparse bad prime-rank reciprocal sum. We do not pretend these conditions are established for base two or every color.

## Exact scope

The classical Davenport–Erdős density identity, Harris correlation, and the finite KL chain rule are used in their standard settings. The new content is the way actual homogeneous native spectral periods can be thinned at finite quadratic entropy cost, giving equivalent zero-density obstruction and an explicit condition admitting harmonic-scale composite rank masses. This is a conditional structural route to positive actual fixed-shift density, not an unconditional solution of +1, +3 or other fixed shifts. In particular zero density does not exclude infinitely many prime or prime-power multipliers from the earlier exact infinitude criterion.
