# A squared-logarithm quantitative improvement to cross-base recurring-prime reciprocity

*AI-assisted proof note. This strengthens only the quantitative reciprocal bank in the unconditional [cross-base unbounded-depth reciprocity theorem](cross-base-unbounded-prime-depth-reciprocity.md), using the [aggregate native-depth rank-two inventory](dyadic-eventual-powerfree-unconditional-high-order-height-matching.md). It does not resolve the possibility that the original fixed family has no recurring square or whether it has infinitely many squarefree terms.*

Fix positive integers a,b≥2 and ε∈{−1,+1}. For odd p∤ab write d_a(p)=ord_p(a), s_a(p)=v_p(a^{p−1}−1), and similarly d_b,s_b. Suppose only finitely many odd primes U can divide a^n+εb to arbitrarily high powers (with a contact occurring at every depth, equivalently infinitely often at each depth). The prior cross-base theorem implies a,b are multiplicatively independent and supplies actual reciprocal contact primes p outside U with s_a(p)>s_b(p), each recurring in b^m+εa at every exact depth h≥s_b(p).

Let log_j denote iterated natural logarithm j times for large arguments, put

    Z(X) = log_2 X / log_4 X.

**Theorem.** Under the finite-U hypothesis there are, for every sufficiently large X, at least c_{a,b,U} Z(X)² distinct odd primes p≤X outside U with all the following:
- actual reciprocal contact in b^m+εa at every exact depth h≥s_b(p), with s_a(p)>s_b(p);
- both d_a(p) and d_b(p) at least a constant times Z(X)²;
- if the original family is eventually e-power-free for any fixed e≥2, the primes can additionally be chosen p≥c'_{a,b,e} Z(X)³ (in this case 1≤s_b(p)≤e−1; e=2 means they are ordinary to base b).

In addition, a growing bank of multiplicative-direction orders can be preserved simultaneously: for any fixed 0<η<1 and every nonzero pair of integers (i,j) of magnitude J=max(1,|i|,|j|)≤Z(X)^η, every selected prime may be required to satisfy

    ord_p(a^i b^j) ≫_{a,b,U,η} Z(X)^{3/2}/[J^{3/2}(1+log J)].

All constants may depend on any fixed compatible reciprocal progression selected as in §3 of the old theorem (the initial avoidance class is retained). This improves the earlier count ≫log_2 X log_3 X/log_5 X to ≫(log_2 X)²/(log_4 X)² and places nontrivial additional rank constraints on the actual primes. It is still a conditional direction behind the unconditional cross-base dichotomy, not a lower bound for the original family's own recurring-prime set.

## 1. Exact reciprocal contact factors in an avoidance class

We use the established finite-U avoidance construction in §7 of the old cross-base theorem. To record its exact input, write F_r=b a^r+ε and A=ab+ε. There is a fixed reduced class of prime r≡r_0 mod M, with the contribution C of the finite exceptional set U∪{2} stabilized exactly, such that

    V_r = ∏_{p odd, p∉U, p|F_r, r∤d_a(p)} p^{s_b(p)}

has every factor p a true reciprocal unbounded contact with s_a>s_b; the other nonexceptional primes of F_r are 1 modr. This follows by taking an odd inverse of −r modulo d_a for r∤d_a, which gives a reciprocal tame contact, and then lifting since s_b<s_a. The original native depth of each p is fixed at s_b: if s_b≥s_a, the original contact lifts to every depth, contrary to p∉U, and if s_b<s_a the unit derivative of the (p−1)-power map gives exact depth s_b on every original/inverse contact. The avoidance construction ensures

    C V_r ≡ A mod r,    C V_r≠A,

so for r>A, positivity gives C V_r≥A+r. This remains true after any fixed reduced refinement used for compatible reciprocal exponent conditions. In particular for all prime r∈(T/2,T] in this class,

    log V_r ≥ log r−O(1),                              (1.1)

and there are ≫T/log T such primes by the fixed-progression PNT. All factors of V_r are ≤b a^T+1. For these factors r∤d_a and r is prime, so b≡−εa^(−r) modulo p with gcd(r,d_a)=1; consequently the order of b is one of d_a/2, d_a, 2d_a (when integral), in any case at least d_a/2. Thus a high rank to base a here transfers to a high rank to base b.

## 2. Aggregate depth-weighted rank inventory and low-rank loss

For any cutoff W≥2 we have the aggregate bound

    ∑_{p in the reciprocal bank, d_a(p)≤W} s_b(p) log p ≪ W^{3/2}.       (2.1)

Indeed a,b lie in the prime-to-p torsion units mod p^{s_b}; their subgroup reduces injectively and has order≤2d_a(p), because b∈±<a> modp. The rectangle collision with indices up to ceil(sqrt(2W)) yields a nonzero short rational relation a^i b^j−1 with numerator divisible by p^{s_b}. Multiplying all these numerators gives logheight O(W^{3/2}) by multiplicative independence. This is exactly the aggregate lemma of the high-order matching note, stronger here than just its pointwise consequence s_b logp≪sqrt(d_a).

By (1.1) the sum of log V_r on the fixed-class prime block is at least c_0 T. If there are at least T^{1/2}/(log T)² distinct contributing primes with d_a>sqrt(T), they already exceed all required polylogarithmic count and rank lower bounds below (and prime-height lower since p>d_a). Otherwise discard all rows in the block with any such prime: since a tame class mod d_a hits at most sqrt(T)+1 integer rows through T, this removes O(T/(log T)²) rows. There remain ≫T/log T prime rows, with total log V_r≥c_0 T after reducing the fixed constant if necessary. All contributing p now have d=d_a(p)≤sqrt(T).

For r∤d the contact residue class is reduced, and Brun–Titchmarsh gives at most C T/[φ(d) log T] prime hits through T in that class, uniformly d≤sqrt(T) (d=1 uses the PNT upper bound). The additional fixed avoidance class only reduces the count. Thus using dyadic grouping in (2.1) and φ(d)≫d/loglog(3d), the total log contribution from d≤D is at most

    ≪ (T/log T) Σ_{p:d≤D} s_b log p/φ(d)
    ≪ (T/log T) sqrt(D) loglog(3D).                     (2.2)

This is an aggregate estimate, not a separate cost of one first hit per prime.

Put ℓ=log T, L=log_3 T=logloglog T. Choose a small fixed κ>0 and D=floor(κ ℓ²/L²). For large T we have loglog(3D)∼L, hence the right side of (2.2) is O(sqrtκ T). Choose κ so it is at most c_0T/4. Then at least a fixed positive multiple of T of the logmass must come from the actual primes with D<d≤sqrt(T). For each such prime the pointwise rank-two bound s_b log p≪sqrt(d) shows its individual logmass in the remaining prime rows is

    ≪ (T/ℓ) sqrt(d)/φ(d)
     ≪ (T/ℓ) loglog(3D)/sqrt(D)
     ≪ T L²/ℓ²,                                      (2.3)

because loglog(3d)/sqrt(d) is eventually decreasing. Therefore there are at least c_1 ℓ²/L² distinct actual reciprocal primes of rank d>D. This already proves the enhanced count and both base-rank bounds in the theorem.

## 3. Additional height and growing direction pruning

If the original sequence is eventually e-power-free, the stabilized depths of all these contact primes satisfy s_b≤e−1. For primes p≤Y among the high-rank remaining bank, sum s_b logp≤(e−1)ϑ(Y)=O_e(Y). By the same prime-hit estimate, now bounding 1/φ(d) by O(loglog(3D)/D), their total logmass in the prime block is at most

    ≪_e (T/ℓ) (L/D) Y.

Take Y=κ' (ℓ/L)³ with sufficiently small fixed κ' (depending on κ and the fixed parameters). This is O((κ'/κ)T), which can be at most c_0T/8. Remove these small primes. In the high-d alternative d>sqrt(T) at the start, the height bound was automatic. This proves the stated stronger cubic height floor in the bounded-depth case; under finite U alone no such strengthened height is claimed.

For the growing direction bank there is no need for bounded depth. For each dyadic J_0 covering the direction pairs up to J≤(ℓ/L)^η, set

    S_0 = floor(κ'' (ℓ/L)^{3/2}/[J_0^{3/2}(1+log J_0)]).

All these S_0 tend uniformly to infinity for fixed η<1 (cover the largest J by a dyadic J_0<2J). Form the product of the absolute nonzero numerators of (a^i b^j)^t−1 for 0<max(|i|,|j|)≤J_0 and 1≤t≤S_0. Its logheight is O(J_0³ S_0²) by multiplicative independence and direct height bounding. For any remaining high-rank p with directional order≤S_0, the same native torsion injectivity means p^{s_b(p)} divides one of these nonzero numerators. Thus the aggregate weight s_b log p of all forbidden-direction primes is bounded by summing these product logheights over dyadic J_0, at most

    O((κ'')² (ℓ/L)^3 Σ_{m≥0}(1+m log 2)^{−2})
      = O((κ'')² (ℓ/L)^3).

Multiplying by the maximal high-rank hit frequency O((T/ℓ)L/D) costs O((κ'')² T/κ), again made at most c_0T/8. This leaves a fixed positive fraction of the original large logmass, and (2.3) still bounds each individual prime. For each direction choose its least dyadic covering scale to obtain the stated order lower bound.

If the beginning high-rank bank d>sqrt(T) was already large, some such primes might have a forbidden direction, so additionally prune before that alternative by their weighted total native logmass. High d>sqrt T alone does not force all the required direction orders, so the large-bank alternative needs its own direct counting argument. Each forbidden-direction p divides at least one of the above numerator factors to depth s_b≥1, so their **number** is at most O((κ'')²(ℓ/L)^3), by the aggregate bound and logp≥log2. This is o(T^{1/2}/ℓ²). Hence if there are initially ≥T^{1/2}/ℓ² distinct high-rank reciprocal factors, discard all such forbidden-direction primes and retain still ≫T^{1/2}/ℓ² actual high-rank primes meeting the direction and (automatic) height bounds. Otherwise the original row-discard proof applies. This completes all alternatives without hypothesizing high rank implies high arbitrary direction rank.

Finally choose T=floor(c_2 log X) for a sufficiently small fixed c_2>0 so b a^T+1≤X. Then ℓ=log T=log_2 X+O(1) and L=log_3 T∼log_4 X. Thus ℓ/L∼Z(X), giving the exact stated iterated logarithm scales. All primes counted have the inherited reciprocal unbounded-contact property, not merely local solvability at a height-bounded test modulus. No numerical upper bound for the original unbounded contact set or for Wieferich primes is asserted.


## 4. Unconditional joint-bank strengthening

For multiplicatively independent a,b one may remove the finite-U premise if counting the union U∪W of the two actual unbounded-contact prime sets. The lower bound ≫Z(X)² and both base-rank floors and growing directional conditions still hold in a joint bank of actual primes p≤X, though the stronger cubic height claim for power-free original rows remains a statement of the previous finite-U theorem. The dependent-base case already has the stronger unconditional count ≫log X/loglog X in §8 of the old cross-base note and is not altered here.

For the independent case, take the universal avoidance class of §8 of that note. It exists with no assumption on U or W. Stabilizing the even valuation C, put

    V_r=∏_{p odd, p|F_r, p∈U∪W} p^{v_p(F_r)}.

Every p contributing is itself an unbounded contact of at least one of the two families, and all other odd factors of F_r are 1 modr, so C V_r≡A modr but C V_r≠A. Thus log V_r≥log r−O(1) in the fixed reduced prime class. The proof of this fact was fully given in the old §8, using an avoidance order d_a(p_0)>2 at some p_0|A or a valuation difference, with the alternative A|a²−1 impossible by independent bases. No finiteness of the unbounded contact sets is needed for this construction.

Let B count the distinct odd contributing primes at r∈(T/2,T] in the fixed class. If B≥sqrt(T)/ℓ², directly prune the primes with d_a≤D by the aggregate short-relation mass O(D^{3/2}), those with d_b≤D by the nonzero numerator product of b^t−1 for t≤D (logheight O(D²)), and those with any forbidden direction by the product mass O(Z_T³) from §3, where Z_T=ℓ/L. Each pruned prime contributes at least log2 to one such product's logmass. Their number is O(D²+Z_T³)=O(Z_T^4)=o(sqrt(T)/ℓ²), so the remaining bank has both base ranks larger than D and all desired direction ranks. This handles the large-bank alternative without presuming that high base-a rank implies high base-b rank.

Otherwise use exactly the row deletions of the old §8 (prune d_a>sqrt(T), the at-most-one nonreduced prime class hit per modulus d_a, any r=p, and the first lifted-layer crossing >sqrt(T)). There are only O(B(sqrt(T)+1))=O(T/ℓ²)=o(T/ℓ) deleted rows. For each retained bank prime let s=min(s_a,s_b) and d=d_a≤sqrt(T). If p∉U, its native weight at a tame hit is exactly s_b=s; if p∈U, its native depth is s=s_a and the remaining wild layers above it have periods d p^j≤sqrt(T) by the crossing deletion. All retained contact classes at those moduli are reduced (a nonreduced hit would be in the nonreduced base class or have r=p, both removed). By Brun–Titchmarsh and ∑_{j≥1}1/φ(p^j)=p/(p−1)²≪1, the resulting retained p-logmass is O(T s logp/[φ(d)ℓ]) in either case. This is exactly the old bound (12), with no sparsity hypothesis on U itself or a bound on its native depths.

The rank-two torsion product argument is valid for s=min(s_a,s_b), so the aggregate inventory ∑_{p:d≤W}s logp≪W^{3/2} holds for the entire joint bank, regardless of which recurrence set contains p. The low-rank logmass removal (2.2), high-rank bound (2.3), and directional pruning §3 therefore apply without change, using this native depth weight rather than s_b. As all retained r>T/2 and d≤sqrt(T), gcd(r,d)=1, and b≡−ε a^(−r) implies d_b≥d/2 on these retained rows, independent of its wild behavior. Consequently the high-rank contributors counted by the remaining mass supply ≫ℓ²/L² distinct actual U∪W primes with both base-rank lower bounds and the growing directional bank. Take T a fixed sufficiently small multiple of log X as before. All are actual unbounded-contact primes of at least one fixed family; no directional choice between the two is asserted.


## 5. An additional height floor without a bounded-native-depth premise

The reciprocal and unconditional joint banks of §§2–4 can also be required to have

    p ≫ Z(X)^2 (log_3 X)^{2/3},

where Z(X)=log_2 X/log_4 X as before. This is weaker than the cubic height floor of §3 under eventual fixed-depth power-freeness, but needs no bound on the native depth s_b (finite-U bank) or s=min(s_a,s_b) (unconditional joint bank). The proof only uses the established pointwise short-relation estimate and Chebyshev's prime-count bound.

In the small-bank alternatives let ℓ=log T, L=log_3 T, Z_T=ℓ/L and D=floor(κ Z_T²), after the low-rank and, in the joint case, high lifted-period pruning. Every remaining prime with d>D has retained hit-weight at most a constant times

    [T/(φ(d) ℓ)] s log p,

using s=s_b in the finite-U case, s=min(s_a,s_b) in the joint case. The pointwise short-relation estimate gives s log p≪sqrt(d)≤sqrt(p). Hence for any Y≥3, even without bounding s individually, the aggregate native weight of the primes p≤Y is at most

    ∑_{p≤Y} s log p ≪ sqrt(Y) π(Y) ≪ Y^{3/2}/log Y.

For d>D, the eventual decrease of loglog(3d)/d gives 1/φ(d)≪L/D. Thus the total retained logmass contribution from high-rank p≤Y is

    ≪ [T L/(ℓ D)] Y^{3/2}/log Y
     ≪ [T/(κ Z_T³)] Y^{3/2}/log Y.

Take Y=κ' Z_T²(log Z_T)^{2/3} with sufficiently small fixed κ'>0. Since log Y∼2 log Z_T, this contribution is O((κ')^{3/2}T/κ), a prescribed small fraction of the fixed positive mass c_0 T. One may choose its constant together with the low-rank, bounded-direction and (when relevant) stronger cubic-height removal constants, leaving a fixed positive fraction of logmass and the same count. The existing pointwise bound for each retained prime then gives all the earlier reciprocal or joint conclusions with this height floor imposed.

For the large-d alternative in the finite-U proof, p>d>sqrt(T) already implies this stricter floor. For the unconditional joint large-bank alternative, where cardinality rather than high d was the premise, simply discard all p≤Y (at most Y=polylog(T) candidates); this is negligible beside sqrt(T)/(log T)². The previously stated dual-rank and direction pruning also costs only polylog(T), so the large-bank case still supplies more than the required primes.

Finally Z_T∼Z(X), log Z_T∼log_3 X when T is a sufficiently small fixed multiple of log X. All of these bounds concern actual reciprocal or joint unbounded-contact primes, not hypothetical admissible residue patterns. They do not establish a prime-height bound for the first original square witness or either fixed-shift squarefree-infinitude case.
