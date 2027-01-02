# Joint native coindex deficits and literal predecessor-tree growth from prime-tuple sieves

2 January 2027. Actual simultaneous native factor restrictions without any maximal coefficient or owner-height assumption in the box theorem. The tree theorem strengthens the separate target-height distribution by controlling descendants of almost every original prime rank. Neither uses a conjectural distribution of Wieferich primes.

Throughout r∈[R,2R] is prime. Every actual nonseed factor of 2^r−1 or 2^(2^s r)+1 has odd part of its order r (except isolated imprimitive seed/rank factors handled separately). Such primes have p≡1 mod2r. Write k=(p−1)/(2r), a positive integer including the entire even and odd coindex residue; we do not normalize away higher binary color factors.

## 1. Arbitrary anisotropic joint coindex boxes

For any fixed m≥1 and positive real K_1,...,K_m≥1, the number of prime r∈[R,2R] for which there exist m pairwise distinct primes
    p_i=1+2r k_i,     1≤k_i≤K_i
is
    <<_m R prod_i K_i / (log R)^(m+1).                          (1)
No upper height bound on the K_i is needed. One may restrict these candidates to actual primitive divisors, actual W squareowners, different specified signed colors, or several factors of one sign. This is a joint ambient candidate upper bound and therefore applies to all these more arithmetic subsets.

Proof. For each tuple of distinct positive integer k_i, sieve the m+1 linear forms r and 1+2 k_i r. For a sieve prime ell>2(m+1), exactly m+1 distinct residue classes are excluded unless ell divides
    D=prod_i k_i · prod_{i<j}|k_i−k_j|,
which is nonzero. At such a bad ell the forbidden count is still at most m+1. The local upper-product correction is bounded by
    (1−(m+1)/ell)^−1 ≤ (1−1/ell)^(-2(m+1)).
Ignore all smaller sieve primes, changing only a constant depending on m. Use bounded-dimension upper sieve weights at level R^1/4 with sieve primes up to R^eta, for sufficiently small fixed eta depending on m. The weight remainder is O_m(R^1/4 (1+log R)^O_m(1)), since each squarefree modulus has at most (m+1)^omega(d) forbidden CRT residue classes. This remainder is absorbed by the main upper bound (which is at least R/log^(m+1)R). All prime values exceed the sieve cutoff; errors depend on forbidden residue counts, not the coefficients' largest values. Mertens gives the uniform tuple upper bound
    <<_m R/(log R)^(m+1) (D/phi D)^C_m.                        (2)

To average its correction over boxes, for any fixed a>0 the nonnegative squarefree divisor expansion of (n/phi(n))^a has local coefficient (1−1/ell)^−a−1=O_a(1/ell). Summing multiples yields
    sum_{n≤X} (n/phi n)^a <<_a X
by convergence of the product of 1+O_a(ell^−2). Also D/phi D is at most the product of these ratios for each k_i and each |k_i−k_j| separately. On the product box (using integer floors), define the difference weight to be zero at equality. For a positive difference d≤max(K_i,K_j), there are at most 2 min(floor K_i,floor K_j) ordered pairs with that absolute difference; hence the average of every fixed positive power of the ratio for a nonzero difference is O_a(1), uniformly for anisotropic boxes. The individual coordinate average has the same bound. Apply generalized Hölder to this finite set of coordinate/difference weights, with all moments chosen sufficiently large in terms of m, to see their product has bounded average. Restricting to distinct tuples cannot enlarge the positive numerator. Summing (2) over the boxes proves (1).

## 2. Joint actual deficits and factorial moments

Take any m fixed disjoint actual primitive-prime categories at the same rank r, for instance odd order r (minus at odd exponent) and orders 2^(s+1)r for finitely many distinct plus colors s. Alternatively require actual repeated/W owners in each category; distinct exact order categories are then still disjoint. Let k_i(r) be the smallest common coindex (p−1)/(2r) of any available prime in its chosen category, infinity if none. Define
    eta_i(r)=max(0, log((log r)/k_i(r))),
with infinity giving eta_i=0. For every nonempty subset I of the categories and every t_i≥0 (i∈I), (1) gives the genuinely joint bound
    #{r∈[R,2R] prime: eta_i(r)>t_i for all i∈I}
           <<_m exp(−sum_(i∈I)t_i) R/log R.                   (3)
Indeed k_i(r)<exp(−t_i)log(2R); if any cutoff below one the event is empty. This strengthens separate coordinate tails to their product, without independence assumptions on actual coindex minima.

In particular for every fixed 0<lambda<1,
    sum_{R≤r≤2R, r prime} ( exp(lambda sum_i eta_i(r))−1 )
           <<_(m,lambda) R/log R,                            (4)
by expanding prod_i [1+integral_0^{eta_i} lambda exp(lambda t) dt], integrating (3) over each nonempty subset, and observing each individual exponential integral converges for lambda<1. Thus the entire joint deficit has bounded exponential moment of every fixed rate below one, not merely a rate divided by the number of categories through a Hölder bound. Dyadic summation in r gives reciprocal-weighted joint deficit moment O_(m,lambda)(log log R). These distributions apply whether or not squareowners exist in a given category, and do not assert fullness of any category.

Likewise if N_K(r) denotes the number of any desired actual primitive factors with common k≤K at rank r, possibly pooled across all colors, its m-th falling factorial moment over prime r in the dyad is O_m((K/log R)^m), by counting ordered distinct tuples as in (1) (sum the upper bounds per tuple instead of taking union). This controls the chance of finding many distinct low-coindex native squareowners jointly.

## 3. Actual rooted trees: product lower growth along all paths

Let T be any fixed finite rooted tree with m≥1 edges. An actual prime-rank embedding assigns to the root a prime r and to every other vertex v a DISTINCT odd prime p_v whose actual odd order part d(p_v) is the prime p_parent. (The theorem also permits merely the congruence relation p_v≡1 mod2p_parent and distinctness.) Write
    p_v=1+2 k_v p_parent,    k_v≥1.
The labels may have any native square depths, or none. Under eventual simultaneous failure on prime ranks of both fixed shifts 2^r±1, every sufficiently large prime r has a full binary actual W tree of every fixed depth, since its plus/minus primitive W primes are disjoint and exact odd rank gives unique parent. This is a necessary premise, not an established failure.

For every fixed ε>0, on a relative-density-one set of prime roots r, EVERY such actual embedding of T satisfies
    prod_{v nonroot} k_v > (log r)^m / (log_2 r)^(m−1+ε)        (5)
for all large r in that set. In particular for a path of h edges, every final descendant obeys
    p_h > 2^h r (log r)^h / (log_2 r)^(h−1+ε).
No upper bound on individual descendant height is assumed; the argument only counts the bad tuples which would violate the stated lower bound.

Proof. On [R,2R] let K=2 (log(2R))^m/(log_2 R)^(m−1+ε), which exceeds the bad product cutoff for every r in the dyad once R is large. For a fixed tuple of edge coindices with product≤K, every vertex is the fixed linear form f_v(r)=a_v r+b_v given by the recursion above (a_root=1,b_root=0). Along each path,
    a_v=prod_path (2k_w)≤2^m K,     b_v/a_v=sum_path 1/a_w≤m.
Thus all coefficients and all pair determinants a_v b_w−a_w b_v are O_m(K²). If any determinant is zero, the forms are proportional by a positive reduced rational a/b with a,b≤2^m K. Either they are identical, contrary to distinct vertex labels, or their prime values p_v,p_w would be different and satisfy b p_v=a p_w, implying p_v|a, p_w|b. Both primes are >R≫K; impossible. Hence only tuples with all pair determinants nonzero need be considered.

For these tuples sieve the m+1 forms simultaneously. As in (2), the only exceptional local primes (apart from the ignored bounded initial primes) divide the product E of all nonzero slopes and absolute pair determinants, with E≤(C_m K)^C_m. The generic local sieve bound and correction give
    <<_m R/(log R)^(m+1) (E/phi(E))^C_m
      <<_m R/(log R)^(m+1) (log_3 R)^C'_m,
where Mertens gives E/phi(E) << log log(3E) and K is polylogarithmic in R. Any inadmissible forms (all residues forbidden locally) contribute no primes beyond that small local modulus; ignoring bounded small primes is harmless for the upper bound. Uniform CRT error is absorbed as before.

The number of ordered m-tuples of positive integers with product≤K is at most C_m K(1+log K)^(m−1), by induction summing 1/d over the first coordinate (or standard divisor counting). Therefore union over all bad tuples contributes at most
    << R/(log R) · (log_3 R)^C'_m /(log_2 R)^ε
       = o(R/log R).
PNT gives the relative-density-one claim on the dyad, and summing dyads gives it globally. The descendant path lower bound follows by repeatedly discarding the +1 in its recursion. For a general tree the product of its leaf labels has the corresponding lower estimate from multiplying recursions: every edge k appears at least once in the product (with multiplicity the number of leaves below that edge), so the normalized leaf product divided by r^(#leaves) is >2^m prod k. Thus (5) also controls the total physical growth of a full binary tree, not only one edge.

This result transforms the global W prime-rank target rarity into a separate necessary height-growth constraint along EVERY fixed actual predecessor tree from almost every prime root. The final unrestricted trees can grow faster than this bound; no contradiction or fixed-shift squarefree-infinitude theorem is asserted.
