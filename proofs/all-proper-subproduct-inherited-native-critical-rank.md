# Unconditional proper-subproduct recurrence: no growing bilateral inheritance and critical private native target rank

1 January 2027. Original fixed sequence N_n=2^n+3. This strengthens the prime-factor inheritance and earlier proper-subproduct private-rank exclusions. It concerns actual repeated ownership, not existence of new owners. For j=1 and k≥3 the [prime-factor inheritance theorem](k-prime-inherited-squareowner-rarity-unconditional.md) already excludes private native inheritance entirely; the remaining critical window here is relevant for j≥2 and the semiprime case.

Fix k≥2, L>1 and distinct prime factors r_i∈(X,LX], with M∼(L−1)X/log X. Sample unordered products n of k factors. Uniformly on relative-density-one rows, simultaneously for every proper subproduct m|n of j factors (1≤j<k), write n=mℓ, b=k−j. For any inherited p²|N_m and p²|N_n, define d=ord_p(2), D=ord_(p²)(2), g=gcd(m,d), f=d/g=ord_p(−3), and t=ω(g). Then:

(i) No inherited bilateral owner (g=1) of any growing prime height p>Y(X)→∞ exists, whether ordinary or native.
(ii) No inherited common-native private owner (g>1, D=d) from ANY proper subproduct with j>k/2 exists.
(iii) For 1≤j≤k/2, every inherited common-native private owner has
    X^j/(log X)^k < f ≤ X^j (log X)^k
for large X, apart from o(M^k) affected rows. For j=k/2 the upper bound is simply f≤(LX)^j. This is a critical target-rank window, rather than the former lower threshold depending merely on t. The unrestricted new-owner and surviving critical private-native inheritance branches are not excluded.

## 1. Preliminary order and high-effective-period count

For arbitrary inherited p, D is either d or dp, and the exact necessary multiplier condition is ℓ≡1 mod F, F=D/gcd(D,m). In particular F≤ℓ−1≪X^b. If j<b, total old incidences (m,p) for which F>X^j(log X)^k are O(M^j X^j/log X), by log N_m≪X^j and p²≥D≥F (so log p≫log X). For each such incidence the integer product ℓ is in a single class modulo F, allowing O(1+X^b/F) options; each positive integer ℓ determines at most one product of b distinct primes. Dividing by M^k gives
    O( X^(j−b)(log X)^(b−1) + (log X)^(b−1−k) )=o(1).
Thus on density-one rows with j<b one may restrict to F≤X^j(log X)^k, without any condition on p or t. With j≥b the upper bound F≤O(X^b) is automatic.

## 2. All growing bilateral sources

For bilateral g=1 and p∤m, F=D and the old exponent m lies in one unit class modulo F whenever F≤X^δ (fixed δ∈(0,1/2)), because every prime factor of m exceeds X. Likewise ℓ≡1 mod F. For inherited common-native p, F=d even if p|m; for ordinary p|m, p|n, and the globally negligible p|n cases are excluded by Section 1 of the [balanced ordinary rank gap theorem](balanced-ordinary-square-first-hit-rank-gap.md) (direct tame-phase count).

For F≤X^δ, fix j−1 old and b−1 residual prime factors and apply Brun–Titchmarsh separately to the last of each group. This bounds the relative ordered-pair count for each p by O_(k,L,δ)(1/φ(F)^2). Every supporting p has −3 in <2 modp>, and the logarithmic mass of all supporting primes of d≤T is O(T^(3/2)) by the multiplicative-independence grid collision lemma (products of 2^u(−3)^v−1 after clearing denominators over |u|,|v|≤⌈√T⌉). Hence in each dyadic F~T and p>Y, d≤F≤2T gives #p≪T^(3/2)/log Y. The sum of bounds 1/φ(F)^2 is O(1/log Y), because Σ_dyadic T≥1 T^(−1/2)(loglog(10T))² converges. This tends to zero for any growing Y; there is no native count assumption.

For F>X^δ retain F≤H=O(X^u(log X)^k), u=min(j,b), from Section 1. For each p the two independent integer congruences m≡m0, ℓ≡1 mod F give at most O((1+X^j/F)(1+X^b/F)) pairs. The dyadic inventory with log Y replaced by a fixed constant yields total
    O(H^(3/2)+(X^j+X^b)H^(1/2)+X^k X^(−δ/2)).
Divide by M^k: all three vanish, since 3u/2≤3k/4 and max(j,b)+u/2=k−u/2. This proves (i), simultaneous finite union over j.

## 3. Private common-native sources: two phases, one actual gcd

For D=d, g>1, put a=j−t. Here g is fixed by p via g=d/f and f=ord_p(−3), and g is precisely a product of t balanced factors. Every occurring p≥g f+1>X^t, and p²|(-3)^f−1 (because the actual square contact has order f modulo p²). Consequently for each f the number of possible p is O(f/log X) by the elementary log-height bound. Given p, the value g and its prime factorization are determined, with no choices. Write m=g v, where v is a product of a balanced primes (v=1 when a=0). The exact order of 2^g modp² is f, so the old square contact requires one residue v≡v0 mod f; the inherited contact requires ℓ≡1 mod f. Thus the number of possible pairs of integer products (v,ℓ) is at most O((1+X^a/f)(1+X^b/f)), and each determines n uniquely. Summing over integer f≤H yields
    B_t(H) ≪_(k,L) [ H² + (X^a+X^b) H + X^(k−t) log(2H) ]/log X.      (1)
This is a direct joint old-and-new actual phase inventory rather than an estimate of recurrence following a generic old row.

If j>b, use H=(LX)^b. The first and X^b H terms have exponent 2b<k; X^a H has exponent k−t<k, as does the final term. Hence B_t(H)=o(M^k). This proves (ii) for every t≥1, even t=1.

If j≤b, use H=X^j/(log X)^k. The first H² term is O(X^k/(log X)^(2k)); the X^a H term has exponent at most 2j−t≤k−t; the X^b H term is X^k/(log X)^k; the final term has fixed power saving X^(−t). Again B_t(H)=o(M^k). With Section 1 (F=f) and the trivial multiplier cap when j=b, obtain (iii).

All assertions hold at once after union over finitely many j,t and the density-zero ordinary exponent-factor set. These exclude true recurrence, not arbitrary actual first-hit square owners; no fixed-shift squarefree-infinitude conclusion.
