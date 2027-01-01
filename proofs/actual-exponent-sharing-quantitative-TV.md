# Quantitative total-variation convergence of actual exponent-sharing depth profiles

1 January 2027. The limiting distribution of actual exponent-sharing repeated-owner depth profiles has a quantitative rate. The efficient truncation uses lifted order, rather than the magnitude of the prime-power modulus, to retain all depth information at a finite prime. No bound on the full unpaired squarepart is asserted.

Fix integers a≥2 and nonzero c, gcd(a,c)=1. For e≥2, put
    U_e(n)=∏_{p|n} p^{floor(v_p(a^n+c)/e)}.
Only primes p|n contribute, and for the full profile at all e≥2, only squareowners matter. Let μ_X be the law of (U_e(n))_{e≥2} for uniform positive integer n≤X and μ the profinite Haar law defined in the [companion actual exponent-sharing theorem](fixed-shift-exponent-sharing-owner-distribution.md). Let ρ=2/3 for |c|>1 and ρ=1/2 for |c|=1. Then, for all sufficiently large X,
    ||μ_X−μ||_TV ≪_{a,c} (log X)^{−ρ}.
In the finite shared-shift menu of the [companion rank-dependent affine-tail theorem](fixed-shift-index-owner-Kim-affine-tail.md), the same statement holds for the joint full-depth profile supported on primes sharing the exponent and squareowner in every menu member, with ρ=g/(g+1), g the rank of the generator/target list modulo sign. The fixed signed homogeneous inherited profile (C_e^+(n),C_e^−(n)) over all e≥2 from the [companion inheritance theorem](homogeneous-actual-squarepart-inheritance-distribution.md) has rate O_a((log X)^{−1/2}) as well.

## Proof for arbitrary shift

The companion actual exponent-sharing theorem gives, uniformly X,Y≥3, the probability of some supported squareowner p>Y as O(Y^{-ρ}+X^{-1/3}) for empirical n≤X, and O(Y^{-ρ}) for Haar U. In the fixed finite shared menu, the identical proof uses joint generator rank g and gives ρ=g/(g+1). We use this without changing the definition of the supported set.

Choose an absolute constant A≥4 (fixed). At every odd p≤Y coprime to a, let d_p=ord_p a, w_p=v_p(a^{d_p}−1), and choose
    K_p=ceil(A log Y/log p),  H_p=w_p+K_p.
The exact order of a modulo p^{H_p} is d_p p^{K_p}. The event that actual depth v_p(a^n+c)≥H_p is either empty or one residue class modulo this exact order, so its empirical probability is at most Y^{-A}+1/X and Haar probability at most Y^{-A}. Primes p|a never contact. For the fixed p=2 with a odd, use w=v_2(a²−1)≥3 and H_2=w+K_2. The order modulo 2^{H_2} is 2^{K_2+1}, by LTE; the same probability bound holds. When a is even no 2-contact is possible by coprimality.

Truncate the full entire profile to p≤Y and cap every depth at H_p. If no supported prime beyond Y and no depth above its H_p occurs, the truncated profile agrees with the true profile. By the union bound, total empirical disagreement probability is O(Y^{-ρ}+X^{-1/3}+Y^{1−A}+Y/X) and Haar disagreement probability O(Y^{-ρ}+Y^{1−A}). This controls total-variation loss in passing to the truncations.

The truncated profile, including all e simultaneously, is determined by n modulo
    M= lcm_{p≤Y,p∤a}(p, ord_(p^{H_p}) a).
The divisibility by each p and every level up to H_p are defined by these residue tests. Crucially, log M is not governed by H_p itself: the lifting formula eliminates w_p, irrespective of how large a genuine native depth may be. Since d_p≤p−1 and K_p log p≤A log Y+log p,
    log M ≤ O_A( Σ_{p≤Y}log p + π(Y)log Y ) ≪_A Y
by Chebyshev. The p=2 term is O_A(log Y), absorbed. Thus choose Y=ε_A log X with ε_A a sufficiently small positive constant so M≤X^{1/2} for large X. The variation distance of the uniform 1≤n≤X residue law modulo M from the uniform residue law is at most M/X≤X^{-1/2}. A deterministic map to the entire truncated profile does not increase total variation. Combining errors yields O((log X)^−ρ) as asserted. This method establishes a rate for the joint countable whole profile; it need not estimate its potentially large integer values.

For a fixed finite menu, perform the same truncation for each member separately at every p, combining the p-divisibility, squareowner intersection, and depth predicates. The union bound increases by a fixed number of members and the logarithm of the total lcm by the same constant factor. At p>Y use the rank-g shared-support phase tail and large-p rounding bound with one nonzero earlier row. This gives exactly the same rate exponent ρ=g/(g+1), for the vector of all depth-root profiles restricted to primes satisfying every square contact.

## Homogeneous inherited factors

For fixed even a and a^n±1, the companion unconditional inherited decomposition writes the entire inherited factor profile in terms of the tame contact predicate and v_p(n) at each p. Its controlling index factor J(n)=gcd(n,a^{2n}−1) has the large-prime support estimate O(Y^{-1/2}) uniformly empirical and Haar, from the underlying rank-one tail (the exact upper uniform count has no +1 rounding because the relevant index periods are literal divisibility). Restrict p≤Y and cap v_p(n) at K_p. The event of cap exceedance has probability ≤p^{-K_p}≤Y^{-A} by exact multiple counts. The joint both-sign and all-depth inherited profile is determined by n mod lcm_{p≤Y}(d_p,p^{K_p}); as above log modulus O_A(Y), choose Y≈ε_A log X. The same coupling and finite-residue estimate gives the stated TV rate, with no dependence on unbounded native baseline depths. This concerns the inherited factors only, not the full native squarepart.

## Limiting full-depth size tail on exponent-sharing support

The TV conclusion concerns the entire distribution, not only truncated index factors J_c. It also gives a useful bound for actual full-depth supported factors, whose values need not divide the exponent. For the Haar profile of the single shift, and for each member of the finite shared-shift menu (simultaneously, by a fixed-size union bound),
    μ{ max_{e≥2} U_e>Z } ≪ (1+log_3 Z)/log Z ,
and for the empirical profile,
    μ_X{ max_{e≥2} U_e>Z } ≪ (1+log_3 Z)/log Z + (log X)^{−ρ}.
These bounds do not claim a uniform Kim-scale tail for the full U_e. As before all factors are supported on actual exponent-sharing squareowners.

Indeed U_e≤U_2 for all e≥2. At odd p∤a let W=v_p(a^U+c) in Haar, and I the indicator of a supported squareowner. Its baseline contribution to E[I W log p] is bounded by w_p log p·P(I=1)≤C/p, since w_p log p≤d_p log a and P(I=1)≤1/(p d_p). In the menu, replace d_p in that probability by D_p, the lcm of all tame base orders, since the simultaneous squareowner phases and p|U form a single class modulo pD_p, and d_{i,p}≤D_p for each member. For the extra depth,
    E[I (W−w_p)_+] ≤ Σ_{j≥1} P(I=1,W≥w_p+j) ≤ Σ_{j≥1}1/(d_p p^j).
In the joint menu the denominator may again use D_p p^j, by taking the lcm of the actual localized depth phase and the other tame contacts. Thus summed extra expected log mass over all supporting p is finite: the rank-sensitive dyadic prime inventory gives Σ_{p∼R}1/(pD_p)≪R^{-ρ}, so inserting log p preserves convergence. The fixed p=2 contributes finite expected depth by exact growing order. The truncated expectation therefore satisfies E log U_{2,≤Y} ≪1+Σ_{p≤Y}1/p ≪1+loglog Y by the elementary prime harmonic bound.

The large-support-prime event p>Y has Haar probability ≪Y^{-ρ}; on its complement the full U_2 equals its ≤Y part. Markov applied to log U_{2,≤Y} bounds the remaining probability by O((1+loglog Y)/log Z). Choose Y=(log Z)^{2/ρ} for large Z. Then Y^{-ρ}=(log Z)^{-2} and loglog Y=log_3 Z+O_ρ(1), proving the Haar size tail. The empirical probability differs by at most the quantified TV distance already proved, giving the second assertion. Neither estimate asserts size control on the complete non-index-supported native squarepart.
