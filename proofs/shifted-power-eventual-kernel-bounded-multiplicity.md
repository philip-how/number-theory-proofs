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
