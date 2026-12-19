# Superpolynomial bounds for fixed polynomial cofactors of shifted factorials

*AI-assisted proof note, unconditional.* Fix \(c\in\mathbb Z\setminus\{0\}\) and \(f\in\mathbb Z[T]\) of degree \(d\ge2\). For every \(\epsilon>0\) there exists \(a=a(f,c,\epsilon)>0\) such that only \(O_{f,c,\epsilon}(X^\epsilon)\) rows \(X\le n\le2X\) admit
\[
 n!+c=M^2 f(Y),\quad Y\in\mathbb Z,\qquad
 1<M\le \exp\!\left(a\frac{(\log X)^2}{\log\log X}\right),
\]
where \(M\) is squarefree and every prime dividing \(M\) exceeds \(n\). This includes a single prime owner. In particular a fixed sufficiently small \(a>0\) gives a density-zero exception set, and below any \(\exp(o((\log X)^2/\log\log X))\) cap the count is \(X^{o(1)}\). These are cofactor-shape bounds: they do not control arbitrary square divisors of a fixed shifted factorial. The separate [all-size classification using checked abc](factorial-all-size-cofactor-classification-abc.md) treats powerful multipliers without any height cap.

## 1. Exceptional fields in a shrinking rectangle

Put \(L=\log X\), \(J=L^2/\log L\), and \(H=aJ\), with \(0<a\le1\) fixed. We replace the field-sieve input in the [all-degree proof](factorial-all-degree-cofactor-owners.md), leaving its group and invariant arguments unchanged. Monic integral scaling of \(F(T)-C/M^2\), and formation of the discriminants of its splitting field and the bounded-degree auxiliary fields, cost \(O_{f,c}(H)\) in logarithmic height. For instance, use a primitive integral linear combination of the scaled roots with bounded coefficients; one can avoid the finitely many hyperplanes in which two conjugates coincide using a bounded integer grid. The discriminant of its polynomial bounds the field discriminant. Put \(Q=\exp(C_0 H)\) with a fixed sufficiently large \(C_0\).

In each field-sieve application over \(\mathbb Q\), the group \(G\) is fixed, has a unique minimal nontrivial normal subgroup \(N\), and satisfies Hypothesis \(\mathbf T(G,N)\) of [Lemke Oliver, Thorner and Zaman](https://arxiv.org/pdf/2012.14422) (LOTZ), by the same checks as in the polynomial-size proof. The intersection multiplicity in their Theorem 6.1 is one: for distinct \(G\)-fields a proper normal intersection is contained in both \(N\)-fixed fields. With the theorem's \(\varepsilon=1\) fixed, choose
\[
 \delta=K_0\frac{\log L}{L},\qquad T=\exp(\sqrt L).
\]
The number of fields for which \(\zeta_K/\zeta_{K^N}\) has a zero at \(\Re s\ge1-\delta,\ |\Im s|\le T\) is
\[
 \ll_G (QT^{|G|})^{9|G|\delta}(\log QT)^{C_G}
 \le \exp\!\left(O_{f,c,K_0}(H\log L/L)\right)X^{o(1)}.             \tag{1}
\]
No constant in the theorem is taken at an \(X\)-dependent value of its \(\varepsilon\).

Here is the prime-count consequence with uniform constants. By LOTZ Lemma 5.5 the rectangle is zero-free for each Hecke \(L\)-function induced from a nontrivial one-dimensional character as used in their Hypothesis \(\mathbf T\) expansion. For each such function put \(E(x)=\min(\delta\log x,\log T)\). Every nontrivial zero \(\beta+i\gamma\) satisfies \((1-\beta)\log x+\log(|\gamma|+3)\ge E(x)\). In the proof of LOTZ Lemma 7.3 this is the only use of the shape of the zero-free region: take its smoothing width \(x^{-1/4}+\min(1/8,8e^{-E(x)/4})\). Lemma 7.2 bounds each smoothed zero term with \(|\rho|\ge1/4\) by \(O(xe^{-E(x)/2}(|\gamma|+3)^{-2})\). The unit-interval zero count is \(O_G(\log(D_K(|\gamma|+3)))\); the small-zero, contour and smoothing terms are \(O_G(x^{3/4}+xe^{-E(x)/4})\), as in that proof for \(x\ge\max(3,(\log D_K)^4)\). This gives the weighted bound \(O_G(xe^{-E(x)/4}\log(eD_K)+x^{3/4})\), hence the unweighted bound with \(x/\log x\) and \(E(x)/8\) in its main error by partial summation, using \(E(\sqrt x)\ge E(x)/2\). The terms below \(\sqrt x\) are negligible by the trivial bound.

The trace expansion (LOTZ (7.4) and Section 9) thus gives the usual quotient-fiber main term with error \(O_{f,c}(xL^{-10})\), uniformly for \(X^{1/4}\le x\le X\), by taking the fixed \(K_0\) sufficiently large. Primes excluded by normalization, ramification, or a polynomial discriminant number \(O_{f,c}(H)\), negligible on this interval. The top-field and resolvent-field deductions, including the two-stage \(S_4\) or \(A_4\) argument, need only this error, not a main term for an uncontrolled varying quotient.

## 2. Quadratic character and label counts

In the cubic and Dickson cases, outside the exceptional fields, the [cubic](factorial-cubic-cofactor-field-sieve.md#1-small-primes-force-rare-cubic-splitting-fields-or-rare-quadratic-resolvents) and [prime-degree](factorial-prime-degree-cofactor-owners.md#2-geometrically-affine-polynomials) arguments force a quadratic character to be \(-1\) on all but \(O(L^{-5})\) of the primes of the chosen test bin, respectively all primes or a fixed progression. In the [rational quartic resolvent case](factorial-all-degree-cofactor-owners.md#rational-resolvents-in-degree-four), the block-sign character is \(+1\) on the bin away from the bad primes, and no field-sieve step is needed. In each case the conductor is at most \(Q_\chi=\exp(C_1 H)\) for fixed \(C_1\).

At bin scale \(z\asymp X^{1/2}\) (or \(z\asymp X\) for the rational resolvent), choose \(k=\lceil2\log Q_\chi/\log z\rceil+2\) and the common support \(\mathcal S\) of products of \(k\) distinct test primes. A bin has \(\gg z/\log z\) primes; hence
\[
 |\mathcal S|\gg (c_1 z/(k\log z))^k,\qquad
 \mathcal S\subset[1,z^k],\qquad Q_\chi^2\le z^k .
\]
Here \(k=O(1+H/L)\), so all but \(o(1)\) of the products have the prescribed sign to the \(k\)-th power, by the union bound on the \(k\) entries. The character sum over \(\mathcal S\) therefore has absolute value at least \(|\mathcal S|/2\). The multiplicative large sieve bounds the number of possible primitive quadratic characters by \(O(z^k/|\mathcal S|)\), which is \(\exp(O_{f,c}(H\log L/L))X^{o(1)}\). The trivial class can be included separately.

The fixed-norm quadratic equations in the cubic and Dickson arguments each give \(O_{f,c}(1+H)\) labels per class: complete the square in \(M^2\) for a nonzero leading coefficient and multiply by the coefficient of \(M^2\) in the linear case. In both cases the resulting norm is fixed and nonzero. There are boundedly many ideals of this absolute norm in a quadratic field and \(O(1+H)\) choices of generator per ideal by the uniform separation of unit logarithms; if the norm expression splits over \(\mathbb Q\), integer factorization gives the bound directly. The pure shifted cubic is covered by the binomial field argument with fixed cyclotomic fiber, rather than a moving odd-power estimate. For the quartic block-sign case the square class directly determines \(M_-\) for each fixed \(d_0\), and a cubic then gives at most three options for \(M_+\).

A top exceptional field has \(O_{f,c}(H/L)\) possible ramified primes exceeding \(X\); all prime factors of a candidate \(M\) must be among them. Thus each field supplies at most \(\exp(O_{f,c}(H/L))\) squarefree labels. A quartic's exceptional cubic resolvent field instead gives \(O_{f,c}(1+H)\) labels by the [fixed-field dyad argument](factorial-quartic-cofactor-owners.md#3-few-owner-labels-in-any-fixed-exceptional-cubic-field). In the separable-limit case of that argument the scalar congruence is injective modulo each prime \(q\mid M_0\) because \(u_0\notin q\mathcal O_F\), as witnessed by the two unit local roots of its monic equation. Since \(M_0\) is squarefree, the congruence fixes the scalar modulo \(M_0\). The double- and triple-limit arguments only use integral labels and the fixed trace-square. This does not assume the owner support ramifies in the cubic field.

## 3. Putting the bounds together

In degree two, write \(f(Y)=a_2Y^2+a_1Y+a_0\). Completing the square gives
\[
 [M(2a_2Y+a_1)]^2=4a_2 n!+4a_2c+(a_1^2-4a_2a_0)M^2 .
\]
The residual has \(\log^+\) height at most \(2aJ+O_{f,c}(1)\). The [moving square theorem](factorial-moving-multiplier-near-squares.md) (including its zero-residual case) gives a row bound \(O_{f,c,a,\eta}(X^{a+\eta})\) for any \(\eta>0\) by taking an arbitrarily small slack in the residual exponent. A negative multiplier is impossible for large \(X\). Compositions use the fixed residue-class reduction to lower-degree integral outer polynomials; no owner-label count is needed in the quadratic base.

In all remaining branches, the invariant-integrality, archimedean boundedness and Siegel-finiteness parts of the all-degree proof are independent of the owner cap. The preceding field and character estimates give \(\exp(O_{f,c}(H\log L/L))X^{o(1)}\) labels in the branches that use them. For each such \(M\), the coefficients of \(M^2 f(Y)-c\) have logarithmic height \(O_{f,c}(H)=o(X)\), so the [uniform polynomial factorial bound](factorial-polynomial-uniform-count-and-multiplicities.md#a-uniform-dyadic-count) gives \(O_{f,c}((\log X)^2)\) pairs \((n,Y)\). Choosing \(a\) small enough relative to the fixed constants and \(\epsilon\), and then absorbing the logarithms, proves the row bound.

## 4. An all-size corollary for repeated factors, using abc

This section is separate from the abc-free bounds above. Let \(r\) be the degree of the squarefree part of the fixed polynomial \(f\) over \(\mathbb Q\). If \(r<d\), the [ClassicalABC inequality checked by Sutherland](https://math.mit.edu/~drew/abc/#classicalabc) rules out all sufficiently large rows \(n!+c=M^2 f(Y)\), with **no** owner cap, squarefreeness condition on \(M\), or roughness condition.

Indeed put \(N=n!+c>0\) for large \(n\); a solution has \(f(Y)>0\). The product of the distinct fixed irreducible factors shows \(\operatorname{rad}(f(Y))\ll_f (1+|Y|)^r\ll_f f(Y)^{r/d}\); the second estimate follows from the leading term and the finitely many small inputs with \(f(Y)>0\). Therefore
\[
 \operatorname{rad}(N)\ll_f M(N/M^2)^{r/d}\le N^{\max(1/2,r/d)} .
\]
Here \(1\le M\le \sqrt N\), and the two endpoint exponents are obtained according to the sign of \(1-2r/d\). On the other hand divide the equation \(n!+c=N\) by \(\gcd(n!,c)\), fixed in size, and move the negative term if necessary. The positive coprime abc triple has largest term \(\asymp_c n!\), and radical at most \(\operatorname{rad}(n!)\operatorname{rad}(|c|)\operatorname{rad}(N)\). The first two factors are \(\exp(O_c(n))=N^{o(1)}\). Since \(\max(1/2,r/d)<1\), the abc inequality with a sufficiently small fixed exponent increment contradicts this radical bound for large \(n\). This corollary does not handle separable \(f\) at all sizes.
