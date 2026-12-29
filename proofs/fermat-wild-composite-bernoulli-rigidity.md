# Composite-rank Bernoulli rigidity of the actual wild phase

29 December 2026. AI-assisted arithmetic profile theorem; no priority claim. Extends the earlier low-degree polynomial-collapse note; not a generic actual square-owner exclusion.

**Theorem.** For every sufficiently large odd composite rank r, if a prime p satisfies ord_p(2)=2r and p²|2^r+1 and the actual wild phase W(z)=Q_p(1−2^(−2z)) agrees with one polynomial of degree ≤15 on integer representatives 1≤z≤r−1, then W=0 on those representatives. Consequently p≫r³/log^(3/2)(2r), by the full-binomial Teich and finite-log ratio argument in the [preceding note](fermat-native-wild-polynomial-collapse.md). All constants are absolute for this fixed degree limit. The proof uses the actual base 2 at two anchor identities and actual norm identities across composite subgroups. No arbitrary square owner is excluded without the indicated profile.

## 1. Exact subgroup norm and Bernoulli eigenspaces

Put η=2^(−2) modulo p², which has exact order r there. For any divisor d>1 of r, m=r/d, and 1≤z<m, the product formula
    ∏_(j=0)^(d−1)(1−η^(z+jm))=1−η^(dz)
holds as a Teich-root identity; its factors are units. Taking Q_p yields
    ∑_(j=0)^(d−1)P(z+jm)=P(dz)                                  (1)
for physical arguments whenever W=P. If m−1>degree(P) then these equalities imply the polynomial identity over F_p. Reflection P(r−z)=P(z) similarly holds for large r. Let D be the actual degree of P. For a nonconstant polynomial, D is even, hence 2≤D≤14. Comparing leading coefficients in (1) gives d^(D−1)=1 modp.

From the [harmonic recurrence bound](fermat-wild-harmonic-recurrence.md), the exact order r and the square depth imply r−2<(2D+3)(n+1) with n=(p−1)/r. The proof there uses only exact order and CRT, not primality of r, so applies unchanged. In particular p≥c r² uniformly for large r with D≤14, for some absolute c>0.

For later use, the Bernoulli basis diagonalizes (1). For sufficiently large p all denominators in Bernoulli polynomials B_j with j≤15 are units. Write P(z)=Σ_(j=0)^D a_j B_j(z/r). The multiplication identity for Bernoulli polynomials
    Σ_(i=0)^(d−1) B_j((X+i)/d)=d^(1−j) B_j(X)
and the reflection identity B_j(1−X)=(−1)^jB_j(X) are rational polynomial equalities (both follow from their generating series). Thus (1) and reflection imply a_j=0 for odd j, and a_j≠0 requires d^(j−1)=1 modp. In particular a_0=0 since 1<d<p. If f=ord_p(d), any active j satisfies j−1 an odd multiple of f; hence f is odd.

## 2. Ranks with two distinct prime factors

Let q be the least prime factor of r and s any other prime factor. If r grows and P is nonconstant, we have q→∞: otherwise (1) with d=q, valid for r/q→∞, would imply p divides the bounded positive integer q^(D−1)−1, contradicting p≥c r². For large r, r/q and r/s are at least q and thus >D+1. By (1), q and s lie in the multiplicative subgroup of F_p consisting of (D−1)-st roots of unity. This group has cardinality at most D−1≤13. We will exhibit at least14 distinct group elements, a contradiction. Use q<s, qs≤r, q→∞, and p≥c r², p≡1 mod r.

If s³<p, take q^i s^j for i,j∈{0,1,2,3}, omitting (0,0),(3,3). There are 14 exponent pairs. If two monomials were equal modulo p, subtract exponents. In the mixed-sign case the resulting congruence compares positive powers of q and s of exponents at most3; both integers <p and unequal. In the same-sign case invert as needed, obtaining a nontrivial positive monomial congruent to 1. If it uses only one prime its exponent at most3 and its integer value <p. Otherwise it has total degree at most4 because i+j ranges from 1 to 5. It is at most q s³, so the positive integer quotient (monomial−1)/p is <q<s−1 (q and s distinct odd primes). But the monomial is divisible by s and p≡1 mod s; that quotient must be −1 mod s, a contradiction. Thus these 14 reductions are distinct.

If s³≥p, then s≥c^(1/3)r^(2/3) and q≤c^(−1/3)r^(1/3). Take i=0,…,5 for j=0,1 and i=0,…,3 for j=2, totaling 16 monomials. Mixed-sign exponent differences compare powers no larger than q⁵ or s². Both are <p eventually, since q⁵=O(r^(5/3)) and s²≤r²/q²=o(r²). Same-sign differences using both primes give monomials at most max(q⁵s,q³s²)≤max(rq⁴,r²q)=O(r^(7/3)); their quotient after subtracting 1 and dividing by p is O(r^(1/3))<s−1. The same mod-s contradiction applies. Differences using one prime only give values <p. The 16 reductions are distinct, again impossible.

This proves collapse for all sufficiently large odd composite ranks that are not prime powers.

## 3. Prime-power ranks: exact resultant certificates

Let r=q^e, e≥2. As above q→∞ for a hypothetical nonconstant profile; (1) holds for d=q since r/q≥q. Put f=ord_p(q). The conditions in §1 give f odd, f≤13 and p|Φ_f(q). The latter follows because q has exact order f modulo p and p>f. Since p≥c q^(2e), comparison with the size O_f(q^φ(f)) implies φ(f)≥2e eventually. In particular f=1 and f=3 are impossible (also q<p−1). Thus f∈{5,7,9,11,13}. With f≥5 and degree ≤15, the only positive even j≤15 with f|j−1 is j=f+1 (next is 3f+1≥16). By the Bernoulli eigenspace argument,
    P(z)=a B_(f+1)(z/r)
with a≠0.

At the actual base-2 contact the special exponents 1 and (r−1)/2 have equal wild values, because 1−η=3/4 and η^((r−1)/2)=−2 modulo p², with Q_p(2)=0. Thus a cancels, giving
    B_(f+1)(1/r)=B_(f+1)((r−1)/(2r)) modp.
For j=f+1 define the fixed integer polynomial A_f(X) obtained by multiplying
    X^j [B_j(1/X)−B_j((X−1)/(2X))]
by 2^j times the least common denominator of B_0,…,B_j, then dividing all coefficients by their positive common gcd. For p large enough (uniformly over the five f), these scalar operations are invertible modp; hence p|A_f(r)=A_f(q^e).

It remains to check that the two fixed polynomials Φ_f(X), A_f(X^e) have nonzero resultant for every admissible (f,e). Since Φ_f is irreducible over Q, one nonzero coefficient of the remainder modulo Φ_f suffices. The complete table of admissible pairs and the constant term of the exact remainder is:

| f | e | constant term |
|---:|---:|---:|
| 5 | 2 | -34 |
| 7 | 2 | 255 |
| 7 | 3 | -949 |
| 9 | 2 | 1023 |
| 9 | 3 | 675 |
| 11 | 2 | 1365 |
| 11 | 3 | 1365 |
| 11 | 4 | 25290 |
| 11 | 5 | -13661 |
| 13 | 2 | -5797530 |
| 13 | 3 | 2817648 |
| 13 | 4 | 81915 |
| 13 | 5 | 81915 |
| 13 | 6 | -1160690 |

The associated [integer checker](../checks/fermat-wild-composite-bernoulli-resultants.js) reproduces the table from the defining Bernoulli recurrence using exact BigInt rational arithmetic, clears denominators and content, then performs monic polynomial division. In each pair this nonzero constant term proves nonzero resultant (no need to estimate its size). Evaluating a Bézout identity at q now shows that p divides that fixed nonzero resultant. The finite set of pairs forces p bounded, contradicting p≥c r² for growing r. Thus the nonconstant profile is impossible on sufficiently large prime-power ranks as well.

## 4. Constant profile

The actual base-2 anchors also give W((r−3)/2)=Q_p(9)=2Q_p(3)=2W((r−1)/2); a constant W is therefore zero. The same property extends from the order-r subgroup to the full order-2r group by factoring 1−h²=(1−h)(1+h), as proved in the preceding low-degree note. Its shifted ratio set has cardinality ≫min(p,r²/log(2r)) and every ratio is a finite-log zero; the established HBK bound O(p^(2/3)) gives the desired cubic-log lower height. This does not establish either the polynomial profile or the absence of square factors in an arbitrary dyadic row.
