# Actual shifted-power depth bounds for moving polynomial-shaped primes

*AI-assisted proof note, 23 December 2026. All statements are unconditional and concern actual repeated prime divisors in specified polynomial-shaped menus, not unrestricted singleton owners. Neither case of Erdős #1102 is claimed solved.*

Fix an odd signed integer \(c\), \(|c|>1\), and a degree \(d\ge2\). Let \(k\to\infty\), \(Y=2^k\), \(L=\log Y=k\log2\). Let \(F\in\mathbf Z[T]\) be a **moving** primitive irreducible polynomial of degree \(d\), with positive leading coefficient \(A\) and nonzero constant coefficient \(C\). Let \(\alpha_1,\ldots,\alpha_d\) be its complex roots, put \(\beta_i=A\alpha_i\), and define
\[
 a=\log A,\qquad b=\log\max(1,\max_i|\beta_i|),\qquad
 B=\sum_{i=1}^d\log^+|\beta_i|.
\]
Consider a prime \(p=F(Y)/w\), with \(w\ge1\) an integer, and assume the actual divisibility
\[
 p^E\mid 2^N+c,\qquad 2^N+c\ne0,\qquad E\ge2.
\]
Our short-shape hypothesis is \(a+b+\log w=o(L)\). This implies \(p\to\infty\), \(\log p=(d+o(1))L\), and \(p\nmid A w\) eventually. No fixed polynomial, fixed \(w\), parity restriction on its coefficients, primitive-order hypothesis or ordinariness is required.

For noncyclotomic \(F\) one has both
\[
 \boxed{\quad
 E k^2\log 2\le(1+o(1))N(a+b),
 \qquad
 E k^2\log 2\le(1+o(1))N\bigl(a+2B/d\bigr).
 \quad} \tag{1}
\]
These hold uniformly along every sequence satisfying the stated hypotheses, including any growing depths \(E\). Cyclotomic \(F\)'s cannot occur at unbounded supporting primes under the hypotheses (see below).

For monic \(F\) the bounds involve, respectively, the maximum root modulus and \(2/d\) times the log Mahler measure. The second inequality improves the depth-independent Mahler bound in the [earlier fixed-polynomial norm-Padé theorem](dyadic-squareowner-polynomial-shape-norm-pade.md) at higher depths in its monic regime; the first extends its all-depth bound to a moving polynomial, moving multiplier and independent fixed signed shift. The proof uses the [short affine dyadic Padé method](shifted-power-affine-dyadic-pade-depth.md) in a varying number field. The crucial new step is that an exact fixed-depth Padé equality bounds the odd parts of both leading and constant coefficients by local Gauss valuations, forces a common dyadic root valuation, and makes all complex root moduli comparable. After one dyadic scaling the moving algebraic logarithm has bounded height on the required scale, so a bounded-degree logarithmic-form theorem applies.

## 1. Genuine local ideal and integral Padé congruence

Choose a root \(\alpha\) of \(F\), \(K=\mathbf Q(\alpha)\), and \(\beta=A\alpha\), an algebraic integer. Put \(\pi=AY-\beta\). Then
\[
 N_{K/\mathbf Q}\pi=A^{d-1}F(Y)=A^{d-1}wp.
\]
As \(p\nmid A w\), there is one prime ideal \(\mathfrak p\) above \(p\) dividing \((\pi)\), its valuation in \((\pi)\) is one, and its norm is \(p\). (This uses simply the norm of the ideal and the exact rational valuation one.) The element \(\beta\) is a local unit at \(\mathfrak p\), since \(\beta\equiv AY\) there. Thus \(z=-\pi/\beta=1-Y/\alpha\) belongs to \(\mathfrak p\) in the local ring.

Write \(N=qk+t,\ 0\le t<k\), and take an integer \(j=q\) or \(q+1\), with \(\Delta=jk-N\), \(U=2^{\max(\Delta,0)}\), \(V=2^{\max(-\Delta,0)}\). For \(m+\nu=E-1\), use the integral Padé polynomials from the [affine proof, Section 1](shifted-power-affine-dyadic-pade-depth.md):
\[
 \begin{split}
 Q_\nu(z)&=\sum_{\ell=0}^\nu
 \binom{m+\nu-\ell}{m}\binom{j-m+\ell-1}{\ell}z^\ell,\\
 P_\nu(z)&=\sum_{\ell=0}^m(-1)^\ell
 \binom{m+\nu-\ell}{\nu}\binom{j+\nu}{\ell}z^\ell .
 \end{split}
\]
For \(j>m\) these have exact indicated degrees, nonzero constants, and satisfy
\[
 Q_\nu(z)(1-z)^j\equiv P_\nu(z)\pmod{z^E},\qquad
 P_\nu(1)=(-1)^m\binom{j-1}{m}\ne0,\qquad Q_\nu(1)>0 .
\]
Adjacent pairs have cross determinant a nonzero constant times \(z^E\), by the congruence and the exact degrees of the two cross-products. In particular they are coprime.

The actual rational prime-power divisibility implies \(\mathfrak p^E\mid 2^N+c\), even if \(p\) is ramified as a rational prime. Since \(Y=\alpha(1-z)\), multiplication by \(A^j\), the Padé denominator and \(\beta^\nu\) shows that the algebraic integer
\[
 J_\nu=(-c)A^j U Q^*(\pi)-V\beta^{j+\nu-m}P^*(\pi) \tag{2}
\]
is divisible by \(\mathfrak p^E\), where \(Q^*=\beta^\nu Q_\nu(-\pi/\beta)\), \(P^*=\beta^m P_\nu(-\pi/\beta)\) are their integral homogenizations. We use (2) only with \(j>m\), so \(h=j+\nu-m\ge1\). Consequently any nonzero \(J_\nu\) has \(|N_{K/\mathbf Q}J_\nu|\ge p^E\).

Uniformly, the elementary size bound \(p^E\le |2^N+c|\) gives \(N/k\ge(d-o(1))E\), because \(F(Y)=A Y^d(1+o(1))\) and \(\log p=(d+o(1))L\). In particular for fixed \(E\) and \(d\ge2\), \(q\ge dE-1>E-1\) eventually, and for growing \(E\), \(q/E\ge d-o(1)\). Hence all degrees used below are valid. Also \(\log^+|\pi_i|\le L+a+o(1)\) at every embedding, with \(a,b=o(L)\).

We exclude cyclotomic polynomials immediately: fixed degree \(d\) allows only finitely many cyclotomic \(F\)'s, and \(p\mid F(Y)\) then implies \(p\mid Y^s-1\) for a bounded \(s\). Thus \(\operatorname{ord}_p(2)\le sk=O_d(k)\). On the other hand a supporting prime for \(2^N+c\) contains \(-c\) in the subgroup generated by \(2\). Short boxes of \(2^i(-c)^j\) of absolute integer size \(<p/3\) show \(\operatorname{ord}_p(2)\gg_c(\log p)^2\), a contradiction. The two noncyclotomic quantities \(a+b\), \(a+2B/d\) are bounded below by a positive constant depending only on \(d\): if \(A>1\) use \(a\ge\log2\); if \(A=1\), Kronecker's theorem and the finite number of monic degree-\(d\) integer polynomials with all roots of modulus at most 2 give a uniform positive lower bound for the log maximum root modulus. In particular \(B\ge b\).

## 2. Fixed-depth height argument for the two sharp bounds

To contradict (1), take a subsequence with fixed \(E\) and one of
\[
 q(a+b)\le(E-\eta)L,\qquad
 q(a+2B/d)\le(E-\eta)L \tag{3}
\]
for some \(\eta>0\). Using \(\lfloor N/k\rfloor=q\) here instead of \(N/k\) only decreases the nonnegative left sides. The lower bounds just proved give \(N=O_{d,E}(k^2)\), so \(\log N=o(L)\). All Padé coefficients then have logarithmic size \(O_E(\log N)=o(L)\). Denote \(x=qa/L,\ y_i=q\log^+|\beta_i|/L,\ y=qb/L,\ u=t/k\).

At each embedding \(i\), the log height of the first term in (2) is at most \((x+\nu+o(1))L\) for the floor, or \((x+\nu+1-u+o(1))L\) for the ceiling. The second has upper bound \((y_i+m+u+o(1))L\) for the floor, or \((y_i+m+o(1))L\) for the ceiling. Indeed the homogenized degrees are \(m,\nu\), and changing \(h=j+\nu-m\) to \(q\) costs \(O_E(b)=o(L)\); changing \(j=q+1\) in the first term similarly costs \(a=o(L)\).

For the first inequality of (3), \(x+y\le E-\eta\). Choose small \(\delta\in(0,\eta/4)\). The two open intervals
\[
 (y+u-1+\delta,E-x-\delta),\qquad
 (y-1+\delta,E-x-1+u-\delta)
\]
overlap, since \(E-x-y>2\delta\), and have a union of length greater than one. Choose an integer \(\nu\) in the union, which necessarily belongs to \(0,\ldots,E-1\). Use the floor if it belongs to the first interval, the ceiling otherwise. Both term heights at every embedding are \(<(E-\delta+o(1))L\). Thus \(\log|N J_\nu|\le d(E-\delta+o(1))L<E\log p\) if \(J_\nu\ne0\). Therefore \(J_\nu=0\).

For the second inequality of (3), let \(v=(E-x)/2\). Since \(x+(2/d)\sum y_i\le E-\eta\), we have \(0<v\le E/2\). Choose an integer \(\nu\in[v-1,v]\cap[0,E-1]\), e.g. \(\lfloor v\rfloor\). If \(\nu\ge v-1+u\), use the floor; otherwise use the ceiling. In the floor case both \(x+\nu\) and \(m+u\) are at most \((E+x)/2\); in the ceiling case both \(x+\nu+1-u\) and \(m\) are at most \((E+x)/2\). At each embedding the log height of the sum in (2) is at most \(((E+x)/2+y_i+o(1))L\). Consequently
\[
 \log|N J_\nu|\le\left(d(E+x)/2+\sum y_i+o(1)\right)L
 \le d(E-\eta/2+o(1))L<E\log p
\]
for a nonzero \(J_\nu\). Again \(J_\nu=0\).

Dividing the exact equality (2) by its nonzero powers of \(A,\beta,2\) yields the same exact identity in either case:
\[
 (-c)2^\Delta Q_\nu(z)=\alpha^j P_\nu(z),\qquad
 z=1-Y/\alpha. \tag{4}
\]
Neither factor on the two sides vanishes since \(P_\nu,Q_\nu\) are coprime.

## 3. Fixed-depth arithmetic rigidity of the moving polynomial

The exact identity (4) holds at every algebraic conjugate of \(\alpha\). Let \(\ell\) be any odd rational prime and extend the normalized valuation \(v_\ell(\ell)=1\) to roots in \(\overline{\mathbf Q}_\ell\). Since \(Y\) and \(2^\Delta\) are units at \(\ell\), (4) gives the following two estimates for every conjugate.

* If \(v_\ell(\alpha)<0\), then \(z\) is integral and \(v_\ell(z-1)=-v_\ell(\alpha)>0\). The polynomials have integral coefficients, and (4) gives \(v_\ell(P_\nu(z))\ge-jv_\ell(\alpha)\ge-v_\ell(\alpha)\). Also \(P_\nu(z)-P_\nu(1)\) has valuation at least \(v_\ell(z-1)\). Hence
\[
 -v_\ell(\alpha)\le v_\ell(P_\nu(1)).
\]
* If \(v_\ell(\alpha)>0\), use instead
\[
 (-c)2^\Delta \alpha^\nu Q_\nu(z)
 =\alpha^{j+\nu-m}\alpha^m P_\nu(z).
\]
The homogenized values are integral, and \(h=j+\nu-m\ge1\). With \(q_\nu\) the nonzero leading coefficient of \(Q_\nu\), the first homogenized polynomial is congruent to \(q_\nu(-Y)^\nu\) modulo valuation \(v_\ell(\alpha)\): its lower terms contain a factor \(\alpha\). Hence
\[
 v_\ell(\alpha)\le v_\ell(c q_\nu).
\]

By primitivity the Gauss norm of \(F\) at every \(\ell\) is 1. Multiplicativity of the nonarchimedean Gauss norm, after factoring \(F\) over \(\overline{\mathbf Q}_\ell\), gives, with all \(d\) roots counted,
\[
 v_\ell(A)=-\sum_{v_\ell(\alpha_i)<0}v_\ell(\alpha_i),\qquad
 v_\ell(C)=\sum_{v_\ell(\alpha_i)>0}v_\ell(\alpha_i).
\]
The constant coefficient formula also follows from \(C=(-1)^d A\prod\alpha_i\). The two odd-prime estimates therefore imply
\[
 A_{\rm odd}\mid |P_\nu(1)|^d,\qquad |C|_{\rm odd}\mid|c q_\nu|^d, \tag{5}
\]
where the subscript denotes the positive odd part. Both odd parts are polynomially bounded in \(N\).

There is also a uniform control of the dyadic leading and constant coefficients after normalizing the root by a rational power of 2. Apply the same primitive Gauss norm identities at \(\ell=2\). They show 
\[
 \sum_i |v_2(\alpha_i)|=v_2(A)+v_2(C)=o(k),
\]
since \(\log A+\log |C|\le O_d(a+b)=o(L)\). In particular every \(2\)-adic root has \(v_2(z_i-1)=k-v_2(\alpha_i)=(1-o(1))k\). The nonzero integers \(P_\nu(1),Q_\nu(1)\) have valuations \(O_E(\log N)\), so
\[
 v_2(P_\nu(z_i))=v_2(P_\nu(1)),\qquad
 v_2(Q_\nu(z_i))=v_2(Q_\nu(1)).
\]
This follows by subtracting the constant evaluations at 1, since the differences have valuation at least \(v_2(z_i-1)\). Taking exact valuations in (4) (with \(c\) odd) forces **every** \(2\)-adic root to have the same valuation
\[
 s=v_2(\alpha_i)=\frac{\Delta+v_2(Q_\nu(1))-v_2(P_\nu(1))}{j},
 \qquad ds=v_2(C)-v_2(A)\in\mathbf Z. \tag{6a}
\]
If both \(A,C\) are odd this simply says \(s=0\).

At every complex embedding \(|z_i|=|1-Y/\alpha_i|\gg Y/\max(1,\max|\alpha_i|)=\exp((1-o(1))L)\). The Padé coefficients are polynomially bounded in \(N\), so the leading monomials dominate uniformly. Put \(\mathfrak l=p_m/q_\nu\), the ratio of their nonzero leading coefficients. Taking absolute values in (4) yields
\[
 |\alpha_i|^h=
 \left|\frac c{\mathfrak l}\right|2^\Delta Y^{\nu-m}(1+o(1)),
 \qquad h=j+\nu-m\ge1. \tag{6b}
\]
The right side's principal factor is independent of the embedding. Hence all root moduli are within a multiplicative \(1+o(1)\) of each other and of their geometric mean \((|C|/A)^{1/d}\).

Set \(\gamma=2^{-s}\alpha\), choosing the positive real value of \(2^{-s}\) at the given complex embedding. By (6a) the field degree of \(\gamma\) is at most \(d^2\). Every archimedean conjugate of \(2^{-s}\) has the same modulus, and every \(2\)-adic conjugate has valuation \(-s\), as follows from its \(d\)-th power being the rational \(2^{-ds}\). Therefore all archimedean moduli of \(\gamma\) are within a factor \(1+o(1)\) of \((|C|_{\rm odd}/A_{\rm odd})^{1/d}\), and all \(2\)-adic conjugates are units. At any odd prime the multiplier \(2^{-s}\) has valuation zero, and the earlier negative-valuation estimate bounds the negative part of each conjugate valuation of \(\gamma\) by \(v_\ell(P_\nu(1))\). In the absolute logarithmic height, each nonarchimedean contribution is the average of the negative parts of the normalized valuations over the embeddings into the algebraic closure of the local field, multiplied by the log of that rational prime. The odd-prime contributions are consequently bounded in total by \(\log|P_\nu(1)|=O_E(\log N)\); the archimedean contributions are also \(O_{d,E,c}(\log N)\) by (5). We conclude
\[
 h(\gamma)=O_{d,E,c}(\log N).
\]
In this way possible large dyadic factors of \(A,C\) have been absorbed into one rational-power scaling, and no parity hypothesis on \(F\) is needed.

It remains to rule out (4). The rational function
\[
 \mathcal R(z)=\frac{P_\nu(z)}{\mathfrak l\,Q_\nu(z)(z-1)^{m-\nu}}
\]
tends to 1 at infinity but is not identically 1: both Padé polynomials are nonzero at 1 if \(m\ne\nu\), and coprimality excludes proportional positive-degree polynomials if \(m=\nu\) (they cannot both be degree zero since \(E\ge2\)). Clearing denominators, the numerator of \(\mathcal R-1\) is a nonzero integer polynomial with coefficients of polynomial size in \(N\). Its roots have polynomial magnitude in \(N\) by the Cauchy bound. At any of our complex embeddings, \(|z_i|\ge\exp((1-o(1))L)\) by the original short-shape hypothesis. Thus \(\mathcal R(z_i)\ne1\), and \(\log|\mathcal R(z_i)-1|\le -(1-o(1))L+O_{d,E,c}(\log N)\).

By (4), exactly
\[
 \mathcal R(z_i)=\sigma\, |c/\mathfrak l|\,
 2^{\Delta-k(m-\nu)-hs}\gamma_i^{-h},
 \qquad \sigma\in\{1,-1\},
\]
where \(\gamma_i=2^{-s}\alpha_i\) uses the positive real scaling. Multiply its small nonzero principal logarithm by \(d\). This is a linear form in chosen logs of \(|c/\mathfrak l|,2,\gamma_i,-1\), with integer coefficients \(d,d(\Delta-k(m-\nu)-hs),-dh\), and an integral signed-argument adjustment of magnitude \(O_d(h+1)\). Integrality uses (6a); coefficient magnitudes are at most polynomial in \(N\) since \(|s|=o(k)\) and \(h=O(N)\). The field degree is at most \(d^2\), the algebraic logarithmic heights and magnitudes of chosen logs are \(O_{d,E,c}(\log N)\), and bases with zero logarithm can be omitted. In a real embedding the ratio is positive near 1 and one can take absolute values and use real logs instead. [Matveev, Part II, Corollary 2.3](https://doi.org/10.1070/IM2000v064n06ABEH000314) applies to this nonzero form, with no independence assumption, giving log absolute value \(\ge-O_{d,E,c}((\log N)^5)\). But its upper logarithmic size is \(-(1-o(1))L+O_{d,E,c}(\log N)\). Since \(N=O_{d,E}(k^2)\) under the violation, this is impossible. Thus (3) is impossible at fixed depth.

## 4. Growing depth

If a fixed-margin violation has \(E\to\infty\), set \(j=q\) (the floor). We have \(j/E\ge d-o(1)\) and \(j/E\ll_d L\) under either contrary inequality, by the noncyclotomic positive lower bounds. The Padé coefficient 1-norms have logs \(O(E\log(2+j/E))=o(EL)\). The terms arising from the homogeneous powers of \(A,\beta\) of degree \(O(E)\) have cost \(O(E(a+b))=o(EL)\), and \(\log V\le L=o(EL)\). Thus the per-embedding two term heights in (2), divided by \(L\), are at most
\[
 x+\nu+o(E),\qquad y_i+m+o(E),
 \quad x=ja/L,\quad y_i=j\log^+|\beta_i|/L .
\]

For a violation \(x+jb/L\le(1-\theta)E\) of the first bound, choose two adjacent integers \(\nu,\nu+1\) near \(jb/L+\theta E/3\), with fixed margins inside \(1,\ldots,E-2\). Then both heights are below \(EL\) by a fixed proportion, so (2) vanishes for both.

For a violation \(x+(2/d)\sum y_i\le(1-\theta)E\) of the second bound, put \(v=(E-x)/2\), so \(\theta E/2\le v\le E/2\), and take \(\nu=\lfloor v\rfloor,\nu+1\). Both base heights \(x+\nu,m\) are at most \((E+x)/2+O(1)\). In each case the norm logarithm is at most
\[
 \left(d(E+x)/2+\sum y_i+o(E)\right)L
 \le d(1-\theta/2+o(1))EL<E\log p
\]
if nonzero. Thus both vanish here as well.

For either violation the two adjacent equalities give the same exact identity (4) with the two successive Padé pairs. Their cross determinant is a nonzero constant times \(z^E\), yet \(z\ne0\) since \(|\alpha_i|\ll Y\). This contradiction handles all growing depths, and completes (1).

## 5. All-height ordinary-owner clearance for moving polynomial menus

Let \(X<N\le2X\), now using \(X\) for the exponent scale, and let \(H,W\ge1\) have fixed polynomial bounds in \(X\). Consider actual prime-square owners \(p>X\) of the specified form with \(F\) of fixed degree \(d\), all its coefficients bounded in absolute value by \(H\), and \(w\le W\). There is no externally imposed height cap on the owners.

Put \(M_H=\log(2H)\). One has \(k\ll_{c,d}\sqrt{XM_H}\) uniformly under fixed polynomial coefficient bounds. Indeed \(A\le H\) and \(\beta=A\alpha\) has every embedding bounded by \(2H\), by the elementary root bound for \(F\). For \(p\le\exp((\log X)^2)\), the claimed upper bound follows directly from \(F(2^k)=wp\): either \(2^k\le 2(d+1)H\), or the leading term dominates and \(F(2^k)\gg 2^{dk}\). For larger \(p\), \(k\gg(\log X)^2\) by the same size upper bound on \(F\); all the shape coefficients are short compared to \(L=k\log2\). Apply (1) at \(E=2\), or the cyclotomic exclusion, to obtain the claimed bound.

For a fixed \(k,w\) and all coefficients except the constant, integrality of \(F(2^k)/w\) requires one residue class of the constant modulo \(w\). Thus at most \(O_d(T_H)\) possible primes arise per \(k\), where
\[
 T_H=H^d\bigl(H\log(2W)+W\bigr).
\]
For monic polynomials one may replace \(H^d\) by \(H^{d-1}\). Counting repeated representations only enlarges the estimate. Each ordinary prime has square-depth order \(p\operatorname{ord}_p(2)>X\) and contributes at most one row. Hence there are at most \(O_{c,d}(T_H\sqrt{XM_H})\) ordinary-square-hit rows. In particular with \(H=X^\lambda,W=X^\gamma\) for nonnegative fixed exponents, the condition
\[
 \max\{(d+1)\lambda,d\lambda+\gamma\}<1/2
\]
gives density-one clearance on integer and prime exponents. For monic menus replace \(d+1,d\) in that condition by \(d,d-1\), respectively.

## 6. Larger polylogarithmic menus, including nonordinary owners

Take \(H,W\) polylogarithmic in \(X\). For a candidate prime \(p>X\), size bounds give \(k\asymp \log p\) and \(k\gg_d\log X\). At every actual square owner the subgroup order \(T=\operatorname{ord}_{p^2}(2)\gg_c(\log p)^2\), by the distinct-products argument with \(-c\) now in the subgroup modulo \(p^2\).

There is a stronger bound if the three elements \(2,|c|,\alpha\) are multiplicatively independent in \(K^\times\). Their images modulo the unique ideal \(\mathfrak p\) all lie in \(\langle2,-1\rangle\), since \(\alpha\equiv2^k\). Choose boxes of nonnegative exponents for the three generators with sizes respectively a small fixed constant (depending on \(d,c\)) times \(\log p,\log p,\log p/M_H\). The products in \(K\) are distinct by the independence assumption. They are also distinct modulo \(\mathfrak p\): if two collide, clear denominators by an appropriate power of \(A\). The resulting difference is a nonzero algebraic integer (use \(\beta=A\alpha\) integral) with every archimedean absolute value less than \(p^{1/(2d)}\) for sufficiently small box constants, because \(A,|\beta_i|\le2H\). Its absolute rational norm is then \(<p\), contradicting divisibility by \(\mathfrak p\). The clearing power is a unit at \(\mathfrak p\) as \(p\nmid A\). Consequently
\[
 T\ge\operatorname{ord}_p(2)\gg_{c,d}\frac{(\log p)^3}{M_H}
\]
on every independent representation.

The dependent subfamily of polynomials is especially small. If \(2,|c|,\alpha\) are dependent, then \(\alpha^t\) is a rational supported on the primes dividing \(2c\) for some nonzero integer \(t\) (since \(2,|c|\) are independent). All complex conjugate ratios of \(\alpha\) are then roots of unity; each ratio has degree at most \(d^2\) and hence bounded root-of-unity order. Choose an integer \(J_d\) which is a common multiple of all orders of roots of unity of degree at most \(d^2\). Then \(\alpha^{J_d}\in\mathbf Q^\times\), since all its conjugates coincide. It is supported only on the primes dividing \(2c\), by taking valuations of \(\alpha^t\). Thus \(\alpha^{J_d}=\pm\prod_{\ell\mid 2c}\ell^{e_\ell}\). Its rational logarithmic height is \(J_d h(\alpha)=O_d(M_H)\), so each \(e_\ell=O_{d,c}(M_H)\). There are only \(O_{d,c}(M_H^{1+\omega(|c|)})\) such signed rationals (each has at most \(J_d\) possible roots), and each \(\alpha\) specifies its primitive integer minimal polynomial up to sign. Consequently the dependent subfamily contributes at most \(O_{d,c}(W M_H^{1+\omega(|c|)})\) candidate primes per \(k\), using just the trivial count of multipliers \(w\). If restricting to odd leading and constant coefficients, 2 is absent from the rational power by the Gauss valuation identities, so one can use exponent \(\omega(|c|)\) instead.

For clarity, let \(S_H=W M_H^{1+\omega(|c|)}\) (or \(W M_H^{\omega(|c|)}\) for the odd-endpoint restriction). At the dependent representations each candidate ordinary or nonordinary order is \(\gg k^2\); in the independent subfamily it is \(\gg k^3/M_H\). Each actual hit class occupies at most \(1+X/T\) rows, and there is no requirement that it be a first hit. Summing over \(k\gg\log X\), the integer-row count for all owners is
\[
 O_{c,d}\left((T_H+S_H)\sqrt{XM_H}
             +\frac{S_H X}{\log X}
             +\frac{T_H M_H X}{(\log X)^2}\right).
\]
For prime rows with \(T<X^{1/2}\), every actual hit class must be reduced, and Brun--Titchmarsh gives \(O(X\log\log X/(T\log X))\) prime rows per candidate. The total of these small-period branches divided by \(X/\log X\) is at most
\[
 O_{c,d}\left(\frac{S_H\log\log X}{\log X}
             +\frac{T_H M_H\log\log X}{(\log X)^2}\right).
\]
For the complementary \(T\ge X^{1/2}\) use the integer-row estimate with \(T\ge\max(X^{1/2},c_d k^2)\) or \(T\ge\max(X^{1/2},c_{d,c} k^3/M_H)\), respectively. Summing by a split at \(k=X^{1/4}\), or at \(k=(M_H X^{1/2})^{1/3}\), gives \(O_{c,d}(S_H(\sqrt{XM_H}+X^{3/4})+T_H(\sqrt{XM_H}+M_H^{1/3}X^{2/3}))\), negligible compared with \(X/\log X\) for polylogarithmic bounds.

Consequently the **whole** polylogarithmic polynomial menu (including all its dependent choices and all common-Wieferich prime-square owners) has relative-density-one prime-row clearance whenever
\[
 S_H=o(\log X/\log\log X),\qquad
 T_H M_H=o((\log X)^2/\log\log X).
\]
For integer rows the corresponding sufficient conditions omit the \(\log\log X\) denominators. For fixed \(w\) bound \(W\), the prime-row conditions allow \(H\le(\log X)^{2/(d+1)-\varepsilon}\) for arbitrary fixed \(0<\varepsilon<2/(d+1)\); for monic menus \(H\le(\log X)^{2/d-\varepsilon}\) suffices when \(0<\varepsilon<2/d\). These thresholds permit moving polynomial coefficients. They do not purport to cover unrestricted large prime shapes.


## 7. Automatic irreducibility for short factor quotients

The irreducibility and primitive-polynomial assumptions in the prime-times-short-multiplier application need not be tested separately. Suppose instead that a nonconstant integer polynomial \(F\) of fixed degree has coefficient height \(Y^{o(1)}\) and \(F(Y)=wp>0\) with \(w=Y^{o(1)}\), \(p\) prime, \(Y=2^k\to\infty\). All its roots have modulus \(Y^{o(1)}\) by the elementary root bound. Its leading coefficient is positive for sufficiently large \(Y\), and the prime has \(\log p=(\deg F+o(1))\log Y\). In particular \(p\) exceeds the positive content (greatest common divisor of the coefficients), which divides \(wp\), so the content divides \(w\). Absorb it into \(w\) and replace \(F\) by its primitive part.

Factor that primitive polynomial into irreducible nonconstant factors over \(\mathbf Z\) via Gauss's lemma. Each factor has roots among those of \(F\), integer nonzero leading coefficient, and evaluation of absolute value \(\gg Y^{\deg G}\) at \(Y\). Because \(p\nmid w\), exactly one factor can be divisible by \(p\), counted with multiplicity. Any other nonconstant factor has evaluation dividing \(w\) in absolute value, impossible since \(w=Y^{o(1)}\). Consequently the primitive part is irreducible and its degree is the original degree. A zero constant term (a factor \(T\)) is equally impossible, since it would put \(Y\) into \(w\) (or, if degree one, give no large odd prime). Thus the theorem applies automatically to arbitrary short-coefficient polynomial representations of the indicated prime-times-short-multiplier kind.
