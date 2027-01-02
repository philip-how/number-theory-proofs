# Unconditional arbitrary-support rational graph census at actual exponential square owners

2 January 2027. This removes the residual/support restriction from the counting of each rational graph, at high logarithmic prime heights. In particular it can replace the Matveev root-band count in the earlier elementary near-smooth determinant theorem. It is not a generic square-owner graph-production theorem.

## 1. Statement

Fix b≥2, c≠0 and a in Z, maximum degree d, and 0≤ρ<1. For each R→∞ take an arbitrary nonconstant rational function f=A/B of numerator and denominator degrees ≤d, with any rational coefficient heights. Count actual distinct exponents n∈(R,2R] with a prime p satisfying

    p²|b^n+c,   log p≥δ R^(1−ρ),   b^n=f(p−a),

where δ>0 is fixed. On the original fixed rational graph each prime p determines at most one exponent n because b^n is injective. The count is

    O_(b,c,a,d,δ,ρ)(R^((3+ρ)/4)).                 (1)

No bad-support bound on the rational function is assumed. If the logarithmic prime cutoff is instead δR/(log R)^K, one obtains O(R^(3/4)(log R)^(K/4)). Constant rational functions account for at most one exponent, separately. The theorem uses only elementary interpolation, local polynomial arithmetic, and a bounded-dimensional analytic inverse function expansion about 1.

## 2. Nearest real centers and critical distance bands

Write y=p−a, an integer positive for all sufficiently large R. Since p²≤b^n+|c|, y≤exp(C_b R). Cancel common factors of A,B. Write f(y) as a constant times a product over its distinct finite zeros/poles α, with nonzero signed multiplicities m_α and ∑|m_α|≤2d. Consider all centers consisting of 0 and Re α. Assign y to one nearest center u. There are at most 2d+1 choices and finitely many tie conventions. Discard y=u if this happens for an integer, and y at distance <1/2 from u; at most one integer per center, contributing at most one exponent each. For the rest set t=|y−u|≥1/2 and fix the sign y=u+ε t (ε=±1). Nearestness, including comparison to 0, gives t≤y. For every root/pole α,

    max(t, |α−u|/2) ≤ |y−α| ≤ t+|α−u|.           (2)

Indeed |y−α|≥|y−Re α|≥t, and the triangle inequality then gives |α−u|≤|α−y|+t≤2|α−y|.

Choose W=R^((3+ρ)/4). For each fixed center and sign, declare critical the bands

    |log t−log |α−u|| ≤ W          (|α−u|>0).

Within any such band, (2) shows for every other root/pole β that log|y−β| differs between two candidates by at most 2W+O(1): both are within O(1) of max(log t,log|β−u|). The constant leading coefficient of f cancels. Thus log|f(y)| has spread O_d(W), and powers b^n supply O_(d,b)(W) distinct exponents. There are O_d(1) center/sign/band combinations, so the total critical count is O_d,b(W). This step does not depend on coefficient heights and handles complex or clustered roots.

## 3. Stable inverse Laurent expansion

Outside critical bands there are O_d(1) stable intervals of log t for each center and sign. Transform each root to ρ_α=ε(α−u). On one stable interval the roots split into fixed small and large sets, with |ρ_small|/t≤exp(−W), t/|ρ_large|≤exp(−W); zero roots are small with ratio zero. Factor

    b^n = K t^e · ∏_small(1−ρ_α/t)^(m_α) · ∏_large(1−t/ρ_α)^(m_α),        (3)

where e=∑_small m_α is an integer with |e|≤d (each sign multiplicity total ≤d). Constants from the large factors and orientation are in K. All factors combine to a real number within O_d(exp(−W)) of 1, since conjugate roots are paired, and thus K is positive whenever this interval has any solutions. If e=0, log b^n differs from log K by O_d(exp(−W)); at most one exponent.

For e≠0 put z=(b^n/K)^(1/e)>0. Then t/z=1+O_d(exp(−W)), and introducing variables s_α=ρ_α/z for small roots and s_α=z/ρ_α for large roots, the equation for U=t/z is

    U^e ∏_small(1−s_α/U)^(m_α) ∏_large(1−s_α U)^(m_α)=1.

This is analytic in U near 1 and s near 0 (negative exponents give no poles there), and derivative at (1,0) is e≠0. There is a holomorphic branch U(s) with U(0)=1, unique near 1. A common positive polydisc radius and a common bound for this branch exist depending only on d, since the number, multiplicities, split of variables and nonzero e range over finitely many possibilities. Cauchy estimates of the multivariate Taylor series (there are ≤2d variables) give, for total degree cutoff M and |s_α|≤2 exp(−W), a uniform remainder ≤exp(O_d(M+1)−(M+1)W). Each monomial in the truncated series, multiplied by z, is a constant times an integer power of z with exponent from 1−M through 1+M. Therefore y=u+ε t is approximated by a fixed Laurent polynomial in z

    y=P(z)+O_d(exp(C_b R + O_d(M+1)−(M+1)W)),       (4)

using z≍t≤exp(C_b R). Its coefficients may be arbitrary complex or real; neither their heights nor algebraicity is needed. Take M=ceil(C R/W), with C a sufficiently large fixed constant depending on b,d so the error in (4) is ≤exp(−10 C_b' R) for any required fixed C_b'. This is possible since W→∞ and M=o(R).

For each fixed residue n modulo |e|, z is a fixed positive constant times b^m or b^(−m), where n=n_*+|e|m. Consequently (4) gives a Laurent polynomial in b^m with exponents between −D and D for D=M+2. The constant u is simply the degree-zero coefficient.

## 4. Short block interpolation makes an exact inverse graph

Partition (R,2R] into integer blocks of width H=max(1,floor(κ R/D²)), with sufficiently small fixed κ>0. Since ρ<1, M≍R^((1−ρ)/4) and H→∞. For one block and a fixed residue n modulo |e| in this interval, shift to the first integer n0 in the block with that residue, and put

    m=(n−n0)/|e|≥0,   T=b^m≤b^H.

The approximation now has a fixed Laurent polynomial in T (possibly absorb negative shift/sign into coefficients), degree range [−D,D]. Multiply by T^D. The actual integer Z=T^D y is approximated by a polynomial of degree ≤2D to error ≤exp(−10 C_b' R+D H log b). If ≤2D distinct exponents occur, the block is already bounded. Otherwise choose 2D+1 distinct T among candidate exponents, and interpolate their exact integer Z values by a rational polynomial Q(T) of degree ≤2D. Each Lagrange denominator and their common Vandermonde denominator have absolute value ≤exp(O_b(D²H)), since all distinct T are positive integers ≤b^H. At any candidate T the Lagrange basis values have absolute value ≤exp(O_b(DH)) using numerator factors ≤b^H and nonzero integer denominators ≥1. Thus the interpolation of the errors is ≤exp(−10 C_b' R+O_b(DH)), and

    |Q(T)−T^D y| < exp(−O_b(D²H))

with the implicit constant chosen to dominate the actual Vandermonde denominator bound by at least one. This follows by taking κ sufficiently small and C in the preceding step sufficiently large (fixed constants). Because the difference is rational with denominator dividing the fixed Vandermonde integer, it must vanish identically at every remaining candidate T. This yields an exact inverse graph on the block:

    p = y+a = P_0(T)/(D_0 T^D),

with P_0∈Z[T] degree ≤2D, D_0 positive integer. Cramer's rule or the explicit Lagrange formula gives log D_0 and log coefficient maximum of P_0 bounded by O_b,a(R +D²H+D log D)=O_b,a(R): the data integers Z have log size O_b(R+DH), and interpolation determinants have O_b(D²H +D log D) logarithmic size. This logarithmic coefficient bound is independent of the original rational function f.

## 5. Exact square marker on the inverse Laurent graph

On the same block actual square contact says p² divides

    C_0(T)=b^n0 T^|e|+c.

Its degree is bounded by d and log coefficient height O_b,c(R). It is separable because c≠0. Divide any integer content out of C_0 (bounded by |c|), and take a primitive polynomial gcd G of C_0 and P_0, with primitive coprime remaining factor J=C_0/G up to constants. All content factors of C_0 are fixed divisors of c; p tends to infinity. If both factors nonconstant then gcd(G,J)=1 as C_0 is separable. They have log coefficient height O_b,c,d(R) by standard elementary integral factor bounds (Mahler measure, or roots and a binomial coefficient bound). At an actual large p, either p divides the fixed nonzero resultant Res(G,J) (if both nonconstant), or p divides exactly one evaluated factor of C_0 to depth ≥2. If it divides G to depth ≥2, then p²|P_0(T), since G is primitive and divides P_0 integrally by Gauss's lemma. But P_0(T)=D_0 T^D p, and p∤T (p>b), so p|D_0. If p divides J, then since p|P_0(T) and J,P_0 are coprime, p divides the fixed nonzero Res(J,P_0). Interpret constant factors by omitting irrelevant resultants; if G or J constant the respective branch is absent. P_0 is nonzero because actual p>0. The total logarithmic mass of these fixed nonzero integer markers is O_b,c,a,d(D R) by the Sylvester determinant height bound: one degree ≤d, the other O(D), both coefficient log heights O(R), and factorial loss O(D log D)=o(R) or absorbed. Hence there are O_(b,c,a,d,δ)(D R^ρ) distinct primes p in this block at log p≥δ R^(1−ρ).

Because the original forward graph b^n=f(p−a) is fixed, each allowed prime p determines at most one original exponent n, regardless of native or ordinary status. The inverse graph does not enlarge the candidate set. Hence the distinct-prime marker count is also a distinct-row count.

There are O_d(1) centers, signs, stable intervals and residues, and O(1+R/H)=O(D²) blocks, each with O(D R^ρ) rows (including blocks with fewer interpolation points). The total is O(D³ R^ρ)+O(W). With W=R^((3+ρ)/4) and D=O(R/W), both are O(R^((3+ρ)/4)). For log p≥δR/(log R)^K, use W=R^(3/4)(log R)^(K/4) and the same proof, replacing R^ρ by (log R)^K in the block prime count. No external unit theorem is needed.

## 6. Application to near-smooth determinant graph production (exponential native heights)

For native p²|2^n+1, n∈(R,2R], log p≥δR, put X=2^n, Y=p−1, x=log X, y=log Y. Suppose Y=t V, rad(V)≤R^γ, and log t≤θ y. Keep the original elementary determinant theorem's D=2J+1 coordinates z_0j=((−Y)^j−1)/p for 1≤j≤J; z_1j=(−X(−Y)^j−1)/p for 0≤j≤J. Choose any fixed integer J≥2 satisfying

    (J+1)−1/θ_0−J² θ>0,      where θ_0≤y/x

uniformly in the sector (for the height floor alone take any θ_0<δ/(2 log 2)). The actual finite valuation forms in that theorem give total unnormalized logarithmic upper sum

    x−(J+1)y+J² log t+O_J(1),

as can be checked directly: arch coordinate sum (J+1)x+(J²−J−1)y+O_J(1); finite zero differences and one differences and cross term give at most −J x−J² log V. The strict inequality above leaves a uniform negative margin ≫R; the normalization and fixed grid determinant argument from shifted-power-square-owner-elementary-determinant-height-gap.md now apply verbatim with sufficiently fine constant mesh 1/O(J²|S|). In particular each radical U produces O_b,J((1+ω(U)) J²(C_b J)^ω(U)) proper rational subspaces across the fixed number of normalized height bands. For fixed J and U≤R^γ this is R^o(1), since primorial growth gives ω(U)=O(log R/loglog R). The one-variable relations are A(Y)X+B(Y)=0 with degrees ≤J, not both zero. Fixed common roots or zero coefficient polynomials give O(J) possible primes, and the remaining rational graph cases are covered unconditionally by Sections 1–5 with ρ=0. There is no coefficient-height or residual-prime-support condition at that step. Summing over U≤R^γ proves

    #{native prime ranks with these predecessors} ≤ R^(γ+3/4+o(1)).       (5)

Thus every γ<1/4 gives density zero among prime ranks. For heights near the square-root scale y/x≈1/2, J=2 yields allowed omitted log fraction θ<1/4 (strictly inside the endpoint). More generally any θ>0 satisfying the displayed strict inequality is permitted, even if log t is a positive constant fraction of R and t has completely arbitrary prime support. This is substantially broader than a residual exp(R^δ') with fixed δ'<1. It remains a large retained smooth predecessor profile, not an exclusion of arbitrary native depth-two owners.


## 7. Subexponential-height residual improvement

The same replacement also gives a separate quantitative tradeoff in the polynomial-gap setting of the published determinant theorem. Assume log p≥δ R^(1−ρ), 0<ρ<1/2, rad(V)≤R^γ, ω(V)≤k fixed, and log t≤c_0 R^(1−2ρ), with a sufficiently small positive fixed c_0 depending on the base and δ. Use the original dyadic log-height slices and J=max(4,ceil(K_b R/L)) for y∈[L,2L]. Then Jy≥4x, J=O(R^ρ), and the omitted valuation loss J² log t is at most O_b,δ(c_0 R). The other O(J² log R) loss is o(R), so the strict margin and original grid argument still hold. Per radical and slice the number of graphs is O((1+k)J²(C_b J)^k), and common-root fixed-p branches have at most J primes (each determines a native row). Applying (1) to each of the remaining rational graphs gives distinct native row count

    R^[γ+3/4+ρ(k+9/4)+o(1)].                       (6)

This is density zero among prime rows whenever the displayed exponent is <1; in particular γ=0, fixed k permits ρ<1/(4k+9) with an arbitrary residual having logarithm a fixed multiple of R^(1−2ρ). It complements rather than uniformly dominates the earlier Matveev bound for very small residuals. The original grid argument has been cited as a named previously proved input; only its stated margin is changed.


## 8. Multiple actual predecessor/successor smooth parts (collective mass)

The same determinant and graph count permit a genuinely collective smooth-neighbor condition. Fix any finite distinct nonzero integer offsets a_1,…,a_s. At actual homogeneous native p²|2^n+1 of logarithmic height ≥δR, choose V_j|p−a_j supported on primes not dividing a_j. Require rad(∏V_j)≤R^γ. If supports overlap, assign each prime to the offset with greatest retained logarithmic valuation: for distinct fixed offsets the other retained valuations are bounded by v_q(a_i−a_j), so the total loss is O_{menu}(1). Primes dividing a_j cannot be retained (for sufficiently large p, such primes cannot divide p−a_j anyway). Write M=∑ log V_j after this assignment. Suppose there is a uniform fixed margin

    J² M > x + (J²−J−1)y + ηR,       η>0,        (J≥2 fixed),

where x=n log 2, y=log(p−1). Then the native row count is again R^(γ+3/4+o(1)). In particular near the square-root height x/y≈2, J=2 needs only total retained smooth-neighbor mass >(.75+ε) log p; two neighbors p−1 and p+1 may each contribute only (.375+ε)log p, with neither individually nearly smooth. For any fixed number of offsets, this condition does not require their collective retained mass to exceed log p (which would instead yield a simpler Chinese remainder rarity argument).

For proof use A=−X, B=1−p and the same D=2J+1 coordinates (A^i B^j−1)/p for i=0,1, 0≤j≤J excluding (0,0). The arch sum is unchanged. At a retained prime q assigned to offset a, q∤a, put β=1−a. Replace the local basis by all polynomials

    [ A^i (B−β)^j − a^(j−J) A (B−β)^J ] / p,

for i=0,1, 0≤j≤J excluding (1,J). These are a fixed rational linear coordinate basis of the space of rectangular polynomials vanishing at (A,B)=(1,1), divided by p, just as the original. The coordinate transformation has q-unit determinant: translation of the B monomials is triangular with diagonal 1 over Z_q, and replacing the omitted reference by its value at (1,1)=a^J is a unit change (the constant original reference has value 1). Thus this is valid in the local determinant argument, with nonpositive normalized valuations. At q, B−β=−(p−a), so each coordinate has valuation at least i v_q(X)+j v_q(p−a). Summing over the indices except (1,J) gives J v_q(X)+J² v_q(p−a). At q=2 if not assigned an offset, use the earlier q basis with the zero and one row differences and cross term, retaining J v_q(X) only. At all other omitted q no forms are needed. Summing over retained primes and 2 gives finite log upper sum −Jx−J² M. The hypothesized strict margin follows after adding the original arch sum, and the original constant mesh argument applies just as before; the assignment of primes to one of s offsets costs s^ω(U)=R^o(1) for U≤R^γ (fixed s). The local forms and grid therefore give R^(γ+o(1)) proper rational subspaces. Each yields the same arbitrary-support rational graph counted by (1), or a fixed-root branch. This proves the collective estimate. The proof handles ordinary exterior owners in this exponential height range as well, using their unique row per prime; the restricted homogeneous native statement is the intended consequence.
