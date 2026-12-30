# Quantitative tame-source restrictions on actual prime-rank dyadic +1 layers

December 30, 2026. This is a density-zero screen for actual owners with small tame companion order at polynomial height, not a proof of fixed-shift squarefree infinitude. The source is the cofactor within the actual new layer, so a fixed seed prime cannot supply the entire source. All counting bounds below use only elementary prime-factor counts.

Fix an integer n₀≥1 and write n=n₀r with r a growing odd rational prime. Put M₀=2^(n₀)+1 and M=2^n+1, and suppose r∤M₀. The new layer is L=M/M₀. Every prime factor q of L has r dividing ord_q(2): if q|M₀ then the lifting-the-exponent formula gives v_q(M)=v_q(M₀)+v_q(r)=v_q(M₀), so q cannot divide L. If r did not divide ord_q(2), then ord_q(2)|2n₀, because it divides 2n₀r, whence 2^(n₀)=±1 mod q. The plus sign is inconsistent with 2^n=−1, and the minus sign would imply q|M₀. In particular r∤q and q≡1 mod r.

## 1. Layer source

If n₀ is even put A=2^(n₀/2), K=Q(i), and σ=(−1)^((r−1)/2). Then λ=A^r+i, λ₀=A+σi. The latter divides λ in O_K since (−σi)^r=−i, and the quotient η=λ/λ₀ has norm L.

If n₀ is odd put X₀=2^((n₀−1)/2), X=2^((n₀r−1)/2), K=Q(s), s=√−2, λ=1−Xs and λ₀=1−σX₀s with the same definition of σ. Since X/X₀=(2^(n₀))^((r−1)/2)≡σ mod λ₀ (the rational integer M₀ is divisible by λ₀) and X₀s≡σ there, λ₀ divides λ. Again η has norm L.

The two fields have class number one, with global units of order d=4 or 2, respectively. At every q|L the oriented ideal dividing η is unique, as follows from the coprime odd supports of λ and its conjugate. Choose its generator π_q in O_K. Put h_q=v_q(L)=v_q(M). The class of the conjugate product of all the generators other than an indicated p|L, including their actual powers h_q, is the full layer companion source S modulo π_p^(h_p) and units. In the tame quotient modulo π_p it satisfies
  S=[κ/(barπ_p)^h]=[κ/(2a)^h],  κ=A₀/B₀,
where h=h_p, π_p=a+bi or a+bs, A₀=−2i or 2, B₀=barλ₀. This is the conjugate of η modulo π_p: λ vanishes, barλ reduces to −2i or 2, and B₀ is a unit since p∤M₀. Also π_p+barπ_p=2a, with a a nonzero integer satisfying |a|≤√p. The quantities A₀,B₀ come from a fixed two-element menu determined by n₀ and σ, and |κ|=2/√M₀<2.

Write k for the order of the tame layer source in (O_K/(π_p))^×/μ_K. This quotient is cyclic of order (p−1)/d. In particular its r-primary components are identical with those of the full residue field group for r>3.

## 2. A quantitative small-order exceptional set

Let X≥2 and X≤Y<X². Consider rank primes r∈[X,2X] and actual layer owners p≤Y with h k≤T, for T≥1. Because p≡1 mod r, p≥X. For a prescribed pair (h,k), the order relation gives
  p | N_{K/Q}((2a)^(d h k) B₀^(d k) − A₀^(d k)).
This is a nonzero integer: equality of the two terms would contradict |2a|^h≥2>|κ|. Its logarithmic absolute value is O_(n₀)(h k log(2|a|)), using the fixed coefficients and the complex norm. Since |a|≤√Y<X, it has at most O_(n₀)(hk) distinct rational prime divisors ≥X, by the product bound on such prime divisors.

There are O(√Y) possible a and two signs σ. Each candidate p can have at most one prime r∈[X,2X] dividing p−1 because p<X². No primality or actual owner condition needs to be imposed in counting the candidates; all actual owners are included. Finally
  Σ_(h,k≥1, hk≤T) hk ≪ T² log(2T).
The number of exceptional rank primes is therefore
  O_(n₀)(√Y T² log(2T)).                                     (1)

For any fixed B with 1<B<2, take Y=(2X)^B (less than X² for large X). For fixed δ<(1−B/2)/2, take T=(2X)^δ. The bound is o(X/log X), and dyadic summation and the prime number theorem give a density-one set of rational prime ranks r on which every actual p≤r^B within L has h k>r^δ. In particular at exact depth two the tame layer source grows polynomially in the rank throughout this height sector. This assertion also holds with arbitrary bounded h, and even at h=1. It concerns the actual layer, not the full row source if M₀>1.

## 3. A rank-prime component forced on actual low-height companions

With X≤Y<X² as above, suppose r does not divide the tame layer source order k. Since p≡1 mod r but p<X² and r≥X, we have v_r(p−1)=1. The quotient by μ_K, which has order prime to r>3, does not change the r-primary part. Thus the particular raw representative κ/(2a)^h in the residue field has order prime to r, so its power with exponent I=(p−1)/r is 1. Equivalently
  p | N_{K/Q}((2a)^(h I) B₀^I − A₀^I).
As before the displayed integer is nonzero and has at most O_(n₀)(h I) distinct prime divisors ≥X.

For owners with h≤H, the possible integers I satisfy 1≤I≤Y/X. There are O(√Y) choices for a, and each candidate p gives at most one r in this dyad. Summing h I over h≤H and I≤Y/X gives the uniform exceptional-rank bound
  O_(n₀)(H² Y^(5/2)/X²).                                     (2)

In particular for any fixed 1<B<6/5 and δ≥0 with 2δ+5B/2−2<1, outside a density-zero set of rational prime ranks r, every actual p≤r^B in L of exact depth h≤r^δ (or of any fixed bounded depth if δ=0, replacing H by that constant) has r dividing its tame layer source order. The same conclusion at bounded depth holds at the logarithmically reduced critical height p≤r^(6/5)/(log r)^λ for every fixed λ>2/5, by (2).

Since this source is the product of actual companion classes with their actual multiplicities, and the ambient quotient has r-primary order exactly r, there must be an actual companion q≠p in the new layer for which the conjugate generator has tame residue order divisible by r at p and whose multiplicity is prime to r. The construction of L ensures r|ord_q(2) as well; q cannot be an inherited seed factor. In particular this applies to a hypothetical singleton repeated owner in the stated height and depth sector, giving a necessary arithmetic property of at least one actual ordinary native-to-r companion.

Neither estimate excludes larger owners, or proves that this necessary rank component of an actual ordinary companion is impossible. The assertions remain structural constraints, not a generic singleton obstruction.
