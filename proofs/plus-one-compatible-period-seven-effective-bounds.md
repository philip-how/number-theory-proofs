# Effective logarithmic saving at the three-quarters exponent for compatible period seven

AI-assisted proof note, 30 December 2026. Same fixed even dyadic +1 setting as [the companion period-five theorem](plus-one-compatible-short-period-effective-bounds.md): \(X=2^m\), \(p\) odd prime with \(p^2\mid X^2+1\), \(R=(X^2+1)/p^2\) nonsquare. The least positive negative-Pell solution is \((X,p)\), as in the companion proof (a proper odd power gives a nontrivial odd quotient in the X-coordinate). Assume the regular continued fraction of \(\sqrt R\) has least period seven. Then there exist absolute effective constants \(C,c>0\) such that
\[
p\le C X^{3/4}/(\log X)^c.
\]
This is a specific actual compatible-period profile, not a general fixed-shift squarefree-infinitude result. It uses the companion uniform polynomial S-unit lemma (Gyory–Yu).

## 1. Exact period-seven states and height

Write \(y=\lfloor\sqrt R\rfloor\), with complete quotient states \(P_j,Q_j\), digits \(a_j\). The half-period digits are \(k=a_1,l=a_2,m_3=a_3\); symmetry gives the period \((k,l,m_3,m_3,l,k,2y)\), \(Q_3=Q_4\), and no equal consecutive interior \(P_j\), as in the companion matching lemma.

Put \(A=Q_1=R-y^2,\ B=Q_2,\ C_3=Q_3,\ \rho=y-P_2,\ \tau=y-P_3,\ \sigma=y-P_4\). Then
\[
1\le \rho<A,\quad 0\le\tau<B,\quad 0\le\sigma<C_3,
\]
and \(2y=kA+\rho=lB+\rho+\tau=m_3 C_3+\tau+\sigma\). Here \(P_2=y\) would force \(Q_2=1\) and period at most two; all nonnegative remainders follow from the usual reduced complete quotient inequalities. Also \(P_j\ge0\), so every remainder is at most \(y\).

The norm-product recurrences give
\[
AB=A+2y\rho-\rho^2,\quad
BC_3=A+2y\tau-\tau^2,\quad
C_3^2=A+2y\sigma-\sigma^2.
\]
In particular \(B=k\rho+1\). Since \(kA=lB+\tau\) and \(B\equiv1\bmod k\), set the positive integer \(h=(l+\tau)/k\). Substitution gives the exact equations
\[
 A=hB-\rho\tau,\qquad l=kh-\tau,\qquad
 C_3=h(1+k\tau)-\tau^2=h+\tau l,\qquad
 C_3^2=A(1+k\sigma)+\sigma(\rho-\sigma). \tag{1}
\]

Let \(V(a)=\begin{pmatrix}a&1\\1&0\end{pmatrix}\), and write the half matrix \(V(k)V(l)V(m_3)=\begin{pmatrix}u&v\\w&z_1\end{pmatrix}\). The negative Pell palindrome gives
\[
p=u^2+v^2,\qquad X=y p+u w+v z_1. \tag{2}
\]
All digits are positive, so \(X\ge yp\). The row-sum norm of \(V(a)\) is \(a+1\), and \(a_i\le2y/Q_i,\ Q_i\le2y+1\) for reduced complete quotients. Thus, for \(y\ge2\),
\[
p\ll \frac{y^6}{(AB C_3)^2}. \tag{3}
\]
All bounded \(y\) cases are finite and may be absorbed into enlarging an absolute constant.

When \(\sigma\ge1\), \(AB\ge y\rho,\ C_3^2\ge y\sigma\). Equations (2),(3) imply
\[
p^4\ll X^3/(\rho^2\sigma). \tag{4}
\]
It remains to show a logarithmic lower bound on \(\rho^2\sigma\).

## 2. Zero midpoint remainder: a strict exponent saving

If \(\sigma=0\), let \(z=C_3\). Then \(A=z^2\), with \(z\ge2\) since \(A=1\) gives period one. Also \(\tau\ge1\) because \(P_3=P_4=y\) is impossible in a minimal odd period. We have
\[
2y=kz^2+\rho,\quad B=k\rho+1,\quad
Bz=z^2+2y\tau-\tau^2\ge y\tau.
\]
Since \(1\le\rho<z^2\) and \(B\le kz^2\), these imply \(\tau\le2z\). Rearranging the equality for \(Bz\), and putting \(D=\rho-z\tau\), gives
\[
kzD=z^2-z+\rho\tau-\tau^2,\qquad
D(kz-\tau)=(z-1)(z+\tau^2). \tag{5}
\]
For \(k\ge5\), \(kz-\tau\ge kz/2>0\), hence \(D\ge1,\ \rho>z\tau\) and \(k\ll z+\tau^2\). Moreover \(ABz=z^2 Bz\ge yz^2\tau\).

If \(k\ll z\), then \(y\ll z^3\), so \(ABz\ge yz^2\gg y^{5/3}\). This also handles \(k<5\). In the complementary regime, choose the absolute threshold for \(k/z\) large enough that (5) implies \(k\ll\tau^2\); now \(y\ll z^2\tau^2\), \(z\tau\gg\sqrt y\) and \(z\gg y^{1/4}\) because \(\tau\le2z\). Thus \(ABz\ge yz(z\tau)\gg y^{7/4}\). In both regimes \(ABz\gg y^{5/3}\), and (2),(3) give \(p\ll y^{8/3}\), hence
\[
 p\ll X^{8/11}. \tag{6}
\]
This is stronger than the claimed logarithmic saving.

## 3. Nonzero midpoint: bounded polynomial families

Assume \(\sigma\ge1\) and define \(L=2+\rho+\sigma\). We prove \(\log X\ll L^D\) for some absolute effective D.

First suppose \(\tau=0\). Then (1) gives \(C_3=h,\ A=hB,\ l=kh=k C_3\). The equation for the third digit gives \(C_3\mid \rho-\sigma\) since \(m_3 C_3=kA+\rho-\sigma\). If \(\rho\ne\sigma\), then \(C_3\le L\); the midpoint norm \(C_3^2=A+2y\sigma-\sigma^2\) implies \(y\sigma\le C_3^2+\sigma^2\), hence \(y\ll L^2\). Equations (2),(3) bound \(X\) polynomially in L. If \(\rho=\sigma\), then \(C_3^2=A(1+k\rho)=C_3 B^2\), so
\[
 C_3=B^2,\quad A=B^3,\quad l=k B^2,\quad m_3=kB,\quad y=(k B^3+\rho)/2.
\]
Thus (2) gives polynomials in k of bounded degree and rational coefficient heights polynomial in L. We handle these together with the next families.

Now suppose \(\tau\ge1\). We have \(\tau<B=k\rho+1\), so \(\tau\le k\rho\). If \(h>2\rho\), then \(l=kh-\tau>kh/2\), hence
\[
 C_3\ge kh\tau/2,\qquad C_3^2\le h(k\rho+1)(1+k\sigma)+\sigma\rho\ll h k^2\rho\sigma.
\]
Consequently \(h\tau^2\ll\rho\sigma\). Including \(h\le2\rho\), we obtain \(h\ll L^2,\ C_3\ll k L^2\). Since \(l+\tau=kh\) and \(l\tau=C_3-h\), the smaller integer \(w_1=\min(l,\tau)\ge1\) satisfies \(w_1\ll L^2\).

Fix the integer parameters \(\rho,\sigma,h,w_1\) (all polynomially bounded in L) and one of the branches \(\tau=w_1,l=kh-w_1\) or \(l=w_1,\tau=kh-w_1\). Then \(A,C_3,l,\tau\) are affine polynomials in k with integer coefficients polynomially bounded in L, and \(C_3=h+w_1(kh-w_1)\) has nonzero leading coefficient \(hw_1>0\). The equation
\[
m_3=\frac{kA+\rho-\tau-\sigma}{C_3}
\]
has numerator degree at most two. Polynomial division in k over the rationals writes this as a rational polynomial of degree at most one plus a constant remainder divided by \(C_3\). A common denominator M and the integer coefficients after clearing M are bounded by an absolute power of L, because all input degrees are bounded and leading coefficient \(hw_1\) is nonzero. At an actual integer k with \(m_3\) integral, \(C_3\) divides the fixed integer numerator of the cleared remainder (multiply the displayed identity by M). If the remainder is nonzero, \(C_3\ll L^{O(1)}\), hence \(k\ll L^{O(1)}\). All digits, y,p,X are then polynomially bounded in L by the exact equations and (2). Otherwise \(m_3\) itself is a rational polynomial of degree at most one, with heights polynomial in L, and (2) yields rational polynomials \(P(k)=X,\ T(k)=p\) of bounded degrees and heights polynomial in L; also \(y=(kA+\rho)/2\), \(R=y^2+A\) are polynomials with the same height properties.

## 4. Strict power saving except one exact family

In fact neither positive-\(\tau\) branch of §3 can retain a simultaneous polynomial midpoint identity and polynomial third digit. If \(l=w_1\) is fixed, then \(A=h+\rho w_1\) is constant, whereas \(C_3=h-w_1^2+hw_1 k\) is genuinely linear. Its square is quadratic, while \(A(1+k\sigma)+\sigma(\rho-\sigma)\) is at most linear. Thus the midpoint equation is a nonzero polynomial of degree at most two in k.

If instead \(\tau=w_1\) is fixed, write \(b=h-w_1^2\). Then
\[
 A=h\rho k+h-\rho w_1,\qquad C_3=hw_1 k+b.
\]
Comparing the coefficients of \(k^2\) in the midpoint identity forces
\[
 h w_1^2=\rho\sigma.
\]
If the third-digit division has zero remainder, the coefficients of degrees two and one in
\(m_3 C_3=kA+\rho-w_1-\sigma\) force
\[
m_3=(\rho/w_1)k+(w_1-\rho)/w_1^2.
\]
Its constant coefficient forces \(h(\rho-w_1)=w_1^2\sigma\). Combining the two equations yields
\[
 \rho(\rho-w_1)=w_1^4.
\]
This has no integer solution with \(w_1\ge1\), because it would give the square discriminant \(w_1^2(1+4w_1^2)\), and \(1+4w_1^2\) lies strictly between the consecutive squares \((2w_1)^2\) and \((2w_1+1)^2\). Therefore in this branch as well, at least one nonidentity polynomial constraint holds.

For an explicit absolute saving, the bounds of §3 give \(h,w_1\ll L^2\). Hence all coefficients of \(C_3\) are \(O(L^4)\), and those of \(A\) and the numerator \(kA+\rho-\tau-\sigma\) are \(O(L^3)\). If the midpoint polynomial is nonzero its coefficients are \(O(L^8)\), giving \(k\ll L^8\) by Cauchy's bound. Otherwise write \(C_3=a k+b\) with nonzero \(a\), numerator \(\alpha k^2+\beta k+\gamma\). Clearing the denominator \(a^2\) in the division, the remainder numerator is \(a^2\gamma-a\beta b+\alpha b^2\), a nonzero integer \(O(L^{11})\). At an actual integral third digit, \(C_3\) divides it, hence \(k\ll L^{11}\). In both cases \(y=(kA+\rho)/2\ll L^{25}\). The lower row of the half matrix is coordinatewise at most the upper row, since \(k\ge1\); thus \(X\le(y+1)p\) by (2), and \(p\ll y^3\) by (4)'s proof. We obtain \(X\ll L^{100}\). Since \(L\le4\rho^2\sigma\), (4) now gives the absolute saving
\[
 p\ll X^{3/4-1/400}
\]
for every \(\tau\ge1,\sigma\ge1\). The case \(\tau=0,\rho\ne\sigma\) already gave \(y\ll L^2\) and obeys the same saving. The case \(\sigma=0\) has (6). Only the exact \(\tau=0,\rho=\sigma\) family need use the logarithmic argument below.

## 5. Polynomial S-unit bound, uniformly in the remaining parameters

The remaining polynomial family from §3 has bounded degrees and real/rational coefficient numerators and positive denominators bounded by an absolute power of L. We may assume \(k\) exceeds every fixed polynomial bound previously obtained. At an actual k the polynomials satisfy
\[
 P(k)^2+1-(y(k)^2+A(k))T(k)^2=0.
\]
If the polynomial on the left is not identically zero, the elementary Cauchy root bound (after clearing denominators, all polynomially bounded in L) forces \(k\ll L^{O(1)}\), already handled. Thus assume the identity holds in \(\mathbb Q[k]\). If \(T\) is constant, its height bound and \(p\ge k^2\) from (2) likewise imply \(k\ll L^{O(1)}\). Otherwise differentiate the identity: \(T\mid 2P P'\), and \(\gcd(P,T)=1\) by the original identity, so \(T\mid P'\). Since nonconstant T has a complex root not shared by P, the polynomial P has at least two distinct complex roots (a single-root polynomial's derivative has only the same root, or no roots).

Apply the companion period-five uniform height lemma for polynomial S-unit values (Gyory–Yu, 2006, Theorem 1): for bounded degree rational polynomial P of coefficient heights polynomial in L with at least two distinct roots, an integer k with \(P(k)=2^m\) satisfies \(\log\max(2,|k|)\ll L^{D_0}\) for an absolute effective \(D_0\). The hypotheses are exactly those proved above. For clarity, the companion lemma obtains this by factoring over a splitting field of bounded degree and polynomial discriminant in L, choosing two distinct root factors as S-units with fixed sum after scaling by their difference. The finite rational prime support product is polynomial in L, its cardinality is \(O(\log L/\log\log L)\), and the explicit S-unit height bound is polynomial in L; see the companion proof, which spells out the regulator and constant bounds. Therefore \(\log X\ll L^D\) by the bounded-degree, bounded-height evaluation of P. All polynomially bounded exceptional branches obey this inequality as well.

As \(\rho,\sigma\ge1\), \(L=2+\rho+\sigma\le4\rho\sigma\le4\rho^2\sigma\). Thus \(\rho^2\sigma\gg(\log X)^{1/D}\), and (4) yields \(p\ll X^{3/4}/(\log X)^{1/(4D)}\). Together with (6) this proves the claimed effective logarithmic saving.

## Scope

The cofactor period remains restricted to seven. Periods three and five are treated by the companion proof; general odd periods have the weaker matching estimate. Nothing here supplies a bound for all growing periods or proves the squarefree recurrence. The exact state identities, polynomial reductions, and S-unit lemma are the proof inputs, not an unverified moving-field conjecture.
