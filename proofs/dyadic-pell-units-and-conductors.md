# Exact Pell units and square-divisor tests for $2^n\pm1$

*AI-assisted proof note. The conductor identities are exact, but do not prove squarefree infinitude. The polynomial lower bound on the parity kernel is already available for general shifts in [the pointwise kernel note](shifted-powers-pointwise-square-kernel.md); the derivation below for the two unit shifts is elementary apart from standard quadratic class number results.*

Write $2^n+s=B A^2$, where $s\in\{-1,1\}$, $A>0$, and $B$ is positive squarefree. For $n\ge3$ and $B>1$, set $D=B$ for even $n$ and $D=2B$ for odd $n$. In $K=\mathbb Q(\sqrt D)$, the fundamental unit $\varepsilon>1$ is
$$
\begin{array}{c|c|c}
&\varepsilon & \operatorname{N}\varepsilon\\ \hline
 n\ {\rm even}& 2^{n/2}+A\sqrt B & -s\\
 n\ {\rm odd} & 2^{n+1}+s+2^{(n+1)/2}A\sqrt{2B} & 1.
\end{array}
$$
In the odd case the prime over $2$ is principal; its narrow class is nontrivial for $s=1$ and trivial for $s=-1$. The excluded odd case $B=1$ is $(n,s)=(3,1)$: in the plus case factor $A^2-1=2^n$, and in the minus case use $2^n-1\equiv3\bmod4$. The even plus unit and a stronger class number bound were already obtained in [the dyadic ideal-order note](dyadic-class-order-certificates.md).

## Proof of the exact fundamental units

If $n$ is even, then $B\equiv s\bmod8$ because $A$ is odd. When $s=-1$ the maximal order is $\mathbb Z[\sqrt B]$; when $s=1$ every unit still has integral coordinates in this basis, since $\mathcal O_K/2\mathcal O_K\simeq\mathbb F_2\times\mathbb F_2$ has trivial unit group. For $s=-1$ there is no negative-norm unit: at least one prime $q\equiv3\bmod4$ divides $B$, and reduction modulo $q$ would give $x^2\equiv-1$. The displayed candidate is a unit of norm $-s$. If it is a power of the fundamental unit $x+y\sqrt B>1$, the exponent must therefore be odd in the negative-norm case. In the positive-norm case an even exponent would give an odd real coordinate, since the real coordinate of the square of a norm-one unit $u+v\sqrt B$ is $2u^2-1$.

For odd $j\ge3$, the real coordinate of $(x+y\sqrt B)^j$, divided by $x$, is
$$
\sum_{i=0}^{(j-1)/2}\binom j{2i}x^{j-2i-1}(By^2)^i.
$$
This is odd: if $x$ is odd then $By^2$ is even and only the first term survives modulo $2$; if $x$ is even then $By^2$ is odd and only the last term survives. It is greater than one, since $x,y>0$ and the last term is at least $j$. Thus the real coordinate cannot be the displayed power of two.

For odd $n$, the ring of integers is $\mathbb Z[\sqrt{2B}]$. Write $\alpha=2^{(n+1)/2}+A\sqrt{2B}$. Its norm is $-2s$, and $\alpha^2/2=\varepsilon$. In particular $\varepsilon$ is a unit of norm one. Let $\eta=x+y\sqrt{2B}>1$ be the least norm-one unit greater than one, with real coordinate $x\ge2$. Write $\varepsilon=\eta^j$ and $x_i=(\eta^i+\eta^{-i})/2$. If $j=2k$, then $x_j-1=2(2B)y_k^2$ where $y_k$ is the radical coordinate of $\eta^k$, and $x_j+1=2x_k^2$. For $s=1$ the first equality contradicts $x_j-1=2^{n+1}$ and odd $B>1$. For $s=-1$ the second equality contradicts $x_j+1=2^{n+1}$ and odd $n$.

If $j=2k+1$ with $k\ge1$, the Chebyshev identities
$$
\frac{x_j-1}{x-1}=(U_k(x)+U_{k-1}(x))^2,\qquad
\frac{x_j+1}{x+1}=(U_k(x)-U_{k-1}(x))^2
$$
follow by setting $2x=\eta+\eta^{-1}$ and using a geometric sum; here $U_0=1$, $U_1=2x$, and $U_i=2xU_{i-1}-U_{i-2}$. Consecutive terms have opposite parity, so both displayed squares are odd. Both exceed one because $x\ge2$ and the differences $U_i(x)-U_{i-1}(x)$ are increasing from $2x-1\ge3$. The selected numerator $x_j-s$ is a power of two, a contradiction. This proves $\eta=\varepsilon$. If the field had a negative-norm unit $u$ generating the full unit group modulo sign, then $u^2=\varepsilon$, yielding $(\alpha/u)^2=2$. This is impossible for odd $B>1$, so $\varepsilon$ is the full fundamental unit. Since $|\operatorname N\alpha|=2$, it generates the prime over $2$. For $s=1$ its embeddings have opposite signs and no unit can make them both positive. For $s=-1$ both are positive. This proves the narrow class assertion.

## Odd conductors: exact index and class number quotients

Let $\Delta$ be the field discriminant, $\mathcal O_f=\mathbb Z+f\mathcal O_K$ the order of odd conductor $f$, and $I_f=[\mathcal O_K^\times:\mathcal O_f^\times]$. In either parity, the coefficient of the second integral-basis element in $\varepsilon$ is $A$ times a power of two. A unit of the maximal order that lies in $\mathcal O_f$ is a unit there as well, since its inverse is its conjugate up to sign. It follows that
$$
 I_f=1\quad\Longleftrightarrow\quad f\mid A
 \quad\Longleftrightarrow\quad f^2\mid 2^n+s.
$$
The ordinary [quadratic order class number formula](https://openmaths.org/courses/NT-ANT/orders-in-number-fields-and-their-picard-groups.html) gives the equivalent condition
$$
 \frac{|\operatorname{Pic}(\mathcal O_f)|}{|\operatorname{Cl}(\mathcal O_K)|}
 = f\prod_{\ell\mid f}(1-\chi_\Delta(\ell)/\ell).
$$

For an odd prime $\ell$, let $d_\ell$ be the order of the image of $\varepsilon$ in $(\mathcal O_K/\ell\mathcal O_K)^\times/(\mathbb F_\ell)^\times$. This group's size is $\ell-\chi_\Delta(\ell)$, from the split, inert and ramified residue algebras respectively. Let $e_\ell$ be the valuation at $\ell$ of the radical coefficient of $\varepsilon^{d_\ell}$ in the basis $1,\sqrt D$; a denominator of $2$ does not affect it. Then
$$
 I_{\ell^a}=d_\ell\,\ell^{\max(0,a-e_\ell)},\qquad
 I_f=\operatorname{lcm}_{\ell^a\parallel f} I_{\ell^a}.
$$
Indeed $\varepsilon^{d_\ell}=x+y\sqrt D$ has $e_\ell\ge1$ and $\ell\nmid x$. If $k$ is prime to $\ell$, the leading term $kx^{k-1}y$ of the radical coefficient of its $k$-th power has valuation $e_\ell$, whereas every higher term is divisible by $y^3$. For $k=\ell$, that leading term has valuation $e_\ell+1$. The other terms have larger valuation: intermediate binomial coefficients are divisible by $\ell$, and the final term has valuation at least $\ell e_\ell$. Iterating gives $e_\ell+v_\ell(k)$. Any exponent that works modulo $\ell^a$ must first be a multiple of $d_\ell$, proving the local formula. The global formula follows by simultaneous divisibility. For example, $2^9+1=57\cdot3^2$ gives $D=114$, $\varepsilon=1025+96\sqrt{114}$, and $I_{3^a}=3^{\max(0,a-1)}$, although $3$ ramifies.

### Adjacent rows in the odd case

For odd $n$, write $\varepsilon=x+y\sqrt D$. The radical coefficients of $\varepsilon^2$ and $\varepsilon^3$ are $2xy$ and $y(2x-1)(2x+1)$, respectively. This gives two exact families of local indices:

- Every odd $\ell\mid 2^{n+1}+s=x$ has $d_\ell=2$ and $e_\ell=v_\ell(2^{n+1}+s)$.
- Every odd $\ell\ne3$ dividing $2^{n+2}+s=2x-s$ has $d_\ell=3$ and $e_\ell=v_\ell(2^{n+2}+s)$.

For the first statement, $\gcd(2^n+s,x)=1$, so the coefficient $y$ is an $\ell$-unit. For the second, the gcd of the two rows divides $3$, and $2x-s$ and $2x+s$ are coprime at odd primes. In both cases the prime-power exponent displayed is minimal modulo $\ell$ because $y$ is an $\ell$-unit. In the plus case with $3\nmid n$, the prime $3$ is ramified, $y$ is a $3$-unit, and $d_3=3$, $e_3=1+v_3(n+2)$ by the same cubing formula and lifting the exponent. For any ramified odd prime $\ell\ge5$ with $\ell\nmid A$, reduction modulo $\ell$ gives a nonscalar unit in the dual-number algebra, so $d_\ell=\ell$. In the binomial expansion of $\varepsilon^\ell$, the leading radical term has valuation one, the intermediate terms have valuation at least two, and the final term has valuation at least $(\ell-1)/2$. Hence $e_\ell=1$.

## Exact relations among the ramified primes

For squarefree $d$ supported on ramified primes, let $\mathfrak a_d$ be the product of the corresponding prime ideals. Then $\mathfrak a_d^2=(d)$. Thus $\mathfrak a_d$ is principal exactly when $\beta^2=d\varepsilon^j$ for some $\beta\in K$ and integer $j$. In one direction $\beta^2/d$ is a totally positive unit; in the other, comparing ideal valuations gives $(\beta)=\mathfrak a_d$.

- Even plus: the norm of $\varepsilon$ is negative, so $j$ must be even. The possible $d$ are $1,B$, and both are also narrow principal relations because the unit signs allow either embedding sign to be changed.
- Even minus: write $C=\operatorname{sf}(2^{n/2}+1)$, so $C\mid B$ by the coprime factorization $2^n-1=(2^{n/2}-1)(2^{n/2}+1)$. The identity $(\varepsilon+1)^2=2(2^{n/2}+1)\varepsilon$ shows that $\varepsilon$ represents the square class of $2C$ in $K$. The possible $d$ are $1,B,2C,2B/C$. Exactly $1,2C$ are narrow principal relations, since $\varepsilon+1$ is totally positive while $\sqrt B$ has opposite signs.
- Odd: $\alpha^2=2\varepsilon$, so $\varepsilon$ represents the square class of $2$. The possible $d$ are $1,2,B,2B$. Exactly $1,B$ are narrow principal relations for $s=1$, and exactly $1,2$ for $s=-1$, by the signs of $\alpha$ and $\sqrt{2B}$.

These lists use the fact that a positive rational is a square in $\mathbb Q(\sqrt D)$ exactly when its rational square class is $1$ or $D$. In all four cases the ordinary subgroup generated by ramified primes has order $2^{\omega(B)-1}$: there are $\omega(B)$ such primes in the even plus case and $\omega(B)+1$ otherwise.

## Odd plus rows: many primes that obstruct the negative Pell equation

Let $s=1$ and odd $n>3$. For each prime $r\ge5$ dividing $n$, choose a prime $q_r\equiv3\bmod8$ with odd valuation in $(2^r+1)/3$. Such a prime exists: this quotient is $3\bmod8$ and prime to $3$ by lifting the exponent. Its prime divisors $q$ have $\operatorname{ord}_q(2)=2r$, since $q\ne3$ and $2^r\equiv-1\bmod q$. They are all $1$ or $3\bmod8$ because $(-2)^r\equiv1\bmod q$ makes $-2$ a quadratic residue. In particular $q_r>2r$ and distinct $r$ give distinct $q_r$. Lifting the exponent gives
$
 v_{q_r}(2^n+1)=v_{q_r}(2^r+1)+v_{q_r}(n/r).
$
If this valuation is even, then $q_r$ divides $n$ to odd valuation; move from $r$ to $q_r$ and repeat. Redirected edges strictly increase, have indegree at most one, and always terminate at a vertex whose selected $q$ is in $B$. Every prime divisor $r\ge5$ with $r\not\equiv3\bmod8$ is a start with no incoming edge. These starts therefore give distinct primes $q\equiv3\bmod8$ in $B$, one larger than $2r$ for each start. The conclusion counts actual odd valuations, not just prime divisibility. For almost all odd $n$ there are at least $(3/4-o(1))\log\log n$ such starts: truncate the count to primes $r\le X^{1/4}$ on odd $n\le X$, use Mertens in the four reduced classes modulo $8$ for its mean, and use $1/r+O(1/X)$ and $1/(r_1r_2)+O(1/X)$ for the first and pair divisibility probabilities. The variance is $O(\log\log X)$; the total pair error is $O(X^{-1/2})$.

Even if there are no such starts, taking the largest prime $r\mid n$ gives an immediate $q_r\mid B$ when $r\ge5$. If $n=3^k$ with $k\ge2$, then $19$ has valuation one in $2^9+1$, and this valuation is unchanged on multiplying the exponent by $3^{k-2}$. By $B\equiv1\bmod8$, and because all $q\mid B$ are $1$ or $3\bmod8$, there are at least two primes $3\bmod8$ in $B$. Thus the *other* real quadratic field $\mathbb Q(\sqrt B)$ also has no unit of norm $-1$. Its two primes above $2$ are split. The element $(1+A\sqrt B)/2$ has norm $-2^{n-2}$ and odd trace, so it generates the $(n-2)$-nd power of exactly one of those primes. Their ordinary class order $d$ divides $n-2$, hence is odd, and their narrow class order is $2d$: the displayed generator has opposite signs and no unit can change just one. This need not force large $d$; for $n=9$, $B=57$, and $(7+\sqrt{57})/2$ has norm $-2$.

## An elementary route to the parity-kernel estimate

The regulator is $\log\varepsilon\asymp n$. The exact ramified subgroup above gives $h_K\ge2^{\omega(B)-1}$ without an appeal to genus theory. The real quadratic class number formula and the elementary bound $L(1,\chi_\Delta)\ll\log(2|\Delta|)$ give
$$
 \sqrt B\log(2B)\gg n\,2^{\omega(B)},\qquad
 B\gg n^2/(\log n)^2 .
$$
One may obtain the $L$-bound by summing the Dirichlet series to $|\Delta|$ and using periodicity and partial summation in the tail. To get the second inequality, either $B\ge n^2$ or $\log(2B)\ll\log n$. For even plus exponents the [dyadic class-order result](dyadic-class-order-certificates.md) is stronger. Neither the regulator formula nor the class number test eliminates a square owner of generic size.
