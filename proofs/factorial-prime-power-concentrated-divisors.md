# Concentrated divisors sharpen factorial value-set bounds

*AI-assisted proof note. This concerns actual integer factorial residues modulo \(p^r\), not formal jets. It does not prove divergent square-divisor support or settle a fixed shift.*

Fix an integer \(r\ge2\), \(\eta>0\), and
\[
 \gamma>\gamma_0=\frac{\log2}{\log2+1/\log2-1}=0.6102495\ldots .
\]
For every prime \(p\) and interval of at least \(\eta p\) rows in \(0\le n<p\), the number \(m\) of distinct residues \(n!\bmod p^r\) satisfies
\[
 m\gg_{r,\eta,\gamma}
 \frac{p^{r/(r+1)}}
 {(\log p)^{(r-1)\log r/(r+1)}(\log\log p)^{\gamma(r-1)/(r+1)}}
\]
for large \(p\). In particular at square depth the two denominator exponents are \((\log2)/3\) and \(\gamma/3\). This improves the logarithmic exponent in the [prime-power walk bound](factorial-residues-prime-power-walks.md).

## Factorizations in narrow log intervals

Write \(\Delta(a)=\sup_u\#\{d\mid a:e^u<d\le e^{u+1}\}\). Let \(a_1,\ldots,a_r<p\) be one ordered factorization of \(P\). Any other ordered factorization \(x_1,\ldots,x_r<p\) can be obtained by assigning prime occurrences from the original factors (columns) to the new factors (rows). The first \(r-1\) columns can be assigned in at most \(r^{\sum_{j<r}\Omega(a_j)}\) ways. After any such choice, in each of the first \(r-1\) rows the contribution from the last column is a divisor of \(a_r\) constrained to a log interval of width at most
\[
 L=r\log p-\log P .
\]
Indeed each \(x_i\) lies in \([P/p^{r-1},p]\), and the contribution already assigned to its row is fixed. The last row's part of the final column is determined once the earlier rows' parts are known. Thus the number of ordered factorizations is at most
\[
 r^{\sum_{j<r}\Omega(a_j)}
 \big(C(1+L)\Delta(a_r)\big)^{r-1},
\tag{1}
\]
with an absolute \(C\) to cover closed endpoints. This holds for **every** representative factorization, not just a preferred one.

On any interval of \(\gg_\eta p\) labels, the mean of \(\Omega(a)\) is at most \(\log\log p+O_\eta(1)\) by summing prime-power multiples. Also, for every \(\gamma>\gamma_0\), the mean of \(\log\Delta(a)\) on such an interval is at most \(\gamma\log\log\log p+O_{\eta,\gamma}(1)\). To see this, choose an intermediate exponent between \(\gamma_0\) and \(\gamma\), and apply [de la Bretèche and Tenenbaum, Theorem 1.3](https://tenenb.perso.math.cnrs.fr/PPP/2maj-Delta.pdf), their density-one upper bound with that exponent. The remaining fraction \(u=o(1)\) contributes at most
\[
 u\log\!\left(C_\eta(\log\log p)^{5/2}/u\right)=o(\log\log\log p)
\]
by Jensen's inequality and their [mean bound, Theorem 1.1](https://tenenb.perso.math.cnrs.fr/PPP/MeanDeltaUp.pdf). This step uses the mean of the logarithm, not the logarithm of the unconditional mean.

## Entropy of actual residue walks

Make the usual directed graph on the \(m\) residues, with a distinct edge for each genuine consecutive step; its label is the multiplier \(j<p\). Add one distinguished closing edge, and let \(N\) be the total edge count, including that edge. The graph is balanced. Start with stationary vertex distribution \(d(v)/N\) and take \(r\) uniform outgoing edges, so each position is uniform over the \(N\) edges. The path entropy is at least \(r\log N-(r-1)\log m\). Reveal the endpoints and whether the closing edge occurred. This costs at most \(2\log m+\log2\). Probability of any closing edge is at most \(r/N\); on these paths the residual conditional entropy contributes \(O(r^2\log N/N)\).

On any other path the endpoints determine the integer product \(P<p^r\) of its actual labels, because its residue is their unit quotient. The labels uniquely specify the walk. Therefore (1) bounds the number of paths compatible with its endpoints for each realized choice of actual labels. Its probability-weighted logarithm is an upper bound on the remaining entropy. The expected contribution of the first \(r-1\) labels is at most \((r-1)\log r\,(\log\log p+O_\eta(1))\); that of the last label is at most \((r-1)\gamma\log\log\log p+O_{r,\eta,\gamma}(1)\). Restricting to paths without the closing edge can only decrease these expectations. Finally the contribution of \(L\) is \(O_{r,\eta}(1)\), since \(L=\sum_j\log(p/a_j)\), each actual label position has uniform marginal, and \(\sum_{1\le a<p}\log(p/a)=O(p)\). Use \(\log(1+L)\le L\) and \(N\gg_\eta p\). Adding the entropy bounds and exponentiating proves the result.

## Shorter intervals

Fix \(0<\eta,\delta<1\). The argument also works with \(N\ge p^\delta\) consecutive rows in \([\eta p,p-1]\), replacing the numerator by \(N^{r/(r+1)}\). Uniformly over such intervals the bound holds with \(\gamma=5/2\), by the short-interval mean \(\Delta\) bound of [de la Bretèche and Tenenbaum, Corollary 1.4 with \(F(t)=t\)](https://tenenb.perso.math.cnrs.fr/PPP/Delta(n%5Er).pdf) (take their parameter strictly below \(\delta\)). Here \(L=O_{r,\eta}(1)\). The local mean of \(\Omega\) is at most \(\log\log p+O_\delta(1)\): for primes \(q\le\sqrt N\), count powers at most \(N\) by their multiples, with at most one rounding error per power, and higher powers contribute at most \(O(\sqrt N\log p)=o(N)\) occurrences. Each label has only \(O_\delta(1)\) prime factors above \(\sqrt N\), counted with multiplicity.

For any prescribed length \(N=N(p)\ge p^\delta\), the sharper exponent \(\gamma>\gamma_0\) holds for all but \(o(p)\) of the eligible starts. Indeed the global sum of the excess of \(\log\Delta\) above \(\gamma'\log\log\log p\), for fixed \(\gamma_0<\gamma'<\gamma\), is \(o(p\log\log\log p)\) by the normal-order and mean argument. Each label is in at most \(N\) length-\(N\) windows. Summing the local mean excesses over starts, and using Markov's inequality, gives mean excess at most \((\gamma-\gamma')\log\log\log p\) at all but \(o(p)\) starts.
