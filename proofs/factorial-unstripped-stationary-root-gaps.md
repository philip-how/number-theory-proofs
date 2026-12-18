# Exponential gaps at the unstripped factorial cube-root scale

*AI-assisted proof note. These are actual divisor exclusions on every sufficiently large factorial row in the stated windows. The proof uses independently checked effective Ridout, not abc, Dedekind ERH, or a distribution hypothesis for the Wilson defects.*

## Statement

Fix an integer \(e\ge2\), positive \(\epsilon,\eta\), and \(0<c<C\). Take integers \(N\to\infty\) with \(\log\operatorname{rad}N=o(\log N)\), such as \(N=n!\). Put \(x=N^{1/(e+1)}\). Let \(\lambda=a/b\in[c,C]\) be positive and reduced. If \(\log\max(a,b)=o(\log N)\) and \(0<|t|\le x^{e-1-\eta}\), then eventually no integer \(p>0\) with
\[
  |p-\lambda x|\le x^{1/2-\epsilon}
\]
has \(p^e\mid N+t\). The scalings and shifts may move with \(N\). In particular for \(e=2\), every fixed rational multiple of the actual unstripped cube root \((n!)^{1/3}\) has a window of width \((n!)^{1/6-\delta}\) free of actual square divisors for any fixed \(\delta>0\) and fixed nonzero shift. The center uses the factorial's full cube root rather than the cube root of its perfect-cube part. It includes all previously split exceptional fields. In the irrational-root case alone the admissible shift range may be enlarged to \(|t|\le x^{e-\eta}\).

More generally one may take \(a,b\le x^\kappa\) for fixed \(\kappa\ge0\) if
\[
 2(e+1)\kappa < \min(2\epsilon,1+\eta),\qquad 2\kappa<\eta.
\]
For the irrational-root enlarged shift range, the only condition is \(2(e+1)\kappa<\min(2\epsilon,\eta)\).

## Proof

At a hypothetical actual witness put \(p=\lambda x+\Delta\), \(q=(N+t)/p^e\in\mathbb Z\). The quotient expansion on the compact range of \(\lambda\) is
\[
 q=\lambda^{-e}x-e\lambda^{-e-1}\Delta+
 O_{e,c,C}(\Delta^2/x+|t|/x^e).
\]
Thus for the integers
\[
 L=e b^{e+1}p+a^{e+1}q,\qquad K=(e+1)a b^{e},
\]
the linear term cancels, and
\[
 |L-Kx|\ll_{e,c,C} K(\Delta^2/x+|t|/x^e).
\]
Write \(N=R U^{e+1}\) with \(R\) \((e+1)\)-free; then \(\log R\le e\log\operatorname{rad}N=o(\log N)\), \(x=\alpha U\), and \(\alpha=R^{1/(e+1)}=U^{o(1)}\).

If \(\alpha\) is irrational, take \(\rho=\min(2\epsilon,1+\eta)>0\), or \(\rho=\min(2\epsilon,\eta)\) for the sharper irrational shift range. Our positive rational \(L/(KU)=u/v\) in lowest terms satisfies
\[
 |u/v-\alpha|\ll U^{-1-\rho}.
\]
Its denominator has \(v\le KU\), and the part of \(v\) supported away from the set \(S\) of primes dividing \(N\) is at most \(K\); hence
\[
 \prod_{\ell\in S}|u|_\ell |v|_\ell\le K/v.
\]
The denominator is large even if substantial cancellation occurs: the rational is not a zero of \(T^{e+1}-R\), so \(|(u/v)^{e+1}-R|\ge v^{-(e+1)}\), while the mean value theorem bounds this nonzero quantity above by \(U^{-1-\rho+o(1)}\). Thus \(\log v\ge (1+\rho+o(1))\log U/(e+1)\). The minimal polynomial of \(\alpha\) has bounded degree and coefficient norm \(\le 2^{e+1}\max(1,R)\), since it is a monic factor of \(T^{e+1}-R\), whose roots all have modulus \(\alpha\). Consequently its log coefficient norm plus \(\sum_{\ell\in S}\log\ell\) is \(o(\log v)\). This verifies the moving-field, moving-prime-set threshold in [EffectiveRidout, lines 28–43](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/logs/EffectiveRidout.lean), independently verified in [row 15](https://math.mit.edu/~drew/alpoge-anon-claude/index.html).

On the other hand the real error times the local product, multiplied by \(v^{2+\gamma}\), is bounded above by a constant times
\[
 U^{-1-\rho}K(KU)^{1+\gamma}
 = U^{-\rho+\gamma}K^{2+\gamma}=o(1)
\]
for a fixed sufficiently small reciprocal integer \(\gamma>0\). This follows either from \(K=U^{o(1)}\), or from \(K\ll x^{(e+1)\kappa}=U^{(e+1)\kappa+o(1)}\) and the stated strict inequality. Effective Ridout contradicts this.

If \(\alpha\) is rational, the monicity of \(T^{e+1}-R\) makes \(x\) integral. Our bound \(|L-Kx|=o(1)\) then forces \(L=Kx\). With \(y=\Delta/(\lambda x)\), the exact quotient identity yields
\[
 t=x^{e+1}\big((1+y)^e(1-ey)-1\big)
   =-\frac{e(e+1)}{2\lambda^2}x^{e-1}\Delta^2(1+O_e(|y|)).
\]
The case \(\Delta=0\) gives \(t=0\) and is excluded. Otherwise, \(|\Delta|\ge1/b\), so \(|t|\gg_{e,c,C}x^{e-1}/b^2\). This contradicts the shift range in either the subexponential-height or the polynomial-height case.

## Scope and precedents

The stationary quotient combination was used for [fixed-base exponentials](shifted-exponential-stationary-root-windows.md). Its moving-field EffectiveRidout application here uses the same finite-place geometry as the repository's power-free-kernel theorem, but the integer being approximated is the *stationary linear combination*, not the quotient or divisor alone. Earlier factorial cube-root notes use cubic-field and inert-prime arguments for polynomial widths, with split obstructions; factorial stripped-root notes use rational multiples of \(U\), not the unstripped \(x=R^{1/(e+1)}U\). The width remains a thin relative window, so this does not control unsupported singleton prime squares.

## Moving algebraic scales with rational \((e+1)\)-st power

The theorem also holds for \(\lambda>0\) in the same compact range with \(\lambda^{e+1}=a/b\in\mathbb Q_{>0}\) reduced and \(\log\max(a,b)=o(\log N)\); \(\lambda\) itself need not be rational. Use the derivative-canceling integer linear combination
\[
 L=e b p+a q,\qquad K=(e+1)b,\qquad
 |L-K\lambda x|\ll K(\Delta^2/x+|t|/x^e).
\]
Now \(u/v=L/(KU)\) approximates \(\beta=\lambda\alpha\), a root of \(bT^{e+1}-aR\). The same elementary nonzero evaluation and mean value bound give \(\log v\ge(1+\rho+o(1))\log U/(e+1)\). Its minimal-polynomial log coefficient norm is \(O_e(1+\log a+\log b+\log R)=o(\log U)\): the leading coefficient divides \(b\), and roots of the containing binomial have modulus \(\beta\). The denominator and local-factor arguments are unchanged. If \(\beta\) is rational, the denominator of \(\beta\) in lowest terms has \((e+1)\)-st power dividing \(b\); in particular \(K\lambda x=K\beta U\) is integral. Thus the same exact stationary identity holds, and nonzero \(\Delta\) has magnitude at least \(b^{-1/(e+1)}\), contradicting the permitted small shift.

One can allow \(a,b\le x^\kappa\) here too for sufficiently small fixed \(\kappa>0\) depending on \(e,\epsilon,\eta\), now taking the effective theorem's constant into account. For example fix \(\gamma=1/(j+1)<\rho/4\), and let \(C_*\) be the maximum of the checked Ridout constants for degrees \(2,\dots,e+1\) at that \(\gamma\). Choose \(\kappa\) so that \((2+\gamma)\kappa<\rho-\gamma\), \(\kappa<\rho\), \(2\kappa/(e+1)<\eta\), and \(C_*\kappa<1/(4(e+1))\). Liouville evaluation gives \(\log v\ge(1+\rho-\kappa+o(1))\log U/(e+1)\), while the checked threshold is at most \(C_*(\kappa+o(1))\log U\); the rest is unchanged. Without the rational derivative ratio, this scalar argument alone does not cover an arbitrary algebraic \(\lambda\).

## Balanced products and a first-power divisor result

Let \(d\ge2\) be fixed and \(e_1,\dots,e_s\) be positive integers with sum \(d\). Write \(N=R U^d\) and \(x=N^{1/d}\) as before. Choose positive rationals \(\rho_i\) in a fixed compact subset of \((0,\infty)\), with logarithmic heights \(o(\log N)\), and put \(\lambda=(\prod_i\rho_i^{e_i})^{-1/d}\), \(\lambda_i=\lambda \rho_i\). Then \(\prod_i \lambda_i^{e_i}=1\). Suppose
\[
 N+t=\prod_{i=1}^s p_i^{e_i},\qquad p_i\in\mathbb Z_{>0},\qquad |p_i-\lambda_i x|\le x^{1/2-\epsilon}.
\]
If \(\lambda R^{1/d}\) is irrational, this is impossible eventually for \(0<|t|\le x^{d-1-\eta}\). Without the irrationality assumption, it is impossible for \(0<|t|\le x^{d-2-\eta}\). No primality or coprimality of factors is assumed.

Take a positive integer \(K\) clearing the denominators of all \(e_i/\rho_i\), with \(\log K=o(\log N)\), and let \(L=K\sum_i(e_i/\rho_i)p_i\). Write \(p_i=\lambda_i x(1+y_i)\). The product equation gives \(\prod_i(1+y_i)^{e_i}=1+t/x^d\). Since \(\sum_i e_i y_i=O_d(\max_i |y_i|^2+|t|/x^d)\) by taking logarithms,
\[
 |L-Kd\lambda x|\ll K\bigl(x^{-2\epsilon}+|t|/x^{d-1}\bigr).
\]
Thus \(L/(KdU)\) approximates \(\beta=\lambda R^{1/d}\) and all arguments above apply: \(\beta^d\) is rational of log height \(o(\log N)\), its minimal polynomial has log coefficient norm \(o(\log N)\), and elementary evaluation in the containing binomial guarantees an exponentially large reduced denominator. If \(\beta\) is rational, then \(Kd\lambda x=Kd\beta U\) has denominator \(\exp(o(\log N))\), so the same absolute error forces exact equality despite that number not necessarily being integral. Therefore \(\sum_i e_i y_i=0\) exactly. Then
\[
 \log(1+t/x^d)=-\tfrac12\sum_i e_i y_i^2
   +O_d((\max_i |y_i|)\sum_i e_i y_i^2).
\]
At least one \(p_i-\lambda_i x\) is nonzero (otherwise \(t=0\)) and has absolute value \(\exp(-o(\log N))\) or larger, since each \(\lambda_i x=\beta U\rho_i\) is rational with denominator \(\exp(o(\log N))\). Hence \(|t|\ge x^{d-2-o(1)}\), a contradiction.

In particular with \(N=n!\), \(d=2\), there is **no divisor at all** in the \(x^{1/2-\epsilon}\)-width window at \(\lambda\sqrt{n!}\) for any fixed positive scale with \(\lambda^2\in\mathbb Q\), whenever \(0<|t|\le x^{1-\eta}\). In this case \(\beta=\lambda\sqrt R\) is irrational at all sufficiently large \(n\): any prime in \((n/2,n]\) exceeding the fixed numerator and denominator of \(\lambda^2\) has exact odd valuation in \(n!\) and hence in \(\lambda^2 R\). The same applies to moving \(\lambda^2\) of log height \(o(n)\), since primes in \((n/2,n]\) have total log mass \(\gg n\). The balanced-factor claim follows for a candidate divisor in this window, because the other factor \((N+t)/p\) is in a corresponding window at the inverse scale, with width \(O(x^{1/2-\epsilon})\), absorbed by lowering \(\epsilon\). This ordinary-divisor exclusion is not a consequence of upper bounds on repeated prime factors. Analogous irrationality by primes in \((n/2,n]\) holds for any fixed rational \(\lambda^d>0\) and any fixed \(d\ge2\), so on such factorial rows the larger shift range \(x^{d-1-\eta}\) is available.

For higher unbalanced root scales and a quantitative approach to the limiting window width, see the [higher-root argument](smooth-shifted-integer-divisor-root-windows.md).
