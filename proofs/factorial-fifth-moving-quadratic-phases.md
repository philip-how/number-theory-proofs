# Individual factorial square contacts at a fifth with a moving quadratic phase

*AI-assisted proof note, December 2026. This is a restricted-phase singleton bound, not a generic prime-support or squarefreeness theorem.*

Let \(p=5m+1\) be prime, \(n=2m+s\) for a fixed integer \(s\), and \(c\ne0\) a fixed integer. Let \(C_s\) denote the rational transfer from \((2m)!\) to \(n!\) obtained by replacing each factor \(2m+i\) by \(i-2/5\), with reciprocal factors for \(s<0\). Put \(a=(C_s/c)^5\). At a prime \(\mathfrak q\) of \(F=\mathbb Q(\sqrt5)\) over \(p\), choose a generator \(\pi\) of norm \(p\) balanced so that both real absolute values are \(\asymp\sqrt p\). Fix the embedding and generator in advance. This is possible by the Minkowski class-number bound for \(F\) and its real units, including one of norm \(-1\).

Write \(E_n=H_n-W_p\bmod p\). Among \(X\le p\le2X\), count the actual \(p^2\mid n!+c\) with phase
\[
 E_n\equiv-\frac1{2a^2}+\frac{\tau}{\bar\pi}\pmod{\mathfrak q},
 \qquad \tau\in\mathcal O_F,\quad \max_\sigma|\tau^\sigma|\le T .
\]
For every \(\varepsilon>0\) the count is \(O_{c,s,\varepsilon}(X^{1/2}(1+T)^{3+\varepsilon})\); if \(\tau\) is a rational integer, this is \(O_{c,s,\varepsilon}(X^{1/2}(1+T)^{2+\varepsilon})\). In particular each fixed bounded menu of numerators gives \(O_{c,s,T}(X^{1/2})\).

## From a square to two equations

In \(K=\mathbb Q(\zeta_5)\) choose a prime above \(\mathfrak q\), and use its Teichmüller character \(\omega\). Write \(J=J(\omega^{-m},\omega^{-m})\), \(J'=\sigma_2 J\) with \(\sigma_2(\zeta_5)=\zeta_5^2\), and \(S=(J')^2/J\). Complex conjugation gives \(S\bar S=p\). Put \(Q=S+\bar S\in F\).

For the depth-two formula, the Gauss-sum quotient expresses \(S=g(\omega^{-2m})^5/p^2\), since \(g(\omega^{-m})g(\omega^{-4m})=p\). By [Gross–Koblitz](https://annals.math.princeton.edu/1979/109-3/p06), this equals \(-\Gamma_p(2/5)^5\) in the chosen embedding. For \(k=2m\), the reflection law gives \(\Gamma_p(-k)=1/k!\), and the logarithmic derivative there is \(H_k-W_p\bmod p\): reflect to \(k+1\), apply the unit-step recurrence, and use \(\Gamma_p(p)=1-pW_p\bmod p^2\) at zero. Expanding at \(-k\) with increment \(2p/5\) gives \(S\equiv-(k!)^{-5}(1+2pE_k)\bmod p^2\). The true factorial transfer equals \(C_s(1+(2p/5)(H_n-H_k))\bmod p^2\), so a square hit gives
\[
 S\equiv a(1+2pE_n),\qquad Q\equiv a+p(2aE_n+a^{-1})\pmod{\mathfrak q^2}.
\]
In the specified phase, \(Q-a-2a\tau\pi\equiv0\bmod\mathfrak q^2\).

The vanishing sets of \(J,J'\) at the four split primes, indexed by residues \(1,2,3,4\), are respectively \(\{3,4\}\) and \(\{2,4\}\), with valuation one. This follows from the [fifth-anchor binomial reductions](factorial-fifth-anchor-prime-contacts.md) and \(J\bar J=J'\bar J'=p\). Thus the valuations of \(S,\bar S\) are \((0,2,-1,1)\) and \((1,-1,2,0)\). Hence \(Q\) is integral at \(\mathfrak q\) and has at most one pole at its conjugate, and
\[
 \lambda=\frac{\bar\pi Q-a\bar\pi-2a\tau p}{\pi^2}
\]
lies in a fixed fractional integer lattice. In both embeddings, \(\lambda=-2a\tau\bar\pi/\pi+O_{c,s}(1)\) by \(|Q^\sigma|\le2\sqrt p\). Thus its norm is \(4a^2\operatorname{Norm}(\tau)+O_{c,s}(1+T)\), while both its absolute values are \(O_{c,s}(1+T)\). For each \(\tau\), there are \(O_{c,s}(1+T)\) possible norms in a fixed denominator lattice. For a nonzero specified norm, the ideal divisor bound in the fixed quadratic field and the real unit orbit bound give \(O_{c,s,\varepsilon}((1+T)^\varepsilon)\) admissible \(\lambda\)'s; norm zero contributes only the zero element. Indeed, after fixed denominator clearance the ideal norm is an integer of size \(O((1+T)^2)\), and each principal ideal has only logarithmically many balanced generators in the indicated box.

The cyclotomic field \(K\) is principal by its Minkowski bound \((4/\pi_{\rm real})^2(4!/4^4)\sqrt{125}<2\), where \(\pi_{\rm real}\) is the circle constant. Balance a generator of the chosen split prime by a cyclotomic unit; its four embeddings have size \(\asymp X^{1/4}\). Denote its conjugates by \(x_i\), indexed so that \(x_i\) generates the prime indexed by \(i\). Then \(J=u x_3x_4,\ J'=v x_2x_4,\ \pi=w x_1x_4\), with unit factors in a fixed finite set: the ideal factorizations match and all embedding sizes of the ratios are bounded. It follows that \(\bar\pi Q=c_1x_2^3x_4+c_2x_3^3x_1\) for fixed nonzero unit choices \(c_1,c_2\). For fixed \(\tau,\lambda\) the displayed equation defining \(\lambda\) now gives
\[
 c_1 x_2^3x_4+c_2x_3^3x_1-c_3x_1^2x_4^2-c_5x_1x_2x_3x_4-c_4x_2x_3=0 .
\]
Its conjugate under \(\sigma_2\) is a second equation with cyclically permuted top form. The first top form is absolutely irreducible. As a polynomial in \(x_1\) it has quadratic coefficient \(-c_3x_4^2\), linear coefficient \(c_2x_3^3-c_5x_2x_3x_4\), and constant \(c_1x_2^3x_4\). It is primitive over \(\mathbb C[x_2,x_3,x_4]\): neither prime factor \(x_2,x_4\) of the constant divides the linear coefficient. If \(c_3=0\), this primitive linear polynomial is irreducible. Otherwise its discriminant, viewed in \(\mathbb C(x_2,x_4)[x_3]\), is an even polynomial of degree six with nonzero constant: it is the square of the odd linear coefficient in \(x_1\) as a polynomial in \(x_3\), plus \(4c_1c_3x_2^3x_4^3\). If it were a square in the rational function field it would be a polynomial square. Its square root would have to be even or odd in \(x_3\); the nonzero constant excludes odd parity, and the degree three excludes even parity. This proves irreducibility. The conjugate top form has a different cubic-linear monomial and is not an associate. Thus the equations are coprime.

The \(x_i\) are independent linear forms in the four integer coordinates of the generator in an integral basis. Those coordinates are \(O(X^{1/4})\). Two coprime equations of these fixed degrees have \(O(X^{1/2})\) integer solutions in that box: choose a bounded integral linear change giving the first equation nonzero constant leading coefficient in one variable, take the nonzero resultant in the other three variables, and apply the elementary degree bound for zeros on a box, followed by the bounded number of points on each fiber. The bound is uniform in the coefficients. Each generator determines \(p\). Summing over \(\tau\) and the admissible \(\lambda\)'s proves the theorem.

## Exact shifts at the central specified phase

For \(c=\pm1,s=0,\tau=0\) one can also identify the norm of \(\lambda\). Here \(a=\pm1\), and the integral norm lies in \(\{0,\pm1,\pm4\}\): the archimedean bound is \(4+o(1)\), and 2 and 3 are both inert in \(F\). Zero is impossible. Indeed rational \(Q=a\) would make \(\operatorname{Norm}_F(Q^2-4p)\) a rational square, but \(Q^2-4p=(S-\bar S)^2\) has norm of squareclass 5, since \(S-\bar S=(\zeta_5-\zeta_5^{-1})u_0\) for a nonzero \(u_0\in F\). If the norm were \(\pm4\), then \(\lambda\equiv0\bmod2\), and the defining equation would give \(Q\equiv1\bmod2\). In \(\mathcal O_K/(2)=\mathbb F_{16}\) conjugation is fourth power and \(S\bar S=1\bmod2\), so \(S\) has order dividing 5. But \(S+S^{-1}=1\) would force order 3. Hence \(\lambda\) is a unit. At the ramified prime over 5, \(J,J'\equiv p-2\equiv-1\), so \(Q\equiv-2\) and \(\operatorname{Norm}(\lambda)=\operatorname{Norm}(Q-a)/p\equiv(-2-a)^2\bmod5\). Thus that norm is \(-1\) for \(a=1\) and \(+1\) for \(a=-1\).
