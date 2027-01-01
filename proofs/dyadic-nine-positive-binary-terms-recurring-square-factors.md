# Every positive sum of nine binary terms has recurring exact-depth prime squares

1 January 2027. AI-assisted exact finite-certificate theorem. No priority claim, no ABC, ERH, Artin or ordinary-prime density input. This is the opposite-direction recurrence question; it proves infinitely many NON-squarefree terms of actual fixed positive shifts, not squarefree infinitude and not property P for the powers of two.

**Theorem.** Every positive integer c expressible as a sum of at most nine powers of 2, with arbitrary nonnegative integer exponents and repetitions permitted, has an odd ordinary prime p≤25225201 such that for every prescribed positive h, infinitely many positive exponents n satisfy v_p(2^n+c)=h. The same fixed p works for every h. The [previous certified at-most-eight theorem](dyadic-eight-binary-terms-recurring-square-factors.md) handles lower weights; this extension is presently for the positive sign only.

## 1. Reduction and exact depth

As in the eight-term proof, it suffices to find an odd prime p with −c a nonzero member of <2> modulo p and v_p(2^(p−1)−1)=1. Let d=ord_p(2) and choose n0 with 2^n0≡−c mod p. Ordinary LTE gives v_p(2^d−1)=1, and 2^d generates the principal-unit group modulo p^h of order p^{h−1}. For each h one k-class mod p^{h−1} yields valuation at least h at n=n0+d k. Of its p lifts mod p^h exactly one yields valuation at least h+1; any other lift gives an infinite positive-exponent progression with exact valuation h.

Assume exactly nine terms, c=Σ2^{a_i}. Ordinary primitive roots 2 mod 3 and mod 5 give immediate witnesses unless both 3|c and 5|c. If (a,b,d,e) are the counts in the four exponent classes mod4, they satisfy
    a+b+d+e=9,
    a−b+d−e≡0 mod3,
    a+2b−d−2e≡0 mod5.
Enumerate these count vectors, quotienting by common shifts of exponents, and normalize a chosen term to exponent0. The initial four eight-exponent rows (distinguished zero omitted) are
    (0,0,0,0,0,3,3,3)
    (0,0,0,0,0,0,2,2)
    (0,0,0,0,1,1,1,2)
    (0,0,0,1,2,2,3,3).
These are exhaustive by the elementary checker enumeration of all four nonnegative counts summing to9. Common shifts multiply the target by a power of2 modulo each odd p, preserving nonzero membership in <2>; permuting terms also preserves it.

For a common period L, canonicalize a normalized row with distinguished zero by adjoining zero, subtracting each of its nine terms modulo L in turn, sorting numerically, removing one zero and taking the least numerical lexicographic row. For M a multiple of L, take every ordered lift of each retained row (each exponent may independently acquire jL, 0≤j<M/L). This covers every actual failing multiset: choose the same distinguished actual term and relabeling realizing its old-period normalized representative, subtract its actual exponent modulo M, and its remaining terms reduce to precisely the retained old representative. Stage tests only use certified primes whose exact order divides M; all failures from earlier stages remain necessary. It is therefore legitimate to canonically reduce again after filtering.

## 2. Exact standalone verifier

The complete self-contained Node.js source is in the [standalone checker](../checks/dyadic-nine-positive-binary-terms-recurrence.js). It was replayed in independent execution passes after saving, with every count reproduced and terminal empty. As in the eight-term proof, trial division proves primality, modular powers with every prime divisor of d certify exact order d, and BigInt modulo p² certifies ordinary status.

To avoid enumerating trillions of raw lifts, select a group of primitive-root primes in each stage. For a witnessed failure at such a prime, c must be zero mod p, and conversely. Let P be the product of the selected group, with P≤Number.MAX_SAFE_INTEGER/9. For each possible lifted exponent x compute its CRT-packed residue W(x) mod P representing 2^x in every selected prime. Split the eight remaining terms into two groups of four. Store every four-term sum mod P and all its ordered tuples in a dictionary. For each other four-term sum S select exactly the stored tuples with sum −1−S mod P, accounting for the distinguished zero term's value1. This is an exact complete joint failure test for all selected primitive-root primes. Every matched tuple is tested directly for nonzero membership of −c at the remaining ordinary prime subgroups. When no primitive-root prime is selected, all ordered lifts are directly enumerated. The checker uses only exact integer products: the Number modular exponentiation branch requires p<50 million so individual products p²<2^53, and CRT lifts are computed with BigInt before conversion to Number. Sums of at most nine packed residues are also within the safe limit. The largest actual witness in this certificate is p=25225201.

## 3. Reproduced exact exhaustive counts

Each displayed row is L, then raw / canonical survivors after all specified tests. Raw counts may include duplicate ordered lifts.

    12          1208 / 38
    60          7942 / 1506
    180          146 / 115
    1620         154 / 102
    11340        104 / 90
    56700       4586 / 3646
    396900     11227 / 11121
    793800     24466 / 19544
    793800      6274 / 6274   (additional fixed-period tests)
    8731800       95 / 95
    17463600     244 / 124
    227026800     10 / 10

The transition 793800→8731800 has 1,344,887,619,394 abstract ordered lifts (6274·11^8), but the hash join examines exactly the matches to every selected primitive-root prime, not a random sample. The remaining ten canonical rows at final common period 227026800 are removed by the two independently certified ordinary subgroup tests
    p=25225201, d=12612600, 8 remaining;
    p=8255521, d=4127760, 0 remaining.
Both orders divide the final period, so no extra lift is required. Every terminal failure list is empty. The theorem follows from the complete lifting argument and exact principal-unit lift above.

## Scope

The bound on binary weight is nine; exponent sizes are unbounded and the actual shift is fixed before choosing n. Positive sign only at weight9. No arbitrary-shift recurrence without deep inputs, no finite squarefree witness in the opposite direction, and no squarefree-infinitude conclusion. The complete both-sign weight8 theorem is separate and survives unchanged.
