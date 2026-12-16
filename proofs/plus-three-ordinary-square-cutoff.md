# An unconditional ordinary-square cutoff for \(2^n+3\)

*AI-assisted proof note. This is an ordinary-prime cutoff for actual \(2^n+3\), not a squarefreeness result and not a priority claim.*

For \(p\ge5\) put \(d_p=\operatorname{ord}_p(2)\); call \(p\) **ordinary** if \(2^{p-1}\not\equiv1\bmod p^2\). Let \(B_c(X)\) count \(1\le n\le X\) such that no ordinary \(p\le c\,n\log n\) has \(p^2\mid 2^n+3\). Then
\[
 \liminf_{X\to\infty}\frac{B_c(X)}{X}
 \ \ge\ \rho-\frac{879}{920}S\,c,\qquad
 S=\prod_{q\ {\rm prime}}\left(1-\frac{q}{q^3-1}\right),
 \qquad 0.88127<\rho<0.88287 .
\]
In particular the lower density is positive at \(c=1.60\). Moreover, for any \(Y\to\infty\) with \(Y=o(X\log X)\), the fraction of \(n\le X\) avoiding all ordinary square factors with \(p\le Y\) tends to \(\rho\). Neither assertion handles common Wieferich primes or ordinary squares above the specified cutoff.

## Finite congruences and the profinite probability

Define \(\mathcal P\) as the ordinary primes with \(-3\in\langle2\bmod p\rangle\). Exactly at these primes there is a square-hit congruence \(n\equiv a_p\bmod pd_p\). Indeed the first-level hit class is a single residue modulo \(d_p\), and multiplying by \(2^{d_p}\equiv1+kp\bmod p^2\) with \(k\not\equiv0\bmod p\) gives precisely one lift among \(p\) candidates. Let \(\rho_U\) be the exact periodic fraction avoiding the hit classes for \(p\le U\). The decreasing limit \(\rho=\lim_U\rho_U\) is the probability of avoiding them all in the Haar probability space \(\widehat{\mathbb Z}\). In particular,
\[
0\le \rho_U-\rho\le \sum_{p\in\mathcal P,\ p>U}\frac1{pd_p}.
\]

Here is an explicit tail bound. Set \(h_p=|\langle2,-3\rangle\bmod p|\), so \(h_p=d_p\) on all first-level supporting primes. If \(h_p\le T\), comparison of the \((D+1)^2>T\) products \(2^i(-3)^j\), \(D=\lfloor\sqrt T\rfloor\) and \(0\le i,j\le D\), gives a nonzero \((u,v)\) with \(|u|,|v|\le D\) such that \(p\) divides the numerator of \(2^u(-3)^v-1\). Each such numerator has log magnitude at most \(D\log12\), and there are at most \(8D^2\), so \(\sum_{h_p\le T}\log p\le A T^{3/2}\) with \(A=8\log12\). On \(P\le p<2P\) we also have \(\sum\log p\le BP\), \(B=8\log2\), from the elementary binomial coefficient bound for Chebyshev's function. Integrating \(\min(A t^{3/2},BP)t^{-2}\) gives
\[
 \sum_{P\le p<2P}\frac{\log p}{h_p}\le 3A^{2/3}B^{1/3}P^{1/3}.
\]
After dividing by \(P\log P\) and summing dyadically, the tail of \(\sum_{p\in\mathcal P}1/(pd_p)\) is at most \(106/(U^{2/3}\log U)\).

Inclusion–exclusion for \(p\le149\) gives
\[
 \rho_{149}=\frac{25525108615599532319849568296876481866050}
 {28911770822070613504122438805008191845200}.
\]
For \(149<p\le10^6\), there are 43,157 ordinary first-level supporting primes, with \(\sum_{p\in\mathcal P}\lceil10^{12}/(pd_p)\rceil=817973920\) in that range. These exact computations and the tail bound give the stated interval for \(\rho\).

## An upper density for first-level support

We use the algebraic series in [Moree–Stevenhagen, *A two-variable Artin conjecture*, equations (2.2) and Theorem 3](https://arxiv.org/abs/math/9912250). For clarity, **the upper bound here does not assume GRH**. For a prime \(p\nmid 6\) set \(I_a=[\mathbb F_p^\times:\langle a\bmod p\rangle]\), with \(a=2\) or \(-3\). The supporting condition is \(I_2\mid I_{-3}\). Any finite list of necessary conditions
\[
 \ell^k\mid I_2\implies\ell^k\mid I_{-3}
\]
has an unconditional Chebotarev density, computed as Haar probability on the radical Galois group. These finite conditions give decreasing supersets as the list exhausts the prime powers. In the Haar model each index has a finite integer value almost surely: \(\ell\mid I_a\) has probability \(O(\ell^{-2})\), and \(\ell^k\mid I_a\) has probability tending to zero for each fixed \(\ell\). These follow from complete splitting in \(\mathbb Q(\zeta_m,a^{1/m})\) and the usual \(\gg m\varphi(m)\) degree for either fixed base here. The intersection thus has precisely the probability of the formal divisibility condition.

For completeness, decompose this probability by the exact index \(I_2=i\) and \(i\mid I_{-3}\), and expand the first condition by Möbius inversion. The result is the absolutely convergent degree series \(\sum_{i,j\ge1}\mu(j)/[\mathbb Q(\zeta_{ij},2^{1/(ij)},(-3)^{1/i}):\mathbb Q]\) evaluated in the cited paper. Absolute convergence follows from its uniform degree lower bound \(\gg i^2j\varphi(ij)\). The saturation hypothesis holds because the two rational valuations at 2 and 3 give independent integer exponents. The three quadratic discriminants are \(8,-3,-24\); the rational correction is
\[
 1-\frac1{160}+\frac3{10}\!\left(-\frac3{23}\right)
 +\left(-\frac1{160}\right)\!\left(-\frac3{23}\right)=\frac{879}{920}.
\]
By continuity from above for the finite supersets, the limsup relative density of supporting primes is at most this probability \(\delta=(879/920)S\). No assertion of unconditional equality is used. Multiplying the factors with primes \(\le10^4\) gives the rational upper bound \(\delta<0.55030\).

## Transfer to actual rows

For \(U<p\le X\), the number of removed rows is at most \(X\sum_{p>U,\ p\in\mathcal P}1/(pd_p)+\pi(X)\). For \(X<p\le cX\log X\) each eligible prime removes at most one row, because its period \(pd_p\) exceeds \(X\). Their number is at most \((\delta c+o(1))X\) as an upper bound in the limsup sense, by the support bound and the prime number theorem. The rows left after the fixed cutoff \(U\) have density \(\rho_U\). Combining these estimates and taking \(U\to\infty\) proves the lower bound for \(B_c(X)\). At \(c=1.60\) use \(0.88127-1.60(0.55030)>0\). The same argument for \(Y=o(X\log X)\) loses \(o(X)\) above \(X\); the matching upper bound follows from avoiding the fixed list \(p\le U\), then taking \(U\to\infty\).

An actual weighted law follows as well: for uniform \(1\le n\le X\), the random quantity \(\sum_{p\ {\rm ordinary},\,p^2\mid 2^n+3}(\log p)/p\) converges in distribution to the corresponding profinite sum. In fact the expectation contributed by \(p>U\) is \(O(U^{-5/3}+(\log X)/X)\). For \(p\le X^2\), use \(1/(pd_p)+1/X\) and the same dyadic rank bounds; for \(p>X^2\), the weight on each row is at most \(X^{-2}\log(2^n+3)\). Finite cutoffs converge by periodicity, and the uniform expected tail transfers the limit against bounded Lipschitz test functions. The limiting distribution has an atom at zero of mass \(\rho\). **Weak convergence does not give an actual untruncated density at this atom.**

## Reproducible finite calculations

The following Python uses exact integer and rational arithmetic.

~~~python
from fractions import Fraction
from math import gcd, isqrt, lcm

U = 10**6
spf = [0]*(U+1)
for p in range(2, isqrt(U)+1):
    if not spf[p]:
        for j in range(p*p, U+1, p):
            if not spf[j]:
                spf[j] = p
ps = [p for p in range(2, U+1) if not spf[p]]

def order(p):
    d = t = p-1
    while t > 1:
        q = spf[t] or t
        while t % q == 0:
            t //= q
        while d % q == 0 and pow(2, d//q, p) == 1:
            d //= q
    return d

classes, count, units = [], 0, 0
for p in ps[2:]:
    d = order(p)
    if pow(-3, d, p) != 1 or pow(2, p-1, p*p) == 1:
        continue
    if p <= 149:
        a = next(n for n in range(p*d) if pow(2, n, p*p) == p*p-3)
        classes.append((a, p*d))
    else:
        count += 1
        units += (10**12 + p*d - 1)//(p*d)
M = lcm(*(m for a, m in classes))

def overlap(i, a, m):
    z = 0
    for j in range(i, len(classes)):
        b, k = classes[j]
        g = gcd(m, k)
        if (b-a) % g:
            continue
        ml = m*k//g
        t = 0 if k == g else ((b-a)//g * pow(m//g, -1, k//g)) % (k//g)
        z += M//ml - overlap(j+1, (a+m*t) % ml, ml)
    return z

assert M == 28911770822070613504122438805008191845200
assert M-overlap(0, 0, 1) == 25525108615599532319849568296876481866050
assert (count, units) == (43157, 817973920)

upper = Fraction(879, 920)
for p in ps:
    if p > 10**4:
        break
    upper *= Fraction(p**3-1-p, p**3-1)
assert upper < Fraction(55030, 100000)
~~~
