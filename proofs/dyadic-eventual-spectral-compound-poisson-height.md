# Compound-Poisson Mellin smoothing: a height-0.62 nonabelian spectral obstruction

This strengthens the subunit-height Gaussian result of the earlier companion from exceptional height 0.71 to **0.62**, with real threshold .501 unchanged. It also gives a fixed-subunit-height moderate-zero population alternative. The arithmetic input remains the cited Ogarko determinant profile, arXiv:2612.36233v2; the argument otherwise uses the previously established finite Kummer compatibility and standard explicit formula, zero count and Brun--Titchmarsh facts. There is no GRH or October 4 additional zero-free preprint assumption. This is a necessary implication for a hypothetical *eventually-squarefree* fixed dyadic shift, not a resolution of the different fixed-shift squarefree-infinitude question.

Let \(K_\ell=\mathbb Q(\zeta_\ell,2^{1/\ell})\), \(F_\ell=\mathbb Q(\zeta_\ell)\) and \(L_\ell=\zeta_{\mathbb Q(2^{1/\ell})}/\zeta_\mathbb Q\), the entire nonabelian monomial Artin factor identified in the previous proofs, with \(\zeta_{K_\ell}=\zeta_{F_\ell}L_\ell^{\ell-1}\). Define
\[
E_{.62}=\{\ell\text{ odd prime}: L_\ell(\beta+i\gamma)=0
               \text{ for a nontrivial zero }\beta>.501,\ |\gamma|\le .62\}.
\]

**Theorem.** If any \(c\in\mathbb N\) has \(2^n+c\) squarefree for all sufficiently large \(n\), then \(\sum_{\ell\in E_{.62}}1/\ell=\infty\). Conversely convergence of that reciprocal sum implies every fixed odd \(c>1\) has \(>0.001X/\log X\) distinct actual ordinary recurrent square-divisor primes in \((X,11X)\) for all sufficiently large \(X\), hence no positive shift is eventually squarefree. The elementary cases \(c=1\) and even \(c\) are handled as before.

A further necessary alternative, with zeros counted by multiplicity: if such a shift exists, either the set of prime indices with some \(L_\ell\) zero \(\beta>.5011,\ |\gamma|\le.62\) has divergent reciprocal sum, **or** a positive lower logarithmic proportion of prime indices (at least \(10^{-5}/\log2\)) have at least \(\ell^{0.9998}\) nonabelian zeros in the narrow strip
\[
 .501<\beta\le .5011,\qquad |\gamma|\le.62 .
\]
This nearly degree-sized moderate-zero population is a different and stronger structural consequence than saying there is at least one off-critical zero per exceptional field. It does not assert distinct zero locations across fields or any unconditional scarcity of such zeros.

## 1. Local arithmetic input from the companion

Retain \(\alpha=.4989\), \(\theta=.501\). For each fixed odd \(c>1\) and sufficiently large fixed cutoff \(Z\), the earlier finite-Kummer/Ogarko proof supplies a finite-depth Chebotarev-compatible set with more than \(0.003X/\log X\) ordinary surviving primes in \((X,11X)\), for all sufficiently large \(X\), each having every prime factor of \(r(p)\) below \(p^\alpha\). On a hypothetical good shift none can be actually active, so each splits in at least one \(K_\ell\) with \(Z<\ell<(11X)^\alpha\). More generally deleting all such medium index factors converts these primes into actual ordinary active square owners. That arithmetic input is unchanged here.

## 2. Positive smoothing with a compound-Poisson transform

Fix exact parameters
\[
a=5/4,\qquad \lambda=27/10,\qquad
K(z)=\lambda(e^{a z^2}-1).
\]
For each odd prime \(\ell\), let \(h=\log\ell\), let \(N\) be Poisson with mean \(\lambda h\), and let the real random variable \(Y_\ell\), conditional on \(N=j\), be centered Gaussian of variance \(2(a j+1)\). Equivalently it is the sum of \(N\) independent centered Gaussians of variance \(2a\) and one independent centered Gaussian of variance 2. Denote its smooth positive density by \(f_\ell(y)\). Define
\[
\phi_\ell(t)=C\sqrt h\,t^{-\theta} f_\ell(\log t)
\]
for a sufficiently large fixed positive \(C\), independent of \(\ell\). We can ensure \(\phi_\ell(t)\ge1\) on \([1,11]\): for \(h\) large the Poisson variable is in \([\lambda h/2,3\lambda h/2]\) with probability at least \(1/2\) by Chebyshev, and the corresponding Gaussian densities at all \(|y|\le\log11\) are \(\gg h^{-1/2}\). The finitely many remaining \(\ell\) have smooth strictly positive densities, so enlarge \(C\) once. Thus the smoothing remains positive everywhere and is a valid pointwise majorant for split primes.

Its Mellin transform is entire and explicit:
\[
\widehat\phi_\ell(s)
=C\sqrt h\,\mathbb E e^{(s-\theta)Y_\ell}
=C\sqrt h\,e^{(s-\theta)^2}\ell^{K(s-\theta)} .
\]
The Poisson exponential moment identity gives this formula for complex \(s\), and all moments needed for inversion exist. On a fixed vertical strip \(\Re K(x+iy)\le K(x)\) and the fixed factor \(e^{(s-\theta)^2}\) has Gaussian decay in height. Consequently the same explicit-formula contour argument applies.

For \(0\le\beta\le\theta\), \(K(\beta-\theta)=K(\theta-\beta)\). The real function \(K\) on nonnegative reals is convex and \(K(0)=0\), so \(K(s)\le s K(\theta)/\theta\) for \(0\le s\le\theta\). We have \(K(\theta)<.9951\), and \(\alpha K(\theta)/\theta<1\). Therefore uniformly for \(\ell\le(11X)^\alpha\), all large \(X\), all \(\beta\le\theta\),
\[
X^\beta \ell^{\Re K(\beta-\theta+i\gamma)}\le X^\theta.
\]
The real-axis cost of this smoothing at the lower-zero boundary does not use up the medium-index exponent gap.

### Uniform suppression for \(|\gamma|>.62\)

Put \(x=\beta-\theta\), so \(|x|\le\theta\) in the critical strip. Then
\[
\Re K(x+iy)=\lambda(e^{a(x^2-y^2)}\cos(2axy)-1).
\]
For \(.62\le |y|\le .8\), the cosine argument has absolute value at most \(2a\theta\cdot .8=1.002<\pi/2\). For \(|u|\le\pi/2\), \(\cos u\le e^{-u^2/2}\), by integrating \(\tan u\ge u\). It follows that the expression inside the parentheses before subtracting 1 is at most
\[
\exp\big(-a(.62)^2+a\theta^2\max(0,1-2a(.62)^2)\big).
\]
For \(|y|\ge .8\) use only \(\cos\le1\), giving an upper bound \(\exp(a(\theta^2-(.8)^2))\). Direct elementary exponential estimates give respectively
\[
\lambda\left(e^{-a(.62)^2+a\theta^2(1-2a(.62)^2)}-1\right)<-1.009,
\quad
\lambda(e^{a(\theta^2-(.8)^2)}-1)<-1.039.
\]
Thus uniformly for every \(|\gamma|\ge.62\) and \(0\le\beta\le1\),
\[
\Re K(\beta-\theta+i\gamma)<-1.009.
\]
The fixed Gaussian factor remains, so the zero transform has both the summable field-index factor \(\ell^{-1.009}\) and the rapidly decaying height factor \(e^{-\gamma^2}\). This is the central improvement over a single tilted Gaussian.

All remaining numerical inequalities used below have comfortable rational certificates via the elementary Taylor exponential bound: for \(0\le z<1\), the truncation at degree 12 is a lower bound with error at most \(z^{13}/(13!(1-z/14))\); use the reciprocal for negative exponents. For \(\xi=.0001\),
\[
K(\theta)<.9951,\quad K(1-\theta)<.9859,\quad
K(\theta+\xi)<.9956,\quad K(.5-\theta)<.0000034 .
\]
These imply
\[
\alpha(1+K(\theta))<1,\quad
-\xi+\alpha(1+K(\theta+\xi))<1,\quad
.5+\alpha K(\theta)<1,\quad
.5+\alpha K(.5-\theta)<1 .
\]
The actual upper exponents are approximately .99535, .99548, .99645 and .500002.

## 3. Explicit formula after cyclotomic subtraction

For any field \(K_0\), let \(S_{K_0,\ell}(X)\) be its prime-ideal-power smoothed sum with the positive \(\phi_\ell\). Mellin inversion against the zeta log derivative at real part 2 and shift to \(-\xi\) give the usual pole term, nontrivial-zero sum, and error. Uniformity follows exactly as in the earlier proof: functional equation and absolute convergence at \(1+\xi\) give \(O_\xi(\log|\Delta|+n\log(2+|t|))\) log-derivative bound on the fixed left line, the possible zero at 0 has multiplicity \(O(n)\), and the standard unit-height zero count gives absolute convergence and horizontal contour justification. Here \(n=[K_0:\mathbb Q]\).

The zero-at-zero error is controlled by \(\widehat\phi_\ell(0)\ll\sqrt h\ell^{K(\theta)}\), and the vertical line integral by \(X^{-\xi}\sqrt h \ell^{K(\theta+\xi)}\), using Gaussian decay in \(t\). Subtracting the explicit formula for \(F_\ell\) from that for \(K_\ell\) cancels the pole main term and isolates the \(L_\ell\) zero sum with exact factor \(\ell-1\). Divide by \([K_\ell:\mathbb Q]=\ell(\ell-1)\), using log root discriminant \(O(\log\ell)\). The resulting uniform remainder is
\[
O\!\left((1+h)^{3/2}(\ell^{K(\theta)}
+X^{-\xi}\ell^{K(\theta+\xi)})\right).
\]
When summed over \(\ell\le(11X)^\alpha\) this is \(o(X)\), by the strict exponents above (sum even over all integers).

For \(\ell\notin E_{.62}\), the low-height zeros have \(\beta\le\theta\), and their normalized total contribution is \(O(X^\theta(1+h)^{3/2})\) by the low-zero estimate and weighted unit-height zero count. The high-height zeros have normalized cost \(O(X\ell^{-1.009}(1+h)^{3/2})\), by §2. Summed to \((11X)^\alpha\), low terms are \(o(X)\) because \(\theta+\alpha=.9999<1\); summed over \(\ell>Z\), high terms are \(X b_1(Z)\), \(b_1(Z)\to0\). The zero multiplicities used here are those of \(L_\ell\), multiplied by \(\ell-1\) and bounded by the corresponding multiplicities of \(\zeta_{K_\ell}\), so the standard uniform Dedekind zero count applies without any Artin zero-count assumption.

## 4. Bounding the cyclotomic prime-ideal term with the new smoothing

The growing Poisson distribution changes the smoothing, so the unconditional cyclotomic upper estimate must be checked uniformly.

Conditional on \(N=j\), the Gaussian density is \((4\pi s_j)^{-1/2}e^{-y^2/(4s_j)}\), \(s_j=a j+1\ge1\). For fixed real \(v\) and \(s_j\), completing the square gives a uniform weighted dyadic maximum estimate
\[
\sum_{k\in\mathbb Z}(1+|k|)\,2^{vk}
  \max_{k\log2\le y\le(k+1)\log2}
 \left(e^{-\theta y}\frac{e^{-y^2/(4s_j)}}{\sqrt{4\pi s_j}}\right)
 \ll e^{s_j(v-\theta)^2}(1+s_j).
\]
Here \(v=1\) or \(1/2\); to prove it, absorb the bounded factor between \(2^{vk}\) and \(e^{vy}\) on the bin, and complete the square in \(e^{(v-\theta)y-y^2/(4s_j)}\). The shifted Gaussian has center \(2s_j(v-\theta)\) and width \(O(\sqrt{s_j})\); summing its bin maxima with the linear weight is \(O((1+s_j)^{3/2})\). Divide by \(\sqrt{s_j}\), obtaining the stated bound. The maximum of the mixture is at most the mixture of the maxima, so averaging over \(N\), multiplying \(C\sqrt h\), and using the exact Poisson moment and first-moment formula gives
\[
\sum_{k\in\mathbb Z}(1+|k|)2^{vk}
 \max_{2^k\le t\le2^{k+1}}\phi_\ell(t)
 \ll (1+h)^{3/2}\ell^{K(v-\theta)} .
\]
Indeed for fixed \(u=(v-\theta)^2\), \(\mathbb E e^{a uN}=\ell^{\lambda(e^{a u}-1)}=\ell^{K(v-\theta)}\) and \(\mathbb E[N e^{a uN}]=\lambda h e^{a u}\ell^{K(v-\theta)}\). Similarly the global maximum of the tilted smoothing is bounded by \(O(\sqrt h\,\ell^{K(\theta)})\), by completing the square without a sum and averaging.

For the degree-one cyclotomic primes \(p\equiv1\bmod\ell\), handle \(p\le\sqrt X\) by Chebyshev with the global maximum, and the remaining dyadic bands by BT. For each such band's endpoint \(Y\ge\sqrt X\), BT is \(O(Y/(\ell\log X))\) uniformly for \(\ell\le(11X)^\alpha\), since \(1/2-\alpha>0\). Applying the moment with \(v=1\), their weighted log sum before multiplication by \(\ell-1\) is
\[
O\!\left(\sqrt X\sqrt h\,\ell^{K(\theta)}
    +X\ell^{K(1-\theta)-1}(1+h)^{3/2}\right).
\]
The higher rational prime powers \(p^j,j\ge2\), using the bound \(\sum_{p^j\le Y,j\ge2}\log p\ll\sqrt Y\log(2Y)\) and moment \(v=1/2\), contribute at most
\[
O(\sqrt X\log(2X)\ell^{K(1/2-\theta)}(1+h)^{3/2})
\]
before the same cyclotomic multiplicity. The ramified prime \(\ell\) is absorbed in the small-prime term as before. Dividing by \(\ell(\ell-1)\) gives the uniform cyclotomic bound with the three corresponding terms divided by \(\ell\). The summed first and third terms are \(o(X)\) by \(.5+\alpha K(\theta)<1\) and \(.5+\alpha K(1/2-\theta)<1\), respectively; the leading \(X\ell^{K(1-\theta)-2}\) term has summable index tail since \(K(1-\theta)<1\).

## 5. Height-0.62 conclusion

All controlled terms in §§3–4, summed over \(Z<\ell\le(11X)^\alpha\) with \(\ell\notin E_{.62}\), have total upper bound \(X b(Z)+o(X)\), \(b(Z)\to0\). The normalized smoothed prime-ideal count bounds the log-weighted count of completely split primes because \(\phi_\ell\ge1\) on \([1,11]\). If \(\sum_{\ell\in E_{.62}}1/\ell\) converges, BT handles the exceptional fields with union cost \(<0.0005 X/\log X\) for fixed sufficiently large \(Z\). The nonexceptional split count likewise costs \(<0.0005 X/\log X\). Removing all medium index factors from the \(>0.003X/\log X\) ordinary-compatible survivors of §1 produces actual ordinary active primes. As in the previous proof, ordinary lifting supplies recurrent exact square divisibility. Contraposition gives the spectral necessity.

## 6. A moderate-zero population alternative at the same subunit height

For the further stated alternative let \(A=\{\ell:\exists L_\ell\text{ zero }\beta>.5011,|\gamma|\le.62\}\). Suppose \(\sum_{\ell\in A}1/\ell<\infty\). Discard these fields by BT, choosing fixed \(Z\) large, and for the remaining medium index fields let \(U_\ell\) count the nontrivial zeros with \(.501<\beta\le .5011,|\gamma|\le.62\). Those are the only zeros not already controlled by the low/high estimates. For any such zero, \(\Re K(\beta-\theta+i\gamma)\le K(.0001)<10^{-7}\) (direct exponential bound), and after normalizing by the field degree its contribution is
\[
\ll X^{.5011+\alpha\cdot10^{-7}}\sqrt{\log X}/\ell .
\]
Call a nonsevere medium-index field light when \(U_\ell<X^{.49885}\). Summing the moderate-zero mass of all light fields to \((11X)^\alpha\), by Mertens, gives
\[
O(X^{.5011+\alpha\cdot 10^{-7}+.49885}\sqrt{\log X}\log\log X)=o(X)
\]
(the exponent is \(<.999951\)). All their other weighted split counts are already \(Xb(Z)+o(X)\). Hence severe and light fields together can cover fewer than \(0.001X/\log X\) of the \(>0.003X/\log X\) ordinary-compatible survivors for large \(X\).

If \(c\) were eventually good, the remaining \(>0.002X/\log X\) primes must therefore split in some heavy nonsevere \(K_\ell\) with \(Z<\ell<(11X)^\alpha\). BT gives
\[
\sum_{\substack{Z<\ell<(11X)^\alpha\\ \ell\notin A,\ U_\ell\ge X^{.49885}}}1/\ell
>10^{-5}.
\]
Standard fixed-height Dedekind zero count and the multiplicity factor \(\ell-1\) give \(U_\ell\ll\ell\log\ell\), so every heavy field here has \(\ell>X^{.49884}\) for all sufficiently large \(X\). Also \(U_\ell\ge X^{.49885}>\ell^{.9998}\) since \(\alpha\cdot.9998=.49880022<.49885\). Thus
\[
\sum_{\substack{X^{.49884}<\ell<(11X)^\alpha\\ U_\ell\ge\ell^{.9998}}}1/\ell>10^{-5}
\]
for all large \(X\). Use disjoint power bands \(X_j=\exp(2^j)\) (since \(2\cdot.49884>\alpha\)); their upper endpoints have \(\log\log\) equal to \(j\log2+O(1)\). This gives lower logarithmic prime density at least \(10^{-5}/\log2\) of the high-population fields, proving the second announced necessity.

This argument does not claim that the high-population alternative is impossible, nor does it establish unconditional scarcity of the severe exceptional fields. It shows that an eventual-good shift would force either frequent very close-to-real, off-critical nonabelian zeros slightly to the right of .501, or at almost degree order many off-critical zeros in a narrow strip at subunit height in a positive logarithmic proportion of prime indices. No fixed-shift squarefree-infinitude result is claimed.
