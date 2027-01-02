# Actual high-owner obstruction to fixed-shift diagonal CRT, with near-full profinite good-shift measure

2 January 2027. AI-assisted unconditional actual dyadic construction, independently proof-checked within this project. No priority claim. This isolates a loophole in attempts to turn success against each finite bank of p² constraints into an actual fixed positive integer squarefree translate by compactness or Haar probability. The exhibited rows are actual powers of 2, not an abstract countermodel. It does not assert that all positive integer shifts fail, or solve either fixed-shift case.

**Theorem.** For every η>0 there are strictly increasing positive exponents n_k and arbitrarily rapidly increasing prime-height cutoffs P_k→∞ such that:

1. For every k and every prime p≤P_k,
       p²∤2^{n_k}+1 and p²∤2^{n_k}+2.
   Thus both FIXED positive integer shifts 1 and 2 pass every prescribed finite local check simultaneously, eventually at every fixed prime.
2. For every k, both actual integers 2^{n_k}+1 and 2^{n_k}+2 are nevertheless nonsquarefree. They have distinct genuine squareowners q_k and p_k respectively, both >P_k. The two owners can be given any prescribed positive surplus LTE depth beyond their native depths. The successive owner pairs can be confined to disjoint prime-height ranges (P_k,P_(k+1)).
3. In the profinite completion Zhat, the convergent local limit of 2^{n_k} is the element x with x_2=0 and x_p=1 at every odd p. Both integer shifts 1 and 2 belong to the locally squarefree translate set F={c∈Zhat: x+c avoids every p²}.
4. The set G of FIXED profinite shifts c for which EVERY actual row 2^{n_k}+c avoids every p² has Haar measure
       μ(G) > 6/π²−η .
   In particular every finite-row version has at least this measure and the entire intersection is nonempty and compact. But 1,2∈F\G, and neither is good at any actual row. Thus even arbitrarily near-maximal Haar measure and a locally admissible actual integer shift do not upgrade local/profinite compactness to actual squarefree infinitude for that shift.

## 1. Actual exponent construction for each cutoff

Take real P≥3, let
    L= lcm_(odd primes ℓ≤P) ord_(ℓ²)(2),
    s=v_2(L)≥1
(the order modulo 9 is 6). Every prime factor of L is ≤P because ord_(ℓ²)(2)|ℓ(ℓ−1). Choose an arbitrary rational prime q dividing the Fermat integer 2^{2^s}+1. Then its genuine order modulo q is exactly 2^{s+1}; indeed 2^{2^s}≡−1 modq. Thus q>P: otherwise its order would divide L, contrary to v_2(L)=s. Consequently q∤2L.

Choose an odd prime r>max(P,q,L,5). Zsigmondy's primitive divisor theorem for 2^{2r}−1 yields a prime p with ord_p2=2r, since index 2r>6 is outside the only relevant primitive-divisor exception for base 2. Hence p|2^r+1, p≥2r+1>r,q,P, and neither p nor r divides L. Let e_q,e_p≥1 be any prescribed surplus depths. Apply CRT to
    n ≡ L   (mod 2L),
    n ≡ q^{e_q}  (mod q^{e_q+1}),
    n ≡ 1  (mod r),
    n ≡ 1+p^{e_p} (mod p^{e_p+1}).
These four moduli are pairwise coprime, so the class contains arbitrarily large positive n (take n≥2).

At every odd prime ℓ≤P, n is a multiple of ord_(ℓ²)2, so the two shifted values are exactly congruent to 2 and 3 mod ℓ²; neither is zero (even ℓ=3 gives 3, not 0). At 2, the first value is odd and the second exactly 2 mod 4. This proves finite squarefree avoidance. On the other hand v_2(n)=s and n/2^s is odd and has q-valuation e_q. LTE for a sum of odd powers gives
    v_q(2^n+1)=v_q(2^{2^s}+1)+e_q≥2.
Also n−1 is odd with r|(n−1) and v_p(n−1)=e_p. Since p≠r, (n−1)/r is odd with p-valuation e_p; hence
    v_p(2^n+2)=v_p(2^{n−1}+1)=v_p(2^r+1)+e_p≥2.
Both primes are actual owners, their heights exceed P, and their extra depths are exact.

Now choose P_1 as large as needed, and inductively P_(k+1)>max(2^{n_k/2+2},q_k,p_k,2 P_k), with no upper restriction. Choose n_(k+1) by the same construction with larger cutoff and require n_(k+1)>n_k. We obtain the asserted disjoint owner-height intervals; every fixed odd prime eventually has 2^{n_k}≡1 mod every fixed p^h if one enlarges L(P_k) to include the orders modulo p^{h_k} with h_k→∞. This harmless strengthening keeps all prime factors ≤P_k and the same q>P_k proof; alternatively the h=2 congruences alone already suffice to define the limiting class in ∏ Z/p² and for every squarefree-mask conclusion. For the full Zhat convergence in item 3, use this enlarged L in the construction, with h_k=k+2. Standard LTE factor bound ord_(ℓ^{h_k})2|ℓ^{h_k−1}(ℓ−1) again shows no prime factors >P_k. Thus convergence is exact at all fixed local depths.

## 2. Profinite measure computation with full actual rows

For each odd prime p define k(p)=min{k:P_k≥p}. At every k≥k(p) the forbidden shift residue −2^{n_k} mod p² is just −1. The complete set of forbidden residues from ALL rows therefore has cardinal b_p≤k(p); at p≤P_1 it is exactly 1. At p=2, the forbidden residue is 0 mod 4. Take P_1≥4 and ensure P_k≥2^{k−1}P_1, as in the construction. Then k(p)≤1+ceil(log₂(p/P_1)) for p>P_1; in particular b_p<p² and
    ∑_(p>P_1) (b_p−1)/p² ≪ ∑_(n>P_1) log n/n² →0  (P_1→∞).
Define
    F={c:c≠0 mod4, c≠−1 mod p² for every odd p},
    G={c:c≠−2^{n_k} mod p² for every prime p and every k}.
Both are closed in Zhat, G⊂F, and CRT independence gives μ(F)=(1−1/4)∏_(p odd)(1−1/p²)=6/π². More explicitly,
    μ(G)=(1−1/4)∏_(p odd)(1−b_p/p²)>0,
by convergence of the product. Every difference event from F to G beyond the base forbidden residue occurs at p>P_1, and has Haar measure (b_p−1)/p². Thus by countable subadditivity
    μ(G)≥μ(F)−∑_(p>P_1)(b_p−1)/p² >6/π²−η
when P_1 sufficiently large. All constraints here are actual residues from actual exponents (no arbitrary residue replacements). The integer shifts 1,2 are in F because their 2-local residues are respectively 1,2 mod4 and their odd-local shifted residues x_p+c are respectively 2,3, neither divisible by any odd p². But they do not belong to G, and, by item 1, this is NOT detectable by any fixed finite prime cutoff eventually.

## 3. Exact integer-specialization limitation

The construction does not prove there is no fixed positive integer shift good infinitely often in these rows; it specifically excludes 1 and 2 on every row while preserving both as locally admissible at the limit, and shows the strongest finite-bank/profinite assumptions alone cannot prove the desired conclusion for those very shifts.

For any sequence of actual exponents whatsoever and any invariant open cylinder in Zhat, an additional prime p outside its modulus can be chosen and the shift residue c≡−2^{n_k} mod p² imposed by CRT. Thus each one-row profinite squarefree set is closed nowhere dense, and the set of profinite shifts yielding infinitely many good rows is contained in the countable union of those nowhere-dense one-row sets. Positive Haar measure is compatible with meagreness and does not compel intersection with the countable dense integer lattice. The explicit construction above is stronger than a generic probabilistic gap because even two locally admissible *actual integers* are persistently killed by new high prime owners of the actual rows.

A purely nested finite positive-density argument over integers likewise cannot pass the infinite intersection without a tightness or countable-additivity estimate: for finite row sets the natural density of shifts satisfying their squarefree constraints exists by the ordinary squarefree-tuple CRT sieve, and in this construction is at least μ(G)>6/π²−η. For each fixed finite collection of rows, prove equality by imposing finitely many p² exclusions and bounding omitted primes p>P by O(row_count·(C∑_{p>P}p^-2+sqrt(C+max row))) among tentative c≤C; divide by C, let C→∞, then P→∞. The row_count and max row are fixed here. This error is NOT uniform as the number and size of rows tend to infinity. A genuine integer proof would need to control those infinite high-prime tails on a FIXED finite shift menu or under a tight probability measure on positive integers, or use another actual arithmetic exclusion. Neither finite-prefix success, the profinite limit, nor the positive Haar density supplies it.


---

## Addendum: Exact integer-tightness requirement and growth barrier for frozen dyadic CRT phases

2 January 2027. Companion to the actual high-owner diagonal construction above. These are actual arithmetic reductions identifying the extra ingredient a successful fixed-positive-integer-shift diagonal proof needs. No fixed-shift closure.

## 1. Frozen phase periods cannot certify the high tail by height

Suppose distinct nonnegative integer exponents n,m satisfy 2^n≡2^m mod p^h for all odd primes p≤Y, h≥2. Their difference is divisible in exponent by the respective orders, equivalently the product ∏_(3≤p≤Y)p^h divides 2^|n−m|−1 because each p is odd. Thus
    |n−m| log2 ≥ h Σ_(3≤p≤Y) log p = (h+o(h))Y             (1)
by the prime number theorem. In particular if a nested phase-freezing construction takes n≡0 in all these orders then n≥(h+o(h))Y/log2 (for n>0). An upper bound on a possible squareowner from raw integer size is roughly 2^(n/2). Hence freezing every phase through cutoff Y is fundamentally too short to test the full squareowner range by this size bound: Y is at most O(n/h), not exponentially large in n. This point is unconditional and does not require any claim about Wieferich prime density.

There is a much stronger spacing statement using actual ordinary primes. Let O_Y={odd p≤Y : 2^{p−1}≠1 mod p²}. At each such p, ord_(p²)2=p ord_p2, so p divides |n−m| under the same freeze assumption. Therefore
    log|n−m| ≥ Σ_(p∈O_Y) log p.                            (2)
If O_Y has positive lower relative prime density, for example under the separately cited and checked positive-density input in the repository, then |n−m|≥exp(cY) for some fixed c>0 and large Y (use weighted PNT or partial summation). The elementary lower bound (1) is enough for the present obstruction. These are lower bounds for EXACT frozen phase equalities, not bounds for the minimum row solving only finitely many avoidance inequalities; arbitrary phase choices may lead to different spacings.

## 2. Conditional full integer escape under the negation of the desired theorem

Suppose, for the sake of this precise diagonal implication, that every fixed positive integer c gives only finitely many squarefree 2^n+c. For any sequence of growing prime cutoffs P_k≥2^k and depths h_k→∞ one can take a strictly increasing sequence of actual n_k≥2 divisible by L_k=lcm_(3≤p≤P_k)ord_(p^{h_k})2 AND with all shifts 1≤c≤k nonsquarefree at row n_k. Indeed every such finite integer shift bank is eventually bad by the hypothesis; choose n_k in the unbounded AP beyond the maximum of their finite last-good indices. One may force arbitrarily fast growth by taking a more distant AP member and thereafter take P_(k+1) much larger than 2^{n_k/2+O(1)}. No prime bank compatibility issue enters this conditional statement.

Consequently 2^{n_k} has the full profinite limit x_2=0, x_p=1 for odd p. Every locally admissible fixed c (c≠0 mod4 and c+1 not divisible by any odd prime square) clears every finite prime-cutoff test eventually, and by assumption it fails through new high owners. All actual positive integers fail eventually along this selected sequence, so NO actual positive integer is in its fixed all-row good set G, nor good infinitely often there.

Yet exactly as in the preceding actual construction, for p>P_1 the complete forbidden residue set over the rows has cardinal at most k(p)=min{k:p≤P_k}, because all later rows have residue 1 at p² (take h_k≥2). With P_k≥2^{k−1}P_1, ∑_(p>P_1)(k(p)−1)/p² tends to zero as P_1→∞. Thus G still has Haar measure arbitrarily close to 6/π², and every finite-row good set of ACTUAL positive integer shifts has natural density at least that amount. This conditional implication is not a contradiction: it identifies exactly how every local density statement could hold even under the negation of fixed-shift squarefree infinitude. The earlier unconditional construction realizes this high-owner escape specifically and simultaneously for the actual fixed integers c=1,2.

## 3. A sufficient tight probability inequality and its missing arithmetic estimate

For any concrete growing cutoffs P_k and actual exponents n_k≡0 in all the frozen odd-prime periods, fix C_safe={positive integers c: c≠0 mod4, c+1 coprime to every odd prime square}. This set contains 1,2 and has positive natural density. On it, every local test p≤P_k passes at every row n_k (assume n_k≥2). Define the ACTUAL high-tail event
    E_k={c∈C_safe: some prime p>P_k has p²|2^{n_k}+c}.
Let μ be any countably additive probability measure on the positive integers with μ(C_safe)>0. If one could prove, for this FIXED μ and actual rows, either
    Σ_k μ(E_k) < μ(C_safe),                               (3)
or more weakly
    Σ_k μ(E_k) <∞,                                       (4)
then fixed-shift squarefree infinitude follows: (3) gives positive mass to a shift good at every row by the union bound, and (4) gives μ-almost every locally safe shift only finitely many failures by Borel–Cantelli. This supplies a precise rigorous probabilistic diagonal criterion with genuinely fixed c.

The difficulty is the missing ACTUAL high-tail estimate for a measure on ordinary integers. For Haar-random profinite c conditioned on F, the elementary bound μ(E_k)≤(1/μ(F))Σ_{p>P_k}p^-2 suffices and is summable for P_k≥2^k. That is a different measure, supported on profinite shifts, and cannot be used in (3)−(4) on positive integers. Every probability measure on positive integers is tight: for some fixed finite R, μ({c≤R}∩C_safe)>μ(C_safe)−ε. So any useful μ bound ultimately protects a FIXED bounded integer shift bank, not a bank whose minimal admissible representative drifts to infinity. In particular if all positive shifts fail eventually, the dominated convergence theorem gives μ(E_k)→μ(C_safe) for every such μ and every growing frozen cutoff construction; (3) and (4) are then impossible.

Equivalently, if one could show uniformly in k that at least δ>0 of the local-safe shifts in some fixed initial finite bank {1,...,R} avoid every actual high squareowner on infinitely many n_k, the pigeonhole principle gives a single fixed shift good infinitely. Allowing R=R_k→∞ is insufficient by itself. One cannot use finite-row natural densities in place of a tight μ: the finite-row CRT error has a term O(number_of_rows·sqrt(C+max_row)) in a counting interval of shifts [1,C], whose convergence to zero after dividing by C holds only for that fixed finite row bank. Summing the infinite errors or interchanging the two limits is the specific unjustified step.

Finally, if a nested CRT process directly constructs shifts c_k via one congruence class modulo each successive product M_k with M_k|M_(k+1), its least nonnegative representative is nondecreasing. Convergence to a positive ordinary integer means these representatives eventually stabilize. Mere profinite convergence allows representatives increasing without bound. An actual fixed-integer argument must prove stabilization or avoid that construction by proving (3)/(4) or another genuine high-owner theorem. No such estimate is established here.


---

## Addendum: Full Haar measure and relative density of eventual-good profinite shifts can still miss the actual integer shifts

2 January 2027. Short strengthening of the actual high-owner construction above. It uses the same actual n_k, not a countermodel with artificial residues.

Let x be the full profinite limit with x_2=0 and x_p=1 at odd p. Let F={c: x+c has no p² contact}, the closed base local-safe set. For each K define
    G_K={c∈Zhat : p²∤2^{n_k}+c for all k≥K and all primes p}.
These are increasing closed subsets of F, since every fixed p is eventually stabilized at its base residue. For p≤P_K no additional forbidden residue beyond the base occurs in G_K. For p>P_K the number of extra residues is at most k(p)−K, where k(p)=min{k:P_k≥p}. Hence
    μ(F\G_K) ≤ Σ_(p>P_K) (k(p)−K)/p²
             ≤ Σ_(p>P_K) k(p)/p² →0,
by P_k≥2^{k−1}P_1. Thus G_ev=∪_K G_K has FULL HAAR MEASURE RELATIVE TO F.

Moreover G_ev is dense in F in its relative profinite topology: any nonempty relatively open cylinder in F has positive Haar measure (all its finitely many fixed local coordinates are admissible, and the remaining Euler product is positive). Since μ(F\G_K)→0 it intersects some G_K. Thus every locally admissible integer shift can be approximated at all finite moduli by fixed profinite shifts that are genuinely good at every sufficiently large actual row.

In the opposite direction every G_K is nowhere dense in F: given such a nonempty relative cylinder, choose an odd prime p not in its defining modulus and with p²∤(2^{n_K}−1), possible because the latter fixed integer is nonzero. Impose c≡−2^{n_K} mod p². This residue is not −1 mod p², so it is still compatible with F at p, and CRT leaves a nonempty relative subcylinder. But this subcylinder is disjoint from G_K. Consequently G_ev is a DENSE MEAGRE subset of F with its full Haar measure. In the actual construction the fixed ordinary integers 1 and 2 both lie in F but outside G_ev (indeed bad at every actual row), even though EVERY neighborhood of either contains a profinite shift good eventually.

This rules out a further attempted specialization: convergence of eventually-good profinite shifts to an admissible ordinary integer gives neither eventual goodness nor infinitely many good actual rows at that integer. The condition defining G_ev is a countable union of closed sets, not closed; the full Haar measure does not change this. No claim that all actual integer shifts fail is made.
