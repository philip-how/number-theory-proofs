# Endpoint clearance and interior factorial prime bands on the same rows

*AI-assisted proof note. This gives simultaneous exclusions in finitely many specified bands. It does not cover all primes between or beyond those bands.*

Fix a nonzero integer shift \(c\) with \(|c|\ge2\) and a strict allowed square-depth increment \(K<1.00685\) from the [inverse-fourth endpoint theorem](factorial-inverse-fourth-aperture.md). Alternatively use its two-sign test for fixed \(|c|\ge2\) and \(K<1.94759\), choosing an endpoint-clean sign separately at each qualified row. For the single shift \(+1\) on odd rows or \(-1\) on even rows, one may instead use its uncorrected same-parity increment \(K<0.68857\). In each case there is a set of slopes of full Lebesgue measure in \([1,\infty)\) with the following property.

For any finite set of slopes \(\lambda_1,\ldots,\lambda_r\) from that set and any fixed \(\epsilon>0\), there are
\[
                    \gg X^{3/4}\log X
\]
rows \(n\le X\), for every sufficiently large \(X\), at which the same tested value \(n!+c\) (or the same chosen sign) satisfies both:

* no prime square divides it for \(n<p\le n+G_*(n)+K n^{1/4}\log n\);
* it has no prime divisor in any of the intervals
\[
                |p-\lambda_j n|\le n^{1/4}/(\log n)^\epsilon .
\]

More generally, for each fixed width function \(w(n)=o(n^{1/4}\log n)\), a possibly sparser common sequence of \(X\)'s works with \(w(n)\) in place of \(n^{1/4}/(\log n)^\epsilon\). For a two-sign test, a fixed sign works on an infinite subsequence by pigeonholing, but the argument need not select a prescribed sign. The conclusion about typical slopes does not establish it at any prescribed rational slope.

For a squarefree fixed shift such as \(c=1\) or \(c=3\), all primes \(p\le n\) already have \(p^2\nmid n!+c\) for sufficiently large \(n\): whenever \(p\mid c\), eventually \(p^2\mid n!\) and \(v_p(c)=1\); for the remaining \(p\le n\), \(n!+c\) is a \(p\)-unit. Thus the endpoint assertion gives a full initial interval of primes clear of square divisors in that case, in addition to the separate interior intervals.

## Prime incidences on a sparse selected set

Let \(S\subset[Y,2Y]\) have \(T\) indices, and assign one of a fixed finite set of shifts to each index. Fix \(C>1\). The number of pairs \((n,p)\), \(n\in S\), \(n<p\le CY\), with \(p\mid n!+c_n\), is
\[
              O_C\!\left(\frac{Y}{\log Y}
                         +Y\left(\frac{T}{\log Y}\right)^{2/3}\right),
 \tag{1}
\]
with a constant also allowed to depend on the menu. Indeed apply the [random-phase weighted overlap inequality](shifted-factorial-large-exact-once-factors.md#1-unconditional-truncation-estimate) with one residue class, selecting the primes in this band only. The shifts are eventually smaller than \(Y\); at two distinct rows the consecutive-factorial multiplier exceeds their absolute ratios, so the gcd marker is nonzero. For groups of size \(b\), the bound for weighted incidences is
\[
 O_C\big((T/b+1)Y+Y(b^2-1)\log Y+T(b-1)\big).
\]
Divide by \(\log Y\). For \(T\le\log Y\) take \(b=1\), and otherwise take \(b\asymp(T/\log Y)^{1/3}\), obtaining (1). Using the selected-set size, rather than counting incidences on the entire dyad, is needed for the simultaneous conclusion.

## Restricting the endpoint-clean set by slope

For each \(X\), before looking at slopes choose the set \(S_X\) of endpoint-clean rows \(n\le X\), and choose one endpoint-clean sign at each row if two signs are tested. Discard \(n\le X^{7/10}\), and write \(T=|S_X|\gg X^{3/4}\log X\). Split \(S_X\) into dyads \([Y,2Y]\), with sizes \(T_Y\), and put \(w_Y=\sup_{Y\le n\le2Y}w(n)\). On any fixed compact slope interval \([1,C]\), each qualifying pair \((n,p)\) hits a band for a set of slopes of measure at most \(2w_Y/Y\), and only primes up to \(O_C(Y)\) matter. For large \(n\), a divisor \(p\le n\) cannot occur in these bands: it would divide the fixed shift, whereas \(p\ge n-w(n)\to\infty\).

Let \(B_X(\lambda)\) count rows of \(S_X\) lost to the extra interval at slope \(\lambda\). By (1),
\[
 \int_1^C B_X(\lambda)\,d\lambda
 \ll_C \sum_Y \frac{w_Y}{\log Y}
       +\sum_Y \frac{w_Y}{(\log Y)^{2/3}}T_Y^{2/3}.
\]
Hölder bounds the second sum by
\[
           T^{2/3}\left(\sum_Y\frac{w_Y^3}{(\log Y)^2}\right)^{1/3}.
\]
Here \(Y\gg X^{7/10}\), so \(\log Y\asymp\log X\), and the powers of \(Y\) are geometrically summable toward \(X\). For \(w(n)=n^{1/4}/(\log n)^\epsilon\) this gives
\[
                     \int_1^C \frac{B_X(\lambda)}{T}\,d\lambda
                              \ll_C(\log X)^{-1-\epsilon}.
\]
On dyadic \(X\) the right sides sum. By Tonelli, for almost every slope the lost fraction tends to zero along that common sequence. A countable union of compact slope intervals gives a full-measure set in \([1,\infty)\); one may take a countable intersection over positive rational \(\epsilon\) and use monotonicity in the width for all \(\epsilon>0\). For any fixed finite subset of these slopes, the sum of the lost fractions still tends to zero. This leaves the asserted number of rows at dyadic \(X\), and then at every large \(X\) by monotonicity of the qualifying row count.

For a general \(w(n)=o(n^{1/4}\log n)\), use \(\omega_X=\sup_{n\ge X^{7/10}/2} w(n)/(n^{1/4}\log n)\to0\). The same Hölder estimate gives an integrated lost fraction \(O_C(\omega_X)\) (the first sum is smaller). Choose an increasing common sequence \(X_j\) making \(\omega_{X_j}\le 2^{-j}\). The same summability and finite-union argument applies along that sequence.

## Deterministic midpoint and split-prime corridors on those rows

For fixed \(|c|\ge3\) the selected rows may additionally be required to have no prime divisor of either indicated shift in the entire midpoint band
\[
                     |p-(2n+1)|\le o(n^{3/8}\sqrt{\log n}),
\]
and no prime divisor in the two split-prime bands
\[
 \begin{array}{ll}
 p\equiv1\bmod3,& |p-(3n+1)|\le o(n^{1/8}\sqrt{\log n}),\\
 p\equiv1\bmod4,& |p-(4n+1)|\le o(n^{1/8}\sqrt{\log n}).
 \end{array}
\]
Each little-oh can denote any fixed nonnegative width function with the stated rate; for the last two bands their prime congruence restrictions are essential.

Indeed, the [midpoint screen](factorial-central-prime-wilson-screen.md) bounds the number of witnesses in a dyad with midpoint radius \(H\) by \(O_c((H+1)^2)\), directly from the sum of log marker sizes divided by \(\log X\). There are no identically zero markers for \(|c|\ge3\). At the stated midpoint width this bound is \(o(X^{3/4}\log X)\). The [split cubic and quartic marker bounds](factorial-cubic-quartic-prime-corridors.md) in a dyad are \(O_c(\sqrt X(1+H+H^2\log(2H+2)/\log X))\), also \(o(X^{3/4}\log X)\) at the stated split widths. The union over two signs costs at most twice these bounds. Summing over dyads removes only \(o(X^{3/4}\log X)\) rows in total, so these three deterministic clearances can be imposed together with the metric ones on the same positive-order family. None of these bands covers the intervening primes.
