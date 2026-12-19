# Counting small residuals at squares near moving multiples of factorials

*AI-assisted proof note, using no abc.* The multiplier of the factorial can vary separately at every index. The application excludes a broad range of **pairs** of actual prime-power divisors; it does not exclude an isolated divisor.

Write \(L_X=(\log X)^2/\log\log X\). We count indices \(m\in[X,2X]\) with an equation
\[
 z^2=U\,m!+V,\qquad U\in\mathbb Z_{>0},\quad V,z\in\mathbb Z,\quad V\ne0.        \tag{1}
\]
Both \(U,V\) may vary without restrictions other than their sizes.
- For any fixed \(C>0\), if \(U,|V|\le X^C\), the count is \(O_C((\log X)^2)\).
- For fixed \(a,b>0\), if \(U\le\exp(bL_X)\), \(0<|V|\le\exp(aL_X)\), then for every \(\epsilon>0\) the count is \(O_{a,b,\epsilon}(X^{a/2+\epsilon})\). The same bound is valid if one also allows \(V=0\), which for large \(X\) contributes no rows.

There is no assumption that the multiplier \(U\) divides \(m!\), is a square, or is fixed. This extends the local-character and weighted-square counts for [small shifts of the factorial itself](factorial-squares-polylogarithmic-count.md) to unrestricted bounded-height multipliers.

## Few signed residual classes

Write \(V=D w^2\) with \(D\) signed squarefree and \(w>0\). For \(y=\lfloor X/(\log X)^3\rfloor\) and every prime \(p\le y\), factorial depth gives \(v_p(U m!)>v_p(V)+2\), uniformly in the stated ranges. In fact \(v_p(m!)\ge\lfloor X/p\rfloor\), whereas \(v_p(V)\le O_a(L_X)\). Equation (1) forces \(v_p(V)\) even and the normalized unit to be locally square modulo \(p\) (modulo \(8\) for \(p=2\)). Thus every signed \(D\) here is \(1\bmod 8\), coprime to all primes \(\le y\), and its primitive quadratic character is \(+1\) on all \(y\)-smooth integers.

For polynomial \(|V|\le X^C\), take the ordinary multiplicative large sieve at conductor bound \(4 X^C\), testing the indicator of \(y\)-smooth numbers through \(T=\lceil(4 X^C)^2\rceil\). There are \(\gg_C T\) smooth tests by the bounded-ratio [Dickman estimate](https://doi.org/10.1016/0022-314X(86)90013-2). Each character contributes the square of their count; the sieve bounds the sum by \(O_C(T)\) times their count. Hence there are \(O_C(1)\) classes, including the principal one.

For the superpolynomial bound, we record the [Burgess-packing argument](factorial-squares-polylogarithmic-count.md#an-explicit-exponent-from-burgess-packing) applied to the identical local character condition. Put \(Q=\exp(aL_X)\), \(T=\lfloor Q^{1/2+\delta}\rfloor\) for small fixed \(\delta>0\), and let \(B\) be the number of candidate characters. For distinct classes, the product character is primitive of squarefree odd conductor \(\le Q^2\), multiplied by the indicator of being coprime to the gcd of their conductors. The latter gcd has no prime factor \(\le y\). Expanding the indicator and using the [Burgess squarefree-conductor estimate](https://doi.org/10.1112/plms/s3-13.1.524) gives an off-diagonal character sum \(O_\delta(TQ^{-\gamma})\) for some fixed \(\gamma>0\): for order \(r>1/\delta\) and small exponent slack, the saving comes from \(T^{-1/r}Q^{(r+1)/(2r^2)}\); the factor \(\prod_{p\mid g}(1+p^{-1+1/r})\) for the coprimality indicator is \(1+o(1)\), since \(p>y\) and \(g\le Q\). The squared sum of the \(B\) characters equals \(B^2\) at every \(y\)-smooth test, so
\[
 B^2\Psi(T,y) \le BT+O_\delta(B^2 TQ^{-\gamma}).
\]
The [uniform smooth estimate](https://doi.org/10.1016/0022-314X(86)90013-2) and the Dickman tail give
\[
 T/\Psi(T,y)=X^{a(1/2+\delta)+o(1)}=Q^{o(1)} .
\]
Thus the error is absorbed, and there are \(O_{a,\epsilon}(X^{a/2+\epsilon/2})\) classes by taking small enough \(\delta\).

## Counting rows of a given class: rational sign vectors

Fix any occurring \(D\), and put \(x=|z|/w\), \(\mu=U/w^2>0\). Then
\[
 x^2-D=\mu m!.
\]
Both denominator of \(x\) and numerator and denominator of \(\mu\) have log heights \(O_C(\log X)\) in the polynomial range and \(O_{a,b}(L_X)\) in the other range. In a block \([M,M+H]\) with \(H\le X/(10\log(2X))\), keep one representative per distinct positive \(x_i\). Give primes weight \(w_p=v_p(M!)\log p\). For \(p\nmid D\), at precision \(E_{p,i}=v_p(M!)-v_p(\operatorname{den}\mu_i)>0\), the \(x_i\) are local unit roots of \(D\). Label them by a sign relative to a maximal-depth root modulo \(p\), or modulo \(4\) at \(2\). Orient all roots alike at \(2\). At depth zero choose signs arbitrarily. Primes dividing \(D\) are omitted from the comparisons: since \(D\) is squarefree, a solution at such a prime must have \(v_p(\mu_i m_i!)\le1\), as a rational square cannot equal \(D\) at higher precision. The resulting baseline loss at these primes is at most \(\log|\!D\!|+\log(\operatorname{den}\mu_i)\).

At any remaining prime, the pair's minimum depth divides the difference of two agreeing roots or the sum of two disagreeing roots in the local valuation sense, losing at most one exponent at \(2\). After clearing the two denominators, each of the sum and difference is a nonzero integer of magnitude at most
\[
 \exp\big(\tfrac12\log(M!)+\tfrac12 H\log(2X)+O(\log{\rm height})\big),
\]
where the height loss has the order just specified. Lowering the depths in a pair loses at most the logs of the two multiplier denominators, in addition to the primes dividing \(D\) just accounted for. Hence each of the two classes of signs has total log weight at most \(\tfrac12\log(M!)+\tfrac12H\log(2X)+O(\log{\rm height})\). The full-weight sign vectors have pairwise inner products at most \(H\log(2X)+O(\log{\rm height})\), while the common \(2\)-coordinate has squared weight \(v_2(M!)\log2\sim M\log2\). Comparing the norm squared of their sum via this coordinate with the sum of all inner products bounds the number of distinct roots in the block by \(O(\log X)\). Thus there are \(O((\log X)^2)\) root magnitudes per \(D\) over the dyad. For fixed \(x,D\), equality of \(\mu m!\) at two rows bounds the factorial ratio by the height ratio of the multipliers. Accordingly one root magnitude can occur on only \(O(1+\log{\rm height}/\log X)\) indices. This factor is bounded in the polynomial range and polylogarithmic in the other range. Combining with the class counts proves the theorem. The case \(V=0\) is impossible because a prime in \((m/2,m]\) avoiding \(U\) gives valuation one in \(U m!\); the log weight of primes dividing \(U\) is \(o(X)\).

## Density-one exclusion of cross-row small cofactor products

Use the [exact cross-lag completion](factorial-cross-lag-product-gaps.md). At later index \(m=n+h\) it gives \(Z^2=4t\,m!+\Delta\), where \(t=-eJ\), \(e=q'-q\) is the actual cofactor difference, \(J=R^k-A P^r\) is the actual powered-owner ratio difference, \(A=m!/n!\), and
\[
 \Delta=(t+Ac+c')^2-4A c c'.
\]
Fix nonzero shifts \(c,c'\). For each fixed \(h_0,K\), only \(O_{h_0,K,c,c'}((\log X)^2)\) later rows in \([X,2X]\) admit any such pair with \(1\le h\le h_0\) and \(0<|eJ|\le m^K\), across all owners and depths. Indeed a negative \(t\) makes the right side negative for large \(m\), and the coefficients of the remaining case are polynomially bounded. This bootstraps the fixed-lag pointwise discriminant bound to any fixed polynomial product size on a density-one set of later rows, regardless of the signs of \(c,c'\).

For each fixed \(0<\eta<1\) the window can even grow simultaneously:
\[
 1\le h\le(1-\eta)\frac{\log m}{\log\log m},\qquad
 0<|eJ|\le\exp\!\left((1-\eta)\frac{(\log m)^2}{\log\log m}\right).
\]
Here \(\log A\le h\log m\), so \(|\Delta|\le\exp((2-\eta)L_X)\) uniformly on the dyad for large \(X\); \(4t\) is positive with log size \(O(L_X)\). The theorem with \(a=2-\eta\) leaves \(O_{\eta,c,c'}(X^{1-\eta/4})\) exceptional later rows. There is no union bound over \(h,t\) or cofactor parameters. This is an exclusion of genuine pairs in a narrow joint window, not a count of isolated square divisors.


For square owners (or if at least one of \(r,k\) is even), the zero-product case is also confined to the same type of exceptional set. The ratio difference \(J=0\) is impossible for these actual primes at unequal rows. If \(e=0\), the common cofactor \(q=q'\) divides \(c'-Ac\). This determinant cannot vanish because then \(J q=0\). At the row with even depth, multiplication by \(q\) gives a square equal to \(q\) times that factorial plus \(q\) times its shift. This is again (1), with nonzero residual. It is uniform in the row at which the even depth occurs. For the growing-lag statement, translating an exceptional earlier index to any admissible later index loses at most \(O(\log X/\log\log X)\) in the bound, still a density-zero set.

More generally allow moving nonzero shifts with \(\log(2+|c|+|c'|)\le\beta L_m\), \(\log A\le\alpha L_m\), and \(0<|eJ|\le\exp(\tau L_m)\), for fixed nonnegative \(\alpha,\beta,\tau\) with \(\alpha+\beta<1\), \(\tau<1\). The residual then has logarithm at most \((2\max(\alpha+\beta,\tau)+o(1))L_m\); there is no union over shift values in the counting theorem. And in the even-depth equal-cofactor case the residual has logarithm at most \((\alpha+2\beta+o(1))L_m<2L_m\). These entire parameter ranges therefore remain exceptional on a density-zero set of rows.


At fixed \(h,c,c'\) and polynomial \(|eJ|\), this also bounds the **total number of owner pairs**, not just later rows, by \(O_{h,K,c,c',\epsilon}(X^\epsilon)\) for any \(\epsilon>0\). For the nonzero-product case the proof supplies \(O((\log X)^2)\) triples \((m,D,x)\); for each, \(\mu=(x^2-D)/m!\) is known. Since \(\mu\Delta(t)=4tD\) and \(\Delta(t)=t^2+2(Ac+c')t+(Ac-c')^2\), there are at most two \(t\)'s. For each \(t\) the integer factor pairs \(eJ=-t\) number \(X^{o(1)}\) by the divisor bound. Once \(e,J\) are known, the pre-completion equation
\[
 Ae(P^r)^2+(eJ+Ac-c')P^r+cJ=-J\,n!
\]
has at most two candidates for \(P^r\), and \(R^k=A P^r+J\) then fixes the other prime power. An integer prime power uniquely specifies the prime and depth. For \(e=0\) with at least one even depth, \(q\mid c'-Ac\) gives only \(X^{o(1)}\) choices per exceptional row, each fixing both prime powers.

In the square-depth case the nonzero-product estimate also gives an irrational-ratio gap. If an owner pair survives with \(|eJ|>W\), where \(W\) is the polynomial or superpolynomial cutoff in the respective theorem, then
\[
 |R-\sqrt A\,P|\gg_{c,c'} \frac{P}{\sqrt{n!}}\sqrt W.
\]
Indeed, if the left side \(g\) were at most a sufficiently small constant times the right side without its implied constant, then \(R^2\asymp A P^2\), \(|J|\le O(\sqrt A P g)\), and the identity \(qJ+e R^2=c'-Ac\) gives
\[
 |eJ|\ll Fg^2/P^2+\sqrt A\,g/P < W
\]
for large \(n\); the second term tends to zero because \(AW=o(F)\) throughout these ranges. Even the factor \(A\) need not be a square. The bound is potentially significant at high owner scales but very small for polynomial-size owners.


## Single-owner cofactor windows with unrestricted moving powers

At an actual contact \(p^r\mid F+c\), let
\[
 B=a(F+c)/p^r-b p^k
\]
for positive integers \(a,b\), integers \(r,k\ge1\), and a signed shift \(c\ne0\). These identities do not require \(p\) to be prime.

When \(r=k\), complete the square in \(p^r\):
\[
 (2bp^r+B)^2=4ab F+B^2+4abc.
\]
For each fixed polynomial height bound on \(a,b,|c|,|B|\), there are just \(O((\log X)^2)\) exceptional factorial rows in \([X,2X]\), simultaneously for **all** \(r\), scales and shifts in those bounds. No union over coefficients or growth in \(r\) occurs. More generally there is density-one exclusion whenever \(\log(2+|B|)\le(1-\epsilon)L_X\), \(\log(2+|abc|)\le(2-\epsilon)L_X\), and \(\log(2+ab)=O(L_X)\), for fixed \(\epsilon>0\). This is a density improvement to the [abc-free matching-root results](factorial-noncoprime-matching-root.md), not a replacement for their pointwise bounds.

There is a second direction, including some unequal very large powers and polynomial-size owners. If \(r+k\) is even, then
\[
 \big(b p^{(r+k)/2}\big)^2=ab F+b(ac-Bp^r).
\]
Thus on all but \(O((\log X)^2)\) rows there is no such contact with a fixed polynomial height bound on \(a,b,|c|,|B|,p^r\), even with \(k\) unbounded. More generally the same density-one conclusion holds if \(\log(2+ab)=O(L_X)\) and \(\log(2+|bc a|+b|B|p^r)\le(2-\epsilon)L_X\). This constrains cofactors that happen to be close to high powers of their owner; it places no restriction on a general cofactor outside those windows.


## Weighted cross-row ratios

There is a simultaneous version for arbitrary positive rational slopes, with no square-ratio restriction. Write \(F=n!\), \(F'=m!=AF\), suppose \(P^r\mid F+c\), \(R^k\mid F'+c'\), and put \(q=(F+c)/P^r\), \(q'=(F'+c')/R^k\). For any positive integers \(a,b\), let
\[
 d=a q'-bq,\qquad J=bR^k-aA P^r,\qquad t=-dJ.
\]
The center for square owners is now \(R/P\) near \(\sqrt{aA/b}\). With \(x=P^r\), \(y=R^k\), \(E=c'-Ac\), the identities are
\[
 d y+qJ=aE,\qquad
 aA d x^2+(dJ-abE)x+b cJ=-bJF.
\]
Completing the square in \(x\) yields
\[
 (2aA d x+dJ-abE)^2
   =4ab\,t\,m!+(t+ab(Ac+c'))^2-4a^2b^2 A c c'.                     \tag{2}
\]
This counts genuine pairs of owners, rather than just two approximate roots.

Fix \(0<\eta<1\) and use \(L_m=(\log m)^2/\log\log m\). Uniformly over all the parameters above satisfying
\[
 \log\!\big(2+ab(A|c|+|c'|+1)\big)\le(1-\eta)L_m,\qquad
 0<|t|\le\exp((1-\eta)L_m),
\]
such pairs exist on only \(O_\eta(X^{1-\eta/4})\) later rows \(m\in[X,2X]\). In fact a negative \(t\) is impossible by size, the multiplier \(4ab t\) is positive of bounded logarithmic height \(O(L_m)\), and the residual in (2) has absolute size at most \(\exp((2-\eta+o(1))L_X)\) (or \(\exp((2-2\eta+o(1))L_X)\) directly). Apply (1) in its superpolynomial range. When the budget \(ab(A|c|+|c'|+1)\) and \(|t|\) are polynomially bounded instead, the exceptional count is \(O((\log X)^2)\) simultaneously over all slope, shift and owner choices of that size.

For \(d=0,J\ne0\), \(qJ=aE\) and \(q'J=bE\). Thus \(q,q'\) are of at most the same budget size, and if either owner has even depth, its cofactor times its factorial plus the corresponding shifted residue is a square. The same count treats this case in the indicated size ranges; transferring an earlier exceptional index to later indices costs only a polylogarithmic factor since \(\log A=O(L_m)\). The other degeneration \(J=0,d\ne0\) forces \(R^k\le a|E|\) and \(P^r\le b|E|/A\), so it cannot occur when either owner is larger than its explicit bound. If \(d=J=0\), the shifts are proportional, \(c'=Ac\), an algebraic exception left separate.

For clarity about the geometric scale, put \(\lambda=\sqrt{aA/b}\) at square depth. If \(|t|>W\) for one of the surviving nondegenerate pairs, and \(W\), the budget and \(ab\) are all of the subfactorial logarithmic sizes above, then
\[
 |R-\lambda P|\gg \frac{P}{b\sqrt{n!}}\sqrt W .
\]
Indeed writing \(g=|R-\lambda P|\), failure of this gap would give \(R^2\asymp \lambda^2P^2\) and \(|J|\ll b\lambda P g\). Then
\[
 |t|\le(qJ^2+a|E||J|)/R^2
   \ll b^2 Fg^2/P^2+b^2\lambda g/P,
\]
whose first term is a small constant times \(W\), and whose second is negligible since \(ab A W=o(F)\). The gap constrains **near matching** actual owner pairs; an isolated owner is outside the assertion.
