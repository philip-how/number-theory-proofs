# A discriminant gap and finite binomial alternatives for genuine shifted-power cofactors

22 December 2026. This deduction uses the named, independently kernel-checked [bounded-degree truncated Vojta inequality](https://math.mit.edu/~drew/vojta/), specifically the comparator statement of truncated_height_inequality with its normalized log discriminant term. Its three-point specialization also supplies the ordinary fixed-integer abc bound used at the end. The deduction is not itself formalized. It adapts the [fixed shifted-power thin-set escape](shifted-power-cofactor-thin-set-escape.md) and the [shifted-factorial cover-field discriminant argument](factorial-cofactor-thin-set-escape.md#7-actual-square-owners-force-large-root-discriminant-in-cover-fields).

Fix \(A>1,c\ne0\) integers, \(0<\delta<1\), a number field \(K\), a smooth projective geometrically integral curve \(C/K\), a degree-\(d\ge2\) morphism \(f:C\to\mathbb P^1\), and an integer \(D\ge1\). At a positive divisor \(B\mid N=A^n+c>0\), put \(R=N/B\). Assume \(R\ge N^\delta\). Let \(P\in C(\overline K)\) satisfy \(f(P)=R\), with \([K(P):K]\le D\), and write \(F=K(P)\).

There are a constant \(\eta>0\), a finite field extension \(L/K\), and finitely many binomial factorizations \(G_i(T)H_i(T)=1+\lambda_i T^{m_i}\) over \(L\), along with fixed morphisms \(\phi_i:\mathbb P^1\to C\), such that for all sufficiently large \(n\) one of the following holds:

1. \(\log\operatorname{rd}(F)\ge\eta n\log A\), where \(\operatorname{rd}(F)=|\operatorname{Disc}(F/\mathbb Q)|^{1/[F:\mathbb Q]}\).
2. \(F\subseteq L\) in the given algebraic closure, and for one of the fixed factorizations,
\[
 s^{m_i}=A^n/(c\lambda_i),\quad
 P=\phi_i(s),\quad
 R=G_i(s)=f(\phi_i(s)),\qquad B/c=H_i(s).
\]
Here \(\deg G_i\ge d\), \(\deg G_i+\deg H_i=m_i\), and the possible sequences \(s\) are of the explicit exponential form \(s=\beta A^j\) when \(n=m_i j+u\), \(0\le u<m_i\), with fixed finitely many \(\beta\).

In particular the small-discriminant alternative is confined to a single fixed finite extension and a finite set of rational slopes \(\log B/(n\log A)=\deg H_i/m_i+O(1/n)\). If \(B\to\infty\) and \(\log B=o(n)\), the second alternative is impossible; thus the root discriminant lower bound applies to such genuine divisors whether or not they are powerful. For an unbounded powerful \(B\mid A^n+c\), the three-point abc bound gives \(\log B=o(n)\), and also \(R\ge N^\delta\) eventually for any fixed \(\delta<1\). The root discriminant conclusion therefore covers **every large genuine prime-square owner** with no owner-height cap.

## 1. Bounded-degree surface argument

Use the fixed blown-up surface in the linked shifted-power thin-set proof: \(X=A^n/c\); on \(\mathbb P^1_X\times C\) mark \(X=0,-1,\infty\) and the reduced zeros and poles of \(f\), and at each zero of multiplicity \(m\) perform the \(m\) transverse blowups along the branch \(X+1=0\), omitting the last exceptional divisor from the boundary. Denote the resulting surface and boundary by \(S',E\).

The log-canonical height bound there, unchanged for algebraic points of bounded degree, is
\[
 h_{K_{S'}+E}(X,P)\ge n\log A-\frac{\log R}{d}-O(1).
\]
A fixed ample height is \(O(n)\) on the lifted points. The normalized truncated counting term is at most \(\log\operatorname{rad}(B)+O(1)\). Indeed outside fixed bad places and the rational support of \(B\), \(X\) and \(B/c\) are units, \(R\) is integral, and the equation \(X+1=(B/c)f(P)\) implies that simultaneous reductions at \(X=-1\) and a zero of \(f\) land on the open part of an omitted last exceptional divisor. The weights of all field places over a rational prime, after dividing by the field degree, sum to at most \(\log p\) when the contact multiplicity is truncated at one; this remains valid at ramified places. The estimates hold after a fixed splitting extension, and that extension changes the normalized discriminant by at most a fixed additive constant (root discriminants are submultiplicative under compositum).

The excess over the counting bound is at least
\[
 (1-1/d)\log R-O(1)\ge (1-1/d)\delta n\log A-O(1),
\]
using \(\log\operatorname{rad}(B)\le\log B\). Choose a fixed sufficiently small Vojta ample allowance, and then a preliminary constant \(\eta_0>0\) smaller than this surplus. The checked bounded-degree statement forces points satisfying \(\log\operatorname{rd}(F)<\eta_0 n\log A\) into finitely many fixed proper exceptional curves and points on \(S'\).

## 2. Normalize the fixed exceptional curves

Neither \(X\) nor \(R\) can be constant on an exceptional component supporting arbitrarily late points. Pass to the projective normalization \(\Gamma\) of each remaining curve's image in the original product. After a fixed extension splitting its components and marked points, the point field has bounded degree and its normalized discriminant rises only by \(O(1)\). Away from finitely many singular points and intersections, the lift to the normalization is unique; its field of definition lies in that compositum.

On \(\Gamma\) mark the reduced zeros and poles of \(X\) and all poles of \(R\). At good places the actual \(X\) is a unit outside the fixed rational support of \(Ac\), and \(R\) is integral, so the normalized truncated count is \(O(1)\). If the log canonical degree is positive, the checked curve inequality in bounded degree gives
\[
 \kappa_\Gamma h(X)\le\log\operatorname{rd}(F)+O(1)
\]
for some \(\kappa_\Gamma>0\): use height comparison for the positive degree log-canonical divisor and a sufficiently small fixed ample allowance. Taking \(\eta\) smaller than all the finitely many \(\kappa_\Gamma\) eliminates these curves. If a curve has nonpositive log-canonical degree, the nonconstant function \(X\) already has at least two distinct marked points; hence the curve has genus zero and exactly two marks, the unique zero and pole of \(X\).

Over the fixed extension splitting those marks choose \(s\) with those points at \(0,\infty\). We obtain
\[
 X=\lambda s^m,\quad R=G(s)=f(\phi(s)),\quad B/c=H(s)=\frac{1+\lambda s^m}{G(s)}.
\]
Here \(G\) is initially Laurent polynomial because its poles are among the two marks. The map \(\phi:\mathbb P^1_s\to C\) is nonconstant since \(R\) is nonconstant. At a place above any fixed rational prime dividing \(A\), \(v(s)\) tends to infinity, in normalized valuation independent of any varying ramification. The lowest negative term of \(G\), if present, would make \(R\) nonintegral there. The same argument forbids a pole of \(H\) at zero because \(B/c\) has a valuation bounded below there.

There is an especially useful rigidity here: because \(X=A^n/c\) exactly and \(m,\lambda\) are fixed, write \(n=mj+u\). Then \(s=\beta A^j\) with \(\beta^m=A^u/(c\lambda)\), a finite list of fixed \(\beta\). In particular all such points \(P=\phi(s)\) lie in a single fixed finite extension \(L\) after taking the compositum over the finitely many curves and colors.

To show \(H\) has no finite nonzero pole \(\alpha\), work in a fixed extension also splitting these poles, now with \(s\) in the fixed field \(L\). Outside fixed bad places, a positive valuation of \(s-\alpha\) would make \(H(s)\) nonintegral, impossible away from fixed \(c\). Both \(s/\alpha\) and \(1-s/\alpha\) are then units outside a fixed set, contradicting the classical two-term S-unit theorem for \(h(s)\to\infty\). Thus \(G,H\) are polynomials with \(GH=1+\lambda T^m\), giving the finite list in the result.

Every archimedean embedding has \(|s|\asymp A^{n/m}\), with constants fixed in the finite list. Evaluating the leading terms of the two nonzero polynomials yields
\[
 \log B=\frac{\deg H}{m}n\log A+O(1),\qquad
 \log R=\frac{\deg G}{m}n\log A+O(1).
\]
The map \(\phi\) is nonconstant, so \(\deg G=\deg f\deg\phi\ge d\). If \(B\to\infty\) but \(\log B=o(n)\), no such curve can occur: nonconstant \(H\) gives a positive fixed slope, while constant \(H\) gives one of finitely many fixed values of \(B\). Finally, ordinary abc on \(A^n+c\) uses the fixed radical support of \(Ac\) and gives \(\log(N/\operatorname{rad}N)=o(n)\). For powerful \(B\) one has \(B/\operatorname{rad}B\ge\sqrt B\), and \(N/\operatorname{rad}N\ge B/\operatorname{rad}B\), proving \(\log B=o(n)\).

## 3. Which fixed covers can occur in the low-discriminant alternative?

The geometric exception has a restrictive intrinsic shape. Over the algebraic closure, \(G=f\circ\phi\) is a polynomial with simple roots, since \(G\mid1+\lambda T^m\). Hence \(C\) has genus zero, \(f\) has a single geometric pole, and its zeros are simple. In coordinates with that pole at infinity both \(f\) and \(\phi\) are polynomials.

As in the linked factorial argument, for any two distinct roots \(a,b\) of \(f\), the two polynomials \(\phi-a,\phi-b\) have all their roots on the same circle centered at zero (a subset of the roots of the binomial). Scale to the unit circle and normalize their common leading coefficient to one. A monic degree-\(k\) polynomial with unit-circle roots has coefficients satisfying \(u_j=u_0\overline{u_{k-j}}\) by reversing complex conjugates. The two polynomials have the same intermediate coefficients but different constants, so every intermediate coefficient vanishes. Thus \(\phi(s)=a_1 s^k+a_0\), and the invariance of the roots under multiplication by \(k\)-th roots of unity shows \(k\mid m\). Writing \(\ell=m/k\), the distinct roots \(z\) of \(f\) satisfy
\[
 (z-a_0)^\ell=-a_1^\ell/\lambda.
\]
Consequently if the given cover does not have such a binomial-factor shape after any coordinate choices, the exceptional alternative is absent, and the root discriminant lower bound applies even to arbitrary divisors \(B\) with \(R\ge N^\delta\). In the special shape, the remaining slopes obey \(\deg G/m=d/\ell\ge\delta\), so \(d\le\ell\le d/\delta\) and \(\deg H/m=1-d/\ell\). The possible normalized divisor heights in the exceptional alternative therefore come from this explicit finite slope set.

For any fixed regular finite Galois cover apply the result with the finitely many proper subgroup quotient covers and a common bounded degree. At a genuine unbounded powerful divisor, for all sufficiently large \(n\) the specialization has its full generic group (a deficient group would give a quotient rational point with fixed root discriminant). Every nontrivial specialization subextension has root discriminant at least \(A^{\eta n}\) for a common smaller \(\eta>0\). It follows that the specialization is linearly disjoint, over the fixed base, from any moving extension of root discriminant less than this threshold: a nontrivial intersection would be such a subextension and root discriminant cannot decrease up a number-field tower.

These consequences are uniform over the actual owner for each fixed cover and degree bound. They do not restrict arbitrary cofactors to any fixed thin set or force an actual square owner to exist or disappear.
