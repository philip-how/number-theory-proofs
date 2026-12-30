# Arbitrary-anchor harmonic girth bounds via common algebraic anchors and private prime ideals

30 December 2026. AI-assisted partial result. Companion to [reciprocal dissociation and harmonic girth](reciprocal-dissociated-harmonic-girth.md), but no assumption that the interval is near a rational anchor, no lifted prime-power modulus, and no fixed-shift squarefree-infinitude conclusion. The main result is elementary; the optional algebraic log-free refinement invokes the named Dedekind ERH. No priority claim. The reciprocal collision-polynomial and resultant transfer for ordinary reciprocals (s=1) is due to Bourgain–Garaev, [Sumsets of reciprocals in prime fields and multilinear Kloosterman sums](https://arxiv.org/pdf/1211.4184), §9.4 (Theorem 4); their argument then bounds additive energy via algebraic reciprocal relations. We use the factor-level transfer for all shorter cycles and reciprocal powers, and a private-prime-ideal selection to obtain a large collision-free subset for the harmonic transition graph.

## 1. Statement

Fix integers r≥2 and s≥1. Write A=(2r−1)s, and let p be prime. For H≥2, 0≤M<M+H<p, define H_s(n)=Σ_(i=1)^n i^(−s) in F_p. There are constants C,c>0 depending only on r,s such that if

    p>C H^(A²−1),                                               (1)

then

    |{H_s(n): M≤n≤M+H}| ≥ c (H/log(2H))^(r/(r+1)).             (2)

More precisely, either there are no equal sums of j distinct modular increments with two disjoint sets of labels, for any 1≤j≤r, or all such equalities have a common algebraic anchor θ of degree d≤A−1 as described below. If d≥2, the named Dedekind ERH improves (2) to c H^(r/(r+1)). For r=2 this algebraic-anchor improvement is unconditional by the strict convexity argument in §5. The general unconditional estimate (2), including all rational and algebraic anchors, uses only elementary prime bounds, the usual polynomial factor height bound, and the irregular Moore graph bound.

## 2. A common algebraic anchor for all modular collisions

The transitions t=M+i, 1≤i≤H, have increments (M+i)^(−s) in F_p. A collision means a signed equality of two disjoint sets of j distinct labels, j≤r (including j=1 to detect duplicate increments). For its 2j labels i_ν and coefficients c_ν=±1 with Σc_ν=0, clear denominators to form

    P(X)=Σ_ν c_ν ∏_(μ≠ν)(X+i_μ)^s ∈ Z[X].

It is not the zero polynomial: evaluating at X=−i_ν leaves exactly one nonzero term. The leading coefficient cancels, so deg P≤(2j−1)s−1≤A−1. Its scaled polynomial P(HY) has coefficient height O_(r,s)(H^A), by expanding products of factors HY+i_μ, each with coefficients of size at most H. Actual collisions satisfy P(M)=0 mod p; no constant nonzero polynomial can do so once the constant C in (1) is large enough.

For every primitive irreducible integral factor h of such a P, the integer polynomial h(HY) divides P(HY) in Z[Y]. The standard Mignotte factor bound (or the elementary Mahler measure coefficient estimate |coeff(F)|≤2^deg(F) M(F), M(F)≤||F||_2 and multiplicativity of Mahler measure) gives height O_(r,s)(H^A) for h(HY), because the complementary nonzero integer factor has Mahler measure ≥1. In particular h itself has this height bound. If h,g are distinct such irreducible factors of respective degrees d,e, the nonzero integer resultant satisfies
    |Res(h,g)| = H^(−de)|Res(h(HY),g(HY))|
      <<_(r,s) H^(A(d+e)−de) ≤ H^(A²−1).
Indeed the resultant is homogeneous of degrees e and d respectively in the two coefficient sets, and the exponent increases in both d,e≤A−1. Thus two distinct irreducible factors cannot both vanish at M modulo p under (1). The content of each collision polynomial is nonzero and of size O(H^A)<p, so some primitive factor vanishes modulo p. Consequently a unique common primitive irreducible h (up to sign) divides every collision polynomial and h(M)=0 mod p. If no collisions exist, use all H labels directly.

Fix any root θ of h. It is not −i for any physical label i: otherwise irreducibility makes h proportional to X+i, contradicting M+i nonzero modulo p. Every modular collision transfers to the exact rational-function equality Σ_ν c_ν(θ+i_ν)^(−s)=0 in Q(θ), since h divides its cleared polynomial and no denominator vanishes. Therefore we need only a large subset of the labels with no corresponding exact equal-cardinality signed relations. We obtain such a subset in §3, independently of the degree or coefficients of the moving h.

## 3. Elementary private-prime-ideal selection for every anchor

Let d=deg h≥1, write a for its nonzero leading coefficient, and let α_1,...,α_d be its complex roots. There is an interval in [1,H] of length ≥c_d H on which every distance |i+α_j| is ≥c_d H, by deleting intervals of radius H/(8d) about −Re α_j and taking a largest remaining component (shrink c_d if necessary). Choose within it an integer interval J of L=floor(δ H) consecutive labels, with a sufficiently small fixed δ>0 depending only on r,s,d, to be specified below. Then
    |h(−i)| ≥ (c_d H)^d  (i∈J),
while Y=max(2,max_(1≤i≤H)|h(−i)|)≤C_(r,s) H^A. The upper bound follows directly by evaluating h(HY') at Y'=−i/H, |Y'|≤1, using its scaled coefficient height. In particular log Y=O_(r,s)(log H) and
    Σ_(i∈J) log|h(−i)| ≥ d L log(c_d H).                   (3)

For any rational prime q, factor h over a finite extension of Q_q containing its roots α_j (using the valuation v_q normalized by v_q(q)=1). The polynomial is primitive integral, so the multiplicativity of the nonarchimedean coefficient sup norm gives
    v_q(a)+Σ_j min(0,v_q(α_j))=0.
For every integer i, the roots of negative valuation therefore cancel the leading-coefficient valuation, and
    v_q(h(−i))=Σ_(j:v_q(α_j)≥0) v_q(i+α_j),
with all terms nonnegative. None is infinite by the no-pole observation. For each such integral root α_j and real u>0, any two integer labels i,i' with v_q(i+α_j),v_q(i'+α_j)≥u satisfy i≡i' mod q^ceil(u), so an interval of length L contains at most L/q^ceil(u)+1 of them. Also each individual valuation is ≤log Y/log q since their nonnegative sum is v_q(h(−i)). Integrate this counting function over 0≤u≤log Y/logq, with ceil(u)=k on (k−1,k], to obtain
    Σ_(i∈J) v_q(h(−i)) log q
       ≤ d [ L log q/(q−1) + log Y ].                     (4)
This bound handles ramified primes and nonmonic polynomials, with no uniform root-lifting or discriminant restriction.

Now sum (4) over q≤L. The classical prime estimates Σ_(q≤L) logq/(q−1)=log L+O(1), π(L)≪L/log L give
    Σ_(i∈J) Σ_(q≤L) v_q(h(−i)) log q
       ≤ d L log L + C_(r,s,d) L.                          (5)
For each fixed δ, logL/logH→1, so the constant on the right can be chosen independently of δ for H sufficiently large depending on δ (use logL≥(1/2)logH). Choose δ<c_d small enough that d log(c_d/δ)>C_(r,s,d)+2. Equations (3)–(5) imply that the total log-mass of primes q>L in the values h(−i) is at least 2L for sufficiently large H.

Let bad primes divide a·disc(h), a nonzero integer of size H^O_(r,s)(1) by the coefficient height and resultant bounds. For d=1 the discriminant is 1. Only O_(r,s,δ)(1) bad primes exceed L. Since h is primitive, modulo each prime q>L it is a nonzero polynomial of degree at most d; at most d labels in J can be roots modulo q because they are pairwise distinct modulo q. Thus remove all labels hit by any such large bad prime: only O_(r,s,δ)(1) labels are removed and their total log-mass is O_(r,s,δ)(logH)=o(L). The surviving large good primes carry log-mass ≥L. Each surviving label carries at most log Y=O(logH) total log-mass, so at least c_(r,s) H/logH labels have a large good prime q>L dividing their h(−i).

For such a label, q does not divide a, so θ is integral at every place over q and its norm N_(Qθ/Q)(θ+i)=(-1)^d h(−i)/a has positive q-valuation. There is a prime ideal above q with positive valuation of θ+i. At that prime ideal all other θ+i' in J are units, because i'−i is a nonzero integer of absolute value <q and θ+i' is integral. Select one such private prime ideal per retained label. Any nonempty signed relation among the selected (θ+i)^(−s) with coefficients ±1 is impossible: at the private prime ideal of one term it has uniquely negative valuation, while all other terms are integral. The same reasoning works for bounded nonzero integer coefficients when q>2r. Thus the selected label set has no exact collision, hence no modular collision by §2. This proves the required elementary selection of ≫H/logH labels.

## 4. Optional log-free algebraic-anchor refinement under named Dedekind ERH

Suppose d≥2. Use a proportional J as above, with L≈H. For good primes q∤a·disc(h), let ρ(q) be the number of roots of h modulo q, equal to the number of degree-one prime ideals over q in Qθ. This equality follows from Dedekind factorization applied to the integral generator aθ, whose monic polynomial is a^(d−1)h(X/a); the discriminant of that order is supported on primes dividing a·disc(h). Its coefficient heights are H^O_(r,s)(1), so log |disc(Qθ)|=O_(r,s)(logH). By simple Hensel lifting each root modq has one lift modulo q^k; the contribution of good q≤L to the log-mass is therefore at most
    L Σ_(q≤L good) ρ(q) logq/(q−1) + O_(r,s)(L).
For bad primes q≤L apply (4). There are O(logH) bad primes, and Σ_(q bad) log q/(q−1)=O_(r,s)(loglogH), splitting at q=logH and using log|a disc(h)|=O(logH) for the large primes. Their total mass is O(L loglogH + log²H)=o(L logH).

Use the [independently verified Dedekind ERH](https://math.mit.edu/~drew/erh/) as the named hypothesis in the classical uniform prime ideal estimate. Grenié–Molteni, [Explicit versions of the prime ideal theorem for Dedekind zeta functions under GRH](https://arxiv.org/pdf/1312.4463), Corollary 1.2, gives |ψ_K(x)−x|≪sqrt(x)[log x log|disc K| + d log² x] for x≥100 (absolute constant). Removing prime-ideal powers or residue degrees ≥2 costs O_d(sqrt(x) log²x), and removed bad primes cost O_d(logH) in the degree-one weighted sum. Thus for x between H^η and L, fixed η>0, the partial sums of ρ(q)logq over good q≤x equal x+O_(r,s)(sqrt(x)log²H+logH). Partial summation on this range gives Σ_(H^η<q≤L good) ρ(q)logq/q ≤log(L/H^η)+o(1). Below H^η use ρ(q)≤d and the classical prime estimate. Since replacing q by q−1 costs O_d(1),
    Σ_(q≤L good) ρ(q)logq/(q−1)
      ≤[1+(d−1)η]logH+O_(r,s)(1)
for any fixed η∈(0,1), with constant depending on η. Taking e.g. η=1/4, (3) leaves ≫ L logH of mass at q>L, after removing O(1) labels carrying large bad primes as before. Since logY=O(logH), now ≫H labels have private prime ideals, and we obtain the log-free graph bound. This is a deduction from the named ERH, not an independent replay.

## 5. Unconditional algebraic-anchor log-free refinement for r=2 by convexity

When r=2 and d≥2, we need only avoid duplicate increments and equal two-term sums. If h has a nonreal root θ, work at that conjugate, and write z(t)=(t+θ)^(−s)=X(t)+iY(t) for real t. Then
    Im(z''/z')=(s+1) Imθ/|t+θ|² ≠0.
The real derivative X'(t)=Re z'(t) has at most s+1 zeros, as its numerator after clearing |t+θ|^(2s+2) is a nonzero real polynomial of degree at most s+1 (its leading coefficient is nonzero). Choose a proportional subinterval of [1,H] avoiding these finitely many points. On it X is strictly monotone, and Y as a function of X has nonzero second derivative of fixed sign since its numerator is Im(conj(z') z'')=|z'|² Im(z''/z') and its denominator is (X')³. Thus this function is strictly convex or strictly concave.

If all roots are real, choose two distinct conjugates θ_1,θ_2. Set X(t)=(t+θ_1)^(−s), Y(t)=(t+θ_2)^(−s) and take a proportional interval avoiding the two poles. Both derivatives are nonzero there, and
    Y''/Y'−X''/X' = (s+1)(θ_2−θ_1)/[(t+θ_1)(t+θ_2)] ≠0.
Again d²Y/dX²=(Y'/X'^2)(Y''/Y'−X''/X') has nonzero fixed sign. In either case the selected X values are distinct. For a strictly convex or strictly concave differentiable function f, among unordered pairs with given X-sum S the sum f(x)+f(S−x) is strictly monotone in x≤S/2 (the derivative is f'(x)−f'(S−x), strictly signed except at S/2, in these nonzero-curvature cases). So two equal sums in both coordinates force the unordered pairs identical. Any modular collision transfers to all conjugates by §2, hence none can occur in this interval. There are ≫_s H selected labels. This proves the log-free algebraic branch for r=2 without ERH.

## 6. Graph bound

For the K-element value set {H_s(n):M≤n≤M+H}, make a bipartite graph with two copies of it; the edge for selected label i is from H_s(M+i−1) on the left to H_s(M+i) on the right. Its difference is (M+i)^(−s). There are J selected labels, where J≫H/logH unconditionally by §3, or J≫H in the stated log-free cases. Distinct increments imply graph simplicity. A cycle of length 2j≤2r sums the j alternating edge differences to the same value, because adjacent endpoints cancel. The two alternating sets have distinct labels (simple edges), a forbidden collision. Thus girth≥2r+2. The irregular Moore bound of [Alon–Hoory–Linial](https://web.math.princeton.edu/~nalon/PDFS/ahl1.pdf) gives for average degree D=J/K≥2 the inequality K≥Σ_(k=0)^r(D−1)^k. If D≥2 then D−1≥D/2, so K≥(J/2)^(r/(r+1)); if D<2 the same follows directly for J≥2. This proves all statements (enlarge constants for bounded H). No conclusion concerning arbitrary owner fibres or fixed-shift squarefree infinitude follows.
