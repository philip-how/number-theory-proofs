# Divisor entropy of the actual joint order is necessary for a polynomially small cofactor

1 January 2027. AI-assisted proof note. This is a different surviving-branch restriction from high overlap O(S) or many cofactor prime factors: the LCM of the orders of the simple prime factors must be exceptionally divisor-rich in a weighted sense. No hypothesis H; not an exclusion of arbitrary small cofactors.

Fix multiplicatively independent rational signed bases A,T, finite prime supports excluded. For actual positive V|A^n−T satisfying aV≡β mod n, aV≠β, from a fixed finite rational residue menu (clear denominators; a,β fixed nonzero signed integers), suppose V≤n^(1+δ) and either V squarefree or precisely one distinct repeated prime q^h (h≥2), all others simple. Let S be product of the simple prime factors (V if squarefree), D(S)=lcm_{p|S} ord_p A. Fix 0<δ<1/4 and 0<t<1−4δ. Then outside o(X/log X) exceptional integer rows n∈(X,2X], every such V must satisfy

    σ_{−t}(D(S)) := Σ_{e|D(S)} e^(−t) > c_{A,T,a,β,δ,t} log n.             (1)

In particular true on density-one prime rows. The same is true for the full lifted order of V since D(S) divides it. In the +3 singleton application on the mismatch AP, actual full nonprivate M_r is of this form, a=1,β=5; if only squareowner private then S=M_r, if nonprivate omit the repeated factor q^h. This forces genuine high divisor entropy of its joint-order LCM in addition to the previous order-overlap and growing cofactor-factor-count necessities. The assertion does not establish existence of a small M_r or exclude remaining high-entropy cases.

## 1. Exact fixed-order catalogue (no roughness or factor-count restriction)

Only primes p with T∈<A> occur. For exact e=ord_p A, such p divide numerator of A^e−1 and have p≡1 mod e. For any dyad P≤p<2P their count is O_{A,T}(min(e,P/e)), indeed the first term is O(e/log(2P)). For every fixed 1/2<σ<1,

    Σ_{p: ord_p A=e,T∈<A>} p^(−σ) ≪ e^(1−2σ),

by summing dyadic min(e,P/e)P^(−σ), split at P=e²: below split increases geometrically as P^(1−σ)/e, above decreases as eP^(−σ). Finite small e harmless. Consequently for any D≥1,

    Σ_{p: ord_p A|D,T∈<A>} p^(−σ) ≤ C_σ σ_{−(2σ−1)}(D).              (2)

For all squarefree compatible d∼P with exact D(d)=D (compatible means one common n with A^n=T mod d), Rankin and the unconstrained Euler product over the above prime catalogue give

    #d ≤ (2P)^σ ∏_{p in catalogue}(1+p^(−σ))
        ≤ C P^σ exp(C_σ σ_{−(2σ−1)}(D)).                            (3)

Valid with arbitrarily many prime factors: we overcount by allowing incompatible tuples. Set t=2σ−1, H0=c0 log X, “low entropy” means σ_{−t}(D)≤H0. Among low-entropy compatible d∼P summing (3) with weights yields

    Σ 1/D(d) ≪ P^σ X^{C_σ c0} log(2P),
    Σ 1/√D(d) ≪ P^(σ+1/2) X^{C_σ c0}.                              (4)

Here D(d)≤φ(d)≤d<2P; sum all integral D≤2P. The low entropy property is inherited by every divisor d|S since D(d)|D(S).

## 2. Actual-row reduction

Set σ=(1+t)/2, so strict t<1−4δ is exactly δ<(1−σ)/2. On n∈(X,2X], |j|≤J=C X^δ with j=(aV−β)/n nonzero; finite menus and signed j change constants only. Earlier verified actual cofactor screens hold off power-saving errors for δ<1/3: all prime factors q≤X^(1.5δ+ε), and the unique repeated power q^h (if any) ≤X^(6δ/5+ε) uniformly h≥2, all status. Also Erdős–Luca–Pomerance Theorem 11 Σ_{m≤x} gcd(m,φ(m))≤x^{1+o(1)} gives G=gcd(rad V,φ(rad V))≤X^(δ+ε) off o(X/log X) rows: gcd(rad V,φ(rad V))≤gcd(V,φ(V)); count candidate V≤O(X^(1+δ)) by Markov and then each V gives at most τ(aV−β)=X^o(1) possible rows since aV−β≠0.

Let R=S/gcd(S,G), then gcd(R,D(R))=1. To ensure mass, stratify j in finitely many exponent bins X^s≤|j|≤X^(s+ζ) with fixed tiny ζ (allow constants at top). V≫X^(1+s), since aV−β=jn and fixed a,β. Apply repeated-power and ELP screens with upper exponent s+ζ; finite bins preserve density-one exception. Hence S≥X^(1−s/5−O(ζ+ε)) and R≥X^(1−6s/5−O(ζ+ε))≥X^(1−6δ/5−O(ζ+ε)). In first bin |j|≥1. All counting below uses original largest J and δ. As δ<1/4, R product exceeds X^.7 with margins.

Choose α>δ/(1−σ) very close to it. Since δ/(1−σ)<1/2, R product exceeds X^α. Use previously verified fixed-length compatible tuple bounds (proofs/phase-compatible-rough-order-moments-actual-cofactor.md): for k fixed primes, product Z and exact tame lcm D, sums of D^−1 and D^−1/2 are O(Z^{1−a_k+o(1)}) and O(Z^{1/2+c_k+o(1)}), with a_1=2/3,c_1=1/6; a_k=(6k+2)/(11k), c_2=c_3=1/6,c_k=1/5−1/(10k) for k≥4. Sort primes of R decreasingly and for sufficiently large fixed K stop at first k≤K whose prefix exceeds X^α_k, where α_k just above δ/a_k. Any such prefix is excluded by prior fixed-k CRT/hyperbola argument off power-saving exceptions for δ<1/3: lower α_k a_k>δ, upper γ_1≈1.5δ, γ_2≈3δ, γ_k≈11kδ/(6k−4) for k≥3 by decreasing order; all γ_k<1 and δ+γ_k c_k<1/2 with margins. Low D<4X/Z counts O(XJ Z^{−a_k+o}); high D≥4X/Z counts O(X^o[Z+J√X Z^{c_k}]), using gcd(d,D)=1 for d|R.

If no crossing through K, take first prefix d reaching X^α. Since σ>.5, α>2δ>δ/a_k for all fixed k, with margins this prefix length>K. Product in [X^α,X^γ] with γ=(1+1/K)α+ε (last prime log bounded by α log X/K). Choose K large and margins small so γ<1 and

    δ+γσ<1/2,               α(1−σ)>δ.

Possible because δ/(1−σ)<1/2. If full D(S) low entropy, D(d) also. Tame phase is one congruence n≡c_d mod D(d). With gcd(d,D(d))=1 and gcd(j,d)|β, CRT per (j,d) gives O(1+X/(d D(d))) rows up to fixed constant. For D(d)<4X/P, d∼P, sum j and (4) to obtain

    O(XJ P^{σ−1} X^{C_σ c0+o(1)}).

For D(d)≥4X/P, the established asymmetric modular hyperbola (proofs/bilinear-hyperbola-actual-divisor-polynomial-smoothness.md) counts each d's pairs (j,n) by X^{o(1)}(1+J√(X/(dD(d)))). Summing trivial O(P) candidate count and (4) gives

    O(X^{o(1)} [P + J√X P^σ X^{C_σ c0}]).

Choose c0>0 tiny relative to strict margins above. Both bounds power-saving uniformly X^α≤P≤X^γ. Sum O(log X) product dyads, finite j-bins/fixed-prefix strata and previous exceptions to obtain o(X/log X). Replace log X by log n with a harmless constant. This proves (1).

No low full-order cap needed. No H, no earlier overlap theorem or fixed factor-count hypothesis. The fixed-order catalogue (3) is what makes richness of the order LCM essential, rather than only factor count of the cofactor itself.

## 3. Prime factor entropy of the order LCM

From log σ_{−t}(D) ≤ C_t Σ_{ℓ|D prime} ℓ^(−t), (1) gives

    Σ_{ℓ|D(S)} ℓ^(−t) ≥ c_t loglog n.

Place distinct primes on smallest possible integers to bound sum by C_t ω(D)^(1−t). Hence for every fixed ε>0, choosing t just below 1−4δ gives on density-one prime rows

    ω(D(S)) > (loglog n)^(1/(4δ)−ε).

Also log D≤(1+δ)log n, so tail ℓ>(log n)^K costs at most O(log n/((log n)^(Kt) loglog n))=o(1) for K>1/t. Thus requisite weighted mass already occurs among ℓ≤(log n)^K, and their distinct count satisfies the same bound with fixed t. For small fixed δ, t near 1 yields required prime spectrum below powers of log n arbitrarily close to the first power as δ→0. This is not a largest-prime bound or a claim S is log-smooth.

Inputs: elementary catalogue and Euler, earlier public compatible moments, hyperbola, all-status repeated-power screen (proofs/actual-repeated-anchor-compatible-rough-simple-cofactor.md), standard ELP Theorem 11. No literature priority claim or closure of fixed-shift squarefree infinitude.
