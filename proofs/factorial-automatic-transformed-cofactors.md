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
also a positive integer. Then \(\gcd(M_d,q_0)=1\), and, for every fixed \(\eta<4\sqrt{\mathrm e}\) and sufficiently large \(n\),
\[
                          \operatorname{sf}(q_0 M_d)>n^\eta .
 \tag{1}
\]
If \(c>0\) the stronger individual bound \(\operatorname{sf}(M_d)>n^\eta\) holds; if \(c<0\) it holds for \(q_0\). In particular the two naturally associated cofactors cannot both be squares, or have the same absolute squareclass. The stronger exponent uses divisibility at all small primes outside the polynomial-size excluded product, not just at top-half test primes.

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
Thus the signed squarefree parts of \(s q_0\), \(-s M_d\), and \(-q_0 M_d\) all split at every such test prime. Whenever the corresponding signed class is nontrivial and of absolute size at most \(n^\eta\), the uniform quadratic prime-in-interval estimate supplies an inert prime in \((n/2,n]\), a contradiction. One may use [Thorner–Zaman, Theorem 1.4](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-p.pdf) and take \(\eta\) sufficiently small: the inert class gains from a possible real exceptional contribution, and the dyadic difference still gives \(\gg n/\log n\) test primes. The exclusions \(r_0\mid A_d c p\) cost only \(O_c(1)\) of these since \(A_d<n^4\). The signed classes asserted in (1), and the individual bounds with the indicated signs of \(c\), are negative and hence nontrivial. This already proves a small positive exponent. Section 3 proves the stronger exponent stated in (1).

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

## 3. All small factorial primes give the larger exponent

For any of the nontrivial signed classes specified after (4), the same congruences hold at **every** prime \(r_0\le n\) outside \(pA_d c\). In fact \(r_0\mid F/A_d\) for each such prime. More generally, if \(M_d,M_{d'}\) are two transforms and their relative squarefree part is nontrivial, its quadratic character is also \(+1\) on all primes \(r_0\le n\) outside \(p c A_d A_{d'}\). In all these cases the excluded integer \(m\) has polynomial size in \(n\).

Suppose for contradiction that the squarefree part in one of these claims has absolute value at most \(n^{4\sqrt{\mathrm e}-\epsilon}\). Write \(\chi\) for its nonprincipal quadratic character, and \(m_0\) for \(m\) times its conductor. Thus \(m_0\) has polynomial size and every prime \(\le n\) prime to \(m_0\) has character \(+1\). Choose a fixed \(\vartheta<\sqrt{\mathrm e}\) sufficiently close to it that the conductor is \(O(n^{4\vartheta-\epsilon/2})\), and put \(x=n^\vartheta\). Since \(\vartheta<2\), an integer \(a\le x\) with \((a,m_0)=1\) can have \(\chi(a)=-1\) only if it has a prime divisor \(r>n\), of which there is at most one.

Put \(d_0=\varphi(m_0)/m_0\gg1/\log\log n\). The count of all coprime \(a\le x\) is \(x d_0+O(\tau(m_0))\). For \(n<r\le x/n^\rho\), with a small fixed \(\rho>0\), the count of coprime multiples contributes at most
\[
       x d_0\sum_{n<r\le x}\frac1r
                   +O(x n^{-\rho}\tau(m_0))
            = x d_0(\log\vartheta+o(1)).
\]
Terms with \(r\mid m_0\) only decrease the count. For \(r>x/n^\rho\), write \(a=rv\) with \(v\le n^\rho\). The prime upper bound \(\pi(x/v)\ll x/(v\log x)\), uniform here for \(\rho\) small, gives a contribution
\[
 \ll \frac{x}{\log x}\sum_{\substack{v\le n^\rho\\(v,m_0)=1}}\frac1v
       \ll x d_0(\rho+o(1)).
\]
For the second estimate, Möbius inversion gives the coprime harmonic sum as
\(d_0(\rho\log n+\gamma+\sum_{r\mid m_0}\log r/(r-1))
 +O(\tau(m_0)\log(2m_0 n)/n^\rho)\).
The prime sum in parentheses is \(O(\log\log n)\) by truncating at \(\log(2m_0)\). Choosing \(\rho\) small since \(2\log\vartheta<1\) yields a positive lower bound \(\gg x d_0\) on the character sum over the coprime integers.

On the other hand, expand the coprimality condition for \(m_0\) by Möbius inversion and use the [Burgess character-sum bound](https://arxiv.org/abs/1203.5219) with a sufficiently large **fixed** moment parameter. The odd part of the quadratic conductor is squarefree, and the factor at 2 has conductor at most 8 and can be separated by residue classes. Since the conductor is a fixed power below \(x^4\), the bound is \(O(x n^{-\delta})\) for some \(\delta>0\), even after the factor \(\tau(m_0)=n^{o(1)}\). This contradicts the positive lower bound. Consequently (1) and the signed individual bounds hold for all \(\eta<4\sqrt{\mathrm e}\). The same argument proves that for two transforms, their relative kernel is either 1 or larger than \(n^\eta\) in this range. This uses the actual factorial congruence (4); it makes no assertion about general residue representation algorithms or about the existence of the owner.

## 4. Logarithmic rank up to the quadratic scale

Fix \(\delta>0\). For \(c>0\), **every** actual square owner with \(n<p\le n^{2-\delta}\) supplies \(\gg\log n\) transforms whose absolute squareclass span has rank \(\gg\log n\). This does not require \(p<2n\). For \(c<0\) the same rank conclusion holds for \(p\le n^{4/3-\delta}\) if \(p^3\nmid n!+c\), or for \(p\le n^{2-\delta}\) if \(p^3\mid n!+c\) and \(p\equiv3\bmod4\).

Indeed vary the division base \(a\) through \([n/2,n]\), writing \(p=ab+r\) with \(b=\lfloor p/a\rfloor\) and \(0<r<a\). The quotient is monotone and has \(O(p/n)\) possible values, so one constant-quotient run has length \(\gg n^2/p\). On it \(b<a\) for large \(n\). If \(b=r>1\) then \(p=b(a+1)\), impossible; a repeated \(1\) is harmless. Consequently \(4abr\mid n!\) just as for the base \(a=n\), and \(d=|2ab-p|\) gives \(p^2-d^2=4abr\). On a subrun without a sign change these \(d\)'s are a progression of step \(\pm2b\). Take \(L=\lfloor b_1\log n\rfloor\) consecutive indices in such a run, for a sufficiently small absolute \(b_1>0\). For \(c>0\) every corresponding squarefree part exceeds \(n^4\) by Section 3. Since the product of all primes \(\le2L\) and all primes dividing \(2b\) is \(<n^4\) for small \(b_1\), each squarefree part has a prime coordinate \(q>2L\) with \(q\nmid2b\).

In the parity matrix restricted to these coordinates, every row is nonzero and every column has support at most two. Indeed a shared prime divides the difference of the squared offsets, and the offsets are distinct modulo that prime along the progression, so only the two residues \(d,-d\) can share it. Such a matrix has rank at least half the row count: a weight-one column forces the corresponding coordinate of a left-null vector to vanish, and weight-two columns force equality along the graph of their two endpoints. A free component has at least two vertices because no row is zero, so the left nullity is at most half the number of rows.

For \(c<0\) and depth exactly two, if \(p\le n^{4/3-\delta}\) the constant-quotient run is longer than \(\sqrt p\log p\) by a power of \(n\). Completion of the quadratic-character sum in Section 2, along this progression of step \(\pm2b\bmod p\), gives a half minus \(o(1)\) nonresidues on a subrun without a sign change. Partitioning into logarithmic blocks yields one with a positive proportion of such offsets. On those rows the individual kernel is nontrivial and hence again exceeds \(n^4\); apply the same rank argument after selecting them. For \(p^3\mid n!+c,\ p\equiv3\bmod4\), every offset already has character \(-1\). These are rank constraints on a forced family of transforms of one actual cofactor; no upper bound on their rank is established here.

## 5. Many independently forced large primes

The rank statement strengthens from logarithmic length to the length of the constant-quotient run. For each fixed \(c>0\) and \(\delta>0\), every actual owner \(n<p\le n^{2-\delta}\) forces \(\gg n^2/p\) independent squareclasses among the \(M_d\)'s, supported by prime coordinates **above \(n\)**. For \(c<0\) the same applies under the two square-depth conditions in Section 4, with the respective prime ranges stated there. For \(p\le(2-\epsilon)n\) and the same sign or depth conditions, \(\gg_\epsilon n\) classes are independent and can be assigned different prime coordinates above \(n\).

Indeed \(q_0\) has no prime factor \(\le n\): for every such prime \(v_q(F)>v_q(c)\) for sufficiently large \(n\), so \(F/|c|+s\) is a unit there. Also each prime \(q\le n\) dividing \(M_d\) must divide \(A_d\), since otherwise \(F/(|c|A_d)\) is zero modulo \(q\). It follows that the product of the prime coordinates at most \(n\) in the squarefree part of \(M_d\) is at most \(A_d<p^2<n^4\). Every transform whose kernel is nontrivial in the signed sense of Section 3 has squarefree part larger than \(n^4\), so it has a prime coordinate above \(n\).

Use an entire constant-quotient subrun of length \(\gg n^2/p\) from Section 4, of length at most \(n\) and without a sign change of \(2ab-p\). Any prime \(q>n\) is coprime to its step \(2b\); the offsets \(d\) are distinct modulo \(q\) on the subrun. If it divides two transforms it divides \(d^2-e^2\), so it occurs in at most two members. The same graph-rank argument now proves rank at least half the number of retained transforms. For \(c>0\) all are retained, and for \(c<0\) in the stated regimes a positive proportion are retained by the character argument (or all in the deeper fixed-sign case). Finally if \(p\le(2-\epsilon)n\), choose all odd \(d\) up to \(\min(\epsilon n,n/2)\). They are valid automatic divisors, and no prime above \(n\) can divide their nonzero differences \(d^2-e^2\), since both \(d+e\) and \(|d-e|\) are at most \(n\). This gives the separate distinct-coordinate assertion.
