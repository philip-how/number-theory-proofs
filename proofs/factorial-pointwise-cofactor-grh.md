# A pointwise GRH exclusion for polynomial cofactors of shifted factorials

*AI-assisted proof note. The results below use GRH for Dedekind zeta functions; the final quadratic refinement also uses abc.* Fix \(d\ge2\). There is a constant \(a_d>0\) such that, for all sufficiently large integers \(n\), the equation
\[
 n!+c=Bf(Y),\quad Y\in\mathbb Z,\quad B\in\mathbb Z_{>0},\quad
 c\in\mathbb Z\setminus\{0\},\quad f\in\mathbb Z[T],\ \deg f=d
\]
has no solutions under both of these conditions:
\[
 \log\big(2+B+|c|+\|f\|_\infty\big)\le a_d\sqrt n,\qquad
 \exists q>d\ {\rm prime}:\ q\nmid c\,{\rm lc}(f),\quad d\nmid v_q(B).
 \tag{1}
\]
The coefficients, shift and multiplier may all move. In particular, for \(d\ge3\) and \(B=M^2\), any rough squarefree owner \(M>1\) for fixed \(f,c\) automatically supplies the second condition once \(n\) is large. This upgrades the [abc-free sparse-row result](factorial-superpolynomial-cofactor-owner-bounds.md) to a pointwise conclusion in a larger range but is not a squarefreeness result for arbitrary cofactors.

## 1. A derangement from one ramified prime

Put \(A={\rm lc}(f)\) and \(P_0(T)=f(T)-c/B\). At a prime \(q\) in (1), the constant term has valuation \(-v_q(B)\), the intermediate coefficients are integral, and the leading coefficient is a unit. The Newton polygon consists of one segment. Every root has valuation \(-v_q(B)/d\notin\mathbb Z\). The polynomial is separable: the leading coefficient of \(f'\) is a \(q\)-unit, so every critical point is \(q\)-integral and its image under \(f\) cannot equal \(c/B\). 

Let \(K/\mathbb Q\) be the normal splitting field and \(G\le S_d\) its group on the roots. At \(q\) the wild inertia is trivial since \(q>d\), so the inertia subgroup is cyclic. Its generator fixes no root: the fixed field of inertia in the local splitting field is unramified and all valuations in it are integral. Thus the fraction of derangements in \(G\) is at least \(1/d!\). This does not use irreducibility or the classification of any polynomial group.

Write \(h=\log(2+B+|c|+\|f\|_\infty)\). The scaled polynomial \((AB)^d P_0(Z/(AB))/A\) is monic integral with \(\log\)-height \(O_d(h)\), and its splitting field has \(\log |D_K|\ll_d h\): choose an integral primitive element whose coordinates are a bounded linear combination of scaled roots, avoiding the finitely many hyperplanes where two conjugates coincide, and bound its polynomial discriminant. The same height bound applies to the nonzero discriminant of the scaled polynomial. Every prime \(\ell\le n\) away from \(AB\) and that discriminant sees a root, by reducing the given factorial equation. Its Frobenius consequently cannot be a derangement. The omitted primes have total \(\log\ell\)-weight \(O_d(h)\).

## 2. A smooth prime count with \(\sqrt n\) logarithmic height

Fix a nonzero nonnegative \(g\in C^\infty_c((1/2,1))\) and use the weight \(g(\ell/n)\log\ell\). For a subfield \(E\) of \(K\), the [smoothed Dedekind explicit formula](https://arxiv.org/abs/1312.4465) under GRH gives
\[
 \sum_{\mathfrak p,\ j\ge1} \log N\mathfrak p\,g((N\mathfrak p)^j/n)
 =n\int_0^\infty g(t)\,dt+O_{d,g}(\sqrt n\log(e|D_E|)).
\]
Indeed the pole contributes the displayed main term; on GRH a zero contributes \(n^{1/2+i\gamma}\widehat g(1/2+i\gamma)\), where the Mellin transform decays rapidly. The [unit-interval zero counts](https://arxiv.org/abs/1407.1375) are \(O_d(\log(e|D_E|)+\log(3+|\gamma|))\), yielding the error. The remaining gamma and trivial-zero terms are smaller for this fixed \(g\). Degree-\(\ge2\) prime ideals and powers with \(j\ge2\) cost \(O_d(\sqrt n\log^2 n)\) in total. Omitting ramified rational primes costs \(O_d(\log(e|D_K|))\).

For completeness no Artin holomorphy is required in passing to the derangement count. For each conjugacy class of cyclic subgroups \(H\le G\), let \(F_H\) be the number of fixed cosets for the action on \(G/H\). Evaluations of these functions at generators of the cyclic subgroup representatives give a triangular matrix in order of subgroup size: an entry is nonzero exactly when the subgroup of the generator is subconjugate to \(H\). The diagonal entries are nonzero. The functions \(F_H\) thus span all class functions constant on generators of the same cyclic subgroup, including the derangement indicator. Away from ramified primes \(F_H({\rm Frob}_\ell)\) counts the degree-one primes of \(K^H\) above \(\ell\). By the discriminant formula in towers, \(\log|D_{K^H}|\le\log|D_K|\). Taking the indicated fixed linear combination of the smooth prime sums yields expected derangement weight at least
\[
 \frac n{d!}\int_0^\infty g(t)\,dt
    -O_{d,g}\big(\sqrt n\log(e|D_K|)+\sqrt n\log^2 n\big).
\]
Here the main-term coefficient is the mean of the indicator because every transitive coset character has mean one. All constants are uniform over \(G\le S_d\). Choose \(a_d\) sufficiently small; the lower bound then exceeds the total weight of the omitted primes for all large \(n\). This contradicts the good-prime root condition and proves (1). In fact GRH for the normal splitting field's Dedekind zeta function suffices in this argument, since the subgroups \(H\) used above are cyclic and \(\zeta_{K^H}\) is a factor of \(\zeta_K\) with entire complementary Hecke factors.

## 3. The quadratic case when \(B=M^2\)

For fixed \(f(Y)=aY^2+bY+d_0\) and fixed shift \(c\), complete the square:
\[
 z^2=U n!+V,\quad z=M(2aY+b),\quad U=4a,\quad V=4ac+(b^2-4ad_0)M^2.
\]
Suppose \(\log M\le a_0\sqrt X\) for \(n\in[X,2X]\) and \(a_0>0\) small enough. A negative \(U\) is impossible for large \(X\), and \(V=0\) is impossible by using a prime in \((n/2,n]\) not dividing \(U\). At every prime \(\ell\le X\) not dividing \(2V\), the prime sees \(V\) as a nonzero square. For the signed squarefree part \(D\) of \(V\), a nontrivial quadratic character is impossible: apply the same smoothed formula to the quadratic field and to \(\mathbb Q\), or take the indicator of the nontrivial class. The conductor has logarithm \(O_{f,c}(1+\log M)\), and the excluded primes dividing \(2V\) weigh \(O_{f,c}(1+\log M)\). Thus \(D=1\) and \(V=w^2\), \(w\ge1\).

Under GRH alone this gives \(O_{f,c}((\log X)^2)\) distinct rows. In the [rational sign-vector argument](factorial-moving-multiplier-near-squares.md#counting-rows-of-a-given-class-rational-sign-vectors) take \(x=|z|/w\), \(\mu=U/w^2\), and \(D=1\). All height losses are \(O_{f,c}(\sqrt X)=o(X)\). On each block of size at most \(X/(10\log(2X))\), the off-diagonal sign-vector inner product is at most \(X/10+o(X)\), while the common \(2\)-coordinate contributes at least \((\log 2+o(1))X\). Comparing the sum of the Gram entries to this common coordinate gives \(O(\log X)\) distinct root magnitudes per block. If the same \(x\) occurs at two rows \(m<n\), then \(n!/m!\) is a rational square because \(U\) is fixed. Its integrality makes it an integer square, and [Erdős–Selfridge](https://www.renyi.hu/~p_erdos/1975-46.pdf) rules this out for \(n-m\ge2\). Each magnitude counts at most two rows.

If one uses the [independently checked ClassicalABC inequality](https://math.mit.edu/~drew/abc/) in addition, the conclusion in this quadratic case is pointwise. The positive terms \(|z|-w\), \(2w\), \(|z|+w\) give an additive triple, with the outside product \(U n!\). Divide by their common gcd, at most \(2w\). The log of the resulting largest term is \((1/2+o(1))n\log n\), whereas the radical is at most \(\operatorname{rad}(U n!)\operatorname{rad}(2w)=\exp(O_{f,c}(n))\). This contradicts abc. No assertion here covers arbitrary cofactors, even under both inputs.
