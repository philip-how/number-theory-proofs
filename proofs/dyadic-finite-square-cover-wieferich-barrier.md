# Finite square covers of shifted powers of two require at least 249 new Wieferich primes

A **finite square cover** of a nonzero odd integer shift c means a finite set of odd primes P such that for every sufficiently large positive integer n at least one p∈P satisfies p²|2^n+c. The same theorem applies to 2^n−c, by negating c. Since all such contact classes are periodic, covering a tail is equivalent to covering every integer exponent (interpreted by invertibility of 2 modulo p²). For c with v₂(c)=1, reduce after factoring 2 for n≥2 as in the preceding order-bank note; this preserves the finite-cover question after shifting the exponent. Shifts divisible by 4 are deliberately excluded, since they have a trivial square cover for large n.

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
