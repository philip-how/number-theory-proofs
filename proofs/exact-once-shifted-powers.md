# Exact-once primes in shifted powers

For $2^n+3$ there is an explicit infinite progression on which **1,000 specified primes** divide every term to valuation one and no prime $p\le1000$ divides a term to valuation at least two. The prime $5$ is an additional valuation-one factor. This is a finite marker set preserved across infinitely many rows, not a claim of whole-term squarefreeness.

The [certificate data](exact-once-1000-certificate.json) give the starting exponent $n$, period $M$, and the list of primes. They can be checked directly:
~~~python
import json
from math import isqrt

with open("exact-once-1000-certificate.json") as f:
    data = json.load(f)
# Parse large strings in chunks to avoid Python's decimal safety limit.
def big(s):
    a = 0
    for i in range(0, len(s), 9):
        t = s[i:i+9]
        a = a*10**len(t)+int(t)
    return a
n, M = big(data["n"]), big(data["M"])
ps = data["primes"]
def prime(p):
    return p > 1 and all(p % d for d in range(2, isqrt(p)+1))
assert n > 0 and M > 0 and len(set(ps)) == len(ps) == 1000
for p in ps+[5]:
    assert prime(p)
    r = (pow(2,n,p*p)+3) % (p*p)
    assert r != 0 and r % p == 0 and pow(2,M,p*p) == 1
for p in range(3,1001,2):
    if prime(p):
        assert (pow(2,n,p*p)+3) % (p*p) != 0
        assert pow(2,M,p*p) == 1
~~~
The prime $2$ never divides $2^n+3$.

## A conditional route to arbitrarily many markers

Fix coprime integers $A\ge2$, $c\ge1$. Let $W(Y)$ count primes $p\le Y$, $p\nmid Ac$, that are Wieferich to both bases $A$ and $c$. If $\liminf W(Y)/\log Y=0$, then every fixed exponent progression contains rows with arbitrarily many distinct exact-once primes in $A^n+c$. Conversely, a uniform bound on the number of exact-once primes in any one progression forces $W(Y)\gg\log Y$ for all large $Y$.

In a progression $n=n_0+Mk$, put $q=A^M$ and $U_k=A^{n_0}q^k+c$. On the block $3K/4\le k\le K$, the least common multiple has logarithm $\gg K^2$. For each prime choose an index $j$ of maximal valuation. Every other occurrence has valuation at most that of $c(q^{|i-j|}-1)$, since $\gcd(U_i,U_j)$ divides this number. Each gap appears at most twice. Thus the product of the terms divided by their least common multiple divides $\prod_{d'\le K/4+1}[c(q^{d'}-1)]^2$. The former product has log at least $(3/16+o(1))K^2\log q$, and the latter bound is $(1/16+o(1))K^2\log q$. Each prime contributes only $O(K)$ to the log of the least common multiple. Taking $K$ a sufficiently small multiple of $\log Y$ shows that $\gg\log Y$ different primes through $Y$ hit some exponent of every fixed progression.

The hypothesis ensures infinitely many eligible primes that are not common Wieferich. Discard the finitely many dividing $2AcM$. For such a prime take the least nonnegative exponent parameter $k$ at which it hits modulo $p$, so $k<t=\operatorname{ord}_p(q)$. If $p$ is ordinary to base $A$, then $v_p(q^t-1)=1$ since $p\nmid M$ and both orders modulo $p$ divide $p-1$. Thus if the first hit is square-divisible, the hit at $k+t$ is exact once. If $p$ is Wieferich to $A$ but not to $c$, no tame hit can lift to a square hit, by raising a proposed congruence to $p-1$. This gives arbitrarily large exact-once primes in the progression. Freeze each previously chosen valuation by passing to a subprogression modulo its period at $p^2$, and iterate. Conversely, freeze a maximal finite set in a progression with bounded marker count; every further eligible prime outside a fixed finite set must be common Wieferich. The least-common-multiple bound then gives the claimed logarithmic lower bound for $W$.

These arguments do not exclude squares at other primes.
