# Eventual at-most-three kernel multiplicity per orientation in arbitrary bases

Companion to [eventual exact injectivity in rank-one directions](shifted-power-eventual-kernel-injectivity.md). This handles the remaining nonproportional valuation vectors, including general mixed even bases.

*AI-assisted partial theorem, 31 December 2026. Independently checked. This controls actual parity kernels, not fixed-shift squarefree infinitude.*

## Statement
For any fixed a≥2 and signed c≠0, among sufficiently large n with a^n+c>0, each positive squarefree kernel D occurs at most 3·2^{ω(a)} times. More precisely each orientation of base primes in the normalized norm-one element U_n permits at most three rows in a given field. If any three aligned rows n_1<n_2<n_3 share D, then
n_1 n_2 log(2+n_1 n_2) ≫_{a,c} a^{n_1/2};
in particular n_2 is necessarily exponentially large in n_1 (e.g. n_2>a^{n_1/4} for sufficiently large n_1). The proportional rank-one case is much stronger, at most one per orientation up to conjugation, as in the companion note. No coprimality requirement.

This replaces the general uniform S-unit multiplicity constant by a much smaller eventual constant. It gives a global actual cofactor parity-kernel bank exclusion with multiplier 3·2^{ω(a)}, but does not exclude fresh singleton owners.

## Normalized setup and affine ideal vectors
Use U_n=(a^n+2c+2y_n sqrt(cD))/a^n in a fixed embedding of the common K=Q(sqrt(cD)) as in the rank-one note. For quadratic K, every base prime splits for sufficiently large n and the valuations at the oriented prime and its conjugate are opposite, with absolute value n v_ℓ(a)−v_ℓ(4c). For positive c the chosen logarithm L(n)=2 asinh(√c a^{-n/2}) is positive real; for negative c it is 2i arcsin(√|c| a^{-n/2}) on the positive imaginary ray. Both magnitudes are ≍_{a,c} a^{-n/2}, strictly decreasing and strictly convex for real n beyond a fixed threshold: derivative of asinh is (1+x²)^-1/2, derivative of arcsin is (1−x²)^-1/2 with x=√|c| a^{-n/2}; second derivatives with respect to n are (log a)^2 x/[2(1±x²)^{3/2}]>0. The heights satisfy h(U_n)≪_{a,c} n as verified in the companion note.

Fix exact orientation (not up to conjugation) at all primes dividing a. Put e_ℓ=v_ℓ(a), f_ℓ=v_ℓ(4c), and J_1=∏_(ℓ|a)(p_ℓ/pbar_ℓ)^{e_ℓ}, J_0=∏_(ℓ|a)(p_ℓ/pbar_ℓ)^{-f_ℓ}. Then (U_n)=J_1^n J_0. No independence of J_1,J_0 is needed; in the nonproportional case they are independent, but the identities below hold regardless.

Suppose three rows n_1<n_2<m in this field, all with this exact orientation. The combination exponents
A=m−n_2, B=−(m−n_1), C=n_2−n_1
satisfy A+B+C=0 and A n_1+B n_2+C m=0. Hence
W=U_{n_1}^A U_{n_2}^B U_m^C
is a global unit. The corresponding logarithmic combination
F=A L(n_1)+B L(n_2)+C L(m)
is nonzero by strict convexity: for the common real/imaginary ray the positive scalar combination is (m−n_1)[(m−n_2)/(m−n_1)|L(n_1)| + (n_2−n_1)/(m−n_1)|L(m)| − |L(n_2)|]>0. Also |F|≪_{a,c} m a^{-n_1/2} by triangle inequality. The explicit coefficients A,B,C are each O(m).

## Real c>0: a uniform upper bound for every later row
The unit W is positive, so W=ε^j with fundamental ε>1, R=log ε bounded uniformly below; the exact equality F=jR has j nonzero. Consequently
m/R ≫_{a,c} a^{n_1/2},      |j|≪_{a,c} m a^{-n_1/2}/R.          (1)
Rearrange:
C L(m)=j log ε−A L(n_1)−B L(n_2).
This is a nonzero real logarithmic form of absolute value ≤C' m a^{-m/2}. Use the weighted Matveev bound (primary statement and choices in companion note) with three terms U_{n_1}, U_{n_2}, ε, parameters A_1=C_0 n_1, A_2=C_0 n_2, A_3=C_0' R, taking ε last. The degree is two; weighted B_0=max(1, |A|A_1/A_3, |B|A_2/A_3, |j|)≪_{a,c}1+m n_2/R. Nonzero form only is required, not independence. Thus
m ≪_{a,c} n_1 n_2 R log(2+m n_2/R).
Put x=m/R and z=x/(n_1 n_2). We have z≤C log(2+n_1 n_2² z). For z≥1, bound this by C(log(2+n_1 n_2²)+log z), absorb C log z≤z/2 for large z, and use log(2+n_1 n_2²)≪log(2+n_1 n_2). Bounded z are harmless. Hence
m/R ≪_{a,c} n_1 n_2 log(2+n_1 n_2).                    (2)
The bound is independent of the varying regulator, after dividing by R. Combining (1),(2) proves the asserted triple restriction.

If there were four rows n_1<n_2<n_3<n_4 beyond a sufficiently large fixed cutoff with same D and orientation, apply (2) to n_1,n_2,m=n_4. Apply (1) to n_2,n_3,m=n_4. They would imply
a^{n_2/2} ≪_{a,c} n_4/R ≪_{a,c} n_1 n_2 log(2+n_1 n_2) ≤ C n_2² log(2+n_2²),
impossible for all sufficiently large n_2. This proves at most three.

## Imaginary c<0
The unit W is a root of unity of order dividing w∈{2,4,6}. Therefore F=2π i j/w with integer j≠0, giving m≫a^{n_1/2}, |j|≪m a^{-n_1/2}. The nonzero complex form
w C L(m)=2j log(-1)−w A L(n_1)−w B L(n_2)
has coefficients O(m), height parameters O(n_1),O(n_2),π and degree two. Complex Matveev Cor.2.3 gives m≪n_1 n_2 log(2m), which implies m≪n_1 n_2 log(2+n_1 n_2) by the same elementary inversion. Four-row contradiction is identical, with R removed.

## Rational K and counting
K=Q can occur only for c>0. The rational U_n>1 has valuation at each ℓ∣a equal to ±(n e_ℓ−f_ℓ) by its negative trace valuation. Fix sign pattern. The same A,B,C combination produces a positive rational global unit, necessarily 1, but log F>0, so even three such rows are impossible. Thus this case satisfies the bound.

There are at most 2^{ω(a)} exact orientations, and a fixed D gives a fixed K, so the bound follows by pigeonhole. The finitely many early n are excluded by one cutoff depending only on a,c, because all estimates above are uniform over quadratic K, their ideal orientations and regulators, with degree two. No assumption that real or imaginary class number is small is used.

## Scope
For arbitrary square divisor z²|a^n+c, the corresponding cofactor T has parity kernel D_n, independent of z and its height. Therefore a bank of B actual cofactor parity kernels covers at most (3·2^{ω(a)})B rows beyond the fixed cutoff over all exponent ranges. For rank-one directions the preceding exact injectivity proof gives much smaller multipliers. Nothing here rules out an isolated square prime owner with a fresh parity kernel.


---

## Quadratic arbitrary-affine kernel multiplicity with signed orientation pairing

Combines the prior exact quadratic rank-one kernel separation, arbitrary affine three-row theorem, and the [full-independence argument](fixed-shift-higher-kernel-arbitrary-affine-multiplicity.md). New input is a signed three-row nonzero-log lemma allowing partition by orientation up to simultaneous conjugation, rather than exact orientation.

## Statement
Fix integer a≥2 and signed integer c≠0. For sufficiently large n, let D_n be the positive squarefree kernel of a^n+c. Each D occurs at most
2^{ω(a)} if c<0, and 3·2^{ω(a)−1} if c>0
times, uniformly in D. More precisely each orientation class UP TO simultaneous conjugation contains at most two rows in the imaginary case, at most three in the real case; every aligned row is multiplicatively independent modulo roots of unity in the relevant normalized S-unit group. If the finite valuation offsets are proportional to the base valuation vector, the earlier exact rank-one theorem gives the stronger one row per such orientation class, and exact eventual injectivity for all prime-power bases. No closure of fixed-shift squarefree infinitude follows.

## Setup and signed orientations
For common kernel D put K=Q(sqrt(cD)) and normalized element U_n=(a^n+2c+2y_n sqrt(cD))/a^n, with A^n+c=D y_n². All identities and height/local valuations from the earlier quadratic rank-one note apply. For a quadratic K each ell|a splits, valuations are opposite ±(n v_ell(a)−v_ell(4c)), nonzero for large n. For K=Q (possible only c>0) rational valuations similarly have these magnitudes. Thus at most 2^{ω(a)−1} orientation patterns up to reversing all orientations (one choice per prime). Within a common pattern, replace some U_n by inverse to align every finite valuation direction. The resulting elements V_n have finite ideal vectors n v_1+v_0, with v_1≠0, and principal logs L_n taking either sign of the original log.

For c>0 the original log is θ(n)=2 asinh(√c a^(-n/2))>0; for c<0 it is i θ(n)=2i arcsin(√|c| a^(-n/2)). In both cases θ real, positive, strictly decreasing, strictly convex for large real n, and θ(n)=K a^(-n/2)(1+O(a^(-n))) with K=2√|c|. After alignment L_n=σ_n θ(n) or iσ_n θ(n), σ_n∈{±1}. Heights O(n) and all embedding logs O(a^(-n/2)) uniformly remain true.

## Signed convexity substitute for every triple
For aligned n1<n2<m put d=n2−n1, e=m−n2, so both positive integers. The affine ideal directions cancel in the unit
W=V_n1^e V_n2^{−(d+e)} V_m^d.
Its chosen logarithm F=e L_n1−(d+e)L_n2+d L_m lies on the real ray or imaginary axis. We claim F≠0 for all sufficiently large n1 uniformly in d,e and signs.

Factor out i in imaginary case, and reverse all signs if necessary to make σ_n1=+1. If σ_n2=−1, the scalar e θ1+(d+e)θ2±d θ3 is positive because θ2>θ3. If σ_n2=σ_m=+1, strict convexity makes e θ1−(d+e)θ2+d θ3 positive. The only remaining pattern yields
F_scalar=e θ1−(d+e)θ2−d θ3.
For large n1, θ1/θ2≥(1/2)a^{d/2}, θ3/θ2≤1, so F_scalar/θ2≥e((1/2)a^{d/2}−1)−2d. For every sufficiently large d this is positive, uniformly e≥1. For d in the remaining fixed finite set, ratio θ1/θ2≥1+δ_a for some fixed δ_a>0 and all sufficiently large n1, so the same expression is positive whenever e sufficiently large. Thus only a finite set of pairs d,e remains.

For these fixed gaps, expand θ(n)=K a^(-n/2)+K_3 a^(-3n/2)+O(a^(-5n/2)), where K>0 and K_3 is nonzero (negative for asinh, positive for arcsin). The coefficient at any rate λ in the bracket combination e θ(n)−(d+e)θ(n+d)−d θ(n+d+e) is, up to the expansion coefficient, e−(d+e)e^(−λd)−d e^(−λ(d+e)). Multiplying this by e^(λd)>0 gives f(λ)=e e^(λd)−(d+e)−d e^(−λe), strictly increasing because f'=ed e^(λd)+de e^(−λe)>0. If f((log a)/2)≠0 the leading term is nonzero; otherwise f(3(log a)/2)>0 so the next nonzero Taylor coefficient yields the result. Finite gaps give a uniform cutoff. This proves F≠0 even with mixed signs.

## Exponential triple gap via actual small unit
Use same argument as higher affine theorem, replacing q by2. For N=a^(-n1/2), |F| and all embedding absolute logarithms of W are O(m N), hence h(W)=O(mN). If c>0, F nonzero real implies W≠1 and integral Norm(W−1) forces mN≫1: otherwise all conjugates of W−1 would have modulus<1. If c<0, W is root of unity in quadratic imaginary field; F a nonzero chosen logarithm of such a unit has modulus at least 2π/6, so again mN≫1. In rational K the positive unit W would be1, contradicting nonzero real F directly (thus no triple at all there). In real/imaginary quadratic case apply Matveev II Cor.2.3 to
d L_m = F−e L_n1+(d+e)L_n2,
on U elements V_n1,V_n2 and actual W (possibly a root of unity or W=1 with nonzero log F, allowed by primary theorem). Choose last W parameter A_W=O(mN) with sufficiently large constant (valid since mN≫1), earlier A_i=O(n_i). Weighted B≪n2/N, log B≪n1+log n2. Comparing upper log|form|≤log(Cm)−(m/2)log a to lower −C n1 n2 mN (n1+log n2), obtain
1≪n1 n2 a^(−n1/2)(n1+log n2).
Therefore n2>exp(κ n1) with some fixed κ>0, uniformly for all sufficiently large aligned triples and mixed orientation signs, exactly as in the higher-affine proof.

## All rows independent, not only all but last
Use the audited S-unit lattice of integer finite valuations and arch log absolute values modulo torsion. For a quadratic field these arch vectors lie in dimension at most1 if real and are zero if imaginary; their finite vectors span dimension≤2. Thus row group rank≤3 real and ≤2 imaginary by discreteness. In rational K rank≤2. Uniform shortest-vector lower (finite coords integer or non-torsion real unit log≥absolute lower) and covolume/Cramer lemma of the higher-affine proof apply unchanged: any later row m dependent modulo torsion on independent earlier basis n1<...<nt has logarithmic relation K L_m=Σ b_i L_ni+2J log(-1), K>0, coefficients O(mP), P=∏n_i, and m≪P log(2P) by complex Matveev. The principal logs for inverses are just negatives for all large rows, so prior coefficient/winding and upper bound steps unchanged.

There is no paired dependence modulo torsion. If finite affine vectors v1,v0 independent, comparison of K(mv1+v0)=B(nv1+v0) gives K=B and m=n. If proportional, the fixed offsets at all base primes (nonzero valuations at each for quadratic K, or signed rational valuations for K=Q) are proportional to base valuation vector, so the earlier exact rank-one oriented separation theorem already forbids any two rows with aligned orientations (including conjugating either) on the same kernel. This handles possible imaginary logarithm winding for pair dependence. v1≠0 because there is at least one base prime and its normalized valuation grows linearly in n. Thus t=1 dependence impossible.

If t≥2, define earlier subform Λ0=Σ_{i<t} b_i L_ni+2J log(-1)=K L_m−b_t L_nt. The upper magnitude is O(mP a^(−n_t/2)). From m≪P log P and P≤n_t^t, log coefficient bounds are O(log n_t). If Λ0≠0, complex Matveev on the earlier t−1 logs plus log(-1) gives lower log|Λ0|≥−C P0 log n_t, P0=∏_{i<t} n_i≤n_{t−1}^{t−1}. But signed triple gap for n_{t−1}<n_t<m gives n_t>exp(κ n_{t−1}), making P0 log n_t=o(n_t), contradiction with upper −(n_t/2)log a+O(log n_t). Therefore Λ0=0 exactly, and earlier independent basis modulo torsion gives b_i=0 for i<t, J=0. The remaining pair relation K L_m=b_t L_nt is impossible by paired-dependence exclusion. Hence no dependent row at all, in every finite aligned subset beyond a uniform cutoff.

The count follows from rank bounds, multiplied by 2^{ω(a)−1} orientation classes up to conjugation. Infinite fibre would contain an oversized finite subset. All fields and signs covered, constants fixed a,c. This is a modest but exact improvement over 3·2^ω from the earlier quadratic arbitrary-affine theorem. No generic singleton or squarefree-infinitude conclusion.
