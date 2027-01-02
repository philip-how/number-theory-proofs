# Actual single owner: a large wild companion CM ray bank detects ordinary versus square depth

2 January 2027. AI-assisted partial proof. This strengthens the [same-exponent effective companion CM theorem](single-actual-owner-companion-cm-odd-class-towers.md). Here the auxiliary odd prime is the ORIGINAL actual prime p itself. The ray bank is genuinely depth-sensitive: at h=1 all newly ramified ray directions must be killed for unramified transfer, while at h≥2 all survive, including 2^k independent anti-directions. This does not exclude an original square owner. Unlike the prior single cyclotomic twist quotient or its exact ambiguous class-number ratio, this makes a simultaneous independently witnessed bank on true same-exponent companion fields.

## 1. Setup and effective size

Fix odd integer c≠0, N=2^n+c>1, n≥3, and p≥5 an actual odd prime of N. Since p cannot divide c, put
    U=−2^n/c,  h=v_p(U−1)=v_p(N) ≥1.
Take k positive shifts c_i=c+b_i² and one negative c_0=c−b_0² as in the prior effective menu theorem. Thus each b_i and b_0 is an integer nonzero mod p, the c_i for i≥1 are distinct positive odd and all the same s≠1 mod8, c_0<0 odd. Write A_i=2^n+c_i=D_i z_i²>0, D_i positive squarefree. Assuming
    2^n>1+(k+2)(12C_*)^(k+2), C_*=max(2,c_1,...,c_k),
and 2^n>−c_0, the previous polynomial tail argument gives k independent positive D_i. Put
    L=Q(√D_1,...,√D_k,√(-D_0)), t=2^k.
Then L is CM of degree 2t, p splits completely (the actual congruences A_i≡b_i², A_0≡−b_0²), and μ_p⊄L. Complex conjugation τ swaps the p-places in t pairs.

The exponential menu b_i powers of 2 starting at powers at least 4 for c≠1 mod8, or 2 times powers of 3 for c≡1 mod8, works simultaneously for all p≥5 with effective n≫_c(k+1)².

For moving large p a smaller polynomial menu is useful. Choose fixed J=J(c) large enough that c+b_i²>0. If c≠1 mod8 use b_i=4(J+i), and if c≡1 mod8 use b_i=2(2J+2i+1), i=1,...,k. These give the same nonsquare s mod8, positive distinct shifts, and b_i≤4(k+J+1); choose the fixed b_0 a power of 2 with c_0<0. For p>4(k+J+1), all b_i are p-units, and C_*=O_c((k+1)²). Thus the same proof applies under the improved effective condition n≫_c(k+1) log(k+2). It is enough to handle k growing as a fixed constant times log p for p up to exp(κ_c n/log n), κ_c sufficiently small.

Let E/L be the p-primary ray class field of modulus p² O_L. Its full finite inertia subgroup I≤G=Gal(E/L) is the image of the residue units under Artin reciprocity. Because p split completely, each residue ring O_L/p² is a product of copies of Z/p², its p-primary local group at each place is C_p, and
    B_p ≅ (C_p)^(2t),  I=B_p/image_p(O_L^×).
The CM anti-unit argument applies without change: for any unit u, u/τu is a root of unity, prime-to-p because μ_p⊄L. The anti Kummer/projective decomposition of the p-primary abelian group is valid since p odd. Therefore
    I^- ≅ B_p^- ≅ (C_p)^t,                           (1)
with exact rank t, no loss from any global unit. Let H=E^I be the ordinary Hilbert p-class field of L. The whole E/L is abelian, no ramification outside the actual split prime p, and each local completion over Q_p is abelian with conductor exponent ≤2 and p-primary inertia order dividing p.

## 2. Natural wild marked twist and its local patterns

Put C=L(ζ_p), K=C((Uζ_p)^(1/p)). Because L splits completely at p, L∩Q(ζ_p)=Q: every nontrivial subfield of Q(ζ_p) is totally ramified at p, whereas L is unramified/split there. Thus [C:L]=p−1, all p-completions of C are Q_p(ζ_p), and Gal(C/L) acts on ζ_p through all of F_p^×. Its local tame action is denoted Δ, cyclotomic character ω.

At h≥2, U is a pth power in Q_p by p-adic log/exp: log(U)∈p² Z_p, divide by p then exponentiate. Hence locally K_v=Q_p(ζ_(p²)), a totally ramified degree-p extension of C_v. At h=1, the class of U in C_v^*/C_v^{*p} is nonzero even after passage to the maximal unramified extension C_v^nr. Indeed (1+T)^p−U is Eisenstein over Q_p, and its root has valuation exactly 1/p (with v_p(p)=1), not in the valuation group (1/(p−1))Z of C_v^nr. To justify valuation for every conjugate, over Qp all roots of the Eisenstein polynomial have the unique valuation 1/p, or use its one-segment Newton polygon. The class of ζ_p is also nonzero over C_v^nr, since ζ_(p²) yields a total degree-p extension, with ζ_(p²)−1 of valuation 1/(p(p−1)).

Δ acts on C_v^nr by extending identity on Q_p^nr: Q_p(ζ_p) and Q_p^nr are linearly disjoint as totally ramified and unramified. In the mod-p Kummer module, the rational class of U is fixed, and ζ_p spans the separate ω-character. They are nonzero and independent, since ω is nontrivial for p odd. So Uζ_p is nonzero locally and after maximal unramified passage, and is a mixed line not contained in the eigenspace of ω. Its extension K_v/C_v therefore has degree p and is totally ramified in h=1 also. This proves [K:C]=p in both depth branches and exact [K:Q]=2t p(p−1).

## 3. Global intersection and exact anti survival, including global pth-power exception

E∩C=L by coprime degrees. If U is nonzero in C^*/C^{*p}, the two global classes U and ζ_p are independent: Δ=Gal(C/L) fixes the rational U and acts on ζ_p by ω; ζ_p nonzero since all p-completions of C are Qpζ_p. Thus their mixed one-dimensional span is not Δ-stable, so K/L is not a Galois extension (Kummer correspondence over C and conjugation). Since E/L abelian, E∩K/L has p-power degree dividing [K:L]=p(p−1), hence degree ≤p. If it were p, we would have K=(E∩K) C by coprime degrees, an abelian extension of L, contradiction. Thus E∩K=L.

If U is zero in C^*/C^{*p}, K=C(ζ_(p²)) is abelian over Q. This case cannot occur at h=1 by local nonzero argument. At h≥2 it is allowed. The intersection J=E∩K is at most degree p over L, and τ acts on Gal(J/L) trivially since K/Q is abelian. As τ acts on I^- by inversion, restriction of an element of I^- to J is simultaneously equal and inverse to itself, hence is trivial because p odd. Thus I^- lies in Gal(E/J) in this branch as well. (More precisely J=L T where T is the degree-p cyclotomic subfield of Qζ_(p²); it belongs to E as its extension over L is abelian p-primary with conductor at most p². This precision is optional.)

In all cases at h≥2 the full group (1) survives inside Gal(EK/K)≅Gal(E/(E∩K)), as does at least its rank t inside the relative Galois group over H K. The latter follows because the group I fixes H and the anti directions also fix J. At h=1 we have E∩K=L exactly.

## 4. Ordinary h=1: no new ray inertia may survive in an unramified quotient

Work at any actual place v above p in L (L_v=Q_p). Let E_w be any completion of E there. Local reciprocity over Q_p describes its abelian p-extension of conductor≤2, with all inertia coming from (1+p Z_p)/(1+p² Z_p)≅C_p. After adjoining the maximal unramified extension of Q_p, a nontrivial inertia extension is the unique cyclotomic one:
    E_w · Q_p^nr = Q_p^nr T_p
if inertia nontrivial, and Q_p^nr otherwise, with T_p the cyclic degree-p subfield of Q(ζ_(p²)) completed at p. Indeed the tame Teichmüller factor has prime-to-p order, and the entire p-primary unit quotient at conductor≤2 is cyclic of order p; the maximal unramified base change kills the uniformizer character and leaves this unique nontrivial local subextension. Equivalently E_w C_v^nr is C_v^nr(ζ_(p²)) or C_v^nr.

By §2, for h=1 the Kummer line generating K_v C_v^nr is independent from ζ_p over C_v^nr. Therefore if E_w has nontrivial inertia its compositum with K_v over the maximal unramified base retains degree p relative to K_v C_v^nr. As K_v/C_v is totally ramified, K_v C_v^nr is the maximal unramified extension of K_v (the residue fields before base change are identical, and all finite unramified extensions are unique). Thus relative ramification degree of E_w K_v/K_v is p in the nontrivial case, and restriction of its inertia to E_w is an isomorphism onto the original local inertia. If the original inertia was trivial, the relative inertia is trivial by ordinary unramified base change.

This holds for every p-place independently. Globally E∩K=L at h=1, so identify Gal(EK/K) with G by restriction. Its full subgroup generated by finite inertia at all places is EXACTLY I. Indeed the above computation shows each p-place original inertia group survives as the restriction image of relative inertia; outside p unramified base change applies. Consequently the maximal everywhere unramified subextension of E K/K is precisely H K/K. Not one new ray inertia direction, anti or otherwise, survives in that maximal unramified quotient.

## 5. Actual h≥2: all ray directions are unramified, exact depth-sensitive comparison

At each p-place K_v=Q_p(ζ_(p²)) by §2. This absorbs the entire conductor≤2 p-primary local inertia of E_w/Q_p, as seen either from local reciprocity unit quotient or the same maximal unramified passage: E_w Q_p^nr⊂K_v Q_p^nr. Hence E_w K_v/K_v is unramified at every p-place. At other primes E/L was unramified, and that persists by base change. K totally imaginary, so E K/K everywhere unramified and abelian.

By §3, the new relative extension E K/H K has Galois group containing (C_p)^t, indeed containing the entire anti inertia (1) via restriction. Thus we have isolated a true difference:
    h=1: maximal unramified subextension E K/K is H K/K;
    h≥2: all E K/K is unramified, and Gal(E K/H K) contains C_p^t.
In particular the latter Gal(EK/K), and hence Cl(K), has p-rank at least t. This is an exact depth test for the specified finite ray extension over the natural marked twist. It does not assert that Cl(K) itself has no p-classes at ordinary h=1, since inherited H and unrelated global classes are not controlled. Nor does it assert that the class rank difference of full unrelated class groups is exactly t; the exact tested object is the marked ray inertia bank.

This strengthens the prior wild cyclotomic twist detector, which only contributed the one natural cyclotomic quotient per original source. The additional 2^k directions are independent anti ray directions across genuine same-exponent companion fields of a single actual p, not many source factors and not a manufactured CRT prime bank.

## 6. Infinite p-class tower from actual square depth and a moving p

If h≥2, K is totally imaginary, signature r_1=0, r_2=t p(p−1), rank d_p Cl(K)≥t. Choose k=ceil(log₂(32p(p−1))), so
    32 p(p−1) ≤ t < 64 p(p−1).
Then t²/4>t+t p(p−1)+1, the safe Golod–Shafarevich bound, implies an infinite ordinary Hilbert p-class field tower. Exact degree is 2t p(p−1)<128 p²(p−1)². For every sufficiently large moving p, k=O(log p), so p>4(k+J+1) and the smaller polynomial menu of §1 applies. In particular the conclusion holds whenever n≫_c log p · log(log p+2) with a sufficiently large effective constant; e.g. all p≤exp(κ_c n/log n) for n large and suitably small κ_c>0. For fixed smaller p≥5 the exponential menu independent of p gives the conclusion for all sufficiently large n. No regularity assumption or many-owner hypothesis.

This tower inference is one-sided at depth h≥2. Ordinary depth h=1 may still yield a tower via unrelated classes; only the newly ramified ray-bank mechanism is absent. Even at h≥2 the tower is not a contradiction and gives no rarity. The theorem covers actual arbitrary prime-square owners in the stated moving range, not only homogeneous plus/minus primitive ranks, and the depth-sensitive rank-bank conclusion itself holds for every p≥5 at every large n allowing the chosen k (even beyond that tower range).

Standard references: local/global class field theory including ray-class exact sequence and conductor via local units; Golod–Shafarevich (relation rank bound), and the repository's existing actual-owner wild cyclotomic twist and higher depth wild twist/ambiguous class ratio notes. The mechanism here is genuinely different from the previously pinned tame same-exponent CM rank transfer (which is depth-insensitive). No claim of priority, original squarefree infinitude, or actual owner exclusion.


---

# Exact higher-depth CM anti-ray filtration at one actual dyadic shifted owner

2 January 2027. AI-assisted extension of the wild depth-one-vs-square CM anti-bank theorem above; this generalizes the simultaneous bank to every depth. The original marked source is a single actual prime p|2^n+c, not an invented bank. For each k-companion field, the additional ray directions beyond the base cyclotomic layer give (C_(p^r))^(2^k), r=min(a,h−1), all simultaneous, with a precise maximal unramified filtration. No incidence or squarefree-infinitude conclusion.

## Theorem and setup

Fix a≥1, odd c≠0, N=2^n+c>1, p≥5 an actual prime of N, U=−2^n/c and h=v_p(U−1)=v_p(N)≥1. Let M denote the effective same-exponent split CM companion field of the previous notes with k positive generators and one negative generator, t=2^k, [M:Q]=2t. In particular p splits completely in M, μ_p⊄M, and τ is complex conjugation. The exact construction and effective threshold are those in the previous notes, with either the exponential universal menu or smaller polynomial menu if p>4(k+J(c)+1).

Take E/M the p-primary ray class field of modulus p^(2a) O_M, G=Gal(E/M), and I the full inertia subgroup (generated at all places above p), H=E^I the ordinary Hilbert p-class field. Put
    C=M(ζ_(p^a)), D=M(ζ_(p^(2a))),
    K=C((U ζ_(p^a))^(1/p^a)), r=min(a,h−1).
Then [C:M]=φ(p^a), [K:C]=p^a, and [K:Q]=2t p^a φ(p^a). Identify G'=Gal(EK/K) with its restriction subgroup of G, and regard I as the group generated by the actual p-inertia coordinates in E/M. The theorem is:

    Gal(EK/K) has full finite inertia subgroup precisely p^(a+r−1)I.       (1)
    I^- ≅ (C_(p^(2a−1)))^t, and I^- is a subgroup of G'.                 (2)

Consequently the maximal everywhere unramified subextension W/K of EK/K has relative group Gal(W/HK) containing exactly the anti-ray image
    I^- / p^(a+r−1)I^- ≅ (C_(p^(a+r−1)))^t.                              (3)
The subgroup of (3) furnished by p^(a−1) I^- is precisely
    p^(a−1)I^- / p^(a+r−1)I^- ≅ (C_(p^r))^t.                            (4)
It is zero at ordinary depth h=1, and acquires t new cyclic axes at every extra depth up to a. Here C_1 is trivial, so the notation includes a=1 and r=0. The word "exactly" in (3) refers to the image of the specified anti-ray bank, not the full class group of K.

## Proof 1: global full anti bank and local coordinate order

The ray class exact sequence, since p is split, is
    I=B / image_p(O_M^×),
    B=∏_{v|p} ((O_M/v^(2a))^×)_(p) ≅ (C_(p^(2a−1)))^(2t).
The primary unit image has zero anti part as in the previous note: u/τu is a root of unity (CM Kronecker argument) of order prime to p; projection to the p-primary residue group kills it. The ± decomposition under τ is possible because p odd. Therefore I^- ≅ B^- = (C_(p^(2a−1)))^t, establishing the first assertion of (2).

At each chosen v|p, its individual inertia subgroup I_v is the image of the one cyclic coordinate of B for that place. Its order is EXACTLY p^(2a−1), not just a divisor: the anti projection of its generator is half that coordinate minus half its paired conjugate coordinate, of full order p^(2a−1) in B^-, and this projection survives injectively in I^-. Local reciprocity at M_v=Q_p identifies I_v with the inertia of the corresponding completion E_w/Q_p. Thus every such local E_w/Q_p is abelian p-primary, conductor exponent ≤2a, and full inertia of size p^(2a−1).

Since p split completely in M whereas every nontrivial subfield of Q(ζ_(p^j)) is totally ramified at p, M∩Q(ζ_(p^j))=Q for all j. Hence [C:M]=φ(p^a), all its p-completions are Q_p(ζ_(p^a)), and cyclotomic Δ of order p−1 acts there and globally fixing M.

## Proof 2: global intersection is cyclotomic, so the FULL anti bank survives

Let B'=C(U^(1/p^a)), using the real radical (U rational negative or positive, p odd). The compositum B'D is Galois over M, since it is the splitting field over M of the rational radical polynomial together with cyclotomic roots. It contains K, since multiplying the selected radical by ζ_(p^(2a)) gives a p^a-root of Uζ_(p^a).

If U is a p^a-power in Q, B'=C and K=D. Otherwise choose s<a such that U=V^(p^s), V∈Q not a pth power in Q (s may be zero). The rational V is not a pth power in C: X^p−V is irreducible over Q (e.g. choose a rational q with p∤v_q(V); valuation denominator forces degree p), and any field generated by its root would have degree p, not normal over Q (normality would include ζ_p). Since C/Q is abelian, no such subfield exists. Thus B'/C is cyclic degree p^(a−s), with first Kummer line from V, fixed by Δ. D/C is cyclic degree p^a, with first Kummer line from ζ_(p^a), transforming by the nontrivial ω character under Δ. The two lines are nonzero, hence distinct, and the two cyclic p-power fields have trivial intersection over C. Consequently Gal(B'D/C) is the product of their cyclic groups, and Gal(B'D/D) is the full radical factor. Complex conjugation fixes the chosen real radical and inverts the roots of unity, so conjugates each radical rotation to its inverse. The commutator with τ is its square or inverse square, generating the full radical factor because p odd. Thus every abelian subextension of B'D/M is contained in D. This is also true when B'=C.

Since E/M abelian and K⊂B'D, the intersection J=E∩K lies in D. As both M and D are abelian over Q, τ acts trivially on Gal(J/M), regardless of whether K itself is normal over M (which need not hold). Its action on I^- is inversion, so restriction of any anti element to J is simultaneously equal and inverse to itself. The target is a p-group with p odd; hence the restriction is trivial. We conclude I^-⊂Gal(E/J)=G'. No global primitive rational valuation condition on U is needed for anti survival, including the exceptional case when U is a rational p^a-power. The same conclusion holds if U has additional p-power factors below a.

## Proof 3: exact local inertia after the natural higher marked twist

Work at an actual place v of M above p; M_v=Q_p. Put F=Q_p, C_v=F(ζ_(p^a)), D_v=F(ζ_(p^(2a))). We recall and prove the relevant local degree result:
    K_v=C_v((Uζ_(p^a))^(1/p^a)) has [K_v:C_v]=p^a,
    [K_v D_v:K_v]=p^(a−r), and the compositum is totally ramified.
When h≥a+1, U is a p^a-power in F by log/exp, K_v=D_v, and r=a, proving the statement. Otherwise write U=V_0^(p^(h−1)) in F, with V_0∈1+p Z_p, v_p(V_0−1)=1, by log/exp. Put b=a−h+1=a−r>0. Then B_v=C_v(V_0^(1/p^b)) is cyclic degree p^b: V_0 not pth power in C_v because (X+1)^p−V_0 is Eisenstein over F, its degree-p root field cannot be normal (would contain ζ_p), whereas C_v/F is abelian. In fact the same holds over C_v^nr: any alleged root belongs to a finite unramified base stage F' C_v, and (X+1)^p−V_0 still Eisenstein over F' (uniformizer p), with p-root field nonnormal because F' does not contain ζ_p, whose total ramification degree p−1 cannot divide p. But F' C_v/F' is abelian. 

The two cyclic local fields B_v/C_v and D_v/C_v have independent degree-p lines generated by V_0 and ζ_(p^a), fixed and ω under the tame Δ, respectively. These classes are nonzero even over C_v^nr (ζ_(p^(a+1)) is totally ramified over C_v). Thus the fields are disjoint even after maximal unramified base change, with degrees p^b and p^a. Their compositum is totally ramified, since its degree after that base change remains p^(a+b). Under Kummer pairing the class Uζ_(p^a) has order exactly p^a in C_v^*/C_v^{*p^a}, since ζ_(p^a) contributes a full independent cyclotomic component. More explicitly the Galois group of the compositum, acting on a chosen U^(1/p^a) in B_v and ζ_(p^(2a)) in D_v, acts on their product by the product of the two root-of-unity multipliers; the second multiplier alone has order p^a. Thus K_v has degree p^a and K_v D_v=B_v D_v. Total ramification persists throughout its subfields. These local degrees also prove [K:C]=p^a globally, with exactly one K place above each C place over p.

Now E_w/F, being abelian p-primary of conductor exponent≤2a and full inertia p^(2a−1), has after maximal unramified base change exactly the cyclotomic degree-p^(2a−1) ramified subextension of D_v/F. This follows from the p-primary principal unit quotient (1+p Z_p)/(1+p^(2a) Z_p) by local reciprocity. Therefore
    E_w · C_v^nr = D_v · C_v^nr.
After additionally adjoining K_v, the extension over K_v^nr has degree exactly p^(a−r), by the just-proved local independence; here K_v^nr=K_v C_v^nr since K_v/C_v is total, so residue fields equal. Hence the relative inertia at a place of EK/K restricts injectively to I_v with order p^(a−r). The cyclic I_v has order p^(2a−1), and its unique subgroup of that order is p^(a+r−1) I_v. Restriction of relative inertia indeed lands in original inertia because it acts trivially on the relative residue field, hence its restriction fixes the smaller residue field. Since Gal(EK/K)→G' is injective, this determines each inertia image exactly.

At all other finite places, E/M unramified stays unramified under base change. As K totally imaginary, no real-place issues. The group generated by all relative p-inertias is thus Σ_v p^(a+r−1)I_v = p^(a+r−1)I, giving (1). It is contained in G', as above.

## Proof 4: the exact anti-ray filtration in the unramified class quotient

Let J'=p^(a+r−1)I≤G' be the subgroup from (1). W=(EK)^(J') is its largest everywhere unramified subextension over K. It contains H K since J' fixes H, and
    Gal(W/HK) ≅ (I∩G')/J'.
Indeed restricting Gal(EK/HK) to E identifies the group with elements of G' fixing H, i.e. I∩G'. The subgroup I^- lies in I∩G' by Proof 2, and its intersection with J' is exactly p^(a+r−1)I^- by decomposing I into ± eigenspaces (stable under multiplication). Thus its image in this relative group is (3), and image of p^(a−1)I^- is exactly (4). In particular h=1 has r=0 so there is no extra anti layer beyond the base cyclotomic depth a−1. For h≥2 the new anti filtration grows by a cyclic p step simultaneously on all t coordinates, until h=a+1, where the whole original anti-ray bank survives. 

At a=1 this recovers the earlier exact wild square-depth detector, and at higher a replaces its single new anti step by an exact (C_(p^r))^t bank. It amplifies the previously published one-dimensional higher-depth wild cyclotomic quotient (proofs/actual-owner-higher-depth-wild-cyclotomic-quotient.md), while using true same-exponent split companions instead of many owners. It says nothing about unrelated class components; at a>1 the base cyclotomic part itself can already give substantial p-rank at h=1.

For r≥1 the extra group alone supplies p-rank ≥t, so k=ceil(log₂(32 p^a φ(p^a))) suffices for an infinite Hilbert p-class tower by the same Golod–Shafarevich argument (r_2=t p^a φ(p^a)). This costs degree <128(p^a φ(p^a))². If a fixed, the polynomial menu yields moving p≤exp(κ_(c,a) n/log n) as before. At a=1 the depth-sensitive tower is particularly clean. None of these class-rank or tower assertions contradict existence of original depth-two owners.
