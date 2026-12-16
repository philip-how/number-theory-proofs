# Large multiplicative families avoiding every ordinary square in \(2^{2n}-1\)

Call an odd prime \(p\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). For every \(\epsilon>0\) there is an unconditional Chebotarev set \(S\) of odd primes of density \(\delta>1-\epsilon\) such that **every integer supported on \(S\)** has no ordinary prime-square divisor in \(2^{2n}-1\), or equivalently in either of \(2^n-1\) and \(2^n+1\). There is no restriction on the multiplicities or number of prime factors of \(n\). The family has size asymptotic to \(C_S X(\log X)^{\delta-1}\) up to \(X\), with \(C_S>0\). There is also a **single** supporting set of prime density one, giving \(X(\log X)^{-o(1)}\) exponents, as shown below. This leaves all base-2 Wieferich square witnesses uncontrolled.

## A finite set of small order primes

For an odd prime \(q\), let \(K_q=\mathbb Q(\zeta_q,2^{1/q})\), of degree \(q(q-1)\). Indeed 2 is unramified in \(\mathbb Q(\zeta_q)\), and \(T^q-2\) is Eisenstein at a prime above 2. For \(p\nmid2q\), complete splitting in \(K_q\) is equivalent to \(p\equiv1\bmod q\) and 2 being a \(q\)-th power modulo \(p\). If \(p\equiv1\bmod q\) but does not split completely, the cyclic group modulo \(p\) shows \(q\mid\operatorname{ord}_p(2)\). The converse need not hold when \(q^2\mid p-1\); only the sufficient condition is used.

For a finite set \(Q\) of odd primes, set
\[
 S_Q=\{p\notin Q\cup\{2\}:\ \exists q\in Q,\ p\equiv1\bmod q
                         \text{ and }p\text{ does not split completely in }K_q\}.
\]
This is a Chebotarev set in the fixed compositum of the \(K_q\). Choose \(L\) large enough that \(\sum_{q>L}1/[K_q:\mathbb Q]<\epsilon/2\), then take \(Q=\{q:L<q\le Y\}\). Under prime density the fixed conditions \(p\equiv1\bmod q\) are independent by the Chinese remainder theorem and the prime number theorem in progressions. The density that none occurs is \(\prod_{q\in Q}(1-1/(q-1))\), which is less than \(\epsilon/2\) for large fixed \(Y\). The density of any complete splitting is at most the sum of its individual densities, less than \(\epsilon/2\). Hence \(S_Q\) has density above \(1-\epsilon\). For instance \(Q=\{3\}\) already gives density \(1/2-1/6=1/3\).

For an ordinary \(p\mid 2^{2n}-1\), write \(d=\operatorname{ord}_p(2)\). Since \((p-1)/d\) is coprime to \(p\), the ordinary condition is \(v_p(2^d-1)=1\). Lifting the exponent therefore gives \(p^2\mid2^{2n}-1\) only when \(p\mid n\). If all prime factors of \(n\) are in \(S_Q\), such a \(p\) has \(q\mid d\) for some \(q\in Q\). But no prime of \(Q\) divides \(2n\), contradicting \(d\mid2n\). Finally the count of supported integers follows from [Wirsing's mean-value theorem](https://doi.org/10.1007/BF01351892) applied to their multiplicative indicator: the fixed-field Chebotarev prime number theorem supplies \(\sum_{p\le x,\ p\in S_Q}\log p\sim\delta x\) and a convergent difference between its prime reciprocal sum and \(\delta\log\log x\) up to a constant. Thus the Euler product in Wirsing's formula is asymptotic to a positive constant times \((\log x)^\delta\).

## A single supporting set of prime density one

Choose a set \(Q_\infty\) of odd primes of natural prime density zero with divergent reciprocal sum. For example, in each interval \((2^j,2^{j+1}]\) take the least \(\lfloor M_j/\log(j+2)\rfloor\) primes, where \(M_j\) is the number of primes in that interval. The prime number theorem gives density zero (also for cutoffs inside the intervals) and reciprocal mass \(\gg1/(j\log j)\) in the \(j\)-th interval for large \(j\).

Allow a prime outside \(Q_\infty\cup\{2\}\) if it passes the same sufficient condition defining \(S_Q\) for at least one \(q\in Q_\infty\). Given \(\epsilon>0\), take a large \(L\), then a finite \(Q\subset Q_\infty\cap(L,\infty)\) with enough reciprocal mass. The preceding finite Chebotarev argument supplies a supporting set of density \(>1-\epsilon\) inside the resulting infinite set, apart from removing the prime-density-zero set \(Q_\infty\). Thus the resulting set \(S_\infty\) has prime density one. The same ordinary-square exclusion applies, since every constituent prime of \(n\) has an order prime in \(Q_\infty\), and no such order prime divides \(2n\).

The complement of \(S_\infty\) has reciprocal mass \(o(\log\log X)\) up to \(X\), by partial summation of its prime counting function. Wirsing's theorem for the supporting indicator then gives a number of exponents \(X(\log X)^{-o(1)}\). This family does not have positive natural density: forbidding the members of any finite subset of \(Q_\infty\) bounds its upper density by the product of the corresponding factors \(1-1/q\), and those products tend to zero because the reciprocal sum diverges.

## One common band for all products

There is also an unconditional quantitative finite-band version. Let \(y=(\log X)^{1/10}\), and consider primes \(p\in(X,2X]\). Outside \(O_\eta(X/(\log X\log_3 X))\) primes, at least \((1-\eta)\log_3 X\) **odd** primes \(q\le y\) divide \(\operatorname{ord}_p(2)\), for each fixed \(\eta>0\). In particular, every product, with arbitrary multiplicities, of the surviving primes in this band is ordinary-square-free. The certifying \(q\)'s are all below the band and cannot divide such a product.

For the count, put \(D(p)=\#\{q\le y:q \text{ odd prime},\ p\equiv1\bmod q\}\). The prime number theorem in progressions in its Siegel–Walfisz range gives mean \(\mu=\sum_{3\le q\le y}1/(q-1)=\log_3 X+O(1)\) and variance \(O(\mu)\); use moduli \(q_1q_2\le y^2\) for cross terms. Summed errors in both moments are negligible because \(y\) is a fixed power of \(\log X\). A failure \(q\mid p-1\) but \(q\nmid\operatorname{ord}_p(2)\) implies that \(p\) splits completely in \(K_q\). The average number of these failures is \(O(1)\), uniformly across the band. To see this, \(\log|\Delta_{K_q}|=O(q^2\log q)\) by the tower formula and the discriminant of \(T^q-2\). Thus \(\log X\) exceeds \(10[K_q:\mathbb Q](\log|\Delta_{K_q}|)^2\) for every \(q\le y\) and all sufficiently large \(X\). The [unconditional Lagarias–Odlyzko bound, Theorem 1.3](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko.pdf#page=5) gives a splitting upper bound
\[
 2\operatorname{Li}(2X)/[K_q:\mathbb Q]
      + O\bigl(X e^{-c(\log X)^{2/5}}\bigr).
\]
The factor two covers a possible exceptional-zero term without any zero hypothesis. Summing the main terms uses \(\sum_q1/(q(q-1))<\infty\), and summing the errors still gives \(o(X/\log X)\). Chebyshev for \(D(p)\) and Markov for the failures now give the stated exceptional bound.

*AI-assisted proof note. The [ordinary dyadic modulus sieve](ordinary-dyadic-modulus-tail-and-strata.md) treats ordinary witnesses without choosing a common supporting prime set. Neither approach shows squarefreeness against the remaining Wieferich primes.*

## Quantitative multipliers that also preserve the first Wieferich valuations

Fix an integer \(J\ge1\), let \(L=\log\log X\), and put \(H=\exp(L^J)\). There are
\[
\gg_J X/(\log\log X)^{C_J}
\]
odd squarefree multipliers \(v\in(X/2,X]\), for a constant \(C_J\), with the following simultaneous properties for every \(s\ge0\):

- Neither \(2^{2^s v}-1\) nor \(2^{2^s v}+1\) has an ordinary prime-square divisor.
- For either sign and every prime \(p\le H\), the valuation in \(2^{2^s v}\pm1\) equals its valuation in the corresponding anchor \(2^{2^s}\pm1\). This includes genuine Wieferich primes, rather than just ordinary ones.

For the proof, let the forbidden small order primes be the odd primes \(\ell\le(\log X)^{1/40}\). Allow a prime \(p>H\) if \(p\equiv1\bmod\ell\) and 2 is not an \(\ell\)-th power modulo \(p\) for at least one of those \(\ell\). Every allowed prime has such an \(\ell\) dividing \(\operatorname{ord}_p(2)\). In a dyadic prime interval \([y,2y]\) above \(H\), one may use just the auxiliary primes up to \((\log y)^{1/40}\). The [Kummer and Selberg estimate for factorial exponents](factorial-exponent-prime-support.md), applied to the same local events with radical 2, bounds primes that fail all these gates by \(O(y/(\log y\log\log y))\). The simultaneous prime-event density is \(1/d\) for squarefree products \(d\) of auxiliary primes: the field is \(\mathbb Q(\zeta_d,2^{1/d})\), and the prime 2 is unramified in \(\mathbb Q(\zeta_d)\), so the radical degree is \(d\). The discriminant and Chebotarev estimates in that argument apply unchanged.

By partial summation, the failed gates above \(H\) contribute at most \(O(\log\log\log X)\) to prime reciprocal mass. The primes at most \(H\) contribute \(O_J(\log\log\log X)\). Thus the Euler weight of squarefree \(z\) supported on allowed primes below \(X^{1/16}\) is \(\gg_J \log X/L^{C_J}\). Normalize its weights \(1/z\); as usual the mean of \(\log z\) is at most \((1/16+o(1))\log X\). At least half the weight therefore has \(z\le X^{1/4}\). For each such \(z\) append an allowed prime \(P\in(X/(2z),X/z]\). The dyadic failure bound and the prime number theorem give \(\gg X/(z\log X)\) choices; \(P\) is the unique largest prime. The resulting \(v=zP\) are distinct, with the asserted count.

An ordinary square in either sign would force \(p\mid v\), but any such \(p\) has an odd forbidden order prime \(\ell\) which does not divide \(v\). This contradicts the order condition even for \(p\) to divide the value. For \(p\le H\), \(p\nmid v\) and every prime dividing the odd part of \(\operatorname{ord}_p(2)\) is at most \(H\). Since \(v\) is \(H\)-rough, divisibility of the value forces that odd part to be one. In that case the sign condition is already satisfied by the anchor, and LTE leaves its valuation unchanged. If the anchor does not satisfy the condition, neither does the multiplied row. This does not address new Wieferich squares above the cutoff.
