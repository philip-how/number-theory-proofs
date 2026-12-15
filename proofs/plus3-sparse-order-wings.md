# Prime factors of \(2^n+3\) with sparse multiplicative orders

*December 2026. AI-assisted proof note; no priority claim.*

Write \(Q_p=\operatorname{ord}_p(-3)\) for odd primes \(p\ne3\), and let \(Y_*\) be any fixed cutoff. The conclusions below hold on positive-lower-density sets of positive integers \(n\) for which \(2^n+3\) has no prime factor up to \(Y_*\). The first-order exclusions are of prime divisibility, not merely square divisibility; the higher-depth exclusions concern the specified prime-power divisors. Neither requires that \(p\) be non-Wieferich. Their restrictions on \(Q_p\) or on \(p-1\) are essential.

## Polynomially sparse ranks

Let \(\mathcal A\subseteq\{2,3,\ldots\}\) be a set of orders with
\[
 \#(\mathcal A\cap[T,2T))\ll T^\sigma,\qquad 0\le \sigma<1.
\]
For every fixed \(\alpha>(1+\sigma)/2\) and \(1<B<2-\sigma\) one can simultaneously exclude:

* **All** prime factors \(p\) with \(Q_p\in\mathcal A\) and \(\log p\ge Q_p^\alpha\), with no size cutoff on \(p\).
* Every prime factor \(p\) with \(Q_p\in\mathcal A\), \(p\le Q_p^B\), and \(p\le a n^{B/(B-1+\sigma)}\), for some fixed \(a>0\).

The first conclusion also holds at the logarithmic endpoint: if the dyadic order count is \(O(T^\sigma(\log(2T))^D)\), it suffices to require
\[
 \log p\ge Q_p^{(1+\sigma)/2}(\log(2Q_p))^b,
 \qquad 2b>D .
\]
For example, orders supported on a prescribed finite alphabet \(S\) of \(s\) primes have \(O_S((\log(2T))^{s-1})\) orders per dyadic interval, so their high-prime wing is excluded with no size cutoff when \(\log p\ge\sqrt{Q_p}(\log(2Q_p))^b\) and \(b>(s-1)/2\). The dyadic order count follows by fixing all but one of the exponents in a smooth order, since the remaining exponent has \(O_S(1)\) possibilities in a dyadic interval.

For the proof, over primes of exact order \(Q\), the sum of \(\log p\) is \(O(Q)\) by the product bound from \((-3)^Q-1\). Thus for the high-prime wing the count from \(Q\in[T,2T)\) is \(O(T^{1-\alpha+\sigma})\). Its reciprocal order weight is \(O(T^{\sigma-\alpha})\), summable in \(T=2^j\). At the logarithmic endpoint put \(\alpha=(1+\sigma)/2\); these bounds become \(O(T^\alpha(\log(2T))^{D-b})\) and \(O(T^{\sigma-\alpha}(\log(2T))^{D-b})\), respectively.

In the low-prime wing use \(p\equiv1\bmod Q\). In a dyadic order interval the count is \(O(T^{B-1+\sigma})\), with reciprocal order weight \(O(T^{B-2+\sigma})\), again summable. Restricting to \(p\le Z\) gives the sharper count
\[
 \sum_{T=2^j\le Z} O\!\left(T^\sigma\min(Z/T,T^{B-1})\right)
       \ll Z^{(B-1+\sigma)/B},
\]
by summing the two geometric series on either side of \(T=Z^{1/B}\).

Choose \(Y\ge Y_*\) so large that the combined reciprocal order tails beyond \(Y\) are less than \(1/16\). Take \(L\) to be the least common multiple of \(p(p-1)\) over odd primes \(p\le Y\). Then \(2^{Lm}+3\equiv4\) at each of these odd primes, and is odd. For each further prime \(p\) which can hit, put \(t_p=\operatorname{ord}_p(2^L)\). An actual hit in \(m\) specifies one class modulo \(t_p\), and \(Q_p\mid t_p\), so it costs at most \(M/Q_p+1\) rows in \(M/2<m\le M\). For a high-wing divisor of an actual row we must have \(\log p=O_L(M)\); hence \(Q_p\ll_L M^{1/\alpha}\). If \(\alpha>1\), the product bound \(\log p\ll Q_p\) indeed leaves only finitely many such primes and hence \(O(1)\) floor errors. For \(\alpha\le1\), the total number of floor errors is \(O_L(M^{(1-\alpha+\sigma)/\alpha})=o(M)\), except at \(\alpha=1,\sigma=0\), where it is \(O(\log(2M))\). At the logarithmic endpoint the upper order is \(O_L(M^{1/\alpha}/(\log M)^{b/\alpha})\), and the floor cost is \(O_L(M(\log M)^{D-2b})=o(M)\). For the low wing use the count at \(Z=cM^{B/(B-1+\sigma)}\), with sufficiently small fixed \(c>0\). The floor cost is then below \(M/16\). Thus a fixed positive proportion of each block survives; the fixed \(L\) gives the stated lower density and thresholds on \(n\).

## A global high-prime exclusion for any zero-density rank set

Let \(A(T)=\#\{Q\le T:Q\in\mathcal A\}\). Choose a positive nondecreasing function \(g\) such that
\[
 A(T)\ll T/g(T)^2,\qquad
 \sum_{Q\in\mathcal A} g(Q)^3/Q^2<\infty. \tag{1}
\]
There is a constant \(D_0\) and a positive-lower-density set of \(n\), avoiding all primes through \(Y_*\), on which **no prime power divisor at any height** satisfies
\[
 p^e\mid2^n+3,\qquad Q=\operatorname{ord}_{p^e}(-3)\in\mathcal A,\qquad
 \log(p^e)\ge D_0 Q/g(Q). \tag{2}
\]
For any zero-natural-density \(\mathcal A\) one can choose \(g\to\infty\) in (1): take \(g(T)\) to be the smaller of \(\log(2T)\) and \((\sup_{U\ge T} A(U)/U)^{-1/2}\), interpreting the latter as infinite when the supremum is zero. For \(A(T)\ll T^\sigma\), the choice \(g(T)=T^{(1-\sigma)/2}\) is admissible, which provides the exact power endpoint \(\log(p^e)\ge D_0 Q^{(1+\sigma)/2}\). For ranks with a fixed number \(h\) of prime factors counted with multiplicity, [Landau's estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/912EC9C6F7F0978E0E40B93FB418934E/S0013091500021349a.pdf/div-class-title-a-simple-proof-of-a-theorem-of-landau-div.pdf) lets one take \(g(T)=\sqrt{\log(2T)}/(\log\log(10T))^{(h-1)/2}\), with harmless adjustments at small \(T\) to make it nondecreasing.

Fix \(L\) first, clearing the odd primes up to \(Y_*\). At a given \(Q\), for each underlying prime \(p\) keep only the smallest exponent \(e\) satisfying the order and size requirements in (2). Any hit at a larger retained-order exponent gives a hit at this smallest exponent. These prime powers are pairwise coprime at fixed \(Q\), and their product divides \((-3)^Q-1\), so there are at most \(O(g(Q)/D_0)\) of them. A nonempty hit condition in \(m\) gives a single class modulo \(t_{p,e}=\operatorname{ord}_{p^e}(2^L)\). The group of that order contains \(-3\) modulo \(p^e\). Among the more than \(t_{p,e}\) products \((2^L)^i(-3)^j\) with \(0\le i,j\le\lceil\sqrt{t_{p,e}}\rceil\), two coincide there. Their difference is a nonzero integer divisible by \(p^e\), of logarithmic size \(O_L(\sqrt{t_{p,e}})\); nonvanishing follows from multiplicative independence. This uses the [rank-two short relation](factorial-exponent-prime-support.md) in the periodic rather than just the floor term. Consequently \(t_{p,e}\gg_L(\log(p^e))^2\). The sum of reciprocal periods at each order \(Q\) is
\[
 \ll_L \frac{g(Q)^3}{D_0^3 Q^2}.
\]
Condition (1) allows the combined reciprocal cost to be made as small as desired by increasing \(D_0\).

For the floor errors let \(T\) be the largest qualifying order occurring at an actual prime power divisor of \(2^{Lm}+3\) for \(m\le M\); if there are none the bound is automatic. By (2) and the size of the value, \(T/g(T)\ll_L M/D_0\). Since \(g\) is nondecreasing, the number of all candidates with \(Q\le T\) is
\[
 \ll D_0^{-1} A(T)g(T)
 \ll D_0^{-1} T/g(T) \ll_L M/D_0^2 .
\]
Combining that with the periodic cost proves the assertion on every sufficiently long block \(M/2<m\le M\). The estimates are uniform over \(M\) for each menu \((\mathcal A,g)\); one can enforce countably many such menus at once by choosing the constants \(D_0\) so that the sum of their reciprocal and floor cost bounds is small. Each menu then retains its own constant in (2).

## The unrestricted extremal wing, at every depth

Even without any rank restriction, take a sufficiently small fixed \(\delta>0\). For any fixed \(L\ge1\), among \(n=Lm\) the set for which there exist an odd prime \(p\) and an integer \(e\ge1\) with
\[
 p^e\mid2^n+3,\qquad
 e\log p\ge(\log 3-\delta)\operatorname{ord}_{p^e}(-3)
 \tag{3}
\]
has upper relative density \(O_L(1/\log(1/\delta))\). The same threshold applies at all depths, and \(L=1\) gives the unconditional density statement for unrestricted exponents. Taking \(L\) to clear primes through any fixed \(Y_*\) gives the corresponding result on that progression. At depth \(e=2\), this includes all common-Wieferich candidates in the extremal wing.

Let \(q=\operatorname{ord}_p(-3)\) and \(w=v_p((-3)^q-1)\), with \(p\ge5\), since \(p=3\) cannot divide the value. The order at depth \(e>w\) is \(q p^u\), \(u=e-w\). The odd part of \(|(-3)^q-1|\) is less than \(3^q\), so \(w\log p<q\log3\). Thus in that case
\[
 \frac{e\log p}{\operatorname{ord}_{p^e}(-3)}
 < \frac{\log3}{p^u}+\frac{u\log p}{q p^u}
 \le \frac{\log3+\log p}{p}
 \le\frac{\log15}{5}<\frac{\log3}{2}.
\]
So (3) forces \(e\le w\), and \(Q=\operatorname{ord}_{p^e}(-3)=q\). Since \(p\nmid q\), \(p^e\) divides the exact cyclotomic factor \(\Phi_q(-3)\). The Möbius product gives
\[
 \bigl|\log|\Phi_q(-3)|-\varphi(q)\log3\bigr|
 \le \sum_{d\ge1}-\log(1-3^{-d})\le \tfrac34 <\log3 .
\]
For each prime \(\ell\mid q\), we have the strict bound \(p^e<3^{(1-1/\ell)q}\). If \(q\) has another distinct prime factor, this follows since the two integers \(\varphi(q)\) and \((1-1/\ell)q\) differ by at least one. If \(q=\ell^j\) for odd \(\ell\), \(\Phi_q(-3)=1-X+X^2-\cdots+X^{\ell-1}<X^{\ell-1}\) with \(X=3^{\ell^{j-1}}\), pairing each positive lower term with the larger negative term just above it. For a power of two \(q\ge4\), the odd part of \(\Phi_q(-3)=3^{q/2}+1\) is smaller than \(3^{q/2}\), and \(q=2\) has no odd prime factor of its cyclotomic value. In particular all ranks in (3) are coprime to the product of primes through \(\log3/\delta\). Moreover there is at most one underlying \(p\) at each such rank: the product of two distinct qualifying prime powers would exceed \(3^q\), whereas both would divide the odd part of \((-3)^q-1\), which is less than \(3^q\). For that \(p\) it again suffices to use its smallest qualifying depth.

The preceding period argument modulo the prime power gives \(t_{p,e}\gg_L(e\log p)^2\gg_L q^2\). The reciprocal costs at actual ranks sum to \(O_L(\delta)\). For the floor term, an actual divisor with \(m\le M\) has \(q\ll_L M\) by (3) and the size of \(2^{Lm}+3\). The density of integers coprime to the primorial through \(c/\delta\) is \(O(1/\log(1/\delta))\) by Mertens's estimate, so there are \(O_L(M/\log(1/\delta))+O_\delta(1)\) possible ranks. Counting one class per rank proves the upper density bound. This restricts only the near-maximal height relative to the order, not the many smaller possible square divisors.

## An explicit half-height bound for square witnesses

For every fixed \(0<a<0.13\), a set of \(n\) of lower density at least \(0.13-a\) simultaneously satisfies:

1. No base-2 non-Wieferich prime \(p\le a n\log n\) divides \(2^n+3\) to depth two.
2. There is no \(p^e\mid2^n+3\) with \(e\ge2\) and \(2e\log p\ge Q\log3\), where \(Q=\operatorname{ord}_{p^e}(-3)\).

Here the height threshold is **half** the maximal order-height constant, and there is no restriction on ranks. For (2), the strict lifted-order inequality in (3)'s proof shows that \(Q=\operatorname{ord}_p(-3)\). At each \(Q\) there is at most one underlying prime, because the product of two qualifying prime powers is at least \(3^Q\), larger than the odd part of \((-3)^Q-1\). The strict height bound with \(\ell=2\) excludes every even rank at this threshold. Also \(Q\le(2\log2/\log3)X+O(1)\) at an actual hit in \(n\le X\). Thus the floor count for these ranks is at most \((\log2/\log3)X+O(1)<0.631X+O(1)\).

The rectangle of signed products \(2^i(-3)^j\) with \(i\le\log(p^e/2)/(2\log 2)\) and \(j\le\log(p^e/2)/(2\log3)\) consists of distinct residues modulo \(p^e\), since their absolute values are smaller than \(p^e/2\). For any possible hit they belong to the group generated by \(2\bmod p^e\). Thus its order has reciprocal at most \(4\log2\log3/(\log(p^e/2))^2\), or at most \(10.6/Q^2\) for \(Q\ge67\) in (2). Over odd \(Q\ge67\), the reciprocal sum is bounded by
\[
 10.6\left(\frac1{67^2}+\frac1{2\cdot67}\right)<0.083.
\]
For \(Q\le66\), the condition \(p^e\mid(-3)^Q-1\) and \(e\ge2\) imply \(p<3^{33}<6.7\cdot10^{15}\). In that range the [Dorais–Klyve computation](https://digitalcommons.cwu.edu/math/66/) gives only 1093 and 3511 as base-2 Wieferich primes, and neither is base-3 Wieferich (see the certificate below). An actual square hit here must therefore be ordinary, since a base-2 Wieferich square hit also forces the base-3 congruence. All those bounded primes are already covered by (1) once \(n\) is sufficiently large.

For (1), its reciprocal periods are bounded by \(\sum_p1/(p\,\operatorname{ord}_p(2))\) over those primes admitting a hit modulo \(p\): \(p\,\operatorname{ord}_p(2)\) is the square-level order at an ordinary prime. Through \(10^4\), the certificate below bounds the sum by \(0.122\). Beyond \(10^4\) the signed-product rectangle at depth one gives \(t_p\ge(\log(p/2))^2/(4\log2\log3)\). By partial summation and [Rosser–Schoenfeld's bound](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-6/issue-1/Approximate-formulas-for-some-functions-of-prime-numbers/10.1215/ijm/1255631807.pdf#page=6), \(\pi(x)<1.256 x/\log x\), this tail is at most
\[
 4(1.256)\log2\log3\left(\frac1{2A^2}+\frac2{3A^3}\right)<0.031,
 \qquad A=\log 5000.
\]
The formula integrates the negative derivative of \(1/(x\log^2(x/2))\) against the prime-count bound, dropping the negative lower endpoint term and replacing \(\log x\) by the smaller \(\log(x/2)\). The floor cost of (1) is at most \(\pi(a X\log X)=(a+o(1))X\). Summing the bounds discards at most \((0.631+0.083+0.122+0.031+a+o(1))X\), which proves the asserted lower density.

~~~python
from math import isqrt
scale, bound = 10**12, 10000
total = 0
for p in range(5, bound + 1):
    if any(p % d == 0 for d in range(2, isqrt(p) + 1)):
        continue
    t, u = 1, 2
    while u != 1:
        t += 1
        u = 2*u % p
    if pow(-3, t, p) == 1:
        total += (scale + p*t - 1) // (p*t)
assert total == 121212188251
assert [pow(3, p-1, p*p) for p in (1093, 3511)] == [341017, 24578]
~~~

## Two facts for smooth shifted primes

Fix a finite alphabet \(S\) of \(s\ge1\) primes. There is a positive lower density of \(n\) for which no prime \(p\le\exp(a n^{1/s})\) with \(p-1\) supported on \(S\) divides \(2^n+3\), for some \(a>0\). In fact the reciprocal \(Q_p\)-weight of this entire prime class is summable. In a dyadic order interval \(T\le Q_p<2T\), split at \(p=\exp(T^\theta)\) for fixed \(0<\theta<1/s\). Below the split, counting smooth \(p-1\) gives at most \(O_S(T^{\theta s})\) candidates and weight \(O_S(T^{\theta s-1})\). Above it, each exact order contributes at most \(O(T^{1-\theta})\) primes by the product bound. There are \(O_S((\log(2T))^{s-1})\) orders, giving weight \(O_S(T^{-\theta}(\log(2T))^{s-1})\). Both series converge. With low primes cleared by \(L\) as above, the floor contribution through \(Z\) is \(O_S((\log Z)^s)\), giving the asserted cutoff.

Separately, a simple local condition can exclude a common Wieferich witness at **any** height. For a \(p\)-adic unit \(u\) write \(F_p(u)=(u^{p-1}-1)/p\bmod p\). It is additive on products. If \(F_p(2)=F_p(3)=0\), then any two signed rational \(\{2,3\}\)-units which coincide modulo \(p\) must coincide modulo \(p^2\). Their ratio is \(1+cp\bmod p^2\), whose Fermat quotient is \(-c\), while additivity makes that quotient zero. In particular such a prime cannot divide a signed \(\{2,3\}\)-unit difference exactly once, and cannot have either \(p-1\) or \(p+1\) supported on \(\{2,3\}\). Finally, an actual square hit in \(2^n+3\) at a base-2 Wieferich prime would also make \(F_p(3)=0\), by raising \(2^n\equiv-3\bmod p^2\) to \(p-1\). This explains why the signed-unit restriction applies to the common-Wieferich obstruction. It does not rule out unrestricted common Wieferich primes.
