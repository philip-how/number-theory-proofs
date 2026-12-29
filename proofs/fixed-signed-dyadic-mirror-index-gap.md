# Mirror cubic p-index obstruction for every fixed signed odd dyadic shift and arbitrary repeated parts

AI-assisted partial theorem, 29 December 2026. This extends the generic index/house part of the [actual +3 mirror cubic theorem](dyadic-plus3-mirror-cubic-owner-index-gap.md) to every fixed odd shift, including cases in which the leading Puiseux coefficient of the real root is rational. Sections 1–4 treat actual singleton square owners and integral generators of index prime to the owner; §5 removes the singleton restriction and replaces the owner height by the full square part of the actual row. No monogenicity or squarefree-infinitude assertion is made.

## 1. Actual singleton and uniformly bounded bad-prime index

Fix a positive odd integer \(c\) and a sign \(\sigma\in\{1,-1\}\). Suppose
\[
 2^n+\sigma c=p^2 T>0,\qquad
 p\text{ prime},\quad p\nmid T,\quad T>0\text{ squarefree}.
\]
We consider \(n\) and \(p\) sufficiently large (the thresholds may depend on \(c\)). The actual owner and \(T\) are coprime to \(2c\), because an odd divisor common to \(c\) and the row would divide \(2^n\). Define \(a=1,X=2^m\) if \(n=2m\), and \(a=2,X=2^{m+1}\) if \(n=2m+1\), and put \(D=ac\). Then
\[
 X^2+\sigma D=a p^2 T.
\]
Here \(D\) is one of two fixed positive integers. Consider the mirror cubic
\[
 F(Z)=Z^3+3\sigma D Z-2D X.
\]
It is irreducible for sufficiently large \(X\). Indeed a rational root is an integer \(R\), satisfying \(R(R^2+3\sigma D)=2D X\). Both nonzero factors on the left have absolute odd parts bounded by the fixed odd part of \(2D\). If \(v_2(R)\) is bounded, this bounds \(|R|\). Otherwise once \(2v_2(R)>v_2(3D)\), the valuation of \(R^2+3\sigma D\) is exactly \(v_2(3D)\); its absolute odd part is also bounded, and this again bounds \(|R|\). Either conclusion bounds \(X\). Since a reducible cubic has a rational root, the irreducibility follows. Its discriminant
\[
 \operatorname{disc}(F)=-108D^2(X^2+\sigma D)
                      =-108D^2 a p^2 T
\]
is negative for sufficiently large \(n\), also when \(\sigma=-1\).

Write \(\theta\) for a root, \(K=\mathbb Q(\theta)\), and \(J=[\mathcal O_K:\mathbb Z[\theta]]\). We claim
\[
 J=J_0p,\qquad J_0=O_c(1),\qquad p\nmid J_0.                 \tag{1}
\]
For large \(p\), certainly \(p\nmid6D\). At any prime \(\ell\nmid6D\) dividing \(X^2+\sigma D\), the reduction of \(F\) has double root \(\sigma X\) and simple root \(-2\sigma X\). Indeed
\[
 F(\sigma X)=\sigma X(X^2+\sigma D),\qquad
 F'(\sigma X)=3(X^2+\sigma D),
\]
and \(X\) and the difference of the two roots are \(\ell\)-units. Hensel factorization into a linear and a quadratic factor gives the local algebra \(\mathbb Q_\ell\times L\), where \(L\) is quadratic étale. The quadratic discriminant squareclass is that of \(\operatorname{disc}(F)\), since the squared factor-resultant is a unit square. For odd \(\ell\), the discriminant exponent of the maximal quadratic étale order is zero or one according as the valuation of this squareclass is even or odd. Thus the index exponent in \(\mathbb Z_\ell[\theta]\) is \(\lfloor v_\ell(X^2+\sigma D)/2\rfloor\). The singleton assumption implies that this is one at \(p\) and zero at every other such \(\ell\). At primes outside \(6D(X^2+\sigma D)\) there is no index.

It remains to check that contributions from the fixed primes dividing \(6D\) are uniformly bounded. For odd \(\ell\mid D\), the power \(X\) of two is an \(\ell\)-unit, so \(v_\ell(X^2+\sigma D)=0\). If \(3\nmid D\), then the valuation at 3 is at most one by squarefreeness of \(T\) and \(p\ne3\). At 2 we have \(X^2+\sigma D=a p^2T\) with \(p,T\) odd, so its valuation is \(v_2(a)\le1\). Therefore \(v_\ell(\operatorname{disc}F)\) is bounded solely in terms of \(c\) at each \(\ell\mid6D\), and the index exponent is at most half of that valuation. This proves (1). An explicit integral basis at the fixed bad primes is unnecessary for the following result.

## 2. Exact index form and basic house gap

Take any nonrational integral \(\psi\in\mathcal O_K\). Since the quotient \(\mathcal O_K/\mathbb Z[\theta]\) has order \(J\), it is annihilated by \(J\). Thus we can write uniquely
\[
 \psi=\frac{w+A\theta+B\theta^2}{J},\qquad w,A,B\in\mathbb Z.
\]
Since the cubic has degree three, every such nonrational \(\psi\) generates its number field. If \(I(\psi)=[\mathcal O_K:\mathbb Z[\psi]]\), then
\[
 I(\psi)=\frac{|F_h(A,B)|}{J^2},\qquad
 F_h(A,B)=A^3+3\sigma D A B^2-2D X B^3.                    \tag{2}
\]
To see this, the conjugate differences satisfy
\[
 \psi_i-\psi_j=(\theta_i-\theta_j)(A-B\theta_l)/J
\]
for the remaining index \(l\), using the zero trace of \(\theta\). Comparing the product of squared differences with \(\operatorname{disc}(\mathcal O_K)=\operatorname{disc}(F)/J^2\) gives (2), since \(\prod_l(A-B\theta_l)=F_h(A,B)\). If \(B=0\), then \(J^2\mid A^3\) forces \(p\mid A\), and (1)–(2) give \(p\mid I(\psi)\). Hence every p-index-free generator (one with \(p\nmid I(\psi)\)) has \(B\ne0\).

The three roots \(\theta_i\) have pairwise differences comparable to \(X^{1/3}\), since after scaling by \(X^{1/3}\) the polynomial tends to \(Z^3-2D\) with distinct roots. Interpolating the values \(\psi_i\) on these roots shows that the quadratic coefficient satisfies
\[
 |B|/J\ll_c \operatorname{house}(\psi)/X^{2/3},
 \qquad
 \operatorname{house}(\psi)\gg_c |B|X^{2/3}/p.               \tag{3}
\]
In particular every p-index-free generator has house \(\gg_c X^{2/3}/p\), without assuming a small index.

## 3. Three-coordinate Subspace Theorem gap, including rational leading coefficient

Fix \(\epsilon>0\) and \(\gamma>0\). If moreover
\[
 p\nmid I(\psi),\qquad p^2 I(\psi)\le X^{2/3-\epsilon},        \tag{4}
\]
then for all sufficiently large \(n,p\) one has
\[
 |B|>X^{5/9-\gamma},\qquad
 \operatorname{house}(\psi)\gg_c X^{11/9-\gamma}/p.          \tag{5}
\]
The threshold is ineffective. This uses the same three-coordinate expansion method as the +3 mirror theorem, but the leading cube root below need not be irrational.

By (1)–(2), (4) gives \(|F_h(A,B)|\ll_c X^{2/3-\epsilon}\). Write \(z=A/B\) (the p-index-free condition ensures \(B\ne0\)). Then \(F(z)=F_h(A,B)/B^3=o(X)\), so \(z/X^{1/3}\to(2D)^{1/3}\). Indeed boundedness after scaling follows from the cubic dominant term, and every possible real limit is that unique real root of \(Z^3-2D\). Let \(\theta_0\) be the real root of \(F\) and \(M=(2D X)^{1/3}\). The same scaling gives \(\theta_0/M\to1\), so the derivative between \(z\) and \(\theta_0\) is comparable to \(M^2\) for either sign \(\sigma\). Therefore
\[
 |z-\theta_0|
  \ll_c |F_h(A,B)|/(|B|^3 M^2).                              \tag{6}
\]
The elementary real root expansion is
\[
 \theta_0=M-\sigma D/M+O_c(M^{-5}).                          \tag{7}
\]
In fact substitution of \(M-\sigma D/M\) into \(F\) gives the exact residual \(-\sigma D^3/M^3\), and the derivative is comparable to \(M^2\).

Write \(X=2^{3j+s}\), \(s\in\{0,1,2\}\), and \(\alpha=(2D\cdot2^s)^{1/3}\), so \(M=\alpha2^j\). Along a proposed infinite countersequence fix one of the finitely many \(D,s\) classes. Use the integer vector
\[
 (x_1,x_2,x_3)=(2^j A,\ 2^{2j} B,\ B)
\]
whose max norm \(H\) is comparable to \(2^{2j}|B|\). At the archimedean place take the three linearly independent algebraic forms
\[
 \Lambda=x_1-\alpha x_2+(\sigma D/\alpha)x_3,\quad x_2,\quad x_3,
\]
and at the 2-adic place the coordinate forms. Equations (6)–(7) give
\[
 |\Lambda|\ll_c |B|2^{-4j}
         + |F_h(A,B)|/(|B|^2\,2^j).
\]
The product of archimedean and 2-adic absolute values of these forms is at most a constant times
\[
 |B|^3 2^{-5j}+|F_h(A,B)|2^{-2j}.
\]
Indeed the other two archimedean coordinates have product \(2^{2j}|B|^2\), whereas the product of the three 2-adic coordinate values is at most \(2^{-3j}\). Under (4) the second term is \(O_c(2^{-3\epsilon j})\). If the first inequality in (5) fails, then \(|B|\le C 2^{(5/3-3\gamma)j}\), so the first term is \(O(2^{-9\gamma j})\). For any fixed sufficiently small \(\epsilon'>0\) depending on \(\epsilon,\gamma\), the total is \(<H^{-\epsilon'}\) on all sufficiently large exceptional rows.

The classical p-adic Subspace Theorem (e.g. Schlickewei, *The p-adic Thue–Siegel–Roth–Schmidt theorem*, Arch. Math. 29 (1977), 267–270) puts these vectors in a finite union of proper rational subspaces. If a primitive formulation is used, divide the vector by the coordinate gcd \(g\); the product is divided by \(g^3|g|_2^3\ge1\) and the norm does not increase, so the inequality persists, and scaling back leaves the same subspaces.

Take one proper rational subspace with infinitely many vectors. A fixed nontrivial rational linear relation gives
\[
 c_1 A/(2^j B)+c_2+c_3 2^{-2j}=0.
\]
By (6)–(7), \(A/(2^jB)\to\alpha\). If \(\alpha\) is irrational, this immediately forces \(c_1=c_2=0\), and then \(c_3=0\), impossible.

If \(\alpha\) is rational, the limit gives \(c_2=-\alpha c_1\), and \(c_1\ne0\) because otherwise the relation again vanishes. The exact rational relation reads
\[
 A/B=\alpha 2^j-\nu 2^{-j},\qquad \nu=c_3/c_1\in\mathbb Q.
\]
Substitution into \(F\) gives
\[
 F(A/B)=3\alpha(\sigma D-\alpha\nu)2^j
 +(3\alpha\nu^2-3\sigma D\nu)2^{-j}-\nu^3 2^{-3j}.\tag{8}
\]
Since \(A,B\) are integers and the exact relation has fixed rational \(\alpha,\nu\), if \(\nu\ne0\), then \(v_2(A/B)=-j+O(1)\). Thus \(v_2(B)\ge j-O(1)\) and \(|B|\gg 2^j\). If the leading coefficient in (8) were nonzero, then \(|F_h(A,B)|\gg |B|^3 2^j\gg 2^{4j}\), contradicting (4). Hence \(\nu=\sigma D/\alpha\). If \(\nu=0\), then \(A/B=\alpha 2^j=M\) and the exact cubic value is \(F_h(A,B)=3\sigma DM B^3\). Since \(\alpha,D\) are fixed rational, for all large \(p\) the condition \(p^2\mid F_h(A,B)\) forces \(p\mid B\), and then \(p\mid A\), so (2) implies \(p\mid I(\psi)\), contradicting (4).

In the remaining case \(\nu=\sigma D/\alpha\), (8) simplifies exactly to
\[
 F_h(A,B)=-(\sigma D/\alpha)^3 (B/2^j)^3.
\]
Again the fixed rational constant and \(2^j\) are \(p\)-units for all sufficiently large \(p\). By (2), \(p^2\mid F_h(A,B)\), so \(p\mid B\), and the exact rational formula for \(A/B\) is also \(p\)-integral; hence \(p\mid A\). Therefore the integral binary cubic has valuation at least three, and (1)–(2) imply \(p\mid I(\psi)\), the same contradiction.

This rules out the infinite countersequence for every rational or irrational \(\alpha\), proves the coefficient gap and, via (3), the house gap. The rational-leading-coefficient exception is handled by the *actual* index divisibility, not by an irrationality theorem.

The result uses the true singleton assumption (all other factors squarefree), and applies to arbitrary fixed positive or negative odd dyadic shifts. It does not show that the corresponding cubic field has a p-index-free generator of a sufficiently small house or index, and therefore does not exclude generic actual singleton square owners.


## 4. Stronger elementary gap when the leading cube root is rational

On any fixed \(D,s\) class for which \(\alpha=(2D\,2^s)^{1/3}\) is rational, the same hypothesis (4) actually implies
\[
 |B|\gg_{c,\epsilon} X^{4/3},\qquad
 \operatorname{house}(\psi)\gg_{c,\epsilon} X^2/p.             \tag{9}
\]
The threshold on \(n,p\) and constants in this subbranch can be made effective. This does not require the Subspace Theorem.

Indeed \(M=\alpha 2^j\) is rational of fixed bounded denominator and \(\theta_0=M-\sigma D/M+O_c(M^{-5})\) by (7). Put \(G=|F_h(A,B)|\). The small-index condition gives \(G\ll_c M^{2-3\epsilon}\), so by (6),
\[
 |A/B-\theta_0|\ll_c G/(|B|^3 M^2).
\]
If \(|B|\le M^{1/2}\), then
\[
 |B|\,|A/B-M|
 \ll_c |B|/M+G/(|B|^2 M^2)=o(1)
\]
uniformly in this range. Since both \(A,B\) are integers and \(M\) has fixed denominator, this forces \(A/B=M\). But then \(F_h(A,B)=3\sigma D M B^3\) and, for \(p\) outside the fixed primes dividing \(2D\) or numerator/denominator of \(\alpha\), \(p^2\mid F_h(A,B)\) implies \(p\mid B\). Since \(M\) is \(p\)-integral, \(p\mid A\), and (2) gives \(p\mid I(\psi)\), contrary to (4).

If \(|B|>M^{1/2}\), compare instead to the rational
\[
 W=M-\sigma D/M,
\]
whose denominator is \(O_c(M)\). If \(A/B\ne W\) their difference has magnitude at least \(c_0/(|B|M)\) for a fixed \(c_0>0\). But (6)–(7) give
\[
 |B|M\,|A/B-W|
       \ll_c |B|M^{-4}+G/(|B|^2 M)
       \ll_c |B|M^{-4}+M^{-3\epsilon}.
\]
For \(|B|\le c_1 M^4\) with sufficiently small fixed \(c_1>0\), the right side is less than \(c_0\) for all sufficiently large \(M\). Hence \(A/B=W\) in this range, and substitution into the cubic gives exactly
\[
 F_h(A,B)=-\sigma D^3(B/M)^3.
\]
Again \(p^2\mid F_h(A,B)\) and \(p\nmid 2D\alpha\) in the rational valuation sense imply \(p\mid B\) and then \(p\mid A\), since \(W\) is \(p\)-integral (in fact all its denominators are supported on a fixed set of primes). Therefore \(p\mid I(\psi)\), the same contradiction.

Both ranges are thus excluded through \(|B|\le c_1M^4\), proving the first inequality in (9); (3) gives the second. In these exceptional rational-leading classes, the dyadic denominators of the exact first two Puiseux terms and the actual p-index condition provide a much stronger house restriction than the general irrational approximation argument. This still does not provide an upper bound on the smallest possible p-index-free generator.


## 5. Removing the singleton hypothesis completely

The same argument actually applies to arbitrary repeated parts of the actual row, not only singletons, if the index threshold and house bound use the full square part.

Fix \(c,\sigma\) as above and let \(N=2^n+\sigma c>0\), with no assumptions on its factorization. Define the integer
\[
 R_N=\prod_\ell \ell^{\lfloor v_\ell(N)/2\rfloor},
\]
so \(R_N^2\) is its largest square divisor. Use precisely the same \(D,X,F,\theta,K,J\) as in §§1–2; the irreducibility argument is independent of the factorization of \(N\). Then
\[
 J\asymp_c R_N.                                             \tag{10}
\]
Indeed for every \(\ell\nmid6D\) the local double-root factorization in §1 gives \(v_\ell(J)=\lfloor v_\ell(N)/2\rfloor\), now without restricting the valuations of any primes of \(N\). At the finitely many bad primes \(\ell\mid6D\), use
\[
 2v_\ell(J)=v_\ell(108D^2 a N)-v_\ell(\operatorname{disc}K).
\]
The local discriminant exponent of a degree-three number field is uniformly bounded at each fixed \(\ell\). One elementary bound follows by writing its local algebra as a product of fields of degrees \(ef\le3\), with ramification index \(e\) and residue degree \(f\). Passing to the maximal unramified subextension and an Eisenstein uniformizer polynomial of degree \(e\), the different exponent is at most \(e-1+e v_\ell(e)\): the valuations of its derivative terms are distinct modulo \(e\), and the leading derivative term has that valuation. The discriminant exponent is \(f\) times the different exponent, and the sum over the components is uniformly bounded. Thus \(v_\ell(J)-\lfloor v_\ell(N)/2\rfloor=O_c(1)\) at the fixed primes, proving (10).

Now let \(p\nmid6D\) be ANY actual repeated prime, i.e. \(p^2\mid N\). Then \(j_p=v_p(J)=\lfloor v_p(N)/2\rfloor\ge1\), with no restriction on \(j_p\) or the other primes. For any nonrational integral generator \(\psi=(w+A\theta+B\theta^2)/J\), the exact index formula (2) and the house bound (3) with \(J\) in place of \(p\) still apply:
\[
 I(\psi)=|F_h(A,B)|/J^2,\qquad
 \operatorname{house}(\psi)\gg_c |B|X^{2/3}/J.
\]
There is a simple local-integrality strengthening of the earlier p-index obstruction. In a \(p\)-adic algebraic closure choose conjugate roots \(\theta_r,\theta_s\) reducing to the double root \(r=\sigma X\) and simple root \(s=-2\sigma X\) respectively; their difference is a unit. If \(B=0\), integrality of both conjugate values of \(\psi\) forces
\[
 (A/J)(\theta_r-\theta_s)
\]
to be integral, hence \(v_p(A)\ge j_p\). Formula (2) then gives \(v_p(I(\psi))\ge j_p>0\). If instead \(B\ne0\) and \(z=A/B\) is \(p\)-integral with \(F(z)\) a \(p\)-unit, the difference is
\[
 (B/J)(\theta_r-\theta_s)(z+\theta_r+\theta_s).
\]
The last factor is a unit: modulo \(p\) it is \(z-r\), and \(F(z)\) is a unit so \(z\) is not the root \(r\). Hence integrality forces \(v_p(B)\ge j_p\). Since \(F_h(A,B)=B^3F(z)\), (2) again gives \(v_p(I(\psi))\ge j_p\). This argument works at arbitrary actual depth \(v_p(N)\), whether or not \(p\) is ordinary.

Consequently for any p-index-free generator we have \(B\ne0\), and all the elementary rational-equality exceptions of §§3–4 are impossible: the exact first-term ratio \(z=M\) and second-term ratio \(z=M-\sigma D/M\), when \(\alpha\) is rational, are \(p\)-integral and have \(F(z)=3\sigma DM\) and \(F(z)=-\sigma D^3/M^3\) respectively, both \(p\)-units. Here the fixed rational \(\alpha=(2D\cdot2^s)^{1/3}\), if rational, has numerator and denominator supported on primes dividing \(2D\), so \(p\nmid6D\) suffices uniformly.

We obtain the same conclusions with \(J\) as the denominator and threshold. Every p-index-free generator satisfies
\[
 \operatorname{house}(\psi)\gg_c X^{2/3}/J.
\]
For each fixed \(\epsilon,\gamma>0\), if
\[
 p\nmid I(\psi),\qquad J^2 I(\psi)\le X^{2/3-\epsilon},
\]
then for all sufficiently large \(n\),
\[
 |B|>X^{5/9-\gamma},\qquad
 \operatorname{house}(\psi)\gg_c X^{11/9-\gamma}/J
                          \gg_c X^{11/9-\gamma}/R_N.            \tag{11}
\]
The last inequality uses \(J\asymp_c R_N\). The proof is exactly the root expansion and Subspace Theorem of §3, since its small-form hypothesis is now the direct exact identity \(|F_h(A,B)|=J^2 I(\psi)\); its rational-leading exceptions are excluded by the local argument above. When \(\alpha\) is rational, the elementary proof in §4 likewise gives
\[
 |B|\gg_{c,\epsilon} X^{4/3},\qquad
 \operatorname{house}(\psi)\gg_{c,\epsilon} X^2/J
                         \gg_{c,\epsilon} X^2/R_N.
\]
This is effective in the rational-leading classes. The restrictions on \(n\) can be taken uniform in the repeated prime \(p\nmid6D\), because the local obstruction uses only \(p\)-units at these primes and the Subspace Theorem argument is independent of \(p\).

Thus the singleton assumption was a convenient way to identify \(J\asymp p\), not an essential part of the index/house phenomenon. No assertion is made that a generator meets the indicated low-index sector when the full square part is large, or that a sufficiently small p-index-free generator always exists. The bounds apply to actual arbitrary repeated parts, but do not imply squarefree infinitude.
