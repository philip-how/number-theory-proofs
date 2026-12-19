# Twelfth-factorial corridors from simultaneous cubic and quartic traces

*AI-assisted proof note. These bounds exclude actual prime divisors, hence prime-square divisors, only in the stated rational corridors and prime families. They do not show that a fixed shifted factorial is squarefree.*

Let $p=12m+1$ be prime, $p=a^2+b^2$ with $a$ odd and $b>0$ even, and $4p=L^2+27M^2$ with $L\equiv1\pmod3$. Then
$$
 (m!)^{12}\equiv\frac1{64b^6L^4},\qquad
 ((5m)!)^{12}\equiv\frac{L^4}{64b^6}\pmod p. \tag{1}
$$
The complements at $11m$ and $7m$ follow by Wilson reflection. These tame identities were already obtained in the [twelfth-anchor lift note](factorial-twelfth-anchor-square-sieve.md) by Gauss-sum methods; the derivation here is by elementary factorial products once the classical cubic and quartic identities are supplied. The new counting step sharpens the [earlier small-coordinate bound](factorial-polynomial-width-jacobi-anchors.md) enough to beat the actual near-axis prime population at $5/12$ and $7/12$. It is complementary to the [full-coordinate fixed-offset bound](factorial-dodecic-full-singleton-counts.md).

For every fixed finite menu of nonzero integer shifts, every $\varepsilon>0$, and infinitely many such primes $p$, there is **no** prime $p$ dividing any of the corresponding shifted factorials at rows in
$$
 5m-\left(\frac1{15}-\varepsilon\right)\frac{\log p}{\log\log p}
 \ \le n\le\
 5m+\left(\frac1{12}-\varepsilon\right)\frac{\log p}{\log\log p},
 \tag{2}
$$
or in the reflected interval around $7m$ (with the widths interchanged). Only positive widths need be considered. More precisely, these are relative-density-one exclusions in the near-axis prime families counted below. Both parities of the small Gaussian coordinate are handled.

## Factorial identities

All computations in this section are modulo $p$. Put $A=m!$, $B=(2m)!$, $C=(3m)!$, $E=(5m)!$, and $F=(6m)!$. Separating even and odd factors of $(2m)!$ and reflecting the odd factors yields
$$ B=(-4)^m AF/E. $$
For $(3m)!$ separate the three classes modulo $3$. Adding $p$ and $2p$ to the classes $3j-1$ and $3j-2$ respectively gives
$$
 C=3^{3m} A\,\frac{E}{(4m)!}\frac{(9m)!}{(8m)!},
 \qquad C^2=(-1)^m3^{3m}AE
$$
by Wilson reflection. The cubic and quartic trace formulas from the [Gauss factorial corridors note](gauss-factorial-corridors.md) give $L^4 B^6=-1$ and $4b^2 C^4=1$. Here $F^6=-1$, $4^{6m}=1$, and $3^{18m}=(3/p)=1$ because $p\equiv1\pmod{12}$. Consequently $(A/E)^6=L^{-4}$ and $(AE)^6=(64b^6)^{-1}$, proving (1). Direct checks for all 425 primes $13\le p<15000$ in this class found no exception.

For a fixed signed offset $h$ at either anchor $jm$, let the requisite center factorial value be $R/S$, a reduced nonzero rational with $S>0$. This is obtained from the prescribed residue at $jm+h$ by dividing out the exact rational offset ratio modulo $p$; the upper ratio is $\prod_{i=1}^h (12i-j)/12$, and the lower one is $\prod_{i=0}^{-h-1}12/(-12i-j)$. Signed reflected targets are fixed rational reciprocals by Wilson. Thus for $0\le h\le\theta\log X/\log\log X$, $|R|\le X^{o(1)}$ and $S\le X^{\theta+o(1)}$. For $-\theta\log X/\log\log X\le h\le0$, interchange the bounds on $|R|$ and $S$. At each fixed offset both are constant. Equation (1) implies the necessary markers
$$
 1/12:\quad 8R^6 b^3 L^2\equiv\pm S^6,\qquad
 5/12:\quad S^6 L^2\equiv\pm8R^6 b^3\pmod p .
 \tag{3}
$$
Taking a square root after clearing (1) gives the two signs; no sufficiency is asserted for a marker.

## Counting norm equations

We use the following elementary uniform bound. Any nondegenerate quadratic norm equation $x^2-Dy^2=N\ne0$, whose coefficients and variable ranges have sizes at most a fixed power of $X$, has $O_\eta(X^\eta)$ solutions for every fixed $\eta>0$. When $D$ is a nonzero square, factor directly. Otherwise reduce to the maximal quadratic order by pulling the square out of $D$. Each integral element of norm $N$ has a principal ideal among at most $\tau(|N|)^2$ ideal choices (ramification or inertness cannot increase this upper bound). Imaginary-quadratic units have bounded finite order; real quadratic units have a fundamental generator bounded away from 1 absolutely, and both embeddings of the element have polynomial size and reciprocal polynomial lower size because their product is $N$. Thus at most $O(\log X)$ generators are available per ideal. An equation $U x^2+V y^2=W$, with $U,V,W$ nonzero, reduces to this case by multiplying by $U$. A quadratic polynomial with nonzero leading coefficient and discriminant can similarly be completed to a nonzero norm. These facts do not require uniform prime distribution in the varying quadratic fields.

### Even small coordinate

In the $5/12$ marker let $Q=S^6$, $T=8R^6 b^3$, and lift to $Q L^2\pm T=vp$ with $v$ an integer. For fixed $b$ and $v$, substitution gives
$$ (4Q-v)L^2-27v M^2=\mp4T. $$
For $v\ne0,4Q$ the nonzero norm argument applies. At $v=0$, $L^2$ is fixed, and $4a^2-27M^2=L^2-4b^2$ is a nonzero norm unless $L^2=4b^2$, in which case the equation has no nonzero solution. At $v=4Q$, $M^2$ is fixed, and $L^2-4a^2=4b^2-27M^2$ is nonzero since $b\ne0$ and $27$ is nonsquare. So every case costs $X^{o(1)}$. The quotient range is $|v|\ll S^6+ b^3R^6/X$. In particular for $b\le X^\beta$, $0<\beta<1/3$, the upper $5/12$ offsets cost $X^{\beta+6\theta+o(1)}$ candidates, and the lower offsets cost $X^{\beta+\max(0,3\beta+6\theta-1)+o(1)}$. The number of offsets is subpolynomial and absorbed. At $1/12$, interchange the two coefficients in the same norm method; at each fixed offset this gives $O_{h,c,\eta}(X^{4\beta+\eta})$ candidates when $b\le X^\beta$ (use also the trivial bound when stronger).

### Odd small coordinate

For the $5/12$ marker replace $b^3\bmod p$ by $-a^2 b$ and put $K=8R^6 a^2$. Lift to
$$
 QL^2+\sigma Kb=v(a^2+b^2),\qquad
 (2vb-\sigma K)^2-4vQ L^2=K^2-4v^2 a^2,
 \qquad \sigma\in\{-1,1\}.
$$
The quotient range here is $|v|\ll S^6+a^2 R^6/\sqrt X$.

For fixed $a$, when $v=0$ the original equality makes the squarefree part of $b$ equal to $2$, so there are $O(X^{1/4})$ candidates. If $v\ne0$ and the displayed norm is nonzero, the uniform norm estimate applies. If its right side is zero, then $v=4R^6|a|>0$ and $v$ must be a square (otherwise the two squares imply $L=0$, impossible). In this case $Q L^2=v(b-\sigma|a|)^2$. Substitution into the cubic norm gives
$$
 27Q M^2=4Q(a^2+b^2)-v(b-\sigma|a|)^2.
$$
Its discriminant as a polynomial in $b$ is $32a^2Q(v-2Q)\ne0$ because $v$ and $Q$ are squares. If $v\ne4Q$, complete that quadratic and use the nonzero norm bound. In the remaining case $v=4Q=4R^6|a|$ implies $|R|=1$ and $|a|=S^6$; the equation reduces to $27M^2=8\sigma a_0 b$ with $a_0=S^6$. Thus $b$ has squarefree part $6$, again costing $O(X^{1/4})$. Both exceptional quotient branches occur for at most two $v$ per fixed $a$.

It follows that for $|a|\le X^\beta$ the upper offsets cost
$$ X^{\beta+\max(1/4,\ 6\theta,\ 2\beta-1/2)+o(1)} $$
and the lower offsets cost
$$ X^{\beta+\max(1/4,\ 2\beta+6\theta-1/2)+o(1)} . $$
Factors independent of $X$ in the small-coordinate bounds do not change these estimates.

## An unconditional prime family

Apply [Khale, O'Kuhn, Panidapu, Sun and Zhang, Theorem 1.2](https://arxiv.org/pdf/2008.09677) to $K=\mathbb Q(i)$, the principal class, angular center zero modulo $\pi/2$, and the fixed rational residue $p\equiv1\bmod3$. The modulus $3$ is allowed: the narrow Hilbert class field is $\mathbb Q(i)$ and is disjoint from $\mathbb Q(\zeta_3)$. Take $\delta=1/2-\beta$ with $3/10<\beta<1/3$, and $\delta'>0$ arbitrarily small. Choose the theorem's progression-level parameter small enough that $2\theta_{\mathrm{BV}}+\max(\delta,\delta')<1/5$. In $[X,X+X^{1-\delta'})$ the theorem gives $\gg X^{1/2+\beta-\delta'}/\log X$ primes with at least one Gaussian coordinate $O(X^\beta)$. They split in $\mathbb Q(i)$, hence $p\equiv1\bmod12$, and either the even or the odd coordinate may be the small one.

Take $\beta$ sufficiently close to $3/10$ from above and then $\delta'$ sufficiently small. The candidate exponent from each of the two parity cases is strictly less than $1/2+\beta-\delta'$ if the forward offset exponent is $<1/12$ and the backward one is $<1/15$. A finite menu of shifts and the reflected corridors costs only a fixed multiplicative factor. This establishes (2). The theorem does not concern primes off these bands, including all other square divisors of the tested factorial values.
