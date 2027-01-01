# Exact order multiplicity improves rough-modulus reciprocal mean to exponent ν/2

1 January 2027. This improves the earlier rank-two polynomial mass-concentration theorem without assuming bounded factor count. It does not bound unrestricted cofactor size or exclude square owners.

## 1. Rank-independent rough mean

Fix even one non-torsion rational generator A (or a finite set of non-torsion generators); for support-coprime moduli m write D(m) for the lcm of their multiplicative orders. Let 0<ν<1 and 0<λ<ν/2. Then

    Σ_{2≤m≤x, P^−(m)>exp((log x)^ν)} 1/D(m) ≪ x^(1−λ).

More strongly each fixed exponent fibre D(m)=n≤x has O(x^(1−λ')) elements for every fixed λ' between λ and ν/2. The same holds for rough ideals in a fixed number field with a non-torsion S-unit, where m is replaced by its norm and D is the exponent of the generated subgroup modulo the ideal.

Proof: write L=log x, Y=exp(L^ν), σ=1−λ'>1/2. For fixed order d, prime dyad P≤q<2P, the number of primes with D(q)=d is O(min(d,P/d)): they all divide the nonzero rational numerator A^d−1 of logarithmic height O(d), and q≡1 modd. Nonempty bands satisfy d<2P, so endpoint +1 terms are absorbed. Finitely many excluded support primes and d=1 cause no issue. Thus

    Σ_{q>Y, D(q)=d} q^(−σ) ≪ min(d^(1−2σ), d Y^(−σ)).

Indeed dyadic contributions are bounded by min(d P^−σ,P^(1−σ)/d). The latter increases up to P=d², then the former decreases. Summing two geometric series gives d^(1−2σ); summing the former alone for P≥Y/2 gives d Y^−σ (constant harmless).

Choose t with 1−ν<t<2σ−1, possible since λ'<ν/2. Splitting d at √Y shows

    min(d^(1−2σ),d Y^(−σ)) ≤ Y^(-(2σ−1−t)/2) d^−t.

For d≤√Y use d^(1+t)≤Y^((1+t)/2), and for d≥√Y use d^(−(2σ−1−t))≤Y^(-(2σ−1−t)/2). Thus summing over d|n gives ≪Y^−c σ_{−t}(n), where c>0 fixed. Uniformly n≤x, log σ_{−t}(n)=O(L^(1−t) loglog L)=o(L^ν), by bounding the divisor product with the smallest O(L) primes, and a standard prime harmonic/power sum bound (or using the crude sum over all integers ≤O(L logL), still o(L^ν)). Therefore the first Euler sum over permissible q>Y with D(q)|n is exp(−c' L^ν). Higher powers contribute O(1) since 2σ>1, without imposing lifted conditions. Rankin's Euler product count of rough m with D(m)=n is O(x^σ). Summing over n≤x with weight 1/n proves the asserted reciprocal bound, absorbing log x by λ'>λ.

Number-field proof identical: prime ideal norm q=p^f lies in 1 modd, exact order d forces prime ideal to divide A^d−1 after clearing S-unit denominator, logarithmic norm O_A(d); at most [K:Q] ideals have any given prime-power norm. Prime-power norms in a progression are a subset of integers, giving the same O(P/d) bound. D(ideal)≤Norm(ideal) by subgroup order ≤unit group cardinality. Higher Euler terms converge for 2σ>1, by standard Dedekind zeta Euler convergence in Re s>1 (or direct bounded degree comparison). No rank independence required apart from existence of one non-torsion generator.

Compare rank-k prior [the earlier rank-dependent rough mean](rough-joint-order-polynomial-saving-actual-smooth-mass.md): combining yields any

    λ < max(ν/2, ν/(1+1/k+ν)).

Exact-order improvement wins for ν>1−1/k. It is not valid to replace this by λ=1/2 for any fixed ν<1; the limit is approached as ν→1.

## 2. Direct arbitrary-factor actual simple cofactor concentration

Use [the bilinear composite-modulus proof](bilinear-hyperbola-actual-divisor-polynomial-smoothness.md), with its fixed signed coprime independent shift |C|>1, fixed finite nontrivial rational residue menu aV≡β modn, aV≠β, V|b^n+C and V≤n^(1+δ). Replace its rough reciprocal and fixed-D count exponent λ by the exponent from §1 (or combined rank-two bound).

Explicit parameters in that proof: forced smoothness q|V⇒q≤X^(1.5δ+ε0) off a power-saving exceptional set; strip G=gcd(rad V,φ(rad V))≤X^(δ+ε0) to obtain squarefree R with gcd(R,D(R))=1. If rough radical exceeds X^(δ+δ/λ+ε), select an actual rough divisor d of the stripped R between X^α and X^(α+1.5δ+ε0). The bilinear composite estimate succeeds when

    α>δ/λ,   γ=α+1.5δ+ε0 < min(1,(1−2δ)/(1−λ)).

Indeed low-D main and additive count from fixed fibre/reciprocal bound are O(X J X^(−λα+o(1))), and high-D hyperbola count in a d band scale P is O(X^o [P+J √X P^((1−λ)/2)]) by Cauchy on reciprocal rough D. Here J=O(X^δ). Consequently for fixed λ satisfying these strict inequalities with α slightly larger than δ/λ, density-one integer rows n (and relative-density-one prime rows) have

    prod_{q|V, q>exp((log n)^ν)} q < n^(δ+δ/λ+ε).
    If V squarefree: prod_{q|V, q≤exp((log n)^ν)} q > n^(1−δ−δ/λ−2ε).

Since λ can approach 1/2 as ν→1, the first strict condition γ<1 tends to 3.5δ<1, and the second tends to 3.5δ<2−4δ. Hence this conclusion is available for every δ<4/15 (formerly δ<5/22) by choosing ν near1 and λ near1/2, all margins fixed. At δ<4/15 the limiting smooth mass exponent 1−3δ stays >1/5. For actual private singleton on prime-row mismatch AP, V=M_r is squarefree, so this is a substantial cofactor concentration without any bound on number of factors.

Under the separate unproved hypothesis H: Σ_{q≤Y}1/D(q) ≪ loglog(3Y) for rank-two joint order, the Brun–Titchmarsh argument then excludes this entire small-simple-cofactor regime, conditionally M_r>r^(19/15−ε) (formerly 27/22). H is not proved and not known here to follow from GRH. Unconditionally, smooth mass can be accommodated by many very small distinct primes; this is the remaining obstruction, not a contradiction. No theorem about wholly squarefree fixed rows follows.

## 3. Largest-first rough selection and finite crossing-length LCM treatment: δ<6/19

A sharper actual mass result uses the already verified pair almost-smooth theorem and k-prime LCM bounds from [the joint-order LCM theorem](exact-order-multiplicity-lcm-actual-almost-smooth.md). For every fixed δ<6/19 the same rough radical/smooth mass conclusions of §2 hold with ν sufficiently near1, λ sufficiently near1/2. No bound on Ω(V).

Here δ<8/25, so the previous pair screen applies: outside a power-saving set of rows, all distinct primes of V are ≤X^(1.5δ+ε0), and all but its largest ≤X^(.8δ+ε0), with arbitrarily small fixed ε0>0. As before strip G, then suppose remaining rough product exceeds X^(δ/λ+ε−ε0). Choose α slightly above δ/λ and sufficiently close to 2δ by λ near1/2. Sort remaining rough primes decreasingly and multiply until the product first reaches X^α. This gives actual squarefree d|V, gcd(d,D(d))=1. Its crossing length k≥2 since 1.5δ+ε0<α.

If k=2, d≤X^(2.3δ+2ε0). If k≥3, the last prime has log ≤min((.8δ+ε0)logX, α logX/(k−1)): the preceding k−1 primes are at least as large and their product <X^α. Thus

    X^α≤d≤X^[α+min(.8δ+ε0,α/(k−1))].

If k≥7 (arbitrarily many factors allowed), this gives γ≤(7/6)α, near (7/3)δ. Apply generic rough composite hyperbola in §2. Conditions γ<1 and δ+γ(1−λ)/2<1/2 hold since in the λ→1/2, α→2δ limit γ<1 and δ+7δ/12<1/2 precisely δ<6/19. Low-D main λ α>δ holds by choosing α strictly above δ/λ.

If k=2,...,6, use fixed k LCM inventory directly instead of generic rough mean. For each tuple fix dyadic prime/order bands with Z the product of prime scales; actual crossing guarantees Z≫X^α, and Z≪X^γ with γ above. Since selected d divides R with gcd(R,D(R))=1, NO cross-divisibility graph is needed here: all selected primes are coprime to every selected D order. Thus D=lcm D_i and CRT applies. Small D<4X/Z gives aggregate main+additive ≪ X J Z^(−a_k+o(1)), a_k=1/2+1/(4k), by the LCM reciprocal moment. As a_k α>δ, this is power-saving. High D≥4X/Z uses composite modular hyperbola; total ≪X^o [Z+J√X Z^(c_k)], c_k=1/4−1/(8k). All γ<1 in the limiting parameters and sufficient margins. In α→2δ and ε0→0 limits the products γ c_k are bounded as follows:

    k=2: (23/10)δ · (3/16) = 69δ/160;
    k=3: (14/5)δ · (5/24) = 7δ/12;
    k=4: (8/3)δ · (7/32) = 7δ/12;
    k=5: (5/2)δ · (9/40) = 9δ/16;
    k=6: (12/5)δ · (11/48) = 11δ/20.

They are all ≤7δ/12. Therefore high-D bounds are power-saving for fixed δ<6/19, and sufficiently small fixed margins. All band counts are powers of logX with bounded k; prior LCM argument remains uniform when some P_i have only stretched-log size, since every product≤X^O(1), exact-order divisor loss X^o and fixed number of dyads. Thus all crossing lengths excluded. This proves same actual rough-radical bound on density-one integer rows and relative-density-one prime rows, now for δ<6/19. At the upper limit smooth mass exponent 1−3δ tends to 1/19, positive; choose λ close enough to1/2 so exponent 1−δ−δ/λ>0. For true private singleton M_r squarefree this forces a polynomial-sized smooth simple mass without any factor-count assumption. Conditional on prior unproved H, M_r>r^(25/19−ε).

This is still not a fixed-shift squarefree theorem. The new content is a genuine arbitrary-factor cofactor mass-concentration range using finite crossing length (2 through 6) only as internal proof decomposition, and a uniform generic rough estimate for all larger crossing lengths.

## 4. Adaptive prefix-specific thresholds give δ<8/25

Improve §3 to every fixed δ<8/25 using variable prefix thresholds. Keep the same largest-first factors of ELP-stripped rough product, still gcd(d,D(d))=1. Fix a sufficiently large finite K, and for each 1≤k≤K choose α_k slightly above δ/a_k, where a_1=2/3 and a_k=1/2+1/(4k) for k≥2. Choose all margins small, and generic α slightly above δ/λ with λ<ν/2 near1/2, so α>max_{k≤K}α_k. If full product exceeds X^α as in §§2–3, some prefix is available crossing a threshold.

Scan prefixes of length k≤K, stopping at the FIRST with product≥X^α_k. If found, use k-prime LCM count (m=1 prime-tail moment) with small-D bound XJ Z^−a_k+o, power-saving by α_k a_k>δ. High-D count X^o[Z+J √X Z^c_k] as before, c1=1/6. At k=1 product≤X^(1.5δ+ε0) by forced smoothness (can in fact choose margins so this case impossible). At k2 previous prefix<α1≈1.5δ, second≤.8δ+ε0 by pair screen, so γ≤2.3δ+small. At k≥3 previous prefix log <α_{k−1} log X, kth log at most its mean; hence γ≤k α_{k−1}/(k−1). As margins tend to zero, this is 4kδ/(2k−1), and γ c_k=δ/2 exactly. Thus γ<1 and δ+γ c_k<1/2 for all 1≤k≤K, since δ<8/25<1/3; at k2 γ c2=69δ/160, at k1 ≤δ/4.

If none of those prefixes crosses (including possible product length<K, which cannot happen since full product>X^α>all thresholds), continue beyond K until first prefix reaches X^α. Its product ≤X^[(1+1/K)α] by decreasing factors. Generic rough hyperbola now succeeds with K large fixed: in λ→1/2, α→2δ limit, require 2(1+1/K)δ<1 and δ+(1+1/K)δ/2<1/2, both possible for δ<1/3. Preserve strict margins when choosing ν,λ,α,ε0. Thus all prefixes excluded and §§2–3 mass conclusion holds for every δ<8/25. In limit smooth mass exponent 1−3δ>1/25 remains positive. Conditional H gives M_r>r^(33/25−ε). Unconditional arbitrary-factor concentration only, not squareowner exclusion.
