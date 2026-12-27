# Joint valuation-residue laws for factorial arguments on several scales

AI-assisted proof note, 27 December 2026. Unconditional. This extends the weighted one-factorial valuation law of [Ma Yicen](https://arxiv.org/abs/2609.37460) and the repository's earlier fixed-rational-ratio interval and rationally independent slope results ([pointwise method](factorial-valuation-mass-pell-primitivity.md), [interval method](factorial-interval-sharp-parity-and-pell.md)). The additional statement is an exact joint distribution for arbitrary fixed finite real slope configurations including rational dependencies and several polynomial scales, with a consequence for actual canonical Pell indices of signed factorial products. It is not a squarefree-infinitude theorem.

## 1. Setup and exact distribution

Fix integers r≥1, m≥2 and s≥1, fixed distinct real exponents 1=γ_1>γ_2>...>γ_s>0, and fixed real coefficient vectors a_l=(a_{1l},...,a_{rl}) with every a_{i1}>0. For each i define the positive integer
    N_i(n)=floor(Σ_{l=1}^s a_{il} n^{γ_l}).
Let G=(Z/mZ)^r. For a nonempty subset A of scale indices containing 1, let T_A be the closure in (R/Z)^r of the subgroup of vectors Σ_{l∈A} t_l a_l/m, t_l∈R. This is a connected compact subgroup. Define μ_A as the probability law on G of (floor(m x_i) mod m)_{i=1}^r for Haar-uniform x∈T_A, using representatives in [0,1). Each coordinate projection of T_A is onto the whole circle because a_{i1}>0; hence the finite coordinate cell boundaries have Haar measure zero.

For real t∈(0,1) away from the finitely many thresholds in each compact subinterval, put J(t)=floor(1/t), A_j(t)={l: γ_l>jt}, 1≤j≤J(t), and
    ν_t = μ_{A_1(t)}* ... * μ_{A_{J(t)}(t)}
where * is convolution on the finite group G. All A_j contain 1. Values on threshold points are irrelevant.

**Theorem 1.** Let V_p(n)=(v_p(N_i(n)!) mod m)_i. For any 0≤u<v≤1 and fixed reduced prime residue b mod q, for every g∈G,
    (1/log n) Σ_{n^u < p ≤ n^v, p≡b (mod q), V_p(n)=g} (log p)/p
                  → (1/φ(q)) ∫_u^v ν_t(g) dt .                 (1)
Here every prime variable is rational, q,m and coefficients are fixed, and n tends through all positive integers. The integral is well-defined as a bounded piecewise constant function away from 0. Since replacing the upper cutoff n by max_i N_i(n) affects weight O(1), the whole-prime law is ν=∫_0^1 ν_t dt.

### Proof of (1)

Fix a positive lower prime exponent u0. Remove small fixed neighborhoods around all endpoints t=γ_l/j and all distinct crossover points γ_l−jt=γ_h−kt with j≠k, for the finitely many indices j,k≤ceil(1/u0)+1. The discarded logarithmic prime weight is O(width·log n+1) by Mertens' theorem; the initial interval 0<t<u0 costs u0 log n+O(1). On each remaining exponent slab, the set of active powers j≤J and A_j is fixed with positive power slack for all comparisons.

Work on dyadic p~P inside such a slab. Legendre gives v_p(N_i!)=Σ_{j=1}^J floor(N_i/p^j). For j>J, N_i/p^j=o(1) uniformly and the floors are zero. Consider the torus vectors (N_i/(m p^j))_i for j≤J. Replacing N_i by Σ a_{il} n^{γ_l} costs O(P^−1) uniformly on the torus. For an arbitrary fixed Fourier vector (h_{ij}) the phase, up to a uniformly vanishing error, is
    f(x)= Σ_{j=1}^J Σ_{l=1}^s (h_j·a_l/m) n^{γ_l} x^(−j).
If every h_j·a_l=0 for l∈A_j, the phase tends uniformly to zero, since all remaining terms are inactive. If not, after combining terms with the same reciprocal index, a unique active nonzero term dominates by a fixed positive power of n: ties between different j were excluded, and terms with the same j have distinct γ_l. Its normalized magnitude on the dyadic scale is between fixed positive powers of P. The reciprocal-phase derivative/Vaughan estimate from Section 1 of the linked interval note applies, including when the dominant term does not have the smallest reciprocal power. For clarity, the derivative of fixed order k multiplies each reciprocal monomial by a nonzero constant and x^−k, preserving dominance. In Type I, the inner scale is at least a fixed power of P; in Type II the difference multiplies each term by a comparable |u−v|/L, so after excluding polynomially close pairs the same term dominates and the Heath-Brown derivative test saves a power. Twisting by a fixed Dirichlet character leaves all the factorized coefficients bounded by the same divisor weights. Thus the nontrivial oscillatory Fourier sums weighted by log p have power saving, also in the specified fixed prime progression, and partial summation gives the required cancellation for weight (log p)/p.

The limiting Fourier coefficients are exactly those of the independent product of Haar measures on T_{A_j}: they equal one jointly precisely when h_j annihilates each active vector (otherwise zero). Within the prime progression the total normalized dyadic mass is (log 2)/φ(q) by the PNT in fixed progressions. Weyl's criterion therefore gives the product Haar limit on every full dyadic interval, uniformly on the fixed-slack slab. Applying the cell map is legitimate since every coordinate projection of each Haar measure is uniform, so its boundary set has measure zero; summing the cell vectors gives precisely ν_t. Summing over dyadic pieces fills the slab with asymptotic normalized reciprocal-prime weight equal to its logarithmic length divided by φ(q). Incomplete endpoint dyads contribute O(1)/log n. Finally shrink excluded neighborhoods and u0. This proves (1), including u=0 or v=1.

## 2. Full support despite rational relations; exact spectral law on one scale

Assume that the r rows (a_{i1},...,a_{is}) are pairwise distinct. Let A_*={1,...,s}, μ_*=μ_{A_*}. For every nontrivial character χ_h(g)=exp(2πi h·g/m) of G, |μ̂_*(h)|<1. Indeed choose a real linear combination b of the vectors a_l with positive, pairwise distinct coordinates: the first vector is strictly positive, and a generic sufficiently small perturbation avoids each proper equality hyperplane, since the rows are distinct. The line tb/m lies in T_{A_*}. For small t>0 all b_i t lie strictly between 0 and 1, giving the zero residue vector on a relatively open set of positive Haar measure. Given nonzero h, select the largest b_i among coordinates with h_i≠0 mod m. The first jump of this selected coordinate occurs at t=1/b_i, at which all other selected coordinates still have values strictly between 0 and 1 (or they have zero character coefficient). Immediately after this jump, choose t off all coordinate boundaries. The character is then exp(2πi h_i/m)≠1 on a relatively open neighborhood. These two character values of positive measure prove strict spectral contraction.

Since G is finite, convolution powers μ_*^{*L} approach the uniform distribution exponentially in L, by inversion of the finite Fourier transform. For t small enough there are arbitrarily many initial j for which all scales are active (j t<γ_s). Convolution with any further probability measures cannot increase the discrepancy from uniform in supremum norm. Thus ν_t is positive at every g for all sufficiently small t, so ν(g)>0 for every g. The same fact holds for any band beginning at zero, and in every fixed reduced prime progression.

For s=1 all μ_A are the same measure μ. The band length with J(t)=J is 1/J−1/(J+1)=1/[J(J+1)]. Therefore
    ν = Σ_{J≥1} μ^{*J}/[J(J+1)],                                  (2)
    ν̂(h) = F(μ̂(h)), F(z)=Σ_{J≥1} z^J/[J(J+1)]
           = 1+(1/z−1) log(1−z)  for |z|<1, z≠0.                 (3)
Define F(0)=0, F(1)=1 by continuation/series. Formula (3) follows by telescoping 1/[J(J+1)]=1/J−1/(J+1) with the analytic logarithm defined by its Taylor series. Moreover F(z)=z∫_0^1 (1−t)/(1−zt)dt; for |z|<1 the integral has strictly positive real part. Consequently ν is uniform iff μ is uniform (since for a nontrivial character |μ̂|<1 and F has no other zero there). If slopes are linearly independent over Q then T is the whole torus, μ is uniform, recovering the prior rational-independence result. For rational slopes take a common positive scaling to write a_i proportional to distinct positive integers b_i. Then μ is exactly determined by the finite partition of [0,m] at all k/b_i, and every coefficient μ(g) is rational; (2)-(3) give explicit constants.

### Exact parity examples

For m=2 and integer exponent vector e with at least one odd coefficient, μ̂(e) is the average of (-1)^{Σ_i e_i floor(b_i u)} over u∈[0,2] in the rational one-scale case; generally it is the Haar mean of that sign. If the number of odd coefficients is odd, μ̂_A(e)=0 for every active A by inversion of the torus (off boundaries, floor(-m x_i) ≡ −floor(m x_i)−1 mod 2). Hence the limiting odd-valuation probability of the e-linear combination is exactly 1/2 in every power band even with several scales.

For slopes b=(1,2,3,4) and e=(1,1,1,1), the one-scale sign mean is 2/3: on [0,1] its only odd-parity subintervals are (1/4,1/3) and (2/3,3/4) of combined length 1/6, and the sign has period 1. Thus the odd-valuation fraction in the full law is (1−F(2/3))/2=(log 3)/4, not 1/2. This is an explicit rational-dependence bias.

For N_1=n, N_2=n+floor(n^ρ), 0<ρ<1, and both e_1,e_2 odd, the scale vectors are (1,1) and (0,1). If t>ρ, all active T_j are diagonal and the sum of the two cell parities is zero. If t<ρ, at j=1 both scales are active, the torus is full and that parity sum is uniform; addition of independent further vectors leaves it uniform. The full odd-valuation probability is exactly ρ/2.

## 3. Application to actual canonical Pell units

Take fixed e_i∈Z (at least one odd), assume pairwise distinct coefficient rows as in §2, and assume A=Σ_i e_i a_{i1}>0. Let
    B_n = (1/c) ∏_i (N_i(n)!)^{e_i},
for fixed positive integer c, restricted to indices where B_n is a positive integer. No claim is made that such indices always exist for arbitrary signed exponents. On them log B_n = (A+o(1)) n log n by Stirling. Legendre gives, for p≤max N_i,
    v_p(B_n)= A n/p + O(n/p²+n^{γ_2}/p+log n/log p+v_p(c))
with n^{γ_2} omitted for s=1 (or replaced by 1 for rounding). Summing the errors times log p gives o(n log n): prime sums of log p/p² converge, Σ_{p≤C n}(log p)/p=O(log n), π(C n)log n=O(n), and c is fixed. Thus the exact logarithmic *valuation* mass in each residue class of v_p(B_n) divided by log B_n tends to the pushforward of ν under g↦Σ_i e_i g_i. The finitely many primes dividing c have total original mass O_c(n), so altering their labels does not affect the limit. In particular the odd-valuation fraction θ is strictly positive (the coefficient character is nontrivial), and B_n is nonsquare for all large eligible indices. For the above examples θ=1/2, (log 3)/4, or ρ/2 as indicated.

Let S=B_n+δ>0, δ∈{−1,+1}, and suppose S is nonsquare. Write B_n=d u², S=e v² with d,e positive squarefree; then d,e>1 coprime. In the real quadratic field K=Q(√(de)), ε=(√B_n+√S)^2 is a positive norm-one unit. Let η>1 be its least positive norm-one unit; write ε=η^k. The exact biquadratic sign and Chebyshev argument in [canonical Pell unit proof](factorial-valuation-residue-mass-primitive-pell.md), §4, shows k odd; if k>1, for the whole odd k one obtains a positive rational B_0 with denominator dividing 4 and an integer polynomial P_k(T) with constant term ±k such that
    B_n=B_0 P_k(B_0)^2,    log B_0 ≤ (log B_n)/k+O(1).
(The previous proof works for every odd k, not only a prime; take v_0=(√B_n+√S) η^{−(k−1)/2}, then v_0^k=√B_n+√S. Alternatively use the direct odd-root formula there with a=k.) For every odd p∤k with v_p(B_n) odd, the same proof gives v_p(B_0)=v_p(B_n). All valuations at odd primes are nonnegative and the denominator loss from 2 is bounded.

Because η≥(3+√5)/2 for a positive norm-one quadratic unit, k=O(log B_n)=O(n log n). The log-valuation mass of primes dividing 2k is O(n loglog(n+3)): indeed v_p(B_n)≤C n/(p−1)+O_c(1) from the factorial expression, and for k≥2,
    Σ_{p|k} log p/(p−1) = O(loglog(k+3)),
by splitting at max(3,log k), Mertens below that point and Σ_{p|k} log p≤log k above. Thus the odd mass preserved in B_0 is at least (θ−o(1))log B_n, while the upper bound is (1/k+o(1))log B_n. Uniformly for all sufficiently large eligible n, any possible k is odd and no larger than 1/θ (as an integer bound, choose a fixed positive margin to the next integer). This is a finite explicit index bound from the configuration of actual factorial arguments.

If θ>1/3, then k=1. In that case ε is also the ordinary fundamental unit: a norm-minus-one unit whose square equals ε would have to be √B_n+√S up to sign, which is outside K by the independent biquadratic signs. In particular:
- Any fixed signed product with an odd number of odd exponents and A>0 has the primitive canonical unit for both nonsquare translates.
- The four-slope product above has k∈{1,3} (since 4/log3 is between 3 and 4).
- The nearby-factorial product n!·(n+floor(n^ρ))! has an odd index at most 2/ρ, and it is primitive for ρ>2/3.

In each case the field is unchanged by removing square factors of the translate. These results are genuine structural statements about fixed or deterministically specified factorial products, not a proof of generic shifted-factorial squarefreeness. No priority claim is made.

## 4. Uniform spectral gap for any fixed number of distinct rows

The preceding positivity has a quantitative form independent of the coefficients themselves. Let r≥2 and
    Δ_{r,m} = 4^{−(r−1)}/[4(r−1)] · (1−cos(π/m)).
For all nontrivial characters,
    |μ̂_*(h)| ≤ 1−Δ_{r,m}.                                    (4)
For r=1 the nontrivial coefficients are zero. In several scales, since at least j=1 is fully active whenever 0<t<γ_s, (4) gives |ν̂(h)|≤1−γ_s Δ_{r,m}. In particular for m=2 the odd-valuation fraction θ in Section 3 satisfies θ≥γ_s Δ_{r,2}/2. Thus the eventual odd Pell index is uniformly bounded by 2/(γ_s Δ_{r,2}), independently of the real coefficients or of the fixed integer exponent vector (provided the conditions of Section 3 hold). In the one-scale case γ_s=1. A stronger lower bound on all atoms is obtained by taking L≥(r log m+log 2)/Δ_{r,m}: then μ_*^{*L}(g)≥1/(2m^r) for all g by Fourier inversion. Integrating over 0<t<γ_s/(L+1) yields
    ν(g) ≥ γ_s/[2 m^r (L+1)].
All these constants are deliberately nonoptimal.

Proof of (4): choose a positive, pairwise distinct vector b in the real span of all a_l whose line is dense in T_{A_*}. This is possible because the condition that all coordinates be positive holds on a relative open set around a_1, the pairwise equality hyperplanes are proper by the distinct row hypothesis, and for every integer h which does not annihilate the span the equation h·b=0 is a proper hyperplane; a countable union of proper hyperplanes has Lebesgue measure zero in the span. The density assertion follows by the torus character criterion, or directly by integrating e(t h·b/m) along long times: a nonzero frequency has vanishing average. As coordinate cell boundaries have Haar measure zero, μ̂_*(h) equals the long-time average of
    f(t) = exp(2πi Σ_i h_i floor(b_i t)/m).
Only coordinates with h_i≠0 mod m need to be counted. If there is exactly one, the mean is zero by uniformity of that coordinate. Otherwise let B be the largest b_i among these coordinates, and write k≥1 for the number of other selected coordinates. Every such ratio ρ_i=b_i/B lies strictly between zero and one. The largest coordinate changes by one at times j/B, j positive integer.

Set D=2^{−k}, δ=D/(4k). We prove that a lower density at least D/2 of integers j have no other selected coordinate boundary within distance δ/B of j/B. For rational ρ_i=a_i/q_i in lowest terms, q_i≥2, a coincidence occurs only when q_i|j. Choose one prime divisor of each such q_i and restrict to j divisible by none of these chosen primes. These j have density at least D by the CRT product over at most k distinct primes. Nonzero distances ||jρ_i||≤δρ_i are occupied by at most 2 floor(q_i δρ_i) of the q_i rational phases, and hence have density at most 2δρ_i≤2δ. For irrational ρ_i, the phases jρ_i mod 1 are uniformly distributed (geometric-series proof of the Weyl criterion), giving density 2δρ_i≤2δ for all near-coincidences, including the irrelevant zero case. Union-bound these further exclusions over at most k ratios: at least D−2kδ=D/2 of all j remain. On the two disjoint open intervals of length δ/B immediately before and after any such j/B, all selected coordinates except the largest are constant in their floor values, and the largest increases by exactly one. The intervals for different j are disjoint since δ<1/2. The two constant character values differ by multiplication with exp(2πi h_i/m)≠1, so the integral over their union has absolute value at most (2δ/B) cos(π/m). On all remaining times use the absolute bound 1. Ignoring two endpoint pieces, the paired intervals make up lower time proportion at least 2δ(D/2)=D²/(4k); hence the long-time mean has modulus at most 1−D²(1−cos(π/m))/(4k). Since k≤r−1, this proves (4). No effective equidistribution rate in n uniform over coefficient choices is claimed; the limiting gap is uniform, and the threshold in n may depend on the fixed data.
