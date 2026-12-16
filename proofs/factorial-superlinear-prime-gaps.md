# Superlinear prime gaps for shifted factorials

*Research note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix a nonzero integer \(c\). The following bounds concern **actual prime divisors** of \(n!-c\) and \(n!+c\), hence include square divisors.

1. Around \(g(n)=n\log n/\log\log n\), on a density-one set of rows, neither shift has a prime divisor in \(|p-g(n)|\le w(n)\) whenever \(w(n)=o(n^{1/4}\log n)\). The same density-one conclusion holds for the first \(K(n)=o(n^{1/4})\) actual primes above \(g(n)\), with no upper bound on individual prime gaps.
2. For any fixed \(\lambda>0\), the total incidence count in \(N\le n\le2N\) and \(|p-\lambda n\log n|\le w(n)\) is at most \((\lambda+o(1))N\) if \(w(n)=o(n^{1/9}(\log n)^{8/9})\). For \(\lambda<1\), at least a lower natural density \(1-\lambda\) of rows avoids every prime in the band for both shifts. The same bound holds for the first \(K(n)=o(n^{1/9}/(\log n)^{1/9})\) actual primes above \(\lambda n\log n\).

An incidence is a pair \((n,p)\) with at least one of the two divisibilities. At these primes \(p>2|c|\), the two signs cannot both occur at the same pair. These results leave open the behavior at primes outside the listed ranges.

## Three-hit occupancy

For three rows \(n,n+h,n+h+k<p\) sharing an actual prime, cancellation gives
\[
P_h(n)\equiv\sigma,\qquad P_k(n+h)\equiv\tau \pmod p,\qquad
P_h(T)=\prod_{j=1}^h(T+j),\quad \sigma,\tau\in\{\pm1\}.
\]
The [adjacent transfer lemma](shifted-factorial-prime-hit-corridors.md) proves that the two polynomials \(P_h(T)-\sigma\) and \(P_k(T+h)-\tau\) have no common complex root for any positive \(h,k\); their resultant has logarithmic absolute value \(O(hk\log(2+h+k))\). The [resultant valuation argument](factorial-polynomial-width-prime-gaps.md) bounds the number of distinct starting rows at a given \(p\) by its valuation in the resultant. Thus the total number of actual triples with \(h+k\le D\) and rows in \([N,2N]\) is \(O(D^4\log(2D)/\log N)\), whenever each prime exceeds its three rows. There is no separability assumption on either individual transfer polynomial.

For any given prime let its eligible rows have span \(H_p\). Every hit after the first two completes a consecutive triple, and the sum of the spans of these triples is at most \(2H_p\). If there are \(P_N\) eligible primes, incidences are bounded by
\[
2P_N+O\!\left(D^{-1}\sum_p H_p+D^4\log(2D)/\log N\right).
\]
At the sparse center \(g\), for \(W=\max(1,\sup_{[N,2N]}w)\), all eligible primes exceed \(2N\) eventually, \(P_N=O(N/\log\log N)\), and each span is \(O(1+WN/g(N))\). Hence \(\sum_p H_p\ll P_N+NW/\log N\). Taking \(D\asymp (N(W+1)/\log N)^{1/5}\) gives \(o(N)\) incidences. This proof works more generally for increasing differentiable \(g\) with \(g(n)/n\to\infty\), \(g(n)=o(n\log n)\), \(g(2N)\ll g(N)\), and \(\inf_{[N,2N]}g'\gg g(N)/N\).

For the successor-prime claim, use \(\sup_{[N,2N]}K(n)\) in place of \(K(n)\). At any increasing center, the membership rows of a prime in the list of the first \(K\) successors form an interval. The sum of their lengths in integer rows is \(K(N+O(1))\). There are \(O(N/\log\log N)+K\) eligible primes at the sparse center, by the prime number theorem. Taking \(D\asymp (N\max(1,K))^{1/5}\) gives \(o(N)\) incidences for \(K=o(N^{1/4})\).

## One-hit baseline by rational local tangents

Put \(f(n)=\lambda n\log n\), \(W=\max(1,\sup_{[N,2N]}w)\). Partition the rows into blocks of length at most \(L=\lceil\sqrt{NW}\rceil\). At the midpoint \(M\) of a block, Dirichlet approximation gives \(a/b\) with \(1\le b\le B\asymp\sqrt{L/W}\) and \(|f'(M)-a/b|\le1/(bB)\). The integer \(t=an-bp\), for all eligible pairs in the block, is within
\[
O(L/B+BW+BL^2/N)=O(N^{1/4}W^{3/4})
\]
of \(aM-bf(M)\). This uses \(f''\ll_\lambda 1/N\). Also \(a\ne0\) for large \(N\).

If one prime actually hits two rows \(n,n+h\) in that block, their separation is \(O(W/\log N)\). For \(h=1\), \(p\mid n+1-\sigma\) is impossible since \(p>n+2\). For \(h\ge2\) the prime must divide
\[
\prod_{j=1}^{h}(t+aj)-\sigma a^h.
\]
This integer is nonzero: a zero would give a rational root \(t/a\) of the monic polynomial \(P_h(T)-\sigma\). A rational root must be integral, where the product is zero or has absolute value at least \(h!>1\). The displayed integer has logarithmic size \(O(h\log N)\) and at most \(O(h)\) prime divisors exceeding \(N\). Each \(t,h,\sigma,p\) determines at most one start \(n\). Sum over the \(O(N/L+1)\) blocks, their \(O(N^{1/4}W^{3/4})\) integers \(t\), and \(h=O(1+W/\log N)\). This gives
\[
O\!\left(N^{3/4}W^{1/4}(1+W/\log N)^2\right)=o(N)
\]
pairs under the asserted width bound. In particular, counting by consecutive hits, at most \(o(N)\) incidences exceed the first hit for a prime in a block.

If a prime hits on opposite sides of a block boundary at \(x\), then \(|p-f(x)|\le W\) up to a harmless endpoint rounding, by monotonicity. Consequently the total additional baseline incidences from primes present in multiple blocks are \(O((N/L+1)(W+1))=o(N)\). Every other baseline uses at most one incidence per prime. The ambient prime count between \(f(N)-W\) and \(f(2N)+W\) is \((\lambda+o(1))N\) by the prime number theorem. This proves the band claim. The same estimates apply to final subintervals \([N,tN]\), \(1\le t\le2\); the prime count there is \(\lambda(t-1)N+o(N)\) uniformly, so the density bound holds on initial intervals as well.

## Transfer the one-hit count to actual successors

For the \(\lambda n\log n\) center, let \(K=\sup_{[N,2N]}K(n)\) and choose \(W\) so that \(K\log N=o(W)\) and \(W=o(N^{1/9}(\log N)^{8/9})\). List the relevant primes as consecutive \(p_j\). The rows selecting \(p_j\) lie where the center is in \([p_{j-K},p_j)\), up to endpoint equality. The sum of all these membership-interval widths in the center variable is \(O(KN\log N)\): each prime gap is counted at most \(K\) times, and the ambient prime range is \(O(N\log N)\) by the prime number theorem, including the \(K=o(N)\) extra primes. Thus only \(o(N)\) primes have membership width \(>W\).

For the narrow membership intervals, every selected hit is in the band of width \(W\). The tangent argument counts at most one incidence per such prime plus \(o(N)\). For the wide membership intervals, the three-hit argument counts at most two per prime plus \(o(N)\), because the total row-membership length is at most \(KN+O(K)\) and \(K=o(N^{1/4})\). The second baseline cost for wide intervals is itself \(o(N)\). Summing gives the same \((\lambda+o(1))N\) count with **actual** successors, without a theorem about primes in short intervals.
