# Exact homogeneous divisor-lattice, primitive-layer-size and radical-defect countermodels with opposite squarefree behavior

2 January 2027. AI-assisted structural limitation, NOT a solution to fixed-shift squarefree infinitude. These are abstract positive integer multiplier sequences Y_m^clean,Y_m^bad on odd m, not actual 2^m+1. They preserve the actual homogeneous plus-one divisor lattice, exact inherited-prime LTE, near-exact primitive layer sizes and even arbitrarily accurate uniform multiplicative size approximation to 2^m+1. Nevertheless one has infinitely many squarefree values and the other only finitely many. This singles out the missing genuine multiplicative-order identity, beyond size and valuation-lattice constraints.

**Theorem.** For every fixed integer D0≥3 there exist two such sequences with the following simultaneous properties:

1. Y_m=2^m+1 for every odd m≤D0, and uniformly all odd m,
   1≤Y_m/(2^m+1)≤exp(1/D0).
2. There are disjoint finite odd prime sets P_d for odd d, with each p∈P_d assigned positive native depth w_p, p≡1 mod 2d. Exactly
   v_p(Y_m)=0 if d∤m, and w_p+v_p(m) if d|m.
   Consequently gcd(Y_m,Y_n)=Y_gcd(m,n) and for odd t, every p|Y_m obeys v_p(Y_(mt))=v_p(Y_m)+v_p(t). There are no additional prime factors.
3. Each primitive rank layer F_d=prod_{p∈P_d}p^{w_p} and inherited cyclotomic correction G_d (defined below) satisfy
   F_d G_d=Φ_{2d}(2) for d≤D0, and
   Φ_{2d}(2)≤F_d G_d≤(1+d^{-2}) Φ_{2d}(2) for d>D0.
   In particular log F_d=φ(d)log2+O(log(2d)) for all large odd d, because G_d≤d.
4. Both have unconditional model radical defect log(Y_m/rad Y_m)=O_{D0}(log(2m)). In particular their numerical radical-to-height profiles satisfy every fixed positive-exponent bound Y_m≪_{ε,D0} rad(Y_m)^{1+ε}. This is NOT an actual abc triple statement.
5. Y_m^clean is squarefree at every sufficiently large odd prime m (beyond the auxiliary retained prefix D1≥D0 below). Y_m^bad is nonsquarefree at every sufficiently large odd m.

Neither model preserves actual ord_p(2)=2d for newly chosen primes P_d, only the necessary congruence p≡1 mod 2d. They also do not preserve the global additive/exponential recurrence. The point is that none of the other listed arithmetic structure and size constraints imply even one direction of squarefree infinitude.

## 1. Build layers in increasing odd rank order

For d≤D0 use actual primitive supports P_d={p odd:ord_p(2)=2d} with w_p=v_p(2^{2d}−1). All such p divide 2^{2d}−1; exact order labels make these sets disjoint, possibly empty. In particular P_1={3}, w_3=1. Define F_d as in the statement.

At any odd d, once all smaller layers have been assigned, define

    G_d = prod_{p already assigned at rank r<d : d=r p^j for some j≥1} p.

At most one prime occurs here: p≡1 mod2r implies p>r, so in d=r p^j that p is the largest prime divisor of d. Hence G_d=1 or a prime≤d. This definition agrees with the actual imprimitive correction in Φ_{2d}(2) for d≤D0. For a direct derivation use LTE: actual plus row 2^m+1 for odd m contains exactly primitive-rank factors with d|m, of valuation w_p+v_p(m/d)=w_p+v_p(m), since p∤d. The inherited p-adic contribution factors as one extra p for every r p^j|m, 1≤j≤v_p(m) at its primitive rank r. Hence actual 2^m+1=prod_{d|m}(F_d G_d). Comparing cyclotomic factorization 2^m+1=prod_{d|m}Φ_{2d}(2) and induction on odd d gives the exact layer identity for the retained prefix, including exceptional primitive-empty ranks.

For d>D0 target T_d=Φ_{2d}(2)/G_d. The Möbius formula gives log Φ_{2d}(2)=φ(d)log2+O(1) uniformly (sum |log(1−2^{-e})| converges). Thus log T_d≥c d/loglog(3d), and ≤C d, for large d.

The clean model assigns only one new ordinary labeled prime q_d at each large rank d, chosen q_d≡1 mod2d and T_d≤q_d≤(1+d^{-2})T_d. The bad model at a marked rank d instead assigns a distinct polynomial-height labeled prime p_d≡1 mod2d of depth two, and another prime q_d≡1 mod2d of depth one in [T_d/p_d²,(1+d^{-2})T_d/p_d²]. Its F_d=p_d²q_d. Unmarked ranks take the clean assignment. Mark all primes d>D0 and, for each odd prime r≤D0, one fixed power d=r^J>D0. Small ranks d>D0 may not admit the very short prime interval; we handle this finite problem below without sacrificing exact global closeness.

## 2. Polynomial mark primes and sufficiently large near-target primes

Linnik's theorem gives absolute C,K with a prime in every reduced class mod Q at height ≤C Q^K. See e.g. Li–Pratt–Shakan, https://arxiv.org/abs/1607.02543, introductory statement. At rank d choose an auxiliary prime Q∼d² (Bertrand), coprime to 2d. For each of its Q−1 nonzero classes combine with 1 mod2d by CRT, then use Linnik. Distinct classes modQ give distinct primes p≡1 mod2d, all ≪d^{3K}. Since total previous assigned primes ≤C_{D0}+2d, eventually Q−1 exceeds their number; choose an unused one. This proves log p_d=O(log d), uniformly for large d. It does not assert actual ord_p2=2d.

After any marker p_d² is selected, the near-target interval for q_d has endpoint T'_d=T_d/p_d² (for unmarked use T'_d=T_d). Still log T'_d≫d/loglog d and ≪d. Modulus 2d≤(log T'_d)^2 for large d. The classical Siegel–Walfisz PNT in AP (e.g. Montgomery–Vaughan, *Multiplicative Number Theory I*, Corollary 11.21) counts primes 1 mod2d in [T'_d,(1+d^{-2})T'_d] with main ≫T'_d/d^4 and error O(T'_d exp(−c sqrt(log T'_d)))=o(main). Hence more than C_{D0}+2d+1 choices, so choose q_d new and, if marked, distinct from p_d. This proves every needed approximation for all sufficiently large d, with threshold depending only on D0 and on fixed uniform constants, not on which earlier primes have been chosen (only their count and each marker height matter).

To handle finitely many smaller d>D0, enlarge the exact retained prefix to a FIXED D1≥D0 large enough that all subsequent ranks admit the construction, and shift the finite marked prime powers accordingly (r≤D1, J with r^J>D1). There is mild circularity in the earlier count C_{D1}, avoided as follows. The number of distinct primes in actual prefix d≤D1 is O(D1²/log(2D1)) since each Φ_{2d}(2) has log O(d) and primitive p>2d. More crudely C_{D1}=O(D1²) suffices for q_d near-target count at d>D1, which grows exponentially in d/loglog d. Choose auxiliary Q∼d³ instead of d², ensuring Q−1>C D1²+2d for all large d and any D1<d. Then Linnik yields p_d≪d^{4K}, and threshold for q_d depends only on absolute constants, because total earlier count O(d²) and log T'_d≥c d/loglog d−O(log d), uniformly independent of retained prefix. Choose D1 beyond this absolute threshold. The construction now preserves all actual layers through D1; all marked d>D1 have the required near-target primes. The extra finite preserved layers only improve the claimed D0 uniform error.

## 3. Exact model values and valuation lattice

Assign disjoint prime supports as above and for every positive odd m set

    Y_m = prod_{d|m} (F_d G_d)
        = prod_{d|m} prod_{p∈P_d} p^{w_p+v_p(m)}.

The equality follows because p∤d, so its extra occurrence in G_{d p^j} for j≥1 contributes precisely v_p(m) when d|m. Therefore valuation statement 2 is exact. For p assigned at d, it occurs in both Y_m,Y_n iff d|gcd(m,n), in which case smaller valuation equals w_p+v_p(gcd(m,n)), proving gcd identity. LTE increase for m→mt immediate.

Since Φ_{2d}(2)≤F_d G_d≤(1+d^{-2})Φ_{2d}(2) for d>D1 and equality below, multiplicative cyclotomic product yields

    0≤ log(Y_m/(2^m+1)) ≤ Σ_{d>D1} log(1+d^{-2})
                        < 1/D1 ≤1/D0.

Thus uniform closeness and initial identity follow. On prime m→∞, actually ratio tends to1 because only d=1,m are layers and inherited G_m already corrected. Since G_d≤d, primitive-layer log mass remains exact to O(log d). In particular the model reproduces strong divisibility, pairwise coprime primitive layers, rank congruence labels, rank-height bounds and prescribed LTE inherited increments, not merely approximate individual growth.

## 4. Radical defect and opposite outcomes

The radical loss is exactly the sum over inherited and native excesses:

    log(Y_m/rad Y_m)
       = Σ_{d|m} Σ_{p∈P_d} (w_p−1)log p
         + Σ_{d|m} Σ_{p∈P_d} v_p(m)log p.

The second sum is ≤log m, because all p labels are distinct. The actual retained prefix has finite total native excess. In the clean model the rest have native depth one. In the bad model the infinite marked prime ranks d=r contribute at most Σ_{r|m}O(log r)=O(log m), by polynomial marker height; the finitely many marked prime powers contribute bounded constant. Hence both defect O_{D0}(log(2m)) (with D1 fixed in terms of D0). This implies all fixed positive-exponent radical inequalities since log Y_m∼m log2.

In clean model, for odd prime m>D1 only ranks d=1,m divide it. P_1={3} and P_m={q_m}, native depths one. q_m>2m, p=3≠m, so both inherited increments zero. Thus Y_m=3q_m squarefree. In bad model, any odd m with prime factor r>D1 contains marked rank r and its p_r². If all prime factors r≤D1, then unless m is in a finite set, some r exponent≥its chosen J, so m contains a marked rank r^J and its depth-two prime. Thus every sufficiently large odd m is nonsquarefree. The exact opposite squarefree behavior holds despite the matched properties above.

This is a concrete logical barrier to fixed-shift proofs using only homogeneous divisor/LTE structure, primitive congruence+height labels and numerical radical-loss bounds: such data, even strengthened by arbitrarily close uniform matching of true layer sizes and an arbitrary exact initial prefix, do not force infinitely many squarefree multipliers. A proof must exploit the actual order identity ord_p2=2d and exact global arithmetic more deeply. The abstract countermodels are not actual shifted powers or actual abc triples. No unrestricted fixed-shift conclusion follows.


---

# Growing local residues rigidify the exact homogeneous divisor-LTE lattice

2 January 2027. A precise limitation of the opposite cyclotomic-lattice countermodels. Although they preserve exact divisor gcd and LTE, primitive congruence labels, near-exact layer heights and radical defect, they CANNOT additionally match growing complete local prime data. At modulus p, growing local data already reconstruct the genuine rank labels; at p² it reconstructs the entire squarefree truth set. All-depth local data reconstruct the actual positive integers. This is an obstruction to strengthening such countermodels, not a solution to squarefree infinitude.

Let m range over positive odd integers. Put N_m=2^m+1. Let Y_m be any abstract positive odd sequence with disjoint prime-rank labels and the exact valuation law used in the preceding models: each odd prime p is either absent from every Y_m, or assigned an odd rank d_p and a fixed positive integer w_p such that

    v_p(Y_m)=0 for d_p∤m,
    v_p(Y_m)=w_p+v_p(m) for d_p|m,

with p∤d_p (e.g. by the modeled label congruence p≡1 mod 2d_p). Every prime divisor of any Y_m is of this form. No height, closeness, layer mass or recurrence hypothesis is needed for this rigidity theorem.

For the actual N_m, an odd prime p is present in some positive odd exponent row if and only if its actual order ord_p2=2d_p^* with d_p^* odd (binary part exactly 2). Indeed 2^m≡−1 mod p iff m≡ord_p2/2 mod ord_p2, and m odd forces exactly that binary part. In this case p∤d_p^* and LTE gives

    v_p(N_m)=0 for d_p^*∤m,
    v_p(N_m)=w_p^*+v_p(m) for d_p^*|m,
    w_p^*=v_p(2^(2d_p^*)−1)>0.

Otherwise actual p is absent from every such row.

## 1. Depth-one residue agreement forces the actual prime ranks

Suppose for every fixed odd prime p, the set of odd m on which its divisibility indicators disagree,

    1_{p|Y_m} ≠ 1_{p|N_m},

has relative natural density zero. Then model p is absent iff actual p is absent, and every present modeled rank d_p equals actual d_p^*. In particular all modeled prime labels satisfy the genuine missing arithmetic identity ord_p2=2d_p, not just the congruence 2d_p|p−1.

Proof. If one side is absent and the other present with rank d, the disagreement set contains exactly the positive odd multiples of d, of relative density 1/d>0. If both present, disagreement is symmetric difference of multiples of two fixed odd integers d,d*. Its exact relative natural density is

    1/d + 1/d* − 2/lcm(d,d*).

This is zero iff d=d*, since lcm≥max(d,d*), with strict positive difference whenever unequal. Contradiction to density zero otherwise. All statements are prime-by-prime, requiring no uniform estimate over p.

In particular if f(m)→∞ and on a density-one set of odd m the model has Y_m≡N_m mod p for EVERY p≤f(m), then for each fixed p disagreement is eventually contained in that exceptional density-zero set, so the conclusion applies. Even agreement of the prime divisibility indicators rather than exact residues is enough. This explains why the countermodel construction by freely chosen Linnik primes cannot be modified to match growing complete mod-p data while keeping the divisor valuation lattice: it would have to choose the actual primitive prime sets at each rank.

## 2. Square-level agreement forces the complete squarefree truth set

Assume rank agreement from §1 and additionally for each fixed prime p the indicator disagreement

    1_{p²|Y_m} ≠ 1_{p²|N_m}

has relative natural density zero. Then for every present p,

    w_p=1  iff w_p^*=1.

Indeed on the set {d_p|m, p∤m}, relative density (1−1/p)/d_p>0 since p∤d_p, the two valuations are exactly w_p and w_p^*. If one depth is 1 and the other ≥2, square indicators differ throughout this positive-density set, contradiction. For any odd multiplier m, if d_p∤m both valuations vanish; if d_p|m and p|m both are at least two; otherwise their square status is identical by the established depth-one equivalence. Thus for EVERY m and EVERY p the square-divisibility status agrees, hence

    Y_m squarefree  iff N_m squarefree      (all positive odd m).

This follows in particular if f(m)→∞ and on a density-one set of odd m, Y_m≡N_m mod p² for every p≤f(m). Ordinary congruence level p² captures both membership and square indicators. This is a genuine obstruction: there cannot be two abstract models with opposite squarefree behavior, exact divisor-LTE law and even asymptotic density-one agreement at each fixed p² with the actual growth template. The limiting local data recover the full squarefree status at every individual row, not merely density behavior.

## 3. All-depth local data recover exact arithmetic

More generally suppose for every fixed p and integer k≥1 the individual indicator {p^k divides Y_m} agrees with {p^k divides N_m} on relative-density-one odd m. The same positive-density set {d_p|m,p∤m} forces w_p=w_p^*: if unequal, take k=min(w_p,w_p^*)+1. Then all valuations agree for every p,m by the exact rank-LTE law. Since both sequences are positive odd integers,

    Y_m=N_m for every positive odd m.

It suffices that f(m)→∞, h(m)→∞ and on density-one odd rows Y_m≡N_m mod p^{h(m)} simultaneously for all p≤f(m). Even the weaker condition separately for each fixed p,k is sufficient; simultaneous density-one set not essential.

A quantitative finite-prefix observation: if only finitely many p,k are controlled in this asymptotic local sense, precisely their rank and applicable native-depth threshold constraints follow; no untested primes are constrained by the argument. For a fixed p with two different candidate ranks, their positive mismatch density is at least 1/max(d,d*)−1/lcm(d,d*) (and exact formula above); for depth disagreement at a matched rank the mismatch density is exactly at least (1−1/p)/d. Thus any nonzero fixed label error persists on a positive-density set of all multipliers and cannot be hidden among moving exceptional rows of vanishing density.

This pin isolates an informative combination of structures: earlier local-residue countermodels can preserve growing p^h data while sacrificing exact global multiplicative-divisibility recurrences; the new cyclotomic-lattice countermodels preserve global divisor-LTE structure but must sacrifice growing complete local p data. Combining both exact constraints leaves no squarefree ambiguity (or no numerical ambiguity at all depths). It does NOT decide which squarefree truth set the actual value sequence has; it identifies why another matched countermodel cannot settle that question.


---

# Growing exact congruence agreement on every prime multiplier still permits opposite prime-row squarefree behavior

2 January 2027. Companion to the opposite cyclotomic-lattice models and growing-residue rigidity theorem. Growing complete prime data on a density-one set of ALL odd multipliers would force the actual rank labels and, at depth two, the entire true squarefree table. But matching the same data only on prime multipliers is genuinely weaker. The following models preserve the full exact divisor-LTE lattice despite growing actual congruence agreement at every sufficiently large prime exponent, while having opposite squarefree behavior on those very prime rows. This is a concrete limitation of prime-row-only strategies, not an actual squarefree result.

Fix the base countermodel theorem with desired retained exact initial prefix D0. In addition fix arbitrary functions f(r)→∞ and integer h(r)≥1 (which may tend∞), with a fixed constant C such that

    h(r) f(r) ≤ C log r

for all sufficiently large odd primes r. E.g. h=2 and f proportional to log r, or both proportional to sqrt(log r). We may harmlessly round f downward. Then both clean and bad models of the base theorem can be constructed to satisfy for EVERY sufficiently large odd prime r

    Y_r ≡ 2^r+1 mod p^{h(r)}    for every rational prime p≤f(r).   (1)

The clean model remains squarefree for every sufficiently large odd prime r; the bad model remains nonsquarefree for every sufficiently large odd multiplier m, including every sufficiently large prime r. All previous matched global divisor-LTE, rank-congruence labels, near-exact layer heights, uniform multiplicative closeness and radical-defect properties persist.

## 1. Exact prime-row congruences impose only a CRT choice of the simple layer prime

Set Q_r=prod_{p≤f(r)} p^{h(r)}. Chebyshev theta bound gives log Q_r≪h(r) f(r)=O_C(log r), so Q_r≤r^{C'} for fixed C'. In particular f(r)<r for large r. For odd prime r>3, every prime factor of Φ_{2r}(2)=(2^r+1)/3 has exact order 2r. Proof: any p dividing 2^r+1 has order 2 or 2r; order 2 means p=3, whose valuation is v_3(3)+v_3(r)=1 by LTE for r>3. Hence the quotient is free of 3 and all its primes have order 2r and exceed 2r. It follows that Φ_{2r}(2) is a Q_r-unit.

In the abstract models the rank-one seed F_1=3 is exact. At a sufficiently large prime r the inherited imprimitive correction G_r=1 because d=r could equal a smaller rank times a power of a labeled prime only if rank=1 and p=r, whereas the only rank-one prime label is 3. Thus

    Y_r=3F_r,        N_r=2^r+1=3Φ_{2r}(2).

The clean model has F_r=q_r; the bad model has F_r=p_r² q_r with a polynomial-height marked prime p_r≡1 mod2r, distinct from all previous labels. Write M_r=1 or p_r² correspondingly. Since p_r>2r, M_r is also a Q_r-unit. Instead of merely requiring q_r≡1 mod2r, additionally prescribe

    q_r ≡ M_r^{-1} Φ_{2r}(2) mod Q_r.

The latter is a reduced residue class, compatible with q_r≡1 mod2r: since no prime r divides Q_r, the gcd(2r,Q_r) is at most 2, and both residues are odd. CRT gives a reduced class modulo L_r=lcm(2r,Q_r)≤2r^{C'+1}.

Select q_r in its same near-target interval [T_r,(1+r^{-2})T_r] where T_r=Φ_{2r}(2)/M_r. Since log M_r=O(log r) from the Linnik marker construction, log T_r∼(r−1)log2. Thus L_r≤(log T_r)^A for some fixed A depending only on C. The classical Siegel–Walfisz AP prime number theorem yields interval prime count

    main term of order T_r/(r² φ(L_r) log T_r), with error O(T_r exp(−c_A sqrt(log T_r)))
      ≫ T_r/r^{C'+4}

for sufficiently large r (the error is negligible relative to the main term). This exceeds the O(r²) previously assigned labels. Choose a new q_r in that class. The exact same near-layer bounds apply with no new marker-height loss.

Then F_r=M_r q_r≡Φ_{2r}(2) mod Q_r, and multiplication by3 gives (1), including the prime 3 and its higher powers. In the clean model p_r is absent, q_r>2r and seed3 are distinct at depth one, so Y_r is squarefree. In the bad model p_r depth two guarantees nonsquarefreeness at r and every multiple of r, no matter how close its actual local residues through f(r) match N_r.

All other ranks (composite odd d) can be assigned by the original model rules. The marked finite prime-power ranks still ensure every sufficiently large multiplier supported on the finite small-prime set is bad in the bad model. Both models maintain the entire exact global divisor-LTE lattice, because the choice of residue class for a new disjoint rational prime does not alter its assigned-rank valuation law. Siegel–Walfisz thresholds remain uniform: the fixed exponent A now depends on C, but not on r or f,h variation inside the stated bound. Enlarge finite exact retained prefix beyond the uniform threshold as in the base construction.

## 2. Why the all-multiplier rigidity theorem has no prime-row analogue

For any fixed odd prime p with assigned rank d>1, membership on odd PRIME multipliers r occurs only if d=r, at most one r. This is true whether d equals the genuine actual rank or is a completely incorrect label. Thus asymptotic p-divisibility or p²-divisibility agreement on all prime rows, even for every fixed p separately, only constrains rank-one seed factors; it cannot reconstruct actual higher ranks by the positive-density symmetric-difference argument valid on all odd composite multipliers. Here we prove the much stronger exact congruence agreement at the growing prime-range/depth (1) despite that invisible rank-label freedom.

The obstruction applies to approaches that reduce to prime exponents and prove growing local modular information there while retaining only abstract homogeneous divisibility and rank congruence/height constraints. It does not apply to approaches genuinely using ord_p2=2d at the high new owners, or coupling prime rows to all-multiplier arithmetic strongly enough to invoke residue rigidity. No original squarefree-infinitude conclusion follows.


---

# Growing local residue countermodels also match rough composite multipliers and fixed small cores

2 January 2027. AI-assisted extension. Extends the prime-row growing-residue countermodels substantially: one can match every actual cyclotomic layer modulo growing primes depending on its LARGEST prime index factor, despite fake primitive rank labels and opposite squarefree behavior. Consequently the same growing local agreement holds not just on prime rows, but on arbitrary rough composite multipliers and fixed small cores times rough multipliers. This remains a precise logical limitation of restricted-row congruence/arithmetic criteria, not a statement about the original sequence.

Use the homogeneous cyclotomic-lattice opposite countermodels (clean and bad) with fixed exact prefix D0, possibly enlarged to D1 as before. Fix nondecreasing f(R)→∞, integer h(R)≥1 nondecreasing, with f(R)<R and h(R)f(R)≤C log R for all sufficiently large R (can adjust finitely small values). Put

    Q(R)=prod_{p≤f(R)} p^{h(R)}.

Thus log Q(R)=O_C(log R), and Q(R) is a divisibility-nondecreasing function. For d>1 odd write L=P^+(d), its largest prime factor. In BOTH models we can arrange

    F_d G_d ≡ Φ_{2d}(2) mod Q(P^+(d))                            (1)

at every such rank d, where F_d is its abstract primitive layer and G_d its inherited imprimitive correction. Every prior property remains: exact divisor-LTE/gcd lattice, disjoint primitive label sets p≡1 mod2d, exact initial prefix, near-layer relative error d^{-2}, radical defect O(log m), clean SF on all sufficiently large prime rows, and bad eventual nonsquarefreeness across all odd rows.

## 1. Layer congruence compatibility despite index primes in the modulus

The actual primitive/imprimitive decomposition at rank d is

    Φ_{2d}(2)=F_d^* G_d^*,

where every prime of F_d^* has true order 2d and hence is ≡1 mod2d, and G_d^*=1 or the largest prime L of d, with exponent exactly one. For the latter, the actual imprimitive source p=L has earlier genuine rank r with d=r p^j (j≥1), p≡1 mod2r. This follows from actual LTE and the inherited cyclotomic grouping proved in the base countermodel note, or the usual Möbius valuation formula. The model also has G_d=1 or L, from an earlier assigned rank r' with d=r' L^j and L≡1 mod2r'. Thus both actual and modeled imprimitive corrections are either 1 or this same index prime, regardless of whether their rank identities agree.

At a new rank d, write F_d=M_d q_d, where M_d=1 or the distinct marked prime p_d squared, p_d≡1 mod2d and p_d>2d. As f(L)<L, every prime factor of Φ_{2d}(2), G_d and M_d is >f(L): all primitive primes exceed2d, and the only possible imprimitive prime is L. Therefore prescribe the reduced CRT class

    q_d ≡ Φ_{2d}(2)(G_d M_d)^−1 mod Q(L),
    q_d ≡1 mod2d.

These two constraints are compatible even when Q(L) shares small index primes with d. Indeed let H=gcd(2d,Q(L)). All primes ℓ|H are strictly smaller than L (including 2), so whenever G_d or G_d^* equals L with earlier rank r'=d/L^j, one has H|2r' because removing L-powers does not remove any ℓ-primary factor of 2d. Its congruence label L≡1 mod2r' then gives L≡1 mod H. Thus G_d≡G_d^*≡1 mod H. Also M_d≡1 mod2d and F_d^*≡1 mod2d, so Φ≡1 mod H. The required quotient class is precisely 1 mod H, as desired. The largest index prime L is the only possible genuine incompatibility in this reasoning and is deliberately excluded by f(L)<L.

The combined modulus is ≤2d Q(L)≤d^{O_C(1)}. The same near-target interval T'_d=Φ_{2d}(2)/(G_d M_d) has log T'_d≫d/loglog d and relative length d^{-2}. Thus Siegel–Walfisz with fixed sufficiently large log-power exponent still gives far more than O(d²) new primes in its reduced CRT class, as before. Choose q_d there unused. This proves (1) uniformly for every sufficiently large d, not only prime ranks. Since d≤D1 layers are exact, (1) also holds there; choose D1 beyond the uniform threshold as in base proof. All mark sets and valuation-lattice conclusions remain unchanged.

## 2. Transfer to rough multipliers, fixed small cores, and balanced prime products

Let m=u v be odd where u≤D1, all prime factors of v exceed D1, and v>1. Put R=P^−(v). Any divisor d|m either divides u (hence d≤D1, its layer exact), or contains a prime from v, in which case P^+(d)≥R. Nondecreasing f,h ensure Q(R)|Q(P^+(d)). Apply (1) to every nonexact layer and multiply, using the exact modeled and actual cyclotomic products:

    Y_m=prod_{d|m} F_d G_d ≡ prod_{d|m} Φ_{2d}(2)
        =2^m+1 mod Q(R).                                      (2)

For u=1 this covers every multiplier with least prime factor >D1, with growing congruences whenever that least prime factor tends∞. In particular it matches all sufficiently large prime multipliers, all fixed-length balanced prime products, and arbitrary growing numbers of prime factors as long as the least prime factor grows. For any fixed small core u≤D1 it does the same along u times such rough products. The modulus bound is in terms of R, not m; no claim of growing complete local data along every integer multiplier.

Furthermore fix any u≤D1 with actual 2^u+1 squarefree, including u=1. Let v be a product of one or more distinct odd primes in [R,2R) with R sufficiently large (depending on retained prefix and u), so m=u v as above. In the clean model every assigned rank d|m not dividing u contains a prime≥R, hence d>D1; all its labeled primes p>2d≥2R are ordinary simple in the model and cannot divide m (all factors of u below R, factors of v below 2R). Thus no inherited exponent increase occurs at those new layers. For d|u all labels and native depths are actual retained values, and as R increases none of their finitely many primes divides v. Hence their valuation contributions in Y_m equal those in the squarefree Y_u=2^u+1. All primitive supports disjoint, so the entire Y_m is squarefree. The bad model makes every sufficiently large odd m nonsquarefree, including ALL these balanced prime products with fixed core. Congruence agreement (2) therefore holds on the same rich structured multiplier families on which the models have opposite squarefree behavior.

This substantially extends the prime-row-only obstruction: even growing complete local congruences on all increasingly rough multipliers, and on every bounded exact small core times rough multipliers, can coexist with the full abstract divisor-LTE lattice and opposite squarefree behavior. It does not contradict all-multiplier rigidity: roughness tends∞ excludes the positive-density sets of multiples of any FIXED fake rank where rank discrepancies would be visible. The model necessarily sacrifices local agreement on those fixed-rank-rich multiplier families. It also sacrifices true ord_p2=2d for newly assigned labels and the exact global exponential recurrence. No original squarefree-infinitude conclusion follows.
