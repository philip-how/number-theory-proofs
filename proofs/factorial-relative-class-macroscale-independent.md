# Independent relative factorial classes at arbitrary distinct fixed macroscopic scales

1 January 2027. Uses only the top prime band of the factorial valuations, not joint reciprocal-phase equidistribution. Complements the local full-relative-rank and global pair-separation proofs: for fixed finite labels separated at scale X, even rationally related limiting indices give independent relative rational power classes. No individual shifted kernel lower bound or arbitrary owner exclusion.

Let X→∞, fix m≥1 and positive pairwise distinct real constants λ_1,...,λ_m. Let positive integers n_i=n_i(X) satisfy n_i/X→λ_i. For each i let c_i=a_i/b_i nonzero rational in reduced form, b_i>0, with
\[
 \sum_i\log(2+|a_i|+b_i)=o(X).
\]
Define actual relative rationals \(W_i=1+c_i/n_i!>0\), true for all sufficiently large X. The shifts may move and have height exp(o(X)); no divisibility or prime-shape constraint. Let k≥2 be ANY integer, possibly growing without bound.

**Theorem.** For all sufficiently large X, uniformly k, the relative rational classes \([W_i]\) have full rank in \((\mathbb Z/k)^m\): if \(\prod_i W_i^{e_i}\) is a rational kth power, then every integer e_i is divisible by k.

Proof: suppose not and reduce all exponents modulo k. Retain only active nonzero residue coefficients and let λ_M be the largest active limiting index. Write x=X/q for rational prime q. We find two fixed real x-intervals, with x>1/min_i λ_i, on which the sums of floor valuations of active labels differ by exactly e_M. Pick a positive prime integer a so large that a/λ_M>1/min λ_i and a exceeds every denominator of a rational ratio λ_i/λ_M for smaller active i. Such rational ratios are not integers (0<ratio<1). If the ratio is irrational, no integer multiple can be integral. If rational with reduced denominator d_i≥2, choose a prime a>d_i so d_i∤a. Thus at
\[
 x_0=a/\lambda_M
\]
the function floor(λ_M x) has its unit jump, but every smaller active floor(λ_i x) is continuous there. With finitely many active labels, choose compact intervals immediately to either side of x_0, avoiding all floor jump points and staying above 1/min λ_i. Their constant active floor vectors differ exactly by 1 in coordinate M. Hence their fixed sums Σe_i floor(λ_i x) differ by e_M nonzero modulo k; on at least one interval the sum is nonzero modk. This choice depends on the coefficient vector but the pair of intervals does not: there are only finitely many active sets and possible maximal active labels, so one may fix intervals for every such set beforehand, uniformly all k and all residue exponent choices.

For all sufficiently large X the actual finite-scale floor vectors
\[
 \left(\left\lfloor (n_i/X)x\right\rfloor\right)_{i\ {\rm active}}
\]
agree throughout those compact intervals with the limiting ones, by fixed positive distance from every integer jump. The corresponding prime interval \(q\in X/I\) has a fixed positive length proportional to X, lies below min_i n_i and satisfies q²>max_i n_i. For every such prime q avoiding all a_i,b_i, the factorial valuation is exactly floor(n_i/q), and the numerator b_i n_i!+a_i is q-unit. Thus
\[
 v_q\!\left(\prod W_i^{e_i}\right)=-\sum_i e_i\lfloor n_i/q\rfloor
\]
is nonzero modulo k on the chosen interval. By PNT its prime logmass is ≫X, while all shift factors together have logmass o(X). Some actual q remains, contradicting the kth-power relation. This proves the theorem.

If some limiting scales coincide, the same proof still shows that every relative class relation must have coefficient sum zero modulo k within EACH cluster of equal limiting λ: discard the clusters whose sums vanish (on fixed compact intervals away from all limiting floor jumps their members have identical actual floors), then choose largest remaining scale and its isolated jump. This does not by itself distinguish labels within a cluster of close indices; the separate local relative full-rank theorem handles small windows under its own quantitative conditions. No unsupported assertion that these two results combine to global independence for completely arbitrary clustered indices.

For k prime, when the scales are all distinct the relative radicals give compositum over Q(ζ_k) of exact degree k^m by ordinary Kummer independence and prime-to-k norm descent. In k=2 these are the actual twisted parity fields of the factorial shifts, regardless of repeated-owner profile. In any profile with repeated depths all multiples of k the relative class is that of the simple-factor part divided by the actual base; independence concerns those relative classes, not the simple-factor classes alone. It gives no arbitrary square-owner exclusion and no fixed-shift squarefree-infinitude theorem.
