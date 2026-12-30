# Arbitrary-period lower bounds for moderately sized native Fermat square owners

AI-assisted research note, 30 December 2026. No fixed-shift squarefree-infinitude claim. This is a density-one restriction on the entire compatible Pell period, not a bound for one fixed period. It counts a necessary arithmetic profile of genuine actual square owners and allows arbitrary odd periods.

Fix a dyadic color \(s_0\ge1\), let \(U=2^{2^{s_0-1}}\), and let \(r\) range over odd prime ranks. Put \(X=U^r\). Consider an actual odd prime owner \(p\) satisfying
\[
p^2\mid X^2+1,\qquad \operatorname{ord}_p(2)=2^{s_0+1}r.
\]
Let \(R=(X^2+1)/p^2\). It is nonsquare, since a square \(R\) would make \(X^2+1\) an integer square. The least positive negative-Pell solution for R is \((X,p)\): if it is a positive odd power of a smaller norm-minus-one integral-order unit, the real coordinate factors as the smaller real coordinate times an odd integer greater than one, impossible for a power of two. This is the exact least-phase argument in [the companion period proofs](plus-one-compatible-short-period-effective-bounds.md). Thus the regular continued fraction of \(\sqrt R\) has an odd least period \(\ell=2t+1\), and the least negative-Pell convergent comes after the palindrome
\[
(a_1,\ldots,a_t,a_t,\ldots,a_1)
\]
preceding the terminal digit \(2\lfloor\sqrt R\rfloor\). The case \(t=0\) would give p=1, excluded.

For every fixed \(B\in(1,2)\), there is a constant \(c_B>0\) such that, on a single relative density-one set of odd prime ranks, every actual native owner with \(p\le r^B\) has
\[
 \ell> c_B\log p .
\]
More precisely, for any \(a>1,\ \tau\ge0\) with
\[
 B\bigl(a/2+\tau\log\zeta(a)\bigr)<1, \tag{1}
\]
one obtains the uniform simultaneous bound \(t>\tau\log p\) outside a relative density-zero set of prime ranks. Here the exceptional set depends on the fixed parameters \(B,a,\tau,s_0\), not on the chosen owner; because each actual owner has a unique rank, the same proof handles any fixed finite palette of colors.

## 1. The Gaussian half-word height

For a positive integer digit d, put \(V(d)=\begin{pmatrix}d&1\\1&0\end{pmatrix}\). Write the product of the half-period matrices as
\[
 M=V(a_1)\cdots V(a_t)=\begin{pmatrix}u&v\\w&z\end{pmatrix}.
\]
All entries are nonnegative integers, with \(u\ge\prod_{i=1}^t a_i\) by the positive continuant recurrence. In particular the palindrome and negative-Pell convergent give \(p=u^2+v^2\), as in the companion arbitrary odd period bound. Thus every owner with \(p\le Y\) has
\[
 \prod_{i=1}^t a_i\le\sqrt Y. \tag{2}
\]
The norm p depends only on the half-word, not the giant initial digit \(\lfloor\sqrt R\rfloor\), and so each word determines at most one candidate p. This is an upper count, allowing all positive words, whether or not they yield primes, actual rows or true continued fractions.

## 2. Uniform large-deviation count

For a length j, the number of positive words \((d_1,\ldots,d_j)\) satisfying (2) is at most
\[
 Y^{a/2}\sum_{d_1,\ldots,d_j\ge1}(d_1\cdots d_j)^{-a}
   =Y^{a/2}\zeta(a)^j.
\]
This uses \(1\le Y^{a/2}(d_1\cdots d_j)^{-a}\) for each allowed product, and convergence for \(a>1\). Summing all word lengths \(1\le j\le\tau\log Y\), the fixed geometric ratio \(\zeta(a)>1\) gives \(O_a(Y^{a/2+\tau\log\zeta(a)})\) words (if no j qualifies, the count is zero). Therefore the total number of possible owner primes \(p\le Y\) with half-period \(t\le\tau\log p\) is at most this quantity. Each actual native owner supplies at most one rank r, since its order modulo p uniquely determines r in the fixed color.

For rank primes \(r\in[T,2T]\), take \(Y=(2T)^B\). Then every affected rank with any owner \(p\le r^B\) and \(t\le\tau\log p\) is charged to a candidate word as above. The total number is
\[
 O_{a,B,\tau}(T^{B(a/2+\tau\log\zeta(a))}).
\]
By (1) this is \(O(T^{1-\delta})=o(T/\log T)\) for a constant \(\delta>0\). Summing dyads proves a relative density-zero exceptional set among all prime ranks. Since \(B<2\), one can choose \(1<a<2/B\), and then a sufficiently small fixed \(\tau>0\) fulfills (1). This proves the logarithmic lower bound. Also \(p>r\) by the native order, so it implies \(\ell\gg_B\log r\).

## Scope and barrier

The estimate covers every odd least period at once, including growing periods, and does not use a prescribed digit profile. The owner height is genuinely restricted: for \(B\ge2\), (1) has no positive solution because \(a>1\). Extending the tradeoff requires using actual order/rank constraints in the count, not merely counting Gaussian norm words. No bound on high-height or arbitrary-length actual square ownership is implied. In particular this theorem does not prove infinitely many squarefree fixed-shift rows.


## Adaptive near-critical height tradeoff for the arbitrary-period count

AI-assisted refinement of the preceding arbitrary-word theorem, 30 December 2026. The same actual native prime-rank setting and Gaussian half-word identity \(p=u^2+v^2\), with \(\prod a_i\le\sqrt p\), are used. No generic squarefree conclusion.

For all real \(Y\ge e^2\) and integers \(1\le L\le(\log Y)/2\), the number of admissible positive words of length \(1\le t\le L\) with continuant at most \(\sqrt Y\) is bounded by
\[
 C\sqrt Y\,\left[e\left(1+\frac{\log Y}{2L}\right)\right]^L. \tag{A}
\]
Indeed take \(a=1+2L/\log Y\in(1,2]\) in the companion product-digit count. Summing the geometric series of \(\zeta(a)^t\) costs a uniformly bounded multiple of its final term, since \(\zeta(a)\ge\zeta(2)>1\). Elementary integral comparison gives \(\zeta(1+b)\le1+1/b\) for \(b>0\). Thus \(Y^{a/2}=\sqrt Y\,e^L\) and (A) follows.

Fix any function \(h(r)\) with \(h(r)/\log\log r\to\infty\) and \(0<h(r)\le(\log r)/2\) for large r. On each rank dyad \([T,2T]\), put
\[
 H_T=\inf_{T\le v\le2T}h(v),\qquad
 D_T=\log\left(e\,\frac{\log(2T)}{H_T}\right).
\]
The infimum means this statement does not assume monotonicity or regular variation. Then outside a relative-density-zero set of prime ranks, every actual native owner with
\[
 p\le r^2e^{-2h(r)}
\]
has half-period
\[
 t>\left\lfloor\frac{H_T}{16D_T}\right\rfloor\gg H_T/D_T,\qquad T\le r\le2T,
\]
where T ranges over powers of two.

To prove this, on the dyad use \(Y=(2T)^2 e^{-2H_T}\) and \(L=\lfloor H_T/(16D_T)\rfloor\). These are legitimate for large T: \(H_T/\log\log T\to\infty\), \(D_T=O(\log\log T)\), so \(L\ge1\); and \(H_T\le\log(2T)/2\) gives \(L\le(\log Y)/2\). Write \(A_0=\log(2T)\), \(H=H_T,D=D_T\). The function \(z\mapsto z\log(e(1+A_0/z))\) is increasing on positive z (its derivative is \(\log(e(1+A_0/z))-A_0/(z+A_0)>0\)). Therefore
\[
\begin{aligned}
L\log\left[e\left(1+\frac{\log Y}{2L}\right)\right]
&\le \frac{H}{16D}\log\left[e\left(1+\frac{16DA_0}{H}\right)\right]\\
&\le H/4.
\end{aligned}
\]
For the last inequality, \(A_0/H\ge1,D=1+\log(A_0/H)\ge1\), so the logarithm is at most \(D+\log(17D)\le4D\). Thus (A) gives \(O(T e^{-3H_T/4})=o(T/\log T)\) possible words. Each word determines at most one candidate p, which can supply at most one native rank in the fixed color. Summing over dyads proves the assertion simultaneously for all actual owners under the cap.

For example, \(h(r)=\log r\,\log_3 r/\log_2 r\), where \(\log_j\) denotes j-fold iterated natural logarithm, satisfies the assumptions and \(H_T\sim h(r)\), \(D_T\asymp\log_3 r\) uniformly on the dyad. Hence on relative density one, every actual owner with
\[
p\le r^{\,2-2\log_3 r/\log_2 r}
\]
has \(\ell=2t+1\gg\log r/\log_2 r\). The height exponent approaches the critical value 2.

A fixed-period near-critical corollary also follows without assuming \(h/\log\log r\to\infty\). If \(L\ge1\) is fixed and \(A>2L+2\), take \(Y=(2T)^2/(\log T)^A\) in (A). The count is \(O(T(\log T)^{L-A/2})=o(T/\log T)\). Thus outside a relative-density-zero set, no actual native owner with \(p\le r^2/(\log r)^A\) has half-period \(t\le L\). Both results apply to a fixed finite palette by the same unique rank/color charging.

The unrestricted critical cap \(p\le r^2\), and heights above it, do not follow from the product-word count alone. No actual singleton square-owner exclusion is claimed.
