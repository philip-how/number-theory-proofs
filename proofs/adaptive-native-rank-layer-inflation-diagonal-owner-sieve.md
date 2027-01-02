# Adaptive native primitive-rank factor inflation and intermediate owner exclusion

This specializes the independently checked cyclotomic-layer determinant and private-cofactor resultant lock to a moving rank decomposition. A repeated owner whose complementary factor in its own exact primitive layer is subexponential can be very far from maximal in the entire shifted power. The result transfers the actual retained root-neighbor mass condition from that layer to an adaptive larger cyclotomic evaluation, allowing many composite ranks, and then simultaneously excludes inherited ranks above a fixed power on density-one rows.

## 1. Adaptive polynomial layer and main statement

Fix integer b≥2, R→∞, integer ranks N_0∈(R,2R], and real constants β∈(0,1), γ≥0, η>1−β, κ≥0 with β>2κ. Suppose an actual integer factor P=A^e with e≥2 divides M_0=Φ_(N_0)(b), and the actual primitive cofactor C_0=M_0/P satisfies log C_0∈[R^β,2R^β]. For the retained root-neighbor conditions take offsets +1 or −1 only (permitting arbitrary depth by parity), with retained actual divisors of A±1, support radical U≤R^γ, and effective retained log mass M_ret≥(1+δ)log C_0, fixed δ>0. At every base prime q|b cap retained root-neighbor valuation by the available exponent h v_q(b) in the adaptive layer below, or simply omit all base primes from retained mass; this is a stated actual condition. For the simplest formulation take the latter restriction. Assign within overlapping root offsets to one strongest retained valuation at the bounded menu loss. No retained primitive C_0-neighbor assumption is used.

Assume a squarefree divisor d0|N_0 with d0≤R^κ contains all prime factors q|N_0 with q≤R^η. (It may also retain some larger primes.) Then the number of such ranks N_0 is at most

    R^(γ+3κ+2−2β+o(1)),                               (1)

uniformly over the existential choice of d0. If the displayed exponent is <1, the count is power-saving. For a fixed d0≤R^κ the sharper exponent γ+2κ+2−2β+o(1) holds. If d0=R^o(1), all menu and degree losses are subpowers, giving γ+2−2β+o(1). The result can also be stated for an arbitrary factor P with direct P-neighbor offsets in a fixed finite menu, by the same determinant proof. The repeated-owner form explicitly handles moving prime e.

## 2. Exact inflation and preservation of the cofactor scale

Put h=N_0/d0, F=Φ_(d0), d=φ(d0), B=b^h. Every primitive N_0-th root raised to h has exact order d0, so the monic polynomial Φ_(N_0)(X) divides Φ_(d0)(X^h) in Z[X]. Evaluating at b gives M_0 | F(B) and F(B)=E M_0 for an actual integer E≥1.

The uniform arch estimate log Φ_D(b)=φ(D) log b+O(1), valid for all D,b≥2 by Möbius inversion (as in the earlier audited relative-abc layer theorem), gives

    log E = [h φ(d0)−φ(N_0)] log b+O(1).
    h φ(d0)−φ(N_0)
       =N_0[∏_(q|d0)(1−1/q)−∏_(q|N_0)(1−1/q)]
       ≤ N_0 Σ_(q|N_0,q∤d0)1/q.

Every omitted prime exceeds R^η and there are O_η(1) such primes. Hence log E=O_b,η(R^(1−η))=o(R^β). The same actual P=A^e divides F(B), with new cofactor C=E C_0 and log C=(1+o(1))log C_0∼R^β. The retained root-neighbor data do not change at all. Thus their strict margin transfers to M_ret≥(1+δ/2)log C for all large R. If base-prime caps are used they are assessed at the actual h, as stated. This is physical inflation of an actual layer, not a replacement by an abstract cyclotomic value.

## 3. Uniform determinant count at the full-rank scale

For fixed d0, exponent h∼R/d0 and polynomial degree d≤d0. The earlier cyclotomic-layer determinant uses coordinates (1,B,…,B^(d−1),PC,C). Its base cancellation is exact and the arch error in F(B) is O(1), uniformly d0, by the same cyclotomic logarithm estimate. The arch coordinate magnitudes are all exp(O_b(R)) because d h≤R·O(1). Retained root offsets ±1 need only the two parities of e, as already proved. Set Z=R^β and exponent-bin width

    H0=floor(Z/(d+1)^2 · exp(−K log R/loglog R))

for sufficiently large absolute K. It grows since β>2κ, and h-variation causes only O(d² H0)≪Z arch/base loss. The low-order private mass proof now needs threshold d0 H0 because shared primes divide b^(d0 h)−1 and b^(d0 h′)−1. The order inventory mass is

    ≪_b d0 H0 τ(N_0)+log R = o(Z),

uniformly since d0/(d+1)^2 is bounded absolutely by the elementary φ bound, and the divisor-function loss is absorbed in H0. Thus each C has a selected high-order divisor of log mass ≫Z, pairwise coprime across distinct h within the short bin. If P is fixed, it too has a high-order factor, because log P≍φ(N_0) log b≫R/loglog R while the full low-order mass is o(Z).

The mesh and support counting are the same as before: trim to O(Z), use finitely many log C bins, valuation mesh εZ/(1+ω(U)), and fixed neighbor menu assignments. Factorial log determinant O(d log d)=o(Z). There are R^(γ+o(1)) support/grids per exponent bin. Here the NUMBER of exponent bins improves from the crude R/H0 to O(R/(d0 H0)+1) = O(R d/Z · R^o(1)), using d≤d0≪d loglog(3d) and κ small enough that h-range grows. The displayed bound absorbs the +1.

To obtain a low-height relation, after the unimodular transform replacing PC by B^d, scale columns B^j by b^(−j h0) with h0 the first exponent of the bin. Integer Cramer minors in (1,T,…,T^d,C), T=b^(h−h0), have log height O_b(d²H0+Z+d log d); the C column occurs at most once per determinant term. Replacing T=B/b^h0 and clearing denominators by b^(d h0) yields nontrivial A(B)+V C=0 with log coefficient heights O_b(R), not O(dR), since d h0≪R. Unit-circle roots give log coefficient height O(d) for F. If nonconstant relation polynomial A is coprime to F, the resultant has log absolute size O_b(dR), and C divides it. Private high-order parts therefore yield O(dR/Z) candidate rows per bin/relation. If F|A, P fixed as above and at most one row; if V=0, there are at most d roots (absorbed); the fixed-C branch is at most one by its private high-order component. These cases use irreducibility of Φ_(d0).

Multiply the number of bins O(R d/Z · R^o), grid count R^(γ+o), and rows per relation O(dR/Z) to obtain R^(γ+2κ+2−2β+o) for fixed d0. There are at most R^κ choices of d0, proving (1).

## 4. Many actual ranks admit the small-factor decomposition

Take d0 to be the product of all distinct prime factors of N_0 at most R^η. Over integers R<N_0≤2R its average log is

    (1/R) Σ_(R<N_0≤2R) log d0
       ≤ Σ_(q≤R^η) log q/q + O(R^(η−1))
       = (η+o(1)) log R

for fixed η<1, by the usual Mertens log-prime sum and prime-power counting (the error may be bounded by R^(η−1) times an absolute constant using Chebyshev). Thus by Markov at most (η/κ+o(1))R ranks violate d0≤R^κ, for κ>0. Choose β near 1, η>1−β but η<κ, and γ+3κ<2β−1 (also β>2κ). Then a positive lower proportion of genuine ranks satisfies the decomposition; the stated actual retained smooth-neighbor owner profile is excluded on all but a power-saving set of those. By taking β sufficiently near 1 and η correspondingly small that proportion can be close to one (parameters fixed per theorem). This is not a density claim about the retained neighbor condition itself.

## 5. Simultaneous transfer to inherited ranks

Let the preceding fixed parameters be such that (1) has exponent strictly less than one, say 1−δ0. Call a rank N_0 exceptional if it contains an actual primitive-layer power and cofactor/retained profile satisfying the theorem's assumptions. All dyadic rank intervals have O(T^(1−δ0)) such N_0∼T, after reducing δ0 to absorb subpowers. For any fixed ξ∈(0,1), the number of exponents n∈(R,2R] divisible in 2n by some exceptional N_0≥R^ξ is at most

    ≪ R Σ_(T dyadic, R^ξ/2≤T≤4R) T^(−δ0)
     ≪ R^(1−ξδ0).

Indeed each rank N_0 has O(R/N_0) multiples in 2n in that range, absorbing the +1 since N_0≤4R. On all other exponents, every large inherited native rank dividing 2n avoids this actual primitive-layer profile simultaneously. For plus powers restrict to the usual compatible order parity; unioning all divisors of 2n only enlarges the exception. This is about primitive factors Φ_(N_0)(b) themselves: if an ordinary prime acquires its square only by LTE at the larger n, its depth-one primitive factor is not tested by the present repeated-power hypothesis. For a genuine native squareowner whose primitive layer has the profile, the transfer is literal, even if the owner is extremely intermediate in the complete b^n±1 value because of other layers.

Arbitrary primitive-layer cofactors, missing retained smooth-neighbor mass, and fixed-shift squarefree-infinitude remain outside scope.

## 6. Density-one adaptive rank theorem at near-linear cofactor logarithms

The adaptive construction is more efficient when the cofactor log scale is near-linear instead of a fixed smaller power. Let Z=Z(R) with log Z/log R→1 and Z≤O(R), Z→∞; equivalently Z=R exp(−F(R)) with F(R)=o(log R), allowing bounded negative F (the constant comparable scale). Fix γ<1 and η0>0. On ranks N_0∼R, suppose log C_0∈[Z,2Z], retained root-neighbor offsets ±1 have support radical ≤R^γ and effective mass ≥(1+η0)log C_0, with the same base-prime convention as before.

Choose threshold T=exp(2 max(0,F(R))+3 loglog R)=R^o(1), and let d0 be the product of all distinct prime factors of N_0 at most T. By the earlier averaging calculation, mean log d0 ≤log T+O(1)=o(log R). Choose the deterministic cap

    log d0 ≤ sqrt(log R · (1+log T)) = o(log R).

The proportion violating it is O(sqrt((1+log T)/log R))=o(1) by Markov. On all remaining ranks d0=R^o(1). Every omitted prime exceeds T, and there are at most log(2R)/log T of them, so the exact layer inflation E satisfies

    log E ≪_b R log R/T = o(Z).

Indeed R/Z≤exp(max(0,F)), while T has both its squared factor and (log R)^3. The retained root mass margin again transfers to log C=log(E C_0).

For each such d0 use the very same determinant bins H0=Z/(φ(d0)+1)^2·exp(−K logR/loglogR)=R^(1−o(1)); h∼R/d0 gives R^o(1) bins. This still keeps base/arch variation negligible relative Z, low-order total log mass o(Z), and determinant factorial error o(Z). Scaled relation coefficients have logarithmic height O(R), fixed resultant O(dR)=R^(1+o(1)), so only R^o(1) rows per graph by the private selected cofactor mass. The entire menu d0≤exp(sqrt(logR(1+logT))) costs R^o(1). Hence the eligible-rank exceptional count is

    R^(γ+o(1)),

a genuine power saving. The ineligible ranks themselves are o(R), so the stated actual owner profile is excluded on a density-one set of all native ranks for every such prescribed near-linear log-cofactor scale Z, including comparable constant multiples of R.

In this last regime P may not have the near-maximal height log P≈log Φ_N0 assumed informally in the earlier sublinear discussion. The fixed-P case still has a high-order prime: a nonzero retained root-neighbor mass at least Z with the fixed ±1 menu is at most 2 log A+O(1) ≤log P+O(1) for e≥2. More generally any finite direct P-neighbor menu contributes O(log P+1), so its mass ≥Z implies log P≫Z. The total low-order mass in F(B) remains o(Z), so fixed P contains a high-order prime and can occur in only one short exponent bin row. The same reasoning deals with composite integer roots of arbitrary depth, parity split as before.

Thus this extension reaches actual complements of exponential size in the original rank, conditional only on the stated actual retained neighbor mass and small radical, with neither GRH nor any abc input. It does not say the retained profile is generic. The adaptive inflated layer may have other factors, but its extra logarithmic mass o(Z) is strictly absorbed by the prescribed margin.

## 7. Simultaneous inherited near-linear profiles without accumulating Markov losses

For the near-linear logarithmic scale of §6, one must not simply sum the ineligible-core density estimates over O(log R) rank dyads: the individual Markov error need not decrease at that rate. Instead control the adaptive cores of all divisors of one physical exponent simultaneously.

Fix ξ∈(0,1) and a prescribed function Z(T)=T exp(−F(T))=T^(1−o(1)) on large rank scales T, with Z(T)≤O(T). For n∼R we will test all N_0|2n with N_0≥R^ξ, using dyadic rank scales T∈[R^ξ/2,4R]. Let
    Y_max=max_{T in these dyadic scales} exp(2 max(F(T),0)+3 loglog T).
Since F(T)=o(log T) as T→∞, log Y_max=o(log R) uniformly over these finitely many scales (replace F by the worst ratio beyond R^ξ/2). The expected log of the radical of the small-prime part of 2n supported on q≤Y_max is O(1+log Y_max)=o(log R) by the same Mertens averaging. Thus outside o(R) physical exponents it is at most
    exp(sqrt(log R · (1+log Y_max)))=R^o(1).
For every N_0|2n above R^ξ, its adaptive small-prime core divides this one radical, so all its cores are simultaneously at most R^o(1), and hence T^o(1) uniformly as T≥R^ξ/2. This is eligibility with one enlarged deterministic subpower cap, rather than the per-rank-scale cap of §6.

On each dyadic rank interval T∼N_0, run the already proved eligible-rank determinant with this uniform enlarged cap. Its proof only requires d0=T^o(1), and all errors are uniform over these intervals since the cap and log Z/log T−1 tend uniformly to zero. Hence each such rank interval has T^(γ+o(1)) qualifying exceptional ranks with the corresponding prescribed near-linear cofactor scale/margin and retained support radical threshold T^γ. Summing the number of their multiples in 2n as in §5 gives at most
    R Σ_(T dyadic, R^ξ/2≤T≤4R) T^(γ−1+o(1))
       = R^(1−ξ(1−γ)+o(1)),
for γ<1. Add the single o(R) physical-exponent core exception. Thus on a density-one set of n, **every** inherited primitive rank N_0≥n^ξ dividing 2n simultaneously excludes the stated near-linear logarithmic cofactor/retained root-neighbor profile, with no assumption on prime rank, no GRH, and no accumulated density loss over divisors. Ordinary LTE-only depth increases are not being treated as repeated primitive factors; the tested power must divide the literal Φ_(N_0)(b).
