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

Proof. For any nonzero gap u−bv, K>n gives K|u−bv|>4b for large n; hence Delta_b positive nonsquare. At most one zero gap is discarded, along with the at most O(log n) weights whose squarefree kernel is <=n^kappa, where kappa is any fixed number strictly between 2 and 4sqrt(e). The last estimate is the previously independently checked multiweight gcd theorem and its normalized signed version, recorded in [the neutral-divisor discriminant note, §4](factorial-neutral-divisors-exact-square-weights.md) (which gives <=n^{4sqrt(e)−epsilon} for epsilon>0 fixed). Its ingredients are the prior Burgess gcd dichotomy and the q-adic root count of Delta_b, with fixed C harmless.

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
