# Polynomial-width prime-divisor exclusion at factorial anchors

*Research note, 17 December 2026. AI-assisted derivation. This excludes prime divisors in specific ranges, not all square divisors of a fixed factorial shift.*

Let \(p\equiv1\pmod6\) be prime, \(h=(p-1)/6\), and fix a fixed nonzero rational shift \(c\). Assume \(p\) is large enough not to divide the numerator or denominator of \(c\). For any of the anchors \(h,2h,4h,5h\), the number of pairs \((p,n)\) with \(X\le p\le2X\), \(p\mid n!+c\), and \(n\) within distance \(S\) of the anchor, \(1\le S\le X/12\), is
\[
 O_c\!\left(\sqrt X\,\left(1+S+\frac{S^2\log(2S)}{\log X}\right)\right).
\]
Thus there is a power saving in the prime count for \(S=X^{1/4-\delta}\) with fixed \(0<\delta<1/4\), and a density-zero exception for \(S=o(X^{1/4}/\sqrt{\log X})\). At the exact anchors \(h,5h\), for \(c=\pm1\) there are no hits at all when \(p\equiv13\pmod{24}\).

## Sextic congruence

Use the cubic Jacobi trace \(L\equiv1\pmod3\), \(4p=L^2+3b^2\), \((2h)!^3\equiv L^{-1}\pmod p\), as in the [cubic anchor note](factorial-cubic-anchor-prime-exclusion.md). With \(U=(3h)!\) modulo \(p\), duplication and Wilson give
\[
\frac{(4h)!}{U}\equiv \frac{(2h)!}{4^h h!},\qquad
 (4h)!(2h)!\equiv-1,\qquad U^2=(-1)^{3h+1}\pmod p.
\]
Indeed each \(3h+i\) reduces to \((2i-1)/2\) for \(1\le i\le h\). Cubing the first relation and using \(4^{3h}\equiv1\) leads to
\[
 (h!)^3\equiv-U^3 L^{-2}\pmod p .
\]
If \(n=h+s\), \(s>0\), write \(n!/h!\equiv v/u\) with \(u=6^s,\ v=\prod_{i=1}^s(6i-1)\). If \(n=h-s\), use \(v=6^s,\ u=\prod_{i=0}^{s-1}(-6i-1)\). For \(s=0\), use \(u=v=1\). These ratios are valid in the claimed ranges. A hit forces the integer marker (after clearing the fixed denominator in \(c\))
\[
 c^6 u^6 L^4-(-1)^{3h+1}v^6
\]
to vanish modulo \(p\). For even \(h\) this is strictly positive. For odd \(h\), any identically zero marker forces the signed offset \(n-h=-v_3(c)\): \(3\nmid L\), and \(v_3(v/u)=-(n-h)\). At this one fixed offset equality fixes \(|L|\); the Jacobi norm gives \(O_c(\sqrt X)\) possibilities for \(p\). If \(c=\pm1,\ h\) even and \(p\equiv13\pmod{24}\), the exact anchor marker would force \(L^4=-1\pmod p\), impossible since \(p\equiv5\pmod 8\).

Each fixed \(s,L\) gives a marker of logarithmic size \(O_c(\log X+s\log(2s))\) for \(s\ge1\) and \(O_c(\log X)\) at \(s=0\). A nonzero such integer has \(O_c(1+s\log(2s)/\log X)\) distinct prime divisors in \([X,2X]\). Sum over \(|L|\le2\sqrt{2X}\) and the offsets. To reflect \(h\) to \(5h\), Wilson shows that \(p\mid n!+c\) forces the reflected factorial at \(p-1-n\) to equal \(+1/c\) or \(-1/c\) modulo \(p\). Both shifts are allowed in the same proof.

## Cubic anchors

At \(2h,4h\) use instead the cubic congruences and the two linear-in-\(L\) markers from the cubic anchor note, clearing the fixed denominator for rational \(c\). Their logarithmic sizes have the same bounds. A zero marker again forces the signed offset to be \(-v_3(c)\) and fixes \(L\), giving an \(O_c(\sqrt X)\) contribution. Counting large prime divisors of these markers gives the claimed polynomial-width bounds. The earlier cubic note still gives much lower exception counts in parts of the logarithmic-width range.

A direct check of the sextic marker covered 711 primes up to 12,000, including all actual first-power hits in the tested offsets \(|s|\le4\) for shifts \(\pm1,\pm2,5,7\). The statements above use only the norm and factorial congruences and do not depend on the finite check.

Since the bound counts \((p,n)\) pairs, for almost every row \(n\) it excludes first-power and square divisors in the corresponding \(O(n^{1/4-\delta})\) windows around \(6n,3n,3n/2,6n/5\), in the indicated prime residue class only.


## Quartic, midpoint and endpoint windows

For \(p=4r+1=a_0^2+b_0^2\) with \(a_0\) odd and \(b_0\) even, the classical [Gauss binomial congruence](https://www.impan.pl/shop/en/publication/transaction/download/product/83968) gives \(\binom{2r}{r}^2\equiv 4a_0^2\pmod p\). Wilson yields \(((2r)!)^2\equiv-1\), hence \((r!)^4\equiv-1/(4a_0^2)\). Write \(v/u\) for the factorial ratio at a signed offset \(s\) from \(r\), using \(4\)-step products in the numerator and \(4^{|s|}\) in the denominator for positive \(s\), or the inverse arrangement for negative \(s\). Then any hit forces \(p\mid 4a_0^2c^4u^4+v^4\), clearing the fixed denominator of \(c\). The marker is positive, and the same count over \(a_0,s\) proves the polynomial-width bound at \(r,3r\) (using Wilson reflection for the latter), now for \(p\equiv1\pmod4\). For \(c=\pm1\) and the exact lower anchor, \(4a_0^2+1=kp\) with \(1\le k\le4\) and \(k\equiv1\pmod4\), hence \(k=1\). This requires \(b_0^2-3a_0^2=1\), and then \(p=(2b_0-1)(2b_0+1)/3\). Exactly one factor is divisible by 3, and for \(|b_0|>2\) both absolute factors after dividing out that 3 exceed 1. Thus only \(p=5\) is possible; no \(p>5\) can hit either exact quartic anchor for these shifts. For a general fixed nonzero integer \(c\), the lower exact quartic anchor has \(O_c(\log X)\) hits up to \(X\): an integer \(1\le k\le4c^4\) is forced, and \((4c^4-k)a_0^2-kb_0^2=-1\). The case \(k=4c^4\) is impossible, and each other case is a fixed nonzero quadratic norm equation giving \(O_c(\log X)\) solutions in the relevant box by its unit group (or finitely many for a split or negative discriminant).

For \(c=\pm1\), the endpoint \(n=p-1-m\) is governed by \(m!\equiv\pm1\pmod p\), by Wilson. The nonzero markers \(m!\pm1\) for \(m\ge2\) give \(O(1+S+S^2\log(2S)/\log X)\) pairs with \(0\le m\le S\), apart from \(p=n+1,n+2\). At the midpoint \(u_0=(p-1)/2\), Wilson gives \((u_0!)^2=(-1)^{u_0+1}\). For \(n=u_0+s\), write \(v/u\) for the factorial ratio using odd \(2\)-step products on one side and \(2^{|s|}\) on the other. A hit forces \(u^2-(-1)^{u_0+1}v^2=0\bmod p\); the marker is nonzero for \(s\ne0\) by parity (and has just two possible forms for each offset). Its log size gives the same bound, apart from \(p=2n+1\). For the residue class \(n\equiv1\bmod6\), all three exceptional center candidates are composite for sufficiently large \(n\).

Consequently for relative density one of rows \(n\equiv1\bmod6\), both \(n!\pm1\) are free even of first-power prime divisors in the endpoint and midpoint windows of width \(o(\sqrt n)\), and in the cubic, quartic and sextic windows of width \(o(n^{1/4})\) in the stated prime residue classes. These width statements use the pair counts against the number of rows, not against the number of primes; no extra logarithmic loss is required. They do not constrain primes outside these windows.


The same method treats any fixed nonzero \(f\in\mathbf Z[T]\) in \(n!+f(n)\). For an anchor with ratio \(\eta\) and signed offset \(s\), \(n=\eta(p-1)+s\), reduce the shift to the rational number \(c_s=f(s-\eta)\) modulo \(p\). Its denominator is bounded by a fixed common denominator and its magnitude grows at most polynomially in \(1+|s|\); when \(c_s=0\), there is no hit. For the reflected anchors, apply Wilson with the corresponding reciprocal shift and either sign. The logarithmic marker estimates are unchanged. An identically zero cubic, sextic or midpoint marker forces \(|s|=|v_q(c_s)|\) for \(q=3\) or \(2\), after allowing the reciprocal; this is \(O_f(\log(2+|s|))\) and allows only finitely many offsets. In the cubic or sextic case such a marker also fixes the trace up to sign and already costs \(O_f(\sqrt X)\) pairs. At the endpoint a zero marker likewise occurs for only finitely many offsets, by the growth of \(m!\) compared with a fixed polynomial value and its reciprocal. For any fixed finite menu of such \(f\), remove the finitely many degenerate endpoint and midpoint patterns by CRT on \(n\): for each pattern \((\eta,s)\) choose its own prime \(q\) coprime to the numerator and denominator of \(\eta\), and impose \(n\equiv s-\eta\pmod q\). An actual prime \(p=1+(n-s)/\eta\) in that pattern would then be larger than and divisible by \(q\). The pair bounds are \(o(X)\) at the stated little-oh widths, so the exclusions hold for relative density one within that fixed positive-density progression.


A linear factorization sharpens the quartic window pointwise. Write the rational shift as \(c=C/D\) in lowest terms, \(D>0\). Since \(a_0^2\equiv-b_0^2\pmod p\), any hit forces \(p\) to divide at least one of
\[
 D^2v^2+2C^2u^2b_0,\qquad D^2v^2-2C^2u^2b_0.
\]
As \(|b_0|\le\sqrt p\), at the exact lower anchor these integers have absolute values \(<p\) for sufficiently large \(p\), so \(2C^2 b_0=\pm D^2\) is necessary. In particular for every fixed nonzero integer \(c\) the exact lower anchor is eventually free of first-power hits. At the exact upper anchor Wilson gives the reciprocal shift, so it is also eventually clear for odd integer \(c\); for even \(c\), it can only hit the thin family \(|b_0|=c^2/2\).

For a fixed integer shift and forward offsets \(1\le s\le(1/2-\epsilon)\log p/\log\log p\), \(u=4^s,\ v=\prod_{i=1}^s(4i-1)\): both linear factors again have size \(<p\), and neither is zero by parity. For backward offsets \(1\le s\le(1/4-\epsilon)\log p/\log\log p\), the same size estimate holds with \(u=\prod_{i=0}^{s-1}(-4i-1), v=4^s\). Zero is impossible for \(s\ge2\), since \(|u|>1\) is odd and would divide \(v^2\); for \(s=1\) it requires \(|b_0|=8/c^2\). For a fixed rational shift, zero factor offsets in either direction form a finite set: forward equality fixes the offset by the 2-adic valuations and backward equality requires the odd product \(|u|\) to divide \(D\). This yields pointwise narrow quartic windows in addition to the wider density-one windows.


## Exact square and cube gates at the sextic anchor

Let \(W=((p-1)!+1)/p\), \(q_i=(i^{p-1}-1)/p\), \(H_j=\sum_{i=1}^j1/i\), \(H_j^{(2)}=\sum_{i=1}^j1/i^2\), and \(\sigma=(-1)^{3h+1}\). At offset \(n=h+s\), use the rational ratio \(v/u\) defined above (assume \(0\le n<p\)). Then
\[
 L^4(n!)^6\equiv \sigma(v/u)^6
       \left(1+p(H_n-W+4/L^2)\right)\pmod{p^2}.
\]
Consequently, after verifying \(p\mid n!+c\) with \(p\nmid6c\), one has \(p^2\mid n!+c\) precisely when
\[
 c^6u^6L^4\equiv \sigma v^6(1+p(H_n-W+4/L^2))\pmod{p^2}.
\]
The initial first-power check is necessary, since raising to the sixth power is not generally injective modulo \(p\). Once \(n!\equiv-c\pmod p\), the quotient of \((n!)^6-c^6\) by \(n!+c\) is a \(p\)-unit, so the gate has the stated equivalence.

Here is a derivation, including the next digit. Set \(A=(2h)!\), \(U=(3h)!\), \(M=(4h)!A\), and \(E=\prod_{i=1}^h(1+p/(2i-1))\). Direct duplication gives \(h!=UA^2E/(4^h M)\) exactly. Wilson's complementary products give
\[
 M=(p-1)!/\textstyle\prod_{i\le2h}(1-p/i),\qquad
 U^2/\sigma=-(p-1)!/\textstyle\prod_{i\le3h}(1-p/i).
\]
With the \(p\)-adic embedding where \(J\equiv L\bmod p\), the classical [Evans–Yeung and Cosgrave–Dilcher congruences, Theorems 5 and 6](https://www.impan.pl/shop/en/publication/transaction/download/product/83968) give
\[
 M/A^3\equiv-J\left(1+\frac{p^2}{6}\,B_{p-2}(1/3)\right)\pmod{p^3},
 \qquad B_{p-2}(1/3)/2\equiv H_{2h}^{(2)}\pmod p.
\]
Also \(J(L-J)=p\), so the truncated \(p\)-adic log of \(L/J\) is \(p/L^2+3p^2/(2L^4)\) modulo \(p^3\). Use \(4^{3h}=1+p q_2\), \(H_{3h}^{(2)}=0\bmod p\), and expand the logs of the preceding products. At the anchor this gives
\[
\begin{aligned}
 \log\big(\sigma L^4(h!)^6\big)
 &\equiv p\big(3H_{3h}+4H_{2h}-3H_h-W-2q_2+4/L^2\big)\\
 &\quad +p^2\big(\tfrac34 H_h^{(2)}-\tfrac{16}3H_{2h}^{(2)}
           +q_2^2-W^2/2+6/L^4\big)\pmod{p^3}.
\end{aligned}
\]
Here \(\log(1+x)=x-x^2/2\bmod p^3\) for \(x\in p\mathbf Z_p\), and the first-order coefficient is retained modulo \(p^2\). For the offset, replace \((h!)^6\) inside that log by \((n!u/v)^6\) and add
\[
 p(H_n-H_h)+\frac{p^2}{12}(H_n^{(2)}-H_h^{(2)})
\]
to the right. This follows by applying the same truncated log to each factor \(1+p/(6i-1)\), or its backward reciprocal. Modulo \(p\), the first-order coefficient at the anchor reduces to \(H_h-W+4/L^2\) by [Lehmer's harmonic congruences](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2F1F63AD3ADB0C27EB6AA07015493C54/S0004972717000181a.pdf/congruences-for-truncated-hypergeometric-series-dollar2f1dollar.pdf), giving the square gate above. The cube gate follows by taking the truncated log of the two units after verifying the first-power root. The square formula was checked directly at 384 anchor primes below 6,000; the cube formula at 148 anchor primes below 2,000 and at 1,326 offsets.

For a reflected pair, use \(c'=(-1)^{n+1}/c\) at \(p-1-n\). If both square divisibilities hold, Wilson's complementary product forces \(H_n=W\bmod p\). It follows that a zero integer marker \(c^6 u^6 L^4=\sigma v^6\) cannot give simultaneous reflected squares, since the square gate would then force \(H_n-W=-4/L^2\). More generally simultaneous reflected squares force
\[
 p^2\mid c^6u^6L^6-\sigma v^6(L^2+4p)
\]
after clearing any fixed denominator. When \(h\) is even this marker is positive. If \(|L|\le p^\gamma\) with \(\gamma<1/3\) and \(0\le s\le(1/6-\epsilon)\log p/\log\log p\), the marker is \(o(p^2)\) for fixed \(c\); the same holds backward for \(|s|\le\alpha\log p/\log\log p\) with \(\alpha+\gamma<1/3\). This excludes paired squares, not an isolated square.

For a single hit in a smaller even-\(h\) cone, use \(p=a_0^2+b_0^2\), \(a_0\) odd and \(b_0\) even, so \(U=\pm a_0/b_0\bmod p\). Then a first-power hit forces \(c^3u^3L^2b_0=\pm a_0 v^3\bmod p\). If \(c\) is an integer, \(|b_0|\le p^\beta,\ |L|\le p^\gamma,\ \beta+2\gamma<1\), and \(0\le s\le(1/6-\epsilon)\log p/\log\log p\), both sides are \(o(p)\). Equality is impossible by parity, since the right side is odd and the left side even. This is a restricted pointwise exclusion only.
