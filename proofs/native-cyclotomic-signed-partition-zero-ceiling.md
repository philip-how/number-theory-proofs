# Cyclotomic integer products sharpen the actual native zero-plateau ceiling

2 January 2027. Elementary improvement of the [signed-partition zero-plateau theorem](native-odd-zero-plateau-partition-depth-ceiling.md), using rational cyclotomic values directly and saving the quadratic norm cost. It applies to both parities of n.

For native p≥5, N=ord_p 2=2n, h=v_p(2^n+1)≥2, suppose 1≤s<h and the actual lower-zero condition L_p(2^j−1)≡0 mod p^s for every 1≤j<N, with L_p the principal p-adic logarithm divided by p. Then
    s ≤ (log 2/(π² C_*)+o(1)) log p,
    C_* = ∏_{q prime}(1+1/[q(q−1)]) = ζ(2)ζ(3)/ζ(6).
This improves the previous 2 log 2/π² constant by a factor 2C_*. It does not exclude the dense lower-spectrum branch or depth two.

Fix an arbitrary squarefree integer M, and for t≥7 let δ_t=∏_{q|M,q|t}(1−1/q) and w_t=δ_t t. Euler's totient satisfies φ(t)≤w_t. The cyclotomic integer A_t=Φ_t(2) is positive and, for t<N, is a unit modulo p. Indeed it divides 2^t−1, and Φ_t(2)=∏_{d|t}(2^d−1)^μ(t/d) is a multiplicative quotient of actual units all having L_p=0 mod p^s. Hence A_t reduces to the Teichmuller group modulo p^{s+1}, of order p−1. Zsigmondy's primitive divisor theorem at each t≥7 gives a prime of exact order t, which divides A_t but none of A_j with j<t. Thus distinct finite signed exponent vectors in these A_t give distinct rational products (use largest nonzero coordinate). Also
    log A_t = φ(t)log 2 + ∑_{d|t} μ(t/d)log(1−2^{−d})
             ≤ (log 2)w_t+O(1),
where the absolute series over all d converges. For any ε>0 restrict to t≥T, fixed sufficiently large, so log A_t≤(log2+ε)w_t, since w_t≥δ_min t for fixed M.

The counting function of weights w_t for t≥T is C_M x+O_M,T(1), with
    C_M = (1/M)∑_{a mod M} δ_a^{−1}
        = ∏_{q|M}(1−1/q + 1/(q−1))
        = ∏_{q|M}(1+1/[q(q−1)]).
This follows by counting each fixed residue progression separately. For L→∞ restrict to T≤t≤L^{3/4}. The number of integer exponent vectors with both budgets ∑ w_t max(e_t,0)≤L and ∑ w_t max(−e_t,0)≤L is at least exp((π sqrt(2 C_M)−o(1)) sqrt L). Proof: take independent signed geometric variables of weights w_t with probabilities proportional to exp(−λ w_t|e_t|), λ=(1+η)π sqrt(C_M/(8L)) for fixed η>0. The normalizer log Z= C_M π²/(4λ)+o(1/λ), by Riemann sum in each residue progression and the integral ∫_0^∞ log((1+e^−u)/(1−e^−u))du=π²/4. The truncated tail w_t≥δ_min L^{3/4} contributes exponentially little. The expected positive and negative costs separately are C_M π²/(8λ²)+o(λ^−2) (same Riemann sum or summing the geometric means), and each variance O_M(λ^−3) (near-zero integrability after weight² times geometric second moment). For any fixed sufficiently small κ>0, choose a window around each mean of radius κ L lying below L, then Chebyshev gives probability 1−o(1) of both windows. On that event the total cost is at least 2 C_M π²/(8λ²)−2κ L+o(L), so the maximum mass of a vector is bounded by Z^−1 exp(−λ[2 C_M π²/(8λ²)−2κ L+o(L)]). Dividing the event mass by this maximum gives the claimed lower entropy constant by sending η,κ→0 in that order with κ small relative η. This is the same elementary signed partition argument as in the companion theorem, now for periodic rational weights.

If s exceeds (log 2/(π² C_M)+κ_0) log p for some fixed κ_0>0, then h≥s+1 and p^h≤2^n+1 force N≳(log p)^2. Choose L=floor((1/(2π² C_M)+δ)(log p)^2), δ>0 sufficiently small. All indices t≤L^{3/4} are now <N for large p. The signed product count is >p−1. Thus two distinct products A/B and C/D, with each numerator or denominator cost ≤L, coincide in the Teichmuller subgroup modulo p^{s+1}. Independence ensures AD−BC≠0; its absolute magnitude is at most 2 exp(2(log2+ε)L). Therefore
    (s+1)log p ≤ log2 + 2(log2+ε)L.
Taking δ,ε sufficiently small contradicts the hypothesized s. Consequently the bound holds with each fixed C_M. Letting M grow over the fixed prime products gives the constant C_* (the convergent Euler product factors as ζ(2)ζ(3)/ζ(6), since (1−q^−6)/[(1−q^−2)(1−q^−3)]=1+1/[q(q−1)]). No uniform asymptotic as M moves with p is needed.

The theorem acts on the literal actual native lower spectrum; for ordinary depth two the logarithmic upper bound is vacuous. It does not close Erdős #1102.
