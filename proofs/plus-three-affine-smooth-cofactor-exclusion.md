# Near-quadratic prime exclusions in affine cofactor families for \(2^n+3\)

*AI-assisted proof note. These exclusions concern actual integers \(2^n+3\) in a specified prime cofactor family. They do not bound arbitrary large square divisors.*

Fix a finite list \(\mathcal F\) of integer pairs \((u,v)\) with \(v\ne0\), and \(0<\varepsilon<1\). For all but \(X^{1-\varepsilon/3+o(1)}\) integers \(X/2\le n\le X\), there is no prime
\[
 X<p\le X^{2-\varepsilon},\qquad p\mid 2^n+3
\]
such that for some \((u,v)\in\mathcal F\),
\[
 g=\gcd(p-1,u+vn)\ \ge X^{1-\varepsilon/3},
 \qquad (p-1)/g\ \text{has no prime factor exceeding }\log X .
\]
The exponent gap also gives relative density one among prime \(n\). This is an actual first-level exclusion, so squares at ordinary and common-Wieferich primes in this family are both excluded.

## General count

Take \(P>X\), \(1\le G\le P\), and a menu \(\mathcal M\) of positive integers. For each candidate require a \(g\ge G\) dividing both \(p-1\) and \(u+vn\), and \(e=(p-1)/g\in\mathcal M\). In particular, \(g\) may be the full gcd. Set
\[
 W=\sum_{\mathcal F}(1+|u|+|v|),\quad
 V=\sum_{\mathcal F}(1+|u|+|v|)|v|,\quad
 S=\sum_{\substack{e\in\mathcal M\\ e\le P/G}}e .
\]
The number of affected rows with a genuine divisor \(X<p\le P\) is \(O((W+VX/G)S/\log X)\). If one requires an ordinary square divisor \(p^2\mid2^n+3\), with \(2^{p-1}\not\equiv1\bmod p^2\), the count improves to \(O(WS/\log X)\).

Indeed let \(B=2^u(-3)^v\). At a first-level hit \(B\equiv2^{u+vn}\bmod p\), so \(B^e\equiv1\bmod p\). Writing \(B=a/b\) in lowest terms, the prime divides the nonzero \(a^e-b^e\), of log magnitude \(O((1+|u|+|v|)e)\). Nonvanishing follows from \(v\ne0\) and hence \(B\ne\pm1\). There are at most \(O((1+|u|+|v|)e/\log X)\) possible primes for this pair and \(e\). Given \(p,e\), the linear equation \(vn\equiv-u\bmod g\) has at most \(1+|v|X/G\) representatives in the row interval. Alternatively, at square depth for an ordinary prime the order of 2 modulo \(p^2\) is \(p\operatorname{ord}_p(2)>X\), giving at most one row without the linear-equation cost. Summing proves both bounds. For the full coefficient box \(1\le|v|\le H,\ |u|\le H\), one has \(W=O(H^3), V=O(H^4)\).

For a fixed list, \(P=X^{1+\lambda}\), \(G=X^\theta\), the unrestricted menu gives a power saving below \(X\) for square hits when \(\theta>1/2+\lambda\), and for first-level hits when \(\theta>(2+2\lambda)/3\) with \(\theta\le1\). These bounds catch affine forms including \(n+a\), without requiring a large gcd with \(n\) itself.

## Restricted cofactor menus

For fixed \(C>0\), the number of \((\log X)^C\)-smooth integers through \(E\le X^{O(1)}\) is
\[
 \ll E^{\max(0,1-1/C)+\xi}\exp(o(\log X))
\]
for any sufficiently small fixed \(\xi>0\). Use Rankin's bound \(E^\alpha\prod_{q\le(\log X)^C}(1-q^{-\alpha})^{-1}\) with \(\alpha=\max(0,1-1/C)+\xi\), since the log of the product is \(O_\alpha((\log X)^{C(1-\alpha)})=o(\log X)\). Thus for \(C=1\) the cofactor sum through \(E\) is \(E X^{o(1)}\); the displayed exponent with \(o(1)\) follows by taking arbitrarily small fixed \(\xi\) first. With \(P=X^{2-\varepsilon}\), \(G=X^{1-\varepsilon/3}\) one has \(E=P/G=X^{1-2\varepsilon/3}\), yielding the opening claim. Other particularly sparse menus give \(S=O(E^{1+1/j})\) for perfect \(j\)-th powers and \(S=O(E)\) for powers of a single fixed integer \(>1\).

## Exact square-depth constraint

Write \(u+vn=gz\) and \(Q_p(2)=(2^{p-1}-1)/p\). At an actual first-level hit, the rational identity
\[
 \frac{B^e}{2^{z(p-1)}}=\left(\frac{-3}{2^n}\right)^{ve}
\]
and lifting the exponent give
\[
 v_p(B^e-2^{z(p-1)})=v_p(2^n+3)+v_p(ve).
\]
For \(p>|v|\), the latter term is zero, since \(e\le p-1\). Thus at genuine first-level support the square hit is equivalent to the actual digit congruence
\[
 (B^e-1)/p\equiv z Q_p(2)\pmod p.
\]
If \(p\) is ordinary and \(0<|z|<p\), a square hit therefore forces \(v_p(B^e-1)=1\), rather than allowing the affine unit to lift trivially at that exact order multiple. The cofactor estimates above use actual first-level divisibility; this identity does not establish distribution for the remaining digit congruence.

## A vanishing margin below the quadratic scale

Set \(L=\log X,\ \ell=\log L\) and fix \(a\ge0\), \(b>0\), and \(c>0\). With the same log-smooth cofactor condition, put
\[
 G=cX\exp(-aL/\ell),\qquad P=X^2\exp(-bL/\ell).
\]
The general bound excludes all such first-level hits on a density-one set of rows if \(b>2a+2\log2\). It excludes the ordinary squared hits under the weaker \(b>a+2\log2\). In fact the affected row counts are at most
\[
 X\exp\!\left((2a-b+2\log2+o(1))\,L/\ell\right)
 \quad\text{and}\quad
 X\exp\!\left((a-b+2\log2+o(1))\,L/\ell\right),
\]
respectively. These also give relative density one among prime rows under the strict inequalities.

Here the relevant smooth-number estimate is
\[
 \log\Psi(E,L)=(2\log2+o(1))L/\ell
 \qquad\text{if }\log E=(1+o(1))L .
\]
For the upper bound use Rankin with \(\alpha=(\log2)/\ell\). For primes \(q\in[L/\ell^2,L]\), \(q^{-\alpha}=1/2+o(1)\) uniformly, and there are \((1+o(1))L/\ell\) such primes. The smaller primes contribute \(o(L/\ell)\) to the log Euler product: their number is \(O(L/\ell^3)\) by the prime number theorem upper bound and each term is \(O(\log\ell)\) by \(q\ge2\). Thus the Euler product contributes \((\log2+o(1))L/\ell\) to the logarithm, as does \(E^\alpha\). For the lower bound, use products of primes in \([L/\ell^2,L]\) with total exponent at most \(\lfloor\log E/\log L\rfloor\). Unique factorization gives \(\binom{k+j}{j}\) distinct products for \(k=\lfloor\log E/\log L\rfloor\), \(j=\#\{q\in[L/\ell^2,L]\}\), both \((1+o(1))L/\ell\). Stirling gives the same log main term.

Apply the upper bound at \(E=P/G=c^{-1}X\exp((a-b)L/\ell)\), so \(S\le E\Psi(E,L)\), and include the \(1+X/G\) multiplier only for first-level hits. The excluded subfamily still requires the affine divisor gate and smoothness; the shrinking margin does not remove those conditions.
