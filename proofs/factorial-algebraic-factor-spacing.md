# Algebraic factor-ratio gaps for shifted-factorial cofactors

*AI-assisted proof note. It uses independently checked [SharpHigherABC](https://math.mit.edu/~drew/abc/) and, for the moving-direction statement, [truncated Vojta](https://math.mit.edu/~drew/vojta/). The results below are not themselves Lean formalizations.*

Fix a nonzero integer \(c\), a fixed \(0<\delta<1\), and put \(N=n!+c\). Let \(B\mid N\) be positive with \(B\le N^{1-\delta}\), and set \(R=N/B\). Fix an integral nonsingular binary quadratic form
\[
 Q(X,Y)=aX^2+bXY+dY^2,\qquad \Delta=4ad-b^2\ne0.
\]
If \(Q(X,Y)=R\) at integers \(X,Y\), write \(z=(X,Y)\). Then for every fixed \(\epsilon>0\), all sufficiently large \(n\) have the following restrictions:
* For each fixed real algebraic direction \(w=(s,t)\) with \(Q(w)\ne0\), one has \(|\det(w,z)|>R^{1/2-\epsilon}\).
* There is a \(\kappa>0\) depending only on \(Q,c,\delta,\epsilon\) such that \(|\det(w,z)|>R^{1/2-\epsilon}\) for **every** integer direction \(w\) with \(Q(w)\ne0\), \(\|w\|_\infty\le R^\kappa\).

In particular, for \(R=XY\) with \(X,Y>0\), the ratio \(X/Y\) cannot approach a fixed positive algebraic ratio with polynomially small relative error. The same conclusion is uniform for positive rational target ratios of sufficiently small power height, after decreasing \(\kappa\). For the form \(Q=X^2+Y^2\), the statement gives angular gaps near those same directions. Every powerful \(B\), including all actual square multipliers, lies under the cap for large \(n\) by the [checked abc size reduction](factorial-all-size-cofactor-classification-abc.md#1-a-radical-reduction-for-powerful-multipliers). These gaps do not imply that any fixed shifted factorial sequence has infinitely many squarefree terms.

## 1. Signed radical rigidity over a fixed field, without a denominator cap

For a number field \(E\) and finitely many prime ideals \(S\), define the log support of \(u,v\in E^\times\) outside \(S\) as
\[
 \mathcal R_{E,S}(u,v)=\frac1{[E:\mathbb Q]}
   \sum_{\substack{\mathfrak p\notin S\\ v_{\mathfrak p}(u)\ne0\ \text{or}\ v_{\mathfrak p}(v)\ne0}}
     \log N\mathfrak p .
\]
This is a union of supports, so cancellation in \(uv\) does not remove a prime. Over \(\mathbb Q\) write \(\mathcal R\) for \(S=\varnothing\).

Fix \(E,S\), nonzero \(c\in E\), and \(0<\nu<1\). Then for large \(n\) every pair \(u,v\in E^\times\) with \(u+v=n!+c\) and
\[
                   \mathcal R_{E,S}(u,v)\le(1-\nu)\log(n!)
\]
is the trivial pair \(\{n!,c\}\). **No denominator cap is needed.**

Apply four-term SharpHigherABC to \((n!,c,-u,-v)\) over the fixed base field, with extension field equal to base. The height is at least \(\log(n!)-O_c(1)\); the radical is at most the stipulated support plus \(O_{E,S,c}(n)\). Thus a fixed affine plane curve in \(x=n!,u\) contains the proposed violations, just as in the [integer radical theorem](factorial-two-term-radical-rigidity.md).

On the smooth projective normalization of each nonvertical component, now mark **only zeros and poles of \(x\)**, not poles of \(u\). This makes denominator sizes irrelevant: outside fixed primes and the primes above \(p\le n\), the map \(x\) extends over the model, and \(x=n!\) reduces to a nonzero finite value, so the lifted point avoids the entire marked boundary. The truncated count is thus \(O_E(n)\). If \(K_C+D\) has positive degree, choose a small positive multiple of \(x^*\mathcal O(1)\) dominated by it in degree. The checked fixed-curve truncated Vojta inequality then gives \(h(x)=O(n)\) off a finite exceptional set, a contradiction. Components not defined over \(E\) have \(E\)-points only in the finite intersections with conjugates; singular affine points and vertical components contribute finitely many factorial rows.

There must be at least one zero and one pole of \(x\). The remaining case is therefore genus zero with just these two geometric points, both rational over \(E\) by uniqueness. Parametrize by \(x=\lambda t^m\) over \(E\). A rational prime in \((n/2,n]\) unramified in this fixed field and outside the support of \(\lambda\) forces \(m=1\) by valuations. Thus \(u=Q(x)\) and \(v=x+c-Q(x)\), where the functions are rational over \(E\) and may have poles away from zero and infinity.

If either rational function has a finite nonzero zero **or pole** \(\alpha\), pass to a fixed field containing it and apply three-term SharpHigherABC to \((x,-\alpha,\alpha-x)\). Outside fixed bad primes, a prime of \(x-\alpha\) gives a nonzero valuation of the corresponding function, of the appropriate sign. Therefore the normalized log support of \(u,v\) is at least \((1-o(1))\log x\): the projective height of the triple is \(\ge\log x-O(1)\), the support of \(x\) has log weight \(O(n)\), and the support from \(\alpha\) is fixed. In this comparison prime ideals over one of the original field contribute total normalized weight at most that of the original prime ideal. This contradicts the assumed deficit. If neither function has a nonzero finite zero or pole, both are Laurent monomials. Their sum \(x+c\) forces the trivial pair. This completes the fixed-field theorem.
## 2. Binary quadratic identity

For \(w=(s,t)\), \(z=(X,Y)\) put
\[
 \mathcal L=2asX+b(sY+tX)+2dtY,\qquad J=sY-tX.
\]
The exact identity is \(4Q(w)R=\mathcal L^2+\Delta J^2\). If \(Q(w)\ne0\), put
\[
     u=\frac{B\mathcal L^2}{4Q(w)},\qquad
     v=\frac{B\Delta J^2}{4Q(w)},\qquad u+v=N .
\]

First take a fixed real algebraic \(w\) and \(E=\mathbb Q(s,t)\) with this real embedding. If \(|J|\le R^{1/2-\epsilon}\) at that embedding then \(|\mathcal L|=O_{Q,w}(\sqrt R)\) there, and the linear map \(z\mapsto(\mathcal L,J)\) is invertible, with determinant \(2Q(w)\). Thus \(|X|+|Y|=O_{Q,w}(\sqrt R)\). Every conjugate of \(\mathcal L,J\) is then \(O_{Q,w}(\sqrt R)\) and one conjugate of \(J\) has the stipulated saving. For \(J\ne0\), \(\mathcal L\ne0\) for large \(n\) by the identity, and the normalized log support of \(u,v\) outside their fixed denominator primes is at most
\[
 \log B+\frac1{[E:\mathbb Q]}\log|\operatorname{Norm}_{E/\mathbb Q}(\mathcal L J)|+O_{Q,w}(1)
 \ \le\ \log N-\frac{\epsilon}{[E:\mathbb Q]}\log R+O_{Q,w}(1).
\]
The possible negative valuations of the product inside the norm occur at a fixed set and are uniformly bounded because \(X,Y\) are integers. Also \(|v|=o(N)\) at the chosen embedding, so \(u\sim N\). Since \(\log R\ge\delta\log N\), fixed-field radical rigidity forces \(u=n!\), \(v=c\). The ratio would make \(\Delta n!/c=(\mathcal L/J)^2\) a square in \(E\). This is impossible by valuation one at an unramified rational prime in \((n/2,n]\) outside the support of \(\Delta c\). If \(J=0\), then \(4 Q(w)N=B\mathcal L^2\). The same norm/support estimate with just \(\mathcal L\) gives \(\log\operatorname{rad}(N)\le\log B+\tfrac12\log R+O_{Q,w}(1)\), inconsistent with ordinary abc on \(n!+c\).

Next let \(w\) be integral with \(\|w\|_\infty\le R^\kappa\) and \(Q(w)\ne0\). Under the hypothetical small \(J\), the identity gives \(|\mathcal L|\ll_Q R^{1/2+\kappa}\). If \(J\ne0\), then for large \(n\) also \(\mathcal L\ne0\) as \(|Q(w)|\ge1\); \(|v|=o(N)\) and \(u\sim N\). The support and denominator bounds are
\[
 \mathcal R(u,v)\le\log B+(1-\epsilon+3\kappa)\log R+O_Q(1),\qquad
 \log\operatorname{den}(u)\le 2\kappa\log R+O_Q(1).
\]
Take \(\kappa<\epsilon/6\), to secure a fixed radical gap of at least \(\epsilon\delta/3\) relative to \(\log(n!)\) for large \(n\). No further choice for the denominator is needed. The rational case of the theorem forces the same trivial split, ruled out by the square-ratio valuation. If \(J=0\), the identity gives \(\operatorname{rad}(N)\le B|\mathcal L|\ll B R^{1/2+\kappa}\), again contradictory for \(\kappa<1/2\).

For \(Q(X,Y)=XY\), take \(w=(\theta,1)\) for the fixed algebraic assertion, and \(w=(P,Q_0)\) for target ratio \(P/Q_0>0\) in lowest terms in the moving assertion. The determinant is respectively \(\theta Y-X\) or \(P Y-Q_0X\). In the moving case one decreases the coefficient-height exponent once more to absorb the factor \(Q_0\) in translating the determinant inequality to a bound on \(|X-(P/Q_0)Y|\).

There is also a size-free radical form of the rational ratio statement. For any positive integers \(a,b,X,Y,B\) with \(BXY=n!+c\) and \(J=bX-aY\ne0\),
\[
       \operatorname{rad}\!\bigl(Bab(bX+aY)J\bigr)\ge (n!)^{1-o(1)}.
\]
Indeed the rational split \(B(bX+aY)^2/(4ab)\), \(-BJ^2/(4ab)\) has support contained in that of the displayed product and \(2\). It cannot be trivial: if the signs permit a trivial split, \(n!/|c|\) would be the rational square \(((bX+aY)/J)^2\), impossible by a prime in \((n/2,n]\) avoiding \(c\). The fixed-field theorem gives the radical bound with no height cap on \(a,b\). Unlike the small-direction statement, this bounds the radical of the actual signed difference and its companion, not their magnitudes individually.

## 3. A moving algebraic aspect ratio of bounded degree

The aspect-ratio corollary for products can be strengthened to **moving real algebraic targets of any fixed degree bound**. Fix \(b_0\ge1\). There is a \(\beta>0\) depending on \(b_0,c,\delta,\epsilon\) such that for all large \(n\), if \(R=ab\) with \(a,b\in\mathbb Z_{>0}\), then
\[
 |a-\theta b|>R^{1/2-\epsilon}
 \quad\text{for every positive real algebraic }\theta\text{ with }
 [\mathbb Q(\theta):\mathbb Q]\le b_0,\quad h(\theta)\le\beta\log N.             \tag{3}
\]
Here \(h\) is the absolute logarithmic height. We prove this separately, since the fixed-field graph conclusion of Section 1 cannot simply be transferred to varying number fields: for example \(\sqrt{n!}\) has bounded degree and relatively small discriminant.

### A fixed curve and a fixed lift

Suppose there is a proposed violation of (3). If \(a=\theta b\), write the necessarily rational \(\theta=P/Q_0\) in lowest positive terms. Then \(a=P k,b=Q_0 k\), and
\(\operatorname{rad}(N)\le B P Q_0 k\le B\sqrt R\,\exp(2h(\theta))\).
This contradicts ordinary abc for \(\beta<\delta/8\). Thus set
\[
 W_\pm=a\pm\theta b,\qquad
 u=B W_+^2/(4\theta),\qquad v=-B W_-^2/(4\theta),\qquad z=W_+/W_- .
\]
They satisfy \(u+v=N\), \(z^2=-u/v\), and \(z\ne-1\). Put \(E=\mathbb Q(\theta)\). At the chosen real embedding \(W_+^2=W_-^2+4\theta R\), and all conjugates of \(\theta\) and their inverses are at most \(\exp(b_0 h(\theta))\) in magnitude. It follows that
\[
 a,b\ll \sqrt R\exp(O_{b_0}(h(\theta))),\qquad
 \frac{\log|\operatorname{Norm}_{E/\mathbb Q}(W_+W_-)|}{[E:\mathbb Q]}
       \le (1-\epsilon/b_0)\log R+O_{b_0}(1+h(\theta)).
\]
The one small factor is at the chosen embedding; the bounds at other embeddings follow from the displayed estimate for \(a,b\).

The normalized log denominator ideals of \(u,v\), and the cost of the primes of \(\theta\), are \(O_{b_0}(1+h(\theta))\). For example \(v_{\mathfrak p}(W_\pm)\ge\min(0,v_{\mathfrak p}(\theta))\), and \(a,b,B\) are integers; the denominator at a prime is bounded by \(v_{\mathfrak p}(4)+|v_{\mathfrak p}(\theta)|\), summed with normalized weights. Negative valuations of \(W_+W_-\) in the norm estimate cost the same order. Finally \(\log|D_E|\ll_{b_0}1+h(\theta)\), by scaling \(\theta\) by the leading coefficient of its primitive minimal polynomial to obtain an algebraic integer and bounding the power-basis discriminant. Hence the relative ramification term over \(\mathbb Q\) is also \(O_{b_0}(1+h(\theta))\).

Apply four-term SharpHigherABC to \((n!,c,-u,-v)\) over \(\mathbb Q\) with extension \(E\) of degree at most \(b_0\). Its height is at least \(\log(n!)-O_c(1)\), and the radical and ramification together have upper bound
\[
 \log B+(1-\epsilon/b_0)\log R+O_{b_0,c}(n+h(\theta)).
\]
Since \(\log R\ge\delta\log N\), choose a preliminary small \(\beta\) so that there is a fixed saving depending on \(\epsilon,\delta,b_0\). We obtain a fixed nonzero exceptional plane curve in \(x=n!,u\) as before. Over a fixed number field defining each geometric irreducible component, normalize it and also normalize the at-most-double cover given by \(z^2=-u/(x+c-u)\), retaining components with nonconstant \(x\). The points considered lift to this cover over the compositum with \(E\), away from finitely many exceptional fibers. Both the curves and the compositum's fixed part are independent of \(n,\theta\).

### The two-point boundary and a height descent

On the first curve let \(D_0\) be the reduced union of poles of \(x,u\) and zeros of \(x\); on its double cover use the reduced preimage \(D_1\). Outside fixed bad primes the finite morphism extends between models, and if the base point reduces off \(D_0\) its lift reduces off \(D_1\). As in Section 1, the truncated count is therefore \(O(n+h(\theta))\), since outside factorial primes and the denominator of \(u\) the coordinates \(x,x^{-1},u\) are integral. The log root discriminant of the point field is \(O(1+h(\theta))\), also after the fixed compositum (use the discriminant bound for composita). The extension degree over the field of the curve is bounded by \(b_0\). If its log canonical degree is positive, the checked bounded-degree truncated Vojta inequality on the cover gives a contradiction after shrinking \(\beta\), just as in Section 1. The exceptional closed set on a curve gives only finitely many \(x\)-values. The chosen \(D_1\) need not include any additional poles of \(z\).

The remaining cover has genus zero and precisely two geometric boundary points, necessarily the unique zero and pole of \(x\). They are rational over its fixed field of definition. Thus choose a coordinate \(t\) there with
\[
 x=\lambda t^m,\qquad \lambda\ne0,\qquad m\ge1 .
\]
Enlarge this fixed field to \(K\) containing the \(m\)-th roots of unity. The rational function
\[
 r(t)=\frac{z(t)-1}{z(t)+1}
\]
takes the actual value \(\theta b/a\) at the specialization \(t=t_0\). Since
\(z(t_0)^2=1+4\theta R/W_-^2\) grows without bound at the chosen embedding for \(b_0\beta<2\delta\epsilon\), while \(|t_0|\to\infty\) there, we have \(r(\infty)=1\).

Choose a rational prime \(q\in(n/2,n]\) unramified in the **fixed** field \(K\) and avoiding the support of \(\lambda\). The polynomial \(T^m-x/\lambda\) is Eisenstein at a prime of \(K\) over \(q\). In particular \(t_0\) has degree \(m\) over \(K\), and \(t_0\mapsto\zeta t_0\) is an automorphism of \(K(t_0)\) for a primitive \(m\)-th root of unity \(\zeta\). The equality \(r(t_0)=\theta b/a\) shows \(\theta\in K(t_0)\), and therefore
\[
 h\!\left(\frac{r(\zeta t_0)}{r(t_0)}\right)\le2h(\theta)\le2\beta\log N.
\]
If the fixed rational function \(r(\zeta t)/r(t)\) were nonconstant, its value would have height at least \(h(t_0)-O(1)=(\log x)/m-O(1)\), by the fixed rational map height formula. After taking \(\beta<1/(4m)\) this is impossible. The ratio is therefore constant, and its value at infinity is \(1\). Thus \(r(t)\) is invariant under \(t\mapsto\zeta t\), i.e. it descends to a rational function of \(x=\lambda t^m\). If \(m=1\) the descent is automatic.

Using the lift identity gives
\[
 u=(x+c)\frac{(1+r)^2}{4r},\qquad
 v=-(x+c)\frac{(1-r)^2}{4r}.
\]
There are no poles of \(u\) except possibly over \(x=0,\infty\). Hence any finite zero or pole of the descended \(r(x)\) away from zero must be at \(-c\), of order at most one. Since \(r(\infty)=1\), its only possibilities are \(r=((x+c)/x)^j\) with \(j\in\{-1,0,1\}\). The case \(j=0\) is the discarded exact equality \(a=\theta b\). In either of the other two cases \(v=-c^2/(4x)\), whose log denominator is \(\log x-O_c(1)\) even after normalized extension of the field. This contradicts the \(O_{b_0}(1+h(\theta))\) log denominator bound for the actual \(v\), after shrinking \(\beta\) once more. There are finitely many fixed lifted curves and integers \(m\), so all these choices can be made uniformly. This proves (3).

## 4. Moving algebraic directions for every nondegenerate quadratic form

The lift in Section 3 also extends the fixed-direction result of Section 2 to **moving algebraic directions for any fixed nondegenerate binary quadratic form**. If \(Q(X,Y)=R\) and \(\theta\) is real algebraic of degree at most \(b_0\), then for sufficiently small fixed \(\beta>0\) and all large \(n\),
\[
        |Y-\theta X|>R^{1/2-\epsilon}\qquad
        (h(\theta)\le\beta\log N,\quad Q(1,\theta)\ne0).
\]
This includes definite forms, whose factors are generally complex.

Over a fixed splitting field \(K_0\), write \(Q=C\ell_1\ell_2\) with independent linear forms. Put \(X'=\ell_1(X,Y),Y'=\ell_2(X,Y)\), and
\[
 \Theta=\frac{\ell_1(1,\theta)}{\ell_2(1,\theta)},\qquad
 W=X'-\Theta Y'.
\]
The chosen factors are nonzero at the direction and both of \(X',Y'\) are nonzero at the point. Their determinant identity gives \(W\) as a fixed nonzero multiple of \((Y-\theta X)/\ell_2(1,\theta)\). Also \(h(\Theta)\le h(\theta)+O_Q(1)\) and a nonzero \(\ell_2(1,\theta)\) has inverse absolute value \(\exp(O_{Q,b_0}(1+h(\theta)))\) at the chosen embedding. Thus the proposed small determinant gives the same fixed saving from \(R^{1/2}\) in \(W\) as before, up to an \(O(h(\theta))\) logarithmic cost. The case of exact equality \(Y=\theta X\) would give a rational slope \(P/Q_0\) and an integer vector \((X,Y)=(Q_0g,Pg)\); then \(\operatorname{rad}N\le B|Q(Q_0,P)|\,|g|\le B\sqrt R\,\exp(O_Q(1+h(\theta)))\), contradicted by ordinary abc for small \(\beta\).

At the selected archimedean embedding, \(|X'(\Theta Y')|=|\Theta/C|R\). The smallness of \(W\) compared with \(\sqrt{|\Theta/C|R}\) makes both \(|X'|\) and \(|\Theta Y'|\) comparable to that square root, also when the factors are complex, and yields \(\Theta Y'/X'\to1\). Invertibility of the fixed linear map controls the integer coordinates \(X,Y\), and hence every other conjugate, by \(R^{1/2}\exp(O(1+h(\theta)))\). Use the split
\[
 u=\frac{BC(X'+\Theta Y')^2}{4\Theta},\qquad
 v=-\frac{BC(X'-\Theta Y')^2}{4\Theta}.
\]
Its prime support, normalized denominator heights and field discriminant obey the bounds of Section 3, now over \(K_0(\theta)\): the target embedding gives the fixed norm saving, while all denominator primes from \(\ell_i,C\) are fixed. Thus we obtain the same fixed higher-abc curve and its double cover, with the actual square root \((X'+\Theta Y')/(X'-\Theta Y')\) in the point field.

All lifted curves have fixed coefficient fields, which may be enlarged to contain \(K_0\). In the remaining genus-zero case the Eisenstein automorphism over the fixed field leaves \(Y'/X'\in K_0\) fixed, so the quotient \(r(\zeta t_0)/r(t_0)\), for \(r=\Theta Y'/X'\), again has height at most \(2h(\Theta)\). The height descent and pole analysis of Section 3 apply unchanged: \(r(\infty)=1\), and the only alternatives to \(r=1\) would give a fixed pole at zero in \(v\) and log denominator at least \(\log(n!)-O(1)\), contrary to \(O_{Q,b_0}(1+h(\theta))\). This proves the extension.

## 5. A denominator-free rational near-power test for actual owners

For an actual divisor \(B\mid N=n!+c\) with \(B\le N^{1-\delta}\), let \(R=N/B\). Fix \(d_0\ge2\), and take any reduced positive rational \(a/b\), with \(1/2\le (a/b)/R^{1/d_0}\le2\). Put \(D=b^{d_0}R-a^{d_0}\). Then for every fixed \(\epsilon>0\), for all large \(n\),
\[
 D\ne0,\qquad \operatorname{rad}(B a b D)>(n!)^{1-\epsilon},
 \qquad
 \left|R^{1/d_0}-a/b\right|
 \gg_{c,d_0,\epsilon} \frac{B}{\operatorname{rad}(B)}
           \frac{N^{-\epsilon}}{b^{d_0+1}\operatorname{rad}(b)} .
\]
There is **no cap on \(b\)** in this test. If \(D=0\), integrality gives \(b^{d_0}\mid B\) since \((a,b)=1\). Hence \(N=(B/b^{d_0})a^{d_0}\) and \(\operatorname{rad}(N)\le B R^{1/d_0}\), contradicted by ordinary abc under the cap. Otherwise split \(N=B(a/b)^{d_0}+BD/b^{d_0}\) and apply denominator-free radical rigidity. The first term is comparable with \(N\), so a trivial split would have \(B(a/b)^{d_0}=n!\), impossible at a prime in \((n/2,n]\) avoiding \(c\), since that prime cannot divide \(B\). Both summands' support is among primes of \(B a b D\). The radical upper bound \(\operatorname{rad}(B)\,|a|\,\operatorname{rad}(b)\,|D|\), the bound \(|a|\le2 b R^{1/d_0}\), and the power-difference estimate \(|D|\ll_{d_0} b^{d_0}R^{1-1/d_0}|R^{1/d_0}-a/b|\) give the displayed inequality.

In particular at an actual square owner \(B=p^2\), the last bound is
\[
 \left|\sqrt{(n!+c)/p^2}-a/b\right|
       \gg_{c,\epsilon} \frac{p\,N^{-\epsilon}}{b^3\operatorname{rad}(b)}
\]
for \(d_0=2\). This restricts approximants to the square root of an actual cofactor but still does not exclude a generic isolated owner.
