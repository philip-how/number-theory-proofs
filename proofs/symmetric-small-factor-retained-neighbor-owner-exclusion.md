# Symmetric small-factor diagonal forms and asymmetric native-owner determinant gains

**Scope:** AI-assisted mathematical proof note, checked by a separate review pass. No resolution of the fixed-shift cases of Erdős #1102 is claimed.

The earlier diagonal root/cofactor determinant tracked the original cofactor C0, which made the main retained-mass threshold log C0. That choice is not intrinsically required. The same exact local bases can track and inflate either literal factor, so the threshold can be the SMALLER factor. This is especially useful for actual repeated primitive owners whose log mass is much smaller than the whole primitive value. It is not a proof that their neighbors supply the needed retained mass.

## 1. Fixed polynomial direct symmetry

Fix b≥2 and fixed monic irreducible F∈Z[X] of degree d≥1, F(0)≠0, B=b^h, actual F(B)=P C>0, P=A^e (A≥2,e≥2) or arbitrary positive integer factor. At nonbase primes allow retained actual divisors of A±1 (or fixed P-offsets) and fixed C-offsets C−a, values nonzero. Assign each prime to at most one offset per menu, summing both valuations across the two menus when present. Root-neighbor valuation divides the corresponding P−(±1)^e by factorization, only parity of e needed in local forms. Let M be the effective combined log mass, U support radical.

Choose any tracked factor L∈{P,C} and denote the other by K. The coordinates

    x=(1,B,…,B^(d−1),F(B),L)

have arch sum [d(d+1)/2]h log b+log L+O_F,b(1). At base primes replace F(B) by B^d via lower monomial subtraction. This cancels the whole leading arch sum. At each nonbase retained prime assigned an offset for K and one for L, translate the last two rows to F(B)−a_K L and L−a_L, respectively, keeping the lower monomials. If a factor is the root P=A^e, its offset is the parity-fixed d_1^e, with valuation at least that of the retained A−d_1. Omit either translation if unassigned. The matrix is triangular of determinant one, and F(B)−a_K L=(K−a_K)L. Thus the arch sum less all guaranteed finite valuation gains is ≤log L−M+O(1). This is symmetric in the literal factors, not merely a relabeling of the retained valuation assumptions.

In particular, invoke the same named verified effective Subspace theorem and threshold exactly specified in the prior growing-support note (primary statement https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean and verification report https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/index.html ). For fixed γ<1, a<1/6, support logU≤h^γ and

    M−min(logP,logC) ≥ h/(log h)^a                 (1)

exclude all sufficiently large actual rows with logP,logC→∞. Indeed choose the smaller tracked factor L, split into two choices, and run the previous fixed-polynomial threshold with t+1 a sufficiently large constant multiple of (log h)^a. All form lists and their coefficient heights are fixed. The relation A0(B)+V L=0 has bounded coefficient log height. If F∤A0, L divides a nonzero bounded resultant; otherwise K fixed as a bounded ratio of coefficients; V=0 nonzero A0 impossible for large B. Either contradicts both factors tending to infinity. The proof uses the named theorem, not independently rerunning Lean.

For example on b^h+c with fixed c≠0 (F=X+c), if P=p^e is an actual repeated prime power of log size o(h/(log h)^a), then any literal complementary C-neighbor retained mass alone ≥2h/(log h)^a with support logU≤h^γ would be excluded, provided P→∞. There is NO need for that cofactor-neighbor mass to be comparable to log C∼h. The fixed polynomial result applies to both homogeneous and independent signed shifts.

## 2. Adaptive primitive layer symmetry with the extra inflation coordinate

For actual Φ_N(b)=P C0, choose either literal tracked factor L∈{P,C0}, let K be the other. For adaptive squarefree core d0|N, h=N/d0, B=b^h, F0=Φ_d0, exact inflation F0(B)=E Φ_N(b)=K (E L). Inflate the TRACKED factor, L'=E L. At large E use

    x=(1,B,…,B^(d−1),F0(B),L',E), d=φ(d0).

At base primes the same polynomial subtraction gives B^d. At nonbase retained primes choose the triangular rows

    F0(B)−a_K L',    L'−a_L E,    E.

These evaluate to (K−a_K)L', E(L−a_L), E, gaining the literal retained masses of BOTH original factors, whether the tracked factor is root P or cofactor C0. The coefficients are fixed after parity/menu split, not of height logE. The arch sum minus guaranteed finite gain is now

    ≤ log L+2log E−M+O_b(1).                      (2)

As long as inflation logE=o(the margin), either factor may be tracked. This even removes a potential factor-two penalty on logP that would arise from adding an EP coordinate while keeping P separately.

The exact relation from the effective theorem or elementary determinant is

    A0(B)+V E L+W E=0, deg A0≤d.

Hence E|A0(B). If F0∤A0, E divides the nonzero integer resultant Res(F0,A0). If F0|A0 (including zero), put A0=u F0 (u integer by monicity); dividing by E gives

    L(u K+V)+W=0.

If W≠0, L divides W. If W=0, nontrivial relation forces u≠0 and fixes K=−V/u. These are the same divisor/other-factor locks no matter which literal factor was chosen. When E has small log height, the coordinate E can be omitted by using moving offset a_L E on the 1 coordinate; coefficient-height and resultant estimates in the previous effective proof remain valid, or when E is a fixed menu value the elementary integer determinant has no coefficient-height restriction on such triangular translations.

Consequently **all three prior adaptive combined-neighbor results hold with tracked log L in place of log C0**, including:
* density-one simultaneous inherited ranks N|2n, N≥n^ξ, with logP,logC0≥logN, support logU≤N^γ, and M−min(logP,logC0)≥N/F(N), logF=o(log_3N), by the named effective Subspace theorem (previous exact large/small E branches). Choose L by the smaller log factor and split into two cases; the one global small-core/omitted-reciprocal selection is independent of that choice.
* the unconditional integer determinant density-one native rank result for log L∈[Z,2Z], Z=R^(1−o(1)), M≥(1+η)log L, U≤R^γ, γ<1, now for either literal factor. E log=o(Z) but near-linear lower height on the earlier density-one rank selection. The E lock uses private high-order inflation parts; L lock uses private high-order tracked factor mass. If K is fixed, split logK≥ηZ/(10J) (private) versus small K, where J bounds the other-factor menu size. In the small-K sector, tracked-factor retained mass alone exceeds (1+η/2)log L; vector (1,L) with translations L−a_L gives rank-one grids and L fixed with private part. This works even if L=P, since A±1 valuations divide P−(±1)^e.
* the unconditional simultaneous inherited-rank version with prescribed U≤T^u(T), u(T)→0, near-linear Z(T) for either tracked literal factor. The earlier one global physical selection and zero/one omitted-prime fixed E menu, multiple omitted-prime close-pair exclusion and E private lock remain literally unchanged. In the fixed E menu use coordinate L'=EL; local tracked offset a_L E is fixed inside the menu. In the large E case use (2).

These deductions only replace the trackable coordinate and the three exact relation alternatives; every previous logarithmic bound and threshold, private mass argument and support/grid count uses log of the tracked factor, not its identity. The earlier proof's assumption on a small other factor was purely the bound J(logK+O(1)) on that menu's retained log mass, valid both for direct offsets and root offsets.

## 3. Unconditional asymmetric margin for actual smaller native owners

There is a further stronger direct integer determinant when the actual tracked factor is a native owner whose prime support is automatically private across rank rows, even if its log mass is much smaller than the determinant gap.

Fix D≥1,b≥2, F=Φ_D, h∈(R,2R], B=b^h. Suppose an actual repeated factor P=p^e (prime p, e≥2) of F(B) has ord_p b=D h, and let C=F(B)/P. More generally P may be composite provided a selected part of it, of log mass at least a fixed positive proportion of logP, is supported on primes of exact order D h. Let fixed parameters satisfy

    0<β<1,   β≤λ≤1,   γ≥0,
    log P∈[R^β,2R^β],
    U≤R^γ,    M−log P≥R^λ.                         (3)

The same combined literal neighbor data are understood. Then the number of actual h rows satisfying these conditions is

    R^(γ+2−λ−β+o(1)),                              (4)

in particular a power-saving density-zero exclusion whenever λ+β>1+γ. No named theorem is used here. It applies in particular to actual native owners in b^h−1 (D=1) or b^h+1 (D=2). It does not claim privacy for an independent nonhomogeneous shift or ordinary LTE-only owner at an inherited smaller order.

Proof: choose tracked L=P in §1. Write G=R^λ, Z=R^β, so Z≤G. Split h into bins of width H0=floor(G exp(−K logR/loglogR)) with K large enough for divisor-function losses. Split logP∈[Z,2Z] into a constant number of bins of width ≤εG. Trim actual retained mass to O(G), retaining gap at least G/2 (possible since Z≤G and per-factor deletion overshoot≤logU=O(logR)); fix U, all menu assignments and exponent parity; round retained log masses downward with step εG/(1+ω(U)). As in the earlier determinant proof, stars-and-bars costs constant^ω(U)=R^o(1) grids per U, total loss O(εG). All arch/base column extrema vary by O_F(H0)+εG; factorial determinant loss is bounded. With ε sufficiently small the product formula forces the actual vectors within a grid to have rank ≤d+1, since the local triangular forms gain more than the arch/base cost by a fixed positive multiple of G. There are at most R^(γ+1−λ+o(1)) grids over all h bins (also λ=1, since H0≪R by a subpower factor).

An integer relation chosen by actual minors has degree≤d polynomial form A0(B)+VP=0 and coefficient log heights O(R). If F∤A0 then P divides a nonzero integer resultant of log size O(R). The selected native portions of distinct actual rows are pairwise coprime WITHOUT needing an order cutoff near H0, since exact order D h differs for distinct h. Each such part has log mass ≫Z, so at most O(R/Z)=R^(1−β) rows occur in a resultant-locked grid. If F|A0, relation fixes C (nontriviality handles zero alternatives); since β<1, log C=log F(B)−logP≍R. The ordinary cyclotomic low-order inventory bounds the full log mass of primes of order≤D H0 in F(B) by O_b,D(H0 τ(Dh)+logR)=o(G)≤o(R), including the prime 2 separately. Thus fixed C has a prime of order>D H0 and cannot occur in two distinct h in the same bin. Any polynomial-root degeneracy gives only O(d) rows. Multiplication of the grid count by R^(1−β) proves (4).

At λ=β this reduces to the earlier symmetric threshold with count γ+2−2β. At λ>β, the large retained-neighbor margin permits much wider h bins while native privacy still locks the smaller actual P. For instance β=1/3, λ=.8 and U≤R^.1 yield exponent .966…<1, even though logP is only R^(1/3) and cofactor log mass ≍R. This is a genuine intermediate-owner structured exclusion, not a statement about generic repeated owners or fixed-shift squarefree infinitude.

## 4. Actual nonhomogeneous high-level-order owners: ordinary or surplus high roots

The same asymmetric determinant exponent (4) holds for any fixed monic irreducible F∈Z[X] of degree d≥1 and nonzero constant term, not just cyclotomic, with the following actual replacement for native privacy. All other hypotheses (3) remain fixed. Choose the same H0=floor(R^λ exp(−K logR/loglogR)). Require that some selected part V_P|P of log mass ≫logP consist of prime powers q^j (one selected exponent per prime) such that q does not divide b or the fixed nonzero discriminant of F and

    ord_(q^j) b > H0.                                (5)

In particular if P=p^e is an ordinary actual repeated prime power with p>R^λ, where ordinary means v_p(b^r−1)=1 for r=ord_p b, then ord_(p^e)b=r p^(e−1)>H0 by LTE (p odd, omitting fixed exceptional primes); (5) is automatic. The same holds at arbitrary native/wild depth if the actual selected depth e exceeds v_p(b^r−1) and p>R^λ. Thus this version covers actual independent shifted powers b^h+c, fixed c≠0, in those high-level-order sectors, even when no prime is native in the homogeneous sense. High-index plateau owners with small actual prime-power order are not claimed excluded.

The local determinant, grid count and integer relation remain exactly as in §3. If F∤A0, every P divides the fixed nonzero resultant Res(F,A0). The selected high-level prime powers have bounded multiplicity across h rows in a single grid, as follows. Fix any q appearing in selected parts of several rows and choose the smallest selected exponent j_min of q among those rows. Every such row satisfies F(b^h)≡0 mod q^(j_min). The prime q does not divide the monic polynomial's discriminant, so its distinct mod-q roots are simple; by Hensel uniqueness there are at most d roots mod q^(j_min). Since the actual minimum selected prime power itself satisfies (5), all b^h residues modulo q^(j_min) are distinct for distinct h in the H0 bin. Therefore this q can occur in at most d rows. Moreover its selected exponent in each row is at most its valuation in the fixed resultant. Hence the product of all selected actual parts V_P across the grid divides |Res(F,A0)|^d. Each has log mass ≫R^β, so at most O(R/R^β) rows occur as before. This argument deliberately uses the ACTUAL minimum depth among rows, not an assumed fixed global exponent or uniform ordinary depth.

If F|A0, relation fixes C, with log C≍R by β<1 and log F(b^h)=d h log b+O(1). This branch also admits a general full-valuation privacy replacement without a cyclotomic order inventory. For two distinct rows h<h′ in the bin put s=h′−h≤H0. The polynomials F(X), F(b^s X) are coprime over Q: irreducibility and equal degree would otherwise make them associates; the same nonzero constant term forces their scalar ratio to be 1, but their leading coefficients differ by b^(sd)>1. Their nonzero integer resultant has log absolute size O_F,b(s+1) by the fixed-size Sylvester determinant. The fixed factor C divides both F(b^h) and F(b^s b^h), hence divides the resultant. This would force log C≤O(H0+1)=o(R), contradiction. So C-fixed gives at most one row per bin, and all polynomial-root degeneracies as before.

Combining both branches proves exactly (4) with the broader actual high-level-order assumption. No estimate for the global frequency of such prime-power orders has been inserted; privacy is conditional on (5), automatic in the stated ordinary/high-surplus sectors at p>R^λ. For fixed depths e, logP≥R^β ensures p>R^λ eventually.