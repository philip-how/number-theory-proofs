# Large reciprocal dissociated sets and high-girth harmonic residue bounds

30 December 2026. AI-assisted proof note. Companion to the [scalar harmonic-power conjecture proof](../source/harmonic-power-sums.tex) and the [factorial prime-power high-girth method](factorial-prime-power-high-girth.md). The recursive denominator construction yields a signed dissociated subset of the rational reciprocals much larger than the prime denominator set. Its graph applications sharpen the scalar harmonic lower bound near rational anchors in very short intervals, give logarithm-free bounds for sufficiently lifted harmonic sums, and give stronger joint-value bounds for a vector of harmonic powers. No claim is made about unrestricted fixed-shift squarefree infinitude or literature priority.

## 1. Recursively separated denominators

Fix an integer r>=2. Choose beta with 0<beta<1/(2r−2), and choose a fixed Q0 sufficiently large that for all primes q>=Q0,
   2r q^(beta(2r−2)) < q.
Define a set S of positive squarefree integers recursively: 1 is in S; also q m is in S whenever q>=Q0 is prime, m is in S, and m<q^beta. Such q is the unique largest prime of qm and does not divide m, since beta<1. Each integer in S has a unique recursive representation.

For every integer s>=1, the reciprocals {n^(−s):n in S} have no nonempty integer relation
  sum_(i=1)^k c_i n_i^(−s)=0,   n_i distinct in S, c_i nonzero integers,
  sum_i |c_i| <= 2r.                                             (1)
In particular these are genuine B_r sets even when repetitions in a sum are allowed. The same S works for every s.

Proof by induction on the maximum label n_i. The only possible relation with maximum 1 would be a single nonzero coefficient, impossible. Otherwise take the largest prime q dividing any label. Among labels divisible by q, write n_i=q m_i; q is their largest prime and m_i<q^beta, m_i in S, distinct. If all labels are in this group, multiply the relation by q^s and apply induction to the smaller labels. Otherwise multiply it by q^s and reduce in Z_q modulo q^s. The labels not divisible by q contribute zero, so A=sum_(q|n_i) c_i m_i^(−s) is congruent zero modulo q^s. Induction says A is a nonzero rational; its denominator can be taken as the product of the listed m_i^s, coprime to q. There are at most 2r−1 such terms (since at least one coefficient weight lies outside). With that denominator the numerator is a nonzero integer of absolute value at most
  2r (max m_i)^((2r−2)s) < 2r q^(beta(2r−2)s) < q^s.
The last strict inequality follows from the choice of Q0 and s>=1. This integer cannot be zero modulo q^s, contradiction.

## 2. Power savings in the logarithmic density

Let theta be any fixed number with 1/(1+beta)<theta<1. Choose 0<gamma<1 and epsilon>0 sufficiently small that theta<1−epsilon and
   I=integral_(theta)^(1−epsilon) du/[u(1−u)^gamma] >1.         (2)
Such gamma,epsilon always exist: the integral to 1 tends to infinity as gamma tends to 1 from below. Then
   |S intersect [1,X]| >>_(r,beta,theta,gamma,Q0) X/(log(2X))^gamma.  (3)

Indeed, for each prime q with X^theta<q<=X^(1−epsilon), all m in S with m<=X/q give qm in S: X/q<q^beta by theta(1+beta)>1, and q>=Q0 for large X. The sets of products for different q are disjoint since q is their largest prime. Prove (3) by strong induction on the integer X. With c>0 chosen small for the finite base cases, the induction hypothesis for floor(X/q)<X gives, uniformly in these q, since X/q>=X^epsilon,
   S(X/q) >= (1−o(1)) c (X/q)/(log(X/q))^gamma.
The prime number theorem and partial summation (on the compact exponent interval [theta,1−epsilon]) give
   sum_(X^theta<q<=X^(1−epsilon), q prime) 1/[q (log(X/q))^gamma]
        = (log X)^(-gamma)(I+o(1)).
For sufficiently large X the factor exceeds one after the preceding o(1), which closes the induction and yields (3); floors and replacement of log(2X) by log X have relative error o(1) on the indicated range.

For example r=2, take beta=9/20, theta=7/10, gamma=9/20. At epsilon=0 the integral in (2), after v=1−u, exceeds
   (3/10)^(11/20)/(11/20) + (3/10)^(31/20)/(31/20) > 1.
This uses 1/(1−v)>=1+v and (3/10)^(11/20)>1/2 (equivalently (3/10)^11>2^(-20)); the resulting lower bound is >10/11+3/31>1. A sufficiently small positive epsilon works. Thus S can have size >> X/(log X)^(9/20), with no bounded signed relation of weight four among its reciprocal powers. For all r, an explicit choice is beta=1/(2r−1), theta=1−1/(4r), gamma=1−1/(2 log(4r)): the integral to 1 exceeds (1−theta)^(1−gamma)/(1−gamma)=2 exp(−1/2) log(4r)>1.

There is also a local arithmetic progression version. Fix integers b>=1 and a coprime residue modulo b. Increase Q0>b, so membership in S ensures coprimality to b. In any interval [AX,BX] with fixed 0<A<B, uniformly in a modulo b, there are
   >>_(A,B,b,r,gamma) X/(log X)^gamma
labels n in S with n≡a modulo b. The same assertion is uniform for varying A,B in a fixed positive compact interval with B−A bounded below. To see it choose a fixed eta>0 so small that eta<beta(1−eta); for each m in S with m<=X^eta, take primes q in [AX/m,BX/m] with q≡a m^(-1) mod b. For large X all q>=Q0 and m<q^beta. The prime number theorem in fixed arithmetic progressions gives at least c_(A,B,b) X/(m log X) such q uniformly in m and the finite residue classes, since X/m>=X^(1−eta) and the interval has fixed proportional width. The products are again disjoint by unique largest prime. By partial summation (3) gives sum_(m<=X^eta,m in S) 1/m >> (log X)^(1−gamma), yielding the local count.

## 3. Additive high-girth graph lemma

For a sequence of values a_0,...,a_H in an abelian group A, form a bipartite graph with two copies of its K-element value set. For selected transition indices i, put an edge from a_(i−1) on the left to a_i on the right, labelled by its difference a_i−a_(i−1). When selected differences are distinct the graph is simple. A simple cycle of length 2j gives equality of the sums of alternating edge labels by cancelling its adjacent endpoints. Thus absence of such nontrivial equality for j<=r gives girth >2r. By the [irregular Moore bound](https://web.math.princeton.edu/~nalon/PDFS/ahl1.pdf), as explained in the factorial girth note, if J edges are selected,
   K >= (J/2)^(r/(r+1))
for J>=2, and for each fixed r and J→infinity one may replace J/2 by (1−o(1))J. This is because for average degree D=J/K>=2, K>=sum_(j=0)^r(D−1)^j; for smaller D the bound follows directly.

## 4. Scalar harmonic sums near a rational anchor

For prime p and s>=1 define H_s(n)=sum_(i=1)^n i^(−s) in F_p for 0<=n<p. Fix coprime integers a,b with b>=1, fixed C>0, and an index block 0<=M<M+H<p, H→infinity, with |bM−a p|<=CH. If 
   p > 2r ((C+b)H) ^ ((2r−1)s),                                (4)
then 
   |{H_s(n): M<=n<=M+H}| >> (H/(log H)^gamma)^(r/(r+1)),         (5)
with the same gamma as §2. Constants may depend on the fixed parameters. In particular at r=2, (5) is >> H^(2/3)/(log H)^(3/10), improving the uniform exponent 6/11 on this very-short near-anchor domain.

For each transition t=M+1,...,M+H, the modular increment is t^(−s)=b^s (bt−ap)^(−s) in F_p. For p large relative to fixed b, bt−ap is nonzero for 0<t<p and has absolute value <=(C+b)H. Its possible absolute offsets on either side of zero form an arithmetic progression of step b, with unit residue ±(−ap) mod b. At least one sign contains a proportional subinterval of length >>_b H with offsets between fixed positive multiples of H; choose it to have fixed sign and length bounded below uniformly. By §2 we can select >> H/(log H)^gamma transitions whose absolute offset lies in S. A common sign contributes the same overall multiplier to all increments. The selected rational reciprocal powers are distinct, and by (1), no nonempty signed relation of total coefficient weight <=2r exists. Clearing denominators in such a relation would produce a nonzero integer of absolute value <=2r ((C+b)H)^((2r−1)s), so (4) excludes the relation modulo p too; denominators are coprime to p. In particular the selected increments are distinct mod p and no graph cycle of length <=2r is possible. Apply §3. The argument also includes a=0,b=1 for blocks at distance O(H) from the origin.

The same near-origin result for harmonic sums reduced modulo p^d (p>M+H) has condition p^d>2r ((C+1)H)^((2r−1)s) for M<=CH, by choosing S labels directly among physical denominators; this version does not replace physical t by bt−ap modulo higher powers.

## 5. Physical short intervals at sufficiently high lift

For 0<alpha<1 fixed, suppose M→infinity, H→infinity with H<=M^alpha, and M+H<p. For harmonic sums defined using inverses modulo p^d, if d >= (2r−1)s, then
   |{H_s(n) mod p^d : M<=n<=M+H}|
          >= [(1−alpha−o(1))H]^(r/(r+1))                      (6)
for fixed r,s, and with the uniform Moore constant in §3 whenever its hypotheses apply. Thus e.g. for s=1,r=2 the modulus p^3 suffices for a logarithm-free local exponent 2/3.

Choose the physical transitions possessing a prime factor greater than H. Such a factor is private to that transition, and the count of these transitions is at least (1−alpha−o(1))H by §2 of [factorial prime-power high-girth](factorial-prime-power-high-girth.md) (logarithmic mass of small prime factors). A signed rational sum on distinct selected labels is nonzero because a prime private to one term gives a uniquely negative valuation, all other terms being integral at that prime. On a potential cycle of 2j<=2r edges the two sides have j terms; on [M+1,M+H] their rational difference in absolute value is at most j s H M^(−s−1) by the mean value theorem. Clearing all 2j denominators leaves a nonzero integer of absolute value at most
   j s H M^(−s−1) (M+H)^(2js)
   <<_(r,s) H (M+H)^((2j−1)s−1)
   = o((M+H)^((2j−1)s)) < p^d
for large M, since H/M→0 and d>=(2r−1)s. So no modular relation is possible. Individual increments are distinct mod p^d as well: the numerator of their difference is nonzero and satisfies the same estimate for j=1 (alternatively t^s−u^s has absolute value <p^s). Apply §3. This is local distinct-value counting, not a bound on a prescribed residue across primes.

## 6. Joint power vectors and actual normalized factorial block signatures

A different all-interval, no-lift statement holds for joint vectors. For fixed s>=1 and 1<=r<p, any block of H+1 consecutive indices in [0,p−1] has at least
   (H/[2 gcd(s,p−1)])^(r/(r+1))
distinct values of (H_s(n),H_(2s)(n),...,H_(rs)(n)), with the same asymptotic Moore improvement for fixed r and H→infinity. Indeed select one transition for each distinct x=t^(−s) (at least H/gcd(s,p−1)); its vector difference is (x,x^2,...,x^r). A cycle of length 2j<=2r would give equal first j power sums of the two disjoint j-element sets of x. Since p>r, Newton identities recover their elementary symmetric functions and hence their multisets, contrary to distinct edge labels. Apply §3.

For s=1, these vectors can be observed as joint signatures of actual normalized factorial blocks. For distinct fixed integers m_1,...,m_r nonzero modulo p, set
   R_m(n)=prod_(t=1)^n (1+mp/t) mod p^(r+1).
These are exactly ratios of the unit block factorial (mp+n)!/(mp)! to n! for m>=0. The truncated p-adic logarithm (valid modulo p^(r+1) for p>r+1) is
   log R_m(n) = sum_(k=1)^r (-1)^(k+1) m^k p^k H_k(n)/k mod p^(r+1).
The matrix (m_i^k) is invertible modulo p by Vandermonde and the nonzero m_i, hence invertible modulo p^(r+1). The joint R-values recover every H_k(n) mod p by solving for p^k H_k(n) mod p^(r+1) and dividing by p^k. Thus their joint value count is at least the r/(r+1) bound for the unscaled harmonic moment vector.

There is also a direct lower bound for the r-column actual normalized factorial tuple F_m(n)=prod_(t=1)^n(mp+t) mod p^r, with m_1,...,m_r distinct modulo p (zero allowed); its edges in the multiplicative abelian group have vector ratio (m_i p+t)_i. Distinct t<p give distinct edges already modulo p. A cycle of length 2j<=2r would give equality of the products of j such ratios in each column. The difference polynomial 
   Q(Z)=prod_(t in odd edges)(Z+t)−prod_(t in even edges)(Z+t)
has degree<=j−1. It vanishes modulo p^r at each Z=m_i p. Taking the first j distinct m_i and applying the invertible Vandermonde in m to Q(pm), all its coefficients p^k [Z^k]Q vanish modulo p^r. Since k<=j−1<=r−1, the corresponding original coefficients vanish modulo p. So Q is identically zero over F_p, impossible by the two disjoint sets of distinct t. Hence the tuple again takes at least (H/2)^(r/(r+1)) values, without the log loss of a single factorial column. These joint signatures do not single out block zero or bound a fixed target owner.

## 7. Stronger domination threshold and exact counting exponent of the recursively separated set

The sufficient condition on beta in §1 can be improved by an asymmetric split at the largest prime. For any r>=2, it suffices to require
   (r−1) beta(1+beta)<1.                                      (7)
In particular for r=2 one may take every beta<(sqrt(5)−1)/2, rather than beta<1/2. Choose Q0 still larger, in terms of r,beta, so that for all q>=Q0 both
   2r q^(beta(r−1)) < q,
   2r q^((r−1)beta(1+beta)) < q.
These conditions follow from (7); they apply uniformly after raising the corresponding powers to s>=1.

Keep the same recursively defined S. To prove (1), induct on maximum label, choose largest prime q, and separate the q-containing labels from the others. As above every label in the first group is q m_i with m_i∈S, m_i<q^beta, so its cofactor sum A is nonzero by induction. If all labels contain q, induction rules out the relation. Otherwise let l be the sum of absolute coefficient weights outside this group.

If l>=r, the first group has total weight <=r. After multiplying by q^s and reducing modulo q^s, its cofactor numerator is nonzero and bounded by 2r q^(beta(r−1)s)<q^s, just as before. If instead 1<=l<=r−1, denote the outside rational sum by B. It is nonzero since the proposed relation would give B=−q^(−s)A.

Let q' be the largest prime of any outside label if such a prime exists. Suppose q'>q^beta. It is less than q and cannot divide any q-group label, since their other factors are smaller than q^beta. Isolate the outside labels divisible by q'. Each is q' times a smaller S-label less than q'^beta, hence the associated cofactor sum is nonzero by induction. There are at most l<=r−1 distinct terms, so its numerator over the product of their denominators has absolute value <=2r q'^(beta(r−2)s)<q'^s. Multiplying B by q'^s and reducing modulo q'^s therefore gives a nonzero residue: the other outside labels contribute zero. Hence B is not q'-integral. This contradicts B=−q^(−s)A because the latter only has denominator primes q or smaller than q^beta. We conclude that every outside label has largest prime <=q^beta (or is 1). By the recursive property every such label is at most q^(beta(1+beta)). The nonzero B, with denominator taken as the product of its at most l denominators to power s, satisfies
   |B| >= q^(−l beta(1+beta)s) > (2r) q^(−s).
But the absolute value of the first group of the original sum is at most 2r q^(−s), since every label there is at least q. Contradiction. This proves the improved signed dissociation for all s and all weights <=2r.

The count of this particular recursively separated family has an exact logarithmic exponent. Fix any beta satisfying (7), put theta0=1/(1+beta), and define gamma0∈(0,1) as the unique solution
   integral_(theta0)^1 du/[u(1−u)^gamma0] =1.                  (8)
Indeed the integral is continuous strictly increasing in gamma, equals log(1+beta)<1 at gamma=0, and tends to infinity as gamma tends to 1 from below. Then
   |S∩[1,X]| = X/(log X)^(gamma0+o(1)).                       (9)
The lower side for every gamma>gamma0 follows from §2 by choosing theta>theta0 close enough and epsilon>0 small enough to retain (2). For the upper side let 0<gamma<gamma0 and prove F(X)=|S∩[1,X]|<=C X/(log(2X))^gamma by strong induction with C large for finitely many base cases. From unique largest-prime decomposition,
   F(X)<=1+sum_(Q0<=q<=X, q prime) F(min(X/q,q^beta)).
For q<=X^theta0, the induction bound and the prime number theorem (or a dyadic sum with Chebyshev) give contribution
   O(C X/(log X)^(1+gamma)),
since theta0(1+beta)=1. For larger q use F(X/q)<=C (X/q)/(log(2X/q))^gamma. Partial summation and the prime number theorem on each compact range theta0<=log q/log X<=1−epsilon give the integral in (8) truncated at 1−epsilon. For the upper strip q>X^(1−epsilon) subdivide by j<=log(X/q)<j+1 (0<=j<=epsilon log X). Chebyshev bounds the reciprocal prime mass of each such band by O(1/((1−epsilon)log X)); the summand multiplier is O((1+j)^(-gamma)). Hence this strip's sum is O(epsilon^(1−gamma)(log X)^(-gamma)+1/log X) for fixed 0<epsilon<1/2. Let epsilon tend to zero after X to obtain
   sum_(X^theta0<q<=X) 1/[q(log(2X/q))^gamma]
      =(log X)^(-gamma) [integral_(theta0)^1 du/[u(1−u)^gamma]+o(1)].
The coefficient is strictly less than 1, so the induction closes for large X, including the initial 1 and the small-q contribution. This proves (9). The same exponent holds for S in every proportional positive interval and every fixed unit residue class if Q0 exceeds the modulus: use the local lower bound from §2 and the prefix upper bound just proved. Equation (9) describes this construction only, not an upper bound for arbitrary reciprocal dissociated sets.

For an explicit stronger r=2 bound take beta=3/5, theta=313/500, gamma=3/8. Then theta>1/(1+beta)=5/8. In (2) the integral to 1, by v=1−u, is greater than
   (187/500)^(5/8) [8/5+(187/500)(8/13)+(187/500)^2(8/21)] >1.
For instance (187/500)^(5/8)>27/50 by integer cross multiplication; the displayed bracket times 27/50 already exceeds one. Hence (5) improves to
   |{H_s(n): M<=n<=M+H}| >> H^(2/3)/(log H)^(1/4)
under (4) with r=2. More generally use gamma arbitrarily close above gamma0 of (8) with any beta satisfying (7).

## 8. Better exponent for comparable denominators (the actual graph applications)

For local harmonic graphs it is enough to rule out signed relations among denominators in a single proportional interval, rather than across the entire S. This allows the still stronger threshold beta=1/(r−1). Fix R>1, choose D>max(2r,R), and Q0>max(D,R) so large that the defining inequalities below exclude any finite small exceptions. Define S_R recursively by 1 in S_R and
   q m in S_R when q>=Q0 is prime, m in S_R, m<q^beta/D,
   beta=1/(r−1).
Again each q is the unique largest prime. Then for every s>=1 there is no nonempty signed relation of total coefficient weight <=2r among distinct n_i in S_R with max(n_i)/min(n_i)<=R.

Proof by induction on maximum label; any subgroup of labels obtained by dividing through one common prime preserves the ratio bound. Separate at the largest prime q as in §7. The q-group cofactor sum A is nonzero by induction. Let l be the weight outside that group. If l=0, induction directly contradicts the relation. If l>=r, the q-group has at most r terms, all m_i<q^beta/D, and its nonzero numerator has absolute value at most
   2r (q^beta/D)^((r−1)s) = 2r q^s/D^((r−1)s)<q^s.
This contradicts the required congruence modulo q^s.

For 1<=l<=r−1, put M1=max m_i in the q-group, and let q' be the largest prime of the outside labels, if any of them exceeds 1. If q'>M1, it is prime to every q-group denominator. The q'-group within the outside sum, after dividing its labels by q', consists of smaller labels in S_R with ratio <=R; its cofactor sum is nonzero by induction. Its numerator in the product denominator is at most 2r (q'^beta/D)^((r−2)s)<q'^s (for r=2 this is simply bounded by 2r<q'). As before the outside sum is nonintegral at q', contradicting the relation. Consequently every outside label greater than 1 has largest prime <=M1, and hence is <=M1^(1+beta)/D by its defining inequality. The largest q-group label is q M1. But
   [M1^(1+beta)/D]/(q M1)
       <= q^(beta²−1)/D^(1+beta) < 1/R,
since beta<=1 and D>R. Any outside label greater than 1 now violates the proportional ratio requirement. An outside label equal to 1 likewise violates it since q>=Q0>R. This proves the assertion. Both nonzero smaller cofactor sums used in the induction are over subsets of labels all divided by the same prime, so the local ratio restriction is preserved.

Counting S_R is unchanged at the logarithmic exponent level by the fixed D in the recursive inequality. The lower induction of §2 with any theta>theta0=1/(1+beta) still gives all m<=X/q<q^beta/D for q>=X^theta and large X. For the upper induction in §7 it is harmless to replace the cofactor upper limit q^beta/D by q^beta. Thus
   |S_R∩[1,X]|=X/(log X)^(gamma_r+o(1)),
   integral_((r−1)/r)^1 du/[u(1−u)^gamma_r]=1.
This defines a unique gamma_r between 0 and 1 (at zero the integral is log(r/(r−1))<1). The local arithmetic progression lower bound of §2 holds with any gamma>gamma_r, by the same fixed-tolerance PNT argument and partial summation; the additional fixed D is absorbed by the strict eta inequality there. Prefix upper bounds give the matching exponent in any proportional positive interval and fixed unit residue class after choosing Q0 greater than the modulus.

For r=2 a fully explicit choice is gamma=1/4 and theta=51/100: the integral to 1 exceeds
   (49/100)^(3/4) sum_(k=0)^3 (49/100)^k/(3/4+k) >1
because (49/100)^(3/4)>29/50 and multiplying the displayed finite sum by 29/50 already gives >1. A sufficiently small positive epsilon still makes the truncated integral >1.

In the graph use of §4 the offsets can be selected in a positive proportional interval of ratio bounded by a fixed R (with one fixed common sign), so the newly stronger local dissociation applies directly. Therefore the explicit r=2 bound improves to
   |{H_s(n): M<=n<=M+H}| >> H^(2/3)/(log H)^(1/6)
under (4). More generally, for fixed r the bound is H^(r/(r+1))/(log H)^(gamma_r r/(r+1)+o(1)), where gamma_r is defined above. The near-origin prime-power version also selects physical denominators in a proportional subinterval, hence has the same improvement. Nothing in this section asserts global dissociation of S_R for arbitrary ratios.
