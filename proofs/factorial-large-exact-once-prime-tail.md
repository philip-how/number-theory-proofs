# Large exact-once primes in short blocks of shifted factorials

*AI-assisted proof note. The weighted upper-tail lemma is unconditional. The claims about exact-once mass use the explicitly cited kernel-checked radical inequality. A factor of valuation one does not exclude square divisors at other primes.*

For clarity let \(F(n)=n!+f(n)\), where \(f\) is a fixed nonzero integral polynomial, and let \(P_1(n)\) be the largest prime dividing \(F(n)\) to valuation exactly one (or 1 when none exists). Then:

* Every sufficiently large block of \(\lfloor\sqrt{2N}\rfloor\) consecutive indices starting at \(N\) contains an exact-once prime above \((2\sqrt2/3-o(1))N^{3/2}\log N\).
* For fixed \(\lambda>0\), the upper natural density of \(P_1(n)\le\lambda n^{3/2}\log n\) is at most \(\min(1,9\lambda^2/8)\). In particular at height \(Y=X^{1+\delta}\log X\), \(0<\delta<1/2\), only \(O_{f,\delta}(X^{2\delta})\) indices in \([X,2X]\) lack an exact-once prime \(>Y\).

These refine the [density-one exact-once mass result](factorial-large-exact-once-prime-mass.md). The nearby context for ordinary largest prime factors includes [Lai](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/on-the-largest-prime-divisor-of-n-1/2919EE40454E1FFF2D9C4C18CA028EA0) and the earlier \(abc\)-based \(n\log n\) bound of Murty and Wong at individual indices. The present critical-scale statements concern blocks and density, with valuation one.

## An unconditional required-gap inequality

For \(a<b\) in one dyad,
\[
 \gcd(F(a),F(b))\mid\left(\prod_{a<k\le b}k\right)f(a)-f(b).
\]
For sufficiently large \(a\) the right-hand side is nonzero, since the factorial ratio is at least \(a+1\) whereas \(|f(b)/f(a)|\) is bounded on the dyad. Hence its logarithmic absolute value, and therefore the log gcd, are at most \((b-a+O_f(1))\log(2X)\) in \([X,2X]\). In a narrower interval the upper endpoint replaces \(2X\).

Let \(S_Y(n)=\sum_{p\le Y,\ p\mid F(n)}\log p\), and list \(M\) indices with \(S_Y(n)\ge S\) in an interval of length \(D\le X\). For any \(b\) successive selected indices, the sum of their individual prime masses minus their union is at most the sum of the shared prime weights over pairs. Since the union is bounded by \(\vartheta(Y)=\sum_{p\le Y}\log p\), this gives
\[
 bS-\vartheta(Y)
 \le \sum_{i<j} \log\gcd(F(n_i),F(n_j)).
\]
In a group of \(b\) indices, each adjacent gap at position \(i\) has weight \(i(b-i)\) in the sum of the pairwise distances. Sliding all groups, any fixed actual gap is charged at most \(\sum_{i=1}^{b-1}i(b-i)=b(b^2-1)/6\). Thus, when the denominator is positive,
\[
 M\le b-1+\frac{D\,b(b^2-1)}
 {6\bigl((bS-\vartheta(Y))/\log(2X)-O_f(b^2)\bigr)} .
\]
This also bounds the case \(M<b\) trivially. Taking \(S=tX\log X\), \(Y\ge tX\log X\), \(0<t\le1\), and \(b\) a sufficiently large constant times \(Y/(tX\log X)\), gives the dyadic weak tail
\[
 \#\{n\in[X,2X]:S_Y(n)\ge tX\log X\}
 \ll_f \min\!\left(X,\frac{(Y/(X\log X))^2}{t^3}\right).
\]
For absorption of the rounded \(b^2\) term, the bound is trivial unless \((Y/(X^{3/2}\log X))^2/t^3\) is smaller than a fixed sufficiently small constant. In the nontrivial regime \(tX\) is large (since \(Y\ge tX\log X\)) and \(b\ll\sqrt{tX}\) with a small enough coefficient. The initial \(b-1\) term is absorbed because \(Y/(tX\log X)\ge1\).

## Exact-once applications

The [kernel-checked effective radical inequality](https://math.mit.edu/~drew/abc/#effectiveabc), applied to the signed triple after dividing by \(\gcd(n!,|f(n)|)\), gives \(\log\operatorname{rad}(F(n))=(1-o(1))n\log n\): the removed logarithm is \(O_f(\log n)\), and the factorial contributes log radical \(O(n)\). Since \(v\le 2(v-1)\) for \(v\ge2\), the mass of primes at exact valuation one is \((1-o(1))n\log n\), uniformly for sufficiently large \(n\).

In \(k\) consecutive rows starting at \(N\), the sum of all pair distances is \(k(k^2-1)/6\). Weighted inclusion–exclusion therefore gives total union weight at exact valuation one at least
\[
 (kN-k(k^2-1)/6-o(kN))\log N,\qquad k\asymp\sqrt N.
\]
At \(k=\lfloor\sqrt{2N}\rfloor\), the prime number theorem gives the first assertion. If only primes private to their own row within the block are counted, subtract twice the pair sum, since a shared prime may need to be removed from both rows. At \(k\sim\sqrt N\) this supplies a block-private exact-once prime above \((2/3-o(1))N^{3/2}\log N\). These are aggregate consequences of the [local private-prime estimates](shifted-rows-local-private-exact-once-primes.md).

For the explicit upper density use \([X,(1+\zeta)X]\) with fixed \(\zeta>0\) and \(Y=\lambda((1+\zeta)X)^{3/2}\log((1+\zeta)X)\). Every bad row has \(S_Y(n)\ge(1-o(1))X\log X\). Put \(b\sim (3/2)\lambda(1+\zeta)^{3/2}\sqrt X\) in the sliding bound. After division by the interval length, the limsup is at most \((9/8)\lambda^2(1+\zeta)^3\), using \(\vartheta(Y)\sim Y\). Sum over intervals of fixed geometric ratio \(1+\zeta\) and let \(\zeta\) decrease to zero. For the quantitative subcritical assertion use the dyadic weak tail with fixed \(t<1\).

The same argument extends to \(B(n)+u^ng(n)\) with \(B(n)=\prod_i(a_i n+b_i)!\) and the fixed data of the earlier mass result. Write \(A=\sum_i a_i\). The eliminant after ignoring fixed primes dividing \(u\) has logarithmic height \(A(b-a)\log X+O((b-a)+\log X)\), and the exact-once mass is asymptotic to \(An\log n\). Thus the block constant is multiplied by \(A\), and the upper density bound for height \(\lambda n^{3/2}\log n\) becomes \(\min(1,9\lambda^2/(8A^2))\).
