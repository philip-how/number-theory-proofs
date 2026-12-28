# Joint owner/cofactor algebraic relations: exact constant-cofactor fiber inventory

Addendum to [the algebraic-owner graph finite-place rigidity theorem](shifted-power-algebraic-owner-graph-rigidity.md). Fix h>=2 and degree caps; let B(Y) be a squarefree nonconstant rational polynomial, and let A(P,Z,Y) be any rational polynomial of those degree caps. Coefficient heights of A and B <=H>=2. On the actual factor surface consider positive integer points
        p^h Q=B(y)>0,  A(p,Q,y)=0.
There exist sufficiently large effective fixed-degree C and sufficiently small effective eta>0 such that, if
        y>H^C, p>H^C, Q<y^eta/H^C,
then either A is the zero class in the coordinate ring
        R=Q[P,Z,Y]/(P^h Z−B(Y)),
or its class belongs to the ideal (Z−Q_actual) in R. In the latter case Q_actual<=H^O with fixed exponent. For many such extreme-high points with distinct cofactor labels Q_i, the product ∏_i(Z−Q_i) divides the class of A in R. Unless that class vanishes, their number is at most deg_Z A+floor(deg_P A/h). This is a deterministic exact classification of arbitrary bounded-degree joint polynomial relations at very-high actual owners, not a generic owner exclusion.

Proof. The surface polynomial P^h Z−B(Y) is primitive as linear polynomial in Z over Q[P,Y], since P and B coprime. It is irreducible and R a domain. Localizing R at P identifies it with Q[P^(±1),Y] by Z=B/P^h. Put s=deg_Z A and substitute
       G(P,Y)=P^(h s) A(P,B(Y)/P^h,Y).
This polynomial has degrees bounded in terms of original caps/h and B degree, rational coefficient heights H^O. If identically zero then A class zero by the injective localization of domain R. Otherwise G vanishes at actual (p,y). The previous graph theorem, applying factor height bounds to any irreducible factor of G through this point, shows that this factor is precisely a scalar multiple of Q_actual P^h−B(Y), provided eta small and C large (since cofactor upper bound is below the strict graph gap and p,y thresholds exclude univariates). Hence G divisible by Q_actual P^h−B(Y).

The quotient R/(Z−Q_actual) is Q[P,Y]/(Q_actual P^h−B(Y)), a domain because that binomial is Eisenstein over Qbar(Y) at any simple zero of squarefree B. The image of P is nonzero. In its localization at P, p^h Z=B gives substitution B/P^h=Q_actual, so our polynomial numerator divisibility says the class of A vanishes. Since quotient domain and P nonzero, A vanishes already before localization: its class is in the ideal (Z−Q_actual). Distinct rational constants Q_i give pairwise comaximal principal ideals in R; intersections equal product, proving product divisibility for multi-point claims.

For explicit number and height of labels, invert Z and extend scalars to Q(Y). Then P has degree exactly h over Q(Y,Z), since P^h−B(Y)/Z irreducible by valuation −1 at Z=0. Reduce every monomial P^j Z^ell Y^a by writing j=h u+v, 0<=v<h. On the surface it becomes P^v B(Y)^u Z^(ell−u)Y^a. Unique normal form
          Σ_(v=0)^(h−1) P^v L_v(Y,Z)
has Laurent polynomials L_v with rational coefficients, powers of Z in interval [−floor(deg_P A/h),deg_Z A], coefficient rational polynomials in Y of bounded degrees and height H^O. If A class nonzero, at least one L_v is not zero, by the stated degree h independence.

At every permitted positive label Q_i, quotient by Z−Q_i says A vanishes identically in Q(Y)[P]/(P^h−B(Y)/Q_i), where the powers 1,...,P^(h−1) are again linearly independent (Eisenstein at simple root of B). Thus L_v(Y,Q_i)=0 for every v. Choose one nonzero coefficient in Y of any nonzero L_v. After multiplying by Z^floor(deg_P A/h), it is a nonzero rational univariate polynomial of degree <= deg_Z A+floor(deg_P A/h) and height H^O. Every Q_i is one of its positive integer roots. This gives both the claimed exact count and Q_i<=H^O by Cauchy's bound, independently of p,y.

For shifted-power rows B(Y)=b^rY^q+c this applies directly in the bounded-degree near-resonant setting, with coefficient height including b^|r|. It is a restriction on actual high repeated prime divisors satisfying any low-degree polynomial relation in owner, cofactor and base power. Relations that vanish on the entire factor surface, or solely because the particular cofactor has one of finitely many fixed small values, are exactly the remaining possibilities. No claim that a nontrivial relation must exist for arbitrary owners.

The preceding graph theorem's nonresonant §7 gives exact fractional-power tautologies if the exponent ratio is not specified; this addendum does not require or assert a stronger joint nonresonant statement.
