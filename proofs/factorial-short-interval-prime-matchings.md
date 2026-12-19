# Distinct prime divisors in short windows of shifted factorials

These are prime-divisor matching results. They do not prescribe the valuations of the assigned primes or settle either fixed-shift question in Erdős #1102.

[Convariance, Theorem 1.1](https://hexagonmath.org/pdf/2612.01395v1), proves a global matching with \(o(X)\) deficiency for one polynomial shift. Its use of Taylor-order isolation and valuation-vector counting motivates the proof below. In a short window one can separate consecutive Taylor truncations directly, and localize the small-prime data to the integers in that window.

## A uniform matching bound

Fix \(0<\alpha<1\). Let \(X,H\) be positive integers, with \(H\to\infty\) and \(H=o(X)\), and put
\[
q=\lfloor X/(4H)\rfloor,\qquad
T=\#\{X<j\le X+H:P^+(j)>H\}.
\]
Take any \(k\le q\) distinct nonzero integers \(c_i\) with \(|c_i|\le X^\alpha\), and any real \(Z\ge X+H\). Among the \(kH\) pairs \((n,i)\) with \(X<n\le X+H\), all but at most
\[
T+\pi(H)+\pi(Z)-\pi(X)+k+O_\alpha(kH/q)
\tag{1}
\]
can be assigned pairwise distinct primes \(p>Z\) dividing \(n!+c_i\). The bound is uniform in the menu and in \(Z\). In particular, at \(Z=X+H\) a growing menu \(k\to\infty\) has a matching covering \(1-o(1)\) of its pairs in every such window, using even the trivial bound \(T\le H\).

### Taylor-order isolation

Write \(R_{ni}=1+c_i/n!\), \(C=\max_i |c_i|\), \(K=(1-\alpha)q/2\), and \(B=\lfloor X^K\rfloor\). Products of the \(R_{ni}\) with exponents from \(0\) through \(B\) are distinct. To see this, a collision gives integers \(|e_{ni}|\le B\) and \(\sum e_{ni}\log R_{ni}=0\). For each \(\ell=q-1,\ldots,q+k-1\), let \(F_\ell\) retain precisely the terms of orders \(1\) through \(\ell\) in the logarithmic series. Its denominator divides
\[
D_\ell=\operatorname{lcm}(1,\ldots,\ell)\,((X+H)!)^\ell .
\]
Since \(|c_i|/n!\le X^\alpha/(X+1)!\), the omitted series in absolute value is at most \(2 k H B(C/(X+1)!)^{\ell+1}\). By \(\ell H\le X/2\), \(\ell=O(X/H)\), and \(H\to\infty\), the logarithm of this bound times \(D_\ell\) is at most
\[
-\log((X+1)!)+\ell H\log(X+H)+O(\ell\log X+\log B+\log X)
\le -(1/2-o(1))X\log X .
\]
Here even the bound \(\log\operatorname{lcm}(1,\ldots,\ell)\le\ell\log\ell\) suffices. Thus \(D_\ell F_\ell\) is an integer of magnitude less than one and vanishes. Subtracting consecutive truncations shows that for every \(\ell=q,\ldots,q+k-1\),
\[
\sum_{X<n\le X+H} \frac{a_{n,\ell}}{(n!)^\ell}=0,\qquad
a_{n,\ell}=\sum_i e_{ni}c_i^\ell .
\]
If \(r\) is the first row with \(a_{r,\ell}\ne0\), divide by \((r!)^{-\ell}\). The sum after \(r\) has absolute value at most \(kBC^\ell X^{-\ell}/(1-X^{-\ell})=o(1)\), whereas \(a_{r,\ell}\) is a nonzero integer. Therefore every \(a_{n,\ell}\) vanishes. For each row the matrix \((c_i^\ell)_{\ell=q}^{q+k-1}\) is a Vandermonde matrix with its columns multiplied by \(c_i^q\ne0\). Hence all \(e_{ni}=0\).

### Encoding the valuations

Take an arbitrary subset of \(s\) pairs, and let \(d\) count primes \(p>Z\) adjacent to it. Use exponent vectors \(b_{ni}\in\{0,\ldots,B\}\) on just this subset (zero elsewhere). Their \((B+1)^s\) products are distinct. For \(p\le X\), \(v_p(n!+c_i)=v_p(c_i)\): this is immediate for \(p\nmid c_i\), and if \(p\mid c_i\) then \(p\le X^\alpha\) and \(v_p(n!)>v_p(c_i)\) for large \(X\). Thus the numerator valuations at \(p\le X\), and the contribution of the common denominator \(X!\), are determined by the \(k\) integer totals \(\sum_n b_{ni}\).

For the variable denominator \(\prod_{X<j\le n}j\), encode its combined valuations at \(p\le H\) directly. For all remaining denominator valuations, encode a single total \(\sum_{n\ge j,i} b_{ni}\) for each of the \(T\) increments \(j\) with some \(p>H\). This gives even the denominators' contributions at \(X<p\le X+H\). Finally encode the numerator coordinates directly for \(X<p\le Z\). So \(g=T+\pi(H)+\pi(Z)-\pi(X)+k\) integers suffice for all signed valuations at \(p\le Z\). Each such integer has at most \(\exp(\log B+O(\log X))\) choices, using \(kH\le X/4\) and \(\log(n!+c_i)=O(X\log X)\).

At \(p>Z\) the coordinates are nonnegative, and their sum is \(O(BsX)\) because \(\log p\ge\log X\) and \(p\nmid n!\). The number of possible vectors is at most \(\binom{\lfloor C_1 BsX\rfloor+d}{d}\) for an absolute \(C_1\). If \(d<s\), the logarithm of this count is at most \(d(\log B+\log X)+O(s)\); this uses \(d\log(s/d)\le s\), with the all-zero vector allowed for \(d=0\). Comparing with \(s\log(B+1)\) yields
\[
s-d\le g+O_\alpha((g+d)/q).
\]
If \(g\ge s-d\) the desired bound on deficiency is immediate. Otherwise \(g+d<s\), giving \(s-d\le g+O_\alpha(kH/q)\). The same inequality is trivial for \(d\ge s\). It holds for every subset, so adjoining that many common dummy neighbors and applying Hall's theorem proves (1).

## Two consequences for a fixed menu

1. If \(H=X^{1-o(1)}=o(X)\), every window admits a matching missing \(o(H)\) pairs at \(Z=X+H\). Indeed \(T\le \sum_{a\le (X+H)/H}[\pi((X+H)/a)-\pi(X/a)]\), by writing \(j=ap\) with \(p>H\). Brun–Titchmarsh gives \(T\ll H(1+\log(X/H))/\log X=o(H)\), since \(H/a\ge H^2/(X+H)=X^{1-o(1)}\). In the same range the classical prime number theorem with error term gives \(\pi(X+H+tH\log X)-\pi(X)=(t+o(1))H\) for fixed \(t>0\). Thus at least \((1-t/k-o(1))H\) rows have some shift with a prime divisor above \(X+H+tH\log X\) when \(t<k\). For \(t<1\), at least \((1-t-o(1))H\) rows have all \(k\) shifts assigned distinct primes above the threshold. To see the first count, a row with all shifts lacking such a divisor uses \(k\) unmatched pairs in the high-threshold graph. For the second, discard every row with any unmatched pair.

2. For every fixed \(0<\theta<1\), with \(H=\lfloor X^\theta\rfloor\), almost all starts \(X\) have a matching covering at least \((k-1+\rho(1/\theta)-o(1))H\) pairs at \(Z=X+H\), where \(\rho\) is the Dickman function. [Matomäki–Radziwiłł, Corollary 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf) gives \(T=(1-\rho(1/\theta)+o(1))H\); the floor in the smoothness cutoff can also be handled by sandwiching between fixed powers and then taking their exponents to \(\theta\). For the primes in the window there is no short-interval prime number theorem assumption: at starts \(Y\le X\le2Y\), the mean of \(\pi(X+H)-\pi(X)\) is \(O(Y^\theta/\log Y)\) by counting each prime for at most \((2Y)^\theta+1\) starts. Thus this term is \(o(H)\) for almost all starts, by Markov's inequality. The other errors in (1) are \(o(H)\).

The matching allows extra prime squares, and even an assigned prime can occur to higher power.
