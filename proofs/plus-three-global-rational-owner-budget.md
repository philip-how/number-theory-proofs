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


## Gcd-compressing a rational owner label by the actual residual index

Use the same notation \(r_p\) for the least positive actual owner, \(d_p=\operatorname{ord}_p(2)\), \(k_p=(p-1)/d_p\), \(r_p<T_p+1\le p^2\), and \(s=-3\). Take any integers \(a,b\), with \(b\ge1\), such that \(b r_p=a+jp\) for an integer \(j\). Put
\[
 g=\gcd(b,k_p),\qquad v=b/g,\qquad u=(a+j)/g .
\]
The last quotient is integral because \(p\equiv1\bmod g\). The exact identities are
\[
 u=v r_p-j(k_p/g)d_p,\qquad
 r_p=\frac{p u-(a/g)(p-1)}{v}.
\]
In particular the actual tame congruence gives \(p\mid 2^u-s^v\), with negative exponents cleared. This uses the effective denominator \(v\), not the original b.

Fix \(\epsilon,c>0\). The owner primes admitting at least one representation with
\[
 1\le v\le p^{1/3-\epsilon},\qquad u\ne0,\qquad r_p\ge c\,p|u|/v
\]
satisfy the global weighted budget \(\sum_p\log(2r_p)/r_p<\infty\). For \(P\le p<2P\), take \(V\ll P^{1/3-\epsilon}\). In a dyad \(|u|\asymp U\), multiplication of the \(O(V U)\) nonzero markers of log-height \(O(U+V)\) bounds the count by \(O(\min(P,VU(U+V))/\log P)\). The noncancellation condition gives per-prime weight \(O_c(V\log P/(P U))\), since \(r_p<p^2\). Summing dyads around \(U_0=\sqrt{P/V}\) gives
\[
 O_c\!\left(\frac{V^3\log P}{P}+\frac{V^{3/2}}{\sqrt P}\right)
\]
per prime dyad, summable in P. The same lower-bound assumption in the theorem allows either sign of u. The geometric sum actually gives convergence for \(V\le P^{1/3}/(\log P)^\eta\) with \(\eta>2/3\).

A transparent sufficient condition is \(u\ne0\) and \(|a|\le g/2\), since then \(u>0\) and \(r_p\ge p u/(2v)\). The zero branch must be excluded or addressed separately: \(u=0\) forces \(d_p\mid v r_p\), so it is automatically impossible whenever \(r_p\) is prime, \(r_p>d_p>v\), including the critical residual band. For other owner exponents no assertion is made about the zero branch. At critical primes with \(k_p\asymp P^{2/5}\), taking \(b=k_p v\) permits original denominators as large as \(P^{11/15-\epsilon}\) and numerators \(O(P^{2/5})\) in this sufficient condition, rather than denominators \(P^{1/3-\epsilon}\) and logarithmic numerators. This does not claim that all actual labels have such a representation.

The same budget consequences as the main rational-label note follow: negligible screened early singletons and total high-period hits, and the ordinary-progression clearance via the fixed anchor. The identities use only the actual tame/exponent class and therefore are valid also for common Wieferich least owners if they meet the stated screen; the uniform progression assertion still uses ordinary lifting.


The zero branch can also be included when \(v\le p^{1/3-\epsilon}\) and \(r_p\ge p^{2/3-\epsilon}\). Indeed \(u=0\) gives \(p\mid s^v-1\), and multiplying those markers bounds the number of such \(p\asymp P\) by \(O(P^{2/3-2\epsilon}/\log P)\). Each weight is \(O(P^{-2/3+\epsilon}\log P)\), so these dyads are summable. This covers the large owner scales even without the primality test for \(r_p\); the small-owner zero branch is not treated.
