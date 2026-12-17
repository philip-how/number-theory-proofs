# Paired ordinary-square cutoffs for reciprocal dyadic targets

*AI-assisted proof note. These are unconditional cutoffs for actual factors. The pair does not guarantee that the original fixed shift is the surviving member, and it does not exclude common-Wieferich squares.*

Consider \(F(n)=2^n+3\) and \(G(n)=3\cdot2^n+1\). Call \(p\) ordinary if \(2^{p-1}\not\equiv1\bmod p^2\). Then the following lower densities are positive, using natural density for integer exponents and relative density for prime exponents:
\[
\begin{array}{c|c|c}
&\text{at least one member clears ordinary squares through}
 &\text{both members clear ordinary squares through}\\ \hline
n\text{ integer}&3.232\,n\log n&1.43\,n\log n\\
r\text{ prime}&5.68\,r&2.19\,r .
\end{array}
\]
Here clearing through a cutoff means that no ordinary prime up to the cutoff square-divides the member. The gain comes from the two targets being inverses in the same multiplicative group, rather than from two independent support estimates.

## The signed phase and endpoints

Primes 2 and 3 divide neither member. For \(p\ge5\) put \(t=\operatorname{ord}_p(2)\). The congruence for \(G\) is exactly \(2^{-n}=-3\bmod p^2\). Thus ordinary hits for the two members exist at the same primes and lie in opposite classes \(\pm a_p\bmod pt\): an ordinary lift of a first-level target is unique. At first depth the phases are likewise negatives of one another. Whenever \(pt>2X\), a prime cannot hit two members (counting their labels) among all \(1\le n\le X\). For the same label the difference would be a multiple of \(pt\); for opposite labels their sum would be such a multiple.

On integer rows, use the small-prime estimates of the [single fixed-shift proof](plus-three-ordinary-square-cutoff.md). The limiting low-period loss per label through \(p\le X\) is at most \(1-\rho\), with \(\rho>0.88127\). The loss for the reciprocal is identical by negating all residues in a finite CRT screen and taking the same convergence estimate. For \(p>X\) we have \(pt>2X\) for these supporting primes. The refinement in that proof locks out high candidates whose first-level hits fall in any of twenty already-bad low classes. For the reciprocal target those classes and the locking tests are negated together. In particular the set of discarded high primes is unchanged, and a discarded prime has no new incidence for either label. The usable relative upper density is less than \(0.54516\), from
\[
 (879/920-0.008942495235)\,0.57597<0.54516 .
\]
By the prime number theorem the high primes through \(C X\log X\) cost at most \((0.54516 C+o(1))X\) incidences in **total**, not per label.

On prime rows use the [single fixed-shift prime-exponent proof](plus-three-prime-exponent-cutoff.md). Negation preserves the reducedness of every CRT class, hence gives identical low loss. Per label this loss is at most
\[
 \mu=0.215720425965-1/96+0.00017<0.20547376.
\]
The nonunit tame phases can be discarded at negligible cost for both targets: if \(r\mid p-1\) then \(p=kr+1\) and inverting the target does not change the marker \((-3)^k-1\). The two locked high filters for \(17\bmod20\) and \(17\bmod21\) become filters for the negative residues, with unchanged candidate prime sets. Thus the usable relative upper density stays below \(0.27965\). For \(p>2X/\log X\), the lower bound \(t\ge\log_2(p+1)\) implies \(pt>2X\) for large \(X\). Extending the small-endpoint range in the cited proof to \(2X/\log X\) is harmless: its extra one-per-prime term costs \(o(X/\log X)\) and the period tail is unchanged. High primes through \(C X\) therefore cost at most \((0.27965 C+o(1))X/\log X\) incidences in total.

## Overlap of low losses and the numerical margins

Among the actual classes at primes \(p\le149\), the intersection of the original low-bad set with the reciprocal low-bad set has integer density \(>0.01758\) and prime relative density \(>0.024002\). The calculation uses the actual lift modulo \(p^2\); for prime density a nonreduced CRT class has density zero. The exact finite computation is below. This intersection can be subtracted from the low **union** loss when asking for both members to clear.

For at least one member, twice the number of unsuccessful rows is at most the total signed incidence count. The integer margin after division by \(X\) is positive because
\[
 2(0.88127)-3.232(0.54516)>0.
\]
The corresponding prime margin is \(2-2\mu-5.68(0.27965)>0\). For both members, subtract the union of low losses and charge at most one row per high incidence. The two margins are
\[
 2(0.88127)-1+0.01758-1.43(0.54516)>0,\qquad
 1-2\mu+0.024002-2.19(0.27965)>0.
\]
These arguments give a positive fraction in \([1,X]\) at the common upper cutoff in terms of \(X\). Replacing \(X\) in the cutoff by each row's own exponent only weakens the condition, proving the listed lower densities.

~~~python
from fractions import Fraction
from math import gcd, lcm, isqrt
P = [p for p in range(2,150) if all(p%d for d in range(2,isqrt(p)+1))]
classes = []
for p in P:
    if p < 5:
        continue
    x, a, t = 2, 0, 1
    while x != 1:
        if x == p*p-3:
            a = t
        t += 1
        x = 2*x % (p*p)
    if a and t % p == 0:
        classes.append((a,t))

def phi(n):
    out = n
    for p in P:
        if n%p == 0:
            out = out//p*(p-1)
    return out

M = lcm(*(m for a,m in classes))
D = phi(M)
def union(C):
    Z, U = 0, 0
    def rec(i,a,m,sgn):
        nonlocal Z,U
        for j in range(i,len(C)):
            b,n = C[j]
            g = gcd(m,n)
            if (b-a)%g:
                continue
            t = n//g
            v = ((b-a)//g*pow(m//g,-1,t)) % t if t>1 else 0
            b0, n0 = (a+m*v)%(m*t), m*t
            Z += sgn*(M//n0)
            if gcd(b0,n0)==1:
                U += sgn*(D//phi(n0))
            rec(j+1,b0,n0,-sgn)
    rec(0,0,1,1)
    return Z,U

A,B = union(classes)
C,E = union(classes+[(-a%m,m) for a,m in classes])
assert 2*A-C == 508333040646303124907189371593574892140
assert 2*B-E == 89225250950935863908698878760550400000
assert Fraction(2*A-C,M) > Fraction(1758,100000)
assert Fraction(2*B-E,D) > Fraction(24002,1000000)
~~~
