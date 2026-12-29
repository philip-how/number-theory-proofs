# Exact owner-erasing reciprocal gcd of a true +3 singleton

AI-assisted partial theorem, 29 December 2026. This gives a sharp arithmetic compatibility constraint on a genuine singleton of the fixed +3 shift, including arbitrarily large ordinary or base-Wieferich owners. It extends the [full reciprocal bank transfer](dyadic-plus3-full-reciprocal-bank-quotient.md) by deliberately erasing the repeated owner's square contact, and identifies exactly how many actual ordinary cofactor factors can simultaneously be retained. It does not assert a squarefree whole reciprocal row, because new factors can repeat. No squarefree-infinitude or general singleton exclusion is claimed.

## 1. Setup and exact answer

Fix a=2 or4, a prime r>a+3, and a genuine true singleton
    A=a^r+3=p² ∏_{q∈C} q,
where C is a set of distinct rational primes different from p, and every factor is >3. Thus h_p=2 and every q∈C has h_q=1. For every factor l of A write d_l=ord_l(a). No factor equals r, since A≡a+3 modr. For odd prime t put B_t=3^t+a.

We consider the maximum possible **squarefree gcd(A,B_t)** over odd primes t satisfying gcd(A,B_t) squarefree. Equivalently, require the designated p not to divide B_t to depth≥2. Every maximum below is attained on an explicit reduced infinite prime progression of t, and the retained cofactor primes can in fact all be imposed at exact depth one in B_t, not merely in the gcd.

Case I: r|d_p. Then p is absent from every odd reciprocal row. The answer is simply
    G_max=∏_{q∈C, r∤d_q} q,                              (1)
by full-bank transfer (all these q exact once). No assumption about ordinariness of p.

Case II: r∤d_p. Define, over the maximal prime powers ℓ^j∥d_p with ℓ^j>2,
    G_abs= max_{ℓ^j∥d_p, ℓ^j>2} ∏_{q∈C, r∤d_q, ℓ^j∤d_q} q.    (2)
This is exactly the maximum gcd when p is absent from B_t. The set of prime powers in (2) is nonempty: an actual p>3 in this row cannot have d_p=1 or2, since a^r≡1 or−1 would make p divide4 or2.

If p is ordinary to base a, define additionally
    G_one=p ∏_{q∈C, r∤d_q, p∤d_q} q.                    (3)
This is exactly the maximum gcd when p divides B_t **to depth one**. Then the requested squarefree maximum in Case II is max(G_abs,G_one).

If p is base-a Wieferich, no reciprocal tame contact at p can have depth one, because the actual depth-two contact forces p also base3 Wieferich. Hence in this case the requested squarefree maximum is G_abs alone.

Every expression refers only to true factor primes of the original row and their tame orders. It has no prime-height restriction. In particular, in the ordinary Case II the original repeated p² can always be downgraded to exact once, while only forfeiting the unavoidable r-divisible tame-order bank and those companions q whose tame orders contain p (hence q≡1 modp). If p is greater than all original other factor primes, the latter forfeiture is empty. In the nonordinary Case II the exact obstruction to erasing p while retaining all r-nondivisible cofactor factors is whether every maximal prime power ℓ^j>2 of d_p occurs in at least one of their tame orders.

## 2. Basic reciprocal contact rules

For any original prime l|A, −3≡a^r modl. At an odd reciprocal exponent t, we have 3^t+a=0 modl exactly when a^r raised to t equals a modl, i.e.
    l|B_t   iff   d_l | rt−1.                            (4)
Thus l with r|d_l is always absent. When h=v_l(A) and rt≡1 mod ord_{l^{h+1}}(a), l∤t, the exact transfer v_l(B_t)=h follows from LTE:
    v_l((-3)^t−a^{rt})=h+v_l(t)=h,
and a^{rt}≡a modl^{h+1}. This proves the asserted exact-one attainment in Case I by choosing a single reduced inverse progression modulo the lcm of all applicable orders and the prime factors themselves, then Dirichlet.

At p, since we have the original contact modulo p², the same equivalence (4) holds modulo p² when d_p is replaced by D_p=ord_{p²}(a):
    p²|B_t  iff  D_p|rt−1.                               (5)
If p is ordinary, D_p=p d_p. Therefore, once p is retained tamely (d_p|rt−1), the reciprocal depth is exactly one if and only if p∤rt−1. If instead p is base-a Wieferich, D_p=d_p and every tame reciprocal contact already has depth at least two; the depth-one alternative is impossible. Independently, p base-a Wieferich at actual h_p=2 forces base3 Wieferich since a^{r(p−1)}≡(-3)^{p−1}≡1 modp². These facts use actual p²|A, not a guessed owner congruence.

## 3. Optimal depth-one downgrade of an ordinary owner

Assume Case II and a ordinary p. To retain p exactly once, (4)–(5) force rt≡1 mod d_p but rt≠1 modp. Any original q with r∤d_q but p|d_q is then absent by (4). All r-divisible-order factors are absent anyway. This gives the upper bound (3) for the gcd.

Attainment: impose t inverse to r modulo d_p, and modulo ord_{q²}(a) for every q in the product (3). These orders are prime to r and p (d_q excludes both, and lifting multiplies by q≠r,p). Include each such q in the inverse modulus too so q∤t; include parity (r odd). Then choose t modulo p to be nonzero and NOT r^{-1} modp, compatible by CRT since none of the other moduli contains p. This gives a reduced progression (p>3 suffices for an alternative nonzero residue). Dirichlet supplies large prime t. By the exact transfer rule every eligible q has reciprocal depth one, and by (5) p has reciprocal depth one as well. All excluded factors are absent, proving exact maximum.

In particular this erases the owner's square contact without replacing it by another inherited square contact. The sacrificed r-nondivisible companions are precisely those whose tame period forces the owner's p-adic lift digit (p|d_q). Even when the original owner p is arbitrarily large and high-rank, this statement is exact; p>r is not required, only distinctness from r, automatic here.

## 4. Optimal complete erasure of an owner

Assume Case II with arbitrary base-a ordinariness. To erase p entirely, (4) forces d_p∤rt−1, so some maximal prime power ℓ^j∥d_p does not divide rt−1. Since r,t are odd, 2 divides rt−1, so this violated prime power must exceed 2. Every original q having ℓ^j|d_q is consequently absent, along with all r-divisible-order factors. This proves the upper bound (2).

We show each product in (2) attainable. Fix its ℓ^j. We have ℓ≠r, since r∤d_p. Require rt≡1 mod ℓ^{j−1}, but rt not≡1 mod ℓ^j, with t a unit modℓ. If ℓ=2 then j≥2 and choose the other odd lift of the inverse modulo 2^{j−1}; if ℓ odd and j≥2 choose a different lift of the inverse modulo ℓ^{j−1}; if ℓ odd and j=1 choose a nonzero residue not equal to the inverse (there are at least two units). These choices can be made compatible with parity (no imposed mod4 class when ℓ=2,j=2).

For all eligible original cofactor primes q in the product (2), impose t inverse to r modulo ord_{q²}(a), and q∤t (for example inverse modulo q too) so that exact-one transfer holds. All orders are prime to r. They have ℓ-primary depth at most j−1 because ℓ^j∤d_q, and lifting from q to q² can add at most one q-factor. There is exactly one potential exception to this compatibility: q=ℓ and j=1 irrespective of whether a is ordinary at this q (including its modulus q to ensure q∤t would also conflict). Handle that one q separately: it is >3, since original cofactor primes are >3. Impose only t inverse to r modulo d_q (prime to q), hence q is retained tamely by (4). On this tame reciprocal contact class, at most one t residue modulo q yields depth≥2 if 3 is ordinary at q, since ord_{q²}(3)=q ord_q(3). If 3 is Wieferich at q, no such square lift is possible: a^r+3 exact depth1 implies a is ordinary at q, and any reciprocal tame contact then has fixed depth1 by comparing the (q−1)th power digits (one has depth1, the other ≥2). Thus in either case there is at most one bad square-lift value among t modq. Choose t nonzero modq, not r^{-1} modq to ensure p erasure, and also avoid that one possible square lift. This is possible since q≥5 has at least four nonzero residues. No other eligible modulus contains q to full depth j=1: q≠l and q∤d_l for every other eligible l by the definition of the product.

All congruences now form a nonempty reduced CRT progression: required ℓ-primary inverse portions elsewhere are no deeper than ℓ^{j−1}, all other specified values are inverse r in their moduli, and the altered ℓ residue is a unit deliberately different only above that depth. Dirichlet supplies arbitrarily large odd prime t. For every eligible q the exact transfer rule or the exceptional-q construction gives depth one. All ineligible q and p are absent by (4). This proves attainment for each term in (2), hence the exact maximum.

## 5. Scope and high-rank interpretation

These are sharp deterministic constraints on prime-index reciprocal compatibility of a true singleton, not estimates on generic valuations. The exact obstruction to preserving the entire r-nondivisible cofactor while erasing a common-W owner is whether its tame order has any private maximal prime-power component above 2. For an ordinary owner its one extra wild period prime p gives the additional depth-one downgrade route (3); that route works without losing any r-nondivisible cofactor factor whenever no such factor q has p|d_q. In particular a high ordinary owner larger than all its companions can be cleanly downgraded, and if no original factor is r-divisible order then the entire original radical occurs exact once in the reciprocal row. Conversely the listed losses are mandatory, not artefacts of a chosen sufficient progression.

Nothing prevents the reciprocal row from having a new repeated prime outside the original support. The theorem is not a squarefree-infinitude result, but does give exact conditions for removing an actual high-period designated repeated owner while preserving a maximal actual squarefree inherited divisor.

## 6. Free wild source at the erased owner in the maximal depth-one transfer

In ordinary Case II, the maximal depth-one downgrade (3) can also impose a nontrivial p-primary reverse source on the **genuinely fresh reciprocal prime bank**. This source has p−2 attainable values, with all inherited factors and their depths unchanged. In particular at least one such prime progression has nonzero source, independently of the original lost bank's arithmetic. This is stronger than just deleting the owner's inherited square, but still allows new repeated prime factors outside the original support.

Fix orientations as in [the full-bank norm quotient proof](dyadic-plus3-full-reciprocal-bank-quotient.md) and write Q_p(u)=(u^(p−1)−1)/p modp for rational p-local units. Let
    C_keep = {q∈C: r∤d_q, p∤d_q},
    C_lost = C \ C_keep,
    d=ord_p(2),       λ=(2^d−1)/p modp ≠0.
The last nonzero assertion follows from base-a ordinariness (equivalent to base2 ordinariness for a=4) and d|(p−1). As abovementioned, r∤d here. Enhance the reduced inverse progression used in §3 by imposing rt≡1 modulo 2d and modulo twice ord_{q²}(2) for every q∈C_keep, as well as q∤t and parity. These moduli are still prime to r and p, because their tame orders divide 2d_q and the only possible wild prime factor of a lifted q-order is q itself. Then choose t modp to be any nonzero value different from r^{-1} modp, not just one fixed such value. Every one gives infinite prime t by CRT and Dirichlet, every q in C_keep remains exact once with the transferred orientation, p is exact once with its matched tame orientation, and every q in C_lost is absent. The same maximal gcd (3) holds on all these progressions. Put
    u=(rt−1)/(2d) modp.
This runs through exactly p−2 distinct values as the allowed t modp varies, since r and 2d are p-units.

### Even original n=2r, a=4

In E=Q(s), s=√−3, put η=2^r+s, ξ=2+(-1)^k3^k s, k=(t−1)/2, as in that full-bank proof. Set δ=ξ/η. Let π_p be the actual oriented prime generator of p in η. The ideal of δ has valuation −1 at that oriented prime (original depth2, reciprocal depth1), zero at C_keep, negative one at C_lost, and positive valuations at the fresh factors of B_t, those outside the rational support of A. It has no 2,3 support. Thus multiplication by π_p removes its remaining owner denominator. For chosen oriented primary generators γ_q of the fresh/lost primes,
    δ π_p = unit · ∏_{fresh q} γ_q^{v_q(B_t)}
                       · ∏_{q∈C_lost}γ_q^(−1).
The sign unit does not affect any Fermat quotient. Every conjugate factor is a unit at π_p; use this completion O_E/mathfrak p²≈Z/p². The original depth-two contact gives s≡−2^r and 3≡−4^r modp². Consequently
    barξ≡2+2^{rt}≡4(1+p uλ),    barη≡2^{r+1},
    barδ≡2^{1−r}(1+p uλ)                     modp².
Here 2^{rt−1}=(2^d)^{2u}≡1+2p uλ modp² (using the integer representative of u). Since Q_p(1+p z)=−z,
    ∑_{fresh q} v_q(B_t) Q_p(barγ_q)
       = Q_p(barπ_p)+(1−r)Q_p(2)
                         +∑_{q∈C_lost}Q_p(barγ_q)−uλ.       (6)
Every term other than u is fixed by the original row and orientations, independent of the chosen t class.

### Odd original n=r, a=2

In E=Q(s), s=√−6, put η=2^((r+1)/2)+s, ξ=3^((t+1)/2)+εs, ε=(-1)^((t+1)/2), and δ=s ξ/(3η). The ramified 2,3 ideals cancel as in the full-bank quotient proof, and the same matched valuation rule applies: p now has valuation −1 in δ at its oriented prime, C_keep has zero, C_lost negative one and fresh primes positive. Choose γ_q generating the squared oriented prime ideals (class number two), including γ_p. Then δ² γ_p has factorization, up to ±1, as the product of fresh γ_q to their reciprocal exponents divided by the lost γ_q. At the actual p orientation, let y=2^((r+1)/2). The original depth-two congruences give
    3^((t+1)/2) ≡ ε y(1+p uλ), 
    barξ≡ε y(2+p uλ),  barη≡2y         modp².
Indeed 3≡−2^r and 2^((rt−1)/2)=(2^d)^u≡1+p uλ. Therefore
    barδ² ≡ (−2/3)(1+p uλ)  modp².
Using the actual Q_p(3)=r Q_p(2) from 2^r≡−3 modp², we obtain exactly
    ∑_{fresh q} v_q(B_t) Q_p(barγ_q)
       = Q_p(barγ_p)+(1−r)Q_p(2)
                         +∑_{q∈C_lost}Q_p(barγ_q)−uλ.       (7)
This has identical variable coefficient and fixed terms to the even formula, with the owner squared-ideal generator as required by class number two.

Equations (6)–(7) show the fresh reciprocal bank's wild character takes p−2 distinct values, because λ≠0 and u ranges p−2 distinct residues. In particular at most one progression among the p−2 downgrade choices has zero fresh aggregate. Since p>3, there exist choices with nonzero value; on each such prime progression, some genuinely fresh factor q (not dividing the original A) has v_q(B_t) not divisible by p and conjugate generator γ_q of full p-primary order modulo the erased owner's π_p². This explicitly forces a fresh p-wild witness while p itself is now an exact-once ordinary factor of the reciprocal row, even if the original lost bank has arbitrary wild source. The fresh witness is not asserted exact once, since the reciprocal row may have new square owners.

In the even family there is also a complementary cubic identity: the original primary cubic total is −1 and the reciprocal total is zero as in the earlier full-bank proof. The original p contributes 2 c_p but now contributes c_p, so the new fresh bank has cubic aggregate 1+c_p+∑_{q∈C_lost}c_q modulo3. This is independent of the p-adic downgrade digit, and if nonzero forces a fresh factor noncubic in both 2 and3 (t prime>3) with depth not divisible by3. No generic full-row squarefree conclusion follows from either character.

### Simultaneous fresh odd-depth Legendre companion

Under the additional natural conditions p>r and ((a+3)/r)=-1, the same choice can force a fresh prime of odd multiplicity in the reciprocal row at the same time as nonzero fresh p-wild source. Retain inverse congruences modulo 4(a+3) and modulo each q∈C_keep as in §1, which are compatible with all constraints (p>r>a+3). This fixes t≡r mod4 and ((a+3)/t)=((a+3)/r)=-1. Also (q/t)=(q/r) on the retained cofactor bank by quadratic reciprocity.

The retained divisor p∏_{q∈C_keep}q is a t-unit for sufficiently large prime t. Its Legendre sign at t can be made +1 by choosing
    (p/t)=∏_{q∈C_keep}(q/r).
For our fixed t mod4, reciprocity translates this to one prescribed quadratic sign of t modulo p. Among the p−2 allowed nonzero residues other than r^{-1}, at least (p−3)/2 give that sign. As p>r>a+3, there are at least two such choices. By (6)–(7) at most one of them has zero fresh wild aggregate; choose any other, preserving all inverse constraints and the maximal downgrade.

Now B_t≡a+3 modt has Legendre sign −1. Its retained exact-once divisor has sign +1, all lost factors absent, so the genuinely fresh factor quotient has sign −1. It contains an actual fresh q' at odd depth with (q'/t)=-1. If the reciprocal row is itself a true singleton, this q' is exact once, distinct from its new repeated owner. It is also a transferable reciprocal companion back to the original family: t∤q'−1 and q'≠t, so the same inverse/LTE construction applied to the swapped bases preserves its exact depth on infinitely many prime-index original rows. The forced fresh p-wild factor and the forced fresh Legendre factor need not coincide. The conclusion is conditional only on the original actual true singleton and stated Legendre prime-index class; no presumption is made that the chosen reciprocal row has just one square owner.
