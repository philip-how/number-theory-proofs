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

## An unconditional count for each fixed offset

Fix **any integer** \(s\) and \(c\ne0\). The number of primes \(X\le p\le 2X\), \(p\equiv1\bmod8\), for which \(p\mid((p-1)/8+s)!+c\) is
\[
 O_{c,s,\epsilon}(X^{7/8+\epsilon}).
\]
In particular this bounds every square-contact subfamily at that fixed offset, without a small-phase or near-axis hypothesis.

The tame gate still holds for negative fixed \(s\): express \(F_1\) as the factorial at \(m+s\) times the fixed number of missing factors, whose reductions are rational constants. Thus \(F_1\equiv u/v\bmod p\) for fixed nonzero integers \(u,v\), and the gate is \(T A^2D-\lambda p=V\), where \(T=8u^4>0\) and \(V=\pm v^4\ne0\) are fixed. Orient \(D>0\) by changing the sign of \(V\) if needed. Set \(K=TD-\lambda\); then
\[
 K A^2-2\lambda B^2=V .
\]
For negative offsets the parity shortcut for \(\lambda\) or \(K\) being nonzero need not apply. When \(\lambda=0\), the equality fixes finitely many pairs \(A,D\), and \(C^2-2B^2=A^2-D^2\) is a fixed nonzero norm equation with \(O_{c,s}(\log X)\) solutions. When \(K=0\), it fixes \(B,D\), and \(C^2-A^2=2B^2-D^2\ne0\) gives finitely many divisor pairs. The same elementary exception handling applies to the version interchanging the roles of \(A,B\).

The preceding small-sector counts with exponent \(7/16\) for each coordinate cost \(O(X^{7/8+\epsilon})\) in total; their norm-equation proofs apply with either parity of \(V\) after setting aside these degeneracies. For the complement,
\[
 \lambda\asymp D A^2/X>0,\qquad K\asymp D B^2/X>0,
 \qquad X^{5/16}\ll \lambda,K\ll X^{1/2}.
\]
Cover the four-variable ranges by dyadic boxes, refined by bounded factors if necessary, with base sizes \(D_0,E_0\) for \(|A|,|B|\), coefficient sizes \(U_0,V_0\), and \(x\asymp KA^2\asymp2\lambda B^2\le O(X^{3/2})\). The boxes can satisfy \(U_0=x/D_0^2,\ V_0=x/E_0^2\) in [Reuss, Theorem 1](https://arxiv.org/pdf/1212.3150), with \(k=2,l=1,h=\pm V\): take the centres proportional to a representative solution in each sufficiently fine box, since the two products differ by the fixed \(V\). Both log products are comparable to \(\log x\), and \(D_0E_0\gg X^{7/8}\gg x^{1/2}\). The theorem's bound has the form
\[
 x^\epsilon\min\{(D_0E_0 M)^{1/2}+D_0+E_0,\ (U_0V_0 M)^{1/2}+U_0+V_0\},
 \qquad
 \log M=\tfrac98(1+o_\epsilon(1))\frac{\log(D_0E_0)\log(U_0V_0)}{\log x},
\]
where the arbitrarily small relative loss can be absorbed in \(\epsilon\). Write \(D_0E_0=x^\psi\), so \(U_0V_0=x^{2-2\psi}\). On \(0\le\psi\le1\),
\[
 \min(\psi,2-2\psi)+\tfrac98\psi(2-2\psi)\le 7/6
\]
by maximizing each quadratic on the two sides of \(2/3\). Thus each box contributes \(O(x^{7/12+\epsilon}+X^{1/2+\epsilon})=O(X^{7/8+\epsilon})\), and the logarithmically many boxes cost only another arbitrarily small exponent. Every tuple determines \(p=A^2+2B^2\). The use of fixed \(s\) here keeps \(V\) fixed in Reuss's theorem.

## Finite verification

The [exact verifier](../computations/eighth-anchor-census.js) exhausts \(317{,}477\) primes \(p\equiv1\bmod8\) up to \(20{,}000{,}000\), the four offsets \(0\le s\le3\), and the six shifts \(c=\pm1,\pm2,\pm3\). It uses the necessary tame gate to select 45 sign-blind candidates and checks each factorial directly modulo \(p^2\). There are 12 nonzero prime contacts and only one nonzero square contact: \(p=41,n=7,c=3\), since \(7!+3=3\cdot41^2\). The zero value \(2!-2\) at \(p=17\) is excluded. This is a finite check, not the argument for the asymptotic bounds.


## A uniform power saving for a growing offset range

For fixed nonzero integer \(c\), across all integers \(|s|\le(1/20)\log X/\log\log X\) the number of **actual first-power** contacts at \(n=(p-1)/8+s\) is \(O_{c,\epsilon}(X^{.995+\epsilon})\). This assertion uses a uniform version of the *proof* of the determinant estimate, not the fixed-shift constants in Reuss's theorem.

Keep \(U_0=8u^4\), \(V_0=\pm v^4\), \(\lambda=(U_0A^2D-V_0)/p\), \(K=U_0D-\lambda\), and orient \(D>0\). For \(s\ge0\), \(U_0=X^{o(1)}\), \(|V_0|\le X^{.2+o(1)}\); for \(s<0\) these two growth bounds are reversed. All the norm and divisor counts in the small sectors are uniform at polynomial height. The exceptions \(\lambda=0\) or \(K=0\) are handled by the same divisor parametrization and nonzero quadratic norms as at fixed offsets; there are \(X^{o(1)}\) such points. When \(s\ge0\), split each of \(D,|A|,|B|\) at \(X^{.47}\). For the small \(D\) sector, sum over \(D,\lambda\) with \(|\lambda|\ll U_0D+|V_0|/X\); the cost is \(X^{.94+\epsilon}\). For small \(|A|\) or \(|B|\), the completed-square count costs \(X^{.91+\epsilon}\), since the relevant parameter is \(O(1+U_0A^2/\sqrt X+|V_0|/X)\) or its \(B\) counterpart. For \(s<0\) split \(D\) at \(X^{.395}\) and \(A,B\) at \(X^{.43}\); the same small-sector bounds cost at most \(X^{.99+\epsilon}\).

In the remaining sector \(K,\lambda>0\) and \(x=KA^2\asymp2\lambda B^2\). Divide the two cofactors \(K,2\lambda\) by their gcd \(g\mid V_0\), sum over these \(X^{o(1)}\) choices, and write \(x'=x/g\), \(h'=V_0/g\), and \(z=x'/|h'|=x/|V_0|\). The square bases are primitive since \(p=A^2+2B^2\) is prime; after this division the cofactor pair is primitive too. Here \(D_0,E_0\) denote the dyadic base sizes and \(U',V'\) the divided cofactor sizes, so \(U'V'\asymp (x')^2/(D_0E_0)^2\).

Here is the needed uniformity in [Reuss, Sections 2.1–2.3](https://arxiv.org/pdf/1212.3150). In the approximate-determinant step, the Taylor error for the close rational parameters is \(O(1/z)\), not \(O(1/x')\). In the determinant threshold one can therefore use
\[
 \log M\ge\tfrac98(1+\eta)\frac{\log(D_0E_0)\log(U'V')}{\log z},
 \qquad M\le z ,
\]
with any fixed small margin \(\eta>0\). All coefficient and coordinate heights in the projective equations remain polynomial in \(X\). The latter inequality keeps the cofactor lattice centred within the same \(1/M\) interval. The lattice count within an interval and its summation use the primitivity of the two separate pairs, not extra cross-coprimality. In its auxiliary equation, fixing the cofactor pair reduces the square-base count to a quadratic norm of polynomial size, with the uniform divisor/unit bound; fixing the base pair instead costs \(O(1+x'/(D_0E_0)^2)=O(1)\). For a bidegree with one degree equal to one, elimination bounds the auxiliary denominator by divisors of a nonzero polynomial-height resultant; after fixing that denominator the substituted nonzero binary form equals a nonzero fixed right side, so fixing one variable leaves boundedly many roots in the other. This step does not need a shift-uniform Thue bound. The higher-bidegree primitive curve estimate uses only polynomial coefficient heights and bounded degrees; factors not defined over the rationals have their rational points at finitely many conjugate-component intersections. The lattice summation is unchanged. These checks give the first bound \(X^\epsilon((D_0E_0M)^{1/2}+D_0+E_0)\) uniformly here.

For \(s\ge0\) take \(M=X^{.99}\). We have \(x'\le X^{1.5+o(1)},\ z\ge X^{1.15-o(1)}\), and \(\log(D_0E_0)\log(U'V')\le(\log x')^2/2+O(\log X)\). The threshold exponent is at most \((9/16)\cdot1.5^2/(1.5-.2)+o(1)<.974\), leaving the required fixed margin. For \(s<0\) take \(M=X^{.97}\). Now \(x'\le X^{1.7+o(1)}\), \(z\ge X^{1.115-o(1)}\), \(\log z=\log x'+o(\log X)\), and the threshold is at most \((9/16)\cdot1.7+o(1)<.957\). Also \(D_0E_0\gg X^{.86}\gg(x')^{1/2}\); the corresponding positive-offset requirement is stronger still. As \(D_0E_0=O(X)\), the two determinant costs are \(X^{.995+\epsilon}\) and \(X^{.985+\epsilon}\). The offset and box counts are logarithmic. This proves the uniform claim without assuming that the published fixed-\(h\) theorem has an unrestricted uniform constant.
