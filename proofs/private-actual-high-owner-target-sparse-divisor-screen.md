# Sparse-divisor screens for actual private target orders beyond the 3/2 rank barrier

*AI-assisted research note, independently checked by another AI pass.*

1 January 2027. Unconditional fixed independent dyadic shifts, actual first-power contacts (thus every ordinary or common-W squareowner). Prime exponent r∈[X,2X], fixed odd C>1, A=−2, N_r=2^r+C. Private means Q_p=ord_{F_p^*/<C>}(A)=r. Then true native D_p=ord_p(A)=r f_p with f_p=ord_p(C), and intrinsic Q_p determines r uniquely for every candidate prime. These are target-order profile exclusions, not arbitrary high-rank owner rarity.

## 1. General reciprocal-divisor catalogue incidence

Fix log-height bound log p≥Z≥log X (p>X automatically in private branch). For any finite set F of positive possible target orders f, summing log |C^f−1|≤f log C over f∈F counts all candidate primes with such f. Each p≥expZ contributes ≥Z and determines at most one r, so the total number of actual prime rows hit by any such private first-power contact is
 O_C(Z^(−1) Σ_{f∈F} f).                                   (1)
No bound on p from above; no ordinary or lifted-order assumption. The candidate p count may generously include p not actually supporting the row.

Take F consisting of f≤H divisible by some integer s≥G belonging to a catalogue S. Then, writing R=Σ_{s∈S,s≥G}1/s,
 #F≤Σ_{s≥G,s∈S} floor(H/s)≤H R,   Σ_{f∈F} f≤H² R.
Thus on the full prime bank, every such contact is absent outside o(X/logX) rows whenever
 H² R log X/(X Z)→0.                                     (2)
This is an actual intrinsic target-order criterion; in a sparse anchor prime bank of size ≫X/(φ(L)logX), simply replace (2) by H² R φ(L)logX/(X Z)→0.

## 2. Log-smooth components: power gain in private height/rank

Fix A0≥1 (smoothness parameter, unrelated to signed base A), y=(log X)^{A0}, and α,γ>0. Write s_y(f) for the full y-smooth part of f. On a relative-density-one set of prime rows, there is no private contact with
 f_p≤X^α,   s_y(f_p)≥X^γ,   log p≥X^δ
whenever fixed δ∈(0,1) and
 2α−γ/A0 < 1+δ.                                          (3)
For purely polynomial height or unrestricted height with p>X, replace logp≥X^δ by automatic logp≥logX and replace RHS in (3) by 1. These bounds hold simultaneously on any fixed finite menu of strict parameters by union.

Proof. For fixed 0<t<1/A0, Rankin's trick gives
 Σ_{s≥X^γ, s y-smooth}1/s ≤ X^(−tγ) ∏_{ell≤y prime}(1−ell^{−1+t})^−1
 = X^(−tγ+o(1)).
Indeed the logarithm of the product is O_t(Σ_{ell≤y}ell^{−1+t})=O_t(y^t)=O((log X)^{A0 t})=o(log X), with finitely small primes absorbed. Let t tend to 1/A0 by choosing it fixed sufficiently close for the strict margin in (3). Apply (2). No analytic smooth-prime supply is needed.

In particular for any fixed B>1, actual private p≤X^B has f≤p/r≤X^(B−1). On density-one prime rows such p cannot have s_y(f)≥X^γ if 2(B−1)−γ/A0<1, equivalently γ>A0(2B−3) (strict margin). At the critical polynomial rank f=X^(1/2+o(1)), the whole log-smooth component is X^o(1) in the density-tail sense: for every fixed γ>0, choose α>1/2 with 2α−γ/A0<1, and delete its exceptional rows. This imposes genuine roughness of the target order at the first possible private rank.

If f itself is y-smooth, a direct weighted smooth sum improves the small-f bookkeeping: for fixed σ>max(0,1−1/A0), Rankin gives
 Σ_{f≤H,y-smooth} f
  ≤H^(1+σ) ∏_{ell≤y}(1−ell^(−σ))^−1
  = H^(1+σ) X^o(1).
For H=X^α choose σ close to 1−1/A0 (positive small for A0=1). Thus the whole fully smooth target-order branch with f≤X^α is absent density-one whenever
 α(2−1/A0)<1+δ
(at logheight ≥X^δ), or <1 without additional height assumption. In particular at y=log X, every private contact p≤X^(2−ε) whose entire target order is log-smooth is excluded for any fixed ε>0. This extends the generic p≥X^(3/2−ε) first-power private cutoff in this smooth-order sector, independent of native status. The remaining rough target-order branch is unrestricted.

## 3. Stretched-smooth component improves the critical scale by a subpower factor

Write L=log X, choose fixed 0<a<1, y=exp(L^a), γ>0. Suppose s_y(f)≥X^γ and
 f≤sqrt(X) exp(c L^(1−a) log L)
for any fixed c<γ(1−a)/2. Such actual private contacts are absent on density-one prime rows (even without logheight assumption beyond p>X).

Choose fixed small ε'>0 so 2c<γ(1−a−ε'), and t=(1−a−ε')L^(−a)log L. Then for sufficiently large X, 0<t<1/2. The log Euler product ∏_{ell≤y}(1−ell^{−1+t})^−1 is o(L^(1−a)log L). For the main sum use the elementary bound over ALL integers m≤y:
 Σ m^(−1+t) ≤1+(y^t−1)/t.
This crude estimate gives y^t/t= L^(1−a−ε')/( (1−a−ε')L^(−a)logL)=O(L^(1−ε')/logL), which is not always small enough. Instead use Chebyshev π(v)≪v/log v and partial summation over primes to obtain
 Σ_{ell≤y}ell^(−1+t) ≪ loglog y + y^t/(t log y);
e.g. after u=log v split ∫_log2^logy exp(tu)/u du at 1/t, then at half of upper interval and use geometric tail on the top half. This yields O(log L+L^(1−a−ε')/log L)=o(L^(1−a)logL). The quadratic and higher Euler terms are uniformly bounded because −2+2t≤−1.5 for large X. Hence reciprocal smooth tail ≥X^γ is at most
 exp(−(γ(1−a−ε')+o(1)) L^(1−a)logL).
Plug H as above and Z=log X in (2); relative exceptions decay as exp((2c−γ(1−a−ε')+o(1))L^(1−a)logL)=o(1). Thus in profiles where much of the private target order is already moderately friable, the critical f≈sqrt X barrier improves by a growing subpower factor, even for common-W.

## 4. Large perfect-power component

For any fixed k≥2 and G=X^γ, the catalogue of k-th powers gives Σ_{v^k≥G}1/v^k≪G^(−(1−1/k)). Consequently private contacts with f≤X^α and divisible by an integer k-th power ≥X^γ are absent density-one whenever
 2α−γ(1−1/k) <1+δ
(at logheight ≥X^δ; or RHS 1 without extra height). If f itself is a k-th power, simply Σ_{f≤H}f=O(H^(1+1/k)), giving cutoff α<k/(k+1) with no extra height, or α(1+1/k)<1+δ with extra height. Thus all private contacts of height p≤X^(2−1/(k+1)−ε) and exact perfect-power target order f are excluded, valid at all native levels.

The catalogue criterion can intersect fixed finite such restrictions. It does not imply every large private order has a large smooth/power component; indeed the unrestricted rough squarefree-like bank remains possible. No fixed-shift squarefree-infinitude claim.
