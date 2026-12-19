# Self-reflection budget for endpoint factorial squares

*AI-assisted proof note. Every exclusion concerns the specified short interval above the factorial index, not all isolated prime squares.*

Let \(G_*(x)\) be the large positive solution of
\[
 F(G_*(x))=\frac x2(\log x-1),\qquad F(S)=\frac{S^2}{4}(\log S-3/2).
\]
Thus \(G_*(x)\sim2\sqrt x\). Fix an integer exponent \(e\ge1\) and a real \(\gamma\), and set
\[
 G(x)=G_*(x)+e+\frac32+\frac{\gamma}{\log x},\qquad
 C_\gamma=2-\frac{\gamma+\log(2\pi)}2 .
\]
On odd \(n\), let \(T(X)\) count rows \(n\le X\) for which \(n!+1\) has no divisor \(p^e\) with \(n<p\le n+G(n)\). If \(C_\gamma>0\), then
\[
 T(X)\ge\left(\frac{2C_\gamma}{e+1}+o(1)\right)\frac{\sqrt X}{\log X},
 \qquad
 \limsup_{X\to\infty}\frac{T(X)\log X}{\sqrt X}\ge C_\gamma.
 \tag{1}
\]
In particular the endpoint cannot cover all sufficiently large odd rows at this calibrated aperture. The improvement combines two effects: choosing a point just before a parity-lattice crossing gains two units of aperture, and charging a reflected row's *own* depth-\(e\) witness gains another \(e\) units. The latter is specific to the feedback argument; the former also applies to the earlier [critical-envelope budget](factorial-two-corridor-critical-envelopes.md). With the cutoff \(G_*(n)+K+\gamma/\log n\) for any fixed \(K<e+3/2\), the same argument gives \(T(X)\ge((e+3/2-K)/(e+1)+o(1))\sqrt X\).

The same conclusion holds on even rows if a row is counted as clean whenever **at least one** of the two shifts \(n!\pm1\) has no divisor \(p^e\) in the interval. More generally, for fixed positive integers \(a,c\) and odd rows, count a row as clean whenever at least one of \(a n!+c\) and \(c n!+a\) has no such prime-power divisor. Formula (1) holds with \(C_\gamma\) replaced by \(C_\gamma-\log(c/a)\) (or by \(C_\gamma-\log(a/c)\) upon swapping the two labels), provided the resulting constant is positive.

## Reflection and feedback

For the main case choose one displayed divisor \(p^e\) for every bad odd row \(n\), and put \(s=p-1-n\). Discard finitely many small \(n\). Here \(s\) is positive odd and \(s<n\); Wilson gives \(p\mid s!+1\). Thus a selected \(p\) is charged to the marker \(s!+1\) and is strictly greater than \(2s+1\). At a fixed \(s\), distinct selected rows give distinct primes. If the parent row \(s\) itself is bad, its own displayed divisor \(q_s^e\mid s!+1\) has \(q_s\le s+G(s)<2s+1\) for large \(s\), and is disjoint from all prime charges arriving at that marker. We may therefore subtract \(e\log s\) from its available log mass.

For a given endpoint \(Y\), write \(S\) for the largest odd integer at most \(G(Y)-1\), allowed since \(G\) is eventually nondecreasing. We choose \(Y\le X\) within \(O(\sqrt X)\) of \(X\) just before a crossing where \(G(Y)-1\) reaches the next odd integer. Since \(G'(x)\sim x^{-1/2}\), one can choose such an integer \(Y\) strictly below the crossing, with \(G(Y)-1-S=2-O(Y^{-1/2})\). For even rows choose the even lattice instead. This is a choice of endpoint for the count, not a change to the row cutoff. If there is an actual selected owner, then \(s\le S\). In the square case \(e=2\), when the original and reflected rows also share a square, the charge at \(s\) is in fact \(2\log p\), rather than \(\log p\). The exact criterion is \(H_s=W_p\bmod p\), where \(H_s=\sum_{j=1}^s1/j\) and \(W_p=((p-1)!+1)/p\). Indeed expanding the complementary factors,
\[
 (p-1)!\equiv (-1)^s n!s!(1-pH_s)\equiv s!(1-pH_s)\pmod{p^2},
\]
since \(s\) is odd and \(n!\equiv-1\bmod p^2\). Thus \(s!+1\equiv p(W_p-H_s)\bmod p^2\). The additional stationary charge is nonnegative; it is not needed for (1).

The even-row simultaneous-sign case uses only the chosen prime-power divisor of \(n!-1\) on a row that is bad for both signs; \(s\) is now even and Wilson still gives \(p\mid s!+1\). A bad parent for both signs has its own divisor of depth \(e\) in \(s!+1\), and the same disjointness works. For the affine pair on odd rows, select a prime power of depth \(e\) in \(a n!+c\), and use the reflected marker \(c s!+a\); the chosen prime is larger than the fixed coefficients for the rows in question. A parent bad for both forms has its own divisor of depth \(e\) in this reflected marker. The rest of the argument is unchanged apart from the marker's log constant. In the even case no charge to a zero marker occurs: the child used for charging is always \(n!-1\).

## Evaluating the bound

Write \(B(S)=\sum_{s\le S,\ s\text{ odd}}\log(s!+1)\), where \(S\) is odd. Stirling and summation with step two give
\[
 B(S)=F(S)+\tfrac34S\log S+\tfrac{\log(2\pi)-3}{4}S+O(\log(S+2)).
\]
The same formula holds for even terminal \(S\) and the even sum (omit \(s=0\) if desired), since the contribution at the bottom changes only the bounded remainder. Subtract full parent charges:
\[
 B(S)-e\!\!\sum_{\substack{s\le S\\s\text{ odd}}}\log s
 =F(S)+(\tfrac34-\tfrac e2)S\log S+\tfrac{2e-3+\log(2\pi)}4S+O(\log(S+2)).
 \tag{2}
\]
For instance, the \(S\log S\) term of \(B(S)\) is the sum of the upper half-endpoint correction \(S\log S/2\) and the contribution \(S\log S/4\) of \((\log s)/2\) in Stirling. The missing parent charges in (2) cost at most \(e T(S)\log S+O(1)\), accounting also for the finitely many small parents. For the affine marker, the fixed factor \(a\) divides \(c s!+a\) for all sufficiently large \(s\), and none of it can be charged to the parent or child prime. Divide it out first. The resulting marker adds \((S/2)\log(c/a)+O_{a,c}(1)\).

At the chosen endpoint \(Y\), we have \(S\le G_*(Y)+e-3/2+\gamma/\log Y+O(Y^{-1/2})\). Since the right side of (2) is eventually increasing, expansion there gives an excess over \(Y(\log Y-1)/2\) of at most
\[
       \big((\gamma+\log(2\pi))/2+o(1)\big)\sqrt Y .
\]
Indeed the increment \(e-3/2\) in \(F\) cancels the \(S\log S\) term and supplies \(-(e-3/2)S/2\); the \(\gamma/\log X\) increment supplies \((\gamma+o(1))S/4\). Finally \(S\sim2\sqrt Y\). An affine marker, after the fixed factor is removed, adds \((\log(c/a)+o(1))\sqrt Y\). For a smaller fixed offset \(K<e+3/2\), the expansion lowers the budget by \(((e+3/2-K)/2+o(1))\sqrt Y\log Y\), which gives the stated stronger count even without the next gain.

There is also a gain \((2-o(1))\sqrt Y\) from charging each selected prime by \(\log p\), not just \(\log n\). We recall it to keep the calculation self-contained. In this paragraph write \(X=Y\); on any sequence where \(T(X)=o(X)\), sort the bad rows as \(n_i\) and their complements separately as \(s_i\). For any selected complement \(s\), \(s\le(2+o(1))\sqrt n\), hence \(p\gg s^2\) and the corresponding marker has at most \((1/2+o(1))s\) eligible prime charges. Summing over one parity gives \(s_i\ge(1-o(1))\sqrt{8i}\) for \(i\) bounded below by a positive fraction of \(X\). The sorted bad rows satisfy \(n_i\le2i+o(X)\). For each actual pair,
\[
  \log(p/n)\ge\frac{s}{n+O(\sqrt X)} .
\]
The rearrangement inequality minimizes the sum of these bounds when the least complements are paired with the least rows. Summing on \(i\ge\delta X\) and then sending \(\delta\downarrow0\) yields \((2-o(1))\sqrt X\). On a sequence with a positive proportion of clean rows, (1)'s lower bound is already immediate.

Combining the two budgets and the gain at the pre-crossing endpoint \(Y\) gives the weighted feedback inequality
\[
 W_T(Y)+eW_T(S)\ge(C_\gamma+o(1))\sqrt Y,\qquad
 W_T(t)=\sum_{\substack{n\le t\\n\text{ clean}}}\log n .
 \tag{3}
\]
The odd/affine and even versions use the same calculation with the constants specified above. Since the \(T(S)\) small clean rows already occur in \(W_T(Y)\) at weight at most \(\log S\), the left side is at most
\[
 T(Y)\log Y+((e+1)\log S-\log Y)T(S)
 \le ((e+1)/2+o(1)) T(Y)\log Y .
\]
Monotonicity and \(Y=X-O(\sqrt X)\) transfer the lower bound to all \(X\), proving the uniform coefficient in (1). The observation for a smaller fixed \(K\) follows from the same weighted bound and the extra \(((e+3/2-K)/2+o(1))\sqrt Y\log Y\) in the budget. If the limsup in (1) were smaller than \(C_\gamma\), then \(T(S)=O(\sqrt S/\log S)=o(\sqrt Y/\log Y)\), contradicting (3). Thus the larger coefficient holds in the limsup.

## A quadratic-scale tradeoff

For \(e=2\) and any fixed \(0<\delta_0<1/4\), in the main odd \(+1\) case let \(U(S)\) count odd parents \(s\le S\) with no square divisor from \(s<q\le\delta_0s^2\). Then (3) holds with \(W_U(S)=\sum_{s\le S,\ s\text{ counted by }U}\log s\) in place of \(W_T(S)\) on its left. In fact any charged incoming prime satisfies \(p\ge (1/4-o(1))s^2\), because \(s\le G(n)-1=(2+o(1))\sqrt n\). Thus a squared prime \(q\le\delta_0s^2\) is ineligible as an incoming charge whether or not it lies in the much shorter endpoint corridor of \(s\); its weight can be removed from the parent marker exactly as before. Small parents cost only a fixed error.

Consequently, along any sequence of \(X\) on which the endpoint count satisfies \(T(X)\le(\kappa+o(1))\sqrt X/\log X\) for some \(\kappa<C_\gamma\), the same proof yields
\[
 U(S)\ge \left(\frac{C_\gamma-\kappa}{2}+o(1)\right)\frac S{\log S},
 \qquad S\sim2\sqrt X .
\]
Indeed \(U(S)\le T(S)\), so \(W_T(Y)+2W_U(S)\le T(Y)\log Y+(3\log S-\log Y)U(S)\) by the same weighted argument. This is a tradeoff, not an unconditional quadratic cutoff: larger values of the endpoint count already satisfy the feedback inequality without constraining \(U\). In any of these finite budgets one can subtract the full logarithmic mass of all unused prime powers in the parent marker below \(\delta_0s^2\), rather than just the weight of one square.
 
## A separate necessary reflection-chain condition

For a fixed positive \(c\) and any parity without a zero marker, consider a hypothetical eventual cover of all rows of that parity by square owners \(n<p<2n\). Choose one owner per covered row and draw \(n\to s=p-1-n\). This is a strictly descending parity-preserving graph with finitely many terminal indices. For a fixed \(s\), every incoming prime divides the nonzero integer \(c(-1)^s s!-1\), so indegree is finite. Consequently an eventual cover forces an infinite increasing reverse ray by König's lemma. For \(c=1\) on odd rows each interior vertex on a reverse ray has its own squared prime below twice its index and a distinct incoming prime above twice its index dividing the same translate; the incoming prime is also a square only at the exact stationary phase described above.

Moreover \(n+1\le p\le |c|s!+1\) at every nonzero marker, so descending depth from covered \(n\) to the bounded terminal set is at least \(\log^*n-O_c(1)\), where \(\log^*\) counts successive natural logarithms until the argument is bounded. One can check this by using \(F(t)=|c|\lfloor t\rfloor!+2\) as a growth majorant in the reverse direction: for sufficiently large \(t\), \(F(\sqrt t)\le\sqrt{\exp(t)}\). The zero-marker alternative matters for \(c=1\) and even rows (the complement \(s=0\) can support arbitrarily many candidate Wilson-type owners). These graph conclusions are necessary conditions only. They do not exclude an infinite ray, ownership outside the endpoint aperture, or a square at another prime.

### A common depth growing with the counting endpoint

The critical-cutoff lower bound is also uniform if, for each \(X\), one chooses an integer \(e=e_X\) with \(e=o(X^{1/4}/\sqrt{\log X})\) and **uses that same depth and the same function \(G\) for every row and parent in the count up to \(X\)**. It gives
\[
 T_{e_X}(X)\ge\frac{2C_\gamma+o(1)}{e_X+1}\frac{\sqrt X}{\log X}.
\]
The favorable pre-crossing endpoint is chosen with \(e_X\) frozen. The Taylor expansion at \(G_*\) now incurs \(O((e_X+1)^2\log X)=o(\sqrt X)\), including the error from multiplying the logarithmic parent sum by \(e_X\). Discarding parent or child indices \(O(e_X+1)\) costs \(O((e_X+1)^2\log(e_X+2))=o(\sqrt X)\), and above that range the disjointness of local and incoming witnesses still holds. On the macroscopic interval used for rearrangement, \(e_X=o(\sqrt X)\), so its gain is unchanged. Finally the weighted comparison is \(((e_X+1)/2)(1+o(1))T_{e_X}(X)\log X\). This uniform version does not allow an arbitrary new depth at each individual row.
