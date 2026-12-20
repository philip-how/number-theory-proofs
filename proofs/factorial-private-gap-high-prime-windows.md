# Wider high-prime windows for actual shifted-factorial divisors

*AI-assisted proof note. This excludes actual witnesses, including isolated ones, in the stated prime windows. It does not clear a full prime scale or prove fixed-shift squarefreeness.*

Fix a finite menu \(C\subset\mathbb Z\setminus\{0\}\) and \(r\ge1\). Work on \(X\le n<2X\), write \(P=\exp L\), \(Q=rL/\log X\), and assume
\[
 X^{21/40+\eta}\le Q\le X
\]
for some fixed \(\eta>0\). Put \(f=X/Q\) and \(J=\min\{\sqrt f,\log X/(1+\log f)\}\). For almost all rows, no \(p^r\mid n!+c\) with \(c\in C\) occurs in either of the following prime sets:
* the entire interval \(P\le p\le P+U\), if \(U=o(JrL)\);
* the translated corridor \(|p-P-X\phi(n/X)|\le w\), if \(w=o(JrL)\), where \(\phi\) is fixed continuously differentiable with derivative bounded above and bounded away from zero.

The second statement permits \(w>X\). At heights \(Q=X/f\) with \(f\to\infty\) and \(\log f=o(\log X)\), \(J\to\infty\), so this widens the previous [unrestricted fixed interval](factorial-unrestricted-fixed-prime-intervals.md) and [slow translated corridor](factorial-translated-high-prime-corridors.md) bounds. For example, at \(rL=X\) the aperture is \(o(X\sqrt{\log X})\), versus \(o(X)\) from ordinary transfer spacing. No abc input is needed.

## A private prime in every gap

Let \(p=P+O(X+U+w)\), so \(\log p=L+o(1)\) throughout the stated bounds. List the hits in a row interval of diameter \(W\), with at most one shift per row since \(p\) exceeds all fixed shift differences. A gap from \((n,a)\) to \((n+h,b)\) with \(P_h=\prod_{j=1}^h(n+j)\) satisfies
\[
 p^r\mid aP_h-b,\qquad G=\log P_h\ge rL-O_C(1).
\]
Indeed the transfer is nonzero for all sufficiently large \(X\). The gap has length \(h\ge(1-o(1))Q\). By [Baker–Harman–Pintz, Theorem 1](https://doi.org/10.1112/plms/83.3.532), it contains a prime factor which is itself a member of the interval of integers \((n,n+h]\). This prime is greater than \(X\). It has no other multiple in \((X,2X]\), so cannot be in any other chronological gap product, and it does not divide any fixed shift.

Compare any two gaps \(i,j\): the integer \(a_i b_jP_i-a_j b_iP_j\) is nonzero by that private prime, and divisible by \(p^r\min(h_i,h_j)!\), since the short factorial divides both products and is coprime to \(p\). Bound its absolute value by \(O_C(\exp(\max(G_i,G_j)))\). Also
\[
 \log(\min(h_i,h_j)!)\ge
 \frac{\log Q-O_C(1)}{\log(2X)}\min(G_i,G_j),
\]
by Stirling's formula and the lower bound on each \(h_i\). Thus the gaps, sorted by log-factorial height and normalized by \(g=G/(rL)\), satisfy
\[
 g_{(1)}\ge1-o(1),\qquad
 g_{(j+1)}\ge1-o(1)+\beta\,g_{(j)},\qquad
 \beta=\frac{\log Q-O_C(1)}{\log(2X)}.
\]
Choose the constant in \(\beta\) large and fixed, so \(0<\beta<1\). The geometric lower bounds give \(\sum_{i=1}^k g_{(i)}\gg k\min\{k,(1-\beta)^{-1}\}\) for \(k\) gaps. But the sum is at most \((1+O(1/\log X))W/Q\), since the gaps are disjoint. Consequently the number of hits for this prime on that row interval is
\[
 O_C\!\left(1+\sqrt{W/Q}+\frac{(1+\log f)W}{Q\log X}\right).
 \tag{1}
\]
Sorting the log heights, rather than just using each gap's minimum or comparing only one pair, is what gives the new gain.

## Counting all actual owners in the windows

For the fixed interval use \(W=X\) in (1). The resulting per-prime bound is \(O(f/J)\), while the number of primes is \(o(QJ)\) by the [Montgomery–Vaughan interval bound](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf), or trivially for short \(U<X^{1/3}\). In detail, for \(U\ge X^{1/3}\) its log is comparable to \(\log X\), so the prime count is \(O(U/\log X)\); for smaller \(U\) use \(U+1=o(QJ)\). Hence there are \(o(X)\) incidences.

For the translated corridor all candidates lie in a horizontal interval of length \(O_\phi(X+w)\), so their number is \(O_\phi((X+w)/\log X)\) in the nontrivial aperture range \(w\le X\log X\). The eligible row interval for each has diameter \(W_p\ll_\phi\min(X,w)\). Thus \(\sum_p W_p\ll_\phi wX/\log X\), including when \(w\ge X\). After applying (1) and Cauchy–Schwarz, the incidence count divided by \(X\) is
\[
 O_\phi\!\left(
  \frac{X+w}{X\log X}
  +\frac{1}{\log X}\sqrt{\frac{(X+w)w}{QX}}
  +\frac{(1+\log f)w}{Q(\log X)^2}
 \right).
\]
If \(w\le X\), the square-root term tends to zero using \(w=o(Q(\log X)^2/(1+\log f))\); if \(w\ge X\), it tends to zero using \(w=o(Q\log X\sqrt f)\). Both are consequences of \(w=o(JrL)\). The other terms also tend to zero.

## Constants at fixed stretched-exponential exponent

Suppose \(\log Q/\log X\to\alpha\in(1/3,1)\). For a fixed menu, at \(U=B rL\) the limsup owner proportion is at most \(\min\{1,2B(1-\alpha)/\alpha\}\). For the stated smooth translated direction at \(w=B rL\), it is at most \(\min\{1,4B(1-\alpha)\}\). If \(\alpha\le21/40\), discard the \(o(X)\) physical rows \(n\) for which \((n,n+X^{1/5}]\) has no prime, by the [Selberg–Huxley almost-all short-interval theorem](https://academic.oup.com/imrn/article/2023/23/20337/7111993). Any two successive retained hits have length much greater than \(X^{1/5}\), so the same private-prime comparison applies to their gaps; removing the exceptional rows has no effect on a limiting row proportion. The real-variable version of the prime theorem implies the integer version by using any slightly shorter still-admissible interval.

Here \(\beta=\alpha+o(1)\); summing its geometric recurrence gives at most \((1-\alpha+o(1))W/Q+O_\alpha(1)\) hits per prime for a row diameter \(W\). For the fixed interval use the sharp interval prime upper bound \((2B/\alpha+o(1))Q\). For the translated one, the stronger diameter estimate
\[
 \sum_p W_p\le(4+o(1))wX/\log X
\]
follows by interval prime counting on a fixed fine partition of the scaled horizontal coordinate \(\phi(n/X)\): its inverse derivative is continuous, nonnegative, and has integral one. This is the weighted upper bound from the [earlier translated-corridor argument](factorial-translated-high-prime-corridors.md#translated-nonlinear-directions-and-very-high-prime-scales). The endpoint wings contribute \(O_\phi(w(w+1))=o(wX/\log X)\) for fixed \(\alpha<1\). The leftover \(O_\alpha(1)\) hits per prime are negligible.


## Elementary short row cells: every fixed exponent, down to the subpower scale

The constants of the preceding theorem extend from \(1/3<\alpha<1\) to **every fixed \(0<\alpha<1\)**. In particular the count for actual square divisors (take \(r=2\)) is now nontrivial at all such stretched-exponential prime heights, without an almost-all prime-in-short-interval input at the lower heights.

More precisely, let \(r\) be fixed and \(Q\to\infty\) with \(Q=o(\sqrt X)\), and suppose \(\log Q/\log X\to\alpha\in[0,1/2]\). At a fixed interval of width \(U=B Q\log Q\), the limsup proportion of rows with any of the stated divisors is at most \(\min\{1,2B(1-\alpha)\}\). For the same translated corridor as above at \(w=B Q\log X\), it is at most \(\min\{1,4B(1-\alpha)\}\). When \(0<\alpha<1/2\), the fixed \(U=B Q\log X\) version is therefore \(\min\{1,2B(1-\alpha)/\alpha\}\), as before. The older argument covers the other fixed exponents. The bounds still concern localized windows, not all primes of comparable size.

### Finding a private factor without finding a prime in the gap itself

Put \(h=\lfloor Q/4\rfloor\), and take an integer cell width \(W\) with \(Q=o(W)\), \(W=o(Q^2)\), and \(W=o(\sqrt X)\). For instance one can round down \(Q\min(Q^{1/3},(\sqrt X/Q)^{1/2})\). We claim that for all but \(o(X)\) starts \(n\in[X,2X)\), at least one integer of \((n,n+h]\) has a prime factor exceeding \(W\).

For each prime power \(d\le W\), let
\[
 A_d(n)=\sum_{j=1}^h \left(\mathbf1_{d\mid n+j}-\frac1d\right).
\]
Each \(|A_d|\le1\), by counting multiples in the interval. For powers of distinct primes, the Chinese remainder theorem gives \(\mathbb E[A_d A_e]=O(h^2/X)\) under the uniform average over \(n\in[X,2X)\): expand over \(j,k\), for each of which the joint indicator has mean \(1/(de)+O(1/X)\) and the marginal means are \(1/d+O(1/X)\) and \(1/e+O(1/X)\). For powers of the same prime, use \(|A_d A_e|\le1\); the weights \(\log p\) at each prime base sum to at most \(\log W\). Chebyshev's bound \(\sum_{p^j\le W}\log p=O(W)\) then yields
\[
 \mathbb E\left|\sum_{p^j\le W}\log p\, A_{p^j}(n)\right|^2
             \ll W\log^2 W+\frac{h^2W^2}{X}
             =o(h^2\log^2 X).
\]
The deterministic main term is \(h(\log W+O(1))\). Indeed \( \sum_{p^j\le W}(\log p)/p^j=\log W+O(1)\) follows by expanding \(\log(\lfloor W\rfloor!)\) into prime powers and using the same Chebyshev bound to control the floor errors.

The small primes \(p\le W\) can also appear at powers \(p^j>W\) in these integers. Their total expected log weight is
\[
 O\!\left(h\frac{\log W}{\sqrt W}+h\frac{W(\log X)^2}{X}\right).
\]
For the main term, when \(p\le\sqrt W\), the first omitted reciprocal prime power is below \(1/W\) and the rest form a geometric sum. For \(\sqrt W<p\le W\) the tail starts at \(p^{-2}\). Summing either range gives \(O(\log W/\sqrt W)\). The other term bounds all floor errors up to \(p^j\le 3X\). By the second-moment bound and Markov's inequality, almost all intervals have total log weight in primes \(\le W\) at most \(h\log W+o(h\log X)\), strictly less than their total log weight \(h\log X+O(h)\). This proves the claim.

### Summing the localized incidence counts

Partition the row dyad into cells of diameter at most \(W\) and discard the exceptional starts just found. For any retained successive hits of a single candidate prime within one cell, their gap is at least \((1-o(1))Q\) by the ordinary transfer, so it contains the initial forward interval of length \(h\). One of its factors is divisible by a prime \(\ell>W\). That prime has at most one multiple inside the cell, so it is private to this gap among the gap products in the cell, and fixed shift coefficients do not contain it for large \(X\). The sorted gap-height comparison above applies within the cell. In a subinterval of diameter \(D\) it gives at most \((1-\alpha+o(1))D/Q+O(1)\) retained hits for a given prime, with uniform errors. Here the recurrence multiplier is \((\log Q-O(1))/\log(2X)=\alpha+o(1)\), bounded away from one.

For the fixed aperture, [Montgomery–Vaughan's interval bound](https://doi.org/10.1112/S0025579300004708) gives at most \((2B+o(1))Q\) prime candidates because \(\log(BQ\log Q)\sim\log Q\). Summing over cells adds \(O(X/W)\) to the per-prime estimate, hence \(o(X)\) in total. This proves the first proportion bound. For the translated aperture, the prime \(p\) has one eligible row interval of diameter \(D_p\). Its number of cell intersections is \(O(1+D_p/W)\) and the subdiameters sum to at most \(D_p\). The weighted interval estimate in the preceding proof gives \(\sum_pD_p\le(4+o(1))wX/\log X\); the number of candidates is \(O(X/\log X)\). The added intercepts across all cells and primes are consequently \(O(X/\log X+XQ/W)=o(X)\). This proves the second bound. The discarded starts number \(o(X)\) independently of the candidate prime, so they can be added back once when counting the union of bad rows.
