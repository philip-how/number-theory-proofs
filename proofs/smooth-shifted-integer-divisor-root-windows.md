# Divisor gaps at irrational roots of smooth-backbone integers

*AI-assisted proof note. This extends stationary root windows beyond the cube-root scale. It uses the independently checked Effective Subspace Theorem; this application has not been formalized.*

Fix integers \(e,j\ge2\), \(0<\rho<2/(j^2+j+2)\), and \(\eta>0\). Along any sequence of positive integers \(N\to\infty\) with
\[
 \log\operatorname{rad}(N)=o(\log N),
\]
put \(x=N^{1/(e+j)}\). Let \(\lambda>0\) be rational, possibly moving, of absolute logarithmic height \(o(\log N)\). If \(t\) is a nonzero integer with \(|t|\le x^{e-1-\eta}\), there is, eventually, **no** positive integer \(p\) with
\[
 |p-\lambda x|\le x^\rho,\qquad p^e\mid N+t.
\]
In particular the bound is for actual divisors, whether or not \(p\) is prime. For \(N=n!\), the smoothness condition holds at every sufficiently large \(n\), and the centers at \(\lambda=1\) are irrational: a prime in \((n/2,n]\) has valuation one. For \(e=j=2\) the exclusions have width \(x^{1/4-\epsilon}\) about the fourth-root center, with no restriction on the row or on an integral remainder. These are structured gaps, not a proof of squarefree infinitude.

Write \(N=R U^{e+j}\) with \(0\le v_p(R)<e+j\), set \(\alpha=R^{1/(e+j)}>0\), and put \(H=\log U\). Then \(x=\alpha U\), \(\log R=o(H)\), and \(H\sim\log N/(e+j)\). The field \(K=\mathbb Q(\alpha,\zeta_{e+j})\) has bounded degree and \(\log |\operatorname{disc}(K)|=o(H)\): the minimal polynomial of \(\alpha\) is a monic integral factor of \(T^{e+j}-R\), whose bounded degree gives coefficient and discriminant log heights \(O_{e,j}(1+\log R)\), and adjoining the fixed cyclotomic field preserves this bound. At each archimedean embedding \(\sigma\) of \(K\) choose an \((e+j)\)-th root of unity \(\zeta\) so that \(\sigma(\zeta\alpha)=\alpha\). The list of choices is bounded independently of \(N\). We use the [checked Effective Subspace statement](https://math.mit.edu/~drew/alpoge-anon-claude/projects/11-abc-roth-subspace-class-groups/logs/EffectiveSubspace.lean) and its [verification report](https://math.mit.edu/~drew/alpoge-anon-claude/release/project-11/index.html).

## A moving-radical approximation observation

If \(\lambda\alpha\) is irrational, there is no reduced rational \(u/v\), \(v\mid U\), with
\[
 |u/v-\lambda\alpha|< U^{-1-\delta}
\]
for any fixed \(\delta>0\), once \(N\) is large. At infinity take the two forms \(u-(\lambda\alpha\zeta)v,v\) with the above choice of \(\zeta\) at each embedding. At places above primes dividing \(U\) use the coordinate forms. Write \(d=[K:\mathbb Q]\). The product at the selected places, **before** dividing by local vector norms, is at most \(v^d U^{-d(1+\delta)}\le U^{-d\delta}\), since the finite product from \(v\) is exactly \(v^{-d}\). The selected product of local max norms is the full relative multiplicative height for coprime integers \(u,v\); its log is at most \(d(1+o(1))H\). Thus after normalization one has the required exponent \(-2-\delta'\) for a fixed smaller \(\delta'>0\) (which may be taken as a reciprocal of an integer). The absolute projective height of \((u,v)\) is \(\gg H\) by the elementary inequality \(-\log|\beta|\le [\mathbb Q(\beta):\mathbb Q]h(\beta)\) for a nonzero algebraic \(\beta\), applied to \(\beta=u/v-\lambda\alpha\). Its remaining height term \(h(\lambda\alpha)\) is \(o(H)\). All forms, the field discriminant and the sum of selected \(\log\mathrm{N}\mathfrak p\) have height budget \(o(H)\), since the latter is at most \(d\log\operatorname{rad}(N)\). The two-dimensional threshold therefore holds. The resulting bounded-height relation has projective height \(o(H)\), forcing \(h(u/v)=o(H)\), a contradiction. This argument works with moving \(\lambda\) and moving \(R\).

## A homogeneous Taylor form

Write \(\lambda=a/b>0\) in lowest terms, \(D=a^{e+j}\), \(\mu=\lambda\alpha\), and \(p=\lambda x+\Delta\). Put \(q=(N+t)/p^e\). With \(Z=p/U\), the degree-\(j\) Taylor polynomial for the quotient is \(U^j P(Z)\), where
\[
 P(Z)=\lambda^{-e}\sum_{k=0}^{j}
      (-1)^k\binom{e+k-1}{k}\lambda^{-k}\alpha^{j-k}(Z-\mu)^k.
\]
The top coefficient \(c_j=(-1)^j\binom{e+j-1}{j}\lambda^{-e-j}\) satisfies \(D c_j\in\mathbb Z\). The coefficient of \(Z^{j-1}\) is a nonzero rational multiple of \(\alpha\): the \(k=j-1\) and \(k=j\) contributions have the same sign. Taylor's remainder gives
\[
 \big|Dq-D U^j P(p/U)\big|
 \le U^{o(1)}\left(\frac{|\Delta|^{j+1}}{U}+\frac{|t|}{U^e}\right).
 \tag{1}
\]
Our hypothesis gives \(|\Delta|\le U^{\rho+o(1)}\). If \(\alpha\) is rational, it is integer and the scaled truncated polynomial \(D U^j P(p/U)\) is an integer. The right side of (1) tends to zero, so the equality is exact. On multiplying by \(p^e\), the first missing term is a nonzero constant (depending on \(e,j\)) times \(\lambda^{-j-1} x^{e-1}\Delta^{j+1}\), with relative error \(O_{e,j}(|\Delta|/(\lambda x))\). If \(\Delta=0\), this forces \(t=0\); otherwise \(|\Delta|\ge1/b=U^{-o(1)}\), so \(|t|\ge x^{e-1-o(1)}\), a contradiction.

Now suppose \(\alpha\) irrational. Set \(q'=Dq-Dc_jp^j\), and consider the integer vector of dimension \(j+1\)
\[
 \mathbf X=(q',\,U^j,\,pU^{j-1},\,\ldots,\,p^{j-1}U).
\]
At each infinite place use the residual form in (1), together with the \(j\) forms \(U^{j-h}(p-\lambda\alpha U)^h,\ 0\le h<j\), expressed linearly in the monomial coordinates. More precisely use the \(\zeta\alpha\) version of each form before applying the embedding. The matrix for the last \(j\) forms is triangular with diagonal 1, and the residual contains \(q'\) with coefficient 1. At every selected finite place (above primes dividing \(U\)) take the coordinate forms. Because \(p,q'\) are integral, the finite product contributes at most \(U^{-d j(j+1)/2}\). This cancels the \(U^{d j(j+1)/2}\) from the infinite monomial forms, giving unnormalized product at most
\[
 U^{o(1)}
 \left[
  \max(1,|\Delta|)^{j(j-1)/2}
  \left(\frac{|\Delta|^{j+1}}{U}+\frac{|t|}{U^e}\right)
 \right]^d.
\]
This is \(U^{-d\delta_0}\) for some \(\delta_0>0\): the first exponent is at most \(\rho(j^2+j+2)/2-1+o(1)<0\), and the second is at most \(\rho j(j-1)/2-1-\eta+o(1)<0\). The relative height of \(\mathbf X\) is at most \(U^{d(j+o(1))}\) and the selected product of max norms is at least that height (integrality outside the selection). Normalization gives the Effective Subspace inequality with a fixed positive extra exponent. Also \(h(\mathbf X)\ge h(p/U)\gg H\) by the elementary algebraic inequality used above, since \(|p/U-\lambda\alpha|\le U^{-1+\rho+o(1)}\). The finite log-norm sum, the form heights and the discriminant logarithm are \(o(H)\), so the threshold holds. The resulting projective relation has height \(o(H)\). Normalize one nonzero relation coefficient to 1 and take the field traces of its coefficients; the vector it annihilates is rational and the trace of 1 is \(d\ne0\). This gives a nonzero rational relation with coefficient heights \(o(H)\).

## Excluding the relation

If the relation does not involve \(q'\), then \(p/U\) is a rational root of a nonzero rational polynomial of bounded degree and coefficient heights \(o(H)\), so \(h(p/U)=o(H)\) by the root-height bound, contradiction. Otherwise, dividing by \(U^j\) gives \(q'/U^j=S(p/U)\) for a rational polynomial \(S\) of degree at most \(j-1\) and coefficient heights \(o(H)\). Set
\[
 Q(Z)=D(P(Z)-c_j Z^j)-S(Z).
\]
It is nonzero: the coefficient of \(Z^{j-1}\) in \(D(P-c_jZ^j)\) is an irrational nonzero rational multiple of \(\alpha\). It has degree at most \(j-1\) and algebraic coefficient heights \(o(H)\). By (1), \(|Q(p/U)|\le U^{-j-\delta_1}\) for fixed \(\delta_1>0\). An evaluation at \(\mu\) that is nonzero has absolute value \(U^{-o(1)}\) or larger, while movement from \(\mu\) to \(p/U\) changes it by at most \(U^{-1+\rho+o(1)}\). Therefore \(Q(\mu)=0\). If its multiplicity is \(m\), with \(1\le m\le j-1\), the residual factor at \(\mu\) is nonzero and of height \(o(H)\); the same estimate keeps its value at \(p/U\) at least \(U^{-o(1)}\). Consequently
\[
 |p/U-\mu|\le U^{-(j+\delta_1-o(1))/m}\le U^{-1-\delta_2}
\]
for a fixed \(\delta_2>0\). The denominator divides \(U\), contradicting the moving-radical observation.

For \(j=1\) the simpler stationary linear combination gives a half-power width; see the [stationary root windows for exponentials](shifted-exponential-stationary-root-windows.md). At integral roots an elementary exact Taylor truncation permits the wider exponent \(1/(j+1)\) with a small constant at a fixed rational scale.

## Moving algebraic scales

The same conclusion holds for moving positive algebraic scales \(\lambda\) of bounded degree and height \(o(\log N)\), with the width exponent replaced by
\[
 0<\rho<\frac{2}{(j+1)(j+2)}.
\]
Here \(j\ge1\) is allowed. The change in exponent pays for retaining the entire degree-\(j\) Taylor polynomial when its top coefficient need not be rational. In the irrational-center case \(\lambda\alpha\notin\mathbb Q\) the argument also works for \(e=1\) and larger shifts \(|t|\le x^{e-\eta}\) provided \(\eta>\rho j(j+1)/2\).

Use the normal closure of \(\mathbb Q(\lambda,\alpha)\) for \(K\). It has bounded degree and logarithmic discriminant \(o(H)\): multiply \(\lambda\) by its minimal-polynomial leading coefficient to obtain an integral generator of height \(o(H)\), then use its bounded-degree polynomial discriminant and the discriminant bound for a compositum of the finitely many conjugate fields and the radical field. At each archimedean embedding select the forms with the conjugate coefficients that map to the chosen real coefficients. This is a fixed-size list. The two-coordinate approximation observation above consequently holds for any irrational moving \(\mu\) of bounded degree and height \(o(H)\), not just the special radical with rational scale: use the normal closure of \(\mathbb Q(\mu)\) and the forms with its conjugates.

Use the full vector \((q,U^j,pU^{j-1},\ldots,p^j)\). The residual Taylor form now uses \(P\) as written, with no removal of the top term. The other infinite forms are \(U^{j-h}(p-\mu U)^h\) for \(0\le h\le j\), an invertible triangular system. The finite product cancels the \(U\)-powers as before; the remaining product is bounded by
\[
 U^{o(1)}
 \left[\max(1,|\Delta|)^{j(j+1)/2}
       \left(|\Delta|^{j+1}/U+|t|/U^e\right)\right]^d .
\]
Here \(d=[K:\mathbb Q]\). Our stated inequalities ensure a fixed negative power of \(U\). The vector height is \(\gg H\) in the irrational-center case by the ratio \(p/U\) and the same elementary algebraic height inequality. The threshold and trace descent again give a rational relation of coefficient heights \(o(H)\). A relation not involving \(q\) is excluded by the root-height bound for \(p/U\). Otherwise it asserts \(q/U^j=S(p/U)\) with \(S\) rational of degree at most \(j\).

To see that \(P-S\) is nonzero when \(\mu\) is irrational, the coefficient of \(Z^i\) in \(P\) is \(\kappa_i\lambda^{-e-i}\alpha^{j-i}\), where \(\kappa_i\) is a nonzero integer depending only on \(e,j,i\). Indeed all contributions to that coefficient have sign \((-1)^i\). The ratio of consecutive coefficients is a nonzero rational multiple of \(\mu\). Thus an irrational \(\mu\) forbids a rational \(P\). The multiplicity of its difference from \(S\) at \(\mu\) is at most \(j\); (1) with \(D=1\) gives a rational approximation to \(\mu\) of exponent \((j+\delta_1-o(1))/m>1\), with denominator dividing \(U\). This contradicts the moving-algebraic approximation observation.

If \(\mu\) is rational, \(\lambda^{e+j}=\mu^{e+j}/R\) is rational, and the coefficient formula makes \(P\) rational. Clearing its denominators, of height \(o(H)\), forces the Taylor equality exactly. For \(e\ge2\) the same first missing term then gives \(|t|\ge x^{e-1-o(1)}\) unless \(t=0\), contradicting the original small-shift range. No general first-power assertion in the enlarged shift range is made in this rational-center case.

## Quantitative approach to the width exponent

The loss in these width exponents need not be fixed. With \(e,j\) and the degree bound for the scale fixed, let
\[
 \mathcal B_N=1+\log\operatorname{rad}(N)+h(\lambda),\qquad
 Z_N=\log\!\left(\frac{\log N}{\mathcal B_N}\right)\longrightarrow\infty,\qquad
 \epsilon_N=C_0\,\frac{(\log Z_N)^{7/6}}{Z_N^{1/6}},
\]
where \(C_0\) is sufficiently large depending on the fixed parameters. For rational scales the theorem holds with width \(x^{2/(j^2+j+2)-\epsilon_N}\); for the full algebraic-scale argument it holds with \(x^{2/((j+1)(j+2))-\epsilon_N}\), with the original shift bound \(|t|\le x^{e-1-\eta}\). Here both are asymptotic bounds as \(Z_N\to\infty\). The dimension-reduced exponent also applies to bounded-degree algebraic scales satisfying \(\lambda^{e+j}\in\mathbb Q\): its top coefficient is rational, and the preceding division eliminates it (for an irrational center \(\lambda\alpha\), the next coefficient is an irrational nonzero rational multiple of that center). Coefficient denominators have height \(O_{e,j}(\mathcal B_N)\). At a rational center the exact Taylor argument is unchanged.

To see the quantitative claim, in fixed field degree, dimension and form-list size the checked theorem's height multiplier for the extra exponent \(1/(\tau+1)\) is bounded by
\[
 \exp\!\big(O_{e,j,\deg\lambda}((\tau+1)^6(\log(\tau+2))^7)\big).
\]
Take \(\tau\) of order \(c Z_N^{1/6}/(\log Z_N)^{7/6}\), with a small constant \(c>0\). The resulting multiplier times the coefficient, discriminant and place-height terms \(O(\mathcal B_N)\) is \(o(H)\), since the multiplier can be made at most \(\exp(Z_N/2)\). Also \(\mathcal B_N=o(H/\tau)\). Therefore the unnormalized-product bounds give a fixed positive multiple of \(H/\tau\) in the exponent saving once \(C_0\) is large, including the \(O(\mathcal B_N)\) terms previously written as \(o(H)\). The relation obtained still has coefficient heights \(O(\mathcal B_N)\), independently of \(\tau\), by the theorem's conclusion and trace. The same local root comparison now gives approximation exponent at least \(1+c'/\tau\) for some fixed \(c'>0\). In the two-coordinate approximation argument choose a reciprocal extra exponent a sufficiently small multiple of \(1/\tau\) and shrink the constant in the choice of \(\tau\) once more to accommodate both threshold applications. Rational centers require only a Taylor remainder smaller than the reciprocal common denominator, which follows from \(H/\tau\gg\mathcal B_N\).

For factorials and fixed scales, or scales of log height \(O(n)\), one may use \(\log_2 n\) in place of \(Z_N\), up to bounded additive errors, since \(\mathcal B_N=O(n)\) and \(\log(n!)\asymp n\log n\). In the stationary \(j=1\) case the reduced vector is \((q',U)\); its ratio approximates a nonzero rational multiple of the center, of height \(O(\mathcal B_N)\), so the same height and contradiction checks apply. In particular for fixed \(\lambda>0\) with \(\lambda^2\in\mathbb Q\), there is no ordinary divisor within
\[
 (n!)^{1/4-O((\log_3 n)^{7/6}/(\log_2 n)^{1/6})}
\]
of \(\lambda\sqrt{n!}\) in \(n!+t\) when \(0<|t|\le (n!)^{(1-\eta)/2}\), for any fixed \(\eta>0\). A prime in \((n/2,n]\) not dividing the numerator or denominator of \(\lambda^2\) makes this center irrational. For this \(e=j=1\) case the term from \(t\) is negligible in the stationary residual, and the conclusion concerns first-power divisors, not just square divisors.

## Larger moving shifts at an irrational center

If \(\lambda\alpha\) is irrational, the proof actually works for **every** \(e\ge1\), with
\[
 |t|\le x^{e-\nu},\qquad
 \nu>\begin{cases}
  \rho\,j(j-1)/2,&\text{with the rational top coefficient removed},\\
  \rho\,j(j+1)/2,&\text{with the full Taylor vector}.
 \end{cases}
\]
These inequalities are the exact losses in the product bound from the term \(|t|/x^e\). The residual still gives a negative power of \(x\), and the rational-relation contradiction is unchanged. The necessary irrationality is of the center divided by \(U\), not separately of \(\alpha\) or \(\lambda\). For example for \(e=j=2\) and a fixed rational scale, any \(\rho<1/4\) and \(\nu>1/4\) work at every sufficiently large factorial row. Thus shifts as large as \(x^{7/4-\eta}\), with any fixed \(\eta>0\), are allowed at the fourth-root center. This is a moving-shift range where a direct radical bound need not exclude the indicated square factors. For \(e=1,j=2\) the analogous statement excludes ordinary divisors near the cube-root center for shifts up to \(x^{3/4-\eta}\).

## A wider fourth-degree center when the divisor has a smooth residue condition

Take \(j=2\), \(e\ge1\), and a rational moving scale \(\lambda\) as above, with \(\alpha\) irrational. Let \(z\) be an integer of log height \(o(\log N)\). Suppose the candidate divisor \(p\) is required to satisfy \(p\equiv z\bmod W\), where all prime factors of \(W\) divide \(N\) and \(W\ge x^\omega\) for some fixed \(0\le\omega\le1\). Then the bound extends to
\[
 0<\rho<(1+\omega)/4,\qquad |t|\le x^{e-\nu},\qquad \nu>\rho-\omega.
\]
For example \(e=2\) uses the unstripped fourth root; in the residue \(p\equiv1\bmod 2^a\) with \(2^a\ge x^\omega\) and even \(N\), the permissible width exponent rises from \(1/4\) toward \(1/2\). This concerns that residue selection only.

To prove the claim write \(p_0=p-z\) and use the degree-two Taylor expansion, scaling by \(D\) and deleting the rational \(p^2\) term as before. It takes the form
\[
 q'=a_1\alpha U p_0+a_0\alpha^2 U^2+a_1\alpha zU
       +O\!\left(U^{o(1)}(|\Delta|^3/U+|t|/U^e)\right),
\]
where \(a_1\ne0\), \(a_0,a_1\) are rational of height \(o(H)\), and \(q'\) is integral. Use the integer vector \((q',U^2,p_0U,U)\). At infinity choose the residual in this expansion, \(p_0U-\lambda\alpha U^2\), \(U^2\), and \(U\), with their usual embedding-dependent twists. These are independent. The second form is \(O(U^{1+\rho+o(1)})\), since \(z=U^{o(1)}\). At finite places dividing \(N\) the coordinate-product gain is at least \(U^{-4d}W^{-d}\), from the three smooth-power coordinates and \(W\mid p_0\). Hence the unnormalized relative product is at most
\[
 U^{o(1)}\big(U^{4\rho-1-\omega}+U^{\rho-\nu-\omega}\big)^d.
\]
It is a negative power of \(U\). As above \(h(p_0/U)\gg H\) by closeness to the irrational center parameter \(\mu=\lambda\alpha\), and the theorem and trace give a rational relation of coefficient heights \(o(H)\).

A relation without \(q'\) would either compare a nonzero multiple of \(U\) with a rational of height \(o(H)\), or force \(p_0/U\) exponentially close to a rational of height \(o(H)\). Both are impossible, the latter by the algebraic height bound against \(\mu\). So write \(q'=b_1 p_0U+b_0U^2+b_2U\) with rational \(b_i\) of height \(o(H)\). The expansion and the algebraic height inequality force \((a_1\alpha-b_1)\mu+a_0\alpha^2-b_0=0\): this expression is \(U^{-\delta}\) or smaller for some fixed \(\delta>0\), and if nonzero its height would make it at least \(U^{-o(1)}\). Since \(a_1\alpha-b_1\ne0\), division gives
\[
 p_0=\mu U+\gamma+O(U^{-\delta'}),\qquad
 \gamma=\frac{b_2-a_1\alpha z}{a_1\alpha-b_1},
\]
for a fixed \(\delta'>0\); indeed \(3\rho-2<0\) and \(-1-\nu<0\). The algebraic height of \(\gamma\) is \(o(H)\). Finally apply the same theorem to \((p_0,U,1)\), using \(p_0-\mu U-\gamma,U,1\) at infinity and coordinates at the finite places. The factor \(U\) cancels, leaving a negative power from the affine approximation. A traced rational relation of height \(o(H)\) would force \(\mu\) to be rational, by dividing by \(U\) and applying the height inequality once more. This contradiction proves the wider residue-constrained bound.

If in the preceding residue theorem \(W\mid N\) and the shift has a representative \(t_0\bmod W\) of log height \(o(\log N)\), the exponent improves further to
\[
 0<\rho<\min\{2/3,(1+2\omega)/4\},\qquad
 |t|\le x^{e-\nu},\qquad \nu>\max\{-1,\rho-2\omega\},
\]
provided \(z\ne0\). This includes fixed shifts and fixed nonzero residues, but the shift itself need not be small compared with \(W\). In particular this version has first-power divisor exclusions when \(e=1\).

To see the second finite-place gain, let \(c_2\) be the rational coefficient of \(p^2\) in the Taylor expansion and let \(D\) clear its denominator. Replace \(q'\) by
\[
 q''=D z^e q-Dc_2 z^e p^2-D(t_0-c_2 z^{e+2}).
\]
This is integral and divisible by \(W\) because \(p^e q=N+t\), \(W\mid N\), and \(p\equiv z\bmod W\). The Taylor form for \(q''\) is the preceding form multiplied by \(z^e\), with the indicated constant removed. Use the vector \((q'',U^2,p_0 U,U,1)\) to track it. All coefficients of the constant form have height \(o(H)\), so the infinite bounds are unchanged in the exponent, while the finite gain is now \(U^{-4d}W^{-2d}\). The relation again must involve \(q''\). After identifying the leading center relation, the additional constant in the rational relation just gives a term \(O(U^{-1+o(1)})\) upon solving for \(p_0\). The same affine approximation yields a power error because \(3\rho-2<0\) and \(-1-\nu<0\). The contradiction proceeds with \((p_0,U,1)\) as before.
