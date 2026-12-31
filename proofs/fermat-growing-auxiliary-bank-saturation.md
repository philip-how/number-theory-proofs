# Growing simultaneous auxiliary bank: density-one mixed-ray saturation

31 December 2026. AI-assisted research note checked by a separate AI reviewer. Addendum to the [mixed-prime-ray density note](fermat-prime-mixed-ray-near-saturation-density.md). All symbols and local reciprocity calculations are inherited from that exact theorem; only the exceptional-rank count is sharpened. This gives an unconditional density-one bank for a growing interval of auxiliary primes, with every auxiliary level (including Wieferich auxiliaries), not merely fixed finite intersections. No squarefree-infinitude conclusion.

Fix a finite palette S of dyadic colors s≥0, C_s=2^(s+1), t=|S|. For each odd auxiliary prime ℓ≥5 put h_ℓ=v_ℓ(2^(ℓ−1)−1). Let X tend to infinity and let Y=Y(X) be arbitrary with Y→∞ and Y=o(sqrt X). Then a relative density 1−o(1) of prime r∈[X,2X] satisfy the following SIMULTANEOUS property: for EVERY prime ℓ∈[Y,2Y], EVERY s∈S, and EVERY integer j≥h_ℓ, there exists an actual primitive q|Φ_(C_s rℓ^j)(2) with exact ord_q2=C_s rℓ^j and
    v_ℓ((q−1)/(C_s rℓ^j)) + v_ℓ(v_q(Φ_(C_s rℓ^j)(2))) < h_ℓ.
The witnesses at distinct (r,s,ℓ,j) throughout this whole prime-rank interval are distinct, since r is the larger of the two odd prime divisors of the actual order, ℓ tends to infinity but lies below r, and the dyadic color and ℓ-power recover s and j. Ordinary auxiliary ℓ has h_ℓ=1, giving exact saturated coindex and depth prime to ℓ at every level j≥1; W auxiliary ℓ has the stated near-saturated width h_ℓ−1. These sources need not themselves be W or ordinary.

## 1. Remove only actual imprimitive exceptions

In the previous proof, rather than exclude every r≡1 mod ℓ, remove only r for which ord_r2=C_s ℓ^a for some s∈S and positive a. Indeed the exact valuation law for cyclotomic values, from LTE, says a nonprimitive prime r in Φ_(C_s rℓ^j)(2) must have ord_r2=C_sℓ^j. For a fixed color and ℓ, uniformly over ℓ≥5, the number of these r≤2X is O_S(sqrt X).

For each a, let D=C_sℓ^a. Each actual prime r has r≥D+1, divides 2^D−1, and is 1 mod D. Thus their number is at most O_S(ℓ^a) by the logarithm of that product (a stronger logarithmic denominator is unnecessary), and also at most 2X/(C_sℓ^a)+1 by congruence. No a with D>2X is possible. Sum the first bound for ℓ^a≤sqrt X, a geometric sum O_S(sqrt X) with uniform ratio ≥5. Sum the second for larger ℓ^a≤2X/C_s, again a geometric sum O_S(sqrt X) plus O(log X) for the additive 1 per level. This proves the claimed uniform bound, including the finite palette.

In particular for any fixed auxiliary ℓ the earlier relative lower density improves to max(0,1−t/(ℓ−1)); for a fixed finite bank A it improves to max(0,1−t Σ_{ℓ∈A}1/(ℓ−1)). For any retained r no imprimitive r occurs at any j. The excluded auxiliary ℓ itself never contributes to the earlier exact reciprocity sum, so no further guard is needed.

## 2. Uniform derivative class count for growing Y

For each ℓ∈[Y,2Y], put d_0=ord_ℓ(2), which divides ℓ−1. The previous proof gives at most t forbidden nonzero residues of r modulo ℓ for each reduced class modulo d_0: the exact local factor in color s is r y_s(r)−y_s(1), where y_s(r) is a nonzero function of r mod d_0, including the simultaneous singular case. This remains the derivative used at all levels j≥h_ℓ. Since r≥X>2Y and d_0<ℓ, r is coprime to both ℓ and d_0. Thus at most t φ(d_0) reduced classes modulo M_ℓ=ℓ d_0 fail at any color.

The ordinary Brun–Titchmarsh interval inequality bounds primes in [X,2X] in each such class by O(X/[φ(M_ℓ) log(X/M_ℓ)]). Here M_ℓ≤4Y²=o(X), so the bound applies eventually. Since φ(M_ℓ)=(ℓ−1)φ(d_0), the total failure per ℓ is
    O_t(X/[(ℓ−1) log(X/(4Y²))]).
Summing over primes ℓ∈[Y,2Y], Chebyshev/PNT gives Σ 1/(ℓ−1)=O(1/log Y), so the total derivative exception count is
    O_t(X/[log Y · log(X/(4Y²))]).
Relative to the ∼X/log X prime ranks, this tends to zero: if log Y≤(1/4)log X, then log(X/(4Y²))≥(1/2)log X−log 4 and Y→∞; otherwise log X/log Y≤4, while log(X/(4Y²))→∞ by Y=o(sqrt X). No uniform prime number theorem in these moduli, no exceptional-zero assumption, and no GRH are needed.

The imprimitive exceptions from §1 over the same bank have cardinal O_S(sqrt X · Y/log Y) by the prime count in [Y,2Y]. Relative to X/log X this tends to zero: if Y≤X^(1/4), the bound is O(X^(−1/4)log X) after dividing by π(2X)−π(X); otherwise log X/log Y≤4 and Y/sqrt X→0. Discard these and the derivative exceptions. The exact local reciprocity argument of the main note then provides all the displayed primitive witnesses simultaneously. Their orders prove the asserted disjointness.

## 3. Interpretation

This is a quantitative coprime-rank interaction theorem: for almost every prime multiplier in the interval, every auxiliary prime in a growing bank and all its levels are realized by genuinely native near-saturated contacts. It applies even if all sufficiently large prime-rank Fermat rows have square owners, and even to an auxiliary bank containing those actual Wieferich parents. It does not force a repeated contact in a mixed primitive layer, nor force ordinary valuation one at a saturated source. Ordinary factors in these mixed layers can coexist with the prime-rank owner inherited by the full row. No bridge to unrestricted singleton exclusion is claimed.
