# High-girth count of dissociated thin-grid kernels: sharper smooth-cofactor exclusions

This is a quantitative combinatorial consequence of the [two-exponent bounded-order power-class dissociation theorem](thin-grid-moving-powerclass-dissociation.md). It sharpens the previous uniform S-unit upper-excursion count from O(H) to essentially \(\pi(H)\), and gives a power saving for smooth residual kernels, regardless of the actual height of erased square/power owners. The input is the checked classical Subspace/descent proof of the moving-grid dissociation theorem, not rank summability or a global bank count.

Fix coprime integers \(a,B\ge2\), sign \(\epsilon\in\{\pm1\}\), fixed \(k\ge2\), and \(0<\theta<1\). On comparable moving rows
\[
G_{n,r}=B^r+\epsilon a^n,\qquad 1\le n\le T^\theta,\quad T/2<r\le T
\]
positive for large T, let \(Q_{n,r}\) be their positive k-free kernel, with all prime valuations reduced to \(\{0,1,\ldots,k-1\}\). Work in any actual subgrid, including prime r and fixed progressions. Then for every fixed \(\eta>0\), all sufficiently large T and all real \(H\ge2\), uniformly in H,
\[
\boxed{\#\{(n,r):Q_{n,r}\le H\}\ \le \pi(H)+O_\eta(H^{2/3+\eta}).}\tag{1}
\]
In particular the count is \(O(H/\log(2H))\), upon choosing a fixed \(\eta<1/3\).

More generally fix \(0<\beta<1\), and consider only kernels \(Q\le H\) all of whose prime factors are \(\le H^\beta\). Put \(\alpha=(1+\beta)/2<1\). Then
\[
\boxed{\#\{(n,r):Q_{n,r}\le H,\ P^+(Q_{n,r})\le H^\beta\}
 \ll_{\beta,\eta} H^{\alpha+\eta}.}\tag{2}
\]
The constant and sufficiently-large-T threshold may depend on all fixed original data, and on \(\eta,\beta\), but not on H. If \(\beta>1/3\), one can also use \(\alpha=\max(2/3,\beta)\) when smaller, by the factorization argument of §1 below.

## 1. Counting large-prime kernels and the remaining factorable graph

The bounded-order moving-grid dissociation theorem ensures: (i) distinct grid pairs have distinct kth-power classes for large T, hence distinct k-free kernels; (ii) every nontrivial relation among at most \(L\) distinct kernel classes with coefficients nonzero modulo k is impossible, for any fixed chosen \(L\) and eventually large T. These apply even when H depends on T.

First consider kernels \(Q\le H\) containing a prime \(p>H^{2/3}\). Such p is unique and occurs to exponent one, since \(p^2>H\). Write \(Q=p m\) with \(m<H^{1/3}\). For each such fixed p, let \(M_p\) be the count of its kernels. For every unordered pair of distinct kernels in that p group, orient the pair by a fixed total order on grid labels and consider their ratio in \(\mathbb Q_{>0}^*/\mathbb Q_{>0}^{*k}\). Ratios for distinct oriented pairs, over all p, must be distinct: equality would give a relation among ≤4 grid classes with coefficients ±1 or ±2 modulo k. After cancellation such a relation is nontrivial unless the oriented pairs coincide, or for k=2 they are reversals; our fixed orientation rules out reversals. Indeed the ratios are represented by the rational numbers \(m_1/m_2\), numerator and denominator each at most \(H^{1/3}\). Thus there are at most \(H^{2/3}\) distinct possible ratios, giving
\[
 \sum_p \binom{M_p}{2}\le H^{2/3},
 \qquad
 \sum_p M_p\le\pi(H)+H^{2/3}.
\tag{3}
\]
This does not count arbitrary prime powers as large primes: p itself is the unique large factor.

For every remaining kernel all prime factors are ≤\(H^{2/3}\), counting repeated prime copies even for k>2. Factor \(Q=uv\) into positive integers \(u,v\le H^{2/3}\). If \(Q\le H^{2/3}\), use \(u=1,v=Q\). Otherwise if any prime factor lies in \([H^{1/3},H^{2/3}]\), use that prime for u and the quotient for v. If not, all prime copies are \(<H^{1/3}\); multiply them successively until the product first reaches \(H^{1/3}\), still at most \(H^{2/3}\), and use that product for u and its quotient for v. This chooses one factorization for each kernel.

Build a simple bipartite graph with vertices \(u\le H^{2/3}\) on one side and \(v\le H^{2/3}\) on the other, edge labeled by each distinct actual kernel \(Q=uv\). It is simple because a pair of endpoints specifies Q and kernels are distinct. If there is a simple even cycle, the product of alternating edge labels equals exactly the product of the other alternating labels (each vertex label occurs once on each side). Hence its distinct grid rows satisfy a nontrivial kth-power class relation with exponent signs ±1, impossible whenever the cycle length is ≤L. In particular taking \(L=2h\) for a fixed h≥2, the graph has no cycle of length at most \(2h\).

A simple graph on V vertices without cycles of length ≤\(2h\) has at most \(O_h(V^{1+1/h})\) edges. For a direct proof, extract a nonempty subgraph of minimum degree at least a fixed fraction of the original average degree by successive deletion of low-degree vertices (if average degree is bounded, the estimate is immediate). From a vertex in that subgraph, the breadth-first tree to depth h has no repeated vertices among nonbacktracking branches, as any repetition creates a cycle of length at most \(2h\). Thus its vertex count is at least \(d_0(d_0-1)^{h-1}\) for minimum degree \(d_0\ge2\), forcing \(d_0=O_h(V^{1/h})\). The edge bound follows.

Here \(V\le2H^{2/3}\), giving at most \(O_h(H^{(2/3)(1+1/h)})\) remaining kernels. Choose h sufficiently large for the fixed \(\eta\), and then T sufficiently large for the required dissociation length \(L=\max(4,2h)\). Combining with (3) gives (1). Mertens/Chebyshev prime upper bound \(\pi(H)\ll H/\log(2H)\) suffices for its stated order consequence.

## 2. Smooth kernels by a balanced product split

For kernels Q≤H whose prime copies are all ≤\(H^\beta\), distribute their copies greedily between two bins, multiplying the currently smaller product by the next copy. At the end the two logarithms differ by at most \(\beta\log H\): induction shows each new difference is at most the maximum of the preceding difference and the logarithm of the next prime. Their total log is \(\log Q\le\log H\). Thus each product is \(\le H^{(1+\beta)/2}\). Apply the same bipartite no-short-cycle graph bound with V≤\(2H^\alpha\), obtaining O_h(\(H^{\alpha(1+1/h)}\)). Choose h large according to \(\eta\). This proves (2).

For the alternative \(\alpha=\max(2/3,\beta)\), if \(\beta\le2/3\) use the split of §1. If \(\beta>2/3\), any prime factor \(p>H^{2/3}\) gives a split with u=p≤\(H^\beta\), v≤\(H^{1/3}\), and if no such prime exists use the earlier split. Take whichever exponent is smaller.

## 3. Actual cofactor consequences

Suppose the actual subgrid has \(\gg T^{1+\theta}/\log T\) rows (e.g. r prime in a fixed reduced progression and n in a fixed progression). For any \(H(T)=o(T^{1+\theta})\), (1) gives \(o(T^{1+\theta}/\log T)\) rows with k-free kernel ≤H. Indeed if \(H\le T^{(1+\theta)/2}\) the raw O(H) bound suffices; otherwise \(\log H\gg_\theta\log T\) and the claimed count follows. Hence on almost every row, **no actual repeated-power factor can leave a cofactor whose k-free part is ≤H**, even if the cofactor integer itself is much larger due to other repeated powers. This strengthens the earlier uniform O(H) fixed-kernel count, whose density-one threshold was \(o(T^{1+\theta}/\log T)\).

If a residual cofactor's k-free kernel has all prime factors at most \(H^\beta\), (2) gives the stronger polynomial exclusion for any \(H=T^\gamma\) with
\[
\gamma<\frac{1+\theta}{\alpha}.
\]
Choose fixed \(\eta>0\) so \(\gamma(\alpha+\eta)<1+\theta\); the resulting O(\(T^{\gamma(\alpha+\eta)}\)) rows are o(grid size). For very smooth kernels (\(\beta\) small) this permits \(\gamma\) approaching \(2(1+\theta)\). In particular any private square owner which would leave a kernel in that small smooth class is excluded on density-one actual rows, regardless of its own height.

These are sharper upper-excursion/cofactor-structure counts. They do not count all arbitrary middle-height square owners with unrestricted, possibly exponentially large nonsmooth kernels. Nor do they resolve the fixed original shift, and no rank-summability or global actual-bank-count premise is being introduced.

## Appendix: replace kernel size by radical size (all fixed k)

The full theorem, including the leading π(H) and smooth bound, remains valid under the weaker restrictions rad(Q) ≤ H and, respectively, P⁺(Q) ≤ H^β with rad(Q) ≤ H. Here Q is still the positive k-free kernel of an actual row, with prime exponents at most k−1. This matters when k>2 and Q can greatly exceed its radical. No extra dissociation hypothesis is used.

For fixed k and every η>0, the number of positive k-free integers m with rad(m) ≤ Y is O_{k,η}(Y^{1+η}). Indeed, for a squarefree d, the number with radical d is (k−1)^{ω(d)}; this is O_{k,η}(d^η) by splitting primes below and above (k−1)^{1/η}. Summing d≤Y gives the claimed bound.

For each row with a prime p>H^{2/3} in Q, that prime is unique and Q=p^j m with 1≤j≤k−1 and rad(m)≤H^{1/3}. Within each group of rows having the same p, orient every unordered distinct row pair (i,l) by a fixed total order. Label the pair by (j_i,j_l,[m_i^{j_l}/m_l^{j_i}]), the bracket denoting class in Q*/Q*^k of rational numbers. Because p cancels, this class equals [Q_i^{j_l}/Q_l^{j_i}]. The labels are injective over all groups. Indeed, if two oriented pairs of the same exponent type have the same label, combining their expressions gives a relation involving at most four distinct actual rows. If their unordered row sets differ, a row in their symmetric difference has coefficient ±j_i or ±j_l, neither divisible by k, even if k is composite. This contradicts dissociation. Otherwise their row sets agree, and the prescribed orientation makes the pairs identical. The exponents need not be units mod k. The number of labels is bounded by (k−1)^2 times the square of the number of possible m, hence O_{k,η}(H^{2/3+η}) upon reducing the auxiliary η. Therefore the total surplus beyond one row per nonempty p-group is bounded by this same quantity, since s−1≤binom(s,2) in a group of size s. The group count is at most π(H).

For remaining rows all primes of rad(Q) are at most H^{2/3}. Split rad(Q)=uv into coprime squarefree parts u,v≤H^{2/3}, using the preceding greedy argument now on distinct prime copies only. Assign the full original exponent of each prime to its corresponding side and write Q=UV, where both U,V are k-free with rad(U),rad(V)≤H^{2/3}. The bipartite graph vertices are now these k-free U,V. There are O_{k,η}(H^{2/3+η}) vertices on either side by the elementary radical count, and edges still correspond to distinct actual rows. The same absence of bounded-length even cycles (their alternating coefficients ±1 are nonzero modulo every k) implies O_{k,η}(H^{2/3+η}) edges, choosing sufficiently large fixed girth cutoff and sufficiently small auxiliary counting η. No duplicate edge is possible by injectivity of kernel classes. The case U=1 or V=1 causes no difficulty.

For the smooth bound split the radical prime logs greedily so that both rad(U),rad(V)≤H^α, α=min((1+β)/2,max(2/3,β)), assigning full exponents as above. The graph girth argument combined with the fixed-k radical count gives O_{k,η}(H^{α+η}) rows. The density-one consequences hold verbatim with radical kernel size in place of ordinary kernel size. They are unconditional in the actual comparable moving grid and still do not forbid arbitrary private middle-height square owners or close the fixed positive shift problem.
