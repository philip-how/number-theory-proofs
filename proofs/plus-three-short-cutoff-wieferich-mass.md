# The Wieferich mass needed to cover the short-cutoff rows of \(2^n+3\)

*AI-assisted proof note, 16 December 2026. Includes a finite certificate and uses the externally reported PrimeGrid search through \(2^{64}\).*

Let \(Y=Y(X)\to\infty\) with \(Y=o(X\log X)\). Suppose the rows \(1\le n\le X\) with a square witness \(p\le Y\) have upper density one. Then there must be at least **27,010** previously unknown base-2 Wieferich primes \(p\) for which \(-3\in\langle 2\bmod p^2\rangle\). This is a necessary condition on near-cutoff coverage, not a lower bound on the number of such primes that exist. Witnesses beyond \(Y\) are outside the argument. A cover by finitely many prime-square progressions is already impossible: use \(n\equiv0\) modulo their odd-prime periods, since \(2^0+3=4\) has no odd square divisor and \(p=2\) is inactive for \(n\ge2\).

## Size and exact-order constraints

The [PrimeGrid completion thread](https://www.primegrid.com/forum_thread.php?id=10037&nowrap=true) reports no base-2 Wieferich primes other than 1093 and 3511 below \(2^{64}\). Neither prime is relevant here: with \(d=364,1755\) respectively, \((-3)^d\not\equiv1\bmod p^2\). We use that completed search as an input; the finite check below does not rerun it.

For any relevant \(p\), the powers \(2,-3\) belong to the same group modulo \(p^2\) of order \(d=\operatorname{ord}_p(2)\). For \(p>2^{64}\), count rationals \(2^a(-3)^b\), \(a,b\in\mathbb Z\), with the squared absolute numerator and denominator both less than \(2^{127}\). There are 7687, all distinct modulo \(p^2\) because cross-multiplication gives a nonzero difference of absolute value below \(2^{128}\). If \(d\) is even the group also contains \(-1\), so including both signs doubles the count. Thus \(d\ge7687\), and \(d\ge15374\) when even.

Moreover, \(p^2\) divides both \(\Phi_d(2)\) and \(3^d-(-1)^d\). The first assertion uses exact order \(d\) already modulo \(p\), so none of the proper divisor layers in \(2^d-1\) contains \(p\). The finite gcd calculation below eliminates all \(d\le30000\). For all larger \(d\), the cyclotomic product gives
\[
 \log_2\Phi_d(2)<\varphi(d)+2
\]
because \(\prod_{a\ge2}(1-2^{-a})>1-\sum_{a\ge2}2^{-a}=1/2\), and the \(a=1\) factor is also \(1/2\). Thus the number of relevant primes with a fixed order \(d\) is at most \(\lfloor\varphi(d)/128\rfloor\), using \(p^2>2^{128}\) and evenness of \(\varphi(d)\).

## Count only rows not already hit by ordinary primes

The [ordinary-square density note](plus-three-ordinary-square-cutoff.md) gives \(\rho>0.88127\) for avoiding ordinary prime squares through \(Y\). A relevant Wieferich prime of order \(d\) has one hit class \(a\bmod d\). Among its rows, remove the four ordinary hit classes \(17\bmod20,\ 17\bmod21,\ 33\bmod110,\ 46\bmod156\), for prime squares at 5, 7, 11 and 13. Only two pairs intersect, giving \(17\bmod420,\ 143\bmod2310\), and there are no triple intersections. Thus the upper contribution per relevant prime among ordinary-free rows is \(Xw_d+O(1)\), where
\[
 w_d=\frac1d\max_{a\bmod \gcd(d,60060)}
 \left[1+\sum_{(b,m,s)}s\,\frac{\gcd(d,m)}m\,\mathbf1_{a\equiv b\bmod\gcd(d,m)}\right].
\]
The six triples use sign \(-1\) for the four single classes and \(+1\) for the two intersections. The CRT formula counts each intersection with \(a\bmod d\). Adding the \(O(1)\) errors for \(p\le Y\) costs \(O(\pi(Y))=o(X)\). Consequently upper density one requires total weight at least \(\rho>0.88127\) from the relevant primes.

Give each order \(d>30000\) its maximum capacity \(\lfloor\varphi(d)/128\rfloor\) and its upper weight \(w_d\), rounded upward to a multiple of \(10^{-18}\). Greedy allocation in descending weight maximizes the rounded sum for a given number of primes. For 27,009 primes it is at most \(0.881244128361251614\); the next unit of capacity has weight \(0.000031977486848555\) at \(d=31272\). Orders above 100,000 have weight below \(10^{-5}\), so cannot improve the bound. This proves the count.

## Reproducible certificate

The order scan uses only integer gcds and the cyclotomic product. Plain arbitrary-precision Euclid suffices; the completed scan used accelerated unimodular Euclidean steps with plain-Euclid checks.

~~~python
from math import gcd

Q = 10**18
B = 100000
phi = list(range(B + 1))
spf = [0] * (B + 1)
for q in range(2, B + 1):
    if spf[q] == 0:
        for j in range(q, B + 1, q):
            if spf[j] == 0:
                spf[j] = q
            phi[j] -= phi[j] // q

def rad_primes(n):
    while n > 1:
        q = spf[n]
        yield q
        while n % q == 0:
            n //= q

def cyclo2(d):
    divisors = [(1, 1)]
    for q in rad_primes(d):
        divisors += [(s*q, -sign) for s, sign in divisors]
    num = den = 1
    for s, sign in divisors:
        if sign == 1:
            num *= (1 << (d//s))-1
        else:
            den *= (1 << (d//s))-1
    assert num % den == 0
    return num // den

assert sum(
    (2**max(a,0)*3**max(b,0))**2 < 2**127
    and (2**max(-a,0)*3**max(-b,0))**2 < 2**127
    for a in range(-64,65) for b in range(-42,43)
) == 7687
for p, d in [(1093,364),(3511,1755)]:
    assert pow(-3,d,p*p) != 1
for d in range(7687,30001):
    if d % 2 == 0 and d < 15374:
        continue
    g = gcd((1 << d)-1, 3**d-(-1)**d)
    if g >= 2**128:
        assert gcd(g, cyclo2(d)) < 2**128

L = 60060
terms = [(17,20,-1),(17,21,-1),(33,110,-1),(46,156,-1),
         (17,420,1),(143,2310,1)]
for p, a, m in [(5,17,20),(7,17,21),(11,33,110),(13,46,156)]:
    assert pow(2,a,p*p) == p*p-3 and pow(2,m,p*p) == 1
cache = {}
weights = []
for d in range(30001, B+1):
    h = gcd(d,L)
    if h not in cache:
        cache[h] = max(
            L + sum(s*(L//m)*gcd(h,m) for a,m,s in terms
                    if (r-a) % gcd(h,m) == 0)
            for r in range(h)
        )
    weight = (Q*cache[h]+L*d-1)//(L*d)
    weights.append((weight,phi[d]//128,d))
weights.sort(reverse=True)
total = used = 0
for w, cap, d in weights:
    n = min(cap, 27010-used)
    if used+n == 27010:
        assert total+(n-1)*w == 881244128361251614
        assert total+n*w == 881276105849100169
        assert d == 31272 and w > Q//B
        break
    total += n*w
    used += n
else:
    raise AssertionError("insufficient capacity")
~~~

## A finite dependency core for other fixed shifts

For a general fixed squarefree integer shift \(c\), prime 2 is inactive for \(n\ge2\). For each odd square-witness prime, the hit class has period \(p d_p\) if \(p\) is ordinary and \(d_p\) if it is Wieferich; here \(d_p=\operatorname{ord}_p(2)\). In any finite collection, keep all the Wieferich classes and the ordinary classes reachable from prime factors of their periods by descending edges \(p\longrightarrow q\) for prime divisors \(q\mid d_p\). This core is a cover if and only if the original collection is a cover.

To see this, delete the remaining ordinary primes in decreasing order. A prime \(p\) being deleted divides no remaining period other than its own: smaller ordinary primes have smaller tame moduli, and any dependence from a kept class would place \(p\) in the core. Thus any survivor of the other classes can freely choose its \(p\)-coordinate to avoid the deleted ordinary class. In density form, adding such a class loses at most a factor \(1-1/p\) from the surviving fraction.

For example, if all the Wieferich classes under consideration come from 1093 and 3511, their periods are 364 and 1755. The closure contains only the possible ordinary primes \(3,5,7,13\) (apart from inactive 2). Even allowing every such class, their period reciprocals sum to
\[
 1/6+1/20+1/21+1/156+1/364+1/1755<0.275.
\]
Hence this finite system cannot cover, for any squarefree \(c\). The finite statement also applies to every prime collection below the reported \(2^{64}\) search bound.

If the set of relevant Wieferich primes is finite and its core leaves positive periodic density, then a positive fraction of actual rows avoid **all** square witnesses through any \(Y\to\infty\) with \(Y=o(X\log X)\). Indeed, appending ordinary primes up to \(U\) in ascending order gives finite-screen density \(\gg_c 1/\log U\). On \(P\le p<2P\) the count with \(d_p\le T\) is \(O(\min(T^2,P)/\log P)\), since the small-order primes divide \(\prod_{e\le T}(2^e-1)\). Partial summation bounds the tail of the ordinary hit densities \(\sum_{p>U}1/(p d_p)\) by \(O(U^{-1/2}/\log U)\), smaller than that finite-screen lower bound for large \(U\). Actual row counts introduce only \(O(\pi(Y))=o(X)\) extra errors. Finiteness of the relevant Wieferich set is not asserted here.
