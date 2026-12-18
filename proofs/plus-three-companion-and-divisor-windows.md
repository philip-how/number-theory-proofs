# Two structured prime ranges beyond the ordinary square cutoff for fixed +3

*AI-assisted proof note for [Erdős #1102](https://www.erdosproblems.com/1102). Both results concern actual divisors in specified ranges. Neither forces a generic large prime-square divisor into those ranges.*

Write \(d_p=\operatorname{ord}_p(2)\), and call \(p>3\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). Work with \(X<n\le2X\).

## 1. A size window for the tame order, without restricting the wild digit

Put \(\delta_F=1-(1+\log\log 2)/\log 2\) and \(F(u)=(\log u)^{\delta_F}(\log\log u)^{3/2}\) for large \(u\). In a prime band \(P<p\le2P\), the number of primes with \(d_p\in[D,cD]\) for fixed \(c>1\) is
\[
 O_c\left(\frac{P}{\log P\,F(\min(D,P/D))}\right),
 \tag{1}
\]
when the argument of \(F\) grows. This applies to any divisor of \(p-1\) in \([D,cD]\) in place of \(d_p\). For \(D\le\sqrt P\), apply [Ford's Theorem 6 and the doubling-window case of Theorem 1](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf) to the shifted primes \(p-1\). Otherwise apply it to the complementary divisor, which lies in a bounded number of doubling intervals at scale \(P/D\). Increasing the upper argument of the counting function by a constant allows the threshold \(y\le\sqrt x\) at the overlap of the two cases.

If \(p>2X\) is ordinary, the order modulo \(p^2\) is \(p\,d_p>X\), so it contributes at most one square-hit exponent in the row interval. This bound does not depend on the actual wild phase. For \(D\asymp X^\beta\), \(0<\beta<1\) fixed, dyadically summing (1) shows that on density-one integer rows this branch of actual squares is absent through
\[
 2X<p\le o\bigl(X(\log X)^{1+\delta_F}(\log\log X)^{3/2}\bigr).
\]
Here and below the little-oh denotes any upper cutoff of that size. For relative-density-one prime rows use instead \(o(X(\log X)^{\delta_F}(\log\log X)^{3/2})\), because the row count is of order \(X/\log X\). For \(D\asymp X\) on integer rows, discard the first \(O(X\sqrt{\log X})\) prime heights trivially, at an \(o(X)\) row cost. The complementary divisor has scale \(P/X\) in the rest of the range. Up to any fixed polylogarithmic multiplier of \(X\), its Ford factor is bounded below by a constant times \((\log\log X)^{\delta_F}(\log\log\log X)^{3/2}\). This gives clearance for that branch through \(o(X\log X(\log\log X)^{\delta_F}(\log\log\log X)^{3/2})\). No corresponding gain is asserted for the comparable-order branch on prime rows.

## 2. Sparse companion cofactors, including residual index one

Let \(n\) be prime, and impose \(p=1+vn\) for a positive integer \(v\) in a prescribed menu \(\mathcal V\). If \(p\mid 2^n+3\), raising \(2^n\equiv-3\bmod p\) to \(v\) gives
\[
                            p\mid(-3)^v-1 .
\]
For each \(v\), the logarithmic height of this nonzero marker is \(O(v)\); each \(p>X\) dividing it determines at most one \(n\). Thus all actual prime factors (and hence squares of either kind) in this branch through \(p\le Y\) hit at most
\[
 O\left(\frac1{\log X}\sum_{\substack{v\in\mathcal V\\v\le2Y/X}}v\right)
\]
prime rows. The full menu gives \(o(X^{3/2})\) as in the [high residual-index note's related argument](plus-three-high-residual-index-exclusions.md). Here one can thin the companion \(v=(p-1)/n\) rather than the residual index \((p-1)/d_p\); in particular residual index one is allowed.

- If \(v\) is supported on a fixed \(s\)-prime alphabet, the number of \(v\) in a doubling interval at height \(V\) is \(O((\log(2V))^{s-1})\), by fixing the other \(s-1\) exponents. Thus this branch is absent on relative-density-one prime rows through \(o(X^2/(\log X)^{s-1})\). A power of 2 alone reaches \(o(X^2)\).
- If \(v=bw^k\), with \(b\) and \(k\ge2\) fixed, the sum of heights through \(V\) is \(O(V^{1+1/k})\). The corresponding cutoff is \(o(X^{1+k/(k+1)})\). Fixed \(b\) times a prime instead gives \(o(X^{3/2}\sqrt{\log X})\); \(b\) can be taken even to avoid the trivial parity conflict at odd \(n\).
- If \(v\) merely has a divisor \(u\ge W\) in a sparse set with \(\#\{u\le V\}=O(V^\vartheta)\), \(0\le\vartheta<1\), summing \(V/u\) gives \(O(VW^{\vartheta-1})\) admissible \(v\) up to \(V\). The cutoff is \(o(X^{3/2}W^{(1-\vartheta)/2})\). For example \(u\) can be a large \(k\)-th power, with no condition on the remaining part of \(v\).

The marker extends to \(p=a+v(n-h)\) for fixed signed \(a,h\), by replacing it with the numerator of \((-3)^v-2^{hv+1-a}\) (when nonzero). At an ordinary square hit its corresponding ratio satisfies the exact congruence
\[
 (-3)^v\,2^{-hv+a-1}\equiv 1+p\,q_p(2)\pmod{p^2},
 \qquad q_p(2)=(2^{p-1}-1)/p\bmod p.
\]
Thus the compressed marker has exactly first depth, not second depth, at such a prime. One cannot double its logarithmic square-divisor budget on the strength of the original square hit.

## 3. Very large prime factors of a shifted prime

A direct two-linear-form upper sieve gives another phase-free branch. For fixed \(a\ne0\), the primes \(p\in[P,2P]\) with \(p-a=vq\), \(q\) prime, \(v\le V=P^{o(1)}\), number
\[
                      O_a\!\left(\frac{P\log(2V)}{\log^2 P}\right).
\]
For each \(v\), sieve the linear forms \(q\) and \(vq+a\) on an interval of length \(O(P/v)\). If the two forms have a fixed common prime divisor there are at most the fixed-size exceptional prime values or no solutions. Otherwise the standard Selberg upper bound is
\(O_a((P/v)(v/\varphi(v))/\log^2(P/v))\): away from primes dividing \(av\), the two roots are distinct, and the product of local adjustments is \(O_a(v/\varphi(v))\). Now sum \(\sum_{v\le V}1/\varphi(v)\ll\log(2V)\). This concerns \(p-a\), not the index of \(2\) at \(p\).

If \(V\le(\log P)^A\) for fixed \(A\), the one-row-per-ordinary-prime argument gives clearance of this branch on density-one integer rows through \(o(X\log^2 X/\log\log X)\), and on relative-density-one prime rows through \(o(X\log X/\log\log X)\); use \(p>2X\) and sum the dyadic bounds. More generally \(V\le\exp((\log P)^\tau)\), \(0<\tau<1\), permits cutoffs \(o(X\log^{2-\tau}X)\) and \(o(X\log^{1-\tau}X)\), respectively. No conclusion for shifted primes without these very large prime factors follows.
