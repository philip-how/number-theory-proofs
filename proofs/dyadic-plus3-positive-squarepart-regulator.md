# Positive-height squarepart and ramified-tail regulator bound
28 December 2026; AI-assisted research note. Extends the [nonlinear Subspace theorem](dyadic-plus3-nonlinear-subspace-regulator.md) and its [44/25 certificate](dyadic-plus3-regulator-351over200-certificate.md) to actual squareparts and ramified residuals of positive exponential height. Uses the fixed polynomial relation exclusion from the nonlinear proof. This is a regulator bound, not a generic singleton exclusion or a solution of Erdős #1102.

Let 2^n+3=T z², T squarefree, u=n mod2, D=2^u T, C=3·2^u, y=2^{(n+u)/2}, α=y+z√D, a=logα−½log C, L=½log D. Let R be the logarithm of the fundamental unit. Use the critical integral ξ=X+Z√D from the regular and half-step constructions in the [critical-lattice proof](dyadic-plus3-critical-lattice-subspace-regulator.md), with b nearest R/a or R/(2a), norm |N|=3^b M_b. In regular case M_b≤2. In half-step case M_b divides the ramified bound M; all M_b coprime3. Suppose actual rows n→∞ have limiting μ=log z/L, ρ=log M_b/L, σ=μ+ρ≤1/100, x=b log3/L; x=(lim R log3/L²)/(1+μ) in regular case, half-step uses denominator 2L². These limits exist along a further subsequence whenever investigating bounded normalized regulator ratios. Then **x+3σ/2≥87/50=1.74**. In particular for any sequence with limsup [log z+log M]/L≤1/100, the liminf of R log3/L² (or half-step ratio) is at least 1.725 (and sharper positive μ-dependent bound follows).

Proof: suppose c=x+3σ/2<1.74. The previous unconditional norm/diamond bound ensures b≥2 and b=Θ(L) (also half-step since log M is small; alternatively assume log M≤.01L to guarantee this), so x>0. Put κ=x+ρ, τ=lim |ba−R_j|/a ∈[0,1/2], R_j=R or R/2. log y/L→1+μ, a/L→1+μ; log max abs embeddings ξ /L→τ(1+μ)+κ/2. Since Z=abs radical coefficient is positive integral, τ(1+μ)+κ/2≥1. κ<2 forces τ>0, hence exact logZ/L→γ=τ(1+μ)+κ/2−1≥0. Initial γ≤(μ+κ−1)/2. For W=zX−Zy, the same norm estimate gives limsup log|W|/L≤w=μ+κ−1−γ; W≠0 by asymmetric split-three valuations as before. Let E=CZ²−W². If γ>c−3/2, then 2w+μ+ρ−1<0; and 2γ+μ+ρ−1≤κ+2μ+ρ−2=c+σ/2−2<0. Thus |E| z²M_b/y≤exp(−εL) for fixed ε>0. The first-order primitive two-coordinate ST applies precisely as before; E/U→0 since E exponent<(1−μ−ρ)≤log y/L. This forces 0≤γ≤c−3/2, in particular c≥1.5.

Now κ<2, and 2γ≤μ+κ−1<2μ+κ; 2w≤2μ+2κ−2<2μ+κ. Thus exact P=z²N=2ZW y+W²−CZ² shows 2ZW y/P→1, and lim log|W|/L=w. Set B=Zy, f=W/B, t=P/B², s=C/y²; exact t=f²+2f−s. Both f and t have log absolute /L→−d, d=2+2γ−κ>0; s has log /L→−e, e=2(1+μ). Z is a 3-unit as before; v3(t)=b, v3(s)=1. The exact polynomial relation exclusion using resultant and fixed-base Yu remains unchanged: b=Θ(L), y dyadic exponent Θ(L), nonvanishing from s→0. 

For any fixed menu I with i+2j≤Mword, Ndim=#I and raw coords B^{Mword} f^i t^j, Arch rows are obtained by coefficient pivot elimination on substitution t=f²+2f−s. Weighted columns f^a s^b have weight ad+be; Ω(d,e) is minimum total weight full-rank column basis, concave in (d,e). Raw 2-adic gain y^{Σ(Mword−i−2j)}; raw 3-adic gain 3^{bΣj}; gcd cancellation as audited. The exponent of the S-product is at most
F= Mword Ndim γ + Σ[(1+μ)i+(2+2μ−x)j] − Ω(d,e).
This is convex in (c,γ,μ,ρ) using x=c−3(μ+ρ)/2 and κ=x+ρ. Fixed monomial relation exclusion proves contradiction whenever F<0. Heights as before.

Exact certificate: use a single shell I={(i,j): i≤12, i+j≥11, i+2j≤32}, Ndim=113. The polytope 1.5≤c≤1.74, 0≤γ≤c−1.5, μ,ρ≥0, μ+ρ≤.01 is Cartesian product of two triangles. Scale everything Q=10000. At vertices (c,γ)=(15000,0),(17400,0),(17400,2400), each paired with (μ,ρ)=(0,0),(100,0),(0,100), exact scaled F values respectively:
−2580000,−2502000,−2528100
−317200,−251700,−271200
−263200,−159200,−195700.
All negative (max −159200). Checker is exactly the earlier factor351/200 BigInt checker with Q=10000, evalExact(c,h,M,A,Bcut,mu,rho) computing x=c−3(mu+rho)/2, k=x+rho, d=2Q+2h−k, e=2(Q+mu); sorted weights ad+be (replace every 2bQ by be); cost increment M h+i(Q+mu)+(2Q+2mu−x)j. All scaled inputs even when needed, so integer arithmetic. All nine exact ranks 113. Finite fixed menus, no variable-dimension ST.

## Incorporating the actual non-S squarepart gcd
 choose raw coordinates W^i(zX)^{k_j}P^j B^{Mword−i−k_j−2j}, k_j=max(0,m−2j), with i+j≥Bcut, i+k_j≤A, i+k_j+2j≤Mword. Since f+1=zX/B and z coprime6, every coordinate divisible by z^m. The S-product upper-bound after primitive normalization gains a further z^{-mNdim}; gcd S-parts and z^m are coprime. Arch coefficient matrix expands f^i(1+f)^{k_j}(f²+2f−s)^j, full rank in Q[f,t] by distinct degrees per j. Exact new cost:
F= Mword Ndim γ+Σ[(1+μ)(i+k_j)+(2+2μ−x)j]−mNdim μ−Ω(d,e).
For the fixed menus below, independence and height growth are checked explicitly.

Correction/clarification: to ensure b=Θ(L) in half-step, use universal regular norm/diamond bound R≥(L−O(1))²/log3, then b≈R/(2a) with a=(1+μ+o(1))L and μ bounded. No extra condition on M needed when actual residual M_b already small; limsup bound with M is simply sufficient. Lower ratio 1.725 follows x≥1.74−.015 and 1+μ≥1.

## Auditable substantial regular positive-height extension (using non-S gcd)
Assume regular or half-step with log M_b=o(L), so ρ=0, and ANY limiting 0≤μ≤3/5. Then
    x+(3/2)μ ≥ 33/20 =1.65,
    lim R log3/L² ≥ (1+μ)(33/20−(3/2)μ)
(with the left side replaced by R log3/(2L²) for half-step). This includes z as large as exp(.375 log y+o(log y))=2^{.1875n+o(n)}. At μ=.6, lower factor is 1.2, exceeding basic1.0. No ordinary p² exclusion established.
The phase and exact f,t exponent arguments above apply without change under hypothetical c=x+1.5μ<1.65 because c+μ/2≤1.95<2 and κ=x<2. Use non-S gcd menu with Mword=24,A=12,Bcut=8,m=8. Every raw coordinate has z-power≥m and z coprime6, giving factor z^{-mNdim} beyond the previous S-product. Polynomial relation obstruction for this menu: any fixed rational linear relation among its coordinates is a nonzero polynomial G(f,t), since for each j the distinct i monomials have common nonzero (1+f)^{k_j} and independent f^i. Primitive height tends∞ because menu contains (i,j)=(0,8),(0,9) (both k_j=0); ratio t→0. Exact coefficient matrix rows are f^i(1+f)^{k_j}(f²+2f−s)^j after substitution, rank Ndim=74.
F convex in (c,γ,μ) as before. Exact polytope is triangle 15000≤c≤16500, 0≤γ≤c−15000 times interval 0≤μ≤6000 (scaled Q=10000), ρ=0. At (c,γ)=(15000,0),(16500,0),(16500,1500), each paired with μ=0,6000, exact QF values respectively:
−800000,−944000
−276000,−539000
−59000,−104000.
All strict negative, full rank74. Checker modification to previous positive-height evaluator: add m=8, k0=max(0,m−2*j); skip if i+k0>A or i+j<Bcut or i+k0+2*j>M; cost increment M*h+(i+k0)*(Q+mu)+(2*Q+2*mu−x)*j−m*mu; before the existing expansion loop for t^j, multiply current coefficient row by (1+f)^k0 via k0 repetitions of r_new[a,b]+=r[a,b] and r_new[a+1,b]+=r[a,b] using BigInt. All other BigInt elimination and column weight logic unchanged. The six maxima independently reproduced by exact arithmetic. No varying prime set in ST used.

## Joint squarepart and ramified-tail extension (half-step)
For a critical half-step residual M_b, every odd q|M_b divides D and norm N. Then X²=DZ²+N≡0 mod q, so q|X. Since M_b is squarefree, M_{b,odd}|X. Thus zX divisible z M_{b,odd}, and P=z²N divisible z² M_{b,odd}; this product divisibility holds even if z and M_b share factors. Choose two nonnegative integer parameters m_z,m_R and k_j=max(0,m_z−2j,m_R−j). Every raw coordinate of the non-S gcd menu is divisible by z^{m_z}M_{b,odd}^{m_R}, coprime6 (constant factor2 in M_b has no asymptotic contribution). Thus new F has extra −Ndim(m_z μ+m_R ρ) in place of −Ndim m μ. Same Arch/3-adic bounds, exact independent polynomial shapes, and convexity in (c,γ,μ,ρ) hold.
**Theorem:** for any limiting μ,ρ≥0 with μ+ρ≤.6 in the regular or half-step construction, x+1.5(μ+ρ)≥329/200=1.645. Equivalently, the lim normalized regulator R log3/L², or half-step R log3/(2L²), is ≥(1+μ)[329/200−(3/2)(μ+ρ)]. The actual phase bound proof applies under hypothetical c<1.645 since c+σ/2≤1.945<2. This covers a positive exponential ramified tail, not merely a dominant-prime kernel of subexponential residual.
Certificate Mword=24,A=14,Bcut=8,m_z=6,m_R=4, Ndim=90, k_j=max(0,6−2j,4−j). Exact scaled Q=10000 nine vertices of triangle (c,γ)=(15000,0),(16450,0),(16450,1450) times triangle (μ,ρ)=(0,0),(6000,0),(0,6000):
−960000,−1236000,−1394000
−236300,−673900,−774000
−17500,−142700,−304700.
All strictly negative, full rank90, checked via BigInt. In prior checker modification replace k0=max(0,m−2j) by max(0,m_z−2j,m_R−j), and subtract m_z*mu+m_R*rho per coordinate. Height as before (contains t^8,t^9), no changing S. The lower bound is on actual residual M_b; one can state a weaker uniform bound using log M instead. No actual p² exclusion.

## Reproducible certificate
Run `node checks/dyadic-plus3-positive-squarepart-check.js` from the repository root. The [checker](../checks/dyadic-plus3-positive-squarepart-check.js) reproduces all 24 vertex values, with full ranks 113, 74 and 90, using BigInt coefficient arithmetic. Independent audit verified the shared-factor gain even when z and M_b overlap: both multiplicities occur in each raw coordinate itself. These are fixed finite matrices; there is no varying-dimension Subspace theorem.
