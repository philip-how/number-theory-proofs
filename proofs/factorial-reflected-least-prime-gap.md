# Least prime factors near the factorial endpoint with an explicit power-scale gap

*AI-assisted proof note. The radical-mass input is the independently kernel-checked abc inequality. The result concerns ordinary prime divisors, not squarefree values and not the remaining fixed-shift property-P cases of Erdős #1102.*

Fix a nonzero integer c. For sufficiently large n put

    M_c(n) = (n!+c)/|c|,

a positive integer; write lpf for its least prime divisor. Every prime divisor of M_c(n) exceeds n, since n!/|c| is divisible by every prime ≤n once n is sufficiently large.

**Theorem.** For each c one has

    liminf_(n→∞) (lpf(M_c(n))−n)/(n/log n)^(2/3) ≤ (81/32)^(1/3).

In each of the two parity classes separately,

    liminf_(n→∞ in that parity) (lpf(M_c(n))−n)/(n/log n)^(2/3)
       ≤ (9/4)^(2/3).

These constants are approximately 1.363 and 1.717, respectively. For c=1 this compares to the unconditional bound of [Gómez Estévez (17 December 2026)](https://hexagonmath.org/2612.03542), which gives infinitely many odd n with ordinary least prime within (2+ε)n/log n of n. The present result uses checked abc for logarithmic prime mass and attains a smaller gap order; it is not an abc-free improvement. The mechanism is a quantitative fixed-coefficient version of the repository's earlier [large exact-once prime mass argument](factorial-large-exact-once-prime-mass.md), followed by Wilson reflection. We make no priority claim for the simple reflection itself.

## 1. A positive-fraction supply of source primes above a fixed threshold

Let s≥1 be a fixed integer and choose one residue class of h modulo s. Set

    F(h)=|c h!−(−1)^h|.

The [effective abc inequality, independently kernel-checked](https://math.mit.edu/~drew/abc/#effectiveabc), applied to c h! and the signed unit, gives

    log rad(F(h)) = (1−o(1)) h log h.

Indeed rad(c h!) has log O_c(h), the other summand is a unit, and log F(h)=(1+o(1))h log h. Applying each fixed positive abc exponent increment before taking its limit to zero proves the assertion uniformly when h≥X tends to infinity. Since the weight of primes of exponent at least two, counted with full multiplicity, is at most twice log(F(h)/rad(F(h))), it follows that

    sum_(p||F(h)) log p = (1−o(1)) h log h.                        (1)

For 0<κ<2√2/(3√s), choose a sufficiently small fixed δ>0 that

    A = κ(1+δ)^(3/2) < 2√2/(3√s).

Consider h in [X,(1+δ)X] in the chosen residue class, and set

    Y = κ ((1+δ)X)^(3/2) log((1+δ)X),  U = floor(t√X),

where t>0 is temporarily fixed. We shall show that a positive fraction of the rows in this interval have a prime p||F(h) exceeding Y, in particular exceeding κ h^(3/2) log h.

Partition the interval into consecutive blocks of length U (with a last possibly shorter block). For each prime p≤Y, charge its first occurrence as a divisor of one of the F(h) in each block with weight log p. Across all these blocks the total first-occurrence weight is bounded by

    (δX/U+O(1)) θ(Y)
      ≤ (δ A/t+o(1)) X² log X,                                  (2)

where θ(Y)=sum_(p≤Y)log p is asymptotic to Y by the prime number theorem.

For each further occurrence, charge it to a preceding occurrence of the same prime in the same block. If these rows are h and h+d, then d is a positive multiple of s. Dividing the two factorial congruences gives

    p | product_(i=1)^d(h+i)−(−1)^d.

Indeed c h! ≡ (−1)^h and c(h+d)! ≡(−1)^(h+d); the signed unit is invertible. This marker is strictly positive for our large rows and has logarithm at most d log((1+δ)X)+O(1). All the primes charged to one pair are distinct, so their total log weight is bounded by this marker's log height.

In a full block the number of permitted starts for a given positive d<U divisible by s is (U−d)/s+O(1). Thus the sum of the lag lengths over all such pairs in a block is

    sum_(0<d<U, s|d) d[(U−d)/s+O(1)]
       = U³/(6s²)+O_s(U²).

The shorter final block can be overestimated by a full block. The resulting total repeat weight is at most

    (δ t²/(6s²)+o(1)) X² log X.                                  (3)

Equations (2)–(3) give an upper bound for even the weight of *all* distinct primes p≤Y dividing these F(h):

    δ X² log X [ A/t + t²/(6s²) + o(1) ].                        (4)

On the other hand (1), and the fact that there are (δ/s+o(1))X permitted rows each with h log h≥X log X, give the lower bound for the total exact-once prime mass

    (δ/s−o(1)) X² log X.

Minimize the coefficient in (4) at t=(3s²A)^(1/3); it becomes t²/(2s²), strictly less than 1/s by the choice of A. It follows that the sum of log p over exact-once p>Y at these rows is bounded below by a fixed positive multiple of X² log X. Each row can contribute only O(X log X), because the sum is bounded by log F(h). Hence a positive fraction of the permitted rows have such a prime. The constants may depend on s,κ,c,δ, but are independent of X.

This quantitative source theorem supplies an explicit *fixed* coefficient below the critical n^(3/2) log n scale. It augments the previous density-one conclusion at that scale divided by an arbitrary diverging factor.

### Uniform density bound by averaging the block origin

There is also a stronger quantitative statement about the source rows. In any interval I of consecutive integers contained in [X,(1+δ)X] of length H with H/√X→∞, for the fixed residue class modulo s, at least a proportion

    max(0, 1 − 3√s κ(1+δ)^(3/2)/(2√2)) − o(1)

of its members have a prime dividing F(h) exactly once and exceeding κ h^(3/2) log h. In particular if H=o(X) and I begins at X, the factor (1+δ)^(3/2) can be replaced by 1+o(1). Covering a long tail with fixed-ratio intervals and then letting δ tend to zero gives the corresponding lower relative natural density at least max(0,1−3√s κ/(2√2)).

To prove the interval assertion, consider any subset S of the permitted rows in I. Partition the integer line into blocks of width U=floor(t√X) with an origin uniformly random modulo U. Charge all distinct p≤Y dividing F(h) for h∈S as above. First-use weight is at most (H/U+O(1)) θ(Y) for every origin, where Y=κ((1+δ)X)^(3/2)log((1+δ)X).

For the repeat weight, the actual total can be bounded above by the sum over all pairs of selected rows hitting the same prime in the same block. For a gap d<U, the probability that both endpoints lie in the same block is exactly 1−d/U. For each positive d divisible by s, there are at most |S| such row pairs even when ignoring the prime constraints. Sum the logarithmic marker bounds and average over the origin. Since

    sum_(0<d<U, s|d) d(1−d/U) = U²/(6s)+O_s(U),

we obtain, uniformly for every S,

    sum_(h∈S) sum_(p≤Y, p|F(h)) log p
      ≤ H X log X (A/t+o(1))
          + |S| X log X (t²/(6s)+o(1)),

where A=κ(1+δ)^(3/2); the first error is negligible because H/√X→∞.

Now let S be the rows for which every exact-once prime is ≤Y; by (1) their total small-prime weight is at least (1−o(1))|S|X log X. Taking t=√(2s) yields

    |S|/H ≤ 3A/(2√(2s))+o(1).

The permitted residue class contributes H/s+O(1) rows, proving the proportion bound. Rows having every exact-once prime ≤κ h^(3/2)log h are included in S. This is an arbitrary-subset estimate rather than a whole-interval mean, and gives a linear density dependence on κ. To pass to relative natural density, partition the range above any fixed sufficiently large starting point into intervals with successive endpoints in ratio 1+δ, or sum backwards from the final cutoff; discard an initial o(N) range, use the uniform little-oh estimates there, and then decrease δ.

### Uniform power-saving exceptional count below the critical scale

The arbitrary-subset estimate keeps an additional advantage when the threshold Y is much smaller than X^(3/2)log X. In particular, for fixed c≠0 and every Y≥2, the checked radical inequality and the same proof imply

    #{X≤n≤2X : all p||n!+c satisfy p≤Y}
       ≪_c Y/(√X log X).                                         (5)

The identical bound holds for F(h)=|c h!−(−1)^h| and for any fixed residue class of n or h. We do not need an asymptotic first-prime estimate uniform in Y: use θ(Y)≪Y, uniformly. On the exceptional subset S the total small-prime weight is at least (1−o(1))|S|Xlog X; take U=floor(√X). The origin-averaged repeat weight is at most (1/(6s)+o(1)) |S|Xlog X. The first-use weight is O(√X Y), including the at most two extra blocks. After absorbing the repeat term, (5) follows with no additive o(X) error. A bound below one means there are no exceptional rows.

More generally (5) holds for the factorial families from the [earlier exact-once note](factorial-large-exact-once-prime-mass.md): let B(n)=product_i (a_i n+b_i)! with fixed positive integral slopes and integral offsets, g a fixed nonzero integer polynomial, and u a fixed nonzero integer. Use F(n)=B(n)+u^n g(n) for sufficiently large n and A_0=sum_i a_i. Its exact-once log mass is (1−o(1))A_0 n log n by the checked radical bound (the common factor and shift have logarithmic height O(n)). Ignore the finitely many prime divisors of u, whose simple weight per row is O_u(1). For every other repeated contact prime, the marker

    [B(n+d)/B(n)] g(n) − u^d g(n+d)

is a nonzero integer for sufficiently large n, of logarithmic height at most A_0 d log X+O(d+log X), uniformly for d≤U. This follows from the exact quotient of factorial products and the fixed polynomial degree; nonvanishing follows from the factorial quotient growing faster than |u|^d times any bounded ratio of the polynomial along this interval. Thus the repeat cost is at most (A_0/(6s)+o(1))|S|Xlog X and is absorbed as before. All constants depend only on the fixed data. For thresholds Y=X^β with 1≤β<3/2, (5) gives O(X^(β−1/2)/log X) exceptional rows, improving the power obtained from the earlier unrestricted mean-mass estimate in this range. This considers primes of valuation exactly one, so the same bound applies if one forbids all ordinary or all odd-valuation prime factors above Y. It does not forbid a private repeated prime.

## 2. Reflection

For any of the unbounded source rows h just obtained, choose a prime p>κ h^(3/2) log h dividing F(h). For large h, p>2h+1 and p>|c|. Set n=p−1−h. Wilson's theorem gives

    n! h! ≡ (−1)^(h+1) mod p.

Since c h! ≡ (−1)^h mod p, this implies n!≡−c mod p. Hence p divides n!+c and therefore M_c(n). We have n<p, n∼p, and n and h have the same parity, since p is odd.

To invert the source inequality, put L=log p. If h≤p^(1/2), then h+1=o((p/L)^(2/3)). Otherwise the inequality p>κ h^(3/2) log h rules out h>(3/(2κ)+ε)^(2/3)(p/L)^(2/3) for every fixed ε>0 and sufficiently large p: the right-hand side inserted into h^(3/2) log h gives (1+positive margin)p/κ, using log h=(2/3+o(1))L at that threshold. Thus in either case

    h+1 ≤ ( (3/(2κ))^(2/3) + o(1) )(p/log p)^(2/3).

Together with lpf(M_c(n))≤p=n+h+1 this proves

    (lpf(M_c(n))−n)/(n/log n)^(2/3) ≤ (3/(2κ))^(2/3)+o(1).

The reflected n are unbounded because p>κ h^(3/2)log h. Take s=1, then let κ increase to 2√2/3, for the unrestricted coefficient (81/32)^(1/3). Take s=2 in either residue class, use the parity preservation, and increase κ to 2/3 for the coefficient (9/4)^(2/3).

Crucially, even a source prime dividing F(h) exactly once need not divide n!+c exactly once after reflection: the higher Wilson digit and harmonic correction intervene. No square-free assertion for M_c(n) itself, and no exclusion of another prime square on its row, follows.
