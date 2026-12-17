# Exact-index screens for short lifted carries in fixed +3

*AI-assisted proof note, December 2026.* Unconditional near \(X\log X/\log\log X\) cutoff for bounded nonzero carries, almost \(X^{4/3}\) under Dedekind GRH, and a separate moderate-rank zero-carry screen. The generic high-order zero carry is not excluded.

## Carry to a narrow interval of exact Kummer indices

For an ordinary supporting prime \(p\ge5\), write \(d=\operatorname{ord}_p(2)\), \(0\le a<d\) the tame logarithm of \(-3\), and \(0\le j<p\) the lifted carry: the actual square-hit residue modulo \(pd\) is \(a+dj\). Consider actual prime exponents \(X\le r\le2X\) and \(P\le p<2P\) with \(P\ge2X\). Since \(pd>2X\), an actual hit is exactly \(r=a+dj\). If \(1\le j\le J\), then
\[
X/(J+1)<d\le2X,\qquad P/(3X)\le I=(p-1)/d\le 2P(J+1)/X.
\]
The same inequalities hold for integer exponents. Each ordinary \(p\) charges at most one of these rows by the true square period. The support condition implies that \(p\) splits completely in
\[
L_I=\mathbb Q(\mu_I,2^{1/I},(-3)^{1/I}),
\]
since \(I\mid p-1\) and both elements are \(I\)-th powers in \(\mathbb F_p^\times\). This uses the actual index, not a possibly much smaller divisor of it. The uniform Kummer degree lower bound is \([L_I:\mathbb Q]\ge I^2\varphi(I)/4\). Indeed, if \(2^u(-3)^v=\gamma^I\) with \(\gamma\in K\), then the positive root \(\alpha=(2^u3^v)^{1/I}\) lies in \(\mathbb Q(\mu_{2I})\) by multiplying \(\gamma\) by a suitable \(2I\)-th root of unity. The real field \(\mathbb Q(\alpha)\) is Galois over \(\mathbb Q\) because that cyclotomic extension is abelian. All conjugates are real \(I\)-th roots of the same rational, so there are at most two, and \(\alpha^2\in\mathbb Q\). Prime valuations give \(I\mid2u,2v\); the kernel in \((\mathbb Z/I\mathbb Z)^2\) has size at most four, and Kummer duality gives the claim.

## Unconditional complete splitting with \(I\) nearly logarithmic

Use Thorner–Zaman, *A unified and improved Chebotarev density theorem*, Algebra & Number Theory 13 (2019), Thm 1.4, pp.1041–1042, https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf . Take their conjugacy class \(C=\{1\}\), abelian subgroup \(H=\operatorname{Gal}(L_I/K)\) with \(K=\mathbb Q(\mu_I)\), and \(g_C=1\). Every character of \(H\) has order dividing \(I\). Their threshold is
\[
x\ge (D_K Q n_K^{n_K})^{c_2},
\]
where \(n_K=[K:\mathbb Q]\), \(D_K\) is the absolute discriminant and \(Q\) the maximal conductor norm of a character of \(H\) (as a Hecke character of \(K\)). If an exceptional zero exists its coefficient is \(\chi_1(1)=1\), hence the main factor \(\operatorname{Li}(x)-\operatorname{Li}(x^{\beta_1})\) is nonnegative and bounded above by \(\operatorname{Li}(x)\); the uniform relative error in that theorem is bounded. Thus fully split primes up to \(x\) are \(O(x/([L_I:\mathbb Q]\log x))\) in that threshold range.

Here \(\log(D_K Q n_K^{n_K})\ll\varphi(I)\log(2I)\). For the conductor detail, take a place \(\mathfrak l\) above rational \(\ell\) and normalize \(v_\mathfrak l(\mathfrak l)=1\), \(e=e(\mathfrak l/\ell)\). Local Artin reciprocity implies the local character kills \(I\)-th powers. For \(n_0=\lfloor e/(\ell-1)\rfloor+1\), the local logarithm identifies \(1+\mathfrak l^{n_0}\) with \(\mathfrak l^{n_0}\); multiplication by \(I\) maps onto \(\mathfrak l^{n_0+v_\mathfrak l(I)}\). Therefore the conductor exponent at \(\ell\mid I\) is at most \(v_\mathfrak l(I)+n_0\). At \(\ell\nmid I\) all principal units are \(I\)-th powers by tame Hensel lifting, so exponent ≤1, and outside \(6I\) the Kummer extension is unramified (polynomial discriminants). Summing the residue-degree-weighted local estimates against \(\log \ell\) gives \(\log Q\ll n_K\log(2I)\): \(\sum_{\mathfrak l\mid\ell}e f=n_K\), and \(\sum_{\ell\mid I}\log\ell\le\log I\). The other two factors have the same bound by the cyclotomic discriminant formula and \(n_K=\varphi(I)\). Notably the base field in Thm 1.4 is \(K\), not \(L_I\): using the full Kummer discriminant would weaken the range. The conductor bound also gives \(\log \operatorname{rd}(L_I)\ll\log (2I)\) by the conductor-discriminant formula for \(L_I/K\).

It follows that for sufficiently small absolute \(c>0\), uniformly \(I\le c\log P/\log\log P\), the count in a dyadic \(p\)-band is \(O(P/(I^2\varphi(I)\log P))\). To sum this use \(\sum_{n\ge Z}1/(n^2\varphi(n))\ll Z^{-2}\) for \(Z\ge1\), by the bounded average of \(n/\varphi(n)\) (expand \(n/\varphi(n)=\sum_{d\mid n}\mu^2(d)/\varphi(d)\)). Consequently the actual short-nonzero-carry square loss in a band is \(O(X^2/(P\log P))\) whenever the whole possible interval \(I\le2P(J+1)/X\) lies in that Chebotarev range.

## Cutoffs and limitations

For any \(F(X)\to\infty\), fixed or moving \(J\ge1\), and sufficiently small absolute \(c'>0\), on all but \(o(X/\log X)\) prime exponents \(r\in[X,2X]\), there is no actual ordinary squared prime with
\[
XF(X)<p\le c'\frac{X\log X}{(J+1)\log\log X},\qquad 1\le j\le J.
\]
As usual this is vacuous if the endpoints are reversed. Use the dyadic bound above and sum geometrically starting at \(XF(X)\), giving \(O(X/(F(X)\log X))\). For integer rows, the lower endpoint can simply be \(2X\) since \(O(X/\log X)=o(X)\). The support includes both equal-order and order-drop candidates; in particular the claimed result applies to the equal-order ordinary branch.

Under Dedekind GRH for these fields, [Serre's split-prime effective Chebotarev](https://www.college-de-france.fr/media/jean-pierre-serre/UPL7902704499476033975_UPL61373_Serre_Chebotarev.pdf#page=12) gives the main upper bound plus \(O(\sqrt P\log P)\) per field (root discriminant as above). Summing exact possible indices gives
\[
O\bigl(X^2/(P\log P)+(J+1)P^{3/2}\log P/X\bigr)
\]
per band. Hence for \(J\le X^\sigma\), \(0\le\sigma<1/2\), one gets relative-density-one avoidance through \(Y=X^{(4-2\sigma)/3-\epsilon}\) when that lies above \(XF(X)\). More precisely it is enough that \((J+1)Y^{3/2}(\log X)^2=o(X^2)\) in the polynomial range. Both terms summable geometrically from the appropriate endpoint. Bounded \(J\) reaches almost \(X^{4/3}\), without needing to bound excess index tail beyond the physical range forced by \(j\le J\).

The short-nonzero-carry argument alone does not apply when \(j=0\): then \(r=a<d\) and the crucial lower bound \(I\gg P/X\) can fail, e.g. at \(I=1\). No coverage if \(j\) is large enough to make \(I\) exceed the permitted upper range. These are actual short-carry exclusions, not generic squarefree infinitude. They use no unproved Fourier estimates.

## A zero-carry branch with moderate high total rank

The arithmetic count bounds supporting primes directly and therefore also some true zero carries. Instead of the carry restriction, suppose \(X/V\le d\le UX\) for parameters \(U,V\ge1\). The actual index satisfies \(I\asymp\) a value in \([P/(UX),VP/X]\). Hence on all except \(o(X/\log X)\) prime rows there is no ordinary square witness in this rank band for
\[
XU^2F(X)<p\le cX\log X/(V\log\log X),\qquad F(X)\to\infty,
\]
where \(c\) is a sufficiently small absolute constant. The large endpoint guarantees the same Thorner–Zaman applicability, and the dyadic main term is now \(O(X^2U^2/(P\log P))\). This includes \(j=0\) when its rank meets the displayed bounds. For example fixed \(0<a<1/2\), \(V\) fixed and \(U=(\log X)^a\) cover zero carries with \(d\le X(\log X)^a\) in the nonempty high-prime window from \(X(\log X)^{2a}F(X)\) to \(c'X\log X/\log\log X\) when \(F\) grows slowly enough. Generic \(d\asymp p\) is still not covered. Conditional GRH arithmetic replaces the upper endpoint restriction by \((V+1)Y^{3/2}(\log X)^2=o(X^2)\) with the same lower endpoint, in polynomial ranges.

When \(V\) is fixed, the same moderate-rank screen includes common Wieferich primes as well. An actual hit is still in one residue class modulo \(d\); with \(d\ge X/V\), each candidate prime can hit at most \(1+V\) rows of \([X,2X]\), a bounded factor in the count. More generally if \(V\) grows, one may replace the unconditional lower endpoint by \(XU^2(1+V)F(X)\). Under the conditional estimate one also multiplies the error by \(1+V\), so \((V+1)^2Y^{3/2}(\log X)^2=o(X^2)\) suffices for that version. These extensions remain rank-band restrictions, not conditions on all common Wieferich primes.


## Indices with a moderately large divisor

A further unconditional range is available even when the exact index \(I\) is too large to use \(L_I\) directly. Suppose \(I\) has a divisor \(u\). Count complete splitting in
\[
 L=\mathbb Q(\mu_I,2^{1/u},(-3)^{1/u})
 \quad\text{over the abelian base step }K=\mathbb Q(\mu_u).
\]
More precisely, \(L/\mathbb Q\) is Galois and \(L/K\) is abelian: it is the compositum of the Kummer extension and the cyclotomic extension over \(K\). The Kummer argument above, now over \(\mathbb Q(\mu_I)\), gives \([L:\mathbb Q]\ge u^2\varphi(I)/4\).

For Thorner–Zaman the logarithm of the threshold is \(O(\varphi(u)\log(2I))\). The Kummer characters have the previous conductor estimate with \(u\) in place of \(I\). A character of \(\operatorname{Gal}(\mathbb Q(\mu_I)/K)\) extends to a character of the abelian group over \(\mathbb Q\), of conductor dividing \(I\), and pulls back by the local norm. At a place above \(\ell\) of ramification index \(e\), the norm maps \(1+\mathfrak l^{e v_\ell(I)}\) into \(1+\ell^{v_\ell(I)}\mathbb Z_\ell\) when \(\ell\mid I\); this follows by taking the product of conjugates of \(1+\ell^{v_\ell(I)}z\). Hence the logarithm of its conductor norm is at most \([K:\mathbb Q]\log I\). Finally every character of the abelian compositum extends to the product of the two groups and restricts as a product; the conductor exponent is at most the maximum of the two exponents. The other threshold factors are again bounded by \(O(\varphi(u)\log(2I))\).

In particular, if \(I\) is polylogarithmic in \(P\), then \(u\le c\log P/\log\log P\), for a sufficiently small fixed \(c\) depending on the polylogarithmic exponent, permits the unconditional counting bound
\[
 O\!\left(\frac{P}{u^2\varphi(I)\log P}\right).
\]
Take exactly the possible index interval for \(1\le j\le J\) above. For an admissible divisor \(u\ge U_0\), write \(I=uv\). The bound \(\varphi(uv)\ge\varphi(u)\varphi(v)\) and the bounded average of \(v/\varphi(v)\) give a sum of reciprocals \(O(1+\log(J+1))\) over the possible \(v\), uniformly in \(u\). Summing over \(u\ge U_0\) thus bounds the entire short-carry branch with such a divisor by
\[
 O\!\left(\frac{P(1+\log(J+1))}{U_0^2\log P}\right).
\]
Consequently, for any fixed \(B,\gamma>0\) and \(0<\nu<2\), take \(J\le(\log X)^B\) and choose a fixed \(\varepsilon>0\) with \((2-\nu)(1/2+\varepsilon)<1\). On all but \(o(X/\log X)\) prime rows \(X\le r\le2X\), there is no such ordinary square witness in the range
\[
 X(\log X)^\gamma<p\le X(\log X)^{2-\nu}
\]
whose index has a divisor \(u\) between \((p/X)^{1/2+\varepsilon}\) and \(c\log p/\log\log p\). To sum over dyadic bands, use \(U_0=(P/X)^{1/2+\varepsilon}\); the losses decay geometrically in \(P/X\). This does not cover indices lacking a divisor in that interval, in particular a prime index exceeding the upper cutoff.
