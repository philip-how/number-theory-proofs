# Native signed-profile rigidity after adjoining an arbitrary fixed CM core

This extends the absolute abelian principalization theorem to the full cyclotomic extension of an arbitrary fixed CM number field F, possibly nonabelian over Q. The threshold constant remains asymptotically unchanged, though the required initial N depends on F. It is not a uniform assertion over moving nonabelian CM cores F, and does not exclude a native square owner itself.

## 1. The statement

Let F be a fixed CM number field, F^cyc=F Q^ab, z a primitive root of unity of order N≥3, K=Q(z) and α=2−z. Let E be any finite subfield of F^cyc containing K. For each orientation σ∈Gal(K/Q) put α_σ=2−σ(z). Given nonnegative integer weights k_σ, put β=∏α_σ^{k_σ} and k=Σk_σ. Fix ε>0. For sufficiently large N depending only on F and ε, assume

1≤k≤(1−ε) log log N/(2 log 9).

Then if q∈O_E and q bar q=β bar β, in a sufficiently large finite CM subfield M of F^cyc containing E and the two universal limbs of each orientation, q has the form

q = u ∏ (selected universal limbs and their conjugates),

where the selected factors are a submultiset of the universal limbs of β bar β (a full α_σ corresponds to both limbs). The scalar u lies in M^× and is a unit at every prime of M above rational primes not dividing a fixed positive integer D_F depending only on F. In particular every valuation at a native owning prime, with rational prime p of exact order N for 2, is determined by this submultiset, since p>N>D_F for sufficiently large N.

Consequently, the absolute sparse anti-invariant signed ideal-profile theorem holds in every such E with the same asymptotic threshold in k: if

(∏_{i,σ} P_{i,σ}^{e_{i,σ}}) O_E=(γ),

where each P_i is an actual native owner and h_i its native depth, put δ_{i,σ}=e_{i,σ}−e_{i,cσ}, k_σ=max_i ceil(max(δ_{i,σ},0)/h_i), k=Σk_σ. If k is in the stated range, δ_{i,σ}/h_i must be an integer and be constant over all actual native owners i of the same fixed K-limb at orientation σ, including the omitted owners. The fixed K-limbs are the full α_σ unless the dyadic part of N is exactly 4, in which case they are the two universal limbs already in K. No assertion is made for k=0.

In particular an individual actual square-owning ideal P (h≥2) at sufficiently large N remains nonprincipal after extension to **every** finite E⊂F^cyc containing K, with the cutoff depending on the fixed CM core F. This includes the pure depth-two case at arbitrary native ranks. The mixed-support class-order lower bound m/h≥(1−o(1)) log log N/(2 log 9) persists as well. The same conclusion holds for the image in the directed limit over all these E.

## 2. A fixed coefficient representation from ordinary Loxton

Replace F, if necessary, by its normal closure over Q. This is again CM: the compositum of finitely many CM fields is CM, because the complex conjugations on their embeddings are compatible and central in the normal closure. Thus F/Q is Galois and F_0=F∩Q^ab is a finite abelian field. Choose a fixed cyclotomic field containing F_0, and choose an F_0-basis e_1,...,e_d of F consisting of algebraic integers (multiply any basis by suitable rational integers). Let e_1^*,...,e_d^* be its trace-dual basis, and fix a positive integer D with D e_j^* integral for every j.

Let M_0 be any finite cyclotomic field containing F_0 such that E⊂F M_0. The intersection F∩M_0=F_0 and F/F_0 and M_0/F_0 are Galois, hence they are linearly disjoint over F_0. In particular the same e_j are a basis of F M_0 over M_0 with the same trace-dual basis. Therefore

q=Σ_{j=1}^d (e_j/D) a_j,
a_j=Tr_{F M_0/M_0}(D e_j^* q)∈O_{M_0}.

The trace is integral, and its maximum archimedean absolute value is at most d·house(D e_j^*)·house(q). Every finite subfield of F^cyc containing K is CM (it is stable under the central conjugation of a finite normal CM compositum, with a nontrivial conjugation on K). Consequently the exact norm identity gives house(q)=house(β)≤3^k. [Loxton's theorem](https://doi.org/10.4064/aa-22-1-69-85) now represents each a_j as a sum of at most B_{F,η}·9^{(1+η)k} roots of unity, for any fixed η>0. Zero coefficients can be omitted. Combining these gives

q=Σ_{i=1}^S c_i ξ_i,    c_i∈{e_1/D,...,e_d/D},    S≪_{F,η}9^{(1+η)k}.

This is the only generalized coefficient input needed, and follows directly from ordinary Loxton and the trace-dual basis. It is also a special case of the Dvornicich–Zannier generalized Loxton theorem.

## 3. The rational-coordinate Mann lift

For each pair of possible coefficients c,c' from the fixed set, expand c bar c' in the fixed F_0-basis e_j. Likewise expand 1 in that basis. All the resulting F_0 coefficients belong to a single fixed cyclotomic field Q(ζ_J) (enlarging the fixed J if necessary). Express each as a finite rational linear combination of powers ζ_J^a with 0≤a<J, with a fixed bound on the number of terms per coefficient. These expansions are fixed, independent of N, E and k.

Introduce free lattice generators x_i for ξ_i, g_σ for each active σ to map to σ(z), and one extra generator w for ζ_J. There are at most S+k+1 generators. Use additive exponents and the involution that conjugates coefficients and negates exponents. The formal norm difference

(Σ_i c_i[x_i])(Σ_i bar c_i[−x_i]) − ∏_σ ((2−[g_σ])(2−[−g_σ]))^{k_σ}

evaluates to zero. Expanding it coordinatewise as above gives d finite rational-coefficient root-of-unity term lists, each evaluating to zero: after evaluating ξ_i, ζ_J and σ(z), their coefficients lie in a cyclotomic field containing F_0, over which the e_j are linearly independent by the same linear disjointness. The combined total length is

L≪_F S²+∏_σ (2 k_σ+1) ≪_F S²+3^k,

since the expanded factor (5−2[g_σ]−2[−g_σ])^{k_σ} has at most 2k_σ+1 distinct exponents (before combining across active σ).

In each coordinate list partition into minimal vanishing rational subsums, retaining repeated roots if necessary. Mann's theorem ([Mathematika 12 (1965), Theorem 1](https://doi.org/10.1112/S0025579300005210)) implies that in each minimal sublist all ratios have order dividing R=∏_{prime p≤L}p. With v_0 a chosen reference exponent in each sublist, impose the relations R(v−v_0)=0. Add the relation R J w=0. All are true under actual evaluation, and w is torsion in the resulting finitely generated abelian group G.

The unscaled relation matrix (before its common multiplier R) has all row norms at most A_F(k+1), because the w-coordinate differences are bounded by J−1, the target exponent differences among g_σ have total absolute weight ≤2k, and the fixed row Jw has norm J. Smith normal form and Hadamard give, for the torsion subgroup T of G,

exp(T)≤R [A_F(k+1)]^{S+k+1}.

Indeed the product of nonzero Smith invariants of the unscaled matrix is the gcd of its maximal minors, bounded by Hadamard; its largest invariant is at most that product, and scaling multiplies each nonzero invariant by R. In rank zero the bound is immediate. Chebyshev gives log R=O(L). Choose η small enough that (1+η)(1−ε)<1; the Loxton length bound and the assumed k threshold show log exp(T)=o(log N), with constants depending only on F and ε. Since each active g_σ has actual evaluation of exact order N, no such generator is torsion in G.

Split G as T⊕free and specialize T by its actual root-of-unity character. The coefficient field F_1 is the compositum of F and the finite cyclotomic field generated by the torsion values (which includes ζ_J because w is torsion). This is a finite CM field contained in F^cyc. The rational-coordinate expansions reconstruct the original fixed coefficients since w specializes to its actual ζ_J. Each minimal sublist has all exponent differences torsion by construction; its coefficient sum after torsion specialization is the original zero sum divided by one nonzero root of unity, times a monomial. Thus every lifted coordinate vanishes, and reconstructing gives a Laurent polynomial identity over F_1:

Q Q* = ∏_σ (A_σ A_σ*)^{k_σ},

A_σ=2−η_σ Y_σ^{b_σ}, η_σ a root of unity, b_σ≥1, Y_σ a primitive free monomial. Here star denotes the conjugation involution on coefficients followed by reversal of free exponents. The directions may be dependent. The actual evaluation of free generators into roots of unity sends A_σ to α_σ and Q to q. Every coefficient of D Q is integral by construction.

## 4. The CM binomial factorization remains two-limbed

For each active σ, extend the primitive monomial direction Y_σ to a basis of the free lattice. Write b=b_σ and η=η_σ. Adjoin to F_1 the bth roots of unity and a bth root of η^−1 that is a root of unity; the resulting field F_2 is still CM and belongs to F^cyc. The splitting field of Y^b−2/η over F_2 has cyclic Kummer group of order d dividing b, acting by multiplication of a root by the unique subgroup of μ_b of order d. Consequently the dth power of each root lies in F_2, and multiplying by the available root-of-unity phase shows 2^{d/b}∈F_2.

A real element of any CM field lies in its totally real subfield, so all of its conjugates over Q are real. If b/d>2, the polynomial X^{b/d}−2 is irreducible by Eisenstein at 2 and has nonreal roots, contradiction. Thus d=b or d=b/2. Over F_2 the binomial is irreducible or has exactly the two irreducible factors Y^{b/2}±(2/η)^{1/2}. Over F_1 it is therefore irreducible or factors into those same two half-degree binomials (the split case occurs only when b is even and the stated coefficient square root already lies in F_1). Irreducibility in that primitive variable persists in the full Laurent ring.

The individual half-degree factors specialize, up to root-of-unity units, to the two universal limbs B_{σ,±}=1±sqrt(2/σ(z)); the full binomial specializes to α_σ, a root-of-unity unit times their product. Star factors specialize to the conjugates of the corresponding factors.

Over F_1 the Laurent polynomial ring is a UFD. Write the right side of the identity as a multiset of the stated irreducible factors and their stars, absorbing scalar root-of-unity units (not arbitrary scalar powers). It follows that Q is a scalar u times a Laurent monomial times a submultiset of this product, retaining a chosen actual integral representative for each associated factor occurrence. This argument permits shared factors between orientations and between stars; there is no independence requirement.

Each retained factor is primitive over O_{F_1}: one coefficient is a unit (indeed the half-degree binomials are monic and the full binomials have unit leading coefficient), and multiplying by stars preserves this property. The product is primitive by local Gauss's lemma at every prime of O_{F_1}. Since D Q is integral, for every prime q of F_1 we have v_q(u)≥−v_q(D). The target identity has primitive right side, so v_q(u)+v_q(bar u)=0. At primes not over D the latter valuations are both nonnegative and hence zero. Evaluation of the free monomial is a root of unity, so after evaluation and extending to a sufficiently large finite CM subfield M of F^cyc containing E, F_1, all evaluated roots and both universal limbs, the same valuation conclusion for u holds. This proves the norm lemma of §1 with D_F=D. We do not claim that u is a unit at primes over D; that is not needed for native primes.

## 5. Signed principalization profiles and actual owners

The valuation comparison is exactly as in the original [absolute cyclotomic profile theorem](native-absolute-cyclotomic-capitulation-rigidity.md), recalled here to check that the nonabelian ambient extension causes no change.

Take a signed principal relation from §1, and define q=β bar γ/γ with the indicated k_σ. For each prime Q of E over P_{i,σ} with relative ramification index e_Q, v_Q(q)=e_Q(k_σ h_i−δ_{i,σ})≥0; at every other prime the generator γ and its conjugate have valuation zero, so q is integral, and q bar q=β bar β. For p_i of exact order N, p_i≡1 mod N, and p_i>D for all sufficiently large N. The scalar in §4 is therefore a unit at every prime above p_i, even in the arbitrary CM core compositum M.

At any prime of M above P_{i,σ}, only α_σ among the full orientation factors has positive valuation. Its two universal limbs are coprime there (their difference has support only at 2). Exactly one contributes the full valuation e_Q h_i, with ramification index now taken relative to K. Comparing the evaluated factor multiset with q gives k_σ−δ_{i,σ}/h_i as a nonnegative integer depending only on the universal-limb label. If K already contains sqrt(2/z), this immediately gives the claimed profile on its two fixed limbs. Otherwise K'=K(sqrt(2/z)) is a quadratic cyclotomic extension, and every native prime splits into two primes in K', one on each universal limb: if a prime were fixed by the quadratic involution swapping the limbs, both would have equal valuation, contradicting their coprimeness and positive product valuation. Extend both primes further to M. Since the base normalized valuation k_σ−δ/h is independent of which extension is chosen, the two universal-limb counts agree. Hence the profile is constant across the entire fixed K limb, and the claim follows.

If the individual P^m becomes principal, its normalized positive width is ceil(m/h). Whenever this is within the stated range, either m/h is a positive integer constant over all owners of the same fixed limb (thus impossible for mixed support with other exponents zero), or, in pure support, m must be divisible by h. Setting m=1 excludes individual principalization of any actual square owner (even pure depth two) after any cyclotomic extension of the fixed CM core F once N is large enough. Equalities in the direct limit are realized at finite stages, so the same obstruction holds there.

The [absolute native support-profile alphabets](native-absolute-support-alphabet.md) consequently inject with the same width conditions and estimates after extension to every finite E⊂F^cyc containing K, once N is sufficiently large depending on F. Their proofs only use the signed profile when a difference relation becomes principal, and that profile was just established. The constants in the initial rank cutoff are the only change; the packing estimates need not be repeated.

For completeness, if γ is an integral divisor of α^t in E, apply the norm lemma with q=(α^t/γ)bar γ. Away from rational primes dividing D and the common α,bar α support (which can occur only over 3 for N=2·3^j), the divisor classification from the original absolute theorem follows exactly: valuations of γ match a product of the two universal limbs to powers between 0 and t in E K'; if E lacks K' they must be equal by quadratic invariance, provided a native-supported limb exists. This assertion is deliberately restricted to those primes; no scalar-unit or full-divisor claim at the finitely many excluded rational primes is required.

## 6. Scope

The field F must be fixed before N grows. Every individual extension E does of course itself have a finite CM core, but allowing that core to move with N invalidates the uniform threshold proved above. Thus the theorem is compatible with the CM degree and sharpness results for moving CM principalization fields. Nor does it rule out a mixed-support native square owner itself. Its content is that no arbitrary enlargement of the cyclotomic conductor over a fixed nonabelian CM core can evade the native sparse relation obstruction.

The only analytic inputs are ordinary Loxton and Mann, with the same asymptotic parameter choice as the absolute abelian proof. Every further reduction is a fixed-field trace-basis or Laurent UFD argument. No priority claim is made.

## 7. Complement for fixed cores without the CM hypothesis

A simpler norm argument gives a complementary assertion with no CM hypothesis on F. Let F/Q be any fixed number field, and suppose a finite E⊂F Q^ab containing K principalizes an individual P^m. Extend the relation to F M, where M is cyclotomic containing K and large enough that E⊂F M. Put d=[F M:M]≤[F:Q]. Taking the ideal norm down to M gives P^{dm} O_M principal, because the norm of an extended ideal is its dth power. The original absolute abelian profile therefore applies when ceil(dm/h) is within its threshold. In mixed support this rules out even m=1 uniformly over all such E and sufficiently large N, without F being CM. In pure support it rules out m=1 unless h divides d, in particular whenever h>[F:Q]. For signed relations the same norm argument forces d δ/h to be integral and constant over each limb, but does not generally force δ/h itself integral. The CM-core theorem above removes this degree loss and denominator, even for pure small depths.

More generally, for any finite Galois principalization field L/Q containing K, let L_ab be its maximal abelian subfield. If P becomes principal in L, taking the norm down to L_ab shows that the absolute cyclotomic image order of [P] divides [L:L_ab]=|Gal(L/Q)'|. This supplies a derived-group exponent obstruction without assuming L is CM. It does not give the full subgroup-order divisibility for arbitrary non-CM L: capitulation of many classes implies each image order divides the relative degree, not that their product does. The CM Kummer theorem in the companion note proves a stronger order statement exactly under its CM hypotheses.
