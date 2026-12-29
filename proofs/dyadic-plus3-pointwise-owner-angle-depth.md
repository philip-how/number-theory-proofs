# Pointwise angular height restrictions for actual dyadic +3 prime-power divisors

AI-assisted partial theorem, 29 December 2026. The prime-power divisors below genuinely divide the fixed sequence \(2^n+3\); no generic squarefree infinitude follows. This is a plus-three, both-parity counterpart to the [Gaussian Aurifeuilian angular estimate](aurifeuilian-primitive-square-gaussian-angles.md), with an elementary mod-3 exactness obstruction at depth two and treatment of the nonprincipal odd-row ideal. It differs from the [cofactor near-ray norm screen](dyadic-plus3-actual-cofactor-angular-norm-screen.md), which counts owners through small neighboring Pell norms; here the conclusion is a pointwise height restriction at a small angle of the **owner prime generator**, without any prime-index or ordinary assumption.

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
