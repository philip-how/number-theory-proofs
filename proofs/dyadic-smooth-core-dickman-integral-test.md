# An integral test for very smooth square-witness ranks

*AI-assisted proof note, December 2026. This sharpens the [smooth-core threshold](fermat-sharp-smooth-core-threshold.md). It tests families of possible obstruction ranks; it does not estimate the number of Wieferich primes or prove fixed-shift squarefree infinitude.*

Let \(q=P^+(m)\) be the largest prime factor of a squarefree core \(m>1\), and put \(t(q)=\log\log q\). Define
\[
 K(\lambda)=\int_0^1\frac{e^{\lambda x}-1}{x}\,dx,\qquad
 K'(\lambda(u))=u,\qquad I(u)=u\lambda(u)-K(\lambda(u))
\]
for \(u>1\). For large \(t\), let \(U_b(t)\) be the solution of
\[
 I(U_b(t))=\log t+\tfrac32\log\log t+b\log\log\log t .
\]
For every fixed real \(b\), take all squarefree \(m>1\) with
\[
 \log m\ \ge\ (\log q)\,U_b(t(q)).
\]
The condition may start at any sufficiently large fixed prime. If \(b>1/2\), the integers avoiding all multiples of these cores have **positive natural density**. If \(b\le1/2\), the union of multiples has natural density one, even when arbitrarily many initial prime ranges are omitted. Both assertions also hold for odd cores and odd trial integers, with relative density. Finite extra cores greater than one do not change either conclusion in the corresponding parity model.

More generally the proof gives the integral test
\[
 \int^\infty e^{-I(U(t))}\sqrt{U(t)}\,dt .
 \tag{1}
\]
Here \(U(t)\) is eventually nondecreasing, \(U(t)\sim\log t/\log\log t\), and for each fixed \(C\), \(I(U)\) varies by \(O_C(1)\) in intervals of length \(C\log U(t)\) starting at \(t\). Convergence gives positive natural-density avoidance, and divergence gives density one of the multiples. For example, at \(b=1/2\) adding \(c\log^{(4)}t\) to the rate threshold makes (1) converge exactly for \(c>1\). In terms of \(L=\log t\) and \(\ell=\log L\), the leading orders of the threshold are \(L/\ell+L/\ell^2+(1+o(1))L/\ell^3\); the rate form is much more precise.

## The stationary crossing rate

For a rate-one Poisson process on the real time axis set \(Z(t)=\sum_{s\le t}e^{s-t}\), the sum being over its points. The Poisson Laplace functional gives log moment generating function \(K\). Equivalently \(Z(t)\) has the Dickman density \(e^{-\gamma}\rho\), by its Laplace transform. The classical [de Bruijn saddle point estimate, as presented by Hildebrand and Tenenbaum, §2](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.101.pdf) gives
\[
 f_Z(u)=(1+O(u^{-1}))\frac{e^{-I(u)}}{\sqrt{2\pi K''(\lambda(u))}} .
\]
Here \(e^{\lambda}=1+u\lambda\), \(K''(\lambda)\sim u\), and \(I'(u)=\lambda(u)\) with \(\lambda'(u)\asymp 1/u\). Integrating this estimate gives tail order \(e^{-I(u)}/(\lambda(u)\sqrt u)\): the lower bound uses an interval of length \(1/\lambda(u)\), and the upper bound follows from convexity of \(I\) and \(K''(\lambda(v))\asymp v\) for \(v\ge u\). Changes of \(O(1/\lambda(u))\) preserve the estimates up to constants. Because a jump adds one and the pre-jump law is stationary under Poisson intensity, the mean upcrossing rate is
\[
 r(u)=\Pr(u-1\le Z<u)\asymp e^{-I(u)}\sqrt u .
 \tag{2}
\]
The factor \(e^\lambda\sim u\lambda\) gained at a jump is important. A test restricted to one predetermined observation time per unit interval instead uses the smaller one-time tail.

For a lower bound with independent trials, use disjoint blocks of length \(2h\), reset the process to zero at each block's start, and observe the latter half. Take \(h=2\log(3u\lambda(u))\), up to a bounded change. At an observation time, the stationary process exceeds the reset process by \(e^{-v}Z(0)\) with \(v\ge h\); this is at most \(1/\lambda(u)\) except on an event of probability at most \(\Pr(Z(0)>2u)=o(r(u))\). This comparison and the one-time tail give expected reset upcrossings \(\asymp h r(u)\). Indeed the stationary tail at \(u-1+1/\lambda\) is comparable to \(r(u)\), and subtracting the stationary tail at \(u\), or the rare old-mass event, is negligible.

Immediately after an upcrossing the level is at most \(u+1\). To upcross again after time \(v>0\) the new arrivals must contribute at least \(u-1-e^{-v}(u+1)\) just before the second jump. For \(v\ge 10/u\), this is \(\gg u\min(v,1)\), while their expected contribution is at most \(\min(v,1)\). Thus the conditional crossing intensity there is \(O(1/u)\) by Markov's inequality; for \(v<10/u\) it is at most one. The second factorial moment in a block is \(O(h/u)\) times the first, by conditioning at each crossing. The probability of at least one crossing is consequently \(\asymp h r(u)\). Levels changed by \(O(1/\lambda(u))\) give the same order. Jump-epoch methods in related shot-noise settings go back to [Hsing and Teugels](https://doi.org/10.2307/1427633).

## From Poisson points to independent prime selection

Select each eligible prime \(p\) independently with probability \(1/p\) and give it time \(t_p=\log\log p\). The level at time \(t\) is the sum of \(e^{t_p-t}\) over selected \(p\) with \(t_p\le t\). Mertens' estimate gives \(\sum_{t_p\le t}1/p=t+B+O(e^{-t})\), also with 2 omitted. In each unit time slab \([j,j+1]\) one can couple the independent prime counts and the rate-one Poisson counts in \(O(e^{j/4})\) bins of width at most \(e^{-j/4}\). The sum of the errors of the Poisson means is \(O(e^{-3j/4})\), and the Bernoulli-to-Poisson error is at most \(\sum_{t_p\ge j}1/p^2\). In a bin whose counts match, pair its points in order. Over any recent window with earliest time \(j_0\), the total failure probability is \(O(e^{-c j_0})\) for an absolute \(c>0\), and at corresponding jump times the weights differ by factors \(1+O(e^{-j_0/4})\). Bins can also be cut at a specified deterministic endpoint.

For a potential prime pivot \(q\) at large time \(t\), condition on selection of \(q\); the earlier coordinates are unaffected. Couple the earlier coordinates in a window of length \(3\log(2U(t)\lambda(U(t)))\), ignoring \(q\) itself. The contribution from before this window exceeds \(1/\lambda(U(t))\) only if the old normalized prime sum exceeds \(\gg U(t)^2\); a fixed-parameter exponential moment gives probability \(\exp(-\gg U(t)^2)\). Such a moment follows directly from \(\sum_{p\le y}\log p/p=\log y+O(1)\). Add Poisson points before the window for an upper bound and use (2). A pivot with level at least \(U(t_q)\) has probability
\[
 \ll \frac{1}{q}\,\bigl(r(U(t_q))+\exp(-c\,t_q)+\exp(-c\,U(t_q)^2)\bigr).
 \tag{3}
\]
The error terms are summable over the primes when weighted by \(1/q\), and the main sum has the convergence of (1) by Mertens on unit time slabs and local comparability of the rate. This yields an independent-model upper bound for the probability of any pivot beyond a cutoff.

For divergence, use the disjoint reset blocks above, with their lengths chosen from the level at the left endpoint and the test level at the right endpoint increased by \(2/\lambda\). The rate assumption makes (2) comparable across the block, and the added margin dominates the multiplicative error of paired prime times. The failure probabilities of the block couplings are summable. Hence the independent prime-block successes have divergent sum of probabilities and occur infinitely often. At a successful prime pivot the product of the selected primes of that block through the pivot is an eligible core. Thus the independent probability of the union of the core events is one, even with any fixed initial range removed. Finite subfamilies exhaust this probability and agree with actual natural densities by the Chinese remainder theorem, proving the density-one assertion.

## Transfer of the convergent tail to actual natural density

For \(n\le X\), let \(a(y)=\prod_{p\le y,\ p\mid n}p\), with the same parity convention, and \(S(y)=\log a(y)/\log y\). The finite-\(X\) exponential moment is bounded by the independent moment by expanding in nonnegative products of prime divisibility indicators. Furthermore
\[
 \log \mathbb E(e^{\lambda S(y)})\le K(\lambda)+O(e^\lambda/\log y).
\]
Indeed Abel summation with \(\sum_{p\le v}\log p/p=\log v+O(1)\) applies to the increasing function \((e^{\lambda x}-1)/x\), extended at zero, of variation at most \(e^\lambda\). Odd trials follow either by the same estimate up to a bounded factor in probabilities or by restricting an unrestricted count to odd rows.

Write \(T=\log\log X\), \(u=U(T)\), and \(z=X^{1/(4u)}\). The rows with \(a(z)>\sqrt X\) have \(S(z)>2u\), so their proportion tends to zero by the exponential bound. For \(q\le z\), on each exact selected pattern \(A=\{p\le q:p\mid n\}\) with \(a=\prod_{p\in A}p\le\sqrt X\), write \(n=ab\). A dimension-one upper-bound sieve for \(b\le X/a\) excludes the primes \(p\le q\) outside \(A\) at cost
\[
 \#\{n\text{ with this pattern}\}\ll
 \frac{X}{a}\prod_{p\le q,\ p\notin A}(1-1/p).
\]
The constant is uniform: the sifted prime subset has Mertens dimension at most one, \(X/a\ge\sqrt X\), and \(q\le X^{o(1)}\). For example one can use sieve level \(X^{1/8}\), at which the integer floor errors are negligible and the length-to-prime logarithmic ratio tends to infinity. The bound is a constant times \(X\) times the independent probability of the exact pattern. Sum over all bad patterns with pivot \(q\), and then over \(q\), using (3). For odd trials use unrestricted counts with the odd-prime set and divide by the number of odd trials; no sieve uniformity in an extra modulus is needed.

The remaining prime times \(t_q\), for \(q>z\), lie in an interval of length \(O(\log u)\) ending at \(T\). A mesh of step \(1/\log T\) there has \(O((\log T)\log u)\) points. The positive exponential moment bounds the chance of a crossing near each point by \(T^{-1+o(1)}\): move to the right endpoint, with loss in \(S\) at most the multiplicative factor \(e^{1/\log T}\), and use comparability of \(I(U)\) and \(\lambda u\asymp\log T\). Thus this last range has proportion \(o(1)\). Combining, the limsup proportion of rows hit by a pivot after a fixed prime cutoff tends to zero as the cutoff increases, proving existence of the density by finite CRT approximation.

For positivity, choose the cutoff so that the independent probability of any later pivot is below \(1/2\). Avoiding all smaller primes is an independent-coordinate decreasing event of positive probability. Avoiding the tail is also decreasing; Harris's inequality gives positive probability of their intersection. This event survives every core. The finite-CRT and uniform-tail comparison just proved identifies the independent survival probability with the actual density.

## Evaluation and relevance to squarefree values

With the stated \(U_b\), \(\sqrt{U_b}\asymp\sqrt{\log t/\log\log t}\), so (1) has integrand of order \(1/[t\log t\,(\log\log t)^{b+1/2}]\). This proves the sharp endpoint, including divergence at equality. The displayed asymptotic expansion of the threshold follows by inversion of \(I(u)=u[\log u+\log\log u-1+(\log\log u-1)/\log u+O((\log\log u)^2/\log^2 u)]\).

In the [exact rank reduction](fermat-squarefree-rank-reductions.md), the ambient family of smooth obstruction cores can be pruned at a positive multiplicative density cost by Harris. This note locates its sharp boundary far beyond the leading term. It cannot prune general prime or near-prime cores, and makes no assertion that actual Wieferich ranks would cover either side of the boundary.
