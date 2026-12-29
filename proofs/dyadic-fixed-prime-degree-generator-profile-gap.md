# Fixed multiplicative two-plane exclusions for actual shifted-power owners in odd prime degree

AI-assisted unconditional partial result, 29 December 2026. This combines the elementary [selected-support lattice](dyadic-fixed-prime-degree-cofactor-relation-lattice.md) with the [actual cubic prime-generator plane calculation](dyadic-plus3-prime-generator-fixed-plane-owner-gap.md). The plane is a **fixed multiplicative translate** of the two-dimensional space \(\mathbb Q+\mathbb Q\beta\); in degree greater than three we make no assertion that arbitrary rational two-planes have this form.

Fix an odd prime degree \(d\), a nonzero integer \(c\), and \(0\le r<d\). For \(n=dk+r\), put \(X=2^{k+r}\), \(B=c2^{(d-1)r}\), \(\beta^d=B\), \(E=\mathbb Q(\beta)\), where \(B\) is not a rational \(d\)-th power. Then \(\alpha=X+\beta\) has norm \(X^d+B=2^{(d-1)r}(2^n+c)\). Take a true square owner \(p>0\), \(p^2\mid2^n+c\), outside the fixed bad support \(2dB[\mathcal O_E:\mathbb Z[\beta]]\), with \(P\) the selected unramified degree-one prime above \(p\) characterized by \(\beta\equiv-X\bmod P^2\) in its length-two local component. All height constants are for the fixed field, plane, and shift.

For \(e=1,2\), construct an integral element \(\tau_e\) with exact \(P\)-valuation \(e\), zero valuation at the other primes above \(p\), all embedding magnitudes \(\asymp p^{e/d}\), and \(|N_E\tau_e|\asymp p^e\) with integer norm factor bounded independently of the row. No principal ideal assumption is necessary. Indeed the coefficient lattice supported on the selected component modulo \(p^e\) has index \(p^{e(d-1)}\). Its nonzero Minkowski element \(\gamma\) has coefficients \(O(p^{e(1-1/d)})\), norm \(A p^{e(d-1)}\) in absolute value with \(1\le A\ll1\), and every embedding of the same order \(p^{e(1-1/d)}\) by the product lower bound. For \(p\) sufficiently large, \(p\nmid A\), so the local valuations are exactly \(e\) at every unselected component and zero at \(P\). As in the linked lattice proof, \(\tau_e=A p^e/\gamma\) is integral at every prime (the integer norm factor clears the other denominators), has the asserted valuations and embedding bounds, and has absolute norm \(A^{d-1}p^e\).

The conclusions also hold for any other integral element satisfying these same balance, norm, and selected-valuation hypotheses. Fix \(\eta\in E^\times\) and the plane \(W=\eta(\mathbb Q+\mathbb Q\beta)\). If \(\tau_e\in W\), choose a fixed positive integer \(L\) large enough that \(\xi=L/\eta\in\mathcal O_E\) and multiplication by \(\xi\) carries \(\mathcal O_E\) into \(\mathbb Z[\beta]\). Then
\[
 \xi\tau_e=a+b\beta,\qquad a,b\in\mathbb Z,\qquad
 |a|,|b|\ll p^{e/d},\qquad a^d+B b^d=Kp^e,
\]
where the nonzero integer \(K\) belongs to a fixed finite set (in the Minkowski construction its absolute value is \(|N_E\xi|A^{d-1}\)). We omit the finitely many \(p\) dividing the nonzero constants \(K,B,d\). We may thus assume \(a,b\ne0\), since otherwise their norm relation would contradict its prime exponent \(e<d\).

## 1. A norm-\(p\) profile forces \(p\ll X\)

For \(e=1\), write \(T=a+b\beta\); its \(P\)-valuation is one. Expanding the defining binomial gives
\[
 Kp=a^d+(T-a)^d\equiv d a^{d-1}T\pmod {P^2}.
\]
Since \(b\alpha=bX-a+T\in P^2\), the integer \(bX-a=pj\) for some \(j\in\mathbb Z\). Multiplication of this last congruence by \(K\), and use of the expansion, gives \(T(d a^{d-1}j+K)\equiv0\pmod{P^2}\). Hence \(p\mid d a^{d-1}j+K\) (because \(T\) has valuation one and \(P\cap\mathbb Z=(p)\)). It follows that
\[
 p^2\ \mid\ d a^{d-1}(bX-a)+Kp
               =d a^{d-1}bX-(d-1)a^d+B b^d .
\]
The right side is \(O(pX)\) by balance. If \(p>C_0X\) with sufficiently large fixed \(C_0\), the integer must vanish. Divide the resulting equality by \(g^d\), \(g=\gcd(a,b)>0\), and put \(a'=a/g,b'=b/g\). Reducing modulo \(b'\) gives \(b'\mid d-1\); reducing modulo \(a'^{d-1}\) gives \(a'^{d-1}\mid B b'^d\), so both primitive coefficients are bounded. Also \(g^d\mid Kp\), hence \(g^d\mid K\), because \(p\nmid K\) and \(d>1\). The norm \(Kp=g^d(a'^d+B b'^d)\) makes \(p\) bounded, a contradiction for large rows. Thus
\[
                         p\ll_W X\asymp (2^n)^{1/d}.
\]

## 2. A norm-\(p^2\) profile forces \(p\ll X^{d/(2(d-1))}\)

For \(e=2\), \(T=a+b\beta\in P^2\). Since \(\beta\equiv-X\bmod P^2\) and the rational intersection is \((p^2)\), \(p^2\mid a-bX\). The latter integer has magnitude \(O(Xp^{2/d})\). If \(p>C_1 X^{d/(2(d-1))}\), it must therefore vanish. Then \(a=bX\), and the norm equation gives
\[
 K=2^{(d-1)r} b^d (2^n+c)/p^2.
\]
Consequently \((2^n+c)/p^2\) belongs to a fixed finite set of positive integers for large \(n\), by the bounded nonzero \(K\). For each fixed value \(D\) in that set, the integral equation
\[
                  Dp^2=2^r V^d+c,\qquad V=2^k
\]
defines a fixed nonsingular hyperelliptic affine curve of genus \((d-1)/2\ge1\), because \(c\ne0\). Siegel's theorem on integral points gives only finitely many possible \((V,p)\). It follows that at sufficiently late actual square owners whose balanced norm-\(p^2\) element lies in the fixed plane,
\[
                   p\ll_W X^{d/(2(d-1))}
                          \asymp (2^n)^{1/(2(d-1))}.
\]

These are actual half-line height exclusions for a specified generator profile in each odd prime degree, including a bounded-norm-factor version in any class group. There is no claim that an arbitrary selected prime or squared-prime generator belongs to one of finitely many specified multiplicative two-planes. Thus these bounds do not eliminate generic square owners or settle any fixed-shift squarefree-infinitude case.

## 3. Fixed higher-dimensional profiles for norm-\(p^2\) elements

The argument for the squared-prime element also applies to any fixed multiplicative translate of the space \(\mathbb Q+\mathbb Q\beta+\cdots+\mathbb Q\beta^m\), \(1\le m\le d-2\). Multiply by a fixed \(\xi\) as before and write \(\xi\tau_2=T(\beta)\), \(T(Z)=\sum_{j=0}^m a_jZ^j\in\mathbb Z[Z]\), with coefficients \(O(p^{2/d})\). At the actual depth-two contact, \(p^2\mid T(-X)\). Its integer absolute value is \(O(p^{2/d}X^m)\), so if \(p>C X^{dm/(2(d-1))}\), it vanishes. Since \(-X\) is an integer root, division by the monic polynomial \(Z+X\) gives \(T(Z)=(Z+X)R(Z)\), \(R\in\mathbb Z[Z]\), with \(\deg R\le m-1<d\). The nonzero \(\xi\tau_2=\alpha R(\beta)\) has norm \(Kp^2=2^{(d-1)r}(2^n+c)N_E(R(\beta))\), and the latter norm factor is a nonzero integer. Thus \((2^n+c)/p^2\) belongs to a fixed finite set and the same integral-point theorem applies. For every sufficiently late actual owner in this fixed profile we therefore have
\[
             p\ll X^{dm/(2(d-1))}
                   \asymp (2^n)^{m/(2(d-1))}.
\]

In particular **every fixed rational hyperplane** in \(E\) is of this multiplicative-translate form with \(m=d-2\). To see this, write the hyperplane and the displayed standard hyperplane as kernels of \(\operatorname{Tr}(\delta\cdot)\) and \(\operatorname{Tr}(\delta_0\cdot)\), for nonzero fixed \(\delta,\delta_0\in E\), using the nondegenerate trace pairing; multiplication by \(\delta/\delta_0\) carries the first into the second, with equality by dimensions. So any fixed hyperplane profile of such an actual squared-prime element excludes owners beyond \(p\ll (2^n)^{(d-2)/(2(d-1))}\), still strictly below the trivial upper height \(p\ll (2^n)^{1/2}\). This does not restrict an owner from letting its defining linear relation move with the row.
