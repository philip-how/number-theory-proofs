# Optimized Yu envelope and linear-depth weights

Primary input: Kunrui Yu, Acta Math. 211 (2013), pp. 318–324, Main Theorem (1.18), coefficient C₁ (1.9), height parameter (1.13), and (1.17). The [primary PDF](https://projecteuclid.org/journals/acta-mathematica/volume-211/issue-2/p-adic-logarithmic-forms-and-a-problem-of-Erd%C5%91s/10.1007/s11511-013-0106-x.pdf) explicitly allows b_i=0 (pp. 318,321), defines ord_p(0)=∞, and restricts B° to nonzero exponents. This uses the Main Theorem, not the older-root-of-unity Lemma 9.1. That lemma is itself a bound on ord_p, NOT on ord_p times log p, so its p/log p does not cancel the height of the modified first generator once one multiplies back by log p.

Let a,|b| be fixed multiplicatively independent positive integers, a>1, and M_n=|a^n+b|. For large p∤ab put L=log p, ell=log L, and choose fixed auxiliary sequence q_i = i-th prime not dividing ab. For the maximizing k below, q_i<p automatically, so no p exclusion affects that sequence. Define
   J(L)=max_{k≥2} [ k log(L/(7e k)) − Σ_{i≤k−2}loglog q_i ].
Consecutive increments are decreasing in k since (k+1)log(k+1)−k log k and loglog q_(k−1) increase. The optimizer has k∼c₀L/ell, c₀=1/(7e²), from log q_k∼log k. J is continuous and for large L locally Lipschitz with slope O(1/ell), by taking the slope k/L of maximizing branches. Its size is O(L/ell). Finite small p and L may be treated separately.

Use K=Q for every p≥5, d=e_p=f_p=1 and q^u=2. For the k independent units a, q_1,…,q_(k−2), |b| take coefficients 2n, 0,…,0, −2. Multiplicative independence follows from valuations at the auxiliary primes and independence of a and |b|. The last coefficient −2 has p-adic order 0, so ordering condition (1.17) holds including zero coefficients. This keeps both distinguished heights fixed, avoiding the log p cost of absorbing the product of q_i in a distinguished generator. The absolute valuation of (a^n/|b|)^2−1 dominates that of M_n because p∤b and the numerator has M_n as a factor.

In (1.9), δ≥1 and the maximum is bounded by p/L^(k+1) for k∼c₀ L/ell (after replacing δ by 1 the first branch dominates). The last maximum is L for large p and cancels the front 1/L. The factorial factor k^k(k+1)^(k+1)/k! ≪e^k k^(k+1/2); coefficient a^(1)=7(p−1)/(p−2), and (1+O(1/p))^k=O(1). Thus C₁≪(p/L)k^(1/2)(7e k/L)^k. Under (1.13), all heights in denominator are bounded away from zero, B°≤2, and G₁(k,1)=O(k²); therefore h^(1)≪log(2n)+kL. Multiplying by L, and the actual height product, yields the exact-envelope pointwise control
   v_p(M_n)log p ≪_{a,b} p e^(−J(L)) (L^1/2/ell^1/2) [log(2n)+L²/ell].

## Application to unconditional linear-depth CRT law

Use log-height weight
   w(p)=(log p)/p · exp(J(log p)/2) · L^(−A) ell^κ,
where B=0 for integer rows, B=1 for prime rows, A=3/4+B/2 and κ<3/4. The estimator is Σ_p w(p)(v_p(M_n)−1)_+. The [formal layer estimates](shifted-power-weighted-crt-divisor-laws.md) apply, as w=p^(−1+o(1)). At p≤Y, endpoint bound is at most
   (1/N_X) Σ_{p≤Y} e^(−J(L)/2) L^(1/2−A) ell^(κ−1/2)[log(2X)+L²/ell].
The sum on each dyad is controlled by Chebyshev and the near-constant ratio of the displayed p-dependent factor over adjacent dyads (J slope is o(1)); summing geometrically gives the largest dyad bound. Choose Y implicitly by
   log Y−log X = J(log Y)/2 − A loglog Y + (3/4)logloglog Y.
The left side minus the right side is eventually strictly increasing (J local slope o(1)); a solution exists with log Y~log X. At this Y, [log(2X)+L²/ell]≪L²/ell and Chebyshev gives a factor Y/L, so the endpoint power of L after the displayed cutoff is 3/2+B−2A=0; the ell factor becomes ell^(κ−3/4)=o(1). For p>Y the row log budget O(X) gives X·sup_{p>Y}w(p)/log p, also O(ell^(κ−3/4)), since that ratio is eventually decreasing. Fixed-prime depth tails use Yu for fixed p or the previous fixed-prime logarithmic estimate, and the Haar/prime sampling transfer is unchanged. Divisors of ab may be adjoined as eventual constants. This is unconditional from the published Yu input plus ordinary rank-two layer estimates, not an application of checked abc. It says nothing about an unweighted singleton.

## Optional explicit asymptotics for J

Let η₀=log(7e²). A simple Rosser–Schoenfeld plus Stirling proof secures J(L)≥c₀ L/ell+c₀(η₀+1)L/ell² + c₂ L/ell³ for any fixed 0<c₂<c₀η₀/2. At k=floor(c₀L/ell), take fixed C covering omitted primes such that q_i≤p_(i+C)≤(i+C)(ell−η₀/2) for all i≤k−2, by [Rosser–Schoenfeld, (3.13)](https://doi.org/10.1215/ijm/1255631807) and monotonicity. Then log q_i≤ell−η₀+log((i+C)/k)−η₀/(2ell). Apply log(log q_i)≤log ell+(log q_i−ell)/ell. Stirling gives Σ log((i+C)/k)=−k+O_C(log k). Combining with k log(7e k ell/L)≤−k proves the bound; omitted primes and two fixed heights change only logarithmic lower-order terms.

For a sharper third term, choose Q by Li(Q)log Q=c₀L and take k=π(Q)+O_(a,b)(1) including the fixed distinguished terms. Quantitative PNT says 7e π(Q)log Q/L ≈ e^−1 with error o(ell^−N) for any fixed N. Partial summation of loglog q gives candidate J≥π(Q)+∫₂^Q π(t)/(t log t)dt+o(L/ell³). Here Q=c₀ L(1−1/ell+O(ell^−2)), π(Q)=c₀ L/ell·[1+η₀/ell+(η₀²+1)/ell²+O(ell^−3)], and the integral is c₀ L/ell²·[1+(2η₀+2)/ell+O(ell^−2)]. Thus the exact second coefficient c₀(η₀+1) has third-order margin c₀[(η₀+1)²+2] at this scale, as a lower bound for J. The implicit envelope automatically retains all available terms and is cleaner for the weighted theorem.

## Consequence for the large-prime logarithmic mass

The [owner-row argument](shifted-powers-unconditional-superlinear-prime-mass.md) now works with the larger constant c₀=1/(7e²). For sampling sets S_X⊂[X,2X] of size at least X·exp(−η log X/loglog X), the sum of v_p(M_n)log p above p>n·exp(c log n/loglog n) is (1−o(1))n log a for relative density one, as long as 2c+η<c₀. Indeed the repeated-layer bound O(X^1.5) is unchanged, while the total logarithmic mass of the owner rows for p≤Y=X·exp(c′ log X/loglog X) is O(Y² exp(−(c₀−o(1))log Y/loglog Y)·polylog X), by the pointwise estimate and Chebyshev. Choose c′>c with 2c′+η<c₀. The polynomial prefactors do not affect the exponential inequality. In particular all integer rows and prime exponent rows have this conclusion for every c<1/(14e²). It controls sizes and full valuations, not squarefreeness.
