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


## Rank-free bounds, moving coefficients, and joint core conditions

A different input gives a sharper statement when the relevant cover has genus at least two. The rank-free uniform point count of Alpöge–Anonymous–Claude, [independently kernel-checked by Sutherland](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/#uniformmordellcountproved), bounds the number of rational points on every smooth proper geometrically integral curve over \(\mathbb Q\) of genus \(g\ge2\) in terms of \(g\) alone. The distributed statement-only file is not a proof. The [separate closed theorem `UniformMordellCountProof.theoremProved`](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/projects/08-uniform-mordell-count/src/Statements/UniformMordellCountProved.lean) is the dependency here: [the independent comparator log](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/logs/UniformMordellCountProved.con-leche-compare.log) records that the solution justifies that exact target; [the axiom report](https://math.mit.edu/~drew/alpoge-anon-claude/projects/08-uniform-mordell-count/logs/axioms.log) lists only Lean's standard axioms. Its statement computes the genus using the intersection of the differential images from the local rings in the function field. On a smooth curve these images are exactly the regular stalks of \(\Omega^1\); their intersection is \(H^0(C,\Omega^1)\). Thus this is the usual genus for the smooth projective models used below. The corollaries in this section use that verified result; they were not themselves submitted as Lean proofs.

For separable \(F\) of degree \(d\), the smooth projective model of \(a y^k=F(x)\) is geometrically integral for each \(a\ne0\): over \(\overline{\mathbb Q}(x)\) the simple zeros give Eisenstein places for \(Y^k-F(x)/a\). It has genus
\[
 g=\frac{(k-1)(d-1)-\gcd(k,d)+1}{2}.
\]
Indeed each simple zero has inertia order \(k\), and the inertia order at infinity is \(k/\gcd(k,d)\); Riemann–Hurwitz gives the displayed formula. When \(g\ge2\), each core \(a\) has only \(O_{d,k}(1)\) integer inputs over the **entire** range, including inputs of arbitrarily large height. Therefore
\[
 \#\{t\in\mathbb Z:F(t)\ne0,\ \kappa_k(F(t))\le A\}\ll_{d,k} A.
\]
The constant does not depend on the coefficients: it works for a different separable \(F\) of the same degree at each dyadic factorial scale. One may use signed \(a\) to absorb the sign of \(F(t)\); at most \(2A\) distinct parameters occur.

For a fixed \(F\), let \(\delta_F\) be the proportion of elements of its splitting-field Galois group fixing none of its roots. Any prime dividing a represented core \(a\) divides \(F(t)\), so away from finitely many exceptional primes it is not a root-free Frobenius prime. Fixed-field Chebotarev and the usual upper-bound sieve for integers avoiding those primes bound the number of eligible \(a\) by \(O_F(A/(\log(2+A))^{\delta_F})\), using the reciprocal-prime sum \(\delta_F\log\log A+O_F(1)\) for the excluded primes. The uniform bound per \(a\) retains this full exponent with no Hölder loss. This refinement is not claimed uniformly in the splitting field if \(F\) moves. The [classical squarefree proof for every separable polynomial of degree at least three](factorial-global-polynomial-neighbor-cores.md) does not require rank-free Uniform Mordell, also handles quartics, and gives any fixed exponent smaller than \(\delta_F\) in the logarithmic saving.

### Joint versions, including individually genus-zero covers

Take finitely many patterns \((F_i,k_i)\) and bounds \(A_i\). For each tuple of signed cores \(a_i\), consider the common cover
\[
 a_i y_i^{k_i}=F_i(x)\quad(1\le i\le s).
\]
Away from the zeros of the polynomials the map to the \(x\)-line is finite étale. A rational point there lies on a unique Galois-stable geometric component, which consequently descends with a smooth proper geometrically integral model over \(\mathbb Q\). Suppose every geometric component has genus at least two. The component count and genus are bounded in terms of the listed degrees and exponents (the total cover degree is at most \(\prod_i k_i\), and every branch point lies among the listed zeros or infinity). Thus each tuple contributes only \(O(1)\) integer inputs. Taking the union gives \(O(\prod_i A_i)\) inputs for simultaneously small cores, with constants insensitive to moving coefficients that preserve the hypotheses. For fixed polynomials, the admissible-core sieve in each coordinate adds the saving \(\prod_i(\log(2+A_i))^{-\delta_{F_i}}\).

A useful sufficient condition for a single geometrically integral joint cover is that the \(F_i\) be nonconstant and separable with pairwise disjoint zero sets over \(\overline{\mathbb Q}\). At each simple zero of \(F_i\), inertia surjects onto its individual cyclic factor of order \(k_i\) and is trivial in all other factors. Hence the geometric group is the full product. With \(M=\prod_i k_i\), \(d_i=\deg F_i\) and \(e_\infty=\operatorname{lcm}_i(k_i/\gcd(k_i,d_i))\), its genus is then given by
\[
 2g-2=-2M+M\sum_i d_i(1-1/k_i)+M(1-1/e_\infty).
\]
For example, two distinct linear neighbors \(p-b_1,p-b_2\) with fourth-power-free cores give genus three, though each individual cover is rational. Even if the two offsets move with the dyadic scale, the number of candidate primes with both cores at most \(A_1,A_2\) is \(O(A_1A_2)\).

Applying the same uniform \(O_c(X^{2/3})\) actual factorial occupancy count gives density-zero for isolated square owners meeting these conditions whenever the resulting menu count is \(o(X^{1/3})\). In particular, for the two linear neighbors just described it suffices that \(A_1A_2=o(X^{1/3})\), with no height cutoff on the prime and no restriction on the sizes of the distinct offsets. None of these restrictions is asserted for arbitrary actual square divisors.
