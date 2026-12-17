# Choosing fixed shifts with larger ordinary-square cutoffs

An odd prime $p$ is called ordinary if $2^{p-1}\not\equiv1\bmod p^2$. The shifts below are **fixed integers**, not functions of the exponent.

1. There is a fixed positive $c>1$ for which more than $0.020\%$ of all integers $n$, in lower density, have no ordinary square divisor $p^2\mid 2^n+c$ with $p\le4.09n\log n$.
2. Another fixed positive shift gives a positive relative density of rows $n=4m$ with cutoff $3.72n\log n$, and a positive relative density of rows $n=4r$, $r$ prime, with cutoff $9.4n$.
3. For any prescribed finite $C>0$ and any $\epsilon>0$, one can choose a single $c=c(C,\epsilon)>1$ for which ordinary squares through $Cr$ are absent on a set of prime exponents $r$ of lower relative density at least $1-\epsilon$.

All statements also clear a fixed small-prime range, including Wieferich primes there. They give positive translates of both sets $\{2^n-1\}$ and $\{2^n+1\}$, via the translation amounts $c+1$ and $c-1$. They do not exclude larger ordinary squares or unrestricted Wieferich squares.

## The uniform small-prime clearance

For the first two statements let $P=2^{40}$ and $B=\prod_{3\le p\le P}p$, the product over odd primes. Both shifts are odd and divisible by every odd $p\le P$, so no such prime divides a term. Write $t_p=\operatorname{ord}_p(2)$. The all-prime period bound in the [ordinary-square sieve](ordinary-square-sieve-prime-exponents.md), Section 1, gives
$$
 T_P=\sum_{p>P}\frac1{(p-1)\varphi(t_p)}
 \le \frac{8.1P^{-7/15}}{(1-2^{-7/15})\log P}<0.00000255.
$$
For integers $n\le X$, an ordinary prime excludes at most one class modulo $p t_p$, so its period contribution is at most $X/(p t_p)$, with one additional row for each eligible prime through the cutoff. The total period contribution divided by $X$ is at most $T_P$. For $n=4m$ the relative loss in the multiples of four is at most $4T_P$.

For prime parameters $r$ in $n=kr$, $k=1$ or $4$, the corresponding period is $p t_p/\gcd(k,t_p)$. A unit class has asymptotic prime density its inverse totient, which is at most $k/((p-1)\varphi(t_p))$. Apply the prime number theorem in progressions first up to a fixed cutoff and Brun–Titchmarsh up to $X^\eta$ for a fixed $0<\eta<1/2$, then let the fixed cutoff grow. Nonunit classes in this range only affect primes $r\le X^\eta$. For larger $p$ the sum of the integer-period contributions is $o(X/\log X)$ by the same tail bound. Thus the relative period loss is at most $kT_P$, on top of the prime-candidate floor loss.

For reference, for an odd prime $\ell$ let $F_\ell$ be the one-way failure probability when comparing the $\ell$-primary log valuations of two independent bases to depth three:
$$
 F_\ell=\frac{\sum_{\nu=1}^2\ell^{-\nu}(1-\ell^{-2\nu})+
             (1-\ell^{-6})/(\ell^2(\ell-1))}{\ell+1}.
$$
This is the [higher Kummer test](ordinary-square-kummer-phase-cutoffs.md); use $1-F_\ell$ when only inclusion is required, and $1-2F_\ell$ when the two orders must agree at $\ell$.

## The \(4.09n\log n\) cutoff

Take $c=(3B^{64})^{2\cdot3^8}$ and select the exponents $n\equiv2\bmod4$ with $3\nmid n$. They have density $1/6$. Since $n$ is even and $c$ is a square, a candidate prime must have $p\equiv1,5\bmod8$.

For $p\equiv5\bmod8$, the discrete logarithm of $2$ is odd and $v_2(p-1)=2$. The equation $2^n=-c$ modulo $p$ requires the log of $-c$ to be $2\bmod4$, which holds only when the log of $3$ is even. This forces $p\equiv1\bmod3$ in this class. For $p\equiv1\bmod8$, take square-root logs of $2$ and $-c$. The latter is the log of $i(3B^{64})^{3^8}$, so its parity equals that of the log of $3$: the other terms are even. The square-root log relation from $n\equiv2\bmod4$ requires it to be even, again forcing $p\equiv1\bmod3$. Once even, divide this target log by two and compare its truncated valuation to that of the square-root log of $2$, since $n/2$ is odd. The two coordinates are uniform and independent; if $a=\min(v_2(p-1),6)$, the comparison has depth $a-2$. Its matching probability is $1/3+(2/3)4^{-(a-2)}$. Averaging over class $p\equiv1\bmod24$ gives $R'=0.4287109375$ (weights $2^{2-a}$ at $a=3,4,5$ and $1/8$ at $a=6$).

All surviving candidates are therefore in $p\equiv1\bmod3$. Because $3\nmid n$ and $-c$ is a $3^8$-th power, $2$ must be a $3^{\min(v_3(p-1),8)}$-th power. Its conditional probability on this class is
$$
 G=2\sum_{\nu=1}^{7}3^{-2\nu}+3^{-15}.
$$
For odd $\ell\ge5$ apply the ordinary one-way tests. Hence the candidate density is at most
$$
 \Delta=\frac{1+R'}8\,G\prod_{\substack{5\le\ell\le4999\\\ell\ \mathrm{prime}}}(1-F_\ell)
 <0.040697660.
$$

The independence here is over a fixed cyclotomic field containing the necessary roots of unity, with $3$-part of conductor $3^8$. At odd $\ell\ge5$, the rational bases $2$ and $-c$ have independent Kummer classes: use valuations at $2$ and an odd prime larger than $4999$ dividing $B$ once, whose valuation in $c$ is prime to $\ell$. The square classes of $\sqrt2,\sqrt3$ are also independent in this field: the second has odd valuation at $3$, and a fourth root of $2$ cannot lie in an abelian field. Higher powers follow by reducing first modulo the prime and absorbing roots of unity. At $3$ only the radical of $2$ is needed. Coprime Kummer degrees over the cyclotomic base and fixed-field Chebotarev justify the fibre probabilities.

Apply the floor bound with $Y=4.09X\log X$. The surviving proportion among all integers up to $X$ is at least $1/6-T_P-4.09\Delta+o(1)>0.00020$.

## The \(3.72n\log n\) and \(9.4n\) cutoffs

Take instead $c=B^{4\cdot2^{16}}$ and write $n=4m$. For $p\mid 2^n+c$, $p\nmid 2B$, the ratio $2^m/B^{2^{16}}$ has order exactly eight. Write $v_2(p-1)=2+b$, $b\ge1$. For $1\le b\le16$, the cyclic logarithm relation gives
$$
 m e_2\equiv 2^{16}e_B+(p-1)/8\pmod{(p-1)/4},
$$
so $v_2(m e_2)=b-1$. Since $p\equiv1\bmod8$, the log $e_2$ is even, and the log of $\sqrt2$ is uniform at the required lower depth. Conditional on $p\equiv1\bmod8$, the frequency at $b$ is $2^{-b}$. For unrestricted $m$ the acceptance at $b\le16$ is at most $1-2^{-(b-1)}$; for an odd prime parameter $m=r$ it is exactly $2^{-(b-1)}$ (zero for $b=1$). Ignore $b>16$. The resulting dyadic factors, conditional on the class $p\equiv1\bmod8$, are
$$
 \frac13+\frac23\,4^{-16},\qquad
 \frac16+2^{-16}-\frac23\,4^{-16},
$$
respectively.

For the odd tests the bases $2,-c$ are independent at every selected odd $\ell$, because the exponent $4\cdot2^{16}$ is a power of two and $B$ contains an odd prime outside the cyclotomic conductor to the first power. Use the one-way factors for unrestricted $m$. For prime $r>4999$, its multiplication cannot change any of the tested odd primary orders, so use the two-way factors without any assumption on the other prime divisors of the order. This gives respective candidate densities at most $\kappa_i/4,\kappa_p/4$, where
$$
 \kappa_i=\left(\tfrac13+\tfrac23\,4^{-16}\right)\prod_{3\le\ell\le4999}(1-F_\ell)
 <0.26878878,
 \qquad
 \kappa_p=\left(\tfrac16+2^{-16}-\tfrac23\,4^{-16}\right)
          \prod_{3\le\ell\le4999}(1-2F_\ell)<0.10628870 .
$$
The products are over primes. The relative surviving proportions are bounded below by $1-4T_P-3.72\kappa_i>0.00009$ and $1-4T_P-9.4\kappa_p>0.00087$, respectively.

## Any finite linear cutoff on prime rows

Choose $P$ large enough that $T_P<\epsilon/2$, and let $B$ again be the odd prime product through $P$. Take $c=B^{h}$ with $h$ the product of the odd primes $\ell\le L$, for a sufficiently large fixed $L$. For a prime exponent $r>L$, if a candidate $p$ satisfies $p\equiv1\bmod\ell$ at one of these $\ell$, then $-c$ is an $\ell$-th power. Since $\ell\nmid r$, the congruence $2^r=-c\bmod p$ forces $2$ to be an $\ell$-th power as well. Conditional on $p\equiv1\bmod\ell$, the latter probability is $1/\ell$. The radical extensions for base $2$ are independent over the cyclotomic base and the activations are independent by CRT. The candidate density at most $\prod_{3\le\ell\le L}(1-1/\ell)$ tends to zero. Choose $L$ so that $C$ times the product is less than $\epsilon/2$, and use the prime-row bound through $CX$. This proves the assertion for one fixed shift depending on $C,\epsilon$.

## Numerical certificate

The following code rounds the products upward on a fixed-point scale. It uses no package.
~~~python
from fractions import Fraction as Q
from math import isqrt
S=10**30
def ceilq(x):
    return -(-x.numerator//x.denominator)
def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))
def F(l):
    return (sum(Q(1,l**v)*(1-Q(1,l**(2*v))) for v in (1,2))
            +Q(1,l*l*(l-1))*(1-Q(1,l**6)))/(l+1)
one=two=omit3=S
for l in range(3,5000):
    if not prime(l):
        continue
    f=int(S*F(l))
    one=ceilq(Q(one*(S-f),S))
    two=ceilq(Q(two*(S-2*f),S))
    if l!=3:
        omit3=ceilq(Q(omit3*(S-f),S))
G=sum(Q(2,3**(2*v)) for v in range(1,8))+Q(1,3**15)
Rp=Q(439,1024)
assert Rp==Q(4287109375,10**10)
assert Q(omit3,S)*(1+Rp)*G/8 < Q(40697660,10**9)
assert Q(one,S)*(Q(1,3)+Q(2,3*4**16)) < Q(26878878,10**8)
assert Q(two,S)*(Q(1,6)+Q(1,2**16)-Q(2,3*4**16)) < Q(10628870,10**8)
~~~

## A moving-shift cutoff of order \(r\log\log r\) on prime rows

There is an absolute $\beta>0$ such that for every large $X$ one can choose an odd shift $c_X$ with $\log c_X=o(X)$ for which at least half the primes $X/2<r\le X$ have no ordinary square divisor through $\beta r\log\log r$. The construction also clears **all** primes through $X^{1-o(1)}$ on those rows. This is a moving shift, unlike the assertions above.

Put $Z=(\log X)^{1/40}$, let $h$ be the product of the odd primes through $Z$, and let $B_X$ be the product of odd primes through $y=\lfloor X/h^2\rfloor$. Use $c_X=B_X^h$. Here $h=X^{o(1)}$ and $h\to\infty$, so $y=X^{1-o(1)}$ and $\log c_X=O(X/h)=o(X)$. No prime through $y$ divides any term. As above, a prime $p$ dividing $2^r+c_X$ cannot be bad for any odd $\ell\le Z$, where “bad” means $p\equiv1\bmod\ell$ but $2$ is not an $\ell$-th power modulo $p$.

We bound the primes surviving these tests without taking one enormous compositum. For odd squarefree $d\le Z^2$, the primes bad at every $\ell\mid d$ have density $1/d$ in
$$
 E_d=\mathbb Q(\zeta_d,2^{1/d}).
$$
Indeed the relative degree is $d$ by Eisenstein at the unramified prime over $2$, and the permitted Frobenius elements over the identity cyclotomic element have all their prime-order coordinates nonzero. The field has degree $d\varphi(d)$ and logarithmic discriminant $O(d\varphi(d)\log(2d))$; the relative polynomial discriminant of $x^d-2$ gives root discriminant at most $2d^2$. Consequently, for $Y\asymp X\log\log X$, the [unconditional effective Chebotarev estimate of Lagarias–Odlyzko](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/25D6EF9E08627D9EC8BE29188F4B84D8/S0008414X00025438a.pdf/div-class-title-the-square-sieve-and-the-lang-trotter-conjecture-div.pdf) in the form of Theorem 2.4 there gives a count $\operatorname{Li}(Y)/d+O_A(Y/(\log Y)^A)$ for each fixed $A$, uniformly in $d$. In fact $[E_d:\mathbb Q]\ll(\log Y)^{1/10}$, the root-discriminant term is $O((\log Y)^{1/10})$, and the theorem's threshold and exponential error terms are all sufficient. For $d=1$ use the prime number theorem.

For completeness, set
$$
 G=\sum_{\substack{k\le Z\\k\ \mathrm{odd}}}\frac{\mu(k)^2}{\varphi(k)}\gg\log Z,\qquad
 u_k=\frac{\mu(k)}{G\varphi(k)}
$$
on odd squarefree $k\le Z$, zero otherwise. Define $\lambda_d/d=\sum_{d\mid k}\mu(k/d)u_k$. Then $\lambda_1=1$, $\lambda_d=0$ off odd squarefree $d\le Z$, and $|\lambda_d|\le d$. For a prime surviving all tests the square of the sum of $\lambda_d$ over $d$ consisting of bad primes is one; for other primes that square is nonnegative. On expansion its main term divided by $\operatorname{Li}(Y)$ is
$$
 \sum_{d,e}\frac{\lambda_d\lambda_e}{[d,e]}
 =\sum_k\varphi(k)\left(\sum_{k\mid d}\frac{\lambda_d}{d}\right)^2
 =\sum_k\varphi(k)u_k^2=\frac1G .
$$
The uniform Chebotarev errors are negligible after summing, since $\sum |\lambda_d|\ll Z^2$. Thus only $O(Y/(\log Y\log Z))$ primes can give an additional floor loss.

Use $Y=\beta X\log\log X$. For $p>y$, the total ordinary period contribution is $O(Xy^{-7/15}/\log y)=o(X/\log X)$ from the earlier sieve, even without restricting to prime rows in that part of the count. The floor contribution is $O(\beta X/\log X)$ because $\log Z\asymp\log\log X$. Choosing a sufficiently small absolute $\beta$ leaves the claimed fraction of prime rows. Larger ordinary squares and Wieferich squares beyond $y$ remain open.

The point of the moving-cutoff result is the explicit perfect-power shape of $c_X$, not an optimal cutoff for unrestricted moving shifts. With unrestricted shifts, simple averaging is stronger: fix an odd primorial $B$ through a slowly growing $y$, and average $c=Bd$ over positive odd integers $d\le Y^2$. For each row the primes through $y$ are absent, and each odd $p>y$ excludes at most one residue class of $d\bmod p^2$. The mean loss from all primes through $Y$ is $O(\sum_{p>y}p^{-2}+\pi(Y)/Y^2)=o(1)$. Thus some shift in that range clears all primes through any $Y=\exp(o(X))$ on almost all rows, without the prescribed perfect-power form. Neither moving result gives a fixed translate.

## Smaller moving shifts of the form \(3^j\)

The same endpoint scale can be obtained with a much smaller, pure prime-power shift. Take any \(Z=Z(X)\to\infty\) with \(Z\le(\log X)^{1/40}\). Define the even exponent
\[
 j=\operatorname{lcm}\!\left(2,\ \prod_{3\le q\le Z,\ q\ \mathrm{prime}}q,\
                \{\operatorname{ord}_p(3):5\le p\le Z,\ p\ \mathrm{prime}\}\right),
 \qquad c_X=3^j.
\]
There is an absolute \(b>0\) such that for large \(X\), at least half the primes \(X/2<r\le X\) have no square divisor of \(2^r+c_X\) from a non-common-Wieferich prime \(p\le b r\log Z\). All prime divisibility through \(Z\), including from common Wieferich primes there, is absent. Here “common Wieferich” means Wieferich to both bases 2 and 3.

The construction has \(\log j=O(Z)\): use the bound \(\operatorname{ord}_p(3)\le p-1\) and sum logarithms over the primes through \(Z\). In particular \(\log c_X\le \exp(O(Z))\). Taking \(Z=(\log X)^{1/40}\) gives \(\log c_X=X^{o(1)}\) with cutoff of order \(r\log\log r\); taking \(Z=\kappa\log\log X\) for a sufficiently small fixed \(\kappa>0\) gives \(c_X=X^{o(1)}\) with cutoff of order \(r\log\log\log r\). Compared with the preceding construction the initial range free of all prime divisors is smaller.

Indeed \(p=2,3\) do not divide, and for \(5\le p\le Z\) the congruence forces \(2^r\equiv-1\bmod p\) since \(3^j\equiv1\). As \(r>p\) is prime, raising to \(r\) preserves the order of \(2\bmod p\). The implied order two is impossible for \(p\ne3\). Also each prime divisor of \(j\) is at most \(Z\). If \(p\) is Wieferich to base two but not base three, raising a square congruence \(2^r=-3^j\bmod p^2\) to the power \(p-1\) forces \(p\mid j\). That mixed case is therefore already cleared. Every other non-common-Wieferich prime to be treated is ordinary to base two.

For each odd prime \(q\le Z\), \(q\mid j\) and \(q\nmid r\), so a prime \(p\equiv1\bmod q\) can divide a row only when \(2\) is a \(q\)-th power modulo \(p\). For \(Y=bX\log Z\), the same finite Frobenius–Selberg sieve as above gives \(O(Y/(\log Y\log Z))\) candidate primes through \(Y\). One can also justify the needed uniform prime counts by [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf) exactly as in [the moderate-level sieve for additive packets](plus-three-unoccupied-rank-packets.md#5-a-larger-sieve-level-without-a-giant-compositum), with \(-3\) there replaced by \(2\). The simultaneous bad events for odd squarefree \(d\le Z^2\) have measure \(1/d\); the odd cyclic relative kernel over \(\mathbb Q(\zeta_d)\) has no nontrivial real character, and the same omission of at most one factor from a possible narrow exceptional Dirichlet conductor preserves the order \(\log Z\) of the sieve denominator. This argument is uniform for the stated upper bound on \(Z\).

Finally \(t_p=\operatorname{ord}_p(2)\) gives one residue class modulo \(pt_p\) for each ordinary square condition. For \(Z<p\le X^{1/4}\), that modulus is at most \(X^{1/2}\) and a nonunit class contains no prime \(r>X/2\), since all prime factors of the modulus are at most \(p\). Brun–Titchmarsh bounds the total loss there by
\[
 O\!\left(\frac{X}{\log X}\sum_{p>Z}\frac{1}{(p-1)\varphi(t_p)}\right)=o(X/\log X).
\]
For \(p>X^{1/4}\), use the integer count \(X/(pt_p)+1\) per prime, with the same convergent rank-tail bound cited above giving \(o(X/\log X)\) from the period terms. The \(+1\) terms cost \(O(bX/\log X)\) by the finite Frobenius sieve. A sufficiently small absolute \(b\) proves the result. This is still a moving translate, not a theorem for any one fixed \(3^j\) across all scales.

More generally, for any prescribed bound \(H(X)\to\infty\), one can insist on \(c_X\le H(X)\). Take \(Z=\lfloor\min(\kappa\log\log H(X),(\log X)^{1/40})\rfloor\) for a sufficiently small fixed \(\kappa>0\), using \(\log c_X\le\exp(O(Z))\). This retains an unbounded multiple of \(r\), of order at least \(r\min(\log_3 H(X),\log\log X)\), in the same non-common-Wieferich conclusion. The shift may still change without bound.
