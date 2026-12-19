# Shared prime-power divisors in shifted factorials: short lags and rational corridors

*AI-assisted proof note. This concerns a prime power dividing two rows, not an isolated square divisor. The quantitative quartic tail used in the first result is taken from a cited September 2026 preprint, not proved here. The rational-corridor result is elementary.*

Write $F_h(T)=\prod_{j=1}^h(T+j)$, where $h\ge1$. If a prime power $p^k$ divides both $n!+c$ and $(n+h)!+e$, then
$$ p^k\mid cF_h(n)-e. \tag{1} $$
For fixed nonzero squarefree shifts $c,e$ and all sufficiently large $n$, a shared divisor with $k\ge2$ has $p>n+h$: primes not dividing the shift cannot divide a factorial at or above their own index, and the finitely many primes dividing the shift have valuation exactly one there once the index is sufficiently large.

## Five consecutive rows: quantitative large-square exclusion

This section recovers the [earlier short-gap square sieve](factorial-cubic-quartic-sextic-anchors.md#a-prime-uniform-short-gap-square-exclusion-for-positive-shifts) for positive shifts and records the signed squarefree scope. The deterministic rational-anchor lemma below is a different, local result.

Fix nonzero squarefree $c$. For some $\delta>0$, all but $O_c(X^{1-\delta})$ integers $n\le X$ have pairwise disjoint sets of squared prime divisors in the five rows $n!+c,\ldots,(n+4)!+c$. In particular this holds on a relative-density-one set of prime starting indices as well.

For $h=1,2$, $0<F_h(n)-1<(n+h)^2<p^2$. For $h=3$ use Reuss's large-prime estimate for the irreducible cubic $F_3-1$ from the proof of [*Power-Free Values of Polynomials*](https://arxiv.org/pdf/1307.2802), Lemma 3 and §§3–6. In that proof the counts of triples $a^{d-1}b=f(n)$ in dyads with $a>X$ and $X<n\le2X$ have a power saving: the large $a$/small $b$ range is disposed of in the proof of Lemma 3, and the remaining balanced ranges in §§3–6. The estimate is for integer $n$, not just prime $n$. For $h=4$ the polynomial is $(n^2+5n+5)^2-2$, irreducible by the argument below. Apply the explicit [large-prime-tail proposition](https://raw.githubusercontent.com/openai/math/main/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/build/sections/01-introduction.tex#L179) in *Squarefree values of quartics and power-free values of polynomials*. That proposition counts the rows in a dyad with a prime $p>X$ whose square divides this irreducible quartic, with a power saving; no assertion on the error term in the quartic squarefree-density asymptotic is needed here. A finite union over lags and positions in the five-row block, and dyadic summation, prove the result.

For fixed nonzero squarefree shifts $c,e$, the same large-square exclusion holds for any specified lag $h\le4$ except for the opposite-sign lag-four case $e=-c$. To see this, factor $cF_h-e$ over $\mathbb Q$. For a separable transfer, sufficiently large primes divide at most one of the distinct irreducible factors (the exceptional primes divide their fixed pairwise resultants or the content). A linear factor cannot have a squared prime $p>n$ for large $n$; cubic and quartic factors use the estimates just cited. For a quadratic $a n^2+b n+d$ of nonzero discriminant, its quotient by $p^2$ is one of finitely many nonzero integers $m$ when $p>n$. Use $(2an+b)^2-4am p^2=b^2-4ad\ne0$. When $4am$ is positive nonsquare this is a fixed generalized Pell equation with $O(\log X)$ solutions in a box of size $O(X)$, by the finite ideal divisors of the fixed norm and the exponential growth of units. A square gives finitely many factorizations, and the negative case is positive definite after rearranging.

The only rational critical values of $F_2,F_4$ are respectively $-1/4$ and $-1,9/16$; the critical values of the centered cubic $T^3-T$ are irrational. The repeated linear factors at $e/c=-1/4$ for $h=2$ and $e/c=9/16$ for $h=4$ do not produce large actual owners. These factors are $2n+3$ and $2n+5$ respectively. A prime $p>n+h$ dividing one must equal it for sufficiently large $n$. Put $m=(p-1)/2$. From $m!^2\equiv(-1)^{m+1}\pmod p$ and $n=m-1$ or $n=m-2$, one gets $c^2\equiv\pm4$ or $9c^2\equiv\pm16$, respectively. Only $c=\pm2$ is possible in the former for arbitrarily large $p$, incompatible with integral $e=-c/4$; the latter is impossible for arbitrarily large $p$. Any remaining simple factors are dealt with as above. In the genuine exception $F_4+1=(n^2+5n+5)^2$, (1) only imposes a first-power condition on the quadratic. For example the opposite shifts at $n=5$ and $n+4=9$ share $11^2$. They cannot share a $p^3$ for sufficiently large $n$: that would require $p^2\mid n^2+5n+5$, which is smaller than $p^2$ for $p>n+4$.

## Higher powers at fixed lags

For $e=\pm c$ and fixed $h\ge5$, outside $O_{c,h}(X^{1-\delta_h})$ rows $n\le X$, no shared $p^{h-2}$ exists. For $5\le h\le8$, use the same September preprint proposition, now at exponent $h-2$. For $h\ge9$, $h-2\ge(3h+1)/4$, and [Xiao, §9](https://arxiv.org/pdf/1505.05587) gives a power-saving bound for the inputs up to $B$ having a squarefree divisor $b>B^{1-\epsilon}$ with $b^{h-2}\mid F_h(n)\mp1$, for small fixed $\epsilon>0$. Apply with $b=p$, $B=2X$ on a dyad $X<n\le2X$.

For completeness, $F_h-1$ is irreducible: any proper factorization has a monic nonconstant integral factor $A$ of degree at most $h/2$. Its values at $-1,\dots,-h$ are $\pm1$, so $A^2-1$ vanishes at those $h$ points. Degree and the leading coefficient force $A^2-1=F_h$, but then $A\mid A^2-2$, impossible. The same argument for $F_h+1$ forces it to equal $A^2$ if reducible. For $h\ge5$ each midpoint between consecutive roots has $|F_h| \ge (1/2)^2(3/2)^2(5/2)=45/32$ by the five nearest roots, with the other factors of magnitude at least one. Each intervening critical point is the unique extremum in its gap, so no critical value is $-1$. The polynomial $F_h+1$ has no repeated roots and is irreducible. For $h=1,2,3$, its irreducibility is immediate by direct inspection.

## Rational corridors: deterministic exclusion

Fix positive integers $a,d$, and an integer polynomial $P$ of degree $r\ge1$. Fix $1\le k\le r$. There is a constant $\eta>0$ such that for every sufficiently large prime $p$ and integer $n$ with $p^k\mid P(n)$,
$$
 |dn-ap|\le\eta p^{1/(r-k+1)} \quad\Longrightarrow\quad
 (dn-ap)/d\text{ is a root of }P\text{ of multiplicity at least }k .
 \tag{2}
$$
Only the finitely many exact offsets corresponding to such rational roots can survive. Conversely those exact offsets do give the polynomial congruence when $n$ is an integer and $p\nmid d$.

Set $z=dn-ap$ and $G(T)=d^r P(T/d)\in\mathbb Z[T]$. The integer
$$
 S=\sum_{j=0}^{k-1}(ap)^jG^{(j)}(z)/j!
$$
is divisible by $p^k$ by Taylor expansion of $G(z+ap)$. Set $\gamma=1/(r-k+1)$. For $|z|\ge1$ each term is $O_{P,a,d}(\eta^{r-j}p^{j+\gamma(r-j)})$ and $j+\gamma(r-j)\le k$ for $j<k$. For $z=0$, $S=O_{P,a,d}(p^{k-1})$. On lowering $\eta$ we have $|S|<p^k$, so $S=0$. For $|z|$ beyond a fixed threshold the top term $j=k-1$ is nonzero and dominates the rest: the ratio of term $j<k-1$ to it in absolute value is $O_{P,a,d}((|z|/p)^{k-1-j})$, with $|z|/p\le\eta$. Therefore $z$ belongs to a fixed finite set. For any such $z$, $S$ is a polynomial in $p$ and can vanish at arbitrarily large $p$ only if all its coefficients vanish, meaning $G^{(j)}(z)=0$ for $0\le j<k$. This is precisely the claimed multiplicity condition. The converse follows by Taylor expansion.

By (1), (2) applies at each fixed rational center $n/p=a/d$ within the physically relevant range. For example, with equal shifts it excludes shared squares in widths of a sufficiently small constant times $p^{1/2}$ for $h=3$ and $p^{1/3}$ for $h=4$. For opposite signs at lag four, reduce to the first-power condition on the quadratic and get width a constant times $p^{1/2}$. For $h\ge5$ it excludes shared $p^{h-2}$ within cube-root width for either sign choice. Those polynomials have no surviving offset satisfying the required multiplicity. Neither the density estimate nor these deterministic corridors say that an individual row is free of prime squares.

If $P$ factors over $\mathbb Q$, one can apply (2) factor by factor. Away from the finite primes dividing content or pairwise resultants, a prime can hit at most one irreducible factor $P_i$ of degree $r_i$ and multiplicity $e_i$; its required exponent in that factor is $\lceil k/e_i\rceil$. Apply (2) with these smaller parameters when $\lceil k/e_i\rceil\le r_i$; for a larger required exponent, $|P_i(n)|=O(p^{r_i})$ for $n=O(p)$ makes the claim immediate outside actual roots. In particular, repeated rational factors should not be silently treated as separable.

A complementary endpoint for the exponent is available over the full $n=O(p)$ range: if $P$ is squarefree of degree $r\ge3$ and $p^r\mid P(n)\ne0$, then $P(n)/p^r$ is one of finitely many nonzero integers $m$. Each smooth projective model of $m y^r=P(x)$ has genus $(r-1)(r-2)/2\ge1$ by the usual ramification calculation, so Siegel's theorem gives only finitely many integral points for each $m$. This applies to separable factorial transfer polynomials at exponent equal to their degree, including unequal shifts; it gives no result at exponent two when the degree is larger.

## A self-contained large-owner lag-four bound

This weaker large-prime range does **not** rely on the quartic preprint. For fixed nonzero integers $c,e$ with $K=c(c+e)$ nonsquare, the number of $n\in(X,2X]$ with a shared $p^2$ at lag four for some $p>P$ is
$$
 O_{c,e}\left(\frac{Y}{\sqrt{\log(2Y)}}\right),\qquad Y=C_{c,e} X^4/P^2\ge1 ,
$$
and there are none if $Y<1$, with a suitable fixed $C_{c,e}$. In particular for the same shift, a density-one set of starts has no shared owner at $p\ge n^{3/2}(\log n)^{-1/4} w(n)$ for any $w(n)\to\infty$.

In fact $F_4(n)=t^2-1$ with $t=n^2+5n+5$, so (1) implies $x^2-K=D p^2$ with $x=|c|t$, $D$ a positive integer at most $Y$ for large $X$. For each nonsquare $D$, let $\xi=x+p\sqrt D=x+\sqrt{x^2-K}$. The dyadic range of $n$ bounds the ratio of possible $\xi$ by an absolute constant for sufficiently large $X$. For two distinct possibilities $\xi_2>\xi_1$, the quotient $\gamma=\xi_2/\xi_1=(a+b\sqrt D)/K$ has norm one and $\gamma+\gamma^{-1}=2a/K\ge2+2/|K|$, since $a$ is an integer and $\gamma>1$. This gives $O_K(1)$ solutions per $D$ uniformly. If $D$ is square, factor $x^2-Dp^2=K\ne0$; no arbitrarily large solutions are possible. For any prime $\ell\mid D$ away from $2K$, the norm equation forces $(K/\ell)=1$. Thus $D$ has only split prime factors apart from fixed exceptions.

For completeness, with the completely multiplicative indicator $f$ of these allowed primes, Chebyshev's estimate gives
$$
 \sum_{m\le Y} f(m)\log m
 =\sum_{a\le Y} f(a)\sum_{\ell^k\le Y/a} f(\ell)^k\log\ell
 \ll Y\sum_{a\le Y}\frac{f(a)}a\ll_K Y\sqrt{\log(2Y)} ,
$$
by the Euler product and Mertens' theorem in fixed progressions for the quadratic character of $K$. Separate $m\le\sqrt Y$ to obtain the count. For the same shift one can take the equation $t^2-2=Dp^2$ directly. Taking $P$ at the indicated threshold and summing dyadically gives the density conclusion; no monotonicity of $w$ is needed by replacing it with a smaller function tending slowly to infinity. When $K=0$ this argument does not apply. A nonzero square $K$ instead gives two factors of size $O(X^2)$ with fixed difference, so no $p\gg_{c,e}X$ can divide their product to depth two.
