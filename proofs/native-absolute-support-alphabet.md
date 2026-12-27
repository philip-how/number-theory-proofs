# Absolute native support-profile packing and high wild class-group alphabets

AI-assisted research, 27 December 2026. This is a quantitative refinement of the [absolute native sparse profile theorem](native-absolute-cyclotomic-capitulation-rigidity.md), not a squarefree-infinitude assertion. It counts distinct ideal classes formed by genuine native prime divisors, with no independence hypothesis on their classes. No priority claim.

Fix ε>0. Throughout, N is sufficiently large and T=(1−ε) log log N/(2 log 9); the absolute sparse profile theorem holds for every integral positive normalized width K≤T. Put K=Q(ζ_N), α=2−ζ_N. Native primes are rational odd primes p of exact order N for 2; the unique prime P over p containing α has depth h=v_p(2^N−1). All other orientations P_σ=σP occur at distinct primes above p. Use its one native limb when 4∤N or 8|N, and its two fixed limbs when the dyadic part of N is exactly 4. In the two-limb case group the actual P_i by their fixed owning limb. Empty native support limbs are ignored.

For any finite abelian E/Q containing K, let G_E denote the image of Cl(K) under extension to Cl(E). We may equally take the finite image G_abs in the direct limit over such E: an equality there is realized in some finite stage. All bounds below hold in either group, uniformly in E.

## 1. An exact box alphabet

For a nonempty limb with native depths h=(h_1,...,h_w), an integer R≥1 and a positive integer t dividing all h_i, set u=h/t. In the box 0≤x_i≤R h_i (integer coordinates), equivalence modulo Z u has exactly

 A(h,R,t)=∏_i(R h_i+1)−∏_i(R h_i+1−h_i/t)       (1)

classes. Indeed each line meets the box in an uninterrupted finite arithmetic progression with step u and has a unique first point x, characterized by x−u lying outside the box. The number of points with x−u still in the box is the second product. The zero vector is the first representative of its line. This works even if u is not primitive. For several nonempty native limbs, take the independent product of these alphabets, with t allowed to depend on the limb; thus A=∏_limb A(h_limb,R,t_limb).

If we select only a proper nonempty subset of the native primes in a limb and declare the omitted coordinates always zero, use instead the full box of the selected coordinates, of size ∏_(selected i)(R h_i+1). Indeed the normalized-constant profile theorem, when used below, then forces λ=0 because it must also hold at an omitted prime of positive depth. If a limb is not selected at all, it contributes a singleton zero alphabet. The proofs below apply verbatim with these modified alphabets, and count only classes formed from the chosen subset in each limb.

In particular at R=1,t=1 the number is precisely ∏(h_i+1)−1 for each limb. These are all 0≤x_i≤h_i profiles except the all-upper endpoint, which is equivalent to the zero profile. For a single depth h the number is h/t, independent of R. In mixed support w≥2 the number grows as R^(w−1)·w(∏h_i)/t as R→∞; explicitly it is at least (h_a/t)∏_{i≠a}(R h_i+1) for any a, by restricting the a-th coordinate to 0≤x_a<h_a/t. These exact arithmetic-progression representatives avoid an unjustified assumption of linear independence of P_i.

## 2. Arbitrary primitive rank: a sparse code in the absolute native class image

Let B=φ(N)/2, and choose one representative σ from every pair {σ, cσ} of complex-conjugate orientations. Let A be the alphabet from (1) with t=1 for each limb. For each σ label a vector x_σ by one alphabet representative; all but at most s positions are zero, where 1≤s≤B and 2Rs≤T. Map this word to the class of the integral ideal ∏_(σ,i) P_(i,σ)^(x_(σ,i)). This is injective in G_E and G_abs.

For suppose two words coincide. Their signed ideal difference becomes principal in an abelian E. At a chosen orientation σ the anti-invariant differences δ_i are x_(σ,i)−x'_(σ,i); at cσ they are their negatives. Since every entry of x lies between 0 and R h_i, positive normalized width at σ is at most R if x_σ is nonzero (else zero), and at cσ at most R if x'_σ is nonzero (else zero). Hence total K≤2Rs≤T. If K=0 then every difference vanishes because a signed anti-invariant vector with no positive coordinate is zero. Otherwise apply the absolute sparse profile theorem: within each owning limb at σ the difference ratio (x_i−x'_i)/h_i must be an integer independent of i. Thus x−x' lies in Z h, and our chosen representatives coincide. This proves injectivity.

Consequently the actual native class subgroup, and its image after any abelian extension, contain at least

  Σ_(k=0)^s binom(B,k)(A−1)^k                              (2)

distinct classes, with no dependence on the ambient field's conductor. More than one native owner in a limb, or a square-owner depth h≥2 in a pure limb, gives A≥2, and for R=1 this yields a superpolynomial-in-N lower bound exp(Ω_ε((log N)(log log N))) on the native orbit class subgroup by taking s=floor(T/2); use φ(N)≫N/log log N. When there is no such limb we assert only the trivial bound.

## 2b. Anti-class version

Put t_limb=gcd(2,h_1,...,h_w) in each nonempty limb and use the resulting product alphabet A_- from (1). Under 4Rs≤T the same sparse words inject into the image of the anti-class subgroup generated by [P_(i,σ)/bar P_(i,σ)] via word x ↦ [I_x/bar I_x]. Now δ_i at the chosen orientation equals 2(x_i−x'_i), and the width estimate is ≤4Rs. The absolute profile theorem gives 2λ∈Z and λ h_i∈Z for the common normalized difference λ at each limb; Bezout gives t_limb λ∈Z, so chosen representatives coincide. Thus (2) holds in the image of (1−c) of the actual native orbit subgroup with A replaced by A_- and with this smaller s. In particular a mixed-support limb (at least two native primes), or a pure limb whose depth h≥3, gives A_-≥2 and the same superpolynomial lower bound. This bound need not be nontrivial for a single native square of depth two; the fixed-ray projection theorem handles it separately. With the [CM principalization degree theorem](native-CM-principalization-degree-obstruction.md), these anti-class counts give a necessary degree lower bound for a CM extension in which the whole orbit subgroup of all these owners capitulates. Galois CM principalization of all selected owners at the identity suffices. A particularly useful case: choose just ONE native P in a mixed-support limb and omit its neighbor, so the anti-class alphabet has R h+1 choices. Taking R=1 gives A_-≥2 even when h=1. Thus at every sufficiently large rank N, Galois CM principalization of any single mixed-support owner requires degree at least exp(Ω_ε((log N)(log log N))), by the CM degree theorem; this is not restricted to fixed rays. The same conclusion holds for a pure limb with h≥3 via t=gcd(2,h). For h=2 in a pure limb no all-rank claim of this kind is made. In a nongalois CM extension the whole orbit need not capitulate merely because the identity owners do.

## 3. Fixed-ray joint tame/wild projected alphabet

Let N=C r^j with C fixed dyadic (allow C=1), r fixed odd prime, n=r^j. Use Δ, Γ_j, D=|Δ|, H_l, E_l=r N_l−N_(l+1), and Θ_O for an odd rational tame character orbit O, as in [the broad profile theorem](native-tower-primary-broad-class-profile.md). Here c belongs to Δ. Write a_(δ,g)=c_O(δ) f_l(g), where f_l=r−1 on H_l, −1 on H_(l+1)\H_l, zero otherwise. It is odd under c, with sum of absolute coefficients

 S=Σ|a|=2(r−1)r^l Σ_(δ∈Δ)|c_O(δ)|.

Let g0=gcd of the nonzero |2 a_(δ,g)|. Since f_l assumes the value −1, g0=2 gcd_(c_O≠0)|c_O(δ)|. The character of order d_O has all d_O-th roots as its image, and c_O are Ramanujan sums c_(d_O)(k), so g0=2 d_O/rad(d_O). Indeed c_d(k)=μ(d/g)φ(d)/φ(d/g) for g=gcd(d,k); every nonzero value is divisible by d/rad(d), and the value at k=d/rad(d) equals ±d/rad(d). The d=1 formula is included.

For each nonempty limb set
 t_limb=gcd(g0,h_1,...,h_w).
Use (1) and their product A with this t. Let B_l=|Γ_j/H_(l+1)|=r^(j−l−2). For 1≤s≤B_l with 2s R S≤T, choose s-sparse words of these alphabets on the B_l disjoint wild cosets. Map them by
 word x ↦ Θ_O E_l [∏_(b,i) b(P_i)^(x_(b,i))]
to G_E, where b is one representative of each wild coset.

This map is again injective. For two words equality gives a signed principal relation with coefficients e_(i,δ,bg)=a_(δ,g)(x_(b,i)−x'_(b,i)); the cosets of H_(l+1) are disjoint, so no coefficients from distinct positions interfere. Because a_(cδ,g)=−a_(δ,g), its anti-invariant differences are 2e. For the relation of a single nonnegative word x, positive width is at most Σ_(a>0)2Ra=R S per nonzero slot; the same bound holds for its negative. The ceiling function is subadditive, and maxima of nonnegative sums are subadditive, so the difference relation has K≤2s R S≤T. If nonzero, apply absolute profile theorem, yielding for every limb and slot:
 2a_(δ,g)(x_i−x'_i)/h_i
is an integer and constant across i for every δ,g with a≠0. Hence x_i−x'_i=λ h_i for a common rational λ, and g0 λ∈Z. Since all differences are integers, λ h_i∈Z for each i, so t_limb λ∈Z by Bezout. Equivalently the difference vector lies in Z(h/t_limb). By (1) the alphabet representatives are identical. In the case K=0 the anti-invariant differences are already zero; choose any nonzero coefficient a to obtain equality in each slot. This proves injectivity.

Writing C_(O,l,E) for the subgroup generated by all Θ_O E_l [P_(i,σ)O_E] in G_E, we have
 |C_(O,l,E)| ≥ Σ_(k=0)^s binom(B_l,k)(A−1)^k.              (3)
Likewise for the absolute image. This is a support-sensitive class-number lower bound in each actual joint projected module, not an estimate of its exponent or rank from counting alone.

For any fixed δ>0, if l=O(logloglog n), every prime ell dividing |C_(O,l,E)| satisfies ell≥n^(1/2−δ) for sufficiently large n (and the same holds in the absolute image). To see this, the original group in Cl(K) is minus, E_l annihilates its r-part by the tower-primary proof (including C=1 extension), and high wild subgroups act trivially on stabilized ell-primary class groups. In particular fixed primes dividing D are annihilated. For ell≠r dividing the original projected subgroup order, E_l at ell is a nonzero scalar times the relative wild projector of level j−l. Its image at ell descends by norm to that level (r invertible); nonzero image implies ell-minus class groups have not yet stabilized there. The uniform relative-class stabilization bound j−l≤(2+η)v_r(ell^(r−1)−1)+O(1) and the Subspace bound v_r(ell^(r−1)−1)≤(1+η)log_r ell then give the claimed lower bound. Passing to a quotient cannot add primes. This is uniform over all P_i and E.

Distinct (O,l) summands are orthogonal on these prime-to-|Gal(K/Q)| components. Hence the product of the counts (3) over any band of such (O,l) is a lower bound for the order of their direct sum in the absolute native class subgroup. The earlier Frobenius rank lower bounds additionally hold for any nonzero active ell-component; no rank lower bound in excess of those follows just from a cardinality bound unless an independent exponent bound is available.

The all-rank and projected packing results constrain simultaneous ideal classes of every genuine native support and depth pattern. They do not exclude an isolated actual rational square divisor with large class order. Erdős #1102 remains open in its two fixed-shift squarefree-infinitude cases.
