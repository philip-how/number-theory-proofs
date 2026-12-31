# Cross-shift normalized field separation for prime-power bases

Companion to [eventual rank-one kernel injectivity](shifted-power-eventual-kernel-injectivity.md). The same logarithmic argument compares distinct fixed shifts, including noncoprime shifts and different bases that are powers of a common prime.

## Statement
Fix a rational prime p and a finite set of fixed nonzero signed integers c_i. Consider positive values p^N+c_i=D_{N,i} y², N≥1, with D_{N,i} positive squarefree. Let K_{N,i}=Q(sqrt(c_i D_{N,i})), a normalized quadratic or trivial field. Then for sufficiently large N,M, uniformly over the finite menu, equality K_{N,i}=K_{M,j} implies
c_i/p^N = c_j/p^M.
Conversely equality of these ratios gives equality of normalized fields, since c_i D_{N,i} represents the rational squareclass of c_i(p^N+c_i), and if both p^N and c_i are multiplied by the same rational p-power, that product changes by a rational square. In particular fixed shifts inequivalent modulo integral powers of p eventually produce disjoint normalized fields. When shifts share the same signed rational squareclass, equality of ordinary parity kernels implies equality of normalized fields, and the same separation applies to the actual ordinary cofactor parity kernels of every removed square divisor.

The result applies to any fixed menu of prime-power bases p^u by taking N=un. It concerns field equality, not field isomorphisms beyond the usual equality of degree-two rational subfields (which are equivalent here), and does not prove fixed-shift squarefree infinitude.

## Proof
Order N≤M and suppose the common K exists. Opposite signs of shifts are impossible since one field would be real/trivial and the other imaginary. Thus assume signs equal. In a fixed embedding use U_{N,i} as in the rank-one note. Its log L_{N,i} equals 2 asinh(√c_i p^{-N/2}) for positive shift or 2i arcsin(√|c_i| p^{-N/2}) for negative shift, with magnitude ≍ p^{-N/2} and height O(N), uniformly in finite menu. The corresponding assertions hold for M,j. For quadratic K, p splits for large exponents and the two opposite finite valuations of U_{N,i} have absolute value r_1=N−v_p(4c_i); likewise r_2=M−v_p(4c_j). Align orientations by conjugating one row if necessary, with logarithm sign σ=±1 for upper row. Then W=U_{M,j}^{σ r_1}/U_{N,i}^{r_2} is a global unit and F=σ r_1 L_{M,j}−r_2 L_{N,i} is its logarithmic difference. Without assuming F nonzero, its magnitude is O(M p^{-N/2}) since r_1=O(N), r_2=O(M).

If F≠0, repeat the weighted proof from the rank-one companion:
- Positive sign: W=ε^j, F=jR with j≠0. Hence M/R≫p^{N/2}, |j|≪M p^{-N/2}/R; the nonzero form σ r_1 L_{M,j}=r_2 L_{N,i}+j log ε has size O(N p^{-M/2}). Matveev with A_1=O(N), A_2=O(R), last parameter ε, B≪1+MN/R, yields M/R≪N log N, contradiction for large N.
- Negative sign: W is a root of unity, F=2π i j/w with j≠0, M≫p^{N/2}. The complex form after multiplication by w and using log(-1)=iπ yields M≪N log M, again contradiction.
- K=Q: U's are positive rational S-units with valuations ±r_i; after aligning, the rational positive unit W=1 would already imply F=0.
Every estimate uses only p and the fixed finite shifts, not the common field. Thus F=0 necessarily for sufficiently large N,M.

As both L values lie on the same positive real or positive imaginary ray and r_i>0, equality F=0 forces σ=+1. It then says |L_{M,j}|/|L_{N,i}|=r_2/r_1. Since M≥N, the right side is bounded below by a fixed positive constant for large N, while the left side is O(p^{-(M−N)/2}) uniformly in shifts. Hence k=M−N belongs to a finite bounded set. For each i,j and possible k, let N→∞. The logarithm ratio tends to sqrt(|c_j/c_i|) p^{-k/2}, whereas r_2/r_1→1. If these limits differ, the equality is impossible for all sufficiently large N (finite choices, uniform cutoff). Therefore c_j/c_i=p^k, since shifts have same sign. This is exactly the asserted ratio equality. In this case the logarithms and r_i are indeed equal, and the field equality is the trivial scale relation.

The proof does not claim that for arbitrary moving shifts the equality F=0 forces equal normalized ratios: the finite menu was used crucially in the limiting step. It also does not compare ordinary parity kernels across shifts of different squareclasses (their normalized fields need not match).
