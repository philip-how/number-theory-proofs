# Moving algebraic aspect gaps for weighted factor pairs

*AI-assisted proof note. For the integer weighted statement the degree-two case is the [moving algebraic aspect theorem](factorial-algebraic-factor-spacing.md#3-a-moving-algebraic-aspect-ratio-of-bounded-degree); for degrees above two, the short ordinary-abc argument below already suffices. The lift is recorded to show the weighted form of the method, not as a stronger higher-degree result. Inputs include checked [higher abc](https://math.mit.edu/~drew/abc/) and [truncated Vojta](https://math.mit.edu/~drew/vojta/). This extends the [two-factor aspect theorem](factorial-algebraic-factor-spacing.md#3-a-moving-algebraic-aspect-ratio-of-bounded-degree).*

Fix \(c\in\mathbb Z\setminus\{0\}\), integers \(d\ge2\), \(1\le k<d\), a degree bound \(b_0\), and \(0<\delta<1\), \(\epsilon>0\). Let \(N=n!+c=B R\), where \(1\le B\le N^{1-\delta}\) is an integer and \(R=X^kY^{d-k}\) with \(X,Y\) positive integers. There is a \(\beta>0\), depending only on the fixed data, such that for all large \(n\),
\[
                  |X-\theta Y|>R^{1/d-\epsilon}
\]
for every positive real algebraic \(\theta\) of degree at most \(b_0\) with absolute log height \(h(\theta)\le\beta\log N\). All powerful multipliers meet the cap for large \(n\) by checked abc. This is a restriction on weighted factor representations, not arbitrary square divisors of shifted factorials.

## Short ordinary-abc proof when \(d>2\)

At least one exponent \(k,d-k\) is at least two. Its coordinate, say \(X\), then satisfies \(X^2\mid N\), so \(\operatorname{rad}(N)\le N/X\). Ordinary abc on \(n!+c\) gives \(X=N^{o(1)}\). But the proposed closeness, \(R\ge N^\delta\), and \(h(\theta)\le\beta\log N\) for small enough \(\beta\) give \(X,\theta Y\) comparable and \(X\asymp R^{1/d}\theta^{(d-k)/d}\), as proved below. This forces \(X\ge N^{\delta/(2d)}\) after shrinking \(\beta\), a contradiction. The case where \(d-k\ge2\) uses the same argument with \(Y\).

## 1. A tangent power and the exceptional curve

In a putative counterexample, if \(X=\theta Y\) then \(\theta=P/Q\) is rational in lowest terms and \(X=P g,Y=Q g\). Hence
\[
 \operatorname{rad}(N)\le B P Q\,g
                  \le B R^{1/d}\exp(2h(\theta)),
\]
contrary to the ordinary abc inequality on \(n!+c\) for sufficiently small \(\beta\). Assume \(W=X-\theta Y\ne0\).

All conjugates of \(\theta\) and \(1/\theta\) have magnitude at most \(\exp(b_0 h(\theta))\). At the selected real embedding, if \(X,\theta Y\) differ by a factor of two or more, the smallness of \(W\) forces both to be \(O(R^{1/d-\epsilon})\), which contradicts \(X^kY^{d-k}=R\) for small enough \(\beta\). Thus they are comparable, and
\[
 X\asymp R^{1/d}\theta^{(d-k)/d},\qquad Y\asymp R^{1/d}\theta^{-k/d},
 \qquad r=\theta Y/X\longrightarrow 1 .
\]
Put
\[
 L=(kX+(d-k)\theta Y)/d,\qquad
 u=B\,\theta^{-(d-k)}L^d,\qquad v=N-u .
\]
The expressions \(X^kY^{d-k}\) and \(\theta^{-(d-k)}L^d\) agree to first order on \(X=\theta Y\); their difference is \(W^2G(X,Y)\) for a homogeneous form \(G\) of degree \(d-2\) over \(\mathbb Q(\theta)\). This also follows by writing \(X=\theta Y+W\) and canceling the constant and linear terms in \(W\). The coefficient heights and the total log denominator of \(G\) are \(O_d(1+h(\theta))\). Thus \(v=B W^2G(X,Y)\). The weighted arithmetic–geometric mean inequality gives
\[
 \frac{u}{N}=\phi(r),\qquad
 \phi(r)=\left(\frac{k+(d-k)r}{d}\right)^d r^{-(d-k)}>1
\]
for positive \(r\ne1\), so \(v\ne0\).

Write \(E=\mathbb Q(\theta)\). Outside the coefficient primes, the support of \(uv\) is contained in that of \(B L W G(X,Y)\). At other embeddings the three factors \(L,W,G(X,Y)\) have magnitude at most \(R^{1/d},R^{1/d},R^{(d-2)/d}\), respectively, times \(\exp(O_{d,b_0}(1+h(\theta)))\); at the selected embedding \(W\) gains \(R^{-\epsilon}\). Taking the norm and accounting for fixed and coefficient denominators as in the [two-factor argument](factorial-algebraic-factor-spacing.md#3-a-moving-algebraic-aspect-ratio-of-bounded-degree), the normalized log radical of \((n!,c,-u,-v)\) is at most
\[
 \log B+(1-\epsilon/b_0)\log R+O_{c,d,b_0}(n+h(\theta)).
\]
The log denominator ideals of \(u,v\) are \(O_{d,b_0}(1+h(\theta))\) after normalization, as the coordinates \(X,Y,B\) are integers. Also \(\log|D_E|=O_{b_0}(1+h(\theta))\), bounding the relative ramification term over \(\mathbb Q\). The tuple height is at least \(\log(n!)-O_c(1)\). Since \(\log R\ge\delta\log N\), a fixed radical gap is obtained by making the preliminary \(\beta\) small. Four-term SharpHigherABC now forces a fixed exceptional plane curve in \(x=n!,u\).

## 2. The lift and the only possible poles

Normalize the fixed plane components over fixed coefficient fields, and on each take a further normalized lift by the finite rational map equation
\[
                            u/(x+c)=\phi(r).
\]
Retain the components with nonconstant \(x\). The points above lift over fixed composita with \(E\), discarding finitely many fixed bad fibers; both the possible curve components and the base fields are independent of \(\theta\). On the base component mark poles of \(x,u\) and zeros of \(x\), and on its lift mark the reduced preimage. The truncated count there is \(O(n+h(\theta))\), since at good places outside primes of \(n!\) and denominators of \(u\), the point reduces inside the open below and hence inside its inverse image. The point field has bounded degree and log root discriminant \(O(1+h(\theta))\). The checked bounded-degree Vojta inequality therefore excludes positive log canonical degree after shrinking \(\beta\), using the fixed lower bound on the height from the \(x\)-coordinate. This is exactly the finite-cover argument of the two-factor theorem, with \(\phi\) replacing the quadratic cover.

The remaining component is genus zero with exactly one zero and one pole of \(x\). Over a fixed coefficient field it has parameter \(t\) with \(x=\lambda t^m\). Enlarge the field by \(\mu_m\). At any specialization \(x=n!\), the equation \(T^m-x/\lambda\) is Eisenstein at a prime above a good rational \(q\in(n/2,n]\) unramified in that **fixed** field. Therefore \(t_0\mapsto\zeta t_0\) is an automorphism of the specialized parameter field over the coefficient field. Here \(\zeta\) is a primitive \(m\)-th root of unity. From \(r(t_0)=\theta Y/X\), the quotient \(r(\zeta t_0)/r(t_0)\) has height at most \(2h(\theta)\). A nonconstant quotient as a rational function of \(t\) would have height at least \(h(t_0)-O(1)=(\log x)/m-O(1)\), contradictory after taking \(\beta<1/(4m)\). As \(r(t_0)\to1\) in the chosen embedding with \(|t_0|\to\infty\), the constant quotient has value \(1\) at infinity. Hence \(r\) descends to a rational function of \(x\) with \(r(\infty)=1\). Components with bounded \(x\) or finitely many exceptional Vojta points contribute only finitely many rows.

On this remaining component, \(u=(x+c)\phi(r)\) has no finite pole except possibly at \(x=0\). The rational function \(\phi\) has poles only at \(r=0,\infty\), of orders \(d-k,k\), respectively. Thus away from zero any finite zero or pole of \(r(x)\) must be at \(-c\), where its order can be at most one and the relevant pole order of \(\phi\) must equal one. Along with \(r(\infty)=1\), this leaves \(r=((x+c)/x)^j\), \(j\in\{-1,0,1\}\), with at most the corresponding allowed signs. The case \(j=0\) is the discarded equality \(X=\theta Y\). In the other cases \(\phi(r)\) has a pole at \(x=0\), so
\[
 v=(x+c)(1-\phi(r))
\]
has a pole at zero as a fixed rational function of \(x\). At \(x=n!\), its log denominator is at least \(\log(n!)-O(n)\): for all primes of \(n!\) outside fixed coefficient primes the lowest negative term gives the exact valuation. This contradicts the normalized denominator bound \(O_{d,b_0}(1+h(\theta))\) for the actual \(v\) if \(\beta\) is small enough. The finitely many fixed components and fixed \(m\) allow all reductions of \(\beta\) simultaneously. This proves the bound.
