# An exponential integral-remainder barrier for rational-node factorial Hermite interpolation

*AI-assisted proof note, checked in separate mathematical review passes. This is a limitation of a proposed approximation certificate for actual shifted factorials; it does not exclude the underlying square divisors. The first two bounds use elementary counting and a published inverse-square mean-value theorem. The last extension uses the separately kernel-checked effective binary-form radical inequality.*

Let \(N=n!\), \(p>n\) be prime, and choose distinct integers \(1\le B_i\le n\) with arbitrary positive integer multiplicities \(m_i\). Interpolate \(f(x)=N/x^2\) at the rational nodes \(x_i=p+1/B_i\), using derivatives up to order \(m_i-1\), by the polynomial \(L\) of degree less than \(M=\sum_i m_i\). Put
\[
 A_i=pB_i+1,\qquad D=\prod_i A_i^{m_i},\qquad E=p^2(f(p)-L(p)).
\]

**Theorem.** Whenever \(L(p)\) is an integer, the remainder \(E\) is a positive integer and
\[
 E\ge \exp((1/2-o(1))n)
 \tag{1}
\]
in each of the following ranges, uniformly over the nodes and multiplicities:

* For any fixed \(\epsilon>0\), at every prime \(n<p\le n^{3-\epsilon}\), unconditionally.
* For every fixed \(A>1\), at all but \(o(Y/\log Y)\) primes in \([Y,2Y]\), uniformly when \(n\le Y\le n^A\), unconditionally.
* At every prime \(n<p\le n^{A(n)}\), using the effective radical inequality, where \(A(n)=\max(1,\sqrt{\ell_4 n}/100)\) and \(\ell_j\) denotes the \(j\)-fold base-two iterated logarithm. In particular all fixed polynomial heights are included eventually.

The congruence \(E\equiv N\pmod{p^2}\) means that an integral \(L(p)\) with \(0<E<p^2-c\) would exclude a square divisor \(p^2\mid N+c\) for fixed positive \(c\). Bound (1) precludes such a certificate in the indicated ranges for large \(n\), even allowing arbitrarily overpacked denominators in the interpolation. No smoothness assumption on the \(A_i\) is used.

## 1. Exact error and necessary cancellation

Let \(V(x)=\prod_i(x-x_i)^{m_i}\). The polynomial \(N-x^2L(x)\) has the indicated roots and multiplicities, degree at most \(M+1\), value \(N\) and derivative zero at zero. It is therefore
\[
 V(x)\frac{N}{V(0)}\left(1+x\sum_i m_i/x_i\right).
\]
Since \(V(p)/V(0)=1/D>0\), this gives the exact identity
\[
 E=\frac ND\left(M+1-\sum_i\frac{m_i}{A_i}\right)>0. \tag{2}
\]
The bracket and \(D\) are each congruent to \(1+p\sum_i m_iB_i\) modulo \(p^2\) in the \(p\)-adic integers. Thus \(E\equiv N\bmod p^2\). By its definition \(L(p)\in\mathbb Z\) exactly when \(E\in\mathbb Z\).

Assume integrality. From \(E\ge1\), (2) implies \(D\le N(M+1)\). As \(D\ge(p+1)^M\), this forces \(M\le2n\) for sufficiently large \(n\): for \(M\ge2n\) the ratio \((n+1)^M/(M+1)\) is increasing and already exceeds \(n!\). Take \(p\le n^A\) with \(A\) fixed or in the slowly growing range, and put \(r=\lceil(A+2)(\log n)^2\rceil\).

A prime \(q\in(n/2,n]\) appears in \(N\) once. If it divides none of the \(A_i\), (2) implies \(q\mid E\). Each \(A_i\le n^{A+1}+1\) contains \(O(A+1)\) distinct prime factors in that band. Delete from consideration those \(q\) meeting a node of multiplicity greater than \(r\); there are only \(O((A+1)M/r)=O(n/(\log n)^2)\) such \(q\). For the others, every incident multiplicity is a \(q\)-unit.

At most two \(B_i\) solve \(pB_i+1\equiv0\bmod q\) in \([1,n]\). A single incident node gives the bracket in (2) strictly negative \(q\)-adic valuation, because its fraction has a unique negative valuation. Also \(v_q(N/D)\le 0\), contradicting integrality. Two nodes with unequal denominator valuations give the same contradiction. In the remaining case write \(B_2=B_1+q\); then \(A_2-A_1=pq\), so the common valuation is exactly one. Thus \(A_1/q=a\), \(A_2/q=a+p\) are both units at \(q\). Integrality requires at least
\[
 m_1(a+p)+m_2a\equiv0\bmod q,
\]
or equivalently
\[
 p l+d=kq^2,\quad
 l=(m_1+m_2)B_1+m_1q,\quad d=m_1+m_2,
 \quad 1\le l\le3nr,\quad 1\le d\le2r,\quad
 1\le k\ll pr/n. \tag{3}
\]
No sufficiency of this necessary condition is needed. We will show that only \(o(n/\log n)\) primes in the band can meet (3). Together with the deleted high-multiplicity nodes this makes all but \(o(n/\log n)\) of the primes in \((n/2,n]\) divide \(E\). The prime number theorem then gives (1).

For exact packing \(D\mid N\), the simple observation above already works without (3), since any included band prime can occur in only one denominator, to exponent one.

## 2. Elementary bounds

For fixed \(p,d,k\), (3) implies \(kq^2\equiv d\bmod p\). Since \(1\le k\ll pr/n<p\), there are at most two roots in \([1,n]\). Thus the number of possible band primes is \(O(pr^2/n)\). For bounded \(A\), this is \(o(n/\log n)\) when \(p\le n^2/(\log n)^6\).

For \(p\in[Y,2Y]\), every qualifying \(q,d,k\) instead has \(p\mid kq^2-d\). The latter integer is positive and \(O(Ynr)\); it has \(O_A(1)\) prime factors at least \(Y\) in the bounded-polynomial range. Summing over \(q\), \(d\) and \(k\) yields \(O_A(Yr^2/\log n)\) incidences (even the weaker \(O_A(Yr^3/\log n)\) suffices). Mark those \(p\) with more than \(n/(\log n)^2\) such \(q\). There are \(O_A(Yr^3\log n/n)=o(Y/\log Y)\) marked primes, uniformly. This proves the almost-all assertion.

## 3. Pointwise analytic extension to \(n^{3-\epsilon}\)

Use [Pierce's inverse-power mean-value estimate, Section 6.3, equation (6.2)](https://sites.math.duke.edu/~pierce/papers/Pierce_class_numbers.pdf#page=16); the corresponding rectangle estimate is also stated as Theorem 4.4 in [Fouvry–Kowalski–Michel](https://people.math.ethz.ch/~kowalski/toric-families.pdf). For clarity, the coefficient-uniform version required here follows directly from Pierce's stated mean-value bound. For a fixed positive integer \(j\), let \(T\) be the number of \(2j\)-tuples of elements of \([1,n]\) whose inverse-square values have equal sums of their first and last \(j\) terms modulo \(p\). If \(n\le p^{(j+1)/(2j)}\), equation (6.2) gives
\[
 T\ll_j (\log p)n^{2j^2/(j+1)}.
\]
Multiplying each inverse-square value by any nonzero \(d\) leaves this count unchanged. By orthogonality the \(2j\)-th complete frequency moment of \(\sum_{q=1}^n e_p(hd q^{-2})\) equals \(pT\).

For \(Y_0\le p/4\), majorize the indicator of \([1,Y_0]\) on the residue circle by a constant times a Fejér kernel of bandwidth \(H\asymp p/Y_0\), centered at its midpoint, divided by \(H\). Indeed choose \(H=\lfloor p/(4Y_0)\rfloor\); on this interval the kernel has size \(\gg H\), and all its Fourier coefficients have modulus at most one. Hölder and the moment bound give the coefficient-uniform count
\[
 \#\{1\le q\le n,\ 1\le k\le Y_0:kq^2\equiv d\bmod p\}
 \ll_j H^{-1/(2j)}(pT)^{1/(2j)}
 \ll_j n^{j/(j+1)}Y_0^{1/(2j)}(\log p)^{1/(2j)}.
\]
Here one may take \(Y_0=O(pr/n)<p/4\), and \(d\le2r\). For \(p\ge n^2/(\log n)^6\) the moment-size condition holds eventually for any fixed \(j\). If \(p\le n^{3-\epsilon}\), the right side has exponent on \(n\) at most
\[
 \frac{j}{j+1}+\frac{2-\epsilon}{2j}+o(1)<1
\]
as soon as \(2/(j+1)<\epsilon\). Fix such a \(j\), sum over the polylogarithmically many \(d\), and combine with the elementary lower-height range. This proves the first pointwise assertion.

## 4. Every polynomial height via the effective binary-form inequality

Use the homogeneous polynomial radical inequality and explicit constant detailed in the [earlier note](factorial-effective-prefix-and-contact-packing.md#a-larger-mixed-pattern-range-by-homogeneous-progression-packing) from the pinned Alpöge–Anonymous–Claude Lean development. If \(F\) is monic separable of degree \(s\), coefficient norm at most \(C\ge2\), \(a,b>0\) coprime, \(W=b^sF(a/b)\ne0\), then with \(\Delta(W)=\log|W|-\log\operatorname{rad}|W|\) the \(t=0\) specialization gives
\[
 \Delta(W)\le2\log\max(a,b)+(E_s+1)\log C+\log b,\qquad
 E_s=3sT_3(4+400(s+7)^2).
 \tag{4}
\]
Here \(T_0(z)=z,\ T_{j+1}(z)=2^{T_j(z)}\). This is the homogeneous evaluation bound, not the integer-only specialization.

Fix \(d\) in (3), and mark any integer \(l\in[1,3nr]\) such that \(q^2\mid pl+d\) for some \(q\in(n/2,n]\). Set
\[
 s=\lceil3A+3\rceil,\qquad
 H=\left\lfloor\exp\left(\frac{\log n}{2s(E_s+1)}\right)\right\rfloor.
\]
Suppose a block of diameter at most \(H\) contains \(s\) distinct marked integers \(l_1,\ldots,l_s\). With \(l_0\) the least, take \(a=pl_0+d,\ b=p,\ F(Z)=\prod_i(Z+l_i-l_0)\). Since \(1\le d<p\), \(a,b\) are coprime. This polynomial is separable, has coefficient norm at most \((H+1)^s\), and
\[
 W=\prod_i(pl_i+d),\qquad \Delta(W)\ge s\log(n/2).
\]
The lower bound counts the square witness for each factor, even if some witnesses coincide. Contrasting (4), since \(a\le 3pnr+2r\),
\[
 \Delta(W)
 \le (3A+2+1/2+o(1))\log n.
\]
This contradicts the lower bound by the choice of \(s\). In particular each such block has at most \(s-1\) marked integers.

For fixed polynomial height \(A\), \(H\) is a positive power of \(n\) up to rounding. Partitioning the \(l\)-range yields \(O(s(nr/H+1))\) marked integers per \(d\). Each \(pl+d\) supports \(O(A+1)\) witness primes in the band by its size. Multiplying by \(2r\) proves that (3) accounts for \(o(n/\log n)\) primes, as needed.

This proof is uniform also for \(A=A(n)=\max(1,\sqrt{\ell_4 n}/100)\). Indeed for \(n\) sufficiently large,
\[
 4+400(s+7)^2\le (1-\delta)\ell_4 n
\]
for some absolute \(\delta>0\), since \(s=(3/100+o(1))\sqrt{\ell_4 n}\). Hence \(E_s=(\log n)^{o(1)}\), \(H=\exp((\log n)^{1-o(1)})\), and \(H\) dominates every fixed power of \(\log n\). All the remaining overheads in the marked count are polylogarithmic, and the errors in the displayed use of (4) are \(o(\log n)\) since \(\log r=O(\log\log n)\) and \(s=o(\log n)\). This proves the final assertion.

## Interpretation

The approximation error itself cannot be small and integral in these ranges on this particular family of nodes, regardless of the unknown prime-square ownership of \(n!+c\). The argument allows all multiplicities and does not require the denominators to divide \(n!\). Other interpolation nodes or signed/fractional strategies are not ruled out. In particular no generic isolated square divisor of an actual shifted factorial has been excluded by this note.
