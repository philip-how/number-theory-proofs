# Minimal rational adjustment of a factorial to a product of norms

Scope: exact global approximation by positive rational multipliers, and an unconditional asymptotic for fixed fields (conditional uniform asymptotic for moving fields). Application excludes particular actual factorial cofactor profiles, not arbitrary exterior square owners. Erdős #1102 remains open.

Let $F=n!/|c|$, where $c\ne0$ is fixed and $n$ is sufficiently large. Take finite number fields $K_1,\ldots,K_t$, of degrees $d_i$, and positive integral weights $m_i$. Write
$$
 \mathcal A(F)=\min\{\log(ab): a,b\in\mathbb Z_{>0},\ (a,b)=1,\quad
 (a/b)F=\prod_i |N_{K_i/\mathbb Q}(\xi_i)|^{m_i},\ \xi_i\in K_i^\times\}.
$$
The minimum exists: one can take $a=1,b=F,\xi_i=1$, and only finitely many pairs have bounded product.

For every rational prime $q$, put
$$
 g_q=\gcd_{i,\mathfrak q\mid q}(m_i f(\mathfrak q/q)),\qquad
 V(F)=\sum_q \operatorname{dist}(v_q(F),g_q\mathbb Z)\log q.
$$
Here the gcd is over prime ideals of all the fields, including at ramified rational primes; $f$ denotes residue degree. Put
$$
 M_i=\max\{1,(4/\pi)^{r_2(K_i)}d_i!d_i^{-d_i}\sqrt{|\Delta_{K_i}|}\}.
$$

**Theorem 1 (all-prime exact bounds).** For every positive integer $F$,
$$
 V(F)\le \mathcal A(F)\le V(F)+\sum_i m_i\log M_i.
$$

Proof. The valuation of an absolute field norm at $q$ is the sum of the valuations of the element at the prime ideals above $q$, weighted by their residue degrees. For any admissible reduced multiplier (a/b), its valuation at $q$ therefore shifts $v_q(F)$ to a member of $g_q\mathbb Z$. Since $\log(ab)=\sum_q|v_q(a/b)|\log q$, this gives the lower bound without any exclusions of ramified primes.

For the upper bound choose a nearest integer multiple $z_q\in g_q\mathbb Z$ to $v_q(F)$ (choose either in a tie, and zero when $v_q(F)=0$). The positive rational number $T=\prod q^{z_q}$ is obtained from $F$ by a multiplier of logarithmic height exactly $V(F)$. By the definition of gcd, choose integers $u_{i,\mathfrak q}$ with $\sum_{i,\mathfrak q\mid q}m_i f(\mathfrak q/q)u_{i,\mathfrak q}=z_q$, taking all zero outside the finite support. Form the fractional ideals $I_i=\prod_{q,\mathfrak q\mid q}\mathfrak q^{u_{i,\mathfrak q}}$. Their positive rational ideal norms satisfy $\prod_i NI_i^{m_i}=T$. By Minkowski's ideal class bound every ideal class of $K_i$ has an integral representative $J_i$ of norm at most $M_i$; take one in the class of $I_i$. Then $I_i/J_i=(\xi_i)$ for some nonzero element, so
$$
 \prod_i |N\xi_i|^{m_i}= T/\prod_i(NJ_i)^{m_i}.
$$
The logarithmic height of a product of positive rational numbers is at most the sum of their logarithmic heights: writing the products as a quotient and reducing can only decrease numerator times denominator. Thus the displayed value has an admissible multiplier from $F$ of height at most $V(F)+\sum_i m_i\log M_i$. This proves the assertion. If every field has class number one, the upper construction takes all $J_i=\mathcal O_{K_i}$ and gives the exact equality $\mathcal A(F)=V(F)$. In general it does not say an individual multiplier satisfying local valuations is globally realizable; the bounded class correction is essential. No Hasse norm principle is used.

## Asymptotic norm-adjustment cost

Let $L$ be the joint normal closure of the fields, $G=\operatorname{Gal}(L/\mathbb Q)$, acting on the disjoint union of the sets $\Omega_i=\operatorname{Hom}(K_i,L)$. For $\sigma\in G$, define
$$
 g(\sigma)=\gcd_{i,\gamma\text{ a cycle of }\sigma|_{\Omega_i}}(m_i |\gamma|).
$$
Let $\delta_g=|\{\sigma\in G:g(\sigma)=g\}|/|G|$ and
$$
 \Lambda_g=\sum_{j\ge1}\frac{\operatorname{dist}(j,g\mathbb Z)}{j(j+1)},\qquad
 \lambda(G)=\sum_g\delta_g\Lambda_g.
$$
All these indices are bounded by the largest weighted degree, and the series converge absolutely. In particular $\Lambda_1=0$.

**Theorem 2.** For fixed fields and weights, as $n\to\infty$,
$$
 \mathcal A(n!/|c|)=n\lambda(G)+o(n).
$$
The same statement holds uniformly for moving families with the number of fields, degrees and weights bounded by a fixed constant, under all-Dedekind-zeta ERH and the discriminant budget
$$
 \left(\sum_i\log(2|\Delta_{K_i}|)\right)\log^2 n=o(\sqrt n).
$$
The group and coefficient may then vary with $n$.

Proof. The Galois action on the union of the embedding sets is faithful, hence $[L:\mathbb Q]\le\prod_i d_i!$. Also
$$
 \log|\Delta_L|\ll_D\sum_i\log(2|\Delta_{K_i}|),
$$
where $D$ bounds the family parameters. Indeed tensor the integer rings $\mathcal O_{K_i}$, using $d_i$ copies for each $i$. The rational tensor algebra decomposes into number fields; the component corresponding to a tuple containing every embedding of every $K_i$ is $L$, since the images generate $L$. The tensor integer lattice is integral and full, so its discriminant is divisible by the product of the absolute discriminants of the components (square of the lattice index). Kronecker product trace determinants bound its logarithm by a constant depending only on $D$ times the sum of logarithms of the original discriminants.

For any unramified $q$ in $L$, the Frobenius permutation cycles on $\Omega_i$ have lengths equal to the residue degrees of $q$ in $K_i$; hence $g_q=g(\mathrm{Frob}_q)$. In the interval
$$
 n/(j+1)<q\le n/j
$$
with $j\le B$ for fixed $B$, eventually $q>\sqrt n$ and $q\nmid c$, so $v_q(F)=j$. Chebotarev gives, for every conjugacy-stable subset with density $\delta_g$,
$$
 \sum_{n/(j+1)<q\le n/j,\,q\text{ unramified},\,g_q=g}\log q
 =\delta_g\frac{n}{j(j+1)}+o(n).
$$
For fixed fields this is unconditional. For moving bounded-degree fields, the conditional effective Chebotarev theorem of Lagarias and Odlyzko gives the requisite uniform estimate under the displayed discriminant budget: even the bound $O_D(\sqrt n\log n(\log|\Delta_L|+\log n))$ is $o(n)$. There are only boundedly many classes/subsets. The all-number-field Dedekind ERH input here is the same named input as in the repository's [root-covering notes](factorial-root-covering-valuation-mass.md); the moving assertion is conditional on that input. Ramified primes contribute at most $O_D(\log|\Delta_L|)=o(n)$ to $V$, by the discriminant product bound. The primes $q\le n/(B+1)$ contribute $O_D(n/(B+1))$, since distance to $g\mathbb Z$ is at most $g/2$ and Chebyshev's theta bound applies; this also handles prime powers in factorial valuations and primes dividing $c$. The series tail has the same uniform bound $O_D(1/B)$. Summing finitely many intervals first, then letting $B\to\infty$, gives $V(F)=n\lambda(G)+o(n)$. The Minkowski correction in Theorem 1 is $O_D(1+\sum\log|\Delta_{K_i}|)=o(n)$, completing the proof.

For any nontrivial $g$, $\Lambda_g\ge\log 2$. Indeed $\Lambda_2=\sum_{j\text{ odd}}1/(j(j+1))=\log 2$; for $g=3$ the terms indexed 1,2,4 give $1/2+1/6+1/20=43/60>\log 2$, and for $g\ge4$ terms 1,2 give $1/2+2/6=5/6$. Thus any group element with $g(\sigma)>1$ yields $\lambda(G)\ge\log 2/|G|$. For a single field $K$ of degree $d>1$ with weight 1, existence follows from the Fein–Kantor–Schacher theorem: every finite transitive permutation group of degree greater than one has a fixed-point-free element of prime-power order. Its cycles all have lengths divisible by that prime. As the faithful transitive group has order at most $d!$, $\lambda(G)\ge(\log 2)/d!$. For a Galois field the action is regular, so $g(\sigma)=\operatorname{ord}(\sigma)$ and $\lambda(G)\ge(1-1/d)\log 2$. Conversely for a family of unweighted fields of coprime degrees the cycle gcd is 1 for each element, because it divides every degree. There is then no leading-order obstruction; Theorem 1 still provides the discriminant-scale upper bound. For example, for any quadratic field the coefficient is $(\log 2)/2$, independently of the discriminant (with the stated fixed or moving hypotheses). For a single unweighted field with $G=S_d$, the probabilities are explicitly computable: if $m\mid d$, the fraction of permutations whose cycle lengths are all multiples of $m$ is $(1/m)_{d/m}/(d/m)!$, where $(x)_k=x(x+1)\cdots(x+k-1)$; it is zero otherwise. This follows from the standard permutation cycle exponential generating function $\exp(\sum_{k\ge1}x^{mk}/(mk))=(1-x^m)^{-1/m}$. Möbius inversion on divisors of $d$ therefore yields each $\delta_g$. For prime $d$ only the $d$-cycles contribute, giving $\lambda(G)=\Lambda_d/d$. For even $d$, the all-even-cycle event gives $\lambda(G)\ge (1/2)_{d/2}\log 2/(d/2)!\sim\sqrt{2/(\pi d)}\log 2$. These claims concern minimal rational adjustment, not arbitrary individual norms.

References: Fein, Kantor and Schacher, *Relative Brauer groups II*, J. reine angew. Math. 328 (1981), Theorem 1, [author-hosted original](https://pages.uoregon.edu/kantor/PAPERS/BrauerGroups.pdf). Lagarias and Odlyzko, *Effective versions of the Chebotarev density theorem*, 1977, [original paper](https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko-dyslexic.pdf).

## Application to actual factorial cofactors

Fix a positive exterior prime power $p^e\mid F+s$, with $s\in\{-1,1\}$, and $Q=(F+s)/p^e$. Suppose an actual profile is specified by
$$
 Q=A(Y)/J,\qquad A\in\mathbb Z[T],\ J>0,\ Y\in\mathbb Z.
$$
Put $P(T)=p^e A(T)-sJ$, so $P(Y)=JF$. Let $d=\deg A>0$ and $a_P\ne0$ be the leading coefficient of $P$. Factor $P=c_0\prod_i G_i^{m_i}$ into irreducible primitive integral polynomials, and let $K_i=\mathbb Q(\alpha_i)$ with $G_i(\alpha_i)=0$. Since $G_i(Y)/\operatorname{lc}(G_i)=N_{K_i/\mathbb Q}(Y-\alpha_i)$, the actual profile implies the exact positive rational product norm identity
$$
 \frac{JF}{|a_P|}=\prod_i|N_{K_i/\mathbb Q}(Y-\alpha_i)|^{m_i}.
$$
Thus $\mathcal A(F)\le\log(J|a_P|)$ for these fields (with the norm-adjustment notation of Theorem 1). In particular
$$
 \log(J|a_P|)\ge V(F).
$$

If $d\nmid e, p>d, p\nmid J\operatorname{lc}(A)$, then the Newton polygon of $P$ at $p$ consists of one edge of positive slope $e/d$ (plotting degree horizontally and valuation vertically): the constant term is a $p$-adic unit, the leading coefficient has valuation $e$, and every interior coefficient valuation is at least $e$. Each root has valuation $-e/d$ with denominator $r=d/\gcd(d,e)>1$. The joint splitting field of the squarefree part has degree at most $d!$, so $p>d$ makes its local inertia tame and cyclic. Every inertia orbit of roots has length a multiple of $r$: the product of the roots in one such orbit belongs to the fixed field of inertia, which is unramified over the base local field, and its valuation is the orbit length times $-e/d$, an integer. A generator of inertia therefore has cycles all divisible by $r$ across every root set, so $g(\sigma)\ge r>1$. The total number of distinct roots is at most $d$, and the Galois group has order at most $d!$. Consequently $\lambda(G)\ge(\log 2)/d!$.

For fixed $d,e$, such profiles with $\log(J|a_P|)=o(n)$ and fixed factor fields are excluded for sufficiently large $n$. For bounded-degree moving factor fields the same conclusion follows under the named ERH and discriminant budget in Theorem 2. More explicitly, the profile must pay a logarithmic multiplier cost at least $(\log 2/d!-o(1))n$. This permits reducible profiles with multiplicities, and measures only the field discriminants rather than requiring small polynomial factor coefficients. It does not require or establish that arbitrary actual square owners admit any such small-multiplier norm profile. In particular no fixed-shift squarefree infinitude is implied.
