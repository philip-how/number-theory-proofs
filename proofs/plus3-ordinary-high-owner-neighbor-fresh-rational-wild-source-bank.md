# Actual same-shift neighboring fresh wild-source bank at every high ordinary +3 square owner

31 December 2026. Direct original-row arithmetic, not projection primes. A symmetric rational Fermat-quotient difference at an actual ordinary owner forces many genuinely fresh prime factors in actual neighboring +3 rows, with full wild component at the original owner. This strengthens simple local source identities to a density/count theorem avoiding every original factor and a growing small-prime palette. It is not an exclusion of high singleton owners; the new factors need not themselves repeat.

## Statement

Let n→∞ and p>n be an actual ordinary prime-square owner p²|N_n=2^n+3, ordinary meaning Q_p(2)≠0 in F_p, Q_p(x)=(x^(p−1)−1)/p mod p for local units. No restriction on other square factors of N_n. For any fixed 0<c<1/2 put B=c log n. Fix any epsilon∈(0,1−log2), e.g. 1/10.

For at least
    (1−epsilon−log 2−o(1)) n/log n
distinct prime offsets r∈[epsilon n,n−1], both actual neighboring rows N_(n+r), N_(n−r) are coprime to N_n, and AT LEAST ONE of those two rows contains a prime l>B with Q_p(l)≠0. In particular it is a genuinely fresh actual +3 contact prime, not an artificial projection prime, and its multiplicative order modulo p² has full p-primary part.

Among these neighbors there are at least
    ≫_{epsilon,c} (loglog n)² / loglogloglog n
distinct such fresh primes l (truncate small iterated logs if desired). All constants and o(1) can be uniform in the actual p>n, since its only input is the true depth≥2 and Q_p(2)≠0. No hypothesis on p being the sole repeated owner, on cofactor squarefreeness, or on relation between p and n other than p>n.

## 1. Many prime offsets disjoint from every original factor

For any q|N_n, q≥5 (since N_n odd and prime to 3). Put d_q=ord_q(2)>1. A prime offset r has q|N_(n±r) iff d_q|r, equivalently d_q=r. Then q≥r+1≥epsilon n. Each q|N_n can therefore forbid at most one prime offset in the selected interval and every such q contributes log q≥log(epsilon n). The number of forbidden offsets is at most
    log N_n / log(epsilon n) = (log2+o(1)) n/log n.
The prime number theorem gives (1−epsilon+o(1))n/log n prime offsets in [epsilon n,n−1]. Hence at least the asserted lower count are good, meaning BOTH neighbors are coprime to N_n, including their nondivisibility by p. For each such r, 2^r−1 is nonzero modp: if d_p=r then r would already be forbidden. Also n−r≥1. This argument uses true q factors at any depth and does not assume a singleton.

## 2. Exact symmetric wild difference

At a good r, using 2^n≡−3 modp² gives
    N_(n+r) ≡ 3(1−2^r) modp²,
    N_(n−r) ≡ 3(1−2^(−r)) = −2^(−r) 3(1−2^r) modp².
Both p-units; divide to obtain
    N_(n+r)/N_(n−r) ≡ −2^r modp².
Additivity of Q_p on p-units (including rational units; Q_p(−1)=0) gives the exact identity
    Q_p(N_(n+r))−Q_p(N_(n−r)) = r Q_p(2) modp.          (1)
In particular the left side is nonzero, and takes pairwise distinct values as good prime r ranges through the chosen interval, because r<n<p and Q_p(2)≠0. Factoring both genuine neighboring rows, its left side equals
    sum_{l} [v_l(N_(n+r))−v_l(N_(n−r))] Q_p(l),
with the sum over their actual factors (all p-units). Every such factor is automatically outside original N_n.

## 3. A growing small-prime palette cannot supply all differences

We use an explicit classical p-adic linear-form bound only at the SMALL prime l, not at large owner p. Uniformly for every l≥5 and 1≤m≤2n,
    v_l(2^m+3) ≪ l log(2n).                              (2)
For completeness, apply Kunrui Yu, p-adic logarithmic forms and group varieties II, Acta Arith.89 (1999), 337–378, displayed consequence of Theorem 1 on p337 and hypotheses (1.2),(1.9), primary PDF https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf#page=1 . Inputs are rational l-units 2, −3 with exponents m,−1 and nonzero 2^m/(-3)−1; multiply by the l-unit −3 to recover (2) on normalized valuation. If l≡3 mod4 take Q; if l≡1 mod4 adjoin i (exists in Q_l) to satisfy the stated condition; global degree at most2, local e=f=1. Yu's coefficient is O(l/(log l)^2) times max(h(2),log l) max(h(−3),log l) log(2n); the height factors are both O(log l), giving (2). Primes 2,3 never divide the positive rows. Thus the constant in (2) is absolute.

Suppose for a good r no prime l>B in either neighbor has Q_p(l)≠0. Then (1) is supported only on primes l≤B, each integer difference of valuations in range |e_l|≤C l log(2n) by (2). The number of possible coefficient tuples (and hence values of this sum modp, regardless of the wild digits) is at most
    prod_{5≤l≤B prime}(2 C l log(2n)+1).
Its logarithm is at most
    theta(B)+pi(B)(loglog n+O(1))
      =(2c+o(1)) log n
by PNT and B=c log n. Since c<1/2, the number of possibilities is n^(2c+o(1))=o(n/log n). As the right side of (1) is injective on good offsets, at most this many good offsets lack a fresh source prime l>B. This proves the main count, with no assertion on whether such l is repeated or simple in its own neighboring row.

## 4. Count distinct fresh source primes across the neighboring rows

A supporting l for +3 has d_l=ord_l(2)≫(log l)^2, elementary rank-two collision bound pointwise: 2^i(-3)^j for 0≤i,j≤small const log l are distinct signed integers by unique factorization, and all differences have magnitude<l for sufficiently small const, so distinct modulo l; as -3 belongs to the base subgroup, all these residues lie in a group of cardinality d_l. For l>B this gives d_l≫(log B)^2.

For any fixed such l, its contacts in either neighboring family as r varies occur in a single residue class for r modulo d_l (separately for + or − offsets). If the class is nonreduced, at most one PRIME r occurs, since any such r must equal the fixed gcd of the residue and modulus. For reduced class and d_l≤sqrt n, Brun–Titchmarsh bounds its prime r count by O(n/(phi(d_l) log n)). Using the elementary phi(d)≫d/loglog(3d), and monotonic growth of d/loglog(3d) for large d, this is at most
    O( n/log n · logloglog(3B)/(log B)^2 ).
If d_l>sqrt n, integer progression count is O(sqrt n+1), dominated by the same bound for B=c log n. The two signs only double it. Therefore each particular prime l>B can supply at most the displayed number of relevant prime offsets. Divide the lower offset count from §3 by this upper capacity to obtain
    # distinct l ≫ (log B)^2/logloglog(3B)
       ≍ (loglog n)^2/loglogloglog n.
Every counted l is genuinely fresh, actual fixed +3 contact in [1,2n), and carries Q_p(l)≠0. The estimate is not on projection primes or on a model of local residues. It does not ensure these l are square-capable to base 2, because Q_p(l) concerns the cross-logarithm at p, not their own base-2 Wieferich status; nor does it prevent the original high p² contact.
