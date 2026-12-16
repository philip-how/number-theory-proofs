# Thin integer-shift rectangles for square divisors of $2^n+c$

*AI-assisted proof note. This is a theorem about actual integer targets and actual integer exponent rows, with a moving prime cutoff. It does not keep one target fixed or control square divisors above the cutoff.*

There is an absolute $\eta>0$ such that the following hold. Let $X,C,Y\to\infty$ and take $c$ uniformly among $1\le c\le C$ with $c\not\equiv0\bmod4$ (any one of the three allowed classes also works).

- If $Y=o(X\log X)$ and $Y\le C^{4/3+\eta}$, the empirical distribution of the fraction of integers $n\le X$ with no square divisor $p^2\mid 2^n+c$ for $p\le Y$ converges to the full profinite exponent-density law for a Haar-random target. For prime exponents $n\le X$ the corresponding hypothesis is $Y=o(X)$, and the limit is on profinite unit exponents.
- At the positive-density endpoints $Y=0.01 X\log X$ for integer rows and $Y=0.01 X$ for prime rows (subject in each case to $Y\le C^{4/3+\eta}$), at least $1\%$ of the corresponding rows survive for all but at most $10^{-1500}+o(1)$ of the targets in the first case, and $10^{-185}+o(1)$ in the second. The numerical constants use the [PrimeGrid computational exclusion](https://www.primegrid.com/forum_thread.php?id=10037&menu=top) of further base-2 Wieferich primes below $2^{64}$. Without that datum the distributional statements do not change.

The interesting regime is $C$ of order $X^\beta$ with $\beta<1$. The [prime-shift rectangle theorem](prime-shift-overlap-square-sieve.md) permits much higher cutoffs when the prime-shift menu is of comparable size to the exponent range. Here the issue is a thinner menu of actual integer shifts.

## Weighted loss from Wieferich primes

Write $t_p=\operatorname{ord}_p(2)$ and let $\mathcal W$ be the base-2 Wieferich primes. At $p\in\mathcal W$ the order modulo $p^2$ is $t_p$. Let
$$
 A_p=\#\{c\in[1,C]:-c\in\langle 2\rangle\bmod p^2\}.
$$
One target counted in $A_p$ activates one phase modulo $t_p$; every other target activates none. Averages conditional on a fixed class modulo 4 are bounded by the same estimates below, up to an absolute factor in endpoint errors. In particular counting residue classes gives $A_p/(C t_p)\le p^{-2}+O(C^{-1})$ on the corresponding normalized palette. Thus for $U<p\le C$ the average activation weight is $O(1/U+1/\log C)$.

For $p>C$, products of two activated targets lie in the subgroup and are at most $C^2<p^2$. Each product has at most $C^{o(1)}$ representations by divisor bounds. This gives the elementary bound $A_p\ll C^{o(1)}\sqrt{t_p}$, enough for every cutoff $Y\le C^{4/3-\epsilon}$. We give its strengthening for clarity. If $t_p\ge p^{1/4}$, [Bourgain–Chang, Theorem 2.1](https://comptes-rendus.academie-sciences.fr/mathematique/articles/10.1016/j.crma.2004.08.007/) bounds the unit-frequency sums over this subgroup by $O(t_p p^{-\delta_0})$ for some absolute $\delta_0>0$, since its projection modulo $p$ has that cardinality. For an interval in $\mathbb Z/p^2\mathbb Z$, the normalized Fourier coefficients at frequencies represented by $h\ne0$ are $O(1/\min(h,p^2-h))$. Frequencies divisible by $p$ have sum of these bounds $O(\log(p)/p)$; estimate their subgroup sums trivially. The interval count is thus
$$
 O\bigl(t_p(C^2/p^2+p^{-\delta})\bigr)
$$
for $0<\delta\le0.1$ sufficiently small. The pair-product argument yields
$$
 A_p/t_p\ll C^{o(1)} t_p^{-1/2}(C/p+p^{-\delta/2}).
\tag{3}
$$
On dyadic $P<p\le2P$, the number with $t_p\le T$ is $O(\min(P,T^2)/\log P)$: use Chebyshev and the prime divisors of $\prod_{j\le T}(2^j-1)$. Summing by parts gives $\sum t_p^{-1/2}\ll P^{3/4}/\log P$, and on $t_p<p^{1/4}$ gives $O(P^{3/8}/\log P)$. For this last portion retain the elementary bound. Therefore (3), after division by $C$, sums over $C<p\le Y$ to a power-saving error in $C$ for $Y\le C^{4/3+\eta}$, taking $\eta>0$ sufficiently small in terms of $\delta$. For example $\eta=\delta/4$ works. This part of the proof needs no information about the number of Wieferich primes.

## Endpoints and actual rows

At an activated target there are at most $1+X/t_p$ integer hits through $X$. For the additive $1$ in this estimate the total average cost is $o(Y/\log Y)$. If $Y\le C^{3/4}$, use $A_p/C\ll t_p/p^2+t_p/C$, giving $O(\log\log(3Y)+Y^2/(C\log(2Y)))$. If $Y>C^{3/4}$, the product argument also gives, for all $p$,
$$
 A_p\ll C^{o(1)}\sqrt{t_p}\,(1+C/p):
$$
at most $1+C^2/p^2$ distinct integers can have the same product residue, and divisor multiplicity is $C^{o(1)}$. Hence the average total endpoint cost below $C$ is $O(C^{1/2+o(1)})$, and above $C$ it is $O(C^{-1+o(1)}Y^{3/2}/\log Y)$. Both are $o(Y/\log Y)$ in the stated range.

For integer exponents the preceding weight and endpoint bounds show that the normalized Wieferich tail beyond a fixed $U$ costs $O(1/U)+o(1)$ on average.

For prime exponents, if $Y\le X^{1/4}$, Brun–Titchmarsh bounds each active reduced phase by $O(X/(\varphi(t_p)\log X))$, and a nonreduced phase can contain at most one prime. The mean weighted contribution is $O(1/U)+o(1)$ by the same target estimates: below $C$ there are exactly $\varphi(t_p)$ activating target classes for reduced phases, and above $C$ replace $1/t_p$ by $1/\varphi(t_p)\ll t_p^{-1+o(1)}$ in the power-saving dyadic estimate. The nonreduced endpoints also cost $o(1)$.

Otherwise $Y>X^{1/4}$ and the assumption on $Y$ gives $\log X=O(\log C)$. Put $V=\min(X^{1/4},C^{1/4})$. At $U<p\le V$, count separately for every prime exponent; a hit imposes just one target residue modulo $p^2$. Hence the mean row loss, normalized by the number of prime exponents, is $O(1/U+\pi(V)/C)=O(1/U)+o(1)$. At $V<p\le Y$, use $1+X/t_p$ and the endpoint estimate as before, which is $o(\pi(X))$ since $Y\ll X$. For the weight, below $C^{3/4}$ use progression counts giving $O(1/V+C^{-1/4})$; from $C^{3/4}$ to $C$ use the product bound and the dyadic moment $P^{3/4}/\log P$, giving a power-saving in $C$; above $C$ use (3). All are still $o(1)$ after multiplication by $\log X$. This verifies the same mean Wieferich tail bound on prime rows for arbitrary rates of growth in the stated domain.

For ordinary primes use the [triangular sieve and its actual cutoffs](ordinary-square-triangular-positive-density.md). In the little-oh ranges, the contribution of the ordinary primes above $U$ is $o_{U\to\infty}(1)+o(1)$, uniformly in the integer target, for integer and prime exponent samples respectively. At any fixed finite screen, the exponent laws are periodic on integer rows and are the reduced-progression laws on prime rows, with uniform errors since only finitely many phases occur. The target residues are asymptotically uniform by CRT even after the parity restriction. These finite-screen facts and the mean tail bounds give convergence of the survivor fractions, for instance in Wasserstein-1.

## Explicit fraction at fixed cutoffs

For integer rows the ordinary sieve alone leaves at least $0.681-0.01-o(1)$ through $Y=0.01 X\log X$. For primes it leaves at least $0.295-0.01-o(1)$ through $Y=0.01X$. To subtract the Wieferich loss, in the integer case the finite-exponent phase weights are $1/t_p$ times activation indicators. In the prime case a finite prime $p$ has asymptotic phase weight $1/\varphi(t_p)$ if the activated phase is reduced and zero otherwise. Under Haar targets their activation probabilities are respectively $t_p/p^2$ and $\varphi(t_p)/p^2$, because each allowable phase corresponds to exactly one target residue modulo $p^2$. They are independent over $p$. For the actual integer palette, finite-screen congruence distribution and the mean tail estimates above allow the same limiting upper failure probabilities for the normalized Wieferich row loss. More explicitly, upper-bound the actual finite part by the sum of its phase weights plus $o_U(1)$; the probability that the tail costs more than any fixed margin is $O(1/U)$ by Markov, and then let $U\to\infty$.

For 1093 and 3511, reserve the worst possible $1/364+1/1755$ on integer rows, and $1/144+1/864$ on prime rows. By the search result all remaining Wieferich primes exceed $2^{64}$, so $t_p\ge129$ since $p^2\mid2^{t_p}-1$; also $\varphi(t_p)\ge40$. The latter follows from $\varphi(t)\ge\sqrt{t/2}$ for $t\ge3200$ and the elementary totient sieve for $129\le t<3200$. The remaining mean is at most $2^{-64}$ in each case. For independent summands bounded by $1/B$, with sum mean at most $2^{-64}$, the Chernoff bound for exceeding $s$ is $(e\,2^{-64}/s)^{Bs}$, by convexity of the exponential on $[0,1]$ after scaling. With $s=0.65,B=129$ it is less than $10^{-1560}$, and with $s=0.26,B=40$ less than $10^{-189}$. Allowing a small fixed margin in transferring finite phase distributions, together with the reserved known losses, proves the displayed conservative decimal bounds and $1\%$ survivor claim.

The mean bounds permit targets to change with $X$, and the ordinary screen still cuts off at $Y$. In particular the result does not pass to a fixed integer $c$ at every scale or assert whole-term squarefreeness for a sequence of rows.


## One target over a polynomial range of cutoffs

The positivity statement can use the **same** target at every scale in a polynomial range. More precisely, fix $\epsilon>0$ and take $X$ simultaneously over $C^\epsilon\le X$ subject to the stated endpoint $Y(X)\le C^{4/3+\eta}$. The exceptional proportions above remain valid (with an $o(1)$ depending on $\epsilon$). Here and above, targets are still sampled anew from the growing interval through $C$.

For integer rows, control the total weighted activation at the largest cutoff, using its convergence in distribution and the same numerical threshold. The endpoint estimates are power-saving after normalization at every $X\ge C^\epsilon$: in the low regime $Y\le C^{3/4}$ the normalized bound is $O(\log\log(3Y)/X+Y/C)$, and in the upper regime use $O(C^{1/2+o(1)}/X+\sqrt Y/C^{1-o(1)})$. Apply Markov on a dyadic grid of $O(\log C)$ sizes; monotonicity of the unnormalized endpoint count bounds it between grid points, with only a bounded multiplicative change in the denominator. The ordinary-sieve lower bound is already uniform.

For prime rows choose $V=C^{\min(\epsilon/4,\,1/4)}$. At $p\le U$ fixed, the reduced unit-phase density converges uniformly over all the specified sizes. At $U<p\le V$, Brun–Titchmarsh uniformly bounds the normalized reduced hits by a constant times the sum of $1/\varphi(t_p)$ over these activated reduced phases; the average of that sum is $O(1/U)+o(1)$, and the nonreduced endpoints number at most $\pi(V)=o(\pi(X))$. At $p>V$ up to the largest cutoff, the mean weight $1/t_p$ is bounded by a power-saving in $C$, by the same progression and product splits as above. One may multiply it by the maximum $\log X=O(\log C)$. The normalized endpoint estimate is again power-saving uniformly, so the dyadic-grid argument applies. Let $U\to\infty$ after controlling the fixed finite part, and use the margin in the numerical bound. This proves simultaneity without a union bound on the principal Wieferich tail at each scale.
