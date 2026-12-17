# Simultaneous recurrent prime-square witnesses for almost all dyadic shifts

*AI-assisted proof note. This addresses the complementary question of avoiding nonsquarefree terms, not the existence of a fixed shift with infinitely many wholly squarefree terms. It uses the [positive lower density of base-two non-Wieferich primes](non-wieferich-density-asymmetric.md) and no conjectural prime-distribution hypothesis. Compare the complementary properties in [van Doorn–Tao, §1.6](https://arxiv.org/html/2512.01087v2#S1.SS6), and the [separate all-shifts result using checked Dedekind ERH](dyadic-eventual-squarefreeness-grh.md).*

Fix a reduced residue class $b\bmod m$ for the exponent. There is an absolute $\gamma>0$ such that in every interval of $X$ consecutive integer shifts $c$, all but $O_m(X^{3/4-\gamma/2}\log X)$ of the shifts have at least
$$
 \gg_m X^{1/4+\gamma/2}/\log X
$$
distinct odd primes $p\asymp \sqrt X$ with the following property: for **every** $e\ge2$, there are infinitely many prime exponents $r\equiv b\bmod m$ with
$$
 v_p(2^r+c)=e.
$$
Every prime in the asserted collection is ordinary and $\operatorname{ord}_p(-c)=\operatorname{ord}_p(2)$. The prime $p$ is the same for all depths. The exponents in this first assertion may depend on $p$ and $e$. A separate simultaneous result below prescribes depths at polynomially many primes on the **same** prime rows. The valuation statement excludes the possible zero term, which has no effect on an infinite set of prime exponents.

More generally, we prove the same result for $a^r+c$ with fixed $a\ge2$ whenever the primes $p\nmid a$ satisfying $a^{p-1}\not\equiv1\bmod p^2$ have positive lower relative density. For a scale $Q$ tending to infinity one may choose $p\asymp Q$ instead, with at least $\gg_{a,m} Q^{1/2+\gamma}/\log Q$ primes per shift and at most
$$
 O_{a,m}\!\left((X+Q^2)\frac{\log Q}{Q^{1/2+\gamma}}+Q+X/Q\right)
$$
exceptional shifts, for some fixed $\gamma>0$ depending only on the ordinary-prime density and the base. No assertion is made when this error is larger than the interval itself.

## A supply of primes with many reduced phases

Write $d_p=\operatorname{ord}_p(a)$ and call $p$ ordinary when $a^{p-1}\not\equiv1\bmod p^2$. By hypothesis, for a suitable fixed $0<\kappa<1$, the primes $\kappa Q\le p\le Q$ include $\gg_a Q/\log Q$ ordinary primes. Indeed subtract the primes below $\kappa Q$ from the lower density bound up to $Q$. All primes in this interval with $d_p\le t$ divide $\prod_{j\le t}(a^j-1)$, whose logarithm is $O_a(t^2)$; hence their number is $O_a(t^2/\log Q)$. Take first $t=\sqrt Q/\log^2 Q$; the count is $o(Q/\log Q)$. If $t<d_p\le Q^{1/2+\gamma}$, then $p-1$ has a divisor in $(\sqrt Q/\log^2 Q,Q^{1/2+\gamma}]$. [Ford's shifted-prime divisor bound, Theorems 1(v) and 6](https://www.ford126.web.illinois.edu/wwwpapers/hxyz.pdf) bounds this count by $O(Q\,u^{\delta_F}/(\log Q\,(\log(2/u))^{3/2}))$, where $u$ is the ratio of the logarithmic interval width to the logarithm of the lower endpoint, $u=2\gamma+o(1)$, and $\delta_F>0$ is Ford's absolute constant. The lower endpoint is below $\sqrt Q$ and the upper endpoint is below its square for any small fixed $\gamma$. Choosing $\gamma$ sufficiently small makes this loss smaller than a fixed fraction of the ordinary-prime supply. Thus we retain $\gg_a Q/\log Q$ ordinary primes with $d_p>Q^{1/2+\gamma}$.

We may also retain a positive fraction for which $\varphi(d_p)\gg_a d_p$. To see this, $d_p\mid p-1$ gives $d_p/\varphi(d_p)\le(p-1)/\varphi(p-1)$, and
$$
 \sum_{p\le Q}\frac{p-1}{\varphi(p-1)}\ll Q/\log Q.
$$
For the latter estimate expand the ratio as $\sum_{j\mid p-1}\mu(j)^2/\varphi(j)$. For $j\le\sqrt Q$, apply [Brun--Titchmarsh](https://doi.org/10.1112/S0025579300004708) and $\sum_{j\ge1}\mu(j)^2/\varphi(j)^2<\infty$. For $j>\sqrt Q$ the contribution for each $p$ is $Q^{-1/4+o(1)}$, since $\varphi(j)\ge\sqrt{j/2}$ and $\tau(p-1)=Q^{o(1)}$. Markov's inequality with a sufficiently large constant supplies the additional restriction.

Denote the retained primes, excluding $p\mid am$, by $\mathcal P$. For each $p\in\mathcal P$ let $T_p$ consist of the units $t\bmod d_p$ with $t\equiv b\bmod\gcd(d_p,m)$. Since reduction of units to this divisor modulus is surjective,
$$
 |T_p|=\frac{\varphi(d_p)}{\varphi(\gcd(d_p,m))}\gg_{a,m}Q^{1/2+\gamma}.
$$
Put $H_p=\{-a^t\bmod p:t\in T_p\}$, $u_p=|H_p|/p$, and $\mu=\sum_{p\in\mathcal P}u_p$. The elements of $H_p$ are distinct, and $\mu\gg_{a,m}Q^{1/2+\gamma}/\log Q$.

## Most shifts meet many of the tame targets

For each $p$, write $F_p(x)=1_{H_p}(x)-u_p$. With normalized Fourier coefficients on $\mathbb Z/p\mathbb Z$, its coefficient at zero vanishes, and
$\sum_{v=1}^{p-1}|\widehat F_p(v)|^2=u_p(1-u_p)$ by Parseval. The fractions $v/p$ across these primes are distinct and separated by at least $Q^{-2}$ modulo one. The dual [additive large sieve](https://doi.org/10.1112/S0025579300004708) gives, over the interval $I$ of shifts,
$$
 \sum_{c\in I}\left|\sum_{p\in\mathcal P} F_p(c)\right|^2
 \ll (X+Q^2)\sum_{p\in\mathcal P}u_p(1-u_p)
 \le (X+Q^2)\mu .
$$
A shift meeting at most $\mu/2$ of the $H_p$ has absolute deficit at least $\mu/2$. There are therefore $O((X+Q^2)/\mu)$ such shifts, uniformly over the starting point of $I$.

## Remove one bad lift per residue and impose prime exponents

Fix $p\in\mathcal P$ and $c\bmod p$ in $H_p$. The tame exponent phase is the corresponding $t\bmod d_p$. Because $p$ is ordinary, $a^{d_p}\equiv1+p u\bmod p^2$ with $p\nmid u$. Among the exponents $t+j d_p$, $j\bmod p$, exactly one is zero modulo $p$; also, as $j$ runs over these residues the values $-a^{t+j d_p}$ run over all lifts of $c\bmod p$ modulo $p^2$. Thus exactly one lift of each member of $H_p$ is bad in the sense that its unique square phase is zero modulo $p$. Equivalently, writing $q_p(x)=(x^{p-1}-1)/p\bmod p$ for a unit $x$, the square phase satisfies $r q_p(a)=q_p(c)\bmod p$, by raising $a^r\equiv-c\pmod{p^2}$ to the $(p-1)$-st power. The total number of bad incidences across the $X$ shifts is at most
$$
 \sum_{p\in\mathcal P}|H_p|(1+X/p^2)
 \ll_a (Q+X/Q)\mu.
$$
By Markov, outside another $O_a(Q+X/Q)$ shifts, at most $\mu/4$ of their hits are bad. Together with the tame estimate, each remaining shift has at least $\mu/4$ witness primes.

For each such witness, the tame phase is a unit modulo $d_p$ and the square phase is a unit modulo $p$. By lifting the exponent, the order of $a$ modulo $p^e$ is $d_p p^{e-1}$, and its group generated modulo $p^e$ projects to the generated subgroup modulo $p$ with the full principal-unit kernel. Thus the required exponent phase modulo $d_p p^{e-1}$ exists at every depth $e$, projecting to the fixed square phase for $e\ge2$. Of its $p$ lifts to exponents modulo $d_p p^e$, exactly one gives valuation at least $e+1$. Choose any other lift. Since $p\nmid m$ and the tame phase agrees with $b$ modulo $\gcd(d_p,m)$, this lifts by the Chinese remainder theorem to a reduced class also satisfying $r\equiv b\bmod m$. Dirichlet gives infinitely many prime exponents in that class of exact valuation $e$.

Taking $Q=\sqrt X$ gives the stated estimate. A fixed finite list of reduced exponent classes may be imposed simultaneously by a union bound, with possibly different witness primes in the different classes. The corresponding shifts of $2^n+1$ and $2^n-1$ follow by replacing $c$ by the effective constant after the fixed offset.

## Uniformity over exponent classes

At $Q=\sqrt X$, the argument permits $m\le X^K$ for any fixed $K$. The primes dividing $m$ cost only $O_K(\log X)$ deletions in the retained interval. In the rest of the proof one can use $\mu\gg_a Q^{1/2+\gamma}/(\varphi(m)\log Q)$, because $\varphi(\gcd(d_p,m))\le\varphi(m)$. Thus for each reduced class $b\bmod m$ the exceptional count is
$$
 O_{a,K}\bigl(\varphi(m)X^{3/4-\gamma/2}\log X+\sqrt X\bigr),
$$
and the number of witness primes per remaining shift is $\gg_a X^{1/4+\gamma/2}/(\varphi(m)\log X)$. These estimates are uniform in $b$ and $m$ in the stated range. In particular a union bound over all $m\le M$ and their reduced classes leaves at most $O_a(X^{3/4-\gamma/2}\log X\, M^3+\sqrt X\,M^2)$ exceptional shifts when $M\le X$. If $M=o(X^{1/12+\gamma/6}/(\log X)^{1/3})$, almost every shift in the interval therefore has the stated prime-exponent recurrence in every reduced class of every modulus through $M$. The witness primes may differ with the class.

The proof also applies to $A a^r+c$ for fixed nonzero integral $A$, by discarding primes dividing $A$ and replacing each tame target $-a^t$ by $-A a^t$. Multiplication by a unit does not change the finite-field or lifting counts.

## Polynomially many depths on the same prime rows

There is a fixed $\epsilon>0$ such that, in any interval of $X$ shifts, all but $O_{a,m}(X^{1-\epsilon})$ of the shifts have a set of $\gg_{a,m} X^\epsilon$ distinct ordinary primes $p\asymp\sqrt X$ with this simultaneous property: for **any** assignment of integers $e_p\ge2$ to the set, infinitely many prime exponents in the prescribed class $b\bmod m$ satisfy
$$
 v_p(a^r+c)=e_p\qquad\text{for every selected }p.
$$
The set of witness primes is chosen before the depths. The point is to make the order moduli compatible, not to impose extra independence on the prime exponents. Ford's refinement of the individual exponent is not essential to this simultaneous assertion: $d_p\gg_a\sqrt Q$ already suffices there.

Let $Q=\lfloor\sqrt X\rfloor$ and $L=Q^\alpha$ for a small fixed $\alpha>0$ to be chosen. For each prime, let $s_p$ be the part of $d_p$ supported on primes at most $L$. One has
$$
 \sum_{p\le Q}\log s_p\ll (Q/\log Q)\log(2L),
 \tag{4}
$$
where we only sum over $p\nmid a$. Indeed $s_p$ divides the corresponding part of $p-1$. Expand its logarithm over powers $\ell^j\mid p-1$ with $\ell\le L$. For $\ell^j\le\sqrt Q$, Brun--Titchmarsh gives the claimed estimate since $\sum_{\ell\le L}\log\ell\,\sum_{j\ge1}1/\varphi(\ell^j)\ll\log(2L)$. For larger powers, sum the elementary count $Q/\ell^j+1$. The first term contributes $O(Q^{1/2+\alpha}\log Q)$ from the geometric tails and the second contributes $O(Q^\alpha\log Q)$, both negligible for fixed $\alpha<1/2$.

Choose a fixed sufficiently large $B$ so that removing $s_p>L^B$ by (4) still leaves $\gg_a Q/\log Q$ primes of the earlier supply. Retain one fixed-ratio subinterval of ratio less than two with that many primes. Then $p\nmid q-1$ for distinct selected primes $p,q$: the positive even multiple $q-1$ of odd $p$ would be at least $2p$. For each $\ell\le L$, choose a common local unit, $b$ if $\ell\mid m$ and $1$ otherwise. Require each tame phase at $p$ to agree with those units at all prime powers in $s_p$. The resulting $\varphi(d_p)/\varphi(s_p)$ phases are coprime to $d_p$ and already compatible with $b\bmod\gcd(d_p,m)$ when $L$ contains the prime factors of $m$. They still number $\gg_a Q^{1/2+\gamma-B\alpha}$. Thin each $H_p$ to exactly the same integer size $H\asymp_a Q^{1/2+\gamma-B\alpha}$, taking $\alpha$ small enough that this tends to infinity. The tame-sieve and bad-lift bounds above apply unchanged, with $\mu\asymp_a H/\log Q$ and $u_p\asymp H/Q$ for every retained prime.

Put an edge between two retained primes when some $\ell>L$ divides both $d_p$ and $d_q$. The total number of edges is at most
$$
 \ll \frac{Q^2}{L(\log Q)^2}+Q^{3/2}.
$$
Indeed such an $\ell$ divides both $p-1$ and $q-1$. For $\ell\le\sqrt Q$, Brun--Titchmarsh bounds the count of endpoints at that $\ell$ by $O(Q/(\ell\log Q))$; sum its square. For $\ell>\sqrt Q$ use the integer count $O(Q/\ell)$ and sum its square even over all integers. This edge bound is $O_a(|\mathcal P|^2Q^{-\alpha})$ for fixed sufficiently small $\alpha$.

For any edge, the proportion of shifts meeting both tame targets is $O(u_pu_q)$: there are $H^2$ classes modulo $pq$ and $X\ge Q^2$. Therefore the mean number of edges induced by a shift's tame hits is $O_a(\mu^2Q^{-\alpha})$. Markov removes at most $O_a(XQ^{-\alpha/2})$ shifts to ensure at most $O_a(\mu^2Q^{-\alpha/2})$ such edges. Removing the bad square lifts cannot create an edge. Outside the earlier tame and lift exceptional sets, the graph of the remaining witness primes retains at least $\mu/4$ vertices. A graph with $v$ vertices and $E$ edges contains an independent set of size at least $v^2/(v+2E)$ (take the vertices earliest among their neighbors in a random ordering, then apply Cauchy--Schwarz). We thus obtain $\gg_a\min(\mu,Q^{\alpha/2})$ primes with pairwise compatible small parts and no shared large prime in their orders. Choose $\alpha$ small enough that $1/2+\gamma-B\alpha>\alpha/2$, so this lower bound is $\gg_a Q^{\alpha/2}$, and the earlier exceptional estimates are $O_{a,m}(XQ^{-\alpha/2})$ as well.

Now assign each chosen prime its depth $e_p$. The preceding exact-lift argument selects a reduced exponent class modulo $d_p p^{e_p}$ at each prime. Between different primes these moduli intersect only in a divisor of $\gcd(d_p,d_q)$, because $p\nmid q-1$ and $q\nmid p-1$. By independence of the chosen vertices, such a divisor is supported on primes at most $L$. The common local units imposed at the tame stage give matching residues there, and also ensure compatibility with $b\bmod m$. The generalized Chinese remainder theorem therefore gives one reduced class modulo the least common multiple of all the periods and $m$. Dirichlet proves the simultaneous assertion. Taking $\epsilon=\alpha/4$ gives the stated powers of $X$. In particular the simultaneous conclusion holds for a relative density-one set of **prime shifts** among $1\le c\le X$, since the exceptional set is $o(X/\log X)$.

## A finite CRT example

For the fixed shift $c=5$, the following rows of congruences are a direct example. Each residue can be verified by modular exponentiation: it gives the indicated exact valuation of $2^r+5$, and the exponent period divides the modulus listed.

| $p$ | $e$ | Residue for $r$ | Modulus $d_p p^e$ |
|---:|---:|---:|---:|
| 103 | 2 | 1355 | 541059 |
| 131 | 3 | 1297511 | 292251830 |
| 139 | 4 | 30783263 | 51515543658 |
| 167 | 5 | 57345677684 | 10781034805381 |
| 173 | 6 | 9806742454641 | 4611105573119308 |

The five residues and $r\equiv5\bmod12$ agree on their pairwise common moduli and are reduced. Thus there are infinitely many prime $r\equiv5\bmod12$ realizing all five exact depths at once. This example does not enter the density proof.

The exceptional set cannot be omitted for prime exponents. For example, in $2^r+1$ an odd prime with order $d_p>2$ can divide only exponents congruent to $d_p/2\bmod d_p$, which contains at most one prime exponent. For $p=3$ a square requires $r\equiv3\bmod6$, also giving only one prime exponent. So no fixed $p$ recurs to square depth on prime rows for the shift $c=1$.

## Several translates or bases on the same prime rows

The simultaneous theorem also works for a fixed finite menu
$$
 A_i a_i^r+c+h_i,\qquad 1\le i\le J,
$$
where $A_i\ne0$, and each fixed base $a_i$ has positive lower ordinary-prime density. For all but $O(X^{1-\epsilon})$ shifts in an interval of length $X$, one can choose $\gg X^\epsilon$ primes **for each** member of the menu, disjoint across members, and prescribe arbitrary depths at all of them on the same infinitely many prime exponents in the given reduced class. The constants may depend on the fixed menu and exponent class.

For each base prepare a prime pool as above and reserve pairwise disjoint subsets of the same size $\gg Q/\log Q$ (choose the implied size small enough and allocate them successively). Thin the tame targets within each prime to a common cardinality, using the smallest of the finitely many base constants. Impose the same local unit choices for the smooth parts in every pool. The targets for the variable $c$ in pool $i$ are $-A_i a_i^t-h_i$, so the residue counts, large sieve and bad-lift deletion still apply. Each pool retains $\gg\mu$ witnesses outside an exceptional set of the same order, with one common comparable $\mu$.

The graph across the pools has the previous large-order-factor edges, and also an edge whenever $p\mid q-1$ or $q\mid p-1$. The latter add only $O(Q)$ edges, since all primes have sizes comparable to $Q$. For each pair of distinct primes, CRT bounds the mean induced edge count as before, regardless of the offsets. With $v_0$ the smallest retained pool size and $E$ the total induced edge count, remove vertices of degree greater than $4E/v_0$ (none if $E=0$); at most $v_0/2$ vertices are removed. By selecting in turn from the pools, one can take $\gg_J v_0/(1+E/v_0)$ vertices from **each**: cap the total selected so that the number of neighbors removed is at most $v_0/4$. This yields the same polynomial lower bound in every pool. The extra edges ensure the exponent-period moduli still intersect only in the smooth common order parts. Exact local depths therefore combine into one reduced exponent class, as before.

