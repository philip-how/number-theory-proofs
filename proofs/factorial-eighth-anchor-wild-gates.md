# Actual factorial square contacts near an eighth anchor

*AI-assisted proof note.* Fix \(c\ne0\). Let \(p=8m+1\) be prime, \(n=m+s\), and \(0\le s\le\alpha\log p/\log\log p\) for fixed \(0\le\alpha<1/4\). The two quadratic Jacobi coordinates of \(p\) give exact tame and wild gates for \(p\mid n!+c\) and \(p^2\mid n!+c\). This concerns the indicated anchor and sectors, not generic polynomial-size square divisors.

Write \(p=A^2+2B^2=C^2+D^2\) using the signs of the Jacobi sums below; in particular \(D\) is the even coordinate in the second representation. Put
\[
 u=-c\,8^s,\quad v=\prod_{i=1}^s(8i-1),\quad
 U=u^4,\quad V=\pm v^4,\quad W_p=((p-1)!+1)/p .
\]
The sign in \(V\) is a fixed choice for the particular coordinate branches and prime. In particular \(U=p^{o(1)}\), \(V\) is odd, and \(|V|\le p^{4\alpha+o(1)}\).

The tame gate is \(8A^2DU\equiv V\bmod p\). It excludes divisibility even to depth one when either \(|A|\) or \(|B|\le p^{1/4-\epsilon}\) for fixed \(\epsilon>0\). On \(X\le p\le2X\), the total tame contacts in \(|D|\le X^\delta\), \(0\le\delta<1/2\), are \(O_\epsilon(X^{2\delta+\epsilon})\). The sectors \(|A|\le X^\beta\) or \(|B|\le X^\beta\), \(1/4\le\beta<1/2\), each have \(O_\epsilon(X^{3\beta-1/2+\epsilon})\) contacts.

For an actual square hit, let \(w\) denote the centered representative of \(W_p-H_n\bmod p\). The wild gate is
\[
 8A^2DU\equiv V\left(1+p\left[-\frac w2+\frac1{2A^2}+\frac1{4D^2}\right]\right)\pmod{p^2}.
\]
Consequently the contacts with \(|w|\le X^\theta\) number at most
\[
 O_\epsilon\bigl(X^{1/2+\theta+\max(0,\theta+4\alpha-1/2)+\epsilon}\bigr),
\]
and the stationary contacts \(w=0\) number \(O_\epsilon(X^{1/2+\epsilon})\) throughout the stated offset range. In particular one obtains a power saving for every \(\theta<1/2-2\alpha\). This does not give an estimate for a general centered phase.

## Jacobi formula and the lift

Use the order-eight character \(\chi\) reducing to \(x^{-m}\) at the chosen \(p\)-adic embedding. The sums \(J(\chi,\chi^3)=A+B\sqrt{-2}\) and \(J(\chi^2,\chi^2)=C+Di\) have norm \(p\) (see [Berndt–Evans, octic Gauss and Jacobi sums](https://mathweb.ucsd.edu/~revans/GaussJacobi1979.pdf)). The second sum is 1 modulo 2 in \(\mathbb Z[i]\): pair \(x\) with \(1-x\), using the sole fixed term \(\chi^2(1/4)=1\) since \((2/p)=1\). Its imaginary coordinate \(D\) is therefore even. Put \(F_j=(jm)!\) and \(H_j=H_{jm}\) for this calculation only.

For \(a+b<8\), [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06), Morita reflection and a single \(p\)-adic gamma block give
\[
 J(\chi^a,\chi^b)\equiv -\frac{F_{a+b}}{F_aF_b}
 \left(1+\frac p8[aH_a+bH_b-(a+b)H_{a+b}]\right)\pmod{p^2}.
\]
For the block computation, at \(1\le z\le p\) the quotient \(\Gamma_p(z+p)/\Gamma_p(z)\) is \(1+p(H_{z-1}-W_p)\bmod p^2\), by multiplying the complete Wilson block and the factors \(1+p/j\) for \(j<z\). At \(z+\ell p\) the quotient is the same modulo \(p^2\) since \(H_{p-1}=0\bmod p\). Iterate and extend to \(p\)-adic shifts by continuity. Apply at \(z=1+am\) with shift \(-ap/8\), then use reflection; the \(W_p\) terms cancel in the Jacobi quotient. The sign of its leading factorial quotient also follows directly by expanding the defining character sum modulo \(p\): the sole nonzero power sum selects binomial index \(am\), and Wilson reflection gives the displayed minus sign.

The exact doubling of the factorial \(F_2\) gives
\[
 \frac{F_2F_3}{F_4 F_1}
 \equiv (-1)^m2^{2m}\left(1-\frac p2(H_4-H_3)\right)\pmod{p^2},
\]
since \(2j-1=p-2(4m+1-j)\) for \(1\le j\le m\). Therefore the product \(J(\chi,\chi^3)^2J(\chi^2,\chi^2)\) is
\[
 -\frac{F_4}{2^{4m} F_1^4}
 \left(1+\frac p4(H_1+2H_2-H_3-2H_4)\right)\pmod{p^2}.
\]
Now \(F_4/i\equiv\pm(1+p(H_4-W_p)/2)\), by reflecting the half factorial in Wilson's product. Also \(2^{4m}\equiv1+p q_p(2)/2\bmod p^2\). The harmonic identities \(H_1+H_3=2H_2+H_4\) and \(H_4=-2q_p(2)\bmod p\) follow, respectively, by the same doubling of the odd reciprocals and by the binomial expansion of \(2^p\). Thus, after division by \(i\), the product is \(\pm F_1^{-4}(1+p(H_1-W_p)/2)\).

The conjugates of the chosen Jacobi sums vanish modulo \(p\), by the defining sums (all terms have degree below \(p-1\) after conjugation). Using their norm \(p\) and their traces, the units \(J(\chi,\chi^3)\) and \(J(\chi^2,\chi^2)/i\) are respectively \(2A-p/(2A)\) and \(2D-p/(2D)\bmod p^2\). This gives the two inverse-coordinate terms in the wild gate. Finally at an actual square hit
\[
 F_1\equiv (u/v)\left(1-p\sum_{j=1}^s\frac1{8j-1}\right)\pmod{p^2},\qquad
 H_n=H_1+8\sum_{j=1}^s\frac1{8j-1}\pmod p.
\]
Substitution gives the stated \(W_p-H_n\) correction. Without inserting the actual hit, the underlying \(F_1^4\) identity was also checked independently at all 117 primes \(p\equiv1\bmod8\) below 3500.

## Counting consequences

For the tame gate, write \(T=8U\) and \(TA^2D-\ell_0p=V\). Replacing \(A^2\) by \(-2B^2\bmod p\) gives the same form with \(B\) and \(T'=-2T\). If the squared coordinate is at most \(p^{1/2-2\epsilon}\), both sides of the congruence have difference \(o(p)\); exact equality is impossible by parity. For the small-\(D\) sector, \(D,\ell_0\) each have size \(X^{\delta+o(1)}\); for fixed \(D,\ell_0,s\) the equation is
\[
 (TD-\ell_0)A^2-2\ell_0 B^2=V .
\]
Both coefficients are nonzero by parity. The standard quadratic norm equation argument gives \(X^{o(1)}\) solutions at polynomial height: in the split case factor a difference of squares, and otherwise count ideals of fixed nonzero norm and their generators. The ordinary divisor bound is uniform, and real quadratic unit logs have an absolute positive lower bound. For the small-\(A\) sector, \(\ell_0=O(X^{2\beta-1/2+o(1)})\); fix \(A,\ell_0,s\) and use
\[
 (2\ell_0D-TA^2)^2+(2\ell_0 C)^2=T^2A^4-4\ell_0V .
\]
The Gaussian norm count is again \(X^{o(1)}\) (a zero right side cannot give a prime \(p\) with nonzero \(C\)). Summing gives the stated exponents; the \(B\)-sector is identical with \(T'\).

For the wild gate, clear reciprocals with \(2D\) and use the tame congruence in the \(p\)-multiples. For an integer \(\mu\), this gives the exact identity
\[
 4A^2(4D^2-p)U=8pD^2U+2VD-pwVD+\mu p^2.
\]
Modulo \(L=4D^2-p=3D^2-C^2\) substitute \(p=4D^2\), and divide by \(D\), which is a unit modulo \(L\). Thus
\[
 L\mid 16(2U+\mu)D^3-4wVD^2+2V.
\]
The right side is nonzero because \(D\) is even and \(V\) odd. Also \(L\ne0\) for prime \(p\). The exact equation gives \(|\mu|\ll X^{\max(0,\theta+4\alpha-1/2)+o(1)}\). Each choice of \(D,w,\mu,s\) and sign gives \(X^{o(1)}\) possible divisors \(L\), each determining \(p\). This proves the wild count; when \(w=0\) we have \(\mu=X^{o(1)}\) regardless of \(\alpha\). As a pointwise variant, if \(|D|\le X^\delta\) with \(\delta<1/3\) and \(\theta+4\alpha+2\delta<1\), then \(\mu=X^{o(1)}\), the nonzero dividend is \(o(X)\), and \(|L|\asymp X\), impossible.

## Small neighborhoods of rational phases

The wild count also works near any rational target for \(w/p\), without summing the target numerators. Let \(d\) be any integer with \(1\le d\le X^\rho\), and assume there is some integer \(a\) such that \(t=dw-ap\) satisfies \(|t|\le X^\theta\). Multiplying the exact identity by \(d\) and absorbing the \(a\)-term into \(\mu'=d\mu-aVD\) gives
\[
 4A^2 L dU=8pD^2dU+2dVD-ptVD+\mu'p^2 .
\]
Thus \(|\mu'|\ll X^{\max(\rho,\theta+4\alpha-1/2)+o(1)}\), and
\[
 L\mid 16(2dU+\mu')D^3-4tVD^2+2dV.
\]
For nonzero dividends, the number of contacts is
\[
 O_\epsilon\bigl(X^{1/2+\rho+\theta+\max(\rho,\theta+4\alpha-1/2)+\epsilon}\bigr),
\]
by counting \((D,d,t,\mu',s,\mathrm{sign})\) and divisors. There is no count over \(a\). A zero dividend would force \(D^2\mid 2dV\), placing it in the tame sector with at most \(O_\epsilon(X^{\rho+4\alpha+\epsilon})\) contacts when \(\rho+4\alpha<1\). If \(v_2(d)\le2\), there is no zero dividend at all, since \(p\equiv1\bmod8\) gives \(4\mid D\) and \(V\) is odd. In particular, at each fixed rational target the count has a power saving for \(\theta<1/2-2\alpha\).
