# Signed growing residual kernels and weighted square-cofactor profiles
AI-assisted partial result (27 December 2026), internally checked by a separate mathematical proof audit. Extends the positive-residual growing-kernel theorem in [factorial-small-cofactor-factor-separation.md](factorial-small-cofactor-factor-separation.md#growing-residual-kernels-biased-smooth-number-packing) to both signs, using the [signed polynomial-height varying multiplier theorem](factorial-signed-near-square-cofactor-power-gaps.md). It does not solve #1102.

Fix C>0 and ε>0. Put Q=exp(C (log X)^2/log log X). For a sufficiently small constant τ(C,ε)>0, consider integer triples
\[
z^2=k n!+D,\quad X\le n\le 2X,\quad k>0,\quad D=t w^2\ne0,\quad
|t|\le Q,\quad \log(k|D|)\le S\le \tau X,
\]
where t is a signed squarefree integer and w>0 integral. The number of distinct normalized ratios k n!/D (over all triples) is O(X^{C/2+ε}); the number of eligible rows n is O((1+S/log X)X^{C/2+ε}). If k is restricted to B squarefree classes (including B=1), the row bound improves to O(min{1+S/log X,2B} X^{C/2+ε}). No restriction is imposed on the sign of D.

## 1. Signed kernel inventory
For large X, v₂(n!)≥v₂(D)+3, since log|D|≤τX with τ small and v₂(n!)∼n. Hence t is odd and t≡1 mod8. For every odd prime ℓ≤X where χ_t(ℓ)≠1, vℓ(D)≥vℓ(n!): otherwise vℓ(k n!)>vℓ(D), and comparison in z² forces an even vℓ(D) and a square unit part, implying χ_t(ℓ)=1. Therefore
\[
\sum_{\ell\le X,\ \chi_t(\ell)\ne1} \frac{\log\ell}{\ell}\le 2\tau
\]
by the lower bound vℓ(n!)≥X/(2ℓ). For signed fundamental discriminants t≠1, χ_t is primitive of conductor |t|, odd or even as appropriate; χ_1 is principal. Distinct signed t give distinct primitive characters, so the biased smooth-number packing argument in the positive-residual theorem applies without change: put L=floor(Q^{1/2+η}), smoothness y=X, u=log L/log y. The uniform smooth ratio bound is Ψ(L/ℓ,y)/Ψ(L,y)≪ℓ^{-1}exp((logℓ/log y)ξ(u)), e^ξ=1+uξ=O(log X). The maximum of exp(vξ/log y)/v on [log2,log y] is O(1), by log-convexity and the two endpoint estimates. Thus only O(τ) of the smooth numbers have any bad prime, and each character sum over smooth numbers is ≥Ψ(L,y)/2 for τ sufficiently small.

Cauchy–Schwarz gives B_t² Ψ(L,y)/4 as a lower bound for the squared character sum over integers ≤L. Off-diagonal product characters are nonprincipal, induced from squarefree conductor ≤Q² with extra coprimality to the gcd of the original conductors. Inclusion-exclusion and Burgess give an upper bound O(L Q^{-λ}) for each fixed off-diagonal sum (choose integer moment r>1/η with sufficiently small exponent loss, and bound the inclusion-exclusion product by 2^{ω(g)}=Q^{o(1)}). Diagonals are at most L each. Since L/Ψ(L,y)=X^{C(1/2+η)+o(1)}=Q^{o(1)}, the off-diagonal terms are absorbed; B_t≪L/Ψ(L,y). Taking η sufficiently small yields O(X^{C/2+ε/2}) signed kernels, leaving room for polylogarithmic factors.

## 2. Signed Gram bound in an exponential-height window
Fix t and a window [M,M+H] with H=floor(σ X/log(2X)), σ small. W₀=log M!, eℓ=vℓ(M!). Retain the split primes in Q(√t), or all primes for t=1. If a prime is omitted then eℓ≤vℓ(D) for every row by the same inert/ramified valuation argument as in the previous signed theorem; hence W=Σ retained eℓ logℓ = W₀+O(S). The prime 2 is retained. Label each row at each retained prime by the higher local valuation among z−w√t and z+w√t, using one fixed place for each split prime. The larger valuation is at least eℓ−vℓ(2w). Normalize the corresponding vector of signs by weights sqrt(eℓ logℓ/W).

Choose one representative per normalized ratio k n!/D. The previous signed Gram proof applies at exponential height. Indeed for two representatives i≤j, P=j!/i!, form
\[
E_{\alpha\beta}=k_i(z_j-\beta w_j\sqrt t)^2-k_j P(z_i-\alpha w_i\sqrt t)^2.
\]
If zero, the ratio of the parenthesized nonzero factors squares to positive rational R=k_jP/k_i. For t<0 such a ratio in Q(√t) must be rational (a pure imaginary ratio cannot square to a positive number). For either sign, a rational ratio yields D_j=R D_i. For t>0 a nonrational ratio must be a rational multiple of √t and implies z_j²=R |D_i|. That swapped case is impossible: log(R|D_i|)≤H log(2X)+2S whereas log z_j²≥W₀−O(1). For t=1 the two positive factors and their product ratio R give the same excluded normalized equality. Repeated rows with different triples pose no issue; P=1 covers them.

The factorial terms cancel on expansion, and at both embeddings
\[
\log |E_{\alpha\beta}|\le W_0/2+O(H\log(2X)+S+1).
\]
Norm divisibility at primes with agreeing signs and at primes with disagreeing signs, respectively, gives each weighted log mass ≤W/2+O(H log(2X)+S+1). More explicitly, for agreement at a split prime the appropriate conjugate place divides E_{++} to order at least 2eℓ−2 max(vℓ(2w_i),vℓ(2w_j)); for disagreement use E_{+-}. The total valuation loss is O(S+1) and the two embedding bound gives a norm logarithm ≤W₀+O(H log(2X)+S+1). For the rational t=1 case use both corresponding E integers in the product as in the previous signed proof. Thus pairwise absolute sign-vector inner products are O((H log(2X)+S+1)/W).

The squared weight of the retained prime 2 is asymptotic to (log 2)/log X, with uniform positive lower constant. Choose σ and τ sufficiently small so that the absolute inner products are at most half this weight. For J representatives the max Gram eigenvalue is at least J times the weight at 2, by its rank-one positive-semidefinite contribution, and at most 1+(J−1) times half the weight by absolute row sums. It follows J=O(log X). There are O(log X) windows. Combining with signed kernel inventory proves the normalized ratio count. (Each normalized ratio is counted at least once; duplication between kernels/windows can only overcount.)

If two rows i<j have equal ratio, j!/i!=k_i D_j/(k_j D_i)≤exp(2S), hence the group spans ≤2S/log X rows. If their multipliers are in the same squarefree class, then k_i/k_j is a rational square and D_j/D_i is also a rational square because the ratio equality is within a fixed signed t class. A product of at least two consecutive positive integers cannot be a perfect square (Erdős–Selfridge). Thus at most two rows per normalized ratio and multiplier squareclass within each t and window. The grouped argument gives the stated eligible row bound.

## 3. Actual weighted-square singleton cofactor consequence
For fixed positive integer c, sign s=±1, write F=n!/c for all sufficiently large n. Suppose actual exterior p>n satisfies p²|F+s and the cofactor T=(F+s)/p² has representation T=m a²+b, m≥1, a≥1 integral. If b is any integer, C₀=s−bp²≠0. Then
\[
(c m p a)^2=c m\,n!+c^2m C_0.
\]
The parameters in the theorem are k=cm, D=c²m C₀, with signed kernel sf±(m C₀) and logarithmic height log(c³ m² |C₀|).

In particular, suppose p,m,|b|≤exp(ρ (log n)^2/log log n), with ρ<1/2 fixed. Uniformly on a dyad, the signed kernel is ≤exp((4ρ+o(1))(log X)^2/log log X), whereas S=O((log X)^2/log log X). Choose C between 4ρ and 2, ε sufficiently small; the row count is o(X). With m fixed, replace 4ρ by 3ρ and obtain the density-one exclusion for ρ<2/3. For fixed m the previous signed fixed-multiplier gap theorem is related; the new point is allowing freely varying m as well as both signs of b and a signed growing cofactor kernel. For a genuine singleton T squarefree>1, b=0 implies a=1 and m=T, which lies outside the given small-m regime.

More generally if log(c³m²|C₀|)≤X^γ (0<γ<1) and signed kernel bound C<2(1−γ), the eligible row count is o(X); for m fixed in one squareclass (or boundedly many classes) log height up to τX and C<2 suffice. These remain restrictions on specially structured actual cofactors, not an assertion that any arbitrary singleton cofactor has such a representation.