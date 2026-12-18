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

## A smaller low-shell cutoff and unconditional mass control in short corridors

One can substitute the public [first-contact fibre bound](factorial-wild-digit-transfer.md), \(A_Y\ll(XY)^{4/5}\) for \(Y\le X^{3/2}\), in the low part. Take
\[
 K_Y=\left\lfloor\omega X^{3/5}(Y/X)^{4/5}
                 (1+\log(Y/X))^2\right\rfloor,\qquad X\le Y\le X^{3/2},
\]
with constant-factor adjustments to the first shell, and keep the high cutoff \(\lfloor\omega X\log X/\log Y\rfloor\) beyond \(X^{3/2}\). The low unsigned contribution is \(\ll X/(\omega(1+\log(Y/X))^2)\) by shell, hence \(O(X/\omega)\). Where both main-term estimates are applicable one may choose the smaller of the two harmonic budgets: the adjusted main bound is then at most the sum of the two separate bounds. The new near-diagonal budget is \(X^{3/5+o(1)}\) on choosing \(\omega\) slowly divergent.

There is also unconditional control of the **whole normalized kernel mass** in the short endpoint and midpoint corridors of the [digit-rigidity proof](factorial-short-endpoint-midpoint-digit-rigidity.md). At a tame row, write \(n!\equiv-c+p d\bmod p^2\) with \(d\) centered. With \(R\) the rational representative from the respective square formula, the same calculations give the congruences
\[
 W_p\equiv R+c d\pmod p\quad\text{at the endpoint},\qquad
 \Delta_p\equiv R+2c d\pmod p\quad\text{at the midpoint}.
\]
For example at the midpoint squaring the tame lift gives \(1-2cpd\), replacing the right side 1 in the square-contact equation. Fix any \(\eta>0\). For two tame contacts with \(|d|\le p^{1-\eta}\), clearing the common denominator \(p^{o(1)}\) of their rational representatives still lifts their congruence to exact equality. The added terms are integers, so the rational comparisons in the digit-rigidity proof work with **fractional parts**. At the endpoint, distinct \(H_d\)'s have distinct fractional parts: equal fractional parts force the same 2-adic denominator exponent, hence indices within one dyadic interval, where the positive harmonic difference is \(<1\). At most one nonidentity endpoint row has a small digit per prime; the two identity rows may both have small nonzero digits and are counted separately. At the midpoint, different offsets have different exact 2-parts of the denominator, and opposite sides at the same positive offset differ by an odd numerator divided by a nontrivial power of 2. There is at most one small-digit row per prime there, including the center.

For \(n\asymp X\) in these corridors one has \(p\asymp X\) and \(O(\log X)\) candidate rows per prime. The small digits contribute at most \(O(X/\log X)\) to the total normalized kernel mass. For the remaining digits the kernel is \(\ll X^{2\eta}/K^2\), using \(|\sin(\pi d/p)|\ge 2|d|/p\) for the centered \(d\). Hence for \(K\ge X^{\eta+\delta}\), fixed \(\delta>0\), the corridors contribute \(o(X)\) to the full normalized kernel mass. This proves the required smallness on these actual corridors, but says nothing about most of the unrestricted tame table.
