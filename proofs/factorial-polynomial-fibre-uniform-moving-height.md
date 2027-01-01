# Uniform polylogarithmic factorial-polynomial fibres for polynomial-height coefficient menus

1 January 2027. Uniformization of the classical weighted-root-label proof already in the repository **source/factorial-polylog-bound.tex** (fixed polynomial version). This version allows varying polynomial coefficients, including repeated roots, with explicit uniform height cost. It is useful for actual opposite-owner carry equations; no abc, GRH or prime-value assumption.

## Theorem

Fix degree bound d≥2 and β<1/2. For each X large, let H0≥2 with U=1+log H0≤X^β (if β≤0, take U bounded as the obvious fixed-height case). Let P∈Z[Z] be ANY degree d polynomial with coefficient absolute values ≤H0 and let D0≠0 integer with |D0|≤H0. They may vary with X but are fixed across the fibre being counted. Then uniformly
    # { n∈[X,2X] : P(x)=D0 n! for some x∈Z } <<_d U² (log X)².      (1)
Constants are uniform whenever U²/X→0, in particular the stated power cap. For coefficient/multiplier height H0≤X^C, this is O_{d,C}((log X)^4). No squarefree-polynomial hypothesis; repeated roots covered. If polynomial degrees range over a fixed finite menu ≥2, take constants maximum.

## 1. Uniform local root-label errors at every prime

Factor over Qbar
    P(Z)=a∏_α (Z−α)^{m_α},   Σ m_α=d,
where α distinct roots. Let S(Z) be its primitive integral squarefree part, positive leading coefficient b, degree r=#distinct roots. It is the product of distinct primitive irreducible factors of P over Q and divides the primitive P. Standard elementary Mahler measure coefficient bound gives height S≤C_d H0 (Mahler measure of each primitive integral factor≥1 and coefficient norm≤2^d times its measure). If r≥2 its nonzero discriminant satisfies log|disc S|=O_d(U).

At any rational prime ℓ work in an algebraic closure of Q_ℓ with v_ℓ(ℓ)=1, embedding roots there. Each root α has valuation ≥−v_ℓ(b): if lower, the term b α^r would have strictly smaller valuation than every lower-degree term in the integral polynomial S(α), impossible. Hence each difference α−α' also has valuation ≥−v_ℓ(b). The discriminant formula
    v_ℓ(disc S)= (2r−2)v_ℓ(b)+2Σ_(α<α') v_ℓ(α−α')
therefore implies
    Δ_ℓ=max(0,max_(α≠α') v_ℓ(α−α'))
       ≤ v_ℓ(disc S)+O_d(v_ℓ(b)).
Indeed to bound one largest positive separation, move all other terms to the opposite side, using their lower bounds −v_ℓ(b), and discard the nonnegative leading-coefficient term. Thus choose nonnegative integer C_ℓ=v_ℓ(|a|)+d(v_ℓ(disc S)+d² v_ℓ(b)) as a uniform upper budget for v_ℓ(a)+dΔ_ℓ. It vanishes outside the primes dividing a b disc S, and
    Σ_ℓ C_ℓ logℓ = O_d(U).                                     (2)

If v_ℓ(P(x))≥e>C_ℓ for integer x, select a root α maximizing v_ℓ(x−α). For every other root α', v_ℓ(x−α')≤v_ℓ(α−α'): if maximum exceeds the latter, equality by ultrametric; otherwise use maximality. Hence factor-product valuation gives
    v_ℓ(x−α) ≥ (e−C_ℓ)/m_α.
This is strictly positive. For any two integer solutions assigned the same root α at ℓ, their rational integer difference has valuation at least the min of these bounds. This is the original local-label lemma with quantified cost (2), valid at bad leading/discriminant primes too.

Case r=1: rational root (all conjugates same); P is a rational scalar times the dth power of a primitive integer linear polynomial. In the interval (n/2,n] choose some prime ℓ avoiding the rational constants and D0: the log mass of their numerator/denominator prime supports is O_d(U) (as above factor bound and leading coefficient), whereas PNT supplies ≫X mass, and U=o(X). At such a prime the evaluation valuation is a multiple of d but v_ℓ(D0 n!)=1, impossible. Thus for all large X no hits in the r=1 case, uniformly. From now on r≥2, so every m_α≤d−1.

## 2. Uniform Gram gain on a small good prime and short blocks

Choose a good rational prime ℓ0≤C_d U avoiding a b disc S. This follows from ordinary Chebyshev/PNT: log|a b disc S|=O_d(U), whereas product of all primes ≤C_d U has larger logarithm for sufficiently large fixed C_d (and enlarge C_d to cover bounded U). Its C_ℓ0=0.

Partition physical rows into intervals [M,M+H] of length at most H=floor(c_d X/(U log X)), with c_d sufficiently small fixed. At any integer solution x_i associated to row n_i in one such block,
    log max(1,|x_i|) ≤ (1/d)log((M+H)!)+O_d(U).
Indeed either |x_i|≤2d H0 (already inexpensive), or the leading term dominates the sum of lower terms by at least |a| |x_i|^d/2 and P(x_i)=D0 n_i!. For distinct rows the integers x_i are distinct because D0 n_i! values are distinct. Thus every pair satisfies log|x_i−x_j|≤L0=(1/d)log((M+H)!)+O_d(U), with one common upper bound L0>0.

At each prime let e_ℓ=v_ℓ(M!), w_ℓ=(e_ℓ−C_ℓ)_+ logℓ, and W=Σw_ℓ. All selected polynomial evaluations are multiples of M!; apply local labels above when w_ℓ>0. From (2),
    log M!−O_d(U) ≤ W≤log M!.
At the good ℓ0 specifically, w_ℓ0=v_ℓ0(M!) log ℓ0≥c'_d X/U because ℓ0≤C_d U=o(X).

From all K block solutions retain the largest root-labelled subclass at ℓ0, losing at most factor d, so cardinal k≥K/d. For each pair define
    U_ij=Σ_(ℓ:wℓ>0, same label α) w_ℓ/m_α.
Off-diagonal U_ij≤L0 by divisibility of the actual nonzero integer difference; U_ii≤W. If k_(ℓ,α) denote label counts, Cauchy gives at every ℓ
    Σ_α k_(ℓ,α)^2/m_α ≥ k²/d,
and at ℓ0 it improves to k²/(d−1) at least. Thus
    k W+k(k−1)L0 ≥ k²(W/d+w_ℓ0/[d(d−1)]).
Now
    W/d+w_ℓ0/[d(d−1)]−L0
      ≥ c''_d X/U − O_d(U) − (H/d)log(2X)
      ≥ c'''_d X/U
for all sufficiently large X, since U²=o(X) and c_d was chosen small enough. Consequently k ≤ W/(c''' X/U)=O_d(U log X), and K≤dk. There are O_d(U log X) blocks since H→∞, proving (1). The error O_d(U) prevents claiming arbitrary β<1; the safe power-height extension is β<1/2.

This reproduces the earlier fixed-coefficient Gram argument but quantifies all bad-place costs, chooses a moving good prime, and is uniform over the enormous family of polynomial-height coefficients. It never uses moving-root Roth, Chebotarev with a growing field, or nonvanishing of derivatives of an inverse polynomial. A fixed integer multiplier D0 with height included in H0 is allowed; arbitrary varying multiplier per row is not asserted.

## Immediate union application

Let a family of at most O(X^η (log X)^A) fixed-degree integral polynomials/multipliers at scale X have heights ≤X^C, where η<1 fixed. Then the number of physical rows satisfying any one of their factorial evaluation equations is O(X^η(log X)^(A+4))=o(X), uniformly, simply by summing (1). The family may be defined by genuine owner arithmetic at each dyad; no independence among equations, stationarity, or prime distribution assumed. This yields density-zero actual high-owner opposite carry exceptions even when pointwise exclusion via uniform Chebotarev is not available; the specific catalogues are in the companion notes.


## Sharp refinement: use the bad prime 2 itself

This strengthening of the theorem above uses the **existing local label lemma at the bad prime 2 itself**, not a moving least good prime. Retain the exact earlier notation: fixed degree d≥2, P∈Z[T] of degree d, fixed integer D₀≠0 for each fibre; coefficients and |D₀|≤H₀, U=1+log H₀. Its root label estimate, valid in an algebraic closure of Q_l at every prime l with positive weight, assigns each integer x with P(x)=D₀ n! to a root of multiplicity m≤d, and v_l(x−α)≥(v_l(M!)−C_l)_+/m for n≥M, with Σ C_l log l=O_d(U). This follows from the local denominator and separation bounds on the primitive squarefree part in Section 1, not a good-prime restriction.

Assume U=o(X); in fact U≤δ_d X for sufficiently small fixed positive δ_d works. If P has only one distinct root of multiplicity d, the impossibility for large X follows as before: the good primes in (n/2,n] have logmass ≫X by PNT, whereas bad primes (leading coefficient and D₀) have logmass O_d(U); choose δ_d small. At such a good prime v_l(P(x)) must be divisible by d but v_l(D₀n!)=1.

Otherwise every root multiplicity ≤d−1. On a block M≤n≤M+H within [X,2X], set weights w_l=(v_l(M!)−C_l)_+ log l, W=Σw_l=log(M!)+O_d(U). At l=2, w₂≥v₂(M!)log2−O_d(U)≫X uniformly. Retain the largest 2-root label class (at most d labels); for its k distinct integer solutions x_i the pairwise normalized nonarchimedean overlap weighted by w_l is bounded below by the same Gram argument as before, namely the sum over all ordered i,j is ≥k²(W/d+w₂/[d(d−1)]). This follows from ∑ m_j=d at every l and weighted Cauchy, while at2 every retained label is common of multiplicity ≤d−1. Diagonal terms at most W, off-diagonal terms at most log|x_i−x_j|≤log((M+H)!)/d+O_d(U) by the local valuation bound and arch root magnitude bound. Distinct n give distinct x by factorial monotonicity, and we may choose one x per n.

Choose H=floor(c_d X/log X), with c_d>0 small fixed, and δ_d (if using linear U) sufficiently small depending on d to ensure 
log((M+H)!)/d+O_d(U) ≤ W/d+(1/2)w₂/[d(d−1)].
Indeed factorial log increment ≤H log(2X+O(H))=O(c_d X), and w₂≫X. Hence upper vs lower Gram estimates give k≤O_d(W/w₂)=O_d(log X). Restore at most factor d for retained class, and cover dyad by O_d(log X) blocks. Therefore the entire fibre contains O_d(log²X) distinct factorial indices, uniformly over all integral polynomial coefficients and D₀ with U≤δ_d X.

This strengthens earlier O(U²log²X) to O(log²X) and extends permissible height from log H₀=o(√X) to log H₀=o(X), indeed a sufficiently small linear constant times X. All prior polynomial-height carry catalogues improve by log²: ordinary h=1 O(X^εlog³X), h≥2 O(X^εlog²X), moving odd residues likewise. No direct isolated owner absence.