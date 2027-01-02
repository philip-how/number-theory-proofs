# Primitive exponent-grid LCM deficit for independent exponential pairs

Fix multiplicatively independent positive integers a,c>=2. Let 1<=M,N be integers. For any nonempty collection I of distinct positive **primitive** pairs (n,m), n<=N,m<=M,gcd(n,m)=1, assign any sign s_{n,m}∈{+1,-1}, possibly varying arbitrarily, and set W_{n,m}=|a^n+s_{n,m} c^m|>0. Independence excludes zero. Then

    log(prod_I W/lcm_I W)
      = sum_{q|gcd(a,c)} (sum_I t_q(n,m)-max_I t_q(n,m)) log q
          + O_{a,c}((NM)^(3/2)),                               (1)

where t_q(n,m)=min(n v_q(a),m v_q(c)). In particular the product-to-lcm logarithmic deficit is O((NM)^(3/2)) if a,c coprime. This is uniform in all subsets and sign assignments; it is not a squarefreeness theorem.

Proof: For every q not dividing ac and every prime-power layer q^j, put d(q,j)=#<a²,c²> in (Z/q^j Z)^×. If q^j divides W_{n,m}, then a^(2n)=c^(2m) mod q^j, regardless of assigned sign. The corresponding vector (n,-m) therefore lies in the integer lattice Lambda=ker(Z²→<a²,c²>, (x,y)↦a^(2x)c^(2y)). Its index and determinant are d. Two distinct positive primitive pairs are nonproportional (a rational positive multiplication between primitive integer vectors must be 1). Consequently if the layer has at least two actual hits in I, the determinant of the two vectors is a nonzero integer multiple of d and absolute value <=NM, so d<=NM.

For a layer with k>=2 hits, reflect the second coordinates, so all vectors plus the origin lie in a convex rectangle of area NM in the reflected lattice of determinant d. They span the plane. Triangulate their convex hull using all these distinct lattice points as vertices (including collinear boundary points by subdivision); a finite planar noncollinear set of k+1 vertices admits a triangulation with at least k-1 nondegenerate triangles. Each triangle's area is a nonzero integer multiple of d/2, hence k-1<=2NM/d. The contribution of this layer to the product-to-lcm deficit is exactly (k-1)log q when k>=1, zero when k=0. Thus its contribution is bounded by 2NM log q/d over d<=NM.

By the elementary rank-two weighted subgroup inventory (prior fixed-shift period-layer note), the sum of log q over all prime-power layers where d<=T is O_{a,c}(T^(3/2)): among the (ceil sqrt T+1)^2 monomials of a²,c² modulo q^j, choose a nonzero signed pair collision; clearing denominators gives one of O(T) nonzero integer markers of log height O(sqrt T); each marker bounds the assigned sum of log q over distinct actual or potential layers. Independence of a,c gives nonzero markers. This bound applies even if the two generators do not themselves generate a cyclic group, since only finite subgroup size is used. Dyadic summation gives sum_{d<=NM} log q/d << sqrt(NM). Multiply by 2NM to bound the total outside-ac deficit by O((NM)^(3/2)).

At fixed q|ac, the two summands have valuations n v_q(a),m v_q(c). If exactly one base is divisible by q then valuation of W is 0. If both are divisible, valuation equals min except when the expressions agree. The equality n v_q(a)=m v_q(c) determines exactly one positive primitive pair, obtained from the ratio after gcd reduction. At that one pair the residual valuation is bounded by a fixed constant depending on a,c,q, uniformly both signs (neither value zero). Therefore at each such q the actual product-to-lcm deficit equals the deficit of the baseline t_q up to O_{a,c}(1), and summing the finitely many q proves (1).

## Full primitive rectangle asymptotic when M=o(N)

Let I be every primitive pair in the rectangle, M=M(N)→infinity with M=o(N). Then regardless of assigned signs

    log lcm_{I} W_{n,m}
        ~ (log a)/(2 ζ(2)) N² M.                               (2)

Indeed log W=n log a+O(1) whenever n>=C_{a,c} M, choosing C large enough for c^m/a^n<=a^(-n/2). The omitted n<C M account for O(M²) pairs with log W or n log a both O(M), hence aggregate O(M³). For each fixed m, weighted Möbius inversion of the coprimality condition gives sum_{n<=N,(n,m)=1}n = (N²/2)φ(m)/m+O(N τ(m)); summing m<=M and using elementary sums sum φ(m)/m=M/ζ(2)+O(log(2M)), sum τ(m)=O(M log(2M)) yields total n sum N²M/(2ζ(2))+o(N²M). The base-prime content deficit of (1) is O(NM²) (each t_q<=m v_q(c)=O(M), and at most NM pairs). The other deficit O((NM)^(3/2)) is o(N²M) because M/N→0. Also M³=o(N²M). Hence (2).

For fixed M the same argument replaces M/ζ(2) by exact sum_{m<=M}φ(m)/m; at M=1 this recovers log lcm_{n<=N}|a^n±c|=(log a)N²/2+O_{a,c}(N^(3/2)), even with arbitrarily alternating signed shift (squaring handled arbitrary signs). More broadly, every actual prime-power contact of joint square-base subgroup size >NM is private across the entire primitive exponent grid, without any need to know its physical phase.

No novelty/priority claim, and no assertion this forces squarefree terms.