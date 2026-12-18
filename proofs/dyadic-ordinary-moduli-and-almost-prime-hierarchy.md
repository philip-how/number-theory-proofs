# Counting ordinary square moduli and the almost-prime hierarchy

*AI-assisted proof note, related to Erdős #1102. This concerns ordinary prime squares across dyadic levels, not the genuine Wieferich obstruction.*

For each odd prime \(p\), put \(d_p=\operatorname{ord}_p(2)_{\mathrm{odd}}\) and \(b_p=p d_p\). The moduli \(b_p\) are distinct: \(p\) is their largest prime factor. For ordinary \(p\), the exact square-divisor test across both signs and all dyadic colors for an odd part \(u\) is \(b_p\mid u\), as in the [simultaneous avoidance note](fermat-simultaneous-ordinary-square-avoidance.md).

## Counting all moduli, regardless of the lift

Put \(\delta_F=1-(1+\log\log 2)/\log 2\) and \(\rho=3/2-\delta_F\). Then
\[
 \#\{p:b_p\le X\}
 \ll \frac{X^{2/3}}
 {(\log X)^{1+\delta_F/3}(\log\log X)^{\rho/3}}.
 \tag{1}
\]
In particular the reciprocal tail of the moduli is \(O(X^{-1/3}(\log X)^{-1-\delta_F/3}(\log\log X)^{-\rho/3})\).

For \(P<p\le2P\), write \(L=\log P\) and fix \(d=d_p\le X/P\). Exact order \(m=2^j d\) gives \(O(m/L)\) primes by the height of \(2^m-1\). For \(m\le P^{3/4}\), Brun–Titchmarsh in \(1\bmod m\) gives, retaining the dependence on the totient,
\[
 O\!\left(\frac{P}{mL}\frac{d}{\varphi(d)}\right).
 \tag{2}
\]
Summing the geometric sequence of orders around its crossover gives \(O((\sqrt P/L)\sqrt{d/\varphi(d)})\) for each fixed \(d\). The part \(m>P^{3/4}\) costs \(O(P^{1/4})\) by the trivial progression count, also absorbed. Averaging over \(d\le X/P\) removes the extra multiplicative weight, since \(\sum_{d\le D}(d/\varphi(d))^\alpha\ll_\alpha D\) for fixed \(\alpha>0\), by expanding into a nonnegative divisor sum. Thus the dyad bound is \(O(X/(\sqrt P\,L))\).

Now separate \(m\) inside \([\sqrt P/L^B,\sqrt P L^B]\) for a fixed sufficiently large \(B\). Outside, summing the height bound on the lower side and (2) on the upper side, then averaging over \(d\), gives \(O(X/(\sqrt P L^{1+B}))\). Use also the trivial prime bound \(O(P/L)\). Inside, \(m\mid p-1\), so [Ford's Theorems 1(v) and 6](https://arxiv.org/pdf/math/0401223) give an additional bound \(O(P/[L^{1+\delta_F}(\log L)^\rho])\) for the entire dyad. Dyads \(P<X^{1/3}\) are negligible. For the others \(L\asymp\log X\); summing the smaller of each pair of bounds geometrically, the inner crossover is \(P^{3/2}\asymp X(\log X)^{\delta_F}(\log\log X)^\rho\), giving (1). The outer crossover is smaller by taking \(2B>\delta_F\). Partial summation gives the reciprocal-tail assertion.

## Hierarchy on fixed-order almost primes

Write \(\Omega(x)\) for the number of prime factors with multiplicity. Let \(\mathcal B\) contain just the moduli \(b_p\) of ordinary primes. A modulus is **minimal** if no other modulus in \(\mathcal B\) properly divides it. Fix integers \(1\le r<k\). Among odd \(u\le X\) with \(\Omega(u)=k\), count those with **no** modulus dividing \(u\) of complexity \(\Omega(b)<r\), but with some ordinary modulus dividing \(u\). The count is
\[
 \left(\sum_{\substack{b\in\mathcal B\ \mathrm{minimal}\\\Omega(b)=r}}\frac1b+o(1)\right)
 \frac{X(\log\log X)^{k-r-1}}{(k-r-1)!\log X}.
 \tag{3}
\]
If the displayed coefficient is positive, conditionally on this event there is, with probability tending to one, a unique minimal modulus of complexity \(r\); its limiting law gives mass proportional to \(1/b\). The case \(r=1\) recovers the earlier prime-modulus term. The case \(\Omega(b)=k\) alone never gives a competing main term: it forces \(u=b\) and the total is at most (1).

For a fixed \(b\) at complexity \(r\), write \(u=bv\). [Landau's fixed-order almost-prime estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/912EC9C6F7F0978E0E40B93FB418934E/S0013091500021349a.pdf/div-class-title-a-simple-proof-of-a-theorem-of-landau-div.pdf) for odd \(v\) gives its leading term \(1/b\) times the common scale in (3); removing even \(v\) changes only a lower-order term. If a lower-complexity \(b'\) divides \(b\), the fixed \(b\) cannot be counted. Otherwise every obstruction \(b'\) requires \(b'/\gcd(b,b')\mid v\), a divisor of positive complexity. The reciprocal sum of these quotient moduli converges, with a power-saving tail by (1) and the fixed bound \(1/(b'/\gcd(b,b'))\le b/b'\). Applying the uniform Landau upper bound to quotient moduli up to \(\sqrt{X/b}\), and trivial counting above, shows that their union is lower order. When a required quotient already has the full remaining complexity \(k-r\), it fixes \(v\), and (1) bounds these rows. Thus each fixed minimal \(b\) has its own leading term.

Intersections of two different fixed moduli of complexity \(r\) cost at least \(r+1\) prime factors in their least common multiple and are lower order. Contributions from \(\Omega(b)>r\) are also lower order, by the uniform Landau bound for \(b\le\sqrt X\), (1) for exact-complexity rows, and the reciprocal-tail estimate for \(b>\sqrt X\). Moduli of complexity \(r\) beyond any fixed cutoff have total contribution at most a constant times the common scale times their reciprocal tail, plus a power-saving error. Truncating and letting the cutoff grow proves (3) and the conditional uniqueness and law.

The quadratic-scale simple-primitive-prime theorem [for integer cyclotomic values](integer-cyclotomic-simple-primitive-primes.md), with its stated spectral input, also shows that every level coefficient can be positive. For \(r>1\) take an ordinary primitive prime of sufficiently large order \(2^j7^{r-1}\). Then \(b=p7^{r-1}\), and the only possible primes defining a modulus dividing \(b\) are \(p\) and 7. The latter has odd rank 3 and its modulus \(21\) does not divide \(b\); the former defines \(b\) itself. At \(r=1\) the ordinary prime 3 is already enough.
