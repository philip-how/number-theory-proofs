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


## Sharper logarithmic factor from concentrated divisors

The entropy bound can be improved for every fixed \(e\ge2\) to
\[
 |A_e(p)|\gg_e
 \frac{p^{e/(e+1)}}{(\log p)^{(e-1)\log e/(e+1)}
                        (\log\log p)^{5(e-1)/(2(e+1))}}.
 \tag{*}
\]
For \(e=2\) the logarithmic exponent drops from \(\tfrac23\log2\) to \(\tfrac13\log2\), up to the smaller \((\log\log p)^{5/6}\) loss. This also holds for initial segments of length \(N<p\) with \(p\) replaced by \(N\) in the bound, and for any interval of labels of length \(L\ge cB\) with fixed \(c>0\) and maximum label \(B<p\), replacing the numerator by \(L^{e/(e+1)}\) and the logarithms by those of \(B\). Adjust the constants for bounded \(B\). The exponent on the main power is unchanged, and this is a lower bound on the distinct residue count, not exclusion of a prescribed square-modulus residue.

Here is the new bound on the entropy of factorizations with fixed product \(P\). Let \(\Delta(v)\) be the Erdős–Hooley function counting the maximum number of divisors of \(v\) in a multiplicative interval of ratio \(\mathrm e\). The mean bound of [de la Bretèche and Tenenbaum, Theorem 1, arXiv:2309.03958v14](https://arxiv.org/abs/2309.03958v14) is
\[
 \sum_{v\le x}\Delta(v)\ll x(\log\log x)^{5/2}.
\]
For any reference good walk with labels \(a_1,\ldots,a_e\le B\), set
\[
 W=\log(B^e/P)=\sum_{i=1}^e\log(B/a_i)\ge0 .
\]
Every alternative ordered factorization \(P=b_1\cdots b_e\), \(1\le b_j\le B\), can be represented by an allocation matrix of integers \(d_{ij}\), with row products \(a_i\) and column products \(b_j\): at each prime allocate occurrences from the reference rows to the required column exponents (in any fixed deterministic order). For the first \(e-1\) rows there are at most
\(\prod_{i<e} d_e(a_i)\le e^{\sum_{i<e}\Omega(a_i)}\) allocations. Once these rows are fixed put \(C_j=\prod_{i<e}d_{ij}\). The last row entries divide \(a_e\) and must satisfy
\[
 P/B^{e-1}\le C_jd_{ej}\le B
\]
because each \(b_j=P/\prod_{k\ne j}b_k\). This is a multiplicative interval of logarithmic length \(W\) for each unknown \(d_{ej}\). Thus each of the first \(e-1\) last-row entries has at most \((2+\lceil W\rceil)\Delta(a_e)\) choices, and the final entry is forced by the last row product. There are at most
\[
 e^{\sum_{i<e}\Omega(a_i)}
        \big[(2+\lceil W\rceil)\Delta(a_e)\big]^{e-1}
 \tag{3}
\]
possible factorizations. The estimate holds for **every** reference good walk at these endpoints, even when distinct matrices give the same factorization; overcounting is harmless.

Use the stationary edge walk of the main proof. Conditioning on its endpoints and on absence of the distinguished edge determines the ordinary product \(P<B^e+1\le p^e\) uniquely modulo \(p^e\). Every candidate label sequence is counted by (3), so the conditional entropy is bounded by the logarithm of (3) for *each* reference in its actual conditional support. We may then average this bound over the reference walk itself. Every edge position has uniform marginal distribution; the distinguished edge has \(\Omega=0\) and contributes zero to \(W\), and can be assigned \(\Delta=1\) for averaging. On genuine labels \(j\) in the proportional interval ending at \(B\), elementary floor counts and Mertens give the uniform mean
\[
 \mathbb E\Omega(j)\le\log\log B+O_c(1).
\]
The mean of \(\log(B/j)\) on that interval is \(O_c(1)\), since its sum over the full initial segment \(j\le B\) is \(O(B)\) by Stirling. Hence Jensen's inequality gives \(O_{e,c}(1)\) for the expected logarithm of \(2+\lceil W\rceil\) on good walks (extend \(W\) by zero on the bad event). The cited divisor concentration bound and Jensen give
\[
 \mathbb E\big[\mathbf1_{\rm good}\log\Delta(a_e)\big]
 \le \mathbb E\log\Delta(a_e)
 \le (5/2)\log\log\log B+O_c(1).
\]
Thus (3) contributes at most
\[
 (e-1)\log e\,\log\log B
     +\tfrac52(e-1)\log\log\log B+O_{e,c}(1)
\]
to the entropy.

The walk entropy is at least \(e\log E-(e-1)\log m\) for \(E=L+1\) edges including the closing edge and \(m\) vertices. Providing endpoints costs \(2\log m\), the distinguished-use flag costs \(\log2\), and the bad event has probability at most \(e/E\) and conditional entropy at most \(e\log E\). Combining and exponentiating gives (*) and the stated interval forms. The same counting proof works with any fixed number of steps \(t\) in place of \(e\) whenever the edge labels have \(B^t\) strictly below the modulus and the factorial residues along the interval are units.

This is an entropy refinement using divisor concentration; it still does not make the reciprocal-square local image proportion diverge or prove anything about the first contact at a fixed target. 
