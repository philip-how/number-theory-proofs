# Multiblock Stepanov extension: arbitrary fixed rational shifts and simultaneous digital menus

31 December 11:00 pass. Companion to exact `factorial-multiblock-differential-module-stepanov-1100.md`, base claim and proof unchanged. The additional algebraic input is an elementary cyclic-divisor argument proving full independence of all consecutive-block logarithmic derivatives, even with arbitrary rational endpoint shifts.

Fix a nonzero rational function C(X) in Q(X), and r>=1 fixed. At valid physical rows 0<=n<p where C(n) is a p-unit, set F_(p,C)(n)=q_p(n!/C(n)). Exclude the finitely many primes where the fixed numerator/denominator reductions degenerate. With beta=(r+1)/(2r+1), gamma=4r/(2r+1), A=r+2+gamma, the full theorem of the base multiblock note applies to this actual rational-shift digit (constants depend on r,C).
Moreover, for menus of size m0 satisfying
    m0^(r+2)<=p^(1/(2r)),
the simultaneous-target refinement is
    # {n in I valid with F_(p,C)(n) in T}
       <<_(r,C) min(N, N^(1-1/A) [p^beta m0^((r+2)beta)]^(1/A)).
For r=1 this includes the earlier two-block simultaneous menu bound. A true owner p^2|n!+C(n) at valid rows has digit zero. No arbitrary singleton or full-incidence exclusion is asserted.

## 1. Cyclic divisor independence

Work over F_p, or any extension field of characteristic p containing the roots of a rational function C. For endpoints 0=s_0<s_1<...<s_(r+1)<p, define
    U_j(X)=product_(s_j<a<=s_(j+1)) (X+a) * C(X+s_j)/C(X+s_(j+1)),
    j=0,...,r.
Each U_j is a nonconstant rational function: its degree at infinity in the sense numerator degree minus denominator degree is s_(j+1)-s_j, a positive integer less than p. Consider its logarithmic derivative U_j'/U_j. We prove these r+1 rational functions have linearly independent vectors of finite simple-pole residues, over any extension of F_p. All their poles are at worst simple (logarithmic derivatives), but poles can cancel between endpoint terms.

Restrict divisors to the orbit F_p of the place X=0 under additions of residues. Let e_a denote the point X=-a for a in F_p, and let t act by e_a -> e_(a+1). This is the regular cyclic p-dimensional representation over the chosen coefficient field k of characteristic p, identifiable with k[t]/(t^p-1)=k[t]/((t-1)^p) by e_a=t^a. Represent the finite divisor of C restricted to rational roots/poles in F_p by D_C in this algebra, with signed multiplicities reduced modulo p. Every log derivative's residue at X=-a equals this signed multiplicity modulo p. Non-rational roots of C cannot translate into F_p, so restricting to the orbit is legitimate. The residue vector E_j of U_j restricted to that orbit is
    E_j=sum_(a=s_j+1 to s_(j+1)) t^a +(t^(s_j)-t^(s_(j+1))) D_C.
Then exactly in the cyclic algebra
    (1-t) E_j=(t^(s_j)-t^(s_(j+1))) V,
    V=t+(1-t) D_C.
The augmentation V(1)=1, so V is a unit in the local cyclic algebra (powers of t-1 are nilpotent). If sum_j b_j E_j=0, multiply by 1-t and then V^-1. This leaves
    sum_j b_j(t^(s_j)-t^(s_(j+1)))=0.
The endpoint powers are distinct members of the basis 1,t,...,t^(p-1); telescoping coefficients at successive endpoints force b_0=...=b_r=0. Thus even on this single finite orbit the residue vectors are independent. This argument needs no bound on the rational function degree and handles common/repeated/cancelled endpoint roots. It also applies over K0=F_p(T) and its algebraic closure holding T constant.

## 2. Rational block construction and nonvanishing

Given r+1 adjacent gaps d_j in [1,H], H<=p^(1/13), take s_0=0, s_(j+1)=s_j+d_j. At valid physical start n with all endpoints valid and below p, the U_j defined above are p-units and their digit q_p(U_j(n)) is the difference of two successive rational-shift digits. Reduce the fixed rational C modulo p, excluding bad primes; clear common factors in each U_j. As before choose a nonzero minimum-total-degree relation G_j(A,B) for U_0,U_j, j>=1. The resultant of their coprime numerators minus independent target times denominators shows degree O_C(H+1); it is nonzero by fixing a transcendental first target and independent second target. Both partial derivatives nonzero for degree<p (each function is nonconstant) and each partial evaluates nonzero by minimality, exactly as before.

Lift the exact rational U_j from Q(X), scale by 1+p t_j for a prescribed digit, and form K_j and P_j using Gtilde and divided Frobenius as in the base proof. These are rational functions over Q with numerator coefficientwise divisible by p after clearing p-integral polynomial denominators whose reductions are nonzero. The p-reduced K_j and P_j satisfy the same relation and zero at each valid prescribed-digit start. Their numerator and denominator degrees are O_C(H^2+1) for K_j and O_C(p(H^2+1)) for P_j. Exact differentiation gives
    P_j'(X)=R_j(X,X^p),
    R_j(X,T)=(U_0'/U_0)(X) C_(j,0)(T)
               +(U_j'/U_j)(X) C_(j,j)(T)-K_j'(X),
where C_(j,j)=U_j partial_B G_j(U_0,U_j) is nonzero, likewise the first coefficient. The rational K_j' has zero simple-pole residues at every pole. For any nonzero constant vector (b_1,...,b_r) in K0, the residues of sum b_j R_j are those of a combination of the U_l'/U_l, whose coefficient of each l>=1 is b_l C_(l,l)(T). By cyclic-divisor independence in section 1, a nonzero vector cannot have all residues zero. Thus **no nontrivial K0-linear combination of the R_j has the residue vector of a rational derivative**. This is exactly the hypothesis used in the differential-module nonvanishing proof: in its top homogeneous coefficient obstruction, the b_i were constants in K0, and only a nonzero simple residue of their combination was required. No unique individual pole is now needed. Therefore that nonvanishing lemma holds verbatim.

Clear the denominators of all R_j into a common D(X,T), with numerators J_j of separate degrees all at most M=O_(r,C)((H+1)^2). Use unreduced original products of numerator/denominator factors of U_j and of rational substitutions in G_j, and of K_j' denominator, so D(n,n) is a unit at every valid physical start (all U_j(n) p-units and endpoints valid; each factor n+a is a unit). The P_i numerator and denominator degrees are <=Mp, after increasing M depending r,C; their actual denominators at valid starts are also units. D may depend T; the base cleared recurrence already includes partial_X D with T held constant, and separate degree estimates unchanged. The auxiliary substituted Psi is now rational; on multiplying by product of denominators of P_i to power c, its numerator has degree <=a+pb+r Mpc (each term of a degree<=c polynomial in a rational Y has numerator degree <=c times max numerator/denominator degree). Nonvanishing guarantees this numerator nonzero. At valid physical starts the product denominator is a unit, so multiplicity lower bounds unaffected. All other numerical parameters of the base proof therefore carry through. In counting fibres we only use runs of valid hit rows; intermediate invalid C values do not matter, because each block U_j involves only its endpoint values. This proves the rational-shift theorem with the original (non-simultaneous) menu term.

## 3. Simultaneous digital menu (polynomial or rational C)

Use unscaled U_l and base divided Frobenius P_j^0 (corresponding to digits t_l=0). Exactly by expansion modulo p^2 as in prior two-block simultaneous refinement, for arbitrary prescribed t_l the P_j^0 at that pattern must satisfy
    P_j^0(n)=W_(j,t)(n),
    W_(j,t)=t_0 C_(j,0)+t_j C_(j,j).
For each gap vector, suppose there are at most S>=1 prescribed tuples of digital differences (take S=m0^(r+2) for the fibre). The W are rational functions, with numerator and denominator degrees <=M and common denominators unit at valid starts. Increase M=O_(r,C)((H+1)^2) enough to absorb the fixed number of W coordinates and all denominators.

Assume S<=p^(1/(2r)) and H<=p^(1/13). Pick a sufficiently large fixed constant C_r and
    V=floor((p S/(C_r M^2))^(1/(2r+1))), c=V-1, L=V^r,
    a=ceil(M^2 V^(r+1)/S), b=M V,
    s=floor(M V^(r+1)/(C_r S)).
For p large, V tends uniformly to infinity since M^2 << p^(4/13). In particular V>=half the unfloored value. Then
    L a <= p/C_r + V^r,
    M L^2=M V^(2r) <= p C_r^(-2r/(2r+1)) M^((1-2r)/(2r+1)),
where the latter uses S<=p^(1/(2r)), hence S^(2r)<=p. Choose C_r large so L(a+LM)<p. Also a,b,s,c<p, and M V^r/S is bounded below by a positive constant depending on r,C_r: by V lower bound it is >=constant times (p^r M/S^(r+1))^(1/(2r+1)); the ratio is >=1 since S<=p^(1/(2r)) and (r+1)/(2r)<=r. Thus a>=constant*(b+r Mc+1) and s>=M V^(r+1)/(2C_r S) for large p. Constants in the domination can be taken to grow like C_r^(r/(2r+1)), strictly slower than C_r.

For each distinct target tuple, impose the identities
    A_k(X,X,W_(1,t)(X),...,W_(r,t)(X))=0, 0<=k<s.
Clear common denominators of W to powers c before taking coefficient constraints; degree added is at most r M c (or absorb a fixed factor r into M), uniformly in each tuple. Hence total linear constraints <= S[s(a+b+rMc+1)+M s(s-1)]. This is strictly smaller than (a+1)(b+1)L>=a M V^(r+1): first term at most O_r(C_r^(-1+r/(2r+1))) times that quantity; second at most C_r^-2 times it, using a>=M² V^(r+1)/S. Choose C_r sufficiently large. Use the resulting nonzero A in differential-module nonvanishing for the base P_j^0. The substituted rational Psi has nonzero numerator of degree O_r(p M V). At every valid start in the union of patterns the corresponding target identities make first s derivatives vanish and denominators are units. Thus total union size
    <<_(r,C) p S/V^r
     <<_(r,C) p^beta M^[2r/(2r+1)] S^beta.
With M<<_(r,C)(H+1)^2, summing over H^(r+1) gap vectors but NOT over target tuples gives
    m <<_(r,C) N/H +1+ p^beta m0^((r+2)beta) H^(r+1+gamma).
Optimization as in base proof with Z=N/[p^beta m0^((r+2)beta)] gives H<=p^(1/13) and the simultaneous menu bound. For larger m0 the original bound can still be used; one could also split target tuple lists but no stronger general formula is claimed.

The algebraic cyclic-divisor proof is independent of Stepanov or factorial distribution theorems. The multi-block nonvanishing proof is as in the base note. These results do not constrain arbitrary isolated p^2 owners sufficiently to prove squarefree infinitude.
