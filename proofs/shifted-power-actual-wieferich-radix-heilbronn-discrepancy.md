# Individual cofactor phase discrepancy at high-order actual Wieferich square owners

This complements the [stationary-lift discrepancy](shifted-power-actual-owner-lift-fourier-discrepancy.md), which requires a nontrivial principal lift inside the owner modulus. Here there is no such lift: an odd prime p is base-a Wieferich, w=v_p(a^(p−1)−1)≥2, and p²|a^n+c is an actual owner, p∤ac. Fix integers a≥2 and c≠0. Write d=ord_p(a)=ord_(p²)(a), and put θ=59/68. For every interval of N consecutive orbit exponents, the circle discrepancy of a^j/p² mod1 is
 D_N ≪ 1/p + p^θ (log p)^(5/34) [log p/d + (log p)^2/N].        (1)
The same bound applies to the actual cofactor U=(a^n+c)/p² and its ordinary radix-prefix phases frac(U/a^j) on any consecutive interval of N indices j∈[j0,n], with an extra O_(a,c)(1/(p² F_(j0))), F_j=a^j/c_a, c_a the fixed part of |c| supported on primes of a. Therefore whenever d≫p^θ(log p)^(1+5/34) times a diverging factor and N≫p^θ(log p)^(2+5/34) times a diverging factor, those individual cofactor phases are asymptotically uniformly distributed. In particular this applies to actual moving Wieferich square owners with d≥p^(θ+ε), p≤n^(1/θ−ε)=n^(68/59−ε), and N comparable to n, for any fixed ε>0. The b-word radix block distribution differs in total variation from uniform by O(a^b) times the discrepancy bound. No density or existence of such owners is asserted.

## 1. Twisted Heilbronn energy bound uniform over all tame subgroups

Work in the cyclic group Z/p²Z. Let Γ be the prime-to-p Teichmüller multiplicative subgroup of its unit group, of cardinal p−1 (the nonzero pth-power residues). The actual orbit subgroup H=<a> has order d and lies in Γ because w≥2. We use the published energy bound of I. D. Shkredov, *New bounds for Heilbronn's exponential sum*, arXiv:1208.6124 [math.NT], Theorem 10, https://arxiv.org/pdf/1208.6124:
 E(Γ) ≪ p^(42/17)(log p)^(10/17),
where E(S) counts ordered quadruples x1+x2=x3+x4 in S modulo p². The statement and exponents are exactly Theorem 10 in that primary PDF. No claim of this being the strongest known energy estimate is needed.

Partition Γ into multiplicative cosets of H. Each coset has additive energy E(H) by multiplication by its unit representative, and the sets of quadruples wholly inside different cosets are disjoint. Hence
 E(H)/d ≤ E(Γ)/(p−1).
For any multiplicative character χ:H→C^* with |χ|=1, including the trivial one, and additive frequency h modp², put
 S_χ(h)=Σ_(x∈H) χ(x) exp(2πi h x/p²).
If h is a unit, |S_χ(h)| is constant as h varies over the coset hH, by multiplicative reindexing and |χ|=1. Parseval fourth moment gives
 Σ_(t mod p²)|S_χ(t)|^4
 =p² Σ_(x1+x2=x3+x4 in H) χ(x1)χ(x2)conj(χ(x3)χ(x4))
 ≤p² E(H)
by the triangle inequality; the left is real nonnegative. Since the hH coset has d distinct elements, for each unit h
 |S_χ(h)|^4≤p² E(H)/d≤p² E(Γ)/(p−1).
The stated theorem gives
 |S_χ(h)|≪p^(59/68)(log p)^(5/34),
uniformly in d and the multiplicative twist χ. This is why the usual unweighted Heilbronn bound suffices for arbitrary incomplete exponent intervals via the energy moment rather than requiring a separate twisted literature theorem.

## 2. Completion and test frequency cutoff

For any unit h and any interval of N consecutive exponents j, split it into full periods of length d and a residual consecutive block of length less than d. One complete period has exponential sum S_1(h). For the residual, use Fourier expansion of its indicator on the cyclic exponent group Z/dZ; each coefficient of the orbit exponential is a twisted complete sum S_χ(h), where χ(a^j)=exp(2πi ℓj/d). The sum of absolute normalized Fourier coefficients of any cyclic interval indicator is O(log(2d)): by geometric series each is bounded by min(length/d, O(1/min(ℓ,d−ℓ))) except the constant coefficient ≤1. Thus the full exponent interval sum is
 ≪ p^θ(log p)^(5/34)(N/d+log(2d)).
This holds uniformly in the starting exponent, including negative starts interpreted in the finite unit group.

Use Erdős–Turán interval discrepancy with frequency cutoff p−1, so every tested h is a unit modulo p². Since log(2d)≤O(log p) and the frequency harmonic sum is O(log p), the preceding bound yields (1). The cutoff 1/p error and the completion constants are explicit up to the energy theorem's absolute constant.

The actual radix-prefix transfer is identical to the lifted discrepancy proof: normalize c_*=c/c_a, Q=U/c_a and F_j=a^j/c_a; if r_j=Q mod F_j then p²r_j=F_j k_j+c_* with k_j≡a^(n−j) mod p². Hence frac(U/a^j) is within |c_*|/(p²F_j) on the circle of the reversed consecutive orbit. Expanding/shrinking intervals gives the extra discrepancy term claimed. Summation over the a^b radix cylinders gives total variation for their word distribution. This proves every assertion.

The theorem requires high tame order and sufficiently many prefix positions to be nontrivial, and covers actual Wieferich square owners without any local principal lift (w≥2). The earlier stationary-lift theorem covers w<e for general owner depth; the center-free packing theorem covers all moving owner heights qualitatively. None proves arbitrary fixed-shift squarefree infinitude.