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

## Finite menus of rational targets

The short-gap argument also allows the target to vary from row to row and prime to prime within a finite multiplicative menu. Let \(C\subset\mathbb Q^\times\) be finite; in reduced form each label has numerator and denominator of absolute value at most \(Y\ge2\). Put
\[
 R=|C/C|,\qquad
 U=|\{(c_2/c_1,c_3/c_2):c_1,c_2,c_3\in C\}|,
 \qquad D=C_0\left(1+\frac{\log(2Y)}{\log\log(3Y)}\right)
\]
with a sufficiently large absolute \(C_0\) (round \(D\) up to an integer). For each of \(M\) selected primes \(P<p\le2P\), choose a nonzero scale \(u_p\in\mathbb Q_p\). Count \(1\le n<p\) in a common interval of length \(L\le P\) for which
\(n!\equiv u_p c\pmod{p^e}\) for at least one label \(c\in C\) with \(u_pc\) a \(p\)-adic unit. Fix one witnessing label at every hit. For \(D\le H\le P\), the total count \(I\) satisfies
\[
 I\ll M(1+R D^2)+ML/H+
             \frac{U H^4\log(2H)}{e\log P}. \tag{2}
\]
If one also prescribes \(H_n=\sum_{j\le n}1/j\equiv b_p\pmod{p^e}\) at every hit for each prime (as in the [stationary fibre calculation](factorial-stationary-congruences.md)), then
\[
 I_{\mathrm{stat}}\ll M(1+R D^2)+ML/H+
             \frac{R H^3\log(2H)}{e\log P}. \tag{3}
\]
When the balancing values \(H\asymp(eML/U)^{1/5}\) and \(H\asymp(eML/R)^{1/4}\) lie in the allowed range, the main terms are respectively
\((ML)^{4/5}(U/e)^{1/5}\) and \((ML)^{3/4}(R/e)^{1/4}\). For a menu of \(m\) successive powers of a fixed rational number the menu factors are at most \(O(m^{2/5})\) and \(O(m^{1/4})\), because \(R\le 2m-1\) and \(U\le R^2\).

For the proof, two hits with gap \(h\) and labels \(c,c'\) impose \(P_h(n)=c'/c\pmod{p^e}\). Write this ratio in reduced form \(b/q\), with \(q>0\). Its height is at most \(Y^2\), and both \(b,q\) are units at the prime of an authentic hit. For each \(h<D\) the degree of \(qP_h-b\) bounds the number of preceding hit indices for the ratio by \(h\); summed over all such gaps and ratios this costs \(O(R D^2)\) per prime.

For \(h\ge D\), \(qP_h-b\) has one simple root in each disk of radius \(1/4\) centred at \(-1,\ldots,-h\). On each disk boundary, every factor has modulus at least \(1/4\), and at least \(h/2-O(1)\) factors have modulus \(\gg h\). Thus \(|P_h(z)|>Y^2\) there when \(C_0\) is large, and Rouché gives the assertion. In a consecutive triple with gaps \(h,l\ge D\), the root disks for the first transfer polynomial and the translated second are disjoint. Hence their resultant is nonzero. For \(h+l\le H\) its logarithmic size is \(O(hl\log(2H))\): the root-distance factor has this bound, and the leading coefficients cost \(O((h+l)\log(2Y))\), absorbed using \(\log(2Y)\ll D\log(2D)\). Normalize the leading coefficients over \(\mathbb Z_p\) and apply the evaluation argument from (1) to charge \(e\) in the resultant valuation per preceding residue. Summing over the \(U\) ordered ratio pairs gives the last term of (2). Long triples are counted as before by their total span; each consecutive gap below \(D\) occurs in at most two consecutive triples. This gives the other terms of (2).

For (3), the additional harmonic equality gives \(P_h'(n)=0\pmod{p^e}\). At \(h\ge D\), the transfer polynomial has nonzero discriminant by separability above, of logarithmic size \(O(h^2\log(2H))\), including its leading coefficient. A charged root costs \(e\) in its valuation, by evaluation against the derivative. Sum over \(R\) ratios and \(h\le H\), and account for short and long consecutive pairs as before. These estimates still allow isolated prime-square witnesses; the freedom to choose labels at each row does not turn a joint incidence bound into an exclusion of singletons.

## Excluding prime sets sparse on the logarithmic height scale

Let \(\mathcal P\) be a fixed set of primes and \(f\in\mathbb Z[X]\) a fixed nonzero polynomial. Only **unit hits** are counted: \(p\mid n!+f(n)\) and \(p\nmid f(n)\). If
\[
 M(T)=\#\{p\in\mathcal P:\log p\le T\}\ll T^s,\qquad 0\le s<1,
\]
then the number of rows \(N<n\le2N\) with a hit from \(\mathcal P\), with no prime-size cutoff, is
\[
 O_{f,\mathcal P,s}\!\left(N^{(2+s)/3}(\log N)^s\right)=o(N).
\]
The global \(o(N)\) conclusion also holds if either
\[
 M(T)=o\!\left(\frac{T}{(\log(2T))^2}\right)
 \qquad\text{or}\qquad
 \sum_{p\in\mathcal P,\ p\ge3}\frac{\log\log p}{\log p}<\infty .
\]
For instance the entire class of Fermat primes is excluded as a divisor of \(n!+1\) on density-one rows. For a larger class with \(M(T)\ll T^s\), \(s\ge1\), one can still exclude every unit hit from \(p\le\exp(N^\beta)\) on density-one rows, for any fixed \(\beta<1/(3s)\). This applies to primes with \(p-1\) supported on an alphabet of \(s\) fixed primes, by counting their exponent vectors.

Here are two elementary gap bounds yielding these statements without the triple resultant. At every unit hit \(p>n\). A consecutive pair \(n,n+h\) in \((N,2N]\) imposes
\[
 p\mid f(n)P_h(n)-f(n+h),\qquad P_h(X)=\prod_{i=1}^h(X+i).
\]
For large \(N\), this transfer value is nonzero: \(|f(n+h)/f(n)|=O_f(1)\) uniformly in the interval, whereas \(P_h(n)>N\). Its logarithmic size is \(O_f(h\log N)\). Thus for a prime with \(\log p\ge T\), consecutive hits are spaced by \(\gg_f T/\log N\), giving \(O_f(1+N\log N/T)\) hits per prime.

Independently, for a fixed prime, the polynomial \(f(X)P_h(X)-f(X+h)\) has degree \(h+\deg f\) and fixed leading coefficient, a unit for the large primes under consideration. Thus for each small gap \(h\le H\) there are at most \(h+\deg f\) preceding hits (distinct as residues modulo \(p\)). The other gaps contribute \(O(1+N/H)\), giving the familiar bound \(O_f(N^{2/3})\) on taking \(H\asymp N^{1/3}\). This immediately gives the bounded-cutoff claim and works regardless of how large \(p\) is.

For the power-growth global claim, use this last bound for \(\log p\le T_0=N^{1/3}\log N\), contributing \(O_f(N^{2/3}T_0^s)\). Above \(T_0\), split into dyadic logarithmic shells and use spacing. The sum of the terms \(N\log N\,T^{s-1}\) over these shells is \(O_s(N\log N\,T_0^{s-1})\). The constant-one contribution from spacing, summed over all primes under consideration, is \(O((N\log N)^s)\) since \(\log|n!+f(n)|\ll_f N\log N\). These terms give the displayed estimate.

For the first endpoint condition, split at \(T_0=N^\eta\) with any fixed \(0<\eta<1/3\). The low prime count times the pointwise fibre bound is \(o(N)\). Above \(T_0\) the constant-one contribution is \(o(N)\), while each dyadic shell gives \(o(N/\log N)\) in the spacing term, since \(\log T\gg_\eta\log N\). There are \(O(\log N)\) shells. For the summability condition use the same split: below \(T_0\) the number of primes with \(p>N\) is \(O(T_0)\) by summability and monotonicity of \(u\mapsto(\log u)/u\) for large \(u\). Above \(T_0\), for actual prime factors we have
\[
 1+N\log N/\log p \ll_{f,\eta}
                      N\,\frac{\log\log p}{\log p},
\]
using both \(\log p\ll_f N\log N\) and \(\log\log p\gg_\eta\log N\). Sum the convergent-series tail to get \(o(N)\). The result excludes the specified classes, not the full set of potential square divisors.
