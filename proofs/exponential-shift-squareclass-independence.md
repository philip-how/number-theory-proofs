# Independent squareclasses for exponential shifts

Fix an integer $A\ge2$, a finite menu of $r$ nonzero integer shifts $c_j$, and a constant $0<\lambda<\sqrt{2/r}$. Take
$$
 I=[X,X+\lambda\sqrt X]\cap\mathbb Z
$$
for sufficiently large $X$. Keep one representative of each distinct number $c_j A^{-n}$ occurring for $n\in I$. Then the corresponding positive rationals
$$
1+c_j A^{-n}
$$
are independent in $\mathbb Q^\times/(\mathbb Q^\times)^2$. There are no duplicates for one fixed shift, or for distinct odd shifts with $A=2$.

It follows that for any fixed $\eta>0$ and a suitably small $b>0$, at least a $1-\eta$ fraction of the retained labels can be matched to distinct primes $p>b\sqrt X\log X$ occurring to odd valuation in $A^n+c_j$. In particular this gives a matching for the single shift $2^n+3$ in every sufficiently large block of the stated length. Neither odd valuation nor independence proves that an entire value is squarefree.

## Exact degree truncations

Suppose a nonempty subset of $K$ normalized values has a rational square root. Let $m,M$ be its earliest and latest rows and form the Taylor series at zero
$$
 F(z)=\prod_{(n,j)\ \mathrm{selected}}(1+c_j z/A^n)^{1/2}
$$
with constant term one. Then $F(1)$ is the positive rational square root. Its denominator divides $A^{M\lceil K/2\rceil}$, by taking prime valuations of its square. The degree-$d$ Taylor sum has denominator dividing $4^d A^{Md}$, since $\binom{1/2}{e}$ has denominator dividing $4^e$. This common denominator also clears $F(1)$ for $d\ge\lceil K/2\rceil$.

With $C=\max_j|c_j|$, take the Cauchy circle of radius $A^m/(2C)$. The sum of the absolute magnitudes $|c_j z/A^n|$ on that circle is bounded by a convergent geometric series, uniformly in the subset. Thus the supremum of $|F|$ there is bounded. Cauchy's estimate shows that the tail at $z=1$ after clearing the common denominator is bounded by
$$
 \exp\bigl((d(M-m)-m)\log A+O_{A,c}(d+1)\bigr).
$$
Take the smallest even $q$ with $q-1\ge\lceil K/2\rceil$ and $q\ge q_0$, where $q_0$ is a fixed large constant. At both $d=q-1$ and $d=q$, the leading term is negative and of order $X$, since $d(M-m)\le r\lambda^2 X/2+O_{c,\lambda}(\sqrt X)$. The bound is less than one, so the rational Taylor sums at both degrees equal $F(1)$. Consequently the coefficient at degree $q$ would be zero.

## The intervening coefficient

Scale the variable by the reciprocal of the largest selected magnitude $|c_j|A^{-n}$. The largest magnitude is now one. There is at most one factor of each sign at magnitude one because exact duplicate normalized values were removed. All smaller magnitudes are bounded away from one uniformly: the ratios are in the finite union of geometric sequences $|c_i/c_j|A^k$ for integers $k$. Their sum is also uniformly bounded by a geometric series starting at the earliest row.

After scaling, write the series as $(1\pm z)^{1/2}B(z)$ if one sign attains the largest magnitude, or $(1-z^2)^{1/2}B(z)$ if both do. The remaining product $B$ is uniformly bounded and analytic in a fixed disk of radius greater than one. Moreover $B(1)$ and $B(-1)$ are positive and bounded below uniformly: each remaining real factor at these points is positive, and the sum of its absolute deviations in the logarithm is bounded by the sum of the smaller magnitudes.

For the one-sign case, the coefficient at large even degree $q$ is asymptotic to $\binom{1/2}{q}$ times the positive value of $B$ at the corresponding singular point $\mp1$. To see the uniformity, split the coefficient convolution at $q/2$; on the first part the binomial ratio for offset $j$ equals its limiting sign times $1+O((j+1)/q)$, and the other part is exponentially small by analyticity of $B$. In the two-sign case use the even coefficients of $B$ and the same argument in $z^2$, with positive leading factor $(B(1)+B(-1))/2$. Hence the even coefficient has magnitude $\gg_{A,c}q^{-3/2}$ uniformly once $q_0$ is large enough. This contradicts exact truncation.

The same proof rules out any square relation with $K$ retained labels between rows $m$ and $M$ whenever $(K/2+O_{A,c}(1))(M-m)\le(1-\delta)m$ for fixed $\delta>0$ and all sufficiently large $m$.

## Matching the actual factors

Let $J$ be the set of retained labels. Modulo squares the normalized value differs from the corresponding actual value $A^n+c_j$ only at primes dividing $A$. Deleting all prime coordinates up to $Y$, for $Y\ge A$, therefore leaves rank at least $|J|-\pi(Y)$ in the parity vectors of the actual values. Choose that many independent vectors. Any subset of them needs at least its own cardinality of different prime coordinates, so Hall's theorem assigns distinct primes of odd valuation above $Y$.

The number retained is at least $|I|$, by considering any one fixed shift. With $Y=b\sqrt X\log X$, the prime number theorem gives $\pi(Y)\sim 2b\sqrt X$. Taking $b$ small in terms of $\lambda,\eta$ yields the stated matching fraction.

## A spaced matching across a whole dyadic interval

For each sufficiently large $X$, one can instead take **all multiples of a suitable $g\asymp_{A,c}\sqrt X$** in $[X,2X)$ and retain every distinct label there. Their normalized squareclasses are independent, giving a matching spread across the whole interval. The same proof works on $[X,RX)$ for any fixed $R>1$ if the shifts are all of the same sign.

Write $B=A^g$ and $e=n/g$ on these rows. If a nonempty selection of $K$ labels has square product, put
$$
 P(w)=\prod_{(n,j)\ \mathrm{selected}}(1+c_j w^{e}),\qquad
 H=\deg P=\sum_{\mathrm{selected}} e,\qquad F(w)=\sqrt{P(w)}
$$
with the series branch equal to one at zero. Then $F(1/B)$ is rational of denominator dividing $B^{\lceil H/2\rceil}$. The Taylor sum through the **weighted degree** $T$ in $w$ at $1/B$ has denominator dividing $4^{\lfloor T/e_{\min}\rfloor}B^T$, where $e_{\min}$ is the smallest selected exponent. This clears the proposed rational root for $T\ge\lceil H/2\rceil$.

On the Cauchy circle of radius $(2C)^{-1/e_{\min}}$, all factors of $F$ have modulus at most $\sqrt{3/2}$. For $T\le H+1$ we have $T/e_{\min}=O_R(K+1)$, so the omitted tail after clearing the denominator is $B^{-1}\exp(O_{R,c}(K+1))$. Here $K\le r(RX/g+1)$. Choose the constant in $g\asymp\sqrt X$ large enough that the cleared tail is less than one. The truncations are all equal at $1/B$ for $\lceil H/2\rceil\le T\le H+1$. Subtracting consecutive truncations makes all coefficients of those intervening degrees vanish. If $P_0$ is the truncation of $F$ through $\lceil H/2\rceil$, the polynomial $P-P_0^2$ has degree at most $H+1$ and vanishes through degree $H+1$. It would follow that $P=P_0^2$.

To rule this out, fix a radius of roots of $P$ and choose the largest exponent $e$ among factors at that radius. When some such factor at exponent $e$ has positive coefficient, the root on that circle whose angle is a primitive $2e$-th root of unity belongs to it but to no lower exponent. If the coefficient is negative, use instead a primitive $e$-th root of unity. The only possible collision from a positive factor at a lower exponent would be exponent $e/2$, excluded by $e_{\max}<2e_{\min}$ on the dyadic interval (or by all coefficients having the same sign). Equal exponent and equal sign at a given radius would mean equal labels. Thus $P$ has a simple root, a contradiction.

As in the short-block result, deleting all coordinates up to a sufficiently small constant times $\sqrt X\log X$ retains a matching for any prescribed fraction strictly less than one of the selected grid rows and labels.

## A growing menu and arbitrary fixed power classes

Fix $A\ge2$ and an integer $\ell\ge2$. For some sufficiently small constant $\delta>0$ depending on $A,\ell$, set
$$
 r=\left\lfloor\frac{\delta X}{(\log X)^2}\right\rfloor,\qquad
 I=[X,X+\log X]\cap\mathbb Z,\qquad c\in\{r+1,\ldots,2r\}.
$$
The roughly $\delta X/\log X$ normalized values $1+c A^{-n}$ are independent in $\mathbb Q^\times/(\mathbb Q^\times)^\ell$ in the sense that the map from their exponent vectors in $(\mathbb Z/\ell)^{r|I|}$ is injective. They can consequently be matched, except for any prescribed positive fraction of the labels, to distinct primes $p>bX$ whose valuation in the corresponding $A^n+c$ is not divisible by $\ell$, for a sufficiently small $b>0$. This uses growing shifts and does not assert a fixed-translate squarefree subsequence.

Suppose otherwise and let $a_i\in\{1,\ldots,\ell-1\}$ be the nonzero exponents of a relation, with $K$ active labels, and $s_i=a_i/\ell$. Write $m,M$ for the first and last active rows and $T=\sum s_i$. Consider
$$
F(z)=\prod_i (1+c_i z/A^{n_i})^{s_i}.
$$
The proposed rational $\ell$-th root $F(1)$ has denominator dividing $A^{M\lceil T\rceil}$. The Taylor sum through degree $d$ clears with denominator $\ell^{2d}A^{Md}$: the denominator of $\binom{a/\ell}{j}$ divides $\ell^{2j}$. For primes not dividing $\ell$, this is $p$-adic integrality of the binomial coefficient at a $p$-adic integer; for $p\mid\ell$, the additional factorial denominator has valuation at most $j$. On the Cauchy circle of radius $A^m/(4r)$, the sum of the factor magnitudes $|c_i z/A^{n_i}|$ is $O_A(r)$ by the geometric decay across rows. Therefore for $d\ge\lceil T\rceil$ the tail at $1$ after clearing denominators is at most
$$
 \exp\bigl((d(M-m)-m)\log A+O_{A,\ell}((d+1)\log(2r)+r)\bigr). \tag{1}
$$

We next find a nonzero coefficient at an integer degree $q$ bounded by $O_{A,\ell}(K+r\log(2r))$. Scale and reverse the variable so that the series is $G(w)=\prod_i(1-t_i w)^{s_i}$, where $t_i$ is $c_i A^{-n_i}$ divided by its maximum. This maximum occurs uniquely at the first active row and its largest selected shift, since $2r/A<r+1$. Index it by $i=1$, so $t_1=1$. Put $B_1=\prod_{i>1}(1-t_i)^{s_i}$. The following estimates are uniform in the selection:
$$
 \sum_i t_i\ll_A r,\qquad
 S=\sum_{i>1}\frac{t_i}{1-t_i}\ll_A r\log(2r),\qquad
 B_1\ge e^{-S},\qquad 1-t_i\gg_A r^{-1}\ (i>1).
$$
Indeed in the first row the deficits from the maximum have distinct integral numerators and denominator at most $2r$. In the next row they have denominator at most $2Ar$, again with distinct positive integral numerators. Both reciprocal deficit sums are bounded by harmonic sums. From the third row onward the ratios are bounded away from one and have geometric total.

Choose $q\ge\lceil T\rceil+2$ and $q\ge C_{A,\ell}r\log(2r)$ with the constant sufficiently large. Deforming the coefficient integral to the cut $[1,\infty)$ expresses the coefficient, up to a fixed sign, as $\pi^{-1}\int_1^\infty\operatorname{Im} G(x+i0)x^{-q-1}\,dx$. The outer circle tends to zero because $G(w)=O(|w|^T)$ at infinity and $q>T$. On the first cut segment, before the next root radius, the imaginary part has constant sign. The portion $x=1+u$, $0\le u\le1/q$, contributes in absolute value $\gg_\ell B_1 q^{-1-s_1}$. Indeed the first factor gives $\sin(\pi s_1)u^{s_1}$, and for the other factors the product differs from $B_1$ by at most a constant factor there because $S u=O(1)$ and every $u t_i/(1-t_i)$ is small.

All subsequent cut portions below $2$ start at $u\gg_A1/r$. On these portions
$$
 |G(1+u)|\le B_1 u^{s_1}e^{S u},
 \qquad (1+u)^{-q-1}\le e^{-q u/2}.
$$
With $q\ge4S$, their total absolute contribution is at most $O_\ell(B_1 q^{-1-s_1}e^{-c_A q/r})$. For $x\ge2$, the bound $|G(x+i0)|\le (x/2)^T e^{O_A(r)}$ follows from $|1-t_i x|\le (x/2)(1+2t_i)$. This tail is $O(2^{-q}e^{O_A(r)}/(q-T))$, negligible relative to the first contribution by $B_1\ge e^{-S}$ and the choice of $q$. Thus the coefficient at degree $q$ is nonzero.

Choose the smallest integer meeting the two lower bounds on $q$. Since $K\le r(1+\log X)$, we have $q=O_{A,\ell}(\delta X/\log X)$, and the exponent in (1) at $d=q-1,q$ is negative of order $X$ after selecting a sufficiently small $\delta$. Both truncations would then equal the proposed rational root, contradicting the nonzero coefficient.

For the matching, deleting $D$ prime coordinates reduces the number of distinct images of the exponent vectors on any $k$ labels by at most a factor $\ell^D$. Their remaining support therefore uses at least $k-D$ distinct prime coordinates. This argument works even if $\ell$ is composite. Delete the primes through $bX$, including the primes of $A$ so that normalization no longer changes any retained coordinate. Hall's theorem with dummy vertices matches all but $\pi(bX)$ labels to actual prime coordinates. The prime number theorem and small enough $b$ give the claimed fraction.

The same fixed-$\ell$ independence and matching hold on the spread-out grid above for fixed labels, with the constant in $g$ allowed to depend on $\ell$. In that proof put the selected binomials in $P$ to exponents $a_i\in\{1,\ldots,\ell-1\}$, truncate its $\ell$-th root from $\lceil H/\ell\rceil$ through $H+\ell$, and use denominator $\ell^{2\lfloor T/e_{\min}\rfloor}B^T$. The argument now makes $P$ an $\ell$-th power polynomial, whereas the isolated root has multiplicity $a_i$ not divisible by $\ell$. Independence modulo several powers does not guarantee a prime of valuation exactly one: for example, a vector with entries $2$ and $3$ has full additive order modulo every $\ell$ but neither entry equals one.
