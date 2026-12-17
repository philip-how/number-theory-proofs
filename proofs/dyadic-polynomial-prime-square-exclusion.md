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

## Uniformity for slowly growing polynomial coefficients

The higher-depth statement for \(p=P(2^k)\) remains uniform for varying monic integral \(P=P_k\) of the same degree \(d\), \(A_0\ne0\), \(\rho=\rho(P)>1\), if the coefficient bound \(M\ge2\) satisfies \(\log M=o(k/(\log k)^2)\). Here \(d,e,c,\varepsilon\) are fixed. Indeed, among monic integral polynomials of fixed degree with all roots of modulus at most \(2\) there are only finitely many coefficient vectors. Thus \(\rho>1\) is bounded away from one in fixed degree, and \(q=O_d(k)\).

For the uniform remainder bound, use the generating series \((I-zC)^{-1}\) for the powers of the companion matrix \(C\) of \(P^e\). The coefficients of its adjugate numerator are \(M^{O_{d,e}(1)}\). The coefficient of degree \(h\) of the inverse determinant is bounded in modulus by \(\binom{h+de-1}{de-1}\rho^h\), by expanding the \(de\) factors \((1-\lambda z)^{-1}\) with multiplicity. Consequently the remainder of \(T^q\) modulo \(P^e\) has coefficients \(O_{d,e}(M^{O_{d,e}(1)}(q+1)^{de}\rho^q)\). All the later fixed-degree reductions and multiplications in the carry ladder also cost at most \(M^{O_{d,e}(1)}=B^{o(1)}\) per step, by ordinary division by a monic polynomial. There are only \(e\) stages, so the original power slack absorbs the losses. Also \(P(B)\asymp B^d\) uniformly.

The final logarithmic form is still nonzero, uniformly. For a root \(\lambda\) of maximal modulus we have \(\rho\le1+M\). If \(\Re\lambda\ne0\), the nonzero algebraic integer \(\lambda+\bar\lambda\) has degree at most \(d^2\) and all its conjugates have absolute value at most \(2(1+M)\). Its nonzero norm gives \(|\Re\lambda|\gg_d M^{-d^2}\). Thus the linear term in the expansion of the squared modulus dominates the \(O_{d,e}(M^2/B^2)\) error. If \(\lambda\) is purely imaginary, the positive quadratic term dominates as before. The degree of \(\rho\) is bounded by \(2d^2\) and its logarithmic height by \(O_d(\log M)\). Matveev now gives a lower bound \(\exp(-O_{d,e,c}(\log M(\log k)^2))=\exp(-o(k))\), contradicting the upper bound \(O_{d,e}(M/B)\).

## The cyclotomic edge case

If \(P=\Phi_h\) is cyclotomic of degree \(d\ge2\), the fixed-shift conclusion for large factors is simpler and can be stronger. Take \(p\mid\Phi_h(B)\) with \(p\gg B^{d-1+\sigma}\), \(0<\sigma\le1\). Then \(2^{hk}\equiv1\bmod p\), so to test mere divisibility by \(p\) reduce \(n\bmod hk\). In this finite block range the ordinary or signed remainder uses only a bounded set of indices \(q\), and each \(R_q\) is a fixed polynomial of degree at most \(d-1\).

If the ordinary remainder \(r\le \sigma k/2\), the integer \(2^r R_q(B)+c\) is \(o(p)\) and hence must vanish for a hit. Otherwise use negative remainder; \(R_{q+1}(B)+c2^{k-r}=o(p)\) and must vanish. In either case a nonconstant remainder grows at least as fast as \(B\), so cannot satisfy the equality (in negative remainder \(2^{k-r}\le B^{1-\sigma/2}\)). A constant remainder must be \(1\) or \(-1\), by evaluating at a complex root of unity. Hence no odd prime divisor \(p\) from this range can divide **any** \(2^n+c\) unless \(|c|\) is a power of two.

In the latter case, write \(c=\pm2^a\). For sufficiently large \(k\) the prime \(p\) is ordinary: \(p^2>\Phi_h(B)\), and \(p\) divides none of the other factors \(\Phi_j(B)\), \(j\mid h,\ j\ne h\), since any common prime divides the fixed nonzero resultant of the two cyclotomic polynomials. Thus \(p\) occurs exactly once in \(2^{hk}-1\), excluding the Wieferich condition by order lifting. Modulo \(p^2\) the order of \(2\) therefore contains a factor of \(p\). A square hit for either sign forces \(p\mid n-a\), so outside the zero row \(n=a,c=-2^a\) (or the harmless row \(n=a,c=2^a\)) one has \(|n-a|\ge p\). This gives an exponential cutoff in \(k\) for these particular shifts.

## Depth growing with the block length, for a fixed polynomial

For fixed \(P\) the higher-depth result holds uniformly for \(2\le e\le C_{P,c,\varepsilon} k/\log k\), for a sufficiently small positive constant. This concerns \(p=P(2^k)\) prime.

Here are the uniform bounds on the preceding proof. In \(\mathbb Q[T]/P^m\) use blocks \(\sum_{i<m}P^i L_i\), where \(\deg L_i<d\), with norm the sum of the absolute coefficients in all the \(L_i\). Truncating modulo \(P^{m-1}\) is a contraction; multiplication by \(T\) has norm at most a constant \(C_P\), independent of \(m\), because multiplying a block by \(T\) passes only a constant to the next block. Thus the inverse of multiplication by \(T-B\) has norm at most \(1/(B-C_P)\) by its convergent Neumann series. The actual integral quotient used at each step represents this inverse modulo \(P^m\). Its degree is less than \(dm\), so it is precisely the indicated block representative.

To bound the initial remainder, in this block basis multiplication by \(T\) has the companion matrix of \(P\) down the diagonal and a fixed bounded block connecting adjacent positions. On the complex circle \(|z|=\rho(1+1/(q+1))\), the inverse of \(z\) minus a diagonal block has norm \(O_P((q+1)^d)\), by the adjugate formula and \(\prod_\lambda|z-\lambda|\gg_P(q+1)^{-d}\). The strictly block-shifting part is nilpotent, so the full resolvent is bounded by the finite Neumann expansion through at most \(m\) factors. Cauchy's formula for the \(q\)-th power gives a bound \(\rho^q\exp(O_P(m\log(q+2)))\). In particular this bounds the block norm of the remainder of \(T^q\) modulo \(P^e\).

With the same choice of signed remainder, the first bound on \(\|U_0\|\) is \((w\rho^q\exp(O_P(e\log(q+2)))+|c|u)/(B-C_P)\). The following stages satisfy
\[
  \|U_j\|\le
  \frac{j C_P\|U_{j-1}\|+(q)_j|c|u}{B-C_P}.
\]
Here \(q=O_P(e k)\), and \((q)_j\le(q+e)^e\). Unrolling the inequality therefore bounds \(\|U_{e-1}\|\) by
\[
 \left(\frac{w\rho^q}{B^e}+\frac{u}{B}\right)\exp(O_{P,c}(e\log k)),
\]
which tends to zero under the indicated depth and exponent restrictions: the fixed power slack absorbs the exponential factor on choosing \(C_{P,c,\varepsilon}\) small enough. Its integral block coefficients must vanish.

Finally in the normalized polynomial \(H(x)\) of (6), the absolute coefficient of \(x^a\) is at most \(\sum_{j\le a}\binom{m-j}{a-j}=\binom{m+1}{a}\). Thus \(H(\lambda/B)=1-A\lambda/B+O_P(e^2/B^2)\), with \(m\le A\le m+1\). If there are two different root moduli, the ratio of the two right sides of (6) after removing the common leading term is \(1+O_P(e/B)\) in absolute value; the ratio of the two left sides is bounded away from one. For two distinct real roots of equal modulus, they are \(\lambda,-\lambda\): both \(H\)-values are positive for large \(B\), but differ by \(-2A\lambda/B+O_P(e^2/B^2)\). Their ratio cannot be the required \((-1)^{q+m}\).

If \(\lambda\) is nonreal, use its conjugate and put \(\omega=\lambda/\bar\lambda\). Exact (6) implies \(\omega^{q+m}=H(\lambda/B)/\overline{H(\lambda/B)}=1+O_P(e/B)\). If \(\omega\) is not a root of unity, the fixed two-logarithm bound for \(N\log\omega-2j\log(-1)\), where \(N=q+m\) and \(j=O(N)\) is chosen to reach the principal argument, gives \(|\omega^N-1|\gg_P N^{-O_P(1)}\) by Matveev. This is incompatible with \(O_P(e/B)\). If \(\omega\) is a root of unity, its finite set of values forces the ratio to be exactly one for large \(B\), yet \(\Im H(\lambda/B)=-A\Im\lambda/B+O_P(e^2/B^2)\ne0\). These cases exhaust polynomials with at least two distinct roots. A monic degree-\(d\) polynomial with a unique root must be \((T-a)^d\) with \(a\) an integer, and cannot give a prime value for large \(B\) when \(d\ge2\). This proves the uniform growing-depth result without a logarithmic-height loss from the binomial coefficient in (6).

## Passing the coefficient \(e\) for odd constant term

If \(P(0)\) is odd and \(e\) is fixed, then for \(p=P(B)\) prime there is a fixed \(\eta=\eta(P,c,e)>0\) such that the pointwise cutoff improves to
\[
 1\le n\le (e+\eta)\frac{k^2}{\log_2\rho}.
\]
The earlier proof covers the range below \((e-\tfrac12)k^2/\log_2\rho\). In the remaining range \(q\asymp_{P,e} k\).

Run the same carry recurrence without forcing its final polynomial \(U_m\) to vanish, where \(m=e-1\). The block-norm bound gives
\[
 \|U_m\|\ll_{P,c,e} k^{O_{P,e}(1)}(w B^\eta+u/B).
\]
At a root \(\lambda\) of modulus \(\rho\), the exact, not-yet-vanished version of (6) is
\[
 (\lambda-B)^e U_m(\lambda)
 =m!\left[w\lambda^{q+m}
    +c u\sum_{j=0}^m\binom{q+j-1}{j}\lambda^{m-j}(\lambda-B)^j\right]. \tag{7}
\]
As \(\lambda\) is a 2-adic unit at every place above \(2\) (its monic minimal polynomial has odd constant term), reduce (7) modulo \(B\) and divide by \(\lambda^m\) in \(\mathcal O_K/B\mathcal O_K\), with \(K=\mathbb Q(\lambda)\). This gives
\[
 m!\,w\lambda^q\equiv \lambda U_m(\lambda)
         -m!\,c u\binom{q+m}{m}\pmod{B\mathcal O_K}.
\]
The right side belongs to \(w\mathcal O_K\) since \(w\) divides \(B\). Divide it by \(m! w\) to define \(C\in (1/m!)\mathcal O_K\). At a fixed place above \(2\), with \(v_2(2)=1\),
\[
 v_2(\lambda^q-C)\ge k-v_2(w)-v_2(m!).
\]
Use ordinary remainder if \(r\le(1-\delta)k\), and negative remainder otherwise, with small fixed \(\delta>0\). In the first case \(h(C)\le\eta k\log2+O_{P,c,e}(\log k)\) by the bound on \(U_m\) after division by \(w\); in the second \(h(C)\le\max(\eta,\delta)k\log2+O_{P,c,e}(\log k)\). These are bounds for every archimedean conjugate, and the fixed denominator adds only a bounded finite-place contribution. The displayed valuation tends to infinity, so \(C\) is a nonzero local unit. Furthermore \(h(\lambda^q)=q h(\lambda)\ge q\log\rho/[K:\mathbb Q]\gg_{P,e}k\); \(\delta,\eta\) can be chosen to make this strictly larger than \(h(C)\).

If \(\lambda,C\) are multiplicatively independent, [Bennett–Bugeaud, Theorem 2.1](https://personal.math.ubc.ca/~bennett/BeBu.pdf#page=4), in the fixed field and at the chosen place above \(2\), gives for \(H\ge\max(h(C),\log 2)\)
\[
 v_2(\lambda^q-C)
 \ll_{P} H\left(1+\log^+\left(\frac qH+O_P(1)\right)\right)^2 .
\]
Choose \(\delta\) small enough that \(H=2\delta k\) makes this less than \(k/2\) in the negative remainder, taking \(\eta<\delta\). Then choose \(\eta\) small enough that \(H=2\eta k\) makes it less than \(\delta k/2\) in the ordinary remainder. Both contradict the required lower valuation.

In the dependent case, all finite valuations of \(C\) outside the fixed support of \(\lambda\) are zero, by dependence and because \(\lambda\) is not a root of unity. Both numbers are in the \(S\)-unit group of a fixed number field for a fixed \(S\); modulo its finite torsion, the rational line through the class of \(\lambda\) has a generator represented by a fixed \(\mu\in K^\times\). Write \(\lambda=\zeta\mu^A\), \(C=\zeta'\mu^D\). Here \(A\) is fixed, \(D=O(k)\), and \(qA-D\ne0\) by the height comparison. The generator \(\mu\) is a local unit. Take a fixed power \(b\) killing the torsion and putting \(\mu^b\) in the 2-adic principal units of depth greater than one. Then
\[
 v_2(\lambda^q-C)\le v_2((\lambda^q/C)^b-1)
 =v_2(\mu^b-1)+v_2(qA-D)=O_P(\log k)
\]
by the local lifting-the-exponent identity. This also contradicts the required lower valuation. Thus the coefficient \(e\) is passed for every such fixed \(P\).

As a check on the exact carry normalization in (7), a direct integer-polynomial scan verified it on 6,004 constructed modular hits, using both signed remainders, \(2\le e\le5\), and five test polynomials at their small prime values. The asymptotic argument does not rely on the scan.

## Prime factors within a small power of the polynomial value

The last result extends to the following genuine prime-factor range. For any fixed \(P,c,e\) as in the first theorem, **even if \(P(0)\) is even**, there are fixed \(\eta,\theta>0\) such that \(p\mid P(B)\), \(p\ge B^{d-\theta}\), implies \(p^e\nmid 2^n+c\) on every nonzero row
\[
 1\le n\le(e+\eta)\frac{k^2}{\log_2\rho}.
\]
Here \(\theta\) can be quite small. The proof is included to make the role of the prime-factor cofactor explicit.

Put \(l=P(B)/p\), so \(l\ll B^\theta\), and apply the ladder to \(l^e(wT^q+c u)\): its value at \(B\) is divisible by \(P(B)^e\) at a hit. Every step of the ladder works with divisor \(P(B)\), not \(p\); its proof only uses the exact divisibility at \(B\). Thus the carry bound is
\[
 \|U_m\|\ll_{P,c,e} k^{O_{P,e}(1)}l^e\big(w\rho^q/B^e+u/B\big),
\]
and the right side of (7) is multiplied by \(l^e\). For \(n\le(e-\tfrac12)k^2/\log_2\rho\), take \(\theta\) small enough compared to the fixed power slack, then choose the same signed remainder as above. The bound again forces \(U_m=0\), and \(l^e\) cancels in the Matveev contradiction. Therefore assume \(q\asymp_{P,e} k\) in what follows. Since \(p>B^{d-1}\) by a fixed power, \(P\) must be irreducible over \(\mathbb Q\) for a putative arbitrarily large \(B\): otherwise every proper nonconstant integral factor has value \(O_P(B^{d-1})\).

Take \(\lambda\) at an embedding of maximal complex modulus and \(K=\mathbb Q(\lambda)\). Fix a positive integer \(D_0\) with \(D_0/\lambda^m\in\mathcal O_K\). Reduction of the scaled (7) modulo \(B\), followed by multiplication by \(D_0/\lambda^m\), gives
\[
 D_0 m! l^e w\lambda^q
 \equiv D_0\big(\lambda U_m(\lambda)-m! l^e c u\binom{q+m}{m}\big)
     \pmod{B\mathcal O_K}.
\]
Set \(C=(\lambda U_m(\lambda)-m! l^e c u\binom{q+m}{m})/(m! l^e w)\). The congruence shows \(C^\ast=D_0 m! l^e C\in\mathcal O_K\). At every 2-adic place,
\[
 v_2(\lambda^q-C)\ge k-v_2(w)-O_{P,e}(1),
\]
because \(v_2(l)=v_2(P(B))=v_2(P(0))\) for large \(k\). The archimedean log-size bound on every conjugate of \(C\) is \(\eta k\log 2+O(\log k)\) in the ordinary remainder, and \(\max(\eta,\delta)k\log2+O(\log k)\) in the negative remainder \(s<\delta k\). The extra finite-place height is at most \(e\log l+O_{P,e}(1)\).

If there is any place of \(K\) above 2 where \(\lambda\) is a unit, use that place for the same two-logarithm and dependence argument. Choose \(\delta\) first, then \(\eta,e\theta\) sufficiently small; their contributions to the height have exactly the same effect as in the full-prime proof.

Otherwise \(v_2(\lambda)\ge\alpha>0\) at every place above 2 for a fixed \(\alpha\). If \(C^\ast\ne0\), it has valuation at least \(\min(q\alpha,k-v_2(w)-O(1))\) at all these places. Hence division by the corresponding rational power of two, rounded down to an integer exponent, leaves an algebraic integer. Choose \(\delta\) below the fixed lower bound on \(q\alpha/k\). In the ordinary remainder the exponent is at least \(\delta k-O(1)\), while the log of each archimedean absolute value, in base two, is at most \((\eta+e\theta)k+O(\log k)\). In the negative remainder the valuation exponent is at least \(\min(q\alpha,k-O(1))\), and the archimedean bound is \((\max(\eta,\delta)+e\theta)k+O(\log k)\). The parameters can be chosen so in both cases the resulting nonzero algebraic integer has every complex conjugate of absolute value less than one, contrary to its integral norm.

Finally if \(C=0\), the exact scaled (7) gives, with \(Z=\lambda-B\), \(b_j=\binom{q+j-1}{j}\), \(b=\binom{q+m}{m}\), and \(S=\sum_{j=0}^m b_j\lambda^{m-j}Z^j\),
\[
 w\lambda^{q+e}=c u\left(bZ^e-\lambda S\right).
\]
Normalize the bracket by \(b(-B)^e\) and set \(x=\lambda/B\). With \(R=b_m/b\le1\), \(R'=b_{m-1}/b\ge0\), its expansion begins
\[
 1-(e-R)x+\left(\binom e2-(e-1)R-R'\right)x^2+O_{P,e}(B^{-3}).
\]
The nonzero real-part case gives a nonzero linear term in its squared modulus. In the purely imaginary case the quadratic coefficient in the squared modulus is \(e-2R+R^2+2R'\ge e-1>0\). Thus its modulus is \(1+O(1/B)\) but differs from one, giving a nonzero real Matveev form in \(\log\rho,\log2,\log(|c|b)\) with the earlier contradiction. This completes the prime-factor proof for all parities of the constant coefficient.
