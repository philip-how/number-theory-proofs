# Anti-S-unit saturation and split ray-class components at actual even-depth plus-three owners

29 December 2026. AI-assisted actual-owner restriction, no priority claim. This strengthens the [elliptic prime-power conductor theorem](elliptic-prime-power-owner-ramification-conductor-ladders.md) by using the actual dyadic point, the exact places that split in its Kummer extension, and the quadratic anti-action. It does not construct a unit violating the resulting congruences or exclude a generic square owner.

## 1. Actual row, disjoint quadratic field, and local reciprocity

Use a sufficiently large actual +3 row 2^n+3=Tz² with T>0 squarefree, n=3s+r, B=3·2^(2r), N=2^(s+r), P=(N,2^r z√T) on E_B over K=Q√T. Let p>3 be an actual even contact of exponent h=v_p(2^n+3)=2e≥2. In particular gcd(T,6p)=1 and T≡3 mod8, so T>1.

For k≥e put L₀=Q(E_B[p^k]), L=K L₀ and N_k the splitting field of the actual [p^k] division fiber. The [odd composite theorem](dyadic-odd-composite-division-fields.md) gives the full relative Galois group
    V=Gal(N_k/L)=E_B[p^k]≅(Z/p^k)^2.
The rational torsion field L₀ is unramified outside 6p because the curve is good there and the torsion level is a power of p. Since T>1 and gcd(T,6p)=1, some prime ramifies in K and not in L₀. Hence K∩L₀=Q and the nontrivial quadratic automorphism τ fixing L₀ is defined on L. It negates P. For any automorphism σ of L fixing the rational base, conjugation on the relative translation group V is
    v ↦ χ_T(σ) ρ(σ)v,
where ρ is the natural torsion action and χ_T is the quadratic sign on P. To check the extra sign, if R is a [p^k]-preimage of P, an extension of σ sends R to χ_T(σ)R plus torsion; conjugating a translation yields exactly the indicated linear operator. In particular τ acts as −1 on V.

Write a=e−1<k. By the prime-power conductor theorem, relative inertia at p is p^a V in the supersingular case. In the ordinary split case it is p^a times the connected CM axis at each place, and zero on the other axis. Its first relative upper break is 1 (h even). Thus local reciprocity maps U¹/U² (principal units modulo their second subgroup) onto the first quotient of relative ramified inertia, respectively p^aV/p^(a+1)V or the corresponding one-dimensional CM axis quotient. This follows from the upper filtration because U¹ maps to the wild group and U² to the next group p^(a+1) of the same axis. All relative translations have exponent dividing p^k.

For the rest of the proof let S be all finite primes of L over rational q|6(2^n+3), q≠p. **Every prime in S splits completely in N_k/L.** At q>3 dividing the row and different from p, the good reduction point is a nonzero two-torsion point with a rational local Hensel lift. Subtracting that torsion point gives a formal point, and [p^k] is an automorphism of the pro-q formal group. Odd multiplication is invertible on the two-torsion lift, so P has a p^k-division point already in its local field. At q=2, K₂=Q₂√3 since T≡3 mod8. Choose the sign P₀=(0,±2^r√3) nearest the actual P. As in the [dyadic primitivity theorem](dyadic-uniform-primitive-elliptic-twist-points.md), the addition formula gives P−P₀ formal of depth s−1 as n grows: the smaller valuation of y(P)±2^r√3 is r+1, so x(P−P₀) has v₂=2−2s. Thus [p^k] is invertible on this formal point and the three-torsion P₀. At q=3, the short-model discriminant valuation over a completion of K is 5·e(K₃/Q₃) in {5,10}, so the model is minimal additive and potentially good. Its nonsingular connected reduction quotient is an additive 3-group, its component group has order ≤4, and its formal group is pro-3. Multiplication by p^k is consequently bijective on local points. In all these cases a local division point together with the full torsion in L makes the relative splitting extension trivial.

At every other place outside p the extension N_k/L is unramified (the prime-power conductor theorem). Hence for any S-unit u∈O_(L,S)^×, the global principal idele Artin relation in the abelian group V receives contributions only from the primes over p: at S the extension is split, elsewhere outside p the element is a unit and inertia trivial. This is the precise place where the actual row and its actual torsion translations, rather than a general nearby Mordell row, enter the unit restriction.

## 2. Supersingular owner: complete anti S-unit local norm constraint

Suppose p≡2 mod3. The rational p^k torsion field L₀ contains Q(ζ₃), whose completion at p is unramified quadratic. Over it the CM scalar group has order (p²−1)p^(2k−2), entirely realized by local torsion inertia (primitive formal torsion is Eisenstein of that degree). Globally the Galois group over the CM field is contained in that Cartan and hence equal to it. Therefore L₀ has exactly one prime above rational p, residue degree two. Since K at p is split or unramified quadratic, extension to L=L₀K splits this unique place into exactly two places 𝔭,τ𝔭, both of residue field F_(p²).

Let u be any relative norm-one S-unit, i.e. τu=u^(-1). The two local Artin images in V are equal: by naturality,
    Art_(τ𝔭)(u) = τ Art_𝔭(τu) = τ Art_𝔭(u^(-1)) = Art_𝔭(u),
where the last equality uses the anti-action on V. The global principal Artin relation says their sum is zero; p odd gives each zero. Thus u is a local norm in both completions of the entire actual relative p^k Kummer extension. This is an exact local norm constraint, not merely an infinitesimal congruence.

Its first digit is particularly simple. The map U¹/U²→p^aV/p^(a+1)V is surjective, and both spaces have order p² (the residue field of the local torsion field is F_(p²), and the connected supersingular group has rank two). Thus it is an isomorphism. Raising u to p²−1 kills its residue and gives a unit in U¹ with trivial Artin image. Therefore
    u^(p²−1) ≡ 1 mod 𝔭²,   u^(p²−1) ≡ 1 mod (τ𝔭)².
This holds for the entire relative norm-one S-unit group, at every torsion level k≥e. It is a first-local-digit saturation of the *mixed* CM/torsion/base-quadratic S-unit group. Units lying in the small field K may satisfy the congruence automatically because the torsion field is highly ramified; the restriction concerns all mixed S-units of L.

## 3. Split ordinary owner: explicit trace-zero first-digit sum

Suppose p≡1 mod3. Put M₀=Q(ζ₃), and choose one CM prime π|p; the opposite place is barπ. The group G=Gal(L/M₀) is the product of the full split Cartan at level p^k and the independent τ involution. Indeed each CM local connected p^k-torsion inertia realizes the entire scalar unit group of its axis, while the other axis is étale; over both places these generate the whole Cartan.

At primes of L over the chosen π-place, fix a primitive π^k-torsion point and let θ be its formal parameter −x/y. Its valuation is the normalized uniformizer valuation 1 at every such place, since the connected torsion field has total ramification p^(k−1)(p−1), and the étale torsion and quadratic K contribute only unramified local extensions. Write χ_π for the mod-p connected scalar character on G and put
    w=θ√T,   ξ=χ_π χ_T.
This w is a uniformizer at each chosen prime. For any σ in a local decomposition group D_𝔭,
    σ(w)/w ≡ ξ(σ) mod 𝔭,
because the connected formal scalar multiplies the leading parameter by its residue, and the quadratic factor supplies the sign χ_T. On the first quotient of relative connected inertia p^aV_π/p^(a+1)V_π, conjugation acts by ξ.

Identify U¹/U² at a prime 𝔭 with its residue field κ_𝔭 by the coordinate
    c_𝔭(v)=(v−1)/w mod 𝔭.
For local σ we have c_𝔭(σv)=ξ(σ)·barσ(c_𝔭(v)), where barσ is residue action. The first-digit Artin map to the one-dimensional connected quotient is a nonzero F_p-linear map compatible with ξ. Cancellation of ξ means that in this coordinate it is invariant under the full residue Galois group. Such a linear functional is a nonzero constant multiple of the finite-field trace Tr_(κ_𝔭/F_p): this follows from the nondegenerate trace pairing, since an invariant functional corresponds to an invariant coefficient in the residue field, hence a coefficient in F_p. This holds even when the residue degree is divisible by p at higher torsion levels.

All primes over the chosen CM place have the same residue cardinality R. Normalize their first-digit coordinates using the single algebraic w above. The proportionality constant for their Artin maps is then identical, on identifying the target with one fixed F_p-line. To verify this, transport from a base prime 𝔭₀ by g∈G. The coordinate c_(𝔭₀)(g^(-1)v) equals bar(g^(-1))c_(g𝔭₀)(v) multiplied by ξ(g)^(-1), since g^(-1)w/w has this residue. Conjugation by g on the target multiplies by ξ(g), cancelling that factor. Trace is unchanged under the residue isomorphism.

For any global S-unit u the exponent R−1 is prime to p and kills all the relevant residues simultaneously. Apply the principal idele relation to u^(R−1) and project onto the first connected π-axis quotient. At the opposite CM place the local relative inertia lies solely on the complementary axis and contributes zero; any unramified component of the local extension also contributes zero for a local unit. Hence the following explicit congruence is forced:
    Σ_(𝔭|π) Tr_(κ_𝔭/F_p) [ (u^(R−1)−1)/(θ√T) mod 𝔭 ] = 0   in F_p.
The sum runs over all primes of L above the chosen prime of Q(ζ₃). An identical statement with π and barπ swapped holds for the other axis. The use of √T in the normalization is important when τ fixes a prime but acts nontrivially on its residue (possible for the split CM case); omitting it could incorrectly impose the untwisted residue trace. For τ-invariant units the sum vanishes tautologically by the sign, while relative norm-one S-units carry the potentially constraining part.

## 4. Actual exact-square owner: split-off anti ray-class factors

At h=2 take k=1, so a=0. Put 𝔪=∏_(𝔭|p) 𝔭². By the relative conductor theorem the Kummer extension N_1/L has conductor precisely 𝔪, is split at S, and has Galois group V=E[p]. Thus the S-ray class group Cl_(𝔪,S)(L) surjects onto V. Write Cl_S(L) for the usual ideal class group with the S-primes made principal. The p-primary part of the elementary ray sequence is
    (O_(L,S)^×) → ⊕_(𝔭|p) U¹_𝔭/U²_𝔭 → Cl_(𝔪,S)(L)(p) → Cl_S(L)(p) → 0,
where residue unit factors have order prime to p. We now record an exact splitting constraint.

For inert p the τ-anti part of the local digit module is two-dimensional over F_p: the two copies of F_(p²) are interchanged by τ using their canonical local identification. The τ-anti projection of the S-unit image is zero by §2. Indeed an anti-projected image may be obtained, up to dividing by 2, from a unit u/τu of exact norm one, and its first digit vanishes. Since 2 is invertible on all p-primary groups, taking the anti parts is exact. Hence
    0 → (Z/p)^2 → Cl_(𝔪,S)(L)^−(p) → Cl_S(L)^−(p) → 0.
The actual Artin quotient to V maps the local kernel isomorphically onto V: the local first-digit map at one prime is an isomorphism, and the anti-diagonal pair (b,−τb) maps to twice its local image, still an isomorphism since p odd. This quotient supplies a retraction (compose with the inverse identification of the kernel and V). Consequently the short exact sequence splits as abelian p-groups:
    Cl_(𝔪,S)(L)^−(p) ≅ Cl_S(L)^−(p) ⊕ (Z/p)^2.
The same splitting of the modulus-𝔪 first digit sequence holds at every higher torsion level for h=2, by taking the actual relative quotient V/pV (conductor2) and the norm-one congruence of §2.

For split p at k=1, G=Gal(L/M₀)=(F_p^×)²×C₂ has order prime to p, so characters over F_p have their Teichmüller lifts and the corresponding isotypic projections on p-primary groups are exact. Denote the two connected anti characters by ξ_π=χ_πχ_T and ξ_barπ=χ_barπχ_T. The ξ_π component of the full local digit module has dimension exactly one. To see this, at a chosen π-prime with decomposition D and inertia I, the local digit representation via the coordinate of §3 is ξ_π times the residue-field representation. The latter is the regular representation of D/I by the finite-field normal basis theorem. Induction over the primes over π yields ξ_π times the permutation representation on G/I, in which ξ_π occurs exactly once. At the opposite CM place the local inertia acts nontrivially by χ_barπ on its formal digit, whereas ξ_π is trivial on that inertia; hence no ξ_π contribution there. The character ξ_barπ behaves symmetrically.

By the global first-digit relation of §3 the S-unit image in this one-dimensional component is zero: its local Artin projection is zero and the local module's ξ_π component maps nontrivially (indeed isomorphically) to the connected one-dimensional output. Thus the local kernel survives exactly, and the actual Artin map supplies a retraction as before. Writing the Teichmüller lifts for the components of the p-primary class groups, we obtain
    Cl_(𝔪,S)(L)_{ξ_π}(p) ≅ Cl_S(L)_{ξ_π}(p) ⊕ Z/p,
    Cl_(𝔪,S)(L)_{ξ_barπ}(p) ≅ Cl_S(L)_{ξ_barπ}(p) ⊕ Z/p.
At higher torsion levels the trace congruence in §3 remains valid, but this simple semisimple-isotypic decomposition is not asserted for the full p-divisible group G.

These are exact arithmetic restrictions on the relative class and ray class groups of the fields constructed from a genuine actual square owner. They supply conditional exclusions if the indicated split-off factors or the S-unit congruences fail. They are stronger than an unrestricted ray-rank lower bound: the first ramified quotient is forced to be a direct factor at depth two. No actual mixed S-unit violating the congruences, and no universal bound on these varying relative ray class groups, is proved here. In particular this is not an unconditional exclusion of a singleton square owner or a solution of the fixed-shift problem.
