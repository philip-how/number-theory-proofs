# Pointwise factorial valuation mass in residue classes and primitive canonical Pell units

AI-assisted research, 27 December 2026. The analytic result is unconditional and pointwise in the factorial index, not an almost-all statement. The proof uses standard Vaughan's identity, the prime number theorem, and the unconditional derivative estimate of Heath-Brown. It removes the possible cube in the [canonical factorial Pell unit theorem](factorial-canonical-unit-power-index.md) and also applies to the negative translate. It does not settle squarefree infinitude.

## 1. A valuation-weighted distribution theorem

Fix an integer m≥2 and r∈Z/mZ. For the usual normalized integer valuations, we prove
```
       Σ_(p≤n, v_p(n!)≡r mod m) v_p(n!) log p
                    = (1/m+o(1)) n log n                    (1)
```
as n→∞ through all positive integers. This is the log mass of the *original valuation*, not the log mass of the reduced power-free exponent. In particular the odd-valuation primes of a factorial carry (1/2+o(1)) of its total log mass. Removing a fixed positive integer divisor c of n! alters this result by only O_c(n) (only the finitely many primes dividing c change residue class; each has original valuation O(n)).

First we prove an exponential sum estimate over primes, then apply it to the parity of Legendre's floor sum.

## 2. Uniform reciprocal-phase prime sums

Write e(t)=exp(2πit). Let J be fixed, and fix real coefficients a_j (1≤j≤J), not all zero. Let j0 be the first index with a_j0≠0. On a dyadic real interval [P,2P] define
```
       f(t)=n Σ_(j=1)^J a_j t^(−j),       T=n/P^j0.
```
Suppose P→∞ and there are fixed constants 0<γ<B and C>0 with
```
       P^γ ≤ T ≤ C P^B.                                   (2)
```
Then for every subinterval I⊂[P,2P] we have, for some fixed ρ>0 depending only on the fixed data,
```
       Σ_(p∈I) log p · e(f(p)) = O(P^(1−ρ)).              (3)
```
All estimates here are uniform over the parameter n, the eligible P, and the interval I. We give details of the derivative and bilinear steps to avoid imposing an unstated range condition on reciprocal prime sums.

### 2.1 A derivative corollary

Use Theorem 1 of D. R. Heath-Brown, [A new k-th derivative estimate for exponential sums via Vinogradov's mean value](https://arxiv.org/abs/1601.04493), arXiv:1601.04493v3. In the notation of an interval of length R and a derivative of order k≥3 whose absolute value is comparable to λ with fixed positive constants, it gives
```
  |Σ e(g(a))| ≪ R^(1+ε) [
    λ^(1/(k(k−1))) + R^(−1/(k(k−1)))
        + (λ R^k)^(−2/(k²(k−1))) ]                       (4)
```
for every fixed ε>0. The sum is over integers of the interval. The last term is obtained by combining the two powers of R and λ from the theorem. Translation of the interval and replacing g by −g if necessary are harmless. The constants may depend on k, ε and the fixed derivative comparison.

Here is the useful consequence. Let L≥P^(1/10)/2 and L≤4P. Suppose g on a dyadic interval of scale L satisfies
```
       |g^(k)(u)| ≍ A/L^k,
       P^ω ≤ A ≤ C' P^B,
```
where ω>0 is fixed and the comparison constants are fixed. Choose a fixed integer k≥3 so large that k/10>B+2. Then λ≍A/L^k≤P^(−1) for all large P. Choose 0<ζ<min(1/40,ω/(2k)). On a subinterval of length R≤L P^(−ζ) the trivial bound is O(L P^(−ζ)); this also absorbs endpoint rounding since L≥P^(1/10)/2. Otherwise
```
       R ≥ P^(1/10−ζ)/2,
       λ R^k ≫ A P^(−kζ) ≥ P^(ω/2).
```
Each of the three terms in (4) is then O(P^(−σ)) for a fixed σ>0. Taking ε>0 small and using R≤4P leaves a positive power saving. Thus on **every** subinterval of the scale-L interval,
```
       |Σ e(g(a))| ≪ L P^(−ρ0)                             (5)
```
for a fixed ρ0>0. The consequence remains valid if one changes the fixed comparison constants or takes any fixed smaller positive ω in the hypotheses.

### 2.2 Type I and Type II estimates

Let Λ be the von Mangoldt function and use Vaughan's identity with U=V=P^(1/10), where subscripts indicate restriction of an arithmetic function to indices at most or greater than the indicated cutoff. The exact convolution identity is
```
 Λ = Λ_(≤V) + μ_(≤U)*log − μ_(≤U)*Λ_(≤V)*1
                       + μ_(>U)*Λ_(>V)*1.
```
It follows immediately from log=1*Λ and μ*1 being the convolution identity; in particular it does not require any supplemental estimate. The first term contributes zero on I⊂[P,2P] for large P.

For the second and third terms, the outer variable m is at most UV=P^(1/5), and the inner variable has scale L=P/m≥P^(4/5). The phase g(u)=f(mu) has
```
       |g^(k)(u)| ≍ T/L^k
```
uniformly for u on that scale. To see this, differentiate the term with j0 exactly k times. Its magnitude is a nonzero fixed constant times n m^(−j0)u^(−j0−k), which is comparable to T L^(−k); every subsequent nonzero term has ratio O(P^(−(j−j0))) to it. Hence the leading derivative dominates uniformly, including its sign for large P. Conditions (2) and (5) now bound the inner sum by O((P/m)P^(−ρ0)) uniformly over its admissible product subintervals. A logarithm weight inside the sum is handled by partial summation at cost O(log P). The outer coefficients in the third term are bounded in absolute value by Σ_(d|m)Λ(d)=log m; the second term has coefficients of modulus at most 1. Summing P/m over m≤UV with these logarithmic losses gives O(P^(1−ρ1)) for some ρ1>0.

For the last term, group it as a bilinear sum with variables m>U and l>V, coefficients |a_m|≤1 and |b_l|≤Σ_(d|l)Λ(d)=log l. Partition into dyadic boxes m∼M, l∼L meeting ml∈I. Then M,L≥P^(1/10)/2 and ML lies between P/4 and 2P. There are O((log P)^2) boxes. Cauchy–Schwarz in m bounds the square of one box sum by
```
       O(M (log P)^2)
        Σ_(l1,l2∼L) | Σ_(m∈B(l1,l2))
           e(f(ml1)−f(ml2)) |,                            (6)
```
where B(l1,l2) is the intersection of the m interval of the box with the two product restrictions ml_i∈I, hence an interval (possibly empty). This follows by dropping the m coefficient after Cauchy, expanding the squared inner sum and bounding the two l coefficients by O(log P).

There are O(L²P^(−γ/2)+L) pairs with |l1−l2|≤L P^(−γ/2), including the diagonal. Their inner sum is O(M) trivially, giving a power saving in (6) relative to M²L² up to logarithms, since L≥P^(1/10)/2.

For the remaining pairs put h=|l1−l2|>L P^(−γ/2). The phase in the inner m sum is
```
       g(m)=n Σ_j a_j (l1^(−j)−l2^(−j)) m^(−j).
```
The derivative of order k of its first nonzero term has magnitude comparable to A/M^k with
```
       A=n M^(−j0)|l1^(−j0)−l2^(−j0)|
          ≍ T h/L.
```
Indeed the mean value theorem on [L,2L] gives |l1^(−j)−l2^(−j)| comparable to h L^(−j−1) for each fixed positive j. For subsequent j>j0, the derivative term has ratio O((ML)^(−(j−j0)))=O(P^(−(j−j0))) to the first nonzero one, uniformly even for the smallest allowed h. Thus the same dominance applies to this difference phase. Its parameter satisfies P^(γ/3)≤A≤C''P^B for all sufficiently large P, by (2) and the gap lower bound, absorbing fixed constants. Apply (5) with scale M, ω=γ/3 to the inner m interval B(l1,l2); it gives O(M P^(−ρ2)). This saves a fixed power in (6) also for all remaining pairs. Taking the square root and summing dyadic boxes preserves some positive power saving. This proves the estimate corresponding to (3) for the von Mangoldt sum.

Prime powers with exponent at least two contribute O(P^(1/2)(log P)^2), by simple counting, so (3) itself follows. Partial summation, using the uniformity over subintervals, further gives
```
       Σ_(P<p≤2P) (log p)/p · e(f(p)) = O(P^(−ρ)).         (7)
```
The positive constant ρ may be shortened in these deductions. No estimate is stated here for phases whose scale parameter T is bounded or superpolynomial in P.

## 3. Applying Weyl distribution to Legendre exponents

Fix a small constant δ∈(0,1/10). In the logarithmic exponent interval [δ,1−δ] remove small open neighborhoods of the finitely many reciprocal integers 1/j with 1≤j≤ceil(1/δ). Choose their total lengths less than δ. By shrinking the retained closed components slightly if needed, we can arrange that their finite union G has length |G|>1−4δ and has a positive distance from all those reciprocal thresholds. Decompose the prime range with log p/log n∈G into dyadic blocks [P,2P], entirely contained within one retained component, discarding at most a bounded number of dyadic end pieces. Each discarded end piece has ratio of endpoints at most two, hence O(1) log-prime/p mass by Chebyshev; the number depends only on δ.

In any retained full block the active index set in Legendre's formula is exactly 1≤j≤J0 for some fixed J0≤ceil(1/δ). Indeed a retained component avoids the thresholds 1/j, so for each j either n/p^j grows by a fixed positive power of n throughout it or n/p^j<1 throughout it; the latter terms contribute zero floors. The positive power in the former alternative can be taken uniformly over all retained components, depending only on G. Thus for every nonzero fixed integer vector (h_1,...,h_J0), the phase
```
       f(t)= Σ_(j≤J0) h_j n/(m t^j)
```
has parameter T=n/P^j0 satisfying (2) with some uniform positive γ and finite B depending on G, where j0 is its first nonzero index. For example the lower power in n is also a lower power in P since P≤n, and n≤P^(1/δ).

It follows from (7) that the weighted distribution, over primes in a retained block, of the points
```
       ( {n/(m p)}, {n/(m p²)}, ..., {n/(m p^J0)} )
                         in (R/Z)^J0
```
tends to Haar measure, uniformly over eligible blocks. Here weights are log p/p normalized by their total log 2+o(1), which follows from the prime number theorem. The uniform assertion follows from the weighted Weyl criterion: every fixed nonzero Fourier coefficient tends uniformly to zero by (7), and only finitely many frequencies are needed for any fixed trigonometric-polynomial approximation. The dimension J0 ranges over a fixed finite set. The same uniform convergence holds for bounded Riemann-integrable indicator functions by upper and lower continuous approximations; their possible boundary contribution can be made arbitrarily small in Haar measure.

For x_j={n/(m p^j)}, one has
```
       floor(n/p^j) ≡ floor(m x_j) mod m.
```
The maps floor(m x_j) are independent uniform residues mod m for independent uniform x_j on [0,1). Their sum is again uniform mod m. Legendre's formula says v_p(n!) is the sum of these active floors. The indicator of any one residue of that sum is Riemann integrable on the torus (its boundary lies in finitely many coordinate hyperplanes). Therefore, uniformly on the retained blocks, the log-prime/p mass of primes of valuation residue r is (1/m+o(1)) of the total. Summing the O(log n) blocks gives
```
   Σ_(p retained, v_p(n!)≡r mod m) (log p)/p
              = (|G|/m+o(1)) log n.                       (8)
```
To check the total in this summation, apply the prime number theorem by partial summation to each of the finitely many ranges [n^a,n^b] from G, obtaining (b−a+o(1))log n. The discarded end pieces contribute O_δ(1). Equivalently one may sum log 2+o(1) uniformly over all retained dyadic blocks.

Now v_p(n!)≥floor(n/p)≥n/p−1. All retained primes are at most n^(1−δ), so the total subtraction in this lower bound after multiplication by log p is at most θ(n^(1−δ))=o(n log n). From (8), for every fixed residue r,
```
   liminf_(n→∞) (1/(n log n))
       Σ_(p≤n, v_p(n!)≡r) v_p(n!) log p ≥ |G|/m.
```
Let δ tend to zero through fixed positive values (the estimates here are not asserted uniform in δ). The right side tends to 1/m. On the other hand the sum over the m residues is log(n!)=(1+o(1))n log n. The simultaneous lower bounds for all residues therefore also give the matching upper limits, proving (1) for all n.

## 4. Canonical Pell unit: both signs, no proper power eventually

Fix c>0 and let F=n!/c for n sufficiently large. Let s∈{+1,−1}, S=F+s>0 nonsquare. Write F=d A² and S=e B² with positive squarefree d,e. The factorial odd-prime bank gives d>1 for large n; S nonsquare gives e>1. Coprimality yields gcd(d,e)=1. Define x=√F, y=√S, E=Q(x,y) biquadratic real, K=Q(√de). Then v=x+y>1 is an algebraic integer and a unit, with inverse y−x for s=+1 and x−y for s=−1. Its square ε=v² is an integral positive norm-+1 unit in K.

Let η>1 be the least norm-+1 unit of K greater than one. Write ε=η^k. Since simultaneous negation of x,y fixes K but sends v to −v, k cannot be even. If k>1, let a≥3 be an odd prime dividing k and put
```
       v_a=v η^(−(k/a)(a−1)/2)=v^(1/a)>1 .
```
This is an integral unit of E. For s=+1 set
```
       x_a=(v_a−v_a^(-1))/2,       y_a=(v_a+v_a^(-1))/2;
```
for s=−1 set
```
       x_a=(v_a+v_a^(-1))/2,       y_a=(v_a−v_a^(-1))/2.
```
The two independent sign changes of x,y show that x_a and y_a lie respectively in Q√d and Q√e as rational multiples of the radicals. In detail for s=+1 the flip of x alone sends v_a to v_a^(-1), the flip of y alone to −v_a^(-1); for s=−1 these two actions are interchanged. These follow from the corresponding actions on v and on η (the nontrivial conjugation in K sends η to η^(-1)), using the exact unit formula above. The displayed sums and differences then have precisely the claimed signs.

The elements 2x_a,2y_a are integral. A rational multiple of a squarefree radical is integral only if the multiplier is an integer (its square is a rational integer). Consequently F_a=x_a² is positive rational with denominator dividing four and no negative valuation at any odd prime. In the positive case y_a²=F_a+1 and the Chebyshev identity gives
```
       x=x_a U_(a−1)(y_a)=x_a P_a(F_a),
       P_a ∈ Z[T], P_a(0)=a.
```
Here U is the Chebyshev polynomial of the second kind; U_(a−1) is even because a is odd, and U_(a−1)(1)=a. In the negative case y_a²=F_a−1 and the first-kind Chebyshev polynomial gives
```
       x=T_a(x_a)=x_a P_a(F_a),
       P_a ∈ Z[T], P_a(0)=a(−1)^((a−1)/2).
```
These identities follow from v=v_a^a using respectively (v_a^a−v_a^(−a))/(v_a−v_a^(-1)) and (v_a^a+v_a^(−a))/2. In the negative case T_a is odd and its linear coefficient is a U_(a−1)(0)=a(−1)^((a−1)/2), with the usual recurrences. Thus in both cases
```
       F=F_a P_a(F_a)^2,          log F_a ≤ (1/a) log F + O(1).
```
The logarithmic bound follows from v_a=v^(1/a), x_a≤ (v^(1/a)+v^(−1/a))/2≤v^(1/a), and log(v²)=log F+O(1); the constant is uniform in a.

At any odd prime p with v_p(F) odd, the identity forces v_p(F_a) odd, since P_a(F_a) has nonnegative integer valuation there. Hence p|F_a. Unless p divides a, the displayed constant term is a p-adic unit, so v_p(P_a(F_a))=0 and v_p(F_a)=v_p(F). The single possible exceptional odd prime p=a has log-valuation mass O(n) uniformly: v_a(n!)≤n/(a−1), so v_a(n!)log a≤O(n), and if a>n there is no loss. The prime 2 likewise costs O(n). The denominator of F_a costs at most log 4.

Apply (1) to m=2 and the normalized F. Its odd-valuation primes carry (1/2+o(1))log F, so the preceding exact valuation preservation gives
```
       log F_a ≥ (1/2−o(1))log F.
```
This contradicts log F_a≤(1/a)log F+O(1) for every a≥3, since 1/a≤1/3. Thus k=1. We have proved, for both signs with S nonsquare,
```
  ε=(√F+√(F+s))² is the least positive norm-+1 unit >1
                        in Q(√(sf(F) sf(S))).
```
In particular the ordinary real quadratic regulator, allowing a norm-−1 fundamental unit, is at least (1/2+o(1))n log n and is at most (1+o(1))n log n. This is a pointwise all-large-n statement, not a density-one result. No effective Ridout or abc hypothesis was used.

The nonsquare assumption on S is essential in this proof because it ensures the biquadratic signs. The real quadratic field depends only on the squareclasses of F and S; a single squared prime in S leaves the squareclass unchanged. Thus the exact primitivity and the factorial valuation mass theorem do not imply an exclusion of such an isolated owner or resolve either fixed-shift squarefree-infinitude case of Erdős #1102.

## 5. Exact regulator and local anti-regulator depth of actual exterior owners

The regulator statement in §4 can be sharpened to an equality. In fact K has **no norm-−1 unit** whenever F,S are both nonsquares (even before the index k is determined). If such a unit existed, the fundamental positive unit θ>1 would have norm −1 and the least norm-+1 unit would be η=θ². Then ε=η^k implies v=√ε=θ^k∈K in the chosen real embedding, contrary to simultaneous negation of x,y. Thus after §4 the full unit group is {±ε^k:k∈Z}, and the ordinary regulator is exactly
```
       R_K = log ε = log(4F)+O(1/F).
```
For the negative sign the nonsquare condition on S is automatic for all sufficiently large n, as F=n!/c is divisible by 4 and S≡3 mod 4.

There is also an exact depth-sensitive local consequence. Let p>n be an actual exterior prime with h=v_p(S)≥1, so for large n this is also the depth in the raw n!+s c. In the following use large n satisfying §4, in particular p≥5. Write D=d e, K=Q(√D) as there. Normalize every p-adic valuation by v_p(p)=1, including those on extensions. The étale p-adic algebra K_p=K⊗Q_p is split, unramified quadratic or ramified quadratic; it is ramified exactly when h is odd, since p∤d and e is the squarefree kernel of S.

The unit v=x+y has p-adic valuation zero at every embedding, as both v and its integral inverse lie in the number field. Since y²=S, we have v_p(y)=h/2. The identities
```
 ε+1=2y v   (s=+1),       ε−1=2y v   (s=−1)
```
follow from v+v^(-1)=2y in the first case, and v−v^(-1)=2y in the second. The other factor ε−1 or ε+1 is a p-adic unit, since they differ by 2. Thus v_p(ε²−1)=h/2. The logarithm of a principal unit has the exact valuation of its difference from 1 whenever that valuation exceeds 1/(p−1), by dominance of the first term of the logarithm series. Here h/2≥1/2>1/(p−1). Define the logarithm of ε by log_p(ε)=log_p(ε²)/2, which agrees with the usual local logarithm vanishing on the prime-to-p roots of unity. It follows at every p-adic component that
```
               v_p(log_p ε)=h/2.                         (5)
```
The trace of that logarithm is zero, as the nontrivial conjugation τ of K sends ε to ε^(-1).

For clarity, let U_p^1 be the product of the local principal-unit groups at all primes over p. Since p≥5 and the local ramification indices are at most two, the power-series p-adic logarithm is an isomorphism of pro-p groups onto the product of local maximal ideals as additive Z_p-lattices. Indeed their valuations are at least 1/2>1/(p−1), on which both the exponential and logarithm converge and are inverse. Write Λ^− and Λ^+ for the (−1) and (+1) eigensublattices under τ of this product of local maximal ideals; these projections are integral over Z_p since 2 is a p-adic unit.

In the split case Λ^−=p Z_p(1,−1) and Λ^+=p Z_p(1,1). In the unramified quadratic case Λ^−=p√D Z_p and Λ^+=p Z_p. In the ramified quadratic case, at odd p the integers have local basis 1,√D, and the maximal ideal is √D O_(K_p)=p Z_p ⊕√D Z_p, giving Λ^−=√D Z_p and Λ^+=p Z_p. In particular the primitive anti generator has valuation 1 in the even-h case and 1/2 in the odd-h case. Combining this with (5) and exact fundamental-unit primitivity, the index of the logarithm of the closed global-unit image in Λ^− is
```
       [Λ^− : Z_p log_p ε] = p^t,
                      t = floor((h−1)/2).                (6)
```
The global-unit group has no norm-−1 generator, as proved above; its prime-to-p sign is harmless, and ε² is a local principal unit. Since division by 2 is invertible in Z_p, the logarithm of the closed global-unit image is exactly Z_p log_p ε. Formula (6) is a regulator index in the intrinsic local anti lattice, not merely a valuation in an arbitrary radical coordinate.

The same computation gives a class-field interpretation. Let G be the inverse limit of the p-primary parts of the ray class groups of K for the moduli ∏_(𝔭|p)𝔭^k, equivalently the Galois group of the maximal abelian pro-p extension of K unramified outside p. Real places introduce no p-primary contribution for odd p. The ordinary finite ray class exact sequence
```
 O_K^× → (O_K/𝔪_k)^× → Cl_(𝔪_k)(K) → Cl(K) → 1
```
and passage to p-primary inverse limits give the exact sequence
```
  0 → U_p^1 / (closed global-unit image) → G
                         → Cl(K)(p) → 0.
```
Here the prime-to-p groups of nonzero residue units disappear on taking p-primary parts. The kernel in the local inverse limit is the closure of the global-unit image, by the finite exact sequences and compactness. The nontrivial conjugation τ acts on the ordinary ideal class group by inversion (a class times its conjugate is the class of its rational norm, hence principal). Consequently Cl(K)(p) is entirely in the anti eigenspace. Taking the integral (1±τ)/2 projections and using (6) yields
```
    0 → Z/p^t Z → G^− → Cl(K)(p) → 0,
           |G^−|=p^t |Cl(K)(p)|,
           G^+ ≅ Z_p .
```
The finite anti extension need not split. The plus quotient is exactly the cyclotomic Z_p-extension: that extension is abelian over Q, unramified outside p, and its Galois group over K is Z_p since a quadratic field intersects the odd-p cyclotomic Z_p-extension of Q trivially. Thus it gives a surjection from the rank-one free plus group onto Z_p, necessarily an isomorphism.

Finally the ordinary real quadratic class number formula and the elementary bound L(1,χ_Δ)≪log Δ give
```
    h_K = √Δ L(1,χ_Δ)/(2 R_K)
         ≪ √D ≪ √(d S)/p^floor(h/2).
```
Here Δ is the absolute discriminant of K, between D and 4D. The first estimate uses log Δ=O(log F) and R_K=log(4F)+O(1/F); the second uses e≤S/p^(2 floor(h/2)). All implicit constants can be chosen absolute for large F. In particular the p-primary class group is trivial whenever
```
        p^(floor(h/2)+1) > C √(d S)
```
for a sufficiently large absolute constant C. At square depth h=2 this holds if p>C' (d S)^(1/4). In that high-owner range G^− is trivial at h=2, while at greater depths satisfying the analogous class-number cutoff it is cyclic of exact order p^floor((h−1)/2).

This local computation detects the distinction between the even-depth unramified and odd-depth ramified lattices, and the additional anti torsion starting at depth three. The depth-one and depth-two regulator indices are both one. It is a theorem about the actual canonical field and its local/class field structure, not a prohibition of the square owner itself. No assumption that its cofactor is squarefree is used.
