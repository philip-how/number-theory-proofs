# Elementary odd-c alternating amplified limbs are nonsquares in a uniform linear rank range

AI-assisted proof note, 28 December 2026; separately checked. This is a comparison to the stronger *same squarefree field kernel* rigidity, not a claim of priority for the binomial method. The analogous binary +1 alternating-repunit perfect-power method already occurs in the repository. The present odd-c square exclusion is independent of any actual initial kernel or square owner.

**Theorem.** Fix odd c>1 and let B_c=5+ceil(log₂(10c)). For every odd integer f=2h+1≥3 (not necessarily prime) and integer n≥f+B_c, the integer
  L_f=(2^{nf}+c^f)/(2^n+c)
is not an integer square. Thus the primitive odd-depth amplified prime bank below holds in a larger rank range and does not require the principal-three regulator theorem. The latter's separate, genuinely stronger scope is same-kernel companions with n' and f independent, rather than n'=fn.

**Proof.** Set x=2^n. Here x>4c, x>9c(2h+3), and n>2h+5 by the choice of B_c (2^f≥f+2 for every f≥3). If V²=L_f with integer V>0, then V<x^h because c<x and x^f+c^f <x^{f-1}(x+c). In Q_2 there is the exact square root
  R=c^h (1+(x/c)^f)^(1/2)(1+x/c)^(−1/2),
choosing the convergent binomial roots near1. The bases have 2-adic perturbations of valuation at least n≥3, so the binomial series converge and square to the stated expressions. Since R²=V² in the field, V=±R exactly in Q_2.

Write c_j=(−1)^j binom(2j,j)/4^j and truncate
  S= Σ_{j=0}^{h+1} c^{h-j} c_j x^j .
Each term of the inverse-root series has 2-valuation at least j(n−2), since c is odd and v₂(c_j)≥−2j. Thus the omitted tail has valuation ≥(h+2)(n−2). The numerator root differs from1 by a quantity of valuation at least nf−2, directly from v₂(binomial(1/2,j))≥−2j (its denominator divides 4^j); since f≥h+2, nf−2≥(h+2)(n−2). Hence
  V ≡ ± S (mod 2^{(h+2)(n−2)})
in Q_2. Multiplying by c makes S an ordinary integer: x^j c_j is integral for n≥2 and c^{h+1−j} is a nonnegative integral power for j≤h+1. Therefore c(V∓S) is an integer divisible by
  2^{(h+2)(n−2)} = x^{h+2}/4^{h+2}.

Use |c_j|≤1 and c/x<1/4 to bound
  |cS|≤x^{h+1}/(1−c/x),   |cV|<cx^h,
so their sum is <2 x^{h+1}. But the displayed modulus is >2 x^{h+1} since n>2h+5. Hence the congruence forces V=±S as ordinary rationals.

This is impossible by the opposite real bound. Since the central binomial coefficient is the greatest coefficient of (1+t)^{2h+2}, it is at least 4^{h+1}/(2h+3). The final term of S thus has magnitude ≥x^{h+1}/(c(2h+3)); all preceding terms together have magnitude ≤x^h/(1−c/x)<2x^h. Therefore
  |S| ≥ x^{h+1}/[c(2h+3)]−2x^h > x^h>V,
a contradiction. No square-root denominator claim beyond the explicit cS congruence was used.

## Primitive bank (prime f)

Let f be an odd prime in [n/2,n−B_c], f∤A=2^n+c. Then gcd(A,L_f)=1 by reduction of the alternating sum modulo A; gcd(A,c)=1 implies gcd divides f. Also gcd(L_f,2c)=1 by reduction mod their prime divisors, and f∤L_f by Fermat modulo f (A unit there). For every prime q|L_f, the rational residue 2^n/c has exact order 2f, since its f-th power is −1 and it is not −1. Thus q≡1 mod2f and the supports of different prime f are disjoint. The nonsquare theorem provides at least one such q with odd valuation.

For all n sufficiently large there are ≫_c n/log n prime f in the specified interval satisfying f∤A: take the simultaneous character conditions (2/f)=1, (−c/f)=−1, of unconditional relative natural density 1/4 since Q√2 and Q√(−c) are distinct real/imaginary quadratic fields. Equivalently use Dirichlet's theorem/PNT in the corresponding fixed residue classes. These primes cannot divide A for ANY exponent n. Hence every sufficiently large original row has a bank of ≫_c n/log n distinct genuine full-rank-new primitive primes of odd valuation across its odd-prime amplifiers, regardless of the original cofactor. Orders concern the rational base 2^n/c, not necessarily base2 alone. This does not constrain generic square owners of original fixed 2^n+c, and does not assert that odd valuations must be one.

The [same-kernel regulator theorem](shifted-power-odd-c-same-kernel-rigidity.md) remains a different arithmetic statement: it excludes independent shifted-power companions 2^{n'}+c^f sharing the actual original squarefree kernel in a field-dependent region, even when n' is not the amplified exponent fn.
