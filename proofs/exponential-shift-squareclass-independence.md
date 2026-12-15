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

## Growing shift menus and general power classes

Fix $A\ge2$ and an integer $\ell\ge2$. Let $I$ be an interval of $B$ consecutive exponent rows in $[X,2X)$, and take the positive shifts $r+1,\ldots,2r$. For a sufficiently small constant $\delta_{A,\ell}>0$, the condition
$$
 r B\bigl(B+\log(2r)\bigr)\le\delta_{A,\ell} X
$$
guarantees that these $rB$ normalized values are independent in $\mathbb Q^\times/(\mathbb Q^\times)^\ell$, meaning that the map from $(\mathbb Z/\ell)^{rB}$ is injective. In particular one may take $B=\lfloor\log X\rfloor$ and $r=\lfloor\delta X/(\log X)^2\rfloor$, or use $B=1$ and $r=\lfloor\delta X/\log X\rfloor$, with $\delta>0$ small. Both give on the order of $X/\log X$ independent labels.

For the proof, take a nonzero relation with active exponents $1\le a_i<\ell$, and write
$$
 P(z)=\prod_i(1+c_i A^{-n_i}z)^{a_i},\qquad F(z)=P(z)^{1/\ell},
 \qquad H=\deg P=\sum_i a_i .
$$
Let $m,M$ be the first and last active rows. The positive rational $F(1)$ would have denominator dividing $A^{M\lceil H/\ell\rceil}$. The Taylor sums through degree $d\ge\lceil H/\ell\rceil$ clear with denominator $\ell^{2d}A^{Md}$: the denominator of $\binom{a_i/\ell}{j}$ divides $\ell^{2j}$. Away from primes dividing $\ell$ this follows by $p$-adic integrality of binomial coefficients at $p$-adic integers; at primes dividing $\ell$ the additional factorial denominator has valuation at most $j$.

On the Cauchy circle of radius $A^m/(4r)$ the sum of the factor magnitudes $|c_i z/A^{n_i}|$ is $O_A(r)$ by geometric decay across rows. Thus for each $d$ between $\lceil H/\ell\rceil$ and $H+\ell$, the tail at one after clearing denominators is bounded by
$$
 \exp\bigl((d(M-m)-m)\log A+O_{A,\ell}((d+1)\log(2r)+r)\bigr).
$$
Here $d=O_\ell(rB)$ and $M-m<B$, so the displayed hypothesis makes this less than one. All these rational truncations equal $F(1)$. The Taylor polynomial through $\lceil H/\ell\rceil$, raised to the $\ell$-th power, therefore agrees with $P$ through degree $H+\ell$ and has degree at most $H+\ell$. It would be identical to $P$. But the linear factors are distinct: the ratio of any two shifts is strictly between $1/2$ and $2$, so it cannot be a nontrivial power of $A$; at the same row the labels are distinct. Each root has multiplicity $a_i$ not divisible by $\ell$, a contradiction.

For the matching, deleting $D$ prime coordinates reduces the number of distinct images of the exponent vectors on any $k$ labels by at most a factor $\ell^D$. Their remaining support therefore uses at least $k-D$ distinct coordinates. This argument works even if $\ell$ is composite. Delete the primes through $bX$, including the primes of $A$ so normalization no longer changes a retained coordinate. Hall's theorem with dummy vertices matches all but $\pi(bX)$ labels to actual prime coordinates. For the two choices above, the prime number theorem and a sufficiently small $b>0$ make this loss less than any prescribed positive fraction. A matched prime has valuation not divisible by $\ell$.

For a **fixed** menu, the original short-block proof also works with $\ell$ in place of $2$, if $\lambda<\sqrt{\ell/((\ell-1)r)}$. In the two consecutive truncations take even $q$ just above $\lceil H/\ell\rceil$, up to the fixed threshold needed for coefficient asymptotics. A largest normalized factor at either sign has exponent $a_i/\ell\in(0,1)$. Its leading coefficient contribution has size comparable to $q^{-1-a_i/\ell}$, by the same binomial convolution at its singular point. If both signs occur, the smaller exponent dominates; for equal exponents their contributions at even $q$ have the same sign and positive analytic factors. There are only finitely many possible exponents. This replaces the square-root coefficient estimate and the rest is unchanged.

The spread-out grid likewise works for fixed $\ell$ with a larger constant in $g$. Put the selected binomials in $P$ to exponents $a_i\in\{1,\ldots,\ell-1\}$, truncate its $\ell$-th root from $\lceil H/\ell\rceil$ through $H+\ell$, and use denominator $\ell^{2\lfloor T/e_{\min}\rfloor}B^T$ in the weighted argument. The isolated root then has multiplicity $a_i$ rather than one, still not divisible by $\ell$. Independence modulo several powers does not guarantee a prime of valuation exactly one: a vector with entries $2$ and $3$ has full additive order modulo every $\ell$ but neither entry equals one.
