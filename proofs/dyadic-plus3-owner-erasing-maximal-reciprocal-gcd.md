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
