# Canonical continued-fraction midpoints and residual exclusions for factorial cofactors

*AI-assisted proof note. Unconditional. The midpoint is a necessary condition on the actual cofactor, and the residual argument excludes specified parity-cofactor families. Neither excludes an arbitrary isolated square divisor.*

Fix a nonzero integer \(c\), and for a sufficiently large \(n\) put \(C=|c|\), \(N=n!/C\), \(s=\operatorname{sgn}c\), and
\[
               N=a b^2,\qquad N+s=D y^2,\qquad \Delta=aD ,
\]
with \(a,D\) positive squarefree. Assume \(D>1\); then \(a>1\) and \((a,D)=1\). The [pointwise Pell primitivity theorem](factorial-valuation-mass-pell-primitivity.md) says that
\[
              \varepsilon=(y\sqrt D+b\sqrt a)^2
                =2N+s+2by\sqrt\Delta
\]
is the fundamental totally positive norm-one unit in the full real quadratic ring. This also holds for the moving shifts in the pointwise range of that theorem. It is not a square in the quadratic field: its positive square root is negated by the nontrivial automorphism of \(\mathbb Q(\sqrt a,\sqrt D)\) fixing \(\sqrt\Delta\). Therefore no norm-minus-one unit exists. The unit is integral even in the order \(\mathbb Z[\sqrt\Delta]\), so it is fundamental in that order too. No effective radical theorem is needed for these nonprincipal applications.

## Least ordinates for both norm equations

The positive pairs \((a b,y)\) and \((D y,b)\) are respectively the least solutions of
\[
                  x^2-\Delta u^2=-sa,\qquad
                  x^2-\Delta u^2=sD,\qquad x,u>0.
\]
For either fixed norm \(\pm m\), where \(m=a\) or \(D\), every such \(x\) is divisible by \(m\). Thus the quotient of two positive solutions of that same norm is an integral norm-one unit in \(\mathbb Z[\sqrt\Delta]\): multiply by the conjugate of the denominator and divide by the signed value \(\pm m\), checking both integer coefficients. The displayed solution in each case has positive real value \(\sqrt m\sqrt{\varepsilon}\). Every positive solution is larger than \(\sqrt m\), while dividing the displayed solution by \(\varepsilon\) puts it below \(\sqrt m\). It is therefore least. The ordinate is strictly increasing with the real value on this positive branch.

In particular the least ordinate of the first equation is the actual \(y\). For a prime \(p>C\), \(p^2\mid n!+c\) if and only if \(p\mid y\) (one can weaken \(p>C\) to \(p\nmid C\)). This is an **unconditional** nonprincipal version of the previous [least-ordinate reduction](factorial-pell-squarepart-reduction.md), whose radical argument imposed a different input. It is an exact characterization, not an estimate on prime divisors of this ordinate.

## The forced midpoint

Let \(L\) be the period length of \(\sqrt\Delta\), let \(m=\min(a,D)\), \(M=\max(a,D)\), and let \((P_j,Q_j)\) be the usual convergents, starting with \(j=0\). Let \(Q_i^{\rm cq}\) denote the denominator of complete quotient \(i\). Then
\[
 L\ \text{is even},\qquad Q_{L/2}^{\rm cq}=m,\qquad
 (-1)^{L/2}=s\,\operatorname{sgn}(a-D).
 \tag{1}
\]
The numerator of that complete quotient is \(m\lfloor\sqrt{M/m}\rfloor\); the central partial quotient is \(2\lfloor\sqrt{M/m}\rfloor\), and the adjacent complete denominator is
\[
                         M-m\lfloor\sqrt{M/m}\rfloor^2.
\]
The classical continued-fraction identities and the notion of central norm are discussed by [Mollin and Srinivasan](https://doi.org/10.4153/CMB-2011-118-9). Here the new input is the unconditional factorial unit primitivity, which selects the midpoint rather than an arbitrary repetition in a Pell orbit.

For the proof, the candidate \(P/Q\) is \(D y/b\) if \(D<a\), and \(a b/y\) if \(a<D\). In both cases it is reduced by \(D y^2-a b^2=s\), and its norm numerator is
\[
                    P^2-\Delta Q^2=\sigma m,\qquad
                    \sigma=s\,\operatorname{sgn}(a-D).
\]
Since \(M\ge m+1\), even the negative-sign case gives
\(\sqrt\Delta+P/Q\ge\sqrt{mM}+\sqrt{m(M-1)}>2m\).
Thus Legendre's criterion makes \(P/Q=P_j/Q_j\) a convergent. Its complete denominator at \(i=j+1\) is \(m\), by the convergent norm identity. The formula for the complete numerator at \(i\), namely
\[
          (-1)^j(P_jP_{j-1}-\Delta Q_jQ_{j-1}),
\]
shows that this numerator is a multiple of \(m\).

For a reduced complete quotient \((\sqrt\Delta+u_i)/q_i\), one has \(0<\sqrt\Delta-u_i<q_i\). Reflection sends the state \((u_i,q_i)\) to \((u_{i+1},q_i)\), where \(u_{i+1}=a_i q_i-u_i\) and \(a_i\) is the partial quotient. This is an involution on the reduced states, with unchanged partial quotient. Together with the involution \((u,q)\mapsto(u,(\Delta-u^2)/q)\) it gives the usual recurrence, so reflection reverses the cyclic period. The state at the period endpoint, \((\lfloor\sqrt\Delta\rfloor,1)\), is fixed by reflection. At \(i\) both \(u_i,u_{i+1}\) are multiples of \(m\) in \((\sqrt\Delta-m,\sqrt\Delta)\), so they agree and this state too is fixed. Hence \(L\mid 2i\). The candidate's real height is \(P+Q\sqrt\Delta=\sqrt m\sqrt\varepsilon<\varepsilon\), since \(m\le a\le N<\varepsilon\). The period is even (negative Pell is unsolvable) and its standard Pell unit at convergent \(L-1\) is \(\varepsilon\). Increasing convergent heights imply \(0<i<L\), hence \(i=L/2\). This gives (1), and the exact central numerator and neighbors follow from the reduced bound and recurrence.

In particular for \(D<a\), the original square part \(y\) is \(P_{L/2-1}/D\) and the corresponding denominator is \(b\). For \(a<D\), the square part is the midpoint convergent denominator and \(P_{L/2-1}/a=b\). These also give exact converse checks for a proposed \(D>1\) coprime to \(a\), requiring \(D\ne a\) and the indicated midpoint sign. At \(D=\exp(o(n))\), the central partial quotient is at least \(\exp((\log2/2-o(1))n)\): the squarefree factorial kernel satisfies \(\log a=(\log2+o(1))n\). To see the latter, for \(p>\sqrt n\) the factorial valuation is \(\lfloor n/p\rfloor\); the prime number theorem applied to odd floor bins gives \(\sum_{k\ {\rm odd}}(1/k-1/(k+1))=\log 2\), and the small-prime and truncated-bin contributions vanish after dividing by \(n\). Fixed normalization changes log kernel size by \(O_c(1)\). Also \(L\gg n\log n/\log(2\Delta)\) by the height of \(\varepsilon\) and the upper bound \(2\sqrt\Delta\) on the periodic partial quotients.

## A unique relation among the ramified prime ideals

For squarefree \(k\) supported on ramified primes of \(\mathbb Q(\sqrt\Delta)\), let \(I_k\) be the product of their prime ideals. In this field, among nonempty such subsets there is exactly one whose product is principal with a totally positive generator. The product is \(I_D\) for \(s=+1\) and \(I_a\) for \(s=-1\).

Indeed \(D y+b\sqrt\Delta\) and \(a b+y\sqrt\Delta\) have norms \(sD\) and \(-sa\), respectively; take the one of positive norm. Its norm is squarefree and its positive real embedding implies total positivity, giving the claimed generator. For uniqueness, if \(I_k=(\alpha)\) with \(\alpha\) totally positive then \(N(\alpha)=k\) and \(\alpha^2/k=\varepsilon^j\). If \(j\) is even, \(\sqrt k\) would be totally positive in the quadratic field: this forces \(k=1\), since a nonrational square root has conjugate of opposite sign. So a nonempty relation has odd \(j\). Taking the symmetric difference of any two would give a totally positive generator (divide their product by the common rational prime factors) of even exponent, hence the empty relation. This proof concerns the ramified factors already given by the factorial normalization; it is not a procedure to recover factors of an unknown discriminant.

## Exact exclusions from small residual units

Take positive integers \(z,t\) and put \(r=D z^2-a t^2\ne0\). If \(|r|\mid 2zt\) and \(|r|\mid 2Dz^2\), then
\[
            U=\frac{(z\sqrt D+t\sqrt a)^2}{|r|}
\]
is an integral totally positive norm-one unit. Every such pair has \(z\ge y\): in general \(1<U\le4Dz^2+2\) by writing \(a t^2=D z^2-r\) and using \(|r|\ge1\), whereas \(\varepsilon>4D y^2-4\). If \(z<y\) the integer gap is more than enough to give \(1<U<\varepsilon\), contrary to primitivity.

In particular a cofactor \(D=a t^2+r\), \(0<|r|\mid 2t\), cannot occur with any square part \(y^2>1\), by taking \(z=1\). The symmetric rays \(a=D t^2+r\), \(0<|r|\mid2t\), are excluded when \(y>t\), by taking the first variable \(z=t\) and the second one equal to 1. This last condition is automatic on sufficiently large factorial rows satisfying such a ray: \(a\ge Dt^2-2t\) and the factorial square multiplier \(b\) tends to infinity. These are restrictions on specified parity cofactors, not a theorem about generic cofactors.

There is also an exact residual-value restriction when \((z,t)=1\): under the same divisibilities,
\[
                               r\in\{D,-a,s,-s\Delta\}.
\]
Indeed \(U=\varepsilon^j\). If \(j\) is even, compare \((z\sqrt D+t\sqrt a)/\sqrt{|r|}\) with the norm-one unit \(\varepsilon^{j/2}\) in \(\mathbb Q(\sqrt\Delta)\). After division by \(\sqrt D\) the numerator lies in that field, so \(|r|\) has squareclass \(D\) or \(a\); computing the norm in these two cases forces respectively positive or negative \(r\). If \(j\) is odd, divide the same expression by \(y\sqrt D+b\sqrt a=\sqrt{\varepsilon}\). The ratio of the two numerators belongs to \(\mathbb Q(\sqrt\Delta)\); therefore \(|r|\) has squareclass 1 or \(\Delta\). Taking norms forces the respective signs \(s\) or \(-s\). Finally the primitive-pair divisibilities imply \(|r|\mid2\gcd(z,a)\gcd(t,D)\mid2\Delta\). If \(\Delta\) is even, \(D z^2-a t^2\) cannot be \(0\bmod4\) for coprime \(z,t\), since exactly one of \(a,D\) has valuation one at \(2\). Hence \(r\) is squarefree in either parity case, giving the exact four values.

For a relative spacing variant allow \(U\) to be nonintegral, but suppose \(|r|\le R\) is supported on a fixed finite set of primes \(\mathcal S\) and \(z<y\). At any split \(q\in\mathcal S\), the two valuations of \(U\) are \((v,-v)\) with \(|v|\le v_q(|r|)\); at inert and ramified primes the norm-one condition forces zero. Outside \(\mathcal S\), \(U\) and its inverse are integral. Two such \(U\)'s with the same valuation patterns have a norm-one unit quotient in \((\varepsilon^{-1},\varepsilon)\), so are equal. For each fixed sign of \(r\), equality determines the ratio \(t/z\) (use \(U=(z\sqrt D+t\sqrt a)/|z\sqrt D-t\sqrt a|\)). Thus at most
\[
                       2\prod_{q\in\mathcal S}
                         \left(2\lfloor\log R/\log q\rfloor+1\right)
\]
primitive such pairs occur. This is a constraint on restricted competing residuals, not a general square-root or cofactor count.


## An exact midpoint test for trial prime squares

The earlier [convergent warning](factorial-pell-squarepart-reduction.md#why-a-nearby-convergent-cannot-distinguish-an-exact-hit) explains why mere convergent membership can persist for nonzero remainders. The midpoint, with a support condition that every actual square quotient already has, gives a sharper distinction.

Fix \(p>n\), and compute the trial quotient and remainder
\[
 q=\left\lfloor\frac{N+s}{p^2}\right\rfloor,\qquad
 R=N+s-p^2q.
\]
Assume \(q>0\), every prime factor of \(q\) is greater than \(n\), and \(q=D_0 t^2\) with \(D_0>1\) squarefree. Put \(z=p t\), \(\Delta_0=aD_0\). For an even continued-fraction period of \(\sqrt{\Delta_0}\), use the rational candidate
\[
                    \frac{D_0 z}{b}\quad(D_0<a),\qquad
                    \frac{a b}{z}\quad(a<D_0).
\]
These fractions are reduced by disjoint prime support. If the period is odd or this candidate is not its half-period convergent, there is no hit. If it is the half-period convergent, then \(R=0\) or \(R=2\); the second option is possible only for \(s=+1\), and corresponds exactly to a square hit for the other sign. More precisely **the hit for the selected sign is equivalent to midpoint membership with norm sign \(s\operatorname{sgn}(a-D_0)\)**. This covers every nonprincipal hit under the given fixed-shift hypotheses, since an actual quotient is automatically rough.

For the proof, necessity follows from (1). For sufficiency, the half-period complete denominator divides \(2\Delta_0\), by the [classical central-norm identity](https://doi.org/10.4153/CMB-2011-118-9). In the first branch the candidate norm is \(D_0(s-R)\), so \(|s-R|\mid2a\). But \(s-R=D_0 z^2-N\) is coprime to \(a\), because all primes of \(z,D_0\) exceed \(n\) and \(a\mid N\). In the second branch the norm is \(a(R-s)\), so \(|R-s|\mid2D_0\); now \(R-s=N-D_0 z^2\) is coprime to \(D_0\). In both cases \(R-s\) is odd since \(N\) is even and \(p^2 q\) odd. Therefore \(|R-s|=1\), and the indicated sign selects \(R=0\). In particular it is the *midpoint*, not an unqualified convergent, that eliminates every other remainder in this rough support class.

This is an exact arithmetic test, not a complexity claim or a bound on the number of actual hits.
