# When the primitive norm elements are units: rank-one sharp bounds

23 December 2026. Supplement to [pointwise primitive regulator bounds](shifted-power-primitive-kernel-regulators.md). The result improves selected higher-depth near-root bounds; arbitrary isolated squares remain open.

Retain the notation of Sections 1–6 of that note: \(D y^e=X^e+C\), \(\theta_f=D^{1/f}\), \(X_f=X^{e/f}\), \(Y_f=y^{e/f}\), \(\alpha_f=s(Y_f\theta_f-X_f)>0\), and \(\delta_d=\prod_{f\mid d}\alpha_f^{f\mu(d/f)}\). We consider fixed e and nonzero C, large X. Let \(d>1\) divide e.

## 1. Exact finite-valuation cancellation

For a prime q dividing C, the following two possibilities suffice to guarantee that every prime of \(K_d\) over q has valuation zero on \(\delta_d\):

- \(v_q(X^e)>v_q(C)\).
- \(v_q(C)=1\), \(q\nmid X y\), and \(q\mid d\).

For the first, use any valuation v of \(K_d\) over q. From \((Y_f\theta_f)^f=X^e+C\) and \(X_f^f=X^e\), one gets \(v(Y_f\theta_f)=v(C)/f<v(X_f)\), hence \(v(\alpha_f)=v(C)/f\). Thus \(v(\delta_d)=v(C)\sum_{f\mid d}\mu(d/f)=0\).

For the second, for every f, the integral element \(\alpha_f\) has absolute norm \(|C|\) in \(K_f\). Because \(v_q(C)=1\), its ideal above q consists of exactly one residue-degree-one prime \(P_f\), with valuation one. Pair its nonzero Möbius exponent indices f and f/q, with f carrying the full q-adic exponent of d. In the local ring at \(P_{f/q}\), the rational \(X_f/Y_f\) is a unit. The identity
\[
 Y_f^q\theta_{f/q}-X_f^q=s\alpha_{f/q}
\]
shows that \((T+X_f/Y_f)^q-\theta_{f/q}\) is Eisenstein there: constant valuation one, every intermediate coefficient divisible by q and hence by \(P_{f/q}\). Since the degree of the relative extension is q, \(P_{f/q}\) is totally ramified in \(K_f\). The relative norm of \(\alpha_f\) is \(\pm\alpha_{f/q}\), so the unique prime above \(P_{f/q}\) is \(P_f\), and \(P_{f/q}\mathcal O_{K_f}=P_f^q\). The paired coefficients obey \(a_f=-q a_{f/q}\), exactly cancelling the finite valuations. This argument works separately for each such q, even if C has other prime factors.

The only possible finite prime support of \(\delta_d\) is over primes of C, as each norm-element alpha has absolute norm \(|C|\). If all these primes satisfy one of the displayed possibilities, \(\delta_d\) is a unit.

For a shifted-power row \(b^{(e-1)u}(b^N+c)=D y^e=X^e+C\) as in the main note, with \(u=N\bmod e\), all primes of b in C satisfy the first possibility for large N. If \(q\nmid b\) occurs exactly once in c, then \(q\nmid D y\) since \(b^N+c\) is a unit at q; hence the second possibility applies when \(q\mid d\). In particular:

- For \(b=2,c=3\), every primitive \(\delta_d\) with \(3\mid d\) is a genuine global unit, in every residue class of N.
- For \(c=\pm1\), every primitive \(\delta_d\) is a unit for any fixed b, all N.
- The same holds for arbitrary fixed C and arbitrary growing X when each q dividing C satisfies either of the two possibilities above.

## 2. Remove the logarithmic loss in primitive rank one

If \(d\in\{3,4,6\}\), the primitive unit lattice has rank one. Suppose \(\delta_d\) is a unit as above. Choose its positive real primitive unit generator \(\varepsilon\) and write \(\delta_d=\varepsilon^k\). This generator is a basis of the rank-one primitive lattice, not of an arbitrary subgroup of larger index. Thus \(\|L_d(\varepsilon)\|=\mathscr R_d\), \(h(\varepsilon)\ll_e\mathscr R_d\), and \(|k|\ll_{e,C}\log X/\mathscr R_d\), since the actual log vector of the norm element has length \(O(\log X)\). For large X its real log equals \(-e\varphi(d)\log X+O(1)\), so \(k\ne0\).

In Section 6 of the main note, the normalized ratio of the two conjugate primitive embeddings has constant multiplier \(\bar\kappa_d/\kappa_d\). This is a root of unity of order dividing \(2d\): each quotient \((\zeta^j-1)/(\zeta^{-j}-1)=-\zeta^j\), and all rational factors are real. Define \(\beta=\sigma(\varepsilon)/\bar\sigma(\varepsilon)\), of bounded degree and absolute value one. Raising the exact ratio equation to \(2d\) gives
\[
 (F_d(t)/\bar F_d(t))^{2d}=\beta^{2dk}.
\]
By the proved nonconstancy of \(F_d/\bar F_d\) and \(t\ne1\), its large-X values satisfy
\[
 0<|\beta^{2dk}-1|\ll_{e,C}X^{-e}.
\]
Moreover beta is not a root of unity: if it were one, since its degree is bounded in terms of e, the order would lie in a fixed finite set. Its powers would then either equal 1 or have a distance from 1 bounded below by a fixed positive constant, contrary to the displayed small nonzero difference.

Use the Laurent–Mignotte–Nesterenko unit-circle lower bound, in the bounded-degree form of [Voutier, Primitive divisors of Lucas and Lehmer sequences II, Lemma 2 and the proof of Lemma 3(ii)](https://www.numdam.org/item/JTNB_1996__8_2_251_0.pdf): for a nontorsion algebraic number beta of absolute value one and a nonzero integer j,
\[
 \log|\beta^j-1|\ge-O_e((h(\beta)+1)(1+\log(2+|j|))^2).
\]
Since \(h(\beta)\le2h(\varepsilon)\ll\mathscr R_d\) and \(\mathscr R_d\) is bounded below absolutely in bounded degree, comparison yields
\[
 \log X\ll_{e,C}\mathscr R_d
      (1+\log^+(\log X/\mathscr R_d))^2.
\]
The function \(z/(1+\log^+z)^2\) tends to infinity, so
\[
 \boxed{\ \mathscr R_d\asymp_{e,C}\log X\ }
\]
(the upper bound follows from \(k\ne0\) and the actual log-vector estimate). In particular the primitive coordinate \(|k|\) is bounded uniformly, not growing with the field.

For actual shifted powers \(X=b^{m+u}\), this is \(\mathscr R_d\asymp_{b,c,e}N\), instead of the previous lower bound \(N/\log N\). The quadratic component d=2 is excluded from this conjugate-ratio argument because its only nonidentity embedding has no distinct conjugate.

## 3. Actual higher-power consequence

For +3 let \(t_e=\tau(e)-1\) and \(z_e=\mathbf1_{3\mid e}+\mathbf1_{6\mid e}\). The original all-component bound and the improved rank-one unit components together give
\[
 R_e\gg_{e} \frac{N^{t_e}}{(\log N)^{t_e-z_e}}
 \qquad(b=2,c=3).
\]
Hence, using the same field discriminant and class-number upper bound as before,
\[
 D\gg_e\frac{N^{2t_e/(e-1)}}{(\log N)^{2+2(t_e-z_e)/(e-1)}}.
\]
For any actual \(B^e\mid 2^N+3\), \(B^e\ll_e 2^N/D\) as in the main note, so the displayed improvement on the denominator holds in the highest-depth tail. For e=3 this gives the actual cubic-free kernel \(\gg N/(\log N)^2\) (up to the bounded base adjustment), at every residue of N modulo three. For shift ±1 the same reasoning uses \(z_e=\mathbf1_{3\mid e}+\mathbf1_{4\mid e}+\mathbf1_{6\mid e}\) for a fixed base b. No estimate is asserted on all-height square owners.
