# A Wronskian valuation budget for shifted-factorial square-owner amplifications

AI-assisted proof note, 21 December 2026. This is a limitation of a particular deterministic amplification strategy for fixed \(n!+c\). It does not exclude a square owner. It addresses the geometry of linear forms obtained by choosing polynomial or rational-function coordinates in \(N=n!\) and using their exact vanishing orders at \(0,\infty,-c\), not arbitrary point-dependent arithmetic cancellations.

## 1. Polynomial valuation budget

Let \(V\subset\mathbb Q[X]\) have dimension \(k\ge2\), maximum degree \(D\), and no common polynomial factor. A rational-function coordinate space can be represented this way after multiplication by a common denominator and cancellation of the common factor. At each \(P\in\mathbb P^1(\overline{\mathbb Q})\), let \(a_1(P)<\cdots<a_k(P)\) be the increasing vanishing orders of an adapted basis, viewed as sections of \(\mathcal O(D)\) (so at infinity the order is \(D-\deg f\)). Set
\[
S_P=\sum_i a_i(P),\qquad B=\tfrac12 k(k-1),\qquad w_P=S_P-B .
\]
These weights are nonnegative. For \(c\ne0\), put \(\Delta=kD-S_0-S_\infty\). Then
\[
\Delta\ge0,\qquad S_{-c}\le B+\Delta.
\]
Consequently for \(0\le\lambda<1\),
\[
S_0+S_\infty+\lambda S_{-c}-kD
 \le \lambda B-(1-\lambda)\Delta
 \le \lambda B.
\tag{1}
\]
For \(0<\lambda<1\), attaining the last upper bound requires a monomial coordinate space. The relative bound obtained by dividing by \(D\) is at most \(\lambda k/2\), attained by the full consecutive space of degree at most \(k-1\).

**Proof.** For a basis \(f_1,\ldots,f_k\), its Wronskian is the determinant of the derivatives of orders \(0,\ldots,k-1\). At a finite point \(P\) choose an adapted basis with leading terms \(b_j(X-P)^{a_j}\). The coefficient of the first possible Wronskian term of order \(\sum_j a_j-B\) is \(\prod b_j\) times the determinant of the falling factorials \((a_j)_i\). That determinant is the nonzero Vandermonde in the distinct \(a_j\), since the falling factorials are monic of consecutive degrees. This argument also applies when \(a_j<i\), with falling factorial zero in that entry. A basis change only scales the Wronskian by a nonzero constant. Hence its order at \(P\) is precisely \(w_P\). Choose instead a basis of distinct degrees \(d_1<\cdots<d_k\); the analogous leading term calculation gives Wronskian degree \(\sum d_i-B=kD-S_\infty-B\). Thus the sum of all weights, including infinity, equals \(kD-2B\). In particular \(w_0+w_\infty\le kD-2B\), and \(w_{-c}\le kD-2B-w_0-w_\infty=\Delta\). This proves (1).

For equality, let \(a_i\) be the increasing orders at 0 and \(d_i\) the increasing adapted degrees in \(V\). The subspace vanishing to order at least \(a_i\) has dimension \(k-i+1\), and that of degree at most \(d_i\) has dimension \(i\); their intersection is nonzero. Hence \(a_i\le d_i\) for every \(i\), and \(\Delta=\sum_i(d_i-a_i)\). If \(\Delta=0\), all are equal, so each intersection gives a nonzero multiple of \(X^{a_i}\). Thus \(V\) is spanned by distinct monomials. Conversely a monomial span gives \(\Delta=0\) and \(S_{-c}=B\), the latter by the Wronskian at a nonzero point. Finally \(D\ge k-1\), with equality precisely for the full consecutive polynomial space. \(\square\)

## 2. Interpretation for the factorial square-divisor strategy

At an actual fixed nonzero shift, let \(N=n!\) and \(p>n\) satisfy \(p^e\mid N+c\), \(e\ge2\). Write \(e=v_p(N+c)\) for exact local valuations and \(\lambda=e\log p/\log N\). For a fixed polynomial coordinate basis \(f_j\) as above, evaluate \(\mathbf x=(f_1(N),\ldots,f_k(N))\). Its projective log height is \(D\log N+O_V(1)\): clear integer denominators, then polynomial Bézout gives a nonzero fixed integer divisible by the gcd of the coordinate integers, while the largest absolute coordinate is of order \(N^D\).

Take local linear forms that produce the adapted basis polynomials at \(0\) for rational primes dividing \(N\), at infinity for the real place, and at \(-c\) for the owner \(p\). Normalize each evaluation by the local maximum norm of the original coordinates. At primes dividing \(N\), the summed negative log valuation contribution is \(S_0\log N+O_V(1)\). Indeed a form \(X^a g(X)\) with \(g(0)\ne0\) gives valuation \(a\,v_q(N)\) at primes not dividing its fixed leading-at-zero coefficient after denominator clearing, and the excess at a fixed exceptional prime stabilizes for large \(n\) as \(v_q(N)\to\infty\). Norm normalization changes the sum by a bounded amount from the same gcd bound. At the real place the corresponding contribution is \(S_\infty\log N+O_V(1)\) by polynomial degrees. At the growing owner \(p>n\), eventually all fixed leading Taylor coefficients at \(-c\) are \(p\)-units, so the contribution there is \(e S_{-c}\log p\), up to constant normalization choices.

Hence the leading contribution beyond the \(k\)-times-height threshold is precisely the geometric quantity in (1) times \(\log N\):
\[
\big(\lambda S_{-c}-\Delta\big)\log N
 \le \lambda B\log N.
\]
In particular for \(p\le n^A\) and fixed depth \(e\), the relative excess is \(O_{A,e}(k/n)\). Clever high-degree but low-dimensional coordinates cannot improve this algebraic budget relative to the full consecutive Veronese choice. A fixed positive relative excess at polynomial prime height would require dimension growing on the order of \(n\) within this strategy. This is a geometry-of-vanishing limitation, not an invocation of the Subspace Theorem at varying places or parameters.

The calculation does not bound valuations caused by coefficient choices tuned to the unknown point (or other origin-specific arithmetic unrelated to the stated local orders). Moving-coordinate constructions need separate uniform height and coefficient analyses. In particular the lemma alone implies no exclusion of an actual prime-square divisor.


## 3. Several distinct owner points share the same budget

More generally, for any distinct finite points \(P_j\notin\{0,\infty\}\) and nonnegative \(\lambda_j\) with \(\lambda_{\max}<1\), one has
\[
 S_0+S_\infty+\sum_j\lambda_j S_{P_j}-kD
 \le B\sum_j\lambda_j-(1-\lambda_{\max})\Delta .
\]
Indeed \(\sum_j w_{P_j}\le\Delta\) by the same global Wronskian identity. For neighboring factorial rows written as \(A_j N\), a polynomial coordinate construction restricted to the line \((A_1X,\ldots,A_rX)\) has owner points \(P_j=-c/A_j\) if the effective shift is \(c\). When these points are distinct, the extra vanishing beyond their generic baseline \(B\) uses one common budget. This is an exact polynomial statement for each fixed restriction; it does not supply uniform control of local coefficients or evaluation heights when \(A_j\) depend on the row.
