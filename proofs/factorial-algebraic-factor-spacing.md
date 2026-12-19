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

## 1. Two variants of signed radical rigidity

For a number field \(E\) and finitely many prime ideals \(S\), define the log support of \(u,v\in E^\times\) outside \(S\) as
\[
 \mathcal R_{E,S}(u,v)=\frac1{[E:\mathbb Q]}
   \sum_{\substack{\mathfrak p\notin S\\ v_{\mathfrak p}(u)\ne0\ \text{or}\ v_{\mathfrak p}(v)\ne0}}
     \log N\mathfrak p .
\]
This is a union of supports, so cancellation in \(uv\) does not remove a prime. Over \(\mathbb Q\) write \(\mathcal R\) for \(S=\varnothing\).

Fix a number field \(E\), \(S\), nonzero \(c\in E\), and \(0<\nu<1\). Then for large \(n\) every nonzero \(S\)-integral pair \(u+v=n!+c\) with \(\mathcal R_{E,S}(u,v)\le(1-\nu)\log(n!)\) is the trivial pair \(\{n!,c\}\). In the rational case the same conclusion holds for \(u,v\in\mathbb Q^\times\) with
\[
      \mathcal R(u,v)\le(1-\nu)\log(n!),\qquad
      \log \operatorname{den}(u)\le \lambda_\nu\log(n!)                      \tag{1}
\]
for some \(\lambda_\nu>0\) depending also on the fixed rational shift. A fixed denominator of \(c\) only changes constants, and \(\operatorname{den}\) denotes the positive reduced denominator.

For both versions apply four-term SharpHigherABC to \((n!,c,-u,-v)\) over the fixed base field, with extension field equal to base. Its height is at least \(\log(n!)-O_c(1)\) from the first two coordinates. The logarithmic radical is at most the stipulated support bound plus \(O_{E,S,c}(n)\), counting the factorial's primes and finitely many fixed primes. The theorem thus forces a fixed affine plane curve in \(x=n!,u\), exactly as in the [integer radical theorem](factorial-two-term-radical-rigidity.md). The curve depends on the radical margin \(\nu\), not on \(\lambda_\nu\).

In the fixed-\(S\) case the graph reduction of that proof works over \(E\). For clarity, on the projective normalization let \(D\) be the union of poles of \(x,y\) and zeros of \(x\). Positive genus is excluded by Siegel. In genus zero, three points of \(D\) give the fractional linear parameter used in that proof; \(t\) and \(1-t\) are units outside fixed bad primes and those over \(p\le n\), so their three-term abc bound contradicts factorial height. With at most two points of \(D\), \(x=\alpha t^m\) with \(t\in E\), and a rational prime in \((n/2,n]\) unramified in \(E\), outside the fixed set and the support of \(\alpha\), forces \(m=1\). The other coordinate is then a Laurent polynomial in \(x\). If a negative term is present, at such large good primes its lowest exponent gives a negative valuation inconsistent with \(S\)-integrality. Thus \(u=P(n!)\), \(v=n!+c-P(n!)\) for a fixed polynomial over \(E\).

For (1), work component by component over \(\mathbb Q\), take the projective normalization \(C\), and let \(D\) be the same reduced boundary. At all good primes not dividing \(x\,\operatorname{den}(y)\), the point reduces off \(D\): the affine normalization with \(x\) inverted is finite over the model for \(\mathbb Q[x,x^{-1},y]\), and spreads out outside finitely many fixed primes. Consequently the truncated counting function is bounded by
\[
        N_D^{(1)}\le O(n)+\log\operatorname{den}(y).
\]
If \(\deg(K_C+D)>0\), choose a fixed \(\mu>0\) with \(K_C+D-\mu x^*\mathcal O(1)\) ample. Its height is bounded below, so \(h_{K_C+D}\ge\mu\log(n!)-O(1)\). The checked truncated Vojta inequality for rational points, with \(\mu/2\) as its allowance and ample height \(h_x\), gives a contradictory upper bound for sufficiently small \(\lambda_\nu\): the rational discriminant term is zero, and the proper closed exceptional set on a curve has finitely many points. There are only finitely many fixed components, so take the minimum of their allowed denominator exponents. Otherwise \(\deg(K_C+D)\le0\) implies genus zero and exactly two points of \(D\) (the zeros and poles of nonconstant \(x\) supply at least two). The same monomial argument gives \(m=1\). If \(y\) had a lowest negative exponent \(-j\), then for every prime of \(x=n!\) outside a fixed finite set one has \(v_p(y)=-jv_p(n!)\). This would give \(\log\operatorname{den}(y)\ge j\log(n!)-O(n)\), impossible after taking \(\lambda_\nu<1/2\). Hence the polynomial graph conclusion holds for (1) too.

Finally, if one graph polynomial has a nonzero root \(\alpha\), pass to a fixed field containing it and apply three-term SharpHigherABC to \((n!,-\alpha,\alpha-n!)\). As in the integer proof, primes dividing \(n!-\alpha\) outside a fixed set divide the polynomial value, and the normalized log weight of all prime ideals above a prime of the original field is at most its normalized log weight there. This gives support \((1-o(1))\log(n!)\), contradicting the respective budget. Both graph polynomials must therefore be monomials, and their sum \(x+c\) forces the trivial pair. This completes both variants.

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
First take \(\kappa<\epsilon/6\), to secure a fixed radical gap of at least \(\epsilon\delta/3\) relative to \(\log(n!)\) for large \(n\). Then shrink \(\kappa\) in terms of \(\lambda_\nu\) from (1) for that fixed gap. This is not circular: the fixed exceptional curves are chosen using just the first, fixed radical gap, before the denominator threshold is chosen. The rational variant forces the same trivial split, ruled out by the square-ratio valuation. If \(J=0\), the identity gives \(\operatorname{rad}(N)\le B|\mathcal L|\ll B R^{1/2+\kappa}\), again contradictory for \(\kappa<1/2\).

For \(Q(X,Y)=XY\), take \(w=(\theta,1)\) for the fixed algebraic assertion, and \(w=(P,Q_0)\) for target ratio \(P/Q_0>0\) in lowest terms in the moving assertion. The determinant is respectively \(\theta Y-X\) or \(P Y-Q_0X\). In the moving case one decreases the coefficient-height exponent once more to absorb the factor \(Q_0\) in translating the determinant inequality to a bound on \(|X-(P/Q_0)Y|\).
