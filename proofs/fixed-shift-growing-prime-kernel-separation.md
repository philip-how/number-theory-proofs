# Uniform growing prime exponents in fixed shifted-power kernel separation

Companion to [fixed-shift higher kernel injectivity](fixed-shift-higher-kernel-eventual-injectivity.md). Here the odd prime exponent q may grow with the smaller row.

## Statement
Fix dyadic base a=2^u≥2 and signed integer c≠0. Put κ=log(a)/40. For every sufficiently large n (cutoff depending only a,c), every m>n, and every odd prime q≤κ n/log n, the quotient (a^m+c)/(a^n+c) is not a rational qth power. This is simultaneous in all such m,q. For q=2 use the earlier fixed quadratic theorem. Thus if the ratio of two distinct sufficiently large dyadic shifted values is a rational perfect power of exponent k≥2, then every prime factor of k is >κ n/log n. In particular k is odd and grows with the smaller exponent. No assertion eliminating arbitrary growing exponents above the cutoff.

The same odd-prime conclusion holds for any fixed prime-power base a=p^u if p not congruent1 modulo q, with q=p covered by the fixed-exponent theorem at that one exceptional local characteristic. For arbitrary fixed p, the primes q with p≡1 modulo q are a finite exceptional menu and not included in simultaneous injectivity (their q-kernel multiplicity remains bounded by q). Every fixed k already has the bounds in the companion theorem.

## Uniform degree and archimedean estimates
Assume equal q-power kernels for rows n<m and q odd in the stated range, with q≠p. All notation and finite valuations from the companion theorem apply. The common Kummer field L has d=[L:Q]≤q(q−1)≤q². Rational ratio x_m/x_n forces orientation alignment because p not congruent1 mod q. Let R_j=u j−v_p(c) for j=n,m, so R_j positive, strictly increasing and ≍_{a,c}j independently of q. Then W=U_m^{R_n}/U_n^{R_m} is a global unit.

Put t_j=a^j/c, V=|t_n|^{-1/q}. For n large, log|t_n|≥(log a)n/2. As q≤κ n/log n, V≤n^{-20}; the analogous |t_m|^{-1/q}≤V. In every embedding, |τ(x_j)|=|1+t_j|^{1/q}≥(1/2)|t_j|^{1/q}, hence |τ(U_j)−1|=|1−τ(ζ_q)|/|τ(x_j)−1|≤8 |t_j|^{-1/q} for sufficiently large n. The constant is independent of degree and of q because |1−τ(ζ_q)|≤2. Principal logs satisfy |log τ(U_j)|≤16 |t_j|^{-1/q}. At the chosen embedding x_j real of fixed sign, the exact monotonicity of log|U_j| from the companion note holds for every ζ_q, independently of how close ζ_q is to1. Therefore F=R_n L_m−R_m L_n (L_j=log U_j) has nonzero real part, so W≠1.

At every embedding a logarithm F_τ of τ(W) satisfies |F_τ|≤C_{a,c} mV. Hence mV≥c_{a,c}>0 uniformly, since otherwise all conjugates τ(W)−1 would have absolute value <1, contradicting the nonzero integer absolute norm of W−1. As W is a global unit, h(W)≤C_{a,c}mV uniformly in q. Likewise h(U_n)≤C_{a,c} n: finite valuations are zero outside p, and at v|p absolute values ≤e_v R_n, so the normalized finite contribution to height is at most R_n log p using Σ_(v|p)e_v f_v=d. All archimedean contributions bounded by O(V). This is a uniform height bound with no dependence on q.

## Explicit weighted Matveev dependence
Use complex Matveev Corollary 2.3 with exactly two logs of algebraic numbers U_n,W, chosen L_n,F, and coefficients R_m,1. The primary theorem gives
log|Λ| > −C_1(2,2) d² A_1 A_2 log(ed) log(eB),
where C_1(2,2) is an absolute constant, A_j≥max(d h(α_j),|log α_j|,0.16), and B=max(1,max_j |b_j|A_j/A_last).
Set A_1=C n d and A_2=C' mV d with constants depending only a,c, chosen from the uniform height/log bounds and mV≳1. Ordering W last, B=max(1,R_m A_1/A_2,1)≪_{a,c} n/V, since R_m≪m. Thus
log(eB)≪ log n+(log|t_n|)/q ≪_{a,c} log n+n/q.
The nonzero form Λ=R_m L_n+F=R_n L_m has elementary upper bound
log|Λ| ≤ log(C n)−(log a)m/q + (log|c|)/q.
Since m/q≥n/q≥(log n)/κ and log a/κ=40, for all sufficiently large n the upper bound is ≤−(log a)m/(2q). Meanwhile the Matveev lower bound is at least
−C_{a,c} d^4 n mV log(ed)(log n+n/q).
Cancel m in the combined inequality and use d≤q²:
1 ≤ C_{a,c} q^9 n V log(2q)(log n+n/q).
For q≤κ n/log n≤n, RHS ≤C_{a,c} n^{11} log(2n)·V ≤C_{a,c} n^{-9}log(2n), contradiction for sufficiently large n. All choices of constants and lower cutoffs are independent of m,q in the advertised range.

Source: E. M. Matveev, Izv. Math. 64:6 (2000), equation (1.3) p1218 and Corollary 2.3 p1219, DOI 10.1070/IM2000v064n06ABEH000314; exact two-term complex bound with explicit dependence only C_1 on #logs and real/complex type and d² log(ed) factor: https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf#page=3 . The weighted parameter is primary p1218 as in companion notes. No Northcott lower bound depending on growing degree is used.

## Consequences and scope
If a perfect-power rational ratio has any small prime divisor q of its power exponent, then it is a qth power, excluded as above. For dyadic families the parity result excludes q=2 and all odd primes in the growing range; for fixed p other than 2, finite exceptional q|p−1 remain.

If the reduced denominator of the ratio is greater than 1, and the ratio is a qth power, then the smaller shifted value has a divisor that is a nontrivial qth power; in particular some valuation is at least q>κ n/log n (dyadic case). This is a necessary condition only, not an exclusion of integer perfect-power ratios or very high prime depths. In particular fresh square-owner kernels are still unconstrained. No fixed-shift squarefree-infinitude theorem is claimed.
