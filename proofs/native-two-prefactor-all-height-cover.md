# Explicit simultaneous two-prefactor native all-height cover

2 January 2027. AI-assisted proof note. Scope: actual prime candidate exclusion for two independent multiplier rays, one fixed coefficient menu {1,3}. No unrestricted native owner exclusion. The finite certificate below was found by local search over residue-cover patterns and then checked exhaustively using exact modular arithmetic; the search itself is not an input to the proof.

**Theorem.** There is a fixed reduced AP of primes r with positive relative density, such that
    1+r2^a,   1+3r2^a
are both composite for every integer a≥0 and every such r>61681. Consequently for these prime ranks, no actual primitive prime owner p of 2^r+1 (or 2^r−1) satisfies p−1=r2^a or p−1=3r2^a. This is not limited by p's height.

In fact for every positive integer j coprime to 720, the same progression simultaneously excludes
    1+r^j2^a,   1+(3r)^j2^a
for all a≥0. Thus rank-power exponents need not be bounded in this two-ray proportional-valuation sector.

**Certificate.** Impose r≡R_p mod p for each row (p,R_p) below:
    3    1
    5    1
    7    4
    11    8
    13    4
    17    1
    19    4
    31    18
    37    17
    41    27
    61    35
    73    24
    97    96
    109    21
    151    25
    241    16
    257    1
    331    109
    433    400
    577    195
    631    593
    673    446
    1321    198
    23311    7910
    38737    12915
    54001    37183
    61681    31483

All p are distinct primes; each R_p is a unit. Also 2^720≡1 mod p for every row. For each b=0,1 and each a∈{0,...,719}, at least one row has R_p·3^b·2^a≡−1 mod p. The following standalone Python 3 verifier proves these finite assertions exactly, and computes the full period coverage:
```python
from math import isqrt
P = [[3,1],[5,1],[7,4],[11,8],[13,4],[17,1],[19,4],[31,18],[37,17],[41,27],[61,35],[73,24],[97,96],[109,21],[151,25],[241,16],[257,1],[331,109],[433,400],[577,195],[631,593],[673,446],[1321,198],[23311,7910],[38737,12915],[54001,37183],[61681,31483]]
D = 720
assert len({p for p,R in P}) == len(P)
assert all(p > 1 and all(p % q for q in range(2,isqrt(p)+1))
           for p,R in P)
assert all(0 < R < p and pow(2,D,p)==1 for p,R in P)
count = [[0]*D for _ in range(2)]
for p,R in P:
    for b in range(2):
        v = (R * 3**b) % p
        for a in range(D):
            if v == p-1:
                count[b][a] += 1
            v = (2*v) % p
assert all(c >= 1 for row in count for c in row)
assert [sum(row) for row in count] == [929,1097]
```
The exact modular counts were independently recomputed in V8: 0 uncovered residues in either layer, total cover multiplicities 929 and 1097, respectively. The above elementary verifier uses only integer arithmetic and trial divisibility primality verification.

CRT yields a unique unit residue R modulo the product of all p. Dirichlet (or PNT in a fixed AP) gives infinitely many prime ranks r in the class and positive relative density 1/φ(M). The modular period D=720 establishes all a≥0. The numbers exceed every covering prime when r>61681. This proves the first assertion. For a positive j coprime to 720, j is odd, and for every a choose a0≡j^(-1)a mod720. Apply the original certificate to b,a0, then raise (3^b r)2^a0 ≡−1 mod p to the odd power j. Because ord_p2|720 and ja0≡a mod720, (3^b r)^j2^a≡−1 mod p. Again the numbers exceed p, proving the full unbounded j claim.

**Further periodic multipliers.** Let H= lcm_{p≠3} ord_p(3), finite and explicitly determined by the table. The b=1 certificate has no contribution from p=3 and extends to every nonnegative integer exponent b≡1 mod H. More generally, for fixed positive j coprime720 and any b≡j mod H with b>0, use the b=1 power calculation above and replace 3^j by 3^b at every p≠3. Thus the same AP excludes 1+r^j3^b2^a for every a≥0 in these congruence sectors. The b=0 certificate does not similarly extend to positive b≡0 mod H because p=3 participates in that layer. No claim for arbitrary b or arbitrary independent exponents is made.

**Compatibility with all bounded rank powers.** For every J≥2 the above reduced AP can be refined to a reduced AP which excludes 1+r^j2^a for all 1≤j≤J and all a≥0, while retaining the two-prefactor and unbounded coprime-j conclusions. Indeed the exact table assigns residue 1 at every one of the first four Fermat primes 3,5,17,257. At higher Fermat levels l≥4 every prime divisor of 2^{2^l}+1 has exact order 2^{l+1}, which cannot divide 720, and therefore is absent from this table. Use the initial bank r≡1 at all levels up to the cutoff T, and the tail bank of the independently checked variable-rank-power Sierpiński construction (or the finite-base menu theorem with b=2). Choose its auxiliary odd q pool entirely above 5. Every primitive tail prime has order q2^h with q>5, so it is absent from the table and from all initial Fermat primes. All CRT conditions are thus compatible, and the enlarged log modulus still satisfies exp(O(log²(2J))). The same prime-rank counting and Linnik estimates as in those proofs apply. The extra fixed-prefactor result therefore does not cost any exponent in the asymptotic growing-j cutoff for the ordinary pure dyadic ray.

**Scope.** Unlike pure-base rays, the j=1 coefficient 3 genuinely introduces an independent bounded multiplier in p−1, and the periodic extension covers infinitely many unbounded independent b congruence classes. It still says nothing about arbitrary coindices or arbitrary isolated high-index native Wieferich primes. Neither #1102 fixed-shift case is closed.
