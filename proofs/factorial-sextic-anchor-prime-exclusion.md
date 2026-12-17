# Polynomial-width prime-divisor exclusion at cubic and sextic factorial anchors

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
