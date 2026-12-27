# Unconditional arbitrarily large simultaneous prime-factor banks on prime exponents

*AI-assisted proof note. The exponents and coefficients here are genuine integers, with a fixed finite family of exponential sequences. The factors are distinct primes, with individually exact but not freely prescribed valuations. No assertion that these valuations exceed one is made. In particular this is not a solution of Erdős #1102, or of the density-one compositeness problem for shifted exponentials.*

## Theorem

Fix an integer a≥2 and a nonempty finite menu of pairs of integers (A_i,B_i), i=1,...,s, satisfying

    A_i>0, B_i≠0, gcd(A_i,B_i)=gcd(a,B_i)=1.
    C_i=A_i a+B_i ≠ 0,
    and either C_i<0 or C_i>0 and C_i does not divide a²−1.

Write F_i(n)=A_i a^n+B_i, which is positive for all sufficiently large n. Then for every m≥1 and every finite excluded prime set E there is a positive integer modulus M and a reduced residue class u modulo M, together with mutually disjoint finite sets S_i of m distinct odd primes outside E, and positive integers h_(i,p) for p∈S_i, such that for every sufficiently large prime exponent r≡u modulo M,

    v_p(F_i(r))=h_(i,p)  for all i and p∈S_i.

Each of the chosen primes has a reduced tame exponent phase: its contact class modulo ord_p(a) is prime to that order. The valuations may also be simultaneously stabilized at every other chosen prime across all families, including valuations zero. Thus the prime exponents satisfying the displayed simultaneous factor-count lower bound have positive lower relative natural density among the primes, depending on the data and m.

In particular, take a=2 and any finite menu of positive odd integers c≥3. The theorem includes simultaneously every fixed sequence

    2^r+c, 2^r−c, c 2^r+1, c 2^r−1.

Indeed their respective constants C_i are c+2, 2−c, 2c+1, and 2c−1; the second is negative and the others exceed a²−1=3. Consequently the minimum of their numbers of distinct prime factors is unbounded on a common infinite set of prime exponents. For any fixed such finite menu of s families it is at least a positive constant times (log* r)/s for infinitely many prime r, where log* is the number of natural-log iterations needed to reach a bounded fixed threshold. The latter growth rate uses the classical unconditional Linnik theorem on the least prime in a reduced class; the qualitative theorem uses only Dirichlet and elementary congruences.

The theorem is distinct from the conditional density-one compositeness theorem of [Järviniemi and Teräväinen, *Composite values of shifted exponentials*, Adv. Math. 429 (2023), 109187](https://doi.org/10.1016/j.aim.2023.109187), which assumes GRH and an average number-field Brun–Titchmarsh hypothesis. We make no priority claim for the qualitative prime-factor abundance assertion.

## 1. A universal avoidance class for the prime-exponent factors

For each row type i and odd prime exponent r sufficiently large that F_i(r)>0 and r>|C_i|, let V_i(r) be the product of the full prime-power factors p^{v_p(F_i(r))} of F_i(r) for which r does not divide d_p=ord_p(a). The order is defined at every prime factor because gcd(a,B_i)=1. This includes p=2 if it divides F_i(r), with d_2=1 for odd a. All omitted factors are at primes with r|d_p, and therefore p≡1 mod r. Also p=r cannot divide F_i(r), because by Fermat's little theorem F_i(r)≡C_i mod r and r>|C_i|. Consequently

    V_i(r) ≡ F_i(r) ≡ C_i (mod r).                              (1)

We choose one fixed integer D, divisible by 2, such that every sufficiently large prime r≡−1 modulo D has V_i(r)≠C_i for all i. If C_i<0, positivity suffices and no local condition is needed. Suppose C_i>0. If there is an odd prime p|C_i of order d_p>2, impose r≡−1 mod d_p. Since a≡−B_i/A_i modulo p (p∤A_i by gcd(A_i,B_i)=1), the contact class is n≡1 mod d_p. The classes 1 and −1 are different because d_p>2, so p does not divide F_i(r), and cannot divide V_i(r) either.

Otherwise every odd prime factor p of C_i has d_p≤2. Since C_i does not divide a²−1, choose some p|C_i with t=v_p(C_i)>v_p(a²−1), possibly p=2. If p is odd, impose r≡−1 mod p, still with r odd. The difference

    F_i(r)−C_i=A_i a(a^(r−1)−1)

has valuation exactly v_p(a²−1) by LTE on (a²)^((r−1)/2), since (r−1)/2 is prime to p and p∤A_i a. As this is strictly less than t, v_p(F_i(r)) differs from t. If p=2, then a,A_i,B_i are all odd. Impose r≡−1 mod 4; the same identity, now with (r−1)/2 odd, gives valuation exactly v_2(a²−1)<t. Thus the row valuation differs from that of C_i at p. In these depth-deficit cases V_i(r) has valuation at p no larger than the row valuation, which is strictly less than t, so again V_i(r)≠C_i.

Take D to be the lcm of 2 and all the local moduli just chosen over the finite menu. All their specified residue classes are −1, so they are compatible and the resulting class is reduced. For each i, by positivity, (1), and V_i(r)≠C_i, we have

    V_i(r) ≥ r+C_i                                               (2)

for sufficiently large r in this one reduced class: any positive integer congruent to C_i mod r other than C_i itself must be at least C_i+r when r>|C_i|. The same is true in every reduced refinement of this avoidance class. No estimate on the number of Wieferich primes, or on the sizes of individual prime factors, is used.

## 2. Simultaneous exact stabilizing induction

Adjoin 2 to E. At an initial sufficiently large prime r_0≡−1 mod D, chosen larger than all primes in E and all |C_i|, fix the valuation of every p∈E at every F_i(r_0). For p|a the valuation is zero throughout and there is nothing to adjoin. For each p∤a put H_p=max_i v_p(F_i(r_0)) and adjoin ord_{p^(H_p+1)}(a) to the lcm modulus D. The refined class r≡r_0 remains reduced because all prime factors of this order are at most p, which is less than r_0. Moreover the residue of a^r mod p^(H_p+1) is fixed throughout this class, so all the indicated valuations are fixed exactly.

Inductively suppose the current reduced class modulo M_j (a refinement of the initial avoidance class) preserves the valuations of every excluded and every previously selected prime across the entire finite menu. Let r_j be a positive prime representative known to lie in the class at which all those fixed valuations hold. Let P_j be the set of all these primes. Choose the next row type i in cyclic order. The product of all its factors supported on P_j is fixed throughout the class and at most F_i(r_j). By Dirichlet choose a prime r_{j+1} in the current class exceeding all the following: max_i F_i(r_j), max_i|C_i|, all primes of P_j, and r_j, with enough additional margin that r_{j+1}+C_i>F_i(r_j). Hence (2) guarantees a prime p in V_i(r_{j+1}) outside P_j. This p is odd because 2 was excluded. By its membership in V_i, r_{j+1} does not divide d_p, and p is not r_{j+1} by (1). The lifted period ord_{p^(H+1)}(a), where H=max_k v_p(F_k(r_{j+1})), divides d_p times a power of p (by the elementary prime-power order formula); thus it is relatively prime to the prime exponent r_{j+1}. Adjoin this lifted period to M_j and refine the residue class to r≡r_{j+1} modulo the resulting lcm M_{j+1}. The new class is reduced, still refines all earlier conditions, and fixes exactly the valuation of p at every F_k, since all these valuations are at most H. In particular H≥1 and p is a genuine new selected factor of the chosen F_i. Its tame contact class is reduced because the contact at prime r_{j+1} is prime to d_p.

This induction can be continued through any prescribed number of selections, cyclically across the finite menu. After sm steps each family has its own assigned set of m distinct prime factors, all mutually disjoint, with their exact positive valuations frozen in one reduced class; the other valuations of these primes are frozen as well. Dirichlet guarantees infinitely many prime exponents in this final class, and the prime number theorem in fixed progressions gives relative natural density 1/φ(M) for the class. The theorem follows.

## 3. Effective, slowly growing banks on a sequence of prime exponents

For completeness an explicit rate of growth on infinitely many actual prime exponents follows from Bertrand's postulate and Linnik's theorem (the least prime in any reduced residue class modulo q is at most K q^L for absolute constants K,L; see [Xylouris, *On Linnik's constant*, arXiv:0906.2749](https://arxiv.org/abs/0906.2749)). Fix the finite menu and excluded set. Start the induction at r_0 as above. Suppose at step j the reduced class is modulo M_j and r_j is the chosen positive prime in it. Choose a fixed positive constant C depending on the menu and a, such that every F_i(r) is positive and at most C a^r for r≥r_0 (enlarging r_0 if needed). Also choose C so large that 2 C a^r exceeds all the lower thresholds required in §2 apart from M_j. By Bertrand choose an auxiliary prime q strictly greater than max(M_j, 4 C a^(r_j), max P_j) and at most twice that maximum rounded up to an integer. This q is coprime to M_j. Impose the additional reduced condition r≡−1 mod q, and solve the combined class modulo M_j q by CRT. Every positive prime in it is at least q−1, hence exceeds all the required bounds and preserves the old class. Linnik supplies such a prime r_{j+1}≤K(M_jq)^L. The auxiliary condition is needed only to pick this representative: do not include q in the new permanent lcm unless it happens to divide the selected p's period.

At the chosen new factor p and maximal valuation H≥1, we have p^H≤C a^(r_{j+1}), and hence p^(H+1)≤(C a^(r_{j+1}))². Therefore

    M_(j+1) ≤ M_j (C a^(r_(j+1)))².

Since r_{j+1}>4 C a^(r_j), the sequence grows at least geometrically for a large enough starting r_0 and Σ_{t≤j}r_t≪r_j. It follows inductively that log M_j=O(r_j), with constants depending only on the fixed initial construction and menu. Also max P_j≤max(max E, C a^(r_j)), since every selected prime is a factor of at least one earlier positive row. The auxiliary q therefore has log q=O(r_j). Linnik's upper bound now gives

    r_(j+1) ≤ exp(K_1 r_j)

for some fixed K_1>0 independent of j. With a sufficiently large fixed log* threshold, two natural-log iterations of r_(j+1) are at most r_j. Thus log* r_j≤2j+O(1). Each representative r_j after j selections lies in the corresponding refined class, so all earlier assigned prime factors are present on the row; each family has at least floor(j/s) of them. This proves the claimed unbounded growth on infinitely many prime r, in fact

    min_i ω(F_i(r)) ≥ (log* r)/(2s) − O(1)

along the constructed prime sequence.

## 4. Scope and optional local-depth distinction

For p∤2aA_iB_i, let b_i=B_i/A_i be a nonzero rational unit and define native depths s_a=v_p(a^(p−1)−1) and s_b=v_p(b_i^(p−1)−1), interpreting the rational valuation in the usual way. At a reduced prime exponent phase r≠p, the local p-adic decomposition of the cyclic subgroup shows: if s_a≠s_b then v_p(F_i(r))=min(s_a,s_b). Indeed the two (p−1)-powers have valuations s_a (because p∤r) and s_b respectively after subtracting 1, and their difference has the smaller valuation; division by units in passing from those powers to F_i(r) preserves the depth by LTE. If s_a=s_b, the deeper congruence may or may not hold, and the induction freezes whatever true valuation occurs. Thus neither the reduced-phase bank nor the rate of growth asserts that any assigned depth is two. This construction addresses unconditional abundance of distinct true prime factors at prime exponents, not their squarefreeness or eventual nonsquarefreeness.

## 5. Identical exact-depth prime banks in reciprocal families

For the four signed row types with a=2 and positive odd c≥3, the same prime banks can also be transferred to the corresponding reciprocal-base rows

    c^m+εa    and    a c^m+ε,          ε∈{−1,+1}, a=2,

respectively from a^r+εc and c a^r+ε. The transfer works simultaneously for every member of a fixed finite menu of c and signs, with one prime exponent m in all the reciprocal-base rows. More precisely there are two fixed reduced residue classes, one for each prime exponent variable r and m, such that on every pair of sufficiently large primes in these classes, the assigned prime banks for the original families recur at the SAME exact valuations in their corresponding reciprocal families. In particular there is a Cartesian product of positive relative prime-density classes with these shared factor banks.

To see this, choose a prime r_* in the original final class, sufficiently large that it exceeds every assigned p. For each assigned p with exact depth h in its designated row, the reduced phase implies gcd(r_*,ord_p(a))=1; by choice p≠r_* and r_* odd. Let L be the lcm over all assigned primes of ord_{p^(h+1)}(a), p, and 2. Every prime factor of L divides one of the tame orders, one of the assigned primes, or 2, so gcd(r_*,L)=1. Take the reduced class m≡r_*^(−1) mod L; in particular m is odd and p∤m at all the assigned primes.

For a direct row a^(r_*)+εc=p^h t with p∤t, we have c=−ε a^(r_*)+εp^h t. Odd m and the binomial expansion mod p^(h+1) give

    c^m ≡ −ε a^(r_* m) + m(−ε a^(r_*))^(m−1) εp^h t   (mod p^(h+1)).

By the inverse congruence, a^(r_* m)≡a mod p^(h+1). Every factor of the coefficient of p^h in the second summand is a p-unit. It follows that v_p(c^m+εa)=h exactly. For an inverse-coefficient row c a^(r_*)+ε=p^h t, use c=−ε a^(−r_*)+p^h t a^(−r_*) modulo p^(h+1), with the same binomial expansion and a^(−r_*m)≡a^(−1). Multiplying by a gives v_p(a c^m+ε)=h exactly. The congruences apply to every positive m in the indicated class, in particular all its prime exponents. The original exact depths hold for every sufficiently large prime r in the original class, independently of m, so the asserted Cartesian product follows from Dirichlet and the prime number theorem in fixed progressions. No relation between the sizes of r and m is required. This adds an unconditional simultaneous reciprocal factor-bank assertion, not a square-depth or squarefree-translation theorem.
