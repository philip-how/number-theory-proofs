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

## 4. Sharp smooth-part thresholds

The affine-power condition can be relaxed. For a fixed finite set of rational primes \(S\) write \([z]_S=\prod_{p\in S}p^{v_p(z)}\) for the \(S\)-part of a nonzero integer or rational \(z\). Fix \(C\in\mathbb Z\) and \(\eta>0\), and let \(X\) tend to infinity through integers for which \([X-C]_S\ge X^{\theta+\eta}\). The theorem's conclusion about the fundamental unit still holds with
\[
\theta=\begin{cases}
1/3 & \delta=1,\\
1/2 & \delta=-1,\ |C|\ne1,\\
2/3 & \delta=-1,\ |C|=1.
\end{cases}
\]
In the last case the same square exception is \(2(X-C)\) being a square. The regulator is \((\log(2X)+O(X^{-2}))/r\).

Indeed, some prime in the fixed set \(S\) has \(v_p(X-C)\gg_{S,\theta,\eta}\log X\). Accordingly the local comparison in §1, with \(t\) replaced by \(\log X\), again bounds \(r\) by an absolute constant for the fixed data. To eliminate each fixed power, use the following consequence of the [\(p\)-adic Subspace Theorem](https://doi.org/10.1017/S144678870003336X). If \(f\in\mathbb Q[U]\) has degree \(r\) and largest root multiplicity \(m\), then, for every \(\epsilon>0\) and all large positive integers \(U\) with nonzero \(f(U)\),
\[
[f(U)]_S\ll_{f,S,\epsilon} U^{m+\epsilon}.
\]
To prove this, for each \(p\in S\) choose a nearest root \(\beta_p\) among the distinct roots in \(\overline{\mathbb Q}_p\). All other root differences from \(U\) have valuations bounded above by the corresponding differences from \(\beta_p\), so
\[
v_p(f(U))\le m\, v_p(U-\beta_p)+O_{f,p}(1);
\]
negative root-distance valuations are bounded because \(U\) is integral. On the primitive vector \((U,1)\), use the forms \((Z,Y)\) at the real place and \((Z-\beta_pY,Y)\) at \(p\). The unnormalized product is \(U\prod_{p\in S}|U-\beta_p|_p\). The Subspace Theorem bounds it below by \(\gg U^{-\epsilon/m}\): for each fixed choice of roots any exceptions lie on finitely many proper rational lines, each giving at most one vector \((U,1)\). There are only finitely many choices of the roots, so the bound is uniform. This proves the claim.

Apply this with \(U=2u\), \(f(U)=F_{r,\nu}(U/2)-C\), and \(f(U)=X-C\asymp U^r\) for each fixed power. In the negative Pell case all roots are simple and the first possible proper power is \(r=3\). In the positive Pell case with \(|C|\ne1\) all roots remain simple and \(r\ge2\). For \(|C|=1\), the roots of a Chebyshev polynomial at a critical value have multiplicity at most two; the \(r=2\) one-root cases are exactly the stated square exceptions. For all other proper powers the ratio \(m/r\) is at most \(2/3\). Comparing with the hypothesized \(S\)-part eliminates those powers.

Each displayed exponent is sharp as a universal threshold, in the sense that a smaller exponent does not suffice uniformly over choices of \(C,S\). For example:
- For \(\delta=1\), take \(u=1+2^j,\ X=P_3(u),\ C=7,\ S=\{2\}\). The factorization \(P_3(u)-7=(u-1)(4u^2+4u+7)\) gives an \(S\)-part of order \(X^{1/3}\), but the Pell solution is the cube of the unit \(u+\sqrt{u^2+1}\).
- For \(\delta=-1,\ |C|\ne1\), take \(u=2+3^j,\ X=T_2(u),\ C=7,\ S=\{3\}\). Here \(T_2(u)-7=2(u-2)(u+2)\) has \(S\)-part of order \(X^{1/2}\), but the solution is a square of a unit and \(|C|\ne1\).
- For \(\delta=-1,\ |C|=1\), take \(u=(3^j-1)/2,\ X=T_3(u),\ C=1,\ S=\{3\}\). Here \(T_3(u)-1=(u-1)(2u+1)^2\) has \(S\)-part of order \(X^{2/3}\). The solution is a cube of a unit, not the specified square: \(v_3(2(X-1))=2j+1\) for \(j\ge2\).

## 5. Fixed norms other than one

For any fixed nonzero integer \(d\), the same method gives a pointwise bound, though no fundamental-unit classification, for the squarefree part \(D=\operatorname{sf}(X^2+d)\). Fix \(C\in\mathbb Z\) (including \(C=0\)), a finite prime set \(S\), and a positive exponent \(\theta\), and suppose \([X-C]_S\ge X^\theta\). Then for large \(X\)
\[
 R\big(\mathbb Q(\sqrt D)\big)\gg \sqrt{\frac{\log X}{\log\log X}},
 \qquad
 D\gg\frac{\log X}{(\log\log X)^3},
\]
with constants depending on the fixed data. In fact, let \(\alpha=X+y\sqrt D\) of norm \(-d\), and reduce it by the fundamental unit as \(\alpha=\beta\varepsilon^k\) with \(1\le\beta<\varepsilon\). The integral \(\beta\) has \(h(\beta)=O_d(R+1)\) because its other real embedding has absolute value at most \(|d|\). Also \(k=O_d(\log X)\). For a suitable \(p\in S\), the argument in §1 gives \(v_p(\alpha-\eta)\gg\log X\) with \(\eta=C\pm\sqrt{C^2+d}\). The nonzero number \(\eta\) need not be a global unit, but sufficiently good approximation gives \(v_p(\alpha)=v_p(\eta)\), making \(\beta/\eta\) a local unit. Apply Yu to \(\varepsilon^k(\beta/\eta)-1\) with height factors \(O_{d,C,S}(R+1)\). This gives \(\log X\ll(R+1)^2\log\log X\), and the class number upper bound on \(R\) gives the second assertion.

In particular, for every fixed nonzero integer \(c\), \(\operatorname{sf}(2^n+c)\gg_c n/(\log n)^3\) pointwise for large \(n\). Take \(C=0,S=\{2\}\), \(X=2^{n/2},d=c\) on even rows; on odd rows use \(X=2^{(n+1)/2},d=2c\) and \(X^2+d=2(2^n+c)\). The squarefree part of the last value differs from that of \(2^n+c\) by at most a factor of two. This gives a uniform large-square cutoff, not control of generic middle-size square factors.
