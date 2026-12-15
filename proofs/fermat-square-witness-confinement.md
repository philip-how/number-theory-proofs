# Confining possible square divisors of $2^n+1$

Call an odd prime $p$ **Wieferich** if $2^{p-1}\equiv1\bmod p^2$. The assertions below concern *actual* $p^2$ witnesses, not just the size or number of prime factors of odd valuation.

1. For every $\epsilon>0$ and fixed $D$, there is a set of even exponents $n$ of positive natural density on which every prime-square divisor $p^2\mid2^n+1$, if there is one, has $p$ Wieferich, $\operatorname{ord}_p(2)=4d$ with $d>D$, and $p\le2^{\epsilon n}$.
2. Fix $0<\beta<1$. For each large $X$ there are $X^{1-\beta-o(1)}$ explicitly described exponents $n\in[X,2X]$ on which all possible square witnesses are Wieferich and satisfy
$$
p\gg X^\beta,\qquad
p\le\exp\!\left((e^{-\gamma}\log 2+o(1))\,\frac{n}{\log\log n}\right),
$$
where $\gamma$ is Euler's constant.

Neither assertion removes the remaining Wieferich primes in its permitted range, so neither proves squarefree infinitude.

## 1. The order of a witness

Write $n=2^s u$ with $u$ odd. A prime divisor $p$ of $2^n+1$ has $\operatorname{ord}_p(2)=2^{s+1}d$ for an odd $d\mid u$. The lift-the-exponent formula gives
$$
v_p(2^{2^s u}+1)=v_p(2^{2^s d}+1)+v_p(u),
$$
because $p\nmid d$. The first valuation is $1$ at a non-Wieferich prime. If $p\nmid u$, it is also the valuation in the primitive layer $\Phi_{2^{s+1}d}(2)$, since no earlier layer contains a prime of that order and no imprimitive copy at an index multiplied by $p$ can occur.

The Möbius formula for a cyclotomic value gives
$$
\log\Phi_m(2)=\varphi(m)\log 2+O(1)
$$
uniformly in $m>1$, since the sum of $|\log(1-2^{-e})|$ converges. Thus any $p^2$ witness with $p\nmid u$ satisfies $p\ll 2^{2^{s-1}\varphi(u)}$, using $\varphi(d)\le\varphi(u)$.

For $s=1$, there is a sharper Gaussian factorization, of the [Aurifeuillian type](https://doi.org/10.1016/1385-7258(87)90009-6). Let $w=1+i$ in the Gaussian integers. For each odd $d$,
$$
\Phi_{4d}(2)=\mathrm N(\Phi_d(w))\,\mathrm N(\Phi_{2d}(w)).
$$
Indeed $\Phi_d(w)\Phi_{2d}(w)=\Phi_d(w^2)=\Phi_d(2i)$, and the norm is $\Phi_{4d}(2)$ by pairing $2i,-2i$; for $d=1$ the two norms are $1,5$. Each norm is $\ll 2^{\varphi(d)}$ by the same Möbius estimate at $w$, since $|w|=\sqrt2$ and $\varphi(2d)=\varphi(d)$. For $d\mid u$ the two norms respectively divide $\mathrm N(w^u-1)$ and $\mathrm N(w^u+1)$. Those two integers are coprime: they are odd and differ by a power of two, since both coordinates of $w^u$ have absolute value $2^{(u-1)/2}$. Consequently the square of any witness with $p\nmid u$ lies wholly in one norm. This gives $p\ll2^{\varphi(u)/2}$ when $n=2u$.

## 2. Positive-density exclusion of all non-Wieferich squares

Take $n=2Bt$, where $t$ is odd and $B$ is a fixed squarefree product of primes $3\bmod4$ larger than $D$. By divergence of the reciprocal primes in this progression we can choose $B$ with $\varphi(B)/B<\epsilon$. Since $\varphi(Bt)/(Bt)\le\varphi(B)/B$, the preceding Gaussian estimate, together with the trivial $p\le Bt$ for $p\mid Bt$, puts every square witness below $2^{\epsilon n}$ for all sufficiently large $n$ of this form.

For a non-Wieferich $p$ to give a square witness, the order must have form $4d$ with $d$ odd, and the square condition is then exactly
$$
\frac{p d}{\gcd(d,B)}\mid t.
$$
Here $p\nmid B$ because $p\equiv1\bmod4$, and $p\nmid d$ because the order divides $p-1$. The reciprocals of the displayed moduli are summable: they are at most $B/(p d)$, and $d\gg\log p$ since $p\mid 2^{4d}-1$. The prime number theorem (or Chebyshev bounds by dyadic blocks) makes $\sum_p1/(p\log p)$ finite.

For any finite list of these moduli, the events of *avoiding* their divisibility are decreasing events in the independent odd-prime valuation coordinates of a Haar-random odd integer. Harris's inequality for product measures gives a lower bound by the product of their individual probabilities. Add the finitely many constraints that no odd prime at most $D$ divide $t$; these events are also decreasing. The lower product remains positive as the list increases, since the reciprocals of all its moduli are summable. Moreover the density for an infinite list is the limit of the finite densities: after truncation the tail count up to $T$ is at most $T$ times the sum of the omitted reciprocals. Thus the set of allowed odd $t$, and hence of $n=2Bt$, has positive natural density.

On that set, every prime-square witness is Wieferich, and its rank parameter $d\mid Bt$ must be $1$ or exceed $D$. The case $d=1$ is the prime $5$, which is non-Wieferich. This proves the first assertion.

## 3. Many exponents with growing lower and upper cutoffs

Fix $0<\beta<1$, take $s=\lfloor\beta\log_2 X\rfloor$, and let $B$ be the product of the odd primes up to $y=(\log X)/(\log\log X)$. Write $T=X/(2^s B)$, so $B=X^{o(1)}$ and $T=X^{1-\beta-o(1)}$. If $\beta\ge1/2$, use every odd $t\in[T,2T]$; then $t<2^{s+1}$ for large $X$ because $B$ tends to infinity. If $\beta<1/2$, fix an integer $k>(1-\beta)/\beta$ and take $t$ to be products of $k$ distinct primes in $[T^{1/k},(2T)^{1/k}]$. These products lie in $[T,2T]$ and the prime number theorem gives $\gg_k T/(\log T)^k$ distinct choices. Their prime factors are all less than $2^{s+1}$ for large $X$. In either case there are $X^{1-\beta-o(1)}$ exponents $n=2^s Bt\in[X,2X]$ in the sense of a lower bound, and every prime factor of $u=Bt$ is less than $2^{s+1}$.

Every prime divisor of $2^n+1$ has $p\equiv1\bmod 2^{s+1}$, so none divides $u$; in particular any square witness must be Wieferich. In addition $p\equiv1\bmod8$ for large $s$, so $2$ is a quadratic residue at $p$ and the order divides $(p-1)/2$. Thus $p\ge2^{s+2}+1\gg X^\beta$. Finally Mertens's product gives
$$
\frac{\varphi(u)}u\le\frac{\varphi(B)}B
=\frac{2e^{-\gamma}+o(1)}{\log y},
\qquad
\log y\sim\log\log n.
$$
Insert this into the primitive layer bound from Section 1 to obtain the asserted upper cutoff.

## 4. Nearly linear many exponents with a growing rank cutoff

There is also a version where the number of retained exponents is $X/(\log X)^{o(1)+c\delta}$ from below, with fixed $\delta=31/32$ and any $0<c<1/(2\delta)$. Put $y=c\log\log X$, and let $D\to\infty$ with $\log D=o(\log y)$. The retained exponents $n\in[X,2X]$ have the form $n=16u$. All possible square witnesses have $\operatorname{ord}_p(2)=32d$ with $d>D$, are Wieferich, and satisfy
$$
 p\le \exp\!\left(O\!\left(n\left(\frac{\log D}{\log y}\right)^\delta\right)\right).
$$

To prove this, let $B$ be the product of primes $D<q\le y$ with $q\not\equiv1\bmod64$, and take $u=Bt$, $t$ odd. Every divisor $p$ of $2^{16u}+1$ has rank $32d$; as $2$ is a square modulo such a prime, $p\equiv1\bmod64$. Therefore $p\nmid B$. For every prime $p$ of rank $32d$, sieve out multiples of $p d/\gcd(d,B)$ among the $t$. The surviving $u$ have $\gcd(u,2^{16u}+1)=1$, so no non-Wieferich square can occur. Also require $t$ to be coprime to the odd primes up to $D$. A remaining square's rank parameter is then $d>D$, since the rank-$32$ layer $2^{16}+1=65537$ is prime.

Here are uniform bounds for the growing sieve. At each fixed $d$, the product of the primes of rank $32d$ divides $2^{16d}+1$. They are $1\bmod64d$. Their number is $O(d/\log(2d))$, and in increasing order the $j$-th is at least $64dj+1$. Thus their sum of reciprocals with weight $1/d$ is $O(\log(2d)/d^2)$. Using $\gcd(d,B)=\sum_{b\mid d,\,b\mid B}\varphi(b)$, the sum of reciprocals of the sieve moduli is at most
$$
 O\left(\sum_{b\mid B}\frac{\varphi(b)(1+\log b)}{b^2}\right)
 \ \ll\ \prod_{q\mid B}(1+1/q)\left(1+\sum_{q\mid B}\frac{\log q}{q}\right)
 \ \ll\ (\log y)^{1+\delta}.
$$
The last step uses the prime number theorem and Mertens in the fixed residue classes modulo $64$. By Harris's inequality the finite sieve has Haar survival at least $\exp(-C(\log y)^{1+\delta})$, including the extra small-prime exclusions.

Keep first the ranks $d\le R=c_0\sqrt{\log X}$ for a sufficiently small fixed $c_0>0$. The logarithm of the product of these moduli is $O(R^2+D)$, since each $d$ contributes $O(d)$ by the same prime-product and count bounds. The period is at most $X^{1/4}$ with this choice. Hence the Haar estimate counts actual $t$ in the required interval of length $X/(16B)$, up to a negligible period error. The ranks $d>R$ cost at most $O(B\log R/R)$ in relative count by the reciprocal bound and the floor bound for multiples. This tends to zero faster than the Haar lower bound, since $B=(\log X)^{c\delta+o(1)}$ and $c\delta<1/2$. The resulting count is at least $X/(\log X)^{c\delta+o(1)}$. Finally $\varphi(u)/u\le\varphi(B)/B\ll(\log D/\log y)^\delta$ by Mertens in the same classes. The layer estimate gives the claimed square-witness upper bound.
