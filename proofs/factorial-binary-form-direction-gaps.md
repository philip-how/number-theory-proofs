# Direction gaps for binary-form cofactors of shifted factorials

*AI-assisted proof note, using [checked higher abc](https://math.mit.edu/~drew/abc/) and the [checked truncated Vojta inequality](https://math.mit.edu/~drew/vojta/) through the signed radical-rigidity theorem.* Fix an integral binary homogeneous form \(P\) of degree \(d\ge2\), a nonzero integer shift \(c\), and \(0<\delta<1\). For \(N=n!+c\), let \(B\mid N\) be positive with \(B\le N^{1-\delta}\), and put \(R=N/B\). Suppose \(P(X,Y)=R\) for integers \(X,Y\). For every fixed \(\epsilon>0\), large \(n\) exclude
\[
        |sY-tX|\le R^{1/d-\epsilon},\qquad P(s,t)\ne0,                       \tag{1}
\]
in each of these direction families:
1. Any fixed real algebraic pair \((s,t)\).
2. All integer pairs \((s,t)\) with \(\log\max(1,|s|,|t|)\le(\log d/d-\xi)n\), for fixed \(\xi>0\).
3. If a positive-density set of primes has no projective root of \(P\) modulo \(p\), all primitive integer pairs \((s,t)\) with \(\max(|s|,|t|)\le R^\kappa\) for some fixed \(\kappa>0\). The condition on primes holds, for example, for an irreducible homogeneous \(P\) of degree at least two over \(\mathbb Q\).

Powerful multipliers, including arbitrary actual square multipliers, automatically satisfy the cap by [checked abc](factorial-all-size-cofactor-classification-abc.md). The conclusion concerns representations of their cofactors, not existence of the square multipliers themselves.

## 1. Completing a power transverse to the direction

Swap \(X,Y\) and \(s,t\) if needed to suppose \(s\ne0\). Put \(J=sY-tX\), \(A=P(s,t)\) and \(b_0=(\partial_2P)(s,t)\). Then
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
For each prime \(p\le n\) not dividing \(c\), one has \(p\nmid B\). Valuations in (3), using the expression for \(K\), give \(v_p(A)\equiv v_p(n!)\pmod d\), even if \(p\mid s\). Thus the \(d\)-power-free part of \(n!\), apart from fixed primes of \(c\), must divide \(A=P(s,t)\). Its log grows as \((\log d+o(1))n\), as in the [cofactor classification](factorial-all-size-cofactor-classification-abc.md#3-the-sharp-coefficient-cost). But \(\log|A|\le d\log W+O_P(1)\), which contradicts family 2. These exponential-size directions lie below every fixed positive power of \(R\) and hence meet the small-\(\kappa\) requirements above.

For family 3, any good rootless prime \(p\in(n/2,n]\) instead gives an immediate contradiction to (3). It has \(v_p(n!)=1\) and \(p\nmid c\), so must divide \(P(s,t)\); but the primitive pair gives a nonzero projective point modulo \(p\). A positive-density Chebotarev class gives such primes in the half-interval for all large \(n\). For an irreducible homogeneous \(P\), the geometric points of \(P=0\) in \(\mathbb P^1\) have transitive Galois action over \(\mathbb Q\), so there is a derangement by the fixed-point average; its unramified test primes have no projective root. This proves family 3.

## 2. Fixed algebraic directions

For fixed real algebraic \(w\) work in its fixed number field \(E\), omitting a fixed finite set of denominator primes. In the chosen embedding the same leading-term estimate gives \(|X|+|J|=O_{P,w}(R^{1/d})\), since \(A,s\) are nonzero constants. Hence \(Y=(tX+J)/s\) is \(O_{P,w}(R^{1/d})\), as are all conjugates of \(J,L\). The conjugates of \(G(X,J)\) are \(O_{P,w}(R^{(d-2)/d})\). The single embedding where \(|J|\le R^{1/d-\epsilon}\) saves \(\epsilon/[E:\mathbb Q]\) in the normalized norm of \(LJG\). For \(v\ne0\), the signed split (2) therefore violates the radical budget except for the trivial pair by the [fixed-field signed theorem](factorial-algebraic-factor-spacing.md#1-two-variants-of-signed-radical-rigidity). As \(|v|=o(N)\) in the chosen embedding, this again gives (3). Now take an unramified rational prime \(p\in(n/2,n]\) outside the supports of \(K,c\) and the fixed denominators. The valuation at any prime above \(p\) in (3) is a multiple of \(d\) on the left and one on the right. When \(v=0\), the norm bound on \(L\) gives \(\log\operatorname{rad}(N)\le\log B+\frac1d\log R+O_{P,w}(1)\) by \(K N=B L^d\), which is again impossible by abc. This proves family 1.
