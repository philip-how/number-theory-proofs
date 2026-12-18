# An entropy lower bound for distinct factorial residues modulo prime powers

*AI-assisted proof note. This concerns unit factorial residues; it does not count signed contacts on fixed rows.*

For any fixed integer \(k\ge1\) and prime \(p\), let \(M_k(p)=|\{j!\bmod p^k:1\le j<p\}|\). Then
\[
 M_k(p)\gg_k
 \frac{p^{k/(k+1)}}{(\log p)^{k\log k/(k+1)}} .
\]
In particular \(M_2(p)\gg p^{2/3}/(\log p)^{2\log 2/3}\). The \(k=1\) bound recovers only the elementary square-root scale, not more recent [improvements specific to the prime modulus](https://arxiv.org/abs/2608.01781).

## Proof

Make a directed multigraph on the \(M=M_k(p)\) factorial residues with the directed edge from \((j-1)!\) to \(j!\) labeled \(j\), \(2\le j<p\). Add one distinguished edge from the last vertex back to the first to balance the graph. Let \(E=p-1\) be the total edge count, and \(d_v\) the common in- and out-degree at vertex \(v\). Sample a length-\(k\) walk by taking the first edge uniformly out of all \(E\) edges and then sampling the next edge uniformly from the outgoing edges of the current endpoint. Every edge position is uniform by balance. The walk entropy \(H\), with natural logarithms, satisfies
\[
 H=\log E+(k-1)\sum_v\frac{d_v}{E}\log d_v
 \ge k\log E-(k-1)\log M
\]
by convexity.

The pair of endpoints carries at most \(2\log M\) entropy. With probability at most \(k/E\) the walk uses the distinguished edge; condition additionally on this event (at most \(\log2\) entropy), and bound its contribution by \((k/E)\,k\log E=O_k(1)\). Otherwise the endpoints give the modular product of the labels, since all vertices are units. The product \(N\) of \(k\) labels is a positive integer less than \(p^k\), hence the endpoints determine it exactly. The number of label tuples with that product is at most the ordered divisor function \(d_k(N)\), and all labels are unique edges. Therefore the remaining conditional entropy contributes at most the unnormalized good-walk expectation of \(\log d_k(N)\).

The elementary bound \(d_k(N)\le k^{\Omega(N)}\) follows by assigning the prime factors, with multiplicity, to the \(k\) coordinates. Uniformity of each edge position and \(\frac1p\sum_{j<p}\Omega(j)=\log\log p+O(1)\) give a contribution at most \(k\log k\log\log p+O_k(1)\). The mean formula follows by summing \(\lfloor(p-1)/\ell^a\rfloor\) over prime powers and applying prime Mertens. Comparing entropy bounds gives
\[
 (k+1)\log M\ge k\log p-k\log k\log\log p-O_k(1),
\]
as claimed.

For \(k=2\), this supplies genuine distinct unit residues for local shift sieves. The lower bound alone does not prove divergence of \(\sum_p M_2(p)/p^2\), and does not settle eventual squarefreeness or fixed-shift squarefree infinitude for factorials.
