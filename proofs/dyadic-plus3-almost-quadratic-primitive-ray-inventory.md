# Almost-quadratic unconditional fresh exact-once inventory in actual +3 primitive rays

31 December 2026. Quantitative extension of the fixed-delta planar projection theorem (10:43:58) and actual gcd all-height addendum (10:44:30). The new points are (i) a planar counting error with no +1 for a nonzero box, hence growing fixed-prime gcd sieve without divisor-count loss, and (ii) quantitative leading mass difference when ray radius approaches H subexponentially within log H. All actual owner heights, no abc, no claim of generic singleton exclusion.

Let H=max(|u|,|v|)→∞ be the actual primitive +3 cofactor coordinate height as in preceding theorem, L=log H. Fix 1/2<beta<1 and
    R=floor(H exp(−L^beta)).
Take the primitive positive ray grid 1≤s,t≤R, gcd=1 with signs adjusted to make U=s|u|+t|v|>0. Put rho=6/pi². Then the product of distinct fresh primes l>(d+1)R² outside original N, each exact-once in its unique primitive projection, has
    log product ≥(rho−o(1)) R² L^beta.
In particular their number and corresponding unique rays is at least
    (rho/2−o(1)) R² L^(beta−1) = H^(2−o(1)).
The ray radius is H exp(−(log H)^beta)=o(H); all estimates uniform over the actual owner p²|2^n+3 at every height. Each such projection has at most one prime >R², by size. No claim those fresh primes themselves divide original dyadic translates.

## 1. Refined box error

For lattice Lambda_q={(s,t):A s+B t≡0 mod q} with determinant q and shortest length lambda_q, the earlier bound on positive grid count at side X was
    X²/q+O(X/lambda_q+1).
For a box excluding origin this improves uniformly to
    X²/q+O(X/lambda_q).                                  (1)
If lambda_q≤sqrt(2)X, then 1≪X/lambda_q and the earlier proof applies. If lambda_q>sqrt(2)X, no nonzero lattice vector lies in [1,X]^2; meanwhile Minkowski lambda_q²≪q gives X²/q≪(X/lambda_q)²≪X/lambda_q. This also handles real or very small X. Area differences from floor or choosing side X−1 are absorbed by X/lambda_q because lambda_q≪q.

As R=o(H), for every q=l^j≤R² a shortest vector has length≪R and nonzero projection (kernel primitive vector length≥H). Exactly as previous theorem:
    sum_{q≤R²} log l/lambda_q ≪R sqrt(log H).
Proof: for lambda_q≤Y≤C R assign a chosen short vector, each has nonzero projection ≤O(HY), so weighted sum≤O(Y² log H); trivial total layer weight ψ(R²)≪R²; split at Y=R/sqrt(log H). No fixed ratio logR/logH assumption needed here; our R remains≫sqrt(logH).

Thus for any positive integer e,
    sum_{q=l^j≤R², l∉F} log l · #{(s,t) in [1,R/e]² with q|A s+B t}
     = (R/e)² sum_{q=l^j≤R²,l∉F} log l/q
          + O(R² sqrt(log H)/e),                         (2)
uniformly for any finite excluded prime set F. Here B=H after swap, neither sign matters to the lattice.

## 2. Growing gcd-prime sieve with controlled aggregate error

Choose fixed theta satisfying 1−beta<theta<1/2 (possible since beta>1/2), put Y0=L^theta, F={l≤Y0}, Q=product(F), rho_F=∏_{l∈F}(1−1/l²). Restrict to pairs not jointly divisible by any l∈F, a superset of primitive pairs. For layers q=l^j≤R², l∉F, inclusion-exclusion over every e|Q is legitimate (scaling by e preserves valuations at l). Apply (2) and sum signed μ(e). The main term is
    rho_F R² sum_{q=l^j≤R²,l∉F} log l/q
     ≤ 2 rho_F R² log R+O(R²)
by Mertens. The total error, without a factor counting divisors of Q, is
    O(R² sqrt L · ∑_{e|Q}1/e)
     ≪ R² sqrt L · log(2Y0)
     = o(R² L^beta),
since the reciprocal divisor sum is ∏_{l≤Y0}(1+1/l)≪log(2Y0). Even if a divisor exceeds R, (1) already covers its scaled empty box; in fact log Q=O(Y0)=o(log R), so this is not needed. Moreover
    rho_F−rho=O(∑_{l>Y0}1/l²)=O(1/Y0).
As theta>1−beta, multiplying this density defect by logR=O(L) gives O(L^(1−theta))=o(L^beta). Thus the low-layer mass at l∉F of primitive grid is bounded above by
    2 rho R² log R+o(R² L^beta).                          (3)

For l∈F, directly bound the total valuation mass even over all pairs, allowing all layers. At least one coefficient is an l-unit, so for each fixed other coordinate at most R/l^j+1 partner coordinates satisfy the congruence. Sum j≤log(2HR)/log l and all l∈F:
    ≤ R² ∑_{l≤Y0} logl/(l−1) + R pi(Y0) log(2HR)
    ≪ R² log(2Y0)+R Y0 L
    = o(R² L^beta),
since R is exponential in L−L^beta. Combining with (3) gives the same upper bound for all low layers q≤R².

## 3. Total mass, high repeated layers, and actual fresh primes

Primitive count is rho R²+O(R logR). As each projection is between H t and2HR after swapping coefficients so step H is t, total log value differs from #primitive pairs times (logH+logR) by O(R²): lower bound follows from summing log(R/t) over t and at most R possible s. Hence total mass is
    rho R²(logH+logR)+O(R²+R logR · log(2HR))
    = rho R²(logH+logR)+o(R² L^beta).                   (4)

For high repeated layers q=l^j>R² with l≤R² (j≥2), determinant uniqueness for primitive positive rays gives at most one ray per q. Each such l≤sqrt(2HR), and its total layer weight at most log(2HR). Hence total high repeated mass ≤O(sqrt(HR) log(2HR))=o(R² L^beta), because logR=L−L^beta+o(1) and beta<1. Subtract (3) and this high-layer loss from (4), leaving
    rho R²(logH−logR)−o(R² L^beta)
      =(rho−o(1))R² L^beta
on distinct primes l>R². Each is unique to one ray by determinant (difference of slopes), exact-once and sole such prime in the projection because R^4>2HR.

Finally discard primes R²<l≤(d+1)R² at distinct log cost O(R²) by Chebyshev. The exact actual cofactor identity V²+d U²=J A with J=d s²+t² (including signed ray choices) forces any prime common to U and original N to divide J or the designated p, as in 10:44:30. For l>(d+1)R², this leaves only p; its cost is at most log(2HR)=O(L). The lower bound hence holds on genuinely fresh exact-once private primes at the enlarged threshold. Divide by maximum log prime log(2HR)=(2+o(1))L to get stated count.

The two preceding all-height results are subsumed in exponent by this near-quadratic family; their fixed-delta version gives a constant positive fraction of primitive rays carrying fresh primes, whereas here the proved fraction tends slowly to zero. These are genuine actual cofactor arithmetic inventories, not a proof forbidding isolated original-row square owners.
