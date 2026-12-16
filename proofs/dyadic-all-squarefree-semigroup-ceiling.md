# An upper bound for semigroups of genuinely squarefree dyadic values

Let \(S\) be any set of odd primes, and let \(N_S(X)\) count positive integers at most \(X\) with all prime factors in \(S\). Fix one sign \(\sigma\in\{-1,+1\}\). If the number of distinct prime-square witnesses in \(2^n+\sigma\) is bounded uniformly on the sufficiently large **squarefree** \(S\)-supported exponents \(n\), then
\[
                 N_S(X)\ll \frac{X}{\log_2 X}.
\]
Here \(\log_j\) denotes \(j\) iterated natural logarithms. In particular, a prime-generated semigroup of positive integer density has squarefree exponent rows with arbitrarily many square witnesses in both signs at once. This does not bound the number of squarefree values over unrestricted exponents. Everything below is unconditional.

## An actual square forced by a prime and its predecessor

Write \(Q\) for the omitted odd primes. In the plus case take \(p\equiv3\bmod8\); in the minus case take \(p\equiv7\bmod8\). Suppose \(p\) and every odd prime factor of \(p-1\) belong to \(S\). Then \(n=p(p-1)/2\) is odd and supported on \(S\). By Euler's criterion \(b=2^{(p-1)/2}\equiv-\sigma\bmod p\), and raising this congruence to the \(p\)-th power gives \(2^n=b^p\equiv-\sigma\bmod p^2\). If the odd part of \(p-1\) is squarefree, so is \(n\). Call such a prime eligible if \(p-1\) also has no odd prime factor in \(Q\), and the sign's residue-class condition holds. If infinitely many eligible primes belong to \(S\), take finitely many of them and use the least common multiple of their exponents \(p(p-1)/2\). It is an odd squarefree \(S\)-supported integer; each quotient by one of the constituent exponents is odd, so all of its designated square witnesses persist. The boundedness hypothesis therefore forces all but finitely many eligible primes in the chosen class into \(Q\). If both classes furnish infinitely many eligible primes in \(S\), the same least-common-multiple argument works with prescribed finite lists from both classes.

## Counting primes whose predecessor has a large prime factor

For \(0<\delta\le1/4\), the number of primes \(p\le x\) for which \(p-1\) has a prime factor \(q>x^{1-\delta}\) is
\[
                   O\left((\delta+1/\log x)x/\log x\right).
\tag{1}
\]
Indeed, put \(p=hq+1\) with \(h\le x^\delta\). For \(Z=x/h\), the upper-bound sieve on \(u(hu+1)\) counts pairs of primes \(u,hu+1\) with \(u\le Z\) in \(O((h/\varphi(h))Z/\log^2 Z)\), uniformly in even \(h\); for odd \(h\) only \(u=2\) need be considered. For even \(h\) there is one root modulo an odd prime \(\ell\) if \(\ell\mid h\), otherwise two, and one root modulo 2. Apply the dimension-two upper fundamental lemma at level \(Z^{1/4}\) with sifting range up to \(Z^{1/100}\). The divisor remainder is \(O(\sum_{d\le Z^{1/4}}2^{\omega(d)})\), and the primes at most the sifting limit give at most \(O(Z^{1/100})\) endpoint exceptions. The sieve product is \(O((h/\varphi(h))/\log^2 Z)\): the local correction over an odd \(\ell\mid h\) is \((\ell-1)/(\ell-2)\), and its ratio to \(\ell/(\ell-1)\) is \(1+O(1/\ell^2)\). Summing over \(h\) uses \(\sum_{h\le H}1/\varphi(h)\ll\log(2H)\), which follows by expanding \(h/\varphi(h)=\sum_{d\mid h}\mu^2(d)/\varphi(d)\). This proves (1).

## Sieve bounds retaining the small exclusions

Write \(J(t)=\sum_{q\in Q,\ q\le t}1/q\), and for a band \(x/2<p\le x\) put \(z=x^\varepsilon\) with \(\varepsilon>0\) small and fixed. Within the sign's mod-8 class, sieve out \(p\equiv1\bmod q\) at \(q\in Q,\ q\le z\). For a terminal \(X=\exp(\exp U)\) and bands with \(U/2\le\log\log x\le U\), also sieve out \(p\equiv1\bmod q^2\) for odd primes \(q\le U^3\) not already used in the first sieve. The dimension-one lower fundamental lemma at level \(x^{1/5}\) gives
\[
                  \gg e^{-J(z)}x/\log x
\tag{2}
\]
survivors. For a squarefree sieve index \(d\), the congruences impose one reduced class modulo \(8m(d)\), with \(m(d)=\prod_{q\mid d}q^{e(q)}\), \(e(q)=1\) or \(2\) according to the local exclusion. The map is injective and \(m(d)\le d^2\), so Bombieri–Vinogradov bounds the sum of progression errors by \(O_A(x/\log^A x)\). Mertens' theorem supplies the dimension-one condition and a sieve product \(\gg e^{-J(z)}\); the added square exclusions cost at worst the fixed positive product \(\prod_{q\ge3}(1-1/(q(q-1)))\). This product is also \(\gg1/\log x\) after multiplying by the small-\(Q\) product, so the error is absorbed. Standard versions of the lower and upper fundamental lemmas, Bombieri–Vinogradov and Brun–Titchmarsh are collected in [Ford's sieve notes](https://ford126.web.illinois.edu/sieve2023.pdf).

We now count the survivors lost to an additional \(q\in Q\). The point is to keep the small-\(Q\) restriction when bounding both ranges.

**Intermediate primes.** Let \(z<q\le x^{1-\delta}\), put \(p=qh+1\), and set \(H=x/q\). Choose a fixed small \(a>0\), \(a\le\varepsilon\). Sieve \(h\) up to primes \(\ell\le H^a\) so that \(qh+1\) can be prime and \(h\) has no divisor in \(Q\) in this range. Since \(q>z\ge H^a\), there is one root from \(qh+1\) and, if \(\ell\in Q\), a second distinct root from \(h=0\). The dimension-two upper sieve as in (1) gives \(O(H e^{-J(H^a)}/\log H)\). The product is \(O(e^{-J(H^a)}/\log H)\) by Mertens, and its error is negligible even if all odd small primes lie in \(Q\). Thus the combined intermediate loss is bounded by
\[
 \ll \frac{x}{\log x}\,\delta^{-1}e^{-J(x^{a\delta})}
                       \big(J(x)-J(z)\big).
\tag{3}
\]

**Large primes.** If \(q>x^{1-\delta}\), then \(h\le x^\delta\). Choose \(0<\delta\le\varepsilon\). Each surviving \(h\) is \(Q\)-free because all its prime factors are below \(z\). The upper-bound prime-pair count used in (1) is still valid, but now truncate the sum to these \(h\). The elementary Euler product bound
\[
 \sum_{\substack{h\le H\\h\ Q\text{-free}}}\frac1{\varphi(h)}
 \le\prod_{\substack{\ell\le H\\\ell\notin Q}}
         \left(1+\frac{\ell}{(\ell-1)^2}\right)
 \ll \log(2H)e^{-J(H)}
\]
gives a loss
\[
 \ll (\delta+1/\log x)e^{-J(x^\delta)}x/\log x.
\tag{4}
\]
Here all sets \(Q\) omit 2 by definition. The factor \(1+\ell/(\ell-1)^2\) differs from \((1-1/\ell)^{-1}\) by relative \(1+O(1/\ell^2)\).

## Harmonic mass on good scales

Put \(F(v)=J(\exp(\exp v))\), \(v=\log\log x\). We may assume \(F(U)<\log U\). The remaining conditions \(q^2\mid p-1\) for \(q>U^3\) cost \(O(x/(U^3\log x)+x^{3/4}+\sqrt x)\) per band: use Brun–Titchmarsh for \(q\le x^{1/4}\) and sum \(x/q^2+1\) for larger \(q\le\sqrt x\). This is negligible against (2).

Choose \(\delta>0\) sufficiently small and then choose \(b>0\) sufficiently small, both absolute. Take a fixed \(C_0\) larger than \(|\log \varepsilon|,|\log \delta|,|\log(a\delta)|\). Call a band good if \(F(v)-F(v-C_0)\le b\). On a good band all the \(J\)-values in (2)–(4) differ by at most \(b\). The large-prime loss relative to (2) is \(O(\delta e^b)\), and the intermediate loss is \(O(\delta^{-1}b e^b)\). Our choices absorb both (as well as the large square exclusions). Thus on each good band there are \(\gg e^{-F(v)}x/\log x\) eligible primes.

Bad bands have total harmonic scale weight \(\sum_{\rm bad}1/\log x\ll_{C_0}F(U)/b\). To see this, each reciprocal \(1/q\) contributes to \(F(v)-F(v-C_0)\) only for \(v\) in a fixed-length interval of length \(C_0\); adjacent dyadic bands have \(v\)-spacing comparable to \(1/\log x\). Since \(F(U)<\log U\), the good bands in \(U/2\le v\le U\) still have scale weight \(\gg U\). Every eligible prime there lies in \(Q\), aside from the fixed finite exceptions in the arithmetic obstruction. Summing their reciprocal masses gives
\[
       F(U)-F(U/2-C_0)\gg Ue^{-F(U)} .
\tag{5}
\]

To solve (5), take \(U_j=2(U_{j-1}+C_0)\) from a sufficiently large starting point, so \(U_j/U_{j-1}<e\), and put \(G_j=e^{F(U_j)}\). If \(F(U_j)\ge\log U_j\) then \(G_j\ge U_j\). Otherwise, on a jump at most 1, (5) and the mean-value theorem give \(G_j-G_{j-1}\gg U_j\). On a jump larger than 1, \(G_j>eG_{j-1}\), which preserves \(G_j\gg U_j\) by induction. Monotone interpolation gives \(e^{-F(U)}\ll1/U\).

Finally the dimension-one upper sieve on integers avoiding \(q\in Q\) up to \(X^\varepsilon\) gives \(N_S(X)\ll X\exp(-J(X^\varepsilon))\ll X\exp(-F(U))\), since the reciprocal mass of all primes in \((X^\varepsilon,X]\) is bounded. This proves the ceiling with no assumption on the prime density of \(S\).

## Many simultaneous witnesses in every positive-density semigroup

If \(N_S(X)\) has positive upper natural density, then \(\sum_{q\in Q}1/q<\infty\): avoiding any fixed finite part of \(Q\) bounds that density by the corresponding product \(\prod(1-1/q)\). In this case the foregoing prime sieve gives \(\gg_S x/\log x\) eligible primes in **each** residue class in every sufficiently late dyadic band. Indeed \(F(U)\) is bounded, so \(\delta\) can be a fixed small constant and the intermediate-prime cost in each band tends to zero relative to \(x/\log x\), by convergence of the omitted reciprocal sum. The square-divisibility exclusions still cost \(o(x/\log x)\) beyond the small sieve.

In infinitely many dyadic bands both classes retain \(\gg_S x/\log x\) eligible primes belonging to \(S\). Otherwise one class would lose that many to \(Q\) in every sufficiently late band, making \(\sum_{q\in Q}1/q\) diverge by comparison with \(\sum_j1/j\). In any of these bands take \(n\) to be the least common multiple of \(p(p-1)/2\) over the eligible primes in \(S\) of both classes there. This \(n\) is odd, squarefree and supported on \(S\), and every chosen prime gives the corresponding square witness at \(n\). The product of the chosen primes divides \(n\), while \(n\) divides the product of their \(p(p-1)/2\). Thus \(\log n\asymp_S x\), and there are \(\gg_S\log n/\log\log n\) distinct prime-square witnesses in **each** sign simultaneously along these exponents.

*AI-assisted proof note. The [ordinary-square-free semigroup constructions](dyadic-ordinary-free-semigroups.md) avoid ordinary witnesses but are not asserted to consist of genuinely squarefree values.*
