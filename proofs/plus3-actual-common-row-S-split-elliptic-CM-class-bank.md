# Joint elliptic CM Kummer depth bank of arbitrarily many literal +3 rows, split over every prime of an actual center

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. The stated partial result is not a solution of either fixed-shift case of Erdős #1102.

Conditional on the previously peer-GREEN all-color quartic rational primitive theorem and the exact one-row all-layer CM depth theorem ([one-row depth theorem](plus3-quartic-CM-p-primary-all-layer-exact-unramified-depth-detector.md)). This is a joint ORIGINAL-row transfer, not the earlier artificial companion-square/class tower construction. It gives arbitrarily many independent actual Kummer characters over the same CM torsion field with exact respective owner depths. It does not exclude an arbitrary isolated owner.

## 1. Common genuine source rows, statement

Choose an actual positive center exponent n0 and N0=2^n0+3. Suppose p≥5 divides N0 exactly to depth h≥1. Fix n0 modulo 4, say n=4k+r, D=2^r, 0≤r≤3; as usual set

   t=floor((h−1)/2),   K=Q(i).

For split p choose λ=π over the connected p-place of K; for inert p take λ=p. Write O for the corresponding completed CM ring, with residue size Q=p (split) or p² (inert). Thus t=e−1 at h=2e, and t=e at h=2e+1.

There exist arbitrarily large finite banks of rows n_i (i=1,...,m) with the following simultaneous properties:

* they are ACTUAL original +3 rows of the same quartic color, with N_i=2^n_i+3=T_i z_i² and distinct positive squarefree kernels T_i;
* v_p(N_i)=h exactly, and every q|N0 also divides every N_i;
* put F=K(√T_1,...,√T_m), E0:y²=x³−12D x. On E0/F choose R_i to be the quadratic untwist of the literal rational primitive point P_i=Q_i+(0,0) on E_i:y²=x³−12D T_i²x. In particular

   x(R_i)=−12D·2^(2k_i)/N_i;

* for every j≥1, L_j=F(E0[λ^j]), M_j=L_j(all λ^j-preimages of R_1,...,R_m), then

   Gal(M_j/L_j) = (O/λ^j)^m.                            (1)

* the largest everywhere-unramified quotient of (1) has EXACT module

   (O/λ^min(j,t))^m,                                    (2)

and its extension is moreover totally split at every prime of L_j above 6N0. Thus (2) is an equivariant quotient of the ordinary S-class group Cl_{S}(L_j), with S the complete set of primes above 6N0. In particular Q^(m min(j,t)) divides the order of that S-class group.

More generally one may start with any finite set S0 of actual common primes, or with any positive progression fixing all the required congruences. The distinct-kernel construction does not require the T_i to be linearly independent as squareclasses, merely distinct.

To construct the bank, take all sufficiently large n congruent to n0 modulo

   lcm(4, ord_(p^(h+1))2, all ord_q2 for odd q|N0).

All stated common-prime and exact-p-depth conditions follow immediately, and there are infinitely many such n. Each fixed T has only finitely many rows in this family: the quartic T z²=D a⁴+3, a=2^k, is a nonsingular genus-one affine curve, and Siegel's integral-point theorem applies. Pick any desired number of sufficiently large rows with distinct T, so their prior rational primitive theorem is valid. N_i≡3 mod8 for these large n, hence no T_i=1. Since they are positive, distinct rational squareclasses remain distinct nontrivial squareclasses over K=Q(i).

## 2. Full independent global translations

Write G=Gal(F/K), a finite elementary abelian 2-group, and χ_i:G→{±1} its character corresponding to √T_i. The normalized point R_i belongs to its χ_i-eigenspace, and the χ_i are pairwise distinct. By the prior actual rational primitive theorem, P_i has no λ-preimage over K: in the inert case quadratic trace to Q combines with Bezout for 2,p; in the split case combine π and barπ preimages by CM Bezout and then rational trace. Possible rational 2-torsion corrections are harmless since p is odd.

We claim R_i is not λ-divisible in E0(F). If it had a preimage, take trace to K(√T_i) and use Bezout of [F:K(√T_i)] with λ (indeed with p) to produce a preimage there. Apply the anti-projection 1−σ_i, where σ_i is the nontrivial involution over K. It multiplies R_i by 2 and gives an anti-invariant preimage of 2R_i. Another Bezout for 2 and λ gives an anti-invariant preimage of R_i, since both R_i and the projected preimage are anti-invariant. Twisting back makes a λ-preimage of P_i over K, contradiction.

More generally the classes of R_i are independent over O/λ in E0(F)/λE0(F). If Σ a_iR_i were divisible, choose a_i∈Z[i] representing the residues, apply Σ_(σ∈G) χ_i(σ)σ to isolate |G|a_iR_i, and use Bezout whenever a_i is nonzero mod λ. This again contradicts nondivisibility. All CM operations involved are defined over K, and |G| is a 2-power.

Let L_∞=F(E0[λ^∞]). Its Galois group over F is abelian. Its residue scalar image contains a subgroup of index at most 2 in F_Q^*: at the connected local place of K, E0 has good reduction and its λ-torsion formal roots yield full tame scalar inertia of order Q−1 as in the prior one-row proof. F at this place has ramification index at most 2, since squareclasses of an odd local field are generated by a unit and a uniformizer, and a multiquadratic extension has ramification index at most 2. Thus base change reduces tame inertia by at most 2. In particular there is a nonidentity residue scalar (Q−1≥4). Sah's lemma gives H¹(Gal(L_∞/F),E0[λ])=0. Consequently the independent classes just proved remain independent over L_∞ (a hypothetical division over L_∞ descends after subtracting a torsion point).

Take compatible division points at all levels and all m coordinates. The translation image V⊂O^m of Gal(M_∞/L_∞) is closed and stable under the common scalar action of Gal(L_∞/F). At split p a closed additive subgroup is automatically a Z_p=O module. At inert p the residue scalar subgroup of size ≥(p²−1)/2 is not contained in F_p^*, whose size p−1 is smaller. A scalar lifting a member outside F_p generates O over Z_p: its residue generates the quadratic residue extension, and its two powers give a Z_p basis by the unit determinant criterion. Thus V is an O-module in all cases.

If its reduction modulo λ were a proper F_Q-subspace of F_Q^m, a nonzero linear functional annihilates it. The corresponding linear combination of the level-one division points is fixed over L_∞, giving a λ-preimage of a nonzero linear combination of the R_i. This contradicts the independence just proved. Nakayama (or iterative approximation with closure) gives V=O^m. Projecting to finite layers proves (1).

## 3. Joint local inertia, exact all-prime norm of the depth profiles

Consider one connected p-place w of F and any extension to L_j. The local F_w/K_v extension is unramified if h even, because p∤T_i for every i, and ramified of index exactly 2 if h odd, because p|T_i for every i. Its unramified degree is at most 2. The point R_i on the good E0 has formal parameter depth h/2 by its x-coordinate, so all have local λ^t-preimages. For j≤t the whole M_j/L_j is split at connected p, and for arbitrary j the p-inertia is contained in (λ^t O/λ^j)^m.

For j>t, project the local inertia to one coordinate. The prior one-row first-ramified-layer proof applies VERBATIM over F_w: after subtracting t divisions via the formal log, the depth is 1 for even h or 1/2 for odd h, corresponding to valuation-one constant in the normalized local DVR. The degree-Q connected division polynomial is Eisenstein by Weierstrass preparation, and its splitting field over F_w has total translation ramification Q and nontrivial tame scalar inertia of order Q−1 or (Q−1)/2. It is nonabelian. It cannot lie inside an abelian torsion+unramified extension of F_w, regardless of the level j. Therefore the inertia projection is nonzero at its first possible λ^t layer; scalar stability (including a scalar outside F_p in the inert case) shows that projection equals λ^t O/λ^j. This applies to every coordinate. It does NOT assume that the single chosen local inertia itself is a direct product.

Let I be the subgroup of (1) generated by inertia at ALL connected p-places of L_j. It is an O-submodule by the common scalar action; same argument as §2 for inert p. It has full projection λ^t O/λ^j to each coordinate. We can separate the projections because M_j is Galois over K: F/K and the torsion fields are Galois abelian over K, and under any σ∈Gal(F/K) the literal point R_i changes by χ_i(σ), so the division fields are permuted within their complete fibers. Lift σ to an automorphism over K; conjugation on translations acts on coordinate i by

   u_i ↦ ρ(σ) χ_i(σ) u_i,

where ρ(σ)∈(O/λ^j)^* is the common torsion scalar for the chosen lift. This follows by comparing its action on a division point and on translates, and the possible choice of lifted division reference cancels in conjugation. The normal span of all inertia is invariant under this action (the underlying connected p-place of K is fixed, since our automorphisms fix K). Because I is an O-submodule we may divide away the scalar ρ(σ), and obtain invariance under each sign action (χ_i(σ))_i itself. As |G| is invertible modulo λ^j, the character projector |G|^−1 Σ_σ χ_i(σ) (χ_l(σ))_l projects I onto its i-th coordinate; pairwise distinct characters give the usual orthogonality. Full individual projections now imply

   I = (λ^t O/λ^j)^m,

with interpretation zero if t≥j.

At every other prime, the extension M_j/L_j is unramified. Outside 2,3,p the curve E0 has good reduction and λ is a local unit, so a finite prime-to-residue-characteristic isogeny is étale on the good model, and the division fiber is unramified. At q=2,3 E0 has integral j=1728, so potential good reduction; finite potential-good inertia action on the prime-to-q Tate module has order dividing 24, hence prime to p≥5. The reduction mod λ cannot kill any nontrivial member of this finite scalar group, since the kernel of reduction is pro-p. The field containing λ-torsion therefore already has good reduction there by Néron–Ogg–Shafarevich (on the full p-Tate module). Alternatively, for the particular actual R_i, the literal rational preimage argument of §4 below proves full local splitting and avoids this general potential-good reduction assertion. At the conjugate p-place in the split case, λ is a local unit; good E0 after F-base change and the formal parameter of every R_i of positive p-depth give actual local division at all levels. Thus no additional inertia appears anywhere, proving (2).

## 4. Exact S-split quotient for every actual center factor

At any q|N0 other than p, every R_i has positive formal depth v_q(N_i)/2 on good E0 over F_w (possibly fractional if q|T_i), because its displayed x-coordinate has that negative valuation. The isogeny [λ] is a formal automorphism there: the tangent coefficient is a q-unit. Hence R_i already has every λ^j-preimage up to torsion over F_w, and complete local splitting follows over L_j. The same holds at the conjugate split p-place. At connected p, the maximal unramified quotient in (2) is the Kummer extension from the min(j,t)-division fibers, hence split because all local preimages up to that level exist over F_w.

At q=2,3 we may argue before normalization individually on E_i/Q. For q=3 the short-model discriminant has valuation 3, so good reduction is impossible by its valuation modulo 12. Integral j forces additive reduction; component order ≤4, additive reduction quotient is over F3, and the formal subgroup has p-unit tangent for [p]. Hence [p] is bijective on E_i(Q_3). At q=2 additive reduction gives identical reasoning. If good reduction instead, its finite quotient has order ≤5 by Hasse and p≥7 is harmless. The only case p=5 forces n_i≡1 mod4 (actual 5|N_i), thus v_2(discriminant)=12+3r=15, which already forbids good reduction. Hence [p] is also bijective on E_i(Q_2). Inert λ=p needs nothing further; split π use [barπ^j] on each rational p^j-preimage after extension to K_w, then normalize to E0 over F. This gives full splitting for every λ^j-division field at q=2,3.

Consequently (2) is totally split at every prime over the ENTIRE common literal center factor set 6N0. Ordinary class field theory identifies it with a quotient of Cl_S(L_j) with the stated exact module. The argument also shows that prescribing a finite common set of actual primes through congruences has no additional cost in the arbitrary-size bank.

Scope. The degree of the common multiquadratic field may grow exponentially in m, and the torsion degree also grows with p,j. This theorem is not an upper bound or a contradiction for the p-class ranks of those fields. Distinct signs are essential for arithmetic independence; the simultaneous local inertia at a single p-place need not have rank m. We have not asserted total splitting at the union of ALL individual owner sets, only their common initial center set (and 2,3). No assumption of rank one or BSD enters this joint theorem.


## 5. Mixed exact depths, full rational p-primary, and nested source-prime splitting

The same proof in fact allows arbitrary actual h_i=v_p(N_i)≥1 at the fixed p, with all n_i in the same quartic color and with distinct T_i. Define t_i=floor((h_i−1)/2). The translation group (1) is unchanged, and (2) becomes the exact module ⊕_i O/λ^min(j,t_i). The only local detail requiring adjustment is that F_w may be ramified even for an individual h_i even. Run the first depth-one or half-depth nonabelian argument for that coordinate over the smaller good untwist H_i=K_v(√T_i), which has the correct ramification for h_i. The larger F_w/H_i is abelian, since the whole F_w/K_v is multiquadratic. Composing F_w with any CM torsion field and the base maximal unramified extension still gives an abelian extension of H_i, so the first ramified division point cannot enter that larger extension either. Local divisibility through t_i itself is already valid over H_i. Each projection is therefore still exact, and the sign projector gives the direct product with mixed depths.

For split p enhance the common torsion base to L_j^full=F(E0[p^j]), and take full rational p^j-division fields of all R_i. The exact global group is then (Z/p^j)^(2m) and the exact unramified quotient is

   ⊕_i (Z/p^min(j,t_i))².                                (3)

Indeed both π and barπ primary translation classes individually have the full independent-coordinate proofs over the larger abelian torsion tower. The two primary modules separate even though both are p-groups: connected inertia above (π) on torsion acts by (a,1) in the connected/étale CM decomposition, with a nonidentity mod-p unit scalar surviving the quadratic local base change; the second coordinate is étale and inertia trivial at this good ordinary prime. The translation module is stable under this scalar action. Subtracting the identity and inverting the unit a−1 in the first component isolates that projection. The analogous (1,b) action at (barπ) isolates the other. This works modulo p^j and in the closed tower, giving full product independently in both components. At the (π)-place all barπ divisions of R_i are locally split (formal unit inverse), and at (barπ) vice versa. Thus the exact local inertia projections and global sign isolation distinguish the two connected contributions and yield (3). The inert p case already has (3) because O is the unramified quadratic Z_p-module. The same S-splitting assertion holds in both cases.

For finitely many DISTINCT actual owner primes p with chosen levels j_p, work over the common torsion base F(E0[∏_p p^{j_p}]). All relevant torsion extensions over F are abelian; for one p, extra prime-to-p torsion is unramified at its good connected place and cannot defeat the first nonabelian persistence argument. Global translation independence and sign separation survive the extra abelian base by Sah and local scalar normalization. Distinct p-primary translation groups assemble as a direct product via their coprime orders (any subgroup of a product of finite groups of pairwise coprime orders with surjective projections is the full product). Therefore simultaneously for each p one obtains the product of exact modules (3), split at every common actual owner (and 2,3). Equivariant S-class group order is divisible by

   ∏_p p^{2 Σ_i min(j_p,t_i(p))}.

The same construction allows nested literal divisibility chains N_1|N_2|...|N_m with fixed exact depths and fixed quartic color. After choosing N_i, restrict all future exponents to its existing congruence class modulo the previously imposed periods and ord_{N_i}2; future N then divisible by N_i. This remains an infinite positive progression and Siegel permits a new distinct T. In the common field, if S_a is the set of places above 6N_a, the quotient formed by the last m−a+1 coordinates in (3) is totally split at S_a, because each of those rows is divisible by N_a. Thus this one common field has an actual nested splitting-rank profile with tail quotient size at least p^{2Σ_(i≥a) min(j,t_i)} at each step. No assertion is made about splitting of discarded earlier coordinates at newly introduced owner primes.

## 6. Effective short-offset independence, no Siegel needed for these banks

A separate elementary fact sharpens the construction when short progression windows are desired. Take any distinct nonnegative integer offsets d_1,...,d_m, D=max d_i, and a large common n. Let N_i=2^{n+d_i}+c with c=+3 or −3, all positive (n≥3 suffices). Then the squareclasses of ALL N_i are independent provided, for example,

   n > D·floor(m/2) + floor(m/2) + v_2(floor(m/2)!)
       + (floor(m/2)+1) log_2(3m) + 1,                  (4)

and n≥3. For m=1 every row is nonsquare modulo 8, so the displayed estimate is unneeded.

Proof. Suppose a nonempty subset product is an integer square; write its cardinality k. Every N_i≡c mod8, and c is 3 or 5 mod8, so k must be even. Since N_i≡(−1)^{n+d_i} mod3, the total selected d_i sum s is even. Thus the selected product has rational square leading coefficient as a polynomial in X=2^n. Put l=k/2, D'=max selected d_i and L=2^{s/2}. Its positive square root has convergent expansion

   L X^l Σ_(j≥0) c_j X^−j,
   Σ_(j≥0) c_j Y^j = ∏_(selected i)(1+c·2^−d_i Y)^(1/2).

For each j≥1 the exact valuation is

   v_2(c_j)=−D' j−j−v_2(j!).                           (5)

Indeed the term with all j allotted to the unique largest d_i has this valuation, because v_2(binomial(1/2,j))=−j−v_2(j!) and c is odd. For any other allocation j_i summing to j the valuation minus that minimum is

   D' j−Σ_i d_i j_i + v_2(j!)−Σ_i v_2(j_i!) > 0.

The first difference is strictly positive and the second nonnegative (integral multinomial coefficient). Thus there is no 2-adic cancellation of the unique lowest term.

Truncate through j=l. All nonconstant terms L c_j X^(l−j), j<l, are integers under (4), by (5) and the fact that these are dyadic rationals. The constant L c_l has negative valuation −B with

   B=D' l+l+v_2(l!)−s/2 ≥1,

since all selected d_i≤D' and l≥1. Thus the truncated value is at distance at least 2^−B from every integer. For the real analytic tail use |binomial(1/2,j)|≤1; the number of weak allocations of j among k coordinates is at most k^j, and all d_i≥0. Hence |c_j|≤(3k)^j. For X>6k the error of truncation is at most

   2 L (3k)^(l+1)/X.

Under n>D'l+l+v_2(l!)+(l+1)log_2(3k)+1 this is strictly less than 2^−B, contradicting an integer square root. Bound (4) is a uniform sufficient condition for every subset (and implies X>6k for k≥2). This proves independence. In particular any two sufficiently large +3 (or −3) rows with smaller exponent n and gap d<n−O(1) have distinct parity kernels: for k=2 the condition is n>d+O(1). More broadly all rows in an arbitrary m-element offset bank of span D are independent once n>mD/2+O(m log m).

For a FIXED genuine contact progression with period M, including fixed exact depths and a fixed common owner set, take the first m exponents n, n+M,...,n+(m−1)M. Condition (4) permits m of order √(n/M) for large n (a sufficiently small absolute constant), and gives explicit simultaneous independence for the entire short bank. This yields degree exactly 2^m for their 