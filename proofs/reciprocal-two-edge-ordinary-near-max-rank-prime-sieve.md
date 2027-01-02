# Reciprocal near-maximal native rank: a two-edge prime-pair sieve for common ordinary owners

2 January 2027. AI-assisted partial theorem. Fix reciprocal signed bases A=−2,C=3, so odd prime rows r have A^r−C=−(2^r+3) and reciprocal prime rows s have C^s−A=3^s+2. For any fixed 0≤a<1, put L=(log X)^a. Then the number of ordered prime pairs r,s∈[X,2X] for which there is a common actual ordinary squareowner

    p² | 2^r+3,   p² | 3^s+2,
    p odd ordinary to 2,   D=ord_p(−2) ≥ X/L

is o(X/log X). In particular deleting a density-zero set of prime rows from either side makes the remaining two reciprocal banks disjoint in this common high-rank ordinary sector. No bound on prime height or coindex is imposed; the actual bridge relation supplies them. The same argument works for fixed signed reciprocal integer bases A,C that are p-units at the contacts, with ordinary status (or common surplus depth) measured relative to A. This is a two-edge shared-owner result, not a restriction on an isolated singleton in either family.

The proof fills the near-maximal rank two-edge cycle sector by a two-polynomial sieve, where the earlier arbitrary graph tuple count needs surplus edges E>R. It differs from the earlier quadratic-prime-root equidistribution obstruction, which does not require the reciprocal row prime but uses bounded coindex and winding.

## 1. Actual reciprocal order gives a quadratic prime-almost-prime system

At the common actual p² contact we have A^r=C and C^s=A mod p². Thus the true order of A modulo p² divides rs−1. Since p is odd ordinary to2 and (−2)^(p−1)=2^(p−1), its true lifted order is exactly pD. Hence write positive integers
    p=hD+1,   rs−1=k pD,
giving the exact relation
    rs=F_{h,k}(D):=kh D²+kD+1.                            (1)
Here h≥1 by D|p−1, k≥1 since r,s>1. Consequently when D≥X/L and r,s≤2X,
    h k≤4L²,   D≤2X/sqrt(hk).                            (2)
Every admissible D,h,k determines p and the positive product rs, hence at most two ordered prime pairs by unique factorization. It is enough to count integers D in this range for which hD+1 is prime and F_{h,k}(D) has both prime factors at least X. This is stronger than merely sieving the original r variable: the linear owner-prime polynomial and the quadratic semiprime polynomial are forced simultaneously.

## 2. Uniform two-polynomial upper sieve

Fix a small ε>0 to be chosen in terms of a, and use primes in
    z_0<l≤z,   z_0=exp((log X)^ε),   z=X^η,
where η>0 is a sufficiently small fixed constant (e.g. choose η after fixing the dimension-three upper sieve level). Let H=floor(2X/sqrt(hk)); since hk≤4L², H≫X/L. Actual candidates have p≥D≥X/L and r,s≥X, so p and F_{h,k}(D)=rs are indivisible by all these sieve primes for large X.

The discriminant of F is Δ=k²−4kh=k(k−4h). For all h,k in (2), |Δ|≪L⁴. Every nonzero prime divisor of 2hkΔ (omit Δ when zero) is below z_0 for large X. Thus at any selected prime l, h,k are units; the linear polynomial hD+1 has one root, which is not a root of F since F(−1/h)=1. If Δ=0 then k=4h and F=(2hD+1)² has exactly one distinct root, giving two distinct forbidden classes. If Δ is a nonzero rational square integer, F has two distinct roots giving three forbidden classes. In every remaining case (including negative Δ), the quadratic has 1+χ(l) roots, where χ is the nonprincipal primitive real quadratic character associated with Q√Δ. Its conductor q≤4|Δ|≪L⁴. The total forbidden classes then number
    ω(l)=2+χ(l) ∈{1,3}.                                 (3)

Uniformly over nonsquare discriminants here,
    Σ_{z_0<l≤z} χ(l)/l = o(1).                            (4)
Use the classical unconditional Siegel–Walfisz theorem (e.g. Montgomery–Vaughan, Multiplicative Number Theory I: Classical Theory, Corollary 11.21). For t≥z_0, q≤(log t)^B for a fixed B depending on a,ε. Summing the prime AP estimate with χ weights cancels the main term, and the at most q factor in errors is absorbed by exp(−c_B sqrt(log t)). Hence uniformly |Σ_{l≤t}χ(l)|≪_B t exp(−c'_B sqrt(log t)) for t≥z_0. Partial summation proves (4). Ineffective constants are allowed; no GRH or effective zero-free bound is assumed.

By (3)–(4) and Mertens, uniformly including square and zero Δ,
    Σ_{z_0<l≤z} ω(l)/l ≥2(1−ε) log_2 X+O(1),
and therefore the sieve product is at most
    ∏_{z_0<l≤z}(1−ω(l)/l) ≪ (log X)^(−2+2ε).             (5)
The square Δ case only strengthens the exponent.

For completeness, the standard fundamental-lemma upper-bound sieve here has bounded dimension at most 3 because ω(l)≤3 and ω(l)<l for every selected prime. The dimension product condition follows uniformly from Mertens. Take upper sieve level R=X^(1/4), and choose η sufficiently small so log R/log z is a large fixed constant depending only on the dimension. Standard bounded-dimension upper weights |λ_d^+|≤1 supported on squarefree d≤R then have main term O(∏(1−ω(l)/l)); see the fundamental-lemma argument of Tao–Teräväinen, “The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero”, JLMS 106 (2022), Lemma 3.2, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.12663 . One may set ω=0 at primes outside the selected range. For this integer interval the exact CRT remainder per squarefree d is O(ρ(d)), ρ(d)=∏_{l|d}ω(l)≤3^{ω(d)}. Consequently the total remainder is O(Σ_{d≤R}3^{ω(d)})=O(R(1+log R)²), by comparison with the triple divisor function. Thus the number of possible D for fixed h,k is uniformly at most
    ≪ H/(log X)^(2−2ε)+X^(1/4)(log X)².                 (6)
This estimate does not require a uniform asymptotic for polynomial prime values, only the upper sieve.

## 3. Sum the exact coindex/winding parameter capacity

By (2),
    Σ_{h k≤4L²} 1/sqrt(hk) ≪ L log(2L),
    #{(h,k):hk≤4L²} ≪ L² log(2L).
The first bound follows by summing k^−1/2 first and then the harmonic sum over h; the second is the elementary divisor summatory bound. Using at most two ordered factor pairs for each D,h,k, (6) gives an upper bound for the theorem's reciprocal prime-row tuples:
    ≪ X L log(2L)/(log X)^(2−2ε)
        + X^(1/4) (log X)² L² log(2L).
Choose ε>0 with a+2ε<1. Since L=(log X)^a, both terms are o(X/logX). This proves the claimed shared-bank rarity even with no initial owner height, index factorization or small-cofactor condition.

## 4. Common genuine-surplus extension, and remaining native plateau obstruction

The same conclusion holds at any unknown native prime p provided both reciprocal contacts reach depth above its native first lift: more precisely, let w_p=v_p(A^{D}−1), and suppose p^{w_p+1} divides both A^r−C and C^s−A. Then ord_{p^{w_p+1}}(A)=pD by LTE, so (1)–(2) hold unchanged. The conclusion also applies if the two contact depths differ, with their minimum at least w_p+1. No assumption that the native first lift is one is needed in this form.

For a pure shared native plateau contact at both rows, where the minimum depth does not exceed w_p, the congruence only forces D|rs−1, **not** pD|rs−1. Then the exact relation becomes rs=kD+1 and h,k need not satisfy (2). The present quadratic sieve cannot simply be applied to that branch. At first missing digit, if both native depths equal w_p, writing A^r=C+p^{w_p}U, C^s=A+p^{w_p}V, A^D=1+p^{w_p}W modulo p^(w_p+1), the relation rs−1=kD only yields kW≡V/A+sU/C mod p; it does not force k≡0. This identifies the precise missing wild factor rather than presuming it arises from reciprocity.

No high-rank singleton in one family is excluded. The theorem instead prevents common reciprocal squareowners at the stated near-maximal true native rank on almost every prime row of either family. It leaves smaller-rank shared owners, unpaired first hits, and native plateau-only common contacts unresolved, and does not prove fixed-shift squarefree infinitude.


---

---

# Page-exceptional squareclass counting sharpens the reciprocal two-edge sieve to near-linear logarithmic rank loss

2 January 2027. AI-assisted extension of the baseline reciprocal two-edge sieve above. In the same setting, r,s∈[X,2X] primes, actual common ordinary p²|2^r+3 and p²|3^s+2, put D=ord_p(−2). For every fixed ε>0, take

    L=log X/(log_2 X)^(2+ε). 

Sections 1–4 first obtain exponent 5+ε; Sections 5–6 establish the stronger displayed bound.

Then the number of ordered prime pairs admitting any such p with D≥X/L is o(X/log X). As before it applies also to shared contacts above the first native plateau at both rows, where pD divides the actual lifted order. The theorem does not apply to isolated singleton owners or plateau-only common contacts.

## 1. Exact parameters and the unique exceptional quadratic character

Retain the exact arithmetic p=hD+1, rs=kh D²+kD+1, hk≤4L², D≤2X/sqrt(hk). Each h,k,D gives at most two ordered prime pairs. The discriminant of the quadratic F_{h,k} is Δ=k(k−4h); all relevant nonzero nonsquare Δ have absolute value O(L⁴). Choose Q_0=C L⁴ to dominate their primitive quadratic conductors, which are at most 4|Δ|. All bad prime divisors of 2hkΔ are ≤Q_0. For zero Δ omit it from this bad-prime product.

Use the classical Landau–Page theorem at Q=Q_0, T=2: among primitive real characters of conductor at most Q_0 there is at most one with real zero β>1−b/log(2Q_0), for an absolute b>0. Call it χ_* when it exists. For the prime number theorem with a possible unique exceptional bias term we use S. Drappeau et al., “The first moment of primes in arithmetic progressions: beyond the Siegel–Walfisz range”, Trans. Lond. Math. Soc. (2021), Theorem 1.2 and formula (1.4), https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/tlm3.12030 (which cite the classical Page and Montgomery–Vaughan results). At parameter t, the possible t-exceptional character has conductor ≤exp(sqrt(log t)) and real zero β>1−b/(2 sqrt(log t)); the PNT-AP has its corresponding exceptional term and O(t exp(−c sqrt(log t))) for q in this range. We only use q≤Q_0 much smaller than exp(sqrt(log t)).

Take z_0=exp(B(log(2Q_0))²) with B a sufficiently large fixed absolute constant, and z=X^η for the small fixed η of the bounded-dimension upper sieve. Then z_0<z for large X. If t≥z_0, a t-exceptional primitive character of conductor ≤Q_0 necessarily satisfies β>1−b/log(2Q_0), and is therefore χ_*. For any primitive nonprincipal χ of conductor q≤Q_0 other than χ_*, summing the PNT-AP formula with χ weights cancels the main term and also the exceptional term by character orthogonality (if an inducing exceptional conductor divides q, its character is distinct from this primitive χ). The resulting error O(q t exp(−c sqrt(log t))) is absorbed into O(t exp(−c' sqrt(log t))) by choosing B large. Partial summation gives
    Σ_{z_0<l≤z} χ(l)/l = o(1)
uniformly for such characters. This avoids an ineffective choice of Siegel–Walfisz exponent tending to infinity.

For any possible χ_* conductor q_*, Siegel's theorem on real zeros implies, for every fixed D_1>0,
    q_* ≫_{D_1} (log Q_0)^{D_1}.                         (1)
Indeed 1−β ≫_δ q_*^{−δ} for every fixed δ>0 (the standard Siegel consequence, also used in the cited paper), while Page exception gives 1−β<b/log(2Q_0); choose δ=1/D_1 up to harmless constants. This is ineffective but sufficient. No lower bound on 1−β beyond Siegel is used.

## 2. Nonexceptional parameter pairs

For every h,k whose discriminant is zero, a nonzero square, or a nonsquare inducing a character other than χ_*, the local root calculation from the baseline proof gives
    Σ_{z_0<l≤z} ω(l)/l ≥2 log_2 X−4 log_2(2Q_0)+O(1),
with ω(l) the count of distinct roots of the owner-prime linear polynomial and the rough semiprime F. This uses disjointness of those root sets (F(−1/h)=1), the quadratic character root formula for nonsquare or negative discriminant, and Mertens over the selected range. Thus the uniform upper sieve product is
    ≪ (log(2Q_0))⁴ / (log X)².
Use the exact same bounded-dimension upper weights and CRT error O(ρ(d)), summed over d≤X^(1/4), giving O(X^(1/4)(log X)²) remainder per h,k. The sum over nonexceptional parameters of the main terms is
    ≪ X L log(2L) (log(2Q_0))⁴ /(log X)².
Since log Q_0≍log L≍log_2 X here, and L=log X/(log_2 X)^(5+ε), this is O(X/[(log X)(log_2 X)^ε])=o(X/log X). All remainders remain negligible even over all hk≤4L², because that pair count is O(L² log(2L)).

## 3. Arithmetic squareclass capacity of exceptional parameter pairs

If χ_* occurs for the discriminant of any candidate, let D_0 be the signed squarefree integer with Q√D_0 corresponding to χ_*. Then |D_0|≤q_*≤4|D_0| and D_0≠1. Exceptional pairs have Δ=k(k−4h)=D_0 times a nonzero integer square. We show their weighted count satisfies
    Σ_{hk≤4L², exceptional} 1/sqrt(hk)
       ≪ τ(|D_0|) |D_0|^(−1/4) (log(2L))³.                (2)

Write g=gcd(k,|k−4h|), u=k/g>0, v=(k−4h)/g≠0, so gcd(u,|v|)=1 and u>v. Because the squarefree part of u v is D_0 and the factors are coprime, write
    u=d_1 s²,   v=d_2 t²,
where d_1>0, d_2 signed squarefree, d_1 d_2=D_0, and s,t≥1. There are at most τ(|D_0|) choices of d_1, d_2. Since h=g(u−v)/4, the weight is 2/[g sqrt(u(u−v))] and
    g sqrt(u(u−v))≤4L.
Dropping the divisibility condition 4|g(u−v) only overcounts. Summing 1/g gives O(log(2L)), so the remaining weight at fixed d_1,d_2 is at most this factor times
    Σ_{s,t≥1, u>v, u(u−v)≤16L²} 1/[sqrt(u) sqrt(u−v)].     (3)
In all cases s,t≪L, since u≥1, u−v≥1, and u and |v| are bounded by O(L²).

If d_2<0, then u−v≥|d_2| t², so the summand is at most 1/(sqrt(|D_0|) s t). Independent harmonic sums give O(log²(2L)/sqrt(|D_0|)), stronger than needed.

If d_2>0, fix s, so u=d_1 s². For t<sqrt(u/d_2), the nearest integer below that endpoint contributes at most 1 to the sum of 1/sqrt(u−d_2 t²), since the strictly positive difference is integer. All earlier terms are bounded by the integral of the increasing function through the endpoint, ≤π/(2 sqrt(d_2)). Thus after multiplying by 1/(sqrt(d_1)s) and summing s, (3) is O(log(2L)/sqrt(d_1)). Conversely fix t, put R=sqrt(d_2/d_1)t, and sum s>R. The nearest integer above R contributes ≤1/(sqrt(d_2)t), since sqrt(d_1)s≥sqrt(d_2)t and sqrt(u−v)≥1. The remaining terms are bounded by the integral of the decreasing function
    ∫_R^∞ dx/[d_1 x sqrt(x²−R²)]
         = π/(2 d_1 R)=O(1/(sqrt(d_1 d_2)t)).
Sum t to get O(log(2L)/sqrt(d_2)). Taking the smaller bound gives O(log(2L)/|D_0|^(1/4)). Multiplying by the g harmonic sum and summing all partitions proves (2) also in this positive discriminant case. No assumption on distribution of these discriminants among integers or primes is used.

Use the elementary divisor bound τ(|D_0|)≪|D_0|^(1/8), then (2) is ≪q_*^−1/8(log(2L))³. By (1) and log L≍log Q_0, this is smaller than every fixed inverse power of log L, with ineffective implied constants:
    Σ_{hk≤4L², exceptional} 1/sqrt(hk) ≪_B (log(2L))^−B
for every fixed B>0.

## 4. Sieve only the owner prime on the exceptional family

For exceptional pairs the quadratic could lose almost all its small-prime roots from the exceptional bias; no unjustified dimension-two lower bound is imposed. Sieve only the single linear polynomial hD+1 on z_0<l≤z (h<z_0). Its product is ≪log z_0/log X≪(log Q_0)²/log X by Mertens. Using the same upper sieve and uniform remainder, summing main terms over exceptional h,k gives
    ≪ [X (log Q_0)²/log X] · Σ_exceptional 1/sqrt(hk)
     = o(X/log X)
by (2)–(1). The remainders were already negligible over the entire parameter bank. This proves the theorem without any assumption excluding the possible real zero. The arithmetic cost of that single squareclass is small enough to lose one full sieve dimension.

All claims remain common-contact restrictions. In a shared native plateau with min depth≤w_p the wild prime p is not forced into the true period dividing rs−1, so the linear/quadratic system and the small hk parameter bank do not follow. No unpaired ordinary or native singleton elimination is asserted.

## 5. Recover one small-prime dimension and improve the endpoint

The preceding estimates can be improved to L=log X/(log_2 X)^(3+ε) for every fixed ε>0. Keep exactly the same two-polynomial sieve roots at l>z_0, but additionally sieve the linear polynomial hD+1 at every prime l≤z_0 not dividing h. These are legitimate exclusions because the actual prime p≥X/L exceeds z_0. Their product is at most
    C (h/φ(h))/log z_0.
Indeed Mertens gives the complete prime product, and restoring all primes dividing h multiplies by at most h/φ(h). Thus for nonexceptional pairs the full product is bounded by C (h/φ(h)) (log Q_0)²/(log X)². Bounded dimension remains at most 3 with the same uniform CRT error used above. The total weight is
    Σ_{hk≤4L²} (h/φ(h))/sqrt(hk) ≪ L Σ_{h≤4L²} 1/φ(h) ≪ L log(2L).
For the last estimate use h/φ(h)=Σ_{d|h} μ²(d)/φ(d), interchange the finite sums, bound the remaining harmonic sum by O(log(2L)), and use convergence of Σ μ²(d)/(d φ(d)). Hence the total nonexceptional main term is O(X L log(2L) (log Q_0)²/(log X)²)=o(X/log X) for the improved choice of L. For the exceptional family sieve the linear polynomial alone over all primes l≤z, yielding product at most C(h/φ(h))/log X. Using the crude bound h/φ(h)≤Σ_{d|h}1/φ(d)≪log(2L) and the exceptional capacity smaller than every inverse fixed power of log L again gives o(X/log X). All uniform sieve remainders are unchanged. This improves only the rank-loss endpoint for shared two-edge contacts, not singleton rarity.

## 6. Effective L-value bound improves the endpoint to exponent 2+ε

A further improvement follows using the entire nonexceptional Euler product. We prove the effective bound L(1,χ)≫1/log(2Q_0) uniformly for real primitive nonprincipal χ of conductor q≤Q_0 other than the Page exception. Use the classical zero-free region (shrink the absolute Page constant as needed), and the exact real-part logarithmic derivative identity for the primitive completed Dirichlet function, as in Davenport, Multiplicative Number Theory, Chapter 12, equations (17)–(18); see also H. Kadiri, Explicit Zero-Free Regions for Dirichlet L-Functions, https://www.cs.uleth.ca/~kadiri/articles/explicit_zerofree_regions_for_dirichlet_l_functions.pdf. For real s≥1 the identity reads
    F_χ(s)=Σ_ρ (s−β)/[(s−β)²+γ²] = L'(s,χ)/L(s,χ)+(log q)/2+O(1),
where ρ=β+iγ runs over the nontrivial zeros with multiplicity. The O(1) is uniform over 1≤s≤2, from the two possible gamma factors. Put s_0=1+1/log(2Q_0). The absolutely convergent Euler derivative at s_0 is at most −ζ'(s_0)/ζ(s_0) in absolute value, hence F_χ(s_0)≪log(2Q_0). Each summand is nonnegative. For |γ|≤1 the classical zero-free region and absence of the Page exceptional zero imply 1−β≥b'/log(2Q_0) for a fixed b'>0, so s−β≤s_0−β≤(1+1/b')(s−β) whenever 1≤s≤s_0. Therefore the summand at s is at most a fixed constant times that at s_0. For |γ|>1 the same comparison follows directly from 0≤s−β≤s_0−β≤2 and γ²>1. Summation and the same identity at s show |L'/L(s,χ)|≪log(2Q_0) throughout this interval. Integration across its width gives a bounded logarithmic ratio L(1,χ)/L(s_0,χ); both values are positive by continuity from the Euler product and nonvanishing. Finally the real Euler factors are bounded below by those with χ(l)=−1 at each prime, so
    L(s_0,χ)≥ζ(2s_0)/ζ(s_0)≫1/log(2Q_0),
proving the effective claimed bound at 1.

For a nonzero nonsquare discriminant sieve all roots at every prime l≤z=X^η with l not dividing 6hkΔ. This excludes the respective bad primes; their removal is allowed. At every remaining prime the root count is 2+χ(l), and for l≥5 the sieve factor is bounded by
    (1−2/l−χ(l)/l) ≤ (1−1/l)² (1−χ(l)/l) exp(C/l²).
For primitive nonexceptional χ, the partial Euler product Π_{l≤z}(1−χ(l)/l)=(1+o(1))/L(1,χ) uniformly: the PNT bound established in §1 applies for every t≥z because z≥z_0, and partial summation bounds the omitted character prime reciprocal tail by o(1), uniformly; higher prime powers are absolutely summable with tail O(1/z). This also justifies passage from Euler products at σ>1 to 1. Restoring the excluded finite Euler factors costs at most Π_{l|6hkΔ}(1−1/l)^−3 ≪ (loglog(3·6hk|Δ|))³ (with a harmless fixed positive lower bound on the log-log). As hk≤4L² and |Δ|≪L⁴, that factor is O((log_3 X)^3) for L at the endpoint below. Hence the generic sieve product is
    ≪ log(2Q_0) (log_3 X)³/(log X)².
For zero discriminant use two distinct roots away from the bad primes dividing 6hk, and for nonzero square discriminant use three, giving equally strong or better estimates without any nonprincipal L-value input. All root counts are at most 3, and the bounded-dimension upper sieve and its remainders remain as in §2. The weighted parameter sum is O(L log(2L)) as before. With the improved endpoint
    L=log X/(log_2 X)^(2+ε), every fixed ε>0,
we get total nonexceptional main terms O(X L log(2L) log(2Q_0) (log_3 X)^3/(log X)^2)=o(X/log X). The Page-exceptional family remains negligible by the original §3 arithmetic capacity and the single linear sieve of §5. This proves the improved theorem for the same shared reciprocal contacts. No singleton restriction is claimed.
