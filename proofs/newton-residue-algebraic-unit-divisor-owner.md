# Newton-residue obstruction for structured algebraic descriptions of actual divisor roots

**Scope:** AI-assisted mathematical deduction separately proof-checked. Uses the named EffectiveSubspace input; no priority or resolution of Erdős #1102 is claimed.

## Theorem

Let M→∞ through positive integers, H=log M. Let f_M∈Q[X] have uniformly bounded degree, simple nonzero roots, f_M(0)≠0, coefficients of affine height o(H), and nonzero integral f_M(M); a fixed f is allowed. Fix a nonempty finite set I of distinct nonnegative integers, with |I|≥2, independent of M. Suppose A is a positive integer and there exist rational units u=(u_1,…,u_k), k fixed, of heights O(H), all supported on a moving finite set S containing all primes of M, with log rad S=o(H), and a bounded Laurent-degree relation

    Σ_{i∈I} G_i(u) A^i=0,                                 (1)

where G_i are rational Laurent polynomials of coefficient heights o(H), each evaluated coefficient G_i(u) nonzero. Equivalently one can allow bounded rational-function coefficients of small height and nonzero evaluated denominators by clearing them. Assume A| |f_M(M)|; the proof in fact only needs the primes under consideration to divide f_M(M), not full divisibility.

At p dividing both A and f_M(M), write a=v_p(A), b=v_p(f_M(M)), positive integers. Define

    Δ_I(a,b)=min_{i≠j∈I} dist((i−j)a,b Z),
    w_I(a,b)=min(b, Δ_I(a,b)).

Under the same named EffectiveSubspace theorem as the [moving-support rational-expression proof](moving-support-repeated-divisor-bounded-rational-unit-expressions.md), necessarily

    W_I(A;f_M(M)) := Σ_{p | gcd(A,f_M(M))} w_I(a,b) log p=o(H).       (2)

The conclusion holds uniformly sequentially with moving f and relation coefficients. In the polynomial-sublinear or near-linear support/coeff regimes H^γ (γ<1) or H/(log H)^σ (σ>0), respectively, the [quantitative shrinking-margin argument](moving-support-rational-owner-loglog-height-gap.md) gives W_I < H/T eventually, for sufficiently small fixed δ>0 and T=(log_2 H)^δ or T=(log_3 H)^δ. Here the same fixed dimensions, degree bounds, finite index menu and unit height bound enter δ. No independent formal verification of the named EffectiveSubspace input is claimed.

### Genuine actual-owner specializations

* For I={0,r}, (1) covers A^r=P(u)/Q(u) of bounded rational Laurent degree and small coefficient heights, not merely the rational expression A itself. At primes of depth b=d a where d∤r, Δ_I(a,b)=a dist(r,d Z)≥a. Thus the sum of log p^a over all primes of exact integer depth ratio d∤r is o(H). For r odd and d=2, every exactly saturated square part of F with coprime remaining cofactor obeys log A=o(H) (if A consists only of that exact-depth sector). In particular a large actual prime p with p²∥f(M) cannot have its odd r-th power represented by bounded rational expressions in small-support units. The exact same affine-neighbor consequence holds for p^r: if p²∥f(M), log p≥ηH, and a_M p^r+b_M is a nonzero integer with a_M≠0 and sublinear-height integer coefficients, its log radical is ≫H in the sequential sense. For literal M=n! and fixed f=X+c the natural factorial support is small.
* If b=d a and the indices I are pairwise distinct modulo d, then w_I≥a. More generally for degree span D=max I−min I, if b≥(D+ε)a, then every nonzero difference (i−j)a has absolute value ≤Da, lies strictly inside (−b,b), and dist((i−j)a,bZ)≥min(a,b−Da)≥min(1,ε)a. Hence the total log mass of actual selected roots having valuation ratio above the degree span by a fixed margin is o(H), irrespective of coefficient structure. For a prime root p (a=1), exact owner depth b>D gives weight ≥1; for finite depth ratios with no index collisions modulo the reduced numerator b/gcd(a,b), the weight ≥gcd(a,b). These are exact depth congruence restrictions, not statements that actual owners admit such a relation.

## Proof

Assume a countersequence with W_I≥ηH or W_I≥H/T. Use the [moving-target support stripping theorem](moving-target-polynomial-rational-unit-divisor-overlap.md) for f_M(M): for any enlarged S containing all M-primes whose lograd still lies in the permitted scale, Σ_{p∈S} b log p=o(H), or <H/(4T). It applies to an integral moving polynomial value by using (1,M,…,M^d') and replacing the constant local frame form by f_M; the output relation height o(H) cannot vanish at integer M by the rational-root divisibility height lower bound. Since w_I≤b, the exterior nonresonance weight survives all bounded stages. If the target polynomial is constant, the conclusion holds trivially from its coefficient height.

Use the unit-torus coordinates of the preceding bounded rational-expression proof, initially with an extra unit M if necessary. After each dimension reduction the original M=β x^g remains a Laurent monomial in the reduced variables times a small-height rational constant; heights O(H) (or H polynomial(T)), at least one variable has height ≫H (or H/poly(T)) because M retains height H. The target polynomial in these coordinates is F=f_M(β x^g), simple modulo Laurent monomial units. Complete the primitive monomial direction to a unimodular basis, using the same bounded-degree/exponent and coefficient-height bookkeeping. The squarefree irreducible factors F_j of the corresponding one-variable pullback are separated outside S by pairwise nonzero resultants. Enlarge S by all needed scalar coefficients, resultants, denominator supports, and coordinate-change supports. They cost o(H), or stay within the quantitative coefficient/radical scales as before.

For each i∈I, substitute all coordinate changes into the original coefficient G_i. The evaluated coefficient remains nonzero; if using a common cleared denominator, it was nonzero at the original actual point and remains so. Multiply by a common Laurent monomial if needed to make ordinary polynomials, which is a unit outside S, so (1) holds unchanged. Factor out from each G_i every common irreducible factor of F, with its complete multiplicity. Denote the remaining polynomial U_i, coprime to F, and the multiplicities m_{ij}≥0. All moving coefficient heights after factorization and quotient remain small by the earlier bounded-degree estimates (polynomial(T) quantitative). For p outside enlarged S with b=v_p(F(x))>0, exactly one factor F_j carries the full b. Thus

    v_p(G_i(x)) = m_{ij} b + v_p(U_i(x)),

where the residual valuation is nonnegative after excluding coefficient denominators and every other stripped factor is a p-unit. The relevant baseline for the i-th nonzero term in (1) is B_i=i a+m_{ij}b. If Δ_I(a,b)>0, all these baselines are distinct, and every pair has gap at least Δ_I(a,b) by definition. Let i0 be the unique minimum. Were v_p(U_{i0}(x))<Δ_I(a,b), the i0 term would have strictly smaller valuation than every other nonzero term (all residual valuations nonnegative), impossible for a sum equal to zero over Q_p. Therefore

    min(v_p(F(x)), v_p(U_{i0}(x))) ≥ min(b,Δ_I(a,b))=w_I(a,b).

Assign each positive-weight exterior prime to this i0. At least one of the fixed |I| residual polynomials U_i gives total actual outside-S coprime gcd mass ≥η H/(2|I|) or ≥H/(2|I|T), using the support stripping bound above. Apply the earlier ideal-basis local-frame effective gcd extraction and small S-unit relation elimination to (F,U_i), adjusting only fixed margin constants. This lowers torus dimension while preserving all actual inputs, target value, A, the original relation (1), and the invariant W_I (in particular I does not change because original evaluated coefficients are nonzero). At every step the same finite-index pigeonhole and support-strip estimates remain valid. Eventually dimension zero contradicts the retained height H of M. In the quantitative case all degrees, exponents, factorization coefficients and number of local forms are controlled polynomially or exponentially in T exactly as previously; the constant |I| only alters fixed constants, and the finite descent's degree-growth complexity is independent of δ. This proves (2).

In the affine example set U=a_M p^r+b_M nonzero, P=(U−b_M)/a_M, unit height O(H) from p|f(M), and treat U and M as moving units. If lograd U=o(H), the support union stays small and the odd-power exact-square specialization contradicts log p≥ηH. The shrinking-margin neighbor analogues follow by the earlier support bookkeeping. The theorem intentionally permits resonant cases, for example A²=f(M) with I={0,2} and b=2a, where Δ=0 and the argument cannot give a contradiction. It cannot exclude a generic actual isolated prime square divisor with no low-complexity algebraic-unit description, and neither fixed-shift case of Erdős #1102 is settled.
