# Recurring prime powers for almost all dyadic shifts

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). No priority claim.*

Using the unconditional prime-predecessor distribution theorem of the [Poisson–Dirichlet preprint](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026), we obtain the following uniform statement. Let $I$ be any interval of $Y$ consecutive integers. All but $O(Y^{0.705}\log(2Y))$ shifts $c\in I$ have $\gg Y^{0.295}/\log(2Y)$ distinct primes $p\le \sqrt Y$ with the following property: for every integer $e\ge2$, the exact valuation $v_p(2^n+c)=e$ occurs in every block of $2\lceil Y^{e/2}\rceil$ consecutive positive exponents $n$. Each of the primes works at every depth.

There is a smaller-prime version: for any fixed $B>100/59$, all but $Y^{0.705+1/(2B)+o(1)}$ shifts have $(\log Y)^{0.59B-o(1)}$ or more such primes $p\le(\log Y)^B$. For these primes, each depth recurs in every block of $2\lceil(\log Y)^{Be}\rceil$ exponents. Both bounds are uniform in the position of $I$.

This restricts the possible shifts giving eventual squarefreeness. It neither rules out every fixed exceptional shift nor addresses infinitely many squarefree values at a prescribed shift.

## 1. Many ordinary primes with order at least \((p-1)^{0.59}\)

Call an odd prime *ordinary* if $2^{p-1}\not\equiv1\bmod p^2$. Put $\theta=59/100$. Consider the following disjoint events for the logarithmic sizes of the prime factors of $p-1$, normalized by $\log(p-1)$ and listed with multiplicity.

1. The largest part is greater than $\theta$.
2. The three largest parts are $x\ge y\ge z>0$ with $y+z>\theta$.

In either event, every divisor of $p-1$ has normalized log size either below $1-\theta$ or above $\theta$. For the first event this follows by including or omitting the largest factor. For the second, a selection using at least two of the three largest has mass at least $y+z>\theta$; a selection using at most one has mass at most $1-y-z<1-\theta$. The two events are disjoint since the sum of the parts is one.

By the cited preprint, Theorem 1.1 and §§7–8, this set of primes has a natural relative density $\rho$. In the $\mathrm{PD}(1)$ limit the first event has probability $\log(1/\theta)$. For the second use the factorial intensity $dx\,dy\,dz/(xyz)$ on the open simplex. Any descending triple with $y+z>\theta$ automatically is the leading triple, since $x+y+2z\ge2(y+z)>1$, so that the mass left over is smaller than $z$. Thus there is no multiplicity factor on the strictly ordered domain. Integrating in $x$, and putting $s=y+z$, gives
$$
 \rho=\log(1/\theta)+\int_\theta^{2/3}\int_{s/2}^{1-s}
                  \frac{\log((1-s)/y)}{y(s-y)}\,dy\,ds.
$$
The boundaries have zero limiting mass. The rational certificate below gives $\rho>0.53231$.

Now use the weighted ordinary-prime lower bound in [equation (11)](../source/non-wieferich-density.tex) with the improved budget $H_2=7/4+\log 2$ from the [second-digit proof](non-wieferich-density-second-digit.md). In that notation $W=w-o\ge0$ is bounded and supported on $[12/11,12]$, with $\int W=50/11-2/35$. For even matrix sizes $n$ the ordinary-prime mass $\sum W(p/n)\log p$ is at least $(50/11-H_2+o(1))n$. The complement of the preceding prime events can contribute at most $((1-\rho)\int W+o(1))n$ by their natural density and partial summation, or approximation of $W$ by fixed step functions. The difference is positive because
$$
 \rho>\frac{H_2-2/35}{50/11-2/35}<0.531604.
$$
Taking $n=2\lfloor Q/24\rfloor$ shows that for all sufficiently large $Q$ there are $\gg Q/\log Q$ ordinary primes satisfying one of the two prime events in $[Q/12,Q]$.

If $t_p=\operatorname{ord}_p(2)$ is not greater than $(p-1)^\theta$ at one of these primes, then it is less than $(p-1)^{1-\theta}$. Such a prime divides $\prod_{j\le Q^{1-\theta}}(2^j-1)$. The logarithm of the product is $O(Q^{2(1-\theta)})=O(Q^{0.82})$, so it accounts for only $O(Q^{0.82}/\log Q)$ primes in the stated interval. Let $\mathcal P_Q$ be the remaining primes, with $t_p>(p-1)^\theta$.

For completeness, the first event alone has probability $\log(1/\theta)$ because at most one part can exceed $\theta>1/2$, and its factorial intensity is $dx/x$. For the displayed integral bound, use a grid of cells of width $1/N$ in $(s,y)$, keeping only full cells inside the integration region. On each kept cell, $1-s\ge U/N$, $y\le V/N$ and $s-y\le Z/N$ with the integers $U,V,Z$ as in the code. Use $\log(U/V)\ge2(U-V)/(U+V)$, then round each cell's contribution down.

~~~python
from fractions import Fraction

N, scale = 500, 10**12
mass = 0
for i in range(295, 2*N//3):
    U = N-i-1
    for j in range((i+2)//2, U-1):
        V, Z = j+1, i+1-j
        mass += (2*scale*(U-V)) // ((U+V)*V*Z)
assert mass == 4680792963
t = Fraction(41,159)
log_lower = 2*sum(t**(2*j+1)/(2*j+1) for j in range(8))
assert log_lower + Fraction(mass,scale) > Fraction(53231,100000)
~~~

## 2. Counting shifts with the large sieve

For $p\in\mathcal P_Q$, the condition $-c\bmod p\in\langle2\bmod p\rangle$ selects $t_p$ residue classes. Write $\mu_p=t_p/p$ and $\mu=\sum_{p\in\mathcal P_Q}\mu_p\gg Q^{0.59}/\log Q$. Let $f_p(c)$ be the indicator of these classes minus $\mu_p$, and $S(c)=\sum_p f_p(c)$. With the normalized finite Fourier transform, the nonconstant coefficients of $f_p$ have squared norm $\mu_p(1-\mu_p)$. The distinct nonzero frequencies $b/p$ are separated modulo one by at least $Q^{-2}$, so the dual additive large sieve gives
$$
 \sum_{c\in I}|S(c)|^2\ll(Y+Q^2)\mu.
$$
Except for $O((Y+Q^2)/\mu)$ shifts, there are at least $\mu/2$ primes satisfying the condition. Take $Q=\lfloor\sqrt Y\rfloor$ for the first claim.

For the smaller-prime claim, take an integer $1\le k\le\mu$. All reduced frequency denominators of $S^k$ are at most $Q^k$. On a uniform residue class modulo the product of the primes in $\mathcal P_Q$, the summands $f_p$ are independent centered Bernoulli variables. Parseval therefore makes the squared coefficient norm of $S^k$ their $2k$-th moment. The usual Bernstein bound, integrated against $2k v^{2k-1}\,dv$, gives $O((Ck\mu)^k)$ for an absolute $C$, using $k\le\mu$. Applying the dual large sieve and the threshold $\mu/2$ gives
$$
 \#\{c\in I: |S(c)|\ge\mu/2\}\ll(Y+Q^{2k})(C' k/\mu)^k.
$$
Put $Q=(\log Y)^B$ and $k=\lfloor \log Y/(2\log Q)\rfloor$. Then $Q^{2k}\le Y$, $k\le\mu$ for large $Y$, and the exponent of the bound is at most $1-0.59/2+1/(2B)+o(1)$. The same proofs apply over an offset progression $c=a+dj$ on any interval of $Y$ consecutive indices $j$, provided $d\ne0$ and $\log(2|d|)$ is at most a sufficiently small fixed constant times $Q$: omit primes dividing $d$, which costs at most $\log |d|/\log(Q/12)$ primes. For the rest, the transformed frequencies $bd/p$ are still reduced and separated.

## 3. From the same primes to exact recurring depths

For an ordinary prime $p$, the order modulo $p^e$ is $T_e=p^{e-1}t_p$. The subgroup modulo $p^e$ is the full inverse image of the subgroup modulo $p$ under reduction. Therefore any counted shift has a unique class of exponents modulo $T_e$ giving divisibility by $p^e$. Exactly one of its $p$ lifts modulo $T_{e+1}$ gives deeper divisibility. Every block of $2\lceil Q^e\rceil$ consecutive exponents contains at least two consecutive hits of the class modulo $T_e\le Q^e$; at least one is not in the deeper class. This proves the asserted recurrence and exact valuation at all depths.

## 4. Simultaneous recurrence inside exponent progressions

The recurrence survives a choice of progression made after the shift is known. Fix $0<\eta<0.1475$. With $Q=\lfloor\sqrt Y\rfloor$, all but $O_\epsilon(Y^{0.705+2\eta+\epsilon})$ shifts in $I$, for any $\epsilon>0$, satisfy the following simultaneously: for every $L\le Y^\eta$ and every residue class $n_0\bmod L$, at least $Y^{0.295-o(1)}$ distinct primes $p\le Q$ attain every exact valuation $e\ge2$ somewhere in every block of $2\lceil Q^e\rceil$ consecutive indices of the progression $n=n_0+Lj$ (with positive exponents). The block length here is a number of progression indices, not a length in the original exponent.

With $Q=(\log Y)^B$, $B>100/59$, the smaller-prime version of §2 also holds simultaneously for all $L\le(\log Y)^A$ and their residue classes, for any fixed $A>0$. There are at least $(\log Y)^{0.59B-o(1)}$ witnesses per class, still with at most $Y^{0.705+1/(2B)+o(1)}$ exceptional shifts. The exponent in this error does not depend on $A$.

**Proof.** Thin the pool to one dyadic band $T\le t_p<2T$ with $\gg Q/(\log Q)^2$ primes, possible by pigeonhole; $T\gg Q^{0.59}$. For a fixed progression, discard $p\mid L$. In the power-sized case none occur for large $Y$, since every $p\ge Q/12$ and $L\le Y^\eta$. In the logarithmic case at most $O_{A,B}(1)$ occur. The relevant shift condition is now
$$
 -c\bmod p\in 2^{n_0}\langle2^L\bmod p\rangle .
$$
Its mean is $\mu_L=\sum_{p\nmid L} (t_p/p)/\gcd(L,t_p)$, independent of $n_0$. With $w_p=t_p/p$ and $\mu_*=\sum_{p\nmid L}w_p\gg T/(\log Q)^2$, we have
$$
 \sum_{p\nmid L} w_p\gcd(L,t_p)
 \ll \frac{T}{Q}\sum_{d\mid L}\varphi(d)\#\{1<p\le Q:p\equiv1\bmod d\}
 \ll T\tau(L).
$$
Here the count is bounded simply by $Q/d$; $d\mid t_p$ implies $d\mid p-1$. Cauchy–Schwarz gives $\mu_L\gg \mu_*/(\tau(L)(\log Q)^2)$. In the power-sized case this is at least $Q^{0.59-o(1)}$ uniformly; in the logarithmic case it is at least $(\log Y)^{0.59B-o(1)}$ uniformly.

The same Fourier proof in §2 applies to the selected cosets. Use its second moment and sum the exceptional count over $O(Y^{2\eta})$ progression classes in the power-sized case. In the logarithmic case use the higher moment with the indicated $Q$ and sum over only $(\log Y)^{O_A(1)}$ classes. Finally, at every retained prime the base $2^L$ is ordinary since $p\nmid L$, and its lifted order is $p^{e-1}t_p/\gcd(L,t_p)\le Q^e$. The exact-depth argument therefore applies to the progression indices as claimed.
