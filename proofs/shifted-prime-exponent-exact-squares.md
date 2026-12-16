# Many exact squares in both signs at shifted prime exponents

*AI-assisted proof note, December 2026. No priority claim.*

Fix coprime integers \(A>B\ge1\), a nonzero integer \(b\), a reduced progression \(a\bmod q\), and a positive integer \(D\ge2\). For every sufficiently large \(X\), there is a prime \(r\le X\), \(r\equiv a\bmod q\), \(r>b\), such that each of
\[
 A^{r-b}-B^{r-b}, \qquad A^{r-b}+B^{r-b}
\]
has \(\gg_{A,B,b,q,D}\sqrt{\log X}\) distinct designated odd prime factors at which one can prescribe, independently, any valuation between \(2\) and \(D\). The designated primes are ordinary for \(A/B\): their orders modulo \(p^2\) are \(p\) times their orders modulo \(p\). The construction uses the [simple primitive cyclotomic theorem](integer-cyclotomic-simple-primitive-primes.md), which applies the December 14 spectral-height preprint.

For \(A=2,B=1,b>0\) this gives the same odd-prime valuations for the positive and negative translates \(2^r\pm2^b\) at actual prime indices. This complements [exact constellations for unrestricted indices](dyadic-simultaneous-exact-square-rich-rows.md) and the [finite prime-index certificate for the independent shifts \(\pm3\)](prime-exponent-square-constellations.md). It is a result about nonsquarefree terms, not squarefree infinitude.

## Construction in a prescribed progression

Choose a fixed odd \(u>b\) with \(u\equiv a\bmod q\). Such a choice exists since the original progression is reduced. Set \(e=1+v_2(u-b)\), and require \(r\equiv u\bmod 2^e\) along with \(r\equiv a\bmod q\). These congruences are compatible and reduced. In particular the desired difference \(k=r-b\) has \(v_2(k)=e-1\).

For every odd \(m\in[Y,2Y]\) coprime to \(bq\), choose a simple primitive prime \(p_{m,-}\) of order \(m\) for \(A/B\), and \(p_{m,+}\) of order \(2^e m\). The cited theorem supplies both for all sufficiently large \(Y\). Simplicity means \(v_p(A^t-B^t)=1\) at the indicated order \(t\) and implies ordinariness. All the selected primes are distinct because their orders are distinct. Also \(2m\mid p-1\) for either sign, so \(p>2Y\). Hence none divides another selected odd rank or the fixed number \(bq\). The odd ranks number \(\gg_{b,q}Y\), by periodic counting.

Let \(L\) be the least common multiple of the odd ranks. Impose \(r\equiv b\bmod L\), and for every selected \(p\) independently impose
\[
 r-b\equiv p^{d_p-1}\pmod {p^{d_p}},\qquad 2\le d_p\le D .
\]
The Chinese remainder theorem applies since \(L\) is odd and coprime to \(q\prod p\). The resulting class is reduced: \(r\) is odd and remains \(a\bmod q\), \(b\bmod L\), and \(b\bmod p\) for each selected prime, with the necessary coprimalities.

The combined modulus \(M\) has \(\log M=O_{A,B,b,q,D}(Y^2)\). Indeed \(\log L=O(Y\log Y)\) suffices, and each \(p\le A^{2^e m}\). The [least-prime theorem of Linnik](https://www.impan.pl/shop/en/publication/transaction/download/product/83078) gives \(r\ll M^{C}\) with an absolute exponent \(C\). Choose \(Y=\lfloor c\sqrt{\log X}\rfloor\) for a sufficiently small fixed \(c>0\); then \(r\le X\). This prime has \(r>b\): \(k\ne0\) by its dyadic class, and if \(0<r<b\), a selected prime \(p>b\) could not divide the nonzero \(k\).

For \(p_{m,-}\), the lifting-the-exponent identity at order \(m\) gives
\[
 v_p(A^k-B^k)=1+v_p(k/m)=d_p.
\]
For \(p_{m,+}\), put \(t'=2^{e-1}m\). The quotient \(k/t'\) is odd. The companion \(A^{t'}-B^{t'}\) is a \(p\)-unit by the exact order \(2t'\), so \(v_p(A^{t'}+B^{t'})=1\) by simplicity. Lifting the sum gives \(v_p(A^k+B^k)=1+v_p(k/t')=d_p\). In either case the other sign is a unit at \(p\).

For context, the combined ordinary odd-square count is at most \(\omega(r-b)\ll \log X/\log\log X\). Indeed any ordinary odd prime that divides either sign twice must divide the index difference \(r-b\), by the same lifting identity at its order or half-order. It cannot divide both signs. The nonzero offset in the theorem matters: on prime exponents \(r\) with no shift in the index an ordinary square owner necessarily equals \(r\).

## Optimal logarithmic order for one of two fixed dyadic offsets

For every sufficiently large \(X\), for at least one \(b\in\{1,2\}\) there is a prime \(r\le X\), \(r>b\), such that both \(2^r-2^b\) and \(2^r+2^b\) have \(\gg_D\log X/\log\log X\) designated odd factors with independently prescribed exact depths between \(2\) and \(D\). In particular at least one fixed choice of \(b\) has this property along an unbounded sequence of \(X\). This does not identify the same \(b\) for every \(X\).

Use the separately proved [two ordinary rank strata and independent selections](dyadic-simultaneous-exact-square-rich-rows.md#two-rank-strata-in-the-same-size-window). In every sufficiently large window \([Y/11,Y]\) there are two selected populations of sizes \(\gg Y/\log Y\) at bounded dyadic rank levels \(e_-<e_+\), with no selected prime dividing any of the selected odd ranks. Set \(b=2\) if \(e_+=1\), and \(b=1\) otherwise. Then \(r\equiv b+2^{e_+-1}\bmod 2^{e_+}\) is odd, \(b\) is coprime to the odd rank lcm, and \(v_2(r-b)=e_+-1\). The preceding CRT and lifting argument applies to the lower stratum for the minus sign (its whole order divides \(r-b\)) and to the higher one for the plus sign (its half-order divides \(r-b\) with odd quotient). The modulus now has log \(O_D(Y)\) by the standard bounds for the primorial and least common multiple through \(Y\). Use Linnik with \(Y=\lfloor c_D\log X\rfloor\) to get the asserted count. No fixed target progression beyond primality is claimed in this stronger dyadic variant.
