# Factorial square divisibility at the three-eighths anchor

*AI-assisted proof note, December 2026. No priority claim.*

This note gives an exact prime-square test near \(3(p-1)/8\), an unconditional sparse exceptional set at the exact anchor, and an exclusion coupling this anchor to \((p-1)/8\). These are restrictions on specified intermediate prime ranges, not a proof of squarefreeness for a fixed factorial shift.

## Exact lift

Let \(p=8r+1\) be prime. Write
\[
p=a^2+2b^2=g^2+d^2,
\]
with \(a,g\) odd and \(d>0\). In particular \(4\mid d\). Let \(c\) be a fixed nonzero rational shift. At primes not dividing its numerator or denominator, congruences involving \(c\) have their usual meaning in \(\mathbb Z_p\). For \(n=3r+s\), \(0\le n<p\), put
\[
(U,V)=
\begin{cases}
\left(8^s,\ \displaystyle\prod_{j=1}^{s}(8j-3)\right),&s\ge0,\\
\left(\displaystyle\prod_{j=0}^{t-1}(-8j-3),\ 8^t\right),&s=-t<0.
\end{cases}
\]
Set \(H_n=\sum_{j=1}^n1/j\bmod p\) and \(W=((p-1)!+1)/p\). If the first-power test \(n!\equiv-c\pmod p\) holds, there is a unique sign \(\varepsilon\in\{1,-1\}\) satisfying
\[
2a^2c^4U^4\equiv\varepsilon dV^4\pmod p.
\]
After that first-power test, the exact square test is
\[
n!+c\equiv0\pmod{p^2}
\quad\Longleftrightarrow\quad
2a^2c^4U^4\equiv
\varepsilon dV^4
\left[1+\frac p2\left(3(H_n-W)+\frac1{a^2}+\frac1{2g^2}\right)\right]
\pmod{p^2}.
\]
The signed congruence modulo \(p\) is necessary, but by itself is not sufficient to establish the first-power test.

### Derivation

Let \(\omega\) be the Teichmüller character, \(\chi=\omega^{-r}\), and \(\phi=\chi^4\). The standard Jacobi-sum identities
\[
J(B,B)=B(4)^{-1}J(B,\phi),\qquad
J(B,C)=B(-1)J(B,\overline{BC})
\]
follow respectively by changing \(x(1-x)\) to \((1-y^2)/4\) and by a fractional-linear substitution. The second identity, with symmetry, gives \(J(\chi^3,\phi)=J(\chi,\phi)\). Thus \(A=J(\chi,\phi)\) lies in the quadratic subfield \(\mathbb Q(\sqrt{-2})\) fixed by \(\chi\mapsto\chi^3\), while \(G=J(\chi^2,\phi)\) lies in \(\mathbb Q(i)\). Their complex norms are \(p\), so write \(A=a+b\sqrt{-2}\), \(G=g+di\), up to signs of the coordinates. They are \(p\)-adic units in the embedding used below. The absolute values of the coordinates are well defined by the representations of \(p\) in the two Euclidean quadratic rings.

The [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) gives
\[
J(\chi^j,\chi^j)=-\frac{\Gamma_p(j/8)^2}{\Gamma_p(j/4)}
\quad(j=1,2,3),
\]
since each sum of exponents is less than \(p-1\). On taking fourth powers in the ratio for \(j=3\) and \(j=1\), the character twist \(\chi(4)^{-2}\) disappears. Morita reflection gives \(\Gamma_p(1/2)^2=-1\) and
\[
\Gamma_p(3/8)^8
=\frac{\Gamma_p(1/8)^8}{\Gamma_p(1/4)^8}
=-\frac{A^4}{G^2}.
\]

For \(0\le j<p\), the unit blocks in Morita's gamma function give
\[
\frac{\Gamma_p(j+1+pt)}{\Gamma_p(j+1)}
\equiv1+pt(H_j-W)\pmod{p^2}
\qquad(t\in\mathbb Z_p).
\]
For one positive integral step, the residues \(1,\ldots,j\) in the block have an extra \(p\) in their representatives. Expanding the product uses \(H_{p-1}=0\pmod p\) and the factor \((p-1)!=-1+pW\). Iteration and continuity give the displayed formula. Apply it at \(j=3r\), \(t=-3/8\), and use reflection at \(3/8=-3r+3p/8\). Also,
\[
\left(\frac{n!}{(3r)!}\right)^8
\equiv(V/U)^8\bigl[1+3p(H_n-H_{3r})\bigr]\pmod{p^2}.
\]
This gives
\[
(n!)^8 U^8 A^4/G^2
\equiv -V^8\bigl[1+3p(H_n-W)\bigr]\pmod{p^2}.
\]
Since the conjugates are \(p/A,p/G\), their trace equations give
\[
A^4/G^2\equiv\frac{4a^4}{g^2}
\left(1-\frac p{a^2}+\frac p{2g^2}\right)\pmod{p^2}.
\]
In a given nonzero residue fibre modulo \(p\), taking eighth powers is injective modulo \(p^2\). Substitute \(c^8\) in the last factorial identity, multiply by \(g^2\), and use \(g^2=p-d^2\). This gives
\[
(2a^2c^4U^4)^2\equiv (dV^4)^2
\left[1+p\left(3(H_n-W)+\frac1{a^2}+\frac1{2g^2}\right)\right]\pmod{p^2}.
\]
Taking the square root in the specified signed fibre proves the test.

## Actual prime-divisor exclusions

At the exact anchor \(s=0\), for \(c=\pm1\), the first-power marker requires \(p\mid 2a^2\pm d\). This integer is even and lies strictly between \(-p\) and \(3p\). Its only possible multiples of \(p\) are \(0,2p\). It is not zero since \(2a^2\equiv2\pmod4\) and \(4\mid d\). Thus \(d=4b^2\). For \(p\le X\), this forces \(b\ll X^{1/4}\) and
\[
(a-g)(a+g)=d^2-2b^2=2b^2(8b^2-1).
\]
The divisor bound gives \(O_\delta(X^{1/4+\delta})\) candidate primes for any fixed \(\delta>0\), including all prime-square witnesses at the exact anchor.

For any fixed nonzero rational \(c=C/D\), and fixed \(\kappa<1/8\), the number of first-power pairs with \(p\le X\) and
\[
\left|n-\frac{3(p-1)}8\right|
\le\kappa\frac{\log p}{\log\log p}
\]
is \(o(X)\). To see this on a dyadic block \(p\asymp X\), the marker is
\[
2C^4a^2U^4\pm dD^4V^4=kp.
\]
The bounds \(|U|^4,|V|^4\le X^{4\kappa+o(1)}\) ensure \(dD^4V^4<p\) for large \(X\). Hence \(0\le k\le2C^4U^4\). For an interior \(k\) let \(A_0=2C^4U^4-k\), \(B_0=2k\). Then \(|A_0a^2-B_0b^2|\ll_c\sqrt X\,V^4\); dividing by \(A_0(a+\sqrt{B_0/A_0}\,b)\gg\sqrt X\), with the coordinates positive, gives \(|a-\sqrt{B_0/A_0}\,b|\ll_c V^4\). This leaves \(O_c(\sqrt X(1+V^4))\) choices per \(k\). Summing over \(k\) costs \(X^{1/2+4\kappa+o(1)}\), because exactly one of \(U,V\) is \(8^{|s|}\) or 1. At \(k=0,2C^4U^4\) one coordinate is \(O_c(X^{1/4}|V/U|^2)\), leaving \(X^{3/4+2\kappa+o(1)}\) choices. Each exponent is below 1. Summing offsets and dyadic blocks proves the stated bound. Wilson first-power reflection gives the same result near \(5(p-1)/8\), using the fixed shifts \(\pm1/c\).

## Two-anchor exclusion

At \(n_1=r+s\), define \(U_1,V_1\) by the same offset formulas but with each \(3\) replaced by \(1\). At \(n_3=3r+t\) use \(U_3,V_3\) from the three-eighths formulas. If both \(n_1!+c_1\) and \(n_3!+c_3\) are divisible by \(p\), the [first-power marker at \(1/8\)](factorial-octic-anchor-square-test.md) gives \(8a^2d c_1^4U_1^4\equiv\pm V_1^4\), by the same Jacobi calculation above with \(A^4G^2\) in place of \(A^4/G^2\). Eliminate \(a\) using the \(3/8\) marker. Then
\[
4d^2(c_1U_1V_3)^4\equiv\pm(c_3U_3V_1)^4\pmod p.
\]
For the plus sign use \(d^2\); for the minus sign replace it by \(-g^2\). In either case
\[
2e(c_1U_1V_3)^2\equiv\pm(c_3U_3V_1)^2\pmod p,
\qquad e\in\{d,g\}.
\]
In particular equal signed offsets \(s=t\), shifts of equal absolute value, and any fixed \(\kappa<1/4\) with \(|s|\le\kappa\log p/\log\log p\), cannot both hit for large \(p\). Cancel the common shift. Since the offsets have the same sign, each cross-product \(U_1V_3,U_3V_1\) has size at most \(p^{\kappa+o(1)}\) and has the same 2-adic valuation as the other. Both terms of the last congruence are \(o(p)\), but equality is impossible because of the extra factor \(2e\). At exact offsets the terms are simply \(2d\) or \(2g\) and \(\pm1\), so the simultaneous hit is impossible for every \(p\equiv1\pmod8\). The same parity argument works for unequal same-direction offsets with \(s\ge t\) and \(|s|,|t|\le\kappa\log p/\log\log p\).

Finite checks exercised the exact mod-\(p^2\) gate on 2,187 prime/offset cases through \(p=8000\), choosing the shift individually to force the tame residue; there was one square hit and no mismatch. A separate finite exact-anchor scan with \(c=\pm1\) found no first-power hit among the 4,466 primes \(p\equiv1\pmod8\) through 200,000. Neither check is used for the asymptotic claims.

## Quantitative reconstruction of the lift residual

The square test also identifies a specific short rational representative of the actual harmonic–Wilson residual, not just an unspecified possible lift. Write \(c=C/D\), \(D>0\), and suppose the tame test holds. Set
\[
L_0=2a^2C^4U^4,\quad T_0=dD^4V^4,\quad
k=\frac{L_0-\varepsilon T_0}{p}\in\mathbb Z,\quad
\mathcal R=3(H_n-W)+\frac1{a^2}+\frac1{2g^2}\pmod p.
\]
Then the exact square condition is \(\mathcal R\equiv 2\varepsilon k/T_0\pmod p\). In forward offsets \(0\le s\le\kappa\log p/\log\log p\) for a fixed \(\kappa<1/8\), one has \(|k|=p^{o(1)}\) and \(T_0\le p^{1/2+4\kappa+o(1)}\). Therefore, for every fixed \(0<\eta<1/2-4\kappa\), a square hit forces the least denominator among rational representatives \(u/v\) of \(\mathcal R\) with \(|u|\le p^\eta\) to be exactly
\[
\frac{T_0}{\gcd(2k,T_0)}.
\]
Here representatives are required to have \(v>0\) and \(p\nmid v\), and the displayed fraction for the residual is viewed in lowest terms. Any representative with a smaller denominator would give a cross-multiplied integer discrepancy of size \(p^{1/2+4\kappa+\eta+o(1)}<p\), so its congruence would force rational equality.

Every odd prime \(\ell\mid d\) with \(\left(\frac2\ell\right)=-1\), \(\ell\nmid C U\), occurs to its full exponent from \(T_0\) in this reconstructed denominator. Indeed \(\ell\mid a,d\) would imply \(g^2\equiv2b^2\pmod\ell\), impossible by the symbol and the coprimality of \(a,b\). Thus \(\ell\nmid L_0\), and \(\ell\nmid k\) follows from \(kp=L_0-\varepsilon T_0\). Likewise every odd \(\ell\mid V\) with \(\ell\nmid aCU\) occurs to its full exponent from \(T_0\). For backwards offsets with \(|s|\le\kappa\log p/\log\log p\), the same reconstruction argument works whenever \(4\kappa<\eta<1/2\), since then \(|k|\le p^{4\kappa+o(1)}\) and \(T_0=p^{1/2+o(1)}\) as an upper bound.

At the exact \(3/8\) anchor with \(c=\pm1\), the only tame shape \(d=4b^2\) has \(\varepsilon=-1\), \(k=2\). Hence a square hit would force
\[
\mathcal R\equiv-\frac1{b^2}\pmod p,\qquad
H_{3r}-W\equiv\frac{1-4d}{6d^2}\pmod p.
\]
In particular every such square hit would be noncritical (\(H_{3r}\ne W\)) since \(p>4d\) for \(p\ge17\). The shortest denominator for \(\mathcal R\) among the short-numerator representatives is then \(b^2\). These are tests on the actual wild residual of a tame prime; they do not assert how often its required rational value occurs.

## Exact-anchor denominator size and examples

At the exact anchor with \(c=\pm1\), the necessary \(d=4b^2\) gives
\[
 (a-g)(a+g)=a^2-g^2=d^2-d/2 .
\]
Here \(a>g\), both are odd, and \(a\ge\sqrt{p-\sqrt p/2}\). Thus \(a-g\ge2\) and \(d^2\ge 2a+d/2\). In particular an actual square hit forces the minimal denominator \(b^2\) of \(\mathcal R\), among representatives with numerator bounded by \(p^{1/2-\eta}\) for any fixed \(0<\eta<1/2\), to be a square between \((\sqrt2/4-o(1))p^{1/4}\) and \(\sqrt p/4\). Indeed, \(\mathcal R=-1/b^2\) and a competing fraction \(u/v\) with \(v\le b^2\) has cross discrepancy \(|u b^2+v|=o(p)\), which forces equality over the rationals.

Neither sign can be excluded at first power. The following records ordinary integer multiplication modulo \(p^2\) for \(n=3(p-1)/8\). Every quotient is nonzero and hence none of these contacts lifts to a square divisor.

| \(p\) | \(n\) | \(\sigma=n!\bmod p\), written as \(\pm1\) | \((n!-\sigma)/p\bmod p\) |
|---:|---:|---:|---:|
| 555097 | 208161 | -1 | 25473 |
| 7579657 | 2842371 | -1 | 5251373 |
| 8899441 | 3337290 | -1 | 2222213 |
| 21764537 | 8161701 | 1 | 21325255 |
| 28807001 | 10802625 | 1 | 5380513 |
| 84953377 | 31857516 | 1 | 35135656 |

For stronger first-power count exponents over growing windows, see the [three-eighths and five-eighths contact bounds](factorial-three-eighths-gates.md). The denominator restriction above is not a count of square hits.
