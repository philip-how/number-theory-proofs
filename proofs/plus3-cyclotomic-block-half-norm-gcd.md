# Half-norm actual gcd gap for every cyclotomic dyadic block

31 December 2026. A stronger, simpler direct theorem superseding the coefficient-remainder cyclotomic gcd screen. No growth assumption on the auxiliary cyclotomic index, and improves the near-full prime-factor gap from half a dyadic block to half the ENTIRE cyclotomic norm. Applies to all actual rows and to any shared power depth. No generic owner exclusion.

Fix x=2^k, k≥1, any j≥1, and any n≥1. Let
      G=gcd(Φ_j(x),2^n+3),   d=φ(j).
Write n≡a k+b mod k j, for arbitrary choice of integer a and b≡n mod k; put j'=j/gcd(j,a), with gcd(j,0)=j, and d'=φ(j').

Then the exact divisibility is
       G | (2^(b_+))^(d') Φ_(j')(-3·2^(-b)),          (1)
where b_+=max(b,0). The displayed rational-looking quantity is a nonzero rational integer. In particular
      G ≤ (2^(b_+)+3·2^(b_−))^(d'),                   (2)
where b_−=max(−b,0). Uniformly choosing b from its residue modulo k yields
                       G ≤ (sqrt(3x)+3)^d.           (3)
The simpler (4 sqrt x)^d follows without optimizing the sign. There is no coefficient-height condition or bound on j.

Proof: G is odd and divides x^j−1, since Φ_j(X)|X^j−1. Thus 2^(k j)≡1 mod G and actual contact gives x^a≡−3·2^(−b) mod G; negative a can be reduced modulo j. For every primitive j-th root ζ, ζ^a has exact order j', hence Φ_j(X) divides Φ_(j')(X^a) over Z[X] if a≥0 (use the reduced 0≤a<j representative). Thus Φ_(j')(x^a)≡0 mod G. Substitute the actual residue and clear the invertible power of two to obtain (1). Its numerator is the norm/product over primitive j'-th roots of the factors −3·2^(b_−)−ζ·2^(b_+), none of which is zero because a rational number of the form −3·2^(-b) is never a root of unity. Taking absolute values proves (2). To get (3), take r∈[0,k−1] the representative of n mod k. If 2^r≤sqrt(3x), choose b=r and bound 2^r+3≤sqrt(3x)+3. Otherwise choose b=r−k; then 3·2^(k−r)+1<sqrt(3x)+1. In either case d'≤d because j'|j, and (3) follows.

## Near-full prime factors and arbitrary depths

For every x≥2 and j≥1 the uniform cyclotomic product bound gives Φ_j(x)≥(9/32)x^d: use product formula for positive exponents and bound ∏(1−x^(−e)) by (1−1/2)(1−1/4)(1−Σ_(e≥3)2^(−e))=9/32, with inverse factors ≥1 (j=1 immediate). If a prime p is a factor p=Φ_j(x)/u, then any actual ordinary contact p|2^n+3 must satisfy
       u ≥ (9/32) x^d / (sqrt(3x)+3)^d
         = (9/32) [ x^(1/2)/(sqrt3+3/sqrt x) ]^d.
Thus, uniformly as k→∞ and for ARBITRARY growing j, a complementary factor with log u ≤(1/2−ε) d log x is impossible for any actual n (any fixed ε>0). The previous coefficient-remainder method only excluded u up to x^(1/2−ε); this is half the ENTIRE norm, x^(d/2−o(d)), not one block. In particular a prime exceeding Φ_j(x)^(1/2+ε) cannot be an actual contact for large k uniformly, with the small log Φ_j vs d log x difference absorbed. For exact shared power h, if p^h | Φ_j(x) and p^h |2^n+3, then
       p ≤ (sqrt(3x)+3)^(d'/h) ≤ (sqrt(3x)+3)^(d/h).
Here d' corresponds to the optimized choice of b; changing b by k can change a and d'. The n-dependent bound with that choice is often stronger.

The argument works verbatim for any fixed signed odd |c|≥3 by replacing 3 by c in the numerator and |c| in size bounds; the optimized factor is sqrt(|c|x)+|c|. It fails at multiplicatively dependent shifts where the rational argument could be a root of unity. For plus-three this is an unconditional actual-owner restriction on cyclotomic block factors, independent of native ordinariness and owner depth, but arbitrary owner primes need not possess such a near-full representation. No fixed-shift squarefree-infinitude theorem follows.