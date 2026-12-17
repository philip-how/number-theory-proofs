# Primitive lift depth in normalized intrinsic cyclotomic layers

*AI-assisted proof note, December 2026. These are exact local identities for actual primitive divisors. They do not bound their primitive lift depth or settle squarefree infinitude.*

Let \(a\ge2\) be an integer, \(p\ge5\) a prime not dividing \(a\), and \(d=\operatorname{ord}_p(a)>2\). Write \(Q=\Phi_d\), \(D=\varphi(d)\), \(k=v_p(Q(a))=v_p(a^d-1)\), and let \(\zeta\in\mathbb Z_p^\times\) be the unique \(d\)-th root of unity congruent to \(a\bmod p\). Put
\[
 F(X)=XQ''(X)-(D-1)Q'(X),\qquad
 U_h=\frac{\Phi_{p^h d}(a)}{p\,a^{\varphi(p^h d)/2}}\quad(h\ge1).
\]
The normalization is reciprocal, and the denominator apart from its single \(p\) is a \(p\)-adic unit. If \(d\) is not a power of 2, let \(\sigma=v_p(F(\zeta))\), which is finite. Then whenever \(k+h-1>\sigma\),
\[
 \boxed{\ v_p\!\left(\Phi_{p^h d}(a)-p\,a^{\varphi(p^h d)/2}\right)=k+h+\sigma.\ }
 \tag{1}
\]
In particular if \(\sigma=0\), the law holds for every \(h\ge1\). If \(d=2^j\), \(j\ge2\), the formula instead is
\[
 \boxed{\ v_p\!\left(\Phi_{p^h d}(a)-p\,a^{\varphi(p^h d)/2}\right)=2k+2h-1.\ }
 \tag{2}
\]
In the odd prime-power order and dyadic times odd prime-power order cases, \(\sigma=0\) for every primitive \(p\), with no assumption on the size of the residual index \((p-1)/d\).

## Split factorization and the linear term

Set \(x=a^{p^{h-1}}=\zeta(1+w)\). By lifting the exponent, \(v_p(w)=t=k+h-1\). The standard identity \(\Phi_{pd}(X)=Q(X^p)/Q(X)\) for \(p\nmid d\) gives \(\Phi_{p^h d}(a)=Q(x^p)/Q(x)\). All roots of \(Q\) are in \(\mathbb Z_p\) because \(d\mid p-1\), and they have different reductions. The root \(\zeta\) contributes
\[
 \frac{(1+w)^p-1}{pw}
 =1+\frac{p-1}{2}w+O(p^{2t}).
\]
The term of degree \(p-1\) has coefficient \(1/p\) but still has valuation at least \(2t\), since \(p\ge5\). Every other root \(\rho\ne\zeta\) contributes
\[
 \frac{x^p-\rho}{x-\rho}
 =1+\frac{(p-1)\zeta}{\zeta-\rho}w+O(p^{2t}).
\]
All its denominators at \(\zeta\) are \(p\)-adic units. Since \(x^{(p-1)D/2}=(1+w)^{(p-1)D/2}\), multiplying these quotients and dividing by the normalization gives
\[
 U_h
 =1+\frac{p-1}{2}\frac{F(\zeta)}{Q'(\zeta)}w+O(p^{2t}).
 \tag{3}
\]
Here we used \(\sum_{\rho\ne\zeta}1/(\zeta-\rho)=Q''(\zeta)/(2Q'(\zeta))\) and \(Q'(\zeta)\) is a unit. If \(t>\sigma\), the linear term has exact valuation \(t+\sigma\), proving (1).

For a non-dyadic \(d\), \(F(\zeta)\ne0\): its degree is at most \(D-2\) and \(Q\) is irreducible, so a zero at \(\zeta\) would force \(F\) to vanish identically. The coefficient of \(X^{i-1}\) in \(F\) is \(i(i-D)\) times the coefficient of \(X^i\) in \(Q\), so this would give \(Q(X)=X^D+1\). Then \(d\mid2D\), impossible if \(d\) is odd or has an odd factor (in the even case with an odd factor, \(2D<d\)). The resultant \(\operatorname{Res}(Q,F)\) is thus a nonzero integer. The Möbius expression below changes sign under \(\zeta\mapsto\zeta^{-1}\), so the inverse root has the same \(\sigma\). In particular \(2\sigma\le v_p(\operatorname{Res}(Q,F))\).

## Pure dyadic order

Here \(Q(X)=X^D+1\) and \(p\equiv1\bmod4\). Put \(Y=-x^D\), so \(v_p(Y-1)=t\), and \(m=(p-1)/2\). The quotient is exactly
\[
 U_h=\frac1p\sum_{j=-m}^{m}Y^j.
\]
For \(z=Y-1\), the coefficient of \(z^2\) in this expression is \((p^2-1)/24\), a \(p\)-adic unit, and the \(z^3\) coefficient is its negative. For example, pair \(Y^j+Y^{-j}-2=(Y^j-1)^2/Y^j\); its first two coefficients are \(j^2,-j^2\), and \(\sum_{j=1}^m j^2=p(p^2-1)/24\). Terms of order four and higher lose at most one factor of \(p\) from division by \(p\), so have valuation at least \(4t-1\ge2t+1\). Thus \(v_p(U_h-1)=2t\), proving (2).

## Odd rank and a numerical nondegeneracy test

Write \(d=2^j m\) with \(m>1\) odd. For \(j\ge1\) let \(c=2^{j-1}\), \(\epsilon=1\); for \(j=0\) let \(c=1\), \(\epsilon=-1\). Put
\[
 H_m(B)=\sum_{\substack{v\mid m\\v<m}}
 \mu(m/v)v\,\frac{B^v-\epsilon}{B^v+\epsilon}.
\]
The cyclotomic quotient at the root gives
\[
 F(\zeta)/Q'(\zeta)=cH_m(\zeta^c).
 \tag{4}
\]
Indeed \(Q(X)=\prod_{v\mid m}(X^{cv}+\epsilon)^{\mu(m/v)}\); isolate the vanishing \(v=m\) factor and take the log derivative of the other factors. The relation \(\sum_{v\mid m}\mu(m/v)v=\varphi(m)\) combines the remaining constant term with the displayed fractions. Replacing \(\zeta\) by \(\zeta^{-1}\) negates each fraction. If \(m=r^b\) with \(r\) odd prime, the sum has just one term, \(v=r^{b-1}\). Since \(\zeta^{cv}\) has order \(r\) or \(2r\) modulo \(p\), and the sign in the fraction is as above, both numerator and denominator are units. This proves the stated \(\sigma=0\) cases.

For a size test at composite odd rank, let \(B=a^c\ge2\), and put \(S=\sum_{v\mid m,\ v<m,\ \mu(m/v)\ne0}v\). Write \(N\) for the integer obtained by clearing denominators in \(H_m(B)\) with the product of \(B^v+\epsilon\) over those \(v\). Then
\[
 0<|N|\le 3S B^S.
 \tag{5}
\]
For nonvanishing, the constant part of the sum is \(\varphi(m)-m\). When \(\epsilon=1\) the absolute correction is at most \(2\sum_{v\ge1,\ v\ \mathrm{odd}}v/2^v=20/9\). When \(\epsilon=-1\) it is at most \(2+(16/7)(10/9-1/2)<4\). For odd composite \(m\ne9\), \(m-\varphi(m)\ge5\): the smallest prime factor of \(m\) gives \(m-\varphi(m)\ge m/q\ge5\). For \(m=9\) and for odd prime \(m\), there is one nonzero term directly. For the height bound, the product of the positive-sign denominators is at most \(eB^S\) and the corresponding fractions are less than 1 in absolute value; the negative-sign denominators have product at most \(B^S\) and each fraction is at most 3.

All these denominator factors are units modulo \(p\). If \(p>3SB^S\), then (5) proves \(\sigma=0\). More generally if \(p^k>3SB^S\), then \(\zeta\equiv a\bmod p^k\) identifies \(\sigma=v_p(N)<k\), and (1) holds from \(h=1\) with this possibly nonzero offset. For \(m\) a product of two distinct odd primes \(r,s\), the exponent \(S=r+s+1\).

Degeneracy can occur at actual primitive divisors. For \(a=2,\ p=330569\), the exact order is \(82642=2\cdot7\cdot5903\), and \(k=1\). For instance the proper prime-quotient powers \(2^{d/2},2^{d/7},2^{d/5903}\) modulo \(p\) are \(330568,171582,16384\). Substituting \(\zeta\equiv2^p\bmod p^2\) in (4) gives \(\sigma=1\) (the sum divided by \(p\) is \(214907\bmod p\)). Direct modular evaluation of the normalized integer differences for \(h=1,\ldots,6\) gives valuations \(3,4,5,6,7,8\), agreeing with (1) whenever its strict threshold applies. The [exact modular checker](../code/cyclotomic-intrinsic-lift-tower.js) also verifies the classical base-2 Wieferich examples 1093 and 3511 and three dyadic controls. To reproduce the differences without expanding large polynomials, it uses the Möbius products for \(Q(x^p)/Q(x)\), dividing the numerator and denominator for the \(v=m\) factor by \(p^t\) before inversion and keeping the corresponding extra \(t\) digits.


## Fixed odd block times a new prime

The exceptional slope can also be excluded at much smaller heights for some composite orders. Fix \(a,j\) and a fixed odd \(R>1\), let \(m=Rr\) for a prime \(r\nmid R\), and write \(p=1+M_0\ell r\), \(M_0=2^jR\). Use \(c,\epsilon\) as above, put \(B=a^c\), and set \(f(Z)=(Z-\epsilon)/(Z+\epsilon)\). Define
\[
 A_R=\sum_{v\mid R}\mu(R/v)v f(B^v),\qquad
 J_R(X)=\sum_{v\mid R,\,v<R}\mu(R/v)v f(X^v).
\]
The real number \(A_R\) is positive: its constant part is \(\varphi(R)\), and the same correction bounds as in (5) suffice for \(R\ge5\). For \(R=3\), \(3f(B^3)-f(B)>0\) directly for either sign. Splitting the divisors of \(m\) according to whether they contain \(r\) yields
\[
 H_m(B)=rJ_R(B^r)-A_R.
\]
If \(\sigma>0\), this gives \(J_R(B^r)\equiv-M_0\ell A_R\bmod p\). Now \(B^r\) has exact order \(2R\) for \(\epsilon=1\), \(R\) for \(\epsilon=-1\). Clear denominators and take the norm of \(J_R(\omega)+M_0\ell A_R\) over the corresponding cyclotomic field, with \(\omega\) of that order. The result is a nonzero integer polynomial in \(\ell\) of degree at most \(\varphi(R)\): each \(J_R\) at a complex conjugate of \(\omega\) is purely imaginary, whereas the shift is real and positive. None of the cleared denominators vanishes at the relevant reduction modulo \(p\). Thus \(\sigma>0\) implies \(p\ll_{a,j,R}\ell^{\varphi(R)}\), and in particular \(r\ll_{a,j,R}\ell^{\varphi(R)-1}\). In fact let \(R_0=\operatorname{rad}(R)\) and \(L=R/R_0\). Every nonzero Möbius coefficient in \(J_R\) comes from \(v=Lw\), so \(J_R(X)=LJ_{R_0}(X^L)\). At the chosen root this descends to the cyclotomic field of order \(2R_0\) or \(R_0\). Thus the degree and exponent \(\varphi(R)\) can both be replaced by \(\varphi(R_0)\); in particular \(R=q^b\) uses \(q-1\).

For \(R=3^b\) one can exclude slope degeneracy for **every** residual \(\ell\) once \(r\) is sufficiently large, with \(a,j,b\) fixed. Put \(w=R/3\). Since \(f(Z)^2=-1/3\) at a primitive root of order 6 for the positive denominator or order 3 for the negative denominator, the slope congruence implies
\[
 p\ \bigm|\ D_1\ell^2+C_1
\]
for fixed positive integers \(D_1,C_1\) proportional to \(3(M_0A_R)^2,w^2\), respectively. The positive quotient \(K=(D_1\ell^2+C_1)/p\) satisfies \(K\equiv C_1\bmod\ell\). Bounded \(\ell\) cannot occur for arbitrarily large \(r\). For \(\ell>C_1\) and \(r\) sufficiently large the upper bound \(K\le (D_1/M_0)\ell/r+C_1/p<\ell\) forces \(K=C_1\). Equating then gives
\[
 \ell/r=\frac{w^2}{3M_0A_R^2}.
\]
This is a fixed positive rational smaller than 1: \(A_R=w[3f(B^{3w})-f(B^w)]\ge(2/3)w\) in the positive-denominator case and \(\ge(6/7)w\) in the negative-denominator case; also \(M_0\ge3w\). Its reduced denominator is therefore greater than 1 and must divide the prime \(r\), impossible for all sufficiently large \(r\). This is an exact first-order tower law in this composite slice, not an exclusion of a primitive Wieferich lift.


For completeness, the same fixed-block norm improves by one power outside the central residual range. Let \(D_0=\varphi(\operatorname{rad}(R))\) using this descent. The norm after clearing denominators may be taken as \(N(\ell)=\sum_{i\ \mathrm{even}} A_i\ell^i\) of degree \(D_0\), with nonnegative integer coefficients and \(A_0,A_{D_0}>0\). Each conjugate pair contributes a constant times the sum of two squares: the square of the real shift and the squared magnitude of the imaginary value of \(J_R\). This value is nonzero at all the roots by (4) and the nonvanishing argument for \(F\) at non-dyadic order. If \(D_0\ge4\) and \(r\) exceeds a sufficiently large fixed multiple of \(\ell^{D_0-2}\), then \(N(\ell)/p<\ell\), and it is congruent to \(A_0\bmod\ell\). Apart from bounded \(\ell\), this forces \(N(\ell)/p=A_0\). The resulting equation implies \(\ell\mid A_0M_0r\), and \(\ell<r\) forces \(\ell\mid A_0M_0\), reducing again to bounded \(\ell\), impossible for large \(r\). Thus the slope is nonzero already in this larger range.

At the opposite end, if \(\ell\) exceeds a sufficiently large fixed multiple of \(r^{D_0-2}\), then any degeneracy forces
\[
 p=\frac{1}{A_{D_0}}\sum_{i\ \mathrm{even}}A_i(M_0r)^{D_0-i},
 \qquad r\mid\ell
\]
for sufficiently large prime \(r\). Substitute \(\ell\equiv-(M_0r)^{-1}\bmod p\) into the norm; the even reversed polynomial is a multiple of \(p\), and its quotient by \(p\) is less than \(r\) and is \(A_{D_0}\bmod r\). The displayed equality follows, and reduction modulo \(r^2\) gives the divisibility. This is only a necessary shape, not a complete large-residual exclusion.


One more quotient improves the small-residual threshold to
\[
 r\ll_{a,j,R}\ell^{D_0-2-1/(D_0-2)}
 \qquad(D_0\ge4)
\]
as a necessary condition for an exceptional slope at large \(r\). To prove it, put \(x=\ell,\ C=A_0\) and let \(K=C+u x=N(x)/p\) as above, with an integer \(u\ge0\) when \(x>C\). If \(u=0\), then \(x\mid C M_0r\) and there is no large case with \(r>x\). If \(u>0\), \(C+u x\) divides the value at \(x\) of the integer polynomial
\[
 T(X)=(N(X)-C)/X-u.
\]
Reduce \(u^{D_0-1}T(x)\) modulo \(C+u x\) by substituting \(x=-C/u\) after clearing denominators. Its residue is the negative of
\[
 H(u)=u^{D_0}N(-C/u)/C
     =u^{D_0}+\sum_{i\ \mathrm{even},\,i\ge2} A_i C^{i-1}u^{D_0-i}.
\]
Thus \(C+ux\mid H(u)\). Put \(V=H(u)/(C+ux)>0\) and \(H_0=H(0)>0\); then \(CV\equiv H_0\bmod u\). If \(r\) exceeds a sufficiently large constant times the claimed power of \(x\), the bound \(u\ll x^{D_0-2}/r\) yields \(u^{D_0-2}\ll x\) with as small an implied factor as needed. Hence \(CV\ll u^{D_0-1}/x<u/2\). Bounded \(u\) already makes \(x\) bounded via \(C+ux\mid H(u)\). For large \(u\), also \(H_0<u/2\), and therefore \(CV=H_0\). Now \(H(u)-H_0=Vux\) is divisible by \(u^2\), so \(u/\gcd(u,V)\mid x\). The original equation moreover implies \(x\mid u+C M_0r\), since \(N(x)-C\) is divisible by \(x^2\). As \(r\) is prime and \(r>u\) in this range, this forces \(u/\gcd(u,V)\mid C M_0\). But \(V=H_0/C\) is fixed, a contradiction for large \(u\). In particular when \(\operatorname{rad}(R)=5\), exceptional slopes require \(r\ll\ell^{3/2}\) in place of \(\ell^2\). This argument concerns the slope only, not the primitive valuation \(k\).

The whole tower measures the valuation at the original primitive layer. Neither the unit slope cases nor the bounded slope correction provide an upper bound on \(k\).
