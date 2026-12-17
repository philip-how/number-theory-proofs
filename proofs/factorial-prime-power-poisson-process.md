# A Poisson law for near-multiples of prime powers across a factorial block

*AI-assisted proof note, December 2026. This is a distribution across primes for moving shift windows. It does not address a fixed integer shift at the scale of one residue.*

Fix \(e\ge2\), \(0<\epsilon<1/3\), and \(\eta>0\). For large integers \(X\), assume
\[
 \exp((\log((2X)!))^{2/3+\epsilon})\le P\le (X!)^{1/(e+\eta)}.
\]
Choose \(p\) uniformly among the primes in \([P,2P]\) and put \(t=p/P\). For \(X<n\le2X\), let \(c_{p,n}\) be the centered integer residue of \(-n!\bmod p^e\). Record the marked points
\[
       \big(n/X,\ X c_{p,n}/P^e\big).
\]
On bounded mark ranges these points, jointly with \(t\), converge to a Poisson process on \([1,2]\times\mathbb R\) with conditional intensity \(t^{-e}\,du\,dv\), where \(t\) is uniform on \([1,2]\). More explicitly, for any finite list of pairwise disjoint bounded rectangles \(R_1,\ldots,R_j\), their point counts are asymptotically, conditional on \(t\), independent Poisson variables of means \(|R_i|t^{-e}\). The joint convergence includes tests restricting \(t\) to any fixed subinterval.

In particular, for fixed \(\lambda>0\), the number of rows in the full block admitting some \(0<|c|\le\lambda P^e/X\) with \(p^e\mid n!+c\) has the mixed Poisson limit with parameter \(2\lambda t^{-e}\). The limiting fraction of primes with **no** such shift anywhere in the entire block is
\[
                 \int_1^2 \exp(-2\lambda t^{-e})\,dt.
\]
Here \(p>n\) so there is no zero residue; on bounded marks the centered representative is the only possible shift. This is a common moving-shift exclusion for those primes, not a count of rows free of all square divisors.

## Fourier control at separated factorial scales

Use the uniform reciprocal-phase estimate in the [moving-shift mass note](prime-power-witness-density-moving-shifts.md#subexponential-scales-by-exponential-sums-over-primes). For any phase amplitude \(N'\) with \((X!)/2\le |N'|\le (2X)!X^C\), where \(C\) is fixed, its proof gives
\[
 \left|\sum_{p/P\in I}e^{2\pi i N'/p^e}\right|
 \ll P\exp(-c B),\qquad B=\frac{(\log P)^3}{(\log((2X)!))^2},
 \tag{1}
\]
uniformly in subintervals \(I\subset[1,2]\). Indeed the stated hypotheses hold for \(|N'|\) with slightly smaller fixed margins, and negative \(N'\) just conjugates the sum. We have \(B\gg(X\log X)^{3\epsilon}\), so (1) absorbs any fixed polynomial in \(X\).

We use (1) for fixed-order factorial moments. Fix the number \(r\) of prescribed rows in the moment, and consider an ordered tuple of distinct indices in the block, with arbitrary bounded mark intervals assigned to them. Sort the indices and partition them into clusters: successive rows separated by a gap less than \(G\) are in the same cluster, with \(G\) a sufficiently large constant depending on \(r\). At a fixed \(t\)-bin endpoint, freeze the circle interval for each mark condition. These intervals have lengths \(O(1/X)\). In a cluster of \(k\) rows beginning at \(n_0\), all phases are integer multiples \(K_i y\) of \(y=\{-n_0!/p^e\}\), with \(K_i=n_i!/n_0!\), \(K_1=1\), and \(K_{i+1}/K_i\ge X\). Write \(K_*=K_k\). Each cluster span is bounded in terms of \(r,G\), so \(K_*\le X^{O_{r,G}(1)}\).

Let \(E\) be the subset of the \(y\)-circle satisfying all the frozen conditions in this cluster. It is a union of \(O_r(K_*)\) intervals. More importantly its measure is \(O_r(X^{-k})\), with constants depending on the bounded mark ranges. To see this, each surviving interval after the \(i\)th condition has length \(O(1/(XK_i))\). At the next condition it meets at most \(O(1+K_{i+1}/(XK_i))=O(K_{i+1}/(XK_i))\) preimage intervals. Start with \(O(1)\) intervals at \(i=1\); induction gives \(O_r(K_i/X^{i-1})\) intervals and hence the required final measure. This bound is uniform in the locations of the prescribed mark intervals.

For a concrete Fourier approximation, choose \(D=10r\) and enlarge \(E\) by radius \(\xi=X^{-D}/K_*\) on the circle. Convolve its indicator with the nonnegative Fejér kernel of degree \(H\asymp K_* X^{2D}\). The kernel has integral one and mass \(O(1/(H\xi))\) outside distance \(\xi\) of zero. Dividing the convolution by \(1-O(1/(H\xi))\), with an appropriate absolute constant, yields a nonnegative majorant of \(\mathbf1_E\) whose integral exceeds \(|E|\) by \(O_r(X^{-D})\). Applying the same construction to the complement gives a minorant of the same accuracy. All coefficients and degrees have total absolute Fourier weight polynomial in \(X\) for fixed \(r,G\). Products of the majorants upper-bound the joint indicator. A lower bound is their product minus the sum, over clusters, of the majorant-minorant difference at that cluster times the majorants at all other clusters. The integrals of the upper and lower polynomials both differ from \(\prod |E|\) by \(O_r(X^{-D})\).

A nonconstant term in these products has phase amplitude \(N'=-\sum_j h_j n_{0,j}!\), with \(|h_j|\ll K_{*,j} X^{2D}\). The term of the last cluster with a nonzero coefficient dominates all earlier ones: each earlier modulation has size at most \(O(X^{2D})\) times its last factorial, and consecutive clusters have a gap at least \(G>2D+2\). Thus the amplitude is nonzero, of magnitude between \((X!)/2\) and \((2X)!X^{O_r(1)}\), as required by (1). The Fourier error, even summed over all terms and all \(O(X^r)\) tuples, tends to zero after normalization by the number of primes in \([P,2P]\). Hence on each fixed \(t\)-bin, the probability for a tuple is bounded or approximated by its product cluster measure, multiplied by the empirical weight of that bin, with total errors \(o(1)\) across the factorial moment.

## Moments and the limiting process

Tuples having a gap \(<G\) number \(O_r(X^{r-1})\), and each has probability \(O_r(X^{-r})\) by the cluster bound and Fourier estimate, so they contribute \(o(1)\). In a separated tuple every cluster is a singleton. If the assigned mark intervals have lengths \(w_i\), the product circle measure at \(t\) is exactly \(X^{-r}t^{-er}\prod_i w_i\). Freeze the circle intervals on a fixed partition of \([1,2]\), bracketing each interval by moving its two endpoints separately. For bounded mark coordinates the endpoints move by \(O(1/X)\) times the bin width, so the brackets converge uniformly after multiplying lengths by \(X\). The ordinary prime number theorem gives the limiting weight of each bin. Letting the partition mesh tend to zero gives the integral of the singleton product over \(t\), including any restriction on \(t\).

For a rectangle \(R_i\) with horizontal length \(u_i\) and mark length \(v_i\), assigning its labels to \(r_i\) positions contributes \((X u_i)^{r_i}\) choices to leading order. Index coincidences account for only \(O_r(X^{r-1})\) tuples, and the rectangles are disjoint. Hence all mixed falling factorial moments for the rectangle counts tend, on a subinterval \(I\) of \(t\), to
\[
           \int_I\prod_i\bigl(|R_i|\,t^{-e}\bigr)^{r_i}\,dt .
\]
These are the moments of the claimed mixture of independent Poisson variables. The bounded conditional means give a moment-determinate limit (its multivariate moment generating function is finite everywhere); the method of moments proves the stated convergence. Taking the whole horizontal interval and the mark range \([-\lambda,\lambda]\) gives the unmarked formula. None of these error estimates resolves the microscopic interval corresponding to one fixed nonzero \(c\).

## Growing shift windows: relative vacancy and a Gaussian count

Keep the same prime scale and put \(Z_p=\#\{X<n\le2X: |c_{p,n}|\le\lambda P^e/X\}\). Write \(B=(\log P)^3/(\log((2X)!))^2\).

* Uniformly for \(\lambda\ge1\), \(\lambda^2=o(X)\), and \((\lambda+\log\log X)^2\log X=o(B)\), the fraction of primes with \(Z_p=0\) is
\[
       (1+o(1))\int_1^2 \exp(-2\lambda t^{-e})\,dt .
\]
For example this allows \(\lambda=X^\gamma\) with any fixed \(\gamma<\min(1/2,3\epsilon/2)\).
* If \(\lambda\to\infty,\ \lambda=o(X)\), and \((\lambda+(\log\log X)^2)\log X=o(B)\), then jointly with \(t=p/P\),
\[
       \frac{Z_p-2\lambda t^{-e}}{\sqrt{2\lambda t^{-e}}}
\]
converges to a standard normal independent of \(t\). This includes \(\lambda=X^\gamma\) for fixed \(0<\gamma<\min(1,3\epsilon)\).

Both statements concern shift budgets growing with \(P\), not fixed shifts. The first is a relative asymptotic even when the vacancy probability tends to zero.

### Uniform cluster comparison

Freeze a \(t\)-bin endpoint and write \(p_0=2\lambda t^{-e}/X\) for the length of the circle test interval, and \(u=C_e\lambda/X\) with a sufficiently large fixed constant. Retain the cluster definition above with gap \(G\), but allow \(G\) to grow. For a cluster \(C\) of size \(k\), write \(\mu_C\) for its one-phase measure. The component argument gives \(\mu_C\le u^k\). In addition, for \(k\ge2\),
\[
                      |\mu_C-p_0^k|\ll u^k/\lambda, \tag{3}
\]
absorbing a fixed factor per step into \(C_e\); equality holds for singletons. At multiplier \(K_i\), intersecting any previous interval with the new test differs from \(p_0\) times its length by at most \(2p_0/K_i\): completed periods average exactly, leaving at most two partial periods. The number of previous components is at most \(C_e^{\,i}p_0^{i-2}K_{i-1}\) by the component induction, since \(p_0K_i/K_{i-1}\gg_e1\). Thus the preceding error is \(O(C_e^{\,i}p_0^i/\lambda)\) by \(K_i/K_{i-1}\ge X\). Telescoping proves (3).

For all subsets of size at most \(R+1\), use the preceding Fourier proof with each cutoff on the order of \(K_j X^{C R}\) and sufficiently small ramp widths (or Fejér enlargements). Choose \(G\) a sufficiently large constant times \(R\). The sum of the spans of the clusters of any such tuple is \(O(RG)\), so \(\sum_j\log K_j=O(RG\log X)\). All Fourier coefficient costs are therefore \(\exp(O(R^2\log X))\), and the largest nonzero factorial phase still dominates the earlier clusters. When \(R^2\log X=o(B)\), the actual subset probabilities, normalized within a \(t\)-bin of width comparable to \(1/X\), differ from the products of ideal cluster measures by
\[
 O(X^{-10R}+\exp(-c B+O(R^2\log X))) .
\]
The short-interval prime number theorem supplies the bin counts, since its prime interval has length \(P/X=P^{1-o(1)}\). The normalization cost is absorbed in the stated Fourier error. The sum of these errors over all subsets of size at most \(R+1\) is negligible even relative to \(\exp(-C\lambda)\) in the vacancy argument below.

### Vacancy by a signed cluster recurrence

Let \(F_i\) be the ideal inclusion-exclusion sum over subsets of the first \(i\) rows, with each cluster assigned weight \(w_C=(-1)^{|C|}\mu_C\). Put \(F_i=1\) for \(i\le0\). Grouping by the last cluster gives the exact recurrence
\[
 F_i=F_{i-1}+\sum_{\max C=i}w_C F_{\min C-G}.
\]
The sum runs over connected clusters in the gap rule. A cluster of size \(k\) ending at \(i\) has at most \(G^{k-1}\) possibilities. If the weights were \((-p_0)^{|C|}\), the recurrence would give \((1-p_0)^i\), since each subset then has precisely its independent weight.

Write \(b=1-p_0\) and compare successive ratios \(F_i/F_{i-1}\) to \(b\). A term of size \(k\) uses a product of at most \(Gk\) preceding inverse ratios. As long as the preceding ratios are \(1+O(u)\), this product is \(\exp(O(Gku))\); replacing those ratios by \(b\) changes the product by \(O(Gk\,\Delta_i\exp(O(Gku)))\), where \(\Delta_i=\max_{l<i}|F_l/F_{l-1}-b|\). The weight changes from (3), beginning at \(k=2\), total \(O(Gu^2/\lambda)\). The inverse-ratio changes total \(O(Gp_0\Delta_i)\) after summing the geometric series in \(Gu\). With \(R=\lceil K(1+\lambda)+\log\log X\rceil\), for a sufficiently large fixed \(K\), \(Gu=o(1)\) by \(\lambda^2=o(X)\). Induction now yields positive ratios \(b+O(Gu^2/\lambda)\). Summing logarithms gives
\[
 \log F_X = X\log(1-p_0)+O(G\lambda/X)
             =-2\lambda t^{-e}+o(1).
\]
The absolute ideal inclusion-exclusion tail from orders at least \(R\) is at most \(\sum_{k\ge R}(Xu)^k/k!=o(e^{-2\lambda})\), by the choice of \(K\) and the added \(\log\log X\). Bonferroni brackets the actual vacancy by the adjacent finite sums; their Fourier comparison to the ideal sums is accurate to \(o(e^{-2\lambda})\). Throughout a \(1/X\)-width \(t\)-bin the target exponents differ by \(o(1)\) in the vacancy exponential. Monotone bracketing at the endpoints, the uniform bin prime counts, and a relative Riemann sum give the asserted integral.

### Gaussian counts by the same recurrence

At a frozen endpoint put \(\mu=Xp_0\) and for a fixed real \(v\) let \(z=e^{iv/\sqrt\mu}-1\). Use the cluster sums with complex weights \(z^{|C|}\mu_C\) and compare to the independent weights \((zp_0)^{|C|}\). Now the activity is \(u'=O_v(\sqrt\lambda/X)\). Take \(R=\lceil K\sqrt\lambda+\log\log X\rceil\), \(G\asymp R\). The same ratio induction in a complex neighborhood of 1 gives error \(O(G(u')^2/\lambda)\) per step, because (3) still contributes its extra \(1/\lambda\). Summed over \(X\) steps the error is \(O(G/X)=o(1)\), and the ideal generating function equals \((1+zp_0)^X(1+o(1))\). Its absolute truncation tail is bounded by \(\sum_{k>R}(C_v\sqrt\lambda)^k/k!=o(1)\) for sufficiently large \(K\).

For the actual generating function, Taylor expansion along the segment \(1+s z,\ 0\le s\le1\), has remainder at most \(|z|^{R+1}\binom{Z_p}{R+1}\) because \(|1+s z|\le1\). The one additional factorial moment bound gives a negligible expectation for this remainder, with the same choice of \(R\); the Fourier comparison applies since \(R^2\log X=o(B)\). Therefore the centered characteristic function is
\[
 e^{-iv\sqrt\mu}(1+zp_0)^X+o(1)\longrightarrow e^{-v^2/2}.
\]
The binomial second-order error is \(O(p_0)=o(1)\). On \(t\)-bins of width comparable to \(1/X\) the frozen and actual means differ by \(o(\sqrt{\lambda})\). By the single-phase estimate the expected number of rows whose threshold test differs between bin endpoints is \(O(\lambda/X)+o(1)\), so replacing the fixed endpoint by the actual \(t\) does not change the limit. Uniform bin counts finish the joint convergence.
