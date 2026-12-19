# Sparse endpoint and midpoint displacements of actual shifted-factorial prime squares

*AI-assisted proof note. The estimates below exclude even first-power contacts for specified classes of offsets, hence also exclude genuine prime-square divisors there. They do not settle an unrestricted fixed-shift case.*

Let \(\mathcal C\) be any fixed finite set of nonzero integers, and \(G\) eventually nondecreasing. At the endpoint use \(s=p-1-n\ge2\). At the midpoint use \(h=|n-(p-1)/2|\ge2\). Let \(D\) be any set of positive integers. Among rows \(n\le X\) with an actual prime \(p>n\) dividing \(n!+c\) for some \(c\in\mathcal C\), restricted to offsets in \(D\) of size at most \(G(n)\), the sum of \(\log n\) is
\[
 \ll_{\mathcal C}\sum_{\substack{j\in D\\2\le j\le G(X)}}j\log(2j)
 \ll_{\mathcal C} G(X)\log(2G(X))\#(D\cap[2,G(X)]).
\]
For endpoints, choose one witness per row and use the exact marker \(p\mid c s!-(-1)^s\), nonzero for \(s\ge2\). At a given \(s,c\) each prime fixes \(n=p-1-s\); each costs log \(p\ge\log n\) of the log of this nonzero integer's absolute value. For midpoints put \(m=(p-1)/2\), \(D_h=(2h-1)!!\), and \(e=(-1)^{m+1}\). Wilson gives \((m!)^2=e\bmod p\), while the two exact tame transfers are \((m+h)!/m!\equiv D_h/2^h\) and \((m-h)!/m!\equiv(-2)^h/D_h\). Thus the markers \(e D_h^2-4^hc^2\) or \(4^he-c^2D_h^2\) are divisible by \(p\), respectively. They are nonzero for \(h\ge2\) (the sign must be positive for equality, and \(D_h\) has an odd prime factor). Fixing marker, \(p\) again fixes at most one row, now \(n=(p-1)/2\pm h\). Their log sizes are \(O_{\mathcal C}(h\log(2h))\). The sparse limit omits fixed canonical offsets at \(s,h=0,1\); nondegenerate markers at those offsets can also be incorporated directly, while zero markers must be considered separately.

## Polylog smooth displacements, near-linear cutoffs

Let \(P^+(j)\le B_0(\log j)^A\) for fixed \(A,B_0>0\) and \(j\ge2\). In both endpoint and midpoint, simultaneously for the finite shifts, a density-one set of integer rows has no actual prime square owner in these labelled offsets through the following \(G(n)\), with the same statement for first-power owners:
- \(0<A<1\): \(G(n)=n\exp[-D_0(\log n)^A]\) for any \(D_0>B_0(1-A)/A\).
- \(A=1\): \(G(n)=n\exp[-D_0\log n/\log\log n]\) for any \(D_0>(1+B_0)\log(1+B_0)-B_0\log B_0\).
- \(A>1\): \(G(n)=n^{A/(2A-1)}\exp[-D_0\log n/\log\log n]\) for any \(D_0>[A(1+\log A)+\log B_0]/(2A-1)^2\).

Proof: put \(H=G(X), L=\log H, y=B_0L^A\), and write \(\Psi(H,y)\) for the usual smooth integer count. The total marker budget is \(O(H\log H\,\Psi(H,y))\); because the offsets have \(P^+(j)\le B_0(\log j)^A\le y\), this is valid without needing a uniform count in moving windows. It suffices that \(H\Psi(H,y)=o(X)\) (log H ≤ log X), by counting rows \(n\ge\sqrt X\) with weights at least \(\tfrac12\log X\). In fact the strict margins in the stated constants give \(O(X\exp(-cT(X)))\) bad rows for some fixed \(c>0\), where \(T(X)=(\log X)^A\) for \(A<1\), and \(T(X)=\log X/\log\log X\) for \(A\ge1\). In particular the exclusions hold on a relative-density-one set of prime rows, not just integers.

For \(A<1\), every prime factorization has exponent sum \(O(L)\) over \(d=\pi(y)\sim B_0 L^A/(A\log L)\) primes. Stars and bars gives log count ≤\(d\log(e( O(L)+d)/d)=(B_0(1-A)/A+o(1))L^A\). This is at the correct log scale: take all primes ≤y with all exponents from 0 through \(\lfloor L/(d\log y)\rfloor\); the resulting integers are ≤H, and their log count has the same leading term because \(L/(d\log y)\sim B_0^{-1}L^{1-A}\), and the upper binomial has \(\log(e(O(L)+d)/d)=(1-A)\log L+\log\log L+O_{A,B_0}(1)\).

For \(A=1\), use Rankin \(\Psi(H,y)\le H^\sigma \prod_{p\le y}(1-p^{-\sigma})^{-1}\) with \(\sigma=k/\log L\) and fixed \(k>0\). At \(L/(\log L)^2<p\le B_0 L\), each log Euler factor is \(-\log(1-e^{-k})+o(1)\) uniformly; the contribution is \((-B_0\log(1-e^{-k})+o(1))L/\log L\) by the PNT. The remaining primes are \(O(L/(\log L)^3)\) and each factor costs \(O_k(\log\log L)\), negligible. Adding the Rankin prefactor gives coefficient \(k-B_0\log(1-e^{-k})\); its derivative vanishes at its unique minimum \(k=\log(1+B_0)\). This gives log count ≤\(((1+B_0)\log(1+B_0)-B_0\log B_0+o(1))L/\log L\).

For \(A>1\), take \(\sigma=1-1/A+q/\log L\), where \(q=(\log A)/A+(\log B_0)/A^2\). Thus \(\sigma\) lies in a compact subinterval of (0,1) for large L. Uniform PNT and partial summation give
\[
 \sum_{p\le y}p^{-\sigma}=(1+o(1))\frac{y^{1-\sigma}}{(1-\sigma)\log y}
 =\left(\frac1A+o(1)\right)\frac{L}{\log L}.
\]
The error from the higher Euler powers is \(O(\sum_{p\le y} p^{-2\sigma})=o(L/\log L)\), by bounding the sum over integers (with a compact exponent separation from the maximal scale). Rankin now gives
\[
 \log\Psi(H,y)\le(1-1/A)L+
       \left(\frac{1+\log A}{A}+\frac{\log B_0}{A^2}+o(1)\right)\frac{L}{\log L}.
\]
Substitute \(L=\frac{A}{2A-1}\log X-D_0\log X/\log\log X\), yielding the stated sufficient second-order coefficient. No claim is made that these bounds are thresholds for actual contacts.

There is also a stretched-log smooth region. For fixed \(0<\beta<1\), if \(P^+(j)\le \exp((\log j)^\beta)\), the count is \(o(X)\) through
\[
 G(n)=\sqrt n\exp\{B(\log n)^{1-\beta}\log\log n\},
 \qquad B<(1-\beta)2^{\beta-2}.
\]
Indeed use Rankin with \(\sigma=1-(1-\beta)\log L/L^\beta\). Partial summation with a PNT upper bound gives \(\sum_{p\le e^{L^\beta}}p^{-\sigma}\ll\log L+L^{1-\beta}/\log L\); split the integral of \(e^{(1-\sigma)t}/t\) at \(1/(1-\sigma)\) and use the standard bound \(\int_1^u e^v/v\,dv\ll e^u/u\) for large u. The higher Euler terms are bounded since \(2\sigma>3/2\) eventually. Thus \(\log\Psi\le L-(1-\beta+o(1))L^{1-\beta}\log L\). Substitute \(L\sim\frac12\log X\) and use the weighted marker budget. The strict margin gives \(O(X\exp(-c(\log X)^{1-\beta}\log\log X))\) bad rows, so this also holds for a relative-density-one set of prime rows.

## Sharper endpoint constants for simple sparse cones

These are for one fixed shift and endpoints, since \(\log|c s!-(-1)^s|=\log(s!)+O_c(1)\) for \(s\ge2\).
- For prime-power offsets, PNT and partial summation give \(\sum_{s\le H}\log(s!)\sim H^2/2\) over prime powers (the proper powers are lower order). Almost all the mass is at odd offsets; rows of the same parity as s are the only possible rows. With \(H=C\sqrt{X\log X}\), the relative upper bad density on odd rows is at most \(C^2\); on even rows only powers of two occur, and their total log mass is \(O(H\log H)\), so the corresponding bad relative density tends to zero. In particular all singleton squares in this cone are absent on lower relative density at least \(1-C^2\) on odd rows for \(C<1\).
- More generally Landau's fixed-k almost-prime asymptotic, followed by partial summation, gives weighted mass \(\sim H^2(\log\log H)^{k-1}/(2(k-1)!)\) for \(\Omega(s)=k\). Even s contribute o of the mass (peel one 2 and use the k−1 case; k=1 finite even s). Thus relative upper bad density on odd rows is at most \(C^2/(k-1)!\) at \(G(n)=C\sqrt{n\log n/(\log\log n)^{k-1}}\).
- At \(s=t^d\), \(d\ge2\) fixed, summation of \(t^d d\log t\) gives total mass \(\sim H^{1+1/d}\log H/(d+1)\), split equally by parity of t, hence of s. At \(G(n)=C n^{d/(d+1)}\) the relative upper bad density in either parity is at most \(d C^{1+1/d}/(d+1)^2\). The same as \(d=2\) holds for the union of all proper powers, since powers of exponent at least three contribute \(O(H^{4/3}\log^2 H)\).

All claims rely on restrictions on the displacement and are not a bound in the full interval. For background on the smooth-integer counts and the classical saddle point, see [Hildebrand and Tenenbaum](https://tenenb.perso.math.cnrs.fr/PPP/Psi%2B.pdf).


## A smooth core with an unrestricted power factor

The full displacement need not be smooth. Fix \(d\ge2\) and suppose an offset \(j\) admits \(j=a^d b\) with \(P^+(b)\le B_0(\log j)^A\). Equivalently its canonical \(d\)-free part has this bound on its largest prime. The power factor \(a^d\) is unrestricted. Put \(\rho=1/d\), \(\kappa=A(1-\rho)\), and \(\gamma=(1+\rho)^{-1}=d/(d+1)\).

- If \(A<d/(d-1)\), both actual endpoint and midpoint contacts in this class are absent on density-one rows up to
  \[
    G(n)=n^\gamma\exp\!\left(-D_0\frac{(\log n)^\kappa}{\log\log n}\right),
    \qquad
    D_0>\frac{B_0^{1-\rho}\gamma^{1+\kappa}}{A(1-\rho)} .
  \]
- If \(A>d/(d-1)\), the cutoff for wholly smooth offsets in the \(A>1\) case above is unchanged, even with this unrestricted power factor.
- At \(A=d/(d-1)\), use the first formula with \(\kappa=1\). The sufficient coefficient can be sharpened by replacing \(B_0^{1-\rho}\) there with
  \[
      \min_{q\ge0}\big(q+B_0^{1-\rho}e^{-Aq}\big).
  \]
  Here \(A(1-\rho)=1\), and the minimizer is \(\max(0,A^{-1}\log(A B_0^{1-\rho}))\).

For a proof put \(H=G(X)\), \(L=\log H\), \(y=B_0L^A\), and \(Z(\sigma,y)=\prod_{p\le y}(1-p^{-\sigma})^{-1}\). At \(A<d/(d-1)\), choose the exponent \(\rho\). For each eligible smooth part \(b\) the number of possible \(a\)'s is at most \((H/b)^\rho\); summing over smooth \(b\) bounds the number of labeled offsets by \(H^\rho Z(\rho,y)\). The prime number theorem and partial summation give
\[
   \log Z(\rho,y)
      = \left(\frac{B_0^{1-\rho}}{A(1-\rho)}+o(1)\right)
          \frac{L^\kappa}{\log L}.
\]
The higher Euler powers contribute \(o(L^\kappa/\log L)\), by bounding the sum of \(p^{-2\rho}\) over integers. The marker weight adds the factor \(H\log(2H)\); comparing with \(X\log X\) yields the stated cutoff. For \(A>d/(d-1)\), the original optimizing \(\sigma=1-1/A+O(1/\log L)\) stays above \(\rho\). Rankin applied to \(a^d b\) then adds only the bounded factor \(\sum_{a\ge1} a^{-d\sigma}\) to the wholly smooth estimate. At equality, choose \(\sigma=\rho+q/\log L\) with \(q>0\); the sum over \(a\) is \(O_q(\log L)\), and partial summation gives the displayed coefficient. For \(q=0\) use the direct count with exponent \(\rho\). Every strict margin gives exceptional counts smaller than \(X/(\log X)^C\) for every fixed \(C\), so the conclusions also hold on a relative-density-one set of prime rows. As a simple case, for any \(A<2\), offsets whose squarefree part is \(B_0(\log j)^A\)-smooth are excluded through \(n^{2/3-o(1)}\) in both corridors.

## A smooth core with an arbitrary bounded-size cofactor

There is a complementary tradeoff allowing a general cofactor \(a\) instead of a power. Fix \(0\le\theta<1\) and take \(j=ab\) with \(a\le j^\theta\) and \(P^+(b)\le B_0(\log j)^A\). Write \(\alpha=1-\theta>0\). For \(A\le1\), set \(\gamma=(1+\theta)^{-1}\). For \(A>1\), set \(\gamma=A/(2A-1+\theta)\). Define
\[
 C_\alpha(A,B_0)=
 \begin{cases}
 B_0(1-A)/A,&0<A<1,\\
 (\alpha+B_0)\log(\alpha+B_0)-\alpha\log\alpha-B_0\log B_0,&A=1,\\
 \dfrac{\alpha}{A}\left(1+\log(A/\alpha)+\dfrac{\log B_0}{A}\right),&A>1 .
 \end{cases}
\]
If \(A<1\), the exclusion range is \(G(n)=n^\gamma\exp(-D_0(\log n)^A)\) for \(D_0>C_\alpha\gamma^{1+A}\). If \(A\ge1\), it is \(n^\gamma\exp(-D_0\log n/\log\log n)\) for \(D_0>C_\alpha\gamma^2\). Both apply to integer density one and relative prime density one.

Indeed the count up to \(H\) is bounded by
\[
 \sum_{a\le H^\theta}\Psi(H/a,y)
 \le H^\sigma Z(\sigma,y)\sum_{a\le H^\theta}a^{-\sigma}
 \ll H^{\theta+\alpha\sigma} Z(\sigma,y),
\]
uniformly when \(\sigma\) stays bounded away from \(1\), as in all choices below. For \(A<1\) set \(\sigma=L^{A-1}/\log L\). Then \(\alpha\sigma L=o(L^A)\) and \(\log Z\le \pi(y)(\log(1/\sigma)+O(1))\le (C_\alpha+o(1))L^A\), using \(1-p^{-\sigma}\gg \sigma\log 2\). At \(A=1\) take \(\sigma=k/\log L\) and minimize \(\alpha k-B_0\log(1-e^{-k})\) at \(k=\log(1+B_0/\alpha)\), with the same uniform Euler-factor estimate as above. At \(A>1\) take \(\sigma=1-1/A+q/\log L\). The coefficient from partial summation is \(\alpha q+B_0^{1/A}e^{-Aq}\), minimized at \(q=(\log(A/\alpha))/A+(\log B_0)/A^2\). Adding the \(H\) in the marker budget and substituting \(H=G(X)\) gives the claimed coefficients. These extensions still require structural labels on the displacement; they do not control unrestricted singleton squares.


## The exceptional offsets zero and one

For integer \(c\), any nonzero marker at these fixed offsets accounts for only finitely many primes. The zero markers have the following exact tests (for odd \(p>3\)), and are not covered by the sparse budget. Put
\[
 W_p=((p-1)!+1)/p,\qquad m=(p-1)/2,\qquad H_m=\sum_{j=1}^m j^{-1}\pmod p .
\]
At the endpoint \(s=0,c=1\), the square condition is \(W_p=0\bmod p\), directly from Wilson's quotient. At \(s=1,c=-1\) it is \(W_p=1\bmod p\), since \((p-2)!\equiv1+p(1-W_p)\bmod p^2\).

At the midpoint \(n=m\) there is a zero marker only for \(p\equiv3\bmod4\) and \(c=\pm1\). Squaring the desired congruence and keeping its tame sign, the remaining condition is \(H_m-W_p=0\bmod p\). For the lower neighbor \(n=m-1\), the only zero marker is \(p\equiv3\bmod4,\ c=\pm2\), and the remaining condition is \(H_m-W_p+2=0\bmod p\). The upper neighbor has no zero marker for integer shifts. To see this, Wilson's complementary-product expansion gives
\[
 (m!)^2\equiv (-1)^{m+1}\{1+p(H_m-W_p)\}\pmod{p^2}.
\]
Dividing by \(m^2\) multiplies this expression by \(4(1+2p)\) modulo \(p^2\), and multiplying by \((m+1)^2\) multiplies it by \((1+2p)/4\). In each zero-marker case, the tame sign means \(n!\equiv-c\bmod p\). Since \(p\nmid 2c\), \((n!)^2\equiv c^2\bmod p^2\) then implies \(n!\equiv-c\bmod p^2\). These identities specify the remaining conditions, not a density estimate for them.
