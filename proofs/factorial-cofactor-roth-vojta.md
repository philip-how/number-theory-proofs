# Denominator-unrestricted rational power approximation at factorial cofactors

AI-assisted proof note, 22 December 2026. Uses the Lean-checked [truncated Vojta theorem](https://math.mit.edu/~drew/vojta/) and [three-term abc over fixed fields](https://math.mit.edu/~drew/abc/#sharphigherabc). These applications are not themselves formalizations. They exclude a cofactor approximation profile, not arbitrary square owners of \(n!+c\).

## Theorem

Fix \(c\ne0\) integral and coprime \(s>d\ge1\). Write \(x=n!\), \(N=x+c>0\), let \(R\mid N\) be any powerful divisor (including \(1\)), and set \(A=N/R\), \(\beta=d/s\). For every fixed \(\epsilon>0\), all sufficiently large \(n\) have, for all positive integers \(q,u\),
\[
 \left|A^\beta-\frac qu\right|
 \gg_{c,s,d,\epsilon}
 \frac{A^{\beta-\epsilon}u^{-\epsilon}}{\operatorname{rad}(uq)}
 \gg_{c,s,d,\epsilon} A^{-\epsilon}u^{-2-\epsilon}.
\]
There is **no denominator cap** and no shift-displacement loss. In particular, for every fixed \(\Lambda,\epsilon>0\) the bound is \(\gg A^{-\epsilon}/u^2\) for every \(u\le A^\Lambda\), by applying the unrestricted estimate with smaller \(\epsilon\). This strengthens the transfer range in the [shifted-root comparison](factorial-cofactor-rational-power-approximation.md).

As usual, ordinary abc applied to \(x+c=N\) gives \(\log R=o(\log x)\) uniformly: the log radical of that primitive triple is at most \(O_c(n)+\log N-\tfrac12\log R\). Consequently \(F=\log x\sim\log A\) and \(\log\operatorname{rad}(R)=o(F)\).

## 1. A resolved graph and its height

Use rational coordinates \(t=x+c\) and \(y\) on \(\mathbb P^1\times\mathbb P^1\), with reduced divisor
\[
 D_0=\{t=c,\infty;\ y=0,\infty;\ y=t^d\}.
\]
The graph has class \((d,1)\), so \(K+D_0\) has the same class. We describe a fixed simple-normal-crossings resolution, taking as boundary \(D\) the reduced total transform of \(D_0\). All intersections other than the origin tangency and the infinity triple are already simple normal crossings: in particular the graph crosses \(t=c\) transversely away from the horizontal boundaries since \(c\ne0\).

At \((t,y)=(0,0)\) the reduced branches \(y=0\) and \(y=t^d\) meet. Take \(d\) successive blowups, using the active coordinates \(t,y/t^{j-1}\) for the \(j\)-th center. The first has two reduced branches and each subsequent center before separation has three, one being the latest exceptional curve. At infinity use \(a=1/t,b=1/y\), where the three branches are \(a=0,b=0,b=a^d\). Here all \(d\) successive centers have three branches, in coordinates \(a,b/a^{j-1}\). After the last blowup the proper graph meets the latest exceptional curve transversely away from the other branches. A blowup of \(r\) smooth reduced branches through the center changes log canonical divisor by \((2-r)E\) relative to pullback; keep earlier corrections as total transforms. These counts also apply when \(d=1\), with the unnecessary first origin blowup having correction zero.

For our rational points write \(y=Y/U>0\) in lowest terms with \(y\asymp x^d\), so \(h(y)=\log Y\) for large \(n\). Their archimedean infinity corrections sum to \(dF+O(1)\): at the \(j\)-th center \(a\asymp x^{-1}\) and \(b/a^{j-1}\asymp x^{-d+j-1}\), so the exceptional local height is \(F+O(1)\). There is no finite correction at infinity because \(t=x+c\) is integral. At the origin the archimedean correction is bounded. At a finite prime where \(v_p(t)=a_p>0\) and \(v_p(y)=b_p>0\), the finite correction is \(C_p\log p\), where
\[
 T_p=\min(d a_p,b_p),\qquad
 C_p=\max(0,T_p-a_p)\le T_p.
\]
Indeed the local height of the \(j\)-th exceptional total transform is the valuation of its center ideal, \(\min(a_p,\max(0,b_p-(j-1)a_p))\), and only \(j\ge2\) contribute with negative sign. Take \(C_p=T_p=0\) at all other primes. These local formulas can be read on the integral blowup charts in \(t,y\); they remain valid for the chosen exceptional heights even at primes dividing \(c\). Thus for the lifted point
\[
 h_{K+D}=h(y)-\sum_p C_p\log p+O(1).
\]
A big auxiliary height can be taken to be the pullback of the ample bidegree \((1,1)\) height, so it is \(O(F+h(y))\).

## 2. A count that uses the same correction

Suppose \(\Delta=Y-Ut^d\ne0\). Outside finitely many fixed bad primes, reduction into \(D\) requires that the original point meet some component of \(D_0\), so the truncated log count is at most the log radical of \(xYU\Delta\), before accounting for overlap. If \(T_p>0\), then \(p\mid Y\), \(p\nmid U\), and
\[
 v_p(\Delta)\ge\min(dv_p(t),v_p(Y))=T_p .
\]
Such a prime has already been counted in \(Y\); one may strip \(p^{T_p}\) from \(|\Delta|\) in the upper count. The finitely many bad primes can contribute a bounded additive amount to the truncated count. Therefore
\[
 N_D^{(1)}
 \le \log\operatorname{rad}(xYU)+\log|\Delta|-\sum_p T_p\log p+O(1).
\]
It follows, using \(C_p\le T_p\) and \(\log|\Delta|=h(y)-\log y+\log|y-t^d|\), that
\[
 h_{K+D}-N_D^{(1)}
 \ge \log\frac{y}{|y-t^d|}-\log\operatorname{rad}(xYU)-O(1).
\]

Apply this to \(y=R^d(q/u)^s\). It suffices to consider \(q/u\asymp A^\beta\); otherwise the theorem is immediate. Then \(y\asymp t^d\), \(h(y)=O(F+\log u)\), and
\(\operatorname{rad}(YU)\le\operatorname{rad}(Ruq)\). The power difference gives
\[
 |y-t^d|/y\ll_{s,d}|q/u-A^\beta|/A^\beta.
\]
If the first lower bound in the theorem fails with its constant fixed small, the difference \(h_{K+D}-N_D^{(1)}\) is at least \(\epsilon(\log A+\log u)-o(F)\), since \(\log\operatorname{rad}(xR)=o(F)\). The checked truncated Vojta inequality on the smooth proper resolution, with its normal-crossing boundary, applies to these rational points (degree one and zero normalized field discriminant). Taking its height coefficient sufficiently small in terms of \(\epsilon,s,d\), all the proposed violations outside finitely many \(n\) lie in one fixed proper closed subset. Projecting this subset to the original surface gives a finite union of curves and points.

## 3. Eliminating the exceptional curves

For clarity, the denominator-free factorial curve argument (also used in [the factor-ratio proof](factorial-algebraic-factor-spacing.md#1-signed-radical-rigidity-over-a-fixed-field-without-a-denominator-cap)) is as follows. A fixed curve with infinitely many rational points \((x,y)\) at \(x=n!\) may be normalized over a fixed number field, discarding finitely many singular or vertical points. Mark only the zeros and poles of \(x\). Outside fixed bad primes, reduction of any such point with \(x=n!\) avoids this boundary at primes above \(p>n\), since \(x\) is a finite unit there; no condition on the denominator of \(y\) is needed. The log truncated count is \(O(n)\). If the log canonical degree is positive, the checked fixed-curve Vojta inequality contradicts \(h(x)=F\) on arbitrarily large rows. Otherwise the curve has genus zero and exactly the unique zero and pole of \(x\), both rational over its fixed field, so \(x=\lambda_0 v^m\). A Bertrand prime \(\ell\in(n/2,n]\) unramified in the fixed field and avoiding \(\lambda_0\) gives \(v_\ell(x)=1\), forcing \(m=1\). Hence \(y=G(x)\) for one fixed rational function. Because the \(x,y\) values are rational at infinitely many \(x\), its coefficients may be taken rational (compare conjugate rational functions).

We show no fixed \(G\) with \(G(x)\asymp x^d\) can occur along an infinite sequence with
\[
G(x)=R^d(q/u)^s.
\]
At \(x=0\), a Bertrand prime avoiding fixed coefficients and \(c\) has valuation one on \(x\) and zero on \(R\) since \(R\mid x+c\). Evaluation then shows \(s\mid\operatorname{ord}_0G\). For a finite nonzero zero or pole \(\xi\) of \(G\), of order \(m\), work in a fixed field containing \(\xi\). Outside fixed primes and primes over \(\operatorname{rad}(R)\), any prime with \(v(x-\xi)>0\) has \(v(G(x))=m v(x-\xi)\). If \(s\nmid m\), those positive valuations would all be at least two. The denominators of \(x-\xi\) are bounded and its normalized log norm is \(F+O(1)\). Hence its normalized log radical would be at most \(\tfrac12F+o(F)\); the excluded primes over \(R\) cost only \(o(F)\). This contradicts fixed-field three-term abc on the tuple \(x,-\xi,\xi-x\), of height at least \(F-O(1)\) and otherwise supported on primes of \(x\) and fixed primes. Thus every finite order of \(G\) is divisible by \(s\). Its exponent at infinity would then be divisible by \(s\), whereas \(G(x)\asymp x^d\) gives exponent \(d\), with \(0<d<s\). The case \(\Delta=0\) is excluded by the same argument with \(G(x)=(x+c)^d\).

This eliminates every fixed exceptional branch. Finally \(\operatorname{rad}(uq)\le uq\ll u^2 A^\beta\) when the ratio is comparable, giving the ordinary \(2+\epsilon\) denominator exponent from the radical-sensitive estimate.


## Fixed algebraic rescaling, still with no denominator cap

Fix a positive real algebraic \(\lambda\), let \(E=\mathbb Q(\lambda^s)\) and \(D_E=[E:\mathbb Q]\). On replacing the target by \(A^\beta/\lambda\), the same construction gives
\[
 \left|\frac{A^\beta}{\lambda}-\frac qu\right|
 \gg_{c,s,d,\lambda,\epsilon}
 \frac{A^{\beta-\epsilon}u^{-\epsilon}}
      {\operatorname{rad}(uq)^{D_E}}
\]
for every positive \(q,u\). Only the chosen archimedean embedding contributes the small difference, accounting for the factor \(D_E\) in the radical exponent.

Indeed take \(y=\lambda^s R^d(q/u)^s\), and work on the same fixed surface over \(E\), with the \(E\)-rational point. Write \(y=\mu Y/U\) with \(Y=R^d q^s\), \(U=b u^s\) and a fixed integer \(b>0\) such that \(\mu=b\lambda^s\in\mathcal O_E\). If \(q/u\asymp A^\beta/\lambda\), then every conjugate of \(y\) is comparable in magnitude with \(t^d\); the normalized infinity correction is still \(dF+O(1)\). The finite calculations apply with normalized ideal norms and with primitive local coordinates (subtracting \(v_{\mathfrak p}(\mu Y,U)\) from both valuations). Put \(G_0=\log N(\mu Y,U)/D_E\) and \(\Delta=\mu Y-Ut^d\). The height \(h(y)\) is \(\log Y-G_0+O_\lambda(1)\). The graph contribution before the tangency strip is bounded by \(\log|\operatorname{Norm}\Delta|/D_E-G_0\), because its local equation is evaluated on primitive coordinates. The strip and the finite origin correction compare exactly as above. Fixed coefficient and bad primes cost \(O_\lambda(1)\) in the truncated count. Finally, at the chosen embedding \(|\Delta|\ll Y\,|A^\beta/\lambda-q/u|/A^\beta\), while at other embeddings it is \(O_\lambda(Y)\). Subtracting the truncated count from log canonical height now gives the same inequality with the logarithmic approximation gain divided by \(D_E\). The base-field discriminant is fixed and the auxiliary height remains \(O(F+\log u)\).

The same argument over this fixed field reduces a hypothetical infinite exceptional family to \(y=G(x)\). The finite-order proof still works: for the zero of \(x\), choose a Bertrand prime unramified in the fixed field and avoiding the fixed support of \(\lambda^s\); for any other zero or pole apply fixed-field abc after excluding also that fixed support. Thus \(s\) divides all the orders, again impossible at infinity since \(d<s\). Equality with the graph is handled in the same way.


## Real quadratic regulator consequence

Take \(s=2,d=1\). The theorem implies that for every fixed \(C>0\), all solutions in positive integers to
\[
 v^2-Au^2=\pm1
\]
have \(u>A^C\) for all sufficiently large \(n\). Otherwise
\[
 \left|\sqrt A-\frac vu\right|
 =\frac{1}{u^2(\sqrt A+v/u)}
 \ll \frac{A^{-1/2}}{u^2},
\]
contradicting the theorem with a smaller fixed exponent. Thus the regulator of the Pell order \(\mathbb Z[\sqrt A]\) grows faster than every fixed multiple of \(\log A\) (the theorem also excludes square \(A\) eventually).

Now take \(R\) to be the largest square divisor of \(n!+c\), so \(A\) is its squarefree kernel and \(K=\mathbb Q(\sqrt{n!+c})=\mathbb Q(\sqrt A)\). A fundamental unit \(\varepsilon_K>1\) of the full real quadratic integer ring has a power at most six in \(\mathbb Z[\sqrt A]\) of norm \(+1\). If the orders coincide it suffices to square. Otherwise \(A\equiv1\bmod4\) and the unit group modulo \(2\mathcal O_K\) has order either \(1\) or \(3\); cubing lands in \(1+2\mathcal O_K\subseteq\mathbb Z[\sqrt A]\), then square for the norm. If \(\log\varepsilon_K\le C\log A\), this power would have a Pell denominator \(u\le A^{6C}\), impossible by the preceding result. Thus
\[
\frac{\operatorname{Reg}\mathbb Q(\sqrt{n!+c})}{\log(n!)}\longrightarrow\infty .
\]
This is the field of the shifted factorial alone, not the field of the product of two consecutive integers built from the normalized factorial.

The same result holds for \(\mathbb Q(\sqrt{k(n!+c)})\) with any fixed positive squarefree \(k\). In fact the squarefree radicand is \(kA/g^2\), \(g=\gcd(k,A)\); its square root is \(\sqrt A/\lambda\) with \(\lambda=g/\sqrt k\) and \(\lambda^2\in\mathbb Q\). Use the fixed-rescaling theorem above with \(D_E=1\), for the finite set of possible \(g\).

More generally, factoring the power difference, the root gap excludes \(|v^s-A^d u^s|\le A^{(s-1)d/s-\delta}u^{s-2}\) for every fixed \(\delta>0,\ C>0\) and \(u\le A^C\), on all sufficiently large rows. Indeed the displayed smallness would first force \(v/u\) comparable to \(A^{d/s}\), then give an error \(O(A^{-\delta}/u^2)\).
