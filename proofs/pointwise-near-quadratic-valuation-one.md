# Pointwise near-quadratic valuation-one primes from effective rational abc

*An AI-assisted rational-abc argument for the signed sequences \(a^n\pm b^n\), including the dyadic case of [Erdős #1102](https://www.erdosproblems.com/1102). This concerns the full terms and holds at every sufficiently large index; it does not assert that every prime has valuation one.*

## Statement

Fix coprime integers \(a>b\ge1\) and either sign. Let \(N_n=a^n\pm b^n\). Write \(L_3(x)=\log_2^{(3)}(x)\), and use natural logs elsewhere. There is a constant \(C>0\) such that for all sufficiently large \(n\) at least \(\gg_{a,b}n/L_3(n)\) of \(\log N_n\) lies on primes of exact valuation one satisfying
\[
             p>\frac{n^2}{(\log n)^{C/L_3(n)}}.
\]
In particular the largest prime of exact valuation one satisfies this pointwise lower bound. Moreover for **any** positive function \(f(n)\to\infty\), all sufficiently large indices have \((1-o(1))\log N_n\) of their log mass on exact-valuation-one primes above \(n^2/(\log n)^{f(n)}\). Both statements use only effective rational abc, not a varying-field height inequality or ERH.

## 1. A global budget for repetitions

Use the independently checked [effective rational abc theorem](https://github.com/openai/math/blob/0a7d702ba75d/lean/ComparatorChallenges/EffectiveABC.lean); see the [independent verification report](https://math.mit.edu/~drew/abc/) and [threshold calculation](effective-abc-high-square-witnesses.md). Since the other two entries of the primitive additive triple have prime support contained in the fixed support of \(ab\), the radical deficit of \(N_n\) is \(O_{a,b}(n/L_3(n))\). As \(v\le2(v-1)\) for integers \(v\ge2\), the entire log mass carried by repeated primes is also \(O_{a,b}(n/L_3(n))\).

Factor \(N_n\) into the homogeneous cyclotomic values \(\Phi_m(a,b)\): for minus take all \(m\mid n\), and for plus take the \(m\mid2n\) with \(v_2(m)=v_2(n)+1\). Uniformly in the layer \(m\),
\[
               \log\Phi_m(a,b)=\varphi(m)\log a+O_{a,b}(1),
\]
since in the Möbius product the sum of absolute values of the errors \(\log(1-(b/a)^j)\) is finite. Over all layers the errors sum to \(O_{a,b}(\sqrt n)\) by the elementary divisor bound.

Remove repeated primes of the **whole** \(N_n\) from every layer. Their total removed mass is at most the global budget, since local valuations add to the actual valuation. Remove the remaining primes dividing \(2n\), losing at most \(\log(2n)\). Each remaining prime has valuation one in \(N_n\) and lies in one layer only. It is prime to \(abm\); the cyclotomic congruence then gives \(\operatorname{ord}_p(a/b)=m\) by separability of \(T^m-1\) modulo \(p\). In particular \(p\equiv1\bmod m\).

## 2. A lower bound for the weight of large layers

Write \(m=n/r\) for minus, and \(m=2n/r\) for plus. In the first case \(r\) runs through divisors of \(u=n\), and in the second it runs through divisors of the odd part \(u\) of \(n\). The normalized layer weight \(\varphi(m)/n\) equals exactly \(\varphi(u/r)/u\). These sum to one. Under this law the random exponents \(v_\ell(r)\) are independent, and for \(\ell\mid u\) have tail
\[
                 \Pr(v_\ell(r)\ge k)=\ell^{-k}\quad(1\le k\le v_\ell(u)).
\]
This is the identity \(\sum_{j=0}^{e-k}\varphi(\ell^j)=\ell^{e-k}\) applied independently to each prime factor of \(u\).

The chance that no prime \(\ell>\log n\) occurs in \(r\) is \(1-o(1)\), uniformly, since
\(\sum_{\ell\mid u,\,\ell>\log n}1/\ell\le1/\log\log n\).
Independently of this event, dominate the small-prime exponents by untruncated geometric variables of the same tail \(\ell^{-k}\), including all primes \(\ell\le\log n\) (odd primes only for plus). The new random product is at least the true small-prime part. For \(R\le\log n\), the chance the new product is at most \(R\) is exactly
\[
       \prod_{\ell\le\log n}^{*}(1-1/\ell)
       \sum_{j\le R}^{*}1/j ,
\]
where both restrictions are odd-only in the plus case, and unrestricted in the minus case. Every eligible integer \(j\le R\) factors entirely among the included primes. By Mertens' theorem, for \(R\to\infty\) this is \((e^{-\gamma}+o(1))\log R/\log\log n\) for either sign: in the odd-only case the factors of two cancel. We conclude uniformly
\[
             \Pr(r\le R)\ \ge\ (e^{-\gamma}-o(1))\frac{\log R}{\log\log n}.
\]

Take \(\log R=A\log\log n/L_3(n)\) with a sufficiently large fixed \(A\). Eventually \(R<\log n\). These high layers \(m\ge n/R\) have enough weight to exceed the entire repetition budget in §1 by a positive multiple of \(n/L_3(n)\), hence retain at least that much actual valuation-one primitive mass.

## 3. Bounding the retained small primes

For \(Y\ge n^{3/2}\) and \(m\le2n\), Brun–Titchmarsh gives
\[
              \sum_{\substack{p\le Y\\p\equiv1\bmod m}}\log p
              \ll Y/\varphi(m),
\]
since \(\log Y/\log(Y/m)\) is bounded. Sum over the retained layers. Using \(\varphi(m)\gg m/\log\log n\) and \(m\ge n/r\), their total log mass below \(Y\) is
\[
                    \ll (Y/n)\log\log n\sum_{r\le R}r
                    \ll YR^2\log\log n/n.
\]
Therefore at \(Y=\kappa n^2/(R^2\log\log n\,L_3(n))\) with fixed sufficiently small \(\kappa>0\), the mass left above \(Y\) is still \(\gg_{a,b}n/L_3(n)\). Absorbing the iterated-log factors into a slightly larger \(C\) proves the first claim.

For the almost-full pointwise mass claim, the same exponent law gives \(\mathbb E[\log r]\ll\log\log n\): the contribution of primes at most \(\log n\) follows by partial summation, and that of primes above \(\log n\) is \(O(1)\) from \(\sum_{\ell\mid u}\log\ell\le\log n\). Choose \(g(n)\to\infty\) slowly enough that \(g(n)\le f(n)/4\) and \(g(n)=o(\log n/\log\log n)\). Then \(R=(\log n)^{g(n)}\) retains a proportion \(1-o(1)\) by Markov's inequality. Apply the small-prime estimate with cutoff \(Y=n^2/(\log n)^{\min(f(n),\,3g(n))}\), which is at least the requested cutoff and still exceeds \(n^{3/2}\) eventually. Its cost is \(o(n)\), and the total repeated mass is \(o(n)\) too.

## Scope

For fixed multiplicatively dependent integer bases and shifts, factoring out a fixed power transfers both statements to the corresponding shifted-power terms, since the selected primes are outside that fixed support.

The pointwise estimate here can trade the prescribed top layer for a nearby high layer. Stronger prescribed-layer results follow under the varying-field height input; see [Pineda Montoya, Theorem A and §3.1](https://hexagonmath.org/2612.02055v1), whose input is a specialization of the separately verified SharpHigherABC theorem. The differentiation here is the use of the **effective rational** result alone and the explicit rate in that setting. Compare [Murty and Wong](https://mrammurty-ai.github.io/murty-wong.pdf) for earlier rational-abc largest-factor bounds. No priority claim is made.

The high-layer selection does not overcome the square-witness problem. For instance on odd primorial indices the weight with \(r\le R\) is only of order \(\log R/\log\log n\) for \(2\le R\le\log n\): the matching upper bound follows from the Euler product \(\prod_{\ell\le R,\ \ell>2}(1+1/(\ell-1))\) times \(\varphi(n)/n\). Thus a global deficit budget alone can absorb all very highest layers when \(R\) is too small. And even when high-layer valuation-one mass is large, the same term may still have a solitary Wieferich square divisor.
