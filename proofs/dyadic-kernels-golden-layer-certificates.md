# Dyadic quadratic kernels and near-root square divisors

*Proof note, 16 December 2026. AI-assisted derivation; no priority claim.*

Let $D_\pm(n)$ denote the product of primes of odd valuation in $2^n\pm1$. This note gives pointwise kernel growth, an exact imaginary quadratic dyadic ideal order, and a stronger cyclotomic certificate on selected exponents. All bounds constrain **actual** square divisors near the square root of the entire value. None excludes generic intermediate square factors or proves squarefree infinitude.

## Pointwise kernel bounds

Write $2^n+\sigma=D y^2$, $\sigma=\pm1$, $n\ge4$. The real quadratic field $\mathbb Q(\sqrt D)$ if $n$ is even, or $\mathbb Q(\sqrt{2D})$ if $n$ is odd, has regulator $\asymp n$. To see this, if $n=2m$ put $x=2^m$. The unit $x+y\sqrt D$ of norm $-\sigma$ generates the positive units of $\mathbb Z[\sqrt D]$. An even power of any unit $a+b\sqrt D$ has odd real coordinate, since squaring gives $2a^2-\mathrm N(a+b\sqrt D)$. An odd power of exponent $j>1$ has real coordinate $a$ times a larger-than-one odd integer: expand by the binomial theorem and reduce after division by $a$ modulo two, using that $a^2-Db^2$ is odd. Such a coordinate is not a power of two. The integral order costs index at most three in the maximal-order unit group, by reducing units modulo two.

For odd $n=2m+1$, $x=2^m$, the unit
$$
E=(y\sqrt D+x\sqrt2)^2=4x^2+\sigma+2xy\sqrt{2D}
$$
is totally positive of norm one. If $E=\epsilon^j$ for the fundamental positive norm-one unit $\epsilon=a+b\sqrt{2D}$, write $a_j=(\epsilon^j+\epsilon^{-j})/2$. An even $j=2i$ gives $a_j-1=4Db_i^2$ and $a_j+1=2a_i^2$, neither matching the required $4x^2$ for its sign. For odd $j$, the geometric-series identities for
$(\epsilon^{j/2}\mp\epsilon^{-j/2})/(\epsilon^{1/2}\mp\epsilon^{-1/2})$
give $a_j\mp1=(a\mp1)$ times the square of an odd integer, of absolute value greater than one for $j>1$. This follows by pairing the terms with exponents $i$ and $-i$; the resulting ratio is an integer of the form $1+2\sum_{i=1}^{(j-1)/2}(\pm1)^i a_i$. Thus $j=1$. Allowing norm minus one costs index at most two in the norm-one group.

The real analytic class number formula and genus theory now give
$$
n\,2^{\omega(D)}\ll \sqrt D\,L(1,\chi_\Delta)\ll\sqrt D\log(2D),
$$
where $\Delta$ is the associated real field discriminant. In particular $D\gg n^2/(\log n)^2$ for every large $n$. Under Dirichlet GRH, the final factor can be replaced by $\log\log(3D)$ using Littlewood's bound. Every square divisor $z^2$ of the original value leaves a cofactor at least $D$.

For even plus rows the [exact dyadic class order](dyadic-class-order-certificates.md) gives a cyclic subgroup of order $n/2-1$ in the same real field, apart from $n=10$. Its image modulo squares has order at most two, so the genus multiplier and class order combine to give $n^2 2^{\omega(D)}\ll\sqrt D\,L(1,\chi_\Delta)$. For $n=2^s u$ with odd $u$ and $s\ge1$, the factors of $2^n-1$ given by $2^u-1$ and $2^{2^j u}+1$ for $0\le j<s$ are pairwise coprime. Their kernels multiply. The pointwise bounds therefore give $D_-(2^s u)\gg_s n^{4s}/(\log n)^{2s+2}$ for fixed $s$, and $\log D_-(2^s)\ge(2/\log2+o(1))(\log(2^s))^2$ as $s\to\infty$.

## Exact imaginary dyadic order for the minus rows

For $n\ge3$, $2^n-1=Dy^2$ gives $D\equiv7\bmod8$. In $\mathbb Q(\sqrt{-D})$ the ideal class of either dyadic prime has exact order $n-2$, except at $n=6$ when it is principal. Indeed $\alpha=(1+y\sqrt{-D})/2$ has trace 1 and norm $2^{n-2}$, and generates one dyadic ideal power. If an odd prime $\ell$ divides the defect in the order, then $\alpha=\pm\beta^\ell$ (the only units are $\pm1$), where $T=\mathrm N\beta=2^{(n-2)/\ell}$. The odd power-sum recurrence forces the trace of $\beta$ to divide 1, so $U_\ell(1,T)=\pm1$. Modulo $T^2$ this is $1-\ell T$, excluding $+1$. For $-1$, reduction modulo $T$ forces $T=2$, but the first three terms modulo 8 give $1-2\ell+4\ell(\ell-3)/2\equiv3\bmod8$. For a defect divisible by 2, the square trace identity gives $(\operatorname{Tr}\beta)^2=2^{n/2}\pm1$. The minus sign is impossible modulo four; the plus sign forces the two powers of two differing by 2 to be 2 and 4, hence $n=6$. There $D=7$ and $(1+\sqrt{-7})/2$ has norm 2. This imaginary class order cannot be multiplied by the regulator of the distinct real field above.

## An elementary nonsquare certificate for a cyclotomic layer

Let $d>1$ be odd, $r=\operatorname{rad}(d)$ and $f=d/r$. If $Bf\ge\varphi(r)+C\sqrt{\varphi(r)}$ for a sufficiently large absolute $C$, then both $\Phi_d(2^B)$ and $\Phi_{2d}(2^B)$ are nonsquares.

Indeed, these are the corresponding $\Phi_r$ and $\Phi_{2r}$ at $W=2^{Bf}$. With $k=\varphi(r)/2$, the positive square root is $W^kF(1/W)$, where
$$
F(z)=\prod_{e\mid r}(1\mp z^e)^{\mu(r/e)/2}=\sum_{j\ge0}c_jz^j .
$$
In every coefficient $c_j$, the contribution from $e=1$ alone has valuation $-j-v_2(j!)$; any other term uses some $e\ge3$, so that the total number of chosen binomial factors is at most $j-2$, and the product of their factorials divides $j!$. Thus $v_2(c_j)=-j-v_2(j!)$. All denominators are powers of two. The polynomial $\sum_{j\le k}c_j W^{k-j}$ has a unique lowest valuation at $j=k$, so its distance from every integer is at least $2^{-k-v_2(k!)}$.

On the circle $|z|=\rho=e^{-1/\sqrt k}$, $\log|F(z)|\le\frac12\sum_{e\ge1}-\log(1-\rho^e)\ll\sqrt k$, by expanding the logarithm and using $e^{j/\sqrt k}-1\ge j/\sqrt k$. Cauchy's bound gives $|c_j|\le\exp(O(\sqrt k)+j/\sqrt k)$, hence the tail after multiplication by $W^k$ is at most $\exp(O(\sqrt k))/W$. The condition on $W$ makes this smaller than the distance to an integer, proving both claims.

## How many layers can the certificate cover?

Write $n=Bu$ with $B=2^s$, $u$ odd. In the plus factorization each $d\mid u$ gives $\Phi_{2d}(2^B)$, and in the minus factorization each gives $\Phi_d(2^B)$. A prime $p\mid u$ can occur in at most $1+v_p(u)$ such layers: by the order criterion and LTE the indices must have the form $d_0p^j$, where $d_0$ is its fixed rank in the factorization. Discard the at most $\Omega(u)+\omega(u)$ affected layers. Every remaining nonsquare layer furnishes a distinct odd-valuation prime of the original value. In the plus case it has exact order $2Bd$ and contributes at least $\log(2Bd+1)$ to $\log D$; in the minus case its order at base $2^B$ is $d$ and it contributes at least $\log(d+1)$.

For a fixed odd prime menu of size $j\ge2$, with exponents all comparable to $\log n$ and $s$ fixed, only finitely many $d$ fail the certificate, and the discarded layers contribute negligibly to $\sum_{d\mid u}\log d=\frac12\tau(u)\log u$. Thus $\log D\gg(\log n)^{j+1}$. If $u$ is cube-full and $\omega(u)\to\infty$, a fixed fraction of its divisors pass with $d\ge u^{1/4}$, giving $\log D\gg\tau(u)\log u$. For the latter assertion choose the divisor exponents independently and uniformly: the score $e-2\mathbf1_{e>0}$ for a local exponent range $0\le e\le m$ with $m\ge3$ stochastically dominates the symmetric range at $m=3$. A fixed coordinate contributes at least $\log3$ with probability at least $1/4$ and the remaining weighted sum is nonnegative with probability at least $1/2$. Relabel 0 and 1 in each variable so the score becomes monotone. The monotone substitute for the local exponent that is zero at these two labels and equals $e$ otherwise has expectation $m/2-1/(m+1)\ge5m/12$. Its weighted sum lies between 0 and $\log u$, making it at least $\frac14\log u$ with probability at least $2/9$. Harris's inequality combines the two increasing events. A bounded radical or contaminated layer removes only $o(\tau(u))$. The score bound ensures $f\ge 3r$; with large radical the certificate follows.

There is a sharp asymptotic for the **maximum count certified by this particular test**:
$$
\log\bigl(\max\text{ achievable count at the scale }n\bigr)
\ \text{has leading scale }\ 
(\log\gamma+o(1))\frac{\log n}{\log\log n},
\qquad \gamma=\frac{1+\sqrt5}{2}.
$$
More precisely, the right side gives a uniform logarithmic upper bound, and explicit exponents attain it along a sequence. For the construction, take $P\sim y/(2\log y)$ odd primes in $[y/2,y]$, half to exponent 2 and half to exponent 3 in $u$, with fixed $s$. For $g(e)=e-2\mathbf1_{e>0}$ use tilted weights $\gamma^{g(e)}$. The local partition sums are $\gamma^2,\gamma^3$ and the tilted means of $g(e)$ are $-\gamma^{-3},+\gamma^{-3}$, respectively. Prescribe multinomial types near these weights and move $O(P/\log y)$ entries of the exponent-3 group from 2 to 3 so that the total unweighted score dominates the $O(P)$ error from $\log q-\log y=O(1)$. Then $f\ge2r$, with a large radical. Stirling's formula gives $(5P/2)\log\gamma+o(P)$ as the logarithm of the number of assignments, since the two tilt means cancel and $\log n\sim(5P/2)\log y$. The $O(P)$ contaminated layers are negligible. In particular on this infinite family
$$
\log D_\pm(n)\ \ge\ \exp\!\left((\log\gamma+o(1))\frac{\log n}{\log\log n}\right).
$$

For the upper bound, the certificate implies $Bd/r^2\gg1/\log\log(3n)$ by the totient bound. With $t=\log\gamma/\log\log n$, Rankin's trick bounds the number of certified $d$ by $(C'B\log\log(3n))^t\prod_{q^m\parallel u}Z_m(q^t)$, where
$$
Z_m(x)=\sum_{e=0}^m x^{g(e)}
=x^m\left(x^{-m}+\frac{1-x^{-m}}{x(x-1)}\right).
$$
For $q\ge\log n$ the bracket is at most one. The smaller $q$ contribute logarithmic overhead $o(\log n/\log\log n)$: below $(\log n)^{1-\delta}$ their count times the largest overhead $O(\log\log\log n)$ is negligible, and between the two cutoffs the overhead per prime is $O(\delta)$. Let $\delta$ go to zero after taking $n\to\infty$. The logarithmic bound is $t\log(Bu)+o(\log n/\log\log n)$, as desired. The optimality concerns only this sufficient test, not all nonsquare layers.

## Fixed prime menus, including a prime in the seed

There is also a fixed-menu argument without discarding any growing number of layers for contamination. Fix a finite odd prime set $S$ and restrict $u$ to $S$-supported integers. If a layer has no odd-valuation prime outside $S$, then for some squarefree $c$ supported on $S$ it takes the shape $\Phi_r(W)=c y^2$ or $\Phi_{2r}(W)=c y^2$, where $r=\operatorname{rad}(d)>1$ and $W=2^{Bd/r}$ is a power of two. For fixed $r,c$ this is an $S'$-integral problem with $S'=\{2\}$: both $W$ and $1/W$ are integral outside 2. The smooth model of the curve has two geometric points over zero and two over infinity, since the cyclotomic polynomial is squarefree, has nonzero constant, and has even degree. Thus Siegel's theorem for integral points gives only finitely many such $W$, even in the genus-zero case. There are finitely many $r,c$, so all but $O_S(1)$ divisor layers contribute an odd-valuation prime outside $S$, uniformly over $B=2^s$. For each such prime the layer is unique inside the row. Consequently $\log D_\pm(n)\ge(\tau(u)/2-O_S(1))\log u$ for $n=Bu$. In particular this also gives quadratic growth in $\log n$ for the logarithmic kernel on a fixed odd prime-power ray, even if that prime divides the lowest plus layer.


### A stronger test by combining real and 2-adic expansions

The sufficient threshold in the nonsquare certificate can be sharpened to
$$
Bf\ \ge\ \tfrac12\varphi(r)+C\sqrt{\varphi(r)}.
$$
Use the same coefficients $c_i$, put $b=Bf$, $W=2^b$ and $E_i=i+v_2(i!)$. Let $J=\lfloor(k-1)/2\rfloor$, $j=k-J>J$, $V=bj-E_j$ and $M=V+1$. The real square root lies within $W^{j-1}\exp(O(\sqrt k))$ of $P_J=\sum_{i\le J} c_iW^{k-i}$, by the same Cauchy argument. The polynomial $P_J$ is an integer divisible by $2^M$, since its smallest valuation is $bj-E_J>V$. As $E_j\le k+O(1)$, the new threshold makes the real error smaller than $2^{M-3}$. Thus an integer square root would be within that distance of zero modulo $2^M$.

On the other hand the 2-adic square root is $\pm F(W)$: its series converges for $b>2$ and its square is the same cyclotomic value. Its $j$-th term has valuation $V$, hence is half the modulus $2^M$. For $i>j$ the valuation is $bi-E_i\ge(b-2)i+1\ge M$ under the threshold (use $E_j=2j-s_2(j)$ with binary digit sum $s_2(j)$). The terms $i<j$ have total real magnitude at most $W^{j-1}\exp(O(\sqrt k))<2^{M-3}$ by Cauchy. The integer root would therefore be within $2^{M-3}$ of half the modulus, incompatible with its real truncation. Changing the constant factor in this sufficient gate has no effect on the optimal leading $\log\gamma$ in the layer count.
