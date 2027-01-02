# All-height actual native rank-power coindex exclusion by Sierpiński covers

2 January 2027. AI-assisted elementary specialization and quantitative adaptation of classical Sierpiński covering constructions. This excludes an explicit arithmetic family of *actual* native prime factors at every height and all binary colors, on constructed genuine prime ranks. Unlike derivative/radix markers it requires no bound on the two-power exponent or numerical coindex. It does not exclude general coindices and does not prove squarefree infinitude.

## 1. Statements

For each integer J≥3 there exists an odd modulus M_J and a reduced residue A_J modulo 2M_J, with
    log M_J ≤ exp(C_0 (log J)^2),                          (1)
where C_0 is an absolute constant, such that every sufficiently large prime rank r≡A_J mod 2M_J satisfies
    1 + 2^a r^j  is composite for every integer a≥0 and 1≤j≤J.     (2)
The finite covering primes are all factors of M_J; specifically r>largest covering prime suffices in (2). Moreover the conclusion holds for 1+2^a r^j m whenever m>0 is an integer whose residue modulo M_J lies in H_J=<2> ⊂ (Z/M_J)^×. This is an actual coset screen, permitting multipliers with arbitrarily many odd prime factors and unbounded height; no bound on m or a is assumed. For example any product of primes congruent to 1 modulo M_J belongs to this family.

Consequently, for every fixed J and every such prime rank r, all genuine native divisors of rank 2^(s+1)r in the plus color 2^(2^s r)+1, for *every* s≥0 simultaneously, avoid coindices
    k=r^(j−1)·2^b·m,   1≤j≤J, b≥0, m mod M_J∈H_J.
Indeed the claimed native prime would be p=1+2^(s+1)r k=1+2^(s+1+b)r^j m, contradicting primality. The same prime-shape exclusion holds for any actual contact with r|p−1, independent of sign or base. It excludes even ordinary native divisors, hence squareones.

There are two useful growing-rank consequences:
* For every sufficiently large X, take J=floor(exp(c sqrt(log_3 X))) for a sufficiently small fixed c>0. Then there are X/(log X)^(1+o(1)) or more genuine prime ranks r∈[X,2X] with the above screen for all 1≤j≤J and every a≥0; the constructed M_J satisfies M_J=(log X)^o(1).
* There exists an unbounded sequence of genuine prime ranks r with such a screen for all 1≤j≤exp(c' sqrt(loglog r)) and every a≥0, for an absolute c'>0. This second statement uses classical Linnik's theorem on the least prime in a reduced progression. It does not assert a density at those more rapidly growing J.

The construction also covers infinitely many exponents j>J: for each v_2(j) among the covered valuations, it suffices that its odd part is not divisible by the product of the auxiliary primes assigned to that valuation. This does not cover every possible rank-power exponent j.

## 2. Covering class construction

Put S=floor(log J/log 2). For every 0≤s≤S choose a finite nonempty group of odd auxiliary primes Q_s, all groups disjoint and each group product >J, with every q used satisfying
    q ≤ C_1 (log J)^2.                                 (3)
This is elementary by Chebyshev's lower bound ∑_{p≤Y} log p≫Y. Take Y=C_1(log J)^2, large absolute C_1. Greedily partition the odd primes up to Y into groups, stopping each group as soon as its product exceeds J. Each consumes at most log J+log Y of total logarithmic prime mass, and S+1=O(log J) groups cost O((log J)^2). Thus sufficiently large C_1 supplies all groups.

Fix one pair (s,q), q∈Q_s. Put T=s+q+2. For every i=0,1,...,q−1 use Bang–Zsigmondy's theorem to choose an odd primitive prime divisor ℓ_{s,q,i} of
    2^(q·2^(s+i+3))−1.
The index is >6, so a primitive divisor exists and
    ord_{ℓ_{s,q,i}}(2)=q·2^(s+i+3).
All these primes are distinct because their orders are distinct (the q groups are pairwise disjoint, and i distinguishes the dyadic order within each group). None is a Fermat factor, whose order would be a pure power of 2. The group F_ℓ^× is cyclic and its size is divisible by 2^(s+i+3); choose an element ξ_{s,q,i} of exact order 2^(s+1). Prescribe a rank residue
    r ≡ ξ_{s,q,i} · 2^(−i·2^T) mod ℓ_{s,q,i}.            (4)
This residue is nonzero. No choice of prime r is made yet.

Take any positive j with v_2(j)=s and q∤j, and any nonnegative a divisible by 2^T. Writing a=2^T v, choose i (0≤i<q) satisfying v≡i j mod q, possible since q∤j. Then ξ_{s,q,i}^j=−1 because j/2^s is odd, and
    r^j 2^a ≡ −2^(a−i j·2^T) ≡ −1 mod ℓ_{s,q,i}.
The last exponent is divisible by q·2^T, a multiple of the exact tame order because s+i+3≤T. Thus ℓ divides 1+r^j2^a for every a with v_2(a)≥T (including a=0). This is an entire tail covering, for all j with the indicated 2-adic valuation and q condition, from a single finite family of q primitive primes. Auxiliary-prime reuse across different j having the same v_2(j) is precisely why the modulus grows only exp(O((log J)^2)) in logarithmic size.

To cover the lower a valuations, set T_max=max_{s,q} T. For each 0≤l<T_max choose one actual prime divisor f_l of the Fermat integer 2^(2^l)+1. Such primes exist without a squarefreeness assumption, are odd, distinct across l, with exact order 2^(l+1), and distinct from every ℓ above. Prescribe
    r≡1 mod f_l.
Whenever 0≤v_2(a)<T_max (a positive), using l=v_2(a) gives 2^a≡−1 mod f_l, hence f_l|1+r^j2^a for EVERY positive j, with the same rank residue at this Fermat prime. For any j≤J choose s=v_2(j) and then q∈Q_s with q∤j (the product of the whole group exceeds J). If a is not covered by the initial Fermat congruences, then 2^T divides a for that pair, so the preceding tail cover works. This proves the covering property for all a≥0, j≤J.

Every CRT congruence has a nonzero residue at a distinct odd prime. Their product M_J together with r≡1 mod2 defines the reduced residue A_J. If m mod M_J is in H_J, then 2^a m modulo M_J equals 2^{a'} for some nonnegative a' (choose any representative modulo ord_{M_J}(2)); applying the already established cover for a' gives a covering prime dividing 1+r^j2^a m. All such integers are larger than r, which may be chosen larger than every covering prime. This proves (2) and its coset extension. The same reasoning with any choice of v_2(j)≤S and at least one q∈Q_s not dividing j proves the supplementary infinite-j statement.

This construction is adapted from the elementary primitive-order covering method in Filaseta, Finch and Kozek, *On powers associated with Sierpiński numbers, Riesel numbers and Polignac's conjecture*, JNT 128 (2008) 1916–1940, §4, author's preprint https://people.math.sc.edu/filaseta/papers/SierpinskiEtCoPapNew.pdf, pp.17–20 (checked). Their goal was two distinct factors for simultaneously many powers of a Sierpiński number; the present weaker one-cover goal permits the simpler order-ξ choice and a prime multiplier. Here the congruences are shared across all j with the same 2-adic valuation except a group-product multiple, and their size is tracked for the native coindex application. The classical result itself and Bang–Zsigmondy are not novel here. Classical Selfridge's 78557 cover also gives a simpler single-power coset exclusion: primes (3,5,7,13,19,37,73), respective exponent residues 0 mod2,1 mod4,1 mod3,11 mod12,15 mod18,27 mod36,3 mod9 cover all 36 residue positions, M=70050435, and r≡78557 modM. The construction above avoids dependence on any fixed known composite Fermat numbers and handles arbitrarily many rank powers.

## 3. Explicit CRT modulus and the number of prime ranks

For the Fermat-prime bank,
    ∑_(l<T_max) log f_l ≤∑_(l<T_max) log(2^(2^l)+1) ≪2^T_max.
For each pair (s,q),
    ∑_(i=0)^(q−1) log ℓ_{s,q,i}
       ≤ log2 ∑_(i=0)^(q−1) q·2^(s+i+3)
       ≪ q·2^(s+q+3).
All auxiliary q≤Y=C_1(log J)^2, their number is ≤Y, S=O(log J), and T_max≤S+Y+2. Hence
    log M_J ≪ Y²·2^(S+Y+O(1)) ≤ exp(C_0 (log J)^2)
for an absolute C_0. The bound includes no hidden dependence on which primitive primes or Fermat factors were chosen. This gives (1).

For the many-rank version choose J as in §1, with C_0 c²<1/2. Then
    log M_J ≤ exp(C_0 c² log_3 X)=(log_2 X)^(C_0 c²)=o(log_2 X).
Thus 2M_J=(log X)^o(1), and the entire bank of covering primes lies below X for large X. The Siegel–Walfisz prime number theorem uniformly in reduced classes up to any fixed power of log X gives
    #{X≤r≤2X prime, r≡A_J mod 2M_J}
      ∼ X/[φ(2M_J)log X] ≥ X/(log X)^(1+o(1)).
The uniformity applies to any chosen (possibly noncanonical) covers and reduced classes from this construction. This proves the first quantitative consequence.

For the second, for each J choose one additional prime q_0>max(J,largest covering prime), by Bertrand bounded by twice that maximum (increasing J does not hurt the log M_J budget), and impose r≡−1 mod q_0. The resulting class modulo 2M_J q_0 is reduced; every positive r in it exceeds all covering primes and tends to infinity as J→∞ because r≥q_0−1≥J. Classical Linnik gives a prime r in this class with log r ≪ log(2M_J q_0) ≤ exp(C_2(log J)^2). Hence loglog r ≤ C_3(log J)^2, and J≥exp(c' sqrt(loglog r)) for a fixed c'>0 after enlarging constants, as claimed. This gives infinitely many genuine increasing prime ranks after passing to a subsequence. No claim of a good lower density accompanies this stronger J range.

## 4. Limitations

These covers use only actual arithmetic of prime candidates, so their exclusion is valid even for unknown Wieferich primes of arbitrarily high valuation and for every binary color. The excluded family contains coindices built from rank-prime powers and arbitrary multipliers in an explicitly constructed residue subgroup; such multipliers may have huge prime support, not just short radix descriptions. It does not include arbitrary coindices with residue outside this subgroup, nor arbitrary exponent j beyond the stated cover condition. The main high-native singleton sector remains. No implication of positive squarefree density or fixed-shift squarefree infinitude is asserted.
