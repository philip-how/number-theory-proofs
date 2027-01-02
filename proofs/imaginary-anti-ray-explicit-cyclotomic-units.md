# Explicit norm-coherent cyclotomic Kummer units for every height of a fixed imaginary anti-ray source field

2 January 2027. global reciprocity result for actual fixed imaginary norm-source classes. It strengthens the preceding disjointness barrier by explicitly realizing the entire anti p-ray tower as Kummer extensions of cyclotomic units. All odd ordinary or W marked owners in the fixed imaginary +3 fields are covered. No original owner rarity follows by itself.

## 1. Setup and ray quotient

Let K be an imaginary quadratic field of absolute fundamental discriminant D, with primitive odd quadratic Dirichlet character χ mod D. Fix p≥5 split in K, p∤h_K (thus p∤D and p∤w_K, number of roots of unity). In the actual +3 cases K=Q√−3 or Q√−6, so this excludes no actual p>3. For more general fixed positive shifts it excludes only finitely many p.

As in the [fixed imaginary anti-ray disjointness note](imaginary-anti-ray-rational-kummer-disjointness.md), the p-primary ray class group modulo p^(r+1)O_K is the two principal-unit coordinates (1+p Z_p)/(1+p^(r+1) Z_p), since global class and roots of unity have no p-primary part. Its anti quotient under complex conjugation of K is cyclic order p^r. Let H_(r+1)/K be this anti ray extension. It is Galois dihedral over Q, with conjugation inversion, and has exact order p^r for every r≥1. At a chosen split prime q≠p of K, the anti source coordinate λ_q=log_p(π_q/barπ_q) modp^(r+1) using π_q generator of Q^E (E class exponent prime to p) is Frobenius there up to an invertible scaling and reciprocity sign.

## 2. Explicit anti norm-coherent cyclotomic units

Write
    L_r=K(ζ_(p^r)),
    P_+(Z)=∏_(a mod D, χ(a)=+1)(1−ζ_D^a Z),
    P_−(Z)=∏_(a mod D, χ(a)=−1)(1−ζ_D^a Z).
The two polynomials have coefficients in K, because their roots/products are invariant under the kernel of χ in Gal(Qζ_D/Q); the nontrivial automorphism τ_K of K interchanges them. Define
    u_r=P_+(ζ_(p^r))/P_−(ζ_(p^r)) ∈ L_r^×.
It is a global unit: every factor 1−ζ_D^a ζ_(p^r) is a cyclotomic unit in Q(ζ_(Dp^r)), since the argument is a primitive Dp^r root, conductor has at least two distinct prime factors (p∤D, D>1), and cyclotomic polynomial value at 1 is 1. The quotient and its inverse are algebraic integers lying in L_r. The automorphism τ_K on L_r fixing ζ_(p^r) sends u_r to u_r^−1. Such automorphism exists since K∩Qζ_(p^r)=Q (p unramified and split in K, cyclotomic field totally ramified at p).

With compatible ζ_(p^r), for r≥2,
    Norm_(L_r/L_(r−1)) u_r = u_(r−1).                    (1)
Indeed in full cyclotomic compositum the norm of 1−ζ_D^a ζ_(p^r) is 1−ζ_D^(ap) ζ_(p^(r−1)), from the product over the p choices of ζ_p multiplier. Norm in L_r agrees on the quotient with that cyclotomic product. Since χ(p)=1, multiplication of residues a by p separately permutes the ± classes, giving (1).

For j∈(Z/p^r)^× let σ_j act trivially on K and send ζ_(p^r)→ζ_(p^r)^j. Choose i_j an integer representative of the inverse of j modp^r. Put
    κ_r=∏_(j∈(Z/p^r)^×) σ_j(u_r)^(i_j).                (2)
This is a global unit. Its class modulo p^r powers is independent of representative choices. For every a∈(Z/p^r)^×,
    σ_a(κ_r) ≡ κ_r^a mod (L_r^×)^(p^r),
    τ_K(κ_r)=κ_r^−1 exactly.                            (3)
The first follows by relabeling a j→j': (a^−1 j')^−1≡a (j')^−1 modp^r. The second follows from anti u_r and commuting automorphisms. The full wild Δ_r action, not merely its tame Teichmüller part, is included in (3).

## 3. Base level non-pth-power certificate from a quadratic Gauss sum

At a chosen p-place of K, K_P=Q_p; L_1 completion is Q_p(ζ_p). In a compatible unramified extension containing ζ_D, let π=ζ_p−1. Every 1−ζ_D^a is a p-unit, because the prime-to-p roots retain their exact order on reduction. Expanding at Z=1,
    u_1 = u_0 (1+t π+O(π²)),  u_0=P_+(1)/P_−(1) ∈Q_p^× a unit,
    t = −Σ_(a mod D) χ(a) ζ_D^a/(1−ζ_D^a).
The coefficient t lies in K (as derivative quotient evaluation). Its exact value follows from the geometric derivative identity
    Σ_(b=1)^(D−1) b z^b = −D/(1−z)  (z^D=1,z≠1),
and the primitive Gauss sum τ(χ)=Σ_a χ(a) ζ_D^a. The standard finite Gauss-transform identity Σ_a χ(a)ζ_D^(ab)=χ(b)τ(χ) holds including nonunits b (both zero), since χ is primitive quadratic. As Σ_aχ(a)=0,
    t=−Σ_aχ(a)/(1−ζ_D^a)
      = (τ(χ)/D) Σ_b b χ(b)
      = −τ(χ) L(0,χ).
Here L(0,χ)=−D^-1 Σ_b b χ(b)=2h_K/w_K by the classical imaginary quadratic class number formula (e.g. Washington, Introduction to Cyclotomic Fields, quadratic class number formula and finite Gauss sums). Also τ(χ)^2=−D. Hence t is a p-unit under our hypotheses p∤D,h_K,w_K. All calculations are in the fixed local embedding, not an asymptotic approximation.

For r=1, σ_j(π)≡jπ modπ², fixing u_0,t. Formula (2) gives
    κ_1 ≡ u_0^(Σ i_j) (1+t·Σ i_j j ·π) modπ².
Since i_j j≡1 modp, the summed coefficient is t(p−1)≠0 modp. The rational unit u_0^(Σ i_j) is congruent modulo π² to a Teichmüller unit of Q_p (because v_π(p)=p−1≥4). A local pth power unit in Q_pζ_p is congruent modulo π² to a Teichmüller unit: separate the residue torsion and note (1+πz)^p≡1 modπ^p by binomial valuations. Thus κ_1 is NOT a pth power even locally. This is an explicit unit test, using exactly the p-unit class-number hypothesis and no Gras/circular-unit index theorem.

## 4. Descent lemma including wild cyclotomic levels

For a level r at which κ_r is not a pth power in L_r, put
    M_r=L_r(κ_r^(1/p^r)).
Because μ_(p^r)⊂L_r, its degree is exactly p^r. For clarity: if the class of κ_r in L_r^×/(L_r^×)^(p^r) had order ≤p^(r−1), then κ_r^(p^(r−1))=a^(p^r), hence κ_r/a^p∈μ_(p^(r−1)), which is itself in the pth powers since μ_(p^r)⊂L_r. Contradiction.

By (3) this is Galois over Q. Its cyclic subgroup A=Gal(M_r/L_r) order p^r is centralized by G=Gal(M_r/K): the Kummer pairing into μ_(p^r) transforms on its parameter κ_r by cyclotomic exponent a and on roots of unity by the same exponent, so conjugation quotient action is trivial. Directly, a lift of σ_a sends a radical generator to its ath power times an element of L_r, giving the same pairing conclusion. A lift τ of τ_K has order2, obtained by fixing the chosen ζ_(p^r) and sending the radical generator to its inverse (κ_r exact inverse). Its action on A is inversion. Its action by conjugation on G/A=Gal(L_r/K) is trivial, since L_r/Q abelian.

We must split G over A despite Δ_r having p-primary part. G is abelian because A central and quotient G/A cyclic (units modulo odd prime power). For each g∈G, τ(g)g^−1∈A. Choose b∈A with b²=τ(g)g^−1, possible since A odd order. Then τ(gb)=gb because τ(b)=b^−1. Thus the subgroup G^τ of elements fixed by τ maps onto G/A, and intersects A trivially (a=a^−1 forces a=1). It is a complement, normal in G and invariant under τ. Its fixed field H'_r=M_r^(G^τ) is cyclic degree p^r over K, Galois dihedral over Q with τ inversion, and H'_r L_r=M_r.

Ramification: outside rational p, L_r/K is unramified (cyclotomic p-power base change), and M_r/L_r is unramified because κ_r a global unit. At a finite place of residue characteristic q≠p, adjoining a p^r root of a unit in a field containing μ_(p^r) is unramified: principal units are p^r-divisible by Hensel and the residual root lies in an unramified residue field extension. Hence H'_r/K unramified outside p. At each split p-place K_P=Q_p, an abelian p-extension of exponent dividing p^r has conductor exponent at most r+1 by local reciprocity, since (1+p Z_p)^(p^r)=1+p^(r+1)Z_p. The anti ray quotient of conductor p^(r+1) has exact size p^r (§1); thus H'_r is precisely H_(r+1).

## 5. Non-pth certificate at every higher level and explicit source reciprocity

By §3 and §4 at r=1, M_1=H_2 L_1 and H_2/Q is nonabelian dihedral. κ_1 cannot become a pth power in L_r for any r≥1: otherwise its pth root would lie in L_r (which contains μ_p), so M_1⊂L_r and hence H_2⊂L_r. But L_r/Q is abelian, impossible.

Reduce (2) modulo pth powers in L_r. Inverses i_j modp depend only on j modp. Grouping j in the fibers modp, the product of σ_j(u_r) in a fiber is σ_a(Norm_(L_r/L_1) u_r)=σ_a(u_1) by (1). Thus
    κ_r ≡ κ_1 mod (L_r^×)^p.
The preceding paragraph implies κ_r non-pth for EVERY r. Applying §4 at each level gives the exact all-height formula
    H_(r+1) L_r = L_r(κ_r^(1/p^r)),
with κ_r explicitly (2). No tacit assumption on splitting a wild cyclotomic semidirect product is used; the involution adjustment provides the needed complement.

For source reciprocity, let q∤pD be rational split in K, choose oriented ideal Q and prime \mathfrak Q of L_r above it. Its residue degree f equals ord_(p^r)(q). At \mathfrak Q the Kummer power residue of κ_r is
    κ_r^((N\mathfrak Q−1)/p^r) mod \mathfrak Q ∈ μ_(p^r),
since κ_r unit and μ_(p^r) contained in residue field (q≠p). By arithmetic Frobenius this is the multiplier on κ_r^(1/p^r). The compositum identification shows that this Frobenius corresponds to Frob_Q(H_(r+1)/K)^f. Hence whenever p∤f (especially q≡1 modp^r), it detects the ENTIRE anti source coordinate λ_q modp^(r+1) up to multiplication by a p-unit (choice of radical generator and orientation); in particular its order equals the additive log order. For p|f there may be the usual Frobenius power loss, exactly the f-power just stated, so no false equivalence is asserted.

This is an explicit all-height non-rational-cyclotomic Kummer reciprocity description of the actual oriented source classes. It complements the preceding barrier that rational radical tests alone are disjoint from H_m. The fields and units here depend only on fixed K and marked p, not on the actual cofactor or row. Nothing proves that actual q from neighboring rows satisfy extra special residue conditions on κ_r, or that an original p² owner is impossible.


## 6. Exact cyclotomic absorption of source-symbol depth

The residue-degree loss in §5 has a simple exact formula. Fix q∤pD split in K and its oriented Q, and put s_q=v_p(log_p θ_q)≥1, with θ_q=π_q/barπ_q as in §1. It is finite: if the log vanished then the local unit would be torsion (after removing prime-to-p residue torsion the principal log is isometric in Q_p), hence θ_q itself would be a global root of unity by injectivity of the local field embedding, contrary to its nontrivial anti ideal divisor. Set
    w_q=v_p(q^(ord_p q)−1)≥1.
This depends only on rational q and p. By ordinary principal-unit LTE, the residue degree f=ord_(p^r)q of \mathfrak Q/Q satisfies
    v_p(f)=max(0,r−w_q).
At conductor p^(r+1), the anti Frobenius of Q in H_(r+1)/K has exact p-order p^max(0,r+1−s_q), from the local log coordinate. The Kummer symbol of κ_r at \mathfrak Q over L_r is its f-th power by §5, so its exact order is
    p^max(0, 1+min(r,w_q)−s_q).                         (4)
In particular symbols over increasingly high cyclotomic layers saturate at order p^max(0,1+w_q−s_q), even though the original anti ray Frobenius order grows without bound. If w_q=1, all levels of the Kummer symbol detect at most the first anti digit; a source with s_q≥2 then has TRIVIAL symbol at EVERY r despite nonzero deeper anti coordinates. Thus explicit Kummer residue tests over the full cyclotomic layers do not automatically distinguish all source log depths. This is another precise reciprocity barrier, independent of actual row and marked depth h.


## 7. Full Frobenius recovery by canonical-lift relative multiplier (avoids the symbol absorption)

Although the direct Kummer power residue symbol at a prime of L_r loses the residue-degree factor as in (4), the explicit presentation also gives a DIFFERENT residue computation that recovers the full oriented anti Frobenius over K without that loss.

Fix rational prime q∤pD split in K, chosen Q above q. Use the exact integer representatives i_j in (2). Define the following global unit of L_r:
    v_q = ∏_(j∈(Z/p^r)^×) σ_j(u_r)^((i_(q^−1 j)−q i_j)/p^r).
Here q^−1 in the subscript is the inverse residue modulo p^r, whereas the coefficient q multiplying i_j is the actual positive rational prime integer. All exponents are integers since i_(q^−1 j)≡q i_j modp^r. Relabeling the product (2) gives the EXACT equality
    σ_q(κ_r)=κ_r^q v_q^(p^r),
    τ_K(v_q)=v_q^−1.                                   (5)
No extraction of an unspecified p^r root in L_r is needed.

Take α=κ_r^(1/p^r) in M_r. The map tildeσ_q on the base L_r given by σ_q and on α by
    tildeσ_q(α)=v_q α^q
is an automorphism of M_r over K lifting σ_q, since its p^r-th power agrees with (5) and q is prime to p. It commutes with the actual involution τ (which fixes μ_(p^r), acts by τ_K on L_r, and sends α to α^−1), as is checked on α using τ_K(v_q)=v_q^−1, and on L_r by abelianity. Thus tildeσ_q is precisely the UNIQUE lift of σ_q in the τ-fixed complement constructed in §4.

Let Frob_Q(M_r/K) be arithmetic Frobenius, unramified because q≠p. Its restriction to L_r is σ_q since Norm Q=q. Using the direct-product decomposition G=A×G^τ in §4, write it uniquely as
    Frob_Q = a_t · tildeσ_q,
where a_t∈A, a_t(α)=ζ_(p^r)^t α, t∈Z/p^r. The full anti Frobenius Frob_Q(H_(r+1)/K) is exactly this a_t coordinate; no power by the residue degree has been taken. On α the action is
    Frob_Q(α)=ζ_(p^r)^(t q) v_q α^q.
Since α is an algebraic unit (root of a global unit) and Q unramified, arithmetic Frobenius modulo any prime of M_r above Q acts by q-th power on its residual value. Canceling the unit α^q therefore yields the exact congruence in the corresponding prime \mathfrak Q of L_r:
    v_q ≡ ζ_(p^r)^(−t q) mod \mathfrak Q.               (6)
All p^r-th roots of unity retain their exact orders on reduction at q≠p. Hence the residual value of this explicitly known v_q is necessarily a unique p^r-th root of unity and determines t completely (multiply its discrete logarithm by −q^−1 modulo p^r). The formula holds even when ord_(p^r)(q) has a large p-primary component. Any choice of prime over the fixed oriented Q yields the same recovered t by abelian Frobenius, and reversing Q changes anti sign as usual.

This is not the direct power-residue symbol from §5: (6) compares arithmetic Frobenius to a canonical involution-fixed lift of its actual cyclotomic component, thereby avoiding the f-th power loss. In particular the absorption formula (4) remains valid for the direct Kummer symbol, while the relative multiplier offers a different explicit full-depth reciprocity test for actual source coordinates. It still supplies no new restriction on actual original repeated-owner rarity by itself.
