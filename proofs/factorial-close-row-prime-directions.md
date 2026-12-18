# Independent prime directions throughout close factorial rows

*AI-assisted proof note. This concerns actual factorial arguments and their shared divisors, not an exclusion of square factors of individual rows.*

There are two useful independence regimes. First, fix \(\xi<1\) and take \(H\le\xi\log n\). For all sufficiently large \(n\), effective abc implies that any distinct factorial rows \(m_i!\) with \(m_i\in[n,n+H]\) are multiplicatively independent, even after multiplying each row by a member of a fixed finite set of nonzero rational numbers and squaring to remove signs. Second, without using abc, outside \(o(X)\) of the starting rows \(n\in[X,2X]\), every \(n+j\), \(1\le j\le H\), has its own distinct prime divisor \(q_j>H\) to valuation exactly one, where
\[
 H=\left\lfloor\exp\sqrt{L\left(\tfrac12\log L+\tfrac12\log_2 L+C\right)}\right\rfloor,\qquad
                      L=\log X,\quad C<-1-\tfrac12\log2 .
\]
This gives full private-prime rank for every selection of factorial rows in such a window, including after reduction of their valuation coordinates modulo any integer.

## Short windows at every large starting row

There is at most one \(H\)-smooth integer in \((n,n+H]\). If two different integers \(a,b\) in it were \(H\)-smooth, the radical of \(ab(b-a)\) would use only primes up to \(H\), as \(|a-b|\le H\). Its logarithm is at most \((1+o(1))H\) by the prime number theorem. Dividing the \(abc\) equation \(a+(b-a)=b\) by its common gcd decreases the radical and leaves largest coordinate at least \(n/H\). Choose a fixed exponent \(1+\eta\) with \((1+\eta)\xi<1\) and apply the [checked effective abc theorem](https://math.mit.edu/~drew/abc/). This contradicts its size inequality for all sufficiently large \(n\).

Choose a prime between \(0.6n\) and \(0.9n\) to separate the first selected factorial from the subsequent ratios: it occurs once in the first factorial and in none of the increments above \(n\), since \(2p>n+H\). Every ratio of consecutive selected factorials then has a private prime \(>H\) unless the ratio comes from a singleton \(H\)-smooth increment. This follows because a prime \(>H\) cannot divide two distinct integers in the window. For sufficiently large \(H\) all such primes are outside the support of the fixed rational multipliers; when \(H\) is bounded, enlarge \(H\) by a fixed constant covering those primes before the same argument. Thus any multiplicative relation first kills the baseline exponent, then kills each ratio exponent by its private coordinate. If there is an exceptional singleton, its ratio is a nonidentity rational even after the fixed multiplier, for large \(n\); it kills the remaining exponent. This proves full rank over \(\mathbb Q\) without a private coordinate at that one singleton. The change from the baseline and successive ratios to the raw selected factorials is triangular and unimodular.

## Longer windows on almost all rows

Write \(u=\log(3X)/\log H\). The [Hildebrand–Tenenbaum smooth-number estimates](https://jtnb.centre-mersenne.org/item/JTNB_1993__5_2_411_0.pdf), including the Dickman estimate \(\log\rho(u)=-u(\log u+\log_2u-1+o(1))\), give
\[
      H\Psi(3X,H)
        =X\exp\left(u\left[C+1+\tfrac12\log2+o(1)\right]\right)=o(X).
\]
For the expansion, if \(F=\tfrac12\log L+\tfrac12\log_2L+C\), then \(u\sim\sqrt{L/F}\), \(\log u=\tfrac12\log L-\tfrac12\log_2 L+\tfrac12\log 2+o(1)\), and \(\log_2 u=\log_2 L-\log2+o(1)\). Also \(\log H/u=F+o(1)\). The strict condition on \(C\) is sufficient for the stated estimate; no converse about typical windows is claimed.

We need a valuation-one direction, not just a nonsmooth integer. For an integer \(m\le3X\) having **no** prime \(q>H\) to valuation one, write \(m=ST\) with \(S\) \(H\)-smooth and \(T\) squarefull supported on primes \(>H\). If \(T=1\) the preceding smooth count applies. If \(T>1\) then \(T>H^2\). For \(T>H^3\), the count is \(O(X/H^{3/2})\) by the squarefull reciprocal tail \(\sum_{T>Z,\ T\ \mathrm{squarefull}}T^{-1}\ll Z^{-1/2}\); this follows from the standard representation \(T=a^2b^3\), \(b\) squarefree. For \(H^2<T\le H^3\), the same uniform smooth estimate gives
\(\Psi(3X/T,H)\ll (X/T)\sup_{v\ge u-3}\rho(v)=o(X/T)\).
The reciprocal tail now gives \(o(X/H)\). Overall the number of integers \(m\le3X\) with no such prime is \(o(X/H)\). A union bound over the \(H\) positions in a window yields the result. The selected primes \(q_j>H\) are private, and each appears at valuation exactly one. The baseline prime above also has valuation one and avoids the increments. Consequently the corresponding valuation matrix for any selection of row ratios and baseline has a triangular minor of determinant one, even after including fixed rational multipliers whose support lies below these primes.

These statements can be used to discharge independence in the [effective multivariable gcd theorem](effective-gcd-many-generators.md) for collections of shifted factorials. Pairwise or multi-row gcd bounds cannot bound a prime square that occurs in only one factorial row.
