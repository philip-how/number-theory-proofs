# Arbitrary-root all-depth near-maximal complement exclusion, including prime exponent rows

2 January 2027. This extends the uniform all-depth GRH sieve of the companion proof to arbitrary composite roots with no support restriction, at a density-one exceptional count. Homogeneous signed shifted powers retain a power-saving count on prime exponents. It is not a squarefree-infinitude result.

**Theorem.** Assume Dirichlet GRH. Fix integer b≥2, signed nonzero integer c, and 0<γ<4/3. For every fixed K>0, for all but O_K(X/(log X)^K) integer rows X<n≤2X, there is no actual representation

    b^n+c = A^e H,   A≥2, e≥2, 1≤H≤(2X)^γ

in positive integers A,e,H. The relative exceptional proportion among prime n∈(X,2X] likewise is O_K((log X)^−K). If c=±1, the exceptional count on prime n is O(X^(1−κ)) for some κ>0. In particular, for each row tested all the depths, including moving prime depths, are covered.

## Proof

Write L=log X and W=log L. The [Weighted Matveev bound](shifted-power-variable-depth-direct-real-logarithm.md) used in the companion proof gives e≤C L W for every actual representation, with no restriction at all on the arithmetic of A. Put m=e and M=lcm(2,m). Use the two palettes of §6 of the [uniform all-depth sieve](shifted-power-uniform-growing-depth-prime-owner-sieve.md). Fix admissible λ∈(0,1), 1+λ<A₀<2 and small absolute ε>0 such that both character estimates below have exponent strictly less than 1; existence follows exactly as in §6 for each fixed γ<4/3. For small m≤L^λ, the palette is made up of primes q∼Q=L^A₀ with q≡1 mod m, cardinal t_m≫L^A₀/(φ(M)W). For large m∈(L^λ,C L W], Q=M L^(1+ε), t_m≫L^(1+ε)/W. In both palettes omit the finitely many q|bc (irrelevant asymptotically). The common period P_m=lcm(q−1) satisfies log P_m=o(L), uniformly. All values b^n+c mod q are determined by n mod P_m.

Call a residue class modulo P_m bad if at least 3t_m/4 of its coordinates are zero. If r and s are distinct integer rows in bad classes, their zero sets intersect in at least t_m/2 primes. Since the omitted primes divide bc, all shared zero primes divide b^|r−s|−1, a nonzero positive integer. Thus

    (Q/2)^(t_m/2) ≤ b^|r−s|−1,
    |r−s| ≥ c_b t_m log Q                                             (1)

for large X. The cutoff Q/2 accommodates any fixed interval-ratio convention. In particular even the closest cyclic gap between any two bad residue classes must obey (1), by shifting one representative by P_m; the gap from a residue to its next translate by P_m also obeys it. Consequently the number of bad classes B_m is at most P_m/(c_b t_m log Q), with no additive 1 even if there is only one bad class. If there are no bad classes the bound is immediate.

For integer rows the exceptional bad-class count is O(X/(t_m log Q)+P_m). Summing over all m≤C L W, P_m=X^o(1) contributes only X^o(1). For the small depths,

    Σ_(2≤m≤L^λ) 1/(t_m log Q)
       ≪ L^(−A₀) Σ_(m≤L^λ) φ(M)
       ≪ L^(2λ−A₀).

For large depths the summed contribution is ≪ W/L^ε. Both are power-saving in L, since A₀>1+λ>2λ. Thus the union of all bad-class rows has size O(X L^−η₁) for some η₁>0.

For prime exponents n use Dirichlet GRH again, now with modulus P_m. On each reduced residue class the prime count in (X,2X] has main term (Li(2X)−Li(X))/φ(P_m) and error O(X^1/2 log^O(1)(X P_m)). All classes together have error at most P_m times this, uniformly X^(1/2+o(1)). Primes n not in a reduced class divide P_m; there are at most log P_m/log 2 of these. Their total over m is polylogarithmic. The main relative bad-class count is at most

    B_m/φ(P_m) ≪ (P_m/φ(P_m))/(t_m log Q)
                            ≪ W/(t_m log Q),

using the elementary totient ratio bound O(loglog(3P_m)) and P_m=X^o(1). Summing now gives relative bad proportion O(W L^(2λ−A₀)+W² L^−ε), which is still O(L^−η₂). The GRH errors summed over all depths are X^(1/2+o(1)) and hence negligible relative to X/L.

On any remaining class discard only its zero coordinates, retaining ≥t_m/4 (no restriction on their divisibility in A or H is needed). Since b^n+c is nonzero mod each remaining palette prime, q∤AH, the actual relation imposes the same prescribed value on every one of the m−1 primitive nontrivial local character powers applied to H, irrespective of how many distinct factors A has. Use the product family in §6, with k=floor(log B/(2log(2Q))), B=ceil((2X)^γ). The factor t_m/4 instead of t_m/2 affects log G by O(k)=o(L), so the exact same uniform exponents apply:

    small depths:   γ(A₀+1)/(2A₀)+o(1),
    large depths:   γ[1−(ε+λ)/(2(1+ε+λ))]+o(1).

Both are uniformly strictly less than 1 by the chosen parameters. The sum of the character-sieved H counts over P_m=X^o(1) frozen classes still has power saving in X. Integer root multiplicity is at most 2m rows per H,m, by the elementary comparison argument of the companion proof, which was independent of primality. Summing over m≤C L W therefore still gives O(X^(1−κ)). This completes both density-one estimates.

For c=±1 and prime n∼X, every palette zero q satisfies ord_q b | 2n. But all palette primes are polylogarithmic in X, so ord_q b≤q−1<n and hence ord_q b≤2 since n is prime and large odd. Thus q|b²−1, a fixed finite set, which is absent from the palette for sufficiently large X. Therefore there are no bad prime rows at all. The remaining power-saving count just proved applies directly.

## Stronger uniform joint-order spacing: a saving of every fixed logarithmic power

The preceding elementary spacing suffices for a density-one theorem. We now replace (1) by a much stronger quantitative gap and obtain the stated arbitrary-log-power exceptions.

Both palettes above satisfy

    t_m ≫ Q/(M log Q),     Q/M² ≥ L^α

for some fixed α>0, uniformly in m. For the small range this follows from A₀>1+λ>2λ; for the large range Q/M²=L^(1+ε)/M≫L^ε/W. Put r_q=ord_q(b) and j_q=r_q/gcd(r_q,M). Any common zero prime q for two bad rows at gap s≥1 satisfies r_q|s, hence j_q|s; also lcm(r_q,M)=M j_q divides q−1.

Fix ζ>0 with 2ζ<α. If j_q≤L^ζ, then r_q|M j_q, hence q|b^(M j_q)−1. Counting all such primes by the product over integer j≤L^ζ gives

    #{q∼Q : j_q≤L^ζ} ≪ M L^(2ζ)/log Q = o(t_m).

This is uniform in m. The at least t_m/2 shared primes of the two bad rows therefore include ≫t_m primes with j_q>L^ζ. For a specified j, all such q have q≡1 mod Mj, so their count in the palette interval is O(Q/(Mj)); any such progression prime necessarily has Mj≤2Q, absorbing the possible additive 1. Summing and using the lower bound for t_m yields

    sum_(j|s, j>L^ζ) 1/j ≫ 1/log Q ≫ 1/W.                            (2)

For sufficiently small fixed c₀>0 put Y=exp(c₀ W/log W), a=1/log Y. Suppose log s≤Y. Rankin's method gives

    sum_(j|s, j>L^ζ) j^(-1)
      ≤ L^(−ζ a) product_(p|s)(1−p^(−1+a))^(-1).

For p≤Y, p^a≤e, the sum of the p^(-1+a) is at most e times the reciprocal prime sum up to Y, and the quadratic error in the logarithm of the Euler factors is O(1) uniformly for large Y (a<1/4). Thus their product is O((log Y)^C) for a fixed absolute C. For p>Y there are at most Y/log Y primes dividing s and each p^(−1+a)≤e/Y, so their logarithmic contribution is O(1/log Y). Therefore the right-hand side is at most

    O((log Y)^C W^(−ζ/c₀)) = O(W^(C−ζ/c₀)).

Choose c₀ so that C−ζ/c₀<−2. This contradicts (2) for all sufficiently large X. Hence any two distinct bad rows have

    s > exp(exp(c₀ W/log W)).                                      (3)

All constants are uniform in the depth range. This bound exceeds every fixed power of L. It applies to cyclic gaps modulo P_m for exactly the same reason as (1), including the gap between a bad row and its next period translate; a bad class cannot exist if P_m is smaller than (3).

Sum over at most O(LW) depths. The total bad proportion for all integer rows is bounded by O(LW exp(−Y)+X^(−1+o(1))). For primes the extra totient factor is O(W), while the summed GRH error is still X^(1/2+o(1)). Both proportions are O_K(L^(−K)) for every fixed K. Good-class exceptions still have power savings in X, proving the full theorem as stated.

The same homogeneous argument also applies to rough odd exponents with all prime divisors exceeding the largest palette prime minus one. The general signed-shift density-one estimate does not require such roughness.


## Uniform menus of moving signed shifts

Fix a sufficiently small ε_b>0, with ε_b<min(1,log b/8) and within the range of the named weighted logarithm theorem. For each X let C_X be any finite set of nonzero signed integers satisfying log max(2,|c|)≤ε_b X and

    #C_X ≤ exp(Y/2),    Y=exp(c₀ W/log W),

where c₀ is the fixed small constant from (3). Then, except for O_K(X/L^K) integer rows and a relative O_K(L^−K) fraction of prime rows, every c∈C_X simultaneously avoids all the actual representations in the theorem. This includes the entire range 1≤|c|≤exp(Y/3).

For this proof omit only palette q|b; a zero coordinate for a given c is automatically prime to c. All arguments for (1)–(3) for a fixed c remain identical with constants independent of c, because the subtraction of two equal-shift zero relations uses b^s−1 alone. Uniformity of the depth bound follows from the moving-coefficient weighted real-logarithm theorem in the companion proof, since log|c|≤ε_b X≤ε_b n. The comparison of two same-residue roots in each of the two multiplicative subblocks n₂≤1.5 n₁ also remains uniform: writing k=(n₂−n₁)/m, actual roots A_i obey

    |A₂−b^k A₁| ≪ |c| b^(n₂/m−n₁)/m
                      ≤ exp(ε_b X) b^(−X/4)=o(1).

Raising the resulting exact equality to m gives c=b^(n₂−n₁)c, impossible. Thus the at-most-2m multiplicity remains uniform per c. The good-class power-saving count in X depends only on γ,b and the fixed palette parameters, not on c; multiplying by #C_X=X^o(1) preserves it. For the bad classes the union factor exp(Y/2) leaves exp(−Y/2) in the gap estimate and the accumulated PNT error remains X^(1/2+o(1)). This proves the simultaneous claim without assuming that C_X is fixed in advance of X. It is a growing-menu result for actual small complements at all moving depths, not fixed-shift squarefree infinitude.

## General binary bases and polynomial-height coefficient menus

The entire arbitrary-root theorem for integer rows and prime rows, with arbitrary-log-power exceptional proportions, holds for

    a b^n+c d^n = A^e H,

where b>d≥1 are fixed positive integers, a≥1 and c≠0 are coprime integers of height max(a,|c|)≤X^C for fixed C, and one may take the union over arbitrary menus of at most exp(Y/2) such pairs (a,c). Here A≥2,e≥2, H≤(2X)^γ, and Y,c₀ are as above (with constants also depending on the fixed bases and C). The special power-saving assertion for homogeneous prime exponents is not asserted in this generality.

For a fixed coefficient pair omit palette q|bd. At every zero coordinate, q cannot divide a or c separately because their gcd is one. Common zeros at two rows imply (b/d)^s≡1 mod q. Thus (1) uses the nonzero integer b^s−d^s, and the small-j exclusion in (2) uses b^(Mj)−d^(Mj), with logarithms bounded by O_b(Mj). Everything in the spacing and GRH prime count remains uniform. The local H character constraints use only nonzero coordinates of the actual integer a b^n+c d^n (known in the frozen class), so the same large sieve estimates apply. The weighted real-logarithm theorem, with actual ratio H/a of polynomial height, gives e≪_{b,d,C,γ} L W uniformly.

It remains to justify uniform actual row multiplicity. For large m=e, take fixed m₀ so that (1.5/m₀) log b<log(b/d). Two rows n₂>n₁ in a subblock n₂≤1.5 n₁, with n₂≡n₁ mod m, give

    |A₂−b^((n₂−n₁)/m) A₁|
        ≪ |c| a^(1/m−1) H^(−1/m) b^(n₂/m)(d/b)^n₁ /m = o(1)

uniformly by polynomial coefficient heights. The left side is integral, so equality gives d^(n₂−n₁)=b^(n₂−n₁) after comparing the actual equations, impossible. Thus at most 2m rows per H,m,a,c.

For the finitely many 2≤m<m₀ use the following bounded-degree S-unit argument. Fix n=mj+s modulo m. Adjoin one m-th root ξ of H^(m−1) a b^s and a primitive m-th root of unity ζ, a number field of degree at most mφ(m). Factor the exact equality

    product_(i=0,...,m−1) (H A−ζ^i ξ b^j) = H^(m−1)c d^n.

All factors are nonzero and integral outside primes dividing m H a b c d; their product is a unit there, so every factor is a unit outside that set. Normalizing the first two factors by their nonzero difference (ζ−1)ξ b^j gives two S-units summing to one. The rank of their multiplicative S-unit group (and the rank of its square) is O_m(1+ω(H a b c d m)), which is O_m(L/W) uniformly by polynomial heights and the elementary primorial bound. The uniform Evertse–Schlickewei–Schmidt two-S-unit bound is exp(O_m(rank+1)); see [Linear equations in variables which lie in a multiplicative group](https://arxiv.org/abs/math/0409604). One normalized solution fixes H A/(ξ b^j), hence fixes 1+(c/a)(d/b)^n via the m-th power, which determines n injectively. Sum over the bounded number of residue classes. This gives multiplicity X^o(1) for the small depths, uniformly over all coefficients and H. The same argument was used for fixed powers in the [Kummer dual sieve](kummer-dual-arbitrary-power-superpolynomial-kernel.md).

All other costs in the proof remain unchanged. In particular a menu of exp(Y/2) polynomial-height coprime coefficient pairs is absorbed by the stronger spacing and the good-class power saving. No assertion is made for arbitrary growing bases or coefficients of much greater height in this binary generalization.

## Scope

This is conditional on Dirichlet GRH, and concerns small actual complementary factors. It upgrades the power-saving sparse-support theorem to arbitrary composite roots at density-one, and keeps the power-saving bound at prime homogeneous exponents. It neither establishes power-saving for all nonhomogeneous prime exponents nor addresses arbitrary exponentially large complementary factors or generic isolated square owners.