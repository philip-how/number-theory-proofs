# Partial exclusion of the twelfth carry band in split prime-rank rows

*AI-assisted proof note. This concerns actual squared primes, not a comparison model.*

Use the notation of the [eleven-band exclusion](fermat-aurifeuillian-dyadic-carry.md): \(r\) is a large odd prime, \(n=2r=4m+2\), \(p^2\mid 2^{2r}+1\), and \(p\) has exact base-2 order \(4r\). Put \(t=v_2(p-1)\), \(A=2^t\), \(D=2^{m-2t}\), and \(E=D^2/A\). In the twelfth band \(11t<n\le12t\), suppose \(p\ge A^2/4\). Then:
- No such witness exists eventually along any sequence with \(D=O(A^{10/11})\).
- If the integer \(J\) defined below is bounded, the range of exclusion extends to \(D\le A^\eta\) for each fixed \(\eta<272/273\).

The low-\(p\) branch of this band and the remaining large-\(D\), high-\(p\) cases are not closed.

## Two exact carries

The non-square Aurifeuillian half containing \(p^2\) is \(1+2\epsilon A^2D+2A^4D^2=Mp^2\), with \(\epsilon=\pm1\). The preceding note gives \(v_2(M-1)=t+1\). Set
\[
 b=(M-1)/(2A),\qquad J=(M+2p-3)/A^2,\qquad p=1-Ab+A^2J/2 .
\]
Here \(b\) is positive odd, \(J\) is a positive integer, and \(J\equiv3\bmod8\) by the quadratic inverse expansion. Indeed \(m+1\le3t\) and \(2D\mid A\) throughout this band. The half identity gives \(b=O(E)\) since \(p\ge A^2/4\). In all ranges proved below, \(D=o(A)\), so \(b=o(A)\), \(p\sim A^2J/2\), \(bJ^2\sim4E\), and \(J=O(\sqrt E)\). Also \(D\gg A^{3/4}\) and \(A\mid D^2\).

The exact expansion is
\[
 Mp^2=1+A^2(J-3b^2)+A^3(2b^3+bJ)
                +A^4(J^2/4-2b^2J)+A^5 bJ^2/2.
\]
Consequently \(k_0=(J-3b^2-2\epsilon D)/A\) is integral and
\[
 k_0\equiv-b(2b^2+J)\pmod{A/4}.
\]
If \(k_0=0\), the last congruence contradicts oddness. Squaring, substituting \(3b^2\equiv J-2\epsilon D\), and using \(A\mid D^2\), yields
\[
              27k_0^2\equiv25J^3-90\epsilon J^2D\pmod {A/4}.       \tag{1}
\]
In our range \(D\mid A/4\) eventually, so \(\ell=(27k_0^2-25J^3)/D\) is an integer.

## Full high-\(p\) exclusion through \(D=O(A^{10/11})\)

If \(J>A^{1/5}\), then \(b^2/A\ll D^4/(A^3J^4)=o(1)\). Also \(D,J=o(A)\), so the first carry has \(k_0=0\), already impossible. Now take \(J\le A^{1/5}\). If \(J/(D^{7/8}/A^{3/4})\to\infty\) on a subsequence, then \(k_0^2=O(1+D^8/(A^6J^8))=o(D)\) and \(J^3=o(D)\). Equation (1) modulo \(D\) must then be exact: \(27k_0^2=25J^3\). Prime valuations give \(J=3u^2\), \(k_0=\pm5u^3\), \(u\) positive odd. Reduction of the first carry modulo \(D\) gives \(b\equiv\pm u\bmod D/2\). Since \(b,u=o(D)\), this forces \(b=u\), making \(k_0=-2\epsilon D/A\) nonintegral. Thus it suffices to consider \(J\ll D^{7/8}/A^{3/4}\).

In this remaining range put
\[
 b_0=\frac{4D^2}{AJ^2},\quad y=b/b_0,\quad z=\frac{D^2}{A^2J^3},
 \quad Z_j=\frac{D^{7+2j}}{A^{6+2j}}\quad(j\ge0).
\]
Here \(y\sim1\), \(z=o(1)\), and \(Z_0\) is bounded away from zero by \(J\ge3\) and the bound on \(J\). Directly from \(Mp^2\) after division by \(2A^4D^2\),
\[
 y(1-8zy)^2=1+O(\Delta),\qquad
 \Delta=\frac1{Ab_0}+\frac1{A^2J}+\frac1{A^2D}.
\]
The analytic inverse at \(y=1,z=0\) has nonzero derivative in \(y\), so \(y^4=1+64z+3328z^2+O(z^3+\Delta)\), with either shorter Taylor truncation permitted. For example \(y=1+16z+448z^2+O(z^3+\Delta)\), by substitution. With \(C_0=2^8\cdot3^5\), squaring the definition of \(k_0\) gives, for \(j=0,1,2\),
\[
 \ell J^{8+3j}
 = C_0\left(\sum_{i=0}^{j} a_i J^{3(j-i)}Z_i\right)
 +O\left(\frac{Z_{j+1}}{J^3}
      +Z_0J^{3j}\Delta+\frac{D^4J^{4+3j}}{A^4}
      +\frac{D J^{8+3j}}{A^2}
      +\frac{J^{11+3j}}{D}\right),
 \quad (a_0,a_1,a_2)=(1,64,3328).
\]
The cross terms use \(b=O(b_0)\) and \(J=o(D)\). For \(j=0,1\), every error except \(Z_{j+1}/J^3\) is \(o(1)\) uniformly for \(D\ll A^{10/11}\) and \(J\ll D^{7/8}/A^{3/4}\); for example \(D^4J^7/A^4\ll A^{-1/22}\) and \(J^{14}/D\ll A^{-3/11}\). For \(j=2\) the same errors are \(o(1)\) for bounded \(J\).

If \(Z_1\to0\) along a subsequence, take \(j=0\). Because \(Z_0\) is a positive power of two with bounded denominator, clear a fixed power of two to make the asymptotic equality exact. It implies \(J^8\mid 3^5\), impossible for odd \(J\ge3\). Otherwise pass to a subsequence where \(Z_1\) is bounded below. If \(J\to\infty\), or if \(Z_2\to0\), take \(j=1\), since \(Z_2=O(1)\). Clear the bounded dyadic denominators again. For each odd prime dividing \(J\), the last term \(64Z_1\) is a unit after clearing powers of two, and the first is divisible by \(J^3\). Thus \(J^{11}\mid 3^5\), again impossible. It remains to take \(J\) bounded, \(Z_2\) bounded below. Use \(j=2\) since \(Z_3=o(1)\). The odd part of \(a_2=3328\) is 13, so for a prime dividing \(J\) the last term has valuation at most one and the earlier terms have valuation at least three. Exact equality gives \(J^{14}\mid 3^5\cdot13\), impossible.

## Further bounded-\(J\) exclusion

For fixed \(J\), the same computation can use an arbitrary fixed order \(j\), with all errors other than \(O(Z_{j+1})\) tending to zero for \(D\le A^\eta\), \(\eta<1\). In fact the coefficients are
\[
             a_0=1,\qquad a_j=\frac{8^{j+1}}{j}\binom{3j+7}{j-1}\quad(j\ge1).
\]
For this, put \(W=8zy\) in the exact analytic model \(y(1-8zy)^2=1\). Then \(W=8z(1-W)^{-2}\) and \(y^4=(1-W)^{-8}\); apply Lagrange inversion. The perturbation \(O(\Delta)\) retains an \(O(\Delta)\) error in \(y^4\) and causes no new large term for fixed \(J\).

For \(D\le A^\eta\) with \(\eta<272/273\), \(Z_{133}\to0\). Outside the already excluded range choose a fixed \(0\le j\le132\) along a subsequence with \(Z_j\) bounded below and \(Z_{j+1}\to0\). Earlier \(Z_i\) are larger, since \(D/A=o(1)\). Clear bounded dyadic denominators and take the exact equality from the expansion. Put \(u=\log_2(A/D)=3t-m\) and \(T=4^u\). After factoring a dyadic power and \(C_0\), the relevant polynomial is
\[
                   \sum_{i=0}^{j} a_i (J^3 T)^{j-i}.
\]
For any odd prime \(q^k\Vert J\), the exact equality forces this polynomial to vanish to valuation at least \((8+3j)k-v_q(C_0)\). In particular \(J^3\mid a_j\), since all earlier terms are divisible by \(J^3\). The case \(j=0\) is impossible. For \(j\ge1\) the required valuation is at least \(3k+2\). Thus
\[
        a_j/q^{3k}+a_{j-1}(J/q^k)^3 T\equiv0\pmod{q^2}.             \tag{2}
\]
If \(q=3\), \(u\equiv2\bmod3\) is impossible, since the prime \(r=6t-2u+1>3\); hence \(T\bmod9\) is 1 or 4. At any other \(q\), \(T\) lies in the subgroup generated by 4 modulo \(q^2\).

The verifier below checks \(j\le132\), enumerating only odd \(J\) with \(J^3\mid a_j\) and \(J\equiv3\bmod8\). For each such candidate, at least one \(q\) fails (2). All possible primes divide \(8(3j+7)!\), by the coefficient formula.

~~~python
from itertools import product
from math import comb, isqrt

A = [1]
for j in range(1, 133):
    a, r = divmod(8**(j+1)*comb(3*j+7, j-1), j)
    assert r == 0
    A.append(a)

def vp(a, q):
    v = 0
    while a % q == 0:
        a //= q
        v += 1
    return v

def powers_of_four(q):
    if q == 3:
        return [1, 4]
    m, z = q*q, 4 % (q*q)
    out = [1]
    while z != 1:
        out.append(z)
        z = (4*z) % m
    return out

for j in range(1, 133):
    primes = [q for q in range(3, 3*j+8, 2)
              if all(q % d for d in range(2, isqrt(q)+1))]
    cubes = [(q, vp(A[j], q)//3) for q in primes if A[j] % q**3 == 0]
    for ks in product(*(range(k+1) for _, k in cubes)):
        J = 1
        for (q, _), k in zip(cubes, ks):
            J *= q**k
        if J % 8 != 3:
            continue
        assert any(
            all((A[j]//q**(3*k) + A[j-1]*(J//q**k)**3*T) % q**2
                for T in powers_of_four(q))
            for (q, _), k in zip(cubes, ks) if k
        )
~~~

The use of a bounded \(J\) in this last deduction is essential to the stated remainder estimate. It cannot be used to claim the full high branch through this larger range.

## The edge \(D/A\) bounded away from zero

For each fixed \(u=t-\log_2D\ge1\), write \(\rho=2^{-u}\), so \(D=\rho A\). In this edge regime every remaining sequence of high-\(p\) witnesses must have \(J\to\infty\) and \(J=O_u(A^{1/6})\).

First, if \(J\) is bounded, pass to a subsequence with \(J\) fixed and put \(B=b/A\), \(Y=J/2-B\). The high-\(p\) hypothesis gives \(Y\ge1/4-o(1)\), and the exact half identity is
\[
 2A^6(BY^2-\rho^2)+A^4(4BY+Y^2)+A^2J-2\epsilon\rho A^3=0 .
\]
Along a subsequence \(B\) approaches a positive root \(\beta\) of \(B(J/2-B)^2=\rho^2\). It is simple: the possible stationary values are 0 and \(J^3/54\ge1/2\), whereas \(0<\rho^2\le1/4\). Therefore \(|b/A-\beta|=O(A^{-2})\). The denominator of \(b/A\) in lowest terms is a power of two (indeed \(b\) is odd), so [Ridout's theorem](https://doi.org/10.1112/S0025579300001339) rules out irrational \(\beta\). For rational \(\beta\), the approximation forces \(b/A=\beta\) for large \(A\), and the \(A^4\) coefficient \(4BY+Y^2>0\) then contradicts the identity.

Next suppose \(J\to\infty\). One has \(b\sim4\rho^2 A/J^2\); this follows from the half identity since \(b=O(A)\) and \(p\sim A^2J/2\) in this case. If \(J/A^{1/4}\to\infty\), then \(k_0\to-2\epsilon\rho\). This is nonintegral unless \(u=1\), when \(k_0=-\epsilon\) eventually. The latter forces \(J=3b^2\), hence \(9b^5=bJ^2\sim A\). The exact carry then requires \(5b^3\equiv\epsilon\bmod A/4\), which is impossible for positive \(b\) with \(b^3=o(A)\). We may thus take \(J=O(A^{1/4})\).

Write \(V=bJ^2-4E\), an odd integer. The exact carries give
\[
             3V+4Jk_0+8\epsilon\rho J
             = \frac{5J^2}{2A}
                  -\frac{12b^3+6bJ+6k_0}{A^2}.
\]
If \(J/A^{1/6}\to\infty\), the right side tends to zero. The left side has bounded dyadic denominator, so both sides vanish. This implies
\[
        5A J^2=24b^3+12bJ+12k_0,\qquad
        3A V=4J(3b^2-J).
\]
The second identity gives \(v_2(3b^2-J)=t-2\) since \(JV\) is odd. But \(3b^2-J=-Ak_0-2\epsilon D\), so \(u=3\) is necessary: for \(u=1\) the valuation is at least \(t\), and for \(u\ge2\) it is \(t-u+1\). At \(u=3\), the first identity and \(b\sim A/(16J^2)\) give \(J^8/A^2\to3/2560\). Hence
\[
        k_0\longrightarrow
          -\frac{3}{256\sqrt{3/2560}}-\frac{\epsilon}{4},
\]
which lies strictly between \(-1\) and \(0\) for each sign. This is impossible for integer \(k_0\).

The bounded-\(J\) edge uses Ridout and is ineffective; the growing-\(J\) edge argument is elementary.
