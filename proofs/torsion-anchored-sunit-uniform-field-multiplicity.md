# Uniform bounded multiplicity of torsion-anchored S-unit abscissae in bounded-degree number fields

29 December 2026. AI-assisted proof note; no priority claim. Uses the classical uniform nondegenerate unit-equation theorem of Evertse–Schlickewei–Schmidt. It concerns bounded multiplicity of quadratic fields, not squarefree values themselves.

**Theorem.** Let E/F be a fixed short Weierstrass elliptic curve y²=x³+Ax+B over a number field F. Fix a finite place set S of F, a torsion point T≠O with finite abscissa a=x(T)∈F, and an integer D≥1. There is a constant C(E,F,T,S,D), independent of K, such that for every extension K/F of degree ≤D, at most C distinct u∈O_{F,S}^× have (a+u,y)∈E(K) for some y∈K. S-unit signs and numerator/denominator valuations are unrestricted. In particular this bounds the multiplicity of every fixed quadratic ordinate field among the rational torsion-anchored S-unit family of the [uniform division theorem](torsion-anchored-rational-sunit-uniform-division-fields.md).

We use the uniform bound in [Evertse, Schlickewei and Schmidt, Ann. Math. 155 (2002), 807–836, Theorem 1.1](https://annals.math.princeton.edu/2002/155-3/p04): for a multiplicative subgroup Γ of (L^×)^n of finite rank r and any nonzero coefficients, a linear equation of n terms equal to 1 has at most exp((6n)^(3n)(r+1)) nondegenerate solutions. In particular, given bound M on the rank of an S-unit group, a minimal nonempty vanishing sum of at most j nonzero S-units has uniformly bounded possible tuples of ratios to any designated term (divide by that term, use Γ the product of j−1 copies of the unit group and rank ≤(j−1)M). For a 2-term block the ratio is uniquely −1. All constants below can thus be made explicit; their numerical optimization is not claimed.

## 1. T has order d≥3

Let F_T=F(y(T)), a fixed extension of F of degree ≤2. Since dT=O, the degree-zero divisor d(T)−d(O) on E over F_T is principal: Pic^0(E)=E via the rational origin, and the rational divisor with zero Picard class admits a rational function over F_T by Riemann–Roch base change. Choose such f. As f is regular away from O, it lies in the affine coordinate ring F_T[x,y]/(y²−x³−Ax−B), and has the form
    f(P)=A_0(u)+y B_0(u),     u=x−a
with polynomials A_0,B_0 over F_T. The pole orders at O of polynomial x^j and y x^j are respectively 2j and 3+2j, so the two polynomial pieces cannot cancel their highest poles (opposite parity); hence deg A_0≤floor(d/2). Also A_0(0)≠0: at T, f(T)=0, while f(−T)≠0 because T≠−T and −T is not O; so 2A_0(0)=f(T)+f(−T)≠0.

The function f(P) f(−P) has divisor d((T)+(−T)−2(O)), which equals the divisor of (x−a)^d. Therefore
    f(P) f(−P)=c u^d,       c∈F_T^×.                       (1)
Enlarge S once to account for denominators of a,A,B, all coefficients of f, and all primes below the divisor of c and below the coefficients of 2A_0 when nonzero, so each such coefficient is an S-unit in F_T. This enlarged S depends only on fixed data. In L=K F_T, degree over Q at most 2D[F:Q], at places outside the lifted set S_L the coordinates x,y of P are integral (the cubic model is integral and y² integral), so f(P),f(−P) are integral. Their product (1) is a unit, hence both are S_L-units. Also f(P),f(−P) are finite nonzero because u is nonzero and P is affine. By Dirichlet's unit theorem the rank of this S_L-unit group is bounded as L varies: if the rational primes below S are S_rat and [L:Q]≤e, its rank is at most e−1+e|S_rat|. Fix a bound M for this rank.

Let U=f(P), V=f(−P) and write
    U+V−Σ_(j∈J) c_j u^j=0,   UV=c u^d,                  (2)
where c_j≠0 and J consists of the nonzero coefficient exponents of 2A_0; it contains 0 and is a subset of [0,floor(d/2)]. The total number of summands is at most floor(d/2)+3, and each is nonzero S_L-unit after the enlargement. Partition each vanishing sum into minimal vanishing blocks; there are only finitely many partitions of this fixed label set. For a fixed partition, if any block contains two different monomial label terms, the ratio of those terms is (c_i/c_j)u^(i−j). The uniform unit-equation theorem bounds the number of possible ratios (uniform in L for fixed L and partition), hence the number of u is bounded because the exponent i−j is nonzero and bounded.

If no block contains two distinct monomial terms, each monomial-containing block needs at least one of U,V; hence |J|≤2. There is always the constant monomial j=0.
- When J={0}, the three nonzero terms necessarily form one minimal block; dividing by c_0 bounds the possible pairs U,V by the theorem. Then their product in (2) fixes u^d, giving at most d choices of u for each pair.
- When J={0,j}, j>0, either some block includes both monomials, already treated, or the partition is exactly two blocks pairing one of U,V with c_0 and the other with c_j u^j. Then UV=c_0 c_j u^j, so (2) fixes u^(d−j)=c_0 c_j/c. Since j≤floor(d/2)<d, this gives a bounded number of choices as well.

This exhausts minimal partitions, including any U,V-only cancellation (if so the monomials must form another vanishing block, already covered). Thus the number of distinct u in K is bounded by a constant depending only on the fixed data and D, uniformly in K.

## 2. T has order two

Here y²=u(u²+αu+β), with β≠0 and α²−4β≠0 since the original cubic is squarefree. The fixed S-unit group O_(F,S)^× has only finitely many classes modulo squares. Split u into these classes so that on each one √u belongs to a fixed quadratic or trivial extension F' of F. In L=KF' put w=y/√u. Then
    w²=u²+αu+β.
Define U=2u+α+2w, V=2u+α−2w. They satisfy
    UV=α²−4β≠0,     U+V=4u+2α.                            (3)
Enlarge S for the coefficients and the nonzero product. Since w² integral outside S_L and hence w integral there, both U,V integral; product a unit implies both units. Again their rank in L is uniformly bounded, independently of K and of the finitely many F'.

If α=0, U/(4u)+V/(4u)=1 gives finitely many ratio pairs by ESS, whose product fixes u². If α≠0, partition the four terms U,V,−4u,−2α into minimal vanishing blocks. A single block or any block with the two monomials fixes the ratio proportional to u by ESS. If the two monomials are in separate blocks, they must pair with U and V respectively, then their product is 8αu; by (3) this fixes u. These are all possibilities (the two monomials cancelling together have u=−α/2 outright). Multiplying the resulting bound by the finite number of squareclasses proves the theorem at order two.

## 3. Direct application: all fixed shifted powers and all rational S-unit shifts

A particularly simple proof gives an explicit field-multiplicity bound for the squareclasses of u+c themselves, where c≠0 is any fixed rational number and u runs over the rational S-units, with u+c≠0. For a prescribed quadratic or trivial K suppose y²=u+c with y∈K. Split the finitely many classes of u∈Q^× modulo rational squares. On each class √u belongs to a fixed quadratic or trivial F', so L=K F' has degree≤4. Let S' consist of S, 2, and the rational primes supporting c. Both y and √u are integral outside S', and the product (y+√u)(y−√u)=c is a unit there. Consequently
    U=(y+√u)/(2√u),   V=(√u−y)/(2√u)
are S'_L-units satisfying U+V=1 and UV=−c/(4u). The rank bound is M≤3+4|S'|, and ESS with two variables gives at most exp(12^6(2M+1)) pairs (all nondegenerate). Each pair recovers exactly one u=−c/(4UV). There are at most 2^(|S|+1) rational squareclasses of S-units. This gives a uniform finite bound
    C(S,c) ≤ 2^(|S|+1) exp(12^6(7+8|S'|))
on distinct u per quadratic K. (The constant is very coarse.)

In particular for every fixed integer b≥2 and nonzero signed shift c, each squarefree kernel T of b^n+c occurs for at most C_{b,c} indices n, uniformly T. Here the squarefree kernel is the signed squarefree integer in the rational squareclass; for sufficiently large n it is positive. Thus every finite set of X distinct exponents with nonzero shifted value contains ≫_{b,c} X distinct squarefree kernels, an unconditional linear lower bound. The same statement for any finite family of fixed shifts or bases follows by summing their fixed multiplicity constants (counting each labelled input once).

The preceding general theorem gives this kind of bounded field multiplicity for all rational torsion-anchored S-unit abscissae, rather than only linear square equations. None implies that any specified kernel occurs infinitely often; on the contrary each individual kernel has bounded multiplicity. In particular it does not prove that a positive fraction or infinitely many of the shifted values are wholly squarefree, because their squarefree parts and removed square factors can both vary. No solution of Erdős #1102 is claimed. For context, [Banks and Shparlinski, arXiv:1602.06473, Theorem 1.1](https://arxiv.org/abs/1602.06473) study uniform multiplicity bounds for quadratic fields of general separable polynomial values at exponential arguments; the present bounded-multiplicity argument applies only to the special torsion-anchored and linear S-unit families specified here and is not a theorem for arbitrary polynomials.

## 4. Two independent exponential coordinates

The direct squareclass bound is uniform also in the shift when the shift itself belongs to a fixed rational S-unit group, after quotienting by the common multiplicative scale. Indeed if v,w are rational S-units and v+w≠0, then v+w=w(1+v/w). The possible squareclasses of w form a fixed finite set. For a prescribed squareclass T of v+w, the squareclass of 1+v/w ranges over at most this many prescribed classes. Section 3 with c=1 bounds the number of possible ratios v/w by a constant depending only on S. Without restricting the common scale, nothing is claimed about the number of pairs (v,w), since multiplication of both by a square leaves T unchanged.

For any fixed multiplicatively independent positive integers a,b>1 and fixed signs ε_1,ε_2, put v=ε_1 a^n, w=ε_2 b^m; the ratio map (n,m)→v/w is injective by multiplicative independence. Thus each prescribed signed squarefree kernel of ε_1 a^n+ε_2 b^m occurs at a uniformly bounded number of exponent pairs (with nonzero value), not just among a fixed row or column. Every finite collection of X distinct such pairs therefore has ≫_(a,b) X distinct kernels; in an H×H exponent grid, this is ≫_(a,b) H². No claim about wholly squarefree values or fixed-shift squarefree infinitude follows.

## 5. Every fixed higher power

The direct bound in §3 extends to every fixed integer k≥2 and every number field F. Fix c∈F^×, a finite place set S, and D≥1. For each extension K/F with [K:F]≤D, the number of u∈O_(F,S)^× for which y^k=u+c has a solution y∈K is bounded uniformly in K, by a constant depending only on F,S,c,k,D.

Proof: the finitely generated S-unit group has finitely many classes modulo kth powers. Fix one representative u_0 per class. On its class, choose z=u^(1/k) as z=u_0^(1/k)v when u=u_0 v^k; it belongs to a fixed extension F'=F(u_0^(1/k),ζ_k) and is an S-unit there, with ζ_k a primitive kth root of unity. Work in L=K F', a field of bounded degree over Q. Enlarge S once for the nonzero c and all ξ−1 for nontrivial kth roots of unity ξ (only fixed primes), and y is integral there since k v(y)=v(u+c)≥0 when y≠0 (the y=0 case is integral trivially). Thus the factors of
    ∏_(j=0)^(k−1)(y−ζ_k^j z)=c
are integral outside the lifted set and their product a unit there. Each factor is therefore a unit there. This remains valid if y=0: since c≠0, none of the factors vanishes. The two quotients
    U=(y−z)/((ζ_k−1)z),     V=(ζ_k z−y)/((ζ_k−1)z)
are S_L-units with U+V=1. Their multiplicative group rank is uniformly bounded, by Dirichlet's theorem and the fixed degree bound and rational prime support, independent of K. The product group of the two unit coordinates has rank at most twice this bounded rank; ESS gives a uniformly bounded number of pairs for each fixed L. Moreover
    y/z=1+(ζ_k−1)U,       u=c/((y/z)^k−1).
The denominator is nonzero by c≠0. Thus each pair determines u. Sum over the finitely many S-unit residue classes.

In particular for every prescribed rational class d∈Q^×/Q^(×k), the condition u+c∈d Q^(×k) implies the displayed equation over the field K=Q(d^(1/k)), of degree≤k and uniform degree bound. Thus each fixed kth-power kernel of b^n+c occurs at a uniformly bounded number of indices n for any fixed b≥2,c≠0,k≥2 (excluding zeros). Here one can choose the canonical representative with integer prime valuations in [0,k−1], retaining the sign for even k and taking positive sign for odd k. The same fixed bound per class holds for every fixed menu of bases and shifts by summing bounds.

As in §4, for two S-units v,w, the class of v+w=w(1+v/w) prescribes only finitely many possible classes of 1+v/w because the S-unit classes modulo kth powers form a fixed finite group. Hence each specified kth-power class allows only boundedly many distinct ratios v/w. For v=ε_1 a^n, w=ε_2 b^m with fixed multiplicatively independent positive bases a,b>1 and signs, the ratio map is injective, so every prescribed kth-power kernel occurs uniformly boundedly often among ALL exponent pairs. Each H×H exponent grid has ≫_(a,b,k) H² distinct kth-power kernels (excluding any zero). This statement for k=2 is §4; no kth-power-free value frequency follows.
