# Local prime matching by cancelling factorial denominators

This is a matching of prime divisors, not a statement about their multiplicities. It is a local companion to the [short-window matching bound](factorial-short-interval-prime-matchings.md), which builds on the Taylor and valuation ideas in [Convariance, Theorem 1.1](https://hexagonmath.org/pdf/2612.01395v1). Here factorial cancellation disposes of all small primes before counting.

**Fixed menu.** Fix \(k\ge2\) distinct nonzero integers \(c_1,\ldots,c_k\). For integers \(X,H\) with \(1\le H=o(X)\), assign distinct primes to pairs \((n,i)\) with \(X<n\le X+H\), a prime for a pair always dividing \(n!+c_i\) and exceeding \(n\). Apart from \(O_{\boldsymbol c}(H(H+1)/X)\) exceptional rows, at least \(k-1\) shifts in each row can be assigned primes. In particular every row has at least \(k-1\) assignments when \(H=o(\sqrt X)\), with no prime reused anywhere in the window.

**One fixed shift in very short windows.** Fix \(c\ne0\). For each fixed \(0<\eta<1\), uniformly for \(1\le H\le (1-\eta)\log X/\log\log X\), all but at most one row can be assigned distinct primes dividing \(n!+c\) and exceeding \(n\).

### A counting observation

For large \(X\), set \(Q_{ni}=(n!+c_i)/|c_i|\). It is a positive integer, and no prime \(p\le n\) divides it. In fact, if \(p\mid c_i\), then \(v_p(n!)>v_p(c_i)\) for large \(n\); otherwise \(p\mid n!\) implies \(p\nmid n!+c_i\). Also \(\log Q_{ni}=O_{\boldsymbol c}(X\log X)\) in our windows. A ratio of two such integers has prime valuation vector supported at \(p>X\), of \(\ell^1\) norm \(O_{\boldsymbol c}(X)\).

Suppose \(r>0\) such ratios, supported on a common set of \(d\) primes, have distinct products as the individual exponents vary in \(\{0,\ldots,B\}\). For \(0<d<r\), the possible signed vectors of norm at most \(CBrX\) number at most \(2^d\binom{\lfloor CBrX\rfloor+d}{d}\). Comparing logarithms and using \(d\log(r/d)\le r\) gives
\[
(r-d)\log B\le d\log X+O_{\boldsymbol c}(r).
\tag{1}
\]
If \(d=0\) injectivity is impossible; if \(d\ge r\) no count is needed.

### Fixed menu: ratios within each row

Take any subset \(S\) of the shift–row pairs. For each represented row choose one of its shifts as reference and form the ratios \(Q_{ni}/Q_{n,i(n)}\) for the other represented shifts. Their number is \(r=|S|-\#\{\text{represented rows}\}\). Their supports lie in the real-prime neighborhood of \(S\). Choose an integer
\[
q=\left\lfloor\frac{X}{A(H+1)}\right\rfloor,\qquad B=\lfloor X^{q/2}\rfloor ,
\]
where \(A\) is a sufficiently large fixed constant depending only on the menu. We prove the required product injectivity.

A collision yields a relation \(\sum e_{ni}\log Q_{ni}=0\) with \(\sum_i e_{ni}=0\) for each row and \(|e_{ni}|\le k B\); the coefficients on nonreferenced shifts are the original differences of exponents. Substituting \(Q_{ni}=n!(1+c_i/n!)/|c_i|\) cancels \(\log n!\) rowwise:
\[
\sum e_{ni}\log(1+c_i/n!)=\Lambda:=\sum e_{ni}\log |c_i|.
\]
The left side is at most \(O_{\boldsymbol c}(HB/(X+1)!)\) in absolute value. By [Matveev, Corollary 2.3](https://www.mathnet.ru/eng/im314), a nonzero \(\Lambda\) has \(\log|\Lambda|\ge-C_{\boldsymbol c}(1+\log(HB))\): the bases are fixed positive rational integers, and the coefficients after summing rows have size \(O_{\boldsymbol c}(HB)\). This is larger than the logarithm of the upper bound for sufficiently large \(A\), since \(\log B\le X\log X/(2 A(H+1))\). Thus \(\Lambda=0\). For the pair of shifts \(c,-c\) it vanishes directly, and this use of Matveev is unnecessary.

The resulting logarithm sum has zero constant term. Use the consecutive Taylor truncations \(\ell=q-1,\ldots,q+k-1\), exactly as in the [short-window proof](factorial-short-interval-prime-matchings.md#taylor-order-isolation). Explicitly, clear the denominator \(\operatorname{lcm}(1,\ldots,\ell)((X+H)!)^\ell\); the logarithm of the resulting tail bound is at most
\[
-\log((X+1)!)+\ell H\log(X+H)+O_{\boldsymbol c}(\ell\log(2\ell)+\log(HB)).
\]
Here \(\ell H\le X/A+o(X)\), and the error is \(o(X\log X)\) as \(X\to\infty\), except that the displayed upper bound on \(\log B\) and \(\ell\log(2\ell)=O(X\log X/A)\) also suffice when \(H\) is bounded. Each truncation vanishes. Their differences give coefficient vectors \(a_{n,\ell}=\sum_i e_{ni}c_i^\ell\) satisfying \(\sum_n a_{n,\ell}/(n!)^\ell=0\). The earliest nonzero integer coefficient, if any, dominates later ones, since \(\max_n |a_{n,\ell}|\ll_{\boldsymbol c} B(\max_i |c_i|)^\ell\) and ratios of successive \((n!)^{-\ell}\) are at most \(X^{-\ell}\). Vandermonde then gives \(e_{ni}=0\), proving injectivity.

By (1), the real-prime neighborhood of \(S\) has size at least \(r-O_{\boldsymbol c}(H/q)\). Give each row its own dummy neighbor connected to all its shifts. Now every subset has deficiency \(O_{\boldsymbol c}(H/q)=O_{\boldsymbol c}(H(H+1)/X)\). Add a common pool of dummy neighbors of size equal to the actual integer deficiency, and use Hall's theorem. After removing dummy assignments, at most one shift per row is lost to its own dummy, and at most the stated number of rows lose anything further. When the bound tends to zero the integer deficiency is zero.

### A single shift: ratios across rows

Here write \(Q_n=(n!+c)/|c|\). For an arbitrary nonempty subset \(S\) of the rows, choose one reference row \(n_0\) and form \(Q_n/Q_{n_0}\) for the other \(r=|S|-1\) rows. Let \(B=\lfloor\exp(X^{\eta/4})\rfloor\). A collision gives \(\sum_n e_n\log Q_n=0\), with \(\sum_n e_n=0\) and \(|e_n|\le HB\). Therefore
\[
\sum_n e_n\log(1+c/n!)=-\Lambda,\qquad
\Lambda=\sum_{j=1}^H u_j\log(X+j),\quad
u_j=\sum_{n\ge X+j}e_n .
\]
The left side has absolute value at most \(O_c(H^2B/(X+1)!)\). Matveev's same bound, now for at most \(H\) positive rational bases of log height at most \(\log(X+H)\), implies for nonzero \(\Lambda\)
\[
-\log|\Lambda|\ \ll\
2^{6H}(\log(X+H))^H(1+\log(H^2B))
\ \le\ X^{1-3\eta/4+o(1)} .
\]
The inequality follows from \(H\log\log X\le (1-\eta)\log X\). It contradicts the upper bound from the tiny logarithms, so \(\Lambda=0\).

Put \(q=\lfloor X/(4H)\rfloor\). The same denominator estimate at cutoffs \(q-1,q\) (with \(|e_n|\le HB\)) forces both finite sums to vanish, because \(qH\le X/4\), \(\log B=o(X\log X)\), and the fixed-base factor and the lcm have logarithm \(o(X\log X)\). For the lcm one may use \(\log\operatorname{lcm}(1,\ldots,q)=O(q)\), by the classical Chebyshev bound. The difference of the two sums is \(\sum_n e_n c^q/(n!)^q=0\). Since \(q\log X\gg\log(HB)\), the earliest nonzero integer \(e_n\) would again dominate. Thus every \(e_n=0\), and the ratio products are distinct.

Inequality (1) now gives \(d\ge |S|-1\) exactly: the right side is \(O(H\log X)=o(\log B)\) if \(d<r\), impossible. This holds for every subset, including a singleton with the trivial bound \(d\ge0\). Hall's theorem with one common dummy neighbor proves the claim.
