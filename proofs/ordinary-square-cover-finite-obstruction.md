# A finite obstruction test for ordinary prime squares

*AI-assisted research note. The integer result is a growing prime cutoff, not squarefree infinitude for a fixed shift.*

Fix a finite menu \(A_i^n+c_i\), \(i=1,\ldots,k\), with integer \(A_i\ge2\) and \(c_i\ne0\), and restrict \(n\) to a progression \(r+Rt\) with \(R\ge1\). At odd primes \(p\nmid A_i\), call \(p\) ordinary for entry \(i\) if \(A_i^{p-1}\not\equiv1\bmod p^2\); test ordinary square divisors only at these primes. Also test the exact square conditions at \(p=2\) and at any prime dividing the base of the entry in question. A prime dividing the base gives a constant condition once \(n\ge2\). Choose a fixed \(P_0\) at least \(2,k\) and all prime divisors of \(R\prod_i A_i\).

**Finite obstruction test.** Test the indicated square conditions for \(p\le P_0\) on the progression. If they cover the progression, there are no avoiding rows with \(n\ge2\). If they do not, the set of \(t\) in the profinite integers satisfying all the indicated conditions, at all primes, has strictly positive Haar measure \(\Delta\). Moreover, for every \(Q(X)\to\infty\) with \(\pi(Q(X))=o(X)\), the fraction of rows in any interval of \(X\) consecutive progression indices passing all these tests up to \(Q(X)\) tends to \(\Delta\), uniformly in the interval's initial point provided \(n\ge2\). For example, one may take \(Q(X)=X\sqrt{\log X}\). This does not exclude a square at a prime outside the cutoff or at a Wieferich prime.

## Why only the small primes can form an obstruction

At an ordinary prime put \(d_{i,p}=\operatorname{ord}_p(A_i)\), a divisor of \(p-1\). The exact period of \(A_i^n\bmod p^2\) is \(p d_{i,p}\). Thus in each entry the offending exponents form either the empty set or one residue class modulo \(p d_{i,p}\). For \(p>P_0\), \(p\nmid R\), and on the progression the class is either empty or one class modulo \(p d_{i,p}/\gcd(R,d_{i,p})\). The factor other than \(p\) involves only primes smaller than \(p\).

For the finite set of tests up to \(P\), realize the CRT by sampling independent prime coordinates for \(t\) in order of increasing prime. The tests up to \(P_0\) depend only on those coordinates: even the exact test at \(p=2\) has period at most 2, and a prime dividing the base gives a constant on the relevant rows. Suppose these initial tests leave a fraction \(\Delta_0>0\). Conditional on any earlier coordinates, at step \(p>P_0\) at most \(k\) residues of the fresh uniform coordinate modulo \(p\) can fail. This also works when the entries call \(p\) ordinary for some bases but not others. Therefore the finite survivor measure satisfies
\[
 \Delta_P\ \ge\ \Delta_0
       \prod_{P_0<p\le P}(1-k/p)\ \gg_{\Delta_0,k,P_0}(\log P)^{-k}.
\]
The product lower bound follows from Mertens and the convergent sum of \(p^{-2}\); all displayed factors are positive.

The full tail is much smaller than this lower bound. For fixed \(A\) and \(d_p=\operatorname{ord}_p(A)\), one has
\[
 \sum_{\substack{p>P\\p\nmid A}}\frac1{p d_p}\ll_A P^{-1/2}.
\]
On \(Y<p\le2Y\) those with a prescribed \(d\) divide \(A^d-1\), so there are at most \(d\log A/\log Y\) of them. Sum \(1/(p d)\) using this bound for \(d\le\lceil\sqrt Y\rceil\); for larger \(d\) use at most \(Y+1\) primes. Summation over dyadic ranges proves the estimate. The relative measure of one active progression class at \(p>P\) is at most \(R/(p d_{i,p})\), so
\[
 0\le \Delta_P-\Delta\ll_{R,A_1,\ldots,A_k} P^{-1/2}.
\]
Taking fixed \(P\) sufficiently large proves \(\Delta>0\). In an interval of \(X\) indices, each omitted test with \(P<p\le Q(X)\) excludes at most its fractional contribution times \(X\) plus 1. The total relative error is \(O(P^{-1/2}+k\pi(Q(X))/X)\), uniformly in the initial point. The finite set of constraints at \(p\le P\) is periodic, so first take \(X\to\infty\) and then \(P\to\infty\). This proves the density assertion. For background on the summable order tail in a related setting see [Granville and Soundararajan, *A binary additive problem of Erdős and the order of \(2\bmod p^2\)*](https://dms.umontreal.ca/~andrew/PDF/wieferich.pdf); no priority claim for the local estimates.

## A uniform explicit bound for one dyadic shift

With \(A=2\), the total ordinary fraction removed from all exponents, regardless of the shift, is at most
\[
 \sum_{p>2}\frac1{p\,\operatorname{ord}_p(2)}<\frac13.
\]
Indeed the sum for \(p\le B=2^{16}\) is \(<0.317324\) by the elementary order certificate below. The argument in the preceding section gives for every \(Y\ge B\) a bound of
\[
 Y^{-1/2}\left(1+1/B+(1+1/\sqrt B)/16\right).
\]
Here \(Y+1\) bounds the number of candidates in the band and \(\log 2/\log Y\le1/16\). Sum with ratio \(2^{-1/2}\) and use \(1/(1-2^{-1/2})<7/2\); the resulting tail is \(<0.014531\). Thus for every \(4\nmid c\), strictly more than two thirds of exponents asymptotically pass the ordinary tests up to any cutoff specified above. This constant is uniform in \(c\), including the profinite version of the test. It is not a statement about all odd large prime squares.

~~~python
from math import isqrt

B, P, scale = 2**16, 2**20, 10**12
isprime = bytearray(b"\x01") * (P+1)
isprime[:2] = b"\x00\x00"
for d in range(2, isqrt(P)+1):
    if isprime[d]:
        for m in range(d*d, P+1, d):
            isprime[m] = 0

def order2(p):
    d = n = p-1
    f = 2
    while f*f <= n:
        if n % f == 0:
            while n % f == 0:
                n //= f
            while d % f == 0 and pow(2,d//f,p) == 1:
                d //= f
        f += 1
    if n > 1:
        while d % n == 0 and pow(2,d//n,p) == 1:
            d //= n
    return d

s = 0
for p in range(3, B+1, 2):
    if isprime[p]:
        t = p*order2(p)
        s += (scale+t-1)//t
assert s == 317323338935
assert [p for p in range(3, P+1, 2)
        if isprime[p] and pow(2,p-1,p*p) == 1] == [1093, 3511]
assert [order2(p) for p in (1093, 3511)] == [364, 1755]
~~~

## All depths of the prime cutoff are allowed for a Haar-random shift only

Here a *Haar shift* \(C\in\widehat{\mathbb Z}\) means independently sampled uniform residue coordinates at different primes. Call a row fully avoiding if \(2^n+C\) is nonzero modulo \(p^2\) for every prime \(p\). This definition uses coordinates only and is not a distribution over ordinary fixed integer shifts.

For odd \(p\), let \(D_p=\operatorname{ord}_{p^2}(2)\), and say \(p\) is active if some \(2^n+C\) vanishes modulo \(p^2\). Activity has probability \(D_p/p^2\), and the active rows in \(n\) lie in one class of measure \(1/D_p\). The nonnegative sum of all active measures is almost surely finite, because its expected value is \(\sum_{p>2}p^{-2}<\infty\). For Haar-almost every \(C\), *actual integer exponents* satisfying all coordinate tests have a natural density, equal to the measure of the profinite exponent survivor. To see the needed uniform tail, at length \(2^j\) the expected fraction of rows with any hit at \(p>j^3\) is at most \(\sum_{m>j^3}m^{-2}\le j^{-3}\). Markov and Borel–Cantelli show that fraction is at most \(1/j\) eventually, almost surely. Passing to \(2^{j-1}<X\le2^j\) loses only a factor of two. For the primes between fixed \(P_1\) and \(j^3\), bound the row fraction by the sum of their active measures plus \(j^3/X\). Send \(X\to\infty\) and then \(P_1\to\infty\).

Conditioned on \(4\nmid C\), except for Haar probability less than \(10^{-140}\), the density of fully avoiding rows is at least \(1/400\). The two Wieferich primes at most \(P=2^{20}\) from the certificate contribute at most \(1/364+1/1755<0.0034\). Each active Wieferich term above \(P\) is an independent nonnegative random variable in \([0,1/41]\): indeed \(2^{D_p}-1\ge p^2>2^{40}\). Their sum \(W\) has expectation \(\mu\le1/P\), even after the conditioning, since the odd-prime coordinates are independent of the coordinate at 2. For any sum of independent variables in \([0,a]\) with total mean at most \(\mu\), the convex chord bound on \(e^{t x}\) and Chernoff give
\(\Pr(W\ge\tau)\le(e\mu/\tau)^{\tau/a}\) for \(\tau>\mu\); the countable version follows by monotone convergence of the moment generating function. With \(a=1/41,\tau=0.66\), the ratio is \(<1/200000\) and the exponent is \(>27\), giving the stated exception. Outside it the ordinary loss is \(<1/3\), and the full loss is \(<1/3+0.0034+0.66<1-1/400\).

The Haar conclusion, however strong its probability, does not imply that even one fixed ordinary positive integer has the analogous full squarefree density. The countable set of ordinary integer shifts is Haar-null.


## A typical profinite survivor has no open cylinder

There is a useful contrast with the positive density result: for Haar-almost every \(C\), every exponent progression contains a recurring ordinary-prime-square class, and the integer exponent sequence has arbitrarily long runs of rows with square witnesses. Thus even when the profinite exponent survivor has positive measure, it is closed with empty interior.

Use the inequalities in §4 of [Bachmann's non-Wieferich preprint](https://arxiv.org/html/2612.09531v1). For sufficiently large \(m\) with \(24m+1\) prime, the determinant is nonzero and has log height at most \((13+o(1))m^2\). The weighted rank contribution computed on all \(6m<p<24m\) is \((27/2+o(1))m^2\); the proof guarantees that contribution at each Wieferich prime. Dropping the ordinary primes and comparing with the upper height bound therefore forces
\[
 \sum_{\substack{6m<p<24m\\p\ \mathrm{ordinary}}}\log p\ \ge\ m/4
\]
for large \(m\), using that the weight \((24m-p)/12-1\) is at most \(3m/2\). This consequence uses only the original determinant proof, not the refined density bound. The prime number theorem in the progression \(1\bmod24\) permits such \(m\) with \(4Y<24m+1<5Y\) for each large \(Y\). As \(d_p=\operatorname{ord}_p(2)\ge\log_2(p+1)\), the sum of \(d_p/p\) over the ordinary primes in \([Y,5Y]\) is then at least \(1/(96\log 2)\).

Fix an exponent progression \(n\equiv r\bmod R\). The probability over \(C\) that an ordinary prime \(p\) supplies a witness in that progression equals
\[
 \frac{p d_p}{p^2\gcd(p d_p,R)}
 \ge \frac{d_p}{pR}.
\]
Indeed \(-2^n\bmod p^2\) takes exactly \(p d_p/\gcd(p d_p,R)\) values there. The events at different \(p\) depend on distinct prime coordinates of \(C\) and are independent. The previous lower bound on disjoint octaves makes their summed probabilities divergent. Borel–Cantelli and countable intersection yield infinitely many recurring witness primes in each of the countably many progressions for almost every \(C\). The complement of the survivor is open and meets every cylinder, so the survivor is closed and nowhere dense. To force a run of \(H\) bad rows in a given starting progression, successively find ordinary witness classes for offsets \(0,\ldots,H-1\), each time refining the current progression of starting exponents. The resulting nonempty subprogression gives arbitrarily many such runs.

Quantitatively, summing over the octaves up to \(Q\) gives a total witness probability at least \(\log Q/(200R)\) for large \(Q\), uniformly in the progression. Thus the chance any specified progression modulo \(R\) lacks a witness below \(Q\) is at most \(Q^{-1/(200R)}\). A union bound over all residues for \(R\le \log Q/(1000\log\log Q)\), followed by Borel–Cantelli on dyadic \(Q\), shows that almost surely every such progression is hit for all sufficiently large dyadic \(Q\). This topological conclusion concerns Haar shifts only, and is consistent with the earlier positive natural density for most of them.
