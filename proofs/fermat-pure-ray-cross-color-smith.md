# Exact \(r\)-adic Smith invariants across dyadic colors and pure prime-power layers

*AI-assisted proof note. This is a theorem about actual cyclotomic layers and their local digits at the rank prime \(r\). It does not exclude a distinct square owner in each layer at other primes.*

Let \(S=\{s_1<\cdots<s_m\}\) be a fixed palette of nonnegative dyadic colors, \(d_s=2^s\), \(A_s=2^{d_s}\), and \(r\) a sufficiently large odd prime. Write \(h=v_r(2^{r-1}-1)\). For \(1\le j\le m\), define
\[
 H_{j,s}=\Phi_{2d_s r^j}(2)=\frac{1+A_s^{r^j}}{1+A_s^{r^{j-1}}}.
\]
Then \((\log_r H_{j,s})_{j,s}\) has exact Smith valuations
\[
 \mu_k=kh+\frac{k(k-1)}2,\qquad k=1,\ldots,m.
\]
After dividing row \(j\) by \(r^{h+j-1}\), its Smith valuations are \(\mu_0,\mu_1,\ldots,\mu_{m-1}\), with \(\mu_0=0\). After dividing instead by \(r^j\), they are \(h-1+\mu_{k-1}\). These statements are uniform for the first \(m\) consecutive colors with \(m\le(1-\varepsilon)\log_2\log r\). On a prime dyad \(r\in[R,2R]\), for all but \(o(R/\log R)\) primes one can take \(m=\lfloor\log_2R-(1+\varepsilon)\log_2\log R\rfloor\).

When \(r\nmid A_s+1\), the displayed integer quotient has only primitive factors at \(2d_s r^j\). An imprimitive prime must divide the index; it cannot be 2, and if it were \(r\), the ordinary order at \(r\) would have to be \(2d_s\), contrary to \(r\nmid A_s+1\). Thus all prime factors from distinct cells have distinct exact-rank labels.

## The jet determinant

Formally let \(g_s(Z)=\log((1+A_s\exp(d_s Z))/(1+A_s))\). Its \(k\)-th derivative at zero is the rational number
\[
 d_s^k\sum_{\ell\ge1}(-1)^{\ell-1}\ell^{k-1} A_s^\ell,
\]
where the sum converges \(2\)-adically and agrees with the usual rational logarithmic derivative. Factoring \(d_s^k A_s\), the \(\ell=1\) term is odd and all others are even. Thus the \(2\)-adic valuation of entry \(k,s\) is exactly \(k s+d_s\). The determinant of the first \(m\) derivatives has a unique least-valuation permutation, pairing increasing \(s_j\) with decreasing \(k=m+1-j\), by strict rearrangement. In particular the determinant is nonzero, with exact valuation \(\sum_j(d_{s_j}+(m+1-j)s_j)\).

Away from finitely many \(r\) the determinant is an \(r\)-unit. Dividing row \(k\) by \(k!\) and making the lower unitriangular change \(Z=\log(1+X)\) gives the same unit property for the first \(m\) Taylor coefficients of
\[
 G_s(X)=\log\bigl((1+A_s(1+X)^{d_s})/(1+A_s)\bigr).
\]

## Newton evaluation and row differences

Set \(x_j=2^{r^j-1}-1\), including \(x_0=0\). By LTE, \(v_r(x_j-x_i)=h+i\) for \(i<j\). Since \(r^j-1\) is a multiple of \(r-1\), these are actual coordinates in the domain of the \(r\)-adic logarithm. The cumulative layer log matrix is \((G_s(x_j))_{j,s}\); taking consecutive row differences gives the layer logs.

Use Newton polynomials \(P_k(X)=\prod_{i<k}(X-x_i)\) for \(k\ge1\). The divided-difference matrix at \(x_0,\ldots,x_k\) is integral and reduces to the first \(m\) Taylor coefficients of \(G_s\) modulo \(r\). In fact the divided difference of \(X^\ell\) is zero for \(\ell<k\), and otherwise is the complete homogeneous symmetric polynomial of degree \(\ell-k\) in the nodes, of valuation at least \((\ell-k)h\). The coefficient of \(X^\ell\) in \(G_s\) has valuation at least \(-\lfloor\log_r\ell\rfloor\), by expanding the log of an integral polynomial with constant term 1. For \(\ell>k\) and \(r>m+2\), the two bounds give valuation at least 1, tending to infinity. Thus the divided-difference matrix is invertible over \(\mathbb Z_r\). Each nonzero entry \(P_k(x_j)\), \(j\ge k\), has exact valuation \(\mu_k\). Dividing the columns by these powers leaves a lower triangular matrix with unit diagonal, proving the first Smith statement.

For the normalized statement use \(P_k(x_j)-P_k(x_{j-1})\). After factoring \(x_j-x_{j-1}\), of valuation \(h+j-1\), telescope the product difference. For \(j\ge k\) the term omitting \(i=k-1\) is nonzero and has uniquely lowest valuation \(\mu_{k-1}\); all other nonzero terms omit a smaller \(i\) and have strictly larger valuation. The new matrix is again lower triangular with unit diagonal after the indicated row normalization and division of its columns by \(r^{\mu_{k-1}}\). Dividing rows by \(r^j\) instead leaves a common factor \(r^{h-1}\).

## Growing palettes and an actual support consequence

For the first \(m\) consecutive colors multiply column \(s\) of the derivative matrix by \((1+A_s)^m\). The result is integral: the \(k\)-th derivative has denominator \((1+A_s)^k\), with numerator given by an Eulerian polynomial times \(d_s^k A_s\). Its Eulerian coefficient mass is at most \((k-1)!\). The nonzero integral determinant, multiplied by the seed denominator product, has log absolute value \(O(m2^m+m^3+m^2\log m)\) by the determinant expansion or Hadamard's bound. This proves the uniform all-\(r\) assertion when the log bound is \(o(\log r)\). With \(m\) fixed on a prime dyad and \(m2^m=o(R)\), at most \(O((m2^m+m^3+m^2\log m)/\log R)\) primes in the dyad divide that same nonzero integer, proving the density-one assertion. No squarefree seed assumption is used.

For an actual factorization decompose \(H_{j,s}=W_{j,s}O_{j,s}\), where \(W_{j,s}\) contains precisely the higher-multiplicity primes to their full exponents. These primes are genuinely base-2 Wieferich by the exact primitive rank and LTE. Both factors lie in \(1+r^j\mathbb Z_r\), so use the individually integral normalization \(r^{-j}\log_r\), not the possibly stronger normalization of the total product. Put \(B=h+\mu_{m-1}\). Omitting any factor \(p\) with \(v_r(p-1)\ge j+B\) does not change this matrix modulo \(r^B\). Any perturbation at this precision preserves the total Smith list, since \(B\) strictly exceeds its largest valuation.

Consequently if the normalized log matrix of the retained \(O\)-factors is congruent modulo \(r^B\) to an integral matrix of rank \(u\), then the support of retained repeated factors has a matching of size at least \(m-u\) across depths and colors. Indeed the retained square-factor log matrix has rank at least \(m-u\), by subtracting the hypothesized rank-\(u\) representative from a full-rank total. A nonzero minor certifies the matching. This is conditional on the ordinary-factor matrix bound, not an unconditional supply of square witnesses.

For illustration, exact modular Smith calculations with \(m=4\) gave \((1,3,6,10)\) at \(r=37\), and \((2,5,9,14)\) at \(r=3511\). No integer factorization is necessary to verify the local matrices. The square map is an automorphism of \(1+r^j\mathbb Z_r\) for odd \(r\), so the local constraints alone cannot separate square units from arbitrary units or disprove an unrestricted square cover.
