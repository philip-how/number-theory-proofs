# Haar-random translates of powers and factorials

*AI-assisted proof note related to Erdős #1102. Here the translate is an independently uniform choice of residues modulo the prime squares, not a fixed ordinary integer. The distinction is essential and no fixed-integer case is resolved.*

## Powers of two: the exponent law and its exceptional set

Take a random $c=(c_p)_p$ in $\prod_p\mathbb Z/p^2\mathbb Z$ with independent uniform coordinates. For $n\ge2$, say the row is squarefree when $2^n+c_p\ne0\bmod p^2$ at every $p$. When $c_2\ne0\bmod4$, the proportion of squarefree rows converges for Haar-almost all $c$ to the decreasing limit $D(c)$ of its finite-prime exponent densities. Almost surely, $D(c)>0$ if and only if no finite set of primes covers every exponent. Moreover, conditional on $c_2\ne0\bmod4$,
$$
 \Pr(D(c)\le0.01)<10^{-1600}.
\tag{1}
$$
The numerical bound uses the published PrimeGrid search through $2^{64}$.

**The law.** On the product of the odd-prime residue rings, multiplication by $2^{-1}$ preserves Haar measure. Let $S$ be the set of points avoiding $-1$ at every coordinate. The $n$-th squarefree event is the visit of $c$ to $S$ under the $n$-th iterate. Birkhoff gives an almost-sure limiting frequency $L(c)$. Each finite screen is periodic and its limiting exponent density $D_Y(c)$ is an upper bound for $L(c)$. Furthermore
$$
 \mathbb E L=\prod_{p>2}(1-p^{-2})
 =\lim_{Y\to\infty}\mathbb E D_Y
 =\mathbb E D.
$$
Hence $L=D$ almost surely. Conditional on the residues through $Y$, the expected fraction of finite-screen survivors lost to any primes above $Y$ is at most $D_Y\sum_{p>Y}p^{-2}$. This follows by the union bound at each exponent, taking the average over a finite period first and then letting the enlarged screen increase. Therefore
$$
 \Pr(D=0,\ D_Y>0)\le\sum_{p>Y}p^{-2}.
$$
If every finite screen survives but $D=0$, this event occurs for every $Y$. Its probability is zero.

**A numerical bound.** The [uniform ordinary-square sieve](ordinary-square-triangular-positive-density.md#explicit-uniform-constants-for-base-2) leaves more than $0.681$ of the profinite exponents, uniformly in the target, even for the profinite $c$ used here: its union bound applies independently of how the individual local target residues were chosen. For each Wieferich prime $p$, put $t_p=\operatorname{ord}_p(2)$. Its additional contribution to the forbidden exponent measure is at most a random variable taking value $1/t_p$ with probability $t_p/p^2$, zero otherwise. These contributions are independent across the primes.

By [PrimeGrid's search report](https://www.primegrid.com/forum_thread.php?id=10037&menu=top), the only Wieferich primes below $2^{64}$ are 1093 and 3511. Their orders are 364 and 1755 respectively, by direct modular exponentiation, so reserve their full combined loss $1/364+1/1755$. For any remaining Wieferich prime, $p^2\mid 2^{t_p}-1$ forces $t_p\ge129$. The total remaining mean is at most $\sum_{m>2^{64}}m^{-2}<2^{-64}$. Scale the remaining random variables by 129 so they lie in $[0,1]$, with sum of means at most $\mu=129\,2^{-64}$. For $\tau=129(0.681-0.01-1/364-1/1755)>86.13$, convexity gives the Chernoff bound $(e\mu/\tau)^\tau<10^{-1600}$: use $e^{su}\le1+u(e^s-1)$ for $0\le u\le1$ and optimize. This proves (1).

**Why the almost-sure qualifier matters.** In any prescribed finite target cylinder that leaves at least one exponent after its prescribed prime constraints, there are profinite targets with positive limiting finite-screen density but *no* squarefree actual exponent. Indeed, reserve a feasible exponent progression from the finite cylinder; activate no extra Wieferich prime and no new small prime dividing that progression's modulus. For each individual integer exponent $n$, choose a fresh ordinary prime outside these finitely many coordinates and assign $c_p=-2^n\bmod p^2$. Such ordinary primes exist, for example by the [non-Wieferich density bound](non-wieferich-density-asymmetric.md). All other new coordinates can be zero. Each integer exponent is then explicitly spoiled. The limiting finite-screen density is nonetheless positive: condition on the feasible progression and apply the ascending-prime ordinary sieve, whose uniform conditional summability argument allows any fixed feasible initial progression. Thus the exceptional targets are topologically widespread even though the measure statement holds. An ordinary integer target cannot in general be obtained by this independent coordinate construction.

## Factorials: a thin clustered exceptional set

Now take independent $c_p$ uniform among the **nonzero** classes modulo $p^2$, so the target itself is squarefree in the product model. A bad row is an integer $n\ge1$ for which $n!+c_p=0\bmod p^2$ at some prime $p$. Almost surely:

1. The number of bad rows through $X$ is
   $$
     o_\epsilon\bigl((\log\log X)(\log\log\log X)^{1+\epsilon}\bigr)
   \]
   for every fixed $\epsilon>0$. Counting each prime-row incidence instead changes this count by an eventually constant finite amount. The expectation of either count is $2\log\log X+O(1)$.
2. For every fixed $\epsilon>0$, any two sufficiently large bad rows $n<m$ satisfy
   \[
      m-n>\sqrt n/(\log n)^\epsilon .
   \]
3. Put $L_p=\#\{1!,2!,\ldots,(p-1)!\bmod p^2\}$ and $U_p=\#\{0!,1!,\ldots,(p-1)!\bmod p\}$. There are almost surely infinitely many bad rows if and only if
   \[
        \sum_p\frac{L_p+U_p}{p^2-1}=\infty .
   \tag{2}
   \]
   The criterion is exact; its divergence is not proved here.

A prime can hit only $n<2p$, because $p^2\mid n!$ later and $c_p\ne0$. Exactly one target residue out of $p^2-1$ gives a hit at each row below $2p$. Thus the expected incidence count through $X$ is $\sum_p\min(X,2p-1)/(p^2-1)=2\log\log X+O(1)$. At row $n$, the probability of at least two owners is bounded by a constant times $(\sum_{p>n/2}p^{-2})^2$, summable over $n$. The same sum bounds the expected excess incidence count, proving the assertions about counts versus incidences.

For the almost-sure upper bound, let $Z_p$ be the total number of rows hit by $p$, and $g(t)=t(\log t)^{1+\epsilon}$ for sufficiently large $t$. The expected value of $\sum_p Z_p/g(\log\log p)$ is finite, since $\mathbb E Z_p\ll1/p$ and the corresponding iterated prime-harmonic integral converges. Hence this weighted sum is finite almost surely, and monotone summation gives $\sum_{p\le Y}Z_p=o(g(\log\log Y))$. Almost surely for all large $p$ every hit has $n\ge p/\log p$: the probability that $p$ hits any earlier row is $O(1/(p\log p))$, summable. Therefore in the count through $X$ one need only consider $p\ll X\log X$, up to finitely many exceptional primes; this proves statement 1.

For spacing, first consider two rows with the same owner $p$. They both lie either below $p$ or in $[p,2p)$, because the underlying factorial residues are units in the first range but divisible by $p$ in the second. In the second range
\[
 (p+a)!\equiv -p\,a!\pmod{p^2}\qquad(0\le a<p).
$$
A pair of gap $h$ in either range forces $\prod_{i=1}^h(a+i)\equiv1\bmod p$ at its corresponding start $a\in[0,p)$. This nonconstant monic polynomial condition has at most $h$ start residues. The probability that $p$ owns a pair with gap at most $H$ is therefore $O(H^2/p^2)$. Taking $H=\lfloor\sqrt p/(\log p)^{\epsilon/2}\rfloor$ gives a summable bound over primes. Since any owned $n<2p$, this yields the desired eventual spacing for same-owner rows.

Call $p$ active if it owns any row; different primes are independently active with probabilities $O(1/p)$. For each $\eta>0$, almost surely all sufficiently large distinct active $p<q$ satisfy
$$
 q>p^{1+(\log\log p)^{-1-\eta}}.
$$
Indeed, for $\delta_p=(\log\log p)^{-1-\eta}$, the prime harmonic sum over $p<q\le p^{1+\delta_p}$ is $O(\delta_p+1/\log p)$, by partial summation and the prime number theorem, or by a dyadic Chebyshev bound. The expected number of such active pairs is finite by a second prime harmonic summation. Since every hit of a large $q$ is at least $q/\log q$, and every hit of $p$ is below $2p$, the intervals of possible hit rows of distinct large active primes are disjoint and their separation is much larger than the stated square-root spacing. Taking a countable sequence of $\epsilon$ values gives statement 2 for all $\epsilon>0$.

Finally the unit residues that can activate $p$ are the $L_p$ low factorial residues (with a minus sign), and the residues divisible by $p$ that can activate it are exactly the $U_p$ high residues by the formula for $(p+a)!$. These sets are disjoint, giving activation probability $(L_p+U_p)/(p^2-1)$. Apply independence and Borel–Cantelli. Every fixed row has only finitely many owners almost surely, by the convergent sum over primes at that row. Thus infinitely many active primes yield infinitely many rows, and finitely many active primes yield only finitely many rows. This proves (2). If its sum diverges, the active-prime count also obeys the usual strong law after normalization by its cumulative mean, since the indicators are independent Bernoulli with individual variance at most their means.

Neither of the almost-sure statements decides the behavior at any prescribed ordinary integer $c$.
