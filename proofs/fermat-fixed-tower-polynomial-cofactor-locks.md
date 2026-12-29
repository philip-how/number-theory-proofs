# Actual square-owner polynomial-cofactor locks in fixed shifted powers and primitive towers

AI-assisted partial result, 29 December 2026. This is a direct restriction on the actual square owner together with its cofactor on genuine fixed p-power primitive towers, including B=2 where the separate Aurifeuillian limbs are unavailable. Sections 4–5 extend the restrictions to all moving low-degree polynomial locks and every fixed shifted-power family, with the stated qualified effective dependency for coefficient-height bounds. The main polynomial-lock theorem uses only classical Siegel and Riemann–Hurwitz. An explicitly labeled stronger moving-affine result uses a separately named, independently kernel-checked effective Mordell theorem. Neither excludes arbitrary simple companions.

## 1. A componentwise genus bound for separated polynomial curves

Let F,G∈Q[T] be nonconstant polynomials with degrees n,m respectively, F separable. Suppose G has a root y₀ of multiplicity u≥2 (possibly algebraic). Consider any irreducible factor H(X,Y)∈C[X,Y] of F(X)−G(Y), and the smooth projective normalization C of H=0 over C.

There is no vertical or horizontal component: F and G are both nonconstant, so a factor depending only on one coordinate would force the opposite nonconstant polynomial to become constant along its zero. The leading coefficient of H in X is a nonzero constant, because the product over all factors is the constant leading coefficient of F. Therefore H(X,y₀) is a polynomial of degree d_x=deg_X H, divides F(X), and has exactly d_x simple roots. At every resulting point (x₀,y₀), the entire affine curve F(X)−G(Y)=0 is smooth (F'(x₀)≠0), and only this component passes through the point. With local parameter Y−y₀, we have X−x₀ of exact order u. Thus projection to X has ramification index u at each of these d_x points, even on the normalization.

Let d_y=deg_Y H. The projections X,Y:C→P¹ have degrees d_y,d_x respectively by function-field extension degrees. The identity F(X)=G(Y) as functions implies equality of the degrees of their pole divisors:
    n d_y = m d_x.
Riemann–Hurwitz for X:C→P¹ gives
    2g(C)−2 ≥ −2d_y + (u−1)d_x
              = d_y[(u−1)n/m−2].
Hence if (u−1)n>2m, every component has genus at least 2.

All factors are defined over a finite extension of Q (factor in the algebraic closure, then embed into C). Since each normalization has genus≥2 and the affine coordinates give nonconstant functions, classical Siegel finiteness of integral points on affine curves applies over that finite field to each component, with its nonsingular model and the finite set of poles of X,Y removed. Affine singular points are finite and contribute only finitely many integer pairs. Thus F(x)=G(y) has **finitely many integer pairs** under the displayed degree/multiplicity condition. We do not assume absolute irreducibility of the separated curve, nor invoke an effective version of Siegel here.

## 2. Actual tower and limb cofactor lock exclusion

Fix any even B≥2, odd d>1, actual p of rank N=2d in base B, and k→∞. As established in the [fixed-tower profile theorem](fermat-fixed-tower-two-prime-profile-exclusion.md),
    F(X)=Φ_(Np)(X), X=B^(p^(k−1)), F(X)=p A_k,
where A_k is exactly the native primitive part, p inherited at valuation one, and F monic separable degree n=φ(Np)≥12. Thus any actual prime-square owner q²|A_k, with normalized cofactor C=A_k/q² (no other shape assumed), gives an exact equation
    F(X)=p q² C.
For every fixed rational polynomial P(T) of degree m₀ with
    2(m₀+2)< n,
there are at most finitely many such k where C=P(q) (positive integral cofactor). Indeed take G(Y)=p Y² P(Y), degree m=m₀+2, with Y=0 a root of multiplicity≥2. By §1, F(X)=G(Y) has finitely many integer points. This includes a fixed affine cofactor P(q) and also polynomials with many terms of bounded degree; in particular if A_k=q² s with s a distinct simple prime, then s cannot be a fixed rational polynomial of q of degree <n/2−2 along infinitely many levels.

Conversely, for the profile A_k=q² s and any fixed rational polynomial P(T) of degree m₀ with a root (in C) and 2(2m₀+1)<n, the relation q=P(s) is impossible along infinitely many levels: take G(Y)=p Y P(Y)², with multiplicity≥2 at any root of P, and apply §1. In either direction a fixed rational function replacing P is no more general if it takes integer values for unbounded integer q or s: divide it over Q into polynomial part and proper remainder; the polynomial has fixed denominator, while a nonzero proper remainder tends to zero and cannot land in the integer lattice for large arguments. So eventual integral values force the proper remainder to vanish identically.

The same reasoning applies to each normalized B=4 Aurifeuillian limb: by the prior theorem it is F_{ξ,±}(X_k)/p^ε with X_k=2^((p^(k−1)−1)/2), a finite family of fixed separable integer polynomials of degree n=2φ(dp)≥12, ε∈{0,1}. Replace p by p^ε in G. If the actual isolated square produces minimal bad profile q² s_1 in its own limb and s_2 alone in the opposite limb, this excludes s_1=P(q) for any fixed rational polynomial P of degree <n/2−2, and similarly the reverse polynomial relation. The opposite simple factor need not satisfy these locks; no inference is made about it.

For affine s=(U q+W)/V with fixed integers U,V>0 and W integer, native q,s both ≡1 modNp^k (or 4d p^k in base2 for B=4). Reducing the exact identity V s=U q+W gives V−U−W divisible by Np^k, so W=V−U for every sufficiently late occurrence. Thus every fixed affine relation that could occur indefinitely is in fact a fixed rational ratio of native residual indices,
    (s−1)/(q−1)=U/V.
If U=V, q=s, inconsistent with distinct owner and simple companion. Every other fixed rational ratio is excluded by the classical theorem above; the normalized residual-index ratios must leave every finite set. (The theorem similarly applies to polynomial P(1)=1, the only fixed polynomial locks not already excluded by exact native congruences after clearing denominators.)

## 3. Named effective strengthening for moving affine coefficients only

This section invokes a recent separate strong theorem rather than classical ineffective Siegel. The precise statement mordell_effective in src/Theorems/Mordell.lean, Luke Sernau standard-form rewriting of Alpöge–Anonymous–Claude, commit 6b1a33c1a329, is displayed and independently kernel-checked on [Andrew Sutherland's verification page](https://math.mit.edu/~drew/abc-lean/) (lines 1254–1270, with all 287 comparator results reported accepted). It bounds each coordinate's absolute logarithmic height of a K-point on a geometrically irreducible plane curve of fixed degree Δ and coefficient height H, with geometric genus≥2, by
    (15Δ)^(2·10^8)·(H+log(rootDiscr K))
           +(15Δ(1+log[K:Q]))^(10^15).
The page notes the agreement of formal definitions with standard definitions is a separate matter. We use precisely the displayed statement with the ordinary characteristic-zero plane-curve genus and heights, and do not claim a formalization of the present deduction. In K=Q the discriminant term is zero; the coefficient-height dependence is uniform as the plane curve varies.

Suppose the actual isolated square and simple cofactor satisfy V s=U q+W, with arbitrary integer coefficients U,V>0, W≠0 (possibly moving with k), and gcd(q,s)=1 because distinct primes. Then
    V F(X)=a Y²(UY+W),   Y=q,
where a=p for the full tower or a=p^ε for a limb. This cubic in Y is geometrically irreducible over C(X): a reducible cubic has a rational root R(X); because the leading coefficient is a nonzero constant, the integrally closed ring C[X] forces R(X) to be polynomial. It must be nonconstant and would express separable V F(X) as a square of that nonconstant polynomial times another polynomial, impossible. Gauss's lemma then gives absolute irreducibility as a plane curve. Section 1 shows its geometric genus≥2, uniformly, since n>6.

Let H_aff=max(2,U,V,|W|). The total degree Δ of the plane curve is max(n,3)=n, fixed; its coefficients are V times coefficients of F or aU,aW, so H≤log H_aff+O_{F,a}(1). Applying the displayed checked theorem over Q to the actual integer point (X,q) shows
    log X ≤ C_n log H_aff + O_{F,a,n}(1),
    C_n=(15n)^(2·10^8).
Hence H_aff ≫_{F,a} X^(1/C_n) for any such moving affine relation. This is stronger than the classical finite-menu exclusion but depends on the explicitly named effective theorem. In the special exact residual-index ratio s−1=(U/V)(q−1) in lowest terms, W=V−U and H_aff=max(2,U,V); the rational ratio height must grow as a fixed positive power of X, however tiny. In particular for the fixed p-power tower, no such ratios can have height exp(o(p^(k−1))). The theorem also excludes any affine relation with coefficients polynomial in the row exponent p^k, since their logarithmic heights are O(k) whereas log X is exponential in k.

If U=V and W=0, the primes coincide, which is excluded. If W=0 with U≠V, the same absolute irreducibility argument works for the cubic Y³ (or one can use coprime primes directly); no special zero intercept exception is needed. Section 4 supplies the additional componentwise height argument for moving higher-degree polynomial locks.

An arbitrary cofactor can have a high-complexity polynomial or no such relation at all; this does not exclude unrestricted isolated square owners or establish fixed-shift squarefree infinitude.

## 4. Named effective componentwise extension to every moving low-degree polynomial lock

The same independently checked effective Mordell theorem used in §3 also allows varying rational polynomial G without requiring the whole separated polynomial to be geometrically irreducible. Suppose F∈Z[T] fixed and separable of degree n, G∈Q[T] has degree at most m₀ fixed and has a root of multiplicity u≥2 satisfying (u−1)n>2 deg G. Write G(T)=Q(T)/D with Q∈Z[T], D≥1, chosen primitive across D and the coefficients of Q. Put H_G=max(2,D,||Q||_∞). At an actual integer solution (X,Y) with X sufficiently large, F'(X)≠0, so the point is smooth on the entire curve F(X)−G(Y)=0 and belongs to a unique absolutely irreducible component. Galois automorphisms fix the rational point and permute components; uniqueness implies that component is invariant, hence its equation H(X,Y)=0 can be chosen primitive in Z[X,Y] (e.g. normalize its constant nonzero leading X coefficient to one, giving all coefficients rational, then clear denominators and content). It is geometrically irreducible over Q. Section 1 gives geometric genus≥2 for every such component.

We need uniform height control for the moving component. By Gauss's lemma its primitive polynomial H divides the integer polynomial R=D F(X)−Q(Y) in Z[X,Y]. Both factors have deg_X≤n and deg_Y≤m₀. The Kronecker substitution X=T,Y=T^(n+1) is injective on their monomial supports (because 0≤deg_X≤n), and preserves every coefficient, as it also does for R. The univariate integer H(T,T^(n+1)) divides R(T,T^(n+1)), whose degree is at most L=max(n,(n+1)m₀), fixed. The classical elementary Mahler-measure bounds for a nonzero integer polynomial A, M(A)≥1 and ||A||_∞≤2^deg A M(A), multiplicativity of M, and Jensen/Cauchy–Schwarz M(A)≤||A||₂, therefore give

    ||H||_∞ ≤ 2^L sqrt(L+1) ||R||_∞ ≪_{F,m₀} H_G.

In particular log coefficient heights of H are ≤log H_G+O_{F,m₀}(1), and total degree is at most δ=max(n,m₀) because H divides R. Apply exactly the checked mordell_effective statement from §3 over Q, now to H and the actual point (X,Y); all hypotheses are satisfied with constants independent of G. It yields

    log X ≤ (15δ)^(2·10^8) log H_G + O_{F,m₀}(1),
    H_G ≫_{F,m₀} X^(1/(15δ)^(2·10^8)).

This separately named effective strengthening applies to both directions of polynomial lock in §2, with bounded degrees satisfying its RH inequality. For C=P(q) of moving rational coefficients Q₀/D₀, the polynomial G(Y)=aY²P(Y) has H_G≪_a H_P, hence H_P grows as a positive power of X. For q=P(s) it is G(Y)=a Y P(Y)², with H_G≪_{a,m₀} H_P², again implying a fixed positive-power lower bound on H_P (possibly halved exponent). The finite set of fixed tower/limb F and inherited factors a causes no difficulty. In particular this excludes all such bounded-degree polynomial locks in the owner/companion values with coefficient heights growing only as powers of the actual native rank Np^k, since log X grows as p^(k−1), not as k. It also covers polynomial relations in normalized residual indices with coefficients of polynomial size in the native rank, after substituting numerical prime values q=1+(Np^k)t_q or s=1+(Np^k)t_s and clearing denominators (fixed degrees, only polynomial growth in the rank). No moving-number-field subspace theorem is used. The qualification about the named recent checked theorem and the identification of its formal genus and heights with the usual notions remains as in §3; the classical fixed-menu exclusion above is independent of this section.

## 5. Classical polynomial-lock exclusion for every fixed shifted-power family, not only towers

The same componentwise genus argument applies to arbitrary shifted-power rows and their actual cofactors. Fix B≥2 and nonzero integer c. For any fixed degree bound d₀ choose an integer L>2(d₀+2), and, on each of the finitely many exponent residue classes n=L t+i (0≤i<L), set
    X=B^t,   F_i(T)=B^i T^L+c.
Each fixed integer polynomial F_i is separable: its derivative vanishes only at zero and c≠0. Its degree is L. For every genuine square owner q (prime or composite) with q²|B^n+c, write the actual cofactor C=(B^n+c)/q² (positive for large n). If C=P(q) for any fixed rational polynomial P of degree at most d₀, the exact equation
    F_i(X)=q²P(q)
has only finitely many integer pairs X,q by §1, because the cofactor polynomial multiplied by Y² has degree ≤d₀+2 and a root of multiplicity≥2. This excludes every fixed finite menu of polynomial cofactor shapes, of arbitrary fixed degree, over ALL sufficiently large n. The owner is not assumed native, and the cofactor can have arbitrarily many prime factors. The rational-function version follows from the same division/remainder argument, unless q stays bounded; if q is bounded a fixed function of q makes C bounded, so B^n+c grows beyond it. In the reverse direction q=P(C) for fixed nonconstant P, choose L>2(2d₀+1); the equation is F_i(X)=C P(C)^2, with repeated root at a root of P, and again only finitely many n. For constant P giving fixed q in the reverse direction, no claim of exclusion is made (a fixed square divisor can recur in shifted-power rows).

**Named effective extension.** Apply §4 independently to the finitely many F_i, with fixed degree L. For moving rational polynomials P of degree at most d₀ with C=P(q) at actual shifted-power rows, their primitive common-coefficient height H_P satisfies
    log H_P ≥ (log B)/(L (15L)^(2·10^8)) · n − O_{B,c,L}(1).
Here X=B^t and t=(n−i)/L, while the moving separated polynomial Y²P(Y) has coefficient height H_P and degree <L/2. For moving reverse nonconstant q=P(C), use L>2(2d₀+1) and the same argument with C P(C)²; since its coefficient height is ≪_{d₀} H_P² the slope is halved. The named recent checked effective Mordell theorem and its interpretation qualification are exactly those in §§3–4; the fixed-menu theorem here uses only classical Siegel. In particular every genuine fixed-shift square owner (even B=2,+1) excludes any fixed-degree polynomial lock with coefficients of subexponential size in n, without assuming polynomial bound on q, prime cofactor, or any p-power tower. This is a direct owner-cofactor shape obstruction, not an unrestricted singleton exclusion.

The classical argument also excludes any fixed polynomial-parametric owner/cofactor model q=Q(t), C=R(t) with integer parameter t, fixed rational polynomials Q,R, Q nonconstant and R not identically zero (and q≥2,C>0 at the actual rows). Then G(T)=Q(T)^2 R(T) has a repeated complex root, since Q is nonconstant; pick L>2 deg G in the exponent residue decomposition. The same Siegel result gives only finitely many integer X,t, hence finitely many such n. This includes models not expressing either variable as a polynomial in the other. No claim about arbitrary fixed algebraic curve relations or Laurent parametrizations is made.
