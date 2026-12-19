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

## 3. Sparse offsets and adaptive local queries

The same constant holds for arbitrary distinct offsets of sufficiently small diameter, not only consecutive offsets. Translate the first offset to zero, write \(A=\{a_1,\dots,a_k\}\) of diameter \(D\), and use the \(s=k-1\) ratios \(f(n+a_j)f(n+a_{j+1})\) for the increments. Their boundary vectors form a basis of the even subsets of \(A\) over \(\mathbb F_2\). Thus \(\sum w=N2^{-s}+O_C((D+1)R)\) by (1).

For a positive lag \(h\), let \(r_h=|A\cap(A+h)|\). If the supports are disjoint, the base correlation has odd boundary parity on each of \(A\) and \(A+h\), which cannot be canceled by any pair of increment Fourier terms; every summand satisfies (1). If the supports overlap, the intersection of the two spaces of even subsets has dimension \(r_h-1\). The two sets of constraints together are either inconsistent or equivalent to \(2s-r_h+1\) independent constraints. Applying (1) again, the joint unsigned weight is at most
\[
 N2^{-(2s-r_h+1)}+O_C((D+h+1)R).
\]
There is no loss from summing these overlapping main terms. In fact
\[
 \sum_{h\ge1:r_h>0} 2^{-(k-r_h)}\ll 1.
\]
To verify this, for any \(t\le k\) distinct positive shifts their total overlap is at most \(\sum_{j=1}^k\min(t,k-j)=tk-t(t+1)/2\), by counting outgoing pairs from the sorted offsets. Thus for \(j<k/2\) there are at most \(2j-1\) shifts with \(k-r_h\le j\). The remaining at most \(k^2\) shifts contribute \(O(k^2 2^{-k/2})\). Since \(2s-r_h+1=s+(k-r_h)\), van der Corput gives
\[
 |S|^2\ll_C N^2 2^{-s}/H+N(D+H+1)R .
\]
In particular, if \(H\asymp(N2^{-s}/R)^{1/2}\ge1\) and \(D+H<p/(1+2\deg C)\), the relative pattern error is
\[
 O_C\left(\left(\frac{2^{3s}R}{N}\right)^{1/4}
      +2^s\sqrt{\frac{(D+1)R}{N}}\right)
\]
when the displayed quantity is small. This retains the consecutive logarithmic constant throughout \(D=O(H)\), which includes logarithmic diameters and some polynomial diameters. It also permits any deterministic rule that inspects up to \(k\) distinct offsets within that diameter, choosing the next offset only from previously observed signs. Every nonzero transcript then corresponds to one fixed-offset pattern with the uniform relative estimate. Summing the errors shows that the transcript distribution has total variation \(o(1)\) from that of independent fair signs, under the same small-error condition. A rule allowed access to the full row index rather than just the queried signs is not covered.

## 4. Progressions and a bounded-almost-prime consequence

The sparse estimate also holds with the starts restricted to a residue class \(n\equiv b\bmod m\), where \(1\le m<p\). Its main term is \(N/(m2^k)\). With \(s=k-1\), \(D\) the offset diameter and \(R=\sqrt p\log p\), the relative error is
\[
 O_C\left(\left(\frac{2^{3s}m^2R}{N}\right)^{1/4}
       +2^s\sqrt{\frac{(D+1)mR}{N}}+\frac mN\right)
\]
in the small-error range and when \(D+\sqrt{N2^{-s}/R}<p/(1+2\deg C)\), with a harmless fixed margin in the latter inequality.

Indeed, use the parameter \(j\) in \(n=b+mj\), so the number of starts is \(N'=N/m+O(1)\), and use lag \(h\) in \(j\), corresponding to physical lag \(mh\). Affine substitution preserves the nonsquare property and the usual incomplete character bound. The overlap main terms still sum to \(O(N'2^{-s})\), since physical lags now range over a subset of the positive integers, and their error and the nonoverlap correlations are bounded by \(O_C(H(D+mH+1)R)\). Thus
\[
 |S|^2\ll_C (N')^2 2^{-s}/H+N'(D+mH+1)R,
 \qquad H\asymp (N'2^{-s}/(mR))^{1/2}.
\]
The rounding from \(N'\) to \(N/m\) gives the last term in the relative estimate.

For example, take \(N\asymp p\), \(D=O(\log p)\), \(k\le(\log p)/(12\log 2)\) and \(m\le p^{1/16}\). The error is uniformly \(O_C(p^{-\eta})\) for some absolute \(\eta>0\). Fix an admissible finite set of offsets \(B_0\) from within the word, of fixed cardinality \(r\) (one can simply take \(B_0=\{0\}\) when the word starts at zero). Admissible means its negatives do not fill a residue system at any prime. Let \(A\) be the starts at which a given word occurs and for which all \(n+b>0\), \(b\in B_0\). The preceding estimate counts starts in \(A\) for which a squarefree \(m\le p^{1/16}\) divides \(\prod_{b\in B_0}(n+b)\) with main term \(N2^{-k}\omega(m)/m\), where \(\omega\) is multiplicative on squarefree integers and \(\omega(q)=|\{-b\bmod q:b\in B_0\}|\). The summed remainder is \(O(N2^{-k}p^{-\eta}(\log p)^r)\), by summing over the \(\omega(m)\) residue classes and using the Euler product for \(\sum_{m}\omega(m)/m\). Discarding \(O_r(1)\) nonpositive starts has no effect; equivalently choose the interval of positive physical starts at the outset.

Apply the dimension-\(r\) fundamental lemma of the combinatorial sieve, for example [Friedlander–Iwaniec, *Opera de Cribro*, Theorem 6.9](https://bookstore.ams.org/coll-57/), at level \(p^{1/16}\) and \(z=p^{1/(16u)}\) with \(u\) a sufficiently large fixed constant depending on \(r\). The resulting number of prescribed-word starts with no prime factor \(<z\) in any \(n+b\) is
\[
 \asymp_{C,B_0} \frac{N2^{-k}}{(\log p)^r}.
\]
The local product is of order \((\log z)^{-r}\) since \(\omega(q)=r\) outside the fixed primes dividing offset differences. Each selected positive row is a product of at most \(16u+O(1)\) primes with multiplicity. Choosing all the desired factorial signs negative supplies the same-prime exclusion on these bounded-almost-prime rows as well. This sieve does not select prime rows alone, and does not screen a second independent prospective square divisor on the same rows.
