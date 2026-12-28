# Coupled regular/half-step phase reaches 2 with positive squarepart and residual
AI-assisted unconditional partial result, 28 December 2026. Direct extension of [the coupled half-step theorem](dyadic-plus3-joint-halfstep-phase.md) and [positive-squarepart regulator theorem](dyadic-plus3-positive-squarepart-regulator.md). No new analytic hypotheses beyond those theorems. This is a regulator lower bound, not a generic square-divisor exclusion.

Let actual 2^n+3=Tz², D=2^uT, L=½logD, a=logα−½logC, so a/L→1+μ where μ=lim log z/L. Assume the complementary ramified half-step β with residual M_{b'} and ρ=lim log M_{b'}/L, and μ+ρ≤1/2. Along a subsequence of finite normalized regulator ratio let x=lim b log3/L = lim (R log3/L²)/(1+μ), b nearest R/a. Put Ceff=x+3μ/2. Then
    Ceff ≥2.
In particular liminf R log3/L²≥(1+μ)(2−3μ/2), and together with prior independent half-step bound ≥2(1+μ)(1.645−1.5(μ+ρ)) this implies uniform liminf ≥2 throughout μ+ρ≤.5. Indeed for μ≤.14 first expression ≥2, while for μ≥.14 second ≥1.79·1.14>2. For μ=0 this is the subexp factor2 at log M/L≤.5 (dominant q≥D^.75). Note stronger expression not asserted to be optimal.

Suppose Ceff<2. Prior regular positive-squarepart bound for μ≤.6 gives Ceff≥1.65. x<2, so regular critical ξ with norm exponent x has phase τ=dist(R/a,Z)>0 (limiting) and exact coefficient exponent γ=τ(1+μ)+x/2−1≥0; upper γ≤(1+μ+x)/2−1=(Ceff−μ/2−1)/2<.5. No first-order phase restriction needed here.

For half-step b' nearest R/(2a), τ', norm exponent κ'=x/2+ρ<1.5, and exact γ'=τ'(1+μ)+κ'/2−1≥0. If b even, τ'=τ/2, giving γ'=(γ+ρ−1)/2<0 (ρ≤.5). Contradiction. For b odd, τ'=(1−τ)/2 (at ties both formulas agree), giving
    γ'=(μ+x+ρ−2−γ)/2
       =(Ceff−μ/2+ρ−2−γ)/2.
Thus feasible γ' satisfies 0≤γ'≤(Ceff−μ/2+ρ−2)/2, and Ceff−μ/2+ρ≥2. This coupling holds regardless actual choice of sign in the embeddings.

Apply nonlinear non-S gcd theorem to half-step element with x'=x/2=Ceff/2−3μ/4, residual ρ and squarepart μ. Its own effective c parameter for evaluator is ce'=x'+3(μ+ρ)/2=Ceff/2+3μ/4+3ρ/2. Because κ'<2 and γ'≤(μ+κ'−1)/2, exact P=2BW+W²−CZ² gives residual exponentially smaller than P (2γ'<2μ+κ', 2w≤2μ+2κ'−2<2μ+κ'); hence exact f,t exponent d=2+2γ'−κ'>0, s exponent e=2(1+μ). Same resultant/Yu obstruction, same convex F.

Use single monomial shell Mword48,A31,Bcut20,m_z=13,m_R=13, k_j=max(0,13−2j,13−j)=max(0,13−j), Ndim244. Both t^20,t^21 present; height→∞. This is exactly same coefficient matrix as m_z=0 shell, because k_j unchanged; the extra non-S gcd gives −13 μ Ndim exponent gain. All raw coords divisible z^13 M_{b',odd}^13 as proven earlier (even overlap okay). Convex S-product F in variables (Ceff,μ,ρ,γ').

Base polytope constraints 1.65≤Ceff≤2, μ,ρ≥0, μ+ρ≤.5, Ceff−μ/2+ρ≥2. Its six vertices (scaled Q=60000) are
 (99000,0,30000),
 (99000,0,21000),
 (99000,6000,24000),
 (120000,0,0),
 (120000,0,30000),
 (120000,20000,10000).
These enumerate intersections of triples of boundary planes; gamma interval over each vertex 0 to (Ceff−μ/2+ρ−120000)/2. [Exact BigInt checker](../checks/dyadic-plus3-positive-squarepart-check.js), Q=60000, with input ce'=Ceff/2+3μ/4+3ρ/2, h=γ', μ,ρ, and menu above. Eight distinct QF:
(Ceff,μ,ρ,h) | QF
99000,0,30000,0 | −34056000
99000,0,30000,4500 | −33663000
99000,0,21000,0 | −57819000
99000,6000,24000,0 | −37494000
120000,0,0,0 | −81360000
120000,0,30000,0 | −2700000
120000,0,30000,15000 | −840000
120000,20000,10000,0 | −14810000.
All exact full rank244. Coefficient matrix and previous m_z=0 exact values reproduced directly, m_z=13 subtracts precisely 13 μ Ndim from cost (no matrix changes). Convexity gives F<0 throughout, impossible by ST plus polynomial relation obstruction. Therefore Ceff≥2. This is a single finite fixed-dimensional certificate, no heuristic/variable-dimensional ST.
