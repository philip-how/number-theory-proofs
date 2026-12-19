# Transformed cofactors forced by actual shifted-factorial square witnesses

*AI-assisted partial proof, 19 December 2026. The restrictions apply to every actual owner in the stated prime range, but do not prove that there are no owners.*

Fix a nonzero integer \(c\), put \(s=\operatorname{sgn}(c)\), and suppose that \(p\) is a prime with
\[
                         n<p<n^2,\qquad p^2\mid n!+c .
\]
For all sufficiently large \(n\) write \(F=n!\) and \(q_0=(F+c)/(|c|p^2)\), a positive integer. There is always an integer \(0<d<p\) for which \(A_d=p^2-d^2\mid F\). For every such choice put
\[
                M_d=\frac{d^2 F/A_d-c}{|c|p^2}
                    =\frac{d^2 q_0-s}{A_d},
\]
also a positive integer. Then \(\gcd(M_d,q_0)=1\), and, for an absolute \(\eta>0\),
\[
                          \operatorname{sf}(q_0 M_d)>n^\eta .
 \tag{1}
\]
If \(c>0\) the stronger individual bound \(\operatorname{sf}(M_d)>n^\eta\) holds; if \(c<0\) it holds for \(q_0\). In particular the two naturally associated cofactors cannot both be squares, or have the same absolute squareclass. The squarefree part here may otherwise be arbitrarily large.

There are many such restrictions simultaneously when \(p<2n\):

* If \(p\le2n-H\), \(H=\lfloor b\log n\rfloor\) for a sufficiently small absolute \(b>0\), and \(c>0\), the squareclasses of the \(M_d\) for odd \(1\le d\le H\) are linearly independent over \(\mathbb F_2\), so their rank is \(\gg\log n\).
* If \(n<p\le(2-\epsilon)n\) for fixed \(\epsilon>0\), the individual \(M_d\) bound holds for at least half minus \(o(1)\) of the odd \(d\le\epsilon n\) even for \(c<0\), provided \(p^3\nmid F+c\). It holds for every such \(d\) if \(p^3\mid F+c\) and \(p\equiv3\bmod4\).

The separation uses divisors available from the factorial itself, rather than assuming a special factorization of the prospective cofactor.

## 1. An automatic divisor and its congruences

Write \(p=nb+r\) with \(1\le b\le n-1\), \(1\le r\le n-1\). The remainder is nonzero by primality. Unless \(b=1\), the equality \(r=b\) would give \(p=b(n+1)\), also impossible. Thus \(n,b,r\) are distinct apart from harmless repetitions of \(1\), and \(nbr\mid n!\). There are plenty of powers of 2 left after removing them, so \(4nbr\mid F\). Set \(d=|p-2r|\); since \(p\) is odd this lies strictly between 0 and \(p\), and
\[
                       p^2-d^2=4r(p-r)=4nbr .
\]
For the later \(p<2n\) statements one instead takes any odd \(0<d\le2n-p\): the two positive integers \((p-d)/2,(p+d)/2\) are distinct factorial factors and \(4\) again divides their complementary product.

For fixed \(c\), the factorial and \(F/A_d\) are divisible by \(|c|\) for large \(n\), since \(A_d<p^2<n^4\) consumes only \(O(\log n)\) valuation at any fixed prime. Also \(p\nmid c A_d\). Reducing \(F=A_d(F/A_d)\) modulo \(p^2\) gives \(d^2F/A_d\equiv c\bmod p^2\). This proves integrality, and direct algebra gives \(A_d M_d=d^2q_0-s\); hence \(\gcd(M_d,q_0)=1\).

Let \(r_0\in(n/2,n]\) be a prime not dividing \(p A_d c\). Then \(r_0\mid F/A_d\), so
\[
                q_0\equiv s/p^2,\qquad M_d\equiv-s/p^2
                                                      \pmod{r_0}.
 \tag{4}
\]
Thus the signed squarefree parts of \(s q_0\), \(-s M_d\), and \(-q_0 M_d\) all split at every such test prime. Whenever the corresponding signed class is nontrivial and of absolute size at most \(n^\eta\), the uniform quadratic prime-in-interval estimate supplies an inert prime in \((n/2,n]\), a contradiction. One may use [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) and take \(\eta\) sufficiently small: the inert class gains from a possible real exceptional contribution, and the dyadic difference still gives \(\gg n/\log n\) test primes. The exclusions \(r_0\mid A_d c p\) cost only \(O_c(1)\) of these since \(A_d<n^4\). The signed classes asserted in (1), and the individual bounds with the indicated signs of \(c\), are negative and hence nontrivial. This proves them.

More generally, (4) excludes any of these nontrivial signed classes whose discriminant lies among the good discriminants of the [secondary prime-mass proof](factorial-secondary-prime-mass-cofactor-cones.md#4-many-larger-discriminants-and-other-fixed-shifts), up to \(\exp(n^\mu)\) for each fixed \(\mu<1/2\). Only that proof's prime sum estimate at \(x\asymp n\) is needed: it ensures many inert primes in the top half. This is an exclusion outside a controlled exceptional discriminant family, not a pointwise size bound of exponential height.

## 2. Many independent offsets and the negative shift

The identity \(A_d M_d=d^2q_0-s\) gives
\(\gcd(M_d,M_e)\mid d^2-e^2\) for distinct offsets \(d,e\). Hence a prime above \(2H\) occurs in at most one kernel among the offsets \(d\le H\). If \(c>0\), (4) gives \(\operatorname{sf}(M_d)>n^\eta\) for each odd \(d\le H\). Choose \(b>0\) so small that \(\prod_{r_0\le2H} r_0<n^\eta\) for large \(n\). Each squarefree part then contains some prime above \(2H\), unique to it. These unique coordinates prove the stated independence.

For \(c<0\) the signed class \(-s M_d=M_d\) could be trivial. But
\[
        M_d\equiv -1/d^2-q_0\bmod p,\qquad
        \left(\frac{M_d}{p}\right)=
                         \left(\frac{-1-q_0d^2}{p}\right).
\]
If \(p^3\nmid F+c\), the quadratic on the right is nondegenerate. Standard completion of the quadratic-character sum (the complete mixed sum has the square-root bound) gives \(O(\sqrt p\log p)\) over the odd offsets in an interval. Its at most two zeros are immaterial, so for \(\epsilon n\) offsets a half up to \(o(1)\) are nonresidues. Their \(M_d\)'s are not squares and (4) supplies the individual bound. If \(p^3\mid F+c\), then \(q_0=0\bmod p\); for \(p\equiv3\bmod4\) the displayed symbol is always \(-1\). No exclusion of the possible owner \(p\) itself is inferred.
