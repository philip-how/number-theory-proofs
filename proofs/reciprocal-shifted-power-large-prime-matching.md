# Unconditional joint large-prime matching in reciprocal shifted powers

*AI-assisted partial proof, 27 December 2026. The theorem concerns distinct genuine prime divisors, with arbitrary multiplicities, not square owners. Both fixed-shift squarefree-infinitude questions remain open.*

## 1. Actual reciprocal matching theorem

Fix coprime integers a,b≥2, multiplicatively independent. Put

    F_n=|a^n−b|,       G_m=|b^m−a|,

which are nonzero by independence. The same argument works for either fixed signed target in each family (with the same absolute bases): replace b and a in the respective differences by independently signed versions. Fix sufficiently small c0>0, for example 0<c0<1/(32e²), and define Y(n)=n exp(c0 log n/loglog n) for large n (omit finitely many beginning rows).

**Theorem.** On natural-density-one subsets of positive integer exponents in BOTH families, there is a single globally injective assignment of prime divisors p to the retained row labels, satisfying p|F_n or p|G_n as applicable and p>Y(n), with no prime assigned to two different rows even across bases. Separately the same theorem holds on relative-density-one subsets of prime exponents in both families (not asserted that one matching simultaneously achieves both densities).

### Existing inputs and a uniform cross-base bound

By the [unconditional superlinear prime mass theorem](shifted-powers-unconditional-superlinear-prime-mass.md), on density-one rows in each integer or prime sample, the full logarithmic prime valuation mass on p>Y(n) is (1−o(1))log F_n (or log G_n). We only use its large-prime mass, not any assertion about simple primes.

Also, in each family separately, designate for every prime occurring among exponents ≤X one maximal-valuation owner row, resolving ties arbitrarily. The total logarithmic valuation mass on all other rows is O_{a,b}(X^{3/2}). This is the repeated-layer rank-two bound in §2 of the same note. It applies to a full prefix as well as a dyad: an actually repeated supported p^k layer has d_{p,k}=ord_{p^k}(a)≤X and contributes O(X/d_{p,k}) log p away from its maximal owner in the prefix; supported layers of rank ≤D have aggregate log mass O(D^{3/2}) by the short two-generator congruence relation product (using independence). Dyadic summation gives O(X^{3/2}), since all repeated ranks are ≤X. Fixed exceptional primes are harmless.

The needed cross-base estimate is genuinely uniform:

    log gcd(F_n,G_m)=o(X)    uniformly for δX≤n,m≤X,       (1)

for any fixed δ>0. Apply [Corvaja–Zannier, *A lower bound for the height of a rational function at S-unit points*, arXiv:math/0311030v2, Corollary 1, eq. (1.3)](https://arxiv.org/pdf/math/0311030) to the fixed-support rational S-unit pair a^n/b and b^m/a. They are multiplicatively independent for nm≠1: their exponent matrix in the independent bases a,b has determinant nm−1. Both logarithmic heights are O_{a,b}(X). The stated inequality holds with any ε>0 outside finitely many multiplicatively independent pairs, and finite exceptional pairs cannot have both n,m≥δX as X grows. The ordinary integer gcd logarithm in (1) is at most the nonnegative opposite of the sum of local log-minus terms of (1.3) (for good primes valuations agree, and fixed primes dividing ab cannot divide the actual rows by coprimality). Thus it is ≤ε O(X) for all large X, proving (1). For signed targets use signed rational units; absolute-value independence is unchanged.

### Prefix matching with asymptotically full normalized prime mass

Take either sample of exponents ≤X in each family, with size comparable to S_X=X or X/log X respectively. Discard all n<δX, at most O(δ S_X+o(S_X)) labels over both families for fixed δ. In each family discard the o(S_X) additional rows with a nonnegligible fraction of mass at p≤Y(n), by the cited mass theorem; and discard o(S_X) rows that lose a nonnegligible fraction when removing primes whose designated maximal owner is another row of the same family. The latter follows from the O(X^{3/2}) total nonowner mass and log F_n, log G_n≫_{δ,a,b}X on n≥δX. Choose the nonnegligible threshold tending sufficiently slowly to zero. Hence every remaining good row has a candidate prime set consisting only of primes p>Y(n) of which it is the designated owner in its OWN family, with normalized valuation mass at least 1−o_δ(1), where for row i of value M_i the edge weight at p is

    w_{i,p}=v_p(M_i) log p / log M_i ∈[0,1].

By construction each prime is a candidate for at most one row per family. If it is a candidate in BOTH families, the smaller of its two edge weights is at most

    log gcd(F_n,G_m) / min(log F_n,log G_m)=o_δ(1)

by (1). Thus the total candidate-edge normalized weight at any right prime vertex, among the good rows, is at most 1+o_δ(1), including single-family candidates.

For any subset R of good row labels, its total incident weight is at least (1−o_δ(1))|R|. Each neighboring prime can carry at most 1+o_δ(1) of that weight, so its neighbor set has size at least (1−o_δ(1))|R|, with error uniform over R. Hall's deficiency formula now gives a matching missing at most o_δ(S_X) good labels.

The unrestricted graph on all finite-prefix labels and all high divisors p>Y(n) contains this candidate graph. Its maximum matching therefore misses at most O(δ S_X)+o_δ(S_X) labels. Let δ→0 after X→∞; the deficiency in the full graph is o(S_X). This proves in particular that the two families' large factors can be chosen disjoint despite cross-base overlap, without having to prove most cross-base gcds involve disjoint primes.

### Global matching

The full high-divisor graph is fixed (threshold Y(n) is row-dependent, not prefix-dependent), with every left-row vertex of finite degree. Insert labeled rows in increasing exponent order (two labels per exponent). At each stage the union of the finite left rows' neighbors is finite, so ordinary finite matching theory applies. Start with an empty matching and maintain a maximum matching of each prefix. On adding a new row vertex v, maximum cardinality can increase by at most one. If it increases, Berge's augmenting path criterion gives an augmenting path for the old matching in the enlarged graph. This path MUST start at v on the left: an augmenting path starting at any old unmatched left vertex could not use the newly inserted unmatched v internally, since every internal left vertex of such a path is entered by an edge of the existing matching and hence is matched. A path starting at an old unmatched row would therefore have existed entirely in the old graph, contradicting maximality there. Augment from v in the increasing case; do nothing if maximum size stays the same. Augmentation can reassign primes at old matched rows, but keeps every one of those rows matched and leaves every old unmatched row unmatched.

It follows that the set of permanently matched labels in any finite prefix is exactly the set matched when that prefix finished inserting, hence has the maximum-prefix cardinality. Its deficiency through exponent X is o(S_X) by the finite Hall proof; in particular the matched labels have density one separately in each family. For the actual limiting assignment, enumerate the countable permanently matched labels v_1,v_2,... . At infinitely many stages after v_1 is inserted, some one of its finitely many neighboring primes is used; pass to that infinite subsequence of stages. Within it pass to an infinite subsequence after v_2's insertion with v_2's assignment constant, and continue recursively. Taking the resulting stable choices (or a diagonal subsequence of stages tending to infinity) assigns one prime to every permanently matched label. Any two choices coexist in all sufficiently late stages of the corresponding nested subsequence, and hence are distinct because each stage was a matching. This proves the global theorem; no compactness inference from deficiency alone is needed. No statement about a chosen prime's ACTUAL order lift or valuation two is implied.


## Scope

The theorem removes a potential combinatorial obstruction to choosing distinct genuine large prime divisors across reciprocal families. It gives no condition on their square depth and does not exclude arbitrary singleton squares, prescribe the globally fixed second p-adic digits, or solve a fixed-shift case of Erdős #1102.
