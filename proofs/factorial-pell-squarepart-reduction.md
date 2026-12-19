# Fundamental Pell units and fixed squarefree factorial shifts

*AI-assisted proof note, December 2026. This is an exact least-solution reduction using the checked effective radical theorem. It gives no squarefree-infinitude theorem.*

**Unconditional refinement.** The [factorial valuation-mass argument](factorial-valuation-mass-pell-primitivity.md) gives maximal-order primitivity for the nonprincipal case without the radical theorem. The [canonical midpoint argument](factorial-canonical-midpoint-and-cofactor-exclusions.md) then gives the least-ordinate statement in that case unconditionally, and identifies its continued-fraction midpoint. The original conditional argument below is retained for comparison.

Fix a squarefree positive integer \(c\) and a sign \(\epsilon\in\{1,-1\}\). For large \(n\), write
\[
 N=n!/c=K T^2,\qquad N+\epsilon=J B^2
\]
with \(K,J\) positive squarefree, and put \(D=KJ\). The integer \(B\) is the least positive \(y\) occurring with \(x>0\) in
\[
 x^2-Dy^2=-\epsilon K .
 \tag{1}
\]
In fact \(2N+\epsilon+2BT\sqrt D\) is the least unit greater than 1 of norm one in the full ring of integers of \(\mathbb Q(\sqrt D)\). No unit of norm \(-1\) exists in this field. In particular, a prime \(p>n\) squares into \(n!+\epsilon c\) exactly when it divides the least positive ordinate in (1).

The Pell encoding of consecutive integers is classical in [Størmer's method and Lehmer's refinement](https://doi.org/10.1215/ijm/1256067456). The additional points here are minimality from the factorial size of the squareclasses, and a limitation of using convergents to detect candidate squares.

## Why the displayed unit is fundamental

For large \(n\), \(N\) is divisible by \(c\), so \(N+\epsilon\) is coprime to \(c\). Also \(K,J\) are coprime because they come from consecutive numbers. The standard prime-product bound gives \(\log\operatorname{rad}N=O(n)=o(\log N)\), and \(\operatorname{rad}(N+\epsilon)\le \sqrt{J(N+\epsilon)}\). The [effective radical bound checked independently by Sutherland](https://math.mit.edu/~drew/abc/#effectiveabc), applied to \(1\) and the smaller of the two consecutive integers, therefore gives
\[
 \log J=(1-o(1))\log N.
\]
In particular \(J>1\). Bertrand's postulate supplies a prime between \(n/2\) and \(n\) of valuation one in \(n!\); for large \(n\) it does not divide \(c\), so \(K>1\). Thus \(D\) is squarefree, \(D\ge N^{1-o(1)}\), and the quadratic field is nontrivial.

Now
\[
 E=2N+\epsilon+2BT\sqrt D=(T\sqrt K+B\sqrt J)^2
\]
is an algebraic integer of norm one in that field. It is not a square in \(\mathbb Q(\sqrt D)\): the nontrivial automorphism of the biquadratic field that fixes \(\sqrt D\) negates each of its two displayed square roots. Let \(e_+>1\) generate the positive norm-one units. Writing \(e_+=(u+v\sqrt D)/2\) with \(v\ge1\) gives \(e_+\ge\sqrt D/2\). Since \(E=O(N)\), the inequality \(e_+^3\gg D^{3/2}\gg N\) rules out \(E=e_+^m\) with \(m\ge3\) for large \(n\); \(m=2\) is already excluded. Hence \(E=e_+\). A norm-\(-1\) unit, if it existed, would have square a norm-one unit and the fundamental norm-one generator would itself be a square. Thus no such unit exists.

For (1), \((x_0,y_0)=(KT,B)\) is a solution. Every other integer solution has \(K\mid x\) by squarefreeness. The quotient
\[
 \frac{x+y\sqrt D}{x_0+y_0\sqrt D}
\]
is then in \(\mathbb Z[\sqrt D]\) with norm one, by multiplying through by the conjugate and dividing by the norm \(-\epsilon K\). For \(x,y>0\) both algebraic numbers being compared have positive real value greater than \(\sqrt K\). The original one divided by \(E\) equals \(\sqrt K/(T\sqrt K+B\sqrt J)<\sqrt K\), so no smaller positive solution can occur: every smaller quotient would be \(E^{-m}\) for \(m\ge1\). The ordinate is strictly increasing in the real value on this positive branch, by recovering it from the conjugate using the fixed norm. This proves minimality and the square-divisor characterization.

## Why a nearby convergent cannot distinguish an exact hit

Take any prime \(p>n\) with \(p^3=o(\sqrt{N/K})\). This includes all polynomial-sized intermediate primes as \(n\to\infty\), since \(K\le\operatorname{rad}N\). Put
\[
 q=\left\lfloor\frac{N+\epsilon}{p^2}\right\rfloor,\quad
 r=N+\epsilon-p^2q,\quad D'=Kq,\quad x=KT .
\]
The trial integer \(D'\) need not be the squarefree discriminant parameter \(D\) above. The exact relation is
\[
 x^2-D'p^2=K(r-\epsilon).
\]
Because \(0\le r<p^2\), this implies \(|x/p-\sqrt{D'}|<1/(2p^2)\) for large \(n\): factor the difference of squares and use \(Kp^2=o(\sqrt{D'})\). Also \(p\nmid x\). In particular \(D'\) cannot be a square in this range, since then the distance from the reduced fraction \(x/p\) to the integer square root would be at least \(1/p\). By Legendre's continued-fraction criterion, \(x/p\) is a convergent of \(\sqrt{D'}\) **whether or not** \(p^2\mid N+\epsilon\). The square condition still demands \(r=0\), or equivalently the exact norm \(-\epsilon K\). Convergent membership by itself supplies no isolated-prime exclusion in this range.
