# A rank-k logarithmic contact-count obstruction for multivariate rational powers

AI-assisted proof, 29 December 2026. Independently internally checked. This extends the [rank-one base contact theorem](two-variable-artin-general-rational-contact-count.md) from a single base to an arbitrary fixed finite-rank rational subgroup. It uses an independent multidimensional prime-coordinate lattice sieve; no higher-rank Artin density hypothesis, GRH or Wieferich bound is assumed. The ordinary-source corollary is explicitly conditional. No fixed one-variable squarefree-infinitude theorem or priority claim is made.

## Statement

Fix k≥1 and multiplicatively independent nonzero rationals (a_1,…,a_k,b). Write (a^n=∏_{i=1}^k a_i^{n_i}). Fix a coset (z+L) in (Z^k) of a finite-index subgroup (L≤Z^k), index (D). Exclude primes dividing (2D) and any numerator or denominator of any generator or target. Let (S_L) be the set of actual remaining primes (p) for which (b mod  p∈ a^z a^L mod  p). This is exactly contact compatibility with the prescribed integer exponent coset, not merely a quotient-order condition.

For (p∈ S_L), put (D_p=|⟨ a_1,…,a_k mod  p⟩|), (t_p=log p), (d=k+1), and define the true congruence lattice

    Λ_p={(n,r)∈Z^k×Z : a^n=b^r mod p},
    ℓ_p=min_{v∈Λ_p minus {0}} ||v||_∞.

Its determinant is (D_p), and its last-coordinate projection is all of (Z). Put (N(t)=#{p∈ S_L:t_p≤ t}), (L_*(x)=max(1,log^*x)), where log-star uses successive base-two logs to reach ≤2.

**Theorem.** Unconditionally,
    
    Σ_{p∈S_L} 1/(ℓ_p^d L_*(ℓ_p))=∞,
    Σ_{p∈S_L} 1/(t_p^d L_*(t_p))=∞.                (1)

Consequently, for every fixed j≥1 and η>0,

    N(t) is not O(t^d/G_j(t)),
    G_j(t)=(∏_{i=1}^{j−1} log_i t)(log_j t)^(1+η). (2)

In particular `limsup log N(t)/log t≥k+1`. Moreover, either

    limsup N(t) log t / t^d >0

or both

    Σ_{p∈S_L}1/(D_p L_*(ℓ_p))=∞,
    Σ_{p∈S_L}1/(D_p L_*(D_p))=∞.                   (3)

These are height-limsup and weighted-mass obstructions for genuine subgroup contacts, not all-height lower bounds or bounds for the first (N) terms in a one-dimensional orbit.

**Conditional ordinary-source corollary.** Call (p) common-Wieferich for the generators if (a_i^{p-1}≡1 mod p^2) for all i. A global upper count on these primes of any excluded shape (2), or convergence of their sum `Σ 1/[(log p)^d L_*(log p)]`, suffices for infinitely many genuine (S_L) contacts at which some generator is ordinary. For every finite target menu individually multiplicatively independent of the fixed generators, arbitrary finite exact positive depths, and any initial finite-index exponent coset, these ordinary sources then give a single refined finite-index exponent coset with simultaneous exact depths at distinct primes. No global common-Wieferich upper bound is claimed.

## 1. Actual prime-multiplier grid and frozen demand

Write (a_i=A_i/B_i) and (b=u/v) in reduced rational form with positive denominators, signed nonzero numerators. For each finite coefficient-support prime q compare the two linear forms in (n_1,…,n_k,r) giving valuations of ((∏ A_i^{n_i})v^r) and ((∏ B_i^{n_i})u^r). Their difference is not identically zero at a support prime. Choose fixed nonempty positive open coordinate intervals inside (0<n_i/T<1/3), (1/2<r/T<1), sufficiently small that every difference has fixed nonzero sign over the closed product box. Such a choice avoids finitely many proper real hyperplanes. Take integer (n) in this scaled box and in (z+L), and positive prime (r) in its chosen scaled interval with (r≡1 mod D). By the classical prime number theorem for arithmetic progressions, the actual grid has size ≫ (T^d/log T) (using also the elementary finite-index lattice count). All (n_i,r≤ T).

For each coefficient prime select its consistently lower linear form. Their product gives a fixed monomial (C_1^{n_1}… C_k^{n_k}E^r) dividing the nonzero integer numerator difference exactly at the coefficient primes, where (C_i,E) are positive integers supported there. Thus

    F'=[(∏A_i^{n_i})v^r−(∏B_i^{n_i})u^r]/[(∏C_i^{n_i})E^r]

is nonzero, integral and coefficient-coprime. The rational ratios below are well-defined and units at every sufficiently large (r). For every prime (p|F'), (a^n=b^r mod p). If (p∤2D) and (b∈Γ_p=⟨ a_i⟩), reduction in (Γ_p/a^L), a quotient of (Z^k/L), shows (b∈ a^z a^L): its exponent divides D, so (b^r=b) in that quotient. For any remaining p∤2D outside S_L, (b∉Γ_p) and its nontrivial coset in (F_p^*/Γ_p) has exact order the prime r; then (p≡1 mod r). Put (P_0={p:p|2D  and coefficient-free }). Let V denote the exact prime-power part of |F'| supported in (P_0∪ S_L). Fermat gives

    V ≡ ± [(v/E)∏(A_i/C_i)^{n_i}−(u/E)∏(B_i/C_i)^{n_i}] mod r.   (4)

For almost all grid primes r, `ord_r(a_1)>sqrt(T)/(log T)^2`, since each exceptional r contributes log r≍log T to the log of the product of the nonzero numerators (A_1^j-B_1^j) for (j≤sqrt(T)/(log T)^2), hence there are O(T/(log T)^5) such r. Fix such r and all (n_i) except (n_1). The right side (before sign) in (4) is (U A'^{n_1}-V' B'^{n_1}) with (U,V') nonzero in `F_r` and (A'/B'=a_1). For any prescribed residue value its number M of hits in the (n_1) interval is (O(T^{3/4}log T)), uniformly in the remaining variables and coefficients. Indeed two hits gap (1≤j≤T^{1/4}) are linear equations in (A'^{n_1},B'^{n_1}) with determinant nonzero since (a_1^j≠1); they specify their unit ratio, hence at most (O(sqrt(T) (log T)^2)) first coordinates per gap. Cauchy's lower bound for pairs in consecutive blocks of length `floor(T^1/4)` gives (≫ M^2/T^{3/4}-O(M)) such pairs; comparison proves the estimate. Thus any residue menu of size (O(T^{1/5})) contributes (o(T)) first coordinates per remaining tuple, hence (o(T^d/log T)) total grid hits.

For fixed sufficiently small (c_0>0), freeze

    Z=floor(c_0 sqrt(log T/loglog T)),   P_T=P_0∪{p∈S_L:D_p≤Z}.

Write (e_p=ord_p(a_1)≤D_p), (w_p=v_p(a_1^{e_p}-1)) for odd p; for coefficient-free p=2 set (w_2=v_2(a_1^2-1)). Fixed (P_0) causes (O(1)) extra constants. Since (a_1) is no root of unity,

    Σ_{p∈P_T} w_p log p≪∑_{j≤Z} log|A_1^j−B_1^j|+O(1)≪Z²,
    #P_T≪Z².

Cap (v_p(F')≤w_p+⌈4loglog T/log p⌉=:H_p). Holding r and all other exponents fixed, a violation restricts (n_1) to one residue modulo `ord_{p^(H_p+1)}(a_1)≥(log T)^4`, or no class. This follows from the unit-group order lifting formula at odd p and from the same formula for (a_1^2) at p=2. Hence violations among the unrestricted (n_1≤T) number at most (O(Z²(T/log^4T+1))=o(T)), uniformly in the other grid variables. On nonviolating pairs the entire frozen product has logarithm

    Σ H_p log p≪Z² loglog T≤(1/5)log T

for small fixed (c_0). If no unfrozen S_L prime occurs then (V≤T^{1/5}). By (4) and the menu estimate this happens on only o(grid) pairs. Therefore almost every genuine grid pair requires a true S_L owner with (D_p>Z). No stabilization of actual contact depths, no global prime count and no sparsity assumption is used here.

## 2. Multidimensional prime-coordinate sieve

Let Λ⊂Z^d be a full-rank lattice with last-coordinate projection all Z, successive minima (1≤λ_1≤…≤λ_d) for the sup norm, and determinant Δ. Any nonzero vector in the grid box lies in `[-T,T]^d`, so its lattices satisfy (λ_1≤T). Standard Minkowski's second theorem gives `Δ≍_d∏λ_i`. There is a basis (v_i) with (||v_i||≪_d λ_i): choose independent vectors (u_i) of successive-minimum length; the saturated lattice in the span of the first i has rank i and quotient by the previous saturated lattice infinite cyclic. Choose a generator representative (v_i), and express it as (u_i/m_i+Σ_{j<i}c_j v_j) for a nonzero integer (m_i); by subtracting basis vectors arrange (|c_j|≤1/2), giving the asserted norm inductively. The dual basis satisfies (||v_i^*||≪_d1/λ_i), by the cofactor determinant bound `∏_{j≠i}λ_j/Δ`. Every lattice point of the sup box has coordinates (c_i∈Z) within intervals of lengths (J_i≍_d1+T/λ_i). Thus raw packing gives

    #hits≪∏(1+T/λ_i)≪T^d/Δ+(T/λ_1)^(d−1).               (5)

The last inequality expands the product; each proper factor subset contributes at most ((T/λ_1)^{d−1}) since (T/λ_1≥1).

If (λ_d>sqrt{Tλ_1}), the direct product bound gives

    #hits≪(T/λ_1)^d sqrt(λ_1/T).                            (6)

Indeed (1+T/λ_d≤1+sqrt{T/λ_1}≪sqrt{T/λ_1}), and the other factors are ≪(T/λ_1).

If (λ_d≤sqrt{Tλ_1}) and (T/λ_1→∞), all basis lengths are short, (J_{min}≳sqrt{T/λ_1}), and the coordinate box volume (V_0=∏ J_i≍ T^d/Δ). The last lattice coordinate is the integer linear form `R(c)=∑m_i c_i`, with `gcd(m_1,…,m_d)=1` by the projection hypothesis. For every squarefree (q≤J_{min}), its zero condition modulo q occupies exactly (q^{d−1}) residue vectors modulo q. Counting each vector in the rectangular coordinate box gives

    #{c:R(c)≡0 mod q}=V_0/q+O_d(V_0/J_min),                 (7)

because all (J_i/q≥1). This is valid even when some individual coefficients vanish.

For clarity a short Selberg upper-sieve proof gives the uniform saving. Use real weights `ξ_e` supported on squarefree (e≤z_0=⌊ J_{min}^{1/8}⌋) with `ξ_1=1`. Every actual prime (R(c)∈[T/2,T]) (or a fixed positive scaled prime interval) exceeds (z_0) for large T, since (J_{min}≪T). Its squared sieve sum `(∑_{e|R(c)} ξ_e)^2` equals 1. Expand over all box points using (7) for ([e,f]≤z_0²≤J_{min}). Main term (V_0Σ ξ_e ξ_f/[e,f]) and error (O(V_0/J_{min}(Σ|ξ_e|)^2)). Set

    G=Σ_{e≤z_0, e squarefree} 1/φ(e),  y_r=μ(r)/(φ(r)G)
    ξ_e=e Σ_{r:e|r≤z_0} μ(r/e)y_r,

all sums squarefree. Inversion gives `ξ_1=1`; the gcd identity writes the quadratic form as (Σ_r φ(r)y_r²=1/G). Also (|ξ_e|≤e/φ(e)≤e) since the remaining reciprocal-φ sum is ≤G. Elementary squarefree density lower bound (#{m≤x:μ²(m)=1}≥x(1−Σ_{j≥2}j^{-2})−1) gives (G≫log z_0) by partial summation. Thus error (O(V_0 z_0^4/J_{min})=O(V_0 J_{min}^{-1/2})) is absorbed, yielding the sought uniform bound

    #prime hits≪ V_0/log J_min≪T^d/[Δ log(T/λ_1)].         (8)

This replaces the special two-dimensional primitive-line sieve by a single full-basis coefficient-box sieve. Its complementary large-last-minimum case is paid for by (6), rather than requiring distribution of lattice orientations.

Apply to Λ_p: determinant (D_p) because the image of (a^n b^{-r}) is Γ_p, and last-coordinate projection onto Z because (b∈ Γ_p). Independence makes every nonzero shortest relation numerator nonzero; hence (t_p≪ℓ_p) and (D_p≫ℓ_p^d). Also the universal inventory

    #{p∈S_L:ℓ_p<L_0}≪L_0^(d+1)                          (9)

follows by multiplying all nonzero relation numerators in the fixed d-dimensional integer cube of side (2L_0+1), each of logheight (O(L_0)). These bounds do not use any contact-count assumption.

## 3. Tower-scale shortest mass demand

Fix a sufficiently large integer H, put (L_0=2^{H/(4(d+1))}), (L_1=2^{3·2^{2H}}), and let

    B_H=Σ_{p∈S_L,L_0≤ℓ_p≤L_1} ℓ_p^(−d).

We show (B_H≫1) uniformly for all sufficiently large H. Suppose (B_H≤δ), to be chosen sufficiently small. For integers (h∈[H,2H]) set (M=2^h); choose (J∈[M,2M]), (T=2^J) below. Then (Z≫2^{H/2}/sqrt H), every grid hitter has (ℓ_p≤T≤L_1), and (9) implies

    Σ_{p unfrozen,ℓ_p<L_0}1/D_p≪L_0^(d+1)/Z=o(1).

For the other actual hitters (D_p≫ℓ_p^d), so their reciprocal determinant mass ≤(Cδ).

Take a fixed (B>4). **Long** (ℓ_p≥T/(log T)^B): use raw packing (O((T/ℓ_p)^d)). **Short** (ℓ_p<T^{3/4}) with last minimum (λ_d≤sqrt{T ℓ_p}): use (8) and logarithm ≫log T, total (O((δ+o(1))T^d/log T)). **Other** (ℓ_p<T/(log T)^B) with (λ_d>sqrt{Tℓ_p}): by (6), on dyadic lengths (ℓ_p∈(2^{-i-1}T,2^{-i}T]), the number of middle primes (between L_0,L_1) is at most (δ(2^{-i}T)^d), and each hit bound ≪(2^{di-i/2}). Thus all such dyadic bands sum at most (O(δ T^d (log T)^{-B/2})=o(T^d/log T)). Primes with (ℓ_p<L_0) in these bands number (O(L_0^{d+1})) by (9); each costs ≪(T^{d-1/2}) by (6) since (ℓ_p≥1). Their total also o(grid). **Medium** remaining short-basis (T^{3/4}≤ℓ_p<T/(log T)^B): use (8).

For each dyadic index (j), set (f_j=Σ_{p:L_0≤ℓ_p≤L_1,,2^{j-1}<ℓ_p≤2^j}ℓ_p^{-d}). Their total ≤δ. The long and medium costs together are (O(T^d A_J)), where for sufficiently large fixed constant C (absorbing harmless bounded endpoint shifts)

    A_J=Σ_{0≤i≤C log J} f_{J-i} + Σ_{1≤i≤J/4+O(1)} f_{J-i}/i.

Indeed a long-band count multiplied by raw cost is bounded by (O(T^d f_{J-i})), while for medium (1/D_p≤O(ℓ_p^{-d})) and logarithmic saving ≍i. All long/medium lengths lie in the middle interval for the tower parameters. For (J∈[M,2M]), contributing indices lie in ([M/2,3M]), and each f_j has total weight (O(log M)) across all J in both sums. Put (G_h=Σ_{M/2≤j≤3M}f_j). Then

    Σ_{J=M}^{2M} A_J ≪ (log M)G_h,  Σ_{h=H}^{2H} G_h ≪ δ

by bounded overlap. Since `Σ_{h=H}^{2H}1/h≫1`, one h has `h G_h≪δ`; choosing one J in its range by averaging gives `J A_J≪δ`. Thus at this T all unfrozen hitters together cover ≤(C'δ T^d/log T+o(T^d/log T)). Choose δ small relative to the fixed positive grid-density constant. This contradicts §1's demand. Hence (B_H≫1).

Select (H_{j+1}=⌈ 30(d+1)2^{2H_j}⌉) recursively from a sufficiently large initial H. Then (H_{j+1}/(4(d+1))>3·2^{2H_j}), so the intervals `[2^(H_j/(4(d+1))),2^(3·2^(2H_j))]` are disjoint. Their upper endpoint log-stars grow at most linearly in j by the recursion. Each interval supplies constant mass to `Σ ℓ_p^(−d)` and ≫1/j to the first weighted sum in (1), proving divergence. Since (t_p≪ℓ_p), the second follows. A count (N(t)=O(t^d/G_j(t))) yields convergence even of the unweighted height sum by partial summation, since `∫dt/(tG_j(t))<∞`. This proves (2).

## 4. Stricter actual order-mass/count dichotomy

Assume now (N(t)=o(t^d/log t)). Repeat §3 with (B_H=Σ_{p:L_0≤ℓ_p≤L_1}1/D_p≤δ) and (f_j=Σ1/D_p) in the same dyadic bands. The small unfrozen ℓ reciprocal determinant estimate (9) is identical. Short-basis short lengths are bounded by (O((δ+o(1))T^d/log T)) via (8).

For all deficient-last-minimum short lengths (ℓ_p<T/(log T)^B), the count assumption implies (#{ℓ_p≤x}≤N(Cx)=O(x^d)) uniformly for x≥1 (because (t_p≪ℓ_p)). Thus (6) and geometric summation give o(grid), independent of (B_H). For long lengths (ℓ_p≥T/(log T)^B), use (5). The (T^d/D_p) terms again sum into (A_J)'s first sum. The remaining lower-dimensional term in a dyadic band with (ℓ_p≍ T2^{-i}) is bounded by

    O(2^{(d−1)i}) N(C T 2^(−i)) = o(T^d 2^(−i)/log T),

uniformly for (0≤i≤O(loglog T)), from the stated little-o count and (log(T2^{-i})≍log T). Summing geometrically gives o(grid). Medium short-basis lengths have prime sieve bound (8) and the same (A_J) second sum. The tower argument now proves (B_H≫1) for the actual determinant mass, and divergence of `Σ 1/(D_p L_*(ℓ_p))`. Since (D_p≤p−1≤exp(Cℓ_p)), the weight (L_*(D_p)≤L_*(ℓ_p)+O(1)). This proves (3). The result does not require a higher-dimensional primitive packing identity.

## 5. Exact ordinary lifts and multiple shifts under the global count hypothesis

If the ordinary-source bank were finite, deleting it would leave only common-Wieferich primes, which would still satisfy the unconditional divergent sum (1) and count obstruction (2). Either hypothesized global sparseness therefore contradicts finiteness. At a genuine ordinary-source p, choose (n_0∈ z+L) with (a^{n_0}≡b mod p), and an index i with (v_p(a_i^{p-1}-1)=1). Since (DZ^k⊆ L), replacing (n_0) by (n_0+t D D_p e_i) retains the coset and tame contact. Here p divides neither D nor D_p, so the factor (a_i^{D D_p}) generates principal units at every finite p-adic level. LTE or induction modulo (p^e) yields, for any prescribed e≥1, a unique class of t modulo (p^{e-1}) with depth at least e and exactly p−1 of its p mod-(p^e) lifts attaining exact depth e (for e=1 the class is unrestricted before the mod-p choice). Thus some exponent vector in the original coset attains exact depth e. Perturb it by a finite-index sublattice (e.g. multiples of (D D_p p^eZ^k)) to preserve that exact depth. Repeat on the refined coset with a fresh ordinary-source prime for each fixed target; the theorem applies to every such coset, and previous primes can be avoided. No actual sparseness bound or one-variable squarefree conclusion is established.
