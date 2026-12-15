# Exact dyadic ideal orders in real quadratic fields from powers of two

This note gives sparse, explicit families with large parity kernels for $2^n+1$. It does not rule out prime squares of intermediate size.

Let $m\ge2$, $x=2^m$, and $x^2+1=Ky^2$ with $K$ squarefree. Put $F=\mathbb Q(\sqrt K)$, and
$$
\alpha=x+y\sqrt K,\qquad \eta=(\alpha+1)/2.
$$
The number $K>1$ is odd and $K\equiv1\bmod8$. The norm of $\alpha$ is $-1$, and $\eta$ is integral of norm $2^{m-1}$ and odd trace $x+1$. Thus for one of the two dyadic primes $\mathfrak p$ of $F$,
$$
(\eta)=\mathfrak p^{m-1}.
$$
Write $d$ for the order of $[\mathfrak p]$ in the ordinary ideal class group and $L=m-1$. In particular $d\mid L$.

## The fundamental unit and the local test

Because $2$ splits, every unit of $\mathcal O_F$ reduces to $1$ in $\mathcal O_F/2\mathcal O_F\cong\mathbb F_2\times\mathbb F_2$. Hence it lies in $\mathbb Z[\sqrt K]$. In fact $\alpha$ generates the units modulo sign. Suppose $\alpha=\varepsilon^t$, where $\varepsilon=a+b\sqrt K>1$ is a positive fundamental unit. The norm forces $t$ odd and $N(\varepsilon)=-1$, so $a,b$ are positive integers. Its real coordinate gives
$$
 x=a\sum_{j=0}^{(t-1)/2}\binom{t}{2j}a^{\,t-2j-1}(a^2+1)^j.
$$
If $a$ is odd this is odd. If $a$ is even the sum is odd, from its last term, and is greater than $1$ for $t>1$. Neither case permits $x=2^m$ unless $t=1$. Thus $\log\alpha\asymp m$ is the regulator.

Let $\ell$ be an odd prime dividing $L$ with $\ell\nmid x^2+1$. In $\mathcal O_F/\ell^2\mathcal O_F$, suppose
$$
 \alpha^{\ell^2-1}=1,\qquad \eta^{\ell^2-1}\ne1 .
$$
Then $v_\ell(d)=v_\ell(L)$. Indeed, otherwise $\eta=\pm\beta^{L/d}\alpha^a$ for a generator $\beta$ of $\mathfrak p^d$ and an integer $a$. This generator is a unit modulo $\ell$, and its $(\ell^2-1)$-st power is $1\bmod\ell$ because $\ell$ is unramified in the quadratic field. Raising further to an exponent divisible by $\ell$ makes it $1\bmod\ell^2$, contrary to the test.

For $\ell=3$, the test works for every $m\equiv1\bmod3$. In $(\mathbb Z/9)[T]/(T^2-5)$, the two possible pairs $(\alpha,\eta)$ are $(2+T,6+5T)$ for $m\equiv1\bmod6$ and $(7+T,4+5T)$ for $m\equiv4\bmod6$. Both give $\alpha^4=-1$ and $\eta^8=1+3T$. Thus $v_3(d)=v_3(m-1)$, and $d=3^j$ exactly for $m=3^j+1$.

For $\ell=23$, the test works for every $m\equiv24\bmod506$. Work in $(\mathbb Z/529)[T]/(T^2-362)$, where $T=y\sqrt K$, $x\equiv510$, $\alpha=510+T$, and $\eta=520+265T$. Direct multiplication gives
$$
 \alpha^8=265+177T,\quad
 \alpha^{16}=264+177T,\quad
 \alpha^{24}=-1,\quad
 \eta^{24}=255+368T,\quad
 \eta^{528}=1+345T.
$$
This ring identifies with $\mathcal O_F/529\mathcal O_F$ since $23\nmid 2y$. For $m=23^j+1,\ j\ge1$, the congruence holds because $23^j\equiv23\bmod(23\cdot22)$. It follows that $d=23^j$ exactly. The class number formula $h_F\log\alpha\ll\sqrt K\log(2K)$ then gives $K\gg m^4/(\log m)^2$ on these families.

## The full 2-primary part

If $L/d$ is even, the generator relation for $\eta$ has a positive unit factor at the chosen real embedding. Its norm is positive because the power of the generator is even and $\mathrm N(\eta)>0$. The unit factor is therefore an even power of $\alpha$, so $\eta$ itself is a square, say $\gamma^2$ with $\gamma$ integral. Put $t=2^{L/2}$. The norm of $\gamma$ is $\pm t$ and the trace of $\eta$ is $x+1=2t^2+1$. Therefore
$$
(\operatorname{Tr}\gamma)^2=\operatorname{Tr}(\gamma^2)+2\mathrm N(\gamma)=t^2+(t\pm1)^2.
$$
This is a primitive Pythagorean triangle with even leg $t$, a power of two. In the usual parametrization its coprime parameters have product $t/2$, so the odd one is $1$ and the even one is $t/2$. The case $t=2$ is impossible; otherwise the odd leg is $t^2/4-1$. Equating it to $t\pm1$ leaves only $t=4$, hence $m=5$. In that case $K=41$ and $(7+\sqrt{41})/2$ has norm $2$, so both dyadic prime ideals are principal.

Thus $v_2(d)=v_2(m-1)$ for every $m\ne5$. Combined with the mod-nine test, this gives the exact order $d=m-1$ whenever $m-1$ is supported on $\{2,3\}$, except at $m=5$. In particular there are $\gg(\log X)^2$ such $m\le X$, each with $K\gg m^4/(\log m)^2$.

## Combining the class order with odd-valuation layers

For $m=23^{3^r}+1$, put $n=2m=16u$ with $u$ odd. For every $0\le i\le r$, a primitive divisor of $23^{2\cdot3^i}-1$ has order exactly $2\cdot3^i$ and divides $23^{3^r}+1$. There is no Bang–Zsigmondy exception here (at $i=0$ use the prime $3$ directly). These are distinct odd primes, so $\omega(u)\ge r+1$.

The [odd-valuation cyclotomic layer result](odd-valuations-dyadic-cyclotomic-layers.md) for $2^n+1$ supplies at least $2^{\omega(u)}-2\omega(u)$ distinct primes of odd valuation in the full value. They therefore divide $K$. Since $\alpha$ has norm $-1$, the narrow and ordinary class groups coincide, and genus theory gives $2^{\omega(K)-1}\mid h_F$. The class order $d=23^{3^r}$ is odd, so these two divisibilities multiply:
$$
 h_F\ \ge\ 23^{3^r}\,2^{\omega(K)-1}.
$$
The class number formula now gives, for some absolute $c>0$,
$$
 K\gg\frac{n^4}{(\log n)^2}\exp\big(c(\log n)^{\log_3 2}\big)
 \qquad\big(n=2(23^{3^r}+1)\big).
$$
To rearrange the class number bound, one may assume $K<n^5$ (the result is otherwise immediate for large $n$) and use $\log K\le5\log n$.

The odd-valuation layer theorem can itself give a stronger size bound on rows with many odd divisor labels; the exact class order is a separate invariant.

Finally the $3$-adic certificate applies along true Fermat exponents: take $t=2\cdot3^j$, $m=2^t$, and $n=2m$. One has $m\equiv4\bmod6$, and $v_3(m-1)=1+j$ by the lift-the-exponent formula applied to $4^{3^j}-1$. Thus $d\ge3^{1+j}\gg\log n$, and the class number formula gives $K\gg n^2$ for these Fermat values. Neither estimate proves any infinite squarefree subsequence.
