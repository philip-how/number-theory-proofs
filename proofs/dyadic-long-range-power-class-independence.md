# Independent squareclasses in short and long shifted-dyadic row blocks

31 December 2026. Partial structural result; not a proof of Erdős #1102.

For fixed nonzero integer c put A_n=2^n+c, positive for all large n. A squareclass relation among rows is a nonempty subset of distinct indices whose product is a rational square, equivalently an integer square. The main examples are c=3, for which the entire block of length nearly sqrt(N) is independent, and far more dispersed subsets of growing size in long blocks have no relation.

## 1. Local squareclass independence of entire square-root-length row blocks

For any fixed odd c nonzero and 0<γ<1, let N tend to infinity and H<=γ sqrt(N). For every nonempty subset of distinct rows n_i in [N,N+H] whose total index sum is even, the product ∏(2^{n_i}+c) is not a square, for all sufficiently large N uniformly over subsets. For c=3, the restriction on the index sum can be removed: if it is odd then the product is 2 mod 3. Thus the entire block of floor(γ sqrt(N))+1 distinct plus3 actual rows is linearly independent in Q^*/Q^{*2}. In particular their parity-kernel prime incidence matrix over F_2 has full row rank and at least that many distinct primes appear with odd valuation across the block. This implies independence modulo every power of 2 as well, by repeated division of the exponent vector after reducing a putative relation modulo squares.

Proof: write the subset size r, n_i=N+d_i, 0<=d_i<=H, Δ=∑d_i, A=(rN+Δ)/2 integral. Put
 F(t)=∏_{i=1}^r (1+c 2^{-d_i}t)^{1/2}=∑_{j>=0} b_j t^j.
Every coefficient b_j has denominator dividing 2^{(H+2)j} by the binomial denominator formula and multiplication, and absolute value at most (r|c|)^j: each weak composition of j among r summands contributes at most |c|^j and their number is at most r^j (choose a sequence assigning j labelled slots). These bounds also work for c any fixed nonzero integer. The positive square root of the product is S=2^A F(2^{-N}).

Let s=floor(r/2). For j<r/2, the term b_j 2^{A-jN} is integral since A-jN>=N/2 and the coefficient denominator exponent (H+2)j<r(H+2)/2<N/2 for all large N. Indeed r<=H+1 and r(H+2)<=γ^2 N+O(sqrt(N)).

If r is even, check j=s=r/2. If that term is noninteger, the partial sum through j=s has distance to any integer at least 2^{-(H+2)s} (earlier terms integral, A-sN=Δ/2>=0). The absolute tail from j=s+1 is <=
 2^{A+1} (r|c| 2^{-N})^{s+1}
by a geometric series, for sufficiently large N. Relative to the unit distance, this is <=2^{-N+rH+O_c(r log(r+1))}, tending uniformly to zero since γ<1, r<=H+1 and r log(r+1)=O(sqrt(N)log N)=o(N). Thus S noninteger.

In every remaining case all terms through s are integral. Some b_j with s<j<=r is nonzero: otherwise squaring the degree <=s truncation would give the polynomial ∏(1+c2^{-d_i}t) exactly (agreement through all coefficients of degree <=r), impossible since its r roots are all distinct, hence simple. Let J be the first such j. Its contribution has magnitude at least 2^{A-JN-(H+2)J} and at most 2^{A-JN+J log_2(r|c|)}. The latter is <=2^{-N/2+rH/2+O_c(r log(r+1))}=o(1), since J>r/2. The rest of the tail, divided by the former lower bound, is <=2^{-N+rH+O_c(r log(r+1))}=o(1) by the same geometric estimate. Consequently the departure from the integral leading sum is nonzero and has magnitude less than 1, so S noninteger. This covers all subsets with integral A. For c=3 and A half-integral, the product is congruent to ∏2^{n_i}=2^{∑n_i}≡2 mod 3, impossible for a square. Full block independence follows.

The quantitative independence claim is distinct from the pair-spacing result in [the companion note](shifted-dyadic-power-free-kernel-gaps.md): it rules out arbitrary sizes of local squareclass relation, up to the entire block length. It does not imply that any row is squarefree, because a row can have both an independent parity kernel and an even prime valuation.




## 2. Long-range theorem with uniform growing relation length

Fix nonzero integer c and k>=2. There is a constant B_{c,k}>0 such that whenever r>=1, C>=1 and
 log N >= B_{c,k} r^2 log(r(C+1)),
distinct integer indices n_1,...,n_r in [N,CN] and weights e_i∈{1,...,k-1} with ∑ e_i n_i divisible by k cannot satisfy that ∏ A_{n_i}^{e_i} is a kth power. All sufficiently large N satisfying this bound are covered; B can absorb fixed small thresholds. The logarithms here may be natural. For c=3, k=2, the weighted-total-index condition is unnecessary, since odd total index gives product 2 mod 3. It is also unnecessary for plus3 relations modulo any power of 2, by repeated reduction modulo squares.

For fixed C>1 this excludes every squareclass relation in plus3 of length r<=a sqrt(log N/log log N) for sufficiently small fixed a>0. For fixed r one can choose C=N^δ with δ>0 small depending on r,c,k, yielding a superlinear spread. Growing r and C are simultaneously permitted by the displayed bound. This is not a claim of full independence of a whole linear or superlinear block.

## 3. Laurent expansion and finite rank-stable separation

Suppose a kth-power relation exists and put A=∑e_i n_i/k (integer by hypothesis). Fix integer J=ceil(r(k-1)(C+1))+2. For nonnegative multiindices j with total degree |j|, put
 a_j = ∏_i binom(e_i/k,j_i)c^{j_i}, L_j=A-∑_i j_i n_i.
The positive kth root S of the relation has expansion
 S = ∑_{|j|<=J} a_j 2^{L_j} + R,
 |R| <= 2 (r max(1,|c|))^{J+1} 2^{A-(J+1)N}.
Indeed sum of coefficient magnitudes at degree l is at most (r max(1,|c|))^l, since |binom(e_i/k,j_i)|<=1 and the number of weak compositions is at most r^l. The tail bound follows by a geometric sum for N large.

Use q=r+1 extended integer coordinates x=(n_1,...,n_r,A). Include in the finite collection of linear forms all L_j with |j|<=J and the anchors 0, -(k-1)A. There are at most M=binom(J+r,r)+2 forms. Their pair differences have integer coefficients bounded in absolute value by U=2(J+k+1). All a_j have common denominator dividing
 D_0=∏_{p|k} p^{J v_p(k)+v_p(J!)}.
In fact the binomial coefficient numerator progression is p-integral for p not dividing k, by counting complete residue blocks mod p^a; at p|k a denominator bound is p^{j_i v_p(k)+v_p(j_i!)} even when numerator factors provide cancellation. The product over i obeys the asserted bound because ∑j_i<=J and ∑v_p(j_i!)<=v_p(J!). Coefficient magnitudes are bounded by W_0=max(1,|c|)^J. Take the least integer T_0>=10[1+log_2(2 D_0 M^2 W_0)+(J+1)log_2(r max(1,|c|))].

The following integer-system bound will be used. A consistent integer linear system in q variables with coefficient bound U and right-hand side bound T>=1, having an integer solution, has an integer solution of coordinate bound K T where K=q! U^q(1+qU). Choose d independent rows and columns with a nonzero determinant Δ (use absolute value) for the selected square minor. Choose the free coordinates congruent to those of an actual solution modulo Δ, in [0,Δ-1]. Then the selected pivot coordinates are integral by the adjugate formula (change in free variables divisible by Δ), and all other rows remain satisfied by consistency and linear dependence. Since Δ<=d!U^d and entries of the adjugate <=(d-1)!U^(d-1), each pivot magnitude <=d! U^(d-1)(T/Δ+qU)<=K T; the free coordinates also obey the bound. A rank-zero system has zero solution.

For any positive threshold T let V(T) be the rational span of all difference forms f whose evaluation |f(x)|<=T. Every difference form belonging to V(T) obeys |f(x)|<=K_1 T, with K_1=q q! U^q. Indeed choose d independent close difference forms f_i from the definition. Express f in this basis via a nonsingular d-coordinate minor, using Cramer's rule; each rational coordinate has magnitude <=d!U^d (integer determinant denominator at least 1). Sum d such bounds. This also covers the zero-dimensional case.

Choose the least integer B>10+10K_1+4qUK. Since dim V(T) is nondecreasing in T and at most q, among the q+1 successive inclusions
 V(T_0)⊆V(BT_0)⊆...⊆V(B^(q+1)T_0)
there is one equality. Choose T=B^j T_0 for this equality V(T)=V(BT), and put T_max=B^(q+1)T_0 as uniform bound. All differences in V(T) have magnitude <=K_1 T; all differences outside V(T) have magnitude >BT (otherwise in V(BT)). Group the forms into clusters by difference in V(T), including the two anchor forms for classification. This is an equivalence relation, every cluster has width <=K_1 T, and distinct clusters separated by gaps >BT.

For a cluster containing monomials, choose one L_G of greatest actual value and group terms as C_G 2^{L_G} with C_G=∑_{j∈G} a_j 2^{L_j-L_G}. Its denominator divides D_0 2^{K_1 T}, absolute magnitude <=M W_0, and if nonzero magnitude >=1/(D_0 2^{K_1 T}). Relative to zero-anchor, cluster is near-zero (in same cluster, |L_j|<=K_1 T), positive (L_G>BT) or negative (L_G<-BT). Positive contributions have denominator dividing the odd part of D_0, because BT>K_1T+v_2(D_0). Near-zero monomials individually have denominator dividing D_0 2^{K_1T}. Safe bound for denominator of whole positive+near-zero sum is D_0 2^{2K_1T}.

All negative contributions together have magnitude <=M^2W_0 2^{-BT}<1/(4D_0 2^{2K_1T}) by B>10K_1+10 and T_0 choice. The error R is also <1/(4D_0 2^{2K_1T}) once N exceeds a sufficiently large constant multiple of (C+3)(K+K_1+1)T_max+T_0, because A<=r(k-1)CN/k and J as above. Since S is an integer by hypothesis, the positive+near-zero sum must be integral: otherwise its distance from integers >=1/(D_0 2^{2K_1T}) exceeds both other contributions combined. The sum of negative contributions plus R is therefore exactly zero (being an integer of magnitude less than 1).

Declare a negative cluster relevant if L_G>=-(k-1)A-K_1T. Suppose any relevant negative cluster has nonzero coefficient. Then the greatest nonzero negative cluster also is relevant. Divide the negative sum plus R by its power of 2. The main coefficient magnitude >=1/(D_0 2^{K_1T}). All other negative clusters together are <=M^2 W_0 2^{-BT} because of the separation. The normalized error is at most
 2(r max(1,|c|))^{J+1} 2^{kA-(J+1)N+K_1 T}
 <=2(r max(1,|c|))^{J+1} 2^{-(J+1-r(k-1)C)N+K_1 T}.
Both are <1/(4D_0 2^{K_1T}) for N under the same size requirement. Impossible cancellation. Hence every relevant negative cluster has zero coefficient.

## 4. Integer specialization and contradiction

Impose the equations f_i(x0)=f_i(x) for a basis of V(T) chosen from difference forms with value magnitude <=T, and the consistency equation kA_0=∑ e_i n_{0,i}. Actual x is an integer solution. By the integer-system bound choose integer x0 with coordinate magnitude <=K T. Set w_i=n_i-n_{0,i}, A_w=A-A_0. Every difference in V(T) evaluates to zero on x-x0 by linearity. Every difference outside V(T) retains the strict sign of its evaluation on x, since |f(x0)|<=q UK T<BT/4 whereas |f(x)|>BT. Therefore equalities among exponents at w are precisely the clusters, and signs of nonzero differences relative to both anchors are preserved. Also all w_i positive and ratio max w/min w<=C+1 when N> (C+3)K T_max, which is included in the size requirement.

Consider the specialized polynomial
 P(Z)=∏_i(2^{n_{0,i}} Z^{w_i}+c)^{e_i}.
Its formal kth root at infinity has leading power Z^{A_w}, with A_w=∑ e_i w_i/k positive integral, and Laurent expansion
 kth root P(Z) = ∑_{j≥0} a_j 2^{L_j(x0)} Z^{L_j(x-x0)}.
This is a well-defined power series in 1/Z after taking out Z^{A_w}, since w_i>0. Through total degree J, the exponent classes are precisely the clusters; coefficient at exponent L_G(x-x0) is C_G 2^{L_G(x0)}. Any exponent in [-(k-1)A_w,-1] corresponds to a relevant negative cluster: sign relative to zero is negative, and relative to -(k-1)A_w is either equal (within K_1T on x) or strictly positive (positive and far on x). Such coefficient vanishes already from the actual integer relation. Higher multiindices |j|>J have exponent <=A_w-(J+1)min w<-(k-1)A_w because k A_w<=r(k-1)(C+1)min w and J+1>r(k-1)(C+1). Thus Laurent expansion has no terms of exponent from -(k-1)A_w through -1.

Take its polynomial part Q(Z), rational coefficients. Then kth root P-Q=O(Z^{-(k-1)A_w-1}), and P-Q^k=O(Z^-1) as Z→+infinity, because Q and kth root P are O(Z^{A_w}). Being a polynomial, the difference identically zero. Thus P=Q^k.

Contradiction by roots. First suppose an odd prime p divides c. A common algebraic root u of two underlying factors has p-adic valuation v_p(u)=v_p(c)/w_i=v_p(c)/w_j (2 is a p-unit), giving w_i=w_j. Their equations then force n_{0,i}=n_{0,j}, contrary to distinctness of actual n_i=n_{0,i}+w_i. Thus underlying factors have mutually disjoint simple nonzero roots, and P has roots of multiplicities e_i, strictly below k. It cannot be a kth power.

If instead c=±2^t with integer t>=0, group factors by rational λ_i=(t-n_{0,i})/w_i. Every algebraic root u in factor i has v_2(u)=λ_i; different groups cannot share roots. Within any chosen group rescale Z=2^λ U (algebraic positive rational power of 2), reducing the factors to 2^t(U^{w_i}±1). Distinctness of actual n_i implies distinct w_i within this group, since equal w and λ force equal n_{0,i}. Pick largest w in group. Its primitive 2w-th root of unity for plus sign, or primitive w-th root for minus sign, belongs to no smaller exponent in the group: respectively U^d=-1 requires d≡w mod 2w, or U^d=1 requires w|d. It cannot occur in another group by valuation. This gives a root of P of multiplicity e_i<k, again impossible. This covers c=±1 as well. Hence no relation.

## 5. Quantitative uniformity

With c,k fixed, J=O_k(r(C+1)); log M=O_k(r log(C+1)) by binomial bound, log D_0 and log W_0 are O_{c,k}(J), T_0=O_{c,k}(r(C+1)log(r+1)), U=O_k(r(C+1)), and log K, log K_1, log B=O_k(r log(r(C+1))). Thus
 log T_max=log T_0+(q+1)log B=O_{c,k}(r^2 log(r(C+1))).
All N size requirements above are met by a sufficiently large fixed multiple of (C+3)(K+K_1+1)T_max+T_0. Its logarithm is bounded by B_{c,k} r^2 log(r(C+1)) for some fixed B_{c,k}. This proves the uniform condition, with no subspace theorem or GRH used.

For fixed C and r<=a sqrt(log N/loglog N), r^2 log(r(C+1))<=a^2 log N for large N, so small a works. For fixed r and C=N^δ, choose δ<1/(2B_{c,k} r^2). Both justify stated growth.

## 6. Corollaries and limitations

For plus3 in [N,CN], every product of at most floor(a sqrt(log N/loglog N)/2) distinct rows represents a distinct squareclass, by comparing two products and cancelling common factors. Thus span dimension over F_2 is at least the base-2 logarithm of the corresponding binomial coefficient, i.e. ≫_{C} (log N)^{3/2}/sqrt(loglog N) for fixed C>1. This is weaker than the full square-root-length local rank, but concerns dispersed relations across a much larger interval.

Full local rank gives another actual-row corollary: for any late [N,N+H] with H<=γ sqrt N, at most π(Y) plus3 rows can have all odd-valuation prime divisors <=Y (since the squareclasses of such rows lie in the coordinate span of primes <=Y). Thus at least H+1-π(Y) rows in that block have an actual prime >Y occurring to odd valuation. In particular every full square-root-length block has relative density tending to 1 of such rows for Y=o(sqrt N log N). On a fixed index progression whose prime support is restricted by splitting conditions, replace π(Y) by the count of allowed primes. This detects odd depth, not necessarily exact exponent one.

The parity kernel may still have an arbitrary nontrivial largest square divisor attached. No local or long-range independence result by itself excludes such a square divisor, and neither fixed-shift squarefree-infinitude case of Erdős #1102 is resolved. AI-assisted partial research, no independent human peer-review or priority claim.


## 7. Actual balanced-factor cofactor exclusion via high-girth graphs

This is a direct consequence for actual square divisors, not merely a relation count. Fix c=3, and let R= floor(a sqrt(log N/loglog N)) be a valid relation-length cutoff from the long-range theorem on [N,2N]. Let U,V be arbitrary finite sets of positive integers. Count rows n in this interval for which there exists an actual square divisor z_n^2|A_n with cofactor C_n=A_n/z_n^2 expressible as u_n v_n with u_n∈U and v_n∈V. Choose one such divisor and factorization for each qualifying row. Build a bipartite graph with left and right vertex sets U,V (separate copies even if overlap), one edge (u_n,v_n) per row. There cannot be parallel edges, since equal endpoints give equal squareclass of A_n for two distinct n, a forbidden relation of length 2. Any simple cycle of length <=R yields a square product of its distinct edge-row values: the product of the edge cofactors is the product of the squares of its vertex labels, and multiplying by the removed square divisors preserves being a square. Hence the graph has girth >R.

An elementary Moore bound applies. Let d=|U|+|V| and e the number of edges; if e<=2d the estimate below is trivial. Otherwise delete successively vertices of degree less than e/d, retaining a nonempty subgraph of minimum degree at least floor(e/d) (if all vertices deleted, fewer than d(e/d)=e edges removed, contradiction). For t=floor((R-1)/2), a breadth-first expansion to depth t in that subgraph has no collision creating a cycle of length <=2t+1<=R. Thus d>=(floor(e/d)-1)^t. Consequently
 e <= d(2+d^{1/t}).
In particular for any fixed ε>0, if both factor sets have cardinality <=N^{1-ε}, the exceptional row count is O(N^{1-ε+o(1)}), hence o(N), uniformly in the labels and actual chosen square divisors. More generally if d<=N exp(-B sqrt(log N loglog N)) for sufficiently large fixed B depending on the cutoff constant a, then e=o(N) as well.

Take U=V={1,...,floor(N^{1-ε})}. Outside O(N^{1-ε+o(1)}) rows in [N,2N], **no actual square divisor cofactor can factor into two integers both <=N^{1-ε}**, regardless of whether the cofactor itself is squarefree. In particular a parity kernel that is a product of at most two primes <=N^{1-ε} is excluded except for that many rows (use label 1 if needed).

Another corollary: for any fixed 0<ε<1, if C_n<=N^{2-ε} and all its prime factors are <=N^{ε/2}, factor C_n by assigning each prime factor (with multiplicity) to whichever of two running products is smaller. Their final ratio is at most the largest prime factor: this holds inductively, since multiplying the smaller current product by p either leaves it smaller (ratio decreases) or makes it larger by ratio at most p. Thus their maximum is <=sqrt(C_n P^+(C_n))<=N^{1-ε/4}. The graph bound excludes such a cofactor on all but O(N^{1-ε/4+o(1)}) rows. This applies to every actual removed square divisor, in particular to large prime-square owners whose remaining cofactor has this small-and-smooth property. Dyadic summation gives analogous natural-density-zero exceptions with thresholds expressed in n (decrease ε slightly to absorb fixed factors between n and N).

The balanced-factor condition is substantive; arbitrary large or unbalanced cofactor prime supports remain possible, especially a singleton ordinary prime square with arbitrary cofactor. This does not establish fixed-shift squarefreeness.
