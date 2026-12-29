# Affine finite logarithm incidence and native wild value profiles

29 December 2026. AI-assisted research note, no priority claim. The bounds constrain actual depth-two native owners; they do not exclude all such owners.

## 1. Uniform finite-log intersection with affine lines

For odd prime p let L_p(X)=Σ_(j=1)^(p−1) X^j/j in F_p[X]. If ℒ is a collection of T≥1 affine lines Y=aX+b over F_p, then
    #{x∈F_p: (x,L_p(x)) lies on some line of ℒ} ≪ (pT)^(2/3).     (1)
All implied constants here are absolute. The cases T≥p^(1/2) follow trivially from the p possible x, so assume T<p^(1/2).

Proof: extend the finite-log auxiliary polynomial argument of Heath-Brown–Konyagin, Q. J. Math. 51 (2000), pp. 221–235, Lemma 7, [DOI](https://doi.org/10.1093/qjmath/51.2.221), using the same nonvanishing lemma of Heath-Brown, *An estimate for Heilbronn's exponential sum*, Analytic Number Theory (1996), Lemma 3. In exactly the form used by HBK, a nonzero Φ∈F_p[X,Y,Z] of individual degrees <A,<B,<C with AB≤p gives Ψ(X)=Φ(X,L_p(X),X^p)≠0.

Use the differential operator
    D_op=X(1−X)∂_X+(X−Z)∂_Y
on these polynomials. Since X(1−X)L_p'(X)=X−X^p and (X^p)'=0, specialization Y=L_p(X),Z=X^p intertwines D_op with X(1−X)d/dX. The operator increases total degree by at most one. For each affine line Y=aX+b and each j=0,…,D−1 impose the homogeneous linear identities
    (D_op^j Φ)(X,aX+b,X)=0
as polynomials in X. These require fewer than T D (A+B+C+D) scalar conditions on ABC unknowns.

Take A=floor(p^(2/3)T^(−1/3)), B=C=floor(p^(1/3)T^(1/3)), D=floor(A/32). For sufficiently large p these have AB≤p, B,C≤A, D>0 and T D(A+B+C+D)<ABC: indeed A≈p^(2/3)T^(−1/3), and B²≈TA, with uniform relative errors tending to zero. Hence some nonzero Φ satisfies the conditions. For every x≠0,1 in the count in (1), x^p=x; at such a point one of the affine identities applies, so the first D successive weighted derivatives of Ψ vanish. The operator's leading derivative coefficient is nonzero at x. By induction ordinary derivatives through order D−1 vanish there; D<p, so the multiplicity is at least D. Nonvanishing and deg Ψ<A+p(B+C) give
    count−2≤deg Ψ/D ≪ (pT)^(2/3).
Small p can be absorbed, proving (1). This argument imposes identities for affine graphs, rather than only the horizontal fibers of HBK's Lemma 7.

## 2. Actual native wild profile spread

Let r>3 be odd, p native with ord_p(2)=2r and p²|2^r+1. Then ord_(p²)(2)=2r, by LTE, so the group G=<2> modulo p² is the unique Teichmüller lift of its reduction H⊂F_p^×, of size h=2r. For a unit modulo p² write Q_p(a)=(a^(p−1)−1)/p mod p; this is well-defined and multiplicatively additive, including for rational units. Every a∈G has Q_p(a)=0. For a≠1 define W(a)=Q_p(1−a), V={W(a):a∈G−{1}}, K=|V|. We can also restrict to the subgroup of order r instead of h; the argument is unchanged.

For distinct a,b∈G−{1}, define u=(1−a)/(1−b) modulo p². Both u and 1−u are units, since the group reduction is injective. Then
    Q_p(u)=W(a)−W(b),
    Q_p(1−u)=W(a/b)−W(b).
For any unit u with 1−u unit, binomial expansion modulo p² shows
    L_p(ū)=−ū Q_p(u)−(1−ū)Q_p(1−u).
Thus the reduction of every such u lies on one of at most T=min(K³, |V−V|²) affine graphs, with coefficients determined by the two quotients.

Let D0=(1−H)\{0}. Macourt–Shkredov–Shparlinski, Canadian J. Math. 70 (2018), Corollary 4.1, [DOI](https://doi.org/10.4153/CJM-2017-044-2), gives E^×(D0)≪ h^4/p+h²log(2h). Cauchy–Schwarz gives |D0/D0|≫min(p,h²/log(2h)); removing u=1 does not alter the asymptotic bound. Comparing with (1) gives the quantitative necessary condition
    p min(K³,|V−V|²) ≫ min(p^(3/2),h³/log^(3/2)(2h)),
and in particular
    K ≫ min(p^(1/6), h/[p^(1/3)√log(2h)]).                  (2)
This holds for every actual native p² owner including the rank-two local-unit branch, but is not a proof that K is small.

## 3. Large single-value fibers

For any d, let G_d={a∈G−{1}: W(a)=d}, of size g. It is inverse-closed by Q_p(a)=Q_p(−1)=0. For g≥(1/2+ε)h, at least g(2g−h)≫ε h² ordered pairs have a,b,a/b all in G_d: for each fixed a∈G_d, the sets G_d and aG_d intersect in at least 2g−h elements. Such pairs all give Q_p(u)=Q_p(1−u)=0 and L_p(ū)=0. Cauchy–Schwarz using the same shifted energy shows there are ≫ε² min(p,h²/log(2h)) distinct roots. Applying (1) for the zero line yields either p≪ε^(−6) or p≫ε³ h³/log^(3/2)(2h).

For the order-r subgroup with r prime, the threshold improves from 1/2 to 1/3. Let G_d in that subgroup have g≥(1/3+ε)r, identify it with exponents in Z/rZ, and use Pollard's truncated representation theorem (J. M. Pollard, *A generalisation of the theorem of Cauchy and Davenport*, J. London Math. Soc. (2) 8 (1974), 460–462). For ν(x) the number of ordered differences of two members, Σ_x min(t,ν(x))≥t min(r,2g−t) for integers 1≤t≤g. The contribution outside G_d is at most t(r−g). With t=floor(εr) and large enough r relative to ε the surviving contribution inside G_d is ≫ε²r², yielding the same zero-line equation for ≫ε²r² valid pairs. The root count is now ≫ε⁴ min(p,r²/log(2r)). Therefore either p≪ε^(−12) or p≫ε⁶ r³/log^(3/2)(2r). In particular, along any true owner sequence with r→∞ and p=o(r³/log^(3/2)r), every fiber on the order-r subgroup has size ≤(1/3+o(1))r. This applies to the zero signature as well as nonzero constants. For r prime, nonaligned primitive a modulo 2r (a≠1, gcd(a,2r)=1) give the exact local wild signatures Q_p(2−ζ^a)=W((a−1)) where ζ is the p-adically aligned root congruent to 2 modulo p². The a−1 range covers the nonzero even exponents except one (a=r), so deleting at most this one index gives at least (2/3−o(1))r nonzero primitive signatures whenever p=o(r³/log^(3/2)r). This refines the positive-proportion support theorem for mixed composite r in [the separate CRT triangle note](dyadic-mixed-rank-primitive-wild-support.md).

## 4. One-sided no-wrap phase and the doubled-orbit bound

Write W(z)=Q_p(1−2^z) on exponents z mod 2r, z≠0; W(r)=Q_p(2)=0. For z≠0,r the actual factorization (1−2^z)(1−2^(z+r))=1−2^(2z) modulo p² gives
    W(2z)=W(z)+W(z+r).
Suppose V fits a dilate d·{0,1,…,M} in F_p, with d≠0 and 2M<p. This is a no-wrap one-sided hypothesis, not automatic. Each normalized value w(z) has unique integer representative in [0,M]. The doubled identity for even nonzero z is then an integer identity. Summing over all even nonzero z (doubling permutes them because r is odd) forces Σ_(even z≠0) w(z+r)=0. Nonnegativity shows W vanishes on every odd exponent; the missing odd exponent r already has W(r)=0. The even profile is consequently constant on every doubling orbit.

More generally let t_odd be the number of odd exponents with W≠0 (no no-wrap assumption), and K_even the number of distinct values on nonzero even exponents. For r prime put f=ord_r(2). There are (r−1)/f cycles on the nonzero even exponents. All edges whose odd companion has zero W preserve the value; at most t_odd edges fail. It follows that
    K_even≤(r−1)/f+t_odd
(the value count on a cycle with k exceptional edges is at most max(1,k), in particular ≤1+k).

If t_odd≤r/2, set A={a∈<4> mod p²: Q_p(1+a)=0}; its size is r−t_odd≥r/2. For distinct a,b∈A, u=(1+a)/(1+b) satisfies Q_p(u)=0 and Q_p(1−u)=W(a/b), where the latter notation denotes the even profile. Thus (1) with at most K_even lines gives
    p K_even ≫ min(p^(3/2),r³/log^(3/2)(2r)).
Here the ratio set of 1+A has size ≫min(p,r²/log(2r)) by Cauchy–Schwarz, since A reduces injectively into the multiplicative subgroup of size r and its shifted energy is bounded by the full shifted subgroup energy. The inequality combines with the orbit bound to yield
    t_odd+(r−1)/f ≫ min(√p,r³/[p log^(3/2)(2r)]).             (3)
In the case t_odd>r/2 this last estimate is automatic because the minimum on its right is O(r), so (3) is uniform. Under the one-sided no-wrap hypothesis t_odd=0, giving precisely the same inequality with no exceptional edge term. In the range p≤r² this is a necessary lower bound ≫√p/log^(3/2)(2r) for the number of doubling cycles plus odd nonzeros; and in the range p≥r² it gives p≫r² f/log^(3/2)(2r) if t_odd=0. In the primitive doubling-order subclass f=r−1, odd zero forces a constant even profile, to which the earlier cubic-log fiber bound also applies.

All calculations concern a genuine fixed base-2 native square contact. They impose no sufficient criterion for its nonexistence: the wild phase can have many values and both odd and even signatures can be nonzero. In particular (2)–(3) do not resolve the squarefreeness of a single prescribed rank row.
