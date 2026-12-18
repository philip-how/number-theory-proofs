# Paired factorial exclusions at inert sixths, thirds, and eighths

*AI-assisted research note. These are two-family tests for actual factorial residues. An individual isolated square witness is not ruled out.*

For an actual factorial anchor with reduction \(\alpha\bmod p\), let \(R_\alpha(h)\) be the rational reduction of the short product for moving the anchor by integer \(h\):
\[
 R_\alpha(h)=\prod_{\ell=1}^h(\alpha+\ell)\ (h\ge0),\qquad
 R_\alpha(-k)=\left(\prod_{\ell=0}^{k-1}(\alpha-\ell)\right)^{-1}.
\]
All offsets below are \(o(p)\); the displayed rational factors in each case are then units at \(p\). Put \(L=\log p/\log\log p\) in the pointwise statements, and \(h^\pm=\max(\pm h,0)\). A hit is an actual congruence to one of the specified signs modulo \(p\); excluding it also excludes a square hit. Wilson reflects any stated exclusion, with reciprocal targets (and a sign) when the targets are not \(\pm1\).

## Sixth and third: both split and inert primes

For \(p=2M+1\), elementary duplication by reflecting the odd factors gives
\[
               (2m)!\equiv(-4)^m\,m!M!/(M-m)!\pmod p
               \qquad(2m<p).
\]
For \(p=6m+5\), \(M=3m+2\), this yields
\[
 \left((2m)!^2/m!\right)^6
            \equiv(-1)^{M+1}9^6/2^{14}\pmod p,
\]
since \((2m+1)(2m+2)\equiv-2/9\) and \(2^{12m}\equiv2^{-8}\). If \(m+h\) and \(2m+k\) hit signs of fixed nonzero \(c_1,c_2\), set
\[
              A/B=c_2^2 R_{-5/6}(h)/(c_1 R_{-10/6}(k)^2)
\]
in reduced terms. Then
\[
                     2^{14}A^6-(-1)^{M+1}9^6 B^6\equiv0\bmod p .
\]
This integer cannot vanish: for the plus sum sign it is positive, and otherwise a rational sixth power would have 2-adic valuation \(-14\). At \(p\equiv11\bmod12\), where \(M\) is odd, it factors into two nonzero cubic factors. Comparing their heights with \(p\) rules out simultaneous hits whenever both \(h^++2k^-\) and \(h^-+2k^+\) are at most \((1/6-\epsilon)L\) for \(p\equiv5\bmod12\), or \((1/3-\epsilon)L\) for \(p\equiv11\bmod12\). For equal offsets one can improve the two corresponding constants on \(|h|\) to \(1/9\) and \(2/9\): in the reduced ratio the even-index factors of the product at \(-10/6\) cancel the matching initial half of the product at \(-5/6\). This leaves at most \((3/2)|h|+O(1)\) factors on either side; bare powers of 2 and 3 are subpolynomial in these logarithmic windows.

For \(p=6m+1\) the same duplication gives \((2m)!^2/m!\equiv(-4)^m M!\), \(M=3m\). For hits to the signs of \(1\), set \(A/B=R_{-1/6}(h)/R_{-1/3}(k)^2\); the marker becomes \(A^6-(-1)^{M+1}B^6\). A zero for the difference sign would require \(h=2k\) by 3-adic valuation. For nonzero \(k\), the factor at \(-1/6\) then has 2-adic valuation \(-h\), while the factor at \(-1/3\) has the opposite weak sign, so equality is impossible. The exact pair \(h=k=0\) is excluded by the [existing cubic–sextic mutual exclusion](factorial-cubic-quartic-sextic-anchors.md#a-prime-cannot-hit-both-the-cubic-and-sextic-indices). Factor the difference into linears and quadratics for \(p\equiv7\bmod12\), and the sum into a quadratic and a quartic for \(p\equiv1\bmod12\). Thus the same two weighted offset lengths at most \((1/2-\epsilon)L\) or \((1/4-\epsilon)L\), respectively, rule out simultaneous hits for these split classes.

There is a common polynomial-width averaged consequence on **all four prime classes** just treated. For every offset pair \(|h|,|k|\le H=o(X)\) the marker is a fixed nonzero integer for each class, of logarithmic height \(O(H\log(2+H))\), aside from the exact split pair already excluded. Thus for \(X<p\le2X\) the number of possible exceptional primes is \(O(H^2[1+H\log(2H)/\log X])\) for \(H\ge1\), or \(O(H[1+H\log(2H)/\log X])\) for equal offsets. These are density-zero sets of primes for \(H\le X^{1/3-\delta}\), or \(H\le X^{1/2-\delta}\) for equal offsets. The general fixed targets in the inert argument are allowed; the stated split zero audit uses signed \(1\).

## Eighths at \(p\equiv5\bmod8\): an elementary paired obstruction

Write \(p=8m+5\), \(M=4m+2\). The same duplication gives
\[
          ((p-1)/4)!^4\equiv (m!/(3m+1)!)^4\pmod p.
\]
Indeed \(2m+1\equiv-1/4\), \(3m+2\equiv1/8\), \(M!^4\equiv1\), and \(16\cdot4^{4m}\equiv1\bmod p\). If both actual rows \(m+h\) and \(3m+1+k\) hit the signs of 1, set \(A/B=R_{-7/8}(k)/R_{-5/8}(h)\). Then the quartic fourth power equals \((A/B)^4\). Write \(p=x^2+y^2\) with \(x\) odd and \(y\) even. The [Gaussian quartic test](factorial-cubic-quartic-sextic-anchors.md) gives \(p\mid(2A^2y-B^2)(2A^2y+B^2)\). A zero factor would force \(|A|=1\) and \(2|y|=B^2\), hence \(v_2(B)=1\) because \(p\equiv5\bmod8\) forces \(v_2(y)=1\). But \(v_2(A/B)=3(h-k)\), excluding that possibility. Comparing size with \(p\) rules out simultaneous hits if
\[
          k^++h^-\le(1/4-\epsilon)L,\qquad
          h^++k^-\le(1/2-\epsilon)L.
\]
For the same offset \(h=k\) this gives \(|h|\le(1/4-\epsilon)L\). This is a paired obstruction only.

## Eighths at \(p\equiv3\bmod8\): an extension-field Jacobi marker

Write \(p=8m+3\). Over \(\mathbb F_{p^2}\) take \(\chi=\omega_{p^2}^{-(p^2-1)/8}\) using the distinguished \(p\)-adic embedding, and the canonical additive character from the trace. Frobenius symmetry gives \(g(\chi)=g(\chi^3)\) and makes \(J=J(\chi,\chi^3)\) fixed by \(\zeta_8\mapsto\zeta_8^3\), so \(J\in\mathbb Z[\sqrt{-2}]\). Its norm is \(p^2\), and \(J=g(\chi)^2/g(\chi^4)\). The character \(\chi^4\) is the norm lift of the quadratic character over \(\mathbb F_p\). The [Hasse–Davenport lift](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/NumberTheory/GaussJacobiAndWeil/HasseDavenport.html) gives \(g_{p^2}(\chi^4)=-g_p(\phi)^2=p\). The [Gross–Koblitz formula](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) has fractions \(1/8,3/8\) and gives, with \(\pi^{p-1}=-p\),
\[
                  g(\chi)=-\pi^{(p-1)/2}U_1U_3,\qquad
                  J=-(U_1U_3)^2,\qquad U_j=\Gamma_p(j/8).
\]
Thus \(J\) is a unit at the distinguished prime over \(p\). Since \(\mathbb Z[\sqrt{-2}]\) is norm-Euclidean (round coefficients, with error norm at most \(3/4\)), its conjugate divisibility and norm give \(J=\pm K_0^2\), where \(K_0=u+v\sqrt{-2}\) is a unit at the distinguished prime and has norm \(p\). The sign is negative: otherwise reduction of the displayed formula would make \(-1\) a square in \(\mathbb F_p\). Hence \(U_1U_3\equiv\pm2u\bmod p\), since \(\overline{K_0}\equiv0\). Here \(u,v\) are odd from \(p=u^2+2v^2\equiv3\bmod8\).

The gamma arguments correspond modulo \(p\) to the factorial rows \(5m+1,7m+2\) (each row plus one reduces to its gamma argument). Their Wilson reflections are \(3m+1,m\). If both lower rows \(m+h,3m+1+k\) hit the signs of 1, put \(A/B=R_{-3/8}(h)R_{-1/8}(k)\). The identity forces \(2Bu\equiv\pm A\bmod p\). If \(2B\sqrt p+|A|<p\), this must be an integer equality, yielding \(B=1\) and \(A=\pm2u\). But \(v_2(A/B)=-3(h+k)\), not \(1=v_2(2u)\). Thus no such pair occurs whenever
\[
          h^++k^+\le(1-\epsilon)L,\qquad
          h^-+k^-\le(1/2-\epsilon)L .
\]
This gives symmetric width \((1/4-\epsilon)L\) and sharper one-sided widths. The \(p\equiv7\bmod8\) orbit is reflective and gives no analogous new paired statement here.

For either of the two inert octic classes, count for each \((h,k)\) over the \(O(\sqrt X)\) possible norm coordinates \(u\) or \(y\). The nonzero linear factors \(2Bu\pm A\), or \(2A^2 y\pm B^2\), have logarithmic height \(O(\log X+H\log(2H))\) for \(|h|,|k|\le H\); nonvanishing for the signed target was proved above. This gives \(O(\sqrt X H^2[1+H\log(2H)/\log X])\) possible paired incidences, or \(O(\sqrt X H[1+H\log(2H)/\log X])\) for equal offsets. Thus all such paired contacts are absent on a density-one set of primes when \(H\le X^{1/6-\delta}\), or \(H\le X^{1/4-\delta}\) for equal offsets. These results cannot exclude either member of a pair in isolation.


## A quadratic sign test at \(p\equiv7\bmod8\)

There is an elementary partial test in this last inert octic class. Write \(p=8m+7\) and let \(\chi\) be the quadratic character. Then
\[
                         \chi\big((3m+2)!/m!\big)=1 .
\]
To see this, map \(1,\ldots,4m+3\) to itself by doubling and then replacing \(2j\) by \(p-2j\) whenever it is larger than \((p-1)/2\). This is a permutation. As \(\chi(2)=1\) and \(\chi(-1)=-1\), comparison of the character sums before and after shows that the sum on \(I=\{2m+2,\ldots,4m+3\}\) is zero, hence its character product is \((-1)^{m+1}\). The map sends the interval \(m+1,\ldots,3m+2\) onto \(I\), its first \(m+1\) entries by doubling alone and its last \(m+1\) by doubling and reflecting. The additional sign \((-1)^{m+1}\) cancels that product. So the two exact factorials cannot hit **opposite** signs of 1 at the same prime. For offsets the ratio character is multiplied by the explicit quadratic character of the two short factors. This does not exclude same-sign pairs or an individual hit. The [higher dyadic tower marker](factorial-sixteenth-inert-gamma-pair.md) treats other pairs at these primes.
