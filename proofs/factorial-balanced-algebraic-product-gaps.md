# Balanced algebraic product windows by repeated effective Subspace descent

*AI-assisted proof note. These are exclusions for actual simultaneous factorizations in specified windows, not unrestricted squarefree infinitude. The method uses checked effective Subspace and, for the small-shift separation step, effective Ridout.*

## Theorems

Fix \(s\ge2\), integer weights \(e_1,\ldots,e_s\ge1\), \(d=\sum e_i\), and a degree cap \(D\). Take integers \(N\to\infty\) with \(\log\operatorname{rad}N=o(\log N)\). Write \(N=RU^d\), \(R\) \(d\)-free, \(\alpha=R^{1/d}\), \(x=N^{1/d}=\alpha U\). Let \(\lambda_i>0\) be moving algebraic scales in a fixed compact interval of \((0,\infty)\), of degrees at most \(D\) and heights \(o(\log N)\), with \(\prod_i\lambda_i^{e_i}=1\). For fixed \(0<\vartheta<1/(s+1)\) and \(\eta>0\), there is no equality
\[
 N+t=\prod_{i=1}^s p_i^{e_i},\qquad p_i\in\mathbb Z_{>0},\qquad
 |p_i-\lambda_i x|\le x^\vartheta
\tag{1}
\]
for every \(i\), if \(0<|t|\le x^{d-2-\eta}\) and \(N\) is sufficiently large.

Write \(\mu_i=\alpha\lambda_i\). The shift bound can be enlarged to \(|t|\le x^{d-1-\eta}\) with \(\eta>(s-1)\vartheta\) provided either (i) some \(\mu_i\) has a nonreal conjugate, or (ii) an automorphism of the normal closure sends every \(\mu_i\) to the same nontrivial root-of-unity multiple of itself. For \(N=n!\), condition (ii) holds for fixed algebraic scales, and for moving bounded-degree scales with \(h(\lambda_i)=o(n)\). Thus the enlarged theorem applies there, including ordinary two-factor factorizations (\(s=d=2\)) and multiple simultaneous square divisors (several \(e_i=2\)). No primality or coprimality of \(p_i\) is necessary.

## 1. Centre, field, and stationary form

Let \(\mathbf X=(p_1,\ldots,p_s,U)\), with actual centre \(U\mathbf m\) for \(\mathbf m=(\mu_1,\ldots,\mu_s,1)\). Put
\[
 S(\mathbf Y)=\sum_i(e_i/\lambda_i)Y_i-d\alpha Y_{s+1}.
\]
This is stationary on (1) because writing \(y_i=(p_i-\lambda_i x)/(\lambda_i x)\) gives \(\prod_i(1+y_i)^{e_i}=1+t/x^d\). Taking logarithms yields
\[
 |S(\mathbf X)|\ll x^{2\vartheta-1}+|t|/x^{d-1}.
\tag{2}
\]
All constants here depend only on the fixed data. Each deviation form \(Y_i-\mu_i Y_{s+1}\) is \(O(x^\vartheta)\) at \(\mathbf X\); their span is the annihilator of \(\mathbf m\), and \(S\) is in that span.

Use a normal number field \(F\) containing all conjugates of \(\alpha,\lambda_1,\ldots,\lambda_s\) and the \(d\)-th roots of unity. The degree is uniformly bounded. Its log discriminant is \(o(\log N)\): the number of generators is bounded and their heights are \(o(\log N)\), one can take an integer linear combination of them with bounded coefficients that is primitive (avoid the uniformly bounded number of proper equality hyperplanes between embeddings), clear its leading coefficient to obtain an integral primitive generator of height \(o(\log N)\), and apply the polynomial root-product discriminant bound in this bounded degree. We have \(\log U\sim\log x\), since \(\log R\ll_d\log\operatorname{rad}N\).

## 2. Descent on a rational subspace

Maintain a rational subspace \(V\subset\mathbb Q^{s+1}\) containing \(\mathbf X\) and containing \(\mathbf m\) after extension of scalars to \(F\). It is cut out by rational rows of height \(o(\log N)\); initially \(V=\mathbb Q^{s+1}\). Let \(r=\dim V\). Choose \(r\) original coordinates including \(U\) for which projection \(V\to\mathbb Q^r\) is an isomorphism (the last coordinate functional is nonzero since it is 1 at the centre), and let \(\mathbf Z\) be the projected vector of integers. The inverse reconstructs the missing \(p_i\) with rational coefficients of height \(o(\log N)\) by bounded-dimension row reduction. Let \(D_0=\exp(o(\log N))\) be a positive integer clearing all these coefficients, and \(g\) the positive gcd of the coordinates of \(\mathbf Z\). Then \(g\mid U\), and \(g\mid D_0p_i\) for each original coordinate by reconstruction. Hence \(g^d\mid D_0^d(N+t)\) and \(g^d\mid D_0^dN\), so \(g\le D_0|t|^{1/d}\). As \(\max|\mathbf Z|\asymp x\) up to a factor \(x^{o(1)}\), this gives \(\log H(\mathbf Z)=\log(x/g)+o(\log x)\gg\log x\) in both shift ranges. In particular the original and every projected vector are nonzero.

If \(r=1\), \(S\) already vanishes on \(V_F\). Otherwise, if \(S\) does not vanish on \(V_F\), its restriction is a nonzero member of the annihilator of \(\mathbf m\) in \(V_F^*\), which is spanned by the restricted deviation forms. Select \(r-2\) of those deviations so that together with \(S\) they are independent, and include the \(U\) form to get \(r\) independent forms. At every infinite embedding choose from the list of all their conjugates the form whose value at that embedding equals the prescribed real value; normality permits the inverse conjugation. At every place above primes dividing \(U\) choose ordinary projected coordinate forms. The number of forms and the field degree are bounded, form heights are \(o(\log N)\), and the finite place log-norm sum is \(O_D(\log\operatorname{rad}N)=o(\log N)\).

Use primitive projected coordinates \(\mathbf Z/g\) at finite places. Their local max norm is 1; coordinate factors other than \(U/g\) are integral. Thus the normalized finite product is at most \((g/U)^{[F:\mathbb Q]}\). Infinite normalized ratios are unchanged by scaling by \(1/g\), and their denominator is \(x^{1+o(1)}\). By (2) and the \(r-2\) deviation bounds, the archimedean product before raising to the total field degree is at most
\[
 x^{-\min\{r(1-\vartheta),\,r-1-(r-2)\vartheta+\eta\}+o(1)}
\]
for the enlarged shift range (the smaller range improves the second exponent by 1). In both ranges the finite gain of one more power gives a strict margin over \(r\), since \(r\le s+1\), \(\vartheta<1/(s+1)\), and in the enlarged case \(\eta>(s-1)\vartheta\). The extra factor \(g\ge1\) is harmless: if the product is at most \((g x^{-r-\delta})^{[F:\mathbb Q]}\), it is at most \(H_F(\mathbf Z)^{-r-\gamma}\) for some fixed smaller reciprocal integer \(\gamma>0\), using \(H(\mathbf Z)=x^{1+o(1)}/g\). The threshold in the [checked effective Subspace Theorem](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) is satisfied by the height lower bound and the discriminant, form, and prime-cost bounds.

The resulting relation over \(F\) has projective height \(o(\log N)\). Normalize one coordinate of its coefficient vector to 1 and take traces to \(\mathbb Q\), yielding a nonzero rational relation of height \(o(\log N)\) (the normalized coordinate has trace \([F:\mathbb Q]\)). In the original ambient space extend by zero coefficients on discarded coordinates. This relation is independent of the old ones because the retained coordinate projection is an isomorphism on \(V\). It annihilates \(\mathbf m\) exactly: evaluating it at \(\mathbf X/U\) gives zero and differs from its value at \(\mathbf m\) by \(x^{\vartheta-1+o(1)}\); the latter value has bounded algebraic degree and height \(o(\log N)\), so Liouville gives equality. Thus the descent continues with strictly reduced dimension.

## 3. If the stationary form vanishes

The descent necessarily reaches a space on which \(S\) vanishes. In the small-shift case this already forces \(\sum_i e_i y_i=0\) exactly. Some \(p_i-\lambda_i x\ne0\), since otherwise \(t=0\). Each nonzero such difference has magnitude \(>x^{-\nu}\) eventually for any fixed \(\nu>0\): when \(\mu_i\) is rational this is rational spacing and its small height; when irrational the contrary gives an approximation \(p_i/U\) to \(\mu_i\) of error at most \(U^{-1-\nu}\), with reduced denominator dividing \(U\), local factor at most its reciprocal, and log denominator \(\gg\log U\) by nonzero evaluation of its minimal polynomial and the mean value estimate. The minimal polynomial log norm plus the sum of logs of primes supporting \(U\) is \(o(\log U)\), so checked EffectiveRidout contradicts this approximation with a smaller reciprocal-integer exponent. Thus the exact weighted logarithm identity
\[
 \log(1+t/x^d)=-\tfrac12\sum_i e_i y_i^2+
          O\!\left((\max_i|y_i|)\sum_i e_i y_i^2\right)
\]
gives \(|t|\gg x^{d-2-2\nu}\), contradicting \(\nu<\eta/2\).

In the enlarged shift setting, replace \(S\) by the equivalent form \(\sum_i e_iY_i/\mu_i-dY_{s+1}\). If this vanishes on rational \(V\), all its conjugates vanish there and all conjugates of the centre lie there. Evaluating the \(\sigma\)-conjugate form at the complex conjugate of \(\sigma(\mathbf m)\) gives
\[
       \sum_i e_i\,\frac{\overline{\sigma(\mu_i)}}{\sigma(\mu_i)}=d.
\]
Every ratio has modulus 1, so equality forces them all to be 1. Hence every \(\mu_i\) is totally real, excluding case (i). If \(\sigma(\mu_i)=\zeta\mu_i\) uniformly with \(\zeta\ne1\), evaluate the same conjugate form at \(\mathbf m\), giving \(d(\zeta^{-1}-1)=0\), a contradiction in case (ii). For factorials, let \(K\) be the normal closure of the scale field and the \(d\)-th roots of unity, with log discriminant \(o(n)\) under the stated height assumption. Pick an unramified rational prime \(q\in(n/2,n]\), possible because that interval has total prime log mass \(\gg n\). Its valuation in \(R\) at each prime above \(q\) is 1. Thus \(T^d-R\) is locally Eisenstein over \(K\), has degree \(d\) over \(K\), and its splitting field over \(K\) has an automorphism sending \(\alpha\) to \(\zeta_d\alpha\) and fixing every scale. This supplies case (ii) for every \(d\ge2\), including the real nontrivial multiplier \(-1\) when \(d=2\).

## Quantitative shrinking radius loss

With logarithmic smoothness/height budget \(L_0=1+\log\operatorname{rad}N+\max_i h(\lambda_i)\), put \(\Lambda=\log N/L_0\to\infty\). Every projection, form-height and trace-descent cost above is \(O(L_0)\), as the degree, dimensions and number of steps remain bounded. The explicit checked threshold multiplier has logarithm \(O((j+1)^6(\log(j+2))^7)\) for approximation exponent \(\gamma=1/(j+1)\). Choose \(j=\lfloor c(\log\Lambda)^{1/6}/(\log\log\Lambda)^{7/6}\rfloor\) with fixed sufficiently small \(c>0\); its multiplier is then \(\le\Lambda^{1/2}\). One may choose \(\vartheta=1/(s+1)-2\gamma\) once positive, since the effective inequality margins exceed \(\gamma\) already at the largest rank and dominate \(O(L_0/\log x)\). In the enlarged shift case one may take exactly \(\eta=(s-1)/(s+1)\), since then \(\eta-(s-1)\vartheta=2(s-1)\gamma\). In the small-shift case retain any fixed \(\eta>0\) so the final Ridout separation uses a fixed \(\nu\). For factorials with log scale heights \(O(n)\) this yields radius exponent \(1/(s+1)-O((\log_3 n)^{7/6}/(\log_2 n)^{1/6})\). The factorial automorphism needed for the enlarged branch still requires \(o(n)\) heights (or sufficiently small degree-dependent constant times \(n\)).
