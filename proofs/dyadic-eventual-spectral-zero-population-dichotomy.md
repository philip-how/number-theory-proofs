# A fixed-height zero-population dichotomy forced by any eventually-squarefree dyadic shift

Continuation of the independently checked fixed-height nonabelian spectral obstruction. It uses the **same** named determinant input (Ogarko, arXiv:2612.36233v2, Proposition 7.1) and standard finite Chebotarev/Kummer, explicit formula, prime-ideal zero counts and Brun–Titchmarsh estimates. It does **not** use the October 4 uniform zero-free preprint or any generalized RH assumption. This is an unconditional necessary implication about a hypothetical eventually-good shift, not the distinct fixed-shift squarefree-infinitude question of Erdős #1102.

Let \(r(p)=(p-1)/\operatorname{ord}_p(2)\). For odd prime \(\ell\), let \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(F_\ell=\mathbb Q(\zeta_\ell)\), and \(L_\ell(s)=\zeta_{\mathbb Q(2^{1/\ell})}(s)/\zeta_\mathbb Q(s)\). The latter is the entire nonabelian monomial Hecke/Artin factor with \(\zeta_{K_\ell}=\zeta_{F_\ell} L_\ell^{\ell-1}\), as proved in the companion. All exceptional zeros below are zeros of this nonabelian factor, not mere zeros of common rational or cyclotomic factors.

Write \(\theta=.501,\alpha=.4989,\kappa=.0004\), and \(T=120\). For a number \(0<d<1-\theta\), define
\[
A_d=\{\ell\text{ odd prime}: L_\ell(\beta+i\gamma)=0
\text{ for some nontrivial zero }\beta>1-d,\ |\gamma|\le120\}
\]
and let \(M_{\ell,d}\) be the number, counted with multiplicity, of nontrivial zeros of \(L_\ell\) with
\[
.501<\beta\le1-d,\quad |\gamma|\le120.
\]
For a set of prime indices \(E\), write its lower logarithmic prime density as \(\liminf_{y\to\infty}(\log\log y)^{-1}\sum_{\ell\le y,\ \ell\in E}1/\ell\).

## 1. The dichotomy

If there is any positive integer \(c\) for which \(2^n+c\) is squarefree for all sufficiently large \(n\), then each row of the following table gives a necessary alternative:

| \(d\) | severe zeros (real part strictly greater than) | moderate zeros counted in \(M_{\ell,d}\) | moderate-population threshold |
|---:|---:|---:|---:|
| \(1/4\) | .75 | \((.501,.75]\) | \(M_{\ell,d}\ge\ell^{.48}\) |
| \(2/5\) | .60 | \((.501,.60]\) | \(M_{\ell,d}\ge\ell^{.78}\) |
| \(49/100\) | .51 | \((.501,.51]\) | \(M_{\ell,d}\ge\ell^{.97}\) |

For each row, **either** \(\sum_{\ell\in A_d}1/\ell=\infty\), **or** the set of prime indices satisfying the moderate-population threshold has lower logarithmic prime density at least \(10^{-5}/\log3\).

Thus, for example, a hypothetical eventual-good shift requires either a harmonically divergent set of fields with a nonabelian zero strictly to the right of .75 at height at most 120, or a positive logarithmic proportion of prime-radical fields having at least \(\ell^{.48}\) nonabelian zeros with real part in \((.501,.75]\), at that fixed height. The threshold-.51 row permits a correspondingly larger zero population in a narrower strip. The result does not assert distinct zero locations across fields; multiplicities within each Artin factor are counted. In the second alternative it is a population per individual field, not just the number of fields with any off-critical zero.

A useful conditional contrapositive: if for any row \(A_d\) has convergent reciprocal sum and the indicated moderate-population set has zero lower logarithmic density, then no positive shift is eventually squarefree. This allows many off-critical zeros at fixed height, and is weaker than requiring fixed-height GRH for all but a harmonically sparse family.

## 2. The ordinary finite-compatible input retained from the companion

Fix an odd hypothetical good \(c>1\). (Even shifts reduce to the odd case or have the elementary factor 4; \(c=1\) has recurrent divisor 9.) The earlier local Ogarko/profile and finite Kummer test argument, using \(\alpha=.4989\), gives the following: for every sufficiently large fixed cutoff \(Z\), choose a finite depth \(H\) so that for all sufficiently large \(X\), more than \(0.003 X/\log X\) ordinary primes \(p\in(X,11X)\) satisfy all compatibility comparisons for \(-c\) through \(Z\), at their full relevant depths, and have every prime factor of \(r(p)\) below \(p^\alpha\). For clarity, the finite-compatible Chebotarev density can be taken \(>0.53487\), due to the exact rational product lower bound in §2 of the spectral proof, and subtraction of the ordinary determinant profile followed by the \(4\log(1/(2\alpha))\) weighted interval-Brun--Titchmarsh removal leaves the displayed strict count. It is a finite-test count, not a claimed lower density for actual activity.

None of these ordinary primes can be truly active, because one active ordinary prime gives a recurrent square divisor of \(2^n+c\). Therefore each has some index prime
\[
Z<\ell<p^\alpha\le (11X)^\alpha,
\qquad p\text{ splits completely in }K_\ell .
\]
This is an actual property of those primes.

## 3. Uniform splitting estimate with the moderate-zero mass retained

Use the variable Gaussian of the fixed-height spectral proof:
\[
\phi_\ell(t)=C_\ell \exp(-(\log t)^2/(4\kappa\log\ell)),
\quad C_\ell=\exp((\log11)^2/(4\kappa\log\ell)).
\]
It is at least 1 on \([1,11]\), and
\[
\widehat\phi_\ell(s)=C_\ell\sqrt{4\pi\kappa\log\ell}\,\ell^{\kappa s^2},
\qquad
|\widehat\phi_\ell(\beta+i\gamma)|
\ll_\kappa\sqrt{\log\ell}\,\ell^{\kappa(\beta^2-\gamma^2)}.
\]
The constants \(C_\ell\) are uniformly bounded at fixed \(\kappa\), since \(\ell\ge3\).

We recall the exact weighted inequality needed. The smooth explicit formula for \(K_\ell\), with that for \(F_\ell\) subtracted, gives
\[
S_{K_\ell,\ell}(X)
=S_{F_\ell,\ell}(X)-(\ell-1)\sum_{\rho:\,L_\ell(\rho)=0}
 X^\rho\widehat\phi_\ell(\rho)
+O_\kappa((\log|\Delta_{K_\ell}|+[K_\ell:\mathbb Q])
\sqrt{\log\ell}(1+X^{-1/2}\ell^{\kappa/4})).
\]
Here \(S\) denotes the positive smoothed prime-ideal-power sum of the field. The main poles cancel exactly by the factorization. The error also includes the cyclotomic field's corresponding smaller discriminant/degree terms. The contour proof in the companion shifts to \(\Re(s)=-1/2\) (horizontal edges Gaussian-decaying), and the standard unit-interval zero count ensures absolute convergence. Every split \(p\in(X,11X)\) contributes at least \([K_\ell:\mathbb Q]\log p\) to \(S_{K_\ell,\ell}\). Divide by the degree \(\ell(\ell-1)\); the zero coefficients are thereby normalized by \(1/\ell\).

Uniformly for \(\ell\le(11X)^\alpha\), the unconditional cyclotomic arithmetic estimate, using dyadic Gaussian sums and Brun--Titchmarsh, is
\[
\frac{S_{F_\ell,\ell}(X)}{\ell(\ell-1)}
\ll_\kappa X\ell^{\kappa-2}(1+\log\ell)^{3/2}
+\sqrt X\log(2X)\ell^{\kappa/4-1}(1+\log\ell)^{3/2}.
\]
This holds without a zero-free assumption on any cyclotomic factor. The weighted multiplicities \((\ell-1)\) of every \(L_\ell\)-zero are bounded by those of \(\zeta_{K_\ell}\); the root discriminant is \(O(\log\ell)\) on the logarithmic scale. Hence the low zeros \(\beta\le\theta\) (at any height) contribute in absolute value, after normalizing,
\[
O_\kappa(X^\theta\ell^{\kappa\theta^2}(1+\log\ell)^{3/2}),
\]
and the high zeros \(|\gamma|>T\), using only \(\beta\le1\), contribute
\[
O_\kappa(X\ell^{\kappa(1-T^2/2)}(1+\log\ell)^{3/2}).
\]
The corresponding normalized contour/zero-at-zero error is \(O_\kappa((1+\log\ell)^{3/2}(1+X^{-1/2}\ell^{\kappa/4}))\). The exponents from the fixed-height proof remain:
\[
\theta+\alpha(1+\kappa\theta^2)=.99995008975956<1,\qquad
\kappa(1-T^2/2)=-2.8796<-1.
\]
Thus the sum of all these terms over \(Z<\ell\le(11X)^\alpha\) is \(O_\kappa(Xb(Z))+o(X)\) with \(b(Z)\to0\).

Now assume the severe-field reciprocal sum \(\sum_{\ell\in A_d}1/\ell\) converges. Those fields can be removed by ordinary Brun--Titchmarsh: an index-dividing prime satisfies \(p\equiv1\bmod\ell\) and
\[
\#\{X<p<11X:p\equiv1\bmod\ell\}
\le100 X/(\ell\log X)\qquad(\ell\le(11X)^\alpha)
\]
for all large \(X\). Choose fixed \(Z\) so their union removes fewer than \(0.0005X/\log X\) primes. For \(\ell\notin A_d\), any zero not already controlled as low or high satisfies \(\theta<\beta\le1-d,\ |\gamma|\le T\). Its contribution is bounded by
\[
\frac{1}{\ell}|X^\rho\widehat\phi_\ell(\rho)|
\ll_\kappa \frac{X^{1-d+\alpha\kappa}\sqrt{\log X}}{\ell}
\]
for \(\ell\le(11X)^\alpha\), using only \(\beta\le1-d\) and \(\ell^{\kappa\beta^2}\le(11X)^{\alpha\kappa}\). Keep the number of such moderate zeros explicitly instead of labeling every field with one such zero as exceptional.

## 4. Light versus heavy fields and logarithmic density

For the three rows choose \((d,\tau,\sigma,\gamma_0)\) respectively as
\[
(.25,.24,.239,.48),\quad
(.4,.39,.389,.78),\quad
(.49,.485,.484,.97).
\]
In each row the exact strict inequalities are
\[
\tau<d-\alpha\kappa,\quad \sigma<\tau,\quad \alpha\gamma_0<\tau,\quad 3\sigma>\alpha.
\]
For instance the first moderate exponent after summation will be \(1-d+\alpha\kappa+\tau=.99019956<1\); the third is .99519956. The second is again .99019956.

For each large \(X\), call a nonsevere field *light* if \(M_{\ell,d}<X^\tau\), and *heavy* otherwise. Summing the moderate-zero contributions over light fields \(\ell\le(11X)^\alpha\) gives, by Mertens,
\[
O_\kappa(X^{1-d+\alpha\kappa+\tau}\sqrt{\log X}\log\log X)=o(X).
\]
All the previously controlled low/high/cyclotomic terms across fields with index \(>Z\) sum to \(O_\kappa(Xb(Z))+o(X)\). Choose \(Z\) still larger if necessary (before choosing \(H\)) to make the light-field split-prime union count \(<0.0005X/\log X\) for all sufficiently large \(X\). This follows by dividing the positive weighted split-prime bounds by \(\log X\). Thus removing both severe and light fields from the actual ordinary-compatible count in §2 leaves more than \(0.002X/\log X\) distinct ordinary primes, each of which must split in some heavy nonsevere \(K_\ell\) with \(Z<\ell<(11X)^\alpha\). Brun--Titchmarsh and the union bound imply
\[
\sum_{\substack{Z<\ell<(11X)^\alpha\\
      \ell\notin A_d,\ M_{\ell,d}\ge X^\tau}}\frac1\ell
>10^{-5}.
\]

The standard unit-height Dedekind zero count at the fixed height \(T\), and the \(\ell-1\) multiplicity of each \(L_\ell\) zero in \(\zeta_{K_\ell}\), give
\[
M_{\ell,d}\ll_T\frac{\log|\Delta_{K_\ell}|+[K_\ell:\mathbb Q]}{\ell-1}
\ll_T\ell\log(2\ell).
\]
Hence each heavy index \(\ell\) in the last sum exceeds \(X^\sigma\) for sufficiently large \(X\), since \(\sigma<\tau\). It also satisfies \(M_{\ell,d}\ge X^\tau>\ell^{\gamma_0}\) for sufficiently large \(X\), since \(\ell\le(11X)^\alpha\) and \(\alpha\gamma_0<\tau\). Therefore
\[
\sum_{\substack{X^\sigma<\ell<(11X)^\alpha\\
                 M_{\ell,d}\ge\ell^{\gamma_0}}}1/\ell>10^{-5}
\]
for every sufficiently large \(X\).

Set \(X_j=\exp(3^j)\). The bands \((X_j^\sigma,(11X_j)^\alpha)\) are disjoint for all large \(j\) because \(3\sigma>\alpha\). Their upper endpoints \(U_j\) satisfy \(\log\log U_j=j\log3+O(1)\). Between \(U_j\) and \(U_{j+1}\), the accumulated reciprocal mass of the moderate-population indices is at least \((j-j_0)10^{-5}\) and the normalizing \(\log\log y\) is at most \((j+1)\log3+O(1)\). This proves the positive lower logarithmic densities in §1.

The same proof yields a continuous parameter version: choose \(\kappa>0\) so \(\theta+\alpha(1+\kappa\theta^2)<1\) and \(\kappa\alpha<d\), then a fixed \(T\) with \(\kappa(1-T^2/2)<-1\), and any \(0<\sigma<\tau<d-\alpha\kappa\), \(0<\gamma_0<\tau/\alpha\). Under convergence of the corresponding severe-field reciprocal sum, the set with \(M_{\ell,d}\ge\ell^{\gamma_0}\) has positive lower logarithmic density, by using disjoint exponent bands of ratio \(q>\alpha/\sigma\). The explicit table avoids arbitrary small-gap choices and keeps the fixed height 120.

This is a necessary spectral-population alternative, not a claim that either part is actually false. It strengthens the earlier exceptional-set reciprocal divergence: the moderate alternative requires polynomially many zeros in a positive logarithmic proportion of *individual* nonabelian fields, rather than a single off-critical zero in each of an exceptional family.
