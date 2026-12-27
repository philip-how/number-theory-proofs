# Averaged and very-low-height nonlinear Artin zero criteria for every actual fixed dyadic shift

*AI-assisted conditional research note, 27 December 2026; internally checked.* This extends the [nonlinear-only uniform zero-bound result](dyadic-eventual-squarefree-nonlinear-zero-bound.md), §7, from this collection. The new work below weakens the sufficient hypothesis to an averaged spectral condition, and as a simple sufficient specialization requires zeros only up to height C log log(3ell), for ANY fixed C>2/π, outside a reciprocal-summable set of prime levels. No conditions on zeros at larger heights. It is a fixed-shift recurring-square theorem, still conditional; squarefree infinitude unresolved. 

Use notation:
- odd prime ell, K_ell=Q(ζ_ell,2^(1/ell)), F_ell=Q(ζ_ell), P_ell=Q(2^(1/ell)).
- Nonlinear monomial Artin/Hecke factor L_ell(s)=ζ_{P_ell}(s)/ζ(s), entire primitive nontrivial Hecke function over F_ell. Exact ζ_{K_ell}=ζ_{F_ell}L_ell^(ell−1), N=[K_ell:Q]=ell(ell−1). Degree ell−1, absolute Hecke conductor A_ell has log A_ell≪ell log(2ell).
- M=68913/128800+0.4745826489−1=.009621468775... from the previous finite Kummer comparison and Ogarko v2 weighted ordinary density.
- Fix θ in [1/2,0.5048108095168...) as in prior theorem. Choose ε>0 so α=1−θ−ε>1/3 and L−L²/2<M for L=log((1/2)/α); this is possible from strict endpoint. Fix E a set of odd prime levels with ∑_{ell∈E}1/ell<∞ (possibly empty).

### Theorem A (averaged spectral criterion)

For a fixed nonnegative test w described below, with Mellin transform W, define

    S_w(x,y) =
      ∑_{y<ell≤x^α, ell∉E; ell prime} (1/ell)
          ∑_{ρ nontrivial zero of L_ell, Reρ>θ} x^(Reρ−1) |W(ρ)|,

counting zeros with multiplicity. If

    lim_(y→∞) limsup_(x→∞) S_w(x,y)=0,                  (H)

then every fixed nonzero integer c has infinitely many genuine values 2^n+c with any prescribed positive square depth e≥2, in fact a positive lower prime-logarithmic weighted density of eligible ordinary primes. Thus no eventually-squarefree translate of either dyadic family. The theta assumption is a cutoff IN A SUM, not an assertion all zeros lie left of theta. No assumption whatsoever on ζ(s), on cyclotomic ζ_{F_ell}, or on composite-level fields. All earlier named unconditional inputs remain (prime-predecessor PD law and Ogarko); finite Kummer lower bound unchanged.

In particular the stronger but simpler sufficient condition

    ∑_{ell∉E prime} (1/ell)
        ∑_{ρ of L_ell, Reρ>θ} |W(ρ)| < ∞

implies (H), since β<1, x^(β−1)≤1. The previous uniform-zero-bound theorem is a special case (large-real-part zero sum empty off E). Contrapositive: ANY eventual-squarefree fixed dyadic translate forces a positive limsup of this actual averaged spectral tail as y→∞ for EVERY such test, θ,ε and reciprocal-summable E. Uniform per-field zero control can therefore be replaced by a weighted mean.

## 1. Test class and exact smoothed explicit formula

Require w≥0, w(u)≥1 for 1/2≤u≤1, smooth enough for Mellin inversion with rapid transform decay, and

    w(u) ≪ min(u^κ,u^(−κ))    for some fixed κ>1.

Choose 1<σ_0<κ with σ_0≤2 and κ>1/2. Require W(s)=∫_0^∞w(u)u^(s−1)du holomorphic in −κ<Re s<κ, rapidly decaying uniformly on the strip −1/2≤Re s≤σ_0; the Gaussian and double-exponential spectral tests below satisfy stronger decay. All constants may depend on w and fixed parameters, never on ell,x,y.

For the primitive finite-order nonprincipal Hecke character χ over F_ell yielding L_ell, define Ψ_L(w;x)=∑_a Λ_F(a)χ(a)w(Na/x). By Mellin inversion on Re s=σ_0, using absolute Euler convergence,

    Ψ_L(w;x) = (1/(2πi))∫ (−L'_ell/L_ell)(s) W(s)x^s ds.

Shift to Re s=−1/2 and take residues. As in prior algebraic audit, L_ell entire, nonzero on Re≥1 by Euler product and the nonvanishing line of ζ_{P_ell}/ζ (at s=1 quotient of positive residues), completed Hecke function satisfies functional equation. The completed function at s=0 is therefore nonzero, and L_ell has at most d=ell−1 trivial zeros at 0 counted with order m_0 (equal to d/2 here because F_ell totally complex); all other trivial zeros are at negative integers, none in (−1/2,0). In particular no nontrivial zeros on the boundary Re=0,1.

Primary source: Lagarias–Odlyzko, *Effective Versions of the Chebotarev Density Theorem*, Lemmas 5.4, 5.6, 6.2, https://aareyanmanzoor.github.io/assets/articles/lagarias-odlyzko-dyslexic.pdf. Lemma 5.4 gives, with absolute constant,

    # {ρ : |Imρ−t|≤1} ≪ log A_ell+d log(|t|+2).

Lemma 5.6 bounds the logarithmic derivative by the nearby zero sum plus O(log A+d log(|t|+2)), with no principal pole term here. In each unit interval at large ordinate choose T avoiding all zero ordinates by ≫1/(log A+d log(T+2)); this is possible by the preceding count (use intervals at height T on both horizontal edges, e.g. symmetric avoid union of both sets). On the horizontal segments −1/2≤Re≤σ_0 the logarithmic derivative is then O((log A+d log(T+2))²). W decays faster than any power, so these horizontal integrals vanish as T→∞ for fixed ell,x. On the vertical left line Lemma 6.2 applies: distance to each nonpositive integer is ≥1/2, and L'/L(−1/2+it)=O(log A+d log(|t|+2)). This estimate includes gamma terms via functional equation; no zero on that line. Thus the integral there is O_w(x^(−1/2)(log A+d)). The residues of −L'/L are minus multiplicities at its zeros (no pole at1), so the exact smoothed formula is

    Ψ_L(w;x) = −∑_{ρ nontriv} x^ρ W(ρ) − m_0 W(0)
                            + O_w(x^(−1/2)(log A_ell+d)).       (8)

The series absolutely converges by local zero count and transform decay. This avoids truncated unsmoothed endpoint terms, 1/ρ low-zero singularity and any implicit gamma-error omission. All local factors primitive, so no removed Euler poles are involved.

For |Reρ|≤1, local zero count and rapid decay give ∑_ρ |W(ρ)| ≪_w log A_ell+d ≪_w ell log(2ell). Split (8) at β=θ and divide by ell:

    |Ψ_L(w;x)|/ell ≤ C_w x^θ log(2ell)
        + x (1/ell)∑_{β>θ}x^(β−1)|W(ρ)|
        + O_w(1+x^(−1/2)log(2ell)).                            (9)

The middle term uses constant 1 as displayed. Summing first and last terms over ell≤x^α gives o(x) since α+θ=1−ε. This bound uses no all-zero hypothesis.

## 2. Smoothed cyclotomic term and actual split prime inequality, uniform tails

As in the preceding published proof, exact factorization of zeta functions gives Ψ_K(w;x)=Ψ_F(w;x)+(ell−1)Ψ_L(w;x). Here Ψ_K and Ψ_F are nonnegative ideal von Mangoldt sums. For every p split in K and x/2<p≤x, w(p/x)≥1 and there are N degree-one primes. Therefore

    ∑_{x/2<p≤x, p split K} log p ≤ Ψ_K/N
                           ≤ Ψ_F/N+|Ψ_L|/ell.                  (10)

For unramified rational q≠ell in F, residue degree f=ord_ell(q), there are d/f prime ideals of norm q^f; all their powers contribute d log q times w(q^(fk)/x). The f=k=1 part is precisely d∑_{q≡1 mod ell}log q w(q/x). Every OTHER unramified term has rational prime power exponent m≥2, and can be majorized by the sum over all such m. The elementary estimate ∑_{q^m≤Z,m≥2}log q≪√Z (m=2 dominates, higher m bounded by O(Z^(1/3) log Z)) and w's log-tail bound yield

    ∑_{q,m≥2} log q w(q^m/x) ≪_w √x

by dyadic decomposition q^m∈(2^j x,2^(j+1)x]: sum √x ∑_j 2^((j+1)/2) sup_{2^j≤t≤2^(j+1)}w(t), convergent for κ>1. Ramified rational ell in F is totally ramified, one degree-one ideal. Its contribution log ell∑_{k≥1}w(ell^k/x)≪_w log ell (bounded sum over grid log step log ell≥log3 using two exponential tails). Thus for ell≤x^α, after division by N these contribute O_w(√x/ell+log x/N).

For the first powers q≡1 mod ell, split q<√x and q≥√x. For small q, w(q/x)≪(q/x)^κ≤x^(−κ/2) and ∑_{q<√x}log q≪√x, giving O_w(x^((1−κ)/2))=O_w(1). For q≥√x use dyadic intervals (Q,2Q] where Q≥sqrt(x)/2; since α<1/2 and ell≤x^α, for large x uniformly log(2Q/ell)≫_α log(2Q). BT gives ∑_{Q<q≤2Q,q≡1 ell}log q≪_α Q/(ell−1). Multiply by sup w(Q/x..2Q/x) and sum all such dyads; x∑_j 2^j sup w(2^j..2^{j+1}) converges since κ>1. Hence ℓ first-power sum ≪_{w,α} x/(ell−1)+1. We obtain

    Ψ_F(w;x)/N ≪_{w,α} x/[ell(ell−1)] + √x/ell + log x/N.    (11)

This explicitly covers Gaussian/noncompact weight tails, including q arbitrarily large, and uses only BT and Chebyshev.

From (9)–(11) sum over y<ell≤x^α outside E. The cyclotomic main bound is O_{w,α}(x/y); all other cyclotomic terms o(x) by ∑1/ell≪loglog x and N~ell². First nonlinear term and contour/zero-at-zero remainders sum o(x). Hence genuine union of small-level split primes in x/2<p≤x has weighted log count at most

    O_{w,α}(x/y) + x S_w(x,y) + o_w(x).

Exceptional levels in E treated by BT: log count O_α(x∑_{ell∈E,ell>y}1/ell). Divide by log(x/2) and normalize by π(x)−π(x/2)≈x/(2log x). Under (H), subsequent y→∞ makes small-level tail arbitrarily small. Medium and very large levels x^α<ell≤sqrt(x)logx and ell>sqrt(x)logx are exactly the prior theorem: exact PD middle probability B=L−L²/2 (α>1/3), very large order-product o(π). No Gaussian tails enter those two arithmetic ranges; they are partitioned by the actual ell threshold for each rational prime dyad. Aggregate the largest finitely many dyads to full prefix then discard initial 2^{-J} fraction and J→∞. The uniform finite Kummer lower density D0 minus B intersects Ogarko ordinary weighted density with margin M−B>0. This proves Theorem A including contrapositive.

## 3. Gaussian sufficient criterion and its very modest height requirement

Take a>0, w(u)=exp(a(log2)^2)exp(−a(log u)^2). Then w≥1 on dyad [1/2,1], has all polynomial tails, and

    W(s)=exp(a(log2)^2) sqrt(π/a) exp(s²/(4a)).

Uniformly on the strip, |W(β+iγ)|≪_a exp(−γ²/(4a)). Thus (H) follows from the same condition with that Gaussian spectral weight (constant absorbed). In particular the theorem holds if (outside reciprocal-summable E) *only* zeros with |γ|≤c sqrt(log(2ell)) obey β≤θ, for ANY fixed c>0: choose a sufficiently small, e.g. a<c²/64. Local zero count and Gaussian decay give

    (1/ell)∑_{|γ|>T}|W(ρ)|
       ≪_a (log(2ell)+log(T+3)) exp(−T²/(16a))

for T≥large fixed bound, by summation in unit-height bands. Put T=c sqrt(log(2ell)), the RHS is O(log ell·ell^(−c²/(16a))), summable. Thus the sum of |W| weighted by 1/ell over all β>θ outside the low-height window converges, giving (H). No conditions on higher zeros; earlier whole-strip nonlinear theorem is stronger than needed. Contrapositive: hypothetical actual eventual-squarefree shift forces divergent ∑1/ell of levels with β>θ and |γ|≤c sqrt(log(2ell)) for every c>0.

## 4. Stronger log-log-height criterion via positive weights of double-exponential Mellin decay

We can reduce the needed height further. Fix any C>2/π. Choose fixed B with 1/π<B<C/2, and 1<σ_0<min(2,π B). Let

    G(t)=exp(−cosh(t/B)),
    g(v)=(1/(2π))∫_R G(t)e^(itv)dt.

G is entire; g is real even, smooth, and g(0)>0 from the positive real integrand. For every 0<η<πB/2, shift the Fourier contour t→t+iη when v≥0, and t→t−iη when v<0. On those lines |G(t+iη)|=exp(−cos(η/B)cosh(t/B)); along horizontal connecting edges at ±R it decays double-exponentially uniformly. Thus the shifts are rigorous and |g(v)|≪_{B,η} exp(−η|v|). Choose η with σ_0/2<η<πB/2; then κ=2η>σ_0>1.

Since g is continuous and nonzero at0, choose δ_0>0 with |g(v)|≥g(0)/2 when |v|≤δ_0. Cover the compact interval [-log2,0] by finitely many translated [−δ_0,δ_0] centered at real v_j. Define

    w(e^v)=C_0∑_j g(v−v_j)^2

with C_0≥4/g(0)^2. This is genuinely nonnegative, real, ≥1 for dyadic u, and obeys w(u)≪min(u^κ,u^(−κ)). Smoothness and strip holomorphy follow from the inverse Fourier integral and these exponential tails; Mellin inversion on σ_0 is valid as below.

To check the transform, set f_σ(v)=e^(σv/2)g(v) for −1/2≤σ≤σ_0. Its Fourier transform (convention ∫ f(v)e^(−itv)dv) is exactly G(t+iσ/2), by analytic continuation from the real-axis Fourier inversion and exponential decay. Since |σ|/2≤σ_0/2<πB/2,

    |G(t+iσ/2)|≤exp(−c_B cosh(t/B))
uniformly in the strip with c_B=cos(σ_0/(2B))>0 (cos even, σ_0>1). Fourier transform of f_σ² is its usual convolution, and Mellin W_0(σ+it)=∫ e^((σ+it)v)g(v)^2 dv equals that convolution at −t, up to 1/(2π). Use max(|ξ|,|t−ξ|)≥|t|/2 and cosh u≥exp(|u|)/2. Half the exponent controls that maximum and leaves the other half integrable uniformly (bound by exp(−(c_B/2)cosh(ξ/B))). Hence

    |W_0(σ+it)| ≪_B exp(−c'_B exp(|t|/(2B))).

For translates, W(s)=C_0(∑_j e^(s v_j)) W_0(s), with finite multiplier uniformly bounded on this strip. This proves rapidly decaying Mellin transform, with the same double-exponential bound, and hence all hypotheses of §§1–2.

For local zero count, sum in successive integer-height bands starting at H−1. The weights exp(−c' exp(j/(2B))) decrease so rapidly that the entire tail is bounded by a constant times a weakened first term (e.g. split half exponent to control polynomial log(j+3) and geometric summation). Thus uniformly for large H,

    (1/ell)∑_{|γ|>H}|W(ρ)|
      ≪_w (log(2ell)+log(H+3)) exp(−c''_B exp(H/(2B))).

Now put H=C log log(3ell) with C>2B. Then exp(H/(2B))=(log(3ell))^(C/(2B)) with exponent>1, and the RHS decays faster than any negative power of ell, hence is summable over all prime levels. If only zeros of L_ell with |Imρ|≤C log log(3ell) satisfy Reρ≤θ (outside E), all β>θ terms lie in this summable high tail. Theorem A follows.

Since B can be chosen for any C>2/π, we obtain the **very-low-height sufficient hypothesis**:

> Fix θ below 0.5048108095168... and ANY fixed C>2/π. If for all odd prime levels ell outside a set E with ∑1/ell<∞, every nontrivial zero of L_ell with |Imρ|≤C log log(3ell) has Reρ≤θ, then every actual fixed nonzero dyadic shift has infinitely many genuine recurring squares. There is NO restriction at heights larger than C log log(3ell), and no cyclotomic or Riemann zero restriction.

Contrapositive: if even ONE genuine fixed eventual-squarefree dyadic translate exists, then for every θ below endpoint and every C>2/π the set of prime levels with a nonlinear Artin–Hecke zero Re>θ and |Im|≤C log log(3ell) must have divergent reciprocal sum. In fact stronger averaged nonvanishing tail (H) is forced for each constructed spectral weight. This is not merely a counterexample to full GRH or an unspecified very-high-altitude zero.

### Limitations

The averaged spectral hypothesis or low-height specializations are not known unconditionally. Classical zero-density estimates for fixed Galois group or bounded degree do not control this growing-degree, nonlinear Kummer family near the very narrow strip Re>.5048, and no claim of that kind is used. The result excludes eventual-squarefree fixed translates under the specified successively weakened hypotheses. It is not a fixed-shift squarefree-infinitude result. All four analytic ingredients (exact primitive factorization, low-height Hecke zero count, BT for cyclotomic terms, and PD/Ogarko) are public named mathematical results, no probabilistic model of wild digits.
