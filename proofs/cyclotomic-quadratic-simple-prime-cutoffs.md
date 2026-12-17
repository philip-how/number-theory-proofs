# Quadratic cutoffs for exact-once primes in cyclotomic layers

*AI-assisted proof note. The full-mass statements use the independently checked effective rational abc input specified below. The bounds produce large primes of valuation one, not an exclusion of square divisors elsewhere in the same value.*

Fix coprime positive integers $A>B$. For a prime not dividing $AB$, write $\operatorname{ord}_p(A/B)$ for the multiplicative order of their ratio modulo $p$. Let $D$ be the fundamental discriminant of $\mathbb Q(\sqrt{AB})$, with $D=1$ if $AB$ is a square. Define
$$
 b_m=
 \begin{cases}
 1,&m\text{ odd and }D\mid m,\\
 1,&m\text{ even and }D\mid 2m\text{ but }D\nmid m,\\
 2,&\text{otherwise}.
 \end{cases}
$$
Along any sequence of orders with $m/\varphi(m)=o(\log\log\log m)$, there is a prime of exact order $m$ and valuation one in $A^m-B^m$ exceeding
$$
 \left(\frac{5b_m}{16}-o(1)\right)\varphi(m)^2\log A .
 \tag{1}
$$
More precisely, above $c\varphi(m)^2\log A$ the mass of these primes, counted with weight $\log p$, is at least
$$
 \left(1-\frac{16c}{5b_m}-o(1)\right)\varphi(m)\log A
 \tag{2}
$$
for every fixed $c>0$. For $A=2,B=1$, the constant in (1) is $5/8$ except when $v_2(m)=2$, in which case it is $5/16$. The unnormalized base-2 cutoffs thus have constants $5(\log2)/8$ and $5(\log2)/16$.

The constants $5/16$ for rational ratios and $5/8$ for the stated base-two orders already occur in [Pineda Montoya, Theorem A and §4.3](https://hexagonmath.org/pdf/2612.02055v1) under the varying-field height hypothesis (V), with the base-two progression restriction credited there to Xie. Pineda Montoya's Theorem 1.4 also gives a larger size threshold for almost all *individual* orders using rational abc and an additional sieve argument. The distinction here is simultaneous control across many divisor layers of each retained row, and valuation one in the full row rather than only the layer.

There is also a simultaneous statement in the **full rows**. For every fixed $0<\delta<1$, on a density-one set of odd $u$, (1) and (2) hold for primes of valuation one in $A^{hu}+B^{hu}$ simultaneously for every power of two $h$ and every layer of order $m=2hd$, $d\mid u$, $d\ge u^\delta$. On a density-one set of all $n$, the counterpart for $A^n-B^n$ holds simultaneously at every order $m\mid n$, $m\ge n^\delta$. Each such prime is primitive at its stated order. These layerwise results refine the [individual simple-mass estimate](effective-abc-high-square-witnesses.md), rather than replace the [all-order spectral bound](integer-cyclotomic-simple-primitive-primes.md) on orders of unusually small totient.

## Exact-once mass before imposing the size cutoff

Use $\ell_3(x)=\log\log\log x$ for sufficiently large $x$. The [checked effective abc statement](https://math.mit.edu/~drew/abc/) has a height threshold whose third iterated logarithm is $O(\eta^{-1})$ for radical error parameter $\eta$. Choose $\eta$ a sufficiently large constant times $1/\ell_3(m)$. Applied to $B^m+(A^m-B^m)=A^m$, with the fixed primes of $AB$ charged separately, it gives
$$
 \log(A^m-B^m)-\log\operatorname{rad}(A^m-B^m)
 \ll_{A,B} m/\ell_3(m).
$$
Every repeated prime contributes at most twice its radical-deficit contribution to the full valuation-weighted mass. The cyclotomic layer $\Phi_m(A,B)$ has logarithm $\varphi(m)\log A+O_{A,B}(1)$: expand by Möbius inversion and bound the resulting error by $\sum_{j\ge1}|\log(1-(B/A)^j)|$. Any prime in that layer without exact order $m$ divides $m$, and for $m>2$ it occurs there to exponent at most one. For odd primes this follows by lifting the exponent on the divisors of $m$; for $2$, if $A,B$ are both odd, the only layer beyond $m=2$ in which it contributes is $m=2^k$, $k\ge2$, with exponent one. Thus the total mass of primitive exact-once primes is
$$
 \varphi(m)\log A+O_{A,B}\bigl(m/\ell_3(m)+\log m\bigr).
 \tag{3}
$$

## A quadratic character in the order progression

Every candidate prime has $p\equiv1\bmod m$. Its quadratic character satisfies
$$
 \left(\frac{AB}{p}\right)=(-1)^{(p-1)/m};
$$
this follows by writing $A/B$ in terms of a generator of $\mathbb F_p^\times$ and using that its exact order is $m$. If $m$ is odd, the right side is one. It imposes one extra quadratic restriction on the classes modulo $\operatorname{lcm}(m,D)$ above $1\bmod m$ unless $D\mid m$.

If $m$ is even, the right side is a nontrivial character on the kernel of reduction from the units modulo $\operatorname{lcm}(2m,D)$ to the units modulo $m$. Its kernel is exactly reduction to $1\bmod 2m$. It agrees identically with $\chi_D$ on that subgroup precisely when $D\mid2m$ but $D\nmid m$: necessity follows because agreement makes $\chi_D$ trivial on the kernel modulo $2m$, and sufficiency because the kernel from $2m$ down to $m$ has order two. Here the conductor is the least modulus through which a Dirichlet character factors. In all other even cases the two characters agree on exactly half the classes above $1\bmod m$. Thus in both parity cases, with a modulus $M=O_D(m)$, the number of eligible reduced classes divided by $\varphi(M)$ is $1/(b_m\varphi(m))$.

By [Iwaniec's Brun–Titchmarsh bound, Theorem 6](https://doi.org/10.2969/jmsj/03410095), at $Y=c\varphi(m)^2\log A$ and modulus $M=Y^{1/2+o(1)}$, each reduced class has at most $(16/5+o(1))Y/(\varphi(M)\log Y)$ primes. In fact the theorem gives the constant $8/(6-7\log M/\log Y)$ up to an arbitrarily small error, in a range containing these moduli; neither primality nor squarefreeness of $M$ is required. The candidate log mass up to $Y$ is at most
$
 \left(\frac{16}{5}+o(1)\right)\frac{Y}{b_m\varphi(m)}
 =\left(\frac{16c}{5b_m}+o(1)\right)\varphi(m)\log A.
$
Here $\varphi(m)\gg m/\log m$ gives $\log Y=(2+o(1))\log m$ and $\log M=(1+o(1))\log m$. Subtract this from (3), then take any fixed $c<5b_m/16$ to get (1). The same argument with the lower mass fraction from [the spectral integer-pair theorem](integer-cyclotomic-simple-primitive-primes.md) gives an all-large-order bound with constant $5b_m\gamma/16-o(1)$, where $\gamma=1-1/(6(1-\sqrt{5/8}))$.

## Transferring every large layer to the full row

For the plus case, $m=2hd$ and $\Phi_m(A,B)$ is a factor of $A^{hu}+B^{hu}$. If $p$ has exact order $m$, then $p$ divides $A^{hd}+B^{hd}$ and its valuation in the full row is the valuation in that layer plus $v_p(u/d)$. Thus the weight of initially simple primes lost in the transfer is at most $\log u$. For the minus case the same argument with $m\mid n$ loses at most $\log n$.

The mean of $u/\varphi(u)$ over $u\le X$ is bounded, since
$$
 \frac{u}{\varphi(u)}=\sum_{j\mid u}\frac{\mu(j)^2}{\varphi(j)},\qquad
 \sum_{j\ge1}\frac{\mu(j)^2}{j\varphi(j)}<\infty .
$$
Consequently $u/\varphi(u)\le \ell_3(u)^{1/2}$ outside a density-zero set, also relative to odd $u$. For every retained plus row, $m/\varphi(m)\le2u/\varphi(u)$ for all layers and $\ell_3(m)\ge\ell_3(u)-O_\delta(1)$ for all $d\ge u^\delta$, independently of $h$. The loss $\log u=o(\varphi(m))$ is uniform there. The same reasoning applies to minus rows. This proves the two simultaneous statements.
