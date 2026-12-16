# A log-log lower bound for dyadic ordinary-square-free multiplicative families

For all sufficiently large \(X\), there is a set of odd primes \(S_X\) such that every positive integer supported on \(S_X\) has no ordinary prime-square divisor in either \(2^n-1\) or \(2^n+1\), and
\[
 \#\{n\in(X/2,X]: n\text{ is supported on }S_X\}
       \gg \frac{X}{(\log\log X)^C}
\]
for an absolute \(C\). Here and throughout, primes supported on a set are allowed with arbitrary multiplicities. Here \(p\) is ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). The gain is a quantitative count *within one common supporting semigroup for each \(X\)*, not a new unrestricted ordinary-square-free count. Exact-order Wieferich squares are not controlled.

## Independent Chebotarev conditions

For an odd prime \(q\), mark \(p\) if \(p\equiv1\bmod q\) but \(p\) does not split completely in \(K_q=\mathbb Q(\zeta_q,2^{1/q})\); this implies \(q\mid\operatorname{ord}_p(2)\). The marked set has density \(1/(q-1)-1/[q(q-1)]=1/q\). For any odd squarefree \(d\), the compositum of \(K_q\), \(q\mid d\), is \(K_d=\mathbb Q(\zeta_d,2^{1/d})\): the cyclotomic generators and radical generator follow from coprimality and Bézout. The polynomial \(T^d-2\) is Eisenstein at a prime above the unramified prime 2 of \(\mathbb Q(\zeta_d)\). Therefore \([K_d:\mathbb Q]=d\varphi(d)=\prod_{q\mid d}[K_q:\mathbb Q]\), so the Galois group is the direct product via restriction. The simultaneous marked condition has density \(1/d\).

Write \(n_d=[K_d:\mathbb Q]\) and \(\Delta_d=|\operatorname{disc} K_d|\). The tower discriminant formula, the cyclotomic discriminant bound, and the polynomial discriminant \(d^d2^{d-1}\) in absolute value give \(\Delta_d^{1/n_d}\le2d^2\) and \(\log\Delta_d\ll d^2\log(2d)\). Put \(z=(\log t)^{1/200}\) and \(T=\operatorname{Li}(2t)-\operatorname{Li}(t)\). Uniformly over odd squarefree \(d\le z^2\), the number of primes \(p\in(t,2t]\) marked at every \(q\mid d\) is
\[
 \frac{T}{d}+O\!\left(t e^{-c(\log t)^{2/5}}\right).
\tag{1}
\]
For \(d>1\), the hypotheses of [Lagarias–Odlyzko, Theorems 1.3 and 1.4](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5) hold, since \(n_d(\log\Delta_d)^2\ll d^6\log^2(2d)=o(\log t)\). The ordinary error \(t e^{-c\sqrt{\log t/n_d}}\) has more than enough saving. A possible exceptional zero is also harmless: \(K_d/\mathbb Q\) is normal, and Theorem 1.4 implies \(1-\beta_0\gg1/\max(\log\Delta_d,\Delta_d^{1/n_d})\), which is \(\gg (\log t)^{-1/20}\) in this range. This absorbs the exceptional term. Sum the class estimates over at most \(n_d\) classes and evaluate at both endpoints; the polylogarithmic factor fits in (1). For \(d=1\), use the ordinary prime number theorem with its classical error term.

## An elementary upper-bound sieve for unmarked primes

Let \(a(p)\) be the product of odd primes \(q\le z\) that mark \(p\), and let \(\mathcal D\) consist of the odd squarefree integers at most \(z\). For real weights \(\lambda_d\) supported on \(\mathcal D\) with \(\lambda_1=1\), the indicator \(a(p)=1\) is at most \((\sum_{d\mid a(p)}\lambda_d)^2\). By (1) the sum over \(p\in(t,2t]\) is bounded by
\[
 T\sum_{d,e\in\mathcal D}\frac{\lambda_d\lambda_e}{[d,e]}
 +O(t e^{-c(\log t)^{2/5}} z^4)
\]
as long as \(|\lambda_d|\le d\). To diagonalize the main term, put \(y_r=\sum_{r\mid d,\ d\in\mathcal D}\lambda_d/d\). The identity \(\gcd(d,e)=\sum_{r\mid(d,e)}\varphi(r)\) gives \(\sum_{d,e}\lambda_d\lambda_e/[d,e]=\sum_r\varphi(r)y_r^2\), while \(\lambda_1=\sum_r\mu(r)y_r\). Choose
\[
 G(z)=\sum_{r\in\mathcal D}\frac1{\varphi(r)},\qquad
 y_r=\frac{\mu(r)}{G(z)\varphi(r)}.
\]
Reverse divisor inversion defines \(\lambda_d\) and gives \(\lambda_1=1\) and \(|\lambda_d|\le d\sum_{r\in\mathcal D}1/(G(z)\varphi(r))=d\). The main term is \(T/G(z)\). Odd squarefree integers have positive density and \(\varphi(r)\le r\), so \(G(z)\gg\log z\). Thus for every sufficiently large \(t\),
\[
 \#\{p\in(t,2t]:\text{ no odd }q\le(\log t)^{1/200}\text{ marks }p\}
   \ll \frac{t}{\log t\,\log\log t}.
\tag{2}
\]

## Turning prime counts into exponent counts

Put \(Y=(\log X)^{1/200}\) and choose \(S_X\) to be the primes \(p>Y\) marked by at least one odd \(q\le Y\). For an exponent \(n\) supported on \(S_X\), a prime factor \(p\) of \(n\) has \(q\mid\operatorname{ord}_p(2)\) for some \(q\le Y\), but \(q\nmid2n\); hence \(p\nmid 2^{2n}-1\). By lifting the exponent an ordinary square would require \(p\mid n\), so none occurs.

For \(Y<p\le X\), all primes excluded from \(S_X\) are counted by (2) on their dyadic shell (the shell's \(z\) is at most \(Y\)). Summing reciprocal error weights over shells gives
\[
 \sum_{\substack{p\le X/2\\p\notin S_X}}\frac1p
       \ll \log\log Y+\log_3 X \ll \log_3 X ,
\]
where \(\log_3 X=\log\log\log X\). It follows from prime Mertens that
\[
 \Pi=\prod_{\substack{p\le X^{1/10}\\p\in S_X}}(1-1/p)^{-1}
        \gg \frac{\log X}{(\log\log X)^C}.
\]
The product equals the total harmonic mass \(\sum_m1/m\) over integers supported on its primes. Normalize these weights to a probability distribution. The expected value of \(\log m\) is \(\sum_{p\le X^{1/10},\ p\in S_X}\log p/(p-1)\le(1/10+o(1))\log X\). Hence a fixed positive fraction of the harmonic mass has \(m\le\sqrt X/8\). For each such \(m\), (2) and the prime number theorem supply \(\gg X/(m\log X)\) allowed primes in \((X/(2m),X/m]\). Each product \(mp\) is in the target interval, and it is counted once because the selected \(p>\sqrt X\) is its unique prime larger than \(\sqrt X\). Summing gives the claimed bound.

*AI-assisted proof note. See also the [single prime-density-one supporting set](dyadic-ordinary-free-semigroups.md). Both statements concern ordinary squares, not the fixed-shift infinitude questions.*
