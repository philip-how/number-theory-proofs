# Bidirectional quadratic and sextic reciprocity profiles of actual even +3 rows

AI-assisted partial theorem, 29 December 2026. This complements the [exact cubic reciprocity graph](dyadic-plus3-even-row-cubic-reciprocity-graph.md) with a rank-two dyadic correction and a second, reversed owner/cofactor constraint. It gives pointwise necessary arithmetic at actual high-rank square owners irrespective of their height, and a finite Frobenius description of the sector where all four aggregate tests are silent. It does not exclude that sector or a generic singleton and gives no squarefree-infinitude claim.

## 1. Actual factorization and quadratic profile

Let m≥2, N=4^m+3, s=√−3, ω=(-1+s)/2 and E=Q(ω). Let η=2^m+s. Every rational prime p_i dividing N is >3, split in E, and has a unique oriented prime ideal dividing η (gcd of η and barη divides 2s). Write N=∏ p_i^{e_i}. As E has class number one and the global units μ6 map bijectively to the six units mod3, choose unique primary generators π_i≡1 mod3. Then
    η=u₀∏π_i^{e_i},   u₀=−ω if m odd, ω² if m even.
The unit follows by η=2^m+1+2ω mod3.

For units at π_i, define χ_i^(2)(a)∈F₂ by its quadratic residue sign (0 for square, 1 for nonsquare). Put k_i=χ_i^(2)(2), l_i=χ_i^(2)(−1), and define
    Q_ij=χ_i^(2)(barπ_j).
This is defined even on the diagonal because barπ_i and π_i generate distinct primes. Conjugate η and reduce at π_i; s≡−2^m and hence barη≡2^(m+1), while bar u₀^{-1}=u₀. Since ω is a square in every odd residue field containing μ3, we obtain
    Q e=(m+1) k + (m mod2) l         in F₂.                (1)

At an actual even-depth owner e_i≡0 mod2 (in particular h=2 singleton), the diagonal term drops. The left side of (1) at i is the quadratic character of the actual conjugate cofactor C_i=∏_{j≠i}barπ_j^{e_j}. Thus it is nontrivial at every such owner with
- m odd and p_i≡3 mod4, or
- m even and 2 nonsquare modp_i.
The primary normalization is essential for the chosen signs, especially at p_i≡3 mod4.

## 2. Exact dyadic correction

The completion E_2=Q₂(ω) at the inert prime 2 is unramified quadratic, with residue field F₄. For a unit u at 2, let τ(u)∈μ3 lift its residue; put
    λ(u) = ((u/τ(u)−1)/2) mod 2 ∈F₄.
This is a homomorphism from local units to the additive group of F₄, and λ(bar u)=λ(u)^2 by Frobenius conjugation. Write w_i=λ(π_i).

For two local units u,v the quadratic Hilbert sign has the exact expression
    (u,v)_2 = (−1)^{Tr_{F₄/F₂}(λ(u) λ(v))}.               (2)
Here is a self-contained local justification. The Teichmüller units μ3 are squares. For u=1+4a, adjoining its square root is equivalent to solving z²+z=a via sqrt u=1+2z. The residue polynomial is separable, so this extension is split or unramified quadratic. Every local unit is a norm from an unramified extension, hence the Hilbert pairing of 1+4O with units is trivial. The pairing on units thus descends to a symmetric F₂-bilinear pairing on (1+2O)/(1+4O)=F₄. For u=−1 (λ(u)=1), the Hilbert norm projection formula to Q₂ gives
    (−1,v)_{E₂}=(−1,N_{E₂/Q₂}v)_{Q₂}
               =(−1)^{Tr λ(v)},
using N(1+2b)≡1+2Tr b mod4 and the usual rational dyadic sign. Finally (u,u)=(u,−1), so on basis {1,ω mod2} the pairing matrix over F₂ has entries B(1,1)=0, B(1,ω)=B(ω,1)=1, B(ω,ω)=1. This is precisely the trace-product pairing, proving (2).

Global quadratic Hilbert reciprocity for (barπ_j, π_i), i≠j, has nontrivial odd support only at π_i and barπ_j, with local quadratic signs Q_ij and Q_ji respectively (conjugate the second). The archimedean place is complex. Equation (2) therefore gives
    Q_ij+Q_ji=Tr(w_i w_j²).                               (3)
It holds also on the diagonal (both sides zero, since nonzero w_i has w_i³=1 and Tr 1=0). Thus Q+Q^T is an alternating matrix of rank at most two over F₂; it is the pullback of the alternating bilinear form Tr(u v²) on F₄.

For completeness the diagonal Q_ii itself has an elementary trace formula. Put t=Tr π_i, write |t|=2^a t_o with t_o odd positive. Then
    (−1)^Q_ii = (3/t_o) · (t,p_i)_{Q₂},                  (4)
with Jacobi symbol and rational quadratic Hilbert symbol. Indeed barπ_i≡t modπ_i. For global reciprocity on (t,π_i), at primes over an odd rational r|t, write π_i=(t+v s)/2. Here 3∤t by primarity, r∤v (else r²|4p_i), and r≠p_i since barπ_i is a unit at π_i. So π_i is nonzero anti-invariant mod r. If r splits, its two quadratic signs multiply to (-1/r)=(3/r), since conjugate residues differ by sign and (-3/r)=1. If r is inert, π_i^r=−π_i, giving quadratic sign (-1)^((r+1)/2)=(3/r). Raising by v_r(t) and multiplying gives (3/t_o). At 2 the norm projection formula gives (t,π_i)_{E₂}=(t,p_i)_{Q₂}. The remaining sign is at π_i, where it is (t/p_i); this proves (4), including negative t. The diagonal is not needed when e_i even.

## 3. Reversed actual companion constraint

Because m≥2, η≡s=1+2ω mod4 and λ(η)=ω. Also λ(u₀)=0 for even m and 1 for odd m. Applying λ to the exact factorization gives
    W:=∑ e_j w_j = ω if m even, ω² if m odd.             (5)
All sums here are in the local residue field F₄, with integer e_j reduced modulo2. Multiplying (3) by e and using (1) yields the exact reversed profile
    (Q^T e)_i=(m+1) k_i+(m mod2) l_i+Tr(w_i W²).         (6)
At a genuine even-depth owner p_i the diagonal again drops. Thus (6) is the sum of quadratic residue signs of the actual owner generator barπ_i tested at the other oriented factor primes, weighted by their actual depths. It is not merely the cofactor tested at p_i.

For any quadratic sign on a primary generator, l_i=Tr(w_i): since Nπ_i=p_i, dividing by its dyadic Teich unit (norm1) and taking norms mod4 gives p_i≡1+2Tr(w_i) mod4. Therefore the forward and reversed quadratic profiles of an even-depth owner BOTH vanish if and only if
    m odd:  w_i=0;
    m even: k_i=0 and w_i∈{0,ω}.
Indeed for odd m the forward side is Tr(w_i), and the dyadic correction is Tr(w_i ω), forcing w_i=0. For even m it is k_i and the correction Tr(w_i ω²), whose kernel is the indicated line. This yields additional actual companion forcing even when (1) alone vanishes.

## 4. Simultaneously silent quadratic and cubic aggregate sector

Use also the [cubic graph theorem](dyadic-plus3-even-row-cubic-reciprocity-graph.md): for c_i=χ_i^(3)(2), b_i=χ_i^(3)(ω) in F₃, and a=1 odd m or2 even m, its forward and reversed profiles are opposite, with forward source (m+1)c_i+a b_i at every even-depth owner. Actual contact further gives χ_i^(3)(3)=2m c_i. Thus all four forward/reverse quadratic/cubic aggregates are zero only if the oriented prime π_i has the following two cubic characters trivial, and the quadratic source conditions in §3 hold:
    
    m mod6       two cubic radicals tested for cubic residue
      0          3, 2/ω
      1          3/4, 2/ω
      2          3/2, ω
      3          3, 2ω
      4          3/4, 2ω
      5          3/2, ω

In fact these conditions characterize the simultaneous vanishing of the four aggregates at an actual even-depth owner. By the preceding formulas, outside this sector there is an actual other prime factor with nontrivial quadratic or cubic residue sign either in the forward direction (conjugate companion at owner) or reverse direction (conjugate owner at companion), whose actual depth is not divisible by the tested character's order. At a true singleton that depth is necessarily one. The four aggregates can vanish through cancellation even if individual signs do not; no converse statement about individual signs is made.

Each table row defines a fixed cyclic-radical Kummer extension of E of degree 9: the first radicand has valuation 2 at the ramified prime over3, while the second is a unit there, and is primitive modulo cubes by its valuation at2 if 2ω^{±1}, or because ω is not a cube of a unit in E. For rows 0,1,3,4 the conjugate cubic field is distinct and the compositum has degree27, since the conjugate pair 2ω,2/ω have independent classes (the valuation at2 forces their exponents to sum to0 mod3, after which their ratio ω² is a noncube). For rows 2,5 the cubic extension is stable under rational conjugation.

The quadratic conditions also say π_i splits completely in a fixed abelian extension of E of degree 4, as follows. By class number one, the natural ray group modulo (12) identifies with ((O_E/3)×(O_E/4))^×/μ6. Choose the unique generator primary mod3; then it identifies with (O_E/4)^×. The additive character λ is well-defined on these residues, surjective onto F₄ (1+2a gives arbitrary λ(a)), and has kernel of size3. Thus for odd m the condition w_i=0 is splitting in the degree-four quotient field corresponding to λ, stable under conjugation. For even m, the line kernel condition Tr(w_i ω²)=0 gives a quadratic ray quotient, and k_i=0 means splitting in E(√2). These two quadratic extensions are distinct: the former conductor divides (12), with exponent at2 at most2, whereas the latter has conductor exponent3 at the inert prime2 (local base extension is unramified, sqrt2 polynomial Eisenstein and quadratic discriminant of valuation3). Hence degree4 in compositum. The conjugate ray condition uses the other line {0,ω²}, and imposing both ray conditions gives w_i=0, degree4, independently of sqrt2. So in even m the quadratic field and its conjugate have compositum degree8. All these extensions are unramified outside 2,3. The cubic and quadratic degrees are coprime, so their composita have product degrees.

In particular the simultaneous quiet conditions at an oriented owner impose splitting in a fixed degree36 extension of E and, allowing either orientation at a rational candidate p, membership in the corresponding union of split sets of conjugate fields. By Chebotarev, the natural density among ALL rational primes of this candidate set is at most 1/36 (union bound; requiring p split in E adds factor1/2). More precisely the union is conjugation invariant and its exact densities are:
    r=0,4: 1/2·(2/36−1/(27·8)) = 11/432;
    r=1,3: 1/2·(2/36−1/(27·4)) = 5/216;
    r=2:   1/2·(2/36−1/(9·8)) = 1/48;
    r=5:   1/2·(1/36) = 1/72.
These are densities of the unfiltered rational SPLITTING sets admitting some orientation, not of actual p owners, and do not assume Frobenius equidistribution on the actual square-contact prime set. The actual owner set could concentrate in these classes; the claim is a necessary arithmetic constraint, not a density-zero owner estimate.

## 5. Exact actual check

At m=19, n=38, N=274877906947=7²·5609753203, with the cofactor prime (exhaustive trial division through its square root passed). Primary (t,v) coordinates of π=(t+v s)/2 are (−1,3) at 7 and (−117697,−53499) at q, with respective oriented s residues 5 and 5609228915. Their w values are ω and ω². Direct quadratic exponentiation gives Q=[[1,1],[0,1]], e=(2,1), forward Qe=(1,1) and reversed Q^T e=(0,1) in F₂; Q+Q^T=[[0,1],[1,0]] as predicted by dyadic trace. At owner7 the cubic forward source is zero (m+1)c+a b=20·2+2≡0 mod3), while quadratic forward source is nonzero and reverse zero. Thus the quadratic profile adds a direct actual singleton constraint.

At m=23 (n=46, exact singleton 13²·416383101643 from the cubic note), w=(1,ω²), Q=[[1,0],[1,1]], e=(2,1). For owner13 the forward quadratic source zero but reverse source one; cubic source one. Thus the reverse quadratic test genuinely differs from the forward source.

Finally at m=172 (n=344), p=163 is an exact depth-two owner, as direct modular powering gives 4^172≡−3 mod163² but not mod163³. Its oriented primary coordinates are (−25,3), oriented s=117 mod163, w=ω, k=l=1, cubic c=2,b=0. Formula (1),(6) give forward and reverse quadratic source one and cubic source two. This forces the corresponding companion symbols in its actual cofactor; no full cofactor factorization or singleton status is asserted in this third example.

All character and graph conclusions are unconditional and actual-row identities. They do not forbid nontrivial companion symbols, nor an arbitrary owner in the silent sector.

An exact quiet-sector example also exists, so silence itself is not an impossibility. At p=193, m=17277, direct powering gives 4^m=37246 modulo p² (p²−3), but 6779315 modulo p³, not p³−3=7189054. Here q_p(2)=104≠0, so the owner is ordinary. Its primary coordinates (t,v)=(23,−9), s=24 and ω=108 modulo193 give w=0, c=2, b=1. Since m≡3 mod6, all four aggregate sources are quiet. No claim about cofactor squarefreeness is made. This example reinforces that the finite quiet sector is a necessary condition for aggregate silence, not an owner contradiction.
