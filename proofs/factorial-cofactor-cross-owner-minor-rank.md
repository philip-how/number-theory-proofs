# Determinantal refinement of actual fixed-endpoint cross-owner rigidity

AI-assisted partial draft, 24 December 2026. This sharpens the constant prime inventory in the [cross-owner fixed-endpoint theorem](factorial-cofactor-cross-owner-word-rank.md), and in particular bounds the full logarithmic mass of owner powers not chosen in a word basis. It does not exclude an arbitrary actual square owner.

Use the parameters of that theorem: X≤n≤2X, common A=⌊θX⌋ with fixed 0<θ<1, and prime-power moduli P_i=p_i^{h_i}≤(2X)^B with distinct primes p_i>n≥X, where B is fixed. Use either all adjusted descending-weight words at start A, or all canonical actual true cofactor words read downwards from endpoint A. The latter may concern a fixed finite menu of nonzero signed shifts c; the actual divisibility P_i|n_i!+c_i is required. Consider a finite inventory of distinct prime owners whose words of length W lie in one common real subspace, the total word-vector rank being d≤r. For fixed C sufficiently large in terms of B,θ, take W=ceil(C(r+1))≤min(A/2,(1−θ)X/2). Then:

**Weighted rank theorem.** Choose any basis of d words from distinct primes p_1,…,p_d, and choose any nonzero d×d minor Δ of the W×d word matrix of this basis. Every other prime power P_i in the inventory divides Δ; since the primes are distinct,
    ∑_{i outside basis} log P_i ≤ log|Δ| ≤ d log(2X√d).       (1)
If d=0, the inventory is empty for sufficiently large X. The same statement holds for every nonzero minor of that fixed basis, so the product of the outside prime powers divides their gcd.

In particular if all owners are squares or higher depth, P_i≥X², then the total number of distinct primes is at most
    d + [d log(2X√d)/(2 log X)]
      = (3/2 + (log d)/(4 log X) + O(1/log X))d.              (2)
For r≤X^α, fixed 0≤α≤1, this yields at most (3/2+α/4+o(1))r primes, compared with the previous 2r bound. More generally if P_i≥X^ν for a fixed ν>0 then the bound is (1+(1+α/2)/ν+o(1))r. Formula (1) is the stronger weighted assertion. These are still constraints on actual owner families, not an unrestricted exclusion.

## Proof

Each adjusted word w_i has the exact identity
    R_i/P_i=F^+_{w_i}(A)+E_i,   |E_i|≤A^{-W},
and each canonical actual word has
    R_i/P_i=F^-_{w_i}(A)+E_i,   |E_i|≤(A−W)^{-W}+|c_i|/(P_i A!).
Here R_i is a p_i-unit, and F_w is the common linear finite factorial-fraction functional in the chosen convention. These are the exact division formulas of the linked theorem. All word entries have absolute magnitude ≤2X.

Suppose d≥1. Fix the chosen basis and a nonzero minor Δ. The coordinate rows defining it give an injective projection of the d-dimensional real span; since Δ and all coordinates are integers, Cramer's rule on those d rows yields, for every word w_i outside the basis, the exact vector identity
    Δ w_i = ∑_{j=1}^d Δ_{ij} w_j,
where Δ_{ij} is the corresponding integer minor with a column replaced by w_i. The identity holds in all W coordinates by injectivity. Hadamard's inequality gives
    max(|Δ|, max_j |Δ_{ij}|) ≤ (2X√d)^d .
Let D_i=P_i∏_{j=1}^d P_j≤(2X)^{B(d+1)}. Apply the common F functional to the identity and multiply the resulting rational-state relation by D_i. The integer
    D_i(Δ R_i/P_i − ∑_{j=1}^d Δ_{ij} R_j/P_j)
has absolute value ≤(2X)^{B(d+1)}(d+1)(2X√d)^d[(A−W)^{−W}+C_c/A!],
where the second summand is needed only for canonical actual words and C_c is the maximum of the fixed menu |c|. Since d≤r≤X and A−W≥A/2≈X, the logarithm of the terminal-remainder part is at most
    [B(d+1)+(3/2)d−W] log X + O_{B,C,θ}(d+W)+O(log(d+1)).
Choose C>B+4 and W≥C(r+1)≥C(d+1). Then B(d+1)+(3/2)d−W≤−[1−(B+3/2)/C]W, so the negative W log X term absorbs O(d+W) uniformly even when r≫d. Thus the error is o(1). For the factorial correction, log D_i+log((d+1)(2X√d)^d) ≤ [B(d+1)+(3/2)d+o(d+1)]log X. From d+1≤r+1≤A/(2C) and C>B+4 this is <(3/4+o(1)) A log A, while log(A!)≥A log A−A. Hence that error is also o(1). The integer must be zero.

Reduce modulo P_i. All j terms contain P_i because the chosen prime powers are pairwise coprime, and R_iD_i/P_i is a unit. Thus P_i divides Δ. This applies to every outside prime, even if the total number of inventory primes is large, since each argument uses only its single word and the fixed basis. Product divisibility and Hadamard prove (1), and (2) follows by P_i≥X². For d=0, a zero word gives R_i/P_i equal just its terminal error, which is o(1/P_i) by the same bound with D_i=P_i and W≥C; contradict the nonzero unit numerator. Therefore no words occur in rank zero.

The result uses actual canonical word data for the genuine owners and also holds for trial adjusted data. For actual square owners the uniform consecutive-gap row multiplicity bound O(X^{2/3}) from the linked proof gives an O(r X^{2/3}) row inventory as before; only the prime count constant/log-mass refinement is new. In particular this does not prove fixed-shift squarefree infinitude.