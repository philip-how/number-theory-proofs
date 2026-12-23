# Finite square covers of shifted powers of two require at least 1451 new Wieferich primes

**Latest certified bound (Section 6):** at least 1451 distinct previously unknown base-two Wieferich primes are necessary; no unknown Wieferich prime can have true order below 1229. Sections 1–4 record the earlier 249- and 286-owner certificates. No infinite-cover claim is made.

A **finite square cover** of a nonzero odd integer shift c means a finite set of odd primes P such that for every sufficiently large positive integer n at least one p∈P satisfies p²|2^n+c. The same theorem applies to 2^n−c, by negating c. Since all such contact classes are periodic, covering a tail is equivalent to covering every integer exponent (interpreted by invertibility of 2 modulo p²). In particular, if there is even one positive exponent n₀ for which 2^n₀+c is squarefree, no finite cover exists at all: given any finite set P, let L be the lcm of ord_{p²}(2) for p∈P; every n≡n₀ mod L avoids p² for every p∈P, including arbitrarily large n. Thus the numerical lower bounds below concern shifts without a known squarefree seed; they are formally true but redundant for shifts with such a seed. An infinite cover may still exist. For c with v₂(c)=1, reduce after factoring 2 for n≥2 as in the preceding order-bank note; this preserves the finite-cover question after shifting the exponent. Shifts divisible by 4 are deliberately excluded, since they have a trivial square cover for large n.

**Theorem.** A finite square cover for any odd fixed shift requires at least 249 distinct base-two Wieferich primes other than the two known primes 1093 and 3511. The explicit external computational input is the peer-reviewed search of [Dorais and Klyve (2011)](https://cs.uwaterloo.ca/journals/JIS/VOL14/Klyve/klyve3.html), which excludes other Wieferich primes below 6.7×10^15. The rest is an exact finite combinatorial/arithmetical certificate. This is not a claim that every infinite square cover admits a finite subcover, and it is not a proof of fixed-shift squarefree infinitude.

## 1. Necessary modulus multiplicities

A prime p contributes either no contact or one residue class modulo m_p=ord_{p²}(2). As before m_p=p d_p at an ordinary prime, and m_p=d_p at a Wieferich prime, with d_p=ord_p(2). A finite cover has an inclusion-minimal (irredundant) subcover. If its periods have lcm A and a prime q occurs to maximal exponent a>0 among these periods, then at least q of the used classes have periods divisible by q^a.

Indeed choose a class with that maximal exponent. Its irredundancy supplies an integer x contained in it and in no other class. The q residue lifts x+jA/q, 0≤j<q, avoid all classes whose periods divide A/q. Each maximal-q class contains at most one of these lifts, since its period divides A but does not divide A/q. Hence q distinct maximal-q classes are required to cover the lifts. In particular whenever some used period is divisible by Q=q^b, b≥1, **at least q used periods are divisible by Q**, even if b is not the maximal exponent.

Suppose there are at most K unknown Wieferich owners, and include both known Wieferich owners in the upper count. If an ordinary owner exists, let p be the largest ordinary owner. Its period contains p. Every smaller ordinary owner p′ has period p′d_{p′}, whose prime divisors are at most p′<p. The multiplicity condition therefore forces p≤K+3, as at most K+2 Wieferich owners plus this one ordinary owner can have periods divisible by p. The conclusion that every ordinary owner is at most K+3 also holds when none exists.

Furthermore every prime divisor q of every period is at most K+3. Otherwise no ordinary period can contain q, and the at-most K+2 Wieferich owners cannot satisfy the multiplicity condition at q. Thus every unknown Wieferich period d_p must be (K+3)-smooth.

## 2. Capacity at each unknown Wieferich order

An unknown Wieferich prime p has p≥6.7×10^15 and hence p²>2^105. Since d_p divides p−1, p∤d_p. If d_p=d, then p²|2^d−1 and p divides none of the factors Φ_e(2) for proper e|d (otherwise p|2^e−1). It follows that p²|Φ_d(2).

The cyclotomic formula gives
 Φ_d(2) = 2^{φ(d)} ∏_{e|d}(1−2^{−e})^{μ(d/e)}
         < 2^{φ(d)+2}.
For completeness the product of all (1−2^{-e}), e≥1, is greater than 1/4: the first three factors multiply to 21/64, the remaining product is at least 1−∑_{e≥4}2^{-e}=7/8, and their product exceeds 1/4. Deleting numerator factors and bounding inverse denominator factors by the full inverse product proves the inequality.

Thus t distinct unknown Wieferich primes of order d imply 2^{105t}<Φ_d(2)<2^{φ(d)+2}, so their count is bounded by
 c_d = floor((φ(d)+1)/105).
This is a capacity, not a claim that any such primes exist. Each contact class at order d contributes density 1/d. Overcount by permitting c_d abstract slots of weight 1/d at every (K+3)-smooth integer d≥2.

## 3. Exact finite elimination

Take K=248 and B=50000. Include as fixed candidates all ordinary periods p d_p for odd primes p≤K+3=251, and the two known Wieferich periods 364 and 1755. The fact that these small odd primes are all ordinary is also checked directly in the standalone code. The fixed periods may coincide arithmetically; they represent distinct possible owner primes, so remain separate candidates. Including every candidate can only increase the fraction of rows covered. The unknown candidates are the abstract slots of Section 2, allowing at most K of them. For d≤B list exact capacities and smoothness via a totient sieve. For d>B deliberately relax all possible slots to unlimited slots of weight 1/(B+1), even permitting those tail slots to be counted as divisible by any tested prime power. This is a valid upper bound on their true reciprocal weights.

A necessary condition for any cover is that the sum of the used reciprocal periods is at least 1, by the union bound on the uniform residue distribution modulo their lcm. We maintain a list of forbidden prime powers. A fixed candidate or finite slot whose period is divisible by a forbidden power is removed. Tail slots remain unrestricted in the relaxation.

For each prime power Q=q^a≤B, q≤K+3, not already forbidden by divisibility, compute
 r_Q=max(0,q−t_Q),
where t_Q counts remaining fixed candidates with period divisible by Q. If any actual used period is divisible by Q, Section 1 implies that at least r_Q unknown slots are divisible by Q. An exact upper bound on its possible total reciprocal weight is obtained by:
1. Taking r_Q highest-weight remaining slots divisible by Q (smallest d first, then relaxed tail slots as needed).
2. Taking K−r_Q highest-weight remaining slots of any divisibility, excluding finite slots already taken in step 1.
3. Adding the sum of **all** remaining fixed reciprocal periods.

Using all K slots is an upper bound even for fewer unknown owners, since extra relaxed tail slots can pad the selection. The greedy rule is optimal for the relaxed finite weights with unlimited identical tail slots: from any selection satisfying the required multiplicity, exchange r_Q divisible slots with the highest-weight divisible slots, preserving feasibility and not decreasing the weight; then fill the remaining positions without any constraint. If r_Q>K, the multiplicity is already impossible. If the upper bound is strictly below 1, then no period divisible by Q can occur in a hypothetical irredundant cover, so mark Q forbidden. This implication is valid for each tested Q separately, and all simultaneous eliminations in a round are therefore sound. Repeat with the smaller bank.

All reciprocal weights are rounded **up** to multiples of 10^{-12}: the integer weight of denominator d is ceil(10^{12}/d), computed exactly with BigInt. The totient capacities and divisibility tests use exact integers. The [standalone checker](../code/dyadic-finite-square-cover-wieferich-barrier.cjs) reproduces all rounds; an independent C++ implementation reproduced each exact upper bound and elimination count. At K=248 it reaches, after seven elimination rounds, the strict final upper bound
  940961807564/10^{12} < 1.
This contradicts the necessary union-bound condition and excludes every finite cover with at most K unknown Wieferich owners, irrespective of the actual c or of the phases of the contact classes. Therefore at least 249 unknown Wieferich owners would be required.

This theorem does not address an infinite family of contact classes covering the positive integers: periodicity and the finite lcm argument apply only to finite subfamilies. In particular a positive Haar-measure complement in a profinite model is not by itself a positive-density set of actual squarefree terms.

## 4. Low-order factor splits raise the certificate to 286 unknown Wieferich owners

The rank capacity can be tightened without assuming primality or complete factorization of any cyclotomic value. For an order d, let Φ_d(2)=F₁⋯F_t be any decomposition into pairwise coprime integers F_i≥2. With P₀=6.7×10^15, distinct unknown Wieferich primes of order d have p²≥P₀². Each of their squares divides exactly one of the factors (coprimality). The number of such distinct primes is therefore at most
   Σ_{i=1}^t max{a≥0:(P₀²)^a≤F_i}.
This upper bound is computed with integer multiplication, not logarithmic estimates. We may take the minimum with the earlier generic rank capacity.

A finite list of [188 pairwise-coprime decompositions at orders d≤1200](../code/dyadic-cover-cyclotomic-splits.json) reduces the sum of their generic capacities from 656 to 468. The list was obtained by searching for factors; it makes no unverified claim of primality for any factor. The [refined standalone checker](../code/dyadic-cover-refined-checker.cjs) first constructs all Φ_d(2) exactly through d=1200 by dividing 2^d−1 by the already computed proper-divisor cyclotomic factors, and directly verifies the product and each pairwise gcd in every supplied split. It then recomputes the integer capacity above, checks the capacity census, and reruns the same monotone elimination with K=285 and B=50000. An independent Python exact verification of the factor data and a separate C++ elimination implementation reproduced the capacity census and all twelve upper bounds. At other orders the generic bound remains unchanged. The precise round upper bounds, in units 10^{-12}, are
  1248737632395, 1140399123031, 1104546467292, 1072435450155,
  1061378024578, 1055133570155, 1045894291207, 1036869931322,
  1028325903762, 1016461536370, 1008326096228, 988917717512.
The last is strictly below 1. Thus no finite cover can have at most 285 unknown Wieferich primes, improving the necessary count to **at least 286 unknown Wieferich owners**. Exactly the same finite-cover scope and external search input apply.

For comparison, a finite-cover obstruction need not extend to arbitrary hypothetical order banks. Any finite covering system of exponents by residue classes a_i modulo ord_{p_i²}(2) for distinct odd primes p_i can be realized by a positive odd fixed integer c via the CRT conditions c≡−2^{a_i} (mod p_i²). In particular, if hypothetically there were a finite bank of distinct Wieferich primes of power-of-two orders d_i=2^{j_i} with Σ1/d_i≥1, their phases could be chosen to cover all exponents. Indeed process the dyadic levels increasingly, each time covering as many remaining congruence classes at that level as there are available owners; splitting an uncovered coarser class into its finer descendants preserves its total measure, so a total available capacity at least 1 suffices to finish. The CRT then produces such a c. This sufficient condition makes no assertion that any bank with the required orders and multiplicities exists. It illustrates the distinction between a proved finite obstruction and a general no-cover theorem.

## 5. Exact CRT-overlap and primary Cunningham rank bank: at least 1434 unknown owners

The lower bound for a finite square cover can be raised substantially by combining exact unavoidable overlaps of congruence classes with a larger certified cyclotomic bank. The resulting statement still concerns **finite** covers only.

**Theorem.** On the same explicit Dorais–Klyve search input excluding further base-two Wieferich primes below \(6.7\cdot10^{15}\), every finite square cover of a fixed odd shift requires at least **1434 distinct previously unknown base-two Wieferich primes**. Furthermore, every previously unknown base-two Wieferich prime has true order \(\operatorname{ord}_p(2)\ge1229\).

### 5.1. A self-verifying enlarged rank bank

Use \(P_0=6700000000000000\), \(Q_0=P_0^2\). As in Sections 1–2, unknown owners of exact rank \(d\) give distinct squares \(p^2\mid\Phi_d(2)\), with \(p\ge P_0\). The original generic capacity \(\lfloor(\varphi(d)+1)/105\rfloor\) is always valid. The improved certificate uses exact cyclotomic values through \(d\le6000\). Candidate factors came from the [Cunningham Project's primary tables of November 29, 2026](https://homes.cerias.purdue.edu/~ssw/cun/pmain1126a.txt), supplemented by exact factors from the April 2022 table (the [machine-readable transcription](https://github.com/postvakje/Reformatted-Cunningham-Project-tables) on which the initial extraction was based) and the algebraic Aurifeuilian splits. All used factors are checked arithmetically: reconstruct \(\Phi_d(2)\) by division from \(2^d-1\), verify the exact product and every pairwise gcd of supplied pieces, and verify every flagged prime by PARI/GP's rigorous APRCL test `isprime(p,2)` (not `ispseudoprime`). Thus the source tables supply candidates, not trusted primality, completeness, or capacity claims. Every proven-prime piece has capacity zero; every other piece \(f\) has capacity \(\max\{t:Q_0^t\le f\}\).

The data are in [part 1](../code/dyadic-cover-primary-primebank-1.json), [part 2](../code/dyadic-cover-primary-primebank-2.json), [part 3](../code/dyadic-cover-primary-primebank-3.json); each value is an array of pairs [decimal factor string, prime flag 0 or 1]. A one-piece decomposition may also be used if that piece is prime. There are 2,389 improving rank entries and 4,593 distinct rigorously tested prime pieces. Their generic capacities sum to 17,923, reduced to 2,169 before the next refinement.

There is an additional exact cofactor restriction, applied to every rank through 6000, including those without a supplied decomposition. For each remaining unflagged piece \(f\), remove all prime factors at most \(U=10^7\) with their multiplicities; none is an unknown Wieferich prime. The candidate primes for this trial division can be generated without testing every small prime: an odd prime \(q\mid\Phi_d(2)\) either has \(\operatorname{ord}_q(2)=d\) and hence \(q\equiv1\pmod d\), or divides \(d\). Indeed if \(e=\operatorname{ord}_q(2)\), then by LTE, \(v_q(2^n-1)=0\) for \(e\nmid n\) and otherwise equals \(v_q(2^e-1)+v_q(n/e)\). Möbius inversion using \(2^n-1=\prod_{j\mid n}\Phi_j(2)\) shows that its contribution occurs only at \(d=e\) and \(d=e q^a\), \(a\ge1\). The prime 2 never divides these values.

Let \(g\) be the stripped piece. If distinct unknown Wieferich primes \(p_i\) of exact rank \(d\) have squares dividing \(g\), write \(g=h\prod_i p_i^2\). Since \(p_i\equiv1\pmod d\) and \(p_i\) is odd, we have \(p_i^2\equiv1\pmod R\), \(R=2\operatorname{lcm}(d,2)\). Thus \(h\equiv g\pmod R\). If \(g\) is not a square, \(h\ne1\); all prime factors of \(h\) are greater than \(U\), so \(h\ge U+1\). If \(g\) is a square use merely \(h\ge1\). Let \(h_0\) be the least integer in the residue class \(g\pmod R\) satisfying the pertinent lower bound. Then the capacity of this stripped piece is at most \(\max\{t:Q_0^t h_0\le g\}\), with zero allowed if there is no room for a single such square. Summing over pieces and taking the minimum with the previous generic or piece-capacity bound is valid. Pieces that have already fallen below \(Q_0\) during trial division need no further processing. Squareness and every multiplication and division are tested exactly.

This rough-cofactor refinement removes a further 1,063 abstract slots. Across ranks through 6000 the final refined capacities are strictly below the generic bound at 3,623 ranks, their generic capacities totaling 49,055 and final capacities totaling 32,027. In the entire range \(2\le d\le6000\), the first positive capacity is at \(d=1229\), proving the stated unknown-order lower bound. Stratified by \(a=v_2(d)=0,1,\ldots,11\), the first positive-capacity ranks in this certified range are
`
1229, 1834, 4804, 2008, 1904, 2656, 2752, 2944,
2816, 3584, 3072, none through 6000.
`
In particular unknown ranks twice an odd integer cannot occur below odd part 917, and unknown ranks four times an odd integer cannot occur below odd part 1201. These are lower bounds on possible ranks, not assertions that an unknown prime of a listed rank exists. The known ranks 364 and 1755 are not excluded by a capacity for **unknown** primes.

### 5.2. An exact congruence-overlap inequality

For any finite family of congruence classes with prescribed moduli, its union among residues modulo the lcm has minimum cardinality when every phase is zero. Here is a direct CRT compression proof. Identify the common cyclic group with its prime-power coordinates. Fix all coordinates except one \(q^e\). Each active class in this fibre is one residue class modulo a power of \(q\) (possibly modulo 1); its size is fixed. Their union has at least the largest single class size. Replacing all their phases in this coordinate by zero makes these classes nested and attains that largest size, without changing which classes were active on the other coordinates. It therefore cannot increase the union. Apply this to every prime-power coordinate. CRT supplies the new phases, and the resulting union is exactly the union of multiples of the prescribed moduli. This proves the minimum statement.

In particular, consider any target congruence class modulo \(d\) and a collection of *other* anchor classes whose moduli \(m\) are individually coprime to \(d\). Inside the target class, by CRT (or the substitution \(n=a+dk\)) those anchors are still single congruence classes modulo their original moduli. Their relative covered fraction is at least the density of the union of their zero-phase classes, independently of every actual phase.

As in the earlier certificate, hypothesize at most \(K\) unknown owners and an irredundant finite cover. The fixed candidate periods (all small ordinary primes and the two known Wieferich primes) may be included artificially even if some are absent from the actual cover; choose their extra phases arbitrarily. This can only increase the total covered set. Sort the current fixed candidate periods in increasing order and choose their first at most 16 as anchors, with common lcm \(M\). For a mask of eligible anchors define the exact integer
\[
 U(A)=\sum_{\varnothing\ne J\subseteq A}(-1)^{|J|+1}\frac M{\operatorname{lcm}_{j\in J}m_j}.
\]
This is exactly the number of residue classes modulo \(M\) in their zero-phase union. For a fixed candidate class of period \(d\), use the mask \(A\) of coprime anchors occurring strictly earlier in the sorted fixed list. Its incremental contribution to the covered fraction is at most \((M-U(A))/(Md)\). For an unknown class of period \(d\), take all current anchors individually coprime to \(d\); the same expression bounds its contribution outside the entire fixed union. Summing over unknown classes overcounts possible overlap between them, which is harmless for an upper bound. These statements remain valid for arbitrary phases and repeated periods (anchors are indexed classes). The common denominator is computed exactly and subset inclusion-exclusion by a finite subset transform.

### 5.3. Exact exclusion

The [standalone checker](../code/dyadic-cover-crt-rough-checker.cjs) uses these discounted upper weights, rounded upward to units of \(10^{-12}\) by integer division. It retains the previous largest-prime multiplicity and all monotone prime-power eliminations. In the relaxation use \(K=1433\), cutoff \(B=50000\), and all eligible ordinary and known Wieferich periods, with generic capacities beyond rank 6000. For \(d>B\) allow unlimited abstract tail slots of weight \(\lceil 10^{12}/(B+1)\rceil\) and arbitrary divisibility by tested prime powers. Any finite slot whose discounted weight is below this tail weight can also be relaxed to such a tail slot, so ignoring it in the finite list is safe. At each elimination round recompute the fixed anchor weights and the list of allowed finite slots, sorted by decreasing discounted upper weight. If a power \(Q=q^a\) occurs, at least \(q\) actual classes have periods divisible by \(Q\); hence at least \(r_Q=\max(0,q-t_Q)\) unknown slots do, where \(t_Q\) counts all current fixed candidates divisible by \(Q\). As before take the \(r_Q\) highest-weight eligible divisible slots (using relaxed tails as needed), then the highest-weight remaining \(K-r_Q\) slots, and add the fixed incremental weight bound. This exchange-optimal greedy rule is valid for arbitrary nonnegative weights; it does not require weights to decrease with rank. If the sum is below 1, forbid \(Q\). Simultaneously forbidding each power so certified is sound, and recomputing after the deletions retains every hypothetical actual irredundant cover.

The eleven exact upper bounds in units of \(10^{-12}\) are
`
1080365728659, 1042233777128, 1031734292991,
1028835347669, 1023976123348, 1018388480839,
1014416046384, 1012341921644, 1010549578698,
1006183117575, 999985132343.
`
The last is strictly below 1; the contradiction excludes every finite cover with at most 1,433 unknown Wieferich primes. An independently written Python exact-integer implementation reproduced the rank-capacity census, first possible rank in each stratum and all eleven integer bounds. Hence at least 1,434 distinct previously unknown owners are necessary.

### 5.4. Finite genuine squarefree prime exponents

For prime exponents \(r\), the rank bank also yields exact full-squarefree certificates without factoring the entire shifted value separately. An ordinary prime-square owner of \(2^r-1\) has period \(p d_p\mid r\), impossible for a prime exponent because \(d_p>1\). An ordinary owner of \(2^r+1\) would have \(p\mid r\), whence \(p=r\) and \(d_p\mid2\); the only possible case is \(r=p=3\), where \(2^3+1=9\). At \(r=2\) both values are directly squarefree. No known Wieferich period 364 or 1755 can give either contact at a prime exponent: a minus contact would require that period divide \(r\); a plus contact requires that it divide \(2r\) but not \(r\), which neither known period can do. An unknown Wieferich owner for a minus sign at a prime exponent must have order \(r\) (order one is impossible), and for the plus sign at an odd prime exponent must have order \(2r\) (order two forces \(p=3\), an ordinary prime).

Consequently every prime \(r<1229\) gives squarefree \(2^r-1\), and every prime \(r<917\) other than 3 gives squarefree \(2^r+1\). More generally, among primes \(r\le3000\), direct enumeration of zero capacities at ranks \(r\) and \(2r\) gives 217 certified minus values (largest exponent 1489), 209 certified plus values (largest exponent 1493), and 200 certified simultaneous pairs (largest exponent 1459). These are counts of **certified** exponents, not necessarily all squarefree values in that interval. Both the exact checker and independent implementation reproduce these counts. This is finite evidence, not a fixed-sign squarefree-infinitude theorem.

This result does not rule out an infinite covering of actual integer exponents, does not establish the existence of any unknown Wieferich prime, and does not solve either unrestricted fixed-shift case of Erdős #1102.

### 5.5. Exact full-squarefree certificates for all exponent types through 3000

The same verified rank bank gives a substantially larger finite inventory beyond prime exponents. For any \(1\le n\le3000\), a square owner of \(2^n-1\) has period dividing \(n\); one of \(2^n+1\) has period dividing \(2n\) but not \(n\). Consequently every ordinary square owner is an odd prime divisor of \(n\) (its period is \(pd_p\)). Check these primes by exact modular exponentiation modulo their squares, together with both known Wieferich primes 1093 and 3511 independently of whether they divide \(n\). Any positive square witness settles that value as nonsquarefree.

Otherwise, an as-yet unknown Wieferich owner must have an order \(d\ge2\) dividing \(n\) for the minus sign, or dividing \(2n\) but not \(n\) for the plus sign. Every such rank is in the exact bank through 6000. If all those ranks have zero capacity, this is an unrestricted **finite** squarefree certificate for that specific value. A nonzero rank capacity merely leaves it unclassified; it is not evidence of a square divisor.

The results are:

| Classification for \(1\le n\le3000\) | \(2^n-1\) | \(2^n+1\) |
|---|---:|---:|
| Certified squarefree | 1418 | 1260 |
| Explicit square witness | 737 | 724 |
| Not determined by this rank bank | 845 | 1016 |
| First undetermined exponent | 1229 | 917 |
| Largest certified exponent | 2996 | 2994 |

Both signed values are certified squarefree at 874 common exponents. The [complete exact row inventory](../code/dyadic-squarefree-rows-through3000.json) records all three classes for each sign and the shared certified exponents. The [sibling checker](../code/dyadic-squarefree-allrows3000-checker.cjs) reconstructs the same rank capacities from the proved factor bank in Section 5 and reproduces all 6000 classifications; an independent Python modular-power and divisor enumeration agreed row by row. Verify all the bank's primality flags with the primary checker in Section 5 before using the sibling checker; the latter does not repeat the long primality computation. A separate execution independently reran APRCL for all 1274 marked prime pieces at orders through 1228 and verified every product/coprimality condition there, with zero unproved factors large enough to contain an unknown Wieferich square.

The finite classification neither determines the 1861 unresolved signed values nor proves a fixed-sign infinitude statement.

## 6. Coupled phase masks give a further exclusion at 1450 unknown owners

The preceding weight argument allows incompatible extremes for the joint union of the first anchors and their overlap in new classes. The following finite refinement accounts for both simultaneously and excludes every \(K=1450\) bank with the same proved rank capacities.

At each elimination round retain the first at most 16 fixed anchors as before. Among them take the first \(h=4\) (or fewer when fewer anchors remain), with periods \(m_i\). For each define \(g_i=\operatorname{lcm}_{j\ne i}\gcd(m_i,m_j)\), where the lcm over an empty family is one. Every assignment of actual phases \(a_i\bmod m_i\) can be translated globally to \(a_1=0\), preserving all pair compatibilities. For each other anchor retain only \(a_i\bmod g_i\); this retains every congruence \(a_i\equiv a_j\bmod\gcd(m_i,m_j)\). Enumerate these finite choices, retaining only the distinct masks of compatible pairs. The generalized CRT states that a subcollection has nonempty intersection exactly when all pairs in it are compatible, in which case its intersection density is the reciprocal lcm. Therefore every retained mask determines the **exact** union of every subcollection of these first \(h\) anchors by inclusion-exclusion. A relaxation to fewer anchors when the enumeration range becomes large remains safe; in the reported run the four-anchor set stayed \((6,20,21,110)\), with 12 masks at every round.

For each mask separately, count the exact union of the first \(h\) fixed anchors, rounding upward only at the end of that sum. For each later fixed class of period \(d\), its incremental contribution is bounded by \(d^{-1}(1-\max\{U_0,U_1\})\), where \(U_0\) is the relative lower bound from the aligned zero-phase union of all its earlier individually coprime-to-\(d\) anchors (Section 5.2), and \(U_1\) is the exact relative union of the individually coprime first-\(h\) anchors in this mask. Substitution inside the target class preserves those phases' pairwise compatibility because their moduli are coprime to \(d\). Thus both are valid lower bounds on the fraction already covered. For unknown classes use all eligible fixed anchors for \(U_0\) and again all eligible first-\(h\) anchors for \(U_1\). The two bounds are combined by taking their maximum, not adding them. Count the first \(h\) union only once. Now calculate the same forced-slot relaxed upper weight as before for each mask, taking the maximum over all masks for each tested prime power. A forbidden-power implication is sound only if **all** masks give a weight below one; the checker stops testing a particular forbidden implication as soon as a mask reaches one. This is equivalent to maximizing for purposes of the strict test.

The [phase-mask checker](../code/dyadic-cover-phase-mask-checker.cjs) computes the same exact rank census with the independently verified primary prime bank from Section 5, and gives eight round bounds in units of \(10^{-12}\):
\[
1080745739195,\ 1040589037335,\ 1029482711012,\ 1023614614269,\
1015186796393,\ 1009129569230,\ 1000496964989,\ 971609741978.
\]
The final bound is below one. Hence **at least 1451 previously unknown base-two Wieferich primes** are necessary for any finite square cover of any fixed odd nonzero shift. The finite-mask proof and its implementation were independently audited, and the exact checker reproduced the arithmetic trace on a second execution. The full primary checker in Section 5 ran to completion on 23 December 2026, rigorously verifying all 4593 marked prime pieces via APRCL and reproducing its eleven-round exclusion trace; the phase-mask checker uses that same certified bank. As before, no assertion about infinite covers or unrestricted squarefree infinitude follows.
