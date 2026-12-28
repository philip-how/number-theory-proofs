# Exact all-depth corrected p-adic cofactor logarithm for shifted powers

28 December 2026. For n≥3, this gives an exact identity at each prime divisor of 2^n+1 and an exact valuation at native primes. It does not exclude generic square owners.

For even n=2m use K=Q(i), α=2^m+i, c=−2i. For odd n=2m+1 use K=Q(w), w=sqrt(−2), α=1+2^m w, c=2. In both cases A=2^n+1=Nα. Every q|A is split; let π_q=a_q+b_q sqrt(-d) be the oriented generator of the unique prime over q dividing α, with d=1 or 2; generators can be chosen arbitrarily up to units. Write h_q=v_q(A). The actual α is a root-of-unity times ∏π_q^{h_q} in both PIDs. Fix an actual p, h=v_p(A)≥1. Work in the degree-one completion at π_p, isomorphic to Q_p; barα and barπ_p are units, while α and π_p have positive valuation.

Use log_p on units extended to kill roots of unity. Define F(z)=Σ_{k>=1} [binom(2k,k)/(2k·4^k)] z^k in Q_p for v_p(z)>0. The series converges because p odd and the coefficient has valuation at least −v_p(k); the analytic identity is log((1+sqrt(1−z))/2)=−F(z), with square root near1. This follows by differentiating both sides: derivative −((1−z)^(-1/2)−1)/(2z), and zero constant.

Exact identities:
  barα/c=(1+sqrt(1−A))/2,
  barπ_p/(2a_p)=(1+sqrt(1−p/a_p²))/2.
For odd α+barα=2, product A, barα≡2 modp. For even α−barα=2i, product A, barα≡−2i modp. In either case the quotient by c solves T²−T+A/4=0 and is the root congruent1. Likewise π_p+barπ_p=2a_p and π_p·barπ_p=p gives the second quadratic and root. Since c differs from 2 by a root of unity, log_p barα=log_p2−F(A); log_p barπ_p=log_p2+log_p a_p−F(p/a_p²). The actual conjugate factorization therefore gives the exact full p-adic equality
   Σ_{q≠p} h_q log_p(barπ_q)
     = (1−h)log_p2 − h log_p a_p + h F(p/a_p²) −F(A).

Define the corrected actual cofactor logarithm
   L_p = Σ_{q≠p} h_q log_p(barπ_q) + h log_p a_p −hF(p/a_p²).
Then L_p=(1−h)log_p2−F(A) identically, at every actual p, independent of native/exponent-lift status.

Now suppose p is genuinely native, ord_p(2)=2n, and p>max(n,16) (indeed native order implies p>2n). Then p∤n and v_p(log_p2)=h by LTE. The coefficient argument below does not apply to merely p∤n without the explicit p>n condition. Set Q=(2^{p−1}−1)/p^h modp (nonzero). Expansion of 2^{p−1}=(2^n)^{(p−1)/n}=(−1+A)^{(p−1)/n}, where (p−1)/n is even and prime to p, gives A/p^h≡nQ modp. Also log_p2/p^h≡−Q modp via log(2^{p−1})=(p−1)log_p2. The series satisfies F(A)≡A/4 modp^{h+1}, as all k≥2 have valuation≥kh−v_p(k)≥h+1. Therefore
   L_p ≡ (1−h+n/4) log_p2 mod p^{h+1}.
This coefficient is a p-adic unit: since p>16 and p^h≤2^n+1, necessarily h<n/4+1 (indeed p^{n/4+1}>2^n+1). Thus integer n+4(1−h) satisfies 0<n+4(1−h)≤n<p. Hence
   v_p(L_p)=h exactly.
The earlier modp² raw cofactor Fermat-digit can vanish due to cancellation with the actual odd leg; this corrected full readout does not. It relies on actual cofactor arithmetic and known h in the correction, and is not a method to infer unknown h without testing candidate depths, nor an owner exclusion. The h parameter is intrinsic to the valuation relation and is not claimed to be recoverable independently from an incomplete factorization.

For an isolated native square h=2, this also gives an explicit necessary full log congruence modulo p³ for the aggregate of actual ordinary companion conjugate generators. If log_p a_p≡0 modp², then F(p/a_p²) has first term p/(4a_p²), so the ordinary companion log sum has exact valuation1 (since log_p2,F(A) have valuation≥2 and h=2 is unit). Thus at least one actual ordinary companion has nonzero Gaussian local Fermat quotient at p in that restricted owner-leg sector. No proof is known that the sector is generic or that companions cannot realize the required values.

## Exact numerical check
For the genuine native row n=182, p=1093, h=2, calculations modulo p³=1,305,751,357 with i=769,725,013 and a_p=−33 give the ordinary cofactor sum 1,026,651,621, F(p/a_p²)=1,226,680,458, and L_p=878,067,015. Thus L_p/p² ≡735 mod p, confirming exact depth 2. The identity and valuation argument received a separate proof check. No priority claim; neither fixed-shift case of Erdős #1102 is resolved.