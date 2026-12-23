# Global bounded multiplicity and gaps in consecutive ratio fields, all degrees

23 December 2026. *Research note; no priority claim.* This strengthens the [primitive ratio regulators and rank-one injectivity](consecutive-ratio-primitive-regulators.md) and [prime-degree global multiplicity](consecutive-ratio-prime-degree-multiplicity.md) results. These are mixed-field restrictions involving both kernels of consecutive integers, not criteria excluding isolated square owners.

## Statement

Fix any integer \(d>2\), set \(r=\varphi(d)/2\), and write
\[
 t_F=((F+1)/F)^{1/d},\qquad K_F=\mathbb Q(t_F)\subset\mathbb R
 \quad(F\in\mathbb Z_{>0}).
\]
All thresholds and constants below are effective and depend only on d.

For r=1 (d=3,4,6), eventual pairwise nonisomorphism was proved in the preceding note. For every r≥2, each field is isomorphic to at most \(2r=\varphi(d)\) of the fields \(K_F\) at sufficiently large F. More precisely there are at most two pairs in each of r conjugate orientation classes. Furthermore, if two sufficiently large F<G in the same orientation give the same field, then
\[
 (\log F)^2\ll_d (\log G)\log\log G.\tag{1}
\]
Consequently in any fixed comparable logarithmic-height band \(\log F\in[H,CH]\) with C fixed, each field has at most r occurrences for large H. In particular this applies to normalized shifted-factorial consecutive pairs with indices in a dyadic interval \([N,2N]\), even for a fixed finite menu of shifts (take a uniform fixed C).

## 1. All orientations, including cyclotomic intersections

Let \(K=\mathbb Q(t_F)\). Irreducibility of the positive rational binomial is as before: if a prime q|d made \((F+1)/F\) a qth power, coprimality would make the consecutive F,F+1 qth powers, impossible at large F. Their rational valuation vector together with d has gcd 1. The absolute value of the constant term of a monic proper factor of degree a would be \(((F+1)/F)^{a/d}\), rational only if d|a. The same verifies all pure divisor fields.

Isomorphic real fields can be identified as embedded subfields of the real numbers. An isomorphism must send a generating positive radical to the positive real root of its binomial or, for even d, its negative; either identifies the same real field.

Put \(t=t_F\) for one reference pair, \(L=\mathbb Q(\zeta_d)\), \(E=K\cap L\), \(h=[E:\mathbb Q]\), and \(M=KL\). Because L/Q is Galois, \([M:L]=[K:E]=m=d/h\). Indeed restriction of \(\operatorname{Gal}(M/K)\) to L has fixed field exactly E, and degree comparison gives the identity. The splitting field M over L has cyclic rotation group of order m, with generator \(\sigma_0:t\mapsto\zeta_d^h t\). Its fixed element \(t^m\) belongs to E, and has degree h by the divisor-binomial irreducibility just proved. Hence \(E=\mathbb Q(t^m)\). As a real subfield of the abelian cyclotomic field, E is totally real; a pure field of degree h>2 has nonreal embeddings. Therefore h≤2.

For any other pair with the same K, its radical \(t_G\) is an eigenvector of \(\sigma_0\): \(\sigma_0(t_G)=\zeta_d^{ha}t_G\) for some a modulo m. In the E-power basis \(1,t,\ldots,t^{m-1}\) this forces \(t_G=t^a\xi\) with \(\xi\in E\). As both dth powers are rational, \(\xi^d\) is rational. If h=1 then ξ is rational; if h=2, the real quadratic conjugate ξ' satisfies \((\xi'/\xi)^d=1\) and hence ξ'=±ξ. So ξ is rational or a rational multiple of \(t^m\). In all cases \(t_G=q t^b\) for rational q and some b coprime to d (the latter follows from degree d). The embeddings are therefore reindexed by multiplication by b modulo d. This preserves all the proper-periodic and primitive log subspaces; the real absolute log vectors depend on the orientation b only modulo sign. There are at most \(\varphi(d)/2=r\) such orientation classes, without a disjointness restriction.

## 2. A Chebyshev property of the primitive unit vectors

Recall from the [preceding ratio-regulator note](consecutive-ratio-primitive-regulators.md) the positive units
\[
 \beta_f=F((1+1/F)^{1/f}-1)^f,\quad
 \delta_F=\prod_{f\mid d}\beta_f^{\mu(d/f)}
\]
in the pure divisor fields and in K, respectively. All are integral with integral inverse. Each \(\delta_F\) has relative norm ±1 to every maximal proper pure subfield and lies in the primitive logarithm lattice \(\mathcal L_d^{\rm prim}\) of rank r. In all d embedding coordinates (without weights), write \(L(\gamma)=(\log|\sigma_j\gamma|)_{j\bmod d}\). The primitive projection \(E_d=\sum_{f\mid d}\mu(d/f)P_f\) is the orthogonal projector to the cosine modes of exact period d, where \(P_f\) averages modulo f. The norm identity \(N_{K/L_f}\beta_d=\pm\beta_f^{d/f}\) follows by rotating the dth radical in the defining difference; therefore \(P_fL(\beta_d)=\iota_f L_f(\beta_f)\), where \(\iota_f\) is periodic repetition, and
\[
 L(\delta_F)=E_d L(\beta_d).
\]
Within a common orientation, label embeddings by \(\theta_j=2\pi j/d\). Write \(u=t_F+t_F^{-1}>2\). The log vector of \(\beta_d=F(t_F-1)^d\) has entries
\(\log F+(d/2)\log t_F+(d/2)\log(u-2\cos\theta_j)\).
Since the primitive projection kills constants, the actual primitive vector is exactly
\[
 V(u)=\frac d2 E_d\big(\log(u-2\cos\theta_j)\big)_{j\bmod d}.
\]
To prove independence, let a nonzero real linear functional on this primitive subspace be written in its symmetric real Fourier coordinates, i.e. with primitive cosine frequencies \(m\) satisfying \(1\le m<d/2\), \(\gcd(m,d)=1\). There are r such frequencies. Its application to V is (up to fixed nonzero factors) a function
\[
 g(u)=\sum_m b_m C_m(u),\qquad
 C_m(u)=\sum_{j=0}^{d-1}\cos(m\theta_j)\log(u-2\cos\theta_j),
\]
where the real b_m are not all zero. As u→∞, each C_m tends to 0, since the sum of its cosine coefficients is zero.

Put \(\rho=(u-\sqrt{u^2-4})/2\in(0,1)\); equivalently \(\rho=1/t_F\). The elementary Poisson kernel identity
\[
 \frac1{u-2\cos\theta}=\frac{\rho}{1-\rho^2}
       \left(1+2\sum_{k\ge1}\rho^k\cos(k\theta)\right)
\]
and cosine orthogonality on the d labels imply
\[
 C_m'(u)=\frac{d\rho}{(1-\rho^2)(1-\rho^d)}
                  (\rho^m+\rho^{d-m}).
\]
All denominators are positive. Thus zeros of g' correspond to roots in (0,1) of the nonzero palindromic polynomial
\(P(\rho)=\sum_m b_m(\rho^m+\rho^{d-m})\).
The nonzero coefficients of P consist of the nonzero b_m in increasing-frequency order, followed by their reversal. Hence sign variation is at most 2(r−1). Descartes' rule bounds its positive roots with multiplicity by 2(r−1). The identity \(P(x)=x^dP(1/x)\) pairs roots in (0,1) with roots >1, preserving multiplicity; therefore there are at most r−1 roots in (0,1). Since u↦ρ is monotone, g' has at most r−1 zeros in (2,∞). If g had r distinct finite zeros, Rolle gives r−1 intervening derivative zeros plus another beyond the last zero (nonzero analytic g tends0 at infinity, so takes a nonzero interior extremum after its last listed zero). Contradiction.

Consequently the primitive vectors V at any r distinct u>2 are independent. Any smaller collection is also independent, since it can be extended with arbitrary distinct parameters to r such vectors. In particular distinct pairs in one orientation have independent actual primitive unit vectors whenever their number is at most r.

The same formula gives the expansion
\[
 V(F)=a(F)A+B+E(F),\quad
 a(F)=\log(u-2)=O_d(\log F),\quad
 A=\tfrac d2 E_d e_0,\quad
 E(F)=O_d(F^{-2}),
\tag{2}
\]
where \(e_0\) has only its j=0 coordinate 1, and B is fixed. All j≠0 terms have finite analytic limits at u=2, and \(u-2=(t_F-1)^2/t_F\asymp_d F^{-2}\).

## 3. A regulator bound within any saturated span of actual units

The previous tiny conjugate-ratio form is valid in any sublattice of the primitive unit lattice containing the particular actual vector, not just the entire primitive lattice. More explicitly, let \(W\subset H_d\) be spanned by k independent actual primitive unit vectors from a common field K, and let
\(\Gamma=\mathcal L_d^{\rm prim}\cap W\), a saturated full lattice in W of k-dimensional covolume Δ. The log map on positive units is injective. Choose independent shortest vectors in Γ via Minkowski's second theorem; their product of lengths is \(O_d(\Delta)\), their index I is \(O_d(1)\), and lengths bounded below absolutely in bounded degree. At the largest argument G, the actual vector has length \(O_d(\log G)\). Cramer's rule expresses I times that vector as a combination of the short vectors with coefficients \(O_d(\log G)\). The heights of their algebraic preimages (and their conjugate ratios) are bounded by a fixed multiple of the vector lengths, since these are units and finite heights vanish.

At a primitive embedding sending the actual radical to \(\zeta_d t_G\) the normalized conjugate ratio of \(\delta_G\) is the preceding note's nonconstant rational function \(G_d(t_G)/\overline G_d(t_G)\), times a root of unity of order dividing 2d. Raising to the bounded index and a fixed torsion power removes that constant. Its difference from 1 is nonzero and \(O_d(G^{-1})\), uniformly over the bounded powers. This yields the same complex linear-form argument as there: the product of modified height parameters (one per short vector, taking its conjugate ratio) is \(O_d(\Delta)\), the log coefficient bound \(O_d(\log\log G)\), with a log(−1) adjustment to select the small principal logarithm. [Matveev II, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314) gives
\[
 \Delta\gg_d \frac{\log G}{\log\log G}.\tag{3}
\]
The proof includes k smaller than r: nothing requires a basis of the entire primitive subspace.

We will use also a uniform size comparison for any two actual pairs in the same field K, with F the smaller and G the larger pair. From the mixed-kernel discriminant bound in the preceding note, \(|\Delta_K|\ll_d F^{2(d-1)}\); the analytic class-number formula and [Louboutin residue bound](https://doi.org/10.1006/jnth.2000.2545) give \(R_K\ll_d F^{d-1}(\log F)^{d-1}\). The primitive regulator lower bound at G implies \(R_K\gg_d\log G/\log\log G\), since all other components have uniformly positive covolume in bounded degree (Minkowski and the positive minimum for nontrivial unit heights). Hence
\[
 \log\log G\ll_d\log F.\tag{4}
\]

## 4. Exclude three in any orientation when r≥3

Suppose three distinct pairs in one orientation give K. Write F and G for the smallest and largest. By Section 2 their three primitive vectors are independent. Their Euclidean three-dimensional volume is at least the covolume Δ of the saturated rank-three lattice. But (2) and multilinearity of the exterior product give volume \(O_d((\log G)F^{-2})\), since a nonzero term can use at most one factor A and one factor B, and must therefore use at least one error factor. Comparing with (3) for G and then (4) gives
\[
 1\ll_d F^{-2}\log\log G\ll_d F^{-2}\log F,
\]
impossible for large F. This proves at most two in every orientation when r≥3, regardless of the relative sizes or gaps.

## 5. Exclude three in rank two, including opposite phase signs

Suppose r=2, so the two primitive frequencies are \(m<n<d/2\). The real Fourier coordinates of V are fixed common multiples of C_m and C_n. Their difference
\[
 w(u)=C_m(u)-C_n(u)
\]
has a finite nonzero limit as u→2: the j=0 singularities cancel; its derivative is positive by the Poisson formula because \(\rho^m+\rho^{d-m}>\rho^n+\rho^{d-n}\) for 0<ρ<1, and w(u)→0 as u→∞. Thus w(2)<0 (integrate the strictly positive derivative over any fixed bounded interval above 2).

The normalized coordinate \(x(F)=C_m(u)/w(u)\) satisfies \(x(F)=b_d\log F+O_d(1)\) with \(b_d>0\), since \(C_m(u)=\log(u-2)+O_d(1)\) and \(w(u)=w(2)+O_d(u-2)\). For two pairs F<G in one orientation, their vectors are independent by Section 2. The two-volume determinant upper from (2) improves to
\[
 O_d\big(\log G-\log F+(\log G)F^{-2}+1\big)
\]
because subtracting one column from the other makes the leading coefficient difference \(a(G)-a(F)=-2(\log G-\log F)+O_d(1)\). Comparison with (3) in their span, and (4) to absorb the error, gives
\[
 \log G-\log F\gg_d\frac{\log G}{\log\log G}.\tag{5}
\]

For t>1 near 1, let \(\lambda(t)\) be the small principal angle of the normalized conjugate ratio \((G_d(t)/\overline G_d(t))^{2d}\) from the preceding ratio-field note. It is real-analytic and nonconstant near 1 and vanishes there. Thus for some fixed integer j≥1 its first nonzero term gives \(|\lambda(t_F)|\asymp_d F^{-j}\). A conjugate orientation reverses its sign; there is no need to split such pairs into different log orientations.

Suppose three pairs \(F_1<F_2<F_3\) share the same orientation modulo sign. Their actual primitive unit vectors yield a nonzero integer relation by taking the three signed two-dimensional determinant minors divided by the lattice covolume. All minors are \(O_d(\log F_3)\) by (2), and covolume is \(\gg_d\log F_3/\log\log F_3\) by (3). Thus each coefficient is \(O_d(\log\log F_3)=O_d(\log F_1)\) by (4). The log relation is an exact multiplicative relation of positive units, by injectivity of the log map. Take its primitive conjugate ratio, raise to 2d to remove constant roots of unity, and take small angles. The same coefficients annihilate the angles modulo 2π, and since their weighted sum is \(O_d((\log F_1)F_1^{-j})=o(1)\), the angle equation is exact.

Divide each column of the resulting three-coordinate relation by its nonzero w coordinate (equivalently rescale each relation coefficient by w). It would make the three points
\[
 \big(x(F_i),y(F_i)\big),\qquad
 y(F_i)=\pm\lambda(t_{F_i})/w(u_i)
\]
collinear in the real plane. We have \(|y(F)|\asymp_d F^{-j}\), independent of sign. By (5) and the x asymptotic, the x coordinates increase strictly, the first slope has absolute value \(\gg_d|y(F_1)|/(x(F_2)-x(F_1))\), and the second slope has absolute value \(\ll_d|y(F_2)|/(x(F_3)-x(F_2))\). Their ratio (or simply the ratio of these lower and upper bounds, allowing the second slope to be zero) is at least
\[
 \gg_d
 (F_2/F_1)^j\frac{x(F_3)-x(F_2)}{x(F_2)-x(F_1)}
 \gg_d \frac{(F_2/F_1)^j}{\log\log F_2}\longrightarrow\infty,
\]
since (5) bounds the second gap from below by \(\gg\log F_2/\log\log F_2\), and the first is at most \(O(\log F_2)\). This contradicts collinearity even when some phases have opposite signs. Thus at most two pairs per orientation in rank two as well. Together with Section 1 the global count follows.

## 6. Strong two-row logarithmic gap

For completeness the same-field gap (5) can be strengthened for all r≥2. Suppose F<G share an orientation. Their two vectors are independent by Section 2. Let Γ be the saturated rank-two lattice in their span and Δ its covolume. Its lower bound is (3), and the index J of the sublattice generated by the two actual vectors satisfies
\[
 J\ll_d \log G/\Delta
\]
by (2) and the two-volume upper bound. A shortest nonzero vector w in Γ has length \(O_d(\sqrt\Delta)\) by Minkowski; let η be its positive primitive unit preimage. Then \(Jw=m_1 V(F)+m_2 V(G)\) with integer coefficients of size \(O_d(\|w\|\log G/\Delta)\) by Cramer's rule. Thus \(\eta^J=\delta_F^{m_1}\delta_G^{m_2}\).

At a primitive embedding σ the algebraic number \(\gamma=\sigma(\eta)/\bar\sigma(\eta)\) is not a root of unity. Here is a field argument also covering h=2. If it were torsion, then for some positive integer a the image \(\sigma(\eta^a)\) would be real. Extend σ to an automorphism of M=K L, choosing \(\sigma(t)=\zeta_d t\) and \(\sigma(\zeta_d)=\zeta_d^b\) with b a unit mod d. Let c be complex conjugation in M. The automorphism \(\tau=\sigma^{-1}c\sigma c\) fixes L (its Galois group is abelian) and sends t to \(\zeta_d^{-2b^{-1}}t\), hence has order \(d/\gcd(d,2)\). Since c fixes η and \(\sigma(\eta^a)\) was real, τ fixes \(\eta^a\). Its fixed intersection with K is contained in the pure quadratic divisor field when d is even, or Q when d is odd: for h=2 it generates \(\operatorname{Gal}(M/L)\) and the intersection is E; for h=1 this follows by comparing individual powers of t in the L-basis (only exponents 0 or d/2 can occur). In all cases \(\eta^a\) lies in a proper pure subfield. But a positive primitive unit has norm ±1 to every proper pure subfield by transitivity from maximal proper ones. Applied to \(\eta^a\) in that subfield its norm is a positive power of itself, forcing \(\eta^a=1\), and hence η=1, contrary to w≠0. So γ is nontorsion.

Take the conjugate ratio in the exact unit relation and raise to 2d to kill the fixed roots of unity. Its nonzero difference from 1 satisfies
\[
 0<|\gamma^{2dJ}-1|
 \ll_d (|m_1|+|m_2|)/F.
\]
Indeed the normalized angles of the two actual units, possibly with opposite signs, are \(O_d(F^{-1})\) and \(O_d(G^{-1})\); the triangle bound \(|e^{i\vartheta}-1|\le|\vartheta|\) does not require the combined angle to be small. On the other hand, degree-bounded Liouville height separation at this nonzero algebraic number, and \(h(\gamma)\ll_d\|w\|\), yield
\[
 -\log|\gamma^{2dJ}-1|\ll_d 1+J\|w\|.
\]
Combining,
\[
 \log F\ll_d 1+\frac{\log G}{\sqrt\Delta}
                     +\log\left(2+\frac{\log G}{\sqrt\Delta}\right)
 \ll_d \sqrt{(\log G)\log\log G},
\]
where (3) bounds Δ from below. This proves (1). In particular no two sufficiently large F,G with comparable logarithmic heights can share the same orientation in the same degree-d ratio field.

For normalized factorial rows the smaller entries \(n!/|c|\) or \(n!/|c|-1\) have log heights asymptotic to \(n\log n\) and are eventually distinct across the labels of a fixed finite menu. Thus their ratio fields have bounded global multiplicity and the stated sharper dyadic-band multiplicity. This gives no conclusion on the shifted-factorial kernel alone.
