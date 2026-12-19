# Cubic and quintic cofactor exclusions for shifted factorials

*AI-assisted proof note, unconditional and independent of abc.* Let \(c\ne0\) be fixed, \(N=n!/|c|\), and \(s=\operatorname{sgn}(c)\). For all sufficiently large \(n\), consider a representation
\[
                    N+s=p^r y^k,\qquad p>n\text{ prime},
                    \quad r,k,y\in\mathbb Z_{>0}.                    \tag{1}
\]
The following ranges exclude an **actual** representation, without a restriction on how large \(r,k\) can be:
- If \(3\mid k\), \(3\nmid r\), there is no (1) with \(p\le n^\beta\) for any fixed \(1<\beta<\exp(1-\pi/9)=1.917\ldots\).
- If \(5\mid k\), \(5\nmid r\), there is no (1) with \(p\le n^\beta\) for any fixed \(1<\beta<\beta_5=1.0688\ldots\), where \(\beta_5\) solves
  \[
       \frac{15\sqrt5\,\log((1+\sqrt5)/2)}{2\pi^2}\,\rho(2\beta_5)=\frac15 .
  \]
  Here \(\rho\) is the Dickman function. In particular \(\beta=1.068\) is admissible.

Both assertions apply at \(r=2\), eliminating exact cube or fifth-power cofactors, not arbitrary cofactors of square owners. If one starts with an *unnormalized* cofactor \((n!+c)/p^r=y^k\), its valuations at the fixed primes dividing \(c\) are exactly those of \(|c|\) for large \(n\). Thus \(|c|\) must be a \(k\)-th power, and division by it reduces to (1).

## The common local restriction

Let \(\ell=3\) or \(5\) divide \(k\) but not \(r\). Modulo every rational prime \(q\le n\), \(N\) vanishes for large \(n\), so \(p\) is an \(\ell\)-th power in \(\mathbb F_q^\times\): \(p^r y^k\equiv s\), both the shift sign and \(y^k\) are \(\ell\)-th powers, and the exponent \(r\) is invertible on the quotient by \(\ell\)-th powers. The same reasoning modulo \(\ell^2\) gives \(p^{\ell-1}\equiv1\bmod\ell^2\). It follows that \(p\) is an \(\ell\)-th power in \(\mathbb Q_\ell^\times\), by the decomposition of its unit group into the \((\ell-1)\)-st roots of unity and principal units.

Put \(K=\mathbb Q(\zeta_\ell)\). Let \(\alpha\in\mathcal O_K\) have all prime ideal factors of \((\alpha)\) of norm at most \(n\), and assume \(\alpha\) is a unit at the primes over \(p\). At a place over any \(q\le n\) other than \(\ell\), the local field has \(p\) as an \(\ell\)-th power by Hensel's lemma. The same holds over \(\ell\) by the preceding unit test. At all other finite places outside \(p\), the two arguments \(p,\alpha\) are units, and the tame Hilbert symbol is trivial. All infinite places of \(K\) are complex. The [Hilbert product formula and tame computation](https://www.jmilne.org/math/CourseNotes/CFT310.pdf#page=218) therefore give
\[
                  \prod_{\mathfrak P\mid p}\chi_{\mathfrak P}(\alpha)=1,       \tag{2}
\]
where \(\chi_{\mathfrak P}\) is the \(\ell\)-th power residue character of the residue field, valued in the common group \(\mu_\ell(K)\). Indeed the rational prime \(p\ne\ell\) is a uniformizer at each \(\mathfrak P\), and the local symbol there is \(\chi_{\mathfrak P}(\alpha)\) or its inverse depending on the common convention, which does not affect (2).

We count short, primitive elements modulo units of the maximal real subfield \(F\) of \(K\), so that their distinct \(F\)-projective lines remain distinct at the primes of \(F\) over \(p\). In the cubic case take \(F=\mathbb Q\). The ring of integers is free of rank two over \(\mathcal O_F\) with basis \(1,\zeta_\ell\) in both cases. Call the element \(a+b\zeta_\ell\) primitive if \((a,b)=\mathcal O_F\). The fields in question are principal: for the two cyclotomic fields and for \(\mathbb Q(\sqrt5)\), the Minkowski bound is \(<2\) (discriminants \(-3,125,5\), respectively). This also makes division by a prime ideal generator available in the counts below.

## Cubic case

The Eisenstein lattice has covolume \(\sqrt3/2\) in \(\mathbb C\). Primitive elements of norm \(\le T\), modulo sign, number
\[
       \frac{2\sqrt3}{\pi}T+O(\sqrt T\log(2T)).                       \tag{3}
\]
Indeed the disc has area \(\pi T\), the primitive density is \(1/\zeta(2)\) by Möbius inversion on the two integer coefficients, and we divide by two for sign. If two primitive pairs reduce to the same \(\mathbb F_p\)-projective line, their determinant is divisible by \(p\). Its absolute value is at most \(T/\sin(2\pi/3)\), so for \(T<(\sqrt3/2)p\) it vanishes. The original primitive pairs must then already agree modulo sign.

When \(p\equiv2\bmod3\), \(p\) is inert and \(\mathbb F_p^\times\) consists of cubes in \(\mathbb F_{p^2}^\times\); (2) allows only \((p+1)/3\) projective lines. When \(p\equiv1\bmod3\), the conjugate pair of primes gives two conjugate residue characters. On the ratio of the two nonzero residue coordinates their product is the ordinary cubic character of this ratio, allowing only \((p-1)/3\) lines. All our short elements are units at the primes over \(p\), since \(T<p\).

For a prime ideal of norm \(q>n\), divide a multiple of its generator by that generator. If the multiple was primitive, the quotient is primitive, and its norm is at most \(T/q\). Thus (3) bounds the number to discard by the sum of its bounds at \(T/q\). The [prime ideal Mertens estimate](https://www.cambridge.org/core/journals/bulletin-of-the-australian-mathematical-society/article/explicit-mertens-theorems-for-number-fields/969F21CD6A8BA66944D9CF1A99A8AC80) gives
\[
  \sum_{n<q\le T,\ q=N\mathfrak q}\frac1q\le \log\beta+o(1)
  \qquad (p\le n^\beta).
\]
The summed error in (3) is \(O(T/\log n)\), by grouping ideal norms into \((T/2^{j+1},T/2^j]\) and using \(O((T/2^j)/\log n)\) primes in each nonempty group above \(n\). There remain at least \((2\sqrt3/\pi)T(1-\log\beta-o(1))\) allowed lines. Taking \(T=(\sqrt3/2-\delta)p\) with a small fixed \(\delta>0\) gives more than \((p+1)/3\) for the stated \(\beta\), a contradiction.

## Quintic geometry and finite-field count

Here \(F=\mathbb Q(\sqrt5)\), with \(\phi=(1+\sqrt5)/2\) its fundamental unit, and \(K=\mathbb Q(\zeta_5)\). Write the two complex embeddings, one per conjugate pair, as \(\sigma_1(\zeta_5)=e^{2\pi i/5}\), \(\sigma_2(\zeta_5)=e^{4\pi i/5}\). Choose one representative up to sign of an \(F\)-unit orbit by imposing the half-open strip
\[
 -\log\phi \ \le\ \log\big(|\sigma_1(\alpha)|/|\sigma_2(\alpha)|\big)
                      \ <\ \log\phi .
\]
Multiplication by \(\phi\) translates the log ratio by \(2\log\phi\). The region in this strip of norm \(\le T\) has four-dimensional volume \(2\pi^2 T\log\phi\): in polar coordinates use \(x=|\sigma_1\alpha|^2\), \(y=|\sigma_2\alpha|^2\), with volume element \(\pi^2 dx\,dy\), and replace \(x,y\) by \(xy,\frac12\log(x/y)\), a unit Jacobian in absolute value. The Minkowski lattice covolume is \(\sqrt{125}/4\). Lattice-point counting for the bounded region dilated by \(T^{1/4}\), followed by Möbius inversion over ideals of \(F\), gives
\[
       C_K T+O(T^{3/4}),\qquad
       C_K=\frac{4\pi^2\log\phi}{\sqrt{125}\,\zeta_F(2)}                 \tag{4}
\]
primitive orbits. In more detail, divisibility of both coefficients by a principal ideal \((\gamma)\) of \(F\) reduces the norm bound by \(|N_F\gamma|^2\); dividing and moving back to the chosen strip is an exact orbit bijection. Thus the volume terms sum with density \(1/\zeta_F(2)\), and the error terms sum using \(\sum_{\mathfrak a}(N\mathfrak a)^{-3/2}<\infty\). The same sum bounds the truncation of the volume series beyond \(N\mathfrak a>\sqrt T\).

For two such elements \(\alpha=a+b\zeta_5,\ \alpha'=a'+b'\zeta_5\), put \(D=ab'-a'b\in\mathcal O_F\). If their reductions give the same line at each prime of \(F\) above \(p\), then \(D\in p\mathcal O_F\). The two embedding-wise area bounds give
\[
 \big|N_{F/\mathbb Q}D\big|
 \le\frac{\sqrt{N_{K/\mathbb Q}\alpha\,N_{K/\mathbb Q}\alpha'}}
           {\sin(2\pi/5)\sin(4\pi/5)}
 \le \frac{4T}{\sqrt5}.
\]
Thus \(T<(\sqrt5/4)p^2\) implies \(D=0\); primitivity then makes them equivalent under \(F\)-units. This proves the required injectivity. Discard any element divisible at a prime ideal above \(p\); dividing by that ideal's generator and recentering in the strip shows the loss is \(O(T/p)\).

The allowed line counts from (2) are:
- If \(p\equiv2,3\bmod5\), then \(p\) is inert in \(K\) and the base residue field is \(\mathbb F_{p^2}\). Its units are fifth powers in \(\mathbb F_{p^4}\), and the character on the cyclic quotient is nontrivial. There are \((p^2+1)/5\) allowed lines.
- If \(p\equiv-1\bmod5\), there are two base primes in \(F\), each with residue extension \(\mathbb F_{p^2}/\mathbb F_p\). Each quotient character is balanced on its \(p+1\) lines, so the product condition allows \((p+1)^2/5\) pairs of lines.
- If \(p\equiv1\bmod5\), each of the two base primes splits into conjugate primes in \(K\). At one base prime the pair of nonzero coordinates gives a ratio in \(\mathbb F_p^\times\). The two residue characters identify \(\zeta_5\) by inverse roots, so their product is the fifth-power character of the ratio. The two independent ratio choices allow \((p-1)^2/5\) pairs.

In all cases the upper bound is \((1/5+o(1))p^2\).

## Quintic smooth count

Take \(T=(\sqrt5/4-\delta)p^2\) for small fixed \(\delta>0\), and assume \(p\le n^\beta\) in the stated quintic range. Put \(u=\log T/\log n\), so \(u\le 2\beta+o(1)<3\). Discard ideals of norm \(>n\) in (4) by inclusion–exclusion through two large prime ideals; no element of norm \(\le T<n^3\) has three distinct such factors. A single large ideal of norm \(q\) costs at most the primitive count at \(T/q\), as in the cubic case.

For the pair term, restrict to distinct degree-one prime ideals \(P_1,P_2\) lying over **different rational primes**, both of norm \(>n\). Dividing by their generators preserves primitivity in both directions for the pair count at \(T/(N P_1 N P_2)\). To see the converse, degree-one primes here lie over split base primes and have one conjugate above each such base prime. Multiplication could only introduce a common factor of the two \(F\)-coefficients if the quotient had the complementary prime ideal as a divisor. But its norm is at most \(T/n^2<n\), too small. The omitted higher-degree prime ideals give total reciprocal weight \(o(1)\) at norms \(>n\); pairs over one rational prime likewise contribute \(o(1)\), by the convergent sum of squared reciprocals.

The single-ideal main term uses \(\log u+o(1)\) when \(u\ge1\). For pairs, fixed-field Mertens and partial summation give the ordered reciprocal sum
\[
     \int_{\substack{v,w\ge1\\v+w\le u}}\frac{dv\,dw}{vw}+o(1).
\]
One can see this by partitioning the log-norm ratios into a fine fixed mesh and then refining the mesh; Mertens gives the one-variable measure \(dv/v\), and the triangular boundary has measure zero. The single and pair lattice errors sum to \(O(T/\log n)\): the dyadic single count above still works with exponent \(3/4\), and the number of prime-ideal pairs of product at most \(Y\le T\) is \(O(Y/\log n)\) using the bound \(O((Y/q)/\log n)\) for the second ideal and the bounded reciprocal sum for the first. Thus inclusion–exclusion leaves at least
\[
     C_K T\left(1-\log u+\tfrac12\int_{\substack{v,w\ge1\\v+w\le u}}
                          \frac{dv\,dw}{vw}-o(1)\right)
       =C_K T(\rho(u)-o(1)).
\]
The displayed equality for \(1\le u<3\) follows from the delay equation for \(\rho\); the pair integral is empty for \(u<2\). The lost \(O(T/p)\) local nonunits are negligible.

Finally \(\zeta_F(2)=\zeta(2)L(2,\chi_5)=2\pi^4/(75\sqrt5)\), for example by the Fourier series of the second Bernoulli polynomial and the quadratic Gauss sum. Thus \(C_K(\sqrt5/4)=15\sqrt5\log\phi/(2\pi^2)\). For any fixed \(\beta<\beta_5\), take \(\delta\) small: the lower bound then exceeds \(p^2/5\) by a fixed positive fraction of \(p^2\), contradicting the finite-field upper bound. To check the concrete exponent \(1.068\) without relying on the rounded root, use
\[
 \rho(u)=1-\log u+\int_2^u\frac{\log(v-1)}v\,dv
     \ \ge\ 1-\log u+\frac{(u-2)^2}{2u(u-1)},\qquad 2\le u<3.
\]
At \(u=2.136\) this lower bound times \(C_K\sqrt5/4\) is greater than \(0.2002\).

## Analytic enlargement using an existing box estimate

There is an unconditional stronger range, uniform in the splitting type of \(p\). For any fixed odd prime \(\ell\) define \(u_\ell>1\) by \(\rho(u_\ell)=1/\ell\), and put \(d=\ell-1\). For every fixed \(1<\beta<4u_\ell/d\), (1) is impossible for all sufficiently large \(n\) if \(n<p\le n^\beta,\ \ell\mid k,\ \ell\nmid r\). In particular this enlarges the allowed \(\beta\)'s in the geometric arguments above:
\[
\begin{array}{c|rrrr}
 \ell & 3&5&7&11\\ \hline
 4u_\ell/(\ell-1) &3.89546\ldots&2.25710\ldots&1.63285\ldots&1.07659\ldots .
\end{array}
\]
The geometric arguments remain elementary frictions on the lattice count without the analytic box estimate; the argument here instead uses the multiplicative-energy bound of [Chu, Theorem 1.8](https://arxiv.org/abs/2501.12325).

The local restriction (2) applies unchanged in \(K=\mathbb Q(\zeta_\ell)\). Write \(\Psi(\alpha)=\prod_{\mathfrak P\mid p}\chi_{\mathfrak P}(\alpha)\) for elements that are units at all these primes, and extend it by zero elsewhere. In the coordinates given by a fixed integral basis of \(\mathcal O_K\), the reduction at \(p\) is the full-rank linear map onto the CRT product of residue fields. Each residue character has exact order \(\ell\), and all its nonzero powers remain nonprincipal. For every fixed small \(\xi>0\), in boxes of equal side length \(H\asymp p^{1/4+\xi}\), each nonzero power of \(\Psi\) has sum \(o(H^d)\), uniformly in translation. We spell out the specialization of the amplification in [Chu, §3.3 and Remark 3.5](https://arxiv.org/pdf/2501.12325#page=21), rather than requiring that all component characters be induced from the same prime-field character.

Write the CRT coordinate maps as \(\lambda_i\) with residue degrees \(d_i\), \(\sum_i d_i=d\), and the component characters as \(\psi_i\). Fix a sufficiently large integer \(r_0\) and set
\[
 T_0\asymp p^{d/(2r_0)},\qquad
 K_0\asymp p^{1/4+\xi/2-d/(2r_0)}.
\]
Average translations \(x\mapsto x+t y\) over \(1\le t\le T_0\) and \(y\in[1,K_0]^d\). The relative boundary cost is \(O(T_0K_0/H)=o(1)\); removing \(y\) whose any component \(\lambda_i(y)\) is zero costs \(O(1/K_0)\). Likewise remove zero components of the original \(x\)'s at relative cost \(O(1/H)\). For the remaining \(y\), divide each \(\lambda_i(x)\) by \(\lambda_i(y)\), and let \(\nu(z)\) count pairs \((x,y)\) giving the resulting tuple \(z\). Then \(\sum_z\nu(z)\le O((HK_0)^d)\); Cauchy–Schwarz on the multiplicative energies and Chu's Theorem 1.8 give \(\sum_z \nu(z)^2\ll (HK_0)^d p^\epsilon\). The complete \(2r_0\)-th moment in \(z\) of \(\sum_{t\le T_0}\prod_i\psi_i(z_i+t)\) is
\[
 \ll T_0^{2r_0}p^{d/2}+T_0^{r_0}p^d.
\]
Indeed a tuple of the \(2r_0\) shifts having a singleton gives a nonpower polynomial in *every* residue field, so the Weil bound gives the product \(O(p^{d/2})\). Tuples without a singleton have at most \(r_0\) distinct shifts, and are bounded trivially. Hölder, followed by division by \(T_0K_0^d\), now gives the relative main term \(\ll (HK_0)^{-d/(2r_0)}p^{d/(4r_0)+\epsilon}\). This is \(o(1)\) when \(r_0\) is sufficiently large and the exponent slack small. The argument applies to each nonzero power. Elements with any zero residue component have density \(O(1/H)\) in a box. Therefore the fraction with \(\Psi=1\) tends to \(1/\ell\).

For the factorial application take \(T=p^{d(1/4+\xi)}\). Choose a bounded fundamental region for the logarithmic embedding ratios under the full unit group, giving a bounded Minkowski-coordinate region dilated by \(T^{1/d}\) for norm at most \(T\). Its boundary has measure zero. Approximate it in integral-basis coordinates by cubes of any small fixed relative side length; the box estimate and then refinement of the cubes give fraction \(1/\ell+o(1)\) with \(\Psi=1\) in this region. No primitivity is used. There are a fixed number of torsion-unit representatives per ideal. In any ideal class the number of ideals of norm at most \(Y\) is \(C_K'Y+O_K(Y^{1-1/d})\), with the same main constant in every class: represent by elements in a fixed ideal in the inverse class, using the same unit region, and its covolume and the norm scaling cancel. This lets inclusion–exclusion count the smooth *principal* ideals. For any product of the large prime ideals, the quotient is in a specified ideal class and has the same main constant. Since there are only a bounded number of large primes in an ideal of norm \(\le T\), the same Mertens integral as above gives smooth fraction
\[
 \rho(\log T/\log n)+o(1),\qquad
 \rho(u)=\sum_{j\ge0}\frac{(-1)^j}{j!}
            \int_{\substack{v_1,\ldots,v_j\ge1\\ \sum v_i\le u}}
                  \frac{dv_1\cdots dv_j}{v_1\cdots v_j}.
\]
The expression is the standard finite inclusion–exclusion form of the Dickman function (it obeys its delay equation). The sum of lattice errors is \(O_K(T/\log n+T^{1-1/d})\): for each positive \(j\), the number of prime-ideal tuples of product \(\le Y\le T\) is \(O_{K,j}(Y/\log n)\), by bounding the final prime and using the bounded reciprocal sum for the others, and one sums over dyadic products. Repeated primes have negligible reciprocal weight. If \(T<n\), all ideals counted are smooth.

Every one of these smooth generators has \(\Psi=1\) by (2), regardless of its unit representative. But when \(\beta<4u_\ell/d\), choose \(\xi>0\) small enough that \(d(1/4+\xi)\beta<u_\ell\). The smooth fraction is then bounded strictly above \(1/\ell\), contradicting the box count. Throughout, the argument tests the particular local restrictions of (1); it places no condition on a cofactor that is not an exact multiple-of-\(\ell\) power.


### A small composite kernel with a dominant prime

The argument also constrains the cases where the \(\ell\)-power-free part has more than one prime. Write
\[
 N+s=D y^\ell,\qquad
 D=\prod_{p\mid D}p^{e_p},\quad 1\le e_p<\ell,\qquad
 M=\operatorname{rad}(D)>1.
\]
All its primes exceed \(n\). Fix \(\delta>0\) and \(1<\beta<4u_\ell/(\ell-1)\). There is no such representation with both \(M\le n^\beta\) and a prime \(p_*\mid M\) satisfying \(p_*\ge M^{1/2+\delta}\), for all sufficiently large \(n\).

Indeed \(D\) is an \(\ell\)-th power locally at rational primes \(q\le n\), including \(q=\ell\) by the modulo-\(\ell^2\) unit test. In the Hilbert-symbol argument use \(D\) in place of \(p\). Its local valuation \(e_p\not\equiv0\bmod\ell\) at each prime of \(K\) over \(p\mid M\) gives the \(e_p\)-th power of the same residue character. Hence all the \(n\)-smooth ideals in the count still give value one for the global product of these characters.

In the box argument replace \(p\) by \(M\) and choose \(H\asymp M^{1/4+\xi}\) with \(0<\xi<\delta/2\) sufficiently small that \(\beta(1/4+\xi)<1\) and \(d\beta(1/4+\xi)<u_\ell\). The energy of the full residue tuple is at most the energy obtained by retaining only its coordinates over \(p_*\). The latter is exactly the full-rank prime case of Chu's energy bound, available for both boxes because \(H\le\sqrt{p_*}\). The complete character moment factors over the residue fields of all primes dividing \(M\), whose sizes multiply to \(M^d\). Choose the fixed moment order large enough that \(T_0\asymp M^{d/(2r_0)}<n\); then a singleton among the shift parameters remains a singleton modulo every \(p\mid M\). Thus the moment and the resulting saving hold with \(M\) in place of \(p\). There are only boundedly many components since every \(p\mid M\) exceeds \(n\), and both box lengths are \(o(n)\), so the total loss from zero components is still negligible. The same unit-strip count now gives a smooth proportion above \(1/\ell\), contradicting the box estimate. This condition includes the single-prime case and certain uneven multi-prime kernels; it does not address a general cofactor.
