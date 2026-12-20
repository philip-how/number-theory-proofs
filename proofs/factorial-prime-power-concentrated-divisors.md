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

## Sharp exponent uniformly over short intervals

One can in fact retain any \(\gamma>\gamma_0\) on **every** interval of polynomial length \(H\ge p^\delta\), even at the low end of the factorial table. More generally fix \(0<\alpha<1\) and suppose the number \(H\) of genuine steps satisfies \(H\ge\exp((\log p)^\alpha)\). Set \(D_p=\log p/\log H\). Uniformly in the location of the interval, the same lower bound holds with numerator \(H^{r/(r+1)}\exp(-O_{r,\alpha,\gamma}(D_p))\) and the sharp iterated-log exponent. In particular the exponential loss is constant on polynomial lengths, and is absorbed by an arbitrarily small extra iterated-log exponent when \(D_p=o(\log\log\log p)\).

We show the relevant uniform mean estimates on any integer interval of length \(H\) in \([1,p]\). Fix a small \(u>0\), take \(C=(\log\log p)^u\) and \(y=H^{1/C}\), and write each label \(j=ab\) with \(a\) its exact \(y\)-smooth part and \(b\) having no prime factor at most \(y\). Counting multiples of prime powers for primes at most \(Q=H/(\log p)^2\), each with an \(O(1)\) error, costs \(O(Q\log p)=o(H)\). Powers exceeding \(H\) can be counted just by this error. Primes above \(Q\) contribute \(O(D_p)\) factors to each label. Hence Mertens' estimate gives
\[
 \mathbb E_I\Omega(j)\le\log\log p+O(D_p),\qquad
 \mathbb E_I\Omega(b)\le\log C+O(D_p).
\tag{2}
\]

For \(a\le\sqrt H\), compare its exact frequency in \(I\) to its frequency among all \(j\le p\). The counts are counts of \(y\)-rough integers in the scaled intervals \(I/a\) and \([1,p/a]\), respectively. The dimension-one [fundamental lemma of the sieve](https://dms.umontreal.ca/~andrew/PDF/Book.To1.4.pdf), applied with a sufficiently large fixed sieve parameter and level \(y^s=H^{o(1)}\), bounds each such count above and below by constant multiples of its interval length divided by \(\log y\). The multiples error is \(H^{o(1)}\), negligible for lengths at least \(\sqrt H\). Thus the normalized local mass of each such \(a\) is at most a fixed constant times its normalized global mass. Since \(\Delta(a)\le\Delta(j)\), the global normal upper bound and the global mean bound transfer to the small-\(a\) part of the local distribution: its bad mass at the normal threshold is \(o(1)\), and its mean of \(\Delta(a)\) is \(O((\log\log p)^{5/2})\). The same Jensen argument as before bounds its contribution to \(\mathbb E_I\log\Delta(a)\) by \((\gamma'+o(1))\log\log\log p\) for any fixed \(\gamma'>\gamma_0\).

Here are bounds justifying the discarded tail. For any fixed positive integer \(s_0\), one has
\(\mathbb E_I(\log a)^{s_0}\ll_{s_0}(\log y)^{s_0}\).
Truncate the valuation sum at prime powers \(q^v\le Z=H^{1/(4s_0)}\). The fraction of labels divisible by the first omitted power of any \(q\le y\) is at most \(O(y/Z+y/H)\), negligible even after weighting by \((\log p)^{s_0}\). In the truncated moment expansion there are at most \(Z^{s_0}\) terms, each with normalized counting error \(O(1/H)\) and weight at most \((\log p)^{s_0}\). For the main term, divisibility by prime powers has the same joint frequencies as independent geometric valuations, with \(\Pr(v_q\ge v)=q^{-v}\). Their moments satisfy \(\mathbb E(v_q^j)\ll_j1/q\), and \(\sum_{q\le y}(\log q)^j/q\ll_j(\log y)^j\) for \(j\ge1\), giving the bound.

Also \(\mathbb E_I\Omega(j)^2\ll(\log\log p+D_p)^2\): primes above \(H^{1/16}\) contribute \(O(D_p)\) per label. For smaller primes truncate at powers \(H^{1/8}\); the omitted exceptional fraction is \(O(H^{-1/16})\) and the second-moment expansion with at most \(H^{1/4}\) terms has negligible floor error, as above. The geometric main term is \(O((\log\log p)^2)\). Markov's inequality gives \(\Pr_I(a>\sqrt H)\ll_{s_0}C^{-s_0}\). Hence Cauchy–Schwarz and \(\log\Delta(a)\le\Omega(j)\log2\) bound the contribution of this tail by
\(O_{s_0}(C^{-s_0/2}(\log\log p+D_p))=o(1)+O(D_p)\)
on choosing \(s_0>4/u\). All the floor and truncation errors are uniform for the stated stretched-log lower bound on \(H\).

Finally \(\Delta(ab)\le\tau(b)\Delta(a)\) by splitting each counted divisor between the two factors, so
\(\log\Delta(j)\le\log\Delta(a)+(\log2)\Omega(b)\). Take \(u\) sufficiently small in (2), and then \(\gamma'\) between \(\gamma_0\) and \(\gamma\), to obtain
\(\mathbb E_I\log\Delta(j)\le\gamma\log\log\log p+O(D_p)\).
This proves the asserted entropy improvement: in the candidate-factorization step use \(B\), the largest permitted label, instead of \(p\) **only** in \(L=r\log B-\log P\). All allowed factors are at most \(B\), while the product is still recovered using \(P<p^r\). The mean of \(\log(B/a_j)\) is bounded uniformly even for early intervals: for the label \(B-H+j\) it is at most \(\log(H/j)\), and the latter average is \(O(1)\) by Stirling's formula.
