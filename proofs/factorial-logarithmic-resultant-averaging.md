# Logarithmic endpoint averaging improves the factorial resultant constants

*AI-assisted partial proof, 19 December 2026. All exclusions here are local in the size of the prime divisor.*

The [same-parity prime-power resultant theorem](factorial-prime-power-resultant-aperture.md) and the [full-parity theorem](factorial-full-parity-resultant-aperture.md) can use a nonuniform endpoint average. Fix \(0<\gamma<1\) and define
\[
 B(\gamma)=\min\left\{\frac1{1-\gamma},
                        \left(\frac45\right)^4+
                        \frac1{\log(1/\gamma)}\right\}.
 \tag{1}
\]
With widths proportional to \(L_Y\), replace the factor \(1/(1-\gamma)\) in the triple-incidence coefficient by \(B(\gamma)\). This applies to the fixed-depth paired-box comparison as well, and to the finite-menu variant with its stated reflection convention. The row-count factor \(\gamma^{3/4}\) is unchanged. In the limit of an arbitrarily small fixed \(\gamma\), the pure triple cutoff coefficients improve by the factor \(5/4\) over their uniform-averaging versions. In particular, the following numbers are limiting allowed coefficients of \(n^{1/4}\log n\) added to the Wilson baseline (every strictly smaller fixed coefficient is allowed):
\[
\begin{array}{c|rr}
 & \text{prime depth} & \text{square depth}\\ \hline
 \text{same-parity test} &0.4918586309\ldots &0.5849217835\ldots\\
 \text{full-parity test} &0.7192059658\ldots &0.8552848517\ldots
\end{array}
\]
The baseline for the full-parity test needs the same adjustment when a Wilson marker vanishes. There is no such adjustment for constant shifts \(|c|\ge2\) or for the alternating test \(n!-(-1)^n\).

## Weighted endpoint supply

Let \(x=Y/X\) and distribute the endpoint \(Y\) with density \(f(Y/X)/X\), where \(f\) is positive continuous on \([\gamma,1]\), normalized by \(\int_\gamma^1 f(x)\,dx=1\). As before, \(L_Y=(e_XY)^{1/4}\), or \(L_Y=Y^{1/4}\) for fixed depth in the original units, and \(H_Y=L_Y\log Y\). The available-prime bound is unchanged: over the \(o(X)\)-wide range in which a prime may lie in an aperture, this extra weight is \(f(p/X)/X+o(1/X)\). Fubini followed by the prime number theorem and partial summation gives the same mean normalized aperture count. The normalized capacity excess is unchanged as well, because its estimate holds separately at each endpoint.

For the weighted triple term one can do better than separately bounding the density and the box width. Write \(z=x^{1/4}=L_Y/L_X\), \(u=a/(wL_X)\), \(v=b/(wL_X)\), and \(r=u+v\), at box parameter \(w\). The weight of each root exposure in the box sum is at most
\[
        \frac1X\sup_{\gamma^{1/4}\le z\le1}
            f(z^4)(1-r/z)_+ .
 \tag{2}
\]
Indeed its unweighted normalized exposure \(dY/(H_Y\sqrt Y)\) over a \(t\)-interval is still bounded by \(2\Delta t+o(1)\) in same-parity buckets, or \(\Delta t+o(1)\) in full-parity buckets. Bound the product of the density and the triangular box weight throughout those possible endpoints. Taking the maximum \(w\) in each fixed \(t\)-interval before letting the partition mesh tend to zero justifies the calculation for variable box parameter, exactly as in the uniform case.

The unrestricted triangular gap sum in the coefficient becomes the homogeneous integral \(w^4\mathcal J(f)\), where
\[
 \mathcal J(f)=\int_0^1\frac{r^3}{6}
       \sup_{\gamma^{1/4}\le z\le1} f(z^4)(1-r/z)_+\,dr .
 \tag{3}
\]
Here \(\int_0^r u(r-u)\,du=r^3/6\) collects the two gap coordinates at fixed sum. The residue-class Riemann sums and the reflection factor are unchanged: this weight depends only on the sum, and one quarter of it lies in even-even pairs when all gaps are allowed. All degree, height, and valuation constants are unchanged. Uniform \(f\) gives \(\mathcal J(f)=1/[120(1-\gamma)]\).

Use instead
\[
            f(x)=\frac1{x\log(1/\gamma)} .
\]
Write \(a=\gamma^{1/4}\). For this weight the maximum in (3) is attained at \(z=5r/4\) when \(4a/5\le r\le4/5\), at \(z=a\) below that range, and at \(z=1\) above it. Differentiating \(z^{-4}(1-r/z)\) gives the three ranges immediately. The middle interval contributes \((4/5)^4/120\) to (3). The lower and upper tails together contribute \(1/(120\log(1/\gamma))\): after scaling the lower integral by \(r/a\), their numerators add to \(\int_0^1 r^3(1-r)dr=1/20\). This proves (1). The cutoff constants follow from the inverse profiles in the two earlier proofs, since the pure triple coefficient enters as an inverse fourth root. The pair profile is unaffected.

## Optimal limiting coefficient for this averaging step

For any normalized \(f\), evaluate the supremum in (3) at \(z=5r/4\) on \(r\in[4\gamma^{1/4}/5,4/5]\). After substitution,
\[
 \mathcal J(f)\ \ge\
  \frac{(4/5)^4}{30}\int_{\gamma^{1/4}}^1 z^3 f(z^4)\,dz
  =\frac{(4/5)^4}{120}.
\]
Hence logarithmic weighting attains the optimal limiting homogeneous coefficient for (2)–(3) as \(\gamma\) tends to zero. This is an optimization of the endpoint average and pointwise exposure bound, not a claim that actual factorial triples saturate their arithmetic budget.

## Exact optimum at fixed relative interval with width proportional to \(L_Y\)

There is also a closed scalar characterization of the best weight for any fixed \(\gamma\). Let \(a=\gamma^{1/4}\), and let \(\lambda_\gamma>(4/5)^4/120\) uniquely solve
\[
    \log(1/a)=\int_0^1
        \frac{u^3(1-u)}{24\lambda_\gamma-u^4(1-u)}\,du.
 \tag{4}
\]
The right-hand side decreases continuously from infinity to zero: its lower-denominator threshold occurs at the quadratic maximum \(u=4/5\) of \(u^4(1-u)\). In fact
\(\inf_f\mathcal J(f)=\lambda_\gamma\), and (1) may be improved to \(B(\gamma)=120\lambda_\gamma\).

To prove this, fix \(\lambda=\lambda_\gamma\) and define the increasing function \(u(z)\), \(a\le z\le1\), by integrating the right-hand integrand of (4) from zero to \(u(z)\) and equating the result to \(\log(z/a)\). Set \(r(z)=zu(z)\); it maps \([a,1]\) increasingly onto \([0,1]\). On the interior,
\[
       \frac{r(z)^3}{6}\left(1-\frac{r(z)}{z}\right)r'(z)
                     =4\lambda z^3.
 \tag{5}
\]
For any normalized \(g(z)=f(z^4)\), evaluate the supremum in (3) at \(z=z(r)\) to get, by (5), \(\mathcal J(f)\ge\int_a^1 4\lambda z^3g(z)\,dz=\lambda\).

For equality take the positive solution \(g_*\) of
\[
         \frac{d\log g_*}{d\log z}=-\frac{u(z)}{1-u(z)}
\]
and scale it so that \(\int_a^1 4z^3 g_*(z)\,dz=1\). It extends continuously to the endpoints: in the \(u\) coordinate its logarithmic derivative is the bounded function \(-u^4/(24\lambda-u^4(1-u))\). At fixed \(0<r<1\), for \(z>r\) the derivative of \(g_*(z)(1-r/z)\) has the sign of \(r-zu(z)\), so its maximum is attained at \(z=z(r)\). This gives equality in the lower bound using (5); \(f_*(x)=g_*(x^{1/4})\) is an admissible continuous density for the weighted endpoint proof.

For example, at \(\gamma=1/10\), \(120\lambda_\gamma\approx0.73960\) (versus \(0.84389\) for the explicit logarithmic weight and \(1.11111\) for uniform weighting). At this fixed endpoint ratio the same- and full-parity square cutoff coefficients permitted by the pure triple bound are respectively about \(0.50459\) and \(0.73782\), and the row-count factor \(\gamma^{3/4}\) is about \(0.178\). The quadratic maximum in (4) also gives \(\lambda_\gamma-(4/5)^4/120=O((\log(1/\gamma))^{-2})\) as \(\gamma\) tends to zero. The optimized coefficient concerns only the exposure method (2); it does not constrain the distribution of actual factorial roots beyond the arithmetic budget.

## Exact optimum when the box width may depend on the endpoint

The preceding fixed-interval optimum assumes the physical box is proportional to \(L_Y\). Allowing its scaling to vary with \(Y\) gives a simpler and strictly better exposure bound at fixed \(\gamma\). Put
\[
  \bar z=\frac45\,\frac{1-\gamma^{5/4}}{1-\gamma},
  \qquad
  B_{\rm free}(\gamma)=\frac{\bar z^4}{1-\gamma}.
 \tag{6}
\]
In both theorems one can use \(B_{\rm free}(\gamma)\) in place of the factor \(1/(1-\gamma)\) in the triple coefficient. It is the best coefficient for the joint choice of endpoint weights and physical box widths in the same exposure-and-aperture argument. In particular \(B_{\rm free}(\gamma)\) has the same limit \((4/5)^4\), but with an \(O(\gamma)\) error, and at \(\gamma=1/10\) it is about \(0.55031\). At this endpoint ratio the pure triple square cutoff coefficients are about \(0.54330\) for same-parity buckets and \(0.79442\) for full-parity buckets.

For the proof, use \(z=(Y/X)^{1/4}\), \(a=\gamma^{1/4}\) and \(g(z)=f(z^4)\) as above. Let the physical box be \(s(z)L_X\) for a continuous positive \(s\). Define
\[
 A=\int_a^1 4z^3g(z)\frac z{s(z)}\,dz,\qquad
 B=\int_0^\infty \frac{r^3}{6}\sup_{z\in[a,1]}
                        g(z)(1-r/s(z))_+\,dr .
\]
The first term in the averaged incidence profile is now \(4tA\) in same-parity buckets, or \(2tA\) in full-parity buckets. This follows by the same weighted PNT, evaluating \(s\) at \(p/X\) together with the other slowly varying weights. The arithmetic triple term has \(B\) in place of \(\mathcal J(f)\), by the same symmetric-gap and exposure argument. Multiplying \(s\) by a scalar divides \(A\) by it and multiplies \(B\) by its fourth power. Therefore after optimizing scale the effective dimensionless coefficient is \(120 A^4 B\). Uniform \(g=(1-\gamma)^{-1}\) and a constant **physical** width \(s\) give \(A=\bar z/s\), \(B=s^4/[120(1-\gamma)]\), proving achievability of (6).

For the matching lower bound construct coupled variables \(Z,R\) on \([0,1]\), where \(Z\) has density \(4z^3/(1-\gamma)\) on \([a,1]\), \(R\) has density \(4r^3\) on \([0,1]\), and
\[
                        \mathbb E[R\mid Z]=\frac{4Z}{5\bar z}.
 \tag{7}
\]
Here is an elementary construction. Put \(U=4Z/(5\bar z)\), so \(U\) has mean \(4/5\), equal to the desired mean of \(R\). Its support is an interval \([\ell,h]\subset(0,1)\), and its density on that interval is a constant multiple of \(4r^3\), with multiplier strictly above one. Keep a fixed fraction \(q\) of \(U\) unchanged as \(R\), where \(q\) equals the mass of \([\ell,h]\) under \(4r^3\,dr\); this supplies exactly the desired interior density. For the remaining fraction choose \(R\) from one of the two tail distributions of \(4r^3\,dr\), mixing them to give conditional mean \(U\). The left tail mean is below \(\ell\), the right tail mean above \(h\), so the mixture is possible for every \(U\). Their total mixing proportions are the required tail masses: the retained interior part and the discarded fractions both have mean \(4/5\) before rescaling by their masses, since the interior law is precisely the law of \(U\). Equality of total mass and first moment therefore specifies the two tail weights. This proves (7).

Restrict the integral defining \(B\) to \(0\le r\le\sigma\), substitute \(r=\sigma R\), and evaluate the supremum using the coupled \(Z\). For each fixed \(Z\), convexity of the positive part then gives
\[
 \begin{split}
 B &\ge \frac{\sigma^4}{24}\,
             \mathbb E[g(Z)(1-\sigma R/s(Z))_+]\\
   &\ge \frac{\sigma^4}{24(1-\gamma)}
                 \left(1-\frac{4\sigma A}{5\bar z}\right).
 \end{split}
\]
We used \(\mathbb E[g(Z)]=1/(1-\gamma)\) and \(\mathbb E[g(Z)Z/s(Z)]=A/(1-\gamma)\). Choose \(\sigma=\bar z/A\) to get \(120 A^4 B\ge B_{\rm free}(\gamma)\), as claimed. This optimum is for the exposure upper bound, not an optimality claim about the actual factorial cutoff.
