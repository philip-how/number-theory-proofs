# Recurring prime powers for binary shifts of weights eight through ten

*AI-assisted finite certificate with exact arithmetic.*

Every positive integer \(c\) whose binary expansion has eight, nine, or ten ones admits an odd prime \(p\le550000\) such that every positive exact valuation of \(2^n+c\) at \(p\) occurs infinitely often. Together with the [earlier certificates](dyadic-sparse-binary-reverse-shifts.md), this covers all positive shifts of binary weight at most ten. There is no bound on the positions of those digits. This is a result about recurring nonsquarefree terms, not fixed-shift squarefree infinitude.

Call a prime ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). For an ordinary prime a first-power contact, \(-c\in\langle 2\bmod p\rangle\), suffices: the order modulo \(p^e\) is \(p^{e-1}\operatorname{ord}_p(2)\) by LTE, so the subgroup lifts to the whole preimage of the subgroup modulo \(p\). A solution exponent class at depth \(e\) then has exactly one of its \(p\) lifts at depth \(e+1\). The other classes give exact depth \(e\).

## What the finite computation checks

Write \(c=\sum_{i=0}^{w-1}2^{e_i}\) for \(w=8,9,10\). A shift of every exponent by the same integer does not change any subgroup test; negative exponents can be used modulo odd primes. The tests at 3 and 5 are primitive-root tests, so an uncovered tuple must give zero at both. If \(a_j\) counts exponent positions of class \(j\bmod 4\), this means
\[
 a_0-a_1+a_2-a_3=0\bmod3,\qquad
 a_0+2a_1-a_2-2a_3=0\bmod5.
\]
Rotate the class counts to the lexicographically largest rotation. Enumerating the nonnegative counts gives \((2,2,2,2),(4,1,0,3),(5,1,2,0),(7,0,0,1)\) at weight eight and \((4,1,2,2),(5,3,1,0),(6,0,0,3),(7,0,2,0)\) at weight nine, and \((4,1,4,1),(4,3,1,2),(5,5,0,0),(6,0,2,2),(7,2,1,0)\) at weight ten. Subtract the exponent of one class-zero term and set it aside as the fixed leading summand 1.

At each modulus \(L\), an exponent tuple can be represented canonically by translating in turn by the negative of each of its positions. Re-sort the results by exponent class mod 4 then by residue, keep the lexicographically largest class-count vector, and break ties by lexicographically smallest residue tuple. In reducing a surviving tuple at a larger modulus back to \(L\), the translation giving this canonical representative can be lifted by using the actual exponent of the same term. Thus all canonical survivors at the larger modulus come from lifting the stored survivors at \(L\) and canonicalizing again. Equal residues at an intermediate modulus are allowed.

At each stage, all ordinary primes up to 550000 whose orders divide the stage modulus are tested (lifting need test only newly applicable primes). Where the order is \(p-1\), failure requires zero modulo \(p\). The verifier joins partial sums modulo the product of selected such primes before applying the other subgroup tests. The chains of canonical survivor counts are
\[
\begin{array}{c|rrrrrr}
 L&180&6480&45360&317520&1587600&17463600\\\hline
 \text{weight eight}&34&3884&1216&169&211&0
\end{array}
\qquad
\begin{array}{c|rrrrrr}
 L&180&1260&13860&41580&831600&10810800\\\hline
 \text{weight nine}&115&68&52&34&39&0 .
\end{array}
\]
The modulus chain is not a bound on \(c\). It is a finite covering of exponent residues.

At weight ten the successive counts are `1016, 1294, 1495, 115, 116, 280, 5, 4, 4, 4, 0` along the eleven moduli given in the verifier. The two stages with empty primitive-prime lists apply the ordinary tests directly; the last grows the power of 2 in the modulus and eliminates the four survivors.

~~~python
from collections import defaultdict
from itertools import product
from math import prod

LIMIT = 550_000
spf = [0] * (LIMIT + 1)
for p in range(2, LIMIT + 1):
    if spf[p] == 0:
        spf[p] = p
        if p*p <= LIMIT:
            for v in range(p*p, LIMIT + 1, p):
                if spf[v] == 0:
                    spf[v] = p

def order(p):
    n = d = p-1
    while n > 1:
        q = spf[n]
        while n % q == 0:
            n //= q
        while d % q == 0 and pow(2, d//q, p) == 1:
            d //= q
    return d

catalogue = [(p, order(p)) for p in range(3, LIMIT+1, 2) if spf[p] == p]

def tests(L, old):
    out = []
    for p,d in catalogue:
        if L % d or old % d == 0 or pow(2,p-1,p*p) == 1:
            continue
        v = [1]
        for _ in range(1,d):
            v.append(2*v[-1] % p)
        out.append((p,d,v,{p-z for z in v}))
    return out

def canon(row,L):
    arr = (0,) + row
    best_key = best = None
    for e in arr:
        u = tuple(sorted(((z-e) % L for z in arr), key=lambda z:(z%4,z)))
        v = tuple(-sum(z % 4 == j for z in u) for j in range(4))
        key = (v,u)
        if best_key is None or key < best_key:
            best_key,best = key,u[1:]
    return best

def allowed_counts(weight):
    for a in range(1,weight+1):
        for b in range(weight+1-a):
            for c in range(weight+1-a-b):
                d = weight-a-b-c
                counts = (a,b,c,d)
                if (a-b+c-d)%3 or (a+2*b-c-2*d)%5:
                    continue
                if counts == max(counts[j:]+counts[:j] for j in range(4)):
                    yield counts

def partial(opts,powers,eq,M,include_unit):
    row = [0]*len(opts)
    vals = [[powers[e] for e in o] for o in opts]
    def go(i,s):
        if i == len(opts):
            yield s % M, tuple(row)
            return
        for j,e in enumerate(opts[i]):
            if i and eq[i] and row[i-1] > e:
                continue
            row[i] = e
            yield from go(i+1,s+vals[i][j])
    return go(0,int(include_unit))

def stage(rows,L,old,prim,weight):
    T = tests(L,old)
    assert all(any(p==q and d==p-1 for p,d,_,_ in T) for q in prim)
    T = [t for t in T if t[0] not in prim]
    M = prod(prim)
    seen = set()
    if rows is None:
        data = []
        for a,b,c,d in allowed_counts(weight):
            classes = (0,)*(a-1)+(1,)*b+(2,)*c+(3,)*d
            data.append((classes,[range(e,L,4) for e in classes]))
    else:
        data = ((row,[range(e,L,old) for e in row]) for row in rows)
    for key,opts in data:
        eq = [False]+[x==y for x,y in zip(key,key[1:])]
        powers = {e: pow(2,e,M) for o in opts for e in o}
        half = len(opts)//2
        left = defaultdict(list)
        for residue,l in partial(opts[:half],powers,eq[:half],M,True):
            left[residue].append(l)
        for residue,r in partial(opts[half:],powers,[False]+eq[half+1:],M,False):
            for l in left.get((-residue)%M,()):
                if eq[half] and l[-1] > r[0]:
                    continue
                row = l+r
                if all((1+sum(v[e % d] for e in row))%p not in neg
                       for p,d,v,neg in T):
                    seen.add(canon(row,L))
    return seen

chain8 = [
    (180, [181,61,37,19,13,11,5,3], 34),
    (6480, [1621,541,163], 3884),
    (45360, [2269,757,421,379,211], 1216),
    (317520, [8821,883,491,197], 169),
    (1587600, [56701,701,101], 211),
    (17463600, [97021,89101], 0),
]
chain9 = [
    (180, [181,61,37,19,13,11,5,3], 115),
    (1260, [421,211,29], 68),
    (13860, [4621,661,67], 52),
    (41580, [757,541,379], 34),
    (831600, [34651,14851,9901], 39),
    (10810800, [450451,300301], 0),
]
chain10 = [
    (180, [181,61,37,19,13,11,5,3], 1016),
    (1260, [421,211,29], 1294),
    (13860, [4621,661,67], 1495),
    (41580, [757,541,379], 115),
    (207900, [34651,14851,9901], 116),
    (831600, [], 280),
    (10810800, [450451,300301], 5),
    (183783600, [504901,321301], 4),
    (1286485200, [476477,420421], 4),
    (14151337200, [471901,308309], 4),
    (28302674400, [], 0),
]
for weight,chain in [(8,chain8),(9,chain9),(10,chain10)]:
    rows = None
    prev = 1
    for L,primes,count in chain:
        rows = stage(rows,L,prev,primes,weight)
        assert len(rows) == count, (weight,L,len(rows))
        prev = L
~~~

The final empty sets prove that some ordinary prime passes every eight-, nine-, or ten-digit tuple, and therefore supplies the stated recurring exact valuations.
