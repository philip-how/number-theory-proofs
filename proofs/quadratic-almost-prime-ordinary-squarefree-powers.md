# Ordinary-squarefree shifted powers on a quadratic almost-prime slice

Fix any finite set of even integer bases $A\ge2$. There is a fixed positive integer $M$ such that for $\gg X/\log X$ integers $j\le X$, the following holds simultaneously for those bases and both signs: $A^{4M^2j^2+1}\pm1$ has no prime square divisor at an odd prime ordinary for its base. Here ordinary for $A$ means $p\nmid A$ and $A^{p-1}\not\equiv1\bmod p^2$. Thus the only possible squares are at base-$A$ Wieferich primes. For the base 2 one can take $M=1$.

All the primes dividing a term anywhere on this same quadratic slice form a relative-density-zero set; the estimate under Dedekind ERH is $O(P/(\log P)^{3/2})$ per base and sign. Neither statement excludes the Wieferich squares, so neither settles Erdős #1102. Research and proof drafting were AI-assisted.

## Removing every ordinary square on the almost-prime slice

Take $M$ divisible by every odd prime of the fixed products $(A-1)(A+1)$ for the chosen bases. Set $n=4M^2j^2+1$. The fixed irreducible quadratic in $j$ has no fixed prime divisor, since it equals 1 at $j=0$, and it is always odd. [Iwaniec's almost-prime theorem](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0047/LOG_0016.pdf#page=3) gives $\gg_M X/\log X$ values with at most two prime factors counted with multiplicity.

Suppose $p^2$ divides $A^n-1$ or $A^n+1$ at an ordinary prime $p$. Then $\operatorname{ord}_{p^2}A=p\operatorname{ord}_p A$, so $p\mid n$. For the minus sign set $d=\operatorname{ord}_p A$; for the plus sign set $d=\operatorname{ord}_p A/2$, an integer since the minus unit occurs in the cyclic group. In either case $d\mid n/p$ and $d\mid p-1$. The case $d=1$ would give $p\mid A-1$ or $p\mid A+1$, impossible since $p\mid n$ but $n=1\bmod p$ by the choice of $M$. For $A=2,M=1$, the only possible exception is $p=3$, and $3\nmid4j^2+1$.

In particular $n$ cannot be prime or the square of a prime when an ordinary witness occurs. On the almost-prime slice we must have $n=rp$ with distinct primes, and $d=r\mid p-1$, so $r<p$. Also $p\mid A^r\pm1$, hence $p\le A^r+1$. Discard $j\le\sqrt X$, a negligible set. Then $p\gg_M\sqrt X$, giving $r\gg_A\log X$.

Put $L=X/(\log X)^2$. For $r\le L$ the necessary congruence $4M^2j^2+1\equiv r\bmod r^2$ has at most two residue classes of solutions: at a root modulo $r$ the derivative is nonzero, and $r\nmid2M$. The prime reciprocal-square tail gives
$$
 \sum_{c\log X\le r\le L,\ r\ {\rm prime}} O(X/r^2+1)
 \ll \frac{X}{\log X\log\log X}+\pi(L)=o(X/\log X).
$$
For $r>L$, write $p=tr+1$. Then $t=O_M((\log X)^4)$ and
$$
 (2Mj)^2=tr^2+r-1,\qquad
 2Mj=\sqrt t\,r+\frac{1}{2\sqrt t}+O\!\left(\frac1{\sqrt t\,r}\right).
$$
If $t$ is a square, $r-1$ is positive and smaller than the gap from $(\sqrt t\,r)^2$ to the next integer square, so there is no solution. If $t$ is nonsquare, two distinct solutions for the same $t$ have
$|\sqrt t\,(r_1-r_2)-2M(j_1-j_2)|\ll1/(\sqrt t\,L)$. The product with the conjugate difference is a nonzero integer. Thus $|r_1-r_2|\gg L$. Since $r=O_M(X)$, there are $O_M((\log X)^2)$ choices per $t$, and $O_M((\log X)^6)$ altogether. Consequently the number of bad indices in the almost-prime slice is $o(X/\log X)$, even after a finite union over bases and signs.

## All prime divisors on the slice form a sparse set

For each auxiliary prime $q\equiv3\bmod4$, outside a fixed finite set depending on $A,M$, the congruence $4M^2j^2+1=0\bmod q$ has no solution. A prime $p\equiv1\bmod q$ for which $A$ is not a $q$-th power modulo $p$ cannot divide a term: $A^n=\pm1\bmod p$ would force $q\mid n$.

The exact density of this exclusion is $1/q$, using the rank-one Kummer field $\mathbb Q(\zeta_q,A^{1/q})$. Over the compositum of the cyclotomic fields the degree-$q$ radical extensions remain linearly disjoint, by the same real-radical argument and coprime degrees as in [the polynomial exponent sieve](polynomial-exponents-sparse-prime-support.md). Thus intersections of finite exclusion sets have the product densities. The prime harmonic sum for $q\equiv3\bmod4$ diverges, proving that the support has relative density zero. Under the same Dedekind ERH input, the upper-bound sieve there applies with harmonic coefficient $1/2$; the degree and discriminant bounds only improve for rank one. This gives the stated $O(P/(\log P)^{3/2})$ bound and convergence of the reciprocal sum over the support.
