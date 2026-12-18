# Joint local digits of actual mixed Fermat descendants

Unconditional. A primitive parent prime forces nonconcentration of two local statistics of actual primitive factors across a finite set of descendant layers. The result is about centered residue representatives, not bounds on the ordinary size of the factors. It does not exclude a square in the parent layer or prove squarefree infinitude.

## Setup and observable digits

Fix colors \(s\ge u\ge1\), put \(D=2^u\), \(A=2^{2^s}\), and let \(r\) be an odd prime sufficiently large in terms of these colors. Let \(p\) be an actual primitive parent prime:
\[
\operatorname{ord}_p(-A)=r.
\]
Let \(\omega_2\in\mathbf Z_p\) be the Teichmüller representative of \(2\), \(w=\log(2/\omega_2)\), \(h=v_p(w)=v_p(A^r+1)\), and \(\lambda=w/p^h\bmod p\). In particular a parent Wieferich square has \(h\ge2\).

Observe the two upper colors \((b,d)=(s+1,1),(s+2,1)\), and the lower twists \((b,d)=(s-u,d)\) for odd \(1\le d<D\), together with the lower twists \(d+2D\) when used below. For each observation put
\[
 B=2^{2^b},\quad M=2^{b+1}r,\quad a=(-B)^d,\qquad C_j=\Phi_{rp^j}(a),\quad j\ge1.
\]
In all these observations \(C_j\) is prime to \(p\). Its prime factors are \(q=1+Mp^j k_q\), with positive integers \(k_q\). For an upper color, this follows from the usual primitive-divisor criterion for cyclotomic layers. For a lower twist, \(\Phi_{rp^j}((-B)^d)=\prod_{e\mid d}\Phi_{e r p^j}(-B)\): the identity follows by classifying orders of the roots after taking their \(d\)-th powers, since \((d,rp)=1\). All primes of these layers are primitive for \(-B\) at their respective indices, because the only possible nonprimitive prime at any of the indices is the largest index prime \(p\), which does not divide the layers. For the sign conversion, an odd exact order \(e r p^j\) for \(-B\) gives exact order \(2 e r p^j\) for \(B\), hence \(2^{b+1}e r p^j\) for \(2\). This proves the claimed common step, including multiplicities \(e_q=v_q(C_j)\).

With \(L=Mp^j\) define the *actual factor statistics*
\[
 S_j=\sum_{q\mid C_j}e_q k_q,\qquad
 F_j=\sum_{q\mid C_j}e_q\,\frac{\log(1+Lk_q)}{L},\qquad
 T_j=\sum_{q\mid C_j}e_q\,\frac{2(Lk_q-\log(1+Lk_q))}{L^2}.
\]
All are in \(\mathbf Z_p\), with \(S_j\) an integer. The local summands of \(F_j,T_j\) are congruent to \(k_q,k_q^2\) respectively modulo \(p^j\). The first summand is an isometric bijection of \(\mathbf Z_p\) onto itself as a function of \(k_q\), by logarithm and exponential. Set \(\ell=2h-1\) and define
\[
 V_j=T_j+\frac{2(S_{j+\ell}-S_j)}{M p^j}.
\]
The quantities \(F_j/p^{h-1}\) and \(V_j/p^{2h-2}\) are \(p\)-integral. Denote their residues by \(f_j,v_j\). If \([z]_p\) denotes the centered integer representative of \(z\in\mathbf F_p\), then for every \(j\ge1\)
\[
 \max_{\mathrm{observations}}\left\{\left|[f_j]_p\right|,
                  \left|[v_j/\lambda]_p\right|\right\}
       \gg_{s,u} p^{\,1-1/D}.
 \tag{1}
\]
There are separate bounds \(p^{1-2/D}\) using only first digits or only second digits (no division by \(\lambda\) is needed in the latter separate bound). For \(D=2\) the separate exponent is zero; the combined exponent is \(1/2\).

## Exact first and second digits

Let \(\omega\) be the Teichmüller representative of \(a\), \(U=\omega^r\), \(c_t=t/(t+1)\), and \(e_t=t/(t+1)^2\). In the lower observations \(U=U_0^d\), where \(U_0\) is a primitive \(2D\)-th root; in the upper observations \(U=-1\). This is because the Teichmüller order is the same as the order modulo \(p\), and \(\operatorname{ord}_p(2)=2^{s+1}r\). The logarithm \(w_a=\log(a/\omega)=d2^b w\) has valuation \(h\). Let
\[
 H(X)=\log\bigl(\Phi_r(\omega e^X)/\Phi_r(\omega)\bigr),\qquad X_j=p^{j-1}w_a .
\]
The denominator is a unit, since \(U\ne1\). With \(\Gamma=H'(0)\), \(\Delta=H''(0)\), differentiation of \(\Phi_r(z)=(z^r-1)/(z-1)\) gives
\[
 \Gamma\equiv r\,\frac{U}{U-1}-c_{B^d},\qquad
 \Delta\equiv-r^2\,\frac{U}{(U-1)^2}-e_{B^d}\pmod p.
\]
Every derivative of \(H\) at zero is \(p\)-integral: differentiate the rational function \(z\Phi'_r(z)/\Phi_r(z)\) using \(z\,d/dz\) and evaluate at \(\omega\). For \(p\ge5\) the error after the second-order Taylor truncation at \(X_j\) has valuation at least \(3v_p(X_j)\), by the factorial denominator bound term by term.

The cyclotomic quotient identity gives \(\log C_j=H(p X_j)-H(X_j)\). Dividing the first-order term by \(Mp^j\) gives \(F_j\equiv (p-1)\Gamma w_a/(pM)\bmod p^h\); the quadratic error has valuation at least \(j+2h-2\ge h\). Consequently
\[
 \frac{f_j}{d}\equiv -\frac{\lambda}{2r}
       \left(r\,\frac{U}{U-1}-c_{B^d}\right)\pmod p .
 \tag{2}
\]

For the second digit, the factor identity \(\log C_j=Mp^j S_j-(Mp^j)^2T_j/2\) is exact by definition of \(T_j\). The analytic expression for \(\log C_{j+1}-p\log C_j\) has leading term \(p(p-1)(p^2-1)\Delta X_j^2/2\) and error of valuation at least \(3v_p(X_j)+1\). Comparing gives \(S_{j+1}-S_j\in p^j\mathbf Z\), and, after division by \(p(Mp^j)^2/2\),
\[
 T_j-pT_{j+1}+\frac{2(S_{j+1}-S_j)}{M p^j}
 \equiv (p-1)(p^2-1)\frac{\Delta w_a^2}{M^2 p^2}
       \pmod{p^{2h-1}} .
\]
The error estimate after division is \(3(h+j-1)-2j\ge2h-1\), even at \(h=j=1\). Sum this congruence at \(j,j+1,\ldots,j+\ell-1\) weighted by \(1,p,\ldots,p^{\ell-1}\); the jumps telescope and the terminal \(p^\ell T_{j+\ell}\) disappears. Thus \(V_j\in p^{2h-2}\mathbf Z_p\), and
\[
 \frac{v_j}{d^2}\equiv-\frac{\lambda^2}{4}\frac{U}{(U-1)^2}
                      -\frac{\lambda^2}{4r^2} e_{B^d}\pmod p .
 \tag{3}
\]

## The full trace projector

Let \(K=\mathbf Q(\zeta)\), \(\zeta\) primitive of order \(2D\), and use the embedding into \(\mathbf Z_p\) reducing \(\zeta\) to \(U_0\). By the upper observations, where \((U+1)/(U-1)=0\) and \(U/(U-1)^2=-1/4\), fixed rational combinations of (2) recover \(\lambda,\lambda/r\); fixed rational combinations of (3) divided by \(\lambda\) recover \(\lambda,\lambda/r^2\). The pair of constants \(c_{B}\) and the pair \(e_B\) are distinct for the two upper bases. Thus the observed centered digits in (1) give, by fixed rational linear combinations modulo \(p\), the values of
\[
 \lambda z_d,\qquad \lambda g_d,\qquad
 z_d=\frac{\zeta^d+1}{\zeta^d-1},\quad g_d=\frac{\zeta^d}{(\zeta^d-1)^2},
\]
at the chosen embedding for all odd \(1\le d<D\).

The \(z_d\) form a basis of the conjugation-odd subspace of \(K\), and the \(g_d\) form a basis of its conjugation-even subspace. For completeness, \(z_d=-i\cot(\pi d/(2D))\), \(g_d=-\csc^2(\pi d/(2D))/4\) in the standard complex embedding. Fourier diagonalization on \((\mathbf Z/2D)^\times\) reduces the respective span statements to nonvanishing of the odd-character cotangent sums and even-character cosecant-squared sums. The partial fraction expansions of cotangent and cosecant squared identify these sums, up to nonzero constants, with \(L(1,\chi)\) for odd characters and \(L(2,\chi)\) for even characters. Dirichlet nonvanishing at one for nonprincipal characters, and the Euler product at two, suffice. Summing over all odd \(d\) gives the same spans as \(1\le d<D\), because inverse classes negate \(z_d\) and fix \(g_d\).

Combine the two bases into a full basis \(\beta_1,\dots,\beta_D\) and take its trace-dual basis \(\beta_i^*\) over \(\mathbf Q\). If \(X\) bounds all the observed centered digits in (1), clear the fixed rational denominators in their linear combinations and in the dual basis. This gives a single algebraic integer \(\xi\), all of whose complex conjugates have magnitude \(O_{s,u}(X)\). Its values modulo the \(D\) primes above the completely split prime \(p\) are a fixed nonzero scalar times
\[
 \lambda\sum_i \beta_i(U_0)\,\beta_i^*(U_0^k)
     =\lambda\,\mathbf 1_{k=1}
\]
for \(k\in(\mathbf Z/2D)^\times\). The equality is the full trace-dual identity: the two matrices of embeddings are square and transposed inverses by the definition of trace duality. Only finitely many primes from fixed denominators have to be excluded. Thus \(\xi\ne0\) and \(p^{D-1}\mid N_{K/\mathbf Q}(\xi)\), proving (1). Using just one parity subspace gives the projector \((I\pm J)/2\), with \(J\) the inversion permutation, and therefore a norm divisible by \(p^{D-2}\); this proves the separate estimates.

In particular the first-only estimate forces, for at least one observed layer, the sum of the absolute centered representatives of the individual first summands modulo \(p^h\), weighted by \(e_q\), to be \(\gg_{s,u}p^{h-2/D}\). This is a statement about low local digits even when the actual \(k_q\) are arbitrarily large. No assumption that the factors are ordinary, or simple, is used in (1). For the finite Fourier identities above, the partial-fraction expansions give \((2(2D)/\pi)L(1,\chi)\) for the odd cotangent transform, and \(2(2D)^2 L(2,\chi)/\pi^2\) for the even cosecant-squared transform. The former is nonzero by the classical Dirichlet nonvanishing theorem, the latter by absolute Euler convergence.


## A version with raw second-order digits

There is also a full-field estimate without dividing the observed second digit by \(\lambda\):
\[
 \max_{\mathrm{expanded\ observations}}
      \left\{|[f_j^2]_p|,\ |[v_j]_p|\right\}
          \gg_{s,u}p^{\,1-1/D}.
 \tag{4}
\]
Here the expanded observations include the lower twists \(d+2D\) as well as \(d\); the roots \(U\) are equal for those paired twists. The squared first digit is itself a raw second-order observable: it is the residue of
\[
 \frac{2(C_j-1-\log C_j)}{(Mp^j)^2p^{2h-2}}
\]
by the expansion \(e^x-1-x=x^2/2+O(x^3)\), with \(x=\log C_j\). Thus (4) can be expressed using only unlogged-minus-logged and adjusted logarithmic second moments.

To see the full projector from these raw data, write \(z=(U+1)/(U-1)\), \(g=U/(U-1)^2\), \(c=c_{B^d}\), \(A_c=1/2-c/r\). Equations (2) and (3) now give
\[
 4 f_j^2/d^2=\lambda^2(A_c+z/2)^2,\qquad
 v_j/d^2=-\lambda^2g/4-\lambda^2 e_{B^d}/(4r^2)
 \quad\bmod p .
\]
At the two upper observations \(z=0\), \(g=-1/4\); the \(v_j\) recover \(\lambda^2,\lambda^2/r^2\). An upper squared digit then recovers \(\lambda^2/r\), because its coefficient \(-c\) is nonzero. At a lower observation the second digit recovers \(\lambda^2 g\). Subtract \(\lambda^2 A_c^2+\lambda^2(1+4g)/4\) from the first expression, using \(z^2=1+4g\), to recover \(\lambda^2 A_c z\). Pairing \(d\) with \(d+2D\) gives the same \(z\) and two distinct rational constants \(c,c'\). The identity \(c'A_c-cA_{c'}=(c'-c)/2\) gives \(\lambda^2 z\) by a fixed rational combination. All full-basis values with common scalar \(\lambda^2\) are therefore recovered from the raw digits. The same norm proof gives (4).

The normalized parent/descendant depth calculation is developed separately in [Cyclotomic descendant depth](cyclotomic-descendant-depth.md).


The same theorem works for any fixed integer base \(a_0\ge2\) in place of \(2\): replace \(A,B,\omega_2,w\) by \(a_0^{2^s},a_0^{2^b},\omega_{a_0},\log(a_0/\omega_{a_0})\) and use \(\operatorname{ord}_q(a_0)\) in the primitive order step. The factors \(2^b\) and \(2^{b+1}\) in the logarithm and the common step do not change; they are exponents in the construction. The constants can also depend on \(a_0\). Direct integer modular evaluation of the cyclotomic quotients and truncated logarithms checked the first and adjusted second formulas in 168 configurations. Half used base \(2\); half used integer bases with a deliberately chosen depth-two lift, not extra base-2 Wieferich primes.


## The compatible first-digit strings

For each fixed observation (fixed parent prime), the ordinary integer sums \(S_j\) also have a coherent \(p\)-adic limit:
\[
 S_j\equiv\frac{p-1}{pM}\,\Gamma\,\log(a/\omega)\pmod{p^j}.
\]
Indeed \(F_j-S_j\in p^j\mathbf Z_p\) term by term, and the error in the linear analytic approximation to \(F_j\) has valuation at least \(j+2h-2\). The limit is transcendental over \(\mathbf Q\). Under a complex embedding \(\Gamma=\omega\Phi'_r(\omega)/\Phi_r(\omega)\) has real part \((r-1)/2>0\), by summing \(\operatorname{Re}(\omega/(\omega-\xi))=1/2\) over the roots of \(\Phi_r\). In particular it is a nonzero algebraic number. The nonzero logarithm of \(a/\omega\in1+p\mathbf Z_p\) is transcendental by [Mahler's \(p\)-adic Lindemann theorem](https://ems.press/content/book-chapter-files/27406): otherwise its nonzero algebraic argument would have algebraic exponential \(a/\omega\). Thus the actual weighted residue sums recover successively longer prefixes of a nonperiodic transcendental \(p\)-adic digit string. This is a restriction on the compatible residue sums, not a statement about individual factor valuations.


## A local limitation

The congruences alone do not certify multiplicities. For fixed \(p,M,j\), with \(p\ge5\) and \(p\nmid M\), any two target sums modulo \(p^K\) for the first integer residual \(k\) and the logarithmically corrected squared residual can be formally realized using four free residuals. Modulo \(p\) these statistics are \(k,k^2\). Writing the four residuals as \(S/4+y_i\), with \(\sum y_i=0\), reduces the second target to a three-dimensional nondegenerate quadratic form on the hyperplane of zero sum. Over \(\mathbf F_p\) it contains a hyperbolic plane, so every value has a nonzero representing vector. Hence the four residuals are not all equal, and the Jacobian rows \(1\) and \(2k\) have rank two. Hensel lifting realizes the two targets modulo any \(p^K\). A designated residual of multiplicity two can be added by subtracting its contributions before choosing the four free residuals. One may also choose distinct primes in the resulting compatible residue classes, but there is no reason for them to divide the actual cyclotomic integers. The missing ingredient is an arithmetic restriction on the actual factorization, not a formal contradiction between the two local moments.


The same limitation applies to any fixed number \(m\) of local moments when \(p\) is sufficiently large in terms of \(m\). Suppose the analytic summands and their derivatives reduce to \(k^\ell,\ell k^{\ell-1}\) for \(1\le\ell\le m\), as do the successive logarithm-tail corrections after normalizing their first terms. With \(t=2m+1\) free residuals, count solutions of the prescribed power sums over \(\mathbf F_p\) by additive orthogonality. The zero frequency contributes \(p^{t-m}\), and the total nonzero-frequency error is \(O_m(p^{t/2})\) by the one-variable Weil bound for a nonconstant polynomial of degree at most \(m<p\). Solutions using fewer than \(m\) distinct residuals number \(O_m(p^{m-1})\). Thus a regular solution exists: the \(m\) columns at distinct residuals form a Vandermonde matrix times the nonzero derivative indices. Hensel lifts it to every finite precision. Prescribing one doubled residual only translates the moment targets. This comparison does not preserve the numerical product of a fixed actual layer; it identifies a limit of arguments using only finitely many local moments and no further restrictions on its factors.
