# Many independent high-order companion fields from one actual square owner

AI-assisted proof note, 23 December 2026. The squareclass and explicit-order results below are unconditional. They impose structure on an actual repeated prime divisor; they do not exclude any unrestricted isolated owner or prove a fixed-shift squarefree-infinitude theorem. The use of a common denominator is important: it allows a much wider family than a bound in terms of the product of all the individual denominators.

## 1. A common-denominator independence lemma

Let $s\in\{-1,1\}$, $u\ge2$, $Q\ge1$ be integers, and let $d_1,\ldots,d_h$ be distinct positive divisors of an integer $L\ge1$. Define
\[
 T=u^2 Q,\qquad D_j=d_jQ(d_jT-s).
\]
If
\[
 Q>2^{10h+4}(h+1)L^{2h},                                      \tag{1}
\]
then the $h$ squareclasses of $D_j$ are linearly independent in
\(\mathbb Q^\times/\mathbb Q^{\times 2}\).

Here is an exact proof. Take any nonempty subset of $k\le h$ labels, put $d_*=\prod d_j$ over these labels, and write
\[
 W=(uQ)^k d_*,\qquad P(z)=\prod_j(1-sz/d_j),\qquad
 H(z)=P(z)^{1/2}=\sum_{m\ge0}a_m z^m
\]
for the series equal to one at zero. Its value at $1/T$ is real and positive. The product of the selected integers is $W^2P(1/T)$.

The binomial coefficient $\binom{1/2}{v}$ has denominator dividing $4^v$ and absolute value at most one. Since each $d_j\mid L$, the coefficient $a_m$ has denominator dividing $(4L)^m$, not a power of the product of all the $d_j$. Moreover
\[
 |a_m|\le {m+k-1\choose k-1}\le 2^{m+k-1}.
\]
With $A(z)=\sum_{m=0}^{k}a_mz^m$, the rational $WA(1/T)$ has denominator dividing $u^k(4L)^k$: for each $0\le m\le k$,
\[
 W/T^m=u^{k-2m}Q^{k-m}d_*.
\]
The terms in the convergent tail at $1/T\le1/4$ yield
\[
 \left|WH(1/T)-WA(1/T)\right|
 \le 2^{2k+1}W/T^{k+1}
 =\frac{2^{2k+1}d_*}{u^{k+2}Q}.
\]
As $d_*\le L^k$, (1) makes this strictly smaller than the reciprocal of $u^k(4L)^k$.

It remains to prove that the displayed difference is nonzero. The polynomial
\[
 J(z)=(4L)^{2k}\bigl(P(z)-A(z)^2\bigr)
\]
has integer coefficients and degree at most $2k$. It is nonzero because $P$ has distinct roots and is nonconstant. Each coefficient of $P$ has absolute value at most $2^k$; each of $A$ has absolute value at most $2^{2k-1}$. Hence the absolute values of the coefficients of $J$ are bounded by
\[
 B=(k+2)2^{8k}L^{2k}.
\]
Remove the lowest power of $z$ from $J$. The resulting integer polynomial has nonzero constant coefficient, whereas the sum of absolute values of its other terms at $1/T$ is at most $B/(T-1)<1$ by (1). Thus $P(1/T)\ne A(1/T)^2$, and the tail above is nonzero. If the product of the selected $D_j$ were a square, $WH(1/T)$ would be an integer. Its nonzero difference from $WA(1/T)$ would have magnitude at least $1/[u^k(4L)^k]$, a contradiction. This handles every nonempty subset.

The argument differs from the [earlier short-block squareclass theorem](factorial-short-block-squareclass-independence.md) and the [projection-field independence theorem](actual-repeated-owner-independent-ideal-fields.md): here the companion parameters vary over a divisor bank with a single common denominator, and the associated owner orders will be **large** rather than bounded by the projection degree.

## 2. A divisor bank at an actual prime-square owner

Fix a nonzero signed squarefree integer $c$. For all sufficiently large $n$, set
\[
 F=n!/|c|,\qquad s=\operatorname{sgn}(c),\qquad S=F+s.
\]
Assume an actual exterior prime $p>n$ satisfies $p^e\parallel S$, $e\ge2$. Put
\[
 \nu=e\bmod 2,\qquad
 u=p^{\lfloor e/2\rfloor},\qquad Q=S/p^e,\qquad T=S/p^\nu=u^2Q.
\]
In particular $p\nmid Q$. Choose $d_0\in\{1,\ldots,p-1\}$ so that $(-sQd_0\mid p)=1$, where the parentheses denote the Legendre symbol. For a desired number $h\ge2$, take $r=\lceil\log_2 h\rceil$, let $P_0$ be the product of the first $r$ primes other than $p$, and select $h$ distinct divisors $a_j$ of $P_0$. Use
\[
 d_j=d_0a_j^2,\qquad L=d_0P_0^2.
\]
All $d_j$ divide $L$ and are prime to $p$; the condition on $d_0$ makes every $D_j=d_jQ(d_jT-s)$ a nonzero square modulo $p$. As soon as (1) holds, the real quadratic fields
\[
 K_j=\mathbb Q(\sqrt{D_j})
\]
are independent, their compositum has degree $2^h$, and $p$ splits completely in it.

The elementary prime bound $p_r=O(r\log(r+2))$ gives
\[
 \log L=O(\log p+\log(2h)\log\log(3h)).
\]
Excluding one prime from the bank does not change this asymptotic. In particular for every fixed $B,E$ with $B\ge1,E\ge2$, uniformly over actual owners satisfying $p\le n^B, 2\le e\le E$, one has $\log Q=(1+o(1))n\log n$. For a sufficiently small positive constant \(\eta_B\), taking
\[
 h=\left\lfloor\eta_B\frac{n}{\log\log n}\right\rfloor
\]
satisfies (1) for all sufficiently large $n$. Thus **one actual polynomial-height, bounded-depth prime-square owner forces** $\gg_B n/\log\log n$ **independent split companion fields**, unconditionally. This is a necessary structure, not a contradiction to the existence of the owner.

## 3. Large class orders in explicit quadratic and tensor orders

For each selected label write $Q_j=d_jQ, M_j=d_jT-s$. Then
\[
 M_j+s=u^2Q_j,\qquad D_j=M_jQ_j.
\]
Use the explicit quadratic order \(\mathcal O_j=\mathbb Z[\sqrt{D_j}]\). The [sharp primitive norm-gap theorem](factorial-canonical-cofactor-primitive-norm-gaps.md), applied to the integers $M_j,Q_j,u,s$, says that every primitive element of $\mathcal O_j$ with nonzero absolute norm below $(2u-1)Q_j-s$ has absolute norm either 1 or $Q_j$.

The two prime ideals of $\mathcal O_j$ over $p$ are invertible and have norm $p$ since $p\nmid2D_j$ and $p$ splits. If one has class order $r_j$, a generator of its pure power of order $r_j$ has absolute norm $p^{r_j}$ and primitive coefficients: a common rational prime factor would have to be $p$ and would force both prime orientations. As $p\nmid Q_j$, the norm-gap theorem implies
\[
 r_j\ge \frac{\log((2u-1)Q_j-s)}{\log p}
 \ge \frac{\log Q}{\log p}.                                  \tag{2}
\]
No maximal-order identification is used in (2).

The joint version is also exact. Let
\[
 \mathcal A=\mathbb Z[\sqrt{D_1},\ldots,\sqrt{D_h}].
\]
Independence makes the $2^h$ square-root monomials a rational basis, hence an integral basis of this explicit order as a free abelian group. For every $j$, it is a free $\mathcal O_j$-module of rank $2^{h-1}$, with the monomials not involving \(\sqrt{D_j}\) as basis. Its discriminant is prime to $p$: the trace pairing on this monomial basis is diagonal with diagonal entries $2^h$ times products of the $D_j$. The algebra modulo $p$ is a product of $2^h$ copies of $\mathbb F_p$, since the defining polynomials $X_j^2-D_j$ split into two distinct roots there. In particular the $2^h$ prime ideals over $p$, labelled by their signs, are invertible, and completing at $p$ identifies the order with $\mathbb Z_p^{2^h}$.

For each $j$, the relative determinant norm of invertible fractional ideals from $\mathcal A$ to $\mathcal O_j$ induces a homomorphism on invertible ideal class groups. One can see this by taking the determinant line of the rank-$2^{h-1}$ locally free module: an invertible ideal is locally generated by one multiplier, whose determinant on the free algebra is its relative field norm. These local generators glue to an invertible fractional ideal, multiplication is respected, and a principal ideal maps to a principal ideal. At $p$, the completed product algebra makes the norm of one oriented prime of $\mathcal A$ exactly the corresponding oriented prime of $\mathcal O_j$, with exponent one. Away from $p$ the prime ideal is the unit ideal.

Fix one orientation in each component group and denote its order by $r_j$. The image of the subgroup generated by all primes of $\mathcal A$ over this **single rational prime** under the joint norm map is the subgroup generated by the sign vectors $(\pm1,\ldots,\pm1)$ in $\prod_j\mathbb Z/r_j\mathbb Z$. These vectors generate the all-ones vector and every $2e_j$, where $e_j$ is a coordinate vector. If $t$ of the $r_j$ are even, the subgroup of doubles has index $2^t$, and the all-ones vector has quotient order two when $t>0$. Thus the image has exactly
\[
 \frac{\prod_j r_j}{2^{\max(t-1,0)}}
\]
elements. In particular the subgroup in the explicit tensor order has at least this many invertible ideal classes.

For the polynomial-height bounded-depth owners of Section 2, (2) gives $r_j\ge (1-o(1))n/B$ uniformly in $j$. With the stated $h\gg_B n/\log\log n$, one actual prime-square owner forces at least
\[
 \exp\!\left(\Omega_B\left(\frac{n\log n}{\log\log n}\right)\right)
\]
distinct invertible ideal classes in the subgroup of the explicit tensor order generated above that one prime. This conclusion is unconditional but does not assert the same order in the maximal integer ring of the compositum, nor does it rule out such class groups.

## Check

The [exact-arithmetic checker](../checks/factorial-common-denominator-companion-independence.py) tests the common-denominator truncation, its strict nonzero rational gap, and the resulting nonsquare products across divisor banks. The theorem itself follows from the exact inequalities above; the finite tests are a separate consistency check.
