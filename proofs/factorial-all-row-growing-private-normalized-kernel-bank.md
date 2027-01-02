# All-row growing private normalized kernel bank

2 January 2027. Direct uniform literal all-row consequence of the independently GREEN pointwise quadratic small-leading-kernel theorem and the pointwise Burgess / higher Kummer radical bounds. No generic squareowner closure.

Let F=n!, fix 0<θ<1, and take ANY menu of distinct signed nonzero integer shifts c with |c|≤n^θ. For large n, all |c| divide F; the signed normalized integer B_c=(F+c)/c=1+F/c (positive for c>0, negative for c<0). For any rational prime q≤n, v_q(F)>v_q(c): if q∤c this is automatic, and if q|c then q≤n^θ and v_qF≥floor(n/q)≥n^(1−θ)−1 while v_q(c)≤θ log n/log2. Thus B_c≡1 mod q, so every prime factor of B_c exceeds n. For distinct c,d in the menu,

    gcd(|B_c|,|B_d|) divides |c−d| ≤ 2n^θ<n,

because c B_c=F+c and d B_d=F+d. Hence these normalized integers are pairwise coprime, and all prime coordinates in their power-class vectors are private to their shift within this row. The same normalized statement holds after any actual rth power erasure, since power class is unchanged. If an exterior prime q has nonzero valuation mod r in B_c, its valuation in the original F+c is identical.

## 1. Quadratic: at most one empty class for θ<1/2

For any fixed 0<θ<1/2, all sufficiently large rows n have at most ONE c in this entire menu with B_c a rational square, not merely density-one. A negative B_c cannot be a square; it also cannot be the negative of a rational square, because B_c≡1 mod3 while −a² cannot be 1 mod3 and any rational square integer has integer root. Thus the only possible class with no exterior odd valuation is B_c positive square, requiring c>0.

Suppose two distinct positive labels c,d yield squares u²=B_c and v²=B_d. Then W=uv is a rational square root of

    (F+c)(F+d)/(cd)=A F²+B F+C,
    A=1/(cd)>0, B=(c+d)/(cd), C=1.

The signed squarefree representative of A has absolute value sf(cd)≤cd≤n^(2θ)=n^(1−ε0) for ε0=1−2θ>0; all coefficients have polynomial rational heights. The independently double-GREEN pointwise small-leading-kernel theorem the companion proof, final13449 bytes, applies uniformly in these coefficients and says such a square occurs at no sufficiently large n unless the quadratic polynomial is literally a rational polynomial square. Its discriminant is (c−d)²/(c²d²)>0, contradicting that exception. Hence at most one. This uses the earlier theorem as input, not a new proof of it.

Every other B_c has a nontrivial signed squarefree kernel D_c supported on primes p>n. The normalized pointwise Burgess argument of the preceding pass applies directly with small-prime cutoff n and no fixed-shift denominator exceptions (the character χ_{D_c}(q)=1 for every odd q≤n, split off 2 if needed). Consequently

    |D_c|>n^(4√e−ε)

for every fixed ε>0 simultaneously for every nontrivial c in the menu, since the estimates depend only on ε and cutoff n, not on c at all. Distinct kernels have pairwise coprime absolute values as above, and each nontrivial one has a private exterior odd-valuation prime. Therefore the exterior F2-rank is exactly the number of nontrivial kernels and is at least m−1 for menu size m, at *every sufficiently large row*. For the full menu 0<|c|≤floor n^θ this gives a bank of 2 floor n^θ−1 independent private nontrivial squareclasses, each private radical exceeding n^(4√e−ε). This is stronger in its all-row scope than the older local density-one private bank, but applies only to this same-row small-shift menu. It does not guarantee that any shift is free of a distinct squareowner.

## 2. Every fixed odd prime power: full rank for θ<1

Let ℓ≥3 be any fixed odd prime. None of these B_c is an ℓth power in Q for sufficiently large n, uniformly for all |c|≤n^θ (in fact for polynomial normalization even beyond this range if n!/|c| remains integral). If B_c=w^ℓ integer, since ℓ odd w is a signed integer, and

    F/c=w^ℓ−1=(w−1)(1+w+...+w^(ℓ−1)).

For every q≤n with q∤ℓ and q not congruent 1 modℓ, raising to ℓ is bijective on units modulo q^j for all j≥1 (gcd(ℓ,φ(q^j))=1). Thus w≡1 mod q^{v_q(F/c)}, and the entire factorial valuation at every such prime is borne by w−1. Fixed-modulus PNT and Legendre yield weighted log mass

    ∑_(q≤n, q∤ℓ, q≠1 modℓ) v_q(F) log q
     = ((ℓ−2)/(ℓ−1)+o(1)) log F.

Proof: v_q F=n/(q−1)+O(log n/log q); summed weighted error is O(π(n)log n)=O(n), and ∑_{q≤n,q in selected classes} log q/(q−1)=(density+o(1))log n by PNT AP. Loss from c is at most log|c|=O(log n). Therefore log|w−1|≥((ℓ−2)/(ℓ−1)+o(1)) log F. But log|w−1|≤(1/ℓ+o(1)) log F from B_c=1+F/c; contradiction since (ℓ−2)/(ℓ−1)>1/ℓ. This also handles negative c, negative w, and q=2 if q belongs to selected set. Thus each ℓ-class has at least one exterior prime with valuation nonzero modulo ℓ. Pairwise coprimality gives full private independence for ALL m shifts at every sufficiently large row. The full ±n^θ menu gives 2 floor n^θ pairwise disjoint nontrivial private ℓ-class radical supports. Moreover by the preceding all-row Kummer theorem (pointwise higher Kummer smooth ideal radical bound final14971+), every such canonical ℓ-free part has radical > n^((8/3)u_ℓ/(ℓ−1)−ε), where ρ(u_ℓ)=1/ℓ, using the named Yang Hecke subconvexity input; or exponent 2u_ℓ/(ℓ−1) from the elementary proof. All estimates uniform in the menu. For ℓ prime, rational ℓpower is equivalent to K-power in Qζℓ as previously shown, so degree m=ℓ indeed holds.

The combination of pairwise literal coprimality, moving quadratic no-square pair, and pointwise character radical cutoff is the new scoped conclusion. Underlying fixed AP mass and no higher-power branch are standard/prior techniques. For original F+c, private supports persist exactly and no claim on absence of additional repeated prime factors is inferred.
