# Joint odd division fields for arbitrarily large lists of torsion-anchored S-units

29 December 2026. AI-assisted structural research, no priority claim. This builds on [uniform individual division fields](torsion-anchored-rational-sunit-uniform-division-fields.md) and [uniform field multiplicity](torsion-anchored-sunit-uniform-field-multiplicity.md). No statement about excluding generic isolated square owners is claimed.

**Theorem.** Fix E/Q in short Weierstrass form, a rational finite torsion abscissa a, and a finite rational prime support S. Remove the finitely many exceptional rational S-units u from the individual uniform odd-division theorem. For every finite set U of distinct remaining S-units, there is a subset U' with |U'|≥c_{E,a,S}|U| such that, for every odd m≥3 simultaneously, the joint splitting field of the m-division fibers of the points P_i=(a+u_i,y_i) for u_i∈U', over the full torsion field A∞=Q(E_tors), has translation group E[m]^{|U'|}. Consequently it has the same full relative translation group over Q(E[m],y_i:i∈U').

The cardinality of U may be arbitrarily large. The assertion is about one subset independent of m; it does not require a fixed block length, independent quadratic characters, or private prime divisors of each quadratic kernel. In addition, if E has no rational point of order two, then the subset may be chosen so that for r=|U'|, d=ceil(log₂(r(r−1)/2+1)), and all m≥2, the joint translation group over A∞ contains the full odd part and contains 2^d E[2^v]^r in its 2-primary component (v=v₂(m)); in particular its index in E[m]^r is at most 2^(2dr), uniformly in m. The individual even-division exceptions are also removed in this version. No full 2-projection is asserted generally.

For example, for any fixed b≥2 and c≠0, on a residue n=3s+r with the fixed Mordell curve y²=x³+b^(2r)c, take a list of actual shifted powers b^n+c with n sufficiently large. A positive fraction of any such list has fully independent joint odd division groups, irrespective of the length or spacing of the list. All moduli enjoy the bounded index version whenever the fixed Mordell constant is not a rational cube.

## 1. The twist action on the joint translation group

For each point P_i let K_i=Q(y_i), quadratic or trivial, with associated quadratic character χ_i of Gal(overline Q/Q) (trivial if K_i=Q). By the Weil pairing, A∞ contains all cyclotomic fields, and hence by Kronecker–Weber all quadratic K_i. For any m, choose [m]R_i=P_i and let L=A∞(R_i:1≤i≤r). This extension is Galois over Q: every σ sends P_i to χ_i(σ)P_i, thus σR_i is χ_i(σ)R_i plus an m-torsion point. The relative Galois group W=Gal(L/A∞) is a subgroup of E[m]^r by the translation map g↦(gR_i−R_i)_i. It is stable under conjugation by the absolute Galois group of Q.

At a prime ℓ dividing m let W_ℓ be the image of W under prime projection [m/ℓ] coordinatewise. Write V=E[ℓ] as a mod-ℓ representation of the absolute Galois group. Direct conjugation gives on the i-th coordinate the linear action

σ⋅w_i = χ_i(σ) ρ_ℓ(σ) w_i.

Indeed σ⁻¹R_i=χ_i(σ)R_i+T_i with T_i torsion, fixed by g; subtraction after conjugating gives that formula. Thus W_ℓ is a submodule of the direct sum of the twists V⊗χ_i.

Each projection onto an individual V is surjective by the earlier uniform division theorem. To see explicitly why the theorem over finite torsion levels suffices over A∞, the relative ℓ-division extension of P_i over K_i(E[ℓ]) is finite; if base change to A∞ shrank its translation group, the required intersection would lie in K_i(E[M]) for some finite M divisible by ℓ. This contradicts full M-division translations from the individual theorem, whose ℓ-projection over that finite level is necessarily full. Restricting the joint extension to the individual one is surjective. This argument applies to every odd ℓ and every prime-power level ℓ^v (including 2^v when there is no rational 2-torsion), by replacing ℓ by ℓ^v throughout the finite-intersection argument. If all prime projections are full jointly, Nakayama on each primary component and CRT yield full W.

## 2. Large odd primes: no repeated simple summands

By Serre's open image theorem, for non-CM E all sufficiently large ℓ have full GL₂(F_ℓ) mod-ℓ image. In the CM case, the CM open image theorem over its imaginary quadratic endomorphism field F_CM gives full local Cartan C_ℓ units for all sufficiently large ℓ, and over Q the image contains the nontrivial normalizer coset (the element acting by conjugation on the CM order), so is the full normalizer. Exclude a fixed finite set of primes including 2,3, the bad torsion-image levels and CM conductor. Sources for these standard open image inputs are given in the linked individual division proof.

For each remaining ℓ the representation V over Q is simple: GL₂ acts irreducibly; the nonsplit Cartan is an irreducible multiplication representation, and the split Cartan eigenlines are exchanged by the normalizer. A quadratic twist remains simple.

Suppose V⊗χ_i and V⊗χ_j are isomorphic. Then V≅V⊗ψ with ψ=χ_iχ_j. The character ψ must be trivial on ker ρ_ℓ: on that kernel identity acts as I in V but as ψ I on the twist; in odd characteristic I≠−I. Hence ψ factors through the finite mod-ℓ image. Isomorphic twists have equal traces, so for all matrices g with ψ(g)=−1 one must have tr(g)=0.

In the non-CM case the only possible nontrivial quadratic character of GL₂(F_ℓ) is the quadratic determinant character, because SL₂(F_ℓ) is perfect for ℓ≥5. There is a nonsquare d₀∈F_ℓ^× with d₀≠−1 (there are at least two nonsquares); diag(1,d₀) would have ψ=-1 and trace 1+d₀≠0. This is impossible. Therefore only the trivial character is a self-twist.

In the CM case if ψ restricts nontrivially to C_ℓ, half of C_ℓ would have zero trace. In the split Cartan exactly ℓ−1 out of (ℓ−1)² elements have trace zero (a+b=0). In the nonsplit Cartan exactly ℓ−1 of ℓ²−1 nonzero field elements have field trace zero. Both numbers are strictly smaller than half for ℓ≥5. Thus ψ must be trivial on C_ℓ, and hence is either trivial or the quadratic character of F_CM corresponding to normalizer quotient. We need no assertion about whether either of these possibilities occurs; excluding equal kernels and the CM ratio suffices.

Therefore if the K_i are distinct and, in CM case, their characters are not related pairwise by χ_CM, the large-prime twisted simples V⊗χ_i are pairwise nonisomorphic. A submodule of a direct sum of pairwise nonisomorphic simple modules that surjects each coordinate is the entire sum: the ambient module is semisimple and every simple submodule is contained in its unique isotypic summand. It follows that W_ℓ=V^r for every such large odd prime, with no restriction on r.

## 3. Finitely many exceptional odd primes and one simultaneous subset

At a fixed exceptional odd ℓ, V itself need not be simple. Instead restrict the twisted action to ker ρ_ℓ, under which each coordinate is acted on just by χ_i. If all restrictions are distinct, its finite image under the sign character vector is a finite elementary abelian 2-group. Since ℓ is odd, the character idempotent

|H|⁻¹ Σ_{g∈H} χ_i(g) g

acts as identity on the i-th coordinate and zero on all others. Here H denotes the finite sign image: each sign tuple is represented by a lift in the acting Galois group, and the action depends solely on that tuple. Thus individual surjectivity of W_ℓ implies every coordinate lies in W_ℓ and the joint projection is full, regardless of any reducibility of V. The restrictions of χ_i,χ_j coincide only if their ratio factors through Gal(Q(E[ℓ])/Q). The latter has finitely many quadratic characters, corresponding to the quadratic subfields of that fixed finite field.

Make a finite set B of quadratic characters consisting of the trivial character, χ_CM if applicable, and all quadratic characters of the finitely many exceptional mod-ℓ torsion fields. The earlier uniform field multiplicity theorem says that each K_i occurs for at most a constant C=C_{E,a,S} different u. Thus from any finite list U first retain one point per K_i, obtaining at least |U|/C points. Form a graph on these distinct characters, joining two if their ratio belongs to B. The maximum degree is at most |B|−1 because for each prescribed ratio there is at most one other character. Greedy selection gives an independent set of at least 1/|B| of the vertices. On this subset all conditions of Sections 2 and 3 hold at once, independently of the list size and m. All odd prime projections are full and CRT/Nakayama prove the stated exact joint odd theorem. If the base is the smaller Q(E[m],y_i:i∈U'), its relative group contains the full one over A∞ and embeds in the same E[m]^r, so is also full.

## 4. A uniform 2-primary index bound

Assume E has no rational 2-torsion. Remove the finite set of additional exceptions from the earlier all-modulus individual theorem, so every individual 2-power translation group is full. Enlarge B by the quadratic characters of all quadratic subfields of Q(E[2^∞]). This is a finite set: prime-to-residue-characteristic torsion of the good-reduction curve is unramified, so this pure 2-torsion field is unramified outside 2 and the finite primes of bad reduction. Quadratic extensions of Q unramified outside a fixed finite set are finite in number. The same graph selection retains a fixed positive fraction of U, and ensures the χ_i have distinct restrictions to Gal(A∞/Q(E[2^∞])).

Indeed every ratio trivial on that group would correspond to one of the excluded quadratic fields. Its finite sign image H₀ is an elementary abelian 2-group and acts on each E[2^v] by signs only, since it fixes the entire 2-power torsion. Choose d=ceil(log₂(r(r−1)/2+1)) independently uniformly sampled elements of H₀. For each pair of distinct characters the probability of identical values on all these elements is 2^−d, since their ratio is nontrivial; the union bound over pairs is strictly less than one when r≥2. Thus some choice separates all r characters, and the subgroup H generated in the sign image has order 2^e with e≤d. For r=1 take H trivial and d=0. The integer group-ring operator

Σ_{g∈H} χ_i(g) g

acts on the direct sum E[2^v]^r as multiplication by 2^e on coordinate i and as zero elsewhere. There is no division by 2 here. For each sign tuple choose any Galois representative; its action on the 2-primary component depends only on that tuple. No finite subgroup lift to Galois is needed. Apply the operator to the joint relative group, which is stable, and use the surjectivity of its individual projections at 2^v. This shows it contains 2^e E[2^v]^r and in particular 2^d E[2^v]^r. The index bound is 2^(2r min(v,d))≤2^(2rd), as stated. Odd primary projections are already exact (or equivalently apply Sections 1–3 to each odd primary component of this same group). This argument also works over the smaller finite torsion field because its relative group contains the one over A∞.

If one additionally extracts a subset on which the sign characters on H₀ are linearly independent over F₂, there exists for each i a group element flipping only that coordinate. Then 1−g isolates twice the i-th coordinate, so the 2-primary index is at most 2^(2r). Among N distinct nontrivial restrictions, a spanning-space basis has size at least log₂(N+1); after deleting a possible trivial restriction this supplies a logarithmic-size subset with this stronger index. This is optional and trades subset size for a better even-primary bound.

The bounded-index argument deliberately does not assert full 2-primary independence; sign twists are indistinguishable modulo 2. Exact full even independence may need extra arithmetic, such as private primes at which one quadratic kernel ramifies and the others do not.

Neither the main exact joint odd result nor the even index bound proves that individual original shifted values are squarefree infinitely often.
