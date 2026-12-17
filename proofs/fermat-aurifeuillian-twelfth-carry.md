# Partial exclusion of the twelfth carry band in split prime-rank rows

*AI-assisted proof note. This concerns actual squared primes, not a comparison model.*

Use the notation of the [eleven-band exclusion](fermat-aurifeuillian-dyadic-carry.md): \(r\) is a large odd prime, \(n=2r=4m+2\), \(p^2\mid 2^{2r}+1\), and \(p\) has exact base-2 order \(4r\). Put \(t=v_2(p-1)\), \(A=2^t\), \(D=2^{m-2t}\), and \(E=D^2/A\). In the twelfth band \(11t<n\le12t\), suppose \(p\ge A^2/4\). Then:
- No such witness exists eventually along any sequence with \(D=O(A^{10/11})\).
- If the integer \(J\) defined below is bounded, the range of exclusion extends to \(D\le A^\eta\) for each fixed \(\eta<272/273\).

The later sections exclude the full upper slice \(D=O(A^{3371/4370})\), including the low-prime branch, and imply \(v_2(p-1)<2185(r-1)/12111\) for all sufficiently large prime rows. The remainder of the band is open.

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

## Full upper slice of the twelfth band, including the low-prime branch

For every fixed \(C\), the twelfth band is absent eventually when \(D\le C A^{23/30}\), with **no restriction on \(p\)**. The high-prime result above covers \(p\ge A^2/4\); here we treat \(p<A^2/4\). In particular, a primitive square on a sufficiently large prime row satisfies
\[
                        v_2(p-1)<15(r-1)/83 .
\]
Indeed \(m-2t\le(23/30)t\) is equivalent to \(t\ge(30/83)m\). All earlier carry bands have already been excluded, and the later bands have \(t<n/12\).

Write \(p=1+Aa\), \(M=1-2Aa+A^2J\), with \(a\) odd and \(J\equiv3\bmod8\), \(J\ge3\). Since \(p<A^2/4\), \(M\ge(5/6)A^2J\); hence \(a=O(D/\sqrt J)=o(A)\), \(a^2J\sim2D^2\). Set
\[
 k=(3a^2+2\epsilon D-J)/A,\qquad q=a^2J-2D^2 .
\]
The exact multiplication \(Mp^2=1+2\epsilon A^2D+2A^4D^2\) yields
\[
 k\equiv4\bmod8,\quad k=2a(J-a^2)+Aq,\quad
 J^2+(Ak-2\epsilon D)J=6D^2+3q,\quad
                 27k^2\equiv16J^3\bmod A.                 \tag{2}
\]
For the last congruence, square \(k\equiv2a(J-a^2)\bmod A\) and substitute \(3a^2\equiv J-2\epsilon D\bmod A\), using \(A\mid D^2\).

### Small \(J\)

In this subsection it suffices to suppose \(J=o(A^{1/3})\) and \(D=O(A^{23/30})\). If \(J\le A^{1/10}\), put
\[
 a_0=\sqrt{2/J}\,D,\quad y=a/a_0,\quad z=2\sqrt2\,D/(AJ^{3/2}).
\]
The half identity gives \(y^2(1-zy)=1+O(\Delta)\), where
\(\Delta=(Aa_0)^{-1}+(A^2J)^{-1}+(A^2D)^{-1}\), and \(y\sim1\). Thus \(y^4=1+2z+O(z^2+\Delta)\). By (2) and \(D\mid A\), the number
\[
 W=\frac{(27k^2-16J^3)J^2}{D}-\frac{972D^3}{A^2}
\]
is an integer: \(D^3/A^2\) is a positive power of two for large \(t\), since \(D\gg A^{3/4}\). The expansion of \(k^2\) then gives
\[
 W=\frac{3888\sqrt2\,D^4}{A^3J^{3/2}}
    +O\left(\frac{D^5}{A^4J^3}+\frac{D^2J}{A^2}
             +\frac{DJ^2}{A^2}+\frac{J^5}{D}\right).
\]
The leading contribution to \(W\) comes from \(972 D^3(y^4-1)/A^2\); the two middle errors bound the cross terms with \(2\epsilon D-J\) in \(k\). Squaring and multiplying by \(J^3\), the stated \(D,J\) bounds give
\[
                     W^2J^3=2\cdot3888^2 D^8/A^6+o(1).
\]
For example the mixed errors are bounded by constant multiples of \(D^9/(A^7J^{3/2})\), \(D^6J^{5/2}/A^5\), \(D^5J^{7/2}/A^5\), and \(D^3J^{13/2}/A^3\); pure squares are smaller or \(O(J^{13}/D^2)\). All tend to zero. The dyadic ratio \(D^8/A^6\) is bounded away from zero, so clear a fixed dyadic denominator and take equality. Odd prime valuations give \(J^3\mid3^{10}\). Hence \(J=3\) or \(27\) by \(J\equiv3\bmod8\). In both cases the left valuation at 3 is odd, the right valuation even, a contradiction.

For \(A^{1/10}<J=o(A^{1/3})\), the last congruence in (2) implies \(27(k/4)^2=J^3\): both sides are \(o(A)\), since
\[
                k^2\ll D^4/(A^2J^2)+D^2/A^2+J^2/A^2=o(A).
\]
Now \(J=3b^2\) with \(b\) positive odd. Reducing the definition of \(k\) modulo \(D\) gives \(a\equiv\pm b\bmod D/2\). But \(b=o(D)\), \(a\asymp D/b=o(D)\), and \(a/b\to\infty\), which is impossible.

### Positive \(k\) below its critical scale

Suppose \(k\ge4\). Then \(3a^2\ge Ak-2D\gg A\), so \(J=O(E)\), \(a^2\sim Ak/3\), \(Jk\sim6E\), and \(q/A=O(k^{3/2}/\sqrt A)\), using (2). If \(f(x)\) is the small root of \(f^2+(1-2\epsilon x)f=6x^2\), then (2) and its derivative in \(J\) give
\[
 J=Ak f(D/(Ak))+O(\sqrt{k/A}),\qquad
 f(x)=6x^2+12\epsilon x^3-12x^4-168\epsilon x^5+O(x^6).
\]
For \(k=o(A^{1/7})\), multiply by \(2k^3\) and truncate after degree 4. The terms are integers since \(D^4/A^3\ge1/2\) is dyadic. The remainder is \(o(1)\), so
\[
                  k^3J=6k^2E+12\epsilon k D^3/A^2-12D^4/A^3 .
\]
An odd prime dividing \(k\) would divide 12, but at 3 the right side would have valuation exactly one. Thus \(k=4\). For this fixed \(k\) the omitted fifth term has magnitude \(\asymp D^5/A^4\gg A^{-1/4}\), dominates the \(O(A^{-1/2})\) perturbation, and is nonzero; therefore equality was impossible.

If \(k\gg A^{1/7}\) and \(k=o(A^{1/5})\), instead multiply by \(k^2\) and truncate after degree 3. The remainder is \(O(D^4/(A^3 k)+k^{5/2}/\sqrt A)=o(1)\), since \(D^4/A^3=O(A^{1/15})\). The exact identity \(k^2J=6k E+12\epsilon D^3/A^2\) again precludes every odd divisor except 3, whose valuation gives a contradiction, and \(k=4\) is not in this range. By subsequences, these two arguments exclude all \(k=o(A^{1/5})\).

### The positive critical scale

Any remaining sequence with \(k>0\) must have \(J\gg A^{1/3}\), \(k\gg A^{1/5}\). Since \(Jk\sim6E=O(A^{8/15})\), both normalized ratios are bounded above. Pass to limits \(J/A^{1/3}\to j_0>0\), \(k/A^{1/5}\to k_0>0\), and \(D/A^{23/30}\to\rho>0\). The dyadic ratio \(D^{30}/A^{23}\) is then fixed on a subsequence. Equation (2) gives \(J^3=\ell A/16+27(k/4)^2\) for a fixed positive integer \(\ell\); hence \(j_0^3=\ell/16\).

Consider the integer \(Q=k^2J-6kE-12\epsilon D^3/A^2\). In this regime \(q\sim2a^3/A\), and the quadratic root derivative is \(\sim Ak\), so the \(3q\) term in (2) contributes \((2/\sqrt3)k^{5/2}/\sqrt A+o(1)\) to \(Q\). The quartic contribution is \(O(D^4/(A^3 k))=o(1)\). Consequently \(Q\) equals a fixed positive integer \(\lambda\) on a subsequence, with \(k_0^5=3\lambda^2/4\). Also \(j_0 k_0=6\rho^2\). Raising the latter to the fifteenth power gives
\[
                  (\ell/16)^5 (3\lambda^2/4)^3=6^{15}\rho^{30}.
\]
Odd valuations force \(\ell=2^a\), \(\lambda=9\cdot2^b\): no odd prime except 3 can occur, and \(5v_3(\ell)+6v_3(\lambda)=12\). At 2, the equality reads \(5a+6b-41=30m-83t\). In particular \(t+a-4\equiv0\bmod3\), making \(\ell A/16\) an exact integer cube. The difference \(J^3-\ell A/16=27(k/4)^2=O(A^{2/5})\) is positive, but the gap to the next cube is \(\asymp A^{2/3}\). This is impossible.

### Negative \(k\)

Set \(L=-k>0\), \(L\equiv4\bmod8\). Then \(J=AL+3a^2+2\epsilon D\sim AL\). The original odd-modulus carry at \(h=12\) gives an odd \(w>0\) and a power of two \(S=2^{n-11t}=4D^4/A^3\) with
\[
 a^{11}=w p^2-S(11p-1).
\]
The same carry gives \(a\gg A^{2/9}\) by \(a^{11}\gg p^2\). Modulo \(a\), \(w\equiv10S\), so \(v=(w-10S)/a\) is odd and \(a^{10}=v p^2+SA(10p-1)\). Since \(a\gg A^{2/9}\gg S\), \(v\ge1\) and thus \(a\ge A^{1/4}\).

Now (2) gives \(q=O(aL)\). Substitution in \(a^2J=2D^2+q\) gives
\[
                  a^2L=2E\left(1+O(D/(AL)+1/(Aa))\right).
\]
The equation for \(v\) then yields
\[
          vL^4=16D^8/A^6+O\left(D^9/A^7+
                          D^8/(A^7a)+D^{12}/A^{37/4}\right).
\]
For the last error use \(S L^4/a\ll D^{12}/(A^7 a^9)\) and \(a\ge A^{1/4}\). All errors are \(o(1)\) in the stated range. Clear the bounded denominator of the pure dyadic main term; oddness of \(v\) and \(v_2(L)=2\) now force \(v=1,L=4,D^8/A^6=16\). Thus \(D=\sqrt2\,A^{3/4}\), \(S=16\), and \(a\sim A^{1/4}\). In this regime the first correction in \(a^2 L/(2E)\) is \(-2\epsilon D/(AL)\), because \(3a^2=o(D)\) and \(q/D^2\) is smaller still. The exact formula for \(v\) consequently gives
\[
                  v=1-(2\epsilon\sqrt2+160)A^{-1/4}
                           +o(A^{-1/4}).
\]
This contradicts \(v=1\). The upper-slice exclusion follows.

## Carry comparison beyond the critical slice

The constant-scale comparison extends the full exclusion to \(D=O(A^{131/170})\). In particular every actual primitive square on a sufficiently large prime row satisfies
\[
                         v_2(p-1)<85(r-1)/471 .
\]
To prove the extension it suffices, by the previous section and the negative-\(k\) estimate (valid here since \(131/170<37/48\)), to treat \(k>0\), \(J\gg A^{1/3}\), \(k\gg A^{1/5}\), and \(D/A^{23/30}\to\infty\). The small-\(J\) and small-\(k\) arguments apply unchanged to \(D=O(A^{131/170})\): their error bounds still tend to zero in the stated ranges. Use the two integers
\[
 \ell=\frac{16}{A}\big(J^3-27(k/4)^2\big),\qquad
 \lambda=k^2J-6kE-12\epsilon D^3/A^2 .
\]
Both are positive in the remaining range. We have \(\ell=16J^3/A\,(1+O(k^2/J^3))\) and
\[
 \lambda=\frac{2k^{5/2}}{\sqrt{3A}}\left(1+
       O\left(\frac{D+J}{Ak}+\frac{k}{a^3}\right)\right)
           -\frac{12D^4}{A^3 k}+O\left(\frac{D^5}{A^4 k^2}\right).
\]
For the latter equation, first subtract the small quadratic root \(\widetilde J\) before the \(3q\) perturbation. The difference is exactly \(3q/(Ak-2\epsilon D+J+\widetilde J)\). Use \(a^2=(Ak+J-2\epsilon D)/3\), \(q=(k-2a(J-a^2))/A\), then the Taylor coefficients of \(\widetilde J\) already computed. Also
\[
 Jk=6E\left(1+O\left(\frac{D+J}{Ak}+\frac{k^{3/2}}{\sqrt A\,E}\right)\right)
\]
by (2).

Set \(Z=2^{41}3^{12}D^{30}/A^{23}\), an integer in this range since the dyadic scale \(D^{30}/A^{23}\) tends to infinity. In \(\ell^5\lambda^6\) all the relative errors above, multiplied by \(Z\), are \(o(1)\) except potentially the displayed quartic term of \(\lambda\). Indeed at the top scale \(Z=O(A^{2/17})\), \(k=O(A^{53/255})\), \(J=O(A^{29/85})\); the latter two estimates follow from \(Jk\asymp E\) and the lower bounds on \(J,k\). The quartic relative correction is \(O(D^4/(A^{5/2}k^{7/2}))\), so its square times \(Z\) is \(o(1)\). If \(D/A^{131/170}\to0\) or \(k/A^{1/5}\to\infty\) then even the linear quartic correction times \(Z\) is \(o(1)\). This gives exact \(\ell^5\lambda^6=Z\), the same odd valuation and factor-of-two identities as in the previous critical slice, and the same impossible nonzero gap between a cube and the exact cube \(\ell A/16\).

In the remaining case pass to a subsequence with fixed dyadic \(R=D^{170}/A^{131}>0\) and \(k/A^{1/5}\to k_0>0\). Then \(\lambda\) is eventually a fixed positive integer with \(k_0^5=3\lambda^2/4\). Retaining the linear quartic correction, rather than absorbing it into the error, gives
\[
             \ell^5\lambda^6-Z
         \longrightarrow -72\cdot2^{41}3^{12}\frac{R^{1/5}}{k_0\lambda}.
\]
The limit must be an integer. Its fifth power in absolute value has odd part \(3^{69}/\lambda_{\mathrm{odd}}^7\), where \(\lambda_{\mathrm{odd}}\) is the odd part of \(\lambda\). Thus \(\lambda_{\mathrm{odd}}=3^s\), \(s\equiv2\bmod5\), and \(69-7s\ge0\), so \(s=2\) or \(7\). The integer limit has valuation 11 or 4 at 3, respectively. But \(v_3(Z)=12\) and \(v_3(\ell^5\lambda^6)\ge6s\ge12\), so their integer difference is always divisible by \(3^{12}\). It cannot converge to that limit. This proves the claimed extension, without a claim on the remainder of the twelfth band.

## Two further dyadic carry corrections

Two more terms from the same comparison raise the full upper-slice exclusion to \(D=O(A^{3371/4370})\), giving \(v_2(p-1)<2185(r-1)/12111\) for sufficiently large primitive prime-square rows. Here are the details and the error ranges; the refinement is modest and still does not close the band.

Continue with the positive critical regime and put
\[
 M_0=\frac{2}{\sqrt3}\frac{k^{5/2}}{\sqrt A},\quad
 u_0=\frac{12D^4}{A^3 k},\quad R_0=u_0/M_0,\quad H=\ell^5\lambda^6-Z .
\]
The preceding expansions say \(\lambda/M_0=1-R_0+O(\Delta)\), \(\ell^5M_0^6/Z=1+O(\Delta)\), where one can take
\[
       \Delta\ll \frac{D+J}{Ak}+\frac{k}{a^3}+\frac{k^2}{J^3}
                 +\frac{|q|}{AE}+R_0\frac{D}{Ak}.
\]
Thus
\[
 H=-6 Z R_0\bigg[\frac{1-(1-R_0)^6}{6R_0}+O(\Delta/R_0)\bigg].
\]
The useful exact cancellation of powers of \(k\) is
\[
             R_0^5 M_0^7=2^{12}3^4\,D^{20}/A^{16}.
\]
Let \(Z_1=2^{222}3^{69}D^{170}/A^{131}\). It follows that
\[
 H^5\lambda^7=-Z_1 f(R_0)+O(Z_1\Delta/R_0),\qquad
 f(x)=\left(\frac{1-(1-x)^6}{6x}\right)^5(1-x)^7
      =1-\frac{39}{2}x+\frac{563}{3}x^2+O(x^3).             \tag{3}
\]

First take \(D=O(A^{671/870})\). Since the previous result already handles bounded \(D/A^{131/170}\), \(Z_1\) is eventually integral on remaining sequences. The bounds \(J\gg A^{1/3}\), \(k\gg A^{1/5}\) and \(Jk\asymp E\) give, uniformly here, \(\Delta=O(A^{-0.428})\), \(R_0\gg A^{-0.151}\), \(R_0=O(A^{-0.1149})\), \(Z_1=O(A^{0.115})\). Thus the errors in
\[
             H^5\lambda^7+Z_1=\frac{39}{2} Z_1R_0+o(1)       \tag{4}
\]
are \(o(1)\). If the correction tends to zero, equality \(-H^5\lambda^7=Z_1\) gives \(5v_3(H)+7s=69\), \(s=v_3(\lambda)\). Hence \(s=2\) or \(7\), but then \(v_3(H)\ge12\) from its definition, a contradiction. Otherwise pass to fixed dyadic \(D^{870}/A^{671}=R>0\), \(k/A^{1/5}\to k_0>0\); \(\lambda\) is a fixed positive integer with \(k_0^5=3\lambda^2/4\). The correction tends to \(234\cdot2^{222}3^{69}R^{1/5}/(k_0\lambda)\). For an integer limit its fifth power, whose odd part is \(3^{354}13^5/\lambda_{\rm odd}^7\), forces \(s\equiv2\bmod5\) and valuation \(71-(7s+1)/5\le68\) for the limit. But \(v_3(Z_1)=69\) and \(v_3(H^5\lambda^7)\ge74\). This contradicts an exact integer limit in (4).

For the next step take \(D=O(A^{3371/4370})\) and assume \(D/A^{671/870}\to\infty\). Put \(W_1=H^5\lambda^7+Z_1\) and \(Z_2=2^{1117}3^{354}13^5 D^{870}/A^{671}\), again eventually integral. From (3),
\[
 W_1^5\lambda^7=Z_2\left(1-\frac{6449}{117}R_0
                                  +O(R_0^2+\Delta/R_0^2)\right).
\]
Here the relative correction is \(5(563/3)/(39/2)+7=6449/117\). Throughout this last range \(Z_2=O(A^{0.115})\), \(\Delta=O(A^{-0.428})\), \(R_0\gg A^{-0.149}\) and \(R_0=O(A^{-0.114})\); hence the absolute errors after the linear term are \(o(1)\). If the linear correction tends to zero, the exact equation gives \(5v_3(W_1)+7s=354\) and \(s\equiv2\bmod5\). But \(s\ge2\) implies \(v_3(H^5\lambda^7)\ge74\), hence \(v_3(W_1)=69\), incompatible with the equation. Otherwise pass to fixed dyadic \(D^{4370}/A^{3371}=R'>0\) and fixed \(\lambda>0\) as in the preceding step. The correction in absolute value tends to
\[
               (4\cdot6449/39)\,2^{1117}3^{354}13^5\,
                               (R')^{1/5}/(k_0\lambda).
\]
An integer limit has fifth-power \(3\)-valuation \(1764-7s\), so again \(s\equiv2\bmod5\), and its own valuation \(353-(7s+1)/5\) is at most 350. This contradicts divisibility of \(W_1^5\lambda^7-Z_2\) by \(3^{354}\) for \(s\ge2\). The extra upper slice is thus excluded.

## Negative carries throughout the enlarged slice

The positive-\(k\) refinements above need a corresponding negative-\(k\) estimate. In fact the negative branch is absent for every fixed range \(D\le A^\nu\) with \(\nu<27/35\), which includes all the displayed refinements.

Write \(L=-k\), \(S=4D^4/A^3\), and use the odd \(v\ge1\) and \(a\ge A^{1/4}\) from the earlier exact negative-carry identity. These facts still hold here: the initial odd-carry lower bound \(a\gg A^{2/9}\) exceeds \(S\) in this larger range. Set \(Z_-=16D^8/A^6\) and \(W_-=Z_--vL^4\). We may suppose \(D/A^{23/30}\) is unbounded along a subsequence, so \(Z_-\) is an integer tending to infinity. The exact equations above give
\[
 a^2 L=2E\big(1+O(D/(AL)+1/(Aa))\big),\qquad
 W_-=\frac{10S L^4}{a}
        +O\left(\frac{D^9}{A^7}+\frac{Z_-}{Aa}
                           +\frac{S L^4}{A a^2}\right).
\]
For the second display expand
\(v=a^{10}/p^2-SA(10p-1)/p^2\) using \(p=1+Aa\).
If \(W_-=0\), the earlier exact \(vL^4=Z_-\) argument still gives the same contradiction. Otherwise the main term in the second display is bounded below, since the absolute errors \(D^9/A^7\) and \(Z_-/(Aa)\) are \(o(1)\) and the last error is smaller than the main term by \(O(1/(Aa))\). In particular \(W_->0\). Also
\[
                 a^8/(A^2v)=1+O(1/(Aa)+S/A^{1/4}).
\]
Raising the estimate for \(W_-\) to the eighth power, multiplying by \(v^9\), and replacing \(a^2L\) and \(a^8/(A^2v)\) by the displayed leading values therefore gives
\[
                          W_-^8v^9=640^8 D^{96}/A^{74}+o(1).
\]
The largest potentially relevant absolute error from the main scale is \(O(D^{105}/A^{81})=o(1)\); the other relative errors \(O(1/(Aa)+S/A^{1/4}+D/(AL)+Z_-/(Aa))\) also remain \(o(1)\) after multiplication by \(D^{96}/A^{74}\) for \(\nu<27/35\).

The main scale is bounded away from zero because \(W_-,v\) are positive integers. Clearing a bounded dyadic denominator gives exact equality. At 5 the valuations satisfy \(8v_5(W_-)+9v_5(v)=8\), and no other odd prime occurs. Since \(v\) is odd, \(v=1\) and \(W_-=5\cdot2^b\). But \(W_-=Z_--L^4\) and \(L\equiv4\bmod8\) give \(b=8\). Dividing by \(2^8\), a power of two tending to infinity minus an odd fourth power would then equal 5, which is impossible modulo 16. This completes the negative branch needed for the enlarged full slice.
