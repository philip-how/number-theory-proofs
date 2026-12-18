# Distinct factorial residues modulo prime powers

For a prime \(p\) and a fixed integer \(e\ge2\), set
\[
 A_e(p)=\{n!\bmod p^e:0\le n<p\},\qquad m=|A_e(p)|.
\]
Then
\[
 m\gg_e \frac{p^{\,e/(e+1)}}{(\log(2p))^{e\log e/(e+1)}} .
\]
In particular the first \(p\) factorials take at least a constant times \(p^{2/3}/(\log p)^{(2/3)\log2}\) different unit values modulo \(p^2\). The modulus \(p^e\), not just a longer list of factorials modulo \(p\), is essential. Compare [Hu's incidence argument for modulus \(p\)](https://arxiv.org/abs/2608.01781), which concerns a different regime.

## A labeled walk and the recovery of integer products

Make a directed multigraph on the actual residues \(v_n=n!\bmod p^e\). Include one edge \(v_{j-1}\to v_j\) labeled \(j\) for each \(1\le j<p\). The labels are distinct, and every edge multiplies its initial residue by its label in \((\mathbf Z/p^e)^\times\). Add a distinguished closing edge \(v_{p-1}\to v_0\), so in- and out-degrees at every vertex agree. An edge is considered distinct by its label or distinguished status even if its endpoints coincide with another edge's.

Fix a pair of endpoints of an \(e\)-edge walk that avoids the distinguished edge. The quotient of those endpoints modulo \(p^e\) determines the *ordinary positive integer* product \(P\) of its labels, since \(P\le(p-1)^e<p^e\). There are at most \(e^{\Omega(P)}\) ordered integer factorizations of \(P\) into \(e\) factors: distinguish the \(\Omega(P)\) prime occurrences and assign each to one of the \(e\) slots. A label sequence determines the graph walk. Thus at most \(e^{\Omega(P)}\) such walks have the given endpoints.

## Counting walks by entropy

There are \(p\) edges including the distinguished one. Start at a vertex with probability its out-degree divided by \(p\), and at each step choose an outgoing edge uniformly. The starting law is stationary by balance of degrees, so the marginal distribution of the selected edge at every step is uniform over the \(p\) edges. Write \(\pi(v)=d(v)/p\) and use natural logarithms. The entropy of the \(e\)-edge walk, including the initial vertex, is
\[
 H(\pi)+e\sum_v\pi(v)\log d(v)
  =e\log p-(e-1)H(\pi)
  \ge e\log p-(e-1)\log m.
\]
Reveal the two endpoints and whether the distinguished edge occurred; this costs at most \(2\log m+\log2\) entropy. The probability of any occurrence of the distinguished edge is at most \(e/p\); on that event the conditional entropy is at most \(e\log p\), using the number of possible edge sequences. On the complementary event use the fixed-endpoint bound above. Its probability-weighted entropy contribution is at most
\[
 (\log e)\,\mathbf E\left[\sum_{\text{steps}}\Omega(\text{label})\right]
   =\frac{e\log e}{p}\sum_{j<p}\Omega(j)
   \le e\log e\,(\log\log p+O(1)).
\]
The distinguished edge is assigned zero in the expectation. The last estimate is the elementary divisor average \(\sum_{j<p}\Omega(j)\le p\sum_{q^a<p}q^{-a}\), using Mertens for the first powers and convergence for the higher powers. Thus
\[
 (e+1)\log m\ge
 e\log p-e\log e\,(\log\log p+O(1))-\log2-e^2\log p/p,
\]
which proves the claim.

The argument also works on any interval of factorial indices below \(p\). Replace \(p\) in the graph count by the number of edges including the closing edge; the maximum label is still less than \(p\). For an interval of length \(L\ge p^\delta\) with fixed \(\delta>0\), the mean of \(\Omega\) over its edge labels is at most \(\log\log p+O_\delta(1)\): prime powers at most \(L\) are counted by multiples, and prime factors above \(L\) contribute only \(O_\delta(1)\) per label. Prime powers \(q^a>L\) with \(q\le L\), \(a\ge2\), contribute \(O_\delta(1)\) to the mean by counting multiples. Indeed their reciprocal sum is bounded, and their number up to \(p\) is \(O_\delta(L)\): split at \(q=\sqrt L\), counting \(O(\log p)\) powers per smaller prime and \(O_\delta(1)\) per larger one. Thus the conclusion on that interval is \(\gg_{e,\delta}L^{e/(e+1)}/(\log p)^{e\log e/(e+1)}\).

## Limited implication for factorial translates

Each of these distinct residue classes modulo \(p^2\) gives a class of shifts \(c\) for which \(p^2\mid n!+c\) at some \(n<p\). This increases the proven local image size beyond the direct projection to modulus \(p\). It still does not supply a divergent sum of local proportions over primes, and it does not force a square divisor in any fixed positive translate or prove squarefree infinitude.
