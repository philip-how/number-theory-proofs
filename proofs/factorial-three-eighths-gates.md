# Factorial contacts at the three-eighths and five-eighths anchors

*AI-assisted proof note.* Fix \(c\ne0\). In a dyad \(X\le p\le2X\) with \(p=8m+1\) prime, consider \(n=3m+s\). The number of actual contacts \(p\mid n!+c\), counted with offsets, is
\[
 \begin{cases}
 O_\epsilon(X^{\max(1/2,\,4\alpha-1/2)+\epsilon}),
 &0\le s\le\alpha\log X/\log\log X,\quad \alpha<3/8,\\
 O_\epsilon(X^{\max(1/2,\,4\alpha)+\epsilon}),
 &-\alpha\log X/\log\log X\le s\le0,\quad \alpha<1/4.
 \end{cases}
\]
At \(5m+s\) the two signs of the offset are interchanged. In particular, each fixed offset costs \(O_\epsilon(X^{1/2+\epsilon})\). The bounds concern actual divisibility, and therefore square divisibility, in these windows only.

Write \(p=A^2+2B^2=C^2+D^2\) using the Jacobi coordinates of the [eighth anchor](factorial-eighth-anchor-wild-gates.md), with \(D\) even. Write \(F_j=(jm)!\) and \(H_j=H_{jm}\) in the Jacobi computations. Let \(u/v\) be the reduced rational target for \(F_3\bmod p\), obtained from \(n!\equiv-c\) by replacing the offset factors \(3m+i\) by \((8i-3)/8\). The tame condition is
\[
 2A^2u^4\equiv \pm Dv^4\bmod p.
\]
Indeed the doubled product in the eighth-anchor note gives \(F_3^4\equiv-J_4^2F_1^4\bmod p\) where \(J_4=J(\chi^2,\chi^2)\). Thus \(J_8^2/J_4\equiv F_4/F_3^4\), \(J_8=J(\chi,\chi^3)\). Reduce \(J_8,J_4,F_4\) to \(2A,2C,\pm i\) respectively, and use \(i=C/D\) and \(C^2=-D^2\bmod p\).

Put \(U=2u^4,\ V=\pm v^4\). A tame hit gives an integer \(\lambda=(UA^2-VD)/p\) satisfying
\[
 (U-\lambda)A^2-2\lambda B^2=VD.
\]
For \(\lambda=0\) or \(U\), fixing \(D\) fixes one of \(A,B\) and leaves respectively the nonzero norm equation \(C^2-2B^2=A^2-D^2\), or the nonzero difference of squares \(C^2-A^2=2B^2-D^2\). The nonvanishing follows from parity in the first case and irrationality of \(\sqrt2\) in the second. There are \(X^{o(1)}\) solutions per \(D\) by divisor bounds and quadratic units, uniformly at polynomial heights. These endpoints therefore cost \(O_\epsilon(X^{1/2+\epsilon})\).

## Nonnegative offsets

Here \(U=X^{o(1)}\) and \(|V|\le X^{4\alpha+o(1)}\); moreover \(V\) is odd and coprime to \(U\). For a fixed rational shift the same argument works after removing any fixed power of 2 from \(V\). If \(|V|<X^{1/2}\), the range of \(\lambda\) is \(X^{o(1)}\). Fixing \(\lambda,D\) gives the same uniform quadratic norm count, since the right side is nonzero, and proves the bound.

For larger \(|V|\), impose the homogeneous congruence
\[
 (U-\lambda)A^2\equiv 2\lambda B^2\bmod V .
\]
For each odd prime power \(\ell^e\Vert V\), at most one of \(\lambda,U-\lambda\) is singular. If neither is singular, a primitive pair \(A,B\) lies in at most two lines, each a lattice of determinant \(\ell^e\). If one coefficient has truncated valuation \(j<e\), its opposite coordinate must have valuation \(j/2\), or there are no primitive solutions. Dividing by \(\ell^j\) yields a unit square-root congruence modulo \(\ell^{e-j}\); restoring the coordinate gives at most two lines modulo \(\ell^{e-j/2}\). If \(j=e\) the forced coordinate divisibility gives determinant at least \(\ell^{\lceil e/2\rceil}\). The CRT therefore gives at most \(2^{\omega(V)}\) lattices, each of determinant at least
\[
 |V|/\sqrt{\gcd(\lambda(U-\lambda),V)} .
\]
Distinct primitive slopes within one such lattice have angular spacing at least a constant times its determinant divided by \(X\), by the nonzero wedge determinant of their vectors. The count per \(\lambda\) is consequently
\[
 O_\epsilon\bigl(X^\epsilon[1+(X/|V|)\sqrt{\gcd(\lambda(U-\lambda),V)}]\bigr).
\]
The range is \(|\lambda|+|U-\lambda|\ll L_0=U+|V|/\sqrt X+1\). Exclude the endpoints. Since \(U\) is coprime to \(V\), the two gcd factors are coprime and multiply. Cauchy and \(\sum_{0<|j|\ll L_0}\gcd(j,V)\ll L_0\tau(|V|)\) bound the square-root sum by \(O(X^\epsilon L_0)\). Thus the full count is \(O_\epsilon(X^\epsilon(L_0+X L_0/|V|))\), which is the stated exponent. Sum over the subpower many offsets.

## Negative offsets

Now \(|V|=X^{o(1)}\) and \(U\le X^{4\alpha+o(1)}\). Write \(z=A^2/p\). The exact equation gives \(|z-\lambda/U|\ll |V|/(U\sqrt X)\), hence for large \(X\) the integer \(\lambda\) is between 0 and \(U\). For \(1\le\lambda<U\), parametrize \(z=\cos^2\vartheta\) using \(A/\sqrt p\) and \(\sqrt2|B|/\sqrt p\) in the first quadrant. The allowed angular interval has length
\[
 \ll \frac{|V|}{\sqrt X\,\sqrt{\lambda(U-\lambda)}} .
\]
Indeed the error in \(z\) is less than half a mesh step, and the derivative is \(2\sqrt{z(1-z)}\). Distinct primitive slopes have angular separation \(\gg1/X\) by their nonzero integer determinant. Sum over \(\lambda\), using \(\sum_{\lambda=1}^{U-1}(\lambda(U-\lambda))^{-1/2}=O(1)\), to obtain \(O(U+|V|\sqrt X)\), plus the endpoints. The sign reversal at \(5m\) is Wilson reflection, which replaces the fixed shift by one of its signed reciprocals at the lower row; the rational-shift versions of the same estimates apply. In particular for \(c=\pm1,s=0\), the previous exact \(O(X^{1/4+\epsilon})\) [special case](factorial-cubic-quartic-sextic-anchors.md) is better than this general estimate.

## The square-depth gate

For integer \(c\) and \(0\le s\le\alpha\log X/\log\log X,\ \alpha<1/4\), no actual square hit at \(3m+s\) is stationary. More generally the exact condition for a square hit is
\[
 2A^2u^4\equiv V D\left[1+p\left(-\frac{3w}{2}+\frac1{2A^2}-\frac1{4D^2}\right)\right]\pmod{p^2},
 \qquad w=W_p-H_n\bmod p,
\]
where for sufficiency the original tame factorial contact is required.

To see the formula, use the Gross–Koblitz expansion from the eighth-anchor note in the ratio \(J_8^2/J_4\). Its raw harmonic correction is \((H_1+3H_3-2H_2-2H_4)/4\) multiplying \(-F_4 F_2^2/(F_1^2 F_3^2)\). Substituting the doubled product, dividing by \(i\), and using the lifts of \(F_4/i\) and \(2^{4m}\) together with \(H_1+H_3=2H_2+H_4\) and \(H_4=-2q_p(2)\) gives
\[
 (J_8^2/J_4)/i\equiv \pm F_3^{-4}(1+3p(H_3-W_p)/2).
\]
Use \(J_8\equiv2A-p/(2A)\), \(J_4/i\equiv2D-p/(2D)\), and the offset correction for \((3m+s)!\). This yields the displayed gate; injectivity of the fourth power on a fixed nonzero residue class modulo \(p\) gives sufficiency at a known tame contact. The identity before substituting a contact was checked independently at the 117 eligible primes below 3500.
 
Clearing reciprocals at a square contact gives \(p\mid 6wVD^2+(4\lambda-2U)D+V\). When \(w=0\), the latter integer is odd and therefore nonzero. For the stated nonnegative offsets it has size \(O(X^{1/2+o(1)}+X^{4\alpha+o(1)})=o(p)\) by the bound on \(\lambda\). This proves the stationary exclusion. Reflection gives the same exclusion at \(5m-s\) when the reflected lower shift has odd denominator (in particular for odd integer upper shifts); it replaces the wild term \(-3w/2\) by \(+5w/2\) for its reciprocal target. None of these gates bounds generic off-anchor witnesses.

## Finiteness near a fixed rational wild phase

Fix the offset on the outward side (nonnegative at \(3m\), nonpositive at \(5m\)), and require the reduced denominator \(v\) of the lower target to be odd. For \(5m\) the target means the reflected reciprocal one. Fix an odd positive denominator \(d\) and a bound for \(|t|\), where \(t=dw-ap\) for an integer \(a\). There are only finitely many actual square hits in these neighborhoods, with no prescribed bound on the primes. This is ineffective.

In the reflected gate the factor from Wilson reflection is \(1-pw\) in the lower factorial target; its fourth power changes the \(-3w/2\) coefficient to \(+5w/2\) when moved to the right. In either orientation the divisibility gate can therefore be written
\[
 \mu p=P(D):=\kappa t V D^2+d(4\lambda-2U)D+dV,
 \qquad \kappa=6\ \text{at }3m,\quad \kappa=-10\ \text{at }5m .
\]
Here \(U,V\) and the offset are fixed, \(\lambda\) ranges over a finite set, and \(\mu\) is a bounded odd integer because \(D^2\le p\) and \(dV\) is odd. For \(t=0\), \(P(D)\) is nonzero and \(O(\sqrt p)\), so there are no large solutions.

Fix the remaining parameters with \(t\ne0\), put \(K=U-\lambda\), and use
\[
 U\mu A^2=Q_A(D):=\lambda P(D)+\mu V D,\qquad
 2U\mu B^2=Q_B(D):=K P(D)-\mu V D.
\]
If \(\lambda K\ne0\), both quadratics have nonzero constant coefficients and odd linear coefficients, hence nonzero discriminants. A common root would force \(P(D)=D=0\) by adding the equations, contrary to \(P(0)=dV\). Thus \((2U\mu AB)^2=2Q_A(D)Q_B(D)\) is a separable genus-one quartic, with finitely many integral points by [Siegel's theorem](https://link.springer.com/book/10.1007/978-88-7642-520-2). If \(\lambda=0\), substitute \(D=(U/V)A^2\) in \(Q_B\); if \(K=0\), substitute \(D=-(2U/V)B^2\) in \(Q_A\). The surviving separable quadratic has two nonzero roots, so the substitution gives a separable quartic. Clearing fixed denominators and applying the same theorem proves finiteness in both cases.
