
# Removing the residual height cutoff in moving actual +3 projection saturation

AI-assisted partial theorem, 29 December 2026. This strengthens the [moving square projection theorem](dyadic-plus3-moving-square-projection-fixed-prime-saturation.md) and [complementary squarefree projection theorem](dyadic-plus3-complementary-squarefree-projection-saturation.md) from \(\log x=O(n/\log n)\) with a small constant to **arbitrary subexponential projection factors** \(\log x=o(n)\). The new arguments excluding fixed projection fields and the 2-part of the deficit for square factors or true singleton complements use only the ordinary classical number-field Subspace Theorem with fixed coefficients and places (and a fixed-field logarithmic-form bound for bounded labels). The odd fixed-prime assertions then use the same named effective moving Subspace input and mathematical-interpretation qualification as the preceding projection theorems. No squarefree-infinitude claim is made.

## 1. A fixed quadratic field cannot recur on subexponential actual factors

Let \(F=2^n,\ x>1\) an actual odd divisor of \(F+3\), with \(\log x=o(n)\) along the rows considered. Put \(y=(F+3)/x,\sigma=(-1)^{n+1}\),
\[
 L=y+\sigma x,\quad \lambda=(L+\sqrt{L^2-12\sigma})/2,\quad
 K=\mathbb Q(\lambda).
\]
For large \(n\), \(L\sim F/x\to\infty\); its fixed-shift discriminant is positive and nonsquare by the neighboring-square gap. This is a real quadratic field, \(\lambda\) is integral of norm \(3\sigma\), and
\[
 \lambda=(F/x)(1+O(x^2/F)),\qquad
 x(\lambda+\bar\lambda)=F+3+\sigma x^2.                        \tag{1}
\]
We claim \(K\) cannot belong to any fixed finite list of real quadratic fields for infinitely many such rows, i.e. its squarefree radicand tends uniformly to infinity in any such subexponential factor family.

Suppose infinitely many rows occur in a fixed field \(K_0\). Finitely many integral ideals of absolute norm 3 occur there. Choose positive-at-the-embedding generators \(\gamma\) for the principal ones and a positive fundamental unit \(v>1\); fix \(\gamma\) after passing to an infinite subsequence, so \(\lambda=\gamma v^a\), \(a\in\mathbb Z\), \(|a|=O(n)\). Fix also \(\sigma\). If \(x\) stays bounded on an infinite subsequence, take it fixed. The form \(\log\gamma+a\log v+\log x-n\log2\) is then a fixed-argument nonzero logarithmic form, with coefficients \(O(n)\). Nonvanishing follows from the incompatible absolute norms \(3x^2\) and \(F^2\) of a hypothetical equality \(\lambda x=F\). Its exponentially small upper bound from (1) contradicts the classical fixed-number-field logarithmic lower bound \(\exp(-O(\log n))\).

So take \(x\to\infty\) along a subsequence. Use the ordinary number-field \(S\)-adic Subspace Theorem ([Schlickewei's classical theorem](https://doi.org/10.1515/crll.1976.288.86); the general fixed-field form) on integral vectors over the fixed real quadratic field
\[
                         X=(x v^a,F,x^2,1).
\]
The places are its two infinite places and all primes above 2. At the chosen large embedding take the independent forms
\((\gamma X_1-X_2-\sigma X_3-3X_4,X_2,X_3,X_4)\);
at the other infinite place and all finite chosen places take the coordinate forms. The first form at the large embedding is exactly \(-x\bar\gamma\bar v^a\) by (1), of absolute size \(O(x^2/F)\). Its local product with the remaining three forms is \(O(x^4)\). At the other infinite embedding \(|x\bar v^a|=O(x^2/F)\), so the coordinate product there is also \(O(x^4)\). At primes above 2 the coordinate product is at most \(F^{-2}\) using the unscaled absolute values with local degree weights (or the square root of this bound with absolute-height normalization): \(x\) is odd, \(v^a\) a unit, \(F=2^n\), and the last coordinate is 1. Thus the complete product with these unscaled weights is \(O(x^8 F^{-2})=F^{-2+o(1)}\). Its square root gives the same strict negative-power conclusion if the field-normalized absolute values are used. The projective height is comparable to a fixed power of \(F\): both real embedding maxima are \(\asymp F\), all finite maxima are exactly one (the vector is integral with coordinate 1). These bounds meet the usual strict normalized Subspace Theorem inequality, equivalently the unnormalized integral-vector form with a fixed negative power of its height.

There are finitely many proper \(K_0\)-linear subspaces. On one infinite subsequence an exact fixed nontrivial relation reads
\[
 a_1 x v^a+a_2 F+a_3 x^2+a_4=0 .
\]
At the chosen real embedding, divide by \(F\) and use (1) to get \(a_1/\gamma+a_2=0\). As an algebraic relation this holds in \(K_0\) because that embedding is injective. If \(a_1=0\) then \(a_2=0\) and the remaining relation forces \(x\) bounded unless both coefficients vanish, contradiction. Otherwise eliminate the first two terms using (1):
\[
 x\bar\gamma\bar v^a
   =(\sigma+\gamma a_3/a_1)x^2+3+\gamma a_4/a_1 .
\]
The left side is nonzero and tends to zero at the large embedding, whereas \(x\to\infty\). Hence the two fixed coefficients on the right must vanish in succession, giving a contradiction. This proves the classical fixed-field exclusion. In particular \(D\neq3\) eventually on every subexponential family, so the unit index \(k\) is odd, and \(Nu=1\), as in the earlier projection proofs.

## 2. Classical 2-primary class saturation throughout the subexponential range

Keep the actual projection order and oriented prime \(Q_2\) with notation \(N=n-2t\), \(r=\operatorname{ord}[Q_2]\), \(j=N/r\) from the preceding notes. They apply asymptotically since \(x=F^{o(1)}\). If \(N\) is odd, \(j\) is odd. Otherwise suppose \(2\mid j\); as before principal \(Q_2^{N/2}\) gives \(\alpha/2^t=\pm \rho^2 u^a\). Because \(k\) is odd and \(Nu=1\), negative norm excludes the \(\sigma=+1\) case, and in the even case \(n=2m,\sigma=-1\), both embeddings of \(\alpha\) are positive. Hence its squareclass is \(d_0\in\{1,2,3,6\}\). The exact norm/trace computation of the prior 2-deficit proofs gives
\[
                 (X\pm x)^2+3=d_0 x(\operatorname{Tr}\xi)^2,
 \quad X=2^m,\quad \alpha=d_0\xi^2.                          \tag{2}
\]
The following two applications need no named effective approximation theorem.

### 2a. Small square factor \(x\) of arbitrary subexponential height

If \(x\) is an integer square, \(W=\sqrt x\,\operatorname{Tr}\xi\) is rational and must be integral from (2), since \(d_0\) is squarefree. When \(d_0=1\) the consecutive-square gap rules out (2) for large \(X\pm x\). Otherwise take the positive large element
\[
 g=X\pm x+|W|\sqrt{d_0}
\]
of norm \(-3\) in the fixed real quadratic field \(\mathbb Q(\sqrt{d_0})\). Its conjugate has absolute size \(\asymp X^{-1}\), and \(g\asymp X\). Write \(g=\gamma v^a\) with fixed positive generator from a finite list of principal norm-3 ideals and a fixed field unit \(v>1\), as in the preceding fixed-field argument. Its exact trace identity is
\[
              \gamma v^a+\bar\gamma\bar v^a=2X\pm2x .
\]
For bounded \(x\), the logarithmic form with \(2X\) and fixed \(\gamma,v\) is nonzero by norms and exponentially small, contradicting the usual fixed-field logarithmic lower bound. Otherwise take \(x\to\infty\), and apply the classical Subspace Theorem in this fixed field to \((v^a,X,x,1)\), with first large-embedding form \(\gamma X_1-2X_2\mp2X_3\), other forms coordinates, and all coordinates at the other infinite and above-2 places. Its first error has size \(O(1/X)\), so the real-place products are both \(O(x)\). The above-2 product is at most \(X^{-2}\) with local degree weights. The complete product \(O(x^2/X^2)\) is a fixed negative power of height since \(x=X^{o(1)}\). A fixed nonzero relation \(a_1v^a+a_2X+a_3x+a_4=0\) on infinitely many rows first gives \(2a_1/\gamma+a_2=0\) by dividing by \(X\). Then if \(a_1=0\) boundedness of \(x\) would follow, impossible. Otherwise comparison with the exact trace relation makes the nonzero quantity \(\bar\gamma\bar v^a\to0\) a fixed linear polynomial in \(x\). As \(x\to\infty\) both its coefficients must vanish, contradiction. This proves \(j\) odd for all actual subexponential square factors, by fixed-field classical methods.

### 2b. Small squarefree complement \(x=T\) at a true singleton

Now assume the actual complementary factor is \(y=p^2\) and \(x\) is squarefree. Then (2) has integral \(W=\operatorname{Tr}\xi\) after multiplying out \(x\), as in the complementary theorem, and becomes
\[
 d_0 W^2=p^2+x+s\,2X,\qquad s\in\{-1,1\}.
\]
Modulo8 forces \(d_0=1\) or 3 since \(x\equiv3\bmod8\); \(d_0=1\) is impossible by the exact integer factor norm \(-3\) from Section 5 of that theorem. For \(d_0=3\), take
\[
 g=p^2+sX+p|W|\sqrt3,\qquad N_{\mathbb Q(\sqrt3)/\mathbb Q}g=-3 .
\]
The exact norm follows directly from \(p^2x=F+3\). With \(x=2^{o(n)}\) we have \(g\sim2F/x\); write \(g=\gamma v^a\) in the fixed field \(\mathbb Q(\sqrt3)\) as before, using a fixed \(\gamma\) on a subsequence. The exact trace now is
\[
 x(\gamma v^a+\bar\gamma\bar v^a)=2F+6+2s Xx .
\]
Use the integral vector \((x v^a,F,Xx,1)\) with first archimedean form
\(\gamma X_1-2X_2-2sX_3-6X_4\), the other archimedean forms coordinates, and at the other real and the above-2 places all coordinate forms. Its first error is \(-x\bar\gamma\bar v^a=O(x^2/F)\). The four-form products at both infinite embeddings are \(O(x^3 X)\), and the finite-place coordinate product is at most \(F^{-2}X^{-2}\) with local degree weights. Their combined product is \(O(x^6/F^2)=F^{-2+o(1)}\). The same height check gives a fixed negative power of height.

A fixed nontrivial relation \(a_1xv^a+a_2F+a_3 Xx+a_4=0\) then implies \(2a_1/\gamma+a_2=0\) on dividing by \(F\). If \(a_1=0\), the remaining relation \(a_3 Xx+a_4=0\) is impossible as \(Xx\to\infty\). Otherwise comparing with the exact trace relation makes \(x\bar\gamma\bar v^a\to0\), which is nonzero, a fixed linear polynomial in \(Xx\). Both coefficients must vanish as \(Xx\to\infty\), contradiction. This argument covers bounded \(x\) as well. It proves classical full 2-primary saturation for every true singleton with subexponential squarefree complement, without the previous constant cutoff and without using the named effective approximation inputs.

## 3. Odd fixed primes and the full subexponential extension

With the classical field exclusion above, the arguments of the preceding moving-square and complementary-squarefree projection theorems work with **every subexponential factor family** in their respective settings: either \(x=p^2\) any actual prime-square factor of subexponential height, or \(x>1\) an actual squarefree divisor of subexponential height. Namely \(D\ne3\) implies \(k\) odd; the unit-root and class-deficit Laurent coefficients for fixed odd \(\ell\) now have logarithmic heights \(O_\ell(1+\log x)=o(n)\), the finite radical splitting field degree is bounded for fixed \(\ell\), and its log discriminant is \(O_\ell(1+\log x)=o(n)\) by the integral monomial lattice estimate. The same primitive integer trace vectors of exponential height therefore exceed the named effective Subspace Theorem threshold of size \(o(n)\); the moving hyperplane-height relation is \(\exp(o(n))\) and the same elementary Liouville contradiction works. All error multipliers in the expansions are \(\exp(o(n))\), leaving a fixed negative exponential bound. Irrationality of the leading coefficient in the proper-unit multiplier case is still by \(v_3=(\ell-1)/2\); in the class-deficit case it is by \(v_3=\pm b\) if \(b\ne0\), or a nonzero valuation modulo \(\ell\) of \(x\) when \(b=0\) (a prime-square exponent 2 for odd \(\ell\), or a squarefree prime exponent 1). Thus every fixed odd prime is eventually absent from both indices \(k,j\), uniformly in any prescribed subexponential range.

For a general squarefree small divisor that is not a singleton complement, the 2-deficit step of the preceding complementary theorem remains available with the named moving approximation input: the expansion of the square root in (4) there has all moving coefficient heights \(O(\log x)=o(n)\) and exponential remainder, so the effective theorem still applies. For small-square factors and true complementary singletons, Section 2 above instead supplies the 2-part classically.

Under the **additional, separately named checked effective rational abc input** in [the shifted-power generalized Pell kernel theorem](shifted-power-generalized-pell-cofactor-kernels.md), every actual \(p^2\mid2^n+3\) has \(\log p\ll n/\log_3 n=o(n)\). Thus combining that named input with the named effective Subspace interpretation, the moving **individual square projection** saturation now applies to every actual repeated owner without any prime-height cap. This says every fixed prime is absent eventually from the maximal projection-unit multiplier and dyadic class deficit; it gives exact dyadic class order \(N\) on smooth-\(N\) subrays. It does not bound indices with growing least prime factor or exclude an arbitrary repeated owner.

The qualification of the [complementary theorem, §6](dyadic-plus3-complementary-squarefree-projection-saturation.md) still applies: its tiny parity-kernel singleton regime is already excluded by the named effective approximation inputs. The present classical fixed-field and 2-primary arguments do not invoke those named inputs and are independent structural statements on actual labels. There is still no fixed-shift squarefree-infinitude conclusion.
