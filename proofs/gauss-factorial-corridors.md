# Third, quarter, and sixth corridors for prime factors of shifted factorials

*AI-assisted proof note. These are unconditional exclusions for specified corridors of actual prime divisors. They are not a squarefreeness theorem for a fixed shift.*

## Result

Fix a nonzero integer $c$. Let $d\in\{3,4,6\}$, $p\equiv1\pmod d$ prime, and $t=(p-1)/d$. For $X\ge 30$ and $0\le H\le X/10$, the number of pairs $(n,p)$ with $X\le p\le2X$, $p\mid n!+c$, and either $|n-t|\le H$ or $|n-(p-1-t)|\le H$ is
$$
 O_c\left(\sqrt X(H+1)\left[1+\frac{H\log(2+H)}{\log X}\right]\right).
 \tag{1}
$$
The conclusion holds for finitely many fixed shifts simultaneously. The third and quarter estimates recover the counting argument in the [earlier cubic and quartic note](factorial-cubic-quartic-prime-corridors.md), whose small-offset counts were further sharpened [here](factorial-cubic-quartic-octic-singleton-counts.md). The extension here is to sixths and their reflections, with additional joint and lift statements. More generally, if the signed displacement $h$ lies in a prescribed set $\mathcal{H}$, use the bound
$$
 O_c\left(\sqrt X\sum_{\substack{h\in\mathcal H\\|h|\le H}}
 \left[1+\frac{(|h|+1)\log(2+|h|)}{\log X}\right]\right).
 \tag{2}
$$

In particular, outside $O_{c,B}(Y/(\log Y)^{2B})$ integers $n\le Y$, there is no such prime divisor, and therefore no prime-square divisor, with absolute displacement at most $n^{1/4}/(\log n)^B$ for any fixed $B>0$ (ignore $n<3$). This is a relative-density-one exclusion among prime $n$ too if $B>1/2$. All six displayed centers are covered subject to their indicated congruence on $p$. The counting argument does not bound the complement of these corridors.

As a sparse example, for signed perfect $j$th-power displacements with fixed $j\ge2$, (2) gives $O_{c,j}(\sqrt X[1+H^{1/j}+H^{1+1/j}\log(2+H)/\log X])$. This allows width $n^{j/(2(j+1))}/(\log n)^B$, on density-one integer rows for $B>0$ and on relative-density-one prime rows for $B>j/(j+1)$.

## Center identities

Throughout write $F_s=s!\bmod p$. Wilson reflection gives $F_jF_{p-1-j}=(-1)^{j+1}$.

- **Thirds.** For $p\equiv1\pmod3$, put $m=(p-1)/3$. Jacobi's congruence gives $\binom{2m}{m}\equiv-L$ where $4p=L^2+27M^2$, $L\equiv1\pmod3$. Since $m$ is even, $F_{2m}F_m=-1$, hence $L F_m^3=1$.
- **Quarters.** For $p\equiv1\pmod4$ put $q=(p-1)/4$; Gauss's congruence gives $\binom{2q}{q}\equiv2a$ with $p=a^2+b^2$, $a\equiv1\pmod4$. Now $F_{2q}^2=-1$, so $4a^2 F_q^4=-1$.
- **Sixths.** For $p=6k+1$, write $(2k)!=2^k k!\prod_{j=1}^k(2j-1)$. Modulo $p$, $2j-1=-2(3k+1-j)$; hence $F_{2k}^{\,2}=(-4)^k F_kF_{3k}$. Raising to the sixth power, using $4^{6k}=1$ and $F_{3k}^2=(-1)^{k+1}$, yields $L^4 F_k^6=(-1)^{k+1}$ by the thirds identity.

The classical binomial identities and the exact-central Gauss factorial examples are in [Cosgrave and Dilcher, *An Introduction to Gauss Factorials*, §6](https://johnbcosgrave.com/media/files/02-introduction-gauss-factorials-cosgrave-dilcher.pdf), and the binomial statements also appear as Theorems 1 and 4 of [their Acta Arithmetica paper](https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf).

## Proof of the corridor bound

Write $j=t+h$. The reflected branch is $n=p-1-j$; the unreflected branch is $n=j$. A hit gives $F_j\equiv r/s$ for one of finitely many nonzero rational values: the unreflected value is $-c$, and the reflected value is $(-1)^n/c$ by Wilson. Primes dividing $c$ can be ignored (no hit since $0\le n<p$ here). The offset relation is $F_{t+h}\equiv(u_h/v_h)F_t$ with
$$
 \frac{u_h}{v_h}=
 \begin{cases}
 \prod_{i=1}^h (di-1)/d,& h\ge0,\\
 \prod_{i=0}^{-h-1} d/(-di-1),& h<0.
 \end{cases}
$$
Use the products as written for numerator and denominator; all factors are units modulo $p$ because $|h|\le X/10$ and $d\le6$. Their logarithmic heights are $O((|h|+1)\log(2+|h|))$. Thus $F_t\equiv r v_h/(s u_h)$.

Each center identity now gives a nonconstant integer marker in a coordinate $z$ of size $O(\sqrt X)$, which must be divisible by $p$. Concretely these are
$$
 L(r v_h)^3-(s u_h)^3,\quad
 4a^2(r v_h)^4+(s u_h)^4,\quad
 L^4(r v_h)^6-(-1)^{k+1}(s u_h)^6.
$$
For the sixths, treat the two possible values of the sign as separate labels. For each fixed offset and label, there are $O(\sqrt X)$ possible coordinates. A nonzero marker has logarithmic absolute value $O_c(\log X+(|h|+1)\log(2+|h|))$, so its number of distinct prime divisors in $[X,2X]$ is at most this bound divided by $\log X$. A zero marker fixes one of at most four integer coordinates, since its leading coefficient is nonzero. Each fixed coordinate allows at most $O(\sqrt X)$ complementary coordinates in the positive definite norm formula, and therefore at most that many primes. Finally every prime and signed offset determine $n$ once the branch is fixed. This proves (1) and (2).

For the density statements, $n\asymp p$ uniformly within the corridors, so take the claimed width with $n$ replaced by a constant multiple of the dyadic prime scale, and sum the resulting dyadic estimates. For the sparse example, sum the weights in (2) over signed $j$th powers. The prime-row conclusions divide the exceptional count by $\pi(Y)\asymp Y/\log Y$.

## A narrow direct restriction at the third

For the unreflected third $n=m+h$, $m=(p-1)/3$ and fixed $c\ne0$, the markers also give pointwise exclusions, rather than just density estimates.

- If $1\le h\le (1/3-\varepsilon)\log p/\log\log p$, the contact is impossible for sufficiently large $p$ (for fixed $\varepsilon>0$). Indeed put $U_h=\prod_{j=1}^h(3j-1)$. The marker is $-L c^3 3^{3h}-U_h^3$. Its absolute value is $o(p)$, since the first term is $p^{1/2+o(1)}$ and the second is at most $p^{1-3\varepsilon+o(1)}$. It cannot be zero by reduction modulo $3$.
- If $h=-b$ with $1\le b\le(1/6-\varepsilon)\log p/\log\log p$, put $V_b=\prod_{j=0}^{b-1}(3j+1)$. The analogous marker is $-L c^3 V_b^3-(-3)^{3b}$, again $o(p)$, so a hit forces equality. For $b\ge2$, $V_b$ has a factor $2$, impossible. At $b=1$, equality permits only $c=3$ and $L=1$, using $L\equiv1\pmod3$. This is only a necessary condition for the original factorial congruence.
- At $h=0$, the condition becomes $L=-1/c^3$ for all sufficiently large $p$, which permits only $c=-1$, $L=1$. The corresponding central Gauss factorial special case is classical. In either exceptional slice, $L=1$ restricts $p$ to $4p=1+27M^2$.

## Exact quarters: logarithmically many unreflected hits

For a fixed rational target $F_q=R/S\bmod p$ in lowest terms, with $R S\ne0$, a hit gives $4R^4 a^2+S^4=kp$ for a positive integer $k\le 4R^4+S^4$, by the quarter identity. Substitute $p=a^2+b^2$:
$
 (4R^4-k)a^2-k b^2=-S^4.
$
For $k>4R^4$ the absolute-value equation is positive definite and gives finitely many pairs. For $k<4R^4$, multiply by $4R^4-k$ to obtain a fixed generalized Pell equation $x^2-D b^2=N\ne0$. If $D$ is square, factor the left side over the integers. Otherwise the algebraic integer $x+b\sqrt D$ has fixed nonzero norm, hence its principal ideal divides $(N)$ in the real quadratic field's ring of integers. There are finitely many such ideals; among the generators of each ideal, the units of that real quadratic field form a finite sign choice times powers of a fixed fundamental unit, so only $O_{R,S}(\log X)$ can have both coordinates $O(\sqrt X)$. In the remaining case $k=4R^4$, one has $4R^4 b^2=S^4$, forcing $|R|=1$ and $S$ even, with $|b|=S^2/2$. Thus this Pell bound applies except when the reduced target is a reciprocal of an even integer, in which case the additional single $b^2$ slice may contribute $O(\sqrt X)$ primes. For an unreflected integer target exactly at the quarter this logarithmic bound is weaker than the pointwise no-hit theorem for sufficiently large primes from the [earlier quartic corridor note](factorial-cubic-quartic-prime-corridors.md). The argument here gives a fixed-finite-Pell reduction for any rational center target, in particular after nonzero fixed displacements and reflections.

## A shared prime cannot generally hit both a third and a sixth

Allow fixed nonzero rational targets $\alpha,\beta$ for the factorials at $2k+h$ and $k+g$ for $p=6k+1$, respectively. This includes different integer shifts and Wilson-reflected targets (split their signs as above). Write $R_d(j)=u_j/v_j$ for the offset ratio at denominator $d$. Suppose both contacts occur with $|h|,|g|\le(1/18-\varepsilon)\log p/\log\log p$. For all sufficiently large $p$, this forces $k$ odd and
$
 E=\frac{\alpha^2}{\beta}\frac{R_6(g)}{R_3(h)^2}\in\{-1,1\}
 \quad\text{as a rational identity.}
 \tag{3}
$
Indeed the sixth-center product above gives $(F_{2k}^2/F_k)^6=(-1)^{k+1}$. The numerator and denominator of $E$ have log size at most $(2|h|+|g|)\log(2+\max(|h|,|g|))+O_{\alpha,\beta}(|h|+|g|+1)$. Thus the congruence after taking sixth powers and clearing denominators is an integer equality: the difference has absolute value $o(p)$. Positivity of sixth powers yields (3).

For each fixed pair $\alpha,\beta$, there is at most one possible signed offset pair satisfying (3), uniformly in $p$. In fact put $A=\alpha^2/\beta$ and take $3$- and $2$-adic valuations of the rational identity. Since $v_3(R_d(j))=-j$ for $d=3,6$, and $v_2(R_6(j))=-j$, one obtains
$
 g=2h+v_3(A),\qquad
 2\big(h+v_2(R_3(h))\big)=v_2(A)-v_3(A).
$
The integer function $h+v_2(R_3(h))$ increases strictly on all of $\mathbb Z$: each forward step multiplies $R_3$ by $(3h+2)/3$ and hence increases the function by at least one. If $c$ is the same integer shift at both physical rows and $\gcd(c,6)=1$, the only candidate for any reflection pattern is $h=g=0$. For $|c|>1$, none of the four patterns then has $|A|=1$, so no common prime, even to the first power, can hit both corridors at these smaller widths. This does not address two unrelated primes.

### Reflected pairs with nearly matching offsets

The same rational-height method works even when the absolute offsets are polynomially large, provided the two offsets are close to each other. Let $d\in\{3,4,6\}$, $t=(p-1)/d$, $n=t+h$, and $n'=p-1-(t+g)$ with $|h|,|g|\le H\le p/10$ and both physical rows in $[0,p-1]$. If $p$ divides both $n!+c$ and $n'!+c$, then Wilson gives
$
 \frac{R_d(h)}{R_d(g)}\equiv(-1)^{t+g+1}c^2\pmod p.
$
The product ratio uses only $|h-g|$ factors. A sufficient size condition for this congruence to be an integer equality after clearing denominators is
$
 (1+c^2)\,[d(H+1)+1]^{|h-g|}<p .
$
Under that condition, if $h>g$ the reduced denominator is $d^{h-g}$, so equality to an integer is impossible. For $h<g$, the quotient has numerator $d^{g-h}$, and its denominator is a product of integers $|di-1|$ coprime to $d$. It can be integral only if all of those integers are $1$. For $d\ge3$ this forces $(h,g)=(-1,0)$, making the absolute quotient $d$. Thus the only possible equality with $h\ne g$ is $d=4$, $|c|=2$, $(h,g)=(-1,0)$, and $t$ even (the sign at this offset is $4(-1)^t$). For $h=g$, equality requires $|c|=1$ and $t+g$ odd. Again this rules out shared owners, not isolated owners.

The evidence for these results is the proof above. A finite check up to $p=12{,}000$ verified 2,128 center identities, 53,072 offset transfers, and 655 actual divisibility hits across both branches, offsets from $-12$ to $12$, and shifts $\pm1,\pm2,\pm3$.

## Exact square divisibility in three zero-marker slices

Keep $p=3m+1$ prime, $L$ as above, and let $W=( (p-1)!+1)/p$ and $H_m=\sum_{j=1}^m 1/j\bmod p$. Assume the remaining tame condition $L=1$ and $m!\equiv1\pmod p$. Put $\lambda=W-H_m\bmod p$. Then the following are exact:
$$
 \begin{array}{c|c}
 \text{integer divisible by }p^2 & \text{condition modulo }p\\
 m!-1 & \lambda=1\\
 (m-1)!+3 & \lambda=4\\
 (2m)!+1 & 2\lambda+1=0.
 \end{array}
$$
In particular for $p>9$ at most one of these three square hits can occur at the same prime. The [earlier cubic lift note](factorial-cubic-quartic-octic-singleton-lifts.md#3-split-cubic-and-quartic-exceptional-square-digits) already derives the $m$ and $2m$ tests; this states them together with the backward test at $m-1$.

For the proof, the Evans–Yeung lift (Theorem 5 of [Cosgrave and Dilcher](https://johnbcosgrave.com/media/files/gauss-jacobi-mod-p3-aa-accepted.pdf)) is
$$
 \binom{2m}{m}\equiv-L+p/L\pmod{p^2}.
$$
Reflection of the last $2m$ factors of $(p-1)!$ gives $m!(2m)!\equiv-1+p(W-H_{2m})\equiv-1+p\lambda\bmod p^2$. Thus when $L=1$ we have $(m!)^3\equiv1+p(1-\lambda)$. Since $m!\equiv1\pmod p$, this is equivalent to $m!\equiv1+p(1-\lambda)/3\bmod p^2$. For $(m-1)!+3$ use $-3m=1-p$; for $(2m)!+1$ divide the reflected product by this lift of $m!$. These are equivalences in the displayed slices, not a distribution estimate on $\lambda$. As a finite check, the reflected product and the Evans–Yeung expression agreed for all 330 qualifying primes $7\le p<5000$, and the three tests agreed with direct factorials on the tame slice.

## Fixed sixth offsets for primes \(p\equiv7\bmod12\)

For fixed $h$ and $c$, at the unreflected $n=(p-1)/6+h$ on the subclass $p\equiv7\bmod12$, the cumulative number of primes up to $X$ with $p\mid n!+c$ is $O_{h,c}(\log X)$ apart from these three possible trace families:
$$
 (h,|c|,L)=(0,1,1),\quad (-1,6,1),\qquad
 (h,|c|,|M|)=(-1,2,1).
$$
The trace families are necessary exceptions to this bound, not assertions that they all give hits. A fixed-offset reflected target is handled by the same general rational criterion below (its exceptional constants change).

To prove this, write the requisite center value as the reduced rational number $F_k=R/S\bmod p$, $S>0$. Here $k=(p-1)/6$ is odd, so $(L^2 F_k^3)^2=1$. Thus $A L^2-B=vp$ for $A=|R|^3>0$, $B=\pm S^3$ and one of finitely many integers $v$ depending on the target, since $L^2\le4p$. Substituting $4p=L^2+27M^2$ gives
$$
 (4A-v)L^2-27v M^2=4B .
$$
When $v\notin\{0,4A\}$ this is a nondegenerate quadratic norm problem: same-sign coefficients bound both coordinates, while opposite signs give a fixed nonzero-norm generalized Pell equation and hence $O_{R,S}(\log X)$ possibilities through $X$. At $v=0$ we must have $|R|=1$ and $S$ square, with $|L|=S^{3/2}$ and $L\equiv1\bmod3$. At $v=4A$ we must have $|R|=1$ and $S=3u^2$ for some positive integer $u$, with $|M|=u^3$. For an unreflected hit the target is $-c/R_6(h)$. For $h>0$ its reduced numerator is a multiple of six; for $h\le-2$ it has a factor seven. At $h=0$ or $-1$, substitution into the two degeneracies yields exactly the necessary exceptions displayed above.
