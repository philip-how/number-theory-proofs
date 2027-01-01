# Explicit prime cutoff for the saturated Fermat CM orbit, and inherited contacts at every depth for p=257

1 January 2027. This quantitative refinement makes the all-depth ordinary-inheritance limitation concrete without requiring the unknown absolute saturation-index constant. It uses the exact Galois-character orthogonal height Gram and full weight of the denominator at 2. It does not exclude any actual native owner.

Retain n divisible8, s=2^{n/8}, u=s², 2^n+1=Tz², K=Q(ζ8), and the four second-CM points P_j, their exact recurrence and rational independence from the preceding two-CM orbit saturation proofs. Write δ=√−2. On E_T, P_0,δP_0,P_2,δP_2 lie in distinct quadratic-character eigenspaces for Gal(K/Q), hence are pairwise orthogonal for the canonical-height bilinear pairing. Here δP means [δ]P and ĥ(δP)=2ĥ(P). On the fixed untwist E'_1 the two x coordinates of P_0,P_2 are (u+1)²/u and −(u−1)²/u respectively. Their rational absolute logarithmic heights equal (n/2)log2+O(1) (numerator and denominator coprime, u a power of 2), so both canonical heights equal (n/4)log2+O(1) by the fixed-curve comparison. The exact relation yields

    P_1=(δP_0−δP_2)/2,   P_3=(δP_0+δP_2)/2

in the rational Mordell–Weil vector space. Consequently for any integer coefficients a_j,

    ĥ(Σ a_j P_j)
      = ĥ(P_0)[a_0²+(a_1+a_3)²/2]
        +ĥ(P_2)[a_2²+(a_3−a_1)²/2]
      ≤ ((n/4)log2+O(1)) Σ a_j².

All constants are independent of T,n,p.

**Theorem 1.** For all sufficiently large n, uniformly for EVERY prime p>64, the four points are independent modulo pE_T(K), without requiring p>n.

If not, their image has rank≤3. Pigeonhole in the box {0,...,floor(p^{3/4})}⁴ (cardinality strictly >p³) gives a nonzero vector |a_j|≤p^{3/4} with Σ[a_j]P_j=[p]R, R∈E_T(K). Rational independence makes R nontorsion and the height bound above gives

    ĥ(R)≤ n log2/√p+O(1/√p).

After untwisting to E'_1 over K'=K(√T), degree≤8, Northcott excludes p>C n². Thus we may assume log p=O(log n).

At each place above 2 of K', √T is already in Q₂ and the local field is the fixed Q₂(ζ8) with residue field F₂. The integral fixed curve E'_1 has integral j=8000, hence potentially good reduction, so its minimal Néron component group has order ≤4 (good or additive Kodaira type, including wild reduction); the nonsingular reduction group over F₂ has order ≤5 (additive order2 or good Hasse bound). Its rational local p-torsion is therefore zero for p>5, because the minimal formal subgroup is pro-2 and the tame quotient has no such p. The first formal subgroup on the displayed integral model is itself pro-2; multiplication by odd p is an automorphism there, whether or not the model is minimal. Since [p]R' is in that displayed formal subgroup, divide it within that group; the difference from R' would be local p-torsion, hence zero. Thus R' is itself formal, and [p] preserves its parameter depth.

The exact formal expansion G(s) from the earlier theorem applies to the four P'_j (depth n/8). Their sum has logarithm with leading term −s S up to the common sign, where S=Σ a_j ζ^j is a nonzero algebraic integer, v₂(S)=O(log p). The remaining terms have valuation≥3n/8 and are strictly deeper for large n. Therefore v₂(t(R'))=n/8+v₂(S), as in the earlier proof. Since v₂(S)≥0, this gives

    v₂(x(R'))≤−n/4.

But the untwisted x(R') is the original x(R)/T and belongs to K, irrespective of the chosen √T. Thus at every place of K' above2 it has this SAME valuation (2 has a unique place in K). Their local-degree weights sum to1, giving the FULL absolute height contribution h(x(R'))≥(n/4)log2. Hence

    ĥ(R')≥ n log2/8−O(1).

This contradicts the upper bound uniformly for p>64 (smallest such prime67, giving fixed strict positive margin). The result follows.

## First CM explicit cutoff

Use the first good-model twist E^+_T:y²=x³+T²x, with actual point Q=(T u²,T² z u). It verifies the equation directly from Tz²=u⁴+1. Its untwist on E^+_1:y²=x³+x is (u²,√T z u). Translate by the rational order-two point (0,0); the untwisted x-coordinate becomes u^{-2}, formal parameter depth n/4 at 2. This translation does not change the rational Mordell–Weil class or canonical height. It is nontorsion by the nonzero deep formal log. The CM endomorphism [i] acts on the log by i. The two vectors Q,[i]Q are Q-independent (a nonzero CM endomorphism has finite kernel) and orthogonal by complex conjugation (Q rational, [i]Q changes sign); each has canonical height (n/4)log2+O(1) from x=u².

If their rank modulo p were≤1, pigeonhole in {0,...,floor(√p)}² gives nonzero |a|,|b|≤√p with aQ+b[i]Q=[p]R, so

    ĥ(R)≤ n log2/(2p)+O(1/p).

Northcott gives p≪n. At2 the sum of the translated points has formal log equal to (a+bi) times the nonzero deep log of the first point, possibly after adding an order-two translate; adding that translate to R itself removes it since p odd. The factor a+bi is a nonzero algebraic integer of 2-adic valuation O(logp). At the fixed local E^+_1 over Q₂(ζ8) (j1728 integral), the identical potentially-good reduction argument excludes p>5 local torsion, so the translated p-preimage is formal and preserves depth. The full x-height contribution at2 is at least (n/2)log2, as the untwisted x-coordinate belongs to K. Thus ĥ(R)≥ n log2/4−O(1), contradicting the upper bound uniformly for p>5. This proves two independent Z classes (one full O₁ class) modulo every p>5 for large n. The earlier first CM model is linked by the rational 2-isogeny, of degree prime to p, so its corresponding actual class has the same independence property.

## Concrete inherited all-depth family

Take p=257, ord_p(2)=16, n₀=8, ordinary as 2^8+1=257. For any fixed h≥1 and positive odd m prime to p, let n=8 p^{h−1} m. LTE gives exact v_p(2^n+1)=h. Write L=log(−2^8)=p ℓ, ℓ a p-adic unit. The analytic map

    (2^{8 p^{h−1}m}+1)/p^h = (1−exp(p^h ℓ m))/p^h

for odd m extends to a bijective analytic isometry Z_p→Z_p, inverse log(1−p^h y)/(p^h ℓ). Here h≥1 and p odd ensure convergence and exact valuation. Thus every normalized unit jet and every primitive eighth residue u modp (by independent m mod8) are realized at every exact h, by infinitely many n. For h≥2 these are inherited contacts p|n, not native.

For every sufficiently large n in this concrete fixed-p family, Theorem 1 and the first-CM explicit cutoff give all needed independent global CM classes modulo p at every depth, not just the shallow local rank proof. Thus the earlier all-layer Kummer translations and exact shortened two-place local inertia (using b or b−1 according to h parity) persist for the first CM original point and both second-CM orbit points, and their opposite halves. The common own-rank S-bank splitting and full scalar-field independence are the same local/coordinate facts as before; they use no p>n hypothesis once global point rank is supplied. In particular the exact canonical unramified quotients of additive rank six and exponent p^floor((h−1)/2) are concretely realized for every h≥3 and all sufficiently large m, despite p being ordinary. No assertion about the separate base-2 radical p-splitting, rank-relative small-prime exclusions, or maximal repeated owner is transferred: those differ precisely because p is ordinary and p|n. This confirms that all-depth CM tower amplification by itself cannot distinguish the isolated native Wieferich obstruction. No original fixed-shift or square-owner exclusion is established.
