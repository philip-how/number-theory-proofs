# Actual plateau same-shift linear-rank fresh prime fan on density-one prime multipliers, all binary colors

There exist absolute c0,c1>0 and a relative-density-one set G of odd primes m such that for EVERY s≥0, n=2^s m with m∈G sufficiently large, and every actual native prime p of 2^n+1 (ord_p(2)=2n), putting h=v_p(2^n+1), there are at least c0 m/log²m distinct actual rational primes q with:
* q divides some same-shift neighbor 2^{n+r}+1 or 2^{n−r}+1 with 0<|r|<n, where r=2^s t, t odd;
* q∤(2^n+1)(2^n−1);
* ord_q(2)=2^{s+2}u or 2^{s+3}v for an odd prime u or v ≥c1 m, hence ord_q(2)≥c1 n;
* ℓ_p(q)≠0 mod p^{h+1}, principal logarithm at p.

No height/depth limit; uniform even if s grows arbitrarily. The relative-density-one set G depends only on m, not s,p,h. This extends the all-binary-color pointwise polynomial rough bank to near-linear actual native prime-rank sources at a typical prime multiplier and in the SAME fixed shift +1. No squareowner rarity, and q need not be ordinary to its own base.

## 1. Weighted Lemoine representations on density-one prime m

We only require the elementary Vinogradov almost-all binary circle method with the second linear coefficient 2. For completeness derive the version for prime targets directly, without assuming Lemoine's conjecture. Let X→∞ and m∈(X/2,X] prime. Set Q=(log X)^B with B a sufficiently large fixed constant. Write
S(α)=Σ_{1≤a≤X} Λ(a)e(aα), V(β)=Σ_{1≤a≤X}e(aβ), e(x)=exp(2πix).
The weighted representation count R(m)=Σ_{u+2v=m}Λ(u)Λ(v) is the Fourier coefficient of S(α)S(2α).

Use major arcs |α−a/q|≤Q/X modulo1 for gcd(a,q)=1, q≤Q. These are disjoint for large X since rational spacing ≥Q^{-2}. On minor arcs, Dirichlet approximation with denominator ≤X/Q produces reduced a/q with Q<q≤X/Q and |α−a/q|≤Q/(qX)≤1/q². The classical Vinogradov–Vaughan prime exponential estimate gives
|S(α)|≪(X/√q+X^{4/5}+√(qX)) log^4 X
on these approximants (see standard Vaughan The Hardy–Littlewood Method; also stated in Bhowmik–Grimmelt arXiv:2607.27282 §4 equation (4.8)). Thus sup_minor |S|≪X/log^A X for any prescribed A by choosing B large. Parseval gives ∫_0^1|S(2α)|² dα=ΣΛ(a)²≪X logX. Hence Bessel yields
Σ_{m≤X}|∫_minor S(α)S(2α)e(−mα)dα|² ≪ X³/log^{2A−1} X.
For all but O(X/log^3 X) targets, minor integral is o(X), by taking e.g. A=10 and the threshold X/logX. This exceptional set removes only o(X/logX) prime targets.

On major α=a/q+β, q≤Q and |β|≤Q/X, the Siegel–Walfisz prime number theorem in logarithmic moduli and partial summation give
S(α)= μ(q)/φ(q) V(β)+O_A(X/log^A X),
S(2α)= μ(q')/φ(q') V(2β)+O_A(X/log^A X),
q'=q/gcd(q,2).
The numerator of 2a/q after reduction is coprime to q'. Both errors are uniform with any desired A for fixed B, since the total variation factor is O(Q). This standard form follows by summing the residue-class SW errors over q classes, then partial summation; any polynomial log loss can be absorbed. Total major arc length O(Q³/X) (a crude bound from ∑φ(q)≤Q² suffices); products' errors integrated are o(X) by choosing A large after B.

The main term equals
J_Q(m) Σ_{q≤Q} μ(q)μ(q') c_q(m)/(φ(q)φ(q')),
J_Q(m)=∫_{−Q/X}^{Q/X} V(β)V(2β)e(−mβ)dβ,
where c_q is the Ramanujan sum. For m prime>X/2 and Q≪m, c_q(m)=μ(q). For odd squarefree q the coefficient is μ(q)/φ(q)^2. For even squarefree q=2k, k odd, q'=k, coefficient μ(k)/φ(k)^2, the same as for k. Other q have μ(q)=0. Therefore the finite sum tends uniformly to the strictly positive constant 2∏_{ℓ>2}(1−1/(ℓ−1)^2), by absolute convergence (φ(q)≫q/loglog(3q)). The complete integral over one period equals the count of integer pairs u,v≥1, u+2v=m, both ≤X, namely floor((m−1)/2). Its tail outside |β|≤Q/X is O(X/Q+log X): on |β|≤1/4 use the geometric sum bound O(1/|β|²) for the product, and for 1/4≤|β|≤1/2 use |V(β)|≪1 and |V(2β)|≪min(X,1/||2β||). Consequently J_Q(m)=m/2+o(X). This proves R(m)≫m for a relative-density-one set of prime m in each dyadic interval, with absolute lower bound constant, and hence such a set globally by summing dyadic intervals.

Proper prime-power summands create at most O(√m logm) pairs; their total weight O(√m log³m)=o(m). Thus the count of prime pairs (u,v) is ≫m/log²m. To ensure u,v≥c m, use the same dimension-two upper fundamental lemma as the rough-source proof. For u≤εm use sieve on odd parts of u(m−u), and for v≤εm on v(m−2v), dropping parity in each case. For odd prime ℓ below Y=(εm)^θ, there are exactly two forbidden residue classes because m prime>Y and the coefficient 2 is invertible. Remove at most O(Y) cases where a prime summand is smaller than Y. With level (εm)^{1/2}, fixed small θ, and local density 2/ℓ, the fundamental lemma gives O(εm/log²m)+o(m/log²m), absolute constant for each fixed ε. Choose ε sufficiently small relative to the positive main count. There remain ≫m/log²m pairs of odd primes u,v≥εm (the prime 2 is excluded for large m). This exceptional set and count are independent of all owner arithmetic.

## 2. Actual same-shift offsets and quadratic collision

For each retained pair m=u+2v, set t=4v−m, r=2^s t. Then m+t=4v and m−t=2u, and 0<|t|<m (t odd), so both actual neighbor exponents are positive. We allow either sign of the offset: the paired rows are still the same two-sided original sequence. Their binary exponent colors are s+2 and s+1 respectively.

For actual native p, ord_p2=2n, h=v_p(2^n+1), the exact plateau reflection digit from the prior fresh-bank proof is valid for all 0<|r|<n:
F(r)=ℓ_p(2^{n+r}+1)−ℓ_p(2^{n−r}+1),
F(r)/p^h mod p = u_p [r+n(2^r+1)/(2^r−1)].
Here u_p=ℓ_p(2)/p^h mod p nonzero; the formula for negative r is unchanged because the ratio identity uses the unit 2^r and d∤r. For any distinct r,r+d in (−n,n), their positive difference d<2n<p; writing a=2^r mod p,b=2^d mod p, equal digits imply d(ba−1)(a−1)=2n a(b−1), a nonzero quadratic in a. Distinct r in this interval give distinct a because its span is <2n. On offsets r=2^s t, each positive difference is 2^s j for 1≤j<2m, hence every digit fiber has O(√m) members. Different prime representations give different t because v determines u.

## 3. Uniform elimination of variable pure-dyadic sources

For the neighbor exponent 2^{s+2}v, prime divisor q either has ord_q2=2^{s+3}v or pure rank 2^{s+3}; for 2^{s+1}u the analogous rank is 2^{s+2}u or 2^{s+2}. The pure-rank primes are exactly the factors of fixed seeds F_{s+2},F_{s+1}, respectively (fixed for the chosen color). LTE gives v_q(seed)+v_q(v) or v_q(seed)+v_q(u). The baseline terms are constant for all pairs, hence give one fixed principal-log difference C mod p^{h+1}.

A variable pure-rank contribution can occur ONLY when q=v or q=u, respectively. Since u,v≥εm, each such seed prime is ≥εm and at most m. Both seeds have log size O(2^s), so the total number of their prime factors ≥εm is O(2^s/logm). Also a pure-rank seed prime satisfies q≡1 mod 2^{s+2} (or the larger 2^{s+3}), so the total candidates ≤m in either seed are O(m/2^s), with no additive 1 needed because q>1 and q=1+j2^{s+2}, j positive. The smaller of these two bounds is O(√(m/logm)) uniformly over ALL s. Each q=v determines one pair; each q=u likewise determines one pair. Discard these O(√(m/logm)) pairs; they are negligible compared with m/log²m. All remaining pure-rank source contributions are fixed.

On a remaining pair with no active nonpure prime q (ℓ_p(q)≠0 mod p^{h+1}), the full reflected difference equals C. The digit formula and fiber bound then imply at most O(√m) such pairs, independently of all owner parameters (if C not divisible by p^h modulo p^{h+1}, none). Thus ≫m/log²m remaining pairs have at least one actual q with active log and rank 2^{s+3}v or 2^{s+2}u. A selected q defines its colored prime multiplier, and that multiplier determines its partner in m=u+2v; hence no selected q can be used for different pairs. All selected q have true order ≥ε n, and are fresh from both central rows: their order has 2-adic valuation s+2 or s+3, while central plus has order valuation s+1 and central minus at most s. This establishes every claimed property.

The only prime-distribution input is the standard unconditional Vinogradov–Vaughan bound and Siegel–Walfisz for logarithmic moduli, used explicitly to prove the needed almost-all linear binary representation. No Goldbach or Lemoine conjecture, GRH or ABC assumption. The result is a pointwise necessary source bank; does not show original fixed-shift squarefree values occur infinitely often.


## 4. Density-one arbitrary odd multiplier (prime condition removable)

The theorem also holds for a set G' of relative natural density one among all odd integers m, not just the relative-density-one prime set G. Everything after the weighted prime representation input is unchanged; the near-linear actual fresh-rank conclusion never needed m itself prime. Here are the changes to the representation proof.

The major arc calculation for odd m∈(X/2,X] is identical with general Ramanujan sums. For any odd squarefree k, the terms q=k and q=2k contribute the same coefficient c_k(m)/φ(k)^2, because c_2(m)=−1 and μ(2k)μ(k)=−1. Non-squarefree q vanish. The infinite series is thus
S(m)=2∏_(ℓ>2)[1+c_ℓ(m)/(ℓ−1)^2]
    =2∏_(ℓ>2)(1−1/(ℓ−1)^2) ∏_(ℓ|m,ℓ>2)(ℓ−1)/(ℓ−2) ≫ 1.
For each m the product converges absolutely, since only finitely many ℓ divide m. The truncated major arc coefficient approximates this series for almost all m, by the following elementary uniform average bound. If k squarefree then
|c_k(m)|=∏_(ℓ|k)(1+(ℓ−2)1_{ℓ|m}).
Average over all positive m≤X. Expand by divisors d|k, using probability d|m ≤1/d exactly for integer X (take X integral), to obtain expectation at most ∏_(ℓ|k)(1+(ℓ−2)/ℓ)≤2^ω(k). This upper bound is independent of k and X, including k>X. Consequently the expected absolute singular tail beyond Q, including the doubled even terms beyond Q when k>Q/2, is at most
O(Σ_{k>Q/2} 2^ω(k)/φ(k)^2)=O(Q^{−1+o(1)}).
Here 2^ω(k)=k^{o(1)} and k/φ(k)=k^{o(1)} uniformly. By Markov it is o(1) on a density-one set of m. This remains true upon restricting to the odd dyadic interval (X/2,X], which contains a positive share of all m≤X. Since S(m) has a uniform positive lower bound, the same major integral and minor Parseval argument yields R(m)≫m S(m) on the retained m. Prime-power contamination remains o(m), so there are ≫m S(m)/log²m genuine prime representations.

For endpoint removal the sieve density now is ν(ℓ)=1 if ℓ|m and 2 otherwise. The dimension-two product condition stays absolute, and the exact sieve product through Y satisfies
V_m(Y)≪ [∏_(ℓ|m, ℓ>2)(ℓ−1)/(ℓ−2)]/log²Y ≪ S(m)/log²Y,
by factoring out ∏_(3≤ℓ<Y)(1−2/ℓ)≍1/log²Y. Thus the number of endpoint pairs with one summand ≤εm is O(εm S(m)/log²m)+o(m/log²m), with absolute constant at fixed sufficiently small ε, exactly as required. Choose ε small and retain ≫m S(m)/log²m≥c m/log²m central prime pairs. The exceptional set in this argument is density-zero among odd m and independent of every owner/color. The earlier direct prime-target calculation remains useful to give relative-density-one among PRIME multipliers as well, since the general-density exceptional set need not have small relative density among primes.

All later actual-factor, binary-color, pure-seed variable LTE and log-fiber arguments are valid for arbitrary odd m, including composites. Hence both forms of density conclusion hold.
