# Endpoint signed-multiple rigidity in every fixed dyadic color

AI-assisted, internally audited proof note, 27 December 2026. This handles the non-exceptional and owning-limb cases with a first-summand anchoring improvement. No singleton squarefree exclusion.

## Theorem

Let P≥1 be a power of 2, r≥17 an odd prime, N=Pr, A=2^N+1. Suppose p is an odd prime with p²|A, U=A/p, L=log₂ U>N/2. For every integer u with 0<|u|<p and every signed binary representation
uU=∑_(i=1)^t ε_i 2^{a_i}, ε_i=±1, 0≤a_i≤N,
we have
Z^(t−1) log₂(3t)>L/(16P),
where Z=ceil(5N/(2L))≤5 if P≠2, and Z=5 if P=2. Indeed, for P=2 we prove the (weakly stronger) RHS r/16. In particular all these multiples require t≫_P log N, quantitatively (t−1)log 5≥log N−O_P(log log N). No native-order or uniqueness assumption until the digit-orbit corollary.

## Anchored block setup

Suppose the claimed inequality fails (use r/16 for P=2). Reorder so a_1=min a_i. Since U is odd, 2^(a_1) divides u. Divide the representation by 2^(a_1), relabel u'=u/2^(a_1) as u and the shifted exponents as a_i. The constraints still hold and a_1=0. (The case t=1 is impossible since U>1 is odd.) Apply simultaneous Dirichlet approximation to only t−1 numbers a_i/r, obtaining 1≤m≤Z^(t−1) and integers j_i with |ma_i/r−j_i|≤1/Z, with j_1=0 exact. By L<N and the contrary inequality, m<r, so gcd(m,r)=1. Since 0≤a_i≤N, we have 0≤j_i≤Pm. Write Δ_i=ma_i−rj_i, s0=max(0,−min Δ_i). Put θ=2^(1/m), X=θ^r,
f(T)=∑ ε_i θ^(s0+Δ_i) T^(j_i) in Z[θ][T], F(T)=T^(Pm)+1.
Then deg f≤Pm, 0≤s0+Δ_i≤2r/Z, and f(X)=θ^s0 uU, F(X)=A. The coefficient field Qθ has degree m by Eisenstein.

For a root ζ of F let E=Q(ζ_(2Pm)), δ=[E(θ):E]. As in the earlier algebraic block theorem, Kummer theory gives δ=m or m/2: θ^δ∈E, and since the real radical subfield is abelian/Galois and its real binomial has at most two conjugates, m/δ≤2. Powers below δ are independent over E. With γ=ζ^δ/θ^(rδ), group j_i mod δ. The identity
f(T)=θ^s0∑_(k=0)^(δ−1) θ^(−rk)T^k G_k(T^δ/θ^(rδ)),
G_k(V)=∑_(j_i≡k modδ) ε_i 2^(a_i)V^((j_i−k)/δ),
follows directly from Δ_i. All G_k have integer coefficients. If f(ζ)=0, each G_k(γ)=0 by independence of θ^(−rk) over E, since gcd(r,δ)=1 and γ∈E.

## Non-exceptional P≠2, or δ=m

γ^(Pm/δ)=−2^(−Pr). Its rational minimal degree is exactly Pm/δ except in the Aurifeuillian case P=2, δ=m/2. If δ=m, γ is 2^-r times a primitive 2P-th root, degree P. If δ=m/2, r odd and γ is a rational multiple of ρ/√2 with ρ primitive 4P root. For P=1 this is imaginary quadratic. For P≥4, √2 belongs to Qρ and any automorphism ρ↦ρ^a fixing ρ/√2 would require ρ^(a−1)=±1, so a=1 or1+2P mod4P. The latter fixes √2 (2P≡0 mod8) but negates ρ, impossible. Thus degree2P.

If f vanishes at ζ, all G_k are divisible by the rational minimal binomial. Their degrees are <Pm/δ except k=0 with degree≤Pm/δ, so only G_0 can be nonzero and it is a scalar multiple of V^(Pm/δ)+2^(−Pr). Substitution shows f=cF. The constant c is algebraic integral by leading coefficient, but evaluating at X gives c=θ^s0 u/p, nonintegral at p since 0<|u|<p. Contradiction. Thus Res(F,f) is nonzero and, via integral Bézout evaluated at X, divisible by U. Taking field norm gives lower bound U^m. For each conjugate, all roots of F have modulus1 and |f(ζ)|≤t 2^(2r/(mZ)). The monic root-product resultant formula then yields
L≤Pm log₂ t+2N/Z.
If P≠2, the contrary inequality gives first term≤L/16 and Z bounds second by 4L/5; contradiction. If P=2 and δ=m, contrary inequality m log₂t≤r/16 yields RHS≤r/8+4r/5<r<L, contradiction.

## Exceptional P=2, δ=m/2

Here √2=θ^(m/2) and F factors F_σ(T)=T^m+σ√2 T^(m/2)+1 (σ=±1), evaluating at X to the positive coprime odd limbs M_σ=2^r+σ2^((r+1)/2)+1. Their difference is a power of 2, so h=v_p(A)≥2 is the exact valuation of one M_σ; choose this owning limb. For a root ζ of owning F_σ, γ has rational minimal polynomial Q_σ(V)=V²+σ2^((1−r)/2)V+2^-r, nonreal imaginary quadratic. If f(ζ)=0 then each G_k is divisible by Q_σ. By the grouped polynomial identity, F_σ(T)=2^r Q_σ(T^δ/θ^(rδ)) divides f over Qθ; since F_σ monic integral it divides integrally by monic division. Evaluating at X contradicts exact p-depth h−1 of θ^s0 uA/p, compared to depth h of M_σ. Thus Res(F_σ,f) is nonzero and divisible by integer M_σ/p.

Each conjugate of F_σ is monic degree m with roots on unit circle. The same resultant bound now gives
log₂(M_σ/p) ≤ m log₂t+2r/Z ≤ r/16+2r/5=37r/80.
But p²|M_σ and M_σ>2^(r−1), so left side>(r−1)/2≥37r/80 for r≥17. Contradiction. This proves all colors.

## Native digit-transition and house consequence

Assume additionally ord_p2=2N. As in the published pure owner digit-cycle theorem, for each nonzero denominator-p residue coset the half-period binary word D(X) of length N gives E(X)=(X−1)D(X)−X^N and E(2)=uA/p with −p<u<0. Its signed support t_E is therefore ≫_P log N. Every internal nonzero coefficient corresponds to a neighboring unequal pair of digits, with at most two endpoint exceptions, so there are ≥t_E−2 changes in the half-period. In positive residue notation r_k∈{1,…,p−1}, r_(k+1)=(r_k+p d_k)/2. The incoming digit d_(k−1) determines whether r_k is below or above p/2; a change to d_k places r_(k+1) strictly between p/4 and 3p/4. Those positions are distinct and their centered absolute values≥p/4. The other half-period is the complement, hence ≥2(t_E−2) large residues in the full length-2N orbit.

The first p−1 fractional coefficient residues for each integral separator coset repeat this orbit (p−1)/(2N) times. Parseval therefore bounds every representative's squared house below by (p−1)(t_E−2)/(16N), hence ≫_P p log N/N. Combine with earlier uniform house²≫p/log p and subgroup equidistribution lower bounds. In particular exponential-height actual p (log p≥ηN) adds a logarithmic factor in squared house over p/log p. No bounded-house separator existence follows; actual isolated valuation-two owner remains unresolved.