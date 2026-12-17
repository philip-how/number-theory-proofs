# Recurring prime powers for sparse binary translates

*AI-assisted proof note. These fixed-shift statements are about infinitely recurring prime-power divisors, the reverse direction from finding infinitely many squarefree terms. They do not cover arbitrary binary weight.*

The [companion certificate](dyadic-binary-weight-eight-certificate.md) extends this conclusion to weights eight and nine.

Every positive shift \(c\) with at most seven nonzero binary digits has an ordinary prime \(p\) for which every positive valuation \(v_p(2^n+c)=e\) recurs for infinitely many exponents \(n\). Nine fixed primes \(3,5,11,17,41,59,101,401,1451\) suffice through four digits. The length-four through length-seven cases use the finite modular certificates below. We first give transparent smaller tests for weight at most three and for the product shape \(2^u(1+2^A)(1+2^B)\), then certify the general four-digit case.

For context, an odd prime is ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). If \(-c\in\langle2\bmod p\rangle\) at such a prime, the order modulo \(p^e\) is \(\operatorname{ord}_p(2)p^{e-1}\), and the subgroup modulo \(p^e\) is the full preimage of its subgroup mod \(p\). Thus one exponent class satisfies \(p^e\mid2^n+c\), and exactly one of its \(p\) lifts satisfies the next power. The other lifts have the required exact valuation. Below, “passes at \(p\)” means this subgroup test. Multiplying \(c\) by \(2^u\) does not change it.

## At most three digits

Both 3 and 5 are ordinary and 2 is primitive at each, so failure at either means divisibility of \(c\) by that prime. A one-digit \(c\) is a power of 2. For two digits write the odd part \(1+2^g\). If 3 divides it then \(g\) is odd, whereas divisibility by 5 requires \(g=2\bmod4\). For three digits, divisibility by 3 forces all three exponent positions to have the same parity, as each power of 2 is \(1\) or \(-1\bmod3\). Modulo 5 the three terms are then signed copies of one common unit, and an odd sum of three signs is nonzero mod 5.

## Two binomial factors

Normalize \(u=0\). If 3 and 5 both fail then, on swapping \(A,B\), \(A\) is odd and \(B\equiv2\bmod4\). This is because divisibility by either prime is through one binomial, with respective exponent classes \(1\bmod2\) or \(2\bmod4\).

At 1451, 2 is primitive with order 1450. If this prime fails, exactly the odd exponent can have its binomial zero, and \(A\equiv725\bmod1450\). At 101, of primitive order 100, failure requires \(B\equiv50\bmod100\). In particular \(25\mid A,B\). At 17 the order is 8; with \(A\) odd and \(B\equiv2\bmod4\), failure occurs only for \(A\equiv3,5\bmod8\) (the two choices of \(B\bmod8\) are 2 and 6). The eight products, in rows indexed by \(A\bmod8=1,3,5,7\) and columns \(B\bmod8=2,6\), are
\[
  \begin{pmatrix}15&8\\11&7\\12&3\\16&4\end{pmatrix}\pmod {17}.
\]
The subgroup contains \(-1\), so the outside rows are precisely the middle two.

Now 401 is ordinary of order 200. Put \(w=2^{25}\equiv356\bmod401\), of order 8. Since \(25\mid A,B\) and \(25\equiv1\bmod8\), the product is \((1+w^{A/25})(1+w^{B/25})\) with the exponent residues just found. Its four possible values are
\[
 \begin{pmatrix}369&239\\164&329\end{pmatrix}
   =\begin{pmatrix}2^{105}&2^{55}\\2^{30}&2^{180}\end{pmatrix}\pmod {401}.
\]
Since \(-1\) belongs to this subgroup as well, 401 passes whenever the earlier primes all fail.

Here are finite modular certificates. In each row \(2^d\equiv1\bmod p\); the middle column lists \(2^{d/q}\bmod p\) for the prime divisors \(q\) of \(d\) in increasing order. Each \(p\) is prime by trial division up to \(\sqrt p\). The last column, never one, verifies ordinariness. All entries can be reproduced by square-and-multiply modular exponentiation.

| \(p\) | \(d\) | \(2^{d/q}\bmod p\) | \(2^{p-1}\bmod p^2\) |
|---:|---:|:---|---:|
| 3 | 2 | 2 | 4 |
| 5 | 4 | 4 | 16 |
| 11 | 10 | 10, 4 | 56 |
| 17 | 8 | 16 | 222 |
| 41 | 20 | 40, 16 | 944 |
| 59 | 58 | 58, 4 | 473 |
| 101 | 100 | 100, 95 | 9293 |
| 401 | 200 | 400, 318 | 135940 |
| 1451 | 1450 | 1450, 712, 347 | 2085088 |

## All four-digit shifts: a finite certificate

Normalize the lowest exponent to zero. If the tests at 3 and 5 both fail, the exponent positions occupy all four classes modulo 4. Indeed divisibility by 3 forces two even and two odd positions; divisibility by 5 then forces the two signs to cancel separately among the even and the odd positions, since a sum of the two \(\pm1\) and the two \(\pm2\) is zero mod 5 only in that case. Write the positions \(0,a,b,c'\) with \(a\equiv1,\ b\equiv2,\ c'\equiv3\bmod4\). Being an exponent residue, \(c'\) is distinct from the shift \(c\).

All nine tested orders divide \(L=5800\), and \(4\mid L\); thus it is enough to reduce every exponent modulo \(L\). If 1451 fails, its primitive-root property forces \(1+2^a+2^b+2^{c'}\equiv0\bmod1451\). For each pair \(a,b\) this either has no \(c'\) (if the target for \(2^{c'}\) is zero), or the discrete logarithm fixes \(c'\bmod1450\) uniquely. Of the resulting four choices modulo 5800, at most two have the prescribed residue modulo 4. The remaining six subgroup checks leave no survivor, as follows:

~~~python
from math import isqrt, lcm
d = {3:2, 5:4, 11:10, 17:8, 41:20, 59:58,
     101:100, 401:200, 1451:1450}
for p, dp in d.items():
    assert all(p % q for q in range(2, isqrt(p) + 1))
    assert pow(2, p-1, p*p) != 1
    assert pow(2, dp, p) == 1
    assert all(pow(2, j, p) != 1 for j in range(1, dp))
L = lcm(4, *d.values())
assert L == 5800

powers = {p: [pow(2, j, p) for j in range(dp)] for p, dp in d.items()}
negative = {p: {(-a) % p for a in vals} for p, vals in powers.items()}
log1451 = {v: j for j, v in enumerate(powers[1451])}
stages = [101, 59, 11, 401, 17, 41]
remaining = [0] * (1 + len(stages))
for a in range(1, L, 4):
    a0 = powers[1451][a % 1450]
    for b in range(2, L, 4):
        target = (-1 - a0 - powers[1451][b % 1450]) % 1451
        start = log1451.get(target)
        if start is None:
            continue
        for c0 in range(start, L, 1450):
            if c0 % 4 != 3:
                continue
            remaining[0] += 1
            for i, p in enumerate(stages, 1):
                dp, vals = d[p], powers[p]
                r = (1 + vals[a % dp] + vals[b % dp] + vals[c0 % dp]) % p
                if r in negative[p]:
                    break
                remaining[i] += 1
assert remaining == [2102504, 22792, 936, 488, 240, 12, 0]
~~~

The check is finite in the exponent residues, not a cutoff on the numerical size of the positive shift. Hence it covers every four-digit shift, however large its exponent positions.

## All five-digit shifts: a meet-in-the-middle certificate

Suppose the 3 and 5 tests both fail. Of the five exponent positions, there is a unique parity minority: the sum of five signs is \(0\bmod3\) precisely when one sign occurs once and the other four times. Divide by the power of 2 at that minority position; negative exponent differences are harmless modulo all odd primes since subgroup membership is invariant under multiplication by a power of 2. The remaining four positions are then odd. Modulo 5 their contributions are \(\pm2\), and for \(1\) plus four signed 2's to be \(0\bmod5\) there must be three \(+2\)'s and one \(-2\). Denote their positions by \(a,b,c'\equiv1\bmod4\) and \(d'\equiv3\bmod4\).

Begin modulo \(L_0=5800\). The four ordinary primes \(11,59,101,1451\) are primitive-root tests, so a survivor must give \(1+2^a+2^b+2^{c'}+2^{d'}\equiv0\) modulo their product \(95111599\). Match the sums \(2^a+2^b\) against \(-1-2^{c'}-2^{d'}\) modulo that product. Sorting \(a\le b\le c'\) loses no possibilities. This reduces the search to 8812 tuples, of which 530 survive the first block of other primes below. Lift them to modulus \(17400\), use the next block, and only one tuple remains; all its lifts to \(34800\) pass a tested prime. The code verifies all primality, exact order and ordinariness claims independently, even for primes that are not primitive-root tests.

~~~python
from bisect import bisect_left
from itertools import product
from math import isqrt, prod

primitive = {11:10, 59:58, 101:100, 1451:1450}
block0 = {17:8, 41:20, 233:29, 251:50, 401:200, 1103:29, 2089:29,
          5801:2900, 6961:1160, 9281:1160, 17401:580, 59393:232,
          266801:2900}
block1 = {7:3, 13:12, 1741:1740}
block2 = {97:48, 673:48, 929:464}

def setup(block, L):
    out = []
    for p, d in block.items():
        assert L % d == 0
        assert all(p % q for q in range(2, isqrt(p) + 1))
        assert pow(2, p-1, p*p) != 1
        assert pow(2, d, p) == 1
        v = [pow(2, i, p) for i in range(d)]
        assert len(set(v)) == d
        out.append((p, d, v, {(-a) % p for a in v}))
    return out

def fails_all(row, tests):
    return all((1 + sum(v[e % d] for e in row)) % p not in neg
               for p, d, v, neg in tests)

def lift(rows, L, multiple):
    out = set()
    for row in rows:
        for shifts in product(range(multiple), repeat=4):
            r = [u + L*j for u,j in zip(row, shifts)]
            out.add(tuple(sorted(r[:3]) + r[3:]))
    return out

L = 5800
assert all(d == p-1 for p,d in primitive.items())
setup({3:2,5:4} | primitive, L)
tests0 = setup(block0, L)
M = prod(primitive)
K = L*L
I, J = range(1, L, 4), range(3, L, 4)
v = [pow(2, j, M) for j in range(L)]
pairs = sorted(((v[a]+v[b]) % M)*K + a*L+b
               for a in I for b in range(a, L, 4))

S = []
candidate_count = 0
for c in I:
    for d in J:
        s = (-1-v[c]-v[d]) % M
        lo = bisect_left(pairs, s*K)
        hi = bisect_left(pairs, (s+1)*K)
        for k in range(lo, hi):
            a, b = divmod(pairs[k] - s*K, L)
            if b > c:
                continue
            candidate_count += 1
            row = (a,b,c,d)
            if fails_all(row, tests0):
                S.append(row)
assert (candidate_count, len(S)) == (8812, 530)

S1 = lift(S, L, 3)
assert len(S1) == 42930
tests1 = setup(block1, 3*L)
R = [r for r in S1 if fails_all(r, tests1)]
assert R == [(4349,13049,15225,10875)]

S2 = lift(R, 3*L, 2)
assert len(S2) == 16
tests2 = setup(block2, 6*L)
assert not any(fails_all(r, tests2) for r in S2)
~~~

Thus the tested primes cover every five-digit shift, independently of the sizes of its exponent positions. The argument for three, four, and five digits uses different normalized parity patterns, so no monotonicity of the residue tests as digits are removed is assumed.

## Limits of two simple finite screens

Any prescribed finite set of odd primes with \(v_2(\operatorname{ord}_p(2))\le2\) is avoided by infinitely many of the same two-binomial shifts. Let \(O\) be the least common multiple of the odd parts of their orders; take \(A\) an odd multiple of \(O\) and \(B\equiv2\bmod4\) a multiple of \(O\). At orders of 2-depth 1 or 2 the corresponding binomial vanishes. At odd order the product is \(4\), belonging to the subgroup while its negative does not. Thus all tested primes fail even first-power incidence. The successful fixed screens above necessarily use higher 2-depth.

There is a separate obstruction to using only full Fermat moduli. Suppose \(c\) has four nonzero digits and 3 and 5 both divide it. Their exponent positions are then all distinct modulo 4: divisibility by 3 forces two odd and two even positions, and the signed sum of the two \(\pm1\) and the two \(\pm2\) modulo 5 is zero only with both signs present in each pair. If
\[
          c\equiv-2^j\bmod (2^{m}+1),\qquad m=2^s,\ s\ge3,
\]
then 17 already passes. To see this, reduce the four positions modulo \(m\), keeping the corresponding signs, and add the signed target. The original four positions are distinct. A target in a new position gives a nonzero signed sum of distinct powers with magnitude below \(2^m\); a duplicate with opposite sign cancels with the same outcome. A duplicate with equal sign creates a single carry, propagating through successive occupied positions until stopping, cancelling, or reaching position \(m\).

If the carry cancels and gives total zero, it must have consumed all four original positions, which are then consecutive. If it stops below position \(m\), the signed distinct-power sum is nonzero and too small. If it reaches \(m\), the only possible nonzero multiple of \(2^m+1\) has magnitude \(2^m+1\) (the original five-term sum bounds its magnitude below \(2(2^m+1)\)). The remaining signed powers must then sum to \(\pm1\); their positions must be \(0,1,\ldots,k-1\) for their count \(k\). This last fact follows inductively by removing the signed unit and dividing by 2, since a nonempty signed sum of distinct powers cannot vanish. Thus the original positions are cyclically consecutive modulo \(m\) also in this case. Since \(8\mid m\) and 2 has order 8 modulo 17, the actual four positions are cyclically consecutive mod 8 and sum to \(2^h(1+2+4+8)\equiv-2^{h+1}\bmod17\). This proves the obstruction. It applies to the full Fermat modulus, not necessarily to a proper prime factor of it.

## Six and seven digits

The same approach works through weight seven with two other modulus chains. At each weight, enumerate counts \((a_0,a_1,a_2,a_3)\) of exponent positions modulo 4. Simultaneous failure at 3 and 5 requires
\[
 a_0-a_1+a_2-a_3\equiv0\bmod3,\qquad
 a_0+2a_1-a_2-2a_3\equiv0\bmod5.
\]
Multiplication by a power of 2 cyclically rotates the counts and preserves every test. Rotate to a lexicographically maximal count vector, then subtract the exponent of one of its class-zero terms to put one exponent at zero. At weight six this gives remaining class vectors \((0,0,2,2,2)\) and \((0,0,1,1,3)\); at weight seven they are \((0,0,1,1,2,2)\) and \((0,0,0,0,1,3)\).

At the starting modulus, match left and right sums in the product of selected ordinary primitive-root primes. Each then imposes a necessary zero-sum condition. Test the matches against all ordinary primes up to \(200\,000\) whose orders divide the starting modulus. At each subsequent modulus, lift the survivor tuples and test the primes whose orders now divide the modulus but did not divide the previous one. Testing only new primes is sound because the lifts preserve all already-tested prime residues. Sorting independently inside each class loses no solutions.

The self-contained verifier below checks both chains using exact integers. Its two survivor sequences end in zero. This is a finite certificate on exponent residues, not a bound on the positions of the digits.

~~~python
from collections import defaultdict
from itertools import product
from math import isqrt, prod

LIMIT = 200_000

def ordinary_primes():
    prime = bytearray(b'\1') * (LIMIT + 1)
    prime[:2] = b'\0\0'
    for p in range(2, isqrt(LIMIT) + 1):
        if prime[p]:
            first = p*p
            prime[first:LIMIT+1:p] = b'\0' * ((LIMIT-first)//p + 1)
    for p in range(3, LIMIT + 1, 2):
        if not prime[p] or pow(2,p-1,p*p) == 1:
            continue
        d = n = p-1
        q = 2
        while q*q <= n:
            if n % q == 0:
                while n % q == 0:
                    n //= q
                while d % q == 0 and pow(2,d//q,p) == 1:
                    d //= q
            q += 1
        if n > 1:
            while d % n == 0 and pow(2,d//n,p) == 1:
                d //= n
        yield p,d

ordinary = dict(ordinary_primes())
def tests(L, previous=1):
    out = []
    for p,d in ordinary.items():
        if L % d == 0 and previous % d != 0:
            v = [pow(2,j,p) for j in range(d)]
            out.append((p,d,v,{p-a for a in v}))
    return sorted(out,key=lambda z: -z[1]/z[0])

def fails_all(row, T):
    return all((1+sum(v[e%d] for e in row))%p not in neg
               for p,d,v,neg in T)

def pattern(w):
    for a in range(1,w+1):
        for b in range(w-a+1):
            for c in range(w-a-b+1):
                d = w-a-b-c
                counts = (a,b,c,d)
                if (a-b+c-d)%3 or (a+2*b-c-2*d)%5:
                    continue
                if counts != max(counts[j:]+counts[:j] for j in range(4)):
                    continue
                yield (0,)*(a-1)+(1,)*b+(2,)*c+(3,)*d

def tuples(classes,L,prev=None):
    if not classes:
        yield ()
        return
    start = classes[0]
    if prev is not None and prev%4 == start:
        start = prev
    for x in range(start,L,4):
        for rest in tuples(classes[1:],L,x):
            yield (x,)+rest

def start(w,L,primitive, expected):
    assert all(ordinary[p]==p-1 and L%(p-1)==0 for p in primitive)
    M = prod(primitive)
    powers = [pow(2,e,M) for e in range(L)]
    T = tests(L)
    rows, stats = set(), []
    for cl in pattern(w):
        l = len(cl)//2
        left = defaultdict(list)
        for a in tuples(cl[:l],L):
            left[sum(powers[e] for e in a)%M].append(a)
        matches = kept = 0
        for b in tuples(cl[l:],L):
            need = (-1-sum(powers[e] for e in b))%M
            for a in left.get(need,()):
                if cl[l-1] == cl[l] and a[-1] > b[0]:
                    continue
                matches += 1
                if fails_all(a+b,T):
                    rows.add(a+b)
                    kept += 1
        stats.append((matches,kept))
    assert stats == expected, stats
    return rows

def extend(rows,L,k):
    T = tests(L*k,L)
    out = set()
    for row in rows:
        for v in product(*(range(e,L*k,L) for e in row)):
            if any(row[j]==row[j+1] and v[j]>v[j+1]
                   for j in range(len(row)-1)):
                continue
            if fails_all(v,T):
                out.add(tuple(sorted(v,key=lambda e:(e%4,e))))
    return out

def verify(w,L,primitive,expected,chain,counts):
    rows = start(w,L,primitive,expected)
    got = []
    for k in chain:
        rows = extend(rows,L,k)
        L *= k
        got.append(len(rows))
    assert got == counts, got
    assert not rows

verify(6,1260,[421,211,181,61,37,29,19,13],[(20,2),(4,4)],
       [3,2,2,2,2,3,5,3],[6,37,152,85,1925,883,189,0])
verify(7,420,[421,211,61,29,13,11],[(47,8),(18,5)],
       [3,3,2,2,2,5,3,3,2,3,5,7],
       [13,13,119,1021,1010,167,134,31,916,1735,45,0])
~~~

## A limitation for prime exponent rows

For any fixed finite set of ordinary primes and any fixed binary shape \(c_0>0\), there is a shift \(c=2^u c_0\) of the same binary weight such that the square of no tested prime divides \(2^n+c\) at sufficiently large **prime** exponents \(n\). For each prime \(p\) that passes the first-power test, write \(r_p\) for the unique square-owner class modulo \(p\operatorname{ord}_p(2)\). Choose a common nonnegative \(u\equiv-r_p\bmod p\) by the Chinese remainder theorem. For \(n\ge u\), a square owner for \(2^n+2^u c_0\) then forces \(n\equiv u+r_p\equiv0\bmod p\), so a prime \(n\) can only equal \(p\). Primes that fail the original test still fail. A fixed finite screen can therefore certify recurrence on integer rows while missing every sufficiently large prime row for some shifts of the same weight.

## Binary weight versus the order's 2-adic depth

The four-digit obstruction above generalizes. Fix \(k\ge1\) and any finite list of odd primes with \(v_2(\operatorname{ord}_p(2))\le k\). Let \(O\) be the least common multiple of the odd parts of these orders. Choose positive exponents \(A_i\), \(0\le i<k\), that are multiples of \(O\), satisfy \(v_2(A_i)=i\), and are superincreasing: \(A_i>\sum_{j<i}A_j\). The product
\[
                 c=\prod_{i=0}^{k-1}(1+2^{A_i})
\]
has exactly \(2^k\) binary digits equal to one, because all subset sums of the \(A_i\) are distinct. For a tested order of 2-adic depth \(e>0\), the factor with \(i=e-1\) vanishes modulo \(p\). For odd order, \(c\equiv2^k\bmod p\), so the negative of \(c\) does not lie in that odd-order subgroup. All these primes therefore fail even first-power incidence. In particular, every finite screen covering all shifts of weight at most \(2^k\) must use a prime whose base-2 order has 2-adic depth at least \(k+1\).

## An alternative over arbitrarily long regularly spaced digit patterns

This separate result uses the [simple primitive prime theorem for integer-base cyclotomic values](integer-cyclotomic-simple-primitive-primes.md), which itself uses the December spectral-height preprint. Unlike the finite small-weight certificates, it can handle an arbitrarily large binary weight in a restricted digit geometry.

Suppose \(d,u\ge1\), \(C(T)\in\mathbb Z[T]\), and
\[
 \Phi_d(T)\mid C(T)+2^bT^a\quad\text{in }\mathbb Q[T],
 \qquad a\ge0,\quad b\in\mathbb Z .
\]
Whenever \(c=C(2^u)>0\) and \(du\) exceeds the absolute rank threshold in the cited primitive-prime theorem, an ordinary prime witnesses every exact positive valuation of \(2^n+c\) infinitely often. Indeed, take a prime \(p\) with exact order \(du\) modulo \(p\) and \(v_p(2^{du}-1)=1\). Then \(2^u\bmod p\) has exact order \(d\), so \(-c\equiv2^{au+b}\bmod p\); evaluating the divisibility is legitimate after clearing the powers of two in the denominator. The prime is ordinary by LTE, since \(du\mid p-1\) and \(p\nmid(p-1)/(du)\). The lift in the opening paragraph applies unchanged. The exponent \(au+b\) used to check subgroup membership need not itself be positive.

For an explicit uniform family, start from the grid of \(k+1\) binary digits at positions \(v,v+u,\ldots,v+ku\), where \(u,k\ge1\), \(v\ge0\), and delete any one digit at position \(v+ju\). The remaining positive shift \(c\) satisfies
\[
 c+2^{v+ju}
 =2^v\frac{2^{(k+1)u}-1}{2^u-1}.
\]
A simple primitive prime of rank \((k+1)u\) therefore supplies the recurrence when \((k+1)u\) is sufficiently large, with no restriction on which digit is deleted or how large the weight is. As another example \(c=2^u-1\) has the incidence \(c+2=2^u+1\), giving the recurrence for all sufficiently large \(u\) by a simple primitive prime of rank \(2u\). These are infinite structured families of shifts, not a covering of all fixed shifts.
