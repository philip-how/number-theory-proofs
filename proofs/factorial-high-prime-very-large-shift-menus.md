# High prime-power exclusion windows with very large factorial shift menus

*AI-assisted proof note. These are actual divisor counts in prescribed windows, not an exclusion of a full prime height range or a solution of fixed-shift squarefreeness.*

Fix \(r\ge1\), \(\epsilon>0\), and \(B>0\). On \(X\le n<2X\), write \(P=e^L\), \(Q=rL/\log X\), and \(\alpha_X=\log Q/\log X\), and suppose
\[
              Q\longrightarrow\infty,\qquad Q\le X^{1-\epsilon}.
\]
At each row allow any set of nonzero integer shifts \(|c|\le C=C(X)\) with \(\log C=o(Q\log X)\). Assume first that no value \(c/n!\) is shared between allowed labels at distinct rows. One sufficient condition is that every prime dividing \(|c|\) exceed \(2X\), with the units allowed. Indeed an equality across two rows would require the later \(|c|\) to contain the entire intervening, nonempty integer product.

The fraction of rows admitting \(p^r\mid n!+c\) for an allowed shift is at most
\[
 \begin{array}{ll}
 \min\{1,2B(1-\alpha_X)\}+o(1),&
                         P\le p\le P+B Q\log Q,\\[2pt]
 \min\{1,4B(1-\alpha_X)\}+o(1),&
                     |p-P-X\phi(n/X)|\le B Q\log X .
 \end{array}                                                   \tag{1}
\]
Here \(\phi\) is a fixed continuously differentiable function on \([1,2]\) whose derivative is bounded and bounded away from zero in absolute value. Both counts include actual isolated squares when \(r=2\). The estimates apply through subpower \(Q\), and require no prime number theorem in short intervals. The only prime-count input in passing from incidence bounds to (1) is the [Montgomery–Vaughan interval upper bound](https://doi.org/10.1112/S0025579300004708).

If the normalization hypothesis is dropped, set
\[
                 J=1+\left\lfloor\frac{\log C}{\log X}\right\rfloor .
\]
The fixed-window bound still holds if its width is replaced by \(B(Q/J)\log(Q/J)\). The translated bound holds with radius \(B(Q/J)\log X\) when \(J=o(\log X)\). The shrinkage compensates for possible exact normalization repetitions; they cannot simply be assumed away for an unrestricted growing shift menu.

## Uniform private radical mass in short forward intervals

Put \(h=\lfloor Q/4\rfloor\) and choose an integer row cell diameter \(W\) as follows:
\[
 W=\begin{cases}
 \lfloor X^{1/4}\rfloor,& Q\le X^{1/8},\\
 \lfloor Q\sqrt{\log X}\rfloor,&Q>X^{1/8}.
 \end{cases}
\]
In both cases \(Q=o(W)\), \(W\le X^{1-\epsilon'}\) for a fixed \(\epsilon'>0\) depending only on \(\epsilon\), and \(\log W\gg\log X\). For all but \(o(X)\) starts \(n\), we claim
\[
          \sum_{\substack{\ell>W\ \mathrm{prime}\\
                            \ell\mid\prod_{i=1}^{h}(n+i)}}\log\ell
                                  \gg_\epsilon Q\log X.       \tag{2}
\]

For the proof, let \(A_d(n)=\sum_{i=1}^h(\mathbf1_{d\mid n+i}-1/d)\). Always \(|A_d|\le1\). If \(d>h\), the uncentered count is zero or one and has mean at most \(h/d+O(h/X)\) over the integers in the dyad. Thus
\[
                 \|A_d\|_2\ll \sqrt{h/d}+\sqrt{h/X}
                          \qquad(d>h).
\]
The deterministic main term of the truncated log weight at prime powers \(p^j\le W\) is \(h(\log W+O(1))\), by the factorial expansion of \(\log(\lfloor W\rfloor!)\) and Chebyshev's bound for the sum of \(\log p\) over prime powers.

For \(W=\lfloor Q\sqrt{\log X}\rfloor\), the absolute error in the truncated log weight is at most \(\sum_{p^j\le W}\log p=O(W)=o(h\log X)\) at every start. For \(W=\lfloor X^{1/4}\rfloor\), control the error by its second moment. Distinct prime bases contribute \(O(h^2 W^2/X)\): expand the two counts, and apply the Chinese remainder theorem for each pair of offsets, with error \(O(1/X)\). For each prime base bound its term by the square of \(\sum_{p^j\le W}(\log p)\|A_{p^j}\|_2\). The square-root tails are geometric, so this inner sum is
\[
 \ll
 \begin{cases}
      \log h+\log W\sqrt{h/X},&p\le h,\\
      (\log p)\sqrt{h/p}+\log W\sqrt{h/X},&p>h .
 \end{cases}
\]
For the first line the powers \(\le h\) give at most \(\log h\), and the geometric tail costs \(O(\log p)\); the uniform floor error costs at most \(\log W\sqrt{h/X}\) at each base. Partial summation with Chebyshev gives \(\sum_{p\le W}(\log p)^2/p\ll\log^2 W\). The total same-base second moment is therefore
\[
                O\!\left(h\log^2 W+W h\log^2 W/X\right).
\]
Together with the distinct-base term this is \(o(h^2\log^2 X)\), since \(h\to\infty\) and \(W=X^{1/4}+O(1)\). This bounds the truncated error by \(o(h\log X)\) at all but \(o(X)\) starts.

Powers \(p^j>W\) with base \(p\le W\) contribute in expectation at most
\[
            O\!\left(h\frac{\log W}{\sqrt W}
                        +\frac{hW(\log X)^2}{X}\right)
                         =o(h\log X).
\]
For \(p\le\sqrt W\) the first omitted reciprocal power is below \(1/W\), and for \(\sqrt W<p\le W\) the tail begins with \(p^{-2}\); counting floor errors up through \(3X\) gives the second term. Markov's inequality gives the same \(o(h\log X)\) error outside \(o(X)\) starts. Therefore the large-prime weight counted with multiplicity is at least \(h(\log X-\log W)-o(h\log X)\gg_\epsilon h\log X\). Each prime \(\ell>W\) has at most one multiple in \((n,n+h]\), and its exponent there is at most \(\log(3X)/\log W\). Dividing by this bounded quantity proves (2). The exceptional starts depend only on \(X,Q\), not on \(p\) or the shifts.

## Gap comparison and summation

Discard those exceptional starts and partition \([X,2X)\) into consecutive cells of diameter at most \(W\). For a candidate prime, all shifts are smaller than \(p/2\) for large \(X\) because \(r\) is fixed, so at any row there is at most one hit. For two successive retained hits \((n,a),(n+j,b)\) in a cell, let \(T_i=\prod_{k=1}^j(n+k)\) denote the transfer product. Then \(p^r\mid aT_i-b\), and this integer is nonzero by the normalization hypothesis. Hence \(G_i=\log T_i\ge(1-o(1))rL\), using \(\log C=o(rL)\). In particular \(j\ge(1-o(1))Q>h\), so (2) supplies primes of total log weight \(\gg_\epsilon Q\log X\) private to this gap among the gaps in the cell: each such prime exceeds \(W\), and thus divides no second integer in that cell.

For distinct gaps \(i,k\), the comparison \(a_i b_k T_i-a_k b_i T_k\) is nonzero. Indeed the product \(a_k b_i\) can contain at most \(2\log C\) log weight of the private primes of gap \(i\), so one of them divides only its first term. The comparison is divisible by \(p^r\min(j_i,j_k)!\), by the two transfer congruences and the ordinary interval factorial divisibility. It has log height at most \(\max(G_i,G_k)+2\log C+O(1)\). As in the [gap-height ordering proof](factorial-private-gap-high-prime-windows.md#a-private-prime-in-every-gap), after sorting \(g_i=G_i/(rL)\), one has \(g_{i+1}\ge1-o(1)+(\alpha_X+o(1))g_i\). This uses \(\log(\min(j_i,j_k)!)\ge[(\log Q-O(1))/\log(2X)]\min(G_i,G_k)\). Since \(\alpha_X\le1-\epsilon\), summing the geometric lower bounds gives at most
\[
                 (1-\alpha_X+o(1))D/Q+O_\epsilon(1)
\]
retained hits in each eligible interval of diameter \(D\) within one cell.

In the fixed interval there are at most \((2B+o(1))Q\) candidate primes by the interval upper bound above. The cell intercepts cost \(O(XQ/W)=o(X)\). For the translated corridor with radius \(w=BQ\log X\), the eligible rows for a given prime have diameter \(D_p\), and the [weighted interval estimate](factorial-private-gap-high-prime-windows.md#constants-at-fixed-stretched-exponential-exponent) gives
\[
                 \sum_p D_p\le(4+o(1)) wX/\log X.
\]
There are \(O(X/\log X)\) candidates; the intercepts now cost \(O(X/\log X + XQ/W)=o(X)\). The assumptions \(Q\le X^{1-\epsilon}\) and fixed \(\phi\) ensure the two boundary wings contribute \(o(wX/\log X)\). The discarded starts add only \(o(X)\) once to the bad-row union. This proves (1).

Without normalization, split each ordered list of hits in a cell into \(J\) sublists according to list position modulo \(J\). Each sublist gap has length at least \(J\), so its transfer product is larger than \(C\), which rules out exact cancellation. The preceding comparison works within each sublist, where its gaps again have disjoint supports. This multiplies the per-cell estimate by \(J\). Now \(Q/J\to\infty\), and the fixed interval of the stated smaller width has \((2B+o(1))Q/J\) candidates, giving the same limiting constant and a negligible intercept total. For the translated strip of the stated smaller radius, the intercepts cost \(O(JX/\log X+XQ/W)\); the additional assumption \(J=o(\log X)\) makes this negligible. This proves the unrestricted-menu versions.
