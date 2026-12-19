# Sparse moving cubic factorial equations and cubic cofactors at actual square owners

*AI-assisted proof note. Both counts are unconditional.* These are restrictions on polynomial shapes, not general square-divisor exclusions.

**Theorem 1 (moving cubic shifts).** Fix a cubic \(P\in\mathbb Z[T]\), \(A>0\), and \(\epsilon>0\). In \(X\le n\le2X\), the equation
\[
 P(Z)-V=U n!
\]
with \(Z,V\in\mathbb Z\), \(|V|\le X^A\), and nonzero rational \(U\) of height at most \(X^A\), has \(O_{P,A,\epsilon}(X^\epsilon)\) tuples \((n,Z,U,V)\) if the linear coefficient of the depressed cubic is nonzero. If that coefficient vanishes, it has \(O_{P,A}(1)\) eligible **rows**. In particular there is no hypothesis that \(P(T)-V\) has a rational root.

**Theorem 2 (actual owners).** Fix \(c\ne0\), \(A,B>0\), and \(r\ge2\) with \(3\nmid r\). For a cubic \(f\in\mathbb Z[T]\) of height at most \(X^B\), write \(a_3\) for its leading coefficient and \(a,b\) for its depressed linear and constant coefficients as in Section 3. Assume \(a\ne0\), and either \(r\) is even or \(f\) is squarefree as a polynomial. Then the number of triples \((n,p,Y)\) with
\[
 X\le n\le2X,\quad n<p\le X^A,\quad p\text{ prime},\quad Y\in\mathbb Z,\qquad
 n!+c=p^r f(Y)
\]
is \(O_{c,A,B,r,\epsilon}(X^\epsilon)\), uniformly in \(f\). For \(r=2\) and a fixed cubic this covers all polynomial owner sizes. For a pure shifted cube (\(a=0\)) the earlier odd-power theorem gives \(O(1)\) rows, uniformly and simultaneously over polynomial-height data.

For example, fix \(c\ne0\), \(A>0\) and \(0\le\beta<1/2\). On a density-one set of rows there is no prime \(n<p\le n^A\) with \(p^2\mid n!+c\) whose cofactor has the form \(Y^3+aY+b\) with integral \(Y,a,b\) and \(\max(|a|,|b|)\le n^\beta\). In a dyad the number of exceptions is \(O_{c,A,\beta,\epsilon}(X^{2\beta+\epsilon})\), since one can sum Theorem 2 over the coefficient menu. The same reasoning allows any prescribed menu of \(O(X^\theta)\) polynomial-height cubics with \(\theta<1\).

## 1. Small primes force rare cubic splitting fields or rare quadratic resolvents

The analytic input is the effective Chebotarev theorem for fibers of [Lemke Oliver–Thorner–Zaman, Theorem 3.10](https://arxiv.org/pdf/2012.14422), with \(G=S_3\), unique minimal nontrivial normal subgroup \(N=A_3\), and \(k=\mathbb Q\). Their Hypothesis \(\mathbf T(G,N)\) holds here by Theorem 5.6 (also \(N\) is solvable). For normal fields \(K\) of discriminant at most \(Q\), outside \(O_\gamma(Q^\gamma)\) fields, the count of 3-cycle primes up to \(t\) equals \(2/3\) of the split-prime count in the quadratic resolvent, up to \(O_\gamma(t e^{-c_\gamma\sqrt{\log t}})\), for every \(t\ge(\log D_K)^{486/\gamma}\). The constant \(2/3\) is the fraction of the even subgroup formed by the two 3-cycles.

In either application below, the cubic polynomial has rational coefficients of polynomial height, can be made monic integral by a polynomial-height change of variable, and has a root modulo every prime \(q\le y=X/(\log X)^3\) outside \(O(\log X)\) primes dividing its discriminant or coefficients cleared in the change of variable. A prime outside this bad set therefore cannot have Frobenius a 3-cycle. Its normal splitting field has polynomial discriminant \(D_K\le X^C\) for a fixed \(C\): one can choose a primitive element as a bounded integral linear combination of the three integral roots, and bound its conjugates and then its polynomial discriminant. Thus, for any desired \(\epsilon>0\), the exceptional normal fields number \(O_\epsilon(X^{\epsilon/4})\) on choosing \(\gamma\) sufficiently small.

Let \(D\) be the signed squarefree discriminant class of the cubic and \(\chi_D\) its quadratic character. For a nonexceptional \(S_3\) field, at \(z=X^{1/2}\) the number of \(q\le z\) with \(\chi_D(q)=1\) is \(O_\gamma(z e^{-c_\gamma\sqrt{\log z}}+\log X)=o(z/\log z)\). Prime divisors of the conductor give only \(O(\log X)\) zeros. Almost all primes of \([z/2,z]\) therefore have \(\chi_D(q)=-1\), uniformly.

Write \(X^{C'}\) for a polynomial upper bound on the conductors. Choose a fixed integer \(k>4C'+1\). Take the indicator of products of \(k\) distinct primes from \([z/2,z]\); their number is \(M\asymp_k z^k/(\log X)^k\) and every product is at most \(z^k\). For each candidate character, all but \(o(M)\) products have character value \((-1)^k\). Its sum against the indicator has absolute value \((1-o(1))M\). The ordinary Dirichlet large sieve bounds the sum of squared character sums by \(O((z^k+X^{2C'})M)\). Thus only \(O((\log X)^k)\) character classes are possible outside the exceptional fields. The cyclic irreducible cubic case has square discriminant \(D=1\), which can simply be added to this list.

## 2. Arbitrary moving shifts of a fixed cubic

The rational-root cases were proved by an elementary amplified character sieve in the [reducible moving cubic note](factorial-reducible-moving-cubic-shifts.md). A fixed affine change reduces the other cases to \(w^3+a w-v=u n!\) with \(w,v\) integral, \(a\) fixed, \(u\) rational and all data except \(w,n\) of polynomial height. If \(a=0\), clearing the denominator of \(u\) after reversing signs if necessary reduces to the [moving odd-power theorem](factorial-moving-odd-power-dyadic-count.md); the zero residual gives an immediate prime valuation 1 contradiction. Assume \(a\ne0\) and that \(T^3+aT-v\) is irreducible. Every \(q\le y\) sees a root, since \(v_q(n!)\ge\lfloor n/q\rfloor\) outweighs the polynomial-height denominator of \(u\).

For a fixed signed class \(D\) obtained in Section 1, write \(-4a^3-27v^2=D s^2\). Then
\[
 (27v)^2+27D s^2=-108a^3.
\]
There are \(O_a(\log X)\) such \(v\) of polynomial height, uniformly in \(D\). If \(-27D\) is a square, factor the two integral linear terms, whose product is the fixed nonzero right-hand side. Otherwise \(27v+s\sqrt{-27D}\) is a quadratic integer of fixed nonzero norm. There are boundedly many ideals of that norm; the two embeddings are polynomially bounded above and, by the norm, bounded below by a negative power of \(X\). In a real quadratic field, units have logarithmic spacing uniformly bounded below, since a nontrivial unit of absolute value greater than 1 is bounded away from 1; in an imaginary quadratic field the unit group is bounded. This proves the count.

For an exceptional normal field from Section 1, there are at most three cubic subfields \(F\). Such a polynomial root \(\alpha\in\mathcal O_F\) has \(\operatorname{Tr}(\alpha)=0\), \(\operatorname{Tr}(\alpha^2)=-2a\ne0\), and polynomially bounded embeddings. These conditions admit \(O_a(\log X)\) elements uniformly in \(F\). Here is an elementary trace-form justification. On a \(\mathbb Z\)-basis of the trace-zero lattice, the trace-square form is a nondegenerate integral binary quadratic form. For any nonzero value \(m=-2a\), its vectors of content \(g\) satisfy \(g^2\mid m\). After dividing by \(g\), treat primitive vectors of a fixed value \(m'\ne0\). Extend each to an oriented integral basis. The transformed binary form has leading coefficient \(m'\); make its middle coefficient canonical modulo \(2|m'|\) by adding a multiple of the first vector to the second. Its discriminant is fixed and determines the last coefficient. Hence there are at most \(2|m'|\) proper integral isometry orbits. In the definite case the proper isometry group is cyclic of order at most 6 (integer trace). In the indefinite case the coordinates of the embeddings are \(x,-x/2+iy,-x/2-iy\), and the form is \(3x^2/2-2y^2\). In real isotropic coordinates an orientation-preserving isometry scales the coordinates by \(\lambda,\lambda^{-1}\). The integer trace of a lattice isometry gives a uniform positive lower bound on \(|\log|\lambda||\) when \(|\lambda|\ne1\); the \(|\lambda|=1\) possibilities are only \(\lambda=\pm1\). Both isotropic coordinates are polynomially bounded above and below, the latter from their fixed nonzero product. Thus each orbit contains only \(O(\log X)\) such vectors. This includes rationally split indefinite forms. The resulting bound counts the possible \(v\), since \(\alpha\) determines its minimal polynomial.

We have bounded the number of \(v\) by \(O_\epsilon(X^{\epsilon/3})\), increasing constants and absorbing logs, and for each \(v\) the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) yields \(O((\log X)^2)\) pairs \((n,w)\); \(u\) is determined by these. This proves Theorem 1.

## 3. Actual prime-power owners of cubic cofactor shape

Write \(f(T)=a_3T^3+a_2T^2+a_1T+a_0\) and \(w=3a_3Y+a_2\). Then
\[
 27a_3^2 f(Y)=w^3+a w+b,\qquad a=9a_3a_1-3a_2^2,\qquad b=27a_3^2 a_0-9a_3a_1a_2+2a_2^3 .
\]
Let \(C=27a_3^2c\ne0\). Primes \(p>n\) dividing \(6c a_3\) number \(O_{B,c}(1)\) for each \(f\); for them the uniform polynomial-factorial bound already gives \(O((\log X)^2)\) pairs in total. For the remaining primes, the test cubic is \(T^3+aT+b-C/p^r\). Since \(p\nmid C\) and \(3\nmid r\), its Newton polygon at \(p\) is a single segment from \((0,-r)\) to \((3,0)\). All roots have valuation \(-r/3\), so the cubic is irreducible and \(p\) ramifies in its normal splitting field. This follows because a proper factor over \(\mathbb Q_p\) would have constant coefficient of nonintegral valuation, and because an unramified extension has integer value group. Multiplying the root by \(p^r\) gives a monic integral polynomial of polynomial height. For all \(q\le y<n<p\), the original factorial equation gives a root modulo \(q\) of the rational cubic polynomial. Excluding the discriminant and any primes at which the integral change of variable fails omits only \(O(\log X)\) primes. Thus Section 1 applies.

Every exceptional normal field supports only \(O(\log X)\) possible owners \(p\), because each divides its polynomially bounded discriminant. For a fixed allowed discriminant class \(D\), clear the discriminant denominator \(p^{2r}\) to get
\[
 D s^2=A_0 p^{2r}+B_0 p^r+C_0,\quad
 A_0=-4a^3-27b^2,\quad B_0=54bC,\quad C_0=-27C^2 .
\]
If \(A_0\ne0\), the norm identity
\[
 (2A_0 p^r+B_0)^2-4A_0D s^2
 =B_0^2-4A_0C_0=-432a^3 C^2\ne0
\]
has polynomial-height data. If \(A_0=0\), then \(B_0\ne0\); for even \(r\) use
\[
 (B_0 p^{r/2})^2-B_0 D s^2=-B_0 C_0\ne0 .
\]
In either case, a square coefficient factors the norm equation into two integer factors. Otherwise each solution is a quadratic algebraic integer of fixed norm for this \(f,p\)-family, of polynomial height in \(X\). The number of possible ideals is \(X^{o(1)}\) by the divisor bound applied to the absolute norm (at most two prime ideals over each rational prime). The polynomially bounded embeddings and units give an extra \(O(\log X)\) factor as above. Thus for each \(D\) there are \(X^{o(1)}\) possible primes \(p\), uniformly for all fixed polynomial height bounds. Together with exceptional fields this gives \(O_\epsilon(X^{\epsilon/2})\) candidate \(p\) after adjusting exponents. For each \(p\), the [uniform polynomial-factorial count](factorial-polynomial-uniform-count-and-multiplicities.md) applied to \(p^r f(Y)-c=n!\) gives \(O((\log X)^2)\) pairs \((n,Y)\). This proves the claimed count.

Finally, if \(a=0\), then
\[
 (p^r w)^3=(27a_3^2p^{2r})n!+p^{2r}(C-bp^r).
\]
If the residual vanishes, valuation 1 at a prime in \((n/2,n]\) avoiding the polynomial-height multiplier rules out a cube. Otherwise the remaining parameters meet the polynomial-height hypotheses. The moving odd-power theorem bounds the number of rows simultaneously, even over a menu of such shifted pure cubes. No step in these arguments excludes square owners with unstructured cofactors.

### Rough composite owners

Theorem 2 also counts \((n,M,Y)\) with \(M\le X^A\) an integer greater than one, \(n!+c=M^r f(Y)\), and \(M\) cube-free with every prime factor larger than \(n\) and coprime to \(6c a_3\). At each \(q\mid M\) the Newton slope is \(-r v_q(M)/3\) with denominator 3, so the field is irreducible and every such \(q\) ramifies. A field of discriminant \(\le X^{O(1)}\) has only boundedly many ramified primes greater than \(n\ge X\). It supplies only boundedly many cube-free \(M\) supported on those primes. The equations for the quadratic resolvent and the per-polynomial counting step use \(M\) in place of \(p\) without change. This extension applies to simultaneous prime-power owners, still under the same cofactor shape restriction.
