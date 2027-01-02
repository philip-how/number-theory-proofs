# All-height true-depth character transfer on rough complementary odd neighbors

2 January 2027. AI-assisted partial proof. This is an actual fixed-shift plus-one theorem, not an owner exclusion.

**Theorem.** There is an absolute θ>0 such that for every sufficiently large integer n (arbitrary binary color), every prime p with ord_p(2)=2n, and every prime ℓ|2n, put k=(p−1)/(2n), t=v_ℓ(k). There exist ≫n^θ distinct actual rational primes q dividing physical neighboring values 2^u+1 with n/2<u<3n/2, u odd, satisfying
- q is fresh from both central signs 2^n±1;
- ord_q(2)=2d for odd d≥n^θ;
- the neighbor's exact valuation equals its own first native depth w_q=v_q(2^{2d}−1), not an LTE surplus valuation;
- for a generator g of F_p^*, write b_q=ind_g(q) in Z/(p−1). Then v_ℓ(w_q b_q)≤t, with valuation read modulo the full ℓ-primary component.

In particular when ℓ=2,k odd, the source depth w_q is odd and q is nonsquare modulo p. More generally if ℓ∤k, the source has depth prime-to-ℓ and its order modulo p is divisible by the full ℓ-part of p−1. Neither p nor the binary color of n has a height bound. All n large enough work, not just density-one sets. The price versus the prime-neighbor Goldbach argument is a smaller polynomial source-bank count.

## 1. Rough complementary odd neighbors

Choose u in (n/2,3n/4] and odd, v=2n−u. Both u,v positive odd, of order n, and distinct from n. Choose fixed sieve level D=n^{1/10}, R=n^{θ} with sufficiently small absolute θ>0. Impose absence of odd prime factors <R in uv. The dimension-two sieve has for odd prime z the forbidden classes u=0,2n mod z, one class if z|n and two otherwise; squarefree residue counts multiply. For each squarefree odd e≤D the count of odd u in the interval with e|uv is (n/8)ν(e)/e+O(ν(e)+1), with ν(e)=∏_{z|e}ν(z). The dimension-two fundamental lemma (e.g. Tao–Teräväinen, JEMS 2025, Lemma 5.1, https://content.ems.press/assets/public/full-texts/serials/jems/27/4/13625437/online/10.4171-jems-1404.pdf) gives S≍nV(R) rough pairs, V(R)=∏_{3≤z<R}(1-ν(z)/z)≫(log R)^{-2}; summed remainders O(D log D)=o(nV(R)). The constants are absolute: ν(z)≤2 and the uniform dimension-two product bound follows from Mertens.

Delete pairs with gcd(u,n)>1. Small primes z<R already absent. The number of u sharing a prime z|n, z≥R is at most ∑_{z|n,z≥R}(n/z+1)≤(log n/log R)(n/R+1)=o(nV(R)). gcd(v,n)=gcd(u,n), so this single discard handles both sides.

For later multiplicity control, fix any odd d≥R with no prime factor <R. If d≤sqrt(n), count u divisible by d on the rough bank by applying the upper dimension-two fundamental lemma on the progression u=dh (and retain odd u), interval length O(n/d), with all coefficients d invertible modulo every sieve prime. The singular product is unchanged; choose e.g. level n^{1/10} and same R, total remainder O(D log D)=o((n/d)V(R)). The resulting upper count is O(nV(R)/d). If d>sqrt(n), raw count O(n/d+1) normalized by S is O(log^2 n/sqrt(n)), which is O(1/R) for θ<1/2. Thus uniformly fixed d, at most O(S/R) pairs have d|u or d|v. For v, use v as progression variable and u=2n−v, same proof.

## 2. Remove surplus terms

Every q|2^u+1 has ord_q 2=2d with d odd dividing u. d=1 gives q=3 with exact depth 1 because 3∤u by R>3. For d>1, d≥R by roughness, q=1+2jd for some integer j≥1; in particular gcd(q,d)=1. LTE gives exact valuation w_q+v_q(u). This is w_q except when q|u, which then forces qd|u≤2n. Delete ALL pairs with any such source surplus on either side. For fixed d the number of rank-2d candidates is O(d/log(2d)) from their product dividing 2^{2d}−1, each >2d, and among those with qd≤2n there are O(n/d^2) by the progression condition. Thus number of candidate pairs (d,q) is O(∑_{d≥R} min(d,n/d^2))=O(n^{2/3}) by splitting at n^{1/3}. Their reciprocal weight satisfies
  ∑_{d≥R} ∑_{q:ord_q2=2d} 1/(qd)
      ≪ ∑_{d≥R} log(2d)/d^2 ≪ log(2R)/R,
since the reciprocal sum over the distinct rank-2d q=1+2jd is O(log(2d)/d). Each qd divides u (or v) on O(n/(qd)+1) pairs; union bound over candidates gives O(n log(2R)/R+n^{2/3})=o(S). Consequently ≫S pairs remain, and every non-3 factor on either side has first native valuation w_q. This step uses the actual integers, with no restriction on W-prime height or density.

## 3. Exact owner-relative tame transfer

Since ord_p 2=2n, both neighbors are p-units (0<u,v<2n and neither equals n). Their quotient is
(2^u+1)/(2^v+1) ≡ 2^u mod p.
Taking discrete logs yields
 ∑_{q|2^u+1}v_q(2^u+1)b_q - ∑_{q|2^v+1}v_q(2^v+1)b_q ≡ u b_2 mod p−1.
The q=3 terms cancel exactly. All others have val w_q as established. They also cannot divide either central sign, because order 2d would then divide 2n, forcing d|n contrary to gcd(u,n)=gcd(v,n)=1. Nor do they divide both neighbors, for then d divides gcd(u,v)=gcd(u,2n)=1. Thus the remaining terms come from actual disjoint physical neighbors, with no cancellation in valuations.

Independently of p height, gcd(b_2,p−1)=k. If ℓ|2n then b_2 has exact ℓ-valuation t=v_ℓ(k)<v_ℓ(p−1). Since gcd(u,2n)=1 by oddness and the discard, the RHS has exact same ℓ-valuation t. Hence some summand on the left has v_ℓ(w_q b_q)≤t. For each ℓ this selects a q on each of ≫S pairs. Each q determines d=ord_q2/2 and can divide one of the neighbors on at most O(S/R) such pairs by §1. Therefore at least ≫R distinct q exist per ℓ, for an absolute implicit constant. This is simultaneous in all owner primes p and all ℓ|2n; the rough bank itself is independent of p and ℓ. If ℓ∤k then w_q,b_q both nonzero modulo ℓ, proving full ℓ-primary order. No assertion of one source satisfying all different ℓ simultaneously.

The theorem's numerical threshold n^θ can be chosen exactly R as defined. Ordinary source primes follow only if higher odd (or more generally prime-to-ℓ) depths are excluded separately. This is not a proof that the center or any neighbor is squarefree.
