# Bilinear short Kloosterman sums give a true power-saving upper at adaptive private offsets

*AI-assisted research note, 1 January 2027; checked by a separate AI pass.* This supplies the missing *existence of small actual inverse numerator at some offset* for private high owners in polynomial height range, using the composite-modulus Bourgain–Garaev bilinear estimate. It does not yet contradict the prior all-offset divisor upper count, because the offset subbank is sparse and adaptive. The arithmetic statement holds for all parameters in its range, even fictitious contacts; actual source is needed for eventual owner exclusion.

## 1. Exact private offset setup

Fix 0<ε<1, finite e≤e0. Let prime r∈[X,2X], actual p^j0|A^r−T with d=ord_p(A)=r f, p=1+r t, f|t, h=t/f, true order D=r f p^e, 0≤e≤e0, t≤X^(1−ε). Assume f≥3 (as for fixed +3 p>3; bounded f could also be handled). Let F=D/f=r p^e, L=r/f≥X^ε, so F≤C X^(1+2e0) and L≤r/3<F. For integer s in (3L/4,7L/8), set n_j=f s=r−j, with j∈(r/8,r/4)⊂[1,X/2]. Since s<r<p, gcd(s,F)=1 (except F=r if e=0 still fine). Thus gcd(n_j,D)=f, quotient n'_j=s, and m_j unique inverse of s modulo F. Because actual target at offset is A^(r−j)≡T/A^j mod p^j0, this inverse is precisely the actual first positive reciprocal contact of (T/A^j)^m−A^f at depth j0. Winding k_j=(s m_j−1)/F∈[1,s−1], reduced numerator a_j of λ_j=k_j/(h f)=k_j/t satisfies a_j≤k_j. Need produce some s with m_j/F polynomially small; then a_j t≤ t s m_j/F ≤ h r m_j/F.

## 2. Bilinear inverse distribution at polynomial scale

Use J. Bourgain and M. Z. Garaev, Kloosterman sums in residue rings, Acta Arithmetica 164 (2014), 43–64; arXiv:1309.1124v1, Theorem 3 pp.3–4, https://arxiv.org/pdf/1309.1124 (primary theorem verified). For arbitrary modulus M, gcd(a,M)=1, arbitrary bounded weights |α_i|≤1 on [1,N_i], it bounds
    |Σ α1(x) α2(y) e_M(a x^(-1)y^(-1))|
by N1 N2 times a factor
    C(k1,k2) (log M)^{O(k1,k2)}
       ∏_{i=1,2} [N_i^(k_i−1)/sqrt(M) + sqrt(M)/N_i^k_i]^(1/(2 k1 k2)).
In particular power saving whenever each exponent log N_i/log M lies in a fixed positive compact range away from all critical points 1/(2k), and k_i=ceil(log M/(2 log N_i)). (Only invertible variables summed, as in the theorem.)

Here M=F. Put θ=log L/log F∈[c0,1] for fixed c0=c0(ε,e0)>0 and large X. Choose α,β in [θ/3,2θ/3] with α+β=θ, both uniformly separated from all critical points 1/(2k). Such split exists uniformly: only finitely many critical points ≥c0/4, and deleting intervals of small fixed radius about these and their translates θ−1/(2k) leaves a point in [θ/3,2θ/3] since it has length≥c0/3. Set U=F^α, V=0.79 L/U. Choose all integer pairs x∈[U,1.02 U], y∈[V,1.02 V]. Their products s=x y lie in (3L/4,7L/8). U,V polynomially large, all x,y invertible modulo F since x,y<r. Number M0 of pairs ≍L. Theorem 3 with N1=floor(1.02 U), N2=floor(1.02 V) and indicator weights (padding to prefixes) gives for some η=η(ε,e0)>0 uniformly over gcd(l,F)=1,
    Σ_pairs e_F(l (xy)^(-1)) = O(L F^(−η)).
Indeed both terms in each bracket save a fixed power by the uniform separation, k_i bounded, and logs absorbed into a smaller η.

For H=floor(F^κ) with κ>0 sufficiently small fixed relative to η,c0,1/(1+2e0), every 1≤l≤H is coprime to F because distinct prime factors of F are r and possibly p, both ≥X. Erdős–Turán applied to the M0 actual inverse fractions m_s/F (with pair multiplicity) gives discrepancy O(F^(−κ)) after reducing κ if needed: 1/H plus H-harmonic weighted exponential sum errors. Choose target interval (0,F^(−κ/2)); its expected count ≍ L F^(−κ/2), which dominates discrepancy and tends to infinity because L≥F^c0. Hence at least ≫ L F^(−κ/2) pairs have inverse fraction below F^(−κ/2). Each product s has ≤τ(s)=X^o(1) pair representations, so there are polynomially many distinct such s, all bona fide offsets.

## 3. True upper and limitations

Consequently for every actual private owner in this polynomial t range, uniformly at least one (indeed polynomially many) of the adaptive offsets j in (r/8,r/4) with f|r−j satisfies
    k_j ≤ s F^(−κ/2),    a_j t ≪ h r F^(−κ/2)
for fixed κ>0 depending only on ε,e0. Since F≥X this is a genuine polynomial improvement over the trivial upper bound X h, not merely asserting an inverse could be small. In particular if h≤X^(κ/4), then a_j t≪X^(1−κ/4). This is far below the earlier almost-all-offset lower X/log^O(1)X, at THESE adaptive offsets.

However there is no contradiction with the earlier density-one *proportion* of large-offset numerators: the offsets here have f|r−j, only O(X/f) out of O(X), and may all lie in its exceptional subset. The earlier all-small-offset screen with J≤X^σ has different location/threshold and does not cover this subbank. Further, this existence statement uses only actual arithmetic parameters r,f,t,D, not the actual primitive source p|Φ_f(T) beyond its defining setup; indeed it would apply to fictitious order parameters too. A true singleton exclusion must count or constrain the actual source-weighted adaptive exceptional offsets, not simply combine unrelated generic upper/lower screens.

This is nonetheless a mathematically genuine upper on true reciprocal winding at actual nearby derived rows, using arbitrary composite modulus bilinear short inverse sums rather than an unproved uniform distribution of individual short inverses.
