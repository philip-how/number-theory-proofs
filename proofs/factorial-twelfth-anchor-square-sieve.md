# Actual factorial contacts at twelfth anchors

*AI-assisted proof note.* Let \(p=12m+1\) be prime. For every fixed signed offset \(s\) and nonzero integer shift \(c\), the number of actual contacts \(p\mid n!+c\), \(X\le p\le2X\), \(n=5m+s\) or \(7m+s\), is \(O_{c,s,\epsilon}(X^{0.995+\epsilon})\). This also holds after summing over \(|s|\le(1/500)\log X/\log\log X\). The count ignores the Wilson phase and in particular covers all square contacts in those windows. The exact lift formulas also apply at \(1/12\) and \(11/12\); the generic first-power count there is not asserted.

## The exact lift

Write \(F_j=(jm)!\), \(h_j=H_{jm}-W_p\bmod p\). Let \(p=a^2+b^2\) with \(b\) the even Gaussian coordinate and \(4p=T^2+3B^2\) with \(T\) the cubic Jacobi trace, as in the [third and quarter formulas](factorial-jacobi-anchor-square-gates.md). Use the same Teichmüller embedding for all Jacobi sums.

For the order-12 character \(\chi=\omega^{-m}\), write \(g_j=g(\chi^j)\), and \(\Gamma_j=\Gamma_p(j/12)\). [Hasse–Davenport multiplication](https://mathweb.ucsd.edu/~revans/EG_Hiroshima.pdf) with orders two and three gives
\[
 g_1g_7=\bar\chi(4)g_2g_6,\qquad
 g_1g_5g_9=\bar\chi(27)g_3g_4g_8.
\]
Use the conjugate products \(g_7g_5=\chi^7(-1)p,\ g_3g_9=\chi^3(-1)p,\ g_4g_8=p\). Combining with [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06) and \(\pi^{p-1}=-p\) gives
\[
 \Gamma_1^2=-\bar\chi(108)\Gamma_3^2\Gamma_2\Gamma_6,\qquad
 \Gamma_1\Gamma_5=\bar\chi(27)\chi^3(-1)\Gamma_3^2.
\]
Since \(\chi(108)^6=(3/p)=1\), it follows that
\(\Gamma_1^{12}=\Gamma_3^{12}\Gamma_2^6\Gamma_6^6\) and \(\Gamma_1^{12}\Gamma_5^{12}=\Gamma_3^{24}\).

The Morita block ratio gives \(\Gamma_j=F_j^{-1}(1+pj h_j/12)\bmod p^2\): reflect at \(p-jm\), where the gamma sign cancels against factorial reflection, and use the logarithmic factor \(H_{jm}-W_p\). The earlier quarter and sixth formulas give
\[
 4b^2 F_3^4=1+p(h_3+1/(2b^2)),\qquad T^4F_2^6=-[1+p(h_2+4/T^2)]
\]
modulo \(p^2\); the midpoint gives \(F_6^2=-(1+ph_6)\). Substitution in the two gamma products now yields
\[
 64b^6T^4F_1^{12}=1+p(h_1+3/(2b^2)+4/T^2),\quad
 64b^6F_5^{12}=T^4[1+p(5h_5+3/(2b^2)-4/T^2)] .
\]

For \(n=jm+s\), take \(u/v\) to be the reduced rational target for \(F_j\bmod p\), using the factorial transfer factors at \(p=0\), and put \(w=W_p-H_n\). At an actual square contact, each signed offset contributes its first-order reciprocal sum to the factorial lift and precisely replaces \(h_j\) by \(-w\) in the brackets. Thus the two necessary congruences modulo \(p^2\) are
\[
 64b^6T^4u^{12}\equiv v^{12}[1+p(-w+3/(2b^2)+4/T^2)],\qquad
 64b^6u^{12}\equiv T^4v^{12}[1+p(-5w+3/(2b^2)-4/T^2)] .
\]
At an actual tame contact these are also sufficient, by injectivity of the twelfth-power map in a fixed nonzero residue class. Reflection to \(11/12\) and \(7/12\) uses the signed reciprocal target at the lower anchor, and changes \(-w\) to \(11w\) and \(-5w\) to \(7w\), respectively, by Wilson reflection. The identities and reflections were checked in exact integer arithmetic at all eligible primes below 3500, including offsets from \(-2\) through \(2\).

## Power-saving count at \(5/12\)

Set \(H=\sqrt X\), \(U=8u^6>0\), \(V=\pm v^6\), orient \(a,b>0\), and use both signs when needed. Taking the square root of the tame gate gives the exact integer equation
\[
 Ub^3-VT^2=\lambda p,\qquad p=a^2+b^2,\qquad 4p=T^2+3B^2.
\]
All four coordinates and \(\lambda\) are \(O(H)\) for fixed \(s\).

For \(b\le H^{.99}\) group by \(b,\lambda\), with \(|\lambda|\ll1+b^3/H^2\). Each pair costs \(O_\epsilon(H^\epsilon)\) by the quadratic norm equation \(VT^2+\lambda a^2=b^2(Ub-\lambda)\). For \(\lambda=0\), \(T\) is fixed and \(4a^2-3B^2=T^2-4b^2\) has nonzero right side. If the original right side is zero and \(\lambda\ne0\), either no rational ratio \(T/a\) exists or \(T=ra\) for a fixed rational \(r\) and \((4-r^2)a^2-3B^2=-4b^2\); \(r^2=4\) is impossible. In nondegenerate cases, count principal ideals of polynomially bounded nonzero norm by the divisor bound and generators by the quadratic unit bound (or factor a difference of squares). These arguments are uniform at polynomial heights. The small-\(b\) total is \(O(H^{1.96+\epsilon})\). The sector \(a\le H^{.99}\) costs \(O(H^{1.99})\) directly.

In the remaining sector \(\lambda\asymp Ub^3/p\) is positive and between constants times \(H^{.97}\) and \(H\). Put \(z=Ub/\lambda\) and
\[
 f(b)=b\sqrt{z-1}.
\]
One has \(z-1\gg H^{-.02},\ z\ll H^{.02}\), and \(|a-f(b)|\ll H^{.04}\), by the tame equation. Thus \(a=\lfloor f(b)\rfloor+j\) with \(O(H^{.04})\) possible indices \(j\). For fixed \(\lambda\), work on the enlarged interval where these bounds and \(f(b)\asymp_H [H^{.99},H]\) hold (here this means \(H^{.99}/2\le f(b)\le C H\)); monotonicity permits taking an interval. Discard \(|3z-4|\le H^{-.06}\). Its length is \(O(H^{.94})\), so its total contribution is \(O(H^{1.98})\). On the remainder,
\[
 f''(b)=(U/\lambda)(3z-4)/(4(z-1)^{3/2})
\]
has magnitude between constants times \(H^{-1-.09}\) and \(H^{-1+.09}\). Its derivative changes sign only at \(z=2\), and the second derivative vanishes only at \(z=4/3\); split into logarithmically many intervals with comparable curvature.

For fixed \(\lambda,j\), the integer
\[
 G(b)=V[Ub^3-\lambda b^2-\lambda(\lfloor f(b)\rfloor+j)^2]
\]
is a nonzero square at a contact. Use the [square sieve](https://ora.ox.ac.uk/objects/uuid%3A4d2b6b75-64f4-4c6a-ad4d-b931628aa2d7) with primes \(\ell\asymp Q_0=H^{.08}\) avoiding \(2UV\). For a product \(q_0=\ell_1\ell_2\) of two different sieve primes, restrict \(b=r+q_0 x\). For each desired residue of \(\lfloor f(b)\rfloor+j\), the corresponding fractional-part condition on \(f(b)/q_0\) is an interval of length \(1/q_0\). Use Erdős–Turán with cutoff \(K=H^{.27}\), and the van der Corput second derivative bound on the phase \(h f(r+q_0x)/q_0\) whose curvature is comparable to \(h q_0|f''|\). Summing discrepancies over the \(q_0^2\) residue pairs costs, up to powers of logarithms,
\[
 O(Hq_0/K+H^{.545}q_0^{3/2}\sqrt K+H^{.545}q_0^{3/2}+q_0)
 = O_\epsilon(H^{.92+\epsilon}).
\]
Indeed, the phase-sum bound on a curvature scale \(\Lambda\) is \(O((H/q_0)\sqrt{h q_0\Lambda}+(h q_0\Lambda)^{-1/2})\); insert into the \(h^{-1}\)-weighted discrepancy and sum. The \(q_0\) term is the class-length rounding.

For a prime not dividing \(\lambda\), the complete character sum over the two residue coordinates is \(O(\ell)\): the quadratic sum in the second variable is bounded by one except at the at most two roots of \(b^2(Ub-\lambda)\). If \(\ell\mid\lambda\), the complete sum vanishes since \(\chi_\ell(b^3)=\chi_\ell(b)\). CRT therefore bounds the main term of the two-prime character sum by \(O(H/q_0)\). The square sieve now gives \(O(H^{.92+\epsilon})\) candidates per \(\lambda,j\), including the diagonal \(O(H\log H/Q_0)\). A nonzero square of polynomial height is divisible by only boundedly many sieve primes, so its character sum over the sieve primes is at least half the number of primes; expanding the square of that sum gives the stated diagonal and off-diagonal bounds. Multiply by the \(O(H^{1.04})\) pairs \(\lambda,j\); the earlier small-\(a\) sector gives the final \(O(X^{.995+\epsilon})\).

For the small moving tube specified at the start, \(U,|V|\le H^{.024+o(1)}\). On the positive side \(U=H^{o(1)}\), and on the negative side \(|V|=H^{o(1)}\). Small \(b\) now costs \(O(H^{1.984+\epsilon})\), using \(|\lambda|\ll |V|+Ub^3/H^2\). On the large sector \(\lambda/U\asymp b^3/p\), so \(z\) and the upper curvature have the same bounds, and there are at most \(H^{1.064+o(1)}\) pairs \(\lambda,j\), using \(|j|\ll1+(|V|/U)H^{.04}\) and the one-sided bounds on \(U,V\). Remove \(|3z-4|\le H^{-.08}\); its cost is then \(H^{1.984+o(1)}\), and the lower curvature exponent changes only to \(-1-.11\), leaving the discrepancy exponent .92 unchanged. Only boundedly many sieve-range primes divide the moving \(2UV\). Summing over the logarithmically many offsets preserves the claimed estimate; reflection replaces the shift by one of two fixed reciprocals and reverses the offset.
