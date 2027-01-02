# Uniform actual same-parity-kernel multiplicity from elliptic rank and local digits

2 January 2027, 07:30 pass. A direct row-count consequence of the exact +3 2-adic torsion-coset computation, not a universal squareowner exclusion. It improves the simple same-kernel spacing count when parity kernels are polynomial-sized or have few prime factors.

  L(Q_k):=log_E([3]Q_k) has v2=k−1.                       (A)
The exact primitivity proof also shows that when rank E_T(Q)=1, there is at most ONE such k≥3 for this T and r, at any height: all Q_k would be primitive generators up to sign and have distinct x-coordinates. Rational torsion on these +3 curves is absent as previously checked.

For arbitrary rank d=rank E_T(Q)≥1, we claim a uniform quantitative stronger count in any dyadic k interval [R,2R], R sufficiently large:
  # {k in [R,2R] with sf(2^(3k+r)+3)=T}
     ≪ d² log(2+dR).                                     (B)
The constant is absolute across T and r (among the three fixed curves after twisting). By the independently computed full 2-Selmer bound in proofs/dyadic-plus3-exact-rational-2selmer-prime-kernel.md, d≤d_T+1≤2ω(T)+1. Thus (B) is O((1+ω(T))² log(2+R(1+ω(T)))). In particular for every fixed A, every T≤R^A has multiplicity O_A((log R)^3/(loglog R)^2), uniformly in T, on the given r and interval.

Proof. Under the isomorphism over Q(sqrt T) to the fixed E_B:y²=x³+B, all rational E_T points have normalized coordinates of degree≤2. The fixed Néron–Tate height comparison and Northcott imply a uniform positive lower bound c_B>0 for canonical height of every non-torsion point of degree≤2 on that fixed curve: bounded canonical height gives bounded x-height, which with degree≤2 gives a finite set of x-coordinates, hence finitely many points. The positive heights of non-torsion points in any bounded-height finite set have a positive minimum; take the minimum with the chosen bound threshold. Thus the free Mordell–Weil lattice with Euclidean norm sqrt(hat h) has shortest nonzero vector length ≥c>0 uniformly across these T. Every actual Q_k with R≤k≤2R has canonical height O(R) uniformly by the same normalized x-coordinate height comparison (x/T=2^(k+r)). Its norm is therefore at most C sqrt R.

For any collection d+1 of such Q_k, let Λ be the subgroup they generate in the free Mordell–Weil lattice and let its rank be s≤d. We have s≥1, and its covolume in its span is at least the volume of the s-ball of radius c/2, by Minkowski's convex body theorem applied to radius c and the shortest-vector bound. This lower bound is ≥(c'/sqrt s)^s for an absolute positive c' (standard volume formula or inscribed cube of side c/sqrt s). Take s independent actual vectors plus one extra vector, and express them in a basis of Λ. Every s-column minor of this s×(s+1) integer matrix equals the signed Euclidean volume of those columns divided by covolume Λ, so its absolute value is bounded by
  (C sqrt R)^s / (c'/sqrt s)^s ≤ (C' sqrt(sR))^s.
A nonzero integer relation between the s+1 vectors is given by the alternating s-minors, including zero coefficients if some minor vanishes; at least one minor is nonzero by rank s. Extend with zero coefficients to all d+1 selected points. The dyadic valuation of each nonzero coefficient is nonnegative and at most
  M=C_0 d log(2+dR)
for an absolute C_0, by enlarging for s≤d. This linear relation is exact because rational torsion is absent (or its log would vanish anyway).

Now if the d+1 chosen k's are separated pairwise by more than M+1, applying the additive homomorphism [3] followed by the formal log to their relation gives a sum of nonzero terms with a unique smallest dyadic valuation. Indeed the coefficients add valuations between0 and M, whereas the k−1 depths in (A) are spaced by more than M. Such a sum cannot vanish in Q2, contradiction. Hence one cannot greedily choose d+1 rows with consecutive selected gap greater than M+1. Starting the greedy procedure at the smallest remaining row and deleting those within M+1 to its right yields at most d disjoint such clusters, each containing at most floor(M)+2 integer indices. This proves (B).

The bound is on actual equal parity kernels, including arbitrary erased z and all ordinary/wild owner profiles. It does not bound the number of distinct T's in such rows and so does not alone resolve squareowner rarity. The rank-one exact one-row conclusion is stronger and holds globally per r, not only in dyadic intervals.
