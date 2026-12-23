# Exact oriented dyadic class orders for negative odd shifts

23 December 2026. **Scope.** This gives exact class orders in a complementary imaginary quadratic field of actual shifted powers $2^N-c$. It applies to isolated prime-square owners, including arbitrarily large ones on the specified sparse exponent samples, but is not an exclusion theorem.

Fix a positive odd integer $c=r d_0^2$, with $r$ positive squarefree and $d_0$ positive odd. For each sufficiently large actual row write
$$
F=2^N,\qquad S=F-c=H^2B>0
$$
with $B$ squarefree positive. We have $H,B$ odd and $\gcd(c,HB)=1$. Let
$$
J=\mathbb Q(\sqrt{-rB}).
$$
The radicand is squarefree and, since $H^2\equiv d_0^2\equiv1\pmod8$ for odd integers, $B\equiv-r\pmod8$ and $-rB\equiv1\pmod8$. Thus the discriminant of $J$ is $-rB$, the dyadic prime splits, and its maximal ring has the usual half-integer quadratic basis. Choose the orientation $\mathfrak p$ above 2 determined by the norm identity below. Put $d=\operatorname{ord}_{\operatorname{Cl}(J)}[\mathfrak p]$; the opposite orientation has the same order.

For nonsquare $c$ ($r>1$):
$$
d\mid2(N-2),\qquad d\nmid N-2,\qquad
d\ge\log_2(rB/4)=N-2\log_2 H-O_c(1).
$$
In particular, for every fixed $\delta>0$, on rows $H\le F^{1/6-\delta}$ and sufficiently large $N$,
$$
\boxed{d=2(N-2).}
$$
More strongly, for every fixed $k\ge0$, on exponent rows $N=2^k\ell+2$ with a prime $\ell\to\infty$, the same exact class order holds **without any restriction on the repeated factor product $H$**.

For square $c$ ($r=1$), one instead has $d\mid N-2$ and the same norm lower bound. Consequently $d=N-2$ when $H\le F^{1/4-\delta}$; on exponent rows $N=2^k\ell+2$ with fixed $k$ and prime $\ell\to\infty$, one has $\ell\mid d$, and $d=N-2$ when $k=0$. This square case is the natural extension of earlier unit-shift class-order calculations, not a priority claim.

In particular for $c=3$, the field for even exponents is precisely the complementary imaginary quadratic field $K^\flat$ in [the signed sextic normal-closure theorem](signed-sextic-complementary-class-relations.md), since $-3S/F$ has the same rational squareclass as $-3B$ when $N$ is even. Taking $N=2^k\ell+2$ with fixed $k\ge1$ gives its exact oriented order on these even exponent samples, independent of square-owner height.

## Proof

The integer
$$
\alpha=\frac{r d_0+H\sqrt{-rB}}2
$$
is integral in the indicated half-integer basis and has norm
$$
\operatorname{Norm}_{J/\mathbb Q}\alpha
=\frac{r^2d_0^2+r H^2 B}{4}
=r\,2^{N-2}.
$$
Its trace is the odd integer $r d_0$. Hence at the two primes above 2 its ideal cannot have both valuations positive: otherwise $\alpha$ would belong to $2\mathcal O_J$, forcing even trace. It follows that exactly one orientation has valuation $N-2$ and the other zero. Every prime $\ell_0\mid r$ is ramified with residue degree one, and its unique prime $\mathfrak l_0$ has valuation exactly one on $\alpha$ by the displayed norm. There are no other prime factors. Thus
$$
(\alpha)=\mathfrak p^{N-2}\mathcal R,\qquad
\mathcal R=\prod_{\ell_0\mid r}\mathfrak l_0.
$$
The ideal $\mathcal R$ has $\mathcal R^2=(r)$ and norm $r$. For $r>1$ and $B>4$ it is not principal: a rational integral generator would have square norm, impossible since $r$ is squarefree nonsquare, while a nonrational integral generator has norm at least $rB/4>r$ by the imaginary part in the half-integer basis. Hence its class has exact order two. This proves $d\mid2(N-2)$ and $d\nmid N-2$. When $r=1$ the ideal $\mathcal R$ is trivial and $d\mid N-2$.

The ideal $\mathfrak p^d$ has an integral generator of norm $2^d$, necessarily nonrational: a rational integer has equal valuations at the two split dyadic primes, whereas $\mathfrak p^d$ has positive valuation only at one. In the half-integer quadratic basis a nonrational element has squared imaginary part at least $rB/4$. This proves $2^d\ge rB/4$ and the claimed logarithmic lower bound (using $S=F-c\sim F$).

If $r>1$, any proper divisor of $2(N-2)$ that does not divide $N-2$ is at most $2(N-2)/3$: its complementary divisor in $2(N-2)$ is an odd integer at least three. When $H\le F^{1/6-\delta}$ the lower bound gives $d\ge(2/3+2\delta)N-O_c(1)$, which exceeds that proper-divisor bound for large $N$. Also $B\to\infty$ uniformly on this small-$H$ range, ensuring the nonprincipal assertion. This proves exactness. For $r=1$ the proper-divisor bound for $N-2$ is $(N-2)/2$, which yields the stated analogous threshold.

For arbitrary $H$ on the exponent samples, the squarefree part $B$ tends to infinity along actual shifted-power rows. For precision this follows from the established [pointwise shifted-power square-kernel bound](shifted-powers-pointwise-square-kernel.md), giving $B\gg_c N^2/(\log N)^2$ for base two and fixed shift $-c$. That note already proves linear-scale lower bounds for the oriented class order via logarithmic forms; the present result is an exact order on the stated exponent samples and small-repeated-part range. Alternatively finiteness for each fixed $B$ follows from the $S$-unit theorem applied to a fixed quadratic field. Thus $\log_2(rB/4)\to\infty$ and all the preceding class relations apply on sufficiently large rows. For $N-2=2^k\ell$, with $r>1$ the only possibilities are $d=2^{k+1}$ and $d=2^{k+1}\ell$, since the 2-adic exponent must be exactly $k+1$. The first is bounded and eventually impossible. For square shifts, a divisor of $2^k\ell$ that is not a multiple of $\ell$ is bounded by $2^k$, again impossible. This proves the prime-shifted exponent assertions.

## Additional genus factor

Without any new analytic input, the dyadic order may also be combined with the ordinary ramified ideal subgroup of this imaginary quadratic field. Its size is $2^{\omega(rB)-1}$: the ramified rational primes are the odd primes of the fundamental discriminant, and their only principal relation is the product corresponding to the quadratic radicand. Indeed if a product of ramified prime ideals is principal, its generator squared equals the corresponding squarefree rational integer times a root of unity; for these sufficiently large imaginary discriminants the roots of unity are just $\pm1$, and the rational square criterion in a quadratic field gives only the trivial class or the whole radicand. Conversely the radical itself generates the full ramified product. 

The intersection of this exponent-two subgroup with $\langle[\mathfrak p]\rangle$ has order at most two. In the nonsquare shift case it is exactly two because the relation $[\mathfrak p]^{N-2}=[\mathcal R]^{-1}$ is the nontrivial order-two element. Hence
$$
h(J)\ \ge\ d\,2^{\omega(rB)-2}\qquad(r>1).
$$
On the exact-order rows this is $(N-2)2^{\omega(rB)-1}$. For square shifts the same lower bound with a factor at most two loss remains valid. This elementary class-order and genus combination gives class-number constraints even on exponent samples where the actual repeated owner has unrestricted height, but no contradiction to isolated square divisors.

## Global separation of the complementary imaginary fields

Fix any finite menu of positive odd integers $c$ (negative shifts $-c$), allowing both square and nonsquare members. Consider the sufficiently large labels $(N,c)$ for which the preceding exact class order holds: for a nonsquare shift, either the small-$H$ range or one of the stated fixed-$k$ prime-shifted exponent samples; for a square shift, its small-$H$ range or the $k=0$ sample. Then the corresponding complementary imaginary quadratic fields
$$
J_{N,c}=\mathbb Q(\sqrt{-rB}),\qquad c=r d_0^2,\quad 2^N-c=H^2B
$$
are pairwise nonisomorphic across distinct labels.

Indeed equal fields have the same negative fundamental discriminant, so $D=r_1B_1=r_2B_2$ for both labels, and the oriented orders of the split prime 2 agree (the two orientations have the same order). If the two shifts have the same square/nonsquare status, the exact class-order formulas force the same exponent $N$. For common $F=2^N$, their actual equations imply
$$
D(r_2H_1^2-r_1H_2^2)=r_1r_2(c_2-c_1).
$$
The common $D$ tends to infinity uniformly over the finite menu by the prior pointwise parity-kernel lower bound, while the right side is fixed. This is impossible for two distinct shifts. For the same shift, equality of exponent already makes the labels identical.

If one shift $c_a$ is square and the other $c_b$ nonsquare, equality of exact class orders forces $N_a-2=2(N_b-2)$, hence $N_a=2N_b-2$ and $F_a=F_b^2/4$. The common discriminant magnitude is $B_a=r_bB_b$, so $B_b$ divides both $F_a-c_a$ and $F_b-c_b$. Reducing the relation $4F_a=F_b^2$ modulo $B_b$ gives
$$
B_b\mid 4c_a-c_b^2.
$$
The right side is a fixed nonzero integer (all shifts are odd), contradicting $B_b\to\infty$ on large labels.

For a fixed negative odd nonsquare shift, this proves in particular that its parity kernels are pairwise distinct on the arbitrary-$H$ prime-shifted exponent samples. It does not assert that any of these kernels equals the full shifted power, so it is not a squarefree-infinitude result.
