# Split quadratic restrictions and ordinary lifted orders of shifted powers

*AI-assisted proof note related to [Erdős #1102](https://www.erdosproblems.com/1102). These results concern actual prime-power divisors in specified order ranges, not whole squarefreeness.*

Put $X<n\le2X$ and write $T=\operatorname{ord}_{p^e}(a)$ at an actual hit $p^e\mid a^n+c$, with fixed integers $a\ge2$ and $c\ne0$. Omit primes dividing $ac$, and omit $p=2$. The first result assumes $a$ and $|c|$ are multiplicatively independent. The second does not.

## 1. Split quadratics at all lifted depths

Fix $a_i,b_i\in\mathbb Z$, $a_1a_2\ne0$, $\Delta=a_1b_2-a_2b_1\ne0$, and put $L_i(n)=a_i n+b_i$. For $D\ge2$, the number of distinct pairs $(n,p)$ witnessing $p^e\mid a^n+c$, $D\le T<2D$ and
$$
 T\mid L_1(n)L_2(n)
$$
at one or more depths $e\ge1$ is $O((X+D)/\log D)$, with constants depending only on the fixed coefficients and bases. In particular the entire restricted class is absent on density-one integer rows in any fixed linear order window. For $D\asymp X^\alpha$ with fixed $0<\alpha<1$, it is absent on density-one prime rows as well.

Define rational units $U_i=a^{b_i}(-c)^{a_i}$. At a hit, $U_i\equiv a^{L_i(n)}\bmod p^e$. If $R_i$ is its order then $R_i\mid T$, $R_1\mid L_2(n)$ and $R_2\mid L_1(n)$. Thus $\gcd(R_1,R_2)\mid\Delta$. Also the order of $U_1^{a_2}/U_2^{a_1}=a^{-\Delta}$ divides $\operatorname{lcm}(R_1,R_2)$, so this least common multiple is at least $T/|\Delta|$. Since it also divides $T$, we have $\min(R_1,R_2)\le\sqrt{2|\Delta|D}$.

For each choice of the side $i$ and small order $r$, use the nonzero integer marker obtained by clearing denominators in $U_i^r-1$. It has log height $O(r)$ by multiplicative independence. Each qualifying distinct prime consumes at least $\log D$ of this height, as the full power $p^e\ge T\ge D$ divides the marker numerator. For each such prime, side and $r$, retain the least depth appearing at a qualifying row. At any larger qualifying depth with the same labels, the row reduces to a hit at the selected depth, and both order restrictions descend. The two linear conditions there allow only one class modulo
$$
 \operatorname{lcm}\left(\frac{R_1}{\gcd(a_2,R_1)},\frac{R_2}{\gcd(a_1,R_2)}\right)
 \ \ge\ \frac{D}{|\Delta a_1a_2|}.
$$
The modulus divides $T<2D$. Summing the marker heights gives $O(D/\log D)$ classes. The integer count follows; in the prime window above, Brun–Titchmarsh gives $O_\alpha(X\log\log D/(D\log X))$ primes per reduced class. Nonreduced classes give none since their moduli are less than $X$.

**Prime rows at the critical order.** Suppose at least one $L_i$ is a fixed nonzero integral multiple of $n+h$ with fixed integer $h\ne0$. Let $\eta(X)\to0$ be positive. Then almost all primes $n\in(X,2X]$ admit no hit of this type in the entire window
$$
 X^{1-\eta(X)}\le T\le X^{1+\eta(X)}.
$$
To see this, group into dyadic order bands and set $\varepsilon=X^{-\eta(X)}(\log X)^{-3}$. If $\min R_i\le\varepsilon\sqrt D$, its marker count is $O(\varepsilon^2 D/\log D)$ (zero if the cutoff is below one). The summed integer incidence loss, even using the raw counts of these classes, is $o(X/\log X)$. Otherwise both orders are between $\varepsilon\sqrt D$ and $C\sqrt D/\varepsilon$, since their gcd is bounded and their lcm is at most $2D$. One of these orders divides the specified multiple of $n+h$. Dividing it by its gcd with the fixed multiplier changes its size by only a constant and gives a divisor of $n+h$. Thus every remaining row has a divisor of $n+h$ in a single interval $[y,z]$ with $y=X^{1/2-o(1)}$, $z=X^{1/2+o(1)}$, $z\ge2y$ and $z=y^{1+o(1)}$. The upper bound for divisors of a shifted prime in [Ford, Theorem 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf), together with his Theorem 1(v), gives $o(X/\log X)$ such primes. The window can be enlarged slightly to make endpoint conventions immaterial. This includes $T\mid n^2-1$ for odd prime rows.

## 2. A different exclusion: ordinary primes in lifted-order bands

Call $p\nmid a$ ordinary for $a$ if $a^{p-1}\not\equiv1\bmod p^2$, and put
$$
 \kappa=1-\frac{1+\log\log 2}{\log 2}.
$$
Let $L(X)\to\infty$. On density-one prime rows, no ordinary prime square divisor has its order modulo $p^2$ in
$$
 L(X)\le \operatorname{ord}_{p^2}(a)\le X^{3/2}(\log X)^b,\qquad b<\kappa.
$$
On density-one integer rows the same holds for $b<3/2+\kappa$. The constants and limiting claims allow any fixed $a,c$. There is no restriction on $T\bmod n$ in this second result.

For an ordinary prime write $t_p=\operatorname{ord}_p(a)$, so $T=p t_p$. Uniformly in $D$, the number of such primes with $D\le p t_p<2D$ is
$$
 \ll_a \frac{D^{2/3}}{(\log D)^{1+\kappa_0}}, \qquad 0<\kappa_0<2\kappa/3.
$$
Indeed take $A_0>\kappa_0$ and $\kappa_0/2<B_0<\kappa-\kappa_0$. For $p\le D^{2/3}/(\log D)^{A_0}$ count all primes. For $p\ge D^{2/3}(\log D)^{B_0}$ we have $t_p\le 2D^{1/3}/(\log D)^{B_0}$. The product of $a^j-1$ through this order cutoff has log height $O_a(D^{2/3}/(\log D)^{2B_0})$, and each counted prime consumes $\gg\log D$. In the middle, $t_p\mid p-1$ supplies a divisor of the shifted prime in a window around $D^{1/3}$ with endpoints differing from it by at most powers of $\log D$. Applying [Ford, Theorems 1(v) and 6](https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf) with upper endpoint for the prime of order $D^{2/3}(\log D)^{B_0}$ gives $O_a(D^{2/3}(\log D)^{-1-\kappa+B_0+o(1)})$. This proves the claimed band bound.

An actual hit for each counted $p$ occupies at most one class modulo $T$: if $-c$ is outside the generated unit subgroup there is no hit. Sum the class counts over dyadic $D$ at least a constant times $L(X)$. For integer rows use $(X/D+1)$ per class. The resulting $X$-term is $o(X)$ and the upper endpoint $U$ contributes $O(U^{2/3}/(\log U)^{1+\kappa_0})$, also $o(X)$ in the indicated range upon choosing $\kappa_0$ close enough to $2\kappa/3$. For prime rows use Brun–Titchmarsh through $D\le\sqrt X$; the reduced classes contribute at most a constant times
$$
 \frac{X}{\log X}\sum_{D\ge L(X)/2\ \mathrm{dyadic}}
              \frac{\log\log(3D)}{D^{1/3}(\log D)^{1+\kappa_0}}
       =o(X/\log X).
$$
The nonreduced classes in that range have no prime rows. For $D>\sqrt X$ use the integer count; its $X$-term is $o(X/\log X)$ and its upper endpoint is $o(X/\log X)$ for the stated prime cutoff. Neither argument removes ordinary primes of fixed tiny order or the Wieferich-prime tail.

## 3. The logarithmic endpoint, higher fixed depths, and fixed \(+3\)

Keeping the $\log\log$ gain in Ford's theorem strengthens §2 and treats every fixed depth $e\ge2$. Write $E=e-1$, $d=2E+1$, $\gamma=3/2-\kappa$. Now $T=p^E t_p$ at an ordinary prime. If $Z=\log D$ and $Z_2=\log\log D$, place the two cutoffs at
$$
 D^{2/d}Z^{-2E\kappa/d}Z_2^{-2E\gamma/d}
 \qquad\text{and}\qquad
 D^{2/d}Z^{\kappa/d}Z_2^{\gamma/d}.
$$
The low wing is bounded by the number of primes below its cutoff. In the high wing, $t_p\le 2D^{1/d}Z^{-E\kappa/d}Z_2^{-E\gamma/d}$; again charge distinct primes to the product of $a^j-1$ through that order. In the middle, use Theorems 1(v) and 6 of Ford with the upper prime cutoff as $x$. His normalized divisor-window parameter is of order $Z_2/Z$, giving a factor $Z^{-\kappa}Z_2^{-\gamma}$ in the proportion. All three wings therefore give
$$
 \#\{p\text{ ordinary}: D\le p^E t_p<2D\}
   \ll_{a,e} D^{2/d} Z^{-1-2E\kappa/d} Z_2^{-2E\gamma/d}.
$$
Summing classes as in §2 now excludes ordinary $p^e$ hits from growing lower cutoff $L(X)$ through
$$
 X^{d/2}(\log X)^{E\kappa}(\log\log X)^b,\qquad b<E\gamma,
$$
on density-one prime rows. On integer rows add $d/2$ to the displayed exponent of $\log X$. This holds for fixed $e$; no uniform claim in $e$ is needed.

For the actual fixed offset $2^n+3$ one can dispense with the growing lower cutoff on a fixed progression. Fix a large $Y$ and choose $L$ a common multiple of the $\varphi(p^e)$ for odd primes $p\le Y$, with no prime factors beyond $Y$ (their least common multiple works). Write $n=Lm$. No prime $p\le Y$ can obstruct at depth $e$: at odd $p\ne2$ the residue is $1+3=4\bmod p^e$, and at $2$ the term is odd. For $p>Y$ at an ordinary hit let $Q_p=\operatorname{ord}_p(-3)$. The exponent class for $m$ has modulus
$$
 p^E\operatorname{ord}_p(2^L),
$$
because $p\nmid L$, and it lies in one class modulo $p^E Q_p$. The sums $\sum_{p>Y}1/(p^E Q_p)$ and $\sum_{p>Y}1/\varphi(p^E Q_p)$ tend to zero independently of $L$: $Q_p\gg\log p$ by size of $(-3)^{Q_p}-1$, and $p\nmid Q_p$. For $T\le\sqrt M$ on $m\in(M,2M]$, the small-period main terms or Brun–Titchmarsh therefore cost an arbitrarily small proportion once $Y$ is fixed large. For larger $T$ the raw term for each $p$ is at most $LM/T+1$ and the preceding band bound applies; $L$ is fixed. Thus a positive proportion of integer multipliers, and a positive relative proportion of prime multipliers, avoid **all ordinary** $p^e$ with actual order below the respective cutoff in $n$, for any fixed $b<E\gamma$. The prime-power factors at Wieferich primes remain uncontrolled.
