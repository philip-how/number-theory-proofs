# Deterministic sublinear actual factorial square-owner enumeration

28 December 2026. AI-assisted proof note. No priority claim. This computes the actual exterior owner pairs exactly; no fixed-shift infinitude claim, and no claim that the advanced multipoint backend is practically faster at currently tested finite sizes.

**Theorem.** Fix nonzero integer c, positive exponent e (in particular e=2), and any epsilon>0. For a given prime p and row bound 1<=N<=p, all n in {0,...,N−1} with p^e | n!+c can be enumerated deterministically in O_e,epsilon(N^(3/4+epsilon) (log p)^(1+epsilon)) bit operations, plus reading/reducing c (for fixed c this is immaterial). Uniform in the actual p; constants need not be practical. In particular the complete exterior square-owner census n<p<=X for fixed c has bit complexity O_e,epsilon(X^(7/4+epsilon)), versus the straightforward quadratic prime-by-prime row scan. The same algorithm works for variable e with near-linear dependence on log(p^e) and polylogarithmic overhead interpreted via the multipoint theorem below; the fixed-e statement is the main one.

The algorithm uses Kedlaya–Umans, *Fast polynomial factorization and modular composition*, SIAM J. Comput. 40 (2011), Corollary 4.3 (author PDF https://users.cms.caltech.edu/~umans/papers/KU08-final.pdf, printed PDF p13). For every fixed delta>0, their deterministic integer multimodular algorithm evaluates an m-variate polynomial with each degree <d at M arbitrary points over Z/rZ in (d^m+M)^(1+delta) (log r)^(1+o(1)) bit operations for sufficiently large d and m<=d^{o(1)}. This is the exact ring/bit statement, not the small-characteristic field-operation version. Their Theorem 4.2 proof uses sieving small primes, remainder trees, multidimensional FFTs, and deterministic CRT reconstruction. We need only fixed m=3 and r=p^e. For bounded d below its fixed threshold, naive evaluation has constant work per point and suffices. The proof also uses standard quasi-linear polynomial multiplication and monic univariate multipoint evaluation over Z/rZ, whose remainder tree needs no inverses of nonunit point differences.

## 1. Ordinary target fiber bound
If p|c then no row n<p qualifies, since n! is a unit. Otherwise let t be the number of rows n in 0..N−1 with n!≡−c modp. For consecutive such rows a<b, gap j=b−a, the exact product of consecutive integers P_j(a)=prod_{i=1}^j(a+i) is 1 modp. For fixed j<p this is a nonzero monic polynomial equation P_j(X)−1=0 of degree j, so at most j possible starts in 0..N−1 (physical representatives distinct). For threshold H<p there are at most N/H long gaps j>H, and at most sum_{j<=H}j short gaps. Choose H≈N^(1/3) (small N trivial); thus t=O(N^(2/3)) uniformly. No estimate on fixed-target square-owner frequency is assumed.

## 2. Exact factorial block product
Work in R=Z/p^eZ. Define
P_j(X)=prod_{i=1}^j(X+i), P_0=1;
G_h(X,Y)=prod_{j=0}^{h−1}(Y P_j(X)+c).
For a physical block of h rows a,...,a+h−1 within 0..p−1, with f_a=a! modp^e, exact recurrence gives
G_h(a,f_a)=prod_{j=0}^{h−1}((a+j)!+c) modp^e.
Thus a block containing any true e-depth owner always has G_h=0. The converse can fail (aggregate divisible valuation from several rows), but every flagged zero block contains at least one ordinary target row: if all factors are nonzero modp they are units in R and their product cannot be zero modulo p^e. This is why the ordinary bound is sufficient during refinement.

Degree bounds: deg_Y G_h=h, deg_X G_h<=h(h−1)/2. The dense coefficient count is O(h³). Build P_j successively with O(h²) coefficient operations. Build G_h by a balanced product tree of the h bivariate factors. At a node multiplying k original factors, the X-degree <=kh and Y-degree <=k, hence O(h k²) rectangular coefficients. Each bivariate multiplication is reduced to one univariate multiplication by ordinary Kronecker encoding X^iY^j→Z^(i+Lj) with L larger than the output X-degree. Standard exact polynomial multiplication over Z/p^eZ costs quasi-linear in the coefficient count times log p^e, via integer packing/convolution and modular reductions. At level k≈2^j there are O(h/k) nodes, so total coefficient volume O(h²k); summing geometric levels gives O(h³), ignoring polylogarithms. Thus G_h construction costs soft-O(h³ log p^e) bit operations.

## 3. Three-variable batching removes the degree-square loss
Let d=h+1. Re-encode each X exponent i in G_h as i=i_0+d i_1, 0<=i_0,i_1<d; this is possible since i<d². Define the three-variable polynomial M_h(U,V,Y) by replacing X^iY^j with U^i_0 V^i_1 Y^j. Each individual degree is <d and its dense array size d³=O(h³). For any a,f in R,
M_h(a,a^d,f)=G_h(a,f).
Consequently a batch of M block starts with known f is tested in O_delta((h³+M)^(1+delta)(log p^e)^(1+o(1))) bit operations using the KU ring algorithm. The input-point powers a^d are computed by repeated squaring, negligible up to polylogarithms. This encoding is important: padding a naive bivariate degree box to the larger X-degree would cost h^4 rather than h^3.

## 4. Exact recursive enumeration, complexity
Take h a power of two with h≈N^(1/4) (small N trivial). Partition 0..N−1 into K=floor(N/h) full h-row blocks and a tail shorter than h. The full-block starting factorials are obtained simultaneously modulo p^e: construct P_h and evaluate at a=0,h,...,(K−1)h by a monic univariate multipoint tree. Since f_0=1 and f_(a+h)=f_a P_h(a), a prefix multiplication supplies every full-block start and the tail start. This costs soft-O((h+K) log p^e) bit operations. Scan the tail directly in O(h) modular operations.

At level h, evaluate G_h at all K full block starts and retain zeros only. All true owners remain; since the current blocks are pairwise disjoint, at most t=O(N^(2/3)) of them can be flagged. At any subsequent level with parent length 2s, split every flagged parent into two children of length s. For a parent start (a,f_a), the left child uses same f_a, and right child starts at (a+s,f_a P_s(a)). Obtain every needed P_s(a) simultaneously by monic univariate multipoint evaluation (cost soft-O((s+t)log p^e)), then compute right starts by one modular multiplication each. Construct G_s once for the level, use three-var batching at all <=2t children, and retain zeros only. The retained blocks remain disjoint, so again at most t are flagged. At length one, G_1(a,f_a)=f_a+c; it is zero in R exactly for actual e-depth owners. This proves correctness inductively, including false-positive aggregate product cancellations, and every start is the literal actual factorial digit, not an approximate cofactor.

The initial M=K=O(N^(3/4)) and h³=O(N^(3/4)). At every further level M<=2t=O(N^(2/3)), while s³<=h³. The O(log N) levels, polynomial construction geometric total O(h³), univariate evaluations/prefix operations, power calculations, and tail all fit within N^(3/4+epsilon) (log p)^(1+epsilon) for any prescribed epsilon>0 by choosing KU delta sufficiently small and absorbing fixed-e and polylogarithmic factors. For bounded block sizes below the KU asymptotic threshold simply compute the products directly per child; their constant length and O(t) starts remain below this bound. This is deterministic bit complexity with the actual ring modulus size accounted for. For census X, deterministic prime sieve costs soft-O(X); sum over p<=X of the per-prime cost, bounding by all integers or using PNT if desired, yields O_e,epsilon(X^(7/4+epsilon)) after reducing epsilon slightly.

## 5. Scope and potential use
This improves the asymptotic exponent of exact exterior-owner enumeration through X. It can also screen any cutoff N<=p independently of how large p is (only log p enters, not p), and any fixed depth e. It deliberately retains aggregate product false positives only until refinement. No generic rarity theorem is needed beyond the established ordinary fiber bound. The asymptotically fast multimodular unequally sized polynomial evaluations may have high constants; this proof does not claim a practical implementation or new numerical census beyond prior results. A simple reference implementation can check the block recursion and trivariate encoding independently using naive evaluation at small primes, but cannot benchmark the KU asymptotic backend. Most importantly, even a faster finite scan cannot establish fixed-shift squarefree infinitude.


Exact reference implementation (naive evaluation backend, not a KU benchmark): [checker](../checks/factorial-sublinear-census-reference.js). Independent execution matched all 5,091,906 physical rows across 5,526 runs, with 1,290,668 exact block checks, two aggregate false flags pruned, and 4,383 true outputs.

## Extensions: polynomial shifts, batched targets, and marked-block shortcut

### 1. Arbitrary polynomial shifts and varying degree

For fixed f∈Z[X], enumerate every physical n<N<=p satisfying p^e|n!+f(n) in the same N^(3/4+epsilon)(log p)^(1+epsilon) bit bound. More generally for degree D<=N, a bound (up to arbitrary epsilon exponent slack and log-p factors) is
O_e,epsilon((N^(3/4)+N^(2/3)(D+1)^(1/3)) N^epsilon (log p)^(1+epsilon) + input/reduction),
or direct monic multipoint evaluation of f on all N physical rows plus factorial scan in soft-O((N+D) logp) bit time if better. In particular D<=N^(1/4) retains N^(3/4+epsilon). For D>=N direct multipoint+scan suffices.

The exact block is G_h(X,Y)=prod_{j<h}(Y P_j(X)+f(X+j)), P_j=prod_{i=1}^j(X+i). At start (a,a!) exactly the product of (a+j)!+f(a+j), so flags modp^e retain every true owner and imply at least one ordinary hit.

Ordinary hit count: if f modp is identically zero, no ordinary hits at n<p. Otherwise degree D'<=D. Consecutive ordinary hit rows a<b=a+j force f(a)P_j(a)−f(a+j)=0 modp, nonzero polynomial of degree D'+j because monic P_j raises degree beyond shifted f's degree. Thus t<=1+N/H+sum_{j<=H}(D+j). Take H≈min(N^(1/3),sqrt(N/(D+1))) at least1, giving t=O(N^(2/3)+sqrt(N(D+1))), for D<=N, uniformly in coefficients.

Degree bounds: deg_X G_h<=h(h−1)/2+hD, deg_Y h, volume O(h³+h²(D+1)). Product tree at node k factors has volume O(k²(h+D+1)); across level O(hk(h+D+1)), sum geometric, total O(h³+h²(D+1)). For fixed D the the main theorem three-variable encoding base h+O_D(1) works. For D varying<=N, use base b=floor(N^eta) for small fixed eta>0, split X and Y exponents into base-b digits. For dx=deg_X+1,dy=h+1, digit lengths ceil(log_b dx),ceil(log_b dy), total fixed O_eta(1), full array size <=b² dx dy=O(N^(2eta)(h³+h²(D+1))). Evaluate at a^(b^i), f_a^(b^j) modp^e; fixed-dimensional KU with small delta and eta yields cost near-linear in rectangular volume+number points up to N^epsilon and log factors.

When D<N<=p, factorials through D! units modulo p^e. Exact Taylor shift coefficients [X^k]f(X+j)=(k!)^−1 sum_{ell>=k}(ell! f_ell)j^(ell−k)/(ell−k)! computed by reversed-vector convolution after factorial/inverse factorial preparation. Each full shift quasi-linear in D; all h cost soft-O(h(D+1) logp). If D>=N/2 one may simply use direct monic multipoint+scan, which is within bound, in particular avoids any inversion issue at D>=p.

Take h dyadic near min(N^(1/4),(N/(D+1))^(1/3)), at least1. Initial N/h and G_h volume each O(N^(3/4)+N^(2/3)(D+1)^(1/3)); recursive points <=2t and sqrt(N(D+1)) <=O(N^(2/3)(D+1)^(1/3)) for D<=N. Exact factorial starts and recursive procedure as the main theorem, proving bound.

Independent naive reference checker: [polynomial checker](../checks/factorial-sublinear-census-polynomial-reference.js). PASS 1746 polynomial runs, 126660 exact block/encoding checks, 2 aggregate false flags correctly pruned, 735 actual outputs across 397122 brute physical rows (depths 1,2,3; deterministic pseudorandom coefficients; varied degrees/block sizes). No asymptotic KU backend benchmark.

### 2. Batch of constant shifts

Given arbitrary list of c_i reduced modp^e, group by modp nonzero residue, discarding group0 (factorial unit). Let B be #distinct remaining ordinary groups. Joint enumeration of all (n,requested shift residue) with p^e|n!+c_i in
O_e,epsilon(min(N,(BN)^(3/4+epsilon)) (log p)^(1+epsilon) + input/reduction/sorting/output)
with direct scan using deterministic sorted-residue lookup (log input count factors absorbed or explicit).

For 1<=B<=N^(1/3), choose h dyadic near (BN)^(1/4), <=N. Build universal G_h(X,Y)=prod_{j<h}(Y P_j(X)+1) over F_p. Maintain true starting factorial digits modulo p^e, shared among all groups. For every target group u∈F_p× and initial block start a, evaluate universal polynomial at (a,f_a/u modp) (same trivar encoding). Ordinary flags modp identify exactly blocks containing an n!≡−u row. Initial #points B N/h=O((BN)^(3/4)); universal polynomial volume O(h³) same. This is a single batch, not B independent scans.

Total ordinary hit rows across all groups t<=min(N,O(B N^(2/3))), since each row belongs at most one group; for B<=N^(1/3), B N^(2/3)<=(BN)^(3/4). At every level ≤t flagged (block,group) pairs, disjoint blocks within group. Split these only, compute exact right start factorial by monic univariate P_s evaluation modulo p^e; repeated starts across groups may deduplicate or keep duplicates, both bounds hold. One universal G_s per level, tested at all <=2t child pairs. At leaves lookup -f_a modp^e among original exact target residues (and indexes if requested), discarding all ordinary-only hits and handling multiple exact residues sharing one ordinary group. Tail direct via sorted lookup. For B>N^(1/3), direct N-row scan better. B=0 returns empty. Input duplicates and repeated output indices accounted separately, no assumption shifts distinct modp.

The [batched reference checker](../checks/factorial-sublinear-census-batch-reference.js) matched 1,162,026 brute row-target comparisons in 570 runs, with 136,098 exact encoded block tests and 124 target-indexed outputs. It tests shared ordinary groups, duplicates and p-divisible targets; it does not benchmark the KU backend.

### 3. Optional marked-block sparse-hit shortcut (same worst-case exponent)

Track G_h(X,Y;U,V)=prod_{j<h}(Y P_j(X)+c+U+jV), truncated at total U,V degree <=4 (15 coefficient slots). Product-tree construction constant-factor extension, evaluate marked coefficients modp in flagged blocks. Polynomial f(X+j) can replace c.

If physical block has m ordinary hits, lowest nonzero homogeneous component in U,V is scalar product of nonhit values times prod_{hit j}(U+jV), degree m. If m<=4, first nonzero component identifies m; set V=−1,U=T, normalize by coefficient of U^m to obtain monic prod(T−j) modp. For constant/fixed degree version with h<=N^(1/4)<=p^(1/4), all elementary symmetric abs of <=4 offsets j<h are <p for large p: product of four <h^4<=p and k<=3 terms O(h³)=o(p). Given known alternating signs, lift coefficients to exact integer polynomial and isolate distinct integer roots in [0,h) by fixed-degree Sturm/bisection using half-integer endpoints and O(logh) steps, polylog bit cost. If m>4, all truncated coefficients vanish; recurse.

For unique ordinary hit, first derivatives suffice: ∂_V G/∂_U G=j modp at U=V=0; j<h<p gives exact offset, and aggregate flag modp^e implies that row truly qualifies. For multiple recovered offsets, group by j; evaluate P_j(a) at corresponding starts modulo p^e by monic univariate multipoint. Sum of degrees across j<h is O(h²) and total evaluation points <=t per level; build all P_j in O(h²), exact tests f_a P_j(a)+c (or +f(a+j) with fixed degree) cost soft-O((h²+t)logp). Multiple ordinary hits may aggregate false e-flags, so final exact checks mandatory. Same worst-case complexity, but sparse-hit blocks need no further splitting. No claim of practical implementation speed.

