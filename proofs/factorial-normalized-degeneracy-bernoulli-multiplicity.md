# Bernoulli multiplicity controls all normalized factorial degeneracy

For sufficiently large p≥7, 0≤n<p, use the exact normalized block logarithm L_n(k) from the all-degenerate Weierstrass theorem. Let a_n(p) be the least valuation of a nonconstant coefficient. Write m_p(n) for the multiplicity of x=n+1 in the mod-p polynomial B_{p−2}(x), taking m=0 if not a root. Then

    a_n(p) ≤ m_p(n)+2.

Consequently the full normalized Weierstrass degree for every ordinary unit target is at most m_p(n)+2 (and also the earlier uniform V). In particular whenever B_{p−2} has no repeated roots in F_p, every normalized row and target has degree at most 3 without any stationarity hypothesis. This condition is not proved for arbitrary primes here. The result gives a precise polynomial algebraic characterization necessary for deeper degeneracy, not actual physical owner suppression.

## Exact leading coefficient formula

For every 2≤j≤p−5,

    p^(−j) [k^j] L_n(k) ≡ (−1)^j B_{p−j}(n+1)/j² mod p.     (1)

Use the established restricted series
    L_n(k)=k log(1−pW_p)+Σ_{r≥1} ((−1)^(r+1)p^r/r)
               [H_{p−1}^(r) S_r(k)+H_n^(r) k^r],
where S_r(k)=Σ_{i=0}^{k−1}i^r. For r≤p−2, all coefficients of the r-th complete-block term have valuation at least r+1, since H_{p−1}^(r)≡0 mod p, Bernoulli indices occurring in S_r are ≤r<p−1 and Faulhaber denominators j≤r+1<p are p-units. Terms with r≥p−1 have valuations at least p−4 by the earlier bound (hence >j). Only r=j−1 contributes to the coefficient of k^j at precision p^(j+1), since lower r has smaller degree. Its leading coefficient in S_{j−1} is 1/j, yielding after division by p^j the complete contribution

    (−1)^j H_{p−1}^(j−1)/(p j(j−1)).

For r=j−1 odd, H_{p−1}^(r)≡0 mod p²: reflect i↦p−i, expand reciprocal powers to precision p², and get 2H^(r)≡−rp H^(r+1)≡0 mod p², since r+1=j≤p−5. In this case B_{p−j}=0 (odd index >1).

For r even, 2≤r≤p−3, the standard harmonic-Bernoulli congruence is

    H_{p−1}^(r)/p ≡ r/(r+1) B_{p−1−r} mod p.

For completeness, put a=p−1−r (even, 2≤a≤p−3). For each i with 1≤i<p, i^(−r)≡2i^a−i^(a+p−1) mod p² because dividing by i^(p−1)=1+p q and truncating its inverse gives precisely this. The power sums of even exponent e=a,a+p−1 are p B_e mod p² by Faulhaber. The j=2 coefficient has valuation at least two after multiplication by p² (Bernoulli index e−1 odd, zero except B_1); higher j≥3 are likewise at least two, since Bernoulli denominators have at most one p, and the factor 1/j can contribute another only for j≥p. Kummer's congruence B_(a+p−1)/(a+p−1)≡B_a/a mod p (a even and not divisible by p−1) gives H/p≡(2−(a−1)/a)B_a = r/(r+1)B_a mod p. Thus in either parity the complete contribution to (1) is (−1)^j B_{p−j}/j².

The partial contribution is (−1)^(j+1)H_n^(j)/j. Since i^(−j)=i^(p−1−j) mod p, Faulhaber implies
    H_n^(j)≡(B_{p−j}(n+1)−B_{p−j}(1))/(p−j)
            =−(B_{p−j}(n+1)−B_{p−j})/j mod p
(the index is at least 5, so B_m(1)=B_m). Adding the two contributions proves (1) exactly.

## Multiplicity consequence

The derivative of order j−2 of B_{p−2}(x) equals a p-unit factorial coefficient times B_{p−j}(x). If a_n≥h≤p−4, all coefficients of k^j for 2≤j≤h−1 have valuation at least h>j. Equation (1) forces B_{p−j}(n+1)=0 for these j, so the root multiplicity m≥h−2 by the derivative criterion (orders <p invertible). From the earlier uniform a_n≤V<p−4 for sufficiently large p, apply h=a_n if a_n≥3, giving m≥a_n−2. For a_n≤2 the bound is automatic. Reflection used in proving V preserves nonconstant Gauss valuation: translation/substitution k→−1−k is an automorphism of the restricted series modulo constants, preserving its induced Gauss norm. Alternatively use the nonzero even coefficient at positive n directly, and at n=0 shift to n=p−1, which gives a bound <p−4 uniformly.

For a compatible ordinary target, if the constant log term has smaller valuation than a_n, Weierstrass degree is zero and there are no normalized roots. Otherwise the earlier d≤a_n coefficient argument applies. This yields d≤m+2. The extra necessary condition for a_n≥4 is simultaneous vanishing of B_(p−2), B_(p−3) at n+1, precisely a multiple root of B_(p−2), independent of the Wilson quotient. Higher a requires the full derivative ladder. It does not say that every such Bernoulli root causes high degeneracy, since additional coefficients at deeper precision and the linear coefficient need also vanish.

A finite modular check for 7≤p<10,000 and 0<n≤(p−1)/2 found simultaneous H_n^(2)=0 and 6H_n^(3)=−H_((p−1)/2)^(3) (equivalent to B_(p−2)=B_(p−3)=0 using H_half^(3)≡−2B_(p−3)) only at p=7,n=3. This is empirical and does not replace the Bernoulli multiplicity hypothesis. The p=7 formula (1) only reaches j=2, so the cubic degeneration interpretation is stated for sufficiently large p regardless of this finite example.