# Density-zero sparse own-base cofactors at actual high factorial squareowners

1 January 2027. Direct application of the growing-degree weighted-root-label Gram estimate to the true quotient of an actual factorial squareowner, allowing unbounded polynomial degree. This concerns sparse cofactor shapes in the actual owner's base, not a sparse representation of the owner itself. No abc, no EffectiveSubspace input.

Fix nonzero integer c, F=n!/|c|, s=sign(c), fix an integer r≥1, and fixed 0<θ≤1 and γ≥0. Suppose that an actual odd integer P>1 (not necessarily prime) satisfies P²|F+s, log P≥n^θ, and its actual positive quotient Q=(F+s)/P² admits an integral Laurent-free polynomial representation Q=G(P) with at most r nonzero coefficients, each of absolute value ≤n^γ, but otherwise arbitrary nonnegative exponents and arbitrary degree. If
  (r+4)(1−θ)+rγ<1,
then the number of such physical rows n∈[X,2X] is
 O_{c,r,θ,γ}(X^{(r+4)(1−θ)+rγ} (log X)^{r+6}).
In particular such profiles are absent on relative-density-one rows in every sufficiently large dyad. This extends to the unnormalized quotient (n!+c)/P² by using that exact row instead.

Proof. For n∈[X,2X], P≥exp(X^θ), so for large X all nonzero coefficients have magnitude much less than P. If G has degree j and leading coefficient a_j≠0, the sum of all lower terms has absolute value at most (2X)^γ(P^j−1)/(P−1)=o(P^j). This is also immediate for degree 0. As Q>0, its leading coefficient is positive, and Q≥P^j/2. The true equation P²G(P)=F+s then gives P^(j+2)≤2(F+s), whence j+2 ≤ O(X^{1−θ} log X)=:D (enlarge constants for dyadic ranges). No degree assumption is needed to establish D: exponentially large base prevents cancellation with small integer coefficients.

For each fixed polynomial G of degree at most D, the exact equation |c|(T²G(T)−s) evaluated at T=P equals n!, degree d=j+2≥2. Coefficient absolute values are ≤O_c(X^γ+1), so U=1+log H₀=O_{c,γ}(log X). The [growing-degree Gram theorem](factorial-opposite-owner-carry-depth-catalogue.md) gives O(d^4 (log X)^2) rows uniformly when d^4(U+log d)=o(X), which holds because the stipulated inequality in particular implies 4(1−θ)<1. There is no requirement of irreducibility or distinct roots, and no unbounded error constants with d.

The number of possible G is O_r(D^r (1+X^γ)^r): choose up to r distinct exponent positions in [0,D] and each nonzero signed coefficient. Summing O(D^4 log²X) over the catalogue yields O(D^{r+4} X^{rγ} log²X)=O(X^{(r+4)(1−θ)+rγ} (log X)^{r+6}). Under the displayed strict inequality this is o(X).

For constant bounded signed alphabet γ=0 and r fixed, this treats owner logarithmic heights at least n^θ for any θ>1−1/(r+4), including unbounded cofactor degrees of order n^{1−θ} log n. At fixed θ and γ, it yields a lower bound on the number of nonzero low-height coefficients of any such representation outside density-zero rows. It says nothing if coefficient size is comparable to P, and neither forces a low-alphabet expansion nor excludes the original high squareowners in general.