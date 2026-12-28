# Exact nonresonant polynomial gaps for whole actual cofactor blocks

AI-assisted proof addendum, 28 December 2026. This directly excludes bounded-coefficient multiplicative/affine profiles of whole blocks in the actual fixed +3 cofactor. It does not assume ordinary primes or rank nor force arbitrary squarefree cofactors to have such profiles.

Use e=ceil(n/r), t=re−n, y=2^e, C=3·2^t, D|2^n+3 odd, y>D>C, and Q'=(y^r+C)/D=2^t Q. F(T)=T^r+C is Eisenstein at 3. Let R_i least positive residue of y^i modD (i=0,...,r), so the base-y blocks of floor(y^r/D) are (yR_i−R_{i+1})/D for i=0,...,r−1. The actual quotient Q' adds one to that floor. Since y>D and R_{r−1}≤D−1, the last floor block is at most y−2 (yR_{r−1}/D≤y−y/D<y−1); hence the +1 does not carry into any earlier block. Label the actual block integers a_i. With L=y/D, we have
  a_i=L R_i+ε_i, |ε_i|≤1,
and R_i∈[1,D−1]. These are exact integer blocks, with real error at most one.

Let P(X_0,...,X_{r−1}) be a nonzero polynomial over Z of degree k≥1, with coefficient absolute sum B≥1, and highest nonzero homogeneous form P_k. Form
  G(T)=P_k(1,T,...,T^{r−1}).
Call this top form nonresonant if F∤G in Q[T] (this implies G≠0). Set M_C=max(1,C). If
  (B M_C^k)^r<D,                         (1)
  y≥2B(k+1)D(D+1)^{k−1},                (2)
then
  |P(a_0,...,a_{r−1})|≥½ (y/D)^k.       (3)
For any complex root β of F, |β|=C^{1/r}, so each monomial of P_k evaluated at (1,β,...,β^{r−1}) has modulus at most C^k. Thus the integer resultant Res(F,G)≠0 by irreducibility, with magnitude ≤(B M_C^k)^r<D. If P_k(R_0,...,R_{r−1}) were zero modD, then G(y)≡0 modD, along with F(y)≡0 modD. The universal integer resultant Bézout identity would give D|Res(F,G), contradiction. Therefore P_k(R) is a nonzero integer and has absolute value ≥1.

Now a_i/L=R_i+ε_i/L and L>1. Along the segment between these two vectors absolute coordinates ≤D+1. For the homogeneous part, telescoping each degree-k monomial product (or the mean value theorem) bounds
  |P_k(a/L)−P_k(R)|≤Bk(D+1)^{k−1}/L.
All lower-degree monomials in P(a)/L^k have absolute total ≤B(D+1)^{k−1}/L (each degree j<k contributes its coefficient times (D+1)^j/L^{k−j}). Hence |P(a)|/L^k≥1−B(k+1)(D+1)^{k−1}/L≥1/2 by (2). This proves the gap.

The resonance condition itself is explicit: for each monomial α with exponents m_i, define its weighted index d=Σ i m_i. On reduction mod F, its contribution is α·(−C)^{floor(d/r)} T^{d mod r}. The top form is resonant exactly when the sum of these contributions in each residue 0,...,r−1 vanishes. Thus any actual exact or approximately vanishing bounded-height polynomial relation among blocks in these ranges must satisfy this weighted cancellation on its top homogeneous degree.

Examples:
- Every nonzero linear form of coefficient sum B with (B M_C)^r<D is nonresonant because G has degree<r. Direct long-division identity even yields |Σ h_i a_i|≥ y/D−(r+1)max|h_i| once nonzero remainder combination is known. Hence equal blocks, arithmetic progression of at least three consecutive whole block integers (arbitrary common difference) and any short affine recurrence relation with residual o(y/D) are impossible at actual D in these ranges.
- For product relation a_i a_j≈a_u a_v, if i+j≠u+v then G(T)=T^(i+j)−T^(u+v) has no common root of F because |β|>1. Thus for large y and polynomial D the difference is ≥½(y/D)^2 (or analogous fixed product degrees). If weights match, as in a_i a_{i+2}−a_{i+1}², the top form is resonant and this argument is silent. The endpoint argument below separately excludes whole-block geometric progressions.
- At fixed r,k and polynomial prime-square height D=p²≤n^A, y exponential in n, condition (2) holds uniformly for small polynomial coefficient B, while (1) permits B≈D^{1/r}/M_C^k with a strict margin. No integer exponent divisibility n by r required, thanks to padding. For growing r≤log(n)^γ, γ<1/2, and under the exact displayed conditions, the same proof works without hidden asymptotic constants (condition (1) governs permissible k and B). All exclusions concern actual original cofactor block values (with the bounded trailing padding).

This exact arithmetic is beyond the random squarefree approximant compatibility barrier: the latter establishes digital portfolio laws and truncated equality but does not assert these precise norm-remainder polynomial gaps. Neither the gaps nor random compatibility establish whether unrestricted true singleton square owners exist.

## Resonant geometric progression: exact endpoint excludes even this case

Assume r≥3 and y≥8D². Let L=y/D. Then necessarily at least one adjacent whole-block Hankel defect satisfies
  |a_i a_{i+2}−a_{i+1}²|≥L/2,  0≤i≤r−3.
In particular the actual blocks cannot form a geometric progression, nor have every adjacent defect o(y/D). This treats an important case in which the preceding top form is resonant.

Suppose every such defect has magnitude <L/2. From a_i=L R_i+ε_i and |ε_i|≤1, each product differs from L² times the corresponding R-product by at most 2LD+1. Consequently
  |R_i R_{i+2}−R_{i+1}²|≤(L/2+4LD+2)/L²<1
because L≥8D and D>1. The remainder defects are integers, hence vanish. As R_0=1 and all R_i>0, induction gives R_i=R^i for i<r, where R=R_1≥1. In particular A_0=(y−R)/D is a positive integer, and the first r−1 actual blocks are exactly A_0 R^i (i=0,...,r−2) by the long-division formula above. The last actual block includes the final +1:
  a_{r−1}=(y R^{r−1}+C)/D
          =A_0 R^{r−1}+J,     J=(R^r+C)/D.
Here J is an integer since y≡R modD and y^r+C≡0 modD, and J≥1 because C>0. Therefore the final adjacent defect is
  a_{r−3} a_{r−1}−a_{r−2}²=A_0 R^{r−3} J≥A_0≥L−1>L/2,
contradiction. This works also for R=1. The use of the actual final remainder R_r=D−C and the +1 in Q' is essential; just taking the top-form norm resonance would not provide this conclusion. Again this excludes an exact actual cofactor multiplicative shape, not arbitrary squarefree cofactors.
