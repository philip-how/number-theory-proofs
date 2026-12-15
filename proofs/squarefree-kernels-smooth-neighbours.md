# Squarefree kernels near smooth integers

**Partial result related to Erdős #1102.** These bounds exclude square divisors near the size of the integer. They do not exclude intermediate prime squares or give infinitely many squarefree values of any fixed translate.

Write $\operatorname{sf}(m)$ for the product of the primes occurring to odd valuation in the positive integer $m$. Fix a finite set $S$ of primes and call $M$ smooth here if every prime dividing it lies in $S$.

## The bounds

Fix $0<\theta<1$. Uniformly for smooth $M$ sufficiently large and integers $0<|c|\le M^\theta$,
$$
\operatorname{sf}(|c|)\operatorname{sf}(M+c)
 \gg_{S,\theta}\frac{(\log M)^2}{(\log\log M)^4}.
$$
No coprimality condition on $M,c$ is needed. If $c<0$ and $S$ consists of a single prime, the denominator improves to $(\log\log M)^2$. For $c=\pm1$, this sharper denominator holds for every fixed $S$, and for each fixed value of $\operatorname{sf}(M)$ the map $(M,c)\mapsto\operatorname{sf}(M+c)$ is eventually injective on the two signs together.

For example, every square divisor $z^2$ of $2^n+3$ has $z\ll 2^{n/2}(\log n)^2/n$. For $2^n\pm1$ the bound is $z\ll 2^{n/2}\log n/n$.

## 1. The logarithmic lattice

Put $b=|c|,\ s=\operatorname{sgn}(c)$, and $M+c=Ky^2$ with $K=\operatorname{sf}(M+c)$. Set
$$
F=\mathbb Q(\sqrt{sbK}),\qquad \eta=b+y\sqrt{sbK},\qquad u=-\eta/\bar\eta .
$$
Here conjugation reverses the sign of the square root. The sum and product of $\eta,\bar\eta$ are $2b$ and $-sbM$, respectively. For the indicated range of $c$, $u$ is totally positive in the real case, has modulus $1$ in the imaginary case, and
$$
0< |u-1|=\frac{2b}{|\bar\eta|}\ll_\theta M^{-(1-\theta)/2}.
$$

Assume first that $F$ is quadratic. The element $u$ has norm $1$. For any $p\notin S$, $\eta$ and $\bar\eta$ have equal valuations at every place over $p$. Indeed, extend $v_p$ to such a place; the two nonnegative valuations add to $v_p(b)$. If unequal, their minimum would equal $v_p(2b)$, which is at least $v_p(b)$. Also the valuations at a nonsplit prime are equal by conjugation. Consequently $u$ has opposite valuations at the two places over every split prime in $S$, and zero valuations elsewhere.

For each such split prime $p$, choose one of the two ideals $\mathfrak p_p,\bar{\mathfrak p}_p$. In the real case, use the group of totally positive norm-one elements supported on these primes, and the coordinates
$$
\big((v_{\mathfrak p_p}(v)\log p)_p,\ \log v\big).
$$
In the imaginary case, use the norm-one group and only the valuation coordinates. The image in each case is a full lattice in the stated coordinates. To see this, map the integer valuation vectors into the ideal class group by $e\mapsto[\prod(\mathfrak p_p/\bar{\mathfrak p}_p)^{e_p}]$. The kernel has index at most the class number $h_F$. Every generator of a principal fractional ideal of this form has absolute norm $1$. In the real case its square is totally positive and has norm $1$, so the valuation image has index $\ll_S h_F$, with kernel in the archimedean coordinate of spacing at most $2R_F$, where $R_F$ is the regulator. In the imaginary case the valuation image is precisely the principal kernel; the only ambiguity in lifting is a root of unity. Thus the covolumes are $\ll_S h_FR_F$ and $\ll_S h_F$, respectively.

In fixed dimension, take a reduced basis of the lattice with product of lengths $\ll_S$ its covolume. For example, this follows from the size-reduction and Gram–Schmidt inequalities for an LLL-reduced basis. Each nonzero basis vector has length $\gg 1$: use a nonzero valuation coordinate, or the uniform lower bound for a nontrivial real quadratic unit. Lift the basis vectors to elements $v_i$ of the appropriate norm-one group. Their absolute logarithmic heights, and the absolute values of their principal logarithms, are $O_S(\ell_i)$, where $\ell_i$ are their basis lengths. This follows directly from the places formula for height and the archimedean coordinate (in the imaginary case the arguments are bounded by $\pi$).

Write $k_i$ for the coordinates of the lattice vector of $u$. This vector has length $O_S(\log M)$, since $|c|\le M^\theta$ and the valuations of $\eta,\bar\eta$ add to those of $bM$. Cofactor bounds in a basis with bounded orthogonality defect give $|k_i|\ell_i\ll_S\log M$. In the real case $\log u=\sum_i k_i\log v_i$. In the imaginary case raise all elements to the twelfth power to kill the root of unity, and write the principal logarithm of $u^{12}$ as $\sum_i 12k_i\log v_i+2j\log(-1)$ for some integer $j=O_S(\log M)$. The resulting form is nonzero for large $M$, as $u\ne 1$ and $u$ is arbitrarily close to $1$. The imaginary lattice cannot have rank zero for large $M$, since this would make $u$ a root of unity.

Apply Matveev's logarithm bound in degree $2$, with the product of logarithm-height parameters bounded by the corresponding lattice covolume. The form above is $O_\theta(M^{-(1-\theta)/2})$ in absolute value, so
$$
\log M\ll_{S,\theta}(h_FR_F\ \text{or}\ h_F)\log\log M .
$$
The class number formula and $L(1,\chi_\Delta)\ll\log(2|\Delta|)$ for a quadratic discriminant $\Delta$ bound the class number factor by $\ll \sqrt{|\Delta|}\log(2|\Delta|)$; the $L$-bound follows by summing the first $|\Delta|$ terms directly and the tail by partial summation and periodicity. As $|\Delta|\le 4\operatorname{sf}(b)K$, the stated estimate follows, by reducing to the case $\operatorname{sf}(b)K\le(\log M)^2$.

When the imaginary lattice has rank one, take its single lift, say $v$, of basis length $\ell$. The imaginary form has at most two terms. Use the weighted coefficient parameter in Matveev's Corollary 2.3 and put the parameter for $v$, chosen comparable with $\ell$, last. Both $|k|\ell$ and $|j|$ are $O_S(\log M)$, so now the same argument gives
$$
\log M \ll_{S,\theta} \ell\,\log(2+\log M/\ell).
$$
In particular $\ell\gg_{S,\theta}\log M$. As $\ell\ll_S h_F$, this removes one factor of $\log\log M$ before squaring. In the negative-shift case with $S$ a singleton the rank is necessarily one for large $M$.

If $F=\mathbb Q$, necessarily $s=1$. Use $b\pm\sqrt{b(M+b)}$ as the two rational numbers in the same argument. The valuation check shows their negative ratio is a positive rational $S$-unit with log of size $O_\theta(M^{-(1-\theta)/2})$. Its logarithm is an integer combination of $\{\log p:p\in S\}$ with coefficients $O_S(\log M)$. The fixed-height logarithm bound rules this out for large $M$.

## 2. The unit for shifts $\pm1$

Now $c=\pm1$. The real field $E=\mathbb Q(\sqrt{M(M+c)})$ is quadratic, since the two consecutive, coprime positive integers $M,M+c$ cannot both be squares. The totally positive norm-one unit
$$
\alpha=(\sqrt M+\sqrt{M+c})^2=\varepsilon^t
$$
is a positive integral power of the fundamental totally positive norm-one unit $\varepsilon>1$ of $E$. Put $\lambda=\sqrt\varepsilon,\ \mu=1/\sqrt\varepsilon$. These are algebraic integer units, $\lambda\mu=1$, and $(\lambda+\mu)^2=\operatorname{Tr}(\varepsilon)+2$ is an integer, so they are a Lehmer pair. Write $L_j$ for their Lehmer numbers: the numerator is $\lambda^j-\mu^j$; the denominator is $\lambda-\mu$ for odd $j$ and $\lambda^2-\mu^2$ for even $j$.

For the plus sign, $(\lambda^t-\mu^t)^2=4M$, so all prime factors of $L_t$ lie in $S\cup\{2\}$. For the minus sign, $(\lambda^t+\mu^t)^2=4M$; $L_{2t}/L_t$ is $\lambda^t+\mu^t$ for even $t$, and that quantity divided by $\lambda+\mu$ for odd $t$. The ratio in each case is an integer whose square divides $4M$. For odd $t$, integrality follows because $(\lambda^t+\mu^t)/(\lambda+\mu)$ is an integer polynomial in $(\lambda+\mu)^2$ and $\lambda\mu$. Thus every primitive prime of $L_{2t}$ lies in $S\cup\{2\}$. A primitive prime avoids the Lehmer denominator factors and forces the index to equal the order of $\varepsilon$ in the quadratic residue field at a prime over it: the numerator at index $j$ vanishes exactly when $(\lambda/\mu)^j=\varepsilon^j=1$ there. The order is at most $p^2-1$. The Bilu–Hanrot–Voutier theorem at indices greater than 30 now bounds $t$ in terms of $S$ only. As $\log\alpha\asymp\log M$, this gives $R_E\gg_S\log M$; the class number formula gives the sharper bound since $|\Delta_E|\le4\operatorname{sf}(M)K\ll_S K$.

For eventual injectivity, put $T=\operatorname{Tr}(\varepsilon)$, and write $P_t(T)=\varepsilon^t+\varepsilon^{-t}$. These monic integer polynomials satisfy $P_0=2,P_1=T,P_t=TP_{t-1}-P_{t-2}$. The plus equation is $P_t(T)-2=4M$, the minus equation $P_t(T)+2=4M$. For each fixed $t\ge2$ in the plus case the polynomial has two distinct cyclotomic roots, namely $2$ and $2\cos(2\pi/t)$. For fixed $t\ge3$ in the minus case use $2\cos(\pi/t)$ and $2\cos(3\pi/t)$. In a fixed cyclotomic field containing all the roots, the two corresponding factors $T-r_i$ are $S\cup\{2\}$-units (at the places above these primes): they are integral and their monic product is a unit away from these places. Their fixed nonzero difference permits only finitely many $T$, by the $S$-unit equation. This leaves $t=1$ in the plus case and $t=1,2$ in the minus case. In the latter, $t=2$ implies $T^2=4M$; conversely if $M$ is a square, $\sqrt M+\sqrt{M-1}$ is already a totally positive norm-one unit, so $t$ is even.

For fixed $\operatorname{sf}(M)$ and $K$, the field $E$, hence $\varepsilon$, is fixed. Once $t$ is determined by the sign and by whether $M$ is a square, each sign gives at most one $M$. A collision across signs either gives $M_--M_+=1$ if the shared input kernel is not $1$, or $M_-=(2M_++1)^2$ otherwise. Both permit only finitely many solutions, since $S\cup\{2\}$-smooth integers of difference $1$ satisfy a fixed $S$-unit equation.

## 3. A counting consequence for arbitrary fixed shifts

For any fixed nonzero $c$, a given $K$ occurs as $\operatorname{sf}(M+c)$ for $O_{S,c}(1)$ smooth $M$, independently of $K$. Indeed, in the field from Section 1 the equation $\eta/(2b)+\bar\eta/(2b)=1$ has both terms supported only on primes above $S\cup\{p:p\mid 2b\}$. The rank of this unit group is bounded uniformly in the field, which has degree at most two. The uniform $S$-unit bound gives the result, since the norm recovers $M$. In particular only $O_{S,c}(Y)$ smooth inputs can give a kernel at most $Y$.

## References and scope

- E. M. Matveev, [An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers. II](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=314&wshow=paper), Izv. Math. 64 (2000), 1217–1269, Corollary 2.3.
- Y. Bilu, G. Hanrot, P. M. Voutier, [Existence of primitive divisors of Lucas and Lehmer numbers](https://oskar-bordeaux.fr/handle/20.500.12278/166397), J. Reine Angew. Math. 539 (2001), 75–122.
- J.-H. Evertse, H. P. Schlickewei, W. M. Schmidt, [Linear equations in variables which lie in a multiplicative group](https://annals.math.princeton.edu/2002/155-3/p04), Ann. Math. 155 (2002), 807–836.
- Y. Bugeaud, [Fundamental systems of S-units with small height and their applications to Diophantine equations](https://publi.math.unideb.hu/paper/588/download/10_5486_PMD_2000_2290.pdf), Publ. Math. Debrecen 56 (2000), 279–292, for related use of low-height $S$-unit bases.
- Le Mao-Hua, *On Mersenne numbers*, J. Jishou Univ. Natur. Sci. Ed. 20(1) (1999), 17–19, MR1719617, obtains a bound of comparable order for $2^p-1$ at prime exponents $p\ge11$. This note makes no priority claim.
