# Polynomial saving for factorial Fermat digits via aggregate Frobenius defects

*AI-assisted proof note, December 2026. Unconditional. No priority claim is made for the elementary polynomial quotient identities or for the resulting estimates. This improves the previous logarithmic wild-digit bound to a polynomial saving using two scalar Frobenius defects, regardless of the two gap lengths. It does not improve the known ordinary fixed-residue bound or establish squarefree infinitude for fixed shifts.*

## 1. Statement

Let p be an odd prime, let q_p(u)=(u^{p-1}-1)/p mod p on p-adic units, and let F_p(n)=q_p(n!) for 0≤n<p. If a menu T⊂Fp has m elements, where m≤p^xi for fixed 0≤xi<1/12, then for every fixed 0<delta<(1−12xi)/14,
\[
\#\{0\le n<p:F_p(n)\in\mathcal T\}\ll_{\xi,\delta}p^{1-\delta}.
\tag{1}
\]
In particular for any fixed nonempty digit menu, or menus of subpower cardinality m=p^{o(1)}, the count is O_epsilon(p^{13/14+epsilon}) for every epsilon>0. The same conclusion applies to actual factorial square contacts with fixed signed shifts after replacing them by their Fermat quotient digit menu; this condition alone does not track their ordinary residue.

More precisely let H=floor(p^delta). The union of starting rows of any three occupied rows of total span at most H has size O(p^{1−delta−eta}) for some eta>0 depending on xi,delta. Deleting those starts leaves at most two occupied rows in any H+1 consecutive indices. Consequently on any physical interval of N consecutive rows the occupied count is at most 2N/(H+1)+2+O(p^{1−delta−eta}), uniformly in the interval. In particular for N≥p^{1−eta/2} the bound is (2+o(1))N/(H+1)+O(1). A separate pair-edge estimate in Section 7 retains the stronger 'at most one' spacing conclusion for a shorter polynomial span; neither assertion controls the fixed ordinary residue fibre.

## 2. Aggregate Frobenius defect

For an integer polynomial P(T) define the integer polynomial
\[
 C_P(T)=\frac{P(T)^p-P(T^p)}p.
\tag{2}
\]
Its coefficients are integers because of the characteristic-p Frobenius identity for integer coefficients. We use the same symbol for its reduction in Fp[T]. If deg P=h, then deg C_P≤hp. For any integer j with p∤jP(j), expansion of j^p=j+pj q_p(j) mod p² and the first-order polynomial congruence give
\[
 P(j) q_p(P(j))=C_P(j)+j P'(j)q_p(j)\quad\bmod p.
\tag{3}
\]
Indeed P(j)^p−P(j)=p P(j)q_p(P(j)) mod p², and P(j^p)−P(j)=pj q_p(j)P'(j) mod p². This is a numerical identity using the actual integer j.

Differentiate the integer polynomial (2) before reduction:
\[
 C'_P(T)=P(T)^{p-1}P'(T)-T^{p-1}P'(T^p).
\]
Write K=Fp(Z), with independent T and evaluate Z=z^p,T=z at a transcendental z. Thus the ordinary derivative of C_P(z) is the evaluation of the rational function
\[
 R_P(T,Z)=P(Z)\frac{P'(T)}{P(T)}-\frac ZT P'(Z).
\tag{4}
\]
All P on the right are reduced modulo p. For P_h(T)=prod_{a=0}^{h−1}(T+a), with 2≤h≤H<p, every nonzero root −a,1≤a<h, is a simple pole of R_P whose residue is P_h(Z)≠0 in K.

For a dilation k in Fp^×, the derivative of C_{P_{h'}}(kz) is the evaluation of
\[
 R_{h',k}(T,Z)=kP_{h'}(kZ)\frac{P'_{h'}(kT)}{P_{h'}(kT)}
              -\frac{kZ}{T}P'_{h'}(kZ).
\tag{5}
\]
This follows by applying the chain rule and (kz)^p=kz^p. At every nonzero root −a/k the residue is P_{h'}(kZ). If these two families of nonzero roots are disjoint, each R_i has a private nonzero pole and the two residue vectors are linearly independent over K. For nested undilated products 2≤h<h'≤H they are also independent: the second function has a nonzero pole at −h absent from the first, and the first has a nonzero pole at −1. In the nested case h=1, C_T=0 and only the second function is used; its residue at −1 is nonzero. There is only one possible extra pole T=0. The total number of distinct poles is ≤2H, including either case. All poles are finite, simple, and lie in Fp. Taking Q(T) as their product, q=deg Q≤2H, each QR_i is a polynomial of T-degree at most q−1 and Z-degree at most H. This is the key reduction: two defect functions replace a number of separate finite logs proportional to H.

## 3. Differential injectivity for at most two aggregate functions

Let there be r=1 or 2 aggregate functions y_i(z), with derivative rational functions R_i having independent residue vectors as in Section 2. Set
\[
 \mathcal D=\partial_T+\sum_{i=1}^r R_i\partial_{Y_i},\qquad N_0=\binom{d+r}{r}.
\]
For polynomials in K[T,Y_1,...,Y_r] of T-degree≤A, total Y-degree≤d, evaluation (T,Z,Y_i)=(z,z^p,y_i(z)) is injective provided
\[
 d<p,\qquad N_0(A+2H N_0)<p.
\tag{6}
\]

Proof: the argument in the earlier differential-stabilization note applies with q≤2H rather than the number of scalar variables. For completeness, suppose P_0 is a nonzero evaluated relation. Work over K(T) in the N_0-dimensional vector space of Y-polynomials of total degree≤d. Put P_j=D^j P_0. Their evaluations vanish by (4)-(5) and ordinary differentiation, Z having derivative zero. Polynomial numerator rows B_j=Q^j P_j have T-degree≤A+qj and total Y-degree≤d, by recurrence B_{j+1}=Q D B_j−jQ'B_j. At the first linear dependence index t≤N_0, their K(T)-span W is D-stable; differentiating rational combinations verifies this directly. Take the echelon row P_* of smallest possible graded-lex leading monomial, leading coefficient one. Its coefficients and row-combination multipliers are ratios of pivot minors of numerator rows, of T-degree≤t(A+q(t−1))<p in numerator and denominator. Under evaluation T=z, coefficients in Fp(Z) evaluate in Fp(z^p). The degree of z over this field is p, hence every nonzero denominator of T-degree<p evaluates nonzero, so P_* is also an evaluated relation.

The leading coefficient of P_* is constant, while all Y-derivations lower graded lex order. Thus D P_*=0 by minimality of its leading monomial. Its highest homogeneous Y-component has coefficients with derivative zero; with reduced numerator and denominator degrees<p these coefficients belong to K (coprimality gives numerator and denominator divide their derivatives, hence both constant in T). If that component has positive degree, some partial derivative is nonzero since d<p. The coefficients in the next homogeneous degree then give at some monomial a rational derivative equal to a nonzero K-linear combination of the R_i. Such a combination has a nonzero simple-pole residue by residue-vector independence. Rational derivatives have zero simple-pole residues, contradiction. If the highest degree is zero, P_* is a nonzero constant in K and cannot evaluate to zero. This proves (6). In particular no bound on the Z-degree of coefficients in K is needed; the T-degree restriction alone controls evaluation.

## 4. Scalar test via Stepanov

Assume H≥2 and r=1 or 2 aggregate functions with degrees≤Hp and independent residue vectors as above. Let A_i(T) be polynomials in Fp[T] with degrees≤H, not all zero, and R_0(T) a polynomial of degree≤2H. We count finite-field solutions to
\[
              \sum_{i=1}^r A_i(T)y_i(T)=R_0(T).
\tag{7}
\]
Take integers d≥2, A=100H²d², C=Hd, J=floor(Hd²/100); assume Hd²≥200, (6), and A≤pHd. Then the count is O(p/d+H) with an absolute constant.

Choose auxiliary Φ(T,Z,Y_1,...,Y_r) over Fp, T-degree≤A, Z-degree≤C, total Y-degree≤d; there are (A+1)(C+1)N_0 unknowns. Reorder so A_r is nonzero. For each 0≤j<J require Q^j D^jΦ to vanish identically after Z=T and solving (7) for Y_r, clearing A_r^d. Before specialization the numerator recurrence bounds T-degree by A+2Hj, Z-degree by C+Hj (QR_i has Z-degree≤H), total Y-degree≤d. Setting Z=T adds those two degree bounds. Substitution/clearing adds at most 2Hd, since for r=2 each monomial Y_1^u Y_2^v with u+v≤d yields A_2^{d−v}Y_1^u(R_0−A_1Y_1)^v, with T-degree≤H(d−v)+2Hv≤2Hd and total surviving Y-degree≤d. Thus total T-degree≤A+C+3Hj+2Hd≤2A by the stated choices, and at most (2A+1)N_1≤3A N_1 homogeneous linear constraints per derivative, where N_1=binom(d+r−1,r−1) is the number of remaining Y-monomials. When r=1, the substitution is simply Y_1=R_0/A_1, and the same degree bound holds. All J derivatives therefore impose at most 3AJN_1 < (A+1)(C+1)N_0, since N_0/N_1=1+d/r≥1+d/2 and 3J≤3Hd²/100 <C(1+d/2). There is a nonzero Φ satisfying them, and (6) proves its evaluated polynomial is nonzero.

At every solution of (7) outside poles of Q or zeros of A_r, all first J derivatives vanish, using z^p=z at the physical field point. J<p follows from (6): N_0 A≥A≥100H²d²>J. Hence the root multiplicity is ≥J. Evaluated degree is at most A+pC+Hp d≤3pHd, because deg C_P≤Hp, also after dilation. Root count is at most 3pHd/J≤600p/d, since J≥Hd²/200; removed poles and zeros cost ≤3H. This proves (7)'s bound. It is critical that C_P may have degree hp rather than p, fully accounted for in A,C,J and the evaluated degree.

## 5. Three actual digit hits: nested aggregate functions without dilation

Let E be the set of physical starts j−1 for which there exist 1≤s<t≤H, j+t−1<p, and the three rows j−1,j+s−1,j+t−1 are occupied. Fix gap pair s,t and target labels τ_0,τ_1,τ_2 from the menu. Then q_p(P_s(j))=τ_1−τ_0 and q_p(P_t(j))=τ_2−τ_0. Put B_h(T)=T P'_h(T) for h∈{s,t}, a nonzero polynomial of degree h. At the actual j formula (3) gives
 C_{P_s}(j)+B_s(j)q_p(j)=P_s(j)(τ_1−τ_0),
 C_{P_t}(j)+B_t(j)q_p(j)=P_t(j)(τ_2−τ_0).
Eliminating q_p(j) gives the single linear test
\[
 B_t(T) C_{P_s}(T)-B_s(T) C_{P_t}(T)
 =B_t(T)P_s(T)(τ_1−τ_0)-B_s(T)P_t(T)(τ_2−τ_0).
\tag{8}
\]
Its coefficient degrees are at most H and RHS degree at most 2H. If s≥2, the two aggregate functions have linearly independent residue vectors by the nested-pole argument in Section 2. If s=1, C_{P_s}=0, and the remaining coefficient −B_s(T)=−T is nonzero; use the one-variable version. Thus Section 4 bounds the number of physical starts for a fixed pattern and labels by O(p/d+H), provided its parameter conditions hold. There are O(H²m³) patterns and labels, so
\[
                         |E|\ll H²m³(p/d+H). \tag{9}
\]
There are no dilations or carry variables in this argument.

## 6. Explicit powers and deletion

Fix 0≤xi<1/12 and 0<delta<(1−12xi)/14. Choose a fixed lambda such that 3delta+3xi<lambda<(1−2delta)/4. Set H=floor(p^delta), d=floor(p^lambda). Then A=100H²d², C=Hd, J=floor(Hd²/100) satisfy (6) for either r=1,2 because N_0=O(d²), N_0(A+2H N_0)=O(H²d⁴)=o(p), d<p. Also A/(pHd)=100Hd/p=o(1), Hd²→∞, J<p, and p/d+H≪p/d. The resulting exponent in (9) is 1+2delta+3xi−lambda<1−delta, with fixed strict margin eta>0.

Delete each lower start j−1 in E once. If three surviving occupied rows lay in any span of H, the lower one would be a marked start, contradiction. Partition a physical interval into blocks of H+1 consecutive rows (and possibly a shorter final block); each has at most two survivors. Adding the exceptional deletions yields 2N/(H+1)+2+O(p^{1−delta−eta}), including N=p. For subpower menus choose xi arbitrarily small, delta arbitrarily close 1/14 as needed. This proves (1) and the stronger local triple-spacing claim.

For context, [Garaev–Luca–Shparlinski](https://arxiv.org/abs/math/0403422) study factorial residues and character sums modulo a prime, and [Shparlinski](https://arxiv.org/abs/1104.3909) studies Fermat quotients of ordinary integer arguments. Neither of the cited results is used here. The estimates below build on the earlier [differential-stabilization note](factorial-fermat-digit-differential-stabilization.md).

The aggregate Frobenius defect mechanism tracks the actual factorial wild digit with a power saving. It neither improves the existing ordinary fixed-residue bound of order p^{2/3}, nor proves a singleton prime-square restriction for fixed shifts.

## 7. Optional stronger pair-spacing conclusion at shorter spans

The dilation variant gives control of the union of all pair starts (rather than triple starts), at a smaller H. For m≤p^xi with 0≤xi<1/16 and every fixed 0<delta<(1−16xi)/22, the union of starts of occupied pairs at distances 1 through H=floor(p^delta) has size O(p^{1−delta−eta}) for some eta>0. Thus after deletion any H+1 consecutive rows contain at most one occupied row. This follows from the following same two-defect argument:

Let E be the set of physical starts j∈[1,p−1] for which there exists 2≤h≤H, j+h−1<p, and F_p(j−1), F_p(j+h−1) both in menu. Then q_p(P_h(j))=τ for some τ∈T−T, at most m² choices. Put B_h(T)=T P'_h(T), a nonzero polynomial of degree h because h<p. Formula (3) says
 C_{P_h}(j)+B_h(j)q_p(j)=P_h(j)τ.

Choose distinct prime dilators a,b∈[K_1/2,K_1], with K_1/2>H, 2K_1 H<p. A point of aE∩bE gives unique physical j,j'∈E and carry aj−bj'=tp (O(K_1) possibilities), k=a/b mod p. Fix a pair h,h' (at most H² choices) and two difference targets τ,τ' (at most m⁴ choices), and the carry. By multiplicative additivity and the shift law q_p(u+pv)=q_p(u)−v/u,
 j'=k j mod p and q_p(j')=q_p(j)+q_p(a)−q_p(b)+t/(a j).
The sign follows from bj'=aj−tp. Let D(T)=q_p(a)−q_p(b)+t/(aT). Applying (3) at both starts and eliminating q_p(j) yields
\[
 B_{h'}(kT) C_{P_h}(T)-B_h(T) C_{P_{h'}}(kT)
 = B_{h'}(kT) P_h(T)τ-B_h(T)P_{h'}(kT)τ'
     +B_h(T)B_{h'}(kT)D(T).
\tag{10}
\]
This is a numerical equation at the physical T=j∈Fp; the reductions C_{P_{h'}}(j') and C_{P_{h'}}(kj) agree because C is an integer polynomial. RHS is polynomial of degree≤2H because both B factors divisible by T. Coefficients on left nonzero degrees≤H; zeros merely count among exceptional points in Section 4. The two nonzero pole sets −a_0 (1≤a_0<h) and −b_0/k (1≤b_0<h') are disjoint: equality would give a a_0=b b_0 mod p, and both positive products are <p. Integer equality impossible for distinct primes a,b>H. Thus (7) applies and bounds each fixed choice by O(p/d+H). Hence
\[
 |a E\cap b E|\ll K_1H²m⁴(p/d+H).
\tag{11}
\]
By taking all M_1≈K_1/log K_1 prime dilators, their two-term inclusion-exclusion union in Fp gives
\[
 |E|\ll p\log K_1/K_1+ K_1² H² m⁴(p/d+H).
\tag{12}
\]
The distance-one starts E_1 satisfy |E_1|≤m² p^{1/2+o(1)} by the earlier product-coset bound: if q_p(j) lies in a fixed fibre, all products of two fibre arguments are integers below p² and in one size-(p−1) coset modulo p². The number of ordered representations of each product is at most p^{o(1)} by the usual divisor bound. Thus each fibre has ≤p^{1/2+o(1)} elements.

### Pair-spacing parameters

Fix 0≤xi<1/16 and 0<delta<(1−16xi)/22. Then (11/2)delta+4xi<1/4. Choose small constants η>0 and κ>delta so that
 2κ+3delta+4xi <1/4−delta/2−η.
Take H=floor(p^delta), d=floor(p^{1/4−delta/2−η}), K_1=floor(p^κ). These powers are positive with δ<1/22, κ+δ<1, K_1/2>H eventually. A=100H²d², C=Hd, J=floor(Hd²/100) satisfy (6) because N0=O(d²), N0(A+2HN0)=O(H²d⁴)=O(p^{1−4η}), and d<p. A/(pHd)=100Hd/p=o(1); Hd²→∞; J<p. Also H d≪p, so p/d+H≪p/d.

Then (12) gives |E|≪ p^{1−κ}log p+p^{1+2κ+2delta+4xi−(1/4−delta/2−η)}. Both exponents are strictly below 1−delta. The distance-one bound has exponent 1/2+2xi+o(1)<1−delta (xi<1/16, δ<1/22). Thus there is a fixed η_1>0 with |E∪E_1|=O(p^{1−delta−η_1}). Delete each marked starting row j−1, once per distinct start, to remove every pair of occupied rows of separation≤H: if two such rows remained, the lower one would have been a marked start. Surviving occupied rows are spaced ≥H+1, giving at most p/(H+1)+1. This proves the pair-spacing assertion and corresponding local bound. For subpower menus, choose arbitrarily small fixed xi,delta arbitrarily close 1/22 as needed.

All identities use actual j and j!, and the new reduction treats each rising-factorial gap through a single aggregate Frobenius defect, not h−1 separate finite logs. It controls wild digit concentration but does not assert uniformity inside a fixed ordinary residue fibre. The fixed-shift singleton square-owner problem therefore remains open.


## 8. Moving polynomial shifts, without a splitting hypothesis

The aggregate Frobenius defect also gives the same polynomial saving for factorial digits tested against arbitrary polynomial shifts of bounded degree, even when their roots lie in ramified extensions.

Fix an integer D≥0. For each p let C_1,...,C_m be integer polynomials of degree at most D (allowed to depend arbitrarily on p, with no restriction on coefficient size or on splitting) and let τ_1,...,τ_m∈Fp be arbitrary. A physical row 0≤n<p is occupied if there exists i such that p∤C_i(n) and
\[
               q_p(n!)-q_p(C_i(n))=\tau_i.
\tag{13}
\]
It is enough to specify the coefficients modulo p²; any integer lifts give the same tests. For any fixed 0≤xi<1/12, m≤p^xi, and fixed 0<delta<(1−12xi)/14, the number of occupied rows is
\[
                O_{D,\xi,\delta}(p^{1-\delta}).
\tag{14}
\]
If N consecutive physical rows are selected, the count is at most \(2(3D+2)(N/(H+1)+1)+O_{D,\xi,\delta}(p^{1-\delta-\eta})\) for H=floor(p^delta) and fixed eta>0. Thus fixed or subpower menus have O_{D,epsilon}(p^{13/14+epsilon}) occupied rows. This includes every actual square contact \(p^2\mid n!+C_i(n)\) by taking τ_i=0: the shift is automatically a unit there because n! is a unit, and q_p(−C_i(n))=q_p(C_i(n)). It is only a necessary wild-digit condition.

### 8.1. Normalized defects of rational functions

For A,B∈Z[T] with nonzero reductions bar A,bar B, define over Fp the rational functions
\[
 L_A(T)=\frac{C_A(T)}{\bar A(T^p)},\qquad
 L_{A/B}=L_A-L_B,\qquad
 U_{A/B}(T)=\frac{\bar A'(T)}{\bar A(T)}
                       -\frac{\bar B'(T)}{\bar B(T)}.
\tag{15}
\]
Here C_A is the integral polynomial (2) reduced modulo p; bar A' is the derivative of the reduction. L depends on the selected polynomial lifts; there is no need for any uniqueness statement for a formal rational representation. If j is a physical unit at both A,B, (3), divided by their reduced values (bar A(j^p)=bar A(j), similarly B), gives exactly
\[
 q_p(A(j)/B(j))=L_{A/B}(j)+j U_{A/B}(j)q_p(j).
\tag{16}
\]
Rational numbers on the left are p-adic units, with q_p defined mod p in the usual way and additive on products. At transcendental z, the denominators bar A(z^p),bar B(z^p) have derivative zero. Differentiating using (4) gives
\[
 \frac{d}{dz} L_{A/B}(z)
   =\left[U_{A/B}(T)-\frac ZT U_{A/B}(Z)\right]_{T=z,Z=z^p}.
\tag{17}
\]
In particular the formal derivative rational function has only finite simple T-poles, at noncancelled reduced roots and possibly zero. At each nonzero simple root contributed only by a numerator factor T+a the T-residue is one.

These formulas are valid even if the top-degree coefficient of an original polynomial reduces to zero, and even if reduced roots coincide. The polynomial C_A may then contain extra terms in T^p (derivative zero); we still use the full original degree bound for its numerator. A polynomial whose reduction is identically zero never qualifies in (13) and can be omitted. No Frobenius choice on any splitting field is required.

### 8.2. Three selected contacts and independence of the normalized derivatives

Let the three selected rows be j−1,j+s−1,j+t−1, with 1≤s<t≤H, j+t−1<p, and both s and t−s at least 3D+2. Select labels a,b,c for the first, second, third row (here c is a label, not a fixed additive shift). Define the integral rational functions
\[
 R_s(T)=P_s(T)\frac{C_a(T-1)}{C_b(T+s-1)},\qquad
 R_t(T)=P_t(T)\frac{C_a(T-1)}{C_c(T+t-1)}.
\]
Each quotient is represented using the displayed integer numerator and denominator. Comparing (13) at the selected rows gives \(q_p(R_s(j))=\tau_b-\tau_a\), \(q_p(R_t(j))=\tau_c-\tau_a\). All evaluated factors are p-units.

The two derivative functions from (17) have linearly independent residue vectors over K=Fp(Z). In the first factorial block there are s−1>3D nonzero labels a_0=1,...,s−1, and in the new block t−s>3D labels a_0=s,...,t−1. Among the two blocks choose respectively one −a_0 avoiding every zero of the three reduced shifted polynomials \(\bar C_a(T-1),\bar C_b(T+s-1),\bar C_c(T+t-1)\). At most 3D distinct labels can be excluded in either block by the degree bounds. The pole from the later block occurs in the t function with residue one and not at all in the s function. The pole from the first block occurs in the s function with residue one. All these are nonzero field elements because H<p. This proves independence, also showing that neither U_{R_s} nor U_{R_t} is identically zero.

Let Q_T(T) be the monic squarefree product over Fp of the distinct irreducible factors of
\[
 T P_t(T)\bar C_a(T-1)\bar C_b(T+s-1)\bar C_c(T+t-1).
\]
Its degree q is at most H+3D+1. It contains T; it clears both U_i(T) and the extra 1/T. As log derivatives U_i are proper rational functions with simple poles over an algebraic closure, Q_T U_i has T-degree≤q−1 (also directly by the sum-of-log-derivatives expression). Define Q_Z(Z)=Q_T(Z) and Q(T,Z)=Q_T(T)Q_Z(Z). Then the two normalized derivative functions R_i(T,Z) from (17) satisfy
\[
 QR_i=(Q_T U_i(T))Q_Z-Z(Q_Z U_i(Z))Q_T/T.
\]
This polynomial has T-degree≤q−1 and Z-degree≤q. The pole factors may be nonsplit over Fp, but Laurent residues are fully legitimate over the algebraic closure of K. Our two distinguished poles are actually Fp-rational.

Put B_i(T)=T Q_T(T)U_i(T), i=s,t. These are nonzero polynomials of degree≤q. From (16), multiply each equation by Q_T(T), eliminating q_p(j) by multiplying the s equation by B_t and the t equation by B_s, then cancel the common Q_T (nonzero at every physical selected contact). This gives the scalar linear test in the two normalized defects
\[
 B_t(T)L_{R_s}(T)-B_s(T)L_{R_t}(T)
       =B_t(T)(\tau_b-\tau_a)-B_s(T)(\tau_c-\tau_a).
\tag{18}
\]
In this calculation the argument T is j in Fp; the notation refers to the reduced numerical value of L. Every coefficient and RHS polynomial in (18) has degree≤q.

### 8.3. Stepanov with a T,Z-polynomial denominator

For completeness we adapt Sections 3–4 to this rational-function situation. Set G=H+4D+1, so q≤G, and use K=Fp(Z). In the differential injectivity proof the functions y_i(z)=L_{R_i}(z) are rational in z, not necessarily polynomial. The evaluation of K[T] is still injective for T-degree<p, and evaluation of y_i, R_i and Q in Fp(z) is defined: their denominators are nonzero polynomials in z. The row-space proof applies with Q=Q_T Q_Z, ∂_T Q_Z=0, and q replacing 2H. Numerator row recurrence remains \(B_{j+1}=Q\mathcal D B_j-j(\partial_T Q) B_j\) and T-degree≤A+qj. The same residue contradiction proves injectivity under \(d<p\), \(N_0(A+2G N_0)<p\), \(N_0=\binom{d+2}{2}\). No constraint on coefficient heights in Z is necessary.

For the auxiliary choose A=100G²d², C=Gd, J=floor(Gd²/100), with Gd²≥200 and A≤pGd. The derivative numerator \(Q^j\mathcal D^j\Phi\) has T-degree≤A+qj and Z-degree≤C+qj, because both Q and QR_i have Z-degree≤q. Thus after Z=T its T-degree≤A+C+2qj. Solving (18) for one defect and clearing its nonzero coefficient to power d adds at most qd since both coefficients and RHS have degree≤q. Total T-degree remains ≤2A. The same count of at most (2A+1)(d+1) constraints per derivative versus (A+1)(C+1)binom(d+2,2) unknowns gives a nonzero auxiliary. Injectivity proves its evaluated rational function is nonzero.

To bound its zeros, both evaluated normalized defects have a common denominator dividing the nonzero polynomial
\[
 D_*(z^p),\qquad
 D_*(T)=P_t(T)\bar C_a(T-1)\bar C_b(T+s-1)\bar C_c(T+t-1).
\]
Indeed the P_s factor divides P_t, and L for the displayed product and quotient may be written as the sum/difference of the separate normalized defects after evaluation. This latter additivity is exact modulo p: for integer polynomials A,B,
\(C_{AB}=A(T)^p C_B+B(T^p)C_A\) before reduction, so division by \(\overline{AB}(T^p)\) after reduction gives \(L_{AB}=L_A+L_B\). The common denominator therefore has degree≤p(H+3D). On multiplying each defect by this denominator, the numerator has degree at most p(H+4D), including the possible drop in reduction degree of an original polynomial shift: deg C_P≤p deg P for the original lift, and a common denominator quotient has degree≤p(deg D_*−deg bar P). Thus numerator and denominator degrees are≤pG.

After multiplying the evaluated auxiliary by \(D_*(z^p)^d\), it is a nonzero polynomial of degree≤A+pC+pGd≤3pGd. At a solution of (18) outside zeros of the eliminated coefficient and the denominators, the first J derivatives of the evaluated rational function vanish by construction; all denominators including \(D_*(z^p)\) are units there. Hence its numerator has multiplicity≥J (ordinary derivatives up to J−1 with J<p). The removed points cost O(G), so the count is O(p/d+G), with an absolute constant. At actual selected rows the denominator zeros are absent by the unit hypothesis; counting all other possible algebraic solutions is an upper bound.

### 8.4. Uniform parameters and local packing

For fixed D and p sufficiently large, set H=floor(p^delta), d=floor(p^lambda), with \(3\delta+3\xi<\lambda<(1-2\delta)/4\) as before. G=H+4D+1=O_D(H); the same injectivity and multiplicity inequalities hold since \(N_0(A+2G N_0)=O_D(H²d⁴)=o(p)\), A≤pGd, J<p. Thus every fixed s,t and labels a,b,c yields O_D(p/d+H) starts.

Mark every lower starting row of any three occupied rows of total span≤H whose successive gaps are both at least 3D+2. There are O(H²m³) patterns and labels. The union of marked starts is therefore \(O_D(H²m³(p/d+H))=O_{D,\xi,\delta}(p^{1-\delta-\eta})\) for fixed eta>0. Delete the marked starts once each. In any interval of H+1 physical rows there can be at most 2(3D+2) retained occupied rows: otherwise take the first, skip at most 3D+2 physical positions including it to reach a second at distance≥3D+2, and repeat to reach a third (at most 2(3D+2) rows exhausted). Such a triple lies in the interval and would have marked its lower row. Partitioning an arbitrary N-row interval gives the asserted local bound.

This extension is uniform over all degree-D polynomial coefficients modulo p², not merely fixed polynomials or polynomials splitting in unramified extensions. It still concerns wild digits, not a stronger fixed ordinary-residue estimate or fixed-shift squarefree infinitude.
