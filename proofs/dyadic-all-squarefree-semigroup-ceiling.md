# An upper bound for semigroups of genuinely squarefree dyadic values

Let \(S\) be any set of odd primes, and let \(N_S(X)\) count positive integers at most \(X\) with all prime factors in \(S\). Fix one sign \(\sigma\in\{-1,+1\}\). If \(2^n+\sigma\) is squarefree for every sufficiently large \(S\)-supported \(n\), then
\[
                 N_S(X)\ll X\frac{\log_3 X}{\log_2 X}.
\]
Here \(\log_j\) denotes \(j\) iterated natural logarithms. In particular, no prime-generated semigroup of positive integer density can have either of the two squarefree properties throughout. This does not bound the number of squarefree values over unrestricted exponents. Everything below is unconditional.

## An actual square forced by a prime and its predecessor

Write \(Q\) for the omitted odd primes. In the plus case take \(p\equiv3\bmod8\); in the minus case take \(p\equiv7\bmod8\). Suppose \(p\) and every odd prime factor of \(p-1\) belong to \(S\). Then \(n=p(p-1)/2\) is odd and supported on \(S\). By Euler's criterion \(b=2^{(p-1)/2}\equiv-\sigma\bmod p\), and raising this congruence to the \(p\)-th power gives \(2^n=b^p\equiv-\sigma\bmod p^2\). Thus, for all sufficiently large \(p\) in the chosen residue class with no \(Q\)-prime divisor of \(p-1\), the prime \(p\) itself must belong to \(Q\).

## Counting primes whose predecessor has a large prime factor

For \(0<\delta\le1/4\), the number of primes \(p\le x\) for which \(p-1\) has a prime factor \(q>x^{1-\delta}\) is
\[
                   O\left((\delta+1/\log x)x/\log x\right).
\tag{1}
\]
Indeed, put \(p=hq+1\) with \(h\le x^\delta\). For \(Z=x/h\), the upper-bound sieve on \(u(hu+1)\) counts pairs of primes \(u,hu+1\) with \(u\le Z\) in \(O((h/\varphi(h))Z/\log^2 Z)\), uniformly in even \(h\); for odd \(h\) only \(u=2\) need be considered. For even \(h\) there is one root modulo an odd prime \(\ell\) if \(\ell\mid h\), otherwise two, and one root modulo 2. Apply the dimension-two upper fundamental lemma at level \(Z^{1/4}\) with sifting range up to \(Z^{1/100}\). The divisor remainder is \(O(\sum_{d\le Z^{1/4}}2^{\omega(d)})\), and the primes at most the sifting limit give at most \(O(Z^{1/100})\) endpoint exceptions. The sieve product is \(O((h/\varphi(h))/\log^2 Z)\): the local correction over an odd \(\ell\mid h\) is \((\ell-1)/(\ell-2)\), and its ratio to \(\ell/(\ell-1)\) is \(1+O(1/\ell^2)\). Summing over \(h\) uses \(\sum_{h\le H}1/\varphi(h)\ll\log(2H)\), which follows by expanding \(h/\varphi(h)=\sum_{d\mid h}\mu^2(d)/\varphi(d)\). This proves (1).

## A lower bound on the omitted reciprocal mass

Put \(X=\exp(\exp U)\) and \(F(U)=\sum_{q\in Q,\ q\le X}1/q\). Take dyadic bands \(x/2<p\le x\), \(x=2^i\), with \(U/2\le\log\log x\le U\). Fix a sufficiently small absolute \(\varepsilon>0\). Within the chosen mod-8 class, sieve out \(p\equiv1\bmod q\) for \(q\in Q\) up to \(x^\varepsilon\). The dimension-one lower fundamental lemma at level \(x^{1/3}\) gives
\[
                  \gg e^{-F(U)}\,x/\log x
\tag{2}
\]
survivors in each band. To check uniformity in \(Q\), a divisor \(d\) in the sieve imposes one reduced residue class modulo \(8d\) and has relative main density \(1/\varphi(d)\). Bombieri–Vinogradov bounds the sum of the progression errors by \(O_A(x/\log^A x)\), since the fundamental-lemma weights have modulus at most 1. Mertens' theorem gives the dimension-one product condition and
\(\prod_{q\le x^\varepsilon,\ q\in Q}(1-1/(q-1))\gg e^{-F(U)}\), as well as the independent bound \(\gg1/\log x\) for absorbing the errors. Standard versions of the lower and upper fundamental lemmas, Bombieri–Vinogradov and Brun–Titchmarsh are collected in [Ford's sieve notes](https://ford126.web.illinois.edu/sieve2023.pdf).

Assume \(F(U)<\log U\), since the desired estimate is otherwise immediate. Freeze \(\delta=c e^{-F(U)}\), with a small absolute \(c>0\). By (1) the primes having an omitted factor \(q>x^{1-\delta}\) of \(p-1\) use at most half of (2), for all these bands. Indeed \(\delta\gg1/U\) and \(\log x\ge e^{U/2}\).

For the intermediate omitted primes \(x^\varepsilon<q\le x^{1-\delta}\), Brun–Titchmarsh gives a harmonic cost in each band of at most \(O(\sum_q 1/(q\log(x/q)))\). For a fixed \(q\), put \(t_q=\log q/\log 2\). Sum its contribution over the indices \(t_q/(1-\delta)\le i<t_q/\varepsilon\): the sum of \(1/(i-t_q)\) is \(O_\varepsilon(1+\log(1/\delta))\). Here \(\delta t_q\gg1\) in the bands considered. Every such \(q\) has \(\log\log q\ge U/2-C_0\), with \(C_0\) an absolute constant for fixed \(\varepsilon\). The total intermediate cost is therefore
\[
 \ll (1+F(U))D(U),\qquad D(U)=F(U)-F(U/2-C_0).
\]
Before this intermediate subtraction, the harmonic mass remaining from (2) and (1) is \(\gg U e^{-F(U)}\), since \(\sum_i1/\log(2^i)\asymp U\) over the stated bands. By the arithmetic obstruction all survivors after subtraction lie in \(Q\), and their harmonic mass is at most \(D(U)\). We obtain
\[
                   (1+F(U))D(U)\gg U e^{-F(U)} .
\tag{3}
\]

To solve this inequality, fix a large \(U_0\), let \(U_j=2(U_{j-1}+C_0)\), and put \(G_j=(1+F(U_j))e^{F(U_j)}\). If \(F(U_j)\ge\log U_j\), then \(G_j\ge U_j\). Otherwise (3) gives \(G_j(F(U_j)-F(U_{j-1}))\gg U_j\). On a jump at most 1 the derivative of \((1+s)e^s\) is \(\gg G_j\) throughout that jump, so \(G_j-G_{j-1}\gg U_j\). On a larger jump \(G_j>eG_{j-1}\), which preserves \(G_j\gg U_j\) by induction since \(U_j/U_{j-1}<e\). Monotone interpolation now gives \((1+F(U))e^{F(U)}\gg U\) for all large \(U\), and hence \(e^{-F(U)}\ll\log U/U\).

Finally the dimension-one upper-bound sieve on integers avoiding \(q\in Q\) up to \(X^\varepsilon\) gives \(N_S(X)\ll X\exp(-\sum_{q\le X^\varepsilon,\ q\in Q}1/q)\ll X e^{-F(U)}\). The last comparison uses the bounded reciprocal mass of all primes in \((X^\varepsilon,X]\) for fixed \(\varepsilon\). This proves the ceiling with no prime-density assumption on \(S\).

*AI-assisted proof note. The [ordinary-square-free semigroup constructions](dyadic-ordinary-free-semigroups.md) avoid ordinary witnesses but are not asserted to consist of genuinely squarefree values.*
