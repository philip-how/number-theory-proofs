# Rational directions and exact cofactor certificates for \(2^n+3\)

*AI-assisted proof note. These pointwise restrictions concern actual integer prime powers. The thin geometric exclusions and the exact near-root certificates are unconditional. They do not replace the stronger eventual all-angle height bound from the checked radical theorem.*

Let \(p>3\) and \(p^e\mid2^n+3\), with fixed \(e\ge2\). For even \(n=2m\) set \(X=2^m\), \(\alpha=X+\sqrt{-3}\) in the Eisenstein ring. For odd \(n=2m+1\) use \(\alpha=2X+\sqrt{-6}\) in \(\mathbb Z[\sqrt{-6}]\). In each case only one of the prime ideals above \(p\) can divide \(\alpha\), because \(\alpha-\bar\alpha\) has support away from \(p\).

In the Eisenstein case let \(\pi\) generate that ideal, and write \(\alpha'=\alpha=\beta\pi^e\). In the other field the reduced forms of discriminant \(-24\) are \((1,0,6),(2,0,3)\); the ramified norm-two ideal \(\mathfrak q\) is the nonprincipal class, with \(\mathfrak q^2=(2)\). If the selected prime ideal is nonprincipal choose \(\pi\) generating its product with \(\mathfrak q\). Take \(\alpha'=2^{\lceil e/2\rceil}\alpha\) in that case and \(\alpha'=\alpha\) otherwise, to obtain integral \(\beta\) in \(\alpha'=\beta\pi^e\). Set \(P=|\pi|^2\asymp p\), \(B=|\beta|\ge1\). Write \(\lambda\) for the positive step of the imaginary coordinate in the appropriate integral basis.

## A variable ray exclusion for the prime generator

For any nonzero \(\rho\) in the same ring, put \(H=|\rho|\), \(t=|\operatorname{Im}(\pi\bar\rho)|\). There is a fixed \(c_e>0\) such that an actual owner cannot satisfy both
\[
                 H\le c_e\sqrt P,\qquad
                    B H^{e-1}t\le c_e\sqrt P.
\]
Indeed set \(\delta=\arg(\pi\bar\rho)\), so \(t=\sqrt P\,H|\sin\delta|\). The identity
\[
       \beta\rho^e=(H/\sqrt P)^e\alpha' e^{-ie\delta}
\]
gives
\[
 |\operatorname{Im}(\beta\rho^e)|
 \le |\operatorname{Im}\alpha'|(H/\sqrt P)^e
                          +eBH^{e-1}t/\sqrt P .
\]
Choose \(c_e\) small enough to make this less than \(\lambda\). Then \(\beta\rho^e\) is real and nonzero, and \(t\ne0\), since the original imaginary coordinate is nonzero. The hypotheses now ensure that \(\delta\) is within \(O(c_e)\) of \(\pi\mathbb Z\). Taking \(c_e\le1/(10e)\), \(|\sin(e\delta)|\ge(e/2)|\sin\delta|\), so
\[
 |\operatorname{Im}\alpha'|\ge(e/2) B P^{(e-1)/2}t/H
                \ge (e/(2c_e))B P^{(e-2)/2}\lambda,
\]
contradicting the fixed imaginary coordinate for sufficiently small \(c_e\).

For even \(n\) and \(e=2\), one can take \(H\le\sqrt p/4\), \(Ht\le\sqrt p/(8B)\). The estimate for the imaginary part is then at most \(\sqrt3/16+1/4<\sqrt3/2\), and the last step gives more than the actual value \(\sqrt3\). In particular a suitable ray excludes \(p\) beyond
\(\max(16H^2,(8Ht\sqrt{X^2+3})^{2/3})\). Compare the [earlier small-ray bound](dyadic-quadratic-field-prime-power-angles.md): the earlier estimate is stronger when both ray height and determinant are bounded, while the present bounds can apply on a larger-height ray with sufficiently small determinant. An elementary continued-fraction certificate in the even case is available: rotate by a unit and write \(\pi=(a+b\sqrt{-3})/2\) with \(|b/a|\le1/3\). If a convergent \(v/u\) to \(b/a\) has \(1\le u\le\sqrt p/8\) and next digit \(>32B\), the ray \(\rho=u+v\sqrt{-3}\) meets the forbidden bounds. This follows from \(|b/a-v/u|<1/(a_{\rm next}u^2)\) and \(H\le2u\). It does not assert that arbitrary prime generators supply such a digit.

## Exact cofactor recognition and the terminal continued fraction

Normalize instead to \(\alpha=\gamma\beta_0\) with \(\gamma=\pi^e\) in the principal cases. In the odd nonprincipal case use \(\gamma=\pi^e/2^{\lfloor e/2\rfloor}\), whose ideal is \(\mathfrak p^e\mathfrak q^{e\bmod2}\); this divides \((\alpha)\), because \(\alpha\) has \(\mathfrak q\)-valuation one. Thus \(\gamma,\beta_0\) are integral. Both are primitive in the integral basis: \(\gamma\)'s ideal cannot contain a rational prime factor (it uses only one side over \(p\) and at most one ramified factor over 2), and a rational factor of \(\beta_0\) would divide the primitive coordinates of \(\alpha\). Put \(G=|\gamma|\asymp p^{e/2}\), \(B_0=|\beta_0|\asymp X/G\).

For any primitive lattice \(\rho\) of height \(H\), set \(t_0=|\operatorname{Im}(\gamma\bar\rho)|\). If
\[
          |\operatorname{Im}\alpha|H+B_0t_0<\lambda G,
\]
then the only possible ray is the true cofactor direction \(\rho=\pm\bar\beta_0\). Indeed the same angle estimate forces \(\beta_0\rho\) real. Therefore \(\beta_0=k\bar\rho\) for a rational \(k\); primitivity of both lattice vectors makes \(k=\pm1\).

The coefficient determinant of \(\gamma\) and \(\bar\beta_0\) has absolute value \(K=|\operatorname{Im}\alpha|/\lambda\), namely 2 for even \(n\) and 1 for odd \(n\). Use either of the two coordinate slope charts so that the denominator coordinates of the two almost parallel vectors are comparable to their heights. When \(G/B_0\) is sufficiently large, the exact determinant gives slope error \(K/(|q_\gamma q_\rho|)<1/(2q_\rho^2)\). By Legendre's continued-fraction criterion, the cofactor direction is a convergent of the reduced rational slope of \(\gamma\). If it is the \(j\)-th convergent, the denominator of the reduced complete quotient after that convergent equals the absolute determinant \(K\), by the unimodular consecutive-convergent identity. Its integer part is \(\asymp G/B_0\asymp p^e/X\), also by the exact error identity. Hence the canonical continued fraction of the power generator slope ends in
\[
                       [\ldots,A,2]\quad(n\ {\rm even}),\qquad
                       [\ldots,A]\quad(n\ {\rm odd}),
                  \qquad A\asymp p^e/X.
\]
The convergent just before \(A\) recovers the only possible cofactor direction; its sign and the identity \(\gamma\beta_0=\alpha\) can be tested directly. These close-root certificates require \(p^e\gg X\). Below that scale, determinant solutions in the cofactor vector are affine translates by \(\gamma\), and checking their real part at the prescribed \(X\) is precisely the original congruence, not a new exclusion.

## Uniform multiplicative gaps for a fixed cofactor

Fix one of the principalizing cases and a particular integral \(\beta\) in the \(\alpha'=\beta\pi^e\) normalization. Let \(\pi_1,\pi_2\) be distinct prime generators from actual rows of those parities, with \(P_i=|\pi_i|^2\) and \(P_2>P_1\). For large \(P_1\) their arguments lie near one of \(2e\) fixed rays, the zeros of \(\sin(e\theta+\arg\beta)\), since
\[
         \sin(e\arg\pi_i+\arg\beta)=\frac{\operatorname{Im}\alpha'}{B P_i^{e/2}} .
\]
If they are near the same ray, the angle difference is \(O_e(1/(B P_1^{e/2}))\). The determinant of the two lattice vectors is nonzero (their norm primes are distinct and both vectors are primitive), and is at least the lattice step. Hence
\[
                            P_2\gg_e B^2 P_1^{e-1}.
\]
Moreover the inverse-sine difference gives an angle bound
\(O_e(B^{-1}(P_1^{-e/2}-P_2^{-e/2}))\). At \(e=2\) this forces
\((P_2-P_1)/\sqrt{P_1P_2}\gg B\), not just a weak dyadic count. In particular each dyadic annulus has \(O_e(1)\) generators per cofactor, uniformly in \(B\).

For fixed \(e\ge3\), the same-ray growth gives \(O_e(\log(2N))\) possible rows \(n\le N\) per cofactor, because \(\log P\ll_e N\) on any actual row and the recursion on \(\log P\) is geometric after omitting fixed small norms. There are \(O(Z^2)\) integral cofactors with \(B\le Z\). Witnesses at the omitted small primes with \(B\le Z\) can only have \(n=O_e(\log(2Z))\), by taking norms. Thus \(O_e(Z^2\log(2N))\) actual rows through \(N\) can have a depth-\(e\) witness with normalized cofactor magnitude at most \(Z\). This is a bound for a particular narrow family of very large prime powers, not for general prime squares.


## A different continued-fraction certificate at the material small-prime scale

The preceding terminal certificate concerns the generator slope and requires \(p^e\gg X\). For squares there is a separate certificate in the complementary range \(p^2\ll X\), using a real quadratic order whose radicand is the **actual cofactor**.

For even \(n\), put \(Q=(X^2+3)/p^2\), \(x=X\), \(b=3\). For odd \(n\), put \(Q=2(2X^2+3)/p^2\), \(x=2X\), \(b=6\). Thus \(x^2-Qp^2=-b\). Suppose \(Q\ge2b\) and \(p\le\sqrt Q/(4b)\), which holds in particular for \(p^2\) at most a sufficiently small constant times \(X\). Then \(Q\) is nonsquare (otherwise the difference of two squares equal to \(b\) is too large once \(Q\ge2b\)). The solution \((x,p)\) is the **least positive ordinate solution** of
\[
                               u^2-Qv^2=-b.
\]
Indeed, for a different positive solution \(u,v\) with \(v<p\),
\[
       |xv-up|=\frac{b(p^2-v^2)}{xv+up}
                              \le \frac{\sqrt2\, b p}{\sqrt Q\,v}<1,
\]
using \(x\ge p\sqrt{Q/2}\), \(u\ge v\sqrt{Q/2}\). The determinant is a nonzero integer, since proportional positive solutions of the same nonzero norm coincide. This proves minimality.

In fact \(x/p\) is a convergent of \(\sqrt Q\): it is reduced since \(p>3\) and \(x\) is a power of two, and
\[
             0<\sqrt Q-x/p=\frac{b}{p^2(\sqrt Q+x/p)}
                                <\frac1{2p^2}
\]
for large \(Q\). The complete-quotient denominator immediately after this convergent is **exactly \(b\)**, and its partial quotient is of order \(\sqrt Q/b\). To see the denominator assertion, solve the consecutive-convergent identity for the next complete quotient, then rationalize \(p\sqrt Q-x\); its \(\sqrt Q\)-coefficient is \(1/|x^2-Qp^2|\) by the determinant-one identity. Thus the usual expression \((\sqrt Q+P')/Q'\) has \(Q'=b\). The above large partial quotient is of a different real irrational and in a different range than the terminal digit of the prime generator slope.

There is also a useful **strict regulator test** in the possibly nonmaximal order \(\mathbb Z[\sqrt Q]\). Write \(\xi=x+p\sqrt Q\), and let \(\varepsilon>1\) be the fundamental positive norm-one unit of that order. Since \(\xi\) is least among positive norm-\(-b\) elements above \(\sqrt b\), \(\xi/\varepsilon\) cannot lie above \(\sqrt b\); equality would require \(Qv^2=b\), impossible here. So \(b\varepsilon/\xi>\sqrt b\). It too belongs to the order and has norm \(-b\), being \(-\bar\xi\varepsilon\); minimality gives \(\varepsilon\ge \xi^2/b\). Equality is impossible since the \(\sqrt Q\)-coefficient \(2xp/b\) of \(\xi^2/b\) is not integral (its denominator contains 3). The strict inequality also allows the same determinant gap to be applied to the partner. Writing its ordinate as \(p'\), one has
\(1\le |x'p-xp'|\le \sqrt2\, b p'/(\sqrt Q\,p)\), so \(p'/p\gg\sqrt Q\). As the norm elements have size comparable to their ordinates times \(\sqrt Q\), this strengthens the regulator test to
\[
                 \log\varepsilon\ge 2\log\xi+\tfrac12\log Q-O(1).
\]
These tests apply in the material range of an isolated candidate, rather than only very near the square-root height. They are necessary Pell and continued-fraction certificates, not a proof that the least ordinate is composite, or an estimate for the frequency of these radicands.
