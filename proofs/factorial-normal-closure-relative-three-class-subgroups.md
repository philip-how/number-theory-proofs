# Exact relative 3-class relation space in the reverse factorial S3 closure

AI-assisted partial theorem, 29 December 2026. This treats the cyclic cubic extension of the quadratic resolvent in the actual reverse factorial field. It complements the [cubic 3-subgroup](factorial-reverse-cubic-exact-three-class-subgroups.md) and the [relative and absolute 2-subgroups](factorial-normal-closure-relative-two-class-subgroups.md), and uses only the classical trace-three unit conclusion, elementary ideal theory and Dirichlet's theorem.

## 1. A cyclic-prime-degree invariant ideal lemma

If L/F is cyclic of prime degree l, with generator τ, let I_F,I_L be fractional ideal groups, embedding I_F by extension. Then

I_L^{⟨τ⟩}/I_F ≅ ⊕_(q finite ramified in L/F) F_l,

because split-prime invariant exponents are constant, inert primes are extended, and a ramified q extends to Q^l. Its map to Cl(L)/im Cl(F) has elementary abelian image. Its kernel consists exactly of invariant principal ideal classes modulo I_F, since principal times extended is the condition on classes.

For U=O_L× and U^1 its relative norm-one units, Hilbert 90 maps U^1 onto these principal ideal classes: for u∈U^1, choose α∈L× with τ(α)/α=u and take (α) modulo I_F. An alternative α differs by an element of F×, and a coboundary τ(η)/η changes α by a unit. Hence this map factors through H¹(⟨τ⟩,U) and is surjective onto the kernel. In particular it factors through U^1/(τ−1)U^1, since its coboundaries already vanish.

We specialize to l=3. Let T_1 denote the torsion of U^1 and M_1=U^1/T_1 its free lattice. Its rank is rank U_L−rank U_F: norm lands in U_F and on U_F⊂U_L is the cube map, of full rank. The operator 1+τ+τ² is zero on M_1, and thus over Q its characteristic representation consists of copies of the nontrivial irreducible quadratic representation with polynomial X²+X+1. In particular there are no fixed rational vectors, and the determinant of τ−1 on M_1 has absolute value 3^(rank M_1/2). Thus

|H¹(⟨τ⟩,U)| ≤ |U^1/(τ−1)U^1| ≤ |T_1|·3^(rank M_1/2).       (1)

The first quotient is killed by 3: in additive notation on U^1, 3−(1+τ+τ²)=(1−τ)(2+τ), and the relative norm is zero. Consequently (1) gives a dimension bound on the kernel of the indicated map of ramified-prime vectors. We need no capitulation hypothesis or equality of this bound in general.

## 2. The actual cyclic cubic extension and its ramified primes

Fix c>0 and n sufficiently large, let A=n!/c, N=27A/4, write n!=R U³ with R cube-free, and choose σ∈{+1,−1}. Set M=n!+σc and

K=Q(θ),    θ³+3σc R U θ+2c²R=0,
ε=1+σ 3Uθ/(2c),    (ε−1)³=−σ N ε.

For σ=+1 this is the classical reverse exact fundamental unit, and for σ=−1 the [negative reverse primitive unit](factorial-negative-reverse-cubic-primitive-unit.md) (rank two). Both cubics are irreducible, with Galois group S3: the positive sign has signature (1,1), and the negative sign has positive discriminant squareclass 3(A−1) with odd 3-adic valuation. The normal closure L and its quadratic subfield F are

F=Q(√(−3σc M)),   L=K F,   Gal(L/F)≅C3.

The positive sign has imaginary F and totally imaginary L (signature (0,3)); the negative sign has real F and totally real L (degree 6).

Write T={rational primes l:3∤v_l(N)}. Every l∈T has total ramification in K by the unit relation, since at every P|l the identity 3v_P(ε−1)=e(P/l)v_l(N) forces 3|e. As L/K has degree two, the ramification index in L/Q is divisible by3; since e(F/Q)=1 or2, the relative L/F index is 3 at every prime over such l.

For good interior l≤n, l∤6c, the discriminant of the polynomial for θ has valuation 2r where r=v_l(n!) mod3. If r=0 it is unramified in K and hence in its Galois closure; if r≠0 it is in T and the relative extension ramifies as just shown. F is unramified at these l, and its local quadratic character is (−3/l), because M≡σ c modl and c is a unit. Thus such an l splits into two primes of F for l≡1 mod3 and is inert for l≡2 mod3. Both primes in the split case, or the one prime in the inert case, ramify in L/F.

At every actual exterior p>n, no relative L/F ramification occurs: if p∤M the polynomial discriminant is a unit, while at p|M the cubic splits locally into its simple rational root and a quadratic block with the discriminant squareclass defining F, so the local normal closure has degree at most two and is already supplied by F. Hence neither even nor odd-depth exterior p is ramified in the relative cyclic cubic extension.

Let t_ram be the total number of finite primes of F ramified in L/F. Let t_1,t_2 be the numbers of good l≤n with v_l(n!) not divisible by3 and l≡1,2 mod3 respectively. We have exactly

t_ram =2t_1+t_2+O_c(1),

where the bounded difference consists only of possible primes over the fixed bad rational primes dividing 6c. By the prime number theorem in these two fixed reduced progressions, for each finite factorial valuation bin (n/(k+1),n/k] the count is asymptotic to half its prime count. The tail l≤n/K has relative count O(1/K) for fixed K and n large; taking the limits as in the earlier t_3 asymptotic gives

t_1∼t_2∼(κ₃/2)n/log n,    t_ram∼(3κ₃/2)n/log n,
κ₃=½log3+π/(6√3).

## 3. Exact relation vectors, positive sign

Apply Section 1 to L/F. In the positive nonpure case F is imaginary and L totally imaginary, so the norm-one lattice rank is 2. The torsion T_1 is trivial: a root of unity in the S3 Galois field L generates an abelian Galois subfield, which has degree at most two (S3 abelianization C2). The only possibility for root-of-unity torsion divisible by3 is μ6, and then F=Q(√−3). This latter case is exactly the pure cubic case by the discriminant/Cardano equivalence in the [exact 3-subgroup theorem](factorial-reverse-cubic-exact-three-class-subgroups.md). In the nonpure case the torsion order is prime to3, and because it is in F its norm is its cube, so no nontrivial torsion has norm one. Formula (1) therefore bounds the relation dimension by one.

There is an explicit nonzero relation vector: the invariant principal ideal (ε−1), which is invariant because its cube is the rational ideal (N), units disappearing. At a ramified prime q of F over rational l (with unique Q above), its coordinate in the invariant-ideal quotient is

v_Q(ε−1) = e(q/l) v_l(N) mod3.                    (2)

Here e(Q/q)=3, so the displayed valuation follows directly from the defining identity. This vector is nonzero, since each l∈T has at least one such q with e(q/l)=1 or2, both nonzero mod3, and T contains primes in (n/2,n]. Thus in the positive nonpure case the exact relation space is the single line (2), and the actual relative subgroup rank is exactly t_ram−1.

In the positive pure case, F=Q(√−3), L has μ6 and T_1=μ3 (the norm on these roots is the cube). Formula (1) gives relation dimension at most two. The previous line (2) remains and a second explicit relation is the invariant principal ideal (u) from the Cardano expression u³=D, where D=A(s−1), s²=A+1. Its coordinate is e(q/l) v_l(D) mod3. The two rational cube-class vectors [N] and [D] are independent by the exact fundamental-unit conclusion: [D] spans the rational cube classes with roots in K, and if [N] belonged to this line then ε from (ε−1)³=−Nε would itself be a cube of a unit, impossible. Both rational vectors are supported on T, and each l∈T maps injectively into the collection of relative ramification coordinates, since e(q/l) is a unit mod3. Hence the two relations are independent in the actual full relative vector space. They exhaust the bound, so the exact rank is t_ram−2 and the relation space is exactly their span.

In both positive cases these principal relation vectors are invariant under the quadratic involution of F/Q (they are rational valuation vectors with equal local weights at split pairs). Therefore for every good split l in t_1, the anti-diagonal vector on the two primes of F above l maps to an independent order-three direction in Cl(L)/im Cl(F): the subspace spanned by these t_1 anti-diagonals is disjoint from the full relation kernel, since characteristic3 is odd. This is an explicit independence theorem for the actual split factorial bank, not just an aggregate rank.

## 4. Negative sign and the absolute class rank

For σ=−1, F has unit rank1 and L rank5, so the norm-one lattice rank is 4. The torsion of totally real L is ±1, the norm on signs is the cube, hence T_1 trivial. Formula (1) bounds the relative relation dimension by two. The invariant principal ideal (ε−1) still supplies the nonzero vector (2). Thus the exact relation dimension is either one or two, yielding rank t_ram−1 or t_ram−2. At most one additional independent relation can occur on the anti-diagonal subspace on the t_1 split good primes, so their relative rank is at least t_1−1. This does not identify the second generator, whose possible existence is left open.

The map Cl(L)→Cl(L)/im Cl(F) is surjective. For finite abelian groups, a surjective homomorphism induces a surjection modulo3 and the 3-rank equals the dimension modulo3, as well as the dimension of killed-by-three elements. Consequently the absolute 3-rank of Cl(L) is at least the displayed relative rank. This strengthens the earlier bound coming from extension of the explicit 3-subgroup in Cl(K), by an asymptotic factor 3/2.

Combining with the [exact absolute order-two subgroup](factorial-normal-closure-relative-two-class-subgroups.md) from the actual odd-depth exterior primes, the class number of the normal closure satisfies the unconditional divisibilities
* positive nonpure: 3^(t_ram−1) · 2^t_odd divides h(L);
* positive pure: 3^(t_ram−2) · 2^t_odd divides h(L);
* negative: 3^(t_ram−2) · 2^(t_odd−1) divides h(L).

Here t_odd counts actual exterior p with odd positive v_p(M), and the negative case always has at least one such prime. All these numbers are properties of the actual fixed factorial row, and the ranks refer to specified relative prime-ideal generators. They do not contradict an arbitrary isolated even-depth exterior owner, and do not settle fixed-shift squarefree infinitude.


## 5. Exact capitulation consequence and class-number divisibility including h(F)

The kernel of the map H¹(⟨τ⟩,U_L)→I_L^{⟨τ⟩}/I_F of Section 1 identifies canonically with the capitulation subgroup

C=ker(Cl(F)→Cl(L)).

Indeed a cocycle class in the kernel has a Hilbert 90 solution α with invariant principal ideal (α)=b O_L for a unique fractional F-ideal b, and gives the class [b]∈C. Multiplying α by F× changes b only by a principal ideal, while changing the cocycle by a unit coboundary does not change (α). Conversely, if b O_L=(α) for a capitulating ideal, τ(α)/α is a norm-one unit and yields precisely such a kernel cocycle. If its cocycle is a coboundary τ(η)/η, then α/η∈F×, so b is principal since extension is injective on fractional ideals. These constructions identify the two kernels.

Consequently, writing H for the elementary relative subgroup generated by all finite ramified-prime vectors, we have the cardinality identities

|H¹(⟨τ⟩,U_L)|=|C| · |relation kernel|,
|H|=3^t_ram/|relation kernel|,
|im Cl(F)|=h(F)/|C|.

The full inverse image of H under Cl(L)→Cl(L)/im Cl(F) therefore has EXACT cardinality

h(F) · 3^t_ram / |H¹(⟨τ⟩,U_L)|.                 (3)

In both positive cases the explicit relation space exhausted the upper bound (1). It follows that the entire class extension map Cl(F)→Cl(L) is injective: |C|=1, and the exact H¹ order is 3 in the nonpure case and 9 in the pure case. In the negative case H¹ has order at most 9 and its relation image has order at least 3, so |C|≤3. Its exponent divides 3 already by extension followed by ideal norm, so the only possible nontrivial capitulation kernel in that case is a single C3.

In particular one can strengthen the class-number divisibility of Section 4 to include the ENTIRE quadratic class number:

* positive nonpure: h(F) · 3^(t_ram−1) divides h(L);
* positive pure and negative: h(F) · 3^(t_ram−2) divides h(L).

For both positive signs the displayed divisor is exactly the order of the inverse-image subgroup in (3); for the negative sign it is a lower divisor, with the exact value governed by |H¹|∈{3,9}. The previous explicit 2-class factors are already included in h(F) and should not be multiplied into this divisor a second time. These are actual class extension and capitulation restrictions, not square-owner exclusions.
