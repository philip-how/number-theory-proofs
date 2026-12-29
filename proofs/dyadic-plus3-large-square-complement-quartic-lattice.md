# The complementary quartic lift at a large actual +3 square factor

**Unconditional structural theorem.** This extends the [even-row small-square quartic lift](dyadic-plus3-quartic-actual-square-lift.md) and [odd-row small-square lattice theorem](dyadic-plus3-odd-quartic-class-lattice.md) to the opposite height range: the square divisor is large and its complement is small. The base is the canonical projection order of the small **complement**, whose exact split-two class order is elementary. No named approximation or abc input is used. The new relative generator is no longer archimedean-small, and its primitive-power obstruction and normalized lattice estimate require different arguments. No actual square owner is excluded.

## 1. The canonical base order by swapping the factors

Fix \(0<\eta<1/2\). Suppose \(F=2^n\), and
\[
                 F+3=z^2 x,\qquad z\ge3\text{ odd integer},
                    \qquad 1<x\le F^\eta .
\]
In particular \(z=p\) at a true singleton large square owner with squarefree complement \(x\). No squarefreeness of \(x\) or primality of \(z\) is needed. The integer \(x>1\) since \(F+3\equiv3\bmod8\). The **small-factor** base projection has \(\sigma=(-1)^{n+1}\),
\[
 L=z^2+\sigma x,\quad
 \lambda=(L+\sqrt{L^2-12\sigma})/2,\quad
 K=\mathbb Q(\lambda),\quad \alpha=\lambda-\sigma x,\quad
 t=\begin{cases}2&n\text{ even},\\1&n\text{ odd},\end{cases}
 \quad N=n-2t .
\]
Its natural order \(\mathcal O=\mathbb Z[\alpha/2^t]\) has exactly the elementary properties of the [projection ring-order theorem](dyadic-actual-projection-exact-ring-class-order.md):
\[
 \delta=\operatorname{disc}\mathcal O=(L^2-12\sigma)/2^{2t}
       =f^2d_K,\quad \sqrt\delta\asymp F/x,\quad
 \mathcal O^\times=\langle-1,\lambda^2/3\rangle,
\]
and the oriented dyadic prime \(\mathfrak q\) has class order exactly \(N\). These hold uniformly in the stated fixed-\(\eta\) height range for all sufficiently large \(n\). The order is maximal locally at 2, which splits, and \(3\mid L\) by compatibility; the discriminant has 3-adic valuation one, and \((\lambda)\) in the maximal base order is the unique ramified prime above3.

To use the square factor in the quartic polynomial, swap \(x,z^2\) but **retain this canonical base order**. On even rows \(\sigma=-1\), put
\[
 L'=x-z^2,\quad \lambda'=-\bar\lambda>0,\quad
 \alpha'=\lambda'+z^2=\alpha,\quad \kappa'=\alpha'/4 .
\]
Thus the swapped square-first base order is exactly the same \(\mathcal O=\mathbb Z[\kappa']\) and the orientation does not change. Here \(\bar\lambda'=-\lambda\), so \(\lambda'\) is small positive and its conjugate large negative. On odd rows \(\sigma=+1\), put
\[
 L'=L,\quad \lambda'=\lambda,\quad
 \alpha'=\lambda-z^2,\quad \kappa'=\alpha'/2 .
\]
Now \(\kappa'\) differs from \(\alpha/2\) by the integer \((x-z^2)/2\), so the order is again identical. The identity \(\alpha'\alpha=F\) gives \(\kappa'(\alpha/2)=2^N\), with \(\operatorname{Norm}\kappa'=-2^N\). Thus the oriented dyadic prime for \(\kappa'\) is the opposite prime \(\mathfrak q'\) to \(\mathfrak q\) of the small-factor projection. It too has exact class order \(N\) in \(\mathcal O\). Below denote the oriented prime for the square-first \(\kappa'\) by \(\mathfrak a\) in either parity. In all cases
\[
                  (\kappa')=\mathfrak a^N\quad\text{in }\mathcal O .
\]

## 2. The even quartic and its exact order

For even \(n\) choose \(\mu^2=-\lambda'\), \(E=K(\mu)\), \(\gamma=(\mu-z)/2\). The relative degree is two, since \(\operatorname{Norm}_{K/\mathbb Q}(-\lambda')=-3\) is not a rational square. The signature is \((2,1)\); it is complex above the real base embedding of \(\lambda'>0\), real above the conjugate. The algebraic relations, independent of the square-first height, are
\[
 \gamma^2+z\gamma=-\kappa',\qquad
 N_{E/K}\gamma=N_{E/K}(\gamma+z)=\kappa'.
\]
The monogenic quartic order is \(\mathcal R=\mathcal O[\gamma]=\mathbb Z[\gamma]\), since \(-\gamma^2-z\gamma=\kappa'\). The trace of \(\kappa'\) is \((z^2+x)/4\), an odd integer; the monic quartic polynomial is
\[
 (Y^2+zY)^2+\frac{z^2+x}{4}(Y^2+zY)+2^N .
\]
Modulo 2 it is \(Y(Y+1)(Y^2+Y+1)\), separable. The relative basis discriminant is \(z^2-4\kappa'=-\lambda'\), whose ideal over the maximal base is the norm-3 prime. Therefore exactly as in the even small-square quartic theorem, this is maximal locally at every prime over \(O_K\): \(O_E=O_K[\gamma]\), \(\operatorname{disc}E=-3d_K^2\), \([O_E:\mathcal R]=f^2\), and the conductor is \(fO_E\). To see the last equality, the bases \(1,\gamma\) over the two base orders are identical; multiplication by every element of \(O_K\) forces both coefficients of any conductor element into \(fO_K\), and conversely \(fO_E\) is an ideal inside \(\mathcal R\).

The two degree-one high primes \(\mathfrak P_\pm\) over \(\mathfrak a\) satisfy
\[
 (\gamma)=\mathfrak P_+^N,\quad
 (\gamma+z)=\mathfrak P_-^N .
\]
The norm identities and separable reduction prove this: their absolute norms are \(2^N\), and their difference \(z\) is odd, so they select opposite split roots. They are units away from 2 by their pure-two norms. Each class has exact order \(N\) by taking the norm of an invertible ideal to the base \(\mathcal O\) where \(\mathfrak a\) has order \(N\). Put \(\mathfrak D=\mathfrak P_+/\mathfrak P_-\) and \(d_0=\operatorname{ord}_{\operatorname{Pic}\mathcal R}[\mathfrak D]\mid N\). Their joint class subgroup has size \(N d_0\), since it is generated by the order-\(N\) first class and \([\mathfrak D]\), and the base norm separates the two cyclic subgroups.

Define the relative norm-one element
\[
 B=-\frac{\gamma}{\gamma+z}=\frac{z-\mu}{z+\mu},\qquad
 (B)=\mathfrak D^N.
\]
At the real embedding \(\mu=\sqrt\lambda\), \(0<\sqrt\lambda<z\) for large \(n\): \(\lambda=z^2-x+3/\lambda\) and \(x>1\). Thus \(B\) is positive at both real places and the log at this one is
\[
 \log B
   =\log\frac{x-3/\lambda}{(z+\sqrt\lambda)^2}
   =-\log F+2\log x+O(1).                                   \tag{1}
\]
The other real value is its reciprocal. The relative norm-one element now has a large archimedean log rather than the small one in the old square-first regime.

## 3. The odd quartic and its exact cyclic class subgroup

For odd \(n\) set \(\mu^2=\lambda'=\lambda\), \(E=K(\mu)\), \(\beta=\mu-z\). The relative degree is two since \(N_{K/\mathbb Q}\lambda'=3\) is nonsquare, and \(E\) is totally real. With the swapped \(\kappa'\) and \(\mathfrak a\) from §1,
\[
 \beta^2=2\kappa'-2z\beta,\qquad N_{E/K}\beta=-2\kappa'.
\]
Use the projective order \(\mathcal R=\mathcal O\oplus\mathfrak a^{-1}\beta\), which is closed under multiplication by these equations and the valuation \(N>0\) at \(\mathfrak a\). At the high place \(\lambda'=z^2+2\kappa'\equiv z^2\bmod 2^{N+1}\) is a 2-adic square; basis \(1,\beta/2\) has unit relative discriminant and is maximal. At the other place \(\kappa'\) is a unit, \(\lambda'\equiv3\bmod4\) (since there \(\lambda'\equiv x\bmod2^{N+1}\) and \(x\equiv3\bmod8\)); the quadratic block is ramified and basis \(1,\beta\) is maximal. At every odd prime the relative basis discriminant is \(4\lambda'\) and the norm-3 prime is squarefree, giving maximality over \(O_K\). Thus exactly the same local module proof as in the odd small-square theorem gives \(O_E=O_K\oplus(\mathfrak a O_K)^{-1}\beta\), \(\operatorname{disc}E=12d_K^2\), index \(f^2\), conductor \(fO_E\).

Label the two high degree-one primes \(\mathfrak P_+,\mathfrak P_-\), and the low ramified degree-one prime \(\mathfrak P_0\). Relative norms and the difference \(2z\) yield valuations \((N,1,1)\) for \(\beta\), \((1,N,1)\) for \(\beta+2z\), and \((1,1,2)\) for 2. Thus the exact principal relations are
\[
 (\beta)=\mathfrak P_+^N\mathfrak P_-\mathfrak P_0,\quad
 (\beta+2z)=\mathfrak P_+\mathfrak P_-^N\mathfrak P_0,\quad
 (2)=\mathfrak P_+\mathfrak P_-\mathfrak P_0^2 .
\]
For the first two, the high valuations sum to \(N+1\) and both are at least one, while their difference \(2z\) has valuation one at either high prime; this gives the indicated \(N,1\). At the low ramified prime the local relative norm has valuation one, hence each element valuation one. No rational norm factors outside2 occur. These are relations of invertible order ideals. Eliminating the second and third classes as in the prior theorem gives
\[
 [\mathfrak P_-]=[\mathfrak P_+]^{1-2N},\quad
 [\mathfrak P_0]=[\mathfrak P_+]^{N-1},\quad
 [\mathfrak P_+]^{2N(N-1)}=1.
\]
Writing \(T_0=\operatorname{ord}[\mathfrak P_+]\), one has \(N\mid T_0\mid 2N(N-1)\) by taking the base ideal norm. In particular the joint dyadic class subgroup is cyclic; the relative ratio \(\mathfrak D=\mathfrak P_+/\mathfrak P_-\) has order \(d_0=T_0/\gcd(T_0,2N)\mid N-1\).

Here set \(B=\beta/(\beta+2z)=(\mu-z)/(\mu+z)\), which has relative norm one and ideal \(\mathfrak D^{N-1}\). At the large embedding \(\lambda=z^2+x-3/\lambda\sim z^2\) with \(\lambda>z^2\), so \(\mu=\sqrt\lambda>z\) and \(B\) is positive, of size \(\sim x/(4z^2)\). At the small embedding \(\bar\lambda=3/\lambda\), the two real values of \(B\) are negative reciprocals and their absolute logs are \(O(z^{-2})\). Thus \(B\) has mixed signs in the two real pairs and
\[
 \|\ell(B)\|_\infty=\log F-2\log x+O(1),                     \tag{3}
\]
where \(\ell\) is the two-coordinate map of absolute logs at one chosen embedding above each base place.

## 4. Relative trace gap, and primitivity of the now-large-log generator

Use \(M=N\) in the even case, \(M=N-1\) in the odd case, so \((B)=\mathfrak D^M\). In either case \(M\log2=\log F-O(1)\). For any norm-one element \(\xi\ne\pm1\) with \((\xi)=\mathfrak D^h\) in the quartic order, define \(H=|h|\). Multiplication by \(2^H\) makes the ideal integral. Write \(2^H\xi=a+b\gamma\) with \(a,b\in\mathcal O\) in the even case, and \(2^H\xi=a+b\beta\) with \(a\in\mathcal O,\ b\in\mathfrak a^{-1}\) in the odd case. In the even case the relative trace \(d'=2a-zb\in\mathcal O\) satisfies
\[
 d'=2^H(\xi+\xi^{-1}),\qquad d'^2+\lambda' b^2=4\cdot2^{2H}.
\]
In the odd case \(d'=2a-2zb\in\mathcal O\) (as \(2\mathfrak a^{-1}\subseteq\mathcal O\)) satisfies
\[
 d'=2^H(\xi+\xi^{-1}),\qquad d'^2-4\lambda' b^2=4\cdot2^{2H}.
\]
In both \(b\ne0\) since otherwise \(\xi\) is a base element of relative norm one, so \(\pm1\). The trace \(d'\) is nonrational: if rational, then \(\lambda' b^2\) is a nonzero rational, whose norm in \(K\) would be a rational square; but its actual norm is \(\pm3 N_K(b)^2\), not a rational square. Therefore the base conjugate difference has absolute size at least \(\sqrt\delta\asymp F/x\). In the even case the complex embedding of \(\xi\) has modulus one, so there \(|d'|\le 2^{H+1}\). Thus the other (real) trace has size \(\gg\sqrt\delta\) unless \(2^H\gg \sqrt\delta\), when the following bound is vacuous. In the odd case at least one real base trace has size \(\ge\sqrt\delta/2\). As in the earlier trace-gap proofs this gives, uniformly in the large-square range,
\[
 \|\ell(\xi)\|_\infty
       \ \ge\ \log F-\log x-|h|\log2-O(1),                   \tag{4}
\]
where \(\ell\) is the scalar absolute log at a real embedding in the even case and the pair of logs above the two real base embeddings in the odd case.

Although \(B\) now has large absolute log (1),(3), it is still **primitive** in the group of relative norm-one elements with ideal in \(\langle\mathfrak D\rangle\), modulo torsion \(\pm1\). Indeed if \(B=\pm C^e\) with \(e\ge3\) and \(C\) in that group, its ideal exponent must be \(M/e\) (the fractional ideal group is torsion-free and \(\mathfrak D\) has infinite order there). Its absolute log is \(\|\ell(B)\|_\infty/e\). The trace gap would give
\[
 \frac{\log F-2\log x+O(1)}e
 \ \ge\ \log F-\log x-\frac{M\log2}{e}-O(1).
\]
But the difference of the lower right side and the left side is
\[
              (1-2/e)(\log F-\log x)-O(1)>0
\]
eventually uniformly for \(e\ge3,\ x\le F^\eta\). Contradiction.

If \(e=2\) in the odd case, the mixed real signs of \(B\) rule out both a square and minus a square. For even \(n\), \(B\) is positive at both real embeddings, so cannot be minus a square. Suppose \(B=C^2\) for a relative norm-one \(C\) with the specified supported ideal. Then
\[
 \alpha'=(z-\mu)^2/B=r_0^2,\qquad r_0=(z-\mu)/C\in E^\times .
\]
An element of \(K^\times\) becoming a square in the quadratic extension \(E=K(\sqrt{-\lambda'})\) is in \(K^{\times2}\) or \(-\lambda' K^{\times2}\): square \(a+b\sqrt{-\lambda'}\) and compare the nonbase coefficient. Here \(\alpha'\) is positive at both base embeddings (it is the small-factor \(\alpha\) of norm \(F\)), whereas \(-\lambda'\) has mixed signs. Hence \(r_0\in K\) (the two square roots lie in \(K\) if the element is a square there). Moreover \(r_0/2\in\mathcal O\), not merely the maximal base order. At every odd prime, \(C\) is a unit of the localized quartic order since its ideal is supported at 2; \(z-\mu=-2\gamma\) lies in that order, so \(r_0=(z-\mu)/C\) lies there. Its base membership gives it locally in \(\mathcal O\), using \(\mathcal R=\mathcal O\oplus\mathcal O\gamma\), and dividing by 2 preserves this odd-local membership. At 2 the base order is maximal, and \((r_0/2)^2=\kappa'\) is integral, so \(r_0/2\) is locally integral. Thus it belongs to \(\mathcal O\) globally. But its square generates \(\mathfrak a^N\), so its principal ideal generates \(\mathfrak a^{N/2}\), incompatible with the exact order \(N\) in the canonical base order. This proves primitivity for even rows as well, by the elementary base-order theorem, with no maximal class or named saturation assumptions.

## 5. Normalized logarithmic lattice and relative regulator deficit

Let \(h_0\) be the least positive exponent of \(\mathfrak D\) admitting a generator of relative norm one. As in the earlier quartic proofs \(h_0=d_0\) or \(2d_0\): the relative norm of a principal generator of \(\mathfrak D^{d_0}\) is a unit of \(\mathcal O\), hence of the form \(\pm\varepsilon^a\) with \(\varepsilon=\lambda^2/3\); squaring the generator and dividing by \(\varepsilon^a\) gives norm one. All such exponents form \(h_0\mathbb Z\), and \(h_0\mid M\) by \(B\). Put \(q_0=M/h_0\).

Write \(U\) for the absolute-log lattice of the relative norm-one units of \(\mathcal R\) in dimension \(d_{\rm rel}=1\) even, \(d_{\rm rel}=2\) odd. These dimensions follow from the quartic and quadratic unit ranks, and the relative norm image contains base-unit squares. Let \(R_{\rm rel}=\operatorname{covol}(U)\) in the chosen coordinates (in dimension one this is the positive generator). Choose a norm-one principal generator of exponent \(h_0\). Modulo torsion this generator together with relative unit generators forms a free basis of the group of norm-one elements with ideals \(\mathfrak D^h\). The exponent coordinate of \(B\) in this basis is \(q_0\), and its full coordinate vector is primitive by §4. It follows that the normalized log map
\[
 \xi\longmapsto \ell(\xi)-\frac hM\ell(B),
                       \qquad (\xi)=\mathfrak D^h,
\]
has image lattice \(U'\supseteq U\) with \([U':U]=q_0\). Indeed writing \(B=\pm\zeta^{q_0}u_0\) with relative unit \(u_0\) shows \(U'=U+\mathbb Z(-\ell(u_0)/q_0)\); the primitivity says the unit-coordinate vector of \(u_0\) together with \(q_0\) has gcd one. Thus this added vector has exactly order \(q_0\) modulo \(U\).

The large size of \(\ell(B)\) requires a different lower bound on \(U'\). Let \(w\neq0\) be one of its vectors. Choose a representing \(\xi\) and multiply by a suitable power of \(B\) to give \(|h|\le M/2\), without changing the normalized log. If \(|h|\le3M/8\), then (4), and \(\|\ell(B)\|_\infty=\log F-2\log x+O(1)\), give
\[
 \|w\|_\infty
 \ge \log F-\log x-\frac{|h|}{M}\big(M\log2+\|\ell(B)\|_\infty\big)-O(1)
 \ge \tfrac14(\log F-\log x)-O(1).
\]
If \(3M/8<|h|\le M/2\), replace \(\xi\) by \(\xi^2 B^{-\operatorname{sign}h}\), whose normalized log is \(2w\) and whose new exponent has absolute value at most \(M/4\). The same estimate now gives
\[
 \|2w\|_\infty\ge \tfrac12(\log F-\log x)-O(1),
\]
so \(\|w\|_\infty\) satisfies the same lower bound. In both cases the element to which (4) is applied is not \(\pm1\), since its normalized log is nonzero.

It follows by the one-dimensional lattice bound or the two-dimensional Minkowski square bound that
\[
 \boxed{\quad R_{\rm rel}\ \ge\ \frac M{h_0}
       \left(\frac{\log F-\log x}{4}-O(1)\right)^{d_{\rm rel}}\quad}       \tag{5}
\]
on this large-square range. The lower bound is positive for all sufficiently large rows uniformly in \(x\le F^\eta\). For subexponential complements this is \((1/4-o(1))q_0\log F\) in dimension one and \((1/16-o(1))q_0(\log F)^2\) in dimension two, with \(q_0=M/h_0\ge M/(2d_0)\). The key new steps are the square-root obstruction inside the canonical order in the even case, and the doubling of a representative with exponent near half the cycle to recover a definite normalized-lattice gap despite the large log of \(B\).

These elementary estimates extend the earlier small-square class and relative-regulator constructions to the opposite height regime. The exact base class order used is that in the natural projection order, not an assertion about its maximal-order class group. Large relative regulators can coexist with such actual square factors, and no upper bound sufficient to exclude them is asserted.
