# Pointwise diagonal prime-power boundary profiles via regulator balancing and Yu's p-adic logs

2 January 2027. Extends the former rank-one quadratic square proof to arbitrary fixed odd prime powers in the diagonal (translated pure-power) degree-r boundary. The proof uses two explicitly named unconditional primary results (Yu 1999 and Louboutin 2001) plus fixed-r unit lattice geometry. This is not an exclusion of generic isolated exterior p² owners.

## Statement

Fix odd prime r, B>0, ε>0. Let F=n!, with arbitrary moving rational coefficients A>0, a>0, b,C≠0 of numerator and denominator heights ≤n^B (b may also be zero; only C≠0 required). Write D for the positive rational r-free representative of A (positive integer exponents in 0,…,r−1, including reduced negative valuations). If D=1, the equation below is elementary impossible. If D>1, suppose its radical satisfies
   rad(D) ≤ n^(1/(r−1)−ε).
Then, for all sufficiently large n uniformly over these coefficients, there is no rational U with
   U^r = A(a n!+b)^r+C.                                    (1)
More generally it suffices that the regulator R of K=Q(D^(1/r)) satisfy
   (R+1)(R+log n) log n = o(n)
uniformly; in particular R=o(sqrt(n/log n)). If C=0 the only rational-root case is the obvious A rational rth power (for large n, a n!+b nonzero). The same theorem holds for arbitrary actual cofactors T=(n!+c)/Z^h, with fixed h≥1,c≠0, integer erased base Z≤n^A0: no A(aT+b)^r+C exact rational rth power under the same squareclass/radical or regulator condition, unless C=0 and A rpower. Constants/height exponents may be adjusted for the fixed substitution. The full polynomial coefficient menu needs no cardinality restriction.

## 1. Integral clearing and field discriminant/regulator

Absorb the rational rth-power factor in A=D q^r into a,b, with q>0 rational polynomial height (canonical D also polynomial height up to a fixed power). Clear all rational coefficient denominators by multiplying the equation by a suitable integer rth power; the denominator of U is polynomial bounded because U^r itself has polynomial denominator as a polynomial in integer F. Explicitly choose an integer M of polynomial size clearing the transformed linear coefficients and C (e.g. lcm), so (MU)^r=D(Ma F+Mb)^r+M^r C integral with integer root; rename U,a,b,C, and A=D. The assumptions on the leading canonical class are invariant. We can suppose integral positive A, a (aF+b>0 for all large n), integral b,C, and integer U positive eventually (r odd). If A is rpower, (A^(1/r)(aF+b))^r differs from U^r by nonzero polynomial C, impossible by adjacent large positive rth-power gaps. Thus A=D is nontrivial r-free integer. The polynomial X^r−D is irreducible: some rational prime q has v_q(D) in {1,…,r−1}, and the Newton polygon over Q_q has slope −v_q(D)/r coprime denominator r, forcing every monic local factor degree divisible by r. K=Q(θ), θ=D^(1/r)>0 real, has degree r and signature (1,(r−1)/2).

The field discriminant is bounded
   |disc K| ≤ C_r rad(D)^(r−1).
Indeed polynomial discriminant of X^r−D divides r^r D^(r−1) up to sign, hence unramified outside r D. At q|D, q≠r, the degree-r local extension is totally ramified by the same Newton argument, and tame since q≠r, so discriminant exponent exactly r−1. At q=r use the polynomial discriminant bound and v_r(D)≤r−1 to get exponent at most r+(r−1)^2, fixed. This proves the uniform bound by the radical, not representative D.

Use the class number formula and Louboutin, Explicit upper bounds for residues of Dedekind zeta functions ... (Canadian J. Math. 2001, Theorem 1(1), primary https://doi.org/10.4153/CJM-2001-045-5), whose bound for a number field of degree r is κ_K=Res ζ_K(1) ≤ (e log |disc K|/(2(r−1)))^(r−1). Since class number≥1, fixed signature and fixed roots-of-unity order (indeed real embedding gives only ±1), this gives
   R ≪_r sqrt(|disc K|) (1+log|disc K|)^(r−1)
     ≪_r rad(D)^((r−1)/2) (1+log D)^(r−1).
In the stated leading radical range R≪ n^((1−(r−1)ε)/2) log^(r−1)n; hence (R+1)(R+log n)log n=o(n). For the more general regulator version use that condition directly.

## 2. Norm C, independent small-unit bank and balanced generator

Put W=aF+b and α=U−θ W. Then α is a nonzero algebraic integer of exact norm C because r odd and (1) is the pure-binomial norm identity. All conjugates of α have log absolute values O_r,B(n log n): arch upper bound O(U+|θ W|) from polynomial coefficients and n!, and lower bound from nonzero integer norm C and the other upper bounds.

The unit rank is k=(r−1)/2. In the logarithmic embedding with complex places weighted by 2, the unit log lattice has rank k in the trace-zero hyperplane, covolume ≍_r R. By Minkowski's second theorem for successive minima of the ordinary Euclidean ball, choose k linearly independent unit log vectors v_i of norms equal to successive minima (or bounded fixed multiples), with product of norms ≪_r R. The units ε_i realizing these vectors need not generate the full unit group; their lattice still spans the full real hyperplane. For any non-torsion algebraic unit of degree ≤r, its height is bounded below by a positive c_r by Northcott/Kronecker; the log vector norm is comparable to its height in fixed degree. Consequently every ||v_i||≥c'_r, and
   ∏_(i=1)^k max(1,h(ε_i)) ≪_r R+1,
   Σ_i ||v_i|| ≪_r R+1.
The determinant of these independent log vectors (relative to a fixed orthonormal hyperplane basis) is at least the covolume of the full lattice, ≍_r R. This is because their subgroup is an integer-index sublattice; in particular R is bounded below absolutely in fixed degree by the same successive minima product estimate and lower unit heights.

The arch log vector of α minus the weighted mean corresponding to |C|^(1/r) has coordinate sum zero. Express it in the real basis v_i and round coefficients to integers m_i. Define
   γ=α ∏ ε_i^(−m_i),    α=γ ∏ ε_i^m_i.
This is an integral generator of the actual norm ideal, with absolute norm |C| (unit signs do not matter). Its embedding log vector is bounded by O_r(log(2|C|)+Σ||v_i||), hence
   h(γ) ≪_r R+log n+1.
The integer exponents have n^O_r,B(1) magnitudes under the regulator criterion. Indeed the initial trace-zero vector has length O(n log n), while the matrix entries v_i are O_r(R+1) and its determinant ≫_r R; the fixed-size adjugate bound controls each real coefficient by O_r((R+1)^k n log n), enough since R=O(√n). This balancing argument uses actual α and elementary lattice geometry, not a hypothetical uniform small principal-ideal generator.

## 3. A genuinely forced high dyadic approximation

Adjoin to K the roots of X^r−(A b^r+C) and also ζ_3 (if needed for the named p-adic estimate); total compositum degree bounded solely in terms of fixed r, for example ≤2r²(r−1). Work at any place over2, rational normalized valuation v2. Choose a root U0 of X^r=A b^r+C with high precision relative to U. This follows from the exact difference
   U^r−(A b^r+C) = A[(aF+b)^r−b^r],
which is nonzero for large n, divisible by F=n!, so has valuation at least n−O(log n). All r candidate U0 (including multiplicities if A b^r+C=0) are algebraic integers. Factor the difference over this compositum; at least one branch U0 has v2(U−U0)≥n/r−O(log n). Put β=U0−θ b. It is nonzero, since β=0 would imply U0^r=A b^r and thus C=0. Its logarithmic height is O_r,B(log n) by polynomial height of the coefficients and root heights.

Now
   α−β = U−U0−θ aF
also has v2≥n/r−O(log n). It is nonzero: otherwise U0=U−θ aF, whose rth power cannot be rational because K has basis 1,θ,...,θ^(r−1); the coefficient of θ in the binomial expansion is −r U^(r−1)aF≠0 (terms of degree r merely contribute the constant). But U0^r is rational by definition, contradiction. This argument includes b=0 and A b^r+C=0; no distinct-root derivative assumption is needed.

As γ is integral of absolute norm |C|, its valuation at our chosen dyadic place is between 0 and O(log n) (pass from K to the compositum with rational normalization). Hence with β nonzero,
   v2( (γ/β) ∏ ε_i^m_i −1 )
       = v2(α/β−1) ≥ n/r−O(log n).                         (2)
Here v2 β is O(log n) directly from its height and nonzero algebraicity (or norm bound); since α is integral and α−β has large depth, it indeed has bounded nonnegative valuation as expected. All ε_i are global units, and γ/β is a local dyadic unit by the high precision (2).

## 4. Yu multilog bound, including multiplicatively dependent parameters

Use Kunrui Yu, p-adic logarithmic forms and group varieties II, Acta Arith. 89 (1999) 337–378, Theorem 1 and explicit introductory consequence (primary DOI https://doi.org/10.4064/AA-89-4-337-378; primary paper text Eqs. (1.2),(1.8),(1.9)). For fixed number of logarithms s, fixed bound on the compositum degree, and fixed local prime p=2, requiring ζ_3 in that compositum (adjoined above), Yu's bound for nonzero Ξ=∏ η_i^b_i−1 with all η_i local p-units gives
   v2 Ξ ≪ ∏_i max(1,h(η_i)) · log(max(3,|b_1|,…,|b_s|)).
The explicit introductory bound uses floors max(h(η_i),log 2), local residual degree/ramification bounded by the compositum degree, and B≥max |b_i|,3. It does not require multiplicative independence in Theorem 1 (later central special-case theorem does, but not this consequence). The normalized rational v2 is the prime-ideal valuation divided by the ramification index, another bounded factor. Terms equal to 1 or with zero exponent may be dropped.

Apply with η_i=ε_i, b_i=m_i for k units and last η_{k+1}=γ/β, exponent1. They satisfy local-unit hypothesis by §3, the product is not1 by the nonzero α−β, all lie in fixed bounded-degree compositum containing ζ3, and exponents polynomial bounded in n by §2. The product heights satisfy
   ∏ max(1,h(η_i)) ≪_r (R+1)(R+log n+1),
since the product small unit-height bound is O(R+1) and h(γ/β)≤hγ+hβ. Thus Yu gives v2 Ξ ≪_r,B (R+1)(R+log n+1) log n=o(n), contradicting (2).

This completes the pointwise profile theorem, with no separate dependence/independence case work.

## 5. Literal erased-cofactor transfer

For T=(F+c)/Z^h and equation U^r=A(aT+b)^r+C, multiply by Z^(hr):
  (Z^h U)^r = A(a F + ac+b Z^h)^r + C Z^(hr).
The transformed linear coefficients, constant, and leading rational class A satisfy the same uniform polynomial bounds (adjust B) for all Z≤n^A0. Clearing denominators as in §1 preserves leading canonical r-free D and its radical. A remains positive and a nonzero, and C remains nonzero. Thus the theorem applies on every sufficiently large actual row, independent of whether the erased base Z is prime, composite, or smooth, and independent of owner height within any fixed polynomial bound.

The result extends the degree-r boundary for these translated pure-power plus constant profiles. It does not rule out arbitrary degree-r polynomials with several lower terms: then Norm(U−θ F) generally has enormous height rather than the small C exploited here. It does not imply an arbitrary actual squareowner cofactor satisfies this special profile. No priority claim.

## 6. Quantitative additive gap at the regulator boundary

The proof gives a height lower bound for a nonzero error C even if C is not assumed polynomial-height. Fix r and let the rational coefficient heights of A>0,a>0,b be ≤n^B as before; U rational arbitrary. Let C=U^r−A(aF+b)^r be nonzero. Suppose the leading class is nontrivial, with regulator R of K satisfying R² log n=o(n) uniformly. Then for all sufficiently large n,
    h(C) ≥ c_r n / ((R+1) log n) − O_{r,B}(log n),
where h is absolute logarithmic rational height, and c_r>0 is a fixed sufficiently small constant. In particular for integral A,a,b,U this is
    |U^r−A(aF+b)^r| ≥ exp(c_r n/((R+1)log n) − O(log n)).
For fixed K it is an exp(c n/log n) additive gap. For regulator R≪n^(1/2−ε) it remains exponential in a positive power of n. For an actual polynomial-height erased base Z in the cofactor substitution, the same bound holds with changed O(log n), since the error C is multiplied by Z^(hr) and the leading field is unchanged.

To check uniformity, set t=1+h(C)+B' log n before rational denominator clearing, with B' a sufficiently large fixed constant depending on r,B so all denominator/arch costs are O_r(t). If t≥c0 n for any fixed sufficiently small c0, the stated height lower is automatic for large n (R bounded below). Otherwise argue under the contrary bound t≪_r n/((R+1)log n), with a sufficiently small constant (the given O(log n) coefficient heights can be absorbed). The denominator M used in §1 now satisfies log M=O_{r,B}(t); all transformed coefficients have log magnitude O(t), and the transformed C is an integral nonzero with log |C|=O(t). The original rational U denominator is bounded because from its rth power equation the rth power of its denominator divides the common coefficient denominator before clearing. Thus the integral equation and field K are precisely as before. Since t=o(n), all arch bounds for the element α and its conjugates remain O(n log n) from its nonzero norm C, and the balanced generator height is O(R+t). β now has height O(t), its nonzero dyadic valuation ≤O(t) by the usual elementary norm/height bound in bounded degree. The difference of rth powers at U,U0 is still literally divisible by F, because all transformed coefficients are integers, irrespective of their large size. Consequently
    v2(α/β−1) ≥ n/r−O_r(t+log n).
This tends to at least n/(2r) under the contrary height threshold. The independent unit exponents are still n^O(1) by the same matrix adjugate bound and R² log n=o(n). Yu therefore gives the upper bound C_r(R+1)(R+t) log n. Its R² log n contribution is o(n) by hypothesis; the t contribution is less than n/(4r) for a sufficiently small contrary constant. Contradiction, proving the lower bound. No new transcendence estimate is used.

This excludes errors of subexponential additive size in the stipulated small-regulator diagonal profiles. It is not a generic squareowner bound: the genuine cofactor need not satisfy a remotely close such approximation.
