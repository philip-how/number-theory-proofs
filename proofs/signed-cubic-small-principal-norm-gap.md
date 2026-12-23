# Small principal-norm gap in the actual signed cubic fields

**Scope.** An elementary norm and ideal-class-order bound when the actual shifted power is cube-free. It applies to an isolated square owner, but does not exclude that owner.

Let $F=2^N$, $S=F+3s$ with $s=\pm1$, and assume $S>0$ is cube-free. Put
$$
u=3\lceil N/3\rceil-N,\quad q=2^{\lceil N/3\rceil},\quad
\theta=(2^uS)^{1/3},\quad K=\mathbb Q(\theta),\quad
H=\prod_{p^2\Vert S}p,\quad D=2^{\mathbf1_{u=2}}H.
$$
Thus $\theta^3=q^3+3s2^u$, with $u\in\{0,1,2\}$ and $q^3=2^u F$. The maximal integral basis is
$$
1,\quad\theta,\quad\theta^2/D.
$$
Indeed at 3 the polynomial shifted by $q$ is Eisenstein, so $\theta-q$ is a local uniformizer. At 2 the rescaled unit polynomial for $u=0$ is separable; for $u=1$ the polynomial is Eisenstein; and for $u=2$ the square of the radical divided by 2 is an Eisenstein generator, giving the basis $1,\theta,\theta^2/2$. At each odd prime $p\mid S$, exact exponent one is Eisenstein, and exact exponent two has basis $1,\theta,\theta^2/p$ by the same local uniformizer argument. All other primes are away from the polynomial discriminant. These local bases prove the global basis.

There is an absolute effective constant $c>0$ with the following property for all sufficiently large $N$. For a nonzero algebraic integer $\alpha\in\mathcal O_K$, put $M=|\operatorname{Norm}_{K/\mathbb Q}\alpha|$. If $3\nmid M$ and
$$
M<c\min(q^2,\ F/D^2,\ q^4/D^3),
$$
then $\alpha$ is a rational integer times a unit. In particular, if $D\le F^{1/6}$, the simpler bound $M<cF^{2/3}$ suffices (decreasing the same absolute constant if necessary).

Only the existence of the explicit signed cubic unit is needed here; no claim about its primitivity or ineffective threshold is used.

## Proof

Write $t=\theta/q$, and use the unit
$$
\delta=\frac{F}{3s}(t-1)^3=1+sF(t-t^2).
$$
Its integrality, norm one and positivity follow as in the [signed cubic structures theorem](signed-plus-minus-three-cubic-sextic-structures.md). The real root $t$ satisfies $t=1+s/F+O(F^{-2})$, so $\delta=(1+O(F^{-1}))/(3F^2)$. In particular, for all sufficiently large $F$, $0<\delta<1$ and $\delta^{-1}<4F^2$.

Let $A$ denote the absolute value of the real image of $\alpha$ and $B$ the modulus of either complex image; $AB^2=M$. Multiplication by a suitable integer power of the unit $\delta$ permits choosing $A$ in the half-open interval
$$
C M D^2/F^2\ \le A< C M D^2/(F^2\delta),
$$
where $C$ is a sufficiently large absolute constant fixed below. This does not change $M$.

Write the resulting integer as $\alpha=P(\theta)$, where
$$
P(X)=a+bX+(h/D)X^2,\qquad a,b,h\in\mathbb Z.
$$
Let $\zeta=e^{2\pi i/3}$. The inverse discrete Fourier formulas, applied to $P(\theta),P(\theta\zeta),P(\theta\zeta^2)$, give
$$
|a|,\ |b|\theta,\ |h|\theta^2/D\ \le (A+2B)/3.
$$
Also $|q-\theta|\le C_0 q/F$ for an absolute $C_0$. Consequently
$$
|P(q\zeta^j)-P(\theta\zeta^j)|
 \le C_1(A+B)/F\qquad (j=0,1,2)
$$
with an absolute $C_1$, by estimating the linear and quadratic terms using the preceding inequalities. All absolute constants below are independent of $N$, $s$, $M$, and $D$.

Choose $C$ sufficiently large compared with $C_1^2$. If $A<1/(4D)$, then the lower bound on $A$ gives $B\le F/(\sqrt C D)$, whence
$$
|P(q)|\le A+C_1(A+B)/F<1/D
$$
for all large $F$. Since $DP(q)$ is an integer, $P(q)=0$. The integer polynomial $DP(X)$ is divisible by $X-q$ in $\mathbb Z[X]$. Hence the integral element $D\alpha$ has norm divisible by the norm of $\theta-q$, of absolute value $3\cdot2^u$. This contradicts $3\nmid D^3M$, since $3\nmid D$.

It remains to consider $A\ge1/(4D)$. Our balancing interval gives
$$
 A<4CM D^2,\qquad B\le2\sqrt{MD}.
$$
Let $c>0$ be sufficiently small, depending on the fixed constants above, and assume the displayed norm hypothesis.

If $h\ne0$, the coefficient inequality forces $A+2B\ge 3\theta^2/D$. The bound $M<cq^4/D^3$ gives $B\le2\sqrt c\,q^2/D$. Since $\theta/q\to1$, it follows that
$$
 A\gg q^2/D,\qquad B\ll\sqrt{MD/q^2}.
$$
In particular $B\ll\sqrt c\,q/D$. By the approximation estimate and the upper bound for $A$, together with $B\le2\sqrt{MD}$, the error in $P(q\zeta)$ is both less than a small fixed constant and less than a small fixed multiple of $q/D$. To see the uniformity explicitly: the $A/F$ term is at most $4C c$ by $M<cF/D^2$, and at most $4C c(q^4/(FD))\le16C c\,q/D$ by $M<cq^4/D^3$. The $B/F$ term is no larger than a fixed multiple of $\sqrt c\,q/(DF)$ by the improved bound on $B$, and is also small in absolute value because $q/F\to0$.

Now
$$
\operatorname{Im}P(q\zeta)=\frac{\sqrt3\,q}{2D}(Db-hq).
$$
The size of this imaginary part is at most $B$ plus the preceding error, strictly less than $\sqrt3 q/(2D)$ when $c$ is small. Thus $Db=hq$. Since $H$ is odd and $q$ a power of two, this implies $H\mid h$. In particular $|h/D|\ge1/2$ because $h\ne0$. Using the coefficient inequality again gives $A+2B\gg q^2$. The preceding bound $B\ll\sqrt c\,q/D\ll q$ yields $A\gg q^2$, so $B\ll\sqrt M/q\ll\sqrt c$. Therefore $|P(q\zeta)|<1$, using the absolute error bound. But its imaginary part vanishes, and its real part is the integer
$$
a-hq^2/D=a-bq.
$$
It must be zero. We have proved $P(q\zeta)=0$; equivalently $P$ is a rational multiple of $X^2+qX+q^2$. Then $DP$ is divisible by this monic integer polynomial in $\mathbb Z[X]$ (the quotient here is constant). The norm of $\theta^2+q\theta+q^2$ has absolute value $(3\cdot2^u)^2$, since $(\theta-q)(\theta^2+q\theta+q^2)=3s2^u$. Again $3\mid D^3M$, a contradiction.

Hence $h=0$ and $\alpha=a+b\theta$. Suppose $b\ne0$. The norm identity is
$$
\operatorname{Norm}\alpha=a^3+b^3(q^3+3s2^u).
$$
If $a+bq=0$, this norm is divisible by 3. Otherwise the factorization of the sum of two cubes and completion of the square show
$$
|a^3+b^3q^3|
=|a+bq|(a^2-abq+b^2q^2)\ge\tfrac34 b^2q^2.
$$
The coefficient bound and the estimates on $A,B$ give
$$
|b|\ll M D^2/q+\sqrt{MD}/q.
$$
The first term is $\ll cq^2$ since $MD^2<cF\le cq^3$; the second term is also $o(q^2)$ uniformly: $M<cq^4/D^3$ implies $\sqrt{MD}/q<\sqrt c\,q/D\le\sqrt c\,q$. Thus, after fixing $c$ small enough, $|3s2^u b^3|\le\tfrac14 b^2 q^2$. It follows $M\ge\tfrac12 b^2q^2\ge q^2/2$, contradicting $M<cq^2$. This proves $b=0$, and the balanced element is the integer $a$. Undoing the unit multiplication proves the theorem.

## Ideal class consequences

At any rational prime $\ell\ne3$ with a degree-one prime ideal $\mathfrak l$ and at least one other prime ideal above $\ell$, no positive power $\mathfrak l^k$ is generated by an integer. Indeed any rational generator has equal valuation ratios at *all* primes above $\ell$, while $\mathfrak l^k$ is supported at only one. If $\mathfrak l^k$ is principal it has generator in $\mathcal O_K$ of norm magnitude $\ell^k$. Thus
$$
\operatorname{ord}([\mathfrak l])\log\ell
 \ge\log\min(q^2,F/D^2,q^4/D^3)-O(1).
$$
For $3\mid N$ the prime 2 has splitting type $(1,2)$, because $\theta^3\equiv1\pmod2$ and the separable polynomial is $(X-1)(X^2+X+1)$ over $\mathbb F_2$. If $H\le F^{1/6}$ (including polynomial-height single square owners), the unique degree-one ideal above 2 therefore satisfies
$$
\operatorname{ord}([\mathfrak2_1])\ge\tfrac23N-O(1).
$$
The same order modulo the subgroup generated by the totally ramified prime classes is at least one third of this lower bound, since that subgroup has exponent dividing 3. No fundamental-unit assumption is required.

Finally it follows that for distinct unramified primes $\ell_1,\ell_2\equiv2\pmod3$ below $Y$, their degree-one prime ideals have different classes whenever $Y^3<c\min(q^2,F/D^2,q^4/D^3)$ and $\ell_i\ne3$. If their classes coincided, $\mathfrak l_1(\ell_2\mathcal O_K)/\mathfrak l_2$ would be principal and integral of norm $\ell_1\ell_2^2$, but could not be generated by a rational integer. The splitting type $(1,2)$ here follows from the fact that cubing is a permutation of $\mathbb F_\ell^\times$ if $\ell\equiv2\pmod3$ and the prime is unramified. This gives an elementary inventory of distinct ideal classes.

These are restrictions on the actual maximal order and its ideal classes when repeated factors occur. In particular they give no contradiction to the existence of one exact square divisor.

## Sharp minimum and complete low-norm shapes for small repeated-factor product

Assume along the rows considered that $D=o(F^{1/6})$, and write $\kappa=2^{\mathbf1_{u=2}}$ and $C_*=3s2^u$. For every fixed constant $L>0$, all nonzero algebraic integers of norm magnitude $M\le Lq^2$ coprime to 3, for sufficiently large rows, are unit-equivalent to one of:

1. A rational integer.
2. $d+b(\theta-q)$, where $b,d$ are bounded nonzero integers.
3. $d+c(\theta^2+q\theta+q^2)$, where $c\in\kappa^{-1}\mathbb Z\setminus\{0\}$ and $d\in\mathbb Z\setminus\{0\}$ are bounded.

The bounds depend only on $L$ (and the absolute constants in the proof), not on the row. The word "bounded" is not required for the rational integer in (1). The norm forms in (2) and (3) are respectively
$$
d^3-3bqd^2+3b^2q^2d+b^3C_*,
$$
$$
d^3+3cq^2d^2-3c^2C_*qd+c^3 C_*^2.
$$

Consequently the exact smallest norm magnitude coprime to 3 of an algebraic integer *not* unit-equivalent to a rational integer, for sufficiently large rows in this range, is
$$
\boxed{\frac{3q^2}{\kappa}-\frac{3|C_*|q}{\kappa^2}+s+\frac{C_*^2}{\kappa^3}.}
$$
This is attained by $(\theta^2+q\theta+q^2)/\kappa+s$. In particular the constant in the scale $q^2$ is $3/\kappa$; the exponent in the norm gap cannot be improved in this range. A polynomial-height isolated square owner satisfies the assumed bound on $D$.

To prove the classification, use exactly the balancing interval above, with $M\le Lq^2$. The small-$A$ case once again gives $P(q)=0$, impossible. In the other case, $A\ll_L q^2D^2$ and $B\ll_L q\sqrt D$. The approximation error in passing from the conjugates at $\theta$ to those at $q$ is
$$
O_L(q^2D^2/F+q\sqrt D/F)=o(1)
$$
because $q^3=2^uF$ and $D=o(F^{1/6})=o(\sqrt q)$ (the ratio of $F^{1/6}$ and $\sqrt q$ is bounded above and below).

Suppose $h\ne0$. The coefficient bound implies $A+2B\gg q^2/D$. Since $q\sqrt D=o(q^2/D)$, we get $A\gg q^2/D$ and $B\ll_L\sqrt D$. The imaginary spacing $q/D$ is much larger than $\sqrt D$, so again $Db=hq$. It follows $H\mid h$, and $c=h/D$ is a nonzero multiple of $1/\kappa$. In particular $|c|\ge1/\kappa$, so the coefficient bound now yields $A+2B\gg q^2$, and thus $A\gg q^2$, $B\ll_L1$.

The real part of $P(q\zeta)$ is the integer $d=a-bq$. This is bounded, since $B$ is bounded and the error tends to zero. If $d=0$, the polynomial would be a rational multiple of $X^2+qX+q^2$, and its norm would be divisible by 3 after multiplication by $D$, impossible as before. Hence $|d|\ge1$ and $B=|d|+o(1)\ge1/2$. This gives $A=M/B^2\ll_L q^2$ and thus $c=O_L(1)$ by the coefficient formula. We have obtained shape (3).

If $h=0$, either $b=0$ and the element is rational, or the coefficient bound gives $|b|\ll_L qD^2+\sqrt D=o(q^2)$. In this last case the earlier norm factorization shows $a+bq\ne0$ and
$$
M\ge |a+bq|\,(3b^2q^2/4)-|C_*b^3|.
$$
Since $|b|=o(q^2)$, the correction is $o(b^2q^2)$, implying $b=O_L(1)$ and $d=a+bq=O_L(1)$, with neither zero. This gives shape (2). The two norm formulas follow by expansion; for the quadratic shape, the trace, second elementary symmetric function, and norm of $U=\theta^2+q\theta+q^2=C_*/(\theta-q)$ are respectively $3q^2$, $-3C_*q$, and $C_*^2$.

For the claimed minimum, the proposed element has integral coefficients in the full basis: they are $q^2/\kappa+s$, $q/\kappa$, and $H$. The latter two are coprime, since $q/\kappa$ is a power of two and $H$ is odd. Thus if the element were an integer times a unit, the integer would divide all basis coefficients and hence be $\pm1$. Its norm grows like $3q^2/\kappa$, so it is not a unit. At the unique prime over 3, $\theta$ reduces to $q$ and $U$ reduces to 0; division by $\kappa$ is allowed, and this element reduces to $s\ne0$. Its norm is coprime to 3. In the formula for shape (3), take $c=1/\kappa$, $d=s$; it yields exactly the boxed expression, positive for large rows.

The existence of that element allows using the classification with, for example, $L=4$ for the minimum. Among the bounded possibilities, shape (2) has leading coefficient $3b^2|d|\ge3$ after taking the absolute value of the norm, and shape (3) has leading coefficient $3|c|d^2\ge3/\kappa$. Equality for shape (3) requires $|c|=1/\kappa$, $|d|=1$. Multiplication by $-1$ permits choosing $c=1/\kappa$; the smaller linear-in-$q$ term then occurs at $d=s$, giving the boxed expression. In the case $\kappa=1$, equality in the leading coefficient for shape (2) is also possible at $|b|=|d|=1$; choose $b=1$ up to sign. Its best linear-in-$q$ term is $-3q$, whereas shape (3) at its minimizing signs has linear term $-3|C_*|q$ with $|C_*|\ge3$. Thus it is strictly inferior for large rows. Every unequal leading coefficient is separated by a fixed positive amount, and all coefficient options are bounded, so none of them can improve the minimum. This proves the exact eventual formula.

The threshold in this sharp statement is along any sequence satisfying $D^2/q\to0$; all preceding constants and error estimates are uniform in the row and the two signs.