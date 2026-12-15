# Prime-factor cutoffs in prime-power rank layers

Let $M$ and $h\ge1$ be fixed positive integers. For a prime parameter $r$, consider prime divisors of exact order $\operatorname{ord}_p(2)=Mr^h$. All but a relative density-zero set of prime $r$ have no such prime below
$$
 Mr^h\,u(r),\qquad u(r)=o(\log r).
$$
For a sufficiently small fixed $c=c(M,h)>0$, a positive lower relative density of prime $r$ have no such prime below $cMr^h\log r$. This rules out every prime divisor of the indicated rank in that range, including potential Wieferich square witnesses.

For $h=1$ and any fixed $M$, there is a stronger *conditional* statement: under Dedekind GRH the cutoff is $MrK(r)$ for any $K(r)\ge1$ with $\log K(r)=o(\log r)$ on a relative density-one set, or $Mr^{1+\eta}$ on a positive lower relative density set for some fixed $\eta>0$. None of the cutoffs excludes all primes at the indicated rank.

## Unconditional proof

Write $p=Ma r^h+1$. For $X\le r\le2X$ it suffices to count the prime pairs $r,Ma r^h+1$ for $1\le a\le K$, where $\sqrt{\log X}\le K\le\log X$. Padding $K$ covers any smaller cutoff. We prove an upper bound
$$
 O_{M,h}\!\left(\frac{KX}{(\log X)^2}\right)+o(X/\log X). \tag{1}
$$
For $h=1$ this also follows directly by the two-linear-form Selberg sieve, since the correction $\prod_{q\mid Ma,\ q>2}(q-1)/(q-2)$ has bounded average over $a$ (expand it over squarefree divisors). The following argument treats the remaining case $h\ge2$.

For a prime $q$ not dividing $M$, let $\rho_a(q)$ count the nonzero roots of $MaT^h+1$ modulo $q$. Remove the fixed primes $q\le h+1$ and $q\mid M$ from the sieve. Use the residue $r=0\bmod q$ for all other small primes and also the $\rho_a(q)$ roots for primes in two ranges: $q\le y=K^{1/40}$ and $U<q\le z$, where $U=(\log X)^C$ for a sufficiently large fixed $C$ and $z$ is a sufficiently small fixed power of $X$ depending on $h$. The local sieve product factors into
$$
 V_a(z)=
 \prod_{q\le z}(1-1/q)\,B(a)\!
 \prod_{U<q\le z}(1-\rho_a(q)/(q-1)),
 \qquad
 B(a)=\prod_{q\le y}(1-\rho_a(q)/(q-1)),
$$
where the fixed omissions are understood.

We use the upper-bound Selberg sieve in the following uniform form. With at most $h+1$ forbidden classes per prime, all sufficiently small primes omitted, it gives $O_h(XV_a(z)+X^{1/2+o(1)})$ survivors. To check uniformity, take divisor level $R=X^{1/4}$ and $z=R^{1/(8(h+1))}$. In the product for $V_a(z)^{-1}$ each squarefree divisor of the sieving primes has weight $\prod_{q\mid d}\nu_q/(q-\nu_q)$, with $\nu_q$ the number of forbidden classes. Under normalized product weights, the mean of $\log d$ is $\sum_{q\le z}(\nu_q/q)\log q\le2(h+1)\log z$. Markov's inequality puts at least half of the weight on $d\le R$, giving the needed Selberg denominator. The Selberg coefficients are bounded by $\prod_{q\mid d}(1-\nu_q/q)^{-1}$, of polylogarithmic size; residue-count errors are $O(\nu_{[d,e]})=X^{o(1)}$ for $d,e\le R$. Summing gives the displayed error. The same one-class argument at length $K$ is valid with $y=K^{1/40}$ and level $K^{1/4}$.

### Large primes in the sieve

The splitting field of $MaT^h+1$ is
$$
 L_a=\mathbb Q(\zeta_h,(-1/(Ma))^{1/h}).
$$
Its degree is bounded in terms of $h$, and $\log |D_{L_a}|\ll_{M,h}\log(2a)$: scale a root by $Ma$ to use a monic integral binomial, then use its discriminant and the discriminant inequality for composita. At unramified primes the number of roots is the number of fixed points of the Frobenius permutation on its $h$ roots. The mean over the Galois group is the number of orbits, at least one even for reducible binomials.

Apply [Thorner–Zaman, Theorem 1.1](https://doi.org/10.2140/ant.2019.13.1039) and partial summation. Its relative errors, which are bounded by exponentials in $-\log t/\log(D_{L_a}n_{L_a}^{n_{L_a}})$ and $-\sqrt{\log t/n_{L_a}}$, have bounded integral against $dt/(t\log t)$ from $U$ to infinity, uniformly in $a\le K$. The possible exceptional-zero term also has bounded integral if $(1-\beta)\log U$ is bounded below. It follows in that case that
$$
 \sum_{U<q\le z}\frac{\rho_a(q)}q
 \ge \log\log z-\log\log U-O_{M,h}(1).
$$
The final product in $V_a(z)$ is therefore $O_{M,h}(\log U/\log z)$.

Here is how to handle the exceptional term without assuming a zero-free region stronger than the classical theorems. For these Galois splitting fields, [Stark's descent](https://geodesic.mathdoc.fr/item/IM_1974__23_142257/) puts a sufficiently close exceptional zero in a quadratic subfield. All such conductors are bounded by $(\log X)^{O_{M,h}(1)}$. By Landau–Page, at most one primitive quadratic character in that range can have $1-\beta\ll_{M,h}1/\log\log X$ with sufficiently small constant; all other zeros give the bounded integral. Let $F=\mathbb Q(\zeta_h)$. The finitely many quadratic fields in $F$ have harmless fixed zeros. If $h$ is odd, $[L_a:F]$ is odd and there are no other quadratic fields.

If $h$ is even, the one remaining possible quadratic field $E=\mathbb Q(\sqrt d)\not\subset F$ can occur in only $O_{M,h}(\sqrt K)$ cofactors $a\le K$. In fact put $c_a=-1/(Ma)$. Those $a$ with $c_a$ square in $F$ lie in finitely many rational squareclasses. Otherwise $L_a/F$ is cyclic and its unique quadratic subextension is $F(\sqrt{c_a})$. If it contains $E$, then $F(\sqrt{c_a})=F(\sqrt d)$, so $c_a/d$ is square in $F$. Again this puts $a$ in only finitely many rational squareclasses, with the number independent of $d$. Each class has $O(\sqrt K)$ positive integers at most $K$. For these exceptional cofactors alone, use Siegel's theorem and replace $U$ by $\exp((\log X)^{2\gamma})$ for arbitrarily small fixed $\gamma>0$: we have $1-\beta\gg_{M,h,\gamma}(\log X)^{-\gamma}$. Their upper bounds are $O(X/(\log X)^{2-2\gamma})$ per cofactor, even ignoring $B(a)$. Since $K\le\log X$, take $\gamma<1/4$ to make their total $o(X/\log X)$.

### Recovering the small-prime factor by averaging

For each $q\le y$ not omitted, independently choose a uniform $x_q\in\mathbb F_q^\times$. Then $B(a)$ is exactly the probability that $Ma x_q^h+1\ne0\bmod q$ at every such prime. For every realization, the forbidden condition specifies one residue class of $a\bmod q$, irrespective of $x_q$ or $h$. The one-dimensional upper-bound sieve over $a\le K$ thus gives $O_{M,h}(K/\log y)$ survivors, uniformly over the sampled classes. Taking the expectation yields
$$
 \sum_{a\le K} B(a)\ll_{M,h} K/\log K.
$$
The ordinary prime product in $V_a(z)$ costs $1/\log X$, and the large-prime product costs $\log U/\log X$. Since $\log U\asymp\log\log X\asymp\log K$, the averaged small-prime factor cancels this loss. This proves (1) after adding the exceptional cofactors and the Selberg residue-count errors. Comparing with the prime number theorem gives the stated density and small-constant claims.

## A polynomial cutoff under Dedekind GRH when $h=1$

Write $p=Ma r+1$ with arbitrary fixed $M$. Exact order $Mr$ makes 2 an $a$-th power modulo $p$. For odd squarefree sieve divisors $d$ of $r$, these primes split completely in
$$
 L_{a,d}=\mathbb Q(\zeta_{Mad},2^{1/a}).
$$
The degree is $\delta_a\varphi(Mad)$ with
$
 \delta_a=\begin{cases}
 a/2,&2\mid a\text{ and }8\mid Ma,\\
 a,&\text{otherwise}.
 \end{cases}
$
Indeed the radical extension over the cyclotomic base is cyclic of degree $\delta_a$ dividing $a$; its base contains $2^{1/(a/\delta_a)}$. An abelian extension of $\mathbb Q$ cannot contain $\mathbb Q(2^{1/j})$ for $j>2$, since this latter field is real and not normal. The quadratic field $\mathbb Q(\sqrt2)$ has conductor 8, so it is present in the cyclotomic base exactly when $8\mid Mad$, equivalent to $8\mid Ma$ for odd $d$. Thus the radical degree is independent of $d$ in this sieve and is always at least $a/2$. Omitting the single sieve prime 2 changes only an absolute factor in the estimates below. This treatment includes the two smallest dyadic ranks $M=2,4$.

The GRH prime ideal theorem, divided by the degree, counts split primes in $[MaX+1,2MaX+1]$ with main term the logarithmic-integral difference divided by $\delta_a\varphi(Mad)$ and error $O_M(\sqrt{aX}\log^2X)$, uniformly for $d,a$ up to fixed powers of $X$. In detail, prime ideals of higher residue degree contribute $O(\sqrt{aX}\log^2X)$ after division, and the logarithm of the root discriminant is $O_M(\log(2ad))$ by the cyclotomic and radical discriminant bounds. The relative local sieve density is $\varphi(Ma)/\varphi(Mad)$, of dimension one. For a prime $q$, it is $1/q$ when $q\mid Ma$ and $1/(q-1)$ otherwise. Accordingly $(1-g(q))/(1-1/q)=1+O(q^{-2})$ at the primes outside $Ma$, uniformly in $a$.

Sieve the variable $r=(p-1)/(Ma)$ to divisor level $X^{1/8}$. The usual dimension-one Selberg upper bound gives
$$
 \ll_M \frac{X}{\log^2X}\,
    \frac{Ma}{\delta_a\varphi(Ma)}
       + X^{3/4+o(1)}\sqrt a
$$
for each $a\le X^\eta$. Summing uses $\sum_{a\le K}1/\varphi(a)\ll\log(2K)$, which follows by the divisor expansion of $a/\varphi(a)$. Hence the total is
$$
 \ll_M X\log(2K)/\log^2 X
       +X^{3/4+o(1)}K^{3/2}.
$$
For $K=X^{o(1)}$ this is $o(X/\log X)$. For $K=X^\eta$ with a sufficiently small fixed $\eta>0$ it is less than a fixed fraction of the available prime $r$ on each large dyadic interval. This proves the conditional cutoffs.

For example, at $n=16r$ any odd divisor of $2^n+1$ has exact order $32$ or $32r$. The first layer is the single squarefree factor $2^{16}+1=65537$, which remains valuation one for prime $r\ne 65537$ by the lifting-the-exponent formula. Thus for this sequence the results really do exclude square divisors with $p$ below the respective cutoffs, but leave larger primes at rank $32r$ uncontrolled. More generally the unconditional bounds apply separately to each fixed rank layer $2^{s+1}r^j$ for $1\le j\le h$ on the ray $n=2^s r^h$.
