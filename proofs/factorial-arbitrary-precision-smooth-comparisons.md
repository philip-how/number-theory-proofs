# Arbitrarily precise smooth comparisons at one factorial square witness

*AI-assisted proof note. The constructed integers are smooth and arbitrarily close to a factorial to any fixed polynomial relative precision. They are not generally factorials. The result does not add or remove any square divisor of an actual shifted factorial.*

Fix $\epsilon>0$, $0\le\gamma<1/2$, any fixed $A>0$, and a positive integer $B$. For large $n$, let
$$
 n<p\le (2-\epsilon)n,\qquad p\text{ prime},\qquad 1\le M\le n^\gamma .
$$
For any unit $u\bmod p^2$ with $u\equiv n!\pmod p$, there are positive $n$-smooth integers $N_-,N_+$ with
$$
 N_-<n!<N_+,\quad
 N_\pm\equiv u\pmod{p^2},\quad
 N_\pm/n!\equiv1\pmod M,\quad
 N_\pm/n!=1+O_{\epsilon,\gamma,A,B}(n^{-A}).
 \tag{1}
$$
All valuations of the new integers agree with those of $n!$ modulo $B$, and the total weighted valuation change $\sum_\ell |v_\ell(N_\pm)-v_\ell(n!)|\log \ell$ is $O_{\epsilon,\gamma,A,B}(\log n)$. In the congruence of the rational quotient modulo $M$, denominators are taken after cancellation; they are coprime to $M$.

For an actual first-power contact $p\mid n!+c$ with $c\ne0$ fixed, (1) can therefore either impose a square or force exact valuation one in $N_\pm+c$, retaining the first residue, small-prime data, all prime valuations modulo $B$, and relative precision to any fixed polynomial order. This extends the [earlier near-unity smooth comparison](factorial-near-unity-smooth-perturbations.md), where arbitrary square-modulus targets were allowed but the relative precision was constrained. Here the first residue is fixed and the prime lies in the indicated proportional range.

## A finite-difference multiplier

Choose a fixed $\eta$ with $1/2+\gamma<\eta<1$. Put $h=4M$ and choose a fixed positive integer $d$ large enough that
$$ 2d(1-\gamma)+1-\eta>A. $$
Set $w_j=(-1)^{j+d}\binom{2d}{j+d}$ for $-d\le j\le d$, and
$$
 R(z)=\prod_{j=-d}^d(z+jh)^{w_j},\qquad
 G(z)=R'(z)/R(z)=\sum_{j=-d}^d\frac{w_j}{z+jh}.
$$
The weights are symmetric and sum to zero, so $R$ is even. Take integer $z$ in just one of the two intervals on opposite sides of $p/2$ of width $n^\eta$. All factors $z+jh$ and $p-z+jh$ lie in $(0,n]$ for large $n$. Because $R(p-z)=R(z-p)$ and all these factors are units at $p$, first-order expansion gives
$$
 \frac{R(z)}{R(p-z)}\equiv 1+p G(z)\pmod{p^2}.
 \tag{2}
$$
Over the reals $G(z)$ is the $2d$th forward difference of $1/x$ at $x=z-dh$ with step $h$. Repeated integral differences give $G(z)>0$ and $G(z)=O_d(h^{2d}n^{-2d-1})$ all along the segment between $z$ and $p-z$. Thus the logarithm of the ratio in (2) has the sign of $2z-p$ and is $O_d(n^{\eta-2d-1+2d\gamma})$. The same bounds hold after multiplying a fixed number of such ratios, or raising them to the fixed exponent $B$.

## Small-prime agreement and denominator control

Restrict $z$ to a single arithmetic progression. At each odd prime dividing $M$ choose a residue with $z\not\equiv0,p$; this is possible even at $3$. At $2$ require $z\equiv p-2\pmod4$, so $z$ is odd and $p-z$ has valuation exactly one. Since $h=4M$, each factor in $R(z)$ is congruent to its center modulo the relevant power of each odd prime of $M$, and all factors are units at these primes. At $2$, all factors of $R(z)$ are odd, while all factors of $R(p-z)$ have valuation one and after division by two are congruent to $(p-z)/2$ modulo $2^{v_2(M)}$. The weights sum to zero, so both ratios are rational units congruent to one modulo $M$ after cancellation.

We will use a fixed number $m$ of choices of $z$, chosen below, and then raise the product to $B$. For each of the $2(2d+1)$ linear factors at the two centers choose a different auxiliary prime $e_j$ outside $2M$, large in terms of $d,m,B$, and impose that $e_j$ divides that factor. This is a single linear congruence per auxiliary prime and is compatible with the previous conditions by CRT. The auxiliary primes may be taken $O_{\gamma,d,m,B}(\log n)$: in a fixed sufficiently long interval of constant multiples of $\log n$, the product of primes has logarithm greater than $\gamma\log n$ by a fixed multiple of $\log n$, by the prime number theorem, leaving more than the required fixed number that do not divide $M$.

Each denominator factor can now be split into its designated $e_j$ and a cofactor at most $n/e_j$. Even after counting all weight multiplicities, the $m$ choices, and the exponent $B$, the sum of these integer arguments is less than $n$ for large $n$ if all $e_j$ were chosen greater than a sufficiently large fixed constant. The product of the arguments then divides $n!$: each argument divides its own factorial, and the product of those factorials divides the factorial of their sum. Hence the entire rational multiplier has denominator dividing $n!$ and has only factors at most $n$. Its weighted valuation change is $O(\log n)$ because there are only boundedly many factors with bounded multiplicities.

## Prescribing the second digit

The step of the resulting arithmetic progression is $O(M(\log n)^{C_d})$ and is coprime to $p$. In either interval for $z$, the number $H$ of available points is at least $n^{\eta-\gamma-o(1)}$, hence $H\ge p^{1/2+\delta}$ for a fixed $\delta>0$. This interval is shorter than $p$, so its progression points are distinct modulo $p$.

For $a\not\equiv0\bmod p$, the rational function $aG(z)+bz$ has distinct simple poles with nonzero coefficients modulo $p$ for every $b$. The poles are distinct since $h\not\equiv0\bmod p$, $2d<p$, and the fixed nonzero weights are smaller than $p$. Thus its complete additive character sum is $O_d(\sqrt p)$ by the [Weil bound for rational additive sums](https://people.math.ethz.ch/~kowalski/probabilistic-number-theory.pdf), Theorem C.6.4: a simple pole rules out an Artin–Schreier exceptional function. Completing the progression with the elementary $O(\log p)$ bound for the normalized Fourier $\ell^1$ norm of an interval gives
$$
 \max_{a\ne0}\left|\sum_z e^{2\pi i aG(z)/p}\right|\ll_d \sqrt p\,\log p.
$$
For a fixed number $m$ of independent choices, additive orthogonality counts the tuples with a specified sum of the $G(z)$ labels by
$$
 H^m/p+O_d((C_d\sqrt p\log p)^m).
$$
Choose fixed $m$ large enough that $m\delta>2$. This count is positive uniformly in the target. Apply it to the label of $u/n!$ in $1+p\mathbb F_p$, divided by $B$ modulo $p$; $p>B$ for large $n$. By (2) the product of the $m$ ratios, raised to $B$, produces $u/n!$. The integer obtained after multiplying $n!$ has all the claimed properties. The intervals on the two sides give the two strict real inequalities in (1). Valuation agreement modulo $B$ follows from the final $B$th power.

## High cofactor digits and exact recurrence on a block

For a fixed integer $t\ge1$, take $A>t$. Then the top $t$ factoradic digits of every trial quotient $\lfloor(N_\pm+c_0)/q^r\rfloor$ agree with those of $\lfloor(n!+c_0)/q^r\rfloor$ for all primes $q>n$, all $r\ge1$, and bounded shifts $c_0$. Indeed with $k=n-t$ the entire block at indices at least $k$ is determined by $\lfloor(N_\pm+c_0)/(q^r k!)\rfloor$. As $k!\mid n!$ and $q\nmid n!/k!$, the distance of $n!$ from any boundary multiple of $q^r k!$ is at least $k!$. The perturbation and fixed shift together are $o(k!)$. Thus even smooth comparisons preserve these high quotient digits while the designated square contact changes. The [factoradic cofactor note](factoradic-cofactor-grid-obstructions.md) obtains much larger preserved blocks by additive perturbations that need not be smooth.

The same multiplier can be held fixed for $n\le m<p$, by $N_{\pm,m}=(m!/n!)N_\pm$, which are $m$-smooth and satisfy the exact recurrence $N_{\pm,m+1}=(m+1)N_{\pm,m}$ inside the block. One may assign the second digit at any one chosen row of that block by dividing the target by the unit $m!/n!\bmod p^2$. The same small-prime normalized comparisons and any fixed number of top cofactor digits are preserved throughout. This does not allow independent assignments at different rows for the same prime.

## Growing precision and growing high-digit blocks

The comparison can in fact preserve a growing number of high digits. There is a constant $a>0$, depending on $\gamma,\epsilon,B$, such that (1) can be strengthened to
$
 N_\pm/n!=1+O\!\left(\exp\bigl(-a(\log n)^{3/2}\bigr)\right)
$
with total weighted valuation change at most $\exp(O(\sqrt{\log n}))\log n=n^{o(1)}$. Consequently both comparisons preserve the top $\lfloor a'\sqrt{\log n}\rfloor$ trial quotient digits for any fixed $0<a'<a$, simultaneously for every trial prime exceeding the row, while changing the prescribed second digit. The same extension applies in the proportional recurrence block above.

To check uniformity, keep $\eta$ fixed and set $d=\lfloor a_0\sqrt{\log n}\rfloor$, where $a_0>0$ is small enough that $\gamma+12(\log 2)a_0^2<\eta-1/2$. Choose the $4d+2$ dedicated primes from $[8^d,2\cdot8^d]$, excluding the divisors of $M$; the prime number theorem gives more than enough, since the number of excluded primes here is $O(\log n/d)$. The logarithm of their product is at most $(12\log2+o(1))d^2$. Thus the progression still has $p^{1/2+\delta}$ points for some fixed $\delta>0$, and the complete Weil bound is $O(d\sqrt p)$ (there are $2d+1$ distinct simple poles). The completion logarithm and factor $d$ are subpolynomial. A fixed tuple length $m$ again works.

The total weight of the multipliers before raising them to $B$ is at most $2m\,4^d$. Splitting each denominator factor by its dedicated prime costs a sum of arguments $O_{m,B}(4^d(8^d+n/8^d))=o(n)$, so the factorial divisibility argument still applies. Also $\max_j|w_j|\le4^d<p$ and $2dh=o(p)$, so the finite-field arguments used above remain valid. For the real precision use the derivative bound $(2d)!\,h^{2d}(z-dh)^{-2d-1}$ with $z-dh\gg n$, which follows directly from the integral difference formula. The logarithm of the resulting relative error is at most
$ -2(1-\gamma)d\log n+O(\log n+d\log(d+1)). $
This implies the claimed precision for sufficiently small fixed $a>0$. Since the cutoff factorial after removing $\lfloor a'\sqrt{\log n}\rfloor$ positions is at least the original factorial times $\exp(-(a'+o(1))(\log n)^{3/2})$, the same boundary-distance proof preserves all those quotient digits.

## Polynomially many preserved high digits

The increase in precision can go farther if a polynomial-sized valuation change is allowed. Fix
$
 0<\delta<\frac{1/2-\gamma}{8}.
$
There are constants $a,a'>0$ such that one can impose the same two-sided square lift and local comparisons while achieving
$
 N_\pm/n!=1+O\!\left(\exp(-a n^\delta\log n)\right)
$
and preserving the top $\lfloor a'n^\delta\rfloor$ trial quotient digits. The total weighted valuation change is $n^{2\delta+o(1)}$; valuations can still agree modulo any fixed $B$. The same conclusions persist under the blockwise factorial recurrence described above.

Here we replace the binomial weights by a bounded-coefficient moment cancellation. Put $d=\lfloor n^\delta\rfloor$ and $V=\lceil C_0 d^2\log(2d)\rceil$, with $C_0$ sufficiently large. Among all subsets of $[1,V]$ the vector of sums of $j^{2i}$ for $0\le i<d$ has at most $\exp(O(d^2\log V))$ possibilities (the exponent comes from $\sum_{i<d}(2i+1)=d^2$). For large $C_0$ two distinct subsets have identical vectors. Their difference gives nonzero weights $w_j\in\{-1,0,1\}$, which we extend by $w_{-j}=w_j$ and $w_0=0$. Then all moments $\sum_j w_j j^k$ for $0\le k<2d$ vanish. Define the same even rational $R$ and its logarithmic derivative $G$ using these weights.

Choose two distinct primes $e_1,e_2$ between $C_1 V$ and $2C_1 V$, not dividing $M$, and now take $h=4M e_1 e_2$. In place of a separate auxiliary divisor per factor, require $e_1\mid z$ and $e_2\mid p-z$; each divisor applies to all factors at its center. Impose the same small-prime congruences as before. The CRT step is $O(M e_1e_2)$, of size $n^{\gamma+4\delta+o(1)}$. All factors again lie in $(0,n]$ since $Vh=n^{\gamma+6\delta+o(1)}=o(n)$. For the fixed number of ratios chosen below, splitting the denominator arguments at $e_1$ or $e_2$ costs $O_{m,B,C_1}(V^2)+O(mB n/C_1)<n$ once $C_1$ is large and then $n$ is sufficiently large. Therefore their product divides $n!$ by the same factorial argument.

Choose $\eta$ with $1/2+\gamma+8\delta<\eta<1$. In the width-$n^\eta$ region on the real line around $p/2$, the zeros of $R(z)-R(p-z)$ number $O(V)$: after clearing positive denominators there is a polynomial of degree $O(V)$, and it cannot vanish identically, since an even nonconstant rational function satisfying $R(z)=R(p-z)$ identically would be periodic with period $p$. So there is an interval of length $\gg n^\eta/V$ on which the ratio has a strict constant sign relative to one, and reflection supplies an interval with the opposite sign. The CRT progression in either interval has length at least $n^{\eta-\gamma-6\delta-o(1)}$, using the reflected progression on the second interval if needed. The complete sum bound is $O(V\sqrt p)$ from the $O(V)$ distinct simple poles, as $2Vh<p$ and the pole coefficients are $\pm1$. The normalized completed additive Fourier bound is therefore $n^{-\delta_1}$ for a fixed $\delta_1>0$. A fixed sufficiently large tuple length $m$ covers every principal-unit digit as before; the choice of the fixed $C_1$ only changes constants.

Finally, expand $1/(x+jh)$ as a finite geometric series in $-jh/x$. The first $2d$ terms cancel, and uniformly on the relevant real segments,
$
 |G(x)|\ll \frac{V}{n}\left(\frac{C Vh}{n}\right)^{2d}.
$
As $\gamma+6\delta<1$, the logarithm of the perturbation is $O(\exp(-a n^\delta\log n))$ for a fixed positive $a$. The weighted valuation cost is $O(mB V\log n)$. Since the cutoff factorial after removing $\lfloor a'n^\delta\rfloor$ positions is at least the original factorial times $\exp(-(a'+o(1))n^\delta\log n)$, the boundary proof gives the claimed preservation of quotient digits. None of these comparison statements changes a second digit at an actual factorial value.

The valuation modulus can also grow in this last construction. Let $1\le B\le n^\zeta$ with $\zeta\ge0$ and $\gamma+2\zeta+8\delta<1/2$. Choose $e_1,e_2$ of size $C_1 B V$ instead of $C_1 V$ and take $\eta>1/2+\gamma+2\zeta+8\delta$. The progression loses $2\zeta$ in its length exponent but still has the needed completion margin. The splitting cost is now $O(B^2 V^2)+O(m n/C_1)$, with $B^2V^2=o(n)$ by the strict parameter inequality. Real precision is unchanged in exponential order, since multiplication of a logarithm by $B$ is only a polynomial factor. We still have $p\nmid B$, and the weighted valuation change is $n^{\zeta+2\delta+o(1)}$. Thus all prime valuations can agree modulo a growing $B$ while retaining a polynomially growing quotient block and choosing the designated square digit.

Finite modular sanity checks: the congruence (2) and the sign of its real ratio agreed with exact arithmetic in 22,124 cases across primes below 1000 and several steps and difference orders. These checks do not replace the argument above.
