# Exact transfer and nontransfer of actual +3 cofactor projections

AI-assisted partial research note, 27 December 2026; internally checked, not externally refereed. Arithmetic refinement of the [cofactor projection inventory](dyadic-plus3-cofactor-fresh-radical-inventory.md). This note identifies when a projected value is an actual shifted dyadic row or can share projected primes with true rows. It does **not** exclude a generic square owner. The first three sections are unconditional, except the separately identified ABC fresh-inventory consequences.

## 1. Exact primitive-ray transfer with valuation stripping

Write N=2^n+3, d=3 if n is even and 6 if n is odd, e=ceil(n/2), y=2^e, w=sqrt(-d). Thus y²=(d/3)2^n. Let p≥5 be any prime with p²|N and choose actual norm coordinates ρ=C+D w, Γ=u+v w with C²+dD²=p², ρΓ=y+w, gcd(C,D)=gcd(u,v)=1 as in the preceding paper. For a ray (s,t), L=sC−tD, M=dsD+tC, U=su+tv, J=t²+ds², so yL+M=p²U and M²+dL²=p²J.

For any primitive integer target (a,b) with gcd(a,b)=1, exactly one primitive ray has (L,M)=k(a,b), k a positive integer. Put j=min(2,v_p(ay+b)), using v_p(0)=infinity. Then
    k=p^(2−j),
    s=(Ca+Db)/p^j,
    t=(−dDa+Cb)/p^j,
    U=(ay+b)/p^j,
    J=p^(2−2j)(b²+da²).                 (1)

Proof. The ray matrix has determinant p², with inverse (s,t)=(CL+DM,−dDL+CM)/p². The actual equations give yD−C=−p²v, C y+dD=p²u. Also p does not divide D, since p|D and the norm force p|C. Thus Ca+Db≡D(ay+b) and −dDa+Cb≡Dy(ay+b) mod p², using y²≡−d mod p². Substitution shows an integral ray exists precisely when p^(2−j)|k. Taking the least positive such k yields primitive (s,t): a common divisor divides gcd(ka,kb)=k, so is a p-power; dividing it would contradict minimality. Every larger k is a scalar multiple and hence nonprimitive. The remaining two identities follow from the source identities. This also covers zero U (then ay+b=0).

For any genuine target exponent m≥1 take (a,b)=(2^(m−e),3) if m≥e, or (a,b)=(1,3·2^(e−m)) if m<e. These are primitive. Then ay+b=2^max(0,e−m)(2^m+3), so j is precisely the true depth of p at the target row, truncated at two. If p is ordinary and 0<|m−n|<p ord_p(2), j≤1; if also m−n is not a multiple of ord_p(2), j=0. In particular for j=0, the target is unchanged up to a power of two and J=p²(b²+da²). The construction strips an already existing contact, exactly at its existing depth; it does not create an additional square owner.

## 2. Nearby actual rows have small total overlap radical

Let R=max(1,|s|,|t|), and assume L,M are nonzero. If a prime q|U with q not dividing 2L, then y≡−M/L mod q. If q also divides 2^(n+k)+3 with n+k≥1, then
    q | 2^k M²+dL²                  for k≥0,
    q | M²+d 2^(−k)L²               for k<0.             (2)

Indeed multiplying the target by d/3 gives 2^k y²+d, and clear the power of two for k<0. The integers on the right are positive nonzero with logarithms O(log(2pR)+|k|), even if k changes parity. Therefore
    sum_{q|U, q|2^(n+k)+3 for some |k|≤K} log q
          ≪ (K+1)(log(2pR)+K)                         (3)
for integers K≥0, counting each distinct prime once; the excluded primes dividing 2L cost at most log(2|L|). All constants absolute since d=3 or 6. In the previous ABC subexponential ray regime, almost all projected distinct prime mass consequently remains outside every such nearby row whenever the right side is o(n).

## 3. Full-depth gcd transfer bound, except one explicit power profile

Assume L,M,U≠0 and first take a primitive ray. Put z=−M/L as a reduced signed rational, H=max(1,log(2pR)). Then write L=k a0,M=k b0 with gcd(a0,b0)=1, k>0 (allow signs of a0,b0). Section 1 gives k=p^(2−j), U=(a0 y+b0)/p^j, j=min(2,v_p(a0 y+b0)). For any prime q common to U and N_m=2^m+3, m≥1, we have q∤6a0b0: q∤6 since N_m is odd and prime to 3; if q|a0 or b0 alone, q cannot divide a0 y+b0 since y is a power of two. Therefore for h_q=min(v_q(U),v_q(N_m)) both congruences
    z≡2^e (mod q^h_q),       −3≡2^m (mod q^h_q)
hold with unit denominators. The same reasoning includes q=p; the factor p^j in a0 y+b0 only strengthens its congruence.

For any integer B≥1, pigeonhole approximation to m/e yields integers 1≤b≤B, a≥0 with
    |bm−ae|≤e/B,   a≤Bm/e+1.
For example take B+1 fractional parts of 0,m/e,...,Bm/e and closest pair; a may be chosen nearest bm/e, hence nonnegative. Thus the rational
    z^a (-3)^(−b) 2^(bm−ae)
is congruent to 1 modulo gcd(|U|,N_m), with unit denominator. If this rational is not 1, clearing denominators gives a nonzero integer divisible by the ENTIRE common divisor, with logarithmic absolute size at most
    O((Bm/e+1)H+B+e/B).
Here the logarithmic height of z is O(H), and the height of a product is at most the sum of heights. This yields
    log gcd(|U|,N_m) ≪ H+sqrt(e+mH).                  (4)
To optimize exactly, set S=1+mH/e. If S≤e choose B=max(1,floor(sqrt(e/S))); then B S+e/B=O(sqrt(eS)). If S>e instead use gcd(|U|,N_m)≤|U| and log|U|≪e+H, which is O(H+sqrt(e+mH)) since mH>e(e−1). Constants absorb e=1.

If the rational is exactly 1, a cannot be zero by the 3-adic valuation, and its prime support forces z=sign(z)·2^A3^h with integers A,h. The 3-adic valuation gives ah=b, so h≥1. The 2-adic valuation gives A+h m=e. If gcd(|U|,N_m)>1, choose a prime q dividing it. Substituting the two congruences mod q forces sign(z)=(-1)^h (otherwise 1≡−1 mod q, impossible since q∤6). Thus the only exceptional exact power profile with any common prime is
    z=2^(e−hm)(−3)^h,   h≥1.                           (5)
For a fixed ray, h=v_3(z) and A=v_2(z) are fixed, so there is at most one exceptional positive integral m=(e−A)/h. This is a genuine polynomial transfer: y−z=2^(e−hm)(2^(hm)−(−3)^h), whose numerator contains the factor 2^m+3 after clearing dyadic denominators. In this case for every q|N_m, q∤6a0b0, and the elementary odd-prime lifting-the-exponent formula gives the exact transfer
    v_q(U)=v_q(N_m)+v_q(h)−j·1_{q=p}.                 (6)
Indeed v_q(a0 y+b0)=v_q(y−z)=v_q((2^m)^h−(−3)^h)=v_q(2^m+3)+v_q(h), and division by p^j is exact. Thus every prime power of the target survives at its full depth away from the original owner p, potentially with extra depth from h. The larger power difference may also contain other primes. This includes the linear transfer h=1 of §1. At every m not matching (5), (4) holds.

For a nonprimitive ray with content g=gcd(s,t), divide by g. The slope z is unchanged, H can only decrease, and gcd(g U',N_m)≤g gcd(U',N_m), so (4) remains valid with log g absorbed in H. In the exception (6) has the additional term v_q(g).

This is a full valuation-sensitive common-divisor bound, not merely a bound on the largest common prime. In particular, away from at most one explicit power-factorization exponent for a ray, a projected prime q with log q larger than a sufficiently large constant times H+sqrt(e+TH) cannot divide ANY actual +3 row m≤T. If H=o(e), for individual projected primes with log q≥ηe, fixed η>0, this gives a superlinear nontransfer horizon T≈c_η e²/H (small enough constant). The prior radical inventory does not guarantee such an individual exponentially large prime in the subexponential ray regime. More generally, for m comparable to e and H=o(e), the total common divisor, at full multiplicity, has logarithm o(e) except for the explicit transfer profile. This reinforces rather than removes the barrier from projection to actual rows.

### General fixed odd signed target, including rational-power exceptions

The preceding full-depth gcd argument works with N_m replaced by |2^m+c| for every fixed odd integer c with |c|>1, with implied constants permitted to depend on c. The actual source coordinates remain those of +3; this extension concerns transfer to another target, not a new norm representation of that target. For any common q, q∤2c a0 b0 (since q|2^m+c implies q∤2c); replace −3 by −c in the rational relation. If it is nontrivial, the same bound (4) follows.

For the exact relation, put h=b/a=u/r>0 in lowest positive terms (here u,r are auxiliary exponent integers, not the earlier cofactor coordinates). The valuation at any odd prime dividing c again forces a≠0. All prime valuations of z are determined: at odd primes they equal h v_l(c), and at 2 they equal e−hm. Hence r divides every v_l(c) for l|c and also divides m. Write c=σ β^r where σ∈{±1}, β=|c|^(1/r) is an odd integer >1, m=r t and z=η·2^(e−ut)β^u with η∈{±1}. The exponent t is a positive integer. For fixed z,c, h is determined by any odd prime valuation and e−hm determines m uniquely, so there is at most one exceptional exponent for each target.

At any common q, the unit x=2^t/β modulo q satisfies
    x^r=−σ,     x^u=η.
As gcd(r,u)=1, choose integers A1,B1 with A1 r+B1 u=1; then x=(−σ)^A1 η^B1=:ε∈{±1}. Necessarily ε^r=−σ, ε^u=η. If these sign equations are inconsistent, no common q exists (all q are odd). In particular, positive c cannot have an even denominator r in any nonempty exact-transfer exception. If consistent, every common q divides the primitive limb W=2^t−ε β, which is a nonzero odd integer because β is odd. Conversely every prime q dividing W satisfies both power congruences and is prime to 2β, hence prime to a0 b0. The odd-prime lifting-the-exponent formula gives, for a primitive ray,
    v_q(2^m+c)=v_q(W)+v_q(r),
    v_q(U)=v_q(W)+v_q(u)−j·1_{q=p}                  (7)
at each q|W, because 2^m+c=(2^t)^r−(εβ)^r and a0 y+b0 is a dyadic-unit multiple of (2^t)^u−(εβ)^u, followed by division by p^j. These valuations are nonnegative by integrality. Thus away from p, the FULL common prime powers equal those of |W| (gcd(r,u)=1), and at p the exact common valuation if p|W is
    min(v_p(W)+v_p(r), v_p(W)+v_p(u)−j).
If p∤W then p is not common. This is the complete primitive-ray exact gcd profile; for nonprimitive rays first apply it after removing ray content g, then restore U=g U' by ordinary prime valuations. When |c| is not a perfect power (notably c=±3), r=1, so the primitive limb equals the target and full depth survives away from p. The same +3 ray can have exact transfer through both signs c=±3 only when the integer h is even, with common exponent m=(e−v_2(z))/h.

## 4. Aggregate nontransfer at exponential horizons (explicit ABC assumption)

In §5 of the preceding projection theorem, under the stated rational abc hypothesis, log p=o(log y), fixed δ in (0,1/2), R=floor(y^δ), the distinct fresh primes q>R from rays (1,t),1≤t≤R have total logarithmic mass ≥(1−2δ−o(1))R log y. The log radical of the product of ALL genuine fixed +3 rows up to T is at most sum_{m≤T} log(2^m+3)=O(T²). Therefore deleting every projected prime dividing any of these rows leaves the same logarithmic mass lower bound whenever T²=o(R log y), for instance T=floor(y^(δ/2−ε)) with fixed ε in (0,δ/2). This is an aggregate barrier against interpreting the exponentially large fresh inventory as actual prime divisors of any of the fixed rows through a huge horizon: almost all the inventory, in logarithmic mass, is outside those rows.

None of these claims controls the first actual ordinary p² contact for an unrestricted varying prime. No #1102 closure.
