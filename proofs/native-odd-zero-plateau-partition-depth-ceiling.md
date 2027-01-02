# Explicit logarithmic zero-plateau ceiling at every odd native plus owner

2 January 2027. New direct ceiling on the length of a completely vanishing lower wild spectrum even at arbitrarily high actual Wieferich depth. Uses genuine small elements in Q(√−2) and elementary partition-product collisions modulo the actual oriented prime powers. Unlike earlier first-missing-digit source banks, it bounds how long the lower spectrum can remain identically zero; it still does not exclude the nonzero dense branch or arbitrary depth-two native owners.

Let n odd tend to infinity, N=2n, p≥5 an actual native prime with ord_p2=N, h=v_p(2^n+1)≥2. Write L_p for normalized p-adic principal-unit log divided by p, so for a p-unit L_p(x) modp is the negative Fermat quotient. Suppose for an integer s with 1≤s<h we have the full actual lower-zero profile

    L_p(2^j−1) ≡0 mod p^s for every 1≤j<N.             (1)

Then necessarily

    s ≤ (2 log 2/π² + o(1)) log p                       (2)

as p→infinity. In particular an actual native owner with h/logp→infinity cannot have its lower spectrum zero through more than O(logp) digits, independent of its height n. A simpler positive-product argument below gives the slightly weaker constant 3 log2/π², independently of the signed-partition asymptotic. The elementary subset version alone gives s≤log_2 p+O(1).

## 1. Actual independent elements all reducing to the first pure unit plateau

Put k=(n−1)/2. In E=Q(w), w²=−2, orient the prime ideal P above p by 1−2^k w, whose norm is 2^n+1. The conjugate ideals are disjoint away 2 since the elements sum to 2; P has exact depth h and residue degree1. In particular

    w≡2^(−k) mod P^h.

For each integer t with 3≤t≤k put α_t=2^t+w∈O_E. Then modulo P^(s+1), since s<h,

    α_t ≡ 2^(−k)(2^(k+t)+1).

Here k+t≤2k=n−1, so 0<k+t< n and 0<2(k+t)<N. By (1), L_p(2^(k+t)+1)=L_p(2^(2(k+t))−1)−L_p(2^(k+t)−1) vanishes modp^s. Also L_p(2) vanishes modp^s by the actual native h and odd-prime LTE. Thus α_t is a unit whose reduction in O_E/P^(s+1)≅Z/p^(s+1) lies in the Teichmuller subgroup, of cardinal p−1. This uses the true lower spectrum and no distribution of its colors.

The α_t for t≥3 are multiplicatively independent even in their norms. Indeed N_E α_t=2^(2t)+2=2(2^(2t−1)+1). By classical Zsigmondy at exponent 2(2t−1)≥10 there exists a prime of exact multiplicative order 2(2t−1) for base2, dividing this norm and none of the earlier norms (their possible orders divide a smaller positive integer). Taking the largest index with nonzero exponent in a putative relation of norms gives a contradiction. In particular all distinct exponent vectors yield distinct rational algebraic products.

At the complex embedding |α_t|²=2^(2t)+2. For any ε>0 choose a sufficiently large FIXED integer T≥3 so for t≥T we have

    log N_E α_t ≤ (2 log2+ε)t.

This follows immediately from the exact norm and t≥T. We may subsequently let ε tend to zero by choosing T fixed for each estimate, avoiding any uniformity issue.

## 2. Positive partitions: elementary asymptotic ceiling

For L large, the number of nonnegative exponent vectors (u_t) with t≥T and Σ t u_t≤L is at least exp((π sqrt(2/3)+o(1)) sqrt L), by Hardy–Ramanujan partition asymptotics. For clarity removal of finitely many parts <T incurs only a polynomial loss: partition floor L in all ways, delete small parts, and each remaining vector can have at most (L+1)^(T−1) preimages. The count is for total weight at most L, so no issue of fixing the removed weight.

Assuming L≤k, all products of corresponding α_t reduce into the same Teichmuller group of size p−1. If the product count is >p−1, two different products U,V coincide modulo P^(s+1). Their difference is a nonzero algebraic integer of norm divisible by p^(s+1). But

    log N_E(U−V) ≤ log4 + max(log N_E U, log N_E V)
                   ≤ log4 + (2 log2+ε)L.

Hence (s+1)log p≤(2 log2+ε)L+log4.

Take L=floor((3/(2π²)+δ)(log p)^2), δ>0 fixed small, so count >p for large p. If s were ≥(3 log2/π²+δ') log p for any fixed δ'>0, the actual p^h≤2^n+1 with h≥s+1 implies k≥(h log_2 p−1−o(1))/2≥(3/(2π²)+δ'/(2 log2)+o(1))(log p)^2. Choose δ,ε sufficiently small relative to δ', so L≤k and the norm bound contradicts the hypothesized s. Thus s≤(3 log2/π²+o(1))log p.

Without Hardy–Ramanujan one may simply choose the distinct α_t for 3≤t≤ceil(log_2 p)+3, count all subsets (>p), and sum their norm heights ≤log2 (log_2 p)^2+O(log p). If s>log_2 p+O(1), then h≥s+1 and the actual height ensures k≥ceil(log_2 p)+3. The same collision yields s≤log_2 p+O(1).

## 3. Signed partitions: balanced positive and negative budgets sharpen the constant

Consider signed integer exponent vectors (e_t) for t≥T satisfying separately

    Σ t max(e_t,0) ≤ L,       Σ t max(−e_t,0) ≤ L.

The number of these vectors is ≥exp((π sqrt2−o(1)) sqrt L) as L→infinity. Here is a self-contained proof of the lower bound, avoiding an unproved balance assumption in a signed partition model.

Use independent discrete random variables e_t with probability proportional to exp(−λ t |e_t|) for λ>0. Their normalizer is

    Z(λ)=∏_(t≥T)(1+exp(−λt))/(1−exp(−λt)).
    
Expanding logs or using the standard convergent integral sums for partition products gives log Z(λ)=(π²/4+o(1))/λ as λ→0: the numerator log contributes π²/(12λ), denominator log contributes π²/(6λ). This follows by Riemann sums of the integrable functions log(1+e^−x) and −log(1−e^−x), whose integrals follow by their alternating/geometric power series and ζ(2)=π²/6. Omitting finitely many t only O_T(log(1/λ)) error. Likewise mean total cost μ=EΣ t|e_t|=(π²/4+o(1))/λ², since the mean absolute exponent at t is 2e^−λt/(1−e^−2λt), and the integral ∫_0∞ 2x/(e^x−e^−x) dx equals π²/4. Symmetry gives mean positive cost and negative cost each μ/2. Each cost variance is O(λ^−3), since the second moment of |e_t| is O(e^−λt/(1−e^−λt)^2) and summing t² times this bound is O(λ^−3) (split λt≤1 and λt>1, or compare the integrable function x² e^-x/(1−e^-x)²). Independence justifies summing variances. All sums of individual cost expectations finite for λ>0, so the random vectors have finite support almost surely.

Take λ=(1+η)π/√(8L) for any fixed η>0. Then μ=(2/(1+η)^2+o(1))L, and by Chebyshev with variance O(L^(3/2)), both costs are within o(L) of their respective means with probability 1−o(1) (e.g. tolerance L^(7/8)). These vectors meet both L budgets, and their total cost is μ−o(L) or greater. Each such vector has probability at most exp(−λ(μ−o(L)))/Z(λ). Therefore the box contains at least (1−o(1))Z(λ) exp(λ(μ−o(L))) distinct vectors, whose logarithm is at least

    (π²/2+o(1))/λ = (π sqrt2/(1+η)+o(1)) sqrt L.

Let η decrease arbitrarily after the estimate to prove the claimed lower bound. Each nonzero exponent index in the box is at most L; this is exact from the per-sign budgets.

Assume L≤k. Reduce the rational algebraic units ∏α_t^e_t into the Teich subgroup at P^(s+1). For box size >p−1, two distinct exponent vectors collide. Clear denominators by taking their difference vector: its positive and negative weighted costs are each ≤2L. Multiplicative independence ensures the two resulting integral products U,V differ. Both norms are at most exp((2 log2+ε)·2L), and P^(s+1) divides U−V. Thus

    (s+1)log p ≤ log4 +(4 log2+2ε)L.

Now take L=floor((1/(2π²)+δ)(log p)^2), δ>0 fixed small. The signed box size exceeds p−1 by the lower bound just proved. If s≥(2 log2/π²+δ')logp for a fixed δ'>0, then k≥(1/π²+δ'/(2 log2)+o(1))(log p)^2 by actual height and h≥s+1, certainly allowing L≤k for small δ. Choose δ,ε sufficiently small relative to δ' to make the displayed norm upper contradict the hypothesized depth. This proves (2), with no growing-support S-unit theorem used.

## Scope and relation to prior work

This argument uses many genuine *fixed-field* independent small elements α_t whose exact Teich status follows from the original zero spectrum. It forces an active lower digit by a sharp logarithmic scale; e.g. if h≫logp then the lower spectrum is necessarily nonzero strictly before the owner digit. For the usual exact depth h=2 the bound is vacuous, and even when it excludes an extensive zero plateau it leaves a nonzero/dense lower spectrum. It is therefore a new actual wild-depth restriction rather than an unconditional exclusion of arbitrary high-index Wieferich primes, or proof of squarefree infinitude.


## 4. Even exponent extension (same constant, all native plus-one ranks)

If n=2k is even, instead take E=Q(i), i²=−1, and orient the split prime ideal P over p by i≡−2^k mod P^h, using Norm(2^k+i)=2^n+1. For T≤t<k define α_t=2^t+i. Then α_t≡2^t(1−2^{k−t}) mod P^h. The first factor is Teichmüller from native order; the second is Teichmüller modulo P^{s+1} by the assumed lower zero plateau, since 1≤k−t<N and the sign is immaterial. The norms are 2^{2t}+1 and have Zsigmondy primitive primes of exact order 4t, absent from all earlier terms, so the same multiplicative independence argument applies. The archimedean norm estimates are unchanged. Under the contradicted s bound, L chosen in §3 fits strictly below k for large p. Thus the signed partition theorem and constant 2 ln 2/π² hold for every n, including even exponents.
