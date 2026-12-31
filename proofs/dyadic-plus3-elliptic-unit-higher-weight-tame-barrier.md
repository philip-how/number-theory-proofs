# Exact higher-weight anti elliptic-unit trace and growing tame-weight barrier at actual +3 h=2 owners

31 December 2026. This is a genuinely different elliptic-unit method analysis, extending the published first-digit slope cancellation. It exhibits anti S-units whose higher complex formal logarithmic coefficients are *all nonzero*, but proves that no fixed higher coefficient can restore the missing actual first local digit, even if one raises the torsion division level arbitrarily. It also identifies the first potentially active growing weight and an algebraic congruence. It is NOT a generic square-owner exclusion.

## 1. Setup and exact higher coefficients

Use an actual sufficiently large plus-three row as in the existing first-digit barrier: A=2^n+3=Tz₀², n=3s+r, r∈{0,1,2}; E:y²=x³+B, B=3·2^(2r), P=(2^(s+r),2^r z₀√T), K=Q(√T), C=Q(ζ₃), O=Z[ζ₃]. By the established primitivity theorem the actual quadratic twist has a rational nontorsion point. Write ψ for its untwisted CM Hecke character of infinity type 1 and χ for the quadratic ideal character of CK/C. Coates–Wiles gives L_C(barψ χ,1)=0, as used in the published first-digit barrier.

Choose a positive rational integer m supported on primes of 6T, containing the conductors of ψ, χ and K, and F=C(E[m]), G=Gal(F/C), so CK⊂F by the Weil pairing. We may take m arbitrarily divisible by these supports. Let R∈E[m] be a primitive O/m-module generator, so its annihilator ideal is (m). Let f_R be a rational function with divisor m(R)−m(O_E); it exists by the elliptic principal-divisor criterion and can be chosen over F (e.g. the line/vertical-line factorization). Normalize with the formal parameter t=−x/y so that φ_R(t)=c_R^{-1}t^m f_R(t) has constant term 1. Set
 U(t)=∏_(g∈G) φ_(gR)(t)^{χ(g)}.
The choices of scalar in f_R do not affect φ_R. The principal divisor construction through chord/tangent and vertical functions shows that U has integral formal coefficients at every good p∤m and that its evaluation on connected p-primary torsion is a genuine S-unit in CK(E[p^k]) as in the existing first-digit barrier. This extends to any fixed k, because the p^k-torsion point has order a power of p, still coprime to m; all good exterior reduction arguments remain unchanged. Galois χ-weighting puts each formal coefficient in CK and yields τU=U^−1 for the quadratic involution over C.

Use complex uniformization Λ=ΩO and analytic coordinate w₀ on E(C), with x=wp(w₀), y=wp'(w₀)/2 and t=w₀+O(w₀^2). For integer j≥3 define
 E_j(z,Λ)=Σ_(ω∈Λ)(z+ω)^−j.
The sum is absolutely convergent away from the lattice; E_j(εz)=ε^−j E_j(z) for each CM unit ε. Write z_R for the torsion coordinate of R. The exact coefficient identity is
 [w₀^j] log U(t(w₀)) = −(m/j) Σ_(g∈G) χ(g) E_j(z_(gR),Λ).       (1)
To see this, the logarithmic derivative of a meromorphic elliptic function with torsion divisor Σ n_i(z_i) is Σ n_i ζ(w₀−z_i) plus a constant, by matching simple poles and residues; the difference is holomorphic elliptic. For j≥3 the (j−1)-th derivative of ζ at a nonlattice point w is (−1)^(j−1)(j−1)!Σ(w+ω)^−j, since at least two derivatives kill the compensating linear terms. At w=−z_i the signs simplify to −(j−1)! E_j(z_i). Dividing the Taylor coefficient by j! gives −E_j(z_i)/j. All universal contributions from the origin and from normalizing t^m rather than w₀^m vanish in the χ-weighted sum (Σχ=0). The exponential/linear ambiguity affects only degree one. This proves (1), with no unproved transport of Eisenstein functions under Galois.

For completeness the weighted torsion trace has the exact classical Hecke expression at every j≥3, not just j=1. As in the first-digit proof, write ψ((b))=ε(b)b for b∈O coprime to m, with finite ε valued in O^×, and write
 ρ_j(b)=χ((b)) ε(b)^−j.
CM torsion reciprocity realizes g=Art((b)) by the scalar ψ((b)) on E[m], and the surjective map (O/m)^×→G has equal-sized fibers. For a torsion point with primitive annihilator (m') dividing (m), z=Ω a/m' with gcd(a,m')=1, the trace is zero if ρ_j does not factor through (O/m')^×, by summation over the reduction kernel. Otherwise it is, up to nonzero fixed multiplicity and the unit-modulus factor ρ_j(a)^−1,
 (Ω/m')^−j Σ_(α∈O\{0}, gcd(α,m')=1) ρ_j(α) α^−j
 = 6(Ω/m')^−j L_(m')(barψ^j χ,j).                       (2)
Indeed ρ_j(α) α^−j=(barψ^j χ)((α))/Norm(α)^j, invariant under all six units, so summing elements is six times summing ideals. This is absolutely convergent for j>2 and the imprimitive Hecke Euler product is nonzero there: each local reciprocal factor has parameter of absolute value Norm(𝔮)^−j/2<1, and the sum of their absolute values converges. For the primitive R chosen above m'=m, the factor-through condition holds automatically. Thus the coefficient (1) is nonzero for EVERY integer j≥3. For j=1 the established weight-one barrier instead gives exact zero. We make no claim about j=2 (it is not needed).

The coefficient in (1) is an algebraic number in CK: the analytic formal coordinate is the characteristic-zero elliptic logarithm z(t), whose coefficients are rational over the base and whose first coefficient is 1. Consequently this complex coefficient identity gives an exact algebraic value, not just an asymptotic complex magnitude.

## 2. Tame projection at arbitrary p-power torsion level

Take any actual p>7 with exact depth two in A; p∤6T and p∤m. At a chosen connected CM place (ordinary split p) or the unique CM inert place, write Q=p or Q=p² respectively, O_p the corresponding unramified local CM coefficient ring (Z_p or Z_p[ζ₃]). The CM connected formal group and primitive p-primary torsion parameter have full scalar tame inertia of order Q−1, fixing CK because CK is unramified at p. The exact relative conductor ladder from the prior theorem holds over every level-k full torsion field: actual connected translation group V_k is O_p/p^k, with first break 1 and order-p^a characters of conductor 2Q^(a−1). In the split case project local Artin to the connected axis; local unit input has zero opposite-axis image.

A tame scalar a∈μ_(Q−1) acts on the formal group by [a]. The integral formal coordinate
 W(t)=(Q−1)^−1 Σ_(a∈μ_(Q−1)) a^−1[a](t)
has first term t and satisfies W([b](t))=b W(t), by changing the summation index. The formal [a] exists integrally by the CM p-adic formal endomorphism action (equivalently, limits of the integral CM endomorphisms modulo growing powers). Thus the inverse t(W) is integral, and for a primitive connected torsion parameter θ_k the value W_k=W(θ_k) is a uniformizer. The local tame automorphism σ_a acts by σ_a(W_k)=aW_k and fixes all coefficients of U(t) at the unramified base.

Consider the pro-p local unit group as Z_p-module (multiplicative powers). In split p define
 e=(p−1)^−1 Σ_a a^−1 σ_a.
In inert p define instead
 e=(Q−1)^−1 Σ_a (a^−1+a^−p) σ_a.
The second coefficients lie in Z_p because they are traces from the unramified quadratic ring. Both are exact idempotents (the inert one is the sum of the two conjugate tame-character idempotents after scalar extension). Acting on actual connected V_k, in both cases e is the identity, since σ_a acts as multiplication by a and sums of nontrivial powers of μ_(Q−1) vanish. Inert p uses Σ a^(1−p)=0, since 1−p is not divisible by Q−1. By equivariance of local Artin reciprocity,
     Art_conn(U(θ_k)) = Art_conn(U(θ_k)^e).             (3)
The action on the formal series itself is defined by the same product of binomial Z_p-powers, substituting aW. These powers preserve integral coefficients and constant 1. Formal logarithms in characteristic zero then give the exact coefficient projector:
 split: retain only j≡1 mod(p−1);
 inert: retain only j≡1 or p mod(p²−1).                 (4)
Here the coefficient ring can be extended unramified to contain the Teichmüller units; the construction descends by the displayed Z_p exponents. No analytic convergence of a formal logarithm evaluated at torsion is used. The integral product defining U^e is what is evaluated at W_k.

The formal elliptic logarithm z(t) also transforms by z([a]t)=a z(t), so z(t(W))=W+terms of degree ≡1 mod(Q−1). Therefore the same weight projector (4) applies to the complex analytic/formal coordinate z used in (1), after formally substituting z=z(t(W)). Its degree-one coefficient is zero by the known central L-value trace. The smallest remaining compatible degree is exactly p, both split and inert. Thus
      U^e(t(W)) = 1 + c_p W^p + O(W^(p+1)),
where c_p is the nonzero algebraic coefficient (1) at j=p (no lower weight can contribute, and z(W)=W+... has derivative 1). In particular c_p is integral at the chosen p-place, because the projected binomial product is integral, and
      Σ_g χ(g) E_p(z_(gR),Λ) ∈ p·O_(CK,𝔭)
under its algebraic identification: m is a p-unit and (1) gives c_p=−(m/p) times this trace. The trace is nonzero in characteristic zero but divisible by p. This last integrality congruence actually follows from rank-induced degree-one vanishing and tame projection at any good p∤m; it is not uniquely diagnostic of an actual owner.

For k=1 the actual relative connected conductor is 2. Since p>7, (3) and U^e∈U^p imply Art_conn=0 locally, even before any summation over split places. For all larger k, all fixed-degree formal logarithmic coefficients j>1 are still removed once p>j; only the growing weight set (4) can enter actual Artin. The first potentially effective coefficient now grows with the unknown owner p and is the algebraic critical-value trace at j=p, not a fixed noncentral L-value. At k≥2 conductor 2Q might detect some of these growing weights, but their nonzero characteristic-zero size alone says nothing about the required reductions or possible cancellations between growing weights. In particular the exact c_p≠0 does not imply a nonzero Artin image.

## 3. Scope and method barrier

This constructs a single explicit torsion-supported anti S-unit function with all formal logarithmic weights j≥3 nonzero, while establishing their exact growing tame-weight selection under the actual Kummer conductor. Thus replacing the missing central weight-one slope by any fixed higher nonzero weight fails at exact-depth-two owners, regardless of how high a p-division level is taken. The natural next analytic question is a growing-weight p-adic congruence/explicit reciprocity problem, not merely complex L-value nonvanishing. The existing global anti-unit local-norm constraints at actual owners remain entirely compatible. No generic h2 singleton is excluded.

# Exact split h=2 level-two global cancellation of the first growing elliptic-unit weights

31 December 2026. Addendum to the just-pinned higher-weight tame-selection result. This is a further mechanism barrier, not a square-owner exclusion. For split p it shows the global principal-idele relation at the next division level is *automatically vacuous* on the two first allowed growing weights of these anti torsion-supported functions, even though individual local Artin images need not vanish.

Use all notation of the preceding note and assume actual p>7 with p≡1 mod3 and v_p(2^n+3)=2. Work at full p² torsion and relative p²-division extension:
 L=CK(E[p²]), M/L actual relative translation V=E[p²]≅(Z/p²)^2.
Fix the CM prime π over p. The full G=Gal(L/C) is (Z/p²)^×²×C₂, with [L:C]=2p²(p−1)² and all primes at π having ramification e=p(p−1). The connected π-axis has relative breaks 1 and 2p−1, conductor 2p; the opposite-axis relative inertia contributes nothing to this projection for units. These are the earlier exact conductor/anti-S-unit theorems.

Let U(t) be ANY normalized χ-anti torsion-supported function from the preceding note whose formal degree-one logarithmic coefficient vanishes (the actual rank argument proves this for all such U). In the tame-linearized integral coordinate W at the chosen connected axis, apply the exact local idempotent e_1=(p−1)^−1Σ a^−1 σ_a. The local Artin projection is unchanged. The projected formal logarithm retains only degrees 1 mod(p−1), and degree one is zero. Therefore, through degree 2p−1, the projected unit itself is
     U^e₁(t(W)) = 1 + c W^p + d W^(2p−1) + O(W^(2p)).
Indeed no product of two positive retained logarithmic degrees enters below 2p. The coefficients c,d are integral in the unramified base at π by the integral binomial construction, and are anti under τ (formal log of τU=U^−1). With C_π=Q_p they satisfy c/√T,d/√T∈Q_p and are p-integral, since p∤T. The formal coordinate W has coefficients in Q_p (it is the tame-linearization of the connected CM formal group over Q_p).

At each prime 𝔭 of L over π let W₂ denote the value of W on the fixed primitive connected π²-torsion parameter; it is a uniformizer. The equality of these normalizations across primes is by evaluation of the same p-adic power series in the same global torsion point. Since v_𝔭(p)=p(p−1)≥2p, reduction modulo W₂^(2p) has characteristic p. Let b be any unramified lift of the unique residue pth root of c. Then
   U^e₁(θ₂) ≡ (1+b W₂)^p (1+d W₂^(2p−1)) mod U^(2p).
Here b^p≡c modulo p, all mixed binomial terms vanish modulo the indicated uniformizer power, and the factor cross term has degree>P conductor. Thus the connected Artin projection is a sum of two contributions in pV_π:
 p Art_conn(1+bW₂), and Art_conn(1+d W₂^(2p−1)).
The first depends only on the first quotient V_π/pV_π, and the second only on the final local digit U^(2p−1)/U^(2p) by the exact conductor.

Both first and final digit maps have the same trace shape individually. At a chosen prime, with normalized uniformizer powers W₂^j√T (j=1 or 2p−1), residue-coordinate transformation under a decomposition automorphism has character
 ξ=χ_π χ_T,
because χ_π^j=χ_π for both weights. The target's mod-p connected translation line (respectively the pV_π line) has precisely ξ under conjugation. Cancellation of the character leaves a residue-Galois-invariant F_p-linear functional, hence a nonzero multiple of the finite-field trace. This is the same proof as the existing first-digit trace theorem, applied also at the nonzero final break. At both j, transport by the global G gives proportionality constants independent of 𝔭, as the normalization W₂^j√T transforms by ξ. Thus after identifying pV_π with F_p, the two contributions have shapes
    κ₁ Tr_(κ_𝔭/F_p)(b/√T),          κ₂ Tr_(κ_𝔭/F_p)(d/√T),
where κ₁,κ₂ are fixed nonzero scalars (not asserted equal).

The second normalized residue is a single constant in F_p at every chosen prime. The first is likewise a single constant: let c₀ be the F_p residue of c/√T. Since the unique pth root of a unit in the residue closure of Q_p fixes F_p and acts on √T by its quadratic Frobenius sign, b/√T=(T/p)c₀ modulo 𝔭. (If c has zero residue choose b=0 and this remains true.) Therefore if t is the number of primes over π and f their common residue degree, the sums of the two connected Artin contributions over all such primes are each their corresponding scalar times
       tf = [L:C]/e = 2p(p−1) = 0 in F_p.
This includes f divisible by p (finite-field trace of an F_p constant is f times that constant). At opposite CM places local unit Artin has zero chosen-axis projection; all other split/bad support facts are as in the preceding global anti-unit theorem. Consequently the principal reciprocity relation at level two imposes **no additional restriction** at all on either of the two growing formal coefficients c,d for these anti torsion-supported units: both projected global sums vanish separately, independent of their values.

The same statement with π and barπ swapped follows symmetrically. No per-place norm assertion is made in the split case. Inert p is different (there are only two primes of residue degree two and this p-divisible global degree cancellation does not apply). Larger k may have distinct combinations/coefficients and require separate analysis. No generic h2 owner has been excluded.