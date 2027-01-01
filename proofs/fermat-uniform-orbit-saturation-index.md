# Uniform saturation of the actual Fermat four-point CM lattice

1 January 2027. This strengthens the [all-owner rank theorem](fermat-all-owner-two-CM-orbit-denominator-height.md) to a uniformly bounded index in its entire rational Mordell–Weil span, including arbitrary composite denominators, every fixed prime power, and inherited contacts. It is an actual arithmetic saturation theorem from the exponentially deep denominator at 2, not a class-group bound or singleton exclusion.

Retain n divisible by8, s=2^{n/8}, u=s², 2^n+1=Tz² with T positive squarefree, K=Q(ζ8), and the four explicit P_j on E_T:y²=x³−4T x²+2T²x from the preceding proof. They are Z-independent modulo torsion, have canonical heights O(n), and their span equals the free rank-two Z[√−2]-span of P_0,P_1. On the fixed untwist E'_1 over K'=K(√T), degree≤8, their formal logarithms at a specified place over 2 are, up to one common sign,

    G(ζ^j s),   G(w)=∫_0^w (a²−1)/√(1+a⁸) da.

The coefficient of w is −1 and all other terms have valuation at least 3v₂(w) for v₂(w)≥1, from the exact binomial expansion in the previous proof. The K' completion here is the FIXED Q₂(ζ8), since T≡1 mod8 gives √T∈Q₂.

**Theorem.** Let Γ_n=E_T(K)/E_T(K)_tors and Λ_n=Σ Z[P_j]⊂Γ_n. Its saturation

    Λ_n^sat = Γ_n ∩ (Λ_n⊗Q)

has uniformly bounded index I_n=[Λ_n^sat:Λ_n]≤C, for an absolute constant independent of n. In particular all the explicit four-point independent classes remain free modulo every prime p>C, without assuming p>n or any valuation/contact property.

**Proof.** Mordell–Weil finiteness and rational independence identify Λ_n^sat with a lattice in Q⁴ containing Z⁴, of covolume 1/I, where I=I_n. Since I annihilates the quotient, its vectors have all denominators dividing I. Minkowski applied to a symmetric four-dimensional box gives a nonzero c=(c_0,...,c_3) of this lattice with max |c_j|≤2 I^{-1/4}. Choose R∈E_T(K) representing the class with rational coordinates c. In other words I R−Σ[I c_j]P_j is torsion. R is nontorsion. The canonical height norm on the rational Mordell–Weil space and the known O(n) point heights give

    ĥ(R) ≤ (Σ |c_j| sqrt(ĥ(P_j)))² ≪ n/√I.

On fixed E'_1, the untwisted R' lies in degree≤8, so the positive Northcott floor for non-torsion canonical height implies I≪n². Hence all coefficient denominators and their reciprocal 2-adic valuations have size O(log n) on the logarithmic scale.

Let H be the fixed deep formal subgroup of E'_1(Q₂(ζ8)) given by v₂(t)≥2. It is an open subgroup of finite index (local elliptic compactness), torsion-free by injectivity of the formal log. Choose a fixed positive integer M annihilating the finite quotient by this subgroup. This integer is independent of n,T and R. Then MR'∈H and M also kills every local torsion point. For large n all P'_j already lie in H, and the chosen local twist isomorphism sends the actual torsion relation to a torsion relation killed by M. Formal logarithms therefore give the exact equality

    log_E(MR') = ± M Σ c_j G(ζ^j s).

Set S=Σ c_j ζ^j≠0, since 1,ζ,ζ²,ζ³ are a rational basis. The element IS is a nonzero algebraic integer with absolute conjugates ≤8 I^{3/4}; hence 0≤v₂(Norm_K/Q(IS))≤O(log(I+1)). Since 2 is totally ramified in K, v₂(IS)=v₂(Norm(IS))/4. Subtracting v₂(I) gives |v₂(S)|=O(log(I+1))=O(log n). Also v₂(c_j)≥−v₂(I) for nonzero coefficients. The exact log expansion thus gives

    Σ c_j G(ζ^j s) = −s S + O_{v₂}(3n/8−v₂(I)),

where O_{v₂}(A) denotes an additive term of valuation at least A. The leading term has valuation n/8+v₂(S)=n/8+O(log n), strictly smaller than the error valuation. Consequently

    v₂(log_E(MR'))=n/8+v₂(S)+v₂(M)=n/8+O(log n).

Because MR'∈H the formal t has the same valuation as its logarithm, with no torsion ambiguity. The good-at-infinity integral expansion of x gives

    v₂(x(MR'))=−n/4+O(log n).

This one completion contributes at least a fixed positive multiple of n to the absolute logarithmic height of x(MR') (local degree weight ≥1/8). The fixed curve height comparison implies ĥ(MR')≫n. On the other hand ĥ(MR')=M² ĥ(R)≪n/√I with M fixed. Combining proves I≪1, uniformly. Enlarge C over the finitely many smaller n if desired.

For a prime p>C, the lattice quotient has no p-torsion, so Λ_n injects into Γ_n/pΓ_n modulo p. If a combination of the actual points were p-divisible on the full elliptic group, its image in Γ_n would be p-divisible, forcing coefficients multiples of p. Thus the four actual points are independent modulo pE_T(K). Their exact O₂ module structure yields the two local CM classes as before. This uniform saturation controls only the explicit two-CM-point span; it makes no upper-bound assertion about additional Mordell–Weil rank or any p-primary Tate–Shafarevich group. No arbitrary repeated owner or fixed-shift squarefree row is excluded.
