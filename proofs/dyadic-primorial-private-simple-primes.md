# Large private simple primes on primorial strides and prime-index blocks

*AI-assisted proof note. Uses independently checked effective ABC for individual simple-prime mass, and optionally the checked Effective Subspace Theorem for a slowly growing width gain. The supporting-prime sieve on a primorial stride is unconditional. The conclusion is an exact-once matching, not an exclusion of other square factors.*

Put
\[
 M=M_B=\prod_{\ell\le B,\ \ell\ \mathrm{prime}}
                \ell^{\lfloor2\log B/\log\ell\rfloor},
 \qquad g_N=\left(\frac{\log_3 N}{\log_2 N}\right)^{1/2}.
\]
Fix \(0<a<1\) and take \(B\to\infty\) with \(B\le(\log N)^a\); then \(M=N^{o(1)}\). There exist constants \(\kappa_a,\lambda_a>0\) with the following properties for the fixed shift \(2^n+3\).

1. In any exponent block \([N,N+H]\), with
\[
                 H\le \kappa_a (N M/g_N)^{2/3},
\]
take all \(n=M j\) in the block. Each selected \(2^n+3\) has a prime \(p>\lambda_a N\log B\) of exact valuation one, not dividing any other selected value.
2. If only **prime** parameters \(j\) are taken, the same statement holds through
\[
                 H\le \kappa_a (N M\log N/g_N)^{2/3}.
\]
3. Either width bound holds with \(g_N=1\) instead, thereby requiring no effective subspace input. For \(B=(\log N)^a\), the private prime cutoff is a positive constant times \(N\log\log N\) in all these cases.

For ordinary **prime exponents** \(n\) without a stride, the same enlargement by \((\log N)^{2/3}\) applies to the [private prime theorem for fixed shifted powers](dyadic-private-simple-primes-long-blocks.md): for fixed multiplicatively independent \(a_0,|c|\) and \(\epsilon>0\), all prime \(n\in[N,N+H]\) with \(H\le\kappa_{a_0,c,\epsilon}(N\log N/g_N)^{2/3}\), taking both signs \(a_0^n\pm c\), have private simple primes \(p>(1-\epsilon)N\log a_0\). Again \(g_N=1\) is allowed. These upper bounds for overlap do not need prime distribution beyond Brun–Titchmarsh. For abundance, checked Dirichlet RH gives the expected prime counts at widths comparable to the displayed bounds, since the parameter lengths are \(N^{2/3+o(1)}\) and the center is \(N^{1+o(1)}\).

## 1. Private factor mass at widened widths

Effective ABC gives simple-prime log mass \((1-o(1))N\log2\) in each selected \(2^n+3\), as in the [private prime theorem](dyadic-private-simple-primes-long-blocks.md). If two labels have lag \(h\ge1\), their common factor has logarithm
\[
 \ll \sqrt h\,\left(\frac{\log_3 h}{\log_2 h}\right)^{1/2}
\]
for large \(h\), or \(\ll\sqrt h\) by the elementary two-dimensional monomial argument. In a block of maximal stated width \(H=N^{2/3+o(1)}\), the maximum of this bound over \(h\le H\) is \(O(\sqrt H\,g_N)\); for very small lags use the elementary estimate, and for \(\sqrt H<h\le H\) the iterated-log ratios are comparable. Smaller blocks are contained in a block of the maximal width and cost no more.

The number of labels other than a given one is \(O(H/M)\) for integer parameters at the maximal width. For prime parameters Brun–Titchmarsh with modulus one in the interval of length \(H/M=N^{2/3+o(1)}\) improves this to \(O(H/(M\log N))\). Thus the total log weight a row can lose to other selected rows is
\[
    O\!\left(\frac{H^{3/2}g_N}{M}\right)
      \quad\text{or}\quad
    O\!\left(\frac{H^{3/2}g_N}{M\log N}\right),
\]
respectively. Indeed any simple prime dividing another label is charged in at least one pairwise gcd. Choosing \(\kappa_a\) small leaves at least \(\tfrac12N\log2\) in simple primes private against the entire batch. The elementary version is identical with \(g_N=1\). For prime exponents without the stride, use \(M=1\), count \(O(H/\log N)\) with both signs, and choose the width constant to lose at most \(\epsilon/2\) of the mass. The ordinary prime number theorem for the small prime cutoff then proves that assertion.

## 2. Small primes are sparser on the primorial stride

Let \(S_B(Y)\) be the set of primes up to \(Y\) that divide some \(2^{M j}+3\) with a positive integer parameter \(j\). These are permissible supports for the full stride, not just for the selected block. At odd \(p\) one necessarily has \(-3\in\langle2^M\bmod p\rangle\). The [uniform supporting-prime sieve in the primorial note](plus-three-primorial-polynomial-density-one.md#transfer-to-finite-samples), applying its singleton menu when the auxiliary \(q\le B\) divides \(M\), gives
\[
     \#\big(S_B(2P)\cap(P,2P]\big) \ll_a
                \frac{P}{\log P\,\log B}
\]
when \(P\) is between \(\sqrt Y/2\) and \(Y\asymp N\log B\). To spell out the uniformity: in this range \(\log P\asymp\log N\); the unconditional sieve may use auxiliary primes up to a fixed power of \(\log P\). For \(B\le(\log N)^a\), the log of the smaller of this bound and \(B\) is \(\gg_a\log B\). The exponent menu is the singleton \(\{0\}\) at each retained auxiliary prime and is independent of \(j\). Only this support upper bound is used, not the ordinary-square density result for parameter samples.

Summing dyadically and using the trivial \(O(\sqrt Y)\) log weight below \(\sqrt Y\) gives
\[
                      \sum_{p\in S_B(Y)}\log p \ll_a Y/\log B.
\]
Take \(Y=\lambda_a N\log B\) with \(\lambda_a>0\) sufficiently small compared with the implied constant. The total small-support log weight is then below the private simple factor mass of any label, leaving a private simple prime \(p>Y\) for every label. One can choose the primes independently because they are private to their own labels in the batch.

For \(B=(\log N)^a\), \(\log B=a\log\log N\). At maximal widths the selected interval contains \(H/M+O(1)\) integer parameters or \((1+o(1))H/(M\log(N/M))\) prime parameters under checked Dirichlet RH, and every one of these labels has the claimed private coordinate. No other prime factors, including isolated common-Wieferich or ordinary square factors of the same values, are excluded by this matching.
