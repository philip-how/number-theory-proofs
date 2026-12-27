# An elementary uniform perfect-power exclusion for large binary alternating repunits

**Theorem.** For every odd prime \(p\) and every integer \(P\ge p\),
\[
 A_{p,P}=\Phi_{2p}(2^P)=\frac{2^{Pp}+1}{2^P+1}
\]
is not a proper integer perfect power. In particular \(\Phi_{2^{s+1}p^a}(2)\) is never a proper perfect power for any \(s\ge0\), \(a\ge2\). The latter assertion follows by taking \(P=2^s p^{a-1}\). This statement concerns the entire displayed limb; if the rank prime \(p\) occurs as a nonnative depth-one factor, it does not assert the same for the quotient by \(p\).

This is a restricted negative-base Nagell–Ljunggren type equation, with base \(-2^P\), proved here by elementary real and dyadic binomial truncations with a small exact finite residue check. There is extensive literature on the signed Nagell–Ljunggren equation (for example P. Mihăilescu, *New bounds and conditions for the equation of Nagell–Ljunggren*, J. Number Theory 124 (2007), 380–395, doi:10.1016/j.jnt.2006.10.010). No novelty or priority claim is made for the general equation. The explicit uniform large-binary-base restriction is the point of the argument.

## 1. The square case

Put \(x=2^P\ge2^p\), \(m=(p-1)/2\). As in the earlier square-gap proof,
\[
 \sqrt{\frac{x^p+1}{x+1}}
 =x^m(1+x^{-p})^{1/2}(1+x^{-1})^{-1/2}.
\]
Writing \(c_j=(-1)^j\binom{2j}{j}/4^j\), the truncated sum \(Q=x^m\sum_{j=0}^{m}c_jx^{-j}\) equals an integer plus \(c_m\). Indeed every term for \(j<m\) is integral because \(P(m-j)\ge p\ge2j\). Also \(1/p\le |c_m|\le1/2\), by the central binomial bound. The alternating-series tail has magnitude at most \(|c_m|/x\); the factor \(\sqrt{1+x^{-p}}\) changes the untruncated value by less than \(x^{m-p}=x^{-m-1}\le |c_m|/x\). Thus the distance of the true square root to \(Q\) is less than \(2|c_m|/x<|c_m|\), the distance of \(Q\) to the nearest integer. The true square root is not an integer.

## 2. The odd-prime exponent case

It suffices to exclude a prime exponent \(s\), since any proper perfect power has a prime divisor of its exponent. Let \(s\ge3\) be an odd prime and suppose
\[
 y^s=(x^p+1)/(x+1),\qquad y>1.
\]
The right side is odd, so \(y\) is odd. It is \(1\bmod x\), and the odd \(s\)-power map is a bijection of the unit group modulo the power of two \(x\). Therefore \(y\equiv1\bmod x\). If \(s>p-1\), then \(1<y<x\) (the right side is strictly less than \(x^{p-1}\)), which contradicts this congruence. We may consequently assume \(3\le s\le p-1\), so \(p\ge5\).

Set \(m=\lfloor(p-1)/s\rfloor\), \(L=m+2\). We have \(m\ge1\), \(L+1\le p\) (indeed \((p-1)/3+3\le p\) for \(p\ge4\)), and \(y<x^{m+1}=x^{L-1}\). The numerator \(1+x^p\) is 1 modulo \(x^{L+1}\). The unique odd \(s\)-th root modulo \(x^{L+1}\) is thus the truncation of \((1+x)^{-1/s}\) in the 2-adic binomial series:
\[
 y\ \equiv\ T(x):=\sum_{j=0}^{L}c_jx^j\bmod x^{L+1},\qquad
 c_j=(-1)^j\frac{\prod_{i=0}^{j-1}(1+s i)}{s^j j!}.
\]
The congruence is interpreted in the 2-adic integers; the binomial coefficients are 2-integral since \(s\) is odd, and the omitted terms have valuation at least \(P(L+1)\). Uniqueness follows from the bijectivity of the odd power map at this modulus.

The exact denominator of \(c_j\) in lowest terms is \(s^{j+v_s(j!)}\): the numerator factors all equal 1 modulo \(s\); for every other prime \(\ell\ne s\), the binomial coefficient \(\binom{-1/s}{j}\) is \(\ell\)-adically integral, as follows by approximating the \(\ell\)-adic integer \(-1/s\) by nonnegative ordinary integers and using continuity of the fixed binomial polynomial. These denominators divide the common denominator
\[
 D=s^{L+v_s(L!)}.
\]
Multiplying the congruence by \(D\) gives an ordinary integer congruence modulo \(x^{L+1}\).

Suppose first that
\[
 D<x/8.                                                       \tag{1}
\]
Since \(|c_j|\le1\), the absolute value of \(DT(x)\) is at most \(2Dx^L<x^{L+1}/4\), while \(0<Dy<Dx^{L-1}<x^L/8\). Their congruence forces equality \(y=T(x)\). But \(|c_L|\ge1/(sL)\), since all factors \(1+si\), \(i\ge1\), are at least \(si\), and
\[
 |T(x)|\ge\frac{x^L}{sL}-2x^{L-1}.
\]
Here \(sL\le p-1+2s\le3(p-1)\). If \(x>9(p-1)\) this lower bound is greater than \(x^{L-1}>y\), contradicting equality. The inequality \(x>9(p-1)\) holds for \(P\ge p\ge7\) by \(2^p>9(p-1)\) (check \(p=7\), thereafter the left doubles while the right grows by less). For \(p=5\) it also holds for \(P\ge6\); the remaining \(P=5,s=3\) will be covered explicitly below.

## 3. Uniform denominator estimate and finite check

By \(v_s(L!)\le L/(s-1)\) and \(s\ge3\),
\[
 \begin{split}
 \log_2 D&\le(3/2)L\log_2s\\
 &\le(3/2)(p-1)\log_2s/s+3\log_2s\\
 &\le(4/5)(p-1)+3\log_2(p-1).
 \end{split}
\]
For the last step, \(\log_2s/s\) decreases for \(s\ge3\), and \((3/2)\log_2 3/3<4/5\) by \(3^5<2^8\). For \(p\ge257\) we may use \(\log_2(p-1)\le(p-1)/16\) (valid from 256 onwards, for example by differentiation). The bound is then at most \((79/80)(p-1)<p-3\). Thus \(D<2^{p-3}\le2^{P-3}=x/8\), proving (1) for all \(p\ge257\).

For primes \(5\le p<257\), the exact small denominator check leaves the following exhaustive exceptions to \(D<2^{P-3}\), with \(P\ge p\). Each is ruled out by the displayed small prime \(q\equiv1\bmod s\): the last column is \(A_{p,P}^{(q-1)/s}\bmod q\), nonzero and different from 1. If \(A_{p,P}\) were an \(s\)-th power, this residue would have to be 0 or 1 by Fermat's theorem.

| \(p\) | \(s\) | \(P\) | \(D\) | \(q\) | \(A_{p,P}\bmod q\) | test |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 3 | 5 | 81 | 7 | 2 | 4 |
| 5 | 3 | 6 | 81 | 31 | 11 | 5 |
| 5 | 3 | 7 | 81 | 7 | 4 | 2 |
| 5 | 3 | 8 | 81 | 7 | 2 | 4 |
| 5 | 3 | 9 | 81 | 19 | 5 | 7 |
| 7 | 3 | 7 | 243 | 13 | 10 | 3 |
| 7 | 3 | 8 | 243 | 19 | 10 | 11 |
| 7 | 3 | 9 | 243 | 31 | 6 | 25 |
| 7 | 3 | 10 | 243 | 19 | 13 | 11 |
| 7 | 5 | 7 | 125 | 11 | 5 | 3 |
| 7 | 5 | 8 | 125 | 11 | 8 | 9 |
| 7 | 5 | 9 | 125 | 11 | 6 | 3 |
| 11 | 3 | 11 | 729 | 7 | 2 | 4 |
| 11 | 3 | 12 | 729 | 43 | 9 | 6 |
| 11 | 5 | 11 | 625 | 61 | 56 | 20 |
| 11 | 5 | 12 | 625 | 71 | 59 | 57 |
| 11 | 7 | 11 | 343 | 29 | 27 | 16 |
| 13 | 3 | 13 | 6561 | 31 | 26 | 5 |
| 13 | 3 | 14 | 6561 | 19 | 17 | 7 |
| 13 | 3 | 15 | 6561 | 67 | 63 | 29 |
| 13 | 11 | 13 | 1331 | 23 | 8 | 18 |
| 17 | 3 | 17 | 19683 | 7 | 2 | 4 |
| 23 | 3 | 23 | 1594323 | 7 | 2 | 4 |

For reproducibility, the exact enumeration and modular checks can be performed with the following short Python code (only integer arithmetic).
~~~python
from math import isqrt

def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))

qq = [7,31,7,7,19,13,19,31,19,11,11,11,7,43,61,71,29,
      31,19,67,23,7,7]
i = 0
for p in range(5,257,2):
    if not prime(p): continue
    for s in range(3,p,2):
        if not prime(s): continue
        L = (p-1)//s + 2
        t, v = L, 0
        while t >= s:
            t //= s
            v += t
        D = s**(L+v)
        P = p
        while D >= 2**(P-3):
            q = qq[i]
            assert prime(q) and q % s == 1
            x = 2**P
            A = (x**p+1)//(x+1)
            c = pow(A % q, (q-1)//s, q)
            assert c not in (0,1)
            print(p,s,P,D,q,A%q,c)
            i += 1
            P += 1
assert i == len(qq) == 23
~~~
Trial division here is only for integers below 257, with an exact integer square-root bound. The finite check covers all cases where the denominator condition can fail; every greater \(P\) at the same \(p,s\) satisfies it monotonically. Together with Section 2 and the square case this proves the theorem.

In particular, if the native limb has no rank-prime factor (as for \(\Phi_{2p^a}(2)\) with \(p\ge5,a\ge2\)), the gcd of the positive depths of all its native prime factors is one. It need not contain a prime of depth exactly one: for example the gcd of depths two and three is one. Thus the theorem excludes a limb made entirely of common repeated powers, not a mixed-support singleton square owner; no fixed-shift squarefree-infinitude conclusion follows.
