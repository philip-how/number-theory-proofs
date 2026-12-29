# A coefficient-height obstruction for moving algebraic square-owner/cofactor relations

AI-assisted partial theorem, 29 December 2026. This is a quantitative companion to [the classical fixed algebraic relation theorem](shifted-unit-fixed-algebraic-cofactor-locks.md). The exceptional two-boundary branch below is elementary and effective. The general moving-curve estimate uses the separately named, independently kernel-checked **effective Siegel** statement, with the interpretation qualification specified in §1. It does not give unrestricted squarefree infinitude.

## 1. Statement and named effective input

Fix a nonzero integer \(c\), a finite set \(S\) of rational primes, and a degree bound \(D\ge1\). Let \(R(X,Y)\in\mathbb Z[X,Y]\) be a nonzero polynomial of total degree at most \(D\), with
\[
H=\max(2,\|R\|_\infty).
\]
Suppose
\[
u+c=q^2 C,\quad q\ge1,\quad C,u\in\mathbb Z\setminus\{0\},
\quad |u|\text{ supported on }S,\quad R(q,C)=0.
\]
Assume that the point \((q,C)\) lies on at least one nonvertical irreducible factor of \(R\) over \(\mathbb Q\), meaning a factor with positive degree in \(Y\). (The qualification is necessary: the moving relation \(X-q=0\) can hold for infinitely many \(u\) at a fixed recurring owner.)

Then with the named effective theorem below there is a constant depending only on \(D,S,c\) such that
\[
\log\max(2,|u|,q,|C|)\ll_{D,S,c} \log H.                \tag{1}
\]
In particular for \(u=\pm B^n\) and any fixed integer \(B\ge2\), a moving bounded-degree nonvertical algebraic cofactor relation must have coefficient height at least \(\exp(\delta n)\) for some \(\delta>0\) depending only on \(D,B,c\). This applies to actual square divisors of any size, not only prime or native owners.

The named input is `siegel_effective` in `src/Theorems/Siegel.lean` (Luke Sernau standard-form rewriting of Alpöge–Anonymous–Claude, linked by [Andrew Sutherland's verification page](https://math.mit.edu/~drew/abc-lean/), displayed lines 1494–1513, all 287 comparator statements reported kernel-checked). For a geometrically irreducible plane curve of total degree at most \(\Delta\) and coefficient absolute logarithmic heights at most \(h\), whose smooth projective model has genus \(g\) and \(r\) geometric poles of the two coordinate functions with \(2g+r>2\), its \(S\)-integral rational coordinates have logarithmic height at most
\[
 (225\Delta^3)^{2\cdot10^8}\big(h+\sum_{p\in S}\log p\big)
 +(225\Delta^3)^{10^{15}}.
\]
This is the displayed statement specialized to \(\mathbb Q\). We use it with the ordinary notion of geometric genus, coordinate poles, and absolute logarithmic height. The verification page notes that correspondence of the formal definitions with standard definitions is a separate issue; the present deduction is not itself formally checked. The classical fixed-curve result in the companion note does not depend on this recent effective input, and the exceptional branch §4 below does not use it either.

## 2. Uniform factor height and singular-point exceptions

We first record a fixed-degree elementary height bound. If an integer polynomial \(A(X,Y)\) of degree at most \(E\) has primitive integer factor \(J\), then
\[
\|J\|_\infty\ll_E \|A\|_\infty.                       \tag{2}
\]
Indeed substitute \(X=T,Y=T^{E+1}\); this is injective on monomials of either polynomial or its factors, since the individual \(X\)-degrees are at most \(E\). The resulting univariate integer \(J\) divides the substituted \(A\). Their degrees are at most \(E(E+1)+E\); the usual Mahler measure inequalities \(M(F)\ge1\) for nonzero integer \(F\), multiplicativity, \(\|F\|_\infty\le2^{\deg F}M(F)\), and \(M(F)\le\|F\|_2\) give (2).

Choose a nonvertical irreducible factor \(F\in\mathbb Z[X,Y]\), primitive and irreducible over \(\mathbb Q\), passing through the actual point; (2) gives \(\|F\|_\infty\ll_D H\). It has \(\deg_Y F\ge1\). If \(F_Y(q,C)=0\), the nonzero polynomial
\[
T(X)=\operatorname{Res}_Y(F,F_Y)
\]
vanishes at \(q\): irreducibility in characteristic zero gives coprimality over \(\mathbb Q(X)\), because \(F\) is nonvertical and primitive over \(\mathbb Q[X]\). The standard Sylvester determinant gives degree bounded in terms of \(D\) and coefficient height \(O_D(H^{O_D(1)})\). Every integer root of a nonzero integer polynomial of such height has magnitude \(O_D(H^{O_D(1)})\) (factor out a possible power of \(X\) and use Cauchy's bound, or directly apply Cauchy's bound using the nonzero leading coefficient). Thus \(q\ll_D H^{O_D(1)}\). The polynomial \(F(q,Y)\) is nonzero: otherwise \(X-q\) divides \(F\), contrary to the chosen factor. Its coefficients are polynomially bounded in \(H\), so the same bound applies to \(C\), and hence \(|u|\). This proves (1) in this branch without effective Siegel.

Henceforth \(F_Y(q,C)\ne0\). A rational point lying on a geometrically reducible but rationally irreducible curve lies on at least two distinct Galois-conjugate geometric components, so both partial derivatives vanish there. In characteristic zero the distinct factors are separable; thus \(F\) is geometrically irreducible here. Let \(K=\mathbb Q(x,y)\) be its function field, where \(x,y\) denote coordinate functions. The function \(x\) is nonconstant because \(F\) is nonvertical, and \(K/\mathbb Q(x)\) is separable of degree \(d\le D\). Set \(f=x^2y-c\), which is nonzero at the actual point. If \(f\) is constant, its value \(u\) is rational, and the irreducible polynomial \(F\) must divide \(X^2Y-(u+c)\). The latter is irreducible over \(\mathbb Q\) because \(u+c=q^2C\ne0\) and it is primitive of degree one in \(Y\). Thus the primitive \(F\) has coefficient \(\pm(u+c)\), proving the required bound for \(|u|\), and \(q,|C|\) are bounded by \(|u+c|\). From now on \(f\) is nonconstant.

## 3. A uniformly small plane projection of the localized curve

Work on the smooth projective geometric curve of \(F\). The degrees of the pole divisors of \(x\) and \(y\) are at most \(D\) (the degrees of the respective coordinate projections are bounded by the opposite polynomial degree; a constant function has no poles). The pole divisor of \(f\) has degree at most \(3D\), and its zero divisor has the same degree. Let \(\mathcal T\) be the union of all poles of \(x,y,1/f\). It contains the zeros and poles of \(f\), since a pole of \(f=x^2y-c\) must be a pole of \(x\) or \(y\).

Choose an integer \(\eta\) from a fixed bounded set of positive integers so that
\[
v=y+\eta/f,\qquad \mathbb Q(x,v)=K,
\]
and the union of the geometric poles of \(x,v\) is exactly \(\mathcal T\). Here is a uniform choice argument.

For the degree-\(d\) separable extension of \(\mathbb Q(x)\), the \(d\) conjugates of \(y\) are distinct. At any pair of embeddings of \(K\), equality of the corresponding values of \(v=y+\eta/f\) is a linear equation in \(\eta\) with nonzero constant term, hence permits at most one (possibly no) rational \(\eta\). Avoid these at most \(d(d-1)/2\) values. Then \(v\) has \(d\) distinct conjugates and generates the extension. Also, at any geometric point where \(y\) or \(1/f\) has a pole but \(x\) does not, the sum \(y+\eta/f\) has a pole unless the two orders are equal and the leading terms cancel. This excludes at most one \(\eta\) per such point. There are at most \(4D\) points by the divisor degree bounds. Take one of the first \(\binom D2+4D+1\) positive integers avoiding all these exclusions. This ensures the asserted pole union, with no other poles introduced.

There is a plane equation for \((x,v)\) of uniformly bounded degree and coefficient height. Indeed the nonzero resultant
\[
\operatorname{Res}_Y\big(F(X,Y),(V-Y)(X^2Y-c)-\eta\big)
\]
vanishes when \(X=x,V=v\). It is nonzero as a polynomial in \(X,V\) because for the algebraic roots of \(F\) in \(\overline{\mathbb Q(X)}\) the second polynomial is linear and nonconstant in the independent variable \(V\) whenever \(f\ne0\). The latter holds in all conjugates of \(K\) since \(f\) is nonzero. The determinant has degree bounded in terms of \(D\) and coefficients bounded by \(H^{O_{D,c}(1)}\), since \(\eta\) is bounded. Take its primitive irreducible factor defining the plane model of \(\mathbb Q(x,v)\). By (2) its coefficients have the same polynomial bound, and it is geometrically irreducible because the function field \(K\) was geometrically irreducible and the projection is birational. Its total degree is bounded by a constant \(\Delta(D)\). This gives coefficient logarithmic heights \(O_{D,c}(\log H)\).

The actual point has
\[
x=q,\qquad v=C+\eta/u,
\]
both \(S\)-integral rationals. Its evaluation on the plane equation is valid because the only denominator introduced is \(u\ne0\). If \(2g+|\mathcal T|>2\), the plane model has exactly the poles required by the named effective Siegel theorem. Apply it with \(S\) fixed, degree \(\Delta(D)\), and the above coefficient height. We get \(h(q),h(C+\eta/u)\ll_{D,S,c}\log H\), where \(h\) denotes the absolute logarithmic height. Since \(|u|\ge1\) and \(\eta\) is bounded, \(|C|\le|v|+\eta\); then \(|u|=|q^2C-c|\) yields (1). This is the branch using the named strong effective input.

## 4. Elementary uniform bound on the exceptional branch

It remains to treat \(2g+|\mathcal T|\le2\). Since \(f\) is nonconstant and both its zeros and poles belong to \(\mathcal T\), the inequality forces genus zero and exactly two boundary points, which are its unique zero and pole. Over the algebraic closure choose parameter \(t\) with these points at \(0,\infty\). Then \(f=\lambda t^m\) with \(1\le m\le3D\). The nonzero constant \(c\) ensures that \(f+c\) has only simple geometric zeros. Away from \(\mathcal T\), both \(x\) and \(y\) are regular; any zero of \(x\) there would make \(f+c=x^2y\) have a multiple zero. Thus all zeros and poles of \(x\) lie in the same two-point set, so \(x=\beta t^j\) with \(j\ne0\) and \(|j|\le D\). Consequently
\[
A=f^j/x^m\in\mathbb Q^*
\]
is constant; rationality follows by evaluating at \((q,C)\) where both \(f,x\) are nonzero.

We bound \(h(A)\) uniformly by \(O_{D,c}(\log H)\). Choose a positive integer \(a\le 4D+2\) such that the leading coefficient in \(Y\) of \(F(a,Y)\) does not vanish and \(F(a,c/a^2)\ne0\). The first condition excludes at most \(D\) integers. The second excludes at most \(3D\): after multiplying by \(X^{2D}\), \(F(X,c/X^2)\) is a polynomial of degree at most \(3D\), and it is nonzero because \(f\) is nonzero in \(K\) and \(F\) irreducible. More explicitly if this evaluation were identically zero, the primitive irreducible \(X^2Y-c\) would divide \(F\) over \(\mathbb Q[X,Y]\); that would imply \(f=0\). Choose any algebraic root \(y_0\) of \(F(a,Y)\). Its absolute logarithmic height is \(O_D(\log H)\) by the elementary polynomial root-height bound (use Mahler measure of its primitive minimal polynomial dividing \(F(a,Y)\)). Both \(a\ne0\) and \(a^2y_0-c\ne0\). The constant rational identity holds at this point: on the affine curve the cleared polynomial identity follows from the defining irreducible equation, and the denominators are nonzero. Therefore
\[
h(A) = h((a^2y_0-c)^j/a^m)
       \ll_{D,c}\log H.
\]

The actual relation \(u^j/q^m=A\) now gives the valuation equality
\[
m v_\ell(q)=j v_\ell(u)-v_\ell(A).
\]
For primes \(\ell\notin S\), \(v_\ell(u)=0\), and their total contribution to \(\log q\) is at most \(h(A)/m\). For \(\ell\in S\) with \(v_\ell(u)>v_\ell(c)\), \(m\) is irrelevant: the square-divisor equation directly gives \(2v_\ell(q)\le v_\ell(c)\). For the remaining \(\ell\in S\) use \(|j|\le D\), \(v_\ell(u)\le v_\ell(c)\), and the displayed valuation equality to bound their combined contribution by \(D\log|c|+\sum_{\ell\in S}|v_\ell(A)|\log\ell\ll_{D,c} \log H\). (The full sum of absolute prime log valuations of a rational is at most \(2h(A)\).) Thus \(\log q\ll_{D,c}\log H\). From \(|j|\ge1\) and the Archimedean identity \(j\log|u|-m\log q=\log|A|\), we obtain \(\log|u|\ll_{D,c}\log H\). Finally \(|C|=|u+c|/q^2\le|u|+|c|\). This proves (1) on the exceptional branch without invoking a strong effective theorem.

The conclusion controls the coefficient complexity of *any* moving bounded-degree nonvertical polynomial relation between an actual square divisor and its cofactor, on a fixed shifted integral \(S\)-unit family. It does not assert that such a low-complexity relation exists for an unrestricted prime-square owner.


## 5. Variable support and the entire shifted factorial family

The same proof is uniform in the set of rational primes \(S\), with its dependence made explicit by the named effective Siegel input. Namely let \(u\) now be an arbitrary nonzero integer, not assumed supported on a predetermined set. With the same hypotheses on the actual cofactor and nonvertical relation, take \(S\) to be the prime divisors of \(|u|\) (empty when \(|u|=1\)). Then
\[
\boxed{\quad
\log\max(2,|u|,q,|C|)
\ll_{D,c} \log H+\log\operatorname{rad}|u|.
\quad}                                                     \tag{3}
\]
As before, this bound uses the named effective Siegel theorem on the hyperbolic branch; the elementary exceptions need no such input.

Indeed, all factor-height, singular-point and projection estimates in §§2–3 depend only on \(D,c\). The plane coordinates \(q,C+\eta/u\) are \(S\)-integral for the chosen variable set, and in the displayed effective Siegel bound the only dependence on \(S\) is the additive term \(\sum_{p\in S}\log p=\log\operatorname{rad}|u|\), multiplied by a degree-dependent constant. The elementary monotone height deduction for \(q,C,u\) remains unchanged. In the exceptional monomial branch of §4, the bound actually has no dependence on \(S\): the sum over its primes with \(v_\ell(u)>v_\ell(c)\) contributes at most \(\frac12\log|c|\) to \(\log q\), and over the other primes the sum of \(v_\ell(c)\log\ell\) is at most \(\log|c|\), while all valuations of \(A\) sum in absolute log weight to at most \(2h(A)\). The rest of that argument applies verbatim. The singular-point and constant-\(f\) branches also had no dependence on \(S\). This proves (3).

In particular let \(u=n!\) and fix \(c\ne0\). For all sufficiently large actual rows \(q^2 C=n!+c\) and every moving bounded-degree nonvertical polynomial relation through \((q,C)\), we have
\[
\log H\ \ge\ \delta_{D,c}\,n\log n
\]
for some positive constant \(\delta_{D,c}\). In fact Stirling gives \(\log(n!)\sim n\log n\) whereas the elementary Chebyshev estimate gives \(\log\operatorname{rad}(n!)=\sum_{p\le n}\log p=O(n)\). Substituting in (3) and absorbing the linear term yields the asserted inequality. This applies to every actual square divisor \(q\), prime or composite, with no owner-height restriction. A fixed relation may instead have vertical factors; their finitely many values of \(q\) are bounded, and for actual exterior owner primes \(q>n\) none can apply eventually. Thus, using the named checked effective theorem with the same interpretation qualification, the full shifted factorial family eventually escapes every fixed nonzero algebraic relation for exterior square-owner/cofactor pairs. More generally any sequence with \(\log\operatorname{rad}|u|=o(\log|u|)\) has the moving-relation bound \(\log H\gg_{D,c}\log|u|\), subject to nonverticality.

This is an arithmetic height obstruction for a genuine original-row cofactor, not a transfer to another factorial row. It is not an exclusion of arbitrary large square divisors: absent a sufficiently low-degree low-height algebraic relation, the estimate says nothing about the existence of an owner. The underlying effective theorem, not only classical Siegel, is essential to the uniform variable-support conclusion.
