# Uniform quadratic-kernel recurrence under growing signed factorial shifts

*AI-assisted research note, 31 December 2026; independently checked. No priority claim.*

This extends the [fixed-shift split-prime Gram multiplicity](factorial-rough-quadratic-kernels.md) to arbitrary growing shifts, including non-squarefree signed shifts and rational normalization. It complements the higher k≥3 moving-shift field recurrences. This is a bound on common normalized quadratic classes, not an exclusion of an isolated actual prime-square owner.

Fix large X and Z≥1 with log Z=o(X) (indeed log Z≤δ₀ X for sufficiently small absolute δ₀ suffices). Consider pairs (n,c), X≤n≤2X integer, 0<|c|≤Z integer, and positive normalized value

    F_{n,c} = n!/|c| + s,  s=sign(c).

For a fixed positive squarefree integer D, suppose F_{n,c}=D x_{n,c}² with x positive rational. Then there are O(log² X) distinct normalized values in this class, uniformly in D and Z. The number of pairs (n,c), or of physical rows with any such c, is

    O(log² X (1+log Z/log X)).

For example polynomial shifts have O(log² X) pairs per class; shifts with log Z=o(X/log X) have o(X) pairs per class. For any fixed degree bound d, the same bounds multiplied by d hold for all normalized square roots lying in any real number field K of degree at most d, because the number of squareclasses represented in K is at most d. No fixed quadratic square-root field can therefore contain a positive-density family of these normalized shifted factorial radicals under log Z=o(X/log X). Equal normalized values, which can be genuinely repeated by moving the shifts, are accounted for explicitly.

## Denominators and common sign

If x=a/b positive rational in lowest terms and D a positive squarefree integer, then b divides |c|. Indeed if v_p(b)=u≥1, the valuation of D x² is v_p(D)−2u<0, and (n!+c)/|c| has valuation at least −v_p(c), so 2u−v_p(D)≤v_p(c) and hence u≤v_p(c) because v_p(D)≤1 and u≥1. This uses no assumption c divides n!.

Throughout the dyad, v_3(n!)−v_3(c)>0 for large X because v_3(n!)≫X and log Z=o(X). Thus D x² is a 3-adic unit congruent to s modulo 3; squarefreeness of D forces both D and x to be 3-adic units (the valuation v_3(D)+2v_3(x)=0 implies v_3(D)=v_3(x)=0). If two pairs with the same D have opposite normalized signs, their ratio of x² values is −1 modulo 3, impossible. Hence all pairs with the same D have the same sign s in this dyad. This holds also in the small absolute δ₀ X extension.

## Weighted sign vectors in a short row window

Work in integer rows M≤n_i≤M+H with X≤M≤2X and H≤δ M/log(2M), where δ>0 is a sufficiently small fixed absolute constant. Select one representative per distinct F_{n,c} in the fixed class D, so all x_i are distinct; there may be multiple selected shifts at the same row.

For p≤M prime put
    e_p=v_p(M!)−1_{p=2},   w_p=e_p log p,    W=Σ_{p≤M}w_p=log(M!)−log2.
Each e_p>0 at large M. Call p good for i if v_p(M!)−v_p(c_i)>0 for odd p; at p=2 use v_2(M!)−v_2(c_i)≥3 (always satisfied for all i when log Z=o(X), or small δ₀ X). At a good prime, D x_i² is a p-adic unit close to s, and again D and x_i themselves are units. There exists r_p∈Z_p^× with r_p²=s/D: for odd p this is Hensel lifting its square residue, and for p=2 it follows from x_i² D≡s mod8 and the standard square criterion for odd 2-adic units.

Choose one r_p for each p good for at least one i. For each good odd p and i there is a sign σ_{i,p}∈{−1,1} such that

    v_p(x_i−σ_{i,p} r_p) ≥ v_p(M!)−v_p(c_i).

This follows by factoring D(x_i−r_p)(x_i+r_p)=n_i!/|c_i|, whose valuation is at least the displayed depth; exactly one factor is p-divisible because p odd and r_p a unit. At p=2 both factors are even and exactly one has valuation one (their difference is twice an odd unit), so choose the other sign and obtain

    v_2(x_i−σ_{i,2} r_2) ≥ v_2(M!)−v_2(c_i)−1.

Uniformly the right side is e_p−v_p(c_i). For a bad prime give any sign to i. If p is bad for one i, then max(v_p(c_i),v_p(c_j))≥e_p, except the 2-adic case which is always good in this range.

Define the unit real vector v_i with p coordinate σ_{i,p} sqrt(w_p/W). For two distinct representatives i,j, let A be the weight sum w_p over agreeing signs, B the sum over disagreeing signs, so A+B=W and the inner product is (A−B)/W.

For both good primes with agreeing signs, v_p(x_i−x_j)≥e_p−max(v_p(c_i),v_p(c_j)); for disagreeing signs the same lower bound holds for x_i+x_j. Put C=lcm(|c_i|,|c_j|) and b=lcm(denom x_i,denom x_j), so b divides C. The numbers b(x_i−x_j) and b(x_i+x_j) are nonzero integers. Multiplication by b does not decrease any prime valuation. At bad primes the weight lost by dropping the condition is at most max(v_p(c_i),v_p(c_j)) log p. Hence, using all good primes in the relevant group and charging the possible losses to log C,

    A ≤ log |b(x_i−x_j)| + log C,
    B ≤ log |b(x_i+x_j)| + log C.

The arch bound x_i²=(n_i!/|c_i|+s)/D≤(M+H)!+1 gives |x_i±x_j|≤2 sqrt((M+H)!+1). Since log b≤log C≤2 log Z, both A,B are bounded above by

    (1/2)log((M+H)!)+4 log Z+O(1).

It follows that

    |<v_i,v_j>| ≤ (H log(M+H)+8 log Z+O(1))/W.            (1)

The crucial point is that the 2-coordinate weight has not been discarded: w_2/W~log2/log M. Choose δ small so H log(M+H)≤(log2/4+o(1))M, and then use log Z=o(X) (or logZ≤δ₀ X with δ₀ chosen small enough). For all large X, (1) is at most w_2/(2W). If J distinct representatives are present, the Gram matrix top eigenvalue is at least J w_2/W (use the rank-one contribution of its 2-coordinate column), and at most 1+(J−1)w_2/(2W) by the row-sum bound. Therefore J≤2W/w_2=O(log X).

Partition the dyad into O(log X) windows of length ≍δ X/log X (allow smaller last window). This proves the O(log² X) bound on distinct normalized values. No arch height of D entered.

## Multiplicity of a normalized value and field count

For given normalized F+s and common sign s, if two pairs at rows i<j attain the same value then
    |c_j|/|c_i|=j!/i! ≥ X^(j−i),
so j−i≤log Z/log X. At a single row the absolute shift is uniquely determined by that value and sign. Thus there are at most 1+floor(log Z/log X) pairs per normalized value, giving the asserted pair/row bound.

Finally positive rational square classes whose square roots lie in a real number field K form a subgroup of Q^×/Q^{×2}. Any r independent classes generate a multiquadratic subfield of degree 2^r contained in K. Hence there are at most [K:Q] such classes. Applying the uniform result to their positive squarefree representatives proves the field version.

This proof does not give eventual injectivity or finiteness for one fixed quadratic field (even c=1), and it does not bound a generic owner p² where the parity kernel D is huge and varies freely. Its new content is uniform pair/label recurrence for a fixed D under rational normalization and growing signed shifts, extending the existing fixed-shift Gram method.