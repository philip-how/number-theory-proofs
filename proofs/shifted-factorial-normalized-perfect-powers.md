# Perfect powers after normalizing a shifted factorial

*AI-assisted proof note, 16 December 2026. This rules out some possible cofactors, not general squared prime divisors. For \(C=1\), the classical arguments of [Erdős and Obláth](https://www.renyi.hu/~p_erdos/1937-09.pdf) already treat the odd-exponent obstruction; the point here is uniformity after removing a possibly moving factorial divisor.*

Let \(C\mid n!\) be positive and \(F=n!/C\), and fix \(0<\delta<1/4\). For all sufficiently large \(n\), uniformly for
\[
 \log C\le(1/4-\delta)\log(n!),
\]
the following statements hold.

* \(F-1\) is not a perfect power of exponent at least two.
* \(F+1\) is not a perfect power with an odd prime in its exponent, nor with exponent divisible by \(8\).
* The fourth-power case for \(F+1\) is impossible under the additional condition
\[
 \log C-2\!\sum_{p\equiv1\bmod4}v_p(C)\log p
 \le(\log 2-\mathcal C-\epsilon)n
 \quad\text{for fixed }\epsilon>0,\qquad
 \mathcal C=-\frac{L'}{L}(1,\chi_4)-2\!\sum_{p\equiv3\bmod4}\frac{\log p}{p^2-1}<0.
\]

In particular, for each fixed nonzero integer \(c\), the normalized shifted factorial \((n!+c)/|c|\) is not a perfect power of exponent at least three for large \(n\); for \(c<0\) it is not a square either. For a negative shift this means that if its normalized value has just one distinct prime divisor then that prime has valuation one. An arbitrary nonsquarefree row can still have several distinct primes, and the argument does not exclude it.

## Cyclotomic mass

Put \(V=\log(n!)\). If \(F=y^\ell-1\) or \(F=y^\ell+1\) with \(\ell\) an odd prime, the factor
\[
 \frac{y^\ell-1}{y-1}\quad\text{or}\quad
 \frac{y^\ell+1}{y+1}
\]
has logarithm \((1-1/\ell)\log F+O(1)\), uniformly for \(y\ge2,\ \ell\ge3\). Its prime divisors other than \(\ell\) lie in \(1\bmod\ell\) (in the plus case their order is \(2\ell\), and the factor is odd). Thus its logarithm is at most
\[
 n\sum_{\substack{p\le n\\p\equiv1\bmod\ell}}\frac{\log p}{p-1}+O(n).
\]
Here one may use the actual factorial valuations for the \(O(n)\) contribution of \(\ell\); removing \(C\) only decreases available valuations. For \(\ell\le C_1\log n\), the displayed progression sum is \(\frac{\log n}{\ell-1}+o(\log n)\) uniformly: split at \(\exp(\sqrt{\log n})\), and above it apply Siegel–Walfisz and partial summation. For \(\ell>C_1\log n\), counting all integers \(\ell j+1\) instead of primes bounds the sum by \((\log n)(1+\log n)/\ell\); choose \(C_1\) large. The required mass is at least \((1-1/\ell)(3/4+\delta)V+O(1)\), exceeding the available mass uniformly, even at \(\ell=3\). This excludes odd prime exponents for either sign.

For \(F=y^2+1\) there are no odd prime divisors \(3\bmod4\). The factorial mass in that progression is \((1/2+o(1))V\), so \(C\) would have to absorb it all. This proves the negative-sign assertion for even exponents. For a positive-sign pure dyadic exponent \(2^j\ge8\), use the factor \(y^{2^{j-1}}+1\). Its logarithm is greater than \(\frac12\log F\); every odd prime factor is \(1\bmod 2^j\), and the 2-adic valuation is at most one. The same uniform progression estimates give available mass at most \((1/4+o(1))V+O(1)\) when \(2^j\le C_1\log n\), and less for larger moduli by the integer progression bound. Since \(\log F\ge(3/4+\delta)V\), this is impossible.

## Fourth powers and the signed factorial bias

In the remaining case \(F=y^4-1\), the factor \(y^2+1\) has logarithm greater than \(\frac12\log F\), uses only odd primes \(1\bmod4\), and has 2-adic valuation at most one. Write \(S_1(N)=\sum_{p\equiv1\bmod4}v_p(N)\log p\). The signed factorial calculation in [the factorial difference proof](factorial-power-difference-common-divisor.md#3-fourth-powers) gives
\[
 S_1(n!)=\frac V2-\frac{\log2-\mathcal C}2n+o(n).
\]
In detail the signed sum of \(\chi_4(p)v_p(n!)\log p\) divided by \(n\) tends to \(\sum_p\chi_4(p)\log p/(p-1)\); separate first powers as a Riemann sum in the signed Chebyshev function and apply dominated convergence to higher powers. The Euler product gives the displayed \(\mathcal C\), and the alternating derivative series has \(L'(1,\chi_4)>0\). Hence
\[
 (V-\log C)/2<\log(y^2+1)\le S_1(n!)-S_1(C)+\log2,
\]
which forces \(\log C-2S_1(C)\ge(\log2-\mathcal C+o(1))n\). This contradicts the stated fourth-power hypothesis.

For fixed \(c\) take \(C=|c|\), which divides \(n!\) for large \(n\); both size conditions then hold. More generally, if \(n!+c=Dm^k\) with fixed positive \(D\), comparing valuations at primes dividing \(cD\) for large \(n\) forces \(D\mid |c|\) and \(|c|/D\) to be a \(k\)-th power. Thus the same exclusions apply to this fixed-cofactor representation. Nothing here rules out that \(p^2\) divides a normalized shifted factorial together with another, growing, factor.
