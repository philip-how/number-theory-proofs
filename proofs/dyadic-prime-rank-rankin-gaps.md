# Erdős–Rankin gaps in prime dyadic ranks

*AI-assisted proof note, 16 December 2026. The covering is a variant of the classical Erdős–Rankin construction; Linnik's theorem is used to make the rank itself prime. This does not prove squarefree infinitude.*

Write \(\log_j\) for the \(j\)-fold iterated logarithm. There is an absolute \(c>0\) and there are infinitely many odd primes \(r\) such that
\[
 2rk+1\quad\hbox{is composite for every}\quad
 1\le k\le c\log r\,\frac{\log_2 r\,\log_4 r}{(\log_3 r)^2}.
\]
The rank \(r\) can additionally lie in any fixed reduced residue class, with the cutoff constant then allowed to depend on it. Consequently all prime divisors of \(2^r-1\), and all prime divisors of \(2^{2^s r}+1\) outside the fixed seed \(2^{2^s}+1\), exceed
\[
 c\,r\log r\,\frac{\log_2 r\,\log_4 r}{(\log_3 r)^2}.
\]
The same \(r\)'s work for every \(s\) in any fixed finite menu. The seed valuation is unchanged for large \(r\), so a squarefree seed gives avoidance of **every** square below this cutoff. This includes Wieferich squares as well as ordinary ones, but the factors above the cutoff remain uncontrolled.

## Covering with nonzero residue classes

For a large parameter \(y\), set
\[
 \log z=\frac{\log y\,\log_3 y}{C\log_2 y},\qquad
 L=\left\lfloor c_0y\frac{\log z}{\log_2 y}\right\rfloor ,
\]
with fixed \(C\) sufficiently large and \(c_0>0\) sufficiently small. Choose residue \(2\bmod q\) for odd primes \(q\le z\), and residue \(1\bmod q\) for \(z<q\le y\). Finitely many primes dividing a prescribed progression modulus can be omitted. The nonzero requirement is important: to turn a covering residue \(b_q\) for \(k\) into a congruence for the prime \(r\), one must be able to impose \(r\equiv-(2b_q)^{-1}\bmod q\).

For a surviving \(k>1\) let \(m=k-1\). It has no prime factor in \((z,y]\), since every such factor would give \(k\equiv1\bmod q\). Hence \(m\) is \(z\)-smooth, or is \(sP\) with a single prime \(P>y\) and \(s\le L/y\), since \(L<y^2\). The first choice of residues also requires \(sP-1\) to have no odd prime factor at most \(z\) (apart from the fixed omitted primes).

The smooth-count contribution is \(o(y/\log y)\). To check it with Rankin's elementary trick, let \(u=\log L/\log z\), \(\lambda=\tfrac12\log u\), and \(\sigma=1-\lambda/\log z\). Then
\[
 \Psi(L,z)\le L^\sigma\prod_{q\le z}(1-q^{-\sigma})^{-1}
 \ll L\log z\,\exp\{-\lambda u+O(\lambda e^\lambda)\}.
\]
For the product, the prime reciprocal sum gives the \(\log z\) factor; the additional log contribution is \(O(\sum_{q\le z}(q^{1-\sigma}-1)/q)=O(\lambda e^\lambda)\) by the mean value theorem and \(\sum_{q\le z}(\log q)/q\ll\log z\). Higher powers in the log product contribute \(O(1)\). Here \(\lambda u\sim(C/2)\log_2 y\), so large fixed \(C\) suffices.

## The survivors with one large prime factor

For fixed \(s\), write \(Z=L/s\ge y\). Sieve the integers \(P\le Z\), removing \(P=0\bmod q\) at primes \(q\le R^\theta\), \(R=y^{1/12}\), where \(\theta>0\) is a small fixed constant. True candidates \(P>y\) automatically avoid these classes. At odd \(q\le z\), except the finitely many omitted primes, also remove \(P=s^{-1}\bmod q\) when \(q\nmid s\). For large \(y\), \(z<R^\theta\). If \(\nu(q)\) is the number of forbidden classes, write \(\beta(q)=\nu(q)/q\) and \(h(q)=\beta(q)/(1-\beta(q))\). For squarefree moduli extend both multiplicatively. The Selberg upper-bound quadratic weights with support \(d\le R\) give
\[
 \#\{\text{survivors}\}\ \le\
 Z/G(R)+O(R^6),\qquad G(R)=\sum_{d\le R}h(d),
\]
using only the allowed sieving primes in the sum. For clarity, the intersection count for \(d\) is \(Z\beta(d)+O(\nu(d))\), and the quadratic weights have main factor \(1/G(R)\) and satisfy \(\lvert\lambda_d\rvert\le\prod_{q\mid d}(1-\beta(q))^{-1}\le d\). These follow by diagonalizing the quadratic form and setting each transformed variable to \(\mu(d)h(d)/G(R)\), as in [the Selberg calculation in the prime-support note](polynomial-exponents-sparse-prime-support.md). Since \(\nu([d,e])\le R^2\), summing the errors costs \(O(R^6)\).

The Euler mass \(\prod(1+h(q))\) contributes a fixed fraction to \(G(R)\): in its product probability measure the mean log modulus is \(\sum\beta(q)\log q=O(\log z+\theta\log R)<\tfrac12\log R\) on choosing \(\theta\) small. The reciprocal of the Euler product is
\[
 \ll \frac{1}{\log y\log z}
 \prod_{\substack{q\mid s\\q\ge3}}\frac{q-1}{q-2}.
\]
This follows from Mertens for the one-class primes and the extra sieve at odd \(q\le z\). The omitted fixed primes only affect the constant. Writing the product over \(q\mid s\) as a divisor sum, its reciprocal-weighted sum over \(s\le S\) is \(O(\log(2S))\): the relevant Euler majorant is \(\prod_{q\ge3}(1+1/(q(q-2)))<\infty\). Thus the number of surviving \(m=sP\) is
\[
 \ll \frac{L\log(2L/y)}{\log y\log z}+(L/y)y^{1/2}
 \ll c_0\,\frac{y}{\log y}+o(y/\log y).
\]
With \(c_0\) small this leaves fewer than half the primes in \((y,2y]\), even including \(k=1\) and the smooth cases. Assign each remaining \(k\) its own prime \(q\in(y,2y]\) not dividing \(k\), and choose residue \(k\bmod q\). Since \(L<y^2\), each \(k\) rules out at most one prime in this interval. The resulting residues cover all \(1\le k\le L\), none with a zero residue.

## A prime rank and its factors

Impose \(r\equiv-(2b_q)^{-1}\bmod q\) for the chosen cover, and \(r\equiv1\bmod Q\) for a prime \(e^y<Q<2e^y\). Also impose the optional fixed progression, omitting its prime factors from the cover. This is a reduced CRT class of modulus \(\exp(O(y))\). [Linnik's theorem](https://www.mathnet.ru/php/archive.phtml?jrnid=sm&option_lang=rus&paperid=6196&wshow=paper) supplies a prime \(r\) in it with \(\log r=O(y)\); the \(Q\)-constraint forces \(r>e^y\). Every covered \(2rk+1\) has a divisor \(q\le2y\) smaller than itself. Converting \(L\) using \(\log r\asymp y\) proves the asserted rank gap.

For \(2^r-1\), the order at every prime divisor is \(r\), so its prime divisors are \(1\bmod 2r\). For \(2^{2^s r}+1\), an odd prime divisor has order either \(2^{s+1}\) or \(2^{s+1}r\); the former primes are in the seed and the latter are \(1\bmod 2r\). At a seed prime the lifting-the-exponent formula changes the valuation only if the prime equals \(r\), impossible for large \(r\) and a fixed seed. This proves the stated conclusions. The argument in fact applies to every fixed integer base in place of 2, accounting for the fixed seed factors and their unchanged valuations.
