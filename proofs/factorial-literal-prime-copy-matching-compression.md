# Near-perfect literal divisor matching and compressed actual factorial residue at exterior prime squares

2 January 2027. AI-assisted proof note. This strengthens the prior actual wild-character mixing divisor bank (only an ε fraction of a single prime bin could be removed) by an additive-combinatorial conditioned random matching, then uses multiscale bins and the weighted literal prime-factor multiset of n!. At polynomial-height actual owners it strips essentially every prime copy above a polylogarithmic threshold into disjoint p²-trivial integer factors, leaving an actual residue carrier of log height O(n loglog n) instead of log n!~n log n. It does NOT establish rarity of the original owner.

## 1. Actual uniform multiscale character mixing

Fix a finite menu C of nonzero fixed signed shifts, and a fixed A>1. For X large choose a fixed C_0>12A and put Y=(log X)^(C_0). Let ε_X=1/loglog X and ρ=ε_X². Form a geometric mesh of bins

    I_j=(Y(1+ρ)^j, Y(1+ρ)^(j+1)] ∩ primes

starting just above Y and continuing until the upper endpoint exceeds 2X. There are O(log X /ρ) bins (X^o(1)). Denote bin upper endpoint B, P_j=|I_j|. Uniformly P_j≫ρ B/log B by the classical PNT with error exp(−c sqrt(log B)), which is o(ρ) for B≥Y (log B≥C_0 loglog X). Endpoint rounding is negligible.

For primes X<p≤X^A all nonprincipal characters modulo p² have primitive conductor p or p², hence ≤Q=X^(2A). For each bin apply the already audited ordinary primitive large-sieve amplification with

    k=ceil(log(Q²)/log B), T=B^k≥Q².

Ordered products of k tested primes have weight sum P_j^k and squared norm ≤k!P_j^k; characters extended by zero on noncoprime arguments cause no issue if a test happens to equal p. Every bad character with normalized mean magnitude>ε_X contributes >ε_X^(2k)P_j^(2k). The primitive LS at length T gives

    #bad << T k!/(ε_X^(2k) P_j^k)
         << (C k log B /(ρ ε_X²))^k.

Uniformly k log B≤log Q²+log B=O_A(log X), so the log of the last base is (1+o(1))loglog X. Also k≤(4A/C_0+o(1))log X/loglog X. Hence the bad count after union over all bins is X^(4A/C_0+o(1)). Select the unique underlying prime of each bad relevant primitive character and prune every physical row X≤n≤2X contacting it at exterior p>n in any menu shift. The usual fixed-shift factorial gap count is O_C(X^(2/3)) per selected prime. Consequently outside O_(C,A,C_0,η)(X^(2/3+4A/C_0+η)) rows, for any fixed η>0 with exponent<1, every actual exterior p≤X^A satisfies the ε_X character bound in EVERY bin, simultaneously for every nonprincipal character modulo p².

The identical argument also works in a sub-superpolynomial height range p≤H=exp(δ log²X/loglog X), using Y=X^a, any fixed 0<a<1, δ<a/24. There k log B=O(log²X/loglog X), the log-base is (2+o(1))loglog X, k≤(4δ/a+o(1))log X/loglog X, and exceptional exponent is 2/3+8δ/a+η<1.

No quadratic large-sieve epsilon optimization is needed: T need only be ≥Q², and the ratio T/P_j^k uses the actual bin upper endpoint B.

## 2. Actual weighted literal prime-factor bank

Fix a retained n∈[X,2X] and actual exterior p in the above range. Let G=(Z/p²)^× of size M=p(p−1). Take the list S of LABELLED copies of all primes Y<q≤n, with multiplicity v_q(n!). Let W be its length (the total number of prime copies). Treating copies as distinct objects is crucial; their residues need not be distinct. In either parameter range,

    c_a X ≤ W ≪ X loglog X,

by Mertens prime reciprocity sum and v_q(n!) bounds. In polynomial range the stronger W∼n(loglog n−loglog Y) up to O(n) holds, but is not needed.

The normalized mean of every nonprincipal character on the weighted list S is ≤2ε_X for all sufficiently large X. To see this, for each bin fully contained in q≤n (upper endpoint B≤n), give each tested prime its common minimum integer multiplicity m_j=floor(n/B). Since v_q(n!)≥floor(n/q)≥m_j, the common copies form a uniform bin bank with mean ≤ε_X. The remaining copies there number at most

    Σ_(Y<q≤n)(ρ n/q+1) + Σ_(q>Y) Σ_(b≥2) floor(n/q^b).

Indeed n/q−n/B≤ρ n/q and the two floors differ by at most one extra. The higher-power sum is O(n/Y), and the extra unit per prime totals O(n/log n). The only partially contained last bin has q>n/(1+ρ)>n/2, so multiplicity one; its total omitted copies are O(ρ n) even by counting all integers. Thus total omitted copies are

    O(ρ n Σ_(Y<q≤n)1/q + n/log n + n/Y +ρ n)=o(ε_X W).

For Y=X^a, the reciprocal prime sum is O_a(1) and W≫_a n, which verifies this assertion; for polylog Y, W≫n loglog n and the sum is O(loglog n). Each omitted item's character value has modulus one (all q≤n<p). Therefore the weighted list mean is bounded by ε_X+o(ε_X)≤2ε_X. This is a genuine factorial multiset, not a bank of arbitrary external residues.

## 3. General near-perfect conditioned product matching

Here is an elementary finite-group lemma. Let S be a labelled list of W elements of a finite abelian group G of size M, with every nontrivial normalized Fourier coefficient ≤2ε, where 0<ε<1/16. Let l≥4 satisfy

    M (4ε)^(l−3) ≤ W^(−3),

and set

    m_0 = ceil(C_1(l²/ε + l log(4 M W)/ε²)+2l),

with a sufficiently large absolute C_1. Assume W≫m_0 (as in our application). Then there is a partition into disjoint l-item blocks and a leftover of fewer than m_0+l items, such that each block has ANY prescribed target product in G (the targets may vary between steps).

Proof: successively remove a uniformly chosen ordered l-tuple of DISTINCT item labels conditional on its product being the next prescribed target g. Stop early if the maximum nontrivial normalized mean exceeds 4ε or the remaining size m<m_0+l. At any nonstopped state the empirical measure ν on the m remaining labels has nontrivial Fourier norm≤4ε, hence for j=l,l−1,l−2,l−3,

    Pr(product of j independent labels with replacement = g')
      = (1/M)(1+O(W^(−3)))

uniformly in target g', by Fourier inversion.

For j=l, the probability with replacement of a fixed pair of slots coinciding in ITEM LABEL and simultaneously product g is at most (1+O(W^(−3)))/(m M): condition on the coincident label, then the remaining l−2 slots mix. Union bound yields total distinct-product probability

    (1/M)(1+O(W^(−3)+l²/m)),

positive since m≥m_0≫l². Now fix a remaining label v. The probability that the first slot equals v, the total product is g and the labels are all distinct is

    (1/(m M))(1+O(W^(−3)+l²/m)).

Indeed after fixing that slot use the l−1 convolution; coincidences among remaining two slots cost O(1/m) times the l−3 convolution, and coincidences with v cost O(1/m) times l−2. The l possible positions of v are disjoint on distinct tuples. Dividing by the distinct-product probability proves the exact perturbative marginal law

    Pr(v is removed | current list and target) =
         (l/m)(1+O(W^(−3)+l²/m)),                            (1)

uniformly over all labels, targets, and current nonstopped sets. Residue repetitions do not matter: only labels are forced distinct.

For any fixed nontrivial character χ let Z be its complex normalized mean. If R denotes the sum of χ over the removed labels, (1) gives E[R | state]=lZ+O(l W^(−3)+l³/m). The new mean is Z'=(mZ−R)/(m−l), so conditional drift satisfies

    |E[Z'−Z | state]| ≪ l W^(−3)/m + l³/m²,

and |Z'−Z|≤2l/(m−l). The stopped process (constant after a stop) has deterministic decreasing sizes m=W−jl before stopping. Summing the drift bounds over all possible steps gives

    O(W^(−3) log W + l²/m_0)=o(ε)+O(ε/C_1),

and squared bounds of the centered real or imaginary martingale increment total O(l/m_0), since Σ_(j:m≥m_0) m^(−2)≪1/(l m_0). Apply Azuma–Hoeffding to the centered stopped increments and union bound over times (at most W) and real/imaginary parts of all M−1 characters. With C_1 sufficiently large, the probability that any centered accumulated increment has either component magnitude >ε/2 is <1/2: the bound per time/character is ≤2 exp(−c ε² m_0/l). On the complementary event every normalized complex mean remains below 2ε+ε/√2+ε/2<4ε (initial means at most 2ε, drift ≤ε/2). Therefore no early mixing stop occurs. The process reaches the prescribed small leftover. This proves existence of the matching with all target products and all labels distinct within and between blocks.

This argument only uses elementary Fourier inversion, conditional probability, and Azuma; the block length may grow polylogarithmically, and no fixed-uniformity hypergraph matching theorem is invoked.

## 4. Actual residue compression

In the polynomial p-height range above, M≤X^(2A) and W≪X loglog X. In the superpolynomial range, log M=O(log²X/loglog X). In both cases choose

    l=4+ceil((log M+3 log W)/log(1/(4ε_X))).

Then l=O_A(log X) in the polynomial range (sharper O_A(log X/logloglog X)) and O(log² X) in the superpolynomial range. The cutoff m_0 is polylogarithmic in X; for example O_A(log^4 X) and O(log^6 X), respectively, are conservative bounds. Thus W≫m_0.

Choose every block target equal to 1 modp². Each block product L_i is a nonempty integer made of actual factorial prime copies above Y; the products divide n! collectively, with multiplicities respected. The exact integer decomposition is

    n! = F_low · R · ∏_i L_i,
    F_low = ∏_(q≤Y) q^v_q(n!),
    L_i ≡1 modp²,
    R product of fewer than m_0+l labelled prime copies q>Y.

The L_i need NOT be pairwise coprime as ordinary integers because a rational prime may have several copies; this is a multiset partition, not a claim of private distinct prime support. Unlike the earlier disjoint single-bin banks, it removes all but polylog copies of the entire high-prime multiset. For genuine actual p²|n!+c we obtain the exact compressed congruence

    F_low R ≡−c modp².

It has log R=O_A(log^5 X) in the polynomial range and O(log^7 X) in the superpolynomial range. By Mertens partial summation,

    log F_low = Σ_(q≤Y)v_q(n!)log q ≤ n log Y +O(n).

Thus at polynomial owners p≤X^A the actual residue carrier has log(F_low R)≤(C_0+o(1))n loglog X, in place of log n!∼n log n. Its large-prime support consists of only polylog many prime COPIES. In the sub-superpolynomial range p≤exp(δ log² X/loglog X), any a>24δ, a<1, gives log(F_low R)≤(a+o(1))n log n. All statements hold outside the actual-row exceptional counts in Section 1, for the fixed finite shift menu. They do not assume the cofactor of n!+c is small.

One may choose arbitrary block residues instead of 1 without changing existence of the matching; the compressed congruence then has the explicit inverse product correction. For p²-owners choosing 1 is the natural literal divisor extraction.

## Scope

The original factorial relation is a huge exponent vector. This theorem makes a genuine reduction of its literal input mass (especially for polynomial-height owners) via many additional short product relations, rather than artificially varying the shift or field. It does not force the compressed carrier below p²: even O(n loglog n) log height is much greater than 2 log p, and its low-prime part can still be large. No arbitrary squareowner scarcity or fixed-shift squarefree-infinitude conclusion.

## 5. Complete bounded-support factorization at every retained actual squareowner (single-bin variant)

There is also a stronger exact factorization consequence which only needs the previous single-bin all-character mixing theorem (prior actual wild-character mixing divisor-bank note, constant 0<δ<1/24), combined with the new matching lemma. Fix an actual p²|n!+c in that theorem's retained height range. Let I, P, ε_X and l_1 be its single-bin prime set, size, mixing threshold and distinct-product length. Its y=T^(1/k) has log X−log y≤log X/(k−1)=O_δ(loglog X), so P≫_δ X/(log X)^(O_δ(1)); in particular π(2X)/P is polylogarithmic. Reserve exactly ONE literal occurrence of each q∈I in n!, a bank of distinct primes. By that theorem, initially choose a length-l_1 product R of distinct bank primes congruent to −c modp². This will be the only factor of the final decomposition not required to be 1 modulo p².

After taking out the reserved bank, the remaining integer is a product of at most π(2X) full prime-power factors (for a bank prime use its remaining exponent v_q(n!)−1 and omit zero exponents). Let

    J_0=floor(ε_X P/(16 l_1)),   K_0=ceil(π(2X)/J_0).

Both are defined for sufficiently large X, with J_0→∞ and K_0=(log X)^O_δ(1). Group those full prime powers into at most J_0 bundles B_i, each supported on at most K_0 rational primes. Every B_i is a p-unit. For each bundle, use the prior robust distinct-product assertion (valid after deleting up to ε_X P/4 bank primes) to choose l_1 still-unused bank primes of product U_i≡B_i^(−1) modp², and form L_i=B_i U_i≡1. The total removed from the bank, including R, is at most (J_0+1)l_1≤ε_X P/8 eventually, so all choices are legitimate and input prime copies are never used twice.

The leftover bank still has all nonprincipal normalized character means ≤2ε_X; apply Section 3 with every target 1 to partition all but polylog many leftover bank primes into short distinct-prime blocks V_j≡1 modp². Let W_0 be the product of the final leftover primes, or 1 if empty. Since the EXACT factorization of n! so far has R≡−c and every L_i,V_j≡1, and the marked owner is actual, necessarily W_0≡1 modp² as well. Thus we have

    n! = R · (∏_i L_i) · (∏_j V_j) · W_0,
    R ≡−c modp²,
    L_i,V_j,W_0≡1 modp².

Every factor in this decomposition is supported on at most (log X)^O_δ(1) distinct literal rational primes, and R itself is a product of l_1 distinct bank primes, log R=O_δ(log³ X). The potentially enormous prime powers are kept in controlled-support bundles, not hidden in a single giant complement. The V_j blocks are pairwise coprime and number (1−o(1))P/l, with l as in Section 3 at the new leftover bank size: this upgrades the earlier ε_X P/(4l_1) disjoint bank to a near-perfect partition of the mixed bank (the l compared to l_1 has a fixed-factor larger mixing margin). Each V_j is a pth power in Q_p and their rational classes mod p are independent by private prime factors. No claim of p²-owner rarity follows: this is a concrete near-complete decomposition of the actual single congruence into many controlled literal source relations.
