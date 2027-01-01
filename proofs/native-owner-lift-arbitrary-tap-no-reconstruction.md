# Higher native binary lift is independent of nearly logarithmically many arbitrary lower-depth taps

*AI-assisted research note, 1 January 2027; checked in a separate AI pass.* This extends the independently shifted block theorem to noncontiguous taps, arbitrary Boolean predictors, and the exact padded quotient words. Under the same power-large native order hypothesis, recovering a single higher-depth bit from lower-depth binary streams requires at least \(c\log p/\log\log\log p\) fixed relative-coordinate taps, not just a logarithmic contiguous-window condition. The bound concerns the actual quotient words, uniformly over all their possible relative rotations.

Assume \(h,\kappa>0\) fixed, \(h\) integral and \(h\ge2\), and an actual odd prime \(p\) with
\[
 \operatorname{ord}_p(2)=T=2n\ge p^\kappa,\qquad p^h\mid 2^n+1.
\]
For every \(1\le d\le h\), let \(Q_d=(2^n+1)/p^d\) and let the binary antiperiodic word at depth \(d\) be the exact repeating word of \(1/p^d\), with period \(T\). As in [the arbitrary-shift note](native-owner-arbitrary-shift-binary-lift-orthogonality.md), this word is the \(n\)-bit padded word of \(Q_d-1\) followed by its complement, and \(Q_d-1\) differs from \(Q_d\) at exactly one bit.

Fix a target depth \(2\le e\le h\). Choose any \(K\) lower taps: for tap \(j\), choose arbitrarily a depth \(1\le d_j<e\) and an integer shift \(s_j\), and observe the bit \(B_j(i)\) at position \(i+s_j\) of its antiperiodic word. Taps need not be contiguous, and their indices or depths may repeat. At target depth \(e\), choose any shift \(t\) and let \(U(i)\) be the \(b\)-bit consecutive target block starting at \(i+t\).

There exists \(c=c(h,\kappa)>0\) such that whenever
\[
 K\le c\frac{\log p}{\log\log\log p},\qquad
 b\le c\log_2p,
\]
the empirical joint law of \(U(i)\) and \((B_1(i),\ldots,B_K(i))\), with \(i\) uniform in any native half-period, is asymptotically in total variation equal to a uniform independent \(b\)-bit block times the actual empirical law of the lower taps. This is uniform in all shifts, selected tap depths, and half-period start, as \(p\to\infty\). In particular even the best arbitrary Boolean rule using these lower-depth taps predicts a target bit with success probability at most \(1/2+o(1)\); the best rule predicting the whole block has success probability at most \(2^{-b}+o(1)\).

The full assertion also holds on the actual padded length-\(n\) words of \(Q_d\), with arbitrary cyclic rotations of each tapped word and optional fixed complements.

## 1. Joint Fourier separation against arbitrary lower-depth patterns

Use the same primary Bourgain–Chang Corollary 4.2 as in [the arbitrary-shift note](native-owner-arbitrary-shift-binary-lift-orthogonality.md), https://math.ucr.edu/~mcc/paper/122%20NewExp.pdf#page=39, and its interval completion. At modulus \(q=p^e\), for every unit frequency \(r\) and any interval \(I\) of \(L\le T\) consecutive indices,
\[
 \left|\frac1L\sum_{i\in I}e_q(r2^i)\right|
 \ll_{h,\kappa}(T/L)p^{-\delta}\log p
 \tag{1}
\]
for some fixed \(0<\delta<\min(1,\kappa/4)\), after shrinking the cited power exponent. The same bound holds for every nonzero frequency upon reducing the modulus. In what follows we allow \(L\ge T p^{-\delta/4}\), a slight uniform strengthening sufficient to handle ordinary rather than antiperiodic cyclic wrapping.

For a target word \(w\in\{0,1\}^b\), define the centered target function on \(\mathbb Z/q\mathbb Z\)
\[
 F_w(x)=\mathbf1_{\{\{2^t x/q\}\in J_w\}}-2^{-b},
\]
where \(J_w\) is the dyadic interval of length \(2^{-b}\) indexed by \(w\). Use normalized discrete Fourier coefficients on \(\mathbb Z/q\mathbb Z\), so \(F_w(x)=\sum_r\widehat F_w(r)e_q(rx)\). At \(t=0\), the indicator is a contiguous interval in the cyclic group, and geometric summation gives
\[
 |\widehat F_w(0)|\le 1/q,\qquad
 |\widehat F_w(r)|\ll1/|r|_q \quad (r\ne0),
\]
where \(|r|_q\) denotes the least absolute representative. At arbitrary \(t\), frequency multiplication by the unit \(2^t\) permutes all coefficients and preserves whether \(p\) divides the label. Thus the full Fourier \(\ell^1\) norm is \(O_h(\log p)\), and the \(\ell^1\) sum restricted to p-divisible labels is \(O_h(\log p/p)\): at \(t=0\), sum the geometric bound over representatives \(r=pk\), plus the zero coefficient. Write \(F_w=F_w^{(0)}+F_w^{(*)}\) for the p-divisible and p-unit Fourier portions. In particular
\[
 \|F_w^{(0)}\|_\infty\ll_h\log p/p .
 \tag{2}
\]

This is the crucial different-depth separation. A function of a lower-depth phase \(\{2^{s_j}x/p^{d_j}\}\) has Fourier support in labels divisible by \(p^{e-d_j}\), hence by \(p\), whatever shift is selected. Products of lower-depth functions preserve this support. Therefore every term of \(F_w^{(*)}\) times such a product has a unit frequency, avoiding exact cancellation even if arbitrary lower offsets cause cancellations amongst themselves.

## 2. Smoothing arbitrary taps with near-logarithmic total complexity

Let \(B(y)=\mathbf1_{[1/2,1)}(y)\) on the circle. Let \(S_M\) be its Fejér convolution of degree \(M=\lfloor(\log p)^6\rfloor\). Then \(0\le S_M\le1\) everywhere and its trigonometric Fourier \(\ell^1\) norm, as well as that of \(1-S_M\), is \(O(\log M)=O(\log\log p)\): the nonzero Fourier coefficients of the half interval are \(O(1/|r|)\), and Fejér multipliers have absolute value at most one. For \(\eta=(\log p)^{-2}\), outside the \(\eta\)-neighborhood of the two boundary points 0 and 1/2,
\[
 |S_M(y)-B(y)|\ll (M\eta)^{-1}.
\]
Indeed \(B(y-z)=B(y)\) for circular distance \(|z|<\eta\); the Fejér kernel is nonnegative of integral 1 and its tail integral beyond \(\eta\) is \(O(1/(M\eta))\), by the usual \(\ll1/(M\|z\|^2)\) kernel bound.

On the native orbit, put \(f_j(x)=S_M(\{2^{s_j}x/p^{d_j}\})\), \(x=2^i\bmod p^e\). The single-coordinate interval discrepancy from (1) and one-dimensional Erdős–Turán at cutoff \(p-1\) bounds the proportion of boundary-neighborhood hits by \(O(\eta+(T/L)p^{-\delta}(\log p)^2+1/p)\), uniformly in the taps. For \(L\ge T p^{-\delta/4}\), we obtain
\[
 \frac1L\sum_{i\in I}|f_j(2^i)-B_j(i)|
 \ll (\log p)^{-2}+p^{-3\delta/4}(\log p)^2 .
 \tag{3}
\]
The finite prime denominator has no dyadic transition ambiguity.

For any lower tap pattern \(a\in\{0,1\}^K\), let
\[
 G_a(x)=\prod_{j:a_j=1} f_j(x)\prod_{j:a_j=0}(1-f_j(x)).
\]
These are nonnegative with \(\sum_aG_a(x)=1\) for every x. They define the conditional law of independently randomized smoothed input bits. Their discrete Fourier support is p-divisible, because each frequency in a factor \(f_j\) has label \(r p^{e-d_j}2^{s_j}\pmod q\). The Fourier \(\ell^1\) norm of \(G_a\) is at most \((C\log\log p)^K\) by convolution, with collisions harmless by the triangle inequality. The empirical joint law of the exact target block and original lower pattern differs in total variation from that with these smoothed pattern probabilities by at most the sum over j of (3): couple each original deterministic bit with a Bernoulli variable of parameter \(f_j(2^i)\) at each i and use the union bound. This total is \(o(1)\) for \(K=O(\log p)\).

## 3. Sum over all patterns and target words

Write \(\mathbb E_I\) for normalized averaging over i in the indicated interval. For every \(w,a\), the product \(F_w^{(*)}G_a\) has only unit frequencies by Section 1. Its Fourier \(\ell^1\) norm is \(\ll_h (\log p)(C\log\log p)^K\) by convolution. Hence (1) gives
\[
 |\mathbb E_I[F_w^{(*)}(2^i)G_a(2^i)]|
 \ll (T/L)p^{-\delta}(\log p)^2(C\log\log p)^K .
\]
For the p-divisible target part there is a better sum over all a: by (2) and the partition of unity,
\[
 \sum_a|\mathbb E_I[F_w^{(0)} G_a]|
 \le \mathbb E_I[|F_w^{(0)}|\sum_aG_a]
 \ll_h\log p/p .
\]
It follows that the full sum of absolute differences between the joint target-and-smoothed-input law and uniform independent target times the smoothed-input marginal is
\[
 \le
 O_h\bigl(2^b\log p/p\bigr)
 +O\bigl(2^b(T/L)p^{-\delta}(\log p)^2
                   (2C\log\log p)^K\bigr).
 \tag{4}
\]
For example take \(K\le (\delta/8)\log p/\log\log\log p\) and \(b\le(\delta/8)\log_2 p\). Since \(\log(2C\log\log p)=\log\log\log p+O(1)\), and \(T/L\le p^{\delta/4}\), both terms in (4) tend uniformly to zero. Finally use the coupling bound of Section 2 twice, once for the joint law and once for its input marginal, to obtain the asserted total-variation independence for the original taps. No assumption on the joint distribution of lower taps themselves is used; they can be highly correlated and repeated. The arbitrary Boolean-predictor consequence follows because under the independent comparison law any function of the input pattern predicts a uniform b-bit word with probability exactly \(2^{-b}\), and event-probability differences are bounded by total variation.

## 4. Transfer to ordinary cyclic rotations of the actual quotient words

Consider i running over \(n\) positions in the actual padded binary words. A tap at any fixed relative cyclic shift of a lower word of \(Q_d-1\) coincides with the corresponding shifted antiperiodic phase bit or its complement, apart from one wrap transition at which the choice of complement changes. Similarly each bit in the target b-bit block has at most one wrap transition. Thus all choices of complements are fixed on each of at most \(K+b+1\) consecutive pieces of the original \(n\)-position window. Discard pieces of length below \(T p^{-\delta/4}\); their total length is \(O((K+b+1)T p^{-\delta/4})=o(n)\). On each remaining piece the previous independence proof applies with uniform error, since its length meets the allowed lower bound. Fixed bitwise complementation, separately on inputs and output block, preserves the comparison law and total variation, and a mixture of independent uniform-target comparison laws still has uniform target independent of the mixed input marginal. This proves the result for \(Q_d-1\) under ordinary cyclic rotations and fixed complements.

Changing to the actual padded \(Q_d\) changes exactly one bit in each base word, so at most \(K+b\) of its sampled positions are affected by all the chosen lower taps and target block combined. Their relative measure is \(O((K+b)/n)=o(1)\). The result therefore holds unchanged for the exact actual quotient words.

The hypothesis is power-large native order and fixed depth; this is not a bound on the number of native Wieferich owners. It proves a near-logarithmic arbitrary-tap reconstruction obstruction even though each higher orbit is algebraically determined in full by the lower one. Predictors are fixed-coordinate Boolean rules with arbitrary selected *relative shifts*, not algorithms with access to p, i, or the entire quotient word; no global computational hardness claim is made.
