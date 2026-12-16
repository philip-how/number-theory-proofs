# Opposite factorial residues at an exceptional four-step spacing

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

There is an absolute $\eta>0$ such that, for all sufficiently large $X$, at least $(1/2+\eta)X$ integers $1\le n\le X$ have a prime $p>n+4$ with
$$
 v_p\bigl((n+4)!+n!\bigr)=2.
$$
Among primes $p>n+4$ with positive valuation in this sum the prime is unique. This is an actual congruence between two factorials. It does **not** prescribe either factorial's residue at that prime, so it does not give a fixed shifted-factorial recurrence.

The identity
$$
 (n+4)!+n!=n!Q(n)^2,\qquad Q(n)=n^2+5n+5
$$
reduces the assertion to the occurrence of some prime $p>n+4$ in $Q(n)$; that prime is unique and simple, since $Q(n)<(n+4)^2$.

## Abundance of the large prime

For $p\ne5$, the number of roots of $Q$ modulo $p^j$ is two if $p$ splits in the real quadratic field of discriminant 5 and zero otherwise; the only ramified prime, 5, contributes $O(X)$ to the logarithmic product. The Chebyshev log-product method gives
$$
 \sum_{n\le X}\log Q(n)=2X\log X+O(X).
$$
The contribution of primes $p\le X$ to this sum is at most
$$
 X\sum_{p\le X}\frac{\rho(p)\log p}{p-1}+O(X)
   =(1+o(1))X\log X ,
$$
where $\rho(p)$ is the root count. The first error follows by counting the roots modulo $p^j$ with an $O(\rho(p))$ error for each $j$ up to $\log Q(X)/\log p$; the second equality follows from the prime number theorem for the fixed quadratic character. At least $(1-o(1))X\log X$ of logarithmic mass must therefore come from primes $p>X$. Each row gives at most $2\log X+O(1)$, already establishing $1/2-o(1)$. This is the usual Chebyshev argument for large factors of a quadratic, as in [Everest and Harman](https://arxiv.org/abs/math/0701234); here it is applied to the exact factorial-square identity.

For a strict improvement, fix a sufficiently small constant $0<\delta<1/10$. The number of rows with some prime $p>X^{2-\delta}$ dividing $Q(n)$ is $O(\delta X)+o(X)$, with an absolute implicit constant uniform in this range of fixed $\delta$. In fact write $k=Q(n)/p\ll X^\delta$. For each root $a\bmod k$ of $Q$, the polynomial $Q(a+km)/k$ is integral quadratic of discriminant 5 on an interval of length at most $X/k+1$. At primes $\ell\nmid k$ it has $1+(5/\ell)$ roots (with the usual finite local exceptions), giving sieve dimension one by Mertens in the fixed splitting classes. Ignoring primes dividing $k$, the standard upper-bound Selberg sieve, with level a fixed sufficiently small power of $X/k$, bounds prime values exceeding $X^{2-\delta}$ by
$$
 \ll \frac{X}{k\log X}\prod_{\ell\mid k}(1+C/\ell).
$$
Here $C$ is absolute; this follows from the usual dimension-one local product, and the sieve remainder is uniform since $X/k\gg X^{9/10}$ and root counts for squarefree moduli off $k$ are at most $2^{\omega(d)}$. Summing over $k$ and its roots costs only $O(\log(2+X^\delta))$ in the reciprocal sum: the Euler factors at split primes are $1+2/\ell+O(\ell^{-2})$, inert factors are one, and ramified factors are bounded. This proves the claimed bound for the extreme primes.

If $M$ rows contribute mass from $p>X$, each contributes at most $(2-\delta)\log X$ except at these $O(\delta X)+o(X)$ extreme rows, with excess at most $\delta\log X+O(1)$ per extreme row. Hence
$$
 M\ge \left(\frac{1-O(\delta^2)}{2-\delta}-o(1)\right)X ,
$$
which is greater than $X/2$ by a fixed positive proportion for a sufficiently small fixed $\delta$. Discarding the last four rows ensures $p>X$ implies $p>n+4$.

## Turning the resonance into two moving shifted witnesses

For any such $p,n$, the unit class $c\equiv-n!\bmod p^2$ gives both
$$
 p^2\mid n!+c,\qquad p^2\mid(n+4)!-c .
$$
The [published arbitrary-modulus progression result of Nunes](https://doi.org/10.1112/S0025579317000043) supplies a positive squarefree representative $c\ll_\epsilon p^{72/25+\epsilon}$. Both expressions are positive for large $n$. One offset is added and the other is subtracted; the representative can change with $n,p$.

The four-step signed resonance is exceptional. If $P_h(x)=\prod_{j=1}^h(x+j)$, the only repeated-root case among $P_h(x)\pm1$ is $P_4(x)+1=Q(x)^2$. The derivative has exactly one root in each gap between consecutive zeros of $P_h$. For $h\ge5$ the absolute value at every gap midpoint is at least $45/32$, by the explicit products of half-integers minimized in the central gap. Thus no critical value is $1$ or $-1$ for such $h$; direct calculation handles $h\le4$. A prime-square congruence between opposite factorial residues is therefore automatic at this spacing in a way that is absent from the other fixed spacings.
