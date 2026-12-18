# Two-prime interpolation for shifted factorials on different rows

*AI-assisted proof note. The identities apply to actual prime contacts on distinct rows. The phase bounds have the stated endpoint restrictions and do not address unrestricted singleton squares or signed covariance.*

The closely related public notes concern [same physical row](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-same-row-hermite-packets.md) or [same reflection complement](https://github.com/philip-how/number-theory-proofs/blob/main/proofs/factorial-cross-prime-reflected-digits.md). Here both physical rows AND both complements may differ. The new simple nonzero-quotient test holds in particular whenever the prime gap exceeds twice the physical row gap.

## 1. Exact Hermite filter on two actual reflected phases

Take distinct odd primes p<q=p+d, and actual rows n and m=n+h, with p>n, q>m and each row nonnegative. Assume
    p² | n!+c1,   q² | m!+c2,   c1,c2∈{−1,1}.
Put s=p−1−n, t=q−1−m, g=t−s=d−h, and first assume g≥0. Define the signed integers
    B=(-1)^s c1 s!,
    C=(-1)^g (c2/c1) ∏_{i=1}^g(s+i),
so CB=(-1)^t c2 t!, and gcd(q,C)=1. Take α and β to be actual Wilson–harmonic phases H_n−W_p mod p and H_m−W_q mod q, respectively, using any full integer representatives. Wilson reflection at each physical row gives
    B≡1+pα mod p²,    CB≡1+qβ mod q².
Indeed (p−1)!≡(-1)^s n!s!(1−pH_s), H_s=H_n mod p and n!≡−c1 mod p²; analogous for q. Thus the formula uses anchored actual second digits, not a free choice of vertical lift.

Writing
    R = C q² [d+(dα−2)p] + p² [d+(dβ+2)q],
the actual quotient
    k = [d³ C B − R] / (p² q²)
is integral. To see it directly, the terms of R are obtained by the order-two reciprocal Taylor truncations of (T+d)^−2 at T=0 and T^−2 at T=−d. Equivalently, the first term is d³ C(1+pα) mod p² by expanding q=d+p, and the second is d³(1+qβ) mod q² by expanding p=q−d. The opposite terms vanish. Since p and q are distinct primes, CRT supplies the integer k. No assumptions on phase magnitudes are used in the identity.

This quotient has two exact reductions:
    p k ≡ 2(C−1) mod d,
    k q² ≡ −[d+(dβ+2)q] mod C.
The first follows by q≡p mod d, when R≡2(1−C)p³ and p²q²≡p⁴; gcd(p,d)=1 because q is prime. The second is unconditional, even if p divides C: exactly p²[kq²+d+(dβ+2)q]=C[d³B−q²(d+(dα−2)p)], and the bracket at right is divisible by p² by the actual p-phase. Divide both sides in the integers before reducing modulo C.

## 2. Phase-independent exclusion of exact interpolation for real aligned pairs

If k=0 then d|2(C−1). Therefore exact equality is impossible whenever d is a multiple of 4 and g≥2 (C is then even), or there is an odd prime ℓ|d with ℓ≤g (then ℓ|C). In particular for actual distinct physical rows with
    d > 2|h|
and d≥4, it is impossible, entirely without phase assumptions. Indeed g=d−h>d/2. If d has an odd factor ℓ, then ℓ≤d/2 as d even; if d is a power of two, 4|d and g≥2. The degenerate d=2,h=0 is not a distinct-row pair and is not covered by this argument. If p≡a mod d for fixed nonzero a and C≡0 mod d (e.g. g≥d), then a k≡−2 mod d. When a∤2, this even implies |k|≥(d−2)/|a|. These facts remain true for arbitrary phase representatives because changing α by a multiple of p, or β by a multiple of q, changes k by a multiple of d.

A useful new unconditional phase repulsion at actual pairs follows. Fix ε>0 and suppose
    d=o(log p/loglog p),  |h|<d/2,  h≠0,  max(s,t)≤(4−ε)log p/loglog p.
Use centered α,β. Then q∼p, |C|=p^o(1), d=p^o(1), and d³|CB|≤p^(4−ε+o(1)); terms of R NOT involving α,β are O((1+|C|)(d+p)p²)=p^(3+o(1)). Since k≠0, |R|≥p²q²−d³|CB|≫p⁴. The remaining terms have magnitude ≤O(d(1+|C|) p³ max(|α|,|β|)), so
    max(|α|,|β|) ≫ p/[d(1+|C|)] = p^(1−o(1)).
Thus both actual phases cannot be small on those close-row/distinct-prime pairs anywhere in the broadened endpoint band of coefficient <4, extending the coefficient-2 single-row archimedean rigidity via a truly pairwise condition. No distribution of these phases is asserted, and the condition d=o(log p/loglog p) controls the complement product C.

The same nonzero k, with d=o(s), p≥2d (otherwise p is already subfactorial) and magnitudes of actual α,β ≤(s!)^o(1), gives p≤(s!)^(1/4+o(1)): C=(s!)^o(1), polynomial term R ≤(s!)^o(1)p³, so either p is subfactorial or p⁴≪d³|CB|. Without controlled phase magnitude this factorial-height consequence does not follow (R then genuinely has p⁴ scale). Retain the distinction between exact obstruction and size consequence.

## 3. Exact tests and a limitation for block covariance

The identities can be checked on these exact small square-contact pairs:
- (n,p,c1)=(15,31,−1), (m,q,c2)=(7,71,+1): h=−8,d=40,s=15,g=48; phases 0,69.
- (23,47,+1), (229,613,+1): h=206,d=566,s=23,g=360; phases 0,360.
- (7,71,+1), (112,571,−1): h=105,d=500,s=63,g=395; phases 69,328.
Both squared divisibilities, the Hermite congruence, both quotient congruences and nonzero k hold in these examples, including cases where p divides C.

Converting this to block-wide signed covariance remains open. Dividing the Hermite identity by p²q² gives a condition on a weighted two-prime sum of actual phases, with an affine value of β modulo q for fixed α, but the weights and C depend on physical rows and p,q. A bound only on absolute values, or treating β as a freely chosen residue, would lose the desired anchor. Also using the natural quotient α=(B−1)/p, β=(CB−1)/q without independent Wilson input gives exactly the original first-power data: plug them into R and d³CB−R simplifies to 2pq[C(q−dB)−p], automatically divisible by p²q² for any tame pair. This algebraically illustrates why the delayed second digit cannot be replaced by its marker value without exploiting actual Wilson arithmetic.


## 4. A smaller square owner and a larger first-power companion

Keep the same notation, but require only p²|n!+c1 and q|m!+c2 (the q phase is not used). The (2,1) Hermite numerator has the exact formula
    R_{2,1}=Cq[d+(dα−1)p]+p²,
    k_{2,1}=(d²CB−R_{2,1})/(p²q) ∈ Z .
Expanding q=p+d proves the congruence modulo p² using α, and the other node uses CB≡1 mod q. Modulo d this gives p k_{2,1}≡C−1, so the same d>2|h| and d≥4 condition rules out exact equality. Even the actual tame-tame pair has dCB≡Cq−p mod pq (ordinary Lagrange), whose quotient has the identical mod-d nonzero test; hence p≤(s!)^(1/2+o(1)) under d=o(s), p≥2d, with no second-digit conditions.

The mixed case supplies a phase-repulsion theorem for ONE true square owner plus any larger tame companion, at different rows. If d=o(log p/loglog p), d>2|h|, h≠0 and max(s,t)≤(3−ε)log p/loglog p, then k_{2,1}≠0 forces |α|≫p/(d|C|)=p^(1−o(1)), as the modulus is ≍p³, the factorial LHS is ≤p^(3−ε+o(1)), and all but the α term in the remainder cost p^(2+o(1)). Thus a small actual phase at the smaller square owner forbids even a first-power companion in that broader endpoint region. This is numerical information about an anchored Wilson digit, but does not assert tame companions actually occur in those particular relative positions.

One cannot plug the universally available Wilson endpoint tame companions into this theorem to force a single-owner result: their complement is 0 or 1, incompatible with the smaller-square-first, positive-g geometry for a nonidentity smaller owner. Reversing the mixed packet to put a canonical endpoint first yields no comparable gain. Indeed when its reflected marker B=1, the (1,2) numerator is Cq²−p[d+(dβ+1)q]; after dividing its quotient equation by p, putting A=(C−1)/q gives k q=−(q+d)A+dβ. Its congruence is just β≡A mod q, the original actual square criterion. Thus the tempting free companion does not impose an independent anchored condition.
