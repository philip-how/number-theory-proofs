# Sharp ordinary-prime avoidance and squarefree runs of powers of two

*AI-assisted research note related to [Erdős #1102](https://www.erdosproblems.com/1102). The remaining Wieferich obstruction is not proved absent.*

Call an odd prime $p$ ordinary for base 2 if $2^{p-1}\not\equiv1\pmod{p^2}$; put $d_p=\operatorname{ord}_p(2)$. Fix a depth $e\ge2$. The sharp uniform menu size for the ordinary-prime sieve below is $2\cdot3^{e-1}-1$. In particular, five arbitrary shifts not divisible by four can be sieved together through $bX\log X$ on a positive proportion of every exponent interval of length $X$. For five consecutive terms of $2^n+1$, the same range includes **every possible ordinary square witness** and the run-start set has positive natural density. Genuine five-term squarefree runs still require control of the Wieferich tail.

## 1. The uniform interval sieve

**Theorem.** There are constants $b_e,\delta_e>0$ such that, for every sufficiently large $X$, every interval of $X$ consecutive positive integer exponents, and every list of at most $k=2\cdot3^{e-1}-1$ integers $c_i$ with $2^e\nmid c_i$, there are at least $\delta_e X$ exponents $n$ in the interval for which no $2^n+c_i$ is divisible by $2^e$ or by any ordinary $p^e$ with $p\le b_e X\log X$. The constants do not depend on the interval start or the shifts. The menu size is best possible, even for fixed positive odd shifts.

An ordinary prime has period $p^{e-1}d_p$ at depth $e$, so for each shift it forbids at most one residue class modulo this period. At $p=3$ the period is $2\cdot3^{e-1}$, leaving at least one residue class. A surviving class has $2\cdot5^{e-1}$ extensions after adjoining the period $4\cdot5^{e-1}$ at $p=5$. At most $k$ of these are lost. Both 3 and 5 are ordinary, and their periods follow from their orders modulo 3 and 5 and the elementary order-lifting formula.

Process further ordinary primes in increasing order. The existing period is prime to the new prime $p$: every prime divisor of an earlier period is at most the prime defining that period. First adjoin $d_p$ to the existing period, which does not change the fraction of surviving classes. Each resulting class has $p^{e-1}$ extensions in the new independent digit, of which at most $k$ are forbidden. Here $p^{e-1}>k$ for $p\ge7$. Thus for any fixed finite cutoff $N$ the periodic density $\delta_N$ of simultaneous survivors satisfies, uniformly in the shifts,
$$
 \delta_N\ \ge\
 \frac{1}{2\cdot3^{e-1}}
 \left(1-\frac{k}{2\cdot5^{e-1}}\right)
 \prod_{7\le p\le N}\left(1-\frac{k}{p^{e-1}}\right).
 \tag{1}
$$
The product includes nonordinary primes only as a pessimistic bound; they are not being sieved. For $e=2$ the bound is $\gg(\log N)^{-5}$ by prime Mertens. For $e\ge3$ it stays bounded below. Discard $n<e$ to handle the power of two.

The ordinary reciprocal-period tail is bounded by
$$
 \sum_{p>N}\frac1{p^{e-1} d_p}\ll \frac1{\sqrt{N\log N}}.
 \tag{2}
$$
One elementary proof is to group primes in $P\le p<2P$. If $d_p\le D$, their product divides the product of $2^l-1$ for $1\le l\le D$, because each distinct prime divides at least one factor. Thus at most $O(D^2/\log P)$ of the primes have order at most $D$. If the orders in the block are listed increasingly, the $j$-th is $\gg\sqrt{j\log P}$. There are at most $2P$ orders, counted with repetitions over primes, so the block's sum for $e=2$ is $O(1/\sqrt{P\log P})$. Sum over dyadic blocks; higher depths only decrease it.

In any interval of length $X$, a forbidden progression of period $p^{e-1}d_p$ contributes at most $X/(p^{e-1}d_p)+1$. First fix $N$ large enough that $k$ times (2) is less than a quarter of the lower bound in (1). The low-prime survivor count differs from $\delta_NX$ by at most its fixed period, uniformly in where the interval starts. The remaining floor errors are at most $k\pi(b_e X\log X)$, which is $\le 2kb_e X$ for large $X$. Take $b_e$ sufficiently small. This proves the interval bound.

For sharpness, at $p=3$ the powers of 2 occupy exactly $2\cdot3^{e-1}$ distinct classes modulo $3^e$. Prescribe one positive odd shift for each of the negatives of these classes, using CRT with parity. Every exponent is hit at $3^e$ by one of the shifts.

The cutoff's order of magnitude is also sharp for completely unrestricted, $X$-dependent shifts. By the [positive lower density of ordinary base-2 primes](non-wieferich-density.pdf), choose $X$ distinct ordinary primes $p_1,\ldots,p_X\le C X\log X$ for a sufficiently large fixed $C$. CRT gives one positive odd $c$ with $c\equiv-2^n\bmod p_n^e$ for every $1\le n\le X$. None of those exponents survives the cutoff $C X\log X$. One can choose $\log c=O_e(X\log X)$; this does not give a single fixed shift defeating the sieve at infinitely many scales.

The same proof works for any fixed base $a\ge2$ and a fixed menu size $k$ if the finitely many local constraints at ordinary odd primes $p\le k$ and at 2 are jointly admissible. At odd $p$ with $p\mid a$, imposed avoidance requires $p^e\nmid c_i$; then these primes are harmless for large $n$. If $a$ is odd the condition at 2 is the actual fixed congruence modulo $2^e$. Its period is a power of 2. Above $k$, each ordinary prime for base $a$ has an independent digit and removes at most a $k/p^{e-1}$ fraction; the tail proof replaces $2^l-1$ with $a^l-1$.

## 2. Ordinary-prime-free runs, with natural density

The proof only used the number of forbidden classes, so it also applies if different constraints are imposed at different offsets $n+j$. If $p$ is ordinary and $p^e\mid2^{n+j}+1$, then the period $D_p=p^{e-1}d_p$ is even and $n+j\equiv D_p/2\bmod D_p$. In particular $p^{e-1}\mid n+j$. For the minus sign the congruence is $n+j\equiv0\bmod D_p$, again with $p^{e-1}\mid n+j$.

Consequently the exponent starts of each of these ordinary-prime-free patterns have positive natural density:
- For the plus sign alone, or the minus sign alone: runs of length $2\cdot3^{e-1}-1$.
- Requiring both signs simultaneously: runs of length $3^{e-1}-1$, using at most $2(3^{e-1}-1)$ forbidden classes at each prime.

For starts $n\le X$ and any fixed set of offsets, all actual ordinary witnesses have $p\le (X+O(1))^{1/(e-1)}$, inside the sieve cutoff. To see actual convergence of the natural density, count finite periodic survivors up to $X$ and bound the difference, after division by $X$, using (2) for omitted primes and $O(\pi(X+O(1))/X)=o(1)$ for floor errors. Then send the finite cutoff to infinity. All lengths are sharp, since $3^e$ strikes the plus sign at $n+j\equiv3^{e-1}\bmod 2\cdot3^{e-1}$ and the minus sign at $n+j\equiv0\bmod 2\cdot3^{e-1}$.

## 3. A recurrence criterion for genuine power-free patterns

Here arbitrary odd primes are allowed, not only ordinary ones. Write $s_p=v_p(2^{d_p}-1)$ and $D_p(e)=d_p p^{\max(0,e-s_p)}$. For a plus constraint the forbidden exponents are odd positive multiples of $m_p=D_p(e)/2$ if $D_p(e)$ is even, and none otherwise. For a minus constraint they are multiples of $m_p=D_p(e)$. These statements are exact.

**Anchored criterion.** For each required offset $j$ and sign, suppose the reciprocals of the distinct relevant forbidden moduli $m_p$ are summable. Then any genuinely clean anchor $n_0$ with $n_0+j>0$ for every offset gives a positive natural density of starts of that same genuine power-free pattern. The non-frozen primes $s_p<e$ contribute a convergent sum, by (2) with $e=2$; one need only check distinct orders of the primes with $s_p\ge e$. In the plus case, one may instead work in a progression fixing $v_2(n+j)=v_2(n_0+j)$ and then restrict the reciprocal test to the orders whose $2$-adic valuation is $1+v_2(n_0+j)$. Moduli whose forbidden class is contained in another can be discarded before testing summability.

To prove this, fix a cutoff on each list such that the sum of omitted reciprocals, weighted by $n_0+j$ at offset $j$, is less than $1/2$. Take a progression $n\equiv n_0\bmod Q$ fixing the low-prime conditions and, if desired, all the $2$-adic valuations. A tail congruence can intersect it only if $\gcd(m_p,Q)\mid n_0+j$. The density inside the progression of such a hit is at most $\gcd(m_p,Q)/m_p\le(n_0+j)/m_p$: for the plus sign one may bound by the less restrictive condition $m_p\mid n+j$. It is legitimate to sum these bounds for infinitely many moduli. Indeed, for fixed $Q$ the global count of hits at a modulus $m_p$ for starts $n\le X$ is at most $\lfloor(X+j)/m_p\rfloor$, so divisibility by the larger omitted moduli has arbitrarily small upper density, including relative to the fixed progression. Approximation by finite periodic densities proves convergence and leaves density at least $1/(2Q)$. The same summable tail proves existence of natural density in the initial dyadic progression, or globally when no dyadic restriction is needed.

For example, at depth 2 the genuine five-term plus run starting at $n_0=4$ has values $17,33,65,129,257$, all squarefree. There is also a genuine run at $n_0=34$: the rows from 34 through 38 have prime factors
$$
 (5,137,953,26317),\ (3,11,43,281,86171),\
 (17,241,433,38737),\ (3,1777,25781083),\ (5,229,457,525313).
$$
These factorizations can be checked by multiplication and trial division through the square roots of the listed factors. The second anchor only needs reciprocal summability of the **distinct** base-2 Wieferich orders with $v_2(d_p)$ equal to $1,2,$ or $3$. This still is not established. If proved, it would give infinitely many genuinely squarefree $2^n+1$, which disproves property $P$ for both dyadic signs: the minus family uses shift $2$, and the plus family uses shift $1$ by $2^{n+1}+2=2(2^n+1)$.

## 4. Logarithmic frequencies without any Wieferich hypothesis

Extending the [square-depth pattern statement](fermat-squarefree-rank-reductions.md#logarithmic-densities-of-finite-squarefree-patterns), every fixed genuine finite pattern of power-free or not-power-free requirements at exponent offsets of $2^n+1$ and $2^n-1$ has a logarithmic density, possibly zero. For the minus sign the bad set is just a set of multiples of the $D_p(e)$. For plus, split the moduli $m_p$ into sets $B_s$ according to $v_2(m_p)=s$. The bad exponents in level $s$ form $\mathcal M(B_s)\setminus\mathcal M(2B_s)$, where $\mathcal M(B)$ denotes the set of positive multiples of at least one element of $B$. By [Davenport–Erdős](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/2/1/93274/on-sequences-of-positive-integers), each multiples set is approximable in logarithmic density by finite unions; its logarithmic density is the limit of those finite-union densities. Levels $s\ge S$ lie in the multiples of $2^S$, giving an arbitrarily small logarithmic tail. Thus both signed bad sets admit periodic approximants with arbitrarily small upper logarithmic density of the symmetric difference. Fixed translations and finite Boolean operations preserve this property, proving the claim. No positivity of the genuine logarithmic frequency follows without further input.


## 5. An explicit density bound at square depth

For $2^{n+j}+1$, $0\le j\le4$, the ordinary-square-free run-start density is **greater than $8.6\%$**. If one separately sieves the two known base-2 Wieferich primes 1093 and 3511, the remaining density is **greater than $8.4\%$**. This does not certify these proportions as wholly squarefree.

After sieving at 3 and 5 the surviving classes modulo 60 are $4,16,22,34,40,52,58$. For an even order $d_p$ at an ordinary prime $p\ge7$, put $D=pd_p$ and $g=\gcd(D,60)$. For each starting class $a$ the relative loss at offset $j$ is at most $g/D$, and is zero unless $a+j\equiv D/2\bmod g$. This uses only the exact depth-two period, and a union bound within each starting class. For a conservative finite bound we apply the same synthetic test at every odd prime through $N=2,000,000$, regardless of whether it is ordinary. It covers all the genuine ordinary losses there and may exclude extra starts.

The following certificate rounds each finite relative loss upwards on a common scale. The finite density lower bound it gives is $5733373066776/(60\cdot10^{12})>0.0955$.

~~~python
from math import gcd, isqrt

N, M = 2_000_000, 10**12
spf = list(range(N + 1))
for p in range(2, isqrt(N) + 1):
    if spf[p] == p:
        for q in range(p*p, N + 1, p):
            if spf[q] == q:
                spf[q] = p

A = [a for a in range(60) if a % 6 == 4
     and all((a+j) % 20 != 10 for j in range(5))]
V = [0] * len(A)
for p in range(7, N + 1, 2):
    if spf[p] != p:
        continue
    d = v = p - 1
    while v > 1:
        q = spf[v]
        while v % q == 0:
            v //= q
        while d % q == 0 and pow(2, d//q, p) == 1:
            d //= q
    if d % 2:
        continue
    D = p*d
    g = gcd(D, 60)
    for i, a in enumerate(A):
        m = sum((D//2-a-j) % g == 0 for j in range(5))
        V[i] += (m*g*M + D - 1)//D
assert A == [4,16,22,34,40,52,58]
assert sum(M-v for v in V) == 5733373066776
~~~

For an explicit tail bound, the order-product argument gives at most $D^2/\log P$ primes of order at most $D$ in $[P,2P)$: the log of $\prod_{h\le D}(2^h-1)$ is at most $D^2\log2$. The sum of inverse orders in the block is therefore at most $2\sqrt{2P}/\sqrt{\log P}$, by sorting the orders and using at most $2P$ primes. Summing the resulting inverse-period bound up dyadic blocks gives
$$
 5\sum_{p>N}\frac1{pd_p}\le
 \frac{20(\sqrt2+1)}{\sqrt{N\log N}}<0.009.
$$
This controls the upper density of the union of the five tail losses by finite approximation, as in Section 2. Finally, 3511 has odd order 1755 and is irrelevant for the plus sign. At 1093 the depth-two period is 364, and among the seven classes modulo 60 there are a total of ten compatible class–offset pairs (using $\gcd(364,60)=4$ and target 182). Thus the extra union loss at that prime is at most $10\cdot4/(60\cdot364)<0.00184$. The orders and depth-two periods here can be checked by modular exponentiation.
