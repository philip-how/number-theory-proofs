# A counting refinement of the sharp growth threshold for property Q

Let \(A=\{a_1<a_2<\cdots\}\) be a set of positive integers. Call \(A\) **admissible** if it misses a residue class modulo \(p^2\) for each prime \(p\). It has **property \(Q\)** if, for infinitely many positive integers \(n\), every \(n+a\) with \(a\in A,\ a<n\) is squarefree.

**The growth scale for forcing \(Q\) by admissibility is \(\exp(\Theta(\sqrt j))\).** More precisely:

1. For an absolute constant \(C>0\), every admissible \(A\) such that \(a_j\ge\exp(C\sqrt j)\) for infinitely many \(j\) has property \(Q\).
2. For an absolute constant \(c>0\), there is an admissible \(A\) consisting of squarefree integers, with \(a_j\ge\exp(c\sqrt j)\) for every sufficiently large \(j\), that fails property \(Q\).

Both squarefree growth directions were already proved in this repository and [checked in Lean](../formal/SquarefreeThreshold/README.md). The arguments below give a uniform relative counting refinement, a power-free extension, and a version for offsets larger than the shift interval. The established threshold strengthens the sufficient scale \(\exp(Cj/\log j)\) and the counterexample scale \(\exp(c\sqrt{j/\log j})\) in [van Doorn and Tao, Theorems 4 and 6](https://arxiv.org/html/2512.01087v2#S1.SS2). This determines the order of the growth scale, not its best constant. It is about a varying translate \(n\) and does not settle either named fixed-shift squarefree-infinitude question in Erdős #1102.

## 1. A uniform squarefree-tuple count

Let \(H\to\infty\) and let \(B\) be a finite admissible set of integer offsets, of size \(J\le \varepsilon_0(\log H)^2\) for a sufficiently small absolute \(\varepsilon_0>0\). Write \(\nu(p)\) for the number of residues represented by \(B\) modulo \(p^2\), and
\[
 \mathfrak S(B)=\prod_p(1-\nu(p)/p^2).
\]
If an interval \(I\) of length \(H\) satisfies \(|n+b|\le 3H\) for \(n\in I,\ b\in B\), then uniformly in \(B\) and \(I\),
\[
 \#\{n\in I\cap\mathbb Z:\ |n+b|\text{ is nonzero squarefree for all }b\in B\}
    =(1+o(1)) H\mathfrak S(B).
 \tag{1}
\]
Only the large-square tail below uses the bound on \(|n+b|\). We prove (1) by counting all good small-prime residue classes, not by committing to a single class.

For \(p\le\sqrt{2J}\) admissibility gives \(1-\nu(p)/p^2\ge p^{-2}\), and for the remaining primes \(-\log(1-\nu(p)/p^2)\le 2J/p^2\). The elementary Chebyshev bound and \(\sum_{m>\sqrt{2J}}m^{-2}\ll J^{-1/2}\) show
\[
 \mathfrak S(B)\ge \exp(-C_0\sqrt J)                         \tag{2}
\]
with an absolute constant \(C_0\). The empty set case is immediate.

Write \(L=\log H\), \(y=L/16\), \(z=L^4\), \(D=H^{1/8}\), and \(M=\prod_{p\le y}p^2=H^{1/8+o(1)}\) by the prime number theorem. There are exactly \(M S_0\) good classes modulo \(M\), where \(S_0=\prod_{p\le y}(1-\nu(p)/p^2)\). For \(y<p\le z\) let \(\lambda=\sum\nu(p)/p^2\) and \(S_1=\prod(1-\nu(p)/p^2)\) over this middle range. In the stated range for \(J\), we have
\[
 \lambda\ll\varepsilon_0 L/\log L,\qquad
 \nu(p)/p^2\le1/2,\qquad S_1\ge e^{-2\lambda}.
\]
The first inequality uses \(\sum_{p>y}p^{-2}\ll 1/(y\log y)\); the second holds for small enough \(\varepsilon_0\).

Apply the two Bonferroni bounds with consecutive truncation levels \(K,K+1\), where \(K=\lceil10(\lambda+\log L)\rceil\). The lower and upper main-term sums differ from \(S_1\) by at most \(\lambda^r/r!\) at the corresponding first omitted order \(r\), because the \(r\)-th elementary symmetric sum of \(\nu(p)/p^2\) is bounded by \(\lambda^r/r!\). This is \(o(S_1)\) uniformly, using \(r\ge 10(\lambda+\log L)\) and \(r!\ge(r/e)^r\). For any selected set of middle primes the CRT count uses \(M S_0\prod_p\nu(p)\) residues over modulus \(M\prod_p p^2\). Summing the errors \(O(1)\) per residue over both truncations costs at most
\[
 E \ll M(1+zJ)^{K+2}= H^{\,1/8+O(\varepsilon_0)+o(1)}.
 \tag{3}
\]
This yields \(H S_0S_1(1+o(1))+O(E)\) survivors through \(z\).

For a fixed additional prime \(z<p\le D\), the upper Bonferroni count of these survivors that fail the \(p\)-condition has main term \(H S_0 S_1(1+o(1))\,\nu(p)/p^2\) and error \(O(JE)\). Insert the \(\nu(p)\) possible additional classes into the CRT before counting; the existing truncation and relative main-term error are unchanged. Summing gives at most
\[
 H S_0S_1\,O(J/z)+O(DJE).
\]
Both errors are \(o(H\mathfrak S(B))\): the first since \(J/z\to0\) and \(\mathfrak S(B)=S_0S_1(1+O(J/z))\), and the second by (2) and (3) with \(\varepsilon_0\) small. This conditional estimate for the medium-to-large primes matters: an unconditioned count could exceed the entire population of survivors.

Finally, excluding zero separately at a cost at most \(J\), the number of pairs \(n,b\) with a square divisor \(p^2\) for \(p>D\) is bounded by
\[
 O(J(H/D+\sqrt H)).
\]
Indeed \(p\le\sqrt{3H}\), and each progression costs \(O(H/p^2+1)\). This is \(o(H\mathfrak S(B))\) again by (2) and sufficiently small \(\varepsilon_0\). This proves (1).

For the sufficient growth claim, take \(x=a_j\), let \(I=[x/2,x)\) of length \(H=x/2\), and take \(B=\{a_i:i\le j\}\). Here \(0<n+b<2x=4H\); replacing \(3H\) by \(4H\) changes nothing in the proof. The growth assumption gives \(J=j\le\varepsilon_0(\log H)^2\) once \(C\) is large and \(j\) is sufficiently large. Every resulting good \(n\) works for all \(a\in A\) with \(a<n\), since \(n<x\). These \(n\) tend to infinity along the specified indices \(j\).

## 2. A matching deterministic counterexample

Choose a sufficiently large integer \(x_1\) and set \(x_{k+1}=x_k^2\). At level \(x=x_k\) put \(y=2\log x\). We build \(O(\log^2 x)\) squarefree integers in \([x/2,x)\) which collectively represent every nonzero residue modulo \(p^2\) for every prime \(p\le y\).

Partition these primes into a bounded number of groups, each with \(M_G=\prod_{p\in G}p^2\le x^{1/4}\). A greedy packing works: \(2\sum_{p\le y}\log p=O(\log x)\), and each individual \(2\log p=O(\log\log x)\), so every completed group except the last uses \((1/4-o(1))\log x\) of its log budget. For a nonempty group take \(T=\max_{p\in G}(p^2-1)=O(\log^2 x)\) and the \(T\) CRT rows prescribing
\[
 b_t\equiv 1+(t\bmod(p^2-1))\pmod{p^2}
       \quad(p\in G,\ 0\le t<T).
\]
This covers the nonzero residues for every prime of the group, with no zero residue. The class \(b_t\bmod M_G\) need not be a reduced class, but it is safe from \(p^2\) for \(p\mid M_G\).

Each row admits a squarefree representative in \([x/2,x)\). Indeed, expanding the squarefree indicator by the Möbius formula, only \(d\) coprime to \(M_G\) contribute to the terms imposing \(d^2\mid n\). The CRT gives one residue class modulo \(M_Gd^2\) and hence the count is
\[
 \frac{x/2}{M_G}\prod_{p\nmid M_G}(1-p^{-2})+O(\sqrt x),
\]
uniformly in the prescribed row (the tail of the Möbius series is absorbed in the error). Since \(M_G\le x^{1/4}\), the main term is \(\gg x^{3/4}\). Choose one representative per row, discarding duplicates if any. The union still covers every desired residue.

Let \(A\) be the union over all levels. It is infinite (for instance, the levels are disjoint and nonempty), consists of squarefree integers, and is admissible because it avoids zero modulo every prime square. Its counting function is \(O(\log^2 t)\) for every sufficiently large \(t\): each level costs \(O(\log^2 x_k)\), those budgets form a geometric series up to the largest level with \(x_k/2\le t\), and there \(\log x_k\le\log(2t)\). The group containing the largest prime at each level contributes at least \(p^2-1\gg\log^2 x_k\) distinct representatives. Including the preceding completed level also shows a corresponding lower bound for the counting function between levels. Hence the constructed sequence actually satisfies \(a_j=\exp(\Theta(\sqrt j))\).

If \(x_k\le n<x_{k+1}\) were good for \(Q\), then every representative from level \(k\) lies below \(n\). For each \(p\le 2\log x_k\), the representatives cover every nonzero residue modulo \(p^2\); consequently \(p^2\mid n\), or otherwise one representative would be \(-n\bmod p^2\). But the prime number theorem gives
\[
 \prod_{p\le 2\log x_k}p^2=x_k^{4+o(1)}>x_{k+1}>n.
\]
Thus there is no good \(n\) from \(x_1\) onward. This proves the claimed counterexample.

## 3. Power-free extension

For each fixed integer \(\ell\ge2\), call a set admissible at level \(\ell\) if it misses some class modulo every \(p^\ell\), and define property \(Q_\ell\) using \(\ell\)-free integers in place of squarefree integers. The sharp growth scale for \(Q_\ell\) is \(\exp(\Theta_\ell(j^{1/\ell}))\), with distinct constants for sufficiency and obstruction. The uniform count (1) also holds with
\[
 J\le c_\ell(\log H)^\ell,\qquad
 \mathfrak S_\ell(B)=\prod_p(1-\nu_\ell(p)/p^\ell).
\]
Here is the dependence on \(\ell\) in the proof. The product is at least \(\exp(-C_\ell J^{1/\ell})\): split at \((2J)^{1/\ell}\), using the local lower bound \(p^{-\ell}\) before the split and \(2J\sum_{m>(2J)^{1/\ell}}m^{-\ell}\) after it. Take \(y=(\log H)/(8\ell)\), so the initial CRT modulus is still \(H^{1/8+o(1)}\). For \(p>y\) the local losses are at most \(1/2\) for sufficiently small \(c_\ell\), and the middle mass is
\(\ll_\ell J/(y^{\ell-1}\log y)\ll_\ell c_\ell(\log H)/\log\log H\).
Use \(z=(\log H)^{\ell+2}\) and the same Bonferroni argument. The CRT error exponent is \(1/8+O_\ell(c_\ell)+o(1)\); the final losses are \(O_\ell(J(H/D^{\ell-1}+H^{1/\ell}))\). All are negligible relative to the singular series for sufficiently small \(c_\ell\).

For the counterexample, replace the powers \(p^2\) by \(p^\ell\) in the grouped CRT construction, and the Möbius sum by its \(\ell\)-free version with \(d\le x^{1/\ell}\). It is enough to keep the very same \(p\le2\log x\) cutoff and \(x^{1/4}\) group limit. Now there are \(O_\ell(\log^\ell x)\) slots per stage, at least a constant times \(\log^\ell x\) representatives in the group of the largest prime, and the forcing modulus is \(x^{2\ell+o(1)}\). This proves the matching obstruction, with \(a_j=\exp(\Theta_\ell(j^{1/\ell}))\).

## 4. Longer offsets in the squarefree count

The squarefree count (1) in fact holds when \(|n+b|\le H^5\), for a sufficiently small absolute \(\varepsilon_0\). Only the final large-square tail changes. We give the input explicitly because a short-interval count of all squarefree integers alone would not imply the large-divisor estimate needed here.

In the proof of [Pandey, Theorem 1.1, §2.1 and equation (5)](https://arxiv.org/html/2401.13981v2#S2.SS1), there is a fixed \(\eta>0\), which may be taken sufficiently small, such that an interval starting at \(X\) of length \(L_X\asymp X^{1/5-\eta}\) meets square multiples for only \(O(L_X X^{-\eta})\) distinct denominators \(d\gg X^{1/5-3\eta}\) (the dyadic sum costs a logarithm, absorbed by the slack in the proof). Their squares exceed \(L_X\) after decreasing \(\eta\) if necessary, so the same count bounds the number of affected integers, up to endpoint constants.

For a translated interval with starting magnitude \(X\gg H\) and upper magnitude at most \(H^5\), cover it by \(O(H/L+1)\) short intervals, where \(L\asymp X^{1/5-\eta}\le H\); all the starting magnitudes are comparable to \(X\). At denominators above a sufficiently large fixed multiple of \(X^{1/5-3\eta}\), the preceding estimate loses \(O(HX^{-\eta})\). Smaller denominators above \(D=H^{1/8}\) lose at most \(O(H/D+X^{1/5-3\eta})\) by the trivial progression count over the entire length \(H\). Both losses are \(O(H^{1-\delta})\) for an absolute \(\delta>0\). For starting magnitudes \(O(H)\) the elementary endpoint argument works, also for intervals meeting zero or reflected through zero. Sum this power-saving bound over the \(J\) offsets and use (2). This completes the longer-offset version.

In particular, if an admissible sequence satisfies \(a_j\ge\exp(C\sqrt j)\) and \(a_{j+1}-a_j\ge 2 a_j^{1/5}\), for all sufficiently large \(j\) with sufficiently large \(C\), there is a good translate strictly between \(a_j\) and \(a_{j+1}\) for every such \(j\). Use an interval just above \(a_j\) of length \(H=\lceil(3a_j)^{1/5}\rceil\) and \(B=\{a_1,\ldots,a_j\}\); for all large \(a_j\) this interval fits inside the gap and \(n+b\le H^5\). The same count supplies, for every sufficiently large \(N\), shifts \(c\ll (N!)^{1/5}\) for which \(c\) and all \(|n!\pm c|\), \(2\le n\le N\), are nonzero and squarefree. Use \(B=\{0\}\cup\{\pm n!:2\le n\le N\}\) and \(H=\lceil(3N!)^{1/5}\rceil\). This set is admissible: modulo \(4\) its residues are even; modulo \(9\) they lie in \(\{0,2,3,6,7\}\); for \(p\ge5\) there are at most \(4p-1<p^2\) possible residues, since \(n!\equiv0\pmod{p^2}\) for \(n\ge2p\). The number of offsets is negligible compared with \((\log H)^2\). These finite prefixes allow the shift to depend on \(N\).
