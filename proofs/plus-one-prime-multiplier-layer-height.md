# Finite-window algebraic-height screens for actual +1 prime-multiplier layers

December 30, 2026. This extends the exact layerwise transfer of [actual wild companion factors](plus-one-layerwise-actual-wild-companion-transfer.md) and the [deeper-shell finite-window count](actual-deeper-source-finite-window-height.md). A fixed seed may have a repeated owner; the new results concern the genuine factors on its prime-multiplier rows. We retain the cyclotomic layer decomposition, rather than treating the whole outside-seed product as a single aggregate (whose first wild digits can cancel).

**Theorem.** Fix n₀=2^s u, u positive odd, a finite set of marked actual seed primes p_i≥5 dividing 2^n₀+1 with depths h_i, and the fixed parity field and annihilator H as in the layerwise theorem. There is a fixed integer A≥1 such that on prime multipliers r=1+4uA k, 0≤k<N, all seed depths and orientations stay fixed after finitely many exclusions. For every layer d|u and marked p_i, define the actual aggregate T_{i,d}(r) of conjugate H-power generators of the genuine prime factors of Φ_{2^(s+1)dr}(2), raised to their actual depths. In the local quotient by global units:

1. For each fixed degree bound D≥1 there are explicit moduli p_i^{L_{i,d}(N)} with p_i^{L_{i,d}(N)} comparable to N, for which the proportion of prime multipliers having a root representative of a p_i-primitive polynomial of degree ≤D and coefficient height ≤N^κ at any one of the finitely many layers or anchors tends to zero whenever κ<1/(D(D+1)). In fact the absolute exceptional count among k<N is O(N^{1−1/D+(D+1)κ}), with the fixed seed, fields, anchor set, and D in the implied constant.
2. At a fixed marked p_i, all the layer aggregates lie on a fixed one-parameter algebraic curve. For polynomials in the entire layer vector, of total degree ≤D and coefficient height ≤N^κ, disregard relations that vanish identically on that parametrization (separately for each permitted choice of global unit representatives). For the remaining relations at suitable moduli p_i^{L_i(N)} comparable to N, the exceptional count is
$$
O\left(N^{1-1/M+\kappa(B_D+2/M)}\right),
$$
where \(M=H D\max_{d\mid u}\varphi(d)\) and \(B_D=\binom{\tau(u)+D}{D}\). In particular no such non-identical profile holds on density-one prime multipliers for 0<κ<1/(M B_D+2).

These are finite-window statements on actual prime-multiplier rows, not merely asymptotic fixed-level equidistribution. They do not assert independence of different layers at the same anchor, nor squarefree infinitude.

## 1. Exact layer aggregate and scaled local isometry

Use the notation of the layerwise theorem:
    z=i·2^(2^(s−1)) for s≥1, z=√−2 for s=0,
so bar z=−z and z²=−2^(2^s). The parity quadratic field is Q(i) or Q(√−2). Fix a split embedding at p_i selected by 1−z^u; z^u≡1 and bar z^u≡−1 mod p_i. Because r≡1 mod4u, the seed and cyclotomic layer factorizations give
$$
T_{i,d}(r)=\left[\left(\frac{\Phi_d(\bar z^r)}{\Phi_d(\bar z)}\right)^H\right].
$$
The denominator is a p_i-unit, and this is the genuine aggregate of the actual outside-seed primes of exact rank 2^(s+1)dr. Distinct layers and different sufficiently large prime r have disjoint prime supports; we rely on the exact factorization and rank proof of the cited layerwise theorem. For integer multipliers r in the progression that are not prime, the displayed rational expression still makes sense as a p-adic analytic function; we count its exceptional indices on all integers and only identify it with the layer aggregate on prime r.

For each d|u put
$$
t_{i,d}=v_{p_i}(\bar z\Phi_d'(\bar z)/\Phi_d(\bar z)).
$$
These numbers are finite and nonnegative by the layerwise theorem (on the complex embedding with |z|>1 the logarithmic derivative has positive real part). Choose integers K_i≥0 with W_i=h_i+K_i>max_d t_{i,d}, and set A=∏_i p_i^{K_i}. For r=1+4uA k, write y_k=\bar z^{r−1}−1. Because \bar z^{4u}=2^{2n₀} and v_{p_i}(2^{2n₀}−1)=h_i, LTE gives for distinct k,k'
$$
v_{p_i}(y_k-y_{k'})=W_i+v_{p_i}(k-k').
$$
In particular each y_k∈p_i^{W_i} Z_{p_i}. The polynomial ratio
$$
g_d(y)=\Phi_d(\bar z(1+y))/\Phi_d(\bar z)
$$
has constant term 1, linear coefficient of valuation t_{i,d}, and all higher coefficients p_i-integral. For any y,y' in this ball the divided difference of each monomial y^j−y'^j with j≥2 is divisible by p_i^{W_i}. Since W_i>t_{i,d}, the linear term is uniquely at the lowest valuation in the divided difference, giving
$$
v_{p_i}(g_d(y)-g_d(y'))=t_{i,d}+v_{p_i}(y-y').
$$
Each g_d(y) is a principal unit. Taking H-th powers adds v_i=v_{p_i}(H) to the valuation of the difference, by elementary LTE for their ratio. Hence the layer aggregate as a function of k is a scaled isometry:
$$
v_{p_i}(g_d(y_k)^H-g_d(y_{k'})^H)
=W_i+t_{i,d}+v_i+v_{p_i}(k-k').
$$
No identification of two distinct principal units is introduced by quotienting by the finite group of global units (prime-to-p_i). This proves injection of k mod p_i^j into the layer residues modulo p_i^{W_i+t_{i,d}+v_i+j}, and indeed a bijection onto the corresponding principal-unit coset by comparing cardinalities.

## 2. Single-layer moving polynomial heights

Put j_i=floor(log_{p_i} N) and L_{i,d}(N)=W_i+t_{i,d}+v_i+j_i. Each possible raw layer representative at this modulus appears on at most O_{p_i}(1) indices k<N, permitting the fixed finite number of unit multiples. As proved in §1 of the deeper-shell finite-window theorem, a p_i-primitive integer polynomial of degree at most D has at most D p_i^{L−ceil(L/D)} residue roots mod p_i^L. Count O_D(K^{D+1}) such polynomials of coefficient height ≤K. Since p_i^{L_{i,d}(N)} is bounded above and below by constant multiples of N, the total low-height exceptional count at a specified layer and anchor is O(K^{D+1}N^{1−1/D}). The number of chosen layers and marked primes is fixed, so a union bound applies simultaneously. With K=N^κ for κ<1/(D(D+1)), this is o(N/log N). The arithmetic progression r=1+4uA k is reduced and fixed, and hence the number of prime r for k<N is ≍_{u,A} N/log N by the prime number theorem for arithmetic progressions. Removing finitely many seed primes does not affect the assertion. This proves part 1.

## 3. Moving joint profiles and true algebraic relations

List the τ(u) divisors d. For a fixed choice of global units ζ_d of the parity field, the layer vector is parametrized exactly by the functions
$$
F_d(Y)=ζ_d\left(\frac{\Phi_d(Y)}{\Phi_d(\bar z)}\right)^H,
\qquad Y=\bar z^r.
$$
This is a polynomial map of a single variable over the fixed quadratic field (denominators are fixed nonzero constants). In particular genuine polynomial relations identically vanishing on the parametrization must not be counted as exceptional. The following bound treats every integer polynomial P in τ(u) variables, total degree≤D, coefficients of absolute value≤K, for which the one-variable polynomial P(F_d(Y)) is not identically zero. Unit representatives may vary; there are finitely many unit tuples, so we can sum over them.

Clear denominators by multiplying by the fixed nonzero product of Φ_d(bar z)^{HD} over all d|u. This factor is a unit at every marked prime. The resulting nonzero polynomial G(Y) has coefficients that are algebraic integers in the fixed quadratic field. Its degree is at most M=H D max_d φ(d) because the degree of a product is the sum of the degrees and the total exponent sum is at most D. Every coefficient has absolute value O(K) at both complex embeddings, as the functions, D and unit tuples are fixed. If b=min_{coefficients} v_{p_i}(coefficient), then
$$
0\le b\le 2\log_{p_i} K+O(1).
$$
Indeed any nonzero coefficient has a nonzero rational integer norm of size O(K²); both valuations above the split rational prime are nonnegative, so its valuation at the selected embedding is at most the rational norm valuation. This estimate works even when the varying profile has coefficients all divisible by p_i and after cancellation of large terms; only a nonzero coefficient is needed.

Take L_i(N)=W_i+j_i. LTE implies the map k↦Y_k=bar z^{r} modulo p_i^{L_i(N)} is injective on k modulo p_i^{j_i}, so each residue occurs on O_{p_i}(1) indices. If b<L_i, divide G by the rational p_i^b in the local completion to get a p_i-primitive polynomial of degree≤M; the Gauss-norm factor proof of the root bound works for arbitrary p_i-adic integer coefficients as well as rational integers. A root mod p_i^{L_i-b} has at most p_i^b lifts to the original modulus. Consequently the number of Y residues satisfying the relation is
$$
\le M p_i^{L_i-\lceil(L_i-b)/M\rceil}
\ll K^{2/M} N^{1-1/M}.
$$
If b≥L_i, the trivial N bound also has this form, since K²≳p_i^{L_i}≍N. Constant polynomials have no roots in the b<L_i case, which only improves the estimate. There are O_D(K^{B_D}) possible multivariate integer polynomials by counting all coefficient slots, where B_D=binom(τ(u)+D,D). Summing the bound over the polynomials with nonzero restriction and over the finite unit choices yields O(K^{B_D+2/M} N^{1−1/M}). At K=N^κ the stated inequality ensures o(N/log N) exceptional indices, and the same reduced-progression prime count proves part 2. This joint count explicitly preserves true functional relations between layers rather than assuming their independence.

All layers in the count are actual factors of the same fixed-shift row, and all maps are exact in the local completion with increasing moduli controlled by the finite index range. The result constrains moving algebraic profiles of their actual companion aggregates. It supplies no exclusion of additional repeated primes.

## 4. An exact low-degree non-identity range for two genuine layers

For the two coordinates d=1 and any fixed d>1 dividing u, the caveat in part 2 can be removed in an explicit bidegree range. Over an algebraic closure F of the parity field, allow any of the unit choices and nonzero normalization constants. The two functions then have the form
$$
f(Y)=α(Y-1)^H,\qquad g(Y)=β\Phi_d(Y)^H,\quad αβ\ne0.
$$
They generate the full rational function field F(Y). To see this, F(Y)/F(f(Y)) is a cyclic Galois extension of degree H with automorphisms Y↦1+ζ(Y−1), ζ^H=1. Such an automorphism fixing g must permute the roots of Φ_d: equality of the H-th powers of two polynomials implies their ratio is a constant H-th root of unity, because the function field has no other solutions to X^H=1. An affine symmetry with ζ≠1 fixes only the point 1. Preservation of the root set would force its centroid to be 1; yet the sum of the primitive d-th roots is μ(d), so its centroid μ(d)/φ(d) cannot equal 1 for odd d>1. Thus there is no nontrivial automorphism fixing both f and g, and the fixed-field correspondence proves F(f,g)=F(Y).

Consequently any nonzero polynomial relation P(f,g)=0 must have degree in its second coordinate at least H, and degree in its first coordinate at least Hφ(d). Indeed the minimal algebraic degree of g over F(f) is [F(Y):F(f)]=H, and that of f over F(g) is [F(Y):F(g)]=Hφ(d). Evaluating the coefficients of a nonzero polynomial in either transcendental f or g cannot turn all of them into zero. In particular every nonzero polynomial of total degree D<Hφ(d) in these two layer coordinates has nonzero one-variable substitution for every unit choice. The profile count in §3 can therefore be applied to **all** such nonzero polynomials with no algebraic-identity exception, taking B_D=binom(2+D,D) and M=H D φ(d). This is an exact pairwise algebraic non-identity statement about the genuine layer parametrization, not about independent random layer residues. It applies however many other layers are present.

For p_i-primitive joint polynomials in any of these identity-free bounded-bidegree spaces, the loss K^{2/M} in §3 is also unnecessary. The fixed linear substitution-and-denominator-clearing map from the integer monomial coefficient vector to the polynomial coefficient vector in F(Y) is injective over the field by the bidegree argument. Choose a nonzero full-column-rank square minor of its matrix over Q_{p_i}. Inverting that fixed minor shows that if every coefficient of the image has valuation at least b, then every input coefficient has valuation at least b−C_i for a fixed constant C_i (the largest negative valuation of an entry of the inverse). A p_i-primitive input has a unit coefficient, hence b≤C_i independently of coefficient height. The Gauss-norm counting step therefore gives O(K^{B_D}N^{1−1/M}) for total degree D in the identity-free range, and density-one avoidance whenever κ<1/(M B_D). For nonprimitive inputs or spaces containing true relations we retain the more general §3 estimate.

## 5. All-layer non-identity for any fixed degree range by choosing the annihilator

Because the class annihilator H can be chosen as an arbitrarily large fixed even integer, one can also remove every identically vanishing profile in a prescribed total-degree range on the **entire** layer vector, not just the pair in §4. This follows from a simple function-field Wronskian argument which we give explicitly.

Let P be a nonzero polynomial of total degree≤D in the τ(u) layer functions, and suppose its substitution vanishes identically. The monomials after substitution, ignoring the nonzero constant factors, are distinct products
$$
G_{mathbf e}(Y)=\prod_{d\mid u}\Phi_d(Y)^{H e_d}.
$$
Choose a nonempty linear relation of minimal support among these monomials over the complex numbers, with m terms (2≤m≤B_D=binom(τ(u)+D,D)). Divide by their common cyclotomic product \(\prod_d\Phi_d^{H\min_{mathbf e} e_d}\), obtaining polynomials f_1,...,f_m with gcd 1, still a minimal relation with nonzero constant coefficients, and all roots in the u distinct roots of unity of Y^u−1. The resulting exponent vectors remain distinct, so at least one f_i has positive degree at least H.

Any m−1 of these polynomials are linearly independent over C. Let W be their nonzero Wronskian (derivative rows of order 0 through m−2). Wronskians obtained by omitting different f_j are nonzero constant multiples of each other, by the same minimal linear relation and determinant multilinearity. For each root of unity α of Y^u−1, choose an omitted f_j for which v_α(f_j)=0; such an index exists by gcd 1. Each column corresponding to f_i with i≠j is divisible by \((Y-α)^{\max(0,v_α(f_i)-(m-2))}\) because differentiation at any of the chosen orders removes at most m−2 from a root multiplicity. Hence, for the common Wronskian up to constants,
$$
v_α(W)\ge\sum_{i=1}^m v_α(f_i)-(m-1)(m-2).
$$
Sum over α to get
$$
\deg W\ge\sum_{i=1}^m\deg f_i-u(m-1)(m-2).
$$
On the other hand, omit an index of largest degree and expand the determinant by permutations. Each nonzero term has degree at most the sum of the remaining degrees minus 0+1+...+(m−2). It follows that
$$
\max_i\deg f_i\le u(m-1)(m-2)-\binom{m-1}{2}\le u(B_D-1)(B_D-2).
$$
This contradicts the lower bound H whenever
$$
H>u(B_D-1)(B_D-2).
$$
The argument uses only distinct irreducible cyclotomic factors and the standard elementary Wronskian criterion for linear independence of polynomials in characteristic zero (also obtained by choosing an independent basis with strictly increasing degrees and looking at its leading determinant). It is independent of the nonzero scalar normalizations and unit choices.

Thus for any prescribed fixed seed and degree D, choose H even above this threshold. All nonzero bounded-total-degree profiles now have nonzero substitution, uniformly over unit tuples, and the substitution is injective on their coefficient space. The fixed-minor argument of §4 applies at each anchor to p_i-primitive input: O(K^{B_D}N^{1−1/M}) exceptional indices, no K^{2/M} loss and **no algebraic-identity exception**, with M=H D max_d φ(d). For arbitrary input coefficients we retain O(K^{B_D+2/M}N^{1−1/M}). In both cases there is a positive fixed power range for K=N^κ on which the density-one prime-multiplier avoidance holds simultaneously for all finite anchors. Here H is chosen before the growing multiplier window; v_{p_i}(H) merely adds a fixed shift to the single-layer modulus and cannot affect the exponents. This is an exact exclusion of low-degree **joint profiles of the layer H-power aggregates**, not a claim that the layer functions are algebraically independent in unbounded degree, nor that any actual additional prime is or is not repeated.
