# Native prime-rank logarithmic gains for compatible period-five actual square owners

*AI-assisted proof note, 30 December 2026. Builds on the exact period-five parametrization and two-thirds bound in [the companion proof](plus-one-compatible-short-period-effective-bounds.md). Unconditional (classical fixed-polynomial S-unit finiteness suffices); no effective moving-field theorem, no generic fixed-shift closure.*

Fix a color \(s_0\ge1\), a large odd prime \(q\), \(n=2^{s_0}q\), and \(U=2^{2^{s_0-1}}\), so \(X=2^{n/2}=U^q\). Suppose \(p\) is an actual native square owner, i.e.
\[
 p^2\mid X^2+1,\qquad \operatorname{ord}_p(2)=2^{s_0+1}q.
\]
Let \(R=(X^2+1)/p^2\), and suppose \(\sqrt R\) has least regular continued-fraction period five (compatible negative-Pell phase). Then
\[
 \boxed{\quad p\ll_{s_0} X^{2/3}q^{-1/6}.\quad}\tag{A}
\]
Moreover, on a relative density-one set of prime \(q\), simultaneously for every such actual period-five native square owner,
\[
 \boxed{\quad p\ll_{s_0} X^{2/3}q^{-2/3}(\log q)^{4/3}.\quad}\tag{B}
\]
The exceptional density-zero set in (B) depends only on \(s_0\), not the owner. One may replace \((\log q)^2\) in the pre-exponent denominator by \(\log q\cdot\omega(q)\) for any fixed slowly diverging function \(\omega\) with \(\log q\cdot\omega(q)=o(q)\).

These results concern a specific compatible-period profile of an actual owner. No statement here bounds arbitrary periods or proves squarefree infinitude.

## 1. Notation and primitive support

Use the companion period-five identities, renaming the continued-fraction remainder \(r\) in that proof to \(\rho\), and the midpoint remainder \(s\) to \(\sigma\), to distinguish them from the rank prime \(q\) and color \(s_0\). Put \(a_0=\lfloor\sqrt R\rfloor\), \(A=Q_1=R-a_0^2\), \(k=a_1\), \(l=a_2\), \(Q=Q_2=k\rho+1\), \(b=kl+1\). Then
\[
\begin{gathered}
 p=k^2+b^2,\quad X=a_0p+lb+k,\quad 2a_0=kA+\rho,\quad
 1\le\rho<A,\quad 0\le\sigma<Q,\\
 h=(l+\sigma)/k\in\mathbb Z_{\ge1},\quad
 A=hQ-\rho\sigma,\quad l=kh-\sigma,\quad
 Q=h(k\sigma+1)-\sigma^2,\\
 k(\rho-h\sigma)=h-\sigma^2-1.
 \tag{1}
\end{gathered}
\]
The universal period-five height bound with remainder is
\[
 p^3\ll X^2/\rho^2,\qquad p\ll X^{2/3}/\rho^{2/3}.
 \tag{2}
\]
For completeness, \(k\le2\sqrt R/A\), \(l\le2\sqrt R/Q\), and \(A>\rho\), \(Q>k\rho\), so \(k,kl\ll\sqrt R/\rho\). Since \(\rho<A\le2\sqrt R\), the +1 in \(b\) is absorbed. Then \(p=k^2+b^2\ll R/\rho^2=(X^2+1)/(p^2\rho^2)\). The small-coordinate Gaussian bound from the prior compatible proof gives \(X\ge p^2/(8\min(k,b)^3)\) (if \(k=1\), in fact \(X\ge p^2/2\)); thus \(k=1\) will always have stronger height saving than (A), (B).

Write \(F_0=U^2+1=2^{2^{s_0}}+1\). For all sufficiently large rank primes \(q\), \(q\nmid F_0\). The row decomposes into seed \(F_0\) and coprime native layer \((2^{2^{s_0}q}+1)/F_0\). Indeed any odd row prime has exact order \(2^{s_0+1}\) or \(2^{s_0+1}q\); a seed prime keeps its seed valuation by LTE because \(q\) is different from it. Every native prime is \(1\bmod 2^{s_0+1}q\). Consequently:
\[
 X\equiv U,\quad p\equiv1\pmod q;\qquad
 D\mid X^2+1,\ D\text{ odd}\ \Longrightarrow\
 D\equiv F\pmod q\text{ for some positive }F\mid F_0 .
 \tag{3}
\]
The finite menu \(F\mid F_0\) accounts for all seed factors, including their actual allowed multiplicities.

## 2. Nonzero midpoint remainder, nonexact branch

Suppose \(\sigma\ge1\), and assume \(k\ge2\), the other case already disposed of. By (1),
\[
 h=\frac{k\rho+1+\sigma^2}{k\sigma+1}<2\rho
\]
because \(1\le\sigma\le k\rho\), and the two summands are at most \(\rho\) and strictly less than \(\sigma/k\le\rho\). The other root \(v=kh-\sigma\) of
\[
 Y^2-khY+k\rho+1-h
\]
is a positive integer, since \(\sigma v=k\rho+1-h>0\) for \(k\ge2\). Put \(w=\min(\sigma,v)\ge1\). Using their sum \(kh\) and product,
\[
 hw\le 2(k\rho+1)/k\le 4\rho.
\]
The same quadratic equation gives
\[
 k(\rho-hw)=h-w^2-1.
\]
If \(\rho\ne hw\), its nonzero integer coefficient implies \(k\ll h+w^2\). Together with \(l\le kh\), this yields
\[
 p\ll k^4h^2\ll (h+w^2)^4h^2\ll\rho^8.
\]
The last step uses \(h<2\rho\) if \(h\ge w^2\), giving \(O(\rho^6)\); otherwise it uses \(w^8h^2\le (hw)^8\ll\rho^8\). By (2),
\[
 p^{1+1/12}\ll X^{2/3},\qquad p\ll X^{8/13}.\tag{4}
\]
If \(\sigma\ge v\), \(l=v=w\) and \(p\ll k^2 w^2\ll\rho^6\), so one even obtains \(p\ll X^{3/5}\). These power gains apply regardless of prime-rank congruences and are stronger than (A), (B).

It remains to handle \(\rho=hw\), which forces \(h=w^2+1\) by (1). Write \(C=w^2+1\), so \(\rho=Cw\). There are exactly two cases: \(\sigma=w,l=Ck-w\), or \(\sigma=Ck-w,l=w\). The two coincide if the quadratic roots coincide; the arguments below remain applicable.

## 3. Exact first branch \(\sigma=w,l=Ck-w\): impossible at all sufficiently large native prime ranks

For this branch write \(z=w\) (so \(C=z^2+1,\rho=zC\)). Algebra in (1) gives
\[
 b=Ck^2-zk+1,\quad
 A=CQ-\rho z,\quad a_0=\frac C2(k+zb),\quad
 X=a_0p+lb+k.
 \tag{5}
\]
Let \(C_{\rm odd}=C/2^e\) where \(e=v_2(C)\in\{0,1\}\). Reduction of (5) modulo \(C_{\rm odd}\), using \(z^2\equiv-1\), gives \(a_0\equiv0\), \(l\equiv-z\), \(b\equiv1-zk\), hence \(X\equiv-z\). Thus \(C_{\rm odd}\mid X^2+1\), and (3) implies
\[
 C\equiv C_0=2^eF\pmod q,\quad z^2\equiv C_0-1\pmod q
 \tag{6}
\]
for one of a finite positive integer menu \(C_0\) depending only on the fixed color.

There is also an exact cofactor depth identity (not needed for exclusion): from (5),
\[
 X+z=\frac C2 J,\quad J=(k+zb)p+2kb+2k(1-zk).
\]
Modulo \(C_{\rm odd}\), \(p\equiv1-2zk\) and \(J\equiv8k+z-8zk^2\), so \(1-zJ\equiv2p^2\). As
\[
 X^2+1=C(1-zJ+CJ^2/4),
\]
it follows that \((X^2+1)/C_{\rm odd}\equiv2^{e+1}p^2\pmod{C_{\rm odd}}\). Here fractions only have powers of 2 in their denominators and reduction modulo the odd modulus is legitimate. Also \(p>C\) (already \(b^2>C\) at \(k=1\), and \(b\) increases). Thus \(p\nmid C_{\rm odd}\) and \(C_{\rm odd}\mid R\), with
\[
 R/C_{\rm odd}\equiv2^{e+1}\pmod{C_{\rm odd}}.
 \tag{7}
\]
In particular every odd prime divisor of this small factor has exactly its stated valuation in the actual cofactor.

We now work modulo \(q\), taking \(q\) sufficiently large relative to the fixed menu constants. If \(k\equiv0\pmod q\), equations (3),(5),(6) give \(2U\equiv z(C_0-2)\), hence
\[
 4U^2\equiv(C_0-1)(C_0-2)^2\pmod q.
\]
The right-hand expression is never equal to \(4U^2\) as an integer: for \(C_0=1,2\) it is zero; for \(C_0>2\), equality would make the consecutive coprime positive integers \(C_0-1,C_0-2\) both powers of two, hence \(2,1\), giving right side 2 rather than \(4U^2\ge16\). Thus only finitely many \(q\) can meet this congruence.

If \(k\not\equiv0\pmod q\), expand \(p-1=k(k(1+l^2)+2l)\). Then \(1+l^2\ne0\) in \(\mathbb F_q\), and
\[
 k=-2l/(1+l^2),\quad b=(1-l^2)/(1+l^2),\quad
 (l+z)(1+l^2)+2C_0l=0.
 \tag{8}
\]
Equations (3),(5) and \(lb+k=-l\) give \(2U=z-l+C_0zb\).

If \(C_0=1\), then \(z=0\), equations (8) give \(l(l^2+3)=0\), and \(2U=-l\). This again is impossible modulo all sufficiently large primes \(q\).

If \(C_0>1\), let \(D=C_0-1\). Then \(z^2=D\ne0\), \(l\ne0\) by (8), and its last equality gives \(C_0 b=-(C_0+1)-z/l\). Hence \(2U=-C_0z-l-D/l\). Put \(Y=l/z\). We deduce two polynomial equations modulo \(q\):
\[
\begin{split}
 f_D(Y)&=D Y^3+D Y^2+(2D+3)Y+1=0,\\
 g_D(Y)&=D(Y^2+C_0 Y+1)^2-4U^2Y^2=0.
\end{split}
\tag{9}
\]

Their resultant is a fixed nonzero integer. Indeed \(f_D\) is irreducible over \(\mathbb Q\). A possible rational root must be \(-1/B\) for positive integer \(B\mid D\) (positive roots impossible); substitution forces \(D(2B^2-B+1)=B^2(B-3)\), impossible for \(B\le3\), and for \(B\ge4\) gives \(0<D<B\), contradicting divisibility. If \(f_D,g_D\) shared a complex root \(Y\), then \(\mathbb Q(Y)\) has degree three and contains \(W=-(Y^2+C_0Y+1)/Y\) satisfying \(W^2=4U^2/D\). Its degree divides both three and two, so \(W\in\mathbb Q\), and \(Y\) solves \(Y^2+(C_0+W)Y+1=0\), a contradiction. Thus (9) forces \(q\) to divide a fixed nonzero resultant. The finite color-dependent menu \(C_0\) gives only finitely many such rank primes. This eliminates the entire exact first branch, regardless of \(k,z\) sizes.

## 4. Exact second branch \(\sigma=Ck-z,l=z,\rho=Cz\)

Here \(z=w\ge1,C=z^2+1\), and (1) gives \(A=C^2,\ a_0=C(Ck+z)/2,\ b=kz+1\). Modulo \(C_{\rm odd}\), \(a_0\equiv0\), \(b\equiv1+kz\), so \(X=a_0 p+zb+k\equiv z\). Again \(C_{\rm odd}\mid X^2+1\), hence the same menu (6).

Modulo the native rank prime \(q\), \(p-1=k(Ck+2z)=0\). If \(k=0\), \(b=1,X\equiv z(C_0+2)/2\). If \(k\ne0\), \(k=-2z/C_0,\ b=(2-C_0)/C_0\), \(zb+k=-z,\ a_0=-C_0z/2\), and \(X\equiv-z(C_0+2)/2\). Both cases give
\[
 4U^2\equiv(C_0-1)(C_0+2)^2\pmod q.
\]
An exact integer equality is possible only when \(C_0-1,C_0+2\) are powers of two differing by three, namely 1 and 4. Hence \(C_0=2\) and \(U=2\) (color \(s_0=1\)). For all other fixed menu values and colors, sufficiently large rank primes cannot occur. In that remaining case \(z^2\equiv1\pmod q\); unless \(z=1\), we have \(z\ge q-1\). The constant \(z=1\) gives \(a_0=2k+1,\ l=1,\ b=k+1,\ X=2(2k+1)(k^2+k+1)\), with both odd factors greater than one, impossible for a power of two.

Finally \(p=k^2+(kz+1)^2\asymp C k^2,\ a_0\asymp C^2 k\), so
\[
 X\ge a_0 p\gg C^{3/2}p^{3/2},\qquad
 p\ll X^{2/3}/C\ll X^{2/3}/q^2
 \tag{10}
\]
in the remaining prime-rank family.

## 5. Zero midpoint remainder \(\sigma=0\): uniform and density-one rank gains

Now \(h=Q=k\rho+1,\ A=Q^2,\ l=kQ,\ a_0=(kQ^2+\rho)/2,\ b=k^2Q+1\). The integrality of \(a_0\) forces \(\rho\) even: if \(\rho\) is odd, \(kQ^2\) is even in either parity of \(k\). Consequently \(k\) is even too. In particular \(\rho\ge2\). 

Modulo the rank prime, use \(p\equiv1,\ X\equiv U\) from (3). If \(k=0\pmod q\), then \(b=1,l=0,a_0\equiv\rho/2\), hence \(\rho\equiv2U\pmod q\). For large \(q\), either \(\rho=2U\) or \(\rho\ge q\). The fixed exceptional family \(\rho=2U\) permits only finitely many power-of-two numerators \(X\) by the companion polynomial/S-unit argument in its fixed-parameter form; this uses ordinary S-unit finiteness in one number field, not a uniform effective claim.

For \(k\ne0\pmod q\), the identity \(p-1=k[k(1+l^2)+2l]\) with \(l=kQ\) gives \(k^2Q^2+2Q+1=0\). Also
\(lb+k=k(k^2Q^2+Q+1)=-kQ\), so \(2X=\rho+kQ(Q-2)\) modulo \(q\), using \(p\equiv1\). Multiplying both congruences by appropriate powers of \(\rho\) and using \(k\rho=Q-1\), we get
\[
\begin{split}
 F_\rho(Q)&=(Q-1)^2Q^2+\rho^2(2Q+1)=0,\\
 G_\rho(Q)&=(Q-1)Q(Q-2)+\rho^2-2U\rho=0
\end{split}
\qquad(\bmod q).\tag{11}
\]
These equations remain valid even if \(\rho=0\bmod q\), since no division by \(\rho\) occurs.

The resultant \(J(\rho)=\operatorname{Res}_T(G_\rho(T),F_\rho(T))\) is a nonzero integer polynomial in the parameter \(\rho\), of degree exactly eight. To see this, let \(\rho\to+\infty\) through real values, and let the three roots of the monic cubic \(G_\rho\) be \(Q_i\). Upon dividing by \(\rho^2\) and rescaling \(T=\rho^{2/3}Y\), the cubic tends to \(Y^3+1\), with three distinct nonzero roots. It follows uniformly for the three roots that \(Q_i^3/\rho^2\to-1\) and \(|Q_i|\asymp \rho^{2/3}\). Consequently
\[
 \frac{F_\rho(Q_i)}{\rho^2 Q_i}
 =\frac{Q_i^3-2Q_i^2+Q_i}{\rho^2}+2+\frac1{Q_i}
 \longrightarrow1 .
\]
The product of the cubic roots is \(-\rho^2+2U\rho\). Hence
\[
 J(\rho)=\prod_i F_\rho(Q_i)
 =\rho^6(-\rho^2+2U\rho)(1+o(1))
 =-\rho^8(1+o(1)),
\]
proving the degree assertion and nonvanishing as a polynomial. A further exact factor removes four degrees. As \(\rho\to0\), the three roots of \(G_\rho\) tend to its three distinct roots \(0,1,2\), and each displacement is \(O_U(|\rho|)\), by the implicit function theorem. For the first two roots, \(F_\rho(Q_i)=O_U(\rho^2)\), while at the third it is bounded. Thus \(J(\rho)=O_U(\rho^4)\), so
\[
 K_U(\rho)=J(\rho)/\rho^4\in\mathbb Z[\rho],\qquad \deg K_U=4.
\]
Explicitly, expansion gives
\[
K_U(\rho)=-\rho^4-4U\rho^3+16U(U^2+1)\rho+
4(U^2+1)(4U^2+3).
\]
Indeed reduce \(F_\rho\) modulo \(G_\rho\) to \(H(T)=2T^2+dT+e\), with \(c=\rho^2-2U\rho,d=\rho^2+2U\rho-2,e=2U\rho\). The matrix of multiplication by \(H\) in the quotient basis \(1,T,T^2\) has columns \((e,d,2),(-2c,e-4,d+6),(-(d+6)c,-2d-12-2c,e+3d+14)\), and its determinant expands to the indicated resultant. The degree-four assertion does not depend on this explicit expansion.

In particular there are only finitely many positive integer values \(\rho\) with \(K_U(\rho)=0\). Each such fixed zero-parameter polynomial family permits only finitely many \(X=2^m\) by the companion fixed-polynomial S-unit argument; thus discard a finite set of rank primes. If \(q\mid\rho\), already \(\rho\ge q\). Otherwise (11) implies
\[
 0<|K_U(\rho)|\ll_U(\rho+1)^4,\qquad q\mid K_U(\rho),\qquad \rho\gg_U q^{1/4}.
 \tag{12}
\]
Combined with (2), and treating the \(k=0\) branch above, this proves (A) in the zero midpoint branch.

For the density-one enhancement, on any dyadic interval \(T\le q\le2T\), a fixed \(\rho\le T/(\log T)^2\) with \(K_U(\rho)\ne0\) contributes at most \(O_U(1)\) distinct rank primes in that interval, since \(|K_U(\rho)|\ll_U T^4\), whereas each contributes a factor at least \(T\). Thus the union over this small \(\rho\) range has size \(O_U(T/(\log T)^2)=o(\pi(2T)-\pi(T))\). The \(k=0\) branch contributes no such \(\rho\) for large \(T\) except the already finite exceptional parameter \(\rho=2U\). For a pointwise threshold \(q/(\log q\,\omega(q))\) with \(\omega(q)\to\infty\), the dyadic union is over \(\rho\le 2T/(\log T\inf_{t\ge T}\omega(t))\), whose size is still \(o(T/\log T)\). Summing over dyadic intervals gives a single exceptional set of relative density zero among all primes; outside it (2) gives (B).

## 6. Scope and synthesis

The estimates (4), (9)–(12) exhaust (1), including \(k=1\). On fixed-color prime ranks \(X=U^q\) grows exponentially, so the fixed power savings in nonexact branches dominate either logarithmic saving in (A), (B). The second exact branch, when not entirely absent, has the stronger \(q^{-2}\) gain (10). The first exact branch is entirely excluded. Thus (A), (B) hold.

The primitive-support and small-coordinate facts are drawn from the companion fixed-period proof and [the earlier pointwise angle proof](plus-one-compatible-gaussian-slope-short-periods.md). The new ingredients are the congruence supports of the two exact root-swap families and the nonzero degree-bounded resultants for the zero midpoint family. None of these conditions restrict a general cofactor's period; native owners of unbounded periods remain uncontrolled.


## 7. Positive-density exact rank gain

The native prime-rank theorem uses the quartic
\[
K_U(\rho)=-\rho^4-4U\rho^3+16U(U^2+1)\rho+4(U^2+1)(4U^2+3)
\]
in the zero midpoint case. It has no root and is separable modulo 5 when \(U\equiv1\) or \(-1\bmod5\): its residues at 0,...,4 are respectively \((1,3,2,3,2)\) and \((1,2,3,2,3)\), and Euclidean algorithm with its derivative ends in nonzero constant 3 in either case. For \(U=2\), the corresponding residues modulo 11 are \((6,3,4,2,10,6,10,7,2,9,7)\), and the derivative gcd ends in constant 1. Every fixed color is included: \(U=2^{2^{s_0-1}}\), so \(s_0=1\) gives \(U=2\), \(s_0=2\) gives \(U\equiv-1\bmod5\), and larger colors give \(U\equiv1\bmod5\).

Consequently the Galois group of the splitting field of \(K_U\) contains a fixed-point-free element in its action on the four distinct roots. Chebotarev yields a positive-density set of rank primes \(q\) with that conjugacy class (indeed density at least \(1/24\)), where \(K_U\) has no root modulo \(q\). Discard finitely many exceptional rank primes from all previous fixed-parameter families. On this positive-density set, a zero midpoint owner must either have \(q\mid\rho\) or \(q\mid k\), since the other case implied \(q\mid K_U(\rho)\). The first gives \(\rho\ge q\); the second gives \(\rho\equiv2U\bmod q\) and \(\rho\ge q\), except the already finite \(\rho=2U\). Thus \(p\ll_{s_0} X^{2/3}/q^{2/3}\), without the logarithmic loss. All nonzero midpoint branches satisfy stronger bounds (either fixed absolute exponent saving or \(q^{-2}\), or absence). This is an optional positive-density refinement, not squarefree recurrence or an exclusion of general periods. 

