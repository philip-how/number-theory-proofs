# Genuine native owner sources generically require full interpolation support

This is a new unconditional actual-owner incidence theorem, independent of any bound on reconstruction coefficients. It also gives an exact generic support threshold at lower contact precision. No unrestricted squarefree-infinitude claim.

## 1. Setup and theorem

Fix D=2^t≥8, d=D/2, K=Q(ζ_D), ζ=ζ_D. Fix a depth h≥2 and fixed arch balance constants. Let p∈[P,2P] be a rational prime splitting completely in K, so p≡1 modD. Let a be an actual integer with p^h|a^d+1, and mathfrak p the unique owner prime above p where a−ζ vanishes to depth ≥h. All other places above p see a unit. The intended application is a=2^r at a genuine native Fermat owner, with exact ord_p(2)=D r and actual multiplicity h. The proof only needs the specified depth at the unique owner.

Suppose there is an integral balanced compensated generator W with
[
 (W)=\mathfrak p^h I,\quad (I,p)=1,\quad 1\le NI=B\le R,
]
and every arch absolute value of W comparable to (Bp^h)^{1/d}. Any fixed inverse ideal-class compensators may be included in I. At each of the d−1 nonowner places mathfrak q, the actual source (a−ζ)/W is well-defined and a p-adic unit. Fix a precision 1≤j≤h. Say these sources admit a **common m-sparse reconstruction** if there exists one polynomial
[
 S(X)=\sum_{i\in E}s_i X^i,\quad E\subset\{0,\ldots,d-1\},\ |E|=m,
]
with arbitrary coefficients s_i in Z/p^j, giving (a−ζ)/W modulo mathfrak q^j at every nonowner place simultaneously. There is NO bound on the least integer heights of the coefficients. Zeros allowed on E mean support at most m.

For every fixed 1≤m≤d−2, if
[
 R^m<c_{D,h,m} P^{dj-hm},
]
where the constant depends also on the fixed balance constants, the number of distinct such rational primes p is
[
 \ll_{D,h,m,\epsilon} R^{1+\epsilon}P^{(m+1)/d}.
]
This includes a union over all support patterns E of the given size, all actual rational integers a, all owner places, and all compensated banks of norm≤R.

In particular, at the FULL contact precision j=h, for any fixed bounded bank R and m≤d−2, this is a power-saving count O(P^{(m+1)/d}). For every actual depth-h owner, interpolation with the d−1 consecutive monomials 1,X,…,X^{d−2} is always possible. Thus except for O(P^{1−1/d}) ambient rational primes in [P,2P], every such genuine owner generator (with fixed bounded bank) has exact MINIMUM support d−1 among all polynomial reconstructions of degree<d. This is sharp generic interpolation complexity, not a relative density estimate among an unknown sparse set of Wieferich primes.

At lower precision j, for fixed bounded banks we also prove the boundary case hm=dj is exceptional in O(P^{1−1/d}) primes. As a result except for O(P^{1−1/d}) ambient primes, the minimum support at precision p^j is at least min(d−1, floor(dj/h)+1). At depth h=2, D=8,d=4 this says that even mod p every common reconstruction generically needs all three monomials, not just at mod p².

## 2. The exact determinantal reduction

Lift the coefficients s_i to rational integers. At each nonowner mathfrak q we have W S(ζ)≡a−ζ mod mathfrak q^j. At the owner this congruence holds automatically, because W and a−ζ both vanish to depth h≥j and S(ζ) is integral. As p splits unramified, the intersection of these d ideals mathfrak q^j is p^j O_K. Hence
[
 W S(\zeta)\equiv a-\zeta\pmod{p^j O_K}.
]
In the integral power basis 1,ζ,…,ζ^{d−1}, form the d×(m+2) integer matrix of columns
[
 \mathcal M(W)=[,W\zeta^i\ (i\in E),\ 1,\ \zeta,].
]
The congruence is a column dependence modulo p^j with the ζ coefficient a unit (−1). Consequently every (m+2)×(m+2) minor vanishes modulo p^j; this statement holds over the ring Z/p^j directly by substituting the linear combination into the determinant.

The power-basis coefficients of the first m columns have absolute values O((Bp^h)^{1/d}), because the fixed embedding matrix has fixed inverse and W is balanced. The last two columns are fixed coordinate vectors. Thus every such minor has magnitude at most C(Bp^h)^{m/d}. Our smallness condition on R ensures this is strictly less than p^j uniformly for p∈[P,2P], so every minor is zero as a rational integer. Therefore rank Mathcal M(W) over Q, equivalently over C, is at most m+1.

Since W is invertible as a field element, the first m columns are linearly independent, and 1,ζ are independent. The exact rank defect says their spans have nonzero intersection: there exist complex (indeed rational) coefficients r_0,r_1, not both zero, and a nonzero T in the monomial span E, such that
[
 W T(\zeta)=r_0+r_1\zeta.
]
No small-height assumption has been inserted; this follows solely from arbitrary-coefficient simultaneous p^j reconstruction and the actual balanced owner determinant.

## 3. Dimension of the invertible rank-defect locus

Over C diagonalize K⊗_Q C via its d embeddings, writing w_l=σ_l(W) and ζ_l=σ_l(ζ), all ζ_l distinct. In the torus w_l≠0 the exact rank defect becomes
[
 w_l T(\zeta_l)=r_0+r_1\zeta_l\quad(1\le l\le d).
]
The parameter space of (r_0,r_1,T coefficients) has m+2 coordinates with common nonzero scaling irrelevant, hence projective dimension m+1. If T has no zeros among the ζ_l, all w_l are uniquely determined as the corresponding ratios, so the image has dimension at most m+1.

If T vanishes at some ζ_l, the numerator linear form must vanish there too. Since r_0,r_1 are not both zero, this can occur at at most ONE of the d distinct roots. This is crucial and does not require a bound on the polynomial degree: sparsity is enough. For a fixed such root, the two constraints T(ζ_l)=0 and r_0+r_1ζ_l=0 are independent nontrivial linear constraints on disjoint parameter blocks. Thus in projective parameter space they lower dimension by two, and the single free nonzero w_l adds one. All other w are determined. This stratum has dimension at most m, and a finite union over l does not increase it.

Therefore the rank-defect locus in the torus, and its Zariski closure, have dimension at most m+1. The estimate is uniform over the fixed finite support patterns, even if E includes widely separated powers. It uses no rationality of auxiliary parameters once the exact determinant relation is available.

## 4. Actual owner factorization, bounded-degree lattice count

For each ideal class choose a fixed integral inverse representative J for the class of mathfrak p. For sufficiently large p these fixed ideals are p-coprime. As in the earlier actual rational-source factor-count theorem, we may factor the actual owner generator as
[
 W=\delta V^h,\quad (V)=\mathfrak p J,\quad (\delta)=I J^{-h}.
]
Here δ ranges over finitely many chosen balanced generators of that fractional bank ideal modulo hth powers of units: choose one balanced generator δ_0 via the cocompact logarithmic unit lattice, and absorb the hth-power part of the unit W/(δ_0 V_0^h) into V_0. The bank generator δ has all Arch conjugates comparable to B^{1/d}, hence every conjugate of V is comparable to p^{1/d}, with constants uniform in I,R because the field, classes, h and chosen finite unit representatives are fixed. V is integral and |N_K V|=p N J. Its integral power-basis coordinates are O(P^{1/d}).

Now fix bank I, class representative J and one of the finitely many δ. In the split coordinates, V↦δ V^h is coordinatewise hth power times fixed nonzero constants, a finite map of the torus. Thus the inverse image of the exact defective locus has dimension at most m+1. In the original integral basis it is defined on the nonzero-coordinate torus by the polynomial minors of Mathcal M(δ V^h), each of total degree hm in the d coordinates of V. The number and degree of equations are bounded solely in terms of D,h,m. The closure of their torus part is the union of irreducible components of the full zero locus that meet that torus, so its total degree is bounded uniformly in δ. To justify this bound without any arithmetic-height assumption, intersect successively with the finitely many hypersurface equations: components contained in a new hypersurface keep their degree, while the other components intersect with sum of degrees at most the old degree times the hypersurface degree by Bézout. Starting from affine d-space gives a degree bound depending only on the number and maximum degree of the equations. Removing components contained in the coordinate hyperplanes cannot increase it.

We use the elementary grid estimate that a complex affine variety of dimension ≤n and bounded sum of irreducible degrees A has at most O_{d,A}((1+L)^n) points with all integer coordinates in [−L,L]. Indeed treat each irreducible component separately. At dimension zero it has at most its degree many points. At positive dimension choose a coordinate nonconstant on the component, and slice by each of its O(1+L) possible integer values. The slice is proper, has dimension at most n−1, and sum of degrees at most the original degree by the hyperplane case of Bézout; apply induction. Sum over the bounded-degree irreducible components. This proof is uniform in the coefficients of the equations.

Take L=C P^{1/d}. For each bank/class/unit choice there are O_{D,h,m}(P^{(m+1)/d}) possible actual V in this defective algebraic locus. Each V determines the rational prime p by its norm p N J. The number of integral ideals I of norm≤R is O_{K,ε}(R^{1+ε}): for each rational integer n the possible prime ideal factors over each rational prime ℓ|n number at most d, so the number of ideals of norm n is bounded by τ(n)^d=O(n^ε), and sum over n. Multiplying the bounds, and summing over finitely many J, unit representatives and E, proves the stated incidence theorem.

## 5. Boundary hm=dj, fixed bounded bank

For fixed R, if hm=dj, each integer minor M(V) is divisible by p^j and bounded in magnitude by C_R p^j. Write
[
 M(V)=n p^j=n (N_K(V)/N J)^j
]
with n in a fixed finite interval of integers. Here K is totally imaginary CM, so N_K(V)>0 for nonzero V, and the norm identity holds without a sign. For at least one particular maximal minor polynomial M(V), it is not identically zero: choose any embedding coordinate value vector for W equal to a suitable monomial? For arbitrary E a general invertible W with rank m+2 exists by the dimension calculation in section 3, since m+1<d, and the finite power map is surjective on the complex torus. Thus at least one minor polynomial is nonzero. Use such a minor for this fixed δ and E.

More importantly M(V) is not proportional to (N_K V)^j. To see this even though the minors are written in the integral basis, pass to split coordinates for V. The original columns are fixed linear combinations of the embedding rows, so by multilinearity each original minor is a fixed linear combination of embedding-row minors. An embedding-row minor expands along the two fixed columns 1 and ζ; every surviving monomial in V uses exactly m DISTINCT coordinates V_l to exponent h, because each row of any W-column has the common factor w_l=δ_l V_l^h. Thus all monomials of M have support of size exactly m<d (or some terms cancel). On the other hand (N_K V)^j is the monomial product of ALL d split coordinates to exponent j≥1. Hence a nonzero M cannot be proportional to it. For each of the finitely many n, the relation M−n(N_K V/N J)^j=0 is a nonzero polynomial equation of bounded degree, including n=0. By the same grid estimate it has O(P^{(d−1)/d}) integral V of the required height. Sum over the finite fixed-bank choices, classes, units, support patterns and integers n to get the boundary density-zero bound.

One can also use all minors: if their vector of normalized integer values n is nonzero, the corresponding full column span of dimension m+2 is fixed by its Plücker coordinates. In particular Wζ^i lies in this fixed subspace for each i∈E, and any one i restricts W to a fixed linear subspace of dimension m+2, so the finite inverse map gives O(P^{(m+2)/d}) possible V when m≤d−3. If all normalized values are zero, the stronger rank-defect dimension m+1 applies. This optional refinement requires only bounded-bank finiteness of the normalized vector and gives the boundary exponent min(d−1,m+2)/d. The nonproportional-minor argument already suffices for the generic support threshold in all cases.

This proves the announced lower-precision minimum support. For precision j and fixed bank, all m≤d−2 satisfying hm<dj are exceptional by sections 2–4, and equality hm=dj is exceptional as just shown. The largest such m is min(d−2,floor(dj/h)); taking the finite union gives exceptional count O(P^{1−1/d}) and minimum support at least min(d−1,floor(dj/h)+1).

## 6. Exact generic full support, normalized coefficient collisions, prime-rank incidence

At any precision j, since the d roots of Φ_D reduce distinctly modulo p, interpolation on the d−1 nonowner roots via powers 1,X,…,X^{d−2} is possible over Z/p^j: the corresponding Vandermonde determinant is a product of p-units. Thus min support≤d−1 for every actual owner. The complete coefficient vectors of all degree<d interpolants form one coset of the kernel of evaluation at the nonowner roots. This kernel is generated over Z/p^j by
[
 L(X)=\Phi_D(X)/(X-a)=\sum_{i=0}^{d-1}a^{d-1-i}X^i\pmod{p^j},
]
because a^d+1≡0 and a reduces to the owner root. Indeed these coefficients give a monic polynomial of degree d−1 with unit leading coefficient; it vanishes at all nonowners and is a unit at the owner (its value there is d a^{d−1}, a unit). Subtracting a suitable multiple from any kernel element gives degree≤d−2 vanishing at d−1 distinct roots, hence zero by Vandermonde.

If one interpolant has coefficient vector c_i, define normalized coefficients b_i=a^i c_i modp^j. Changing by λ L(X) changes all b_i by the same constant λ a^{d−1}; as a is a p-unit every common shift is possible. Since multiplying by a^i is a unit operation for each coefficient, its support is unchanged. Therefore the minimum support of the source vector is exactly d minus the largest multiplicity of a single normalized coefficient value among the b_i. At full precision the generic min support d−1 means all d normalized values are pairwise distinct, already independently of choice of interpolant. More quantitatively a multiplicity of at least ℓ≥2 at full depth forces m=d−ℓ or less, and for fixed bank the count is O(P^{(d−ℓ+1)/d}) by the theorem (the all-zero interpolation case is impossible because actual sources are units). This is a collision census of true native owner source digit vectors, not of arbitrary numerical residues.

For a native Fermat prime rank r, a=2^r and ord_p(2)=D r. Then each actual p determines its unique prime rank. On r∈[X,2X], restrict to p≤X^γ and B≤p^ρ for fixed γ≥1,ρ≥0, with (h+ρ)m<dj and γ(ρ+(m+1)/d)<1. Summing the dyadic p-count gives O(X^[γ(ρ+(m+1)/d)+ε])=/o(X/logX), for sufficiently small ε. Thus a density-zero fraction of prime ranks can have such a genuine sparse-source owner in this corridor. In fixed bank and full precision, m=1 gives a cutoff p≤r^{d/2−δ} for any δ>0; more generally polynomial degree k gives m=k+1 and cutoff exponent d/(k+2). The actual rank association is used only to count incidences; we do not assume every rank owner has bounded source support or bounded coindex.

## Scope

This theorem distinguishes source profile complexity for actual balanced native prime-power owner generators from the earlier projected angle counts and coefficient-height reconstruction exclusions. It is unconditional and permits arbitrary interpolation coefficients modulo the actual prime power. Its generic sharpness is an ambient prime-count statement; the exceptional set could still include all actual Wieferich owners, and owners with generic maximal support are not excluded. No fixed-shift squarefree-infinitude assertion.
