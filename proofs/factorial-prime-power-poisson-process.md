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
