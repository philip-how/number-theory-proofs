# Wilson screening of actual factorial prime divisors near twice the index

*AI-assisted proof note. Unconditional. This excludes even first-power divisibility in a thin range of actual candidate primes. It does not address primes far from that range.*

The fixed-shift midpoint marker and the half-logarithmic cutoff were recorded in the [pointwise Wilson bands](factorial-pointwise-wilson-and-gauss-bands.md). The [reflected valuation budget](factorial-midpoint-square-valuation-budget.md) gives a sharper aggregate square-depth count for the two unit shifts. Here the split marker doubles the pointwise radius at \(p\equiv3\bmod4\), allows a growing shift, and gives a first-power count for each fixed shift.

Let \(p\) be an odd prime near \(2n+1\), put \(\ell=(p-1)/2\) and \(u=|n-\ell|\), and let \(c\ne0\). Fix \(0\le\alpha<1/2\) and \(\epsilon>0\). For sufficiently large \(n\), simultaneously for \(0<|c|\le n^\alpha\), one has \(p\nmid n!+c\) in the following windows, apart from the two lines specified below:
\[
 \begin{array}{ll}
 u\le(1/2-\alpha-\epsilon)\log n/\log\log n, &\text{all odd }p,\\[2mm]
 u\le(1-\alpha-\epsilon)\log n/\log\log n, &p\equiv3\bmod4 .
 \end{array}
\]
The possible lines are \(p=2n+1,\ |c|=1,\ p\equiv3\bmod4\) and \(p=2n+3,\ |c|=2,\ p\equiv3\bmod4\). For each such prime at most one of the two signs of the indicated shift can be hit; we make no square-depth assertion on those lines.

There is also a wider density statement for each fixed \(c\). For \(X\le n\le2X\) and \(u\le C\sqrt X\), at most \((2C^2+o(1))X\) rows admit any prime hit outside those lines. For primes restricted to either of the two classes modulo 4, the corresponding bound is \((C^2+o(1))X\). In particular any window \(u=o(\sqrt n)\) is free of such prime hits, and hence free of prime-square hits, on almost every row.

## The two midpoint markers

Wilson and the pairing \(j,p-j\) give
\[
              (\ell!)^2\equiv(-1)^{\ell+1}\pmod p.
\]
Write \(\sigma=(-1)^{\ell+1}\), and for \(u\ge1\) let \(L_u=(2u-1)!!\). For \(n=\ell+u\), the extra factors above \(\ell\) reduce to the odd numerators \(1,3,\ldots,2u-1\) divided by two. For \(n=\ell-u\), the removed factors reduce to their negatives divided by two. Consequently, if \(p\mid n!+c\), it divides the indicated integer
\[
 \begin{array}{ll}
                  4^u c^2-\sigma L_u^2,&n=\ell+u,\\
                  c^2 L_u^2-\sigma 4^u,&n=\ell-u.
 \end{array}
\]
At \(u=0\), the condition is \(c^2\equiv\sigma\bmod p\). The upper marker cannot vanish since \(L_u\) is odd and \(2^u |c|\) is even. The lower marker can vanish only for \(u=1,\ |c|=2,\ \sigma=1\): for \(u\ge2\), \(L_u\) has an odd factor greater than one. At the center the only equality is \(|c|=1,\ \sigma=1\). Here \(\sigma=1\) is exactly \(p\equiv3\bmod4\).

By Stirling, \(\log L_u=u\log u+O(u)\). In the first window each full nonzero marker has absolute value less than \(p\), which rules out a hit. If \(p\equiv3\bmod4\), both markers split as differences of two integer squares. Each nonzero linear-in-\(L_u\) factor has absolute value less than \(p\) throughout the second window. The same zero cases exhaust the pointwise exceptions.

## Charging the large-prime logarithms

Now keep \(c\) fixed. For each positive \(u\le H=C\sqrt X\) there are two nonzero markers for each sign of \(\sigma\), one for each side of the midpoint; omit any zero marker. Each has logarithmic size at most \(2u\log u+O_c(u+1)\). Every distinct prime divisor in the relevant dyadic range \(p=2n+O(H)\) costs \((1+o(1))\log X\) of this logarithm. For a given \(u\), side and prime, there is only one possible row \(n=\ell\pm u\). For either fixed sign the sum of the marker logarithms is at most
\[
                       4\sum_{u\le H}u\log u+O_c(H^2)
                           =(C^2+o(1))X\log X .
\]
Thus the row count at that sign is at most \((C^2+o(1))X\); adding both signs proves the claim. The finitely many nonzero center or small markers contribute no large primes. The two exact exceptional lines themselves contain only \(O(X/\log X)\) rows, by the prime number theorem upper bound. Thus adding them back does not change either the leading dyadic bounds or the density-one conclusion for \(H=o(\sqrt X)\). Since the markers depend on \(c^2\), the count also applies to either sign of a fixed \(|c|\) simultaneously.

## The same budget on the prime side

If one counts primes \(p\in[X,2X]\), rather than rows, the same estimate shows at most \((C^2+o(1))X/\log X\) affected primes in each class modulo 4 when \(u\le C\sqrt{X/\log X}\), omitting the exact exceptional lines. Indeed the same marker sum is \(4\sum_{u\le H}u\log u+O_c(H^2)\), now with \(H=C\sqrt{X/\log X}\); each prime costs \(\log X\), and counting a prime more than once can only increase this upper bound. Consequently, for every fixed \(C<1/\sqrt2\), a positive proportion of the primes \(p\equiv1\bmod4\) have the entire unpunctured midpoint window of that width free of first-power contacts. For \(u=o(\sqrt{X/\log X})\), the proportion tends to one in that class. The exact lines can prevent the corresponding unpunctured assertion for \(p\equiv3\bmod4\) at unit or double-unit shifts.
