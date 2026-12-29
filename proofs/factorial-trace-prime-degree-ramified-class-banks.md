# Ramified ideal-class banks in actual shifted-factorial trace fields

AI-assisted research, 28 December 2026. Unconditional pointwise results on class groups and on the local index at every actual exterior prime of a fixed shifted factorial. This does not prove squarefree infinitude for Erdős #1102.

## 1. Construction and exact local depth

Fix a positive integer c and an odd prime r. For sufficiently large n, put

    N = n!/c,   B = r^r N/(r−1)^(r−1),
    f(X) = (X−1)^r + BX,    K = Q(ε), f(ε)=0.

The assertions below also hold if r varies with n in [√n/4,√n/2] (choose such a prime by Bertrand). Indeed (r−1)^(r−1) divides the product of the first r−1 positive multiples of r−1, all at most (r−1)^2≤n/4, and the remaining part of n! contains a disjoint block of c consecutive integers, so c divides that remaining product. In particular B is integral. For n sufficiently large, a prime q in (n/2,n] exceeds r and all prime divisors of c. Then v_q(B)=1. The translated polynomial

    g(Y)=Y^r+BY+B

is q-Eisenstein, so [K:Q]=r. The root ε is an algebraic integer unit, of norm 1 since the constant term of f is −1. Its translate η=ε−1 satisfies η^r=−Bε.

For a rational prime q dividing B, and a prime ideal P above q, write e_P for the ramification index and normalize v_P(P)=1. The identity gives

    r v_P(η) = e_P v_q(B).

Thus if r does not divide v_q(B), e_P is divisible by r; there is a unique P, totally ramified, with P^r=(q). For q≠r this is tame, and the exponent in the field discriminant is r−1. If r divides v_q(B)=rk>0 and q≠r, then g(q^k Z)/q^(rk)=Z^r+q^{k(r−1)}u Z+u, where u=B/q^(rk) is a q-adic unit. Its reduction Z^r+ū is separable, so K⊗Q_q is unramified. No assertion of tame ramification is needed at q=r.

Now let p>n divide N+1 (equivalently n!+c for large n). Here p∤r(r−1)c. The monic polynomial discriminant, from the resultant with g', is

    disc(g)=(-1)^(r(r−1)/2) B^(r−1) [r^r+(r−1)^(r−1)B].

For the resultant, at any root u of g', r u^(r−1)=−B and g(u)=B[(r−1)u/r+1]. Taking the product over the r−1 such roots (even in number), and multiplying by r^r, gives the displayed formula. The bracket is r^r(N+1). Reducing mod p, a common root of g and g' must be y0=−r/(r−1), which is indeed a common root, and g''(y0)≠0. Thus there is exactly one double root, defined over F_p, and every other root is simple. Hensel factorization lifts the double linear factor into a monic quadratic G over Z_p and the remaining factors into pairwise coprime unramified factors. Resultants between these factors are units, hence with h=v_p(n!+c), v_p(disc G)=h. Completing the square (p odd) writes its quadratic algebra as Q_p[T]/(T²−D), v_p(D)=h. Stripping the p^(floor(h/2)) factor from T yields the maximal quadratic order (split or unramified when h even, tamely ramified when odd). Consequently

    v_p([O_K:Z[ε]]) = floor(h/2),
    v_p(disc K) = h mod 2.

In particular every actual exterior square owner produces a nonmaximal local quadratic order, with exact index. For the negative shift take B=−r^rN/(r−1)^(r−1); the identical proof applies with bracket r^r(1−N). The choice of sign changes only the unit rank in the next argument.

## 2. A large elementary r-subgroup of the class group

Let T={q prime: r∤v_q(B)}, t=|T|. For q∈T let P_q be the unique prime of K above q. Their ideal classes generate a group killed by r. We show

    dim_F_r <[P_q]:q∈T> ≥ t−u−1,

where u is the Dirichlet unit rank of K. For positive B, g'(y)=r y^(r−1)+B>0 on R, so K has one real embedding, (r−1)/2 conjugate pairs, and u=(r−1)/2. For negative B the weaker u≤r−1 suffices.

Let V be the F_r-span of rational prime classes q∈T in Q×/Q×^r, of dimension t. The kernel of V→K×/K×^r has dimension at most one: adjoining ζ_r to Q does not kill any rational classes (norm, degree r−1), and L=K(ζ_r) has degree r over Q(ζ_r) by coprimality. Over a field containing ζ_r, two independent r-th-root classes would generate an extension of degree r² by elementary Kummer theory. This proves the kernel bound. More specifically, the kernel is zero unless K=Q(a^(1/r)) for a nontrivial rational class a, since any such root in K generates K. The image of O_K× modulo K×^r has dimension at most u; roots of unity are ±1 because K has odd degree, so their r-th powers do not contribute.

For each ideal relation ∏P_q^{a_q}=(α), raising to the r-th power gives α^r=w∏q^{a_q} for a unit w. Hence all relation vectors lie in the preimage of the image of the unit group under V→K×/K×^r. That preimage has dimension at most u+1, proving the bound (or u when K is not pure). This deals with all F_r-linear relations, not merely pairwise independence. There is at least one explicit relation, from (η): at a q with v_q(B)=rk+a and 0<a<r, its ideal exponent is rk+a, modulo the rational factor q^k it becomes a; at q with v_q(B)=rk, all local exponents after subtraction are zero. Thus the vector (v_q(B) mod r)_{q∈T} is a nonzero relation.

## 3. Rank and class-number asymptotics

For fixed r and c, let

    κ_r = 1− Σ_{j≥1} 1/(rj(rj+1)).

Then t∼κ_r n/log n. To see this, fix an integer cutoff H. For q>n/H and n large, q^2>n and q∤r(r−1)c, so v_q(B)=floor(n/q). For 1≤m<H, the prime number theorem counts q in (n/(m+1),n/m] asymptotically as (n/log n)/(m(m+1)). The excluded primes q≤n/H are at most (1/H+o(1))n/log n. Let H→∞, omit m divisible by r, and use the telescoping sum Σ1/(m(m+1))=1. For r=3 the elementary digamma sum gives κ_3=π/(6√3)+log(3)/2 (approximately 0.8516).

If r∈[√n/4,√n/2], then each prime q∈(n/r,n] exceeds 2√n, r and all prime divisors of c, and has v_q(B)=floor(n/q) between 1 and r−1. Thus t≥π(n)−π(n/r)∼n/log n, and t≤π(n)+O_c(1). The unit-rank loss is O(r)=o(n/log n), so the class number h_K satisfies, for both signs,

    log h_K ≥ (t−u−1)log r ≥ (1/2−o(1))n.

This exponential lower bound is pointwise along the actual factorial indices; it is not a statement about random fields.

## 4. Exact fundamental unit and sharp rank for positive cubic fields

We prove a stronger cubic assertion valid for B=K_0 n! with any fixed positive rational K_0 (integral eventually). In this section r=3. The real root 0<ε<1 satisfies (1−ε)^3=Bε, hence Bε<1 and ε≥1/(8B) for large B. Its conjugate pair has modulus ε^(−1/2). The rank-one unit group modulo sign is generated by a fundamental unit; we prove ε itself generates it. If ε is a proper power, it is a prime power ε=ν^ℓ with ν a unit and ℓ prime (take ν positive real). Its norm is 1: for odd ℓ this follows from norms, and for ℓ=2 the real-positive embedding has positive norm in this signature.

We use the unconditional pointwise [factorial valuation-mass theorem](factorial-valuation-residue-mass-primitive-pell.md), which gives for fixed m each residue class of v_q(n!) modulo m a proportion 1/m of the total weighted mass Σv_q(n!)log q. Multiplication by fixed K_0 or deletion of finitely many primes changes that mass by O(n). In particular the mass from primes q≠2,3 with 3∤v_q(B) is (2/3+o(1))log B.

Write the minimal polynomial of ν as X³−aX²+bX−1 (ν cannot be rational, since ε has degree 3). For ℓ=2 the elementary symmetric functions of ν² give

    a²−2b=3,  b²−2a=3+B,
    (a−3)(a+1)^3=4B.

The two factors differ by 4, so all the mass from q≠2,3 with 3∤v_q(B) must occur in a−3. But the conjugates give |a|≤3ε^(−1/4), hence log|a−3|≤(1/4+o(1))log B, a contradiction. For ℓ=3 the trace and second symmetric functions give

    a(a²−3b)=0,   b³−3ab=B.

If a=0 then B is a cube, impossible by the mass theorem. Otherwise a=3d, b=3d² for an integer d, and B=27d³(d³−1). Again all the nonmultiple-of-three valuation mass away from 3 lies in d³−1, since gcd(d,d³−1)=1. But B=27d³(d³−1)>0 implies |d³−1|≪√B for large B, giving at most (1/2+o(1))log B, a contradiction.

For ℓ≥5 use local valuations and the archimedean norm. Let q|B be distinct from ℓ and such that q^j≠1 mod ℓ for j=1,2,3. At each P|q, reduction of ν^ℓ=ε=1 in the residue field shows ν=1 there (the degree is at most 3), and (ν^ℓ−1)/(ν−1) reduces to ℓ≠0. Thus v_P(ν−1)=v_P(ε−1). Taking norms and using (ε−1)^3=−Bε gives

    v_q(Norm(ν−1)) = v_q(B).

On the other hand |Norm(ν−1)| ≤ 4 ε^(−1/ℓ) ≤ 4(8B)^(1/ℓ). For q=2, the preceding transfer applies to every ℓ≥5 except 7, so v_2(B)log2∼n log2 forces ℓ≪log n (also true for ℓ=7).

For each fixed ℓ=5,7,11,13 the forbidden residue classes among nonzero mod ℓ are a subset of the union of roots of x²=1 and x³=1, of size at most 4 (only 2 for ℓ=5). The prime number theorem in progressions, with v_q(n!)=n/(q−1)+O(log n/log q), shows the good primes contribute a proportion at least 1−4/(ℓ−1) (1−2/4 for ℓ=5) of log B, strictly exceeding 1/ℓ. The summed error is O(n); q=ℓ contributes O(n) as well. For moving 17≤ℓ≪log n, discard q≤exp(√log n), whose mass is O(n√log n) by Mertens' estimate, and use the Brun–Titchmarsh inequality for each forbidden class for q above this cutoff. Partial summation of π(x;ℓ,a)≤2x/((ℓ−1)log(x/ℓ)) bounds the mass per class by at most (2+o(1))log B/(ℓ−1), uniformly since log ℓ=o(√log n). The total bad mass is at most (1/2+o(1))log B, leaving a good mass strictly exceeding log B/ℓ. In all cases this contradicts the norm bound. Hence no prime ℓ is possible and ε is fundamental.

For B=27n!/(4c), apply this to the relation argument of §2. Since (ε−1)^3=−Bε, the cubeclass of ε is exactly that of B^(−1) in K×/K×³. Therefore the relation subspace on T is the preimage of the one-dimensional unit image and contains the explicit vector from §2. If K is not pure cubic, the rational cubeclass map is injective, so this relation subspace is exactly that line. The subgroup generated by the ramified ideals has rank exactly t−1. Without the nonpure hypothesis the unconditional rank is at least t−2. A sufficient condition for nonpurity is that N+1 is nonsquare, because a pure non-Galois cubic has quadratic discriminant resolvent Q(√−3), whereas our cubic has discriminant squareclass −3(N+1).

## Scope

These fields give large actual class groups and exact local prime-power depth information for shifted factorials. Neither the ramified classes nor the local index formula forbids a single entirely unrestricted exterior square owner. No squarefree-infinitude conclusion is made.

## 5. Balanced trinomial construction: exponent one in the class-number bound

The trace-unit construction above requires clearing (r−1)^(r−1). A balanced trinomial removes that restriction when only the class group and exterior depth are needed. For each sufficiently large n, choose by Bertrand an odd prime r∈[n/log²n,2n/log²n]. Set N=n!/c, and let L be generated by a root y of

    G(Y)=Y^r+rNY+(r−1)N.

For the negative shift replace N by −N throughout. A prime q in (n/2,n] not dividing c r(r−1) exists by the prime number theorem: the number of distinct prime divisors of c r(r−1) is O_c(log n), whereas that interval has ≫n/log n primes. Such a q is Eisenstein for G, hence [L:Q]=r.

For all primes q∈(√n,n] outside c r(r−1), let m=v_q(N)=floor(n/q). Then 1≤m≤√n<r. Modulo any P|q the root y reduces to zero, since G reduces to Y^r. Thus ry+r−1 is a P-unit, and the identity y^r=−N(ry+r−1) implies r v_P(y)=e_P m. Since r∤m, q is totally ramified, with P^r=(q). The number of such q is (1+o(1))n/log n, since π(√n)=o(n/log n) and only O_c(log n) primes were excluded.

The elementary class relation argument in §2 applies to these ramified primes whether or not there is a distinguished global unit. The possible relation subspace has dimension at most u+1≤r, where u is the unit rank. Since r=O(n/log²n)=o(n/log n), we obtain

    dim_F_r Cl(L)[r] ≥ (1−o(1)) n/log n,
    log h_L ≥ (1−o(1)) n.

The discriminant is exactly

    disc(G)=(-1)^(r(r−1)/2) r^r (r−1)^(r−1) N^(r−1)(N+1),

by the same resultant formula for a trinomial Y^r+aY+b, with a=rN, b=(r−1)N. For p>n dividing N+1, the common root of G and G' mod p is y=−1 (evaluate r y^(r−1)+rN and G; at N≡−1, both vanish). It is unique because at a common root G(y)=(r−1)N(y+1), and G''(−1) is a p-unit. As before the monic quadratic Hensel factor has discriminant valuation exactly h=v_p(n!+c), with all other factors unramified; the index valuation is floor(h/2) and the field discriminant valuation h mod 2. The negative sign yields the same result with n!−c. Thus the exponential class-number lower bound with coefficient one is unconditional for every sufficiently large factorial index, with the exact exterior-depth detector retained. This construction does not give a distinguished trace unit, nor a square-owner exclusion.

## 6. Primitive trace units in every fixed odd prime degree

Let r≥5 be a fixed odd prime and B=±K_0 n!, with K_0 a fixed positive rational constant. For sufficiently large n, the signed trace-unit polynomial f of §1 is irreducible and its unit ε is primitive modulo torsion in O_K×. This refers to divisibility in the free unit lattice (not a claim that a higher-rank group is generated by one unit).

We first record the fixed progression refinement of the valuation-mass theorem cited in §4. For a fixed modulus m, reduced class a mod m, fixed modulus r of the valuation, and residue b mod r,

    Σ_(q≤n, q≡a (mod m), v_q(n!)≡b (mod r)) v_q(n!) log q
      = (1/(r φ(m))+o(1)) n log n.

Indeed the reciprocal-phase prime-sum proof in §§2–3 of the cited theorem remains valid with the prime variable restricted to a reduced progression of fixed modulus m. In Vaughan Type I, each invertible outer factor restricts the inner factor to one progression of fixed step m; the derivative argument after substituting that progression has the same scale up to a fixed constant. In Type II, split the two variables into their classes modulo m (only finitely many choices), and in the Cauchy–Schwarz expansion the inner variable is in a fixed progression, to which the same derivative estimate applies. Prime powers remain negligible. This gives the same Fourier equidistribution calculation restricted to the progression. Its zero-frequency mass is the PNT/Mertens mass in that progression, namely 1/φ(m) of the full mass. Fixed primes dividing the denominator or numerator of K_0, and any bounded fixed prime set, affect original valuation mass by only O(n). Consequently for a fixed odd prime ℓ, primes with r∤v_q(B) and q≠0,1 mod ℓ carry

    ((1−1/r)(ℓ−2)/(ℓ−1)+o(1)) log |B|.

Choose the embedding with |ε|≈1/|B|: for positive B this is the unique real root in (0,1); for negative B the IVT gives a root between −2/|B| and −1/(2|B|) for large |B|. Every other root is O_r(|B|^(1/(r−1))) directly from (X−1)^r=−BX (for |X|≥2, use |X−1|≥|X|/2). Thus for a prime exponent ℓ and a unit ν satisfying ε=ν^ℓ,

    0<|Norm(ν−1)|≪_r |B|^(1/ℓ).

For odd ℓ, the unit relation modulo sign is equivalent to this exact equation, since −1 is itself an ℓ-th power. At a prime q of B with r∤v_q(B), q is totally ramified by §1, with residue field F_q; ε reduces to 1. If q≠0,1 mod ℓ, ν must also reduce to 1, as its ℓ-th power is 1 and ℓ∤q−1. The quotient (ν^ℓ−1)/(ν−1) is then a local unit, so taking norm valuations gives v_q(Norm(ν−1))=v_q(B). For fixed odd ℓ, the mass above strictly exceeds (1/ℓ)log |B| when r≥5 (the least margin is at ℓ=3); this contradicts the archimedean bound.

Uniformly for moving ℓ>2^r, the same reduction and valuation transfer works at q=2, even if it is not totally ramified: all residue degrees are ≤r, and ℓ divides none of 2^f−1 for f≤r. Since v_2(B)∼n, the archimedean bound forces ℓ≪_r log n. All smaller ℓ form a fixed finite set. For the remaining moving ℓ, discard prime q=ℓ (mass O(n)) and primes below exp(√log n) (mass o(log |B|)). On q≡1 mod ℓ, Brun–Titchmarsh and partial summation, as in §4, bound the total mass by (2+o(1))log |B|/(ℓ−1) uniformly. The total mass at q with r∤v_q(B) is (1−1/r+o(1))log |B| by the valuation theorem. Hence the good transfer mass exceeds (1/ℓ)log |B| for all sufficiently large ℓ, again a contradiction. This proves no odd prime divides the unit-lattice content of ε.

For B>0, the field has one real embedding. If ε were a square modulo sign, its positivity at that embedding makes it a square, say ν²; by replacing ν with −ν we arrange ν positive and therefore Norm(ν)=1 (other embeddings are conjugate pairs). At every odd q with r∤v_q(B), total ramification gives residue ν∈{±1}. For an integral unit in a totally ramified degree-r extension the norm reduces modulo q to the r-th power of its residue (all conjugates in the reduction coincide, equivalently use the characteristic polynomial of multiplication on O_K/qO_K). Since r is odd and Norm(ν)=1, the residue is +1. Thus ν+1 is a local unit and v_q(Norm(ν−1))=v_q(B). The transferred mass is (1−1/r+o(1))log B, strictly larger than (1/2)log B, again contradicting the archimedean bound. This square exclusion also gives a simpler square step for r=3 in §4.

For negative B, f has for large |B| a small negative root, another negative root (f tends to −∞ at −∞ and is positive near −2/|B|), and a positive root greater than one (f(1)<0 and f tends to +∞ at +∞). Thus neither ε nor −ε has nonnegative sign at every real embedding; neither can be a square. With the odd-prime power exclusions, ε is primitive modulo torsion for both signs and every fixed odd prime r≥5. The local exterior-depth theorem is unchanged, but no generic square owner is ruled out.

## 7. Moving primitive units and sharp positive field separation in every fixed odd prime degree

Fix an odd prime r≥5 and a finite menu of positive rational constants K_0. Put L_n=n log n and take C|n! such that log C=o(L_n) uniformly and

    log C_[r] ≤ n^β,   C_[r]=∏_p p^(v_p(C) mod r),

where β is fixed. Let B=±K_0 n!/C be integral, and write N=|B|. Consider the trace-unit equation (Z−1)^r+B Z=0 as in Section 1. The following strengthens the fixed-normalization primitive result of Section 6 and identifies its field multiplicity.

**Theorem.** In the positive sign B>0 assume

    β < 1−r/(2(r−1)),

and in the negative sign B<0 assume

    β < 1−r/(3(r−1)).

For all sufficiently large rows the polynomial is irreducible of degree r and its small real root ε is a primitive unit modulo torsion. Each isomorphism class of the resulting positive-sign fields arises from at most one distinct value B; each negative-sign field arises from at most three distinct values B, with at most one for each possible small real embedding. Repeated labels (n,C,K_0) giving the same signed B are counted only once. The assertion applies in particular to the actual exterior-index specializations of Section 1 for any prescribed finite menu of fixed shifts.

**Moving weighted mass.** Let T(B) be the rational primes p with r∤v_p(B). For every small fixed δ>0, the valuation-mass theorem and its fixed band/progression refinement used in Section 6 give the contributions above n^(β+δ)

    Σ_{p∈T(B), p>n^(β+δ)} v_p(B)log p
        ≥ ((r−1)/r (1−β−δ)−o(1))L_n,                       (17)

and on the same range restricted to p≠0,1 modulo r,

    Σ_{p∈T(B), p>n^(β+δ), p≠0,1 mod r} v_p(B)log p
        ≥ ((r−2)/r (1−β−δ)−o(1))L_n.                       (18)

Indeed before normalization C, those are the corresponding sums for n!: the proof using fixed logarithmic bands and fixed progression prime sums applies to the retained band (β+δ,1), with the PNT/Mertens mass scaled by its length. A fixed rational K_0 changes only O(n) weighted mass. The nonzero valuation class mod r can change only at a prime of C_[r]. Above the cutoff, the factorial weight covered by its support is at most

    n/(n^(β+δ)−1) · log C_[r] = o(n)

by Legendre's formula, and reductions of valuation magnitude at all other primes cost at most log C=o(L_n). This proves both lower bounds. The maximal single prime weight of B is O(n), uniformly, and log N∼L_n.

**Local degree and moving primitivity.** The monic trace-unit polynomial has constant −1, so each root is an algebraic integral unit. For p∈T(B), the defining identity at any prime P above p in the field of any root implies

    r v_P(ε−1)=e(P/p) v_p(B).

Thus r divides the ramification index, so that root's degree is at least r. There is such a p by (17), and the polynomial degree is r; hence it is irreducible. Every p∈T(B) is totally ramified in K and its residue field is F_p. At its unique prime P one has v_P(ε−1)=v_p(B). The field has at least one real embedding and odd degree, so its torsion units are exactly ±1.

The small real root has absolute value N^−1(1+O_r(N^−1)), and every other root has absolute value N^(1/(r−1))(1+O_r(N^−1/(r−1))). For the large roots this follows by substituting Z=N^(1/(r−1))Y and dividing by N^(r/(r−1)): the limiting polynomial Y^r±Y has simple roots, and the coefficients differ from their limit by O_r(N^−1/(r−1)). The simple root near zero is the distinguished real root, whose finer estimate follows directly from the defining identity and its O(N^−1) location. When B>0 the real derivative is everywhere positive, so there is only one real root, in (0,1). For B<0 the derivative has exactly two real zeros, and the signs at −∞, −2/N, 0 and +∞ give three real roots (two negative, one positive).

Suppose the unit is not primitive modulo sign. For a prime exponent ℓ dividing its content, if ℓ is odd absorb the sign to write ε=ν^ℓ. The norm of ν is one. In the negative case ℓ=2 is impossible by the mixed real signs of both ε and −ε. In the positive case a square modulo sign must be an actual square since ε is positive at the unique real place; replace its square root by its negative if needed, so again Norm(ν)=1.

The archimedean product in all these cases gives

    0<|Norm(ν−1)| ≤ O_r(1) N^(1/ℓ),                        (19)

uniformly in ℓ: the small conjugate of ν has modulus less than one, each of the others has modulus greater than one, and their product of absolute values is |ε_small|^(−1/ℓ).

At totally ramified p∈T(B), all conjugate residues in the norm agree, so ν^r≡Norm(ν)=1 modulo P, while ν^ℓ≡ε≡1. If ℓ≠r these imply ν≡1. For ℓ=r the same follows at p≠0,1 modulo r. Discard the prime p=ℓ. At each remaining such prime the geometric sum (ν^ℓ−1)/(ν−1) is a local unit (its residue is ℓ), giving

    v_p(|Norm(ν−1)|)=v_P(ν−1)=v_p(B).

If ℓ≠r, (17) minus at most O(n) gives transferred mass strictly larger than L_n/2 in the positive case, or L_n/3 in the negative case, by the respective β hypothesis and sufficiently small δ. This contradicts (19), even for moving ℓ; no moving progression estimate is needed. If ℓ=r, use (18), whose lower coefficient exceeds 1/r under either β hypothesis for r≥5. This also contradicts (19). Thus the moving unit is primitive.

**Field multiplicity.** Two rows n≤m with the same degree-r field necessarily satisfy m≤2n for large n. Otherwise choose a prime p∈(m/2,m] not in the r-free part of C_m, and larger than the fixed primes of K_0 and r. There is such a prime since the prime logarithmic mass of that interval is (1/2+o(1))m, whereas the removal is o(m); these primes have factorial exponent one, so the m-row has v_p(B_m)=1 and total ramification. The n-row gives a p-unit B_n. Its trace-unit polynomial modulo p either is separable or has just one double root at Z=−1/(r−1) (the common derivative identity forces that root, and the second derivative there is a unit). A separable reduction gives no ramification; the double-root case has a coprime factor of remaining degree r−2, so Hensel factorization rules out total ramification. This is a contradiction. In fact common fields force m/n→1 uniformly: if m≥(1+η)n with fixed η>0, choose the same unremoved prime in (n,m], now contained in (m/2,m], whose total logarithmic mass is (m−n)+o(m)≫m. This gives the same contradiction.

Identify two common fields, and suppose their distinguished small roots are at the same real embedding. Use logarithmic vectors with ordinary real and doubled complex coordinates. The preceding root estimates give

    v_B = (log N) w_i + O_r(N^−1/(r−1)),

where the small real coordinate of w_i is −1, each other real coordinate is 1/(r−1), and each complex coordinate is 2/(r−1). Thus two such vectors have exterior-product norm o(1), since their row indices are comparable and both tend to infinity.

For fixed degree r there is a uniform positive lower bound on the length of every nonzero logarithmic unit vector of Euclidean norm at most one: all conjugate absolute values are then bounded by e, and the monic integral polynomials of degree at most r with all roots so bounded form a finite set. Zero logarithmic vectors come precisely from torsion. Every rank-two lattice generated by independent logarithmic unit vectors therefore has covolume bounded below by an absolute positive constant depending only on r, by the disjoint disks of half the minimum vector length in its two-dimensional plane. This applies even though the full logarithmic lattice may have higher rank. The o(1) exterior-product norm contradicts independence. The vectors are dependent, hence, by their primitiveness in the full free lattice, equal or opposite. Their small coordinate is negative in both cases, so they are equal. The two units differ by a torsion sign, and their common trace r excludes the negative sign. Their minimal polynomials identify B. This proves the claimed one-value-per-small-embedding result. The two signs have different signatures and cannot share a field; the counts one and three follow.

This quantitative uniform field-separation theorem distinguishes many actual trace fields in large prime degree, including moving normalization banks. It supplies no claim that an arbitrary exterior repeated prime is absent or that fixed-shift squarefree infinitude holds.
