# A uniform prime-pair bound in real slope windows

*AI-assisted proof note, December 2026. This is a geometric upper sieve for possible prime-exponent square owners, not an estimate on all actual square hits.*

Fix positive constants \(c<C\). Let \(p,r\) be distinct primes in \([cX,CX]\) and \(\alpha\in[c,C]\) any real number, allowed to depend on \(X\). Uniformly for \(H\ge1\),
\[
 \#\{(p,r): |r-\alpha p|\le H\}\ll_{c,C}\frac{XH}{(\log X)^2}.
 \tag{1}
\]
For \(X^{-1/4}\le H<1\) the same estimate holds with an additional factor \(\log\log(3X)\). The diagonal exclusion is essential. In particular any fixed or growing menu of such strips of widths at least one and total width \(o(\log X)\) contains only \(o(X/\log X)\) pairs. This also bounds the number of prime rows with any actual \(p^2\mid2^r+3\) whose prime owner is in that menu. Unlike a rational-mesh congruence test, the estimate does not use the square condition, and it makes no claim outside the strips.

## Dirichlet approximation and line decomposition

Choose coprime \(a,q\) with \(1\le q\le\sqrt X\) and \(\delta=|q\alpha-a|\ll X^{-1/2}\). For large \(X\), \(a\asymp_{c,C} q\). Put \(t=qr-ap\). All candidates have \(|t|\ll qH+\delta X=:T\) (enlarging \(T\) by a fixed factor if needed). The case \(t=0\) would force \(q\mid p\) and \(a\mid r\), hence \(a=q=1\) and \(r=p\); it is excluded. Also \((t,aq)=1\): for example a prime dividing \(t,q\) would divide \(ap\) and hence \(p\), which is impossible since \(q<p\). The argument for \(a\) is the same.

For fixed nonzero \(t\), write \((p,r)=(q z+p_0,a z+r_0)\) using an integral solution to \(q r_0-a p_0=t\). The strip condition forces \(|t-(q\alpha-a)p|\le qH\), so the admissible \(z\)'s lie in an interval of length
\[
 O(Z),\qquad Z=\min(X/q,H/\delta),
\]
with \(H/\delta=+\infty\) for \(\delta=0\). Thus \(TZ\ll XH\). For \(H\ge X^{-1/4}\) we have \(Z\gg X^{1/4}\), and if \(H\ge1\) also \(T\gg q\).

## The two linear factors

The standard Selberg upper-bound sieve on the two linear forms gives, for each such \(t\), an upper bound
\[
 \ll \frac{Z}{\log^2 X}\,\frac{aq}{\varphi(aq)}
       \prod_{\substack{\ell\mid t\\\ell>2}}
          \left(1+\frac1{\ell-2}\right).
 \tag{2}
\]
To check uniformity, at an odd prime \(\ell\nmid aq t\) the forms have two distinct zeros. There is one zero at \(\ell\mid t\), and at \(\ell\mid aq\) one form is a nonzero constant and the other has one zero. Comparing the Euler factors with the two-root baseline gives the factors in (2), with a bounded factor for 2, or zero if a small prime is an obstruction. For example, using sieve weights through \(z_0=Z^{1/10}\), the error from progressions modulo \(d\le z_0^2\) is \(O_\epsilon(z_0^{2+\epsilon})\), since a squarefree modulus contributes at most \(2^{\omega(d)}\) forbidden residue classes. The Selberg normalizer is bounded below by a fixed proportion of the local Euler product up through \(z_0^\theta\) for small fixed \(\theta>0\) (the mean log modulus under its normalized weights is \(O(\theta\log z_0)\)). This proves (2) with the indicated factors uniformly, since the prime values under consideration exceed the sieve cutoff.

Write \(A=aq\), and expand the last product as \(\sum_{d\mid t}k(d)\) over odd squarefree \(d\), with \(k(\ell)=1/(\ell-2)\). The Euler products give \(\sum_d k(d)/d\ll1\) and \(\sum_{d\le T}k(d)\ll\log(2T)\). Counting integers coprime to \(A\) by inclusion-exclusion then gives
\[
 \sum_{\substack{0<|t|\le T\\(t,A)=1}}\sum_{d\mid t}k(d)
 \ll T\frac{\varphi(A)}{A}+\tau(A)\log(2T).
\]
For \(H\ge1\), \(T\gg q\) and \(A\asymp q^2\). The divisor-function bound and \(A/\varphi(A)\ll\log\log(3A)\) show that the error is absorbed by \(O(T\varphi(A)/A)\), uniformly even for bounded \(q\). Substituting in (2) cancels the coefficient factor and proves (1). For smaller \(H\), ignoring coprimality in the divisor expansion instead gives \(O(T)\) for the summed product, leaving the stated iterated logarithm. If the bound on \(|t|\) is below 1 there are simply no pairs.

## Affine offsets and curved windows

A version with arbitrary affine intercept, and a curved version, hold with one extra iterated logarithm. Let \(F\) be a twice differentiable real function on the scaled prime interval, with \(|F|,|F'|,|F''|\ll1\) and \(|F'|\gg1\). The function may depend on \(X\) with these bounds uniform. Then for \(1\le H\le X\),
\[
 \#\{p,r\in[cX,CX]\text{ distinct primes}: |r-XF(p/X)|\le H\}
 \ll \frac{XH\log\log(3X)}{\log^2 X}.
\]
This includes \(F(y)=\alpha y+\beta\) with arbitrary bounded \(\beta\) and \(|\alpha|\asymp1\). A constant graph is deliberately excluded: its strip can contain a fixed prime row for every \(p\).

For the proof partition the \(p\) interval into blocks of length \(L\asymp\sqrt{XH}\), enlarging the last block if needed. On each block a tangent line \(r=\alpha p+\beta_0\) approximates the graph with error \(O(H)\), and \(|\beta_0|\ll X\). Use Dirichlet approximation with \(q\le\sqrt L\), \(\delta=|q\alpha-a|\ll L^{-1/2}\), and again \(t=qr-ap\). Since \(|(q\alpha-a)p+q\beta_0-t|\ll qH\), the admissible integers \(t\) lie in an interval of length \(O(T)\) with \(T=qH+\delta L\), though that interval may be displaced far from zero. For each \(t\), the available progression parameter has length \(O(Z)\) with \(Z=\min(L/q,H/\delta)\), hence \(TZ\ll LH\) and \(Z\gg\sqrt L\gg X^{1/4}\). The cases \(t=0\) are still impossible for distinct primes, whether \(a\) is positive or negative.

For nonzero \(t\) we still have \((t,|a|q)=1\). Instead of averaging the arithmetic factor in (2) over a centred interval, bound it by \(O(\log\log(3X))\) pointwise: it is at most a constant times \(|aqt|/\varphi(|aqt|)\), thanks to coprimality and the convergent product of ratios \((\ell-1)^2/(\ell(\ell-2))\). Here \(|aqt|\) is polynomially bounded in \(X\). The same line sieve costs \(\ll Z\log\log(3X)/\log^2 X\) per \(t\). Summing in the block and over the \(O(X/L)\) blocks proves the assertion.
