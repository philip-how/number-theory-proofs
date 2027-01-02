# Individual-degree algebraic relations on joint finite-logarithm subgroup cosets
2 January 2027. Anisotropic extension of the [joint spaced-jet coset proof](joint-finite-logarithm-spaced-jet-coset-union.md) and [rectangular relation dimension method](joint-rational-fermat-colors-rectangular-degree-relation.md). It gives a uniform occupancy bound for input-dependent polynomial relations of arbitrarily varying partial degrees, including actual native companion Fermat digits. Not fixed-shift squarefree closure.

Let p be odd prime, H<=F_p^* a subgroup of order d, and aH a coset. Fix k distinct nonzero dilations a_i and write F_i(X)=f(a_iX) with f the finite logarithm. Consider any nonzero R(X,Y_1,...,Y_k) over F_p with degrees D_X in X and D_i>=1 in Y_i, possibly growing with p. Define
    G=(∏D_i)^(1/k), D_max=max D_i, W=D_max/G,
    U=min( d^(1/(2k)),
           (d/W)^(1/(k+1)),
           (d² G²/(p D_max))^(1/(k+2)),
           (d G/D_X)^(1/(k+1)) ),
where the last quantity is omitted if D_X=0.
Then
    #{x∈aH: R(x,F_1(x),...,F_k(x))=0}
       <<_k min(d, dG/U).                                    (1)
If some Y_i absent drop those coordinates (reducing k); if all absent use min(d,D_X). All constants are uniform in the moving data. In contrast to using only the total degree, one may have one much higher partial degree than the others. For equal D_i=D and D_X<=D, the second and last restrictions are redundant against d^(1/(2k)), giving exactly the previously proved total-degree upper bound (with D viewed as a partial bound).

## Proof
The spaced-jet nonvanishing proof applies unchanged with Y rectangle individual cutoffs C_i. Indeed its derivative span lies in the same rectangle, with total monomial count R_0=∏ C_i. If A R_0+(k+2)R_0²<=d, all functions X^a∏F_i^u_i, a<A,u_i<C_i, have linearly independent d-jets at zero by the same cleared-minor argument (the matrix dimension and degree estimates use only R_0). The individual exponents are all <p. Multiplication by X^(bd), 0<=b<(p−1)/d, gives distinct lowest valuations modulo p after constant change of basis, exactly as in the reference. Thus the genuine coset auxiliary P(X,t,Y,V) of degrees X<A,t<B,Y_i<C_i,V<(p−1)/d has nonzero specialization into P(X,X^p,F_i(X),X^d), with degree O_k(A+pB+p max C_i). The polynomial-cleared iterates, after t=X,V=a^d, have Y degrees bounded by the original rectangle and X-degree <M_j=A+B+kj+O_k(1).

If U/G is bounded by a sufficiently large fixed constant, (1) is trivial. Otherwise choose small fixed c>0 and take
    C_i=floor(c D_i U/G),  R_0=∏ C_i,  B=max C_i,
    A=floor(d/(2R_0)).
The nontriviality threshold may be enlarged so that all C_i>D_i and are asymptotic in two-sided fixed-constant bounds to D_i U/G. Then R_0 is comparable to U^k with constants depending only on k,c, and the bound U<=d^(1/(2k)) guarantees (k+2)R_0²<=d/2 for sufficiently small c. Also A R_0>=d/3 for large d and A R_0<=d/2. The second bound defining U yields B=O_k(A), since B≈c W U and A is comparable to d/U^k. The last bound yields D_X=O_k(A G/U), hence D_X<A when the initial U/G threshold is sufficiently large. Unknown count m A B R_0 >=(p−1)B/3, m=(p−1)/d.

For each 0<=j<J, impose that the specialized derivative polynomial belong to ideal (R). Inside its rectangle of dimension M_j R_0 are the injective products R*T with X-degree T<M_j−D_X, Y_i-degree T<C_i−D_i. Consequently the constraint codimension is at most
    R_0[D_X+M_j Σ_i D_i/C_i],
exactly by the product inequality for rectangular dimensions. There are no denominator exceptions from R. Let
    V_0=R_0 Σ D_i/C_i,   W_0=R_0 D_X+(A+B+1)V_0.
Then total constraints cost O_k(J W_0+J² V_0). Choose
    T=min(√(pB/V_0), pB/W_0),    J=floor(ε T),
with ε sufficiently small depending only on k. As U/G is large and U→infinity, V_0 is comparable to G U^(k−1)≤U^k≤sqrt(d), so first branch tends to infinity. By the second and last bounds on U,
    W_0 << D_X U^k+d G/U << d G/U;
thus second branch ≫pB U/(dG)≫B and grows too. (Bounded U or B yields trivial by the nontriviality criterion, or is absorbed in fixed constants.) Also J<p: for k>=2, B/V_0<<D_max U^(2−k)/G²<= (G/U)^(k−2)≤1 because D_max<=G^k; for k=1, B/V_0<<U/G<=sqrt(d), so √(pB/V_0)<<p^(3/4). Thus E multiplicity with E=J is legitimate. Constraints are <(p−1)B/3 for small ε, giving nonzero solution.

At a matched x away from the at most k derivative poles, every imposed polynomial multiple vanishes. The nonzero specialized auxiliary has multiplicity >=J there. Divide degree O_k(A+pB) by J; since A<=d<=p and B>=1, the count is
    <<_k p B/J
      <<_k max(√(p B V_0), W_0)
      <<_k max(√(p D_max U^k), d G/U).
The third defining restriction on U makes √(p D_max U^k)<=dG/U. Add the at most k poles, absorbed by the bound. This proves (1) universally.

## Actual companion digits
For a true native p²|2^n±1 and q_p(2)=0, distinct offsets t_i modulo its order give actual W_i(u)=q_p(1+2^{u+t_i})=−f(−2^{t_i}x)/(1+2^{t_i}x), x=2^u modp. On any exponent coset of order d', applying (1) with d replaced by d' controls an arbitrary nonzero polynomial relation R(x,W_i) of partial degrees D_X,D_i after:
- omit at most k singular positions;
- substitute Y_i according to these rational scalings and multiply by ∏(1+2^{t_i}X)^(D_i). This is a nonzero polynomial because the substitution is invertible over F_p(X); the Y_i partial degrees remain D_i, and X-degree is at most D_X+ΣD_i. Use this as the X-degree in U.
The result is about actual offsets and literal within-prime arithmetic colors, including high-degree unequal dependence. No conclusion about the lone distinguished high-index owner p>=d² as p varies, and no unconditional fixed-shift coverage theorem.