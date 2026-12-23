# Fixed non-power dyadic shifts in an infinite family of exponent progressions

AI-assisted proof note, 23 December 2026. A finite exact order bank gives an unconditional theorem in infinitely many, arbitrarily large exponent moduli, for the genuine fixed effective shifts c=+3 and c=−3. It does not prove the assertion in every modulus or fixed-shift squarefree infinitude.

## Theorem

There are two disjoint banks A_+ and A_- with 2,130 and 23,982 primes p respectively. Each p in a bank comes with an odd prime r=ord_p(2), and all the 52,224 primes p,r occurring in all pairs are pairwise distinct. For any positive integer m let A_+(m), A_-(m) denote pairs in the corresponding bank for which gcd(pr,m)=1.

For every residue j mod m and any simultaneous list of exact depths e_p≥2 assigned to primes of A_+(m)∪A_-(m), there is an infinite arithmetic progression of positive exponents n≡j mod m with

v_p(2^n+3)=e_p for p∈A_+(m),
v_p(2^n−3)=e_p for p∈A_-(m).

If j is reduced modulo m, this same progression contains infinitely many **prime exponents**. In particular if omega(m)<2,130, then **every** residue class of **every** such modulus (including arbitrary prime powers or moduli supported on up to 2,129 distinct primes) has recurring exact-square witnesses for both fixed shifts. For reduced classes prime exponents can be used. The number retained is at least 2,130−omega(m) for +3 and 23,982−omega(m) for −3 whenever these numbers are positive, with total at least 26,112−omega(m) because all pairs are globally disjoint.

There is also a much larger family of moduli with no restriction on omega(m). For at least 99.6574731305 percent of positive integers m (lower bound for the actual natural density), every reduced class contains infinitely many prime exponents simultaneously exhibiting all 26,112 prescribed exact valuations. Every residue class has an analogous integer progression. The family of moduli not certified by the two banks to have at least one witness per sign has natural density strictly less than 10^(−13,996). Furthermore every positive m<10^14,130 is certified. The omitted family refers only to the finite bank test, not to moduli where the actual property is false.

For m=1, in particular, infinitely many prime exponents n admit simultaneously at least 2,130 distinct odd repeated primes in 2^n+3 and 23,982 in 2^n−3, with arbitrary independently prescribed exact depths. This is finite bank multiplicity, not unbounded multiplicity for every class.

## The exact order bank

Search in primes p=k r+1 in (20,000,000,40,000,000), with r an odd prime and even k in [2,120]. Keep only p for which 2^r≡1 mod p. As r is prime and 2≠1 mod p, the order d_p is exactly r. A candidate belongs to the plus bank if (−3)^r≡1 mod p, or the minus bank if 3^r≡1 mod p; both cannot hold since r is odd. Also require

2^r not congruent to 1 mod p²,       3^(p−1) not congruent to 1 mod p².

The first gives ordinariness for base two at its true order, and the second base-three ordinariness. Every p exceeds every r by the common prime band and k≥2. Choose plus-bank candidates first in deterministic search order (increasing k then r), retaining at most one per r; then choose minus candidates with r still unused. The search yields 39,269 prime pairs with order r, of which 2,130 meet the plus target and 23,982 the minus target and survive both ordinary tests. No candidate of these two target types failed either tested ordinary condition in this search, and no repeats of r occurred in the selected target banks (the uniqueness filter is still enforced). Minimum r values are 254,329 and 186,161, respectively; selected p range from 20,000,159 to 39,998,759. Independent exact checks certify every p/r primality, true prime order, both ordinary congruences, target membership, and disjointness of the entire two-bank pair pool.

At a selected pair write c=+3 for the plus bank or c=−3 for the minus bank. The order-r subgroup <2> is the unique subgroup of that order in the cyclic finite field unit group. Thus (−c)^r≡1 mod p means that −c has a unique discrete logarithm u mod r. Because p>20,000,000, −c≠1 mod p, so u≠0 mod r, i.e. u is a unit.

Base-two ordinariness gives ord_{p^e}(2)=r p^(e−1) for each e≥1 and the full kernel of reduction from depth e to depth one. In particular there is exactly one square phase u_2 mod r p lifting u with 2^u2≡−c mod p². It is nonzero modulo p as well: if p|u_2, raising this square congruence to p−1 and using Euler's theorem modulo p² would give (−c)^(p−1)≡1 mod p², contradicting the base-three ordinary check (p−1 is even). Hence the square phase is reduced modulo r p. Its higher lifts to depth e≥2 preserve this reducedness. Among the p lifts of the depth-e phase to modulus r p^e, exactly one gives valuation ≥e+1 and the other p−1 give valuation exactly e. Choose any allowed lift: its full exponent class modulo r p^e remains reduced.

## Actual CRT for arbitrary supplied modulus m

For every selected pair surviving gcd(pr,m)=1, choose a phase as above for the requested exact depth. Its modulus r p^e is coprime to m and to every other selected pair's modulus. Therefore CRT gives one progression of positive exponents n≡j mod m imposing every exact valuation at once. For n sufficiently large both signed integers are positive. If j reduced mod m then each input phase (including j) is reduced on its modulus, so the resulting progression is reduced, and Dirichlet supplies infinitely many prime exponents.

Each distinct prime divisor of m can remove at most one selected pair across both banks because p,r are globally pairwise distinct. This proves the omega(m) bounds, including the stronger combined count. No coprimality condition on j is needed for integer starts; only the prime-start assertion uses reduced j.

## Explicit modulus densities and threshold

For a pair (p,r), the exact natural density of integers m meeting it (p|m or r|m) equals

a_(p,r)=1/p+1/r−1/(p r)=(p+r−1)/(p r).

These pair-hit conditions are independent in the finite-prime divisibility model because each pair uses disjoint primes; equivalently this is just a CRT count over the product of those primes. Failure of the bank to certify at least one surviving pair for a sign means hitting **every** pair in that bank. Its exact density is therefore delta_sign=prod_{(p,r) in A_sign} a_(p,r). The checker uses integer products of all numerators and denominators and verifies the strict inequalities

2·10^13996·num(delta_+) < den(delta_+),
10^167262·num(delta_-) < den(delta_-).

Thus the union of the two uncertified sets has density at most delta_+ + delta_- < 10^(−13,996). This is solely a statement about the bank's sufficient conditions, not an assertion that an uncertified modulus truly fails.

Furthermore the probability of any one pair hit across both banks is at most the sum of their exact a values. For a simple exact upper certificate, compute

S= sum_all_pairs ceil(10^12 (p+r−1)/(p r)) = 3,425,268,695.

Hence the natural density of moduli hitting no pair is at least 1−S/10^12=0.996574731305. More precisely, the exact all-untouched density is prod_all p factors (1−1/p)(1−1/r), which also gives the union bound used here. On every such modulus the theorem uses the entire two-bank pool.

A modulus hitting all pairs of one sign must have magnitude at least R_sign=prod_{(p,r) in A_sign} r, since r<p and the pair primes are disjoint. The checker computes these exact products (without printing all digits by default): R_+ has 14,131 decimal digits, R_- has 171,413. In particular R_+<R_- and R_+≥10^14,130, so every positive m<10^14,130 certainly has at least one surviving pair on both sides, independent of its number of prime factors. These are finite bank height thresholds, not a total coverage theorem.

## Reproduction

The self-contained checker checks/dyadic-prime-order-progression-banks.cjs deterministically regenerates the two banks, independently verifies trial-division primality and BigInt modular conditions on every selected pair, checks disjointness, and computes the exact product inequalities and rational union-bound numerator. Run

node checks/dyadic-prime-order-progression-banks.cjs

or pass --bank to print all 26,112 rows sorted by c,p. The search uses only integer Number multiplication modulo p≤40,000,000, so products ≤p²<2^53 are represented exactly; all p² tests and product inequalities use BigInt. Sorted row FNV-1a checksum 568e4928e8a2e4cf is an extra reproduction comparison, not used as evidence for primality or orders. The independent bank verification checks all mathematical conditions rather than trusting the sieve/search generator.

Checked summary:
- plus bank 2,130, minus 23,982; total 26,112 disjoint pairs.
- min/max selected p 20,000,159 and 39,998,759.
- min r+ 254,329, r− 186,161.
- R+ first/last 40 digits: 3264084047241365936913162242665145447372 / 1822920603911541637082576922867916976619.
- R+ decimal digits 14,131, R− decimal digits 171,413.
- Sum of rational ceilings at denominator 10^12: plus 662,769,279; minus 2,762,499,416; total 3,425,268,695.
- Bank checksum 568e4928e8a2e4cf.

This is independent of the earlier 10,000-row private bad block for ±3, which used general small-cofactor orders and CRT to synchronize different consecutive offsets. Here *prime orders* remove the small-phase compatibility issue entirely and make the CRT available in infinitely many arbitrary exponent moduli, provided the bank is not blocked by that modulus. No assertion of infinitely many prime-order tame witnesses is made. In particular a modulus can contain one factor from every pair; the finite bank cannot justify all moduli. The result addresses recurring nonsquarefreeness for fixed shifts, not existence of infinitely many squarefree terms.
