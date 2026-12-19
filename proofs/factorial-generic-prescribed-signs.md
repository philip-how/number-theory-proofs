# Prescribed shifted-factorial signs in arbitrary physical intervals

*AI-assisted proof note. This is a distribution theorem for actual factorial rows at one displayed prime. It does not say that these rows avoid square divisors from other primes.*

Fix a nonzero polynomial \(C\in\mathbb Z[T]\). For odd primes \(p\) where \(C\bmod p\) is not zero, write \(\chi=(\frac{\cdot}{p})\) and
\[
 f(n)=\chi(n!(-C(n))),\qquad 0\le n<p.
\]
For \(1/2<\alpha<1\), let \(I\) be any interval of \(N\ge p^\alpha\) integer starts for which all the \(k\) consecutive rows stay in \([0,p-1]\). For any fixed \(\varepsilon>0\), if
\[
 k\le \left(\frac{2\alpha-1}{6\log 2}-\varepsilon\right)\log p,
\]
every prescribed vector of \(k\) signs occurs on \((1+o(1))N/2^k\) starts in \(I\), uniformly in the vector and interval. In particular the all-negative vector gives this many windows in which \(p\) does not divide \(n!+C(n)\) at any of the specified rows. If \(C(n)\equiv0\bmod p\) then \(p\) never divides that row in any case.

For comparison, [Garaev–Luca–Shparlinski, Theorem 1](https://arxiv.org/abs/math/0403422) proves the one-factorial cancellation scale \(N^{3/4}p^{1/8}(\log p)^{1/4}\) by shift averaging. We use the same method, but preserve the density of an increment pattern inside its correlations instead of bounding each full sign Fourier coefficient separately.

## 1. A nonsquare test for an even list of nearby shifts

Consider a nonempty even set \(\mathcal A\subseteq\{0,\ldots,W\}\) of distinct offsets and the product of the corresponding \(f(n+a)\)'s. At physical rows this is the character of
\[
 \prod_{a\in\mathcal A}\left((-C(n+a))\prod_{j=1}^{a}(n+j)\right),
\]
as the common factorial occurs to an even power. Track the parities of the exponents of its linear factors \(n+r\) modulo \(p\) by a polynomial in \(\mathbb F_2[x]/(x^p-1)\). Put \(B(x)=\sum_{a\in\mathcal A}x^a\), and let \(P(x)\) be the parity polynomial for the linear factors of \(C(n)\) (nonlinear factors do not affect these parities). If \(U\) is the resulting linear-factor parity polynomial, then
\[
 (1+x)U=B(x)\{x+(1+x)P(x)\}.
 \tag{1}
\]
Indeed, for a factorial ratio the parity list of \(n+1,\dots,n+a\) becomes \(x+x^{a+1}\) after multiplication by \(1+x\), and the unshifted \(x\) terms cancel over an even set. The shift factors contribute \(B(x)P(x)\) before that multiplication.

The factor in braces is nonzero since its value at \(x=1\) is one. It has at most \(1+2\deg C\) monomials, so its support has a circular gap of length at least \(p/(1+2\deg C)\). If \(W<p/(1+2\deg C)\), rotate this factor to place that gap after its final monomial. Its ordinary product with \(B\) then has degree less than \(p\) and is nonzero. Therefore \(U\ne0\), and the displayed polynomial has a linear factor of odd multiplicity, ruling out an algebraic square. Its squarefree part has degree \(O_C(W+|\mathcal A|)\). The usual completed Weil bound then gives \(O_C((W+|\mathcal A|)\sqrt p\log p)\) on any incomplete physical interval, including any correction for zero values of removed factors.

## 2. Weighted shift averaging for a consecutive pattern

Let \(s=k-1\) and \(R=\sqrt p\log p\). It suffices to treat \(s\ge1\); for \(s=0\) use the same bound below with no increment conditions. Write the desired factorial signs as \(\epsilon_0,\ldots,\epsilon_s\), and let \(w(n)\) be the indicator that the \(s\) increments \(f(n+j-1)f(n+j)\) equal \(\epsilon_{j-1}\epsilon_j\) and all signs are nonzero. The target count is exactly
\[
 \frac12\sum_{n\in I}w(n)+\frac{\epsilon_0}{2}\sum_{n\in I}f(n)w(n).
 \tag{2}
\]
The Walsh expansion for the increment indicator, using (1), gives
\[
 \sum_{n\in I}w(n)=N2^{-s}+O_C((s+1)R).
 \tag{3}
\]
In fact the parity list of a nonempty subset of increments has polynomial \((1+x)\sum_{j\text{ selected}}x^{j-1}\), nonzero with even cardinality. On starts where a shifted \(C\) vanishes the Walsh identity may be replaced by zero at a total cost \(O_C(s)\); the coefficients of the normalized expansion have total absolute mass one.

Let \(S=\sum f(n)w(n)\). For a positive lag \(h\le s\), the overlap of the two increment lists either makes the joint event inconsistent or specifies precisely \(s+h\) increments. On the overlap interval \(n,n+h\in I\), its unsigned count is at most \(N2^{-(s+h)}+O_C((s+h)R)\) by (3) with the longer list. For \(h>s\), in every Walsh term of the correlation
\[
 \sum_{n,n+h\in I} f(n)f(n+h)w(n)w(n+h)
\]
the parity list on \([0,s]\) has odd cardinality (one initial factorial and a set of increment pairs), as does the list on the disjoint \([h,h+s]\). Together they are a nonempty even list. By (1) the whole correlation is \(O_C((h+s)R)\), provided \(h+s<p/(1+2\deg C)\). This argument also allows zero \(C\)-values at the same negligible correction cost.

The standard van der Corput inequality for a sequence extended by zero off \(I\), together with (3) for its diagonal and these two correlation bounds, gives for \(s+1\le H\le N\)
\[
 |S|^2\ll_C \frac{N^2 2^{-s}}H+NHR
\]
when \(H+s<p/(1+2\deg C)\). The factors \(2^{-(s+h)}\) from short overlaps are summable in \(h\), and their total \(O_C(s^2R)\) error is absorbed by \(NHR\). Choose \(H\asymp (N2^{-s}/R)^{1/2}\). In the stated range this is larger than \(s+1\), the support condition holds, and
\[
 \frac{|S|}{N2^{-s}}\ll_C \left(\frac{2^{3s}R}{N}\right)^{1/4}=o(1).
\]
Together with (2)–(3) this proves the assertion.

The same method without preserving the increment density handles sparse offsets. For instance, fix \(0\le a_1<\cdots<a_k\le D\), with \(D=O(\log p)\), and assume the entire pattern is physical for each \(n\in I\). Each even nonempty Walsh term uses (1) directly. Each odd term becomes an even list under one positive shift: its parity polynomial changes from \(B(x)\) to \(B(x)(1+x^h)\), which is nonzero for \(D+h<p\). Van der Corput at \(H\asymp(N/R)^{1/2}\) bounds every odd term by \(O_C(N^{3/4}R^{1/4}+\sqrt{NDR})\). Hence every prescribed sparse vector still occurs \((1+o(1))N/2^k\) times for \(k\le((2\alpha-1)/(8\log 2)-\varepsilon)\log p\). This conclusion concerns full prescribed signs, not merely existence of a same-prime clean interval, which much simpler one-target bounds already imply.
