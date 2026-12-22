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


## 4. Nonunit joint-order screens on general integer rows

The same +3 ratio condition can be transferred by divisibility rather than uniqueness when \(n\) is not prime. For an actual prime \(p>3\) dividing \(2^n+3\), put \(d=\operatorname{ord}_p(2)\), \(e_0=\operatorname{ord}_p(-3)\), \(g=d/e_0=\gcd(d,n)\). Thus \(g\mid n\) and \(p>g\). For fixed \(j>0\), with \(e_j=\operatorname{ord}_p(-3/2^j)\), set \(U_j=j e_j/g\). This is an integer: for \(h=\gcd(d,n-j)\), \(h'=\gcd(e_0,n-j)\), the ratio \(h/h'\) divides \(\gcd(g,n-j)\mid j\). Also
\[
                          U_j=\frac{j e_0}{h}\ge\frac{e_0}{h'} .
\]
Let \(B(X)\to\infty\) be any growing cutoff. On density-one rows \(X<n\le2X\), no actual prime factor with \(g>B(X)\) can meet any of the following conditions, at **any** prime height:
* \(e_0\) squarefull and \(U_j\le g^{1/3}/(\log g)^\delta\), fixed \(\delta>0\);
* \(e_0=q^k\) exact prime power, fixed \(k\ge2\), and \(U_j\le g^{(k-1)/(k+1)}(\log g)^\rho\), \(\rho<(k-1)/(k+1)\);
* for fixed distinct positive \(j_1,\ldots,j_m\), all \(U_{j_i}\le g^{(m-1)/(2m)}/(\log g)^\delta\), \(m\ge2,\delta>0\).

To prove this, on density-one integer rows every squarefull divisor of \(n-j\) is at most \(f(X)\) for any \(f(X)\to\infty\), by the elementary convergent reciprocal sum of squarefull numbers. Choose \(f\) sufficiently slowly increasing relative to \(B(X)\). If \(e_0\) is squarefull, the squarefull part of \(h'\) is then \(\le f(X)\) and its exponent-one part divides \(\operatorname{rad}(e_0/h')\); hence \(e_0\le f(X)U_j^2\). For \(e_0=q^k\), either the exponent of \(q\) in \(h'\) is at least two, giving \(e_0\le f(X)U_j\), or it is at most one, giving \(e_0\le U_j^{k/(k-1)}\).

For \(g\in[G,2G]\), count candidate primes via the marker \((-3)^{e_0}-1\) and the resulting upper bound \(E\) on \(e_0\) over this dyad. Each prime identifies \(g=d/e_0\). In the squarefull case, \(E\ll f(X) G^{2/3}/(\log G)^{2\delta}\), with total marker log height \(O(E^{3/2})\), so the sum of \(1/g\) over its screened divisors is \(O(f(X)^{3/2}/(\log G)^{1+3\delta})\). Summing over dyadic \(G\ge B(X)/2\) gives \(o(1)\) with the slow choice of \(f\). In the fixed prime-power case \(E\ll G^{k/(k+1)}(\log G)^{\rho k/(k-1)}\), again by slow \(f\); its marker log height \(O(E^{1+1/k}/\log(2E))\) gives \(O((\log G)^{\rho(k+1)/(k-1)-2})\) as the dyadic reciprocal sum, summable with tail tending to zero.

For the many-target case, the pairwise denominators \(h_i'=\gcd(e_0,n-j_i)\) satisfy \(\prod h_i'\le C e_0\) exactly as in §1. Since \(e_0/h_i'\le U_{j_i}\), this gives \(e_0\ll G^{1/2}/(\log G)^{m\delta/(m-1)}\), and the unrestricted marker sum \(O(E^2)\) gives summable rank-divisor reciprocal tails. Count actual rows by multiples of \(g\le2X\), with at most \(O(X/g)\) per possible \(g\), and combine the three estimates. This extends the prime-row theorem by a convergent weighted rank-divisor count; no estimate on the wild digit is used.
