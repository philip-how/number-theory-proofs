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


## Simultaneous fixed-shift menu: 192 signed integers

A separate deterministic finite bank uses the same prime band, but assigns witnesses jointly across the menu
```
C = { c in Z : 2 <= |c| <= 100 } \ {2,4,8,16,32,64}.
```
There are 198 signed integers before excluding the six positive powers of two, hence 192 in C. The positive powers of two have no tame witness using an odd prime order r, because −2^j is not in the odd-order subgroup containing 2. The negative powers −2^j are included: their tame log is j, a nonzero unit modulo the large prime r; their target ordinary test follows from base-two ordinariness and 1≤j≤6<p (also checked directly). This separate menu bank does not rely on the ±3 banks of the preceding theorem.

**Theorem.** There exist 36 prime-order witness pairs for each c in C, globally pairwise disjoint across all 6,912 pairs (both p and r), with p ordinary for base 2 and for |c| and target −c in the order-r group. For any m≥1 and residue class j mod m, retain exactly the assigned pairs with gcd(pr,m)=1. For any choice of depths e_(c,p)≥2 on all retained pairs, there are infinitely many positive exponents n≡j mod m such that
```
v_p(2^n+c)=e_(c,p) for every retained pair (c,p,r).
```
If gcd(j,m)=1, there are infinitely many **prime** exponents with these same simultaneous exact valuations. In particular every class modulo any m with omega(m)≤35 supports at least 36−omega(m) distinct odd exact-depth witnesses for *each* of these 192 signed shifts, simultaneously. Across all shifts the retained total is at least 6,912−omega(m). This is an integer progression statement for arbitrary j, a prime progression statement for reduced j.

For at least density 0.998819528951 of positive integer moduli m, no assigned pair is removed and the full 6,912 exact valuations are simultaneously available in every class (prime exponents in reduced classes). The moduli not certified by this finite bank to support at least one witness for all 192 shifts have density strictly less than 10^(−210). Every positive m<10^213 is certified. These describe the finite bank's sufficient condition, not a necessary condition.

**Exact construction.** Search the same 39,269 pairs p=k r+1 with p prime in (20,000,000,40,000,000), r odd prime, even k in [2,120], and 2^r≡1 mod p. Enumerate by increasing k, then r. Discard base-two nonordinary pairs (2^r≡1 mod p²) and keep only the first remaining pair for each r. The resulting prefiltered bank has 39,175 candidate pairs. Its r primes are distinct by design; p primes are distinct because two different r values in this range dividing p−1 would have product exceeding p−1. Every p>20,000,000 and r<20,000,000, so the entire pair pool is mutually disjoint.

For each c in C, make a candidate list of those pairs for which (−c)^r≡1 mod p, in original pool order. The checker computes x^r mod p for x=1,…,100 by multiplicativity, after evaluating the residues only for primes ≤100. Since r odd, the criterion is x^r≡1 for c=−x and x^r≡−1 for c=x. Sort the 192 lists by increasing length, ties by increasing integer c. Greedily select the first 36 entries of each list not previously assigned to any shift and passing |c|^(p−1) not congruent to 1 mod p². All 192 lists successfully fill. The number 36 is optimal *within this particular prefiltered pair pool*: c=9,18,36,72 have identical target lists of exactly 144 pairs, independently checked, so no globally disjoint assignment could give all four more than 36 each. This does not claim global optimality with other prime ranges/orders or different pool prefilter.

For every selected pair, an independent exact loop verifies trial-division primality, shape, pairwise p/r disjointness, both ordinary checks, and target membership, using BigInt rather than the search's floating Number representation (which only multiplies integers whose products are below 2^53). The proof of reduced exact phases and CRT from the preceding ±3 theorem applies literally with 3 replaced by |c|: −c≠1 mod p since c≠−1 and |c|≤100<p. If the unique square exponent u_2 mod rp were divisible by p, raising 2^u2≡−c mod p² to p−1 would contradict |c|^(p−1) not congruent to 1 mod p². Thus u_2 is nonzero modulo both primes r,p, and all exact-depth lifts stay reduced. The global disjointness allows selecting one residue for every retained pair without compatibility loss, and Dirichlet applies after adding the base modulus's reduced class.

**Exact density and height bounds.** Each modulus prime factor removes at most one pair globally. For an individual pair (p,r), the exact natural density of hit moduli is a=(p+r−1)/(pr). For a fixed shift c the exact density of moduli hitting all 36 assigned pairs is delta_c, the product of all 36 hit densities, by finite CRT. The checker computes integer numerator and denominator for every c and verifies
```
192 * 10^210 * num(delta_c) < den(delta_c)
```
hence the uncertified union has density less than 10^(−210). It independently sums ceil(10^12 a) over all pairs, obtaining 1,180,471,049. Therefore the natural density of moduli hitting no pair is at least 1−1,180,471,049/10^12=0.998819528951. For the deterministic magnitude threshold, every modulus hitting all pairs for a given c has size at least the product of its 36 distinct r primes (all r<p). The checker computes the minimum over c exactly: attained at c=72, 214 decimal digits, starts 16217203107498910762. Thus every m<10^213 has at least one survivor in every one of the 192 banks.

**Reproduction.** Run `node checks/dyadic-prime-order-uniform-small-shifts.cjs` (option `--bank` prints all sorted rows). The deterministic checker independently verifies every selected congruence, primality and disjointness, all 192 bank sizes, both quantitative bounds and the exact smallest-target overlap of four shifts. Checked summary: 39,269 initial prime-order candidates; 39,175 prefiltered disjoint pairs; 192 shifts; 36 per shift; 6,912 selected pairs; selected p range 20,000,159–39,835,129, r range 177,889–12,564,803; sumCeil 1,180,471,049; minimum modulus product attained at c=72 with 214 digits; sorted-row FNV-1a checksum 13f9974bbe10a242.

The infinite families here are exponents n and explicitly certified moduli m; the pool and the menu are finite, and the depth availability is arbitrary only at its selected owners. No assertion is made for every modulus, for all possible shifts, or about the number of squarefree terms of a fixed shift.

### Simultaneous consecutive blocks ending at a prime exponent

The same exact 6,912 pairs additionally work, without a larger bank, to force simultaneous consecutive bad blocks for every shift in C. For a supplied m let h be any nonnegative integer no larger than the minimum number of surviving pairs per shift. In particular h=36−omega(m) is allowed whenever positive; h=36 is allowed on every untouched modulus. For every residue j mod m, there is an infinite progression of integers n≡j mod m such that, for every c∈C and every i=0,…,h−1, the term 2^(n−i)+c has an assigned odd prime owner of any independently prescribed exact depth≥2 (one distinct pair per (c,i), globally disjoint). If j is reduced, infinitely many n can be taken prime: these give h consecutive nonsquarefree rows for all 192 actual shifts simultaneously, ending at a prime exponent. All n can be taken large enough that n−h+1≥1 and the translated integers are positive.

For the proof assign h distinct surviving pairs for each c to offsets i=0,…,h−1. The phase of n for a given label is u_e+i rather than u_e, where the phase u_e of n−i lifts the target log as above. At tame modulus r, the shifted phase is nonzero precisely when 2^i(−c)≠1 mod p. At wild modulus p, the shifted phase is nonzero precisely when (2^(p−1))^i |c|^(p−1)≠1 mod p²: base-two ordinary order r p implies that raising 2^(u_2+i) to p−1 kills its tame component and detects whether its wild exponent is zero. The extended independent checker verifies both strict noncongruences for *every* one of the 6,912 selected pairs and every i=0,…,35 (248,832 tests) by repeated modular multiplication. Thus every label phase remains reduced and all higher exact-depth lifts remain reduced. Global pair disjointness again gives CRT, and Dirichlet for reduced j. No analogous assertion at arbitrary offsets or for unbounded h is claimed. For the negative powers −2^s included in C, the nonpositive offsets are particularly useful: they never subtract the fixed positive tame log s from the end-exponent's phase.

### Exact finite-bank density law for the blocks

There is an exact relative density formula in addition to existence. Condition on the exponent class n≡j mod m, and use only the surviving pairs, as before. Fix h≤36 and choose a label-depth e_i≥2 for each offset i=0,…,h−1 (depths may also vary by pair and shift). Within a given pair (p,r), the h events v_p(2^(n−i)+c)=e_i are mutually exclusive: at depth one they impose distinct phases mod r, because all offset differences are nonzero of magnitude less than r. The exact class probabilities for ordinary integer exponents and, when j reduced, prime exponents are respectively
```
w_(p,i)^int = (p−1)/(r p^e_i),
w_(p,i)^prime = 1/((r−1) p^(e_i−1)).
```
Indeed each event has p−1 allowed classes modulo r p^e_i, all reduced as proved above. One may use the common larger modulus r p^(max_i e_i) without changing those probabilities. By CRT, different globally disjoint pairs have independent label events in the finite periodic distribution for integer exponents. For prime exponents this follows from the prime number theorem in each reduced arithmetic progression on the finite common CRT modulus, conditional on the reduced base class j. Thus for a shift c the exact joint distribution of counts of owners of the h labels has probability generating polynomial
```
G_c(z_0,…,z_(h−1)) = product_{(p,r)∈A_c(m)}
    [1 − sum_i w_(p,i) + sum_i w_(p,i) z_i],
```
using the appropriate integer or prime weights. The shift polynomials are independent across c. In particular the exact relative density of exponents where all h offsets have at least one bank witness for all 192 shifts is the product over c of the sum of coefficients of G_c on monomials containing every z_i. Other multiplicity requirements are obtained by summing the corresponding coefficients. This density is positive if and only if every shift has at least h surviving pairs (for h=0 it is 1), because all weights are strictly positive and one pair cannot fill two labels. For a common depth at all labels, the single-shift probability also equals the inclusion–exclusion sum Σ_(k=0)^h (−1)^k binom(h,k) prod_(p,r) (1−k w_p). These are exact densities of the specified finite-bank witness events among actual integer or prime exponents, not densities of all nonsquarefree or squarefree terms.


## Long fixed ±3 blocks ending at a prime exponent in the original banks

The original ±3 banks (2,130 plus and 23,982 minus) also certify longer consecutive blocks at prime end exponents. For each supplied modulus m, write h_± for the number of surviving pairs in the original sign bank after removing all pairs meeting m. For every integer h with 1≤h≤min(h_+,h_−) (h≤2,130 automatically), every exponent class j mod m contains infinitely many end exponents n such that all 2h terms
```
2^(n−i)+3, 2^(n−i)−3,       i=0,…,h−1
```
have a different private odd prime owner of arbitrarily prescribed exact depth≥2, drawn from the corresponding original sign bank. Each assigned prime divides no other term of this signed block even once. If j is reduced modulo m, infinitely many such end exponents n can be taken prime. In particular h=2,130−omega(m) is always allowed when positive, and h=2,130 is allowed on the earlier density ≥0.996574731305 of moduli untouched by the entire bank. For m=1 there are infinitely many prime end exponents of such fixed ±3 nonsquarefree blocks of length 2,130. This is finite length, not unbounded length.

**Exact shifted-phase test.** For an original-bank pair p,r and sign c∈{3,−3}, the ordinary square exponent u_2 is reduced modulo rp. At nonpositive row offsets −i the end exponent's phase is u_2+i. Tame reducedness is equivalent to 2^i(−c)≠1 mod p. Wild reducedness is equivalent to (2^(p−1))^i 3^(p−1)≠1 mod p², or
```
i q_p(2)+q_p(3) not congruent to 0 mod p,
q_p(a)=(a^(p−1) mod p² − 1)/p.
```
Here the least residue a^(p−1) mod p² is 1 modulo p, so q_p(a) is an integer in [0,p−1]; both values are nonzero by the original certificate. The equivalence follows from ord_{p²}(2)=r p and r|p−1. All higher exact-depth lifts preserve the reducedness. The extended original checker independently tests both conditions for all 26,112 selected pairs and 2,130 offsets (55,618,560 pair-offset tests). It finds only one nonreduced pair-offset in the plus bank (tame at i=1377, p=27,295,519), and eleven in the minus bank, at distinct offsets i=18,532,736,853,863,1151,1190,1434,1760,1910,1996 (wild at 18,532,1996; others tame). In particular **each offset has at most one nonreduced pair in each sign bank, and offset zero has none**. The checker verifies this exact property, using only BigInt for Fermat quotients and exact Number products for the affine congruences; the latter products are <2^53.

**Assignment robust under arbitrary surviving subsets.** For each sign separately take any h surviving pairs and form the bipartite graph on these h pairs and the h offsets. Join a pair to an offset if its shifted phase is reduced. Every offset has degree at least h−1, and offset zero has degree h. For any nonempty proper subset of offsets, its neighborhood therefore has size at least h−1≥the subset size. The full offset set has all h neighbors by offset zero. (For h=1 only the full set case is needed.) Hall's theorem gives a bijection assigning one reduced pair to each offset. Because the two original banks are globally disjoint, we have compatible reduced exact-depth phases modulo pairwise coprime periods r p^e; surviving means these are also coprime to m. CRT and Dirichlet then give the stated arbitrary exact valuations and prime end exponents in reduced base classes, with n large enough that all terms are positive. Privacy follows because a repeated prime among any two distinct rows/signs would force 2^(i−i′)=±1 mod p, hence r|2(i−i′); r≥186,161>2h forces i=i′, then opposite signs cannot share p since p∤6. This proof does not require a particular surviving pair selection, and the matching may be made before any assigned depths are specified.

The original finite 10,000-row ±3 bank used other ranks and controlled integer starts. This extension specifically provides these shorter simultaneous private blocks ending at prime exponents across explicit infinite families of arbitrary base moduli. It neither implies an unbounded block theorem for a fixed shift nor resolves squarefree infinitude.


### Asymmetric full bank lengths: 2,130 plus rows and 23,982 minus rows

The same Hall argument applies even when the two signs have different block lengths, after a larger shifted-phase check for the original minus bank. For any modulus m, let h_+,h_− be arbitrary nonnegative integers no greater than the corresponding surviving bank counts. For every base class j mod m, infinitely many end exponents n≡j mod m exhibit the respective h_+ consecutive plus rows and h_− consecutive minus rows with globally distinct private odd prime owners, at arbitrary exact depths independently prescribed per row. For reduced j these end exponents can be taken prime. A sign with length zero has no requested labels. In particular with m=1, or with any untouched modulus, the full lengths h_+=2,130 and h_−=23,982 can be prescribed simultaneously. More generally h_+=max(0,2130−omega(m)), h_−=max(0,23982−omega(m)) are always available.

The extended checker tests the plus sign over all 2,130 offsets and minus over all 23,982 offsets. It again finds that each offset has at most one bad pair per sign and offset zero has none. Exactly one plus pair-offset and 63 minus pair-offsets fail reducedness, the latter all at distinct offsets. The proof can use the same independent tame and wild recurrence: start t=−c mod p and w=q_p(3), and update t←2t mod p, w←w+q_p(2) mod p. An offset is bad precisely when t=1 or w=0. The checker enumerates the bounds using exact integer arithmetic. Hall's argument above works for any surviving subsets of the requested sizes, with no change. The privacy check also extends: all offsets lie between 0 and 23,981, while every assigned r≥186,161>2·23,982, so no prime can divide two distinct labeled terms once. The simultaneous assignment thus remains private across the unequal two-sign blocks. This is an unconditional finite-length theorem on fixed ±3 shifts for infinitely many prime end exponents, not a claim of unbounded runs or squarefree infinitude.
