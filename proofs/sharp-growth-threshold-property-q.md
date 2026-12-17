# Sharp-order growth threshold for property Q

Let \(A=\{a_1<a_2<\cdots\}\) be a set of positive integers. Call \(A\) **admissible** if it misses a residue class modulo \(p^2\) for each prime \(p\). It has **property \(Q\)** if, for infinitely many positive integers \(n\), every \(n+a\) with \(a\in A,\ a<n\) is squarefree.

**The growth scale for forcing \(Q\) by admissibility is \(\exp(\Theta(\sqrt j))\).** More precisely:

1. For an absolute constant \(C>0\), every admissible \(A\) such that \(a_j\ge\exp(C\sqrt j)\) for infinitely many \(j\) has property \(Q\).
2. For an absolute constant \(c>0\), there is an admissible \(A\) consisting of squarefree integers, with \(a_j\ge\exp(c\sqrt j)\) for every sufficiently large \(j\), that fails property \(Q\).

These strengthen the sufficient scale \(\exp(Cj/\log j)\) and the counterexample scale \(\exp(c\sqrt{j/\log j})\) in [van Doorn and Tao, Theorems 4 and 6](https://arxiv.org/html/2512.01087v2#S1.SS2). This determines the order of the growth scale, not its best constant. It is about a varying translate \(n\) and does not settle either named fixed-shift squarefree-infinitude question in Erdős #1102.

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

Let \(A\) be the union over all levels. It is infinite (for instance, the levels are disjoint and nonempty), consists of squarefree integers, and is admissible because it avoids zero modulo every prime square. Its counting function is \(O(\log^2 t)\) for every sufficiently large \(t\): each level costs \(O(\log^2 x_k)\), those budgets form a geometric series up to the largest level with \(x_k/2\le t\), and there \(\log x_k\le\log(2t)\). This yields \(a_j\ge\exp(c\sqrt j)\) eventually.

If \(x_k\le n<x_{k+1}\) were good for \(Q\), then every representative from level \(k\) lies below \(n\). For each \(p\le 2\log x_k\), the representatives cover every nonzero residue modulo \(p^2\); consequently \(p^2\mid n\), or otherwise one representative would be \(-n\bmod p^2\). But the prime number theorem gives
\[
 \prod_{p\le 2\log x_k}p^2=x_k^{4+o(1)}>x_{k+1}>n.
\]
Thus there is no good \(n\) from \(x_1\) onward. This proves the claimed counterexample.
