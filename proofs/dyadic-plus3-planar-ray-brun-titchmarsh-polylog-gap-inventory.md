# Polylogarithmic-log gap in actual +3 planar fresh-ray inventory via BT short-vector count

31 December 2026. Strengthens the 10:45:24 almost-quadratic inventory by replacing the reciprocal lattice shortest-vector bound using a reduced AP prime count in dyadic prime bands. This permits a much closer-to-H ray radius, with all-height exact-once fresh radical mass. It is about actual primitive cofactor projections, not a singleton exclusion.

Keep actual H=max(|u|,|v|)→∞, L=log H, primitive projection A s+B t after sign adjustment and swap with B=H, gcd(A,H)=1. Choose any fixed epsilon>0 and
    g=(log L)^(3+epsilon),    R=floor(H exp(−g)).
Then for every sufficiently large actual owner p²|N=2^n+3, all heights, the primitive rays s,t≤R yield a product of distinct fresh primes l>(d+1)R² outside N, each exact-once in its unique ray, with
    log product ≥(rho−o(1))R² g,        rho=6/pi²,
and number of such primes at least (rho/2−o(1))R² g/L. Equivalently the lower count has size H² exp(−2(loglog H)^(3+epsilon)) (loglog H)^(3+epsilon)/log H times asymptotic positive constant. The true ray radius is H exp(−g), still o(H). The earlier proof had g=L^beta, beta>1/2.

## 1. Improved reciprocal shortest-vector bound

For q=l^j≤R² put Lambda_q={(s,t)∈Z²:A s+H t≡0 mod q}, determinant q, shortest nonzero Euclidean length lambda_q. As before lambda_q≪sqrt(q). We prove
    S(R):=sum_{q=l^j≤R²} log l/lambda_q
       ≪ R sqrt((g+1)log L)+H^(3/4)sqrt L.              (1)

First, all j≥2 contribute O(R) directly: lambda_q≥1 and Chebyshev gives sum_{l^j≤R²,j≥2}log l≪R, summing square and higher root cutoffs. Ordinary primes q=l≤H^(3/2) contribute O(H^(3/4)sqrt L) by the previous reciprocal bound applied up to Q0=min(H^(3/2),R²). The same short-vector marker proof remains valid: shortest lengths ≪H^(3/4)<H, so no zero projection, and sum log q≤Q0 by Chebyshev. Thus it suffices to count ordinary prime q in dyadic bands Q≤q<2Q, H^(3/2)/2≤Q≤R², truncated if necessary. For all large H, Q≫H and log(Q/H)≥(1/3)L.

Let Y≤C sqrt Q (Minkowski absolute cap) and consider q in such a band with lambda_q≤Y. Choose a nonzero integer vector (s,t) with |s|,|t|≤Y, q dividing A s+H t. Since Y≪R=o(H), the projection is nonzero (kernel shortest length≥H). Also s cannot be zero in any valid vector: then q divides Ht, with q>H, |t|≤Y<q, forcing t=0. Flip both signs if necessary so A s+H t>0. Define integer k=(A s+H t)/q, so
    1≤k≤2 H Y/Q.
If that upper bound is <1 there are no such primes. For each k let z=gcd(k,H), H'=H/z, k'=k/z, so gcd(H',k')=1. Since gcd(A,H)=1, necessarily z|s. Write s=z s'; s≠0 implies z≤Y and there are at most O(Y/z) possible signed s. For each s' and k, the equation
    q k'=A s'+H' t
implies q≡A s'(k')^(−1) mod H'. If this class is not reduced, no prime q in the band is possible (q>H≥H'); otherwise apply the classical Montgomery–Vaughan BT bound to primes ≤2Q in this reduced class modulo H'. We have log(2Q/H')≥(1/3)L, and Q≤2HY/k for every k being counted. Hence
    # primes q for each (k,s) ≪ H Y/[k phi(H') L].
This counts even all primes in the class in the band, so no reliance on the actual t. Multiplying number O(Y/z) of s and summing k≤2HY/Q yields
    # {q in band:lambda_q≤Y}
      ≪ Y²/L sum_{k≤2HY/Q} (H'/phi(H'))/k
      ≪ Y² (log L)/L · log(2+2HY/Q),
using H'/phi(H')≪loglog(3H)≈log L. Any overcount of q from several chosen representations only helps. Since Y≤C sqrt Q and Q≤R²≪H², log(2+2HY/Q)≪1+log(H/sqrt Q). Multiply by log(2Q)≤2L to obtain the weighted distribution bound
    sum_{Q≤q<2Q prime, lambda_q≤Y} log q
       ≪ Y² (log L)(1+log(H/sqrt Q)).                    (2)
Trivial weighted total in the band is O(Q). Put W_Q=(log L)(1+log(H/sqrt Q)). By splitting reciprocal sum at sqrt(Q/W_Q) (eventually≫1) and dyadic summation below, (2) and the trivial bound give
    sum_{Q≤q<2Q prime} log q/lambda_q ≪sqrt(Q W_Q).
Sum dyadically down from R², writing Q comparable to R² 2^(−i). Then log(H/sqrt Q)=g+O(1+i), so geometric sum of 2^(−i/2)sqrt(g+1+i) is O(sqrt(g+1)). This gives O(R sqrt((g+1)log L)) for all high prime bands and proves (1), together with first-power low bands and higher layers.

Primary BT citation: Montgomery and Vaughan, The large sieve, Mathematika 20 (1973), 119–134, https://doi.org/10.1112/S0025579300004708. The only use is π(x;a,q)≤2x/(phi(q)log(x/q)) for x>q and reduced residue. No conjectural prime distribution input.

## 2. Apply improved error to the growing gcd sieve

Use the exact positive-box lattice estimate count=X²/q+O(X/lambda_q) from 10:45:24 (if lambda_q>sqrt2 X the grid contains no nonzero vector, while area term bounded by Minkowski). For a scaled box X=R/e, summing weighted low layers q≤R² and any fixed set of excluded primes gives main reciprocal layer sum times (R/e)², error
    O((R/e) S(R)).
For growing gcd sieve let Y0=L², F=primes≤Y0, Q0=product F, rho_F=∏(1−l^−2). Enforce not both coordinates divisible by any l∈F; contains all primitive pairs. Inclusion-exclusion over every e|Q0 outside layers l∈F remains legitimate even for e>R: scaled grid then empty and lattice error estimate still holds since X<1. Main density factor is rho_F. Total error by ∑_{e|Q0}1/e≪log(2Y0)≪log L is
    O(R S(R) log L)
     ≪ R² sqrt(g+1)(log L)^(3/2)
          +R H^(3/4)sqrt L log L
     = o(R² g),
since g=(log L)^(3+epsilon) dominates (log L)^3 and R=H exp(−g)=H^(1−o(1)). Density defect rho_F−rho=O(1/Y0); multiplied by log R≤L this is O(1/L)=o(g). Low-layer main reciprocal sum ≤2log R+O(1), so low layers outside F contribute ≤2rho R² log R+o(R²g) on primitive grid. The entire valuation mass at F, even all-grid and every layer, is bounded by
    R² sum_{l≤Y0}log l/(l−1)+R pi(Y0) log(2HR)
       ≪ R² log L + R L³
       = o(R²g),
from direct congruence in one unit coordinate. Thus all low layers have same upper bound.

All remaining steps of 10:45:24 need only log R=L−g+o(1) and g=o(L), g→∞: total primitive projection log mass rho R²(L+logR)+O(R²+R logR·L); high repeated layers l^j>R², l≤R², j≥2 contribute at most sqrt(2HR) log(2HR)=o(R²g) by determinant uniqueness; primes l>R² occur one ray, exact once and sole above threshold by R^4≫HR. Subtract low layers and higher repeated layers to get rho R²(L−logR)−o(R²g)=(rho−o)R²g. Drop l between R² and (d+1)R² at cost O(R²), and remove designated owner p at cost O(log H), using the actual norm gcd identity in the 10:44:30 addendum for all remaining old primes (they would have to divide J≤(d+1)R²). This proves fresh mass and count by dividing by log(2HR)=(2+o(1))L.

No step assumes squarefreeness of a projection or uses abc. The very large fresh exact-once prime inventory arises in many different rational-linear rays of a genuine cofactor; it is not an inventory of original dyadic rows and does not settle whether actual p² owners persist.


# Coprimality cancellation in BT short-vector count improves polylog gap exponent

31 December 2026. Sharpen the 10:46:43 short-vector BT inventory from g=(log L)^(3+epsilon) to g=(log L)^(2+epsilon), L=log H. The reduced residue condition itself imposes coprimality on the short-vector coordinate, canceling the totient loss. All other proof steps unchanged.

In the high prime dyadic band q∈[Q,2Q), Q≥H^(3/2)/2, choose |s|,|t|≤Y≤C sqrt Q with positive A s+H t divisible by q, and k=(A s+H t)/q≤2HY/Q. Put z=gcd(k,H), H'=H/z, k'=k/z, s=z s'≠0. The prime congruence q≡A s'(k')^(−1) mod H' is reduced (q>H), so **gcd(s',H')=1**. Furthermore
    z≤k≤2HY/Q ≤4Y/H^(1/2),
hence Y/z≥H^(1/2)/4. The number of signed nonzero s' with |s'|≤Y/z and gcd(s',H')=1 is
    2(Y/z) phi(H')/H' + O(tau(H'))
    ≪ (Y/z) phi(H')/H',
uniformly. Indeed the error follows by ordinary Möbius inversion, tau(H')≤H^{o(1)}, and phi(H')/H'≫1/loglog(3H); hence error is negligible since interval length ≥H^(1/2)/4. This includes H'=1 by the same simple count.

The earlier BT bound per (k,s) was O(HY/[k phi(H') L]). Multiply by the improved number of s choices to get O(Y²/(k L)) exactly:
    (Y/z)(phi(H')/H') · HY/[k phi(H') L] = Y²/(k L)
because zH'=H. Summing k and weighting by log q≤2L therefore removes the extra log L from (2) of that note:
    sum_{Q≤q<2Q prime, lambda_q≤Y} log q
      ≪ Y² (1+log(H/sqrt Q)).
All other conditions there remain, including nonzero s because q>H,Y, and valid reduced congruence because gcd(A,H)=gcd(k',H')=1.

Combine this improved short-vector bound with trivial O(Q), splitting reciprocal sum and summing dyadic bands as before. The resulting full reciprocal shortest-vector bound is
    S(R) ≪ R sqrt(g+1)+H^(3/4)sqrt L,
where R=H exp(−g) and the same low-prime/higher-power bounds apply. Now take g=(log L)^(2+epsilon). The growing gcd sieve F≤L² uses sum reciprocal divisors O(log L); error becomes O(R² sqrt(g+1) log L+R H^(3/4)sqrt L log L)=o(R²g). Density defect O(1/L), small-prime sieve mass O(R²log L), high repeated layer loss and actual old-prime gcd removal are unchanged and negligible.

Thus every actual +3 square owner, all heights, yields the exact-once fresh private prime log mass ≥(6/pi²−o)R²g and count ≥(3/pi²−o)R²g/L with this stronger radius R=floor(H exp(−(loglog H)^(2+epsilon))). The result concerns cofactor primitive rays, not original-row singleton rarity.
