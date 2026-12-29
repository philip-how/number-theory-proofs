# Fixed algebraic cofactor relations for actual shifted-unit square divisors

**Unconditional classical consequence of Siegel's theorem.** Fix a nonzero integer c, a finite set S of rational primes, and a nonzero polynomial R(U,V) over the algebraic numbers. Then there is a finite set of possible q for all solutions

    u + c = q² C,   q≥1, C∈Z\{0}, u∈Z\{0},
    every prime factor of |u| belongs to S,
    R(q,C)=0

In particular for u=B^n and u=−B^n with fixed integer B≥2, q is bounded. Thus actual square owners q→∞ escape every fixed algebraic curve in the (q,C)-plane, not only every polynomial lock of the form C=P(q) or q=P(C). No assertion is made that all owners admit a fixed algebraic relation.

## 1. Proof

Suppose q is unbounded. Since C≠0, |u|+|c|≥q², so along a subsequence q→∞ and |u|→∞.

Factor R over the algebraic closure; finitely many components, one geometrically irreducible curve D contains infinitely many such distinct integer pairs with unbounded q. Choose a number field K containing its coefficients. Let x,y denote the coordinate functions, and f=x²y−c on D. The function f is nonconstant by the unbounded |u|; x is nonconstant too. Form the irreducible affine curve

    D' = Spec K[x,y,1/f],

where K[x,y] here means the coordinate ring of D. Equivalently embed using the third coordinate z with (x²y−c)z=1. The actual triples (q,C,1/u) are integral outside the finite set of places of K over S, including all infinite places. Let \widetilde D' be the affine normalization and let X be its smooth projective completion. Normalization is finite. Its finitely many coordinate ring generators are integral over K[x,y,1/f]; clearing their finitely many monic coefficient denominators enlarges S by a fixed finite set of places. Outside finitely many singular points, the actual K-points lift uniquely to K-points of \widetilde D', integral outside the enlarged fixed S, because the coordinates of their lifts satisfy these monic equations over the S-integers. Hence classical Siegel's theorem for S-integral points implies genus(X)=0 and that X minus \widetilde D' consists of at most two distinct geometric points. (For the two restrictions, see Siegel as recalled in P. Corvaja and U. Zannier, *On integral points on surfaces*, Annals of Mathematics 160 (2004), 705–726, https://annals.math.princeton.edu/2004/160-2/p09.)

Every geometric zero and pole of f is outside \widetilde D', since f and 1/f are regular there. Since f is nonconstant, both a zero and a pole exist. Thus exactly two boundary points exist and they are respectively the unique zero and unique pole of f. Over the algebraic closure, X is the projective line; choose a parameter t with these points at 0 and infinity. Then f=λt^m for λ≠0 and m a positive integer (the divisor has no other support). The function f+c has only simple geometric zeros, because c≠0 and the polynomial λt^m+c and its derivative have no common root in characteristic zero.

If x had a zero on \widetilde D', y would be regular there. Then x²y=f+c would vanish to order at least two, which is impossible. Thus all geometric zeros and poles of x are also among the two boundary points. Because x is nonconstant, x=βt^j for β≠0 and a nonzero integer j (possibly negative). Consequently

    f^j / x^m = A := λ^j / β^m

is a nonzero constant. Evaluating at any solution on the selected component gives A=u^j/q^m∈Q*, so A is a fixed nonzero rational number, even though the parameter was chosen over the algebraic closure.

For every rational prime l, valuation of this identity gives

    m v_l(q) = j v_l(u) − v_l(A).

For l outside S, v_l(u)=0, so the valuations of q there are fixed, and nonzero only for finitely many l dividing the numerator or denominator of A. For l∈S, if v_l(q) were unbounded on a subsequence, then the identity would force v_l(u) unbounded (recall that j≠0 and u is a nonzero integer). Once v_l(u)>v_l(c), the nonarchimedean triangle law gives v_l(u+c)=v_l(c), and q²C=u+c with nonzero integer C implies 2v_l(q)≤v_l(c). This is a contradiction. Thus each of the finitely many S-primes has bounded valuation in q, and together with the fixed outside-S valuations q is bounded on the selected component. This contradicts the original unbounded subsequence. ∎

## 2. Exact scope

The theorem gives bounded q for every fixed nonzero algebraic relation R(q,C)=0 with u ranging over nonzero integers supported on a finite S, and C≠0, q²C=u+c. In particular for each fixed B≥2 and c≠0, both u=B^n and u=−B^n satisfy this for sufficiently large n; cases u+c=0 are excluded. Thus every actual native owner of 2^n+1 with unbounded rank has unbounded q and escapes every fixed nonzero polynomial relation R(q,C). This includes relations implicit in both variables, curves of any fixed degree, rational-parametric curves, and fixed finite menus.

For a fixed cofactor relation, bounded q may recur along infinitely many rows (e.g. a fixed prime square divisor); the theorem does not forbid this. Nor does it control relations whose coefficients change with n. It uses Siegel rather than an elementary singleton exclusion, and is not a proof of squarefree infinitude.
