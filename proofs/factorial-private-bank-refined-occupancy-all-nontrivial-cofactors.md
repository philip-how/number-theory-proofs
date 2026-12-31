# Refined smooth occupancy and removal of adequate-cofactor threshold

Companion to the [stretched-exponential private-bank theorem](factorial-private-power-banks-harper-stretched-exponential.md). Same fixed c, prime menu L, m=#L,d*=max(ℓ−1), b=4m d*, fixed δ>0, τ=δ/(1−2δ)<min(1/6,1/(2K_H),1/(16m d*²+2)), with K_H Harper's absolute smoothness threshold. Same twisted Kummer inventory, fixed-core occupancy, smooth-label BV input and conflict graph. Two refinements: larger rank exponent using smooth-divisor occupancy, and a new small-cofactor construction covering every actual owner with normalized U>1, albeit without an exterior-to-n prime guarantee for the low cofactor regime. No singleton exclusion.

## 1. Optimal BV bandwidth in the audited theorem

Let x=L0, y=n^(1−2δ), T the number of labels, as there. Replace W=x^(1/3) by
   W=floor(sqrt T/(log(2x))^5).
Since T≍Ψ(5x/4,y)≍Ψ(7x/4,y), W≤sqrt Ψ at both fixed endpoints for large n. Harper Theorem 1 (max-a, arXiv:1208.5992) applies with the same y≥log^(K_H) z check. Its error √Ψ W (log z)^(7/2) is O(T/(log x)^(3/2))=o(T) at either endpoint, and the other terms o(T) (choose log-power version with fixed A≥2). Weighting each error by log q≤log x gives o(T log x). For each side, n<q≤W prime divisibility mass is now at most T log W+o(T log x)≤(.5+o(1))T log x, since T≤x. Every large-core member lacking a prime q>W with ℓ∤v_q(a) spends at least (b/d*)log x of this budget, so bad fraction ≤1/(8m)+o(1) per menu prime. There remain ≥T joint candidates after the finite union and negligible small-core labels. Each selected q is exterior relative to y because the original residues n-rough, and the residue classes in Harper are q-units (q>n>y).

With the original crude outdegree bound O_L(x/W+1), the conflict independent set has rank ≫T W/x, giving uniformly
   rank ≥ x^(1/2−3τ/2−o(1))
from T≥x^(1−τ−o(1)). This already improves the previous x^(1/3−τ) estimate.

## 2. Sharper smooth-label occupancy at stretched-exponential x

For a prime q>y and a specified nonzero residue class, every y-smooth central label t≤2x in this class has a y-smooth divisor d in [D,Dy], D=max(1,2x/q), with t/d≤q. Indeed if D=1 use d=1; otherwise t≥5x/4>D for q>2. Accumulate prime occurrences from t until their product first reaches D; overshoot at most y, yielding the desired divisor. Since q∤d, the integer k=t/d is prescribed modulo q, and 1≤k≤q gives at most one k per d. Therefore the class count is bounded by Ψ(Dy,y). For q>W and q>y it is at most
   Ψ((2x/W+1)y,y).
For the residue bank, each q imposes at most one class per side, so the outdegree is O_L of this bound, rather than O_L(x/W+1).

Suppose log x≥n^{δ'} for any fixed δ'>0 (with δ'≤δ; in particular x≈exp(n^δ) at the adaptive cap). Write τ_x=loglog x/log y, so τ_x≤τ+o(1) and is bounded away from zero. The Hildebrand–Tenenbaum survey Corollaries 1.3,1.7 and (1.26), as cited in the Harper parent note, give uniformly
  Ψ(x,y)=x^(1−τ_x+o(1)), T≍Ψ(x,y).
Indeed log(Ψ/x)/log x=−(1+o(1))(log u)/log y=−τ_x+o(1), with u=log x/log y tending to infinity and u≤y^(1−ε) by fixed margin. The fixed-ratio label interval count follows from the saddle α(x,y)≥1−τ−o(1). Then log W=(1−τ_x+o(1))log x/2, and W≫y. Put z=(2x/W+1)y. Since log y=o(log x), log z=((1+τ_x)/2+o(1))log x and loglog z/log y=τ_x+o(1). The same smooth count bound gives
   Ψ(z,y)=x^((1−τ_x)(1+τ_x)/2+o(1)).
The conflict independent-set bound now yields joint rank
   ≥ x^((1−τ_x)^2/2−o(1)) ≥ x^((1−τ)^2/2−o(1)).
At x≈exp(n^δ) this is exp(((1−τ)^2/2−o(1)) n^δ), stronger than the frozen parent. This is merely an outdegree refinement; all actual owner and character hypotheses unchanged.

## 3. Small-cofactor retained divisor, without log(N/P)>K n

The parent adequate-cofactor condition can be dropped when U=(n!+c)/(P|c|)>1. Write C=n!/|c|, s=sign c and J=log U. Since U=(C+s)/P is n-rough for all large n (C divisible by every q≤n, P prime square >n²), U>1 implies J≥log(n+1)→∞. If J exceeds K' n for a sufficiently large fixed K', use the audited adequate theorem and §1–2. It remains to give a construction uniform for log n≤J≤K' n. Here the actual owner is necessarily enormous, P=(C+s)/U≫exp(J^δ). Use the scale J in place of n for the smooth test:
   y=J^(1−2δ), H1=exp(J^δ), Htar=log(C/P)+log H1=J+J^δ+o(1).
We seek a retained divisor C' of C supported **only on primes q≤y** with log C'∈(Htar−log 2,Htar]. Thus B=C/C' is an actual co-divisor and x=P/B=PC'/C∈(H1/2,H1]. The difference from the parent construction is that primes y<q≤n are not retained; canonical members are y-rough rather than n-rough.

Reserve in C' 2 floor(log(2H1)/log q)+3 occurrences at each q≤y. This is possible: v_q(C)≥floor(n/q)−O_c(1)≥J^(2δ)/K'−O_c(1), dominating O(J^δ). Reserve log mass O(y)+O(π(y)log H1)=o(J). In particular all menu primes have depth ≥3 after label division, and 2-adic valuation can be made much larger. Set β=min(1/8,log 2/(4K'))>0. Initially retain floor(β Htar/log 2) powers of 2; this exceeds its reserve and stays below v₂(C) for large n, since Htar≤(K'+o(1)) n. At the other fixed primes dividing M keep only mandatory reserves. Their mass is o(J).

On the odd primes q≤y coprime to M, each reduced class a mod M has available factorial log mass ≫J. Indeed just the first-level copies floor(n/q) have log mass (n/φ(M))log y+O_M(n)−O(y), by fixed-modulus Mertens and Chebyshev; this is ≫J for J≤K'n and y→∞. Removing the fixed c costs only O_c(1), and these copies already suffice for the mandatory reserves. No more precise capacity asymptotic is needed. Allocate residual mass Htar minus the chosen fixed-prime mass equally to the φ(M) reduced classes; each target ≍J exceeds mandatory o(J) and lies below capacity. Greedily retain available occurrences to first reach each class target, with overshoot O_M(log y). Remove enough retained 2 powers to place total log C' in the target factor-two interval, preserving β Htar/log 2−O(log y) powers and all mandatory reserves.

Thus H=log C'∼J. For every odd ℓ∈L, the unique-root-prime factorial mass in C' on q≠ℓ, q not≡1 modℓ is at least
  [β+(1−β)(ℓ−2)/(ℓ−1)+o(1)] H > H/ℓ,
where the 2-coordinate contributes βH and the odd reduced classes contribute the stated fraction. This suffices for the same-core odd occupancy proof. For ℓ=2, the weight at2 is asymptotic to β>0 and the sign-vector weight loss 2Σ_(q≤y)floor(log(2x)/log q) log q =O(π(y)log H1)=o(J)=o(H), so the same Gram proof gives even O(1) labels per squarefree core.

All y-smooth central labels t are divisors of C' preserving at least one copy of every q≤y and depth three at all menu primes. The identities Pv_t=F_t(Bt−P)+s, Pw_t=F_t(2P−Bt)−s hold unchanged from the actual quotient, and v,w positive as C'/x≈U→∞. Both are y-rough. At every small prime q≤y their local ℓ-classes are the common twist ±s/P; no condition at y<q≤n is needed for the principal-bin sieve, since test prime ideals have norm≤y. In the retained-base setting the whole C' is y-smooth, so for every rational q>y the congruence t v_t=tU−C' or t w_t=2C'−tU imposes at most one nonzero residue class (q∤C' and q>2); all y-smooth labels are q-units. Thus the private-bank Harper proof needs only replace n by J in scale estimates and n by y in the exterior-small-mass lower cutoff. Candidate cores are still bounded by x^b, and k~2db log x/log y≪J^δ/log J≪y/log y; count x^(2dbτ+o) unchanged. The primary Harper range y≥log^(K_H) x and HT local ratio are identical in this scale, with x≈exp(J^δ). The smooth test support and finite character conductor estimates are unchanged. The sharper occupancy §2 now applies because log x~J^δ≫log y, with τ_x→τ. Consequently the joint selected bank has rank
   ≥ exp(((1−τ)^2/2−o(1)) J^δ)
simultaneously modulo every exponent supported on L.

This low-cofactor extension chooses private primes q>W=√T/log^5 x, all >y, but they need not exceed the original n when J is small. No exterior-to-n, or independence modulo all carries, is asserted here. It gives growing joint global classes at every actual owner with U>1, including when J≈log n. At U=1 the normalized cofactor has no positive canonical complement of this type (and c<0 normalized square case is impossible by mod4 anyway); the theorem deliberately makes no claim there. Combining regimes gives pointwise rank ≥exp(c_L min{log P,(min(n,log U))^δ}) for every nontrivial normalized cofactor actual owner, with suitable fixed positive c_L and sufficiently large n, independent of owner height. The log P cap is essential at polynomial-height owners; the original full-bank polynomial result is stronger there. Furthermore the U=1 case can occur only on a density-zero set of rows: it implies (|c|p)^2=|c| n!+s|c|², a fixed-multiplier fixed-shift square equation. The existing signed square fibre bound (factorial-signed-near-square-cofactor-power-gaps.md or its growing-kernel formulation with fixed coefficients) gives polylogarithmically many eligible rows per dyad. Thus on density-one rows the stated nontrivial-cofactor rank applies to every actual owner. This is still an actual-cofactor structural restriction consistent with arbitrary owners.