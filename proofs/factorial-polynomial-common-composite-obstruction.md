# Common-composite and moment obstructions for universal factorial powers

*AI-assisted proof note, 22 December 2026. Independently AI-audited. This is a further restriction on universal polynomial factorial identities, not a resolution of the fixed-shift squarefree-infinitude questions.*

We use the [polynomial factorial grouping and residual-power criterion](factorial-polynomial-carry-grouping.md) and the [nested two-group obstruction](factorial-polynomial-nested-higher-power-obstruction.md). Exactly \(2r\) distinct nonconstant polynomial factorial arguments, possibly with a fixed rational coefficient or constant arguments, can form a universal \(r\)-th power only in two groups of \(r\) arguments differing by integer constants. Removing the factorial base powers leaves an algebraic identity
\[
 A(P(t))B(Q(t))=\text{constant}\cdot R(t)^r,\qquad
 A(x)=\prod_{i=0}^{H-1}(x-i)^{u_i},\quad
 B(x)=\prod_{j=0}^{K-1}(x-j)^{v_j}.
 \tag{1}
\]
Both polynomial centres have positive leading coefficients; the weight profiles are nondecreasing and each attains every weight \(1,\ldots,r-1\), with contiguous plateaus. In particular \(H,K\ge r-1\). The earlier nested theorem excludes one centre being a polynomial in the other for \(r\ge4\).

The new conclusions are:
- For every odd integer \(r\ge5\), **the two centres in (1) cannot have any nonconstant common rational composite**, even with hidden fibre roots and arbitrary degrees.
- If \(d=\deg P\le e=\deg Q\), \(r\ge5\) odd, then such an identity is impossible whenever
\[
 \max(1,\lceil(d+e-2)/d\rceil)+
 \max(1,\lceil(d+e-2)/e\rceil)\le r-2.
 \tag{2}
\]
In particular for odd \(r\ge7\) it is impossible for all \(e\le(r-5)d\), including equal degrees.
- All reflected weight profiles (including same-step arithmetic progressions of factorial arguments) are excluded for odd \(r\ge5\), with no degree restriction.
- For \(r\ge4\), all affine symmetries of either centre must be shared by the other. A centre affinely equivalent to a pure power, including any quadratic centre, is impossible.

## 1. Exclusion of common composites

For this section \(r\ge5\) is odd. Suppose the intersection \(\mathbb C(P)\cap\mathbb C(Q)\) is nonconstant. By Beals, Wetherell and Zieve, [Polynomials with a common composite](https://arxiv.org/pdf/0707.1552), Theorems 3.1 and 5.1, the centres have a polynomial common composite and a common inner polynomial \(W\) of degree \(\gcd(d,e)\). Put \(P=U(W)\), \(Q=V(W)\), where \(U,V\) have coprime degrees \(a\le b\). The case \(a=1\) is nested, already excluded. For \(2\le a<b\) the cited theorem gives power or Dickson type, up to affine output transformations.

Write \(F(y)=A(U(y))B(V(y))\). At any root \(\xi\) of \(F\) whose multiplicity \(m\) is nonzero modulo \(r\), all roots of \(W-\xi\) must have multiplicity divisible by \(r/\gcd(r,m)\ge3\). That fibre uses at least \(2\deg(W)/3\) of the derivative-degree budget of \(W\). Thus the finite divisor of \(F\), reduced modulo \(r\), is supported on **at most one point**. This observation does not assume the selected fibres are fully visible.

### Power type

Here \(U=\sigma_1(y^a)\), \(V=\sigma_2(y^j J(y^a))\) with \(\gcd(j,a)=1\). Let \(\zeta\) be a primitive \(a\)-th root of unity. The rotation leaves \(U\) unchanged and satisfies \(V(\zeta y)=L(V(y))\) for an affine rotation \(L\) of order \(a\). The divisor of
\[
 \frac{F(\zeta y)}{F(y)}=\frac{B(L(V(y)))}{B(V(y))}
\]
modulo \(r\) is supported on at most two finite points.

If \(t\) is a finite point where the divisor of \(B(L(t))/B(t)\) is nonzero modulo \(r\), then all roots of \(V-t\) outside those at most two exceptional points have multiplicity divisible by an integer at least three. For \(J_0\) such bad values, the derivative-degree budget spent is therefore at least \((2/3)(bJ_0-2)\): if \(j_t\) exceptional distinct points lie over \(t\), then the number of distinct roots is at most \(b/3+(2/3)j_t\). Two bad values would already require more than \(b-1\). Exactly one is impossible because the order at infinity of \(B(L(t))/B(t)\) is zero and the sum of its finite valuations is zero. Thus the whole weighted profile of \(B\) is invariant, modulo \(r\), under \(L\). Each selected level has weight \(1,\ldots,r-1\), so the actual real target set must be invariant. A rotation of order \(a\ge3\) cannot preserve a collinear finite set with at least two points; order two reflects the extremes, whose distinct weights 1 and \(r-1\) cannot agree modulo \(r\). Contradiction.

### Dickson type, including hidden fibres

A zero Dickson parameter gives power type. Otherwise normalize the common inner variable and affine output maps so that \(U=\sigma_1(T_a(y))\), \(V=\sigma_2(T_b(y))\) with Chebyshev polynomials. Under \(y=(z+z^{-1})/2\), put
\[
 C(u)=A(\sigma_1((u+u^{-1})/2)),\qquad
 D(v)=B(\sigma_2((v+v^{-1})/2)).
\]
Then \(C(z^a)D(z^b)=F((z+z^{-1})/2)\). In \(\mathbb C^\times\) its divisor modulo \(r\) is supported on a set \(E\) of at most two points. If there are two, they are an inverse pair with the same nonzero residue \(m_0\); if there is one, it comes from ramification at \(z=\pm1\). All noncritical roots of \(C\) have their ordinary profile weight and its critical roots \(u=\pm1\) have twice that weight, still nonzero since \(r\) is odd.

Rotate \(z\) by a primitive \(b\)-th root of unity \(\xi\). The \(D\)-factor is unchanged. Thus the divisor of \(C(\xi^a u)/C(u)\), pulled back by \(u=z^a\), is supported in \(E\cup\xi^{-1}E\), of size at most four. The pullback is unramified on \(\mathbb C^\times\), so at most \(\lfloor4/a\rfloor\) nonzero finite points of \(u\) have nonzero residue. The orders at zero and infinity of the ratio are zero; exactly one such point is impossible. If \(a\ge3\) the ratio divisor vanishes modulo \(r\), so the divisor of \(C\) is invariant under the primitive \(b\)-rotation \(\xi^a\).

For \(a=2\), if invariance fails there must be exactly four bad \(z\)-points: \(E\) and \(\xi^{-1}E\) are disjoint inverse-pair translates with respective residues \(-m_0,+m_0\). As \(r\) is odd, these are distinct. The pullback divisor is invariant under negation, hence each of the two pairs is separately negation-invariant. Necessarily \(E=\{i,-i\}\). In the \(u\)-variable the difference of rotated and unrotated residue profiles is then
\[
 m_0(\mathbf1_{u=-\xi^{-2}}-\mathbf1_{u=-1}).
\]
It follows that the divisor of \(C\) with residue \(m_0\) subtracted at \(-1\) is rotation-invariant. This is the only possible one-point modification, and only for \(a=2\).

All normalized target levels lie in the real interval \([-1,1]\). Indeed, a root \(u\) of \(C\) off the unit circle survives the possible modification at \(-1\), and rotation invariance supplies its whole orbit. The images \((\xi^{aj}u+\xi^{-aj}u^{-1})/2\) of that orbit lie on a nondegenerate ellipse and are distinct; at least three are noncollinear. But they belong to the affine inverse image of a real integer target set, a line, contradiction. It follows that \(\sigma_1\) is real affine (at least two distinct real normalized levels map to real targets), the normalized levels form an arithmetic progression, and each weight occupies a contiguous block.

A generic rotation orbit avoiding \(\pm1\) has constant ordinary weight and contains normalized levels on both sides of zero (their sum is zero, not all zero because \(b\ge3\)). Thus there is at most one weight on all such generic orbits: the same monotone contiguous weight block must span zero. If \(b\ge5\), the noncritical levels of every special orbit containing \(\pm1\) also span zero; the possible one-point modification affects only \(-1\). Hence there is at most one noncritical weight, plus the weights at the two endpoints, contradicting \(r-1\ge4\).

If \(b=4\), necessarily \(a=3\); there is no modification. A supported special orbit includes both endpoints, whose doubled multiplicities cannot agree modulo odd \(r\) since these are the extreme, differently weighted labels. Without that orbit only the generic weight is possible.

For \(b=3,a=2\), the two special orbits give levels \(1,-1/2\) and \(-1,+1/2\). If both orbits support the modified divisor, the actual set contains \(1,\pm1/2\), even if \(-1\) itself has been modified out. The arithmetic progression then contains zero and has rational step, whereas rotation of a root \(u=i\) at level zero gives the irrational level \(\sqrt3/2\) or \(-\sqrt3/2\), impossible. If only the first special orbit is supported, actual inclusion of \(-1\) would force \(+1/2\) in the arithmetic progression, contradicting absence of the second orbit. Without \(-1\) this case has at most two special weights and a generic weight. If only the second orbit is supported, likewise there are at most two special weights and a generic weight. If neither is supported, only the generic weight and possibly the modified endpoint \(-1\) remain. All cases contradict the required \(r-1\) weights.

This proves that for every odd \(r\ge5\) any hypothesized template (1) must have \(\mathbb C(P)\cap\mathbb C(Q)=\mathbb C\). In particular, a threshold on common preimage-set cardinality is unnecessary when a common composite can be forced by another method.

## 2. Logarithmic derivatives of the weight blocks

For every weight \(w=1,\ldots,r-1\) let
\[
 C_w(t)=
 \frac{\prod_{i:u_i=w}(P(t)-i)}
 {\prod_{j:v_j=r-w}(Q(t)-j)}.
\]
At any point where both derivatives \(P',Q'\) are nonzero, a selected root on either side must pair with a simple root of complementary weight on the other, since their sum must be a multiple of \(r\). Thus every finite zero or pole of \(C_w\) belongs to \(S=\{t:P'(t)Q'(t)=0\}\), with \(|S|\le d+e-2\). The logarithmic derivatives have only simple poles in this set.

Choose an integer vector \((\gamma_w)\ne0\) which annihilates the target moment rows
\[
 \sum_w\gamma_w\sum_{i:u_i=w}i^\ell=0\quad(0\le\ell<A_0),
 \qquad
 \sum_w\gamma_w\sum_{j:v_j=r-w}j^\ell=0\quad(0\le\ell<B_0).
 \tag{3}
\]
Expanding \(P'/(P-i)\) and \(Q'/(Q-j)\) at infinity gives
\[
 \sum_w\gamma_w C_w'/C_w
   =O\big(t^{-1-\min(A_0d,B_0e)}\big).
\]
If \(\min(A_0d,B_0e)\ge |S|\), this rational function must vanish identically since its denominator has degree at most \(|S|\) and only simple poles. Consequently \(\prod_w C_w^{\gamma_w}\) is constant. Its numerator and denominator profiles are disjoint nonempty weight blocks with nonzero exponent vector, so this gives a **nonconstant** rational common composite of \(P,Q\).

In particular take \(A_0=\max(1,\lceil(d+e-2)/d\rceil)\), \(B_0=\max(1,\lceil(d+e-2)/e\rceil)\). Under (2) there are at most \(r-2\) linear equations in \(r-1\) unknowns, all integral, giving a nonzero rational and hence integer vector in (3), as required. Applying Section 1 proves (2). For \(e\le(r-5)d\) we have \(A_0\le r-4,\ B_0\le2\), giving the stated simpler corollary when \(r\ge7\).

## 3. Reflected and arithmetic profiles

Suppose the complementary weight-block lengths in the two profiles agree, so the corresponding sets of labels are reflected via \(i\mapsto H-1-i\) (necessarily \(H=K\)). Their moment rows up through degree \(A_0-1\) span the same space. Take \(A_0=B_0=r-2\), giving a nonzero vector in (3).

At either centre a selected root invisible modulo \(r\) must have multiplicity at least three, so the full multiplicity weight lost by discarding such roots and counting the remaining distinct roots is at most \(3/2\) times the derivative-degree loss. Hence the common visible set in (1) has cardinality
\[
 eH-\tfrac32(e-1)\le |\{\text{visible roots}\}|\le dH.
\]
In particular \(e/d\le H/(H-3/2)\le 4/(4-3/2)=8/5\). For \(r\ge5\) this gives \((r-2)d>d+e-2\). The moment method contradicts Section 1, with arbitrary degrees. This includes both groups being arithmetic progressions of the same step (the weight-block lengths then all coincide).

More generally suppose the complementary block lengths are proportional, \(|J_{r-w}|=\lambda |I_w|\) for all \(w\). Because the blocks are ordered intervals, \(I_w=[a_w,b_w)\cap\mathbb Z\) corresponds to \(J_{r-w}=[\lambda(H-b_w),\lambda(H-a_w))\cap\mathbb Z\), whose endpoints are integers by hypothesis. Faulhaber's formula for sums of powers expresses \(\sum_{i=a}^{b-1} i^\ell\) as the difference of Bernoulli polynomials of degree \(\ell+1\) divided by \(\ell+1\). After the displayed affine rescaling the analogous difference is a linear combination of the original power sums of orders at most \(\ell\) (the constant polynomial cancels). Thus again the simultaneous moment rows have rank at most \(r-2\) for \(A_0=B_0=r-2\). The method applies whenever \(e\le(r-3)d\); the visible-root count suffices, for instance, if \(K\ge H/(r-3)+3/2\). This covers certain unequal steps as well. It does not assert the obstruction for all possible degree ratios.

## 4. Shared affine symmetries (also for even exponents)

Let \(r\ge4\) and suppose \(P\circ\tau=P\) for a nonidentity affine map \(\tau\). Such a symmetry has finite order, because the nonconstant polynomial \(P\) has finite fibres. From (1),
\[
 B(Q(\tau(t)))/B(Q(t))
\]
is an \(r\)-th power up to a constant. Split \(B\) into its ordinary weight blocks \(B_w\); use the ratios \(B_w(Q(\tau(t)))/B_w(Q(t))\) in the preceding logarithmic derivative argument, this time with the *same* weight on each side. Away from the two critical sets equality of the residues forces equal weight, so their logarithmic derivatives have at most \(2e-2\) possible simple poles. The moment rows are identical between the two sides, hence we can annihilate the \(r-2\) rows of orders 0 through \(r-3\) with a nonzero vector. Since \((r-2)e\ge2e>2e-2\), their multiplicative product is constant, proving \(Q,Q\circ\tau\) have a nonconstant common rational composite. By Beals–Wetherell–Zieve Theorems 3.1 and 4.5, equal-degree polynomials with such a composite differ by an affine output map: \(Q\circ\tau=L\circ Q\).

We now know \(B(L(Q))/B(Q)\) is an \(r\)-th power. At any bad target of \(B(L(t))/B(t)\), every root of \(Q-t\) has multiplicity divisible by an integer at least two. Two such fibres would together cost at least \(e\) units of derivative degree, impossible; one is again impossible by the sum of finite divisor residues. The weighted profile therefore must be invariant under \(L\), so \(L\) is the identity: a nontrivial affine symmetry of this finite ordered real set is a reflection and exchanges its unequal extreme weights. Thus \(Q\circ\tau=Q\). By symmetry all affine symmetries of either centre are shared.

In particular if one centre is affinely equivalent to a pure power (including every quadratic polynomial), its full cyclic symmetry forces the other centre to be a polynomial in it. The nested obstruction then excludes (1).

### Scope

These are algebraic exclusions of universal polynomial templates with exactly \(2r\) nonconstant factorials; the main novelty is the common-composite exclusion without a full-visibility assumption, and its consequences from low moments. They leave nonnested high-degree incompatible pairs possible in general. Neither of the actual fixed-translate cases of Erdős #1102 follows from these results.


## 5. Even exponents and further profile consequences

The common-composite obstruction of Section 1 also holds for **every even integer \(r\ge6\)**. Here are the changes necessary for the proof; in particular weights \(r/2\) at double roots must not incorrectly be treated as visible.

An exceptional outer root forces ramification cost at least \(\deg W/2\), still allowing at most one. In the power case, the bad-fibre count now gives at least \((bJ_0-2)/2\) derivative-degree loss. Thus \(J_0\le2\). A nonreal affine rotation of the real line maps at most one point back to that line, giving at least \(K-1\) bad targets in the original support. For a reflection on the real line, an unchanged-weight target and its reflected partner must belong to a single plateau containing the reflection midpoint. At most one plateau can have this property; all the other weights give at least \(r-2\) bad targets. Both lower bounds exceed 2. Hence the power case is excluded.

In the Chebyshev case, the ordinary roots of \(C\) still have nonzero residues; only an endpoint carrying weight \(r/2\) might become invisible. The one possible outer exceptional fibre still gives at most two nonzero finite exceptional points of the Laurent pullback. The support-of-four and unramified pullback argument works as before, except the exceptional residues \(\pm m_0\) may now agree. In the noninvariant \(a=2\) case the two inverse-pair sets \(E,\xi^{-1}E\) are disjoint and their union is invariant under negation. If \(E\) is not itself invariant under negation, its two negatives must lie in \(\xi^{-1}E\); then \(-E=\xi^{-1}E\). The products of the two members on these two sides are respectively \(1,\xi^{-2}\), impossible for a primitive \(b\)-th root with \(b\ge3\). Therefore still \(E=\{i,-i\}\), and the same one-point residue modification at \(-1\) restores invariance.

The ellipse argument applies to all visible ordinary roots, while the possibly invisible endpoints already lie in \([-1,1]\). If \(b\ge5\), each supported ordinary rotation orbit, including the ordinary points in endpoint orbits, spans zero. All ordinary levels have the same weight; at most two additional weights occur at the endpoints. This is impossible for \(r\ge6\). If \(b=4\), a supported endpoint orbit contributes at most three weights (the two endpoints and ordinary level zero), together with at most one generic weight. If absent, at most two endpoint weights and a generic weight are possible. Both totals are less than \(r-1\).

Finally \(b=3,a=2\). If both modified endpoint orbits support nonzero residues, the actual levels \(1,\pm1/2\) occur, so the arithmetic progression and the irrational level in the orbit of zero give the same contradiction as before. If only the positive-endpoint orbit is supported and \(-1\) is an actual target (whether modified or invisible), the progression forces \(+1/2\), contradictory to the other orbit being unsupported. Otherwise at most two weights from the positive orbit plus the generic weight remain. If only the negative-endpoint orbit is supported, there are at most two weights there, at most one invisible positive-endpoint weight, and at most one generic weight. With neither orbit at most the two endpoints and one generic weight remain. In each case fewer than the required \(r-1\ge5\) weights occur.

This completes the even-exponent extension: the centres in (1) cannot share a nonconstant rational or polynomial composite for **any integer \(r\ge5\)**. The moment degree-ratio condition in Section 2 and its consequences now apply for all such exponents (in particular equal degrees for \(r\ge6\)). For the identical reflected or equal-step profiles of Section 3, replace the invisible-root loss coefficient by 2 for even \(r\). Since \(H=K\ge5\), \(e/d\le H/(H-2)\le5/3<r-3\), so the same proof excludes those profiles. The symmetry lemma was already valid for \(r\ge4\).

Two useful extra moment refinements apply without any assumption on visibility.

- If complementary block-length rows are proportional, the two zeroth moment constraints are redundant with one another. Thus the degree condition of Section 2 suffices with \(A_0+B_0-1\le r-2\) in place of \(A_0+B_0\le r-2\).
- For equal degrees \(d=e\), write \(P=\lambda_P P_0,Q=\lambda_Q Q_0\) with \(P_0,Q_0\) monic. If \(m=\deg(P_0-Q_0)\le2\), odd or even \(r\ge5\) suffices even when the separate first-moment rows are independent. In addition to the two zeroth moments, impose just one constraint that the first moment of the \(P\) block vector, divided by \(\lambda_P\), equals that of the \(Q\) block vector, divided by \(\lambda_Q\). With \(r-1\ge4\) unknowns there is a nontrivial integer vector. The first-moment difference in the logarithmic derivative is then a multiple of \(P_0'/P_0^2-Q_0'/Q_0^2=O(t^{-(2d-m)-1})\), by differentiating the rational reciprocal difference. Higher moments contribute \(O(t^{-2d-1})\). Since \(2d-m\ge2d-2\) this kills every simple pole. More generally the proof works if the actual selected-critical support size is at most \(2d-m\). The resulting common composite is excluded by the theorem.

These extensions remain restrictions; in particular nonnested centre pairs with no common composite and sufficiently widely separated arbitrary degrees/profiles remain a possible unresolved case.


## 6. Fourth powers: common composites are impossible as well

For \(r=4\) the common-composite obstruction now holds at arbitrary degrees, despite the possibly hidden ordinary weight-two fibres. Thus the theorem of Sections 1 and 5 holds for every integer \(r\ge4\).

Suppose \(A(P)B(Q)\) is a fourth power with a nonconstant common composite; reduce by the common inner polynomial as before to coprime degrees \(2\le a<b\), the nested case already having been excluded. There is still at most one exceptional outer point, since a nonzero residue modulo four requires ramification cost at least half the inner degree.

In the power case a rotation induces an affine rotation \(L\) on the degree-\(b\) outer values. For the ratio \(B(L(t))/B(t)\), the two possible exceptional outer points give the bound \((bJ-2)/2\le b-1\) on the number \(J\) of bad target values. In particular \(J\le2\). If \(a\ge3\), the line of real targets and its rotated image meet in at most one point. Their symmetric difference has at least \(2(K-1)\ge4\) values, impossible. If \(a=2\), a reflection not preserving the real line has disjoint target lines and is likewise impossible. For a real reflection, a nonempty support symmetric difference must have exactly two elements. The remaining intersection is reflection invariant and all its values have their reflected partners in the same weight plateau. There can be just one such plateau, containing the reflection midpoint. However deleting one of the original targets cannot remove two of the three attained weights. Thus the support is reflection invariant.

Exactly two bad values are then necessary and they are the exchanged singleton extreme levels of weights one and three. Indeed all preserved weights have a common plateau, and if that plateau were an extreme one, the two other weights on the same side of it would generate at least four bad values under reflection. Both bad multiplicity residues are two modulo four. The degree \(b\) is odd; in each of these two fibres all roots outside the two exceptional points have even multiplicity. Each needs at least one odd-multiplicity root. Equality in the derivative budget forces precisely one simple root and all remaining roots double at each level, exhausting the critical degree. The unique simple roots are negatives under the rotation by \(-1\). If these are \(\pm y_0\) and the bad levels are \(j_1,j_2\), then
\[
 (V-j_1)(V-j_2)=(y^2-y_0^2)(V')^2/b^2.
\]
Differentiation and affine normalization give the Chebyshev differential equation, hence \(V\) is affinely \(T_b\) in \(y/y_0\). In the same coordinate \(U\) is affinely \(T_2\). Consequently all possible power cases reduce to the Dickson case.

For the Chebyshev forms use \(C(z^a),D(z^b)\) as in Section 1. Their combined residue divisor in \(\mathbb C^\times\) has at most two exceptional points. The rotation-ratio argument is unchanged from Section 5: the divisor of \(C\) is invariant under rotation of order \(b\) if \(a\ge3\), and if \(a=2\) the only possible modification restoring invariance is subtracting one residue at \(-1\). The divisor of \(D\) is always invariant under rotation of order \(a\), as its pullback degree \(b\ge3\) rules out two bad values and one is impossible by the sum of divisor residues.

**Case \(a=2\).** Sign-invariance of \(D\) pairs ordinary normalized levels \(x\) and \(-x\) with identical weights. All such levels belong to one monotone plateau containing the reflection midpoint zero. This argument works on the normalized affine target line even before showing it is real. To realize all three weights, both endpoints \(\pm1\) must occur with weights one and three, and ordinary levels have weight two (an invisible endpoint has weight two and cannot provide a missing extreme). The normalized line is thus real. Every Laurent residue of \(D\) is even. If \(C\) had any odd-weight ordinary level, its two inverse Laurent roots would each have two distinct \(z^2\)-preimages, producing four odd combined residues that cannot cancel against \(D\). There are at most two exceptional points, so \(C\) also has both endpoints \(\pm1\) with weights one and three, and ordinary levels of weight two. Its arithmetic progression of normalized levels has rational step. The \(+1\) Laurent point is visible and unaffected by the possible modification at \(-1\). Its order-\(b\) orbit forces the rational number \(\cos(2\pi/b)\) into the target progression. Since twice this cosine is an algebraic integer and \(b\ge3\) is odd, necessarily \(b=3\). The progression contains \(\pm1\) and \(-1/2\), hence zero. Rotation of the Laurent root at level zero supplies the irrational level \(\pm\sqrt3/2\), contradiction.

**Case \(a\ge3,b\ge5\).** The unmodified rotational invariance of \(C\), using the ellipse argument of Section 1, puts all ordinary normalized levels in \([-1,1]\); the possibly invisible endpoints already lie there. Every generic orbit and the ordinary part of every endpoint orbit span zero, so all ordinary levels have one weight. Again the three weights require both endpoints with weights one and three, and ordinary weight two. The orbit of \(+1\) forces rational \(\cos(2\pi/b)\), which for \(b\ge5\) is possible only for \(b=6\). Its orbit gives \(1/2\) in the progression containing \(\pm1\). The progression thus contains zero, whose orbit gives the irrational level \(\pm\sqrt3/2\), contradiction.

**Case \(a\ge3,b=4\).** Then \(a=3\). Use the unmodified order-three rotational invariance of \(D\). Every generic orbit spans zero; all generic levels therefore have at most one weight. A visible endpoint has odd weight, and its ordinary opposite half-level has weight two (the doubled odd residue is two modulo four). With neither endpoint visible there can be at most two weights: the generic weight and the invisible endpoint weight two. With exactly one visible endpoint, the other odd extreme weight would need a generic orbit spanning zero, but monotonicity places that opposite extreme entirely beyond the opposite half-level of weight two, so such an orbit is impossible. Both endpoints visible would force \(\pm1,\pm1/2\) into the progression, again giving zero and the irrational orbit contradiction.

All cases are excluded. The new fourth-power boundary argument was independently AI-audited.

## 7. A Pellian obstruction for even exponents

Let \(r\ge4\) be even. In the two-group residual identity let
\[
 A_{\rm odd}(x)=\prod_{u_i\ {\rm odd}}(x-i),\qquad
 B_{\rm odd}(x)=\prod_{v_j\ {\rm odd}}(x-j).
\]
Since the full product is a square, their two compositions have a common squarefree kernel \(D(t)\) over \(\mathbb C[t]\), with square factors removed, allowing constants in the squares. This kernel is nonconstant: if a squarefree target polynomial with at least two distinct roots had a square composition, two full even-multiplicity fibres would each cost at least half the centre degree in critical ramification, impossible. Both profiles have at least two odd-weight levels.

Suppose \(A_{\rm odd}\) is Pellian, meaning \(U(x)^2-A_{\rm odd}(x)V(x)^2=1\) for nonconstant \(U\), and \(B_{\rm odd}\) has even degree. Pulling the norm-one unit \(U+V\sqrt{A_{\rm odd}}\) back along \(P\) yields a nonconstant unit on the smooth curve \(Y^2=D(t)\). It has its zeros and poles supported only at the two points at infinity, since \(\deg D\) is even from the \(A_{\rm odd}\) identity. Map this curve to \(Z^2=B_{\rm odd}(x)\) by \(x=Q(t)\) and \(Z=Y\) times the removed polynomial square factor. The two infinities map to distinct infinities: the leading signs of \(Z/Q^{\deg B_{\rm odd}/2}\) are opposite. No finite point maps to infinity. Taking the function-field norm of the pulled unit therefore gives a nonconstant unit on this second affine curve, since its nonzero opposite orders at infinity push forward to nonzero opposite orders. After scaling by a constant, its quadratic involution norm is one. In the smooth affine ring of the squarefree hyperelliptic curve it has the form \(\widetilde U(x)+Z\widetilde V(x)\) with polynomials \(\widetilde U,\widetilde V\).

Pull back this second norm-one unit along \(Q\). The two resulting units on \(Y^2=D(t)\) have divisors supported on the same two infinity points. Their divisor orders belong to a rank-one subgroup of \(\mathbb Z\), so some nonzero powers coincide up to a constant. Their quadratic involution norms are one, making the constant \(\pm1\). Taking traces, or using \(T_m((z+z^{-1})/2)=(z^m+z^{-m})/2\), produces a nonconstant polynomial common composite of \(P,Q\). Sections 1, 5 and 6 exclude that.

In particular any even template with one Pellian odd-weight profile and even odd-weight count in the other group is impossible. For \(r=4\) this includes a group having singleton extreme weight plateaus (quadratic odd profile), or symmetric odd blocks of length two (a quartic of the form \((x^2-a)(x^2-b)\) after centring, Pellian by completing the square), whenever the other profile has even odd-weight count. The odd-degree other profile case is not claimed. These constraints remain distinct from fixed-shift squarefree infinitude.
