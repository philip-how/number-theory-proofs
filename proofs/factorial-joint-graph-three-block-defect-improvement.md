# Joint tame/wild factorial graph improvement via three linear two-block defects
28 December 2026; AI-assisted research. This improves the [aggregate-defect joint power saving](factorial-aggregate-defect-joint-power-saving.md) (especially its five-contact direct pseudodivision and ordinary vertical-content reduction). It concerns actual joint tame/wild algebraic graph nonconcentration; fixed ordinary residue bound is numerically stronger and no singleton square-owner exclusion follows.

Let p odd, X_n=n! mod p, V_n=q_p(n!) for 0≤n<p. Fix D≥1, m≤p^ξ≥1 nonzero graph labels F_i(T,X,V) in F_p[T,X,V] total degree≤D. For ξ<1/15 and every fixed positive δ satisfying
    19δ+10ξ<1,   17δ+15ξ<1,
the total occupied rows #{n: F_i(n,X_n,V_n)=0 for some i} is O_{D,δ,ξ}(p^{1−δ}). In particular fixed menu (ξ=0) gives O(p^{18/19+ε}), better than prior p^{20/21+ε}.
More precisely, for actual μ=log m/log p∈[0,ξ], choose λ>0 with
    2λ>5δ+5μ,    4δ+6λ−5μ<1,   2δ+6λ<1.
The above two strict inequalities permit such a λ with margin uniform in μ. On interval of N physical rows with N≥p^{1+5δ+5μ−2λ+ε}, count is O_{D,δ,ξ,ε}(N/p^δ+1), using λ selected with the indicated margin. Without simultaneous-label optimization one can simply assume 19δ+15ξ<1 and choose constant λ satisfying 2λ>5(δ+ξ), 4δ+6λ<1; the same local formula with ξ in place of μ follows.

## 1. Three scalar divided-Frobenius defects from five actual rows
Fix five row offsets 0=s0<s1<s2<s3<s4≤H, H=floor p^δ. Write start n=j, where j+s4<p. Put block polynomials B_i(T)=prod_{a=s_{i-1}+1}^{s_i}(T+a), lengths positive for i=1,…,4, with disjoint roots modulo p and total degree≤H. Write A_i=prod_{h=1}^i B_h (A_0=1). Actual tame coordinates at rows are A_i(j)X with X=X_j; let their wild digit coordinates be U_i=V_{j+s_i}, i=0,…,4. Exact recurrence gives q_p(B_i(j))=U_i−U_{i−1}.
For each i=2,3,4 choose a nonzero relation G_i(A,B)∈F_p[A,B] of minimum total degree satisfying G_i(B_1(T),B_i(T))=0. It exists via resultant and has degree≤deg B_1+deg B_i≤H. The relation depends on both A and B because each block nonconstant. Degree<p implies each partial derivative nonzero; minimality gives that their evaluations on (B_1(Z),B_i(Z)) do not vanish identically. Lift coefficients to Z arbitrarily. Form integer polynomials
 K_i(T)=G̃_i(B_1(T),B_i(T))/p,
 P_i(T)=[G̃_i(B_1(T)^p,B_i(T)^p)-G̃_i(B_1(T),B_i(T))]/p.
They are integer coefficientwise because relation and Frobenius. Write C_{i1}(Z)=B_1(Z)G_{i,A}(B_1(Z),B_i(Z)), C_{ii}(Z)=B_i(Z)G_{i,B}(B_1(Z),B_i(Z)). Both nonzero, degrees≤H². At actual physical j expand B^p≡B+p B q_p(B) modp², divide by p, and obtain the exact transform (without any extra q_p(j) unknown):
  P_i(j) = C_{i1}(j)(U_1-U_0)+C_{ii}(j)(U_i-U_{i−1}) mod p.
After reduction of P_i modp, derivative identities are
  P_i'(T)=R_i(T,T^p),
  R_i(T,Z)=(B_1'/B_1)(T) C_{i1}(Z)+(B_i'/B_i)(T) C_{ii}(Z)-K_i'(T).
The private roots of block i give nonzero residues for R_i and no poles for R_j j≠i; K'_j are polynomials. Thus residue vectors of all three R_i independent over K=F_p(Z).
Take Q(T)=B_1B_2B_3B_4, degree≤H, and M=8(H+1)^2. Then each Q R_i has separate T,Z-degree≤M; Q degree≤M; deg P_i≤M p. For T-degree of QR_i, the polynomial K_i' contributes only O(H²) and is included in M. These are uniform.

## 2. Differential nonvanishing with relaxed numerator degrees
Let d be an auxiliary degree<p, let A be T-degree bound, and N0=binom(d+3,3). Consider polynomials in T and three symbols Y_2,Y_3,Y_4 over K=F_p(Z). Evaluation T=z,Z=z^p,Y_i=P_i(z) lands in F_p(z), z having degree p over K with minimal polynomial T^p-Z. Use derivation Dcal=∂_T+∑R_i∂_{Y_i}, Z constant. If
    N0(A+M N0)<p,
evaluation is injective on T-degree≤A,total Y-degree≤d. This is the prior differential stabilization argument, with M replacing smaller common denominator degree in the degree-growth estimates:
Suppose a nonzero P in this degree space evaluates zero. The successive derivative span over K(T) stabilizes at dimension t≤N0, because Dcal preserves total Y-degree and once derivative is in span, derivation stabilizes it. Basis rows Q^j Dcal^j P for 0≤j<t have polynomial coefficients in T of degree≤A+jM, by recurrence and QR_i degree≤M. All evaluate zero (chain rule, Z=z^p constant under d/dz).
Normalize a nonzero row in the stabilized span of smallest leading Y monomial (order by total degree then lex), leading coefficient 1. It can be chosen from Gaussian elimination on a basis, with coefficients ratios of t×t minors each of T-degree≤t(A+M(t−1))<p. Denominators nonzero modulo T^p-Z, so normalized row also evaluates zero. Its derivative under Dcal lies in span; if nonzero it has strictly smaller leading monomial, contradiction. Thus derivative zero. Top homogeneous Y-degree coefficients then have derivative in T zero; a rational function in K(T) with numerator/denominator degrees<p and derivative zero lies in K (belongs to K(T^p)). If top Y-degree is positive (<p), at least one monomial coefficient in next degree gives ordinary rational derivative equal to a nonzero constant linear combination of R_i (one nonzero partial of top homogeneous polynomial, since degree<p). Independent residues make this impossible. Top degree zero leaves nonzero element of K, which evaluates nonzero. Contradiction; injectivity proved.

## 3. Remove exceptional rows and handle all degree profiles
As in prior theorem §6.1, first factor polynomial content with respect to V. Vertical factors/tests are ordinary algebraic tests and contribute O_D(N^{2/3}m^{2/3}+m) by prior valuation-resultant lemma; remainder are positive V-degree primitive labels over F_p(T)[X]. For each such label F_i(T,X,V)=sum f_{i,l}(T,X)V^l, there is polynomial Bezout identity sum A_l(T,X) f_{i,l}(T,X)=g_i(T) nonzero with deg_T g_i=O_D(1). This follows by bounded X-degree Bezout in F_p(T)[X] and clearing pivot determinant in bounded linear system (see prior §6.1). Remove all rows where g_i(n)=0 for any label, at most O_D(m) physical rows. Then evaluated graph at any remaining T,X cannot be identically zero in V, for any label. A graph hit means its actual V-degree lies in [1,D].
For fixed offsets and any tuple of labels i_0,…,i_4, graph equations are
  L_k(T,X,U_k)=F_{i_k}(T+s_k,A_k(T)X,U_k)=0.
Each has X and U degree≤D, T-degree O_D(H), coefficients depend only on T,X. For each of at most D^5 possible actual V-degree profiles b_k∈[1,D], truncate L_k to U_k-degree≤b_k and denote leading coefficient g_{k,b_k}(T,X). At matching physical profile all leading coefficients are nonzero and these tests vanish. Omit identically zero leading coefficients. This handles degree drops without unjustified division.

## 4. One auxiliary polynomial per offset pattern for ALL label tuples
Put d=floor p^λ, Caux=M d, and
  J=floor κ_D M d³/m^5,
  A=ceil K_D (M² d³/m^5+ M d)
with K_D sufficiently large and κ_D sufficiently small constants. Here m≥1 is actual menu size (including all labels prior to content reduction). λ> (5/2)(δ+μ) ensures J→∞; other inequalities below imply J<p and d<p.
Take auxiliary Φ(T,Z,Y) with T-degree≤A, Z-degree≤Caux, total Y-degree≤d, giving (A+1)(Caux+1)binom(d+3,3) ≫ A M d^4 unknowns. For 0≤ell<J form B_ell=Q^ell Dcal^ell Φ. Its T,Z degrees≤A+ell M,Caux+ell M, Y total degree≤d.
Set Z=T, then substitute Y_i=C_{i1}(T)(U1−U0)+C_{ii}(T)(U_i−U_{i−1}) from section 1. Result has T-degree≤A+Caux+2M J+M d=O_D(A), X-degree 0, total U-degree≤d. For each label tuple and degree profile, pseudodivide successively in U_0,…,U_4 by their truncated L_k as in prior §6.2. At current exponent e≥b_k, replace working polynomial B by
  g_{k,b_k} B − [U_k^e]B · U_k^{e-b_k} L_{k,b_k}.
Use fixed descending loop from d through b_k. Each step linear in Φ coefficients, lowers that U_k degree, grows T,X degrees O_D(H),D, and does not increase total digit degree. Coefficients of divisor only T,X preserve already reduced variables. At most 5d steps yield remainder of T-degree O_D(A), X-degree O_D(d), separate U_k-degrees <D. Hence O_D(A d) coefficients; requiring zero imposes that many linear conditions. All m^5 tuples and ≤D^5 profiles plus J derivatives impose O_D(m^5 J A d)=O_D(κ_D A M d^4), strictly below unknown count for chosen κ_D. A single nonzero Φ exists simultaneously for all labels (at fixed offset pattern).

For nonvanishing, N0(A+M N0)≪_D M²d^6/m^5 + M d^4 + M d^6 < p for large p by 4δ+6λ−5μ<1 and 2δ+6λ<1. Thus evaluated φ(z)=Φ(z,z^p,P_2(z),P_3(z),P_4(z)) nonzero. Degree≤A+p Caux+Mp d≪_D p M d (since M d²/p=o(1) under inequalities, even after dividing m^5).
At actual nonexceptional quintuple of graph hits, select its label tuple/profile; all tests vanish and all divisors' leading coefficients are nonzero, so zero pseudodivision remainder forces original substituted B_ell to vanish. This equals Q^ell φ^{(ell)} at the start by exact block transform. Q(j) unit; first J derivatives vanish. J<p, hence multiplicity ≥J. For large p J≥κ_D M d³/(2m^5), giving number of starts of graph quintuples for each offset pattern
  O_D(p m^5 / d²).
We specifically counted union of all label tuples via a single auxiliary polynomial. Alternatively enforce constraints per label separately with m=1 in J,A, and sum costs; this gives previous constant λ condition 19δ+15ξ<1.

## 5. Physical count and parameters
There are ≤H^4 positive offset patterns. Delete the first occupied row of every genuine quintuple with span≤H after removing exceptional g_i rows. Cost O_D(H^4 p m^5/d²). By 2λ>5δ+5μ this is o(p/H), and on any physical interval N≥p^{1+5δ+5μ−2λ+ε} it is o(N/H) (same global upper count suffices). In remaining rows any H+1 consecutive positions contain at most 4 hits. Thus total O_D(N/H+1), plus exceptional O_D(m) and vertical O_D(N^{2/3}m^{2/3}+m) from section 3. These are absorbed because N≥p^{3δ+2μ+margin} under local condition: 1+5δ+5μ−2λ−(3δ+2μ)=1+2δ+3μ−2λ>2/3 using λ<1/6. Full p similarly since δ,μ small. Parameter feasibility: λ strictly between (5/2)(δ+μ) and min((1−4δ+5μ)/6,(1−2δ)/6) exactly requires 19δ+10μ<1 and 17δ+15μ<1, ensured uniformly by stated δ,ξ conditions. Select midpoint, giving uniform positive slack for all μ∈[0,ξ].
This yields improved joint algebraic graph theorem, explicitly still weaker than ordinary fixed-residue fibre and not a fixed-shift squarefree infinitude proof. The new step replaces 4 aggregate variables plus initial q_p(j) with 3 independently-residuated divided-Frobenius variables and no initial Fermat quotient unknown, enabling more efficient pseudodivision dimension. Earlier differential-stabilization and graph pseudodivision methods are credited as reused, no priority claim.
