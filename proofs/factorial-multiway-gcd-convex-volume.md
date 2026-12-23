# Fixed-dimensional convex factorial common-divisor heights

*AI-assisted unconditional partial result, 23 December 2026. This improves the implicit constants in fixed-size common-gcd estimates. It does not control isolated square owners.*

Fix \(k\ge2\), a finite set of nonzero integer shifts, and \(a>0\).
Let \(a m\le n_1<\cdots<n_k=m\) be distinct actual indices and \(c_i\) their shifts. Put \(G\) equal to the part of \(\gcd_i |n_i!+c_i|\) supported on primes exceeding \(m\); for large \(m\) the omitted factor is bounded by \(|c_k|\). Write \(\alpha_i=n_i/m\), \(h(t)=t(1-\gamma-\log t)\), \(h_i=h(\alpha_i)\). For \(\mathbf x=(x_1,\ldots,x_{k-1})\), set \(x_k=-\sum_{i<k}\alpha_i x_i\), and define
\[
 P(\mathbf x)=\sum_{i=1}^k h_i(x_i)_+,\qquad N(\mathbf x)=\sum_{i=1}^k h_i(-x_i)_+ .
\]
In the \(k\)-dimensional coordinates \((\mathbf x,y)\), let
\[
 \mathcal B_\alpha=\{P\le1,\ N\le1,\ P-1\le y\le1-N\},\qquad
 V(\alpha)=\int_{P,N\le1}(2-P-N)\,d\mathbf x .
\]
Then uniformly for these index profiles,
\[
 \boxed{\log G\le(2V(\alpha)^{-1/k}+o_{k,a,C}(1))m(\log m)^{1/k}.} \tag{1}
\]
This is a computable fixed-dimensional convex volume, not a claimed optimal common-gcd coefficient. For \(\alpha_i\to1\) for every \(i\), its explicit limiting coefficient is
\[
 C_k=\left(\frac{2^{k-1}k!(1-\gamma)^{k-1}}{\binom{2k-2}{k-1}}\right)^{1/k}.
 \tag{2}
\]
In particular, if a common exterior prime power \(p^e\) divides all these \(k\) actual rows in a block of relative width \(o(1)\), then
\[
 e\log p\le(C_k+o(1))m(\log m)^{1/k}.
\]
For \(k=2\) and a general profile, the volume formulation agrees with the [global pair polygon coefficient](factorial-global-pair-gcd-minkowski.md). The earlier [many-row theorem](factorial-many-row-shared-factors.md) has the same exponent with implicit constants.

## Proof of (1)

If two consecutive indices differ by at most \(m^{3/4}\), the exterior gcd divides the nonzero transfer marker \(c_i\prod_{n_i<j\le n_{i+1}}j-c_{i+1}\), of log-height \(O_C(m^{3/4}\log m)=o(m(\log m)^{1/k})\). Otherwise every adjacent gap exceeds \(m^{3/4}\). The [Baker–Harman–Pintz prime-gap theorem](https://doi.org/10.1112/plms/83.3.532) ensures a prime between the largest and immediately preceding supported index of any nonzero integer vector; it avoids the fixed shifts for sufficiently large \(m\). If there is only one supported index take a prime in its upper half. Thus a nonzero coefficient vector \(b=(b_i)\in\mathbb Z^k\) gives a **nonzero** rational marker \(\prod(n_i!)^{b_i}-\prod(-c_i)^{b_i}\), since the two terms have different valuations at this prime. Clearing denominators gives a nonzero integer divisible by \(G\) (all factorials and shifts are units there).

Put \(L=\log m\), \(\ell=\sum_i b_i n_i\). For \(q\le m\) prime let \(\delta_i(q)=n_i/(q-1)-v_q(n_i!)\ge0\). The exact Legendre bias sums of the [companion pair theorem](factorial-global-pair-gcd-minkowski.md) give
\[
 S=\sum_{q\le m}\frac{\log q}{q-1}=L-\gamma+o(1),\qquad
 E_i=\sum_{q\le m}\delta_i(q)\log q=n_i S-\log(n_i!)=m(h_i+o(1)).
\]
These follow from the PNT and Stirling: at \(n=m\), \(E_m/m\to\int_0^1\{1/t\}\,dt=1-\gamma\), by splitting at \(\varepsilon m\); the contribution below \(\varepsilon m\) is \(O(\varepsilon m)\) using \(\delta_m(q)\le 1+\log m/\log q\), and on \([\varepsilon m,m]\) PNT gives a Riemann sum. The identity for \(S\) and Stirling yield the uniform result.

Write \(\prod_i(n_i!)^{b_i}=A/B\) reduced. The prime valuation is \(\ell/(q-1)-\sum_i b_i\delta_i(q)\). Splitting signs before summing,
\[
 \log A\le(\ell)_+S+\sum_i(-b_i)_+E_i,\qquad
 \log B\le(-\ell)_+S+\sum_i(b_i)_+E_i .
\]
The shifts introduce only \(O_C(1+\sum_i|b_i|)\) extra logarithmic height.

Consider the linear lattice transformation \(x_i=b_i/L^{1/k}\;(i<k)\), \(y=(\ell/m)L^{1-1/k}\). Its determinant is exactly 1 since \(n_k/m=1\). The last scaled coefficient is \(b_k/L^{1/k}=x_k+y/L\). For every bounded point \((\mathbf x,y)\) the sign inequalities imply
\[
 \frac{\log G}{mL^{1/k}}\le\max(y_++N,(-y)_++P)+o(1)
\]
uniformly on bounded sets. The right-hand maximum is at most 1 exactly when \((\mathbf x,y)\in\mathcal B_\alpha\). This convex body is centrally symmetric (negation swaps \(P,N\)), compact, and contains a neighborhood of zero. Its volume is \(V(\alpha)>0\). On the compact parameter set \(\alpha_i\in[a,1]\) the bodies are uniformly bounded and contain a uniform ball because all \(h_i\) have positive upper and lower bounds. Their volumes depend continuously on \(\alpha\), e.g. by dominated convergence away from their boundary; boundaries of these full-dimensional convex polytopes have measure zero.

For every fixed \(\varepsilon>0\), Minkowski gives a nonzero lattice vector in \((2V(\alpha)^{-1/k}+\varepsilon)\mathcal B_\alpha\), since its volume exceeds \(2^k\). The above nonzero marker and uniform error bound then apply; let \(\varepsilon\) decrease. This proves (1) uniformly without claiming extremal sharpness.

## Exact diagonal-profile volume

Let all \(\alpha_i=1\), \(c=1-\gamma>0\). Then \(x_k=-\sum_{i<k}x_i\), \(P=N=c t\), \(t=\sum_{x_i>0}x_i\). The base region \(t\le1/c\) has volume
\[
 W=\binom{2k-2}{k-1}\frac{1}{(k-1)!c^{k-1}}.
\]
Indeed in the region \(x_k<0\), if exactly \(j\) of the first \(k-1\) coordinates are positive, their sum \(t\) ranges from 0 to \(1/c\), and the absolute values of the other \(k-1-j\) coordinates sum to at most \(t\). The volume for that sign pattern is
\(\int_0^{1/c} t^{j-1}t^{k-1-j}/[(j-1)!(k-1-j)!]\,dt\).
There are \(\binom{k-1}{j}\) patterns; sum \(j=1,\ldots,k-1\), double for \(x_k>0\), and use Vandermonde's identity. Coordinate boundaries have measure zero. The level-set volume with \(ct\le u\) is \(Wu^{k-1}\) for \(0\le u\le1\). Integrate the fiber width \(2(1-ct)\):
\(V=2W/k=2\binom{2k-2}{k-1}/(k!c^{k-1})\).
Continuity of \(V\) proves (2). The profile result is unconditional and only restricts shared actual divisors of multiple rows.

## Optional direct evaluation of the general-profile volume

For a nonempty proper sign partition \(I,J\) of \(\{1,\ldots,k\}\) with \(x_i>0\) on \(I\) and \(x_i<0\) on \(J\), put \(z_i=\alpha_i|x_i|\); the two positive sums of the \(z_i\) are equal, say to \(t\). Define \(\beta_i=h_i/\alpha_i\), and write \(z_i=t u_i\) for \(i\in I\), \(z_i=t v_i\) for \(i\in J\), where \(u,v\) lie on their respective standard simplexes (nonnegative coordinates summing to one). Set \(A=\sum_{I}\beta_i u_i,\ B=\sum_J\beta_i v_i,\ M=\max(A,B)\). The coordinate Jacobian in \((x_1,\ldots,x_{k-1})\) is \(\prod_{i<k}\alpha_i^{-1}\) times \(t^{k-2}\,dt\,du\,dv\). To check it, the set containing \(k\) has its final coordinate determined by the sum constraint; use \(t\) and all but one simplex coordinate in the other set and all but the \(k\)-th simplex coordinate in that set. The usual simplex scaling determinants give the power \(t^{k-2}\). The endpoint \(t\le1/M\) and \(y\)-fiber length \(2-t(A+B)\) give the radial integral
\[
 \int_0^{1/M}t^{k-2}(2-t(A+B))\,dt
 =\frac{2}{(k-1)M^{k-1}}-\frac{A+B}{kM^k}.
\]
Thus \(V(\alpha)\) can also be computed by summing this simplex integral over every nonempty proper sign partition and multiplying by the stated Jacobian. The simplex coordinate measures here have total volume \(1/(|I|-1)!\) and \(1/(|J|-1)!\); a one-point simplex has measure one.