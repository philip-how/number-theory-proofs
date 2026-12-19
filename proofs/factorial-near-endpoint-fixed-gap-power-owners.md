# No near-endpoint shared high-power owner at a fixed gap

Fix an integer \(h\ge3\), a nonzero integer shift \(c\), and \(\eta>0\). For all sufficiently large \(s\), no prime \(p\ge\eta s^2\) can satisfy
\[
p^{h-1}\mid (p-1-s)!+c,\qquad
p^{h-1}\mid (p-1-s-h)!+c .
\]
The indices are nonnegative once \(s\) is large in the stated range. In particular for \(h=3\) this excludes the same actual prime square on two rows three apart with the indicated near-endpoint geometry. No condition on the rows' parity is imposed. This is a shared-owner exclusion, not a bound on isolated prime squares.

## A bounded integer from the two lifts

For large \(p\) the two congruences give
\[
p^{h-1}\mid H(p),\qquad H(t)=\prod_{i=1}^h(s+i-t)-(-1)^h .
\]
By the [formal division lemma](factorial-endpoint-formal-division.md#a-common-divisibility-constraint) applied to just this prime, the coefficients of \(H(t)/(p-t)\) through degree \(h-2\) are integral. For odd \(h\) the constant of \(H\) differs only by sign from the correction used in that note; the divisibility induction does not depend on the sign.

Let \(E_j\) be the elementary symmetric sum of order \(j\) in the \(s+i\). Set \(j=h-2\) and \(k=(-1)^j[t^j]H(t)/(p-t)\). Then \(k\) is an integer and
\[
kp=E_2-E_3/p+E_4/p^2-\cdots+(-1)^{h-2}E_h/p^{h-2}-1/p^{h-2}.
\tag{1}
\]
As \(p\ge\eta s^2\), the first term dominates, so \(k>0\) and \(k\) stays in a fixed finite set. If there were solutions with arbitrarily large \(s\), pass to a sequence with \(k\) fixed.

## An impossible quadratic branch

Put \(x=s+(h+1)/2\), \(A=\binom h2\), \(B=\binom h3\), \(C=\binom h4\), \(D=\binom h5\) (zero if the lower index exceeds \(h\)), and \(V=h(h^2-1)/12\). By symmetry of the centered factors the first four terms of (1) use
\[
E_2=Ax^2-V/2,\quad E_3=Bx^3-(h-2)Vx/2,\quad
E_4=Cx^4+O_h(x^2),\quad E_5=Dx^5+O_h(x^3)
\]
whenever these sums exist, with all nonexistent terms omitted. The other terms in (1) contribute \(O_h(x^{-2})\) once \(p\asymp x^2\).

Equation (1), successively at orders \(x^2,x,1\), gives \(p=T x^2+U x+W+O_h(x^{-1})\), with rational
\[
T=A/k,\qquad U=-B/A,\qquad
W=\big(-V/2+(BU+C)/T^2\big)/k .
\]
For fixed \(h,k\), the displayed quadratic in \(x\in\frac12\mathbb Z\) lies on a rational lattice of fixed denominator. The error tends to zero and \(p\) is integral, so for sufficiently large solutions \(p\) must equal this quadratic exactly. Inserting that equality back into (1), the coefficient of \(x^{-1}\) must vanish. It is
\[
\frac{V(h-2)}{3T}+\frac{-2 B^3/A^2+3BC/A-D}{T^3}
=\frac{V(h-2)}{3T}
-\frac{A(h-2)(2h-1)(h+1)}{270T^3}.
\]
In particular \(T^2=(2h-1)/15\), or \(k^2=15A^2/(2h-1)\).

Because \(2h-1\) is coprime to \(A=h(h-1)/2\), it must divide 15. For \(h\ge3\), the only cases are \(h=3,8\). At \(h=3\) the equation is \(k^2=27\), impossible. At \(h=8\) it forces \(k=28\) and the quadratic above gives \(p=s^2+7s+9\). Multiply (1) by \(p^{h-2}\) and substitute this polynomial for \(p\). Infinitely many solutions would give a polynomial identity in \(s\), so \(s^2+7s+9\) would divide \(\prod_{i=1}^8(s+i)-1\). In fact, use the pairs \((1,6),(2,5),(3,4),(7,8)\): modulo the quadratic their products are \(-3,1,3,8s+47\), giving remainder \(-72s-424\). Thus there is no identity, and this final case also has only finitely many solutions.

The argument permits no conclusion for depth two at gaps above three, or for a single owner with no second contact.
