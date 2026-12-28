# Primitive units and non-repetition in the real cubic fields of the fixed shift −3
AI-assisted research, 28 December 2026. This concerns the actual parity kernel of 2^n−3. It excludes repeated large-exponent field/alignment profiles, without an angular or high-tail hypothesis, and gives an effective regulator lower bound. It is not a proof of squarefree infinitude or an exclusion of an arbitrary single square owner.

## 1. Exact totally real cubic field
For n=3k+u≥3, u=0,1,2, let A=2^n−3=T z² (T>1 positive squarefree, T≡5 mod8, gcd(Tz,6)=1). Define θ by
    F(X)=X³−9·2^(k+u)X−18·2^u,
    ε=1+2^(k−1)θ,
    fε(X)=(X−1)³−B X, B=9·2^(n−2)≥18.
fε is monic integral, irreducible by rational-root test (roots ±1 impossible) and norm ε=1. Its discriminant B²(4B−27)>0, so all three real roots distinct. F discriminant =+2916·2^(2u) A. At3 use 3/θ root of monic Eisenstein polynomial
    Y³+(3·2^(k−1))Y²−3/2^(u+1);
the local discriminant has 3-valuation4 (same as signed plus3 computation, since A coprime3), so v3 field disc=4. At2 Newton slope −(u+1)/3 for u0,1 ⇒ total tame cubic discr exp2, residue F2. For u2, θ/2 polynomial Y³−9·2^k Y−9 has separable mod2 factorization (Y+1)(Y²+Y+1), local maximal algebra Q2×unram quadratic residues F2,F4, disc exponent0. At p>3 dividing A, B≡+27/4, so fε=(X−1)^3−BX modp=(X−4)(X+1/2)². Hensel simple+quadratic factors with unit resultant, quadratic discriminant squareclass of A (positive, sign opposite plus3) and valuation h=v_p(A). Thus field discr exponent h mod2, local index correction floor(h/2), no ram elsewhere. Consequently
    D_M=324T (u0,1), 81T (u2).
M is non-Galois totally real cubic, quadratic resolvent R0=Q√T with fundamental disc T. Its S3 normal closure L/R0 cyclic cubic has finite conductor (18) or(9), by disc L=disc R0·D_M² and conductor-discriminant. It is totally real (all original roots real), and no real ramification in a cyclic odd-degree extension. At an actual erased p even depth, local simple factor implies S3 Frobenius identity or transposition; Artin at each R0 prime trivial, exactly as plus3 (the odd-depth prime also splits over R0 by inertia normalizer).

## 2. Arch shape and primitive unit modulo torsion
Let ε0 be the small negative real root, ε+>0 large root, ε−<0 large root. Write x0=−ε0. For B≥18, f(−1/B)<0 and f(−2/B)>0, hence 1/B<x0<2/B. The two other roots have opposite signs (product 1/ε0<0), sum 3+x0 and product −1/x0, so both magnitudes comparable to √B and
    |log|ε+|−log|ε−|| ≪ B^(−1/2)
by their magnitude difference 3+x0=O(1). The norm implies their log average is L/2 where L=−log x0=log B+O(1).
ε sign pattern at the three real embeddings is (−,+,−). Neither ε nor −ε can be an even power (sign obstruction). If ε is an odd prime power ν^ℓ, norm ν=1 and ν integral unit. For ℓ≥5, the exact dyadic residue fields above show ν≡1 at each dyadic prime because ε≡1 modulo the maximal ideal and the residue unit orders are1 or3. Odd LTE gives exact v_P(ν−1)=v_P(ε−1), so Norm(ν−1) nonzero divisible 2^(3(k−1))≥2^(n−5). But its arch absolute value ≪ B^(1/ℓ)≪2^(n/5), using ν0 small and other conjugates ~B^(1/(2ℓ)); contradiction for all sufficiently large n uniformly over T,z.
For ℓ=3, set trace t and second sym s of ν. The trace equations t³−3ts=0 and s³−3st=−B give either t=0 and s³=−B, or t=3r,s=3r² and −B=27r³(r³−1); both contradict v3(B)=2. Odd torsion twists absorb into roots (torsion ±1, negative sign cube). Thus ε is primitive modulo torsion in the rank2 ordinary unit group, for all sufficiently large n.

## 3. Effective lower regulator in M
Select the ordinary norm-one unit subgroup U (index2 in full group, −1 has norm−1, so U torsion-free). Its real log lattice has rank2 in the plane x1+x2+x3=0, covolume comparable to ordinary regulator R_M. Height h(γ)= (1/6)∑ |log|σ_i γ|| comparable to Euclidean vector length. Nonzero lattice length bounded below uniformly by Northcott/degree3 height bound.
Take Gauss-reduced basis γ1,γ2, lengths l1,l2, product ≍R_M. ε vector length O(n), write ε=γ1^b1 γ2^b2 with |b_i|≪n/l_i. If coefficient zero, the other ±1 by primitivity, giving n≪R_M directly. Otherwise choose inverses to express ε as ratio of positive powers. Both basis elements are algebraic units, hence 2-adic units, multiplicatively independent. Exact NP or ε≡1+2^(k−1)θ gives normalized v2(ε−1)=(n−2)/3 (all roots y=ε−1 have same NP slope −(n−2)/3). Apply Bugeaud–Laurent Cor1 as in prior companion G proof, primary https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf . With algebraic degree≤3, f≤3, p=2, choose log A_i comparable to l_i, normalized b'≪n/R_M. Thus
    n≪R_M(1+log⁺(n/R_M))²,
or R_M≫n effectively. This is only linear, not quadratic regulator lower bound.

## 4. No repeated same-field aligned small-root embedding, unconditionally for large n
Fix a totally real cubic field M and fix one of its three embeddings as the small negative ε0 embedding, transporting actual rows via field isomorphisms. Suppose two distinct sufficiently large exponents n1<n2 produce M with this alignment. Their log vectors are primitive and independent: dependent primitive integer-coordinate vectors must equal ±, and the sign of the small log excludes inverse; equality gives identical units up to torsion, impossible because trace3 and B differ (unit norm1 already fixes sign). Therefore their determinant in the real rank2 log plane is at least its lattice covolume ≍R_M.
On the other hand both vectors have form (-L_i,L_i/2+δ_i,L_i/2−δ_i), L_i≈n_i log2, |δ_i|≪2^(-n_i/2), with either ordering of the large embeddings allowed. Their determinant magnitude is
    ≪ n2 2^(-n1/2)+n1 2^(-n2/2) ≪ n2 2^(-n1/2).
But applying section 3 to n2 gives R_M≫n2, contradiction for sufficiently large n1, uniformly in T,M. Hence at most one sufficiently large actual exponent per field per small-root embedding alignment, at most three per field overall. Finite small n absorbed in absolute constant. This does not need high-tail or repeated parity-kernel size assumption; it is a restriction on repeated fields, not a single owner.

Since exact cyclic cubic ray conductor9/18 in real R0 gives anti-invariant local 3-character lines as in plus3 (narrow vs ordinary class-group index power2, so order3 same), for fixed T with r3=dim Cl(R0)[3], at most 3^(r3+1) possible cubic fields, and therefore at most 3^(r3+2) sufficiently large actual n with that parity kernel T. Positive conductor character restrictions from global real units may only reduce this upper count. No generic −3 square-owner exclusion.