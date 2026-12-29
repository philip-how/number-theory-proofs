# An inverse-unit height gap in the actual +3 mirror cubic field

AI-assisted partial result. 29 December 2026. The field and maximal basis are those in [the mirror cubic index theorem](dyadic-plus3-mirror-cubic-owner-index-gap.md). We now bound every nontrivial unit, without assuming its generated order is p-index-free or monogenic. This is not a class-number upper bound or a squarefree-infinitude result.

## 1. Statement

Let \(2^n+3=p^2T\) be an actual singleton square row, with \(p\) prime, \(T>0\) squarefree and \(p\nmid T\). In the notation of the mirror theorem, set \(d=3,X=2^{n/2},\delta=1\) for even \(n\), and \(d=6,X=2^{(n+1)/2},\delta=2\) for odd \(n\). Thus \(X^2+d=\delta p^2T\). Let
\[
 G(Z)=Z^3+3dZ+2dX,\qquad H=\mathbb Q(\theta),\quad G(\theta)=0.
\]
For sufficiently large \(n\), \(H\) has signature \((1,1)\) and index \(J=[\mathcal O_H:\mathbb Z[\theta]]=\delta p\), with the explicit maximal basis \(1,\theta,\beta\) from that theorem.

Fix \(0<\eta<2/15\) and \(\gamma>0\). On all sufficiently large such rows satisfying \(p\le X^{2/15-\eta}\), every unit \(\epsilon\in\mathcal O_H^\times\) whose real embedding has absolute value \(R>1\) satisfies
\[
 \boxed{\ R>X^{8/5-\gamma}/p^2.\ } \tag{1}
\]
In particular the regulator (the log of the absolute real embedding of the fundamental unit, for signature \((1,1)\)) obeys
\[
 {\rm Reg}(H)\ge(8/5-\gamma)\log X-2\log p .
\]
For polynomial-height or more generally subexponential-in-\(n\) isolated owners, this gives \({\rm Reg}(H)\ge(8/5-o(1))\log X\). The threshold is ineffective through the Subspace Theorem. The formula is equally valid for either parity.

## 2. Inverse interpolation and a five-coordinate Subspace inequality

Suppose, to the contrary, that infinitely many of these rows have a unit with \(1<R\le X^{8/5-\gamma}/p^2\). Multiplying the unit by \(-1\) if necessary, make its real embedding positive. Its inverse \(\psi=\epsilon^{-1}\) has real value \(1/R\); its two conjugate complex values have modulus \(\sqrt R\), by the absolute norm-one identity. Write
\[
 \psi=(A+B\theta+C\theta^2)/J,\qquad A,B,C\in\mathbb Z.
\]
Such integer coefficients exist since \(J\) annihilates the quotient of the maximal order by \(\mathbb Z[\theta]\). Put \(X=2^{3j+s}\), \(s\in\{0,1,2\}\), \(t=2^j\), and \(\alpha=(2d\,2^s)^{1/3}\); fix one of the finitely many \(d,s\) classes along the countersequence. Here \(\alpha\) has degree exactly three, since \(v_3(2d\,2^s)=1\). The real root \(\theta_0\) and the other two roots have size and mutual separations comparable to \(t\), and the real root expansion is
\[
 \theta_0=-\alpha t+\frac d{\alpha t}+O_d(t^{-5}),\qquad
 \theta_0^2+2d=\alpha^2t^2+\frac{d^2}{\alpha^2t^2}+O_d(t^{-4}). \tag{2}
\]
The first follows by substitution of the displayed first two terms into the cubic (residual \(O(t^{-3})\), derivative comparable to \(t^2\)); squaring gives the second. Vandermonde interpolation of the three conjugate values, each of absolute value at most \(\sqrt R\), gives, on setting \(U=J\sqrt R\),
\[
 |A|\ll_d U,\qquad |B|\ll_d U/t,\qquad |C|\ll_d U/t^2.
\]
In particular our upper hypotheses imply
\[
 J\ll_d t^{2/5-3\eta},\qquad
 U\ll_d t^{12/5-3\gamma/2},\qquad |C|\ll_d t^{2/5-3\gamma/2}. \tag{3}
\]
All implicit constants here and below may depend on the fixed \(d,s,\eta,\gamma\).

First dispose of \(C=0\) along infinitely many rows. The maximal basis from the mirror theorem has \(\beta\)'s quadratic coefficient \(1/J\). Thus an integral element with zero quadratic coefficient belongs to \(\mathbb Z+\mathbb Z\theta\); write \(\psi=a+b\theta\), \(a,b\in\mathbb Z\), \(b\neq0\) (a nonrational unit). Its norm has magnitude one, so \(|G_h(a,-b)|=1\), with \(G_h\) the homogenization of \(G\). The same two-term real root approximation and three-coordinate Subspace inequality of the index theorem apply to arbitrary integers \(a,b\neq0\) with this binary cubic value, without an assumption about the generated order's index: the product is \(\ll |b|^3t^{-5}+t^{-2}\). Indeed \(|a/(-b)-\theta_0|\ll 1/(|b|^3t^2)\), and one applies the archimedean forms consisting of the two-term approximation form and the other two coordinates of \((ta,t^2(-b),-b)\), together with the coordinate forms at 2. Here \(|b|\ll\sqrt R/t\ll t^{7/5}\), so the product is a negative power of \(t\); the vector norm is at most a fixed power of \(t\). The Subspace Theorem would force a fixed rational linear relation on infinitely many of these vectors. Dividing by \(t^2(-b)\) and taking limits gives a rational relation between \(1\) and \(-\alpha\); the two leading coefficients vanish by irrationality, then the last one vanishes, a contradiction.

Hence we may take \(C\neq0\). Set \(A_0=A-2dC\). The exact real unit identity is
\[
 A_0+B\theta_0+C(\theta_0^2+2d)=J/R . \tag{4}
\]
For the integer vector
\[
 (x_1,x_2,x_3,x_4,x_5)
 =(t^2 A_0,t^3 B,t^4 C,tB,C)
\]
take the independent archimedean algebraic linear forms
\[
 L_1=x_1-\alpha x_2+\alpha^2 x_3+(d/\alpha)x_4+(d^2/\alpha^2)x_5,
 \quad x_2,\quad x_3,\quad x_4,\quad x_5,
\]
and at 2 take the five coordinate forms. By (2)–(4),
\[
 |L_1|\ll Jt^2/R+U t^{-4}.
\]
The archimedean product of the other four coordinates is \(\ll U^4 t^2\), since their respective absolute sizes are \(O(U t^2),O(U t^2),O(U),O(U/t^2)\). The product of the five 2-adic coordinate absolute values is at most \(t^{-10}\), because \(t=2^j\) and all coefficients are integers. The complete product is therefore
\[
 \ll J^5 R t^{-6}+J^5 R^{5/2}t^{-12}
 \ll t^{-9\eta-3\gamma}+t^{-15\gamma/2}.
 \tag{5}
\]
The last inequality uses \(J^2 R\ll t^{24/5-3\gamma}\) and (3). The vector norm is at most \(O(Ut^2)\), a fixed power of \(t\). Thus (5) is a negative power of that norm on all sufficiently late rows.

Apply the classical 2-adic Subspace Theorem (e.g. Schlickewei, *The p-adic Thue–Siegel–Roth–Schmidt theorem*, Arch. Math. 29 (1977), 267–270). In this and all subsequent uses, for a primitive formulation one divides by the integer coefficient gcd \(g\): for \(k\) forms at each of the archimedean and 2-adic places the product is divided by \(g^k|g|_2^k\ge1\), while the vector norm does not increase. Scaling back preserves every rational linear subspace. The theorem gives finitely many proper rational subspaces for the five-coordinate vectors. On one infinite subsequence we therefore have a fixed nonzero rational relation
\[
 c_1t^2 A_0+c_2t^3 B+c_3t^4 C+c_4tB+c_5C=0. \tag{6}
\]
A second approximation argument will rule out every possible relation.

## 3. Eliminating all proper subspaces

We first record a consequence of (3)–(4): there cannot be infinitely many of the rows with
\[
 B/C=\rho t+\rho'/t+O(t^{-3}), \qquad \rho,\rho'\in\mathbb Q
 \text{ fixed}. \tag{7}
\]
Indeed inserting (7) and (2) into (4) gives
\[
 A_0/C=\lambda t^2+\mu+O(t^{-2})+J/(RC),
 \qquad
 \lambda=\alpha\rho-\alpha^2,\quad
 \mu=\alpha\rho'-(d/\alpha)\rho .
\]
The coefficient \(\lambda\) is irrational since \(\alpha\) has degree three. Apply the three-coordinate Subspace Theorem with vector \((A_0,t^2 C,C)\), archimedean forms \((A_0-\lambda t^2 C-\mu C,t^2 C,C)\), and 2-adic coordinate forms. Their product is
\[
 \ll |C|^3 t^{-2}+J |C|^2/R
 \ll |C|^3t^{-2}+J^3t^{-4},
\]
where we used \(|C|\ll J\sqrt R/t^2\). This is a negative power of \(t\) by (3), and the vector norm is polynomial in \(t\). A fixed proper rational subspace on an infinite subsequence, divided by \(t^2C\), now gives at the limit a rational relation on \(\lambda,1\), since \(J/(R|C|t^2)\ll J/t^2=o(1)\). Irrationality makes its first two coefficients vanish, then its third vanishes. This proves the claim (7); it also disposes of the possibility \(B=0\) infinitely often.

Return to (6). If \(c_1\ne0\), divide (6) by \(c_1t^2\) and eliminate \(A_0\) from (4). With \(r_i=c_i/c_1\) this gives
\[
 B\bigl(\theta_0-r_2t-r_4/t\bigr)
 +C\bigl(\theta_0^2+2d-r_3t^2-r_5/t^2\bigr)=J/R.
\]
By (2) the first parenthesis has nonzero leading coefficient \(-\alpha-r_2\). Division therefore gives
\[
 B/C=\rho t+O(t^{-1})+O(J/(Rt|C|)),\qquad
 \rho=\frac{\alpha^2-r_3}{\alpha+r_2}.
\]
Here \(\rho\) is irrational, as a rational value would furnish a nonzero quadratic equation over \(\mathbb Q\) for \(\alpha\). Apply the two-coordinate Subspace Theorem to \((B,tC)\) with archimedean forms \(B-\rho tC,tC\) and 2-adic coordinate forms. The product is
\[
 \ll |C|^2/t+J |C|/(Rt)
 \ll |C|^2/t+J^2/(\sqrt R\,t^3).
\]
It is a negative power of \(t\), again by (3) and \(R>1\); vector norm is polynomial in \(t\). A proper rational subspace in dimension two is a line. The ratio \(B/(tC)\) tends to the irrational \(\rho\) because the error \(J/(Rt^2|C|)\) tends to zero by (3), ruling out infinitely many vectors on a fixed rational line. This excludes \(c_1\ne0\).

If \(c_1=0\), (6) is
\[
 (c_2t^3+c_4t) B+(c_3t^4+c_5)C=0.
\]
If \(c_2\ne0\), division and rational Laurent expansion express \(B/C\) in precisely the forbidden form (7) with fixed rational coefficients. If \(c_2=0\) but \(c_4\neq0\), then \(B/C=-(c_3/c_4)t^3-(c_5/c_4)t^{-1}\). A nonzero \(c_3\) is impossible since \(|B/C|\le |B|\ll U/t=O(t^{7/5})\); otherwise (7) applies. Finally if \(c_2=c_4=0\), then \(c_3t^4+c_5=0\) because \(C\ne0\), impossible for infinitely many increasing \(t\) unless \(c_3=c_5=0\), contrary to nontriviality of (6).

Every proper subspace has now been excluded on an infinite subsequence. This contradicts (5), completing the proof of (1).

## Scope

This inverse-unit argument improves the elementary house lower bound by using the small real embedding of the inverse unit, the dyadic expansion, and a second Subspace Theorem step to remove the entire exceptional rational-subspace family. It does not assume that any small index generator exists, and supplies no upper bound on the regulator. Thus it does not prohibit actual singleton square owners, even in the small-height range for \(p\).


## 4. Uniform threshold and arbitrary actual repeated parts

The same proof gives the sharper uniform statement
\[
 R>X^{-\gamma}\min\{X^2/J^5,\ X^{8/5}/J^2\}                         \tag{8}
\]
for every nontrivial unit \(\epsilon\) of the +3 mirror cubic at sufficiently large \(n\), without a smallness hypothesis on \(p\). The bound is meaningful whenever the right side exceeds one. Moreover it holds in all the irrational-leading-coefficient cases of the [fixed signed shift mirror theorem](fixed-signed-dyadic-mirror-index-gap.md), for arbitrary repeated parts, with its actual index \(J\).

More explicitly, fix a positive odd integer \(c\) and \(\sigma=\pm1\), and write
\[
 2^n+\sigma c=z^2T>0,\qquad T>0\text{ squarefree},
\]
where \(z\) is the positive square-part root, not assumed prime. Define \(X=2^{(n+v)/2}, d=2^v c,\ v=n\bmod2\) and \(G(Z)=Z^3+3\sigma d Z+2dX\). Then \(X^2+\sigma d=2^v z^2T\). The signed mirror theorem (or its sign-reversed polynomial via \(Z\mapsto -Z\)) proves irreducibility for large \(n\) and
\[
 J=[\mathcal O_H:\mathbb Z[\theta]]\asymp_c z .
\]
Fix those finitely many parity and \(s=\log_2 X\bmod3\) classes for which the leading coefficient \(\alpha=(2d\,2^s)^{1/3}\) is irrational (hence it has degree exactly three). On every such class, for every \(\gamma>0\), (8) holds for all sufficiently large \(n\). The threshold is uniform over all the repeated parts \(z\).

Here are the details of the extension rather than an appeal to unchanged powers. Assume the reverse inequality to (8) on infinitely many rows. With \(X=2^s t^3,\ t=2^j\), it gives directly
\[
 J^5 R\ll_c t^{6-3\gamma},\qquad
 J^2 R\ll_c t^{24/5-3\gamma}.
\]
Since \(R>1\), these imply
\[
 J\ll_c t^{6/5},\qquad U=J\sqrt R\ll_c t^{12/5-3\gamma/2},
 \qquad |C|\ll_c t^{2/5-3\gamma/2}.                                 \tag{9}
\]
The signed real root and square expansions are now
\[
 \theta_0=-\alpha t+\frac{\sigma d}{\alpha t}+O_c(t^{-5}),\qquad
 \theta_0^2+2\sigma d
   =\alpha^2 t^2+\frac{d^2}{\alpha^2 t^2}+O_c(t^{-4}).
\]
Use \(A_0=A-2\sigma d C\); the sign change \(\sigma d\) in the first term just changes the corresponding fixed algebraic coefficients of the Subspace forms. The main five-coordinate product bound remains \(J^5 R t^{-6}+J^5 R^{5/2}t^{-12}\), now \(O_c(t^{-3\gamma}+t^{-15\gamma/2})\).

For the second approximation steps the only potentially larger denominator terms are \(J^2/(\sqrt R\,t^3)\) and \(J^3/t^4\); by (9) and \(R>1\) these are respectively \(O_c(t^{-3/5})\) and \(O_c(t^{-2/5})\). All other product terms use the same \(|C|\ll_c t^{2/5-3\gamma/2}\) as before. All ratios used for irrationality take limits exactly as before (in particular \(J/(Rt^2|C|)=o(1)\) for \(C\ne0\)); the rational coefficients in each exceptional subspace still lead to an irrational expression of degree at least two in the sense that a rational value would imply a nonzero polynomial of degree at most two vanishing at the cubic \(\alpha\). The estimates \(|B|\ll_c t^{7/5}\) also remain valid.

It remains to justify the linear-element case \(C=0\) without assuming the explicit +3 maximal basis. At every prime \(\ell\nmid6d\) with \(j_\ell=v_\ell(J)>0\), the signed mirror theorem's local double/simple-root decomposition gives two conjugate roots \(\theta_r,\theta_s\) with unit difference at \(\ell\). If \((A+B\theta)/J\) is integral, their value difference forces \(v_\ell(B)\ge j_\ell\), and then integrality of either value forces \(v_\ell(A)\ge j_\ell\) since \(\theta\) is integral. At bad primes dividing \(6d\), the powers of those primes in \(J\) may grow when the row has high valuation, but only the prime 3 outside the fixed shift can have unbounded row valuation: primes dividing \(2d\) have bounded actual valuation in \(X^2+\sigma d\). If \(3\nmid d\) and the row is highly divisible by 3, the reduction of the cubic is inseparable, so the preceding unit-difference argument is unavailable there. However the discriminant bound of the signed mirror theorem gives \(|\operatorname{disc}\mathcal O_H|_3\) uniformly bounded in valuation. We can instead use the conductor-free integral linear subspace bound: for any fixed bad prime \(\ell\), at least one pair of conjugate roots has \(\ell\)-adic difference of valuation bounded solely in terms of \(c\), because the coefficient \(3\sigma d\) is fixed and nonzero. Indeed if all three pairwise differences had valuation \(>K\), then the zero trace would imply each root valuation \(>K-v_\ell(3)\); the sum of pairwise products would have valuation \(>2(K-v_\ell(3))\), contradicting its fixed value \(3\sigma d\) for sufficiently large \(K\). (Valuations here are normalized by \(v_\ell(\ell)=1\) on an algebraic closure.) Integrality of the two conjugate values thus gives \(v_\ell(B/J)\ge-K\), and integrality of either value gives \(v_\ell(A/J)\ge-K\). As there are only finitely many bad primes, all linear integral elements can be written \((a+b\theta)/J_*\) with integers \(a,b\) and a single effectively bounded positive integer \(J_*\) depending only on \(c\), independent of \(J\). For a nontrivial unit with \(C=0\), \(b\neq0\) and \(|G_h(a,-b)|=J_*^3\), a fixed bounded nonzero norm. The prior three-coordinate binary form argument applies to these same bounded values, since \(|b|\ll_c \sqrt R/t\ll_c t^{7/5}\) and \(\alpha\) is irrational; it gives the same contradiction.

This proves (8) in all claimed cases. In terms of the actual square part it implies, with any fixed arbitrarily small loss \(\gamma'>0\),
\[
 R>X^{-\gamma'}\min\{X^2/z^5,\ X^{8/5}/z^2\}
\]
eventually on the irrational-leading classes; the factor \(J/z\asymp_c1\) is absorbed into the arbitrarily small loss. It is thus nontrivial for \(z\le X^{2/5-\eta'}\) with any fixed \(\eta'>0\) and sufficiently small \(\gamma'\), and recovers (1) with an arbitrarily small adjustment of the exponent loss in the stated small-\(p\) range. The rational \(\alpha\) classes are not covered by this unit theorem: unlike the p-index-free generator theorem, a unit can have generated-order index divisible by the owner. In particular rational leading Puiseux coefficients can supply exact small norm identities, so no rational-class extension is inferred.
