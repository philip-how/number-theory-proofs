# Polynomial least-factor gaps on a positive proportion of prime exponents

On Dedekind ERH, there is an absolute $\delta>0$ such that on $\gg X/\log X$ primes $r\in(X,2X]$, every primitive prime factor of both $2^r-1$ and $2^r+1$ exceeds $r^{1+\delta}$. Here $3$ is a fixed nonprimitive factor of the plus sign and has exact valuation one. More generally the assertion can hold simultaneously for any prescribed finite collection of integer bases $A>1$, with constants allowed to depend on them. This eliminates small prime divisors, not the remaining large Wieferich squares. Research and proof drafting were AI-assisted.

Use the effective complete-splitting theorem on Dedekind ERH, as covered by the [independently checked ERH release](https://math.mit.edu/~drew/erh/). Fix $A$. For a primitive factor $p$ at an odd prime exponent $r$ either sign gives $p=2ar+1$, $a\ge1$, and $a$ divides the index of $A\bmod p$. Thus $p$ splits completely in
$$
 F_a=\mathbb Q(\zeta_{2a},A^{1/a}).
$$
The degree is $\gg_A a\varphi(2a)$. Indeed over the cyclotomic part, if a power $A^u$ is an $a$-th power, its real radical is in an abelian field (for this field the appropriate root of unity is present). Its real radical has square in $\mathbb Q$, since conjugates are all real and there are at most two real roots. Taking a fixed nonzero prime valuation of $A$ bounds the Kummer kernel by $O_A(1)$. The binomial discriminant in the cyclotomic tower yields log root discriminant $O_A(\log(2a))$, and only primes dividing $2a A$ ramify.

Sieve $r=(p-1)/(2a)$ by primes $\ell\nmid 2aA$ with $3\le\ell\le Z=X^{1/100}$. For a squarefree product $m$ of the sieve primes the condition $m\mid r$ and complete splitting in $F_a$ is just complete splitting in $F_a\mathbb Q(\zeta_m)$. The two fields are disjoint: a subfield of their intersection would be unramified at every prime dividing $m$, whose inertia groups generate the cyclotomic Galois group. Thus the new degree is $[F_a:\mathbb Q]\varphi(m)$, and the log root discriminant is $O_A(\log(2am))$.

Let $Y_a=(\operatorname{Li}(4aX+1)-\operatorname{Li}(2aX+1))/[F_a:\mathbb Q]$. The number in this prime interval satisfying the intersection test is
$$
 Y_a/\varphi(m)+O_A\!\left(\sqrt{aX}\,(\log(2aXm))^C\right)
$$
for an absolute $C$. The uniform normalized discriminant form follows by applying the prime ideal theorem to the compositum, dividing by its degree and discarding prime ideals of residue degree at least two and ramified primes. No estimate at depth $p^2$ is used.

The Selberg upper-bound sieve with weights supported on $d\le Z$ gives, for each $a\le X^\kappa$,
$$
 \#\{p=2ar+1 \text{ splitting in }F_a:\ X<r\le2X,\ r \text{ prime}\}
 \ll_A
 \frac{X}{\varphi(2a)(\log X)^2}\prod_{\ell\mid 2aA}(1+O(1/\ell))
 +O_A\!\big(\sqrt{aX}\,Z^4(\log X)^C\big).
$$
For the denominator, the local exclusion weight is $1/(\ell-1)$ on the chosen primes. Its reciprocal Euler product grows at least as $\log Z\prod_{\ell>2,\ \ell\mid2aA}(1-1/(\ell-1))$, with factors interpreted by directly omitting the indicated primes. Restriction to products $\le Z$ loses at most a constant factor by using primes up to a small fixed power of $Z$ and Markov on the logarithm of the random product. The displayed error uses only $|\lambda_d|\le d$, at most $Z^2$ pairs, and the normalized split estimate at $[d,e]\le Z^2$. Actual prime $r>X$ passes all these tests.

Summing over $a\le X^\kappa$ gives $O_A(\kappa X/\log X)+o_A(X/\log X)$ for $0<\kappa\le1/10$; the constants in the first term are independent of $\kappa$. For the main term use $\sum_{a\le K}a^{-1}\prod_{\ell\mid a}(1+C/\ell)\ll_C\log(2K)$, by expanding the product into divisors and the convergent series $\sum_d\mu^2(d) C^{\omega(d)}/d^2$. For the error use $\sqrt X\,Z^4 \sum_{a\le X^\kappa}\sqrt a\ll X^{0.54+1.5\kappa}$. Thus a sufficiently small fixed $\kappa>0$, reduced further for a finite menu of bases, leaves a positive proportion of the prime exponents with no such $p$. Taking $\delta<\kappa$ gives the stated size gap.

For the base 2 and prime $r>3$, a primitive ordinary square would require $p\mid r$, because its order gains a factor $p$ modulo $p^2$; this contradicts $p\ge2r+1$. Thus a square divisor on the surviving rows can only come from a genuine Wieferich prime beyond the size cutoff. No bound here rules out such large primes.


## Explicit exponent for the two signs at base 2

With the exact local factors, the preceding conclusion holds for every
$$
 \delta<\frac{\sqrt e-1}{1+3\sqrt e}=0.109099\ldots .
$$
We give the change from the [exact-order sieve already used for a single sign](fermat-prime-power-rank-cutoffs.md). Jointly, the two orders $r,2r$ are equivalent, for $p=2ar+1>3$ and prime $r$, to $A=2$ being an $a$-th power. No subtraction of the $2a$-th-power condition is needed. For an odd squarefree sieve divisor $m$, use $F_{a,m}=\mathbb Q(\zeta_{2am},2^{1/a})$. Enforcing odd $r$ contributes a relative factor $f(a)=1/2$ in the split count when $a$ is odd or $4\mid a$, and $f(a)=0$ when $v_2(a)=1$: the latter would give $p=5\bmod8$ although $2$ must be a square. In each nonempty case adjoining $\zeta_{4am}$ doubles the degree while leaving the radical degree fixed. That radical degree is $a/2$ if $4\mid a$, and $a$ if $a$ is odd, by the real-radical degree argument and the conductor 8 of $\mathbb Q(\sqrt2)$.

Now include every odd sieve prime, including $q\mid a$ with local weight $1/q$ rather than $1/(q-1)$. The exact Selberg denominator from the single-sign calculation is $G_a(R)=S_a\log R+O(1)$, where
$$
 S_a=(2C_{\rm tw})^{-1}
 \prod_{q>2,\ q\mid a}\left(1-\frac1{(q-1)^2}\right),
 \qquad C_{\rm tw}=\prod_{q>2}\left(1-\frac1{(q-1)^2}\right).
$$
Use adaptive levels $R_a=X^{1/4}a^{-3/4}/(\log X)^B$, with fixed large $B$. The individual optimized weights are bounded by a fixed power of $\log X$; the complete-split errors sum to $o(X/\log X)$ for $a\le X^\eta,\eta<1/3$. The leading sum is
$$
 X\sum_{a\le X^\eta}
 \frac{W(a)}{(\log X+\log a)\log R_a},\qquad
 W(a)=\frac{4C_{\rm tw}}a f(a)(1+\mathbf 1_{4\mid a})
           \prod_{\substack{q\mid a\\q>2}}\frac{q-1}{q-2}.
$$
The harmonic mean of the odd product is $C_{\rm tw}^{-1}$: expand the product over odd squarefree divisors with coefficient $\prod_{q\mid d}(q-2)^{-1}$, whose sum weighted by $(1+\log d)/d$ converges. The harmonic masses of odd $a$ and $4\mid a$ are $1/2$ and $1/4$; with the factor $f(a)$ and the degree gain, their total weighted mass is $1/2$. Thus $\sum_{a\le U}W(a)=2\log U+O(1)$. Partial summation gives the upper bad fraction
$$
 2\int_0^\eta\frac{4\,du}{(1+u)(1-3u)}+o(1)
   =2\log\frac{1+\eta}{1-3\eta}+o(1).
$$
This is less than 1 when $\eta<(\sqrt e-1)/(1+3\sqrt e)$. For a fixed $\delta$ strictly below that threshold, take $\eta$ between $\delta$ and the threshold to handle $a\le r^\delta$ uniformly in the dyadic block.
