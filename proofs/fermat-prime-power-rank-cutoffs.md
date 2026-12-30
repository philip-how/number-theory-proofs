# Prime-factor cutoffs in prime-power rank layers

Let $M$ and $h\ge1$ be fixed positive integers. For a prime parameter $r$, consider prime divisors of exact order $\operatorname{ord}_p(2)=Mr^h$. All but a relative density-zero set of prime $r$ have no such prime below
$$
 Mr^h\,u(r),\qquad u(r)=o(\log r).
$$
For a sufficiently small fixed $c=c(M,h)>0$, a positive lower relative density of prime $r$ have no such prime below $cMr^h\log r$. This rules out every prime divisor of the indicated rank in that range, including potential Wieferich square witnesses.

For $h=1$ and any fixed $M$, there is a stronger *conditional* statement: under Dedekind GRH the cutoff is $MrK(r)$ for any $K(r)\ge1$ with $\log K(r)=o(\log r)$ on a relative density-one set, or $Mr^{1+\eta}$ on a positive lower relative density set for some fixed $\eta>0$. None of the cutoffs excludes all primes at the indicated rank.

## Unconditional proof

Write $p=Ma r^h+1$. For $X\le r\le2X$ it suffices to count the prime pairs $r,Ma r^h+1$ for $1\le a\le K$, where $\sqrt{\log X}\le K\le\log X$. Padding $K$ covers any smaller cutoff. We prove an upper bound
$$
 O_{M,h}\!\left(\frac{KX}{(\log X)^2}\right)+o(X/\log X). \tag{1}
$$
For $h=1$ this also follows directly by the two-linear-form Selberg sieve, since the correction $\prod_{q\mid Ma,\ q>2}(q-1)/(q-2)$ has bounded average over $a$ (expand it over squarefree divisors). The following argument treats the remaining case $h\ge2$.

For a prime $q$ not dividing $M$, let $\rho_a(q)$ count the nonzero roots of $MaT^h+1$ modulo $q$. Remove the fixed primes $q\le h+1$ and $q\mid M$ from the sieve. Use the residue $r=0\bmod q$ for all other small primes and also the $\rho_a(q)$ roots for primes in two ranges: $q\le y=K^{1/40}$ and $U<q\le z$, where $U=(\log X)^C$ for a sufficiently large fixed $C$ and $z$ is a sufficiently small fixed power of $X$ depending on $h$. The local sieve product factors into
$$
 V_a(z)=
 \prod_{q\le z}(1-1/q)\,B(a)\!
 \prod_{U<q\le z}(1-\rho_a(q)/(q-1)),
 \qquad
 B(a)=\prod_{q\le y}(1-\rho_a(q)/(q-1)),
$$
where the fixed omissions are understood.

We use the upper-bound Selberg sieve in the following uniform form. With at most $h+1$ forbidden classes per prime, all sufficiently small primes omitted, it gives $O_h(XV_a(z)+X^{1/2+o(1)})$ survivors. To check uniformity, take divisor level $R=X^{1/4}$ and $z=R^{1/(8(h+1))}$. In the product for $V_a(z)^{-1}$ each squarefree divisor of the sieving primes has weight $\prod_{q\mid d}\nu_q/(q-\nu_q)$, with $\nu_q$ the number of forbidden classes. Under normalized product weights, the mean of $\log d$ is $\sum_{q\le z}(\nu_q/q)\log q\le2(h+1)\log z$. Markov's inequality puts at least half of the weight on $d\le R$, giving the needed Selberg denominator. The Selberg coefficients are bounded by $\prod_{q\mid d}(1-\nu_q/q)^{-1}$, of polylogarithmic size; residue-count errors are $O(\nu_{[d,e]})=X^{o(1)}$ for $d,e\le R$. Summing gives the displayed error. The same one-class argument at length $K$ is valid with $y=K^{1/40}$ and level $K^{1/4}$.

### Large primes in the sieve

The splitting field of $MaT^h+1$ is
$$
 L_a=\mathbb Q(\zeta_h,(-1/(Ma))^{1/h}).
$$
Its degree is bounded in terms of $h$, and $\log |D_{L_a}|\ll_{M,h}\log(2a)$: scale a root by $Ma$ to use a monic integral binomial, then use its discriminant and the discriminant inequality for composita. At unramified primes the number of roots is the number of fixed points of the Frobenius permutation on its $h$ roots. The mean over the Galois group is the number of orbits, at least one even for reducible binomials.

Apply [Thorner–Zaman, Theorem 1.1](https://doi.org/10.2140/ant.2019.13.1039) and partial summation. Its relative errors, which are bounded by exponentials in $-\log t/\log(D_{L_a}n_{L_a}^{n_{L_a}})$ and $-\sqrt{\log t/n_{L_a}}$, have bounded integral against $dt/(t\log t)$ from $U$ to infinity, uniformly in $a\le K$. The possible exceptional-zero term also has bounded integral if $(1-\beta)\log U$ is bounded below. It follows in that case that
$$
 \sum_{U<q\le z}\frac{\rho_a(q)}q
 \ge \log\log z-\log\log U-O_{M,h}(1).
$$
The final product in $V_a(z)$ is therefore $O_{M,h}(\log U/\log z)$.

Here is how to handle the exceptional term without assuming a zero-free region stronger than the classical theorems. For these Galois splitting fields, [Stark's descent](https://geodesic.mathdoc.fr/item/IM_1974__23_142257/) puts a sufficiently close exceptional zero in a quadratic subfield. All such conductors are bounded by $(\log X)^{O_{M,h}(1)}$. By Landau–Page, at most one primitive quadratic character in that range can have $1-\beta\ll_{M,h}1/\log\log X$ with sufficiently small constant; all other zeros give the bounded integral. Let $F=\mathbb Q(\zeta_h)$. The finitely many quadratic fields in $F$ have harmless fixed zeros. If $h$ is odd, $[L_a:F]$ is odd and there are no other quadratic fields.

If $h$ is even, the one remaining possible quadratic field $E=\mathbb Q(\sqrt d)\not\subset F$ can occur in only $O_{M,h}(\sqrt K)$ cofactors $a\le K$. In fact put $c_a=-1/(Ma)$. Those $a$ with $c_a$ square in $F$ lie in finitely many rational squareclasses. Otherwise $L_a/F$ is cyclic and its unique quadratic subextension is $F(\sqrt{c_a})$. If it contains $E$, then $F(\sqrt{c_a})=F(\sqrt d)$, so $c_a/d$ is square in $F$. Again this puts $a$ in only finitely many rational squareclasses, with the number independent of $d$. Each class has $O(\sqrt K)$ positive integers at most $K$. For these exceptional cofactors alone, use Siegel's theorem and replace $U$ by $\exp((\log X)^{2\gamma})$ for arbitrarily small fixed $\gamma>0$: we have $1-\beta\gg_{M,h,\gamma}(\log X)^{-\gamma}$. Their upper bounds are $O(X/(\log X)^{2-2\gamma})$ per cofactor, even ignoring $B(a)$. Since $K\le\log X$, take $\gamma<1/4$ to make their total $o(X/\log X)$.

### Recovering the small-prime factor by averaging

For each $q\le y$ not omitted, independently choose a uniform $x_q\in\mathbb F_q^\times$. Then $B(a)$ is exactly the probability that $Ma x_q^h+1\ne0\bmod q$ at every such prime. For every realization, the forbidden condition specifies one residue class of $a\bmod q$, irrespective of $x_q$ or $h$. The one-dimensional upper-bound sieve over $a\le K$ thus gives $O_{M,h}(K/\log y)$ survivors, uniformly over the sampled classes. Taking the expectation yields
$$
 \sum_{a\le K} B(a)\ll_{M,h} K/\log K.
$$
The ordinary prime product in $V_a(z)$ costs $1/\log X$, and the large-prime product costs $\log U/\log X$. Since $\log U\asymp\log\log X\asymp\log K$, the averaged small-prime factor cancels this loss. This proves (1) after adding the exceptional cofactors and the Selberg residue-count errors. Comparing with the prime number theorem gives the stated density and small-constant claims.

## A polynomial cutoff under Dedekind GRH when $h=1$

Write $p=Ma r+1$ with arbitrary fixed $M$. Exact order $Mr$ makes 2 an $a$-th power modulo $p$. For odd squarefree sieve divisors $d$ of $r$, these primes split completely in
$$
 L_{a,d}=\mathbb Q(\zeta_{Mad},2^{1/a}).
$$
The degree is $\delta_a\varphi(Mad)$ with
$
 \delta_a=\begin{cases}
 a/2,&2\mid a\text{ and }8\mid Ma,\\
 a,&\text{otherwise}.
 \end{cases}
$
Indeed the radical extension over the cyclotomic base is cyclic of degree $\delta_a$ dividing $a$; its base contains $2^{1/(a/\delta_a)}$. An abelian extension of $\mathbb Q$ cannot contain $\mathbb Q(2^{1/j})$ for $j>2$, since this latter field is real and not normal. The quadratic field $\mathbb Q(\sqrt2)$ has conductor 8, so it is present in the cyclotomic base exactly when $8\mid Mad$, equivalent to $8\mid Ma$ for odd $d$. Thus the radical degree is independent of $d$ in this sieve and is always at least $a/2$. Omitting the single sieve prime 2 changes only an absolute factor in the estimates below. This treatment includes the two smallest dyadic ranks $M=2,4$.

The GRH prime ideal theorem, divided by the degree, counts split primes in $[MaX+1,2MaX+1]$ with main term the logarithmic-integral difference divided by $\delta_a\varphi(Mad)$ and error $O_M(\sqrt{aX}\log^2X)$, uniformly for $d,a$ up to fixed powers of $X$. In detail, prime ideals of higher residue degree contribute $O(\sqrt{aX}\log^2X)$ after division, and the logarithm of the root discriminant is $O_M(\log(2ad))$ by the cyclotomic and radical discriminant bounds. The relative local sieve density is $\varphi(Ma)/\varphi(Mad)$, of dimension one. For a prime $q$, it is $1/q$ when $q\mid Ma$ and $1/(q-1)$ otherwise. Accordingly $(1-g(q))/(1-1/q)=1+O(q^{-2})$ at the primes outside $Ma$, uniformly in $a$.

Sieve the variable $r=(p-1)/(Ma)$ to divisor level $X^{1/8}$. The usual dimension-one Selberg upper bound gives
$$
 \ll_M \frac{X}{\log^2X}\,
    \frac{Ma}{\delta_a\varphi(Ma)}
       + X^{3/4+o(1)}\sqrt a
$$
for each $a\le X^\eta$. Summing uses $\sum_{a\le K}1/\varphi(a)\ll\log(2K)$, which follows by the divisor expansion of $a/\varphi(a)$. Hence the total is
$$
 \ll_M X\log(2K)/\log^2 X
       +X^{3/4+o(1)}K^{3/2}.
$$
For $K=X^{o(1)}$ this is $o(X/\log X)$. For $K=X^\eta$ with a sufficiently small fixed $\eta>0$ it is less than a fixed fraction of the available prime $r$ on each large dyadic interval. This proves the conditional cutoffs.

For example, at $n=16r$ any odd divisor of $2^n+1$ has exact order $32$ or $32r$. The first layer is the single squarefree factor $2^{16}+1=65537$, which remains valuation one for prime $r\ne 65537$ by the lifting-the-exponent formula. Thus for this sequence the results really do exclude square divisors with $p$ below the respective cutoffs, but leave larger primes at rank $32r$ uncontrolled. More generally the unconditional bounds apply separately to each fixed rank layer $2^{s+1}r^j$ for $1\le j\le h$ on the ray $n=2^s r^h$.

## A cofactor progression excluded throughout composite ranks

Fix any $z\ge3$. There is a reduced arithmetic progression of primes such that, for every integer $m>1$ composed entirely of primes from this progression, the following holds simultaneously for every $s\ge0$. Put $C=2^{s+1}$. For **every** divisor $d>1$ of $m$, no prime of exact order $Cd$ has residual index $k=(p-1)/(Cd)$ when either:

1. $1+Ck$ has a prime divisor at most $z$, which includes all $1\le k\le(z-1)/C$; or
2. $k$ is sufficiently large and lies in a specific reduced class modulo a fixed $M$. The modulus is independent of $s$; the class can depend on $s$.

This excludes whole classes of actual prime divisors, not just square witnesses. The second condition includes infinitely many prime residual indices. The integer class has counting function $\asymp X(\log X)^{1/\varphi(D)-1}$, where $D$ is its prime progression modulus. This gives a large but density-zero family of composite rows. No assertion is made for the complementary residual indices.

Let $P_z$ be the product of the odd primes up to $z$. Choose a prime $q_0>z$ with $q_0\equiv1\bmod P_z$, $q_0\equiv7\bmod8$. The progression of prime factors will refine these two congruences. Then $d\equiv1\bmod P_z$, and every prime $p=1+Cdk$ is larger than $z$, since $d>z$. An odd prime at most $z$ dividing $1+Ck$ would also divide $p$; the prime $2$ cannot divide $1+Ck$. This proves the first exclusion.

For the second use the following covering of all integers $t$ by residues $t\equiv a\bmod h$:
$
 (a,h)=(0,3),(0,4),(0,5),(1,6),(6,8),(3,10),(5,12),
 (11,15),(7,20),(10,24),(2,30),(34,40),(59,60),(98,120).
$
The covering is checked by the 120 residues modulo $120$. For each distinct $h$ choose a primitive prime divisor $\ell_h$ of $q_0^h-1$ by Bang–Zsigmondy; the exceptional cases do not occur at $q_0>z\ge3$, $h\ge3$ with $q_0\ne2$. The $\ell_h$ are distinct (their orders are distinct) and larger than $z$ (all odd primes up to $z$ have order one). Set $M=\prod_h\ell_h$ and $D=8P_z M$, and restrict the prime factors of $m$ to $q\equiv q_0\bmod D$, a reduced class. The stated count of $m$'s is the usual Wirsing mean-value estimate, using prime number asymptotics in this fixed progression with density $1/\varphi(D)$. Omitting finitely many small primes from the progression does not change this order of magnitude.

For each $s$, choose the reduced class $k\bmod M$ defined by $k\equiv-(Cq_0^a)^{-1}\bmod\ell_h$ for each $(a,h)$. A divisor $d$ with $t=\Omega(d)$, counting multiplicity, satisfies $d\equiv q_0^t\bmod\ell_h$. Taking a covering congruence for $t$ makes $1+Cdk$ divisible by the corresponding $\ell_h$, a proper factor for $k\ge\max_h\ell_h$. The residue class for $s$ recurs when $s$ is increased by a multiple of $\operatorname{lcm}_h\operatorname{ord}_{\ell_h}(2)$.

Finally, if $2^{2^s}+1$ is squarefree, every square witness in $2^{2^s m}+1$ must be genuinely base-2 Wieferich, with exact order $Cd$ for some $d>1$ dividing $m$. Indeed each prime $q\mid m$ is $7\bmod8$, so the order of $2\bmod q$ is odd and $q$ cannot divide this value. The valuation formula for $2^{2^s m}+1$ then shows that ordinary prime divisors have valuation one and all prime divisors of the squarefree anchor retain valuation one. The cofactor exclusions therefore constrain every remaining square witness in all layers of these composite rows.


## A growing cutoff valid at every level of the same prime ray

The polynomial cutoff above treats one fixed level. A smaller cutoff can instead be imposed simultaneously at *all* levels of the same ray. Fix a dyadic coefficient \(M=2^{s+1}\) and \(0<\kappa<1/4\). Under the checked Dedekind ERH input, for every large \(R\) there are at least \(R^{1-2\kappa-o(1)}\) primes \(r\in[R,2R]\) such that, for every \(j\ge1\), any prime \(p\) of exact order \(Mr^j\) has
\[
 (p-1)/(Mr^j)>\lfloor\kappa\log R\rfloor .
\]
This is a lower bound for actual prime factors, uniform in the unbounded level \(j\). The larger residual-index Wieferich obstructions are not excluded.

Put \(H=\lfloor\kappa\log R\rfloor\), and let \(Q\) be the squarefree product of the primes up to \(\sqrt{MH+1}\) together with the primes \(1\bmod M\) up to \(MH+1\). Every number \(Mh+1\), \(1\le h\le H\), has a prime divisor in \(Q\): if composite it has one up to the square root, and if prime it qualifies in the second group. By the prime number theorem in this fixed progression, \(\log Q=(M/\varphi(M)+o(1))H=(2+o(1))H\). Impose \(r\equiv1\bmod Q\). For every \(j\ge1\), \(Mr^j h+1\equiv Mh+1\bmod Q\); the indicated divisor is proper when \(r\in[R,2R]\) and \(R\) is large. Hence none of these candidates is prime. The GRH prime number theorem for arithmetic progressions supplies \(\asymp R/(\varphi(Q)\log R)\) primes \(r\) in this class, since \(Q=R^{2\kappa+o(1)}\) lies below \(R^{1/2-\epsilon}\) for some fixed \(\epsilon>0\). This proves the first bound.

Alternatively, for \(0<\kappa'<1/2\), impose \(r\equiv1\bmod\prod_{\ell\le\kappa'\log R}\ell\). The same argument gives at least \(R^{1-\kappa'-o(1)}\) prime bases \(r\), and at every level the residual \(h\) of any actual factor must make \(Mh+1\) coprime to all primes at most \(\kappa'\log R\). This is a growing roughness constraint, not just a fixed list of forbidden multipliers.

There is a limitation of this divisibility-wheel proof. For fixed \(r\) and any finite auxiliary list of primes not equal to \(r\), take \(j\) divisible by all their orders for \(r\). The candidates reduce to \(Mh+1\) at every auxiliary prime; hence those particular primes can prove compositeness at all levels only for multipliers whose \(Mh+1\) has a factor in the list.


## Explicit polynomial exponent for the first prime layer under Dedekind GRH

Let $M=2^m$, $m\ge1$ fixed. Among primes $r\in[X,2X]$, the proportion with a prime $p$ of exact order $Mr$ and residual index $(p-1)/(Mr)\le X^\eta$ is at most
$$
C_m\log\frac{1+\eta}{1-3\eta}+o(1),
\qquad 0<\eta<1/3,\qquad
C_m=\begin{cases}2&m=2,\\1&m=1\text{ or }m\ge3.\end{cases}
$$
Thus a positive lower relative density of prime bases $r$ have their exact-order factors beyond $Mr^{1+\eta}$ for every fixed $\eta<(e^{1/C_m}-1)/(1+3e^{1/C_m})$: approximately $0.18769$ for $C_m=1$ and $0.10910$ for $C_m=2$. Here all primitive factors in the window are excluded, not just squares. The full squarefree question still requires larger witnesses to be controlled.

Write $p=Mar+1$. If $r$ is prime and $p>2^M$, exact order $Mr$ is equivalent to $2$ being an $a$-th power but not a $2a$-th power modulo $p$. Indeed the first forces order dividing $Mr$, the second forces full $2$-part, and order $M$ is too small. For odd squarefree $d$, impose $d\mid r$ by combining these two splitting tests:
$$
L_{a,d}=\mathbb Q(\zeta_{Mad},2^{1/a}),\qquad
T_{a,d}=\mathbb Q(\zeta_{Mad},2^{1/(2a)}).
$$
The corresponding tests with $2d$ in place of $d$ impose even $r$, which is subtracted. The radical degree of the $w$-root, $w=a$ or $2a$, over the cyclotomic field is $w$, or $w/2$ precisely if $w$ is even and the base contains $\sqrt2$. In fact its degree divides $w$, say $D$; then $2^{D/w}$ belongs to the abelian base, and the real field generated by the $j$-th root of 2 is non-Galois for $j=w/D>2$. The quadratic case has conductor 8. Log root discriminants are $O_M(\log(2ad))$ by the cyclotomic and relative binomial discriminants.

Relative to the splitting density of $L_{a,d}$, the exact gate with odd $r$ has the following factors $f_m(a)$, independent of odd $d$:

| $m$ | odd $a$ | $v_2(a)=1$ | $4\mid a$ |
|---|---:|---:|---:|
| 1 | $1/4$ | 0 | $1/4$ |
| 2 | $1/2$ | $1/4$ | $1/4$ |
| $\ge3$ | 0 | $1/4$ | $1/4$ |

For $m=1$ and odd $a$, the nonsquare condition and odd $r$ give $p\equiv3\bmod8$. Count it as splitting in $L_{a,d}\mathbb Q(\sqrt{-2})$ minus splitting in $L_{a,d}\mathbb Q(\zeta_8)$. The 2-power fields are disjoint from $L_{a,d}$ since the latter's radical degree over its odd-conductor base is odd. For $m=1$, $v_2(a)=1$ is impossible: an even-power residue is a square, but $p\equiv5\bmod8$. For $m=2$ and odd $a$, the nonsquare condition is automatic once $r$ is odd, while for $m\ge3$ and odd $a$ it is impossible. In the remaining even cases the degree doubles independently when imposing $2a$-th powers and when adjoining $\zeta_{2Mad}$, so inclusion–exclusion gives $1-1/2-1/2+1/4=1/4$. These are signed sums of complete-splitting counts. The [GRH prime ideal theorem](https://arxiv.org/abs/1312.4463), divided by the field degree, gives error $O_M(\sqrt{aX}\log^2 X)$ per test for $d\le X$.

For fixed $a$, the unsifted main term is
$$
Y_a=\frac{f_m(a)\bigl(\operatorname{Li}(2MaX+1)-\operatorname{Li}(MaX+1)\bigr)}{\delta_a\varphi(Ma)},
\qquad
\delta_a=\begin{cases}a/2&2\mid a,\ 8\mid Ma,\\a&\text{otherwise}.\end{cases}
$$
Adding a squarefree odd divisor $d\mid r$ multiplies this by the multiplicative density $g_a$ with $g_a(q)=1/q$ for $q\mid Ma$ and $1/(q-1)$ otherwise. Selberg upper weights of support $d\le R_a$ give at most
$Y_a/G_a(R_a)+O_M(\sqrt{aX}R_a^2(\log X)^A)$, with an absolute $A$ and
$$
G_a(R)=\sum_{\substack{d\le R\\d\text{ odd squarefree}}}\prod_{q\mid d}\frac{g_a(q)}{1-g_a(q)}
=\frac{\log R}{2C_2}\prod_{\substack{q\mid a\\q>2}}\left(1-\frac1{(q-1)^2}\right)+O(1),
\quad C_2=\prod_{q>2}\left(1-\frac1{(q-1)^2}\right).
$$
The error $O(1)$ is uniform: factoring $\zeta(s+1)$ off the series of the summand leaves Euler factors with nonconstant coefficients $O(q^{-2})$, absolutely convergent uniformly for $\Re s\ge-1/4$. Harmonic summation and evaluating this factor at zero give the display. The individual Selberg weights are bounded by $\prod_{q\mid d}(1-g_a(q))^{-1}$, a fixed power of $\log X$ by Mertens, accounting for the error in the square. Every prime $r$ is counted by the upper weight since $r>R_a$.

Set $R_a=X^{1/4}a^{-3/4}/(\log X)^B$ with $B$ large. The errors sum to $o(X/\log X)$ because their $a$-dependence is $1/a$. Using the displayed $G_a$ and $\log p=\log X+\log a+O_M(1)$, the main bound is
$$
X\sum_{a\le X^\eta}\frac{W_m(a)}{(\log X+\log a)\log R_a}+o(X/\log X),
\quad
W_m(a)=\frac{4C_2}{a}f_m(a)(1+\mathbf1_{2\mid a,\,8\mid Ma})
\prod_{\substack{q\mid a\\q>2}}\frac{q-1}{q-2}.
$$
The odd multiplicative product has harmonic average $C_2^{-1}$, from expanding its factors as $1+1/(q-2)$ and using convergence of the resulting coefficient sum weighted by $(1+\log d)/d$. Fixed $2$-adic classes have their usual harmonic weights. The table therefore gives $\sum_{a\le U}W_m(a)=C_m\log U+O_M(1)$. Partial summation reduces the main bound divided by $X/\log X$ to
$$
C_m\int_0^\eta\frac{4\,du}{(1+u)(1-3u)}
=C_m\log\frac{1+\eta}{1-3\eta}.
$$
The bound counts all pairs, so it also bounds the number of bad rows. If necessary enlarge $\eta$ slightly within the admissible range to absorb the constant when replacing $X^\eta$ by $r^\eta$.


## Unconditional constants for the first dyadic layer

For $M=2^m$ and $h=1$ one can make the unconditional logarithmic cutoff explicit. On prime rows $r\in[X,2X]$, the relative upper fraction with an exact-order prime $p=Mar+1$ for $a\le C\log X$ is at most $4C+o(1)$ if $m=1$ or $m\ge3$, and $8C+o(1)$ if $m=2$. Thus corresponding positive relative lower densities hold for any fixed $C<1/4$ or $C<1/8$, respectively. The minus rank $\operatorname{ord}_p(2)=r$, written $p=2ar+1$, has the same bound $4C+o(1)$. No Dedekind GRH is used here.

Fix $a\le C\log X$ and sieve the prime variable $r$ for primality of $Mar+1$, in odd sieving primes. For $q\nmid Ma$ the forbidden fraction among prime $r$ is $1/(q-1)$; for $q\mid Ma$ it is zero. We may also restrict $r$ to a single odd class modulo 4, in which case the unsifted prime mass is halved. The Selberg level $R=X^{1/4}/(\log X)^B$, with fixed large $B$, gives an upper main term
$$
(8C_{\rm tw}+o(1))\frac{X}{\log^2 X}
\prod_{\substack{q\mid a\\q>2}}\frac{q-1}{q-2},
\qquad C_{\rm tw}=\prod_{q>2}\left(1-\frac1{(q-1)^2}\right),
$$
before any modulo-4 restriction. Here the Selberg denominator is
$(2C_{\rm tw})^{-1}\prod_{q\mid a,\,q>2}(q-2)/(q-1)\cdot\log R+O((\log\log X)^{O(1)})$.
Indeed factor the series of the sieve weights as $\zeta(1+s)$ times an Euler product. The unrestricted local factors have nonconstant coefficients $O(q^{-2})$ at $s=0$; the modified factors at $q\mid a$ have absolute sum and log-weighted sum bounded by fixed powers of $\log(2a)$. Harmonic convolution gives the uniform stated error. The singular factor and its inverse are at most polylogarithmic in $2a$.

For the remainder of the upper sieve use Bombieri–Vinogradov for the least common multiples of divisors in the squared Selberg weight, with moduli at most $4R^2$. Polynomial divisor weights are harmless: Cauchy–Schwarz uses the ordinary $O(X/\log^A X)$ Bombieri–Vinogradov total at any fixed $A$ as one factor, and for the other uses the trivial $O(X/\phi(d))$ error and the usual divisor-moment bound. The Selberg coefficient bound is polylogarithmic in $X$. Taking $B,A$ sufficiently large gives $o(X/\log^2 X)$ uniformly in $a$, including the modulo-4 restriction.

Now impose only the necessary 2-adic order conditions. If $m=1$ and $a$ is odd, the exact order $2r$ forces a nonsquare at $p\equiv3\bmod4$, hence $p\equiv3\bmod8$ and one class of $r\bmod4$. The class $v_2(a)=1$ is impossible, since $p\equiv5\bmod8$ would be a nonsquare with an order not containing its full 2-part. All $4\mid a$ may be counted. Thus the mean parity weight is $1/2$. If $m=2$, upper bound all classes, weight one. If $m\ge3$, odd $a$ is impossible since $p\equiv1\bmod8$ is a square but the order would contain the full 2-part; the mean weight is $1/2$. For the minus rank $r$ a square is required; the same cases as $m=1$ apply, except that the restricted class for odd $a$ is $p\equiv7\bmod8$.

On each of these fixed 2-adic classes the odd-prime correction has mean $C_{\rm tw}^{-1}$. This follows by expanding its factors $1+1/(q-2)$ and summing their coefficients with the reciprocal weight $1/d$. Summing the main bound through $C\log X$ and dividing by $(1+o(1))X/\log X$ proves the fractions asserted above. This sieves actual primitive factors, regardless of whether they happen to be Wieferich; factors at much larger residual index are not addressed.

## Local digits of the full primitive layer

Fix a color \(A=2^{2^s}\), let \(r\) be an odd prime not dividing \(A+1\), and put \(h=v_r(2^{r-1}-1)\). For every \(b\ge1\) write
\[
 M_b=\frac{A^{r^b}+1}{A^{r^{b-1}}+1}=\prod_i (1+2r^b k_i)^{e_i}.
\]
This representation uses the actual primitive primes: the numerator and denominator cannot have a common prime divisor of the quotient except \(r\), by evaluating the alternating quotient polynomial at \(-1\); the quotient is \(1\bmod r\). Thus each prime of the quotient has exact order \(2r^b\) for \(A\). There is an exact identity
\[
 v_r(M_b-1)=h+b-1.
\]
Indeed, with \(m=r^{b-1}\), \(M_b-1=A^m((A^{r-1})^m-1)/(A^m+1)\), the outside factors are \(r\)-adic units, and lifting the exponent gives the valuation (the power \(2^s\) does not change \(h\)). If \(b\ge h\), the first nonzero digit reads
\[
 \sum_i e_i k_i\equiv C_r r^{h-1}\pmod{r^h},\qquad
 C_r\equiv\frac{A}{2(A+1)}\,\frac{A^{r-1}-1}{r^h}\pmod r,\quad C_r\ne0.
\]
The product's quadratic terms vanish modulo \(r^{h+b}\); the leading digit of \(((A^{r-1})^m-1)/r^{h+b-1}\) is independent of \(b\) by binomial expansion. Without the bound \(b\ge h\), it still follows that some \(k_i\) has \(v_r(k_i)\le h-1\). If the layer has just one prime support, exact lifting gives \(v_r(k_1)+v_r(e_1)=h-1\).

On the first layer \(b=1\), if \(r\) is itself Wieferich then \(\sum_i e_i k_i\equiv0\bmod r\) and the sum is at least \(r\). For \(K=\max k_i\), monotonicity of \(x/\log(1+2rx)\) and \(\log M_1\le r\log A\) give \(K\log A\ge\log(1+2rK)\). Substituting the initial logarithmic lower bound for \(K\) back on the right proves that some primitive prime is at least
\[
 \frac{2r}{\log A}\big(\log r+\log\log r-O_A(1)\big).
\]
If the first layer has just one prime support, then \(e_1<r\) for large \(r\) at fixed \(A\), hence \(v_r(k_1)=h-1\) and the single support prime is at least \(2r^h+1\). With more than one supporting prime the large companion need not itself be the Wieferich square witness.

There is also a restriction on any infinite nested prime chain \(p_{i+1}=a_i p_i+1\) with positive integral residual multipliers: the multipliers cannot be eventually periodic. Otherwise, start a full period at a prime exceeding all the multipliers in the repeating block. One period iterates a fixed affine permutation of residues modulo this starting prime. Some positive number of periods returns its residue to zero, giving a strictly larger prime divisible by it. This argument does not exclude nonperiodic nested chains.


## Related conditional projected-order restriction

The [projected-order note](fermat-prime-rank-projected-order-erh.md) uses the same prime-rank sieve and a degree-divided rank-two Kummer count under the named Dedekind ERH. It additionally constrains the order of each fixed independent odd base in the ambient quotient \(\mathbb F_p^\times/\langle2\rangle\) for power-size residual indices below exponent \(1/3\), and gives a summable bounded-projected-order candidate sector with actual shifted-power phase deletion. These are restrictions on all primitive factors in the stated sector, not an unrestricted Wieferich exclusion.
