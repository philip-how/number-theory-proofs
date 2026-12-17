# A square-valuation budget in moving factorial midpoint windows

*AI-assisted proof note, December 2026. The estimates concern actual divisibility at intermediate primes near \(2n+1\). Neither fixed-shift squarefree infinitude nor recurrence of square factors follows.*

For fixed \(C>0\), the number of integer rows \(n\le X\) for which **either** \(n!+1\) or \(n!-1\) is divisible by an odd prime square with
\[
 \left|n-\frac{p-1}{2}\right|\le C\sqrt n
\]
is at most \((C^2+o(1))X\). If \(p\) is restricted to either fixed class modulo 4, the bound is \((C^2/2+o(1))X\). Thus the two shifts simultaneously avoid this entire prime-square window on a positive lower density of rows for \(C<1\), or \(C<\sqrt2\) with one prime class. This counts actual squares; the previously recorded [first-power midpoint markers](factorial-square-hits-small-shifts.md) are not charged separately to the two reflected rows.

## The exact reflected-square charge

Let \(p=2h+1\), \(1\le t\le h\), \(n_\pm=h\pm t\), \(U=2^t\), \(V=(2t-1)!!\), and \(\sigma=(-1)^{h+1}\). Wilson gives \((h!)^2\equiv\sigma\bmod p\); multiplying the factors above and below \(h\) shows that both reflected rows are tame contacts for some sign, or neither is, according as \(p\mid M_\sigma(t)\), where \(M_\sigma(t)=V^2-\sigma U^2\).

The exact product between the two cutoffs is
\[
 \frac{n_+!}{n_-!}
 =4^{-t}\prod_{j=1}^t\bigl[p^2-(2j-1)^2\bigr]
 \equiv (-1)^t V^2/U^2\pmod{p^2}.
\]
Consequently, if at least one reflected row has an actual square hit, then both have one precisely when \(p^2\mid M_\sigma(t)\): the squared ratio is \(V^4/U^4\), and the other factor of \(V^4-U^4\) is a \(p\)-unit. In particular the number of actual hit rows for each \(p,t\) is at most \(v_p(V^4-U^4)\), or \(v_p(M_\sigma(t))\) when working in a single prime class. There is no independence assumption here.

In the proposed window, \(t\le C\sqrt X\) and \(p\ge2t^2/C^2-2t+1\), so each covered row costs at least \((2-o(1))\log t\) from the logarithmic marker budget. Since \(\log|V^4-U^4|=(4+o(1))t\log t\), the count per \(t\) is at most \((2+o(1))t\). Summing gives the bound; the center \(t=0\) contributes only \(O(\pi(2X+1))=o(X)\). With one prime class the marker has \(\log|M_\sigma(t)|=(2+o(1))t\log t\), giving the factor two improvement.

The argument also covers a reflected rational pair: require the upper residue to be one of \(\pm b/d\) and the lower residue to be one of \(\pm d/b\), with \(b,d\) fixed coprime nonzero integers and \(p\nmid bd\). The two residues are tame together, with marker \(M=d^2V^2-\sigma b^2U^2\). The expansion in the next section shows that if exactly one has a square hit, the marker has valuation at least 1; if both do, \(p^2\mid M\). Thus the same window constants apply to these two oriented tests.

## The midpoint Wilson digit and a short rational certificate

Put \(W_p=((p-1)!+1)/p\), \(H_j=\sum_{i=1}^j1/i\), \(O_t=\sum_{i=1}^t1/(2i-1)\), and \(R_0=H_h-W_p\bmod p\). By Wilson completion, \((h!)^2\equiv\sigma(1+pR_0)\bmod p^2\). Squaring the exact short products gives
\[
 (n_+!U)^2\equiv \sigma V^2(1+pE),\qquad
 (n_-!V)^2\equiv \sigma U^2(1+pE)\pmod{p^2},
 \qquad E=R_0+2O_t\bmod p.
\]
For the reflected rational pair in the preceding section, upper and lower square hits therefore require \(M\equiv-pd^2V^2E\) and \(M\equiv+pd^2V^2E\), respectively. Tame signs suffice to go from a squared congruence to the corresponding branch at depth two, since \(p\) is odd.

For the original shifts \(\pm1\), write \(K=M_\sigma(t)/p\) when tame and \(O_t=A_t/D_t\) in lowest terms. An actual hit requires
\[
 R_0\equiv -2O_t+\varepsilon K/4^t\pmod p,\qquad \varepsilon\in\{1,-1\},
\]
with opposite lift signs for the two directions. Its natural representative has reduced denominator **exactly** \(4^tD_t\): the numerator \(\varepsilon K D_t-2A_t4^t\) is odd (both \(K,D_t\) are odd), and it is nonzero modulo every prime dividing \(D_t\). In particular the 2-adic denominator exponent recovers \(t\).

For fixed \(0<\delta<1/2\) and \(1\le t\le(1-\delta)\log p/\log\log p\), the natural numerator has magnitude at most \(p^{1-2\delta+o(1)}\), while its denominator is \(p^{o(1)}\). Indeed \(\log |M_\sigma(t)|\le(2+o(1))t\log t\); also \(\log D_t=O(t)\) because it divides the least common multiple of the odd integers through \(2t-1\). Thus a competing representative with numerator at most \(p^{1-\eta}\), \(0<\eta<2\delta\), and denominator no larger than \(4^tD_t\) would have cross discrepancy of absolute value less than \(p\), so it must be the very same rational. This proves an exact minimal-denominator condition. Two hits at distinct offsets in this entire moving window would give equal rationals by the same cross-discrepancy argument, hence equal offsets, a contradiction. At one offset nonzero \(M_\sigma(t)\) is smaller in absolute value than \(p^2\) for large \(p\), so the reflected-square charge permits only one direction. A center hit forces \(R_0=0\) and cannot coexist with a nonzero-offset certificate. Hence at most one physical row per prime in this window has a square hit to either sign.

The denominator size can also be made explicit:
\[
 \log D_t=\psi(2t-1)-\lfloor\log_2(2t-1)\rfloor\log2-O(t^{2/3}),
 \qquad
 \log(4^tD_t)=(2+\log4+o(1))t.
\]
Here the \(O(t^{2/3})\) denotes the nonnegative missing log mass from the odd least common multiple. To see it, set \(T=2t-1\). Primes at most \(T^{2/3}\) contribute \(O(T^{2/3})\) to the log of that least common multiple. For a prime \(\ell>T^{2/3}\), its only possible loss is at exponent one; it is missing precisely if \(\ell\) divides the numerator of \(\sum_{j\le T/\ell,\ j\text{ odd}}1/j\), by multiplying \(O_t\) by \(\ell\) modulo \(\ell\). For each fixed upper limit \(v\le T^{1/3}\), the log size of this numerator is \(O(v)\) from the elementary least-common-multiple bound. Summing \(O(v)\) gives the claimed loss. This is a required denominator for a hit, not a distribution theorem for the actual Wilson digit.


### A doubled reconstruction radius when \(p\equiv3\bmod4\)

Here \(\sigma=1\) and the marker splits over the integers. At a noncentral tame hit one has \(p\mid V-\delta_0U\) for one \(\delta_0=\pm1\), with the other factor \(p\)-prime. Put \(j=(V-\delta_0U)/p\), an odd integer. Then \(K=(V^2-U^2)/p\equiv2\delta_0 Uj\bmod p\), so the common residual has the shorter form
\[
 R_0\equiv-2O_t+\varepsilon_0\,\frac{j}{2^{t-1}}\pmod p,\qquad \varepsilon_0\in\{1,-1\}.
\]
The reduced denominator is exactly \(2^{t-1}D_t\): its numerator is odd and is a unit at all odd primes dividing \(D_t\). In particular the 2-adic exponent still recovers the offset. Since now \(j\) comes from a **linear** factor in \(V\), the preceding minimal-denominator and one-hit arguments extend uniformly to \(1\le t\le(2-\delta)\log p/\log\log p\) for fixed \(\delta>0\). In that range \(|j|\le p^{1-\delta+o(1)}\), and the corresponding nonzero linear factor is smaller than \(p^2\), so every noncentral square hit is nonstationary. A tame hit also requires \(t\ge(1-o(1))\log p/\log\log p\), since the nonzero factor \(V-\delta_0U\) is at least \(p\) in magnitude. The required reduced denominator therefore has log size \((2+\log2+o(1))t\), and in particular exceeds \(\exp((2+\log2-o(1))\log p/\log\log p)\) whenever such a hit exists. There is no corresponding doubled-radius assertion for the other prime class.

## Two canonical positive translates

For \(h=(p-1)/2\) and \(p\equiv3\bmod4\), put \(E_p=(-1)^h\binom{p-1}{h}\). Exactly \((h!)^2=-(p-1)!/E_p\). On the correct tame signs, this gives all-depth identities
\[
\begin{aligned}
 v_p(h!+1)&=v_p((p-1)!+E_p),\\
 v_p((h-1)!+2)&=v_p((p-1)!+(p-1)^2E_p).
\end{aligned}
\]
Writing \(q=(2^{p-1}-1)/p\), [Morley's congruence](https://www.jstor.org/stable/1967516) \(E_p\equiv(1+pq)^2\bmod p^3\) gives the respective cube-lift tests
\[
 W_p+2q+pq^2\equiv0\pmod{p^2},\qquad
 W_p+2(q-1)+p(q^2-4q+1)\equiv0\pmod{p^2}.
\]
The tame signs are \(h!\equiv-1\) and \(h!\equiv1\bmod p\), respectively. Direct multiplication modulo \(p^3\) through \(p=25{,}000\) gives square contacts at \(p=11,47\) for the first test and \(p=71\) for the second, with no cube contacts. No infinitude of these canonical Wilson congruences is known here.

The square-root-width window leaves the generic intermediate singleton outside it uncontrolled. The short rational certificate does not bound how often the actual residual belongs to the specified classes.


## The stationary branch with the effective radical bound

On the stationary branch \(E=0\bmod p\), an actual hit requires \(p^2\mid M_\sigma(t)\). The [effective radical bound independently checked by Sutherland](https://math.mit.edu/~drew/abc/#effectiveabc) makes this branch density zero throughout any width \(o(\sqrt{n\log_3 n})\), where \(\log_3\) is the three-fold natural logarithm. The claim uses the stated effective theorem, not a heuristic about Wilson quotients.

Indeed \(V^2,U^2\) are coprime. Apply the log-radical bound to their sum, or to the positive difference combined with the smaller term. The prime factors of \(UV\) cost \(O(t)\) logarithmically, and \(\log|M_\sigma(t)|\asymp t\log t\). Inverting the theorem's three-level threshold on the **logarithmic** height shows
\[
 \log |M_\sigma(t)|-\log\operatorname{rad}(|M_\sigma(t)|)
 \ll \frac{t\log t}{\log_3 t}.
\]
Concretely, the saving parameter may be chosen of order \(1/\log_4|M_\sigma(t)|\): the height threshold on \(\log |M_\sigma(t)|\) is at most a threefold exponential of a constant times the reciprocal parameter. Since \(\log |M_\sigma(t)|\asymp t\log t\), the two displayed denominator scales are comparable. Each stationary hit prime pays at least \(\log p\gg\log t\) from this deficit and can hit at most two reflected rows. The count summed through offset \(H\) is \(O(H^2/\log_3 H)\), with bounded offsets treated separately. This is \(o(X)\) in the stated growing window for \(n\le X\), and shows that the nonstationary isolated hits are the remaining density obstruction in fixed \(C\sqrt n\) windows.
