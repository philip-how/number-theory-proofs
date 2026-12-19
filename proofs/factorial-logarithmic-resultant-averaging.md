# Logarithmic endpoint averaging improves the factorial resultant constants

*AI-assisted partial proof, 19 December 2026. All exclusions here are local in the size of the prime divisor.*

The [same-parity prime-power resultant theorem](factorial-prime-power-resultant-aperture.md) and the [full-parity theorem](factorial-full-parity-resultant-aperture.md) can use a nonuniform endpoint average. Fix \(0<\gamma<1\) and define
\[
 B(\gamma)=\min\left\{\frac1{1-\gamma},
                        \left(\frac45\right)^4+
                        \frac1{\log(1/\gamma)}\right\}.
 \tag{1}
\]
In those theorems, replace the factor \(1/(1-\gamma)\) in the triple-incidence coefficient by \(B(\gamma)\). This applies to the fixed-depth paired-box comparison as well, and to the finite-menu variant with its stated reflection convention. The row-count factor \(\gamma^{3/4}\) is unchanged. In the limit of an arbitrarily small fixed \(\gamma\), the pure triple cutoff coefficients improve by the factor \(5/4\) over their uniform-averaging versions. In particular, the following numbers are limiting allowed coefficients of \(n^{1/4}\log n\) added to the Wilson baseline (every strictly smaller fixed coefficient is allowed):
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
