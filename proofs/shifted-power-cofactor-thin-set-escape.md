# Fixed shifted-power cofactors escape every fixed thin set at unbounded powerful divisors

22 December 2026. **Named input:** the independently kernel-checked [truncated Vojta inequality](https://math.mit.edu/~drew/vojta/), for fixed number fields and fixed varieties. The fixed-number-field three-term abc inequality used below is its specialization to the projective line with boundary \(0,1,\infty\), with the fixed discriminant absorbed in the constant. This deduction is not itself formalized.

## Result

Fix integers \(A>1\), \(c\ne0\), a number field \(K\), a smooth projective geometrically integral curve \(C/K\), and a morphism \(f:C\to\mathbb P^1_K\) of degree \(d\ge2\). Write \(N=A^n+c>0\) for large \(n\).

There are constants \(N_0,B_0\), depending on the fixed data only, such that if \(n>N_0\), \(B>B_0\) is a **powerful** positive integer dividing \(N\), then the actual cofactor
\[
 R=N/B
\]
does not lie in \(f(C(K))\). Here powerful means \(v_p(B)\ge2\) at every prime dividing \(B\). There is **no owner-height restriction**.

In particular, for every fixed Serre thin subset \(\mathcal T\) of \(\mathbb Q\), every actual unbounded prime-square owner of a fixed shifted power eventually has its cofactor outside \(\mathcal T\). More precisely, for each such set there exist fixed \(N_0,P_0\) so that \(p>P_0,\ n>N_0,\ p^2\mid 2^n+3\) implies \((2^n+3)/p^2\notin\mathcal T\). The statement applies equally to ordinary and common-Wieferich owners. It does **not** assert that unrestricted cofactors belong to any one fixed thin set, or establish fixed-shift squarefree infinitude.

For arbitrary positive divisors \(B\), the same geometric method also yields a structural alternative when \(R\ge N^\delta\) for any fixed \(\delta>0\): any infinite family of image hits must lie on one of finitely many fixed binomial polynomial factorizations, specified in Section 3. Powerful divisors are ruled out using that alternative, except bounded \(B\).

The proof adapts the fixed-surface construction of [the shifted-factorial thin-set argument](factorial-cofactor-thin-set-escape.md). Here the base \(A^n\) has fixed prime support, and bounded \(B\) is a genuine possible exception; the proof must not import the factorial valuation-bin argument.

## 1. Setup and fixed surface

Put \(X=A^n/c\), so the equation is
\[
 X+1=(B/c)f(P),\qquad P\in C(K),\quad f(P)=R.
\]
All relevant points are rational over one fixed number field, enlarged once if needed to split the zeros and poles of \(f\). Work on the smooth projective surface \(\mathbb P^1_X\times C\), with reduced boundary consisting of the three vertical curves \(X=0,-1,\infty\), and all horizontal curves over zeros and poles of \(f\). Write \(Z_{\rm red},D_\infty\) for the reduced zero and pole divisors on \(C\).

At a zero \(\alpha_i\) of multiplicity \(m_i\) take local coordinates \(a=X+1,\ b=t-\alpha_i\) (with \(b\) denoting a local parameter at that point). Blow up their intersection, and successively the crossings of the strict transform of \(a=0\) with the newest exceptional divisor, for a total of \(m_i\) blowups. The final exceptional divisor \(E_i\) has a chart \(a=b^{m_i}z\). Keep the full reduced boundary during these transverse blowups, then omit precisely the last \(E_i\) after each chain; call the resulting normal-crossings boundary \(D\) on the blown-up surface \(S'\).

At a transverse boundary crossing, the log canonical divisor pulls back unchanged when the exceptional component is included. Removing each final \(E_i\) consequently gives
\[
 K_{S'}+D=\pi^*(H_X+\operatorname{pr}_C^*(K_C+Z_{\rm red}+D_\infty))-\sum_i E_i.
\]
Here \(H_X\) is the pullback of a point on the first projective line. Each \(E_i\) has multiplicity one in the pullback of its horizontal zero divisor (the coordinate \(b\) has order one along it), so \(\pi^*Z_{\rm red}-\sum_i E_i\) is effective. The actual points lie off its support. By the elementary lower bound on the height of an effective divisor off its support,
\[
 h_{K_{S'}+D}(X,P)\ge h(X)+h_{K_C+D_\infty}(P)-O(1).
\]
The latter height is bounded below if \(C\) has positive genus or at least two poles (the degree-zero genus-zero case has bounded height). Otherwise \(C\) has genus zero and a single pole, so the height is \(-h(f(P))/d+O(1)\) by degree comparison. In all cases
\[
 h_{K_{S'}+D}(X,P)\ge n\log A-\frac{\log R}{d}-O(1).                 \tag{1}
\]

## 2. Truncated count for actual divisors

Outside fixed bad places and primes dividing \(AcB\), \(X\) is a unit, \(B/c\) is a unit and \(R\) is integral. A possible boundary contact downstairs can only be simultaneously \(X=-1\) and a zero \(\alpha_i\) of \(f\), by the equation \(X+1=(B/c)f(P)\). At such a place, put \(l=v(b)>0\). Then \(v(a)=m_i l\); in the final blowup chart \(z=a/b^{m_i}\) is a unit. Thus the reduction is on the open part of the omitted exceptional component \(E_i\), away from its intersections with the retained boundary. It does not contribute to the truncated count.

The normalized truncated count of \(D\) is therefore at most
\[
 \log\operatorname{rad}(B)+O(1).
\]
All constants and bad places here depend on the fixed data only. An ample height on \(S'\) at these points is \(O(n)\): take a sufficiently large fixed product ample multiple and subtract positive exceptional multiples appropriate to the iterated blowups; the exceptional heights being subtracted are bounded below off their support. The product height is \(O(h(X)+h(R)+1)=O(n)\).

If \(B\) is powerful, \(\log\operatorname{rad}(B)\le\frac12\log B\). Since \(\log R+\log B=n\log A+O(1)\), (1) gives excess over the truncated count at least
\[
 (1-1/d)\log R+\tfrac12\log B-O(1)
 \ge \tfrac12 n\log A-O(1).
\]
For general \(B\) with \(R\ge N^\delta\), the weaker excess \((1-1/d)\log R-O(1)\) still grows proportionally to \(n\).

We may therefore apply the fixed-surface truncated Vojta statement with sufficiently small fixed ample allowance to force all late points into a fixed proper closed subset. On a surface this means a finite union of curves and points. This application uses the fixed bounded field degree formulation, not any uniformity over varying surfaces or exceptional sets.

## 3. Reduction on exceptional curves

A fixed point or a curve on which \(X\) is constant contains no arbitrarily late points. A curve on which \(R=f(P)\) is constant is also impossible for arbitrarily late points in either stated regime. For general \(B\) this follows from \(R\ge N^\delta\). For powerful \(B\) it follows from the three-point specialization of the same checked Vojta theorem: since \(A,c\) are fixed, the integer three-term equation \(A^n+c=N\) has
\[
 \log\operatorname{rad}(N)\ge (1-o(1))\log N,
\]
where a bounded gcd may first be divided out. If \(R\) were fixed while \(B\) was powerful, one would have \(\operatorname{rad}(N)\le\operatorname{rad}(R)\sqrt B\ll_R\sqrt N\), a contradiction.

Map each remaining exceptional curve to the original product and normalize its projective image \(\Gamma\), enlarging the fixed coefficient field for components if necessary. The finitely many singular and intersection points are irrelevant to late rows; away from them the rational points lift over the fixed field. On \(\Gamma\), mark the zeros and poles of \(X\) and poles of \(R\), with reduced multiplicities. The truncated count for this divisor is \(O(1)\): at good primes outside the fixed support of \(Ac\), the actual \(X\) is a unit and \(R\) is an integer. The height of \(X\) grows linearly with \(n\). If the log canonical degree on this fixed curve were positive, the checked truncated Vojta inequality with small fixed allowance would bound the height of \(X\), impossible. Indeed the positive-degree log canonical divisor is ample, and its height dominates a fixed positive multiple of \(h(X)\) up to a constant.

Consequently the curve has genus zero with exactly two geometric marked points, the unique zero and pole of \(X\). After a fixed splitting extension choose a coordinate \(s\) taking values zero and infinity there. We have
\[
 X=\lambda s^m,\qquad R=G(s),\qquad B/c=H(s)=\frac{1+\lambda s^m}{G(s)}
 \tag{2}
\]
for fixed \(\lambda\ne0\), integer \(m\ge1\), and fixed functions \(G,H\), with \(G\) initially Laurent polynomial since the poles of \(R\) are among the two marks. The support of \(s\) is confined to a fixed set of primes because \(s^m=(A^n/c)/\lambda\).

No negative power of \(s\) can occur in \(G\). At any one fixed place over a prime dividing \(A\), the valuation of \(s\) tends to \(+\infty\); a nonzero lowest negative term, with fixed coefficient, would strictly dominate in valuation and make the integer \(R\) nonintegral there. The same argument excludes a pole of \(H\) at zero, since \(B/c\) has valuation bounded below there.

Nor can \(H\) have a finite nonzero pole \(\alpha\), in a fixed extension splitting such poles. Outside fixed bad places, the fixed rational function has a genuine pole at the reduction of \(\alpha\). If \(v(s-\alpha)>0\) there, \(H(s)\) has negative valuation, contrary to \(B/c\) being integral outside the support of the fixed \(c\). Thus \(s-\alpha\) can have positive valuation only in a fixed set. It also has denominators only in a fixed set, since \(s,\alpha\) do. Both \(s/\alpha\) and \((\alpha-s)/\alpha\) are consequently units outside a fixed finite set of places. Their sum is one, contradicting the classical two-term S-unit finiteness theorem since \(h(s)\to\infty\). Equivalently one can apply fixed-field abc from the checked three-point Vojta specialization to this equation.

It follows that \(G,H\) are polynomials, and (2) is the fixed identity
\[
                      G(T)H(T)=1+\lambda T^m.
\]
They have only simple nonzero roots, since the right side does. The map to \(C\) is nonconstant because \(R\) is nonconstant, so \(\deg G=\deg f\cdot\deg(\Gamma\to C)\ge d\). There are finitely many such fixed curves and factorizations. In the exponential case this additionally prescribes fixed exponential expressions for the values in (2): on each residue class \(n=mj+u,\ 0\le u<m\), \(s=\beta A^j\) for one of finitely many fixed roots \(\beta^m=A^u/(c\lambda)\).

## 4. Powerful divisors cannot grow on these curves

If \(H\) is constant then \(B=cH\) is fixed. There are only finitely many curves, so these components give some fixed bound \(B_0\). This exception is necessary: bounded square divisors can recur periodically and their cofactors can certainly lie in some fixed polynomial image.

If \(H\) is nonconstant, take any of its simple nonzero roots \(\alpha\) in a fixed splitting extension. Apply fixed-number-field three-term abc to \(s-\alpha\) by the three-point specialization of checked truncated Vojta. Since \(s,\alpha\) have fixed prime support, the normalized logarithmic sum of distinct primes at which \(v(s-\alpha)>0\) is at least \((1-\epsilon)h(s)-O(1)\). The normalized positive valuation mass, counted with multiplicity, is at most \(h(s-\alpha)\le h(s)+O(1)\). For a fixed \(\epsilon<1/2\), it follows that a positive proportion of \(h(s)\) comes from valuation-one primes. In particular there is a valuation-one place outside every fixed exceptional set for sufficiently large \(n\). Exclude primes over \(c\), ramified rational primes of the fixed field, and primes where the simple root or its complementary factor has bad reduction. At each remaining such place, simplicity gives
\[
                   v(B)=v(cH(s))=v(s-\alpha)=1.
\]
Since \(B\) is rational and the good rational prime is unramified, this is exactly its rational-prime valuation. It contradicts powerfulness. The finite collection of curves therefore has no late solutions with \(B\) beyond a fixed bound.

For the special case \(B=y^e\), fixed \(e\ge2\), an alternative last step uses just the curve version of the same checked Vojta inequality. If \(H\) is nonconstant, \(y^e=cH(s)\) defines a geometrically integral cyclic cover (a simple zero supplies Eisenstein at that zero). On its smooth projective normalization, the zero and pole divisor of \(s\) has at least \(e\) distinct points above zero, because \(H(0)\ne0\) and the cover is unramified there, and at least one above infinity. Its reduced boundary thus has at least three points, so the log canonical degree is positive. Actual \(s\) has fixed prime support; the truncated count for this divisor is bounded in the fixed field. Checked Vojta forces bounded height of \(s\), impossible. This alternative does not need a separate powerful-multiplier radical argument after (2).

## 5. Thin sets and covers

A fixed thin subset of a number field is contained in finitely many points and finitely many images of curves by degree-at-least-two morphisms, after smooth projective normalization and removal of fixed exceptions. The fixed-point contributions for a rational cofactor are excluded at late powerful-divisor rows as in Section 3. Applying the theorem to the finite maps proves the claimed fixed-thin-set escape. In particular a fixed regular finite Galois cover specializes at these actual cofactors with its full generic group: outside finitely many branch values, a proper specialization group would produce a rational point on one of finitely many maximal-subgroup coset covers of degree at least two. Applying the result over a fixed extension also gives eventual disjointness from that extension for a fixed regular cover, not uniformity over extensions or covers chosen after seeing the owner.

The argument concerns the integer cofactor of a genuine unbounded powerful divisor. It provides no mechanism to put an arbitrary cofactor in a fixed thin set. Accordingly it does not exclude the unrestricted singleton squares in \(2^n+3\) or prove squarefree infinitude.
