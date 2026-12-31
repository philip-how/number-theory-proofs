# Actual +3 square owners have a dyadic-mantissa carry gap (with a finite exact-zero classification)

31 December 2026. Direct arithmetic restriction on actual owner primes, distinct from physical-cofactor reconstruction or elliptic/ray methods. For a prime-square contact p²|2^n+3, a compressed rational dyadic representation of p must escape an explicit anisotropic height/carry bound. In the subexponential but high owner corridor this improves the direct ordinary-contact mantissa threshold by a factor asymptotically two. No generic square-owner exclusion.

## 1. Exact carry identity and the zero-carry classification

Let p>3 be any actual square contact of A=2^n+3. Consider an exact integer representation
              u p = v 2^k + t
with u,v positive coprime integers, p∤v, k≥1, and integer t≠0 (indeed p∤t since t≡−v2^k mod p). Put
      m=ceil(n/k) ≥2,   s=mk−n ∈[0,k−1].
We exclude m=1 from the theorem; this is automatic in its asymptotic corridors below. By the actual square congruence and the exact binomial expansion modulo p²,
 p² | (u p−t)^m + 3 v^m 2^s
     ≡ (-t)^m+3 v^m 2^s + m u p (-t)^(m−1) mod p².
So M=(-t)^m+3 v^m 2^s is divisible by p, and its normalized signed carry
             W=M/p + m u (-t)^(m−1)                  (1)
is a rational integer divisible by p. The issue is whether W can vanish exactly.

Assume W=0. Then
   (-t)^(m−1)(m u p−t) = −3 v^m 2^s.                (2)
The factor m u p−t is positive because v2^k=u p−t>0 and m≥2. Therefore t>0 and m even. Also gcd(v,t)=1, since gcd(u,v)=1 and p∤v. If t≥v then (absolute values in (2)) the left side is at least v^(m−1)(m u p−t), while the right side is at most (3/2) v^(m−1)(u p−t), using s≤k−1. The former is strictly greater (difference in the parenthesis is (m−3/2)u p+t/2>0), contradiction. Hence 1≤t<v. Reducing (2) modulo v, use u p≡t modv and gcd(v,t)=1 to get
                   v | m−1.                         (3)
In particular v≥2, m≥4 even, and v is odd.

From (2), t^(m−1)|3·2^s because gcd(v,t)=1. With m−1≥3 this forces t=2^j for j≥0. If j≥k then the 2-adic valuation on the left of (2) is at least j(m−1)≥k, contradicting the right valuation s<k (v odd). Thus j<k. The representation gives u=2^j u₀ with u₀ odd and
       u₀ p=v2^(k−j)+1.
Substitution into (2) yields
       2^(jm) [m v2^(k−j)+m−1]=3 v^m 2^s.
The bracket is odd, as m even. Therefore s=jm, so
        n=m(k−j)=m K,   K=k−j≥1,
        3 v^(m−1)−(m−1)/v = m 2^K.                 (4)
Conversely these identities together with the representation imply W=0 algebraically. Thus the exact zero branch requires a very specific finite-type exponential equation with even m≥4 and odd divisor v≥3 of m−1. In particular it is IMPOSSIBLE for any odd n, with no size assumption.

## 2. Effective finiteness of the exact-zero branch for all n

Write w=(m−1)/v, a positive odd integer. The equation in (4) is
                3 v^(m−1)−w=m2^K,
with w≤m−1. Its left main term is exponentially large in m since v≥3. Explicitly for m≥4, 3 v^(m−1)−w≥v^(m−1), hence
        K log2 ≥ (m−1)log v−log m ≫ m.
On the other hand apply Kunrui Yu, *p-adic logarithmic forms and group varieties II*, Acta Arith. 89 (1999), Theorem 1, https://matwbn.icm.edu.pl/ksiazki/aa/aa89/aa8944.pdf (source text lines 10–24 and 92–113). Take the field Q(ζ₃), satisfying Yu's required condition (1.2) at the prime above 2 (unramified, so normalized valuation equals rational v₂), the two 2-adic units v and 3/w, with coefficients m−1 and 1. Their nonzero multiplicative form is 3v^(m−1)/w−1 = m2^K/w. Both rational heights are ≤log(3m), exponents ≤m. All field/local constants in the theorem are absolute here, so it gives
        K + v₂(m)=v₂(3v^(m−1)/w−1) ≪ (log(3m))³
with an effective absolute constant. This contradicts the archimedean lower bound above for all effectively large m. Thus m is effectively bounded. For each bounded m, v divides m−1 and K is determined by (4), so n=mK belongs to a finite effective set. We do not claim that this set is empty or attempt a huge explicit exhaustive computation.

Consequently, for all sufficiently large n (effectively), or for EVERY odd n, W in (1) is nonzero and therefore
                 |W| ≥ p.                           (5)
This is a true square-owner lower bound, not just the ordinary condition M≡0 modp.

## 3. Anisotropic height inequality

Assume additionally |t|≤u p (the natural small-error representation range). From 2^s≤2^(k−1) and v2^k=u p−t, triangle inequality applied to (1) gives
 p ≤ |W|
   ≤ |t|^m/p +(3/2) v^(m−1)(u+|t|/p)+m u |t|^(m−1)
   ≤ u[(m+1)|t|^(m−1)+3 v^(m−1)].
Thus with H₀=max(v,|t|) we have the pointwise bound
          p ≤ (m+4) u H₀^(m−1).                    (6)
With H=max(u,v,|t|), this implies
          p ≤ (m+4) H^m.                            (7)
The hypothesis and conclusion apply to any actual p² contact, ordinary or Wieferich; no singleton assumption is needed, and hence in particular to every actual singleton owner in these sectors.

For comparison only an ordinary contact yields p|M, which allows the marker M to be of size ≳p rather than requiring the normalized carry of size p. One can use a signed exponent remainder |n−mk|≤k/2 to optimize the ordinary marker: after clearing the negative 2-power, the congruent nonzero marker is bounded by 4·2^(k/2) H₀^m. Its zero branch for m≥2 is impossible by comparing the 3-adic valuations (one side is an m-th power times a 2-power and the other has 3-adic valuation congruent1 mod m, since gcd(t,v)=1). Thus the elementary ordinary marker threshold in a dyadic-compressed high regime is only log H₀≈(log p)^2/(2n log2). The actual square lift uses the one-sided remainder m=ceil(n/k), divides through by p, and excludes its exact-zero branch; (7) instead gives the full leading constant below.

## 4. Subexponential-height owner consequence

Let p be actual p² owner along any sequence n→∞ with L=log p satisfying log n=o(L) and L=o(n). These include arbitrary fixed stretched-exponential heights exp(n^β), 0<β<1; the bound becomes quantitatively large when L≫sqrt n. For every representation above with u,v coprime and max coefficients H, we have uniformly
                 log H ≥ (1−o(1)) L²/(n log2).       (8)
To verify precisely, fix ε>0 and suppose log H≤(1−ε)L²/(n log2). In this range logH=o(L), thus |t|≤H=o(p), |t|≤u p, and
 k log2 = log((u p−t)/v)=L+log u−log v+o(1)
                      = L(1+o(1)).
Consequently m=ceil(n/k)=(1+o(1))n log2/L and tends to infinity (so m≥2). Then m logH≤(1−ε+o(1))L, and log(m+4)=O(log n)=o(L). This contradicts (7). This proves (8), including arbitrary odd/even exponents since the effective finite zero set is eventually absent. In the meaningful L²/n→∞ regime, actual owner primes therefore have no dyadic approximation u p≈v2^k of coefficient/error height ≤exp((1−ε)L²/(n log2)); the leading threshold is double the ordinary-contact signed-marker one.

One may state a uniform weaker constant over the full possible owner range L≤n log2/2+o(1): if log n=o(L), then logH>(1/2−o(1)) L²/(n log2). Indeed under any fixed coefficient c<1/2, δ=logH/L≤c·L/(n log2)≤c/2+o(1), the lower bound k log2≥L−logH−o(1) gives
 m logH/L ≤ c/(1−δ)+δ+o(1) ≤ c/(1−c/2)+c/2+o(1)<1,
contradicting (7); also k<n and m≥2 since k log2≤L+logH+o(1)≤(1+c/2)n log2/2+o(n). The same calculation permits c<4−2√3, but 1/2 suffices.

This is an actual owner-shape restriction in the large-prime corridor, obtained without statements about the cofactor or ord_p2. Generic owner primes with uncompressible dyadic mantissas are not excluded. It does not prove fixed-shift squarefree infinitude.