# Quadratic-field angle restrictions for fixed dyadic shifts

*AI-assisted proof note. These are actual single-prime, prime-power exclusions in coefficient cones. They leave the unrestricted rank and angle obstruction open.*

Fix a nonzero integer \(c\), an exponent parity, and a depth \(e\ge2\). Write \(n=2h+j\), \(j\in\{0,1\}\), \(z=2^h\) and \(a=2^j\). Write \(a|c|=d t^2\) with \(d>0\) squarefree, and assume \(d>1\) if \(c<0\). Put \(D=\operatorname{sgn}(c)d\) and \(K=\mathbb Q(\omega)\) with \(\omega^2=-D\). For an actual witness \(p^e\mid 2^n+c\), outside the finitely many primes dividing \(2c\), choose a prime ideal \(\mathfrak p\) above \(p\) dividing \(az+t\omega\), then principalize it by a fixed ideal of the inverse class. Denote by \(\pi\in\mathbb Z[\omega]\) the corresponding generator scaled by 2; in a real field choose a balanced representative as below. For any nonzero \(\lambda\in\mathbb Z[\omega]\), write \(A+E\omega=\pi\bar\lambda\), and put \(|\lambda|\) for the Euclidean coefficient norm (or any equivalent fixed norm). When \(0<|E|\le|A|\), effectively for large \(h\),
\[
 \begin{array}{ll}
 p\ll_{c,e}\max\{|\lambda|^{4e-2},
             (|E|^{e+1}|\lambda|^{e-2}z)^{2/(e+2)}\},
                              & e\ {\rm even},\\[3pt]
 p\ll_{c,e}\max\{|\lambda|^{4e-2},
             (|E|^e|\lambda|^{e-1}z)^{2/(e+1)}\},
                              & e\ {\rm odd}.
 \end{array}
\]
For \(e=2\) this simplifies to \(p\ll_c\max\{|\lambda|^6,(|E|^3z)^{1/2}\}\). The proof for this depth is elementary after principalization, unlike the hyperelliptic step for the [Aurifeuilian variant](aurifeuilian-primitive-square-gaussian-angles.md).

## Principalization and the congruence

The norm of \(\gamma=az+t\omega\) is \(a(2^n+c)\). A prime under consideration splits and only one of its prime ideals can divide \(\gamma\), since \(p\nmid 2atD\). Thus \(\mathfrak p^e\mid(\gamma)\). For each inverse ideal class fix an integral representative \(\mathfrak E\). Write \(\mathfrak p\mathfrak E=(\pi_0)\), take a fixed nonzero integer \(B_0\in\mathfrak E^e\), and set \(\pi=2\pi_0\). Then for \(B=2^{e+1}B_0\),
\[
                  B\gamma=\pi^e\delta,\qquad
              \delta=2 B_0\gamma/\pi_0^e\in2\mathcal O_K\subset\mathbb Z[\omega].
\]
In the real case multiply \(\pi_0\) by an appropriate unit power. The two absolute embeddings are then both comparable to \(\sqrt p\), with constants depending only on \(K\) and the fixed ideals. In the imaginary case this is automatic. In either case multiplication by \(\pi\) scales the coefficient norm by a factor comparable to \(\sqrt p\); consequently under \(|E|\le|A|\) we have \(|A|\asymp_c\sqrt p|\lambda|\).

Put \(q=N(\lambda)\), \(U+V\omega=(A+E\omega)^e\), and \(J+I\omega=\lambda^e\delta\). Then
\[
 C=UI+VJ,\qquad D_0=UJ-DVI,\qquad
                  C=Btq^e,\quad D_0=Bazq^e .
\]
For even \(e\), reducing modulo \(A\) gives \(C\equiv k E^e I\bmod A\) with \(k=(-D)^{e/2}\). The formula
\[
 J+I\omega=\frac{B(az+t\omega)(A-E\omega)^e}{N(\pi)^e}
\]
shows \(|I|\ll_{c,e}|\lambda|^e p^{-e/2}
             +|E||\lambda|^{e-1}z p^{-(e+1)/2}\), because the \(\omega\)-coefficient of the power contains \(E\). For odd \(e\), reduction gives \(C\equiv kE^eJ\bmod A\) with \(k=(-D)^{(e-1)/2}\), and use \(|J|\ll_{c,e}z|\lambda|^e p^{-e/2}\). Dividing the bounds for the difference in each congruence by \(|A|\) shows that if the claimed upper bound on \(p\) fails with a sufficiently large implied constant, the congruence is an exact equality.

## Exactness forces bounded exponents

Let \(T=A/E\) and \(U_e(T)+V_e(T)\omega=(T+\omega)^e\). The two identities and the exact equality imply
\[
 \frac{az}{t}=
 \begin{cases}
   \displaystyle
      \frac{U_e(T)-(T^2+D)^e/k}{V_e(T)},& e\ {\rm even},\\[6pt]
   \displaystyle
      \frac{(T^2+D)^e/k-DV_e(T)}{U_e(T)},& e\ {\rm odd}.
 \end{cases}
\]
The denominator cannot be zero. For instance for even \(e\), \(V_e(T)=0\) would force \(U_e(T)=k\). Writing \(\xi=(T+\omega)/(T-\omega)\), this would give \(\xi^e=1\) and \((2/(\xi-1))^e=1\). These imply \(\xi=-1\) and \(T=0\), excluded by \(A\ne0\). The odd case similarly uses \(\xi^e=-1\) and \(V_e(T)=k\). If \(T^2+D=0\) in the real case then \(T\notin\mathbb Q\) by the nonsquare assumption, so this exception cannot occur.

Clearing the denominators gives an integer equation in \(T\) with leading coefficient \(\pm t\), after multiplication by \(tk\); hence \(tT\) is integral. At \(e=2\) put \(X=tT\) to get the exact equation
\[
                        X(X^2+3D t^2)=2Da t^2 z.
\]
The absolute odd part of \(X\) and of its nonzero complementary factor are both bounded by the fixed odd part of \(2Da t^2\). If \(|X|\) were unbounded then \(v_2(X)\) would tend to infinity. But then \(v_2(X^2+3D t^2)=v_2(3D t^2)\), forcing that complementary factor to be bounded too. Thus \(X\) and \(z\) are effectively bounded.

For \(e\ge3\) the rational function is not a polynomial. Choose a root \(\xi\ne1,-1\) of \(\xi^e=1\) in the even case or of \(\xi^e=-1\) in the odd case, and take \(T=\omega(\xi+1)/(\xi-1)\) in \(\mathbb C\). This is a root of the denominator; the numerator is nonzero because \(|2/(\xi-1)|>1\), so the nonzero polynomial \(U_e\) or \(V_e\) at this root cannot equal \(k\). Divide the numerator by the denominator over \(\mathbb Q\). At \(T\in(1/t)\mathbb Z\) the quotient has uniformly bounded denominator, and the nonzero remainder ratio tends to zero for \(|T|\to\infty\). Hence the value cannot lie in \((1/t)\mathbb Z\) for large \(|T|\); but \(az/t\) does. Again \(T\) and then \(z\) are effectively bounded. This proves the angle estimates.

## Proven prime families

For \(c>0\), the [Harman–Kumchev–Lewis prime-ideal theorem](https://tigerweb.towson.edu/akumchev/a13.pdf), Theorem 2, supplies unbounded split prime ideals in the principal class with angular deviation \(O(p^{-0.235})\) from the positive real axis. Choose their principal generators so that \(|E|\ll_c p^{0.265}\) for \(\lambda=1\), and use the conjugate generator if the other prime divides \(\gamma\). Thus every positive fixed shift and either parity has an infinite prime family where actual square ownership implies
\[
                       p\ll_c 2^{(100/241)n}.
\]
For the Gaussian case (in particular the even parity of \(2^n+1\)), [Harman–Lewis](https://doi.org/10.1112/S0025579300014388) gives the narrower \(p^{-0.381}\) sectors and improves this to \(2^{(500/1643)n}\). These estimates do not assume that the candidates have a primitive rank or are Wieferich. They are independent of effective abc, whose eventual all-angle height bound is stronger. No angular GRH assumption is used: the checked theorem for finite-order Hecke characters alone does not imply the analogous shrinking-sector results for infinite-order angular characters.
