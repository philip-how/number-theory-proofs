# Pointwise factorial Thue/norm-form profiles in arbitrary fixed degree with small regulator

2 January 2027. AI-assisted partial theorem. Uses the already checked fixed-degree unit-lattice and Yu 1999 p-adic logarithm argument from the [diagonal pure-power note](factorial-diagonal-norm-rank-regulator-padic-boundary.md), now for general monic irreducible polynomials and homogeneous norm forms. New key is a trace argument ensuring that the selected high-precision branch cannot coincide exactly. No generic isolated prime-square owner exclusion.

## Statement

Fix integer d≥2 and coefficient-height bound B>0. At each n allow *any* monic irreducible f(X)∈Z[X] of degree d with coefficient height ≤n^B. Let θ be any one root, K=Q(θ), R_K its regulator (rank-zero convention R_K=1), and G(U,V)=Norm_K/Q(U−θ V)=V^d f(U/V), its integral homogeneous binary norm form. Also allow rational coefficients a≠0,b,C≠0 with numerator and denominator heights ≤n^B. Suppose uniformly
    (R_K+1)(R_K+log n) log n = o(n).
Then for every sufficiently large n there is no rational U with
    G(U,a n!+b)=C.                                       (1)
In particular it suffices that |disc K|≤n^(1−ε) for any fixed ε>0, by the same Louboutin residue bound and class number formula as in the diagonal norm note (R_K≪_d sqrt(|disc K|)(1+log |disc K|)^(d−1)). This is pointwise all large rows and simultaneous all such moving forms/coefficients; no cardinality restriction.

For any fixed c≠0,h≥1, A0>0, the same theorem excludes every actual erased-factor cofactor T=(n!+c)/Z^h, Z^h|(n!+c), Z≤n^A0, admitting G(U,aT+b)=C in the indicated regulator or field-discriminant sector. Homogeneity clears Z without changing the norm field. This covers general fixed-degree irreducible homogeneous norm forms, not merely diagonal perfect-power profiles.

## 1. Integral clearing and archimedean heights

Let F=n!, V=aF+b. Clear rational coefficients by multiplying U and V by a common positive integer M of polynomial height, and C by M^d. Such M exists even though U was not assumed polynomial denominator: the equation G(U,V)−C=0 is monic of degree d in U, with rational coefficients whose denominators divide a polynomial-height common integer D determined by denominators of a,b,C and d; the rational-root theorem after clearing coefficients implies the denominator of U divides D. Choose M clearing all denominators; homogeneity keeps G unchanged, and adjusted a,b,C integral of polynomial height. Thus assume a nonzero integer, b,C integers with C≠0, U integer, V=aF+b≠0 for large n.

Put α=U−θ V. It is an algebraic integer with exact nonzero norm C. Its conjugates have log absolute values O_d,B(n log n): all θ_i have absolute values X^O(1) by monic polynomial height. If |U| exceeded a sufficiently large polynomial multiple of |V|+|C|^(1/d), all factors |U−θ_i V| would exceed |U|/2 and their product could not be |C|. This yields arch upper bounds exp(O(n log n)), and the nonzero integer norm gives the same reciprocal lower bounds at each embedding.

As in the independently audited diagonal norm proof, use the rank-k logarithmic unit lattice of K (k=r_1+r_2−1, possibly zero) in the weighted trace-zero hyperplane, covolume ≍_d R_K. Choose k independent unit logs v_i by successive minima so ∏ max(1,h(ε_i))≪_d R_K+1 and Σ||v_i||≪_d R_K+1 (fixed-degree non-torsion unit height floor from Northcott and Kronecker; basis determinant ≥full-lattice covolume since the independent vectors generate a sublattice). Round the real coefficients of the arch trace-zero vector of α in this basis to integers m_i. Then
   α=γ ∏ ε_i^m_i,
with γ integral of absolute norm |C|, height O_d(R_K+log n+1), and all |m_i|≤n^O_d,B(1) under the regulator hypothesis by fixed-dimensional matrix adjugate bound. None of this requires a universal small generator of a principal ideal. For rank-zero fields simply take γ=α: subtraction of the mean log |C|/d leaves zero trace-zero vector, so its height is O(log n) directly.

## 2. Exact high-precision comparison and the trace noncoincidence argument

Work in a compositum of K, the splitting field of G(Y,b)−C, and Q(ζ_3), of degree bounded solely in terms of fixed d (≤2d·d!). At a chosen place over2, normalized rational v2, the actual relation G(U,V)=C implies
   G(U,b)−C ≡0 mod F
in rational integers, since V=b+aF and G has integral coefficients. If this nonzero expression has high valuation, factor the monic G(Y,b)−C over the compositum to choose a root U0 with
   v2(U−U0) ≥ v2(F)/d ≥ n/d−O(log n).
If G(U,b)−C is exactly zero, choose U0=U (same high bound interpreted as infinity). This handles multiple roots without derivative assumptions. Each possible U0 is an algebraic integer of polynomial height because b,C and f coefficients are polynomial-height integers and degree fixed.

Define β=U0−θ b. It is nonzero: if U0=θ b then G(U0,b)=0 (homogeneous identity, including b=0), whereas its defining relation gives C≠0. Its logarithmic height is O(log n), and v2 β is O(log n) by finite-degree integral norm bound. We have
   v2(α−β) = v2(U−U0−θ aF) ≥ n/d−O(log n),
as θ integral and a nonzero integer.

Crucial noncoincidence: α cannot equal β. If it did, U0=U−θ aF. Since aF≠0 rational and θ has degree d, U0 has degree d and its monic minimal polynomial is exactly G(Y,b)−C (same degree d and U0 a root). Trace comparison gives
   d U − aF Tr_K θ = Tr U0 = b Tr_K θ,
since the coefficient of Y^(d−1) in G(Y,b) is b times the corresponding coefficient of f. Hence U=V Tr_K θ/d and α=V(Tr_K θ/d−θ). The bracket is nonzero because θ irrational; multiplying by d gives a nonzero algebraic integer. Therefore its nonzero absolute norm is at least d^(-d). It follows
   |C|=|N α| ≥ (|V|/d)^d,
impossible for large n because |C| polynomial while |V|≥F−n^O(1). Thus the high-precision difference is nonzero. No assumption on Galois group or on separability of the comparison polynomial G(Y,b)−C is needed (the minpoly reasoning itself shows separability if equality held).

In particular
   v2((γ/β)∏ ε_i^m_i −1)=v2(α/β−1)≥n/d−O(log n).
The target ratio γ/β is a dyadic unit (η-unit product, high relative precision) and has height O_d(R_K+log n+1). All unit factors are local units.

## 3. Apply Yu and transfer to actual cofactors

Apply the same primary Yu theorem as in the diagonal norm proof, Acta Arith. 89 (1999) 337–378, Theorem 1 and introductory consequence (DOI https://doi.org/10.4064/AA-89-4-337-378). Our field contains ζ3, local place is above 2, all factors are units there, the exponent bound is n^O(1), the product minus1 is nonzero by §2, and degree/log number of factors are fixed. Thus its valuation is at most
   O_d,B( (R_K+1)(R_K+log n+1)log n ) = o(n),
using the successive-minima product height bound and last factor γ/β. This contradicts the actual high depth. No multiplicative-independence hypothesis is needed in the chosen Yu theorem. Rank-zero case is included by applying the one-factor version or directly bounding the nonzero ratio's height.

For actual T=(F+c)/Z^h, multiply the claimed equation G(U,aT+b)=C by Z^(hd), using homogeneity:
   G(Z^h U, aF+ac+b Z^h)=C Z^(hd).
All transformed rational coefficients retain fixed polynomial height bounds for Z≤n^A0; the form G and its number field/regulator are unchanged. Apply (1) to exclude this on every large actual row. No claim this profile must hold for an arbitrary prime-square owner.

## 4. Quantitative norm-gap variant

Under R_K² log n=o(n), for integer U and rational a,b of polynomial height, the same proof gives an additive norm height lower bound if C=G(U,aF+b)≠0 is allowed to vary:
   h(C) ≥ c_d n/((R_K+1)log n) − O_{d,B}(log n).
Use t=1+h(C)+B' log n with B' sufficiently large fixed to absorb coefficient clearing. If t is already greater than a small fixed multiple of n/((R_K+1)log n), assertion follows. Otherwise t=o(n), integral clearing produces logheight O_d(t); the arch height of α stays O(n log n) and its balanced generator has hγ=O_d(R_K+t). Comparison β has hβ=O_d(t) and v2≤O_d(t). Noncoincidence trace contradiction remains valid because |C|≤exp(O(t)) is far below (|V|/d)^d. Thus lower local depth n/d−O(t) contradicts Yu upper O((R_K+1)(R_K+t)log n) when the contrary constant is sufficiently small. The gap transfers to genuine polynomial-height cofactors by multiplying C by Z^(hd), losing only O(log n) in rational height. No new analytic inputs beyond the cited fixed-degree regulator and p-adic estimates.

These pointwise norm-profile exclusions do not furnish a homogeneous norm equation with bounded norm and small regulator for every actual p² owner. In particular the natural field from an arbitrary squarefree cofactor may have huge discriminant/regulator, and that generic sector remains open.
