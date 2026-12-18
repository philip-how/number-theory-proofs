# Quantitative transfer of squarefree shift patterns at superpolynomial heights

*AI-assisted proof note. Uses the explicit, independently kernel-checked squarefree short-interval theorem. All shifts are actual integers, but the shift sampling interval must grow.*

Write \(L_4(Y)=\log_2^{(4)}Y\) for the fourth iterated base-2 logarithm, and suppose \(Y\) is sufficiently large. There are absolute constants \(c,C>0\) with the following property. Uniformly for
\[
                  1\le B\le c\sqrt{L_4(Y)},\qquad
                  0\le V\le Y^B,
\]
the squarefree fraction in \((V,V+Y]\) differs from \(6/\pi^2\) by at most
\(C(B+1)/\sqrt{L_4(Y)}\). In particular the fraction tends to \(6/\pi^2\) even for increasing \(B=o(\sqrt{L_4(Y)})\), strictly beyond fixed polynomial heights.

Let \(\varepsilon=(B+1)/\sqrt{L_4(Y)}\). For any list of \(H\) integer offsets whose translated intervals are in the above height range and contain only positive integers, the total variation distance between the **whole squarefree Boolean pattern** of a uniform integer translate and the corresponding Haar pattern in \(\widehat{\mathbf Z}\) is
\[
                         O(H\varepsilon + Y^{-1/2}).
\]
The distance between the laws of the fraction of successful tests, measured in 1-Wasserstein distance, is \(O(\varepsilon+Y^{-1/2})\) with no restriction on \(H\). Thus the full pattern is asymptotically correct for \(H=o(1/\varepsilon)\), even when the offsets reach superpolynomial size. The aggregate form strengthens the [qualitative fixed-polynomial-height transfer](squarefree-shift-window-haar-transfer.md).

## Reading the quantitative checked theorem

The exact [Mathlib-only statement audited by Sutherland](https://raw.githubusercontent.com/AndrewVSutherland/alpoge-anon-claude/main/further/statements/SquarefreeShortIntervals.lean) bounds the error by \(Y/(b+1)\) on \(Y\le V\le Y^{a+1}\) once \(V\) exceeds a threshold \(N_0(a,b)\); [the replay and axiom checks are here](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html). If \(U=(a+1)(b+1)\), direct substitution in the displayed definitions gives
\[
                      N_0(a,b)\le {\rm tower}_4(C_0 U^2)
\]
with an absolute \(C_0\), where \({\rm tower}_0(x)=x\) and \({\rm tower}_{j+1}(x)=2^{{\rm tower}_j(x)}\). The outline of this inequality is useful: the inner degree parameter \(J\) is \(O(U)\), the polynomial coefficient input to \(\texttt{arithmeticInProof\_131}\) has logarithm \(O(J\log(2J))\), and the \(\texttt{abcStatementTower\_4}\) factor passed to it, at the parameter \(n=0\), is a triple tower with top input \(O((J+1)^2)\). The logarithm of the resulting coefficient power is at most this triple tower times \(O(J^2\log(2J))\). All additive terms and the remaining polynomial powers in the threshold are absorbed by increasing the absolute constant at the top of the triple tower for \(\log_2N_0\).

Take \(a+1=\lceil B\rceil\) and \(b+1\) comparable to \(\sqrt{L_4(Y)}/(C_1(B+1))\) using a sufficiently large absolute \(C_1\). The ceiling and floor are harmless with the stated range of \(B\). Then \(N_0(a,b)\le Y\), and the checked bound applies to every \(V\ge Y\). If \(V<Y\), subtract the two classical squarefree initial-interval counts with \(O(\sqrt Y)\) errors.

## Pattern coupling and a factorial consequence

Truncate the tests at primes \(p\le P=\lfloor c_0\log Y\rfloor\) with sufficiently small fixed \(c_0>0\). Their joint laws differ by at most \(O(Y^{-1/2})\) by CRT and the bound \(\prod_{p\le P}p^2\le Y^{1/2}\). For any one offset, the actual truncated test succeeds with probability \(\prod_{p\le P}(1-p^{-2})+O(Y^{-1/2})\). The full test is always contained in the truncated one, so their disagreement is \(O(\varepsilon+1/P+Y^{-1/2})=O(\varepsilon)\). The corresponding Haar disagreement is \(O(1/P)\). Couple truncated vectors by their common residue, taking each full-vector extension from the appropriate conditional law. Summing disagreement probabilities proves the whole-pattern claim; averaging them proves the fraction claim.

For a concrete application, fix a finite set of shifts \(s_1,\ldots,s_m\) such that the conditions \(c+s_i\) all squarefree have positive local product. Condition on these actual squarefree tests, for integer \(c\) sampled from a shift interval of length \(Y\). Suppose \(J\to\infty\), \(H=o(\sqrt{L_4(Y)}/(B+1))\), and the translated intervals for
\[
                  c+s_i,\qquad c+j!+s_i
                  \quad (1\le i\le m,\ J\le j<J+H)
\]
all satisfy the height hypothesis. If additionally \(H=o(J)\), then a fraction \(1-o(1)\) of the conditioned shifts have **every** listed factorial value squarefree. Indeed under Haar conditioning, all primes with \(p\le J/2\) are harmless on every row. For each tested row the remaining conditional failure probability is \(O_m(\sum_{p>J/2}p^{-2})=O_m(1/(J\log(2J)))\), since only a fixed number of residues was removed from each local uniform coordinate. Therefore the Haar union failure is \(o(1)\); total variation for the whole vector transfers this conclusion to integers. A fixed admissible example is \(s_1=-1,s_2=1\).

The admissibility condition concerns an Euler product for the fixed base tests, not of the growing factorial family. Increasing \(B\) to a small positive power of \(L_4(Y)\) gives such consecutive windows even at superpolynomial offset heights in \(Y\). It does not fix \(c\) independently of \(Y\).
