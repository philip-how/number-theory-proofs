# Exact higher depth from moment-cancelled true dyadic layers

*AI-assisted proof note, December 2026. No priority claim.*

Let \(D=2^a r^j\), \(r\) odd prime, \(a,j\ge1\), and let \(p\) be an actual primitive prime, with
\[
\operatorname{ord}_p(2)=D,\qquad e=v_p(2^{D/2}+1).
\]
We give arbitrary-rank banks of globally independent **rational** Kummer classes with exactly known local depth \(ke\), for growing integers \(k\), using only true dyadic cyclotomic layers. Most notably the second construction uses prime-rank rows themselves. These classes remain compatible with a repeated primitive prime on every such row.

## 1. Descendant layers, arbitrary color and odd-power rank

Let \(\zeta\in\mathbb Q_p\) be the \(D\)-th root congruent to \(2\), and \(t=\log(2/\zeta)\), so that \(v_p(t)=e\). Put \(n_0=2^{a-1}r^{j-1}\). For an odd exponent \(b\) coprime to \(D\), with \(b<p\), replace \(2,\zeta,t\) by \(2^b,\zeta^b,bt\), respectively.

Take a prime \(\ell\equiv1\bmod D\) and normalize the true layer by
\[
R_\ell=\Phi_{D\ell}(2^b)/\ell,\qquad
B(z)=\Phi_D(\zeta^b\exp z)/z.
\]
The cyclotomic identity \(\Phi_{D\ell}(X)=\Phi_D(X^\ell)/\Phi_D(X)\) gives
\[
R_\ell=B(\ell bt)/B(bt),\qquad
\log R_\ell=\sum_{h\ge1} c_h(\ell^h-1)(bt)^h,
\]
where \(c_h\) are the coefficients of \(\log(B(z)/B(0))\). Here \(B(0)\) is a \(p\)-unit. These are genuine base-2 descendants, since for \(\ell>b\),
\(\Phi_{D\ell}(2^b)=\prod_{d\mid b}\Phi_{D\ell d}(2)\).

Set \(U=\zeta^{b n_0}\), a primitive \(2r\)-th root. The formula
\[
\Phi_D(\zeta^b\exp z)=\frac{1-\exp(rn_0z)}{1+U\exp(n_0z)}
\]
gives
\[
c_1=n_0\left(\frac r2-\frac{U}{1+U}\right),\quad
c_h=\frac{n_0^h}{h!}
\begin{cases}
(B_h/h)r^h-H_h(U)&h\ge2\text{ even},\\
-H_h(U)&h\ge3\text{ odd},
\end{cases}
\]
where \(B_h\) are Bernoulli numbers and \(H_h(X)=(X\,d/dX)^h\log(1+X)\). In particular \(H_1=X/(1+X)\), and for \(h\ge2\), \(H_h=XP_{h-2}(X)/(1+X)^h\), where the signed Eulerian polynomial \(P_{h-2}\) has integer coefficients, constant coefficient \(1\), and degree at most \(h-2\) (direct induction).

**Uniform coefficient selection.** For any \(1\le k\le r-2\), choose \(b\) from the \(r-1\) odd labels \(1,3,\ldots,2r-1\) excluding \(r\). These are coprime to \(D\), smaller than \(p\), and give distinct values of \(U\bmod p\). The equation \(c_k=0\bmod p\) amounts to \(H_k(U)=C\) for a constant \(C\in\mathbb F_p\) (Bernoulli denominators are \(p\)-units here). Its numerator is a nonzero polynomial of degree at most \(k\): if \(C\ne0\) its constant coefficient is nonzero, and otherwise its \(X\) coefficient is \(1\). So some \(b\) makes \(c_k\) a unit. No degree, color, or owner-height exception remains.

There are two useful simplifications without varying \(b\). At \(b=1\), \(c_3\) is always a unit for \(p>3\), since \(H_3(U)=U(1-U)/(1+U)^3\) and \(U\ne\pm1\bmod p\). For fixed \(a\), \(j=1\), every fixed odd \(k\ge3\) has unit \(c_k\) for sufficiently large \(r\): \(U\equiv A=2^{n_0}\), and the signed Eulerian numerator has constant and leading coefficients \(\pm1\), hence no integer root \(A\ge2\). Also \(c_2\) is a unit on all large prime ranks in each fixed color. Otherwise \(p\mid (A+1)^2r^2-12A\); substituting \(p=2^a r v+1\) shows \(p\mid (A+1)^2-12A(2^a v)^2\ne0\). Hence \(v\gg_A r\), \(p\gg_A r^2\). The positive quotient of the first polynomial by \(p\) would be bounded and congruent to \(-12A\bmod r\), impossible for large \(r\).

## 2. Moment cancellation and global independence

Choose \(k\) distinct primes \(\ell_i\equiv1\bmod D\), all in a common sufficiently large interval \([L,2L)\), in distinct nonzero residue classes modulo \(p\), different from \(1\). Arbitrarily many disjoint such blocks are available by CRT and the prime number theorem in arithmetic progressions for the fixed modulus \(Dp\). Avoid divisors of \(\Phi_D(2^b)\), and take all labels larger than \(b,D\).

The matrix \((\ell_i^h-1)_{1\le h,i\le k}\) has determinant a \(p\)-unit: factor each column by \(\ell_i-1\) and use monic polynomials \(1+X+\cdots+X^{h-1}\) to obtain a Vandermonde determinant. Thus an integral cofactor vector \(d_i\) cancels all moments with \(h<k\), and has \(k\)-th moment prime to \(p\).

All terms of \(c_h\) have valuation at least \(0\) for \(h<p-1\), and at least \(-1-v_p(h)-v_p(h!)\) thereafter by von Staudt–Clausen and the Eulerian formula. For \(p>D\ge2r\), \(k\le r-2\), \(e\ge1\), this guarantees \(v_p(c_h(bt)^h)>ke\) for every \(h>k\) (for \(h\ge p-1\) the loss is at most \(1+2h/(p-1)\)). The selected \(c_k\) is a unit and the \(k\)-th moment a unit. Consequently
\[
\boxed{v_p\left(\prod_{i=1}^k R_{\ell_i}^{d_i}-1\right)=ke.}
\]

The denominator primes \(\ell_i\) are private. They do not divide their own numerator (the only possible nonprimitive occurrence would require them to divide \(\Phi_D(2^b)\)), and cannot divide other numerators since a primitive occurrence would force \(D\ell_l\mid\ell_i-1\), impossible in \([L,2L)\). Each block vector has a coefficient nonzero modulo \(p\), so disjoint blocks yield arbitrarily many independent rational classes modulo \(p\)-th powers. Independence also holds over \(\mathbb Q^{\rm ab}\) (the nontrivial rational \(p\)-th-root extension would be degree \(p\), not abelian), and extends to every \(p^n\) by absorbing a root of unity when dividing the common exponent valuation. At the actual oriented place, each direction therefore has exact local Kummer degree \(p^{\max(0,n-ke+1)}\) at level \(p^n\).

This proves growing-order exact amplification through true descendant layers. The uniform cubic coefficient also works for every rank without a base change.

## 3. More importantly: true prime-rank rows, not descendants

Put \(A=2^{2^{a-1}}\), and \(C_n=(A^n+1)/(A+1)\). At the true owner \(p\), let \(U\) be the primitive \(2r^j\)-th root congruent to \(A\), and \(t'=\log(A/U)\), of valuation \(e\).

For any \(1\le k\le r\), choose odd \(b\in\{1,3,\ldots,2r-1\}\setminus\{r\}\) with \(H_k(U^b)\) a unit. The \(r-1\) distinct choices suffice because for \(k\ge2\) the numerator's nonzero roots number at most \(k-2\), and \(H_1(U^b)\ne0\). Choose prime labels \(\ell\equiv b\bmod 2r^j\), and normalize \(S_\ell=C_\ell/C_b\); its exact logarithm is
\[
\log S_\ell=\log\frac{1+U^b e^{\ell t'}}{1+U^b e^{bt'}}
=\sum_{h\ge1}\frac{H_h(U^b)}{h!}(\ell^h-b^h)(t')^h.
\]
This time no Bernoulli coefficients appear. In distinct nonzero residue classes modulo \(p\), chosen different from \(b\), use the same cofactor vector construction (factor columns by \(\ell_i-b\)). The \(k\)-th coefficient is a unit, and the factorial denominator bound gives a strictly higher valuation for all subsequent terms. Hence
\[
\boxed{v_p\left(\prod_{i=1}^k S_{\ell_i}^{d_i}-1\right)=ke,\qquad 1\le k\le r.}
\]

The global independence needed here is also unconditional. For distinct large odd primes \(\ell\nmid A+1\), the integers \(C_\ell\) have disjoint support (each of their prime factors is primitive of order \(2\ell\) for \(A\)); they are coprime to fixed \(C_b\) once \(\ell>b\). For each fixed actual \(p\), only finitely many of them are \(p\)-th powers. Indeed if \(C_\ell=y^p\), write \(\ell=pn+c\), \(0\le c<p\), and \(z=A^n\), obtaining the Thue equation
\[
(A+1)y^p-A^c z^p=1.
\]
The binary form is irreducible unless \(A^c/(A+1)\) is a rational \(p\)-th power (prime binomial irreducibility); in that exceptional case clearing constants reduces to a fixed nonzero difference of two integral \(p\)-th powers, with finitely many positive solutions. Thue's theorem therefore gives finitely many prime-label exceptions. Choose the prime intervals beyond them. Each \(C_\ell\) then has a private valuation nonzero modulo \(p\), giving independent classes for disjoint blocks, as in §2.

This proves that arbitrarily large global Kummer banks detecting exact depth \(ke\) can be built entirely from **true prime-rank rows**, even for \(k\) growing linearly with the odd rank prime.

## 4. Remaining obstruction

Under a hypothetical cofinite primitive Wieferich cover, all sufficiently large prime labels in §3 carry distinct true repeated prime divisors. The local depth conditions above constrain the *whole* normalized row or product, not those repeated prime factors separately; other primitive factors can compensate their residues. Thus neither the growing exact depths nor global independence rule out a singleton square owner or prove squarefree infinitude.