# General signed odd shift nonlinear regulator factor 44/25
AI-assisted unconditional partial result, 28 December 2026. Exact generalization of [the +3 nonlinear Subspace theorem](dyadic-plus3-nonlinear-subspace-regulator.md) to every fixed odd integer c with |c|>1 (positive or negative, including composite). No generic square-divisor exclusion or priority claim. No half-step claim for shifts without an independently established half-step generator.

Let 2^n+c=Tz²>0, T squarefree positive, z>0, u=n mod2, D=2^u T, y=2^{(n+u)/2}, C=2^u c (signed), α=y+z√D. Work in K=Q√D, L=½log D, ε>1 the positive fundamental unit (ordinary regulator R=log ε, norm may be ±1). T,z odd and coprime to |c|. Under log z=o(n), the theorem is
    liminf R log|c|/L² ≥44/25.
More generally along any actual limiting μ=log z/L∈[0,.6], writing x=lim R log|c|/[(1+μ)L²] finite, one has x+1.5μ≥1.65 (same regular positive-squarepart theorem). D→∞ in stated regimes.

**Basic norm lattice.** Norm α=−C, conjugate sign irrelevant, a=logα−½log|C|=(1+μ+o(1))L. Every odd q|c is coprime to T,z, y; D≡y²/z² modq nonzero, so q splits. Conjugates of α coprime at q, hence one oriented prime above q carries v_q(c) and the other zero. If u=1, 2 ramified and α has ideal valuation1 at its prime. The lattice (jR+b a,b log|c|/2) has determinant R log|c|/2. For any nonzero lattice vector construct integral ε^j α^b/2^{u floor(b/2)} when b≥0, or ε^j barα^{−b}/2^{u floor(|b|/2)} if b<0. Largest log absolute embedding equals |jR+b a|+|b|log|c|/2+O(1). Nonrational by asymmetric q valuations when b!=0 or nontrivial unit for b=0. Any nonrational algebraic integer in quadratic field has absolute embedding max≥√D/2, by coefficient denominator≤2. Minkowski diamond gives R≥(L−O(1))²/log|c| exactly as prior +3 proof; sign and half-integral order only fixed offsets. In particular b nearest R/a is Θ(L) whenever x bounded.

**Critical element.** ξ=ε⁻¹ α^b/2^{u floor(b/2)} integral. Multiply by2 if D≡1 mod4 to get ξ_*=X0+Z0√D with integer coefficients; otherwise no multiplication. Let X=|X0|, Z=|Z0|. Z>0 by split asymmetry, X>0 for large D since norm magnitude |N|=|c|^b·2^v with v≤3 and T>1 coprime c. Norm sign arbitrary, N=X²−DZ². All q|c have v_q(N)=b v_q(c), and Z is q-unit: if q|Z, norm divisibility implies q|X, contradicting one zero oriented valuation of ξ_* (constant factor2 is q-unit).
Set W=zX−Zy, P=z²N, B=Zy. Exact equation
    P=W²+2BW−C Z².
W≠0 because then X/Z=y/z and ξ_* is rational multiple of α or its conjugate up to signs; split valuation difference would be ±v_q(c), not ±b v_q(c). E=C Z²−W² cannot vanish even if C positive square: E=0 would imply P=2ZWy; but v₂(P)=v≤3 (z odd), whereas v₂(2ZWy)≥log₂ y+1→∞. This resolves the nonsquare-C dependency of the original +3 proof. Absolute norm estimate |W|≤z |N|/(X+Z√D)+ |C| Z/(z√D+y) unchanged.
 
**Subexp phase.** Suppose a limiting ratio x=R log|c|/L²<44/25 with μ=0; basic floor x≥1. Let τ=lim dist(R/a,Z). Largest absolute embedding log/L→τ+x/2, so τ≥1−x/2>0; exact γ=lim logZ/L=τ+x/2−1≥0 and γ≤(x−1)/2. limsup log|W|/L≤x−1−γ. If γ>x−3/2, then E exponent≤2max(γ,x−1−γ)<1. Apply primitive integer 2-vector ST to U=2ZWy,V=−P with E=U+V≠0. Since U divisible by y, V by |c|^b, finite places S={∞,2} union {q|c}; product after gcd cancellation ≤|EV|/(y|c|^b)≪|E|z²/y →exp(−εL). Height grows since E/U→0; limiting ratio forces forbidden U+V=0 line. Thus 0≤γ≤x−3/2, x≥1.5. Both E and W²−CZ² have exponent below x since x<2, so P/(2BW)→1; exact w=lim log|W|/L=x−1−γ. Define f=W/B,t=P/B²,s=C/y² (signed); t=f²+2f−s. Log|f|,log|t| over L→−d with d=2+2γ−x>0; log|s|/L→−2.

**Polynomial relation obstruction.** Choose any fixed q|c. Then v_q(t)=b v_q(c) (linear in L), v_q(s)=v_q(c) fixed. For nonzero fixed G(F,T), if G depends only on T, nonzero t→0 forbids infinitely many zeros. Otherwise resultant H(T,S)=Res_F(G,F²+2F−T−S) nonzero; remove maximal T-factor and clear rational denominators so H(0,S) nonzero fixed integer polynomial. Along relation H(t,s)=0, v_q(H(0,s))≥b v_q(c) by q-integrality. Factor at fixed q-place in a field containing its roots, all valuations v_q(s−ρ) bounded below uniformly; some nonzero fixed root ρ has v_q(s−ρ)≫L infinitely. Since s=C·2^{−2m'}, m'=(n+u)/2, fixed parity, fixed C (signed nonzero), and v_qρ=v_qC, the fixed local units 2,C/ρ give v_q((C/ρ)2^{−2m'}−1)≫L, contrary to fixed-number Yu O(log m') for nonzero form. Exact zero impossible infinitely since s→0 arch. Same proof as audited earlier, all signs harmless.

**Monomial certificate.** For I={(i,j):i≤12,i+j≥11,i+2j≤32}, Ndim=113, coordinates B^32 f^i t^j. At2 gain y^{Σ(32−i−2j)}, at q|c gain q^{b v_q(c) Σj}; total |c|^{bΣj}. Gcd cancellation across finite S as usual. Arch coefficient matrix after t=f²+2f−s; column weights ad+2b. The exponent F=32Ndim γ+Σ[i+(2−x)j]−Ω(d) is identical to prior +3 proof, convex. Scale Q=1400; triangle 1.5≤x≤44/25, 0≤γ≤x−1.5 has vertices (2100,0),(2464,0),(2464,364). [Exact BigInt evaluator](../checks/dyadic-plus3-positive-squarepart-check.js) gives QF respectively −361200,−17192,−3752; all ranks113. This single shell covers the entire phase triangle directly, no need intermediate 5/3/12/7 results. Primitive height tends∞ by ratio t^12/t^11=t→0. ST => nonzero fixed polynomial relation, contradicted above.

**Positive squarepart extension.** For μ∈[0,.6], define x=b log|c|/L, effective c_eff=x+1.5μ. Hypothetical c_eff<1.65 gives x<2; exact γ,w and phase 0≤γ≤c_eff−1.5 by [the positive-height proof](dyadic-plus3-positive-squarepart-regulator.md) using same norm, |E| z²/y, and c_eff+μ/2<2. Nonzero E and height handled above. Weights d=2+2γ−x, e=2(1+μ), fixed polynomial obstruction unchanged (m'~L). Use prior non-S gcd menu W^i(zX)^{k_j}P^j B^{24−i−k_j−2j}, k_j=max(0,8−2j), i+k_j≤12,i+j≥8, all divisible by z^8 coprime to 2c. Extra gcd gain z^{−8Ndim} exact even if sign N or C flips. Same six-vertex N74 certificate from positive-squarepart theorem yields x+1.5μ≥1.65. No new numerical computation needed (identical F).

## Improved subexponential floor 177/100

The same arithmetic phase and obstruction above apply for every signed odd shift |c|>1 with subexponential squarepart. Replacing only the fixed monomial certificate with the two menus below strengthens the limit to **177/100**. The positive squarepart bound remains unchanged.

# Submodular menu optimization and exact factor 177/100
05:30 pass. Extends audited nonlinear regulator theorem via arbitrary fixed finite menu. All final certificate arithmetic exact rational/BigInt, no modular rank assumption. Applies to ordinary regular subexp z, half-step subexp z and residual, and signed fixed odd c extension.

## Menu optimization
For a fixed ambient list of monomials f^i t^j with i+2j≤M, expand t=f²+2f−s over Q and sort columns by Arch weight. If S is selected row subset, Ω(S) is sum of minimum weighted full-rank column basis. Equivalently Ω(S)=w_max |S|−Σ (w_{k+1}−w_k) rank(projection of S onto first k columns). The prefix ranks are vector-matroid rank functions, submodular in S. Therefore F(S)=cost(S)−Ω(S) is submodular for fixed M and phase; cost additive per row. This enables Lovász convex extension minimization via projected subgradient: sort row scores, incremental Gaussian elimination yields pivot weight per added row and all prefix marginal F values, giving a valid subgradient. A negative prefix is a candidate menu. For search only, modular rank over 100003 used; final exact checker independently recomputed all ranks. Also local search via removals/additions improved shells: removal Ω marginal is weight of earliest column-prefix whose span contains unit basis vector e_r, obtainable from row of inverse greedy pivot column matrix; addition marginal is next pivot weight after reducing candidate row. Neither numerical optimizer nor global optimality required in proof.

## Exact two-menu polygon proof
After first-order phase, any hypothetical limiting ratio c∈[1.5,1.77] has 0≤γ≤c−1.5. Use Q=10000 and split at γ=.1.
- Low γ≤.1: usual M32,A12,Bcut11 shell, N113. Four vertices (c,γ) scaled (15000,0),(16000,1000),(17700,0),(17700,1000). Exact QF respectively −2580000,−1710000,−25600,−207800.
- High γ≥.1: M48 arbitrary menu, N225. For each j=0,...,24 include i≥0 iff bit i set in following hexadecimal mask:
  1e0000,1e0000,1f8000,1fc000,1fe000,ff000,1ff800,7fc00,7fe00,7ff00,3ff80,3ffc0,1ffe0,1fff0,fff8,7ffc,3ffe,1fff,fff,7ff,1ff,7f,1f,7,1.
All i+2j≤48. Contains (i,j)=(0,23),(0,24), so primitive height→∞. Three vertices (16000,1000),(17700,1000),(17700,2700) exact QF respectively −5240000,−534000,−81400. Full rank225 at all vertices.
Both phase regions convex and F convex as in earlier proof, negative vertices imply F<0 throughout. ST and resultant/Yu rule out all limiting c≤1.77 (asymptotic liminf≥1.77). No additional hypotheses or changing dimension.

The [checked exact BigInt evaluator](../checks/dyadic-plus3-positive-squarepart-check.js) uses Q=10000. For low menu unchanged filter. For high menu replace filter by
    const masks= [ ... strings above ... ].map(s=>BigInt('0x'+s));
    if (((masks[j] >> BigInt(i)) & 1n)===0n) continue;
and set M=48. All subsequent row expansion, ascending weight sort, gcd-based cross multiplication, exact pivot rank, cost formulas unchanged. All displayed exact values reproduced independently of modular search. No general owner exclusion.

## Improved 71/40 bound

# Exact extension to 71/40=1.775
Same proof and submodular menu search as the preceding 177/100 section. Fixed exact certificate below proves asymptotic liminf ≥71/40 (regular and half-step subexp as before; signed odd c regular, using the audited arithmetic above). Q=10000 throughout. Entire phase triangle 1.5≤c≤1.775, 0≤γ≤c−1.5 split into three convex bands.

Low 0≤γ≤.04, shell M16,A7,Bcut1 (N55). Vertices (15000,0),(15400,400),(17750,0),(17750,400), exact QF −680000,−529600,−187500,−122300.
Middle .04≤γ≤.15, shell M32,A12,Bcut11 (N113). Vertices (15400,400),(16500,1500),(17750,400),(17750,1500), exact QF −2232000,−1275000,−62300,−207500.
High γ≥.15, M48 arbitrary menu N193. Hex masks by j=0..24 (bit i set iff selected):
c0000,e0000,f0000,f8000,fc000,7e000,7f000,7f800,3fc00,3fe00,3ff00,1ff80,1ffc0,ffe0,7ff0,3ff8,1ffc,1ffe,fff,7ff,1ff,7f,1f,7,1.
Vertices (16500,1500),(17750,1500),(17750,2750), exact QF −2994500,−263500,−16500. Full rank at all vertices; contains t^23,t^24. All BigInt exact checker values reproduced, no modular rank assumption. Convexity yields negativity and ST contradiction throughout. No generic owner exclusion.
