# Differential-module multiblock Stepanov bound for actual factorial Fermat digits

31 December, 11:00 pass. Unconditional. This generalizes the independently audited two-block Stepanov construction in `factorial-wild-digit-two-block-stepanov.md` to an arbitrary fixed number of consecutive blocks. The new point is a finite-dimensional differential-module nonvanishing lemma rather than repeated scalar resultants. It yields a true wild-digit power saving in physical intervals of length at least p^(1/2+epsilon), below the prior p^(2/3+epsilon) threshold. This counts a necessary condition for an actual square owner, not an arbitrary singleton exclusion; the ordinary fixed-residue fibre bound may remain stronger for the joint tame/wild contact.

For odd prime p define q_p(v)=(v^(p-1)-1)/p mod p on p-units and F_p(n)=q_p(n!), 0<=n<p. Fix an integer r>=1. Set
    beta=(r+1)/(2r+1), gamma=4r/(2r+1), A=r+2+gamma.
For every physical interval I of N<=p rows and a digit menu T of size m0>=1,
    # {n in I : F_p(n) in T}
       <<_r min(N, N^(1-1/A) [p^beta m0^(r+2)]^(1/A)).
For each fixed epsilon>0, choose r sufficiently large that beta<1/2+epsilon/2. Then for N>=p^(1/2+epsilon) and a singleton digit target this is O_epsilon(N p^(-delta)) for some delta=delta(epsilon)>0. A sufficiently slowly polynomially growing digit menu is also allowed. In particular p^2|n!+c for fixed nonzero integer c and p not dividing c implies F_p(n)=q_p(c), so this condition holds for genuine owners.

## 1. Differential-module nonvanishing

Let K0=F_p(T), with T a transcendental constant under d/dX. Suppose polynomials P_i(X) in F_p[X], i=1,...,r, satisfy P_i'(X)=R_i(X,X^p). Assume R_i(X,T)=J_i(X,T)/D(X,T), where common nonzero denominator D and numerators J_i have separate X,T degrees at most an integer M>=1. Assume each R_i has a finite simple pole with nonzero residue where all other R_j, j!=i, are regular (over an algebraic closure of K0, holding T constant). Let A(X,T,Y_1,...,Y_r) be nonzero with X-degree <=a, each Y_i-degree <=c<p, arbitrary T-degree. Put L=(c+1)^r. If
    L(a+L M)<p,
then A(X,X^p,P_1(X),...,P_r(X)) is not identically zero.

Proof. Work over K0(X) on the L-dimensional vector space of polynomials in Y with each Y-degree <=c. Define the derivation delta=partial_X+sum_i R_i partial_Yi. This preserves the monomial box. For j>=0 put A_j=D^j delta^j A. The recurrence is
    A_{j+1}=D partial_X A_j + sum_i J_i partial_Yi A_j - j (partial_X D) A_j.
Hence A_j is a polynomial over K0 of X-degree <=a+j M (also polynomial in T with T-degree <=b+jM if A has initial T-degree b).

Suppose the substituted A vanishes identically. In the substitution X=z,T=z^p,Y_i=P_i(z), with z transcendental over F_p, the chain rule agrees with delta wherever D is nonzero because d(z^p)/dz=0. Even if the particular D evaluates identically zero, the conclusion that each substituted A_j vanishes follows inductively from the cleared identity upon multiplying the chain rule by D: D(z,z^p) P_i'(z)=J_i(z,z^p). Thus every A_j evaluates to zero under the substitution.

Let W be the span over K0(X) of A_0,...,A_{m-1}, where m<=L is the first index with A_m dependent on the preceding A_j (including m=L if the first L are independent). This span is delta-invariant by the recurrence and the fact that differentiation of rational coefficients stays in K0(X). Choose a row-reduced echelon basis of W with respect to a monomial order respecting total Y-degree. Use leading coefficients 1. Every numerator and denominator of each coefficient can be taken of X-degree <=m(a+LM)<=L(a+LM)<p, by pivot minors of the coefficient matrix of A_0,...,A_{m-1}. In particular this includes the coefficients of the row B with the smallest leading monomial. The leading monomial of delta B, if delta B is nonzero, is strictly smaller: its leading coefficient 1 has derivative zero, and differentiation in any Y lowers total degree. This is incompatible with delta B belonging to W and its minimal pivot. Thus delta B=0.

If B has positive total Y-degree d, its top homogeneous coefficients have X derivative zero. A rational function over K0 with numerator and denominator degrees <p and derivative zero lies in K0 (the constants of partial_X in K0(X) are K0(X^p)). Thus its top homogeneous part B_d has coefficients in K0. At total degree d-1, choose a monomial of Y whose coefficient vector from the partial_Yi B_d is not all zero; such a monomial exists since B_d has positive degree and every individual exponent is less than p. The equation delta B=0 gives, for that monomial, f'(X)=-sum_i b_i R_i(X,T), where f is rational over K0 and some constant b_i in K0 is nonzero. At the unique simple-pole witness for such i, the right side has nonzero simple residue. This is impossible for a rational derivative in characteristic p, as its Laurent coefficient of (X-alpha)^(-1) is zero. Consequently B has degree zero and, being normalized, is the constant polynomial 1.

We have proved 1 in W. Cramer's rule on an invertible pivot minor expresses C(X,T)*1 as a linear combination over K0[X] of A_0,...,A_{m-1}, where C is the nonzero determinant of that minor, of X-degree <=m(a+LM)<p. On substituting all A_j vanish, forcing C(z,z^p)=0. But K0 maps isomorphically to F_p(z^p), and z has minimal polynomial X^p-T over K0 (irreducible since T is not a pth power there). No nonzero polynomial of degree <p can vanish at this substitution. Contradiction. This argument uses rational functions of T as coefficients only; they have well-defined substitutions in the field F_p(z) because any nonzero polynomial in transcendental T remains nonzero at z^p. This proves nonvanishing.

## 2. r+1 true consecutive-block digits

Fix r and block lengths d_0,...,d_r in [1,H], with (r+1)H<p; in applications H<=p^(1/13). Set
    B_j(X)=product_(b=1 to d_j) (X+d_0+...+d_(j-1)+b)
for j=0,...,r (empty preceding sum for j=0). The roots of the B_j are all simple and disjoint mod p since their offsets are distinct within [1,(r+1)H]. Prescribe digits t_j in F_p. For every j>=1 choose a minimum-total-degree nonzero relation G_j(A,B) over F_p with G_j(B_0(X),B_j(X))=0. It exists by their resultant and has degree <=d_0+d_j<=2H. Nonzero follows from independent target indeterminates just as in the two-block proof. Both partial derivatives are nonzero when 2H<p: if one partial vanishes, degree<p forces G_j independent of that indeterminate, contradicting nonconstant B_i. Every nonzero partial remains nonzero on (B_0,B_j) by minimality of G_j.

Choose arbitrary coefficient lifts Gtilde_j to integers. Put U_l=(1+p t_l) B_l with integral representatives of t_l. At a physical start n with all B_l(n) units and q_p(B_l(n))=t_l, one has q_p(U_l(n))=0, so U_l(n)^p congruent U_l(n) mod p^2. Form integer polynomials
    K_j=Gtilde_j(U_0,U_j)/p,
    P_j=[Gtilde_j(U_0^p,U_j^p)-Gtilde_j(U_0,U_j)]/p.
Their coefficientwise integrality follows from the relation and its Frobenius power over F_p, and P_j(n)=0 mod p at each prescribed digit pattern. Reduce them mod p. Differentiation, with the exact subtraction term retained, gives
    P_j'(X)=R_j(X,X^p),
    R_j(X,T)=(B_0'/B_0)(X) C_(j,0)(T)
               +(B_j'/B_j)(X) C_(j,j)(T)-K_j'(X),
where C_(j,0)(T)=B_0(T) (partial_A G_j)(B_0(T),B_j(T)), and analogously C_(j,j)=B_j partial_B G_j. Both C are nonzero. At any root of B_j the second term has a nonzero simple residue, and all R_i with i!=j are regular, because those use only B_0 and B_i and polynomial K_i'. Thus all unique-pole hypotheses of section 1 hold. The common D=product_l B_l is nonzero at every valid physical start. Numerator J_j=D R_j, D itself, and all P_j have separate X,T degree bounds M,M,Mp respectively, for a suitably large integer M=C_r(H+1)^2. This follows from degree <=2H of G_j and degree <=H of each B_i, and deg D<=(r+1)H. All constants uniform in block lengths and digits.

## 3. Pattern bound

Let M as above. If p/(4M^2) is bounded (depending on r), the claimed estimate below follows trivially from <=p starts. Otherwise take
    V=floor((p/(4 M^2))^(1/(2r+1))), c=V-1>=1, L=V^r,
    a=M^2 V^(r+1), b=M V,
    s=floor(M V^(r+1)/16).
For sufficiently large V (any bounded V covered by the same trivial estimate), s>=M V^(r+1)/32. We have c<p, s<=a<p and
    L(a+LM)<=2 M^2 V^(2r+1)<=p/2.
Seek A(X,T,Y) of degrees <=a,b and each Y_i-degree <=c with all identities
    A_k(X,X,0,...,0)=0, 0<=k<s,
where A_k uses the cleared recurrence of section 1. Linear constraints number at most s(a+b+1)+M s(s-1), by separate degree bounds a+kM,b+kM. Since a+b+1<=3a, this is at most (3/16+1/256) M^3 V^(2r+2), less than the number (a+1)(b+1)L >=M^3 V^(2r+2) of coefficients. Choose nonzero A. Then Psi=A(X,X^p,P_1(X),...,P_r(X)) is nonzero by section 1. Its degree <=a+pb+r Mpc <=(r+2)p M V. At each valid prescribed digit start the substitution X^p=X and P_i=0 holds, and D is a unit. All derivatives through order s-1 vanish by imposed identities and the recurrence. Since s<p, this gives root multiplicity >=s. Thus the number of starts is
    <=32(r+2) p/V^r <<_r p^[(r+1)/(2r+1)] M^[2r/(2r+1)]
       <<_r p^beta (H+1)^gamma.
This proves the stated multi-block pattern bound with no integer coefficient height restrictions, uniformly for arbitrary prescribed digits.

## 4. Actual factorial fibre

Order the m hits in I. A run of r+2 consecutive hits gives r+1 successive gaps. At most N/H gaps exceed H, so at most (r+1)N/H runs have any large gap, and there are at least m-r-1 total runs if m>r+1. For every remaining run, the q_p digits of the r+1 blocks B_j at the run start equal the differences of adjacent hit digits by exact additivity of q_p. The blocks are genuine consecutive factors below p and hence units. There are H^(r+1) gap vectors, and at most m0^(r+2) choices of the hit digits. Applying the bound in section 3 to each yields
    m <<_r N/H +1+ p^beta m0^(r+2) H^(r+1+gamma).
Let Z=N/(p^beta m0^(r+2)). If Z bounded, the claimed result follows from m<=N. Else take H=floor(Z^(1/A)), using A=r+2+gamma. Then H>=constant*Z^(1/A) and
    H<=p^[(1-beta)/A]=p^[r/(2r^2+9r+2)] <=p^(1/13)
for all r>=1, so block-length conditions indeed hold for large p with fixed r. Both main terms are O_r(N Z^(-1/A)), proving the theorem.

For r=1 this reproduces the original two-block exponent 12/13 on full-length intervals and threshold N>p^(2/3). For r=2 the full-interval exponent is 13/14, not an improvement there, but threshold becomes N>p^(3/5). In general beta=1/2+1/(4r+2) decreases to 1/2. The best bound is obtained by choosing r to fit the interval length, not by using larger r by default. The old two-block simultaneous-menu refinement retains its stronger large-menu statement in the regimes where this new theorem does not improve it.

All actual owner implications here are necessary wild-digit conditions. The proof does not establish any bound on total isolated fixed-target owners across varying primes strong enough to close either factorial or exponential fixed-shift #1102. Classical Stepanov antecedents and the exact divided-Frobenius two-block construction are credited in the linked earlier note; the new argument is the differential-module nonvanishing and its multiblock short-interval use.
