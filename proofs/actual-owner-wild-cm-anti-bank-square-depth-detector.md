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
