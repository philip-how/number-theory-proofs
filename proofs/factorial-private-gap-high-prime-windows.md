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
