# Finite, effective local-logarithmic contact banks for eventually squarefree dyadic progressions

*AI-assisted partial result, 23 December 2026. This strengthens the [previous local-logarithmic rank obstruction](dyadic-eventual-squarefree-local-log-rank-obstruction.md) from a limiting span after finite deletions to a finite effective bank in two short blocks, with an explicit height and rank guarantee. It is conditional on eventual squarefreeness (or the weaker premise in §4), not a proof or disproof of fixed-shift squarefree infinitude.*

## 1. Statement

Fix an odd nonzero integer c and a positive exponent class n≡b mod H. Suppose all sufficiently late terms 2^n+c in this progression are squarefree (take absolute values if needed). Let m≥2 with gcd(m,H)=1. Choose an Eisenstein root θ of θ^m=−2/c and write K=Q(θ), A=K⊗Q₂. The polynomial is Eisenstein over Q₂, so A is a single degree-m field extension. Put

  V=A/(Q₂·1+span_{Q₂}{log₂ ε: ε∈O_K^×}), π:A→V,
  L₀=Σ_{j=1}^m Z₂ θ^j,   Λ=π(L₀),    D=dim_{Q₂}V.

Here log₂ is the 2-adic logarithm, not a real logarithm. The lattice Λ is full in V. Dirichlet's unit-rank bound gives D≥r₂(K); this is floor(m/2) for positive c, and for negative c is (m−1)/2 if m odd or m/2−1 if m even. When D=0 (possible for small m and negative c) the lattice and vector assertions are vacuous. Choose T∈[1,H] with mT+1≡b mod H and set

  E=T m(m+1)/2−v₂(m!)+H m(m−1)(m+1)/6.                 (1)

For an odd prime p write d_p=ord_p(2). A prime is Wieferich when 2^(p−1)≡1 mod p², ordinary otherwise. For t≥1 define β_t=1−2^t θ. A contact ideal is a prime ideal 𝔭 of O_K above an odd p∤c at which β_t has positive valuation for some t≡T mod H. These are actual factors of the fixed shift since Norm(β_t)=1+2^(mt+1)/c.

Let F be any finite set of rational primes excluded from the bank, enlarged by the prime divisors of H. Let L be any positive multiple of H and of d_p for every odd p∈F which can contact the progression and does not divide c. It is harmless to include noncontact orders as well. Define just two finite blocks

  r_i=T+iH,  s_i=r_i+L,    i=0,…,m−1.

For each contact ideal 𝔭 off 2, associate the local vector λ(𝔭) as in §2.

**Finite bank theorem.** The Z₂-span of the actual contact vectors λ(𝔭) outside F occurring in these two blocks contains 2^E Λ. In particular the bank already spans V, with no closure over further t, and one can select D independent contact ideal vectors with determinant valuation at most D E relative to a Z₂-basis of Λ. All their rational prime owners satisfy

  p ≤ 2^[m(T+(m−1)H+L)+1]+|c|.                         (2)

Every such owner is Wieferich, every corresponding prime ideal has residue degree one, and its rational contact has exact valuation one. In particular it is not Wieferich to base |c| (when |c|>1): from p exactly divides 2^n+c and 2 is Wieferich, write −c·2^(−n)=1+pu mod p² with u nonzero, and raise to p−1.

For a distinct-rational-prime strengthening, enlarge F further by every Wieferich contact prime with

  d_p ≤ B=m(m−1)H.                                      (3)

This is a finite set since such p divides some 2^d−1, d≤B. One can use L divisible by lcm(1,…,B) for this additional freezing without identifying individual contacts. Then the same finite bank contains ceil(D/2) independent λ-vectors from distinct rational Wieferich primes, each with d_p>B and satisfying (2); the valuation of their wedge in Λ is at most ceil(D/2) E. The factor 2 is necessary for the stated simple counting argument: a rational prime could contact one row in each block, and the corresponding degree-one ideals need not coincide.

The rank-screen companion [fixed-shift rank bank](dyadic-fixed-shift-gcd-rank-barrier.md) has a stronger implication at c=±3,±5. Exact primitive-order gcd stripping shows that all supporting primes with d≤50000 are below the published Wieferich cutoff 6.7·10^15, not only those supporting squares: the maximal surviving primitive gcd's for |c|=3,5 were 4348114583017 and 2213360772835549, respectively. Hence for (3) with B≤50000, no previously unknown Wieferich prime needs adding to the low-rank freeze set; the two known primes suffice. This does not assert the premise of eventual squarefreeness for these shifts, even on a progression.

## 2. Finite freezing of actual factors and the ideal logarithm

A prime-square hit anywhere in the positive progression recurs arbitrarily late, because powers of 2 are periodic modulo an odd prime square and the modulus of the exponent progression can be included in the period. Thus the hypothesis implies squarefreeness at every positive exponent in the progression, not only its tail. The values are odd, so 2 causes no exception. An ordinary contact prime outside p|H would lift its tame hit to a square contact within the progression: moving by lcm(d_p,H), which is not divisible by p, runs through every principal-unit lift modulo p². Consequently all ordinary contact primes divide H.

For p∤2c the element θ is a local unit. The norm identity shows that every β_t contact has total p-adic norm valuation at most one, so at most one ideal above p can divide β_t, and if it does, its valuation and residue degree are both one. At a prime above p|c, β_t has a constant negative valuation, namely that of θ, since v_𝔭(θ)<0 and 2 is a unit there.

When p∈F is a potentially contacting Wieferich prime, d_p is also its order modulo p². When p∈F is a potentially contacting ordinary prime, p|H, so its order p d_p modulo p² divides L, because p∤d_p. Thus 2^L≡1 mod p² for every such prime. At a corresponding prime ideal, β_{r_i+L}−β_{r_i}=−2^{r_i}(2^L−1)θ has valuation at least two. Both contact valuations are at most one, so they agree exactly. Excluded noncontact primes have valuation zero in both rows, and valuations above c are constant. This proves simultaneous cancellation for every chosen row pair.

For a fractional ideal 𝔞 prime to the unique prime above 2 let g be the exponent of the finite class group of K, choose γ with (γ)=𝔞^g, and set λ(𝔞)=π(log₂ γ)/g. This is well-defined because changing γ multiplies it by a global unit; it is additive on fractional ideal products, and on a principal ideal of a 2-adic unit z it equals π(log₂ z). The logarithm is the usual local logarithm on units, annihilating torsion. All β_t are units above 2.

Therefore each difference

  π(log₂ β_{r_i}−log₂ β_{r_i+L})

is a finite integer linear combination of the λ-vectors of the actual remaining contact ideals in the two rows; all terms above excluded rational primes cancel exactly. The norm at a contact bounds p by (2).

## 3. The exact difference-log determinant

Both local logarithms are given by convergent power series. The θ,θ²,…,θ^m basis has coordinates for their difference

  C_{ij}=−Σ_{k≥0} (−2/c)^k · 2^{r_i(j+km)} (1−2^{L(j+km)})/(j+km),

for 1≤j≤m. Every term is in Z₂, since its valuation is at least r_i(j+km)+k−log₂^{real}(j+km)≥0. Here the notation log₂^{real} denotes the ordinary real logarithm to base two. Crucially 1−2^{Le} is a 2-adic unit for every positive integer e and every L≥1.

Set x_i=2^{T+iH}, i=0,…,m−1. Expand det C by multilinearity over the nonnegative choices k_j from the m column series. The exponents e_j=j+m k_j are positive and distinct. The determinant det(x_i^{e_j}) is an alternating integer polynomial divisible by

  D(x)=(∏ x_i) ∏_{i<l}(x_l−x_i).

The quotient is an integer homogeneous polynomial of degree mΣ k_j. Indeed each distinct primitive linear factor in D(x) divides the alternating polynomial, and these factors are relatively prime as irreducibles in the integer polynomial UFD. For all k_j=0 the determinant equals D(x). Since all x_i are divisible by 2^T, every relative determinant term has valuation at least TmΣ k_j.

The leading coefficient product is ∏_{j=1}^m [−(1−2^{Lj})/j]. For k_j≥1 the valuation of its relative replacement is

  v₂((−2/c)^{k_j} j/(j+m k_j)) ≥ k_j−log₂^{real}(j+m k_j)
                           ≥ k_j(1−log₂^{real}(2m)),

because the additional quotient (1−2^{L(j+mk_j)})/(1−2^{Lj}) has valuation zero, and (k+1)m≤(2m)^k for k≥1. The relative coefficient is 1 if k_j=0. Thus every nonleading term has valuation at least

  (Tm+1−log₂^{real}(2m)) Σ k_j >0,

using m≥2, T≥1. This also justifies convergence of the determinant expansion. The leading term cannot cancel. Since v₂(x_l−x_i)=T+iH for i<l, the exact determinant valuation is

  Σ_i (T+iH)+Σ_{i<l}(T+iH)−Σ_j v₂(j)=E.

This holds for every L≥1, regardless of its size. The adjugate of the Z₂-integral coordinate matrix then shows that these m finite differences span a lattice containing 2^E L₀. Projecting by π and using §2 proves the claimed finite lattice inclusion.

To obtain D independent ideal vectors with determinant valuation ≤D E, use the primitive functional argument with a basis of Λ. If the previous k selected vectors have wedge valuation w (minimum valuation among its coordinates), their span intersects Λ in a saturated sublattice which extends to a Z₂-basis. A primitive integral linear functional annihilating that span has f(Λ)=Z₂. Applying f to the finite lattice inclusion gives 2^E Z₂ contained in the Z₂-span of the values of all vectors; hence some new vector has v₂(f(value))≤E. In a basis adapted to the selected span, some complement coordinate of this vector has valuation ≤E, and the next wedge has valuation ≤w+E. Starting with the empty wedge yields the claim. This argument permits vectors outside Λ.

For the distinct-rational-prime version, each remaining p has d_p>B. Two contacts in either block would imply d_p divides mH times a nonzero integer of absolute value ≤m−1, impossible by (3). Each p therefore contributes at most two contact ideal vectors across the bank. Having selected k vectors at distinct rational primes, consider the span of **all** bank vectors over those k primes, of dimension ≤2k. When 2k<D, select a primitive functional annihilating this enlarged span using its saturated intersection with Λ. The same finite lattice argument supplies a vector over a new rational prime with f-valuation ≤E, independent of the selected ones, and gives the same wedge increment bound. This continues through k=ceil(D/2).

There is also a completely explicit iterative bound for D distinct rational primes without the low-rank cutoff: after each new owner p is chosen, add p to the excluded set and replace L by lcm(L,d_p); rerun the finite bank at that L. The same primitive complement argument yields a new rational owner each time. Height (2) holds at each stage with its updated L. The one-shot statement with the low-rank cutoff avoids this repeated enlargement for approximately half the dimension.

## 4. Extension to finitely many ordinary contacts, even without eventual squarefreeness

The exact determinant formula itself does not require squarefreeness or Wieferich primes. Suppose only finitely many ordinary primes divide terms 2^n+c in the specified progression. Enlarge F by all those ordinary contact primes and any desired finite exclusions (also include the primes dividing the fixed normalization if needed). For each odd rational p∈F off c, set

  V_p=max_i v_p(2^(m r_i+1)+c).

The norm guarantees v_𝔭(β_{r_i})≤V_p for each ideal above p, even if ramified. Choose L any common multiple of H and ord_{p^(V_p+1)}(2) for every such p. Then β_{r_i+L}−β_{r_i} has valuation ≥V_p+1 at every prime ideal above p, preserving all excluded valuations as in §2. The norm denominators above c remain constant without a congruence. Therefore the same finite lattice and height bound hold, and all remaining contact ideals are Wieferich. If degree-one ideals are desired in this extension, include the finitely many rational primes dividing the discriminant/index defining the integral generator cθ, as in the preceding local-log note. The one-shot distinct-prime count with rank cutoff can also use those exclusions: at an unramified degree-one contact, the residue field generated by cθ fixes its unique root mod p corresponding to the given t. Exact valuation one is specific to the eventual-squarefree premise and is not asserted in this extension.

## Verification and limitations

An [exact modular determinant check](../code/dyadic-finite-log-difference-check.py) tests the identity at many positive and negative odd c, varying m,H,T and tiny/large L, using only integer modular arithmetic and exact determinants. The checker passed all 117 displayed test cases (m through 16, including both signs and large L). The determinant proof applies uniformly, not just to tested instances.

The new restrictions provide an explicit finite-height certificate of the forced local-logarithmic lattice under the exceptional hypothesis. They are not an upper bound for the occurrence of Wieferich primes, nor an exclusion of the exceptional hypothesis itself, nor a solution to fixed-shift squarefree infinitude.
