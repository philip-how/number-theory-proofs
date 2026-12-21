# Distinct valuation-one primes in factorial intervals of ratio below \(e^2\)

*AI-assisted proof note. The valuation-one input is the independently replayed December 2026 rational abc theorem. The spacing argument below is elementary once that input is supplied for the matching. Neither claim implies that any of the shifted factorials is squarefree.*

**Theorem.** Let \(C\) be a fixed finite set of distinct nonzero integers, and let
\[
 1<U<e^2,\qquad 0<\lambda<\frac{e^2-U}{e^2-1}.
\]
For all sufficiently large integers \(X\), one can assign a distinct prime \(p>\lambda X\log X\) to **every** label \((n,c)\) with \(X\le n\le UX\), \(c\in C\), so that \(v_p(n!+c)=1\). Moreover in one such assignment all but \(o(X)\) labels can be given primes greater than \(Y_X=X^{3/2}\log X/\log\log X\).

This extends the interval ratio \(U<e\) in the [earlier exact-once matching note](factorial-exact-once-matchings.md). The new ingredient is extra spacing across a fixed-length group of consecutive occurrences of a high prime. The proof does not give a global matching on \([1,X]\), and the assigned prime need not be absent from other rows.

## Setup

Put \(x_n=\log(n!)\), \(T=X\log X\), and \(z_n=x_n-\lambda T\). The [checked rational abc theorem](https://math.mit.edu/~drew/abc/#effectiveabc), applied to the primitive triple from \(n!+c\), gives
\[
 \log(n!+c)-\log\operatorname{rad}(n!+c)=o(T)
\]
uniformly on the block and finite menu. Here the normalized factorial and the shift contribute only \(O_C(X)\) to the log radical. The full log weight of primes of exponent at least two is at most twice that deficit. Consequently the log weight at exponent exactly one is \(x_n-o(T)\). The prime number theorem shows that discarding \(p\le \lambda T\) costs at most \((\lambda+o(1))T\). For all but \(o(X)\) labels, discarding every prime through \(Y_X\) instead costs \(o(T)\), by the [weighted prime mass estimate](large-valuation-one-factorial-primes.md). Since the menu is finite we can take the same good rows for every shift. These choices give the candidate graph.

Assign an edge at row \((n,c)\) and prime \(p\) the weight \(\log p/z_n\). Each row has weight at least \(1-o(1)\). We will delete some low-height edges at uniform cost \(o(1)\) per row and then strictly bound the capacities of the nonprivate primes below one.

We use two facts. If \(p\) touches rows \((n,c)\) and \((m,d)\) with \(n<m\), set \(P=\prod_{n<j\le m} j\). Then \(p\mid cP-d\ne0\) for sufficiently large \(X\), so
\[
 G:=x_m-x_n\ge \log p-O_C(1).
\]
Also any prime touching two distinct rows of the block has \(\log p=O_{C,U}(X\sqrt{\log X})=o(T)\), by the [factorial-ratio separation bound](factorial-exact-once-matchings.md#1-separating-common-prime-factors). A candidate prime cannot touch two shifts at the same index because it exceeds all their fixed differences.

## Extra spacing for high primes

Choose a fixed \(0<\beta<1/2\). Call a prime high if \(\log p>X^\beta\log X\). Set \(A=\log p/\log X\); for a nonprivate high prime \(X^\beta<A=o(X)\).

Fix a positive integer \(K\) and a constant \(\tau>1\) (to be chosen). Consider \(K\) consecutive gaps between eligible hits of \(p\). If their total log-factorial span already exceeds \(K\tau\log p\), no additional argument is needed. Otherwise their total physical span is at most \(K\tau A\), and each length \(h_i\) is at least \((1-o(1))A\), by \(G_i\ge\log p-O_C(1)\) and \(G_i\le h_i\log(UX)\). In particular all \(h_i=o(X)\) uniformly.

For any fixed \(B>0\), the product over a gap of length \(h\) in this range has a prime divisor greater than \(Bh\). To see this, for its starting index \(n\) use
\[
 \log\binom{n+h}{h}\ \ge\ h\log(n/h).
\]
If the binomial coefficient had all prime divisors at most \(Bh\), its log would be at most \(\pi(Bh)\log(n+h)=O_{B,\beta}(h)\): each summand \(v_q\bigl(\binom{n+h}{h}\bigr)\log q\) is at most \(\log(n+h)\), by Legendre's formula. This contradicts \(n/h\to\infty\). The binomial coefficient divides the gap product. Taking \(B>2K\tau\) gives, for each gap, a prime larger than the entire physical span and hence absent from every other gap product in the group. It is also larger than all fixed shift coefficients.

Write \(P_i\) for the product over gap \(i\), and \(a_i,b_i\) for its nonzero shifts at the start and end. The congruence is \(a_iP_i\equiv b_i\pmod p\). For any two different gaps, the integer
\[
 D_{ij}=a_i b_jP_i-a_j b_iP_j
\]
is divisible by \(p\) and by \(\min(h_i,h_j)!\). It is nonzero because a prime private to the first gap product divides exactly one term of the difference. The factorial is coprime to \(p\), so
\[
 \max(G_i,G_j)\ \ge\ \log p+\log(\min(h_i,h_j)!)-O_C(1).
\]
Uniformly here \(\log(\min(h_i,h_j)!)\ge(\beta-o(1))\min(G_i,G_j)\), using \(\log h_i\ge(\beta-o(1))\log X\) and \(G_i\le h_i\log(UX)\).

Sort \(g_i=G_i/\log p\) increasingly. Then \(g_{(1)}\ge1-o(1)\) and
\[
 g_{(i+1)}\ge1+(\beta-o(1))g_{(i)}-o(1).
\]
Thus the average is at least
\[
 \frac1{1-\beta}-\frac{\beta(1-\beta^K)}{K(1-\beta)^2}-o(1).
\]
For a fixed \(\tau\) strictly below this expression's limit, every group of \(K\) consecutive gaps has log-factorial span at least \(K\tau\log p\). In the original order of the hits, separate them into \(K\) residue classes. In each class the \(z_n\) are spaced by \(w=K\tau\log p=o(T)\). Integrating \(1/z\) over the disjoint intervals \([z_n-w,z_n]\), the total column weight over all \(K\) classes is at most
\[
 \frac1{\tau}\log\frac{U-\lambda}{1-\lambda}+o(1).
\]

## Low primes and Hall's theorem

Take a sufficiently large fixed constant \(J\) and \(L=\lceil J X^\beta\rceil\). At each low prime delete both edges of any pair of consecutive candidate hits whose index gap is at most \(L\). The surviving hits are \(L\)-separated. At a fixed row, every deleted edge divides one of the nonzero transfer markers \(cP-d\) at a signed lag of at most \(L\), for some label in \(C\). The sum of their log heights is \(O_C(L^2\log X)=o(T)\). Thus each row keeps weight at least \(1-o(1)\) uniformly. Since \(\log p\le X^\beta\log X\) and surviving \(z_n\) are spaced by \(L\log X\), the same integral bounds each low column by
\[
 \frac1J\log\frac{U-\lambda}{1-\lambda}+o(1).
\]

The hypotheses give \(\log((U-\lambda)/(1-\lambda))<2\). Choose \(\beta<1/2\) close enough to \(1/2\), then \(K\) large enough and \(\tau\) strictly between this log ratio and the lower bound from the high-gap calculation. Choose \(J\) large enough as well. Both capacities are then bounded by a fixed constant strictly less than one. Assign any private candidate prime to every row with one; these primes are distinct and do not meet the remaining rows. On any subset of the remaining rows each row has weight \(1-o(1)\) and each prime contributes less than the fixed capacity. Hence there are at least as many primes as rows, and Hall's theorem gives the matching.

In particular, for every fixed \(\epsilon>0\), among the indices \(1,\ldots,N\) at least \((1-e^{-2}-\epsilon)N\) can be matched to distinct primes of exact valuation one, with the higher cutoff on all but \(o(N)\) matched rows, by applying the theorem on a terminal interval. A separate additional prime square is still allowed in every matched row.


## Quantitative terminal interval, with separate high-prime scales

The checked rational bound of Alpöge–Anonymous–Claude improves the available rate of the factorial radical deficit, as derived in [this note](factorial-radical-deficit-checked-abc.md#sharper-effective-rate-from-the-checked-three-level-rational-bound). Together with a scale-dependent choice of gap-group size, this allows the interval ratio to approach the critical value \(e^2\) at a controlled rate.

Let \(\ell=\log\log X\), \(T=X\log X\), and take either a fixed \(0<\lambda<1\), or \(\lambda=\ell^{-2}\) depending on \(X\). Fix \(D>48\log2/(1-\lambda)\) in the fixed-\(\lambda\) case, and \(D>48\log2\) in the varying case. Put
\[
 U_X=\lambda+(1-\lambda)\exp(2-D/\ell).
\]
For all sufficiently large \(X\), every label \((n,c)\), \(X\le n\le U_X X\), \(c\in C\), admits a simultaneous distinct valuation-one prime assignment with \(p>\lambda T\). All but \(o(X)\) labels can be assigned primes exceeding \(X^{3/2}\log X/\ell^2\).

In particular, for every fixed \(\epsilon>0\), the number of matchable labels among indices through \(N\) is at least
\[
 |C|N\left(1-e^{-2}-
        \frac{(48\log2+\epsilon)e^{-2}}{\log\log N}\right)
\]
for all sufficiently large \(N\), with the same type of high prime assignment on all but \(o(N)\) of the matched labels. This is still a result about distinct valuation-one primes, not wholly squarefree values.

**Proof.** Use the same weights \(\log p/z_n\), \(z_n=x_n-\lambda T\), as above. The stronger rational abc bound gives the uniform deficit at most \((12\log2+o(1))x_n/\ell\), and hence valuation-one log mass at least \(x_n-(24\log2+o(1))x_n/\ell\). Removing primes below \(\lambda T\) costs \(\lambda T+o(T/\ell)\) by the prime number theorem, even for the varying \(\lambda\). The loss at the higher cutoff \(Y=X^{3/2}\log X/\ell^2\) on almost every label is \(o(T/\ell)\), by the weighted incidence estimate and Markov: its mean across the block is \(O(T\ell^{-4/3})\), and the threshold \(T\ell^{-7/6}\) gives \(O(X\ell^{-1/6})\) exceptional labels for a finite menu. All bounds in the fixed-block proof are uniform here by enlarging to one fixed interval \(1<U\le e^2+1\) as necessary. After these cutoffs the weight of each row is at least
\[
 1-\frac{24\log2/(1-\lambda)+o(1)}{\ell}. \tag{1}
\]

Call primes with \(\log p<X^\beta\log X\) low, where \(\beta=1/2-1/\ell^2\). Delete low edges as above with \(L=\lceil 4X^\beta\rceil\). The deleted log mass at each row is
\(O_C(L^2\log X)=o(T/\ell)\), so (1) is preserved. Low column capacity is at most \(1/2+o(1)\) from the same integral.

For a high nonprivate prime put \(A=\log p/\log X\); as before
\(X^\beta\le A\ll X/\sqrt{\log X}\). We now require every group of \(K\) consecutive gaps to have average log-factorial span at least \(\tau\log p\), with
\(\tau=2-10/\ell^2\), but choose \(K\) differently at different prime heights.

* For \(X^\beta\le A\le X^{3/4}\), use \(K=\lceil\ell^2\rceil\). It suffices to consider groups with total log span at most \(K\tau\log p\); their physical span is at most \(2KA\). The transfer-marker lower bound gives every gap length \(h_i\ge(1-O(1/\log X))A\), and all lengths are at most \(2KA\). Thus \(h_i=o(X)\) and \(\log(n/h_i)\ge(1/4-o(1))\log X\). If the binomial coefficient \(\binom{n+h_i}{h_i}\) had all prime divisors at most \(3Kh_i\), its log would be at most \(\pi(3Kh_i)\log(n+h_i)=O(K h_i)\), by the same Legendre bound as above and \(\log h_i\gg\log X\). This is \(o(h_i\log(n/h_i))\), a contradiction. A prime larger than \(3Kh_i>2KA\) is therefore private to that gap product.
* For \(A>X^{3/4}\), use \(K=5\). In this range \(h_i\ll X/\sqrt{\log X}\), so \(\log(n/h_i)\ge(1/2-o(1))\ell\to\infty\), and the same private-prime argument works with the fixed constant \(3K\). Here \(\log h_i\ge(3/4-o(1))\log X\).

Consequently the ordered gap recurrence from the earlier proof holds in the first range with coefficient \(\beta-O(1/\log X)=1/2-1/\ell^2-O(1/\log X)\); the error follows directly from \(\log h_i!\ge h_i(\log h_i-1)\) and \(G_i\le h_i\log((e^2+1)X)\). The additive errors are \(O_C(1/\log p)\), with geometric accumulation bounded uniformly because the coefficient stays below one. Its average lower bound is at least \(2-(6+o(1))/\ell^2>\tau\), using \(K=\lceil\ell^2\rceil\). In the top range the coefficient can be taken \(3/4-o(1)\); the average for five gaps tends to \((1+7/4+37/16+175/64+781/256)/5>2\). Thus the same \(\tau\) is available in both ranges.

For each high prime split its occurrences into \(K\) residue classes, using its height-specific \(K\). The integral bound remains
\[
 \frac1{\tau}\log\frac{U_X-\lambda}{1-\lambda}+o(1/\ell)
   =1-\frac{D}{2\ell}+o(1/\ell).
\]
To see the uniform endpoint error explicitly, the middle range has \(K\log p/T=O(\ell^2 X^{-1/4})\); the upper range has \(K\log p/T=O(1/\sqrt{\log X})\). Both are \(o(1/\ell)\). Also \(x_n/T=n/X+O(1/\log X)\) uniformly. In each class the width is \(K\tau\log p\), and the integral is multiplied by \(1/(K\tau)\), so summing classes does not inflate the error. The result is valid also when a prime has fewer than \(K+1\) occurrences, since each residue class then has at most one.

The strict choice of \(D\) makes this capacity smaller than (1), by a positive multiple of \(1/\ell\), in both cases for \(\lambda\). Assign private candidate primes first, as before, and then apply the weighted Hall argument on every subset of remaining labels. For the terminal claim take \(\lambda=\ell^{-2}\) and \(X=\lceil N/[e^2\exp(-(D+\eta)/\log\log N)]\rceil\) with a fixed \(\eta>0\). Then \(U_X X\ge N\) eventually, and expanding \(N-X+1\) gives the stated count after choosing \(D+\eta<48\log2+\epsilon\).
