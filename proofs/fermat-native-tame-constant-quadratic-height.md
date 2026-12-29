# Fourth-height tame invisibility and quadratic prime-rank obstruction

29 December 2026. AI-assisted arithmetic profile theorem; no priority claim. This sharpens the [oriented residue clique bounds](fermat-oriented-native-moment-clique-obstruction.md). No assertion of generic square-owner exclusion.

Let r>3 be prime, p a native prime with ord_p(2)=2r, p=1+2rt. Put η=2^(-2) mod p, H=<η>, χ(u)=u^((p−1)/r), Γ=ker χ, n=|Γ|=(p−1)/r. Define e(z) by χ(1−η^z)=η^e(z) for z∈F_r^×; F(z)=e(z)−tz is even. Let λ(u)∈F_r be the exponent in χ(u)=η^λ(u); λ(2)=−t. All expressions in r-exponents are modulo r.

**Theorem 1.** If F is constant (equivalently all nonconstant even moments vanish), then t=0 mod r and F=0. In that event
    p ≫ r^4/(log(2r))^(3/2).
This is unconditional with absolute implied constant.

**Theorem 2.** If F(z)=d+A z² (equivalently all even moments except possibly index 2 vanish), then d=A=2t/3. In particular if t=0 mod r then F is identically zero and Theorem 1 applies. In every quadratic case,
    p ≫ r^(17/5)/(log(2r))^(4/5).
This is unconditional; it is independent of any conjecture or the newer preprint's 7/2 bound.

## Exact base-2 anchor constraints

At z=1, 1−η=3/4, so e(1)=λ(3)+2t and F(1)=λ(3)+t. At z=−1/2=(r−1)/2, η^z=−2 follows from 2^r=−1, so e(−1/2)=λ(3) and F(1/2)=λ(3)+t/2. Hence
    F(1)−F(1/2)=t/2.
Similarly η^(−3/2)=−8, so e(−3/2)=2λ(3), since 1+8=9. By evenness,
    F(3/2)−2F(1/2)=t/2.
The exact identity F(3/2)=F(1)+F(1/2) follows. It remains valid for r=5 even though two anchor arguments then differ only by sign.

A constant F=d forces t=0 from the first relation and d=0 from the second. If F=d+A z², the first gives 3A/4=t/2, or A=2t/3; the second yields −d+7A/4=t/2, hence d=2t/3. This derives the constraints for actual base 2 without hypothesizing an index divisibility or an artificial lifted base.

## Fourth-height constant-profile bound

Now t=0 in F_r and F=0, so χ(η)=1 and χ(1−h)=1 for every h∈H−{1}. Thus D=(1−H)\{0} lies in Γ. For distinct a,b∈H−{1}, u=(1−a)/(1−b) lies in Γ and 1−u=(a−b)/(1−b) also lies in Γ, because a−b=b(a/b−1), with χ(−1)=χ(b)=1 and χ(1−a/b)=1. Consequently D/D⊂{1}∪(Γ∩(1−Γ)).

Macourt–Shkredov–Shparlinski, Canadian J. Math. 70 (2018), 1319–1338, Corollary 4.1, [DOI](https://doi.org/10.4153/CJM-2017-044-2), gives E^×(H−1)≪r^4/p+r²log(2r) (zero factors may be omitted; the nonzero energy is at most that bound). By Cauchy–Schwarz,
    |D/D| ≫ min(p,r²/log(2r)).
The earlier Hanson–Petridis clique theorem gives p≥1+r³ here, since H+H⊂Γ, using χ(1+h)=χ((1−h²)/(1−h))=1 for h≠1 and χ(2)=1. So the minimum is r²/log(2r).

If p≥r^4 the assertion is immediate. Otherwise n=(p−1)/r has n^4<p³. The one-shift intersection estimate of Heath-Brown and Konyagin, Q. J. Math. 51 (2000) 221–235, Lemma 5 with T=1, [DOI](https://doi.org/10.1093/qjmath/51.2.221), then gives |Γ∩(1−Γ)|≪n^(2/3). Combine to obtain r²/log(2r)≪n^(2/3) and p≫r^4/log^(3/2)(2r). The bound for small r is absorbed into the absolute constant.

## Quadratic-profile unconditional improvement

Use the same second Möbius clique from the previous note:
    X_a=η^a/(1−η^a)²,
with one representative from each ± pair a∈F_r^×. Its size m=(r−1)/2 follows from the exact difference factorization
    X_a−X_b=(η^a−η^b)(1−η^(a+b))/[(1−η^a)²(1−η^b)²].
For distinct representatives the character log of the difference is F(a−b)+F(a+b)−2F(a)−2F(b)=−2d. Thus A0={X_a} satisfies A0−A0⊂ξΓ∪{0} for a fixed ξ≠0.

Again assume p<r^4, as otherwise the conclusion follows directly; n^4<p³. Hanson–Petridis gives m(m−1)≤n, so p≥1+r m(m−1) and m^3≤p² log(2m). Define the pinned-at-infinity ratio set R[A0]={(b−a)/(c−a): a,b,c∈A0,c≠a}. The clique gives R⊂Γ∪{0}, and the identity R=1−R means |R|≪n^(2/3) by the one-shift intersection bound. In particular |R|≪p^(1/2)<p^(2/3) for large p.

Murphy–Petridis–Roche-Newton–Rudnev–Shkredov, Mathematika (2019), [arXiv:1702.01003v5](https://arxiv.org/abs/1702.01003v5), equation (38) in the proof of Theorem 6, gives |R|≫ m^(8/5)/log^(8/15)(2m) under the above size conditions m³≤p²log(2m) and |R|≤p^(2/3). (This uses the proof's equation (37), not the typographical reversed power comparison in the statement of the proof of Theorem 16.) Hence n≫m^(12/5)/log^(4/5)(2m); multiplying by r yields Theorem 2. Equivalently it is the first case of their Theorem 16 applied to this exact clique, with logarithmic loss tracked.

## Actual sole owner application

For M=(2^r+1)/3 and a genuine factorization M=p^h C with sole repeated native p, 2≤h<r, and C squarefree, the residual oriented even moments R_i=h S_i(p) are those obtained by subtracting the C contributions from the deterministic full vector in the linked identity. If all R_i=0 then F=0 and the stronger quartic-height bound applies. If every R_i except possibly R_2 vanishes then F=d+A z² necessarily has d=A=2t/3. Since S_2(p)=−A, this forces R_2=−2ht/3. All equations are in F_r. Actual depth h<r follows from p≥2r+1 and p^h≤2^r+1. The residual profile is not a consequence of having a single repeated owner; arbitrary actual cofactors are not controlled by these bounds.
