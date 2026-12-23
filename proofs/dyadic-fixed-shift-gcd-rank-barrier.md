# Shift-specific finite square-cover barriers for 3 and 5

**Scope.** A finite-cover result for the four sequences 2^n ± 3 and 2^n ± 5, not a fixed-shift infinitude result. The only external computational input is the published Dorais–Klyve base-two Wieferich search (none other than 1093 and 3511 below 6.7×10^15), as in [the uniform finite-cover barrier](dyadic-finite-square-cover-wieferich-barrier.md). All remaining calculations use exact integer arithmetic.

## The rank filter

Suppose an unknown base-two Wieferich prime p is an owner for the square divisibility p² | 2^n ± c, where c is 3 or 5. Put d = ord_p(2). Since p is Wieferich, ord_{p²}(2)=d. Therefore (±c)^d ≡ 1 mod p², with the sign chosen according to 2^n ≡ ±c mod p². In particular p² divides gcd(Φ_d(2), c^d−1) or gcd(Φ_d(2), c^d+1), the latter needed only for odd d. To see that p² divides Φ_d(2), observe that p² divides 2^d−1, and no proper divisor e of d satisfies p | 2^e−1 by exact order d; hence the factorization 2^d−1 = ∏_{e|d} Φ_e(2) places the entire p-adic valuation in Φ_d(2). Also d=1 is impossible for an odd prime, as it would imply p | 2−1.

Compute every Φ_d(2) through D=50000 by exact divisor-product recurrence, then evaluate the two possible gcds using modular exponentiation. Every tested gcd is strictly less than (6.7×10^15)^2. Consequently no previously unknown Wieferich owner for either sign of either shift can have order at most 50000. This does not exclude unknown ordinary (non-Wieferich) square owners.

## Fixed candidates and finite covers

Since c is odd and n≥1, the terms in question are odd; 2 cannot own a square. If p divides c then p cannot divide 2^n±c. Any finite prime-square covering of all large exponents gives a periodic cover of all integers by the corresponding residue classes. Choose an irredundant subcover. The maximum-prime multiplicity argument in the uniform finite-cover note implies that, if at most K unknown Wieferich primes are used, every prime dividing an actual modulus is ≤K+3. In particular every ordinary prime owner p is ≤K+3, as its period is p ord_p(2).

For every ordinary candidate, compute m=ord_{p²}(2) (either d or pd, where d=ord_p(2)); keep that candidate only when c^m=1 or (−c)^m=1 modulo p². These are necessary membership conditions for either sign. Apply the same test to the two known Wieferich primes 1093 and 3511, independently of the ordinary-prime range. An actual cover for either sign is a subset of these fixed candidates and up to K unknown Wieferich classes. Any remaining unknown Wieferich rank exceeds D, so each such progression has density at most 1/(D+1). Summing all eligible fixed densities and K relaxed tail densities gives an upper bound on the covered fraction.

For c=3, K=43657, the fixed candidate count is 3036 and their total density is bounded above by 0.126866266280. For c=5, K=37777, the count is 2687 and upper bound 0.244470940632. Rounding every density upward in units 10^-12, add K ceil(10^12/(D+1)) / 10^12. The exact resulting integer upper bounds are 999988847137/10^12 and 999995867609/10^12. Both values are below 1, contradicting a finite cover. Thus any finite cover for either sign of shift 3 requires at least 43658 previously unknown base-two Wieferich primes, and either sign of shift 5 requires at least 37778.

## Reproduction

Run `python3 code/dyadic-fixed-shift-gcd-cover-checker.py`. It verifies the exact cyclotomic recurrence, every gcd comparison, the exact prime sieve/order/membership calculation, and both integer density bounds.

An independent rank-filter implementation strips every prime factor whose multiplicative order divides a proper divisor of d from gcd(2^d−1,c^d±1), by repeatedly dividing gcds with 2^(d/q)−1 for each prime q|d. A primitive rank-d prime is not removed by these operations. It independently confirms the same absence through all ranks 2≤d≤50000 for both signs and both shifts. Its largest surviving primitive gcd was 4348114583017 for c=3 (d=3516), and 2213360772835549 for c=5 (d=47236), both far below the square of the external Wieferich cutoff. Independent direct modular-order cycling also reproduced both fixed candidate counts and integer density bounds.

No statement here excludes infinite covers, and no statement proves infinitely many squarefree terms of any fixed shift.
