# Common-row growing Farey prime-free bands by CRT

*AI-assisted proof note for Erdős #1102. The arithmetic is an ordinary CRT prime-gap construction, independent of factorial divisibility.*

This elementary unconditional construction gives simultaneous physical-row exclusions, not selected-prime exclusions. It excludes the prime entirely in a new collection of growing rational bands; it does not address primes between those bands.

Let integers $R\ge2,D\ge2,M\ge1$ be given, let $Y=RD+M$, and put $L=\operatorname{lcm}(1,\ldots,Y)$. There is a reduced or unreduced CRT class (primality of the row is not needed) of modulus with logarithm
$$
 O\bigl(RD+M+(1+M/R)^2\log(2+RD+M)\bigr)
$$
such that every sufficiently large positive $n$ in the class has **no prime** $p>n$ satisfying
$$
 |bn-ap|\le M,\qquad 1\le a<b\le D,\quad (a,b)=1.
$$
In particular all such bands are genuinely free of prime-square owners for every fixed shift. The statements hold independently of the factorial arithmetic.

Prescribe $n\equiv R\pmod{L^2}$. Suppose $ap=bn+k$ with $|k|\le M$ and the indicated coprime positive $a,b$. Since $a\mid L$, both $n-R$ and $(n-R)/a$ are multiples of $L$. Write
$$
 p=b(n-R)/a+z,\qquad z=(Rb+k)/a\in\mathbb Z,\quad |z|\le Y.
$$
If $z=0$, this is a nontrivial product for large $n$; if $|z|>1$, select a prime divisor of $|z|$, necessarily at most $Y$ and dividing $L$. It divides $p$, but is smaller than $p>n$ for sufficiently large $n$. Thus the only remaining prime candidates have $z=\pm1$. They require $k=\pm a-Rb$. Because $a<b$, their presence with $|k|\le M$ implies $(R-1)b<M$ (strict or harmless endpoint equality), hence $b\le M/(R-1)$. There are at most $O((1+M/R)^2)$ such pairs $(a,b)$ and signs. For each choose a distinct fresh prime $\lambda>Y$ of size at most a fixed power of $2+RD+M$. This is possible by the ordinary prime number theorem, as the number required is at most $O(Y^2)$. Prescribe
$$
 n\equiv R\mp a b^{-1}\pmod\lambda
$$
for the candidate $p=b(n-R)/a\pm1$. Since $\lambda>Y\ge a,b$, the inverse exists and the condition forces $\lambda\mid p$; again $p>n$ eventually exceeds all these primes. These congruences are independent of each other and of the original one because all primes are fresh. The log modulus cost for the original condition is $2\psi(Y)=O(Y)$, and for the fresh conditions the displayed $O((1+M/R)^2\log(2+Y))$.

For a dyadic parameter $X$, choose
$$
 D=\lfloor d\sqrt{\log X}\rfloor,\quad
 R=\lfloor r\sqrt{\log X}\rfloor,\quad
 M=\left\lfloor h\,\frac{\log X}{\sqrt{\log\log X}}\right\rfloor
$$
with small fixed positive $d,r$ and sufficiently smaller $h$ (e.g. choose $r,d$ first to control $RD$ and then $h$ relative to $r$). The above absolute constant bound puts the CRT modulus at most $\sqrt X$. Its one class therefore meets $[X,2X]$ in $\gg\sqrt X$ rows, all large enough for the fresh primes to be proper divisors. Every rational slope $a/b$ of denominator $b\le D$ has its radius-$M/b$ row band clean at all these same physical rows; in particular at $b\asymp D$ the row radius is $\gg\sqrt{\log X}/\sqrt{\log\log X}$. The denominator count $D\asymp\sqrt{\log X}$ exceeds the previous density-one unrestricted-prime denominator threshold $o(\sqrt{\log X/\log\log X})$ in the rational-anchor count, but here rows are specially selected and widths are only polylogarithmic.

At each of these actual rows $n$, there are $\gg DM$ distinct integer positions $p\in[1.2n,1.5n]$ which belong to the cleared bands. Indeed consider reduced $a,b$ with $D/2\le b\le D$ and $3/4\le a/b\le4/5$ (any fixed compact interval strictly inside $(2/3,5/6)$ works). The elementary coprime lattice-point count via Möbius inversion is $\gg D^2$. Their centers $bn/a$ lie in a compact subinterval of $[1.2n,1.5n]$ and spacing at least $n/D^2$, because distinct reduced fractions $b/a$ have rational distance at least $1/D^2$. The radius $M/a\asymp M/D$ in the prime coordinate tends to infinity. All these prime-coordinate intervals are disjoint for $n\asymp X$ since $n/D^2\gg M$, and each contains $\gg M/D$ integers. Thus the excluded candidate positions number
$$
 \gg DM\asymp\frac{(\log X)^{3/2}}{\sqrt{\log\log X}}
$$
per common row. They are all **composite** by construction, not merely removed from a selected-prime sample.

For narrower bands one may take $R=2$, $D\asymp\log X$, $M\asymp\sqrt{\log X/\log\log X}$ with sufficiently small constants; the same modulus budget and conclusion hold, though at the largest denominators the row-coordinate width $M/b$ is less than one. Alternatively take $R=M+1$: then no residual pair exists at all and the modulus cost is $O(DM)$, a simpler but weaker construction.

Comparison: earlier results on fixed polynomial-centered prime gaps obtain larger logarithmic widths around any **fixed finite** menu of centers, and the [rational-anchor density-one result](factorial-growing-rational-anchor-square-count.md) obtains polynomial widths with a smaller permissible growing denominator. The present construction trades density for larger genuinely joint denominator grids, has no selected-prime assumptions, and only addresses sparse rational bands. Still no arbitrary singleton-square exclusion.


## Stronger construction for a bounded or growing ratio range

For linear prime ratios in a bounded interval the previous residual-pair argument can be avoided entirely by bounding the residual *after* division by the denominator. Fix integers $D,H\ge1$ and a real $C>1$. Here write the slope as $\lambda=b/a$ in lowest terms, and require only its denominator $a\le D$, with $1< b/a\le C$ (the numerator may reach $CD$). Set
$$
 R=H+2,\qquad Y=\max\{D,\lceil C(R+H)\rceil\},\qquad
 L=\operatorname{lcm}(1,\ldots,Y),\qquad n\equiv R\pmod{L^2}.
$$
Then for any actual prime $p>n$ in a row-coordinate radius-$H$ band $|n-ap/b|\le H$, write
$$
 p=b(n-R)/a+z,\qquad z=(b/a)R+(p-bn/a).
$$
The first term is a multiple of $L$ since $a\mid L$. The integer $z$ now satisfies $2\lambda\le z\le\lambda(R+H)\le Y$, because $|p-\lambda n|\le\lambda H$. Thus every candidate is composite, with a proper prime divisor of $z$ at most $Y$, provided $n>Y$. This holds uniformly over all the rational slopes in the displayed range, **without residual prime assignments**.

The log CRT modulus is $2\psi(Y)=O(D+CH+C)$; there is no factor $RD$ or $D^2$ in the cost. For any fixed $C>1$, choose $D,H$ sufficiently small positive constant multiples of $\log X$. The modulus is at most $\sqrt X$, hence the class supplies $\gg\sqrt X$ common physical rows in $[X,2X]$. The $\gg_C D^2$ reduced rational slopes with $a\le D$ in any fixed closed subinterval inside $(1,C)$ have centers $\lambda n$ separated by $n/D^2$. Their prime-coordinate widths are at least $H$ and at most $CH$, so the intervals are disjoint for large $X$. Every row therefore has $\gg_C D^2H\asymp_C(\log X)^3$ simultaneous integer candidate prime positions in the cleared bands. All are composite.

There is a second growing-ratio form: choose $H\ge1$ fixed and $D,C$ each sufficiently small positive multiples of $\log X$. The same modulus budget gives $\gg\sqrt X$ rows. At slopes $\lambda\in[C/2,C]$ with $D/2\le a\le D$, coprime lattice counting gives $\gg CD^2$ slopes: for each $a$, the number of eligible $b$ is $(C/2)\varphi(a)+O(2^{\omega(a)})$, and summation gives the stated bound. Their prime-coordinate widths are $\gg CH$, and distinct centers are still separated by $n/D^2\gg CH$. Hence at each row there are $\gg C^2D^2H\asymp(\log X)^4$ distinct composite candidate positions in actual prime range $[Cn/2,Cn]$ (up to the tiny band widths), with $C\asymp\log X$.

The same method permits growing rational polynomial centers: for a positive integer power $k$, $n^k-R^k$ is divisible by $L^2$. A rational center $\lambda n^k$ with denominator $a\mid L$ has the property that $\lambda(n^k-R^k)$ is a multiple of $L$. Any integer $p>Y$ in a window satisfying $2\le p-\lambda(n^k-R^k)\le Y$ is therefore composite. One may screen all polynomial powers and rational coefficients satisfying that small-value window condition on the same rows. More generally replace $T^k$ by any integer polynomial $P_0(T)$ because $P_0(n)-P_0(R)$ is divisible by $L^2$. This is a growing-center construction, unlike the earlier fixed finite menu of polynomial-centered prime gaps.

## General fixed denominator divisibility and limitation of the position count

The square of the lcm is a convenient sufficient condition, not necessary. Let $P=\prod_{q\le Y}q$ be the squarefree prime product, let $A$ be an arbitrary positive integer, and prescribe $n\equiv R\pmod{AP}$. Allow every slope whose reduced denominator $a$ divides $A$. The first term $b(n-R)/a$ is then a multiple of $P$, which suffices for the same proof. In particular every slope $b/A$ (reduced or not) in the indicated ratio range is covered. For $A$ large this gives polynomially many rationally organized candidate positions, with disjoint windows if $n/A$ is larger than the band widths. If $AP\le X^{1-\epsilon}$, the class supplies $\gg X^\epsilon$ rows. With a sufficiently small fixed logarithmic-width constant, $P$ has arbitrarily small positive power height in $X$, and $A$ can grow as a correspondingly larger power.

However, this general-grid position count is simply counting periodic composite residue intervals: writing $n=R+APt$, the prime-coordinate centers $bn/A=bPt+bR/A$ reduce modulo $P$ to the small $z$-interval guaranteed composite. It is not a bound on a positive proportion of the actual prime candidates, nor can it cover all positions in a linear interval. The common-row construction rigorously clears large explicit sparse rational grids, but its integer-position count alone should not be confused with a significant unrestricted prime-square result.


## Explicit optimized logarithmic coefficients

Use the original Farey convention with numerator and denominator $1\le a<b\le D$ and restrict $1<b/a\le C$ for fixed $C>1$. As above take integer row radius $W$, $R=W+2$, $Y=\lceil2C(W+1)\rceil$. It suffices to prescribe
$$
 n\equiv R\pmod{\operatorname{lcm}(1,\ldots,D)\operatorname{lcm}(1,\ldots,Y)}.
$$
The first lcm is divisible by $a$, so $(n-R)/a$ is a multiple of the second. Again $z=\lambda R+p-\lambda n$ is an integer in $[2,Y]$, proving compositeness. By PNT the log modulus is $D+Y+o(D+Y)$. For $D\sim\alpha\log X$, $W\sim\beta\log X$, any $\alpha+2C\beta<1-\gamma$ gives $\gg X^\gamma$ common rows.

For each such row the number of distinct integer positions in all these windows is
$$
 \begin{aligned}
 \sum_{\substack{1\le a<b\le D\\(a,b)=1\\b/a\le C}}(2(b/a)W+O(1))
 &\sim \frac6{\pi^2}WD^2\log C.
 \end{aligned}
$$
Indeed inclusion-exclusion over divisors of $b$ gives the weighted coprime harmonic sum
$$
 \sum_{\substack{b/C\le a<b\\(a,b)=1}} b/a
 =\varphi(b)\log C+O_C(2^{\omega(b)}),
$$
with bounded rounding errors in each divisor harmonic sum. The totient average is $\sum_{b\le D}\varphi(b)\sim3D^2/\pi^2$, and the error sum is $O_C(D\log D)$. Distinct slopes have spacing at least $1/D^2$, so physical centers are separated by $n/D^2\gg CW$ and interval integer-position counts add without overlap. The smallest center exceeds $n$ by at least $n/D$, so the intervals are also entirely above $n$ for all large rows.

Optimizing the coefficient of $(\log X)^3$ under the budget gives limiting choices $\alpha=2(1-\gamma)/3$, $\beta=(1-\gamma)/(6C)$ and coefficient
$$
 \frac{4(1-\gamma)^3\log C}{9\pi^2 C}.
$$
The strict budget lets us achieve arbitrarily close smaller constants, and the expression is maximized at $C=e$.

If instead only the denominator $a$ of the **inverse** slope $b/a$ is bounded by $D$ (the CRT condition does not require $b\le D$), use all reduced $a<b\le Ca$ with $a\le D$. Inclusion-exclusion in the arithmetic sums of $b$ gives
$$
 \sum_{\substack{a<b\le Ca\\(a,b)=1}} b/a
 =\frac{C^2-1}{2}\varphi(a)+O_C(2^{\omega(a)}).
$$
Consequently the position count is asymptotic to $3WD^2(C^2-1)/\pi^2$ and the same limiting budget gives coefficient $2(1-\gamma)^3(C-1/C)/(9\pi^2)$. This extends the former fixed-$C$ Farey denominator statement to a larger slope menu. Allowing $C$ itself to grow proportionally to $\log X$ at fixed integer $W$ gives the $\gg(\log X)^4$ bound above (the elementary dyadic count suffices uniformly). All these coefficients count composite integer positions rather than potential primes surviving a roughness sieve.


## Simultaneous unbounded-height polynomial centers

A particularly simple parameter choice handles all positive integer exponents at once. Require $n\equiv1$ modulo $L_D L_Y$, where $L_T=\operatorname{lcm}(1,\ldots,T)$ and $Y=\lceil3C/2\rceil$. For any $k\ge1$, any reduced $\lambda=b/a\in[4,C]$ with $a\le D$, and any integer
$$
 |p-\lambda n^k|\le\lambda/2,
$$
write $p=\lambda(n^k-1)+z$. The first term is a multiple of $L_Y$ and the integer $z$ lies in $[\lambda/2,3\lambda/2]\subset[2,Y]$, so $p>n>Y$ is composite. The single row congruence works for **every $k\ge1$ simultaneously**, without any exponent-height restriction or additional prime assignment. With $D,C$ growing as small multiples of $\log X$, the modulus cost is still $O(D+C)$, so many physical rows in the dyad have these explicit prime-free rational bands at every power height. This is a congruence construction of sparse composite bands, not a bound on all prime-square owners in any height range.
