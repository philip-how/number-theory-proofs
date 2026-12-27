# Direct exclusion of large perfect-power blocks in actual factorial cofactors

A new direct representability restriction, complementary to the earlier endpoint-digit and bounded-base p-adic logarithmic screens. In this theorem the base of the large power is **not** assumed polynomially bounded.

Fix a positive integer \(c\), a sign \(s\in\{-1,1\}\), and let \(F=n!/c\), \(S=F+s>0\) for sufficiently large \(n\). Let \(p>n\) be any actual exterior prime-square owner \(p^2\mid S\), not necessarily of polynomial height, and set \(Q=S/p^2\). Suppose
\[
 Q=U V^r,\qquad U\ge1,\quad V\ge2,\quad r\ge1
\]
with all variables integral. Put \(A=p^2U\), \(H=\log A\). Then uniformly in every such owner and factor balance,
\[
 \boxed{\qquad r\ll_c H\log n\,(\log\log n)^2
                  =\log(p^2U)\,\log n\,(\log\log n)^2 .\qquad} \tag{1}
\]
In particular if \(p,U\le n^C\) for any fixed \(C>1\) (allow \(U=1\)), then
\[
 r\ll_{c,C}(\log n)^2(\log\log n)^2.
\]
Thus an actual polynomial-height square cofactor cannot be a perfect power of exponent larger than a suitable constant times \((\log n)^2(\log\log n)^2\), even when its base has arbitrarily large height. More generally the same restriction holds after removing any polynomial-height residual factor \(U\).

The assertion is unconditional. It is not a squarefree theorem for arbitrary cofactors: a squarefree cofactor, or a cofactor with no large perfect-power block and small residual, is not excluded.

## 1. Large fixed-prime valuation

For sufficiently large \(n\), every prime \(\ell\le n\) divides \(F\), including each of the finitely many primes dividing \(c\). Consequently every prime factor of \(S\) exceeds \(n\). In particular \(A,V\) are odd integers \(>n\), so their positive logarithmic heights are \(\log A=H\) and \(\log V\), both at least \(\log n\).

Legendre's formula gives \(v_2(F)=n+O_c(\log n)\). For sufficiently large \(n\), \(v_2(F)\ge2\), so \(v_2(F+2s)=1\). Since \(S=AV^r=F+s\),
\[
 v_2(V^{2r}-A^{-2})
 =v_2(S^2-1)
 =v_2(F(F+2s))
 =n+O_c(\log n).                                         \tag{2}
\]
The difference is nonzero, since \(S>1\). Also
\[
 r\log V+\log A=\log S\le 2n\log n
\]
for sufficiently large \(n\).

## 2. Multiplicatively independent bases

Use Y. Bugeaud and M. Laurent, [Minoration effective de la distance p-adique entre puissances de nombres algébriques](https://irma.math.unistra.fr/~bugeaud/travaux/logpadicdef.pdf), J. Number Theory 61 (1996), 311–342, Corollary 1 (fourth PDF page). In the rational degree-one case at the prime \(2\), for multiplicatively independent positive rational \(2\)-units \(\alpha_1,\alpha_2\), positive integral exponents \(b_1,b_2\), and real assigned heights \(H_i\ge\max(h(\alpha_i),\log2)\), the corollary gives
\[
 \begin{aligned}
 v_2(\alpha_1^{b_1}-\alpha_2^{b_2})
 &\le K_2 H_1 H_2
 \max\left\{
 \log(b_1/H_2+b_2/H_1)+\log\log2+0.4,\,
 10\log2,\,10
 \right\}^2,\\
 K_2&=\frac{48}{(\log2)^4}.
 \end{aligned}                                           \tag{3}
\]
Here the rational field and residue degrees are both one, and \(h\) is the usual logarithmic height of a rational number. The applicability at \(2\) and the exponent parameter are the same as in the previously verified endpoint logarithmic-form screen.

If \(A,V\) are multiplicatively independent, apply (3) with
\[
 \alpha_1=V,\qquad\alpha_2=A^{-1},\qquad
 b_1=2r,\qquad b_2=2,\qquad H_1=\log V,\quad H_2=H.
\]
They are rational \(2\)-units and independence is unchanged by inversion. The condition on heights holds by Section 1. Since \(\log V\ge\log n\), the maximum in (3) is bounded by a fixed constant times \(\log(2+r/H)\), including the case that the first term of the maximum is negative. Using (2) and \(r\log V\le2n\log n\), we obtain
\[
 n/2\ll H\log V\,\bigl(\log(2+r/H)\bigr)^2
 \ll \frac{H n\log n}{r}\,\bigl(\log(2+r/H)\bigr)^2.
\]
With \(x=r/H\), this is
\[
 x\le K\log n\,\bigl(\log(2+x)\bigr)^2                    \tag{4}
\]
for an absolute \(K\) after taking \(n\) large depending on \(c\).

For clarity, (4) implies \(x\ll\log n(\log\log n)^2\) uniformly in all \(x>0\). The function \(x/(\log(2+x))^2\) is increasing for sufficiently large \(x\), since its derivative has the sign of \(\log(2+x)-2x/(2+x)\). Let \(L=\log n\). At \(x_0=8K L(\log L)^2\), we have \(\log(2+x_0)\le2\log L\) for all sufficiently large \(L\), so \(x_0/(\log(2+x_0))^2\ge2K L\). Thus any \(x\ge x_0\) contradicts (4); the bounded initial range is harmless. This proves (1) in the independent case.

## 3. Multiplicatively dependent bases

If \(A,V\) are multiplicatively dependent positive integers \(>1\), there exist an integer \(w>1\) and positive integers \(a,b\) with \(A=w^a\), \(V=w^b\). Indeed take the primitive vector of prime valuations of either base; proportionality forces both integral vectors to be positive integral multiples of it. Here \(w\) is odd. Write \(N=a+rb\), so \(S=w^N\) and \(\log S=N\log w\le2n\log n\). Ordinary LTE applied to \(w^2\equiv1\bmod8\) gives
\[
 v_2(S^2-1)=v_2(w^2-1)+v_2(N)
           \le\frac{2\log w}{\log2}+O(\log n),
\]
since \(N\le2n\log n/\log2\). Comparing with (2) yields \(\log w\gg n\), and consequently \(r\le N=O(\log n)\). This implies (1) at once because \(H\ge\log n\). No case of multiplicative dependency is left unaddressed.

## Scope and related factor balances

The proof in fact applies to any integer factorization \(S=A V^r\) with \(A,V\ge2\), not just when \(A=p^2U\). The actual-owner formulation is the useful direct restriction on a cofactor. Its improvement over the previous endpoint logarithmic-form result is that \(V\) can be exponentially large; the refined exponent parameter and the balancing inequality \(r\log V\le\log S\) are essential to obtain the comparatively small exponent bound. No low-height or sparse additive representation of \(Q\) is assumed except for the indicated multiplicative perfect-power block.

For actual p of polynomial height this directly excludes cofactors of perfect-power exponent beyond polylogarithmic size, a much more restrictive bound than merely using a local order obstruction at a small prime divisor of the exponent. It does not exclude the case of a sole exterior square owner with an arbitrary squarefree residual cofactor.
