# Global small power-free neighboring kernels of actual factorial owners

*AI-assisted proof note. This excludes an explicit sparse family of actual isolated witnesses. It does not give a generic square-divisor bound.*

Fix a separable integer polynomial \(F\) of degree at least two and an integer \(k\ge2\). For a nonzero integer m, write \(\kappa_k(m)\) for the positive kth-power-free part of \(|m|\). There is a constant \(C=C(F,k)\) such that for all \(A\ge1\)
\[
\#\{t\in\mathbb N: F(t)\ne0,\ \kappa_k(F(t))\le A\}
\ll_{F,k} A(\log(2+A))^C
\tag{1}
\]
provided there is a prime divisor \(r\mid k\) for which \(C:y^r=F(x)\) has positive genus. In particular this holds for every fixed separable F of degree at least three and every k≥2, and for fixed separable quadratics whenever k has an odd prime divisor. No upper cutoff on t is imposed. The remaining quadratic / 2-power exponents admit the simpler per-dyadic Pell count in the separate neighbor-kernel note, but are not asserted to obey (1) globally.

Consequently for fixed \(c\ne0\) and \(\epsilon>0\), all but \(O_{F,k,c,\epsilon}(X^{1-\epsilon+o(1)})\) physical rows \(X\le n<2X\) have no actual prime-square owner \(p>n\), **of any size**, with \(F(p)\ne0\) and \(\kappa_k(F(p))\le X^{1/3-\epsilon}\). In particular the exception is density-zero, also relative to prime physical rows. There is no actual phase condition and no hypothesis of a second owner. This is a sparse neighboring-polynomial family, not a result for unrestricted isolated owners.

## Fixed isogeny and uniform rank bound

It suffices to take k prime (rename a qualifying r as k), since \(\kappa_r(m)\le\kappa_k(m)\) when \(r\mid k\). Replace F by −F if needed, and discard finitely small t so that F(t)>0. Let C be the smooth projective model of \(y^k=F(x)\), \(J\) its Jacobian, and \(L\) a fixed number field containing a primitive kth root \(\zeta\) (enlarge it by a fixed infinity point later in genus one). Let \(\tau:(x,y)\mapsto(x,\zeta y)\), also writing τ for its action on J. The norm operator \(1+\tau+\dots+\tau^{k-1}\) on J is zero: pullback after pushforward along the quotient \(C\to\mathbb P^1\) gives this operator, and the quotient has zero Jacobian. Therefore \(\lambda=1-\tau\) is an isogeny: its kernel is killed by k (sum the τ-invariant point), and any positive-dimensional kernel would have nonzero tangent space in characteristic zero and could not be killed by k. In particular \(\lambda\) has degree a power of k and \(\Phi_k(\tau)=0\).

For any positive kth-power-free a, let \(C_a:a y^k=F(x)\) and \(J_a\) its Jacobian. Over \(L(a^{1/k})\) multiplication of y by \(a^{1/k}\) identifies these with C,J. The cocycle acts by powers of τ; λ commutes with them, so descends to \(J_a\), and **the Galois module \(\ker\lambda\) is unchanged**, since τ acts trivially there. Let \(L_0/L\) be its fixed finite Galois splitting field. The Kummer image
\[
J_a(L)/\lambda J_a(L)\hookrightarrow H^1(L,\ker\lambda)
\]
is unramified outside primes dividing a and a fixed finite set (include primes above k and all bad reduction of J). At other primes the twist is unramified and preserves good reduction; multiplication by λ extends to a finite étale isogeny of abelian schemes, and a local point is integral by properness and can be divided over an unramified extension by lifting a geometric special-fiber division point. Thus inertia acts trivially on the Kummer class. Inflation-restriction over \(L_0\) has bounded kernel because the finite Galois group and module are fixed. Over \(L_0\) each coordinate is a \(\mathbb Z/k\)-valued character, represented by a Kummer element of \(L_0^\times/(L_0^\times)^k\) since \(\zeta_k\in L_0\); its valuations outside the permitted set are multiples of k. The dimension of this space is at most the S-unit rank plus the dimension of the S-ideal-class-group k-torsion (send such a principal divisor outside S, divided by k, to the ideal class group). The latter is bounded by the fixed class group k-torsion: localization may quotient out a subgroup, but the k-rank of any quotient of a fixed finite abelian group is at most the k-rank of the original. Thus the rank of the allowable Kummer space is \(O_{F,k,L}(1+\omega(a))\).

Finally on the free Mordell–Weil rational vector space \(\Phi_k(\tau)=0\), so it is a vector space over \(\mathbb Q(\zeta_k)\). In rank \(\rho\), the determinant of λ has absolute value \(k^{\rho/(k-1)}\). The Kummer quotient surjects onto the corresponding quotient of the free lattice by λ; hence
\[
\operatorname{rank}J_a(L)\ll_{F,k,L}1+\omega(a).
\tag{2}
\]
The same proof applies to the twists with cocycle any power \(\tau^j\) associated to \(a^j\), since support of bad primes can still be taken in the fixed set plus primes dividing a.

## Genus at least two: globally bounded points per core by uniform Mordell

By [Dimitrov–Gao–Habegger, Uniformity in Mordell–Lang for curves, Annals 194 (2021), Theorem 1.1](https://annals.math.princeton.edu/2021/194-1/p04), a smooth projective curve of genus \(g\ge2\) over a fixed-degree number field has at most \(C(g,[L:\mathbb Q])^{1+\operatorname{rank}J_a(L)}\) rational points. By (2), this is \(O_{F,k}(C_{F,k}^{\omega(a)})\) for \(C_a(L)\). Each integer t with \(F(t)=a e^k\) gives an affine point \((t,e)\) on this curve. No height or interval restriction is needed.

## Genus one: globally bounded points per core by uniform S-integrality

Choose once and for all a point \(O\) above infinity on C and enlarge the fixed number field L to contain it; \(C_L\to J_L,\ P\mapsto[P-O]\) is an isomorphism. Fix an integral short Weierstrass model of J over L. Its coordinate functions pull back to regular functions on the whole smooth affine curve \(y^k=F(x)\), since their only pole on C is the chosen point at infinity. Thus they lie in \(L[x,y]/(y^k-F(x))\) and have denominators supported on a fixed finite set \(S_L\). Enlarge \(S_L\) to include the infinite places and all primes of the model discriminant.

Every integer solution \(F(t)=a e^k\) gives \(P=(t,a^{1/k}e)\in C(K)\), \(K=L(a^{1/k})\), whose affine coordinates are algebraic integers over K. Its image in J therefore has S-integral fixed-model coordinates for S the places over \(S_L\), with \(\#S\) and \([K:\mathbb Q]\) bounded uniformly. The model issue is harmless: over K, choose an integral quasi-minimal **short** Weierstrass model (minimize norm of discriminant among integral short models), as in [Gross–Silverman, S-integer points on elliptic curves, Pacific J. Math. 167 (1995), p.263](https://msp.org/pjm/1995/167-2/pjm-v167-n2-p05-s.pdf). The two short coordinates satisfy \(x=u^2x',y=u^3y'\); no translations occur in characteristic zero between short forms. Outside S the fixed discriminant is a unit and the new discriminant \(u^{-12}\Delta\) is integral, so \(v(u)\le0\). Therefore \(x'=u^{-2}x\) remains integral outside S in this quasi-minimal model. The number of places of K where \(j(J)\) has negative valuation is bounded by a fixed number times k, because j is fixed over L.

The rank of the **fixed** elliptic curve J over K is also \(O_{F,k}(1+\omega(a))\), not merely the rank of its twist over L. If K=L it is fixed. Otherwise \(\operatorname{Gal}(K/L)=\langle\sigma\rangle\) is cyclic of order k. On \(J(K)\), \(\sigma\) commutes with τ and the operators
\[
T_j=\sum_{\ell=0}^{k-1}\tau^{-j\ell}\sigma^\ell,\qquad 0\le j<k,
\]
satisfy \(\sigma T_j=\tau^jT_j\), so each image descends to the L-points of the corresponding τ^j-twist. Their ranks obey (2). Moreover \(\sum_j T_j=k\,\mathrm{id}\) since for \(\ell\ne0\) the sum over j is the zero norm operator. Hence the images span \(J(K)\otimes\mathbb Q\), proving the rank bound.

[Silverman's uniform S-integral theorem, *Arithmetic of Elliptic Curves*, IX.3.6(a)](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf#page=294), bounds the number of these integral x-coordinates/points by \(C^{\#S+\operatorname{rank}J(K)}\), with C depending only on \([K:\mathbb Q]\) and the number of places of negative j-valuation. All required dependences are uniform here. The map \(P\mapsto[P-O]\) is injective, so this proves \(O_{F,k}(C_{F,k}^{\omega(a)})\) globally for the genus-one integer solutions as well, with no height cutoff or Hall–Lang hypothesis.

## Summing kernels and applying actual factorial gap counts

For constant \(C_0\ge1\), the divisor expansion \(C_0^{\omega(a)}=\sum_{d\mid a}\mu(d)^2(C_0-1)^{\omega(d)}\) gives
\[
\sum_{a\le A} C_0^{\omega(a)}
\le A\prod_{\ell\le A,\ \ell\ {\rm prime}}(1+(C_0-1)/\ell)
\ll_{C_0} A(\log(2+A))^{C_0-1}.
\]
This proves (1). For each candidate p, actual ordinary visits \(p\mid n!+c\) with \(X\le n<2X\) and \(n<p\) number \(O_c(X^{2/3})\), uniformly in the size of p: sufficiently large p avoids c, and at a consecutive visit gap h the earlier index is a root of the degree-h monic \(\prod_{j=1}^h(T+j)-1\bmod p\). Distinct physical starts are distinct mod p. For R visits at least half the consecutive gaps are \(O(X/R)\); summing h over this range gives \(R^3\ll X^2\). This is the classical [Luca–Shparlinski close-gap lemma](https://doi.org/10.1112/S0024609305004923). Multiply by the prime menu from (1) with \(A=X^{1/3-\epsilon}\). This bounds ordinary visits, a fortiori true square owners, across the entire prime range. The quadratic and cubic-specialized results can offer sharper logarithmic counts, but no near-endpoint or small-phase assumption was used here.


At very large owner sizes the gap estimate permits a wider kernel threshold. If \(p\ge\exp(X^\eta)\) for fixed \(1/3<\eta<1\), then successive actual square hits for a single prime have gaps \(\gg\log p/\log X\): the nonzero interval-product difference between them is divisible by \(p^2\), while its logarithmic height is \(O(h\log X)\). Each prime therefore gives \(O(1+X^{1-\eta}\log X)\) actual hits, and a core threshold \(X^{\eta-\epsilon}\) still gives \(o(X)\) incidences after (1). If \(p\ge\exp(\eta X\log X)\) for fixed \(\eta>0\), the per-prime bound is \(O_\eta(1)\), and the core threshold can be \(X^{1-\epsilon}\).
