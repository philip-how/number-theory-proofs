# Complete constant-support literal factorial factorization by Fourier token absorption at polynomial-height actual exterior owners

2 January 2027, 09:30 pass. Strengthens the prior independently checked near-perfect multiset matching / literal prime-copy compression theorem (repo proofs/factorial-literal-prime-copy-matching-compression.md): for polynomial-height owners, polynomial rather than polylogarithmic Fourier saving allows CONSTANT-sized source blocks, and an exact prefix-product absorber removes the entire leftover (rather than a final polylog-sized block). Consequently the whole genuine factorial is covered by constant-support literal divisors, one polynomial-height squarefree residue carrier, and ≫X/log X disjoint bounded-support wild Kummer sources. This is an actual arithmetic decomposition; no arbitrary isolated owner exclusion.

## 1. Polynomial Fourier saving in a top literal prime bank

Fix A>1, fixed finite menu C of nonzero signed integer shifts, and fixed integer h≥2 (h=2 gives prime-square owners). Choose an integer k>2hA, and a small fixed η>0 with
    2kη<1/3,   0<η<1/10.
For example η=1/(12k) works. For X large take the bank I={q prime: X/2<q≤X}, P=|I|∼X/(2log X). Every q∈I divides each n! for X≤n≤2X and q<p at any actual exterior p>n. Write ε=X^(−η).

For each nonprincipal Dirichlet character modulo p^h with X<p≤X^A, its primitive conductor is p^j for some 1≤j≤h and is bounded by Q=X^(hA). We claim that except for O(X^(2kη+o(1))) underlying primes p, every such character satisfies
    |P^−1 sum_(q∈I) χ(q)| ≤ ε.                          (1)
Proof: use the standard primitive-character large sieve in the already checked matching note, with kth-power amplification over ordered k-tuples of I, coefficient weights w_t counting their integer products up to T=X^k. Sum w_t=P^k, sum w_t²≤k!P^k by unique factorization and bounded permutation multiplicity. Every conductor's primitive character extended on integers has exactly these values on the bank (all q<p). A violating character gives amplified squared value >ε^(2k)P^(2k). The primitive LS bound (Q²+T)sum w_t², with T>Q², yields
    #bad ≪_k X^k k! / (ε^(2k)P^k)
         = X^(2kη+o(1)).
Each bad relevant primitive conductor determines its underlying prime p. This also covers nonprimitive nonprincipal characters modulo p^h because restriction to p-units agrees with the inducing primitive character.

Prune all physical rows n∈[X,2X] contacting a bad p at ANY fixed shift c∈C (ordinary p-divisibility sufficient). For each such p the usual factorial gap-polynomial count is O_C(X^(2/3)): for large t contact starts, many adjacent gaps O(X/t); for each gap s and each of finitely many shift ratios c'/c, the congruence prod_(j=1)^s(n+j)≡c'/c modp has ≤s roots, all starts distinct modulo p since n<p. Thus at most O_C(X^(2/3+2kη+o(1))) physical rows are pruned. Outside them every actual p in the stated height range has (1) simultaneously for all nontrivial characters. No assumption on the true cofactor (n!+c)/p^h.

Hereafter fix such a retained actual p, n, c, with p^h|n!+c. Use finite cyclic G=(Z/p^h)^×, order M=p^(h−1)(p−1)≤X^(hA). Every assertion below is uniform in retained p,n. All products of bank primes are products of distinct reserved literal occurrences (one reserved occurrence per q∈I).

## 2. Standard robust distinct-target product lemma

Choose fixed constant integer l≥4 sufficiently large that
    M (4ε)^(l−3) ≤ X^(−5)
for all p≤X^A and all sufficiently large X; e.g. any l>3+(hA+6)/η. If a labelled list of size W≫X^θ for fixed θ>0 has every nontrivial normalized Fourier coefficient ≤ε, then after deleting at most εW/4 labels the remaining mean is ≤2ε. For any prescribed g∈G there is a product of l DISTINCT remaining labels equal to g. Indeed multiplicative Fourier inversion gives probability of target for l independent draws with replacement (1+O(X^−5))/M. The sum of probabilities that a fixed pair coincides in item label AND product is g is ≤(1+O(X^−5)) O_l(1/(WM)), by conditioning on that label and using the l−2 convolution. Subtracting the union bound positive for large W proves the assertion. Residue equality between distinct labels causes no problem.

This can also be used on auxiliary token lists of independent uniformly distributed group elements with repetitions. Only distinct LABELS matter. The same bound holds after any prescribed deletion within budget, without assumptions on which labels were deleted.

## 3. Fixed-size near-perfect matching and auxiliary reserve

Use the exact conditioned matching lemma of the prior repository note. In its notation, for any list of W∼P labels with initial mean ≤2ε, choose block length l as above. The condition M(4ε)^(l−3)≤W^−3 holds because W≤2X. That lemma gives, for any prescribed target sequence (one target per block until the cutoff), disjoint l-label blocks matching every target, with leftover size less than m_0+l, where
    m_0=ceil(C_1(l²/ε+l log(4MW)/ε²)+2l)
       = O_(A,h,η)(X^(2η) log X).
Here W≫m_0 and C_1 is the absolute constant from that proved martingale lemma; the proof works with polynomial ε, since its accumulated W^−3 logW drift is o(ε), the main drift O(l²/m_0), and the stopped Azuma/union bound is exactly the stated budget. Thus there is no dependence of block length on X.

Before running this matching, set R=floor(X^(1−2η)), the size of a reserved auxiliary token list. Choose R independent uniform elements g_j∈G (later fix a successful choice). For each nontrivial character, real and imaginary normalized means are bounded in magnitude by ε/2 except probability ≪exp(−cRε²); since Rε²≈X^(1−4η)≫logM, a union bound over all characters gives an existing list with all complex means ≤ε. The chosen g_j need not be distinct.

Now realize each g_j and g_j^−1 by disjoint literal bank products U_j and V_j, each of l distinct primes. First choose also a special l-prime bank product R_0≡−c modp^h (possible since p∤c for fixed menu and large X), then choose these 2R products in any order. All chosen prime labels are disjoint. The total deletion
    l(2R+1) = O_l(X^(1−2η)) = o(εP)
lies below εP/4, so the robust target lemma of §2 justifies every step. Denote these reserved pairs of product-one blocks (U_j,V_j) the tokens. The corresponding product values g_j form the fixed ε-mixed token list, independently of the choice of particular prime labels realizing them. We have an auxiliary bank of O(X^(1−2η)) disjoint pairs, each of bounded support, and each U_j V_j≡1.

Delete all reserved prime labels and R_0 from I. The remaining main bank has W∼P labels and all nontrivial means≤2ε (indeed ε+o(ε)), so it is a valid input for the conditioned matching.

## 4. Group all nonbank factorial primes with bounded support

Reserve exactly one occurrence of every prime q∈I in n! from the outset. After removing those occurrences, the remaining integer F_rest is the product of at most π(2X) full positive prime-power factors, including additional copies of bank primes if present. Partition this list into bundles B_i with at most K_0 prime-power factors each, where K_0 is a sufficiently large FIXED integer (e.g. K_0=32l is enough for large X since π(2X)/P→4). The number b of nonempty bundles satisfies b l≤P/4 for all large X. Every B_i is p-unit.

Run the conditioned main-bank matching of §3 with first b targets B_i^−1, then every subsequent target 1, until cutoff. The first b targets are reached since W∼P and m_0=o(P). Multiplying each B_i by its assigned bank l-product yields L_i≡1 with at most K_0+l distinct prime support. The subsequent pure bank blocks V'_s≡1 each have l distinct reserved primes. The leftover main bank list (v_1,...,v_m) consists of fewer than m_0+l distinct bank labels.

At this point the EXACT integer factorization of n! is
    n! = R_0 · (prod_(j=1)^R U_j V_j) · (prod_i L_i) ·
                (prod_s V'_s) · (prod_(i=1)^m v_i).
All occurrences are disjoint as literal factorial prime copies; distinct integer factors are not asserted coprime if a full prime-power bundle used additional occurrences of a reserved prime. All blocks except R_0 and the unresolved leftover are 1 modulo p^h. Because the marked p^h-owner is ACTUAL and R_0≡−c, the leftover total product is EXACTLY 1 modulo p^h. This compatibility is essential for the final absorber.

## 5. Exact prefix-product absorption

If m=0 nothing remains. Otherwise let h_i= v_1 ... v_i in G, with h_0=h_m=1. For each i=1,...,m−1 choose a set J_i of l distinct unused token indices such that prod_(j∈J_i) g_j=h_i. All J_i mutually disjoint. This is possible by the robust target lemma applied to the token list: the total deletion
    l(m−1) = O(X^(2η) log X) = o(ε R)
since 2η<1−3η, so every target selection stays within the εR/4 budget. The Fourier proof applies because R≈X^(1−2η) and M(4ε)^(l−3)≤X^−5, and each draw is a token LABEL, even if g-values repeat. Let J_0=J_m=empty.

Replace the unresolved leftover plus all selected token pairs by the m factors
    W_i = v_i · prod_(j∈J_(i−1)) U_j · prod_(j∈J_i) V_j,
    i=1,...,m.
Their residue products are exactly v_i h_(i−1) h_i^−1=1. Every selected token pair contributes its V half to position i and U half to position i+1, so every selected occurrence is consumed exactly once. Unselected tokens remain as U_j V_j, product 1. Each W_i contains at most 1+2l² distinct primes (each J has l indices and each half has l bank primes). Unlike the previous matching construction, there is NO leftover factor whose support grows with X.

If m=1 actual compatibility itself implies v_1≡1, impossible for a genuine bank prime q<p; this means m=1 cannot occur here (the formula would nevertheless give W_1=v_1 of target1). The algebra does not require any nonzero lower bound on m.

We obtain a complete literal factorization
    n! = R_0 · prod_{a} Z_a,
    R_0 ≡ −c mod p^h,
    Z_a ≡1 mod p^h for every a,
where each Z_a is a positive integer supported on at most max(K_0+l, l, 2l, 1+2l²) rational primes, an absolute-in-X constant depending only on the fixed parameters. The carrier R_0 itself is squarefree, a product of l primes in (X/2,X], hence log R_0≤l log X and R_0≤X^l (polynomial height, constant prime support). These outputs arise from the exact literal prime-exponent multiset of n!, not from arbitrary residue representatives detached from F.

Moreover at least (1−1/4−o(1))P/l of the pure main-bank matched blocks remain in the final factorization, so there are Ω_{A,h,η}(X/log X) pairwise coprime integer factors, each supported on l distinct bank primes and congruent1 modp^h. Their rational power classes are independent over every fixed prime exponent r: each has its own distinct rational prime of valuation1 within this bank. Since h≥2, in Q_p^× each such block is a pth power by the p-adic principal-unit logarithm (indeed p^(h−1)-th power for odd p), giving a constant-support actual wild Kummer source bank with rank ≫X/logX. This strengthens the earlier polylog block length and compressed residue carrier, which were log-height O(log³X) or larger in the polynomial range.

## 6. Exact scope and limitation

The source factorization is an additive-combinatorial theorem using a polynomial saving in the Fourier mixing threshold plus fixed-size prefix-product token absorption. The elementary primitive large sieve, prior conditioned distinct-item matching lemma, finite Fourier inversion, and Hoeffding concentration are the only ingredients. The actual p^h-divisibility gives the final product compatibility, not a new estimate on its frequency. In particular R_0 may be much larger than p^h (the fixed l is large), and its mere existence as a smooth representative of −c does not contradict the owner. An analogous factorization with special residue equal to the actual F mod p^h holds for any Fourier-good p, illustrating why this structural decomposition alone cannot solve the original singleton-squareowner problem. No claim of generic rarity or fixed-shift squarefree infinitude.

## 7. Simultaneous actual arbitrary exterior polynomial-size modulus

The entire theorem extends from a single p^h to ANY actual exterior integer divisor D of n!+c with 1<D≤X^B for fixed B>1, all prime factors of D greater than n (no restriction on their exponents other than the total polynomial height). The conclusion is uniform simultaneously over every such D and all retained physical rows, with factors ≡1 mod D and special R_0≡−c mod D. In particular this includes joint products of all selected actual repeated-owner powers whose total height is polynomial, as well as products including ordinary exterior cofactor factors.

Proof: in §1 set Q=X^B, choose fixed k>2B and sufficiently small η with 2kη<1/3. Apply the same primitive LS to ALL relevant nonprincipal primitive conductors d≤Q having every prime factor >X. The violating primitive characters number X^(2kη+o(1)). For each such bad conductor select just one rational prime p|d, and prune actual ordinary contacts at it in the fixed shift menu. The count remains O(X^(2/3+2kη+o(1))), independently of the possible number of composite D. For any surviving n and actual exterior D, every nonprincipal character modulo D is induced by a nonprincipal primitive character of conductor d|D, all of whose prime factors >n≥X. On I the induced character agrees with its primitive character, because q≤X≤n is a unit mod D. If the character violated the mean threshold, its primitive bad conductor's selected p would divide actual D and hence n!+c, contradicting survival. Thus all nontrivial characters of G=(Z/D)^× obey (1).

The proof of §§2–5 only requires a finite ABELIAN group and M=#G≤X^B, not cyclicity. Choose l sufficiently large in terms of B,η, and keep all other constants/deletion budgets. Actual D|n!+c gives the same leftover product compatibility and exact prefix absorption. The resulting R_0 is still a polynomial-height constant-prime squarefree literal factorial divisor, and every other integer block has constant distinct-prime support and is 1 modulo the FULL D. For each p^h||D with h≥2 all pure bank factors are simultaneously p^(h−1)-th powers in Q_p^× by the same local logarithm, with rational power-class independence from their disjoint literal primes. No independence between different p-local characters is assumed; the composite primitive-character LS already controls their products. As in the single-prime theorem, this is actual simultaneous decomposition, not a bound on the frequency or cardinality of arbitrary p² owners.


## 8. Height-adaptive superpolynomial extension with stronger token Fourier decay

The perfect absorption argument also improves the previous polylogarithmic support and compressed carriers in the actual-height range up to exp(δ(logX)^2/loglogX). Let H_X≥X with log H_X≤δ(logX)^2/loglogX for fixed δ<1/12. Choose fixed θ>0 with θ<1/10 and 4δ+2θ<1/3. Define
    L=log X, B_X=log H_X/L, k=ceil(2B_X)+1,
    ε=exp(−θL/k),
    l=4+ceil((log H_X+5L)/log(1/(4ε))).
Then k=O(1+B_X), ε→0, ε≥X^−θ, and l=O_θ(k²): since k=O(L/log L), log(1/(4ε))≥(θ/2)L/k for all large X. We prove the same exact complete factorization as in §7 simultaneously for arbitrary actual exterior D≤H_X, with
    log R_0=O_θ(k² L),
    each other block's distinct prime support O_θ(k³),
    Ω_θ(X/(k² log X)) disjoint pure top-bank blocks.
The exceptional physical rows are O(X^(2/3+4δ+2θ+o(1))). For polynomial H_X the previous constant-support scale is recovered; for p² with p≤exp(δ_p L²/log L), we may take any δ=2δ_p<1/12 (so δ_p<1/24). At the full superpolynomial scale this is l=O((logX/loglogX)^2), with carrier log-height O(log³X/(loglogX)^2), and the entire leftover is absorbed (no final large-support factor).

Proof details. Use the top bin I of §1, Q=H_X and T=X^k≥Q². The LS amplification now gives log #bad ≤k log k+k loglogX+O(k)+2k log(1/ε). Since k≤(2δ+o(1))L/log L, this is (4δ+2θ+o(1))L. Prune physical rows via a selected underlying exterior prime per bad relevant conductor exactly as §7. Thus character means ≤ε for every nonprincipal character of every retained actual exterior D≤H_X. The block length l above ensures M(4ε)^(l−3)≤X^−5 uniformly, so the same distinct-target lemma and conditioned matching apply; their cutoff is
    m_0=O(l²/ε+l log(MP)/ε²)≤X^(2θ+o(1)),
with l and log H_X polylogarithmic. In the prior martingale proof the W^−3 log W drift is negligible against ε≥X^−θ, and all other bounds are precisely covered by this m_0; nothing required l fixed. Thus matching leaves fewer than m_0+l labels.

For adaptive reserve size take
    R=floor( ε² P/(100 l) ).
This is ≥X^(1−2θ−o(1)); initial total deletion 2lR+l≤εP/4 eventually, so all reserved half-blocks of size l and R_0 can be constructed as before. The auxiliary randomly prescribed token values can, however, satisfy a much stronger Fourier saving than the original prime bank: choose ζ=X^−1/8. By Hoeffding and union over characters, a length-R uniform token list with every nonprincipal mean≤ζ exists, since Rζ²≥X^(1−2θ−1/4−o(1))≫log M. Fix a successful list before realizing the twin products by the original robust ε bank.

To represent a prefix product using tokens, use the SHORTER length
    t=4+ceil((log H_X+5L)/log(1/(4ζ)))=O(1+B_X)=O(k).
Then M(4ζ)^(t−3)≤X^−5, and the same distinct-target lemma applies after deleting up to ζR/4 token labels. The number consumed by prefix absorption is at most t(m_0+l)=X^(2θ+o(1)), whereas ζR≥X^(1−2θ−1/8−o(1)), so the entire process fits the budget since θ<1/10. Thus every final absorbed block has ≤1+2lt=O(k³) distinct prime support, improving the naive O(l²) from using the original mixing threshold on the random token list. Reserve pairs not used have support 2l. Group nonbank prime powers into bundles of at most K_0=32l rational prime powers; again the targets consume at most P/4 main labels, and conditioned matching covers the rest except the same cutoff, which is now absorbed exactly. R_0 uses l top primes, log R_0≤lL, and the pure disjoint main-bank blocks count Ω(P/l). No residual support growing beyond the stated O(k³) is left. The entire proof is uniform in D and uses actual D|n!+c for final product compatibility. It establishes a stronger actual multilevel source decomposition but still no arbitrary prime-square-owner rarity.


## 9. Whole-decomposition independence from genuine exact-once bank primes

One may choose the bank so that EVERY bank prime occurs exactly once in the entire n!, not merely reserve one of possibly several literal occurrences. This upgrades power-class independence from the pure-bank subcollection to ALL factors of the completed factorization, including the special carrier. Use two fixed bins: for X≤n≤3X/2 take I_1=(3X/4,X]∩primes, and for 3X/2<n≤2X take I_2=(X,3X/2]∩primes. Each q in the applicable bin satisfies n/2<q≤n and hence v_q(n!)=1 for large X. Both bins have ≍X/logX primes. In §1, §7 or §8 perform the LS test separately on these two bins, using at most (2X)^k as the product length upper bound instead of X^k. The extra 2^k costs exp(O(k))=X^o(1) throughout the stated polynomial and superpolynomial ranges, and the finite union preserves every exceptional exponent. All robust deletion, matching, reserve and absorption estimates are unchanged up to fixed constants; nonbank bundle count is O(P), so take K_0 sufficiently large fixed multiple of l (e.g. 64l) in both bins.

Every factor of the decomposition now contains at least one of these bank primes: R_0 has l; each nonbank bundle L_i has its assigned l helpers; pure matched blocks have l; unused reserve pairs have 2l; and every absorber W_i has its leftover top prime v_i (plus token halves as necessary). All bank labels are literal globally exact-once divisors of n!, so any bank prime in a factor is absent from every other factor, including all nonbank prime powers. Thus the ENTIRE collection R_0 and all Z_a has independent rational power classes, simultaneously modulo every r≥2 (even composite r): for an exact product that is an rth power, the private valuation-one prime in each factor forces its coefficient divisible by r. The same argument gives independence upon adjoining ζ_r whenever r is coprime to all private bank primes, since those primes have unchanged valuation at the cyclotomic places. In particular across each actual p^h||D, r=p^(h−1) has this property; the product-one factors form the indicated full-rank Kummer bank with every class locally an rth power at p. This strengthens the previous independent pure subset and obtains every factor's private prime rather than relying on overlaps of other factorial occurrences. It is still actual arithmetic structure, not rarity.


For a composite actual D=prod_p p^{h_p}, take r=prod_p p^{max(h_p−1,0)} (ignore r=1). Since all its prime factors are exterior, the whole product-one block family of cardinality m remains independent modulo rth powers over Q(ζ_r), by the same private valuation-one prime proof. In Q_p for any p|D, each block Z≡1 mod p^{h_p}: the p^{h_p−1} root follows from the principal-unit logarithm, and the remaining exponent r/p^{h_p−1} is coprime to p so acts bijectively on the principal units. Hence every block is an rth power in Q_p. The joint extension of Q(ζ_r) adjoining their rth roots has degree r^m and splits completely over every place above every p|D (local roots already in Q_p and roots of unity in the base). The special R_0 is not included in this local split conclusion, although its rational power class is independently private. This gives explicit bounded-support full simultaneous local splitting rank, without any owner-frequency conclusion.


## 10. Uniformly small ordinary height of every block, along with its bounded support and private prime

The potentially huge full prime powers used for the nonbank bundles can be replaced by short literal chunks, without changing support constants or target-count budgets. This makes the ordinary logarithmic height of EVERY final factor polylogarithmic, while retaining the exact-once private bank primes of §9.

Use the exact-once bank bins of §9, with P≍X/logX, and put U=(log X)^2. For each nonbank rational prime q≤n, partition its v_q(n!) copies into consecutive chunks q^j with 1≤j≤floor(U/log q), taking a final smaller exponent when needed. Each chunk has log height≤U. The number of chunks for q is at most 1+v_q(n!) log q/(U−log q) by the floor bound, so the total number J is at most
    π(2X)+log(n!)/(U−log(2X)) = O(X/log X) = O(P)
by Stirling and the prime number theorem. Group these chunks (instead of full prime powers) into bundles containing at most K_0=C_2 l chunks, where the fixed absolute C_2 is chosen large enough that the b nonempty bundle targets consume b l≤P/4 main-bank labels. Each bundle still has at most K_0 distinct rational primes in its support, although the same prime's different labelled chunks may lie in different bundles. Its ordinary log height is at most K_0 U. Multiplying by the l-prime helper adds O(l logX) to logarithmic height and at most l to support. All literal factor occurrences are respected.

Thus every nonbank-filled block has log height O(l(logX)^2); all other blocks are products of at most O(l t) top primes (here t=l for the constant-height theorem, or the shorter adaptive token length of §8), and hence log height O(l t log X)≤O(l(logX)^2) throughout the stated ranges. R_0 retains log height O(l log X). The exact-once bank primes are unaffected and every final factor still has at least one globally private valuation-one prime. Consequently:
* For actual polynomial exterior D, the entire genuine n! factors into constant distinct-prime-support integers of log height O((logX)^2), all except R_0≡−c congruent1 modulo D, with full rational power-class independence and the simultaneous split bank of §9.
* In the height-adaptive range of §8, maximum log height is O(k²(logX)^2), maximum distinct-prime support O(k³), special carrier log height O(k²logX), same exact independence/splitting and no leftover.

This strengthens the earlier controlled-support construction in ordinary height: not even one huge full prime power is hidden in any factor. The property does not force a contradiction when D is a square divisor; in particular each block's radical may still exceed D's prime constituents, and the special carrier can be larger than D. No actual-owner frequency conclusion is claimed.
