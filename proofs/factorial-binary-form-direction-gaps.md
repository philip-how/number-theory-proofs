# Direction gaps for binary-form cofactors of shifted factorials

*AI-assisted proof note, using [checked higher abc](https://math.mit.edu/~drew/abc/) and the [checked truncated Vojta inequality](https://math.mit.edu/~drew/vojta/) through the signed radical-rigidity theorem.* Fix an integral binary homogeneous form \(P\) of degree \(d\ge2\), a nonzero integer shift \(c\), and \(0<\delta<1\). For \(N=n!+c\), let \(B\mid N\) be positive with \(B\le N^{1-\delta}\), and put \(R=N/B\). Suppose \(P(X,Y)=R\) for integers \(X,Y\). For every fixed \(\epsilon>0\), large \(n\) exclude
\[
        |sY-tX|\le R^{1/d-\epsilon},\qquad P(s,t)\ne0,                       \tag{1}
\]
in each of these direction families:
1. Any fixed real algebraic pair \((s,t)\).
2. All integer pairs \((s,t)\) with \(\max(|s|,|t|)\le R^\kappa\) for some fixed \(\kappa>0\). No irreducibility or squarefreeness assumption on the form is needed. Section 3 also handles its rational root directions except when the complementary form has degree one.

Powerful multipliers, including arbitrary actual square multipliers, automatically satisfy the cap by [checked abc](factorial-all-size-cofactor-classification-abc.md). The conclusion concerns representations of their cofactors, not existence of the square multipliers themselves.

## 1. Completing a power transverse to the direction

Choose two fixed unimodular charts whose vertical vectors are distinct non-root directions of \(P\). In at least one chart \(s\ne0\), and in both charts \(P(0,1)\ne0\). The coordinate change preserves the absolute determinant and changes heights by only fixed factors. For integer directions we may take \((s,t)\) primitive by dividing out a gcd. Put \(J=sY-tX\), \(A=P(s,t)\) and \(b_0=(\partial_2P)(s,t)\). Then
\[
 P(sX,tX+J)=A X^d+b_0X^{d-1}J+\text{a multiple of }J^2.
\]
With \(K=d^d A^{d-1}s^d\) and \(L= d A X+b_0 J\), matching the first two coefficients gives the exact identity
\[
          KP(X,Y)=L^d+J^2G(X,J)
\]
for a homogeneous polynomial \(G\) of degree \(d-2\) whose coefficients are polynomial expressions in \(s,t\). Use the signed split
\[
          u=B L^d/K,\qquad v=B J^2G(X,J)/K,\qquad u+v=N.                    \tag{2}
\]

For integer \(w=(s,t)\) of size \(W=\max(1,|s|,|t|)\le R^\kappa\), the coefficients of \(P(sX,tX+J)\) have size \(O_P(W^d)\), while \(|A|\ge1\). If \(|X|\) exceeds a sufficiently large fixed multiple of \(W^d(1+|J|)\), the leading term dominates at the actual \(X,J\), so \(|X|\ll_P |s| R^{1/d}\) by \(P(sX,tX+J)=s^d R\). Otherwise use the same threshold as a bound on \(|X|\). In either case (1) gives \(|X|+|J|\ll_P R^{1/d+O_d(\kappa)}\). Here it is enough to consider \(0<\epsilon<1/d\), since larger \(\epsilon\) yields a smaller forbidden neighborhood. All of \(K,L,G(X,J)\) are bounded using that estimate and their fixed polynomial degrees in the data.

If \(v=0\), then \(K N=B L^d\), yielding \(\operatorname{rad}(N)\le B|L|\ll_P B R^{1/d+O_d(\kappa)}\), impossible by abc for sufficiently small \(\kappa\). Otherwise \(|v|\ll_P N R^{-2\epsilon+O_d(\kappa)}=o(N)\), using \(|K|\ge1\), so \(u\sim N\) and is nonzero. The log support and denominator bounds from (2) are
\[
 \mathcal R(u,v)\le\log B+(1-\epsilon+O_d(\kappa))\log R+O_P(1),
 \qquad
 \log\operatorname{den}(u)\le O_d(\kappa)\log R+O_P(1).
\]
Indeed the primes occur among those of \(B,K,L,J,G(X,J)\); the exponent of \(L J G(X,J)\) is at most \(1/d+(1/d-\epsilon)+(d-2)/d+O_d(\kappa)\). Choose \(\kappa\) first to obtain a fixed radical deficit, and then smaller to meet the denominator threshold in the [moving-denominator signed rigidity theorem](factorial-algebraic-factor-spacing.md#1-two-variants-of-signed-radical-rigidity). The only possible split has \(u=n!\), \(v=c\), so
\[
                   B L^d=K n!.                                           \tag{3}
\]
Take a prime \(q\in(n/2,n]\) outside a fixed finite set including primes dividing \(c,d,P(0,1)\) and the discriminants and pairwise resultants of the distinct dehomogenized factors of \(P\). Then \(q\nmid B\), and reduction of valuations in (3) modulo \(d\) gives \(v_q(A)\equiv1\bmod d\). In particular \(q\mid A=P(s,t)\). As \(w\) is primitive and \(P(0,1)\) is a unit at \(q\), this forces \(s\) to be a unit at \(q\). Also \(J\) is a unit: otherwise \(z\) is a scalar multiple of \(w\bmod q\), forcing \(q\mid P(z)=R\) contrary to \(q\nmid N\).

Write \(P\) as the product of its distinct primitive irreducible homogeneous factors to their multiplicities, times its content. Exactly one factor vanishes at \(w\bmod q\). Let its multiplicity in \(P\) be \(m\), and its valuation at \(w\) be \(k\ge1\). Its partial derivative in the second coordinate is a \(q\)-unit, by the good affine reduction on the chart \(s\ne0\bmod q\). Consequently \(v_q(A)=mk\) and \(v_q(b_0)=(m-1)k\): in differentiating the product, the term differentiating this unique factor has exactly that order and all other terms have order at least \(mk\). As \(J\) is a unit, \(v_q(L)=(m-1)k\). Equation (3) now gives
\[
             d(m-1)k=(d-1)mk+1,
\]
or \((m-d)k=1\), impossible since \(m\le d\). Thus the trivial split cannot occur, completing the uniform rational-direction proof without a Chebotarev or squarefreeness hypothesis.

## 2. Fixed algebraic directions

For fixed real algebraic \(w\) work in its fixed number field \(E\), omitting a fixed finite set of denominator primes. In the chosen embedding the same leading-term estimate gives \(|X|+|J|=O_{P,w}(R^{1/d})\), since \(A,s\) are nonzero constants. Hence \(Y=(tX+J)/s\) is \(O_{P,w}(R^{1/d})\), as are all conjugates of \(J,L\). The conjugates of \(G(X,J)\) are \(O_{P,w}(R^{(d-2)/d})\). The single embedding where \(|J|\le R^{1/d-\epsilon}\) saves \(\epsilon/[E:\mathbb Q]\) in the normalized norm of \(LJG\). For \(v\ne0\), the signed split (2) therefore violates the radical budget except for the trivial pair by the [fixed-field signed theorem](factorial-algebraic-factor-spacing.md#1-two-variants-of-signed-radical-rigidity). As \(|v|=o(N)\) in the chosen embedding, this again gives (3). Now take an unramified rational prime \(p\in(n/2,n]\) outside the supports of \(K,c\) and the fixed denominators. The valuation at any prime above \(p\) in (3) is a multiple of \(d\) on the left and one on the right. When \(v=0\), the norm bound on \(L\) gives \(\log\operatorname{rad}(N)\le\log B+\frac1d\log R+O_{P,w}(1)\) by \(K N=B L^d\), which is again impossible by abc. This proves family 1.

## 3. Fixed rational root directions

Let \(w\) be a rational projective root of \(P\) of multiplicity \(m\), and \(e=d-m\) the complementary degree. Choose a fixed primitive integer representative in a chart with \(s\ne0\). Then
\[
 s^d P(X,Y)=J^m P_0(X,J)
\]
with \(J=sY-tX\) and \(P_0\) homogeneous of degree \(e\) with nonzero fixed leading coefficient in \(X\). If \(e=0\), the value is a fixed constant times \(J^d\), so abc excludes all solutions under the cap: \(\operatorname{rad}(N)\ll B R^{1/d}\).

Suppose \(e\ge2\) and \(0<|J|\le R^{1/d-\epsilon}\) (zero \(J\) would give \(P(z)=0\)). Put \(U_0=R/|J|^m\). Then \(|X|\ll U_0^{1/e}\): use dominance of the leading term when \(|X|\) is larger than a fixed multiple of \(|J|\), and \(|J|\le U_0^{1/e}\) otherwise. Complete the \(e\)-th power in \(P_0\) as in Section 1, now with fixed normalization and a residual \(J^2 G_0(X,J)\), where \(G_0\) has degree \(e-2\). In the split of \(N\), the main term is a fixed rational multiple of \(B J^m L_0^e\), and the residual is a fixed rational multiple of \(B J^{m+2}G_0\). Its size relative to \(N\) is \(O((|J|^d/R)^{2/e})=o(1)\). The product's radical is bounded, up to a fixed factor, by
\[
 B\,|J|\,U_0^{(e-1)/e}
   = B R^{1-1/e}|J|^{1-m+m/e}.
\]
If \(m\ge2\) the last exponent of \(|J|\) is nonpositive. If \(m=1\), use \(|J|\le R^{1/d-\epsilon}\) to obtain a fixed power saving as \(e=d-1\). The split therefore falls under the signed radical theorem (or ordinary abc with the same saving if its residual is zero). Its trivial main term would be \(n!\), impossible by a prime in \((n/2,n]\) avoiding fixed coefficients and \(c\): that prime divides neither \(B\) nor \(J\), since \(J^m\mid s^dR\), and has valuation one in \(n!\). There are finitely many rational projective roots, so this part is uniform over the root directions with \(e\ne1\). The excluded complementary-linear case is necessary; for \(P(X,Y)=XY^{d-1}\), the direction \((1,0)\) has determinant \(Y=1\) at \(z=(R,1)\) for every positive integer \(R\).

## 4. An all-direction exclusion for repeated factors

If \(P=F_1^m P_1\) has a fixed irreducible homogeneous factor \(F_1\) of multiplicity \(m\ge2\) and \(\deg P_1\ge2\), then in fact there are **no** sufficiently large rows \(n!+c=B P(X,Y)\) under the same arbitrary-multiplier cap. Indeed \(\operatorname{rad}(N)\le N/|F_1(X,Y)|^{m-1}\), so checked abc gives \(|F_1(X,Y)|=N^{o(1)}\). Absorb \(|F_1(X,Y)|^m\) into \(B\), and its sign into the fixed choice of \(P_1\). The new multiplier is still at most \(N^{1-\delta/2}\), and \(|P_1(X,Y)|\ge N^{\delta/2}\). Factor \(F_1\) into fixed complex linear forms. At least one form has size \(N^{o(1)}\); it must define a real direction because a nonreal direction has magnitude bounded below by a constant times the norm of the real vector \((X,Y)\), which is a fixed positive power of \(N\). The direction is a fixed real algebraic root \(w\) of \(F_1\), but \(P_1(w)\ne0\). It gives \(|\det(w,(X,Y))|\le N^{o(1)}\), violating the fixed-algebraic direction gap for \(P_1\). If the complementary degree is zero, the same radical bound directly contradicts \(R\ge N^\delta\).

There is also no large row when the complementary degree is one but \(F_1\) is irreducible of degree \(k\ge3\). The linear cofactor now has size at least \(N^{\delta/2}\), hence so does \(\|(X,Y)\|\). The content of \((X,Y)\) is \(N^{o(1)}\), since its \(k\)-th power divides the nonzero \(F_1(X,Y)\). On the remaining primitive vector \(z'\), [Roth's bound for irreducible binary forms](https://doi.org/10.1112/S0025579300000644) gives \(|F_1(z')|\gg_{F_1,\epsilon'}\|z'\|^{k-2-\epsilon'}\) for any fixed \(0<\epsilon'<k-2\). This contradicts \(|F_1(z')|=N^{o(1)}\). For an irreducible quadratic \(F_1\) the complementary-linear case is also excluded, including when \(F_1\) is indefinite. Over its fixed quadratic splitting field \(E\), write \(F_1=\mu\,\ell\bar\ell\) with \(\ell,\bar\ell\) independent conjugate linear forms and fixed \(\mu\in\mathbb Q^\times\). The rational linear \(P_1\) has the form \(\alpha\ell+\bar\alpha\bar\ell\) with fixed \(\alpha\in E^\times\). Now split \(N=u+v\) as
\[
   u=B F_1(X,Y)^m\alpha\ell(X,Y),\qquad v=\bar u.
\]
Their normalized union of prime support outside fixed denominator primes is at most
\(\log B+(m+1)\log|F_1(X,Y)|+O_P(1)\), by the norm of the linear factor and the fixed coefficients. This is at most \((1-\delta+o(1))\log N\), so fixed-field radical rigidity forces the trivial pair. But \(u,v\) are conjugate; if either equals the rational \(n!\) then so does the other, impossible for fixed \(c\). Thus only the complementary-linear case of a rational linear repeated factor remains, and there the earlier example \(XY^{d-1}\) shows why a general exclusion is false.
