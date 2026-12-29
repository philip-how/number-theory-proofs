# Cubic reciprocity graph of every actual even +3 row

AI-assisted proof note, 29 December 2026. A true singleton is an actual row having exactly one repeated prime, whose depth is two. This is an exact row factorization constraint, not a generic square-owner exclusion or a resolution of Erdős #1102.

Let m≥1, A=4^m+3, E=Q(ω), ω=(-1+s)/2, s=√−3, η=2^m+s. Write A=∏p_i^{e_i}. Every p_i>3 splits in E and has a unique prime ideal dividing η, because η−barη=2s and Nη=A. E has class number one. Choose a generator π_i of that oriented prime, normalized π_i≡1 mod3 in O_E. This is unique: the six global units map bijectively to the six units of O_E/(3). Put a=1 if m odd, a=2 if m even, and u₀=−ω if m odd, ω² if m even. Reduction η=2^m+1+2ω mod3 shows η=u₀∏π_i^{e_i}.

For a p_i-local unit x, write χ_i(x)=log_ω (x/π_i)_3 ∈F₃ for the usual cubic residue symbol, reduced via the given orientation. Put b_i=(p_i−1)/3 mod3, c_i=χ_i(2), and define the matrix H by H_ij=χ_i(barπ_j), all i,j. Cubic reciprocity for generators ≡±1 mod3, and conjugation of ω, give for distinct i,j
    H_ij=−H_ji.                                           (1)

The diagonal also vanishes, in fact a pointwise identity for every primary Eisenstein prime:
    χ_i(Tr π_i)=0.                                        (2)
Write π=(t+v s)/2, t,v integral of common parity, t≠0 and 3∤t by primarity. If an odd rational r≠3 divides t, r∤v (otherwise r² divides 4p, impossible). Also r≠p, since t is a p-unit from πbarπ=p. At r, π reduces to (v/2)s. If r splits, its residues at conjugate primes differ by sign after conjugating, so the product of its two cubic symbols equals 1 (the sign −1 is a cube, and conjugation inverts μ₃). If r is inert, Frobenius over F_r sends π to −π, and π^((r²−1)/3)=(-1)^((r+1)/3)=1 since r≡5 mod6. Thus cubic reciprocity, also valid for the primary associates of rational r, implies (r/π)_3=1. For r=2 dividing t, v is even too, π∈Z[s] and π≡1 mod2 since Nπ=p odd and s≡1 mod2. Then (2/π)_3=(π/2)_3=1 by cubic reciprocity. Multiplicativity, including the sign of t, proves (2). Since barπ≡t modπ, the diagonal H_ii vanishes.

Conjugate η=u₀∏π_i^{e_i} and reduce at π_i. We have barη≡−2s and s≡−2^m. Also bar u₀^{-1}=u₀. Therefore the exact row identity is
    ∑_j e_j H_ij = (m+1)c_i+a b_i in F₃.                  (3)
No square-depth condition and no assumption on other factors is needed. Here χ_i(ω)=b_i, since ω is an evident root of unity. The diagonal zero is essential: the whole right side is the cubic character of the *actual cofactor* without the owner factor, even when e_i≥2.

Two global identities independently hold:
    ∑_i e_i c_i=−a,           ∑_i e_i b_i=m+1.            (4)
For the first, use cubic reciprocity (2 primary up to sign) and multiply (π_i/2)_3. In O_E/(2)=F₄ the cubic symbol is the residue itself. Since η≡s≡1 mod2 and ∏π_i^{e_i} =η/u₀, the aggregate is ω^(−a). For the second, p_i≡1 mod3, hence A≡1+3∑e_i b_i mod9, while A=4^m+3≡1+3(m+1) mod9. These identities are consistent with e^T H e=0, but are not assumed to derive the diagonal or individual rows.

Consequences:

(i) Every actual even row contains a rational prime p>3 such that 2 is not a cube mod p, with multiplicity not divisible by 3. Indeed ∑e_i c_i=−a≠0. Equivalently ord_p(2) has the full 3-primary part of p−1. This does not assert its multiplicity is one.

(ii) At a genuine h=2 owner p_i, put C_i=∏_{j≠i}barπ_j^{e_j} (the exact conjugate norm generator product). Then χ_i(C_i)=(m+1)c_i+a b_i. In particular if p_i≡1 mod9, 3 does not divide (m+1), and 2 is a noncube modulo p_i, then the actual cofactor has nontrivial cubic character, forcing some actual other prime q with (barπ_q/π_i)_3≠1 and multiplicity not divisible by3. At a true singleton every q exponent is one. More generally this conclusion holds exactly when the displayed source is nonzero. This cubic character is independent of global unit choices when p_i≡1 mod9 (all units cubes), and the [earlier p² source residue](dyadic-actual-own-row-cofactor-residue-order.md) has the same first-level cubic character.

(iii) If one row source d_i=(m+1)c_i+a b_i is nonzero and e_i≠0 mod3, then at least one *other* source d_j is nonzero and e_j≠0 mod3, since ∑e_i d_i=0. In particular at any singleton satisfying (ii), there must be another prime q with nonzero source, not necessarily the same q that gives the nonzero cross symbol. For p_i≡1mod9 with χ_i(2)≠0 and m≠2mod3, this demands some ordinary companion q with either q≠1mod9 or 2 noncube modulo q.

(iv) At a singleton p_i² owner, if 2c_i≠−a, then (4) forces some actual ordinary companion with noncube base 2. Likewise if 2b_i≠m+1, some ordinary companion is not 1 mod9. These constraints do not forbid the remaining source profiles.

The cubic reciprocity graph (1)–(3) is a real cross-prime compatibility condition (not just residue order for the full product), but it still allows arbitrary nontrivial companion rows. No unrestricted singleton exclusion follows.

## Exact actual singleton check

At m=23 (n=46), A=70368744177667=13²·416383101643, with q=416383101643 prime (trial division through ⌊√q⌋=645277 suffices; direct trial division passed). Oriented primary generators in (t+v s)/2 coordinates are (5,−3) at 13 and (−1141645,347457) at q. The oriented roots s are 6 mod13 and 416374713035 modq, respectively, and ω residues 9,208187356517. Modular exponentiation gives c=(2,1), b=(1,1), H=[[0,1],[2,0]], e=(2,1), d=(1,1). Thus H e=d, and the genuine ordinary companion at q has the nontrivial cubic character predicted by the p=13 square owner. The graph is already compatible with only one ordinary companion; it is not by itself a second-companion theorem. A separate exact trial-divisor and modular-symbol check of all m=1,…,20 also passed (76 ordered matrix entries, including diagonals).

## Effective fresh colored companions in every exponent residue mod6

This uses the nonzero exact aggregate ∑e_i c_i=−a from (4), rather than the skew graph alone.

For each residue r mod6, the table gives an explicitly ordinary anchor p₀, d₀=ord_{p₀}(4), and a compatible tame exponent m₀≡r mod6 satisfying 4^{m₀}≡−3 modp₀. The last column is q_{p₀}(2)=(2^{p₀−1}−1)/p₀ modp₀, nonzero.
    
    r     p₀    d₀     m₀    q_{p₀}(2)
    0     61    30     18       36
    1      7     3      1        2
    2     19     9      2        3
    3     67    33      3       10
    4      7     3      4        2
    5     13     6      5        3

Each p₀ has 2 noncubic modp₀; equivalently the 3-primary part of ord_{p₀}(4) is the full one in p₀−1 (the table is checked by elementary modular exponentiation). Write c₀≠0 for its fixed oriented cubic character of 2 on the compatible tame exponent class m≡m₀ mod d₀. Since p₀ is ordinary, a depth-h contact of 4^m+3 lifts uniquely modulo d₀ p₀^{h−1} at every h, and one of the p₀ lifts hits depth h+1. The congruence m≡m₀ mod d₀ and m≡r mod6 remains compatible at all depths since p₀ does not divide 6.

Fix any finite set S of colored primes (primes with 2 noncubic and p≡1 mod3), adjoining p₀ if necessary. Choose h≥2 greater than every v_{p₀}(ord_q(4)) for q∈S−{p₀}. Choose a positive exponent m* in the fixed residue mod6, in the anchor tame orientation class, with exact anchor depth h. At every q∈S−{p₀}, freeze the value E_q=v_q(4^{m*}+3) by requiring m≡m* mod ord_{q^{E_q+1}}(4). If E_q>0 this also freezes the *orientation* of q: 2^m modq must be held fixed, so use ord_{q^{E_q+1}}(2) instead. This has at most an additional factor 2 in the order and the same p₀-primary valuation bound. Let L be the lcm of these freezing periods and 6 and ord_{p₀}(2); the last factor freezes anchor orientation too. The anchor orientation modulus may impose a compatible parity stronger than d₀, so choose the starting m* and each contact in its fixed mod ord_{p₀}(2) class. Such a class exists by choosing m*≡m₀ mod ord_{p₀}(2), compatible with r. L has v_{p₀}(L)<h, and thus the frozen exponents are compatible with every deeper anchor contact j≥h. More explicitly the anchor exponent modulus at depth j for 4 is d₀ p₀^{j−1}; its prime-to-p₀ part is already compatible with L because m* is an anchor contact in that tame class, and the p₀-part of m* agrees with every deeper contact through p₀^{h−1}. Choose a class modulo lcm(L,d₀ p₀^j) giving exact depth j (among p₀ lifts of the depth-j class only one hits j+1; when j≥h the L restriction leaves all lifts available). This gives an infinite arithmetic progression of m≥1 for each exact j≥h on which all S−{p₀} valuations and orientations are frozen. Put
    B = ∑_{q∈S−{p₀}, E_q>0} E_q χ_q(2) mod3.
On the selected progression the aggregate from S is exactly B+j c₀. In precisely two of the three residues j mod3 this differs from −a, the fixed total weighted character (4). For every m in every such progression, some actual prime q outside S has 2 noncubic and exact multiplicity not divisible by3. It is an exact-once cofactor prime when that row happens to have only the designated repeated owner, but no singleton premise is used here. Thus there are infinitely many distinct colored actual companion primes on each residue m mod6, with this explicitly frozen cofactor component condition. For r=1,2,4,5, the companion also has 3 noncubic: the actual 4^m≡−3 modq gives χ_q(3)=2m χ_q(2)≠0. Hence both 2 and 3 have full 3-primary multiplicative order at that companion.

Quantitative all-integer version: given R≥2, let S consist of p₀ and all colored primes with ord_q(4)≤R (finite, since each divides some 4^d−1 for d≤R). Choose h=2+⌊log_{p₀} R⌋, so h satisfies the strict bound above. An exact-depth-h starting m* respecting all anchor orientation and mod6 conditions can be chosen with m*≪_r R: take a nonlifting class modulo lcm(6,ord_{p₀}(2),d₀ p₀^h). The freezing period L divides a fixed r-dependent constant times lcm(1,…,⌊R⌋)·∏_{q∈S−{p₀}} q^{E_q}. Indeed ord_q(2) divides 2 ord_q(4), and ord_{q^{E_q+1}}(2) divides ord_q(2) q^{E_q}, regardless of its actual Wieferich depth. The product divides 4^{m*}+3. Thus log L = O_r(R), by the elementary Chebyshev bound for log lcm(1,…,R). At least two of j=h,h+1,h+2 force an outside-S companion. The exact-depth-j progression has modulus ≪_r L p₀^j and therefore a positive representative m≤exp(O_r(R)). It supplies a colored actual prime q with ord_q(4)>R and q≤4^m+3, hence
    log log q ≪_r R.
This is an effective high-tame-order witness for each exponent residue mod6, occurring alongside the designated high-depth anchor. It does not prove q ordinary or repeated.

Prime-exponent version (qualitative): for residues r=1,5 mod6, take respectively p₀=7,13. Their first lifted tame classes are m=19 mod21 for p₀=7, and m=23 mod78 for p₀=13 (ord13(4)=6 and ord_{13²}(4)=78), so the high contact exponent is nonzero modp₀; the mod6 class is prime to6 and every prime dividing d₀ is 2 or3. Choose m* prime beyond every q∈S and ord_q(2), in an exact-depth-h compatible anchor class, by Dirichlet (the class is reduced). Then gcd(m*,L)=1, since all prime divisors of the freezing moduli divide either ord_q(2) or q (or fixed anchor/mod6 factors). Each exact-depth-j frozen progression above is reduced: m is coprime to L by construction, and coprime to p₀ because its depth-two exponent class is fixed and nonzero. Dirichlet then supplies infinitely many prime m in every selected progression. Thus the same fresh simultaneous noncube2/noncube3 companion theorem holds for infinitely many prime m≡r mod6, r=1,5, with controlled high anchor depth. No assertion that these m themselves are wholly squarefree rows; they deliberately carry the repeated anchor.

## Quantitative actual companion frequency through logarithmic tame rank

The pointwise freezing argument above gives only a very long progression per finite bank. One can instead prove a lower frequency bound:
For every r∈Z/6Z there are constants c_r,C_r>0 such that, for every sufficiently large real X and every R with C_r≤R≤c_r log X, at least c_r X/R integer exponents m∈[X,2X] with m≡r mod6 have an actual prime q outside the colored ord_q(4)≤R bank, with noncube 2 and v_q(4^m+3) not divisible by3. Each such m can be required to have exact anchor depth h or h+1, h=2+⌊log_{p₀}R⌋. In particular the fresh q is not the anchor. If r is coprime to3 then 3 also is noncubic modulo q. For every fixed sufficiently large R the same argument gives lower natural density ≫_r1/R. (As above, the anchor is deliberately repeated.)

Proof. Fix the table's anchor p₀, tame orientation m≡m₀ mod ord_{p₀}(2), and residue r. Let A_h be the resulting single congruence class imposing depth≥h at p₀ and these fixed tame conditions. Its modulus L_h=lcm(6,ord_{p₀}(2),d₀ p₀^{h−1}) is ≍_r R, with v_{p₀}(L_h)=h−1. Conditional on A_h, lifting the p₀-adic exponent two further digits gives exact depth h with relative proportion (p₀−1)/p₀ and exact depth h+1 with relative proportion (p₀−1)/p₀².

Let S_R be all colored primes q with d_q=ord_q(4)≤R, excluding p₀; maintaining the same statement when the anchor itself is in this bank is harmless. We need estimate their residue-profile contributions independently of the two high anchor digits. For each q with a tame contact, put s_q=v_q(4^{d_q}−1). The elementary cyclic-unit lifting formula gives these two possibilities:
- bounded contact, meaning the principal depth v_q((-3)^(q−1)−1) of −3 is smaller than s_q: every tame contact has a fixed depth <s_q (the derivative of the (q−1)-power map is a unit, or compare its two principal-unit depths);
- unbounded contact: for each k≥1, depth≥s_q+k is a single exponent class modulo d_q q^k. Away from this class, the exact depth of every tame contact is determined by m mod d_q q^k. This follows from ord_{q^{s_q+k}}(4)=d_q q^k and cyclicity of local units; the target belongs to the lifted group at all levels in the unbounded case.
When there is no tame contact all valuations are zero. The orientation of every prime in a tame contact is determined by m mod ord_q(2), which divides 2d_q.

For q∈S_R with q>Y, where Y=D_r R with D_r a sufficiently large fixed constant, approximate its weighted character by the value determined at tame level: zero on noncontacts, and χ_q(2) times the fixed bounded depth or s_q otherwise, with orientation determined by m mod 2d_q. This is exact except possibly on the single unbounded depth≥s_q+1 class modulo d_q q. For q≤Y, truncate at k_q=max(1,ceil(2 log R/log q)), and use the exact contribution off the unbounded depth≥s_q+k_q class; on that exceptional class use any function of m mod 2d_q q^{k_q}. This gives a capped profile with periodic modulus
    M=lcm(6,ord_{p₀}(2), 2d_q (q∈S_R), q^{k_q} (q∈S_R, q≤Y)).
The product of the small-prime powers has log at most 2π(Y)log R+θ(Y)=O_r(R) by elementary Chebyshev bounds. The lcm of tame moduli is at most a fixed constant times lcm(1,…,⌊2R⌋). Hence log M=O_r(R). Also v_{p₀}(M)≤h−2 because p₀∉S_R and d_q≤R.

At every fixed residue modulo M compatible with A_h, the capped contribution B' from S_R is fixed. The total capped contribution from S_R and anchor is B'+j c₀ at exact anchor depth j. It cannot equal −a at both j=h and j=h+1 since c₀≠0. The two high anchor digits have the exact uniform distributions above independently of the M residue: this is CRT since v_{p₀}(M)≤h−2. Thus the periodic set of mismatches with anchor depth h or h+1 has conditional relative density at least b_r=(p₀−1)/p₀² in A_h. Its period divides lcm(M,L_h,p₀^{h+1}), which is exp(O_r(R)). On [X,2X], discrepancy from the corresponding density times X is at most this period.

It remains to remove all approximation exceptions. An exceptional unbounded q-class modulo d_q q^k (k=1 for q>Y) meets A_h with conditional density at most gcd(L_h,d_q q^k)/(d_q q^k). Since the prime-to-p₀ part of L_h is fixed and q≠p₀, this is ≤C'_r p₀^{v_{p₀}(d_q)}/(d_q q^k) ≤C'_r/q^k. For q≤Y our k_q gives a total bound O_r(π(Y)/R²)=o(1). For q>Y use the sharper first bound. For any d≤R, every prime with d_q=d divides 4^d−1, so
    ∑_{q>Y, d_q=d} 1/q ≤ log(4^d−1)/(Y log Y) ≪ d/(Y logY).
Consequently the conditional total large-q exception bound is
    ≪_r (1/(Y logY)) ∑_{d≤R} p₀^{v_{p₀}(d)}
    ≪_r R log(2R)/(Y logY).
The final sum follows by grouping d by its p₀-valuation (each group contributes at most R, and there are O_r(log R) groups). Choose D_r large enough that this bound is <b_r/4; for sufficiently large R the small-q bound is also <b_r/4. The total conditional bad density is thus <b_r/2, uniformly in R. On a finite interval each single exceptional congruence and A_h intersection has at most one extra row above its natural-density estimate. The number of q∈S_R is O(R²): sum log q≤log∏_{d≤R}(4^d−1)=O(R²). Hence the finite-interval bad count is ≤ (b_r/2) X/L_h + O(R²). Subtracting it from the periodic mismatch count leaves at least
    (b_r/2) X/L_h − exp(O_r(R)) − O(R²)
actual rows with correctly evaluated S_R contributions. If R≤c_r log X with c_r sufficiently small, the errors are o_r(X/R), and the main term is ≫_r X/R. On each surviving row the aggregate from S_R∪{p₀} differs from (4), so a fresh actual colored q outside it with v_q not divisible by3 must occur. Since q is outside the ord_q(4)≤R bank, its tame order exceeds R. The actual relation χ_q(3)=2mχ_q(2) gives the additional noncube3 statement for coprime r. For fixed R send X to infinity to obtain the asserted natural-density lower bound.

This is a frequency theorem for genuine companions of the actual repeated anchor, not an upper bound on arbitrary square contacts; no fixed-shift squarefree-infinitude assertion follows.
