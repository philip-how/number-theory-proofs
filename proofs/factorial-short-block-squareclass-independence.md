# Independent factorial squareclasses on short intervals

Fix distinct nonzero integers $c_1,\ldots,c_r$ and a constant $0<\lambda<\sqrt{2/r}$. For all sufficiently large $X$, let
$
 I=[X,X+\lambda\sqrt X]\cap\mathbb Z.
$
The $r|I|$ rationals $1+c_j/n!$, indexed by $(n,j)$ with $n\in I$, are independent in $\mathbb Q^\times/(\mathbb Q^\times)^2$.

As a consequence there is a matching of all but $O_c(1)$ pairs $(n,j)$, $n\in I$, $2\le j\le r$, to distinct primes $p_{n,j}>n$ that occur to odd exponent in $(n!+c_1)(n!+c_j)$. For $c_1=1,c_2=-1$ there is no exceptional pair: **every row** in the interval can be assigned its own distinct prime $p_n>n$ occurring to odd exponent in $(n!)^2-1$. Odd exponent is not the same as exponent one.

## Exact truncation by total degree

Suppose a nonempty subset of $K$ labelled rationals has square product. Let $m,M$ be the least and greatest rows in the subset, and consider
$$
F(z)=\prod_{(n,j)\ \mathrm{selected}}(1+c_j z/n!)^{1/2},
$$
where each power series is the branch equal to one at zero. The number $F(1)$ is positive rational under the supposition and its denominator divides $(M!)^{\lceil K/2\rceil}$. The Taylor truncation of degree $d$ has denominator at most $4^d(M!)^d$ in the divisibility sense: the denominator of the coefficient $\binom{1/2}{a}$ divides $4^a$ and total degree is at most $d$. The same integer clears the denominator of $F(1)$ when $d\ge\lceil K/2\rceil$.

With $C=\max_j|c_j|$, on the circle $|z|=m!/(2C)$ every binomial factor has absolute value at most $\sqrt{3/2}$. Cauchy's estimate bounds the omitted tail at $z=1$ after multiplication by the common denominator by
$$
 \exp\bigl[-\log(m!)+d\log(M!/m!)+O_c(d+K+1)\bigr]. \tag{1}
$$
Take the first even $q$ with $q-1\ge\lceil K/2\rceil$ and $q\ge q_0$, where $q_0$ is a sufficiently large fixed constant specified below. At both $d=q-1$ and $d=q$ the bound in (1) is less than one: $\log(M!/m!)\le (M-m)\log(2X)$, and $d(M-m)\le r\lambda^2X/2+O_c(\sqrt X)$, whose leading coefficient is strictly less than one. Therefore both rational truncations equal $F(1)$, and the degree-$q$ coefficient would be zero.

## The intervening coefficient is not zero

Let $C_0$ be the largest $|c_j|$ selected in row $m$. Rescale $z=(m!/C_0)w$ and write the rescaled product as $F_0(w)G(w)$, using the row $m$ factors in $F_0$. The rescaled magnitudes of all the later coefficients have sum
$$
 \sum_{n>m,j}\frac{|c_j|m!}{C_0 n!}=O_c(1/X).
$$
It follows by the absolutely summable binomial series that $\|G-1\|_1=O_c(1/X)$, where the norm is the sum of absolute Taylor coefficients. Also $\|F_0\|_1\le2^r$.

If only one sign of magnitude $C_0$ occurs in row $m$, then $F_0(w)=(1\pm w)^{1/2}B(w)$ with $B$ analytic in a circle of radius greater than one and positive at the corresponding singular point $\mp1$. Its coefficient at sufficiently large even $q$ has magnitude $\gg_c q^{-3/2}$. Indeed $\binom{1/2}{q}$ has this size, and convolution with the exponentially decaying coefficients of $B$ multiplies the leading term by $B(\mp1)$: split the convolution at $q/2$ and use the binomial coefficient ratios for fixed offsets on the first half. If both signs occur, use $F_0(w)=(1-w^2)^{1/2}B(w)$. In even degrees the same convolution in $w^2$ multiplies the leading term by $(B(1)+B(-1))/2>0$. There are only finitely many possible selected submenus at $m$, so a uniform $q_0$ and lower constant work.

The later rows change that coefficient by at most $O_c(X^{-1})$, whereas $q=O_c(\sqrt X)$ gives a lower bound $\gg_c X^{-3/4}$. The degree-$q$ coefficient is nonzero, contradicting exact truncation.

## Matching primes of odd valuation

The actual products $(n!+c_1)(n!+c_j)$, $j\ge2$, are independent squareclasses: normalizing each product divides it by $(n!)^2$; in any nonempty product of pairs the distinct labels $j\ge2$ give a nonempty subset of the normalized independent family. Prime parity vectors of any subset of the products are therefore independent and their coordinate union has size at least the subset size.

For $p\le n$ the parity vector of an actual product can have a nonzero coordinate only at a prime dividing the fixed shifts. Once $n$ is large, the valuation of $n!+c_j$ there is $v_p(c_j)$, since $v_p(n!)>v_p(c_j)$. Removing the finitely many fixed primes loses at most their number in the Hall inequalities. Hall's theorem with dummy vertices, removed after matching, proves the claim. With shifts $\pm1$ there are no such primes to remove.

## Moving paired shifts

A similar bound holds with arbitrary moving shifts inside a polynomial range, at the cost of spacing the rows. Fix $A\ge0$ and choose an integer $h>A+2$. Take any set of rows in $[X,X+\sqrt X/10]$ separated by at least $h$, with arbitrary integers $0<|c_n|\le X^A$. Then the values $(n!)^2-c_n^2$ form independent squareclasses. They admit a matching to distinct primes $p>X/(2A+2)$ occurring to odd valuation.

For a nonempty proposed square product of $K$ rows, normalize by the square $\prod (n!)^2$ and use $F(z)=\prod(1-t_n z)^{1/2}$, $t_n=c_n^2/(n!)^2$. In the proof of (1), now the common denominator is $4^d(M!)^{2d}$ and the radius can be taken as $(m!)^2/(2X^{2A})$. The tail exponent becomes
$$
 -2\log(m!)+2d\log(M!/m!)+O_A((d+K+1)\log X).
$$
It is negative and tends to minus infinity at $d=K,K+1$, since $K\le\sqrt X/10+1$. Both cutoffs clear the denominator of the proposed rational root, which divides $(M!)^K$. But after rescaling by $t_m$, the first factor is $(1-w)^{1/2}$ and the remaining magnitudes sum to $O(X^{2A-2h})$ by a geometric series in the row gaps. This error is too small to cancel the degree-$(K+1)$ binomial coefficient, giving the contradiction. Finally, for every prime $p\le X/(2A+2)$ we have $v_p(n!)>v_p(c_n)$ for sufficiently large $X$. For $p\le\sqrt X$ the lower bound $\lfloor X/p\rfloor\log p$ already exceeds $A\log X$; for larger $p$ the lower bound is at least $(2A+1)\log p>A\log X$. Thus these primes all have even valuations in $(n!)^2-c_n^2$, and Hall's theorem applies with the indicated cutoff.

The matching controls existence of odd prime factors on a short block. It does not exclude additional square divisors, and in particular does not close the factorial case of Erdős #1102.

## Matching most labels using smooth factorial increments

For fixed $c\ne0$, write $a_n=[1+c/n!]$, $b_n=[n!+c]$, and $f_n=[n!]$ in the squareclass vector space over $\mathbb F_2$, so $a_n=b_n+f_n$. The $a_n$ on $I$ are independent by the theorem. The span of the $f_n$ is generated by the first factorial class and the increments $[n]$ along the interval. If $S$ of those increments come from integers with no prime factor above $\sqrt X$, they jointly span at most $\pi(\sqrt X)$ dimensions. The other increments together with the first class span at most $|I|-S$ dimensions. Consequently
$$
\operatorname{rank}\{b_n:n\in I\}\ge S-\pi(\sqrt X).
$$
Discarding coordinates at the fixed prime divisors of $c$ costs only $O_c(1)$ further dimensions and leaves only primes $p>n$ in the vector for row $n$. Choose independent rows and use Hall as before.

By [Corollary 6 of Matomäki and Radziwiłł](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n3-p06-p.pdf), for almost all starting points $X$, the smooth increments number $(\rho(2)+o(1))|I|$, with $\rho(2)=1-\log 2$. Thus in almost all intervals of the stated length, at least $(1-\log 2-o(1))|I|$ rows of the **single** shift admit distinct odd-valuation primes $p>n$.

One can insist that the largest available primes in this matching lie a little farther above the endpoint: removing the primes in $(X,X+\gamma |I|\log X]$ costs only $O(\gamma |I|)$ dimensions by Brun–Titchmarsh. Thus in those intervals, for sufficiently small fixed $\gamma>0$, a positive fraction of rows still admit distinct odd-valuation primes above $X+\gamma|I|\log X$. The same refinement applies in every sufficiently large interval to the paired shifts $\pm1$.

The increment argument also works across the whole fixed menu: the correction vector $f_n$ is reused for all $r$ labels at a given row, so the rank of the actual classes after deleting the finitely many small prime coordinates is at least $(r-1)|I|+S-\pi(\sqrt X)-O_c(1)$. Hence in almost all such intervals at least $(r-\log 2-o(1))|I|$ labels can be matched simultaneously.

There is also an unconditional guarantee for **every** interval of length a sufficiently large constant times $\sqrt X$ for a single fixed shift. By [Croot's theorem on smooth numbers in short intervals](https://ecroot.math.gatech.edu/smooth.pdf), such an interval contains at least $\sqrt X/(\log X)^{\log 4+o(1)}$ integers with no prime factor above $X^{1/5}$. Partition into boundedly many subintervals of the admissible width, choose one containing at least a constant fraction of these smooth integers, and use $\pi(X^{1/5})$ in the rank bound there. Boundary losses of bounded size and the prime-count term are negligible. This gives $\sqrt X/(\log X)^{\log 4+o(1)}$ distinct odd-valuation matched primes, with an absolute factor absorbed by the $o(1)$.

## A growing menu across several factorial rows

Fix an integer $\ell\ge2$. There is a constant $\delta_\ell>0$ such that the following holds. Take $B$ consecutive integer rows in $[X,2X)$ and the shifts $r+1,\ldots,2r$. If
$$
 rB\left(B+\frac{\log(2r)}{\log X}\right)\le\delta_\ell X,
$$
the normalized values $1+c/n!$ are independent modulo rational $\ell$-th powers. All but at most $B+\pi(2r)$ labels can be matched to distinct primes $p>n$ whose valuation in the actual value $n!+c$ is not divisible by $\ell$.

To see this, use the polynomial truncation argument for [exponential shifts](exponential-shift-squareclass-independence.md), now with the distinct linear factors $1+(c/n!)z$. Distinctness across rows holds because the ratio of any two shifts in the menu is less than two, while consecutive factorials have a ratio tending to infinity. A relation gives $P(z)=\prod_i(1+(c_i/n_i!)z)^{a_i}$ with $1\le a_i<\ell$; write $D=\deg P$ and $m,M$ for the active row endpoints. The hypothetical rational root $P(1)^{1/\ell}$ and the degree-$d$ truncation of $P(z)^{1/\ell}$ both clear with denominator $\ell^{2d}(M!)^d$ for $d\ge\lceil D/\ell\rceil$. On the circle of radius $m!/(4r)$ the geometric sum of the factor magnitudes is $O(r)$. The cleared tail is therefore bounded by
$$
 \exp\bigl(-\log(m!)+d\log(M!/m!)+O_\ell((d+1)\log(2r)+r)\bigr).
$$
For $\lceil D/\ell\rceil\le d\le D+\ell$ the bound is less than one by the stated hypothesis, since $d=O_\ell(rB)$ and $\log(M!/m!)\le B\log(2X)$. These truncations all agree, making $P$ an $\ell$-th power polynomial. This contradicts its root multiplicities $a_i$.

To pass to actual values, the correction to a normalized valuation vector depends only on its row, namely the vector of $n!$. In any set of $k$ labels the normalized homomorphism from $(\mathbb Z/\ell)^k$ is injective. The correcting homomorphism has image size at most $\ell^B$, so the actual kernel has size at most $\ell^B$. Projecting away the primes up through $2r$ costs at most another $\ell^{\pi(2r)}$ in image size. The remaining support therefore has at least $k-B-\pi(2r)$ prime coordinates. Hall's theorem matches the asserted number of labels. For a prime $p\le n$ to divide $n!+c$ it must divide $c$, hence $p\le2r$, so every retained coordinate really lies above its own row.

For example, taking $r$ a small constant times $X/B^2$ gives on the order of $X/B$ matched labels in a block of $B$ rows whenever $B\to\infty$ slowly. This is a growing-shift result and gives no guarantee about a single prescribed translate.
