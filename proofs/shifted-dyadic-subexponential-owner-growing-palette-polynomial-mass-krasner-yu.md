# Effective growing-prime-palette mass for polynomial transforms of actual moderate-owner cofactors

31 December 2026. AI-assisted research note checked by a separate AI reviewer. Extends the [fixed-palette result](shifted-dyadic-subexponential-owner-cofactor-polynomial-fixed-palette-mass.md) to a growing palette, with a degree-independent square-root scale for polynomial-height owners. Key new ingredient: a large local contact of a rational integer with a bounded-degree moving algebraic root forces local degree one by Krasner, so the p-dependence in Yu is linear rather than p^d. No exclusion of generic isolated square owners.

## Statement

Fix B≥2,c≠0, q=B^m, and an actual positive integer C|q²+c; put R=(q²+c)/C. Let G(T) be any nonzero moving rational polynomial degree d≤d0 fixed, coefficient heights at most H. Define A=1+log C+H, assume A=o(m), and let k be the multiplicity of the root c/C in G (0 if not a root). For a growing cutoff Z≥2 including the base primes, put S_Z={primes ≤Z}. Uniformly for all sufficiently large m with A=o(m), the outside-palette signed log-prime mass of G(R) differs from 2(d−k) log q by at most
    O_{B,c,d0}( A + (A+log(2Z)) log(2m) Z²/log(2Z) ).
The inside mass differs from 2k log q by the same error. Replacing signed valuation sums by positive numerator valuation sums changes them by O_{d0}(H). In particular if
    (A+log(2Z)) log(2m) Z²/log(2Z) = o(m),
then the exact leading scales of the earlier fixed-palette result hold uniformly with this growing palette.

For polynomial-height removed divisors C≤m^M and polynomial-height rational coefficients (H=O(log m)), this permits
    Z= sqrt(m) / (log m)^(1/2+epsilon)
for every fixed epsilon>0, **independently of degree d0**. If log C+H=O(m^beta) for fixed 0<beta<1, it permits Z=m^((1−beta)/2−epsilon) for positive epsilon below (1−beta)/2. For fixed G of positive degree d and C→∞, k=0, so almost the entire log size 2d log q resides at primes exceeding Z. In particular this covers the actual cofactor C=p² of ordinary prime owners p between m and m^M; no ordinariness is needed and C can be any divisor.

## 1. Polynomial reduction and elementary height bounds

Set F(U)=G((U+c)/C) ∈Q[U]. Its coefficients have heights O_{B,c,d0}(A) under fixed-degree arithmetic, degree d, order at 0 exactly k. Since A=o(m), the highest term dominates at U=q²; thus log |F(q²)|=2d log q+O(A) and nonzero. At every l|B the least-degree nonzero term uniquely minimizes valuation, as coefficient valuation absolute values times log l are O(A), but v_l(q²) log l≫_B m. Hence
    v_l(F(q²)) log l = 2k v_l(q) log l + O(A).
Also denominator mass of G(R) is O_{d0}(H), since R is integral.

Factor F(U)=a_d ∏_{i=1}^d (U−alpha_i) in algebraic closure, counting multiplicities. Every alpha_i has degree ≤d0 and logarithmic height O_{d0}(A). For example clear denominators in F to an integral polynomial G0 of bounded degree and log coefficient maximum O(A); Gauss's lemma and multiplicativity of Mahler measure, or the usual fixed-degree factor height bound, imply the minimal primitive integer polynomial of each root has log Mahler measure O(A). Roots can be zero, making the factor U of valuation zero at every l∤B. Also no root equals q² for large m by the arch height bound. For each outside prime l choose all roots in Q_l^alg with rational normalization v_l(l)=1, using a splitting field embedding. The rational valuation v_l(F(q²)) is the sum over these roots plus v_l(a_d). Positive contribution from the leading coefficient is ≤O(A) when summed over any palette.

## 2. Large approximation implies degree-one local root

Fix nonzero alpha=alpha_i and prime l∤B. If v_l(q²−alpha)≤0 it contributes no positive mass. Otherwise alpha is a local unit, because q² is such a unit. Any distinct global conjugate alpha' of alpha has
    v_l(alpha−alpha') log l ≤ [Q(alpha,alpha'):Q] h((alpha−alpha')^(-1)) ≪_{d0} A.
Indeed the degree is ≤d0² and height of the difference is at most h(alpha)+h(alpha')+log2. This bounds every local Q_l-conjugate difference too. If v_l(q²−alpha) log l exceeds a sufficient constant times A, Krasner's lemma applied to alpha and the rational beta=q² gives Q_l(alpha)⊂Q_l(q²)=Q_l. Thus alpha∈Q_l, so the prime of Q(alpha) associated to the chosen embedding has local ramification and residue degrees e=f=1. If the contact does not exceed that threshold, it already has log-weight O(A). This is the step removing any factor l^d in the large-depth bound; no unramified/index assumption on the varying polynomial is needed.

## 3. Apply primary explicit Yu bound at a large contact

Use Kunrui Yu, p-adic logarithmic forms and group varieties II, Acta Arithmetica 89 (1999), 337–378, Theorem 1 and its displayed simple consequence on p.337, DOI https://doi.org/10.4064/aa-89-4-337-378, primary PDF mirrors https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf#page=1 and https://bibliotekanauki.pl/articles/1390501.pdf#page=1 ; hypotheses (1.2), (1.8), (1.9) on pp.337–338. For two nonzero algebraic l-units gamma1,gamma2 in a number field of degree bounded by D0, with nonzero gamma1^b1 gamma2^b2−1, the stated normalized bound (convert integer ideal order to v_l by dividing by e if needed) is
    v_l(gamma1^b1 gamma2^b2−1)
    ≪_{D0} e^{O(1)} l^f/(f log l)^2
             max(h(gamma1),log l) max(h(gamma2),log l) log(max(3,|b1|,|b2|)).
The root-of-unity condition (1.2) requires either l^f≡3 mod4 or i in the field for odd l; for l=2 require zeta3. At a strong contact alpha∈Q_l, take field Q(alpha) when l≡3 mod4, and for l≡1 mod4 adjoin i; in the latter case i∈Q_l, hence still e=f=1 at the chosen place. At l=2 outside B, adjoining zeta3 may give f=2, but l is fixed and this only changes an absolute constant. Global field degree remains ≤2d0. Both algebraic inputs B and alpha are l-units; gamma1=B, gamma2=alpha, b1=2m, b2=−1 give a nonzero form, since q²≠alpha. The theorem does not require independence (it bounds every nonzero product-minus-one satisfying unit hypotheses). Since alpha is a unit, its valuation is that of q²−alpha. Multiplying the displayed bound by log l, h(B) fixed, gives uniformly
    v_l(q²−alpha) log l ≪_{B,d0} l (A+log l) log(2m)
for strong contacts at odd l and also at fixed l=2 with adjusted constant. This also dominates the weak-contact O(A) from §2, so covers every positive root contact.

Sum over at most d0 roots and l≤Z outside B. By elementary Chebyshev prime count, sum_{l≤Z} l ≪ Z²/log(2Z). Thus the positive outside-base palette mass is at most O(A+(A+log(2Z))log(2m) Z²/log(2Z)). Negative valuation mass of G(R) is O(H), independently of palette. Combining with base-prime exact terms and total log absolute size proves the statement.

## 4. Scope

If C=p² where p is an actual moderate ordinary owner (even p beyond period cutoff), then R is the true cofactor, so the theorem is an actual arithmetic constraint. It says large fixed-degree polynomial branch transforms cannot concentrate logarithmic mass in a growing small-prime palette, and pinpoints the root c/C as the only source of leading base mass. The prior published all-height effective superelliptic palette theorem (exponential-cofactors-outside-fixed-prime-palettes.md) gives outside-palette polynomial lower bounds for a much larger class of owner heights and some movable palettes; this result instead gives precise near-full exponential logarithmic mass for sublinear coefficient/divisor height and polynomial transforms, with explicit square-root palette scale. It does not bound arbitrary moving prime divisibility beyond Z, nor prove rarity of actual p² owners or solve #1102.
