# Joint Fermat quotients of rational functions on one multiplicative coset modulo p²
2 January 2027. AI-assisted proof note, generalizing the [forest affine finite-logarithm result](finite-log-forest-translated-teichmuller-cosets.md). This is an arithmetic distribution theorem, not a fixed-shift squarefree closure.

Fix integers k,d≥1. Let p be prime, and R_i=P_i/Q_i (i=1,...,k) with integer polynomials P_i,Q_i of degree ≤d and not identically zero modulo p. No primitivity of coefficients beyond that is needed. Use bars for their reductions, and avoid all residue roots of numerator/denominator and zero. In the multiplicative group of rational functions over the algebraic closure of F_p, suppose the k signed divisor vectors (multiplicities of zeros minus poles) restricted to finite nonzero points are linearly independent over F_p. In other words the matrix indexed by such roots w and columns i, with entry ord_w(bar P_i)−ord_w(bar Q_i) reduced modulo p, has rank k. Coefficients of the original polynomials and the prescribed colors may move arbitrarily with p.

For Q_p(a)=(a^(p−1)−1)/p mod p on units modulo p², prescribe c_0,c_1,...,c_k in F_p. The number of a modulo p² satisfying
  Q_p(a)=c_0,   Q_p(R_i(a))=c_i (i=1,...,k),
with a and every P_i(a),Q_i(a) units, is ≪_(k,d) p^((k+1)/(2k+1)), uniformly in all polynomial coefficients and colors. For bounded d and k at least floor(log_2 sqrt(p/(C_d ceil(log_2 p)))) with C_d=128(1+d), a stronger absolute-in-k bound O_d(sqrt(p) log p) follows. This includes products of ordinary distinct linear forms and many independent non-linear polynomial constraints; rank excludes redundant monomials in a and powers of the same rational function. No independence of integer coefficients in characteristic zero is substituted for the stated finite-field rank condition.

## 1. Exact color polynomial and derivative
For integer P let
  W_P(X)=(P(X)^p−P(X^p))/p reduced modulo p ∈F_p[X].
The numerator is coefficientwise divisible by p, by Frobenius in F_p[X]. It has degree ≤dp. Differentiation before reduction yields the rational identity in F_p(X)
  W'_P(X)=bar P(X^p)bar P'(X)/bar P(X)−X^(p−1)bar P'(X^p).
For a unit a modulo p² with x=a mod p and Q_p(a)=c_0, one has a^p≡a+p c_0 a mod p². Hence P(a^p)−P(a)≡p c_0 a P'(a) mod p². Since P(a) is a unit, division by pP(a) gives
  Q_p(P(a))= W_P(x)/bar P(x)+c_0 x bar P'(x)/bar P(x).
Subtract numerator and denominator identities for Q_p(R_i(a)). Reduction is injective on Q_p(a)=c_0 since Q_p(a+pj)=Q_p(a)−j/a mod p. It suffices to bound the common roots in F_p of the following rational functions (with denominators nonzero):
  G_i(X)=W_{P_i}(X)/bar P_i(X^p)−W_{Q_i}(X)/bar Q_i(X^p)+c_0 X bar R_i'(X)/bar R_i(X)−c_i.
At rational x the denominators bar P_i(x^p)=bar P_i(x), etc., so this is precisely the required color condition.

## 2. Differential module and rank nonvanishing
Let t be independent, K=F_p(t). Define variables Y_i and
  d_i(X,t)=bar R_i'(X)/bar R_i(X)−(t/X)bar R_i'(t)/bar R_i(t)+c_0 (X bar R_i'(X)/bar R_i(X))',
  D=partial_X+sum_i d_i(X,t) partial_{Y_i}.
The derivative identity in §1, and d(X^p)/dX=0 in characteristic p, show specialization t=X^p,Y_i=G_i(X) commutes with differentiation. For w finite nonzero, residue of d_i at X=w is the signed divisor multiplicity of bar R_i there; the t-dependent 1/X term is regular there and the derivative of the rational correction has no residue. This holds over the algebraic closure (extend scalars for residues), regardless of whether w is rational over F_p.

Take q(X)=X prod_i bar P_i(X)^2 bar Q_i(X)^2, q_t(t)=prod_i bar P_i(t)bar Q_i(t), nonzero. Then q(X) D has coefficients polynomial in X over K of X-degree ≤m+1, where m=deg q≤1+4kd. Indeed q times logarithmic derivative has degree at most m−1; q times correction derivative has degree at most m (rational function XR'/R has numerator degree at most denominator degree, derivative decays at infinity); clearing denominators gives this degree bound. Multiplying by q_t also clears t denominators, with t-degree growth ≤n+1, n=deg q_t≤2kd. Constants and externally moving coefficients do not alter these bounds.

For P∈K[X,Y_i] nonzero with deg_X P<A and all individual deg_Y<C<p, let R=C^k. Assume
  AR+(m+1)R²/2<p.
In the K(X)-space of monomials with all exponents<C, take the derivative span W of P; semilinear stability and row clearing q^j D^jP give dimension r≤R and cleared row j degrees <A+(m+1)j. Every pivot minor degree <rA+(m+1)r(r−1)/2<p. Order columns descending graded lex and let Q be last pivot row, with minimal leading monomial and coefficient 1. The derivative lowers leading monomial, so DQ=0. All coefficients are ratios of minors of degree<p. Top homogeneous part Q_d has coefficients in K(X^p) by partial_X=0, thus actually in K by the degree bound. At degree d−1, take residues at each finite nonzero w; the rank assumption on the signed divisor matrix forces all partial_{Y_i}Q_d=0. The exponents<C<p imply Q_d constant, hence Q=1. If P specialized to zero, all cleared derivative rows also vanish; the pivot minor survives as a nonzero polynomial over K of degree<p under t=X^p (X^p−t is the minimal polynomial), giving 1=0. So specialization Ψ=P(X,X^p,G_i(X)) is a nonzero rational function.

## 3. Stepanov parameters
An ansatz polynomial over F_p with rectangular degrees <A,<B,<C gives A B C^k unknowns. Impose
  ((q(X)q_t(t))D)^jP(X,X,0,...,0)=0   (0≤j<E)
as polynomial identities. The X-degree growth per application is at most m+1 and t-degree growth at most n+1, so at most E(A+B+(m+n+2)E) constraints. If this is fewer than unknowns and the nonvanishing condition holds, choose nonzero solution. At all common roots x away from denominators and zero, specialized q(x)q_t(x)≠0, so each is a zero of multiplicity ≥E of Ψ provided E<p.

For each i, G_i(X) has denominator dividing bar P_i(X)^p bar Q_i(X)^p, of degree ≤2dp (since log derivative denominator divides bar P_i bar Q_i, p≥2). After this common denominator is used, its numerator degree is at most 2dp: W_P and W_Q have degrees ≤dp or more precisely p deg P and p deg Q, so the terms have no extra polynomial degree, and the logarithmic correction XR'/R has degree bounded by its denominator degree. Clearing all denominators to powers C−1 in Ψ leaves a nonzero polynomial degree ≤A+pB+2kdp(C−1). Nonzero denominators at counted x retain the multiplicities. For fixed k,d choose A=floor(p^((k+1)/(2k+1))/4), B=C=floor(p^(1/(2k+1))/4), E=floor(c_(k,d) p^((k+1)/(2k+1))) with sufficiently small positive c. As before AR≤p/4^(k+1), (m+1)R²=o(p), and the leading constant in A B C^k dominates that of constraints for small c. Division of degree by E proves the bound.

For growing k retain exactly k'=floor(log_2 sqrt(p/(C_d L))), L=ceil(log_2 p), C_d=128(1+d). Independent columns remain independent. Set C=2, R=2^k', B=L, A=floor(p/(8R)), E=floor(sqrt(p)/(32(1+d))). Then sqrt(p/(C_d L))/2<R≤sqrt(p/(C_d L)), k'≤L/2, m+1≤2+2dL, n≤dL. For large p, AR≤p/8 and (m+1)R²/2≤p(2+2dL)/(2C_dL)<p/32. Unknowns ≥(p/8−R)L, while E A=O_d(p sqrt L), E B=O_d(sqrt(p)L), and (m+n+2)E²≤p(4+3dL)/(1024(1+d)^2)≪pL/64. Thus strict constraints inequality holds, E<p, degree O_d(pL); hence O_d(sqrt(p)L).

## 4. Examples and scope
- For R_i(X)=X−a_i with distinct nonzero residues a_i, the divisor matrix is identity. Our I is intersection of translated multiplicative Fermat-quotient cosets, including the unshifted constraint. Translating the argument a first handles any anchors with distinct reductions. This gives the same exponents as the forest result.
- For R_i(X)=X^{m_i}−1 with m_i distinct positive integers at most d and p>d, the divisor rank is full: in a dependence select largest remaining m_i, a primitive m_i-th root has multiplicity one only in that largest polynomial among remaining terms, so its coefficient vanishes; descend. This controls joint prescribed Fermat quotients of shifted powers at a variable a in a fixed coset. For a true native zero branch where H consists of Teichmüller units and all pairwise differences are Teichmüller, a in H satisfies any fixed such menu away from roots, but currently this only bounds H by ~p^1/2 and does not improve the stronger cubic native height floor from quotient-set arguments.
- No assertion about arbitrary high-index owners follows. Prior single-log results include Shkredov–Solodkova–Vyugin (arXiv:1302.3839, §5) and Heath-Brown/Mit'kin. The present proof combines a low-degree differential pivot with divisor-rank rather than any characteristic-zero independence assumption.


## 5. Small menus of joint rational Fermat-quotient colors
Fix k,d and independent divisor vectors as there, and a fixed input Fermat-quotient color c_0. Let M be any number of allowed k-tuples of output colors, 1≤M≤p^(1/(2k)). Then the number of input units a mod p² with Q_p(a)=c_0 and joint colors in this menu is
  O_(k,d)((pM)^((k+1)/(2k+1))).
For the affine finite logarithm forest theorem the same estimate holds for a menu of M different vectors of affine target polynomials (the units restriction is of course unnecessary there).

Proof: In the rational theorem write G_i^0 omitting the −c_i term, so d_i and D are independent of the output colors. In the forest write F_i without subtracting targets. Impose all M sets of Stepanov identities, replacing Y_i=0 by the specified constant c_i or affine target L_i(X). This adds at most k(C−1) to the X-degree for the latter case, and the number of linear constraints is bounded by
  M E (A+B+k C+(m+n+2) E)
with m,n=O_(k,d)(1) for rational theorem, or m≤2k,n=0 for forest. The pivot nonvanishing lemma is unchanged. For fixed k,d take C=B=floor(c_2 (p M)^(1/(2k+1))), A=floor(c_1 p/C^k), E=floor(c_3 A), with c_1=1/8, small c_2>0 chosen so (m+1) C^(2k)/2<p/8 when M≤p^(1/(2k)), and much smaller c_3>0. Thus A C^k≤p/8, and A,B,E tend to infinity uniformly. Moreover C/A ≪_(k,d)1 on this range (C^(k+1)/p≪1, with equality exponent possible only k=1). The ratio M A²/(A B C^k)= M A/(B C^k) is bounded in k,d since M p/C^(2k+1) is bounded. Hence the constraint bound is strictly less than unknowns A B C^k for sufficiently small c_3 depending on k,d. Also E<p, so multiplicity argument holds. The specialized numerator degree is O_(k,d)(A+p C); divide by E≫_(k,d)A to get O_(k,d)(C^(k+1))=O_(k,d)((pM)^((k+1)/(2k+1))). The forest exceptional vertices, at most 2k, if relevant are counted only once. Reduction to the input color coset is injective. No claim for larger M; the k=1 stronger range in HBK is already known by their sharper single-log nonvanishing argument.

### Heavy color fibers and high moments
For fixed input color, list nonzero output-fiber counts N_1≥N_2≥... . The menu bound implies N_j≪p^α j^(α−1) for j≤J=floor(p^(1/(2k))), where α=(k+1)/(2k+1). At j=J this is O(sqrt p), and thus every later fiber is also O(sqrt p). Since the total mass is at most p−1, for each fixed integer m≥2k+1 (k≥2), summing the first J using m(1−α)>1 and bounding the remaining by N_J^(m−1) times total mass gives Σ_j N_j^m≪p^(mα)+p^((m+1)/2)≪p^(mα). The analogous forest joint value maps with constant targets have total mass p, hence the same proof. This is an explicit collision-moment consequence; it does not bound the generic high owner spectrum by a small menu.
