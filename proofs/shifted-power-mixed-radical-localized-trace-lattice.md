# Localized integral trace-lattice splitting at actual mixed-radical square owners

AI-assisted, internally audited partial result, 27 December 2026. This concerns an actual contact \(p^2\mid A=2^n+c\), not a generic squarefree-infinitude theorem. Let \(c>0\) be fixed odd, \(p>2n\) odd, \(p\nmid 2c\), \(h=v_p(A)\ge2\), and \(p>\max_{\ell\mid c}v_\ell(c)\). Even shifts reduce to this setup by removing their fixed 2-power. Put \(R=\mathbb Z[1/(2c)]\). Pick \(1\le s<p\) with \(ns\equiv-1\bmod p\), \(k=(ns+1)/p\), \(a=2c^s\), \(\lambda^p=a\), \(K=\mathbb Q(\lambda)\), \(z=\lambda^n/c^k\), and \(f=1+z\). The normalized natural lattice after localization is \(\Lambda=R[\lambda]\). We use the already established local mixed-radical calculation: \(q_p(a)=0\) by the actual contact, \(K\otimes\mathbb Q_p\simeq\mathbb Q_p\times\mathbb Q_p(\zeta_p)\), and \([\mathcal O_K\otimes R:\Lambda]=p\) (the quotient is \(R/pR\)). All other unlocalized primes have trivial index, by the discriminant of \(X^p-a\).

**Theorem.** Let \(\ell(x)\) denote the coefficient of \(\lambda^{p-1}\) in the power basis. The symmetric form \(B(x,y)=\ell(fxy)\) on \(\Lambda\) has the exact orthogonal splitting
\[
 \Lambda=M\perp Rw,\qquad M=\ker(\ell|_\Lambda),\qquad B(w,w)=S,
\]
where \(u=(-1)^s2^{k-1}c^{-s}\in R^\times\), \(w=((A/c)/f)/u\), and \(S=A/(cu)\). The rank \(p-1\) form on \(M\) is unimodular over \(R\). Every integral \(R\)-overlattice of \(\Lambda\) for this form is precisely \(M\perp R(w/b)\), for the unique positive integer \(b\) coprime to \(2c\) with \(b^2\mid A\). In particular the actual maximal order localized at \(R\) is the integral overlattice
\[
 \mathcal O_K\otimes R=M\perp R(w/p).
\]
Its rank-one form is \(S/p^2\), a unit multiple of the actual square-owner cofactor \(A/p^2\).

**Proof.** Here \(z^p=2^n/c\), so \(\operatorname{Norm}f=A/c\) since \(n\) is invertible mod \(p\). Take \(v=(A/c)/f=\sum_{j=0}^{p-1}(-z)^j\in\Lambda\). Only the term \(j=s\) contributes to \(\ell(v)\), since \(nj\equiv p-1\bmod p\) uniquely there. As \(ns=kp-1\),
\[
 \ell(v)=(-1)^s\ell(\lambda^{kp-1}/c^{ks})
        =(-1)^s2^{k-1}c^{-s}=u.
\]
Thus \(w=v/u\in\Lambda\), \(\ell(w)=1\), and \(fw=S\). For every \(x\in\Lambda\), \(B(w,x)=S\ell(x)\), proving the orthogonal decomposition; \(B(w,w)=S\). The form \(B_0(x,y)=\ell(xy)\) is unimodular: in the power basis its entries are exactly the antidiagonal identity, because \(0\le i+j\le 2p-2\) and the only exponent contributing is \(p-1\). Multiplication by \(f\) has determinant \(\operatorname{Norm}f=A/c\). Hence \(\det B\) is a unit times \(A/c\), and removal of the line \(S\) leaves a unit determinant on \(M\).

By unimodularity the dual of \(\Lambda\) is \(M\perp S^{-1}Rw\). Its discriminant module is cyclic \(R/(S)\simeq R/(A)\), and an integral overlattice is contained in this dual. Over the PID \(R\), every such intermediate module is \(M\perp R(w/b)\) with \(b\) a divisor of \(A\) coprime to \(2c\) (positive choice). The line is integral exactly when \(S/b^2\in R\), equivalently \(b^2\mid A\), since \(\gcd(A,2c)=1\).

It remains to prove maximal-order integrality, rather than infer it from the index alone. The power-basis coefficient functional is
\[
 \ell(x)=\operatorname{Tr}_{K/\mathbb Q}(x/(p\lambda^{p-1}))
\]
by the trace formula for the monogenic basis; it can also be checked on the \(p\) basis elements directly by summing powers over the conjugates of \(\lambda\). Hence integrality on the localized maximal order is equivalent to \(f/(p\lambda^{p-1})\) belonging to its localized codifferent. At each prime outside \(2cp\) the denominator is a unit, \(f\) is integral, and the codifferent contains the order. At \(p\) write \(\lambda_0\in\mathbb Q_p\) for the unit root of \(a\), \(\alpha=\lambda_0^n/c^k\), with \(\alpha\equiv-1\bmod p\), \(\alpha^p=2^n/c\). LTE gives \(v_p(1+\alpha)=h-1\). On the ramified branch \(f=1+\alpha\zeta_p^n\) has normalized valuation 1 because \(n\) is a unit mod \(p\) and \(v(1+\alpha)=(p-1)(h-1)>1\). The different exponents on the linear and cyclotomic branches are respectively \(0,p-2\); the denominator's exponents are \(1,p-1\). The codifferent test on the two branches is therefore \(h-1-1+0=h-2\ge0\) and \(1-(p-1)+(p-2)=0\). This proves the claimed integrality. The maximal order has localized index \(p\), so the unique overlattice classification forces \(b=p\). No squarefreeness of the cofactor has been assumed. \(\square\)

The localized construction extends the pure-base native trace-lattice splitting to arbitrary fixed positive shifts. Its codifferent calculation explains exactly the loss of two rational prime powers on passing to the maximal order. It does not constrain generic existence of the owner, and it deliberately makes no assertion about the unlocalized form at primes dividing \(2c\).

## A canonical hyperbolic version using the \(z\)-basis

In fact \(R[z]=\Lambda\): \(z^s=\lambda^{-1}2^k\) (since \(ns=kp-1\) and \(a^k/c^{ks}=2^k\)), and \(z\) is a unit of \(R[z]\) because \(z^p=2^n/c\in R^\times\). Thus \(\lambda=2^k/z^s\). Define instead \(L\) to be the coefficient of \(z^{p-1}\) in this basis, and \(B'(x,y)=L((1+z)xy)\). The same calculation now gives \(L(v)=1\), \(B'(v,v)=A/c\) exactly, and
\[
 \Lambda=M'\perp Rv,\qquad \mathcal O_K\otimes R=M'\perp R(v/p)
\]
for \(M'=\operatorname{span}_R(1,z,\ldots,z^{p-2})\). The trace formula uses \(p z^{p-1}\) instead of \(p\lambda^{p-1}\), another denominator with identical relevant local valuations; consequently maximal-order integrality follows exactly as above. The determinant and all-overlattice classification hold identically.

Moreover \(M'\) is hyperbolic over \(R\). Its matrix in the displayed basis has entries \(1\) exactly for \(i+j=p-2\) or \(p-1\), and zero otherwise, by \(z^p=2^n/c\) and \(0\le i+j\le2p-4\). Let \(m=(p-1)/2\); the span of \(1,z,\ldots,z^{m-1}\) is a rank \(m\) isotropic direct summand (all index sums at most \(p-3\)). Pairing it with \(z^m,\ldots,z^{p-2}\) gives a square antitriangular matrix with unit antidiagonal, hence an invertible pairing. Change the latter basis to make that pairing the identity; its symmetric block \(D\) can then be killed by subtracting half the corresponding \(D\)-linear combination of the isotropic basis, since \(2\) is a unit in \(R\). The resulting matrix has blocks \(\left(\begin{smallmatrix}0&I_m\\I_m&0\end{smallmatrix}\right)\). Thus \(B'\) on the actual localized maximal order is isometric to \(m\) hyperbolic planes and the exact scalar \(A/(cp^2)\). This is a normalization of the bilinear form, not an assertion that the original \(\lambda\)-coefficient form necessarily has this signature.

## Exact discriminant groups of every divisor-form power

The canonical \(z\)-coefficient form also gives a simultaneous depth calculation. For any integer \(d\ge1\), put
\[
 B_d(x,y)=L(f^dxy),\qquad Q_d(N)=N^{\#_d}/N
\]
for an integral full \(R\)-lattice \(N\), where \(N^{\#_d}\) is its \(B_d\)-dual. Both \(\Lambda\) and the localized maximal order \(\mathcal O_R\) are integral for every \(d\): the trace multiplier is \(f^d/(p z^{p-1})\), and \(f\) is integral, so the codifferent calculation for \(d=1\) persists. For a rational prime \(q\nmid 2cp\) with \(q\mid A\), both primary discriminant groups are cyclic \(R/q^{d v_q(A)}R\); all other \(q\nmid 2cp\) components vanish. At the actual owner \(p\), the maximal-order primary group is exactly
\[
 (\mathbb Z/p^{\,d(h-1)-1}\mathbb Z)\ \oplus\
 (\mathbb Z/p^{\,b+1}\mathbb Z)^r\ \oplus\
 (\mathbb Z/p^{\,b}\mathbb Z)^{p-1-r},
 \qquad d-1=(p-1)b+r,\quad 0\le r<p-1,
\]
with zero-exponent summands omitted. For \(1\le d\le p\), the natural-order primary group is exactly
\[
 (\mathbb Z/p\mathbb Z)^{d-1}\ \oplus\
 \mathbb Z/p^{\,1+d(h-1)}\mathbb Z.
\]
Thus in this range the index-\(p\) passage removes exactly two powers of \(p\) from the distinguished cyclic summand and keeps every other elementary divisor. This is an abstract primary-module comparison; it does not assert that a chosen generator is canonically identified across the two dual quotients.

Proof: The \(B_0(x,y)=L(xy)\) form is unimodular on \(\Lambda\), so \(Q_d(\Lambda)\simeq \Lambda/f^d\Lambda\) by multiplication by \(f^d\). Localizing at \(p\), set \(Y=f=1+z\) and \(T=2^n/c\). Then
\[
 \Lambda_p/f^d\Lambda_p
 \simeq \mathbb Z_p[Y]/((Y-1)^p-T,Y^d).
\]
For \(1\le d\le p\) the polynomial \((Y-1)^p-T\) modulo \(Y^d\) has constant term \(-A/c\) of \(p\)-valuation \(h\), and all its other coefficients divisible by \(p\), with linear coefficient exactly \(p\) when \(d\ge2\). View multiplication by this polynomial on the free rank-\(d\) algebra \(\mathbb Z_p[Y]/(Y^d)\). Divide its matrix by \(p\). Its determinant has valuation \(d(h-1)\) (it is triangular with constant diagonal), while reduction modulo \(p\) is multiplication by \(Y\) times a unit, of rank \(d-1\) for \(d\ge2\) and rank zero for \(d=1\). The Smith form of that divided matrix therefore has \(d-1\) unit entries and one of valuation \(d(h-1)\). Multiplying back by \(p\) gives the asserted natural-order group.

For the maximal order, the dual is given locally by the inverse of the ideal \((f^d/(p z^{p-1}))\mathfrak D\), where \(\mathfrak D\) is its different. Its primary quotient is isomorphic to the quotient of the maximal order by that integral ideal. At \(p\) the two branch exponents are \(d(h-1)-1\) and \(d-1\). On the cyclotomic branch use a uniformizer \(\pi=\zeta_p-1\), with \(p\) a unit times \(\pi^{p-1}\). Writing \(d-1=(p-1)b+r\), the \(\pi^{d-1}\) ideal is \(p^b\) times \(\pi^r\); for \(0\le r<p-1\), the latter quotient has order \(p^r\) and is killed by \(p\), so its Smith invariant valuations are \(r\) ones and \(p-1-r\) zeros. This proves the formula. At \(q\nmid 2cp\), the natural and maximal orders coincide and the discriminant is a unit; the polynomial \(z^p-T\) is separable mod \(q\). If \(q\mid A\), \(z=-1\) is a simple root and hence gives exactly one \(\mathbb Z_q\)-branch by Hensel; the other branches have \(f\) a unit. On that branch the valuation of \(f\) is \(v_q(A)\), by the norm \(A/c\), and the local codifferent multiplier is a unit outside the \(f^d\) factor. This proves the remaining primary assertions. For \(q\nmid A\), \(f\) is a unit everywhere. \(\square\)

These elementary-divisor profiles remain exact even if the actual cofactor contains other square owners. They impose no global exclusion on such contacts.

### All powers, without the restriction \(d\le p\)

The preceding natural-order group formula extends to every \(d\ge1\), with the same \(b,r\) as for the maximal order:
\[
 Q_d(\Lambda)_p\simeq
 \mathbb Z/p^{\,d(h-1)+1}\mathbb Z\ \oplus\
 (\mathbb Z/p^{\,b+1}\mathbb Z)^r\ \oplus\
 (\mathbb Z/p^{\,b}\mathbb Z)^{p-1-r}.
\]
Consequently the natural- and maximal-order primary modules differ by exactly two powers in the displayed linear summand for all degrees \(d\), even when the cyclotomic summands themselves have order beyond \(p\).

To prove this, put \(B=\mathbb Z_p[\zeta_p]\), \(\pi=\zeta_p-1\), and write the two local components of \(f\) as \(a_1,a_2\), with \(v_p(a_1)=h-1\) and \(v_\pi(a_2)=1\). The natural order is the fiber product
\[
 \Lambda_p=\{(x,y)\in\mathbb Z_p\times B:\bar x=\bar y\in\mathbb F_p\}.
\]
Indeed the \(z\)-generator has equal residues on both branches, so the inclusion holds; the right side has index \(p\) in the maximal order, just as the natural order. As a free module this is \((x,x+\pi v)\), for \(x\in\mathbb Z_p\), \(v\in B\). Multiplication by \(f^d\) has matrix in these coordinates
\[
 (x,v)\longmapsto (a_1^dx,\ g x+a_2^d v),\qquad
 g=(a_2^d-a_1^d)/\pi.
\]
Since \(v_\pi(a_1^d)=(p-1)d(h-1)>d\), one has \(v_\pi(g)=d-1\). Thus after quotient by the image of the \(B\) summand, the cokernel is generated by one free \(\mathbb Z_p\) generator \(e_0\) and the finite group \(G=B/\pi^dB\), with the one extra relation \(a_1^de_0+\bar g=0\). For \(d-1=(p-1)b+r\), \(0\le r<p-1\), the group \(G\) has \(r+1\) factors of order \(p^{b+1}\) and \(p-2-r\) factors of order \(p^b\), as before (including \(r=p-2\) when all factors are long). Its order-\(p\) element \(\bar g\) lies in \(p^bG\) and is nonzero. Consequently it has only long-factor components and is \(p^b\) times a primitive vector modulo \(p\) in those factors. An automorphism of their free \(\mathbb Z/p^{b+1}\mathbb Z\) module carries it to \(p^b e_1\) on one long factor. The two-generator presentation on \(e_0,e_1\) now has relations \(a_1^de_0+p^b e_1=0\), \(p^{b+1}e_1=0\). Its Smith valuations are \(b\) and \(d(h-1)+1\), since \(d(h-1)\ge b\) and their sum is \(d(h-1)+b+1\). The untouched factors give exactly the stated complete formula. This proves the all-degree comparison. \(\square\)


## Finite exact Smith check

As a numerical sanity check (not an input to the proof), choose \((p,n,c,h)\) equal to \((5,2,21,2),(5,2,121,3),(7,2,45,2),(7,3,335,3),(11,4,105,2),(11,5,1299,3)\). For each case and every \(1\le d\le3p\), form the integer \(p\)-by-\(p\) matrix of multiplication by \(cf=c+cz\) on the \(z\)-power basis: diagonal entries \(c\), subdiagonal entries \(c\), and top-right entry \(2^n\). Its \(d\)-th matrix power has the same local Smith valuations as multiplication by \(f^d\), since \(c\) is a \(p\)-unit. Exact integer Smith computations with SymPy matched the multiset above in all 138 cases, including degrees exceeding \(p\) and nonsquarefree shifts.
