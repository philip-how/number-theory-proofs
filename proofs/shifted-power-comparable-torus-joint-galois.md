# Joint full specialization for fixed covers at comparable actual prime-power-owner cofactors

AI-assisted partial theorem, 29 December 2026. This is a joint restriction on actual cofactors with subexponential removed-prime height. It does not exclude arbitrary square owners or prove squarefree recurrence. The classical moving-target Subspace theorem and Siegel's \(S\)-integral-points theorem are the Diophantine inputs. We use the coefficient-extraction proof from [Moving-target cofactor thin escape, §1](https://github.com/philip-how/number-theory-proofs/blob/74cff8ab482dd84d0880c069c7becfb5953ce98f/proofs/shifted-power-moving-target-cofactor-thin-escape.md).

## 1. Statement

Fix integers \(a\ge2,c\ne0,h\ge2\) with \(\gcd(a,c)=1\), and a number field \(K\). Fix a nonempty finite indexed list of geometrically regular Galois covers \(E_i/K(X_i)\), with finite groups \(G_i\), \(1\le i\le s\). By regular we mean that the field of algebraic constants is exactly \(K\), equivalently the geometric degree equals the degree over \(K\). Assume all geometric infinity inertia indices \(e_i\) divide \(h\). Fix a rational prime \(\ell\mid a\). Assume every finite branch value of each cover is a positive rational \(h\)-th power \(\alpha=b^h\) with \(b\in\mathbb Q_{>0}\) and \(v_\ell(b)>0\). The covers may repeat.

Let \(N\to\infty\) and consider any sequence of actual exponent–prime pairs \((n_i,p_i)\) with \(N\le n_i\le C N\) for fixed \(C\), \(p_i\to\infty\), \(\log p_i=o(N)\), and
\[
 p_i^h\mid a^{n_i}+c,\qquad R_i=(a^{n_i}+c)/p_i^h .
\]
Assume the pairs \((n_i,p_i)\) are pairwise distinct on each row. For large \(N\) these specialize the fixed covers at unramified finite points \(R_i\). Then for all sufficiently large rows, the compositum of their specialization splitting fields over \(K\) has full product group \(\prod_i G_i\), with respect to the natural specialization actions.

In fact, the branch-power and \(\ell\)-adic hypotheses can be replaced by the following geometric noncollision condition on exponent-limit subtori, defined in §2: in each subsequence with exponent limits and residues as in §2, the pullbacks of the finite branch divisors for distinct covers on the torus are disjoint as sets of irreducible divisor components for all sufficiently large rows. Branch values need not be rational in that abstract version. The actual-prime and branch-power assumptions above give a concrete sufficient condition via §3.

## 2. Exponent-limit subtori

Argue by contradiction on an infinite sequence of failing rows; pass to a subsequence such that \(n_i/N\to\lambda_i\in[1,C]\). Let \(E=\operatorname{lcm}_i e_i\mid h\). Fix each residue \(r_i=n_i\bmod E\) on a subsequence, and put \(T_i=a^{(n_i-r_i)/E}\). Define the saturated lattice
\[
 L=\{m\in\mathbb Z^s:m\cdot\lambda=0\}.
\]
It is saturated since an integer multiple lying in it implies the vector lies in it. Extend a basis of \(L\) to a unimodular \(\mathbb Z^s\)-basis; let \(m_1,\dots,m_t\) be the complementary basis vectors (\(t\ge1\)). The evaluated new torus coordinates \(U_j=T^{m_j}\), \(1\le j\le t\), are rational powers of \(a\) with integer exponent; the remaining basis-coordinate values \(V_j\) satisfy \(h(V_j)=o(N)\). Expressing the old coordinates in this unimodular basis gives
\[
 T_i=\nu_i U^{A_i},\qquad
 \rho_i=a^{r_i}\nu_i^E,\qquad
 a^{n_i}=\rho_i U^{E A_i},
\tag{1}
\]
where \(A_i\in\mathbb Z^t\) are fixed nonzero characters, and each \(\nu_i\) is an integer Laurent monomial in the small-height \(V\)'s, hence \(h(\nu_i)=o(N)\); \(\rho_i\) is itself a positive integral power of \(a\) allowing negative exponent. Below \(U\) also denotes independent torus variables, and we write \(U(N)\) for their evaluated tuple.

The limits \(\theta_j=\lim_N\log U_j(N)/N=(\log a/E)m_j\cdot\lambda\) are linearly independent over \(\mathbb Q\): an integer relation among them would put a nonzero integral combination of complementary basis vectors in \(L\). Also \(A_i\cdot\theta=(\log a/E)\lambda_i>0\). Consequently a Laurent polynomial with support in a fixed finite exponent set and coefficients of height \(o(N)\) in any fixed number field cannot vanish at \(U(N)\) unless it is identically zero, for all sufficiently large rows. At the chosen archimedean embedding the nonzero coefficient of the monomial with maximal \(k\cdot\theta\) dominates all others by an exponential factor (every nonzero small-height coefficient and its inverse have size \(\exp(o(N))\)).

Put \(D_i=p_i^h\). The moving pullback of cover \(i\) is along the monomial map
\[
 X_i=(\rho_i U^{E A_i}+c)/D_i .
\tag{2}
\]
For any finite branch \(\alpha\), its branch divisor on the torus lies on \(U^{E A_i}=(D_i\alpha-c)/\rho_i\). For large rows these constants are nonzero, since fixed finite \(\alpha\ne0\) and \(D_i\to\infty\) (also true for \(\alpha=0\) because \(c\ne0\)). We will use the noncollision condition between different indices along the chosen subsequence.

## 3. Noncollision for actual prime owners and rational power branches

Under the concrete assumptions in §1, suppose a branch divisor from \(i\ne j\) shares a geometric irreducible component with one from \(j\). Then the two characters are proportional: the irreducible components of a character fiber in a split torus are translates of the kernel of its primitive character, and equality of components implies equality of those kernels. Since their evaluated limiting log growth is positive, \(A_i=d_i A_0,A_j=d_j A_0\) with a common primitive character \(A_0\) and positive integers \(d_i,d_j\). Put \(u=d_i/\gcd(d_i,d_j), v=d_j/\gcd(d_i,d_j)\). A shared root of the two character equations implies
\[
 ((D_i\alpha-c)/\rho_i)^v=((D_j\beta-c)/\rho_j)^u .
\tag{3}
\]
At \(\ell\mid a\), \(\ell\nmid c\), both \(D_i\alpha-c,D_j\beta-c\) are units because \(v_\ell(\alpha),v_\ell(\beta)>0\), \(D_i,D_j\) integers. Hence \(v v_\ell(\rho_i)=u v_\ell(\rho_j)\). Since each \(\rho_i\) is a positive rational power of \(a\) with integer exponent, this forces \(\rho_i^v=\rho_j^u\). Using (1), \(v n_i=u n_j\) exactly. Equation (3) becomes
\[
 Z_i^v=Z_j^u,\qquad Z_i=(b_i p_i)^h-c,\quad Z_j=(b_j p_j)^h-c
\]
with fixed positive rationals \(b_i,b_j\), both \(Z_i,Z_j>0\) for large rows.

If \(u=v=1\), then \(n_i=n_j\) and \(b_i p_i=b_j p_j\). With fixed rational ratio and both primes unbounded, the equality implies \(p_i=p_j\) (distinct primes exceeding the numerator and denominator of that fixed ratio cannot have that ratio); this contradicts distinct pairs. Otherwise \(u\) or \(v\) is at least two. Since their gcd is one and \(Z_i,Z_j\) are positive rational numbers, unique factorization of rational numbers gives \(Z_i=W^u,Z_j=W^v\) with \(W\in\mathbb Q_{>0}\). The denominator of \(W\) is bounded because \(Z_i,Z_j\) have bounded rational denominators. For one index whose power exponent \(k\) is at least two, this yields infinitely many possible equations of the shape
\[
 (b p)^h-W^k=c .
\tag{4}
\]
But for fixed \(h,k\ge2\), \(c\ne0\), there are only finitely many such positive rational pairs of bounded denominator. If \(g=\gcd(h,k)>1\), set \(x=(bp)^{h/g},y=W^{k/g}\); their denominators are bounded, so \(x-y\) nonzero has absolute value bounded below, and \(|x^g-y^g|\) tends to infinity when one of \(x,y\) grows and their difference of powers is fixed. If \(g=1\), the smooth affine curve \(x^h-y^k=c\) has smooth projective genus \((h-1)(k-1)/2\ge1\), by Riemann–Hurwitz for the separable superelliptic cover with \(h\) distinct finite roots and one point at infinity. Bounded-denominator rational pairs are \(S\)-integral for a fixed finite \(S\), so Siegel's theorem gives finiteness. Apply to \(x=bp,y=W\). Since \(h,k\) here are fixed by the exponent-limit lattice, and primes unbounded, (4) is impossible along an infinite subsequence. There are finitely many pairs of fixed branch values, so the claimed noncollision holds for all sufficiently large rows.

## 4. The full generic product over the torus

Work first over \(\overline K\). For one \(i\), choose primitive character \(A_0\) and positive integer \(d\) with \(A_i=d A_0\), orienting it so \(d>0\). A unimodular change of torus coordinates takes \(V=U^{A_0}\) to one coordinate and the remaining coordinates are independent. The map (2) on that coordinate is \(X_i=(\rho_i V^{Ed}+c)/D_i\), a cyclic extension \(\overline K(V)/\overline K(X_i)\) branched only at \(c/D_i\) and infinity (when its degree is one it is trivial). The original fixed cover is unramified at \(c/D_i\) for sufficiently large rows, since \(c/D_i\to0\) through nonzero values and the branch set is finite. Its intersection with this cyclic extension is therefore unramified at every finite point; Riemann–Hurwitz for a curve covering \(\mathbb P^1\) in characteristic zero implies that a nontrivial cover cannot have at most one branch point. Thus the intersection is trivial, so the base change retains the whole Galois group \(G_i\). The further purely transcendental extension in the remaining torus coordinates does not change the degree.

All original finite branch inertia groups normally generate \(G_i\), for quotienting by their normal closure would give a Galois cover of \(\mathbb P^1\) branched at most at infinity, hence trivial by the same argument. At any finite branch point \(\alpha\), the torus character map is étale in the direction of the primitive character (the characteristic is zero and its coordinates are nonzero); more precisely \(V\mapsto(\rho_i V^{Ed}+c)/D_i\) has nonzero derivative at every preimage of \(\alpha\) on the torus. The pullback inertia at a divisor lying over \(\alpha\) is therefore unchanged, up to conjugacy under the identification of \(G_i\). Thus the inertia groups along all finite branch divisors on the torus normally generate each individual pullback group.

By §3 or the abstract noncollision hypothesis, the branch divisors of different pullbacks on the torus have no common irreducible components. Inductively, intersect a new Galois factor with the compositum of earlier factors. At each finite branch divisor of the new factor, all earlier factors are unramified, so their compositum and this intersection are unramified there (use the unramified extensions of the discrete valuation fields at the generic divisor point). The intersection is a Galois quotient of the new factor, so its kernel contains those inertia groups and their normal closure, which is all \(G_i\). Hence the intersection is trivial, and the geometric compositum has product group \(G=\prod_iG_i\). Since all constructions are defined over \(K\) and the arithmetic degree is at most this product degree, the arithmetic compositum over \(K(U)\) also has this group and is regular.

## 5. Integral resolvents and uniform coefficient heights

Choose once and for all a primitive generator \(Y_i\) of each \(E_i/K(X_i)\) integral over \(K[X_i]\), and all its conjugates indexed by \(G_i\). Such a generator is obtained by multiplying a primitive element by a common polynomial denominator. These conjugates satisfy fixed monic equations with coefficients in \(K[X_i]\), so after substitution (2) they are integral over the Laurent polynomial ring \(K[U^{\pm1}]\) and form a vector \(b\) with trivial stabilizer in the product group \(G\).

Suppose the specialization groups for infinitely many rows are proper. For the actual evaluated \(R_i\to+\infty\), each lies outside the fixed finite branch locus and the finite discriminant-zero set of the chosen primitive-generator equation for large rows, so the specialized splitting field is described by evaluating the conjugate generator coordinates in a geometric fiber. Equivalently choose a prime of the integral cover above the evaluation point. The resulting tuple in an algebraic closure of \(K\) carries the action of an image subgroup \(H\le G\), up to conjugacy (the generic Galois action acts on the unramified fiber). Pass to a fixed proper \(H\) on the infinite sequence.

For each row choose an invariant \(W\) that is a polynomial of bounded degree with bounded integer coefficients in \(b\) and has stabilizer exactly \(H\) generically. Here a finite choice of expressions suffices: first choose a linear form \(L_0(b)\) separating all \(g b\), from an integer coefficient grid of side length greater than the number of pairs of elements of \(G\). A nonzero linear equation over any characteristic-zero field meets a grid of side length \(m\) in at most \(m^{q-1}\) points in \(q\) variables, by solving for one coordinate. The finitely many pairwise inequalities can thus be imposed simultaneously. Next form the coefficients of \(\prod_{h\in H}(Z-h L_0(b))\). They are \(H\)-invariant, and their vectors distinguish different cosets because their root sets are distinct. A second linear combination from a fixed sufficiently large integer grid separates all such vectors. Let \(W\) be that combination. Pass to one fixed expression from the finite menu. Then \(W\) is integral over the Laurent polynomial ring, and its monic minimal polynomial is
\[
 F_N(U,Y)=\prod_{gH}(Y-gW)\in K[U^{\pm1}][Y],\quad
 \deg_Y F_N=[G:H]>1 .
\tag{5}
\]
Integrality of coefficients uses that the Laurent polynomial ring is integrally closed in its fraction field and the symmetric coefficients lie in the base field by invariance. Evaluation at the actual tuple gives \(y_N=W(b(U(N)))\in K\), since the specialized action lies in \(H\); the identity \(F_N(U(N),y_N)=0\) holds even if distinct generic cosets specialize to equal values.

All exponent supports of the coefficient Laurent polynomials in (5) lie in one fixed bounded box: at the divisorial valuations \(U_j=0,\infty\), each substituted \(X_i\) has pole order bounded by \(E|A_{ij}|\) (other coordinates are treated as transcendental constants). At any extension of these valuations normalized to agree on the base, a root of one of the fixed monic equations for \(Y_i\) has pole order at most a fixed multiple of that of \(X_i\), by the ultrametric monic root bound. The bounded-degree polynomial \(W\) and each symmetric product likewise have bounded pole orders. For Laurent polynomials these orders bound the smallest and largest exponents in the relevant coordinate.

All coefficient heights are \(o(N)\). Indeed evaluate the finitely many coefficient polynomials at a fixed grid of nonzero rational coordinates of side length greater than twice the box width. Each value \(X_i\) on this fixed grid has height \(o(N)\) by (1)–(2). The roots of its fixed monic polynomial have height \(O(h(X_i)+1)=o(N)\) by a standard monic root bound. Every product and sum in (5) has the same bound; to see this even at a branch point choose any prime above that grid point in the integral extension (lying-over), yielding the identities in an algebraic residue field. The coefficient evaluation lies in \(K\). Invert the fixed tensor Vandermonde evaluation matrix (multiply by a fixed common monomial first to remove negative exponents); the coefficients are fixed linear combinations of finitely many such small-height values, hence have height \(o(N)\).

At the actual point \(R_i\) is an integer of height \(O(N)\); the same monic equations show \(h(y_N)=O(N)\), and \(y_N\) is integral outside a fixed finite set \(S\) of places since the original monic coefficients have only fixed denominators and the invariant expression has integral coefficients.

## 6. Moving-target extraction in several characters

For each original conjugate generator near infinity choose its convergent Puiseux branch
\[
 Y_{i,g}=\sum_{j\ge j_0}b_{i,g,j}X_i^{-j/e_i}
\]
with finitely many negative powers and coefficients in one fixed number field after finite extension, as in §4 of the linked thin-escape note. Finite branch choices at a fixed archimedean place can be fixed on a subsequence. Since \(D_i^{1/e_i}\) is a rational integer and \(n_i\equiv r_i\bmod E\), expanding at \(X_i=R_i\) gives to any fixed exponential precision \(\exp(-A N)\) a finite Laurent polynomial in \(T_i=a^{(n_i-r_i)/E}\) with coefficients of height \(o(N)\): indeed
\[
 R_i^{-j/e_i}=D_i^{j/e_i}a^{-r_i j/e_i}T_i^{-Ej/e_i}
 (1+c a^{-n_i})^{-j/e_i}.
\]
Here the fractional constant powers and Puiseux coefficients lie in one fixed number field, and the final factor has a convergent binomial expansion in \(a^{-r_i}T_i^{-E}\). The truncations to attain chosen precision are fixed, because every \(n_i\ge N\), \(\log D_i=o(N)\), and all principal parts have size at most \(\exp(O(N))\). For the fixed polynomial \(W\), approximate the finitely many generators to sufficiently high precision to compensate those sizes; multiplication gives the same conclusion for \(y_N\), now with Laurent monomials in all the \(T_i\). Substitute (1) to obtain finite Laurent monomials in \(U(N)\) and coefficients in the same fixed number field with heights \(o(N)\).

The moving-target coefficient-extraction argument of the linked §1 applies verbatim to these monomials: include the coordinate 1 and at least one \(U_j\), even with zero coefficients, to ensure projective height \(\Theta(N)\). All monomial coordinate values are \(S\)-units, and \(y_N\) is \(S\)-integral. Use all coordinate forms at each other place of \(S\), and replace the \(y\)-coordinate by \(y\) minus the approximation at the chosen archimedean place. The product formula cancels the monomials and arbitrarily high precision creates a positive linear-in-\(N\) surplus over the dimension times projective height. The Ru–Vojta moving-target theorem yields a nonzero linear dependence over the small-height coefficient field on an infinite coherent subsequence, or an exact approximation directly. The dependence cannot involve only monomials, by the strict separation of \(k\cdot\theta\) in §2 after collecting identical exponents, so its \(y_N\) coefficient is nonzero. Divide to obtain
\[
 y_N=Q_N(U(N))
\]
where \(Q_N\) is a Laurent polynomial with bounded exponent support and coefficient heights \(o(N)\) in the fixed enlarged field. The monic equation (5) now gives \(F_N(U(N),Q_N(U(N)))=0\). This Laurent polynomial has bounded exponent support and coefficient heights \(o(N)\); dominance from §2 forces the identity \(F_N(U,Q_N(U))=0\) for all large rows on this subsequence. But \(F_N\) is irreducible over \(\overline K(U)\) by regularity of the generic product and definition of \(W\)'s exact stabilizer. A root in the rational function field contradicts \([G:H]>1\). This contradiction proves the theorem.

The result does not require \(n_i-n_j=o(N)\); the limiting lattice resolves any asymptotically proportional exponent patterns, including multiple distinct rational-scaled exponent rays, while the finite-branch condition prevents collisions. The branch-power restriction is only a sufficient hypothesis to ensure noncollision; this is not a statement for arbitrary fixed covers without that condition. The subexponential height hypothesis remains explicit. No generic fixed-shift singleton exclusion follows.