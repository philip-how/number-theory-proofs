# Simultaneous growing-depth maximal dyadic gaps

AI-assisted proof note, 21 December 2026. Ordinary-prime truncated result, with a growing all-prime subcutoff. It concerns increasing prime-power depth, not fixed-shift squarefree infinitude.

Use the four families consisting respectively of the single terms \(2^n+3\) and \(2^n-3\), their simultaneous pair, and the four terms obtained by adding \(3\cdot2^n+1,3\cdot2^n-1\). At depth \(e\ge2\) write \(T_e=4\cdot5^{e-1}\). A maximal gap means the interior of a largest circular gap between bad rows for the specified family at \(5^e\), lifted periodically to the integers. Its length is thus the largest possible if one tests at 5 only. For single signs the length is \(T_e-1\), for the pair \(T_e/2-1\), and for the four terms it is the value \(k_B(e)\) from the [exact gap formula](dyadic-maximal-powerfree-runs.md). The numbers \(q\) of longest gaps per period are 1, 2 and 2 respectively; for the four terms, a tie between all four gaps is impossible because every bad residue is odd and \(T_e/4\) is odd. In particular each longest interior has length at least \(T_e/4-1\).

## Near-critical cutoff for one growing depth

Fix one family. Let \(e=e(X)\ge3\), \(T=T_e=o(X)\), and count its maximal gaps whose left endpoint is in \([X,2X]\). A prime is ordinary if \(v_p(2^{p-1}-1)=1\). Uniformly in \(Y\ge5\), the fraction containing a hit at some ordinary prime \(p\le Y\) is at most
\[
 O((5/7)^{e-1})+(1+O(T/X))\,\frac{T\pi(Y)}{qX}.
\tag{1}
\]
Consequently, if \(e\to\infty\), asymptotically all these gaps pass through any \(Y=o((X/T)\log(X/T))\). At \(Y=a(X/T)\log(X/T)\) with fixed \(0<a<q\), the surviving fraction has lower limit at least \(1-a/q\).

In fact the candidate interiors are disjoint, so each bad row can spoil at most one. They lie in \([X,2X+T]\). For any ordinary \(p\ge7\), set \(d_p=\operatorname{ord}_p(2)\) and \(P=d_pp^{e-1}\); this is its order modulo \(p^e\). If there are any compatible targets, their exponent classes modulo \(P\) are a subset of \(a,-a,a+P/2,-a+P/2\) when the group contains \(-1\), and of \(a,-a\) otherwise. This follows from sign and reciprocal of the targets \(\pm3,\pm1/3\), and cyclicity. The labels are distinct modulo \(p\) for \(p\ge7\). If \(P>4(2X+T)\), two distinct hits in the row range are impossible: their sum or difference would be zero modulo \(P/2\) (modulo \(P\) in the odd case), and neither a positive sum nor a nonzero difference has that size. If \(P\le4(2X+T)\), the usual bound of four residue classes is \(O(X/P)\), absorbing the endpoint errors. Thus at most \(1+O(X/P)\) gaps are spoiled per prime, with coefficient exactly 1 on the endpoint term. Divide by \(qX/T+O(q)\). The main sum is bounded by \(T\sum_{p\ge7} p^{-(e-1)}\ll(5/7)^{e-1}\) for \(e\ge3\), by bounding the sum over all integers from 7. Primes 2 and 3 do not divide any member, and 5 is excluded within each interior by construction.

## The same anchor for all four families and many depths

Let \(3\le E\le D\), \(T_D=o(X)\). From \([X,2X]\) select integer anchors lying in a maximal four-term gap at every depth \(E,\dots,D\). The density of these anchors modulo \(T_D\) is at least
\[
 \delta=(2/5)^{D-E+1}.
\tag{2}
\]
Indeed at depth \(E\) the two maximal interiors occupy at least \(2(T_E/4-1)\ge(2/5)T_E\) positions. At every next depth, each of its two maximal interiors has length \(\ge T_{e+1}/4-1\ge T_e\), so contains a full set of residues modulo \(T_e\). The count of previously allowed positions therefore at least doubles while the period quintuples. There are at least \(\delta(X-2T_D)\) actual anchors, by full periods. An anchor in a four-term gap lies in an interior of each single-sign and paired family, and in those three families every gap has maximal length.

For any fixed \(\varepsilon>0\) below 1, we may require, at every depth \(E\le e\le D\), that all four of the indicated maximal gaps containing an anchor pass both
- the ordinary-prime sieve through \(Y\);
- the sieve at **all** primes up to \(Z=(1-\varepsilon)E\log E/\log2\).

For this stated \(Z\), the number of anchors deleted by these requirements is
\[
 O_\varepsilon\!\left(X(5/7)^E+T_D(\pi(Y)+\pi(Z))\right).
\tag{3}
\]
The theorem holds also with separate cutoffs \(Y_e\) in the ordinary sieve, replacing \(T_D\pi(Y)\) by \(\sum_{e=E}^D T_e\pi(Y_e)\).

To see the all-prime bound, for \(p\ge7\) put \(h_p=v_p(2^{d_p}-1)\). The order modulo \(p^e\) is \(d_pp^{\max(e-h_p,0)}\) by lifting, and \(h_p\log p\le (p-1)\log2\). For all sufficiently large \(E\) and \(p\le Z\) this gives \(h_p\le(1-\varepsilon/2)E\), since \(p/\log p\) is increasing. Hence \(e-h_p\ge(\varepsilon/2)e\) for \(e\ge E\). Choose fixed \(P_0\) so large that \(5/P_0^{\varepsilon/2}<5/7\). Summing \(T_e p^{-(\varepsilon/2)e}\) over \(p\ge P_0\) is then exponentially decreasing in \(e\), using an integral bound on the sum over integers. The finitely many \(7\le p<P_0\) each have fixed \(h_p\) and contribute \(O_{P_0}((5/7)^e)\) once \(E\) is large. For the ordinary range the first bound from (1) applies uniformly. At level \(e\), a hit row spoils at most \(T_e\) anchors per family, and all relevant rows lie in \([X-T_D,2X+T_D]\). Count bad rows for each prime by residue classes, multiply by \(T_e\), and sum over \(e\) and the four families. The main terms sum geometrically, as do the endpoint charges \(\sum T_e\). This proves (3).

In particular fix \(0<\theta<1\) and \(0<\eta<1-\theta\), take \(D=\lfloor\theta\log_5 X\rfloor\), \(E=D-h\) with \(h\to\infty\) and \(h=o(\log X)\), and take \(Y=X^{1-\theta-\eta}\). Equations (2) and (3) give \(X^{1-o(1)}\) actual anchors, each supporting all four maximal runs simultaneously at every depth \(E,\dots,D\). Their ordinary-prime cutoff is polynomial in \(X\), and the run lengths at those depths are \(X^{\theta+o(1)}\). Relative to the local obstruction at 5 these lengths are exact, not lower bounds on untruncated run maxima.

For a proportional depth range, take \(E=\lfloor\lambda\log_5 X\rfloor\), \(D=\lfloor\theta\log_5 X\rfloor\), and \(Y=X^\gamma\), with \(0<\lambda<\theta<1\), \(\gamma>0\). Put \(\kappa=(\theta-\lambda)\log_5(5/2)\). If \(\kappa<\min\{\lambda\log_5(7/5),1-\theta-\gamma\}\), the candidate count from (2) is \(\gg X^{1-\kappa}\), and (3) is smaller by a power of \(X\). Thus the same anchors can support a positive-width range of depths proportional to \(\log X\).

### Larger all-prime subcutoff from the checked explicit rational abc inequality

Using the explicit rational inequality of Alpöge–Anonymous–Claude, with the exact threshold and inversion used in the [checked radical-deficit note](factorial-radical-deficit-checked-abc.md#sharper-effective-rate-from-the-checked-three-level-rational-bound), one may replace \(Z\) by
\[
 c E\log E\log\log E,\qquad c<1/(12(\log2)^2)
\]
fixed positive. Apply the checked inequality to \(1+(2^{d}-1)=2^d\), setting \(X_0=d\log 2\) in its explicit bound. Its log radical deficit for \(2^d-1\) is at most \((12(\log2)^2+o(1))d/\log\log d\). Thus \((h_p-1)\log p\) satisfies this bound at \(d=d_p\le p-1\). As \(p\to\infty\), \(d_p\to\infty\) (since \(p\le2^{d_p}-1\)). Monotonicity of \(d/\log\log d\) for large \(d\) and the bound on \(Z\) give \(h_p\le(1-\delta_c)E\) for some \(\delta_c>0\) and all \(p\le Z\) when \(E\) is sufficiently large. Bounded primes are harmless. The same proof of (3) applies. This quantitative extension needs the checked effective inequality; the rest of the note does not.

None of the statements controls arbitrary untested primes or proves fixed-depth squarefree infinitude.
