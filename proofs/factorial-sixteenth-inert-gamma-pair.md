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


## Two real primes give a stronger four-row test

The conjugate Jacobi calculation for fractions \(3/16,5/16\) gives the same marker at the other real prime above \(p\), now for the lower pair \(3m+1,5m+2\). Indeed the lower row for a fraction \(j/16\) is \((\ell p-j)/16\), with \(\ell\equiv7j\bmod16\), \(1\le\ell\le15\). For \(j=3,5\) this gives \(5m+2,3m+1\). The Galois automorphism carrying \(1,7\) to \(3,5\) restricts nontrivially to \(F\), so the same \(x\) now satisfies its labeled condition at the other prime of \(F\).

For four exact hits to any specified nonzero integer targets at these two lower pairs, the simultaneous markers would give \(2x\equiv r_i\) at the two respective primes of \(F\), with signed rational numbers \(r_i\) of absolute value at most 1. If \(r_1=r_2\), the norm of \(2x-r_1\), after clearing the fixed denominator, is divisible by \(p^2\), impossible for large \(p\) since that nonzero norm is \(O(p)\). It is nonzero because \(x\) has odd irrational coordinate \(b\) (the norm equation also forces \(b,d\) odd and \(c\) even modulo 8). If \(r_1\ne r_2\), subtract the two norms. The difference is \((r_1-r_2)(-4a+r_1+r_2)\), whose numerator is divisible by \(p\) but is \(O(\sqrt p)\). Thus \(a=(r_1+r_2)/4\), impossible for odd \(a\). This rules out all four exact hits together. For any four **fixed offsets**, the signed ratios instead are fixed rational numbers not necessarily bounded by 1. Equal ratios are still excluded for large \(p\); unequal ratios fix \(a\) exactly, leaving only finitely many \(\kappa\)'s and then \(O_{\rm offsets,targets}(\log X)\) primes by the same nondegenerate Pell equation.

## The marker persists at every finite two-adic depth

For a fixed \(t\ge3\), set \(M=2^t\) and \(a_*=M/2-1\). Take primes \(p\equiv a_*\bmod M\) (so \(t=v_2(p+1)+1\)), and put \(\mathcal K_t=\mathbb Q(\zeta_M)^{\langle a_*\rangle}\) and \(F_t=\mathcal K_t^+\), the maximal real field of conductor \(M/2\). With the order-\(M\) character over \(\mathbb F_{p^2}\), the same Gross–Koblitz calculation gives
\[
          J(\chi,\chi^{a_*})=-(\Gamma_p(1/M)\Gamma_p(a_*/M))^2.
\]
In the orbit of an odd numerator \(j<M/2\), its Frobenius partner is \(M/2-j\), so the two fractions sum to \(1/2\) and the associated place is a unit place of the Jacobi sum. The numerators above \(M/2\) instead give sum \(3/2\), and their places have valuation two. These halves are paired by complex conjugation. The indexing of the primes is by the inverse Galois automorphism on the distinguished prime, which leaves this conjugate-pair structure unchanged.

Use the classical Weber facts that the full 2-power cyclotomic class number is odd and the maximal real field has full unit signature rank (for references see [Dummit, Remark after Proposition 1](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/note-on-the-equivalence-of-the-parity-of-class-numbers-and-the-signature-ranks-of-units-in-cyclotomic-fields/DFAAD1914CA2C856EA78ECBE4E2E2BC9)). The class number of \(\mathcal K_t\) is also odd: an unramified quadratic extension would remain nontrivial and unramified after compositing with the full cyclotomic field, whose quadratic extension over \(\mathcal K_t\) is ramified at 2. Thus the ideal of \(J\), which is a square, has a principal ideal square root. Choose a generator \(\beta\). The ratio \(\beta\bar\beta/p\) is a totally positive real unit, hence its square root is a unit by the full signatures; balance \(\beta\bar\beta=p\). The quotient \(J/\beta^2\) is a root of unity as before, necessarily a sign, and the unit-place reduction forces the minus sign. It follows at the distinguished place that
\[
                \Gamma_p(1/M)\Gamma_p(a_*/M)\equiv\pm(\beta+\bar\beta).
\]

For completeness \((\beta+\bar\beta)/2\) is integral here. Put \(\alpha=\zeta_M-\zeta_M^{-1}\) and \(D=2-\zeta_{M/2}-\zeta_{M/2}^{-1}\in F_t\), of norm 2. Then \(\mathcal K_t=F_t(\alpha)\), \(\alpha^2=-D\), and \(\mathcal O_{\mathcal K_t}=\mathcal O_{F_t}[\alpha]\). To check the last equality, the conductor–discriminant formula adds \(t[F_t:\mathbb Q]\) to the discriminant exponent of \(F_t\), because every character not in \(F_t\) has conductor \(M\). The relative order basis \((1,\alpha)\) has discriminant \(-4D\). Its norm gives the same exponent, using \(v_2(d_{F_t})=(t-2)[F_t:\mathbb Q]-1\), obtained by the quadratic passage from conductor \(M/2\) to its real subfield. The equality of discriminants proves maximality. In particular \(x=(\beta+\bar\beta)/2\) is a unit at the unique real prime over 2, since \(x^2+Dy^2=p\).

The exact reflected lower indices for this marker are \((p-a_*)/M\) and \((a_*p-1)/M\). Their signed hits with short offsets give \(p\mid N_{F_t}(2Bx\pm A)\) with the ratio \(A/B\) defined from the corresponding two short factorial products. For signed \(1\) targets the norm is nonzero: if \(2Bx=\pm A\) then \(x\) is a rational odd integer, \(B=1\), \(v_2(A)=1\), whereas \(v_2(A/B)\) is a multiple of \(t\). This gives a pointwise impossibility in any norm-coordinate cone where the absolute norm bound is below \(p\). Only the quadratic and quartic CM cases give the general short paired counts above; the degrees grow at higher \(t\). Indeed when \(p=2^{t-1}-1\) is a Mersenne prime, the exact lower anchors are 0 and \((p-1)/2\), and both have signed hits by Wilson. Thus the general tower identity cannot imply an exception-free pointwise exclusion at every depth.


## An all-conjugates obstruction at every depth

For \(t\ge4\), the different conjugate pairs of this depth **cannot all have exact signed-\(1\) hits**. There is a slightly more general statement: take one pair for each real prime of \(F_t\) above \(p\); if the factorial tests at the pairs would all supply the same absolute reduced ratio \(|A/B|\), simultaneous hits are impossible provided \(p\nmid AB\). The signs at the different places need not agree.

Indeed the simultaneous conditions \(2Bx\equiv\pm A\bmod\mathfrak q\) at every real prime \(\mathfrak q\mid p\) yield
\[
                    z=(4B^2x^2-A^2)/p\in\mathcal O_{F_t}.
\]
Moreover \(z\equiv -A^2p^{-1}\bmod 4B^2\mathcal O_{F_t}\). Choose the integer representative \(r_0\) of this class so \(0<r_0+A^2/p<4B^2\); this is possible because \(A^2/p\) is nonintegral. Every real embedding of \(z\) lies between \(-A^2/p\) and \(4B^2-A^2/p\), because \(x^2+Dy^2=p\) and \(D\) is totally positive. Thus every conjugate of the algebraic integer \((z-r_0)/(4B^2)\) is strictly between \(-1\) and \(1\). Its integer norm forces it to vanish, so \(x^2\) is rational. Then \(p-x^2=Dy^2\) is rational and nonzero (if \(y=0\), \(\sqrt p\in F_t\), impossible for an odd prime in this field ramified only at 2). This is a contradiction: at the unique prime above 2 of \(F_t\) the valuation of a nonzero rational is a multiple of the even degree \([F_t:\mathbb Q]\), whereas \(D\) has valuation one, making \(v(Dy^2)\) odd.

For exact signed-\(1\) hits \(|A/B|=1\) at every conjugate pair. At depth \(t=3\), \(F_t=\mathbb Q\); the same residue calculation at exact signed-\(1\) would give \(4x^2=p+1\), which permits only the prime \(p=3\). Thus from depth four onward an individual pair can still hit (including the Mersenne example), but the entire collection of conjugate pairs cannot hit together.


There is also a quantitative version when some conjugate pairs miss. Keep a common reduced absolute ratio \(|A/B|\) at all pairs being tested, with \(p\nmid AB\). Set \(f=[F_t:\mathbb Q]\), and let \(k\) be the number of the \(f\) paired conditions that do not hit. With the same \(r_0\) as above set
\[
 w=\frac{x^2-(A^2+p r_0)/(4B^2)}p\in p^{-1}\mathcal O_{F_t},
 \qquad
 \rho=\max\left(\frac{r_0+A^2/p}{4B^2},\,1-\frac{r_0+A^2/p}{4B^2}\right)<1.
\]
The constant subtracted from \(x^2\) before dividing by \(p\) is an integer. At every hit place \(w\) is locally integral; at the \(k\) other places it has valuation at least \(-1\). Thus \(p^k N_{F_t/\mathbb Q}(w)\) is an integer. For \(t\ge4\), \(w\ne0\) by the same rational-\(x^2\) valuation argument, and all its archimedean conjugates have absolute value at most \(\rho\). Consequently
\[
                          k\ \ge\ f\,\log(1/\rho)/\log p .
\]
At exact signed-\(1\) anchors \(r_0=1\), \(\rho\le3/4\), and at least \(\lceil f\log(4/3)/\log p\rceil\) conjugate pairs must miss. The bound is useful for deep towers even though the individual-pair count was proved only in the quartic case.
