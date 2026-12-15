# Higher Kummer tests for ordinary square divisors of \(2^n+3\)

Call $p$ ordinary if $2^{p-1}\not\equiv1\bmod p^2$. The [ordinary-sieve proof](ordinary-square-sieve-prime-exponents.md) can be sharpened as follows:

- More than **0.32% of odd exponent rows**, in lower relative density, have no ordinary square witness $p\le(6/5)n\log n$. More than **0.20%** also exclude every ordinary witness anywhere with $\operatorname{ord}_p(2)\le(n\log n)^{2/3}/200$.
- More than **0.66% of prime exponent rows**, in lower relative density, have no ordinary square witness $p\le(14/5)n$.

The proof does not exclude unrestricted high-order or Wieferich squares.

## Finite power-residue tests

If a prime hits an odd row, the $2$-primary parts of the orders of $2$ and $-3$ must agree, and at each odd prime $\ell$ the order of $-3$ cannot have a larger $\ell$-part. For a prime exponent the latter parts must also agree, except for order drops controlled below. Write $u=1$ for odd rows and $u=2$ for prime rows.

For each odd $\ell\le199$, compare valuations of the two discrete logarithms with depth $\min(v_\ell(p-1),3)$. At depth $v$ their independent distributions assign mass $(1-1/\ell)\ell^{-j}$ to $0\le j<v$ and mass $\ell^{-v}$ to $j=v$. A one-sided mismatch therefore has probability $(1-\ell^{-2v})/(\ell+1)$. Averaging over primes, its total mass is
$$
 F_\ell=\frac{\sum_{\nu=1}^2\ell^{-\nu}(1-\ell^{-2\nu})+
         (1-\ell^{-6})/(\ell^2(\ell-1))}{\ell+1}.
$$
At $3$, the deduction conditional on $p\equiv1\bmod3$ is $2uF_3$; for $\ell\ge5$ each factor is $1-uF_\ell$.

At $2$, the matching quadratic test gives classes $1,5,7,11\bmod24$. In classes $5,11$ both characters are negative and both orders have maximal $2$-part. In class $7$ both are positive and both orders are odd. In class $1$, both are positive and one compares the logarithms of the square roots to depth $v=\min(v_2(p-1),6)-1$. Their match probability is $1/3+(2/3)4^{-v}$. Weight it by $2^{2-a}$ at $a=v_2(p-1)=3,4,5$ and $1/8$ at $a\ge6$, conditional on class $1$, and call the result $R$. The total candidate density before the next deductions is
$$
 \left(\frac14+\frac{1+R}{8}(1-2uF_3)\right)
 \prod_{5\le\ell\le199}(1-uF_\ell),
$$
with products over primes.

For these densities, take a cyclotomic base field containing $\mu_{2^7}$ and $\mu_{\ell^3}$ for every odd $\ell$ used. At odd $\ell$ the classes of $2,-3$ are independent modulo $\ell$-th powers: over $\mathbb Q(\zeta_\ell)$ their valuations at the primes over $2$ and $3$ detect any nontrivial exponent vector. An $\ell$-th root of a detectable rational number generates a nongalois degree-$\ell$ extension of $\mathbb Q$, so cannot enter an abelian cyclotomic field. Independence at the higher depths follows by repeated reduction modulo $\ell$ and using the available roots of unity. At $2$ apply this reasoning to the square roots: the valuation of $\sqrt{-3}$ at a prime over $3$ is odd in this base (with conductor at $3$ equal to $27$), and a fourth root of $2$ cannot enter an abelian extension. This proves independence of the two square classes and then of their lifts through depth five. The Kummer extensions over the common base are independent by their coprime degrees. In each cyclotomic Frobenius fibre the relevant active lower-level coordinates are uniform, so the finite densities follow from Chebotarev.

## Removing already excluded phases

Two disjoint candidate cells can add no surviving row.

- If $p\equiv5\bmod24$, $p\equiv1\bmod5$, $2$ is not a fifth power, and $(-3)/2^{17}$ is a twentieth power, then any hit has $n\equiv17\bmod20$. But $5^2\mid2^{17}+3$ and $\operatorname{ord}_{25}(2)=20$. The conditional quartic matching has cost $1/2$, because the two odd logarithms have independent lifts modulo four; the condition at five costs $4/25$ given $p\equiv1\bmod5$. Both local orders are maximal at those two primes. Including the class densities, the deduction is $(1/400)\prod_{\ell\ne5}(1-uF_\ell)$.
- If $p\equiv7\bmod24$, $p\equiv1\bmod7$, $2$ is neither a cubic nor a seventh power, and $(-3)/2^{17}$ is a twenty-first power, any hit has $n\equiv17\bmod21$. Again $7^2\mid2^{17}+3$ with period $21$. The cubic cost is $2/9$; the septic cost including $p\equiv1\bmod7$ is $1/49$. The deduction is $(1/8)(2/9)(1/49)\prod_{\ell\ne7}(1-uF_\ell)$.

This leaves density less than $0.344189$ for odd rows and $0.280633$ for prime rows.

For odd rows the earlier ambient survival lower bound improves by the pair sum minus the triple sum of the hit classes of the first 25 eligible primes. The gain exceeds $0.00611760$, giving ambient survival above $0.82934$ using the earlier tail. For $n\le X$ the large-prime floor loss through $(6/5)X\log X$, relative to the odd rows, is at most $(12/5)(0.344189)+o(1)$. The existing rank-two tail in the linked proof costs at most another $0.00128$ of the odd rows.

For prime rows use $n>\tau X$ for an arbitrarily small fixed $\tau>0$ and $p\le(14/5)X$. A drop in order requires $t=\operatorname{ord}_p(2)=ns$, forcing $p\mid(-3)^s-1$ with $s$ bounded in terms of $\tau$. This cannot happen for large $n$. The earlier ambient survival exceeds $0.79239$; the floor losses cost at most $(14/5)(0.280633)+o(1)$ relative to $\pi(X)$. Take $\tau$ sufficiently small. All weighted period terms are as in the linked proof.

## Exact arithmetic certificate

~~~python
from fractions import Fraction as Q
from itertools import combinations
from math import gcd, isqrt, lcm

def prime(p):
    return all(p % d for d in range(2, isqrt(p) + 1))

ells = [p for p in range(5, 200) if prime(p)]
def F(l):
    return (sum(Q(1, l**v)*(1-Q(1, l**(2*v))) for v in (1, 2))
            + Q(1, l*l*(l-1))*(1-Q(1, l**6))) / (l+1)
def two(a):
    return Q(1, 3) + Q(2, 3*4**(a-1))
R = sum(Q(1, 2**(a-2))*two(a) for a in (3, 4, 5)) + two(6)/8
def prod(u, omit=0):
    z = Q(1)
    for l in ells:
        if l != omit:
            z *= 1-u*F(l)
    return z
def mass(u):
    base = Q(1, 4) + (1+R)/8*(1-2*u*F(3))
    return base*prod(u)-Q(1, 400)*prod(u,5)-Q(1,8)*Q(2,9)*Q(1,49)*prod(u,7)
assert mass(1) < Q(344189, 10**6)
assert mass(2) < Q(280633, 10**6)

classes = []
for p in range(5, 368):
    if not prime(p):
        continue
    z, res = 1, None
    for period in range(1, p*(p-1)+1):
        z = 2*z % (p*p)
        if z == p*p-3:
            res = period
        if z == 1:
            if res is not None and (period % 2 or res % 2):
                assert period % p == 0
                res += period*(res % 2 == 0)
                d = period//gcd(period,2)
                classes.append(((res-1)//2 % d,d))
            break
assert len(classes) == 25

def intersection(cs):
    if any((a-b) % gcd(m,n) for (a,m),(b,n) in combinations(cs,2)):
        return Q(0)
    return Q(1,lcm(*(m for a,m in cs)))
gain = sum(map(intersection, combinations(classes,2))) - sum(map(intersection, combinations(classes,3)))
assert gain > Q(611760, 10**8)
ambient = 1-Q(172176976482,10**12)-Q(46,10000)+gain
assert ambient > Q(82934,10**5)
assert ambient-Q(12,5)*mass(1) > Q(328,100000)
assert ambient-Q(12,5)*mass(1)-Q(128,100000) > Q(2,1000)
assert Q(79239,10**5)-Q(14,5)*mass(2) > Q(66,10000)
~~~

## Even and unrestricted rows, and stronger numerical bounds

The same calculation gives the following strengthened results for the original shift $c=3$:
- With odd exponents, cutoff **$1.21n\log n$** leaves more than $0.24\%$ relative lower density, or more than $0.11\%$ if the earlier low-order exclusion is also imposed everywhere.
- With even exponents, cutoff **$1.57n\log n$** leaves more than $0.48\%$ relative lower density.
- With unrestricted integer exponents, cutoff **$1.615n\log n$** leaves more than $0.017\%$ lower density; at **$1.61n\log n$** the lower density exceeds $0.29\%$ without the extra order condition and $0.22\%$ with it.
- With prime exponents, cutoff **$2.83n$** leaves more than $0.15\%$ relative lower density.

### Improving the aggregate period loss

In a dyadic block $L\le p<2L$, $L\ge2^{21}$, let $N_L(U)$ count eligible primes of order $t=\operatorname{ord}_p(2)\le U$. The rank-two product of [the original sieve](ordinary-square-sieve-prime-exponents.md#7-an-order-restriction-across-the-whole-ordinary-tail) is available because both $2,-3$ lie in the subgroup of size $t$. Here $t>21$. Put $h=\lceil\sqrt U\rceil$. Summing logarithms of the differences over one representative per opposite pair in the box gives the upper bound
$$
 \tfrac12(2h+1)h(h+1)\log6+2h(h+1)\log2<5 U^{3/2}\qquad(U\ge21).
$$
Combining with the earlier prime-counting bound gives $N_L(U)\le\min(5U^{3/2},2.51012L)/\log L$. Integrating $aN_L(U)U^{-a-1}$ through the point where these two bounds meet, then multiplying by $2/L$ at $a=1$ or $2.5/(L-1)$ at $a=7/8$, gives block weights at most $23.844 L^{-2/3}/\log L$ for the parity classes and $22.513 L^{-7/12}/\log L$ for prime rows. Summing the dyadic geometric majorants gives total tails $<0.000271$ and $<0.000956$ respectively.

For even rows the finite sum through $2^{21}$ is less than $0.070266089$: take all $p$ for which $(-3)^t=1\bmod p$ and, when $t$ is even, $(-3)^{t/2}=1\bmod p$. Weight by $1/(pt)$ for odd $t$ and $2/(pt)$ for even $t$. It is harmless here to include Wieferich primes artificially in the upper sum. The upward-rounded exact sum is $70266088532/10^{12}$ from 45,680 primes. Bonferroni pair-minus-triple correction for the first 30 actual even hit classes, through 607, exceeds $0.00050424$. For prime rows, use the first 25 actual unit classes through 439, with each compatible intersection measured by the inverse totient of its period; their net correction exceeds $0.01101654$. This replaces the isolated $5,7$ overlap in the old prime-row ambient count. The resulting ambient lower bounds are $0.8336696$ for odd rows, $0.92996714$ for even rows, and $0.7943402$ for prime rows.

### Further phase deductions

Use the notation $R$ and $u$ from above. In class $p\equiv1\bmod24$ let $a=\min(v_2(p-1),6)$ and require the square-root logs to have a common valuation $j\le a-3$ and equal odd normalized bits modulo four. This gives $4\mid t$ and forces $n\equiv1\bmod4$. The probability is $\frac12\sum_{j=0}^{a-3}4^{-j-1}$, whose average using the same weights as for $R$ is $S=0.142822265625$. Combining with the earlier fifth-power phase test produces an additional $5^2$ cell of mass
$$
 \frac S8(1-2uF_3)\frac1{25}\prod_{\ell\ne5}(1-uF_\ell).
$$
A $7^2$ phase cell can also be added in class $1$ with $p\not\equiv1\bmod5$ to avoid overlap, giving mass
$$
 \frac R8\frac29\frac1{49}\frac34\prod_{\ell\ne5,7}(1-uF_\ell).
$$
Another cell, on odd integer rows only, is $p\equiv11\bmod24$, $p\equiv1\bmod55$, with $2$ neither a fifth nor an eleventh power and $(-3)/2^{33}$ a $55$-th power. This forces $n\equiv33\bmod110$, hence a row already excluded by $11^2$. Its mass is $\frac1{8\cdot25\cdot121}\prod_{\ell\ne5,11}(1-F_\ell)$. This cell fails the equal-order test at $11$ and is not deducted for prime rows. Together with the original two cells the eligible densities are less than $0.34347905$ and $0.28014187$ for odd and prime rows.

For even-only rows the eligible classes modulo 24 are $1,7,13,19$. In class $1$ the two truncated square-root log valuations $U,V$ are allowed if $V>U$ or both have maximal truncated value; this has probability $R$ as before. The other classes need no further dyadic test and all four classes require the active cubic condition. Thus the density is bounded by $((3+R)/8)(1-2F_3)\prod_{\ell\ge5}(1-F_\ell)<0.294469$.

For the unrestricted case, count primes of odd order only once, rather than adding separate parity floor losses. Now the classes are $1,5,7,11,13,19$; in class $1$ the one-way dyadic probability is $J=(1+R)/2$. The initial candidate density is $[1/4+(3+J)(1-2F_3)/8]\prod_{\ell\ge5}(1-F_\ell)$. Subtract the two $5^2$ cells and the $11^2$ cell as before. The main $7^2$ cell now covers classes $7,13,19$, and in the additional class-$1$ cell use $J$ instead of $R$. This gives candidate density less than $0.54590850$.

Subtract the floor terms using these bounds from the ambient proportions above. For the unrestricted rows average the odd and even ambient bounds. For the prime rows the arbitrarily small discarded initial fraction can be sent to zero, as above. The prior low-order tail costs less than $0.00128$ relative to only odd rows, or less than $0.00064$ relative to all rows. These calculations give the quoted cutoffs. Common-Wieferich and unrestricted higher-square witnesses remain uncontrolled.
