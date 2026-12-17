# Phase-free actual factorial owners on structured superlinear prime corridors

*AI-assisted proof note.* Take \(X\le n\le 2X\), fix a real \(\delta>0\), and consider primes \(p\asymp Y=X^{1+\delta}\). Let \(f_X:[X,2X]\to\mathbb R\) be increasing and satisfy fixed two-sided slope bounds \(f_X(v)-f_X(u)\asymp X^\delta(v-u)\) for \(u<v\). We look at \(|p-f_X(n)|\le w\) and fixed nonzero integer \(c\) in \(p\mid n!+c\). Every bound below covers prime-square owners and requires no hypothesis on any factorial lift digit.

The combinatorial input is the [phase-free multi-interval owner bound](factorial-moving-corridor-prime-incidences.md). If the eligible index fibers over primes have covers by in total \(K\) intervals and summed diameters \(V\), then
\[
\#\text{incidences}\ll K+V/D+D^4\frac{\log(2D)}{\log Y}
\tag{1}
\]
for \(2\le D<Y/C\) at fixed comparison bounds. Assign each row uniquely to an interval, order actual contacts within it, partition into triples, and aggregate nonzero resultants of two distinct translated irreducible factorial-gap polynomials. In the range below \(V\) is polynomial in \(X\); taking \(D\asymp (1+V)^{1/5}\) shows that \(K=o(X)\) and \(V=o(X^{5/4})\) imply \(o(X)\) incidences.

## A moving congruence tied to the row

Suppose \(0<\delta<1\) and \(\delta\le\beta<(1+\delta)/2\). Put \(m(n)=\lfloor n^\beta\rfloor\). For each integer \(m\) choose an arbitrary residue class \(a_m\bmod m\), independently at each dyadic scale. The eligible primes have
\[
p\equiv a_{m(n)}\pmod{m(n)},\qquad |p-f_X(n)|\le w.
\]
Then there are \(o(X)\) owner incidences if
\[
w=o\!\left(X^{\min(\beta+1/4,\,1)}\log X\right).
\]
For example \(p\asymp n^{1+\delta}\) with \(p-1\) divisible by \(\lfloor n^\beta\rfloor\) is covered for the *whole* indicated horizontal aperture. The modulus changes with every subblock; no fixed arithmetic progression is imposed.

Proof: each \(m\asymp X^\beta\) is taken on a contiguous row block of length \(O(B)\), \(B=X^{1-\beta}\). Candidate primes for that \(m\) lie in one interval of length \(O(L+w)\), \(L=X^{1+\delta-\beta}=X^\delta B\), which we may pad to length \(\gg L+w\). Since \(1+\delta-2\beta>0\), the interval Brun–Titchmarsh upper bound is \(O((L+w)/(\varphi(m)\log X))\) for a reduced class. A nonreduced class contains no prime in this range (any such prime divides \(m\ll Y\)). The familiar elementary bound \(\sum_{m\asymp T}1/\varphi(m)\ll1\) follows from \(m/\varphi(m)=\sum_{d\mid m}\mu(d)^2/\varphi(d)\), averaging, and the convergent series \(\sum_d\mu(d)^2/(d\varphi(d))\). Hence the total count of \((p,m)\) candidates is \(K\ll(L+w)/\log X\). For each such pair the eligible rows span \(O(\min(B,w/X^\delta))\), and different \(m\)-blocks for a single \(p\) are disjoint. Because \((L+w)\min(B,w/X^\delta)\le 2Bw\), we get \(V\ll Bw/\log X\). Now \(L\le X\) and the stated aperture gives both conditions for (1). The same estimates just pick up a factor \(R\) for up to \(R\) residue classes per \(m\), so \(R(L+w)=o(X\log X)\) and \(RBw=o(X^{5/4}\log X)\) suffice for a growing menu.

## Large power factor in a translated prime

Fix \(a\ne0\), an integer \(k\ge2\), and \(0\le\eta<1-(1+\delta)/k\). Require \(d^k\mid p-a\) for at least one integer
\[
d\ge X^{(\delta+\eta)/(k-1)}.
\]
There are \(o(X)\) owner incidences in any width
\[
w=o\!\left(X^{\delta+\eta+1/4}\log X\right).
\]
This applies to a square factor of \(p-a\) for \(0<\delta<1\). With \(k>1+\delta\) it applies at any fixed polynomial prime scale.

Proof: write \(D_0=X^{(\delta+\eta)/(k-1)}\). Pick fixed \(\epsilon>0\) small enough that
\((1+\delta)(1+(k-1)\epsilon)/k<1-\eta\). For \(D_0\le d\le Y^{(1-\epsilon)/k}\), Brun–Titchmarsh gives \(O(Y/(\varphi(d^k)\log Y))\) candidate primes per reduced class, and nonreduced classes contribute none beyond \(|a|\). The preceding mean bound gives \(\sum_{d\ge D_0}1/\varphi(d^k)\ll_k D_0^{1-k}\) by dyadic summation. For \(d>Y^{(1-\epsilon)/k}\), sum even all integers in the class via \(\sum_{Y^{(1-\epsilon)/k}<d\ll Y^{1/k}}O(Y/d^k+1)=O(Y^{(1+(k-1)\epsilon)/k})\). Consequently the prime menu has \(M\ll X^{1-\eta}/\log X\); do not assert an accompanying lower bound. Each prime's vertical fiber has diameter \(O(w/X^\delta)\), so \(K\le M=o(X)\) and \(V\ll w X^{1-\eta-\delta}/\log X=o(X^{5/4})\). Apply (1).

These are superlinear prime scales, but still structured families. They do not bound unrestricted singleton prime-square owners in a superlinear band. The refinements are direct combinations of Brun–Titchmarsh with the fixed-c factorial combinatorial input; the sieve alone only bounds the prime-fiber count and does not control the number of physical contact rows per fiber.

## A broad shifted-prime divisor condition just above the \(X\log X\) scale

Put \(\kappa=1-(1+\log\log 2)/\log 2=0.08607\ldots\) and \(L_F=(\log X)^{1+\kappa}(\log\log X)^{3/2}\). Let \(X\le Y=o(XL_F)\), take fixed \(0<\theta<1/2\), and require \(p-a\) to have a divisor in \((Y^\theta,2Y^\theta]\) for fixed nonzero integer \(a\). Suppose the curve slope is comparable to \(Y/X\), and \(p>n\) as always. Then widths \(w=o(X^{1/4}L_F)\) yield \(o(X)\) actual owner incidences. In particular \(Y\asymp X(\log X)^{1+\kappa}\) is admissible, beyond the previous unrestricted \(o(X\log X)\) scale in this structured family.

Indeed [Ford, Theorem 6 and the estimates for dyadic divisor intervals](https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf) give \(M\ll Y/L_F\) by using an upper \(x\) comparable to \(Y\) and \(y=Y^\theta\); the interval length \(y\) easily exceeds \((\log y)^{2/3}\) and \(y\le\sqrt{x}\). Then \(K\le M=o(X)\) and \(V\ll M w X/Y\ll w X/L_F=o(X^{5/4})\). Applying (1) bounds all true physical contacts. Unlike the high power-divisor condition, this is merely a divisor in a dyadic interval and has only a logarithmic rarity bound.
