# Prescribed exterior square-prime bank and sharper height for one bad factorial row

AI-assisted proof note, 21 December 2026. Follow-on to the [single-bad-row Pell sieve](factorial-single-bad-prefix-pell.md). This is a moving-shift theorem, not an assertion about squarefree infinitude for any fixed translate.

## Stronger quantitative statement

Let \(Q=N!\), \(1\le m\le N\), and \(u=u_m=3,7,1\) for \(m=2,3,\) or otherwise, respectively. Let \(D_0=m!\), \(D_j=m!-j!\) for \(1\le j\le N,\ j\ne m\). Fix \(\epsilon_0>0\), \(C>\log 2/3\), and a squarefree positive integer \(A\) with
\[
 A\le Q^{1/6-\epsilon_0}, \qquad
 p>N,\quad p\nmid u,\quad p^2\nmid D_j \text{ for every }j
 \quad\text{whenever }p\mid A.
\]
Then for sufficiently large \(N\), uniformly in \(A,m\) there is a squarefree \(t\) divisible by \(A\) and coprime to \(u\) such that
\[
 c=u t^2-m!>0
\]
is squarefree and every \(n!+c\) with \(1\le n\le N,\ n\ne m\), is squarefree. The one designated bad term is \(u t^2\), and every \(p\mid A\) has exact valuation two in it. With \(H_0=Q^{1/3}e^{CN}\), one can take
\[
 c\ll \sqrt{m!}\,A H_0+A^2 H_0^2 .
\]
For a bank of polynomial product, this sharpens the earlier \(Q^\epsilon\) height loss to \(e^{CN}\); for large banks it also improves the progression cost from \(A^2\) to \(A\).

## 1. Primitive Pell bound with a uniform exponential constant

As in the earlier proof, for fixed nonzero \(D\) and nonsquare \(b\), primitive solutions of \(x^2-by^2=D\) in a dyadic \(x\) interval belong to at most \(2^{\omega(|D|)+1}\sqrt{\gcd(b,|D|)}\) root classes \(x/y\bmod |D|\). Within one class the ratios of positive quadratic numbers are norm-one elements of \(\mathbb Z[\sqrt b]\), so at most \(O(1)\) solutions occur there. We use the more precise summed bound
\[
 \sum_{b\le K}\#\text{solutions}
 \ll K\,2^{\omega(|D|)}\sum_{d\mid |D|}d^{-1/2}
     +\sqrt K\,\tau(|D|),
\]
where the last term counts square \(b\) by factoring \(x^2-by^2\). The first follows from
\(\sum_{b\le K}\sqrt{\gcd(b,|D|)}\le K\sum_{d\mid |D|}d^{-1/2}\).

Uniformly for \(1\le |D|\ll Q\), put \(L_Q=\log Q\) and split primes at \(y=L_Q/(\log L_Q)^3\). Small primes give \(o(N)\) in \(\log\tau(D)\), since there are at most \(y\) of them and their individual log contributions are \(O(\log L_Q)\). Large-prime exponents have total at most \(\log|D|/\log y=(1+o(1))N\), each exponent contributing at most \(\log 2\) to \(\log\tau(D)\). Thus
\[
 \log\tau(D)\le(\log 2+o(1))N.
\]
Also \(\log \sum_{d\mid |D|}d^{-1/2}\ll\sum_{p\mid D}p^{-1/2}=o(N)\): splitting at \(p=\sqrt{L_Q}\), the smaller-prime sum is \(O(L_Q^{1/4})\) even summing all integers, and the larger-prime sum is \(\le L_Q^{-1/4}O(L_Q)\), both \(o(N)\). Consequently the summed Pell bound is uniformly
\[
 O\bigl(K\exp((\log2+o(1))N)\bigr).
\]
If only indices \(b\) in a bounded multiple progression are needed, counting all \(b\) up to that constant times \(K\) is harmless.

## 2. Linear bank parameter

Set \(H=A H_0\) and take \(t=A a\) in the interval
\((\sqrt{m!/u}+H,\sqrt{m!/u}+2H]\); the \(a\) interval has length \(H_0\). Since \(A\le Q^{1/6-\epsilon_0}\), we have \(H\le Q^{1/2-\epsilon_0+o(1)}\), and \(t\ll\sqrt Q\), \(u t^2-D_j\ll Q\) as required for the Pell bound. At \(p\mid A\), \(p^2\nmid D_j\) automatically protects all the nondesignated rows; the only requirement there is \(p\nmid a\), so \(v_p(t)=1\). Outside \(A\), \(a\mapsto t\) is invertible modulo \(p^2\): use the identical local conditions and pointwise classes from the clean note. At \(p\mid A\) the forbidden class \(a\equiv0\bmod p\) has size \(p\bmod p^2\) and density \(1/p\), preserving both admissibility and the dimension-five product bound. All small coefficient primes are outside \(A\) by assumption.

Sieve to \(Z=N^{C_1}\) for a fixed sufficiently large \(C_1\), with level \(H_0^{2/5}\), as before. The good count is \(\gg H_0/(\log N)^5\). Remove all \(p\mid A\) with \(p>Z\) having \(p\mid a\), costing \(O(N(H_0/Z+1))\), since \(\log A\ll N\log N\) and each prime of \(A\) exceeds \(N\). Separately remove singular roots \(p\mid t\) at primes \(p>Z,\ p\nmid A\) with \(p^2\mid D_j\) for some \(j\), costing \(O(N^2(H_0/Z+1))\). For the remaining intermediate prime squares of \(t\) or other factorial values in \(Z<p\le P\), with
\[
 P=H_0/N^B
\]
for a sufficiently large fixed \(B\), the root count remains at most \(O(N)\) per prime outside \(A\), giving cost \(O(N H_0/Z+N P)=o(H_0/(\log N)^5)\).

Finally \(P^2\gg t\) so no \(p>P\) with \(p^2\mid t\). A remaining quadratic hit at \(p>P\) yields \((u t)^2-u b p^2=uD_j\) with \(b\ll Q/P^2\), and is primitive because all singular nonunit roots were removed. The summed Pell bound, counting all \(t\) even outside the progression, gives over the \(O(N)\) choices of \(j\) at most
\[
 O\!\left(N^{2B+1}QH_0^{-2}e^{(\log2+o(1))N}\right)
 =H_0 e^{(\log2-3C+o(1))N}
 =o(H_0/(\log N)^5).
\]
Thus some \(a\) remains. This proves the bank and height statements. If preferred, one can impose the stronger fixed class \(t\equiv A\bmod A^2\), costing an interval stretch \(H=A^2H_0\); then \(A\le Q^{1/12-\epsilon_0}\) suffices. The linear bank parameter is more efficient and only requires the straightforward extra coprimality sieve above.

## 3. Explicit abundant banks

Among primes in \([N^4,2N^4]\), at most \(O(N^2)\) divide any \(D_j\), while PNT supplies \(\gg N^4/\log N\) primes. For any fixed \(\gamma<1/6\) one can take \((\gamma/4-o(1))N\) such primes with product \(\le Q^\gamma\). This gives a linearly growing collection of exterior exact square factors simultaneously in the unique designated bad row, with shift height \(\sqrt{m!}Q^{1/3+\gamma}e^{CN}+Q^{2/3+2\gamma}e^{2CN}\). In particular for every fixed \(\epsilon>0\) there are \(\gg_\epsilon N\) exterior exact square factors in the designated row while \(c\ll_\epsilon Q^{5/6+\epsilon}\), by taking sufficiently small fixed \(\gamma\). Alternatively take \(\asymp N/\log N\) exterior factors from the same interval, so \(A\le e^{O(N)}\) and \(c\ll Q^{5/6}e^{O(N)}\).

If one wants even prescribed higher depths \(2e_p\) at the bank primes, replace \(A\) in the parameter by \(\prod p^{e_p}\) under the same size bound, require \(a\) squarefree and coprime to the bank, and sieve \(a\) rather than \(t\) for squarefreeness. The other quadratic values are still automatically protected at the bank primes by \(p^2\nmid D_j\). This last option does not claim \(t\) squarefree when some \(e_p>1\).


## 4. Counting the constructed shifts

In the specified interval for \(a\), the construction in fact gives
\[
(1+o(1))H_0\prod_p(1-g_p)
\]
distinct shifts \(c=u A^2 a^2-m!\), uniformly in the theorem's range. Here \(g_p\) is the exact fraction of forbidden classes modulo \(p^2\) in the \(a\) parameter, including \(p\nmid a\) at \(p\mid A\) and the coefficient-prime coprimality conditions. The finite sieve gives this asymptotic with product over \(p\le Z\), and the two tails remove \(o(H_0/(\log N)^5)\), while the finite product is \(\gg(\log N)^{-5}\). The product over \(p>Z\) is \(1+o(1)\): away from the bank and singular primes, \(\sum_{p>Z}g_p=O(N/Z)\); the bank and singular primes above \(Z\) contribute \(O(N^2/Z)\) by the same cardinality estimates. Thus the infinite product is positive and the replacement is uniform. Distinct positive \(a\) give distinct \(c\). For prescribed higher even depths the same count applies with the modified squarefree condition on \(a\).

As a small example (with no claim that the bank is in the asymptotic prime range), for \(N=12\), \(m=8\), take \(t=299=13\cdot23\) and \(c=49{,}081\). Then \(8!+c=89{,}401=13^2\,23^2\), while \(c\) and the other eleven prefix values are squarefree, as verified by trial division.
