# Second-digit exclusion at primes from polynomial block relations

*AI-assisted proof note, December 2026. This controls primes from a specified polynomial relation, not generic high square divisors or fixed-shift squarefree infinitude.*

Let \(P(T)=T^d-\sum_{j<d}A_jT^j\) be any fixed monic integral polynomial, \(d\ge2\), \(A_0\ne0\), and let \(\rho>1\) be its largest root modulus. No simplicity, sign, or nondegeneracy condition on the roots is needed. Let \(B=2^k\) and let \(p\mid P(B)\) be prime, with \(p\gg B^{d-1+\sigma}\) for a fixed \(0<\sigma\le1\) and a fixed positive implied constant. Fix \(c\ne0\), and omit any zero row \(2^n+c=0\).

For each fixed \(\varepsilon>0\) and all sufficiently large \(k\), \(p^2\nmid 2^n+c\) for
\[
 1\le n\le (\kappa-\varepsilon)\frac{k^2}{\log_2\rho},
 \qquad
 \kappa=
 \begin{cases}
 2\sigma,&d\ge3,\ \text{or }d=2,\ \sigma\ge1/2,\\
 4\sigma-1,&d=2,\ 1/3<\sigma<1/2 .
 \end{cases}
\]
In particular, if \(p=P(2^k)\) is prime, \(\sigma=1\) gives the coefficient \(2-\varepsilon\) in every degree. For \(P(T)=T^2-T-1\), these primes are already at distance of order \(\sqrt p\) from a power of two. The earlier [first-digit method](dyadic-sparse-exponential-divisors.md) similarly gives effective but shorter block-grid ranges.

## Derivative marker

Let \(l=P(B)/p>0\), so \(l\ll B^{1-\sigma}\). Let \(R_q\) be the remainder of \(T^q\) modulo \(P\); the companion matrix and Jordan form bound every coefficient by \(O_P((q+1)^d\rho^q)\), with no restriction on repeated roots. We use the two representations
\[
 \begin{array}{ll}
 n=qk-s,\ 0\le s<k:& (w,u)=(1,2^s),\\
 n=qk+r,\ 0\le r<k:& (w,u)=(2^r,1).
 \end{array}
\]
In either case \(wB^q+c u=u(2^n+c)\). Write the polynomial division \(wT^q+c u=P Q+R\) with \(R=wR_q+c u\). Define
\[
 G(T)=TP'(T)-dP(T)=\sum_{j<d}(d-j)A_jT^j,\quad
 \Delta_q(T)=(d-1)R_q(T)-TR'_q(T).
\]
Here \(\deg \Delta_q\le d-2\).

For a square hit, \(J=R(B)/p\) is an integer and \(lQ(B)\equiv-J\pmod p\). Differentiate the polynomial identity before specializing, then multiply by \(lB\). Its left side is \(lqwB^q\equiv-lq c u\pmod p\), and its right side is \(-BP'(B)J+lBR'(B)\) modulo \(p\). Substituting \(R(B)\equiv0\pmod p\) yields the second-digit marker
\[
 G(B)J+l w\Delta_q(B)+l(d-1-q)c u\equiv0\pmod p. \tag{1}
\]
The absolute value of its left side divided by \(p\) is
\[
 O_{P,c}\!\left(l^2\!\left(\frac{w(q+1)^d\rho^q}{B^2}
                         +\frac{(q+1)u}{B^d}\right)\right), \tag{2}
\]
using \(|J|\ll_{P,c}l(w(q+1)^d\rho^q/B+u/B^d)\). In all the ranges established below, (2) tends to zero with power slack, and \(l w(q+1)^d\rho^q=O(B^{2-\delta})\), \(l|J|=O(B^{1-\delta})\) for some \(\delta>0\). Hence (1) is an integer equality.

## Removing the carries

First suppose \(J=0\). The exact equality then gives
\[
 wR_q(B)=-c u,\qquad wB R_q'(B)=-q c u .
\]
The polynomial \(l wR_q(T)\) has coefficients \(O(B^{2-\delta})\); its affine remainder modulo \((T-B)^2\) determined by these two values has coefficients \(O(l(q+1)u)=o(B^2)\). If its quotient were nonzero, the coefficient at the least index where the quotient is nonzero would contribute a nonzero multiple of \(B^2\), which cannot be canceled by these coefficients. Thus \(R_q\) is affine. At any root \(\lambda\) of \(P\), the resulting identity is
\[
 w\lambda^q=c u\big((q-1)-q\lambda/B\big). \tag{3}
\]
For \(q=1\), \(R_1=T\) and \(J=0\) forces the excluded zero row. For \(q=0\) we are in the positive remainder with \(n<k\), where any nonzero row has magnitude below \(p^2\).

Now suppose \(J\ne0\). In the negative remainder \(u=2^s\), reduce the exact (1) and \(lR(B)=JP(B)\) modulo \(B\) to obtain \(A_0J\equiv lq c2^s\pmod B\), so \(u\le |A_0J|\). The positive remainder has \(u=1\). Let
\[
 E(T)=lR(T)-JP(T),\qquad U(T)=E(T)/(T-B)\in\mathbb Z[T].
\]
Every coefficient of \(E\) is \(O(B^{2-\delta'})\) for some fixed \(\delta'>0\), using the height bounds above and \(l u\ll B^{2-\sigma}\). Reading the coefficient identity \(E=(T-B)U\) upward from the constant term therefore gives \(U_i=O(B^{1-\delta'})\) for every coefficient. The exact (1) gives \(B E'(B)=-JP(B)-lq c u\). Since \(U(B)=E'(B)\), the polynomial \(TU(T)+JP(T)+lq c u\) vanishes at \(B\). Its top degree terms cancel, every nonconstant coefficient is \(o(B)\), and so is the constant: \(lq u\ll ql|J|=o(B)\) in the negative remainder, and \(lq=o(B)\) with \(u=1\). Reduction modulo \(B\) and induction make each coefficient zero. Substituting in \(E=(T-B)U\) yields
\[
 l\{w T R_q(T)+(q+1)c uT\}=JB P(T)+lq c u B.
\]
At a root \(\lambda\) this reads
\[
 w\lambda^{q+1}=c u\big(q B-(q+1)\lambda\big). \tag{4}
\]

## The final logarithm

Choose a root \(\lambda\) of maximum modulus \(\rho>1\), a fixed positive real algebraic number after taking modulus. If the roots have different moduli, comparing the magnitudes at two such roots already contradicts (3) or (4), since the right sides' ratio is \(1+O_P(1/B)\). Even if all root moduli agree, (3) for \(q\ge2\) gives
\[
 \frac{w\rho^q}{|c|u(q-1)}=1+O_P(1/B).
\]
The ratio cannot be one for sufficiently large \(B\): squaring the exact magnitude on its right would require \(2(q-1)B\Re\lambda=q|\lambda|^2\), impossible whether \(\Re\lambda=0\) or not. Likewise for (4) with \(q\ge1\),
\[
 \frac{w\rho^{q+1}}{|c|u qB}=1+O_P(1/B)
\]
is not exactly one, since equality would give \(2qB\Re\lambda=(q+1)|\lambda|^2\). As \(w,u,B\) are powers of two, each nonzero logarithm is a linear form in \(\log 2,\log\rho\), and the logarithm of the positive integer \(|c|(q-1)\) or \(|c|q\). This last number has height \(O(\log k)\), and all coefficients in the form are \(O(k)\). By [Matveev's bound](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=314&wshow=paper), the form's modulus is at least \(\exp(-O_{P,c}((\log k)^2))\), contradicting \(O_P(2^{-k})\). A zero logarithm can simply be omitted. This proves exclusion whenever the required digit-height margin holds.

## Choice of remainder

For \(d\ge3\) or \(d=2,\sigma>1/2\) use negative remainder. Then \(\rho^q\ll B^{2\sigma-\varepsilon}\), and the second term after multiplying out (2) is \(O(k B^{3-d-2\sigma})=o(1)\). All the needed inequalities hold with power slack.

For \(d=2,\ 1/3<\sigma\le1/2\) suppose \(n\le(4\sigma-1-\varepsilon)k^2/\log_2\rho\) and start with the ordinary remainder \(r\). If \(r\ge(1-2\sigma+\varepsilon/3)k\), take the negative remainder \(s=k-r\). The second term in (2) is then \(O(k B^{-\varepsilon/3})\), and the first has power slack as well. Otherwise take the positive remainder, where \(q\log_2\rho+r\le(2\sigma-2\varepsilon/3)k\), giving the needed bounds again. This includes \(\sigma=1/2\), where \(4\sigma-1=2\sigma\).

This argument does not clear the gap between the signed remainder ranges for degree two at smaller \(\sigma\), nor does it handle primes without an appropriate block relation.

## Higher depths when the polynomial value itself is prime

For every fixed integer \(e\ge2\), if \(p=P(B)\) itself is prime then there is no \(p^e\)-hit on a nonzero row
\[
 1\le n\le(e-\varepsilon)\frac{k^2}{\log_2\rho}
\]
for sufficiently large \(k\). This holds for the same general polynomial, including equal-modulus and repeated roots.

Use the earlier notation \(F=wT^q+c u\) and \(Z=T-B\), but start with the remainder \(V_0\) of \(F\) modulo \(P^e\). Fix a small \(\tau>0\) with \(3\tau<\varepsilon\): if the ordinary remainder \(r\) is at least \(\tau k\), use negative remainder, giving \(u\le B^{1-\tau}\), \(w=1\); otherwise use positive remainder, giving \(w\le B^\tau\), \(u=1\). For \(q=0\) there is no hit by size; hence assume \(q\ge1\). The companion-matrix bound for \(P^e\) shows that the coefficients of \(V_0\) are \(O(B^{e-\delta})\) for a fixed \(\delta>0\) slightly smaller than \(\tau\). Since \(p^e\mid V_0(B)\), put
\[
 U_0(T)=\frac{V_0(T)-[V_0(B)/p^e]P(T)^e}{T-B}.
\]
This is integral. Because \(\deg V_0<de\) and \(p\asymp B^d\), the subtracted multiplier is \(O(B^{e-\delta-1})\), and upward coefficient division by \(T-B\) gives the same bound on the coefficients of \(U_0\).

Put \(\Theta=T\,d/dT-q\), and \((q)_j=q(q+1)\cdots(q+j-1)\). Inductively for \(1\le j\le e-1\), one has the congruence in the rational polynomial ring
\[
 Z[-(\Theta-j+1)U_{j-1}]
 \equiv jT U_{j-1}+(q)_j c u\pmod {P^{e-j}}. \tag{5}
\]
To start, \(Z U_0\equiv F\bmod P^e\); applying \(\Theta\) lowers the modulus exponent by at most one, and \(\Theta F=-q c u\). For the step, let \(V_j\) be the remainder of the right side of (5) modulo \(P^{e-j}\). Evaluating the integral congruence at \(B\) shows \(p^{e-j}\mid V_j(B)\). Define
\[
 U_j(T)=\frac{V_j(T)-[V_j(B)/p^{e-j}]P(T)^{e-j}}{Z}.
\]
Since \(Z\) is invertible modulo \(P^{e-j}\) over \(\mathbb Q\), (5) gives \(U_j\equiv-(\Theta-j+1)U_{j-1}\) there. Apply \(\Theta-j\) to \(ZU_j\equiv jT U_{j-1}+(q)_j c u\), lowering the modulus exponent by one. The product rule makes the differentiated right side congruent to \(-jT U_j-(q)_{j+1}c u\), giving (5) at \(j+1\). The divisibility at \(B\) uses integral polynomials: a monic \(P^{e-j}\) dividing the integral difference over \(\mathbb Q[T]\) also divides it over \(\mathbb Z[T]\).

At each step the degrees involved are bounded in terms of \(P,e\). Taking a remainder modulo the fixed \(P^{e-j}\) costs only a fixed factor in coefficient size. If the coefficients of \(V_j\) are bounded by \(H\), its exact value \(V_j(B)/p^{e-j}\) is \(O(H/B)\), and coefficient division gives \(U_j=O(H/B)\) coefficientwise. The added terms \((q)_jc u\) are \(O(B^{1-\delta})\) with our choice of remainder after reducing \(\delta\) if necessary. By induction the coefficients of \(U_j\) are \(O(B^{e-j-1-\delta})\), so the integral \(U_{e-1}\) is zero.

Evaluate the recurrence at a root \(\lambda\). Then \(Z(\lambda)U_j(\lambda)=j\lambda U_{j-1}(\lambda)+(q)_j c u\). Multiplying by \(Z(\lambda)^j/j!\) and summing the resulting recurrence gives, for \(m=e-1\),
\[
 w\lambda^{q+m}
   =-c u\sum_{j=0}^{m}\binom{q+j-1}{j}\lambda^{m-j}(\lambda-B)^j. \tag{6}
\]
Here the \(j=0\) term includes the \(c u\) contribution of \(Z U_0\). Write \(b_j=\binom{q+j-1}{j}\), \(R_i=b_{m-i}/b_m\) with \(R_i=0\) for \(i>m\), and \(x=\lambda/B\). The sum in (6), divided by \(b_m(-B)^m\), is
\[
 1-Ax+D x^2+O_{P,e}(B^{-3}),\qquad
 A=m+R_1,\quad D=\binom m2+(m-1)R_1+R_2 .
\]
The bounds \(0\le R_2\le R_1\le1\) are uniform for all integers \(q\ge1\). If \(\Re\lambda\ne0\), the squared modulus differs from one at order \(1/B\), since \(A\ge m\). If \(\lambda\) is purely imaginary, it differs at order \(1/B^2\), because
\[
 A^2-2D=m+2R_1+R_1^2-2R_2\ge m>0 .
\]
Thus the normalized modulus is \(1+O(1/B)\) but never exactly one for sufficiently large \(B\). Taking logarithms in (6) at a maximum-modulus root gives a nonzero form in \(\log \rho,\log 2,\log(|c|b_m)\), of size \(O(1/B)\), with the only varying height \(O_e(\log k)\) because \(q=O(k)\). Matveev gives the same contradiction as at depth two. For \(e=2\), the conclusion agrees with the square bound for \(p=P(B)\).
