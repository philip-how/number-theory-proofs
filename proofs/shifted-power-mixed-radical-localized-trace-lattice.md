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
