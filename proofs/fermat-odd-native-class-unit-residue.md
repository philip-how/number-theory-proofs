# Odd-rank actual square owner: exact defect-unit torus constraint

28 December 2026. AI-assisted research. Pointwise residue exclusion of proper-class-defect profiles, not generic native-owner exclusion. For n odd with v3(2^n+1) odd (in particular prime n=r≥5), write 2^n+1=D y², D squarefree >1, y positive, let K=Q√D, s=y√D. Then D≡1 mod8 and 3|D, so 2 splits and no norm-minus-one unit exists (norm modulo ramified3 is square). Fundamental positive unit ε has norm+1. Let β=(1+s)/2. Its norm is −2^(n−2), trace1 odd, so (β)=Q^N for one dyadic prime Q, N=n−2 odd. Let d=order[Q], m=N/d, and γ integral generator of Q^d, with Nγ=−2^d because d odd and norm +2^d would be −1 mod3. Thus
 β=±γ^m ε^j
for some integer j.

**Primitive unit exponent.** gcd(m,j)=1. Otherwise an odd prime ℓ dividing both gives β=δ^ℓ, absorbing sign into δ, with δ=±γ^(m/ℓ) ε^(j/ℓ) integral norm−2^(N/ℓ). If t=Tr δ, Lucas trace formula gives Tr δ^ℓ=t P(t²) with nonnegative integer coefficients and constant term ℓ·(2^(N/ℓ))^((ℓ−1)/2)>1 (ℓ odd, negative norm). For t=0 trace0, t negative trace negative, t positive trace≥2. Impossible Trβ=1.

**Actual erased prime constraint.** Let p>3 be an actual even-depth owner with p|y and p∤D (in particular singleton exact p²). In A_p=(O_K/p)^×, norm-one torus G_p (order p−χ_D(p)), β/β'=1 since s≡0 modulo p. Hence
 (γ/γ')^m ε^(2j)=1 in G_p.
Here γ,γ' units at p. Because m odd, gcd(m,2j)=1, the image of ε in G_p/G_p^m must be identity. Therefore ε is an m-th power in the norm-one torus. In particular an actual owner p cannot have a nontrivial class-order defect prime ℓ|m for which ℓ divides p−χ_D(p) and ε is not an ℓth power in G_p. If for every prime ℓ|N with ℓ possibly dividing m, ℓ|p−χ_D(p) and ε is non-ℓ-power, actual p forces d=N. This is an exclusion of the proper-defect/torus-nonpower profile, not arbitrary p. If ε primitive in G_p, even more simply gcd(m,p−χ_D(p))=1. For example if rad(N)|p−χ_D(p) and ε primitive, d=N.

At exact depth two p²|2^n+1, p∥y, the same algebra modulo p² gives
 β/β'=(1+s)/(1−s)≡1+2s modp²,
a nontrivial wild order-p element because s/p is a unit. Thus at least one of γ/γ' or ε has order divisible p modulo p². General p^a∥y, use modulus p^(a+1) with same exact order p. This conclusion needs only p|y,p∤D. For n prime native p, ord_p2=2n, m|n−2 coprime 2n, so scalar β residue 1/2 is itself an mth power; the torus ε constraint is not an independent bare scalar congruence but follows from actual global factorization and primitive j.

## Linked CM compositum refinement (structural)

Set 2^n−1=D_- y_-², t=y_-√(−D_-), K_-=Q(t), K_0=Q(st), E=Q(s,t), all three quadratic subfields split at 2 (D_- and D D_- ≡7 mod8). D,D_- coprime. For n≥5 the established exact minus-kernel dyadic class orders (used in published linked CM S-unit theorem) are N=n−2 in K_-, 2e=2n−2 in K_0, e=n−1. The imaginary units ±1. Define β_-=(1+t)/2, β_0=(1+st)/2 and η=(s+t)/2 with η²=β_0. Thus β_- norms 2^N, η has dyadic valuation e on diagonal pair, 0 otherwise. Real γ norm−2^d as above.

Claim full S-unit basis in E:
 O_{E,S}^×=⟨−1, ε, 2, γ, β_-, η⟩.
First E units exactly ±ε^j: by CM Kronecker, u/bar u is root unity ±1 (no Q(i), Q√−3 or Qζ5 subfield by the discriminant squareclasses). If ratio −1 then u²=−ε^a in K (positive ε^a from −u², as complex conjugate), with u outside K, hence ε^a/D_- square in K. Any prime q|D_- has odd valuation there (q unramified in K by coprimality), impossible since ε unit. Ratio +1 forces u∈K. Same argument handles possible signs.

For arbitrary S-unit w product of three subfield norms equals w² N_{E/Q}(w), rational power of2. Since established subfield dyadic orders, w² lies in span −1,ε,2,γ,β_-,β_0. Remove even powers and β0=η². To be square in E, candidate τ ε^j 2^a γ^u β_-^v with exponents 0 or1 and τ±1 must have norm to K_- square; squareclass of norm is (−2^d)^u (Nε=1, others squares), so u=0 because −2 not square in odd imaginary K_-. Norm to K then 2^(Nv) modulo squares, N odd and √2 not in K, so v=0. Remaining τ ε^j 2^a can be square only if a=0 since 2 unramified at all dyadic primes of E, valuation a odd for a=1. Then τ ε^j square in E either square in K or (τ ε^j)/(−D_-) square in K; latter impossible by odd valuations at q|D_-. In K itself τ ε^j square iff τ=+1,j=0 (ε totally positive fundamental). Thus basis exact.

Modulo rational2 vector, valuation lattice rows using the subfield valuation vectors gives columns (d,d,0),(N,0,N),(0,−e,−e) in Z³. Here d|N, gcd(N,e)=1. Determinant 2dNe, gcd entries1, gcd 2×2 minors d. Thus four-prime dyadic class subgroup is C_d × C_(2Ne), individual order 2Ne (solve dA=eC, NB=eC, T=dA+NB; C multiple N). It is coprime to actual native p>2n. This individual order is exact **independently of unknown real class defect**. It differs from prior linked CM theorem which only treated even n and used exact norm-negative ε. No generic owner exclusion from cardinality. 

Exact minus-kernel order citation checked: [the exact Mersenne-kernel dyadic ideal-order theorem](mersenne-kernel-dyadic-ideal-order-alternative.md) proves n−2 for all n≥3 except n=6, with classical Louboutin, Ishii, Cohn antecedents. Applies to odd n≥5 and 2n≥10. This establishes both imaginary order inputs as stated.

## Addendum: all odd n≥5, including the norm-negative real-unit case

The condition v3(2^n+1) odd may be dropped by using the norm-one unit ratio. For every odd n≥5, D>1 odd D≡1 mod8, β=(1+s)/2 trace1 norm−2^N, and d|N odd. Let ε denote fundamental positive unit, norm σ=±1. Choose γ generator of Q^d, norm±2^d. Relation β=±γ^m ε^j still has gcd(m,j)=1: if common odd ℓ, β=δ^ℓ integral, Nδ=−2^(N/ℓ) from Nβ and ℓ odd regardless of Nγ,σε; trace contradiction unchanged. At actual erased p, (γ/γ')^m(ε/ε')^j=1 in norm-one torus, so ε/ε' is mth power there. Equivalently ε² is mth power there, because ε/ε'=σ ε² and −1 an mth power for odd m. When σ=+1, ε itself norm-one and mth power by coprimality of 2,m, recovering prior result. If σ=−1, use ε² (or ratio) instead of ε in the stated exclusion tests. Wild conclusion likewise applies to ratio. 

The linked CM lattice proof remains exact. In CM unit proof, if u/bar u=−1, then −u² is totally positive in K, hence ε^j for some j (necessarily even if σ=−1), and ε^j/D_- square in K contradicted by valuation at q|D_-. In square candidate norm to K−, squareclass is (Nε)^j(Nγ)^u; since d odd and neither ±2 square there, u=0. If σ=−1 this also forces j=0 immediately. All other norm and square tests unchanged. Thus exact subgroup C_d×C_(2Ne) and individual order 2Ne valid all odd n≥5. No new source assumptions.

## Exact ring-order dyadic class growth (actual odd native p)

Let p>2n be actual unramified erased prime p^a∥y; C_t=(O_K/p^t)^×/(Z/p^t)^×≅ norm-one torus via u→u/u′, cyclic order p^(t−1)(p−χ_D). R_t=Z+p^t O_K. Let E_t, G_t denote images of ε,γ, and β image B_t. The class order d_t of dyadic Q in Pic(R_t) is exactly d·ord(G_t mod⟨E_t⟩), because Q^d=(γ) in maximal order and conductor kernel quotient by global units; no inversion of 2 here. In tame quotient C_1, β scalar gives G^m E^j=1. Choose A,B integers −Aj+Bm=1, z=G^A E^B; then z^m=E,z^(−j)=G. Thus w=ord z (equivalently order of subgroup generated G,E) and tame multiplier gcd(w,m). Let c=v_p(log(ε/ε′))≥1, where tame log is extended by killing roots of unity. Finite c: if log=0, the algebraic unit ε/ε′ is local torsion, hence global torsion by injectivity, impossible ε>1. β/β′ has log valuation a. Since p∤m, relation m log(G)+j log(E)=log B shows the minimum of G,E log valuations is min(a,c), irrespective j. Therefore wild order of combined G_t,E_t is p^max(0,t−min(a,c)) and wild order of E_t alone p^max(0,t−c), while their tame orders stay fixed. Exact formula
 d_t = d gcd(w,m) · p^[max(0,t−min(a,c))−max(0,t−c)].
In particular d_t constant through level a. If c≤a it is constant at all depths; if c>a it grows by p per conductor level after a up to c, then plateaus with p^(c−a) factor. This is an actual comparison of odd native dyadic class order at arbitrary conductor depths, not a generic owner contradiction. It applies either norm sign of ε and is distinct from the relative localized conductor comparison.
