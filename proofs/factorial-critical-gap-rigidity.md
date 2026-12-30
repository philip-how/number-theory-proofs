# Critical actual factorial bank: entropy-length rigidity and exact normalized gap depths

2026-12-30 11:31 UTC. Companion to the audited harmonic capacity, annular saturation and exact-depth/lift results. The disjoint-gap lemma below is unconditional; the subsequent almost-all conclusions require the critical global bank hypothesis.

Fix e≥2 and a finite menu of K distinct signed nonzero squarefree shifts c. For all sufficiently large physical indices n, p^e|n!+c implies p>n, p∤c, and at most one label c for each (p,n). Write u=log p, t=log u. Between two labelled physical e-contacts (n,c),(m,d), m>n, define h=m−n and normalized transfer depth
  j=v_p(c P_h(n)−d),   P_h(n)=∏_{n<i≤m} i.
Thus j≥e; for large n the integer is nonzero since P_h(n)>max|c|. This equals v_p(cP_h(n)/d−1). It is a transfer depth, not the contact depth of either endpoint. For a fixed label it is v_p(P_h(n)−1).

## 1. Unconditional disjoint deep-short gap exclusion

In [N,rN] with fixed r>1, X=rN, and α=log u/log X in a fixed compact subinterval of (0,1), set H_e=e u/(log X−log u). Fix an integer j≥e and ε>0. Among *any* pairwise disjoint positive-length intervals [n,m] (interiors disjoint) between labelled physical e-contacts, the number with normalized depth ≥j and h≤(1−ε)(j/e)H_e is o(N/H_e), uniformly as p,N→∞ in the stated compact range. No restriction to equal labels or equal lifted residues across different intervals is needed.

Proof. The divisibility p^j|cP_h(n)−d and |cP_h−d|≤C X^h for fixed C imply h≥j u/log X−O(1/log X). Put G=j u/log X. The negligible endpoint error may be handled by starting the first band at h/G=1−o(1), or at 1−κ/10 with fixed small κ. Partition possible h/G up to (1−ε)/(1−α) into boundedly many intervals [s_l,s_{l+1}] with s_{l+1}−1<α s_l−κ; uniform positive κ and bounded count are possible by choosing small κ and iterating s→min(target,1+αs−2κ). If target is below minimum possible gap there is nothing to count.

For band lower endpoint s and upper endpoint s', put L=floor(sG). Each P_h(n) divisible by L!. For any two transfers of this band, the normalized rational products cP_h/d are both 1 modulo p^j. Their cross-multiplied numerator difference is divisible by p^j and L! (coprime since p>m). Its magnitude is ≤2C² X^{s'G}, strictly less than p^j L! because log L!=(αs+o(1))j u and s'−1<αs−κ. Hence the normalized rational products are literally equal. The elementary binomial lemma gives a prime ℓ≫G logG dividing each actual product: for any block n≥N, h≈G, log binom(n+h,h)≥(1−α+o)h log X; each exact prime power in that binomial ≤X, so if all primes ≤small fixed b h logh then Chebyshev's π bound contradicts the log lower bound. For one block choose such an ℓ, necessarily larger than all fixed |c|,|d| and so dividing the common rational product. Every other block in the band must then contain a multiple of ℓ. Disjoint interiors give disjoint integer sets (n,m], so there are at most X/ℓ=o(N/H_e) blocks. Sum finitely many bands. All errors uniform for fixed j, ε, r, menu, and compact range. This proves the lemma.

## 2. Local span accounting

List all labelled e-contacts in [N,rN] in increasing index, with consecutive gap lengths h_i, depths j_i. Put A=(r−1)N/H_e. For fixed η>0, all but o(A) gaps have h_i≥(1−η)H_e, by §1 with j=e. Let g be total complete consecutive gaps. Then g≤(1+o(1))A (send η→0 after p,N). For fixed θ>0 the number Lθ of gaps h_i>(1+θ)H_e satisfies, for every fixed 0<η<1,
  (θ+η)Lθ ≤ A−(1−η)g+o(A).
Indeed sum lengths ≤(r−1)N, and all non-long gaps except o(A) have length at least (1−η)H_e. Equivalently,
  Lθ≤(A−g+O(η)A+o(A))/(θ+η).
If η is chosen arbitrarily small this controls atypically long gaps by local capacity deficit. Likewise gaps h_i<(1−θ)H_e number o(A).

Fix 1≤k finite and consider transfers from the i-th to the (i+k)-th contact. Denote their total length h_{i,k}=sum of k adjacent lengths and normalized depth j_{i,k}. For any fixed θ>0, the number of these with |h_{i,k}/H_e−k|>θ is at most k times the number of adjacent gaps with |h_i/H_e−1|>θ/k. Moreover all but that exceptional set have depth ≤ke, upon choosing θ<1/e (or a smaller tolerance). In fact divide k-step intervals by starting contact ordinal modulo k; each family has disjoint interiors. Apply §1 for j=ke+1 and choose ε small that k+θ<(1−ε)(ke+1)/e. Then only o(A) of these short k-step intervals can have depth≥ke+1. For k=1, depth≥e is automatic, so all but the atypically long gaps and o(A) others have exact normalized depth e. (For k>1 no lower bound stronger than e is claimed.)

## 3. Critical global hypothesis and harmonic typicality

Let W be the union bank of actual physical e-owners, w_p=t²/u and B(T)=sum_{p∈W,0<t≤T} w_p. Assume all K fixed shifts eventually fail e-power-freeness and limsup B(T)/T=Ke/(2−log3). Previous audited annular saturation states B(T)/T tends to that critical constant and, for fixed 1<a<b<3, d_e=((b−1)²−(a−1)²)/(2e), actual labelled contact harmonic mass on [u^a,u^b] is (d_e+o(1))w_p in weighted measure. That means for each δ>0 exceptional primes (deviation >δw_p) with t≤T have total weight o(T).

List the labelled contacts in this annulus in order. For each fixed k≥1, define k-step transfer between the i-th and (i+k)-th when both exist; give it weight 1/n_i. For each θ>0, weighted almost all p have the following properties (in the same weighted sense):
* Total transfer harmonic mass is (d_e+o(1))w_p.
* Transfers for which
  |h_{i,k}(log n_i−log u)/(e u)−k|>θ
  have total harmonic mass o(w_p).
* Those with normalized depth >ke have harmonic mass o(w_p). In particular k=1 transfers have exact normalized gap depth e except harmonic mass o(w_p).

Here every o(w_p) in weighted measure means for each fixed δ>0 the set of primes where the indicated exceptional mass exceeds δw_p has combined weight o(T), not a pointwise statement for all p.

Proof. Take a fixed geometric window ratio r>1, partition [u^a,u^b] into disjoint half-open complete windows [N,rN) and one remainder (bounded by last full width). The compact α range is automatic, H_e varies by relative O_r(1/t) from e u/(log N−log u), uniformly within window. Boundary-crossing k-step transfers cost at most k starts before each boundary, and ≤k O_r(t) u^(−a)=o(w_p) harmonic weight. The remainder contacts similarly cost O_r(t/u)=o(w_p) by the uniform fibre bound on its containing complete window. Deleting the last k contacts itself costs at most k u^(−a). Thus total transfer harmonic mass equals contact mass +o(w_p).

For each complete window, write A_i=(r−1)N_i/H_{e,i}, g_i actual consecutive gaps. Uniformly g_i≤(1+o)A_i. Also
  Σ A_i/N_i = [(r−1)/log r]d_e w_p+o(w_p),
by the Riemann sum of (log(rN)−logu)/(eu). Weighted almost all primes have annular mass ≥(d_e−δ0)w_p for any prescribed δ0>0. Since Σ g_i/N_i upper bounds this mass up to o(w_p), the summed positive deficits satisfy
  Σ (A_i−g_i)_+/N_i ≤ [(((r−1)/log r)−1)d_e+δ0+o(1)] w_p.
Uniform o terms remain o(w_p) after summation. Apply §2 to each window, multiply bound by 1/N_i and sum. The harmonic mass of long adjacent gaps, for fixed θ>0, is at most
 [((((r−1)/log r)−1)d_e+δ0+O_r(η)+o(1))/(θ+η)] w_p,
plus boundary error. Short gaps have mass o(w_p). Choose r close enough to 1, η,δ0 small enough in that order, for any desired tolerance. This proves concentration for adjacent lengths measured with local H_e; replacing log X by log n_i changes relative scale by o(1). For k-step lengths the union of adjacent atypical gaps covers at most k starts per bad gap, all contained in the same window so harmonic weights differ by ≤r; the same small-tolerance argument applies with θ/k. Additional o(A_i) exceptions from deep-short exclusion in the modulo-k disjoint families have harmonic sum o(w_p). This proves all statements.

The result upgrades abundant exact-depth rows to near-universal exact-depth *adjacent transfers* and a k-step upper depth bound in a critical saturated bank. It is a necessary structure, not a proof that such a bank cannot exist or that arbitrary singleton owners are rare.


## 4. Stronger staircase bound for actual endpoint depths

Retain critical hypothesis and annulus [u^a,u^b]. For fixed integer j>e, put d=ceil(j/e). If two actual contact endpoints (n,c),(m,d_label) both have depth≥j, then their normalized transfer also has depth≥j: n!=−c modp^j, m!=−d_label modp^j and P_h=m!/n!, so cP_h=d_label modp^j. (Here d, the ordinal spacing parameter, is distinct from d_label.)

For each k=1,…,d−1, j>ke. By §3 the harmonic mass of k-step transfers having both endpoints at least depth j is o(w_p) in weighted measure. Delete all depth≥j contacts that START any such forbidden close pair. The union of deleted contacts has harmonic mass o(w_p), since there are finitely many k. Remaining depth≥j contacts have ordinal spacing at least d in the complete list of e-contacts. Partition this full ordinal list into consecutive groups of d indices. Each group contains at most one remaining depth≥j contact. For harmonic comparison, the monotonic weights 1/n_i have maximum-minus-minimum over each group; summing these differences over disjoint consecutive groups telescopes to at most initial weight ≤u^(−a). For each complete group the sole marked weight is at most the group mean plus that difference; the final partial group costs additionally at most u^(−a). Consequently
  H_{p,j}(a,b) ≤ H_{p,e}(a,b)/ceil(j/e)+o(w_p)
in weighted measure, where 1≤j/e and all parameters fixed. In particular
  H_{p,e}(a,b)−H_{p,e+1}(a,b) ≥ (d_e(a,b)/2−o(1)) w_p
in weighted measure. At least half the critical annular harmonic contacts have actual exact depth e, improving the previous fraction 1/(e+1). For j not divisible by e, staircase 1/ceil(j/e) strictly improves the earlier mass ratio e/j. No assertion for all j simultaneously or growing j is made.

## 5. Global uniqueness and limiting owner-size law at criticality

Under the same critical hypothesis, define I(X)=sum_{n≤X} sum_{c} sum_{p>n:p^e|n!+c} 1/n, omitting finitely many early n as before. The harmonic capacity proof bounds this entire incidence sum (not merely union coverage) by K log X+o(log X), since B(T)/T→C=Ke/(2−log3) and all relative errors are uniform. Eventual non-e-freeness forces the opposite lower bound K log X−O(1). Thus I(X)=K log X+o(log X).

For each labelled row let M(n,c) be its number of exterior depth≥e owners. Eventually M≥1, so sum_{n≤X,c} (M(n,c)−1)/n=o(log X). In particular row-label pairs with two or more such owners have combined harmonic mass o(log X), and their entire incidences also have mass o(log X), since for integer M≥2, M≤2(M−1). For each fixed menu label separately, almost every n in logarithmic density therefore has exactly one exterior depth≥e prime owner. This is a conditional result at the union bank's critical size.

More precisely for x=log X and every actual physical incidence (n,c,p) with n≤X, define scaled coordinates
  y=log n/x,  α=loglog p/log n.
Give each incidence mass 1/(K x n). The resulting finite measures converge weakly to probability on [0,1]×[1/3,1] with density
  dy * [(1−α)/((2−log3) α²)] dα.
In particular, for fixed intervals [y0,y1]⊂[0,1] and [α0,α1]⊂[1/3,1], the asymptotic total normalized harmonic mass is
  (y1−y0)/(2−log3) * [−1/α−logα]_{α0}^{α1}.
Since multiply-owned row-label incidences are negligible, this is equally the joint law of log n/log X and loglog p/log n for the unique owner on almost every row-label in logarithmic density. This aggregate distribution across the menu does not assert that each label separately has the same law.

Proof of convergence. Use temporary variables s=t/x (t=loglog p) and β=log n/t for t>0. The finitely many primes with t≤0 only have finitely many physical indices and negligible normalized mass. For any rectangle [s0,s1]×[a,b] with 0<s0<s1 and 1<a<b<3, s1 b<1, all actual incidences in the rectangle are inside n≤X. Annular saturation shows that, for every fixed δ>0, all but primes of total weight o(x) in t≤s1x have annular harmonic mass between (d_e(a,b)−δ)w_p and (d_e(a,b)+δ)w_p. The uniform upper bound O(w_p) handles exceptions. Thus summing over t∈[s0x,s1x] and taking δ→0 gives incidence mass divided by Kx converging to
  (C/K)(s1−s0)d_e(a,b)
  = ∫_{s0}^{s1}∫_a^b (C/(Ke))(β−1) dβ ds .
Potential boundary atoms t=s0x,s1x have weight o(x): B(T)/T→C ensures each such jump is o(x). Annular endpoint row weights can similarly be discarded using at most one per p,label and 1/n=o(w_p) uniformly on compact a>1. So half-open rectangles also converge.

The target measure on D={0<s<1,1<β<3,sβ<1} with this continuous density has total mass
  (C/(Ke))∫_1^3 (β−1)/β dβ = (C/(Ke))(2−log3)=1.
Finite disjoint interior rectangles can exhaust its mass arbitrarily closely (e.g. fine rational grids avoiding the boundary); all corresponding empirical masses converge. Since total empirical mass tends to 1 by I(X), the complementary mass is arbitrarily small. This proves weak convergence on D and excludes any persistent mass at boundaries or outside the domain. Finally transformation y=sβ, α=1/β has Jacobian magnitude 1/α (ds dβ=dy dα/α), therefore (β−1) ds dβ=(1−α)/α² dy dα, proving the stated independent marginal densities. Continuous test functions on compact transformed interior rectangles and negligible complement justify pushforward, and target rectangle boundaries have zero mass.

This gives a precise necessary owner-scale distribution under exact critical saturation, alongside near-universal singleton uniqueness. None of these conclusions presently contradicts the existence of a larger or even critical actual bank.

Research note prepared with AI assistance; independently checked in two stages. These are partial and conditional results, not a resolution of Erdős #1102.
