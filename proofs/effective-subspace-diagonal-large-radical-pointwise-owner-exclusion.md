# Effective Subspace Theorem upgrades the diagonal determinant to growing-support pointwise exclusion

A named-theorem consequence strengthening the previous elementary determinant density estimates. The decisive feature is that the dimension and **list of available local forms** are fixed, even when the number of actual retained support primes grows arbitrarily. The checked explicit height threshold depends on the support only through its logarithmic radical mass. The output relation height depends on coefficient height, not support size or the margin parameter.

## 1. Exact named input

Use the Alpöge–Anonymous–Claude Effective Subspace Theorem, the exact target checked by Andrew V. Sutherland in his independent formal verification report (11-abc-roth-subspace-class-groups project). Primary verified statement:
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean
(lines 46–62 of the accessible source, namespace ExplicitBounds.SubspaceTheorem, exists_hyperplane_of_singleBound), with project verification page
https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html
The same theorem was previously used in the audited effective common-divisor/order estimates; we invoke it as named verified theorem, not independently rerunning Lean. The statement file alone is a target stub, not the proof file.

Over Q, dimension r≥2, list of R_f available rational linear forms L, independent selected frame at each included place infinity and finite set T, define normalized product of selected form values divided by local max vector norm as usual. Let H_log be the logarithmic projective height of the nonzero vector x, and h_L the maximum of the logarithmic projective heights of each coefficient vector preceded by 1 (the theorem's form height). For integer t≥0, if normalized product ≤ exp(−(r+1/(t+1))H_log) and

    B_t [1+h_L+Σ_(q∈T) log q] < H_log,
    B_t = 2^((16(r+R_f+1))^(3r+70) · 2^7 · (t+1)^6
                    · (floor(log2(2(t+1)))+1)^7),

then there is a nonzero rational relation y·x=0 with

    h(y) ≤ 4^r (r+1)^2 (1+h_L).

The discriminant term is zero over Q. The displayed degree factor 2^7 is the exact specialization of (number-field degree+1)^7. In particular for fixed r and R_f,

    log B_t = O_r,R_f((t+1)^6(1+log(t+1))^7),

and the output relation-height bound is INDEPENDENT of t and of T.

## 2. Pointwise fixed-form theorem with huge support radical

Fix b≥2, monic irreducible F∈Z[T] of positive fixed degree d and nonzero constant term. Let B=b^h and N=F(B)=A^e C>0, h→∞, A≥2,e≥2,C≥1. Use the diagonal polynomial determinant with the retained neighbors of A at offsets ±1 (or a fixed finite menu of depths and other fixed offsets), and of C at fixed nonzero signed offsets. All retained neighbor values are nonzero. Use the same effective retained mass M: within each menu assign a prime to one strongest valuation, across root/cofactor menus sum both at nonbase primes, at base primes use the larger of capped root-neighbor valuation and cofactor-neighbor valuation, omitting nonunit offsets as before. Write U for the product of all retained prime supports, now NOT bounded by a polynomial in h. Fix any 0≤γ0<1 and 0≤a<1/6. Assume

    log U ≤ h^γ0,
    M−log C ≥ h/(log h)^a.                            (1)

Then only finitely many such h exist. More generally the same proof works with any fixed positive constant multiplying either bound. If the gap is ≥η h with fixed η>0, the support allowance can even be log U ≤c_η h for a sufficiently small positive constant depending on the checked height-threshold constants, the fixed polynomial, base and offset menus.

Proof: use the vector x=(1,B,…,B^(d−1),PC,C), P=A^e, PC=N. Its logarithmic height H_log=log N+O(1)≍_F,b h and local finite max norms are exactly 1 (primitive integer vector). At infinity divide each of the r=d+2 form values by the max coordinate, obtaining normalized exponent −r H_log. Add the guaranteed base-prime valuation gain from replacing PC by B^d, lower monomials unchanged, and the retained gains from the previously displayed exact bases. At nonbase primes the possible forms are lower monomials, C, PC−d0^e C, C−a0; at base primes additionally the row B^d via PC−Σ lower coefficients and C−F(0)/d0^e (when retained unit offset). With fixed offsets d0=±1 and parity of e fixed, these are a SINGLE FINITE LIST of rational forms, independent of U and its number of prime factors. The local frames are independent exactly as in the determinant proof. Include in T all base and retained primes; the total log norm sum is O_b(1)+log U.

The normalized product is ≤ exp(−r H_log +log C−M+O_F(1)). Choose integer t with t+1 between sufficiently large fixed multiples of (log h)^a (for a=0 choose one sufficiently large fixed constant), so H_log/(t+1)≤[M−log C−O_F(1)] eventually. Thus the first theorem inequality holds. Since R_f,r fixed and a<1/6, log B_t=O((log h)^(6a)(loglog h)^7)=o(log h) (constant when a=0). Consequently B_t(1+h_L+log U+O(1))≤h^(γ0+o(1))<H_log for all sufficiently large h, with fixed h_L. In the alternative linear-gap case choose t fixed and c_η small enough. The verified theorem therefore produces a relation of uniformly bounded logarithmic height independent of h, U, e. Since rational projective vectors of bounded height form a finite set, finitely many fixed rational hyperplanes contain these actual rows. This is the stronger effective replacement for the classical fixed-support Subspace Theorem.

Convert each relation to A0(B)+V C=0, deg A0≤d. As previously, V=0 gives finitely many B; A0=0 alone impossible; if F∤A0, C divides the fixed nonzero resultant; and if F|A0 then P fixed. Hence either C ranges over a finite set or P ranges over a finite set.

For C fixed, bound e uniformly by the direct weighted real-log argument for the monic polynomial F: for large B,
    log F(B)=d h log b+O_F(b^(-h)),
with the difference nonzero because F(T)≠T^d and a nonzero fixed polynomial has finitely many zeros. Thus Λ=d h log b−e log A−log C is nonzero exponentially small. Apply the same weighted rational Matveev calculation as in the previous direct real logarithm theorem (replace n by d h, and fixed a=1): e≤C_F,b(1+log C)[1+log(1+log C)], uniformly. For each fixed C,e, F(b^h)=C A^e has finitely many rows by the previously pinned Siegel/S-unit argument (fixed degree≥2 genus≥1 except d=e=2, whose quadratic norm factorization gives a finite S-unit sum; d=1 fixed exponent factorization similarly). Thus bounded C contributes finitely many h.

For fixed P=A^e, root-neighbor mass is bounded. Then the effective cofactor-neighbor mass alone exceeds log C by ≥h/(log h)^a−O(1). Apply the very same checked theorem in dimension two to vector (1,C), with fixed list of coordinate forms and C−a translations, at retained primes. Its height log C≍h, normalized exponent ≤−2 log C+log C−M_C, and threshold again holds by (1) and the same choice of t after a fixed adjustment. Output relation bounded height, so C belongs to a finite set, incompatible with h→∞ when P fixed. This completes the pointwise claim without any assumption of a fixed finite support.

## 3. Moving offsets with sublinear coefficient heights, both factors large

There is an even simpler moving-coefficient version not requiring any fixed-C finiteness argument. Fix θ,γ0<1 and a<1/6. Allow bounded-cardinality menus of integer root offsets d_i and cofactor offsets a_i, possibly moving with h, provided

    log max(2,|a_i|,|d_i|^e) = O(h^θ)

uniformly (directories of fixed actual P-neighbor offsets simply use their own heights). Local unit/cap convention unchanged: for base root-neighbor use only offsets d_i unit at q; otherwise omit. If effective M meets (1), the very same list cardinality R_f is bounded by the menu sizes and d, though its coefficients move. Their h_L=O_F(h^θ): e-th powers or reciprocal e-th powers of offsets, and polynomial fixed constants, have that height. The threshold B_t(1+h_L+log U)=h^(max(θ,γ0)+o(1))<H_log still holds. The theorem output relation now has logarithmic height O(h^θ). Thus after clearing denominators (fixed dimension), A0,V coefficients have log absolute heights O(h^θ).

If V=0 and A0≠0, an actual root B=b^h of a rational polynomial of fixed degree and coefficient log height O(h^θ) is impossible for large h by the usual root height bound (after clearing denominators, if leading coefficient integer nonzero, |B|≤1+max |coeff|). If F∤A0, then C divides its nonzero resultant with F, log absolute size O_F(h^θ), so log C=O(h^θ). If F|A0, P is rational coefficient ratio and log P=O(h^θ). The degenerate cases are as before. Consequently if both log C and log P exceed h^β for a fixed β>θ, NO sufficiently large actual row can satisfy (1) and the moving-offset height constraints. This is a pointwise intermediate-factor exclusion with a growing, potentially very large retained support and sublinear moving offset heights, not a density statement. No claim is made when one factor's height is within the small relation height scale, or if offset menus are not of bounded size.

All invocations of the new explicit theorem are conditional on that named verified theorem being used as established. The diagonal form construction itself and resultant step are elementary exact identities. Arbitrary owners lacking the stated retained-neighbor mass are not excluded.

## 4. Growing cyclotomic degree at the effective theorem's logarithmic dimension scale

There is a further uniform pointwise version for F=Φ_D with moving D, d=φ(D)≤c0 loglog h/logloglog h, for fixed c0>0 satisfying

    3c0+6a<1,

where a≥0 is the exponent in the gap Δ=M−log C≥h/(log h)^a. Keep the fixed ±1 root-offset menu and fixed finite cofactor-offset menu, arbitrary e≥2 by parity, and log U≤h^γ0 for fixed γ0<1. In this growing-degree version assume both log P and log C are at least log h; then **no sufficiently large actual row** can meet the retained profile. Small-factor cases need not be handled uniformly here.

Indeed use the same vector and local forms. The dimension is r=d+2, and available list size R_f=O(d+1), since lower monomial coordinates are shared across all frames and only a bounded number of translations of PC,C are used. Even as D moves, the list height is O(d+1) because all coefficients of Φ_D have absolute size ≤2^d by the unit-circle root formula; offsets fixed and exponent parity gives bounded rational translation coefficients. The normalized height is H_log=log Φ_D(b^h)+O(1)=d h log b+O(1), uniformly D as before. Choose t=O_b(d (log h)^a+1) large enough that H_log/(t+1) is at most half the gap. Then the explicit threshold satisfies

    log B_t ≪ (C(d+1))^(3d+O(1)) (t+1)^6(1+log(t+1))^7
           ≤ (log h)^(3c0+6a+o(1)) = o(log h).

For bounded d the same final estimate follows directly. Hence B_t(1+h_L+log U+O(1))≤h^(γ0+o(1))<H_log, and the named theorem gives a relation of height
    h(y)≤4^(d+2)(d+3)^2(1+O(d))=exp(O(d+1))=(log h)^o(1).
Normalize rational relation coefficients to primitive integers; their maximum absolute logarithm is this height. Substitution of the cyclotomic polynomial to write A0(B)+VC=0 costs only O(d+log(d+1)) extra in coefficient-log size. Thus A0,V have log height exp(O(d+1)). A V=0 nonzero polynomial cannot vanish at B=b^h by the root bound; the zero-A0 case is impossible as before. If Φ_D|A0 then the relation fixes P as a rational coefficient ratio of log height exp(O(d+1))<log h. If coprime then C divides the nonzero resultant, whose log size is O(d·exp(O(d+1))+d²+d log d)=(log h)^o(1)<log h by its Sylvester determinant. Either contradicts the stated two factor lower bounds. This proves the pointwise growing-degree form without GRH or a density argument, using only the same named checked explicit theorem. It also applies when the gap and support are expressed at scale d h instead of h, since d=(log h)^o(1), after a fixed slack in the displayed inequality.
