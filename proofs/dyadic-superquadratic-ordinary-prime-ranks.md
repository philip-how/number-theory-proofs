# Superquadratic ordinary factors in almost all prime-rank dyadic layers

*AI-assisted proof note. Uses the independently checked rational \(abc\) and Dedekind ERH statements. The primes below are actual valuation-one primitive divisors; their existence does not exclude another repeated factor.*

Fix \(A>0\) and \(\epsilon>0\). On a relative density-one set of odd prime exponents \(r\), simultaneously for all dyadic \(C=2^a\le(\log r)^A\), the layer \(\Phi_{Cr}(2)\) has a prime \(p\) of exact order \(Cr\) and valuation one with
\[
                        p>(Cr)^2(\log r)^{1-\epsilon}.
\]
At \(C=4\) this holds in **each** of the two [separate Gaussian primitive layers](aurifeuillian-gaussian-branches-and-cofactor-depth.md), not merely their product. More generally, for \(0<\beta<1/2\), if \(C\le\exp((\log r)^\beta)\), one can simultaneously use the exponent \(1-2\beta-\epsilon\) instead. This strengthens a quadratic-scale cutoff on these prime-rank families. See [Murata–Pomerance](https://math.dartmouth.edu/~carlp/PDF/murata4.pdf) for earlier results under GRH and [Jaswal](https://manvirjaswal.github.io/papers/largest-prime-factor/) for a different unconditional almost-all bound. No priority claim is made.

## A uniform prime-rank counting bound

Take \(R<r\le2R\), \(r\) prime, and \(Y=C^2R^2(\log R)^\gamma\) up to fixed constant factors. We may assume \(\gamma\) fixed and \(C=R^{o(1)}\). Let \(L=R^{o(1)}\) grow with \(L\ge C(\log R)^{12}\) and \(L^2\ll (CR)^{1/2-o(1)}\). The prime-pair logarithmic count satisfies
\[
 \sum_{\substack{R<r\le 2R\\r\ \rm prime}}
      \sum_{\substack{p\le Y\\\operatorname{ord}_p(2)=Cr}}\log p
      \ \ll\ \frac{Y\log(2L(\log R)^{|\gamma|})}{C\log^2R}
             +o(CR^2/\log R).                                   \tag{1}
\]
The constants may depend on the fixed parameters.

Put \(p=Crk+1\); necessarily \(k=(p-1)/\operatorname{ord}_p(2)\). A prime \(p\) in this range determines \(r\) uniquely. Primes \(p\le(CR)^{3/2}\) contribute \(O(C^{1/2}R^{3/2})\) by counting all \(k\) in each progression, using the prime number theorem on \(r\). This is negligible for (1). Hence \(k\gg(CR)^{1/2}\).

For \(m\mid k\), \(p\) splits completely in \(\mathbf Q(\zeta_m,2^{1/m})\). As in the [low-order prime calculation](dyadic-marked-degree-and-target-conductor.md#quantitative-scarcity-of-small-order-primes-below-a-given-height), its degree is at least \(m\varphi(m)/2\), its log root discriminant is \(O(\log(2m))\), and the log-weighted prime-ideal estimate gives
\[
                \sum_{p\le Y,\;m\mid k}\log p
           \ll Y/(m\varphi(m))+\sqrt Y\log^2(Y(2m)).
\]
Ramified primes do not occur here because the tested \(m\) divides \(p-1\). This bound drops the requirement on \(r\), which is harmless in the following two ranges.

If every prime factor of \(k\) is at most \(L\), it has a divisor \(L\le m\le L^2\). The main terms summed over \(m\) are \(O(Y\log\log(3L)/L)\), and the errors are \(O(\sqrt Y L^2\log^2Y)\). Both are \(o(Y/(C\log^2 R))\) with the stated choices (in the applications \(L=R^{o(1)}\)). If \(k\) has a prime divisor \(L<\ell\le\sqrt Y/L\), sum the same bound on primes \(\ell\). The main terms are \(O(Y/L)\) and the errors \(O(Y\log^2Y/L)\), again negligible.

Otherwise take a prime divisor \(\ell>\sqrt Y/L\) and write \(k=\ell m\). Then \(m\le L\sqrt Y/(CR)\ll L(\log R)^{|\gamma|/2}\). Here one must *keep the primality of \(r\)*. For each \(r,m\), apply the uniform elementary two-linear-form upper sieve to \(\ell\) and \(Crm\ell+1\), with \(\ell\le Y/(Crm)\). If the interval meets the required lower endpoint, its log length is comparable to \(\log R\). The number is
\[
                     \ll \frac{Y}{CR\varphi(m)\log^2 R}.
\]
The singular-series factor is \(O(Crm/\varphi(Crm))=O(m/\varphi(m))\), since \(C\) is dyadic and \(r\) prime. It comes from the two excluded classes at primes not dividing the coefficient and one at primes dividing it. Both counted prime forms exceed the small sifting primes; this removes any endpoint issue. See [Ford's shifted-prime sieve estimates](https://ford126.web.illinois.edu/wwwpapers/hxyz.pdf) for the relevant uniform upper-sieve mechanism. Sum over the \(O(R/\log R)\) primes \(r\) and use \(\sum_{m\le V}1/\varphi(m)\ll\log(2V)\). Multiplication by \(\log Y\asymp\log R\) proves (1). The additional prime factor \(1/\log R\) in this critical range is what distinguishes (1) from a count on all integer ranks.

## Passage to ordinary factors and both Gaussian branches

The [checked \(abc\) radical bound](https://math.mit.edu/~drew/abc/) shows that the total log mass in factors of valuation at least two in \(2^{Cr}-1\) is \(o(CR)\), uniformly as \(R\to\infty\). Indeed the log mass of *all copies* in repeated factors is at most twice the log radical deficit. The primitive layer has
\(\log\Phi_{Cr}(2)=\varphi(Cr)\log2+O(1)\asymp CR\), and at most one nonprimitive prime, occurring to exponent one, by lifting the exponent. If \(C=4\), each Gaussian primitive layer has log height \((r-1)\log 2+O(1)\) by the signed Möbius identity in the companion note. In particular it too has ordinary primitive log mass \(\gg R\), because the two primitive limbs are disjoint and the total repeated log mass is \(o(R)\).

If an \(r\) fails to have the asserted ordinary factor at height \(Y\) in any particular layer or branch, the corresponding individual log mass \(\gg CR\) must already be counted in (1). Dividing by \(CR\) and by the number of primes \(r\) in the range bounds the exceptional relative fraction by
\[
     O\!\left((\log R)^{\gamma-1}\log(2L(\log R)^{|\gamma|})\right)+o(1).
\]
The error from the first two ranges and the very small primes may be taken smaller than any of the log powers used here.

For \(C\le(\log R)^A\), use \(L=(\log R)^{A+20}\), \(\gamma=1-\epsilon\) and sum over \(O(\log\log R)\) colors (and the two fixed Gaussian branches). For \(C\le\exp((\log R)^\beta)\), use \(L=\exp(3(\log R)^\beta)\), \(\gamma=1-2\beta-\epsilon\), and sum over \(O((\log R)^\beta)\) colors. In both cases the exceptional relative fraction tends to zero. Use fixed constant factors in \(Y\) to dominate the desired threshold throughout each dyad. The two main inputs are the audited [Dedekind ERH](https://math.mit.edu/~drew/erh/) and the rational radical theorem above. There is no estimate here on the probability that the remaining factors of a layer are all simple.
