# Dyadic division fields attached to \(2^n+1\)

*AI-assisted proof note. These formulas detect actual prime multiplicities but do not bound the size of an isolated Wieferich square owner.*

Write \(2^n+1=N=b^2D\) with \(D\) squarefree and \(n\ge5\). Attach the elliptic curve
\[
 E_n:\quad Y^2=X(X-1)(X+2^n).
\]
Its field of 8-torsion has degree 32 for even \(n\) and 64 for odd \(n\). Its root discriminant is exactly
\[
 \operatorname{rd}(\mathbb Q(E_n[8]))
 =\begin{cases}4&n\text{ even},\\8&n\text{ odd}\end{cases}
 D^{3/4}\left(\prod_{p:\,v_p(N)\equiv2\bmod4}p\right)^{1/2}.
\]
Thus it detects the entire \(2\bmod4\) valuation stratum, unlike the squareclass field. The degree itself, however, does not distinguish an even-depth square witness.

## Odd Euler factors and exact 8-division generators

Writing \(T=2^n\), one has \(\Delta=16T^2(1+T)^2\) and \(c_4=16(1+T+T^2)\). At every odd \(p\mid N\) the double root is \(X=1\), the tangent slopes are \(\pm1\), and the reduction is split multiplicative with minimal discriminant valuation \(2h\), \(h=v_p(N)\). Other odd primes have good reduction. By Tate uniformization, odd inertia on \(E_n[2^k]\) has order
\[
 2^{\max(0,k-1-v_2(h))}.
\]
Indeed the maximal unramified extension already supplies the required roots of unity and roots of units, leaving the \(2^k\)-th root of a parameter of valuation \(2h\). This inertia is tame. For \(k=3\) the odd root-discriminant exponents are \(3/4\) for odd \(h\), \(1/2\) for \(h\equiv2\bmod4\), and zero otherwise.

Put \(x=2^{n/2}\), \(a=\sqrt{1-ix}\), \(a'=\sqrt{1+ix}\), with \(aa'=\sqrt N\). Let \(J=\mathbb Q(i)\) when \(n\) is even and \(J=\mathbb Q(\sqrt{-2})\) when \(n\) is odd; in either case \(ix\in J\). Write \(L_0=J(a,a')\), \(F_0=J(\sqrt D)\). By [Yelton, Theorem 1](https://arxiv.org/pdf/1704.06190), choosing cyclic roots \(0,1,-x^2\), the 8-division generators over the 4-division field and \(\zeta_8\) can be taken with squares
\[
 B_1^2=\sqrt N(ix-1),\qquad B_2^2=-x(1+\sqrt N),\qquad
 B_3^2=i(\sqrt N-x).
\]
The identity \((a+ia')^2=2i(\sqrt N-x)\) recovers \(a+ia'\) from \(B_3\), and \((a+ia')(a-ia')=2\) recovers \(a-ia'\). Then \(B_1=i a N^{1/4}\) up to sign. Finally \(B_2/(a+a')\) is a square root of \(-x/2\). For even \(n\) this is already in \(\mathbb Q(\zeta_8)\); for odd \(n\) it adjoins \(2^{1/4}\). Consequently
\[
 \mathbb Q(E_n[8])=
 \begin{cases}
 L_0(\zeta_8,N^{1/4})&n\text{ even},\\
 L_0(\zeta_8,N^{1/4},2^{1/4})&n\text{ odd}.
 \end{cases}
\]
In particular adjoining \(D^{1/4}\) changes the \(N^{1/4}\) generator to \(\sqrt b\); the square part is an explicit radical, not an upper bound derived from the field.

## Degree and discrimination at 2

The field \(L_0/F_0\) is an unramified quadratic. Every odd \(p\mid N\) splits in \(J\); one of the two prime factors of \(p\) divides \(1-ix\), the other does not. At an odd-depth \(p\), passing to \(F_0\) doubles the valuations on that factor, whereas at even depths the valuations were already even. A nontrivial odd-depth \(p\) exists since \(N\) is nonsquare (for odd \(n\), \((\sqrt N-1)(\sqrt N+1)=2^n\) would force \(n=3\)). The differing valuation parities at the two primes of \(J\) show that \(1-ix\) is neither a square nor \(D\) times a square in \(J\). At 2, \(1\pm ix\) are squares in the completion of \(J\) by the logarithm, and \(D\equiv1\pmod8\). Hence \(L_0/F_0\) splits locally at 2.

Put \(F=F_0(\zeta_8)=\mathbb Q(\zeta_8,\sqrt D)\), of degree 8. The local degree of \(F/F_0\) at 2 is 2, while \(L_0/F_0\) splits there, so \(L_0F/F\) is nontrivial. Also \(F(N^{1/4})/F\) ramifies at odd-depth primes, unlike \(L_0F/F\): there the valuation of \(\sqrt N\) is odd. These two quadratic extensions are independent. Their compositum has degree 32, with completion \(\mathbb Q_2(\zeta_8)\) at 2 because \(N\equiv1\bmod32\) is a fourth power in \(\mathbb Q_2\). In the odd case the last radical \(2^{1/4}\) gives another quadratic extension, since it is not in \(\mathbb Q_2(\zeta_8)\). Otherwise its degree-four field would be that biquadratic field, in which the automorphisms sending \(2^{1/4}\) to \(+i2^{1/4}\) and \(-i2^{1/4}\) would both have to negate \(i\) and \(\sqrt2\), impossible.

For the odd local splitting field set \(\alpha=2^{1/4}\) and \(K_1=\mathbb Q_2(\alpha)\). This Eisenstein extension has different exponent 11, normalized by \(v_{K_1}(\alpha)=1\). In \(K_1\), \(y=1+\alpha^2+\alpha^3\) has \(v_{K_1}(y^2+1)=7\). The polynomial for \(\beta=(i-y)/\alpha^3\) is Eisenstein with linear and constant coefficients both of valuation 1; the valuation of its derivative in \(K_1(i)\) is 2. Thus the absolute discriminant exponent of the local degree-eight field is \(2\cdot11+2=24\), giving root discriminant 8. In the even case the local degree-four cyclotomic field has root discriminant 4. This proves the asserted formula.

### The 2-adic division field at further bounded levels

For \(n\ge6\) and \(2\le k\le n-2\), the full local field has the simpler description
\[
 \mathbb Q_2(E_n[2^k])=\mathbb Q_2\bigl(\zeta_{2^k},2^{(2n-8)/2^k}\bigr).
\]
Indeed \(v_2(j)=8-2n<0\) and \(-c_6=64(T-1)(2T+1)(1+T/2)\) has squareclass \(-1\). The twist to the [Tate curve](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=455) is therefore split as soon as \(i\) is adjoined, already available from the Weil pairing. The Tate parameter satisfies \(q=t+744t^2+O(t^3)\), \(t=1/j\), with integral coefficients in the inverse series. Here
\[
 t=2^{2n-8}\frac{(1+T)^2}{(1+T+T^2)^3}.
\]
The normalized unit \(q/2^{2n-8}\) is 1 modulo \(2^n\), so is a \(2^k\)-th power over \(\mathbb Q_2\) for \(k\le n-2\), by logarithm and exponential. Tate uniformization now gives the field formula. Its local factors in this range do not depend on the odd square part of \(N\).

## The unramified axis and the remaining obstruction

The field \(L_0/\mathbb Q\) has dihedral group of order eight: over \(J\) the signs of \(a,a'\) are independent by the odd valuation at one Gaussian factor, and conjugation interchanges them. Its order-four cyclic subgroup fixes \(K=\mathbb Q(\sqrt{-D})\) for even \(n\), and \(K=\mathbb Q(\sqrt{-2D})\) for odd \(n\). The extension \(L_0/K\) is unramified cyclic quartic, by the local checks above and the unramified quadratic \(F_0/K\); at 2 it splits. This is an explicit instance of the classical Rédei construction. The dyadic ideal of \(K\) has exact class order two (there is no element of norm two), so the quartic yields class-number divisibility by 8.

For even \(n\) divisible by 4, every odd \(p\mid N\) is \(1\bmod8\). At each ramified odd prime of \(K\), choose the place where \(1-ix\) is a unit: its residue is 2, a square in this case. Thus every ramified prime splits in the quartic extension, including the dyadic one. By genus theory the quartic Artin map kills the full 2-torsion of size \(2^{\omega(D)}\). In particular \(2^{\omega(D)+2}\) divides the class number and the specific quartic extends to an unramified cyclic octic: on a cyclic-factor decomposition of the class group, a map to \(\mathbb Z/4\) killing the 2-torsion lifts factor by factor to \(\mathbb Z/8\). Even-depth factors give no contrast here: a split prime of \(K\) gives the same residue-2 test and an inert prime is principal.

For odd \(n\ge5\), by contrast, an odd-depth prime \(p\equiv3\bmod8\) always occurs. If the largest prime \(r\mid n\) is greater than 3, use \((2^r+1)/3\equiv3\bmod8\). This layer has primitive primes \(p>r\), all \(1\) or \(3\bmod8\); one in the latter class has odd valuation and keeps parity when raised to the odd multiplier \(n/r\), which is coprime to \(p\). If \(n=3^j\), \(j\ge2\), the same reasoning uses \(\Phi_{2\cdot3^j}(2)/3\equiv3\bmod8\); the prime 3 is removed with exact valuation one by LTE. At that ramified prime the residue 2 is nonsquare, so the specific quartic's Artin map is nontrivial on 2-torsion and **cannot** lift to a cyclic octic containing it. This does not exclude different octic extensions.

These structural tests are not upper bounds for a Wieferich owner. For example, with exactly one repeated prime \(p\) of depth two, the root discriminant is a fixed constant times \(N^{3/4}/p\); a field-discriminant lower bound alone only gives \(p\ll N^{3/4}\), weaker than \(p\le\sqrt N\). The even-depth primes are explicitly read by the division field, but do not contradict its degree, local data at 2, or the unramified axis.
