# Sharp short-block squareclass independence for 2^n ± 3

*AI-assisted proof note. An unconditional exclusion of small prescribed odd-valuation prime supports, not a squarefree-infinitude result.*

## Theorem

For all sufficiently large N the squareclasses of the numbers 2^n+3, N≤n≤N+H, are F₂-linearly independent whenever H≤floor(sqrt(2N))−8. More generally, a selection of k distinct rows of which the least is A≥3 and the greatest is B cannot have square product if k is odd, or if the exponent sum is odd; for even k=2r and even sum, it cannot have square product whenever

r(B−A) − A + 2r + (r+1)log₂6 + 1 < 0.

This is for actual fixed shifts; no assumptions about prime-order or Wieferich distributions.

## Proof

Set S=sum n_i. All rows are 3 modulo 8 and are nonzero modulo 3; hence a square product requires k even and S even, by reduction modulo 8 and 3, respectively. Set k=2r, t=2^−B, D=kB−S, and

F(T)=product over i of (1+3·2^(B−n_i) T)^(1/2)=sum_j c_j T^j.

For every j≥0 the exact 2-adic valuation of c_j is −2j+s₂(j), where s₂ is binary digit sum. Indeed the valuation of the binomial coefficient (1/2 choose m) is −2m+s₂(m), from its odd numerator and Legendre's factorial formula. In a product term, the valuation is therefore −2j+sum_i s₂(j_i)+sum_i (B−n_i)j_i, with sum_i j_i=j. Binary subadditivity bounds the first sum below by s₂(j); if any j_i is positive off the unique largest exponent B, the second sum is positive. Thus there is a unique minimum, attained by putting all j at B, so no cancellation at that valuation.

The positive square root of the product is 2^(S/2) F(t). For j<r the scaled jth term has valuation (r−j)B−D/2−2j+s₂(j)≥B−r(B−A)−2r>0 by the displayed condition; its only possible denominator is a power of 2, so it is an integer. The scaled rth term has reduced denominator 2^(D/2+2r−s₂(r)), strictly greater than 1. The truncated sum consequently has distance at least 2^(−D/2−2r+s₂(r)) from every integer.

For the tail, |(1/2 choose j_i)|≤1 and multinomial coefficients are at least one; hence |c_j t^j|≤(sum_i 3·2^−n_i)^j≤(6·2^−A)^j. As A≥3 ensures 6·2^−A≤3/4, the geometric tail denominator is <2 when A≥4. (At A=3, the displayed condition cannot hold, so no separate case is needed.) Multiply the tail bound by 2^(D/2+2r−s₂(r)): using S/2+D/2=rB, it is bounded above by 2^[r(B−A)−A+2r+(r+1)log₂6+1], which is <1. Thus the positive square root is not an integer. For the stated full interval, r≤(H+1)/2; writing L=log₂6, the sufficient inequality H²/2+(3+L)H/2+(4+3L)/2<N holds for H≤floor(sqrt(2N))−8 and all large N; even a larger margin is easily available.

## Weight/support consequences

In any such short block, at least H+1 distinct primes occur to odd valuation, and after deleting any fixed menu Q of primes, the parity matrix has rank ≥H+1−|Q| over primes outside Q. More specifically, the number of rows whose squareclass is supported in any specified menu Q is ≤|Q|, regardless of the size of any square divisor or surviving cofactor. If Q=Q_X is an arbitrary prime menu with |Q_X|=o(sqrt X), partition [X,2X] into O(sqrt X) blocks: only O(|Q_X| sqrt X)=o(X) rows can be 2^n+3=m b² with the odd-valuation prime support of m in Q_X. This controls unrestricted b without needing b prime; the prime menu can contain arbitrarily large primes and m can be exponentially large. In particular, for Y=o(sqrt X log X), the cofactor being Y-smooth after removing any square divisor is impossible on a density-one dyadic proportion, by π(Y)=o(sqrt X). This implication is separate from any prior near-square-root result that bounds the cofactor in magnitude; here only its parity support is restricted. For arbitrary longer intervals, the displayed inequality gives distance bounds for the kernel code of the parity matrix: every nonzero vector in the kernel has weight exceeding any K for which K(H+2+log₂6)/2+log₂6+1<N. This supports standard coding-theoretic rank estimates for sparse selected rows.

The case mod 8 and mod 3 is essential in this simple exact proof. This does NOT bound unrestricted singleton p² owners: if the cofactor has unrestricted odd support it can carry the independent classes. Distinguish prior pairwise (all-row) squareclass injectivity and near-root squarefree-kernel height from the simultaneous rank bound proved here.

## Mixed signs and simultaneous pairs

The same theorem holds for an arbitrary choice of sign at each distinct exponent. Modulo 8, the signs are 3 and 5, and a square requires even counts of each. Modulo 3 both signs remain (−1)^n. The coefficient audit uses the same valuations because −3 and +3 are both odd, and the analytic bound uses their common absolute value. Thus a prescribed prime menu cannot support significantly more cofactors if allowed to choose a sign separately at each row; both individual sign counts are already bounded, but the transversal result bounds their union without a factor two.

One may also include BOTH signs at EVERY second exponent in an interval of length floor(sqrt(2N))−8. More generally take distinct exponents spaced at least two apart and allow one or both signs at each. For a given mask group pairs at a shared exponent n: their factor in F(T) is (1−9·2^(2(B−n))T²)^(1/2). Write j_i for the degree assigned to group i. For a pair nonzero terms have j_i even and valuation −j_i+s₂(j_i/2)+(B−n)j_i; for singleton groups the former formula remains. If the group at largest exponent B is a singleton, the former unique minimum proof remains valid since each positive pair assignment adds j_i to the baseline −2j_i+s₂(j_i).

If the top group is paired, let s be the total assigned degree to singleton groups, and g≥2 the least gap B−n among singleton groups (if any). Every term of degree j has valuation at least −j+(g−1)s+s₂(s)+s₂((j−s)/2), with j−s even. For even j the unique minimum comes from s=0 and all j on the top pair: its valuation is −j+s₂(j/2), and every s>0 is strictly worse by binary subadditivity and g−1>0. For odd j with singletons present the unique minimum comes from s=1 at the highest singleton, and all j−1 at the top pair: the valuation is −j+g+s₂((j−1)/2). Indeed s₂(s)=1+s₂((s−1)/2) for odd s, and subadditivity gives excess at least (g−1)(s−1). Within s=1, shifting the one unit to any lower singleton, or paired weight to any lower pair, strictly increases the valuation.

As before k=2r and S must be even. If r is odd and there are no singleton groups then the product of r same-exponent pairs is 7 modulo 8, so it is not square. Otherwise c_r is nonzero. If r is odd and the top group is paired, even k guarantees at least two singleton groups, whence D/2≥g; the scaled rth coefficient has valuation at most −r+s₂((r−1)/2)<0. In all other cases the explicit valuation also gives a strictly negative valuation for this coefficient. Lower scaled terms are integers under the same sufficient spacing inequality as before (the bound v₂(c_j)≥−2j suffices), and the reduced denominator of the fractional rth term is at most 2^(D/2+2r). For the tail, count both signs with absolute weights: their sum is at most 8·2^−A because the underlying exponents are spaced by ≥2. In consequence squarehood is excluded by rH−A+5r+4<0, H=B−A. For both signs at every second exponent there are ≤ H+2 picked rows, hence r≤H/2+1 and the claimed interval length gives the inequality for large N.
