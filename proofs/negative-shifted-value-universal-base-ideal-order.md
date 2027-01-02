# Uniform exact maximal imaginary source ideal order for arbitrary perfect-power norm values 

Independent extension of public `proofs/fixed-negative-shift-imaginary-source-exact-class-orders.md` (prime bases): **no prime-power base required**, uniform moving composite bases, even arbitrary normalized positive norm values; all large-n moving odd composite bases covered effectively. This strengthens the [earlier fixed-base Ridout calculation](negative-shifted-power-exact-oriented-base-class-order.md). Uses named classical BHV + Bérczes–Evertse–Győry theorems, not new proofs of those. Actual removed squareparts arbitrary; no unrestricted repeated-owner exclusion.

## 1. Setup and theorem

Fix c=r w²>0, r>0 squarefree. Take any actual integer X>c coprime c, either X odd or 8|X (hence c odd in latter branch). Write X−c=D y², D positive squarefree. Set λ=1 if X odd, 2 if even; M=X/λ²>1, and write M=U^s with U>1 NOT itself a perfect power, s=gcd_{ℓ|M} v_ℓ(M). Work in K=Q√(−rD). Initially assume D>4. Then choose for each ℓ|M the oriented split prime P_ℓ dividing α=(r w+y√(−rD))/λ. Put
B=∏_{ℓ|M} P_ℓ^{v_ℓ(U)}, so N(B)=U and (α)=B^s R where R is product of ramified primes over ℓ|r, R²=(r).
Let t=ord_Cl(K)[B].

There is an effective bound M_0(c) such that, for M>M_0(c):
* r>1: **t=2s**, with no restriction on s (even s=1).
* r=1: **t=s**, except possibly s∈{2,4} and t=s/2; moreover in that surviving branch a fixed Pell-type equation T²=2 U^{s/2} ± (2w/λ) holds for an integer T. No claim all such Pell solutions correspond to defect.
Hence, for each fixed c, uniformly over EVERY odd integer base b>1 coprime c (moving permitted), write b=b0^δ with b0 primitive; X=b^n, s=δ n. For every sufficiently large n depending only on c, D>4, M>M0 and exact maximal order t = s (r=1) or 2s (r>1). For even b coprime c and n≥3, M=b^n/4, s=gcd of the normalized exponents n v_ℓ(b)−2·1_{ℓ=2}; same theorem for arbitrary s where D>4 and M large. No assertion s tends to infinity for a fixed even composite b. For unrestricted b and sufficiently large n, D>4 holds uniformly (see §5).

## 2. Exact orientation and reduction

When X odd, α integral since coefficients integers. When 8|X, y,w odd and −rD≡1 mod8; α integral in half-integer maximal basis. Norm α=r X/λ²=rM; trace 2rw/λ is coprime M by gcd(X,c)=1 and parity. For every odd ℓ|M the radicand modℓ is a nonzero square: (y√(-rD))² ≡ (rw)² modℓ, with y unit because gcd(X−c,X)=1. For 2|M, splitting follows from −rD≡1 mod8. The trace coprimality means one orientation absorbs the entire ℓ-adic norm valuation and conjugate is a unit. At ℓ|r ramification and degree-one norm, valuation 1. This proves the factorization; note gcd(r,D)=1. Because D>4, global units ±1. If r>1, R nonprincipal: rational integral generator would have norm a rational square r impossible, and nonrational integral generator has norm≥rD/4>r impossible. Thus [R] exact order 2.

For nonsquare shift, t|2s but t∤s; write k=2s/t odd, t even. For square shift t|s and k=s/t. As B^t principal integral, choose γ with norm U^t and B^t=(γ). Trace T=γ+barγ integral and gcd(T,U)=1 (at every ℓ|U, conjugate valuations differ exactly as for α). Ratio γ/barγ nontorsion by unequal valuations. T≠0 by same. All of this is independent of number of primes of U.

## 3. Nonsquare shift, arbitrary M large

k odd. From R²=(r) and absence of nontrivial units other than sign, α²/r=σ γ^k, σ=±1. Define θ=α/(√r γ^{(k−1)/2}) in L=K(√r) degree≤4. Then θ²=σγ, so θ integral; θ barθ=U^{t/2}=Z>1 (complex conjugation fixes √r). S=(θ+barθ)²=σ Trγ+2Z is a positive integer coprime Z; nonzero by unequal valuation of θ² and conjugate. (θ,barθ) genuine Lehmer pair, ratio nontorsion, sum-square/product coprime nonzero integers. Since k odd, θ^k=σ^{(k−1)/2} α/√r, hence (θ^k+barθ^k)²=C_0=4c/λ² fixed.

Trace quotient A=(θ^k+barθ^k)/(θ+barθ) belongs Z by odd trace polynomial; A²S=C_0. Thus A≠0, S>0 range over finite fixed sets. Use BHV, Bilu–Hanrot–Voutier, Existence of primitive divisors of Lucas and Lehmer numbers, J. reine angew. Math.539(2001)75–122, doi:10.1515/crll.2001.080: every Lehmer/Lucas term of index>30 has primitive divisor. Lehmer terms U_j=(θ^j−barθ^j)/(θ−barθ) for j odd, denominator θ²−barθ² for j even. U_2k=U_k A. If 2k>30 a primitive rational ℓ divides A hence C0; ℓ cannot divide product Z as gcd(Z,C0)=1. By primitive divisor definition ℓ∤(θ²−barθ²)²; both denominators are units at every ℓ-prime. Reducing at any such prime of L, θ/barθ has exact order 2k: lesser order j would force ℓ|U_j, contradiction. Hence 2k≤ℓ^4−1. Therefore k bounded effectively only by c (both λ cases). For each fixed odd k>1, A as polynomial in fixed S,Z has degree (k−1)/2 in Z and leading coeff ±k by trace recurrence. The finite S,A options imply finite effective Z. But M=U^s=(U^{t/2})^k=Z^k, bounded effectively only by c. Thus outside finite norm range k=1, t=2s. Pure prime norm was not used.

## 4. Square shift, all odd and even defects

Here α=±γ^k. Fixed nonzero trace A0=2w/λ and Tr γ^k = ±A0. Lucas pair (γ,barγ) as above. U_{2k}=U_k Trγ^k, so BHV primitive ℓ divides fixed A0, cannot divide product U^t nor discriminant (gcd(A0,M)=1), and ratio mod any ℓ-prime has order 2k. Thus 2k≤ℓ²−1 if 2k>30. Uniform effective bound k.

If k>1 odd, Trγ divides ±A0 and takes finitely many nonzero integer values. For fixed odd k, Trγ^k=P_k(Trγ,U^t) is nonconstant in U^t (leading coeff ±k Trγ). Hence U^t belongs finite effective set, so M=(U^t)^k bounded.

If k even (s even), η=γ^{k/2} integral, Norm η=U^{s/2}, η²=±α. With T=Trη,
T²−ε A0=2U^{m}, m=s/2, ε=±1.
For m≥3, invoke Schinzel–Tijdeman in the fixed multiplier form and the fixed-exponent superelliptic effective height bound, as given by Bérczes–Evertse–Győry, Effective results for hyper- and superelliptic equations over number fields, Publ. Math. Debrecen83(2013), arXiv:1301.7168, Theorems 2.1 and 2.3, primary PDF https://publi.math.unideb.hu/paper/1797/download/10_5486_PMD_2013_5748.pdf. Theorem2.3 bounds m effectively for f(T)=T²−ε A0 of degree2 nonzero discriminant, fixed multiplier2, integer |U|>1. For each m in the finite list m≥3, Theorem2.1 bounds U effectively. Therefore M=U^{2m} bounded. Remaining s=2 or4. When s=2 only k=2 possible. When s=4, k=2 or4. For k=4, let V=Norm γ=U, T'=Trγ. Trγ⁴=T'^4−4V T'^2+2V²=±A0, equivalently
T'^4±A0=2(V−T'^2)^2.
Quartic has no repeated roots because A0≠0. BEG Theorem2.2 fixed multiplier2 hyperelliptic bound gives effective finite T', V−T'^2 (zero square case directly finite). Thus V=U and M=U^4 bounded. Remaining k=2 gives t=s/2 at s∈{2,4} with the displayed Pell-type equation. This proves theorem with effective M0(c).

## 5. Uniform actual moving-base consequences, known inputs and scope

For X=b^n, gcd(b,c)=1, any b>1, take n≥3 so the parity branch holds. If D≤4 then D is in finite set {1,2,3}; b^n=D y²+c. BEG theorem2.3 with degree2 polynomial D Y²+c, multiplier1, nonzero discriminant, bounds n effectively only c,D, not b. Thus D>4 uniformly for all sufficiently large n. Also M≥2^n/4 grows uniformly. For odd b, s=δn≥n, so s>4 eventually and t exact as stated. This gives actual class number divisibility by n (and 2n for nonsquare shift) and genus lower bound h_K≥2^{ω(D)−O_c(1)} s in the odd composite setting. For all b, the same lower bound with s of normalized norm holds once M large; if square exceptional t=s/2, constant factor harmless. Combined with h_K≪_c√D log(2D) yields s·2^{ω(D)}≪_c√D log(2D), and in particular D≫_c s²/log²(2s). The exact class bound is uniform over moving odd composite bases, not just fixed b or prime powers.

For fixed odd base b and fixed shift c, orientations on K occur in at most 2^{ω(b)−1} conjugacy pairs (since inversion does not change t). Within one orientation pair, B based on primitive b0 is fixed and thus t determines n exactly when n sufficiently large. Every field/kernel therefore recurs at most 2^{ω(b)−1} times (an elementary sharpening by conjugacy factor of earlier same-sign bound). For fixed finite menu of c_i coprime b, within each orientation pair the exact t formula gives exponent equality if same square-status, or n_square=2 n_nonsquare otherwise. Same-status distinct shifts would force common squarefree r_i D_i to divide fixed nonzero r_1 r_2(c_2−c_1); impossible for growing n by kernel bound. Mixed status common field implies D_nonsquare divides c_square−c_nonsquare² (since X_square=X_nonsquare²). If RHS zero then D_square=r_nonsquare D_nonsquare shares factor of c_square=c_nonsquare², contradiction gcd(X_square,c_square)=1. Thus per fixed orientation pair at most one label over all shifts in finite fixed menu once exponents large. The earlier prime-base all-menu separation is already published; only all odd composite-base exact oriented order, uniform moving-base proof, and corresponding orientation multiplicity bound are extension.

Named arithmetic inputs: BHV as above; BEG Thms2.1–2.3 arXiv:1301.7168 (not re-proved). This is a uniform class-order theorem on arbitrary actual removed squareparts, even with moving bases. Still no generic isolated square-owner exclusion or #1102 solution.


## Irreducibility of every imaginary reciprocal radical polynomial (short addendum)
Use the independently checked uniform exact imaginary orientation theorem with its notation; D>4 and M sufficiently large depending c. η=−α/barα=−α²/(rM) has norm1, η+η⁻¹=2−C0/M, C0=4c/λ². For M sufficiently large, η is nonreal (trace strictly between −2 and2), hence K=Q(η).

First η is not a proper power in K^×. If η=θ^k then norm θ=1 (imaginary norm positive rational), and exact oriented valuations give k|s and (θ)=B^{s/k}barB^{−s/k}. Since B barB=(U), class [B]^{2s/k} is trivial, so t|2s/k. By the exact order theorem, t=2s (nonsquare c), or t=s or t=s/2 (square exception). Therefore k|1,2 or4, respectively. Any k>1 would be even, making η a square in K. From η=−α²/(rM) this would require −rM to be a square in K=Q√(−rD). A negative rational is a square in this imaginary quadratic field precisely if its quotient by −rD is a rational square; here quotient M/D is not a square because gcd(M,D)=1 and D squarefree >1. Contradiction.

We must also exclude the Capelli exceptional case η=−4z⁴ for z∈K. Such an identity forces α²/(rM)=4z⁴, so positive rational rM is a square in K. A positive rational square in imaginary quadratic K is a square in Q (if (a+b√−d)² is rational then ab=0, and the nonrational pure-imaginary case gives negative value). Coprimality of r,M yields r=1 and M=Q² integer square. Norm equation N(z)⁴=1/16 gives N(z)=1/2, positive. Then α/Q=±2z², hence its fixed trace A0/Q, A0=2w/λ>0, equals ±2[(Tr z)²−1]. Therefore with T=Tr z∈Q,
 T²−1=±A0/(2Q), nonzero.
Write T=A/B reduced, B≥1. As denominator B² of T² divides 2Q we have B≤√(2Q). Since A²≠B², |A²−B²|=||A|−B|(|A|+B)≥B. Thus A0/(2Q)=|T²−1|≥1/B≥1/√(2Q), impossible once Q>A0²/2. Hence no Capelli obstruction for sufficiently large M.

By Capelli binomial criterion, T^m−η is irreducible in K[T] for every m≥1. A root θ has θ^m=η, hence determines K. Degree over Q is 2m. Consequently the negative-shift imaginary reciprocal polynomial
 P_m(T)=T^{2m}−(2−C0/M)T^m+1
is irreducible over Q for every m≥1, uniformly all actual X odd/8-divisible as in the theorem with D>4 and M large. In particular this holds uniformly all moving composite bases b coprime fixed c at large n. This is the negative-sign dual of the elementary positive companion radical theorem; unlike positive sign there is no square branch because D>4 excludes it. No class-group assumption beyond the exact order theorem, no squarefree infinitude.
