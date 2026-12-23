# Native depth versus residual index: summable exceptional ranks

*AI-assisted proof note. Unconditional application of Jaswal's depth estimate to actual multiplicative ranks. This removes certain high-depth owner ranks, not the ordinary depth-two Wieferich obstruction.*

Fix \(R\ge1\) multiplicatively independent positive rational bases \(u_1,\ldots,u_R\). For primes avoiding their numerators and denominators put
\[
 d_p=\operatorname{ord}_p(u_1),\qquad k_p=(p-1)/d_p,\qquad
 h_p=\min_i v_p(u_i^{p-1}-1).
\]
In particular \(h_p\le v_p(u_1^{d_p}-1)\), by LTE since \(p\nmid k_p\). All these depths are at positive rational bases; no assumption about a density of Wieferich primes is made.

Let \(a\ge0\), and write
\[
 B_R(a)=\max(0,1+2/R-a).
\]
Then the following two families of primes have reciprocal-rank mass finite, with constants depending on the displayed fixed parameters and the bases.

1. For any \(b>B_R(a)\),
\[
 h_p\ge k_p^{1+1/R}(\log(2+h_p))^a(\log p)^b
 \quad\Longrightarrow\quad
 \sum_{\text{such }p}\frac1{d_p}<\infty.
\]
Moreover, under the additional upper window \(h_p\le\exp((\log p)^\gamma)\), \(0<\gamma<1\) fixed, it suffices in this first assertion to require \(b>\gamma B_R(a)\).

2. Fix \(C>0\). For any \(b>1+1/R+B_R(a)\), the analogous assertion holds under the weaker logarithmic threshold
\[
 h_p\le(\log p)^C,\qquad
 h_p\ge k_p^{1+1/R}(\log(2+h_p))^a(\log\log p)^b.
\]
Here only sufficiently large \(p\) need be considered, so that logarithms are positive.

These assertions count each rational prime separately, not merely each distinct rank.

## Proof

Use [Jaswal, *The largest prime factor of \(a^n-b^n\) exceeds \(n^{3/2-\varepsilon}\) for almost all \(n\)*, arXiv:2612.21348v1, Theorem 1.4, (1.2)](https://arxiv.org/html/2612.21348v1#S1.SS1). With the bases fixed, that estimate gives, uniformly on dyadic prime intervals \(P<p\le2P\) and \(H\ge2\),
\[
 \#\{p\in(P,2P]:h_p\ge H\}\ll \frac{P}{\log P}
 H^{-\theta}(\log(2+H))^{1/(R+1)},
 \qquad\theta=\frac{R}{R+1}.
\]
Indeed the height sum in the named theorem is a positive constant for these bases; bounded \(H\) is covered by increasing the constant. Also \(h_p\ll P\) on this interval, by the elementary size bound for the nonzero numerator of \(u_1^{p-1}-1\), which is divisible by \(p^{h_p}\). Thus there are \(O(\log P)\) possible dyadic depth ranges \(H\le h_p<2H\) for \(H\ge2\); bounded depths cannot satisfy either threshold for large \(P\), since \(k_p\ge1\).

Write \(W(P)=\log P\) in the first case and \(W(P)=\log\log P\) in the second. For any qualifying prime in such a depth range, inversion of the lower threshold gives
\[
 \frac1{d_p}=\frac{k_p}{p-1}
 \ll \frac{H^\theta}{P(\log(2+H))^{a\theta}W(P)^{b\theta}}.
\]
Multiplying by the count shows that the reciprocal mass from this range is
\[
 \ll \frac{(\log(2+H))^{(1-aR)/(R+1)}}{\log P\,W(P)^{b\theta}}.
\]
On summing over \(H=2^j\), \(j\ge1\), the numerator sum has order at most \(J^{\theta B_R(a)}\) when \(a<1+2/R\), at most \(\log(2+J)\) when equality holds, and \(O(1)\) when \(a>1+2/R\); here \(J\) is the maximum depth-band index.

In case 1 take \(J\ll\log P\). The full dyad reciprocal mass is
\[
 \ll (\log P)^{-1-\theta(b-B_R(a))}
       (\log\log P)^{\mathbf 1_{\{a=1+2/R\}}}.
\]
The strict inequality on \(b\) makes this summable over \(P=2^j\). Under the additional upper window in assertion 1, use instead \(J\ll(\log P)^\gamma\), replacing \(B_R(a)\) by \(\gamma B_R(a)\) in the dyadic estimate and the convergence threshold. In case 2 one has \(J\ll_C\log\log P\), giving
\[
 \ll \frac{(\log\log P)^{-\theta(b-B_R(a))}}
           {\log P}
       (\log\log\log P)^{\mathbf 1_{\{a=1+2/R\}}},
\]
again summable over prime dyads, now because \(\theta(b-B_R(a))>1\). This proves both assertions.


The proof also gives quantitative tails. Restricting the reciprocal masses to \(d_p>X\) implies \(p>X\). The respective tails are
\[
 O\!\left((\log X)^{-\theta(b-B_R(a))}
       (\log\log X)^{\mathbf 1_{\{a=1+2/R\}}}\right)
\]
(with \(B_R(a)\) replaced by \(\gamma B_R(a)\) for the narrower stretched-log upper window) and
\[
 O\!\left((\log\log X)^{1-\theta(b-B_R(a))}
       (\log\log\log X)^{\mathbf 1_{\{a=1+2/R\}}}\right),
\]
for fixed parameters in the stated strict convergence regimes. In the fixed \(+1\) color these bounds, with a color-dependent constant, control the upper relative natural density of odd exponents divisible by an exceptional rank above \(X\) by the union bound.

## Actual fixed \(+1\) consequence and scope

For \(u_1=2,R=1\), an odd prime with \(d_p=2^{s+1}d\), \(d\) odd, has a native square contact at \(2^{2^s d}+1\) exactly if \(h_p\ge2\). Since \(1/d=2^{s+1}/d_p\), in each fixed color \(s\) the corresponding rank set meeting either high-depth threshold has summable reciprocal ranks. Provided the seed \(2^{2^s}+1\) is squarefree, none of these odd ranks is 1. Such a set is non-Behrend: its multiples have upper natural density strictly smaller than one by finite CRT positive association and a summable union tail. In a squarefree-seed color this high-depth list can therefore be discarded in the [exact logarithmic density reduction](fermat-squarefree-log-density-reduction.md): if the remaining actual Wieferich rank list were non-Behrend, multiplying positive avoidance probabilities by association would leave positive logarithmic squarefree density, since the ordinary-square list is independently non-Behrend by its summable reciprocal ranks.

For example, the first \(R=1,a=0\) criterion is \(h_p\ge k_p^2(\log p)^{3+\delta}\), every fixed \(\delta>0\). It can prune genuinely smaller native depths than [the index-independent extreme-depth screen](fermat-squarefree-log-density-reduction.md) when \(k_p\le p^\beta\), \(\beta<1/3\). The logarithmic variant and the tradeoff with \(\log(2+h_p)\) avoid unnecessarily imposing an entire power of \(\log p\) in narrower depth ranges.

For two independent fixed bases (for example 2 and a fixed positive odd rational base other than 1 that is multiplicatively independent from 2), \(R=2\), the power of the actual residual index is \(3/2\), not 2. This applies only where the *minimum* native depth across those two bases satisfies the threshold. It does not convert every base-two owner into a two-base owner or bound common depth-two owners.

Neither assertion proves a positive squarefree density for a fixed color or excludes an unrestricted depth-two singleton. In particular an eventual square-cover can still be supplied entirely by low-depth residual rank owners.

## Index-independent extreme depth in several bases

Still use the fixed independent bases above. For \(\xi=(R+1)/(2R+1)=1/(1+\theta)\), either
\[
 h_p\ge p^\xi(\log p)^{-\eta},\qquad
 \eta<1-\xi,
\]
or the critical logarithmic refinement
\[
 h_p\ge p^\xi(\log p)^{-(1-\xi)}(\log\log p)^\rho,\qquad
 \rho>\xi
\]
gives \(\sum 1/d_p<\infty\) across the indicated primes. This is the multibase version of the single-base extreme-native-depth result.

Indeed, \(h_p\log p\le d_p\log H(u_1)+O(1)\), from LTE and the elementary numerator size estimate at the actual rank; the height \(H(u_1)\) is fixed. If \(h_p\ge H\) on a prime dyad, multiply Jaswal's count by the reciprocal bound \(1/d_p\ll 1/(H\log P)\). The dyadic mass is
\[
 \ll P H^{-(1+\theta)}(\log P)^{-2}
             (\log(2+H))^{1/(R+1)}.
\]
For the first threshold take \(H\asymp P^\xi(\log P)^{-\eta}\), giving
\[
 \ll(\log P)^{-(1+\theta)(1-\eta)}.
\]
The exponent exceeds 1 by hypothesis. At critical \(\eta=1-\xi\), the extra factor \((\log\log P)^\rho\) in \(H\) gives
\[
 \ll(\log P)^{-1}(\log\log P)^{-\rho(1+\theta)},
\]
summable because \(\rho>\xi\). Fixed qualifying finite small primes do not affect convergence. As above these conditions concern high minimum depth, not a common depth-two Wieferich condition.
