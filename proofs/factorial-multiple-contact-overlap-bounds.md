# Multiple-contact bounds for shifted factorial factors

*AI-assisted proof note, 19 December 2026. These are unconditional restrictions on common divisors and shared endpoint witnesses. They do not rule out a prime square occurring in a single row.*

## Common divisors across many factorial rows

Fix \(U>1\) and a finite set \(C_0\) of nonzero integer shifts. Take \(r\ge2\) distinct labels \((n_i,c_i)\) with \(N\le n_i\le U N\), \(c_i\in C_0\), and let \(G_0=\gcd_i(n_i!+c_i)\), taking a positive gcd. Let \(Q\) be the least positive integer such that
\[
                              \binom{r+Q}{Q}\ \ge\ 2\log N .
\]
Then uniformly in the labels and in \(r\),
\[
                             \log G_0\ll_{U,C_0} NQ.             \tag{1}
\]
For fixed \(r\) this gives \(O_{r,U,C_0}(N(\log N)^{1/r})\). For every fixed \(\varepsilon>0\), \(r\ge(\log N)^\varepsilon\) gives \(O_{\varepsilon,U,C_0}(N)\), since then a fixed \(Q>1/\varepsilon\) suffices. The two-row case specializes to the [existing normalized-product bound](factorial-exact-once-matchings.md#1-separating-common-prime-factors).

If two labels use the same index then \(G_0\) divides a nonzero fixed difference. If two indices have gap at most \(N^{3/5}\), the transfer marker \(c_i\prod_{n_i<j\le n_k}j-c_k\) is nonzero for large \(N\) and divisible by \(G_0\). Its logarithmic size is \(O_{U,C_0}(N^{3/5}\log N)=o(N)\). We may otherwise assume distinct indices sorted with each successive gap larger than \(N^{3/5}\).

For \(\mathbf v\in\mathbb Z_{\ge0}^r\) with \(\sum v_i\le Q\), put \(L(\mathbf v)=\sum v_i n_i\). The \(\binom{r+Q}{Q}\) values lie in \([0,UNQ]\), so two (allowing a tie) have difference at most \(O_U(NQ/\log N)\). Their difference vector \(\mathbf m\ne0\) satisfies
\[
             \sum_i|m_i|\le2Q,\qquad
                 \left|\sum_i m_i n_i\right|\ll_U NQ/\log N.
\]
Take \(P_+=\prod_i(n_i!)^{\max(m_i,0)}\), \(P_-=\prod_i(n_i!)^{\max(-m_i,0)}\), divide both by their gcd, and call the reduced numerator and denominator \(A,B\). Put \(\gamma_\pm=\prod_i(-c_i)^{\max(\pm m_i,0)}\). From \(B P_+=A P_-\) we obtain \(G_0\mid B\gamma_+-A\gamma_-\); no inversion modulo \(G_0\) is needed. This integer is nonzero: a prime between the largest index in the support of \(\mathbf m\) and its predecessor among the selected indices exists by the [Baker–Harman–Pintz short-interval theorem](https://academic.oup.com/plms/article-abstract/83/3/532/1479119), and occurs only on one side of the reduced factorial ratio; it divides none of the fixed shifts. For large \(N\) the support cannot consist only of the very first index, since \(Q=O(\sqrt{\log N})\) for \(r\ge2\) and a one-index nonzero sum has magnitude at least \(N\).

Legendre's formula gives
\[
 \left|\sum_i m_i v_\ell(n_i!)\right|
 \le \frac{|\sum_i m_i n_i|}{\ell-1}
       +O_U\!\left(Q\left(1+\frac{\log N}{\log\ell}\right)\right).
\]
After summing with weight \(\log\ell\) over \(\ell\le UN\), Mertens and the Chebyshev bounds give \(\log A+\log B\ll_U NQ\); also \(\log|\gamma_\pm|\ll_{C_0}Q\). This proves (1) for the whole shared divisor at once, not merely for each one of its prime powers.

## Repeating an endpoint gap: an integral divided difference

In the [endpoint aperture argument](factorial-endpoint-averaged-prime-aperture.md), a common prime of two same-parity complement buckets \(z,z+h\), with \(h\) even and \(p\) away from the fixed shift, must satisfy
\[
                         P_h(z)\equiv1\bmod p,\qquad
                   P_h(Z)=\prod_{j=1}^h(Z+j).
\]
If a prime shares all the bucket pairs \((s+t_i,s+t_i+h)\) for distinct \(t_0,\ldots,t_d\), it therefore divides the divided difference of \(P_h\) on \(s+t_i\), provided the \(t_i\)'s are distinct modulo \(p\) and \(1\le d\le h\). The divided difference is an integer polynomial in \(s\): that of \(Z^m\) is zero for \(m<d\), and the complete homogeneous polynomial of degree \(m-d\) in the nodes otherwise. Thus its usual rational formula can be reduced modulo \(p\) (the divided difference of a constant is zero). For positive endpoints and \(s_{\max}=s+\max t_i\), it has absolute value at most
\[
                          \binom{h}{d}(s_{\max}+h)^{h-d}
\]
by the real divided-difference mean-value theorem and the differentiated product. If the offsets are symmetric about the midpoint of the smallest and largest offsets and \(d\) is odd, this polynomial is odd under reflection about
\[
                          s=-\frac{h+1+\min t_i+\max t_i}{2}.
\]
Indeed \(P_h(-z-h-1)=P_h(z)\) for even \(h\), and reversing the affine sign contributes \((-1)^d\) to the divided difference. Dividing by the corresponding primitive integral linear factor is therefore possible in \(\mathbb Z[s]\). Provided \(p\) is coprime to that factor, it divides the quotient, which saves a factor of order \(s\) near the endpoint.

In the aperture scaling \(s\asymp\sqrt X,\ p\asymp X,\ h\asymp X^{1/4}\), and for fixed \(d\) with \(\max |t_i|=O(h)\), the coefficient-size bound saves
\[
                     (d/4+\mathbf1_{\text{symmetric},\ d\text{ odd}}/2)
                           \log X+O_d(1)
\]
relative to the ordinary pair marker's log budget \(h\log s+O(1)\). For example two copies of one gap save \(3/4\) of a \(\log X\) slot; successive equal gaps give the same result by repeated finite differences. The improvement is additive for fixed \(d\), not a proportional saving at the smoothing scale. Equal-gap patterns are not forced by the existing endpoint incidence estimates.

## Unsaturated common sets in the shortest ranges

A separate integer rounding excludes exact saturation of the pair budget at logarithmically growing gap. Suppose \(s^2/X=a/b+O(\Delta)\) with fixed coprime positive \(a,b\); the prospective \(v\) common primes satisfy \(p_i/X=1+O(\Delta)\), and \(v/s=O(\Delta)\). If \(v\) primes all divide \(P_{2v}(s)-1\), its quotient by their product is an odd integer and equals
\[
                                 (a/b)^v+O_{a,b}((a/b)^v v\Delta)
\]
when \(v\Delta=o(1)\). If \(b>1\), the distance of \((a/b)^v\) to the integers is at least \(b^{-v}\); if \(b=1\) and \(a\) is even, an odd quotient cannot approach the even value \(a^v\). In either case saturation is impossible if \(a^v v\Delta=o(1)\). For the critical endpoint \(a/b=4\), this applies up to \(v\le(1/\log4-\epsilon)\log\log X\) if \(\Delta\ll1/\log X\), and up to \(v\le(1/(4\log4)-\epsilon)\log X\) if \(\Delta\ll X^{-1/4}(\log X)^A\) for fixed \(A\). Again these gaps are much shorter than the aperture smoothing range.
