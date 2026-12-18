# All-height square-divisor exclusion for logarithmically small target orders

*AI-assisted proof note. This uses the independently checked effective abc bound. The result screens a specified order class at every possible prime size, not all squares or squarefree infinitude for a fixed translate.*

Write \(L_i(x)\) for the \(i\)-fold natural logarithm, truncated at 1 when needed. Fix a finite set \(J\) of nonnegative integers. For \(j\in J\), put
\[
 e_j(p)=\operatorname{ord}_p(-3/2^j)\qquad(p\ge5).
\]
Fix \(C>0\) and \(0\le\alpha<1/2\). Call a prime low-order if it has \(e_j(p)\le C(\log p)L_4(p)^\alpha\) for some \(j\in J\). Then:

- On a density-one set of \(n\le X\), no low-order prime \(p>b(X)\) satisfies \(p^2\mid 2^n+3\), for any \(b(X)\to\infty\). There is **no upper cutoff** on \(p\) in this statement.
- For every \(\epsilon>0\) there is a fixed progression of multiples, on which a relative lower proportion at least \(1-\epsilon\) of the terms has no low-order square divisor at all.
- For the exponent \(\alpha=1/2\), the latter assertion remains true with sufficiently small \(C>0\) depending on the chosen progression and desired proportion.

The ratio orders may include \(j=0\), the ordinary target order \(\operatorname{ord}_p(-3)\), or \(j=1\), the order at the squarefree anchor \(2+3=5\). The other ratio orders are screened by the same proof. Large-order singleton witnesses remain open.

## Count primes by exact target order, not by dyadic prime size

For fixed \(j\), a prime with exact order \(e=e_j(p)\) divides the nonzero integer
\[
 N_{j,e}=(-3)^e-2^{je}.
\]
It has \(\log|N_{j,e}|\ll_j e\). Among such primes \(p\le H\) satisfying the low-order condition, each has
\(\log p\ge e/(C L_4(H)^\alpha)\), so at most \(O_j(C L_4(H)^\alpha)\) primes can correspond to this same exact order. There are at most \(C\log H\,L_4(H)^\alpha\) possible \(e\)'s. Therefore the total prime count is
\[
 O_J\big(C^2\log H\,L_4(H)^{2\alpha}\big)
 \tag{1}
\]
for sufficiently large \(H\). In particular the bound does not need a density theorem on multiplicative orders.

If \(p\) is common Wieferich to 2 and 3, then \(p^2\mid N_{j,e}\): both rational bases lift into the prime-to-\(p\) subgroup modulo \(p^2\), so the tame order is unchanged. The [checked effective abc radical bound](https://math.mit.edu/~drew/abc/) applied to the coprime triple of these powers and their difference then gives
\[
 \log p\ll_j e/L_3(e).
\]
Since also \(e\gg_j\log p\) by the size of \(N_{j,e}\), this forces \(e\gg_j\log p\,L_4(p)\). Thus the low-order common-Wieferich primes form a finite set for every fixed \(C\) and \(\alpha\le1/2\).

## Transfer at the full effective height

The same [checked effective abc size bound](effective-abc-high-square-witnesses.md) gives \(\log p\ll n/L_3(n)\) for **every** actual square owner of \(2^n+3\). On \(n\le X\) all owners therefore lie below \(H=\exp(A X/L_3(X))\) for a fixed large \(A\). Since \(L_4(H)\asymp L_3(X)\), (1) is \(O_{J,C}(X L_3(X)^{2\alpha-1})=o(X)\) for \(\alpha<1/2\). This controls one endpoint per prime at the true height bound, not just through polynomial ranges.

Any nonordinary prime that actually has a square hit is common Wieferich and was already handled. For an ordinary prime let \(d_p=\operatorname{ord}_p(2)\). Its square condition occupies at most one class modulo \(p d_p\). Hence for \(p>b(X)\) the bulk costs at most \(X\sum_{p>b(X)}1/(p d_p)=o(X)\); the series converges by \(d_p\gg\log p\) and standard prime counting. Adding the endpoint count proves the first assertion.

For the progression, take \(B\) large enough to contain the finite low-order common Wieferich set and choose \(M\) supported on primes at most \(B\), a multiple of the orders of 2 modulo \(p^2\) for every odd prime \(p\le B\). No such small prime can hit \(2^{Mu}+3\) at square depth. For an ordinary \(p>B\) the period on \(u\) is \(p\,\operatorname{ord}_p(2^M)\). If compatible at all, \(\operatorname{ord}_p(2^M)\) is a multiple of \(\operatorname{ord}_p(-3)\gg\log p\). Thus the main-term cost over \(u\le X\) is \(O(X\sum_{p>B}1/(p\log p))\) uniformly in \(M\), and can be made as small as desired. The effective height ceiling for \(u\le X\) uses \(n\le MX\), so its endpoint cost is still \(o(X)\) for fixed \(M\) and \(\alpha<1/2\).

For \(\alpha=1/2\), first fix \(B\) and \(M\) so that the bulk bound is sufficiently small and, for example, all low-order common Wieferich primes with \(C\le1\) are excluded. Now (1) at the ceiling for \(n\le MX\) costs \(O_J(C^2 M X)\); choose \(C\le1\) small enough. This proves the stated endpoint on the progression.

Neither this result nor the [large-order lower bounds](shifted-powers-required-lifted-order.md) guarantee that one of these ratios has small order at a generic high square witness. The present estimate covers precisely the low-order alternatives given above.


## Other fixed bases and anchors

The same argument works for \(b^n+c\) with fixed \(b\ge2\), \(c\ne0\), \(\gcd(b,c)=1\), and any finite menu of shifts \(j\ge0\) for which \(-c/b^j\notin\{1,-1\}\). Count odd primes not dividing \(bc\). Replace \(N_{j,e}\) by the nonzero integer \((-c)^e-b^{je}\), and use the effective radical bound on the coprime power triples. As before, if a nonordinary base-\(b\) prime has an actual square hit, then it is also Wieferich to base \(c\): both \(b^n\) and \(-c\) have prime-to-\(p\) order modulo \(p^2\). Thus every step of the all-height density-one statement goes through.

For the strong relative-density conclusion, fix a positive index \(n_0\) with \(b^{n_0}+c\ne0\) and no odd prime-square divisor. Use \(n=n_0+Mu\), where \(M\) clears the finitely many small odd primes at the anchor. If a larger compatible prime admits a hit, the order of \(-c/b^{n_0}\) divides the period of \(b^M\) and is at least a fixed positive multiple of \(\log p\), by the same cleared-numerator marker. The nonzero-anchor and coprimality assumptions ensure \(-c/b^{n_0}\ne\pm1\). The main-term tail bound is thus independent of \(M\), as in the \(+3\) proof. Neither variant controls the factor 2 without its separate parity condition, and neither controls arbitrary large-order witnesses.


## Slowly growing menus of multiplicative directions

For the original \(2^n+3\), let \(R=R(X)\ge1\) satisfy
\[
 R^3=o\!\left(L_3(X)^{1-2\alpha}\right),\qquad 0\le\alpha<1/2 .
\]
Instead of the fixed menu of ratios, test every \(2^u(-3)^v\) with integers \(|u|,|v|\le R\), \((u,v)\ne(0,0)\). Then on a density-one set of \(n\le X\), there is no ordinary square owner \(p>b(X)\) of any prime size at which **any** of these directions has order \(e\le C\log p\,L_4(p)^\alpha\). The same conclusion includes common-Wieferich primes \(p>X^\eta\) for any fixed \(\eta>0\).

For a fixed direction and order \(e\), the numerator of \((2^u(-3)^v)^e-1\) is nonzero and has log size \(O(Re)\). Count as in (1) and sum over the \(O(R^2)\) directions. The resulting cumulative prime count through \(H\) is \(\ll_C R^3\log H\,L_4(H)^{2\alpha}\). At the full effective height of square owners its endpoint contribution is \(o(X)\) by the stated assumption on \(R\); the ordinary reciprocal-period tail is unchanged.

For a common Wieferich prime, the ratio order also lifts without a \(p\)-factor. The effective abc bound for the cleared S-unit difference gives \(\log p\ll Re/L_3(Re)\), so a prime in the stated branch must satisfy \(R\gg L_4(p)^{1-\alpha}\). In particular no such common prime exceeds \(\exp(X^{1/2})\) for large \(X\). Below that ceiling the preceding cumulative count gives \(o(X)\) endpoint terms. On actual tame support the base-2 order satisfies \(d_p\gg(\log p)^2\): two of more than \(d_p\) distinct formal products of 2 and \(-3\) in a square of side \(\lfloor\sqrt{d_p}\rfloor+1\) must coincide modulo \(p\), and the resulting nonzero rational relation has log height \(O(\sqrt{d_p})\). Partial summation of the cumulative prime count therefore bounds the total \(1/d_p\) cost of the common branch with \(p>X^\eta\) by \(O_{C,\eta}(R^3 L_4(X)^{2\alpha}/\log X)=o(1)\). This deliberately leaves smaller common primes outside the moving-menu claim. It also does not assert that a generic square owner supplies any such short direction.
