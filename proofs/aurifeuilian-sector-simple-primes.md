# Simple primes in both Aurifeuilian halves of cyclotomic values

*AI-assisted deduction using the [December 14 spectral-height theorem](https://github.com/openai/math/tree/d8a83e95f278/preprints/The-Erdos-Mollin-Walsh-conjecture-and-gaps-in-powerful-progressions-December-14-2026), in the form of the [30-fold comparison](repeated-prime-mass-30-fold-cover.md). This deduction is not Lean-formalized. It concerns valuation-one primitive factors and does not imply squarefreeness.*

Fix a nonsquare integer $a>1$, let $\Delta>0$ be the discriminant of $\mathbb Q(\sqrt a)$, and suppose $m$ is even, $\Delta\mid 2m$, $\Delta\nmid m$. Put
$$
b=\frac{4(4+\sqrt{13})}{45}=0.6760490022\ldots,\qquad \gamma=1-b.
$$
The two Aurifeuilian factors of $\Phi_m(a)$ defined below each have log size $\varphi(m)\log(a)/2+O_a(1)$. Uniformly as $m$ grows in the stated family, each factor puts at least
$$
\left(\frac{\gamma}{2}-O_a((\log m)^{-1})\right)\varphi(m)\log a
$$
of its logarithmic mass on primes $p$ of exact order $m$ for $a\bmod p$ and of valuation exactly one. Thus **both halves** contain distinct simple primitive primes greater than $C\varphi(m)^2\log a$ for every fixed $C<\gamma/8$ once $m$ is sufficiently large. Any primitive prime of valuation at least two in either half satisfies
$$
\log p\le\left(\frac b4+O_a((\log m)^{-1})\right)\varphi(m)\log a .
$$
The separation is stronger than a bound for the product: a bound for the sum of the simple masses cannot on its own force a simple prime in each factor.

## 1. The two integer factors

Set $A=\sqrt a$ and let $\xi_0$ have order $2m$. Write $\chi$ for the quadratic character of conductor $\Delta$. The hypotheses imply $\chi(1+m)=-1$: the obstruction to $\Delta\mid m$ is precisely at 2, where the local conductor is 4 or 8; the relevant arguments are respectively $3\bmod4$ and $5\bmod8$. At all odd conductor primes $1+m$ is 1. Also $1+m$ has order two modulo $2m$.

Let $U=(\mathbb Z/(2m)\mathbb Z)^\times$. The homomorphism
$$
\psi(t)=t(1+m)^{(1-\chi(t))/2}
$$
has kernel $\{1,1+m\}$, since these are the only possible kernel elements and both are in it. Let $S_+$ and $S_-$ be the two cosets of its image in $U$. They each have size $\varphi(m)$, and multiplication by $1+m$ interchanges them (its character under $\chi$ is $-1$ and the image has character $+1$). Let
$$
M_\pm=\prod_{t\in S_\pm}(A-\xi_0^t).
$$
Under the cyclotomic automorphism indexed by $s$, the factor $A-\xi_0^t$ becomes $\chi(s)(A-\xi_0^{t\psi(s)})$. The extra signs cancel because $\varphi(m)$ is even, for $m>2$. The product is an algebraic integer fixed by Galois, so a rational integer. Also $-1$ lies in the image since $\chi(-1)=1$, so the products are positive by complex conjugate pairing. Their product is $\Phi_{2m}(A)=\Phi_m(a)$.

For the log size, the two cosets are the sets $\chi(t)=\pm1$. The ordinary sum $\sum_{t\in U}\log|1-\xi_0^t/A|$ is $O_a(\tau(2m))$ by the cyclotomic product identity. For the character-weighted sum, expand $\log|1-z|=-\operatorname{Re}\sum_{j\ge1}z^j/j$ at $z=\xi_0^t/A$. Each coefficient sum $\sum_{t\in U}\chi(t)\xi_0^{tj}$ is $O_\Delta(\tau(2m)\,j)$: insert $\mathbf1_{(t,2m)=1}=\sum_{d\mid(t,2m)}\mu(d)$, omit $d$ not coprime to $\Delta$, and use periodicity of the primitive character modulo $\Delta$ on the remaining summation. The sum for a given $d$ vanishes unless $(2m)/(d\Delta)\mid j$ and is bounded by $\Delta j$ otherwise. Absolute convergence of the $A^{-j}$ weights gives the claimed $O_a(\tau(m))$ correction for each factor.

## 2. Collapse while retaining the character

Choose an odd divisor $u$ of $m$, $m_1=m/u$, with
$$
\Delta\mid 2m_1,\quad
u\gg_a(\log m)^2,\qquad
\frac{u\varphi(m_1)}{\varphi(m)}=1+O_a(1/\log m).
$$
Here is the usual [cyclotomic collapse](integer-cyclotomic-simple-primitive-primes.md) with the fixed conductor retained. If an odd prime power can contribute a divisor of size at least $(\log m)^2$ while leaving at least its first power and the required conductor exponent in $m_1$, take that divisor; the ratio is exactly one. Otherwise, if a prime outside the conductor is at least $(\log m)^2$, take that prime. In the remaining case every prime-power contribution to $\log m$ is $O_a(\log\log m)$; the 2-part is fixed by the conductor hypotheses. There must be $\gg_a \log m/\log\log m$ distinct odd primes. Take two of these exceeding $c_a\log m$, avoiding the fixed conductor, using the elementary upper bound on $\pi(c_a\log m)$ with sufficiently small $c_a>0$. Their product gives the requirements. For all cases $\Delta\nmid m_1$ remains true, and the two character cosets persist under raising roots to the $u$-th power: writing $\xi_1=\xi_0^u$ of order $2m_1$, the exponent $t$ is now read modulo $2m_1$ and the character is unchanged.

## 3. Spectral estimate separately on each sector

Use the fixed base $F=\mathbb Q(\zeta_{30})^+$, the fixed flag field $K_0=\mathbb Q(\zeta_{30})$, and the flag row $L(z)$ of the [30-fold comparison](repeated-prime-mass-30-fold-cover.md#field-and-flags). For a choice $\xi=\xi_1^t$ in one lower-level sector, set
$$
z^{30}=\xi/A^u,\qquad K=\mathbb Q(\zeta_{60m_1}),\qquad E=K(z).
$$
Indeed $A\in K$, $z^{60m_1}=a^{-u m_1}$, and $E$ is a totally imaginary splitting field. It is the same for all choices of $\xi$ since $K$ contains 30th roots of their ratios. Its degree is $O(\varphi(60m_1))$, so the degree term in the comparison is $O(\log m)$. Put $H=u\log A$. Every archimedean $z$ has modulus $e^{-H/30}$. On restriction of the automorphism to $K_0/F$, the split ratio is the conjugate $z$ or its inverse, due to complex conjugation swapping the two rows of the flag matrix. The two cosets have the same size, so the frame diagonals are exactly one; the off-diagonal is bounded by $2e^{-H/30}$. Split height is $H/30+O(1)$. Coincident projective rows, if present, have the same multiplicity because the Galois action is transitive; the frame can equivalently be averaged over the distinct rows.

Fix a prime $p$ of exact order $m$ dividing the chosen upper sector, and write $v=v_p(M_\pm)\ge2$. It does not divide $2m$ since $m\mid p-1$, nor $30$ for large $m$. At each place above $p$, there is exactly one primitive root $\xi_p$ of order $2m$ congruent to $A$ (a square root of the primitive $m$-th root $a\bmod p$); the $2m$ roots are distinct in the residue field. It belongs to the specified upper sector, since that sector's product has valuation $v$ and only one term can contribute; the other sector is a unit. Its collapsed root $\xi_p^u$ belongs to the matching lower sector and is the unique lower choice congruent to $A^u$. Since $p\nmid u$ its contact with $A^u$ has valuation exactly $v$, by factoring the difference of $u$-th powers. This remains true if the residue field is quadratic, so it does not require $p\equiv1\bmod 2m$.

At that choice and place the flag contact from the 30th root has full valuation $v$: tame Hensel gives a 30th root of $\xi/A^u$ close to 1 at depth $v$ in the unramified local extension, and its quotient with $z$ is one of the 30 fixed flag parameters. The first jet has depth at least $v-1$. Set $w_v=c_v=v\log p$ and $d_v=c_v/2$, as in the 30-fold calculation (here the subscript on place data denotes the place, not the valuation). All other places can be inactive. For $p\nmid 60m_1a$, the root in an inactive chart is an unramified unit. At the finitely many other primes use the rational-binomial jet bound from the same calculation, now for the equation with exponent $60m_1$ and $z$ or $1/z$ integral. Its loss after normalizing by $R$ is at most $(1+v_p(60m_1))\log p$ per such prime, totaling $O_a(\log m)$. The coordinate change uses only the original fixed flag matrix over $K_0$.

For each chosen $\xi$, put $W_\xi=\sum_v n_v w_v$ with the local normalizing weights $\sum_{v\mid p}n_v=1$. This is $O_a(H)$ because $W_\xi$ is bounded by the total unaveraged log mass of the matching contacts of $A^u-\xi$: at every archimedean embedding this element has log absolute value at most $H+O(1)$, and it is integral. For $W_\xi\ge H/2$ the wedge stability bound is $W_\xi/2-h_{\rm sp}-(\log2)/2\gg H$, as in the comparison; the opposite case already gives $Q_4W_\xi<H/15$. The same local gain and frame inequality therefore give
$$
Q_4 W_\xi\le H/15+O_a(\log m),\qquad Q_4=1-\sqrt{13}/4,
$$
using $e^{-H/30}W_\xi=O(1)$. Average over the $\varphi(m_1)$ roots in the selected lower sector. At each active place exactly one root matches, and its valuation is the full upper-sector valuation. Denoting by $W_{\rm prim}(M_\pm)$ the log mass of primitive factors of valuation at least two gives
$$
W_{\rm prim}(M_\pm)\le
b\frac{\varphi(m)}2\log a+
O_a(\varphi(m)/\log m).
$$

Imprimitive factors of $\Phi_m(a)$ have log mass $O_a(\log m)$ by cyclotomic lifting, so subtracting both kinds of factors proves the simple-mass bound. Since the primitive primes lie in $1\bmod m$, Brun–Titchmarsh bounds their available log mass through $C\varphi(m)^2\log a$ by $(4C+o(1))\varphi(m)\log a$. This proves both simple-prime claims and the square-witness bound follows by dividing repeated mass by at least two.

For $a=2$, the family is $m=4d$ with $d$ odd. At $d=r$ odd prime, take $\xi_0=\zeta_8\zeta_r$. The two sectors use the pairs of eighth roots $\{\zeta_8,\zeta_8^{-1}\}$ and $\{-\zeta_8,-\zeta_8^{-1}\}$, each multiplied by all nontrivial $r$-th roots. If the trivial $r$-th root is included, each product becomes one Sophie Germain half $2^r\pm2^{(r+1)/2}+1$, by the identity $\prod_{j=0}^{r-1}(A-t\zeta_r^j)=A^r-t^r$. The trivial-root contributions themselves are 1 and 5 respectively. Thus the estimate gives, for each half, a distinct simple primitive prime larger than $0.1r^2$ for all sufficiently large odd prime $r$. The sectors cover arbitrary odd composite $d$ as well. This matters when $\varphi(d)/d$ tends to zero: the [general effective-abc repeated-mass bound](effective-abc-high-square-witnesses.md) can be larger than an individual half in that range.

## A direct split for odd fourth-power shifts

For fixed odd positive $k$ and $x=2^j$, one also has
$$
2^{4j+2}+k^4=((k-x)^2+x^2)((k+x)^2+x^2)=N(k-(1+i)x)N(k+(1+i)x).
$$
The halves are odd and coprime, since their difference is $4kx$ and neither odd half has a prime factor dividing $kx$. Apply the direct frame to $X=\pm(1+i)x/k$, $z^{30}=-1/X$. Then $X/\bar X=i$ and $z^{120}=X^{-4}\in\mathbb Q$. The additional finite pole height and inactive losses at $p\mid k$ are $O_k(1)$. Each odd prime dividing a half splits in $\mathbb Q(i)$ and has exactly one matching Gaussian place, since the integer norm coordinates are coprime. At a wild $p\mid30$ with valuation $j_p\ge3$, the rational local value $-1/X$ has a 30th root by the same Hensel argument as in the 30-fold note: contact drops to $j_p-1$, jet depth is still at least half the reduced contact, and the bounded dropped mass is absorbed. At the remaining primes use the same tame calculation. Thus the halves each satisfy $W\le b\log N(k\pm(1+i)x)+O_k(1)$. Every squared prime in $2^{4j+2}+k^4$ consequently obeys the same cap $(b/4)\log(2^{4j+2}+k^4)+O_k(1)$. There is no primitive-rank claim for general $k$.

For the prime rows in the preceding example, this direct calculation with $k=1$ yields the stronger additive error $O(1)$ in the square-witness bound: $\log p\le (b/4)\log(2^{2r}+1)+O(1)$. It does not exclude such a witness.
