# Algebraic varieties of joint rational Fermat-quotient colors
2 January 2027. Extends the independently audited rational divisor-rank Stepanov theorem and its small-menu variant. The target need not be a finite menu; arbitrary bounded-complexity polynomial relations among the output colors are allowed. No inference about the generic isolated high squareowner for a fixed shifted-power sequence is made.

## 1. Fixed algebraic target
Retain the hypotheses, notation and proof framework of the [rational divisor-rank theorem](joint-fermat-quotients-rational-divisor-rank.md): fixed k,d, k rational functions R_i=P_i/Q_i of numerator/denominator degrees at most d, with divisor vectors of full column rank over F_p away from 0 over the algebraic closure. Fix input color c_0. Write G_i for the rational color functions there with c_i=0, so G_i(x)=Q_p(R_i(a)) on the unique lift a mod p² of x with Q_p(a)=c_0. Avoid zero and all poles and zeros as before.

Let I be an ideal of F_p[Y_1,...,Y_k], and suppose the span of all monomials of total degree at most D in the quotient by I has dimension at most K_0(D+1)^(k-s), for all D>=0, where 1<=s<=k and K_0 is fixed independently of p. Then the number of input units with Q_p(a)=c_0 and (Q_p(R_i(a)))_i in the F_p zero set of I is
    O_(k,d,K_0)(p^(1-s/max(2k,k+s+1))).
The same conclusion holds for the fixed-k forest finite-log color map, with its independent divisor-rank differential module. The stated Hilbert-function hypothesis is explicit, so no bound on a Groebner basis or a family of defining equations is assumed. For a fixed bounded-degree affine algebraic family of dimension at most k-s, one may use its ordinary uniform Hilbert-function bound where available. A particularly elementary case is a nonzero polynomial relation R(Y)=0 of degree at most d_0: a single polynomial always satisfies the needed bound with s=1 and K_0 depending only on k,d_0. For k=2 this gives O(p^(3/4)) for an arbitrary bounded-degree plane curve of target colors, uniformly in the moving coefficients.

Proof. Put t independent as in the reference, and D=partial_X+sum d_i(X,t)partial_Y_i. Let q(X)q_t(t) clear all denominators, with X and t degree increases per application bounded by m+1 and n+1 respectively. The reference nonvanishing lemma gives specialization of a nonzero ansatz polynomial Psi(X,t,Y), deg_X<A, deg_t<B, individual deg_Y<C<p, into Psi(X,X^p,G_i(X)) nonzero if
    A C^k+(m+1)C^(2k)/2<p.
This proof is entirely independent of the target set.

For j=0,...,E-1 impose that every coefficient of X in
    ((q(X)q_t(t))D)^j Psi(X,X,Y)
belongs to I. Indeed the total Y degree cannot increase under this operator: d_i are independent of Y and partial_Y lowers degrees. Hence the relevant quotient spans have dimension O_(k,K_0)(C^(k-s)). X degree after t=X is at most A+B+(m+n+2)j, so these are linear homogeneous constraints, at most
    O_(k,d,K_0)( E (A+B+E) C^(k-s) ).
There are A B C^k unknowns. Targets in V(I) annihilate all these coefficient classes after evaluation at any x. As q(x)q_t(x) nonzero, the usual derivative/multiplicity induction at t=X^p gives a zero of order at least E provided E<p.

Set M=max(2k,k+s+1), choose C=B=floor(c p^(1/M)), A=floor(c_1 C^(s+1)), E=floor(c_2 A) with positive constants c,c_1 and smaller c_2. For all sufficiently large p choose c,c_1 small enough depending on k,d that the displayed nonvanishing constraint is satisfied: A C^k<=c_1 C^(k+s+1), and the quadratic term is O_(k,d)(C^(2k)). Also A>=B for all large p and E<=A. The ratio of constraint count to unknowns is at most O_(k,d,K_0)(E/(B C^s))=O_(k,d,K_0)(c_1 c_2). Choose c_2 small enough. There is a nonzero solution, E<p, and after denominator clearing its nonzero specialization numerator has degree O_(k,d)(A+p C), exactly as in the reference. Divide by E asymptotic to a positive constant times C^(s+1). This gives
    O_(k,d,K_0)(1+p/C^s)=O_(k,d,K_0)(p^(1-s/M)),
as required. For s=k, M=2k+1 recovers fixed joint target exponent (k+1)/(2k+1). For 1<=s<=k-1, M=2k, yielding 1-s/(2k).

For the explicit hypersurface case, take a graded monomial order and leading monomial Y^a of a nonzero polynomial of fixed degree d_0. If the polynomial is a nonzero constant there are no points. Otherwise a is nonzero and standard polynomial division does not increase total degree. Every monomial class is spanned by monomials not divisible by Y^a, within the same degree bound. These are contained in a union of k collections where one exponent j has value <a_j, so their number is O_(k,d_0)((D+1)^(k-1)). This proves the Hilbert-function assertion directly without any field extension or irreducibility condition.

## 2. Hypersurface allowed to depend on the input coordinate
There is a useful additional uniform result. Fix a nonzero polynomial R(X,Y) in F_p[X,Y_1,...,Y_k] of total degree at most d_0, with coefficients allowed to vary arbitrarily with p. Then among the same fixed-input-color units, the relation
    R(x,G_1(x),...,G_k(x))=0
has at most O_(k,d,d_0)(p^(1-1/max(2k,k+2))) solutions. If R depends only on X, the result is the elementary fixed-degree root bound. Otherwise perform the following division over F_p(X).

Choose positive integer weights w_1,...,w_k, uniformly bounded solely in k,d_0, such that the finitely many distinct Y monomials of R have pairwise distinct weight. For instance base d_0+1 positional weights distinguish all vectors whose exponents are each <=d_0. Order by weighted degree and choose the unique highest-weight monomial Y^a with coefficient L(X) not identically zero. Each reduction of a divisible monomial Y^b replaces it by the lower-weight terms of (Y^(b-a)/L(X)) times the negative remainder of R. Its weight strictly drops by at least one; it therefore takes at most O_(k,d_0)(C) substitutions along each branch in reducing any monomial of total degree at most k(C-1). Weight never grows, so final total degree is O_(k,d_0)(C), and no final monomial is divisible by Y^a. There are O_(k,d_0)(C^(k-1)) such monomials; the same fixed positive coordinate exponent bound as before gives this count. The branch expansion, regardless of its number of terms, has coefficient denominators dividing L(X)^J for a common J=O_(k,d_0)(C) independent of j and of the ansatz coefficients: each step contributes one L and has coefficient X-degree <=d_0. Multiply through by L^J; the numerator coefficient degree overhead is O_(k,d_0)(C), even after reducing all shorter branches with extra L powers.

For each j<E substitute t=X to obtain exactly the polynomial in section 1, perform the fixed linear reduction just described, and impose that all resulting coefficients after multiplication by L^J vanish. At every x with L(x) nonzero this ensures the jth identity on the hypersurface R(x,Y)=0. Exclude at most d_0 additional x where L vanishes; this is harmless and avoids any specialization issue. The constraint bound is
    O_(k,d,d_0)(E(A+B+E+C) C^(k-1)).
Use s=1 and the same parameters, noting A>=C. The target dependence on X has no effect on nonvanishing, which is proved before the constraint step in the differential space, and does not add any numerator denominators in the specialized ansatz itself. The asserted bound follows. This covers arbitrary polynomial relations of bounded degree in the input residue and independent output Fermat colors, with no requirement that the relation be absolutely irreducible or constant across p.

In the forest version, these arguments apply to the independent finite-logarithm values before subtraction of affine targets. In particular the input-dependent relation theorem includes arbitrary bounded-degree algebraic relations among independent finite logarithms of different translates or scaled ratios.

## 3. Scope
For k=2, any nonzero bounded-degree relation among the input residue and two independent output colors has at most O(p^(3/4)) solutions per fixed input color, strengthening a count based on arbitrary finite menus of comparable cardinality. The result remains about within-prime arithmetic variation of the input; it does not control the across-prime distinguished physical first-lift phase of 2^n+3. A relation in that problem evaluated only at the single fixed input a=2 is not a collection of p^eta inputs to which this can be applied.

## 4. Anisotropic product-target linear program
Keep fixed k,d and divisor rank k as in the earlier theorem. It is also permissible to replace the k output color functions by any invertible affine linear transformation of their vector over F_p. This preserves the differential residue rank (right multiplication of the residue matrix by an invertible matrix) and denominator degrees up to constants depending on k,d: for a linear combination use the common denominator of the original color functions, of degree at most 2kdp, and its numerator degree is no larger. The clearing polynomials q(X),q_t(t) remain unchanged. It suffices to apply the same argument to these new independent coordinates.

Partition the k (possibly transformed) colors into blocks of k_j coordinates, j=1,...,l. Suppose block j is constrained to the zero set of a target ideal I_j in its own coordinate ring, whose degree-D quotient span dimension is at most K_j(D+1)^(k_j-s_j) uniformly for all D>=0, where 0<=s_j<=k_j and K_j is fixed. The target is the Cartesian product of these sets, with independent blocks of conditions (no probabilistic independence asserted). For any real numbers θ_j>=0 define
    r=Σ_j k_j θ_j,   σ=Σ_j s_j θ_j,   b=max_j θ_j.
If
    r<=1/2,      r+σ+b<=1,                                      (1)
then the number of matching units on a fixed input color coset is
    O_(fixed data, θ)(p^(1−σ)).
Thus maximize σ under (1), a finite linear program after introducing one variable b>=θ_j for every j. All constants are uniform in the target coefficients under their stated quotient-span bounds.

Proof. In the reference nonvanishing proof allow individual Y-degree cutoff C_j for all coordinates in block j, replacing the common C by a rectangular box with total monomial count
    R=∏_j C_j^(k_j).
Every derivative term lowers the leading Y monomial as before and remains in the box. All exponents<C_j<p. The cleared pivot-minor argument uses only R, and proves nonvanishing under
    A R+(m+1)R²/2<p.
Choose C_j=max(1,floor(c p^θ_j)) with a sufficiently small fixed c>0. A block with θ_j=0 therefore uses C_j=1 (the ansatz ignores those coordinates); its quotient-span cost and monomial count are both 1. If all θ_j=0 the claimed bound is trivial, so assume some positive exponent: R is asymptotic to a positive fixed constant times p^r, and the small choice of c ensures the quadratic pivot term is <=p/8. Set A=floor(p/(8R)), B=floor(p^b) and E=floor(ε B ∏_j C_j^(s_j)) with ε>0 sufficiently small depending on fixed data. Then A R<=p/8. By (1), A>=const·p^(b+σ) and hence E<=A if ε is small. Also B=O(A), since b<=r<=1/2. If σ=0 the claim is trivial; otherwise E tends to infinity and E<p (b+σ<=1−r<1).

Take ansatz degrees X<A,t<B,Y_i<C_j within the block. The iterates of the denominator-cleared differential operator, evaluated at t=X, still have Y box degrees bounded coordinatewise and X-degree O_(k,d)(A+B+E). For each coefficient impose zero in the tensor product of the coordinate-ring quotients F_p[Y in block j]/I_j. The span of allowed Y monomials in this product has dimension at most a fixed constant times
    ∏_j C_j^(k_j-s_j) = R/(∏_j C_j^s_j).
This follows by writing each monomial as a pure tensor of block monomials and using their individual Hilbert bounds at total degrees <=k_j(C_j−1); no tensor injectivity or radical ideal assumption is required. Thus at most a fixed constant times
    E(A+B+E) R/(∏_j C_j^s_j)
linear constraints are imposed. There are A B R unknowns; their ratio is O(ε) because B=O(A), E<=A, and E<=ε B∏ C_j^s_j. For small ε a nonzero solution exists. As before the matching points have multiplicity >=E in the nonzero cleared numerator of degree O_(k,d)(A+p B+p max C_j)=O_(k,d)(A+p B). Consequently their count is O(A/E+pB/E)=O(p^(1−σ)), since A<=p and B>=1. This proves the theorem.

Example. A fixed output color is one block with (k_1,s_1)=(1,1). Suppose five further independent output colors lie in a target of Hilbert dimension <=2, so (k_2,s_2)=(5,3). The feasible schedule θ_1=1/7, θ_2=1/14 gives r=1/2, σ=5/14, b=1/7, and r+σ+b=1. The exponent 9/14 improves both the generic six-coordinate codimension-four target bound 2/3 and the bound 2/3 from the fixed color alone. In a block of fixed color coordinates, the Hilbert dimension is zero; the previous fixed-joint exponent follows by taking that block alone when preferred. Affine linear target equations can be converted into fixed coordinate colors via an invertible affine linear change, as long as their rows are independent; this preserves the needed rank by the argument above.


For growing individual target degrees, see the [rectangular-degree extension](joint-rational-fermat-colors-rectangular-degree-relation.md).
