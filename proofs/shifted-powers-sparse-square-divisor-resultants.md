# Algebraic stretched grids and reduced resultants for actual square divisors

Let $Q$ be a positive integer with $Q^2\mid 2^n+3$. A bounded signed-binary representation of $Q$, or of a sufficiently small multiple of it, rules out very large $Q$. The proof is a local valuation-gap resultant and works for composite $Q$ as well as primes.

## Local valuation gap eliminates the zero resultant

Let β=2^(1/D), K=Q(β), with fixed integer D≥1, and let T=β^L. Let F∈O_K[U] satisfy F(T)=β^u Q₀ for integer u≥0 and Q₀≥2. Set n=k L/D+s with integer k≥1 and |s|≤L/(2D), so Ds is integral. Let B(U)=U^k+3β^(−Ds), giving B(T)=β^(−Ds)(2^n+3). Assume Q₀²|2^n+3 (Q₀ is odd). Set G=monic gcd(F,B), H=B/G, and k'=deg H≤k. The polynomials B,G,H have coefficients integral away from 2 (monic factors of a monic integral polynomial at each such DVR). Also F/G is integral away 2 by monic division, irrespective of the leading coefficient of F.

For a rational ℓ|Q₀ and every prime q of K over ℓ, write a=v_ℓ(Q₀), e=e(q/ℓ). Then v_q(G(T))≤v_q(F(T))=e a, while v_q(B(T))≥2e a. Neither valuation is infinite since both F(T),B(T) are nonzero. Therefore v_q(H(T))≥e a. The nonzero reduced resultant R=Res(H,F) then has v_q(R)≥e a by the local-integral Sylvester Bezout identity evaluated at T. Thus Q₀ divides R in every DVR above its supporting primes, including ramified ones. The binomial B is separable in characteristic zero. No irreducibility or separability after reduction modulo an odd prime is needed. R is integral at all places away 2. This argument in fact works whenever the valuation attached to B(T) exceeds the desired valuation of F(T) by at least the same amount, and avoids assuming a nonzero original resultant. The case H=1 is impossible when Q₀>1.

## Archimedean and dyadic bounds

Suppose the coefficient absolute sum of F in every Archimedean embedding is at most C_F. In each complex embedding every root ξ of H is a root of B and has |ξ|=(3·2^(−s))^(1/k). At a dyadic local absolute value normalized by |2|=1/2, similarly |ξ|=2^(s/k). Since H is monic, R is the product of F at its k' roots. Hence
   log₂|R| at infinity ≤ k' log₂ C_F + (deg F)(k'/k) max(0,log₂3−s);
   log₂|R| at a place above 2 ≤ (deg F)(k'/k) max(0,s)
because F has integral coefficients. Taking weighted geometric means with local-degree/[K:Q] weights, the product formula and the Q₀-adic valuations give
   log₂ Q₀ ≤ k' log₂ C_F + (deg F)(k'/k)(|s|+log₂3).
All normalization is field-degree independent. No need to compute K discriminant or its class group.

## Sparse signed binary conclusion

Suppose Q₀=∑ ε_i2^{ℓ_i} with B distinct binary positions, ε_i=±1, and largest L. Since Q₀ is positive and odd its largest sign is + and 0 is a position. Thus L−B+1≤log₂Q₀≤L+1. Use J=max(1,B−2) coordinates, padding normalized interior positions ℓ_i/L with zeros if needed. For every integer Q≥2, Dirichlet's simultaneous box argument produces 1≤D≤Q^J and h_i∈[0,D] with |Dℓ_i/L−h_i|≤1/Q; endpoints have h_i=0,D. Put u=ceil(L/Q), and set
    F(U)=∑ ε_i β^(u+Dℓ_i−h_i L) U^{h_i}.
Every exponent of β is an integer between 0 and 2u, F(T)=β^u Q₀, deg F≤D, and C_F≤B·2^(2u/D) in every embedding. Choose k nearest to nD/L, so |s|≤L/(2D), and k≥1 in our asymptotic ranges because Q₀²≤2^n+3. Then the preceding bound simplifies to
    log₂ Q₀ ≤ L/2 + O(n/Q + nD log(2B)/L + D + n/L + log(2B)).
All constants are absolute (if L≥1). Indeed D|s|≤L/2, k≤nD/L+1, and u≤L/Q+1. The bound is a restriction for actual Q₀, not a count based on heuristic prime positions.

For fixed B≥3, δ>1−1/B, and log₂ Q₀≥n^δ, assume B fixed and choose η strictly between (B−2)(1−δ) and 2δ−1, and Q=floor(n^(η/(B−2))). All errors are o(L), contradicting log₂Q₀=L+O(B). This works for all signed weights ≤B by padding with zeros. Consequently no such sparse signed Q₀² occurs in that height range. In particular B=3 now reaches every exponent δ>2/3, whereas the elementary integer-grid method reaches δ>3/4.

For Q₀≥2^(ε n), the same explicit proof gives a logarithmic lower bound on signed digit weight, by taking a large fixed Q depending only on ε, and B≤c_ε log n so D≤n^(1/2) for sufficiently small c_ε. More generally the displayed error permits choosing Q on the order of a large constant times n/L and requiring Q^(B−2) well below L²/[n log(2B)] (in ranges where log₂Q₀∼L and L≫sqrt(n)). This excludes sparse signed representations of every square-root divisor, not just actual prime witnesses; it still controls only a structured high-height branch and yields no generic singleton rarity or fixed-shift squarefreeness.
## Short sparse multiples and periodic digits

Replace F(T)=β^u Q₀ by F(T)=β^u A Q₀ for positive integer A. At ℓ|Q₀, put a=v_ℓ(Q₀), b=v_ℓ(A), and e=e(q/ℓ). The same local argument gives v_q(G(T))≤e(a+b), v_q(H(T))≥e(a−b), and hence v_q(R)≥e max(a−b,0) by Bezout and integrality. The left side of the displayed bound is therefore log₂(Q₀/gcd(Q₀,A)); the right side comes from the signed sparse bits of A Q₀. For fixed signed weight B and δ>1−1/B, if Q₀≥2^(n^δ) and A≤Q₀^ρ with fixed ρ<1/3, this is impossible for large n: the lower bound is at least (1−ρ)log₂Q₀, while L/2+o(L)≤((1+ρ)/2+o(1))log₂Q₀. If gcd(A,Q₀)=1, any fixed ρ<1 suffices. More generally it suffices that A gcd(A,Q₀)² ≤ Q₀^(1−ε) for fixed ε>0. In each case log₂(AQ₀)≍log₂Q₀ and is <n for large n, preserving the choice k≥1.

In particular, long repetitions of a fixed binary word cannot form such a large square-root divisor: for Q₀=U∑_{j=0}^{h−1}2^(rj) with fixed r and 0<U<2^r, multiply by A=2^r−1. Then A Q₀=U(2^(rh)−1) has a signed representation with at most 2·wt₂(U) exponents, independent of h, and A is fixed. The same covers a bounded number of concatenated fixed-period blocks with arbitrary repetition lengths, by multiplying by the product of 2^r−1 over their fixed periods and expanding the bounded number of endpoints. Constant-size prefixes/suffixes do not affect the conclusion. This is a genuine extension beyond low weight of Q₀ itself, since a periodically repeated nonzero block can have weight ≫log Q₀. It does not claim globally aperiodic digit statistics.
