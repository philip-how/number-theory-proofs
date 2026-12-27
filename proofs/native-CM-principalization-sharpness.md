# Sharp CM principalization degrees for absolutely persistent odd anti-class subgroups

AI-assisted research, 27 December 2026. This note records the sharpness of the [CM Kummer principalization degree obstruction](native-CM-principalization-degree-obstruction.md) for odd anti-class subgroups. It is an elementary construction with Kummer theory; no claim of priority. In particular large native class-order obstructions alone cannot rule out principalization in general CM extensions.

## 1. Exact minimum degrees over a CM base

Let K be CM, c its conjugation. Let B be a finite subgroup of Cl(K) of odd order on which c acts by −1. Assume the extension maps are injective on B in the direct limit over K Q(ζ_f), equivalently no nonzero element of B capitulates in any such cyclotomic compositum. For a cyclotomic K all odd anti-class subgroups have this property (the minus capitulation result cited in the companion note); for abelian CM K and odd primes ℓ with μ_ℓ not in K, it also follows from the elementary Kummer argument in that note. Write m=exp B and F=K(μ_m). Then:

1. The least degree of a finite CM extension E/K principalizing every class in B is exactly |B|.
2. The least degree of such an extension that is Galois over K is exactly [F:K]·|B|. An optimal Galois extension can be chosen with relative Galois group
 Gal(E/K) ≅ Hom(B, μ_m) ⋊ Gal(F/K),
 where the second factor acts via its usual cyclotomic power automorphisms on the values of Hom.
3. The optimal CM extension of degree |B| can be chosen linearly disjoint from F over K, and E is its compositum with F.

The trivial group case is immediate, interpreting m=1. The lower bounds are precisely Theorem 1 of the companion note: W equals B since 2B=B and B persists absolutely, and the (1−c)-image has exponent m. We now construct extensions attaining both.

Choose a direct cyclic decomposition B=⊕_(i=1)^d <b_i>, with exact odd order m_i (all m_i divide m), and fractional ideals I_i representing b_i for which I_i^m_i=(α_i), α_i∈K*. For γ_i=α_i/bar α_i, choose complex m_i-th roots x_i. Every complex embedding σ of K carries γ_i to σ(α_i)/overline{σ(α_i)}, whose modulus is one. Consequently every complex conjugate of x_i has modulus one. Put E_0=K(x_1,...,x_d).

The field E_0 is CM even if not normal: it is stable under complex conjugation, which acts on each x_i by x_i ↦ x_i^−1. Every embedding σ:E_0→C intertwines complex conjugation with usual complex conjugation, since this holds on K and on all x_i (each σ(x_i) also has modulus one). Thus its fixed field under c is totally real; the extension over that field has degree two and E_0 is totally imaginary because it contains K. This is the definition of a CM field.

In E_0,
 (x_i)^m_i = ((I_i/bar I_i) O_(E_0))^m_i.
As fractional ideals form a torsion-free group, the ideals before raising to m_i agree. Hence the image of [I_i/bar I_i]=2b_i is principal, so b_i is principal as well (its order divides the odd m_i and is killed by 2). All B capitulates. By successive adjunctions, [E_0:K]≤∏m_i=|B|. The companion lower bound forces equality, proving assertion 1.

Adjoin F to E_0, obtaining E=F E_0. It is CM by the same conjugation argument, and Galois over K: it is a splitting field over K of the polynomials X^(m_i)−γ_i, along with the cyclotomic polynomial for μ_m. All B remains principal. The upper degree bound [E:K]≤[F:K]·|B| is therefore equality by the Galois degree obstruction. In particular [E:F]=[E_0:K]=|B|, which is exactly the linear-disjointness equality for these finite separable fields. (F/K is Galois.) Thus each automorphism of F/K has a unique lift fixing E_0, giving a splitting section of the restriction Gal(E/K)→Gal(F/K).

The automorphisms over F inject into ∏_i μ_(m_i), by sending an automorphism to the multipliers on all x_i. Their order is |B|=∏m_i, so every tuple of such multipliers occurs. Identify this product with Hom(B,μ_m) via the chosen cyclic generators. The section fixes the x_i; conjugation by its lift acts on the multipliers through the automorphism of F applied to these roots of unity. Thus Gal(E/K) has the indicated semidirect product structure. This proves assertions 2 and 3. No assumption about conductor primes, besides absolute persistence of B, entered this construction.

## 2. A sharp Galois-over-Q, metabelian CM version

Suppose K/Q is abelian CM, B is stable under Gal(K/Q), and the odd order of B is prime to a conductor of K. In particular m is coprime to |μ(K)|, and B persists absolutely by the elementary prime-to-conductor injection. Then among Galois CM extensions E/Q containing K and principalizing B, the least degree [E:K] is again exactly [F:K]·|B|. Here we may choose an optimal E with

 Gal(E/F) ≅ Hom(B,μ_m),   Gal(E/Q)' = Gal(E/F).

Thus the derived subgroup has order exactly |B| and the group is metabelian; if B is nonzero it is not nilpotent. When K and Q(μ_m) have coprime conductors, [F:K]=φ(m), so [E:K]=φ(m)|B|.

For this construction choose, for every b∈B, an ideal I_b in the class b, with I_b^m=(α_b), and put γ_b=α_b/bar α_b. Since m is coprime to |μ(K)|, every unit quotient u/bar u occurring in these choices is already an m-th power in K. (It is a root of unity, and the m-power map on μ(K) is bijective.) Therefore the map
 B → F*/(F*)^m, b ↦ [γ_b]
is a well-defined homomorphism and Gal(F/Q)-equivariant: changing a representative or generator changes γ by an m-th power, product representatives give multiplication, and complex conjugation commutes with all automorphisms of K. This is the same well-definedness argument as in the companion theorem, now without enlarging F beyond K(μ_m).

It is injective. If γ_b is an m-th power in F then comparison of fractional ideals shows [I_b/bar I_b] becomes principal there. Hence 2b capitulates in F, and persistence plus odd order imply b=0. Let V denote its image.

Let E be the extension of F obtained by adjoining an m-th root of each γ_b. It is CM by the modulus-one argument in §1, and normal over Q by equivariance: every automorphism of F/Q preserves the radical subgroup V, so each conjugate of a radical generator lies in E (the corresponding radicand differs by an m-th power in F, and μ_m⊂F). Kummer theory gives Gal(E/F)=Hom(V,μ_m)≅Hom(B,μ_m) of cardinality |B|. Every b∈B principalizes by the same ideal-exponent comparison; hence E is degree-optimal by the Galois lower bound.

Since F/Q abelian, the commutator group is contained in Gal(E/F). In fact equality holds. For each odd ℓ dividing |B|, use the coprime-conductor disjointness to choose an automorphism of K(μ_(ℓ^a))/Q whose restriction to K is complex conjugation while fixing μ_(ℓ^a), with a=v_ℓ(m). Any lift to Gal(E/Q) acts on the ℓ-primary subgroup of Hom(B,μ_m) by inversion, by Kummer equivariance and the anti-class action on B. Thus its commutators with this subgroup generate the whole ℓ-primary subgroup (squaring is invertible at odd ℓ). Summing all primary subgroups gives the derived-group equality. A lift of 2-power order of the same order-two automorphism in the restriction quotient shows the group is not nilpotent, as in the companion note.

## 3. Relevance and limit for native square owners

The quantitative broad tame/wild and packing results give large absolutely persistent odd anti-class subgroups arising from actual native prime ideal orbits. For sufficiently high wild layers on the fixed rays all their nonzero primary constituents have ℓ≥n^(1/2−δ), so are prime to the cyclotomic conductor. The minimum degree and derived-group lower bound for principalizing those entire odd anti-class subgroups are attained by the constructions here, including in Galois CM extensions over Q. This is a sharpness result for the specific group being principalized, not a claim about simultaneously principalizing all of Cl(K) or an arbitrary full prime-ideal class containing a plus component. The extensions may depend on the actual subgroup and rank and have enormous degree.

In particular this prevents treating the earlier native absolute degree lower bounds as contradictions to the existence of actual rational square factors: the relevant odd anti-classes always have CM principalizing fields of exactly the predicted relative degree. A further arithmetic argument linking the existence of the rational square to principalization in a *restricted* field would be necessary. Neither fixed-shift case of Erdős #1102 is solved.

## 4. A small exact equality example

Take K=Q(sqrt(−23)), ω=(1+sqrt(−23))/2, P=(2,ω−1). The element α=1+ω has norm 8, reduces to zero at P but not at the conjugate prime, and hence (α)=P³. The ideal P is not principal: the norm form x²+xy+6y²=(x+y/2)²+23y²/4 cannot take the value 2 for integers x,y. Therefore B=<[P]> has order 3 and is anti-invariant. Its order is prime to the conductor 23.

Set γ=α/bar α and choose x³=γ. The construction of §1 gives the degree-three CM extension K(x), and E=K(μ_3,x) has relative degree 6. Its Galois group over Q can even be read from a cubic with small coefficients. Put y=2(x+x^−1). Since α+bar α=3 and α bar α=8, we have γ+γ^−1=−7/8, giving
```
 y³ − 12y + 7 = 0.
```
This cubic is irreducible by the rational-root test, has positive nonsquare discriminant 5589=3^5·23, and all three roots belong to the real subfield of E: they are 2(ζ_3^j x+ζ_3^(−j)x^−1). They are distinct by the nonzero discriminant. Its splitting field S is totally real and has Galois group S_3. The compositum S K is contained in E, and its degree is 12 since the imaginary quadratic K is not contained in S. Equality of degrees gives E=S K and Gal(E/Q)≅S_3×C_2. This exhibits the exact derived subgroup of order 3 and the optimal relative degree 6 without any large-field calculation.
