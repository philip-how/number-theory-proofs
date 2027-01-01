# Kummer-support density boost for actual growing power-menu kernels

1 January 2027. Combines [unrestricted normalized-field injection](growing-power-menu-normalized-field-injectivity.md) with a finite Kummer Chebotarev filter on every actual prime factor. The filter is independent of native orders and does not assert any fixed-shift squarefree infinitude.

Fix coprime positive integers a,C>1, a either odd or a power of 2 (for the cited unrestricted multiplicity theorem), C>1, sign σ=±1, and fixed κ>0 with κ log C<log a. For X<n≤2X, 1≤u≤U=⌊κX⌋, write
    a^n+σ C^u=k(n,u) z²
with k positive squarefree. For every fixed ε>0, unconditionally:
- Density-one of all actual Cartesian labels have k(n,u)>X²(log X)^(1−ε).
- Relative-density-one of prime-row labels have k(r,u)>X²/(log X)^ε.
For the prime-row claim the earlier independent pointwise double-log theorem on the appropriate moving squareclass may give a stronger bound; the integer-label log gain is genuinely stronger than naive bounded-multiplicity counting. Both claims concern a growing menu of shifts, not any one fixed shift.

## 1. Finite Kummer Frobenius filters of arbitrarily small density

Choose an arbitrary finite nonempty set P of sufficiently large odd primes ℓ, excluding primes that divide all exponents of a or of C in their rational prime factorizations. As a,C are fixed coprime integers, it suffices that every ℓ exceed all those exponents. Set M=∏_(ℓ∈P)ℓ and F=Q(ζ_M). For each ℓ∈P adjoin ℓth roots of a,C. Then
    E=F(a^(1/ℓ),C^(1/ℓ): ℓ∈P)
is Galois over Q and Gal(E/F)≅∏_(ℓ∈P)(Z/ℓZ)^2.

Proof of independence: for each fixed ℓ the two rational bases have independent classes in F^*/(F^*)^ℓ. Otherwise a^i C^j, with i,j∈[0,ℓ−1] not both zero, would have ℓth root in F. Coprimality and the choice of ℓ give a rational prime with valuation not divisible by ℓ. The real positive ℓth root then generates a degree-ℓ extension of Q (its valuation denominator ℓ forces a ramification index divisible by ℓ, or use irreducibility of the binomial). This real field is not Galois, since the other ℓth roots are nonreal. But any ℓth root in F can be multiplied by a power of ζ_ℓ in F to give the real root; every subfield of the abelian Galois field F is Galois over Q, contradiction. Kummer theory over F thus gives degree ℓ² and Galois group (Z/ℓ)^2. The degrees for distinct ℓ are pairwise coprime, hence the extensions are jointly linearly disjoint over F by induction. This proves the asserted full product.

Fix a residue pair (b,d) modulo M such that for every ℓ∈P the pair is not (0,0) modulo ℓ. For each unramified rational prime p of E, its Frobenius restriction to F specifies p mod M. Whenever p≡1 mod ℓ, Frobenius fixes ζ_ℓ and acts on the two chosen ℓth roots by multiplication by ζ_ℓ^(w_a), ζ_ℓ^(w_C), with digits w_a,w_C∈Z/ℓZ. For each such ℓ impose the relation
    b w_a = d w_C mod ℓ.
There is no condition at ℓ with p not ≡1. These conditions are invariant under conjugation in Gal(E/Q), since for each constrained ℓ the simultaneous digit vector is multiplied by a unit under conjugation (Frobenius fixes ζ_ℓ, so changing selected root cannot add an offset). Within each fixed cyclotomic Frobenius coset, the digits at the constrained ℓ are uniformly independent by the Kummer product group just proved. Each nontrivial relation removes fraction 1−1/ℓ of the ℓ² choices. Consequently Chebotarev's density theorem gives the allowed rational-prime set S_(b,d) the same density for every admissible pair:
    δ_M = product_(ℓ∈P) [1−1/(ℓ−1)+1/(ℓ(ℓ−1))]
        = product_(ℓ∈P) (1−1/ℓ).
This density tends to zero as the finite set P grows, even if an arbitrary initial segment of primes is excluded, by divergence of the sum of prime reciprocals.

Every actual unramified p|a^n+σ C^u at a label (n,u)=(b,d) mod M lies in S_(b,d). Indeed p∤aC by coprimality. At p≡1 mod ℓ the Frobenius digit of the root reduces to a^(p−1)/ℓ or C^(p−1)/ℓ respectively (more precisely these equal ζ_ℓ raised to their corresponding digits in the residue field). Raise a^n=−σ C^u modulo p to (p−1)/ℓ; as p and ℓ odd this exponent is even, so the sign disappears and n w_a=u w_C. Thus every prime factor of the actual squarefree kernel belongs to the allowed set, except for a FIXED finite ramified set depending only on the finite menu of Kummer fields. This argument applies to both signs, without a parity assumption on n.

## 2. Elementary count of kernels with prescribed prime support

For a fixed Frobenius set S of density δ=δ_M, including the finite ramified exceptions, let f(k) be the indicator that k is squarefree with every prime factor in S. Chebotarev plus the prime number theorem and partial summation imply, for any fixed θ>0,
    sum_(p<=T,p∈S) 1/p <= (δ+θ) loglog T + O_(S,θ)(1).
No effective Chebotarev or GRH needed because all fields are fixed before X tends to infinity. By squarefree factorization, the log-weighted sum is bounded as follows:
    sum_(k<=T) f(k) log k
      <= sum_(m<=T) f(m) sum_(p<=T/m) log p
      << T sum_(m<=T) f(m)/m
      <= T product_(p<=T,p∈S)(1+1/p).
The middle inequality is the elementary Chebyshev upper bound on sum log p. Split k<=sqrt T trivially and divide the rest by (log T)/2. The result is
    #{k<=T: f(k)=1} <<_(S,θ) T/(log T)^(1−δ−θ).
There are at most M² admissible residue pairs, fixed constants, so the union of kernels supported on any of their allowed sets obeys the same upper bound.

## 3. Counting actual labels by unrestricted multiplicity

Use the exact normalized field-separation theorem in [global growing-menu field theorem](growing-power-menu-normalized-field-injectivity.md), which gives at most 2^omega(a) actual labels per ordinary kernel D, globally over the stated linear shift range, for all sufficiently large n. (For a=2, at most two labels per kernel, distinguished by u parity.) Thus one can count actual labels with k<=T simply by O_a(1) times the support-count upper bound. No small-k height cutoff is required.

For prime rows r>X, every fixed ℓ in P is prime to r for X large, so every label is admissible. Choose P so δ<ε/4 and θ<ε/4. With T=X²/(log X)^ε, we obtain at most
    O_(P,θ,a,C)(X²/(log X)^(1+ε−δ−θ))
such labels, which is o(X²/log X), the order of the total prime-row label count.

For integer rows and any η>0, first choose H sufficiently large that sum_(ℓ>H)1/ℓ²<η. Then choose the finite P among eligible primes ℓ>H so δ<ε/4, again with θ<ε/4. The labels failing admissibility (some ℓ|n and ℓ|u) have upper proportion at most sum_(ℓ∈P)1/ℓ²+o(1)<η+o(1), by elementary interval counts for each fixed ℓ. No uniformity in growing M needed. With T=X²(log X)^(1−ε), the remaining small-k labels count at most
    O_(P,θ,a,C)(X²/(log X)^(ε−δ−θ))=o(X²).
Hence limsup total small-k proportion ≤η. As η is arbitrary, the asserted density-one integer-label result follows.

For a single fixed color u=1, the identical support argument gives k>X(log X)^(1−ε) on density-one integer rows and k>X/(log X)^ε on density-one prime rows, but these are weaker than the preexisting pointwise genus-refined kernel bounds. The growing-menu integer result is the intended use.

## Scope

This proves finite Kummer Chebotarev filters of arbitrarily small density for actual factor support of each residue label, combined with unrestricted kernel multiplicity. It gives a logarithmic density gain over naive kernel counting in full linear menus. It does not show that the overwhelming actual kernels reach the exponentially large a^n+σ C^u threshold, nor exclude any arbitrary fixed-shift square owner. No novelty priority claim.