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
