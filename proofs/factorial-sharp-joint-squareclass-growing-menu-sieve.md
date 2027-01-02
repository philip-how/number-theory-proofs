# Sharp joint squareclass sieve for shifting factorials and growing menus

2 January 2027. AI-assisted proof note deriving a quantitative strengthening from Y. Jiang, Y.-K. Lau and Z. Tang, [The quadratic large sieve on dyadic intervals, Theorem 1.1, arXiv:2612.48721v1](https://arxiv.org/abs/2612.48721) (30 December 2026). The cited inequality is a recent preprint input, not reproved here. The earlier [ordinary large sieve theorem](factorial-pseudosquare-kernel-sieve.md) and [multiscale improvement](factorial-higher-power-kernel-hecke-sieve.md) do not depend on this preprint.

## Theorem (using the cited inequality)

Fix a finite menu C of distinct nonzero signed integer shifts. For large n put B_c(n)=n!/|c|+sgn(c). Let 0<δ<1/3, ε>0 with 2/3+δ+ε<1, and
```
D = floor(exp(δ (log X)^2/loglog X)).
```
After discarding O_(C,δ,ε)(X^(2/3+δ+ε)) physical rows n∈[X,2X], every finite signed rational product of B_c(n) on retained rows, with arbitrary integer exponents and arbitrary number of sources, has positive squarefree kernel either 1 or greater than D. Here the positive squarefree kernel of a positive rational number records primes with odd net valuation, including negative valuations.

The separate individual-kernel theorem just cited handles the exact-power exceptions and gives stronger one-label bounds. It does not address small joint products that are not any individual class. Up to the named preprint input, this doubles the earlier permitted exponent δ<1/6; the individual and local-rank consequences of the earlier theorem transfer with the new δ. It does not exclude arbitrary intermediate square divisors. The individual-kernel problem was already treated more sharply using the earlier uniform class recurrence in [this note](factorial-sharp-quadratic-sieve-parity-kernel.md); the new assertion here concerns unrestricted joint products.

## 1. Actual character profiles

For large n, n!/|c| is divisible by every prime q≤n, and by 8, so B_c(n) has no prime constituent ≤n. Let d be the positive squarefree kernel of an arbitrary signed rational product on rows n∈[X,2X], and let σ be the product of the signs of its individual normalized values, each raised to its signed integer exponent. In the q-adic unit group for each odd q≤X, the product is congruent to σ modulo q. Its ratio to d is a rational square that is a q-adic unit. Thus d is rough (its prime factors exceed X), and
```
(d/q)=(σ/q) for every odd prime q≤X.
```
It follows by multiplication that (d/s)=(σ/s) for every odd squarefree X-smooth integer s. The proof works for both σ=±1 and negative exponents; no quadratic reciprocity approximation is needed.

## 2. Squarefree multiscale test sets

Take T=D and u=log T/log X, so u∼δ log X/loglog X. We construct a set S of odd squarefree integers s≤T with all prime constituents ≤X and
```
log(T/|S|) ≤ (1+o(1))u log u = (δ+o(1))log X.
```
This modifies the repeated-prime test construction in the earlier multiscale proof by requiring distinct primes.

Choose an even integer k=u(1+1/log u)+O(1). Write L=floor(log X), S0=ceil(kL−log T), m=floor(S0/k), R=S0−km. For large X, m∼log X/log u, 0≤R<k, and all disjoint bins
```
I_j=(exp(L−j−1), exp(L−j)],     0≤j≤2m+1
```
lie below X and above X^(1−o(1)). The prime number theorem gives at least c exp(L−j)/log X odd primes in every bin, with c>0 constant. The lower bound is uniform because both bin endpoints tend uniformly to infinity and the endpoint ratio is e.

There are at least (2m+1)^k/(km+1) ordered assignments (j_1,...,j_k) in [0,2m]^k whose entries sum to km. Indeed the central coefficient of (1+x+...+x^(2m))^k is a sum of squares of the symmetric coefficients of the half power, and Cauchy–Schwarz gives this bound. Add one to the first R entries to get an injective family of assignments summing to S0 in [0,2m+1]^k.

For each assignment, choose each prime in its bin, avoiding previously chosen primes. Each bin has X^(1−o(1)) primes, far more than k, so after decreasing c by a constant factor every coordinate still has at least c exp(L−j)/log X choices. The resulting ordered tuple count per assignment is at least e^(−1)T(c/log X)^k. Distinct assignments are disjoint, and at most k! tuples give the same prime product. Each product is odd and squarefree, and at most exp(kL−S0)≤T. Therefore
```
|S| ≥ e^(−1)T [c(2m+1)/log X]^k / [(km+1)k!].
```
Taking logarithms and using k∼u and m∼log X/log u proves the claimed loss. All estimates are for fixed δ>0.

## 3. Inventory by the named quadratic large sieve

The cited preprint's Theorem 1.1 has absolute bound 25(M+N) times the squared coefficient norm on a dyadic interval of odd squarefree test integers n, summed over dyadic squarefree integers m. Choose one dyadic bin [N,2N) containing a subset S' of S of maximum cardinality. Then N≤T and |S'|≳|S|/log(2T).

For each σ separately take a_s=(σ/s) on S' and a_s=0 otherwise. Every d≤D with the profile from Section 1 contributes |S'|² to the quadratic-sieve sum over its dyadic bin. The norm of a is |S'|. Summing over dyadic bins of d≤D gives
```
# {such d} ≤ 25 sum_M (M+N)/|S'| ≪ D log(2D)/|S'|
           ≪ [D/|S|] log²(2D) = X^(δ+o(1)).
```
Here D=T. Any partial endpoint bin can be enlarged as all summands are nonnegative. The sign bucket count costs at most two. No (MD)^ε term occurs because the named inequality is lossless on dyadic intervals; such a term would be too large at this height.

## 4. Pruning actual source rows

For each nontrivial candidate d>1 in this inventory choose one prime constituent p|d. For each such selected p and each fixed c∈C, discard all actual rows n∈[X,2X], n<p, with p|n!+c.

For fixed p,c, consecutive actual hit rows n,n+h satisfy
```
prod_(i=1)^h (n+i) ≡ 1 mod p.
```
The monic polynomial of degree h after subtracting 1 has at most h roots; starts n are distinct modulo p because n<p. Gaps h≤R0 contribute O(R0²), and longer gaps at most X/R0. Taking R0=ceil(X^(1/3)) gives O(X^(2/3)) hits. Consequently the union of discarded rows is O_(C,δ,ε)(X^(2/3+δ+ε)).

If any signed rational product on retained rows had nontrivial d≤D, its chosen p would have odd net valuation in the product. It must therefore divide at least one actual input value, contradicting retention of that source row. This unrestricted-product argument requires no bound on the number of labels or exponents.

For each individual positive shift eliminate also exact squares B_c(n)=u², equivalently n!=c(u²−1). The published polynomial-factorial counting theorem of Bui, Pratt and Zaharescu ([arXiv:2204.08423](https://arxiv.org/abs/2204.08423), Theorem 1.1) gives O_c(X^(33/34)) exceptions; negative shifts cannot give exact squares because B_c(n)≡7 mod8. Each cofactor after dividing by an actual square contains its odd kernel. This proves the theorem, including every stated exception. In particular, δ<31/102 permits a choice of ε giving total O_C,δ(X^(33/34)) discarded rows.

## 5. Scope and rank consequences

The physical-gap argument in the [earlier kernel theorem](factorial-pseudosquare-kernel-sieve.md) is unchanged: shared primes of two distinct normalized rows divide c_i times the intervening factorial product minus c_j. Thus a retained block of length κ sqrt(log X/loglog X), for small κ depending on C and δ, has private odd factors of size >sqrt(D) in every row-shift label. All labels in the block are independent over F_2, and all previous robust rank and model-error bounds hold with the new δ. In particular the sieve applies to arbitrary rational products, not just actual powers of one row.

This is a further necessary height restriction on genuine square divisors; it supplies no upper bound on the abundance of arbitrary isolated repeated prime factors. It is not a solution of Erdős #1102.


## 6. Sharp moving endpoint and polynomially growing menus

The [earlier sharp individual-kernel note](factorial-sharp-quadratic-sieve-parity-kernel.md), Sections 2–4, constructs odd squarefree X-smooth tests in [T,2T) with size ≫Tρ(log T/log X), using Hildebrand's smooth-number asymptotic and a uniform square contamination estimate. Its de Bruijn asymptotic gives, with L=log X, l=log L and T=exp(tL²/l) for t bounded away from zero and infinity,
```
−log ρ(tL/l) = tL + [t(log t−1)+o(1)] L/l.
```
Here t=δ when using the named Jiang–Lau–Tang dyadic result with T=D, and t=2δ when using the unconditional ordinary primitive-character large sieve with T=D². In the ordinary case quadratic reciprocity converts the prescribed signs into the primitive character modulo d; a fixed sign can be absorbed into the coefficients. Dyadic summation in the first case and polylogarithmic multiplicity factors in either case contribute exp(o(L/l)). Thus the inventory count is at most
```
X^t exp([t(log t−1)+o(1)]L/l).
```
At t=1/3 the candidate count times X^(2/3) is o(X), and the same holds for
```
t = 1/3 + λ/l,       λ < (1+log 3)/3.
```
This is a joint-product endpoint; the existing individual theorem is stronger for its own distinct quantifier.

For a growing signed menu C_X with |c|≤X^α, fixed 0<α<1, normalization still gives integral n!/|c| divisible by every prime ≤n and by 8: each prime dividing c is ≤X^α and its factorial valuation exceeds the possible O(log X/log q) denominator loss uniformly. Let R be the number of different rational ratios c'/c from the menu. For p>X, at each row n<p there can be at most one contacting shift c, since their nonzero differences have absolute value ≤2X^α<p. Label the contact rows by these shifts. Consecutive hits n,n+h of colors c,c' force the polynomial product_(i=1)^h(n+i)−c'/c to vanish modulo p. For each ratio there are at most h roots. Gaps ≤H cost O(RH²); larger gaps cost O(X/H). Thus each selected p hits at most O(min(X,X^(2/3)R^(1/3))) labels, with at most one per physical row. Pruning offending labels rather than entire rows preserves the argument for arbitrary joint signed products.

For a full-size menu of m≍X^α, R≤m², these observations give three endpoint regimes. Write t=t_0+λ/l, where λ<t_0(1−log t_0) in each:
- Whole physical rows, retaining every menu shift, for α<1/2: t_0=(1−2α)/3.
- Relative-density-one retention of the entire label rectangle (knowing some individual labels may be removed): t_0=max(α,(1+α)/3).
- Retaining a proportion 1−o(1) of the menu at every physical row: t_0=α, since each selected p can hit at most one label there.

All these joint conclusions apply to unrestricted signed rational monomials in the retained labels, not merely to products within one row. The same-row conclusion can remove the exact-square labels as well: the prior [uniform class recurrence](factorial-quadratic-kernel-moving-shift-gram-recurrence.md) bounds the entire polynomial-height menu's exact normalized squares over the dyad by O(log² X) (and a single row by O(log X)). For sparse menus use their actual size and ratio count; moving endpoint statements with m=X^(α+o(1)) require the log error to be o(L/l), although strict leading-coefficient thresholds need no such precision.

## 7. Growing-label individual bounds, distinct from the joint sieve

The same prior quadratic uniform recurrence bounds O_A(log² X) labels per fixed signed squareclass even for shifts of height X^A, A arbitrary fixed. For X^β-smooth positive squarefree c≤X^A, β<1, normalized values remain integral with all constituent primes >n. Such menus contain X^(A−o(1)) labels per row: take products of fixed k>A/β distinct primes in (X^(A/k)/2,X^(A/k)]. The candidate count above, multiplied by the recurrence, gives density-one individual label retention for any δ<1+A using the named quadratic inequality, or 2δ<1+A classically. More generally for m=X^(α+o(1)), the strict threshold is t<1+α. The same argument at a single row gives pointwise menu-proportion retention for t<α. These growing-label quantifiers allow coefficients greater than one, but do not give any assertion about a fixed positive shift beyond the prior individual theorem.

For fixed higher r, the [radical Hecke inventory](factorial-higher-power-kernel-hecke-sieve.md) gives X^(2φ(r)δ+o(1)) candidate classes, and the [prior higher recurrence](factorial-growing-normalization-kernel-field-recurrence.md) gives polylogarithmic multiplicity for each class. Thus the analogous individual label-density threshold is 2φ(r)δ<1+α when the menu has X^(α+o(1)) labels per row. No sharp Dickman estimate for restricted number-field prime sets is required for that leading threshold.

None of these conclusions exclude an arbitrary isolated repeated ordinary or native prime in the intermediate-height range. They are joint class and moving-menu restrictions, not fixed-shift squarefree-infinitude.
