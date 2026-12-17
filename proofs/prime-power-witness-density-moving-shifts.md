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

## Subexponential scales by exponential sums over primes

The earlier short-interval hypothesis can be replaced by a wider range. Fix \(e\ge2\), \(0<\epsilon<1/3\), and \(\eta>0\). Suppose
\[
 \exp((\log N)^{2/3+\epsilon})\le P\le N^{1/(e+\eta)},\qquad
 B=\frac{(\log P)^3}{(\log N)^2}.
\]
Uniformly over subintervals \(I\subset[P,2P]\) and circle intervals \(J\), the discrepancy
\[
 \#\{p\in I:\{N/p^e\}\in J\}-|J|\,\#\{p\in I\}
\]
is \(O_{e,\epsilon,\eta}(P\exp(-c B))\) for some \(c>0\). Consequently (1) holds throughout this range, uniformly for \(\exp(-c'B)\le\delta<1/2\) with a sufficiently small fixed \(c'>0\). In particular every fixed power scale \(P=(n!)^\theta\), \(0<\theta<1/e\), is allowed, as well as much smaller subexponential scales. Polynomial scales in \(n\) and exact fixed shifts are not covered.

### Uniform estimate for a reciprocal phase

For a dyadic integer sum at scale \(M\) with phase \(f(x)=F(M/x)^e\), write \(\rho=\log|F|/\log M\), and suppose \(\rho\) is bounded below by a fixed positive constant. On any subinterval of \([M,2M]\) we have
\[
 \sum e^{2\pi i f(x)}
 \ll M\exp\!\left(-c_0\frac{\log M}{(1+\rho)^2}\right), \tag{2}
\]
with constants allowed to depend on \(e\) and that lower bound. For bounded \(\rho\) this follows from the [fixed derivative estimate of Heath-Brown](https://arxiv.org/abs/1601.04493), Theorem 1, as follows. Choose a fixed derivative order \(k\) exceeding the upper bound on \(\rho\) by at least two, then \(|f^{(k)}|\asymp |F|M^{-k}\) is a negative power of \(M\). An interval of length at least \(M^{1-r}\) for small enough fixed \(r>0\) has length to the \(k\)th power times this derivative a positive power of \(M\). All three terms of that theorem give a power saving there, and a shorter interval is trivial. Change the sign of \(f\) if needed.

For large \(\rho\), use [Montgomery–Vaughan, *Multiplicative Number Theory III*, Theorem 24.12](https://personal.science.psu.edu/rcv4/571s25/Vol3.pdf#page=69), with \(Q_0=\lfloor M^{1/4}\rfloor,\ R_0=M^{1/20}\), and \(k=\lceil4\rho+4\rceil\). On its extended real interval around \([M,2M]\), the absolute \(j\)th Taylor coefficient is between \(M^{\rho-1.005j}\) and \(M^{\rho-.995j}\) for large \(M\), since the fixed-\(e\) binomial coefficients and the factor \((M/x)^j\) affect these bounds by at most \(\exp(O_e(j))\). At \(j=k+1\) the upper bound is \(<(2Q_0)^{-2k-2}R_0^{-1}\). For \(1.15\rho\le j\le1.5\rho\), approximate the Taylor coefficient by its sign times \(1/q_j\) with \(q_j\) the nearest integer to its reciprocal absolute value. The error is at most \(q_j^{-2}\), and \(Q_0^{.01j}\le q_j\le Q_0^{1.99j}\), with a margin in both exponent inequalities. These indices constitute more than \(.01k\) indices for large \(\rho\). For the rest use Dirichlet with denominator at most \(Q_0^{2j}\) and lower cutoff 1. The stated theorem gives (2) for truncated sums with left endpoint \(M\); taking differences gives every subinterval. This argument uses the explicit dependence on \(k\) in that theorem, not a fixed-degree implied constant.

### Transfer to prime arguments

Let \(1\le h\le\exp(c_1 B)\). Apply Vaughan's identity with \(U=V=P^{1/4}\) to the sum of \(\Lambda(r)e^{2\pi i hN/r^e}\) for \(r\in I\). In convolution notation it is
\[
 \Lambda=\mu_{\le U}*\log-\mu_{\le U}*\Lambda_{\le V}*1
             +\Lambda_{\le V}+\mu_{>U}*\Lambda_{>V}*1 .
\]
The middle singleton term vanishes on \(I\). In the first two terms the outer divisor is at most \(P^{1/2}\), with coefficients bounded by \(\log(2P)\); the inner variable has scale \(M\gg\sqrt P\), phase amplitude \(|F|\asymp hN/P^e\), and only possible logarithmic weights. Here and below \(\log|F|\gg_\eta\log P\) and \(\log|F|\ll\log N\), so \(\log M/(1+\rho)^2\gg B\). Apply (2) and partial summation, using the harmonic sum over outer divisors.

In the last term use dyadic rectangles \(m\asymp M,\ n\asymp L,\ ML\asymp P\), with both variables \(\gg P^{1/4}\). Its coefficients are bounded by \(\log(2P)\), because the coefficient on the \(\Lambda\)-convolution side is at most \(\sum_{d\mid n}\Lambda(d)=\log n\). Exchange names so \(M\gg\sqrt P\), apply Cauchy–Schwarz over \(m\), and expand the square. The resulting \(m\)-interval for each pair \(n_1,n_2\) is an intersection of the dyadic range and the two product cutoffs. Its phase is \(hN(n_1^{-e}-n_2^{-e})m^{-e}\), of amplitude \(\asymp(hN/P^e)|n_1-n_2|/L\). Pairs with \(|n_1-n_2|\le L P^{-\eta/2}\) constitute \(O(L^2P^{-\eta/2}+L)\) and are bounded trivially. On every other pair the amplitude is at least a constant times \(P^{\eta/2}\), and (2) applies uniformly. Taking the square root and summing dyads gives \(O(P\exp(-c_2B))\); the logarithmic losses are absorbed since \(B\ge(\log N)^{3\epsilon}\).

Removing prime powers, partial summation for the \(\log p\) weight, and Erdős–Turán with cutoff \(\lfloor\exp(c_1B)\rfloor\) give the asserted discrepancy. For the shift menu, the test is \(\|N/p^e\|\le\delta(P/p)^e\). Bracket its moving width on finitely many bins in \(p/P\), apply the discrepancy on each bin, and use the prime number theorem for the weighted main term. The relative error from the bins tends to zero as their fixed number grows; the discrepancy is \(o(\delta P/\log P)\) uniformly if \(c'\) is small enough. Integrating \(2\delta t^{-e}\) over \(1\le t\le2\) gives (1). Exact zero shifts can still be removed at a cost \(O(1+\log N/\log P)\).

### Joint moving shifts for nearby factorial rows

For distinct fixed offsets \(s_1,\ldots,s_r\), the vectors \(\big(\{(n+s_i)!/p^e\}\big)_{i=1}^r\) are jointly equidistributed over primes in these same ranges with \(N=n!\) (use a fixed smaller margin in \(\epsilon,\eta\) if needed). For any fixed nonzero Fourier vector, the largest-index factorial appearing with a nonzero coefficient dominates the others by their factorial ratios. Its signed linear combination has logarithmic size \((1+o(1))\log(n!)\), so the prime exponential estimate applies, conjugating for a negative sign. Weyl's criterion and binning in \(p/P\) then give, for fixed \(\delta\), the proportion
\[
 \int_1^2 (2\delta t^{-e})^k(1-2\delta t^{-e})^{r-k}\,dt
\]
for each prescribed pattern in which exactly \(k\) of the \(r\) rows admit some shift \(0<|c_i|\le\delta P^e\). The shifts \(c_i\) are freely moving. In fact the same nonzero \(c\) of magnitude below \(p^e\) could not serve two of these rows: their factorial ratio \(K>1\) is polynomial in \(n\), so \(p>K-1\), whereas simultaneous divisibility would require \(p^e\mid c(K-1)\).
