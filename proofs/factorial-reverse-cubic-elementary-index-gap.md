# Reverse factorial cubic: elementary large-house obstruction at exterior square owners

AI-assisted partial theorem, 29 December 2026. This is a different cubic from the square-part mirror construction in [the moving factorial mirror note](factorial-moving-mirror-cubic-effective-index-gap.md). For positive shifts, it gives a much larger coefficient gap with an elementary argument. No conjectural or named effective Diophantine input is required.

Fix a positive integer c. Write n! = R U³ with R cube-free, taking both R and U positive. Define the monic cubic

    F(Z)=Z³+3c R U Z+2c²R.                                    (1)

For all sufficiently large n its real root θ₀ is negative and strictly between −1 and 0, because F(0)>0 and F(−1)<0 when U is large. Its derivative is everywhere positive, so this is the unique real root. The rational root theorem now gives irreducibility over Q. The discriminant is exactly

    disc F = −108 c³ R²(n!+c).                               (2)

The root θ₀ has a particularly simple rational approximation

    w = −2c/(3U),      |θ₀−w| ≤ |w|³/(3c R U)
                              ≪_c 1/(R U⁴),                  (3)

because F(w)=w³ and F'≥3c R U on the whole real line.

## 1. Exact exterior index and p-integrality

Put K=Q(θ) for a root θ and J=[O_K:Z[θ]]. Every actual exterior prime p>n dividing n!+c is coprime to 6cRU for all sufficiently large n. By (2) the mod-p cubic has a multiple root. Its derivative and nonzero linear coefficient ensure that it has exactly a double root r and a distinct simple root −2r, with r=−c/U mod p: equivalently, r²=−cRU and r³=c²R in F_p, using R U³≡−c. Hensel factorization into linear and quadratic factors over Q_p, with unit resultant, shows that the p-adic index equals the index of the quadratic factor. For odd p, its maximal étale order has discriminant exponent zero or one according to the parity of the polynomial discriminant's valuation. Thus

    v_p(J)=floor(v_p(n!+c)/2).                               (4)

Let ψ be a nonrational integral element, which generates K because K has prime degree. Express it as

    ψ=(W+Aθ+Bθ²)/J,     W,A,B∈Z.

The exact index form, by comparing conjugate differences and using Tr θ=0, is

    I(ψ)=[O_K:Z[ψ]]=|A³+3c R U A B²+2c² R B³|/J².             (5)

Suppose p is an actual exterior repeated prime, and p∤I(ψ). Then B≠0: if B=0, the conjugate difference between the simple-root and a double-root image is (A/J)(θ_i−θ_j), with θ_i−θ_j a p-adic unit. Integrality forces v_p(A)≥v_p(J), making v_p(I)≥v_p(J)≥1 by (5), contradiction.

More generally, if z=A/B is p-integral and F(z) is a p-unit, comparing the same conjugate differences gives

    ψ_i−ψ_j=(B/J)(θ_i−θ_j)(z−θ_l),

where l is the remaining root, again a double-root image. The latter two factors are p-adic units, since F(z) is a unit. Hence B/J is p-integral, and A/B being p-integral then gives v_p(A),v_p(B)≥v_p(J). By (5), p∣I(ψ). In particular, both A=0 (F(0)=2c²R a p-unit) and the exact ratio A/B=w (F(w)=w³ a p-unit) are impossible for a p-index-free integral generator.

## 2. An elementary gap of factorial size

For all sufficiently large n, every p-index-free integral generator ψ at any actual exterior repeated prime p satisfies

    J² I(ψ) ≤ (3/2)c R U
         ⇒ |B| ≫_c n!,  house(ψ) ≫_c (R U)n!/J
                                         ≥ const_c (n!)^(4/3)/J.   (6)

Proof. Write G=J²I(ψ) and z=A/B, with A,B nonzero by Section 1. The derivative lower bound in (1) and the mean value theorem give

    |z−θ₀| ≤ G/(3c R U |B|³).

Together with (3), this implies

    |A| ≤ O_c(|B|/U) + G/(3c R U |B|²).

Under G≤(3/2)cRU, the second term is at most 1/2. Since A is a nonzero integer, |B|≫_c U. Multiplying the first-order approximation (3) and the last estimate for z by 3U|B| now gives

    |3U A+2c B| ≤ C_c |B|/(R U³) + G/(cR |B|²).

The second term is O_c(1/U), tending to zero. If |B|≤κ_c R U³ for a sufficiently small fixed positive κ_c, the right-hand side is less than 1. The left side is an integer and would therefore vanish. But then A/B=w, which Section 1 rules out. Consequently |B|>κ_c R U³=κ_c n!.

Finally, after scaling roots by (3c R U)^(1/2), cubic (1) tends to Z³+Z, whose three roots are 0,i,−i, all simple. Indeed the scaled constant is O_c(1/(R^(1/2) U^(3/2))). All pairwise root differences are therefore comparable to (R U)^(1/2). Lagrange interpolation of the three conjugates of ψ gives |B|/J≪_c house(ψ)/(R U), proving (6), since R U≥(n!)^(1/3). ∎

## 3. True singleton specialization

All primes of R,U are at most n. The cube-free bound R≤∏_{ℓ≤n}ℓ² gives log R=O(n), and log U=(1/3)log(n!)+O(n). Eventually the entire part of n!+c supported on primes at most n is c: if ℓ∣c its factorial valuation eventually exceeds v_ℓ(c), while ℓ≤n with ℓ∤c cannot divide n!+c.

If the row has exactly one exterior repeated prime p, at exact depth two, then by (2)–(4),

    J=p exp(O_c(n))=p (n!)^o(1).

For each fixed ε,γ>0, after sufficiently increasing n, the bound in (6) consequently implies

    p² I(ψ) ≤ (n!)^(1/3−ε)
         ⇒ |B| ≫_c n!,  house(ψ) > (n!)^(4/3−γ)/p

for any p-index-free integral generator ψ. The comparison of the hypotheses uses log J−log p=O(n)=o(log(n!)), and thus leaves a strict exponent margin in (6).

The result is an obstruction to simultaneous small index and small house in the actual cubic field. It does not guarantee existence of a generator in the forbidden regime, does not establish nonmonogenicity, and does not exclude a generic exterior repeated owner or settle Erdős #1102.
