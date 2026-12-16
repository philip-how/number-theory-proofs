# Factorial residues modulo prime powers and moving-shift square contacts

*AI-assisted proof note, December 2026. No priority claim.*

For a prime \(p\) and an integer \(j\ge2\), the unit residues \(0!,1!,\ldots,(p-1)!\) modulo \(p^j\) take at least
\[
 \gg_j (p/\log p)^{j/(j+1)}
\]
distinct values. The proof also works on any interval of indices below \(p\): if there are \(E\) primes \(q\) for which both \(q-1\) and \(q\) lie in the interval, the bound is \(\gg_j E^{j/(j+1)}\). This is a statement modulo \(p^j\), not a lower bound of this size modulo \(p\).

## Prime ratios give a high-girth graph

Take two copies of the factorial residue set and place an edge from the left residue of \((q-1)!\) to the right residue of \(q!\) for each such prime \(q\). The ratio from left to right is \(q\bmod p^j\), so distinct primes give distinct edges. A simple cycle of length \(2h\le2j\) would say that the product of the odd-numbered edge ratios equals the product of the even-numbered ones modulo \(p^j\). Both products are positive integers below \(p^h\le p^j\). Equality modulo \(p^j\) is therefore equality over the integers, impossible by unique factorization and the distinct edge labels.

If the graph has \(v\) total vertices, deleting vertices of degree below \(E/(2v)\) leaves a nonempty subgraph of minimum degree at least \(E/(2v)\). From any vertex in that subgraph, nonbacktracking paths through depth \(j\) have distinct endpoints at each depth, as two distinct paths ending together would give a cycle of length at most \(2j\). Thus \(v\ge (E/(2v)-1)^j\) when \(E/(2v)>1\), giving \(E\ll_j v^{1+1/j}\); the complementary case is immediate. Apply the prime number theorem to the full interval for the stated bound.

## Actual square contacts on a block, averaging over squarefree shifts

For \(2N<p\le3N\), let \(R_p\) count distinct residues of \(n!\bmod p^2\) with \(N\le n\le2N\). The graph with prime labels \(N<q\le2N\) gives \(R_p\gg(N/\log N)^{2/3}\) uniformly in \(p\). Set
\[
 \alpha_N=\sum_{2N<p\le3N}\frac{R_p}{p^2-1},\qquad
 N^{-1/3}(\log N)^{-5/3}\ll\alpha_N\ll(\log N)^{-1}.
\]
The lower estimate follows from the graph and the prime number theorem, the upper estimate from \(R_p\le N+1\). Among squarefree \(c\le X\), let \(H\) be the proportion with at least one actual contact \(p^2\mid n!+c\) in these ranges. As \(N\to\infty\), uniformly for \(X\ge N^{4+\varepsilon}\) with fixed \(\varepsilon>0\),
\[
 H=(1+o(1))\alpha_N.
\]

For one prime \(p\), the target residues for \(c\) are units. Möbius inversion of the squarefree indicator and the Chinese remainder theorem count the contacts
\[
 \frac{X}{\zeta(2)}\frac{R_p}{p^2-1}+O(R_p\sqrt X).
\]
Indeed only Möbius divisors coprime to \(p\) are possible, the CRT floor error is \(O(R_p)\) per divisor up to \(\sqrt X\), and extending the main-term series beyond \(\sqrt X\) costs less than this. For a pair of distinct primes, the upper bound counting even nonsquarefree shifts is \(R_pR_{p'}(X/(p^2p'^2)+1)\). Put \(S=\sum_pR_p\asymp N^2\alpha_N\), use the first two Bonferroni bounds, and divide by \(X/\zeta(2)+O(\sqrt X)\). The error is \(O(\alpha_N^2+S/\sqrt X+S^2/X)\), which is \(o(\alpha_N)\) in the stated range.

For each fixed \(N\), the limiting proportion as \(X\to\infty\) is exactly \(1-\prod_{2N<p\le3N}(1-R_p/(p^2-1))\). This uses independence of the finitely many squarefree-admissible residues modulo the different \(p^2\), by CRT and the same inversion.

## A growing block mostly inherits squarefreeness from the shift

For \(c\le X\) and \(N\le n\le M\), any prime \(p\le n/2\) already has \(p^2\mid n!\); at that prime \(c\) and \(n!+c\) have exactly the same square obstruction. The other primes can create a disagreement on row \(n\) for at most
\[
 O\!\left(\frac{X}{n\log n}+\sqrt{M!+X}\right)
\]
shifts. For each \(p>n/2\) the congruences for \(c\) and \(n!+c\) each occupy at most one class modulo \(p^2\), and \(p\le\sqrt{M!+X}\) suffices. Summing the \(X/p^2+1\) bounds gives the estimate by the standard prime counting upper bound. Sum over \(n\) to see that **all** rows agree with \(c\) for all but
\[
 O\!\left(X\left(\log\frac{\log M}{\log N}+\frac1{N\log N}\right)+M\sqrt{M!+X}\right)
\]
shifts (with \(2\le N\le M\)). In particular, when \(N\to\infty,\ \log M\sim\log N,\ M!\le X^{2-\delta}\) for fixed \(\delta>0\), the fractions of shifts giving all squarefree rows and no squarefree rows tend to \(6/\pi^2\) and \(1-6/\pi^2\), respectively.

These are moving-shift averages. The graph bound does not prove divergence of the full residue-weight sum over the primes, and none of these statements determines infinitely many squarefree values for a single fixed shift. For \(p\le n<2p\), the extra congruences involve only shifts divisible by \(p\), so that window alone does not supply unbounded prime witnesses to a fixed nonzero shift.


## Extension using the short-interval squarefree theorem

Put \(\theta_0=1/5-2/90935\). For any fixed \(1\le\kappa<1/\theta_0\), allow the \(X\) shifts to run through \((C_0,C_0+X]\), where \(C_0\ge0\) and \(C_0+M!\le X^\kappa\). Then the all-row disagreement bound improves to
\[
 O_\kappa\!\left(X\left(\log\frac{\log M}{\log N}+\frac1{N\log N}\right)
                   +M X^{1-\eta_\kappa}\right)
\]
for some \(\eta_\kappa>0\). This replaces the elementary factorial-size threshold near \(X^2\) by any fixed power below \(X^{5.0005499\ldots}\).

Indeed, choose a fixed \(\theta=\theta_0+\varepsilon\), \(0<\varepsilon\le1/90935\), with \(\kappa\theta<1\). [Pandey's explicit short-interval estimate](https://arxiv.org/abs/2608.06682) gives a power-saving squarefree count at length \(y^\theta\) starting at \(y\). Uniformly for \(0\le y\le X^\kappa\), the squarefree count in \((y,y+X]\) is \(X/\zeta(2)+O_\kappa(X^{1-\eta})\) for some \(\eta>0\). If \(y\le X\), use the ordinary squarefree count with square-root error. Otherwise tile by successive half-open intervals of length \(z^\theta\), with starting points \(z\ge y>X\); the total power-saving error is \(O(X^{1-\varepsilon/10^{25}})\). The switch to half-open endpoints costs \(O(X^{1-\theta})\), and the final remainder is \(O(X^{\kappa\theta})\).

On row \(n\), the small-prime squarefree tests \(p\le n/2\) for \(c\) and \(n!+c\) are the same. Their common passing count is \(T_n=X\prod_{p\le n/2}(1-p^{-2})+O(\prod_{p\le n/2}p^2)\), exactly by periodic counting. The last error is \(e^{O(n)}=X^{o(1)}\) uniformly here since \(M=O_\kappa(\log X/\log\log X)\). Each of the two true squarefree sets is contained in the passing set, so their symmetric difference has size at most \(2T_n\) minus the sum of the two true squarefree counts. The Euler-product tail through \(n/2\) is \(O(1/(n\log n))\); use the uniform interval counts at \(C_0\) and \(C_0+n!\) and sum over the rows.

For example take \(C_0=0\), \(M=\lfloor\kappa'\log X/\log\log X\rfloor\) for \(1\le\kappa'<\kappa\), and \(N=\lfloor M\exp(-\sqrt{\log M})\rfloor\). Then almost every shift agrees with each row, the all-squarefree fraction tends to \(6/\pi^2\), and the no-squarefree fraction tends to \(1-6/\pi^2\). This remains an average over changing shifts.
