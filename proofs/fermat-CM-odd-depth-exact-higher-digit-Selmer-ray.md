# Exact odd-depth actual CM Selmer and higher-digit ray class identity

1 January 2027. This extends the prior even depth-two Selmer/class parity comparison to actual odd valuations at p where the curve itself has bad additive reduction. It supplies the precise higher conductor in the connected torsion field and an exact ray-Selmer identification, rather than invoking a comparison theorem requiring good p. It remains an arithmetic necessary condition, not a square-owner exclusion.

## Statement

Use the preceding all-color odd-depth actual-owner theorem: n≥4, 2^n+1=AU⁴+1=Tz², E:y²=x³−4AT²x, actual p^{2b+1}||2^n+1, p≥5, K=Q(i), λ=π at a selected connected split place or p at inert, V=E[λ], L=K(V), G=Gal(L/K) the full scalar group k_χ^×, k_χ=F_p or F_{p²}. The unique connected P of L over (λ) is totally tamely ramified of degree N_0−1, where N_0=|k_χ|=p or p². Put
       
       d=(N_0+1)/2,     c=d+1=(N_0+3)/2,
       r_χ=dim_{k_χ} Hom_G(Cl(L),V),
       s_p=dim_{F_p} Sel_p(E/Q).

Then, without a good-reduction hypothesis at the actual p,

       Hom_G(Cl_{P^c}(L),V) = Sel_λ(E/K),
       s_p=r_χ+δ,       δ∈{0,1}.

The equality is under the canonical cohomological inflation–restriction and class-field identification. Here δ is exactly the dimension of the localization image at the selected connected p-place; ordinary class characters are its kernel. The possible extra ramified line is at the SINGLE higher principal-unit grade d, with exact conductor c, not grade 1 as at even good reduction. Every global unit annihilates this equivariant local digit if δ=1.

For an actual odd REPEATED valuation b≥1 with p²>Cn (in particular sufficiently high native rank), the actual point Q supplies a nonzero ORDINARY S-class character by the preceding tower theorem, so r_χ≥1. Moreover
       
       r_χ+δ ≡ n mod 2.

Thus even n forces s_p≥2. In particular if r_χ=1 at such a positive-root signed owner, then δ=1, so the exact high local ray digit survives; if δ=0 at even n then r_χ is even and at least two. This is an actual class-group parity and digit alternative even at the previously missing p³,p⁵,… contacts.

## 1. Every local Kummer class at the bad quadratic twist

At the connected base K_0=K_(λ), the actual E is the ramified quadratic T-twist of the fixed good E_A:y²=x³−4Ax. Write H=K_0(√T), ramified quadratic because v_p(T)=1. Under untwisting, E(K_0) is identified with points P_A∈E_A(H) satisfying σP_A=−P_A for the nontrivial automorphism σ of H/K_0. Since H/K_0 is totally ramified, σ acts trivially on its residue field; the reduction of such a point is its own negative. Hence it has order dividing 2 in the special fiber. The unique lift of that reduction in the prime-to-p étale E_A[2] is σ-fixed (uniqueness and inertia), and is also its own negative. Subtract this order-two point from P_A to leave a formal point, still with the anti-invariant action. Multiplication by λ on E_A[2] is invertible since λ has odd norm, so the translating 2-torsion contributes nothing to the local Kummer quotient.

The formal log over H is an isomorphism on its entire maximal-ideal formal subgroup, because every parameter there has valuation ≥1/2>1/(p−1). It commutes with CM and sends [λ] to multiplication by λ, and sends σ and negation to their additive actions. The anti-invariant part of the maximal ideal is exactly √T O_{K_0}: any anti-invariant scalar is √T times a K_0 scalar, and its valuation ≥1/2 iff that scalar is integral. Therefore the local connected Kummer quotient is precisely

       E(K_0)/λE(K_0) ≅ √T O_{K_0}/λ√T O_{K_0} ≅ k_χ.

Every nonzero class has a formal untwisted representative of valuation exactly 1/2. By the previous odd-depth local calculation, its λ-division over the connected torsion field has full relative group V and one positive break d, conductor c. That calculation was purely local and applies to ANY exact depth-one-half target: the Eisenstein preimage parameter has valuation 1/(2N_0), torsion parameter 1/(N_0−1), and the uniformizer t(S)/t(R)^2 gives all nonidentity ramification differences of normalized valuation c. The unramified quadratic comparison H L_P/L_P preserves this conductor. In particular the local Kummer line is nontrivial at exactly the specified conductor grade.

At the opposite split p-place, the same ramified untwist decomposition into 2-torsion and anti-invariant formal log applies. There λ has unit derivative, so its action is invertible both formally and on the 2-torsion translate. The entire local λ-Kummer quotient is zero. This conclusion holds for EVERY local point there, not just the distinguished Q.

## 2. The single local ray character at exactly grade d

Write χ for the actual tame scalar of Gal(L_P/K_0) on V. The good fixed formal torsion has scalar χ_0. On inertia the twist relation from the odd-depth theorem is

       χ=χ_0^{d},     d=1+(N_0−1)/2,
       d²≡1 mod N_0−1,

since N_0≡1 mod4. Thus χ_0=χ^d. The tame uniformizer character on L_P is χ_0, not χ: after the at-most-unramified quadratic extension H L_P the good primitive λ-torsion parameter is a uniformizer, and its residue action is the linear good CM scalar χ_0. An original uniformizer of L_P differs from that by a unit in the unramified extension; inertia fixes the unit's residue, so their tame characters agree. (One may lift a Galois element of L_P/K_0 to inertia of the compositum, since the original extension is totally ramified.)

Let U_i=1+P^i for i≥1 in L_P. Since inertia fixes the residue field, the graded piece U_i/U_{i+1}, as an additive k_χ with tame scalar action, has character χ^{di}. For split p the representation V has dimension one over F_p, so it occurs exactly when i≡d mod N_0−1. For inert p the representation is the irreducible F_p-space F_{p²} with full scalar group. Its F_p-isomorphism characters over F_{p²} are χ and χ^p only. Thus a graded piece can contain V iff di≡1 or p mod N_0−1. The least residues are respectively i=d and i=d+p−1 (indeed p d≡(N_0−1)/2+p, strictly between d and N_0−1 for inert p≥7). Consequently through i=d there is exactly ONE occurrence of V, at i=d, in either splitting type.

Class field theory identifies local abelian characters of conductor≤c=d+1 with homomorphisms from L_P^×/U_c. For G-equivariant characters to V no valuation-quotient or residue-unit contribution is possible: the residue-unit group has prime-to-p order, and the valuation quotient is the trivial integer representation while V is nontrivial. Thus restriction to U_1/U_c is injective on these equivariant homomorphisms. Since G has order prime to p, the representations on the p-elementary quotients are semisimple. Alternatively simply filter the finite p-group U_1/U_c by its layers and use the length inequality for Hom into V: the listed character multiplicities bound its k_χ-dimension by one. No assertion that the whole unit group is elementary abelian is needed.

The local Kummer line computed in §1, transported by prime-to-p inflation–restriction into this local character space, already realizes one dimension over k_χ with exact conductor c. Thus it is the entire local equivariant ray space at this conductor. Its unique line of functions on U_1/U_c is nonzero and an isomorphism on the V-grade U_d/U_{d+1}, and is zero as an equivariant Hom on all lesser conductor quotients. This is the precise higher-digit statement.

## 3. Global ray and Selmer identification

The global connected torsion extension L/K has prime-to-p degree N_0−1, so inflation–restriction identifies

       H¹(K,V) ≅ Hom(G_L,V)^G

since V is trivial on G_L and the outer finite-group cohomologies vanish. Under class field theory the ray subspace Hom_G(Cl_{P^c}(L),V) consists of restrictions unramified everywhere outside P and of conductor at most c there.

Every λ-Selmer class satisfies these conditions. Away from rational p, E acquires good reduction over L by the faithful finite CM inertia argument previously proved; λ-division is étale at such places, so a local Kummer character over L is unramified. The opposite split p-place has zero λ-Kummer condition by §1. At the connected p-place all nontrivial Kummer classes have conductor c by §§1–2. Thus Selmer is contained in the ray class character space.

Conversely, at any finite place outside P, a ray character is unramified after passing to L. Its original cocycle over the K-place is unramified as well: restriction to the original inertia vanishes in cohomology on the L-inertia subgroup, and the finite inertia quotient inside Gal(L/K) has prime-to-p order, so its first cohomology is zero. If the original inertia acts nontrivially on V, the scalar action has no invariants and the unramified local H¹ group is zero. This includes the bad opposite split p-place, where the good étale line is twisted by the nontrivial ramified quadratic. If inertia on V is trivial at a non-p place, faithful finite CM inertia gives good reduction already over the original local field (in split case use determinant to control the other line). The ordinary unramified H¹ equals the prime-to-residue-characteristic λ-Kummer image there, by formal unit-derivative inverse and finite-field Kummer/Lang. The trivial complex local place causes no condition. At P the unique local equivariant ray character line is exactly Kummer by §2. Thus every ray character lies in Selmer, proving equality.

The subspace of ordinary class characters is precisely the kernel of local restriction at P (unramified classes at the connected place have no nontrivial equivariant unramified component, since full inertia acts nontrivially). The extra dimension δ is therefore 0 or 1. For δ=1, some global ray character restricts nontrivially to the unique local grade-d character. Global units map trivially under this local homomorphism by global reciprocity, since the character is everywhere else unramified. Explicitly, if ℓ:U_1/U_c→V is any nonzero equivariant local character, then ℓ(u^{N_0−1})=0 for every ordinary global unit u. This is the exact digit-annihilation assertion; for units whose (N_0−1)-st power already lies in U_d it implies congruence 1 mod P^c, while for shallower units one must project to the χ-isotypic digit. It is NOT a claim that every unit is congruent to 1 mod P^c. If an S-ray character has nontrivial localization at P, the same assertion holds for its S-units, provided S omits P.

## 4. Rational Selmer dimension and parity

Prime-to-p restriction from Q to K identifies Sel_p(E/Q) with the complex-conjugation invariant part of Sel_p(E/K), with local conditions preserved by restriction and corestriction. CM [i] is invertible and anticommutes with conjugation, making the plus and minus F_p eigenspaces equidimensional. Thus the F_p-dimension over K is 2s_p. At split p the coprime CM CRT decomposition into π and barπ Selmer groups is exchanged by conjugation, so each has F_p-dimension s_p. At inert p the Selmer group is a k_χ=F_{p²} vector space of dimension s_p. This proves the displayed s_p=rχ+δ exactly, without using a good-p class rank theorem.

The root-number comparison for these actual E is the previously audited W(E)=(-1)^n, determined by the four A colors and T≡1 mod8, and does not depend on p∤T. For completeness the named general rational p-parity theorem covers bad reduction at p: Dokchitser–Dokchitser, *On the Birch–Swinnerton-Dyer quotients modulo squares*, Ann. Math. 172 (2010), 567–596, Theorems 1.4 and 4.19, [primary PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n1-p11-p.pdf), explicitly applies to every elliptic curve over Q and every p, giving parity of the p^∞-Selmer rank with analytic rank/root number. The ordinary p-Selmer dimension has that same parity here: E(Q)[p]=0 from the full CM mod-p scalar action, the Kummer exact sequence yields rank plus dim Sha[p], and the finite p-primary Sha modulo its maximal divisible subgroup has a nondegenerate alternating Cassels–Tate pairing, hence even p-rank. The divisible part contributes its p^∞ corank. This establishes s_p≡n mod2.

Finally the actual odd repeated b≥1 theorem gives the nonzero ordinary S-class translation character at e=1 (under the high-rank height bound), so r_χ≥1 at such owners. The stated parity and high-digit survival alternatives follow. No ordinary class rank upper bound, no exclusion of either residue alternative, and no fixed-shift squarefree infinitude is inferred.
