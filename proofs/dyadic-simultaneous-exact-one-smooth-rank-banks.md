# Simultaneous superpolynomial exact-once factors in actual dyadic plus and minus rows

28 December 2026. AI-assisted proof note, conditional on the recent ordinary-prime density result of Vitaliy Ogarko, [More than one third of primes are non-Wieferich (arXiv:2612.36233v2)](https://arxiv.org/abs/2612.36233v2). It uses no ERH and does not assert squarefree rows. The source's abstract states lower weighted density of base-2 non-Wieferich primes greater than 0.4745826489, with weight log(p)/p; treat this as the explicitly named input (not a proof independently reproduced here). All remaining arguments elementary or standard fixed-field Chebotarev and classical upper sieve.

**Theorem.** There exist fixed delta>0 and infinitely many positive integers n with bounded v_2(n) such that, SIMULTANEOUSLY for both signs,

    log product_{p : v_p(2^n ± 1)=1} p  >> (log n)^(1+delta),

and the number of these exact-once prime divisors for each sign is >> (log n)^(1+delta)/loglog n. One can also insist on a fixed v_2(n) by passing to a subsequence. No inference that either entire row is squarefree.

## 1. No single 2-primary rank class is large enough to contain the source's ordinary mass

For every odd prime p put a(p)=v_2(ord_p 2). The following upper densities, ordinary natural and hence weighted by log(p)/p, all hold unconditionally.

If a(p)=0, then p is either 7 mod8 (density1/4) or 1 mod8 with 2 a fourth power (density1/8). For the second assertion note that ord odd requires 2 to be an eighth power since p=1 mod8, so a fortiori fourth power. In the latter progression fourth-power membership is exactly splitting in the fixed field L=Q(zeta8,2^(1/4)). Its degree is 8: Q(zeta8) already contains sqrt2 but not the real fourth root of 2, since the pure quartic field Q(2^(1/4)) is not Galois whereas every subfield of the abelian cyclotomic field is Galois. Adjoining the fourth root gives the splitting field, Galois nonabelian. Thus density a=0 at most3/8.

For a=1, the possibilities are p=3 mod8 or p=1 mod8, total density1/2, excluding the subset p=9 mod16 with 2 not a fourth power: on that subset v2(p−1)=3 and the quadratic-residue but not fourth-power condition forces a=2. For a=2, possibilities p=5 mod8 or p=1 mod8, total1/2, excluding p=9 mod16 with 2 a fourth power, which forces a<=1. Each excluded subset has density1/16: L∩Q(zeta16)=Q(zeta8), since both extensions are degree8 over Q but L nonabelian and Q(zeta16) abelian, with common degree4 cyclotomic field. Hence in their degree16 compositum, the two restriction pairs with cyclotomic Frobenius9 mod16 and L projection identity or the nontrivial element in Gal(L/Q(zeta8)) each specify a single central element. (The latter subgroup is normal order2, hence central.) Fixed-field Chebotarev gives density1/16 each. Consequently both a=1 and a=2 have upper density7/16=0.4375.

For a>=3 necessarily p=1 mod8, density1/4. Thus *every* rank class has upper density ≤7/16. Also all a>A imply p≡1 mod2^(A+1), density2^(-A). These are upper bounds, not claims of exact rank distributions.

The weighted density input is
    liminf_{X→∞} (1/log X) Σ_{p≤X, ordinary} log(p)/p > 0.47458,
where ordinary means v_p(2^(p−1)−1)=1, and the denominator is asymptotic to the total weight log X by Mertens. It follows that infinitely many dyadic intervals [X,2X) have ordinary weighted mass ≥0.46 log 2: otherwise summing eventual interval upper bounds contradicts this lower limit. For each fixed a, the finite Chebotarev supersets above give weighted mass at most (7/16+o(1)) log2 in each such interval, by partial summation of their prime counting asymptotic. Fix A large enough that 2^(-A)<0.004. Removing all a>A costs at most (0.004+o(1))log2 in each interval.

## 2. Smooth p−1 costs arbitrarily little

For any fixed theta<1 sufficiently close to1, remove all p in [X,2X) with P^+(p−1)>X^theta. Write p=k q+1 with q prime>X^theta, k<=2X^(1−theta). For p,q odd, k even. The classical uniform dimension-two Brun/Selberg upper sieve gives
    # {q<=Z prime: kq+1 prime} << (k/phi(k)) Z/(log Z)^2
with absolute constant, uniformly in even k>=2 and Z>=3. This standard exact uniform bound is used by [Ford, Luca and Moree, Proposition 7](https://www.ford126.web.illinois.edu/wwwpapers/phi_non_div_q.pdf), citing Halberstam–Richert, Theorem 5.7. Take Z=2X/k; for theta>=0.9, log Z>=theta log X. Summation gives
    # removed << X/(log X)^2 Σ_{k<=2X^(1−theta)} 1/phi(k)
             << (1−theta) X/log X + O(X/(log X)^2)
with constants absolute for theta>=0.9. The bound sum 1/phi(k)<<log Y follows directly from k/phi(k)=Σ_{d|k} mu²(d)/phi(d), summing 1/k and using convergence of Σ mu²(d)/(d phi(d)). The weight of any removed p is at most log(2X)/X. Thus by choosing a fixed theta<1 sufficiently close to 1 we make removed weighted mass <0.004 log2 for all sufficiently large X.

In the infinitely many good intervals of §1, after both removals we retain >0.45 log2 weighted ordinary mass, all with smooth p−1 and rank classes 0<=a<=A. Since any *one* class has upper mass (7/16+o(1)) log2 <0.44 log2, at least two distinct classes each have a fixed positive weight bounded below independently of X: the largest class has at least 0.45/(A+1) log2, and among the remaining classes some has at least 0.01/A log2 for large X. Each such class therefore has >> X/log X primes, all ordinary and all with P^+(p−1)<=X^theta. Label the two classes a_lo<a_hi.

## 3. One actual exponent, both signs, every selected depth exactly one

Write d_p=ord_p(2). Choose n as the least common multiple of all d_p for the lower class and all d_p/2 for the upper class. Its 2-adic valuation is exactly a_hi−1, since a_lo<=a_hi−1. Hence for each upper-class prime p, n is an odd multiple of d_p/2, so 2^n≡−1 mod p. For each lower-class prime, n is a multiple of d_p, so 2^n≡1 mod p.

Furthermore no selected prime p divides n. Indeed every selected p is in [X,2X); every d_q divides q−1<2X; for an odd prime p>=X to divide q−1, it would force 2p<=q−1 (since q−1 even), impossible. Thus p divides none of the factors in the lcm. Since p is ordinary, v_p(2^(d_p)−1)=1 by LTE from the definition and d_p|p−1 (the exponent (p−1)/d_p is prime to p). In the upper class this is also v_p(2^(d_p/2)+1)=1. Applying LTE with the prime-to-p multiplier n/d_p or n/(d_p/2) proves exact v_p=1 in the claimed signed row. This is an actual integer divisibility statement, not an order-only or fake-owner row.

All prime factors of n are <=X^theta, and their exponents at most floor(log(2X)/log ell) since each lcm argument <2X. Thus
    log n <= pi(X^theta) log(2X) << X^theta.
For each sign the product of the selected distinct primes has logarithm >> X, and their count >> X/log X. Therefore with delta=1/theta−1>0,
    log product_{v_p(2^n±1)=1} p >> (log n)^(1+delta)
and, using monotonicity of X/log X for large X,
    # {p : v_p(2^n±1)=1} >> (log n)^(1+delta)/loglog n.
The exponents n are unbounded, since each has a prime factor of one signed row exceeding X and X grows. Their v2(n)<=A−1; some value occurs infinitely often. This concludes.

The single-sign conclusion for 2^n−1 alone follows even more easily from any positive ordinary weighted density. The simultaneous construction specifically uses the strict gap .47458>.4375 to avoid any GRH assumption on individual order-rank densities. The smooth deletion is near theta=1, no optimized numerical exponent claimed. The result is exact-once superpolynomial mass, not a lower bound nearly as large as the full row (which has log size ~n), and does not control the squarefull residual. It does not establish fixed-shift squarefree infinitude. No claim of literature priority.

## 4. Sharper fixed lcm-exponent sequence and explicit selected prime size

One can strengthen the constructed exponents to a specific universal least-common-multiple sequence, rather than taking an lcm that depends on the retained prime factors. In §2 remove additionally all p≤2X for which any prime power ell^j|p−1 with j≥2 has ell^j>X^theta. This costs o(X/log X): for each such power ≤2X, count at most 2X/ell^j+1≪X/ell^j integers p, and sum over j=2,...,floor(log(2X)/log2). For each j, even allowing every integer ell≥2, the reciprocal tail with ell>X^(theta/j) is at most X^(−theta)+X^(−theta(j−1)/j)/(j−1) by the integral bound plus first term, hence total << log X · X^(−theta/2). Since theta>0 fixed, the removed prime count is << X^(1−theta/2) log X=o(X/log X) and weighted mass o(1). The good two-class intervals still exist.

Put Y=floor(X^theta). For the selected class pair of §3, now set

    n = 2^(a_hi−1) · oddpart(lcm(1,2,...,Y)).

All odd prime powers dividing any selected d_p divide this odd lcm; upper-class d_p/2 and lower-class d_q therefore divide n with the same required 2-adic parity as before. None of the selected primes (all ≥X) divides n, since every prime factor besides2 is ≤Y. This preserves exact-once LTE simultaneously. By prime number theorem for the Chebyshev function ψ(Y), log n = ψ(Y)−floor(log_2 Y) log 2 + O_A(1)∼Y∼X^theta. (The odd lcm removes just the power of2.) Passing to a subsequence fixes a_hi, so there is a single fixed nonnegative integer v such that infinitely many universal lcm exponents n=2^v oddpart(lcm(1,...,Y)) have both conclusions of the main theorem.

Furthermore for those exponents, every one of the selected primes for each sign has magnitude between X and 2X, hence is of size Θ((log n)^(1/theta)); each sign has >> (log n)^(1/theta)/loglog n distinct exact-once primes in this scale, with log product >> (log n)^(1/theta). The exponent itself is completely specified by Y and the fixed rank color; no factorization of the signed dyadic row is used to choose its odd part. This is still only an exact-once lower bound, with no control of other square factors.