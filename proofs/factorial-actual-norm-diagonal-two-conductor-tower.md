# Actual row norm and class relations in the reverse factorial cubic

AI-assisted partial theorem, 29 December 2026. Let c>0 be fixed, n sufficiently large, n!=RU³ with R cube-free, M=n!+c, and K=Q(θ), θ³+3cRUθ+2c²R=0. Write O for its maximal order, A=Z[θ]. By the [classical trace-three unit criterion](factorial-trace-three-classical-unit-criterion.md), the distinguished fundamental unit ε=1+3Uθ/(2c) belongs to A, and every intermediate order between A and O has all the maximal-order units. We use the local decomposition from the [exact conductor kernel](factorial-reverse-cubic-exact-conductor-kernel.md).

## 1. The actual norm and local valuations

The integral element λ=Uθ+c=(c/3)(2ε+1) has minimal polynomial

    G(Y)=Y³−3cY²+3cMY−c²M,

so N(λ)=c²M. For every p>n with h=v_p(M)≥1, we have p∤6cRU. The algebra K⊗Q_p is Q_p×L_p, L_p quadratic étale, from the factorization into the simple and double blocks modulo p. Write λ_0 for the simple-block coordinate and λ_1,λ_2 for the quadratic conjugates (or the two split coordinates). The simple root λ_0≡3c mod p satisfies v_p(λ_0−3c)=h: G(3c)=8c²M and the quotient (G(3c)−G(λ_0))/(3c−λ_0) is a p-unit by reduction to the simple derivative. In the quadratic block, Tr λ=3c−λ_0 has valuation h and N_L λ=c²M/λ_0 has valuation h. The quadratic discriminant therefore has valuation h since p is odd; v_p(λ_1−λ_2)=h/2, and each root has valuation h/2 by the Newton polygon. Valuations have v_p(p)=1 throughout. Write j=⌊h/2⌋.

If h=2j is even (j≥1), y=λ/p^j in the quadratic block is a unit, with trace valuation j and norm a rational unit. The two residues are distinct and opposite (including the unramified quadratic case); y is not in Z_p+p^jO_L, and y²=(Tr y)y−N_L y is a unit in that order. Hence its class in the cyclic group O_L^×/(Z_p+p^jO_L)^× is exactly the unique element of order two. At h=2j+1, y=λ/p^j is a uniformizer; Tr y has valuation j+1, N_L y valuation one. Thus y²/p=(Tr y/p)y−N_L y/p is a unit in Z_p+p^jO_L. These are exact identities at actual row primes, not formal solutions of a congruence with a free cofactor.

## 2. Diagonal two-class and odd-depth relation

Choose a finite bank E of the actual even-depth exterior primes and D of the actual odd-depth ones; write h_p for depth. Let B be the intermediate order with canonical quadratic block Z_p+p^⌊h_p/2⌋O_L at these selected primes, maximal at every other prime, and maximal simple block at every selected prime. This exists by intersecting the finitely specified local orders with O, and contains A.

Use the standard isomorphism between invertible fractional ideals locally equal to the order at conductor primes and maximal-order fractional ideals locally equal to O in the corresponding conductor factors; here the simple component is unrestricted because its conductor is the full simple block. More explicitly, an O-ideal with unit quadratic components at all nonmaximal blocks is assigned the B-fractional ideal with those components equal to the local quadratic order and its remaining maximal components unchanged. This is multiplicative, bijective onto the corresponding group, and agrees with ordinary extension/contraction for integral ideals coprime to the conductor; it does not mean naive intersection for arbitrary fractional ideals.

First take D empty. The O-fractional principal ideal (α), where α=λ/∏_{p∈E}p^{h_p/2}, is prime to the conductor in the stated componentwise sense. Its corresponding B-ideal has a class in ker(Pic(B)→Cl(O)), whose local coordinates, up to inversion according to the class-sequence convention, are α in the selected quadratic blocks. For p∈E, this is a rational p-unit times y above. Consequently the class is exactly the diagonal element of order two across E, nontrivial at every selected prime. In fact each coordinate order-two class can already be constructed from the local conductor exact sequence; the additional conclusion is that the single actual norm element λ realizes their simultaneous diagonal via its ideal.

For arbitrary D, let Q_p be the unique prime of O of the ramified quadratic block at p∈D and S_p the simple-block prime, so (p)=S_p Q_p². For the fractional ideal

    I=(λ) ∏_{p∈E}(p)^{-h_p/2} ∏_{p∈D}Q_p^{-h_p},

all selected quadratic components are units. Denote its corresponding B-ideal class by [I]_B, and likewise [S_p]_B for the simple primes (each prime to the conductor). The element

    β=λ²/∏_{p∈E∪D}p^{h_p}

is a unit in every selected quadratic suborder by Section 1; all other factors in those local expressions are rational p-units. Hence its principal B-fractional ideal belongs to the above group and extends to (β). In O,

    (β)=I² ∏_{p∈D}S_p^{-h_p}.

Multiplicativity of the componentwise ideal correspondence gives the exact relation in Pic(B)

    2[I]_B = Σ_{p∈D} h_p [S_p]_B.

In particular the odd-depth bank's weighted simple-prime sum belongs to 2 Pic(B), not merely to 2 Cl(O). The formula includes h_p=1; those selected blocks are maximal and their local conductor factors trivial.

## 3. Deeper conductor stabilization

For every p in the selected bank, increase its local quadratic conductor exponent from j_p=⌊h_p/2⌋ to k_p≥j_p, defining B'⊂B maximal in the same other components. We now show Pic(B')→Pic(B) is an isomorphism, even though the local indices may grow arbitrarily. This is the simultaneous factorial counterpart of the [dyadic trace-three conductor tower](dyadic-trace-three-cubic-fundamental-units.md).

The distinguished unit's quadratic conjugate ratio satisfies

    v_p(ε_1/ε_2−1)=h_p/2,

because ε=(3λ/c−1)/2, the ε_i are units, and p∤6c. For a unit x of O_L, membership in (Z_p+p^k O_L)^× is equivalent to x−bar(x)∈p^k O_L (2 invertible, split case included). In the ramified case this anti-invariant difference has valuation a half-integer with fractional part 1/2 (or infinity); thus membership is equivalently v_p(x/bar(x)−1)≥k+1/2. For split/unramified the threshold is k. For even h≥2 the initial ratio valuation j≥1, and for odd h it is j+1/2. The p-adic logarithm is valid and isometric at those valuations, since p≥5; alternatively the binomial lifting identity gives the valuation of the ratio raised to m as h/2+v_p(m). Therefore the exact local order of ε in the deeper unit quotient is p^(k−j), including j=0 in the odd case.

The order quotient for B at the selected block has cardinality (p−χ)p^(j−1) when h even, and p^j when odd, as computed in the conductor kernel note; for B' replace j by k. Hence the total local product grows by ∏p^(k_p−j_p). The image of O^×=⟨−1,ε⟩ in the deeper conductor product has exactly that order: the sign is trivial, and the individual prime-power orders have mutually coprime bases, so the cyclic image is the entire product of relative kernels. At B the unit image is trivial. By the order class exact sequence, the conductor kernels for Pic(B')→Cl(O) and Pic(B)→Cl(O) have equal cardinalities. The natural surjection Pic(B')→Pic(B) (extension of ideals, each class represented away from the larger conductor) is consequently an isomorphism.

The diagonal two-class and odd-depth relation of Section 2 thus have unique lifts to every such deeper Picard group, but no arbitrary singleton exclusion follows. In particular a larger exterior conductor does not produce new independent classes in this tower; its entire additional local p-power quotient is exhausted by the actual global fundamental unit. This structural result does not establish either fixed-shift squarefree-infinitude assertion of Erdős #1102.
