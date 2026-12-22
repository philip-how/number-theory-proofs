# Partial covers strengthen the maximal prime-power-admissible surplus

*AI-assisted proof note. This strengthens the lower constant in the [previous maximal-admissible-set bound](maximal-prime-power-admissible-sets.md), and hence the lower bound in van Doorn–Tao's Theorem 9. It concerns maximal finite admissible sets, not the remaining fixed-shift property-P questions.*

For fixed integer \(r\ge2\), let \(A_r(x)\) be the maximum size of a subset of \([1,x]\cap\mathbb Z\) omitting at least one class modulo \(p^r\) for every prime \(p\), and put \(\rho=1/\zeta(r)\). Then
\[
\boxed{\liminf_{x\to\infty}
\frac{A_r(x)-\rho x}{x^{1/r}(\log x)^{-1/r}(\log\log x)^{-(r-1)/r}}
\ \ge\ \frac{r(r\rho)^{1/r}}{r-1}.}
\]
For squarefreeness the lower constant is \(2\sqrt{12}/\pi=2.205315\ldots\), twice the previous constant. The upper bound in the preceding note is unchanged.

## 1. Cover a prefix, not necessarily the whole progression

Fix \(0<c<1/(r\rho)\). For integer \(x\to\infty\), put
\[
 k=\left\lfloor c\frac{\log x}{\log\log x}\right\rfloor,
 \quad y=(x/k)^{1/r},\quad z=\sqrt{\log k},\quad
 \omega=\sqrt z,\quad Y=y/\omega.
\]
Let \(M_0=\prod_{q\le z}q^r\), and \(\rho_z=\prod_{q\le z}(1-q^{-r})\), with products over primes. The PNT gives \(M_0=k^{o(1)}\); its Euler-product tail consequence is
\[
 \rho_z-\rho=O_r(z^{1-r}/\log z).
\]
Hence \((\rho_z-\rho)\omega^{r-1}=o(1)\).

As in the earlier proof, cover \(0,\ldots,k-1\) by the zero class modulo \(q^r\) for every prime \(q\le z\), then by one fresh prime above \(z\) for each uncovered index. There are \(\rho_z k+O(M_0)=(\rho+o(1))k\) uncovered positions. The fresh primes can be the first available primes above \(z\); their largest is \(O(k\log k)\). Write \(i_q\bmod q^r\) for the chosen covering classes, and \(M\) for the product of their prime powers. Then
\[
 \log M\le(r\rho+o(1))k\log k=(r\rho c+o(1))\log x.
\]
In particular \(M<Y^r\), since \(r\log Y=\log x-O(\log k+\log\omega)\). Every covering prime is less than \(Y\).

Choose arbitrary excluded classes \(b_q\bmod q^r\) for every prime \(q\le Y\). For each \(p>Y\), CRT permits \(1\le a_p\le M<p^r\) satisfying
\[
 a_p+i_qp^r\equiv b_q\pmod{q^r}
\]
for every covering prime \(q\). Consequently every point \(a_p+i p^r\) with \(0\le i<k\) was already deleted by a prime at most \(Y\). Moreover, for \(q\le z\) the index class chosen was zero, so such a point is already deleted whenever \(i\equiv0\pmod{q^r}\), including on the remaining tail.

If \(p>y\), the progression intersects \([1,x]\) in at most \(k\) points and its class is entirely redundant. If \(Y<p\le y\), let its intersection contain \(L_p\le\lceil x/p^r\rceil\) points indexed \(0,\ldots,L_p-1\). All indices below \(k\) are covered. Among the remaining indices, the count avoiding the zero classes of all primes through \(z\) is at most
\[
 \rho_z\max(L_p-k,0)+O(M_0)
 \le \rho_z(x/p^r-k)+O(M_0+1).
\]
The interval-count error follows by complete periods modulo \(M_0\). Further small-prime deletions only lower the count. Thus **for every choice** of small-prime classes the total additional deletion needed to avoid the selected class for each \(p>Y\) is at most
\[
 \rho_z\sum_{Y<p\le y}(x/p^r-k)+O((M_0+1)\pi(y)).
\]
Overlaps among additional deletions only improve this bound. The resulting set really is admissible: even the infinitely many primes above \(y\) have a chosen excluded class that requires no additional deletion.

## 2. Average and extract the constant

Choose the excluded classes for \(q\le Y\) independently and uniformly. The expected survivor count before additional deletions is exactly
\[
 x\prod_{q\le Y}(1-q^{-r})
 =\rho x\prod_{p>Y}(1-p^{-r})^{-1}
 \ge\rho x(1+\sum_{p>Y}p^{-r}).
\]
The deletion bound holds for each small-prime choice, so there exists a survivor set at least as large as this expectation minus that bound. In particular
\[
\begin{aligned}
 A_r(x)-\rho x
 &\ge\rho x\sum_{p>y}p^{-r}
 +\rho_zk(\pi(y)-\pi(Y))\\
 &\quad-(\rho_z-\rho)x\sum_{Y<p\le y}p^{-r}
 -O((M_0+1)\pi(y)).
\end{aligned}
\]
The negative prime sum term is \(O_r((\rho_z-\rho)xY^{1-r}/\log Y)=o(ky/\log y)\), since \(xY^{1-r}=ky\omega^{r-1}\) and \(\log Y\sim\log y\). The period error is likewise \(o(ky/\log y)\). As \(Y/y\to0\), \(\pi(Y)=o(\pi(y))\).

The PNT and partial summation give
\[
 A_r(x)-\rho x
 \ge\left(\frac{\rho}{r-1}+\rho-o(1)\right)\frac{ky}{\log y}
 =\left(\frac{r\rho}{r-1}-o(1)\right)\frac{ky}{\log y}.
\]
Since \(ky=x^{1/r}k^{(r-1)/r}\) and \(\log y\sim(\log x)/r\), the normalized liminf is at least
\[
 \frac{r^2\rho}{r-1}c^{(r-1)/r}.
\]
Let \(c\uparrow1/(r\rho)\) to obtain the boxed constant.

The new term comes from the medium primes \(Y<p\le y\): covering a fixed prefix still saves \(\rho k\) deletions per prime, even though the entire progression is too long for complete redundancy. The preceding proof treated these primes as small-prime exclusions. The gain is a factor \(r\) at the same asymptotic scale.

References: [van Doorn–Tao, Theorem 9](https://arxiv.org/abs/2512.01087); the [earlier CRT-cover/descending inclusion–exclusion note](maximal-prime-power-admissible-sets.md). The equivalence between \(A_r(x)\) and the maximum number of \(r\)-free integers in a translated interval is proved in the earlier note.
