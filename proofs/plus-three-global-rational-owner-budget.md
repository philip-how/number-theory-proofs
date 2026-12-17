# A global weighted budget for rational labels of square divisors of \(2^n+3\)

AI-assisted proof note. These are unconditional exclusions for specified rational-label cones, with no upper cutoff on the modulus or lifted order. They do not treat all labels and do not prove fixed-shift squarefree infinitude.

For any \(p>3\) for which \(p^2\mid2^n+3\) at some \(n\), write \(d_p=\operatorname{ord}_p(2)\), \(T_p=\operatorname{ord}_{p^2}(2)\), and \(r_p\) for the **least positive actual square-owner exponent**. All square-owner exponents form the single class \(r_p\bmod T_p\), and \(1\le r_p\le T_p<p^2\). For an ordinary prime \(p\), meaning \(q_p(2)\ne0\), one has \(T_p=pd_p\) and \(r_p\bmod p=q_p(3)/q_p(2)\). A nonordinary prime with an owner must be common Wieferich for \(2,3\), by the same Fermat-quotient identity; in that case \(T_p=d_p\). Its rational-label tests below refer to the least actual exponent, not an undefined quotient ratio.

## A short-numerator cone with a growing denominator

Uniformly for any fixed \(c<2\) and \(\epsilon>0\), the primes for which
\[
 b r_p\equiv a\pmod p,\qquad |a|\le c\log_2 p,\qquad 1\le b\le p^{1/3-\epsilon}
 \tag{1}
\]
satisfy the **global** bound
\[
 \sum_p \frac{\log(2r_p)}{r_p}<\infty. \tag{2}
\]
The sum in (2) is only over screened owner primes satisfying (1).

Indeed, work in \(P\le p<2P\), use envelopes \(|a|\le A\) and \(b\le B\), and write \(b r_p=a+jp\). For large \(P\), \(j<0\) is impossible, and \(j=0\) would give \(r_p\le A<c'\log_2 P\) for some \(c'<2\), hence \(0<2^{r_p}+3<p^2\). So \(j\ge1\). Reducing \(b r_p\) modulo \(p-1\) gives the nonzero integer marker
\[
 p\mid 2^{a+j}-(-3)^b,
\]
where powers of two in a negative exponent are cleared. The numerator is nonzero by multiplicative independence. In a winding dyad \(J\le j<2J\), there are \(O((A+1)BJ)\) markers of log-height \(O(A+B+J+1)\). Their product bounds the number of distinct dividing primes by
\[
 O\!\left(\frac{\min\{P,(A+1)BJ(A+B+J+1)\}}{\log P}\right).
\]
Since \(r_p\asymp pj/b\) and \(r_p<p^2\), each prime contributes \(O(B\log P/(PJ))\) to (2). Split the winding dyads at \(J_0=\sqrt{P/((A+1)B)}\), using the product bound below \(J_0\) and the plain prime bound above. The total contribution from \(P\le p<2P\) is at most
\[
 O\!\left(\frac{(A+1)B^2(A+B+1)\log P}{P}
          +\frac{\sqrt{A+1}\,B^{3/2}}{\sqrt P}\right).
 \tag{3}
\]
This is summable in prime dyads when \(A=O(\log P)\), \(B\ll P^{1/3-\epsilon}\). More generally (3) applies to the nonzero-winding subcone with \(A\ll P^u,\ B\ll P^v\), \(u+v<1/2,\ u+3v<1\), \(u,v\ge0\). Every fixed rational wild slope is included in (1) for sufficiently large \(p\).

## Denominators dividing the residual index: no denominator cutoff

There is another unrestricted-order cone with arbitrarily large denominators. Put \(k_p=(p-1)/d_p\). If
\[
 b\mid k_p,\qquad b r_p\equiv a\pmod p,\qquad |a|\le \tfrac14 b\log_2 p, \tag{4}
\]
then the owner primes again satisfy (2) over this cone.

In fact \(j=(br_p-a)/p\) satisfies \(j\equiv-a\bmod b\). Put \(h=(a+j)/b\). Then
\[
 r_p=ph-a(p-1)/b,\qquad r_p\equiv h\bmod d_p.
\]
The second identity uses \(b\mid k_p\). Thus \(p\mid2^h+3\) after clearing a negative exponent. Its nonzero numerator has size \(O(2^{|h|})\), forcing \(|h|\ge\log_2p-O(1)\). But \(h=r_p/p+a(p-1)/(bp)\) and the allowed error is at most \(\tfrac14\log_2p\), so \(h>0\) and \(r_p\asymp ph\) for large \(p\). For \(h\asymp H\) the count is \(O(\min(P,H^2)/\log P)\), by multiplying the markers \(2^h+3\). Each weight is \(O(\log P/(PH))\). Summing below and above \(H=\sqrt P\) gives \(O(P^{-1/2})\) per prime dyad. In particular (4) is eventually empty for common Wieferich owners, for which \(r_p\le d_p<p\).

## What the sum controls

A finite sum (2) gives \(\#\{p:r_p\le2X\}=o(X/\log X)\) within the screened families, by separating any finite prefix and bounding the remaining weights below by \(\gg\log X/X\). This counts singleton owners. For **all** screened primes, including common Wieferich primes if present, the total number of hits on \(X<n\le2X\) from \(T_p>\sqrt X\) is \(o(X/\log X)\): use \(O(1+X/T_p)\) per prime with \(r_p\le2X\), and
\[
 \log X \sum_{T_p>\sqrt X}\frac1{T_p}
 \ \ll\ \sum_{T_p>\sqrt X}\frac{\log(2r_p)}{r_p}=o(1).
\]
For repeated low-period hits with \(T_p\le\sqrt X\), Brun–Titchmarsh in any **fixed** reduced progression shows that the contribution from screened primes beyond a growing prime bound has vanishing upper relative proportion. Indeed the per-prime factor is \(O_M(1/\varphi(T_p/\gcd(T_p,M)))\) for progression modulus \(M\), and this is \(O_M(\log(2r_p)/r_p)\).

For the screened **ordinary** primes one can additionally choose a progression with a positive lower proportion of prime rows avoiding all screened hits. Take \(n\equiv-1\bmod M\), with \(M\) a common multiple of \(p(p-1)\) for odd \(p\le B_0\). Its local anchor is \(2^{-1}+3=7/2\), so it avoids small squares. For \(p>B_0\) ordinary and compatible, its compressed period is a multiple of \(p\operatorname{ord}_p(-6)\): the actual tame congruence requires \(-6\in\langle2^M\bmod p\rangle\). The corresponding totient-reciprocal tail tends to zero uniformly as \(B_0\) grows, since \(\operatorname{ord}_p(-6)\gg\log p\). Together with the high-period bound this proves the lower-proportion assertion. The uniform small-period argument uses ordinary lifting and is not claimed for common Wieferich primes in (1). In either case the unscreened labels remain uncontrolled.

## Sufficient input for the unrestricted ordinary problem

If (2) held for **all** actual ordinary owners of fixed \(2^n+3\), the same last argument would clear all ordinary squares on a positive lower proportion of prime rows in a fixed progression, without a lifted-order cutoff. For comparison only, a model with each ordinary supported prime's canonical lift \(j\) marginally uniform on \(0,\ldots,p-1\) does satisfy that budget almost surely, even without independence across primes. In fact \(r=\lambda+d_pj\), where \(1\le\lambda<d_p\) is its tame phase. For \(j\ge1\) the expectation is \(O((\log T_p)^2/T_p)\); the \(j=0\) term is \(O(\log\log p/(p\log p))\), as \(p\mid2^\lambda+3\) forces \(\lambda\gg\log p\). Both expectations sum, the first by the rank-two dyadic pool \(O(T^{3/5}/\log T)\). This is a model calculation, not an assertion about the actual fixed label distribution.


## Quantitative saving and the logarithmic denominator endpoint

In either cone as first stated, the sum of \(\log(2r_p)/r_p\) in a prime dyad \(p\asymp P\) is \(O(P^{-\omega})\) for some \(\omega>0\): one may take any \(\omega<3\epsilon/2\) in (1) and \(\omega=1/2\) in (4). Since \(r_p<p^2\), it follows that \(\sum_p r_p^{-1+\delta}<\infty\) for \(0<2\delta<\omega\). Consequently the singleton count with \(r_p\le2X\) is \(O(X^{1-\delta})\). The total number of incidences from \(T_p>\sqrt X\) is \(O(X^{1-\delta/2})\), using \(\sum_{T_p>\sqrt X}1/T_p\le X^{-\delta/2}\sum_p r_p^{-1+\delta}\).

At the endpoint of (1) there is also a logarithmic variant. In the winding dyad the marker depends on \(a+j\), not the individual pair \((a,j)\), so there are only \(O(B(A+J+1))\) distinct markers. Splitting the weighted dyadic sum at \(J_0=\sqrt{P/B}\) and expanding the product bound below \(J_0\) gives
\[
 O\!\left(
  \frac{B^2(A+1)(A+B+1)}{P}
  +\frac{B^2(A+B+1)\log P}{P}
  +\frac{B^{3/2}}{\sqrt P}\right).
\]
For \(A=O(\log P)\) and \(B\le P^{1/3}/(\log P)^\theta\), all three terms are summable in prime dyads for any \(\theta>2/3\). Thus the qualitative unrestricted-order budget holds at this logarithmically narrowed endpoint as well; the power-saving claim above pertains to the original power ranges.
