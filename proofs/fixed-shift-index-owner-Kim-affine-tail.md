# Uniform Kim-scale tail for actual exponent-sharing squareowners with affine phases

1 January 2027. Stronger companion to the exact fixed-shift index-sharing distribution. The homogeneous greedy divisor argument can survive translated residue classes by using small-prime truncation and a bounded-size prefix. This gives a uniform threshold bound at the Kim scale, not merely the elementary smooth-part stretched-log tail. The argument handles genuine fixed arbitrary shifts and joint fixed menus. It still concerns only squareowners dividing the exponent.

Fix a_i≥2 and nonzero c_i with gcd(a_i,c_i)=1 for a nonempty finite menu i=1,...,k. All N_{i,n}=a_i^n+c_i nonzero. Let g≥1 be the multiplicative rank modulo sign of the fixed rational list {a_i,−c_i}, i.e. the size of a maximal multiplicatively independent sublist. For a single coprime pair a,c, g=2 if |c|>1, and g=1 if |c|=1. Define the ACTUAL shared index factor
    J(n)=∏_{p|n : p²|N_{i,n} for every i} p^v_p(n).
It divides n. Write B(Z)=log Z log_3 Z/log_2 Z for large Z. For every fixed κ<g/(g+1),
    # {n≤X:J(n)>Z} ≪_(menu,κ) X exp(−κ B(Z))                 (1)
uniformly X≥1,Z sufficiently large, unconditionally using the rank-g reciprocal-order mean (proved in proofs/rank-sensitive-joint-order-reciprocal-average.md and recapped in the companion uniform split-gcd proof). Thus arbitrary fixed independent c has coefficient 2/3 even though its primitive order phases are translated rather than homogeneous. Nothing about unrestricted p∤n follows.

For primes actually supporting all shifts define D_p=lcm_i ord_p(a_i), and for squarefree d of such primes D(d)=lcm_{p|d} D_p. Then D_p|p−1. At all actual contacts each target −c_i lies in <a_i> modp, so the joint exponent of ALL the bases and targets at such d equals D(d). Hence on this catalogue, the reciprocal sum is bounded by the general rank-g mean for a maximal independent fixed sublist:
    Σ_{d≤t, supported, squarefree} 1/D(d) ≪ t exp(−κ_0 B(t))
for every κ_0<g/(g+1). Indeed the order exponent of the independent sublist divides D(d). This avoids any assumption of independence of actual phases.

## 1. Two negligible truncations

For each odd supporting p, the simultaneous square contacts impose either no n or one n residue modulo lcm_i ord_(p²)(a_i), by compatibility of individual exact phases. The further condition p|n gives one residue modulo pD_p, since each lifted order is its tame order times either 1 or p. Therefore count ≤X/(pD_p)+1. Rank-g global collision inventory bounds the supporting-prime tail by
    Σ_{p>Y}1/(pD_p) ≪_(menu) Y^(-g/(g+1)).
To prove this, use a maximal independent sublist in the monomial collision proof: if H≤D_p<2H then all its monomials lie in a subgroup of this size, so at most O(H^(1+1/g)/log(2H)) such primes. Grouping prime-height dyad U and splitting D_p≤U^(g/(g+1)) or larger gives the stated tail as in the rank-sensitive mean note. Fixed p=2 is harmless.

Control rounding as in prior arbitrary-shift exponent-sharing distribution: for p≤X^(2/3) sum +1 over at most X^(2/3) primes; for p>X^(2/3), n=p m with m<X^(1/3), and Fermat congruence from even just one original shift gives p|a_1^m+c_1. Its nonzero logheight is O(m), so total such (p,m)≤O(X^(2/3)/log X). Therefore
    X^−1 #{n≤X: some p>Y divides J(n)} ≪ Y^(-g/(g+1))+X^−1/3.
Also the proportion of n with n/rad n>Z^η is O(Z^−η/2), from the powerful-divisor reciprocal tail as proved in the split-gcd note. We may assume Z≤X since J(n)|n. For any fixed sufficiently small η>0, discard these two exceptional sets with Y=Z^η. Their relative sizes decay polynomially in Z, negligible versus (1). On surviving n with J(n)>Z,
    b=rad J(n)>Z^(1−η),      P^+(b)≤Z^η.                    (2)

## 2. Greedy and affine CRT with controlled prefix

Select d|b by descending-prime greedy, taking each prime unless it divides the order lcm of previously selected larger primes. Because D_p|p−1, later smaller selections cannot have order divisible by a larger selected prime. Every omitted prime divides D(d); consequently gcd(d,D(d))=1 and b/d|D(d). Thus dD(d)≥b>Z^(1−η). This is the same independent-divisor lemma as for split gcd, but there is now NO assertion D(d)|n.

For any fixed squarefree d of the catalogue, if all actual first-power contacts are compatible, the conditions a_i^n=−c_i modd for all i determine one residue n modD(d) by uniqueness of the exponent class in each generated cyclic group and CRT. At actual d|J(n) we also have n≡0 modd. Since gcd(d,D(d))=1 there is one class modulo dD(d), and the number of candidates ≤X/[dD(d)]+1. If d≤Z^(1−2η), necessarily dD(d)>Z^(1−η) in this case, so summing over all such d bounds the relative count by
    O(Z^−η+Z^(1−2η)/X)=O(Z^−η+Z^−2η).

Otherwise d>Z^(1−2η). By (2) all its prime factors ≤Z^η, so a prefix product d' of its primes can be chosen with
    Z^(1−3η)≤d'≤Z^(1−2η).
Since d'|d, D(d')|D(d), so gcd(d',D(d'))=1. All its actual supporting/contact conditions are inherited, and the affine CRT gives at most X/[d'D(d')]+1 rows per d'. Summing the +1 costs relative O(Z^(1−2η)/X)=O(Z^−2η). The reciprocal part, by dyadic summation of the rank-g reciprocal mean exactly as in the split-gcd companion, is
    Σ_{d'≥Z^(1−3η)} 1/[d'D(d')] ≪ exp(−κ_1 B(Z^(1−3η)))
for any fixed κ_1<κ_0. Since B(Z^(1−3η))=(1−3η+o(1))B(Z), choose η small and κ_1,κ_0 sufficiently close to g/(g+1) to give (1). No residue alignment beyond actual compatibility is introduced. This entirely controls affine rounding even when original dD(d) is huge compared with X.

The new result strengthens the uniform tail for J_c(n) and the simultaneous truncated all-depth index-supported factors dividing it, but does not bound the actual power-root factor supported there beyond its index truncation (the depth may exceed v_p(n)), nor any prime square with p∤n. The previously proved total-variation supported-profile convergence is unaffected. No fixed-shift squarefree infinitude or unrestricted owner rarity is asserted.
