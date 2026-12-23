# Exact Smith factors of finite dyadic local-logarithmic contact lattices

*AI-assisted partial theorem, 23 December 2026. This sharpens the [finite effective local-log bank](dyadic-finite-effective-local-log-banks.md) from a full-determinant lower inclusion to exact lattices and every Smith exponent. As an application to #1102 it is conditional on eventual squarefreeness, or on absence of all but finitely many ordinary contact primes, not a contradiction of those exceptional possibilities.*

Let m≥2, c an odd nonzero integer, θ^m=−2/c, A=Q₂(θ) (Eisenstein of degree m). Work in the full Z₂-lattice L₀ with basis θ,θ²,…,θ^m. For t≥1 put

  B_t=log₂(1−2^t θ)∈L₀.

Its jth coordinate, 1≤j≤m, is the convergent series

  −Σ_{k≥0} (−2/c)^k 2^{t(j+mk)}/(j+mk).

For a positive integer L also put B_t^{[L]}=B_t−B_{t+L}, whose series just multiplies each term by (1−2^{L(j+mk)}). Both are integral coordinate vectors because t(j+mk)+k−v₂(j+mk)≥0.

Fix a progression t_i=T+iH with H≥1 and 1≤T≤H; denote the Z₂-span of its first m rows B_{t_i}, i=0,…,m−1, by M₀.

## 1. All exact minor valuations

Take any 1≤k≤m, any increasing positive integer rows u₁<⋯<u_k, and any increasing coordinate indices 1≤j₁<⋯<j_k≤m. For the corresponding k×k submatrix of either B_u or B_u^{[L]} (with a **single common L** for all entries), its determinant is nonzero and its exact valuation is

  v₂(det) = Σ_{i=1}^k u_i j_{k+1−i} − Σ_{s=1}^k v₂(j_s).             (1)

Indeed expand multilinearly over choices a_s≥0 from the coordinate column series. Write e_s=j_s+m a_s. For the leading choice a_s=0, the determinant of the powers (2^{u_i j_s}) has expansion over permutations σ with terms of 2-adic valuation Σ_i u_i j_{σ(i)}. Strict monotonicity of both lists and the rearrangement inequality give a **unique** minimal term, the reverse permutation. Its valuation is A₀=Σ_i u_i j_{k+1−i}; therefore the leading determinant has exactly this valuation. The leading scalar column coefficients have combined valuation −Σ_s v₂(j_s) (the possible factors 1−2^{L j_s} are 2-adic units).

For any nonleading choice of the a_s, every term of the power determinant has valuation

  Σ_i u_i(j_{σ(i)}+m a_{σ(i)}) ≥ A₀ + m u₁ Σ_s a_s.

Thus the relative power determinant, divided by the nonzero leading power determinant, has valuation at least m u₁Σ_s a_s, even if its numerator has cancellation. The relative scalar coefficient in a column with a=a_s>0 has valuation

  v₂((−2/c)^a j_s/(j_s+m a)) ≥ a−log₂^real(j_s+m a)
                             ≥ a(1−log₂^real(2m)),

since (a+1)m≤(2m)^a. When a=0 the ratio is 1. The extra coefficient quotient for difference logs is (1−2^{L(j_s+m a)})/(1−2^{Lj_s}), always a 2-adic unit. Consequently every nonleading relative term of the determinant expansion has valuation at least

  (m u₁+1−log₂^real(2m)) Σ_s a_s > 0.

This simultaneously justifies convergence of the expansion (finitely many index tuples at bounded total) and excludes cancellation of the leading term. Formula (1) follows, uniformly for every positive common L. This argument is stronger than the full-size alternant calculation in the earlier note because it gives rectangular minors of every possible size and arbitrary nonconsecutive rows.

## 2. Exact lattice equality, not only a determinant lower bound

For k=m the exact determinant valuation of the first m progression rows is

  E = T m(m+1)/2 − v₂(m!) + H m(m−1)(m+1)/6.                        (2)

For any later row t=T+iH, i≥m, replace any one first-block row by B_t. After sorting, each t-coordinate of the new m-row list is at least the corresponding old one. Hence its determinant valuation given by (1) is at least E. Every Cramer coefficient of B_t in the first-block basis is therefore in Z₂. Thus M₀ is exactly the Z₂-span of **all** progression log rows, already finite and closed.

Now suppose L>0 is divisible by H. Every first-block difference B_{t_i}^{[L]} belongs to M₀ since both of its ordinary log rows are in the same progression lattice. Its full determinant valuation is also exactly E by (1). The difference lattice is a sublattice of M₀ of the same finite index in L₀, so they are equal. This holds for **any** such L, independent of the size of the freeze modulus. After projection to the local-log quotient V used in the earlier theorem, the two projected lattices are also exactly equal.

This sharpens the finite effective bank in a useful way: the contact-ideal span in that proof contains π(M₀) itself, the complete projected logarithm lattice of all progression rows, not merely a scalar sublattice of it. It need not equal the whole contact-ideal span.

## 3. Smith exponents and the sharp largest exponent

Write the elementary divisors of M₀ in L₀ as 2^{s₁},…,2^{s_m}, with s₁≤⋯≤s_m. Put D₀=0. By the determinantal-divisor theorem and (1), for every 1≤k≤m,

  D_k = min_{1≤j₁<⋯<j_k≤m}
        [ Σ_{s=1}^k (T+(k−s)H) j_s − Σ_{s=1}^k v₂(j_s) ],
  s_k = D_k−D_{k−1}.                                                  (3)

Indeed for a fixed column selection the minimal row list is the first k progression rows, because all the coefficients of the row exponents in (1) are positive. Formula (3) gives an exact integer dynamic-programming computation for the whole Smith list: process columns j=1,…,m in order, a column taken as the sth selected adds (T+(k−s)H)j−v₂(j). Store the minimum for each selected-column count.

The largest exponent has a closed form:

  S := s_m = mT + H m(m−1)/2 − min(T,v₂(m)).                          (4)

To see this, use j₁,…,j_{m−1} equal to all columns except j₀. Relative to the first m−1 columns, dropping j₀<m instead of m increases the power determinant valuation by Σ_{i=0}^{m−j₀−1}(T+iH); the scalar denominator valuation is −v₂(m!)+v₂(j₀). Thus D_{m−1} is the reverse-power cost of the first m−1 rows and columns minus v₂(m!), plus the minimum over j₀ of

  Σ_{i=0}^{m−j₀−1}(T+iH) + v₂(j₀).

The candidate j₀=m gives v₂(m). Every j₀<m gives at least T; if m is even, j₀=m−1 is odd and gives exactly T. If m is odd the candidate j₀=m already gives zero. Hence the minimum is min(T,v₂(m)). Subtracting D_{m−1} from D_m=(2) gives (4).

Consequently the **sharp** uniform scalar inclusion before projection is

  2^S L₀ ⊂ M₀, but 2^(S−1) L₀ is not contained in M₀.

The preceding bound used 2^E, with E generally cubic in m. The exact largest Smith exponent is quadratic. For example m=16,H=T=1 gives E=801 but S=135. This sharpness concerns the full logarithm lattice, not necessarily its quotient after removing global units and rational logarithms.

## 4. Application to actual Wieferich-contact banks

Under the premise and notation of the earlier finite effective bank, choose L as its common freeze period. Each first-block difference projects to a finite integer combination of actual nonexcluded contact ideal logarithms, so by §2 their Z₂-span contains π(M₀) exactly as a sublattice. In particular

  2^S π(L₀) ⊂ span_Z₂(actual finite bank),

with S given by (4). Every primitive functional test, and every independent-vector wedge step in that theorem (including the selection over distinct primes with the same low-rank exclusion), now has valuation bound S instead of E: the primitive functional on π(L₀) maps the contained scalar lattice onto 2^S Z₂. The actual prime-height, exclusion and native-depth bounds are unchanged. The primitive-functional annihilator of the entire projected logarithm lattice can now be computed from its exact first m generators; there is no unknown additional limit span.

The stronger Smith result does not assert that the contact pool's span equals π(M₀), or that any hypothetical exceptional shift is impossible.

## Verification

The [exact arithmetic checker](../code/dyadic-exact-log-smith-check.py) computes the coordinate series modulo sufficiently high powers of 2, independently eliminates the integer matrix over the finite 2-adic quotient to obtain its Smith exponents, and checks nonconsecutive selected minors by exact Bareiss determinants. The checker passed 108 Smith-list tests and 1080 exact nonconsecutive selected minors. This is an independent computational test of (1), (3), (4), not the basis of the proof.
