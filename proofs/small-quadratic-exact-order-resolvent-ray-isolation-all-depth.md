# All-depth exact-order isolation and a common local cyclotomic complement in the small quadratic ray bank

*AI-assisted research note, 1 January 2027; checked in two separate AI proof passes.* Strengthens the [small-quadratic disjoint ray construction](small-quadratic-exact-order-resolvent-ray-isolation.md) to full class exponent at the actual square depth. Uses [elementary paired non-pth spacing](actual-owner-disjoint-cyclotomic-ramification-banks.md) and a canonical analytic/Hensel identity to descend through a cyclotomic extension of degree divisible by p. No class upper or original owner exclusion.

Let F large positive integer, s=±1, actual prime p≥5, exact h=v_p(F+s)≥2. Set T=F+2s, ε=(T+√(T²−4))/2, K=Q(ε), r=3 for s=−1 and r=6 for s=+1, and η=ε^(2r). As before K unramified at p, ε reduces to root of exact order r, η≡1 mod p^h at all places over p. It also reduces to ONE at every place of K above F,F+s,F+4s (trace of ε is 2s,s,−2s respectively; order divides 2 or r even in bad small residue characteristics). Fix ANY e with 1≤e≤h−1 and put C_e=K(ζ_(p^e)), cyclotomic degree φ(p^e) over K since K unramified at p. For 3-power d let
    W_(d,e)=∏_(a∈(Z/p^e)^×) [(1−ζ_(p^e)^a η^d)/(1−ζ_(p^e)^a)]^(e_a),
    e_a = least positive inverse of a mod p^e.
For each index j≥1 set
    Z_(j,e)=W_(3^j,e)^(3^j) / W_(3^(j−1),e)^(3^(j−1)).

**Theorem.** For any A≥1, the joint p^e-Kummer extension M_e=C_e(Z_(1,e)^(1/p^e),...,Z_(A,e)^(1/p^e)) has group (Z/p^e)^A over C_e. The nontrivial ramification of its j-th coordinate away from p is confined to the exact residue-order bank ord_q(η)=p^e 3^j; at least one rational prime in each such bank has full tame degree p^e ramification in that coordinate. There is a common cyclotomic complement to the translation group in Gal(M_e/K), equal to all decomposition groups over p. Quotient by this complement gives an abelian ray extension of K of full group (Z/p^e)^A, with p and all actual source/shift/companion places split, and disjoint tame conductor banks of exponent at most one. In particular no prime-to-p degree assumption on C_e/K is needed. This remains a growing-conductor ray construction, not ordinary class rank or squareowner absence.

## 1. Exact fresh primitive order p^e 3^j, non-p-multiple valuation

Apply the paired non-pth spacing theorem to ε'=ε^(p^(e−1)), its integral quadratic trace T'=D_(p^(e−1))(T). The positive embedding is large; at p residue trace T'≡s because p coprime r and p^(e−1)≡±1 mod r. For the pair J=3^(j+1) or 2·3^(j+1), g=3^j, the normalized Φ_(Jp)(ε') is p-unit and at least one of the two factors is not a rational integer pth power by the elementary adjacent-root distance <1. Select a rational q≠p of valuation not divisible p in that factor. As p∤J,
    Φ_(Jp)(ε^(p^(e−1)))=Φ_(Jp^e)(ε)
exactly (all roots on either side have order J p^e, or use cyclotomic factorization). As in previous proof q∤6p, quadratic residue-degree argument excludes 2,3, and ε residue order exactly J p^e at q. K is unramified there (otherwise conjugation trivial would make order≤2). Its valuation of the cyclotomic factor equals the non-p-multiple rational normalized valuation. Then η=ε^(2r) has EXACT order p^e 3^j in residue fields at q in BOTH possible J cases and both s. Again
    v_Q(Φ_(p^e3^j)(η))=v_Q(Φ_(Jp^e)(ε))
by exact residue-order factorization of ε^(2r p^e 3^j)−1 and q∤2rp. Cyclotomic passage to C_e is unramified at q. Thus every j has at least one desired q with valuation prime to p.

## 2. Möbius isolation modulo p^e and full global degree

At any place Q of C_e away from p where a numerator of W_(d,e) vanishes, η^d has exact residue order p^e; therefore η has order p^e m with m|d=3^a. If q=2,3 no such order is possible in K residue fields (orders divide 3 or8), so these q never contribute. For other q away from p, d is a q-unit. Choose a_0 unit modulo p^e with η^m≡ζ_(p^e)^(-a_0) at Q. At d divisible by m the unique vanishing index is a≡a_0(d/m) mod p^e, and the numerator valuation is precisely v_Q(Φ_(p^e m)(η)) by separable cyclotomic factorization, independent of d. Therefore
    d v_Q(W_(d,e)) ≡ m a_0^(-1) v_Q(Φ_(p^e m)(η)) (mod p^e)
for m|d and zero otherwise. The adjacent weighted 3-power difference defining Z_(j,e) cancels precisely when m|3^(j−1), is zero when m∤3^j, and isolates exactly m=3^j. The selected Q from §1 has valuation prime to p modulo p^e in THIS coordinate and zero modulo p^e in every other coordinate. Consequently any coefficient vector yielding a p^e-th power relation must have every coefficient divisible by p^e (test at its own Q). This proves full joint Kummer degree (p^e)^A directly; no extension-of-mod-p-independence assumption required. Each selected Q has full tame order p^e in its coordinate.

## 3. Deep local roots

Write c_(d,a)=(1−ζ^a η^d)/(1−ζ^a), ζ=ζ_(p^e). At p, v_p(1−ζ^a)=1/(p^(e−1)(p−1))=ρ for all unit a, with normalization v_p(p)=1. The deviations c_(d,a)−1 have valuation ≥h−ρ because η≡1 modp^h. This exceeds the convergence/inverse radius 1/(p−1) of p-adic logarithm and exponential. Each product Z_(j,e) lies in the same principal depth bound (arbitrary integer powers preserve it). Dividing log Z by p^e leaves valuation ≥ h−e−ρ ≥1−ρ>1/(p−1), since p≥5. Thus each Z has the distinguished deep local p^e-th root
    w_j^loc=exp(log Z_(j,e)/p^e).
In particular the whole relative extension splits at every p-place of C_e.

## 4. The common section and descent through the wild cyclotomic quotient

For each b∈(Z/p^e)^× choose an integer representative and write σ_b for its action on ζ, fixing K. Because e_(a/b)≡b e_a (mod p^e), permutation of normalized factors gives the EXACT global equation
    σ_b(W_(d,e))= W_(d,e)^b · Q_(d,b)^(p^e),
where Q_(d,b) is a product of the same c_(d,a) to integer powers (the exponent differences divided by p^e). For the quotients Z the same identity holds with Q_(j,b) the corresponding integer-power product of normalized factors. Likewise quadratic conjugation of K sends each normalized factor to η^(−d) times the factor with −a; total exponent sum Σe_a≡0 modp^e (pair a with −a), so τ sends W,Z to their inverses modulo p^e-th powers. Thus radical character is ω_e χ_K and translation character χ_K; in particular action on translations over K's cyclotomic quotient is trivial. This also follows directly from the explicit lift below.

At a chosen p-place of C_e, use the embedding of M_e into the local C_e completion determined by mapping each chosen global root w_j=Z_j^(1/p^e) to the distinguished analytic root w_j^loc. Such embedding exists since the joint Kummer degree is full and all radicals split locally. The local group Gal(C_(e,v)/K_w) is the WHOLE (Z/p^e)^× because K_w unramified over Q_p and the cyclotomic extension totally ramified. For its automorphism σ_b, all normalized c factors and Q_(j,b) lie in the deep principal unit domain. Hence continuity of log/exp and exact global product relation give
    σ_b(w_j^loc) = exp(σ_b(log Z_j)/p^e)
                 = (w_j^loc)^b Q_(j,b).
Consequently the corresponding global lift is the automorphism
    widetilde σ_b|C_e=σ_b,      widetilde σ_b(w_j)=w_j^b Q_(j,b).
These equations determine the lift uniquely because M_e generated by the roots and C_e; they are INDEPENDENT of the chosen p-place. Applying local automorphisms at any p-place with the corresponding distinguished-root embedding yields the same global lifts. This identifies one common subgroup H={widetilde σ_b}, projecting isomorphically to Gal(C_e/K), equal to the decomposition (and inertia) groups at every p-place. The subgroup property follows already from its identification with the local cyclotomic Galois group at any p-place, not from an assumed global complement theorem.

For any translation w_j→ζ^(t_j) w_j, the formula shows it commutes with each lift: both compositions act by ζ^(b t_j) times w_j^b Q_(j,b). Thus H is central; Gal(M_e/K)= translations × H of exact product size. This also proves Galois directly (the exact lift exists by the local argument; all translations already global). Quotient by H (fixed field M_e^H) gives full abelian (Z/p^e)^A extension of K. Its p-places split because their whole decomposition was H. Unlike the earlier e=1 argument, no coprime complement or Schur–Zassenhaus hypothesis is invoked.

At each actual-bank place of K away from p, all c_(d,a) reduce to 1 in the cyclotomic completion, because η has residue one and ζ^a≠1 in that residue characteristic. Thus Z has unique p^e-th root congruent 1 by Hensel. The same exact transformation formula yields σ_b(w_j^loc)= (w_j^loc)^b Q_(j,b) for any element of local cyclotomic Galois subgroup, since both sides are roots reducing to one and Q factors do so as well. Hence this decomposition subgroup also lies in SAME H. All stated bank places split after quotient, even if cyclotomic decomposition group has nontrivial p-part.

Finally away from p the cyclotomic extension C_e/K is unramified. Therefore inertia in M_e/K lies in the translation group, and survives injectively in the quotient by H. At the exact-order fresh places it has full degree p^e in the isolated coordinate (valuation prime to p) and is trivial in the other isolated coordinates (their valuations divisible p^e, unit Kummer unramified at q≠p). At other odd places with all such valuations divisible p^e it is trivial; q=2,3 already excluded. All nontrivial ramification is tame of conductor exponent one, because residue characteristic differs from p. The extension is totally real as any odd-degree Galois extension of real K. This proves full exact-depth isolated ray construction.

No assertion that conductor growth is bounded or contradicts class upper. Each independent line has unavoidable new tame support, and this cannot by itself prove fixed-shift squarefree infinitude.
## 5. Disjointness across all actual depth levels

The descended degree-p^e line for each pair (e,j), 1≤e≤h−1 and j≥1, is ramified only at the exact residue-order bank ord_q(η)=p^e3^j. These banks are pairwise disjoint for DIFFERENT pairs, including different e. Moreover each line has a selected place with full tame inertia of order p^e, at which all other chosen lines are unramified. For any finite selection of j, take the compositum over K of all these descended cyclic lines across EVERY e≤h−1. Its Galois group injects into the product of their Galois groups by restriction. At a selected fresh place for one coordinate, inertia of the compositum maps surjectively onto that coordinate's full inertia (local inertia restriction onto a Galois subextension), and trivially onto every other coordinate's inertia because those subextensions unramified there. Thus the injected subgroup contains each full coordinate subgroup, so equals the entire product. In particular for j=1,...,A the relative group is exactly
    ∏_(e=1)^(h−1) (Z/p^e Z)^A.
All actual bank and p places split in all lines and hence in the full compositum; the tame conductors retain their disjoint order banks. This cross-depth independence is stronger than merely a compatible tower (indeed these are disjointly ramified lines, not the same cyclic tower). It remains a ray construction with growing actual conductor, not an ordinary class bound.

## 6. Exact global logarithmic depth balance in every isolated 3-power ray bank

Follow-up to the all-depth small quadratic isolation theorem. This strengthens the original p² fresh-factor balance to the full actual h and e, with an exact (not only lower) doubled depth of the normalized cyclotomic integer. It does not contradict the original owner.

Let F,s,p,h,T,ε,r,η=ε^(2r) be as in the preceding theorem, h=v_p(F+s)≥2, p≥5, and 1≤e≤h−1. For each j≥1 put g=3^(j−1), m=3^j and the positive integral normalized trace
    N = η^(−g p^(e−1)(p−1)) Φ_(p^e m)(η)
      = (η^(g p^e)+η^(−g p^e)+1)/(η^(g p^(e−1))+η^(−g p^(e−1))+1).
This identity comes from the prime-power cyclotomic quotient of Φ_(3^j). The symmetric Laurent polynomial has integral trace coefficients; thus N is a rational integer. As ln η at the actual p-place has exact valuation h, the normalized value satisfies
    v_p(N−1) = 2h+2e−2.
All rational q|N have exact η residue order p^e 3^j, hence q≡σ_q mod p^e3^j for some σ_q=±1 (same sign as split/inert in K) and q≠2,3,p. Indeed q≠p by N≡1 modp below, q≠2,3 because even reduced prime-to-q cyclotomic order still divisible by p≥5 and impossible in residue degree≤2. Other q do not divide cyclotomic index, so exact order. The earlier paired non-pth proof guarantees at least one q with v_q(N) prime to p in each such bank.

Proof of exact depth: trace identity ε+ε^-1=s+(F+s), derivative at its primitive root ζ_r nonzero p-unit; Hensel gives v_p(ε−ζ_r)=h exactly. Taking prime-to-p power 2r gives v_p(η−1)=v_p(log η)=h exactly. Write u=g p^(e−1) log η, v_p(u)=h+e−1≥2. Then in the unramified/split completion
    N = [3+p²u²+Σ_(k≥2) 2(pu)^(2k)/(2k)!] /
        [3+u²+Σ_(k≥2) 2u^(2k)/(2k)!].
All terms beyond u² have larger valuation than 2v_p(u), by Legendre factorial bound and v_p(u)≥2. The numerator minus denominator has leading (p²−1)u² with unit coefficient, and denominator a unit3 (p≥5), proving exact depth.

Now since σ_q q≡1 modp^e, and the product of signs in N's rational factorization is +1 (N≡1 modp), take logarithms to obtain the EXACT global relation
    v_p( Σ_(q|N) v_q(N) log_p(σ_q q) ) = 2h+2e−2.
In particular if q0 is the unique prime in this factor bank whose valuation is prime to p and all other exponents are divisible by p^u for some integer u≥1, the other terms have valuations ≥u+e. Therefore
    v_p(q0−σ_q0) ≥ min(u+e, 2h+2e−2).
If u+e>2h+2e−2, equality in the latter bound is forced. In the natural situation where q0 is the only ramification prime of the isolated p^e ray (all other exponents divisible p^e) and v_q0(N) coprime to p, this yields q0≡±1 mod p^(2e) in addition to 3^j-order congruence. More generally at least one term has v_p(v_q(N))+v_p(q−σ_q)≤2h+2e−2; not every prime can lie at an arbitrarily deep residue-order congruence together with highly divisible exponent.

This is an exact actual global integer relation, consistent with the local requirement that the degree-p^e tame ray character annihilate η of residue order p^e·3^j. It does not rule out a single prime with enough congruence depth or multiple balancing primes; available q-height bounds in these very large trace integers are much too weak for a contradiction. No original square-owner absence.

## 7. Arbitrary real quadratic primary units and arbitrary integer contacts

The construction is not specific to the normalized factorial trace. Let K be any real quadratic field, let ε>1 be an integral norm-one unit, and let p≥5 be unramified in K. Let r be its exact order in the residue field at a place over p. The norm-one condition makes r the same at both split places, and r divides p−1 in the split case and p+1 in the inert case. Set η=ε^(2r), and assume h=v_p(η−1)≥2 (normalized at each p-place; conjugation preserves the valuation). Then §§2–6 hold for **every j≥2**, every 1≤e≤h−1, and every finite selection of these pairs, with the bank of split places replaced by all finite places of K at which η reduces to one. In particular the joint order-isolated ray extensions of K have product group ∏_(e=1)^(h−1)(Z/p^e)^A for A selected distinct j's, and N has exact logarithmic balance 2h+2e−2 at each pair.

Only the choice of a fresh supporting prime in §1 needs modification. Set a=v_3(2r)+j−1, g=3^a, and J=3^(a+1) or 2·3^(a+1). As j≥2, a≥1 and J≥9. Apply the paired normalized cyclotomic non-pth-power spacing argument to ε'=ε^(p^(e−1)): its residue order at p is still r, which is not J since v_3(J)>v_3(r). Thus both normalized factors Φ_(Jp)(ε') are p-units, and at least one is not an integer pth power. Indeed the spacing proof applies since ε≥(3+√5)/2, so ε'^g>4. Select a rational prime q with valuation prime to p in that factor. The cyclotomic identity identifies it with the normalized Φ_(Jp^e)(ε), q≠p; q≠2,3 by the residue-degree-two order bound, even after stripping the factors 2 or 3 from the index. So the order of ε at q is precisely Jp^e, q is unramified in K, and norm one gives q≥Jp^e−1>2r. Consequently q does not divide 2r, and the order of η is exactly p^e3^j under either choice of J. The cyclotomic lifting-of-valuations argument of §1 gives the desired non-p-multiple valuation of Φ_(p^e3^j)(η) at q. The rest of the proof, including the common cyclotomic complement, does not depend on the trace form. The exact depth in §6 now follows directly from the assumed h rather than a trace Hensel calculation.

For a concrete application, let M be any sufficiently large positive integer with p^h exactly dividing M, h≥2, p≥5. Choose b∈{−1,0,1}, T=M+b, K=Q(√(T²−4)), ε=(T+√(T²−4))/2. The discriminant T²−4 is a p-unit, the residue order r is respectively 3,4,6, and v_p(ε^(2r)−1)=h by the simple-root Hensel calculation of §6 (the trace derivative at the root is a unit). All places dividing M have ε of order dividing r (including the small residue characteristics), hence split in the descended rays; all places dividing T−2 or T+2 also split, since ε reduces to ±1 there. This applies directly to positive shifted integers M=a^n+c, including any signed fixed nonzero c, without a divisibility or smoothness normalization. It gives growing tame ray support in an actual quadratic field but no bound on the number of original owners, and no ordinary class-rank assertion.
