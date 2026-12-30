# High-girth factorial and harmonic blocks over arbitrary large moduli

30 December 2026. AI-assisted partial proof. Extends the common-factor argument of [arbitrary-anchor harmonic private-ideal girth](harmonic-arbitrary-anchor-private-ideal-girth.md) to arbitrary moduli and to multiplicative factorial blocks. The main new point is that **a common characteristic-zero factor**, not a common factor that vanishes at the modular anchor, suffices. The reciprocal collision-polynomial idea is related to Bourgain–Garaev [arXiv:1211.4184, §9.4](https://arxiv.org/abs/1211.4184); the distinct-value conclusions here use private prime ideals and the high-girth walk construction. No priority claim.

**Theorem.** Let $r\ge2$ and $s\ge1$ be fixed, $H\ge3$, $M\ge0$, and $Q\ge2$ an integer such that $\gcd(M+i,Q)=1$ for $1\le i\le H$. For $0\le j\le H$ define block sums and block products modulo $Q$ by

$$S_s(j)=\sum_{i=1}^{j}(M+i)^{-s},\qquad T(j)=\prod_{i=1}^{j}(M+i).$$

There are constants depending only on the fixed parameters such that:

1. If $Q>C_r H^{r^2-1}$, then $|\{T(j):0\le j\le H\}|\gg_r(H/\log H)^{r/(r+1)}$.
2. If $Q>C_{r,s} H^{((2r-1)s)^2-1}$, then $|\{S_s(j):0\le j\le H\}|\gg_{r,s}(H/\log H)^{r/(r+1)}$.

The first assertion applies to the actual factorial values $(M+j)!\bmod p^e$ whenever $p>M+H$ and $p^e>C_r H^{r^2-1}$, since multiplication by the unit $M!$ preserves cardinality. For example, modulo $p^2$ it gives $\gg (H/\log H)^{3/4}$ values uniformly on every block below $p$ with $H<c p^{1/4}$. Modulo $p$ it gives $\gg(H/\log H)^{2/3}$ for $H<c p^{1/3}$. These are short-block range bounds, not estimates for a specified residue or fixed-shift squarefree infinitude.

## 1. Collision polynomials and a common factor at arbitrary modulus

Consider all potential collisions involving disjoint sets of distinct transition labels of equal size $1\le k\le r$. Size one cannot occur for products because $Q>H$; for harmonic powers it is included to ensure simple graph edges.

For products, if the two products of labels $M+i$ agree modulo $Q$, then $P(M)\equiv0\pmod Q$ for the integer polynomial

$$P(X)=\prod_{i\in I}(X+i)-\prod_{i\in J}(X+i),\qquad |I|=|J|=k.$$

The polynomial is nonzero by uniqueness of roots, degree at most $k-1$, and coefficient height of $P(HY)$ is $O_r(H^k)$. Here and below $Y$ is a formal variable.

For sums, write the collision as $\sum_{i\in I\cup J}c_i(M+i)^{-s}=0\pmod Q$, with $c_i=+1$ or $-1$. Since all labels are units, clearing denominators gives $P(M)\equiv0\pmod Q$ with

$$P(X)=\sum_{i\in I\cup J}c_i\prod_{j\in (I\cup J)\setminus\{i\}}(X+j)^s.$$

It is nonzero by evaluating at $X=-i$ for one of the distinct labels. Its leading degree cancels because $\sum_i c_i=0$, so it has degree at most $(2k-1)s-1$. The coefficient height of $P(HY)$ is $O_{r,s}(H^{(2k-1)s})$.

Thus in either problem, setting $A=r$ or $A=(2r-1)s$ respectively, the whole finite family $\mathcal P$ of actual modular collision polynomials has degree at most $A-1$, and each scaled polynomial $P(HY)$ has height $O_{r,s}(H^A)$. If there are no collisions, retain all labels and skip to the graph step. A nonzero constant collision is impossible when $Q>C H^{A^2-1}$.

Suppose that $\mathcal P$ is nonempty and its gcd over $\mathbb Q$ is one. Choose $P_0$ in it. For each distinct irreducible factor of $P_0$, choose a member $P_j$ of the family not divisible by that factor. At most $A-1$ such members suffice. There is a bounded integer linear combination $V=\sum_j\lambda_jP_j$ sharing no irreducible factor with $P_0$: for each factor, the forbidden coefficient vectors lie in a proper rational linear subspace (the kernel of the nonzero linear map into the quotient by that factor). In a grid of side $A$ each such subspace contains at most a fraction $1/A$ of the grid points, so at most $A-1$ such subspaces do not exhaust the grid. Hence we may choose all coefficients in $\{0,\ldots,A-1\}$. In particular $V\ne0$, $V(M)\equiv0\pmod Q$, $\deg V\le A-1$, and $V(HY)$ has the same height bound as the original family.

If $V$ is constant this is already a contradiction. Otherwise, for $m=\deg P_0$ and $n=\deg V$, the nonzero integer resultant satisfies

$$|\operatorname{Res}(P_0,V)|=H^{-mn}|\operatorname{Res}(P_0(HY),V(HY))|\ll_{r,s}H^{A(m+n)-mn}\le O_{r,s}(H^{A^2-1}).$$

The height bound here follows directly from the Sylvester determinant of fixed size. The last inequality follows because the exponent is increasing in each degree for $1\le m,n\le A-1$. The integer Bézout identity expressing the resultant as an integer-polynomial combination of $P_0,V$, evaluated at $M$, shows that it is divisible by $Q$. This contradicts the chosen cutoff. Therefore the whole collision family has a nonconstant common primitive irreducible factor $h\in\mathbb Z[X]$. Its degree is bounded, and its height is $O_{r,s}(H^A)$ by the usual fixed-degree factor-height bound (or by multiplicativity of Mahler measure applied to an individual polynomial).

This argument does not require $h(M)=0\pmod Q$. In particular it works when $Q$ is a prime power and the modular contact depths of the individual factors are unknown.

## 2. Almost-linear label selection with private prime ideals

Let $\theta$ be a root of $h$, and $a$ its leading coefficient. Apply the elementary moving-polynomial lemma of [quadratic collision algebra, §1](harmonic-quadratic-collision-algebra.md#1-a-private-large-prime-lemma-for-moving-integer-polynomials) to the primitive polynomial $F(i)=h(-i)$ with excluded integer $E=a$. This yields a contiguous interval of length $L\asymp H$ with $\gg_{r,s}H/\log H$ labels $i$ such that $h(-i)\ne0$ and a selected prime $q_i>L$, $q_i\nmid a$, divides $h(-i)$.

At primes above $q_i$ in $\mathbb Q(\theta)$, the element $\theta$ is integral locally, because its primitive polynomial has leading coefficient a local unit. Also

$$N_{\mathbb Q(\theta)/\mathbb Q}(\theta+i)=(-1)^{\deg h}h(-i)/a.$$

Thus at least one prime ideal above $q_i$ divides $\theta+i$. This ideal cannot divide any other $\theta+j$ in the interval: otherwise it divides the nonzero rational integer $i-j$, forcing $q_i\mid i-j$ even though $|i-j|<L<q_i$. All other $\theta+j$ are integral at this prime ideal. Each selected label therefore has a private strictly positive valuation. For rational $\theta$ the same argument uses the rational prime valuation directly.

Every product collision among selected labels would give an equality of their products at $X=\theta$, because $h$ divides its collision polynomial. This is impossible by the private valuation of any one of its labels. The same argument for the reciprocal-power sums uses uniquely negative valuation of the selected summand, with all other summands integral at its private prime ideal. No poles occur, since $h(-i)\ne0$ on the selection. Every collision of length at most $2r$ has thus been excluded.

## 3. The high-girth walk

Take two copies of the value set of the actual modular sums or products. Introduce an edge between the previous value in the first part and the next value in the second part for each selected transition. The size-one collision exclusion for harmonic powers proves the selected increments distinct. Products have distinct transition ratios because $Q>H$. Thus the graph is simple.

An even cycle of length at most $2r$ gives an equality of the sums, or respectively the products, of the distinct alternate labels by canceling its adjacent endpoint values. This is precisely an excluded collision. For the resulting bipartite graph of two parts of size $K$ and $J\gg H/\log H$ edges, the [irregular Moore bound](https://web.math.princeton.edu/~nalon/PDFS/ahl1.pdf) for girth greater than $2r$ gives $K\ge (J/K-1)^r$ if $J/K\ge2$. Otherwise $K>J/2$. In either case $K\gg J^{r/(r+1)}$, giving both assertions. The previous [physical-label factorial high-girth results](factorial-prime-power-high-girth.md) remain stronger in their larger-interval or sufficiently high-lift regimes.

For ordinary harmonic sums ($s=1,r=2$), the separate [quadratic collision algebra](harmonic-quadratic-collision-algebra.md) lowers the required modulus to $Q>C H^6$: its determinant and modular polynomial steps use only divisibility by $Q$, the magnitude bound, and invertible distinct labels, not primality. Its remaining private-prime proof is characteristic zero. This is again a statement about cardinality of a range, not exclusion of an arbitrary singleton owner.
