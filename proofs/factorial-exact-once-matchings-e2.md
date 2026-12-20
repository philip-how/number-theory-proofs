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
