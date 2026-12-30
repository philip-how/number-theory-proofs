# Quantitative latency and local packing for large reciprocal cofactor inheritance

December 30, 2026. A consequence of the independently checked [composite congruence-group order growth](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/congruence-group-effective-logarithmic-order-growth.md), with its explicitly named EffectiveSubspace input, and, qualitatively, the classical Corvaja–Zannier S-unit gcd theorem. This puts a height and spacing cost on actual reciprocal owner-erasure constructions. The signed reciprocal/cyclic determinant and qualitative common-gcd smallness were already proved in [the earlier reciprocal lattice note](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/reciprocal-signed-cyclic-lattice-depth-weights.md), §§1–3; the main addition here is the arbitrary varying-cofactor local packing in §2 and the explicit inheritance latency/spacing. It does not exclude isolated prime-square owners.

Fix coprime integers a,b≥2, hence multiplicatively independent, and ε∈{−1,+1}. Put A_r=|a^r+εb| and B_m=|b^m+εa| for positive odd integer indices. Exclude zero values (indeed none by coprimality) and bounded source r. Write L(x)=log_2 x/log_3 x for sufficiently large x. Fix κ>0 and consider ANY actual integer cofactor Q dividing both A_r and B_m with log Q≥κr. The cofactor may include valuation layers and need not be the full gcd or an independently chosen prime bank.

1. The first possible reciprocal index m is ≫_(a,b,κ) r L(r).
2. For fixed Q, its actual reciprocal indices m (odd) are separated by at least ≫_(a,b,κ) r² L(r).
3. Even when the inherited cofactors Q vary arbitrarily with m, in ANY interval of length c_(a,b,κ) r²L(r) there are O_(a,b,κ)(1) reciprocal indices m with log gcd(A_r,B_m)≥κr. Consequently their upper natural density is O_(a,b,κ)(1/[r² L(r)]), and the number in a window of length M is O_(a,b,κ)(1+M/[r²L(r)]). The lower latency 1 applies simultaneously.

These explicit iterated-log refinements use the named input of the linked proof. Unconditionally by the qualitative classical gcd theorem, one may replace L(r) throughout by some positive function L_0(r)→∞ (depending on the fixed bases and κ); no explicit rate is claimed there.

## 1. Group reduction and latency

Q is prime to ab because a,b are coprime. In (Z/Q)^× set x=a, y=−εb. Actual divisibility gives x^r=y and, since m is odd, y^m=x. Therefore D=|<x,y>| is the cyclic order of x, and D|rm−1 (the bounded case r=m=1 is immaterial). The verified composite-modulus extension of the linked congruence theorem gives
    D ≫_(a,b) (log Q)² L(log Q).
Its hypotheses are exactly fixed independent rational x,y, and modulus coprime to their supports; Q need not be squarefree or prime. Since log Q≥κr and the function z² L(z) is eventually increasing, D≫_(a,b,κ)r²L(r). Hence rm−1≥D gives 1. For any other reciprocal m' with the same Q, both y^m=x and y^m'=x hold; y generates the same subgroup because x=y^m, so D|m−m'. This proves 2, with no hypothesis that m,m' are least representatives.

## 2. Varying-cofactor packing

For distinct odd m,m', their full gcd Q' divides the difference of b powers and is prime to ab. Modulo Q', b^m=−εa=b^m', so the group <b,−εa> is cyclic with order dividing |m−m'|. The direct version of the same composite-modulus estimate implies
    log gcd(B_m,B_m') ≪_(a,b) sqrt(h/L(h)),    h=|m−m'|,
with a bounded convention for small h (and the case gcd 1 trivially allowed). Since h/L(h) is eventually increasing and L(c r²L(r))/L(r)→1 for every fixed c>0, choose c=c_(a,b,κ)>0 sufficiently small that for all sufficiently large source r and h≤c r² L(r) the last upper bound is ≤κ² r/(2C_0), where C_0 is fixed with log A_r≤C_0 r. We may take κ≤C_0 or else the entire matching condition is empty.

Consider any J candidate indices in an interval of that length, and Q_j=gcd(A_r,B_mj). Encode the divisors of A_r by the finite weighted universe {(p,v): p|A_r, 1≤v≤v_p(A_r)}, giving each layer weight log p. The layer set of Q_j has total weight log Q_j≥κr. Its intersection with the set of Q_i has total weight log gcd(Q_i,Q_j), at most log gcd(B_mi,B_mj)≤κ²r/(2C_0). Total universe weight is W=log A_r≤C_0 r. If n_u counts how many of the J sets include layer u, then weighted Cauchy–Schwarz gives
    J² κ² r² ≤ (Σ_u w_u n_u)²
        ≤ W Σ_u w_u n_u²
        ≤ C_0 r [J C_0 r + J(J−1) κ²r/(2C_0)].
It follows that J≤2 C_0²/κ², uniformly in the interval location, the cofactor choices, and the actual heights of the reciprocal indices. Partition into intervals of the asserted length to obtain 3. This controls rapid reciprocity even if one only wants to retain a fixed positive fraction of the source logarithmic mass, not every ordinary factor.


There is also an exact asymptotic packing count in smaller, still superlinear windows. Measure inheritance by a fixed fraction θ∈(0,1] of log A_r, rather than κr. If H_r=o(r²L(r)), then every such window has at most floor(1/θ) candidates for all sufficiently large r. Indeed pair intersections are o(r) uniformly by the same local gcd estimate; taking J=floor(1/θ)+1 sets would force their union weight to be at least Jθ log A_r−binom(J,2)o(r)>log A_r, impossible. For a fixed majority fraction θ>1/2, any two distinct candidates have common inherited layer weight at least (2θ−1)log A_r, so their separation is already ≫_(a,b,θ) r²L(r), without requiring identical inherited cofactors. The unconditional smaller-window version follows using the slow function from §3 instead of L.

## 3. Qualitative unconditional version

For completeness the classical qualitative replacement is that the cyclic or noncyclic group generated by fixed independent rational units modulo Q has D/(log Q)²→∞ as Q→∞. This follows from the rank-two lattice proof in the linked theorem with the Corvaja–Zannier S-unit gcd result (https://arxiv.org/abs/math/0311030, Proposition 2) in place of its effective input: if D≪g² with g=log Q, the two independent lattice minima both have lengths ≍g because the shortest is ≫g. The two corresponding rational units U,V ≡1 mod Q then both have logarithmic heights O(g), but common outside-support gcd of U−1,V−1 has log≥g. Classical CZ places them in finitely many translates of proper subtori for any such fixed positive gcd/height ratio. In a translate U^u V^v=γ with (u,v)≠(0,0), if γ≠1 then Q divides the numerator of γ−1, impossible for unbounded Q (denominators are fixed-support); if γ=1, the two independent lattice vectors forbid this identity. Thus D/g²→∞. Equivalently, the maximum log Q over supported Q with D≤h is o(sqrt h); the statement is uniform for fixed bases, as follows by a contrary sequence, with bounded Q harmless.

Choose L_0(r)→∞ sufficiently slowly that the maximum log Q over moduli with D≤r² L_0(r) is o(r), hence is at most min(κ,κ²/(2C_0))r/2 for all large r. Such a function exists by the uniform little-oh estimate (choose a growing sequence of finite constant multipliers and use increasing thresholds). Then a Q of log≥κr must have D>r²L_0(r), yielding latency and same-Q spacing as in §1; pairwise target gcds at gap at most r²L_0(r) have log≤κ²r/(2C_0), giving the same packing proof. This proves the qualitative unconditional version.

## 4. Fixed independent reciprocal cycles

For completeness there is also an explicit-rate refinement of the earlier qualitative cycle bound (the earlier reciprocal lattice note, §3). Fix k≥2 pairwise coprime independent positive integers a_1,...,a_k, and signs ε_i=±1. Suppose a common positive integer Q divides all actual shifted rows a_i^{r_i}+ε_i a_(i+1), cyclically a_(k+1)=a_1, with positive integers r_i and at least one r_i≥2. Q is prime to every a_i. Modulo Q each a_(i+1) is ±a_i^{r_i}. Thus all bases belong to <a_1,−1>, and substituting successively gives a_1^{Π_i r_i−1}=±1, whence the group generated by the k bases has size D≤4(Π_i r_i−1). (The factor 4 bounds the order of a_1 by 2(Π_i r_i−1) and allows a sign factor of 2.) With g=log Q, the rank-k composite congruence theorem gives
    Π_i r_i ≫_(bases,k) g^k L(g)^{k/2}
for large g. In particular if log Q≥κR and all r_i≤C R for fixed C, this is impossible eventually; at least one index exceeds ≫_(bases,k,κ) R sqrt(L(R)). This is an actual common-cofactor obstruction across the entire finite cycle, rather than an assumption about independent phases. It does not ensure that actual reciprocal constructions have common inherited mass, nor that every square-root owner is removed. No fixed-shift squarefree-infinitude conclusion follows.
