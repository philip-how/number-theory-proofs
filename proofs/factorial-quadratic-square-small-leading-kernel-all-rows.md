# Pointwise quadratic-square cofactor exclusion with small leading squarefree kernel

2 January 2027. Complements the simultaneous nonlinear root-alphabet sieve at the degree-two/square boundary (that sieve allows only affine squares). This theorem holds at all sufficiently large rows rather than density-one, with a leading-kernel condition. The small ideal generator extension in §5 reaches leading kernels up to n^(2−ε) under its explicit conditions; uses the same named Bugeaud–Laurent p-adic two-log estimate already audited in the cofactor Pell proofs.

## Theorem

Fix B>0 and ε>0. For all sufficiently large n, if A>0, B1,C are integers of absolute value ≤n^B and the canonical positive squarefree kernel D=sf(A) satisfies D≤n^(1−ε), the value
    A(n!)²+B1 n!+C
cannot be an exact rational square unless the polynomial A X²+B1 X+C itself is the square of a rational linear polynomial. Equivalently a square forces A a positive integral square and B1²−4AC=0. (If ε≥1 the nonsquare D condition is empty.) The result holds for arbitrary moving coefficients across this entire range, for every large row. More generally one can require that its real quadratic regulator R_D=o(sqrt(n)/log n) uniformly over the coefficients; the proof below precisely uses (R_D+log n)^2 log²n=o(n).

For rational polynomial coefficients of polynomial numerator/denominator heights, multiply by the square of the common denominator to reduce to integral coefficients; the canonical squarefree kernel of the leading coefficient is unchanged by this operation. In particular for any fixed h≥1, c≠0, A0,B>0, actual erased factor Z^h|(n!+c) with integer Z≤n^A0, this excludes all rational quadratic polynomials in the true cofactor T=(n!+c)/Z^h whose leading rational squareclass has canonical positive squarefree representative ≤n^(1−ε), unless the polynomial itself is a rational polynomial square. This applies to all actual composite erased factors of any polynomial height, not only prime powers.

## 1. Elementary degenerate branches

Write F=n!. The rational square root U of an integer value is integral, and can be chosen positive for sufficiently large F. Let Δ=B1²−4AC. If Δ=0, then the value is A(F+B1/(2A))²; the bracket is nonzero for large F, so a rational square requires A square, exactly the polynomial square branch.

If A is square, put a=√A∈Z_{>0}. Then U²=(aF+B1/(2a))²−Δ/(4A). The rational midpoint aF+B1/(2a) is positive and ∼aF, and the exact archimedean difference between it and U is O(n^C0/F) with a fixed exponent C0 from the coefficient bounds. Since any nonzero difference from an integer has absolute value ≥1/(2a), this is impossible for large n unless Δ=0. Thus we may suppose D≥2 squarefree and Δ≠0.

## 2. Small norm element, balanced generator, and the actual high-precision local relation

In K=Q(√D) put
    α=2AF+B1+2U√A,
where √A is the chosen positive real square root (integer multiple of √D). This is an algebraic integer, positive and ∼4AF, with exact rational norm Δ. Let η>1 be the positive fundamental norm-one unit of the full ring of integers of K; write R=log η. The classical real quadratic regulator bound is R≪√D log(2D), uniformly in D. Indeed the real quadratic class-number formula gives h R_full=O(√disc K · L(1,χ_disc)), h≥1 and L(1,χ_disc)≪log disc K (summation by periodic character and trivial partial-sum bound). The norm-one generator may at most square the fundamental unit. Also R has an absolute positive lower bound by its integral trace ≥3.

Choose integer m so that γ=α η^(−m) has its positive real absolute magnitude in [√|Δ|,√|Δ| η). Its other real magnitude is |Δ|/|γ| by the norm. This balancing gives γ integral, Nγ=Δ, and logarithmic height h(γ)=O(log(2|Δ|)+R). Since α∼4AF, m is positive for large n (R=o(n) in the range under consideration) and m=O(n log n) by the lower bound on R. No uniform small generator of a varying ideal is postulated; γ is directly balanced from the actual α.

Put β_±=B1±2√(AC), algebraic integers with product Δ. If C=0 the two β are equal; otherwise either branch may be chosen, and both are nonzero because Δ≠0. Work in E=Q(√A,√(AC)), degree at most four, at any place above2, normalized rational v2(2)=1. The actual identity α+Δ/α=4AF+2B1 gives
    (α−β_+)(α−β_-)=α²−2B1 α+Δ = 4AF α.
Its right valuation is ≥n−O(log n). (α integral so v2α≥0, and v2(n!)=n+O(log n).) Thus for at least one branch β,
    v2(α−β)≥n/2−O(log n).
This holds even for repeated β. The difference is nonzero as equality would make the displayed product zero, contrary to A,F,α nonzero. Since γ has nonzero integral norm Δ, 0≤v2 γ≤v2 Δ=O(log n), also in any extension completion. Hence
    v2(η^m−β/γ)≥ n/2−O(log n),                            (1)
and β/γ is a dyadic unit at this place because η^m is a unit and (1) is positive. Its global logarithmic height is O(R+log n) by the balanced γ estimate and polynomial coefficient height of β. Both η and β/γ are nonzero algebraic numbers of degree/compositum ≤4.

## 3. Independent and dependent local logarithm branches

If η and β/γ are multiplicatively independent, apply the precise Bugeaud–Laurent Corollary 1 used and audited in the prior actual cofactor Pell primitivity rational sieve (primary Bugeaud–Laurent, Minoration effective de la distance p-adique entre puissances de nombres algébriques, https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf). At fixed p=2 and degree ≤4 with both algebraic dyadic units, the estimate with exponents m,1 gives
    v2(η^m−β/γ) ≪ H1 H2 log²(2+m),
where H_i are ≥ log-height of respective numbers and an absolute positive floor, with the implied constant uniform in the fields. Use H1≪R+1, H2≪R+log n. The right side is O((R+log n)^2 log² n)=o(n), because D≤n^(1−ε) implies R≪n^((1−ε)/2) log n. This contradicts (1). The same conclusion follows directly from the stated uniform regulator hypothesis.

If multiplicatively dependent, b=β/γ is a global algebraic unit: a nonzero power of b equals a power of η, which is an algebraic integer unit, hence both b and b^(−1) are integral by integral closure. In the torsion-free quotient of the unit group of E their subgroup spans one rational line (η nontorsion). Choose η_0 whose free unit vector is a primitive generator of this line in the full unit lattice. Then η=ζ_1 η_0^a and b=ζ_2 η_0^b1 with roots of unity ζ_i and integers a≠0,b1. Heights give h(η_0)≤h(η)≪R and |a|+|b1|≪R+log n, because non-torsion units of degree ≤4 have height bounded below by an absolute positive constant (Northcott plus Kronecker). This is just existence/size, not a quantitative field-dependent fundamental basis estimate.

The exact closeness ratio is α/β=ζ η_0^(a m−b1), a dyadic unit congruent1 to depth ≥n/2−O(log n) after dividing (1) by b. If a m−b1=0, this ratio is a root of unity in a field of degree ≤4. It is not 1 by the nonzero difference. Degrees ≤4 permit only finitely many root of unity orders, hence their nonzero distance valuations are uniformly bounded, contradiction. If a m−b1≠0, choose a fixed positive integer H (independent of E) killing such torsion and making any unit at any dyadic local degree ≤4 into a sufficiently deep principal unit after taking Hth power. For example H=105·2^8 works: residue degree at most four gives residue orders dividing lcm(2^f−1,1≤f≤4)=105; principal unit valuations ≥1/4 and repeated squaring raises them into the depth>1 neighbourhood, since v2(2z+z²)≥min(1+v2 z,2v2 z), with equality unless equal terms when the bound improves or remains sufficient. The allowed global roots of unity of degree≤4 have order dividing H.

The unit η_0^H−1 is nonzero and integral; its absolute norm has log size O(H h(η_0)+1)=O(R+1), so its selected normalized v2 is O(R+1). On the deep log neighbourhood exact LTE/log identity gives
    v2(η_0^(H(a m−b1))−1)
       = v2(η_0^H−1)+v2(a m−b1)
       = O(R+log n)
because |a m−b1|=n^O(1) in the present regulator range. But raising α/β to H does not decrease its depth ≥n/2−O(log n), and kills the torsion. This contradicts the displayed bound since R=o(n). Thus no dependent case either.

## 4. Coefficient clearing and actual cofactor

If F(X) is rational quadratic of polynomial coefficient height, let Q be the lcm of its coefficient denominators. Then Q²F has integral coefficients, and Q times the exact rational root is integral (its denominator squared divides Q). Its leading squareclass is unchanged. For the true literal cofactor T=(n!+c)/Z^h and rational quadratic G of polynomial coefficient heights, multiply G(T) by Z^(2h) and Q² (a rational square), obtaining an integral quadratic in n! of polynomial coefficients with leading coefficient Q² times the leading coefficient of G. This is precisely the same rational squareclass, regardless of erased factor Z. If this transformed polynomial is a rational linear square, then inverting the affine substitution T=(X+c)/Z^h shows G itself is a rational polynomial square. Otherwise the theorem excludes its exact rational square on every sufficiently large actual row in the stipulated leading-kernel sector.

This is a new quadratic-square pointwise profile restriction, not a claim that generic actual cofactors must satisfy such an equation. It does not exclude unrestricted prime-square owners of the original shifted factorial.

## 5. Improved leading-kernel range when the actual norm ideal has a small generator

The same pointwise argument reaches D=sf(A)≤n^(2−ε) (any fixed ε>0), or more generally R_D=o(n/log³n), if the actual ideal (α) in K from §2 has ANY generator γ of logarithmic height O_B(log n). This is an exact arithmetic condition on the norm relation, not a general assertion about variable quadratic ideal generators.

Indeed choose γ positive at the real embedding by changing its sign if necessary; α/γ is a positive integral unit. Use the positive generator η of the full positive unit group, allowing norm −1 (rather than the positive norm-one generator, which differs at most by a square). Thus α=γ η^m with m>0, m=O(n log n) since α∼4A n! and γ arch size polynomial by its height. The exact local relation (1) is unchanged, with Gamma's v2≤v2Δ by integrality and nonzero norm ±Δ. But now h(β/γ)=O(log n), so the independent BL bound is
   v2(η^m−β/γ) ≪ (R_D+1) log³ n=o(n),
contradiction. The dependent branch from §3 is also unchanged, with O(R_D+log n) LTE bound, since ε may have norm −1 without affecting its height, integrality, or primitive unit-vector argument. The standard R_D≪√D log D bound gives the displayed D≤n^(2−ε). No universal small-generator claim is used.

Here are concrete sufficient conditions for the small-generator property:

1. If |Δ|=1, α is itself an integral unit. Take γ=1, allowing η norm −1 as above.

2. Suppose C is a nonnegative integer square, so both β_±=B1±2√(AC) belong to K, are nonzero integral, and each has norm Δ. At every rational prime with a unique prime ideal over it (inert or ramified), the valuation of (α) agrees with that of both (β_±), because their integer norms have equal q-adic valuation and the residue degree is fixed. At any rational prime q not dividing Δ, all three ideal valuations are zero.

At a split rational prime q|Δ, assume v_q(4A n!)>v_q(Δ). In Q_q the two embeddings of α and its conjugate are integral, with sum 4A n!+2B1 and product Δ; those of β and its conjugate have sum 2B1 and the same product Δ. For two nonnegative valuations whose sum is s=v_qΔ, the smaller equals min(v_q(trace),s/2): if unequal, the smaller is strictly below s/2 and equals trace valuation; if equal, the trace valuation is at least s/2. Because traces differ by a number of valuation >s, their valuations truncated at s/2 are identical, even if one trace is zero. Hence the unordered split-prime valuation pair of α is exactly that of β_±. There may be a choice of swap at each such q.

If Δ has at most one split rational prime q (and the stated depth condition at it, when present), then one of β_+ or β_- matches α's ideal valuations at every split q simultaneously. Together with the unique-prime and outside-support cases, this proves equality of principal ideals (α)=(β_*) and supplies the generator γ=β_* of polynomial height. More generally the same conclusion holds whenever all differing split-prime orientations can be matched by a single global sign choice (an actual orientation condition). In the one-split-prime sector, the simple depth condition follows automatically for q≤n/(C_B log n), since then v_q(n!)≥floor(n/q)≫_B log n whereas v_qΔ=O_B(log n). These criteria are explicit and allow varying quadratic fields and polynomial coefficients.

Equivalently, the improved D≤n^(2−ε) result holds for actual quadratic cofactor profiles once their transformed integer polynomial has |Δ|=1, or constant coefficient square and the stipulated split-prime discriminant support/depth condition. These conditions are imposed after clearing denominators and the literal affine cofactor substitution; no claim of automatic preservation of the small-generator condition under arbitrary substitution is made. The original small-leading-kernel theorem did not need these extra conditions.
