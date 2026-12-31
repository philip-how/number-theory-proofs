# Eventual exact shifted-power kernel injectivity in rank-one ideal directions

*AI-assisted partial theorem, 31 December 2026. Independently checked. This controls actual parity kernels, not fixed-shift squarefree infinitude.*

## Main theorem
Fix integers a≥2 and c≠0, signed. For rows a^n+c>0 put a^n+c=D_n y_n², D_n positive squarefree, y_n≥1. Suppose that the vector of valuations (v_ℓ(4|c|))_(ℓ|a) is a rational scalar multiple of (v_ℓ(a))_(ℓ|a). This includes every prime-power base with every fixed nonzero signed shift (no coprimality required), and every odd base with c coprime a.

Then for every sufficiently large n<m, equality D_n=D_m is impossible if the orientations of base primes in the two norm-one elements agree up to simultaneous conjugation. The exact meaning of orientation is given below. In particular:
- For every prime-power base a and every signed c≠0, the positive squarefree kernels D_n are pairwise distinct for all sufficiently large n.
- For any odd base with gcd(a,c)=1, every D occurs at most 2^{ω(a)-1} times among all sufficiently large n.
- More generally the orientation bound also holds whenever the proportionality hypothesis above holds.
The proof is unconditional. The earlier local exponential-gap theorem is upgraded to eventual exact injectivity; the global uniform S-unit multiplicity theorem is not needed.

No fixed-shift squarefree-infinitude claim: fresh parity kernels can occur at every nonsquarefree row.

## Unified normalized element
Let A=a^n, K=Q(sqrt(cD_n)), and
U_n=(A+2c+2y_n sqrt(c D_n))/A.
The choice of positive square root for c>0 or positive imaginary square root for c<0 fixes a complex embedding in each common K. One has
U_n U_n^*=1,    U_n+U_n^-1=2+4c/A,
where * means reversing the radical (the quadratic conjugation when K is quadratic, and the rational inverse expression if K=Q). The verification is by (A+2c)^2−4cD_n y_n²=A². Thus U_n is an S-unit, S the rational prime support of a, and in a quadratic K its norm is one. Indeed U_n and inverse have algebraic-integer numerators and denominator A.

For c>0, U_n>1 and
L_n=log U_n=2 asinh(√c a^{-n/2})>0.
For c<0 and n sufficiently large, U_n lies on the upper unit semicircle and its chosen logarithm is
L_n=2i arcsin(√|c| a^{-n/2}).
The formulas follow from the trace above or by writing cosh(2 asinh x)=1+2x² and cos(2 arcsin x)=1−2x². In either case |L_n|≍_{a,c} a^{-n/2} strictly decreasing in n. Also h(U_n)≪_{a,c} n, since its finite denominators divide A, its degree is at most two, and its two embedding absolute values are bounded independently of n (in the positive case both are positive and near 1; in the negative case both have modulus 1). This remains true for a rational U_n.

## Exact finite valuations, without coprimality
Suppose K quadratic. For each ℓ|a and large n, v_ℓ(2+4c/a^n)=v_ℓ(4c)−n v_ℓ(a)<0. Since U_n has norm one, at an inert or ramified prime above ℓ its valuation would be zero, making its trace integral, contradiction. Thus ℓ splits. At the two primes above ℓ the valuations of U_n are opposite, and nonzero; their absolute value equals n v_ℓ(a)−v_ℓ(4c), because the valuation of the trace U_n+U_n^-1 at either degree-one prime is the smaller of the opposite valuations. By orientation we mean the prime with positive valuation (one of the two). Reversing U_n replaces all orientations by their conjugates, and changes the logarithm sign. No valuations outside a occur.

Put e_ℓ=v_ℓ(a) and f_ℓ=v_ℓ(4c). By hypothesis f_ℓ/e_ℓ=λ independent of ℓ. Write λ=b/d in lowest terms (d>0,b≥0), and r_j=dj−b. Since d divides each e_ℓ, the oriented exponent n e_ℓ−f_ℓ=(e_ℓ/d) r_n. Thus for every member of one aligned orientation, (U_j)=J^{r_j} in the fractional ideal group, with the same norm-one oriented ideal
J=∏_(ℓ|a)(p_ℓ/pbar_ℓ)^{e_ℓ/d}.
For large j, r_j>0, increasing, r_j≍_a j (constants may depend on fixed a,c).

Suppose n<m with same D and aligned orientations. They have identical K. Replace U_m by inverse if necessary to align orientations, so its log becomes σ_m L_m, σ_m=±1; take lower row sign +. Then
W=U_m^{r_n}/U_n^{r_m}
is a global unit of K. Its logarithmic magnitude/argument difference is
F=r_n σ_m L_m−r_m L_n.
This number is nonzero and satisfies |F|≤C_{a,c} m a^{-n/2}, because |L_n|>|L_m| and r_m>r_n>0; L_n,L_m lie on the same positive real or positive imaginary ray before the sign choice.

## Real case c>0
W is positive, norm-one, so W=ε^j for some integer j, where ε>1 is a fundamental unit (possibly norm −1 but then the exponent is even). Write R=log ε≥log((1+√5)/2). The logarithmic equality is exact:
r_n σ_m L_m = r_m L_n+jR.
Since F≠0, j≠0. Therefore
1≤|j|≪_{a,c} (m/R) a^{-n/2},
and in particular m/R≫_{a,c} a^{n/2}.                       (1)

The right side r_m L_n+j log ε is a nonzero real linear form in two algebraic logarithms, of absolute value r_n |L_m|≪_{a,c} n a^{-m/2}. Use the weighted form of Matveev Corollary 2.3 (E.M. Matveev, Izv. Math. 64:6 (2000), 1217–1269, equation (1.3) p1218 and Cor.2.3 p1219, DOI 10.1070/IM2000v064n06ABEH000314). Its logarithmic-height parameters may be chosen A_1=C_{a,c} n for U_n, A_2=C R for ε, because h(ε)=R/2 and R bounded below. Order ε last. Then the weighted coefficient parameter is
B=max(1, r_m A_1/A_2, |j|) ≪_{a,c} 1+ mn/R,
using the bound on j from (1). Corollary 2.3 holds for arbitrary nonzero forms with these weighted parameters (no multiplicative-independence assumption). Comparing the lower bound −C A_1 A_2 log(eB) for log absolute value with the upper bound log(C n)−(m/2)log a, and absorbing log n=O(m) with a sufficiently large initial n, gives
m ≪_{a,c} n R log(2+ mn/R).
Set x=m/R. If x≤1 this already contradicts (1) for large n; otherwise x≤C n [log(2+n)+log x]. Equivalently z=x/n satisfies z≤C log(2+n² z), so z=O(log(2+n)) by absorbing C log z into z/2 for large z. Thus x=O(n log n), contradicting (1) for all sufficiently large n. All constants uniform in varying K, since degree two and fixed a,c are the only fixed logarithmic-bound constants.

## Imaginary case c<0
Here W is a root of unity of order dividing w=|O_K^×|∈{2,4,6}. Since exp(F)=W, F=2π i j/w for an integer j. The nonzero F gives j≠0 and
m≫_{a,c} a^{n/2},     |j|≪_{a,c}m a^{-n/2}.
The exact logarithmic relation becomes
w r_n σ_m L_m = w r_m L_n +2j log(-1),
where log(-1)=iπ. Apply complex Matveev Corollary 2.3 to the nonzero form on the right, with A_1=C_{a,c}n, A_2=π, coefficients O_{a,c}(m), and degree two. Its unweighted parameter suffices to give
m≪_{a,c} n log(2m).
Hence m=O(n log n), contradicting the exponential lower bound. The same eventual injectivity follows.

## Degenerate K=Q
This can occur only for c>0. The rational S-unit U_n>1 has inverse also rational. Since its sum with inverse has negative valuation at each base prime, its rational valuations are exactly ±(n e_ℓ−f_ℓ), by the same trace-minimum argument. Partition by the vector of valuation signs up to reversal. If two rows align, U_m^{r_n}/U_n^{r_m}=1 (positive rational unit), but its logarithm F is nonzero as above. Thus no aligned duplicate even here. For prime-power a there is only one orientation class, and for any a there are at most 2^{ω(a)-1}.

## Actual square-divisor consequence
If z²|a^n+c and its actual cofactor is T=(a^n+c)/z², the parity kernel of T is D_n. Thus in every prime-power base and for every fixed signed c, beyond one finite threshold all actual cofactors from different rows, ranging over every possible square divisor z², have different parity kernels. A bank of B parity kernels can cover at most B such rows over all arbitrarily large exponents, not merely in exponential-gap intervals. This is a genuine unrestricted-height shared-cofactor exclusion, but no restriction on wholly fresh kernels, so no Erdős #1102 closure.

## Source verification and relation to earlier notes
The weighted logarithm parameter is explicitly preserved in the general case in primary Matveev p1218: https://m.mathnet.ru/links/99d5f9a0c7b2d21034ac5e3ed959c9f4/im314_eng.pdf#page=2 ; its complex/nonzero form Corollary 2.3 is at https://www.mathnet.ru/links/11696330cc866d273c92c771a63da235/im314_eng.pdf#page=3. The argument does not require a uniform bound on the regulator. Previous published odd-c same-kernel rigidity used norm elements in Q(sqrt(2^{n mod2}D)) and a polynomial comparison range, plus prime-power c; the present proof uses the different field Q(sqrt(cD)) and rank-one ideal direction, giving eventual global injectivity for every signed c and every prime-power base.
