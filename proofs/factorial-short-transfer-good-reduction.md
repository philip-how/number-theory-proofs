# Average good reduction for short rising-product collision curves

22 December 2026. A finite-field extension of the classical characteristic-zero consecutive-product curve arguments of Beukers, Shorey and Tijdeman, [*Irreducibility of polynomials and arithmetic progressions with equal products of terms*, 1999, Theorem 2.1 and Proposition 3.2](https://doi.org/10.1515/9783110285581.11). We make no novelty claim for their characteristic-zero methods. For ordinary factorial equal-value energy, the stronger fixed-target bound \(O(p^{3/2})\) was already proved by Garaev, Luca and Shparlinski, [Theorem 1](https://arxiv.org/pdf/math/0403424). The assertion here is about the family of consecutive-product curves, not an improved fixed-target energy estimate.

Let \(P_j(T)=\prod_{i=1}^j(T+i)\) and fix \(0<\epsilon<1/4\). For \(R=\lfloor X^{1/4-\epsilon}\rfloor\), on a relative density-one set of primes \(p\in[X,2X]\), simultaneously for all \(1\le j,l\le R\) and any nonzero output scale \(\lambda\in\mathbb F_p^\times\) and output translation \(\nu\in\mathbb F_p\), the curves
\[
                         P_j(U)=\lambda P_l(V)+\nu
\]
have at most four absolutely irreducible components. Off the diagonal and doubling-degree cases and finitely many small degree pairs, they are absolutely irreducible. In particular, uniformly in any separately chosen \(\lambda,\nu\) for each pair, with \(\lambda\ne0\),
\[
 \sum_{j,l\le R}\#\{(u,v)\in\mathbb F_p^2:P_j(u)=\lambda P_l(v)+\nu\}
                         =(1+o(1))pR^2.                     \tag{1}
\]
This is a statement over the ordinary finite field; it is not an estimate on lift collisions modulo \(p^2\).

## 1. Good critical value reductions

In characteristic zero the critical points of \(P_j\) are real and simple, one in each open interval between successive roots. Their critical values have multiplicity at most two. For completeness, their magnitudes decrease strictly moving inwards from either end of the root interval towards the center, because
\[
 \left|\frac{P_j(x+1)}{P_j(x)}\right|
       =\frac{x+j+1}{-x-1}<1
\]
on the left-hand intervals when \(x<-(j+2)/2\). Compare the maxima of the absolute values on each pair of adjacent intervals by translating the inner interval back by one. The strict inequality then gives the inward decrease. Reflection around \(-(j+1)/2\) changes sign for odd \(j\), and preserves sign for even \(j\). The values are nonzero, so odd \(j\) has all distinct critical values, and even \(j\) has precisely the possible reflected pairs. For even \(j=2d\) it is convenient to use the integer polynomial
\[
 Q_d(Z)=\prod_{i=1}^{d}(Z-(2i-1)^2),\qquad
 4^d P_{2d}(T)=Q_d((2T+2d+1)^2).
\]
The preceding critical-value comparison shows that \(Q_d\) has simple critical points, distinct critical values, and none equals \(Q_d(0)\). Also \(Q_d'(0)\ne0\), since its positive roots are distinct and its logarithmic derivative at zero is the negative sum of their reciprocals.

For any monic polynomial \(F\) of degree \(d\) here (the odd \(P_j\) or even reduced \(Q_d\)), use the critical-value polynomial
\[
            C_F(Z)=\operatorname{Res}_T(F'(T),F(T)-Z).
\]
Its leading coefficient is up to sign \(d^d\). Its roots are precisely the critical values counted with multiplicity. In the cases at hand those roots are distinct. All roots of \(F\) and all its real critical points have magnitude \(O(j^2)\); consequently the critical values have modulus at most \(\exp(O(j\log(2j)))\). The discriminant formula implies
\[
                  \log|\operatorname{disc} C_F|
                          =O(j^3\log(2j)).
\]
Include the nonzero integers \(C_{Q_d}(Q_d(0))\) and \(Q_d'(0)\) in the even case; their logarithmic heights are smaller than the same bound. At primes not dividing these nonzero markers (and with \(p>R\)), the reduced odd polynomial has simple critical points and distinct values, and the reduced even \(P_{2d}\) has simple critical points and at most two points at each critical value, by the displayed composition. Constant-degree cases are interpreted directly.

The number of primes in \([X,2X]\) excluded by any marker at degrees through \(R\) is \(O(R^4\log(2R)/\log X)\). Relative to the prime count this is \(O(R^4\log(2R)/X)=o(1)\). Thus the required critical-point properties hold simultaneously for all considered degrees at density one of primes.

## 2. Component bound over an algebraically closed field

We include the elementary geometric argument, following Beukers–Shorey–Tijdeman's weighted Bézout method. Work over an algebraically closed field of characteristic \(p>\max(m,n)\), with \(m\le n\), and suppose both \(P_m,P_n\) have only simple critical points and no critical value of multiplicity above two. Consider
\[
                  P_m(X)-\lambda P_n(Y)-\nu=0,\qquad\lambda\ne0 .
\]
Give \(X,Y\) weights \(n,m\), respectively. The top weighted form \(X^m-\lambda Y^n\) has \(d_0=(m,n)\) distinct irreducible weighted-homogeneous factors, each of weighted degree \(mn/d_0\). Hence the weighted degrees \(w_i\) of the irreducible factors of the original curve are positive multiples of \(mn/d_0\), with sum \(mn\). There are no vertical or horizontal components by monicity.

Substitute \(X=u^n+A,Y=v^m+B\) for generic independently chosen constants \(A,B\). The transformed degree-\(mn\) curve has no singular point at infinity: its leading form \(u^{mn}-\lambda v^{mn}\) has simple projective roots. Choose \(A,B\) so that the new critical values at \(u=0,v=0\) do not coincide with each other or with old critical values on the opposite side. All other affine singularities are ordinary double points, as both old critical points are simple, and the substitution's local derivatives are nonzero there. Each original matching pair of critical points has \(mn\) preimages; the number of original pairs is at most \(2(m-1)\). Thus there are at most \(2mn(m-1)\) nodes.

The transformed factors of distinct original components have degrees \(w_i\) and have no common component: the substitution is finite and the intersection of distinct original components is finite. Their pairwise intersections occur only at nodes, each with multiplicity one. Bézout consequently gives
\[
                     \sum_{i<j}w_iw_j\le2mn(m-1).
\]
Dividing by \(m^2\), put \(e_i=w_i/m\); these are positive integers summing to \(n\), and multiples of \(n/d_0\). Then
\[
                         \sum_{i<j}e_ie_j<2n.
\]
Five or more positive summands would give at least \(4n-10\ge2n\), so there are at most four components. If there is more than one, the minimum pair sum given the divisibility constraint is \((n/d_0)(n-n/d_0)\). Thus \((n/d_0)(1-1/d_0)<2\). For \(d_0=1\) the weighted top form already gives irreducibility; for \(d_0=2\) the inequality requires \(n\le6\); for \(d_0\ge3\) it requires \(n/d_0\le2\). Since \(m/d_0\le n/d_0\), the latter gives \(m=n\) or \(n=2m\).

This proves the claimed uniform component bound and sufficient irreducibility criterion. Further classification of the few exceptional degree ratios is not needed for (1).

## 3. Average point count

For every good prime and every nonexceptional degree pair, the elementary curve form of the Weil bound gives \(p+O((j+l)^2\sqrt p)\) points on its absolutely irreducible affine curve. For the \(O(R)\) exceptional pairs, use the at-most-four-component bound and the corresponding upper estimate \(O(p+(j+l)^2\sqrt p)\); components not individually defined over \(\mathbb F_p\) contribute at most their intersections with conjugates. Summing,
\[
       pR^2+O(pR+R^4\sqrt p)=(1+o(1))pR^2
\]
at the stated \(R=X^{1/4-\epsilon}\). This proves (1).

The exact transfer-energy criterion in [the earlier factorial-square note](factorial-square-transfer-energy.md) needs a substantially different arithmetic input: a near-linear total of *off-reflection lifts at square depth*. Ordinary component geometry and the ordinary point count here do not control whether the canonical integer representatives of those points satisfy the same congruence after lifting modulo \(p^2\).


The average formulation in fact allows every diverging \(R=o(X^{1/4})\), without requiring all degrees to be simultaneously good on a given prime. If \(C_{j,l,p}(\lambda,\nu)\) denotes the point count above, then
\[
 \frac1{\#\{X<p\le2X\}}\sum_{X<p\le2X}
   \frac1{pR^2}\sum_{j,l\le R}
    \sup_{\lambda\ne0,\nu}|C_{j,l,p}(\lambda,\nu)-p|=o(1).
\]
Indeed for any degrees (including bad ones) the weighted top form bounds the number of geometric components by \(\gcd(j,l)\); hence the point-count error is \(O(p\gcd(j,l)+(j+l)^2\sqrt p)\). For good degrees the previous bound is \(O((j+l)^2\sqrt p)\) except \(O(R)\) exceptional pairs with bound \(O(p+R^2\sqrt p)\). The average contribution of pairs with a bad degree, normalized by \(pR^2\), is at most
\[
 \frac1{R^2}\sum_{j\le R}
      \frac{O(j^3\log(2j))}{X}\sum_{l\le R}\gcd(j,l)
 \ll \frac{R^{3+o(1)}\log(2R)}{X}=o(1),
\]
using \(\sum_{l\le R}\gcd(j,l)\le R\tau(j)\), and the same estimate with the bad degree in the other coordinate. The normalized Weil error \(O(R^2/\sqrt X)\) is \(o(1)\). All bounds are uniform in the output affine change.
