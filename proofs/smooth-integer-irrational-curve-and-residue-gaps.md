# Irrational slopes over smooth backbones and wide residue-constrained root gaps

*AI-assisted proof note. The effective curve argument uses the independently checked Effective Subspace Theorem and quantitative Eisenstein bounds for algebraic power series. The application below excludes actual factors in specified smooth residue classes.*

## A moving algebraic-curve exclusion

Let integers \(U\to\infty\) satisfy \(\log\operatorname{rad}(U)=o(\log U)\). Fix a degree bound and \(\epsilon>0\). Suppose \(\mu\) is a moving irrational real algebraic number of bounded degree and \(h(\mu)=o(\log U)\), and \(x_0\in\mathbb Z\) satisfies
\[
 |x_0-\mu U|\le U^{1-\epsilon}.
\]
For all sufficiently large \(U\) there is no nonzero \(F\in\mathbb Q[X,Y]\) of the fixed bounded degree, with coefficient heights \(o(\log U)\), satisfying \(F(x_0,U)=0\).

Here and below the threshold is uniform along any sequences satisfying the displayed little-oh assumptions. To prove the assertion, let \(H=\log U\) and choose \(B=o(H)\), \(B\ge1\), bounding the logarithmic coefficient sizes after clearing denominators. Rewrite the equation with \(z=1/U\), \(y=x_0/U\), multiplying by an adequate bounded power of \(z\). Choose an irreducible factor \(G(z,y)\) over \(\mathbb Q\) vanishing at the point. Its degrees are bounded and its coefficient heights are \(O(B)\), by the polynomial factor-height bound. If \(G\) involves no \(y\), the elementary bound on its rational root \(z\) is already contradictory.

There is a fixed integer \(l\) (a factorial of the degree bound suffices) such that every branch of \(G(z,y)=0\) near zero is a convergent Laurent series in \(w=z^{1/l}\). Here is the uniform height and size control used with that statement. The leading coefficient and discriminant in \(y\) are nonzero bounded-degree rational polynomials of height \(O(B)\); a punctured disc of radius \(\exp(-O(B))\) avoids their nonzero roots. After the change \(z=w^l\) the monodromy on at most the fixed number of roots is trivial, and the root bound gives a bounded pole order. For every fixed Laurent index range the coefficients have heights \(O(B)\), by the [quantitative Eisenstein theorem of Bilu–Borichev](https://arxiv.org/abs/1112.2290) (one can first multiply \(y\) by a fixed power of \(w\) to use the power-series version on a factor of the transformed polynomial). The field of those coefficients has bounded degree: the automorphisms of \(\overline{\mathbb Q}\) permute the finitely many formal Laurent branches of the rational polynomial. For completeness, on a sufficiently small circle of radius \(\exp(-O(B))\) in \(w\), the leading coefficient is bounded below by its first nonzero term up to a constant factor, and the root bound is \(\exp(O(B))\). Cauchy's formula gives an archimedean remainder after any fixed Laurent cutoff, with the expected next power of \(w\) times \(\exp(O(B))\).

Choose the branch at the given \(w=U^{-1/l}\). It cannot have a pole: its first nonzero negative coefficient has absolute value \(\exp(-O(B))\) or larger, so it would make \(|y|\ge U^{1/l-o(1)}\), whereas \(y=\mu+O(U^{-\epsilon})=U^{o(1)}\). Its constant coefficient \(a_0\) is exactly \(\mu\): the series and the assumed closeness give \(|a_0-\mu|\ll U^{-\min(\epsilon,1/l)+o(1)}\), and a nonzero algebraic difference of bounded degree and height \(o(H)\) cannot be this small. Truncate through the \(w^l\) term and multiply by \(U\). Write \(U=V^l R_0\) with \(R_0\) \(l\)-power-free, so \(\log R_0=o(H)\). We get
\[
 x_0=\sum_{i=0}^l b_i V^{l-i}+O(U^{-1/l+o(1)}),
 \qquad b_i=a_i R_0^{(l-i)/l},\qquad b_0=\mu R_0\notin\mathbb Q.
\]
The coefficient field, even after taking normal closure, has bounded degree and logarithmic discriminant \(o(H)\). This follows by making the finitely many bounded-degree, low-height generators integral by bounded-height denominator factors and using their polynomial discriminants.

Apply the [checked Effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) to the rational vector \((x_0,V^l,V^{l-1},\ldots,1)\). At each infinite embedding use the residual form with the preimages of the \(b_i\) under that embedding, and the monomial coordinates as the remaining forms. The list is bounded, the forms are independent, and the residual has the same small absolute value at every infinite place. At the finite primes dividing \(V\) use coordinate forms, canceling the infinite monomial factors; the unnormalized product is at most \(U^{-[K:\mathbb Q]/l+o(1)}\). Normalization gives a fixed extra approximation exponent. The projective height is comparable to \(H\) because the vector includes \(V^l\) and 1, while the selected finite prime logs and coefficient and discriminant terms are \(o(H)\). Hence the effective threshold holds with room to spare. Normalize one relation coefficient to 1 and take field traces to get a nonzero rational relation of coefficient heights \(o(H)\). Its coefficient on \(x_0\) cannot be zero, since a nonzero bounded-degree rational polynomial of such small height cannot vanish at \(V=U^{1/l-o(1)}\). Thus \(x_0\) equals a rational polynomial of degree at most \(l\) in \(V\). Comparing leading coefficients with the displayed approximation forces its rational leading coefficient to equal \(b_0\): a nonzero algebraic difference of height \(o(H)\) dominates every lower term. This contradicts \(b_0\notin\mathbb Q\).

## Wide residue-constrained factor gaps

Fix \(e,j\ge1\), an integer \(1\le L\le j+1\), and \(0\le\omega\le1\). Take \(N\to\infty\) with \(\log\operatorname{rad}(N)=o(\log N)\), \(x=N^{1/(e+j)}\), and a positive moving rational scale \(\lambda\) of height \(o(\log N)\). Write \(N=R U^{e+j}\) and assume \(\alpha=R^{1/(e+j)}\) irrational. Let \(z\ne0\) and \(t\ne0\) be integers with log heights \(o(\log N)\). Suppose \(W^L\mid N\), \(W\ge x^\omega\), and \(\gcd(z,W)=1\). Put
\[
 S=\frac{j(j+1)(j-1)}6+\frac{L(L-1)}2 .
\]
Then there is no actual divisor \(p^e\mid N+t\) satisfying \(p\equiv z\bmod W\) and \(|p-\lambda x|\le x^\rho\), for any fixed
\[
 0<\rho<\min\!\left(1,\frac{1+\omega(S+L)}{S+j+1}\right).
\]
The modulus is a genuine restriction; this is not a gap for all primes. For \(W\ge x^{1-o(1)}\) and \(L=j+1\), any fixed \(\rho<1\) works. At \(e=1\) this excludes ordinary divisors in the residue condition, not only repeated factors.

Let \(p_0=p-z,\ q=(N+t)/p^e\). As in the [stationary Taylor expansion](smooth-shifted-integer-divisor-root-windows.md), approximate \(q\) by the degree-\(j\) Taylor polynomial in \(p\) over \(K=\mathbb Q(\alpha)\). Its homogeneous coefficients at powers \(p^iU^{j-i}\) are fixed integer multiples of \(\lambda^{-e-i}\alpha^{j-i}\); write \(c_j\) for the rational coefficient of \(p^j\). The Taylor error has size
\[
 U^{o(1)}\big(|p-\lambda x|^{j+1}/U+|t|/U^e\big).
\]
Define \(A_{L-1}(p_0)\) as the truncated polynomial for \(t(z+p_0)^{-e}\) at \(p_0=0\), and \(B_{L-1}(p_0)\) as the truncation of \(c_j(z+p_0)^j\), both through degree \(L-1\). Choose an integer \(D\) of log height \(o(H)\) clearing their denominators and that of \(c_j\), and set
\[
 q'=D\big(q-c_jp^j-A_{L-1}(p_0)+B_{L-1}(p_0)\big).
\]
This integer is divisible by \(W^L\): \(p\) is a unit there, \(p^e q\equiv t\bmod W^L\), and each truncated expansion is valid since \(W\mid p_0\) and the inverse expansion uses only denominators dividing a power of \(z\). No coprimality of \(D,W\) is needed for the conclusion after clearing.

Use the integer vector containing \(q'\), \(1\), and the monomials \(p_0^k U^{\ell-k}\) for \(1\le\ell\le j,\ 0\le k<\ell\), also adding \(p_0^\ell\) for \(1\le\ell<L\). The approximating Taylor expression for \(q'\) is linear in these coordinates: replacing \(p\) by \(p_0+z\) creates the indicated lower-degree blocks, and the subtracted pure powers from the residue condition have degrees at most \(L-1\). Its form heights are \(o(H)\). At infinity use the residual form and transform each degree-\(\ell\) block triangularly into \(U^{\ell-h}(p_0-\lambda\alpha U)^h\) for the corresponding \(h\). Choose the twists of \(\alpha\) as in the [higher-root proof](smooth-shifted-integer-divisor-root-windows.md). At all primes dividing \(N\) use coordinate forms. The \(U\)-powers cancel between infinity and the finite places. The additional factors coming from \(p_0^k\) and \(q'\) at those finite places give \(W^{-(S+L)}\) per absolute degree, whereas the centered infinite factors cost at most \(x^{\rho S+o(1)}\). Including the Taylor error, the unnormalized product is bounded by a fixed negative power of \(U\), by the displayed bound on \(\rho\); the \(t/U^e\) term only decreases the exponent. The vector height is of order \(H\) since it contains \(U,1\), and the remaining threshold terms are \(o(H)\). The checked theorem and trace descent produce a rational relation with coefficient heights \(o(H)\).

A relation independent of \(q'\) is a nonzero polynomial in \(p_0,U\), since the monomials are distinct. Otherwise it expresses \(q\) as a rational polynomial \(Q_0(p_0,U)\) of bounded degree with coefficient heights \(o(H)\). Multiplication by \((p_0+z)^e\) gives a polynomial equation
\[
 (p_0+z)^e Q_0(p_0,U)-R U^{e+j}-t=0 .
\]
This polynomial is not identically zero, by evaluation at \(p_0=-z\). Both alternatives contradict the moving-curve exclusion with slope \(\mu=\lambda\alpha\), since \(p_0=\mu U+O(U^{\rho+o(1)})\), \(\rho<1\), and \(U\) has smooth backbone. Thus the claimed wide residue window contains no actual divisor of the indicated depth.

## Rational centers: square-divisor gaps without an irrationality assumption

For \(e\ge2\), **the wide residue gap above holds without assuming \(\alpha\) irrational**. More generally the curve argument proves a parametrization statement before the irrational-slope contradiction: whenever \(F(x_0,U)=0\) along the indicated bounded-degree, small-height family and \(x_0=U^{1+o(1)}\), write \(U=R_0 V^l\) as in the proof. Then \(x_0=P_0(V)\) for a rational polynomial \(P_0\) of degree at most \(l\) and coefficient heights \(o(\log U)\). This is the conclusion of the traced relation and does not rely on the irrationality of the leading coefficient; the bounded Laurent branch and the approximation through \(w^l\) still hold. In the divisor application \(x_0=p_0\), so \(p=P_0(V)+z\) is a polynomial value of size \(U^{1+o(1)}\).

Clear the denominators of \(P_0(T)+z\) to obtain an integral polynomial \(P_1\) of degree at most \(l\), of log coefficient height \(o(\log U)\), with \(P_1(V)\) an integral multiple of \(p\). The target is the value at \(V\) of the squarefree polynomial
\[
 M(T)=R R_0^{e+j}T^{l(e+j)}+t .
\]
It is squarefree over \(\mathbb Q\) because \(t\ne0\), and has coefficient heights \(o(\log U)\). Let \(G\) be the primitive common factor of \(P_1\) and \(M\) (up to constant); then \(\deg G\le l\). The polynomials \(P_1^e\) and \(M/G\) are relatively prime. Their nonzero resultant has logarithmic size \(o(\log U)\) by the bounded degrees and heights. Therefore
\[
 \gcd\bigl(|P_1(V)|^e,|M(V)|\bigr)
 \le |G(V)|\,\big|\operatorname{Res}(P_1^e,M/G)\big|
 \le U^{1+o(1)}.
\]
But \(p^e\) would divide that integer gcd and has size \(U^{e+o(1)}\), a contradiction. This covers rational and irrational centers uniformly for repeated divisors. For \(e=1\) the same comparison forces \(\deg G=l\), since a lower-degree factor contributes at most \(U^{1-1/l+o(1)}\). A surviving ordinary divisor in a rational-center case must therefore come from a polynomial factor of the binomial \(M\), with roots of equal complex modulus and root-of-unity ratios.

A power-series argument with the Subspace Theorem is a standard Diophantine technique; compare [Corvaja–Zannier's use of expansions for integral points](https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p09.pdf). Here the varying curve and its coefficients are controlled by the explicit height threshold and the quantitative power-series estimates.

## A polynomial parametrization statement without a slope restriction

In fact the curve proof yields the following form. Let \(U\to\infty\), \(\log\operatorname{rad}(U)=o(\log U)\), and let a nonzero moving rational polynomial \(F(X,Y)\) of fixed bounded degree have coefficient heights \(o(\log U)\). If \(F(x_0,U)=0\) with \(x_0\in\mathbb Z\), then for some bounded positive integer \(l\), on writing \(U=R_0 V^l\) with \(R_0\) \(l\)-power-free, there is a rational polynomial \(P\) of bounded degree and coefficient heights \(o(\log U)\) such that
\[
                      x_0=P(V),\qquad F(P(Z),R_0 Z^l)\equiv0.
\]
In particular no point \(x_0\) is possible if the moving curve admits no such polynomial branch. The degree bounds depend only on the initial degree bound.

Indeed, \(F(X,U)\) is a nonzero polynomial for large \(U\): each nonzero coefficient polynomial in \(U\) has its highest term dominate the others. A root bound therefore gives \(|x_0|\le U^{A}\) for any fixed integer \(A>\deg F\) once \(U\) is large. In the curve proof now use \(y=x_0/U^A\), which is bounded, instead of \(x_0/U\). The chosen Puiseux branch has no pole for the same reason, and truncating its series through index \(A l\) gives
\[
 x_0=\sum_{i=0}^{Al} b_i V^{Al-i}+O(U^{-1/l+o(1)}).
\]
Apply the same effective argument using \(V^{Al},\ldots,1\); all dimensions remain bounded. Trace yields \(x_0=P(V)\) with small-height rational coefficients. Finally, if \(F(P(Z),R_0Z^l)\) were a nonzero polynomial, its degree would be bounded and its coefficient heights \(o(\log V)\), so at \(Z=V\) the leading term would strictly dominate. This proves the polynomial identity.

For example, let \(G(U)\ne0\) be a value of a fixed-degree moving polynomial with coefficient heights \(o(\log U)\), and let \(g\ge2\) be fixed. If \(G\) has a nonzero root of multiplicity not divisible by \(g\), the logarithmic size of the \(g\)-free part of \(G(U)\) is bounded below by a positive multiple of \(\log U\) along any such smooth sequence. Otherwise pass to a subsequence with \(G(U)=D x_0^g\), \(D\) of log height \(o(\log U)\), and apply the parametrization to \(DX^g-G(Y)=0\). In the resulting identity \(D P(Z)^g=G(R_0 Z^l)\), every nonzero root of \(G\) retains its multiplicity under the power substitution, a contradiction. This does not bound each individual repeated prime divisor.
