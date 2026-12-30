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
