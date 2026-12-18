# A short-frequency sufficiency criterion for fixed factorial squarefreeness

*AI-assisted proof note. This reduces the unrestricted singleton problem to a specific averaged cancellation estimate. The estimate itself is open.*

Fix \(c=1\) or \(-1\). For \(X<n\le2X\) and a prime \(p>n\) with \(p\mid n!+c\), put \(d_{n,p}=(n!+c)/p\bmod p\). Retain only \(p\le\sqrt{(2X)!+1}\), which suffices to detect every square witness. Partition these primes into dyadic ranges \(Y\le p<2Y\), and set
\[
 T_Y(t)=\sum_{\substack{X<n\le2X,\ Y\le p<2Y\\ n<p,\ p\mid n!+c\\p\le\sqrt{(2X)!+1}}}
                     \exp(2\pi i t d_{n,p}/p).
\]
Take any \(\omega=\omega(X)\to\infty\) with \(\omega=o(X^{1/3})\), and choose
\[
 K_Y=
 \begin{cases}
 \lfloor\omega Y/X^{1/3}\rfloor, &Y\le X^{4/3},\\
 \lfloor\omega X\log X/\log Y\rfloor,&Y>X^{4/3}.
 \end{cases}
\]
If the **upper signed** estimate
\[
 \sum_Y\frac{1}{K_Y}
       \sum_{1\le t<K_Y}\left(1-\frac{t}{K_Y}\right)\Re T_Y(t)\ \le\ o(X)
\]
holds, then \(n!+c\) is squarefree for a density-one set of \(n\). In particular it would suffice for infinitely many squarefree values at a fixed shift. This is not an absolute-value condition on the individual sums. Near the largest available heights \(\log Y\asymp X\log X\), the number of harmonics in the condition is just \(O(\omega)\); for \(\log Y\asymp X\) it is \(O(\omega\log X)\).

## Bounding the unsigned main term

At one fixed \(p\), list the rows satisfying the first-power congruence. A gap \(h\) between consecutive listed rows \(n,n+h\) gives
\[
                     \prod_{j=1}^h(n+j)\equiv1\pmod p
\]
since both factorials are the same unit \(-c\). For \(h\le J\), there are at most \(h\) such starting rows, by the degree of this nonzero polynomial and the distinct residues \(n<p\). There are at most \(O(X/J)\) longer gaps, so \(J\asymp X^{1/3}\) gives \(O(X^{2/3})\) first-power rows per prime.

Write \(A_Y=T_Y(0)\). In the low ranges we have \(A_Y\ll X^{2/3}Y/\log Y\), so \(\sum_{Y\le X^{4/3}} A_Y/K_Y\ll X/\omega\) because the sum of \(1/\log Y\) on these dyadic ranges is bounded. For the high ranges, prime factorization gives the single global inequality
\[
 \sum_Y A_Y\log Y
 \ \le\ \sum_{X<n\le2X}\sum_{p\mid n!+c}\log p
 \ \le\ \sum_{X<n\le2X}\log(n!+c)
 \ \ll X^2\log X .
\]
Thus the high sum of \(A_Y/K_Y\) is also \(O(X/\omega)\). This estimate does not need any upper-height bound for actual square owners beyond the trivial cutoff.

## An exact positive majorant

For an integer digit \(d\bmod p\), the nonnegative Fejér kernel satisfies
\[
 {\bf1}_{d=0}\ \le\
 \left|\frac1{K_Y}\sum_{j=0}^{K_Y-1}\exp(2\pi i j d/p)\right|^2
 =\frac1{K_Y}+
 \frac2{K_Y}\sum_{1\le t<K_Y}
             (1-t/K_Y)\Re\exp(2\pi i t d/p).
\]
At the digit zero this kernel is exactly one. Summing over the tame pairs and then the ranges bounds their square-hit count by the unsigned \(O(X/\omega)\) and twice the signed sum in the criterion. Since \(p\le n\) never divides \(n!+c\) for \(c=\pm1\), these counts cover every bad row. Notice that the elementary count of first-power contacts and the choice of short frequencies do not establish the signed estimate; cross-prime information about the **actual** lifted digits is needed.
