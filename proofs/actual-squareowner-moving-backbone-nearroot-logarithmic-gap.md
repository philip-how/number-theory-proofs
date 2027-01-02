# Pointwise moving multiplicative backbone gap near a repeated owner

2 January 2027. A short separate actual pointwise restriction, using the classical Matveev real logarithmic form bound already specified and checked in shifted-powers-large-square-owners-small-radical-density.md. Unlike fixed-S coindex escape, this permits moving integer bases of polynomial height (e.g. the native prime rank itself), at the cost of also controlling the actual complementary cofactor. No graph menu, density, or prime height count required.

Fix b≥2,c≠0, positive constants δ,σ,K and fixed number s≥1 of moving bases. Let n→∞, p actual prime, h≥2 arbitrary integer with p^h|b^n+c, C=(b^n+c)/p^h>0. Assume log p≥δ n^σ (if σ>1 no large contacts). Let a be a nonzero integer offset with |a|≤n^K, and suppose the literal predecessor/successor is

    p−a = k ∏_(i=1)^s D_i^(m_i),

where k positive integer, 2≤D_i≤n^K arbitrary moving integers, m_i≥0 integers. No smooth prime support required of the moving D_i. Then

    log p ≪_(b,c,δ,σ,K,s) (1+log C+h log k) (log n)^(s+1).        (1)

In particular for exponential-height actual depth-two owner with h=2, p−1=k n^m (or k times any fixed number of moving polynomial-height bases), the residual and cofactor cannot both have logarithm o(n/(log n)^(s+1)). For s=1, log C+2 log k≫n/log²n. Thus if the actual cofactor and residual are both of size exp(n^β), β<1 fixed, this sector is eventually excluded pointwise even when the moving backbone is the growing prime rank itself (no support enumeration).

Proof. The literal identity X+c=C p^h with X=b^n gives

    Λ=n log b−h∑ m_i log D_i−log(C k^h)
      = log[X/(C(p−a)^h)].

It is a real logarithm of a positive rational number. Since p exponentially above any polynomial in n and h≤(n log b+O(1))/log p=O_b,δ(n), the actual relation yields

    X/(C(p−a)^h) = (1−c/(C p^h)) (1−a/p)^(-h)
                 = 1+O(h|a|/p+|c|/(C p^h)).

For all large n this is close to 1, so |Λ|≪ (h|a|+|c|)/p. It cannot vanish: equality would imply C[p^h−(p−a)^h]=c. Since a is a nonzero integer, p−a>p/2 for all large n, and h≥2, the absolute difference is at least h|a| (p/2)^(h−1) by the mean value theorem, impossible against fixed |c| and C≥1. Thus 0<|Λ|, with −log|Λ|≥log p−O_K(log n).

Apply Matveev to the nonzero rational form with arguments b, D_i, C k^h (omit arguments 1 and exponent-zero terms), and exponents n, −h m_i, −1. The height bounds are log b a fixed constant, log D_i≤K log n, log(C k^h)=log C+h log k. Also h m_i≤(n log b+O(1))/log 2+O_K(h|a|/p)=O_b(n) because k∏D_i^m_i=p−a, h log p≤n log b+O(1). Hence the coefficient-log factor is O(log n). Matveev's rational real logarithm estimate (Corollary 2.3 in the cited original proof: fixed dimension s+2, height-product times logarithm of the maximum exponent) gives

    −log|Λ| ≪_(b,K,s) (1+log C+h log k)(log n)^(s+1).

Together with the upper smallness bound, and absorption of O_K(log n), this proves (1). This restriction is especially useful when the only large smooth block is a growing rank-prime power n^m, whose support would have radical ≍n and escape the small-radical determinant sieve. For generic coindices no such moving-backbone representation with small residual is known, and no unrestricted native singleton or fixed-shift closure is claimed.
