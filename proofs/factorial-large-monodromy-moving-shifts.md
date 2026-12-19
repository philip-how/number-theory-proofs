# Moving factorial shifts with large geometric monodromy

*AI-assisted proof note, unconditional.* Fix \(P\in\mathbb Z[T]\) of degree \(d\ge7\) whose geometric monodromy on the roots of \(P(T)-v\) is \(A_d\) or \(S_d\). Fix a polynomial height bound \(X^A\). For each \(\epsilon>0\), there are \(O_{P,A,\epsilon}(X^\epsilon)\) rows \(X\le n\le2X\) of
\[
 P(Z)-V=U n!,\qquad Z,V\in\mathbb Z,\quad |V|\le X^A,\quad U\in\mathbb Q^\times
 \text{ of height }\le X^A.
\]
There is no hypothesis on the arithmetic group at the actual specialization. For example, combined with lower-degree results and composition, this gives the row bound for every fixed polynomial of degree a power of two at least two, and every fixed polynomial of degree 12 or 14. It is a polynomial-factorial count, not a squarefreeness theorem.

As usual take a fixed affine normalization to a monic integral depressed \(F\), with integral moving parameter \(v\) and rescaled multiplier of polynomial height. Critical values can be omitted since there are only finitely many, each counted by the [uniform polynomial-factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md). Let \(G\) be the generic arithmetic group and \(G_{\mathrm{geom}}\) the geometric group. The arithmetic group is \(A_d\) or \(S_d\).

## 1. Integral parameters on specialization covers

For a subgroup \(H\le G\), an unramified specialization with group contained in a conjugate of \(H\) gives a rational point of the finite cover with generic fiber \(G/H\): that specialization fixes one label. If the connected cover over \(\mathbb Q\) has a nontrivial constant field, it has no such rational points. In particular, for subgroups that can contribute, \(G_{\mathrm{geom}}\) acts transitively on \(G/H\), and the geometric degree is the full index \([G:H]\). Equivalently one can discard geometrically split covers after normalization.

Above \(v=\infty\) the geometric inertia is a \(d\)-cycle. Thus a cover of geometric degree greater than \(2d\) has at least three geometric poles of \(v\). Siegel gives finiteness of its points with integral \(v\): the normalization away from the poles is finite over the affine \(v\)-line, so after finitely many fixed denominators are cleared, an integral \(v\) gives an \(S\)-integral point. The same reasoning works with another integral parameter whose infinity inertia is trivial: degree at least three then suffices.

We use this observation for the following subgroup types.
* A stable subset of \(k\) roots with \(2\le k\le d-2\) has full geometric cover degree \(\binom dk>2d\). This gives only finitely many such \(v\).
* A transitive imprimitive group preserves equal-size blocks. A block size \(k\ge3\), \(k\le d/2\), has partition orbit size at least \(\binom dk/(d/k)=\binom{d-1}{k-1}\ge(d-1)(d-2)/2>2d\), by counting a distinguished block. For block size two the number of matchings is \((d-1)!!>2d\) for even \(d\ge8\). The even group has the same orbit sizes since an odd transposition within one block fixes a partition. This also gives only finitely many shifts.
* A primitive arithmetic group not containing \(A_d\) has large index by [Bochert's theorem, stated and proved in this form by Sambale](https://sambale.be/pdfs/blichfeldt.pdf#page=3): its index in \(S_d\) is at least \(\lfloor(d+1)/2\rfloor!\). For \(G=S_d\) this exceeds \(2d\) for \(d\ge7\). For \(G=A_d\) divide by 2, sufficient from \(d=9\) onward. Degree eight cannot have generic \(A_8\), since infinity gives an odd 8-cycle. In degree seven use [Butler–McKay, Table 7A](https://oeis.org/A000637/a000637_1.pdf#page=15): the largest proper primitive subgroup of \(A_7\) has order 168 and index 15, still greater than 14. Thus every proper primitive case not containing \(A_d\) gives only finitely many shifts.

The remaining possibilities are an irreducible polynomial with arithmetic group \(S_d\) or \(A_d\), and one rational root with an irreducible factor of degree \(d-1\).

## 2. Irreducible specializations with large group

All good primes \(q\le y=X/(\log X)^3\) see a root by the factorial equation, since its factorial valuation overwhelms the polynomial-height denominator of \(U\). The normal field has polynomially bounded discriminant and there are only \(O(\log X)\) bad primes. The [derangement-fiber argument](factorial-alternating-symmetric-field-sieve.md#1-absence-of-derangements-forces-an-exceptional-field) using Lemke Oliver–Thorner–Zaman makes each such field exceptional, since the \(d\)-cycle and the cycle type \((2,d-2)\) give derangements of opposite parity. There are \(O_\eta(X^\eta)\) exceptional normal fields for every \(\eta>0\). The [fixed-field root count](factorial-alternating-symmetric-field-sieve.md#2-a-fixed-field-has-few-roots-of-constant-term-shifts) gives \(X^{o(1)}\) integral shifts per field, uniformly over the boundedly many degree-\(d\) subfields. The pure-power polynomial is not in the stipulated geometric monodromy case.

## 3. One rational root

Let \(t\in\mathbb Z\) be that root, so \(v=F(t)\). Over the parameter \(t\) the residual polynomial \((F(T)-F(t))/(T-t)\) has geometric group \(S_{d-1}\) or \(A_{d-1}\), the geometric point stabilizer. At \(t=\infty\) its roots have ordinary Laurent expansions over \(\mathbb Q(\zeta_d)((1/t))\), with leading terms \(t\zeta_d^i\) for \(i\ne0\). Thus geometric inertia at \(t=\infty\) is trivial. Any residual specialization group not containing \(A_{d-1}\) has index at least three in its relevant arithmetic group (the only index-two subgroup of the symmetric group is alternating, and the alternating group is simple). The specialization cover has at least three geometric poles of the integral parameter \(t\); the constant-field check applies as before. Siegel bounds these cases by a finite set of \(t\).

For residual group \(S_m\) or \(A_m\), \(m=d-1\), consider primes \(q\le y\) where the residual factor has no root. At good such primes the full factorial valuation goes into \(Z-t\), except for the multiplier loss. Hence
\[
 \sum_{\substack{q\le y\\\text{residual Frobenius deranges}}}\frac{\log q}{q}
 \ \le\ (1/d+o(1))\log X
\]
by \(v_q(n!)\ge n/q-1\) and \(\log|Z-t|\le(1/d+o(1))n\log n\). For a nonexceptional residual normal field this is impossible: the two opposite-parity derangement classes of types \(m\) and \((2,m-2)\) have relative fiber fractions \(2/m\) and \(1/(m-2)\), respectively, both strictly greater than \(1/d\). In the simple case use the even one. Fiber Chebotarev and partial summation above \(X^\delta\) for sufficiently small fixed \(\delta>0\) give the contradiction. Thus the residual fields are again exceptional.

Their fixed-field root count with the rational root omitted is the [homogeneous Newton-form variant](factorial-moving-sextic-shifts.md#1-two-tools-for-exceptional-fields-and-integral-parameters). Indeed if \(\alpha\) is a degree-\(m\) root then \(t=-\operatorname{Tr}\alpha\), and the first nonzero lower nonconstant coefficient of \(F\) fixes the nonzero value of \(\operatorname{Tr}(\alpha^j)+(-\operatorname{Tr}\alpha)^j\). The Laurent root asymptotics and rational approximation argument give \(X^{o(1)}\) roots per fixed field; for \(j=2\) use the quadratic form and its integral polar pairing in the difference-of-squares step. This counts \(v=F(t)\) as well.

All but finitely many viable shifts are thus covered by \(O_\eta(X^\eta)\) exceptional fields with \(X^{o(1)}\) shifts per field. For each shift the uniform factorial bound gives \(O((\log X)^2)\) rows. This proves the theorem. For the composition examples in the introduction, geometric imprimitivity reduces by [normalized Lüroth](factorial-sextic-cofactor-owners.md#1-geometrically-imprimitive-case) to a lower outer degree with polynomial-height data. In the primitive case use the generic full-cycle and infinity-normalizer argument of the [odd-degree proof](factorial-odd-degree-cofactor-owners.md#2-generic-primitive-groups) to discard proper projective groups in those even degrees. The degrees two, four, six and seven already have unconditional base counts.
