# Fundamental Pell units at affine powers

*Research note related to [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

For a positive integer \(N\), write \(\operatorname{sf}(N)\) for the squarefree part defined by \(N=\operatorname{sf}(N)y^2\). This records parity of valuations, not the radical.

**Theorem.** Fix integers \(A>0,\ b\ge2,\ C\), and put \(X_t=Ab^t+C\). Fix \(\delta\in\{-1,1\}\) and write \(X_t^2+\delta=D_t y_t^2\) with \(D_t\) squarefree. For all sufficiently large \(t\), if \(\varepsilon_t>1\) is the fundamental unit of the maximal order of \(\mathbb Q(\sqrt{D_t})\), allowing either norm, then
\[
X_t+y_t\sqrt{D_t}=\varepsilon_t^r,\qquad
r=
\begin{cases}
2 & \delta=-1,\ |C|=1,\text{ and }2Ab^t\text{ is a square},\\
1 & \text{otherwise}.
\end{cases}
\]
In particular the regulator is \((t\log b+\log(2A)+O_{A,b,C}(b^{-t}))/r\), and \(D_t\gg_{A,b,C}t^2/\log^2(2t)\).

## 1. Bounding the power uniformly

Set \(X=X_t,\ Y=y_t\sqrt{D_t}>0,\ \alpha=X+Y\), and \(\varepsilon=\varepsilon_t\). For large \(t\), \(X>1\) and \(X^2+\delta\) is not a square, so \(\alpha=\varepsilon^r\) for some \(r\ge1\), with norm \(-\delta\). Choose a fixed prime \(p\mid b\). In a \(p\)-adic algebraic closure set \(B=C^2+\delta\) and \(\eta=C+\tau\sqrt B\), where \(\tau=\pm1\) is to be chosen. If \(B\ne0\), then
\[
(Y-\sqrt B)(Y+\sqrt B)=(X-C)(X+C).
\]
The valuation of this product is at least \(t v_p(b)+O_{A,b,C}(1)\), while the smaller factor valuation is at most \(v_p(2\sqrt B)\). Choose the sign with the larger valuation. If \(B=0\), take \(\eta=C\); in this case \(v_p(Y)\ge \tfrac12t v_p(b)+O_{A,b,C}(1)\). In either case \(v_p(\alpha-\eta)\gg_{A,b,C}t\). The number \(\eta\) is an algebraic unit (by norm when it is quadratic, and directly in the rational case), and \(\alpha\ne\eta\) for large \(t\) because the two possible values of \(\eta\) have bounded archimedean size.

Use Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arithmetica 89 (1999), 337–378, [Theorem 1 and its introductory consequence](https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf), for \(\varepsilon^r\eta^{-1}-1\). The generated field has degree at most four; adjoining \(\zeta_3\) if \(p=2\), or \(i\) otherwise, meets Yu's condition (1.2) with degree at most eight. Both numbers are local units, \(h(\varepsilon)=(\log\varepsilon)/2\) and \(h(\eta)=O_C(1)\). The height factors in Yu's bound are the maxima with \(\log p\), which also handles \(\eta\) a root of unity. The lower bound on \(\log\varepsilon\) from its integral trace lets us bound its height factor by \(O_p(\log\varepsilon)\). The ramification and residue degrees are bounded by eight. With the integer exponent bound \(\max(3,r)\), Yu gives
\[
t\ll_{A,b,C}(\log\varepsilon)\log(2r).
\]
Since \(r\log\varepsilon=\log\alpha\asymp_{A,b,C}t\), we have \(r\ll_{A,b,C}\log(2r)\). Thus only finitely many powers \(r\) need consideration.

## 2. Excluding the fixed powers, except for the square

Put \(u=\operatorname{Tr}(\varepsilon)/2\), \(\nu=\mathrm N(\varepsilon)\), so \(2u\in\mathbb Z\) and \(\varepsilon=u+\sqrt{u^2-\nu}\). The real coordinate of \(\varepsilon^r\) is a polynomial \(F_{r,\nu}(u)\). When \(\nu=1\) this is the Chebyshev polynomial \(T_r(u)\). When \(\nu=-1\) and \(r\) is even it is \(\cosh(r\,\operatorname{arsinh} u)=(-1)^{r/2}T_r(iu)\). When \(\nu=-1\) and \(r\) is odd it is \(P_r(u)=\sinh(r\,\operatorname{arsinh} u)\). In that last case the polynomial \(Q_r(u)=\cosh(r\,\operatorname{arsinh}u)/\sqrt{1+u^2}\) satisfies
\[
P_r'=rQ_r,\qquad P_r^2+1=(1+u^2)Q_r^2.
\]
Thus \(P_r-C\) has no repeated roots for integer \(C\).

For each fixed \(r\) and \(\nu\), if \(F_{r,\nu}-C\) has at least two distinct roots then \(F_{r,\nu}(u)-C=Ab^t\) has only finitely many half-integral solutions \(u\). In a fixed splitting field, take a fixed set \(S\) containing the infinite places and the places needed for the coefficients, denominators of the roots, the rational primes dividing \(2Ab\), and the difference of two chosen roots \(a,a'\). Every \(u-a_i\) is \(S\)-integral and their product with multiplicities is an \(S\)-unit, so each is an \(S\)-unit. Then
\[
\frac{u-a}{a'-a}-\frac{u-a'}{a'-a}=1
\]
is a two-term \(S\)-unit equation with nonzero terms. Finiteness follows from [Evertse, Theorem 1](https://www.numdam.org/item/CM_1984__53_2_225_0.pdf), applied to all \(S\)-unit coordinates. Each \(u\) gives at most one \(t\).

If \(\delta=1\), the norm is negative, so \(\nu=-1\) and \(r\) is odd. Every \(r\ge3\) is excluded by the simple roots of \(P_r-C\). If \(\delta=-1\), use that the critical values of \(T_r\) are \(\pm1\); even at those values there are at least two distinct roots for \(r\ge3\), as seen from \(\cos(k\pi/r)\). The only single-root cases for \(r\ge2\) are \(r=2,\nu=1,C=-1\) and \(r=2,\nu=-1,C=1\). Both require \(2Ab^t=(2u)^2\). Conversely, if \(|C|=1\) and \(U^2=2Ab^t\), then \(U\) is even. With \(u=U/2\) one has
\[
X+\sqrt{X^2-1}=(u+\sqrt{u^2+C})^2.
\]
The inner element is a positive unit of norm \(-C\) in the same field. Hence \(r\ge2\), and it is exactly 2 for all large \(t\) by the preceding exclusions.

The regulator formula follows by taking logarithms. The quadratic class number formula and the elementary bound \(L(1,\chi_\Delta)\ll\log(2|\Delta|)\) give \(R\ll\sqrt D\log(2D)\). Combining with \(R\gg t\) proves the lower bound on \(D_t\).

## 3. Consequences for dyadic square divisors

For odd \(m\), the raw Aurifeuillian limbs \(A_\pm(m)=2^m+1\pm2^{(m+1)/2}\) satisfy
\[
2A_\pm(m)=\big(2^{(m+1)/2}\pm1\big)^2+1.
\]
Their associated maximal-order Pell solutions are eventually fundamental, and the regulator of \(\mathbb Q(\sqrt{2\operatorname{sf}(A_\pm(m))})\) is \(((m+3)/2)\log2+O(2^{-m/2})\). Consequently
\[
\operatorname{sf}(A_\pm(m))\gg m^2/\log^2(2m),\qquad
p^2\mid A_\pm(m)\ \Longrightarrow\ p\ll 2^{m/2}\log(2m)/m .
\]
This bound applies to a rank \(4q\) limb at prime \(m=q\), where removal of the fixed anchor changes only a fixed factor. It need not apply to the later primitive ratio after division by a growing previous limb.

For \(2^n\pm1\) itself, if \(n\) is even take \(X=2^{n/2}\) and the corresponding sign. If \(n\) is odd take \(X=2^{n+1}\pm1\) and \(\delta=-1\), using \(X^2-1=2^{n+2}(2^n\pm1)\); the square exception does not apply since \(2^{n+2}\) is nonsquare. Thus for all sufficiently large \(n\), \(\operatorname{sf}(2^n\pm1)\gg n^2/\log^2(2n)\). The exact regulators are \((n/2+1)\log2+O(2^{-n})\) in the even-row field \(\mathbb Q(\sqrt{\operatorname{sf}(2^n\pm1)})\), and \((n+2)\log2+O(2^{-n})\) in the odd-row field with twice that squarefree part. The [exact class-order theorem](dyadic-class-order-certificates.md) gives a stronger kernel bound in the even plus case.

These are exclusions near the largest square-divisor sizes. They do not exclude intermediate Wieferich witnesses or prove squarefree infinitude.
