# Actual small-cofactor order overlap: a no-strip, low-only entropy bound through exponent 0.2605

2 January 2027. AI-assisted partial proof. This note combines the successive no-strip graph, adaptive selection, low-only cap, two-group construction and joint optimization. It uses the earlier [weighted order occupancy](actual-phase-overlap-weighted-order-occupancy.md) and [rough-inclusive selection](actual-phase-overlap-rough-inclusive-balanced-selection.md) results. The final parameter choice extends the strictly positive order-entropy obstruction to δ=0.2605; it is not an arbitrary-owner exclusion.

---

## Part 1: No-strip phase-overlap balanced selection and cross-graph entropy bound

2 January 2027. Strengthens the weighted overlap occupancy companion by retaining the full actual simple-cofactor overlap, not paying an ELP gcd strip. Two ingredients: fixed-length actual prefix bounds control the product of ALL polynomial-height primes, and the existing cross-order graph argument compensates every loss of overlap when passing to upper roots.

### 1. Balanced selection without ELP or stretched-log rough bound

Use the same fixed independent signed A,T, nontrivial rational residue menu aV≡β mod n, V|A^n−T, V≤n^{1+δ}, V squarefree or sole repeated prime, S its simple product. For 0<δ<3/11 (in particular all δ<1/4), on density-one prime rows n∼X write L=log X. The prior polynomial overlap theorem and j-binned repeated-power screen give

    log O(S)≥(κ2−ε)L, κ2=(2−5δ)/3,
    log S≥(1−δ/5−ε)L.

Remove the negligible actual primes ≤Y0 of the cross-graph theorem, and q≤L^{3−ζ} or e_q≤L^{2−ζ} of the earlier BT phase prune. Here Y0=ceil(max(3,(K/(K−1))^{1/a_X})), a_X=logloglog X/(2 loglog X), K=2^{a_X}, so Y0=L^{2+o(1)}; removals cost o(L) and can be unioned. Call remaining product U. No ELP strip is taken. Then log O(U)≥(κ2−ε')L, log U≥(1−δ/5−ε')L>L/2 and log U≤(1+δ+o(1))L.

Fix arbitrarily small positive ρ. The product Q of all q|U with q>X^ρ is at most X^{11δ/6+ε'} on density-one prime rows. To justify: #q≤(1+δ+o(1))/ρ, a fixed integer bound k0. The fixed-k part of the previous no-strip actual prefix argument (polynomial order redundancy theorem, §§2–3, with phase-compatible fixed-k moments) excludes the first decreasing prefix crossing X^{α_k}, α_k just above δ/a_k, for every k≤k0. This part of the proof requires NO overlap-cap assumption, because low CRT and high hyperbola use fixed-k compatible moment bounds, and the low-no-J sector uses the generic rank-two mean. The selected primes belong to U and hence exceed Y0, allowing that cross-graph argument unchanged. Its size upper exponent uses actual polynomial smoothness for k1,2 and the previous failing prefix for k≥3, exactly as in the earlier proof. We may choose all α_k below (11/6)δ+ε' since a_1=2/3 and a_k=(6k+2)/(11k)>6/11. Thus the product of the k≤k0 polynomial-height primes (the first k of U) is bounded as asserted. No stretched-log roughness or ELP loss is needed.

Now Q is deterministically included; independently include each q of W=U/Q with probability θ=(L/2−log Q)/log W. Since 11δ/6<1/2, and log U>L/2 with fixed margins, this probability belongs to a fixed compact subinterval of (0,1). As before

    θ ≥ θ0−ε'', θ0=(3−11δ)/(6−5δ),

with arbitrarily small fixed ε'' by choosing scope margins. The mean log d=L/2, and variance ≤ρ L log W ≤ρ(1+δ+o(1))L² since only primes ≤X^ρ are random. The expected overlap is at least θ² log O(U), by coupling with all-primes Bernoulli θ or summing the order-prime-level counts.

For each fixed

    0<κ<κ2 θ0² = ((2−5δ)/3)[(3−11δ)/(6−5δ)]²,                   (1)

and each fixed η>0, one can choose ρ sufficiently small fixed and all earlier margins sufficiently small so that there exists actual d|U with

    X^{1/2−η}≤d≤X^{1/2+η}, O(d)≥X^κ.                            (2)

Indeed E log O(d)≥(κ+c)L for fixed c>0. Chebyshev failure of the window has probability ≤ρ(1+δ+o(1))/η²; choose ρ small enough so its contribution to the expectation (bounded pointwise by (1+δ+o(1))L) is <cL/2. Hence not all d within the window can have overlap below κL. The order of choices is η from the counting margin below, then ρ, fixed k0, then earlier screen margins; all constants are fixed independently of X. This avoids relying on a vanishing variance for an X-dependent ρ or on growing-length fixed-k estimates.

### 2. The upper-root graph exactly absorbs overlap loss

The selected squarefree compatible d may have gcd(d,D(d))>1. Use the existing no-strip cross graph: edge p→q for p|e_q; upper vertices have no outgoing edge, lower vertices point towards upper; all selected primes >Y0. Let upper product B, lower product C, d=BC, D_B=D(B). Then gcd(B,D_B)=1, C|D(d), and all roots are distinct. For given B, the number of lower tuples is ≤B^{a_X}=X^o by the existing forest proof (children q|e_p, q<(p/2), product of distinct odd children ≤(p−1)/2). Also log B≳√L because each forest layer has sum of log weights ≤log B and depth O(log B), while log d≈L/2.

Write dyadic root band B∼P, lower C∼T, and u=log P/L, w=log T/L, so |u+w−1/2|≤η+o(1). Exact overlap monotonicity upon adjoining lower primes gives O(B)≥O(d)/C≥X^{κ−w−o(1)}, and O(B)≥1. Thus use weighted group catalogue for B, not d, with overlap threshold X^{max(κ−w,0)−o(1)}. Provided the catalogue occupation or divisor-entropy hypothesis of companion §3 or §4 holds on S, it holds on B|S. In particular for any fixed σ=(1+t)/2 in the indicated range and λ=(1−σ)/2,

    Σ_{B in band} D_B^{-1} ≪ P^σ X^{−λ max(κ−w,0)+o(1)},
    Σ_{B in band} D_B^{-1/2} ≪ P^{σ+1/2} X^{−λ max(κ−w,0)+o(1)}.    (3)

This is the same fixed-D weighted catalogue and summation over D_B≤2P. Its proof is uniform even for subpolynomial P because the occupation/entropy exponent costs X^o (or X^{O(c0)} in the tradeoff variant) globally, not P^o. The lower tuple multiplicity B^{a_X}=X^o can be absorbed in polynomial-saving branches. For no-J low sector retain it explicitly.

Low D_B<4X/P: exact simultaneous phase fixes n mod C and all lower primes exceed |β|, so n is a unit on C because aV−β=jn, and j lies in one residue class mod C. For fixed (B,lower tuple), ≤O(1+J/C) choices of j (|j|≤J=O(X^δ)); CRT on B and D_B gives O(1+X/(BD_B)) rows per j (gcd(j,B)=1 forced by q>|β|). For J/C≥1, sum over roots and lower multiplicity using (3) to bound the count by

    X^{1+δ−w−(1−σ)u−λ max(κ−w,0)+o(1)}.

For J/C<1, use exactly the no-strip theorem's generic rank-sensitive joint reciprocal-order mean, keeping B^{a_X}; low-D count ≪ X B^{a_X} exp(−.6 Bfunc(B)), Bfunc(z)=log z log_3 z/log_2 z, hence o(X/log^A X) for every fixed A since log B≳√L. This sector needs no overlap/entropy bound. To handle a dyad crossing J, split at actual J/C≥1 or <1 and use the same respective estimates; if T∼J the low bound differs only by constants.

High D_B≥4X/P: ignore lower restrictions on j, apply the earlier asymmetric modular hyperbola to upper root B (gcd(B,D_B)=1). Summing the per-root X^o(1+J√(X/(B D_B))) using (3) and trivial root count O(P), even allowing all lower tuples, bounds the count by

    X^{o(1)}[P + X^{δ+1/2+σ u−λ max(κ−w,0)}].

Both normalized nontrivial exponents are at most

    δ−(1−σ)/2 − σ w − λ max(κ−w,0) + O(η)
    ≤ δ−(1−σ)/2 − λκ + O(η),                                    (4)

since σ>λ>0 and w≥0. This is the essential compensation: any lower-product loss w of overlap is offset by a larger σw saving (reduced j choices at low order; reduced upper-root height at high order). It works even if all overlap in d is removed by switching to upper roots. The trivial high term P≤X^{1/2+η}<X. Choose parameters with strict (4), then η sufficiently small, and sum logarithmically many root/lower dyads. Every count is o(X/log X). This completes the balanced weighted catalogue contradiction with NO gcd strip.

### 3. Scope and consequences

For δ<3/11 and κ as in (1), whenever 1−4δ/(1+κ)>0 (always for δ<1/4), obtain the same necessary profiles as the companion:

* 0<t0<1−4δ/(1+κ), 0≤B0<3−8δ/(1+κ)−2t0 implies σ_{−t0}(D(S))>(log n)^B0 on relative-density-one prime rows;
* K(S)>(log n)^{1−4δ/(1+κ)−ε0} for each ε0>0;
* for fixed 0<t<1−4δ/(1+κ), K(S) log(2+σ_{−t}(D(S)))≫log n.

Choose σ=(1+t)/2 as in companion, so (4) is precisely t<1−4δ/(1+κ), with scope margins. All-unconditional distinct-order claims use the companion's elementary sigma upper bound, and the tradeoff variant spends a sufficiently tiny fixed c0 to preserve (4). For δ<1/4 this κ is larger than the preceding ELP-inclusive κ because κ2=(2−5δ)/3 replaces (2−8δ)/3 with same θ0. It may also slightly extend the positive t-domain beyond δ=1/4: at δ=.25, κ2θ0²=.25/361≈.0006925, so the upper t cutoff is positive for any strict κ in (1); e.g. δ=.25001 and κ=.0005 satisfy (1) and 4δ<1+κ. The effect is modest but real, and is NOT a general extension to δ=3/11 or an arbitrary owner exclusion.

The earlier rough-exclusive subproduct may give better κ in part of δ<4/27; all previous parameter ranges can be retained as alternatives. No H or fixed-shift squarefree-infinitude claim.


---

## Part 2: Adaptive randomization of polynomial-height primes in no-strip balanced cofactor selection

2 January 2027. Strengthens the no-strip phase-weighted overlap theorem's deterministic rough-inclusive sampling constant. We allow random high-prime choices while guaranteeing that the remaining small primes can fill the product window. The shared order-overlap expectation needs only pairwise inclusion probability, not independent selection of all primes.

Retain exactly the hypotheses and fixed-k no-strip prefix/graph setup of the no-strip phase-overlap companion. Fix 0<δ<3/11. For n∼X, L=log X, after negligible prime/order-height prune let U be the retained actual simple part. Write u=log U/L, r=log Q/L, w=u−r, where Q is product of polynomial-height primes q>X^ρ, with ρ sufficiently small fixed. With arbitrarily small fixed scope errors, the earlier actual screens prove

    1−δ/5 ≤ u ≤1+δ, r≤r0=11δ/6, log q/L≤q0=3δ/2,
    log O(U)/L≥κ2=(2−5δ)/3.

Here and below inequalities displayed without scope errors mean the corresponding bound up to an arbitrarily small fixed additive margin; all final conclusions use strict inequalities. In particular r0<1/2, and u>1/2, w>0. The polynomial-height screen is for finitely many decreasing prefixes and incurs no gcd strip, as proved in the no-strip companion. It bounds the whole Q, not just a largest prime.

### 1. Sample large atoms and repair only if necessary

Fix a constant 0<p<1. Independently choose each prime of Q with probability p; denote their log mass divided by L by R0. To be able to fill total log mass exactly .5 with the rest, need R≥h=max(0,.5−w). If R0<h, adjoin the smallest not-yet-included polynomial-height prime repeatedly until R≥h. This process terminates because r≥h. At every such step the total remaining high-prime mass is >r−h=u−.5>q0, with strict margin δ<3/11 (indeed .5−δ/5>1.5δ throughout). Thus at least two polynomial-height primes remain, so the smallest available has log mass at most r/2. Consequently after repair,

    R0≤R≤max(R0,h+r/2), if repair occurs,
    R=R0 otherwise,
    R≤max(R0,c0+ε), c0=max(0,−.5+59δ/20).

The last formula follows when repair is needed (h>0) from h+r/2=.5−u+1.5r≤.5−(1−δ/5)+1.5(11δ/6)=−.5+59δ/20. With h=0 no repair is done even if c0>0, so the upper bound still applies. Note c0≤r0 and c0<.5 in this δ range. Always R≤r<.5 and R≥h, so choose each small prime (q≤X^ρ) independently conditional on the repaired polynomial-prime selection, with inclusion probability θ=(.5−R)/w∈(0,1]. The resulting d has conditional mean log d=L/2 and conditional variance ≤ρ(1+δ+o(1))L². Thus unconditional probability of failure of the fixed η product window is at most ρ(1+δ+o(1))/η². No assumption about conditional independence of all prime choices is made beyond the small-prime stage.

### 2. Uniform pairwise inclusion bounds

Set

    A0=.5−c0, B0=1−c0/r0,
    P1=p²,
    P2=p [A0−B0(p r0+(1−p)q0)]/(1+δ),
    P3=[(A0−B0 p r0)/(1+δ)]²,
    P*=min(P1,P2,P3).

All bracket numerators are positive as r0<.5, q0<r0, and A0−B0 r0=.5−r0>0. To control θ, the concave function f(x)=.5−max(x,c0) on [0,r0] is bounded below by its endpoint chord f(0)+(f(r0)−f(0))x/r0=A0−B0 x. Repair bound and w≤1+δ thus imply θ≥(A0−B0R0)/(1+δ)−ε' with arbitrarily small fixed errors.

For two distinct polynomial-height primes, probability both retained is ≥p², by initial independent sampling and monotone repair.
For one polynomial-height prime q and one small prime, condition on q initially selected (probability p). Then E R0=p r+(1−p)(log q/L)≤p r0+(1−p)q0. Therefore conditional E θ≥[A0−B0(p r0+(1−p)q0)]/(1+δ)−ε'; joint inclusion ≥P2−ε'. It is irrelevant whether further q's are repaired, since q cannot be removed. For two small primes, conditional independence gives joint probability E θ²≥(E θ)²≥P3−ε', using E R0=p r and convexity of the square. Thus for EVERY distinct pair of primes of U, joint selection probability ≥P*−ε' with uniform scope margins.

For each order-prime-level ℓ^a, enumerate the m eligible primes of U whose orders contain ℓ^a. The random overlap contribution is (number selected−1)_+ times logℓ. It is at least the sum over i=2,...,m of the indicator of simultaneous selection of the i-th and FIRST eligible prime: if first selected the sum is exactly selected−1; if not selected the sum is zero. Hence E overlap count≥(P*−ε')(m−1)_+. Summing every level,

    E log O(d)≥(P*−ε') log O(U).

Consequently for any fixed κ satisfying

    0<κ< κ2 P*,                                                    (1)

there exists actual d of balanced product X^{1/2±η} and O(d)≥X^κ for every fixed η>0, after choosing ρ sufficiently small fixed. Proof as earlier: E log O(d)≥(κ+c)L; failed product window contributes at most O(ρ/η²)L since log overlap≤(1+δ+o(1))L, and choose ρ small enough to make this <cL/2. The constants p,κ,η,ρ,k0 and screen margins are fixed in that order; no growing k0 approximation.

### 3. Consequences and one explicit endpoint

Apply the unchanged no-strip cross-graph compensation from companion §2 to this balanced d. For any κ in (1), the entropy/diversity consequences now hold for 0<t0<1−4δ/(1+κ), B<3−8δ/(1+κ)−2t0; K(S)>(log n)^{1−4δ/(1+κ)−ε}; and for fixed 0<t<1−4δ/(1+κ), K(S)log(2+σ_{−t}(D(S)))≫log n. The earlier deterministic-sampling bounds remain alternative κ thresholds. This is an unconditional stronger constrained actual profile, no general singleton deletion.

For example choose exact δ=157/625=.2512 and p=191/500=.382. Then r0=.4605333..., q0=.3768, c0=.24104, B0=.47660683..., P1=.145924, P2=.01957925116..., P3=.01958781604..., and κ2 P*=.00485565428... > .00482. All constants are rational; simple rational substitution verifies strict margin at κ=.00482. Then κ>4δ−1=.0048, so the enlarged t range is nonempty, 1−4δ/(1+κ)=.00001990406... . This is a modest but genuine improvement over the previous deterministic-sampling range; the unrestricted small-cofactor problem remains open. No H or fixed-shift squarefree-infinitude claim.


---

## Part 3: The actual LCM cap makes the entire high-order sector vacuous

2 January 2027. Stronger replacement for the LCM-cap inverse-root refinement. A positive-overlap balanced subproduct can be selected up to just BELOW X^{(1+κ)/2}. Across the no-strip graph, this guarantees the upper-root modulus times its LCM is less than X, so the high-order modular-hyperbola regime never arises at all. This gives the denominator 1+2κ uniformly in t, including σ near 1/2.

Use exactly the no-strip adaptive randomized selection hypotheses and constants. Fix 0<δ<3/11, choose p∈(0,1), and κ strictly below κ2P* in that note, κ2=(2−5δ)/3. The deterministic high-inclusive selection gives its alternative κ bound. Both satisfy κ<κ2/4: for adaptive, P*≤P3≤(.5/(1+δ))²<1/4; for deterministic θ0≤1/2. Fix α slightly below .5+κ/2 and above .5. The repair argument of the adaptive selection extends unchanged to target α: conditional probability is (α−R)/w; repair if R<h_α=max(0,α−w). At every repair step, remaining high mass >u−α>q0 with strict margins, since

    u−α−q0 > 1−δ/5−.5−κ2/8−1.5δ
             = (50−179δ)/120 >0     for δ<3/11.

Thus at least two high primes remain, smallest addition ≤r/2, and R≤max(R0,c_α+ε) with c_α=max(0,α−1+59δ/20). As before α−max(x,c_α) is nondecreasing in α, so EVERY lower pairwise selection bound from target .5 remains valid. Also r<.5<α<u, so conditional choice probability in (0,1]. The variance/existence argument remains the same and yields actual d with

    X^{α−η}≤d≤X^{α+η},       O(d)≥X^κ,

for any fixed η>0, choosing polynomial-prime cutoff ρ sufficiently small fixed. For deterministic high-inclusive selection, θ only increases when target increases, so its earlier overlap lower bound is also preserved with no repair. Choose η sufficiently small that 2(α+η)−κ<1.

Let upper root product B and lower product C be the no-strip graph decomposition d=BC. Exact D_B=D(B) divides D(d), and

    D_B ≤ D(d) = (prod_{q|d}e_q)/O(d) < d/O(d).
    B D_B ≤ d²/(C O(d)) ≤ X^{2(α+η)−κ} < X^{1−c}             (1)

for some fixed c>0 independent of X, because C≥1. This is stronger than merely reducing the inverse-square-root moment. In every dyadic B∼P, we have D_B<4X/P automatically (B∼P implies P≤B or within an absolute factor); hence the high-order sector of the hyperbola proof is EMPTY. No high-order summation needed, no factor-C loss. The no-J low sector remains o(X/log X) by the earlier forest and Kim average proof.

For J/C≥1, write u_B=log P/L, w_C=log T/L, C∼T, with u_B+w_C=α+O(η)+o(1). The weighted fixed-D catalogue bounds the reciprocal moment by P^σ X^{-λ max(κ−w_C,0)+o(1)}, λ=(1−σ)/2, as in preceding no-strip companion. CRT and lower tuple enumeration produce normalized exponent

    δ−(1−σ)α−σ w_C−λ max(κ−w_C,0)+O(η)
      ≤ δ−(1−σ)α−λκ+O(η),

since σ>λ. As α tends to .5+κ/2 from below this tends to

    δ−(1−σ)(1+2κ)/2.

For any fixed t=2σ−1 with 0<t<1−4δ/(1+2κ), strict negativity permits choosing α just below .5+κ/2 and η sufficiently small to preserve both this margin and (1). Then select ρ small fixed and finite prefix length as in earlier sampling. The number of rows is power-saving in the J/C≥1 sector. Summing dyads plus low-no-J sector gives o(X/log X). The same argument allows the tradeoff catalogue's tiny fixed X^{O(c0)} cost within the strict margin.

Thus on density-one prime rows in the same actual small-cofactor rational-residue singleton setup, for each permitted κ:

* for any fixed 0<t0<1−4δ/(1+2κ), B<3−8δ/(1+2κ)−2t0, obtain σ_{−t0}(D(S))>(log n)^B;
* K(S)>(log n)^(1−4δ/(1+2κ)−ε) for every ε>0;
* K(S)log(2+σ_{−t}(D(S)))≫log n for every fixed 0<t<1−4δ/(1+2κ).

All earlier sigma/diversity assumptions and deductions are unchanged: use choosing t under cutoff, weighted insertion, and entropy/occupancy hypothesis inherited by B|S. The denominator now improves universally to 1+2κ, rather than 1+κ or 1+3κ/2. No high-order estimates, LCM averaging refinements, or ELP strip are needed for the generic selected divisor. Fixed-length prefix exclusion and prior small-cofactor overlap theorem remain the inputs and themselves use the earlier low/high arguments.

This is a necessary profile for surviving small actual singleton cofactors, not a generic owner exclusion, no H or fixed-shift-squarefree-infinitude claim.


---

## Part 4: Two-group high-prime selection improves pair overlap and extends actual entropy range beyond .257

2 January 2027. In the no-strip low-only LCM-cap theorem, replace the individual randomization of polynomial-height primes by a three-outcome selection of two grouped banks. This provides a much better universal pairwise-overlap probability. Retains actual fixed-shift, small-cofactor singleton hypotheses; no general exclusion.

Use the no-strip finite-prefix screens and negligible-prime pruning. Thus with fixed 0<δ<3/11 and arbitrarily small fixed scope margins, U is retained simple part, Q its polynomial-height part (q>X^ρ with fixed suitably small ρ), W=U/Q, u=log U/log X, r=log Q/log X, w=u−r. As in the companion,

    1−δ/5 ≤ u ≤1+δ,  r≤r0=11δ/6<.5,
    individual polynomial-prime log mass ≤q0=1.5δ,
    log O(U)/log X ≥ κ2=(2−5δ)/3.

All inequalities here are up to arbitrarily small fixed scope errors; strict final margins absorb them.

### 1. Partition the high atom bank

Partition Q into two disjoint groups with log masses a≥b≥0, a+b=r, a≤max(q0,2r/3)≤q0. Construction: if any atom has mass >2r/3, isolate it in one group; otherwise there exists a subcollection of mass between r/3 and 2r/3 (if an atom already lies there use it, otherwise all atoms <r/3 and greedily cross r/3). The other group is then also in this range. If Q has one atom or none, the other group can be empty. In either case b≤r/2. This partition requires no assumption of phase independence; it is on the genuine actual primes.

For selection target α≥.5 and α<.5+κ2/8, where later κ<κ2/4 and α<.5+κ/2, each group alone can be selected and filled to α using a fraction of W. Indeed a,b≤r<.5<α for our eventual strict target. Also each group is at least h=max(0,α−w). If h=0 immediate. If h>0, in the isolated-large-atom case the smaller group b=r−a≥r−q0>h because u−α>q0; this last inequality was proved in the low-only companion for the stated α,δ. In the balanced case both groups ≥r/3≥h because 2r/3<1/3<u−α (indeed u−α≥1−δ/5−.5−κ2/8=5/12+δ/120). Thus for choosing either group or both, the required small-prime inclusion probability θ=(α−selected high mass)/w is in (0,1], up to strict scope margins (strict in all h>0 comparisons).

The probabilities when just group A or just group B is selected have lower bounds

    θ_A ≥ (.5−a)/(1+δ−a) ≥ A0=(.5−1.5δ)/(1−.5δ),
    θ_B ≥ (.5−b)/(1+δ−2b) ≥ B0=(.5−11δ/12)/(1−5δ/6).

For the first denominator bound use w=u−r≤1+δ−a, and the ratio decreases in a; for the second use r≥2b and b≤r0/2, and derivative −δ/(1+δ−2b)^2<0. Both inequalities hold for all target α≥.5, including the improved α just below (1+κ)/2. A0,B0 strictly positive. If Q empty, both groups empty and probabilities remain valid; if one group empty, its selection leaves no high atom, feasible as h=0.

### 2. Three-outcome pairwise overlap

Choose fixed

    P* = [1+1/A0+max(1/B0,(1−A0)/B0²)]^{-1}.                     (1)

Take any c<P* (strict margin for prior screen errors). Sample the high bank in exactly three outcomes: A alone with probability x=c/A0, B alone with probability y≥c max(1/B0,(1−A0)/B0²), and both with probability z=c. Allocate any leftover probability to B alone. These probabilities sum to one because c<P*. On each outcome include each small prime independently with the θ required to make conditional mean log d=α log X. Conditional variance ≤ρ(1+δ+o(1)) (log X)^2. Even if one high group is empty, use the same three outcomes as labeled; duplicate subsets cause no issue.

Every pair of distinct high primes is co-selected with probability at least z=c (same group additionally its own outcome). For high/low pair with high in group A, joint probability ≥x θ_A≥c up to strict scope errors, and analogously y θ_B≥c for group B. For two low primes joint probability at least x θ_A²+y θ_B²≥c A0+c(1−A0)=c, again with strict margins. The 'both' outcome was not used for any high/low or low/low lower bound, so this is conservative. Thus uniform pairwise selection probability ≥c−ε.

At each order-prime-level, select the first eligible prime label; pairwise overlap with each other eligible prime contributes at most the true redundancy, exactly as the adaptive repair theorem. Hence E log O(d)≥(c−ε) log O(U). For any κ strictly below κ2 P*, choose c with κ/κ2<c<P*, and use arbitrarily small scope margins. Then expectation exceeds (κ+c') log X for some positive c'. Conditional Chebyshev failure of selected product window X^{α±η} has probability O(ρ/η²); choose ρ small fixed after α and η to make failed-window overlap contribution <c' log X/2. Thus actual d with α±η window and O(d)≥X^κ exists.

Note P*≤1/4: since A0≤.5 and B0≤.5, denominator ≥1+2+2=5, so indeed P*≤.2, strictly stronger than needed. Therefore κ<κ2/4 and all target α and partition conditions above apply.

### 3. Low-only LCM-cap transfer and example

Take α strictly below (1+κ)/2 and as close as needed, η small so 2(α+η)−κ<1. Then in no-strip cross graph B D_B≤d²/(C O(d))<X, so entire high-order regime absent. The low CRT and no-J estimates of the low-only LCM-cap theorem apply unchanged. Thus the entropy, distinct-order and tradeoff conclusions hold with enlarged cutoff

    t< 1−4δ/(1+2κ),     κ<κ2 P*.                                  (2)

In particular for exact δ=.257 (257/1000), A0=.13138267..., B0=.33647932..., P*=.06141220..., κ2P*=.01463657468... . Choose κ=.0145 strictly below this. Then 2κ=.029>4δ−1=.028 and cutoff (2) is positive (approximately .0009718). These are rational constants with strict margins. This materially increases the available κ throughout δ<1/4 and extends positive t-domain from the preceding δ=.2512 example to δ=.257. No general extension to δ=3/11 is claimed.

Specifically for each 0<t0 below (2), B<3−8δ/(1+2κ)−2t0 implies σ_{−t0}(D(S))>(log n)^B; K(S)>(log n)^{1−4δ/(1+2κ)−ε}; and for fixed t in (2), K(S)log(2+σ_{−t}(D(S)))≫log n, all relative-density-one prime rows in the stated actual rational-residue setup. These are still structural necessities, not a fixed-shift squarefree-infinitude result.


---

## Part 5: Jointly optimize the two-group probabilities and the low-only product target

2 January 2027. Refinement of the actual two-group sampling theorem. Uses the joint constraint on the two small-prime fill fractions, instead of minimizing them separately, and credits the 'both groups' outcome in every pair calculation.

Keep the no-strip hypotheses, Q partition and notation of the two-group selection proof. Fix 0<δ<3/11, r0=11δ/6, q0=3δ/2 and κ2=(2−5δ)/3. Choose fixed κ<κ2/4 and α with .5<α<(.5+κ/2), so all partition/repair-feasibility inequalities already proved there apply. Define

    x0=(α−q0)/(1+δ−q0),
    m0=(2α−r0)/(1+δ−r0),
    d0=(α−r0)/(1+δ−r0).

Assume x0≤m0/2, m0<1 and 2α<1+δ (all true in the explicit examples near δ=.26). Let x=θ_A, y=θ_B, z=θ_AB denote the fill fractions when selecting only the larger high group, only the smaller high group, or both. Then x≤y and all three in (0,1]; they satisfy

    x≥x0, x+y≥m0, z≥d0,

up to arbitrarily small fixed scope errors. The first is the previous denominator argument with α in place of .5. For the sum, x+y=(2α−r)/(u−r)≥(2α−r)/(1+δ−r), decreasing in r since 2α<1+δ. The z bound similarly uses α<1+δ. These are simultaneous actual inequalities, not three separately realized extrema.

For desired pair probability c choose the 'both' outcome with probability c, A-only with probability c(1−d0)/x, and B-only with probability at least

    c(1−d0) max(1/y,(1+d0−x)/y²).

Leftover probability allocate to B-only. Both high-high primes co-occur whenever both chosen. A-high/low joint probability is at least c(1−d0)+cz≥c, and same for B. Low-low joint probability is at least

    c(1−d0)x + c(1−d0)(1+d0−x) + c z² ≥ c.

Thus it suffices that c times

    F(x,y)=1+(1−d0)[1/x+max(1/y,(1+d0−x)/y²)]

is <1. Scope margins are handled by slightly reducing c or replacing x0,m0,d0 with arbitrarily close lower constants and selecting strict inequality. For fixed x, F decreases in y, so y≥max(x,m0−x) gives uniform bound. For x∈[x0,m0/2], substitute y=m0−x; since m0<1<1+d0, the second term in the max dominates. The function 1/x+(1+d0−x)/(m0−x)^2 is convex there: the first term has positive second derivative, and the second has numerator 6(1+d0)−4m0−2x>0 over (m0−x)^4 in its second derivative. Hence maximum at an endpoint. For x≥m0/2, substitute y=x; both 1/x and max(1/x,(1+d0−x)/x²) decrease for .5m0≤x≤1, so maximum at x=m0/2. Consequently all rows permit every pair probability

    c < P_joint := 1/max(F(x0,m0−x0), F(m0/2,m0/2)).              (1)

Row-dependent probabilities are permitted, since existence of one subproduct is enough; all constants c and scope margins are fixed. By the same conditional variance and pair-overlap expectation argument, for each κ<κ2 P_joint, select actual d with O(d)≥X^κ, product X^{α±η}, for sufficiently small fixed η and polynomial-prime cutoff ρ. The parameters κ,α are fixed in (1), so there is no optimization circularity.

Now use the low-only cross graph. Since 2α−κ<1, choose η retaining 2(α+η)−κ<1. No high-order sector occurs. Low normalized exponent tends to δ−(1−σ)(α+κ/2), so the exact strict permitted t range is

    0<t<t_*:=1−2δ/(α+κ/2).                                      (2)

All weighted entropy consequences follow with this t_* replacing 1−4δ/(1+2κ): σ_{−t0}(D(S))>(log n)^B for 0<t0<t_*, 0≤B<1+2(t_*−t0); K(S)>(log n)^{t_*−ε}; corresponding K(S)log(2+σ_{−t})≫log n for fixed t<t_*. They remain necessary profiles, not general owner exclusion.

Example with exact rational δ=.2605=521/2000, κ=.0214=107/5000, α=.51065=10213/20000. Then 2α−κ=.9999<1, α+κ/2=.52135>2δ=.521, so t_*=1−.521/.52135=.0006713... positive. Direct rational substitution into (1) gives κ2P_joint>.0216, hence κ=.0214 is strictly permitted. Thus positive entropy/distinct-order cutoff now extends to δ=.2605; no claim of optimal endpoint. No H or fixed-shift squarefree-infinitude assertion.

