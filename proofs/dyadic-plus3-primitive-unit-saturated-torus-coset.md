# Primitive real-companion units and saturated local torus restrictions for (2^n+3)

An unconditional necessary condition on actual square factors. It does not exclude an isolated square owner or resolve Erdős #1102. AI-assisted proof note; no priority claim.

## Setup
For actual A=2^n+3=T z², n≥3, T positive squarefree and z odd, T≡3 mod8, 3∤T, hence T>1 and D=3T positive squarefree, D≡1 mod8. Put J=Q√D and α=(3+z√D)/2∈O_J. Then norm α=(9−3A)/4=−3·2^(n−2), trace3. At 3, unique ramified prime has α and conjugate valuation1 (z unit, radical valuation1, rational3 valuation2, denominator2 unit). At 2, two split primes; trace odd ensures valuations of integral α not both positive at either place with its conjugate, so all n−2 concentrated one orientation, and conjugation swaps. Elsewhere both units. Thus η=α/barα norm1 has fractional ideal P2+^(n−2) P2−^(−(n−2)), negative in either real embedding, trace
η+η^−1= (trace α)^2/Nα−2=−2−3/2^(n−2).

## 1. Primitivity modulo torsion
Suppose odd prime ℓ and η=θ^ℓ (any sign twist absorbed). Norm θ=1, θ<0 real, t=θ+θ^−1∈Q with t<−2. Dyadic θ valuations ±a force ℓ|(n−2), a=(n−2)/ℓ≥1; t and t+2 have v_2=−a, no denominator away2. For ℓ odd let r=(ℓ−1)/2. Monic trace polynomial Tℓ with Tℓ(v+v^-1)=v^ℓ+v^-ℓ satisfies
Tℓ(t)+2=(t+2)Sℓ(t)^2=−3/2^(n−2),
Sℓ monic integral, roots 2cos((2j−1)π/ℓ), 1≤j≤r (all strictly between −2,2). At all odd primes t+2,Sℓ(t) integral; exact product valuation1 at3 forces t+2 valuation1 and S valuation0 there; others valuation0. Dyadic S exact valuation−ar follows monic. Thus t+2=−3/2^a (negative sign), Sℓ(t)=±2^(−ar). But
|2^(ar)Sℓ(t)|=∏_{j=1}^r (3+2^a(2+2cos((2j−1)π/ℓ)))>3^r,
contradiction.
Square η impossible since negative. Twisted square η=−θ² would have norm θ=±1. If +1, rational trace θ+θ^-1 has square 2−(η+η^-1)=4+3/2^(n−2)=A/2^(n−2), nonsquare because odd n gives odd 2-adic valuation, even n gives squarefree T>1. If norm−1, rational trace θ−θ^-1 has square −2−(η+η^-1)=3/2^(n−2), nonsquare. Hence η primitive in J^*/{±1}. Since valuations only2, primitive also in free norm-one S-unit group.

## 2. Saturated local torus condition
Put a=n−2 and t=ord_Cl(J)[P]. The ramified prime P3 has class order≤2 and principal ideal (γ)=P^a P3; hence t|2a. Let s=t/gcd(t,2), so s|a. Exact minimal positive anti-invariant dyadic valuation of a norm-one S-unit is s: a principal fractional ideal P^v ar P^−v exists iff [P]^(2v)=1, i.e. s|v; any generator ξ has rational norm ±1 since ideal norm1. It is a unit at ramified3, where local residue norm is a square in F_3, impossible for −1. Hence norm +1. Choose positive generator ξ (replace sign if needed) of minimal valuation s. Ordinary positive fundamental unit ε has norm +1 for same local ram3 reason. Every norm-one dyadic S-unit is ±ξ^k ε^j (subtract valuation and then unit). For actual η,
  η=−ξ^k ε^j, k=a/s>0, j∈Z, gcd(k,j)=1
by primitive modulo ±1. This is a saturated basis: no arbitrary unsaturated choice of S-unit exponent.

Now actual p>3 with p|z, p∤T (in particular singleton z=p), e=v_p(z)≥1. Let χ=(D/p)=±1. The local étale algebra O_J/(p^e) is split product Z/p^e×Z/p^e if χ=1, or the unramified quadratic ring otherwise. Its norm-one unit subgroup G_e is cyclic order L=p^(e−1)(p−χ). Split case by inverse coordinate; inert case tame kernel of finite norm is cyclic order p+1, and the principal norm-one subgroup corresponds by p-adic log (odd p) to anti-invariant p-adic additive lattice of rank1 modulo p^e, cyclic order p^(e−1). Norm on units equals bar multiplication. ξ,ε units at p, norm1. Since γ and barγ both rational 3/2 modp^e, η≡1 there. Thus ξ^k ε^j=−1 in G_e. In quotient G_e/G_e^k (exponent dividing k), ε^j equals class −1. If k odd, −1 class trivial because order≤2, so ε and −ε classes trivial by gcd(j,k)=1. If k even, j odd, so inverse Bezout exponent modulo k is odd, giving [ε]=[−1]. In both cases exact coset restriction
    −ε ∈ G_e^k,
equivalently ord_(G_e)(−ε) | L/gcd(k,L).
This subsumes all odd prime-power dichotomies and includes sign at 2. In particular for any prime ℓ, writing r=v_ℓ(a), j_ℓ=v_ℓ(s), b_ℓ=v_ℓ(L), one has
    v_ℓ(ord_(G_e)(−ε)) ≤ max(0,b_ℓ−r+j_ℓ).
If −ε has full ℓ-primary order b_ℓ>0, then j_ℓ=r, i.e. s carries full ℓ-power of a. For p>n, p∤k so restriction depends only tame order p−χ. At modulus p^(e+1), η=(3+z√D)/(3−z√D)≡1+(2z/3)√D, with exact order p since z/p^e unit. Thus at least one of ξ,ε has order divisible by p modulo p^(e+1) (otherwise their product cannot have p-order). This is exact but no uniform rarity.

## 3. Odd prime-power virtual unit recovers earlier cubic pattern
For ℓ odd dividing a, write r=v_ℓ(a), M=ℓ^r, b=a/M, j_ℓ=v_ℓ(t)=v_ℓ(s). Set U=3^((M−1)/2)γ, I=P3 P^b. Then (U)=I^M, [I] order exactly ℓ^j_ℓ because I^M principal, P3 class killed by2, b ℓ-unit. If j_ℓ<r, choose β generating I^(ℓ^j_ℓ), hence U=±ε^u β^(ℓ^(r−j_ℓ)), and ratio η=ε^(2u)(β/barβ)^(ℓ^(r−j_ℓ)) forces ℓ∤u by primitive. At actual p, η≡1 modp^e gives ε in ℓ^(r−j_ℓ)-th power subgroup, agreeing with saturated coset. This generalizes earlier cubic conductor owner dichotomy in [earlier cubic conductor note](dyadic-plus3-cubic-conductor-owner-transfer.md) §3 (n≡2 mod3), but does not reproduce its extra explicit local-3 unit residue information. That prior cubic construction independently proves noncube of U at3; here all odd primes via primitivity.

## 4. Even k sign refinement, no independent square test
If k even, j odd. At a ramified q|T in J, γ/barγ≡1 (both ≡3/2 unit), while at ramified3 ratio ≡−1 (radical terms dominate). Norm-one ξ and ε both reduce ±1 at these odd ramified primes. Hence η=−ξ^k ε^j gives ε≡−1 at q|T and ε≡+1 at3. Let U=Tr ε integer, ε=(U+V√D)/2 with U,V same parity. (U−2)(U+2)=D V². For each odd q|D exactly one factor divisible q with odd valuation; all other odd exponents even. Sign pattern puts T in U+2, 3 in U−2. Dyadic exponent even in each U±2: if U odd both odd; if U even write U=2u,V=2v, u²−D v²=1 and D≡1 mod8 forces v divisible4, u odd, then v_2(u−1)+v_2(u+1)=2v_2(v) even, one of them exactly1 so both odd, yielding v_2(U±2) even. Thus U+2=T b²,U−2=3 a'² positive, a'b=V (choose positive signs as ε>1). θ=(3a'+b√D)/2 integral (parities from equations), norm−3, ε=θ²/3. P3 principal also automatic from k even (t|a), but generator negative norm/sign pattern explicit. At actual even-n p, −3 square modp, and −ε=θ/barθ is square in G_1 (ratio is θ²/Normθ in split case; in inert case its square character in norm-one torus is quadratic character of rational norm). Thus the square part of coset is automatic here, not independent exclusion. Higher powers remain possible restrictions.

The moving field's fundamental unit and class order are not independently bounded in the required way. Many primes ℓ may not divide the local torus order, making their restrictions vacuous. These conditions do not settle fixed-shift infinitude.
