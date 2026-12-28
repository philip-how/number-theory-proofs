# Joint low-degree nonvanishing for actual factorial tame and wild digits with a Frobenius variable

28 December 2026. This extends the function-field nonvanishing result to joint polynomials involving the physical row coordinate and its Frobenius power; no new fixed-target square-contact count claimed yet.

Let p≥5. Let F(X) and H(X) in F_p[X], degree≤p−1, interpolate F(n)=n! mod p and H(n)=q_p(n!) mod p for n=0,...,p−1. Put K=F_p(T), T an indeterminate independent of X. Write z for an actual indeterminate with evaluation X=z,T=z^p. For p∤c, an actual square contact p²|n!+c is exactly F(n)=−c,H(n)=q_p(c). Define Q(X)=(X^p−X−∏_(j=0)^(p−1)(X−j))/p reduced modp, and finite logarithm L(X)=((X+1)^p−X^p−1)/p reduced modp. The exact polynomial identities are:
 H(X+1)=H(X)+Q(X+1)/(X+1),
 Q(X+1)=Q(X)+L(X)+1−(X+1)^(p−1).
Here q_p(a)=(a^(p−1)−1)/p mod p for a prime to p, and W_p=((p−1)!+1)/p mod p. To verify the identities, put P(X)=∏_{j=0}^{p−1}(X−j). For n=0,...,p−1, Q(n)=n q_p(n) when n≠0, Q(0)=0, and P′(n)=(-1)^n n!(p−1−n)!≡−1+p(W_p−∑_{j≤n}1/j) mod p² by expansion of Wilson's product. Thus Q′(0)=−W_p. The identity for H holds on each physical factorial step by additivity of q_p, including the wrapped step at −1 since H(0)−H(p−1)=−W_p; both sides have degree≤p−2. For Q, the exact integer polynomial identity P(X+1)−P(X)=pP(X)/(X+1−p) implies the second displayed identity after reducing modulo p, since (X^p−X)/(X+1)=(X+1)^(p−1)−1. These calculations require the true factorial and Fermat digit.

## 1. Tame nonvanishing with Frobenius

Let f be coefficient of X^(p−1) in F, possibly zero. The exact recurrence as a polynomial is
 F(X+1)=(X+1)F(X)−(X^p−X)(f+1/(X+1)).
Here the quotient is polynomial. Indeed the difference on the left vanishes at each physical n=0,...,p−2, equals 1 at n=p−1, and has leading coefficient −f in degree p. These data uniquely determine the polynomial shown.

**Lemma.** For any nonzero A(X,T,Y) over F_p, deg_X≤a<p, deg_Y≤b, with 2b(a+b)<p, arbitrary T-degree, A(z,z^p,F(z))≠0.

If b=0, this follows from the degree-p minimal polynomial X^p−T of z over K. Otherwise suppose the relation vanishes and choose an irreducible factor Φ of A interpreted in K[X,Y] that vanishes under this evaluation. If Φ does not involve Y, the same minimal-polynomial argument applies. Otherwise it is primitive in Y, irreducible over K(X)[Y].

Let U=T−X and P=X^p−X. On K(X)[Y] define a semilinear automorphism τ by
 X→X+1, T→T+1, Y→(X+1)Y−U(f+1/(X+1)).
It is invertible because coefficient X+1 is nonzero in K(X). Evaluation of τΦ at (z,z^p,F(z)) is zero by exact recurrence and original relation at z+1. Clearing denominator (X+1)^b gives a polynomial in K[X,Y] of X-degree≤a+2b and Y-degree≤b. Its Y-resultant with Φ vanishes after X=z over K. The resultant has X-degree≤b(a+2b)+ba=2b(a+b)<p, so is identically zero by minimal polynomial. Therefore Φ divides τΦ over K(X)[Y], and they are associates by irreducibility under automorphism.

The iterate τ^p fixes base K(X) and sends Y to P Y plus a rational constant, because ∏_(i=1)^p(X+i)=P. Its fixed point is y0=U F(X)/P: substitution in the recurrence shows τ applied to this rational function of X,T gives exactly (X+1)y0−U(f+1/(X+1)), because U and P are invariant under the base translation. Equivalently the affine map on Y after p iterates has unique fixed point y0. Thus the finite root set of Φ over an algebraic closure of K(X) is invariant under Y→y0+P(Y−y0). Since P is not a root of unity (it is nonconstant rational), any nonfixed root has infinite orbit, impossible. All roots must equal y0, so irreducibility implies Φ is degree one. But gcd(P,U F(X))=1 in K[X], since at every root n in F_p of P, F(n)=n!≠0 and U=T−n nonzero. The primitive linear relation for y0 therefore has X-degree at least p, contradiction to deg_X Φ≤a. This proves the lemma. Repeated/inseparable roots do not create an exception: the sole root is rational, so irreducible polynomial is linear.

## 2. Joint extension using four shifted finite logarithms

**Theorem.** There is an absolute δ>0 (e.g. 1/1200, for all sufficiently large primes) such that if A(X,T,Y,Z)∈F_p[X,T,Y,Z] is nonzero with deg_X,deg_Y,deg_Z≤p^δ, arbitrary deg_T, then A(z,z^p,F(z),H(z))≠0.

Let D=max(2,deg_X A,deg_Y A,deg_Z A). If A has degree zero in Z, lemma 1 gives the result. Otherwise let d=deg_Z A≥1 and write C(X,T,Y) for its nonzero leading Z coefficient. By lemma 1 C(z,z^p,F(z))≠0, since D≤p^δ with δ<1/2. The same holds after each shift z→z+j.

Suppose an actual relation A(z,z^p,F(z),H(z))=0. For j=1,2,3,4, shift by j. The exact recurrence for F expresses F(X+j) as P_j(X)F(X)+U R_j(X) after evaluation T=X^p, where P_j=∏_(i=1)^j(X+i) and R_j is a rational function of bounded X numerator and denominator degrees (coefficients in K). The Q-shift recurrence expresses
 Q(X+i)=Q(X)+∑_(h=0)^(i−1) L(X+h)+∑_(k=1)^i [1−(T+k)/(X+k)]
after evaluation. The H-shift recurrence then expresses
 H(X+j)=H(X)+∑_(i=1)^j Q(X+i)/(X+i).
In particular this is linear in H(X),Q(X), and L_j' = L(X+j') for j'=0,...,j−1, plus a rational function of bounded degrees. The coefficient of the newest L_(j−1)' is exactly 1/(X+j).

Replace F,H,Q by algebraic variables Y,Z,V and the four finite logs by W_0,...,W_3. After the jth shift, substitute these expressions into A(X+j,T+j,F(X+j),H(X+j)) and clear rational denominators in X. This gives polynomial G_j over K in X,Y,Z,V,W_0,...,W_(j−1). Each variable degree is O(D) with absolute constants, because j≤4; degree in W_(j−1) exactly d. Its leading coefficient C_j(X,T,Y) is a nonzero rational scalar multiple (with polynomial denominators cleared) of C(X+j,T+j,P_j(X)Y+U R_j(X)). It is independent of Z,V and all W. Under actual evaluation each C_j is a nonzero rational function in z by shifted lemma 1, and all denominator factors in X are nonzero. The G_j vanish under actual evaluation.

Work over base K(X) with coefficient ring K(X)[Y,Z,V,C_*^−1], C_*=∏_(j=1)^4 C_j, and triangular equations G_j/C_j monic of degree d in W_(j−1). A rough explicit reduction bound suffices. For each monomial W^β with 0≤β_i≤B, successively eliminate powers ≥d of W_3,W_2,W_1,W_0 using these equations. Each replacement reduces the current variable's exponent by at least one, introduces at most 2D powers in the preceding W variables (total degree in Y,Z,V,W is at most 2D), and contributes O(D) degree in X,Y,Z,V to its coefficient numerator; it introduces one factor C_j in the denominator. On each term branch, the number of replacements is at most S=B(1+2D)^5: reducing W_3 takes ≤B steps; preceding variable exponent becomes ≤B(1+2D), and so on; the total geometric sum is bounded by S. Thus after multiplying all original monomial reductions by the same factor C_*^S, each reduced expression is a polynomial in X,Y,Z,V times W_0^γ0...W_3^γ3 with 0≤γ_i<d, and coefficient degrees in X,Y,Z,V bounded by M0=O(B D^6). This includes the unused factors of C_* when denominators have smaller exponents. The reductions are identities modulo the four equations in the localized ring; no independence of basis monomials is needed.

Regard each reduced expression as a vector over K(X) whose coordinates index the at most d^4 W-basis monomials and the monomials Y^i Z^j V^k with each exponent≤M0. Thus at most M=d^4(M0+1)^3=O(B^3 D^22) coordinates, while there are (B+1)^4 original monomials. Choose B=ceil(C0 D^22) with sufficiently large absolute C0; then the vectors are linearly dependent. Their coordinate entries actually belong to K[X] and have degree≤M0. A nonzero null vector with polynomial coefficients in X can be obtained by minors of a maximal-rank submatrix (choose one additional column, solve by Cramer's rule); degrees are at most M M0=O(B^4 D^28). If rank zero, a single monomial suffices.

Consequently a nonzero polynomial R(X,T,W_0,...,W_3) over K, each W-degree≤B, X-degree≤A'=O(B^4 D^28), satisfies R(z,z^p,L(z),L(z+1),L(z+2),L(z+3))=0. Indeed the chosen reductions give C_*^S R as a combination of the four equations in the localized ring, and its actual evaluation is zero; all C_j at actual evaluation are nonzero, as verified. Clear T denominators if desired. Distinct monomials ensure R is not the zero polynomial.

Apply the finite-log low-degree independence lemma from [finite-log independence lemma](factorial-fermat-digit-logarithmic-saving.md), §1, with r=4 logs. For the alternating log L(X+j)=sum_(i=1)^(p−1) (-1)^(i−1)(X+j)^i/i, its derivative with z^p replaced by T is
 R_j(X,T)=(X−T)/[(X+j)(X+j+1)].
The residue vectors of these four derivatives over K are independent: the pole at X=0 occurs only in R_0 with nonzero residue −T, then the pole at X=−1 forces the next coefficient to vanish, recursively through R_3. This is equivalent to finite logs −f(−X−j) in the notation of the cited lemma, where f is ordinary truncated logarithm; multiplying by −1 does not change independence. The lemma prohibits the nonzero R relation when
 (A'+10)(4(B+1))^32 < p.
Our bounds give left side O(B^36 D^28)=O(D^820), since B=O(D^22). Hence with D≤p^(1/1200) and large p this inequality holds. Contradiction proves theorem.

## Scope and remaining task

This gives a new quantitative injectivity range on joint monomials in actual tame factorial interpolation, true wild digit, physical row and Frobenius variable, not only the previous bivariate F,H result. It is a possible nonvanishing input for a Stepanov multiplicity argument. The derivative identities for the true F,H still involve high-degree unknowns (F′ involves harmonic and reciprocal-factorial prefix sums; H′ similarly), so no low-complexity ordinary differential system at an isolated contact has yet been established. Imposing arbitrary derivative jets directly costs too many constraints. The theorem therefore does not alone give any new numerical bound on actual square contact fibers and must not be presented as one.
## 3. Sharper asymmetrical range using only three shifted logs

The four-shift proof just given can be improved by retaining the unshifted relation A(X,T,Y,Z)=0 as the first triangular equation. Let a=deg_X A, D=max(2,deg_Y A,deg_Z A) and d=deg_Z A≥1. Its leading coefficient C(X,T,Y) is nonzero under actual evaluation by lemma 1. Add only j=1,2,3 shifted equations and localize at C times their three leading coefficients. The resulting four monic equations are triangular in Z,W_0,W_1,W_2, each of degree d in its last variable. Now start with monomials in the three W variables, each exponent≤B, and eliminate W_2,W_1,W_0,Z in that order. At most S=B(1+2D)^5 replacements occur on each term branch, as before. Total degree in the algebraic variables Y,Z,V,W of each cleared equation is ≤2D, and its X-degree is O(a+D). Thus after multiplying by the same denominator product to power S the reduced coefficients have degree at most M0=O(B D^6) in each of Y,V, and X-degree M_X=O((a+D) B D^5). The basis exponents of Z and the three W variables are all <d. This gives a vector space of at most M=d^4(M0+1)^2=O(B² D^16) rows over K(X), since only Y and V remain free variables. Choose B=ceil(C1 D^16) with absolute C1 sufficiently large; there are (B+1)^3 original monomials, hence a nontrivial dependence. Its coefficients can be chosen as minors of degree at most M M_X=O((a+D) B³ D^21) in X. Actual evaluation again yields a nonzero polynomial relation among the three finite logarithms L(X), L(X+1), L(X+2), whose derivative residue vectors are independent by the same endpoint argument. The cited lemma now uses exponent 2^(3+1)=16, giving contradiction when

  (A'+8)(4(B+1))^16 < p.

This left side is O((a+D) B^19 D^21)=O((a+D) D^325). There is therefore an absolute effective constant c0>0 such that joint evaluation is nonzero whenever (a+D)D^325<c0 p, arbitrary degree in T. The tame lemma condition 2b(a+b)<p (b=deg_Y A) is automatically met by reducing c0. In particular, symmetric exponent 1/400 is safe for sufficiently large primes. For small fixed degrees in the actual F,H coordinates, the allowed X-degree is a fixed positive fraction of p. All previous scope limitations remain.
