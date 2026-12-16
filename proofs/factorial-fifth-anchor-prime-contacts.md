# Factorial prime contacts at fifths

*AI-assisted proof note, December 2026. No priority claim.*

For \(p=5m+1\), use the order-five Jacobi sum \(J\) defined below, and write its quadratic trace as
\[
 L=J+\bar J=(x+z\sqrt5)/2 .
\]
At the lower fifth anchors \(m,2m\), its two quadratic-trace embeddings yield exact distinct tame tests. They give three results about **actual prime divisibility**, and therefore about actual square contacts:

- Neither \(m!\) nor \((2m)!\) can be a sign simultaneously modulo the same sufficiently large \(p\). More generally lower targets \(a,b\) at the two anchors are incompatible if \(a=\pm b^3\), and the same test applies to transferred targets at nearby rows.
- With arbitrary independently chosen offsets \(|s_1|,|s_2|\le S\) at the two lower anchors, and any fixed finite menu of nonzero constant integer shifts, the number of shared-prime contacts in \(X<p\le2X\) is
  \[
     O_\varepsilon\!\left(X^{1/2+\varepsilon}
          (S+1)^2\left(1+\frac{S\log(2+S)}{\log X}\right)\right).
  \]
  The implicit constant can depend on the menu. This saves a power for \(S\le X^{1/6-\eta}\), \(\eta>0\).
- The small-coordinate sector \(\min(|x|,|z|)\le X^\beta\) for \(\beta<1/2\) contains \(O_\varepsilon(X^{1/2+\beta+\varepsilon})\) eligible primes, even without a contact condition. Consequently the number of actual contacts in either fifth window of width \(S\le X^\delta\) on this sector is power-saving when \(\beta+\delta<1/2\).

The corresponding upper anchors \(4m,3m\) use Wilson-reflected targets. None of the bounds excludes generic single contacts in the full fifth sectors.

## Two conjugate Jacobi reductions

Take \(\chi=\omega^{-m}\) using the Teichmüller character at a chosen prime over \(p\) in \(\mathbb Q(\zeta_5)\), and \(J=J(\chi,\chi)\), \(J'=\sigma_2 J\) with \(\sigma_2:\zeta_5\mapsto\zeta_5^2\). Write \(F_i=(im)!\). The usual Jacobi norm identity \(J\bar J=p\) follows from the Gauss-sum product formula. On reduction modulo the chosen prime, the two binomial sums give
\[
 J\equiv-\binom{4m}{m}=-F_2/F_1^2,\qquad
 J'\equiv-\binom{3m}{2m}=1/(F_1F_2^2).
\]
Indeed expand \(t^{4m}(1-t)^{4m}\) and \(t^{3m}(1-t)^{3m}\). The only surviving positive power sums select the \(m\)-th and \(2m\)-th coefficients, and \(m\) is even. Wilson gives \(F_4F_1=F_3F_2=-1\bmod p\). The conjugate sums vanish (their degrees are at most \(4m<p-1\)).

The quadratic trace \(L\) is integral in \(\mathbb Q(\sqrt5)\), so \(x,z\) are integers. Both embeddings of \(L\) have size at most \(2\sqrt p\). Its two exact reductions are
\[
 J\equiv(x+z\sqrt5)/2,\qquad J'\equiv(x-z\sqrt5)/2 .
\]
Neither coordinate is zero. To see this, put \(\Delta=\zeta_5-\zeta_5^{-1}\) so that \(\Delta^2=-(5+\sqrt5)/2\) (choose the sign of \(\sqrt5\) accordingly). In the fixed anti-invariant lattice write \(J-\bar J=\Delta(g+h\sqrt5)/d\), with integers \(g,h=O(\sqrt p)\) and a fixed denominator \(d\). Since \(4p=L^2-(J-\bar J)^2\) is rational, its irrational coefficient gives
\[
             (g+5h)^2-20h^2=-d^2xz.
\]
If \(xz=0\), irrationality forces \(g=h=0\); then \(J\) is real and \(J^2=p\) in \(\mathbb Q(\sqrt5)\), impossible for \(p\equiv1\bmod5\). In addition, fixing \(x,z\) leaves a nonzero real-quadratic norm equation of size \(O(X)\). There are \(O_\varepsilon(X^\varepsilon)\) integral solutions with \(|g|,|h|\ll\sqrt X\), by the divisor bound for ideals and the logarithmic count per quadratic unit orbit. Each determines \(J\) and hence \(p\). Summing over the \(O(X^{\beta+1/2})\) pairs proves the thin-sector statement.

## Single and paired marker tests

Write a rational target at the nominal lower anchor as \(u/v\), with actual shifted-row hits transferred to the anchor by the rational factorial product \(\prod_i(i-1/5)\) or \(\prod_i(i-2/5)\), including the inverse product for negative offsets. By the preceding reductions \(J^2J'=F_1^{-5}\) and \((J')^2/J=-F_2^{-5}\). Thus the norms from \(\mathbb Q(\sqrt5)\) of the following integers are necessary prime divisibility markers:
\[
 \begin{array}{ll}
  1/5:&u^5(x+z\sqrt5)(x^2-5z^2)-8v^5,\\
  2/5:&u^5(x-z\sqrt5)^2+2v^5(x+z\sqrt5).
 \end{array}
\]
Both markers are nonzero. In the first, \(z(x^2-5z^2)\ne0\). In the second, cancellation of the irrational coefficient would require \(v^5=u^5 x\), leaving the nonzero rational coefficient \(u^5(3x^2+5z^2)\).

For simultaneous contacts, let the two transferred rational targets be \(a,b\). The trace reductions give
\[
 x\equiv-b/a^2+1/(a b^2),\qquad
 z\sqrt5\equiv-b/a^2-1/(a b^2)\pmod p .
\]
If \(a=b^3\) the first expression vanishes; if \(a=-b^3\) the second does. Since \(x,z\ne0\) have size \(O(\sqrt p)\), neither can vanish modulo \(p\) for large \(p\), proving the incompatibility and the sign claim.

For fixed offsets and constant shifts, clear denominators of the first trace condition. The resulting integer at each possible \(x\) has log-height \(O(\log X+(|s_1|+|s_2|)\log(2+|s_1|+|s_2|))\), giving the desired divisor count if nonzero. If it is zero as an integer it fixes \(x\), and the \(O(\sqrt X)\) remaining \(z\)'s each cost \(O_\varepsilon(X^\varepsilon)\) by the nonzero norm equation above. Summing over the offset pairs proves the shared-prime bound. Wilson changes an upper target to a signed reciprocal at the reflected lower row; both possible signs may be tested without changing the estimate.
