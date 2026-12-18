# An inert sixteenth-index factorial pair and a quartic norm test

*AI-assisted research note. The result excludes paired contacts for most primes in one congruence class. It does not exclude either contact in isolation.*

Let \(p=16m+7\) be prime. The two lower factorial anchors are \(m\) and \(7m+3\), reducing modulo \(p\) to \(-7/16\) and \(-1/16\). For fixed nonzero \(c_1,c_2\) and fixed offsets \(h,k\), at most \(X^{1/2+o(1)}\) primes \(X<p\le2X\) can satisfy both
\[
                   (m+h)!\equiv\pm c_1,\qquad (7m+3+k)!\equiv\pm c_2
                      \pmod p .
\]
The same two-family exclusion holds simultaneously for all offsets in a logarithmic-width window described below, on a density-one set of primes in this class. Wilson also gives the reflected companion versions with reciprocal targets.

## The extension-field Jacobi sum

Work over \(\mathbb F_{p^2}\) with the canonical trace additive character, and set \(\chi=\omega_{p^2}^{-(p^2-1)/16}\) at the chosen \(p\)-adic embedding. Frobenius gives \(g(\chi)=g(\chi^7)\), and their Jacobi sum \(J=J(\chi,\chi^7)\) lies in the quartic field
\[
 \mathcal K=\mathbb Q(\zeta_{16})^{\langle7\rangle}
            =F(\alpha),\qquad F=\mathbb Q(\sqrt2),\
               \alpha=\zeta_{16}-\zeta_{16}^{-1},\quad \alpha^2=\sqrt2-2.
\]
Here \(\langle7\rangle\) refers to the cyclotomic Galois automorphism. The character \(\chi^8\) is the quadratic norm lift. Hasse–Davenport gives \(g(\chi^8)=p\), since the square of the quadratic Gauss sum over \(\mathbb F_p\) is \(-p\). Gross–Koblitz uses fractions \(1/16,7/16\), whose sum is \(1/2\), so with \(U_j=\Gamma_p(j/16)\),
\[
       g(\chi)=-\pi^{(p-1)/2}U_1U_7,\qquad
       J=g(\chi)^2/p=-(U_1U_7)^2.
\]
The standard inputs are [Gross–Koblitz](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/gross_koblitz.pdf) and the [Hasse–Davenport lift](https://www.cslib.io/cslib-frontier/CslibFrontier/Foundations/NumberTheory/GaussJacobiAndWeil/HasseDavenport.html).

We verify the principalization and sign. The cyclic quartic field \(\mathcal K\) has discriminant \(2^{11}\), by the conductor–discriminant formula: the quadratic character has conductor 8 and the two quartic characters conductor 16. This is also the discriminant of \(\mathbb Z[\sqrt2,\alpha]\), by the relative basis \((1,\alpha)\) over \(\mathbb Z[\sqrt2]\), so the order displayed is maximal. Minkowski's bound is less than 7. The primes 3 and 5 are inert, because their classes have order 4 in \((\mathbb Z/16)^\times/\langle7\rangle\). The only prime ideal of norm \(\le6\) is the totally ramified prime over 2, principal since \(N_{\mathcal K/\mathbb Q}(\alpha)=2\). Thus the class number is one.

Every unit of \(\mathcal K\) is real. The quotient of a unit by its complex conjugate is a root of unity by Kronecker, and the only roots of unity of \(\mathcal K\) are \(\pm1\): its unique quadratic subfield is the real \(F\), and an odd-order root would give ramification outside 2. An anti-real unit would be \(\alpha v\) with \(v\in F\), whose relative norm \((2-\sqrt2)v^2\) has odd valuation at the prime over 2 in \(F\), impossible for a unit. Thus the units are \(\pm(1+\sqrt2)^j\).

All four primes over \(p\) have degree one. The Jacobi sum is a unit at the distinguished prime and at the place obtained using the conjugate character pair \(\chi^3,\chi^5\), by the same Gross–Koblitz calculation. These places are not conjugate under complex conjugation (the class of 3 has order four and its square is complex conjugation). Since \(J\bar J=p^2\), \(J\) has valuation two at their two conjugates. Choose \(\beta\) generating the product of these two conjugate ideals. The ratio \(\beta\bar\beta/p\) is a totally positive unit of \(F\), hence an even power of \(1+\sqrt2\). Rescale \(\beta\) by a real unit so \(\beta\bar\beta=p\). The quotient \(J/\beta^2\) is then a unit of archimedean absolute value 1, hence \(\pm1\). Since \(J=-(U_1U_7)^2\) and \(-1\) is a nonsquare in the distinguished residue field, the sign is negative.

Write \(\beta=x+y\alpha\) with \(x,y\in\mathbb Z[\sqrt2]\). We have the relative norm identity and reduction
\[
                 x^2+(2-\sqrt2)y^2=p,\qquad U_1U_7\equiv\pm2x .
\]
For the reduction, \(\bar\beta\) vanishes and \(\beta+\bar\beta=2x\). The gamma arguments \(1/16,7/16\) correspond to the actual upper factorial rows \(9m+3,15m+6\), respectively, after reduction of their row plus one modulo \(p\); their reflected rows are \(7m+3,m\).

## Actual paired hits imply a Pell equation

For offsets \((h,k)\), form the short ratio of the two lower anchor ratios divided by \(c_1 c_2\); write it in reduced terms as \(A/B\), \(B>0\). The anchor comparison and Wilson give
\[
                          2B x\equiv\pm A
\]
at the distinguished real prime of \(F\) whenever both actual rows hit. Consequently \(N_F(2Bx+\epsilon A)=\kappa p\) for some sign \(\epsilon\) and integer \(\kappa\). Since the relative norm is \(p\), both real embeddings of \(x\) have absolute value at most \(\sqrt p\). In a dyadic prime interval,
\[
                     |\kappa|\ll B^2+A^2/X.
\]
Write \(x=a+b\sqrt2,\ y=c+d\sqrt2\), and put \(D=4B^2,\ E=4\epsilon ABa+A^2\). The norm condition is \(D N_F(x)=\kappa p-E\). Also \(2 N_F(y)^2=N_F(p-x^2)=(p+N_F(x))^2-4a^2p\). Substitution gives
\[
 2D^2N_F(y)^2=(D+\kappa)^2p^2-Wp+E^2,\qquad
 W=4D^2a^2+2(D+\kappa)E .
\]
Here \(a\) is odd, since \(p=a^2+2b^2+2(c-d)^2+2d^2\) is odd. The exceptional value \(\kappa=-D\) is impossible: expanding \(N_F(2Bx+\epsilon A)+Dp\) gives
\[
                 (2Ba+\epsilon A)^2
                     +D\bigl(a^2+2(c-d)^2+2d^2\bigr)>0.
\]
Completing the conic now yields
\[
              [2(D+\kappa)^2p-W]^2
                 -2[2(D+\kappa)D N_F(y)]^2
                    =W^2-4(D+\kappa)^2 E^2 .
\]
A zero right side would force \(N_F(y)=0\), by nonsquareness of 2. Then \(y=0\) and \(x^2=p\) in \(\mathbb Q(\sqrt2)\), impossible for odd prime \(p\). For each fixed \(a,\kappa,\epsilon\), the norm equation with nonzero right side has \(X^{o(1)}\) solutions when \(A,B\) have polynomial size: factor the principal ideal in \(\mathbb Z[\sqrt2]\), use the divisor bound, and count \(O(\log X)\) unit multiples of polynomially bounded height. The same uniform bound applies even though the right side varies with the integer coordinate \(a\).

Summing over \(|a|\le\sqrt{2X}\), \(\kappa\), and the signs gives the uniform count
\[
                       X^{1/2+o(1)}(B^2+A^2/X).
\]
In particular the fixed-offset assertion is \(X^{1/2+o(1)}\). At exact offsets and \(c_1=c_2=1\), \(A=B=1\), the norm is \(1\bmod8\), while \(p\equiv7\bmod8\) and \(|N_F(2x\pm1)|\le(2\sqrt p+1)^2\); therefore \(\kappa=-1\) for all sufficiently large \(p\). This identifies an especially simple exact norm constraint, not a pointwise exclusion.

For growing offsets the ratio has \(\log|A|\le(h^++k^+)\log\log X+O((|h|+|k|)\log\log\log X+(|h|+|k|)+1)\) in logarithmic windows, and the analogous estimate for \(B\) uses \(h^-+k^-\). Thus for any fixed \(\delta>0\) there are \(o(X/\log X)\) primes allowing **any** pair with
\[
 h^++k^+\le(3/4-\delta)\frac{\log X}{\log\log X},\qquad
 h^-+k^-\le(1/4-\delta)\frac{\log X}{\log\log X}.
\]
Indeed both \(B^2\) and \(A^2/X\) are then at most \(X^{1/2-2\delta+o(1)}\), and the number of offsets is only polylogarithmic. This concerns the pair and not any single anchor.
