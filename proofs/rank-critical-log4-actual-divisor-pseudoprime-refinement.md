# Critical-scale rank-k reciprocal bounds including log_4 correction; actual divisor and pseudoprime consequences
1 January 2027. Strengthens the earlier rank-sensitive mean and actual rational-index divisor theorem from every coefficient below the rank limit to the critical coefficient with an additional positive log_4 term, at bounded error on the next scale. This is not a fixed-shift squarefree proof.

Notation L=log x, l=log_2 x, m=log_3 x, z=log_4 x, B(x)=L m/l. Write
    F(x)= (L/l)(m+z),      E(x)=L/l,      ρ=k/(k+1).
All constants below may depend on fixed bases/field and fixed k. For sufficiently large x all iterated logs are positive.

## 1. Refined rank-k exponent and reciprocal mean
In the exact setup of [rank-sensitive joint-order average](rank-sensitive-joint-order-reciprocal-average.md), §1 (and number-field §5), there is constant K0 such that
    sup_n #{d≤x:D(d)=n} ≪ x exp(−ρ F(x)+K0 E(x)),
    Σ_{d≤x}1/D(d) ≪ x exp(−ρ F(x)+K0 E(x)).
This also holds for ideals by replacing d with I and d≤x by NI≤x, and for the reciprocal full unit congruence index with Dirichlet unit rank k≥1.

Use the same global prime inventory over H≤D(q)<2H of size O(H^a/log H), a=1+1/k=1/ρ, and same fixed exponent Rankin argument. Choose
    δ=ρ(m+z−K)/l,   σ=1−δ,
    θ=a/(1−δ)+δ,
where K>0 is a sufficiently large fixed constant and x sufficiently large. Then θ remains bounded, δ→0, and θ(1−δ)−a=δ(1−δ)>0. The high-prime part q>D(q)^θ has log Euler contribution
    ≪ Σ_{dyads H≥2} H^(−δ(1−δ))/log H ≪ 1/δ,
uniformly (one can use a sharper logarithmic bound but unnecessary). Low primes contribute at most O(δ^(−1) Σ_{d|n}d^(−1+t)) with t=θδ, as before. Now
    t l = a δ l+O(δ² l)=m+z−K+O(m²/l)=m+z−K+o(1).
To bound the divisor sigma sum for n≤x, as previously reduce its Euler factors to the primes ℓ≤C L by Chebyshev. The log is O(1+Σ_{ℓ≤CL} ℓ^(−1+t)). Standard prime upper bound and partial summation give, writing Y=t log(CL),
    Σ_{ℓ≤CL} ℓ^(−1+t) ≪ 1+log(1/t)+e^Y/Y   (Y≥2).
Indeed integrate u^(t−1)/log u; substitution v=log u yields ∫e^{tv}/v dv, split v≤1/t and v>1/t; in the latter put w=tv and ∫_1^Y e^w/w dw≪e^Y/Y. Here log(1/t)=O(m), Y=m+z−K+o(1), hence e^Y/Y=(e^(−K)+o(1)) l. Choose K large enough that the implicit constant times e^(−K) is <1/4. For all sufficiently large x the log sigma sum is ≤l/3, so sigma≤L^(1/3). Since 1/δ=L^o(1), the entire Rankin log Euler is O(L^(1/3+o(1)))=o(E(x)). Thus fixed exponent count is
    ≤ x exp(−δ L+o(E(x)))
      =x exp(−ρ F(x)+ρ K E(x)+o(E(x))).
The harmonic factor for sum over n≤x is exp(O(l))=exp(o(E(x))); absorb into K0. Number-field fixed-degree prime ideal multiplicity and Euler corrections are unchanged, so exactly the same proof applies there.

Primary comparison: Pomerance 1981, "On the Distribution of Pseudoprimes", https://math.dartmouth.edu/~carlp/PDF/paper32.pdf, pp.590–591 explicitly identifies the fixed-order fibre and finer per-order prime sum as route to the single-base conjectural coefficient1; for universal exponent λ(n), its trivial prime profile q−1=d reaches coefficient1 and log4 refinement. The proof here gives a rank-dependent interpolation, not the single-base conjecture. Kim 2016 primary source as in earlier note.

## 2. Critical-scale actual rational-index divisor screen
Fix b,C as in [actual rational-index divisor theorem](actual-rational-index-residue-divisor-density-zero.md). Here ρ=2/3. For any fixed Kmenu≥0 there is fixed K1 large enough (depending on b,C,Kmenu) such that, apart from o(X/log X) indices n in X<n≤2X, there is NO actual V|b^n+C with
    V ≤ n exp(ρ F(n)−K1 E(n)),
    1≤a≤exp(Kmenu E(n)), 0<|β|≤exp(Kmenu E(n)),
    aV≡β modn,          aV≠β.
This improves the earlier fixed coefficient c<2/3 to the exact leading 2/3 and an additional positive correction (2/3)(log n/log_2 n)log_4 n, up to O(log n/log_2 n). Holds for all integer n and relative-density-one prime n.

Detailed transfer: normalize dyad using X, absorbing fixed O(1) factors and the changes F(n)−F(X)=o(E(X)), E(n)−E(X)=o(E(X)) into K1 with spare fixed constant. Write J0=exp(ρ F(X)−K2 E(X)) for desired V≤U=X J0, H=exp(Kmenu' E(X)) fixed menu coefficient Kmenu'>Kmenu, J=O(H J0). All these are exp(O(B(X))) with log J=(ρ+o(1))B(X), log H=O(E(X))=o(B(X)). Nontrivial relation aV=jn+β gives 1≤j≤J, V≥(X−H)/H. Put A=b,T=−C as before; actual A^n=T mod V.

The same complementary-factor sieve as earlier §2 forces all q|V ≤y=exp(Ky B(X)) for some fixed sufficiently large Ky, apart from o(X/log X): for intermediate y<q≤X exp(−Kp B) use prime-tail (ρ=2/3), count HJ [X exp(−Kp B)+X y^(−ρ)] and take Kp,Ky large. For larger q, m'=V/q≤exp(O(B)), marker A^(a m'−β)−T^j nonzero, log height and all parameter counts X^o(1), so X^o rows. This is unchanged by the refined scale.

For fixed a,β,V, possible n divide aV−β≤H U+H, with τ≤exp(O(E(X)))=exp(o(B(X))). Including H² coefficients still costs exp(o(B(X))) in row multiplicity. Strip radical and overlap losses now at the finer scales, rather than fixed powers X^η. If rad V<X exp(−Kr B), then powerful part of V≥exp(Kr B)/H (up to fixed factor) because V≥(X−H)/H. Sum multiples of those powerful integers to get ≤X exp((ρ−Kr/2+o(1))B) candidates. Choose Kr>2ρ+2; after row multiplicity negligible.
For G=gcd(rad V,φ(rad V)), use the FULL quantitative classical ELP Theorem11 https://math.dartmouth.edu/~carlp/PDF/gcdnphin14.pdf (p.13 author PDF):
    Σ_{v≤U} gcd(v,φ(v)) ≤ U exp((1+o(1)) B(U)).
Since G divides gcd(V,φ(V)), G>exp(Kg B(X)) gives ≤X exp((ρ+1−Kg+o(1))B(X)) candidates, negligible after multiplicity for Kg>ρ+2. Thus R=rad V/G≥X exp(−(Kr+Kg)B) and every d|R has gcd(d,D(d))=1 as before.

Choose fixed Kd>Kr+Kg and Kd>Ky+ρ+2. Multiply R primes until actual d satisfies
    X exp(−Kd B) ≤ d ≤ X exp(−Kd B) y.
All d in this band have log d=L+O(B) and d≤X. Consequently
    F(d)=F(X)+O(L m²/l²)=F(X)+o(E(X)),
    E(d)=E(X)+o(E(X)).
This follows by differentiating t↦t(log log t+log log log t)/log t at t≈L, derivative O(m/l), and Δt=O(B)=O(Lm/l). The same estimates apply to all dyadic upper endpoints of the band.

CRT for d|V, jn+β≡0 modd and A^n=T modd gives ≤1+X gcd(d,j)/(dD(d)) candidates per d,β,j. Additive total O(HJ X exp(−Kd B)y)=o(X/log X). Use Σ_{j≤J} gcd(d,j)≤Jτ(d). Uniformly for d≤X, τ(d)≤exp(Kτ E(X)) with absolute Kτ by standard maximal divisor bound. Main count is bounded by refined reciprocal estimate §1:
    ≪ X HJ exp(Kτ E(X)) log X · exp(−ρ F(X)+K0 E(X)+o(E(X)))
    ≤ X exp([−K2 +2Kmenu'+Kτ+K0+o(1)]E(X)).
Choose K2>2Kmenu'+Kτ+K0+1. This is o(X/log X), proving the refined theorem with K1 slightly larger for dyadic normalization. For fixed rational coefficient menus use any fixed positive Kmenu and absorb into K1. The full nonprivate M_r on mismatch AP is a special actual divisor with a=1, β=b+C, M_r≠β; thus the actual nonprivate mass lower obtains the same critical-scale gain. In a true private ordinary singleton row it is entirely part of the actual simple cofactor.

## 3. Refined simultaneous pseudoprime bound
The [earlier rank-dependent simultaneous pseudoprime proof](rank-dependent-simultaneous-fermat-pseudoprime-upper-bound.md) also transfers with the near-full divisor threshold, giving
    P_a(x) ≪ x exp(−ρ F(x)+K3 E(x))
for some fixed K3, all composite support-coprime simultaneous Fermat pseudoprimes to k independent fixed bases.

Indeed choose Y=exp(Ky B(x)), Z=exp(Kp B(x)) with Ky ρ>ρ+2 and Kp>ρ+2. The two large-prime cases are negligible exactly as in earlier proof via prime-tail and complementary factor; remaining N smooth. Discard N<x exp(−Kd B) for Kd>Ky+ρ+2. Choose d|N by multiplying prime factors with multiplicity until x exp(−Kd B)≤d≤x exp(−Kd B)Y. Then d≤x and D(d)|N−1, gcd(d,D(d))=1. CRT gives 1+x/(dD(d)); additive O(x exp(−Kd B)Y) negligible. In the near-full d band, F(d)=F(x)+o(E(x)), E(d)=E(x)+o(E(x)), as in §2. Refined reciprocal sum gives main ≪ x log x exp(−ρ F(x)+K0 E(x)+o(E(x))); absorb into K3. This is a rank-dependent interpolation of the conjectural single-base scale, with strict rank coefficient <1. No external novelty claim or primality guarantee.

## Scope
The actual divisor theorem still requires its rational residue and near-linear-by-subpower V size; the sharp log4 gain does not exclude arbitrary high ordinary/native singleton owners. Perfect-power and larger polynomial residue sectors remain in the previous actual divisor note. No fixed-shift squarefree infinitude follows.


## 4. Full critical growing rational menu frontier
The critical actual-divisor refinement in §2 in fact holds across the full c+2s=ρ boundary of the earlier growing-menu theorem, with positive log4 slack. Fix any 0≤s≤ρ/2=1/3 and any fixed Kmenu≥0. Then for sufficiently large fixed K1, apart from o(X/log X) integer n∈(X,2X], there is no actual V|b^n+C satisfying nontrivial aV≡β modn with
    V ≤ n exp((ρ−2s) B(n)+ρ E(n)log_4 n−K1 E(n)),
    1≤a≤exp(s B(n)+Kmenu E(n)),
    0<|β|≤exp(s B(n)+Kmenu E(n)).
Both prime and all-integer density conclusions hold. At the endpoint s=1/3 the V cutoff is still larger than n by exp(ρ E(n)log_4 n−K1 E(n)). At s=0 it is §2.

Proof changes only the scales in §2: write H=exp(s B(X)+Kmenu' E(X)), J0=exp(ρ F(X)−2s B(X)−K2 E(X)), J=O(H J0), U=X J0. For s≤ρ/2, J0→∞ and all these scales are exp(O(B)). Now log(HJ)=ρ B+o(B) exactly at leading scale, so the smoothness cutoff holds as before. Row multiplicity H² τ(aV−β)=exp((2s+o(1))B); this was exp(o(B)) in §2 and is the one necessary adjustment in the stripping counts. Nontriv relation gives V≥(X−H)/H≥X exp(−(s+o(1))B). If rad V<X exp(−Kr B), powerful part≥exp((Kr−s+o(1))B), so number candidate V times row multiplicity is at most
    X exp((ρ−2s−(Kr−s)/2+2s+o(1))B);
choose Kr>2ρ+s+2. ELP overlap stripping after row multiplicity gives
    X exp((ρ−2s+1−Kg+2s+o(1))B),
and Kg>ρ+2 suffices unchanged. Thus R≥X exp(−(Kr+Kg)B). Near-full divisor selection with sufficiently large Kd and unchanged refined Rankin estimates works exactly as §2, since log d=L+O(B). Final main CRT factor HJ has logarithm
    log(HJ)=ρ F(X)−K2 E(X)+2 Kmenu' E(X)+O(1),
the s B costs cancel exactly against reduced V cutoff. Thus same bound X exp((−K2+2Kmenu'+Kτ+K0+o(1))E) is o(X/log X) for K2 large. Additive terms unchanged at leading cutoff scales. This proves the full critical menu frontier. No unrestricted residue/profile inference follows.
