# Polynomial native-rank exclusion of the actual private-owner branch

1 January 2027. This strengthens the direct original-owner reciprocity/private dichotomy to a density-one polynomial lower bound on the genuine native rank of every nonreciprocal actual owner. It also removes the finite exponent-factor exception from the reciprocal square-lift part of that dichotomy. No known or unknown Wieferich primes are omitted, and no upper bound on the prime's height is assumed.

Fix odd C>1 and a finite menu of fixed positive integers u_s, s=1,...,R. Let r be a large odd prime. Consider a genuine prime contact p|2^r+C^(u_s), with actual d=ord_p(2), D=ord_p(-2), and intrinsic reciprocal quotient order
    Q_p=ord_(F_p^×/<C>)(-2).
As in the preceding theorem, Q_p divides r, hence is 1 or r. For p in the private branch Q_p=r, the following holds.

(1) Pointwise, p≡1 mod r, r|d, and
    d >>_(C,u_s) r log p.
In particular p >>_(C,u_s) r log r. Its row is private across all prime exponents, and for all sufficiently large r its color label is also private among the finite shifts.

(2) Let H=H(X)>=1 with H=o(sqrt X). There is a density-one bank of prime rows r in [X,2X] such that EVERY private-branch actual first-power contact, in every menu color, has
    d>X H.
Equivalently d<=X H forces Q_p=1 on these rows, even if p is arbitrarily large. In particular for any fixed epsilon>0, one may take H=X^(1/2-epsilon) when 0<epsilon<1/2 and obtain d>X^(3/2-epsilon). Also for H=h sqrt X with fixed h>0, the excluded relative fraction is O_(C,menu)(h²) (and trivially at most one); h can be made arbitrarily small.

(3) If d<=X H square owners are considered, every such actual owner on the retained bank belongs to the FIXED reciprocal recurring-square family C^v+2. No exception for p dividing any exponent u_s is needed for this statement. Thus any actual square owner outside that fixed reciprocal recurring bank has d>X H and, because d|p-1, p>X H also. The private owner is not merely of high height; its true native period exceeds this polynomial threshold. Both rank and height cutoffs are unconditional, and can be intersected with any other fixed-menu bank at an additional o(Pi_X) loss.

## 1. Exact cofactor inventory at the private branch

Write g=-2 modulo p. From the contact g^r=C^(u_s), and Q_p=r, r divides D. Put f=D/r. In a cyclic group the order of g^r is exactly D/gcd(D,r)=D/r=f. Therefore
    ord_p(C^(u_s))=f,
    p | C^(u_s f)-1.
The latter is a nonzero fixed-base power difference. Also D<=2d because -2 is the product of 2 and an element of order two; thus f<=2d/r. Since p divides C^(u_s f)-1 we have log p < u_s f log C, giving
    d >= rf/2 > r log p/(2u_s log C).
This establishes (1). For odd p, r|D implies r|d because r odd; d|p-1. Same-row color privacy and distinct-prime-row privacy follow from the preceding quotient proof.

For comparison one can also use the full p-1 cofactor E=(p-1)/r, which is even. Raising 2^r=-C^(u_s) modulo p to E gives p|C^(u_s E)-1, hence p-1>r log p/(u_s log C). If the contact is a square owner and p is base-two Wieferich, then 2^(p-1)=1 mod p², and raising the actual square congruence to E gives p²|C^(u_s E)-1. This doubles the logarithmic lower bound on E in the common-W private branch. The intrinsic f argument below is stronger for counting, since f may be much smaller than E.

## 2. Count every private native-rank contact up to XH

Suppose X<=r<=2X and d<=X H. Then f=D/r<=2H. Every possible p is >=r+1>X (as r|p-1), and divides C^(u_s f)-1. For each fixed f and color s, the number of distinct primes p>X dividing that integer is at most
    log(C^(u_s f)-1)/log X <= u_s f log C/log X.
No restriction on the sizes of those primes is needed beyond the lower bound p>X. For each such p and f, D=ord_p(-2) is intrinsic to p, and there is at most ONE possible row r=D/f. We need not assert it is prime or in the desired interval to get this upper bound.

Summing over f<=floor(2H) and all finitely many colors, the number of prime rows incident to ANY private contact of rank d<=X H is therefore
    O_(C,menu)(H²/log X).
Since Pi_X~X/log X, its relative fraction is O(H²/X), tending to zero for H=o(sqrt X). Removing those rows proves the simultaneous bank statement. At H=h sqrt X the same estimate gives O(h²). This is an actual private-rank inventory, not merely a bound on ordinary lifted periods or a union over growing candidate shifts.

Independently, the p-1 cofactor method would give the same cutoff for prime HEIGHT p<=X H: E=(p-1)/r<=H, p>X divides C^(u_s E)-1, and r=(p-1)/E is determined uniquely by p,E. The intrinsic f argument proves the stronger true-rank exclusion for arbitrary p.

## 3. Reciprocal square recurrence without exponent exceptions

If Q_p=1 then there is a tame fixed reciprocal contact C^v=-2 modulo p. Suppose now the original contact is an actual square owner. Necessarily p≠r for all sufficiently large r in the fixed menu, because if p=r, Fermat would force r|2+C^(u_s), a fixed positive integer. Thus r is a unit modulo p. The Fermat quotient identity from the square relation is
    r q_p(2)=u_s q_p(C) mod p.
If C is ordinary, the tame reciprocal contact lifts to square depth and recurs, irrespective of the status of base 2 or whether p|u_s. If C is Wieferich, the identity forces 2 Wieferich as well, since r is invertible; then the tame reciprocal relation lifts modulo p² by injectivity of Teichmüller reduction. In both cases p is a genuine recurring square owner of C^v+2. No need for p∤u_s. This sharpens the earlier statement's harmless finite exception.

Conversely if Q_p=r>1 there is no tame reciprocal contact at all, hence no recurring reciprocal square contact; the two alternatives for actual square owners are exhaustive and disjoint at all sufficiently large prime rows. Combining with Section 2, the retained bank has no nonreciprocal square owner with native order <=X H.

For example C=3,u_1=1 gives the actual fixed +3 translate 2^r+3 (of 2^r+1). For density-one prime rows all actual square owners below native order X^(3/2-epsilon) recur in the FIXED 3^v+2 family. Should that reciprocal square bank be finite, the preceding theorem's fixed progression r=1 mod M avoids all of it since 2+3=5 is squarefree. The progression has a positive prime density by the fixed-modulus prime number theorem, and intersection with the present density-one rank bank still leaves a positive fraction of all prime rows. Under eventual nonsquarefreeness of the original fixed +3 shift, every such row must then have a genuinely private actual square owner with d>X^(3/2-epsilon).

## Scope

This gives a direct polynomial native-rank barrier for the isolated actual-owner branch and a bilateral fixed-family alternative. It does not exclude owners beyond the rank threshold, assert a finite reciprocal square bank, or prove any original fixed shift squarefree infinitely often. The source inventory bound is quadratic in the cofactor f cutoff, so the present argument alone has a sqrt X cofactor barrier; improving that requires a sharper bound on distinct prime factors of C^(u_s f)-1 that also satisfy the actual private order and prime-row constraints.