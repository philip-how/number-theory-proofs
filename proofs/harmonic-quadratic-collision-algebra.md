# Uniform short-block harmonic range through a quadratic collision algebra

30 December 2026. AI-assisted proof note. This improves the ordinary-harmonic very-short-block cutoff from the [common-factor resultant argument](harmonic-arbitrary-anchor-private-ideal-girth.md) (which uses $p\gg H^8$) to $p\gg H^6$, without any rational-anchor restriction. The use of reciprocal collision polynomials is related to Bourgain–Garaev [arXiv:1211.4184, §9.4](https://arxiv.org/abs/1211.4184); the coefficient-span argument and private-prime construction are the approach here. It is a localized scalar range estimate, not fixed-shift squarefree infinitude. No priority claim.

**Theorem.** There are absolute constants $C,c>0$ such that, for a prime $p$, integers $M,H$ with $M\ge0$, $M+H<p$, $H\ge3$, and $p>CH^6$, the ordinary harmonic sums $H_1(n)=\sum_{j=1}^n j^{-1}\in\mathbb F_p$ satisfy

$$|\{H_1(M),\ldots,H_1(M+H)\}|\ge c(H/\log H)^{2/3}.$$

The estimate is uniform in the location of the block, even if $M$ has no small rational anchor.

## 1. A private-large-prime lemma for moving integer polynomials

Fix constants $d,B,D\ge1$. Let $F\in\mathbb Z[X]$ be primitive, of degree $d$, with coefficient height $O(H^B)$. Let $E\ne0$ be an integer of absolute value $O(H^D)$. All constants below may depend on these fixed bounds. There exists a contiguous set $J\subseteq\{1,\ldots,H\}$ of $L\asymp H$ indices and $\gg H/\log H$ labels $i\in J$ such that $F(i)\ne0$ and some prime $q>L$, $q\nmid E$, divides $F(i)$.

Remove the neighborhoods of radius $\rho H$ around the real parts of all $d$ complex roots of $F$, for a sufficiently small constant $\rho>0$ depending only on $d$. There is a remaining interval of length $\gg_d H$, on which every root is at distance at least $\rho H$. Choose a subinterval $J$ of $L=\lfloor\delta H\rfloor$ consecutive integers inside it, where $\delta>0$ is a small fixed constant to be chosen. The leading coefficient has absolute value at least one, so

$$(\rho H)^d\le |F(i)|\le Y\ll H^{B+d},\qquad i\in J.$$

For a prime $q\le L$, factor $F=a\prod_{j=1}^d(X-\xi_j)$ over an algebraic closure of $\mathbb Q_q$, with $v_q(q)=1$. The multiplicativity of the nonarchimedean Gauss norm and primitivity at $q$ imply

$$v_q(a)+\sum_j\min(v_q(\xi_j),0)=0.$$

For integer $i$, the nonintegral roots cancel this leading-coefficient valuation and all remaining root valuations are nonnegative. For an integral root $\xi$ and real $t>0$, two integers with $v_q(i-\xi)\ge t$ are congruent modulo $q^{\lceil t\rceil}$. Hence at most $L/q^{\lceil t\rceil}+1$ of the indices qualify. Each valuation is at most $\log Y/\log q$ since their nonnegative sum is $v_q(F(i))$. Integrating these counts gives

$$\sum_{i\in J}v_q(F(i))\log q\le dL\frac{\log q}{q-1}+d\log Y.$$

Summing over $q\le L$ and using the elementary prime estimates $\sum_{q\le L}\log q/(q-1)=\log L+O(1)$ and $\pi(L)\ll L/\log L$ gives a bound $dL\log L+C_{d,B}L$ for all sufficiently large $H$. The constant can be chosen independently of the fixed $\delta$, since $\log L\ge\frac12\log H$ eventually. Choose $\delta$ so small that $d\log(\rho/\delta)>C_{d,B}+3$. Comparing with total log mass at least $dL\log(\rho H)$, the prime factors exceeding $L$ account for at least $2L$ log mass.

Only $O_D(1)$ primes $q>L$ divide $E$ (for large $H$), and the primitive polynomial is nonzero modulo each such $q$. It has at most $d$ roots modulo $q$, each encountered at most once in $J$. Delete these $O_{d,D}(1)$ bad labels, of total log mass $O(\log H)$. The surviving large-prime log mass is at least $L$, each label contributing at most $\log Y=O_{d,B}(\log H)$. This proves the lemma, including varying polynomial coefficients and excluded primes. The same proof works for degree one and with no excluded primes.

## 2. The low-dimensional collision space

Each transition index $i\in\{1,\ldots,H\}$ has increment $(M+i)^{-1}$ modulo $p$, and these increments are all distinct. For an alternating four-cycle we only need disjoint pairs of distinct indices $i,j$ and $k,l$ with

$$(M+i)^{-1}+(M+j)^{-1}=(M+k)^{-1}+(M+l)^{-1}.$$

Put $s=i+j,\ u=ij,\ t=k+l,\ v=kl$. Clearing denominators, this is $P(M)=0\pmod p$ with

$$P(X)=A X^2+B X+C_0,\qquad A=t-s,\quad B=2(v-u),\quad C_0=sv-tu.$$

The polynomial is nonzero: $A=B=0$ would force both symmetric functions of the two pairs equal. Its coefficients are respectively $O(H),O(H^2),O(H^3)$.

Consider the rational span of the coefficient vectors of every such modular collision. Three independent vectors would have determinant a nonzero integer of magnitude $O(H^6)$, yet divisible by $p$ since the vectors annihilate $(M^2,M,1)$ modulo $p$. With the stated absolute cutoff this is impossible. Hence the span has dimension at most two. If it is zero there are no colliding pairs and we may keep every label.

Otherwise there is a primitive nonzero integer vector $w=(w_2,w_1,w_0)$, annihilating all collision coefficient vectors, satisfying

$$w_0\ne0,\qquad |w_0|\ll H^3,\quad |w_1|\ll H^4,\quad |w_2|\ll H^5.$$

In dimension two take the cross product of independent rows and divide by its content. The orders are the $2\times2$ determinant bounds. If the last coordinate were zero, the first two coefficient columns would be dependent; a nonzero integer combination eliminating both would give a nonzero constant of magnitude $O(H^5)$, divisible by $p$, a contradiction. Explicitly eliminate via the first column when it is nonzero, and otherwise the second. In dimension one the vector $(A,B,C_0)$ has $A$ or $B$ nonzero, so solve $A w_2+B w_1+C_0 w_0=0$ with $w_0=A$ or $B$, using the corresponding other coordinate and setting the remaining one zero; divide by its content.

Put $U=w_1/w_0,\ W=w_2/w_0$, and

$$\Delta=w_1^2-w_0 w_2,\qquad D_0=U^2-W=\Delta/w_0^2,\qquad x_i=i+U.$$

The collision condition $A w_2+B w_1+C_0 w_0=0$ says

$$(s+2U)(v-W)=(t+2U)(u-W).$$

Using $x_i x_j=ij+U(i+j)+U^2$, it is equivalent to

$$(x_i+x_j)(x_k x_l+D_0)=(x_k+x_l)(x_i x_j+D_0).\tag{1}$$

Thus a rational two-dimensional annihilator has converted every possible modular collision into a relation inside a fixed quadratic algebra, not necessarily a characteristic-zero lifted modular root.

## 3. Elimination of all four-cycles

If $\Delta=0$, then $W=U^2$, and every collision polynomial satisfies $P(U)=0$. Remove at most one pole $U+i=0$. By the private-large-prime lemma for the primitive linear denominator $bi+a$ ($U=a/b$ in lowest terms, $b>0$), choose $\gg H/\log H$ indices from one subinterval with a prime $q>L$ dividing its denominator. Such a prime cannot divide $b$, and it divides no other denominator in the subinterval because their differences are $b(i-j)$, $0<|i-j|<L$. Therefore on the chosen labels a nontrivial rational signed reciprocal relation is impossible: the term with a private denominator prime has uniquely negative valuation. Every modular pair collision would have become such a relation at $U$, so there are none.

If $\Delta\ne0$, set $a_i=w_0 i+w_1$ and use the field $K=\mathbb Q(\sqrt\Delta)$ (take $K=\mathbb Q$ if $\Delta$ is a nonzero rational square). Consider

$$R_i=\frac{a_i+\sqrt\Delta}{a_i-\sqrt\Delta}.$$

Delete the at most two indices at which a numerator or denominator vanishes. By cross multiplication, (1) is exactly $R_iR_j=R_kR_l$: write $a_i/w_0=x_i$, and expand the product of two factors $x_i\pm\sqrt\Delta/w_0$. Since $\sqrt\Delta\ne0$, equality of cross products cancels to (1). Every original collision implies this equality, including when either pair sum is zero.

The integral polynomial $F_0(i)=w_0 i^2+2w_1 i+w_2$ has degree two and content $g\le2$, because $w$ is primitive. Moreover

$$a_i^2-\Delta=w_0 F_0(i).$$

Use the lemma for $F=F_0/g$ and $E=2w_0\Delta$, of sizes bounded by fixed powers of $H$. It gives a set of $J_0\gg H/\log H$ labels in one interval of length $L\asymp H$, each with a chosen prime $q>L$, $q\nmid E$, dividing $F_0(i)$. In the nonsquare case some prime ideal $\mathfrak q$ of $K$ over $q$ divides $a_i+\sqrt\Delta$, by its norm. It does not divide the other sign since $q\nmid 2\Delta$. In the rational square case, $q$ divides exactly one of the two signs, so use the $q$-adic valuation with the corresponding nonzero sign.

For the chosen prime ideal (or rational prime) of a label $i$, each sign of $a_j\pm\sqrt\Delta$ can be divisible for at most one $j$ in the entire interval. Otherwise it would divide $w_0(j-j')$, contradictory to $q\nmid w_0$, $0<|j-j'|<L<q$. One sign already accounts for $i$; hence at most one other label can have nonzero valuation of $R_j$ at the chosen prime. Make a directed graph from each label to that other label if present among the chosen labels. Its outdegree is at most one; the underlying simple graph is 3-colorable (each induced subgraph has at most as many edges as vertices and thus has a vertex of degree at most two). One independent color class has size at least $J_0/3$. Each of its labels now has a private nonzero prime valuation of $R_i$, so no equality $R_iR_j=R_kR_l$ on distinct labels is possible. This eliminates all original modulo-$p$ four-cycle relations on the color class.

## 4. Range bound

Let $K_0$ be the number of actual values in the harmonic block. Form a bipartite graph with two copies of this value set; each selected transition gives one edge from $H_1(M+i-1)$ on the left to $H_1(M+i)$ on the right. Distinct increments make the graph simple. Any four-cycle gives an equality of the sums of increments on opposite edges, with four distinct transition labels. The preceding argument excludes it for a set of $J_1\gg H/\log H$ transitions. In a simple bipartite graph without four-cycles, two vertices on the left share at most one neighbor. Consequently

$$\sum_{v\text{ on right}}\binom{\deg(v)}2\le\binom{K_0}2,\qquad J_1^2/K_0-J_1\le K_0(K_0-1)$$

by Cauchy--Schwarz. If $J_1\ge 2K_0$ this implies $K_0\gg J_1^{2/3}$, and otherwise the same conclusion is immediate. This proves the theorem.

The proof uses no distribution assumption for primes in varying arithmetic progressions or number fields. It does not imply the same exponent at larger $H$, and a harmonic range bound is not a square-owner exclusion theorem for Erdős #1102.
