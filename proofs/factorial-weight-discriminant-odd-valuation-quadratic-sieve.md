# Every-row superpolynomial discriminant-kernel repulsion from exact factorial norm identities

2 January 2027, 10:00 pass. This strengthens the prior weighted discriminant gcd repulsion and same-side kernel diversity. The improvement uses the exact norm identity to bypass loss from gcd with n!: every odd-valuation factorial prime must be split or ramified in the discriminant squareclass field. An elementary test-product counting argument turns the named lossless quadratic large sieve and weighted prime-valuation asymptotic into a strong rowwise inventory. No source-row pruning and no bound on the actual owner height. The result excludes a large class of weighted discriminant profiles, not arbitrary isolated owners.

## 1. Exact local norm obstruction

Fix c nonzero, C=|c|, sigma=sgn(c), F=n!/C for large n. For any literal actual factorization F+sigma=K²uv, K>n, set A=Kv, B=Ku. All K,u,v positive rough integers, AB=F+sigma. For an integer b>=1 put

  Delta_b=(Ab−B)²+4 sigma b=(Ab+B)²−4bF.

If Delta_b=d y²>0, where d is a positive squarefree integer and y positive, completing the square gives the exact identity

  (A²b−AB+2sigma)² − d(Ay)² = −4sigma F.             (1)

For any odd prime q with v_q(F) odd, necessarily (d/q) is 0 or +1. Indeed if (d/q)=−1, every nonzero integer norm x²−d z² has even q-valuation: on factoring out q^min(v_q x,v_q z), the residual norm is a q-unit. This contradicts (1). The condition does not require q coprime to Delta_b or gcd(Delta_b,F) small: d divisible by q is allowed. It applies to every weight, every actual factorization, and every n with C|n!, independently of coefficient heights.

## 2. Rowwise inventory of small compatible kernels

Write L=log n, D=exp(delta L²/log L) for fixed delta>0. Let S_n be the set of odd primes q with v_q(F) odd. Fix real numbers 0<a<b<1. For large n the band n^a<q<=n^b avoids the fixed C. By Ma Yicen, *Weighted equidistribution of factorial prime valuations in fixed power bands*, arXiv:2609.37460v1, Theorem 1.1 (named research-preprint input, not independently reproduced here),

  sum_{q in S_n, n^a<q<=n^b} v_q(n!) log q
     = ((b−a)/2+o(1)) log(n!).

Hence

  sum_{q in S_n, n^a<q<=n^b} (log q)/q
     = ((b−a)/2+o(1)) L.                             (2)

For this conversion, Legendre gives v_q(n!)=n/q+O(n/q²+1/a). Summing the weighted errors in the band gives O(n^{1−a} log n+n^b log n)=o(nL); then divide by n and use Stirling. The primary source was directly checked (https://arxiv.org/html/2609.37460v1, lines 42–52; fixed a,b,h and convergence along all positive n). The proof is stated there as a preprint needing specialist review; our result should carry the same qualification about this input.

We claim the number of positive squarefree d<=D with (d/q)>=0 for every q in S_n is at most

  n^{delta/a+o(1)}.                                  (3)

Use the lossless quadratic large sieve of Jiang–Lau–Tang, *The quadratic large sieve on dyadic intervals*, arXiv:2612.48721v1, Theorem 1.1 / Corollary 1.3 (named research-preprint input, not independently reproduced). In particular for coefficients supported on positive odd squarefree integers <=T the sum over positive squarefree d<=D of |sum_m a_m (d/m)|² is

  << (D+T) (1+log D)(1+log T) sum_m |a_m|².           (4)

This weaker logarithmic version follows immediately by splitting both variables into dyadic intervals, applying Cauchy–Schwarz in the test variable and the dyadic Theorem 1.1 with constant 25, then summing the first variable. Primary source checked directly: https://arxiv.org/html/2612.48721v1, lines 75–81; even squarefree d are permitted and the test denominators are odd squarefree.

The following combinatorial support construction avoids the factor-two exponent loss of using just the bin (n/2,n]. Divide the band in (2) into full intervals [exp(j),exp(j+1)) with integer j. The omitted end intervals contribute O(1) to (2), by Mertens or the PNT. Each entire interval has total prime weight sum log q/q=O(1), absolute uniformly as j tends to infinity. Thus there are at least c_1 L full intervals whose eligible mass is at least c_2>0, with constants depending only on a,b. In a good interval indexed by j there are at least c_3 exp(j)/L eligible primes, since each eligible prime weight is at most b L exp(−j).

Set k=ceil(log D/(aL))+1. Then k=(delta/a+o(1)) L/log L, and k² L=o(n^a). Consider all ordered k-tuples of good interval indices, with repetitions permitted. Their sum J ranges over at most O(k L) integers, so some J is attained by at least (c_1 L)^k/O(k L) ordered tuples. Given any such tuple j_1,...,j_k, choose a distinct eligible prime in each corresponding interval. At every choice at most k earlier primes are forbidden, hence there are at least (c_3/(2L)) exp(j_i) choices for all sufficiently large n. The number of ordered distinct-prime tuples is therefore at least exp(J−O(k))/O(kL).

Let U be the set of resulting products, and T=exp(J+k). Every product is odd squarefree and lies in [exp(J),T), and T>=exp(J)>=exp(k a L)>D, because only full intervals are used and all their lower endpoints are >=n^a. Each product arises at most k! times, and so

  |U| >= exp(J−O(k))/(k! O(kL)),
  log(T/|U|) <= k log k+O(k+log(k L))
               = (delta/a+o(1)) L.                  (5)

Also log T=O(L²/log L), so the logarithmic factors in (4) are n^{o(1)}.

For any candidate d, the number of distinct eligible primes dividing d is <=log D/(aL)=O(k). We need a uniform estimate for the proportion of U products meeting these primes. It is important not to deduce that directly from the coarse lower bound in (5). Instead, group the tuples by MULTISETS of interval indices of sum J. For each such multiset with multiplicities e_j, the product count is exactly the product over j of binom(m_j,e_j), where m_j is the eligible prime count in that bin, and disjoint bin multisets give disjoint product families. The fraction in that family meeting the prime factors of d is at most sum_j e_j t_j/m_j by the union bound, where t_j is the number of d-prime factors in bin j. Since sum e_j=k, sum t_j=O(k), and min_j m_j>=c n^a/L, this is O(k² L/n^a)=o(1), uniformly. The same holds after taking the union of all multisets. Thus for a candidate d every term in the Jacobi sum over U equals +1 unless it is 0, and the sum is at least (1−o(1))|U|. Apply (4) to a_m=1_U(m) and use T>=D and (5) to get (3).

In particular, for any fixed eta>0 the candidate inventory is <=n^{delta+eta} for large n, by choosing a<1 sufficiently close to 1, b strictly between a and 1. The band endpoints are then fixed constants, not moving ones. This is a per-row inventory, not a uniform inventory across many n; it is enough for the next theorem.

## 3. Actual large discriminants for almost every small weight, on EVERY row

Fix theta in (0,1) and H=floor(n^{1−theta}). Let delta be any fixed number in (0,1−theta). Choose the fixed 0<a<b<1 sufficiently close to 1 so delta/a<1−theta. Then for every sufficiently large n and every literal actual K>n factorization as in §1,

  #{1<=b<=H : Delta_b<=0 or sf(Delta_b)<=D}
      <= n^{delta/a+o(1)} + O(log n),                (6)

where an extra factor O(log n) is absorbed into n^{o(1)}. In particular this is o(H). At least H/4−o(H) of the weights have PAIRWISE DISTINCT squarefree kernels exceeding D.

Proof. For any nonzero gap u−bv, K>n gives K|u−bv|>4b for large n; hence Delta_b positive nonsquare. At most one zero gap is discarded, along with the at most O(log n) weights whose squarefree kernel is <=n^kappa, where kappa is any fixed number strictly between 2 and 4sqrt(e). The last estimate is the previously independently checked multiweight gcd theorem and its normalized signed version, recorded in [neutral-divisor discriminant note, §4](factorial-neutral-divisors-exact-square-weights.md) (which gives <=n^{4sqrt(e)−epsilon} for epsilon>0 fixed). Its ingredients are the prior Burgess gcd dichotomy and the q-adic root count of Delta_b, with fixed C harmless.

Partition the remaining b into O(log H) classes on which the gaps have the same sign and comparable nonzero absolute size by factor at most 4. Explicitly write r=u/v. If r is more than H away from the interval [1,H], then all |r−b| are comparable by factor2 and one sign suffices. Otherwise, ignore at most two indices with |r−b|<1, and dyadically group |r−b| in [1,2H+1], with each sign separate. Multiplying by K v preserves comparability.

For two distinct b,b' in a class, suppose Delta_b=d y² and Delta_b'=d y'² with d>n^kappa. Put g_b=K(u−bv). From Delta_b=g_b²+4sigma b,

  |y |g_b'|−y' |g_b|| <= (4/sqrt d)(b |g_b'|/|g_b| + b' |g_b|/|g_b'|)
                          <=32 H/sqrt d<1.

The left side is an integer, hence zero. Squaring and substituting Delta gives b g_b'²=b' g_b² and consequently u²=bb'v², impossible since b,b' are strictly on the same side of r. Thus all kernels in each class are distinct. Equation (1) says every kernel <=D is among the candidates counted in (3). Summing over classes and adding the discarded weights proves (6).

Finally, a comparable same-side class of size H/4−O(1) can be taken directly: b in [1,H/4] if r>=H/2; b in [3H/4,H] otherwise. These gaps are uniformly comparable by factor4. Restrict to that class and delete the o(H) exceptional weights by (6). The remaining kernels are all different and exceed D, as claimed.

## 4. More elementary large-sieve versions and scope

If the Dec30 lossless quadratic large sieve is not used, replace (4) by the ordinary primitive Dirichlet-character large sieve with conductor <=4D, weight >=1, cost O(D²+T). Distinct squarefree d induce distinct primitive quadratic characters (d=1 uses the conductor1 principal character). Our Jacobi symbols at odd squarefree m coincide with their induced primitive values. In the construction choose k=ceil(2log D/(a L))+1 so T>=D². This doubles the exponent in (3) to 2delta/a, yielding (6) for delta<(1−theta)/2 with Ma only as named input.

Alternatively, dispense with Ma entirely and use the exact-once prime bin (n/2,n], all of whose primes have v_q(F)=1 for large n. Choose k=ceil(log D/log(n/2))+1 for lossless LS or k=ceil(2log D/log(n/2))+1 for ordinary LS. All distinct k-fold products of these primes give T=n^k, and PNT gives support size binom(P,k), P asymptotic n/(2log n); log(T/|U|)<= 2 k log log n+O(k) giving candidate exponent 2delta+o(1) or 4delta+o(1), respectively. The same uniform zero-removal is O(k²/P). Thus with only ordinary LS + PNT and the existing pointwise Burgess multiweight step, the theorem holds for delta<(1−theta)/4. This classical version is independent of both new preprints.

The norm obstruction removes the need to bound gcd(Delta_b,F) in the superpolynomial inventory step, unlike the earlier small-kernel pointwise theorem. The old gcd/Burgess step is used only to dispose of the polynomial-kernel weights and enable exact distinctness. The inventory itself concerns arbitrary positive squarefree d compatible with the prime valuation parity of one factorial. No generic owner exclusion is achieved: there is no argument forcing even one weight in this range to have small kernel. The previous exact-square neutral divisor bijection shows why exact neutral blocks do not supply such a weight off resonance. No priority claim.

## 5. Binary primitive weight sector: twice the kernel threshold, with quadratic diversity

There is a stronger two-dimensional version, using the same inventory, whose threshold approaches every fixed delta<2 rather than delta<1. Define

  Delta(a,b) = (Ab−Ba)²+4sigma ab=(Ab+Ba)²−4abF,

for positive integer weights a,b. If this is d y²>0 with d squarefree, the exact norm identity becomes

  (A²b−ABa+2sigma a)²−d(Ay)²=−4sigma a² F.            (7)

Multiplication by a² does not change any odd valuation, so the local inert obstruction and the entire rowwise candidate inventory of §2 apply to EVERY such pair, without removing primes dividing a.

Fix theta in (0,1), H=floor(n^{1−theta}), and consider a rectangular sector of primitive pairs (gcd(a,b)=1), with one of

  3H/4<=a<=H, H/4<=b<=H/2     if u>=v;
  H/4<=a<=H/2, 3H/4<=b<=H     if u<v.

The sector contains (6/pi²)(H²/16)+O(H log(2H)) primitive pairs, by elementary Mobius inversion (integer endpoint errors absorbed). Their gap |au−bv| is between H max(u,v)/4 and 2H max(u,v), with the same sign throughout. Therefore g=K(au−bv) has |g|>>K H, and K>n, H=o(n) ensure |g|>4H²+1 for sufficiently large n. Every Delta(a,b)=g²+4sigma ab is positive nonsquare, since it lies strictly between adjacent squares on the appropriate side of g².

The old Burgess discriminant/gcd dichotomy is applied with any fixed kappa in (4,4sqrt(e)). Its normalized signed form says that a positive nonsquare Delta with V²−Delta divisible by F has sf(Delta)>n^kappa unless log gcd(Delta,F)>eta n, eta>0 depending only on C,kappa. The identity here has V=Ab+Ba. For each fixed a, the aggregate gcd bound admits a direct proof, independent of arbitrary coefficient and factorization heights. For each q<=n, write f_q=v_q(F). For j<=f_q, Delta(a,b)≡(Ab+Ba)² mod q^j. Since q∤A, the number of integers 1<=b<=H with q^j|Delta(a,b) is at most H/q^ceil(j/2)+1. Summing gives

  sum_{b<=H} log gcd(Delta(a,b),F)
    <= sum_{q<=n} (2H/(q−1)+f_q) log q
    = O((H+n)log n).

Thus there are O(log n) exceptional b for each a, and O(H log n)=o(H²) exceptional pairs in the sector. This argument includes q=2 and does not require a to be coprime to q.

For any two remaining distinct primitive pairs (a,b),(a',b'), suppose their squarefree kernels agree at d>n^kappa, with positive roots y,y'. Both absolute gaps are comparable by factor8, so as before

  |y |g'|−y' |g|| <= (4/sqrt d)(ab |g'|/|g| + a'b' |g|/|g'|)
                        << H²/sqrt d <1,

because kappa>4 and H<n. Integrality forces equality. Substitution gives ab g'²=a'b' g². Dividing by K² a² a'² and writing r=b/a, r'=b'/a' gives

  r(u−v r')² = r'(u−v r)²,
  (r−r')(u²−v² r r')=0.

Both slopes are strictly on the same side of u/v by the sector construction, so the second factor is nonzero. Thus r=r', and primitiveness forces (a,b)=(a',b'), a contradiction. This proves distinctness for EVERY retained pair in this single sector, not just on a chain with fixed a.

Now take any fixed delta<2(1−theta) and choose fixed a0,b0 with 0<a0<b0<1 sufficiently close to1 so delta/a0<2(1−theta). (The subscripts distinguish these prime-band parameters from weight variables.) The rowwise inventory (3) says at most n^{delta/a0+o(1)} of the distinct kernels can be <=D. Consequently at least

  (6/pi²)(H²/16) − O(H log n) − n^{delta/a0+o(1)}

primitive weight pairs in the explicit rectangular sector have PAIRWISE DISTINCT kernels greater than exp(delta L²/log L), on EVERY sufficiently large n and for EVERY actual factorization at arbitrary heights. In particular this is a positive constant times H², asymptotically the entire primitive sector. Taking smaller fixed theta permits any fixed delta<2. With Ma but ordinary LS only, replace delta/a0 by 2delta/a0 and allow delta<1−theta. The completely classical version using just the exact-once prime bin, ordinary LS, PNT and prior Burgess allows delta<(1−theta)/2, by replacing the inventory exponent by 4delta+o(1).

This improves the one-weight theorem both in the achievable kernel threshold and the number of different actual squareclasses. It remains a repulsion result; in particular the square-weight conic parametrization supplies squares in a narrow resonant regime excluded by the chosen sector, not a contradiction. No generic isolated owner exclusion.

## 6. Arbitrarily large fixed exponents by controlling multiplicity, not just uniqueness

The restriction on weight height and kernel exponent in §5 can be removed completely in a useful stronger form. Take H=floor(n^gamma) for ANY fixed gamma>0, with the same two rectangular primitive sectors dependent on whether u>=v. Their cardinality and comparability are unchanged. In fact g=K(au−bv) has absolute size comparable to H max(A,B); since max(A,B)>=sqrt(AB)=sqrt(F+sigma), this is much larger than H² for all fixed gamma, even if H>n. Hence all Delta(a,b) in the sector are positive nonsquares as before. The aggregate gcd estimate per a is unchanged, O((H+n)log n), and the number of pairs with sf(Delta)<=n^kappa is now O(H(H+n)log n/n)=o(H²) for any fixed gamma>0. It suffices to fix ANY kappa strictly between 0 and 4sqrt(e), using prior Burgess/gcd.

For larger kernels we use a spacing bound instead of requiring the determinant to vanish. For any fixed candidate d>n^kappa, each pair (a,b) in the sector with Delta(a,b)=d y² yields a positive rational number

  y/s,  where s=|au−bv|, M=max(u,v).

Here H M/4<=s<=2H M. The exact square equation and the bound for the difference of two square roots give

  | y/s − K/sqrt d | <= 4ab/(K s² sqrt d)
                        << 1/(K M² sqrt d).            (8)

Any TWO distinct primitive pairs in the sector lead to different rational values y/s: equality would imply ab s'²=a'b' s², and the positive slope argument of §5 forces the pairs equal. The reduced denominator of each y/s is at most 2HM, so two distinct rational values differ by at least 1/(4H²M²). Packing those rationals in the interval in (8) gives the uniform multiplicity bound

  #{primitive pairs in sector with sf(Delta)=d}
      << 1+H²/(K sqrt d).                              (9)

This is stronger than just the earlier determinant integrality: the determinant y g'−y' g is in fact divisible by the literal square owner K.

We also need a very small total reciprocal-height loss in the candidate inventory. For any FIXED R>0, the number of compatible d<=n^R is n^{o(1)} even without Ma or JLT: use the ordinary large sieve with a fixed integer k>2R+2 and the exact-once prime bin (n/2,n]. The test products are the distinct k-fold prime products, support size >>_k n^k/(log n)^k, and T=n^k>=16n^{2R}. Uniformly each candidate d has at most O_R(1) prime divisors in this bin, so the fraction of zero Jacobi values is o(1). The primitive conductor bound 4n^R then gives a candidate count O_R((log n)^k).

For D=exp(delta L²/log L), the primary inventory (3) has size <=n^{delta/a0+o(1)} for any fixed admissible band a0,b0. Choose fixed R>2delta/a0+kappa. Splitting the sum at n^R gives

  sum_{candidate d, n^kappa<d<=D} d^(−1/2)
    <= n^{−kappa/2+o(1)} + n^{delta/a0−R/2+o(1)}
     = n^{−kappa/2+o(1)}.                            (10)

In the classical variants choose R larger according to the corresponding inventory exponent. Combining (9) and (10), the total number of pairs with n^kappa<sf(Delta)<=D is bounded by

  O(n^{delta/a0+o(1)} + (H²/K)n^{−kappa/2+o(1)}).

As K>n, the second term is always o(H²). Therefore for ANY fixed delta>0 and ANY fixed gamma>delta/2, choose fixed a0,b0 with delta/a0<2gamma. The explicit rectangle contains (6/pi²)(H²/16)−o(H²) primitive pairs whose kernels exceed D. These large kernels are automatically PAIRWISE DISTINCT: for d>D the interval width in (8) is less than the denominator-based lower spacing for sufficiently large n, because H is polynomial while sqrt D is superpolynomial. Equivalently the integer determinant bound of §5 directly implies uniqueness for d>D in this arbitrary polynomial menu.

Thus the full theorem is: for every fixed gamma>0, any fixed 0<delta<2gamma, every large n and every actual rough factorization F+sigma=K²uv with K>n, almost the entire specified primitive rectangle of side proportional to n^gamma has pairwise distinct discriminant squareclasses exceeding exp(delta (log n)²/loglog n). No upper restriction on gamma. This uses Ma/JLT as named research inputs. With Ma but ordinary LS only, allow delta<gamma; with only classical inputs (ordinary LS, the PNT, and the earlier Burgess/gcd dichotomy), allow delta<gamma/2. Taking gamma suitably large therefore gives an arbitrarily large FIXED multiplier delta in the superpolynomial kernel threshold, even on entirely classical inputs.

The new multiplicity argument requires no small-weight bound at all beyond fixed polynomial H. Its denominator and interval lengths both contain M, which cancels without any height estimate on u,v. The resulting theorem is stronger than just choosing more weights inside the earlier small-height sector: it controls repeated compatible kernels even when integer determinant integrality alone is insufficient. It is still an every-row structural screen for actual weighted-discriminant images, not an argument forcing an image with a small kernel, and does not exclude an arbitrary isolated squareowner.

## 7. Stretched-exponential weight menus and kernels; arbitrary actual heights or a stronger high-owner sector

The preceding multiplicity method also gives substantially larger thresholds with no appeal to Ma's valuation asymptotic at all. Let 0<alpha<1 be fixed and now put D=exp(n^alpha). Set s=1 when using the JLT lossless quadratic large sieve (named research preprint), and s=2 when using the ordinary primitive-character large sieve (classical). For the ordinary LS version no new research preprint input is needed. Put beta=s alpha. We claim the following UNIFORM inventory bound: for any fixed R>0, for all real t with n^R<=t<=D,

  #{positive squarefree d<=t compatible with all odd-valuation primes of F}
      <= t^(beta+o(1)).                               (11)

The o(1) is uniform over this whole t range, with alpha,R fixed.

Use just the exact-once prime bin n/2<q<=n, which contains P~n/(2log n) primes all having v_q(F)=1. Put k=ceil(s log t/log(n/2))+2 and T=n^k. This ensures T>=t for s=1 and T>=(4t)^2 for s=2, uniformly for all large n. Use all products of k distinct primes in this bin, with support U of size binom(P,k). Since k=O(n^alpha/log n)=o(P), the elementary inequality binom(P,k)>=(P/k)^k gives

  log(T/|U|) <= k(log k+log log n+O(1)).                (12)

Uniformly for the t range, this is <=(s alpha+o(1)) log t. To see the uniformity, if k<=sqrt(log n), then log k+log log n=O(loglog n) and k=O(log t/log n+1) so (12) is o(log t) because log t>=R log n. Otherwise k=(s+o(1))log t/log n and log k+loglog n<=alpha log n+O(1).

A candidate d has at most f<=log t/log(n/2)=O(k) prime factors in the bin. The nonzero Jacobi values are +1 and their fraction among U is at least

  binom(P−f,k)/binom(P,k) >= exp(−O(k f/P)) = t^(−o(1)),

uniformly, since k,f=o(P) and k/P→0. The binomial quotient follows from the product of the k ratios 1−f/(P−i), and the final estimate uses k=O(log t/log n). We do not require this fraction to tend to1; for alpha>=1/2 the loss may grow, but its logarithm is still o(log t).

The ordinary LS with maximal primitive conductor 4t, or JLT with squarefree numerator limit t, now gives (11): each candidate contributes at least |U|² t^(−o(1)), while the total squared sum is <=T |U| times t^{o(1)} (logs from the dyadic JLT version are harmless, since log T=O(log t)). Divide by |U|² and use (12). Polynomial t<=n^R also have the stronger polylogarithmic bound from §6, using fixed k and ordinary LS.

The weighted reciprocal inventory consequently satisfies:
* If beta<1/2, for fixed kappa>0 choose R sufficiently large. The contribution n^kappa<d<=n^R is n^{−kappa/2+o(1)} by the fixed-k inventory. The remaining contribution up to D is at most n^{−R(1/2−beta)+o(1)} by dyadic summation of (11), using its uniformity and a geometric series with exponent bounded strictly below zero. Thus the full reciprocal square-root sum is n^{−kappa/2+o(1)}.
* For beta>=1/2, the same dyadic summation gives for every fixed eps>0 a total O(D^(beta−1/2+eps)) over n^kappa<d<=D. At beta=1/2 the arbitrarily small positive eps dominates the logarithmic number of dyadic scales.

Now take H=floor(exp(tau n^alpha)) with fixed tau>0. Assume actual K>n as always, and optionally assume K>=D^zeta for a fixed zeta>=0 (zeta=0 imposes no additional height restriction). Require

  beta < 2 tau < zeta+1/2.                             (13)

All conclusions of §6 remain valid with this H except that the previously polynomial weight budget is replaced by this stretched-exponential one. Indeed H=o(sqrt F) since alpha<1, so the gap |K(au−bv)|>>H sqrt F≫H² throughout the primitive rectangle gives positive nonsquares. Mobius inversion still counts (6/pi²)(H²/16)+O(H log H) primitive pairs; the aggregate gcd bound per a is exactly the same O((H+n)log n) because the q-adic affine root count has no restriction on H. Consequently the low polynomial kernels (<=n^kappa for arbitrary fixed 0<kappa<4sqrt(e)) occur in only O(H(H+n)log n/n)=o(H²) pairs.

For larger d<=D, sum the multiplicity bound (9), which has no weight-height restriction. The inventory term is D^(beta+o(1))=o(H²) by the first inequality in (13). The weighted term is H²/K times the reciprocal square-root sum. If beta<1/2, this is automatically o(H²) by the first weighted inventory estimate and K>n. If beta>=1/2, we have zeta>beta−1/2 from (13), and choose eps<zeta−beta+1/2. The second weighted estimate then gives weighted term O(H² D^(beta−1/2+eps−zeta))=o(H²). Thus almost the entire primitive rectangle has sf(Delta)>D. The large kernels are pairwise DISTINCT: the ratio-spacing argument (8)–(9) gives uniqueness when its interval width is smaller than the rational denominator separation, which here follows from H²/(K sqrt D)<=D^(2tau−zeta−1/2)=o(1) by (13).

In particular, with no additional bound on the actual owner K, take zeta=0. For every fixed alpha<1/2 using JLT only, or every alpha<1/4 using the entirely classical LS variant, one may choose beta/2<tau<1/4, and EVERY actual row/factorization has (6/pi²)(H²/16)−o(H²) distinct genuine discriminant kernels exceeding exp(n^alpha), with H=exp(tau n^alpha). No Ma input at all is needed here. For any fixed alpha<1, the same statement holds in the higher owner sector K>=exp(zeta n^alpha) provided zeta>beta−1/2 and tau satisfies (13). This is a true larger analytical range, but the owner-height condition in the latter extension is a hypothesis, not a proved generic property.

These stretched-exponential weight menus are auxiliary coefficients chosen in an explicit rectangular sector; there is still no argument forcing an actual discriminator to have a small squarefree kernel in that sector. The result is not a proof of the factorial fixed-shift squarefree-infinitude problem.
