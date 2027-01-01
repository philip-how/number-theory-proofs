# Fixed genus-three Jacobian realizes the complete actual factorial CM system by a 64-isogeny

1 January 2027. Exact geometric synthesis of the already independently audited first CM and doubled second CM actual-point construction. It identifies the six-dimensional Kummer/class quotient as the full odd-primary division of one actual point on a fixed genus-three Jacobian, not merely an ad hoc product of auxiliary elliptic fields. This does not give a class upper bound or arbitrary owner exclusion.

Let C/\mathbb Q be the smooth projective hyperelliptic curve \(Y²=1+S^8\), genus3, with basepoint O_C=(0,1). Let E_1/\mathbb Q be \(y²=x³-4x\) (CM by Z[i]) and E_2/\mathbb Q be \(y²=x³-4x²+2x\) (CM by Z[δ], δ=√−2). Write ζ=ζ8, δ=ζ+ζ³. All maps below are over Q(ζ8). Use the CM sign where the differential of [δ] is δ.

**Theorem.** The three pointed morphisms \(f:C→E_1\), \(g_0,g_1:C→E_2\) specified below induce an isogeny
\[
 \Phi:J(C)\longrightarrow E_1\times E_2^2
\]
of exact degree64. Hence \(\Phi\) induces an isomorphism on all odd-prime p^e-torsion modules and identifies the p^e-division torsors of any Abel–Jacobi point with those of its image triple.

## 1. Maps, differentials, degree

Define the first unpointed map by
\[
 x=-4S^4/Y²,\qquad y=4S²(1-S^8)/Y³.
\]
Substitution using Y²=1+S^8 gives y²=x³−4x exactly. At O_C it has value (0,0), so translate by that order-two point to obtain the pointed f (translation does not change invariant differential). Its differential pullback is
\[
 f^*(dx/(2y))=-2S\,dS/Y.
\]
Indeed derivative of x is −16S³(1−S^8)/(1+S^8)², and division by 2y yields the formula. The unpointed map has degree8: for generic x on E_1, the equation x(1+S^8)+4S^4=0 is quadratic in S^4, giving 8 distinct generic S values, and then the value of y determines the sign of Y uniquely. Translation preserves degree.

Define
\[
 g_j(S,Y)=\left((1+s_j²)^2/s_j²,\; Y(1+s_j²)/s_j³\right),\quad s_j=\zeta^j S.
\]
Substitution verifies E_2 equation. Each map sends O_C to O_E2. Its degree is4 by the quartic equation for s_j from x=(1+s_j²)^2/s_j², with Y sign uniquely determined by y generically. Its differential pullback is
\[
 g_j^*(dx/(2y))=(\zeta^{3j} S²-\zeta^j)\,dS/Y.
\]
This follows immediately from the fixed model derivative computation in the factorial/Fermat orbit proof; alternatively differentiate \(x=s²+2+s^{-2}\), \(y=Y(1+s²)/s³\). All rational formulas extend to morphisms on smooth projective curves because their target curves are proper nonsingular.

The pullbacks of the invariant differentials of f,g_0,g_1 span the complete H^0(C,Ω): the three standard basis differentials are dS/Y,S dS/Y,S² dS/Y, and the 2×2 coefficient matrix on the first and third has nonzero determinant ζ³−ζ. Thus the induced homomorphism Φ from the Jacobian to E_1×E_2² has invertible differential at the identity, hence is an isogeny between equal dimension3 abelian varieties in characteristic zero. This proves its degree is finite.

The global point relation \(g_{j+2}=[δ]g_{j+1}+g_j\) holds as an identity of morphisms. Indeed its pullback differential vanishes by the same \(\zeta^l\) polynomial identity for l=1,3 as in the formal-log proof. A morphism of smooth curves to an elliptic curve with identically zero pulled-back invariant differential is constant in characteristic zero (a nonconstant morphism is separable, so its differential generically nonzero). Evaluating at O_C shows the constant zero. Also \(g_{j+4}=-g_j\) directly from coordinates. In particular \(g_3=[δ]g_0-g_1\). This is a geometric, height-free proof of the actual CM orbit relation (not of saturation).

## 2. Exact degree of the isogeny

Use the canonical principal polarizations on the three elliptic factors and J(C), and write the induced homomorphisms again as f,g_j. Their duals are the usual pullback maps on divisor class groups. For a nonconstant pointed curve-to-elliptic morphism a, one has \(a a^\dagger=[\deg a]\) by pushforward of pullback divisors. Hence f f^\dagger=[8], g_j g_j^\dagger=[4]. The mixed homomorphisms between E_1 and E_2 vanish: were a nonzero homomorphism between these elliptic curves to exist over algebraic closure, it would be an isogeny identifying their endomorphism algebras, impossible for the distinct imaginary quadratic CM fields.

Let A=g_0 g_1^\dagger ∈End(E_2)=Z[δ]. The automorphism τ of Q(ζ8)/Q(δ) sends ζ→ζ³. It fixes all E_2 CM endomorphisms, fixes g_0, and sends g_1 to g_3. Since dual maps commute with Galois and \(g_3=[δ]g_0-g_1\), we obtain
\[
 A=\tau(A)=g_0 g_3^\dagger
 =g_0 g_0^\dagger[\bar δ]-g_0 g_1^\dagger
 =-4δ-A.
\]
Thus A=−2δ and A^\dagger=2δ. Here the Rosati involution on the imaginary quadratic endomorphism ring is complex conjugation under the canonical elliptic polarization.

It follows that \(\Phi\Phi^\dagger\) is the block diagonal endomorphism
\[
 [8]\quad\oplus\quad
 \begin{pmatrix}4&-2δ\\2δ&4\end{pmatrix}.
\]
For the second block its determinant over Q(δ) is \(16+4δ²=8\), so its degree is \(N_{Q(δ)/\mathbb Q}(8)=64\). One way to see this degree formula is via the analytic uniformization of a CM elliptic curve: the complex linear matrix acts on the product lattice, and its real covolume factor is the squared absolute value of the complex determinant. The first multiplication-by-8 block has degree 8²=64. Hence \(\deg(\Phi\Phi^\dagger)=4096\), and the dual isogeny has the same degree, giving deg Φ=64 exactly.

For any odd p, an isogeny of degree prime to p induces an isomorphism of p^e torsion group schemes. It also induces bijections on the p^e division torsors of a given point and its image: any preimage on the target division torsor lifts under Φ, and adjusting by a unique element of ker Φ (on which multiplication-by-p^e bijective) gives a preimage of the original source point. These bijections are defined equivariantly over the isogeny base field, not only abstract over algebraic closure. Thus the corresponding full p^e torsion fields and point-division fields are identical over any common base.

## 3. Relation to actual factorial/Fermat owners

For positive factorial F=n!/c0, F+1=D z², set S=α=F^(1/8), Y=√D z. This is an actual point of C over B'=Q(α,ζ8,√D), degree≤64. Its Abel–Jacobi image \([(\alpha,\sqrt D z)-O_C]\) on J(C) maps under Φ to the untwisted first CM original point translated by its rational order-two point, and the two fixed second-CM orbit points Q_0,Q_1 on the good untwist. To check the former identity, the original first CM x-coordinate −4A_4U²/z² becomes after scaling by A_4^(1/4)√D exactly −4F^(1/2)/(F+1), and y becomes 4F^(1/4)(1−F)/(F+1)^(3/2) with the chosen branch, the formula above; the second formulas are exactly those already used. Likewise for Fermat F=2^n, n divisible8, the same actual point has α rational and the two orbit configurations reduce to the independently audited Fermat system.

Adding √D to the previous common base changes degree by at most two, prime to every odd p. The full actual p-primary relative group is preserved under this base change (intersection with a degree≤2 extension cannot shrink a p-group). Local relative groups and p-primary ramification/unramification conclusions are also unchanged as p-groups under degree-coprime local base change. Thus the previously proved six-dimensional full translation and exact unramified quotient at every exterior actual factorial owner h=v_p(F+1) and level e have a single fixed-Jacobian realization over B' and its full p^e torsion field. More explicitly the Kummer torsor of this actual Abel–Jacobi point has full additive group (Z/p^e)^6, with maximal unramified quotient (Z/p^min(e,floor((h−1)/2)))^6, split over 2F(F+1) and p as in the individual CM proofs. Translation by the order-two point makes no difference to odd p^e division fields. The analogous native Fermat six-dimensional result follows from its own independently audited full half-line and doubled-orbit arguments. The independent tame F radical remains a separate ray factor, not a seventh Jacobian coordinate.

This synthesis uses a fixed curve and exact isogeny, not a claim that a genus-three point is arbitrary on its Jacobian. The actual point's radical coordinates and the owner depth are retained. It supplies no class-number upper bound, no arbitrary owner exclusion, and no fixed-shift squarefree-infinitude theorem.
