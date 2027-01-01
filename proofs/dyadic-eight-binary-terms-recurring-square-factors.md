# Recurring exact-depth square factors for both fixed signs of eight binary terms

1 January 2027. AI-assisted exact finite-certificate theorem, no priority claim. This extends the [previous independently checked at-most-seven binary-term theorem](dyadic-seven-binary-terms-recurring-square-factors.md). No ERH, ABC, Artin-type assertion or ordinary-prime density theorem. It is a statement about infinitely many NON-squarefree values of an actual fixed shift, NOT squarefree infinitude, not a proof of property P, and not a complete arbitrary-shift result.

**Theorem.** Suppose c>0 is a sum of at most eight powers of 2 with arbitrary nonnegative integer exponents, including repetitions. There is an odd ordinary prime p≤101089 at which 2^n+c has exact valuation h for infinitely many positive n, for every prescribed positive h (the same p works for all h). There is likewise an odd ordinary prime p≤109201 for 2^n−c, independently of the positive-sign prime. In particular neither fixed translate is eventually squarefree. Here the exponent n may be taken arbitrarily large so negative-sign values are positive.

## 1. Exact ordinary lift

For sign sigma=+1 or −1, it suffices that the fixed target −sigma c be a nonzero member of <2> modulo an odd prime p with v_p(2^(p−1)−1)=1. Let d=ord_p(2), and choose n0 with 2^n0≡−sigma c mod p. Since d|p−1, LTE gives v_p(2^d−1)=1. Consequently 2^d generates the principal-unit group 1+pZ mod p^h, of order p^{h−1}, for each h≥1. The fixed target (−sigma c)/2^n0 is a principal unit. There is therefore exactly one k-class mod p^{h−1} such that n=n0+d k gives valuation at least h; that class has p lifts mod p^h, exactly one gives valuation at least h+1. Choose any other lift. Its infinite progression gives exact valuation h, with arbitrarily large positive n. This is an actual fixed-shift exact-depth result, not a mere first-power congruence.

## 2. Exhaustive eight-term exponent patterns, no bound on the shift

The previously published theorem for ≤7 terms handles all lower weights. Assume exactly eight. Primes 3 and 5 are both ordinary and 2 is a primitive root modulo each; either suffices when it does not divide c, for both signs. Thus assume c divisible by 3 and 5. Let a,b,d,e count the exponents in classes 0,1,2,3 modulo4, respectively. Necessarily
    a+b+d+e=8,
    a−b+d−e ≡0 (mod3),
    a+2b−d−2e ≡0 (mod5).
There are only finitely many nonnegative integer count vectors. Multiplying the target by an inverse power of 2 modulo every odd prime preserves membership, including failure (target zero remains zero), for both signs. We can therefore subtract one term's exponent from all eight exponents, and arbitrarily permute them. The chosen exponent is then zero, and the remaining seven exponents may be reduced modulo the common period. Enumerating the count vectors and quotienting by these common translations gives precisely the four normalized residue rows modulo4:
    (0,0,0,0,0,0,3)
    (0,0,0,1,3,3,3)
    (0,0,0,0,1,2,2)
    (0,1,1,2,2,3,3).
A leading distinguished zero is omitted from each displayed row. The certificate independently enumerates all vectors, rather than trusting these patterns as input.

For an integer period L and normalized seven-exponent row, form its multiset of eight residues by adjoining zero. To canonicalize, subtract each possible term in turn modulo L, sort the eight residues numerically, remove one leading zero, and take the lexicographically least numerical row. This is precisely a representative under translations and permutations. These operations preserve all failed subgroup tests whose exact order divides L.

**Complete lifting argument.** Suppose an actual failing multiset is normalized modulo M, where L|M. If its reduction mod L is equivalent to a retained representative, choose the actual term which provides that representative's shift and subtract its actual exponent modulo M; reorder the other terms by their reduced labels. It now has a distinguished zero and each of the remaining residues reduces to the corresponding retained representative. Hence it appears among the (M/L)^7 ordered lifts of that row. No restriction on exponents, their sizes, coincidence, or signs after normalization is required. Canonicalizing again after filtering is safe by the same argument. Every empty terminal list is an exhaustive certificate modulo a finite period, and thus for all original integer exponents, not a search over bounded shifts.

## 3. Exact checker, including a faster complete lift test

The standalone [Node.js verifier](../checks/dyadic-eight-binary-terms-recurrence.js) is self-contained. It uses only elementary integer arithmetic. Trial division proves primality of every tested prime. Exact multiplicative order d is checked by 2^d≡1 mod p and 2^(d/q)≠1 mod p for every prime q|d. Ordinary status is checked by BigInt modular exponentiation modulo p². All modular multiplication in the Number branch has operands less than 50 million, hence products less than 2^53, so those integer products are exact.

A useful lift acceleration proves exhaustion even in stages with tens of billions of abstract lifts. For an ordinary prime with d=p−1 (primitive-root prime), a failed test for either sign is exactly that c is zero mod p. Choose several such primes from the current stage with product P≤Number.MAX_SAFE_INTEGER/8. For each possible exponent x in a lift, compute the unique residue W(x) mod P with W(x)=2^x mod each selected primitive-root prime, by exact BigInt CRT. Split seven undistinguished terms into three and four. Store all four-term lift sums mod P in a dictionary, retaining all tuples for each sum; for each three-term sum S enumerate exactly the four-term tuples with sum congruent to −1−S mod P. The distinguished exponent zero contributes 1. The matches are exactly all lifts that fail every selected primitive-root test, by CRT; all other lifts have already succeeded. Every matched tuple is then tested at the remaining certified prime subgroups for the chosen sign. No random sampling or pruning by a guessed residue is used. All packed residues are below P, and up to eight such residues sum below the exact-integer Number limit. If no such primitive-root prime is available the checker simply enumerates all ordered lifts. Canonicalization only occurs after all tests.

The checker was run in full in two independent execution passes; both signs reached empty terminal lists in each. An earlier independent streaming implementation with separate component-wise sum keys reproduced the positive stages; the final checker uses one CRT integer key instead.

## 4. Exact stage counts and final certificates

Each row below is common period L, then positive-sign raw/canonical survivors, then negative-sign raw/canonical survivors. Raw counts include duplicate ordered lifts; canonical counts are after translation/permutation.

    L          plus raw/canon      minus raw/canon
    12           400 / 19            372 / 23
    60           992 / 270           1100 / 208
    180           35 / 34             21 / 21
    540          339 / 147           234 / 164
    1080        4282 / 2322         3985 / 2013
    3240         256 / 256           256 / 256
    22680        208 / 189           211 / 211
    113400      1540 / 1219         2752 / 2752
    1474200      161 / 144            47 / 47
    4422600      145 / 145            60 / 60
    8845200      256 / 171            53 / 53
    17690400     366 / 265           106 / 106

The largest candidate prime used in these stages is 28351. At final period 17690400 no additional lifts are needed. Each ordered triple below gives ordinary prime p, exact order d|17690400, and canonical rows remaining after its subgroup test.

Positive sign:
    (33601,5600,250), (34273,1008,247), (39313,19656,228),
    (43201,7200,214), (55201,1200,169), (62401,31200,103),
    (65537,32,96), (72577,18144,87), (77761,38880,58),
    (93601,23400,2), (101089,5616,0).

Negative sign:
    (127,7,88), (257,16,85), (6553,117,83), (26209,2184,71),
    (33601,5600,59), (37441,1440,57), (39313,19656,37),
    (43201,7200,32), (45361,22680,16), (51031,8505,15),
    (62401,31200,12), (72577,18144,10), (77761,38880,4),
    (109201,54600,0).

These are exhaustive terminal empty residue sets, with the actual subgroup test for every prime and sign. Exact ordinary lift in section 1 completes the theorem. Previous ≤7 certificate has smaller largest witness bounds, so the two bounds stated above cover all weights ≤8.

## Scope

The c may have arbitrarily large integer exponents and repetitions, not merely lie below a finite height. However the number of binary terms is bounded by eight. No fixed-shift squarefree-infinitude consequence, no arbitrary positive shift recurrence proof, and no conclusion that one sign's squarefree values eventually disappear.
