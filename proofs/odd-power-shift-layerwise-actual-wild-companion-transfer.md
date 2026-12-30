# Layerwise actual companion transfer for a fixed odd perfect-power shift

December 30, 2026. This extends the local layer method in [the fixed +1 layerwise wild transfer](plus-one-layerwise-actual-wild-companion-transfer.md) to a fixed odd perfect-power shift. It produces new genuine prime factors in separately specified homogeneous cyclotomic layers, on actual repeated-owner progressions that preserve any prescribed finite bank of old factors. Unlike the +1 prime-multiplier theorem, the local modulus may grow with the bank and no private rank or quantitative prime-height count is asserted.

## 1. Exact algebraic layer decomposition

Fix a positive odd integer a_0 and an odd integer u≥1, and let c=a_0^u be the fixed shift. Consider an actual row n=u v with v≥1. Fix its parity ε=v mod2, write δ=2^ε, and put
    X=2^((v+ε)/2),    A=√(−δ a_0),    E=Q(A),
    η=X^u−A^u,       M=2^n+c.
Since u is odd and bar A=−A, the norm of η is δ^u M. Over E we have
    η=∏_(d|u) F_d(X),
    F_d(T)=A^φ(d) Φ_d(T/A).
These are monic polynomials in the ring of integers of E, with constant coefficient ±A^φ(d), and roots of absolute value |A|. The integer norm of each F_d(X) is positive. For every odd q dividing M, necessarily q∤2a_0, and η and barη cannot both vanish at a place over q because their difference is −2A^u, a q-unit. Accordingly q splits in E, and its occurrence in η has a unique orientation 𝔮 of residue degree one.

The only possible dyadic factor is fixed for a given layer and parity. For δ=1, A is a dyadic unit and X is even, so the constant term makes F_d(X) a dyadic unit. For δ=2, the dyadic prime is ramified (the squarefree part of δ a_0 is twice an odd integer). With its valuation normalized integrally, v_𝔭2(A)=1 and v_𝔭2(X)=v+1≥2. The constant term of F_d(X) has valuation φ(d), and all other monomials have higher valuation, hence the exact dyadic ideal factor is 𝔭2^φ(d). Its rational norm is 2^φ(d), independent of v. At odd primes above a_0, the leading term X^φ(d) is a unit and all others vanish modulo the place, so there are no such factors.

Put H a fixed even positive annihilator of the imaginary quadratic class group, and for each oriented odd prime ideal choose a generator γ_q of 𝔮^H. For each d, write e_(q,d)=v_q(N F_d(X)) at odd q, understood as zero if absent. The ideal factorization yields
    F_d(X)^H = unit · δ^(Hφ(d)/2) · ∏_q γ_q^(e_(q,d)).
Here the dyadic principal factor at δ=2 follows from 𝔭2²=(2); at δ=1 it is one. In particular the complete odd factor product of each layer reproduces its actual algebraic value, up to that fixed factor and a global unit.

For q∤2a_0u, a rational prime can occur in at most one layer on a row. Indeed reduce at its unique selected orientation: X/A is a unit satisfying (X/A)^u=1. As q∤u, the factors Φ_d of T^u−1 have distinct exact-order root sets in the residue field. Hence at most one F_d vanishes. This uses neither an assumed generic prime distribution nor a claim that q has fixed rational base-2 rank.

## 2. Freeze a finite bank, then force a new genuine companion in every layer

Take a fixed starting actual row v₀ of the chosen parity with X₀>|A|, and mark finitely many distinct actual primes p_i≥5 dividing M₀=2^(u v₀)+c, with their true depths h_i≥1 (in particular these may be exact depth-two owners). Let B be any finite set of odd primes containing every prime factor of M₀ and every odd prime divisor of u. Keep the field and orientations of the marked primes fixed. For each q∈B coprime to 2a_0 (other q can never divide any row), put E_q=v_q(M₀) including zero, and choose a step D even with
    D/2 ≡ 0 mod ord_(q^(E_q+1))(2)
for every such q. Along v=v₀+Dk, X_k=X₀(2^(D/2))^k, so X_k≡X₀ modulo q^(E_q+1). Each integer norm N F_d(X_k) has the same congruence modulo q^(E_q+1), since F_d and its conjugate are integer-coefficient polynomials over E whose product has integer coefficients. For odd q their valuation in a layer at the starting row is at most E_q, hence the exact layer valuations stay fixed, including absence; the unique orientations likewise stay fixed because η has the same reduction. Thus all marked true owner depths and every bank contribution in each layer are preserved.

At p_i consider the conjugate polynomial f_d(T)=overline{F_d}(T)=bar A^φ(d)Φ_d(T/bar A). Its value at X₀ is a local unit because their product is barη₀, which is a p_i-unit. Its logarithmic derivative
    t_(i,d)=v_(p_i)( X₀ f'_d(X₀)/f_d(X₀) )
is a finite nonnegative integer: integrality and unit denominator give nonnegativity, and at the complex embedding |X₀|>|A| each term X₀/(X₀−bar A ζ) in the logarithmic derivative has positive real part. Hence the derivative is nonzero. Enlarge the step D, if necessary, by fixed powers of marked primes to ensure
    W_i=v_(p_i)(2^(D/2)−1) > max_(d|u) t_(i,d).
This requires only a finite enlargement by LTE and retains every frozen congruence. Moreover W_i≥h_i+1 because the original step froze the owner modulo p_i^(h_i+1).

For any positive integer k coprime to every marked p_i, the increment X_k/X₀−1 has valuation exactly W_i. Taylor expansion of the integral polynomial f_d about X₀ gives
    v_(p_i)( f_d(X_k)/f_d(X₀) −1 )=W_i+t_(i,d),
since its leading term has that valuation and its higher terms have valuation at least 2W_i>W_i+t_(i,d). All calculations are in the chosen split p_i-adic completion.

Define T_(i,d,k) to be the actual product of the conjugate γ_q classes to their actual layer depths for layer d on the row v₀+Dk, but only q outside B, taken modulo the image of global units. The starting row has no such factors. All bank factors and the dyadic normalization are fixed, so the exact layer identities give
    T_(i,d,k) = [ (f_d(X_k)/f_d(X₀))^H ].
Its unique principal-unit representative consequently has exact p_i-adic depth
    W_i+t_(i,d)+v_(p_i)(H).                              (1)
As usual global units in the split imaginary quadratic completion have order prime to p_i≥5, so do not change the wild-order calculation. The product over actual outside-bank factors has at least one actual contribution whose principal-unit logarithmic depth is at most (1): otherwise all the contributions would have strictly larger depth and their product would too. The same actual q then has p_i-primary order at least p_i^j at every modulus p_i^(W_i+t_(i,d)+v_(p_i)(H)+j), j≥1, in its weighted conjugate generator contribution.

This applies simultaneously to each marked prime and each of the τ(u) layers, on every row in the progression with k coprime to all p_i. The new q can depend on the layer and the anchor, but for a fixed p_i the τ(u) layer contributions are from distinct rational primes: all q outside B avoid 2a_0u and thus cannot occur in two layers by §1. If a layer happens to have a single outside-bank prime, its actual contribution satisfies every marked-prime bound for that layer.

By enlarging the finite bank to contain new companions obtained at each step and keeping the original starting row, one obtains indefinitely new genuine primes in every layer while preserving the original actual marked owner depths. The local levels in (1) are allowed to depend on the enlarged bank. Equivalently, given any finite old bank, a new actual marked companion in each layer is guaranteed at deeper explicitly determined levels, on an actual arithmetic progression. No primality of the new row parameter is needed (though choosing a positive prime k outside the finitely many p_i is permitted). There is no bound here on the distribution of ranks or on the height of the newly obtained primes.

This is conditional only on starting from a given actual owner row; it neither asserts existence of arbitrary starting square contacts nor rules them out. If a marked p_i is the sole repeated owner on a resulting row then all the new companions there are exact-once, but no assertion is made that such rows exist. For c=1 the stronger fixed-level and private prime-rank result in the preceding note is available. For a general fixed c admitting an odd-power presentation the present result uses only the actual layer factorization and fixed-period arithmetic, not a recurrence hypothesis about arbitrary shifts.
