# Joint regular/half-step regulator phase: factor 39/20 at positive dominant-prime tail
28 December 2026; AI-assisted research. Uses exact phase coupling of both critical elements in a single actual real field, and the residual non-S gcd theorem in [positive squarepart and ramified-tail regulator bounds](dyadic-plus3-positive-squarepart-regulator.md). No ordinary owner exclusion.

Let 2^n+3=Tz², with log z=o(n), D=2^uT, L=½logD, a=logα−½logC ~L. Assume half-step generator β²/r₀=ε as in the [complementary Pell split](dyadic-plus3-prime-kernel-half-regulator.md), actual residual M_b divides M=lcm(r₀,2^u), and limsup log M/L≤1/2. This holds for dominant q|T with q≥D^{3/4−o(1)} by M≤2D/q. Then
    liminf R log3/L² ≥39/20 =1.95.
Prior independent regular nonlinear floor was 44/25=1.76, while prior half-step joint residual floor at ρ=.5 yields 1.79. This strengthens their intersection.

Suppose contrary actual n with limiting c=R log3/L² in [44/25,39/20), using previous audited regular floor. Select subsequence fixing u, parity of nearest regular b and limiting τ=dist(R/a,Z)∈[0,1/2]. For exact half-integer ties choose either nearest b; both formulas for half-distance below give same value 1/4 when τ=1/2. The critical regular ξ has γ=lim logZ/L=τ+c/2−1 and 0≤γ≤c−3/2, by audited first-order phase. Thus τ≥1−c/2>0.

Let b' nearest R/(2a), τ'=dist(R/(2a),Z), and ρ=lim log M_{b'}/L≤1/2 after further subsequence. Critical half-step ξ' has b' log3/L→x=c/2, norm exponent κ'=x+ρ<2. As before, nonzero integral radical coefficient Z' implies τ'+κ'/2≥1, hence τ'>0 and exact γ'=lim logZ'/L=τ'+κ'/2−1≥0. If regular b even, τ'=τ/2, giving γ'=(γ+ρ−1)/2<0 since γ≤c−1.5<.45 and ρ≤.5. Contradiction. If b odd, τ'=(1−τ)/2, giving
    γ'=(c−2+ρ−γ)/2,
so 0≤γ'≤(c−2+ρ)/2 and c+ρ≥2. These formulas are exact nearest-integer distance identities (including ties), no choice of embedding sign relevant.

Apply positive-height non-S gcd monomial theorem to half-step ξ' with μ=0. Its f,t exponents d=2+2γ'−κ'>0, e=2 hold: determinant W' nonzero and limsup log|W'|/L≤κ'−1−γ'; 2γ'≤κ'−1, 2(κ'−1−γ')<κ' since κ'<2, so residual negligible vs P and exact determinant exponent follows. b'=Θ(L), Z' 3-unit, same fixed polynomial relation exclusion via resultant/Yu. No separate first-order half-step phase bound needed.

Use fixed polynomial shell Mword=40,A=20,Bcut=16,m_z=0,m_R=10, k_j=max(0,10−j), Ndim=149. Both t^16,t^17 coordinates included. The actual ramified gcd M_{b',odd}^{10} divides every raw coordinate because odd residual ramified q divides X' and N'. Cost F exactly as in positive-squarepart draft with x=c/2, c_eff=x+1.5ρ, μ=0. F convex in (c,ρ,γ') because affine parameter substitutions and Ω minimum full-rank column weight.

Scaled Q=10000. Feasible base polygon c∈[17600,19500],ρ∈[0,5000], c+ρ≥20000; its four vertices are (17600,2400),(17600,5000),(19500,5000),(19500,500). Above every base vertex choose γ'=0 and (c−20000+ρ)/2; these give all vertices (duplicates harmless) of clipped 3D polytope. The [exact checker](../checks/dyadic-plus3-positive-squarepart-check.js) from the joint gcd extension with input c_eff=c/2+3ρ/2, h=γ', μ=0, rho=ρ, Mword40,A20,Bcut16,m_z0,m_R10. Six distinct scaled F values:
(c,ρ,h) | QF
17600,2400,0 | −5409200
17600,5000,0 | −1990800
17600,5000,1300 | −1535200
19500,5000,0 | −818500
19500,5000,2250 | −19000
19500,500,0 | −6724000
All exact BigInt full rank149, max −19000. Convexity yields F<0 throughout, forcing prohibited fixed polynomial relation, contradiction. This proves factor39/20. No effectivity, no direct fixed-shift squarefree infinitude.

The six integer certificate values and all ranks were independently reproduced; run `node checks/dyadic-plus3-positive-squarepart-check.js`.
