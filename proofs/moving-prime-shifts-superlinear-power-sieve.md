# A superlinear prime-power sieve for moving prime shifts

*AI-assisted partial result for the squarefree problem related to [Erdős #1102](https://www.erdosproblems.com/1102). The prime shift here **moves with the scale**. Nothing below proves squarefree infinitude for any fixed shift.*

Fix an integer base $a\ge2$ and a depth $e\ge2$. Put
$$
 s=2e-1,\qquad \gamma=2-\frac2s,\qquad
 \Lambda(X)=(\log X)^\delta(\log\log X)^{3/2},\qquad
 \delta=1-\frac{1+\log\log2}{\log2}.
$$
There exist fixed residue classes for a prime shift $c$ and an exponent $n$, and an absolute positive proportion (depending on $a,e$) of all prime shifts $X\le c\le2X$ which have $\gg_{a,e} X$ exponents $X\le n\le2X$ with
$$
 p^e\nmid a^n+c\qquad\text{for every prime }p\le Z .
$$
One may take $Z=X^\gamma e^{u(X)}$, where $u(X)\ge0$ and
$$
 u(X)=o\!\left((\log X)^{1/s}\Lambda(X)^{e/s}\right).
 \tag{1}
$$
Using the checked effective abc theorem, the parameter on the right of (1) can be multiplied by $L_3(X)^{(e-1)/s}$, where $L_3$ is the third iterated logarithm. The unconditional theorem in particular reaches $X^{4/3}$ times a subpolynomial factor for squares. In both statements the residue classes and the positive proportion may be kept fixed as $X$ grows.

## 1. A rectangular sieve through primes of size $2X$

For a large constant $P_0$ to be fixed, choose a unit class $c_0\bmod Q$ for $Q=\prod_{p\le P_0}p^2$ such that $a+c_0\not\equiv0\bmod p^2$ for each $p\le P_0$ with $p\nmid a$. There is always a unit class other than the single forbidden one, including at $p=2$. Put $n\equiv1\bmod L$, with $L$ the least common multiple of $\operatorname{ord}_{p^2}(a)$ at those primes. If $p\mid a$ the chosen unit shift is already safe. Work in the rectangle of these $n,c$, restricted to $[X,2X]$ on each axis and with $c$ prime. By the prime number theorem in the fixed progression, its size is asymptotic to $X^2/(L\varphi(Q)\log X)$.

For $P_0<p\le X^{1/3}$, each exponent $n$ specifies one additional shift class modulo $p^2$. If it is not a unit, the class contributes no prime $c$ in the interval. Otherwise Brun–Titchmarsh in the CRT class modulo $Qp^2$ bounds its count by $O(X/(\varphi(Q)p^2\log X))$; the logarithm of $X/(Qp^2)$ is bounded below by a fixed fraction of $\log X$ for all sufficiently large $X$. Summing and choosing $P_0$ large makes the relative loss less than $1/16$. For $X^{1/3}<p<X^{9/10}$, use $X/p^2+1$ shifts at each row. Their total loss is $O(X^{5/3}+X^{19/10})=o(X^2/\log X)$, with $Q,L$ fixed.

For $X^{9/10}\le p\le2X$, any two distinct hit pairs have different exponents, as $p^2>2X$. If the exponents differ by $h>0$, their shifts satisfy $c'\equiv a^h c\bmod p^2$. For $h$ less than a sufficiently small constant times $\log X$, both positive integers are less than $p^2$, so the congruence would be an equality. This contradicts primality of $c'$. Thus one prime permits only $O_a(X/\log X)$ hit pairs in this band. Summing over primes gives $o(X^2/\log X)$. These three arguments excluded even squares, so also apply at depth $e$.

## 2. Multiplicative occupancy at a high prime

Let $p>2X$ and $d=\operatorname{ord}_p(a)$. Call the prime frozen at depth $e$ if $v_p(a^d-1)\ge e$. At a frozen prime the period modulo $p^e$ is $d$; otherwise it is at least $pd>X$. In the latter case each shift has at most one hit row, while at a frozen prime it has at most $1+X/d$ rows up to an absolute endpoint constant.

If $h$ distinct prime shifts hit, assign one exponent to each. For any fixed integer $k\ge2$, all products of $k$ different hit shifts are distinct by unique factorization. Their residues modulo $p^e$ are given by $(-1)^k a^{n_1+\cdots+n_k}$. Thus at a frozen prime they occupy at most $O_k(\min(d,X))$ residues; at another prime at most $O_k(X)$. If $(2X)^k\le p^e$, each such residue accounts for only one product. This gives $h\ll_k\min(d,X)^{1/k}$ at frozen primes, or $h\ll_k X^{1/k}$ at the other primes.

We also use occupancy when the products do not fit. Every product is free of prime factors below $X$. In a given residue class modulo $p^e$, the products up to $(2X)^k$ are represented by an interval of at most $T=1+(2X)^k/p^e$ consecutive parameter values. Each prime $\ell<X$ excludes one residue class of the parameter, since $p>2X$. If $T=X^{\eta+o(1)}$ for some fixed $\eta>0$, the one-dimensional Selberg upper sieve bounds the number of eligible values by $O_\eta(T/\log X)$. This is the usual sifted-progression bound: take divisor level $R=T^{1/4}$ and sieve primes through $v=T^\tau<X$ with a sufficiently small fixed $\tau>0$. The Selberg denominator $\sum_{d\le R,\ d\mid\prod_{\ell\le v}\ell}\mu^2(d)/\varphi(d)$ is $\gg\log v$. Under the full normalized product weights the mean of $\log d$ is $\sum_{\ell\le v}\log\ell/\ell=O(\log v)$, so taking $\tau$ small leaves a fixed proportion of the mass on $d\le R$. The error from rounding the counts of progressions is $O(R^2(\log v)^2)$, using the standard Selberg coefficient bound $\prod_{\ell\mid d}(1-1/\ell)^{-1}$. Hence, in this range at a frozen prime,
$$
 h\ll_{k,\eta}\left(\frac{\min(d,X)T}{\log X}\right)^{1/k}.
 \tag{2}
$$

## 3. Prime-order budgets below the final band

The elementary product of $a^d-1$ for $d\asymp D$ has log size $O_a(D^2)$. Consequently the number of frozen primes in $P<p\le2P$, $d\asymp D$, is at most
$$
 O_a\!\left(\frac{\min(P,D^2/F)}{\log X}\right),\qquad P>2X,
 \tag{3}
$$
where unconditionally take $F=1$. For $D\ge X^{1/3}$ one may take $F=L_3(X)$ using the [checked effective abc bound](effective-abc-high-square-witnesses.md#1-a-uniform-bound-on-actual-square-witnesses). Indeed the sum of $\log p$ at exact order $d$ over the frozen primes is bounded by the logarithmic radical defect of $a^d-1$, which that theorem bounds by $O_a(d/L_3(d))$. Sum over the band of orders and divide by $\log(2X)$. The separate $P$ bound in (3) comes from the prime number theorem.

Use $k=e,e+1,\ldots,2e-3$ on the consecutive ranges $(2X)^{k/e}\le p<(2X)^{(k+1)/e}$, and then $k=2e-2$ up to $P_0'=X^\gamma/(\log X)^2$. For $e=2$ only the last range is needed. At nonfrozen primes and frozen ones with $d\ge X$, the bound on the pair count for the range with upper endpoint $P$ is $O_e(X^{1/k}P/\log X)$. At frozen $d<X$ the product-fit bound gives $O_e(XD^{-(1-1/k)})$ pairs per prime in an order band. Sum using (3) with $F=1$, over all $p$ up to the endpoint and then over dyadic $D$, to get
$$
 O_{a,e}\!\left(\frac{X P^{(1+1/k)/2}}{\log X}\right).
$$
The crossover is at $D\asymp P^{1/2}$. The preceding ranges are all $o(X^2/\log X)$, because
$$
 \frac{k+1}{e}+\frac1k<2,\qquad
 \frac{(k+1)^2}{2ek}<1
 \quad(e\le k\le2e-3).
$$
On the last range $\gamma=2k/(k+1)$, and the logarithmic divisor in $P_0'$ gives a vanishing relative loss there as well.

## 4. The final bands: shifted-prime divisor counts and rough products

For $P_0'\le P\le Z$ the nonfrozen and frozen-$d\ge X$ primes are still negligible using product-fit with $k=2e-2$ up to $Z$, since $\gamma+1/k<2$ and $Z=X^{\gamma+o(1)}$. It suffices to count frozen primes with $d<X$ on dyadic prime bands $(P,2P]$.

For $D\ge X^{1/3}$ improve (3) by replacing $P$ with $P/\Lambda(X)$. Indeed $d$ divides $p-1$. If $D\le\sqrt P$ one has a divisor of $p-1$ in a bounded number of dyadic intervals at scale $D$; otherwise use the complementary divisor at scale $P/D$. In both cases the interval's lower endpoint is a positive fixed power of $X$ up to constants and is at most $\sqrt{16P}$. Apply [Ford's shifted-prime divisor bound, Theorem 6](https://arxiv.org/abs/math/0401223), with shift $-1$, and his bound for integers with a divisor in $(y,2y]$. This gives $O_e(P/(\Lambda(X)\log X))$, uniformly in each order band.

Now use (2) with $k=s=2e-1$ without demanding product fit. Since $P=X^{\gamma+o(1)}$ throughout this final range, one has $T=X^{1/s+o(1)}$. Thus for $d\asymp D<X$ the pair count per frozen prime is at most
$$
 O_e\!\left(X D^{-(1-1/s)}\frac{X}{P^{e/s}(\log X)^{1/s}}\right).
$$
Combining with (3) in its improved form and summing over dyadic $D\ge X^{1/3}$ gives a crossover at $D\asymp(PF/\Lambda(X))^{1/2}$. Since $(1+1/s)/2=e/s$, the $P$ powers cancel. The contribution of one prime band is at most
$$
 O_{a,e}\!\left(\frac{X^2}{\log X}\,
 \frac1{(\log X)^{1/s}\Lambda(X)^{e/s}F^{(e-1)/s}}\right).
$$
For $D<X^{1/3}$ the elementary $D^2/\log X$ count gives a power-saving, even after summing all final bands: the exponent from the bound on each prime band is at most $1+(1+1/s)/3+1/s^2+o(1)<2$.

The number of final prime bands is $O(\log\log X+u(X))$, so (1) and its effective-abc refinement make all high-prime losses $o(X^2/\log X)$. After the small-prime loss from Section 1, fewer than one eighth of the original rectangle pairs are rejected for large $X$. Hence at least three quarters of the prime shifts in the fixed progression each retain at least half of its exponent rows. This proves the stated positive proportion and count. The prime shifts here have size comparable to $X$, so neither a fixed shift nor removal of all square witnesses follows.


## 5. Exact mean density without residue restrictions

The same high-prime bounds in fact give an exact mean over the full rectangle, without restricting either variable to a progression. If $Z$ is as above and $\Pi_X=\pi(2X)-\pi(X)$, then
$$
 \frac{\#\{(n,c): X\le n,c\le2X,\ c\ {\rm prime},\
       p^e\nmid a^n+c\ \text{for all }p\le Z\}}{X\Pi_X}
 \ \longrightarrow\
 K_{a,e}=\prod_{p\nmid a}\left(1-\frac1{\varphi(p^e)}\right)>0.
 \tag{4}
$$
To see this, fix a finite cutoff $P_0$. For each $n$, the sieve at every $p\le P_0$ with $p\nmid a$ forbids exactly one **unit** shift class modulo $p^e$, and primes $p\mid a$ impose none on large prime shifts. CRT and the prime number theorem in this fixed modulus give the truncated product as the limiting fraction in the full rectangle, uniformly over $n$ (there are only finitely many residue specifications). The loss at $P_0<p\le X^{1/3}$ is at most an absolute constant times $\sum_{p>P_0}1/p^2$ relative to that rectangle, by the same Brun–Titchmarsh bound without the fixed factor $Q$. Every estimate above $X^{1/3}$ was proved even allowing every shift and exponent in the rectangle and gives $o(X\Pi_X)$. Let $P_0\to\infty$. This argument also proves (4) if the cutoff stays below the stated one but tends to infinity.

One can describe the distribution across shifts, not just its mean. Independently choose for each $p\nmid a$ a uniformly random unit $C_p\bmod p^e$. For these choices, let $f(C)$ be the Haar probability, over a uniformly random profinite exponent, of avoiding all the forbidden exponent classes $a^n\equiv-C_p\bmod p^e$. This is defined by a decreasing limit of finite-prime periodic densities. The fraction of rows retained for a uniformly chosen prime shift $c\in[X,2X]$ converges in distribution to $f(C)$. Indeed the finite-prime row fractions converge in distribution to the corresponding finite periodic function by CRT and prime equidistribution in a fixed modulus. The average difference from the full-cutoff row fractions is bounded by the same tail loss used in (4) and tends to zero as $P_0\to\infty$. The finite functions decrease in $[0,1]$ to $f$, so this proves convergence against every bounded Lipschitz test function. In particular $\mathbb E f=K_{a,e}$. None of these distribution claims settles whether all the actual witnesses for a **fixed** shift can be avoided.


### A nearly uniform base-two conclusion over prime shifts

For base 2 at square depth and the stated cutoff $Z$, for all sufficiently large $X$ **a fraction greater than $1-10^{-10}$** of the prime shifts in $[X,2X]$ have at least $0.60X$ surviving exponents in $[X,2X]$. This uses a finite Wieferich certificate to bound the worst low-prime loss, not any assertion about primes beyond that certificate.

In fact
$$
 \sum_{p\ge3}\frac1{p\,\operatorname{ord}_p(2)}<0.319.
$$
Use the order loop of the [five-run certificate](dyadic-ordinary-prime-runs.md#5-explicit-density-bounds-at-square-depth) at every odd prime through $10^6$; summing $\lceil10^{12}/(p d_p)\rceil$ gives $317336482125$. The explicit Rosser–Schoenfeld tail bound there, without its factor of five, at $10^6$ is less than $0.000785$. The search of [Crandall, Dilcher and Pomerance](https://doi.org/10.1090/S0025-5718-97-00791-6) certifies that 1093 and 3511 are the only base-2 Wieferich primes below $4\cdot10^{12}$. Their orders 364 and 1755 give an extra union loss at most $1/364+1/1755$. Thus the finite sieve through $P_0=4\cdot10^{12}$ loses less than $0.33X$, for **every** prime shift in $[X,2X]$ and all sufficiently large $X$. The bounded periodic counting errors are uniform since this is a fixed cutoff. The prime 2 is harmless for odd shifts at $n\ge2$.

In the large rectangle, the Brun–Titchmarsh loss for $P_0<p\le X^{1/3}$ is at most $12\sum_{p>P_0}1/\varphi(p^2)$ times the total number of pairs for all large $X$: the interval prime count is greater than $X/(2\log X)$, and the numerator for a single residue is at most $6X/(\varphi(p^2)\log X)$. Summing over all integers above $P_0$ bounds this fraction by $12/P_0=3\cdot10^{-12}$. The higher-prime loss is $o(1)$ relative to the rectangle by the proof above. Hence the average extra loss is below $4\cdot10^{-12}X$ per shift for all large $X$. Markov's inequality shows that fewer than $10^{-10}$ of the prime shifts lose as many as another $0.07X$ rows. The very large fixed periodic cutoff here supplies an asymptotic statement, not a practical starting value of $X$.


## 6. The shift scale and the exponent interval can be separated

The exact mean in (4) and the positive-proportion conclusion also hold uniformly for prime shifts in $[Y,2Y]$ and exponents in **any** interval of $U\ge Y$ consecutive positive integers, as $Y\to\infty$. The same cutoff formula applies with $Y$ in place of $X$. In the fixed-progression positive-proportion statement, the number of retained exponent rows is then $\gg U$. The location of the exponent interval is unrestricted.

The low and middle ranges use $U$ in place of the exponent count $X$ and $Y$ for the shift scale; the gap bound at $Y^{9/10}\le p\le2Y$ is $O_a(U/\log Y)$. For non-frozen $2Y<p\le U$, the periodic count per shift is bounded by $U/(p d)+1$, and the summed fraction is $o(1)$ by the ordinary reciprocal-period tail and $\pi(U)/U=o(1)$. For $p>U$ there is at most one non-frozen hit per shift. At frozen primes with $d\ge U$ there are at most two hits per shift. The product occupancy bound on these cases uses $O_k(U)$ possible exponent sums: their interval has width at most $kU$, regardless of its start. Relative to the full rectangle $\asymp UY/\log Y$, the resulting bounds are no worse than at $U=Y$, since $U^{1/k}/U$ decreases.

At frozen primes with $d<U$ the number of hit pairs is bounded using $O(U/d)$ rows per shift. For $d\le Y$ the old estimates apply with the same order budgets and with $U$ replacing the leading factor $X$ in the bounds on pair counts. For $d>Y$ use only the prime-counting bound in each band and sum the decreasing order weight. In a product-fit range with endpoint $P$, the loss relative to the rectangle is then $O(P Y^{1/k-2})$, which tends to zero at the endpoints in Section 3. In a final prime band the corresponding bound is
$$
 O\!\left(Y^{1/s-1}P^{1-e/s}(\log Y)^{-1/s}\right),
$$
by the same rough-product occupancy estimate. It has a power saving since $P=Y^{\gamma+o(1)}$ and $\gamma<2$. All remaining relative estimates are therefore unchanged. For the mean sieve, uniformity of the finite-prime approximants also follows from periodic counting in the exponent interval and prime equidistribution in the fixed shift modulus. This decouples the scales, but still requires an expanding menu of shifts to increase the prime cutoff.
