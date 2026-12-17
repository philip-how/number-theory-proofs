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

## Point-count improvement from the curve at infinity

The bounds above sharpen to
\[
 O_{c,s,\varepsilon}\left(
 X^{1/4+\varepsilon}(1+T)^{3+\varepsilon}+X^{3/8+\varepsilon}
 \right),
\]
or with exponent \(2+\varepsilon\) on \(1+T\) for rational-integer numerators. For the single phase \(\tau=0\), the second summand is absent. The gain comes from the degree and irreducibility of the two-equation surface, not from a density assumption on the phase.

First suppose \(\lambda\ne0\). The two highest homogeneous forms, in a consistent numbering, have shapes
\[
 \begin{aligned}
 F_1&=c_1x_2^3x_4+c_2x_3^3x_1-c_3x_1^2x_4^2-c_5x_1x_2x_3x_4,\\
 F_2&=c'_1x_1^3x_2+c'_2x_4^3x_3-c'_3x_3^2x_2^2-c'_5x_1x_2x_3x_4 .
 \end{aligned}
\]
The first three coefficients in each line are nonzero. Their common curve in \(\mathbb P^3\) meets each coordinate hyperplane only in coordinate vertices. For example with \(x_2=0\), the second equation is a nonzero multiple of \(x_4^3x_3\), and substituting either alternative in the first leaves only the vertices. The other cases follow by cyclic conjugation.

At the vertex \(x_1=1\) put \(u=x_2,v=x_3,w=x_4\). The second equation has nonzero linear term in \(u\), and formally solves \(u=w^3v\) times a unit. Substituting in the first equation, the weighted initial polynomial for weights \(2,3\) on \(v,w\) is \(c_2v^3-c_3w^2\). It is irreducible and reduced, so the local curve has a unique reduced formal branch. Its intersection multiplicity with \(u=0\) is 11: the quotient is defined by \(v^3=\text{constant}\cdot w^2\) and \(w^3v=0\); in the binomial cusp parameter the respective orders of \(v,w\) are \(2,3\). The same argument applies at all four vertices by cyclic conjugation. Every projective curve component meets a coordinate hyperplane, and the unique branch at the corresponding vertex has intersection multiplicity 11 with one of the coordinate hyperplanes. Hence each component would have degree at least 11. Bézout gives total degree 16, so the common projective curve is geometrically integral of degree 16.

The homogenized affine complete intersection in \(\mathbb P^4\) has that integral curve as its hyperplane section at infinity. Every surface component meets infinity in a curve of matching degree, and the total degree is 16; thus the surface is also geometrically integral of degree 16. In integral coordinates it is defined over \(\mathbb Q\), since the two equations are the paired \(F\)-embeddings of the identity defining \(\lambda\); equivalently use their sum and their difference divided by \(\sqrt5\).

The surface is not cylindrical over a curve in the sense of [Vermeulen's Theorem 1.2](https://arxiv.org/abs/2311.05433). Indeed a linear projection to a curve would give a fixed one-dimensional kernel, and the surface would consist of the lines in that direction over the transverse curve. Its closure at infinity would then contain the projective line joining the kernel direction to a point at infinity of the transverse curve. This cannot occur in the integral degree-16 curve at infinity. Vermeulen's uniform bound therefore gives \(O_\varepsilon(B^{1+\varepsilon})\) integer points of height \(B=O(X^{1/4})\), and hence the claimed \(O_\varepsilon(X^{1/4+\varepsilon})\) per parameter choice.

If \(\lambda=0\), the archimedean relation bounds \(\tau\) by a constant depending only on \(a\). Also \(\tau\ne0\): otherwise \(Q=a\) is rational, impossible because the nonzero norm of \(Q^2-4p\) has squareclass 5, as in the preceding section. For these bounded nonzero \(\tau\)'s, both \(c_3,c'_3\) vanish but \(c_5,c'_5\ne0\). There are exactly two projective lines common to the top forms, \(x_1=x_4=0\) and \(x_2=x_3=0\). Indeed the sections \(x_1=0\) and \(x_4=0\) respectively consist of the first line together with \(e_4\) or \(e_1\). A noncoordinate common line cannot lie in either hyperplane, and if its intersections with them were distinct, it would be the line through \(e_4,e_1\). Otherwise \(x_4\) is proportional to \(x_1\) on the line; by the other two sections, \(x_3\) is also proportional to \(x_2\). Substitution in \(F_1\) leaves a noncancellable \(x_1^2x_2^2\) term. This excludes all other lines.

Neither of the two lines can be the section at infinity of an affine plane in the surface. For the first line any such plane would have constant \(x_1,x_4\) and free \(x_2,x_3\); the cubic terms in the first equation force both constants to vanish, but then its nonzero lower term \(-c_4 x_2x_3\) remains. For the second use the conjugate equation. Thus every affine surface component has degree at least two, and Pila's bound over the finitely many components is \(O_\varepsilon(X^{3/8+\varepsilon})\). Components not defined over the reals contribute only through intersection with their conjugates, of dimension at most one and bounded degree; the elementary grid bound for such curves is \(O(X^{1/4})\). This handles the bounded exceptional parameter menu and proves the improvement.

For \(\tau=0\) the estimate \(O_{c,\varepsilon}(X^{1/4+\varepsilon})\) also holds jointly for all forward offsets
\[
 0\le s\le \frac{1}{10}\frac{\log X}{\log\log X}.
\]
Indeed \(C_s=\prod_{i=1}^s(i-2/5)\), so \(|a|\le X^{1/2+o(1)}\) and \(\operatorname{den}(a)\le |c|^5 5^{5s}=X^{o(1)}\). With \(\tau=0\), the formula for \(\lambda\) bounds its two embeddings by \(O(1+|a|/\sqrt X)=X^{o(1)}\), in a lattice whose denominator divides \(\operatorname{den}(a)\). Thus there are only \(X^{o(1)}\) possible \(\lambda\)'s across these offsets, counting the offsets separately if needed. None is zero, and all preceding degree and noncylindricity arguments are uniform in the parameters. This still concerns only the specified fixed phase formula at each offset.

If \(a\) is odd integral and \(\tau\in\mathcal O_F\), the exceptional branch \(\lambda=0\) is absent for every \(T\). Indeed it would give \(Q=a+2a\tau\pi\equiv1\bmod2\), which is impossible by the order-5 argument in the preceding section. This applies in particular at the exact \(c=\pm1,\ s=0\) anchor.
