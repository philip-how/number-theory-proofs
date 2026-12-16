# Factorial images modulo prime powers and profinite square contacts

*AI-assisted proof note, 16 December 2026. The metric and topological statements below are on profinite shifts, not on fixed ordinary integers.*

For an odd prime \(p\) and \(e\ge2\), write
\[
 V_e(p)=\{n!\bmod p^e:1\le n<p\}.
\]
Then
\[
 |V_e(p)|\ge \tfrac14\,\pi(p-1)^{e/(e+1)}.
\]
In particular \(|V_2(p)|\gg(p/\log p)^{2/3}\) pointwise. The same argument works on any interval of rows, with the count of prime steps contained in the interval in place of \(\pi(p-1)\); a fixed proportional interval inside \([1,p-1]\) preserves the asymptotic order.

## A high-girth graph

Make a bipartite graph with two copies of \(V_e(p)\). For every prime \(q<p\), put an edge from \((q-1)!\) on the left to \(q!\) on the right, labelled \(q\). These edges are distinct: their endpoint ratios recover the labels in \((\mathbb Z/p^e\mathbb Z)^\times\). An alternating cycle of length \(2j\le2e\) would give equality modulo \(p^e\) between the products of the \(j\) alternating labels. Both products are positive and below \(p^j\le p^e\), so they are equal as integers, contrary to unique factorization and distinctness of the edge labels. Thus the graph has no cycles of lengths \(4,6,\ldots,2e\).

If \(v=|V_e(p)|\) and \(E=\pi(p-1)\), delete vertices of degree strictly below \(E/(2v)\) until none remain. A nonempty subgraph remains since otherwise the total removed edge count would be strictly below \(E\). If \(E/(2v)\ge2\), a nonbacktracking breadth-first tree through radius \(e\) has at least \((E/(2v)-1)^e\) distinct vertices by the girth. This gives \(2v\ge(E/(4v))^e\), which yields the asserted lower bound. The case \(E/(2v)<2\) is immediate.

A variant uses the joint label \((n!\bmod p,H_n^{(1)},\ldots,H_n^{(e-1)})\), with \(H_n^{(i)}=\sum_{a\le n}a^{-i}\bmod p\) and fixed \(e<p\). Use all steps \(2\le q<p\) and recover each label from the factorial coordinate. A cycle of length \(2j\le2e\) would equate the products of the two lists of \(j\) reciprocals and their first \(j-1\) power sums; Newton's identities then equate the lists as multisets. This again contradicts the distinct labels, giving \(\gg_e p^{e/(e+1)}\) joint labels. In particular the tame factorial–harmonic pair has \(\gg p^{2/3}\) distinct labels pointwise.

## An exact metric dichotomy

Put independent normalized Haar probability on each \(c_p\in\mathbb Z_p\setminus p^2\mathbb Z_p\), and call \(p\) a square contact at row \(n\) if \(c_p+n!\in p^2\mathbb Z_p\). The following criterion is exact:
\[
 \text{almost surely infinitely many rows have a square contact}
 \quad\Longleftrightarrow\quad
 \sum_p\frac{|V_2(p)|+|V_1(p)|}{p^2-1}=\infty .
\]
For \(1\le n<p\), the forbidden residues \(c_p\equiv-n!\bmod p^2\) form \(|V_2(p)|\) unit classes. For \(p\le n<2p\), write \(n=p+a\), \(0\le a<p\). Then \((p+a)!/p\equiv-a!\bmod p\) by Wilson's theorem, giving \(|V_1(p)|\) distinct nonzero multiples of \(p\) modulo \(p^2\). Including \(a=0\) does not change the set. For \(n\ge2p\), \(p^2\mid n!\) and \(c_p\) is outside that residue class. The displayed sum is consequently the sum of the probabilities of independent prime-coordinate events. Borel–Cantelli gives the dichotomy in the number of contact primes; the contact rows are unbounded when there are infinitely many such primes, since for every finite initial row set the total remaining probability is summable. In the all-unit product model the corresponding criterion is just \(\sum_p |V_2(p)|/(p^2-p)\). The prime 2 makes no difference to convergence.

If the series converges, the probability of **no** contacts at any row is positive: the independent survival product is positive, since no individual prime coordinate covers its full allowed space. If it diverges, then almost surely there are infinitely many rows with exactly one squared prime, and that prime occurs at valuation exactly two. In fact cubic contacts across \(n,p\) are summable by \(n<2p\) and a probability \(O(p^{-3})\); the probability of two distinct squared primes in one row is \(O((\sum_{p>n/2}p^{-2})^2)\), also summable. For each fixed \(\epsilon>0\) almost surely every sufficiently late square witness \(p\) satisfies \(p\le n(\log\log n)^{1+\epsilon}\): the sum of larger-prime probabilities over \(n\) converges by the prime number theorem. The expected number of rows with a contact through \(X\) is \(O(\log\log X)\), from \(\sum_{p>n/2} p^{-2}\ll1/(n\log n)\). Markov and Borel–Cantelli along a sequence with \(\log\log X\) doubling show an almost-sure count \(O_\epsilon((\log\log X)^{1+\epsilon})\) for each \(\epsilon>0\), whether or not the series diverges.

The graph lower bound does not decide this series: the exponent \(2/3\) is too small to force divergence. An average lower bound close to \(p/\log\log p\) on sufficiently many primes would be enough. Nor would the divergence alone select any ordinary integer \(c\).

## The topology gives a different notion of genericity

In the product topology on the same allowed space, a residual set of shifts has infinitely many distinct exact valuation-\(e\) contacts at **each** fixed row \(n\), for every integer \(e\ge2\). Indeed given any finite-coordinate cylinder, choose an unused prime \(p>n\) beyond any prescribed size and prescribe \(c_p\equiv-n!+p^e\bmod p^{e+1}\). This is an allowed unit coordinate and specifies an open subcylinder. For each \(n,e\) and prime bound the union over such \(p\) is open dense; Baire's theorem applies to their countable intersection. Thus topological genericity and Haar genericity cannot be interchanged here. In particular neither is a recurrence theorem for a fixed positive squarefree integer shift.
