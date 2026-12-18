# Wilson and harmonic digit rigidity for actual factorial squares

*AI-assisted proof note. This counts genuine square contacts in short endpoint and midpoint bands. It does not bound isolated contacts outside the bands.*

Let \(p\) be an odd prime, \(m=(p-1)/2\), and let
\[
 W_p=((p-1)!+1)/p,\qquad Q_p=(2^{p-1}-1)/p,\qquad \Delta_p=W_p+2Q_p .
\]
Use residues modulo \(p\) for the digits, and put \(L=\log p\). For every fixed \(\epsilon>0\) and sufficiently large \(p\), the union of the signs \(c=\pm1\) has **at most one** actual square witness \(p^2\mid n!+c\) at
\[
 n=p-1-d,\quad 0\le d\le(2-\epsilon)L/\log L ,
\]
and **at most one** at
\[
 n=m\pm h,\quad 0\le h\le(1-\epsilon)L/\log L .
\]
Except for the indicated endpoint identities \(d=0,1\) and midpoint center \(h=0\), these contacts also force large centered Wilson digits in the sense below.

## Exact rational representatives

Set \(H_d=\sum_{j=1}^d1/j\), with \(H_0=0\). An actual endpoint contact gives
\[
 K=\frac{c(-1)^d d!-1}{p}\in\mathbb Z,\qquad W_p\equiv H_d-K\bmod p .
\]
Indeed \(n!d!\equiv(-1)^{d+1}(1+p(H_d-W_p))\bmod p^2\) by reflecting the final \(d\) factors of \((p-1)!\). The endpoint identities are \(d=0,c=+1,W_p\equiv0\) and \(d=1,c=-1,W_p\equiv1\). For \(d\ge2\) the rational number \(H_d-K\) is not integral: \(H_d\) has exact denominator \(2^{\lfloor\log_2 d\rfloor}\) in its 2-part, by the unique harmonic summand with maximal denominator valuation at 2.

At the midpoint put \(s_p=(-1)^{m+1}\), \(D_h=(2h-1)!!\), \(S_h=\sum_{i=1}^h1/(2i-1)\). Use \(H_m\equiv-2Q_p\bmod p\) and \((m!)^2\equiv s_p(1-p\Delta_p)\bmod p^2\). For \(h\ge1\), a contact at \(m+h\) or \(m-h\), respectively, gives
\[
 K_h=\frac{D_h^2-s_p4^h}{p}\in\mathbb Z,\qquad
 \Delta_p\equiv 2S_h\ \pm\ s_p K_h/4^h\pmod p.
\]
To see the signs, the squared upper and lower factorial ratios to \((m!)^2\) are respectively \((D_h^2/4^h)(1+2p S_h)\) and \((4^h/D_h^2)(1+2p S_h)\). Since an actual contact makes that factorial squared equal \(1\bmod p^2\), the formulas follow. The numerator \(K_h\) is odd and nonzero, so the exact 2-part of each rational denominator is \(2^{2h}\). At \(h=0\) the contact requires \(s_p=1\) and \(\Delta_p\equiv0\).

## Uniqueness and centered digits

For endpoint candidates in the stated band, \(|K|\le p^{1-\epsilon+o(1)}\) by Stirling; their common denominator divides \(\operatorname{lcm}(1,\ldots,\max d)=p^{o(1)}\). Two actual contacts therefore have rational representatives whose congruence lifts to equality after clearing denominators. Any nonidentity offset is at least \((1-o(1))L/\log L\), since \(p\le d!+1\). Two different eligible nonidentity offsets \(d<d'\) thus have \(d'<2d\), and \(0<H_{d'}-H_d<1\). It cannot equal \(K'-K\). An identity offset cannot agree with a nonintegral representative; the two identity digits are distinct. Both signs cannot occur at the same row.

For the midpoint band, \(|K_h|\le p^{1-2\epsilon+o(1)}\) and a common denominator divides \(4^{\max h}\operatorname{lcm}(1,3,\ldots,2\max h-1)=p^{o(1)}\). Thus again congruence of two actual representations forces equality. Their exact 2-parts of denominators distinguish different positive \(h\); the two signs of the nonzero \(K_h\) distinguish the sides at the same \(h\); the zero center cannot coincide with a noninteger.

If a noninteger rational representative \(R\) has denominator \(A\) with \(A|R|=o(p)\), any integer representative \(w\equiv R\bmod p\) satisfies \(A|w-R|\ge p\). Hence the centered \(|w|\) is at least \((1-o(1))p/A\). Here one may take \(A=\operatorname{lcm}(1,\ldots,d)\) for the nonidentity endpoint, and \(A=4^h\operatorname{lcm}(1,3,\ldots,2h-1)\) at positive midpoint offset. In particular each indicated centered digit has magnitude at least \(p^{1-o(1)}\) in these bands. This is a pointwise constraint on genuine contacts, not a density assertion about the digit phases.

Finally, if \(p\) is Wieferich to base 2, the two invariants agree, \(W_p\equiv\Delta_p\). In the same short bands the two displayed rational representatives would again have to be equal if both types of contact occurred. At positive midpoint offset, the tame marker gives \(p\le D_h^2+4^h\), hence \(h\ge(1/2-o(1))L/\log L\). Its exact 2-denominator \(2^{2h}\) cannot equal the endpoint's \(2^{\lfloor\log_2 d\rfloor}\) (or 1 for an identity). Therefore such a prime cannot own both an endpoint and a positive-offset midpoint square in these bands. For the central midpoint, coexistence requires the \(W_p=0\) endpoint identity.

## A lower sixth band using a half-power Gauss correction

There is a comparable uniqueness result at the **lower sixth** for \(p\equiv7\bmod12\). Write \(n_0=(p-1)/6\), \(n=n_0-h\), and fix \(\alpha<1/3\), \(\eta>0\). In \(0\le h\le\alpha\log p/\log\log p\), at most one tame row \(n!\equiv-c\bmod p\), \(c=\pm1\), can have centered digit \(|(n!+c)/p\bmod p|\le p^{1-\eta}\), for all sufficiently large primes of this class. In particular there is at most one actual square contact. A direct full sixth-power trace has size of order \(p^2\), so the half-power reduction below is useful.

Use the conventions of the [Gauss lift note](factorial-rational-anchor-gauss-lifts.md). At the lower third put \(U=\Xi_1=\Gamma_p(1/3)^3\); with \(T\) the integer trace at denominator 3, the reciprocal root relation gives \(U\equiv T-p/T\bmod p^2\), \(|T|\le2\sqrt p\), and \(3\nmid T\). At the lower sixth the normalized unit is \(\Gamma_p(1/6)^6=U^4\) for \(p\equiv7\bmod12\). Indeed the quadratic Gauss duplication identity
\[
 G(A)G(A\phi)=A(4)^{-1}G(A^2)G(\phi),\qquad A=\omega^{-(p-1)/6}
\]
has \(A^2,A\phi\) the first and second characters at denominator 3; raising to six and using \(G(\phi)^2=\phi(-1)p\) yields the sixth unit \(-\phi(-1)U^4=U^4\). The signs and normalizations are as in (1) of the cited note.

For the backward offset set \(v=6^h,\ u=(-1)^h\prod_{i=0}^{h-1}(6i+1)\). The physical factorial correction at depth two gives
\[
 \big(U^2(n!u/v)^3\big)^2\equiv1+p(H_n-W_p)\pmod{p^2}.
\]
Taking the square root in its actual tame sign \(\sigma\in\{\pm1\}\), then writing \(n!= -c+p d\bmod p^2\) and \(U^2\equiv T^2-2p\), gives
\[
 \sigma T^2(-cu/v)^3
 \equiv1+\frac p2\left(H_n-W_p+6c d+4/T^2\right)\pmod{p^2}.
\]
Consequently \(K=(\sigma T^2(-cu)^3-v^3)/p\) is an integer and the fixed prime invariant \(H_{n_0}-W_p+4/T^2\) has representative
\[
           R-6c d,\qquad
           R=\frac{2K}{v^3}-6\sum_{i=0}^{h-1}\frac1{6i+1}\pmod p .
\]
For \(h\ge1\), \(K\) is a 3-adic unit, so \(R\) has exact denominator exponent \(3h\) at 3; for \(h=0\) it is integral. Those denominators are unaffected by the integer digit term. The common denominator through the band is \(p^{o(1)}\), and \(|R|\le p^{3\alpha+o(1)}\) because \(|T|^2\le4p\) and \(\log |u|=h\log h+O(h)\). Comparison of two small-digit contacts therefore lifts to exact rational equality, which is impossible for different offsets by their denominators. Two signs cannot hit the same tame row. Direct integer Gauss-coefficient and modular factorial computations verified the identity in all 17 nontrivial tame hits at these anchors in the full backward rows tested for \(p<1700\); the size restriction above, not the finite sample, proves uniqueness.
