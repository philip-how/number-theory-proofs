# All-height auxiliary and joint order exclusions for actual dyadic factors

AI-assisted proof note, 22 December 2026. These elementary marker arguments concern actual first-level factors, so they exclude squares in the stated cones independently of any lifting hypothesis. They do not cover unrestricted orders.

## 1. Joint target orders at prime exponents of \(2^n+3\)

Let \(r\in[X,2X]\) be prime and \(p>3\) any actual prime divisor of \(2^r+3\). Put
\[
 d=\operatorname{ord}_p(2),\qquad e_j=\operatorname{ord}_p(-3/2^j)
                      =d/\gcd(d,r-j),\quad j\ge0.
\]
Restrict to the nonunit exponent branch \(r\mid d\). Then \(d=r e_0\), \(p>X\), and the prime \(p\) itself determines the prime row \(r=d/e_0\), independently of its height or valuation. For any fixed \(j>0\) and large \(r\), put
\[
                  u_j=e_j/r=e_0/\gcd(e_0,r-j).
\]
We show the following actual all-height exclusions on relative-density-one prime rows.

* If \(e_0=q^k\) with \(q\) prime, fixed \(k\ge2\), then no prime in this branch with
\[
                  u_j\le X^{(k-1)/(k+1)}(\log X)^\rho,\qquad
                  \rho<(k-1)/(k+1)
\]
can divide the actual value.
* If \(e_0\) is any squarefull integer, then the condition \(u_j\le U=o(X^{1/3})\) is impossible on the same density scale. In particular \(e_j=r\) is incompatible with any such off-unit squarefull target order. More generally \(e_j=r\) and \(e_0\) in any fixed sparse menu with count \(O(T^\theta)\), \(\theta<1\), give the same density-one exclusion.
* For \(m\ge2\) distinct fixed positive shifts \(j_i\), no smoothness condition is needed if all \(u_{j_i}\le U=o(X^{(m-1)/(2m)})\). If \(e_0\) belongs to a menu with count \(O(T^\theta/(\log(2T))^\psi)\), it suffices that, with \(E\) a fixed constant times \(U^{m/(m-1)}\), \(E^{1+\theta}/(\log(2E))^\psi=o(X)\).

For the first assertion, for each fixed \(\epsilon>0\), outside \(o(X/\log X)\) prime rows every squarefull divisor of \(r-j\) is at most \(X^\epsilon\): the squarefull count is \(O(\sqrt T)\), so the integer union bound over squarefull \(g>X^\epsilon\), \(g\le2X\), \(g\mid r-j\), is \(O(X^{1-\epsilon/2}+\sqrt X)\). If \(g=\gcd(e_0,r-j)=q^a\) has \(a\ge2\), this gives \(e_0=g u_j\le X^\epsilon U\). If \(a\le1\), \(e_0\le u_j^{k/(k-1)}\). With the stated \(U\) and sufficiently small fixed \(\epsilon>0\), the resulting bound is \(e_0\le E\ll U^{k/(k-1)}\). Each actual prime divides the nonzero integer \((-3)^{e_0}-1\), of log size \(O(e_0)\). The product over prime powers \(e=q^k\le E\) has logarithmic size \(O(E^{1+1/k}/\log(2E))\). Since \(p>X\), and each \(p\) determines one row, this bounds the exceptional rows by
\[
 O\!\left(\frac{E^{1+1/k}}{\log(2E)\log X}\right)
 \ll X(\log X)^{\rho(k+1)/(k-1)-2}=o(X/\log X).
\]
There was no upper restriction on \(p\).

For the second assertion use the stronger fact that, for any \(f(X)\to\infty\), the squarefull divisors of \(r-j\) are all at most \(f(X)\), on relative-density-one prime rows. Indeed \(\sum_{g\ {\rm squarefull}}1/\phi(g)<\infty\) by the squarefull counting bound and the lower totient bound. Apply Brun–Titchmarsh for \(g\le\sqrt X\) to the reduced class \(r\equiv j\bmod g\); nonreduced classes contain no large prime \(r\), and for \(g>\sqrt X\) use the integer count \(O(X^{3/4}+\sqrt X)\). Now \(g=\gcd(e_0,r-j)\) decomposes as a squarefull part at most \(f(X)\) and a squarefree exponent-one part dividing \(\operatorname{rad}(u_j)\), because \(e_0\) is squarefull. Thus \(e_0=g u_j\le f(X)u_j^2\). Choose \(f\) sufficiently slowly increasing that \(E=f(X)U^2=o(X^{2/3})\); the logarithmic marker budget over squarefull \(e\le E\) is \(O(E^{3/2})=o(X)\). The same uniqueness argument proves the exclusion. The more general sparse case \(e_j=r\) gives \(e_0\mid r-j\); the identical large-divisor argument for the sparse menu gives \(e_0\le X^\epsilon\) on density-one prime rows. Sum its marker budgets, taking \(\epsilon\) small.

Finally, for the many-target assertion put \(g_i=\gcd(e_0,r-j_i)\). Primewise, the product of the \(g_i\) divides \(C e_0\), \(C=\prod_{i<l}|j_i-j_l|\): choose the largest prime valuation among the \(g_i\)'s, bounded by that of \(e_0\), and charge every other valuation against the corresponding fixed difference with its maximizer. Hence
\[
                   \prod_i u_{j_i}\ge e_0^{m-1}/C.
\]
This gives the stated \(E\), and the integer marker log budget \(O(E^2)\), or the sparse-menu improvement, finishes the proof. Only actual ordinary factor conditions were used; the conclusions include ordinary and common-Wieferich squares of all heights.

## 2. Simultaneous auxiliary order screening on all Fermat colors

For prime \(r\in[X,2X]\), every prime divisor \(p\) of \(2^{2^s r}+1\) **not dividing the fixed seed** \(2^{2^s}+1\), \(s\ge0\), has exact order \(2^{s+1}r\). Thus \(p>X\), and \(p\) uniquely identifies \(r\) regardless of the color \(s\).

Fix a rational base \(b=A/B>0\), \(b\ne1\), \(A,B\) coprime positive integers. Let \(\mathcal E\) be any menu of exact orders with \(\sum_{e\in\mathcal E}e=o(X)\). Every prime \(p\nmid AB\) with \(\operatorname{ord}_p(b)\in\mathcal E\) divides the nonzero integer product \(\prod_{e\in\mathcal E}(A^e-B^e)\), of log size at most \(\log(\max(A,B))\sum e\). It follows that almost every prime row \(r\) has no such actual offseed prime factor on **any** color \(s\ge0\), at **any** prime height. For example:
* For all orders up to \(U\), take \(U=o(\sqrt X)\).
* For exact orders \(q^k\) with \(q\) prime and \(k\) fixed, take \(U=X^{k/(k+1)}(\log X)^\rho\), \(\rho<k/(k+1)\).
* For a fixed set of \(t\) allowed prime factors of orders, \(U(\log(2U))^t=o(X)\) suffices (by the elementary tuple count).

The same proof works for a growing collection of rational bases, with the sum of their fixed logarithmic heights multiplying the marker budget. If the exact order \(e\) is the same for two fixed independent bases, use their gcd marker, whose logarithm is \(o(e)\) by [Bugeaud–Corvaja–Zannier](https://doi.org/10.1007/s00209-002-0449-z). This permits \(\sum e=O(X)\) instead.

A related joint-relation version is immediate. For fixed multiplicatively independent positive rational bases \(b_1,\ldots,b_m\), if an actual offseed prime has a nonzero relation \(\prod b_i^{a_i}=1\bmod p\) with \(|a_i|\le K\), it divides one of the nonzero cleared relation numerators of log height \(O(K)\). The product has log size \(O(K^{m+1})\). Thus \(K=o(X^{1/(m+1)})\) gives simultaneous all-color, all-height density-one clearance on prime ranks. More generally rectangular boxes have log budget \(O(\prod_i(2K_i+1)\sum_i K_i\log H(b_i))\), where \(H\) is rational height. This counts actual primes independently of any assumption on their square-depth frequency.

## 3. Extension to every odd part, including nonprimitive factors

For a general odd integer \(m\ge1\), an offseed factor of \(2^{2^s m}+1\) has order \(2^{s+1}q\), with \(q>1\) odd and \(q\mid m\). Thus its prime \(p>q\) determines its odd rank \(q\), even though it can now hit many \(m\)'s by divisibility. Different ranks and colors give different exact orders.

Fix the auxiliary rational base \(b\) from §2. On the dyadic rank band \(Q\le q<2Q\), screen prime factors whose exact auxiliary order belongs to a menu \(\mathcal E_Q\). By the same marker, the number of such primes across all colors and all heights is
\[
           O_b\left(\frac{\sum_{e\in\mathcal E_Q}e}{\log Q}\right).
\]
Each identifies one \(q\). Hence the weighted sum over screened ranks of \(1/q\) in that band is
\[
                     O_b\left(\frac{\sum_{e\in\mathcal E_Q}e}{Q\log Q}\right).
                                                                \tag{4}
\]
For all orders \(e\le \sqrt Q/(\log Q)^\delta\), fixed \(\delta>0\), (4) is \(O((\log Q)^{-1-2\delta})\); for exact orders \(e=q_0^k\) with prime \(q_0\) up to \(Q^{k/(k+1)}(\log Q)^\gamma\), the budget is \(O((\log Q)^{\gamma(1+1/k)-2})\), summable over dyadic \(Q\) for \(\gamma<k/(k+1)\). Thus the screened odd ranks have a convergent reciprocal sum in these ranges.

For any increasing-to-infinity cutoff \(B(X)\), almost all odd \(m\le X\) have no divisor \(q>B(X)\) among these screened odd ranks: count the multiples using \(O(X/q)\) for \(q\le X\), and use the convergent tail of (4). As a result they have no actual nonseed prime factor, simultaneously across all colors, meeting the respective auxiliary-order conditions at these higher ranks.

There is also a fixed progression with relative lower density of cleared odd parts as close to one as desired. Choose \(M\) divisible by 2 and all primes at most a sufficiently large fixed \(B\), and take \(m\equiv1\bmod M\). This eliminates every \(1<q\le B\). For each remaining compatible rank the progression of multiples has relative density \(1/q\). The limiting union bound by the full reciprocal tail is valid: truncate the tail finitely first, and bound the further tail by the integer count \(O(X\sum 1/q)\), divided by the progression count of order \(X/M\), with \(M\) fixed. Then let the truncation grow. The summed limiting loss is therefore at most \(O_b(\sum_{q>B,\ {\rm screened}}1/q)\), tending to zero with \(B\). This clears even the nonprimitive offseed square owners in the indicated cones, but not arbitrary Wieferich ranks.
