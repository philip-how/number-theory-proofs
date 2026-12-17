# Many prescribed prime-power divisors for fixed power shifts

*AI-assisted proof note. This addresses recurring nonsquarefree values, the complementary direction to the fixed-shift squarefree-infinitude question in Erdős #1102. Nothing here asserts squarefreeness of the remaining factors.*

There are two complementary statements.

1. **Integer exponents, positive dyadic power shifts.** Fix $j\ge0$, a depth bound $E\ge1$ and $\epsilon>0$. In every sufficiently long interval of length $Z$ of positive exponents there are $\gg Z^{1-\epsilon}$ exponents on one progression at which $2^n+2^j$ has $\gg_{\epsilon,E}\log Z/\log\log Z$ distinct odd primes with independently prescribed exact valuations in $\{1,\ldots,E\}$. This uses the [positive lower density of ordinary base-two primes](non-wieferich-density-asymmetric.md) (non-Wieferich primes), not a distribution hypothesis for primes in progressions of growing modulus. The same conclusion holds with the minus sign.
2. **Prime exponents, arbitrary base.** Fix integers $a\ge2$, $j\ge1$, and a reduced prime exponent class $b\bmod m$. For every finite list of required lower valuations, infinitely many primes $r\equiv b\bmod m$ have a corresponding list of distinct odd primes simultaneously dividing $a^r+a^j$ to at least those depths. This uses only the primitive-divisor theorem and Dirichlet. The [checked rational abc input](https://math.mit.edu/~drew/abc/) gives **exact** prescribed depths in the same assertion. For a fixed depth bound $E$, the simultaneous list can have length $\gg\sqrt{\log Z}$ with progression modulus at most $Z^\epsilon$ for each sufficiently large $Z$. With Dirichlet GRH this gives $\gg Z^{1-\epsilon}/\log Z$ prime exponents in $[Z,2Z]$ on the resulting progression.

The first assertion sharpens the growth in the number of simultaneous divisors for these power shifts, compared with the [separate all-shifts construction using checked Dedekind ERH](dyadic-eventual-squarefreeness-grh.md). The second keeps the exponent prime and in an arbitrary reduced class.

## A useful order identity

Let $p$ be an odd prime not dividing $a$, put $d_p=\operatorname{ord}_p(a)$, and let $\kappa_p=v_p(a^{d_p}-1)$. The order at depth $e$ is
$$
 d_{p,e}=d_p p^{\max(0,e-\kappa_p)}.
$$
For even $d_p$, the unique element of order two in the unit group modulo $p^e$ is $-1$. Hence
$$
 p^e\mid a^n+a^j\quad\Longleftrightarrow\quad
 n\equiv j+d_{p,e}/2\pmod{d_{p,e}}.
 \tag{1}
$$
When $n<j$, the exponent of $a$ can be interpreted in the unit group, so the identity still holds. In the minus case the right side is $n\equiv j\bmod d_{p,e}$. If $p$ is ordinary, $\kappa_p=1$ and the depth-$e$ class has exactly one lift to the depth-$e+1$ class among its $p$ lifts. Choosing a different lift imposes exact depth $e$. In all cases the exponent class reduces to the stated tame phase modulo $d_p$.

## A large compatible set of ordinary primes

By the [ordinary-prime density lower bound](non-wieferich-density-asymmetric.md), at least $0.3346$ of the primes are ordinary in lower relative density. The primes with odd order have density $7/24$ by [Hasse's theorem, as recovered by Kuo and Sun, Corollary 6.2](https://arxiv.org/pdf/2003.00782#page=16), so the ordinary primes of even order have positive lower relative density.

This lower density persists after bounding $v_2(d_p)$: the primes with $v_2(d_p)\ge T+1$ satisfy $p\equiv1\bmod 2^{T+1}$, a set of density $2^{-T}$. Choose $T$ large and then choose a small fixed $\eta>0$ so that, for all sufficiently large $Q$, $\gg Q/\log Q$ primes with these restrictions lie in $[\eta Q,Q]$. This follows by subtracting all primes below $\eta Q$. Among them select $\gg Q/\log Q$ primes with the same $v_2(d_p)=t$ and in one subinterval of ratio less than two, by partitioning into a bounded number of possibilities.

Write $d_p=2^tu_p$ with $u_p$ odd. For any two selected primes,
$$
 d_p/2\equiv d_q/2\pmod{\gcd(d_p,d_q)},
$$
because $(u_p-u_q)$ is an even multiple of $\gcd(u_p,u_q)$. Also $p\nmid d_q$ for distinct selected primes, since $d_q\mid q-1$ and an even multiple of $p$ cannot be positive and below $2p$. Thus the exact-depth classes from (1) agree on every common modulus. For the minus sign compatibility is immediate even without fixing $t$. The generalized Chinese remainder theorem supplies a single progression for all assigned depths. Its period is at most
$$
 \operatorname{lcm}(1,2,\ldots,\lfloor Q\rfloor)\prod_{p\le Q}p^E
 \le \exp(O_E(Q))
$$
by the elementary Chebyshev estimates for the logarithms of these products. With $Q$ a sufficiently small multiple of $\log Z$, the period is at most $Z^{\epsilon/2}$, and the set has size $\gg_{\epsilon,E}\log Z/\log\log Z$. Counting members of one progression in the interval proves the first assertion; omit the possible zero term in the minus case.

## Primitive ranks that keep the exponent prime

Fix the base $a$, positive $j$, and exponent progression $b\bmod m$. Choose $t\ge1$ so that $j+2^{t-1}$ is odd and congruent to $b$ modulo $\gcd(2^t,m)$. If $j$ is even, $t=1$ works. If $j$ is odd, use $t\ge2$: for odd $m$ there is no compatibility requirement; for even $m$ put $v=v_2(m)$. When $b-j$ is nonzero modulo $2^v$, take $t=1+v_2(b-j)$, and otherwise take $t=v+1$. The congruence required of $j+2^{t-1}$ then holds.

For each odd $u\in(U/2,U]$ with $\gcd(u,jm)=1$, take a prime $p_u$ of exact order $d_u=2^t u$ for base $a$. There are $\gg_{j,m}U$ such indices. These primes exist by the classical [Bang--Zsigmondy primitive-divisor theorem](https://zenodo.org/records/2131326); its exceptional ranks are avoided for large $U$. Different ranks give different primes, and $p_u>U$ since $p_u\equiv1\bmod d_u$ and $d_u>U$. Thus none of the selected primes divides any of the other ranks. The tame phases $j+2^{t-1}u$ are units modulo $d_u$ and agree with $b$ modulo the common factor with $m$. They also agree modulo their pairwise common factors, because for odd $u,v$ the difference $u-v$ is an even multiple of $\gcd(u,v)$. All selected $p_u$ are large enough not to divide $jm$.

At an assigned depth $e_u$, impose the class in (1). When the period contains $p_u$, its residue there is $j$ and hence is a unit. When the period does not contain $p_u$ there is no such restriction. Consequently compatibility and reducedness persist for all depths simultaneously. Dirichlet's theorem gives infinitely many prime exponents in the combined class.

For exact depth $e_u$, choose $p_u$ with valuation one in $a^{d_u}-1$. First retain a positive fraction of the indices with $u/\varphi(u)$ bounded, using the bounded mean of this ratio (expand it as $\sum_{v\mid u}\mu(v)^2/\varphi(v)$ and average). Then this can be done at all sufficiently large retained ranks by the [exact-once mass in a cyclotomic layer](cyclotomic-quadratic-simple-prime-cutoffs.md) from checked rational abc: the ratios $\varphi(d_u)/d_u$ are bounded below, while the repeated-prime log mass in $a^{d_u}-1$ is $o(d_u)$. We need only the existence of a simple primitive prime, not its quantitative size cutoff. Choose the nonexcluded next lift in (1); these classes remain reduced for $e_u\ge2$ because their residue at $p_u$ is still $j$. For $e_u=1$, choose an exponent digit modulo $p_u$ which is nonzero and not the square-phase digit $j$; such a choice exists for large $p_u$.

Finally $p_u<a^{d_u}\le\exp(O_{a,t}(U))$, while there are $\asymp U$ ranks. For fixed $E$ the period log is $O_{a,t,E,m}(U^2)$, bounding the rank product and the chosen prime powers separately. Take $U$ a sufficiently small constant times $\sqrt{\log Z}$ to get a period at most $Z^{\epsilon/2}$ and the stated list size. Under Dirichlet GRH the prime number theorem in this reduced progression on $[Z,2Z]$ has error $O(\sqrt Z\log^2(ZM))$ for period $M$; taking the constant small enough that $M\le Z^{\min(\epsilon/2,1/4)}$ gives the quantitative prime assertion.

## The effective shift one with squarefree exponents

There is still an unconditional simultaneous construction when the exponent in $2^n+1$ is itself required to be **squarefree**, although a fixed odd witness prime cannot recur on prime exponent rows for this shift.

Take all odd squarefree $u\in(U/2,U]$, put $d_u=2u$, and choose a primitive prime $p_u$ as above, so that $p_u>U$. There are $\gg U$ such indices and their tame phases $n\equiv u\bmod 2u$ are compatible. If $p_u$ is Wieferich, this tame class already ensures $p_u^2\mid2^n+1$. If it is ordinary, the square phase modulo $2u p_u$ forces $p_u\mid n$, and among its lifts modulo $2u p_u^2$ choose one with $p_u^2\nmid n$. These can be combined by CRT because no chosen $p_u$ divides another order. The resulting class $b\bmod M$ has odd members and $\gcd(b,M)$ squarefree: the odd part of the tame least common multiple is a least common multiple of squarefree numbers, and each additionally imposed $p_u$ divides $b$ exactly once. The period log is $O(U^2)$ as above.

For completeness, Möbius inversion gives the squarefree count in this progression on $[Z,2Z]$ as $ZD/M+O(\sqrt Z)$, where
$$
 D=\prod_\ell\left(1-\frac{\gcd(\ell^2,M)}{\ell^2}
       \mathbf 1_{\gcd(\ell^2,M)\mid b}\right)
 \gg \frac{\varphi(M)}{M}.
$$
Indeed $n\equiv b\bmod M,\ v^2\mid n$ gives one least-common-multiple progression when consistent; the errors for $v\le\sqrt{2Z}$ and the tail of the main term are both $O(\sqrt Z)$, using $\gcd(v^2,M)\le M$ in the tail. The local factors are positive by the squarefree gcd condition. With $U$ a sufficiently small constant times $\sqrt{\log Z}$ we have $M\le Z^{\min(\epsilon/2,1/4)}$. Thus for every fixed $\epsilon>0$ there are $\gg_\epsilon Z^{1-\epsilon}$ squarefree exponents in $[Z,2Z]$ with $\gg_\epsilon \sqrt{\log Z}$ different odd prime squares dividing $2^n+1$.

