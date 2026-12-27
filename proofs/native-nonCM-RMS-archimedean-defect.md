# Archimedean defect required for native integer-profile failure over a fixed non-CM core

This note extends the earlier [fixed CM core rigidity](native-fixed-CM-core-cyclotomic-rigidity.md) to arbitrary fixed number fields by replacing the CM hypothesis with a bound on the mean-square archimedean size of the integer satisfying the norm identity. Its consequence is a lower bound on the archimedean conjugation distortion of every generator of an exceptional signed principalization relation. It is not an exclusion of actual native square divisors.

## 1. Statement

Fix any number field F, not necessarily CM (it may be replaced by its normal closure). Put F^cyc=F Q^ab. Let N≥3, z primitive of order N, K=Q(z), α_σ=2−σ(z) for orientations σ∈Gal(K/Q), β=∏α_σ^{k_σ} with k=Σk_σ≥1. Let q be an algebraic integer in F^cyc satisfying

q bar q = β bar β,

where bar is ordinary complex conjugation in a fixed complex embedding. Write H=√M(q), where M(q) is the mean square of the complex moduli of all algebraic conjugates of q. Fix 0<ε<1/2. Assume that N is sufficiently large depending on F and ε, and

H≤(log N)^{1/2−ε}.

Then the valuations of q at all primes above actual native primes (rational primes p with ord_p(2)=N) have the following property: if for each base prime P_{i,σ} owning α_σ the normalized valuation

v_Q(q)/(e(Q/P_{i,σ}) h_i)

is independent of the prime Q above P_{i,σ} (in any finite subfield containing q and K), this normalized value must be a nonnegative integer and be constant across all native owners i in the same fixed K-limb at orientation σ. Here h_i=v_{P_{i,σ}}(α_σ); the fixed K-limb is the full α_σ except when the dyadic part of N equals 4, in which case it is one of the two universal limbs already in K.

In particular consider any signed fractional ideal relation formed from actual native owning primes P_{i,σ} that becomes principal in a finite E⊂F^cyc containing K:

(∏_{i,σ} P_{i,σ}^{e_{i,σ}}) O_E=(γ).

Take δ_{i,σ}=e_{i,σ}−e_{i,cσ}, k_σ=max_i ceil(max(δ_{i,σ},0)/h_i), k=Σk_σ≥1. Define the archimedean distortion

D_2(γ)=(mean_τ |τ(bar γ)/τ(γ)|²)^{1/2},

with τ ranging over embeddings of any sufficiently large normal field containing γ (the value is independent of this field). If the normalized profile δ_{i,σ}/h_i is nonintegral or nonconstant over any fixed K-limb (including omitted actual owners), then every generator γ of this relation satisfies

D_2(γ)>3^{−k}(log N)^{1/2−ε}.

For fixed bounded k this grows polynomially in log N; for k=o(log log N) it is (log N)^{1/2−o(1)} in the usual sense of holding with every fixed smaller exponent. In a CM field D_2(γ)=1 exactly, which is why the earlier CM proof needs no balancing hypothesis. In a fixed arbitrary non-CM core the bound constrains every choice of units multiplying a generator.

## 2. The mean-square lift does not need CM

Use the trace-dual basis argument from the fixed CM core theorem, now replacing F by its normal closure over Q (no assertion that this is CM). Put F_0=F∩Q^ab; choose a fixed integral F_0-basis e_j, trace-dual e_j^*, and fixed positive integer D making every D e_j^* integral. The trace decomposition is q=Σ (e_j/D)a_j with cyclotomic integers a_j=Tr_{F M/M}(D e_j^* q), where M is a sufficiently large cyclotomic field and [FM:M]=d=[F:F_0]. By Cauchy–Schwarz on each trace and then averaging over all embeddings of M, one obtains M(a_j)≤d² house(D e_j^*)² M(q), because the embeddings of FM are exactly the d trace embeddings over each embedding of M. Loxton actually proves his bound for M(a_j), not just house(a_j)²: [1972 paper](https://matwbn.icm.edu.pl/ksiazki/aa/aa22/aa2216.pdf), §6 eq. (6.1) and the following deduction, give M(a_j)≥c s exp(−κ log s/loglog s) for minimal root-sum length s and any fixed κ>log 2, with c>0. Thus s≪_η M(a_j)^{1+η}, and the trace decomposition represents q as

q=Σ_{i=1}^S c_i ξ_i, c_i∈{e_j/D}, S≪_{F,η} H^{2(1+η)}

for every fixed η>0. This does not use CM, only the assumed bound on mean-square size. When the core F is Galois, conjugation is an automorphism of F and of every compositum F M with cyclotomic M. It need not be central.

We also have k=O(log H). Indeed over K, the geometric mean of the absolute values of β is Φ_N(2)^{k/φ(N)}. The cyclotomic product formula gives

log Φ_N(2)=φ(N) log 2 + O(1),

uniformly in N, since Σ_{d≥1}|log(1−2^{-d})| converges. For sufficiently large N this geometric mean is at least (sqrt 2)^k. Take absolute norms of q bar q=β bar β in a finite normal field containing the elements; conjugation permutes embeddings, so the geometric means of the conjugate moduli of q and β agree. The RMS is at least the geometric mean by AM-GM, so H≥(sqrt 2)^k. Consequently 3^k≤H^{2 log 3/log 2}, and the exponent 2 log 3/log 2 is less than 4.

Apply the same rational-coordinate lift: use the fixed F_0-coefficient expansions of c_i bar c_j and 1, impose the fixed-order generator relation for their cyclotomic coefficient roots, and partition each rational zero-sum list into minimal subsums. No CM property was used anywhere in that argument. Use the sharpened [Conway–Jones torsion budget](native-CJ-torsion-budget.md), in which the common multiplier is the lcm of actual reduced exponents of minimal subsums. For total list length L≪_F S²+3^k it has log R≪sqrt(L log(2+L)); the remaining Smith/Hadamard row bound is unchanged. Thus

log exp(T) ≪_F sqrt((S²+3^k) log(2+S²+3^k))+(S+k+1) log(A_F(k+1)).

Choose η small so 2(1+η)(1/2−ε)<1. Under the assumed H bound, this is o(log N): S≪H^{2(1+η)}, 3^{k/2}≤H^{log 3/log 2}, and log 3/log 2<2. This threshold applies at all N. (For ranks with large powerful part the separate squarefree-multiplier criterion of the same note also suffices.) Every anchor g_σ therefore has nonzero free image. Torsion specialization yields in the Laurent polynomial ring over a finite field F_1⊂F^cyc, containing F and some cyclotomic field,

Q Q* = ∏_σ (A_σ A_σ*)^{k_σ},
A_σ=2−η_σ Y_σ^{b_σ},

where η_σ is a root of unity, b_σ≥1 and Y_σ is primitive in the free lattice. Star is actual conjugation on the coefficient field followed by reversal of exponents. D Q is integral coefficientwise, and evaluation of free generators into actual roots sends Q to q and A_σ to α_σ. The difference from the CM case lies only in binomial factorization.

## 3. A bounded higher-radical denominator lemma

For each integer g≥1, write t=2^{1/g} for the positive real root. The maximal totally real subfield of Q(t) has degree at most 2 over Q. To see this, X^g−2 is irreducible by Eisenstein. Write an element a=Σ_{i=0}^{g−1} a_i t^i with a_i∈Q. Its conjugate values are Σ a_i t^i ζ_g^{ij} for j=0,...,g−1. If all these values are real, finite Fourier inversion gives

a_i t^i=a_{g−i} t^{g−i}  (1≤i≤g−1)

(the coefficient at i=0 is already real). For i≠g−i, either both coefficients are zero or t^{g−2i} is rational. The latter is impossible since the rational 2-adic valuation would be (g−2i)/g, a nonintegral number for i≠g/2 in this range. Thus only i=0 and (when g even) i=g/2 can remain; a lies in Q or Q(sqrt 2), respectively. Conversely that subfield is totally real, proving the claim.

The intersection Q(t)∩Q^ab is totally real (it is real and abelian over Q), hence has degree at most two. By the Galois compositum degree formula, [Q(t)Q^ab:Q^ab]≥g/2 (equivalently apply the finite formula in a cyclotomic field containing the intersection and pass to the limit). Therefore whenever 2^{1/g}∈F^cyc we have

g≤2[F^cyc:Q^ab]≤2[F:Q].

This conclusion holds irrespective of whether F is CM.

## 4. Binomial factors and their higher universal limbs

For an anchor binomial A=2−η Y^b extend the primitive free direction Y to a basis of the free lattice. Enlarge the coefficient field F_1 to a finite field F_2⊂F^cyc containing μ_b and a root-of-unity bth root of η^{−1}. The splitting extension of Y^b−2/η over F_2 has a cyclic Kummer group of order d|b acting on the roots by multiplication of a chosen root by the unique subgroup of μ_b of order d. Hence there are g=b/d irreducible factors

Y^d−λ_j,  λ_j^g=2/η  (j=1,...,g),

and after removing a root-of-unity phase from λ_j we have 2^{1/g}∈F_2. By §3 all such g are bounded by 2[F:Q]. An irreducible factor over F_1 is a product of a subset of these half-or-higher radical factors; no more refined classification over F_1 is needed.

Every monic irreducible representative over F_1 has integral coefficients, since it divides the monic polynomial Y^b−2/η with integral coefficients and its roots are integral. Its leading coefficient is a unit. Star representatives are also primitive. Laurent UFD uniqueness therefore expresses Q as a scalar u times a free monomial and a submultiset product of these integral factors and stars, allowing all associations between distinct anchors. Local coefficient content of the product is one, while D Q is integral. Comparing content of Q Q* with the right side gives v_q(u)+v_q(bar u)=0 and v_q(u)≥−v_q(D); hence u is a unit outside the fixed rational primes dividing D, as in the CM proof.

Under the actual free-character evaluation, each factor Y^d−λ_j becomes, up to a root-of-unity unit, a higher universal limb

1−ρ_j,    ρ_j^g=2/σ(z).

Indeed divide by the evaluated Y^d (a root of unity) and use A's evaluation 2−σ(z). All such roots lie in the finite compositum extending F_2 and the evaluated roots, inside F^cyc. Star factors evaluate to conjugate higher limbs, for the conjugate orientation.

For a common orientation σ, the full binomials coming from A_σ and A_{cσ}* may have different radical counts g. Let G be the least common multiple of all these g (take G=1 if none occur). Then G divides the fixed integer lcm(1,2,...,2[F:Q]); in particular for sufficiently large N all native primes p>N are prime to 2GD. We can choose a universal root ρ with ρ^G=2/σ(z) in the compositum of the existing radical fields and roots of unity: for each g choose ρ_g^g=2/σ(z), and choose integers a_g satisfying Σ_g a_g (G/g)=1 by Bézout. Then ρ=∏_g ρ_g^{a_g} has the required Gth power. Adjoin μ_G if necessary, still within F^cyc.

Each g-limb 1−ρ_j is a product of some G-limbs 1−ζ_G^a ρ: choose ρ_j as a (G/g)th power of one of the G roots (possible since the power map onto the g roots is surjective) and use 1−X^m=∏_{ζ^m=1}(1−ζ X). Hence the evaluated Q factorization can be refined orientationwise into a product of universal G-limbs and their conjugates with integer multiplicities. The G-limbs are pairwise coprime at every prime over p>N: their differences are ρ times a difference of distinct Gth roots of unity, whose possible support is over 2 or primes dividing G. Equivalently their reductions at p∤2G have distinct nonzero roots since X^G−1 is separable.

## 5. Galois descent makes the higher limb counts constant on the original K-limb

For a fixed orientation after this common-limb refinement, consider the splitting field K'' of X^G−2/σ(z) over K. It is contained in the above finite compositum. Over the cyclotomic field K (and its cyclotomic enlargement containing μ_G and the phase root), the argument of the absolute abelian theorem shows that the binomial is irreducible or splits into exactly two irreducible half-degree factors. Indeed the analogous g in §4 is at most two because no real pure radical 2^{1/g} with g>2 can lie in a cyclotomic field. If the binomial remains irreducible after that enlargement, it is irreducible over K. Otherwise it has exactly two monic irreducible half-degree factors there; a factor over K must be a product of a subset of those factors, so the binomial splits over K precisely when each individual factor is defined over K, equivalently when G is even and sqrt(2/σ(z))∈K. The two orbits in that case correspond to the roots whose (G/2)th power is each of ±sqrt(2/σ(z)); the product of the G-limbs in either orbit is exactly 1∓sqrt(2/σ(z)), the corresponding original fixed K-limb. In the irreducible case the sole orbit's product is 1−2/σ(z), a root-of-unity unit times α_σ.

For any actual owning base prime P_{i,σ} of odd native p>N, exactly one G-limb contributes the full valuation at each prime of K'' above it, since the G-limbs are coprime at p. In the reducible case this limb must lie in the orbit belonging to the fixed K-limb owning P; in the irreducible case there is only one orbit. Every limb in that orbit occurs at some prime over the same P, because Gal(K''/K) acts transitively on that root orbit and fixes the base P, carrying a prime with a vanishing limb to one with any specified conjugate limb. This remains true after extending further to the ambient finite field, regardless of its ramification. If G is odd and K already has two fixed square-root limbs, the irreducible case gives constancy across the full α_σ, which is stronger than the required constancy within either fixed limb.

The scalar contribution u at p is zero, and at a prime above P no orientation other than σ has positive valuation (because the primitive root congruent to 2 at P is unique). Thus the normalized valuation of q at that prime equals the nonnegative integer multiplicity of the unique active G-limb at that orientation. By the hypothesis of §1 the normalized value is independent of which prime above P is chosen. Transitivity therefore forces the multiplicity to be constant across its entire K-irreducible orbit, and consequently the same for every actual owner of the corresponding fixed K-limb. This establishes the mean-square valuation statement (and in particular its bounded-house specialization).

Finally for a signed principalization relation form q=β bar γ/γ as in the absolute profile proof, working in a finite normal subfield of F^cyc containing E and its conjugates. Its valuations at extended native primes are e(Q/P)(k_σ h_i−δ_{i,σ}), so it is integral, and q bar q=β bar β. Its RMS size is at most 3^k D_2(γ), because every embedding of β has absolute value at most 3^k. If D_2(γ)≤3^{−k}(log N)^{1/2−ε}, the mean-square theorem would give k_σ−δ/h as a constant integer on every fixed K-limb, contrary to a profile failure. This proves the claimed distortion lower bound for every generator, without any CM hypothesis.

## 6. Scope

The core F is fixed, and the cutoff on N depends on its degree, trace-denominator and coefficient representation constants. We do not show that a principalizing field has a generator of sufficiently small RMS archimedean distortion. In particular this is not a proof of nonprincipalization for arbitrary non-CM cores in the pure low-depth cases where the simpler norm argument allows a denominator; it instead measures the obstruction every such principalizing generator would have to overcome. The mixed-support case already has a stronger norm-only impossibility for every fixed F as N grows. The result is a precise extension of native norm lifting beyond CM and a limitation on balanced low-house certificates. No priority claim is made.


## 7. Quantitative moving non-CM cores

Combining the preceding mean-square argument with the [quantitative moving-core trace basis](native-quantitative-moving-CM-core-rigidity.md) and the direct algebraic-coefficient budget of [the companion torsion note](native-CJ-torsion-budget.md), §5, gives a uniform version allowing F to vary with N, without any CM hypothesis.

Let F/Q be a finite Galois field, A=F∩Q^ab, r=[F:A], D=[F:Q], Δ=|disc(F)|. As before q is integral in FQ^ab and satisfies q bar q=β bar β, k≥1, H=√M(q). For fixed 0<ε<1, suppose

2 log H + 2r log Δ + 10r log(2r) ≤ (1−ε) log log N.       (7)

Then the exact integer fixed-K-limb profile of §1 holds uniformly for sufficiently large N in these varying data.

Indeed the quantitative small-integral-vector and relative trace-denominator estimates from the cited moving-core proof do not use CM up to the point of bounding house(q). They give an A-basis e_j of house ≤√Δ, d=det of its relative trace matrix, and

house(d e_j*)≤r! r^r Δ^{r−1/2},  d e_j* integral,   B_F=|Norm_{A/Q} d|≤ r^{2D} Δ^D.

For q=Σ(e_j/d)a_j with a_j the relative traces of d e_j* q, use mean-square Cauchy–Schwarz in place of house: √M(a_j)≤ r house(d e_j*) H. Loxton's mean-square bound consequently gives, with any fixed η>0, a root representation of length S with

log S ≤ 2(1+η) log H + 2(1+η) r log Δ
    + (4(1+η)r+2(1+η)+1) log(2r) + O_η(1).

The coefficients lie in F and e_j/d becomes integral after multiplication by d. The direct Dvornicich–Zannier lift therefore uses at most S+k generators, original term count L≤S²+3^k, and

log exp(T)≪ a+sqrt(a L log(2+a L))+(S+k)log(4+2k),   a=[A:Q].

As in §2, independently of CM, H≥(sqrt 2)^k, hence k=O(log H) and 3^{k/2}≤H^{log3/log2}<H². Choosing η small depending only on ε, (7) gives S≪(log N)^{1−ε/2} and the same upper bound (or better) on 3^{k/2}. Minkowski gives a≤D=O(log(2Δ))=O(log log N). Thus the torsion bound is o(log N) uniformly and all anchors remain nontorsion.

The higher-radical denominator bound in §3 now gives g≤2D, and their common refinement G divides lcm(1,...,2D). Chebyshev's prime-power estimate gives log G=O(D)=O(log log N). Also log B_F=O((log log N)²)=o(log N), exactly as in the moving-core proof. Therefore all high native p>N avoid 2G B_F, both the higher limb support coincidence and the scalar-content denominator. The UFD comparison uses dQ integral in place of DQ integral, so the scalar is a unit away from rational primes dividing B_F (the same is true for bar d by invariance of absolute norm). Conjugation is an automorphism of the normal coefficient field although not necessarily central. The higher-limb descent of §§4–5 is otherwise unchanged.

Consequently, for any violating signed principalization relation in a finite subfield of such a moving FQ^ab, every generator γ has the explicit lower bound

D_2(γ)>3^{−k} Δ^{−r}(2r)^{−5r} (log N)^{(1−ε)/2},

uniformly for the nontrivial range. To see this, if the bound failed then H≤3^k D_2(γ) would give (7), since 2k log3 cancels upon inserting 3^{−k}. This lower bound is of course informative only when its right side is at least 1. For CM E the ratio is identically unit modulus, so D_2=1 and the same condition recovers the moving CM criterion. For arbitrary non-CM E there is no assurance of a small-distortion generator; the result constrains such generators but does not prove nonprincipalization in larger moving fields.
