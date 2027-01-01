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