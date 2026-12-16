# Large simple prime factors on sparse exponent samples

*AI-assisted proof note. The full-mass statement uses the [published rational abc formalization](https://github.com/openai/math/blob/d8a83e95f278/lean/OAI/NumberTheory/ABC/Effective/Main.lean), whose effective statement passed [Sutherland's independent Lean checks](https://math.mit.edu/~drew/abc/). The separate fixed-fraction version uses the cited spectral-height preprint through [the 30-fold estimate](repeated-prime-mass-30-fold-cover.md). Neither statement proves that any of these sequences has infinitely many squarefree values.*

Fix integers $a\ge2$ and $c\ne0$ with $a$ and $|c|$ multiplicatively independent. Write $A_n=a^n+c$ for large $n$ and
$$
L_Y(n)=\sum_{\substack{p>Y\\v_p(A_n)=1}}\log p.
$$
For every $F(x)\to\infty$ the following hold, where each density statement is relative to the specified sample.

1. If $g\in\mathbb Z[X]$ is quadratic with positive leading coefficient, then for density-one integers $j$,
   $L_{j^3/F(j)}(g(j))=(1-o(1))g(j)\log a$.
   This gives factors of valuation exactly one above the nearly cubic scale in the sample index $j$, or the nearly $3/2$-power scale in the actual exponent.
2. For any integer $d\ge2$, put $\beta_d=1+(1-1/d)\tau(d)$, where $\tau(d)$ counts divisors. On relative density-one primes $r$,
   $L_{r^{d+1}/((\log r)^{\beta_d}F(r))}(r^d)=(1-o(1))r^d\log a$.
3. If $g$ instead has any degree $d\ge3$ and positive leading coefficient, then for each fixed $\epsilon>0$, density-one integers $j$ satisfy
   $L_{j^{d/(1-2/(3d))-\epsilon}}(g(j))=(1-o(1))g(j)\log a$.

The corresponding estimates with $\ge (0.3239509977\ldots-o(1))\,n\log a$ in place of $(1-o(1))n\log a$ follow from the 30-fold input instead of abc. In fact all the estimates on the discarded small *distinct-prime* log mass below are elementary; these two inputs are used only to lower bound the rowwise simple-prime mass.

## Rowwise mass and compatible orders

The gcd of $a^n$ and $|c|$ is bounded. Apply rational abc to the primitive form of $a^n+c$ (rearrange the positive terms if $c<0$). All primes outside $A_n$ in the triple are supported on the fixed integer $ac$. Thus
$$
\log A_n-\log\operatorname{rad}(A_n)=o(n).
$$
If a prime occurs to valuation $v\ge2$, its contribution to repeated-prime mass is at most twice its contribution to the radical deficit, since $v\le2(v-1)$. The simple-prime mass is therefore $(1-o(1))n\log a$ at every row. Alternatively $T_{30}(a^n)=0$ for large $n$ in the 30-fold inequality, giving the stated fixed fraction at every row.

We recall the order estimate from [the full-integer and prime-exponent sieve](large-valuation-one-shifted-power-primes.md). Omit the fixed primes dividing $ac$. A prime $p$ is compatible if $-c\in\langle a\rangle\bmod p$; putting $t_p=\operatorname{ord}_p(a)$, all its exponent hits form one class modulo $t_p$. Moreover,
$$
\sum_{\substack{p\ {\rm compatible}\\t_p\le T}}\log p\ll_{a,c}T^{3/2}.
$$
Indeed, in a group of order at most $T$ two of the $a^i(-c)^j$, $0\le i,j\le\lceil\sqrt T\rceil$, coincide. The differences of their exponents give $O(T)$ possible nonzero rational relation numerators, each of logarithmic size $O_{a,c}(\sqrt T)$; the compatible primes in the sum divide their product. Nonvanishing is where multiplicative independence is used.

For $0<s\le1$, splitting at $t_p=Y^{2/3}$ and using the prime number theorem for larger orders gives
$$
\sum_{\substack{p\le Y\\p\ {\rm compatible}}}\frac{\log p}{t_p^{s}}
\ll_{a,c,s}Y^{1-2s/3}.
\tag{1}
$$
For the portion below the split, sum dyadic bands using $T^{3/2-s}$; above it use $\sum_{p\le Y}\log p=O(Y)$.

## The quadratic scale

Consider $j\in[X,2X]$. For all large $X$, $g$ is injective and its image is in an interval of length $O_g(X^2)$. Each compatible order $t_p$ thus has at most $1+O_g(X^2/t_p)$ sample hits. By (1) with $s=1$, the total distinct-prime log mass at primes $p\le Y$ over the block is
$$
O_{a,c,g}(Y+X^2Y^{1/3})=o(X^3)\qquad(Y=o(X^3)).
$$
This argument in fact works for any set of $\gg X$ distinct exponents of size $\asymp X^2$ in an interval of length $O(X^2)$. The fixed coefficient primes contribute only $O_{a,c}(X)$. By Markov's inequality the small-prime mass is $o(X^2)$ outside $o(X)$ rows. Combine with the rowwise mass; dyadic summation gives assertion 1. For a nonmonotone $F\to\infty$, use a common block cutoff of $(2X)^3/\inf_{j\in[X,2X]}F(j)$, which dominates every stated row cutoff and is $o(X^3)$.

## Powers of prime sample indices

Let $r\in[X,2X]$ range over primes and take $n=r^d$. For a compatible factor $p\le Y\le X^{d+1}$, write its hit condition as $r^d\equiv h_p\bmod t_p$. The prime indices $r$ dividing $t_p$ number $O_d(1)$ at each $p$, simply by multiplying distinct such $r\ge X$ and using $t_p\le p-1$. Their aggregate contribution is $O_d(Y)$.

If $(r,t_p)=1$, then the phase must be a unit. At an odd prime power the group is cyclic, and at an odd $\ell\nmid d$ the number of solution classes is at most $\gcd(d,\ell-1)$. The powers of primes dividing $2d$ make only an $O_d(1)$ factor: at odd primes the cyclic kernel is at most $d$, and at 2 the two cyclic factors give at most $2d$. Put
$$
V_d(m)=\prod_{\substack{\ell\mid m\\\ell\nmid2d}}\gcd(d,\ell-1)
$$
over primes $\ell$. The number of unit solution classes modulo $t_p$ is at most $O_d(V_d(t_p))$, so the block hit count is at most $O_d(V_d(t_p)(1+X/t_p))$.

For the weighted $+1$ term it suffices to bound $V_d(p-1)$ because $t_p\mid p-1$. Let $G$ be the multiplicative function with $G(1)=1$ and $G(\ell^v)=V_d(\ell)/d$ for $v\ge1$. Then $0\le G\le1$ and $V_d\le G^{*d}$ (Dirichlet convolution): at each prime power, just the $d$ choices with the whole prime power in one factor already yield $V_d(\ell)$. Choosing a largest factor of an ordered $d$-factorization of $p-1$, the remaining product $m$ is at most $Y^{1-1/d}$ and the largest factor has weight at most one. Thus Brun–Titchmarsh gives
$$
\sum_{p\le Y} V_d(p-1)\log p
\ll_d Y\sum_{m\le Y}\frac{G^{*(d-1)}(m)}{\varphi(m)}
\ll_d Y(\log(2Y))^{\beta_d-1}.
$$
For the final step, dominate the sum by the truncated-prime Euler product. Its local factor is $1+(d-1)G(\ell)/\ell+O_d(\ell^{-2})$. The mean of $\gcd(d,\ell-1)$ on the reduced residue classes modulo $d$ is $\tau(d)$: expand $\gcd(d,u-1)=\sum_{k\mid d,\ k\mid u-1}\varphi(k)$ and note that the proportion congruent to $1\bmod k$ is $1/\varphi(k)$. Mertens' theorem in the fixed arithmetic progressions then bounds the product by the stated power of $\log(2Y)$.

For the $X/t_p$ term use $V_d(t_p)\ll_{d,\eta}Y^\eta$ for any $\eta>0$ and (1). Thus for $Y=o(X^{d+1}/(\log X)^{\beta_d})$ the sum of small distinct-prime logs is
$$
O_{a,c,d,\eta}(Y(\log(2Y))^{\beta_d-1}+XY^{1/3+\eta})=o(X^{d+1}/\log X),
$$
taking $\eta>0$ sufficiently small depending only on $d$. Fixed coefficient primes contribute less still. The denominator here is the total logarithmic size of the sample, since there are $\asymp X/\log X$ prime indices in the block. Markov and dyadic summation give assertion 2, again using a cutoff dominating each row cutoff within its block.

## General polynomials

Let $g$ have degree $d$ and leading coefficient $b\ne0$. For a prime power $\ell^e\parallel t_p$, put $k=\max(0,\lceil(e-v_\ell(b))/d\rceil)$. The solutions of $g(j)\equiv h_p\bmod\ell^e$ occupy at most $d$ classes modulo $\ell^k$. For $k=0$ this is immediate. Otherwise, if there were $d+1$ distinct classes, select a solution in each and interpolate $g-h_p$ at those $d+1$ integers. Each denominator in the Lagrange expression for the leading coefficient would have $\ell$-adic valuation at most $d(k-1)$, while each numerator is divisible by $\ell^e$. This would force $v_\ell(b)\ge e-d(k-1)>v_\ell(b)$.

By CRT the integer solutions are covered by at most $d^{\omega(t_p)}$ classes with a common modulus $\prod_{\ell^e\parallel t_p}\ell^k\ge(t_p/|b|)^{1/d}$. The hit count in $j\in[X,2X]$ is consequently $O_g(d^{\omega(t_p)}(1+X/t_p^{1/d}))$. Equation (1) now gives total small distinct-prime log mass
$$
O_{a,c,g,\eta}\!\left(Y^\eta(Y+XY^{1-2/(3d)})\right).
$$
For $d\ge3$, $d/(1-2/(3d))<d+1$. With $Y=O_g(X^{d/(1-2/(3d))-\epsilon})$ and sufficiently small $\eta$, both summands are $o(X^{d+1})$. This is the total mass scale of the sample; Markov and the rowwise simple mass finish the proof. If the exponent of the cutoff is nonpositive, the conclusion is immediate from the rowwise mass.
