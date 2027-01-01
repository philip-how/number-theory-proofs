# Actual repeated prime-power cofactor screen, including common native plateaux

1 January 2027. This treats the true nonprivate singleton branch, not just the private simple-cofactor branch. It gives all-status repeated power height restrictions in an actual small rational-residue cofactor, without requiring a prior polynomial prime-factor cutoff. It also gives sharper bounds when true lifted order grows. It does not exclude arbitrary repeated owners.

## 1. Setup and all-status result

Fix b≥2 and signed |C|>1 coprime, A=b,T=−C multiplicatively independent, and fixed finite menu of integers a≥1, β≠0. Let V be actual positive divisor of A^n−T satisfying aV≡β modn, aV≠β, V≤n^(1+δ). For X<n≤2X write j=(aV−β)/n≥1, J=O(X^δ). For all sufficiently large n, aV−β>0 since it is a nonzero multiple of n and V positive with β fixed. Let q^h|V, h≥2, q prime; all such q avoid supports of A,T by coprimality. For every fixed 0<δ<5/8 and ε>0, apart from power-saving exceptional rows n∼X, all such prime powers satisfy

    q^h ≤ n^(6δ/5+ε).                                          (1)

This is uniform over h and includes unknown common-W; no lifted-order assumption.

Proof: restrict to prime-power dyad R≤q^h<2R, R>X^(6δ/5+ε0), and fixed h≥2 (possibly varying with X). Put P=R^(1/h). Then q∈[P,2^{1/h}P]⊂[P,2P], and q≤O(X^((1+δ)/2))<X. Actual tame order D_q=ord_q A equals joint order since A^n=T modq, coprime to q^h. Standard rank-two prime-order dyadic estimates give uniformly

    Σ_{q∼P} D_q^−1 ≪ P^(1/3),     Σ D_q^−1/2 ≪ P^(2/3).

For example split D_q at P^(2/3), below use N(D≤H)≪H^{3/2}, above use O(P) primes; geometric dyads. Thus Σ 1/(q^h D_q)≪R^-1 P^(1/3)=R^(-1+1/(3h))≤R^-5/6. These estimates ignore lifted depth, safe upper bounds for all actual powers.

For small D_q<4X/R, CRT with q^h|jn+β and phase mod D_q gives O(1+X/(q^h D_q)) rows per j; gcd(j,q^h)|β bounded if solvable. Number of such q≤(4X/R)Σ1/D_q, so aggregate main plus additive ≪XJ R^-5/6, power-saving by R>X^(6δ/5+ε0).

For high D_q≥4X/R use elementary composite modular hyperbola ([the asymmetric modular-hyperbola theorem](bilinear-hyperbola-actual-divisor-polynomial-smoothness.md), §1), with modulus q^h, tame phase D_q≤q<X and long interval phase length K≪X/D_q≤q^h. Per q pair count ≪X^o(1+J√(X/(q^h D_q))). Summing q gives ≪X^o[P+J√X R^-1/2 P^(2/3)] ≤X^o[X^((1+δ)/2)+J√X R^-1/6]. Both power-saving: first since δ<1, second since limiting exponent .5+δ−(6δ/5)/6=.5+.8δ<1 exactly for δ<5/8. Sum O(log²X) choices of h≤O(logX) and prime-power dyad R, with constants uniform. Using dyads for q^h rather than q avoids any 2^h error. If ε exceeds available margins first prove smaller ε0. Thus (1).

For any fixed h≥2, same argument keeps actual exponents and proves q^h≤n^[hδ/(h−1/3)+ε] whenever δ<(h−1/3)/(h+2/3), as high exponent .5+δ(h/2+1/3)/(h−1/3)<1. Uniformly h≥3 this gives 9δ/8 threshold with same δ<5/8 (weaker but sufficient common δ). No condition on h being exact valuation; applies any repeated divisor power.

## 2. Lifted order improvement (including arbitrary native initial depth)

Now restrict to prime rows n=r∼X with δ<1, so q<X<r and n is invertible modq. Exclude q|β for the moment (finite exceptions addressed below). Let h≥2, s_q=v_q(A^{D_q}−1), and ℓ=max(0,h−s_q). At actual q^h contact, true order modulo q^h is D_h=q^ℓ D_q for odd q (standard LTE; q=2 absent when b even, handled separately if needed below). Actual phase n mod D_h fixes n mod q^ℓ. If ℓ≥1, the congruence q^h|jn+β thus fixes j mod q^ℓ; n modq unit and j modq unit since q∤β. For each allowed j, CRT of phase mod D_h and jn+β mod q^h fixes n modulo lcm=q^h D_q. Consequently

    #(n,j) per q^h ≤ O((1+J/q^ℓ)(1+X/(q^h D_q))).

Count again on dyads R of q^h and h (and ℓ when needed). Summing expanded terms using rank-two Σ1/D_q≪P^1/3 gives:

    O(P + J P^{1−ℓ} + X R^-1 P^1/3 + XJ R^-1 P^{1/3−ℓ}).

First and second power-saving since P≤X^((1+δ)/2)<X, ℓ≥1, δ<1. Third power-saving whenever R polynomially large. Main last term equals XJ R^{-(h+ℓ−1/3)/h}. For all ℓ≥1 this exponent on R is >1; hence uniformly all lifted repeated powers satisfy

    q^h≤r^(δ+ε)                                                  (2)

apart from power-saving exceptional prime rows, for any fixed δ<1. More precisely for fixed h,ℓ≥1 threshold exponent hδ/(h+ℓ−1/3) holds. For ordinary q (s_q=1, hence ℓ=h−1), the exponent h/(2h−4/3)≤3/4, yielding uniformly

    q^h≤r^(3δ/4+ε)                                               (3)

for all δ<1. If h≥3 and s_q larger, use (2) or exact ratio ℓ/h. For nonordinary q with ℓ=0 (native common plateau), (1) remains applicable.

Finite q|β: q∤n on these prime rows, so congruence fixes v_q(j)=v_q(β) whenever h>v_q(β); if h bounded, q^h fixed and all conclusions automatic. For growing h, jn+β mod q^h reduces after removing fixed common q-power, and n phase still fixes j modulo q^{max(0,ℓ−v_q(β))} (in fact stronger possible). CRT modulus loses at most constant q^{v_q(β)}. All previous bounds absorb this fixed constant, treating bounded ℓ separately: for fixed q, ℓ=h−s_q grows with h and s_q fixed. The prime q=2 if allowed can likewise be treated separately: for fixed odd A, standard 2-adic order formula ord_{2^h} A=2^{h−s} for all sufficiently large h with a fixed s (v_2(A²−1)−1 or v_2(A−1) according parity class). Actual n odd, fixed support; use same congruence with constants. Thus finite q never affect polynomial cutoffs. This is not a statement about common-W at unbounded q.



## Part II. Rough cross-order graph and no-strip cofactor concentration

1 January 2027. Further strengthens the phase-compatible rough cofactor concentration: the earlier loss of δ log n from deleting gcd(rad V,φ(rad V)) is not necessary. The cross-order graph can be handled uniformly for arbitrarily many rough factors. No ELP mean input needed for this concentration theorem. The gain is substantial, including simpler true nonprivate singleton concentration. It does not prove unrestricted squareowner exclusion.

## 1. Cross-order graph for arbitrarily many rough primes

Fix independent rational A,T modulo sign, support-coprime primes, compatible actual phases c_q mod D_q=ord_q A satisfying A^{c_q}=T. Fix ν>1/2, X large, L=log X, Y=exp(L^ν). Consider squarefree compatible d of size ≤X^{O(1)} with all prime factors>Y. Thus k=ω(d)≤O(L^{1−ν}). Direct an edge p→q iff p|D_q. Every edge goes from smaller to larger because D_q|q−1. Let upper primes be those with no outgoing edge (do not divide any D_q in tuple); lower primes all others. Nonempty finite acyclic graph always has an upper prime, and each lower is reachable backwards from some upper. Put d_up product of upper primes, d_low product of lower, D_up=lcm upper orders, D_all=lcm all orders. Then gcd(d_up,D_all)=1, and d_low|D_all since each lower divides some order.

Given upper prime set (or ordered tuple), enumerate all possible lower primes backwards: each next lower divides the order of an already determined larger prime. At each step keep only partial selections whose product ≤X^{O(1)}, guaranteed for any final valid d; then product of determined orders ≤product of determined primes≤X^{O(1)}. Number of distinct primes >Y dividing this product is ≤O(L^{1−ν}). Thus over ≤O(L^{1−ν}) steps, number of possible ordered lower tuples (and lengths) at most

    E_X=exp(O(L^{1−ν} log L))=exp(o(L^ν))=X^{o(1)}.

This also absorbs permutations, dyadic/band label choices for bounded k, and all choices of length. No factor-count assumption is needed other than roughness; even a deep chain is handled recursively. The stronger exp(o(L^ν)) is used below to absorb the lower multiplicity when the upper product is only stretched logarithmic. For fixed k the same bound can be replaced by a power of log X.

## 2. CRT/hyperbola count with lower-prime j reduction

Use fixed signed coprime shift N_n=A^n−T and actual positive divisor V|N_n, fixed finite nontrivial rational residue menu aV≡β modn, aV≠β, V≤n^(1+δ), n∼X. Thus j=(aV−β)/n≥1 and J=O(X^δ). Let d be any selected actual squarefree rough divisor of V (may select specifically simple part if V has one repeated prime). No requirement gcd(d,D_all)=1. All actual phases compatible. Since d_low|D_all, phase n≡c modD_all fixes n mod every lower prime. The congruence d_low|jn+β and all lower primes>Y>|β| imply n unit modulo each lower prime, hence j confined to a single residue class modulo d_low, with O(1+J/d_low) choices.

For upper product U=d_up and lower W=d_low (group in dyads, W=1 if empty), total d=UW up to fixed constant dyad factors. When k fixed also may group prime bands separately (constant factors 2^k); bound lower tuple multiplicity by E_X either way. Since gcd(d_up,D_all)=1, phase modulo D_up and jn+β mod d_up give usual CRT count O(1+X/(U D_up)) rows per j (bounded gcd(j,d_up)|β). In small-order case D_up<4X/U the additive absorbed via reciprocal moment. For high D_up≥4X/U use elementary composite hyperbola on upper divisor d_up ignoring lower residue condition; D_up≤d_up, and selected total d<X with fixed exponent margin below. That hyperbola proof applies even if d_up only stretched logarithmic rather than fixed power X: its Dirichlet multiplier t≤√d_up+1 ensures nonzero integer products for d_up→∞, gcd(a0,d_up) bounded; maximal divisor bound of those products still X^o. Thus per upper tuple high nontrivial pair count ≤X^o(1+J√(X/(U D_up))).

Moment choices:

(A) fixed k total selected primes, m number upper ≤k. With upper prime-band product U, prior phase-compatible moments ([phase-compatible moments](phase-compatible-rough-order-moments-actual-cofactor.md)) are Σ1/D_up≪U^(1−a_m+o(1)), Σ D_up^-1/2≪U^(1/2+c_m+o(1)), with a1=2/3,c1=1/6, a_m=(6m+2)/(11m) m≥2; c2=c3=1/6, c_m=1/5−1/(10m) m≥4. The o(1) here can be taken relative to U, not X: all upper primes ≤O(U) and number m bounded, so use U as large parameter in that moment proof. Hence a_m≥a_k, c_m≤c_k.

(B) arbitrary k, group upper product U in dyads and apply growing rough compatible squarefree mean ([the growing rough-order mean theorem](phase-compatible-rough-order-moments-actual-cofactor.md)), with strict Σ1/D_up≪U^{1−λ}, Σ D_up^-1/2≪U^{1/2+c}, where for ν near1 choose λ<Λ(ν) near6/11 and c>B(ν)−1/2 near1/5. Its rough threshold exp((log O(U))^ν) is ≤Y since selected d≤X^γ, γ<1 fixed. Thus applies even when U is only stretched-logarithmic size.

Write a=a_m in (A), a=λ in (B). Low-order aggregate over upper tuples and their possible lower tuples is bounded by

    E_X X (1+J/W) U^{-a+o(1)},

where o relative U, absent after strict λ margin in (B). Indeed #small D_up upper tuples ≤(4X/U)Σ1/D_up; same estimate handles CRT main. If J/W≥1, use W U^a ≥(UW)^a (since 0<a<1, W≥1), giving

    ≪ X^{1+o(1)} J (UW)^−a,

power-saving whenever total product UW≥X^α and αa>δ. If J/W<1, then bound ≤X E_X U^{-a+o}, and U≥Y because upper nonempty. Since log E_X=o(L^ν) and a≥fixed positive constant, this is ≤X exp(−c' L^ν) for some fixed c'>0, hence o(X/log X), even after any powers of log X band summation. This second subcase may not be polynomial-saving; we claim density-one prime rows and integer rows only here, not universal power-saving exception bounds.

High-order aggregate is bounded by X^o[U+J√X U^c] (E_X merged into X^o); in (A) use c=c_m≤c_k, in (B) above c. Thus the required high-order inequalities depend only on upper bound on full selected size d≤X^γ: γ<1 and δ+γc<1/2, precisely as previous stripped proof. We have eliminated G stripping completely at cost of a harmless subpower exceptional bound in one low case.

## 3. Actual rough radical concentration with no loss δ

Fix δ0<1/3 and ε>0. For every sufficiently near1 fixed ν, choose λ<Λ(ν) near6/11, c>B(ν)−1/2 near1/5. On density-one integer rows and relative-density-one prime rows, every actual V of this setup, V≤n^(1+δ0), satisfies

    prod_{q|V, q>exp((log n)^ν)} q < n^(δ0/λ+ε).                 (1)

No ELP strip needed, no restriction on repeated depths in V. Can instead select the simple part S of any actual repeated-singleton V, but this is unnecessary for its rough upper bound as S divides rad V.

Proof: for n∼X write δ slightly above target δ0 to absorb constants, still <1/3. If rough radical above X^(δ/λ+ε0), sort its distinct primes decreasingly. Prior polynomial smoothness q|V⇒q≤X^(1.5δ+small) holds outside power-saving rows for fixed δ<1/3. Set adaptive prefix thresholds α_k slightly above δ/a_k (k≤K fixed) and generic α slightly above δ/λ, with α>all α_k and small margin vs ε0. Scan first crossing α_k through length K. If found, apply §2 (A). Small-order product threshold d≥X^α_k gives α_k a_m≥α_k a_k>δ. For J/W<1 the special subpower loss conclusion is sufficient. High-order: k1 exponent γ≤1.5δ+small; k2 γ≤2α1≈3δ; k≥3 γ≤k α_{k−1}/(k−1)≈11kδ/(6k−4) by decreasing primes and preceding prefix below its threshold. As prior compatible moment proof, all γ<1 and δ+γ c_k<1/2 for δ<1/3. If no crossing through K, continue to first reaching X^α, length>K and γ≤α(1+1/K); §2 (B) applies. Choose K large fixed, λ near6/11,c near1/5; limiting high conditions γ≈11δ/6<1 and δ+11δ/30<1/2 hold for δ<1/3. Strict margins ensure actual parameters. Group W,U in dyadic scales (plus fixed k prime bands); counts o(X/logX) as proved. This excludes all selected d, hence (1), converting X to n and margins. Since proof uses only integer rows, both conclusions follow.

## 4. J-stratified smooth mass (private and nonprivate singleton)

Partition actual j by finitely many exponent bins X^(δ−η)≤j≤O(X^δ), δ≤δ0+O(η)<1/3. Thus V≫X^(1+δ−η). Apply (1) with bin upper δ (small margins), so if V squarefree, smooth factor product >X^(1+δ−δ/λ−ε'). As λ→6/11, uniformly all V≤n^(1+δ0) squarefree have

    simple smooth prime product > n^[1−(5/6)δ0−ε'].

This positive exponent tends to 13/18 at δ0→1/3, much better than previous 7/18 from stripped proof.

If true singleton repeated q^h divides V, let simple S=V/q^h. Prior all-status repeated power bound q^h≤n^(6δ/5+ε) (and stronger h-specific hδ/(h−1/3)) on this bin. Then S≫X^(1−δ/5−small) and rough S≤X^(δ/λ+small) by (1). Consequently every such singleton V≤n^(1+δ0) has simple smooth mass >n^[1−(61/30)δ0−ε'] in all statuses (limit λ→6/11). This stays >29/90 as δ0→1/3. Lifted order bound q^h≤n^(δ+ε) improves exponent to 1−(11/6)δ0; ordinary q^h≤n^(3δ/4+ε) gives exponent 1−(19/12)δ0. The joint anchor theorem can also be improved by extending this cross graph, but this simpler unconditional statement is already stronger than its previous stripped uniform all-status bound.

For +3 or any fixed odd C>1, M_r actual full nonprivate mass on mismatch AP, true private singleton yields V=M squarefree, true nonprivate singleton yields sole repeated prime in V. Under the separate unproved hypothesis H that the reciprocal joint-order prime sum \(\sum_{q\le y}1/D_q\ll\log\log y\) (over primes admitting a compatible phase) holds, all simple smooth mass conclusions contradict BT/Markov on density-one prime rows; conditional M_r>r^(4/3−ε) both types remains. Unconditional content is substantially stronger smooth simple factor mass with no ELP loss, not a proof H or unrestricted M/squareowner rarity.

## 5. Repeated anchor within the growing cross graph (no strip, stronger nonprivate singleton)

Use a repeated anchor with the growing cross graph above. The resulting joint count removes the strip loss, giving stronger all-status and especially depth-two smooth mass. We restrict to prime rows r∼X as in joint theorem.

Keep j-exponent bin δ and repeated q^h dyad W≤q^h<2W, s=log W/log X, Q=W^(1/h), θ=δ−s/h>0. Uniform repeated cutoff from prior proof gives s≤hδ/(h−1/3)+ε0, hence θ≥.4δ−small. Let d be selected squarefree rough divisor of simple part S=V/q^h, now WITHOUT ELP stripping. Add repeated prime q as one vertex (not h vertices) to directed cross graph on its primes. Upper primes still those dividing no tame order among all vertices. Every lower vertex is reachable backwards from upper. If q is lower, it need not be rough, but enumerating it adds only O(log X) choices as a prime divisor of the product of already determined orders, occurring once at an arbitrary step; all other lower vertices are rough. Thus same lower multiplicity E_X=exp(O(L^{1−ν}log L))=exp(o(L^ν)) holds uniformly. If q is upper, fix q as independent anchor and enumerate lower simple primes conditioned on q and upper simple set, same E_X. All specified orders refer to tame q orders, so native status irrelevant.

Write u product of upper simple primes (possibly 1 when q upper), l product of lower simple primes (possibly 1), d=ul, U and Z_l their respective dyadic scales. Let chosen simple upper moment exponents a,c as in §2 (fixed number m or arbitrary rough length). If u=1 set a=1,c=0, U=1 and ignore its moment factors; if at least one upper simple prime then U≥Y. Actual lower simple primes divide D_all, so phase fixes j modulo l. This is independent of q native lift. If q is lower, phase also fixes j modulo q because q|D_all and n=r>X>q unit, even if q|β; thus j fixed modulo ql.

Case I (q upper): upper modulus w=q^h u has gcd(w,D_all)=1. Let D_up=lcm(D_q,orders of upper simple primes). There are O(Q) q in W,h band; ignore any phase compatibility between q and simple uppers for moment bounds, using D_up≥D_u and q multiplicity Q. If D_up<4X/(WU), CRT per j gives O(1+X/(w D_up)); count j≤O(1+J/l) by actual lower residues. Sum small-order additive and main using reciprocal moment on upper simple d, anchor Q and lower enumeration E_X, yielding

    ≪ E_X X (1+J/l) W^{−1+1/h} U^{−a+o(1)}.

When J/l≥1, use W^{−1+1/h}≤W^-1/h, l U^a≥(lU)^a, giving X^{1+θ+o(1)}d^-a (dyadic factors harmless). When J/l<1, if U≥Y then upper moment absorbs E_X, yielding X exp(−c L^ν). If U=1, at least one rough simple vertex selected and every lower prime smaller than q (reaches sole upper q along increasing edges), so q>Y, W≥ const·Y^h, and W^{−1+1/h} absorbs E_X. Thus low no-J cases always o(X/logX).

For D_up≥4X/(WU) and D_up≤X, hyperbola on w ignoring lower j restriction, per tuple X^o(1+J√(X/(wD_up))). Sum anchor Q, upper moment and E_X yields X^o[W^(1/h)U+J√X U^c], as W^(1/h−1/2)≤1. If D_up>X, phase fixes O(1) candidate prime rows for each tuple, and actual q^h d divisibility then fixes j modulo q^h d (r prime greater than all factors); since selected full q^h d>J with fixed margin in the application, at most O(1) j. Its count contributes to same high additive term including E_X lower choices. No condition w=q^h u>J needed.

Case II (q lower): upper set nonempty and consists solely of simple rough primes, so U≥Y. Given it, q among lower determined recursively with extra O(logX) possible choices. Actual lower phase determines j mod ql, hence O(1+J/(ql)) choices. For low D_up<4X/U, CRT on u alone and upper phase gives aggregate E_X X (1+J/(ql)) U^{-a+o}; when J/(ql)≥1 obtain X^{1+θ+o}d^-a, since q∼W^(1/h). When smaller, U≥Y absorbs E_X. High D_up≥4X/U uses hyperbola on u, ignores q and lower congruence, giving X^o[U+J√X U^c], no anchor Q factor needed but can bound by previous case. All upper orders≤u<X, so no D_up>X case here.

Uniform summary: for low J-inflated cases count ≤X^{1+θ+o} d^-a; low no-J cases ≤X exp(−c L^ν); high count ≤X^o[W^(1/h) d+J√X d^c] (using U≤d). In fixed total k simple primes use m≤k upper and a_m≥a_k,c_m≤c_k as before, m=0 even stronger; generic rough mean similarly. When upper moment relative U is used, E_X=exp(o(logU)) for U≥Y; in m=0 case no upper error. Dyadic lower/upper products and bounded k prime-band groupings cost polylog. Thus all small subpower losses are controlled even for very small upper subset.

Select d adaptively from FULL simple rough product, using thresholds α_k slightly above θ/a_k, generic α slightly above θ/λ, as in the adaptive prefix method of Part II, §3. If simple rough product>X^{θ/λ+ε}, such prefix exists, now with NO G deletion. Low power-saving from α_k a_k>θ or αλ>θ, low no-J cases still negligible. High size exponents, by decreasing prime order and the preceding prefix thresholds: k1 γ≤1.5δ, k2 γ≤3θ, k≥3 γ≤11kθ/(6k−4), generic γ≤(1+1/K)α≈(11/6)θ. Thus s/h+γ<1, δ+γ c_k<1/2 or generic δ+γ c<1/2 for all δ<1/3, and full q^h d>J because s+α_k>s+θ≥δ with strict uniform margin from a_k<1, θ>0 (generic similar). This verifies high additive and D>X requirements. All h,W bands and finite j bins harmless. Consequently off negligible relative prime-row exceptions, full simple rough product satisfies

    prod_{p|S, p>exp((log r)^ν)} p < r^[(δ−s/h)/λ+ε]

with bin upper δ and s defined by repeated q^h dyad relative X∼r (harmless errors). In particular actual V lower via j bin gives simple smooth product exponent

    1+δ−s−(δ−s/h)/λ−ε'.

Using uniform repeated cutoff and λ→6/11 as earlier, loss s+(δ−s/h)/λ<δ(1+1/λ)+small, hence for any fixed δ0<1/3, ε'>0 all-status true singleton nonprivate V≤r^(1+δ0) has

    simple smooth product > r^[1−(11/6)δ0−ε'].

For exact repeated depth h=2, loss ≤(29/15)δ+small, hence exponent strengthens to 1−(14/15)δ0−ε'. Positivity limits at δ0→1/3 are 7/18 and 31/45 respectively. This supersedes §§4 simpler nonprivate exponents and previous stripped joint-anchor theorem. True private simple-cofactor bound 1−5δ0/6 remains stronger. Under H, the conditional result M_r>r^(4/3−ε) holds for all singleton types; no unconditional high-owner exclusion.


## 6. Rough Pratt-forest counting works for every fixed ν>0

The graph enumeration in §1 can be strengthened, removing ν>1/2 and permitting the full growing rough moment range. For fixed upper primes product U, unfold a finite forest whose children at each prime p are all distinct prime divisors of D_p (or p−1) that exceed Y. Strict decrease: for odd child q>Y>2, q|p−1 gives p≥2q+1. Each node's sum of children's log prime weights is ≤log p. Hence total log weights of forest leaves ≤log U, and each leaf weight≥log Y. Number of leaves ≤log U/log Y; number of roots ≤leaves, branching nodes ≤leaves. Compress all maximal unary chains between roots, branching nodes and leaves; number of resulting vertices and chains O(log U/log Y). Every full chain length ≤O(log U) by strict factor-two decrease.

Any actual lower set with upper roots fixed has a spanning rooted directed forest, choosing for each lower prime one actual larger parent whose order it divides. Lift this forest into the unfolded prime-child forest recursively. This produces a rooted connected subforest with full upper roots. Duplicate labels across unfolded trees only overcount. To specify a connected subforest, each compressed unary chain may be kept only through a prefix (possibly length zero), with O(1+log U) options, and branching child subsets can be specified by at most O(number compressed chains) bits. Consequently total lower-set multiplicity is at most

    exp(O((log U/log Y) loglog(3U)))=U^{o(1)}.

Uniformly U≥Y=exp((log X)^ν), U≤X^O and any fixed ν>0, the o(1) exponent is O(loglog X/(log X)^ν)→0. This improves §1 E_X to a bound relative to actual upper product. In §2 low no-J case U^{-a} absorbs this loss, giving X exp(−c(log X)^ν) again, hence relative-density-one throughout for every fixed ν>0.

For joint repeated anchor §5: if q upper and q>Y, add q as a fixed root to unfolded forest; its total root product becomes U q, giving (U q)^o lower multiplicity; if q≤Y it has no rough descendants and can be omitted. Low no-J cases with U≥Y or q≥Y absorb this via U^-a and W^−(1−1/h) (W≈q^h, h≥2), including q-only upper root. If q lower and q>Y it is an ordinary rough vertex of forest, distinguish its label among the polylogarithmically many vertices (forest depth O(log U), leaves≤log U/log Y, nodes≤O((log U)^2)). If q lower and q≤Y, it cannot be ancestor of any rough vertex; it is one extra leaf attached to selected rough vertex, with O(polylog U) candidate choices because each order has O(log U) prime divisors. This also gives U^o relative enumeration. h and band choices cost polylog X = U^o. The high counts merge all losses into X^o as before. Thus same no-strip both private and nonprivate proof valid for any fixed ν∈(0,1).

For explicit smaller smooth cutoffs, choose any λ<Λ(ν), c>B(ν)−1/2 from growing rough means, with parameters satisfying

    δ < min(1/3, λ, λ/[2(λ+c)]).                              (5)

This ensures generic high bounds γ≈δ/λ<1 and δ+γ c<1/2. All fixed-prefix estimates unchanged and λ<6/11<a_k. Thus rough radical upper n^(δ/λ+ε) and joint simple rough upper n^[(δ−s/h)/λ+ε] hold throughout (5). Stratified private smooth mass exponent 1+δ−δ/λ>0; in all-status joint nonprivate case loss bound s+(δ−s/h)/λ maximized at s upper if λ≥1/2 for h2, but for smaller λ could have negative coefficient 1−1/(hλ). Then its maximum over s≥0 is at s=0, giving merely δ/λ, still bounded by δ(1+1/λ). Uniform all h smooth exponent ≥1−δ/λ−ε remains positive under δ<λ. Thus no need assume λ>1/2 for this generalized positive-mass result.

Conditional illustration: if one has ANY fixed logarithmic-power bound H_K : Σ_(q≤y)1/D_q≪(log y)^K (K≥0), then previous BT and φ-factor estimate bound expected smooth logmass by O((log X)^{ν(K+1)+o(1)})=o(log X) whenever ν<1/(K+1). Hence both true singleton types would have a polynomial nonprivate mass gap with any δ satisfying (5) for such ν, λ,c. For K≥1 let ν↑1/(K+1)≤1/2, λ↑2ν/3, c↓B(ν)−1/2; allowed limiting δ is min(1/3,2ν/3,(2ν/3)/[2(2ν/3+B(ν)−1/2)]). For example K=1 permits δ<7/23 (since B(1/2)=5/7), and for K→∞ the gap is asymptotically 2/[3(K+1)]. H_K remains unproved; this is only a parameterized conditional implication, strictly weaker mean hypothesis than H. No unconditional smooth mass contradiction.
