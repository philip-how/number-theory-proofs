# Actual primitive companions in an explicit unramified ray class quotient

December 30, 2026. This is a class-field consequence of [arbitrary native-rank anticyclotomic ray saturation](fermat-arbitrary-rank-anticyclotomic-ray-saturation.md). It identifies a concrete common cyclic class-group quotient in which actual primitive companions of a true repeated owner have large orders. The underlying ray/cyclotomic genus extension is classical class field theory; the additional content here is the actual-factor and exact-anchor class identification. No repeated-factor exclusion is claimed.

## 1. The norm-one ray class extension is unramified over the full cyclotomic field

Let E be Q(i) or Q(√−2), with class number one and w=4 or 2 global units. Let p be an odd split prime not dividing the discriminant, and L≥1. Write pO_E=𝔭·bar𝔭 and F_L=E(ζ_{p^L}). Let R_L be the (full) ray class field of E modulo p^L O_E. Since E is imaginary and class number one, the exact sequence for ray classes identifies
$$
G_L=\operatorname{Gal}(R_L/E)
 \cong\frac{(O_E/p^L O_E)^\times}{O_E^\times}
 \cong\frac{U_L\times U_L}{\mu_w},
\qquad U_L=(\mathbf Z/p^L\mathbf Z)^\times.
$$
The denominator embeds antidiagonally: a unit of E has rational norm one. The rational norm map (x,y)↦xy on G_L is a surjection onto U_L. By cyclotomic Artin reciprocity its quotient is F_L/E: E has conductor 4 or 8, prime to p, so [F_L:E]=φ(p^L), and the norm map gives exactly the cyclotomic Frobenius action, by checking all prime ideals outside p. In particular F_L⊂R_L.

The inertia subgroup at 𝔭 in G_L is the image of U_L×{1}, and at bar𝔭 it is the image of {1}×U_L. The restriction of the cyclotomic norm map to either inertia subgroup is an isomorphism: a global unit with one component equal to 1 modulo p^L is itself 1, since w is prime to p and its initial reduction is injective. Therefore each inertia subgroup intersects the norm kernel trivially. As the ray field is unramified outside p and E has no real places, **R_L/F_L is everywhere unramified**, with cyclic Galois group
$$
K_L=\ker(G_L\to U_L)\cong U_L/\mu_w,\qquad
|K_L|=\frac{p-1}{w}p^{L-1}.
$$
The isomorphism is the conjugate component of the antidiagonal (x,x^{-1}), modulo global units. Thus Artin reciprocity over F_L provides a cyclic quotient of Cl(F_L) of this order. This assertion is valid at all L, including L=1; the group can be trivial.

## 2. Identification of the ramified anchor's class in that unramified quotient

Fix a generator π_p of the oriented ideal 𝔭, norm p. Its conjugate ̅π_p is a unit at 𝔭. Set
$$
a_p=v_p(\log_p\barπ_p),\qquad
o_p=\operatorname{ord}_{\mathbf F_p^\times/\mu_w}(\barπ_p\bmod p).
$$
As in the cited tower theorem, a_p is finite and ≥1. Let P_L be the prime of F_L over 𝔭. It is unique and has relative residue degree one, because F_L/E is totally ramified locally at 𝔭.

The Frobenius at P_L in the unramified extension R_L/F_L is represented in K_L by the inverse conjugate anchor unit (up to inverting all Artin maps depending on the convention). To see the identification, take the local uniformizer π_p at 𝔭 and the idele that is 1 elsewhere. Multiplying by the global principal idele π_p^{-1} replaces it by an idele that is 1 at 𝔭 and π_p^{-1} at every other place; at all places outside p these are local units and hence trivial in the ray quotient. The remaining bar𝔭 component, identified in Q_p by conjugating, is barπ_p^{-1}. The image modulo the inertia subgroup at 𝔭 is consequently that class. Since inertia projects isomorphically onto the full cyclotomic quotient U_L, each coset modulo inertia has a unique representative in K_L (multiply by the inverse of its norm in that inertia). This operation leaves the conjugate component unchanged modulo μ_w. The unramified local Frobenius of the totally ramified base extension F_L/E is the same residue Frobenius (relative residue degree one), so this representative is exactly the relative Frobenius above, up to the stated common convention.

The inverse class of barπ_p has order o_p p^{max(0,L−a_p)} in U_L/μ_w. This gives a class-order divisibility in the actual cyclotomic field:
$$
o_p p^{\max(0,L−a_p)}\ \mid\ \operatorname{ord}_{\mathrm{Cl}(F_L)}([P_L]).
$$
It is an exact order in the displayed cyclic quotient, and only a divisibility for the full ideal class. It does not assume the full class group is cyclic.

## 3. Actual primitive factors supply the same quotient and the same large class order

Now suppose p is an actual native anchor of 2^n+1, of order N=2^{s+1}d (d odd), with E and z chosen as in the tower theorem. For a p-power child at rank Np^k, k≥1, take each actual primitive rational prime q, with its uniquely oriented prime ideal (π_q) in E. Since q≡1 mod Np^k and q splits in E, it splits completely in F_L for every L≤k. For any prime Q_L above the chosen oriented ideal of q, its residue degree over E is one. In the local-unit idele identification used in §2, the Frobenius of Q_L in R_L/F_L is therefore the class of (π_q^{-1},barπ_q^{-1}): multiply its uniformizer idele by the global principal idele π_q^{-1}. It is in K_L because its norm is q^{-1}≡1 mod p^L. It is independent of the choice of prime over the same oriented E-ideal, since R_L/E is abelian.

The exact layer identity of the tower theorem has
$$
Φ_{d p^k}(z)=\epsilon π_p\prod_{q\ {\rm primitive}}π_q^{e_q},
\qquad Φ_{d p^k}(\bar z)≡1\pmod{p^{h+k-1}},
$$
where h=v_p(2^{N/2}+1)=v_p(2^N−1)≥1 and the e_q are the actual prime multiplicities. Thus for every L≤k the weighted product of the chosen actual Q_L Frobenius classes in K_L has conjugate component congruent to barπ_p modulo μ_w. This is the **inverse** of the Frobenius of P_L identified in §2 (inverting the Artin convention everywhere preserves this relation). No statement about equality of ideal classes in the full class group is needed. In particular the subgroup of Cl(F_L) generated by actual oriented primitive ideals has image in K_L whose order is divisible by o_p p^{max(0,L−a_p)}; that number also divides the order of this generated subgroup of Cl(F_L).

For every k with h+k−1>a_p, the stronger angular result supplies an actual primitive q with v_p(log_p barπ_q)≤a_p. For L≤k the p-primary order of its image in K_L is at least p^{max(0,L−a_p)}, and hence
$$
p^{\max(0,L−a_p)}\mid\operatorname{ord}_{\mathrm{Cl}(F_L)}([Q_L]).
$$
The same conclusion holds in each angular-selected descendant layer of the cited theorem. Its norm still splits F_L and its conjugate log has no greater depth.

For p=1093, actual rank N=364 and exact anchor depth h=2, the tested conjugate generator has a_p=1 and tame order o_p=91. Thus at *every* k≥1 the class of the anchor P_k has order divisible by 91·1093^{k−1} in Cl(E(ζ_{1093^k})). Actual primitive factors at rank 364·1093^k generate a subgroup whose image in the displayed cyclic quotient of order 273·1093^{k−1} has index at most 3. At least one actual primitive factor has an ideal of class order divisible by 1093^{k−1}; prime-power components 7 and 13 in the image may come from other actual factors. The exact numerical inputs are verified by the [modular checker](../checks/fermat-arbitrary-rank-ray-saturation.py).

## 4. A full ideal-class relation at compatible actual primes (not just a ray quotient)

There is an exact refinement of the weighted relation when the primes of F_L over each oriented q are chosen compatibly. Work first at L=k, fix a primitive p^kth root η in F_k, and consider the algebraic integer Φ_d(zη). Because (d,p)=1,
$
\prod_{η'\ {\rm primitive}\ p^k}\Phi_d(zη')=\Phi_{d p^k}(z).
$
Indeed the roots of the left side, considered as a polynomial in z, are precisely all primitive dp^kth roots once each; its leading coefficient is 1 since the product of primitive p^kth roots is 1 for odd p. This remains valid for d=1. The ideal of the right side, extended from E to F_k, has only the inherited oriented 𝔭 and the actual primitive oriented q ideals as support.

For each actual primitive q, z reduces at its oriented E-ideal to a root of exact order dp^k, since q is coprime to dp^k and divides the corresponding separable cyclotomic polynomial. Precisely one of the primitive p^kth roots η' in the residue field makes zη' a root of exact order d. Because q splits completely in F_k and the different primes over its oriented E-ideal give all reductions of the fixed η exactly once, there is precisely one compatible prime Q_{q,η} above that ideal at which Φ_d(zη) vanishes. At that prime all other factors in the displayed product are units, so the valuation of the selected factor is exactly e_q. All other primes over oriented q are absent from the chosen factor.

At P_k above 𝔭, z reduces to a root of exact order d; the root of unity η reduces to 1, and its difference from 1 has valuation one in the normalization of F_k at P_k. The integer Φ_d(z) is divisible by 𝔭, hence has valuation at least φ(p^k)>1 at P_k. Its derivative Φ_d'(z) is a unit because p∤d. Taylor expansion of Φ_d(zη) at z therefore gives exact valuation one: the linear difference z(η−1) has valuation one, the constant and all higher terms are deeper. At the conjugate p-place z reduces to a root of order 2d and Φ_d(zη) is a unit. There are no other primes in the support by the product identity. Consequently
$
(\Phi_d(zη))=P_k\prod_q Q_{q,η}^{e_q}
$
is an exact ideal identity. Taking its norm down to F_L for L≤k, P_k maps to P_L (relative residue degree one) and Q_{q,η} maps to its compatible prime below (again residue degree one). In particular
$
[P_L]\prod_q [Q_{q,η,L}]^{e_q}=1
\qquad\text{in the full }\mathrm{Cl}(F_L).
$
Thus with these orientations the *actual* primitive factors generate a subgroup of the full class group containing the anchor class itself, not merely its image in the cyclic ray quotient. Combining with §2 provides the explicit class-order divisibility without any choice of lift in that quotient. Different prime orientations over q may not satisfy this full relation; their Frobenius images in the particular abelian ray quotient of §§1–3 are independent of that choice. This full principal-ideal argument does not need class-number-one in the half-field; the explicit cyclic quotient calculation above does.

These statements give explicit large orders and common unramified quotients for actual arithmetic factors. They do not require the new primitive factor to repeat, or prove it repeats or occurs exactly once. Erdős #1102 fixed-shift squarefree infinitude remains open.
