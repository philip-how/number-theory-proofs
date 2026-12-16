# Cluster criteria for Wieferich rank covers

*AI-assisted sufficient criteria and examples for the [Fermat-slice rank reduction](fermat-squarefree-rank-reductions.md). There is no claim that the actual base-2 Wieferich ranks satisfy these hypotheses.*

Fix $k\ge2$. Write $t(p)=\log\log p$ for odd primes, and let $w(t)\in(0,1]$ be nonincreasing for large $t$. An elementary cluster is a squarefree product of $k$ primes $p_1<\cdots<p_k$ with
$$
 t(p_k)-t(p_1)\le w(t(p_1)).
$$
Restrict the smallest prime to exceed any fixed cutoff and let $\mathcal C_w$ be the set of these products.

## Sharp cluster threshold

The following three conditions are equivalent:
1. $\int^\infty w(t)^{k-1}\,dt<\infty$.
2. $\sum_{c\in\mathcal C_w}1/c<\infty$.
3. The multiples of $\mathcal C_w$ do not have full logarithmic density.

In the convergent case, suppose every member of an odd rank set $\mathcal B\subset\{3,5,\ldots\}$ outside a reciprocal-summable exceptional family contains an elementary cluster as a divisor. Then the odd integers avoiding $\mathcal B$ have positive lower natural density relative to the odd integers. For a squarefree Fermat seed, this remains true with the ordinary bad moduli added, since those themselves have convergent reciprocal sum. The conclusion thus gives positive lower density of genuinely squarefree terms on that slice, **if** the stated cluster hypothesis is verified for its Wieferich ranks.

To prove the criterion, the divisibility model for integers uses independent geometric prime valuations with $\Pr(v_p\ge j)=p^{-j}$. For squarefree clusters this is just independent selection with probability $1/p$. Finite divisibility probabilities equal periodic densities by CRT; [Davenport–Erdős](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/2/1/93274/on-sequences-of-positive-integers) identifies their limits with the logarithmic densities of the corresponding sets of multiples. Odd-only probabilities agree with the model with the prime 2 deleted.

Mertens' estimate, in the $t$ coordinate, gives
$$
 \sum_{p:t(p)\in I}\frac1p=|I|+O(e^{-T})
$$
uniformly for intervals $I\subset[T,T+2]$ and large $T$. For a fixed first prime $p$ the reciprocal weight of clusters starting at $p$ is at most
$$
 \frac1p\,\frac{(w(t(p))+O(e^{-t(p)}))^{k-1}}{(k-1)!}
$$
with a positive absolute error majorant. Sum on unit blocks using monotonicity and the integral criterion. For any reciprocal-summable family of moduli greater than 1, finite avoidance densities are bounded below by the positive product of the separate avoidance probabilities, by Harris's inequality for decreasing events in independent valuations. The infinite tail changes the count up to $X$ by at most $X$ times its reciprocal sum, and hence the avoiding set has positive natural density. Apply this to the union of clusters, exceptional moduli and ordinary moduli to obtain the claimed subset; the full rank-avoiding set need not have a natural density.

For the divergent case, set $w_m=w(m+1)$ and disregard blocks with $w_m<e^{-m/2}$, whose total $\sum w_m^{k-1}$ converges. Divide $[m,m+1]$ into $\asymp1/w_m$ disjoint cells of length $w_m/2$, dropping the endpoint remainder. The selection mean in each cell is $\asymp w_m$ by Mertens, and the individual selection probabilities are $o(w_m)$. The probability of exactly $k$ selections is $\gg_k w_m^k$: the product of the probabilities of no selection is bounded below, and the $k$-th elementary symmetric function of the odds has size $\gg_k w_m^k$, since tuples with repetitions cost only a relative $O_k(\max 1/p\,/w_m)$. Independence of cells gives a probability $\gg_k w_m^{k-1}$ of some cluster in the block. The block events are independent; the second Borel–Cantelli lemma gives infinitely many such clusters almost surely. Thus the multiples have full logarithmic density, and the convergent case already shows that the reciprocal series cannot converge in this case.

### A sparse Behrend example, and a strict improvement over summability

Take $w(t)=(t\log t)^{-1/(k-1)}$ for large $t$. Then $\mathcal C_w$ is primitive, is Behrend, has no prime ranks, and
$$
 \#(\mathcal C_w\cap[1,X])\asymp_k\frac{X}{\log X\,\log_2 X\,\log_3 X}.
$$
Here subscripts denote iterated logarithms. On $X/2<c\le X$, all $\log p_i$ lie within $O_k(w(\log_2 X)\log X)$ of $(\log X)/k$. Fixing $k-1$ factors in this band gives at most $O_k(X/(p_1\cdots p_{k-1}\log X))$ choices for the last, and the first-prime reciprocal sums across the band are $O_k(w(\log_2 X))$ by Mertens. Summing over dyadic scales preserves the same order. For the lower bound choose the first $k-1$ primes with logarithms in $[(\log X)(1-2\epsilon w)/k,(\log X)(1-\epsilon w)/k]$, where $w=w(\log_2 X)$ and $\epsilon>0$ is sufficiently small depending on $k$. With product $P$ choose the last prime in $[X/(2P),X/P]$. It is larger than the others for large $X$, and the whole cluster condition holds by taking $\epsilon$ small. Mertens on the first band, the prime number theorem on the last interval, and removal of repeated choices give the matching lower bound.

For this specific regular width the leading constant is $1/(k-1)!$. Here is a log-coordinate derivation that also makes the ordering factor explicit. Put $R=\log X$, $W=w(\log R)$ and $u_i=\log p_i$, and work in the last shell $R-\sqrt R\le S=\sum_i u_i\le R$; smaller products give at most $Xe^{-\sqrt R}$ terms. In the shell, $u_i=(1+o(1))S/k$. The condition on $\log u_i$ is squeezed between conditions on $\max u_i-\min u_i$ with bounds $(1\pm o(1))WS/k$. In the prime number theorem integral with variables $u_i$, the density is $(1+o(1))e^S(k/S)^k$. At fixed $S$, the cross-section of the spread condition with bound $r=WS/k$ has density $r^{k-1}$ with respect to $dS$: choose the minimal coordinate in $k$ ways and parametrize the other $k-1$ coordinates by their differences in $[0,r]$. The change of variables from the minimum to $S$ has Jacobian $1/k$. Thus the ordered count is asymptotic to
$
 \int_{R-\sqrt R}^{R} e^S(k/S)^k(WS/k)^{k-1}\,dS
 \sim k W^{k-1}X/R.
$
To justify the integral comparison, take a fixed mesh of side $\eta$ in the $u_i$. On every cell in the relevant region the prime number theorem approximates its prime count by $\int e^u/u\,du$ with uniform relative error tending to zero (the endpoints have fixed ratio and both tend uniformly to infinity). Bounding the spread and $S$ by the inner and outer cell unions changes the spread bound by $O_k(\eta)$ and the shell endpoints by $O_k(\eta)$. The first error is negligible because $WR\to\infty$, and the second changes the asymptotic by factors $e^{O_k(\eta)}$. Send $\eta$ to zero after $X$ to infinity. Repeated factors are negligible: they force divisibility by $p^2$ with $p>\exp(R/(2k))$ in this shell, and their total count is $O(Xe^{-R/(2k)})$ up to the bounded ordering multiplicity. Divide by $k!$ for unordered products.

In the convergent case one can see that the cluster-majorant condition is strictly weaker than reciprocal summability of the ranks. Use a regular integrable width, for example $w(t)=t^{-2}$, and choose pairwise disjoint clusters $c_i$ with all primes above $2^i$ and beyond the preceding cluster. Their prime supports have summable reciprocals, so the complement $\mathcal Q$ of those primes among odd primes still has divergent reciprocal sum. The products $c_iq$ for $q\in\mathcal Q$ form a primitive rank family with divergent reciprocal series, yet avoiding the cluster divisors gives positive density.

## Thin sampling for infinite compatible products

Let $\mathcal B$ be any family of odd forbidden moduli greater than 1. Choose prime selection probabilities $0\le q_p\le1/p$ with $\sum q_p=\infty$. If
$$
 \sum_{\substack{b\in\mathcal B\\b\ {\rm squarefree}}}\ \prod_{p\mid b}q_p<\infty ,
$$
there exists an infinite set of primes all of whose finite products avoid $\mathcal B$. Nonsquarefree moduli cannot divide these products. For the squarefree moduli the selected-prime model has summable tail probability; Harris combines the positive finite avoidance event with the positive tail avoidance event. Infinitely many primes are selected almost surely by Borel–Cantelli. This is an existence statement, not logarithmic density of good ranks. For example, with $q_p=1/[p\,t(p)^\alpha]$ for large $p$ and $1/2<\alpha\le1$, any squarefree family counted by $O(X/\log X)$ whose two largest factors satisfy $t(p)\ge\delta\, t(b)$ for a fixed $\delta>0$ has summable cost: by partial summation the weighted series is bounded by a constant times $\int^\infty t^{-2\alpha}\,dt$.

A useful deletion-stable restriction comes from the slower sampling rate $q_p=1/[p\,t(p)(\log t(p))^\beta]$ with $1/2<\beta\le1$ for large $p$. In the coordinate $\log t$ each late cell of a fixed width has selection mean $\asymp s^{-\beta}$ at location $s=\log t$. Consequently, for each fixed $A>1$, the expected number of selected pairs with $t(q)\le A\,t(p)$ for $p<q$ is finite by $\sum_s s^{-2\beta}<\infty$. Almost surely consecutive selected $t$-ratios tend to infinity. The threshold is sharp for this sampling family: at $0\le\beta\le1/2$, independent fixed cells of width smaller than $\log A$ have two-selection probability $\gg_A s^{-2\beta}$ and infinitely many such pairs occur.

In particular, at $\beta>1/2$, for each $\epsilon>0$ almost surely all sufficiently large selected primes $P$ satisfy $\sum_{p<P,\ p\ {\rm selected}}\log p\le(\log P)^\epsilon$. Indeed past a finite onset each successive $t$ is at least double the preceding one, and for any chosen large $A$ all prior late $t$-values are at most $t(P)/A$. The sum is bounded by a finite initial constant and $O(\log t(P)\exp(t(P)/A))$. Therefore, with positive probability, every supported large product $b$ obeys $\log(b/P^+(b))\le(\log P^+(b))^\epsilon$. This event is decreasing under deletion of primes and can be combined by Harris with the weighted sieve, which then only needs summability for ranks with this largest-prime restriction (and finitely many finite-size moduli). On a squarefree Fermat seed the ordinary moduli again have summable cost. A cofinite set of bad prime ranks still defeats any divergent thinning.
