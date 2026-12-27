# CM principalization requires roots of unity, degree, and a nonabelian derived quotient

This note gives a general CM capitulation obstruction and applies it to the actual native owning prime ideals of the fixed dyadic cyclotomic factors. It does not exclude a mixed-support native square owner, or settle any fixed-shift squarefree-infinitude problem. No claim of priority is made for the general class-field-theoretic mechanism.

## 1. Setup and absolute anti-class image

Let K be a CM field, c its complex conjugation, and E/K a finite extension with E itself CM. Complex conjugation on E restricts to c on K; the unique totally real subfield and the conjugation involution give this property for CM subfields. Assume A is a finite subgroup of Cl(K), every class of which becomes principal in E. We use additive notation for class groups.

For each cyclotomic field Q(ζ_f) let K_f=K Q(ζ_f). Their directed union is K Q^ab. Define A_abs^- to be the image of (1−c)A in the direct limit of Cl(K_f) under extension of ideals. (This means an image in a direct limit of finite groups, not a class group of a non-Noetherian ring.) Write m=exp A, m_0=exp((1−c)A), and W=A_abs^-; the trivial group's exponent is 1. All these groups are finite.

## 2. Kummer degree theorem

**Theorem 1.** The integer |W| divides [E:K]. If E/K is Galois, E contains μ_{m_0}, and more strongly
$$
 [K(μ_{m_0}):K]\,|W|\mid [E:K].
$$

**Proof.** For each a∈A choose a fractional ideal I_a representing a and α_a∈K^× such that I_a^m=(α_a). Choose β_a∈E^× with I_a O_E=(β_a). Then β_a^m=u_a α_a for a unit u_a∈O_E^×. In a CM field every unit's quotient by its complex conjugate is a root of unity: it is an algebraic integer unit and all complex embeddings have absolute value 1, so Kronecker's theorem applies. Hence
$$
 (β_a/\bar β_a)^m=(u_a/\bar u_a)(α_a/\bar α_a).
$$
Here and below a bar denotes complex conjugation, not complex absolute value.

Choose f so that K'=K_f contains μ_m and mth roots of every root of unity in E and K. One choice is f divisible by m w(E), where w(E)=|μ(E)| and K⊂E. Enlarge f further if desired. Put γ_a=α_a/\bar α_a. The map
$$
 F:A\to K'^×/(K'^×)^m,qquad a\mapsto[γ_a]
$$
is a homomorphism. Indeed if I_{a+b}=t I_a I_b then α_{a+b}=u t^m α_a α_b for t∈K^× and u∈O_K^×. Therefore γ_{a+b} differs from γ_a γ_b by an mth power in K' (the quotient of u by its conjugate also has an mth root in K'). Changing representatives has the same effect: it leaves the map unchanged for a fixed K' with this roots-of-unity property.

If F(a)=0, then γ_a=z^m for z∈K'^×. Extension of ideals gives
$$
 ((I_a/\bar I_a)O_{K'})^m=(z)^m,
$$
and the group of fractional ideals is free abelian on nonzero prime ideals. Thus (I_a/\bar I_a)O_{K'}=(z), so the absolute image of (1−c)a is zero. Consequently there is a well-defined surjective homomorphism V=F(A)→W sending [γ_a] to the absolute class (1−c)a. In particular |W| divides |V|.

Kummer theory over K' (which contains μ_m) identifies the finite abelian extension L/K' obtained by adjoining the mth roots of all γ_a:
$$
 Gal(L/K')=Hom(V, μ_m),qquad [L:K']=|V|.
$$
The equality of cardinalities holds for any finite abelian group V of exponent dividing m, by its cyclic decomposition. By the unit-quotient identity and the choice of f, the radical extension L lies in EK'. Since K'/K is Galois, [EK':K']=[E:E∩K'] divides [E:K]. The tower law proves the first claim.

Suppose now E/K is Galois. For every g∈Gal(E/K), g(β_a)/β_a is a unit, since g fixes I_a O_E. The CM involution commutes with g (complex conjugation is central in the automorphism group of a CM field). Thus
$$
 g(β_a/\bar β_a)/(β_a/\bar β_a)=(gβ_a/β_a)/\overline{gβ_a/β_a}\in μ(E).
$$
Raising to w(E) yields (β_a/\bar β_a)^{w(E)}∈K^×. Its principal ideal upstairs equals ((I_a/\bar I_a)O_E)^{w(E)}. Since extension on fractional ideals is injective, (I_a/\bar I_a)^{w(E)} is principal already in K. Hence m_0 divides w(E), so K(μ_{m_0})⊂E. Our K' contains K(μ_{m_0}), because m_0|m. Applying the tower-law argument over that intermediate field gives |W| | [EK':K'] | [E:K(μ_{m_0})]. This proves the product divisibility. ∎

In particular, for any odd-primary subgroup B⊂Cl(K)^− (c acts as −1), if B injects into the absolute limit and capitulates in E, then W=B and
$$
 [K(μ_{\exp B}):K]|B|\mid[E:K]quad(E/K\text{ Galois}).
$$
Even when B fails to inject, the same formula uses its absolute image's order and the base anti-class exponent. More generally Theorem 1 has no odd-prime restriction; its (1−c) formulation handles even torsion correctly.

## 3. Derived-group and nilpotence obstruction (abelian base)

**Theorem 2.** Suppose further K/Q is abelian CM, E/Q is Galois CM, and A is stable under Gal(K/Q). Let ℓ be an odd prime with μ_ℓ not contained in K and with K∩Q(μ_{ℓ^e})=Q for all e≥1, for example ℓ not dividing a conductor of K. If W_ℓ is the ℓ-primary subgroup of W, then
$$
 |W_ℓ|\mid|Gal(E/Q)'|,
$$
where the prime denotes the derived (commutator) group. Simultaneously the product of these orders over all such odd ℓ divides the same derived group order. If any W_ℓ≠0, Gal(E/Q) is not nilpotent.

**Proof.** Since K is abelian, K'/Q from §2 is abelian. For σ∈Gal(K'/Q), σI_a represents σa and σ commutes with c. The representative-invariance calculation shows F(σa)=σF(a). Thus V is stable under Gal(K'/Q), the surjection V→W is equivariant (the action on W factors through Gal(K/Q) on this image), and L/Q is Galois: all conjugates of all radicals lie in L, since μ_m⊂K' and their radicands represent classes in V. We can work in the Galois compositum M=EK' over Q.

Let H=Gal(L/K'), identified with Hom(V,μ_m) via the Kummer pairing. The surjection V→W gives an injective dual subgroup Hom(W,μ_m)⊂H. This subgroup is stable under conjugation by Gal(L/Q); the explicit action is
$$
 (σ·χ)(v)=σ(χ(σ^{-1}v)).
$$
To verify this, let x^m represent v and let h∈H; the pairing is h(x)/x. Substituting σ^{-1}x into the pairing gives the formula for σhσ^{-1}. The argument is independent of the chosen lift σ from Gal(K'/Q), since H is abelian.

Write e=v_ℓ(m). The subgroup D_ℓ=Hom(W_ℓ,μ_{ℓ^e}) has cardinality |W_ℓ|. (If W_ℓ=0 there is nothing to prove.) By the disjointness hypothesis, the pair consisting of complex conjugation on K and identity on Q(μ_{ℓ^e}) gives an automorphism of K(μ_{ℓ^e})/Q, of order two. Choose any lift σ to Gal(L/Q). On W_ℓ it acts as −1 because W is the image of (1−c)A; on μ_{ℓ^e} it acts trivially. Hence the action on D_ℓ is inversion. Every element of D_ℓ is a commutator, since the map χ↦(σ·χ)χ^{-1}=χ^{-2} is a bijection on a finite odd-primary group. Distinct primes give subgroups of H with coprime orders and trivial intersections, so their product is contained in Gal(L/Q)'.

Restriction gives a surjection Gal(M/Q)→Gal(L/Q) and thus a surjection of the derived groups. On the other hand Gal(M/Q)'→Gal(E/Q)' is an isomorphism: restriction is surjective, and the kernel on the derived group fixes both E and K' (the latter because K'/Q is abelian), hence fixes M. This proves the stated divisibility.

For nilpotence, if Gal(E/Q) were nilpotent, Gal(M/Q) would be nilpotent, since it embeds in the direct product of the nilpotent Gal(E/Q) and abelian Gal(K'/Q). Its quotient Gal(L/Q) would also be nilpotent. In a finite nilpotent group its Sylow subgroups commute, and the chosen order-two automorphism of K(μ_{ℓ^e}) therefore has a lift of 2-power order (take the 2-primary component of any lift under this restriction map; its odd-order component projects to the identity). This lift acts by inversion on D_ℓ just as above, impossible when D_ℓ≠0 for odd ℓ. ∎

One may weaken the disjointness hypothesis to the existence of an automorphism of K(μ_{ℓ^e}) fixing μ_{ℓ^e} and restricting to c on K. Equivalently, c acts trivially on K∩Q(μ_{ℓ^e}); this is automatic when the intersection is totally real. The proof then works unchanged. We retain the clean conductor sufficient condition for native applications.

## 4. Elementary injection for prime-to-conductor odd anti-classes

For clarity, here is the needed absolute persistence fact, also proved in the companion absolute-rigidity note. If K is abelian CM and μ_ℓ not contained in K for an odd prime ℓ, then extension to any finite abelian E/Q containing K is injective on Cl(K)^−[ℓ^∞].

If it killed a nonzero anti-class, it would kill one a of order ℓ. Taking I^ℓ=(α) and I O_E=(β), the unit quotient identity gives an ℓth root of γ=α/\bar α in a larger abelian field after adjoining an ℓth root of the root-of-unity factor. Put F=K(μ_ℓ). If γ is not an ℓth power in F, then adjoining its root x gives a cyclic Kummer extension of degree ℓ. It is abelian over Q, since it lies in the larger abelian field. Choose τ∈Gal(F(x)/F) with τx=ζ_ℓ x and choose σ lifting a nontrivial element of Gal(F/K). Then σ fixes γ, so σx=ζ_ℓ^a x for some a, but σ moves ζ_ℓ. Commutativity of τ and σ acting on x would give σζ_ℓ=ζ_ℓ, contradiction. Hence γ=y^ℓ in F. Since [F:K] divides ℓ−1, norm plus Bézout show γ is an ℓth power in K. The ideal identity then gives (1−c)a=2a=0, contradiction.

For cyclotomic K, Satoshi Fujii's 2020 Theorem 2 proves the stronger fact that the kernel of the extension map on minus quotients between any two nested cyclotomic fields is contained in its 4-torsion. Thus all odd-primary minus classes of a cyclotomic K persist absolutely, including conductor primes (the odd-primary minus quotient agrees with the anti-invariant subgroup via the projector (1−c)/2). We retain the elementary argument above for its more general abelian-base formulation.

In particular for these ℓ the W_ℓ in Theorem 2 has exactly the order of the ℓ-primary subgroup of (1−c)A, not merely a lower bound. This is an ordinary Kummer persistence argument; the native profile results are needed to establish how large and varied those anti-class groups must be.

## 5. Native actual owners

Use the notation and hypotheses of the linked companion notes: fixed dyadic conductor C≥1, fixed odd prime r, n=r^j→∞, K=Q(ζ_{Cn}), and an actual native prime p with ord_p(2)=Cn, hence a divisor of Φ_{Cn}(2) (and of 2^{n C/2}+1 for even C, or 2^n−1 for C=1). The owning prime P is the degree-one prime of K where ζ_{Cn}≡2 modulo P, with exact valuation h=v_P(2−ζ_{Cn})=v_p of the factor. In the split C=4 case the appropriate Gaussian limb is used. The existing absolute signed-profile rigidity and broad tame/wild profile results apply for all sufficiently large j to every actual square owner h≥2, and to ordinary owners in a limb with another native prime. (The C=1 extension was separately recorded.)

Suppose E/Q is a finite Galois CM extension containing K and an individual owning prime P becomes principal in E. Since E/Q is Galois, all Galois conjugates of P become principal there. Take A as their generated subgroup in Cl(K). Its anti-class image includes the full orbit of [P/\bar P]. The broad-profile theorem supplies, simultaneously over its nontrivial high wild bands and odd rational tame character orbits, odd primes ℓ≠r satisfying ℓ≥n^{1/2−ε}, with ℓ-rank at least ord_{d_O r^{s−1}}(ℓ) in the corresponding components, for each fixed ε>0 and large n. Here s is the primitive wild level, d_O the tame character order, and the bands range through the stated logarithmic window; if a common ℓ serves several orthogonal components, their ranks add. For large n these ℓ do not divide Cn, and by §4 their anti-primary classes persist absolutely.

Let b_ℓ denote the sum of the proved ℓ-rank lower bounds for whichever orthogonal components are assigned to the same ℓ. Then
$$
 \prod_ℓ ℓ^{b_ℓ}\mid |W|,\qquad
 \prod_ℓ ℓ^{b_ℓ}\mid |Gal(E/Q)'| .
$$
The exponent m_0 of the base anti-class subgroup is divisible by each such ℓ, forcing μ_{m_0}⊂E. Since those ℓ are prime to Cn, the cyclotomic intersection K∩Q(μ_{\prod ℓ}) is Q. The resulting degree lower bound is
$$
 \prod_ℓ(ℓ−1)\,\prod_ℓℓ^{b_ℓ}\mid[E:K].
$$
This is a divisibility statement, not merely an inequality: Theorem 1 gave simultaneous Kummer degree and root-of-unity divisibility. In particular no finite Galois CM extension of Q with nilpotent Galois group principalizes such P, and every Galois CM principalization has derived group order at least n^{1/2−ε} already from one component (stronger when many components are counted).

The distinction is important. General principalization theorems in unrestricted number fields are not contradicted. A Hilbert class field of a CM field need not itself be CM, and non-CM extensions are outside the theorem. For E CM but non-Galois, the first degree divisibility of Theorem 1 still applies to the subgroup actually capitulating there; one cannot assume the whole Galois orbit of P capitulates without the Galois hypothesis. None of these class constraints rules out a mixed-support square factor itself.

## 6. Arbitrary-rank superpolynomial CM degree

There is also a bound without any fixed prime-power ray assumption. The companion [absolute native support alphabet and packing theorem](native-absolute-support-alphabet.md), §2b, shows the following for every sufficiently large N, K=Q(ζ_N). Let P be a native owning prime of 2−ζ_N with depth h. Suppose either its owning limb contains another native prime, or its limb has just one native prime and h≥3. The absolute image W of the anti-class group generated by all conjugates of [P] then has cardinality
$
 |W|\ge \exp\big(c_ε(\log N)(\log\log N)\big)
$
for a positive c_ε and sufficiently large N. This follows by using one representative in each of φ(N)/2 complex-conjugate orientation pairs and s=floor((1−ε) log log N/(8 log 9)) sparse nonzero entries. In mixed support, keeping the other owners' exponents identically zero removes the constant-profile ambiguity; in pure support the alphabet size is h/gcd(2,h)≥2. The sparse anti-ideal comparison width is at most 4s, within the absolute rigidity threshold. Consequently, if E/Q is any finite Galois CM extension containing K in which the individual ideal P becomes principal, then
$
 [E:K]\ge |W|\ge \exp\big(c_ε(\log N)(\log\log N)\big).
$
Indeed the full orbit capitulates by Galois symmetry, and Theorem 1 applies to its generated class subgroup. This is superpolynomial in N; it does not hold by this argument for a pure depth-two limb. The exact divisibility of |W| and the further root-of-unity factor from Theorem 1 also hold. This conclusion does not presuppose any special class-number estimates and does not assert that any native owner exists at arbitrary N.

## References and dependency notes

The argument uses the standard Kummer pairing and Kronecker's theorem. For related capitulation mechanisms see D. Folk, *Making sense of capitulation: reciprocal primes*, Acta Arith. 172 (2016), 325–336, [DOI](https://doi.org/10.4064/aa8264-1-2016), especially the unit-Kummer criterion in Lemma 3.1; and S. Fujii, *On minus quotients of ideal class groups of cyclotomic fields*, Int. J. Number Theory 16 (2020), [DOI](https://doi.org/10.1142/S1793042120501043), [author manuscript](https://ir.lib.shimane-u.ac.jp/files/public/5/53835/20211013111317894891/53835full.pdf), Theorem 2. No priority claim for the general mechanism is made. Native inputs are the companion papers:
- proofs/native-absolute-cyclotomic-capitulation-rigidity.md
- proofs/native-tower-primary-broad-class-profile.md
- proofs/native-uniform-relative-class-square-root.md
- proofs/native-stripped-limb-perfect-power-C1.md

The precise band bounds and asymptotic constants are those proved in those notes, not additional claims here.
