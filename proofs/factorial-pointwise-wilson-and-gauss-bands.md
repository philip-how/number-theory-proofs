# Pointwise logarithmic prime-divisor bands for shifted factorials

*AI-assisted proof note. These are exclusions for actual divisors at specified offsets, stronger there than an averaged corridor bound. The unrestricted factorial square-divisor questions remain open.*

Fix a nonzero integer \(c\). For sufficiently large primes \(p\), the following rules hold at physical rows \(0\le n<p\), with any fixed \(\varepsilon>0\).

- **Endpoint:** if \(h=p-1-n\le (1-\varepsilon)\log p/\log_2p\), then \(p\nmid n!+c\) except for \((c,h)=(1,0),(-1,1)\). In those cases actual squares are characterized by \(W_p=0,1\bmod p\), respectively.
- **Midpoint:** put \(m=(p-1)/2\). If \(|n-m|\le(1/2-\varepsilon)\log p/\log_2p\), then \(p\nmid n!+c\) except possibly at \(n=m,c=\pm1\) or \(n=m-1,c=\pm2\), with \(p\equiv3\bmod4\). The square tests in the two cases are \(W_p+2q_p(2)=0,2\bmod p\), respectively, in addition to the indicated tame sign.
- **Lower quarter:** for \(p\equiv1\bmod4\), put \(m=(p-1)/4\) and choose \(p=a^2+b^2\) with \(a\) odd and \(b>0\) even. There is no divisor \(p\mid n!+c\) in
\[
       -(1/4-\varepsilon)\frac{\log p}{\log_2p}
             \le n-m\le(1/2-\varepsilon)\frac{\log p}{\log_2p},
\]
except possibly \(n=m-1\) on the fixed trace line \(b=8/c^2\). The upper quarter has the reflected strip and at most finitely many exceptional pairs of offset and trace for each fixed \(c\). Such fixed trace conditions leave \(O_c(\sqrt X)\) possible primes through \(X\).

Here \(W_p=((p-1)!+1)/p\) and \(q_p(2)=(2^{p-1}-1)/p\).

## Endpoint and exact Wilson lift

For \(p>h\), with \(H_h=\sum_{i=1}^h1/i\), Wilson reflection gives
\[
 (p-1-h)!\equiv (-1)^{h+1}(h!)^{-1}
                       \{1+p(H_h-W_p)\}\pmod{p^2}.
\]
Thus \(p\mid c h!-(-1)^h\). In the stated range this marker has absolute value \(<p\) for large \(p\), so it must vanish. For integral \(c\) only the two stated cases can do so, and the lift gives exactly \(W_p=H_h\). More generally, for fixed rational \(c\) at the normalized endpoint \(c=(-1)^h/h!\), there is an exact all-depth formula: write
\[
 E_h=\frac{1-\prod_{i=1}^h(1-p/i)}{p}.
\]
Then \(v_p((p-1-h)!+c)=1+v_p(W_p-E_h)\), since the omitted denominator is a unit. For a fixed \(p\), at most one of the normalized endpoints \(0\le h\le(1-\varepsilon)\log p\) can hit modulo \(p^2\). For distinct \(i<j\) in this range, \(H_j-H_i>0\) has numerator bounded by \(\operatorname{lcm}(1,\ldots,j)H_j<p\) for large \(p\), using \(\log\operatorname{lcm}(1,\ldots,j)\sim j\).

## Midpoint

Wilson gives \((m!)^2\equiv\sigma=(-1)^{m+1}\bmod p\). For \(k\ge1\), put \(A_k=\prod_{i=1}^k(2i-1)\). The ratios to \(m!\) at \(m+k\) and \(m-k\) are, respectively, \(A_k/2^k\) and \((-1)^k2^k/A_k\) modulo \(p\). Squaring the target relation gives respective markers \(c^2 4^k-\sigma A_k^2\) and \(c^2 A_k^2-\sigma4^k\). Their logarithmic height is \((2+o(1))k\log k\). The forward marker is never zero by parity; the backward one can vanish only for \(k=1,c=\pm2,\sigma=1\), since \(A_k\) is odd and has an odd prime factor when \(k>1\). At the center, the exact zero marker \(c^2-\sigma\) forces \(c=\pm1,\sigma=1\). In the stated range all nonzero markers have magnitude \(<p\).

For \(\sigma=1\) the reflection mod \(p^2\) gives \((m!)^2\equiv1+p(H_m-W_p)\). Also \(H_m\equiv-2q_p(2)\bmod p\), by reducing \((2^p-2)/p=\sum_{k=1}^{p-1}\binom pk/p\) with the alternating reciprocal congruence. Thus at the center the tame sign lifts exactly at \(W_p+2q_p(2)=0\). At \(m-1\), \(1/m\equiv-2(1+p)\bmod p^2\), so the target \(c=\pm2\) lifts exactly when \(m!\equiv(c/2)(1-p)\bmod p^2\), giving \(W_p+2q_p(2)=2\). In both cases the square determines the lift of the actual tame sign uniquely for odd \(p\). These criteria in particular exclude simultaneous square hits at the two midpoint exceptions for one odd prime. A Wilson-prime endpoint and an exact-center square at that prime would require \(q_p(2)=0\).

## Quarter trace

Use the [Gauss binomial formula](https://www.impan.pl/shop/en/publication/transaction/download/product/83968) \(\binom{2m}{m}\equiv\pm2a\bmod p\). Wilson gives \(((2m)!)^2\equiv-1\bmod p\), so \((m!)^4\equiv1/(4b^2)\) and \((m!)^2\equiv\pm1/(2b)\bmod p\). For a forward offset \(k\ge0\), put \(A_k=\prod_{i=1}^k(4i-1)\); the ratio is \(A_k/4^k\). For a backward offset \(k\ge1\), put \(A'_k=\prod_{i=0}^{k-1}(4i+1)\); the ratio is \((-1)^k4^k/A'_k\). The squared target markers are
\[
       2b\,c^2 4^{2k}\mp A_k^2,\qquad
       2b\,c^2(A'_k)^2\mp4^{2k},
\]
respectively. In the forward marker, the factor \(b\ll\sqrt p\) multiplies only the exponential \(4^{2k}\), while \(A_k^2\) has logarithmic height \((2+o(1))k\log k\). This permits the larger forward strip. In the backward one \(b\) multiplies the growing factorial product, giving the stated \(1/4\) constant. Parity excludes a zero forward marker; an odd factor of \(A'_k\) excludes a zero backward marker for \(k\ge2\). For \(k=1\) a zero gives exactly the trace condition stated.

Reflection takes the upper-quarter target to the lower-quarter reciprocal target \(\pm1/c\) modulo \(p\), except at the fixed primes dividing \(c\). The cleared forward marker can vanish only when \(4^{2k}\mid c^2\); the cleared backward marker only when \((A'_k)^2\mid c^2\), since \(A'_k\) is odd. In both cases \(k\) is bounded in terms of \(c\) and equality determines \(b\). These arguments extend the pointwise component of [the averaged factorial corridors](factorial-jacobi-corridors.md); they leave all sufficiently distant singleton contacts open.
