# Prime factors of \(2^n+3\) with sparse multiplicative orders

*December 2026. AI-assisted proof note; no priority claim.*

Write \(Q_p=\operatorname{ord}_p(-3)\) for odd primes \(p\ne3\), and let \(Y_*\) be any fixed cutoff. The conclusions below hold on positive-lower-density sets of positive integers \(n\) for which \(2^n+3\) has no prime factor up to \(Y_*\). All the exclusions are of prime divisibility, not merely square divisibility. In particular they do not require that \(p\) be non-Wieferich. Their restrictions on \(Q_p\) or on \(p-1\) are essential.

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
There is a constant \(D_0\) and a positive-lower-density set of \(n\), avoiding all primes through \(Y_*\), on which **no prime divisor at any height** satisfies
\[
 Q_p\in\mathcal A,\qquad \log p\ge D_0 Q_p/g(Q_p). \tag{2}
\]
For any zero-natural-density \(\mathcal A\) one can choose \(g\to\infty\) in (1): take \(g(T)\) to be the smaller of \(\log(2T)\) and \((\sup_{U\ge T} A(U)/U)^{-1/2}\), interpreting the latter as infinite when the supremum is zero. For \(A(T)\ll T^\sigma\), the choice \(g(T)=T^{(1-\sigma)/2}\) is admissible, which provides the exact power endpoint \(\log p\ge D_0 Q_p^{(1+\sigma)/2}\) of the high wing above. For ranks with a fixed number \(h\) of prime factors counted with multiplicity, [Landau's estimate](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/912EC9C6F7F0978E0E40B93FB418934E/S0013091500021349a.pdf/div-class-title-a-simple-proof-of-a-theorem-of-landau-div.pdf) lets one take \(g(T)=\sqrt{\log(2T)}/(\log\log(10T))^{(h-1)/2}\), with harmless adjustments at small \(T\) to make it nondecreasing.

Fix \(L\) first, clearing the odd primes up to \(Y_*\). For every possible qualifying prime of order \(Q\), the product bound gives at most \(O(g(Q)/D_0)\) primes of that order satisfying (2). To estimate their periodic contribution one needs the full order \(t_p=\operatorname{ord}_p(2^L)\). At a possible hit, \(2^L\) and \(-3\) generate a group of size \(t_p\) modulo \(p\). Among the more than \(t_p\) products \((2^L)^i(-3)^j\) with \(0\le i,j\le\lceil\sqrt{t_p}\rceil\), two coincide. After clearing denominators the difference is a nonzero integer divisible by \(p\), of logarithmic size \(O_L(\sqrt{t_p})\); nonvanishing follows from multiplicative independence. This uses the [rank-two short relation](factorial-exponent-prime-support.md) in the periodic rather than just the floor term. Thus \(t_p\gg_L(\log p)^2\). The sum of \(1/t_p\) at each order \(Q\) is consequently
\[
 \ll_L \frac{g(Q)^3}{D_0^3 Q^2}.
\]
Condition (1) allows the combined reciprocal cost to be made as small as desired by increasing \(D_0\).

For the floor errors let \(T\) be the largest qualifying order occurring at an actual prime factor of \(2^{Lm}+3\) for \(m\le M\); if there are none the bound is automatic. By (2) and the size of the value, \(T/g(T)\ll_L M/D_0\). Since \(g\) is nondecreasing, the number of all candidates with \(Q\le T\) is
\[
 \ll D_0^{-1} A(T)g(T)
 \ll D_0^{-1} T/g(T) \ll_L M/D_0^2 .
\]
Counting the single possible class modulo \(t_p\) for each candidate now costs less than a fixed fraction of the block \(M/2<m\le M\), after choosing \(D_0\) large. This proves the assertion. The estimates are uniform over \(M\) for each menu \((\mathcal A,g)\); one can enforce countably many such menus at once by choosing the constants \(D_0\) so that the sum of their reciprocal and floor cost bounds is small. Each menu then retains its own constant in (2).

## Two facts for smooth shifted primes

Fix a finite alphabet \(S\) of \(s\ge1\) primes. There is a positive lower density of \(n\) for which no prime \(p\le\exp(a n^{1/s})\) with \(p-1\) supported on \(S\) divides \(2^n+3\), for some \(a>0\). In fact the reciprocal \(Q_p\)-weight of this entire prime class is summable. In a dyadic order interval \(T\le Q_p<2T\), split at \(p=\exp(T^\theta)\) for fixed \(0<\theta<1/s\). Below the split, counting smooth \(p-1\) gives at most \(O_S(T^{\theta s})\) candidates and weight \(O_S(T^{\theta s-1})\). Above it, each exact order contributes at most \(O(T^{1-\theta})\) primes by the product bound. There are \(O_S((\log(2T))^{s-1})\) orders, giving weight \(O_S(T^{-\theta}(\log(2T))^{s-1})\). Both series converge. With low primes cleared by \(L\) as above, the floor contribution through \(Z\) is \(O_S((\log Z)^s)\), giving the asserted cutoff.

Separately, a simple local condition can exclude a common Wieferich witness at **any** height. For a \(p\)-adic unit \(u\) write \(F_p(u)=(u^{p-1}-1)/p\bmod p\). It is additive on products. If \(F_p(2)=F_p(3)=0\), then any two signed rational \(\{2,3\}\)-units which coincide modulo \(p\) must coincide modulo \(p^2\). Their ratio is \(1+cp\bmod p^2\), whose Fermat quotient is \(-c\), while additivity makes that quotient zero. In particular such a prime cannot divide a signed \(\{2,3\}\)-unit difference exactly once, and cannot have either \(p-1\) or \(p+1\) supported on \(\{2,3\}\). Finally, an actual square hit in \(2^n+3\) at a base-2 Wieferich prime would also make \(F_p(3)=0\), by raising \(2^n\equiv-3\bmod p^2\) to \(p-1\). This explains why the signed-unit restriction applies to the common-Wieferich obstruction. It does not rule out unrestricted common Wieferich primes.
