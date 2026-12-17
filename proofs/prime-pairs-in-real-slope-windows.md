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
