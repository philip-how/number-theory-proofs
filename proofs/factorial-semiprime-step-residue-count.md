# Semiprime steps improve the factorial residue count modulo prime squares

*AI-assisted proof note. Unconditional. This concerns the number of distinct actual factorial residues, not fixed-shift squarefreeness.*

Let \(U_p\) be the number of distinct residues of \(n!\bmod p^2\) for \(1\leq n<p\). Then
\[
 U_p\gg \left(\frac{p\log\log p}{\log p}\right)^{2/3}.
\]
The same conclusion holds if we keep only the indices in the upper half of the range. The factor \((\log\log p)^{2/3}\) improves the [prime-step girth bound](factorial-prime-step-girth-and-square-witnesses.md) at square depth.

There is also a local version. Fix \(0<a<b<1\) and \(\eta>0\). If \(I=[N,N+H]\subset[ap,bp]\) has integer endpoints and \(H\geq p^{17/30+\eta}\), the number of distinct factorial residues represented in \(I\) is
\[
 \gg_{a,b,\eta}\left(\frac{H\log\log p}{\log p}\right)^{2/3}.
\]
The proof uses the ordinary prime number theorem in the upper-half case and [Guth–Maynard, Corollary 1.3](https://arxiv.org/abs/2405.20552), in the local one. This statement does not assert linear-size occupancy.

## Counting the semiprime steps

Take a fixed \(\delta>0\), smaller than \(1/3\) and, in the local statement, smaller than \(\eta/2\). For every semiprime
\[
 j=kq,\qquad k\leq p^\delta,\quad k,q\text{ prime},\quad N<j\leq N+H,
\]
put an edge from the left copy of \((j-1)!\) to the right copy of \(j!\) in the ring modulo \(p^2\). There are at most \(u\) vertices on each side, where \(u\) is the residue count in the stated factorial interval. Both endpoints are units and the right endpoint divided by the left gives \(j\bmod p^2\), so the graph is simple. Its edges have distinct integer labels \(j<p\). The small label \(k\) and large label \(q\) are distinguishable by size.

Writing \(E\) for the number of edges, one has
\[
 E\asymp \frac{H\log\log p}{\log p}.
\]
Indeed for each small prime \(k\) the possible \(q\) belong to \((N/k,(N+H)/k]\). Here \(N\asymp p\), so \(\log(N/k)\asymp\log p\). The width is long enough: uniformly in \(k\leq p^\delta\), \(H/k\gg (N/k)^{17/30+\eta/2}\), after decreasing the exponent margin slightly if necessary. Use the cited short-interval theorem (subdividing longer intervals into admissible pieces), or the ordinary prime number theorem for a fixed-ratio interval, and sum \(1/k\) over \(k\).

One large prime \(q\) can appear on at most \(R\) edges, where
\[
 R\ll 1+H p^{\delta-1},
\]
since its multiples in \((N,N+H]\) are spaced by \(q\gg p^{1-\delta}\). In particular \(R=o(E^{1/3})\) in the stated ranges: \(H\to\infty\), and \(H^{2/3}p^{\delta-1}(\log p/\log\log p)^{1/3}\ll p^{\delta-1/3}(\log p)^{1/3}=o(1)\).

## Colored path count

An ordered length-two path through a fixed side is proper if its two \(k\)'s and its two \(q\)'s are both distinct. A proper path is uniquely determined by its ordered pair of vertices on the other side. In fact the endpoint ratio or its reciprocal equals \(j_1/j_2\bmod p^2\). Two candidate rational ratios giving the same endpoints are equal over \(\mathbb Q\), since the two cross-products are positive integers below \(p^2\). The proper ratio is reduced, as the small and large prime ranges are disjoint. Its numerator and denominator therefore identify both labels, and either endpoint and its label identify the center. Thus there are at most \(u^2\) proper ordered paths through either side.

At a vertex \(v\) write \(d_v\) for the degree, \(d_{v,k}\) for the degree of small color \(k\), and \(m_v=\max_k d_{v,k}\). The number of ordered paths with different small colors there is
\[
 d_v^2-\sum_k d_{v,k}^2\ \geq\ d_v(d_v-m_v)\ \geq\ (d_v-m_v)^2.
\]
The ones that use the same large label are at most \(ER\) over all centers on that side: each first edge has at most \(R\) choices. Choose one maximizing small color at every vertex. By Cauchy–Schwarz the number of edges off the chosen color at a specified side is at most
\[
 \sqrt{u(u^2+ER)}.
\]
If \(u\geq cE^{2/3}\) for a sufficiently small absolute \(c>0\), we are done. Otherwise the last display is at most \(c^{3/2}E+o(E)\) on either side, using \(R=o(E^{1/3})\). Thus at least \(E/2\) edges have their chosen color at both ends.

These retained edges split into vertex-disjoint bipartite graphs by their small color \(k\). Each is four-cycle-free: a four-cycle would yield equality of alternating products of labels modulo \(p^2\), then equality over \(\mathbb Z\) as those products are below \(p^2\). Cancel the common \(k^2\) to contradict uniqueness of two-prime products with four distinct large labels. In a simple four-cycle-free bipartite graph with \(V\) total vertices and \(F\) edges, \(F\ll V^{3/2}\); this follows by counting length-two paths between distinct vertices on one side and applying Cauchy–Schwarz. Write \(F_k,V_k\) for the monochrome counts. Disjointness gives
\[
 2u\geq\sum_k V_k\gg\sum_k F_k^{2/3}
     \geq\left(\sum_k F_k\right)^{2/3}\gg E^{2/3}.
\]
This proves both statements.

## Scope

The local mass from unit residues of \(-n!\bmod p^2\) is at least \(U_p/(p^2-1)\) among squarefree shifts. The series of those lower bounds still converges; the result does not show that there is no all-squarefree integer translate, much less settle the fixed-shift question.
