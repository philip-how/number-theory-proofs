# Full exponent-grid LCM by primitive-ray decomposition

Fix multiplicatively independent positive integers a,c>=2. Let 1<=n<=N,1<=m<=M and form W_{n,m}=|a^n+s_{n,m}c^m| for arbitrary choices s_{n,m}∈{+1,-1}. For any nonempty subset I of the grid, partition its pairs into primitive rays: (n,m)=k(u,v) with gcd(u,v)=1,k>=1. Let L_r be the LCM of values on ray r in I. Then if a,c coprime,

    0 <= log(prod_r L_r / lcm_{(n,m) in I}W_{n,m})
         <<_{a,c} (NM)^(3/2).                                  (1)

This extends the independently GREEN primitive-pair grid result: repeats within the same ray are retained exactly rather than estimated. For general a,c not necessarily coprime, let Wnorm_{n,m}=W_{n,m}/gcd(a^n,c^m) and use normalized ray LCMs; (1) holds for the normalized quantities. Passing between original and normalized entire LCM or sum of ray log LCMs incurs at most O_{a,c}(NM²), when M<=N, since sum log gcd(a^n,c^m)<<NM². All statements are uniform in sign assignments and subsets.

Proof: at q not dividing ac, for every layer q^j consider the kernel lattice of a²,c² in Z², determinant d=#<a²,c²> mod q^j. A hit anywhere in the grid gives actual vector (n,-m) in the lattice regardless of sign. If the layer appears on at least two distinct primitive rays, two actual hit vectors (which need not be primitive) are nonparallel, hence d<=NM. As in the earlier primitive-grid proof, triangulate all actual hit vectors plus origin, in rectangle of area NM after reflection, and get (number of hits−1)<=2NM/d. The number of distinct rays containing the layer is at most number of hits. The product of ray LCMs counts it once per such ray, and total grid LCM once; the deficit is therefore zero for one ray, or <=(2NM/d)log q if ≥2 rays. Sum using the weighted rank-two inventory E(T)<<T^(3/2) and dyadic ∑logq/d<<sqrt T over d<=T. This gives (1). At q|ac, normalized values cannot have q valuation unless q divides both bases and n v_q(a)=m v_q(c); all such equalities belong to exactly one primitive ray. Hence they cause no inter-ray deficit. Finally each original value is its normalized value times gcd(a^n,c^m), so adding these factors changes the LCM log by at most the sum of their logs (and the same for the sum of ray LCM logs); that sum is O(NM²) because every gcd log is O(m).

## Explicit asymptotics for all-minus and all-plus rectangular grids

Assume M=M(N)→infinity and M=o(N). For the entire rectangle and a constant sign, the leading coefficients are

    log lcm_{n<=N,m<=M}|a^n−c^m| ~ (log a)/(2 ζ(3)) N² M,
    log lcm_{n<=N,m<=M}(a^n+c^m) ~ (4 log a)/(7 ζ(3)) N² M.    (2)

For each primitive ray (u,v) let K=min(floor(N/u),floor(M/v)), A=a^u, B=c^v, and A',B' be A,B divided by their gcd. The normalized ray values are |A'^k±B'^k| for 1<=k<=K. Discard rays with u<C_0 v for fixed C_0 large enough that B/A<=a^(−u/2) on every other ray. All discarded physical pairs then have n<C_0 m<=C_0 M, and total original product log there is O(M³), negligible. On remaining rays A'>B', coprime, and A'/B'=A/B. For minus, the exact ray LCM log equals sum_{d<=K} log Phi_d(A',B') by the exact order-layer identity applied to g=A'/B' (g unit at all relevant primes). For plus the corresponding sum is sum_{d<=K} log Phi_{2d}(A',B') up to O(log(2K)) error at prime 2. Here Phi_j(A',B') is the usual homogeneous cyclotomic polynomial, so log Phi_j = φ(j)log A' + O(1) uniformly j and good rays: the Möbius formula's errors are bounded by the convergent sum over k>=1 of |log(1−(B'/A')^k)|, with ratio<=a^(−1/2). 

The plus 2-adic error is uniform even when A',B' vary. If one is even and other odd, all 2 valuations zero. If both odd, LTE gives v2(A'^k+B'^k)=v2(A'+B') for odd k, 1 for even k, so the plus LCM has valuation v2(A'+B'). The homogeneous cyclotomic 2 valuation at index 2 is exactly v2(A'+B'), at indices 2^j with j>=2 is 1, and at all other even indices is zero: this follows by subtracting the LTE formula v2(A'^k−B'^k) for divisors in the cyclotomic product (odd k gives v2(A'−B'), even k gives v2(A'−B')+v2(A'+B')+v2(k)−1). Thus the extra log weight in the even-index cyclotomic sum is at most log(2K), independently of v2(A'+B').

Consequently each good ray LCM logarithm is

    u log a * sum_{d<=K} f(d) + O(K + v K²),

where f(d)=φ(d) for minus and f(d)=φ(2d) for plus. Indeed replacing log A' by u log a loses at most O(v), and sum f(d)<=O(K²). Summing K over rays gives at most NM; summing v K² is O(NM²) since v K²<<sum_{k<=K}k v and these are the physical m coordinates of all points. The discarded rays' omitted leading term is O(M³) as well, since u K²<<sum_{k<=K}ku and all such physical n are O(M). The O((NM)^(3/2)) inter-ray error from (1) and gcd normalization O(NM²) are both o(N²M).

The main term from all rays is

    log a * sum_{d<=M} f(d) 
                sum_{u<=N/d, v<=M/d, gcd(u,v)=1} u.

For each fixed d the inner sum is asymptotic to N²M/(2 ζ(2) d³) by the elementary φ(m)/m progression count as in the primitive-grid proof. It is uniformly O(N²M/d³) for d<=M<=N by dropping coprimality. Since f(d)<=2d, dominated convergence (or first fixed cutoff then convergent tail) yields a leading coefficient (log a)/(2 ζ(2)) * sum_{d>=1} f(d)/d³. For minus, sum φ(d)/d³=ζ(2)/ζ(3). For plus, φ(2d)=φ(d) if d odd and 2φ(d) if d even; the 2-local Euler factor in the latter Dirichlet series is (1−2^(−3))/(1−2^(−2))=7/6, so the even-d contribution is 1/7 of the full sum. Therefore sum φ(2d)/d³=(8/7)ζ(2)/ζ(3). This proves (2).

These are LCM asymptotics for independent exponential grids. Arbitrary individual sign assignments have the exact primitive-ray decomposition (1), but no universal leading constant claimed for them. No squarefree consequence or literature priority claim.