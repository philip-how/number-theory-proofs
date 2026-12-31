# Negative shifted-power imaginary field separation and cross-base aligned-ideal overlap

Follow-up to the [exact class-order theorems](dyadic-two-prime-class-order-power-saturation.md), 31 December 2026. No assertion of arbitrary singleton exclusion.

For each fixed negative shift c>0 odd on dyadic base 2, write c=C s² (C squarefree), 2^n−c=D_{c,n}y², then K_{c,n}=Q(√(−C D_{c,n})). For each fixed odd base a≥3 and positive c coprime a, use same notation with a^n−c. All exponents sufficiently large so preceding exact class orders hold and parity kernels grow.

## 1. Complete separation for each fixed base, finite shift menus

For every finite set of distinct eligible shifts c and a single fixed prime-power base (dyadic or odd), fields K_{c,n} are pairwise nonisomorphic as (c,n) varies over sufficiently large n. In particular parity kernels for each such fixed negative shift are eventually injective. For an odd base with several distinct prime factors, the conclusion holds for any two rows whose selected prime-ideal orientations match up to global conjugation.

Suppose fields for (c_i,n_i) coincide, hence squarefree radicands d=C_1 D_1=C_2 D_2 equal. In a quadratic number field the ideal classes over the base rational primes (taking orientations) may vary: for base 2, both choices are inverses of same order. For odd composite base a, orientation choices at different split primes may differ independently; the exact order theorem applies to the product I selected by α for that row. **The equality-of-order argument below therefore requires the same total product-ideal order across the two rows, which is automatic for prime-power bases, or when all their oriented prime ideals agree up to global conjugation.** Without this condition for odd bases with several distinct prime factors, the full separation result is not claimed here. The same-c case on such composite odd bases is likewise only for matching orientations up to global conjugation. This caveat is essential.

For dyadic, h=n_i−2 when c_i square, 2(n_i−2) otherwise. For odd base and matching orientations up to global conjugation (automatically for odd prime power, including pure power exponent scaled), exact h=n_i or 2n_i. If c_1,c_2 have same square status, same h implies n_1=n_2. Then multiplying the two equations by C_i gives C_i(a^{n_i}−c_i)=d y_i²; for equal n, d divides C_1 C_2(c_1−c_2). If distinct c_i this is a fixed nonzero integer, impossible since d→∞ by prior kernel bound. If same c, h equality already forced n equality.

For differing square status name c_1 square. On dyadic base h equality gives n_1−2=2(n_2−2), so 4·2^{n_1}=2^{2n_2}. Since D_2|d=D_1 and both norm equations hold, D_2|c_2²−4c_1; this integer is nonzero (odd minus even), contradiction for large n_2. On odd base under same order condition, h equality gives n_1=2n_2. Then D_2|c_2²−c_1; if nonzero contradiction. If c_1=c_2², factor
   a^{2n_2}−c_2²=(a^{n_2}−c_2)(a^{n_2}+c_2).
The equality d=D_1=C_2 D_2, unique squarefree parity kernels, and gcd(C_2,D_2)=1 imply the parity kernel of a^{n_2}+c_2 is precisely C_2, since taking squareclasses in Q×/Q×² cancels the minus limb. This fixed kernel is impossible for arbitrarily large n_2 by S-integral Siegel on conic C_2 z²=X+c_2, X Z=1, X=a^{n_2}; genus0 with 2 geometric points over X=0 and 1 above infinity removed. No need for coprimality of the two limbs. Thus odd-base field separation holds under specified orientation condition.

For distinct multiplicatively dependent bases a=b0^r, b=b0^s with same primitive base b0≥2, re-index exponents rn and sm and apply preceding result to fixed b0 (dyadic if b0=2, odd if b0 odd; orientation caveat for composite). If same c, equality only when actual powers coincide. If c_i distinct and conditions met, imaginary fields separate eventually. Mixed even primitive base not covered by earlier exact order theorem.

## 2. Arbitrary distinct bases: aligned-prime overlap inequality, classical exact integer identity

Let any fixed integers a,b≥2 and c_1,c_2>0 satisfy gcd(a,c_1)=gcd(b,c_2)=1. Assume actual negative rows a^n−c_1=D_1 y_1² and b^m−c_2=D_2 y_2² positive, with common imaginary squarefree radicand d=C_1 D_1=C_2 D_2, c_i=C_i s_i². No exact-order theorem needed here, hence mixed even bases are allowed. Define integral
  α_1=D_1 y_1+s_1√(−d), α_2=D_2 y_2+s_2√(−d).
Norm α_i=D_i a_i^{n_i}, trace 2D_i y_i. At every odd rational prime ℓ dividing respective base (ℓ coprime2c_i), ℓ splits in K, trace is ℓ-unit and all base valuation n_i v_ℓ(a_i) lies in one chosen oriented prime ideal p_{i,ℓ}. At 2 when base even, c_i odd, for large exponent (≥3) d≡7 mod8 and α_i/2 integral with selected prime over2 exponent n_i v_2(a_i)−2, as in dyadic factorization. Consequently α_i itself has exponents n_i v_2(a_i)−1 at selected prime and 1 at opposite. If one base odd, 2 not shared, ignored.

For the shared aligned primes S_+ (same orientation for α_1 and α_2), let G_+=∏_{ℓ∈S_+}ℓ^{min(n v_ℓ(a), m v_ℓ(b))}. Set R=s_2 α_1−s_1 α_2=s_2 D_1 y_1−s_1 D_2 y_2 rational integer, S=s_2 D_1 y_1+s_1 D_2 y_2>0. At each aligned odd ℓ, R divisible by oriented prime to exponent ≥min, hence ℓ-adic valuation of rational R at least min. At aligned 2, exponent≥min−1, losing at most factor2. Also D_cap=gcd(D_1,D_2) divides R. It is coprime to G_+ because any shared base prime is coprime to both D_i. With d=C_i D_i, D_cap=d/lcm(C_1,C_2). If R≠0,
   |R|≥D_cap G_+/2.
Exact difference-of-squares identity:
   R S = [d/(C_1 C_2)](c_2 a^n−c_1 b^m).
As n,m→∞ with constants fixed, S≍_{c_1,c_2} √d(√(a^n)+√(b^m)) (use y_i²=(a_i^{n_i}−c_i)/D_i). Thus
   |c_2 a^n−c_1 b^m| ≫_{c_1,c_2} G_+√d(√(a^n)+√(b^m)).       (*)
Equivalently using |log x−log y|≥|x−y|/max(x,y) for positive x,y,
   |n log a−m log b−log(c_1/c_2)|
        ≫ G_+ √d/max(a^{n/2},b^{m/2})
when R≠0. If a,b multiplicatively independent, exact equality c_2 a^n=c_1 b^m has at most one pair n,m (subtract any two gives a nontrivial multiplicative relation), so exceptional R=0 excluded for all large pairs. Thus common imaginary field with high aligned overlap and closely matched log heights is impossible whenever lower ratio on RHS exceeds actual log gap, regardless of square-owner status. This is a concrete exclusion for common fields, not assertion of general separate fields for independent bases.

For shared opposite-orientation primes S_- define G_- analogously. Replace difference by s_2 α_1+s_1 barα_2=S positive rational, giving divisibility ≥D_cap G_-/2, including the same factor2 at shared even base. Hence
   G_-√d ≪ √(a^n)+√(b^m)
always. The same weaker upper bound for G_+ follows from (*) or directly S≥|R| when R≠0. At least one of G_+,G_-≥sqrt(gcd(a^n,b^m)); for independent bases and all sufficiently large pairs this yields a universal common-field overlap restriction
   d·gcd(a^n,b^m) ≪ max(a^n,b^m).
When base radicals disjoint this is uninformative; no unsupported field separation for that case.

All these identities concern actual parity kernels of exact negative powers. Separation for dyadic and odd prime-power shifts is unconditional; for multi-prime odd bases orientation caveat as stated. Cross-base overlap inequality exact up to fixed constants, no generic squarefree-infinitude implication.