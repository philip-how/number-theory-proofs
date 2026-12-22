# Cyclotomic global-unit rigidity and actual primitive dyadic square depths

*AI-assisted proof note, 22 December 2026. This is an exact limitation on one automatic global-unit transfer mechanism. It neither excludes an arbitrary unit nor establishes squarefree infinitude.*

## 1. A fixed rational function giving units infinitely often

Let \(f\in\mathbb Q(X)^\times\) be fixed. If \(f(\zeta_D)\) is a global algebraic unit for infinitely many \(D\to\infty\), then \(f\) is a signed monomial times a finite product of integral powers of cyclotomic polynomials.

Write \(f=cP/Q\) with primitive coprime integer polynomials. Outside the fixed set of primes dividing \(c\) or the resultant of \(P,Q\), their evaluations have coprime ideals. Since the ratio is a unit, neither evaluation has support outside that fixed set. For a primitive polynomial \(H\) and a fixed rational prime \(\ell\) dividing an evaluation at some ideal, write \(D=\ell^k D'\), \((\ell,D')=1\). Reduction of \(\zeta_D\) retains order \(D'\) and is a root of the nonzero polynomial \(H\bmod\ell\); hence \(D'<\ell^{\deg H}\). For large \(D\) on such a subsequence, the unramified base is bounded while \(k\to\infty\).

Write \(\zeta_D=\eta(1+\lambda)\) over \(\mathbb Q_\ell(\zeta_{D'})\), where \(\lambda\) is a uniformizer for the totally ramified \(\ell^k\)-cyclotomic extension. In \(H(\eta(1+\lambda))\), some coefficient is a local unit (the change of variable is invertible modulo \(\ell\)). When the ramification index exceeds \(\deg H\), the smallest index of a unit coefficient gives the exact valuation, at most \(\deg H\): earlier terms have valuation at least the ramification index, and later terms have greater valuation. Thus the contribution to the absolute norm from any fixed prime is bounded, since the sum of residue degrees is bounded by \(\varphi(D')\). A nonzero valuation of \(c\) cannot be cancelled by these bounded valuations because its normalized valuation grows with the ramification index. Hence \(c=\pm1\) and the evaluation norms of \(P,Q\) are bounded.

For any such integer polynomial \(H\), remove monomial and cyclotomic factors, leaving \(J\) without zero or torsion roots; its evaluation norms remain bounded, because the removed factors have nonzero integer norms for large \(D\). If \(\alpha\) is a root of \(J\), the Möbius product for \(\Phi_D(\alpha)\) gives
\[
 \log|\operatorname{Norm}J(\zeta_D)|=\varphi(D)\log M(J)
                   +O_J(\tau(D)\log(2D)),
\]
where \(M(J)\) is Mahler measure. For roots off the unit circle this follows from the summable geometric error in \(\log|\alpha^d-1|\), after extracting the leading powers for \(|\alpha|>1\). For roots on the circle which are not torsion, the classical logarithmic-form lower bound of Baker and Wüstholz gives \(|\alpha^d-1|\gg_\alpha d^{-C_\alpha}\); the Möbius formula then gives the displayed error. Since it is \(o(\varphi(D))\), bounded norm forces Mahler measure one. Kronecker's theorem forces \(J\) constant, proving the assertion.

## 2. Exact specialization at 2 and the local depth ceiling

If additionally \(|f(2)|\) is a power of two, express the preceding quotient using Möbius inversion as \(\pm X^a\prod_k(1-X^k)^{b_k}\) with finite integer exponents. Bang–Zsigmondy's theorem, applied in descending index order to \(2^k-1\), removes all indices except \(1,2,3,6\) (the primitive-divisor exception at six). The resulting relation among the values \(1,3,7,63\) gives the exact normalized rational functions
\[
 u(X)=X-1,\qquad v(X)=\frac{X^2-X+1}{X+1},\qquad
             f(X)=\pm X^a u(X)^m v(X)^n.
\]
Here \(u(2)=v(2)=1\); the powers of \(X\) and the sign are harmless.

Let \(D=2^{s+1}r^j\), \(r>6\) an odd prime, \(j\ge1\), and \(\zeta=\zeta_D\). At \(s=0\), \(u(\zeta)\) is a global unit whereas \(v(\zeta)\) has absolute norm \(r^{-1}\); thus a global unit can use only \(u\). For \(s\ge1\) each factor \(1-\zeta^k\) with \(k\in\{1,2,3,6\}\) has order retaining both prime factors of \(D\), so \(u,v\) are global units. They are multiplicatively independent for large \(D\): primitive embeddings near angles zero and \(\pi/2\) give log-absolute-value vectors with different sign patterns (\(|u|,|v|<1\) in the first and \(|u|>1,|v|<1\) in the second). The necessary primitive indices are available with bounded gaps as \(r\) grows.

At a true primitive prime \(p\) of order \(D\) for 2, take the oriented prime over \(p\) with \(\zeta\equiv2\bmod p\). Write \(e=v_p(2^{D/2}+1)=v_{\mathfrak p}(\zeta-2)\). Exactly \(v_{\mathfrak p}(u-1)=v_{\mathfrak p}(v-1)=e\), and
\[
 \frac{v(X)^3}{u(X)^2}-1
   =\frac{(X-2)^2(X^4+X^2-X)}{(X+1)^3(X-1)^2}.
\]
At \(X=2\) the remaining quotient is \(2/3\), a \(p\)-unit. Thus the fixed direction \(v^3/u^2\) has exact depth \(2e\), and it is a global unit for higher colors. The first coefficient in the local logarithm of \(u^m v^n\), expanded at \(X=2\), is \((3m+2n)/3\). All terms of order at least two have valuation at least \(2e\) (the logarithmic denominators cannot reduce it for \(p>6\)). If \(3|m|+2|n|<p^e\), the exact depth of a nontrivial combination is therefore \(e+v_p(3m+2n)<2e\) when this linear term is nonzero. If the linear term vanishes, \((m,n)=(-2b,3b)\) and LTE gives exact depth \(2e+v_p(b)\).

In particular fixed exponents yield depth at most \(2e\) for sufficiently large \(p\), with the unique doubled-depth direction. The result applies to every fixed rational function satisfying the global-unit and rational-evaluation hypotheses, not only initially assumed circular products. For pure \(D=2^{s+1}\ge8\), the norms of \(u,v\) are \(2,1/2\), so only the direction \(uv\) is a unit, of depth \(e\) at primitive \(p>5\).

## 3. Uniform moving small-height functions

For \(D=2^{s+1}r^j\) as above, \(r\to\infty\), also allow \(c,P,Q\) to vary with degrees at most \(d\) and primitive coefficient/constant numerator/denominator heights at most \(\exp(h)\). The same circular-quotient rigidity holds provided for fixed \(\delta>0\)
\[
 d^2(2h+\log(d+1)+\log 2)\le(1-\delta)\log r.
\]
Indeed the Sylvester determinant has log height at most \(2d(h+\tfrac12\log(d+1))\) by Hadamard. For any prime in the constant or resultant support, \(\ell^d<r\), whereas the residue order of \(\zeta_D\) is divisible by \(r\). It cannot be a root of the primitive reduced polynomial of degree at most \(d\). Hence the evaluations have individual unit norms and \(c=\pm1\).

After stripping monomial/cyclotomic factors, a remaining root \(\alpha\) has degree at most \(d\) and height at most \(h+\tfrac12\log(d+1)\) from the coefficient bound for Mahler measure. For \(\Phi_D(\alpha)=(\alpha^{D/2}+1)/(\alpha^{D/(2r)}+1)\), uniform two-logarithm bounds from [Matveev](https://doi.org/10.1070/IM2000v064n06ABEH000314) on the nonzero form with \(\log\alpha\) (or its inverse) and \(\log(-1)\) give a norm error bounded by a fixed polynomial in \(d,h+1\) times \(\log D\). The principal term is \(\varphi(D)\log M(J)\). If a noncyclotomic \(J\) remains, either its leading coefficient has magnitude at least two, or a root has \(|\alpha|>1\). Liouville applied to \(\alpha\bar\alpha-1\) gives
\[
 \log M(J)\ge\tfrac14\exp[-d^2(2h+\log(d+1)+\log2)]
             \ge\tfrac14 r^{-1+\delta}.
\]
As \(\varphi(D)\asymp D\), this dominates the norm error uniformly for \(D\ge2r\), impossible. Hence rigidity holds. If also \(|f(2)|\) is a pure power of two, the preceding classification gives \(|m|,|n|\le d\ll p\). The exact unit-depth dichotomy is then \(e\) or \(2e\) uniformly in this moving bank, after normalization. This remains a barrier only for automatic low-complexity global-unit transfers.
