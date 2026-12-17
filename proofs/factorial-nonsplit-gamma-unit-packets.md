# Nonsplit Gamma orbit packets for true factorial contacts

*AI-assisted proof note. These constraints require several actual factorial contacts at the same prime. They do not exclude an isolated nonsplit owner.*

The [related nonsplit anchor note](factorial-nonsplit-anchor-orbits.md) gives a general Jacobi-sum method and already treats denominator seven. Here the direct [Gross–Koblitz formula](https://annals.math.princeton.edu/1979/109-3/p06) gives an imaginary-quadratic Gauss quotient, explicit two-row examples, and a unit obstruction at denominator fourteen.

## General exact criterion

Fix d and a prime residue class p mod d whose generated subgroup H in (Z/d)^× has index 2 and omits −1. Write f=|H|, S=Σ_{h∈H}h/d using least positive representatives, S=r+x with r integral, 0≤x<1, δ=1_{x≠0}, k=f−δ−2r. Fix an embedding at p of K=Q(ζ_d)^H, an imaginary quadratic field. Let q=p^f, ω the Teichmüller character of F_q, χ=ω^{−(q−1)/d}, χ₀=χ|F_p*. Use compatible additive characters defined by the trace and g for Gauss sum with plus sign, including g_p(trivial)=−1. Then
α=g_q(χ)/[(-p)^r g_p(χ₀)] = [∏_{h∈H}Γ_p(h/d)]/Γ_p(x).
Indeed a=(q−1)/d has fractional orbit {p^i/d}=H/d, and digit sum (p−1)S. The base restriction exponent divided by p−1 is {a/(p−1)}={Σ p^i/d}=x, so the π powers cancel to (-p)^r by Gross–Koblitz. This also covers x=0 with Γ_p(0)=1.

The ratio before normalization lies in Q(ζ_d): any change of the additive pth root scales the two sums by the same inverse restricted character. It is H-fixed because χ↦χ^p is change of variable by Frobenius in g_q, and χ₀↦χ₀^p=χ₀. It is integral away from p because the only denominator Gauss sum has absolute norm supported on p. At the selected p place, α is a unit by the displayed Gamma formula; archimedean products give α times conjugate = p^k. Therefore k≥0 implies α integral. If k=1, U=Tr α≡α at the chosen p place, |U|≤2√p and 4p=U²+|disc K| b² for an integer b. If k=0, α is a root of unity. (Our examples all have k≥0.)

The basic anchors are N_j=(j+k_j p)/d−1, j∈H, where k_j is least positive residue −j p⁻¹ mod d, so {k_j}=−H. Gamma reduction gives Γ_p(j/d)≡(-1)^(N_j+1) N_j! mod p. At any true owner n=N_j+t, its anchor factorial is a rational E_j/G_j modulo p of logarithmic size O_{d,c}((1+|t|)log(2+|t|)); shift multiplier uses factors N_j+i≡(j−d+di)/d. The reflected anchor p−1−N_j may be used independently for each j: Wilson simply inverts that component and supplies a parity sign. Thus simultaneous true ordinary, hence true square contacts, determine Gamma product P modulo p as one of two signed nonzero rationals E/G, with log heights O_{d,c}((1+Hwidth)log(2+Hwidth)), for each vector of offsets of size ≤Hwidth.

Whenever bounded fixed exponents give a congruence P^a≡±U^b with b>0, the pair/packet owner count for p≍X is O_{d,c}(√X(Hwidth+1)^f[1+(Hwidth+1)log(2+Hwidth)/log X]). Proof: fix offsets and sign, then enumerate O(√X) traces of which O(1) can make the polynomial E^a±G^a U^b identically zero as an integer. Nonzero factors have O(1+Hwidth log(2+Hwidth)/log X) prime divisors in p≍X, and each fixed exact-zero trace gives O(√X) primes by 4p=U²+|disc K| b². Thus Hwidth=o(X^{1/(2(f+1))}) suffices for o(X) packets. The quotient Gamma in the following examples is eliminated explicitly; do not claim this for arbitrary nontrivial x.

## Norm-p examples

* d=7, p≡2,4, H={1,2,4}, S=1, x=0, k=1, K=Q(√−7). Anchor slopes 3/7,5/7,6/7; P≡U. Reflections/independent mixes allowed. Width o(X^(1/8)).
* d=11, p≡3,4,5,9, H={1,3,4,5,9}, S=2, x=0, k=1, K=Q(√−11). Width o(X^(1/12)). Any index-2 cyclic imaginary group having S=(f−1)/2 gives the same x=0 case (e.g. Heegner prime conductors 19,43,67,163 at p generating the residue subgroup).
* d=8, p≡3, H={1,3}, S=1/2, x=1/2, k=1, K=Q(√−2). Slopes 5/8,7/8. Γ_p(1/2)^2≡1 for p≡3 mod4 by Wilson, so P²≡U².
* d=8, p≡5, H={1,5}, S=3/4, x=3/4, k=1, K=Q(i). Slopes 3/8,7/8. Γ_p(3/4)≡±F for F=((p−1)/4)!. The conjugate quartic Jacobi sum Jbar reducing to −binom((p−1)/2,(p−1)/4) is a unit at the selected place and has norm p, as does α. Thus Jbar/α is a Gaussian unit. Its trace equals Jbar mod p. The quartile tame identity F^4·(Tr Jbar)^2≡−1 yields F^4 U²≡±1 (unit square ±1); consequently P^4≡±U². The sign need not be determined.
* d=12, p≡5, H={1,5}, S=1/2, x=1/2, k=1, K=Q(i). Slopes 7/12,11/12. Γ_p(1/2)^2≡−1 by Wilson, so P²≡−U².
* d=12, p≡7, H={1,7}, S=2/3, x=2/3, k=1, K=Q(√−3). Slopes 5/12,11/12. Γ_p(2/3)≡−F, F=((p−1)/3)!. The conjugate cubic Jacobi sum Jbar is a unit at the same place and has norm p, so Jbar/α is an Eisenstein unit (sixth root). The cubic identity Jbar≡F^(−3) gives U^6 F^18≡1; therefore P^18≡U^12. All f=2 examples admit width o(X^(1/6)) in pairs.

## Unit examples: outright exclusion for nontrivial fixed targets

For d=14, p≡9,11, H={1,9,11}, S=3/2, x=1/2, k=0, K=Q(√−7) has units ±1. Slopes 3/14,5/14,13/14. Thus P²≡(−1)^((p+1)/2). At p≡1 mod4, any genuine simultaneous owner packet at fixed offsets would force p|E²+G², impossible for large p. This also holds uniformly when each offset is ≤η log p/loglog p for each sufficiently small fixed η>0 (e.g. η<1/6 by direct shift heights); no positive numerator can vanish. At p≡3 mod4, likewise p|E²−G², so exclude unless E/G=±1 exactly. With offsets zero and |c|≥2, direct/reflected choices give |E/G|=|c|^s with s∈{−3,−1,1,3}, so no packet for either parity once p is large. For d=20 with p≡13,17, or d=21 with p≡10,19, the integrality criterion gives k=0 and x=0, hence P itself is a root of unity; can apply fixed-target rational obstruction similarly, while an equal number of reflected/direct contacts may give product ±1 as a true algebraic degeneracy.

## Scope

Pairs/triples use a single prime at distinct macroscopic rational locations. The theorem does not constrain an isolated owner near these new anchors and does not solve a fixed shift. The exact Gamma ratio and explicit uniform packet count are unconditional. For single split-prime rows there is a [separate argument using all conjugates](factorial-rational-anchor-corridors.md).

## Exact second-digit packet identity (no generic nonvanishing claim)

For any integer z∈[1,p−1], y∈Z_p, the direct Morita block expansion gives Γ_p(z+p y)/Γ_p(z)≡1+p y(H_{z−1}−W_p) mod p²: first take nonnegative integer y and use Γ_p(z+p)/Γ_p(z), multiplying every nonzero residue in a p-block and isolating the correction from representatives ≤z−1; repeat blocks and extend continuously. At r_j=j/d and z_j=r_j+k_j p/d the resulting Gamma bridge is
Γ_p(z_j)≡Γ_p(r_j)[1+p(k_j/d)(H_{z_j−1}−W_p)] (mod p²).
If k=1 the exact α from the criterion is the unit root α≡U−p/U mod p² of Z²−UZ+p. If k=0 use exact root of unity α. Thus the product of signed anchor factorials is
∏_j (-1)^{z_j}(z_j−1)! ≡ Γ_p(x)·α·[1+p Σ_j (k_j/d)(H_{z_j−1}−W_p)] (mod p²).
For x=0 take Γ_p(x)=1; for x>0 the analogous one-point bridge at z_x=x+(1−x)p gives Γ_p(x) modulo p² through one standard anchor. When actual p² owners are imposed at shifted rows, transfer each shifted factorial to its anchor by exact products/reciprocal products modulo p²; reflected anchors use the corresponding Wilson-harmonic expansion. This is an exact nonlocal p² condition, not a bound on the remaining harmonic/Wilson combination.
