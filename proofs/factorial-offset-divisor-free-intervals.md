# Localized common-factor bounds for shifted factorials

*AI-assisted proof note. This excludes actual divisors of a shifted factorial in specified auxiliary menus and intervals. It does not bound unrestricted isolated square divisors.*

## Statements

Write \(\log_j\) for the \(j\)-fold iterated natural logarithm. Fix \(\epsilon>0\) and \(0<\eta<1\). There exists \(c_\epsilon>0\) such that the following holds along every sequence of positive integers \(m<n\) with \(x=n/m\to\infty\) and
\[
 x\le c_\epsilon\frac{\log n}{\log_2 n}\frac{\log_3 n}{\log_4 n}.
\tag{1}
\]
Let \(a\ge1\), \(s,t\ne0\) be integers (possibly varying) with \(\max(\log a,\log|s|,\log|t|)\le m^{1-\eta}\). Assume the shifted terms are nonzero. If \(G\) is the part of \(\gcd(|a m!+s|,|n!+t|)\) supported outside the primes dividing \(st\), then eventually
\[
 \log G<\epsilon\log(m!).
\tag{2}
\]
In particular the same bound, after shrinking \(c_\epsilon\) for an \(\epsilon/2\) application, holds for the radical of the full gcd. For fixed shifts and \(a=1\), the small-prime part stabilizes boundedly, so the full gcd satisfies (2), again allowing shrinkage of \(c_\epsilon\); the restriction \(x\to\infty\) can then be removed by the [uniform maximal-height gcd theorem](factorial-shifted-gcd-global.md) on any subsequence with bounded \(x\). The moving-\(a\) variant does require diverging \(x\), because exact proportionality can occur at bounded gaps.

Thus all primes \(p\ge(m!)^\epsilon\) dividing an auxiliary \(a m!+s\) as above are excluded as even ordinary divisors, hence also prime-square divisors, at the main \(n\)-row. This partly covers smaller auxiliaries, down to \(m\asymp_\epsilon n(\log_2 n)(\log_4 n)/((\log n)(\log_3 n))\), and includes prime factors rather than only an entire sparse-factoradic target. It is independent of abc but uses the independently checked EffectiveSubspace theorem. This application is not Lean-formalized and does not solve the remaining factorial case of Erdős #1102.

## 1. Remove the bulk factorial power

Put \(U=a m!\), \(k=\lfloor x+1/2\rfloor\), \(V=n!/U^k\), and \(\tau=-t(-s)^{-k}\). Both \(U,V\) are positive rationals. The symbol \(h(z)\) below denotes absolute logarithmic rational or projective height as applicable. We have \(h(U)\asymp m\log m\) and
\[
 h(V)\ll m\log m+n(1+\log x).
\tag{3}
\]
For \(p\le m\), the factorial part of \(v_p(V)\) has absolute value at most
\[
 \frac{|n-km|}{p-1}+O\big((k+1)(1+\log n/\log p)\big)
\]
by Legendre. Sum with weight \(\log p\), using \(m=n^{1-o(1)}\), \(|n-km|\le m/2\), Mertens, and \(\pi(m)=O(m/\log m)\). The extra factor \(a^{-k}\) costs at most \(k\log a=o(n)\). Over \(m<p\le n\), the positive factorial valuations cost \(O(n(1+\log x))\) by summing \(\log p/(p-1)\). This proves (3).

Set \(H=h(U)\) and \(\rho=1+h(V)/H\). Suppose \(\log G\ge\epsilon\log m!\); for large \(m\), this implies \(\log G\ge\epsilon H/2\). Choose positive integer degrees \(I=\lceil C\rho/\epsilon\rceil\) and \(J=\lceil C/\epsilon\rceil\) with \(C\) a sufficiently large absolute constant (e.g. 100 for \(0<\epsilon\le1\); larger \(\epsilon\) follows by taking a smaller one). Let \(R=(I+1)(J+1)-1\). Thus \(I H+J h(V)\le (\epsilon/20)RH\) by taking \(C\) large. In particular \(R=O_\epsilon(\rho)\), and (1) gives \(\rho=O(1+c_\epsilon\log_3 n/\log_4 n)\). Along diverging \(x\), \(I=o(x)\).

## 2. Truncating the places and preserving the cancellation

Take \(Y=n\exp(-\lambda)\), where
\[
 \lambda=\min\{\gamma_\epsilon H/n,\tfrac12\log x\},
\]
and \(\gamma_\epsilon>0\) is sufficiently small depending on \(\epsilon\), hence on \(J\). Thus \(Y\ge\sqrt{mn}\) and \(\lambda\to\infty\): the first entry diverges because \(H/n\gg\log_2 n/(\log_3 n/\log_4 n)\) across (1), and the second since \(x\to\infty\). Select all finite primes \(p\le Y\), and also those dividing \(ast\), along with infinity. The selected \(p\) do not divide \(G\): those \(\le Y\) would divide \(t\) since they divide \(n!\), those dividing \(a\) would divide \(s\), and \(st\) is stripped by definition. At every prime outside the selected set \(\mathbf X\) defined below is integral. Indeed all denominators other than \(G\) are supported on selected primes, and at every prime-power dividing \(G\) one has \(U\equiv-s\), \(V\equiv\tau\) since \(U\) is a unit there.

For the grid \(0\le i\le I,\ 0\le j\le J\), omitting \((0,0)\), put
\[
 M_{ij}=U^iV^j,\qquad C_{ij}=(-s)^i\tau^j,\qquad X_{ij}=(M_{ij}-C_{ij})/G.
\]
At each selected place \(v\), choose an anchor \(A\) minimizing \(|M_A|_v\). Use forms \(X_A\) and \(X_B-(C_B/C_A)X_A\) for \(B\ne A\). These form a basis; all possibilities are a list of at most \(R^2\) forms. The non-anchor numerator is \(M_B-(C_B/C_A)M_A\), of size at most \(C_v\max(1,|C_B/C_A|_v)|M_B|_v\), with \(C_\infty=2\) and \(C_p=1\). The anchor numerator is bounded by \(C_v\max(1,|C_A|_v)\max(1,|M_A|_v)\). Thus the log of the unnormalized product is bounded by
\[
 -R\log G+IH+Jh(V)+
 \left(\sum_{i,j}j\right)\sum_{\substack{Y<p\le n\\p\nmid ast}}v_p(n!)\log p
 +O\big(R(I+Jk+J)(1+\log|s|+\log|t|)\big).
\tag{4}
\]
Here the anchors cost at most \(IH+Jh(V)\) by the product formula for \(U,V\); outside the selected primes \(v_p(U)=0\), \(v_p(V)=v_p(n!)\), which is the residual term after applying the product formula to all monomials. The coefficient factors occur only at infinity and \(p\mid st\). For the omitted sum, \(v_p(n!)\le n/(p-1)\) gives \(O(n(1+\lambda))\) by Mertens uniformly at \(Y\ge\sqrt{mn}\). Since \(H/n\to\infty\), choose \(\gamma_\epsilon\) small enough to make this term at most \((\epsilon/20) RH\); here \(\sum j\le RJ\). The last term is \(o(RH)\) by the shift size assumption and (1). Formula (4) is therefore at most \(-\epsilon RH/3\) eventually. The projective height of \(\mathbf X\) is at most \(IH+Jh(V)+O((I+Jk+J)(1+\log|s|+\log|t|))\), by bounding the raw \(M-C\) at each place; thus the unnormalized product is at most \(\exp(-h(\mathbf X)/2)\). Dividing by the selected local vector norms to the \(R\)th power yields the normalized \(R+1/2\) inequality since \(\mathbf X\) is integral outside the selected set. Also \(h(\mathbf X)\ge h(X_{20}/X_{10})=h(U-s)\ge H-O(1)\) as \(|s|\ll U\).

## 3. Effective threshold and polynomial obstruction

Use the rational case of Alpöge–anonymous–Claude's effective Subspace Theorem, checked by Sutherland: [Lean statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) around lines 46–62, [verification](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html). With \(R\) dimensions, at most \(R^2\) forms and \(\delta=1/2\), the threshold multiplier \(B_R\) has \(\log B_R\le\exp(O(R\log R))\); exceptional projective relation height is at most \(4^R(R+1)^2\) times one plus form height, independently of the places. The form height here is \(O((I+Jk+J)(1+\log|s|+\log|t|))\), and the sum of finite log prime norms is \(O(Y+\log|ast|)\).

If \(R\) stays bounded, \(B_R=O(1)\) and \(\lambda\to\infty\), so the threshold is \(o(H)\). For unbounded \(R\), it suffices to work on subsequences with \(\rho\to\infty\), which by (3) force \(x\gg\log n/\log_2 n\). Then \(\log x\asymp\log_2 n\) and \(\lambda\gg_\epsilon \log_2 n/(\log_3 n/\log_4 n)\). With \(c_\epsilon\) small enough, \(\log B_R\le(\log_2 n)^{1/2}\). Hence \(B_R Y=o(n)=o(H)\), and \(B_R\) times the form-height and extra \(\log|ast|\) terms is also \(o(H)\), because \(B_R=n^{o(1)}\), \(k\ll\operatorname{polylog} n\) and \(\log|ast|=O(m^{1-\eta})\). Both cases verify the strict threshold.

Consequently there is a nonzero rational relation among the coordinates. Choose its primitive integral coefficient vector, multiply out by \(G\), and clear the denominators in the constant term. This produces a nonzero integer \(F(U,V)=0\) of bidegree at most \((I,J)\); the distinct nonconstant monomials assure nonzeroness. The product of its nonzero coefficients has log absolute value
\[
 \ll R\,\exp(O(R))(I+Jk+J)(1+\log|s|+\log|t|)=o(m).
\]
This follows from the bounded projective relation height (primitive integer coefficient log size is at most that height), and the constant-term denominators divide a fixed power of \(s\) of exponent \(O(Jk)\). The prime number theorem now gives a prime \(q\in(3m/5,2m/3)\) avoiding the nonzero coefficients and \(a\), since those forbidden primes have total log mass \(o(m)\). For such \(q\), since \(n<q^2\) for large \(m\),
\[
 v_q(U)=1,\qquad v_q(V)=\lfloor n/q\rfloor-k\ge x/2-O(1)>I.
\]
The monomial in the support of \(F\) with lexicographically least \((j,i)\) has uniquely smallest \(q\)-adic valuation. A sum with a unique lowest valuation cannot vanish, giving the contradiction.

## Scope and comparison

- Fixed shifts, \(a=1\), bounded \(x\): use the [preceding fixed-shift theorem](factorial-shifted-gcd-global.md), which gives \(\log G=o(\log n!)=o(\log m!)\) on every bounded-ratio subsequence. The present proof is genuinely stronger as \(x\) diverges near (1), because the comparison scale is the smaller factorial.
- Ordinary primes in the excluded menu already fail, so the square exclusion follows without any lift distribution hypothesis. \(p\ge(m!)^\epsilon\) cannot divide \(st\) under the moving size cutoffs. No claim about all primes at that size.
- Compared with the published sparse-factoradic \(K=2\) cutoff, the new scale reaches smaller \(m\) by a diverging factor \(\log_3 n/\log_4 n\). It is not a blanket extension to any fixed number of arbitrary sparse positions; only the structured auxiliary menus below are treated.
- Key design decisions: rational ratio \(V\) after matching the factorial exponent removes bulk height; a different minimum anchor at each place preserves the product bound; the omitted tail of places reduces the checked theorem's threshold by exponentially more than it costs in monomial cancellation; large \(q\)-adic slope rules out the exceptional curve without any factorial-pair Liouville estimate.


## Extension: products of smaller factorials with growing powers

Fix \(0<\epsilon\le1\), \(0<\eta<1\), and \(1/(1+\epsilon)<\sigma<1\). Let \(m=n^{\sigma+o(1)}\), and let each \(m_i\in[m,(1+\omega)m]\) for a sufficiently small fixed \(\omega>0\) depending on the strict inequality. Let \(\nu_i\ge1\) be integers, with no restriction on their number. Put
\[
 A=\sum_i \nu_i m_i,\quad N=\sum_i\nu_i,\quad z=n/A,\quad
 U=a\prod_i(m_i!)^{\nu_i},
\]
where \(\max(\log a,\log|s|,\log|t|)\le m^{1-\eta}\) as above. Take \(Z_0\le z\le c_{\epsilon,\sigma}\log_2 n/\log_3 n\), with \(Z_0\) sufficiently large and \(c_{\epsilon,\sigma}>0\) sufficiently small. Then the common gcd of \(U+s,n!+t\) outside the primes dividing \(st\) has \(\log G<\epsilon\log U\) eventually, for nonzero shifted terms. In particular no prime \(p\ge U^\epsilon\) dividing \(U+s\) is a main-row owner. For example, when \(\epsilon<1\) is close to one, a single base factorial can occur at exponent index \(m=n^{1/2+\delta+o(1)}\) with \(\nu\) chosen so that \(z=n/(\nu m)\) is in the stated range. The final auxiliary \(U\) is still exponentially large; the smaller factorial base index does not imply a smaller scale for the prime owners.

Here are the modifications. Let \(r=(1-\sigma)/\sigma<\epsilon\), \(k=\lfloor z+1/2\rfloor\), \(V=n!/U^k\), \(H=\log U=(1+o(1))A\log m\). Below \((1+\omega)m\), weighted Legendre bounds the absolute valuation sum of \(V\) by \(|n-kA|(\log m+O(1))+O(n)\) (indeed \(\log n/\log m=O_\sigma(1)\) and \(kN m\ll n\)); the \(a^{-k}\) part costs \(o(n)\). Above \((1+\omega)m\), the remaining positive valuations have log mass at most \(n(\log(n/m)+O(1))\) by Mertens. Therefore
\[
 \frac{h(V)}H\le \frac12+(r+o(1))z+O(z/\log m).
\]
Fix a real \(\iota\in(r/\epsilon,1)\), and take \(I=\lfloor\iota z\rfloor\), \(J\) a sufficiently large fixed integer depending on the strict slack, and \(Z_0\) large enough to absorb rounding. Then \(IH+Jh(V)\le(\epsilon-\kappa)RH\) for some fixed \(\kappa>0\): \(I/R\le 1/J\) and \(J/R\le1/I\). Let \(Y=n\exp(-\lambda)\) with \(\lambda=\min\{\gamma H/n,\frac12\log(n/((1+\omega)m))\}\) and small fixed \(\gamma\); \(Y>(1+\omega)m\). With \(D_R\) the effective theorem's threshold multiplier, the bounds \(R=O(z)\), \(\log D_R=\exp(O(R\log R))\), and sufficiently small \(c_{\epsilon,\sigma}\) give \(\log D_R\le\sqrt{\log n}\). Also \(\lambda\gg_{\epsilon,\sigma} \log n/z\gg\sqrt{\log n}\), so \(D_RY=o(n)=o(H)\). All the extra form-height terms are \(O((I+kJ+J)(1+\log|s|+\log|t|))=n^{\sigma(1-\eta)+o(1)}\) and still \(o(H)\) after multiplication by \(D_R=n^{o(1)}\). The estimate (4) applies unchanged when every factorial index lies below \(Y\). The selected-place modulus issue is unchanged (also select primes of \(a st\)). The omitted-prime and coefficient costs can be absorbed into half the slack by choosing \(\gamma\) small; choose the Subspace approximation exponent a fixed reciprocal of an integer sufficiently small to fit the remaining slack. The bounded-height exceptional relation once again gives a polynomial of bidegree \((I,J)\), whose nonzero coefficient product has log size \(\exp(O(R))\operatorname{polylog}(n)(1+\log|s|+\log|t|)=o(m)\).

Choose fixed \(\alpha,\beta\) satisfying \((1+\omega)/2<\alpha<\beta<1\) and \(1/\beta-1>\iota\); possible by taking \(\omega\) sufficiently small. Choose \(q\in(\alpha m,\beta m)\) avoiding the coefficients and \(a\) by the prime number theorem. Then \(q<m_i<2q\) and \(q^2>m_i\), so \(v_q(U)=N\). Since \(A/(mN)\ge1\),
\[
 \frac{v_q(V)}N\ge \frac{\lfloor n/q\rfloor-kN}{N}
 \ge z(1/\beta-1)-\frac32>I
\]
once \(Z_0\) is large. The lexicographically smallest \((j,i)\) therefore again supplies a unique lowest valuation, a contradiction. This proof does not require comparing two main factorial contacts or bounding a Wilson phase.


## Polynomial images and entire prime-divisor-free intervals

The moving-size cutoffs in both statements above may be enlarged from \(m^{1-\eta}\) to \(W=m/(\log n)^3\): in the first lane \(k=O(\log n)\), \(\exp(O(R))=(\log n)^{o(1)}\), and \(\log B_R\le\sqrt{\log_2 n}\), so coefficient/product errors remain \(o(m)\) and the form-height contribution after \(B_R\) remains \(o(H)\). In the product lane \(k\) is polylogarithmic, \(B_R=n^{o(1)}\), and \(m=n^{\sigma+o(1)}\) with \(\sigma<1\), which also suffices. The height estimate for \(V\) uses \(kW=o(n)\) in either case.

In either lane use its nonzero target \(n!+t\), its \(U\), its \(\epsilon\) and its parameter bounds, and allow a nonzero \(P(T)\in\mathbb Z[T]\) of fixed degree \(D\ge1\) with coefficient log heights at most \(W\). Then for sufficiently large parameters there is **no prime \(p\ge U^{D\epsilon}\) dividing both \(P(U)\) and \(n!+t\)**. The case \(P(U)=0\) cannot occur for large \(U\) since \(U\) exceeds the Cauchy root bound for \(P\). This version is only a prime-owner exclusion, not a statement about the complete common gcd.

Proof: suppose \(p\) is such a prime. By the standard polynomial factor height bound (or Cauchy bounds plus expansion by roots and the bounded leading coefficient), every primitive irreducible integral factor \(f\) of \(P\) has coefficient log heights \(O_D(W+1)\). A common large \(p\) does not divide the content, any nonzero factor leading coefficient, any nonzero factor discriminant, or \(a t\), since their log sizes are \(O_D(W+1)=o(H)\). Choose a factor \(f\) with \(p\mid f(U)\). It is not \(T\), because all prime divisors of \(U\) are at most \(\max\{(1+\omega)m,a\}= \exp(o(H))\). Let \(\alpha\ne0\) be a root, \(K=\mathbb Q(\alpha)\), and \(d=[K:\mathbb Q]\le D\). The logarithmic height \(h(\alpha)\) and \(\log|D_K|\) are \(O_D(W+1)\); for the discriminant bound, if \(b\) is the leading coefficient of \(f\), use the integral generator \(b\alpha\) with its degree-\(d\) monic polynomial. The simple root \(U\bmod p\) of \(f\) lifts by Hensel to a \(K\)-embedding into \(\mathbb Q_p\). Its place \(\mathfrak P\) has residue degree and ramification index one, and \(U\equiv\alpha\bmod\mathfrak P\). Also \(V\equiv-t\alpha^{-k}\bmod\mathfrak P\).

Take \(C_{ij}=\alpha^i(-t\alpha^{-k})^j\) and the unscaled vector \(X_{ij}=M_{ij}-C_{ij}\). Select all places above rational \(p'\le Y\), all places above rational primes supporting \(a,t,\alpha\) (numerator or denominator for the algebraic \(\alpha\)), and infinity. These extra supports and the field discriminant each have total log norm \(O_D(W+1)\); this follows from the height of \(\alpha\) for supports and the integral-generator discriminant bound. The large distinguished \(p\) is outside this menu since \(p\ge\exp(D\epsilon H)\) and even the support of \(\alpha\) has total rational log product \(O_D(W+1)\). All coordinates are integral at places outside the menu, and all are divisible by \(\mathfrak P\). Thus, with relative height \(H_K(\mathbf X)=\exp(d\,h(\mathbf X))\), the product of the selected local vector norms is at least \(pH_K(\mathbf X)\). In particular the extra \(p^{-R}\) comes from normalization, without choosing a field element of a prescribed denominator or assuming a principal prime ideal.

The same varying-anchor numerator estimates apply over \(K\). The \(IH+Jh(V)\) penalty and omitted monomial log mass acquire a factor \(d\), since \(U,V\) are rational, with archimedean weights and finite norm factors as in the relative height. The coefficient-factor cost is \(O_D(R(I+Jk+J)(W+1))\), because the anchor and coefficient ratios are bounded products of fixed powers of \(\alpha\) and \(t\) and \(d\le D\). The gained \(R\log p\) is at least \(dR\epsilon H\). The normalization therefore verifies the same effective Subspace inequality (in the first lane there was even extra slack from using \(\epsilon H/2\)). Also \(X_{20}/X_{10}=U+\alpha\), with \(h(U+\alpha)\ge H-h(\alpha)-\log 2\), giving the required high projective height. The finite log-norm sum is \(O_D(Y+W+1)\), and the effective threshold multiplier remains \(\exp(\exp(O_D(R\log R)))\) for fixed approximation exponent. Shrink \(c_\epsilon\) or \(c_{\epsilon,\sigma}\) to accommodate the degree-dependent constant. The threshold arguments above are unchanged.

A bounded-height relation now gives a nonzero \(F(U,V)=0\) with coefficients in \(K\), same bidegree bounds. Normalize one relation coefficient to 1 to bound individual heights by projective relation height. The possible constant coefficient additionally costs at most the sum of the heights of the \(R\) summands plus \(\log R\). Thus the sum of the heights of the nonzero coefficients of \(F\) is at most \(\exp(O_D(R))\operatorname{polylog}(n)(W+1)=o(m)\) in the stated lanes: in the first, the factors beyond \(\exp(O_D(R))\) are \(O(k+I+J)=O(\log n)\); polynomial powers of \(R\) are absorbed by the exponential, and in the second \(k,I=O(\log_2 n)\). For any nonzero \(\gamma\in K\), rational primes below a place where \(\gamma\) is not a unit have total log at most \(2d\,h(\gamma)\) by the product formula. Choose the testing rational \(q\) in the same interval as before avoiding \(a\) and every such support. At any place above \(q\), all the coefficients in the support of \(F\) are units, while rational valuations of \(U,V\) scale by the same ramification index. The same strict monomial-order gap implies a unique smallest valuation, impossible.

**Intervals.** Fix a positive-leading integer polynomial \(Q(T)\) of degree \(D\). The entire prime interval \(|p-Q(U)|\le\exp(W)\) contains no prime owner of the main \(n\)-row for sufficiently large eligible parameters, including the product lane at any \(\sigma>1/2\) by choosing \(1>\epsilon>(1-\sigma)/\sigma\). Indeed take \(P(T)=Q(T)+p-Q(U)\), so \(P(U)=p\); its coefficient bounds are \(W+O_Q(1)\), harmless in the proof, while \(\log p=(D+o(1))H>D\epsilon H\). This is a structured prime-divisor-free interval at large smooth-backbone centers with exponentially large additive width, not a statement about arbitrary primes or fixed-shift squarefree infinitude.

## Stronger exceptional-curve obstruction: any fixed polynomial factorial base scale

Replace the earlier single unique-minimum criterion by a lower-envelope argument. In the product lane one may take **any fixed \(0<\sigma<1\)**, with \(m=n^{\sigma+o(1)}\) and all \(m_i\in[m,1.1m]\). Keep the other hypotheses, with \(Z_0\) large and \(c_{\epsilon,\sigma}>0\) small, and \(z=n/A\) in \([Z_0,c_{\epsilon,\sigma}\log_2 n/\log_3 n]\). The claims for the two shifted terms, fixed-degree polynomial values, and polynomial-center prime-divisor-free intervals all hold at these scales.

Indeed \(\rho=1+h(V)/H=O_\sigma(1+z)\). Thus take \(I\asymp\rho/\epsilon\), \(J\asymp1/\epsilon\) as in the first lane and obtain the same strict normalized savings. The \(\sigma>1/(1+\epsilon)\) restriction was only needed to make \(I\) smaller than a **single** relative valuation; abandon that requirement. All threshold estimates still hold for \(R=O_{\epsilon,\sigma}(z)\), \(\lambda\gg_{\epsilon,\sigma}\log n/z\), and \(Y>\max m_i\).

Choose \(J+1\) disjoint closed intervals of fixed positive relative widths inside \((0.6m,0.65m)\), with fixed gaps between consecutive intervals; the relative widths and gaps can depend on \(J\), which is fixed. In each interval choose a rational prime \(q\) avoiding \(a\) and all nonzero coefficient supports of \(F\); PNT and total bad prime log mass \(o(m)\) suffice. We have \(q<m_i<2q\) and \(q^2>m_i\), so \(v_q(U)=N\). There is no need for \(q^2>n\); the valuation formula gives
\[
 \frac{v_q(V)}{v_q(U)}
 =\frac{n}{qN}-k+O\left(\frac1N+\frac{n}{q^2N}\right)
 =\frac{n}{qN}-k+O(1/N+z/m).
\]
Indeed \(0\le\sum_{r\ge2}\lfloor n/q^r\rfloor\le n/(q(q-1))\). Since \(n/(mN)\in[z,1.1z]\), the main-term ranges from distinct intervals are separated by a fixed positive multiple of \(z\). By increasing \(Z_0\), this gives \(J+1\) distinct slopes \(\lambda_q=v_q(V)/v_q(U)\). At a place above each \(q\), since coefficients are units and rational valuations scale uniformly by ramification, vanishing forces the minimum of \(i+j\lambda_q\) over the support of \(F\) to be attained at least twice. For each fixed \(j\), only the smallest present \(i\) can minimize, since \(v_q(U)>0\). The lower envelope of at most \(J+1\) affine functions with distinct slopes has at most \(J\) breakpoints, so a nonunique minimum is impossible at \(J+1\) distinct \(\lambda_q\). This contradiction proves the unrestricted fixed \(\sigma>0\) version.

## Full good common gcd for polynomial values, not just large single primes

In the polynomial-value version the owner exclusion follows from the stronger statement \(\log G<D\epsilon H\) for the part of \(\gcd(|P(U)|,|n!+t|)\) outside a finite bad prime set. Factor \(P\) as its content times \(\prod f_i^{r_i}\) with distinct primitive irreducibles \(f_i\) of degrees \(d_i\). Strip prime divisors of \(a,t\), the content, the irreducible leading and nonzero constant coefficients, all irreducible discriminants, and all pairwise resultants. These strip away numerator/denominator supports of each nonzero root \(\alpha_i\) as needed. The factor \(T\), if present, contributes no good prime because \(p\mid U\) entails \(p\mid a\) or \(p\le\max m_i\le Y\), and the latter is common only when \(p\mid t\). All other good primes in \(G\) lie at a unique factor \(f_i(U)\) and satisfy
\[
 v_p(G)\le r_i\min(v_p(f_i(U)),v_p(n!+t)).
\]
Thus if \(\log G\ge D\epsilon H\), some \(G_i\) with the latter minimum exponents at its factor satisfies \(\log G_i\ge d_i\epsilon H\), since \(\sum r_i d_i\le D\).

Use \(K=\mathbb Q(\alpha_i)\) and the same grid. At every good \(p\mid G_i\), Hensel and the simple residual factor give a degree-one place with \(v_\mathfrak P(U-\alpha_i)=v_p(f_i(U))\); the other local factors at the same residue are units by the discriminant condition. Therefore all coordinates are divisible at that place to depth \(v_p(G_i)\), using \(U^kV=n!\) and the fact \(U,\alpha_i\) are units there. Every such place is outside the selected menu: a rational prime \(p\le Y\) dividing \(n!+t\) must divide \(t\), already stripped. The product of outside norms is at most \(G_i^{-1}\); this replaces the single-prime \(p^{-1}\) in the proof, and the gain is at least \(d_i \epsilon RH\), sufficient in degree \(d_i\). This contradicts the same lower-envelope obstruction. The radical of the full gcd follows by adding \(O_D(W+1)\) bad-prime log mass and using \(\epsilon/2\); for fixed \(P,t\) and \(a=1\) the fixed removed primes contribute boundedly to the full gcd since \(v_p(n!+t)=v_p(t)\) eventually. The full unstripped gcd is not claimed for moving coefficients.


## Subpolynomial factorial base alternative

In the product version it even suffices to take fixed \(\delta>0\) and
\[
 \exp\!\left(C_\epsilon\log n\frac{\log_3 n}{\log_2 n}\right)\le m\le n^{1-\delta},
 \qquad
 Z_0\le z\le c_\epsilon\frac{\log m}{\log n}\frac{\log_2 n}{\log_3 n},
\]
with \(C_\epsilon\) large enough that the range for \(z\) is nonempty and \(c_\epsilon\) sufficiently small (dependence on the fixed polynomial degree is implicit in polynomial/interval variants). The weighted Legendre floor error below \(1.1m\) in this generality is \(O(m\log n/\log m+n)\), separating the error for \(n!\) from the errors for the \(m_i!\); because \(m\le n^{1-\delta}\) the extra first term is \(o(n)\). Hence \(h(V)\ll A\log m+n\log n\), \(\rho\ll1+z\log n/\log m\), and the dimension is again small enough for \(\log B_R\le\sqrt{\log n}\). Truncation has \(\lambda\gg_{\epsilon,\delta} \log m/z\gg\sqrt{\log n}\) (if its other entry is the minimum, that entry is \(\gg_\delta\log n\) anyway). All coefficient estimates continue to hold for \(W=m/(\log n)^3\), since \(z\) is polylogarithmic, \(m\le n^{1-\delta}\), and the exceptional coefficient prime supports have log mass \(o(m)\). The lower-envelope argument only uses positive fixed-width intervals at scale \(m\), so is unaffected. Thus the smooth factorial base can have subpolynomial index \(m=n^{o(1)}\), although the numeric centers \(Q(U)\) remain of high exponential size.
