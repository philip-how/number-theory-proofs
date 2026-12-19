# Shifted-factorial cofactors escape fixed thin sets

*AI-assisted proof note, using the independently checked [truncated Vojta](https://math.mit.edu/~drew/vojta/) inequality and [classical integer abc](https://math.mit.edu/~drew/abc/). The fixed-number-field three-term abc inequality used below is the truncated Vojta statement on the projective line with boundary \(\{0,1,\infty\}\); the fixed-field discriminant is absorbed in the constant. This argument is not itself formalized.*

Fix \(0<\delta<1\), a number field \(K\), a smooth projective geometrically integral curve \(C/K\), and a morphism \(f:C\to\mathbb P^1_K\) of degree \(d\ge2\). Put
\[
         x=n!,\qquad N=x+c,\qquad R=N/B,\qquad B\mid N,\quad
         1\le B\le N^{1-\delta}.
\]
For all large \(n\), \(R\notin f(C(K))\) in either of these regimes:
* \(c\) is a nonzero fixed integer, or moves with \(0<|c|\le \exp(\kappa_0 n)\) for any fixed \(\kappa_0<\log 2\);
* \(B\) is powerful and \(0<|c|\le(n!)^\kappa\) for a sufficiently small \(\kappa>0\) depending only on the fixed data. A powerful \(B\) automatically meets the displayed cap, for example with \(\delta=1/2\), if \(\kappa\) is taken sufficiently small, by checked ordinary abc.

For a fixed nonzero shift, it follows that every eligible cofactor eventually avoids any prescribed Serre thin subset of \(\mathbb Q\). In particular this applies to the cofactor left by **every actual square owner**, regardless of owner size. This does not place an arbitrary cofactor into a fixed thin set, and therefore does not exclude generic isolated square owners.

The proof also gives a structural alternative for arbitrary \(B\le N^{1-\delta}\) and \(|c|\le(n!)^\kappa\), without powerfulness. For all large proposed solutions there is one of finitely many fixed polynomial factorizations over a fixed number field,
\[
      G(T)H(T)=1+\lambda T^m,\qquad \deg G\ge d,
\]
and a parameter \(s\) over that field such that \(x/c=\lambda s^m\), \(R=G(s)\), and \(B/c=H(s)\). In particular the geometric exception is not just an arbitrary moving rational function.

## 1. A fixed blown-up product, even with moving shift

Normalize the factorial coordinate by \(X=x/c\). On the fixed smooth projective surface \(S=\mathbb P^1_X\times C\), mark the three vertical curves \(X=0,\infty,-1\), and all horizontal curves over zeros and poles of \(f\), with reduced multiplicities. Work over a single fixed extension of \(K\) splitting these points. It makes no difference to \(K\)-rational candidate points to work over this larger fixed field. At a zero \(\alpha_i\) of \(f\) of multiplicity \(m_i\), use local coordinates
\[
                 a=X+1,\qquad b=t-\alpha_i
\]
(the second notation means any fixed local parameter at \(\alpha_i\)). Blow up the crossing, then successively the intersection of the strict transform of \(a=0\) with the newest exceptional divisor, for a total of \(m_i\) blowups. The final exceptional divisor \(E_i\) has a chart \(a=b^{m_i}z\). This construction involves \(f\) alone and does not move with \(c\).

During these blowups retain the reduced full boundary. The log canonical divisor pulls back at each transverse crossing: the canonical divisor gains one copy of the exceptional divisor, while pullback of the old reduced boundary gives two copies in addition to the strict transforms. On the resulting smooth surface \(S'\), omit only the last exceptional divisors \(E_i\), keeping all others; call the remaining normal crossings boundary \(D\). Thus
\[
  K_{S'}+D
     =\pi^*\!\left(H_X+\operatorname{pr}_C^*(K_C+Z_{\rm red}+D_\infty)\right)
        -\sum_i E_i ,
\]
where \(Z_{\rm red}\) and \(D_\infty\) are the reduced zero and pole divisors of \(f\), and \(H_X\) is the pullback of a point on the first projective line. Each omitted \(E_i\) has multiplicity one in the pullback of its horizontal zero divisor, since \(b\) has order one on its ray. Therefore \(\pi^* Z_{\rm red}-\sum_i E_i\) is effective. For an actual point \(W=(X,P)\), with \(f(P)=R>0\), and its lift, this gives the lower bound
\[
       h_{K_{S'}+D}(W)\ \ge\ h(X)+h_{K_C+D_\infty}(P)-O(1).                 \tag{1}
\]
Heights of the effective difference are bounded below off its support; the actual points lie off it since they are not horizontal zeros or blowup centers.

If \(C\) has positive genus or \(f\) has at least two poles, the second height in (1) is bounded below: its degree is positive, except in genus zero with two poles, where the divisor has degree zero and its height is bounded after a fixed splitting extension. In genus zero with one pole it is \(-h(f(P))/d+O(1)\), by comparing degrees with \(f^*\mathcal O(1)\). Hence in all cases
\[
       h_{K_{S'}+D}(W)\ \ge\ h(X)-\frac{\log R}{d}-O(1).                    \tag{2}
\]

## 2. Prime contacts and the fixed exceptional curves

Outside finitely many fixed bad places, reductions of zeros and poles of \(f\) and the crossing charts behave as above. At a prime not dividing \(n!Bc\), \(X=x/c\) is a unit and \(f(P)=R\) is integral, so the reductions cannot hit \(X=0,\infty\) or a pole of \(f\). The only remaining possible contact downstairs is simultaneously \(X=-1\) and a zero of \(f\), since
\[
                           X+1=(B/c)f(P)
\]
with \(B/c\) a unit there. If \(P\) reduces at \(\alpha_i\), put \(l=v(b)>0\). Then \(v(a)=m_i l\) exactly, and in the final chart \(z=a/b^{m_i}\) is a unit. The lift reduces to the open part of the omitted \(E_i\), away from its intersections with the strict transforms and earlier exceptional curves. It therefore does not meet \(D\). Thus the normalized truncated count is at most
\[
                          O(n)+\log\operatorname{rad}(Bc).
\]

An ample height on \(S'\) is \(O(h(X)+h(f(P))+1)\) at the actual points. Indeed take a fixed sufficiently large multiple of a product ample divisor, using \(f^*\mathcal O(1)\) on \(C\), then subtract positive multiples of the successive exceptional divisors to get an ample divisor on the iterated blowup. The subtracted effective heights are bounded below at the actual points. This bounds the ample error by \(O(\varepsilon\log x)\) in [checked truncated Vojta](https://math.mit.edu/~drew/vojta/). Combining (2) with \(h(X)\ge\log x-\log|c|\), \(\log B+\log R=\log N\), and \(\log R\ge\delta\log N\) gives a log-canonical height excess over the counting bound of at least
\[
                       (1-1/d)\log R-2\log|c|-O(n).
\]
Choose small \(\kappa\) relative to \(\delta\), and then a small fixed allowance \(\varepsilon\), so that this excess is a positive fixed proportion of \(\log x\). The relevant point field is fixed throughout. Hence all remaining points lie on finitely many fixed exceptional curves, or finitely many points. This use of a fixed surface and fixed exceptional set is why no uniformity assumption for curves with moving coefficients is needed.

## 3. The curve reduction gives a fixed binomial factorization

Map each exceptional curve down to \(S\) and normalize its projective image. Components with \(X\) or \(R=f(P)\) constant do not contribute for large \(n\), since \(X=x/c\) and \(R\ge N^\delta\) grow in absolute value. Singular points, intersections of geometric components and other fixed finite exceptions also contribute only finitely many factorial rows. Over fixed coefficient fields for the remaining components, mark the zeros and poles of \(X\) and the poles of \(R\). The truncated count on this curve is \(O(n+\log|c|)\): at good primes where \(X\) is a unit and \(R\) is integral, no marked point is met. Both functions extend as maps to the projective line on fixed models outside finitely many primes. If the log canonical degree is positive, fixed truncated Vojta gives \(h(X)=O(n+\log|c|)\), impossible after a further small reduction of \(\kappa\).

Thus the curve has genus zero with exactly two marks, the unique zero and pole of \(X\). They are rational over the fixed coefficient field, so take a parameter \(s\) with
\[
                 X=\lambda s^m,\qquad R=G(s)
\]
where \(G\) is initially Laurent. A negative power of \(s\) in \(G\) is impossible: at every good prime with \(v(x)>v(c)\), one has \(v(s)>0\), and a lowest negative term would make \(R\) nonintegral. Avoiding such primes would require \(\log|c|\ge\log x-O(n)\), contradicting the shift cap. Hence \(G\) is a polynomial. Since the map to \(C\) is nonconstant, \(\deg G=\deg(f)\deg(\Gamma\to C)\ge d\), where \(\Gamma\) is the normalized exceptional curve.

The ratio \(B/c=H(s)=(1+\lambda s^m)/G(s)\) is a fixed rational function on the component. It has no finite nonzero pole \(\alpha\): at good places with \(s-\alpha\) nonunit, such a pole would force \(c\) nonunit because \(B\) is integral. The normalized log radical of \((s,-\alpha,\alpha-s)\) would then be \(O(n+\log|c|)\), since the support of \(s\) is contained in that of \(x,c,\lambda\) and the field is fixed. Three-term abc gives \(h(s)=O(n+\log|c|)\), contrary to \(h(s)\ge(\log x-\log |c|)/m-O(1)\) after shrinking \(\kappa\). Nor can \(H\) have a pole of order \(j\ge1\) at zero. At a good prime with \(v(x)>v(c)\) integrality of \(B\) would give
\[
 v(c)\ge j\,v(s)=j(v(x)-v(c))/m.
\]
If \(v(x)\le v(c)\) the same lower bound \(v(c)\ge j\,v(x)/(m+j)\) is automatic. Summing over primes would force \(\log|c|\ge j\log x/(m+j)-O(n)\). Hence \(H\) is polynomial as claimed, and
\[
                           G(s)H(s)=1+\lambda s^m
\]
is an identity of fixed polynomials. In particular \(m\ge\deg G\ge d\), and both polynomials are squarefree with nonzero constant terms. All bounds on \(\kappa\) used here concern only the finitely many fixed curves.

## 4. Ruling out the surviving factorizations in the two regimes

In the first regime take valuations in \(x/c=\lambda s^m\) at good unramified rational primes in the fixed factorial bins \(v_p(x)=j\). They imply \(v_p(c)\equiv j\bmod m\) and hence \(\log|c|\ge(\log m-o(1))n\) by summing the prime weights in those bins. Explicitly the constant is \(\sum_{j\ge1}(j\bmod m)/(j(j+1))=\log m\). Since \(m\ge2\), this contradicts \(\kappa_0<\log2\).

In the powerful regime, if \(H\) is nonconstant, take one of its simple nonzero roots \(\alpha\) in a fixed extension. Checked abc for \((s,-\alpha,\alpha-s)\) gives a log radical contribution from \(s-\alpha\) of at least \((1-\eta)h(s)-O(n+\log|c|)\) for a fixed small \(\eta>0\); the primes of \(s\) lie over \(x,c,\lambda\). The total normalized positive valuation mass of \(s-\alpha\) is at most \(h(s)+O(1)\). Thus a positive fixed proportion of \(h(s)\) is at valuation-one primes when \(\kappa\) is small. Omit the primes of \(c\), ramification and fixed bad primes. At a remaining place the simple zero makes \(v_p(B)=v_p(cH(s))=1\), impossible for powerful \(B\). If \(H\) is constant, \(B/c\) is fixed. At an unramified rational prime \(q\in(n/2,n]\) outside fixed coefficients, integrality of \(R=G(s)\) forces \(v(s)\ge0\), since \(G\) is a nonconstant polynomial with unit leading term. Then
\[
                        1=v(n!)=v(B)+m\,v(s)
\]
is impossible: \(m\ge2\) and \(v(B)\) is zero or at least two. This proves both exclusions.

The \(\log2\) threshold in the first regime is sharp in scale for arbitrary divisors. Write \(n!=a b^2\) with \(a\) its squarefree kernel, take \(c=B=a\), and \(R=b^2+1\). This lies in the fixed degree-two image \(f(T)=T^2+1\), with \(\log a=(\log2+o(1))n\) and subfactorial \(B\).

## 5. Thin sets and specialization

A fixed Serre thin subset of \(\mathbb Q\) is contained in a finite set and finitely many images of dominant degree-\(\ge2\) maps from curves. Passing to smooth projective normalizations changes only finitely many relevant points. The fixed-shift result excludes every such image from the large eligible cofactors. In particular a fixed finite Galois cover specializes at every sufficiently large eligible cofactor with its full generic group: outside branch values, a proper specialization group would give a rational point on one of the finitely many maximal-subgroup coset covers. For a regular cover the same argument over any fixed finite base extension gives eventual linear disjointness from that extension. None of these statements applies to a cover chosen after seeing \(n\) or its owner.

## 6. Which covers can realize the moving-shift exception?

The factorization \(G= f\circ P\) on an exceptional \(\mathbb P^1_s\) forces \(C\) to have genus zero, \(f\) to have only one geometric pole, and the zeros of \(f\) to be simple: \(G\) is polynomial and has simple zeros, and the morphism \(P\) is surjective. Choose a coordinate on \(C\) with that pole at infinity, so \(f\) and \(P\) are polynomials. For any two roots \(a,b\) of \(f\), \(P(s)-a\) and \(P(s)-b\) have all their roots on the same circle centered at zero, since they divide \(1+\lambda s^m\). Scale the circle to the unit circle and make both polynomials monic. For a monic degree-\(h\) polynomial with unit-circle roots, its coefficients satisfy \(u_j=u_0\overline{u_{h-j}}\), by conjugating and reversing the polynomial. The two polynomials have the same nonconstant coefficients and different constants. Thus all their intermediate coefficients vanish. In the original coordinate this gives \(P(s)=A s^h+D\).

The roots of \(G\) are then invariant under multiplication by every \(h\)-th root of unity, so \(h\mid m\). For \(\ell=m/h\), the roots \(a\) of \(f\) all satisfy \((a-D)^\ell=-A^\ell/\lambda\). In particular, a cover that is not a polynomial factor of an affinely shifted binomial cannot realize the moving-shift exception. If \(\ell_0\) is the least possible exponent of such a binomial, then \(m\ge\ell_0\ge d\), and the same factorial-bin argument gives \(\log|c|\ge(\log\ell_0-o(1))n\). Also \(\log R=(d/\ell)(\log x-\log|c|)+O(1)\), so the cofactor cap requires \(\ell\le d/\delta\) for solutions with unbounded \(n\).

The shift scale is achieved for monic \(f\in\mathbb Z[T]\) dividing \(T^\ell+a\) with \(a\in\mathbb Z\setminus\{0\}\) and \(\ell=\ell_0\). Write \(n!=k s^\ell\) with \(k\) the \(\ell\)-th-power-free kernel, then take \(c=ak\), \(R=f(s)\), and \(B=k(s^\ell+a)/f(s)\). For large \(n\), these are eligible positive divisors and cofactors for any \(\delta<d/\ell\), and \(\log|c|=(\log\ell+o(1))n\). This construction does not have powerful \(B\).

## 7. Actual square owners force large root discriminant in cover fields

Fix a nonzero integer \(c\), the cover \(f\), and a degree bound \(D\). There are constants \(\eta>0\) and \(M\) such that, for all large \(n\), if \(B\mid n!+c\) is powerful and \(B>M\), then
\[
      f(P)=R=(n!+c)/B,\quad [K(P):K]\le D
       \quad\Longrightarrow\quad
      \frac{\log|\operatorname{Disc}(K(P)/\mathbb Q)|}{[K(P):\mathbb Q]}
         \ \ge\ \eta\log(n!).
\]
Thus the result applies to every actual square owner \(B=p^2\): a fixed prime \(p\) can divide \(n!+c\) to order at least two eventually only if \(p^2\mid c\), so in this application take \(p^2\nmid c\), which includes all square owners for \(c=\pm1\). Square primes forced by a nonsquarefree shift are not claimed to grow.

**Proof.** Integer abc on the primitive additive triple obtained from \((n!,c,n!+c)\) gives \(\log B=o(\log n!)\), uniformly for powerful \(B\) dividing \(n!+c\). Indeed \(\operatorname{rad}(n!+c)\le (n!+c)/\sqrt B\), the primes of \(n!\) contribute \(O(n)\) to the log radical, and the gcd divides the fixed \(c\). Use \(\delta=1/2\) in the surface argument. For algebraic \(P\) of bounded degree the normalized counting bound is unchanged: the sum of the normalized weights of places above each rational \(p\) is at most \(\log p\). Bounded-degree truncated Vojta now adds the normalized log discriminant to the inequality. If this is at most \(\eta\log(n!)\) for sufficiently small \(\eta\), the same positive gap puts the lifted point on finitely many fixed exceptional curves. Passing to the compositum with a fixed splitting field for a component or its marked points raises the root discriminant by at most a fixed factor, by the discriminant bound for composita. The point's degree stays bounded.

On each normalized exceptional curve the truncated count with the same marks is \(O(n)\). If the log canonical degree is positive, bounded-degree truncated Vojta yields \(h(X)\ll n+\log\operatorname{rd}(K(P))\), where \(\operatorname{rd}\) denotes root discriminant. This is a contradiction for small enough \(\eta\); the implicit constant depends only on the fixed component and height choices. With exactly two marks, the Laurent-to-binomial argument is unchanged, except that three-term abc for \((s,-\alpha,\alpha-s)\) at a possible finite nonzero pole of \(H\) now incurs the normalized log discriminant. This follows directly from the same bounded-degree projective-line Vojta theorem; the radical still contributes only \(O(n)\) because \(c\) is fixed. A small enough \(\eta\) contradicts \(h(s)=\log(n!)/m+O(1)\). The arguments excluding poles at zero use local valuations and integrality and do not require unramified primes: divide each extended valuation by its ramification index. Consequently \(G(s)H(s)=1+\lambda s^m\) still holds. If \(r=\deg H>0\), then \(\log B=(r/m)\log(n!)+O(1)\), because every archimedean absolute value of \(s\) grows like \((n!)^{1/m}\) and the coefficients are fixed. This contradicts \(\log B=o(\log n!)\). If \(H\) is constant, \(B=cH\) belongs to a fixed finite list, excluded by \(B>M\). Shrink \(\eta\) over the finitely many curves and use a smaller positive value if needed to obtain the stated non-strict lower bound.

For a fixed **regular** finite Galois cover, apply the theorem to its finitely many proper subgroup quotient covers, with degree bound the group order. For large eligible \(n\), every nontrivial subextension of the full specialization field has root discriminant at least \((n!)^{\eta}\), with a common smaller \(\eta>0\). Hence the specialization over \(K\) is linearly disjoint even from a moving extension of smaller root discriminant: any nontrivial intersection would be such a subextension and root discriminants do not decrease in number-field towers. This is a statement about cofactors of actual owners, not proof against their existence.
