# Squarefree values of \(2^n+1\): exact order-rank reductions

Put $F_s=2^{2^s}+1$. A repeated prime factor of a Fermat seed is a base-2 Wieferich prime, as in [Warren and Bray (1967)](https://msp.org/pjm/1967/22-3/pjm-v22-n3-p15-p.pdf). On the slice $n=2^s u$ with $u$ odd, $F_s$ always divides $2^n+1$. Thus a nonsquarefree $F_s$ eliminates the slice. Suppose for the rest of the slice argument that $F_s$ is squarefree.

For an odd prime $p$ dividing some term in the slice, write $\operatorname{ord}_p(2)=2^{s+1}d_p$ with $d_p$ odd. Then $p\mid2^n+1$ precisely when $d_p\mid u$. In that case the lifting-the-exponent formula gives
$$
v_p(2^{2^s u}+1)=v_p(2^{2^s d_p}+1)+v_p(u/d_p).
$$
The first term is at least two precisely when $p$ is a base-$2$ Wieferich prime. In fact, writing $p-1=2^{s+1}d_p m$ with $p\nmid m$ shows that first valuation equals $v_p(2^{p-1}-1)$. Also $p\nmid d_p$. Consequently the square-witness exponent set is exactly the union of multiples, restricted to odd $u$, of
$$
\mathcal B_s=\{d_p:p\text{ Wieferich}\}\ \cup\
    \{p d_p:p\text{ not Wieferich}\},
$$
where all primes in the union have the indicated dyadic order factor. These moduli are odd; none is one in a squarefree seed slice.

## Density

The [Davenport–Erdős theorem](https://users.renyi.hu/~p_erdos/1936-04.pdf) says that sets of multiples have logarithmic density equal to their lower asymptotic density, and to the supremum of finite-multiple-union densities. This also gives the relative version on odd integers for $\mathcal B_s$. Indeed the even part of a union of odd-modulus multiples is its dilation by two, so the relative logarithmic density on odd integers agrees with the full logarithmic density. Finite unions give the matching lower bound for the relative lower asymptotic density, and partial summation gives the opposite inequality. Taking complements, the squarefree set on this slice has relative logarithmic density equal to its relative upper asymptotic density, both equal to the infimum of finite-square-sieve survival densities. No summability hypothesis is required for this equality.

The ordinary coefficients $p d_p$ satisfy $\sum_p 1/(p d_p)<\infty$: for fixed $s$, $p\le2^{2^s d_p}+1$ gives $d_p\gg_s\log p$, and $\sum_p 1/(p\log p)$ converges. Their multiples alone leave positive density. To see this, in a finite sieve the prime-adic valuations of the trial integer are independent under uniform residues modulo a common multiple. The events of avoiding multiples of a specified modulus are decreasing in these valuations, so Harris's inequality bounds their joint probability below by the product of their separate probabilities. The infinite product for the ordinary moduli is positive. The same inequality, grouping all ordinary conditions into one event and all Wieferich conditions into another, gives
$$
\delta_{\rm ordinary}\,\delta_{\rm W}\ \le\ \delta_{\rm squarefree}\ \le\ \delta_{\rm W},
$$
where the symbols denote logarithmic survival densities among odd $u$. Thus positivity in a squarefree seed slice is **equivalent** to the Wieferich rank set $\{d_p:p\text{ Wieferich}\}$ not being a Behrend set (its multiples do not have full logarithmic density). In particular convergence of $\sum_{p\ {\rm Wieferich}}1/d_p$ in that slice suffices but is not required.

Over all $n$, the logarithmic density of squarefree values also exists, with value $\sum_{s\ge0}2^{-s-1}\delta_s$, assigning zero to a nonsquarefree seed. The lower asymptotic density of the bad set is at least the same weighted sum of bad slice densities, by retaining finitely many slices and using their individual lower bounds. Partial summation gives the opposite inequality. Thus the full logarithmic density of good exponents is again their upper asymptotic density.

### Ordinary square witnesses become negligible in high dyadic slices

Uniformly for $s\ge2$, the contribution of ordinary square witnesses satisfies
$
 \sum_{p\ {\rm ordinary}}\frac{1}{p d_p}
      \ll \frac{\log(s+2)}{2^s},
 \qquad
 \left(1-O\left(\frac{\log(s+2)}{2^s}\right)\right)\delta_{\rm W}
      \le\delta_{\rm squarefree}\le\delta_{\rm W}.
$
The density statement is for squarefree seed slices, and applies to both logarithmic survival density and upper asymptotic survival density by the preceding argument. It gives no lower bound on $\delta_{\rm W}$ itself.

To prove the sum bound, set $q=2^{s+2}$. Each prime in the slice is $1\bmod 2^{s+1}$ and hence $1\bmod8$, so 2 is a quadratic residue and the order divides $(p-1)/2$. Thus $p\equiv1\bmod q$. The contribution for $p\le q^2$ is bounded using $d_p\ge1$: there is at most one $p$ in $(q,2q]$, and the [Brun–Titchmarsh inequality](https://doi.org/10.1112/S0025579300004708) and partial summation give
$
 \sum_{\substack{2q<p\le q^2\\p\equiv1\bmod q}}\frac1p
 \ll \frac1q\left(1+\int_{2q}^{q^2}\frac{dt}{t\log(t/q)}\right)
 \ll\frac{1+\log\log q}{q}.
$
For a dyadic interval $(P,2P]$ with $P\ge q^2$ put $D=\sqrt P/q$. For each odd $d\le D$ the primes of rank $d$ divide $2^{2^s d}+1$, so at most $O(qd/\log P)$ of them lie in that interval. Their total weight is $O(qD/(P\log P))$. For $d>D$ the weight is at most $1/(PD)$ per prime, and Brun–Titchmarsh gives total $O(1/(qD\log(P/q)))$. Both bounds are $O(1/(\sqrt P\log P))$, which sum to $O(1/(\sqrt Y\log Y))$ for any tail $p>Y\ge q^2$. Finally the union bound gives $\delta_{\rm ordinary}\ge1-\sum_p1/(pd_p)$, and the Harris product inequality above gives the relative bound.

## Infinitude

Infinitude can instead be tested on prime-power rays. In each slice the good odd integers $u$ form a set closed under divisors, since $2^{2^s d}+1$ divides $2^{2^s u}+1$ for $d\mid u$ odd. Such a set is infinite only if it contains infinitely many primes or contains every power of at least one prime: if the prime set were finite and all exponents bounded, it would be finite. Therefore $2^n+1$ is squarefree infinitely often if and only if good exponents of the form $2^s$ or $2^s r^a$ (an odd prime $r$, $a\ge1$) occur infinitely often.

For a squarefree seed and an odd prime $r$, if $r\mid F_s$ then the ray fails starting at $a=1$, by the extra $r$ in the exponent. Otherwise an ordinary prime witness is impossible on the ray: any such modulus $p d_p$ dividing $r^a$ would force $p=r$, $d_p=1$ and $r\mid F_s$. The first bad exponent is exactly the smallest $b\ge1$ for which some base-$2$ Wieferich prime has order $2^{s+1}r^b$, if such a prime exists. This isolates a different obstruction from the density criterion; zero logarithmic density does not imply finiteness.

Neither criterion proves infinitude. If it were established, the two base-two families in [Erdős #1102](https://www.erdosproblems.com/1102) would both fail property P: the translate by $2$ of $2^n-1$ gives $2^n+1$, and the translate by $1$ of $2^n+1$ gives $2(2^{n-1}+1)$.

In fact the two property P questions for base two are equivalent. For every positive shift of $2^n+1$, adding two to that shift gives the corresponding translate of $2^n-1$. Conversely, the shifts $a\ge3$ of $2^n-1$ are translates of $2^n+1$, the shift $a=1$ gives powers of two which are eventually nonsquarefree, and the shift $a=2$ is equivalent to the shift $a=1$ for the plus family by the doubling identity. The same relabeling for $n!\pm1$ leaves one additional condition: the minus family has property P exactly when the plus family does and $n!+1$ is eventually nonsquarefree. There is no corresponding doubling identity for factorials.

## Pruning a possible Wieferich rank cover

Equivalently sample each odd prime valuation independently, with $\Pr(v_p\ge e)=p^{-e}$. A positive-probability event $H$ is hereditary if reducing any of the valuations preserves membership. Write $H_{\mathbb Z}$ for the integers that belong to $H$. For every rank set $B$,
$$
\Pr(\mathrm{avoid}\ B)\ \ge\ \Pr(H)\Pr(\mathrm{avoid}\ (B\cap H_{\mathbb Z})).
$$
Indeed if a vector in $H$ is divisible by a rank, the rank itself belongs to $H_{\mathbb Z}$. Then [Harris's inequality](https://doi.org/10.1017/S0305004100034241) applies to the two decreasing events. Infinite conditions follow by monotone approximation. Thus $B$ is Behrend precisely when its hereditary pruning is Behrend.

For example one can keep only squarefree ranks coprime to any given finite set, since the corresponding hereditary event has positive Euler product. More generally, for weights $w_p\ge0$ with $\sum w_p/p<\infty$, one can impose $\sum_{p\mid u}w_p<\epsilon$ for any $\epsilon>0$. After omitting finitely many primes, Markov's inequality gives positive probability for this restriction. These conditions can all be combined using Harris.

### A largest-prime restriction with a sharp leading constant

For random valuations put $S_z=\sum_{p\le z,\ v_p\ge1}\log p/\log z$ and let $\log_j$ denote the $j$-fold iterated natural logarithm. We have
$$
\limsup_{z\to\infty}\frac{S_z}{\log_3 z/\log_4 z}=1\quad\text{almost surely}. \tag{2}
$$
For the upper bound, independence and $\sum_{p\le z}\log p/p\ll\log z$ give $\log\mathbb E e^{\lambda S_z}\ll\lambda e^\lambda$ for $\lambda\ge1$. Taking $\lambda=\log x-2\log\log x$ gives $\Pr(S_z\ge x)\le\exp(-(1+o(1))x\log x)$, uniformly in $z$. Apply Borel–Cantelli at $z_j=\exp(\exp(\eta j))$ with $x_j=(1+\delta)\log j/\log\log j$. Between adjacent mesh points the numerator is increasing and the denominator changes by a factor $e^\eta$. Taking $\delta,\eta\downarrow0$ proves the upper bound.

For the lower bound, the disjoint prime windows $z_{j-1}<p\le z_j$ give independent counts with mean $\eta+o(1)$ by Mertens. [Le Cam's inequality](https://msp.org/pjm/1960/10-4/pjm-v10-n4-p11-p.pdf) approximates each count by the corresponding Poisson law with error $O(\sum_{p>z_{j-1}}p^{-2})$. By Stirling the probability of at least $(1-\delta)\log j/\log\log j$ selections is at least $j^{-(1-\delta)+o(1)}$. Infinitely many windows achieve this almost surely, and each selected prime contributes at least $e^{-\eta}$ to $S_{z_j}$. Again take $\delta,\eta\downarrow0$.

For large deterministic $Y$, the event $S_z\le(1+\epsilon)\log_3 z/\log_4 z$ for every $z\ge Y$ is hereditary and has positive probability. Every squarefree divisor $d$ of a vector in this event satisfies, for $P=P^+(d)\ge Y$,
$$
\log d/\log P\le(1+\epsilon)\log_3 P/\log_4 P .
$$
The leading constant cannot be reduced below one in a positive-probability bound imposed on all large squarefree divisors: take the products of the selected primes in the lower-bound windows. This describes a restriction on any putative rank cover; it does not assert that the restricted arithmetic ranks are rare.

### A count criterion weaker than reciprocal summability

Suppose that, after discarding nonsquarefree ranks and a reciprocal-summable subfamily, $B$ has at most $O(X(\log\log X)^b/\log X)$ ranks up to $X$, where $b\ge0$. Suppose also that each remaining sufficiently large rank $d$ has
$$
\omega(d)\ge K_0\sqrt{(\log\log d)\log\log\log d},\qquad K_0>\sqrt{2(b+1)} .
$$
Then $B$ is not Behrend.

Write $L_z=\log\log z$. For any $\epsilon>0$, the event that the number of selected primes through $z$ is at most $L_z+\epsilon\sqrt{L_z\log L_z}$ for all $z\ge Y$ is hereditary and has positive probability for sufficiently large $Y$. To see this, apply the exponential maximal inequality for sums of centered independent Bernoulli variables on blocks $2^{j-1}\le L_z\le2^j$. The total variance through the block endpoint is at most $2^j+O(1)$ by Mertens. The probability of an excess $\gg\epsilon\sqrt{2^{j-1}\log 2^{j-1}}$ anywhere in the block is at most $\exp(-c\epsilon^2 j)$ by the maximal Bernstein bound (apply the exponential submartingale inequality to the partial sums). These probabilities are summable.

Call this event $H$. Conditional on $d$ dividing the sampled vector, all remaining prime selections through $d$ are still independent, with mean $L_d-O(\log L_d)$. In fact $\sum_{p\mid d}1/p=O(\log L_d)$ by splitting the sum at $\log d$. In $H$ the remaining count must undershoot its mean by at least $(K_0-\epsilon-o(1))\sqrt{L_d\log L_d}$. The Bernoulli Chernoff lower-tail bound gives
$$
\Pr(H,\ d\mid u)\ll\frac{1}{d L_d^a}\quad\text{for every }a<(K_0-\epsilon)^2/2.
$$
Take $\epsilon$ small enough to choose $a>b+1$. Dyadic summation using the rank count shows that these intersection probabilities are summable, as are those of the reciprocal-summable exceptional family. For a sufficiently long finite prefix, the union of all later ranks costs less than $\Pr(H)/2$ inside $H$. The resulting tail-avoidance event inside $H$ is still hereditary with positive probability; intersect it with finite-prefix avoidance using Harris. This proves positive full survival.

## Finite patterns of forced square divisibility

Any finite collection of signed shifts $(j,\sigma)$ with $\sigma\in\{1,-1\}$ admits a progression of $n$ on which every $2^{n+j}+\sigma$ is nonsquarefree. In fact the square primes can be chosen distinct.

Fix an initial integer $n_0$ with every $n_0+j>0$. For a plus sign let $s=v_2(n_0+j)$, and for each pair choose a new odd prime $r>7$, larger than every prime used for earlier pairs. For a plus pair use a [primitive prime divisor](https://zenodo.org/records/2131326) $p$ with order $2^{s+1}r$ for base 2; for a minus pair use one with order $r$. Such a prime satisfies $p>r$, so all the odd moduli $rp$ are coprime. Prescribe $n+j\equiv0\bmod rp$ on each pair and keep $n\equiv n_0$ modulo a power of two large enough to fix all the plus valuations $s$. The Chinese remainder theorem gives the progression. The plus exponent is an odd multiple of $2^s r$ with quotient divisible by $p$, and the minus exponent is a multiple of $r$ with quotient divisible by $p$. The respective lifting formulas give the required squares. This allows arbitrary finite nonsquarefree runs, but the progression depends on the pattern.

## Unconditionally many valuation-one markers in one seed slice

The [non-Wieferich density bound](non-wieferich-density-tail-certificate.md) also gives an unconditional complementary result. In at least one fixed slice $n=2^s u$, $u$ odd, with $0\le s\le5$, infinitely many rows have
$$
 \gg\frac{\log n}{\log\log n}
$$
distinct prime factors of valuation exactly one in $2^n+1$. These six Fermat seeds are squarefree. The result still permits other prime squares.

The primes for which $2$ has odd order have natural prime density $7/24$. One can see the number directly: $v_2(p-1)=1$ contributes $1/4$ from $p\equiv7\bmod8$, and $v_2(p-1)=2$ contributes nothing. For exact $v_2(p-1)=a\ge3$, $2$ is a square and the logarithm of its square root is uniform modulo $2^{a-1}$ by the dyadic Kummer test, since a fourth root of $2$ cannot enter a cyclotomic field. Odd order requires its logarithm zero, so these classes contribute $\sum_{a\ge3}2^{-a}2^{1-a}=1/24$. The finite Chebotarev computations pass to the infinite sum by the bound on primes in $1\bmod 2^a$.

The ordinary primes have lower prime density greater than $0.3293$. Remove the odd-order primes and the primes of order divisible by $128$, the latter contained in $1\bmod128$ of density $1/64$. More than $0.02$ lower prime density remains, with $1\le v_2(\operatorname{ord}_p(2))\le6$. Consequently infinitely many dyadic intervals $(Y,2Y]$ contain $\gg Y/\log Y$ such primes: otherwise summing the dyadic interval counts would contradict their positive lower density. Passing to one of the six order slices and to a subsequence leaves $\gg Y/\log Y$ ordinary primes $p$ in each of those intervals with exact order $2^{s+1}d_p$, $d_p$ odd.

For one such interval put $u=\operatorname{lcm}_p d_p$ over the selected primes. Each $d_p<Y$, so none of the selected $p>Y$ divides $u$. The lifting formula at the start of this note gives valuation exactly one at every selected prime in $2^{2^s u}+1$. Finally $\log u\le\log\operatorname{lcm}(1,\ldots,\lfloor Y\rfloor)=(1+o(1))Y$; the resulting exponents tend to infinity because their number of distinct prime factors does. This proves the stated bound. The product of the selected prime factors alone is at least a fixed positive power of $n$, since each is bigger than $Y$.

## Logarithmic densities of finite squarefree patterns

For any fixed finite list of tests $2^{n+j}+\sigma$ with $\sigma\in\{-1,1\}$, their squarefree indicators jointly have logarithmic densities for every Boolean pattern, also relative to any fixed arithmetic progression of $n$. These densities equal the limits from sieving by finitely many prime squares. This is an equality of logarithmic densities, not a claim of natural density.

For the minus sign, nonsquarefreeness is a union of multiples of $\operatorname{ord}_{p^2}(2)$, so Davenport–Erdős says that its finite-prime approximants exhaust it in logarithmic density. For the plus sign, use the same theorem in each dyadic slice, including slices eliminated by a seed square. The omitted slices $s\ge S$ lie in the multiples of $2^S$, whose density tends to zero. In both signs the nonsquarefree set therefore differs from the finite-prime approximant by a set of logarithmic density tending to zero. Fixed shifts of the exponent preserve this bound, as is seen by replacing $1/n$ by $1/(n+j)$ at cost $O_j(1)$ over all sufficiently large $n$. Restriction to a fixed progression can only decrease the unnormalized error, and relative normalization divides by the positive density of that progression. The symmetric difference for any Boolean pattern is contained in the union of the finitely many individual errors. The periodic finite-pattern densities consequently converge to the asserted logarithmic density.

If one tests for ordinary square divisors only, the same fixed-shift patterns in fact have natural densities, with a uniform truncation bound. For an ordinary prime $p$ and $t=\operatorname{ord}_p(2)$, an ordinary minus witness has $pt\mid n$. A plus witness is possible only for even $t$, and then $n$ must be an odd multiple of $pt/2$. In either case the number of positive exponents through $N$ affected by $p$ is at most $2N/(pt)$. For primes $p\in(P,2P]$ with an exact order $t\le\sqrt P$, the product budget from $2^t-1$ gives $O(t/\log P)$ primes per $t$, so their sum of $1/(pt)$ is $O(1/(\sqrt P\log P))$. For $t>\sqrt P$ the same bound follows from the prime counting upper bound. Summing over $p>Y$ changes the count by at most $O(N/(\sqrt Y\log Y))$. Fixed exponent shifts, a fixed progression, and a fixed Boolean combination preserve this uniform density bound, with constants allowed to depend on the pattern and progression. This controls the limit of the periodic ordinary-prime sieves; no equivalent uniform natural-density estimate is claimed for the Wieferich witnesses.

## What a repeated Fermat-seed divisor would imply

Let $s\ge2$ and suppose $p^2\mid F_s$. Write $p=1+2^t k$ with $k$ odd. The exact order of 2 is $2^{s+1}$, and 2 is a quadratic residue, so $t\ge s+2$. Also $p\le\sqrt{F_s}$, hence $t<2^s$. Put $Q_p(a)=(a^{p-1}-1)/p\bmod p$ for integers $a$ coprime to $p$. The repeated factor gives $Q_p(2)=0$, whereas $Q_p(1-p)=1$. By the multiplicative additivity of $Q_p$ and $-2^tk=1-p$, one gets
$$
 Q_p(k)=1,\qquad
 \operatorname{ord}_p(k)=2^{s+1-v_2(t)},\qquad
 \operatorname{ord}_{p^2}(k)=p\,\operatorname{ord}_p(k).
$$
For the middle equality, $k\equiv -2^{-t}=2^{2^s-t}\bmod p$, and $v_2(2^s-t)=v_2(t)$. The last equality follows from the nonzero Fermat quotient. In particular $k$ cannot be 1; it is an ordinary base even though 2 is Wieferich at this prime.

There is a separate exact constraint on the two parts of the seed. Write $F_s=D S^2$ with $D$ squarefree and $S>1$. Since $p\equiv1\bmod 2^{s+2}$ for every prime divisor of $F_s$, we have $D,S\equiv1\bmod 2^{s+2}$. Here $D\ne1$ since $F_s$ lies immediately above a square. Also $v_2(S^2-1)=v_2(S-1)+1<2^s$ by $S\le\sqrt{F_s}$. From $DS^2=1+2^{2^s}$ it follows that $v_2(D-1)=v_2(S-1)+1$. For example, if a seed has the form $p^2q$ with two distinct primes, $v_2(q-1)$ is exactly one greater than $v_2(p-1)$.

Finally, if all sufficiently large seeds were nonsquarefree, their pairwise coprimality would give, for $M_m=\prod_{s<m}F_s=2^{2^m}-1$,
$$
 \log\frac{M_m}{\operatorname{rad}(M_m)}
 \ge \tfrac12(\log2)m^2-O(m).
$$
Indeed each sufficiently large $s$ contributes a distinct repeated prime exceeding $2^{s+2}$. These conditions do not exclude repeated factors at individual seeds.

## Nested rank restrictions with no ordinary squares

Fix two distinct nonnegative integers $s,m$, with $F_s$ squarefree. For odd primes $r\nmid F_m$, put
$$
 U_r=\frac{2^{2^m r}+1}{F_m},\qquad
 V_r=\frac{2^{2^s U_r}+1}{F_s}.
$$
Every prime $q\mid U_r$ has order $2^{m+1}r$ for base 2. In fact the numerator allows only ranks $2^{m+1}$ and $2^{m+1}r$, and lifting the exponent at primes dividing $F_m$ shows that they cancel exactly in the quotient, since $r\nmid F_m$. In particular the $U_r$ are pairwise coprime.

Every odd prime $p$ dividing $2^{2^s U_r}+1$ has rank $2^{s+1}d$ with $d\mid U_r$. The primes of rank $2^{s+1}$ occur precisely in $F_s$, and their valuations do not increase because $p\mid U_r$ would contradict the distinct dyadic order levels $s+1,m+1$. Thus each $p\mid V_r$ has $d>1$. This proves that the $V_r$ are pairwise coprime. An ordinary square witness would have $p\mid U_r$ by lifting the exponent, which again contradicts the two dyadic order levels. Consequently any square witness in $V_r$ is Wieferich, and every prime $q$ in the odd part of its rank has prescribed order $2^{m+1}r$. These conditions can be imposed while keeping the same squarefree seed $F_s$ for all $r$. They do not show that larger Wieferich witnesses are absent.

## A unit-lift identity at a Fermat seed

For $s\ge1$, write $F_s=x^2+1=D y^2$ with $x=2^{2^{s-1}}$ and $D$ squarefree, and set $\alpha=x+y\sqrt D$. Its norm is $-1$, so $\alpha-\alpha^{-1}=2x$ and $\alpha+\alpha^{-1}=2y\sqrt D$. In particular
$$
 \alpha^4-1=4xy\sqrt D\,\alpha^2.
$$
For every odd prime $p\mid F_s$, at every local place above $p$ the reduction of $\alpha$ has order four: it reduces to $x$, whose square is $-1$. With the local valuation normalized by $v_p(p)=1$, the identity gives
$$
 v_p(\alpha^4-1)=\tfrac12 v_p(F_s).
$$
Thus when $v_p(F_s)=2$, the prime is unramified in $\mathbb Q(\sqrt D)$ and the unit $\alpha$ does not lift its residual order unchanged modulo the square of that place, even though 2 is Wieferich modulo $p^2$. At an unramified place the unit's order lifts unchanged modulo the square precisely when $v_p(F_s)\ge4$. The identity is local and does not imply any bound on the number of repeated divisors as $s$ varies.

## Necessary Wieferich counts and branching

Let $W_s(X)$ count the base-2 Wieferich primes $p\le X$ whose order has the form $2^{s+1}q$ with $q$ an odd prime. Define
$$
 C_{\rm odd}=\frac{\zeta(2)\zeta(3)}{3\zeta(6)}.
$$
If $F_s$ is squarefree and the slice $2^{2^s u}+1$ is nonsquarefree for all sufficiently large odd $u$, then
$$
 \liminf_{X\to\infty}\frac{W_s(X)}{\log\log X}
     \ge \frac{7C_{\rm odd}}{2\log 2}. \tag{3}
$$
The proof in fact counts witnesses with controlled two-layer rank growth.

Fix a nonnegative source level $m$. For each sufficiently large odd integer $r$, choose a prime $q$ of exact order $2^{m+1}r$ for base 2. Such a prime exists by the [primitive divisor theorem of Bang and Zsigmondy](https://doi.org/10.1007/BF01692444), and divides $\Phi_{2^{m+1}r}(2)$. In particular $q\nmid F_s$, even if $m=s$, since $r>1$. The odd prime exponent parameter $u=q$ has no ordinary square witness: it would have to come from $q$ dividing $F_s$. By the assumed eventual nonsquarefreeness there must be a base-2 Wieferich prime $p$ of exact order $2^{s+1}q$, as its odd rank cannot be one in a squarefree seed slice. The orders recover the two source labels $m,r$ from $p$, so different choices of $q$ give distinct $p$ and different pairs $(m,r)$ cannot collide.

The cyclotomic product formula gives $\log\Phi_N(2)=\varphi(N)\log2+O(1)$ uniformly in $N$, since the series $\sum_{d\ge1}|\log(1-2^{-d})|$ converges. As $p^2\mid2^{2^s q}+1$, this gives
$$
 \log\log p\le \log q+O_s(1)
      \le 2^m\varphi(r)\log2+O_s(1). \tag{4}
$$
Thus all eligible sources with the last expression at most $\log\log X$ contribute a distinct witness by $X$.

### Two smaller source choices when $m=1$

For odd $r>1$ put $\gamma=1+i$. The Gaussian norm identity is
$$
 \Phi_{4r}(2)=N(\Phi_r(\gamma))\,N(\Phi_r(-\gamma)),
$$
since $\Phi_r(\gamma)\Phi_r(-\gamma)=\Phi_r(2i)$ and $\Phi_r(2i)\Phi_r(-2i)=\Phi_r(-4)=\Phi_{4r}(2)$. The two norms are coprime: they divide the odd numbers $N(\gamma^r-1)$ and $N(\gamma^r+1)$ respectively, and their raw difference is $4\operatorname{Re}(\gamma^r)$, a signed power of two. Each half has logarithm $\varphi(r)\log2+O(1)$ by the cyclotomic product formula at $\pm\gamma$, with a uniformly convergent error series.

The imprimitive part of $\Phi_{4r}(2)$ divides $\operatorname{rad}(r)$. Indeed for an odd prime $\ell$ of order $f$ for base 2, apply the cyclotomic Möbius formula and lifting the exponent: if the index is $f k$ with $k>1$, the constant valuation contribution cancels and the remaining sum is $\sum_{v\mid k}\mu(k/v)v_\ell(v)$. This is one when $k$ is a positive power of $\ell$, zero otherwise. Thus an imprimitive prime divides the index and occurs only to the first power. As $\varphi(r)\gg\sqrt r$ on odd $r$, both coprime halves contain exact-order primes for all sufficiently large $r$. They give two separate choices of $q$ in (4) with the smaller bound $\varphi(r)\log2+O_s(1)$.

### Counting the sources

By [Bateman's asymptotic for inverse totient counts](https://doi.org/10.4064/aa-21-1-329-345), the number $A(T)$ of positive integers with $\varphi(r)\le T$ is asymptotic to $\zeta(2)\zeta(3)T/\zeta(6)$. If $B(T)$ counts the odd ones, decomposing by the power of 2 gives
$$
 A(T)-A(T/2)=2B(T)-B(T/2).
$$
Iterating this identity (with $B(T)\le A(T)=O(T)$) yields $B(T)\sim C_{\rm odd}T$. For fixed $m\ne1$, equation (4) therefore contributes at least $(C_{\rm odd}2^{-m}/\log2-o(1))\log\log X$ distinct $p$. For $m=1$, the two halves instead contribute $(2C_{\rm odd}/\log2-o(1))\log\log X$. Sum any finite collection of source levels, then take its supremum. The sum of the weights is $\sum_{m\ge0}2^{-m}-2^{-1}+2=7/2$, proving (3).

Consequently, if $2^n+1$ itself is eventually nonsquarefree, the total count $W(X)$ of base-2 Wieferich primes satisfies
$$
 \liminf_{X\to\infty}\frac{W(X)}{\log\log X}
 \ \ge\ 12\frac{7C_{\rm odd}}{2\log2}+\frac1{\log2}
 \ >\ 40.69.
$$
Indeed $F_0,\ldots,F_{11}$ are squarefree by their [known complete factorizations](https://maths-people.anu.edu.au/~brent/pd/rpb161.pdf), so their counts in (3) are disjoint by dyadic rank. In addition, all sufficiently large Fermat seeds themselves would have repeated prime factors, each of a different exact dyadic rank $2^{s+1}$. When $s\le(\log\log X)/\log2-O(1)$ these primes are at most $X$ by $p\le\sqrt{F_s}$, giving the last summand, disjoint from the twelve prime-odd-rank counts. No known unconditional upper bound of the needed size is used.

There is also a branching obstruction without a counting limit. If the full sequence is eventually nonsquarefree, every sufficiently large Wieferich prime $q$ has, for each squarefree seed $F_s$, a distinct larger Wieferich child of order $2^{s+1}q$ by the same prime-row argument. The exact order determines both the parent prime and the label $s$. Thus the exact-order graph on the Wieferich primes contains a full infinite rooted tree with at least twelve children per vertex. This implication is about Wieferich vertices and does not follow from, or contradict, ordinary prime-chain estimates. It is a necessary condition for eventual nonsquarefreeness, not a proof that it cannot occur.

## A direct Wieferich-count obstruction at scale $\log X/\log\log X$

The prime rows themselves give a stronger numerical consequence than the nested source count above. Let $W(X)$ count all base-2 Wieferich primes up to $X$. If $2^n+1$ is squarefree only finitely often, then
$
 \liminf_{X\to\infty}\frac{W(X)\log\log X}{\log X}
 \ \ge\ \frac{5-2^{-10}}{\log 2}.
$
In particular a subsequence of $X$'s with a strictly smaller normalized count suffices for infinitely many squarefree values. This is an implication, not a claimed lower bound for the actual Wieferich count without the hypothesis.

Fix a squarefree $F_s=2^{2^s}+1$ and an odd prime $q\nmid F_s$. For an odd prime $p\mid2^{2^s q}+1$, its order is either $2^{s+1}$ or $2^{s+1}q$. In the first case $p\mid F_s$, and lifting the exponent gives valuation $v_p(F_s)+v_p(q)=1$. In the second case $p\ne q$ and any repeated factor is base-2 Wieferich: the order divides $p-1$, and modulo $p^2$ the same power of $2$ is $1$, so $2^{p-1}\equiv1\bmod p^2$. Thus each sufficiently large prime parameter $q$ supplies a distinct $p$ of exact order $2^{s+1}q$ under the eventual nonsquarefreeness hypothesis. The size bound $p\le\sqrt{2^{2^s q}+1}$ places this witness at most $X$ for $q\le2^{1-s}\log X/\log 2-O_s(1)$.

At $s=1$ use instead the coprime odd factors
$
 2^{2q}+1=
 (2^q+1-2^{(q+1)/2})(2^q+1+2^{(q+1)/2}).
$
Their difference is a power of two, so a square witness divides one factor to depth two and is at most $2^{q/2+O(1)}$. This improves the $s=1$ range for $q$ by a factor of two. The prime number theorem counts these $q$'s, and the exact order distinguishes all pairs $(s,q)$. Summing over the twelve known squarefree anchors $s=0,\ldots,11$ gives $\sum_{s=0}^{11}2^{1-s}+1=5-2^{-10}$.

There is a further conditional consequence: assuming the $abc$ conjecture, eventual nonsquarefreeness would force the normalized count above to tend to infinity. Indeed, for $N=2^{2^s q}+1$, $abc$ applied to $2^{2^s q}+1=N$ gives $N\ll_\tau (2\operatorname{rad}(N))^{1+\tau}$ for every fixed $\tau>0$. A squared factor $p$ obeys $\operatorname{rad}(N)\le N/p$, so $p\ll_\tau N^{\tau/(1+\tau)}$. With a single fixed squarefree anchor, taking $\tau$ arbitrarily small puts all witnesses for $q\le A\log X$ below $X$ for any prescribed fixed $A$. Neither estimate supplies an unconditional upper bound on Wieferich primes.

### Why fixed prime progressions do not give more polynomial splitting

Let $q=a+Lt$, with $a,L\ge1$ and $(a,L)=1$, and set $X=2^t$. For fixed $s\ge0$, the polynomial
$
 P_{s,a,L}(X)=1+2^{2^s a}X^{2^s L}
$
is irreducible over $\mathbb Q$, except at $s=1$ with $L$ even. In that case its only irreducible factors are the two Sophie Germain factors, both of degree $L$. Thus further fixed arithmetic-progression refinements of the prime parameter cannot sharpen the preceding height bound **by rational polynomial factorization**. This does not rule out other estimates for the sizes of prime divisors.

Apply the [Vahlen–Capelli binomial criterion](https://doi.org/10.1017/S0004972717000648), Theorem 2.2, to $X^{2^sL}-b$ with $b=-2^{-2^s a}$. No odd prime $r\mid2^s L$ makes $b$ a rational $r$-th power: $r\mid L$ whereas $r\nmid a$. Also $b$ is negative, hence not a square. The exceptional condition $4\mid2^s L$ and $b\in-4\mathbb Q^4$ requires $2^s a\equiv2\bmod4$. When $s=0$ this contradicts $(a,L)=1$; when $s\ge2$ it is impossible; when $s=1$ it holds exactly for even $L$, with $a$ odd.

In that case set $U=2^{(a-1)/2}X^{L/2}$. Then $P=(2U^2-2U+1)(2U^2+2U+1)$. Every root $u$ of either quadratic generates $\mathbb Q(i)$ and has $v_{1+i}(u)=-1$. A root $x$ of the corresponding factor in $X$ satisfies $x^{L/2}=u/2^{(a-1)/2}$, so its valuation in a local extension of $\mathbb Q(i)$ has denominator $L/2$, since $(a,L)=1$. Its local ramification index is therefore at least $L/2$. As $\mathbb Q(x)$ contains $u$, its degree is at least $L$, which proves irreducibility of each factor.

Distinct reduced triples $(s,a,L)$ also give pairwise coprime polynomials in the same variable $X$. A shared root would have modulus $2^{-a/L}$, forcing the reduced fractions $a/L$ to agree, and hence $a,L$ to agree. Dividing the root by this modulus would then make two powers of distinct dyadic orders equal to $-1$, impossible since one exponent is an even multiple of the other. Thus taking a product of finitely many distinct progression polynomials cannot create additional splitting. The fixed Fermat anchor is a constant divisor upon specialization and does not change this polynomial statement.

## A fixed r-adic law for the complete residual profile

Fix a dyadic color $s\ge0$ and an odd prime $r\nmid F_s$, where $F_s=2^{2^s}+1$. Put $A=-2^{2^s}$ and consider the pure-rank layers $B_j=\Phi_{r^j}(A)$, $j\ge1$. All prime factors $p_i$ of $B_j$ have order $2^{s+1}r^j$ for the base $2$. In fact $\operatorname{ord}_{p_i}(A)=r^j$: a cyclotomic prime could fail this only if it were $r$, excluded by $r\nmid A-1$. This gives the stated order for $2$ by taking the odd $r^j$-th power of $A$ and using minimality. Write
$$
 B_j=\prod_i p_i^{e_i},\qquad p_i=1+r^j h_i,
 \qquad \omega=\operatorname{Teich}_r(A),\quad K=\frac{\omega}{\omega-1}.
$$
Here $\omega$ is the $(r-1)$-st root of unity congruent to $A$ modulo $r$, and $\omega\ne1$. At every level,
$$
 \sum_i e_i h_i\equiv K\,\frac{\log(A^{r-1})}{r}\pmod{r^j},
$$
where $\log$ is the $r$-adic logarithm. In particular if $r$ is base-2 non-Wieferich, every pure-rank layer contains a factor with $v_r(p_i-1)=j$ and $r\nmid e_i$.

**Proof.** Put $z=r^j$ and $\lambda=\log(A/\omega)/r\in\mathbb Z_r$. With $U=A^{r^{j-1}}=\omega\exp(\lambda z)$ one has
$$
 B_j=\frac{U^r-1}{U-1},\qquad
 B_j-1=\frac{U(U^{r-1}-1)}{U-1}.
$$
Since $U\equiv\omega\bmod z$, and $(U^{r-1}-1)/z\equiv (r-1)\lambda\bmod z$, this gives $(B_j-1)/z\equiv K\log(A^{r-1})/r\bmod z$. The product factorization gives $(B_j-1)/z\equiv\sum_i e_i h_i$ modulo $z$. Its residue modulo $r$ is nonzero for ordinary $r$ because $A^{r-1}=2^{2^s(r-1)}$.

Equivalently, put $h_i=2^{s+1}k_i$ to use the normalized residuals $k_i=(p_i-1)/(2^{s+1}r^j)$. Their weighted sum is congruent to
$$
 \sum_i e_i k_i\equiv K\,\frac{\log(2^{r-1})}{2r}\pmod{r^j}.
$$
For two colors with distinct $\omega$ values, the two constants on the right have difference of valuation exactly $v_r(2^{r-1}-1)-1$: the difference of the two $K$ values is a unit. Consequently above that level the full normalized residual profiles, with multiplicities, cannot agree. This says nothing about equality of a selected square witness alone, because its companions also contribute.

For a second-order version write $S_d=\sum_i e_i h_i^d$. Taking logarithms gives the exact convergent identity
$$
 \sum_{d\ge1}\frac{(-1)^{d-1}}{d}z^d S_d
 =\log(1+K(\exp(r\lambda z)-1))
       -\log(1+K(\exp(\lambda z)-1)).
$$
For $r\ge5$, keeping the first two powers and dividing by $z$ yields
$$
 S_1-\frac{z}{2}S_2
 \equiv (r-1)K\lambda+\frac{z}{2}(r^2-1)K(1-K)\lambda^2
 \pmod{z^2}.
$$
The discarded log and exponential terms are divisible by $z^3$ before division (use the standard valuations of $d$ and $d!$ for $d\ge3$). These moment identities restrict the complete prime factor profile, not the squarefreeness of the layer.

## More exact-one factors from smooth predecessor primes

Using the [Poisson–Dirichlet prime-predecessor theorem](https://github.com/openai/math/tree/main/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026) and the [asymmetric ordinary-prime estimate](non-wieferich-density-asymmetric.md), the preceding valuation-one conclusion can be strengthened. For any fixed $\epsilon>0$ and all sufficiently large $X$, there are $\gg_\epsilon X^{1-\epsilon}$ rows $n\in[X,2X]$ with $v_2(n)\le8$ on which $2^n+1$ has
$$
 \gg_\epsilon \frac{(\log X)^{200/167}}{\log\log X}
$$
distinct prime factors of valuation precisely one. If restricted to $v_2(n)\in\{0,1\}$ the exponent $200/167$ can be replaced by $11/10$. For the auxiliary sequence $2^n-1$, with no restriction on $v_2(n)$, the same argument gives exponent $8/5$. Each assertion allows other primes to occur at higher valuation.

**Choosing the primes.** For $p$ odd write its dyadic color as $s$ when the order of $2$ has $2$-part $2^{s+1}$. The combined natural prime density of colors $0$ through $S$, for $S\ge1$, is
$$
 \rho_S=\frac{17}{24}-\frac{2^{-S-1}}3.
$$
For completeness, $p\equiv3,5\bmod8$ supply $1/4$ each to colors $0,1$ respectively. For $t=v_2(p-1)\ge3$, the dyadic logarithm coordinate of $2$ is uniform on the even classes, by the same finite Kummer calculation as above. For color $s$ with $t\ge s+2$, its required valuation $t-s-1$ then has probability $2^{-(t-s-1)}$. Multiplying by the mass $2^{-t}$ and summing gives $7/24$ and $1/3$ in the first two colors and $2^{-s-1}/3$ for $s\ge2$. The infinite sums follow from finite Chebotarev and the shrinking tail in $p\equiv1\bmod 2^t$.

For $\beta>1/2$, the prime-predecessor theorem gives relative natural density $1+\log\beta$ to $P^+(p-1)\le(p-1)^\beta$. Indeed at most one part exceeds $\beta$ in the limiting distribution and its factorial intensity is $dt/t$. Require both this smoothness and the prescribed color menu. Even without independence, the two complementary weighted prime masses are bounded separately by their natural densities times the integral of the nonnegative determinant weight. The asymmetric bound therefore leaves $\gg Q/\log Q$ ordinary primes in this intersection at scale $Q$ whenever
$$
 \rho_S+\log\beta>0.52683.
$$
The pairs $(S,\beta)=(8,167/200)$ and $(1,10/11)$ both satisfy this strict inequality. The ordinary-prime weight is bounded and supported in a fixed compact subinterval of $(0,\infty)$ in the scaled variable $p/Q$. Pigeonhole a bounded number of dyadic intervals and the finite color menu to obtain $\gg Q/\log Q$ primes in a single $(Y,2Y]$ with $Y\asymp Q$ and common color. For the minus sequence only the smoothness requirement is needed; $\beta=5/8$ gives $1+\log\beta>0.52683$.

**Building the exponents.** In the plus case let $u$ be the least common multiple of the odd parts of the orders of the chosen primes, and put $n_0=2^s u$. In the minus case let $n_0$ be the least common multiple of their full orders. These orders all divide the corresponding $p-1$, so prime factors of the least common multiples are at most $Q^\beta$ after changing a fixed scale constant, and
$$
 \log n_0\ll Q^\beta+\sum_{k\ge2,\ 2^k\le C Q}\theta((C Q)^{1/k})
          \ll Q^\beta.
$$
Here $\theta$ is the prime Chebyshev function; the extra sum costs $O(\sqrt Q\log Q)$ and $\beta>1/2$. A selected prime cannot divide any of the selected predecessors $p'-1$: $p'-1<2p$ in the dyadic band and $p'-1$ is even while $p$ is odd. It follows that $p\nmid n_0$. The order, the common color in the plus case, and ordinary lifting (non-Wieferich at base 2) give valuation one at $n_0$ for every selected prime.

Take $Q=C_\epsilon(\log X)^{1/\beta}$ with $C_\epsilon$ small enough that $n_0\le X^\epsilon$ (it suffices to take $0<\epsilon<1$). Multiply $n_0$ by odd $m$ in $[X/n_0,2X/n_0]$ not divisible by any selected prime. By the lift formula, all the exact valuations stay one. The selected primes have reciprocal sum $O(1/\log Q)$, and the endpoint losses in excluding their classes are $O(Q)$, negligible compared with the length of the interval of multipliers. Thus $\gg X/n_0$ multipliers work and each supplies $\gg Q/\log Q$ markers. This proves the claims. In particular on these constructed rows any square-divisor root of $2^n+1$ is at most $\sqrt{2^n+1}\exp(-c_\epsilon(\log X)^{1/\beta})$, by taking the product of the exact-once factors. That only limits the terminal size range; a much smaller square root divisor is still possible.


## Simultaneous exact depths in one ordinary-prime band

The band construction of the valuation-one section also works for arbitrarily prescribed bounded depths, without using ERH. In each chosen band \((Y,2Y]\), let \(\mathcal P\) consist of the \(\gg Y/\log Y\) ordinary primes in the same dyadic order color \(2^{s+1}\). Assign each \(p\in\mathcal P\) any integer depth \(1\le e_p\le E\), with \(E\) fixed. Write \(\operatorname{ord}_p(2)=2^{s+1}d_p\) and put
\[
 u=\operatorname{lcm}_{p\in\mathcal P} d_p\,\prod_{p\in\mathcal P}p^{e_p-1}.
\]
All \(d_p\) are odd and \(d_p<Y\), so no selected prime divides the lcm. Lifting the exponent gives \(v_p(2^{2^s u}+1)=e_p\) simultaneously at every selected prime. Also \(\log u=O_E(Y)\), by bounding the lcm by \(\operatorname{lcm}(1,\ldots,\lfloor Y\rfloor)\) and using the prime number theorem for the product. These exponents tend to infinity since their values have selected prime factors larger than \(Y\). Thus infinitely many rows in the same fixed dyadic color admit \(\gg_E\log n/\log\log n\) simultaneous selected factors, all of a prescribed exact depth or with mixed prescribed depths. This construction gives nonsquarefree rows when any chosen depth exceeds one; it does not produce wholly squarefree rows when all depths are one.


## A counting-only sufficient condition for true Fermat numbers

For \(k\ge1\), let \(W_k(Y)\) count base-2 Wieferich primes \(p\le Y\) with \(p\equiv1\bmod 2^k\). If
\[
 L_k^-=\liminf_{Y\to\infty}\frac{W_k(Y)}{\log\log Y},
 \qquad L_k^+=\limsup_{Y\to\infty}\frac{W_k(Y)}{\log\log Y},
\]
then the upper asymptotic density of **squarefree actual Fermat numbers** by seed index is at least \(1-(\log2)L_k^-\); the lower asymptotic density is at least \(1-(\log2)L_k^+\). Negative lower bounds are of course vacuous. In particular, if \(\lim_{k\to\infty}L_k^+=0\), the actual Fermat numbers are squarefree on a density-one set of indices. This last hypothesis would follow, for example, from bounded total Wieferich mass on the \(\log\log Y\) scale and asymptotic equidistribution of that mass over every fixed odd \(2\)-adic progression. Neither of those two estimates is assumed true here.

Indeed a repeated prime of \(F_s\) is Wieferich, is at most \(\sqrt{F_s}\), and has order \(2^{s+1}\), so it is \(1\bmod 2^k\) for every sufficiently large \(s\) at fixed \(k\). Distinct seeds are coprime. Consequently the number of nonsquarefree \(F_s\) with \(s\le S\) is at most \(W_k(\sqrt{F_S})+O_k(1)\). Since \(\log\log\sqrt{F_S}=S\log2+O(1)\), the limsup upper bound for bad density follows. To use the liminf at unrestricted real \(Y\), take the largest \(S\) with \(\sqrt{F_S}\le Y\); then again \(S=(\log\log Y)/\log2+O(1)\), giving the other inequality. In particular, the unconditioned-in-progression global criterion \(\liminf W_1(Y)/\log\log Y<1/\log2\) would already prove squarefree infinitude along the true Fermat seeds without abc. Existing order-distribution results for all primes do not give the needed progression estimate for the Wieferich subset.

## Effective abc: explicit prime-rank witness rates

The [independently checked effective abc statement](https://math.mit.edu/~drew/abc/#effectiveabc) upgrades the nonquantitative abc implication above. Write \(L_j\) for the iterated natural logarithms and define
\[
 K_s=3\,200\,000\cdot 2^s(\log 2)^2.
\]
Suppose \(F_s\) is squarefree, and among the odd prime exponents \(r\) the set of squarefree values \(2^{2^s r}+1\) has upper relative density zero. Let \(\mathcal W_s\) be the primes counted by \(W_s\), namely the base-2 Wieferich primes of order \(2^{s+1}r\) for an odd prime \(r\). Then
\[
\begin{aligned}
 \liminf_{Y\to\infty}
  \frac{W_s(Y)\log\log Y}{\log Y\,L_4(Y)}
    &\ge \frac1{K_s},\\
 \liminf_{Y\to\infty}
  \frac{1}{L_3(Y)}
    \sum_{\substack{p\le Y\\p\in\mathcal W_s}}
        \frac1{\log p\,L_4(p)}
    &\ge \frac1{K_s},\\
 \liminf_{Y\to\infty}
  \frac{1}{L_3(Y)L_4(Y)}
    \sum_{\substack{p\le Y\\p\in\mathcal W_s}}
        \frac1{\log p}
    &\ge \frac1{K_s}.
\end{aligned}
\]
For eventual nonsquarefreeness of the full sequence, the three lower bounds can be summed over \(s=0,\ldots,11\), with constant \(\sum_s1/K_s=(2-2^{-11})/(3\,200\,000(\log 2)^2)\). The primes for different \(s\) are disjoint. These bounds are necessary conditions only.

Indeed let \(N=2^{2^s r}+1\) and \(x=\log N\). If \(\log_2^{\circ3}\) means three successive logarithms to base 2, the verified \(\mathrm{heightThreshold}(\eta)\) has
\[
 \log_2^{\circ3}\bigl(\mathrm{heightThreshold}(\eta)\bigr)
   =\log_2 3+50\lceil64000/\eta\rceil .
\]
Taking \(\eta=3\,200\,000/(\log_2^{\circ3}x-\log_2 3-51)\) for large \(x\) therefore makes the threshold admissible. The log radical of the triple \((1,2^{2^s r},N)\) is \(\log2+\log\operatorname{rad}(N)\). If \(p^2\mid N\), it follows that
\[
 \log p\le\eta x+\log2=(K_s+o(1))\,\frac{r}{L_3(r)}.
\]
Here \(x\sim2^s r\log2\) and \(\log_2^{\circ3}x\sim L_3(r)/\log2\), explaining both factors of \(\log 2\) in the constant.

Exclude the finitely many prime \(r\) dividing the seed. Each remaining nonsquarefree row supplies an exact-rank Wieferich witness as above, with different \(r\) giving different primes. For any fixed \(\epsilon>0\) and all large \(Y\), all witnesses selected for \(r\le R=(1-\epsilon)\log Y\,L_4(Y)/K_s\) are at most \(Y\), since \(L_3(R)\sim L_4(Y)\). The prime number theorem, the zero upper relative density of omitted squarefree rows and then \(\epsilon\downarrow0\) give the count. The selected prime also satisfies
\[
 (\log p\,L_4(p))^{-1}\ge(1-o(1))/(K_s r),\qquad
 (\log p)^{-1}\ge(1-o(1))L_3(r)/(K_s r).
\]
Partial summation on the density-one subset of prime exponents gives weighted sums asymptotic to \(\log\log R\) and \((\log\log R)L_3(R)\), respectively, before the factor \(1/K_s\). This gives the stated weighted lower bounds. The same counting argument gives a quantitative converse: if the first normalized liminf is \(\lambda<1/K_s\), then the squarefree rows in this seed class have upper relative density at least \(1-K_s\lambda\) among its odd prime exponents.
 For finitely many certified seeds, write \(B=\sum_s1/K_s\). If \(D\) is the normalized liminf of the global Wieferich count with the count normalization above and \(D<B\), at least one seed has upper relative squarefree density at least \(1-D/B\). To see this, apply the preceding count to each seed along the same liminf subsequence for \(Y\) and take the weighted average of the surviving proportions at the corresponding \(R_s(Y)\), then let \(\epsilon\) tend to zero.
