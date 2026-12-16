# Actual factorial square divisors for moving positive shifts

*Research note, 16 December 2026. AI-assisted derivation; no priority claim. The shifts in these results may move. No fixed positive shift is shown to have infinitely many square witnesses.*

## An asymptotic at every large factorial row

Fix \(72/25<\gamma<4\) and \(7/12<\theta<\min(1,\gamma-2)\). Set \(H=n^\gamma\). As \(n\to\infty\), the number of positive squarefree integers \(c\le H\) for which
\[
 p^2\mid n!+c\quad\text{for some prime }n<p\le n+n^\theta
\]
is
\[
 \left(\frac6{\pi^2}+o(1)\right)\frac{H n^{\theta-2}}{\log n}.
\]
For example, \(\theta=2/3\) works with \(\gamma=72/25+\epsilon<4\). There is no averaging over the row \(n\).

For each such \(p\), the class \(-n!\bmod p^2\) is a unit class. The published version of [Nunes, *On the least squarefree number in an arithmetic progression*](https://doi.org/10.1112/S0025579317000043), Theorem 1.1, gives the uniform squarefree asymptotic for arbitrary moduli up to \(H^{25/36-\delta}\), for each fixed \(\delta>0\). This is the arbitrary-modulus result described in §1 of [Mangerel](https://doi.org/10.1017/fms.2021.67), not the squarefree-modulus result of the earlier Nunes preprint. Since \(p^2\le H^{25/36-\delta}\) for a suitable fixed \(\delta\), the contribution is \((6/\pi^2+o(1))H/p^2\), uniformly; the local factor at \(p\) tends to one. The short-interval prime number theorem ([Huxley's range, with Heath-Brown's proof](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/prime-numbers-in-short-intervals-and-a-generalized-vaughan-identity/)) gives
\[
 \sum_{n<p\le n+n^\theta} p^{-2}\sim n^{\theta-2}/\log n.
\]
For distinct \(p,p'\), the two square congruences can hold in at most one \(c\le H\), since \(p^2(p')^2>H\). The total pairwise overlap is \(O(n^{2\theta}/\log^2 n)\), negligible relative to the first moment by \(\theta<\gamma-2\). The two Bonferroni bounds prove the count.

For comparison, over the full prime interval \((n,2n]\) the same proof works with \(H=n^3/(\log n)^{1-\delta}\) for any fixed \(\delta>0\), replacing the main term by \((3/\pi^2+o(1))H/(n\log n)\).

## Many genuine witnesses for one shift below a given budget

For each sufficiently large \(C\) there is a single positive squarefree \(c\le C\) and at least
\[
 (3/8-o(1))\frac{\log C}{\log\log C}
\]
distinct rows with specified, distinct prime-square witnesses. The constant \(3/8\) can be increased by a fixed positive amount using the ultrasmooth-modulus result below, without needing its explicit numerical value.

Choose the first \(K\) primes \(p_i>K\), and prescribe \(c\equiv-(p_i-1)!\bmod p_i^2\). These are reduced residue classes by Wilson's theorem. The CRT gives one reduced class modulo \(Q=\prod_i p_i^2\), with \(\log Q=(2+o(1))K\log K\) by the prime number theorem. Every exact prime-power factor of \(Q\) is polynomial in \(K\), so \(Q\) is \(C^\eta\)-ultrasmooth for every fixed \(\eta>0\) in the range \(K\asymp\log C/\log\log C\). Mangerel's [Theorem 1.5 and the ultrasmooth clarification immediately following it](https://doi.org/10.1017/fms.2021.67) give the asymptotic for **every** such ultrasmooth modulus in \(Q\le C^{3/4+\lambda}\) for some \(\lambda>0\), with \(\eta\) chosen sufficiently small. The main term is positive of order \(C/Q\): the primes dividing \(Q\) all lie between \(K\) and \(O(K\log K)\), with total reciprocal sum \(o(1)\). Hence the prescribed class contains positive squarefree \(c\le C\). Choosing \(K\) just below \((3/8+\lambda'/2)\log C/\log\log C\) for any fixed \(0<\lambda'<\lambda\) gives the bound. For each chosen prime the row is exactly \(n_i=p_i-1\), so the witnesses and rows are distinct and tend to infinity with the budget. The shift chosen by this argument need not persist as \(C\) grows.
