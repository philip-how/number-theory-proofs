
# Exact fundamental units in the rational-leading signed ±1 mirror classes

AI-assisted partial theorem, 29 December 2026. This supplies the explicit complementary unit result in two of the rational-leading-coefficient classes that the irrational-leading inverse-unit theorem does not cover. The final section proves unrestricted maximal-order fundamentalness regardless of the repeated part. It does not assert squarefree infinitude.

## 1. Explicit unit and elementary small-repeated-part proof

For \(\sigma=\pm1\), put \(2^n+\sigma=z^2T>0\) with \(T\) squarefree, \(v=n\bmod2\), \(d=2^v\), \(X=2^{(n+v)/2}\), and
\[
 F(Z)=Z^3+3\sigma d Z-2dX,\qquad E=\mathbb Q(\theta),\quad F(\theta)=0.
\]
Use the signed mirror theorem for irreducibility for large \(n\), its single real root \(\theta_0\), and \(J=[\mathcal O_E:\mathbb Z[\theta]]\asymp z\). Assume we are in one of the rational-leading classes, i.e.
\[
 M=(2dX)^{1/3}\in\mathbb Z
\]
(equivalently the exponent of 2 in \(2dX\) is divisible by three). In the notation \(n=2m+v\), this means \(m\equiv2\pmod3\) if \(v=0\) and \(m\equiv0\pmod3\) if \(v=1\). The element
\[
 \beta=\frac{M^2-\sigma d-M\theta}{d}
\]
is an algebraic integer for sufficiently large \(n\): \(d\in\{1,2\}\) and \(d\mid M\). Write \(W=M-\sigma d/M\). Direct substitution gives
\[
 F(W)=-\sigma d^3/M^3,\qquad
 \operatorname{Norm}_{E/\mathbb Q}\beta=(M/d)^3 F(W)=-\sigma.
\]
Thus \(\beta\) is a unit. The real root expansion (by the mean value theorem from the residual at \(W\)) gives
\[
 \theta_0-W=\frac{\sigma d^3}{3M^5}(1+O(M^{-2})),
 \qquad
 |\beta_0|=\frac{d^2}{3M^4}(1+O(M^{-2})).
\]
Consequently \(\beta\) is a nontrivial unit whose inverse real absolute value is asymptotic to \(3M^4/d^2\).

**Claim.** If the full repeated-part root satisfies \(z=o(X^{1/3})\), then for all sufficiently large such rows \(\beta\) generates the unit group modulo the signs. In particular the precise regulator on this class is
\[
 \operatorname{Reg}(E)=\log(1/|\beta_0|)
        =4\log M+\log(3/d^2)+O(M^{-2}).
\]
The same argument works under a sufficiently small absolute constant bound \(z\le c_0 X^{1/3}\).

Indeed, if \(\beta\) were a proper power of a unit modulo sign, the rank-one unit group would give \(\beta=\pm\epsilon^{-k}\) for a fundamental unit whose positive real absolute value is \(R>1\), and some integer \(k\ge2\). Then \(R=|\beta_0|^{-1/k}=O(M^2)\). The integral inverse unit \(\epsilon^{-1}\) has conjugate moduli \(1/R,\sqrt R,\sqrt R\), so its house is \(O(M)\). Write
\[
 \epsilon^{-1}=(A+B\theta+C\theta^2)/J,\qquad A,B,C\in\mathbb Z.
\]
The root differences are comparable to \(M\); Vandermonde interpolation bounds \(|C|\ll J/M=o(1)\) because \(J\asymp z=o(X^{1/3})\). Thus \(C=0\).

As in the arbitrary repeated-part inverse-unit theorem, every integral linear element of this fixed-shift mirror field has bounded denominators, independently of the row and of \(J\). At every good prime \(\ell\nmid6d\) dividing \(J\), two conjugate roots with unit difference force integrality of both coefficients \(A/J,B/J\). At a fixed bad prime, some pair of conjugate roots has difference of bounded valuation, by zero trace and the fixed nonzero coefficient \(3\sigma d\); integrality of the two values therefore bounds the denominators of \(A/J,B/J\) at that prime by an absolute constant. Hence
\[
 \epsilon^{-1}=(a+b\theta)/J_*,\qquad a,b\in\mathbb Z,
\]
with a fixed bounded positive denominator \(J_*\). Here \(b\ne0\) because the rational units are only \(\pm1\), and interpolation gives \(|b|=O(1)\) from the house \(O(M)\). Its norm implies \(|F_h(a,-b)|=J_*^3\), a bounded nonzero value for the binary homogenization \(F_h\). Put \(u=a/(-b)\). Scaling the cubic as in the mirror index theorem gives \(u/M\to1\) and, using the derivative comparable to \(M^2\),
\[
 |u-\theta_0|=O(1/(|b|^3 M^2)).
\]
Since \(\theta_0=M+O(M^{-1})\), this implies \(|b||u-M|=o(1)\). But \(M,a,b\) are integers, so \(u=M\) for sufficiently large \(M\). Then \(|F_h(a,-b)|=3dM|b|^3\) is unbounded because \(b\neq0\), contradiction.

The proof rules out all proper-power roots of the explicit unit and hence identifies a fundamental unit, without assuming the field is monogenic. It is a specific rational-leading phenomenon: in general fixed signed odd shifts the odd factors of \(d\) prevent the displayed normalization from being automatically integral. No fundamental-unit formula is asserted for those other classes.



## 2. Larger repeated parts: every fixed proper-power root is excluded

The preceding small-repeated-part hypothesis can be relaxed from \(z=o(X^{1/3})\) to
\[
 z\le X^{2/3-\eta}\quad\text{for any fixed }\eta>0.             \tag{1}
\]
The proof has an elementary bound on the possible power exponent, followed by a dyadic-denominator approximation eliminating each bounded exponent. The threshold in this stronger maximal-order statement is ineffective, via Ridout's extension of Roth's theorem to restricted denominators [D. Ridout, Mathematika 4 (1957), 125–131](https://doi.org/10.1112/S0025579300001182).

First every nontrivial maximal-order unit with real absolute value \(R>1\) satisfies
\[
 R\gg M^4/J^2.                                               \tag{2}
\]
Indeed if \(R\le c_1 M^4/J^2\) with a sufficiently small absolute constant \(c_1>0\), its inverse \((A+B\theta+C\theta^2)/J\) has house \(\sqrt R\), and interpolation bounds \(|C|\ll J\sqrt R/M^2\ll\sqrt{c_1}\), forcing \(C=0\). The bounded-denominator linear-element argument of §1 then gives inverse \((a+b\theta)/J_*\), with \(b\ne0\) and \(|b|\ll \sqrt R/M\ll\sqrt{c_1}M/J\), and \(|F_h(a,-b)|=J_*^3\). As before for \(u=a/(-b)\), the fixed nonzero bounded norm yields \(|u-\theta_0|\ll 1/(|b|^3M^2)\). Since \(\theta_0-M=O(M^{-1})\),
\[
 |b|\,|u-M|\ll \sqrt{c_1}/J + O(1/(|b|^2M^2)).
\]
This is less than one for large \(M\) and sufficiently small fixed \(c_1\). The integral numbers \(a,b,M\) then force \(u=M\), incompatible with \(|F_h(a,-b)|=3dM|b|^3\). This proves (2) (also when its right hand side is small, since \(R>1\)).

Let \(u_0\) denote the positive-real unit \(-\sigma\beta\), of norm one. If it is a proper \(k\)-th power of an absolute-real-positive unit \(\epsilon_0\) (in its real embedding it is less than one), then \(k\ge2\), \(u_0=\epsilon_0^k\) as algebraic units, and \(R=|\epsilon_0|^{-1}\) satisfies
\[
 R^k=|u_{0,\mathrm{real}}|^{-1}\sim 3M^4/d^2.
\]
For repeated parts in (1), \(J\asymp z\ll M^{2-3\eta}\), so (2) forces \(R\gg M^{6\eta}\). The possible integer \(k\) is thus bounded in terms of \(\eta\) along these rows. It suffices to show that for every fixed integer \(k\ge2\), \(u_0\) is not such a \(k\)-th power for all sufficiently large rows, even without any bound on the repeated part.

For \(k\ge3\), suppose such a power along infinitely many rows. The complex roots of \(F\) are \(M\zeta_3^{\pm1}+O(M^{-1})\), by the same scaled root expansion (or direct substitution and the derivative bound there). The complex conjugates of \(u_0=-\sigma(M^2-\sigma d-M\theta)/d\) therefore have modulus
\[
 \frac{\sqrt3}{d}M^2(1+O(M^{-2})).
\]
The complex conjugates of \(\epsilon_0\) have this modulus to the power \(1/k\); the real value of \(\epsilon_0\) is \(O_k(M^{-4/k})\). Thus the integer second elementary symmetric coefficient \(b\) of the three conjugates of \(\epsilon_0\) obeys
\[
 b=\left(\frac3{d^2}\right)^{1/k} M^{4/k}
                   +O_k(M^{4/k-2}+M^{-2/k}).                 \tag{3}
\]
Indeed the product of the two complex conjugates is their squared modulus, and the real-complex cross terms have absolute value \(O_k(M^{-4/k}M^{2/k})\).

Write \(M=2^j,\ j=k\ell+s,\ 0\le s<k\), and fix one class \(s,d,\sigma\) along a proposed infinite subsequence. Divide (3) by the integral dyadic denominator \(Q=2^{4\ell}\). It gives rational approximations \(b/Q\) to the fixed algebraic number
\[
 \lambda=(3\cdot2^{4s}/d^2)^{1/k}
\]
with absolute error \(O_k(M^{-2}+M^{-6/k})\). The number \(\lambda\) is irrational because its 3-adic valuation is \(1/k\), not the integer valuation of a rational. Since \(Q\asymp_k M^{4/k}\) and
\[
 \min(2,6/k)>4/k\qquad(k\ge3),
\]
the error is \(O_k(Q^{-1-\delta_k})\) for some fixed \(\delta_k>0\). Even if the fraction is not reduced, its reduced denominator \(q\) is a power of two, with \(q\le Q\). The error is \(O_k(q^{-1-\delta_k})\), and the reduced denominators must be unbounded along any infinite sequence of approximations tending to the fixed irrational \(\lambda\). Ridout's restricted-denominator theorem rules this out (use a slightly smaller positive exponent loss to absorb the constant). Thus no fixed \(k\ge3\) can give a proper power along arbitrarily large rows.

For \(k=2\) use exact trace identities in place of the borderline exponent in (3). Put \(H_0=M^2/d\). From the zero trace and second symmetric coefficient \(3\sigma d\) of \(\theta\), direct computation gives trace and second symmetric coefficient of \(u_0=-\sigma\beta\):
\[
 P=3-3\sigma H_0,\qquad Q_0=3H_0^2-3\sigma H_0+3.
\]
Suppose \(u_0=\epsilon_0^2\), and let \(a,b,s_0\) be the integer trace, second symmetric coefficient and norm \(s_0=\pm1\) of \(\epsilon_0\). Squaring the three conjugates gives
\[
 a^2-2b=P,\qquad b^2-2a s_0=Q_0.
\]
Its real embedding is \(O(M^{-2})\) and complex moduli \(O(M)\), hence \(|a|=O(\sqrt{H_0})\). It follows that \(b^2=3H_0^2+O(H_0)\) and, after fixing one sign on a subsequence, \(b=\pm\sqrt3 H_0+O(1)\). Therefore
\[
 a^2=(\pm2\sqrt3-3\sigma) H_0+O(1).
\]
A negative leading coefficient is impossible for large \(H_0\). In a positive branch that coefficient \(K_0\) is irrational and \(\sqrt{K_0/d}\) is irrational as well. Taking square roots gives
\[
 \left||a|/M-\sqrt{K_0/d}\right|=O(M^{-2}).
\]
Again the reduced rational denominator divides the dyadic \(M\), so Ridout's theorem excludes infinitely many such approximations.

This rules out every fixed \(k\ge2\). Under (1) the possible exponent is bounded, so for all sufficiently large such rows the explicit \(\beta\) is fundamental modulo signs, with the exact regulator formula from §1. Neither the norm nor the sign of a potential root has been assumed beyond its positive real embedding: replacing a generating unit by its sign-adjusted inverse permits precisely this formulation \(u_0=\epsilon_0^k\).

Finally, the same explicit \(\beta\) is a fundamental unit of the nonmaximal order \(\mathbb Z[\theta]\) for all sufficiently large rows of these rational-leading classes, with no repeated-part size bound and with an effective proof. It belongs to this order by its displayed linear formula, and its inverse does as well because it is an order element of norm \(\pm1\) (its inverse is an integral polynomial in it by its monic characteristic polynomial). The unit group of an order has the same rank one as the maximal order. If \(\beta\) were a proper power of an order unit, its root would have inverse house \(O(M)\) exactly as in §1. Interpolation in the basis \(1,\theta,\theta^2\) now gives zero quadratic coefficient with denominator one, and a bounded nonzero linear coefficient; the same integer-\(M\) comparison and bounded binary norm contradiction apply. Thus the order regulator is exactly \(\log(1/|\beta_0|)\) unconditionally. The stronger maximal-order statement does not claim such a formula at repeated parts with \(z\) arbitrarily close to \(X\).



## 3. Removing the repeated-part hypothesis entirely by a complex logarithmic form

In fact the explicit unit \(\beta\) is fundamental in the maximal order for **all sufficiently large actual signed ±1 rational-leading rows**, regardless of the repeated-part size. A two-logarithm lower bound makes the proper-power exponent uniformly bounded even when the field discriminant is small.

Keep \(u_0=-\sigma\beta\) as a positive-real unit of norm one, with real conjugate \(u_1>0\) of order \(M^{-4}\). Write \(u_2,u_3\) for its complex-conjugate values, labeled so that their corresponding \(\theta\)-roots tend, after division by \(M\), to \(\zeta_3,\bar\zeta_3\) respectively. The same expansions as above give the ratio
\[
 \frac{u_2}{u_3}
   =\frac{1-\zeta_3}{1-\bar\zeta_3}+O(M^{-2})
   =\xi+O(M^{-2}),
\]
where \(\xi\) is a fixed primitive sixth root of unity with argument \(-\pi/3\). This ratio is **never exactly \(\xi\)** for sufficiently large rows. For if it were, \(\xi+\xi^{-1}=1\) would give
\((u_2+u_3)^2=3u_2u_3=3/u_1\) by the norm-one identity. Writing \(P=u_1+u_2+u_3\in\mathbb Z\) would yield the monic rational cubic
\[
 u_1^3-2P u_1^2+P^2u_1-3=0.
\]
But \(u_1\) is a nonrational degree-three unit of norm one (its real value tends to zero but is nonzero), whose monic minimal polynomial has constant coefficient \(-1\). Two monic cubics having the same degree-three root must coincide, which is impossible.

Now suppose \(u_0=\epsilon_0^k\) for a unit of positive real embedding and integer \(k\ge2\). Put \(w=\epsilon_2/\epsilon_3\) for its complex-conjugate ratio; this algebraic number has absolute value one. Then \(w^k=u_2/u_3\), so \(w\neq1\) for large rows, and \(w^k\neq\xi\) by the preceding argument. Choose principal imaginary logarithms of \(w\) and of \(\xi\). Since \(\xi\) is a sixth root of unity, there is an integer \(m\equiv1\pmod6\), with \(|m|=O(k)\), such that the nonzero linear form
\[
 \Lambda=k\log w-m\log\xi
\]
has absolute value \(O(M^{-2})\). Indeed one chooses the multiple of \(2\pi i\) that makes the angle difference tend to zero, and uses the displayed ratio estimate. Its exponential is \(w^k/\xi\neq1\), so the form is nonzero.

The number field containing \(w,\xi\) has degree at most twelve (the cubic splitting field, with the quadratic cyclotomic field adjoined). The absolute logarithmic height satisfies
\[
 h(w)\le h(\epsilon_2)+h(\epsilon_3)=2h(\epsilon_0)
        =2h(u_0)/k=O((\log M)/k).
\]
Here \(h(u_0)=O(\log M)\) follows either from the three unit conjugates or their explicit size bounds. Also \(k\ll\log M\): nonrational algebraic units of degree at most three that are not roots of unity have absolute logarithmic height bounded below by a positive absolute constant, by Northcott's finiteness theorem and the height-zero characterization. The real value of \(\epsilon_0\) is strictly between zero and one, so it is not a root of unity. Thus \(\max\{1,h(w),|\log w|\}\ll(\log M)/k\), since the chosen logarithm has absolute value at most \(\pi\).

Use the classical complex Baker–Wüstholz bound ([A. Baker and G. Wüstholz, *Logarithmic forms and group varieties*, J. Reine Angew. Math. 442 (1993), 19–62](https://doi.org/10.1515/crll.1993.442.19)). In its fixed-degree, two-logarithm form, for a nonzero integral linear form \(b_1\log\alpha_1+b_2\log\alpha_2\) with bounded-degree nonzero algebraic arguments different from one and fixed determinations of their logarithms, it bounds its log absolute value below by
\[
 -C\,\max(1,h(\alpha_1),|\log\alpha_1|)
      \max(1,h(\alpha_2),|\log\alpha_2|)
      \log(2+\max(|b_1|,|b_2|)).
\]
The constant depends only on a bound for the containing field degree; this is the ordinary complex logarithmic-form theorem, not a real-positive variant. Multiplicative independence is not required for the nonzero form. Applying it to \(w,\xi\) and \(k,-m\), using the fixed root of unity and the preceding height estimates, gives
\[
 \log|\Lambda|\ge
 -C'\frac{\log M}{k}\log(2k).
\]
The upper estimate \(\log|\Lambda|\le-2\log M+O(1)\) therefore implies \(k\ll\log(2k)\). In particular all possible \(k\) are bounded by one absolute constant, independently of the repeated part and of \(n\).

Section 2's restricted-denominator argument rules out every fixed \(k\ge2\) for all sufficiently large rows, without a repeated-part restriction in that argument. Since there are now only boundedly many possible exponents, they are all excluded eventually. This proves unrestricted maximal-order fundamentalness on these rational-leading signed ±1 classes:
\[
 \boxed{\quad \operatorname{Reg}(E)
      =4\log M+\log(3/d^2)+O(M^{-2})\quad}
\]
with the fundamental unit explicitly \(\beta\) modulo signs. The eventual threshold remains ineffective via Ridout in the fixed-\(k\) exclusions. No fixed-shift squarefree conclusion is inferred; this is an exact unit-group determination of the actual moving mirror cubic together with the previous structural index formulas.



## 4. Exact local Picard kernels at every actual repeated good prime

A consequence of the unrestricted fundamental-unit determination is that, on these rational-leading signed ±1 classes, the unit groups of the explicit order \(R=\mathbb Z[\theta]\) and of its maximal order \(\mathcal O_E\) coincide. Thus no global unit quotient can remove any of the local conductor class factors.

For each actual repeated prime \(p>3\) of \(2^n+\sigma\), put \(h=v_p(2^n+\sigma)\ge2\), \(j=\lfloor h/2\rfloor\). The local split-simple/double-factor description in the signed mirror theorem gives
\[
 \mathcal O_E\otimes\mathbb Z_p=\mathbb Z_p\times\mathcal O_L,\qquad
 R\otimes\mathbb Z_p=\mathbb Z_p\times(\mathbb Z_p+p^j\mathcal O_L),
\]
where \(L\) is the quadratic étale algebra, split or unramified quadratic when \(h\) is even, ramified quadratic when \(h\) is odd. To see the second identity, the simple-factor and quadratic-factor polynomials have unit resultant, so their integral orders form a direct product. The quadratic order contains \(\mathbb Z_p\) and has index \(p^j\) in its maximal order by the exact local index formula. In any quadratic étale maximal order, division by the rational summand leaves a free rank-one \(\mathbb Z_p\)-module; the unique index-\(p^j\) submodule there is the image of \(p^j\mathcal O_L\). This gives the claimed order. Its conductor in the quadratic factor is \(p^j\mathcal O_L\): in the split and unramified cases this follows directly from the two coordinates or the unramified basis, and in the ramified case choose \(\pi\) with \(\pi^2=p u\), \(u\in\mathbb Z_p^\times\); the next larger ideal \((\pi^{2j-1})\) is not contained in the order.

The quotient of local maximal units by order units at this \(p\) is cyclic of order
\[
 \begin{cases}
 p^{j-1}(p-\chi_p),& h\text{ even},\\
 p^j,&h\text{ odd},
 \end{cases}
 \qquad
 \chi_p=\begin{cases}+1,&L\text{ split},\\-1,&L\text{ unramified field}.\end{cases}
\]
Indeed this quotient is \(\mathcal O_L^\times/(\mathbb Z_p^\times(1+p^j\mathcal O_L))\). In the split or unramified case its residue quotient is cyclic of order \(p-\chi_p\); the principal-unit part, by the \(p\)-adic logarithm, is \(p\mathcal O_L/(p\mathbb Z_p+p^j\mathcal O_L)\), cyclic of order \(p^{j-1}\). These coprime orders combine to a cyclic group. In the ramified case both residue unit groups are the same \(\mathbb F_p^\times\), and the logarithm is an isomorphism on \(1+\pi\mathcal O_L\) because \(v_p(\pi)=1/2>1/(p-1)\). The quotient is then \(\pi\mathcal O_L/(p\mathbb Z_p+p^j\mathcal O_L)\cong\mathbb Z/p^j\mathbb Z\), as \(\pi\mathcal O_L=p\mathbb Z_p+\pi\mathbb Z_p\) using \(\pi^2=p u\).

The standard conductor exact sequence of the order, with conductor ideal \(\mathfrak f\), is
\[
 \mathcal O_E^\times/R^\times\longrightarrow
 (\mathcal O_E/\mathfrak f)^\times/(R/\mathfrak f)^\times
 \longrightarrow \operatorname{Pic}(R)
 \longrightarrow \operatorname{Cl}(\mathcal O_E)\longrightarrow 1 .
\]
Its first term is now trivial by the exact fundamental-unit theorem. The finite residue quotient is the direct product of the local unit quotients, by the Chinese remainder theorem. In particular the cyclic factors just computed for all good repeated primes inject jointly into the order Picard group (as a subgroup of the kernel to the maximal class group), with no unit cancellation even if other repeated primes are present. The remaining local factors at 2 and 3 have not been computed here. This is an exact order-class consequence, not an assertion of the same torsion in the maximal class group and not a prohibition of actual square owners.
