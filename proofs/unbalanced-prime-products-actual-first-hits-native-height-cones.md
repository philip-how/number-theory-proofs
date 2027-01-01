# Dominant-prime-factor banks force actual private squareowners into new first-hit sectors

1 January 2027. Direct fixed +3 owner theorem, not merely inherited-profile exclusion. For balanced or unbalanced distinct-factor exponent products, all nontrivial ordinary private actual squareowners have tame quotient order near the geometric mean exponent and are true first positive hits. If the exponent has one polynomially dominant prime factor, every actual common-native owner whose private gcd includes that factor is likewise a true first positive hit; the remaining private native branch must live entirely on small-factor fibres, with a large target-order floor. No assumption on native sparsity, ABC, or eventual nonsquarefreeness.

## 1. Setup and elementary inventory

Fix k≥2 and fixed exponents 0<a_1≤...≤a_k. For each i choose a fixed interval (X_i,L_i X_i], X_i=X^{a_i}, with prime sets P_i pairwise disjoint (take disjoint scaled intervals for equal exponents). Let M_i≍ X_i/log X, M=∏M_i≍N/(log X)^k, N=∏X_i. Thus the actual n=∏r_i lie in (N, LN], L=∏L_i fixed. Fix a nonempty subset I of private factors with t=|I|; G=∏_{i∈I}X_i, b=k−t. For an actual p²|2^n+3, p>3, put d=ord_p(2), D=ord_{p²}(2), g=gcd(d,n)=∏_{i∈I}r_i, f=d/g=ord_p(−3). No exclusion of p dividing n is required: p cannot equal an included prime because d|p−1, but can be in the residual tuple. The actual lifted residue modulo D used below remains valid even in this case. Since d=g f and d|p−1, g f<p, so p>G. For every f, all possible p divide primitive Φ_f(−3), hence by elementary log size there are O(φ(f)/log X)=O(f/log X) such p. Each p and f determines g=d/f uniquely, hence determines the actual included prime tuple, if it exists. Also f≥3 for p>3; the impossible very small f do not matter.

For any candidate p, all exponents satisfying p²|2^n+3 are a single residue modulo D. Since g|D and n=g m, all residual m in the given stratum lie in a single residue modulo D/g; this is true even if p divides m. The residual products m are distinct integers of size ≍N/G. Consequently their number is at most O(Ng/(GD)+1), uniformly, with g/G bounded by a fixed constant.

## 2. All actual ordinary private squareowners

Call ordinary when D=d p. Then D/g=f p>G f². For all candidate p with f≤H, the total incidence across the whole bank in this fixed private stratum is at most
   O( sum_{f≤H} (f/log X) [N/(G² f²)+1] )
   ≪ N log(2H)/(G² log X) + H²/log X.
For H polynomial in X, divide by M to obtain
   O( (log X)^k/G² + H² (log X)^(k−1)/N ).
Since G≥X^{a_1}, take any H=o(sqrt(N)/(log X)^((k−1)/2)). On density-one target rows, all ordinary private squareowners have f>H, simultaneously over the finitely many nonempty I. For example H=sqrt(N)/(log X)^k works. Then D≥g² f²>N (indeed D/(LN)→∞). Therefore the actual n is the *first positive* square-contact of every such ordinary private p: no smaller positive exponent can be congruent to n modulo D. Moreover each such p owns at most one target row in the entire bank. This is genuinely divisor-new and excludes all recurrence from arbitrary smaller positive exponent, not only proper divisors of n. It requires no prior inheritance estimates.

## 3. Dominant-factor common-native branch

Now assume a_k>∑_{i<k}a_i, so the largest prime factor r_k is polynomially dominant. Consider common-native actual squareowner p with D=d (actual squarecontact forces −3 to be native at p too). If k∈I, then G≥X_k≫sqrt(N) by a fixed power. The same one-class residual integer spacing gives incidence for f≤H at most
   O( sum_{f≤H} (f/log X) [N/(G f)+1] )
   ≪ (N/G)H/log X + H²/log X.
Relative to M this is
   O( H (log X)^(k−1)/G + H² (log X)^(k−1)/N ).
Thus any H=o(sqrt(N)/(log X)^((k−1)/2)) again removes all such low-order occurrences density-one; the first term has a fixed power saving. For H=sqrt(N)/(log X)^k, d=g f>G H≫LN. Every remaining common-native p in a private stratum containing the largest factor must therefore be a true first positive square-contact, and owns at most one target row. This includes g=n (all factors), with no residual variable, where the same generous bound applies.

## 4. Remaining native private strata, dominant prime not included

If I is nonempty and k∉I, then G≤∏_{i<k}X_i≪X_k^{1−δ} for fixed δ>0. For any f≤H≤X_k^{1−δ/2}, fix residual primes other than r_k, whose product u must be coprime to f because gcd(n/g,f)=1 by definition g=gcd(n,d). The actual phase of n/g modulo f is a reduced residue (also because gcd(m,f)=1). Thus r_k lies in one reduced residue modulo f. Brun–Titchmarsh gives at most O(M_k/φ(f)) possibilities uniformly, since f≤X_k^{1−δ/2}. Multiply by the remaining free residual tuple counts to get at most O((∏_{i∉I}M_i)/φ(f)) residual possibilities per candidate p. Summing f≤H with primitive candidate budget O(φ(f)/logX) gives relative bad-row bound
   O( H/[log X ∏_{i∈I}M_i] ) ≪ H (log X)^(t−1)/G.
Consequently all surviving small-factor-only private native owners on density-one rows have
   f > H_I = G/[(log X)^(t−1) w(X)]
for any slowly growing positive w(X)→∞ (e.g. w=loglogX), and d≥g f≫G²/[(log X)^(t−1)w]. This is an actual new-owner rank floor, not an inheritance or sparsity assumption. For t=1 the floor is f>X_i/w, independent of the number of other small factors. As I contains no largest factor, the needed modulus range is valid automatically.

A fixed such p can only recur on target rows with the identical private subset tuple: if p² owns n,n', both satisfy n≡n' mod d, hence gcd(d,n)=gcd(d,n')=g exactly. Within that smaller-factor fibre, n/g is in one class modulo f; integer spacing implies the number of rows it can ever own is O(N/(G f)+1), thus at most O(N (log X)^(t−1)w/G²+1). No possible recurrence between different values of any included prime.

## 5. Resulting genuine new-owner dichotomy

For any fixed dominant-factor product bank, on density-one actual exponent rows every squareowner belongs to one of the following:
(a) reciprocal/bilateral (g=1; no assertion);
(b) a true first positive contact, for every ordinary private or every common-native owner including the dominant factor;
(c) common-native private confined to an identical smaller-factor fibre, with the order and capacity floor in section 4.
First-hit owners cannot recur from ANY earlier positive row, and are distinct across the entire target bank. This substantially restricts genuine divisor-new owners, not merely inheritance from particular old factors. For unbalanced semiprimes A>2, combine the exact prior all-inheritance exclusion note with this dichotomy: all actual owners (if any) on the 1−η fixed-seed AP bank are divisor-new and ordinary private or dominant-factor native private must be first positive, while the native smaller-factor branch has f>X/w and per-owner capacity O(Z w/X+1). Reciprocal and small-factor-only native first contacts/repeats remain possible. No fixed-shift squarefree-infinitude theorem asserted.

## Part II: Global ordinary rank gap and native recurrence height cones

1 January 2027. Extends the balanced global first-positive-hit theorem ([previous proof](balanced-ordinary-square-first-hit-rank-gap.md)) to arbitrary fixed polynomially unbalanced prime-product banks, with logarithmic endpoint rather than a fixed power loss. Independent elementary direct wide-period count, avoiding any two-prime product sieve or deletion of owner p dividing the exponent. Also gives pointwise-in-rank upper height restrictions on all surviving recurrent native owners, stronger for small-factor private strata. No ABC or native sparsity.

## 1. Notation and support inventory

Use fixed k≥2, X_i=X^{a_i} positive fixed a_i, mutually disjoint prime sets in (X_i,L_i X_i], and distinct-product bank n=∏r_i, r_i from P_i. Write N=∏X_i, M_i≍X_i/logX, M=∏M_i≍N/log^k X and n∈(N,LN]. All implied constants can depend on fixed parameters. For actual owner p²|2^n+3, p>3, put d=ord_p(2), D=ord_{p²}(2); ordinary means D=d p, native means D=d. Actual tame contact makes −3∈<2> modulo p. Use the earlier unconditional two-base rank collision inventory (already proved in the notes by a square grid of (2,−3) powers):
    Σ_{support p: d≤T} log p ≪ T^(3/2).
Here support means −3∈<2> mod p, so both bases lie in a subgroup of order d. In particular #support at d~T ≪T^(3/2)/log T since p>d. Weighted ordinary-period tail Σ_{p,d≥T}1/(d p) ≪ T^(−1/2)/log(2T) follows dyadically. For fixed g stratum, f=d/g=ord_p(−3), primitive Φ_f(-3) gives separate support mass Σ_{p:ord_p(-3)=f} logp≪φ(f).

## 2. Global ordinary rank gap and exact first hits

Set h=X^{δ} for fixed 0<δ<min_i a_i/2. For D≤h each input prime exceeds D, and p≤D also below every prime, so the actual phase is reduced modulo D. Fix all factors except the one with largest X_i. Ordinary Brun–Titchmarsh for that last prime in the required reduced residue modulo D gives at most O(M/φ(D)) rows per p, constants independent of D≤h. Summing d≥G0(X)→∞ with the ordinary dyadic support tail (φ(D)=φ(d)(p−1), d<p) makes these incidences o(M).

For D>h and d≤X^{δ/3}, necessarily p> X^{2δ/3}, so at most O(X^{δ/2}/log X) candidate p by the rank collision inventory. Numerical n spacing in their single square phase modulo D gives at most O(N/h+1) rows each, combined o(M).
For D>h and d>X^{δ/3}, the total incidence across all d≤H is at most
    O(H^(3/2)/log(2H)) + O(N Σ_{p:d>X^{δ/3}} 1/(d p))
      ≪ H^(3/2)/log(2H) + N X^(−δ/6)/log X.
The first term uses dyadic rank collision and integer n spacing, the second its ordinary summable tail. This works regardless of gcd(n,D), so no deletion of possible p|n or private gcd necessary. Thus any H=o(N^(2/3)/(log X)^(2(k−1)/3)) of polynomial size removes all moderate-rank ordinary squareowners outside d<G0, since H^(3/2)/log H=o(M). For example choose
    H = N^(2/3)/[(log X)^(2(k−1)/3) w(X)]
for any slowly growing w→∞.
On density-one rows every ordinary owner satisfies d<G0 or p>d>H. In the second case D=d p>H²≫LN so that owner is a true FIRST positive square contact at the actual n, unique across the whole bank. This logarithmic endpoint also improves the balanced version. Combining with the dominant-prime product first-hit theorem (Part I) for nonempty private gcd gives the additional larger order bound d>g sqrt(N)/[(log X)^((k−1)/2)w(X)] when g is large.

## 3. Fixed seed AP removes the bounded ordinary recurrence bank uniformly

The prior balanced seed AP proof (see [balanced ordinary rank gap](balanced-ordinary-square-first-hit-rank-gap.md)) adapts directly, replacing the low-D two-prime product sieve by the preceding one-largest-prime BT for D≤h. For any fixed Y, L0=lcm_{5≤p≤Y}ord_{p²}(2), take all factors r_i≡1 modL0. Then n≡1 modL0, seed N_1=5 forces no squareowner p≤Y. In fixed AP the large-period o(M) deletion remains relative o. Low D≤h compatible actual phase requires n≡1 modG0'=gcd(L0,D), so tame ratio −3/2 has order e|d/gcd(d,L0). The conditional BT count per p relative to restricted M is at most O(φ(G0')/φ(D))≤O(1/[φ(e)(p−1)]), with constants independent of fixed L0 for X sufficiently large. (The prior 8235 proof checks this elementary totient inequality.) For p>Y, p∤L0 because all prime factors of ord_{q²}(2), q≤Y, are ≤Y. Its tail over p>Y is globally summable, by the prior reduced ratio-order rank collision inventory. Thus for every η>0 choose and freeze Y,L0 giving at least 1−η relative proportion of AP rows with every ordinary squareowner a true first hit, and all such owners have d,p>H from section 2 (the low d<G0 remaining candidates are removed by the summable tail). Native common-W remains uncontrolled, no squarefree conclusion.

## 4. Native recurrence height cone, all private statuses

For native owner p, D=d. To be a repeat from any earlier positive exponent at actual n, necessarily d<n≤LN. Conversely d>LN guarantees first hit. For every dyad T≤d<2T≤2LN the rank support logmass is O(T^(3/2)). If log p≥sqrt(d) K(X), there are O(T/K(X)) candidates. Each can own at most O(N/T+1)≤O_L(N/T) target rows by integer spacing. Relative to M we get O(log^k X/K(X)) per dyad. Sum O(log X) dyads: for any slowly growing w(X)→∞, on density-one rows every actual native owner of period d≤LN satisfies
    log p < sqrt(d) (log X)^(k+1) w(X).
No assumption on g or whether p|n. In particular all actual native squareowners of height log p>sqrt(n)(log X)^(k+1)w (up to fixed factors) must be true first hits. Under eventual nonsquarefreeness, such macroscopic-height owners cannot supply repeats.

For nonempty private gcd g=d/f with included scale G, an improved cone uses primitive Φ_f(-3) budget instead. On each f dyad F≤f<2F, support mass O(F²). Among candidates whose actual d≤LN, one has F≪N/G. If log p≥(f/G) K(X), candidate count O(G F/K(X)); p,f determine exact included tuple. Residual m=n/g belongs to one residue modulo f; integer spacing gives O(N/(G F)+1)≪_L N/(G F) rows each, hence same O(N/K(X)) incidence per dyad. Summing gives on density-one rows every private native owner of period d≤LN satisfies the stronger joint bound
    log p < min(sqrt(d), f/G) (log X)^(k+1) w(X).
Here and above w may absorb any fixed constants; the displayed strict threshold is justified by taking w→∞ before the fixed implicit estimates. In particular a first hit is forced whenever p exceeds either height cone.

If additionally the largest polynomially dominant factor is excluded from g, let t count included smaller factors and fix a constant δ>0 with G≤X_k^{1−δ}. For f≤X_k^{1−δ/2}, fix all residual factors but r_k, use one reduced residue modulo f, BT gives O(∏_{i∉I}M_i/φ(f)) residual possibilities per native p. For logp≥(f/G) K_t, primitive mass per f gives O(φ(f) G/(f K_t)) candidates. Relative weighted bad incidence over all f≤X_k^{1−δ/2} is
    O(  G/(K_t ∏_{i∈I}M_i) Σ_{f≤X_k^{1−δ/2}}1/f )
      ≪ (log X)^(t+1)/K_t.
Thus on density-one rows all actual native owners in this stratum and rank range satisfy
    log p < (f/G) (log X)^(t+1) w(X),
including first hits (although this region generally permits recurrence). This tightens the earlier exponent k+1 to t+1. For f≍G up to log powers, owner height is polylogarithmic in X, a genuine actual-owner restriction without any old-contact assumption. Joint lower f>G/(log^(t−1)X·w) comes from Part I.

## 5. Scope

These direct constraints isolate ordinary and high-height native owners as first hits, and put all other native recurrence into low native height/rank cones. They do not prove that arbitrary divisor-new or first-hit owners fail to cover the row bank, nor that the remaining native palette is sparse. In particular no squarefree-infinitude or fixed +3 closure is inferred.
