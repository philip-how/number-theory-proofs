# Exact prime density for moving prime-power shift witnesses

*AI-assisted proof note, December 2026. This uses the prime number theorem in short intervals. The shift is allowed to vary; no squarefreeness claim for a fixed shift is implied.*

Fix \(e\ge2\) and \(\epsilon>0\). Let \(N,P\to\infty\) with \(Q=N/P^e\to\infty\), and choose \(0<\delta<1/2\), possibly tending to zero, so that
\[
 Q/\delta\le P^{13/30-\epsilon}.
\]
Assume \(N\) is a positive integer. The number of primes \(P\le p\le2P\) admitting some nonzero integer \(c\) with \(|c|\le\delta P^e\) and \(p^e\mid N+c\) is
\[
 \left(\frac{2(1-2^{1-e})}{e-1}+o(1)\right)\frac{\delta P}{\log P}.
 \tag{1}
\]
For positive shifts alone or negative shifts alone, replace 2 by 1. In particular, for \(e=2\) and fixed \(\delta\), precisely a proportion \(\delta+o(1)\) of the primes in the band admit a witness from the signed shift menu. Its complementary proportion clears **all** shifts in the menu simultaneously. The result applies to \(N=n!\) and \(P=N^\theta\) for any fixed \(30/(30e+13)<\theta<1/e\), with a suitable fixed margin in the condition.

For each integer \(k>0\), the condition for a shift of either sign is
\[
 p\in\left[\left(\frac{N-\delta P^e}{k}\right)^{1/e},
           \left(\frac{N+\delta P^e}{k}\right)^{1/e}\right],
 \qquad c=kp^e-N.
\]
Intersect these intervals with \([P,2P]\). They are disjoint there: if the same \(p\) supported two different \(k\)'s, their multiples of \(p^e\) would differ by at most \(2\delta P^e<p^e\). The relevant indices are \(k\asymp Q\), between \(Q/2^e+O(1)\) and \(Q+O(1)\). Their full interval lengths are uniformly
\[
 \frac{2\delta}{eQ}\left(\frac Nk\right)^{1/e}
     \bigl(1+O_e((\delta/Q)^2)\bigr)\asymp \frac{\delta P}{Q}.
\]
By hypothesis these lengths exceed \(P^{17/30+\epsilon}\) up to a constant factor. The [Guth–Maynard short-interval prime number theorem](https://annals.math.princeton.edu/2026/203-2/p06) therefore counts the primes uniformly by interval length divided by \(\log P\), with relative error \(o(1)\). When an interval is truncated at a band endpoint, use the full interval as an upper bound; the \(O(1)\) such contributions are \(O(\delta P/(Q\log P))=o(\delta P/\log P)\). Counting one-sided shifts uses the same argument with the left or right half-interval.

Summing over the full intervals, the integral approximation
\[
 \sum_{Q/2^e<k<Q}\left(\frac Nk\right)^{1/e}
   = \left(\frac{e(1-2^{1-e})}{e-1}+o(1)\right) P Q
\]
gives (1). At most \(O_e(1+\log N/\log P)\) of the counted primes can have \(kp^e=N\). In the stated range \(\delta P/Q\ge P^{17/30+\epsilon}\), so \(Q\le P^{13/30}\), \(\log N/\log P=O_e(1)\), and removing these exact-zero shifts does not change the asymptotic.

## Equivalent fractional-part viewpoint

The same proof gives a uniform local equidistribution statement. If \(Q\to\infty\), and \(J\subset[0,1)\) is any interval of length \(\ell\) with \(Q/\ell\le P^{13/30-\epsilon}\), then for fixed \(1\le a<b\le2\),
\[
 \#\{p\in[aP,bP]\text{ prime}:\{N/p^e\}\in J\}
   =(b-a+o(1))\,\frac{\ell P}{\log P}.
\]
Indeed for \(J=[u,v)\) the intervals are bounded by \((N/(k+v))^{1/e}\) and \((N/(k+u))^{1/e}\). Their lengths are \((1+O_e(1/Q))\ell(N/k)^{1/e}/(e k)\), and summing over \(Q/b^e\le k\le Q/a^e\) gives \((b-a+o(1))\ell P\). Individual exact endpoints can be handled with half-open intervals; the short-interval prime estimate is insensitive to \(O(1)\) endpoints per cell. This is a consequence of short-interval prime counts, not a claim of optimal equidistribution range.
