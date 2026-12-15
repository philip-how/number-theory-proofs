# An averaged bound for factorial residue fibres

For $e\ge1$, let $F_e(p)$ be the largest number of $n$ in $1\le n<p$ for which $n!$ is the same unit modulo $p^e$. Then
$$
\frac1{\pi(2X)-\pi(X)}
 \sum_{X<p\le2X}F_e(p)
 \ll 1+e^{-1/5}X^{3/5}(\log X)^{1/5},
$$
with an absolute implied constant. The target unit can be chosen independently for each prime. At fixed $e$ this improves on average the elementary pointwise exponent $2/3$ of [Garaev, Luca and Shparlinski, Theorem 12](https://arxiv.org/abs/math/0403422), which also applies to any lift of a fibre modulo $p$. The improvement comes from counting triples across primes, not from a sharper estimate at every prime. It does not exclude singleton prime-square witnesses for shifted factorials.

## Short triples and their resultants

Define $P_h(z)=\prod_{i=1}^h(z+i)$ for $h\ge1$. If the three factorials with indices $n,n+h,n+h+l$ are equal units modulo $p^e$, then
$$
P_h(n)-1\equiv P_l(n+h)-1\equiv0\pmod{p^e}.
$$
The monic polynomials $P_h(z)-1$ and $P_l(z+h)-1$ are irreducible. For example if $P_h-1=AB$ nontrivially over the integers, choose both factors monic. At each of the $h$ integer roots of $P_h$, the integers $A,B$ have product $-1$, so $A+B$ vanishes at all $h$ points. Its degree is less than $h$, and it cannot be identically zero since the factors are monic. Translation proves the second irreducibility. The two polynomials are distinct, either by degree or, when $h=l$, because their $z^{h-1}$ coefficients differ. Their resultant $R_{h,l}$ is therefore nonzero.

With $h+l\le H$, the absolute values of the complex roots of both polynomials are $O(H)$: outside the appropriate disk, every linear factor in the product has modulus greater than one. Hence the product formula for the resultant gives
$$
\log|R_{h,l}|\ll h l\log(H+2).
$$

Suppose $n_1,\ldots,n_v$ are common roots modulo $p^e$, distinct modulo $p$. Put $F=P_h-1,\ G=P_l(\,\cdot+h)-1$. Multiplication by $G$ on the free $\mathbb Z_p$-module $\mathbb Z_p[z]/(F)$ has determinant $R_{h,l}$. Evaluating at the $n_i$ kills its image and gives a surjection onto $(\mathbb Z/p^e)^v$; surjectivity follows from interpolation since all the differences of the roots are units. Thus the cokernel has length at least $ev$, or $v_p(R_{h,l})\ge ev$.

For authentic triples $1\le n<n+h<n+h+l<p$ the starting indices are automatically distinct modulo $p$ if distinct as integers. It follows that the total number of such triples across **all** primes $p>X$, for fixed $h,l$, is at most $\log|R_{h,l}|/(e\log X)$. Summing over $h+l\le H$ gives
$$
\#\{\text{short triples at primes }p>X\}
 \ll \frac{H^4\log(H+2)}{e\log X}. \tag{1}
$$
The count includes arbitrary target units, since equality of the three factorials is the only property used. In particular for every fixed nonzero $c$, all but $o(X)$ of the rows $X<n\le2X$ start no same-prime triple of divisibilities of $n!+c,(n+h)!+c,(n+h+l)!+c$ at span $h+l\le H=o(X^{1/4})$ and at any prime not dividing $c$, with no upper cutoff on that prime. Such a prime must exceed the last index, or could not divide the shifted factorial. The same conclusion holds with divisibility by $p^2$.

## From short triples to fibres

Take any set of $M$ primes in $X<p\le2X$ and select a target unit for each. At each prime sort the hit indices. Apart from the first two, every hit completes one consecutive triple. The sum of the spans of these consecutive triples is at most twice the whole interval length, hence $O(X)$; at most $O(X/H)$ per prime have span greater than $H$. Summing over the selected primes and using (1) gives the number $I$ of all hits:
$$
 I\ll M+MX/H+\frac{H^4\log(H+2)}{e\log X}.
$$
Choose $H$ comparable to $(eMX)^{1/5}$ if this is at most $X$, and $H$ comparable to $X$ otherwise. This yields $I\ll M+(MX)^{4/5}e^{-1/5}$. Select the largest fibre at each prime and use the prime number theorem to get the displayed mean bound. For fixed $e$ it also gives $F_e(p)\le p^{3/5+\eta}$ on density-one primes for every fixed $\eta>0$, by Markov's inequality.

## Polynomially normalized factorials

The same mean bound, with a constant depending on $P$, holds when the fibre at $p$ consists of $1\le n<p$, $p\nmid P(n)$, for which $n!/P(n)$ equals a prescribed unit modulo $p^e$, for any fixed nonzero $P\in\mathbb Z[z]$. In particular this includes the unit hits at $n!+P(n)$.

Equal normalized factorials at two indices with gap $h$ give the transfer polynomial
$$
T_h(z)=P(z)\prod_{i=1}^h(z+i)-P(z+h).
$$
For large $h$, let $J$ be the set of nonnegative integer roots of $P$, and divide $T_h$ by the common monic factor $\prod_{b\in J}(z+h-b)$ of both terms. At an authentic unit hit these cancelled factors are units modulo $p$, since they divide $P(n+h)$. The reduced polynomial is
$$
P(z)\!\!\prod_{\substack{1\le i\le h\\h-i\notin J}}\!\!(z+i)
-P_0(z+h),
\qquad
P_0(z)=P(z)/\prod_{b\in J}(z-b).
$$

Fix a small radius $\delta>0$, less than $1/4$ and less than one third the distance from any noninteger root of $P$ to the integers. For all sufficiently large $h$, every root of this reduced polynomial is in a $\delta$-disk about a remaining integer centre $-i$ or a root of $P$. Indeed, outside the disks, for $|z|\le2h$ each surviving product factor has modulus at least $\delta$, and at least $h/2-O_P(1)$ factors have modulus at least $h/4$. Also $P(z)$ is bounded away from zero, whereas $P_0(z+h)=O_P(h^{\deg P})$. For $|z|>2h$, every factor has modulus at least $|z|/2$, and the ratio $P_0(z+h)/P(z)$ is bounded for large $h$. Both cases exclude a root.

For sufficiently large $h,l$, the disks of the reduced $T_h(z)$ and reduced $T_l(z+h)$ are disjoint. Their integer centres are on opposite sides of $-h$. The fixed roots of $P$ are separated from all the shifted centres for large $h$. A shifted root $b-h$ of $P$ is separated from the remaining integer centres: noninteger $b$ by the choice of radius, negative integer $b$ by lying strictly to the left, and nonnegative integer $b$ because that centre was cancelled. Thus the two reduced transfer polynomials have nonzero resultant, with log size $O_P((h+1)(l+1)\log(H+2))$ for $h+l\le H$, by the same root bound and product formula as before. Their leading coefficients are $p$-units for all sufficiently large $p$, so the same resultant valuation argument works after making the first polynomial monic over $\mathbb Z_p$.

Any gap below the fixed threshold for this argument costs $O_P(1)$ consecutive pairs per prime by its bounded-degree transfer polynomial modulo $p$. Each such pair can appear in only two of the consecutive triples. The other short triples are bounded by (1), now with a $P$-dependent constant. This proves the asserted polynomially normalized mean bound.
