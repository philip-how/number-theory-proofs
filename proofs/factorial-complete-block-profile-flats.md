# Complete block profiles and flat branches of shifted factorials

*AI-assisted proof note. All estimates here concern exact normalized \(p\)-free block profiles or their flat branches. They do not exclude the generic isolated square divisor of \(n!+c\) at the physical block index zero.*

For \(p\) an odd prime, \(0\le n<p\) and integers \(k\ge0\), put
\[
 F_p(n,k)=(-1)^k\prod_{\substack{1\le j\le n+kp\\p\nmid j}}j .
\]
In particular \(F_p(n,0)=n!\). The **profile of depth \(e\)** of row \(n\) is the function \(k\mapsto F_p(n,k)\bmod p^e\). Call a row flat at depth \(e\) if this profile is constant, equal to \(n!\bmod p^e\). Equality of profiles in this note is unsigned. Unlike a formal jet, these are actual integer values at every block index.

For \(e\ge2\), any \(M\) distinct primes in \([Y,2Y]\), and one interval of at most \(N\le2Y\) physical rows at each prime, write \(r_p\) for the number of rows in any one depth-\(e\) profile selected separately at each prime. Then
\[
 \sum_p r_p\ll M+\frac{(MN)^{3/4}}{[e(e-1)]^{1/4}},
 \qquad
 r_p\ll 1+\frac{N^{2/3}}{e^{1/3}}. \tag{1}
\]
For the number \(t_p\) of **all** flat depth-\(e\) branches in the same windows, irrespective of their (possibly different) factorial residues, one has
\[
 \sum_p t_p\ll M+\frac{(MN)^{3/4}}{[(e-1)(e-2)]^{1/4}}\quad(e\ge3), \tag{2}
\]
and for every \(e\ge2\) the alternate bound
\[
 \sum_p t_p\ll M+\frac{(MN)^{4/5}}{[e(e-1)]^{1/5}}. \tag{3}
\]
Also \(t_p\ll1+N^{2/3}/(e-1)^{1/3}\). All implied constants are absolute. In particular (2) applies to the subset of actual square owners whose block profiles are constant; it does not require one to prescribe a target shift. The earlier [stationary-pair bound](factorial-average-residue-multiplicity-resultants.md) handled depth two with a selected factorial target.

## Discriminant charge for an entire residue disk

Let \(R\in\mathbb Z_p[T]\) be monic and separable, of degree less than \(p\). Suppose
\[
 R(a+pk)\equiv0\bmod p^e\quad(k=0,1,2,\ldots).
\]
Split \(R\) into its Hensel factors indexed by distinct irreducible residual factors. The factor \(B\) reducing to \((T-\bar a)^m\) also vanishes at each \(a+pk\) to depth \(e\), since all other factors there are units. Evaluating \(B(a+pT)\) at \(0,1,\ldots,m\) and using the unit Vandermonde determinant shows that each coefficient is divisible by \(p^e\). In particular \(m\ge e\). Writing \(B(a+T)=\sum_{j=0}^m b_jT^j\), we have
\[
 v_p(b_j)\ge\max(e-j,1)\ (j<m),\qquad b_m=1.
\]
The lower Newton polygon therefore lies above the convex piecewise-linear function
\[
 f(x)=\max\left(e-x,\frac{m-x}{m-e+1}\right),\quad 0\le x\le m.
\]
Let \(r_1\le\cdots\le r_m\) be the root valuations of \(B(a+T)\) over an algebraic closure, normalized by \(v_p(p)=1\). The sum of the \(j\) smallest valuations is the Newton-polygon height at \(m-j\). This remains true for \(j<m\) if there is an exact zero root (separability permits at most one). Since a difference of roots has valuation at least the smaller root valuation,
\[
 v_p(\operatorname{disc} B)
 \ge2\sum_{j=1}^{m-1}\sum_{i=1}^j r_i
 \ge2\sum_{j=1}^{m-1} f(m-j)
 =e(e-1)+(m-e). \tag{4}
\]
The same charge holds for a polynomial whose leading coefficient is a \(p\)-unit, by dividing by its leading coefficient. Distinct start residues have distinct Hensel factors and the cross-resultants are units, so their charges add.

## Equal profiles

For \(n<n+h<p\) the exact block ratio is
\[
 \frac{F_p(n+h,k)}{F_p(n,k)}=P_h(n+1+pk),
 \qquad P_h(T)=\prod_{i=0}^{h-1}(T+i).
\]
Thus equal depth-\(e\) profiles give a disk of zeros of \(R_h=P_h-1\) to depth \(e\). It suffices for the two profiles to agree at \(k=0,\ldots,\min(e,p)-1\): if \(e\le p\), discard terms of degree at least \(e\) in \(R_h(n+1+pT)\) modulo \(p^e\) and use a unit Vandermonde on the remaining degree at most \(e-1\); if \(e>p\), the degree is already less than \(p\).

The polynomial \(R_h\) is separable: a proper monic integral factorization \(R_h=fg\) would give \(f(-i),g(-i)\in\{1,-1\}\) with product \(-1\) at every \(i=0,\ldots,h-1\). Then \(f+g\), a nonzero polynomial of degree less than \(h\), would vanish at all \(h\) points. All roots of \(R_h\) have modulus at most \(h+1\), whence \(\log|\Delta_h|\ll h^2\log(2h)\), where \(\Delta_h=\operatorname{disc}R_h\ne0\).

By (4) the total of pairs of equal profiles with span \(h\le H\), across *all* primes \(p\in[Y,2Y]\) with \(h<p\), is
\[
 \le \frac{\sum_{h\le H}\log|\Delta_h|}{e(e-1)\log Y}
 \ll\frac{H^3\log(2H)}{e(e-1)\log Y}. \tag{5}
\]
There is no extra factor for target profiles: each start and gap determines its profile. In any selected fibre of \(r_p\) rows in a window, consecutive gaps exceeding \(H\) contribute at most \(N/H\). Shorter gaps count towards (5). Choose \(1\le H\le\min(N,\lfloor Y/2\rfloor)\), of order \((MN e(e-1))^{1/4}\) if this lies in the range, clipped at the upper endpoint. Bounded \(Y\) are trivial. The short-gap term plus \(M(1+N/H)\) gives (1); when clipped the extra terms are \(O(M)\), since the cap is comparable to \(N\). At a single prime each start for gap \(h\) has residual multiplicity at least \(e\) in \(R_h\), so there are at most \(h/e\) starts. Optimizing \(1+N/H+O(H^2/e)\) gives the second estimate in (1). If \(e\ge N\), there are no pairs in a window directly.

A sharp height estimate is available here. Put \(D_i=i!(h-1-i)!\). For large \(h\), on the circle \(|T+i|=2/D_i\), the noncentral factors have product \(D_i(1+O((\log h)/D_i))\) in absolute value. Thus \(|P_h(T)|>1\). By Rouché there is one distinct root \(\alpha_i=-i+\delta_i\) of \(R_h\) in each of the disjoint disks, with \(|\delta_i|\le2/D_i\). At that root, expansion of the product and its derivative gives
\[
 P'_h(\alpha_i)=P'_h(-i)(1+O(|\delta_i|\log h)).
\]
Consequently
\[
 \log|\Delta_h|=2\sum_{i=0}^{h-1}\log(i!)
 +O\left(\frac{2^{h-1}\log h}{(h-1)!}\right)
 =h^2\log h-\tfrac32h^2+O(h\log h). \tag{6}
\]
The error uses the binomial sum for \(\sum_i D_i^{-1}\), and the last equality follows from Stirling summation. In particular, for fixed \(e\ge2\), any equal-profile pair has span at least
\[
 (\sqrt{2e(e-1)}-o(1))\sqrt{\frac{\log p}{\log\log p}} .
\]
Equations (5) and (6) also give an exact discriminant budget, with numerator \((H^3/3)\log H-(11/18)H^3+O(H^2\log H)\). This holds at every physical row location.

## Target-free flat rows

If both rows \(n,n+h\) are flat at depth \(e\), their ratio \(P_h(n+1+pk)\) is constant modulo \(p^e\), even if they have different factorial residues. Vandermonde interpolation at \(k=0,\ldots,h\) thus gives
\[
 v_p([T^j]P_h(n+1+T))\ge e-j,\quad 1\le j\le h.
\]
Differentiating shows \(P_h'(n+1+pk)\equiv0\bmod p^{e-1}\) for every \(k\). The derivative \(P_h'\) has \(h-1\) simple real interlacing roots by Rolle, leading coefficient \(h\) (a \(p\)-unit) and nonzero discriminant of log absolute size \(O(h^2\log(2h))\). Apply (4) at depth \(e-1\) for \(e\ge3\); the same count and optimization as (5) give (2). The residual multiplicity at least \(e-1\) also gives the claimed pointwise bound, including \(e=2\).

For a flat triple \(n,n+a,n+a+b\), both \(P'_a(T)\) and \(P'_b(T+a)\) vanish to depth \(d=e-1\) on \(T=n+1+pk\). Here \(a,b\ge2\), since a degree-one product has constant derivative 1. The derivative root intervals are disjoint, so their resultant is nonzero. By the interlacing bounds and evaluation of the shifted derivative at roots of the first derivative, its log absolute value is \(O(ab\log(2+a+b))\).

Each distinct physical triple start costs at least \(d(d+1)/2\) units of resultant valuation. To verify this, at start \(u\), Taylor coefficient \(j<d\) of each derivative polynomial is divisible by \(p^{d-j}\), again by interpolation. In \(\mathbb Z_p[T]\) take the local quotient by
\[
 (\, (T-u)^d,\ p^{d-j}(T-u)^j:0\le j<d\,).
\]
Its additive order is \(p^{d(d+1)/2}\). The ideals at distinct starts are comaximal since their residues differ; more explicitly the powers of the distinct monic linear factors are comaximal over \(\mathbb Z_p\). The CRT map onto the direct product is surjective already from polynomials of degree less than the sum of the two derivative degrees: reduction by the product of the \((T-u)^d\) suffices, because the total degree of these powers is at most each derivative degree by residual root multiplicity. Both derivatives map to zero in every local quotient, so the Sylvester cokernel surjects onto the direct product. Its order is the \(p\)-part of the resultant, proving the charge.

Summing over gaps \(a+b\le H\) yields \(O(H^4\log(2H)/(d(d+1)\log Y))\) triples over the whole prime band. Partition each window into \(O(1+N/H)\) intervals of span at most \(H\); in a block with \(t\) hits, \(t\le2+\binom{t}{3}\). Choosing \(H\) of order \((MN d(d+1))^{1/5}\), with the same clipping as before, proves (3).

## Reflection and a high-flatness cutoff

Write \(A_l=-\prod_{a=1}^{p-1}(lp+a)\), and \(C(k)=\prod_{l=0}^{k-1}A_l\) for nonnegative \(k\). Extend by the inverse recurrence for negative integers. Then \(F_p(n,k)=C(k)\prod_{j\le n}(kp+j)\) also defines the negative values in \(\mathbb Z_p^\times\). For fixed \(e\), \(A_l\bmod p^e\) is periodic with period \(p^{e-1}\) and is \(1\bmod p\). The product over a period, raised to \(p^{e-1}\), is 1 modulo \(p^e\); thus the full profile is periodic modulo \(p^e\) on all integers. Flatness for nonnegative indices is equivalent to flatness on all integers. As \(A_{-1-l}=A_l\), putting \(m=p-1-n\) gives
\[
 F_p(n,k)F_p(m,-1-k)=(-1)^{m+1}.
\]
Hence flatness is preserved by reflection, and flat reflected rows satisfy \(n!m!\equiv(-1)^{m+1}\bmod p^e\).

Any two flat rows have the same reciprocal harmonic sums through order \(e-1\) modulo \(p\) when \(e\le p\), by the ratio interpolation and Newton identities. The short-gap argument in the [formal jet proof](factorial-formal-jet-rigidity.md#short-gaps-and-a-consecutive-root-moment-matrix) applies to equality of these harmonics alone: its polynomial \(D-c_0\) just needs a nonzero constant \(c_0\), not a signed unit. For \(h\le p-2\), it gives circular gap at least \(2e-2\); the endpoint pair \(0,p-1\) has complementary length one and is excepted. Thus for \(e\ge \lfloor(p-1)/4\rfloor+2\), the only possible flat rows are \(0,p-1,(p-1)/2\), since every other flat row would have a distinct nonendpoint reflected partner too close in circular distance. For a fixed \(|c|\ge2\) and \(p>c^2+1\), none of these three rows has a flat profile equal to \(-c\): the endpoints have factorial residue \(1,-1\), and at the midpoint flatness would force \(c^2=\pm1\bmod p\).

In fact for \(p>7\) no row is flat at depth \(p-3\) or greater. This follows without a harmonic-number congruence beyond the preceding jet argument. The block recurrence for a flat row requires
\[
 G_n(pk)+1\equiv0\bmod p^e,\qquad
 G_n(T)=\prod_{a=1}^{p-1}(T+a+p\mathbf1_{a\le n}).
\]
This is a polynomial of degree \(p-1\), so interpolation at \(0,\ldots,p-1\) forces every coefficient of \(G_n(pT)+1\) to be divisible by \(p^e\). In particular \(e\le p-1\), and at depth \(e\ge p-3\) the coefficient of \(T^{p-5}\) in \(G_n(T)\) is divisible by \(p^2\). This coefficient is the fourth elementary symmetric sum \(E_4\) of the listed \(p-1\) integers. Writing \(S_j\) for their power sums, the reductions of the integers are exactly the nonzero residues; hence \(E_1,E_2,E_3,S_1,S_2,S_3\) are multiples of \(p\), and Newton gives \(4E_4\equiv-S_4\bmod p^2\). Direct expansion and the ordinary fourth-power sum formula give
\[
 S_4/p\equiv -1/30+4\sum_{a=1}^n a^3\pmod p.
\]
This is \(-1/30\) at \(0,p-1\), and \(7/240\) at the midpoint, by the sum-of-cubes identity. Both are nonzero for \(p>7\), contradicting the coefficient requirement. The high-flatness cutoff leaves lower-depth nonsingular roots unconstrained.

The estimates are about equality or constancy of full block profiles. Even the depth-two condition \(p^2\mid n!+c\) at block index zero does not require the profile to be flat; the nonsingular digit map in the [earlier analytic lift note](factorial-tame-harmonic-gamma-blocks.md) isolates this distinction.

## Actual midpoint contacts through the fourth digit

At \(p\equiv3\bmod4\), \(p\ge7\), put \(n=(p-1)/2\) and suppose \(n!\equiv\sigma\bmod p^E\), where \(\sigma\in\{1,-1\}\). Any such contact with \(E\ge2\) makes the entire profile flat modulo \(p^2\); if \(E\ge3\), it is flat modulo \(p^3\). At \(E\ge4\), either the entire profile is flat modulo \(p^4\), or the congruence \(F_p(n,k)\equiv\sigma\bmod p^4\) is satisfied exactly at the three block-index residues \(k=0,-1,-1/2\bmod p\).

Here is the exact fourth-digit test. Write \(H_s=\sum_{a\le n}a^{-s}\), \(B_s^*=\sum_{a<p}a^{-s}\) in \(\mathbb Z_p\), and \(L(k)=\log(F_p(n,k)/n!)\), using the restricted analytic logarithm in the earlier block note. Reflection gives \(L(k)+L(-1-k)\equiv0\bmod p^E\): the reflected product is 1, and \(n!/\sigma\equiv1\bmod p^E\). In particular \(L(0)=0\) and \(L(-1)\equiv0\bmod p^E\). The degree-one polynomial for \(L/p\bmod p\) in that note must vanish at \(-1\) and at zero, hence vanishes identically. At the next depth \(L/p^2\bmod p\) is a polynomial of degree at most two whose quadratic term is \(-H_2/2=0\bmod p\); indeed doubling the midpoint sum gives the full even harmonic sum, which vanishes mod \(p\). Again evaluation at \(-1\) kills the linear term. The polynomial expansions have coefficientwise integral divisions here, as in the analytic lift note.

For \(E\ge4\), \(L/p^3\bmod p\) is a cubic or lower polynomial, antisymmetric under \(k\mapsto-1-k\), and has zeros at \(0,-1,-1/2\). Its cubic coefficient, from the full-block expansion in the earlier note, is \(H_3/3-B_2^*/(6p)\bmod p\). Thus
\[
 L(k)/p^3\equiv\frac12\left(\frac{H_3}{3}-\frac{B_2^*}{6p}\right)
                         k(k+1)(2k+1)\pmod p.
\]
For clarity, in Bernoulli notation the coefficient in parentheses is \(-7B_{p-3}/9\). Indeed the Fermat reduction and power-sum Bernoulli polynomial at \(1/2\), with \(B_j(1/2)=(2^{1-j}-1)B_j\), give \(H_3\equiv-2B_{p-3}\pmod p\). The full inverse-square congruence gives \(B_2^*/p\equiv(2/3)B_{p-3}\pmod p\) (see [Zhao, Theorem 2.15](https://arxiv.org/pdf/math/0301252#page=10)). These Bernoulli denominators are \(p\)-units. If the displayed coefficient vanishes modulo \(p\) there is flatness at the fourth digit; otherwise the three roots are distinct and simple. The latter case has three local analytic lift branches for higher precision, by ordinary simple-root lifting. None of these implications establishes that a midpoint owner of the stipulated depth exists, nor applies to a generic unpaired square owner.
