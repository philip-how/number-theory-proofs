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
