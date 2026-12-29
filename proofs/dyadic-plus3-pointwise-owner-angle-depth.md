# Pointwise angular height restrictions for actual fixed odd dyadic shifts

AI-assisted partial theorem, 29 December 2026. The prime-power divisors below genuinely divide the fixed sequence \(2^n+3\); no generic squarefree infinitude follows. This is a plus-three, both-parity counterpart to the [Gaussian Aurifeuilian angular estimate](aurifeuilian-primitive-square-gaussian-angles.md), with an elementary mod-3 exactness obstruction at depth two and treatment of the nonprincipal odd-row ideal. It differs from the [cofactor near-ray norm screen](dyadic-plus3-actual-cofactor-angular-norm-screen.md), which counts owners through small neighboring Pell norms; here the conclusion is a pointwise height restriction at a small angle of the **owner prime generator**, without any prime-index or ordinary assumption. Sections 1–4 establish the plus-three result; §§5–6 extend it to every fixed positive odd shift and to the real-quadratic near-axis sectors of every fixed negative odd shift.

## 1. Exact prime ideal setup

Fix integer depth \(e\ge2\). For \(n=2m\) put \(d=3,X=2^m\); for \(n=2m+1\) put \(d=6,X=2^{m+1}\). Write \(s=\sqrt{-d}\), \(\eta=X+s\). In the even case \(N\eta=2^n+3\); in the odd case \(N\eta=2(2^n+3)\). Suppose \(p^e\mid2^n+3\) for a rational prime \(p>3\). The prime \(p\) is unramified and split in \(K=\mathbb Q(s)\), since an inert prime dividing the norm would divide both \(\eta\) and its conjugate, whereas their difference is \(2s\), a unit at \(p\). Thus precisely one ideal \(\mathfrak p\) above \(p\) divides \(\eta\) and \(v_{\mathfrak p}(\eta)\ge e\).

For \(d=3\), the Eisenstein field has class number one. Choose \(\rho\) generating \(\mathfrak p\) with \(N\rho=p\) and \(\rho\in\mathbb Z[s]\). The latter is achieved by multiplication by a unit: modulo 2 the Eisenstein ring is \(\mathbb F_4\), and its 3rd roots of unity act transitively on nonzero residues, so choose \(\rho\equiv1\pmod2\), which implies integer coordinates in the basis \(1,s\). Then \(\Gamma_0=\eta/\rho^e\in\mathcal O_K\), and its rational coordinates have odd denominators dividing \(p^e\), hence are integers (the only potentially nonintegral coordinate denominator in \(\mathcal O_K\) is 2).

For \(d=6\), \(\mathcal O_K=\mathbb Z[s]\), of class number two. Indeed the Minkowski bound \(2\sqrt{24}/\pi<3.2\) represents every class by an ideal of norm at most 3. The ramified ideal \(\mathfrak p_2=(2,s)\) over 2 is nonprincipal by the norm form \(a^2+6b^2\ne2\); both ramified ideals above 2 and 3 square to principal rational ideals, and their product is \((s)\). If \(\mathfrak p\) is principal choose \(\rho\) generating it with norm \(p\) and again \(\Gamma_0=\eta/\rho^e\). Otherwise choose \(\rho\in\mathbb Z[s]\) generating \(\mathfrak p\mathfrak p_2\), so \(N\rho=2p\) and \(\rho=2a+bs\) for integers \(a,b\). Put \(k=\lceil e/2\rceil\). Then \(\Gamma_0=2^k\eta/\rho^e\in\mathbb Z[s]\): at \(\mathfrak p\) the valuation of the numerator is at least \(e\), at \(\mathfrak p_2\) it is at least \(2k\ge e\), and \(\rho\) has no other ideal factors. Thus uniformly
\[
  \rho^e\Gamma_0= h_0\eta,\qquad N\rho=\kappa p,
\]
where \(h_0=1\) or \(2^k\), \(\kappa=1\) or 2, and all constants depend only on \(e\).

## 2. Arbitrary rational owner direction

Let \(\lambda\in\mathbb Z[s]\setminus\{0\}\), write \(L=N\lambda=|\lambda|^2>0\) and \(\rho\bar\lambda=A+Bs\) with integers \(A,B\). Suppose \(0<|B|\le |A|\). Then effectively for all sufficiently large \(n\), uniformly in \(\lambda,p\),
\[
\begin{array}{ll}
p\ll_e\displaystyle\max\left\{|\lambda|^{4e-2},
 (|B|^{e+1}|\lambda|^{e-2}X)^{2/(e+2)}\right\},& e\text{ even},\\[4pt]
p\ll_e\displaystyle\max\left\{|\lambda|^{4e-2},
 (|B|^e|\lambda|^{e-1}X)^{2/(e+1)}\right\},& e\text{ odd}.
\end{array}                                                     \tag{1}
\]
The same formulas hold with \(E=\min(|A|,|B|)\) in place of \(|B|\) whenever both coordinates are nonzero, by replacing \(\lambda\) with \(-s\lambda\) if \(|A|<|B|\): then \(\rho\overline{(-s\lambda)}=s(A+Bs)=-dB+As\), and the length of \(\lambda\) changes by the fixed factor \(\sqrt d\). If either coordinate is zero, \(\kappa p L=A^2+dB^2\) implies \(p\mid dL\), since \(p>3\); hence \(p\le L\), already included in the first bound.

Proof. Put
\[
 U+Vs=(A+Bs)^e,\qquad \lambda^e\Gamma_0=J+Is,
 \qquad C=h_0 L^e.
\]
Multiplying the initial equation by \(L^e\) gives exactly
\[
 C=UI+VJ,\qquad CX=UJ-dVI,\qquad U^2+dV^2=(\kappa pL)^e.       \tag{2}
\]
If \(e\) is even, reduction modulo \(A\) gives \(C\equiv c_e B^e I\pmod A\), where \(c_e=(-d)^{e/2}\ne0\). Since \(|A|\asymp_e\sqrt{pL}\), the inverse of (2) and the binomial estimate \(|V|\ll_e |B|(pL)^{(e-1)/2}\) give
\[
 |I|\ll_e L^{e/2}p^{-e/2}+
       |B|L^{(e-1)/2}X p^{-(e+1)/2}.
\]
Therefore
\[
 |C-c_eB^e I|\ll_e L^e + |B|^{e+1} L^{(e-1)/2}X p^{-(e+1)/2}.
\]
If this divisible-by-\(A\) integer is nonzero, its absolute value is at least \(|A|\gg_e\sqrt{pL}\), which is precisely the even case of (1). Here the first bound is \(p\ll L^{2e-1}\) and the second is \(p^{(e+2)/2}\ll |B|^{e+1} L^{(e-2)/2} X\).

If \(e\) is odd, reduction gives \(C\equiv c_e B^e J\pmod A\), \(c_e=(-d)^{(e-1)/2}\ne0\). The inverse bound \(|J|\ll_e L^{e/2}(X+1)p^{-e/2}\) suffices. Nonzero difference has magnitude at least \(|A|\), giving \(p\ll L^{2e-1}\) or \(p^{(e+1)/2}\ll |B|^e L^{(e-1)/2}X\), the odd case of (1). It remains to exclude exact equality for large \(n\).

## 3. Exact equality impossible effectively at every depth

Write \(T=A/B\ne0\), and \(U_e(T)+V_e(T)s=(T+s)^e\). In the even case exact equality \(C=c_eB^e I\) in (2) gives
\[
 X=\frac{c_e U_e(T)-(T^2+d)^e}{c_e V_e(T)}.                \tag{3}
\]
This follows by solving the first equation for \(J\) and using \(U_e^2+dV_e^2=(T^2+d)^e\). In the odd case exact equality \(C=c_eB^e J\) similarly gives
\[
 X=\frac{(T^2+d)^e-dc_e V_e(T)}{c_e U_e(T)}.               \tag{4}
\]
In either case, the denominator cannot vanish at nonzero \(T\): at a real root of the denominator, the other coefficient has the magnitude prescribed by \(U_e^2+dV_e^2=(T^2+d)^e\), and the numerator could vanish only when \(T^2+d=d\), i.e. \(T=0\). The same obstruction follows directly from (2) and the exact equality before division. Clearing denominators in (3) or (4) gives a monic integer polynomial of degree \(2e\) in rational \(T\), because the remaining terms have degree at most \(e<2e\). Thus \(T\in\mathbb Z\).

For \(e=2\), (3) simplifies exactly to
\[
 T^3+3dT=2dX.                                               \tag{5}
\]
Since \(d=3\) or 6 and \(X\) is a power of two, the right side has 3-adic valuation one. Reduction modulo 3 forces \(3\mid T\); then both terms on the left are divisible by 27, contradiction. This is elementary and independent of any effective Diophantine theorem.

For even \(e\ge4\), \(V_e\) has a nonzero real root (take the argument of \(T+s\) equal to \(\pi/e\), which lies strictly between 0 and \(\pi/2\)); for odd \(e\ge3\), \(U_e\) has one by argument \(\pi/(2e)\). At this root the numerator of the corresponding rational function in (3) or (4) is nonzero by the previous magnitude argument. Therefore the rational function is not a polynomial. Divide its numerator by denominator over \(\mathbb Q\). At integer \(T\), the polynomial quotient has a fixed bounded denominator; the nonzero proper rational remainder is nonzero for all sufficiently large \(|T|\) and tends to zero. Hence for sufficiently large \(|T|\) the sum cannot be an integer (a nonzero remainder smaller than the reciprocal of the fixed common denominator). Only effectively bounded integer \(T\) can give integral \(X\), and then (3) or (4) bounds \(X\) effectively. This excludes exact equality uniformly in \(\lambda,p\) once \(n\) is sufficiently large. The theorem follows.

## 4. Actual small-coordinate corollary and scope

At depth two with \(\lambda=1\), any genuine owner whose chosen \(\rho\) has nonzero smallest coordinate \(E\le Cp^\theta\) for fixed \(0\le\theta<1/3\) satisfies
\[
 p\ll_C X^{1/(2-3\theta)}\ll_C 2^{n/(4-6\theta)}.
\]
Since \(1/(4-6\theta)<1/2\) for \(\theta<1/3\), this is strictly stronger than the trivial height bound. At general fixed depth \(e\), (1) similarly gives \(p\ll_{C,e}2^{n/(e+2-2(e+1)\theta)}\) for even \(e\) and \(p\ll_{C,e}2^{n/(e+1-2e\theta)}\) for odd \(e\), strictly improving the trivial exponent \(1/e\) when \(\theta<1/(e+1)\) or \(\theta<1/(2e)\), respectively. These bounds include nonprincipal odd-row prime ideals with the actual scaling above. Both coordinates are automatically nonzero for \(\lambda=1\), since norm \(p\) or \(2p\) cannot be a rational square or \(d\) times one at \(p>3\).

The result is pointwise for actual owners at exceptionally small angles or near a prescribed rational direction of suitable height. The earlier Gaussian Aurifeuilian theorem has closely analogous inequalities, but its depth-two exactness uses a separable cubic Diophantine bound. Here the shift +3 yields the elementary local obstruction (5), and the proof handles both fixed quadratic fields and the nonprincipal odd-row branch. No assertion is made that unrestricted actual owners must lie in these angular sectors. In particular this is not a proof of squarefree infinitude.


## 5. Extension to every fixed positive odd shift (arbitrary class group)

The pointwise inequalities (1) in fact hold with constants depending on \(e,c\) for every fixed positive odd \(c\) in \(2^n+c\), with an elementary effective large-\(n\) threshold. No restriction on the class group or on the squarefree part of \(c\) is needed.

Write \(c=t^2c_0\) with positive integer \(t\) and positive odd squarefree \(c_0\). In the even case \(n=2m\) put \(d=c_0,X=2^m\); in the odd case \(n=2m+1\) put \(d=2c_0,X=2^{m+1}\). With \(s=\sqrt{-d}\) and \(\eta=X+ts\), its norm is \(2^n+c\) or \(2(2^n+c)\), respectively. Every actual odd prime divisor \(p\) of \(2^n+c\) is coprime to \(2c\), since a common divisor with \(c\) would divide \(2^n\). In particular it is unramified, \(2ts\) is a unit at its primes, and \(p^e\mid2^n+c\) means that the unique orientation \(\mathfrak p\mid(\eta)\) has valuation at least \(e\).

For arbitrary class group, once and for all choose an integral ideal \(J\) representative of every inverse ideal class in \(\mathbb Q(s)\), a finite menu. At \(\mathfrak p\) choose its corresponding \(J\) so that \(\mathfrak pJ=(\rho_0)\), and let \(b=N J\). Set \(\rho=2\rho_0\), which belongs to \(\mathbb Z[s]\), and \(N\rho=4bp\). The usual identity \((b)=J\bar J\) for quadratic integral ideals shows \(J\mid(b)\). Consequently \((\rho)^e=(2)^e\mathfrak p^eJ^e\) divides \(((2b)^e\eta)\). Thus
\[
 \Gamma_0=2(2b)^e\eta/\rho^e
          \in 2\mathcal O_K\subseteq\mathbb Z[s].
\]
This is the exact integral identity \(\rho^e\Gamma_0=h_0\eta\) with \(h_0=2(2b)^e\), and \(N\rho=\kappa p\) with \(\kappa=4b\). Both constants belong to fixed finite menus. The choices are valid even if \(J\) contains \(\mathfrak p\), by ideal multiplication. Finitely many rational primes dividing \(\kappa d\) may be absorbed into the eventual bound.

Now let \(\lambda\in\mathbb Z[s]\setminus\{0\}\), \(L=N\lambda\), and \(\rho\bar\lambda=A+Bs\) as in §2. If both coordinates are nonzero, choose the same possible rotation by \(s\) and suppose \(0<|B|\le|A|\). All the algebra and estimates of §2 apply with one change: the imaginary coefficient constant in (2) is
\[
 C=t h_0 L^e,\qquad
 C=UI+VJ,\qquad (X/t)C=UJ-dVI,
 \qquad U^2+dV^2=(\kappa pL)^e.
\]
Here \(J\) in the middle equations denotes the integer real coordinate of \(\lambda^e\Gamma_0\), as in §2, not the earlier inverse-class ideal. The factor \(t\) is fixed, so the very same estimates and exponents (1) follow unless the corresponding exact equality in the congruence modulo \(A\) holds. If either \(A\) or \(B\) is zero, \(\kappa pL=A^2+dB^2\) gives \(p\mid L\) outside the fixed exceptional primes, so the first bound again applies.

Exact equality yields (3) or (4), with \(X\) replaced by \(X/t\). The denominator cannot vanish at any nonzero real \(T=A/B\) by the same magnitude argument (valid for every positive \(d\)). Clearing the denominator and multiplying through by \(t\) gives an integer polynomial of degree \(2e\) with leading coefficient \(t\) up to sign. Hence the rational-root theorem gives \(tT\in\mathbb Z\). For even \(e\ge4\) and odd \(e\ge3\), the same nonzero real roots of the denominator prove that the rational function is not a polynomial. Its polynomial quotient at \(T\in t^{-1}\mathbb Z\) has fixed bounded denominator, and \(X/t\) also has denominator dividing \(t\). The nonzero proper remainder tending to zero therefore again excludes all sufficiently large \(|T|\) and effectively bounds the possible \(X\).

At depth two there is a simple elementary obstruction for all positive \(d,t\), not just the mod-3 special case of §3. Equation (5) now reads
\[
 t(T^3+3dT)=2dX.
\]
Put \(W=tT\in\mathbb Z\setminus\{0\}\). Multiplying through by \(t^2\) gives
\[
 W(W^2+3dt^2)=2dt^2 X.                               \tag{6}
\]
The right side is a fixed positive integer times a power of two. Both factors on the left are positive (the second automatically, so the first by the equality). Their odd parts are positive divisors of the fixed odd part of \(2dt^2\), hence uniformly and effectively bounded. If \(v_2(W)\) is bounded then this bounds \(W\) directly. Otherwise for \(2v_2(W)>v_2(3dt^2)\), the valuation of \(W^2+3dt^2\) is exactly that fixed latter valuation. Its odd part is bounded as just observed, so \(W^2+3dt^2\), and hence \(W\), is again effectively bounded. In all cases there are only effectively bounded possible \(W\), and (6) bounds \(X\). This is sufficient to exclude exact equality for every sufficiently large \(n\), with no Diophantine-approximation bibliography required.

Thus (1) and the small-coordinate implications of §4 hold for every fixed positive odd \(c\), using a finite class-ideal menu to choose the actual owner generator. Because \(c\) is fixed, all constants are uniform in \(p,n,\lambda\); the proof controls actual high square or higher-power divisors in the indicated angular sectors, not arbitrary owner angles.


## 6. Negative odd shifts: real-quadratic near-axis variant

A signed counterpart holds for every fixed positive odd \(c\) in the sequence \(2^n-c>0\), at large \(n\). The relevant direction is now measured away from the two real null directions of the indefinite norm.

Write \(c=t^2c_0\) as before, and choose \(d=c_0,X=2^m\) if \(n=2m\), or \(d=2c_0,X=2^{m+1}\) if \(n=2m+1\). If \(d=1\), then necessarily \(n\) is even and \(c=t^2\), so the two factors \(X-t\) and \(X+t\) are coprime outside \(2t\). Every odd actual prime divisor \(p\) of the row is coprime to \(t\), and hence a divisor \(p^e\) of the row is already a divisor of one factor:
\[
 p\le (X+t)^{1/e}\ll_c 2^{n/(2e)}.
\]
No angle restriction is needed in this split case.

Suppose now \(d>1\), so \(d\) is squarefree and \(s=\sqrt d\) generates a real quadratic field. Put \(\eta=X+ts\). Its norm is \(2^n-c\) or \(2(2^n-c)\) according to the parity of \(n\). For any actual odd \(p^e\mid2^n-c\), we again have \(p\nmid 2c\), hence a unique oriented prime \(\mathfrak p\) of valuation at least \(e\), because the difference of \(\eta\) and its conjugate is the \(p\)-unit \(2ts\). The same finite inverse-class ideal argument of §5 works with absolute norms: choose an integral \(J\) with \(N J=b\) and \(\mathfrak pJ=(\rho_0)\), put \(\rho=2\rho_0\in\mathbb Z[s]\), \(|N\rho|=4bp=\kappa p\), and
\[
 \Gamma_0=2(2b)^e\eta/\rho^e\in\mathbb Z[s],\qquad
 h_0=2(2b)^e.
\]
There is no need for a positive-norm generator or a narrow ideal class constraint.

For nonzero \(\lambda\in\mathbb Z[s]\), put \(L=|N\lambda|>0\) and \(\rho\bar\lambda=A+Bs\), with \(A,B\) integers. If either coordinate vanishes then \(p\mid L\) except possibly for \(p\) dividing the fixed constant \(\kappa d\), and \(p\ll_{c,e} L\) suffices. When both are nonzero, require one of the following near-axis conditions:
\[
 |B|\le |A|/(2\sqrt d),\qquad\text{or}\qquad
 |A|\le \sqrt d\,|B|/2.                                 \tag{7}
\]
In the first case \(|A|\asymp_c\sqrt{pL}\) since \(A^2-dB^2\) is positive and comparable to \(A^2\). In the second, replace \(\lambda\) by \(-s\lambda\), so the new coordinates are \(A'=dB,B'=A\), satisfying \(|B'|\le|A'|/(2\sqrt d)\), and \(L'=d L\). Thus it suffices to treat the first condition with \(E=|B|\); in the second condition use \(E=|A|\). Then the conclusion is precisely the bound (1), with \(|\lambda|\) interpreted as \(\sqrt{|N\lambda|}\) and \(|B|\) replaced by \(E\). All constants depend only on \(e,c\). We do not assert the bound uniformly near the indefinite norm's null directions, which are excluded by (7).

To verify the assertion, put
\[
 U+Vs=(A+Bs)^e,\qquad J_0+Is=\lambda^e\Gamma_0,\qquad
 C=t h_0(N\lambda)^e .
\]
Then
\[
 C=UI+VJ_0,\qquad (X/t)C=UJ_0+dVI,\qquad
 U^2-dV^2=(\kappa pL)^e .
\]
Although \(C\) may be negative, it is nonzero and \(|C|\ll_{e,c}L^e\). The last identity uses the positive norm resulting from the first near-axis condition; the second has already been rotated into it. Reduction modulo \(A\), inversion, and magnitude estimates are exactly §2 with \(d\) formally replaced by \(-d\); the comparison \(|A|\asymp_c\sqrt{pL}\) and \(|U|,|V|\ll_{e,c}(pL)^{e/2}\), \(|V|\ll_{e,c}|B|(pL)^{(e-1)/2}\) hold by binomial expansion. Thus we obtain (1) unless the respective congruence holds as exact equality.

Here exact equality gives (3) or (4) with \(d\) replaced by \(-d\) and \(X\) by \(X/t\). The actual rational \(T=A/B\) satisfies \(|T|\ge2\sqrt d\), so neither the even denominator \(V_e(T)\) nor the odd denominator \(U_e(T)\) vanishes: \((T+s)^e,(T-s)^e\) are nonzero, have the same sign, and have distinct absolute values. Clearing denominators as before gives \(tT\in\mathbb Z\) by the rational-root theorem.

The higher-depth rational function is not a polynomial. Indeed for even \(e\ge4\) choose a nonreal \(e\)-th root of unity \(\zeta\), and solve
\[
 (T_0+s)/(T_0-s)=\zeta.
\]
For odd \(e\ge3\), instead choose \(\zeta=\exp(i\pi/e)\), so \(\zeta^e=-1\). In both choices
\[
 T_0=s(\zeta+1)/(\zeta-1)
\]
is nonzero purely imaginary. Thus \(|T_0^2-d|>d\), and respectively \(V_e(T_0)=0\) or \(U_e(T_0)=0\). On those roots, the other polynomial has magnitude \(|T_0^2-d|^{e/2}\) or \(|T_0^2-d|^{e/2}/\sqrt d\), respectively, by \(U_e^2-dV_e^2=(T^2-d)^e\). The numerator in (3) or (4) after the sign replacement cannot vanish: compare the term of magnitude \(|T_0^2-d|^e\) with the other term of magnitude \(d^{e/2}|T_0^2-d|^{e/2}\), which is strictly smaller. The proper rational remainder argument on the lattice \(t^{-1}\mathbb Z\) again makes \(X\) effectively bounded in the exactness case.

For \(e=2\), exact equality instead yields \(t(T^3-3dT)=-2dX\), hence for \(W=tT\in\mathbb Z\setminus\{0\}\)
\[
 W(W^2-3dt^2)=-2dt^2X.
\]
Both nonzero integer factors in absolute value have bounded odd parts. If \(v_2(W)\) is large, \(v_2(W^2-3dt^2)=v_2(3dt^2)\) is fixed, bounding \(|W^2-3dt^2|\) and hence \(|W|\). If it is not large, \(|W|\) is bounded directly. This again bounds \(X\) effectively and excludes exact equality uniformly for large \(n\). All conclusions follow.

Accordingly the pointwise small-angle bounds extend also to these real-quadratic norm sectors for negative shifts, with a separate stronger unconditional factor bound for the split case. In the real fields the absolute norm of a generator's multiplier, rather than its Euclidean length, is the relevant quantity under (7). No claim is made that an arbitrary actual owner admits a near-axis representation with a sufficiently small \(E\) and \(L\).
