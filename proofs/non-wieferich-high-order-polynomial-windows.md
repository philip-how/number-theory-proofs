# High-order non-Wieferich primes in every polynomial window

*AI-assisted proof note. This is an unconditional overlap theorem using the recent shifted-prime upper bound, followed by an application to varying shifts. It does not exclude singleton square owners for fixed shifts.*

For every fixed \(0<a<b\), and every sufficiently large \(X\), there is a dyadic bin \([T/2,T]\subseteq[X^a/2,X^b]\) with \(\gg T/\log T\) base-2 non-Wieferich primes satisfying \(\operatorname{ord}_p(2)\ge p^{0.5038}\). In fact these primes have positive \(\log p/p\) weight in **every** polynomial window. Combined with the nonlinear local sieve, this gives a fixed \(\beta>0\) such that outside \(O(X^{0.7483})\) integer parameters \(u\) in any interval of length \(X\), every exponent progression of modulus \(m\le\exp(X^\beta)\) has at least \(X^{0.2517}\) distinct ordinary square-witness primes for \(Q(u)2^j+P(u)\), under the nondegeneracy assumptions of the [rational-shift theorem](dyadic-ordinary-square-witnesses-nonlinear-families.md).

**Sharper bound.** The appendix proves the stronger exponent `0.5065` and positive abundance in every sufficiently large fixed multiplicative window, with no numerical sieve tables. It also sharpens the nonlinear exceptional-set exponent to `0.7469`.

## A natural-density lower bound for high orders

Write \(N_X(t)=\pi(X)^{-1}\#\{p\le X:P^+(p-1)>X^t\}\), \(1/2\le t\le1\). The [Goldfeld weighted argument](https://www.math.columbia.edu/~goldfeld/PrimeShifts.pdf) gives
\[
 \frac1{\pi(X)}\sum_{\substack{p\le X\\P^+(p-1)>\sqrt X}}
 \frac{\log P^+(p-1)}{\log X}\ \ge\ \frac12-o(1).
\]
Indeed the total \(\sum_{p\le X}\log(p-1)\) is \((1+o(1))X\). Primes \(q\le\sqrt X\) dividing \(p-1\) account for \((1/2+o(1))X\) in its single-prime contributions, by Bombieri–Vinogradov through \(\sqrt X/(\log X)^B\) and Brun–Titchmarsh over the remaining logarithmically short band. Higher powers up to \(\sqrt X\) contribute \(O(X/\log X)\) by Brun–Titchmarsh and \(\sum_{q\text{ prime},,k\ge2}\log q/\varphi(q^k)<\infty\). Higher powers above \(\sqrt X\) contribute \(o(X)\) by the trivial count \(X/q^k\) and the elementary bound \(O(\sqrt Y\log Y)\) for the number of proper prime powers through \(Y\). A prime \(q>\sqrt X\) dividing \(p-1\) is unique.

For \(\theta=0.5038\), the weighted contribution of primes with a factor \(X^{1/2}<q\le X^\theta\) in \(p-1\) is at most
\[
 \int_{1/2}^{\theta}\frac{2\,dt}{1-t}+o(1)
   =2\log\!\frac{1/2}{1-\theta}+o(1)=0.01525805\ldots+o(1)
\]
after normalizing by \(\pi(X)\log X\). Indeed Brun–Titchmarsh bounds \(\pi(X;q,1)\) by \(2X/((q-1)\log(X/q))\); summing with the weight \(\log q\) and using prime Mertens, or fixed Riemann subintervals and the prime number theorem, yields the integral. Thus the remaining primes with \(q>X^\theta\) have total normalized weight at least \(1/2-2\log((1/2)/(1-\theta))-o(1)\).

Choose a subsequence along which \(N_X(\theta)\) tends to its lower limit \(L\). The [Yang shifted-prime upper bound](https://arxiv.org/abs/2608.13299), Theorem 1.1, gives \(\limsup N_X(t)\le(16/5)\log(1/t)\) for \(e^{-5/16}<t<1\): their cutoff is \(p^t\), and \(X^t\ge p^t\). Below this range that expression is at least 1 and harmless. Since \(N_X(t)\le N_X(\theta)\) for \(t\ge\theta\), integrating the monotone tails gives
\[
 \frac12-2\log\!\frac{1/2}{1-\theta}
 \le \theta L+\int_{\theta}^1\min(L,(16/5)\log(1/t))\,dt
       =\frac{16}{5}(1-\exp(-5L/16)).
\]
Dominated upper limit justifies the integral along the subsequence; the transition \(\exp(-5L/16)\) is above \(\theta\). This yields \(L>0.52564\). The same calculation with \(\theta=1/2\) gives the known \(L\ge(16/5)\log(32/27)>0.5436\) from [Yang's shifted-prime lower bounds](https://arxiv.org/abs/2609.24347); keeping the weights before removing \(q\le X^\theta\) reaches the higher cutoff used here.

If \(P^+(p-1)=q>X^\theta\) does not divide \(r_p=\operatorname{ord}_p(2)\), then \(r_p<X^{1-\theta}\). There are \(o(\pi(X))\) such primes: for \(p\ge X^{1/2}\), count distinct prime factors of \(\prod_{j\le X^{1-\theta}}(2^j-1)\) using its \(O(X^{2(1-\theta)})\) logarithm, and the smaller primes have negligible count. Therefore \(\mathcal H=\{p:r_p\ge p^\theta\}\) has lower relative natural density \(>0.52563\).

## The overlap is local on polynomial windows

Let \(f\ge0\) be the compactly supported scaled rank weight \(w_\alpha-o_\alpha\) from the [optimized fourth-digit determinant](non-wieferich-density-optimized-fourth-digit.md), and let \(\mathcal O\) be the ordinary primes. Uniformly for large \(n\), that determinant gives \(\sum_{p\in\mathcal O}f(p/n)\log p\ge(\Delta-o(1))n\), with \(\Delta/\int f>0.4745595\). The inequality extends to real \(n\) by rounding to the nearest even size, since the weight is Lipschitz. Choose positive constants \(u_0,u_1\) containing the support of \(f\) in \([u_0,u_1]\). For \(A=X^a,\ B=X^b\), divide by \(n\) and integrate against \(dn/n\) over \([A/u_0,B/u_1]\). For each prime the change of variable \(u=p/n\) gives its contribution at most \((\log p)/p\int f\), and no prime outside \([A,B]\) contributes. It follows that
\[
 \sum_{\substack{A\le p\le B\\p\in\mathcal O}}\frac{\log p}{p}
              \ge(0.4745595-o(1))\log(B/A).
\]
By partial summation and the lower natural density of \(\mathcal H\), the complementary set \(\mathcal H^c\) contributes at most \((0.47437+o(1))\log(B/A)+O(1)\) in the same window. Thus the intersection has \(\gg\log(B/A)\) weight. Dividing the window into dyadic bins, one has \(\gg1\) weight; the number in that bin is \(\gg T/\log T\). This argument is why the overlap is available uniformly at nearby power scales even though a natural lower density for the intersection is not being asserted.

## Nonlinear application with larger moduli

Use a bin with \(X^{(1-\nu)/2}\le T\le\sqrt X\), taking \(\nu=10^{-5}\); disregard \(O_{P,Q}(1)\) exceptional primes for the rational function. In the [partition sieve](dyadic-ordinary-square-witnesses-uniform-progressions.md), set \(D=X^\kappa\), \(\kappa=10^{-5}\), and \(z=X^{\beta_1}\) with sufficiently small fixed \(\beta_1>0\). The mean-log discard of \(d_p=\gcd(r_p,\operatorname{lcm}(1,\ldots,\lfloor z\rfloor))>D\) is \(O((\beta_1/\kappa)T/\log T)\), so retains positive mass. The size of each subgroup is \(\gg T^\theta/D\gg T^{1/2+\epsilon_0}\) for some fixed \(\epsilon_0>0\). Use the [nonlinear coset estimate](dyadic-ordinary-square-witnesses-nonlinear-families.md) to get normalized weights at most \(O(DT^{1-\theta})\).

The summed squared errors in the same tests are now \(\ll X T^{2-\theta}D^2 X^{o(1)}\). The large sieve has spacing \(\ge T^{-2}\) and constant \(O(X+T^2)=O(X)\), so this is uniform over intervals of length \(X\). Take \(\lambda=10^{-5}\), \(0<\beta<\min(\beta_1,\kappa/10)\) and threshold \(T X^{-(\kappa+\beta)/2-\lambda}\) for the square-root error. By Markov the exceptions are at most \(X^{1+3\kappa+\beta+2\lambda+o(1)}T^{-\theta}=O(X^{0.7483})\). In every progression with \(m\le\exp(X^\beta)\), the selected test errors together cost \(O(T X^{-\lambda})\). The mean high-prime-power losses and primes dividing \(m\) are \(o(T/\log T)\) by precisely the same inequalities, with \(T\) in place of the old prime bound. Thus the surviving weight is \(\gg T/\log T\), carried by \(\gg T^\theta/(D\log T)>X^{0.2517}\) distinct \(p\). The same lifting and CRT argument gives the claimed periodic square hits, with a first positive \(j\le mX\) for each. This uses genuine order information for ordinary primes, but still only gives a metric result in \(u\).

## Sharper exponent and fixed multiplicative windows

Set \(\theta=1013/2000\). [Fouvry's average Brun–Titchmarsh theorem, pp. 417–418](https://scispace.com/pdf/sur-le-theoreme-de-brun-titchmarsh-25pbcg6d7a.pdf) gives the strip cost bounded above by
\[
 \kappa=\int_{1/2}^\theta
       \left(\frac{12}{25-40t}-\log\frac{10(1-t)}{9t}\right)\,dt.
\]
Use its stated logarithmic-saving exceptional set on dyadic modulus blocks; classical Brun–Titchmarsh bounds the total weighted contribution of exceptional prime moduli by \(o(X)\). Let the theorem's arbitrary additive error tend to zero. Its displayed function is increasing on this interval, so we may upper bound the integral by right endpoints on 1,024 equal subintervals. At an endpoint put \(x=10(1-t)/(9t)-1\), and replace \(\log(1+x)\) by its fourth-order alternating lower sum. Rounding each resulting endpoint upper bound upwards to units of \(10^{-10}\) gives integer sum \(24293066167834\). In particular
\[
                       \kappa\le
          \frac{157904930090921}{10240000000000000}.
\]
With \(L_*=10509/20000=0.52545\), replacing \(1-e^{-5L_*/16}\) by its fifth-order alternating upper sum shows
\[
              \kappa+\frac{16}{5}(1-e^{-5L_*/16})<0.49999765<\tfrac12.
\]
All inequalities here reduce to rational arithmetic. The weighted tail comparison above therefore gives lower relative natural density strictly exceeding \(0.52545\) for primes with a prime \(q>p^\theta\) dividing \(\operatorname{ord}_p(2)\); the removal of primes where \(q\) does not divide the order is unchanged.

Furthermore, for the ordinary determinant weight \(f\) with support ratio \(u_1/u_0=11\), integrate over \([Y/u_0,CY/u_1]\) with any sufficiently large fixed \(C\). This yields ordinary log weight at least \((0.4745595-o(1))(\log C-\log11)\) in \([Y,CY]\). The complement of the high-order set has log weight at most \((0.47455+o(1))(\log C+1)\): by partial summation use the natural upper density in the integral and at the upper endpoint, dropping the negative lower endpoint. Since \(0.4745595-0.47455=0.0000095>0\), \(C=\exp(200000)\) suffices for positive intersection log weight bounded away from zero. It follows that **every** sufficiently large such window has \(\gg_C Y/\log Y\) ordinary primes with a prime factor \(q>p^{0.5065}\) in the order. No Riemann hypothesis or numerical table is used here.

In the nonlinear application above replace \(\theta\) by \(0.5065\), with the other displayed choices unchanged. Then \(X^{1+3\kappa+\beta+2\lambda+o(1)}T^{-\theta}=O(X^{0.7469})\), and \(T^\theta/(D\log T)>X^{0.25315}\) for large \(X\). Here \(\kappa=10^{-5}\) in the partition sieve, not the strip cost in this appendix.
