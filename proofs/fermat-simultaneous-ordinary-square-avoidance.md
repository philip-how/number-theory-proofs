# Simultaneous avoidance of ordinary prime squares at all dyadic levels

*Research note for [Erdős #1102](https://www.erdosproblems.com/1102), December 2026. AI-assisted derivation; no priority claim.*

**Theorem.** A set of odd positive integers $m$ of relative natural density greater than $0.474$ has the following property: for every $s\ge0$, neither $2^{2^s m}+1$ nor $2^{2^s m}-1$ is divisible by the square of a base-2 non-Wieferich prime. This does not exclude squares from Wieferich primes.

## The exact ordinary moduli

For $p>2$, write $\operatorname{ord}_p(2)=2^r d$ with $d$ odd. If $r\ge1$, $p$ can divide the plus term only for $s=r-1$, and then precisely when $d\mid m$. For the minus term it can divide precisely when $s\ge r$ and $d\mid m$. If $r=0$, only the minus term is possible. At an ordinary prime, lifting the exponent adds exactly $v_p(m)$ to the initial valuation one. Thus over **both** signs and **all** levels, the square-divisor condition at $p$ is exactly $pd\mid m$. In particular the moduli are odd.

For the density lower bound we may forbid $pd\mid m$ even when $p$ is Wieferich: removing these extra moduli only makes the admissible set smaller. This is not the true criterion for Wieferich square factors, which can occur even when $p\nmid m$.

## Summable tail

For each $r\ge1$ put $C=2^r$. Then $p\equiv1\bmod C$. In a dyadic interval $P<p\le2P$ with $P\ge C^2$, split at $d=4\sqrt P/C$. For each smaller $d$, the relevant primes divide $2^{Cd/2}+1$, so they number at most $(Cd\log 3)/(2\log P)$. Their total reciprocal weight $1/(pd)$ is at most $2\log 3/(\sqrt P\log P)$. For the larger $d$'s, the interval form of [Brun–Titchmarsh](https://doi.org/10.1112/S0025579300004708) bounds the number of primes by $8P/(C\log P)$, giving weight at most $2/(\sqrt P\log P)$. Therefore for each $C$ the tail above $R\ge C^2$ is at most
$
 \frac{15}{\sqrt R\log R},
$
by summing the geometric series. This estimate also applies to the separate $r=0$ group, using $C=2$ just for the progression bound and counting prime divisors of $2^d-1$ in the small-order step.

Take $Y=10^6$. For the nine dyadic levels $2\le C\le1000$, and the extra $r=0$ group, the sum above $Y$ is at most $150/(1000\log Y)$. For $C\ge1024$, above $C^2$ use the same dyadic tail, and below $C^2$ bound by the harmonic sum over all integers $1+Ck$ to get $(1+\log C)/C$. Thus the total tail weight above $Y$, in both signs, is at most
$
 T=\frac{150}{1000\log(10^6)}
    +\frac{2+22\log 2}{1024}
    +\frac{15}{1024\log(1024)}
 <0.029847 .
$
In particular the sum of reciprocal moduli converges. Finite sets of forbidden moduli have a relative density among odd integers by the Chinese remainder theorem, and the relative upper density of the remainder is bounded by the remaining reciprocal tail: the number of odd multiples of any odd $b\le X$ is at most $X/(2b)+1/2$, and $\#\{b\le X\text{ in a fixed summable family}\}=o(X)$. The latter follows by separating finitely many $b$ and using $\#\{b\le X\}\le X\sum_{b\le X}1/b$ on the tail. This proves existence of the natural density for the exact ordinary moduli as well.

## Explicit density certificate

Restrict to odd $m$ coprime to $255=3\cdot5\cdot17$, a relative density $128/255$. A forbidden modulus $pd$ intersecting $255$ cannot hit these $m$. Each of the others still has conditional density $1/(pd)$. Summing a rational upper approximation for $p\le10^6$ gives a head weight at most $0.029185917300$. Adding $T$ and taking the union bound leaves density at least
$
 \frac{128}{255}(1-0.029185917300-0.029847)>0.474.
$
If only the plus sign is tested, the same certificate omits the odd-order group: its head is $0.021467332053$ and its tail is less than $0.028760$, giving density greater than $0.478$.

~~~python
from fractions import Fraction as F
from math import gcd

Y, S = 10**6, 10**12
spf = [0] * (Y + 1)
plus = both = 0
for p in range(2, Y + 1):
    if spf[p]:
        continue
    spf[p] = p
    for v in range(p * p, Y + 1, p):
        if not spf[v]:
            spf[v] = p
    if p == 2:
        continue
    o = r = p - 1
    while r > 1:
        ell = spf[r]
        while r % ell == 0:
            r //= ell
        while o % ell == 0 and pow(2, o // ell, p) == 1:
            o //= ell
    d = o // (o & -o)
    b = p * d
    if gcd(b, 255) == 1:
        u = (S + b - 1) // b
        both += u
        if o % 2 == 0:
            plus += u
assert (plus, both) == (21467332053, 29185917300)
tail = F(150, 13800) + (2 + 22 * F(694, 1000)) / 1024 + F(15, 1024) / F(693, 100)
assert tail < F(29847, 10**6)
assert F(128, 255) * (1 - F(both, S) - tail) > F(474, 1000)
~~~

## Other fixed bases and multiplier sets

More generally, take a finite set $S$ of primes containing $2$, and finitely many fixed bases each divisible by every prime of $S$. There is a positive relative natural density of $S$-coprime $m$ avoiding all ordinary prime squares in both signs, in every base, at **every** $S$-smooth multiplier of $m$. For each eligible $p$, decompose its order as $Ad$ with $A$ supported on $S$ and $d$ coprime to $S$. The exact ordinary modulus for the union of tests is $pd$: the minus sign at multiplier $A$ realizes it, and a multiplier supported on $S$ cannot introduce any prime dividing $pd$. For fixed $A>1$, $p\equiv1\bmod A$. The preceding dyadic argument with $\varphi(A)\asymp_S A$ and the product-height bound for the fixed base gives weight $O((1+\log A)/A)$, with $A=1$ separately summable from $d\gg\log p$. The sum over $S$-smooth $A$ converges, as do the sums over the finite bases. In each finite sieve the prime-adic valuations of the input are independent and the events of avoiding divisibility are decreasing, so Harris's inequality gives a lower bound by the product of their individual probabilities. This product stays positive as more moduli are included, and the summable tail gives natural density. This argument makes no assertion about the Wieferich obstruction.

## Almost all fixed-order almost primes work simultaneously

Write $\Omega(m)$ for the number of prime factors with multiplicity, and let $B_k(X)$ count odd $m\le X$ with $\Omega(m)=k$ that fail at least one of the ordinary-square tests over both signs and all dyadic levels. Put
$
 \mathcal F=\{p>2:p \text{ is base-2 non-Wieferich, and }\operatorname{ord}_p(2)
                        \text{ is a power of }2\}.
$
Then $B_1(X)=O(\sqrt X/\log X)$, and for each fixed $k\ge2$,
$
 B_k(X)\sim
 \left(\sum_{p\in\mathcal F}\frac1p\right)
 \frac{X(\log\log X)^{k-2}}{(k-2)!\log X}.
$
Thus a relative density-one set of the $k$-almost-prime odd parts works, with the leading exceptional term arising only from ordinary powers of two in the order.

For $k=1$ an offending modulus $pd$ must be prime, so $d=1$ and $p\in\mathcal F$. Count all primes of such an order, including Wieferich primes as an upper bound. On $P<p\le2P$, put $C=\operatorname{ord}_p(2)$, a power of two. For $C\le\sqrt P$, the product of possible primes divides $2^{C/2}+1$, so summing the resulting $O(C/\log P)$ over these $C$'s gives $O(\sqrt P/\log P)$. For $\sqrt P<C\le P^{3/4}$, use the Brun–Titchmarsh count in $1\bmod C$ and sum $O(P/(C\log P))$ instead. For the remaining $C\le2P$, count all numbers in $1\bmod C$, giving $O(P^{1/4}+\log P)$. Dyadic summation proves the bound.

For fixed $k\ge2$, first discard all moduli $b=pd>\sqrt X$. Since $d<p$, these have $p>X^{1/4}$. The earlier tail argument at general $Y$, splitting the dyadic levels at $C=\sqrt Y$, gives $\sum_{p>Y}1/(pd)\ll (\log Y)/\sqrt Y$ over both signs. Counting all odd multiples gives $O(X^{7/8}\log X)$ exceptional inputs from the discarded moduli. For the remaining $b\le\sqrt X$, write $m=b u$ and apply [Landau's fixed-order almost-prime estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/912EC9C6F7F0978E0E40B93FB418934E/S0013091500021349a.pdf/div-class-title-a-simple-proof-of-a-theorem-of-landau-div.pdf) to $\Omega(u)=k-\Omega(b)$. Moduli with $\Omega(b)=k$ give at most $\sqrt X$ rows. Those with $2\le\Omega(b)<k$ contribute only $O_k(X(\log\log X)^{k-3}/\log X)$ for $k\ge3$, using the summable reciprocal weights. This leaves only the prime moduli in $\mathcal F$.

For each fixed $p\in\mathcal F$, the odd multiples of $p$ with $\Omega(m)=k$ have leading term $X(\log\log X)^{k-2}/(p(k-2)!\log X)$. Restricting the quotient to odd integers does not change the Landau leading term, since even inputs have one fewer prime factor after division by two. Intersections for finitely many different $p$'s are lower order, by that same loss of one more factor. The sum over $p$ beyond any fixed threshold up to $\sqrt X$ is bounded by a constant times its reciprocal tail times this common scale. Taking the threshold to infinity gives the stated coefficient, which is positive since $3\in\mathcal F$. No part of the estimate rules out Wieferich square divisors.


## Size distribution of the entire ordinary square part

Let \(d_p\) be the odd part of \(\operatorname{ord}_p(2)\). For an odd input \(u\), define
\[
 L(u)=\prod_{\substack{p\ \mathrm{ordinary}\\d_p\mid u}}
       p^{\lfloor(1+v_p(u))/2\rfloor}.
\]
For each ordinary prime the exponent in this product is its largest exponent in the square-root part across all dyadic colors and both signs. In fact the same value is realized by the minus sign at every sufficiently large color for that \(u\). This is because the valuation at an eligible ordinary \(p\) is exactly \(1+v_p(u)\), and eventually every relevant dyadic order divides the minus exponent. In particular \(L(u)\mid u\).

### Upper tail, limiting law, and logarithmic moments

For uniform odd \(u\le X\), uniformly in \(X\), as \(T\to\infty\) one has
\[
 \Pr(\log L(u)>T)\le
 \exp\!\left(-(\tfrac12-o(1))\sqrt{T\log T}\right).
\]
The same holds conditional on squarefree odd \(u\), with a constant adjustment. Unlike the avoidance theorem, this bounds the size when ordinary squares do occur. It does not constrain genuine Wieferich square factors.

Here is a useful tail estimate without separating the dyadic colors. On \(Y<p\le2Y\), for a given odd rank \(d\), an exact order \(m=2^r d\) supports at most \(O(\min(m/\log Y,Y/m))\) primes, by the size of \(2^m-1\) and the progression \(1\bmod m\). Sum over the geometric sequence of \(m\), splitting at \(\sqrt{Y\log Y}\), to get \(O(\sqrt{Y/\log Y})\) primes for each \(d\). Weight by \(1/(Yd)\) and sum over \(d\le2Y\). Dyadic summation gives
\[
 \sum_{p>Y}\frac{1}{p d_p}\ll\frac{\sqrt{\log Y}}{\sqrt Y}.
\]
Since an ordinary contributor requires \(p d_p\mid u\), this bounds the probability of a prime contributor above \(Y\), up to an absolute constant for the finite odd sample.

On the complementary event \(L(u)\) divides the \(Y\)-smooth part \(u_{\le Y}\) of \(u\). For \(0<\theta\le1/4\), nonnegative divisor expansion, together with \(\Pr(d\mid u)\le 2/d\) for odd \(d\), gives
\[
 \mathbb E_X u_{\le Y}^{\theta}
 \le 2\prod_{3\le p\le Y}\frac{1-1/p}{1-p^{\theta-1}}.
\]
For \(z=\theta\log Y\) the logarithm of the product is \(O(e^z)\): bound it by \(\sum_{p\le Y}(p^\theta-1)/p\) up to an absolute constant, use \(p^\theta-1\le \theta(\log p)p^\theta\), and apply Chebyshev summation. Set \(\log Y=\sqrt{T\log T}\), \(v=T/\log Y\) and \(z=\log v\). Markov's inequality bounds the smooth contribution by \(\exp(-v\log v+O(v))\). The main exponents of this bound and the large-prime bound both equal \(-(\tfrac12-o(1))\sqrt{T\log T}\). Conditioning on squarefree odd inputs costs only a bounded factor since they have positive density.

Finite-prime truncations have the exact limiting CRT law, with independent geometric \(p\)-adic valuations under uniform odd sampling. Conditional on squarefreeness the limiting valuations are independent Bernoulli, with \(\Pr(p\mid u)=1/(p+1)\). Truncating high valuations at finitely many primes and then using the contributor tail proves convergence in total variation, also for the whole collection of ordinary square-root parts at all colors. The displayed bound gives convergence of every fixed logarithmic moment. In particular the limiting mean logarithm for ordinary odd sampling is
\[
 \mathbb E\log L=\sum_{p\ \mathrm{ordinary}}
 \frac{\log p}{d_p}\,\frac{p}{p^2-1},
\]
by writing the local exponent as \(\sum_{j\ge1}1_{v_p(u)\ge2j-1}\).

### Actual near-maximal ordinary parts and infinite power moments

The [positive-density overlap](dyadic-squarefree-order-prime-density.md) of ordinary primes with squarefree odd rank and one of the first three positive dyadic order colors produces a fixed color with \(\gg Y/\log Y\) such primes in infinitely many dyads \((Y/2,Y]\). Fix \(\eta<1\) sufficiently close to one and discard primes with \(P^+(q-1)>Y^\eta\), by the [shifted-prime sieve above](fermat-prime-companion-chain-amplification.md#a-stronger-consequence-on-squarefree-odd-part-exponents). A positive proportion remain in these dyads; call them \(\mathcal Q\). Put \(M=\operatorname{lcm}_{q\in\mathcal Q}d_q\). Then \(M\) is squarefree, coprime to the primes in \(\mathcal Q\), and \(\log M=O(Y^\eta)\). On
\[
 U=M\prod_{q\in\mathcal Q}q
\]
each \(q\) gives an actual prime of exact depth two in the plus row of the fixed selected color. The ordinary square-root part of that row has logarithm \(\log U+O(Y^\eta)\), since it divides \(U\) and contains \(\prod_{q\in\mathcal Q}q\). Thus the typical small size does not extend to a pointwise bound.

In the limiting CRT law, conditional on \(M\mid u\), the \(q\)-divisibility events for \(q\in\mathcal Q\) are independent with means \(1/q\). The ordinary square-root product contains every such \(q\). Consequently
\[
 \mathbb E L^\theta\ge \frac1M
        \prod_{q\in\mathcal Q}\left(1+\frac{q^\theta-1}{q}\right).
\]
For every fixed \(\theta>\eta\) this tends to infinity along the selected dyads (it suffices to check \(\eta<\theta\le1\)), despite the finiteness of all logarithmic moments. The same argument holds in the limiting squarefree-odd law, replacing \(1/q\) by \(1/(q+1)\) and \(1/M\) by \(\prod_{\ell\mid M}1/(\ell+1)\), with the same size of the logarithmic error. One can also see the lower-tail mass directly: conditional on \(M\mid u\), exactly \(k=\lceil Y^\eta\rceil\) primes of \(\mathcal Q\) divide \(u\) with probability at least \((1-o(1))\binom{|\mathcal Q|}{k}Y^{-k}\) in the ordinary odd law. For \(T_Y=k\log(Y/2)\) this gives \(\Pr(\log L\ge T_Y)\ge \exp(-(\eta+o(1))T_Y)\). The upper and lower tails are not asserted to match.
