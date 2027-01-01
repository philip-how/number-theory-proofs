# Arbitrary rational Pell near-square approximants: improved balanced denominator and quotient corridor

1 January 2027. AI-assisted proof note. Companion to the [integer near-square refinement](shifted-dyadic-near-square-balanced-denominator-sharpening.md). The published proof proofs/shifted-dyadic-actual-rational-pell-approximation.md already treats arbitrary primitive approximants; the new exact denominators extend there as follows, with a substantially larger cofactor-size/continued-fraction quotient corridor. This is an actual entire-cofactor constraint, not a general owner exclusion.

## 1. Rational criterion

Fix nonzero odd integer c and actual positive integers z>1, M with 2^n+c=z² M. Put e=n mod2, X=2^((n+e)/2), D=2^e M, N=−2^e c, so X²−D z²=N and gcd(X,z)=1. Let u,v>0 be coprime integers, a primitive rational approximant to √D. Write

    B=Dv²−u²≠0, b=|B|≤u²/2,
    λ=u+v√D, L=λ/√b, E=λ²/b, α=X+z√D,
    q=floor(log_L(α/√|N|)), k=floor(q/2),
    q0=b/gcd(b,2u), d0=b/gcd(b,4u²),
    Q_j=1 if j=0, otherwise q0 d0^(j−1).

Assume D nonsquare (the exceptional square case bounds X≤|N| by integer factorization of X²−D z²=N, hence is harmless for the large-n result). If ANY of

    (A) q even, u>20 v² |N| Q_k²;
    (B) q odd, u>20 b v² |N| Q_k²;
    (C) u>20 v² |N| Q_{ceil(q/2)}²

holds, then for c>0 the sole possibility is the trivial exact actual ratio (u,v)=(X,z), B=−N. For c<0 the same trivial ratio is possible (B=−N), or else e=0, −c=s² is an odd square, σ=sgn B, and there is the exact even-orbit decomposition

    v|z, w=z/v, X−σs=u w, b=2s u/w, w|u, gcd(v,w)=1,
    w²|X−σs, v²|X+σs.

For prime z either v=1 or v=z, so the original square lies in a half-index limb (the orientation now need not be exclusively the selected one). The old stricter inequality yielded an additional lower bound for w and forced v=1; it is NOT transferred to the improved criteria. In particular this is not an assertion that the old negative-branch parameter bound still holds.

The generic uniform sufficient inequality is

    u>20 v²|N| b^q,                                     (D)

since Q_j≤b^j. The exact criterion (C) also gives all-height structured profiles whenever b|4u² and u>20 v²|N| (b/gcd(b,2u))², or b|2u and u>20 v²|N|.

## 2. Norm proof and exact branches

The proof of the integer refinement transfers, with the following explicit changes. Norm λ=−B and Norm E=1. Coefficients of E^±1 in basis 1,√D are (2u²+B)/b and ±2uv/b. By gcd(u,v)=1, gcd(b,2u²,2uv)=gcd(b,2u), so their denominator divides q0. The trace denominator is d0 as before, hence powers E^±j have denominator Q_j by the monic trace recurrence.

In the original half-open normalization use α_*=α E^-k when q even, or α_*=α λ E^-(k+1) when q odd. Since λE^-1=−sgn(B) barλ is integral in Z[√D], the denominator divides Q_k in BOTH states. Norm N_* is respectively N or −BN, and 1≤α_*/√|N_*|<L. Write α_*=x_*+z_*√D. The inequality v√D≥u/√2 gives

    |z_*|≤√|N_*|(L+1)/(2√D)<3v√(|N_*|/b).

Thus the exact equation

    (vQ_k x_*)²−(uQ_k z_*)²=Q_k²(B z_*²+v² N_*)

has right side of absolute <10 v²|N_*|Q_k². If z_*≠0, its second square has integer root at least u. Under (A) or (B) the norm gap forces v x_*=u z_* (coordinates nonnegative); but this λ-line has normalized value L and is excluded. Hence α_* is rational.

For balanced normalization use η=α E^-j, j=ceil(q/2), with L^-1≤η/√|N|<L and norm N. Its two embeddings have abs≤L√|N|, so |z_*|<3v√(|N|/b) and the same square gap forces z_*=0 or |v x_*|=u|z_*| under (C). The upper λ-line boundary is forbidden; the possible lower one gives η=s_0 b/λ with s_0=√(|N|/b) positive rational and α=s_0 λ E^{j−1}; the rational state gives α=√N E^j. Thus the exact two original orbits recur, independent of the particular normalization.

The orbit elimination is identical to §§3–4 of the published rational Pell approximation proof. Briefly, in an odd orbit α=s_0 λ E^a, a≥0, a=0 yields (X,z)=s_0(u,v), hence s_0=1 by both coprimalities. If a≥1, set m=2a+1. At each odd l|c, if l∤b then s_0 positive valuation contradicts X a power of 2; otherwise the original norm equation gives D,z units at l and Dv²≡u², gcd(u,v)=1 makes u,v units. The rational numerator of λ^m is congruent to 2^(m−1)u^m, so v_l(|c|)=m v_l(b). The square condition on s_0 gives |c|=C_0^m and b=2^{e+2t} C_0 R² for t integer, R odd. Substituting V=u/(2^t R), the trace equation has leading and constant powers of two, giving V=2^r by rational root theorem. From b≤u²/2, 2r>e; unique smallest valuation of final trace term forces X=V, but the same positive term exceeds V. Contradiction. This proves positive c only has the exact trivial ratio, and excludes all other odd orbits for negative c.

In an even orbit α=√N E^a, N=s² positive square so c<0,e=0. As in published §4, writing Y=2u²/b+σ, the trace Chebyshev polynomial C_a(Y)=X/s forces a=1: even a is excluded by parity of X/s+1=2C_{a/2}²; odd a>1 by rational-root and unique minimum 2-adic term in its trace. Then X=s(2u²/b+σ), z=2suv/b, giving v(X−σs)=uz. Since gcd(u,v)=1, v|z. Put w=z/v, so X−σs=u w and b=2s u/w. From z odd coprime to s, integrality of b gives w|u, hence gcd(v,w)=1. Primes of w divide only selected limb and primes of v divide only opposite limb, as both limbs' gcd divides 2s, giving the full square-depth partition. Nothing here forces w>1 under the sharpened criterion; this is why the prime case must admit v=z too.

## 3. Improved actual cofactor-size and continued-fraction corridor

Fix λ_0>0 and 0≤ν<1/2. Suppose positive c and actual cofactor D≥2^{λ_0 n}, and primitive approximate center u/v with

    v≤D^ν,   0<b≤D^ε,

where ε>0 satisfies

    ε < min{ λ_0/(2+λ_0),
             λ_0(1/2−ν)(1+2ν)/(1+λ_0(1/2−ν)) }.       (E)

Then for all sufficiently large n the only such approximant is (u,v)=(X,z), B=−N. If the actual ratio has v=z outside the denominator cap, every such profile is excluded.

Proof: write x=log_D v ∈[0,ν]. Since ε<1, u²=Dv²−B and b≤D^ε give log_D u≥1/2+x+o(1) uniformly, and b≤u²/2 eventually. Also log α≤(n/2)log2+O_c(1), log L≥log u−.5 log b; hence

    q ≤ 1/[λ_0(1+2x−ε)]+o(1)

uniformly in x, as logD≥λ_0 n log2. The log_D margin of (D) is at least

    1/2−x− ε/[λ_0(1+2x−ε)] + o(1).

It is strictly positive uniformly if (1/2−x)(1+2x−ε)>ε/λ_0 for all x in [0,ν]. The left is the concave quadratic (1−ε)/2 + ε x −2x², so its minimum is at an endpoint. The two endpoint inequalities are precisely (E). Thus (D) holds and §2 gives the trivial exact ratio only.

The floor in q permits a more flexible piecewise criterion: if there is fixed integer m≥1 with λ_0(1−ε)(m+1)>1 and ν+mε<1/2, then q≤m uniformly and (D) follows. More generally split the x interval into any fixed finite subintervals, using lower x for the q bound and upper x for the margin condition, with strict inequalities. The continuous (E) is a simple uniform answer; it improves the previous sufficient inequality ν+ε(2+1/[λ_0(1−ε)])<1/2 by removing two whole residual-loss terms and exploiting the coupled denominator contribution.

For an actual continued-fraction convergent u/v of √D with next partial quotient a_next, the standard inequality |√D−u/v|<1/(a_next v²) gives b≤(2√D+1)/a_next for large D. Thus a_next≥3 D^(1/2−ε) lies in the new excluded corridor whenever v≤D^ν, except for actual ratio itself. If actual logD/(n log2)→λ_1<1/(1+2ν), then log_D z→(1−λ_1)/(2λ_1)>ν by z²D=2^e(2^n+c). In this range even the trivial ratio is outside the denominator cap.

There is still no assertion that a general cofactor must possess a convergent with these parameters. All conclusions constrain actual removed-square profiles and do not prove fixed-shift squarefree infinitude.
