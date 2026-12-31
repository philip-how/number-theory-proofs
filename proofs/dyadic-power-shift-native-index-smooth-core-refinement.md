# Smooth residual-index core for actual prime-row native contacts

*Extension of the preceding finite weighted Chebotarev support-entropy proof, December 31, 2026.*

Keep its B,J,C_0,C,theta,eta,epsilon and selected partial-moderate index menu, and choose any fixed 0<sigma<1. There exist constants A_*>0, a_*>0 (A_* arbitrarily large, a_* arbitrarily small as needed), and arbitrarily large fixed U with one fixed power exponent k, such that outside at most epsilon Pi_X prime rows r∈[X,2X], simultaneously across the J shifts B^(kj):

1. the prior small-prime and arbitrary linear ordinary square clearance holds;
2. EVERY actual contact p|2^r+B^(kj) at arbitrary depth having selected partial-moderate index i and tame order d in [X^eta,X^(1-eta)] or [theta X,C X] necessarily satisfies
    i is U-smooth,
    U^(a_*) < i <= U^(A_*),
    (1−sigma) loglog U < omega(i) < (1+sigma) loglog U,
    d=2 d0 with d0 entirely U-rough,
    (p−1)_{<=U}=2i.
All bounds are on the actual base order and its exact residual index, not an artificially chosen modulus. U, k and the index interval are fixed before X tends to infinity. This improves the preceding statement's unspecified finite index bank to an explicit smooth core, and in particular eliminates all selected residual indices outside the fixed band, regardless of how large they might be.

## 1. Numerical weight, rough-factor removal and smooth height

Use equation (2) of the preceding note: for every fixed i the weighted Chebotarev bin coefficient is bounded by
    C_B delta_U f(i)^2 gcd(i,2kj)/i²,
with f(i)=i/phi(i), delta_U≍1/log U. The same proof applies whenever k is a multiple of the earlier product q(q−1) with every prime factor <=U, even if k is enlarged. The numerical bound
    W_U(i)=f(i)^2/(i_{<=U} i_{>U}²)
therefore majorizes the ratio factor for all j<=J once U>=J+2.

Write a_l=l²/(l−1)^3 for l<=U, b_l=(l/(l−1))²/(l²−1) for l>U. The Euler products satisfy
    product_(l<=U)(1+a_l)<<log U,
    product_(l>U)(1+b_l)=1+O(1/U)
using Mertens and sum_(l>U)1/l²<=sum_(n>U)1/n²=O(1/U). Consequently
    delta_U sum_(i with some prime factor >U) W_U(i) <<1/U.     (1)
This holds even for unbounded i as a purely numerical sum, no effective Chebotarev needed.

On the U-smooth part define t=1/log U for U sufficiently large that t<1/4. The tilted Euler factors for exact prime-power exponents are
    a_l(t)= f(l)^2/(l^(1−t)−1).
Uniformly l<=U, l^t<=e, and
    0<=a_l(t)−a_l(0)
       = f(l)^2 l(l^t−1)/[(l−l^t)(l−1)]
       << (l^t−1)/l
       << t log l/l.
The first inequality uses l^t/l<=l^(−3/4)<=2^(−3/4). Chebyshev partial summation gives sum_(l<=U)log l/l=O(log U). Therefore the ratio product_(l<=U)(1+a_l(t))/(1+a_l(0)) is bounded absolutely, and
    delta_U sum_(U-smooth i > U^A) W_U(i)
       <= e^(−A) delta_U product_(l<=U)(1+a_l(t))
       <<e^(−A).                                         (2)
For fixed 0<a<1 the U-smooth indices i<=U^a have all prime factors <=U^a, hence
    delta_U sum_(U-smooth i <= U^a) W_U(i)
       <= delta_U product_(l<=U^a)(1+a_l)
       << a                                             (3)
for sufficiently large U (with a fixed). All implied constants here are absolute.

## 2. Two-sided support entropy

For U-smooth i, the support weight tilted by z^(omega(i)) has product_(l<=U)(1+z a_l). For any fixed z>0 this is at most exp(z loglog U+O_z(1)), since a_l=1/l+O(1/l²). If 0<z<1, the lower support tail omega(i)<=(1−sigma)loglog U has normalized numerical sum
    <<_z (log U)^(−1+z−(1−sigma)log z).
Choose z=1−sigma, giving negative exponent because x−1−x log x<0 for x>0, x≠1. For the upper support tail omega(i)>=(1+sigma)loglog U, choose z=1+sigma>1 and use the analogous indicator bound z^(omega(i)−(1+sigma)loglog U). This gives the negative exponent −1+z−(1+sigma)log z. Both normalized tails tend to zero.

Thus by choosing A_* large, a_* small, THEN U large, the sum of the numerical bad-index weights from (1)–(3) and the two entropy tails can be made arbitrarily small. The bound is uniform in k with the prescribed prime support and in the size of any finite initial index segment.

## 3. Fix large-power menu and combine the actual growing tail

Choose k as the previous product multiplied by an integer supported on primes <=U so that
    v_l(k)> A_* log U/log l   for EVERY prime l<=U.
This is a single fixed integer, chosen before taking X large. It remains divisible by every earlier q(q−1), and hence the prior ordinary/small-prime square clearance and support set S_U are unaffected. The previous numerical bounds depend only on U and the base B, not on the magnitudes of k or its exponents.

Now choose a finite I_0>=U^(A_*) so large that the effective weighted tail of the selected partial-moderate menu for all i>I_0 has arbitrarily small bin coefficient, exactly as in Section 4 of the preceding note (its constants may depend on this fixed k). For i<=I_0 sum the exact finite-index asymptotic over the bad sectors of Sections 1–2; their normalized coefficient is uniformly small independently of I_0. Thus, for X sufficiently large, every dyadic bin Z<d<=2Z in the specified rank bands has a total candidate weighted sum at most an arbitrarily small constant times Z/log Z for all selected indices failing the core conditions on i. Apply Section 5 of that note to actual prime rows and combine with the ordinary/small-prime clearance lost fraction. This proves that every surviving selected contact satisfies the asserted i core conditions.

## 4. Actual tame-order roughness, including the sign at 2

It is now a pointwise local group fact, not a sieve, that every such surviving contact has the stated d roughness.

For any prime l<=U put e=v_l(i), t_l=v_l(p−1), a_l'=v_l(kj). Since i<=U^(A_*), the choice k ensures a_l'>e. On an actual contact 2^r=−B^(kj) modulo p, both sides have the same l-primary multiplicative order. As r>U is prime, r is coprime to l, so the left l-order is exactly l^(t_l−e), valid regardless of whether d<r or d>r.

For odd l<=U the sign contributes no l-primary part. The right l-order divides l^max(t_l−a_l',0). If t_l>e then t_l−a_l'<=t_l−e−1, contradicting equality of orders. Hence t_l=e and l does not divide d.

At l=2, the right 2-order divides 2^max(1,t_2−a_2'); since p>U>2, the sign −1 has exact order two. If t_2−e>=2, then max(1,t_2−a_2')<=t_2−e−1, again a contradiction. Thus t_2−e<=1. In particular t_2<=e+1<=a_2', so B^(kj) itself has trivial 2-primary component, leaving the sign of exact order two. Equality forces t_2−e=1. This supplies d=2d0 with P^−(d0)>U and (p−1)_{<=U}=2i, as asserted. No assumption about unknown Wieferich primes is used. This holds for the macroscopic rank band as well, including d>r.

As a small further restriction, v_2(i) cannot equal 1: if it did then v_2(p−1)=2 and 2 would be a quadratic residue (its index even), whereas p≡5 mod8 contradicts quadratic reciprocity for 2. If i is odd, p≡3 mod8 because v_2(p−1)=1 and 2 has full 2-primary order. If 4|i then p≡1 mod8.

## Scope

The explicit surviving native index core has both lower and upper polynomial heights in the chosen finite parameter U, many small prime factors, no large prime factor, and true tame rank exactly twice a U-rough integer. It can be combined with the prior square-owner property-P cover: in the indicated rank bands every selected-menu shared common-W prime must have these core constraints. U stays fixed (though may be chosen arbitrarily large at the outset); the result does not bound the count of actual surviving primes in the core or exclude all square owners, or prove any fixed-shift squarefree infinitude. Low ranks, upper-intermediate ranks, and indices outside the partial-moderate menu remain.