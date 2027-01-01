# Higher prime-power factorial kernels: exponential density-one radical cutoff — 2027-01-01 10:16 UTC

This gives a new growing radical cutoff for actual higher-power kernels, extending the repository's polynomial pointwise bound in `proofs/factorial-full-power-kernel-radical.md`. No assumption on owner placement, smooth predecessor, rational slope or cotranslates. It does not exclude arbitrary isolated square owners or prove fixed-shift squarefree infinitude. The analytic inputs are classical (multidimensional additive large sieve proved below, Scourfield 2004 smooth ideals, standard Dickman asymptotic); no recent sharp quadratic sieve or unproved GRH is needed.

## Theorem

Fix an odd prime ℓ, d=ℓ−1, and r≥0. For a nonzero integer m let K_ℓ(m)=∏_p p^{v_p(|m|) mod ℓ}, the positive ℓ-power-free kernel, and let R_ℓ(m)=rad(K_ℓ(m)). For any fixed η>0, the number of indices n≤X admitting a nonzero integer shift c with |c|≤n^r and n!+c≠0 and
R_ℓ(n!+c)≤Y_η(n):=exp((η/(2d)) (log n)²/loglog n)
is at most X^{η+o(1)}. For η=1 it is at most X exp(-(1+o(1)) log X/loglog X)=o(X). More generally replace η by 1+λ/loglog n for any fixed λ<1; then the exceptional-row count is at most X exp(-(1−λ+o(1)) log X/loglog X).

In particular for any fixed positive integer exponent e divisible by ℓ, on density-one rows n and simultaneously for all such shifts, there is no e-power divisor a^e|n!+c with
a≥(n!+c)^{1/e} exp(-(1+λ/loglog n)(log n)²/(2de loglog n)), λ<1,
since the remaining cofactor bounds R_ℓ(n!+c). This concerns divisors near the upper e-th root, including actual prime-power owners of that height, not generic owners.

## 1. Local normalized relative kernel

Work in X≤n≤2X, choose one admissible integer c per row, and omit bounded small X. Let
B=1+n!/c = D z^ℓ
where D>0 is the canonical positive ℓ-power-free integer representative of the rational class of B, and z∈Q nonzero (signed). Let y=X/(2r+3) and M=rad(D). For each rational prime p≤y, valuation v_p(n!)>v_p(c), by the elementary factorial bound given in the quadratic note: p≤sqrt X has v_p(n!)≫sqrt X and v_p(c)=O_r(log X), while sqrt X<p≤y have factorial valuation ≥floor(2r+3)>2r+o(1)≥v_p(c). At p=ℓ the difference exceeds 2 for large X. Hence B is an ℓ-th power unit in Q_p: ordinary Hensel away from ℓ, strong Hensel at ℓ. Consequently p∤D and D is itself an ℓ-th power unit in Q_p. Thus all p|M are >y, so M is coprime to ℓ and the discriminant of K=Q(ζ_ℓ). Also
M≤rad(|c|) R_ℓ(n!+c)≤|c| R_ℓ(n!+c)
because the rational class B equals that of c^{ℓ−1}(n!+c).

For the relevant cutoff Y, set Q=X^{r+1}Y(2X), so M≤Q.

## 2. Exact residue character and isolation of D

Take K=Q(ζ_ℓ) and O=O_K. For p|M and each prime ideal P|p in K, the residue field is of characteristic p≠ℓ and contains all ℓ-th roots of unity. Set χ_P(α)=(α/P)_ℓ, the ℓ-th power residue character on (O/P)^×, identified with complex roots of unity using the fixed ζ_ℓ, extended by zero at zero. Each χ_P has order ℓ. Define
Ψ_D(α)=∏_{p|M}∏_{P|p} χ_P(α)^{v_p(D)}
on (O/MO)^×, extended by zero on nonunits. Since 1≤v_p(D)≤ℓ−1, every component is nontrivial. M is squarefree and unramified, so O/MO is the product of these residue fields and Ψ_D is fully primitive in the sense of nontriviality on every factor.

Whenever α∈O is nonzero and all prime ideal factors of (α) have norm at most y, it is a unit at each P|M. The Hilbert symbol product formula for K gives Ψ_D(α)=1: at primes above rational p≤y, D is a local ℓ-th power, including at ℓ; at primes above p>y with p∤M, both D and α are units and the tame Hilbert symbol is 1; at primes above p|M, the tame Hilbert symbol (D,α)_P is χ_P(α)^{±v_p(D)} with a common convention-dependent sign (since v_P(D)=v_p(D) in the unramified extension); at the complex places it is 1. The product is 1, hence so is Ψ_D. This is exactly the reciprocity mechanism in the already published `factorial-full-power-kernel-radical.md`.

For distinct D at fixed M, the characters differ because some exponent v_p(D) differs modulo ℓ and a local factor has exact order ℓ; distinct M correspond to different primitive sample denominators below. The case D=1,M=1 is harmless and may be counted separately.

## 3. Elementary multidimensional multiplicative large sieve

Fix an integral basis e_1,...,e_d of O. Put α=Σ_j x_j e_j, x_j∈Z. For coefficients a_α supported on |x_j|≤H and each squarefree M≤Q coprime to disc(K), consider all fully primitive multiplicative characters Ψ of R_M^×=(O/MO)^×. We prove
Σ_{M≤Q} Σ_{fully primitive Ψ} |Σ_α a_α Ψ(α)|² ≪_d (H+Q²)^d Σ_α |a_α|².   (LS)

Indeed, define the additive character e_M(β)=exp(2πi Tr_{K/Q}β/M). The trace pairing mod M is nondegenerate because M is prime to the discriminant. On each field factor of R_M, the additive character is nontrivial: otherwise the trace pairing would be degenerate on that factor, as multiplication by other factors vanishes. For a fully primitive Ψ, the finite-field Gauss sum product G(Ψ̄)=Σ_{β∈R_M^×} Ψ̄(β)e_M(β) has absolute value M^{d/2}; product of local cardinalities equals M^d. Fourier identity
Ψ(α)=G(Ψ̄)^{-1} Σ_{β∈R_M^×} Ψ̄(β)e_M(βα)
holds for α unit by substitution and for α nonunit because a field-factor sum of a nontrivial multiplicative char against the trivial additive char vanishes.
Put S(θ)=Σ_α a_α exp(2πi Σ_j x_j θ_j), with θ_j=Tr(β e_j)/M modulo Z. At fixed M, character Parseval on the finite group R_M^× gives
Σ_{fully primitive Ψ}|Σ_α a_α Ψ(α)|² ≤ (|R_M^×|/M^d) Σ_{β∈R_M^×}|S(θ(β,M))|² ≤ Σ_{β∈R_M^×}|S(θ(β,M))|².
The frequencies θ(β,M) over all unit β and all M≤Q are distinct: nondegenerate trace matrix mod M implies distinct β at fixed M. For any p|M, not all integer numerators Tr(β e_j) can vanish mod p, as that would imply β=0 mod p while β is a unit. Therefore the exact common reduced denominator of the vector is M, which distinguishes different M. Between distinct vectors with denominators M,M'≤Q, sup distance modulo Z^d is ≥1/(MM')≥Q^−2.

For completeness, use additive large sieve on the torus with sup separation δ=Q^−2. Its dual bound is
Σ_{|x_j|≤H}|Σ_{θ}b_θ exp(2πi x·θ)|² ≪_d (H+δ^−1)^d Σ_θ|b_θ|².
To see this directly, choose Δ=min(δ/2,1/(2(H+1))) and weight
w(t)=(π²/4)(sin(πΔ t)/(πΔ t))², extended continuously at zero. It is nonnegative and ≥1 on |t|≤H. Its Fourier transform (with 2π convention) is supported in [−Δ,Δ], and w is O((1+t²)^−1) for fixed Δ. Majorize the box by W(x)=∏_j w(x_j), expand the square and sum over Z^d. Poisson summation for sinc² (or the absolutely convergent Fourier series identity for the compact triangle transform) makes each off-diagonal term vanish because some coordinate torus distance exceeds Δ. The diagonal weight is (π²/(4Δ))^d. This proves the dual bound, hence its primal by finite-dimensional Hilbert space duality, and yields (LS). No extra log/epsilon factor.

## 4. Smooth generator bank of full-dimensional size

Set H=floor(Q²) and Z=(H/C_K)^d with fixed C_K sufficiently large. By Scourfield, *On ideals free of large prime factors*, J. Théor. Nombres Bordeaux 16 (2004), 733–772, Corollary 1.2 and Theorem 1.3(i), primary https://www.numdam.org/item/10.5802/jtnb.468.pdf p735:
Ψ_K(Z,y)−λ_K Ψ(Z,y)=J_0(Z,y)+O(Zρ(u)/L_ε(y)),
J_0(Z,y)=−(Z/log y)ρ(u)ξ(u)(g_K(1)+O(log u/log y+log u/√u))
as u=log Z/log y→∞; L_ε(y)=exp((log y)^{3/5−ε}), λ_K=residue of ζ_K at1>0. Both hold in exp((loglog Z)^{5/3+ε})≤y≤Z, which is amply satisfied since log y∼log X and log Z=O((log X)²/loglog X). Also ξ(u)=O(log(u+1)), so J_0=o(Zρ(u)). Hildebrand's classical uniform integer smooth asymptotic gives Ψ(Z,y)∼Zρ(u). Therefore
Ψ_K(Z,y)∼λ_K Zρ(u).
Here Ψ_K counts integral ideals of norm ≤Z with every prime ideal divisor of norm ≤y.

For each ideal class C of fixed K, choose a fixed integral ideal b_C of inverse class. Multiply each smooth integral ideal I of class C by b_C to get a principal smooth ideal J=Ib_C, since the finitely many fixed b_C are y-smooth for large X. Its norm is ≤Z max_C N(b_C). The map I↦J is injective on each ideal class, hence at most h_K-to-one overall. By Dirichlet's unit lattice, there exists a generator α of J with all archimedean absolute values ≪_K N(J)^{1/d}: translate the logarithmic embeddings, after subtracting their common average, into a compact fundamental domain of the unit lattice in the weighted sum-zero hyperplane. With the fixed integral basis, this bounds all coordinates |x_j|≪_K N(J)^{1/d}≤H by the choice of C_K. Choose one such α per distinct principal ideal J. The resulting set S consists of nonzero smooth integral elements in the H-box and satisfies
|S| ≫_K H^d ρ(u), u=log Z/log y.
This avoids any ideal-class uniform friable asymptotic; only overall smooth ideal count and fixed class correction are needed.

## 5. Sieve count of all distinct D

Take a_α=1_S. By §2, the sum at each admitted D is exactly |S|. Distinct D correspond to distinct primitive characters within their modulus, and moduli are counted separately in (LS). With H=floor(Q²), the number of D other than trivial D=1 is at most
C_d (H+Q²)^d |S|/|S|² ≪_K 1/ρ(u).
Here u=2d log Q/log y+O_K(1/log y), even with floor/constant factor.

## 6. Uniform row multiplicity per fixed D

A fixed ℓ-free D contributes O_{r,ℓ}((log X)²) distinct rows in X≤n≤2X, uniformly over D. Here is a direct higher-root adaptation of the quadratic root-label proof. Partition into O(log X) subintervals [N,N+H0] with H0≤δ0 N/log N for sufficiently small fixed δ0. Let e_p=v_p(N!), W=log N!, w_2=e_2 log2=Θ(N). Choose one solution per row, and retain distinct z values at bounded cost: equality z_i=z_j forces n_j!/n_i!=c_j/c_i, with |c_i|,|c_j|≤(2X)^r, so the gap is O_r(1).

At each p≤N with e_p>v_p(c_i), D,z_i are local units. B_i=1+n_i!/c_i is an ℓ-th power unit by Hensel, including p=ℓ where the depth exceeds 2 for large X. Label z_i by the nearer of the at most ℓ roots of Dz^ℓ=1 in Q_p, choosing the root with its residue mod p when p≠ℓ. For p≠ℓ distinct roots have distinct reductions, and factorization of Dz_i^ℓ−1 gives valuation of distance ≥e_p−v_p(c_i). For p=ℓ there is a unique Q_ℓ-root (Q_ℓ has no primitive ℓ-th root of unity), and LTE at this root gives distance valuation ≥e_p−v_p(c_i)−1. If e_p≤v_p(c_i), assign any of at most ℓ labels. At p=2 all rows use the unique ℓ-th root because ℓ odd and each 2-adic unit has unique odd-degree root, with v_2(n_i!)−v_2(c_i)>0 for large X.

For distinct i,j, c_i c_j(z_i−z_j) is a nonzero integer because (c_i z_i)^ℓ=c_i^{ℓ−1}(n_i!+c_i)/D is an integer and c_i z_i is rational. At each matching label its valuation is ≥e_p−v_p(c_i)−v_p(c_j)−1_{p=ℓ}, by the ultrametric inequality (if labels arbitrary the bound is nonpositive). Its archimedean magnitude is ≤X^{O_r(1)}((N+H0)!)^{1/ℓ}. Thus matching weight Σ_{p labels match}e_p log p ≤L0=(1/ℓ)log((N+H0)!)+O_{r,ℓ}(log X), using total lost weight ≤log|c_ic_j|+logℓ. For k rows, at least k²/ℓ ordered pairs match in each column, and all k² match at p=2. Therefore total weight lower bound is k²(W+(ℓ−1)w_2)/ℓ, while diagonal plus distinct-pair bound is kW+k(k−1)L0. Since H0≤δ0 N/log N, the difference (W+(ℓ−1)w2)/ℓ−L0≫_ℓ N by small δ0. Hence k=O_{r,ℓ}(log X), as claimed after covering the dyad.

## 7. Dickman endpoint and scope

Let L=log X, l=log L. The choice Q=X^{r+1}Y(2X) gives u=η L/l+O_{r,ℓ}(1). From de Bruijn's asymptotic −logρ(u)=u(log u+loglog u−1+o(1)), the candidate count is X^{η+o(1)}. If η=1 or η=1+λ/loglog(2X), then −logρ(u)=L−(1−λ+o(1))L/l (λ=0 gives η=1). Multiply the uniform row multiplicity O(log²X), then sum dyads (near-top dyads cost only polylogs; small dyads use trivial row count or geometric bounds). This proves the stated upper estimates and density-zero endpoints.

If e divisible by ℓ and a^e divides n!+c, then R_ℓ(n!+c) divides the remaining positive integral cofactor, since removing an e-th power does not change exponents mod ℓ. Large a forces small radical and hence an exceptional row. No generic square-owner rarity claim.

AI-assisted research note. Both the analytic sieve derivation and arithmetic row count were independently checked internally. No fixed-shift squarefree infinitude claim.
