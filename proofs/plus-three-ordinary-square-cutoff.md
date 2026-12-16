# An unconditional ordinary-square cutoff for \(2^n+3\)

*AI-assisted proof note. This is an ordinary-prime cutoff for actual \(2^n+3\), not a squarefreeness result and not a priority claim.*

For \(p\ge5\) put \(d_p=\operatorname{ord}_p(2)\); call \(p\) **ordinary** if \(2^{p-1}\not\equiv1\bmod p^2\). Let \(B_c(X)\) count \(1\le n\le X\) such that no ordinary \(p\le c\,n\log n\) has \(p^2\mid 2^n+3\). Then
\[
 \liminf_{X\to\infty}\frac{B_c(X)}{X}
 \ \ge\ \rho-\frac{879}{920}S\,c,\qquad
 S=\prod_{q\ {\rm prime}}\left(1-\frac{q}{q^3-1}\right),
 \qquad 0.88127<\rho<0.88287 .
\]
In particular the lower density is positive at \(c=1.60\); the CRT refinement below improves this to \(c=1.616\). Moreover, for any \(Y\to\infty\) with \(Y=o(X\log X)\), the fraction of \(n\le X\) avoiding all ordinary square factors with \(p\le Y\) tends to \(\rho\). Neither assertion handles common Wieferich primes or ordinary squares above the specified cutoff.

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

## Refinement from the first twenty forbidden classes

The same proof gives positive lower density at **\(c=1.616\)**. The saving comes from large primes whose first-level hit class is entirely contained in one of the 20 forbidden progressions computed above. It is a saving on the endpoint count, not control above the endpoint.

For a congruence \(n\equiv s\bmod m\), a supporting prime with \(m\mid d_p\) and first-level discrete logarithm congruent to \(s\bmod m\) cannot cause a hit on a surviving row. For any finite collection of such congruences their simultaneous implication is impossible if the residues are CRT-incompatible, or is the single condition \(L\mid d_p,\ \log_2(-3)\equiv t\bmod L\) for their CRT combination \(t\bmod L\). These conditions make sense in the formal Galois model as well. Each is the union of finite Frobenius conditions by enumerating the valuations of \(p-1\) at primes dividing \(L\). Thus an unconditional upper density for usable primes is the formal supporting mass minus the formal union mass: approximate support by its decreasing finite supersets, and removals by their increasing finite subsets. No assertion about the actual lower density of any infinite Frobenius filter is needed.

Here is the probability calculation for a combined pair \(t\bmod L\). Write \(j=v_q(p-1)\), and let \(x,y\) be the local logs of \(2,-3\bmod q^j\). Conditional on the cyclotomic coordinate, they are uniform and independent except for their parities at 2, which are prescribed by the quadratic characters of 2 and \(-3\). One way to see the independence is to work over the full cyclotomic field \(\mathbb Q(\mu_\infty)\). A rational \(2^u(-3)^v\) can have an \(n\)-th root in that field only if \(n/\gcd(n,u,v)\le2\). Indeed after multiplication by a root of unity its positive real root has degree \(n/\gcd(n,u,v)\): the denominators of its two rational valuations at 2 and 3 each divide the local degrees (all conjugates have the same valuation at the corresponding prime), so their least common multiple divides the total degree. If its degree exceeds 2 it has a nonreal conjugate and cannot generate a real subfield of an abelian extension. Square roots already lie in the cyclotomic field. Kummer theory now gives the full product of choices with the stated two parity restrictions. The log description follows by applying Frobenius to \(q^j\)-th roots: the ratios are the reductions of \(2^{(p-1)/q^j}\) and \((-3)^{(p-1)/q^j}\), and a simultaneous choice of log generator does not change \(y\equiv tx\).

At odd \(q\) with \(k=v_q(L)>0\), write \(h=v_q(x)\) capped at \(j\). We require \(j\ge h+k\) and \(y\equiv tx\bmod q^{h+k}\). Summing the conditional probability \((1-1/q)q^{-h}q^{-h-k}\) with the cyclotomic weight \(q^{-j}\) for \(j\ge h+k\) gives the factor
\[
 D_q(k)=\frac{q^{3-2k}}{q^3-1}.
\]
At other odd primes the ordinary supporting factor is \(s_q=1-q/(q^3-1)\), except that \(q=3\) must be fused with 2 as explained below.

Write \(Q_0,Q_1\) for the 2-adic conditional masses when \(y\) is even or odd. For \(k=v_2(L)=0\), summing the support condition gives \(Q_0=103/112,\ Q_1=1/2\). For \(k>0\), the part with \(x\) odd has mass \(w=1/2\) if \(k=1\), \(w=1/8\) if \(k=2\), and zero otherwise; it contributes exactly when \(y\) matches the parity of \(t\). This follows because \(x\) is odd on half the \(j=1\) classes, all the \(j=2\) classes, and none of the \(j\ge3\) classes. The part \(h\ge1\) is possible only if \(y\) is even. For \(k>0\) its mass is
\[
 \sum_{h\ge1}2^{1-k-2h}\sum_{j\ge\max(3,h+k)}2^{-j}
 =\begin{cases}9/112&k=1,\\2^{2-2k}/7&k\ge2.\end{cases}
\]
For \(k=0\) the preceding ordinary value \(Q_0\) includes mass \(1/2\) from \(x\) odd, \(1/4\) from \(j=1,x\) even, and from \(j\ge3\) the mass \(\sum_{j\ge3}2^{-j}(2/3+4^{1-j}/3)\). When \(y\) is odd only the odd-\(x\) mass is possible for support. Finally \(y\) is even exactly when \(p\equiv1\bmod3\). The combined factor at 2 and 3 is therefore \(\frac12Q_1+\frac5{13}Q_0\) if \(3\nmid L\), since \(1/2\) is the \(v_3(p-1)=0\) part of the 3-adic mass \(23/26\). If \(3\mid L\) it is \(D_3(v_3(L))Q_0\).

These factors also independently give the full supporting mass \(\delta\) by taking \(L=1\). For the 20 forbidden classes the formal union mass is \(S\,w_*\) with \(w_*>0.008942495235\), certified below by exact inclusion–exclusion (529 CRT-compatible nonempty subsets). Consequently the usable-prime upper density is at most \((879/920-w_*)S\). The already verified finite Euler product gives \(S<0.57597\), and
\[
 1.616(879/920-0.008942495235)0.57597<0.88127.
\]
The endpoint argument then proves the refinement.

~~~python
def deletion_ratio(L, t):
    e = {}
    a = L
    for q in ps:
        if q*q > a:
            break
        while a % q == 0:
            e[q] = e.get(q, 0)+1
            a //= q
    if a > 1:
        e[a] = 1
    def gate(q, k):
        return Fraction(q, (q**3-1)*q**(2*k-2))
    k = e.pop(2, 0)
    j = e.pop(3, 0)
    if k == 0:
        Q0, Q1 = Fraction(103,112), Fraction(1,2)
    else:
        w = {1:Fraction(1,2), 2:Fraction(1,8)}.get(k, Fraction(0))
        z = Fraction(9,112) if k == 1 else Fraction(1,7 * 2**(2*k-2))
        Q0, Q1 = z+(w if t%2 == 0 else Fraction(0)), w if t%2 == 1 else Fraction(0)
    result = (gate(3,j)*Q0 if j else Q1/2+Fraction(5,13)*Q0)*Fraction(7*26,5*23)
    for q, k in e.items():
        result *= gate(q,k)*Fraction(q**3-1,q**3-q-1)
    return result

def removed(i, a, m):
    z = Fraction()
    for j in range(i, len(classes)):
        b, k = classes[j]
        g = gcd(m, k)
        if (b-a) % g:
            continue
        L = m*k//g
        u = 0 if k == g else ((b-a)//g * pow(m//g, -1, k//g)) % (k//g)
        t = (a+m*u) % L
        z += deletion_ratio(L,t) - removed(j+1,t,L)
    return z
assert (removed(0,0,1)*10**12).__floor__() == 8942495235
assert upper*Fraction(920,879) < Fraction(57597,100000)
~~~

## Prime exponents: ordinary cutoff \(2.841r\)

A positive lower relative density of prime exponents \(r\) have no ordinary square divisor \(p^2\mid 2^r+3\) with \(p\le2.841r\). Here the gain comes from using equal multiplicative orders rather than first-level support alone.

For \(r\in[X/\log^2X,X]\), an actual hit with \(p\le cX\) has \(\operatorname{ord}_p(-3)=d_p/\gcd(d_p,r)\). If \(r\mid d_p\), then \(p>r\), and \(p\) divides the nonzero product of \((-3)^e-1\) over \(1\le e\le c\log^2X\). Its log magnitude is \(O(\log^4X)\), and each such ordinary \(p\) has square depth period \(pd_p>X\), so the affected rows are negligible relative to \(\pi(X)\). Discarding primes \(r<X/\log^2X\) is also negligible. In the remaining case both orders are equal.

The relative density of prime exponents surviving the 20 congruences through 149 is
\[
 \rho'_{149}=\frac{2959108617541589637278206761596878848000}
 {3717370291813959579984701486530560000000}.
\]
One obtains this by the same CRT inclusion–exclusion, omitting intersections whose combined residue is nonunit; each other combined progression has prime density \(1/\varphi(M')\) at modulus \(M'\). There are 295 nonempty compatible unit intersections. For \(149<p\le30{,}000{,}000\) count only ordinary primes of equal order. There are 525,628, and the sum of the upward-rounded weights \(\lceil10^{12}/\varphi(pd_p)\rceil/10^{12}\) is \(0.000818563797\). To reproduce this with the earlier finite calculation, increase the sieve limit, and after computing \(d_p\), additionally require \((-3)^{d_p/q}\not\equiv1\bmod p\) for every prime divisor \(q\mid d_p\); compute \(\varphi(pd_p)=(p-1)d_p\prod_{q\mid d_p}(1-1/q)\) by integer arithmetic. In the CRT recursion, start from \(\varphi(M)\) instead of \(M\), replace \(M/M'\) with \(\varphi(M)/\varphi(M')\), and skip if \(\gcd(t,M')>1\).

For \(p>U=30{,}000{,}000\), the remainder of the reciprocal sum is \(<0.000564\). Put \(C_0=3(8\log12)^{2/3}(8\log2)^{1/3}\), \(\lambda=2^{-2/3}\). The rank bound above and the [Rosser–Schoenfeld totient estimate](https://doi.org/10.1215/ijm/1255631807) in the relaxed form \(d/\varphi(d)\le3+2\log\log(2P)\) for \(d\le2P\), \(P\ge U\), give the upper bound
\[
 \frac{(1+1/(U-1))C_0}{U^{2/3}\log U}
 \left(\frac{3+2\log\log(2U)}{1-\lambda}
       +\frac{2\log 2}{\log(2U)}\frac{\lambda}{(1-\lambda)^2}\right)
 <0.000564 .
\]
This uses \(\log\log(2^{j+1}U)\le\log\log(2U)+j\log2/\log(2U)\). Thus the limiting finite-period survival among prime exponents under the equal-order restrictions exceeds \(0.7946394\), even if every original small class is retained for \(p\le149\).

In the formal Galois model of the preceding section, the equal-order support mass is \(T=(71/208)\prod_{q\ge5}(1-2q/(q^3-1))\). For odd \(q\) the equality factor is by symmetry \(2s_q-1\); at 3 the factor is \(7/13\) conditional on \(p\equiv1\bmod3\), and one otherwise. At 2 the equality factor is \(1/2\) when the log of \(-3\) is odd, and \(19/56\) when it is even: the latter comprises \(1/4\) from \(v_2(p-1)=1\) and \(1/12+1/168\) from summing instances with \(v_2(p-1)\ge3\). Thus the coupled factor is \(1/4+(7/26)(19/56)\). For \(q\) dividing a forbidden period \(L\) with unit residue \(t\), the local formula from the preceding section enforces equality automatically there; use equality factors at all other primes. Just the forbidden periods 20 and 21 with \(t=17\) give relative deletions \(75/8094\) and \(399/163016\) from \(T\). Their relative overlap is
\[
  \frac{(1/28)(3/26)}{71/208}\,\frac5{114}\,\frac7{328}<0.000011301.
\]
These follow by using the \(Q_0,Q_1,D_q\) factors above at the constrained primes. The prime product for \(T\) through \(10^5\) is \(<0.282951935684\). Consequently the eligible equal-order prime set has upper relative density \(<0.279642\), again via finite necessary Chebotarev conditions and not an assertion of unconditional density equality.

Finally, beyond a fixed cutoff \(U_0\) and up to \(X^\gamma\), \(0<\gamma<1/2\), Brun–Titchmarsh bounds the prime row loss relative to \(\pi(X)\) by \(O_\gamma(\sum_{p>U_0}1/\varphi(pd_p))\) over eligible equal-order ordinary primes. Nonunit classes can be counted by one each, hence \(o(\pi(X))\) in this range. Above \(X^\gamma\) use the integer count \(X/(pd_p)+1\). Its main term summed over primes is \(o(\pi(X))\) by the rank bound, and its endpoints cost at most \((0.279642+o(1))c\pi(X)\) in the upper limsup. Taking \(U_0\to\infty\) proves the claim, since \(0.7946394-2.841(0.279642)>0\). This remains a cutoff for ordinary squares, not a theorem about whole-term squarefreeness.

## A conditional extension using only the wild residue

For an ordinary prime $p\ge5$, put $q_p(u)=(u^{p-1}-1)/p\bmod p$ and let
$$
 t_p\in\{0,\ldots,p-1\},\qquad
 t_p=q_p(-3)/q_p(2)\bmod p .
$$
Any actual square hit $p^2\mid 2^n+3$ satisfies $n\equiv t_p\bmod p$, by taking the $(p-1)$-st power modulo $p^2$. If $p>X$ and $1\le n\le X$, then $n=t_p$. This necessary condition does not use the tame discrete logarithm at all. For completeness, if $d_p=\operatorname{ord}_p(2)$, $I_p=(p-1)/d_p$ and $\ell_p$ is the least tame logarithm of $-3$ to base 2 when it exists, the canonical square phase divided by its period is
$$
  \left\{\ell_p/d_p-I_p t_p/p\right\};
$$
the numerator $p\ell_p-(p-1)t_p$ has residues $\ell_p\bmod d_p$ and $t_p\bmod p$. A bound for the wild coordinate alone suffices for the following extensions; there is no assumption of independence between the two coordinates.

The elementary upper bound $\sum_{p\ge5}1/(p\,d_p)<0.182$ is enough for the low-prime contribution. One reproducible way to get it is to sum through 1000 by modular doubling: upward rounding the 166 terms on denominator $10^9$ gives numerator $150053374$. For $P<p\le2P$, the number with $d_p\le t$ is at most the smaller of $(\log 2)t(t+1)/(2\log P)$ (use the product of $2^j-1$ for $j\le t$) and $2.512P/\log P$ ([Rosser–Schoenfeld](https://doi.org/10.1215/ijm/1255631807)). Integrate this minimum against $dt/(Pt^2)$, splitting at $3\sqrt P$: for $P\ge1000$ the bound is $1.916/(\sqrt P\log P)$. The tail over dyads is less than $0.030$. In particular the ordinary primes up to $X\sqrt{\log X}$ remove at most $(0.182+o(1))X$ rows, using one congruence modulo $p d_p$ at each supported prime and $\pi(X\sqrt{\log X})=o(X)$.

Suppose the prime-counting distributions of $t_p/p$ have **no atom at zero** in this one-sided sense:
$$
 \lim_{u\downarrow0}\limsup_{V\to\infty}
 \frac{\#\{p\le V:\ p\text{ ordinary},\ t_p/p\le u\}}{\pi(V)}=0 .
$$
Let $\varepsilon_X$ be the supremum of that fraction over $V\ge X$ with $u=(\log X)^{-1/2}$. Then $\varepsilon_X\to0$. Choose $g(X)\to\infty$, $g(X)\le\log X$, with $\varepsilon_X g(X)\to0$. For the remaining $p>X\sqrt{\log X}$, any early hit $n\le X$ forces $t_p/p\le u$, and each prime removes at most one row. There are $o(X)$ such primes up to $Y=X\log X\,g(X)$. Thus this qualitative hypothesis alone gives at least $(0.818-o(1))X$ ordinary-square-free rows through a cutoff exceeding every fixed multiple of $X\log X$.

With the stronger uniform discrepancy hypothesis
$$
 \#\{p\le V:\ p\text{ ordinary},\ t_p/p\le u\}
 =u\,\#\{p\le V:\ p\text{ ordinary}\}+O(V^{1-\delta})
 \quad(0\le u\le1,\ 0<\delta<1),
$$
one can instead take $Y=X^{1+\eta}$ whenever $\eta<\delta/(1-\delta)$, and obtains a lower surviving proportion $0.818-\log(1+\eta)$ when this is positive. Partition $(X,Y]$ into intervals with multiplicative ratio $1+\kappa$. In a block starting at $P$ use $u=X/P$ and subtract the two distribution counts; replacing the ordinary prime count by all primes costs only an upper bound. The sum of the main terms is at most $(1+\kappa)X\sum_{X<p\le Y}1/p$, while the geometric sum of errors is $O_\kappa(Y^{1-\delta})=o(X)$. Mertens' prime reciprocal estimate and then $\kappa\downarrow0$ give the stated bound. A fixed dyadic-interval version of the same uniform discrepancy implies the displayed cumulative version by summation.

These hypotheses concern a **ratio in $\mathbb F_p$**, followed by its least real representative. Real equidistribution statements for the separate normalized Fermat quotients do not imply them. Neither hypothesis is established here, and the common-Wieferich and larger-square tails would still need separate control.

## A weaker joint-corner condition, with its quantitative endpoint

Let \(N(V,u)\) count primes \(p\le V\) that are ordinary, admit a tame logarithm \(\ell_p\in[0,d_p)\) for \(-3\), and satisfy
\[
 0<t_p/p\le u,\qquad 0<\ell_p/p\le u .
\]
For an actual early hit \(1\le n\le X<p\), we have \(t_p=n\) and \(0<\ell_p\le n\), regardless of the size of the tame order \(d_p\). Thus both coordinates are small. The normalization by \(p\), instead of by \(d_p\), requires no assertion about the distribution of residual indices. It also discards exact wild zero, which cannot yield a positive early exponent.

If
\[
 \lim_{u\downarrow0}\limsup_{V\to\infty} N(V,u)/\pi(V)=0,
\]
then for some \(g(X)\to\infty\) the density of rows \(1\le n\le X\) free of ordinary square divisors through \(X\log X\,g(X)\) tends to the full periodic density \(\rho\) of this note, so in particular exceeds \(0.88127-o(1)\). Indeed the cutoff \(Z=X\sqrt{\log X}\) already has survival tending to \(\rho\) by the unconditional small-cutoff theorem. For remaining witnesses \(p>Z\), both normalized coordinates are at most \(1/\sqrt{\log X}\). The supremum over \(V\ge Z\) of their fraction tends to zero by the assumption; choose \(g\le\log X\) small enough that its product with this supremum tends to zero. Each such prime can cost only one row. Conversely, the survival fraction cannot exceed the limiting finite sieve upper bounds. A version along a subsequence also holds: if for arbitrarily small \(u\) the fractions have arbitrarily small liminf, take sufficiently large corresponding \(V\) and choose \(X=V/(g\log V)\) with \(g\to\infty\) slowly enough to satisfy both conditions. The same argument then gives survival tending to \(\rho\) on those scales.

For a quantitative conditional refinement, suppose uniformly on dyadic bands \(P<p\le2P\) that the joint-corner count is
\[
 \ll u^\gamma P/\log P + P^{1-\delta}
 \qquad(0<u\le1)
\]
for some fixed \(\gamma>1\), \(0<\delta<1\). Then one can replace the cutoff by \(X^{1+\eta}\) for every \(\eta<\delta/(1-\delta)\), with the **same** limiting survival \(\rho\). Use \(u=X/P\) on each band beyond \(Z\). The first contributions sum to \(O(X^\gamma Z^{1-\gamma}/\log Z)=o(X)\), by geometric decay, and the errors are \(O(X^{(1+\eta)(1-\delta)})=o(X)\). This avoids the loss of a harmonic-prime band sum in the marginal discrepancy estimate. Neither joint-corner hypothesis is known, and even the polynomial cutoff would leave larger ordinary squares and the common-Wieferich witnesses.

In particular, equidistribution of real normalized Fermat quotients separately, or tame order distributions modulo fixed integers, says nothing by itself about this corner of the **least real residues** of a tame logarithm and a modular ratio.
