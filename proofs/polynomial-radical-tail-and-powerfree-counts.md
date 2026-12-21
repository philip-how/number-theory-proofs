# A radical-deficit tail and power-free values of a fixed polynomial

*AI-assisted proof note. Uses the independently checked truncated Vojta theorem over the rationals. The argument here is not itself Lean-formalized. The factorial applications concern shared prime squares and movable shifts, not isolated fixed-shift owners.*

Let \(F\in\mathbb Z[T]\) be a fixed nonconstant separable polynomial. For \(F(n)\ne0\), set
\[
 \Delta_F(n)=\log|F(n)|-\log\operatorname{rad}|F(n)|.
\]
For every \(\epsilon>0\), uniformly for \(0\le s\le1\) and integer intervals \(I\subset[X,2X]\) of length \(H\ge1\),
\[
 \#\{n\in I:F(n)\ne0,\ \Delta_F(n)\ge s\log X\}
 \ll_{F,\epsilon} 1+H X^{-s+\epsilon}.
\tag{1}
\]
In particular on \([X,2X]\) this is \(O_{F,\epsilon}(X^{1-s+\epsilon})\). For fixed \(s>1\) there are no such rows for sufficiently large \(X\), by the [one-variable radical bound](factorial-growing-window-shared-prime-packing.md). The same count applies to rows with \(b^e\mid F(n)\) for some positive integer \(b\ge X^\theta\), where \(e\ge2\) and \(s=(e-1)\theta\le1\). The integer \(b\) need not be prime.

For fixed \(e\ge2\), the \(e\)-free count in the same interval is
\[
 \#\{n\in I:F(n)\ne0,\ |F(n)|\text{ is }e\text{-free}\}
 =H\prod_p\left(1-\frac{\rho_F(p^e)}{p^e}\right)
       +O_{F,e,\epsilon}(H^{1/e}X^\epsilon),
\tag{2}
\]
where \(\rho_F(d)\) counts roots modulo \(d\). We count \(H\) integer positions in \(I\); changing endpoint conventions costs \(O(1)\). Here \(e\)-free means not divisible by the \(e\)-th power of any prime. The formula permits a zero local factor. For \(H\ge X^\lambda\) with any fixed \(\lambda>0\), the error can be written \(O_{F,e,\lambda,\epsilon}(H^{1/e+\epsilon})\). Dyadic summation gives the prefix count through \(X\) with error \(O_{F,e,\epsilon}(X^{1/e+\epsilon})\). See [Granville](https://dms.umontreal.ca/~andrew/PDF/polysq3.pdf) for the squarefree-value asymptotic using rational abc. The projective/grid approach to the integer case has a precedent in [Powerful Numbers Under Vojta’s Conjecture](https://www.alphaxiv.org/abs/2612.powerful-numbers-vojta-spacing). This note applies such an approach to fixed separable polynomials and derives the stated error by divisor truncation; no priority is claimed.

For factorials, if \(p^2\) at a bounded lag divides both fixed shifted values with the same fixed squarefree shift, then the start row \(n\) satisfies \(p^2\mid P_h(n)-1\) with \(p>n\), outside finitely many rows. The transfer \(P_h-1\) is separable. Thus the number of such start rows through \(X\) is \(O_\epsilon(X^\epsilon)\) for every \(\epsilon>0\), uniformly over any fixed finite lag menu. The same holds with finite signed shift menus for transfers of adjusted square depth as in the [factorial transfer note](factorial-polynomial-spacing-shared-square-primes.md). No implication about a prime dividing only one row follows.

## A projective arrangement adapted to short intervals

Use \(r\ge2\) coordinates, where \(r\) will be a fixed integer. Write \([W:X_1:\cdots:X_r]\) on \(\mathbb P^r\) and \(x_i=X_i/W\) on the affine chart. Put \(a_1=0\) and choose integers \(a_2,\ldots,a_r\) so that the sets of roots of \(F(T+a_i)\) are pairwise disjoint. Such a choice is possible by avoiding finitely many differences at each step. Let \(D_0\) be the reduced union of \(W=0\), the hyperplanes \(X_i-\alpha W=0\) for each root \(\alpha\) of \(F\) and each \(i\), and
\[
 X_i-X_1-a_i W=0,\qquad 2\le i\le r.
\]
The union is defined over \(\mathbb Q\). It has simple normal crossings over the affine chart: an active subset of the last hyperplanes identifies a set of shifted coordinates \(x_i-a_i\) with \(x_1\). At most one root hyperplane can then be active in that component, by disjointness of the translated root sets; every remaining coordinate can have at most one active root hyperplane of its own. These equations have independent normals. At \([0:1:\cdots:1]\) no root hyperplane is present and the infinity hyperplane and the \(r-1\) shifted hyperplanes have independent normals, for instance in the chart \(X_1=1\).

Choose a projective log resolution \(\pi:Y\to\mathbb P^r_{\mathbb Q}\) that is an isomorphism over this simple-normal-crossings open set (see [Bierstone–Milman, resolution preserving simple normal crossings](https://arxiv.org/abs/1107.5595)). Let \(D\) be the reduced total transform. The difference between \(K_Y+D\) and \(\pi^*(K_{\mathbb P^r}+D_0)\), for compatible canonical representatives, is supported in the exceptional divisors. Here
\[
 K_{\mathbb P^r}+D_0\sim (r\deg F-1)\mathcal O(1),
\]
since \(D_0\) has degree \(r\deg F+r\). Take \(A=\pi^*\mathcal O(1)\), which is big.

Fix \(0<\beta<1\). Lift integer tuples \(x_i\) belonging to one interval of length \(X^\beta\) in \([X,2X]\). Their projective height is \(\log X+O(1)\). The exceptional corrections to the height are \(O(1)\) uniformly for these tuples: at infinity the points converge uniformly to the simple-normal-crossings point \([0:1:\cdots:1]\), away from the resolution centers; at all good finite primes their reductions lie in the affine chart, where no resolution took place. At the finitely many other finite primes the lifted integral chart values lie in a compact subset disjoint from the exceptional divisors, giving bounded local terms there too. Hence on these tuples
\[
 h_{K_Y+D}=(r\deg F-1)\log X+O(1),\qquad h_A=\log X+O(1).
\]
Omit the archimedean place and finitely many bad finite places. At good places the truncated count is at most the radical log of \(\prod_i F(x_i)\prod_{i\ge2}(x_i-x_1-a_i)\): the unit affine denominator \(W=1\) meets neither the infinity divisor nor an exceptional divisor, and a prime meeting any other component is counted once. In particular it is at most
\[
 \log\operatorname{rad}\left|\prod_i F(x_i)\right|+(r-1)\beta\log X+O(1).
\]
We exclude the vanishing of that displayed product of markers and differences.

Apply the bounded-degree-one part of the truncated Vojta inequality, with \(A\) as above and any fixed positive allowance \(\lambda\). See the [checked statement, especially lines 318–325](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/statements/VojtaConjecture.lean), its [proof wrapper](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/projects/06-vojta/src/Statements/VojtaConjectureProved.lean), and [the independent checks, item 39](https://math.mit.edu/~drew/alpoge-anon-claude/). Both fields are \(\mathbb Q\), so the discriminant term is zero. Outside a fixed proper closed subset, the preceding bounds give
\[
 \log\left|\prod_i F(x_i)\right|-
 \log\operatorname{rad}\left|\prod_i F(x_i)\right|
 \le [1+\lambda+(r-1)\beta]\log X+O(1).
\tag{3}
\]

## Counting marked values

The left-hand side of (3) is at least \(\sum_i\Delta_F(x_i)\), since the radical of a product divides the product of the radicals. Thus it is at least \(rs\log X\) if all \(r\) coordinates are marked as in (1). Assume \(0<\epsilon<s\), since otherwise (1) is trivial. Take \(\beta=s-\epsilon\) and choose fixed \(r\), independently of \(s\), large enough that \((r-1)\epsilon>1+\lambda\). Then
\[
 rs>1+\lambda+(r-1)\beta .
\]
This holds for every \(s>\epsilon\). Thus every tuple of \(r\) marked rows from one interval of length \(X^\beta\) lies on the exceptional set or an omitted divisor. In the affine chart their union is contained in the zero locus of a fixed nonzero polynomial, say of degree \(J\); include all excluded factors if necessary. If there were at least \(r(J+1)\) marked rows in an interval, choose \(r\) disjoint sets of \(J+1\) such rows. The polynomial could not vanish on their Cartesian product, by the univariate root bound successively in each variable. This contradiction gives \(O_{F,\epsilon}(1)\) marked rows per interval. Covering \(I\) with \(O(1+H/X^\beta)\) intervals proves (1). The constants are uniform in \(s\), since the arrangement and exceptional polynomial are fixed, and \(\beta\le1-\epsilon\) makes the convergence to the infinity point uniform. If \(b^e\mid F(n)\), its prime valuations give \(\Delta_F(n)\ge(e-1)\log b\) and hence the stated divisor version.

## From the tail to the power-free asymptotic

Use the identity \(\mathbf1_{m\text{ is }e\text{-free}}=\sum_{d^e\mid m}\mu(d)\) for \(m>0\). Put \(Y=H^{1/e}\) and truncate the divisor sum at \(d\le Y\). A row with nonzero truncation error has \(d^e\mid F(n)\) for some \(d>Y\); hence its deficit is at least \((e-1)\log Y\). Apply (1) with \(s=(e-1)\log Y/\log X\), using a smaller error allowance. This gives \(O(H^{1/e}X^\epsilon)\) such rows. The absolute error in one row is at most the divisor function of \(|F(n)|\), which is \(O_{F,\epsilon}(X^\epsilon)\) with arbitrarily small exponent. These observations bound the total truncation error by \(O_{F,e,\epsilon}(H^{1/e}X^\epsilon)\).

For squarefree \(d\), CRT and simple-root lifting outside the finitely many primes dividing the leading coefficient or discriminant give \(\rho_F(d^e)\ll_{F,e,\epsilon}d^\epsilon\). Counting residue classes in the truncated sum gives the main term
\[
 H\sum_{d\le Y}\frac{\mu(d)\rho_F(d^e)}{d^e}
\]
with error \(O_{F,e,\epsilon}(Y^{1+\epsilon})\). The finitely many rows with \(F(n)=0\) cost at most the same error when removed in this step. Extending the sum to infinity costs \(O_{F,e,\epsilon}(HY^{1-e+\epsilon})\). The infinite sum is the absolutely convergent Euler product in (2). Both errors have the claimed size at \(Y=H^{1/e}\).

The same asymptotic and error hold for simultaneous \(e\)-freeness of any fixed finite list of separable polynomials, with \(\rho(p^e)\) counting the union of their root classes. Use a Möbius variable \(d\) whose prime factors all divide at least one of the values to depth \(e\). Since \(d\) is squarefree when \(\mu(d)\ne0\), deleting the finitely many primes dividing contents, leading coefficients, discriminants or distinct-factor resultants only changes it by a bounded factor. At every remaining prime the \(e\)-th power divides the evaluation of the reduced product of all distinct primitive factors. Thus an omitted \(d>Y\) still forces a deficit at least \((e-1)\log Y-O(1)\) in that fixed separable product. Apply (1) to the product; the row error is bounded by the divisor count of the product of the values. CRT with the union of local roots gives the same rounding and series truncation bounds.

## A smaller moving shift for a squarefree factorial prefix

**Later quantitative improvement:** the [explicit packing argument](factorial-effective-prefix-and-contact-packing.md) obtains the full simultaneous prefix count at \(\log X=(\sqrt{1350}+o(1))\log(N!)/\sqrt{\ell_4(N!)}\), with \(\ell_4\) denoting four iterated base-two logarithms. This makes the qualitative shrinking exponent below explicit and also covers signed menus and prime shifts in the unsigned case.

For every fixed \(\gamma>0\), the [factorial prefix estimate](squarefree-factorial-and-dyadic-prefixes-short-shifts.md) holds uniformly already for \(X\ge (N!)^\gamma\). Specifically put \(T_0=0,\ T_j=j!\) for \(1\le j\le N\), let \(b_p\) be the number of distinct \(-T_j\) modulo \(p^2\), and put \(\mathfrak S_N=\prod_p(1-b_p/p^2)\). Then as \(N\to\infty\),
\[
 \#\{X\le c<2X:c+T_j\text{ squarefree for every }0\le j\le N\}
 =(1+o(1))X\mathfrak S_N .
\tag{4}
\]
Thus the least successful squarefree base shift is \((N!)^{o(1)}\) in the sense that it is at most \((N!)^\gamma\) for every fixed \(\gamma>0\) and all sufficiently large \(N\), by applying (4) with a smaller fixed exponent. The base may still change with \(N\).

Only the large-square tail in the earlier proof changes. In the row interval starting at \(Z=X+T_j\), a prime \(p>\sqrt X\) with \(p^2\mid m\) supplies deficit \(\Delta_T(m)>\tfrac12\log X\) for the linear polynomial \(T\). Apply (1) to the interval of length \(X\) in \([Z,2Z]\), with \(s=(\log X)/(2\log Z)\), to count \(O_\gamma(X^{3/4})\) such integers: \(Z\le X+N!\ll_\gamma X^{\max(1,1/\gamma)}\), so choose the allowance in (1) sufficiently small in terms of \(\gamma\). For \(Y<p\le\sqrt X\) the elementary bound is \(O(X/(Y\log Y)+X^{1/2})\). Thus all rows together lose at most
\[
 O_\gamma\!\left(\frac{NX}{Y\log Y}+NX^{3/4}\right)
\]
to primes above \(Y\).

For completeness, \(b_p\le\min(N+1,2p)\) for odd primes, since \(n!\equiv0\bmod p^2\) for \(n\ge2p\); modulo four the choice \(c\equiv1\) is allowed. Mertens' bound gives \(\mathfrak S_N\gg(\log(2N))^{-2}\). Choose \(Y=N^2\). In the small-prime count, truncate Bonferroni at orders of size \(C\log\log(3N)\) on the two sides. CRT gives the local product for each intersection, with rounding error at most the product of its forbidden residue counts. The accumulated rounding error is \(\exp(O(\log N\log\log(3N)))\); the relative truncation error before division by \(\mathfrak S_N\) is at most \(S^J/J!\), where \(S=\sum_{p\le Y}b_p/p^2=O(\log\log(3N))\) and \(J\) is the chosen order. Taking \(C\) large makes it \(o((\log(2N))^{-2})\). The Euler tail is \(O(N/(Y\log Y))\). Since \(X\ge(N!)^\gamma\), all errors are \(o(X\mathfrak S_N)\), proving (4). This does not supply a single ordinary integer shift for infinitely many factorial rows.
