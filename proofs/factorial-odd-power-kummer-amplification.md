# Odd-power-free cofactors of shifted factorials

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Fix an odd prime $\ell$. Let $\rho$ be the Dickman function and let $\rho(t_\ell)=1/\ell$. Uniformly for $0<|c|\le n/2$, write $1+n!/c=D u^\ell$ with $D>0$ $\ell$-free and $u$ signed. For every fixed $\epsilon>0$, sufficiently large $n$ satisfies
$$
R:=\operatorname{rad}(D)>n^{\,4t_\ell/(\ell-1)-\epsilon}.
$$
This is unconditional. For $\ell=3$, $t_3=e^{2/3}$ and the exponent is about $3.89547$; for $\ell=5,7,11$ the exponents are approximately $2.2571,1.6329,1.0766$. Every $\ell$-th-power divisor of $n!+c$ has a cofactor divisible by $R$. This is a near-root bound, not a statement about squarefree infinitude.

## The character

By the [elementary normalized perfect-power exclusion](factorial-near-root-character-cutoffs.md#no-odd-perfect-powers-in-the-normalized-factorials), $D>1$. All its primes exceed $n$. Put $F=\mathbb Q(\zeta_\ell)$, $d=\ell-1$, and $E=F(D^{1/\ell})$. This is cyclic of degree $\ell$. Every place above a prime of $R$ is totally tamely ramified, since the local valuation of $D$ is in $\{1,\dots,\ell-1\}$. Outside these places the extension is unramified: away from $\ell$ this follows from the unit radicand, and at every rational prime $q\le n$ the extension splits by Hensel applied to $1+n!/c$. At $q=\ell$ we have $v_\ell(n!/c)>2$ uniformly for large $n$. The conductor of each nontrivial ideal Artin character is therefore $(R)$. On principal ideals it induces a multiplicative character $\psi$ on $\mathcal O_F/(R)$, extended by zero on nonunits. It is primitive at every residue-field factor: a missing local factor would make the ideal character descend to the ray class group for the proper divisor of $(R)$. Each nontrivial power of $\psi$ is also primitive.

## Smooth elements in a coefficient box

Take fixed $t>1$, $H=\lfloor n^{t/d}\rfloor$, and a box $\mathcal B$ of elements with coordinates $1,\dots,H$ in a fixed integral basis. Every element whose ideal norm has only prime ideal factors of norm at most $n$ has character value one. Such elements have proportion $\rho(t)+o(1)$, as follows.

For an ideal $\mathfrak a$ of norm $P$, the lattice of its coefficient vectors has covolume $P$ and shortest vector $\gg_F P^{1/d}$ by the norm of a nonzero element. Minkowski's theorem gives a lattice basis of length $O_F(P^{1/d})$, so counting in the box gives $H^d/P+O_F((1+H/P^{1/d})^{d-1})$. Every box element has norm at most $M=C_F H^d$. Use finite inclusion–exclusion over prime ideal factors of norm greater than $n$ with product at most $M$. For each fixed tuple size, the number of ordered tuples with product norm at most $Z\le M$ is $O_{F,t}(Z/\log n)$: fix all but the last factor, use the prime ideal theorem for the last, and sum the reciprocal norms of the others by prime ideal Mertens on $[n,M]$. Partial summation gives total lattice error $O_{F,t}(H^d/\log n)$. For tuples of $j$ distinct prime ideals the normalized main term tends to
$$
\frac1{j!}\int_{\substack{u_i\ge1\\\sum u_i\le t}}\prod_{i=1}^j\frac{du_i}{u_i}
$$
by the prime ideal Mertens measure under $u_i=\log N\mathfrak p_i/\log n$. Repeating an ideal costs $o(1)$ in reciprocal mass. The alternating finite sum of these integrals is the Dickman function (differentiate the integrals to obtain $t\rho'(t)=-\rho(t-1)$ and use $\rho=1$ up to 1). This proves the count.

The average of the $\ell-1$ nontrivial powers of $\psi$ is one on smooth elements and at least $-1/(\ell-1)$ everywhere else. For $t<t_\ell$, the average of their box sums is therefore $\gg_{F,t}H^d$.

## Cancellation by amplification

We show that the sum of any one of those characters is $o(H^d)$ if $R\le n^{4t/d-\eta}$, for any fixed $\eta>0$. Complete Gauss sums bound the box sum by $O_F(R^{d/2}\log^d(2R))$, by CRT and interval Fourier completion in its $d$ coordinates. This suffices when $R\le H^2n^{-\delta}$ for small fixed $\delta>0$.

Otherwise choose a large fixed moment integer $k$, let $T=\lceil R^{d/(2k)}\rceil<n$, and put $Y=\lfloor H/(T n^{2\delta})\rfloor\to\infty$. Let $\mathcal A$ consist of box elements with coordinates $1,\dots,Y$ that are units modulo $(R)$. There are $(1+o(1))Y^d$ of these by the preceding ideal lattice estimate: $R\le n^{O(1)}$ and all its primes exceed $n$, so there are only a bounded number of conductor ideals to exclude. Translation by $bu$, $b\in\mathcal A,\ 1\le u\le T$, changes the large box in $O_F(H^d n^{-2\delta})$ places. Dividing by $b$ in the character gives
$$
\left|\sum_{\alpha\in\mathcal B}\psi(\alpha)\right|
\ll_F H^d n^{-2\delta}
+\frac1{|\mathcal A|T}\sum_{v\bmod(R)}\nu(v)\left|\sum_{1\le u\le T}\psi(v+u)\right|,
$$
where $\nu(v)$ counts $(\alpha,b)$ with $\alpha/b=v$.

The energy satisfies $\sum_v\nu(v)^2\le H^dY^d n^{o(1)}$. In a collision, $\alpha b'-\alpha'b\in(R)$, and the coordinate bound $O_F(HY)<R$ forces exact equality. Each product of elements of the two boxes has only $n^{o(1)}$ factorizations there: apply the divisor bound to its ideal, and within each principal divisor ideal count generators up to units. Each embedding of a nonzero element of the boxes is bounded above by $O_F(H)$ and below by $\gg_F H^{-(d-1)}$. Dirichlet's unit theorem allows only polylogarithmically many unit multiples in this region.

The complete $2k$-th moment of the inner sum is
$$
\ll_{F,k}T^kR^d+T^{2k}R^{d/2}.
$$
After expansion, tuples for which every exponent difference is zero modulo $\ell$ have at most $k$ distinct shifts, so total $O_k(T^k)$ and each costs at most $R^d$. Otherwise the linear factors remain distinct in every conductor residue field because $T<n<q$ for every $q\mid R$. Apply Weil's multiplicative character bound in each field and CRT; the product of square roots of their sizes is $R^{d/2}$. The bounded number of local factors absorbs all fixed moment constants. With this $T$ the second term dominates.

Hölder using $\sum\nu$, $\sum\nu^2$, and that moment bounds the normalized box sum by
$$
O_F(n^{-2\delta})+O_{F,k}\left(\frac{R^{d/2}\,n^{o(1)}}{H^dY^d}\right)^{1/(2k)}.
$$
Now $H^dY^d\ge n^{2t-2d\delta+o(1)}R^{-d^2/(2k)}$, whereas $R^{d/2}\le n^{2t-d\eta/2}$. Take $\delta$ small and $k$ large to obtain $o(1)$. This contradicts the smooth-element lower bound for the average of the finitely many nontrivial powers. Let $t$ approach $t_\ell$ from below and choose $\eta$ small to conclude.
