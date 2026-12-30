# Recurring square factors for positive shifts with at most seven binary terms

*AI-assisted finite-certificate theorem. No priority claim. No ABC, ERH, Artin-type theorem or unproved prime-distribution premise is used.*

For every positive integer c that can be written as a sum of at most seven powers of 2 with arbitrary nonnegative integer exponents, including repetitions, there is an odd ordinary prime p <= 13441 such that for every fixed h>=1, infinitely many positive n satisfy v_p(2^n+c)=h. The positive-sign bound improves to 2161 for at most five terms and 9001 for at most six. The final appendix proves the negative sign $2^n-c$ as well, with witness prime at most 1321 for every such c. This is a fixed-shift recurrence theorem in the opposite direction from squarefree infinitude. It is not a claim for all positive shifts.

The proof is staged by number of terms. The first code block defines the exact modular subgroup checker used in the extensions. All listed periods constrain only the exponents modulo prime orders; the exponents and the shift itself can be arbitrarily large. The terminal empty residue sets are exhaustive certificates.

## Base certificate: every positive sum of at most four powers of two has recurring square factors

AI-assisted finite-certificate theorem for actual fixed integer shifts; no Artin, ERH, abc or Wieferich density input. No priority claim. This is a restricted opposite-direction result: it shows no shift in this family can be eventually squarefree. It neither proves squarefree infinitude nor settles arbitrary positive shifts. Unlike polynomial stretching templates, all exponents in the shift are arbitrary and need not be related.

**Theorem.** If c=2^{a_1}+...+2^{a_w} with 1<=w<=4 and nonnegative integer exponents (repetitions allowed), there is an odd ordinary prime p<=2161 such that p^2 divides 2^n+c for infinitely many positive n. In fact for any fixed h>=1, infinitely many n have v_p(2^n+c)=h, using the same p.

Here ordinary means 2^(p-1) not congruent to 1 modulo p². If -c is a nonzero element of <2> in F_p^× and p is ordinary, choose n0 with 2^n0≡-c mod p. Writing d=ord_p(2), ordinary LTE shows v_p(2^d-1)=1 and the powers of 2^d exhaust all principal units modulo every p^h. Thus n=n0+dk can meet the unique k-class modulo p^(h-1) giving valuation at least h; any of its p-1 nonlifting extensions modulo p^h gives exactly h. The corresponding exponent progression contains infinitely many positive n. This applies to a fixed c, not a shift chosen afresh.

### Reduction to four distinct exponent classes

Primes 3 and 5 are both ordinary with primitive root 2, so either suffices whenever it does not divide c. For w=1, 3 never divides c. For w=2, if 3 divides c the two exponents have opposite parity (the summands are ±1 mod 3). Then mod 5 one summand is ±1 and the other ±2, whose sum is nonzero. For w=3, divisibility by 3 forces all three parities equal. Mod 5 the sum is then either a sum of three ±1, or twice such a sum; either is nonzero. For w=4, if both 3 and 5 divide c, divisibility by 3 forces two even and two odd exponents. Mod 5 the sum of the even terms lies in {-2,0,2}, that of the odd terms in {-4,0,4}. Their total can be divisible by 5 only when it is zero, and this requires both partial sums zero. Hence the two even exponents have distinct classes mod 4, and the same holds for the two odd ones. The four exponents therefore occupy all four mod-4 classes.

Choose the exponent in class 0 mod 4 and subtract it from every exponent. This means multiplying -c by an inverse power of 2 modulo each odd prime, which preserves membership in <2>. The normalized target is -(1+2^a+2^b+2^t) with a≡1,b≡2,t≡3 mod4; the exponents may be signed after normalization, but are reduced modulo the respective prime orders. It remains to cover all such triples.

### Exact finite certificate

The following complete Python checker uses only integer arithmetic, elementary primality checks and modular exponentiation. It verifies every prime is ordinary, every asserted order is exact, and enumerates all normalized residue triples by successive common periods. A triple is removed only after its genuine negative target is a nonzero power of 2 mod the stated prime; target zero never counts.

```python
from math import isqrt

def power_subgroup(p, d):
    assert p > 2 and all(p % k for k in range(2, isqrt(p)+1))
    assert pow(2, p-1, p*p) != 1
    a = [pow(2, k, p) for k in range(d)]
    assert len(set(a)) == d and pow(2, d, p) == 1
    return a, {(-x) % p for x in a}

stages = [
    (60, [(7,3),(11,10),(13,12),(41,20),(61,60)],
     [2125,221,13,9,1], [(45,30,15)]),
    (180, [(19,18),(37,36)], [5,1], [(45,90,135)]),
    (540, [(271,135),(541,540)], [21,1], [(405,270,135)]),
    (1080, [(17,8),(2161,1080)], [4,0], []),
]
for p,d in [(3,2),(5,4)]:
    assert d == p-1
    power_subgroup(p,d)

old = 4
survivors = [(1,2,3)]
for L, primes, counts, final in stages:
    assert L % old == 0
    k = L // old
    survivors = [
        (a+old*i,b+old*j,t+old*l)
        for a,b,t in survivors
        for i in range(k) for j in range(k) for l in range(k)
    ]
    for (p,d),count in zip(primes,counts):
        assert L % d == 0
        A,H = power_subgroup(p,d)
        survivors = [
            (a,b,t) for a,b,t in survivors
            if (1+A[a%d]+A[b%d]+A[t%d]) % p not in H
        ]
        assert len(survivors) == count
    assert sorted(survivors) == sorted(final)
    old = L
assert not survivors
```

The table's first stage enumerates all 15³=3375 residue triples modulo 60. Each later period is a multiple of the preceding one, so the lifting step gives exactly the entire preimage of the preceding surviving residue triples. Previous tests remain valid because their orders divide the preceding period. The last stage leaves zero classes modulo 1080, thereby covering every integer exponent triple, not merely a finite range of shifts. In particular the certificate applies to an arbitrary four-term expansion even with enormous or unrelated exponents. The largest necessary prime in this certificate is 2161.

This direct theorem follows without any unproved distribution claim. For fixed c in the family, the selected prime's ordinary principal-unit lift yields genuine recurring exact-depth witnesses. No assertion is made for shifts with more than four binary terms, or for all/eventually nonsquarefree values in the opposite direction.

## Extension to five binary terms, with the same largest witness prime 2161

The theorem extends to every c expressible as a sum of at most five powers of 2, still with a recurring ordinary prime p<=2161 and arbitrary prescribed positive exact depth. The previous proof handles at most four terms, so assume exactly five and 3|c, 5|c (otherwise these ordinary primitive primes suffice).

Modulo 3 the five signs ±1 must sum to ±3, so four exponents have one parity and the fifth the opposite parity. First normalize by an inverse power of 2 from the majority parity, making the four majority exponents even and the minority odd; membership of -c in <2> is unchanged for every odd prime, and divisibility by 3 and 5 is preserved. Modulo 5 the four even terms sum to one of -4,-2,0,2,4 and the odd term is ±2. The total is even and at most 6 in absolute value, so divisibility by 5 forces total zero. The even sum equals ±2, so three even exponents occupy one mod-4 class and one even exponent occupies the other. Normalize again using one exponent in the overrepresented class. Then the three even exponents in that class are 0 mod4, the remaining even exponent is 2 mod4, and their signed sum mod5 is 2. Consequently the odd term is -2 mod5, giving exponent 3 mod4. After normalization the target is -(1+2^a+2^b+2^d+2^t) with a,b≡0, d≡2, t≡3 mod4. As before signed exponents are reduced modulo each order.

This complete checker uses the function power_subgroup(p,d) from the four-term certificate, which independently verifies p prime, ordinary and of exact order d, and returns the list of powers and the negative subgroup. Initially a,b can be ordered modulo 60 without loss because the summands are interchangeable. Thereafter retain every ordered lift of each survivor (including any duplicates if generated; these do not alter the cover).

```python
stages5 = [
    (60, [(7,3),(11,10),(13,12),(41,20),(61,60)],
     [15125,1438,95,57,2], [(0,16,46,31),(44,44,30,15)]),
    (180, [(19,18),(37,36)],
     [10,2], [(0,136,46,91),(44,44,90,135)]),
    (540, [(271,135),(541,540)],
     [74,2], [(0,136,406,271),(404,404,270,135)]),
    (1620, [(163,162),(1621,1620)],
     [10,2], [(0,1216,406,811),(404,404,810,1215)]),
    (11340, [(29,28),(71,35),(113,28),(211,210)],
     [182,98,38,2], [(0,2836,8506,5671),(8504,8504,5670,2835)]),
    (79380, [(197,196),(491,490)],
     [30,2], [(0,59536,19846,39691),(19844,19844,39690,59535)]),
    (873180, [(23,11),(67,66),(89,11),(199,99),(463,231),(661,660)],
     [15290,202,142,62,30,2],
     [(0,218296,654886,436591),(654884,654884,436590,218295)]),
    (1746360, [(17,8),(353,88),(1009,504),(2161,1080)],
     [20,12,8,0], []),
]
survivors = [(a,b,d,t)
             for a in range(0,60,4) for b in range(a,60,4)
             for d in range(2,60,4) for t in range(3,60,4)]
assert len(survivors) == 27000
old = 60
for L, primes, counts, final in stages5:
    assert L % old == 0
    k = L // old
    survivors = [
        (a+old*i,b+old*j,d+old*l,t+old*r)
        for a,b,d,t in survivors
        for i in range(k) for j in range(k)
        for l in range(k) for r in range(k)
    ]
    for (p,order),count in zip(primes,counts):
        assert L % order == 0
        A,H = power_subgroup(p,order)
        survivors = [
            (a,b,d,t) for a,b,d,t in survivors
            if (1+A[a%order]+A[b%order]+A[d%order]+A[t%order]) % p not in H
        ]
        assert len(survivors) == count
    assert sorted(survivors) == sorted(final)
    old = L
assert not survivors
```

Each stage refines the preceding period and tests actual ordinary prime subgroups only; the last stage covers all integer normalized quadruples, not just a bounded range of exponents. The largest prime used is still 2161. The ordinary-prime lift then produces infinitely many exact-depth-h witnesses for every fixed shift in this enlarged family, without any prime-distribution conjecture. This does not imply squarefree infinitude or a conclusion for arbitrary binary weights.

## Extension to six binary terms, witness prime at most 9001

Every fixed positive integer expressible as a sum of at most six powers of 2 has infinitely many actual exact-depth-h witnesses for any prescribed positive h, at some fixed odd ordinary prime p<=9001. The previous proofs handle at most five terms; assume six and 3|c,5|c.

Divisibility by 3 says the six parity signs sum to a multiple of 3, so either all exponents have the same parity, or there are three of each. In the first case, normalize by subtracting any exponent. All exponents are now even. The six ±1 modulo 5 have even sum between −6 and 6, so divisibility by 5 requires sum0. Hence three exponents have each of the two even classes mod4. With the chosen exponent normalized to 0 the target is -(1+2^a+2^b+2^d+2^e+2^t), with a,b≡0 and d,e,t≡2 mod4.

In the second case let E be the sum of the three even terms mod5, represented in {-3,-1,1,3}, and O the sum of the three odd terms, represented in {-6,-2,2,6}. Their sum is odd, of magnitude at most9, so divisibility by5 gives precisely (E,O)=(3,2),(-3,-2),(1,-6),(-1,6). The resulting mod4 count vectors (in order0,1,2,3) are respectively (3,2,0,1),(0,1,3,2),(2,0,1,3),(1,3,2,0). These are rotations of (3,2,0,1). Subtracting an exponent in the class with count3 normalizes that count to class0 and the chosen exponent to0. Thus the normalized target again is -(1+2^a+2^b+2^d+2^e+2^t), now with a,b≡0, d,e≡1, t≡3 mod4.

In each case a normalization means multiplying by an inverse power of 2, preserving membership of the negative target in <2> for every odd prime. The checker below uses the independently specified power_subgroup(p,d) from the four-term note. The initial tuples order equal-mod4 positions only at period60, since their summands are interchangeable; thereafter all lifts are retained. It covers both normalized patterns together.

```python
from itertools import product
L = 60
R0 = range(0,L,4)
R1 = range(1,L,4)
R2 = range(2,L,4)
R3 = range(3,L,4)
survivors = [
    (a,b,d,e,t)
    for a in R0 for b in R0 if a<=b
    for d in R1 for e in R1 if d<=e
    for t in R3
]
assert len(survivors)==216000
survivors += [
    (a,b,d,e,t)
    for a in R0 for b in R0 if a<=b
    for d in R2 for e in R2 if d<=e
    for t in R2 if e<=t
]
assert len(survivors)==297600
# Each row: new period, triples (prime, order, remaining count after test).
stages6 = [
 (60,[(7,3,167525),(11,10,15505),(13,12,1303),
      (41,20,617),(61,60,27),(151,15,24)]),
 (420,[(29,28,14576),(43,14,12224),(71,35,6264),
       (113,28,2900),(127,7,2852),(211,210,22),
       (281,70,16),(421,420,6)]),
 (1260,[(19,18,82),(37,36,6)]),
 (3780,[(271,135,678),(379,378,30),(541,540,6)]),
 (11340,[(163,162,70),(1621,1620,6)]),
 (79380,[(197,196,582),(491,490,6)]),
 (873180,[(23,11,503886),(67,66,7666),(89,11,6374),
          (199,99,2922),(397,44,2622),(463,231,1362),
          (617,154,1150),(661,660,6)]),
 (4365900,[(101,100,298),(251,50,246),(601,25,242),
           (701,700,110),(1051,350,74),(3851,3850,6)]),
 (30561300,[(1373,1372,394),(7547,7546,6)]),
 (152806500,[(751,375,8970),(2251,750,5810),
             (3001,1500,2734),(5501,5500,42),(9001,2250,14)]),
 (305613000,[(17,8,320),(353,88,212),(401,200,140),
             (433,72,136),(1009,504,80)]),
 (611226000,[(97,48,1120),(577,144,800),(673,48,720),
             (1601,400,480),(2017,336,400),(3169,1584,240),
             (4481,560,160),(4801,1200,80),(5281,2640,0)]),
]
old=60
for L, checks in stages6:
    assert L%old==0
    k=L//old
    if k>1:
        # Complete preimage under reduction modulo old.
        survivors=[
            tuple(x+old*i for x,i in zip(row,offsets))
            for row in survivors
            for offsets in product(range(k), repeat=5)
        ]
    for p,order,count in checks:
        assert L%order==0
        A,H=power_subgroup(p,order)
        survivors=[
            row for row in survivors
            if (1+sum(A[x%order] for x in row))%p not in H
        ]
        assert len(survivors)==count
    old=L
assert not survivors
```

Every test independently checks primality, ordinary status and exact order, as in the preceding theorem. The terminal empty set certifies every normalized quintuple modulo the final common period, hence every integer exponent choice. No bound on the actual shift is imposed. The largest prime used is 9001. The unit-lift argument is again exactly the same. This expands the direct fixed-shift family without any named deep theorem; it makes no claim for arbitrary binary weight or for the opposite squarefree-infinitude direction.

## Extension to seven binary terms, witness prime at most 13441

The theorem extends to every fixed c expressible as a sum of at most seven powers of 2, with some ordinary odd prime p<=13441 giving indefinitely recurring witnesses of any prescribed fixed positive depth. Previous proofs handle at most six terms. Assume seven terms and 3|c,5|c.

The seven signs mod3 must sum to ±3, so five exponents have one parity and two the other. Normalize by subtracting an exponent of the majority parity, making five exponents even. Mod5 the even terms sum to E in {-5,-3,-1,1,3,5}, the odd terms sum to O in {-4,0,4}. Their total can be divisible by5 only for (E,O)=(5,0),(-5,0),(1,4),(-1,-4). The resulting mod4 count vectors (5,1,0,1),(0,1,5,1),(3,2,2,0),(2,0,3,2) are rotations of the first and third (the second and fourth are rotations by two). Normalize by an exponent in the class with count5 or the appropriate class with count3, so that it becomes class0. Thus the target is -(1+sum_{x in row}2^x), with one of two normalized six-exponent patterns:
(a) four exponents class0, one class1, one class3;
(b) two exponents each in classes0,1,2.
All exponent normalizations multiply by inverse powers of2 and preserve the test for every odd prime.

### Canonicalization under common translations

For a period L divisible by4, regard the normalized six-exponent row plus its distinguished zero as an unordered multiset of seven residues modL. Permutations and subtracting any of the class0 exponents from all seven values are valid subgroup-test symmetries. After subtraction, sort all seven residues by (residue mod4, residue), remove one leading zero, and take the least of the resulting comma-separated strings over the class0 choices. The representative remains in its allowed mod4 pattern. The deliberately specified string-lexicographic choice (rather than numerical lexicographic choice) just makes the counts below reproducible.

Discarding equivalent rows loses no possibilities on later refinements. Indeed if an actual failing exponent multiset at a new period M divisible by the old L reduces to an old row equivalent to its retained representative, choose the same class0 exponent for subtraction in the actual multiset and perform the same reordering. Its new-period normalized row then reduces to the retained old representative. All such lifts are tested completely. Changing that representative after further tests is legitimate for the same reason. All tests are invariant under common shifts because they multiply the negative target by a power of2, which preserves subgroup membership (and zero remains a failure).

### Exact streaming checker

This uses power_subgroup(p,d) from the first certificate (verifies prime, ordinary status, exact order and builds the negative subgroup). All computations are exact integer operations. The first stage enumerates only ordered exponents within equal mod4 classes, which loses nothing because addition is commutative. The remaining stages use complete ordered lifts. For memory economy the filtering is streaming: each tuple is counted only until its first successful prime; canonicalize only if all tests fail. The counts recorded are successive survivor counts before canonicalization, followed by the size after canonicalization.

```python
from itertools import product, combinations_with_replacement as comb

def canon(row, L):
    vals=(0,)+tuple(row)
    out=[]
    for a in vals:
        if a%4==0:
            s=sorted(((x-a)%L for x in vals),key=lambda x:(x%4,x))
            assert s[0]==0
            out.append(",".join(map(str,s[1:])))
    return min(out)

def stage(source,L,checks,expected_raw,expected_canon):
    tabs=[]
    for p,d,_ in checks:
        assert L%d==0
        A,H=power_subgroup(p,d)
        tabs.append((p,d,A,H))
    drops=[0]*len(tabs)
    reps=set()
    total=raw=0
    for row in source:
        total+=1
        for j,(p,d,A,H) in enumerate(tabs):
            if (1+sum(A[x%d] for x in row))%p in H:
                drops[j]+=1
                break
        else:
            raw+=1
            reps.add(canon(row,L))
    left=total
    for j,(_,_,expected) in enumerate(checks):
        left-=drops[j]
        assert left==expected
    assert raw==left==expected_raw
    assert len(reps)==expected_canon
    return [tuple(map(int,s.split(","))) for s in sorted(reps)]

def initial():
    R=[range(j,60,4) for j in range(4)]
    for a in comb(R[0],4):
        for b in R[1]:
            for c in R[3]:
                yield a+(b,c)
    for a in comb(R[0],2):
        for b in comb(R[1],2):
            for c in comb(R[2],2):
                yield a+b+c

checks0=[(7,3,1388375),(11,10,127074),(13,12,9790),
         (41,20,4614),(61,60,152),(151,15,132),(1321,60,123)]
B=stage(initial(),60,checks0,123,42)
# Each row: new period, (prime,order,survivor count) tests,
# raw survivors, canonical survivors.
stages7 = [
 (420,[(29,28,171958),(43,14,129646),(71,35,65164),
       (113,28,27524),(127,7,25774),(211,210,166),
       (281,70,133),(337,21,131),(421,420,6)],6,6),
 (1260,[(19,18,234),(37,36,8),(181,180,6)],6,6),
 (3780,[(271,135,2340),(379,378,70),(541,540,6)],6,6),
 (11340,[(163,162,110),(1621,1620,6)],6,6),
 (79380,[(197,196,3576),(491,490,10),(883,882,6)],6,6),
 (873180,[(23,11,5545806),(67,66,83306),(89,11,72184),
          (199,99,36016),(397,44,31940),(463,231,15516),
          (617,154,11718),(661,660,36),(881,55,32),(1783,891,6)],6,6),
 (1746360,[(17,8,236),(241,24,232),(353,88,160),
           (433,72,140),(1009,504,90),(1297,648,78),
           (2161,1080,36),(3361,168,32),(3697,1848,16)],16,6),
 (8731800,[(101,100,1262),(251,50,1062),(401,200,570),
           (601,25,554),(701,700,144),(1051,350,108),
           (2801,1400,48),(3851,3850,6)],6,6),
 (17463600,[(97,48,172),(257,16,162),(577,144,112),
            (673,48,102),(1601,400,72),(2017,336,62),
            (3137,784,60),(3169,1584,36),(4481,560,30),
            (4801,1200,16),(5281,2640,6),(10369,1296,2),
            (13441,1680,0)],0,0),
]

def lifts(B, old, L):
    assert L%old==0
    k=L//old
    for row in B:
        for offsets in product(range(k),repeat=6):
            yield tuple(x+old*i for x,i in zip(row,offsets))

old=60
for L, checks, raw, canonical in stages7:
    B=stage(lifts(B,old,L),L,checks,raw,canonical)
    old=L
assert not B
```

The initial stage tests 2,416,500 tuples; the largest later stage tests 10,629,366 tuples, streaming without storing them. The largest witness prime used is 13441. The empty final canonical set proves all integer exponent choices covered modulo the final common period. The exact principal-unit lift produces recurring square factors in each actual fixed shift, not merely a finite search over shifts. This restricted family result uses no deep prime-distribution theorem and gives no general squarefree-infinitude claim.


## Why binary sparsity is a genuinely different family from a finite primitive-root cutoff

The previous [deterministic ordinary-prime bank through 10^7](dyadic-eventual-squarefree-artin-bank.md) already tests every individual witness prime used in the present certificate, and its full CRT conditions imply the new result whenever the four-to-seven-term reduction is supplied. Its stated size, prime-count and mandatory primitive-root-product bounds, however, do not cover all sparse shifts. Here is an explicit comparison.

Let M_1 be the product of all ordinary primitive-root-to-base-2 primes in that earlier bank. For such a prime p, the quadratic character of 2 is negative, so p is 3 or 5 modulo 8; its order p−1 has 2-part exactly 2 or 4. Let A be an odd common multiple of the odd parts of all orders in the first group, and B be twice an odd common multiple in the second. Then 2^A≡−1 modulo every prime in the first group, and 2^B≡−1 modulo every prime in the second. Thus the positive odd integer
[
 c=(1+2^A)(1+2^B)=1+2^A+2^B+2^{A+B}
]
is a four-term shift divisible by M_1, with no primitive-root contact anywhere in that mandatory bank.

Moreover we may multiply A by any number of distinct odd primes r≥5, preserving its required odd multiples. For each such r, 2^r+1 divides 2^A+1; its valuation at 3 is exactly one by LTE and it has a prime q≠3. The order of 2 modulo q is exactly 2r (it divides 2r but not r, and order two would force q=3). The different r therefore supply different odd prime divisors. These four-term shifts can have arbitrarily many distinct prime factors and arbitrarily large magnitude, while the sparse certificate still supplies an ordinary (in this example nonprimitive) contact at p≤2161. This identifies the precise incremental content relative to the earlier finite bank, without a claim of new underlying distribution results.

## Both fixed signs: negative translates need only primes at most 1321

Every fixed positive integer c expressible as a sum of at most seven powers of 2 has recurring nonsquarefree rows for each of the signs 2^n+c and 2^n−c (not necessarily at the same ordinary prime or same n). The positive sign was proved above. For the negative sign, a stronger witness bound p<=1321 suffices, with no ABC, ERH or Artin input. In fact every prescribed positive exact depth h is attained infinitely often for each sign.

For the negative sign the sole change is the membership test: c itself must be in <2> modulo an ordinary prime p rather than -c. Then choose n0 with 2^n0≡c mod p and apply the same principal-unit lifting argument to c/2^n0, giving infinitely many large positive exponents and hence positive values 2^n−c. Primes 3 and 5 are primitive and ordinary, so the elementary weight≤3 proof works unchanged. For weights 4–7, the normalization patterns modulo4 derived above depend only on divisibility by 3 and 5 and common exponent shifts, not the sign being tested; we reuse them exactly. In particular after normalizing a chosen exponent to zero, the remaining mod4 multiplicities are the following:
- weight4: (0,1,1,1);
- weight5: (2,0,1,1);
- weight6: either (2,2,0,1) or (2,0,3,0);
- weight7: either (4,1,0,1) or (2,2,2,0).
As above common shifts and relabelings within the mod4 classes preserve positive subgroup membership just as they preserve negative subgroup membership. The canonical lift argument from the seven-term proof therefore works for this sign as well.

The following exact checker uses power_subgroup(p,d) from the first certificate, and canon(row,L) from the seven-term certificate (the lift below uses the current row length). It performs the positive subgroup tests for all four weights; in fact weights4 and5 finish already at period60, weights6 and7 at period180.

```python
from itertools import product, combinations_with_replacement as comb
def init_minus(w):
    patterns={
        4:[(0,1,1,1)],
        5:[(2,0,1,1)],
        6:[(2,2,0,1),(2,0,3,0)],
        7:[(4,1,0,1),(2,2,2,0)],
    }
    R=[range(j,60,4) for j in range(4)]
    for pat in patterns[w]:
        for groups in product(*(comb(R[j],k) for j,k in enumerate(pat))):
            yield sum(groups,())

def minus_lifts(B,old,L):
    assert L%old==0
    for row in B:
        for offsets in product(range(L//old),repeat=len(row)):
            yield tuple(x+old*i for x,i in zip(row,offsets))

def minus_stage(source,L,checks,expected_raw,expected_canon):
    tabs=[]
    for p,d,_ in checks:
        assert L%d==0
        A,_=power_subgroup(p,d)
        tabs.append((p,d,A,set(A))) # positive subgroup, not its negative
    drops=[0]*len(tabs)
    reps=set()
    total=raw=0
    for row in source:
        total+=1
        for j,(p,d,A,H) in enumerate(tabs):
            if (1+sum(A[x%d] for x in row))%p in H:
                drops[j]+=1
                break
        else:
            raw+=1
            reps.add(canon(row,L))
    left=total
    for j,(_,_,expected) in enumerate(checks):
        left-=drops[j]
        assert left==expected
    assert raw==left==expected_raw
    assert len(reps)==expected_canon
    return [tuple(map(int,s.split(","))) for s in sorted(reps)]

B=minus_stage(init_minus(4),60,
    [(7,3,1750),(11,10,182),(13,12,26),(31,5,16),
     (41,20,8),(61,60,0)],0,0)
assert not B

B=minus_stage(init_minus(5),60,
    [(7,3,15250),(11,10,1448),(13,12,131),(31,5,88),
     (41,20,48),(61,60,0)],0,0)
assert not B

B=minus_stage(init_minus(6),60,
    [(7,3,173100),(11,10,16018),(13,12,1457),
     (31,5,1132),(41,20,494),(61,60,9)],9,3)
B=minus_stage(minus_lifts(B,60,180),180,
    [(19,18,34),(37,36,0)],0,0)
assert not B

B=minus_stage(init_minus(7),60,
    [(7,3,1380500),(11,10,126362),(13,12,10774),
     (31,5,8861),(41,20,4091),(61,60,90),(151,15,84),
     (1321,60,75)],75,24)
B=minus_stage(minus_lifts(B,60,180),180,
    [(19,18,906),(37,36,0)],0,0)
assert not B
```

Here the shared routines verify primality, ordinary status and exact orders of all listed primes; a target zero never passes the membership test. The final empty sets are exhaustive residue certificates for each weight. Combined with the positive-sign proof, this establishes recurring prime-square (and exact-depth) witnesses for **each fixed sign** of every shift in the at-most-seven-positive-binary-terms family. It does not assert a common witness for both signs, nor a squarefree-infinitude or arbitrary-weight conclusion.
